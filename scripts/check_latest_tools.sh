#!/usr/bin/env sh
set -eu

. ./scripts/tool_versions.sh
upstream=$(mktemp)
trap 'rm -f "$upstream"' EXIT

fetch() {
    curl --fail --silent --show-error --location --proto '=https' \
        --proto-redir '=https' --max-time 30 --retry 2 \
        --user-agent 'Vitheim toolchain verification' --output "$upstream" "$1"
}

match() {
    if [ -z "$3" ] || [ "$2" != "$3" ]; then
        echo "freshness: $1 expected '$2', found '$3'" >&2
        exit 1
    fi
}

check_crate() {
    fetch "https://crates.io/api/v1/crates/cargo-$1"
    registry_version=$(jq -er '.crate.max_stable_version' "$upstream")
    match "cargo-$1 registry" "$2" "$registry_version"
    installed=$(cargo "$1" --version)
    match "cargo-$1 installed" "$2" "$(printf '%s\n' "$installed" | awk '{print $2}')"
    echo "cargo-$1 $registry_version"
}

echo "freshness UTC $(date -u '+%Y-%m-%dT%H:%M:%SZ') candidate $(git rev-parse HEAD)"
fetch https://static.rust-lang.org/dist/channel-rust-stable.toml
latest_rust=$(awk '/^\[pkg.rust\]$/ {pkg=1; next} /^\[/ {pkg=0}
    pkg && /^version = "/ {sub(/^version = "/,""); print $1; exit}' "$upstream")
pin=$(sed -n 's/^channel = "\([^"]*\)"$/\1/p' rust-toolchain.toml)
match "Rust stable channel" "$pin" "$latest_rust"
match "workspace rust-version" "$pin" "$(sed -n 's/^rust-version = "\([^"]*\)"$/\1/p' Cargo.toml)"
compiler=$(rustc --version)
match "installed Rust" "$pin" "$(printf '%s\n' "$compiler" | awk '{print $2}')"
echo "$compiler"

check_crate deny "$cargo_deny_version"
check_crate audit "$cargo_audit_version"
check_crate sbom "$cargo_sbom_version"

fetch https://api.github.com/repos/actions/checkout/releases/latest
tag=$(jq -er '.tag_name | select(test("^v[0-9]+\\.[0-9]+\\.[0-9]+$"))' "$upstream")
refs=$(git ls-remote --exit-code https://github.com/actions/checkout.git \
    "refs/tags/$tag" "refs/tags/$tag^{}")
commit=$(printf '%s\n' "$refs" | awk '$2 ~ /\^\{\}$/ {peeled=$1} {ref=$1}
    END {print (peeled ? peeled : ref)}')
printf '%s\n' "$commit" | grep -Eq '^[0-9a-f]{40}$'
for workflow in .github/workflows/ci.yml .github/workflows/release.yml; do
    awk -v sha="$commit" -v tag="$tag" '/uses: actions\/checkout@/ {
        found=1
        if ($2 != "actions/checkout@" sha || $3 != "#" || $4 != tag) bad=1
    } END {exit (!found || bad)}' "$workflow" || {
        echo "freshness: $workflow must pin actions/checkout $tag at $commit" >&2
        exit 1
    }
done
echo "actions/checkout $tag $commit"
