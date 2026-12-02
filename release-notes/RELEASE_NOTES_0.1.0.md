# Vitheim 0.1.0

Release date: Unreleased
Status: Draft

## Goal

Establish a buildable, auditable, dependency-free repository and security
baseline. This is not a production release.

## Changes

- Updated the build to Rust 1.100.1 (edition 2024, resolver 3), cargo-deny
  0.22.2 and cargo-audit 0.23.0. Removed redundant Cargo homepage metadata.
- Added private `no_std` foundation crates and a private facade.
- Added repository policy, CI, documentation, release, and pentest gates.
- Bound tag readiness to the reviewed parent, its report-only child, final
  local checks and green GitHub push CI; CI failures reopen the pentest report.
- Planned 425 exact release stops across 424 pre-production minors
  (`0.1.0–0.424.0`) and the `1.0.0` production release.
- Added focused roadmap stops for executable state-machine models, early policy
  and redaction contracts, broader service management, policy-filtered
  subscriptions, pre-SecOps topology, cloud/ephemeral asset kinds, privacy
  requests, inbound service-desk mail, and signed security-audit export.
- Expanded the compliance/risk phase with concrete pack dependencies and
  overlays, signer rotation, applicability, continuous-control evidence,
  exception precedence, redaction/export, rebuild, and conflict simulation.
- Added stable functional/operational requirement ownership with phased
  exhaustive backfills, producing/consuming crate and schema/test/retest owners.
- Split customer, supplier, procurement, continuity, and first-party asset-kind
  work into independently implementable and pentestable minor releases.
- Added explicit authorization, workflow/notification, search/history,
  workspace/admin, API/SDK/subscription, import/export/configuration,
  cross-surface differential, and lifecycle/recovery integration ownership.
- Added early opaque service/asset/agreement references and a conditional
  representative cloud-native discovery profile with an explicit
  manual/generic-import-only fallback.
- Clarified that an implementation-admission record never grants a third-party
  dependency exception; the repository-wide prohibition remains binding.
- Added a whole-roadmap scope audit and small-loop rule, splitting 18
  overloaded families into 65 focused minor releases while preserving their
  cumulative security requirements.
- Added evidence-state and canonical-roadmap governance so specified,
  implemented, conditional, supported, and unsupported claims cannot be
  conflated, and count drift blocks release.
- Enforced the 500-line Rust source limit and no-third-party baseline.
- Made repository verification portable to GitHub-hosted runners without an
  undeclared ripgrep installation.

## Security

- Threat-model delta: initial trust boundaries and non-goals established.
- Attack-surface delta: source repository and CI only; no networked runtime.
- The Rust foundation SAST reported no vulnerabilities. A test now pins all
  five existing error-category codes and rejects aliases; no runtime API changed.
- Pentest report: `security/pentest/v0.1.0.md`

## Verification

- `scripts/checks.sh`
- `scripts/generate-sbom.sh --check`
- `scripts/release_0_1_gate.sh --local` after the pentest report passes;
  after push, `scripts/release_0_1_gate.sh --tag` waits and tags only on green.

## Compatibility And Migration

None. All APIs are pre-production.

## Known Limitations

- No hosted runtime, persistence, API, workflow, or application capability.
- The maintainer accepted the foundation SAST for this version. It does not
  certify future product features or replace the final local and GitHub CI checks.
