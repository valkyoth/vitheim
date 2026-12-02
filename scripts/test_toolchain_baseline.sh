#!/usr/bin/env sh
set -eu

root=$(pwd)
fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
cd "$fixture"
mkdir -p scripts bin security/pentest release-notes sbom
cp "$root/scripts/check_latest_tools.sh" "$root/scripts/tool_versions.sh" scripts/
cp "$root/rust-toolchain.toml" "$root/Cargo.toml" .
git init -q
git -c user.name=fixture -c user.email=fixture@example.invalid commit -qm base --allow-empty

expect_failure() {
    reason=$1
    shift
    if "$@" >log 2>&1 || ! grep -Fq "$reason" log; then
        cat log >&2
        echo "expected rejection: $reason" >&2
        exit 1
    fi
}

# Drive freshness failures through the same command invoked by release CI.
version=0.1.0
printf '*\n' >>.git/info/exclude
touch "release-notes/RELEASE_NOTES_$version.md"
git add -f "release-notes/RELEASE_NOTES_$version.md"
git -c user.name=fixture -c user.email=fixture@example.invalid commit -qm notes
printf 'Status: PASS\nVersion: %s\nReviewed commit: %s\nReview outcome: No fixes required\nReviewer: Fixture\nReview date: 2026-01-01\n' \
    "$version" "$(git rev-parse HEAD)" > "security/pentest/v$version.md"
git add -f "security/pentest/v$version.md"
git -c user.name=fixture -c user.email=fixture@example.invalid commit -qm report
cat >bin/curl <<'SH'
#!/usr/bin/env sh
set -eu
if [ "$response" = unavailable ]; then
    echo "fixture upstream unavailable" >&2
    exit 22
fi
while [ "$1" != --output ]; do shift; done
printf '[pkg.rust]\nversion = "999.0.0 (fixture)"\n' >"$2"
SH
chmod +x bin/curl
PATH="$fixture/bin:$PATH"
export PATH
export response=newer
expect_failure 'Rust stable channel' "$root/scripts/validate-release-readiness.sh" "v$version"
response=unavailable
expect_failure 'fixture upstream unavailable' "$root/scripts/validate-release-readiness.sh" "v$version"

# Deterministic output from a fixture generator isolates the SPDX comparison.
cp "$root/sbom/vitheim.spdx.json" reference.json
printf '%s\n' '#!/usr/bin/env sh' 'cat reference.json' >bin/cargo
chmod +x bin/cargo
target=sbom/vitheim.spdx.json
jq '.creationInfo.created = "2020-01-01T00:00:00Z" | .packages |= reverse |
    .files |= reverse | .relationships |= reverse' reference.json >"$target"
"$root/scripts/generate-sbom.sh" --check
for mutation in '.packages[0].versionInfo="0.0.0"' \
    '.packages[0].licenseDeclared="unknown"' 'del(.relationships[0])' \
    '.creationInfo.created="invalid"'; do
    jq "$mutation" reference.json >"$target"
    expect_failure 'SBOM differs' "$root/scripts/generate-sbom.sh" --check
done
echo "toolchain baseline fixtures: ok"
