#!/usr/bin/env sh
set -eu

root=$(pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/repo/scripts" "$tmp/bin"
cd "$tmp/repo"
git init -q
git config user.name fixture
git config user.email fixture@example.invalid
mkdir -p security/pentest release-notes
cp "$root/scripts/validate-release-readiness.sh" "$root/scripts/check_release_ci.sh" scripts/
for file in check_latest_tools.sh checks.sh generate-sbom.sh; do
    printf '#!/bin/sh\n[ "$scenario" != %s ]\n' "$file" >"scripts/$file"
    chmod +x "scripts/$file"
done
report=security/pentest/v0.1.0.md
touch release-notes/RELEASE_NOTES_0.1.0.md
git add .
git commit -qm implementation

# Test the actual gate, including git tag, only inside this disposable repo.
# The mock only recognizes the read-only endpoints and exact query under test.
cat >"$tmp/bin/gh" <<'SH'
#!/usr/bin/env sh
set -eu
[ "$1 $2 $3" = "api --hostname github.com" ] && [ "$#" = 4 ]
sha=$(git rev-parse HEAD)
case "$4" in
    repos/valkyoth/vitheim/git/ref/heads/main)
        [ "$scenario" != offline ] || exit 1
        [ "$scenario" != stale-main ] || sha=$(git rev-parse HEAD^)
        jq -n --arg sha "$sha" '{object:{sha:$sha}}' ;;
    "repos/valkyoth/vitheim/actions/runs?event=push&branch=main&head_sha=$sha&per_page=100")
        jq -n --arg sha "$sha" --arg s "$scenario" --arg slept "$([ -f "$tick" ] && echo yes || :)" '
          {id:123,path:".github/workflows/ci.yml",repository:{full_name:"valkyoth/vitheim"},
           head_sha:(if $s=="wrong-sha" then "stale" else $sha end),head_branch:"main",
           event:(if $s=="pr" then "pull_request" else "push" end),
           status:(if $s=="queued" and $slept=="" then "queued" else "completed" end),
           conclusion:(if $s=="red" then "failure" elif $s=="cancelled" then "cancelled" else "success" end),
           run_attempt:(if $s=="rerun" then 2 else 1 end)} |
          if $s=="missing" or ($s=="late" and $slept=="") then []
          elif $s=="other-red" then [., (. + {path:"other.yml",conclusion:"failure"})]
          else [.] end | {total_count:length,workflow_runs:.}' ;;
    'repos/valkyoth/vitheim/actions/runs/123/jobs?per_page=100')
        jq -n --arg sha "$sha" --arg s "$scenario" '{total_count:1,jobs:[{head_sha:$sha,
            run_id:123,status:"completed",conclusion:(if $s=="skip-job" then "skipped" else "success" end)}]}' ;;
    "repos/valkyoth/vitheim/commits/$sha/check-runs?filter=latest&per_page=100")
        jq -n --arg sha "$sha" --arg s "$scenario" '{total_count:1,check_runs:[{head_sha:$sha,
            app:{slug:"github-code-scanning"},status:"completed",
            conclusion:(if $s=="external-red" then "failure" else "success" end)}]}' ;;
    "repos/valkyoth/vitheim/commits/$sha/status?per_page=100")
        jq -n --arg sha "$sha" --arg s "$scenario" '{sha:$sha,total_count:1,
            statuses:[{state:(if $s=="status-red" then "error" else "success" end)}]}' ;;
    *) exit 99 ;;
esac
SH
printf '#!/bin/sh\ncase "$scenario" in queued|late) touch "$tick";; *) exit 1;; esac\n' >"$tmp/bin/sleep"
chmod +x "$tmp/bin/gh" "$tmp/bin/sleep"
PATH="$tmp/bin:$PATH"
tick="$tmp/tick"
scenario=green
export PATH tick scenario

gate() { scripts/validate-release-readiness.sh v0.1.0 "$@"; }
reject() {
    if "$@" >"$tmp/log" 2>&1 || git show-ref --verify --quiet refs/tags/v0.1.0; then
        cat "$tmp/log" >&2
        echo "unexpected acceptance/tag: $* ($scenario)" >&2; exit 1
    fi
}
evidence() {
    printf 'Version: 0.1.0\nStatus: %s\nReview outcome: %s\nReviewed commit: %s\n' \
        "$1" "$2" "$3" >"$report"
    printf 'Reviewer: Fixture\nReview date: 2026-01-01\n' >>"$report"
    if [ "$2" = Remediated ]; then
        echo "CI follow-up: failed run 123; fixed and retested at $3." >>"$report"
    fi
    git add "$report"
    git commit -qm evidence
}
reject gate --tag
evidence 'NOT RUN' 'No fixes required' "$(git rev-parse HEAD)"
reject gate --tag
evidence PASS 'No fixes required' "$(git rev-parse HEAD^)"
reject gate --tag
touch changed-code
git add changed-code
evidence PASS 'No fixes required' "$(git rev-parse HEAD)"
reject gate --tag
evidence PASS 'No fixes required' "$(git rev-parse HEAD)"
touch dirty
reject gate --tag
rm dirty
scenario=offline
gate --local
test -z "$(git tag --list)"
for scenario in check_latest_tools.sh checks.sh generate-sbom.sh offline stale-main wrong-sha pr \
    red cancelled other-red skip-job rerun missing external-red status-red; do
    reject gate --tag
done
printf 'fix\n' >changed-code
git commit -qam 'CI remediation'
reject gate --tag
evidence PASS Remediated "$(git rev-parse HEAD)"
for scenario in queued late; do
    tick="$tmp/$scenario"
    gate --wait
    test -f "$tick"
    test -z "$(git tag --list)"
done
gate --tag
test "$(git cat-file -t v0.1.0)" = tag
test "$(git rev-parse 'v0.1.0^{}')" = "$(git rev-parse HEAD)"
if gate --tag >"$tmp/log" 2>&1; then exit 1; fi
echo "release gate fixtures: ok"
