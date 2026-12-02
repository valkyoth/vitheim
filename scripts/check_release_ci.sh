#!/usr/bin/env sh
# Read-only. stdout is reserved for the verified Rust CI run URL.
set -eu
sha=${1:?expected candidate SHA}
repo=valkyoth/vitheim
api() { gh api --hostname github.com "repos/$repo/$1"; }
fail() { echo "release CI: $*" >&2; exit 1; }
main_matches() {
    main=$(api git/ref/heads/main) || fail "cannot read GitHub main"
    [ "$(printf '%s\n' "$main" | jq -er '.object.sha')" = "$sha" ] ||
        fail "GitHub main does not point at $sha; push the final candidate or review the new head"
}

other_checks() {
    # Actions workflows are evaluated by push provenance above the job level.
    # Include other check providers and legacy contexts (not our own dispatch).
    checks=$(api "commits/$sha/check-runs?filter=latest&per_page=100") || return 1
    statuses=$(api "commits/$sha/status?per_page=100") || return 1
    printf '%s\n%s\n' "$checks" "$statuses" | jq -ser --arg sha "$sha" '
      .[0] as $c | .[1] as $s |
      if length != 2 or ($c.check_runs|type) != "array" or
          ($c.check_runs|length) != $c.total_count or any($c.check_runs[]; .head_sha != $sha) or
          $s.sha != $sha or ($s.statuses|type) != "array" or ($s.statuses|length) != $s.total_count
      then error("incomplete or mismatched checks/statuses") else
        [$c.check_runs[] | select(.app.slug != "github-actions")] as $other |
        if any($other[]; .status == "completed" and .conclusion != "success") or
           any($s.statuses[]; .state != "success" and .state != "pending")
        then "failed"
        elif any($other[]; .status != "completed") or any($s.statuses[]; .state == "pending")
        then "waiting" else "green" end
      end'
}

main_matches
# Keep the manual release-metadata workflow out of its own wait condition:
# only push runs on main in this repository count, never PR or scheduled runs.
attempt=0
while [ "$attempt" -lt 100 ]; do
    runs=$(api "actions/runs?event=push&branch=main&head_sha=$sha&per_page=100") ||
        fail "cannot read GitHub Actions for $sha"
    state=$(printf '%s\n' "$runs" | jq -er --arg sha "$sha" --arg repo "$repo" '
        . as $page | .workflow_runs |
        if type != "array" or length != $page.total_count or
           any(.[]; .head_sha != $sha or .head_branch != "main" or
               .event != "push" or .repository.full_name != $repo)
        then error("incomplete or mismatched push-run evidence")
        elif any(.[]; .run_attempt != 1 or (.status == "completed" and .conclusion != "success"))
        then "failed"
        elif any(.[]; .status != "completed") then "waiting"
        else [.[] | select(.path == ".github/workflows/ci.yml")] |
            if length == 0 then "waiting"
            elif length == 1 then (.[0].id | select(type == "number") | tostring)
            else error("ambiguous Rust CI evidence") end
        end') || fail "invalid GitHub Actions evidence"
    case "$state" in
        failed)
            printf '%s\n' "$runs" | jq -r '.workflow_runs[] | select(.run_attempt != 1 or
                (.status == "completed" and .conclusion != "success")) |
                "\(.name): \(.html_url) (\(.conclusion), attempt \(.run_attempt))"' >&2
            fail "record CI issues in the versioned pentest report, fix/retest and push a new candidate" ;;
        waiting) ;;
        *[!0-9]*|'') fail "invalid CI run ID" ;;
        *)
            # A skipped job can leave its workflow green. Every configured
            # Rust CI job must actually have run and passed.
            jobs=$(api "actions/runs/$state/jobs?per_page=100") || fail "cannot read Rust CI jobs"
            printf '%s\n' "$jobs" | jq -e --arg sha "$sha" --argjson id "$state" '
                . as $page | .jobs | type == "array" and length > 0 and
                length == $page.total_count and all(.[]; .head_sha == $sha and
                    .run_id == $id and .status == "completed" and .conclusion == "success")
            ' >/dev/null || fail "missing or non-green Rust CI jobs: https://github.com/$repo/actions/runs/$state"
            extra=$(other_checks) || fail "cannot verify external GitHub checks/statuses"
            case "$extra" in
                green)
                    main_matches
                    echo "https://github.com/$repo/actions/runs/$state"
                    exit 0 ;;
                waiting) ;;
                *) fail "non-green checks: https://github.com/$repo/commit/$sha/checks ; document and remediate before a new commit" ;;
            esac ;;
    esac
    attempt=$((attempt + 1))
    echo "Waiting for GitHub CI on $sha ($attempt/100)..." >&2
    sleep 30
done
fail "timed out waiting for $sha; no tag authorized"
