# Toolchain Policy

Vitheim tracks the latest stable Rust release, including stable patch releases.
The 2026-12-02 refresh verified Rust `1.100.1` against the stable distribution
channel and the [Rust release announcement](https://blog.rust-lang.org/2026/11/27/Rust-1.100.1/).
Cargo warned about redundant homepage metadata, so manifests now use the
repository URL alone. CI installs the exact verification-tool versions from
`scripts/tool_versions.sh`.

## Update Procedure

At least weekly and before every release:

1. Run `scripts/check_latest_tools.sh` with network access.
2. Confirm the latest stable Rust announcement on the official Rust site.
3. Check current registry versions of `cargo-deny`, `cargo-audit`, and
   `cargo-sbom`.
4. Check the latest GitHub Checkout release and pin its full commit SHA.
5. Update the toolchain, CI pins, documentation, lockfile, and changelog in one
   reviewable change.
6. Run the full local gate and every supported-target check.
7. Record compiler behavior changes and required code remediation.

Normal CI remains reproducible and does not make live freshness queries.
Release gates must fail closed if the networked freshness check is stale or
unavailable; a release waits rather than guessing.

The weekly CI schedule and versioned readiness gate invoke the live check.
It uses curl, jq and git to compare stable Rust, registry versions and the
latest Checkout release and commit with the pins. Retain its dated output
with the candidate evidence. Historical releases use their recorded toolchain.

## Cargo Crates

No third-party Cargo dependency is currently allowed, so there are no library
versions to refresh. If this policy changes, every dependency must be pinned
through `Cargo.lock`, use minimal features, remain behind a project-owned
adapter, and receive recurring latest-version, maintenance, license,
advisory, and transitive-feature review.

