# Implementation Work Packages And Model Bindings

Status: normative implementation-entry policy

## ImplementationWorkPackageV1

Before a stop enters `Implementing`, it must have one
`ImplementationWorkPackageV1` file under
`docs/implementation/work_packages/`. The package is a strict line-oriented
`key=value` record so project-owned shell tooling can validate it without a
third-party parser.

`docs/implementation/executable_test_inventory_v1.txt` is the corresponding
`ExecutableTestInventoryV1`. Each implemented test ID resolves to one exact
workspace symbol and one executable project-owned script runner. The runner
must list the exact stable ID through `--list-test-ids` and execute only that
registration through `--run-test-id ID`; it may wrap Cargo test or nextest,
but an unchecked Cargo target string is not a registration. `registered`
permits implementation work; `implemented` additionally requires an
`ExecutableTestEvidenceV1` row binding passed result, source and runner
digests, exact Rust toolchain, candidate commit, and evidence artifact/digest.
A planned identifier belongs in a work package or model binding with a
`planned:` marker, not in this inventory.
`docs/implementation/executable_symbol_inventory_v1.txt` likewise binds each
implemented model or persistence owner reference to an existing Rust source
file and declared symbol. A plausible-looking `crate::module::symbol` string
without that checked registration is not implementation evidence.

Required keys are:

- `schema`, `stop_id`, `package_generation`, and `status`;
- `authority_owner` and `primary_transition_or_boundary`;
- `crates_and_files`, `schema_migration`, and `external_boundary`;
- `prerequisites` and `excluded_neighbor_scope`;
- `verification_owners`, `rollback_or_refusal`, and `pentest_question`; and
- `independently_shippable_units`;
- `critical_model` plus a reviewed `critical_model_rationale`;
- `changed_path_allowlist` and `admission_base_commit`; and
- stable `test_ids`.

`docs/implementation/work_package_closure_v1.txt` is the
`WorkPackageClosureV1` generation 2 pre-entry differential. Every package has
exactly one closure row and every closure row has exactly one package. Each row
binds the exact package generation, normalized crate/file-owner set,
changed-path set, planned-test-ID set, verification-token set, and bounded
authority owner. Order is irrelevant, but additions, omissions, substitutions,
duplicates, generation drift, orphan packages, and orphan rows all fail. The
closure is independent of the package it checks: package prose cannot erase a
milestone deliverable, silently widen its scope, or omit the machinery needed
to prove it.

Authority, primary boundary, schema/migration, and external-boundary fields are
single-valued. `none` is a value, not omission. A package with two
independently shippable units fails admission and must become two minor
releases. The checker cannot infer architecture from prose; the recorded
single-unit assertion is therefore reviewed beside the exact crate/file diff,
schema delta, rollback path, and pentest question at implementation entry.

The first required package is `0.2.0`, because `0.1.0` is the reopened
repository-governance baseline and `0.2.0` is the next product implementation
stop. Later packages are added immediately before their stop starts. Any stop
whose plan status is `implementing`, `implemented`, `awaiting pentest`, or
`ready to tag` without a package is rejected.
The selected-profile generator consumes each package's status and
`crates_and_files` value as that stop's executable-owner reference and consumes
its exact comma-separated `prerequisites` as `PackageExact` dependency edges.
The independently generated `declared_minimum_dependencies` remain visible.
PackageExact must be their superset unless every removed edge has one approved
`DependencySupersessionV1` security record. Updating a package therefore
cannot silently erase reviewed architecture.

At `planned`, a package may use `planned:` test IDs and the sentinel
`not-set-until-implementing`. Before `implementing`, it freezes an existing
base commit, exact relative path roots/globs, and registered executable test
IDs. The checker compares the stop's graph edges, verifies path roots, and, for
an active implementation package, rejects changed paths outside the allowlist.
After `implementing`, every package test must be implemented with immutable
evidence. Registered runners are resolved, list-checked, and executed by the
implementation gate.
Conceptual cohesion and excluded-neighbor absence remain explicit review
questions; the checker does not pretend text proves them.

Reopened `0.1.0` must distinguish the active implementation from a closed
release when evaluating these rules. For active work, check the candidate
diff from its frozen ancestor and run its registered tests. At closure,
authenticate the admission base, closing candidate, exact package and closure
row, test inventories, toolchain and evidence digests in the release record.
For a historical package, verify the diff between those two commits and
resolve source, runner and toolchain from the closing candidate. Resolve the
pentest and test artifacts from its signed attestation or verified evidence
child. The successor's HEAD and toolchain belong to the successor's checks.

For the current `0.2.0` handoff, the state transitions are deliberately
separate:

1. Generation 2 at `planned` owns the single coherent foundation-primitives
   boundary across `vitheim-id`, `vitheim-time`, and `vitheim-error`, exposed
   only through the thin `vitheim` facade. It preserves thirteen exact
   ID/time/error/facade positive, negative, boundary, compile-fail,
   property/fuzz, redaction and dependency-direction intentions plus the unset
   admission-base sentinel; it authorizes no code claim.
2. Entry to `implementing` verifies the `0.1.0` tag and its candidate-bound
   PASS and readiness evidence, freezes an existing base commit, keeps the package's
   one-unit/path/prerequisite boundary, registers exact source owners and the
   exact `scripts/run_0_2_0_tests.sh` runner, and changes the Phase A and
   package statuses together.
3. Entry to `implemented` requires the admitted source plus passing positive,
   negative, boundary, compile-fail, fuzz/property, and redaction coverage,
   with immutable test-evidence rows and artifacts below
   `security/test-evidence/0.2.0/` for the exact candidate.
4. At `awaiting pentest`, freeze the implementation candidate for assessment.
   Move to `ready to tag` only after its scoped pentest passes, blocking
   findings close and the [readiness gate](../security/pentest/README.md)
   verifies final local checks and green GitHub CI on that candidate. Verify the
   resulting tagged closure again when admitting the next package.

The closure requires only the exact workspace version/lock/toolchain,
README, SBOM, `scripts/release_0_2_gate.sh`, release-note and
`security/pentest/v0.2.0.md` paths needed to turn that implementation into a
truthful exact-version candidate. These release artifacts cannot be smuggled
through a broad repository glob, and undeclared paths cannot be appended to the
package without advancing the independently reviewed closure contract.

The next stop does not receive an implementation package merely because
`0.2.0` is compiling. It waits for this sequence to close, which keeps the
small-pass and exact-commit security boundaries real.

## ExecutableModelBindingV1

`docs/implementation/critical_model_stops_v1.txt` is the reviewed minimum set
of already identified critical state-machine stops. It is not called complete
merely because all its rows have bindings. Each has exactly one row in
`docs/implementation/executable_model_bindings_v1.txt` containing:

- a stable model and stop ID;
- stable state/transition and invariant IDs;
- Rust owner symbols and persistence owner;
- positive, negative, model, fault, and restore test IDs; and
- binding status.

A `planned:` Rust owner is honest only while the stop is planned. The
implementation-status commit must replace it with exact stable Rust symbols
and make the registered tests executable. An adapter correspondence claim must
reference the same transitions and fault/restore IDs; prose similarity is not
correspondence evidence.

Every work package must decide `critical_model=true|false`. Aggregate,
lifecycle, lease/fence, custody, policy, external-effect, or other
authority-bearing work defaults to `true`; `false` requires a concrete reviewed
rationale. A true package must already exist in the critical registry and
binding file. Removing a stop or marking a critical transition noncritical
requires an explicit security review and successor record; it cannot be done
merely to satisfy the checker.

`scripts/check_work_package_closure.sh`,
`scripts/check_implementation_work_packages.sh`, and
`scripts/check_executable_test_inventory.sh` validate the package, model,
closure, symbol, test-registration, and test-evidence schemas, required
package/milestone coverage, reviewed critical-model coverage, exact stop
existence, uniqueness, control-ID existence, transition/test-ID uniqueness,
planned-owner honesty, package criticality, exact dependency agreement, path
roots/allowlists, stable identifier shapes, source-file/symbol registration,
runner existence/executability/listing, actual test execution, and immutable
evidence bindings. Implemented symbol and test evidence becomes mandatory when
a binding leaves `planned`.
