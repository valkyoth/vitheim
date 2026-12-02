#!/usr/bin/env sh
set -eu

fail() { echo "release gate: $*" >&2; exit 1; }
usage() { echo "usage: $0 vX.Y.Z [--local|--wait|--tag]" >&2; exit 2; }

[ "$#" -ge 1 ] && [ "$#" -le 2 ] || usage
version=$1
mode=${2:---wait}
case "$mode" in --local|--wait|--tag) ;; *) usage ;; esac
case "$version" in *[!0-9v.rc-]*) usage ;; esac
number='(0|[1-9][0-9]*)'
printf '%s\n' "$version" | grep -Eq "^v${number}\.${number}\.${number}$|^v1\.0\.0-rc\.${number}$" || usage

report="security/pentest/$version.md"
notes="release-notes/RELEASE_NOTES_${version#v}.md"
candidate=$(git rev-parse --verify HEAD)

check_checkout() {
    state=$(git status --porcelain --untracked-files=all)
    [ -z "$state" ] && [ "$(git rev-parse HEAD)" = "$candidate" ] ||
        fail "candidate changed or worktree is dirty"
    if git show-ref --verify --quiet "refs/tags/$version"; then
        fail "$version already exists; never move a release tag"
    fi
}

field() {
    awk -v key="$1: " 'index($0,key)==1 { n++; value=substr($0,length(key)+1) }
        END { if (n!=1 || !length(value)) exit 1; print value }' "$report"
}

check_checkout
for file in "$report" "$notes"; do
    git ls-files --error-unmatch -- "$file" >/dev/null &&
        [ -f "$file" ] && [ ! -L "$file" ] || fail "missing tracked release evidence: $file"
done
[ "$(field Status)" = PASS ] || fail "pentest is not PASS; review PENTEST.md first"
[ "$(field Version)" = "${version#v}" ] || fail "pentest version mismatch"
case "$(field 'Review outcome')" in 'No fixes required'|Remediated) ;; *) fail "missing pentest disposition" ;; esac
case "$(field Reviewer)" in ''|PENDING) fail "missing pentest reviewer" ;; esac
field 'Review date' | grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' || fail "missing review date (YYYY-MM-DD)"
reviewed=$(field 'Reviewed commit') || fail "missing reviewed commit"
# A report cannot contain its own commit hash. Bind it to a single reviewed
# parent and permit exactly the report path to differ, including file modes.
[ "$(git show -s --format=%P "$candidate")" = "$reviewed" ] &&
    printf '%s\n' "$reviewed" | grep -Eq '^[0-9a-f]{40}$' &&
    [ "$(git diff --name-only --no-renames "$reviewed" "$candidate")" = "$report" ] ||
    fail "expected a report-only commit directly after the reviewed candidate"

scripts/check_latest_tools.sh
scripts/checks.sh
scripts/generate-sbom.sh --check
check_checkout
if [ "$mode" = --local ]; then
    echo "Final local checks passed for $candidate; GitHub CI is still required. Do not tag."
    exit 0
fi

run_url=$(sh scripts/check_release_ci.sh "$candidate")
check_checkout
if [ "$mode" = --tag ]; then
    git tag -a "$version" "$candidate" -m "$version: pentest PASS; GitHub CI: $run_url"
    echo "Created local tag $version at $candidate (not pushed)."
else
    echo "Ready to tag $version at $candidate; $run_url (no tag created)."
fi
