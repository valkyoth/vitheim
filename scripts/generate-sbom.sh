#!/usr/bin/env sh
set -eu

mode="${1:---write}"
target="sbom/vitheim.spdx.json"
tmp="$(mktemp "${TMPDIR:-/tmp}/vitheim-sbom.XXXXXX")"
trap 'rm -f "$tmp"' EXIT HUP INT TERM

cargo metadata --locked --format-version 1 >/dev/null
cargo sbom --output-format spdx_json_2_3 > "$tmp"
test -s "$tmp"

case "$mode" in
    --check)
        test -s "$target"
        # cargo-sbom assigns a new timestamp and UUID and emits these sets
        # in arbitrary order. Preserve all remaining fields in the comparison.
        jq -es --slurpfile generated "$tmp" '
            def normalized:
                select((.creationInfo.created | fromdateiso8601 | type) == "number")
                | select(.documentNamespace | test("^https://spdx[.]org/spdxdocs/vitheim-[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$"))
                | del(.creationInfo.created, .documentNamespace)
                | .files |= sort | .packages |= sort | .relationships |= sort;
            length == 1 and ($generated | length) == 1 and
                ((.[0] | normalized) == ($generated[0] | normalized))
        ' "$target" >/dev/null || {
            echo "SBOM differs from locked workspace metadata" >&2
            exit 1
        }
        if grep -Eq 'registry\+|git\+' "$target"; then
            echo "SBOM contains a forbidden third-party Cargo source" >&2
            exit 1
        fi
        ;;
    --write)
        mkdir -p sbom
        mv "$tmp" "$target"
        ;;
    *)
        echo "usage: scripts/generate-sbom.sh [--check|--write]" >&2
        exit 2
        ;;
esac
