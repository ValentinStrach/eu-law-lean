import EuLawLean.Climate.CarbonCertification

/-!
# Registry transition, issuance and use of certified carbon units

Regulation (EU) 2024/3012, OJ L of 6 December 2024, CELEX 32024R3012.
<https://eur-lex.europa.eu/eli/reg/2024/3012/oj/eng>
English text checked on 12 December 2026. Corrigenda (01) to (04) concern other languages.

This is a decision model on an interoperable snapshot, not an implementation of a
particular registry. Identifiers represent unique units, persons, and verified output
from a given activity and accounting period. Identical output has the same identifier
across schemes, certificate renewals and migration. Previous entries include cancelled
and retired units. The caller supplies the effective certificate and monitoring facts.
-/

namespace EuLaw.Climate.CarbonRemovals

open EuLaw.Time

/-- Art. 12(1). The Commission's deadline, distinct from actual establishment. -/
def registryDeadline : Date := ⟨2028, 12, 27⟩

/-- Art. 9(3) and Art. 12(3)-(4). The registry competent for issuance. -/
inductive Registry where
  | scheme (id : Nat)
  | union
  deriving DecidableEq, Repr

/-- Art. 12(3)-(4). The switch occurs upon actual establishment, including
where it takes place before the deadline. -/
def issuer (scheme : Nat) (established : Option Date) (day : Date) : Registry :=
  if established.any (fun d => decide (d ≤ day)) then .union else .scheme scheme

/-- Art. 12(3)-(4). Once established, the Union registry supersedes every scheme. -/
theorem union_after_launch {launch day : Date} (h : launch ≤ day) (scheme : Nat) :
    issuer scheme (some launch) day = .union := by simp [issuer, h]

/-- Art. 6(5). At the end of monitoring, removed carbon is deemed released
unless permanently stored under the required safeguards or monitoring is extended
by a new certification. Soil reductions are not stored carbon. -/
def deemedReleased (kind : Kind) (monitoringEnded prolongedByCertification
    compliantPermanentStorage : Bool) : Bool :=
  monitoringEnded && !prolongedByCertification && kind != .soil &&
    !(kind == .permanent && compliantPermanentStorage)

/-- Art. 12(5). Mandatory expiry and cancellation. The test is proof of
long-term storage through continued monitoring under the applicable methodology.
This evidence is distinct from the new certification test in Art. 6(5). -/
def expires (kind : Kind) (monitoringEnded storageProvenByContinuedMonitoring : Bool) : Bool :=
  match kind with
  | .sequestration | .product => monitoringEnded && !storageProvenByContinuedMonitoring
  | .permanent | .soil => false

/-- Art. 12(5). This expiry rule cannot be invoked against a soil reduction unit. -/
theorem soil_no_storage_expiry (ended proof : Bool) : expires .soil ended proof = false := rfl

/-- Art. 12(4)-(5), Annex III(h). A unit can have one current user at most.
The snapshot also records unavailable statuses. -/
inductive Status where
  | available | allocated (user : Nat) | buffer | retired | cancelled
  deriving DecidableEq, Repr

/-- Art. 2(19)-(23) and Art. 12(4). One record denotes one metric tonne CO2e.
The output ID and the class together identify a verified quantity. -/
structure Entry where
  serial : Nat
  output : Nat
  kind : Kind
  status : Status
  deriving DecidableEq, Repr

/-- Art. 12(5). Apply the end-of-monitoring rule to the relevant activity's entry. -/
def Entry.closeMonitoring (e : Entry) (storageProven : Bool) : Entry :=
  if expires e.kind true storageProven then {e with status := .cancelled} else e

/-- Art. 1(2), Art. 12(4) and Annex III(h). Check use at the given snapshot
after applying all status changes, including any mandatory cancellation. -/
def Entry.usableBy (e : Entry) (who : Nat) (purpose : Use) : Bool :=
  decide (purpose = .unionObjectives ∧ e.status = .allocated who)

/-- Art. 12(4). No two distinct users may use the same unit simultaneously. -/
theorem single_user (e : Entry) {one two : Nat} {a b : Use}
    (h : e.usableBy one a = true) (g : e.usableBy two b = true) : one = two := by
  simp only [Entry.usableBy, decide_eq_true_eq] at h g
  exact Status.allocated.inj (h.2.symm.trans g.2)

/-- Art. 1(2). An allocation to a user does not permit third-party NDC use. -/
theorem no_third_party_ndc (e : Entry) (user : Nat) :
    e.usableBy user .thirdPartyNdc = false := by simp [Entry.usableBy]

/-- Art. 9(2)-(3). Initial certification concerns an expected result.
The updated certificate confirms an actual benefit after re-certification. -/
inductive Certificate where
  | initial
  | updated (generatedOn auditedOn issuedOn validThrough : Date)
  deriving Repr

/-- Art. 9(3) and Art. 12(4). Check recorded chronology and inclusive validity.
The named audit verifies the generated benefit and the currently effective
certificate has not been suspended or withdrawn. -/
def Certificate.supportsIssue (certificate : Certificate) (day : Date) : Bool :=
  match certificate with
  | .initial => false
  | .updated generated audited issued last =>
    decide (generated ≤ audited ∧ audited ≤ issued ∧
      issued ≤ day ∧ day ≤ last)

/-- Art. 9(3), Art. 12(4). An issue request under a scheme for a single verified
benefit. The class and amount are derived from the verified claim. -/
structure Request where
  project : Project
  verification : Verification
  certificate : Certificate
  /-- Art. 9(3), Annex II(t). Valid quantity for this output and class on
      the updated certificate. Issued units already count towards this ceiling. -/
  certifiedQuantity : Nat
  scheme : Nat
  output : Nat
  serial : Nat
  registry : Registry
  monitoringEnded : Bool
  storageProven : Bool
  deriving Repr

/-- Art. 12(4). One serial across all classes and both kinds of registry. -/
def fresh (log : List Entry) (serial : Nat) : Bool :=
  !(log.any fun e => e.serial == serial)

/-- Art. 2(19), (20), (22), (23), Art. 12(4). Count all prior issues for
this output and class. Cancellation does not restore issuance capacity. -/
def alreadyIssued (log : List Entry) (output : Nat) (kind : Kind) : Nat :=
  (log.filter fun e => e.output == output && e.kind == kind).length

/-- Art. 2(19)-(23) and Art. 12(4). Check a whole-tonne request against the
unrounded verified amount. Do not prescribe treatment of residual fractions. -/
def withinAmount (prior : Nat) (netKg : Int) : Bool :=
  decide (((prior : Int) + 1) * 1000 ≤ netKg)

/-- Art. 12(4). No whole unit can be issued against a fractional tonne alone. -/
theorem below_tonne (prior : Nat) {amount : Int} (small : amount < 1000) :
    withinAmount prior amount = false := by
  simp only [withinAmount, decide_eq_false_iff_not]
  omega

/-- Art. 3, Art. 9(3), Art. 12(3)-(5). Append one unit only on successful
assessment. The caller supplies the interoperable snapshot before this operation. -/
def issue (log : List Entry) (r : Request) (established : Option Date) (day : Date) :
    Option (List Entry) := do
  let k := r.project.claim.kind
  guard (fresh log r.serial)
  guard (r.certificate.supportsIssue day)
  guard (r.registry = issuer r.scheme established day)
  guard (r.project.eligible r.verification day)
  guard (!expires k r.monitoringEnded r.storageProven)
  let prior := alreadyIssued log r.output k
  guard (prior < r.certifiedQuantity)
  let amount ← r.project.claim.net
  guard (withinAmount prior amount)
  return ⟨r.serial, r.output, k, .available⟩ :: log

/-- Art. 9(2)-(3) and Art. 12(4). The initial audit can never suffice for issuance. -/
theorem initial_never_issues (log : List Entry) (r : Request) (launch : Option Date) (d : Date) :
    issue log {r with certificate := .initial} launch d = none := by
  by_cases h : fresh log r.serial = true <;>
    simp [issue, Certificate.supportsIssue, guard, h]

/-- Art. 12(4). The same serial can never be issued a second time,
including after a transition from a scheme to the Union registry. -/
theorem duplicate_rejected (log : List Entry) (r : Request) (launch : Option Date)
    (d : Date) (used : fresh log r.serial = false) :
    issue log r launch d = none := by
  simp [issue, used, guard]

/-- Art. 12(4). A successful insertion makes the serial unavailable even
when another registry or unit class is subsequently selected. -/
theorem inserted_not_fresh (log : List Entry) (entry : Entry) :
    fresh (entry :: log) entry.serial = false := by
  simp [fresh]

end EuLaw.Climate.CarbonRemovals
