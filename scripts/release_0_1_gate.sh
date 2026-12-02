#!/usr/bin/env sh
set -eu

exec scripts/validate-release-readiness.sh v0.1.0 "$@"

