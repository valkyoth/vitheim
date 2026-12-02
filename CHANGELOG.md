# Changelog

All notable Vitheim changes are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and releases use
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Unreleased

### Changed

- Every version now goes through private pentest intake, a permanent finding
  disposition, final local checks and green GitHub CI on the exact SHA to tag.
  CI fixes and retests stay in the versioned report across candidate commits.

- Started the `0.1.0` baseline refresh with Rust 1.100.1, cargo-deny 0.22.2
  and cargo-audit 0.23.0. Weekly CI and release readiness check upstream
  versions. CI compares the committed SPDX document with a fresh workspace SBOM.
- Revised the release order to refresh tools and close reopened `0.1.0`
  before `0.2.0` admission. Phase A now specifies candidate-bound readiness,
  historical evidence checks and a two-release acceptance fixture.
- Advanced the selected profile to generation 3 with explicit session and
  API certification prerequisites. Defined production evidence coverage for
  independent features, the PostgreSQL recovery scope, and the API-only exit
  when the SDK and subscriptions are deferred.

### Added

- Added a generated, 425-row `SelectedProfileManifestV1` that makes the
  mandatory, optional-selected, deferred, and unsupported production closure
  executable. It now carries zero-or-more capability dependencies,
  `DeclaredMinimum`/`PackageExact` review state, multiple delivery checkpoints,
  required claims, runtime profiles, executable owners, retests,
  skip/successor rules, and support boundaries; graph-wide validation rejects
  cycles and incomplete selected or optional claim closures.
- Advanced `SelectedProfileManifestV1` to generation 2, preserving
  independently generated minimum dependencies beside PackageExact edges.
  Exact work packages cannot remove a reviewed edge without an approved
  dependency-supersession security record, and all prerequisites must remain
  numerically earlier than their owner stop.
- Added checked `ImplementationWorkPackageV1` entry certificates, the first
  `0.2.0` work package, a reviewed critical-model minimum, expanded
  `ExecutableModelBindingV1` records, and executable source-symbol and test
  inventories so
  small-pass, changed-path, exact-prerequisite, prospective criticality,
  stable-owner, and test-resolution rules fail closed before implementation.
- Advanced `ExecutableTestInventoryV1` to generation 2 and added executable
  test-evidence bindings plus negative planning-policy fixtures. Registered
  tests now resolve through the symbol inventory and a project-owned exact-ID
  list/run protocol; implemented tests bind and verify source, runner,
  toolchain, candidate commit, result, and evidence digests.
- Closed the final confirmation review without expanding the 425-stop
  roadmap. The plan now makes `0.2.0` the explicit execution frontier, defines
  its planned-to-implementing-to-evidenced-to-pentest handoff, and permits a
  future split only when implementation proves an independent delivery or
  security boundary.
- Added reopened-`0.1.0` review-input provenance: reconcile the report's stated
  revision and file inventory against the actual workspace, classify stale or
  mixed snapshots, and require reproduction before a review can change roadmap
  or support authority.
- Corrected the planned `0.2.0` package to generation 2 so typed IDs, checked
  time/durations and stable errors share one explicit three-primitive-crate
  boundary with a thin facade, complete transition/evidence allowlist, bounded
  foundation owner and thirteen planned test IDs. Added
  `WorkPackageClosureV1` to block an internally impossible handoff.
- Advanced `WorkPackageClosureV1` to generation 2 and made package closure
  exact and bidirectional. Normalized crate, path, test and verification sets
  plus package generation must match; negative fixtures reject omissions,
  undeclared additions, substitutions, generation drift, and package-only or
  closure-only orphans.
- Recorded the final planning-closure confirmation against `8adf4ed`. It
  reproduced every closure control, found no new implementation or version
  gap, and leaves `0.2.0` as the sole planned frontier without advancing its
  implementation, pentest, release, or support evidence.
- Made the zero-third-party-dependency Hosted feasibility decision at
  `0.38.0` a fixed-budget go/no-go gate: unavailable safe primitives make the
  affected production profile Unsupported instead of starting open-ended
  protocol/runtime reimplementation.
- Corrected default `0.414.0` to certify dynamic-retirement refusal,
  installed/disabled built-in state, retained historical readability, and
  separation from tenant deletion and plugin uninstall. Destructive
  retirement remains an Unsupported advanced program requiring a future
  explicitly selected successor.
- Moved `0.102.0–0.118.0` into a distinct service-foundation increment, made
  search/knowledge `0.286.0–0.300.0` shared by both delivery checkpoints, and
  made the combined production closure depend explicitly on every promoted
  optional profile.
- Corrected production integration chronology: `0.119.0–0.121.0` is an
  undeployable static-identity PostgreSQL test slice, while `0.225.0` certifies
  the first real OIDC/policy-authenticated incident path from already
  implemented owners.
- Put mandatory PostgreSQL at `0.57.0` before optional SQLite at `0.58.0`,
  corrected Phase C scope through `0.74.0`, and introduced independently
  operable service-operations and security/asset-operations evidence
  checkpoints without weakening the combined `1.0.0` promise.
- Normalized the complete pre-production roadmap to 424 contiguous minor
  releases, `0.1.0–0.424.0`, with one independently implementable, testable,
  reviewable, and pentestable stop per minor. Planned patch families were
  removed; `0.N.P` is now reserved for corrective maintenance after `0.N.0`
  has an implementation commit.
- Added the normative release-granularity standard, including the
  implementation-entry work-package certificate, cumulative-ledger rules,
  certification/decision boundaries, and mandatory split criteria when one
  stop exposes independently shippable authority, schema, adapter, rollback,
  or pentest work.
- Audited all 229 existing release stops against a one-authority/one-boundary
  small-loop rule and split 18 overloaded families into 65 focused stops.
  Subsequent gap, coherence, and authority reviews expanded the same rule to
  the current 425-stop catalog, including separate passes for quota/atomic
  work/law governance, storage capability/conformance/migration/import,
  workflow HA, production decisions, packaging, HA, DR, load/chaos, and
  pentest remediation.
- Added normative evidence and roadmap governance: specified, implementing,
  implemented, conditional, supported, and unsupported are distinct states;
  documentation alone cannot satisfy an implementation exit; and support
  claims must bind exact executable owners and immutable evidence.
- Corrected the canonical roadmap to 425 exact pentestable stops (424
  pre-production minors and one production stop), assigned a single generated
  manifest at reopened `0.1.0`, and included every decision through `0.398.0`
  in the pre-production scope.
- Required focused, owner-scoped normative protocol packages before each first
  implementation while preserving the detailed phase ledgers, and narrowed
  default `1.0.0` profiles without removing experimental milestones.
- Replaced conflicting Phase B/Phase C lock prose with a versioned
  `GlobalTransactionLockRankCatalogV1`, activation fencing for legacy writers
  and static phase/adapter-trace validation. Made
  PayloadMaintenanceHandoffPending explicit, including a canonical no-handoff
  proof for reference-free commands, and closed lifecycle capacity through
  stable reservation sets, predecessor-linked settlements, verified archive
  replay, physical deletion and an absorbing terminal-release term.
- Added a conserved handoff from short-lived `P_claim` into tenant-scoped
  PayloadLifecycleMaintenanceCapacity so retained events and legal holds do not
  pin command `c_max` or lose cleanup funding. Extended the canonical lock
  order through payload membership, lifecycle ledger, time ratchet and journal
  rows, and required CommitCutRecordedTime conformance for SQLite, PostgreSQL,
  MySQL, MongoDB and SurrealDB before DomainAggregateTarget support.
- Made recovery admission cardinality-safe: distinct payload references are
  funded through `P_claim`, signer members/partials and quorum import through
  `S_claim`. Added exact PayloadReferenceUseClaim ownership and release proof,
  a rollback-resistant journal recorded-time ratchet with explicit commit-cut
  semantics, and CanonicalNoDomainEventChain for non-domain targets while zero-
  event domain batches reject.
- Extended recovery proposals through the Phase A erasable-payload lifecycle:
  classified plaintext stays out of registry/signer/status/archive evidence,
  while opaque references, residency/hold policy and erasure tombstones remain
  bound. Added authoritative recorded-time and predecessor-chain finalization,
  independent command/idempotency identity constraints, and pre-funded
  threshold or root-authorized signer-loss recovery with a fail-closed
  CommitReceiptSignerRecoveryRequired state.
- Closed the recovery command/finalization trust gaps with an exactly-one
  domain-stream/control-owner/no-aggregate target, Phase B decomposition for
  multi-target work, registry-signed complete semantic event descriptors,
  unique multi-stage retry/status and a last-cancellable ProposalPrepared
  boundary. Added realizable trusted-reader, backend-authenticated and hosted-
  runtime commit-attestation profiles that bind backend continuity and the
  committed descriptor/envelope/result evidence; caller bytes are never proof.
- Separated non-authoritative recovery proposals structurally from immutable
  event history; added loss-safe initial claim acquisition, an explicit
  post-commit finalization signer protocol, and protected orphan cleanup for
  failed claim-history publications. Extended version gates, accounting,
  restore, HA, load, audit and pentest coverage for each lifecycle.
- Completed the portable recovery-registry authority model with explicit
  ObservationBlocked, FenceAnchorPending, absorbing AuthorityFenced and
  RestoreUnready states; structurally coupled operational admission to
  per-kind and per-scope `c_max`; added signed local-finalization settlement;
  and bounded claim history through exact-set checkpoint/archive replay,
  unavailable-history refusal and production load/failover gates.
- Replaced the impossible external-registry/local-database atomic CAS with a
  portable operational-claim drain and prepare/confirm/reconcile protocol.
  Added typed response-loss recovery for observation registration,
  cancellation, terminalization and fence anchoring; separated transient
  unresolved states from authenticated permanent seals; and specified the
  observation-registry authority port and cross-adapter conformance profile.
- Closed recovery rollback after an observed pointer contradiction with an
  independent intent registry, sealed zero-unresolved completeness frontier,
  and restore fencing-epoch CAS. Added distinct `E_m→J_m→F_m` archive
  commands, exact bounded evidence-maintenance equations with first-route
  escrow, and a pinned non-TOFU `P_0` trust-root ceremony with deterministic
  offline signing and single-use receipt import.
- Rooted replacement recovery in signed, tenant-bound `P_0` with explicit
  CanonicalNoPredecessor; added an absorbing evidence-backed recovery-
  equivocation fence and made signed pointer reconciliation the sole
  ActivatedPendingPointerWitness→Operational transition. Bootstrap now imports
  a pre-signed receipt under separate funding, while Fenced retains a closed
  evidence-maintenance/archive/anchor path that cannot change authority.
- Added immutable Open→SealPending→Sealed custody-transfer fencing so delayed
  chunks, stale credentials, multipart retries, overwrites, and finalization
  cannot invalidate the exact receipt required for Commit.
- Added unclamped evaluator reassessment, explicit capacity deficits, a
  protected emergency/quarantine reserve, readiness fencing, and separately
  authorized provision/delete/migrate remediation.
- Wired stable pessimistic cumulative-budget charges into every destination
  custody admission with exact-retry joins, checkpoint settlement, and
  non-borrowable Recovery capacity.
- Added platform-bounded, separately authorized retained-unknown resolution
  for confirmed presence, verified deletion, or permanent unresolvability
  while preserving the original quarantine and legal-hold decision.
- Closed final deficit conservation with checked EffectiveCharge, atomic
  DeficitSettlement, response-loss/restore accounting and typed remediation
  continuations beyond the historical maximum only when fully covered.
- Completed the deficit-remediation and retained-unknown-resolution
  authorization families with destination admission, expiry, scoped
  revocation, inbox/tombstone, first-terminal outcomes and SoD/legal-hold
  rechecks.
- Added bounded pre-Begin admission charging whose exact winning reservation
  transfers atomically into the new lineage budget, with protected recovery
  and proved-no-Begin cleanup for losing candidates.
- Required permanent provider proof that an old seal/completion can never
  succeed before SealPending may reopen under a newer fence.
- Added a total deficit-remediation action/continuation matrix, bounded attempt
  state, explicit permanent-retention authority and a named full-charge
  permanently fenced custody member.
- Split completed release lineages by residual-custody presence and added
  independent residual obligations carrying surviving member, budget,
  authorization, deficit, fence and capacity provenance.
- Made losing pre-Begin cleanup exact-candidate scoped under a durable winner
  mapping with non-aliasing activation and cleanup settlement identities.
- Split asynchronous deficit remediation into authority-consuming Begin and
  same-effect Complete commands, with no redispatch and separate destructive
  finalization authority.
- Changed residual custody to one isolated obligation/budget slice per member
  under an exact membership root and aggregate terminalization budget.
- Added a generationed lineage/residual routing head that linearizes every
  destination authorization, resolution, evidence, checkpoint, and GC owner
  during final Commit.
- Made broker-only Dispatch the destructive-effect legal/policy cut, with
  current epoch checks, one-use capability redemption and irreversible
  EffectDispatched/Unknown history before provider traffic.
- Made residual membership roots structurally immutable by separating child
  disposition, child budget and aggregate counters into versioned atomic state
  and settlement rows.
- Defined routing generation 1 as an explicit winning-Begin transaction result;
  absence is never treated as LineageOwned and Replan cannot recreate it.
- Added a cumulative residual-state head with signed externally anchored
  checkpoints so coordinated child/aggregate rollback cannot restore cleanly.
- Made MarkEligible and final Commit bind a complete remediation-attempt-set
  root and refuse every nonterminal provider effect, capability, or
  reconciliation obligation.
- Defined empty residual aggregate state with an authenticated
  NoneCanonicalEmpty tag rather than row absence.
- Added governed provider effect-conformance profiles, results, and
  authenticated definitely-no-effect evidence with adversarial adapter gates.
- Closed every remediation-attempt-set writer under one canonical lock order
  and atomic mutation/head transition, including authorization, capability,
  evidence, reconciliation and history lifecycle.
- Made post-eligibility security mutations invalidate CommitEligible to
  structurally distinct PreparingRevalidationRequired with mandatory
  invalidation/root bindings; PreparingOpen alone admits new effect or
  publication work.
- Made every further restrictive mutation advance that required state through
  a non-wrapping epoch/sequence, immutable advance record and cumulative
  commitment/checkpoint, so revalidation can bind the latest root without
  blocking security processing.
- Fixed finite-counter exhaustion semantics: Begin/Replan now proves `u128`
  headroom for every lifetime writer, the terminal value is reserved for an
  absorbing exhaustion fence, and no plan claims an unrepresentable final
  mutation.
- Added a lineage-wide, class-bucketed counter-capacity state and immutable
  exact-once writer charges, coupling each admitted count to its mutation,
  head, result, audit and outbox across retry, Replan, compaction and restore.
- Corrected counter-capacity conservation to include authoritative reserved
  quantities, with atomic remaining→reserved admission, selected-leg
  consumption, unused-leg release and integrity-committed settlement history.
- Defined dedicated capacity-charge checkpoints and a predecessor-linked
  archive-replay head with exact-set replay/conflict proofs, atomic verified
  compaction, fail-closed historical unavailability and Replan/restore
  continuity across archived charges.
- Closed capacity-archive publication with typed bounded lifecycle ownership,
  independently witnessed precommit rollback protection and capacity-proved
  paired checkpoint/replay-head sequence domains.
- Unified every capacity-archive writer under one guard-aware lock order,
  routed all witness outcomes through one exact-charge disposition importer,
  governed witness backend semantics and made archive exhaustion one atomic
  sequence-pair fence.
- Made witness commitments an acyclic proposal→receipt→Reconcile→Commit graph,
  exposed the exact core/query charge equation, bounded unknown-state
  queries with one-shot process-local permits and aligned trace tests with
  ordinary-row omission.
- Made capacity-archive guards generational so Commit/abort atomically opens
  the next archive cycle, gave Prepare the sole witness-submission permit, and
  closed every query outcome with exact-once concurrency settlement,
  writer-derived identity and trusted-time backoff.
- Ordered witness submission strictly after the winning Prepare commit,
  replaced status-based abort rollover with an authority-side permanent
  proposal seal and equivocation fence, and made every query admission escrow
  immutable capacity for its eventual terminalization and settlement.
- Funded AbortDrain completion before its seal permit, added a bounded typed
  seal-status query lane for response loss/failover/restore, and split charge
  conservation plus canonical results across every abort terminal route.
- Made witness-authority equivocation permanently absorbing for the old
  lineage/identity, forbade ClearFence and receipt selection, and specified
  independent retirement plus conservative fresh-identity/fresh-lineage
  re-anchoring before production.
- Linearized that re-anchoring through one fence-keyed replacement head/current
  pointer, funded its closed post-fence writer matrix from parent Recovery and
  defined rollback-detectable source-outbox/destination-inbox capacity transfer
  with explicit reservation mapping or permanent quarantine.
- Added a dedicated exact-set recovery checkpoint/publication/replay/restore
  lifecycle and monotonic external current-pointer chain, collapsed retirement
  to one writer/charge/head advance, and moved the full replacement test corpus
  into the implementing Phase C milestone.
- Made that recovery graph explicitly acyclic with staggered
  `C_n→P_(n-1), H_n→C_n, P_n→H_n` generations and a generated schema/hash-DAG;
  added typed checkpoint, pointer publication/query and restore operations;
  and required authenticated cross-owner non-reference before recovery orphan
  or garbage collection.
- Restricted provider execution to one persisted application-level
  transmission claim; timeout, crash, lease loss or takeover is query-only and
  provider deduplication never authorizes application resend.
- Declared the specialized provider transmission claim a VIT-INV-006
  realization: one winning trusted executor receives unreconstructable
  process-local permit material, while durable claim/digest/status remains
  non-bearer evidence and retries return no permit.
- Made every custody Replan repeat aggregate backend feasibility and atomically
  reserve replacement, future-Commit and retained-history capacity under a
  non-resettable cumulative plan-lineage budget with authenticated compaction.
- Added independently authorized permanent Unknown-transfer quarantine:
  convert the full pending maximum into a fenced custody member, retain legal-
  hold evidence, require wholly new Replan capacity and never auto-refund late
  evidence.
- Closed publication admission with the current PreparingOpen attempt and added
  typed no-write AttemptClosed results before upload or verification work.
- Bound pinned cost evaluators to binary and conformance-corpus digests, added
  node readiness and emergency distrust, and required independently authorized
  migration that cannot lower the existing reservation.
- Closed the reconciled-reservation dead end with monotonic custody-release
  plans and independently authorized Replan/Abandon actions; replacement
  atomically fences old attempts, grants and publication receipts and never
  recreates or double-releases a reservation.
- Reused the governed backend-storage cost-profile lineage for custody
  reservations, pinning exact evaluator dependencies across succession,
  draining incompatible/weakening transitions and enforcing streaming charge
  caps with atomic bounded extension before additional bytes.
- Added durable plan-bound commit eligibility so Commit, Replan and Abandon
  race on one attempt row and orphan admission is permitted only after
  Superseded or Abandoned—not because Commit authority is absent, expired or
  revoked.
- Split external manifest proposal publication from active-manifest authority
  with explicit operational-active and transition-candidate local heads,
  durable per-witness reconciliation, protected attempt-completion capacity
  and separate proposal/active external high-watermarks.
- Specified the activation fence as a linearizable port with authenticated
  request/receipt/status, consensus and anti-rollback requirements; bounded
  profiles to one tenant/deployment attempt and chose fail-closed new-identity
  reprovisioning after root loss or full compromise for `1.0.0`.
- Split corruption-control accounting into an irreversible lifetime-work budget
  and reclaimable physical-capacity ledger, with distinct bytes-processed and
  bytes-stored dimensions, kind-specific transfers and conservation equations.
- Added signed backend storage-cost profiles and atomic Recovery-parent/child
  double-entry capacity transfers so destination imports are re-costed and a
  child release cannot leak or duplicate its parent credit.
- Closed second-order recovery semantics: fence request IDs and final status
  are immutable across compaction, lost-root replacement inherits no authority,
  storage costing uses checked rational golden vectors, and a timed-out logical
  capacity operation cannot mint a second transfer or trigger guessed repair.
- Added an independently rooted Pending/Retired/EvidenceUnavailable deployment-
  retirement protocol so lost-root recovery cannot deadlock: unavailable old
  custody stays quarantined while a genuinely empty new identity may bootstrap.
- Unified Activated, Aborted and PermanentlyUnresolved under one transition-
  terminal governance CAS; governed storage-cost profile succession and bounded
  parent-ledger restore verification now have explicit versioned gates.
- Hardened irreversible retirement and bounded capacity work with a six-state
  single-use retirement grant, genesis fence and completion reserve; a
  whole-delta resumable re-cost campaign; a bounded symbolic cost classifier;
  and complete verification-capacity reservation before parent checkpoints
  become restorable.
- Closed the next accounting/locking refinements: invalid or unverifiable cost
  profiles are terminal no-write rather than authorizable weakening; live
  re-costing uses an epoch-cut post-cut log and reversible pending-successor
  charges; explicit abort owns stable inverse transfers; and the atomic
  retirement fence/reserve bundle is first in the universal lock order.
- Closed re-cost campaign conservation and terminalization gaps with an
  explicit campaign-RecostPending parent aggregate, one parent/selector active
  slot, a total Fenced recovery/quarantine protocol, bounded post-cut folding,
  atomic current-authority consumption and durable physical migration-
  workspace reservation before selector activation.
- Closed the remaining re-cost lifecycle edges: pre-reservation releases now
  tombstone without successor credit, recovery returns to its bounded prior
  state, campaign and mutation-fence states share one terminal checkpoint, and
  workspace cleanup/settlement plus permanent quarantine have explicit
  operational and one-shot authority lifecycles.
- Closed workspace/campaign cut and accounting gaps: workspaces are exact
  Recovery-parent members funded/released by stable transfers; verification
  binds one closed logical/physical cut; terminal cleanup safely serializes
  after slot clearing; and permanent-quarantine revocation now requires
  destination apply while quarantined capacity remains wholly encumbered.
- Hardened that contract with immutable workspace original totals, monotonic
  per-leg release accounting, a protected bounded cleanup scheduler/backlog,
  and first-terminal-wins quarantine authorization outcomes across every state.
- Closed post-activation workspace custody with bounded unknown-deletion
  reconciliation, independently authorized no-credit permanent retention and
  one atomic whole-member CustodyReleased settlement across both ledgers.
- Completed that closure for aborted cleanup, fully typed retention and
  two-stage lineage-release authority, deterministic combined locking and an
  aggregate backend transaction maximum.
- Made lineage begin/final release explicit typed command boundaries and
  completed issuer-side revocation plus six-state destination behavior for
  retention and custody-release grants.
- Restricted custody publishers to non-authoritative staged/verified receipts,
  made final Commit atomically install the archive head with hot-row deletion,
  and required deletion or charged custody transfer before workspace credit.
- Required Begin-time custody transfer reservations, governed cross-dimension
  custody costing, and a typed publication lifecycle that excludes Commit from
  orphan collection and garbage collection races.
- Added a non-recursive publication-profile trust anchor, explicit bootstrap/
  rotation/checkpoint/high-watermark operations, successor compatibility
  decisions and a monotonic emergency-distrust ratchet rechecked at final
  activation, with one governance-root external CAS fence serializing profile
  change, distrust and manifest activation.
- Froze one shared fence-before-lineage lock-rank type with adapter acquisition-
  trace tests and complete settlement participation by obligation, fence,
  lineage, checkpoint and custody authority.
- Routed physical-capacity release through ReleasePending, authenticated local
  settlement journal, verified archive membership and exact deletion so
  occupied capacity cannot be released or resurrected prematurely.
- Added externally published and verified source-manifest checkpoints so a
  locally consistent older snapshot cannot roll back the authoritative current
  head without failing the external high-watermark check.
- Added an obligation-wide corruption-control lineage with bounded episode
  count, cumulative cross-scope work/capacity counters, permanent quarantine,
  checkpointed exact-once reserve settlement and custody-safe release.
- Canonicalized every destructive revocation intent’s issuer, signer/key,
  continuity, trusted-time, target-lifetime, reason, nonce and idempotency
  preimage fields with omission/substitution tests.
- Added an independently authorized source-manifest lineage bootstrap with one
  genesis, distinct CAS-protected operational-active and transition-candidate
  heads, authenticated committed activation records, external rollback
  resistance and fork/gap/reorder-safe restore/import selection.
- Made anchor-registry advancement atomically rebind an Open clearance scope,
  including charge-preserving AnchorSetStale terminalization of any live grant
  and attempt, so a valid scope cannot remain stranded on an old registry.
- Completed destination-local admission, pre-admission and Issued revocation,
  expiry, consumption, tombstone and CAS-race protocols for source-policy
  weakening and permanent rebuild rejection.
- Added activation-time non-borrowable corruption-control reservations and
  trusted capacity-profile/platform-bound derivation of clearance-scope maxima,
  with obligation-wide episode accounting ensuring ordinary saturation or
  repeated re-fencing cannot block/reset fencing or terminalization.
- Added one fence-wide corruption-clearance scope with a sole active
  authorization generation, immutable lifetime work maximum, cumulative
  charges and terminal Cleared, PermanentlyUnprovable or RebuildActivated
  disposition; replacement grants receive only unspent lifetime capacity.
- Made activation bind the independently initialized source-manifest head and
  create clearance-anchor registry generation zero with fixed expected source
  identities/classes, quorum, nonresponse, time and key-continuity policy.
- Replaced the terminal singleton rebuild proposal with one immutable parent,
  bounded retryable proposal attempts, at most one activated successor and an
  independently authorized, custody-justified permanent-rejection path.
- Defined a partial typed clearance-state algebra: only compatible consumed
  G-counters use checked maxima, while ceilings require equality, remaining
  capacity is derived, causal heads select one chain and accounting fields use
  one authenticated snapshot.
- Replaced self-asserted “greatest-known” clearance anchors with a
  destination-ratcheted mandatory-class/quorum registry and independently
  authenticated collection receipt.
- Defined the complete clearance authorization operation table and a unique
  durable leased attempt whose proof precharges, cursor, counters and terminal
  result survive crashes, takeover and response loss.
- Canonicalized restored consumed-work counters as the overflow-checked
  component-wise join of compatible authenticated high-watermarks.
- Added a predecessor/fence-generation-unique rebuild record with one successor
  and explicit old-evidence/new-live archive selection.
- Unified every history mutation under one deadlock-safe fence-before-budget
  lock order and made activation create a non-wrapping Healthy fence row for
  every obligation; absent fence state now fails closed.
- Added a complete single-use corruption-clearance authorization protocol with
  admission/revocation/expiry, bounded proof work, greatest-known external
  anchors and permanent fencing when completeness cannot be proven.
- Bound the exact Pending, NoHistory or NotRequested disposition and its
  evidence/policy epochs into the candidate, barrier and activation
  authorization so executors cannot substitute history treatment.
- Classified durable corruption as a Fenced operation outcome, not a
  changed-material conflict; the conflict wrapper now contains only
  authorization, revocation and recovery mismatches.
- Closed the pre-archive custody path: NotRequested now commits a canonical
  current-policy/legal-hold/evidence-floor/compliance-approved record, while
  NoHistory remains a cryptographic zero-eligibility proof.
- Added an obligation-scoped durable history-corruption fence, canonical
  result/conflict and evidence-only governed clearance that requires the exact
  activation bundle plus complete post-activation charge/result lineage.
- Unified recovery authorization errors under one closed operation-conflict
  wrapper and specified CAS-loser reread semantics so different valid
  operations on the same authorization are not changed-material conflicts.
- Made the cumulative history lineage authoritative from the first append:
  activation now creates the immutable zero-counter row beside every Pending
  obligation, initial work atomically charges both attempt and lineage budgets,
  and restore/migration cannot lazily reconstruct missing lineage.
- Closed recovery-operation representation: explicit expiry acts only on
  Issued grants, absent expiry/consumption returns typed no-write NotAdmitted,
  every operation returns one closed outcome enum, and the action union tag is
  the sole authoritative discriminator across authorization, result and
  revocation targeting.
- Closed the remaining history-recovery protocol ambiguities. Recovery
  authorizations and results now use canonical action-tagged unions; the
  authorization row has a total Absent/RevokedBeforeAdmission/Issued/Consumed/
  ExpiredUnused/RevokedUnused transition table and typed admission/expiry
  results; and the revocation wire type explicitly binds signer, key epoch,
  authentication profile and trusted-time fields.
- Prohibited history-recovery lineage-budget amendments through `1.0.0`.
  Initial cumulative ceilings must fit a versioned platform hard maximum, and
  no policy, successor grant, backend migration, restore or rollback can create
  capacity or reduce consumed counters.
- Closed history-recovery action escalation: RetryAppend now reaches only
  Appended or ManualRecoveryPending, successor exhaustion has a typed result,
  and Waive/Abandon require fresh matching authority and canonical custody
  records.
- Added cumulative obligation-lineage recovery budgets, a destination-local
  recovery-authorization revocation protocol, and commit-time retention,
  classification, legal-hold, compliance/legal approval and evidence-floor
  enforcement.
- Defined one typed, action-discriminated bootstrap-authorization revocation
  delivery/apply protocol for begin, handoff and cancellation grants. It binds
  the exact target and lifetime, isolates sequences per action, and takes
  effect only when the destination transaction commits inbox, tombstone,
  bootstrap outcome, result, audit and outbox.
- Replaced terminal `ManualRecoveryRequired` archive exhaustion with retained
  nonterminal `ManualRecoveryPending` and an independently authorized recovery
  operation. One bounded successor-budget append, evidenced waiver or evidenced
  abandonment must reach a true terminal checkpoint before cleanup.
- Split coordinator bootstrap into independently admitted begin-drain, fresh
  handoff and cancellation actions with pre-admission revocation tombstones,
  safe drain release, typed checkpoint/successor receipt and exact retry
  results.
- Made history archival crash-durable by creating Pending, NoHistory or
  NotRequested atomically with activation and prohibiting cleanup until a
  terminal obligation checkpoint.
- Completed the VIT-INV-062 coordinator-bootstrap authority protocol with a
  stable identity, closed lifecycle, independent authorization and separation
  of duties, bounded work/reservations, atomic generation/fence handoff,
  canonical result/conflict and crash/response-loss recovery.
- Registered executable terminal-history append semantics with authenticated
  provenance/scope/manifests/result, sequence/idempotency, retention,
  work/cleanup bounds and a disposition independent from irreversible
  activation.
- Standardized and machine-check the migration/import activation order as
  active-coordinator-generation→job→candidate/barrier→authorization→ordered-domain-owner→history-obligation/corruption-fence/lineage-disposition→retention/legal-hold→audit/result/outbox.

- Closed revocation-before-authorization ordering with explicit
  `AdmitMigrationImportActivationAuthorization` and a shared
  `RevokedBeforeAdmission` state. An authenticated early revocation now creates
  a permanent exact-target tombstone that delayed admission must join; sequence
  continuity is scoped per authorization/candidate lineage and the intent
  lifetime covers its target authorization.
- Removed migration-coordinator self-import ambiguity without weakening the
  VIT-LAW-009 closure. VIT-INV-062 is now the typed live, non-importable
  destination coordinator; other applicable dependencies are domain
  contributors. Nonterminal source jobs, cycles and identity collisions fail
  closed, terminal registry history is inert post-activation archive only, and
  coordinator-schema succession uses a separate predecessor-owned bootstrap.
- Closed the migration/import owner-universe ambiguity without introducing
  another authority root: `MigrationImportOwnerManifestV1` is now derived from
  the authenticated dependency closure of the currently admitted destination
  `VIT-LAW-009` tuple and manifest plus bound schema, migration-plan and
  contributor-algorithm inputs. Stale/future law generations, dependency
  omission/injection, algorithm substitution, and pseudo invariant catalogs
  fail closed.
- Defined authenticated migration/import activation revocation as an
  issuer-outbox/destination-inbox protocol with a monotonic non-wrapping
  sequence and exact retry/conflict results. Revocation becomes effective only
  through a destination-local shared-row commit: absent authority becomes
  `RevokedBeforeAdmission`, while `Issued` becomes `RevokedUnused`.
  Authorization admission, activation, revocation, and expiry therefore have
  exactly one terminal winner, and a late intent cannot reverse consumption.
- Registered migration/import control authority as `VIT-INV-062` and atomic
  domain-owner cutover as `VIT-LAW-009`, with successor generations as later
  invariant owners enter the roadmap. Trusted code derives the exact owner
  manifest from schema, migration-plan and admitted-law authority; owners
  authenticate dormant receipts through capabilities the registry can verify
  but not use to forge. A candidate-bound independently issued authorization
  closes as revoked-before-admission, consumed, expired-unused or revoked-unused
  and is tombstoned in the same local transaction that activates every selected
  domain owner plus job/result/audit/outbox, or none. Terminal failures
  permanently fence candidates and
  remote selector fallback remains unsupported.
- Added one durable operation-wide `MigrationImportWorkBudgetV1` for migrations
  and imports, with immutable job uniqueness, monotonic cumulative resource
  counters across crash/retry/failover, pessimistic precharge, admission-time
  staging/verification/result/cleanup reservations, typed fenced exhaustion,
  unchanged sources, digest-only quarantine, and protected Recovery cleanup.
- Added a cumulative per-scope drain-replay head and staged immutable archive
  publication protocol, preventing stale-checkpoint non-membership proofs and
  avoiding any database/object-store distributed-transaction assumption.
- Added a proof-to-execution drain-replay admission guard: verify against
  writer-authoritative head `H`, then lock/re-read that head and the exact key,
  check hot state, and uniquely claim execution in one local transaction.
  Head changes restart without writes; replicas and weak snapshots cannot
  authorize.
- Bounded repeated replay-head changes across one durable logical attempt,
  separated transient contention from unavailable history, froze independent
  action/idempotency uniqueness, and added fair compaction/admission scheduling
  with protected Recovery progress.
- Added a closed, fenced replay-admission-attempt lifecycle with duplicate
  joining, crash takeover, irreversible no-write terminals, checkpoint-gated
  cleanup, and bounded attempt/terminalization capacity.
- Defined the transactional attempt-capacity ledger, global lock order,
  original reservation buckets, atomic active-to-terminal transfers, and
  exact-once checkpoint/deletion settlement.
- Added bounded authenticated sparse retention for physical-deletion settlement
  evidence, preserving exact duplicate results and conservative capacity across
  hot-row compaction, restore, and migration.
- Split settlement continuity into a database-local journal head and a
  verified archive replay head, with separate CAS boundaries, exact captured-
  range compaction, and proof-head revalidation.
- Unified checkpoint and physical-deletion capacity settlements under that
  journal/archive protocol, including atomic checkpoint bundles and mixed-leg
  archive replay.
- Closed the settlement recovery-schema drift by making both heads/chains and
  coverage, exact rows, triggers/bundles/results, attempt-checkpoint linkage,
  settled/remaining legs, and conservative balances one mandatory fail-closed
  tuple. Because Vitheim never admitted a singular-head schema, such input is
  now explicitly quarantined before mutation rather than split, migrated, or
  treated as empty genesis.
- Selected bounded authenticated sparse archives for exact drain-action replay
  after compaction, with canonical result recovery, historical conflicts,
  resource-bounded proof verification, and fail-closed unavailable history.
- Closed the capacity-drain authorization lifecycle with atomic consumption,
  permanent replay tombstones, stable exact-retry results, typed conflicting
  retries, trusted-time/key/continuity ratchets, long-drain semantics, and
  checkpoint-complete failover/restore recovery.
- Added action-bound authorization for every capacity-drain transition and a
  canonical non-wrapping predecessor-linked activation record/checkpoint whose
  active-head, supersession, fence, audit, result, and outbox effects commit
  atomically and recover fail closed.
- Strengthened capacity-profile transitions so every lane, reserve, aggregate,
  storage, I/O, or worker reduction must pass through PendingDrain; aggregate
  fences derive all capable consumer lanes; recovery follows committed
  activation records and explicit high-watermarks; and fence lifecycle is
  represented only by atomic transition events.
- Added a durable lane-scoped capacity drain fence for pending charge-ledger
  profile reductions. New stage-one work must satisfy both active and pending
  limits, over-target lanes receive a typed pre-debit draining denial, existing
  obligations retain completion capacity, and fence install/clear/activation
  is expected-version serialized and recovery authenticated.
- Added an immutable VIT-INV-061-owned presentation-charge capacity-profile
  lineage with expected-version activation, governed emergency/aggregate
  resizing, drain-before-shrink semantics, physical provisioning evidence,
  downgrade fencing, and restore by authenticated profile generation rather
  than maximum numeric limit.
- Partitioned the durable topology presentation-charge ledger and its
  checkpoint/archive/compaction work by `Normal`, `Recovery`, and
  `BreakGlass` lane. Each lane now has non-borrowable row, byte, awaiting,
  backlog, I/O, and worker capacity below aggregate disk/work ceilings, so
  Normal or break-glass saturation cannot starve Recovery.
- Added monotonic topology-authorization request sequencing and bounded
  checkpoint-before-delete denial history, so compacted denials cannot become
  fresh after policy changes or grow without explicit storage/proof limits.
- Froze the complete consumer terminal-receipt envelope and five closed terminal
  outcomes; moved ongoing reconciliation into separate disposition, evidence,
  and receipt types, with a terminal-only settlement port.
- Corrected topology-authorization reservation accounting so lineage revocation
  or supersession cannot free a still-consumable receipt; added original quota-
  claim settlement, separate presentation/request/admission/outstanding
  ledgers, and a
  consumer-fenced receipt-specific revocation protocol with authenticated
  terminal receipts.
- Resolved retry-accounting ambiguity: every authenticated canonical
  presentation is rate charged before protected idempotency lookup, while each
  first-seen canonical ID/digest receives exactly one request-rate charge and
  immutable request sequence/outcome.
- Added bounded pre-authentication ingress work and authenticated
  `Normal`/`Recovery`/`BreakGlass` presentation lanes derived from endpoint,
  audience and credential/authority profile; emergency identities and
  presentation/request capacity are non-borrowable and authorized class must
  match the lane.
- Split topology-authorization presentation accounting into two durable stages:
  stage one commits the presentation debit and issues bounded internal
  single-use evidence before any protected lookup; stage two consumes that
  evidence, rechecks the mapping generation, and atomically records the logical
  request/outcome/issuance. Crashes leave an orphaned spent charge, retries
  require a fresh charge, and mapping rotation fails closed without refund.
- Assigned presentation-lane mapping ownership to VIT-INV-061 with separated
  emergency-promotion roles, and added independently provisioned,
  non-borrowable normal/recovery/break-glass listener, TLS, decode, executor,
  and pool resources under a global safety ceiling. Pre-auth routing grants no
  authorization.
- Declared the previously prose-only VIT-INV-060/061 enforcement and negative-
  test children, expanded VIT-INV-061 owned mapping/budget/charge/checkpoint
  storage and recovery state, and made the ownership checker reject undeclared
  references or duplicate enforcement/test child IDs.
- Froze the presentation-charge disposition state machine: atomic
  debit/evidence/awaiting creation, four irreversible terminal outcomes,
  checkpointed compaction preserving the original outcome, and fail-atomic
  charge-ledger saturation before protected lookup.
- Updated the not-yet-effective VIT-LAW-008@g02 canonical planning manifest to
  match the strengthened authorization model and re-authenticated its
  generation and planning-catalog digests.
- Made topology-authorization issuance one local atomic
  quota/reservation/sequence/receipt/result/outbox transaction, added exact-once
  terminal capacity settlement and caller sub-limits, and bounded chunked
  issuer-range proof decoding and verification.
- Refined topology anti-replay compaction with issuer-authenticated range
  manifests, sparse-by-default consumer commitments, deadline/time-gated dense
  eligibility, and non-borrowable normal/recovery/break-glass issuance budgets.
- Added a bounded topology-authorization anti-replay lifecycle with pre-
  allocation quotas, exact replay horizons, authenticated archival checkpoints,
  monotonic compaction high-watermarks, fail-closed unavailable-history
  behavior, storage-growth accounting, and abuse/HA/DR/soak verification.
- Added canonical topology-authorization receipt persistence and a mandatory
  backend deadline-conditional topology CAS, with atomic time/claim/topology/
  fence state, no-late-commit proofs, per-backend pause/failover conformance,
  and non-lossy migration, restore, and import requirements.
- Bound topology-mutation authorization expiry to authenticated trusted-time
  profile/epoch/continuity evidence, concrete per-class lifetime ceilings,
  fail-closed issuance, conservative consumer intervals, rollback-resistant
  time ratchets, expiry tombstones, and explicit residual-risk acceptance.
- Added independent `VIT-INV-061` topology-authorization issuance with
  issuance-time current-authority checks, immutable bounded grants, idempotent
  unknown-response recovery, independent break-glass recovery, and strict
  separation from the topology owner.
- Added challenge/sequence/generation/expiry-bound topology receipts and local
  last-observed ratchets to reject signed-old, cache-replayed, failover-rolled-
  back, or restored-old currentness evidence.
- Made topology authorization receipts profile-discriminated: orchestrator
  claims and hardware proof are mutually exclusive canonical variants.
- Added `VIT-LAW-007@g02` so dynamic topology independently gates local
  admission, readiness, dispatch, and transmission start after handoff,
  including lost-fence stale-placement tests.
- Added a closed action-authority scope matrix, bounded reusable readiness
  freshness proof, and tombstone-first replay precedence that returns only
  historical outcomes after expiry or revocation.
- Added policy- and approval-bound `TopologyMutationAuthorizationReceipt`
  with independent issuance, local receipt/profile-proof/topology-CAS/fence-
  outbox consumption, and break-glass review bindings.
- Moved topology initialization behind epoch-13 convergence and every local
  generation-2 admission, adding explicit `Uninitialized` state so no
  generation-2 transition executes before its semantic realization is active.
- Added authenticated `CatalogActivationAuthorizationReceipt` and
  `CatalogGlobalActivationResultReceipt` contracts with version/outcome/
  idempotency/replay bindings and sender-generate/receiver-verify MAC roles.
- Assigned workload action-claim issuance to an external authority port and
  atomic consumption/outcome to each protected Vitheim owner, with typed
  uncertainty, no-reissue reconciliation, and backup/restore high-watermarks.
- Made catalog activation authorization an irreversible, atomic
  `ActivationAuthorized` state with receipt/outbox persistence, active-
  generation pinning, globally serialized activate-versus-revoke recovery, and
  explicit abandon/supersede/failover/delay race tests.
- Replaced the circular topology transition with a staged
  `DormantInitialized` to `Committed` handoff: epoch 13 activates and converges
  under generation 1 before an exact rollout/artifact/manifest/local-admission
  CAS transfers exclusive authority to `VIT-INV-060`.
- Closed workload and receipt assurance gaps with online single-use
  `WorkloadLeaseActionClaim` authority, a frozen maximum exposure window and
  zero offline authority, plus three exhaustive authenticated-receipt variants
  with replay tombstones and durable integrity anchors.
- Added independent dynamic placement-topology authority (`VIT-INV-060`) with
  an artifact-authorized singleton handoff at `0.399.0`, expected-version
  successor manifests, monotonic member generations, fences, tombstones, and
  `VIT-LAW-008@g02` consumption before split-service deployment.
- Defined executable `WorkloadIdentityProofProfileV1` and
  `CatalogReceiptAuthenticationV1` decisions: hardware-attested or
  orchestrator-attested single-active-lease identity, complete lifecycle and
  clone detection, and authenticated canonical receipts rather than digest or
  transport-success authority.
- Serialized catalog candidates with per-lineage `ActiveRolloutGeneration`,
  terminal `Superseded` losers, permanent late-message rejection, and
  two-coordinator lost-response/restart testing before the first successor.
- Added durable distributed catalog rollout ownership (`VIT-INV-059`) and
  composition (`VIT-LAW-008`): immutable catalog/topology/placement manifests,
  closed process-manager states, exact prepare/convergence receipts,
  transactional outbox/inbox delivery, global activation CAS, deadline
  reconciliation, topology fencing, and emergency-distrust propagation without
  implying a distributed transaction.
- Made every `VIT-INV-058` admission owner an exact enforcement-partition
  placement generation keyed by deployment, region, service role, partition,
  and placement generation, with non-clonable workload/continuity identity,
  binary/semantic bindings, and fresh fenced admission after clone, restore,
  replacement, or region movement.
- Staged rollout bootstrap and proof across `0.25.0–0.72.0`, froze identity,
  placement, activation-policy, topology, and HA decisions at `0.371.0`,
  `0.372.0`, and `0.376.0`, and carried split-service, failover, disaster
  recovery, pentest, and production evidence through `0.404.0–1.0.0`.
- Split global platform-law lineage (`VIT-INV-057`) from independently updated
  local catalog admission, distrust, and trusted-time ratchets
  (`VIT-INV-058`); strengthened `VIT-LAW-007` with partial-rollout,
  unreachable-node, revocation-propagation, failover, and restore contracts.
- Replaced ambiguous catalog maximum versions with explicit-successor
  activation floors and a checker that proves exactly one applicable catalog
  for every implementation milestone through `1.0.0`.
- Required non-planned catalog artifacts to pass a project-owned Rust verifier
  shared with runtime, including canonical decode, digest/ancestry/predecessor,
  profile, compiled/signature trust, and exact product-scope verification.
- Defined trustworthy `BoundedWindow` time intervals, maximum uncertainty,
  clock-rollback and suspend handling, local validity ratchets, expiry
  tombstones, restore rules, and fail-closed time unavailability.
- Added `VIT-INV-057` and `VIT-LAW-007` so the active platform-law catalog has
  one lifecycle owner, expected-version activation, succession/revocation/
  emergency-distrust commands, local rollback ratchets, and explicit
  safety-floor/dispatch/transmission-start composition.
- Separated the future-inclusive planning admission superset from immutable
  milestone-scoped active catalogs, with a checked successor schedule that
  excludes future tuples and requires complete effective ancestry.
- Defined fully content-bound active-catalog payload and trust envelopes with
  exact `CompiledCatalog`/`SignedCatalog` profiles and version, scope, validity,
  signer/root, revocation, and successor fields.
- Made semantic realization enforcement stage-aware and added explicit
  positive/negative/model/fault contracts plus concrete file, enum/dispatch,
  symbol, recovery, and test-ID gates.
- Added an independently trusted law-manifest admission catalog so a canonical
  digest proves content but cannot authorize an attacker-authored generation;
  compiled or dedicated-platform-law-signed tuples now flow through
  checkpoints, storage, migrations, option decisions, restore, and production.
- Added an exhaustive law-semantic realization registry binding every
  `VIT-LSEM-*` to planned Rust transitions, typed outcomes, recovery paths, and
  exact positive/model/fault test contracts; prose interpretation and unknown
  semantics fail closed.
- Tightened composite generation structure, strict ASCII/canonical field
  validation, and `@gNN` ancestry-closure evidence with adversarial repository
  checks.
- Content-bound every law generation with a canonical
  `LawGenerationManifestV1` schema, semantic contract, resolved dependencies,
  and verified SHA-256 planning digest carried through storage, migrations,
  option freezes, recovery, and production evidence.
- Made authority proposals legal only while their milestone is planned and
  pinned every law-extension/conformance claim to the latest `@gNN` effective
  at that milestone.
- Allowed legitimate removal-only, coordinator-only, and semantics-only law
  generations while rejecting no-op generations and current semantic drift.
- Added canonical generation-by-generation composite-law history with exact
  effective dependencies, coordinators, semantics, activation/migration/
  rollback/recovery bindings, and CI rejection of future-root or latest-view
  drift.
- Added one checked authority disposition for every milestone after `0.25.0`,
  including all pre-production option decisions and `1.0.0`; proposals must
  resolve before implementation and cannot enter Phase O or production.
- Split transmission-start failure into `DefinitelyNotStarted`,
  `OutcomeUnknown`, and `StartClaimedReconciling`, with ordinary retransmission
  allowed only for proven pre-claim failure.
- Added source-side evaluator-membership delivery proof at `0.26.0`: canonical
  source topology, monotonic outbox watermarks, exact inbox receipts, topology
  fencing, and visible `MembershipDeliveryBlocked` before shard completion.
- Added declarations and full lifecycle/version/recovery governance for
  composite laws, explicit semantic enforcement-to-negative child mappings,
  split identity/provider authority roots, and the end-to-end
  `VIT-LAW-006` transmission-start boundary.
- Incorporated the latest gap review by separating one-owner invariant roots
  from composite security laws, adding independently updated authority roots,
  per-enforcement negative-test child contracts, all-document declaration
  scanning, and acyclic version-ordered lifecycle validation.
- Replaced projection-authoritative evaluator discovery with append-only
  membership journals, sealed shard generations/high-watermarks, fenced moves,
  one completion receipt per shard, a final barrier, and authoritative mismatch
  reconciliation carried through storage, HA, option, and production gates.
- Expanded `0.25.0` from a nine-row shape check into a complete declaration-
  driven ownership and lifecycle registry through `0.24.0`, with stable
  enforcement, capability, verification, recovery, and owner-fence contracts.
- Strengthened `0.26.0` with a crash-atomic evaluator invalidation campaign,
  authoritative snapshot-generation enumeration, idempotent materialization,
  concurrent credential dispositions, and terminal completeness proof.
- Added `0.25.0–0.27.0` corrective passes for a machine-checkable stable-ID
  invariant ownership registry, bounded fair evaluator re-evaluation scheduling,
  and quorum-controlled non-circular remediation-authority bootstrap/recovery.
- Added production option freezes and acceptance evidence for invariant storage
  capability coverage, evaluator surge/outage/failover behavior, independent
  recovery channels/KMS domains, manual-only providers, and recovery exercises.
- Initialized the dependency-free Rust workspace and security baseline.
- Added private `no_std` foundation crates and the `vitheim` facade.
- Added architecture, implementation, release, security, and tooling policy.
- Expanded every planned milestone from `0.1.0` through `0.424.0` and `1.0.0`
  into a version-specific implementation handoff with mechanically checked
  setup, goal, deliverables, verification, and pentest exit criteria.
- Incorporated the roadmap gap review by reopening `0.1.0`, moving structural
  tenant and release-evidence controls earlier, splitting WebAuthn review, and
  adding pre-production option-decision releases before Phase O.
- Incorporated the second roadmap review with first-consumer technology
  admission, early sensitive-payload and security-audit architecture, explicit
  hosted HA adapters, corrected cross-phase integration gates, separated API/
  SDK/import/export milestones, and explicit production-profile freeze decisions.
- Expanded the product roadmap with an API-first UI crate boundary, governed
  composable dashboards and organization-scale layouts, deeper RBAC,
  organization federation/shared spaces/managed-service delegation, a signed
  plugin storefront with Microsoft and Tenable connector packs, complete
  vulnerability management, and evidence-bound cross-domain graph correlation.
- Closed the next roadmap review by making mandatory audit crash-atomic,
  establishing early telemetry semantics, hardening generic cases and
  federation protocol evidence, assigning every intended interchange/semantic
  search adapter, and adding typed on-call, paging, notification, SLO,
  service-health, and status-communication capabilities.
- Incorporated the latest gap review with atomic command commit semantics,
  shared early provenance/four-clock primitives, in-process secret handling,
  workload authentication, production customer-measurement/paging/status paths,
  enforced threat-intelligence markings, a conditional concrete CMDB connector,
  and separately governed embedding generation. Narrowed syslog to authenticated
  alert-bearing input and made SCIM direction, STIX publication, SIEM/detection,
  and CMDB support explicit pre-production decisions.
- Closed the final architectural gap review with atomic consumer and fenced
  timer/activity/poison commit variants, authoritative measurement rollups, a
  mandatory tenant data-surface lifecycle registry, an external-issuer OAuth
  resource-server profile, strict no-plaintext-credentials-in-Wasm enforcement,
  and a governed external identity-link lifecycle.
- Refined the closed architecture without adding scope: atomic work is
  single-aggregate and local-only with distinct at-least-once dispatch/results;
  privileged workload tokens are sender constrained; external-copy disposition
  evidence carries honest proof strength; and raw measurements cannot expire
  until rollup authority is externally checkpointed and restore verified.
- Strengthened the closed roadmap without new versions: mandatory deletion now
  outranks unavailable rollup-preservation proof; remote effects have durable
  ambiguous-outcome and reconciliation semantics; and the tenant-surface
  registry has an inward descriptor, explicit backfill, and prospective gate.
- Removed the undeclared ripgrep dependency from repository verification so
  GitHub-hosted runners use portable `grep`/`git grep` policy, plan, link, SBOM,
  release-readiness, and tool-freshness checks.
- Refined the closed roadmap without new versions by separating external-effect
  lifecycle/provider truth/resolution/manual/compensation models, independently
  disposing every rollup-derived surface, and restoring mechanically checked
  Phase G network-call/crash-point verification.
- Closed the delayed-effect control gaps without adding versions: restored the
  complete compensation milestone, bound effect intents to commit-time and
  risk-based current dispatch authorization, and tied quota hold/refund/
  compensation semantics plus protected recovery capacity to the typed
  external-effect lifecycle through HA and production acceptance.
- Refined delayed execution without adding versions: scheduled work now redeems
  typed live-subject, immutable approval-grant, or scoped service-principal
  authority without impersonating offline humans; quota accounting now uses
  bounded multi-kind claims with distinct concurrency/rate/cost/storage
  settlement and fairly partitioned recovery capacity.
- Closed the final transaction-model ambiguities without adding versions:
  execution-grant lineages now have one explicit authoritative owner with
  outbox-driven dedicated issuance and revocation-safe successors, while quota
  claim sets reserve all-or-none under canonical ordering and transition or
  recover only through their exact immutable token/digest.
- Closed the remaining redemption/topology ambiguity without adding versions:
  grant attempts now linearize through a co-located fenced local guard while
  dispatch advances only the effect stream; quota sets stay in one local
  partition and wider limits use conserved hierarchical capacity leases.
  `1.0.0` explicitly rejects active/active authoritative multi-region writes.
- Closed the remaining dispatch and lease-lifecycle races without new versions:
  every authority source now supplies a monotonic local dispatch fence; expired
  hierarchical quota leases retain per-kind encumbrances through settlement or
  fenced transfer; and composite transactions share one canonical lock
  order with bounded identity-preserving deadlock retry.
- Closed the target-state and cross-partition transfer gaps without new
  versions: current-target dispatch now locks a typed co-transactional fence
  covering lifecycle and deletion/supersession epochs, while quota capacity
  moves through an explicit outbox/inbox state machine with receipt-idempotent
  local transitions, at-least-once delivery, authenticated reclaim, conservative
  double-entry accounting, and original claim/transfer lineage.
- Closed the provider-concurrency and transfer-reclassification gaps without new
  versions: remote mutations now bind an admitted conditional-write profile and
  immutable validator without pretending to be locally fenced, while capacity
  transfer freezes its complete accounting hierarchy, lane, class, residency,
  and authorization lineage.
- Closed the remaining unconditional-mutation and capacity-class escape hatches
  without new versions: reviewed unconditional mutations now redeem a one-owner,
  revocable, attempt-bounded guarded exception, while existing capacity classes
  are immutable and only future unallocated parent capacity can be resized by a
  fenced, simulated, separation-of-duties policy that preserves protected floors.
- Bounded the interval between dispatch authorization and provider transmission:
  admitted receipts now expire, recheck current fences at a single-use start
  claim, bind the exact worker/provider/request attempt, and treat an uncertain
  start as `OutcomeUnknown` instead of retryable work.
- Gave every capacity-policy lineage one parent and one atomic activation
  boundary over its co-located ledger and independently governed floor set;
  multi-parent rollout now remains conservatively under-allocated until each
  parent transition is durably acknowledged.
- Bound every transmission-start claim to one globally unique claim, exact
  worker instance and lease generation/fence; non-persisted permit material is
  returned once, while ambiguous delivery, duplicate workers, or takeover route
  to reconciliation.
- Made multi-parent capacity rollout depend on a hierarchy-root-owned canonical
  membership manifest, unchanged root epoch, complete prepared-receipt set, and
  total per-class conservation before finalization.
- Added independent protected-floor governance with a separate capability and
  approval lineage, operational-state fences, obligation simulation, platform
  minima, append-only history, and cross-command separation from policies that
  spend released capacity.
- Made root rollout finalization permission-only: every parent must freshly
  CAS-revalidate its ledger, unallocated capacity, floors, obligations, manifest,
  and current operational authority or remain conservatively blocked/reconciling.
- Located non-persisted start permits inside a trusted transmission executor
  that owns both claim and provider socket; split services exchange immutable
  instructions/status only, and transferable permit profiles remain unsupported.
- Versioned and durably ratcheted platform safety floors so stale/lower nodes,
  mixed-version rollout, downgrade, rollback, lower defaults, failover, and
  restore cannot silently release protected capacity.
- Bounded provider execution with immutable versioned profiles: executors have
  no master-key ring or general writes, redeem only exact claim-bound opaque
  secret operations, use least-privilege credentials, enforce deny-by-default
  TLS/DNS-safe egress, and run in documented tenant/account trust partitions.
- Linearized capacity rollout replacement with one monotonic active generation,
  permanent successor supersession, complete-successor rollback over current
  actual limits, conservative blocked parents, typed cancellation versus
  partial-activation supersession, and no late-message or restore reactivation.
- Fully typed platform safety-floor keys now bind accounting hierarchy, quota
  kind, unit/scale, period, lane/class, region/residency, and settlement-policy
  version; every key-set change requires a total overflow-checked non-lossy
  migration or startup fails.
- Made provider execution and credential authority revocable through one
  authoritative profile lineage, monotonic profile/account/credential/broker-
  policy epochs, atomic local successor activation, claim/redemption ordering,
  and restore anti-resurrection.
- Governed profile authority with typed control-plane lifecycle commands, signed
  exact-digest admission, semantic expansion review, risk/quorum/separation
  controls, current activation fences, and pre-activation revocation tombstones.
- Recast remote credential rotation as an evidence-driven asynchronous process
  with atomic local activation, fail-closed unknown states, bounded overlap and
  escalation, confirmed provider revocation, and restore-safe redeemability.
- Added versioned credential-capability snapshots and monotonic local epochs so
  stale, broadened, insufficient, or policy-mismatched out-of-band provider
  permission state cannot authorize privileged transmission.
- Replaced Boolean/string-set permission comparison with reviewed, versioned
  provider semantic evaluators returning equal, subset, superset, incomparable,
  or unknown and binding raw/normalized/evaluator/language/explanation evidence.
- Serialized credential rotation through one lineage owner and co-located guard,
  stable rotation/idempotency/digest identity, authorized provider-inventory
  takeover, quarantined orphan workflows, and credential-count quota accounting.
- Made superset, incomparable, or unknown permission results quarantine the
  entire credential, invalidate every handle and queued instruction, emit a
  security incident, and reject automatic widening or break-glass promotion;
  safe-subset continuation is an explicit profile decision.
- Added governed permission-evaluator lineages with signed binary/corpus
  admission, monotonic epochs, emergency revocation, immediate re-evaluation,
  and incompatible-node startup rejection.
- Added an evidence-backed quarantine resolution state machine that requires
  current evaluator/provider/epoch/consistency and separated-resolver evidence,
  creates a new capability generation, and never revives pre-resolution work.
- Added independently admitted, cleanup-only credential-remediation authority
  for rotation/takeover recovery; providers without an independent recovery
  channel fail to manual intervention instead of reusing quarantine or
  break-glass.
- Replaced the impossible blanket no-plaintext executor claim with explicit
  credential-operation profiles: signing/mTLS/HSM keys stay non-exportable,
  while bearer authorization serialization, TLS, claim, and socket live inside
  one hardened broker/executor TCB with memory canaries and honest limitations.
- Added root-owned recovery for pre-finalization cancellation after preparation:
  one complete successor over actual limits, conservative parents, no
  independent restore, idempotent restore-safe receipts, current-state/
  authority rechecks, and deadline escalation.
- Added local and GitHub verification gates without a crate publication path.
