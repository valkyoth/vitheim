# Phase A — Pure Foundation

Scope: `0.1.0–0.11.0`. N0/N1 only except the final demonstration CLI. No I/O,
ambient clock/randomness, external Cargo code, or production claims enter the
domain crates.

## `0.1.0` — Repository And Security Baseline

Status: implementation reopened; the maintainer accepted the foundation
SAST as the pentest for this version. See the [baseline report](../../security/pentest/v0.1.0.md).

Progress (2026-12-02): the tooling refresh moved the workspace to Rust
1.100.1. All nine CI target triples compiled locally. The baseline now has
weekly and release-time freshness checks and compares the committed SPDX
document with fresh workspace metadata. The gate now binds the pentest report
to its reviewed parent and the tag to green GitHub push CI on the report
commit. Historical work-package closure verification remains open.

Setup: refresh the Rust and tooling baseline first under the
[toolchain policy](../TOOLCHAIN_POLICY.md). Check the official stable channel,
verification-tool releases and Actions revisions at execution time. Update
workspace and CI pins, lockfile, tool checks and docs together. Resolve new
compiler or Cargo diagnostics and run the host and supported-target matrix.
Preserve the EUPL-1.2 workspace policy, private manifests, CodeQL-default
configuration, threat model, SBOM and release evidence layout.

Goal: make Vitheim buildable, auditable, portable, and fail closed against
third-party Cargo sources or crate publication.

Deliverables:
- Private `no_std` facade plus ID, time, error, and budget foundation crates.
- Local/CI gates for code, docs, dependencies, line limits, SBOM, and releases.
- Strict numeric SemVer parsing; normalized semantic SBOM comparison; release
  evidence cryptographically binding candidate tree, toolchain, SBOM, and any
  artifacts through a signed detached attestation or constrained evidence-only
  child commit whose reviewed parent and allowed tree delta are verified.
- One machine-readable roadmap manifest that generates or verifies all 424
  contiguous pre-production minor stops, the `1.0.0` stop, their owners and exact
  pentest markers. README, release-plan, release-notes, phase-index, authority-
  review and checker counts must agree on 425 exact stops.
- An evidence-status manifest using the normative `Specified`, `Implementing`,
  `Implemented`, `Conditional`, `Supported`, and `Unsupported` vocabulary,
  with executable-owner and immutable-evidence references for every claim.
- `SelectedProfileManifestV1` generation 3 with one row for each of the 425
  exact stops, its selection state, independently retained declared-minimum
  dependencies, effective capability dependencies, dependency-review state,
  one-or-more delivery checkpoints, required claims, executable-owner state,
  required profiles, retests, skip/successor rule, and support boundary.
- Project-owned checks for the selected-profile manifest, strict
  `ImplementationWorkPackageV1` admission records, the reviewed critical-model
  stop set, `ExecutableModelBindingV1`, dependency-supersession records, and
  executable symbol/test/evidence inventories. `WorkPackageClosureV1`
  generation 2 must bind every package and closure row bidirectionally with
  exact normalized generation, crate, path, test, verification and authority
  equality.
- Plan-review provenance that records the review's stated revision, actual
  reconciliation commit and workspace inventory, current/stale/mixed
  classification, reproduced findings, and version disposition.
- A versioned readiness gate that invokes the networked freshness check,
  resolves the reviewed Git object and verifies the candidate binding.
  Regenerate the SBOM from the locked candidate and compare normalized
  package identities, versions, licenses, sources and dependency relationships
  with the committed SBOM. Limit normalization to documented volatile metadata
  and ordering. The release workflow checks the committed copy before any write.
- A closed-package record binding the admission base, closing candidate,
  reviewed tree, toolchain and authenticated evidence. Specify the
  [active and historical checks](../IMPLEMENTATION_WORK_PACKAGES.md) and
  enforce a passing prerequisite release before successor admission.

Verification: run all gates and core target checks; prove Cargo metadata has
only workspace paths and both publication and incomplete readiness are denied.
Negative tests reject arbitrary 40-hex reviewed commits, self-referential or
wrong-parent reports, malformed/prerelease-incompatible inputs, stale SBOM
versions/licenses/relationships, changed candidate trees, changed artifacts,
roadmap count/owner/marker drift, and documentation that promotes a merely
specified or conditional capability. Regenerate and compare the selected
profile; reject missing/duplicate stops, missing/duplicate/self capability
edges, arbitrary dependency cycles, selected-to-unselected dependencies,
same/future-version prerequisites, PackageExact removal of a declared minimum
without approved security supersession, unpromoted optional dependencies,
incomplete claim closures, stale production storage order, unpackaged
implementation status, unresolved package paths, owners, runners or tests,
unbound test evidence, incomplete critical-model bindings, and
planned Rust owners attached to implemented stops. Reject a review-driven plan
change when its stated commit or file inventory is stale and the finding is not
reproduced against the actual reconciliation tree. Closure mutations adding or
removing a crate, exact path, path glob, test, verification owner, or changing
the package generation must fail; package-only and row-only orphans must fail.

In an isolated two-release fixture, close a representative `0.2.0`, then open
`0.3.0` and change a source, runner and toolchain. Both releases must verify
against their own commits. Reject a substituted closing commit, a modified
historical artifact, and a successor opened with pending predecessor evidence.
Exercise the normal release entry point with stale pins, unavailable freshness
data, a PASS report for another candidate and a changed SBOM relationship.
Each must block release for the expected reason.

Exit criteria: baseline claims match evidence, the formula
`424 + 1 = 425` is machine-derived, and no release gate is bypassed.
`v0.1.0 implementation stop reached. Run pentest for this exact commit.`

## `0.2.0` — Typed IDs, Time, And Stable Errors

Status: planned.

Setup: verify the tagged `0.1.0` baseline, its candidate-bound pentest PASS
and passing readiness result. Missing or stale evidence keeps this package
planned. Use the reviewed `0.2.0` work package as the next product boundary.
Before changing status to implementing, freeze its existing admission-base
commit, exact PackageExact prerequisites and path allowlist; replace planned
test intentions with source-owned executable registrations. Then freeze
identifier domains, canonical text/byte forms, forbidden values, timestamp
units, arithmetic rules, and non-sensitive error taxonomy.

Package generation 2 owns one foundation-primitives unit spanning exactly
`vitheim-id`, `vitheim-time`, and `vitheim-error`, plus their thin `vitheim`
facade integration surface. Its independent
`WorkPackageClosureV1` row binds the exact status, registry, runner, evidence,
security and release-note path set needed to complete this handoff. No
unreviewed extra crate, path, test or verification owner may ride the package.
This is an in-place `0.2.0` correction, not a new release or a claim that the
three crates are already complete.

Goal: prevent identifier confusion and remove ambient time/error details from
deterministic decisions.

Deliverables:
- Non-interchangeable tenant, record, stream, command, event, and actor IDs.
- Checked durations/timestamps, injected time facts, and stable error codes.
- Validated nonzero `TenantId`; tenant-scoped authority IDs; explicit N0/N1/H
  crate metadata and checked dependency DAG forbidding allocator use in N0,
  inward violations, build scripts, proc macros, FFI, and thick facades unless
  a versioned exception is reviewed.
- Exact-ID runner registrations while implementing, followed by
  candidate/source/runner/toolchain/result/artifact digest bindings before the
  package is marked implemented.
- Exact planned test families: ID positive/negative/compile-fail/parser-fuzz;
  time positive/negative/boundary/property; and error
  positive/negative/redaction, plus facade exposure and dependency-direction
  conformance. `scripts/run_0_2_0_tests.sh` becomes their sole project-owned
  runner at implementation entry.

Verification: round-trip, malformed/canonical form, compile-fail domain mix-up,
zero/min/max/overflow, crate-layer negative fixtures, redaction, property, and
parser fuzz tests pass. The work-package checker must reject changed paths
outside the admitted boundary, unresolved owners/runners, planned IDs after
entry, missing ID/time/error ownership or test families, omitted transition
artifacts, added unreviewed scope, package/closure generation drift, orphan
package records, or implemented status without immutable passing evidence.

Exit criteria: no core API creates IDs randomly, reads time, or leaks host
errors. The exact implementation commit—not the planning baseline—enters the
scoped pentest, and the next package remains unopened until findings close.
`v0.2.0 implementation stop reached. Run pentest for this exact commit.`

## `0.3.0` — Budgets And Fixed-Capacity Values

Status: planned.

Setup: verify the frozen `0.2.0` closure and passing release evidence before
opening this package. Define byte, item, depth, allocation, and total-work limits plus atomic
failure behavior for every fixed-capacity mutation.

Goal: make cumulative hostile-input exhaustion impossible before parsers grow.

Deliverables:
- Non-copyable shared consumption sessions with checked accounting.
- Fixed-capacity byte, text, and list types with explicit exhaustion errors.

Verification: exact/one-over/cumulative/nested/overflow/rollback sequences,
property models, fuzz operations, and Miri checks prove budgets cannot reset.

Exit criteria: exhaustion never wraps, panics, or exposes partial trusted
output. `v0.3.0 implementation stop reached. Run pentest for this exact commit.`

## `0.4.0` — Canonical Dynamic Value Model

Status: planned.

Setup: specify every value variant, canonical ordering, decimal representation,
object-key uniqueness, recursion policy, and shared-budget construction.

Goal: represent custom data deterministically without executable validation.

Deliverables:
- Bounded scalar, text, bytes, temporal, ID, reference, list, and object values.
- Separate untrusted builders and validated canonical values.

Verification: variant ordering, numeric edges, duplicate keys, Unicode byte
limits, recursive generators, nesting bombs, and deterministic equality pass.

Exit criteria: equivalent values have one meaning and all construction remains
bounded. `v0.4.0 implementation stop reached. Run pentest for this exact commit.`

## `0.5.0` — Schemas And Field Constraints

Status: planned.
<!-- vitheim-invariant VIT-INV-032 0.5.0 -->

Setup: define schema/field identity, compatibility classes, validation order,
constraint composition, recursion limits, migration non-goals, field-level data
classification, retention class, secrecy, indexing/export eligibility, and
erasability before any schema can become durable.

Goal: validate versioned custom records without scripts or host access.

Deliverables:
- Field kinds, requiredness, ranges, lengths, cardinality, and references.
- Schema self-validation and deterministic compatibility reports.
- Mandatory lifecycle metadata whose compatibility rules cannot silently make a
  sensitive field public, permanent, searchable, or non-erasable.

Verification: missing/extra/wrong fields, contradictory constraints, duplicate
IDs, recursive schema bombs, deterministic diagnostics, and properties pass.

Exit criteria: invalid or ambiguous schemas cannot activate. `v0.5.0
implementation stop reached. Run pentest for this exact commit.`

## `0.6.0` — Deterministic Bounded Codec

Status: planned.

Setup: specify canonical type/version tags, lengths, integers, collection order,
exact consumption, unknown-version handling, and decoder budgets.

Goal: safely persist and exchange stable internal envelopes.

Deliverables:
- Allocation-aware canonical encode/decode traits and structural error codes.
- Known-answer corpus and forward-compatibility rejection rules.

Verification: round trips, every-byte truncation, non-minimal/trailing/unknown
input, deep nesting, differential decoding, fuzzing, and regression seeds pass.

Exit criteria: each admitted value has one encoding and malformed bytes cannot
cause partial acceptance. `v0.6.0 implementation stop reached. Run pentest for this exact commit.`

## `0.7.0` — Context And Command Envelope

Status: planned.
<!-- vitheim-invariant VIT-INV-010 0.7.0 -->

Setup: enumerate mandatory tenant, actor, authentication, target, version,
idempotency, time, client, correlation, causation, and policy facts.

Goal: bind every requested mutation to complete security context.

Deliverables:
- Typestated decision context and immutable versioned command envelope.
- Canonical codec integration and redacted diagnostics.
- Immutable `TenantScope` embedded in every authority-bearing target and port
  request; there is no tenantless overload or bare-record return path.

Verification: missing/mismatched tenant, spoofed actor, duplicate key, wrong
target/version, oversized payload, compile-fail builder, and codec tests pass.

Exit criteria: incomplete or ambiguous commands are unrepresentable.
`v0.7.0 implementation stop reached. Run pentest for this exact commit.`

## `0.8.0` — Event Envelope

Status: planned.
<!-- vitheim-invariant VIT-INV-011 0.8.0 -->
<!-- vitheim-invariant VIT-INV-033 0.8.0 -->

Setup: define event authority, stream/partition ordering, valid/recorded times,
causality, immutable schema identity/version, integrity predecessor, metadata
budgets, and a strict ban on sensitive values in searchable/integrity metadata.

Goal: represent immutable attributable facts without accepting caller forgery.

Deliverables:
- Event envelope and accepted-event construction boundary.
- Immutable event-schema registry, canonical representation, compatibility
  policy, and unknown-schema quarantine contract.

Verification: tenant/stream mismatch, invalid positions/times, missing causality,
metadata exhaustion, tamper, ordering properties, and round trips pass.

Exit criteria: facts are immutable, attributable, ordered, and tenant-bound.
`v0.8.0 implementation stop reached. Run pentest for this exact commit.`

## `0.9.0` — Sensitive Payload Lifecycle

Status: planned.
<!-- vitheim-invariant VIT-INV-034 0.9.0 -->

Setup: separate immutable event metadata from encrypted or externally erasable
sensitive payloads; define classification, retention, tombstone, crypto-erasure,
payload-key destruction, original plaintext/ciphertext hashes, legal holds, and
rebuild behavior without erased plaintext. Define a neutral N1 tenant-data-
surface lifecycle descriptor vocabulary for tenant key, data classification,
authority/derivation, retention/hold/erasure, residency, backup/external-copy,
key ownership, rebuild, and disposition behavior. Earlier surface-owning crates
emit these descriptors without importing the later Phase F registry.

Goal: make privacy and erasure structural before event schemas become permanent.

Deliverables: sensitive-payload reference/value model, classification enforcement,
erasable store port with memory fake, tombstone proof, and redacted rebuild
placeholder; neutral bounded lifecycle descriptor schema and inventory fixture.
Idempotency records, integrity links, outbox routing metadata, telemetry labels,
and search keys may contain only explicitly safe references.
Every later-created tenant-data surface—including proposal/staging rows,
authority-registry and signer requests, commit attestations, command status,
checkpoint/archive/export and recovery evidence—must consume the same neutral
lifecycle descriptor and may not duplicate classified plaintext outside the
governed encrypted/externally erasable store. Immutable auditability is
provided by non-sensitive digests and erased-payload tombstones, not retained
plaintext.
The lifecycle port must also support an opaque reference-use identity,
predecessor-linked exact membership root and authenticated non-reference proof
across live/retained hot, checkpoint, archive, restore, retention and hold
authorities. Later proposal/event users may add/remove only their own exact
membership; terminal proposal state or a process-local reference count never
authorizes transfer, release, key destruction or erasure. Transfer response
loss remains a live use until reconciled.
The port exposes bounded maintenance-obligation classes and a stable handoff
identity so later command owners can transfer retained membership, transfer-
unknown, archive-proof, legal-hold, release, key-destruction, tombstone and
compaction work into a long-lived tenant lifecycle ledger without changing the
payload reference or erasure meaning. Exactly one short- or long-lived capacity
owner exists throughout the handoff.

Verification: classification downgrade, plaintext in metadata/log/index/receipt,
hash substitution, held-data erasure, key destruction, double erasure, missing
payload replay, shared proposal/event reference, transfer response loss,
early/double release, capacity-handoff duplication/loss, cleanup starvation,
rebuild-after-erasure, descriptor incompatibility, and forbidden
outward Phase F dependency tests pass.

Exit criteria: erasure can remove recoverable plaintext without rewriting event
authority or hiding that a classified payload existed, and pre-`0.153.0` crates
can describe lifecycle surfaces through an inward foundation contract.
`v0.9.0 implementation stop reached. Run pentest for this exact commit.`

## `0.10.0` — Pure Aggregate Framework

Status: planned.
<!-- vitheim-invariant VIT-INV-035 0.10.0 -->

Setup: define pure decide/evolve contracts, rejection semantics, state version,
event-batch bounds, replay limits, and corruption behavior.

Goal: standardize deterministic state change before persistence exists.

Deliverables:
- Aggregate traits, bounded event batches, and replay driver.
- Reusable determinism/state-machine testkit.

Verification: decide-twice, prefix replay, invalid sequences, version mismatch,
rejection-no-mutation, exhaustion, model, and fuzz sequence tests pass.

Exit criteria: equal inputs yield equal outputs and replay is bounded.
`v0.10.0 implementation stop reached. Run pentest for this exact commit.`

## `0.11.0` — In-Memory Incident Vertical Slice

Status: planned.

Setup: constrain the incident model to create/assign, explicit authorization
facts, in-memory journal/projection/audit, and a non-production CLI.

Goal: prove command-to-event-to-projection-to-replay flow end to end.

Deliverables:
- Minimal incident aggregate, dispatcher, memory journal, projection, and audit.
- Bounded demo CLI plus projection teardown/rebuild fixtures.

Verification: unauthorized/wrong-tenant/stale/duplicate commands, corrupt replay,
rebuild equivalence, exhaustion, golden scenarios, and sequence fuzzing pass.
Twin tenants deliberately reuse local IDs to prove scope is structural.

Exit criteria: the vertical slice is deterministic and truthfully in-memory.
`v0.11.0 implementation stop reached. Run pentest for this exact commit.`
