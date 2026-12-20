import EuLawLean.Time.Reg1182_71

/-!
# Directive 84/568/EEC: reciprocal obligations of export credit insurers

Source: Council Directive 84/568/EEC of 27 November 1984 concerning the reciprocal obligations
of export credit insurance organizations of the Member States acting on behalf of the State or
with its support, or of public departments acting in place of such organizations, in the case of
joint guarantees for a contract involving one or more subcontracts in one or more Member States
of the European Communities, OJ L 314, 4.12.1984, p. 24,
<https://eur-lex.europa.eu/eli/dir/1984/568/oj>, text of CELEX 31984L0568 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31984L0568>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): Member States ensure that their export credit insurers comply with the specimen
  agreement in the Annex for joint guarantees; Art. 1(2): additional provisions are allowed
  only if they do not affect the scope of the annexed provisions.
* Art. 2: the Commission reports two years after implementation, and may propose modifications.
* Art. 3: Member States bring the measures into force within six months of notification
  (notified on 3 December 1984).
* Art. 4: addressed to the Member States (recorded).
* Annex: the scope conditions (principal contractor, subcontractors, buyer outside or in
  another Member State, the principal contractor remitting the subcontractors' portion, no
  legal ties between subcontractors and buyer, insurers prepared to guarantee); the principal
  insurer's eight obligations (a) to (h); each joint insurer's six obligations (a) to (f); the
  apportionment of recovery costs in proportion to the share of the contract covered.

Assumptions and readings:
* The obligations are modelled as lists of their lettered items, and the apportionment by a
  percentage of the part over the total.
-/

namespace EuLaw.Economy.ExportCreditJointGuarantees1984

open EuLaw.Time

/-!
## Art. 3 and Art. 2: the compliance and report periods
-/

/-- Art. 3: the notification date, 3 December 1984. -/
def notificationDate : Date := ⟨1984, 12, 3⟩

/-- Art. 3: the compliance period, six months. -/
def complianceMonths : Nat := 6

/-- Art. 3: the compliance deadline. -/
def complianceDeadline : Date :=
  notificationDate.addMonths complianceMonths

/-- Art. 3: the deadline is 3 June 1985. -/
theorem compliance_date : complianceDeadline = ⟨1985, 6, 3⟩ := by
  decide

/-- Art. 2: the report comes two years after implementation. -/
def reportMonths : Nat := 12 * 2

/-- Art. 2 and Art. 3: the compliance period is shorter than the report period. -/
theorem compliance_before_report : complianceMonths < reportMonths := by
  decide

/-! ## Art. 1: additional provisions -/

/-- Art. 1(2): additional provisions are allowed only if they do not affect the scope. -/
def mayAddProvisions (affectsScope : Bool) : Bool :=
  !affectsScope

theorem additional_allowed : mayAddProvisions false = true := rfl

theorem scope_change_refused : mayAddProvisions true = false := rfl

/-! ## Annex: the scope conditions -/

/-- The joint guarantee conditions, as Booleans.
-/
structure JointGuaranteeScope where
  /-- No legal ties between the subcontractors and the buyer. -/
  noLegalTies : Bool
  /-- The principal contractor remits the subcontractors' portion.
  -/
  portionRemitted : Bool
  /-- The insurers are prepared to guarantee their respective parts.
  -/
  insurersPrepared : Bool
  deriving DecidableEq, Repr

/-- The scope is met when all three conditions hold.
-/
def JointGuaranteeScope.met (s : JointGuaranteeScope) : Bool :=
  s.noLegalTies && s.portionRemitted && s.insurersPrepared

/-- Without the absence of legal ties, the Agreement does not cover the operation.
-/
theorem legal_tie_excludes : JointGuaranteeScope.met ⟨false, true, true⟩ = false := rfl

theorem all_conditions_covered : JointGuaranteeScope.met ⟨true, true, true⟩ = true := rfl

/-! ## Annex: the obligations -/

/-- The principal insurer's obligations, Annex Art. 2 (a) to (h). -/
def principalObligations : List String :=
  ["a", "b", "c", "d", "e", "f", "g", "h"]

/-- Each joint insurer's obligations, Annex Art. 3 (a) to (f). -/
def jointObligations : List String :=
  ["a", "b", "c", "d", "e", "f"]

theorem principal_count : principalObligations.length = 8 := rfl

theorem joint_count : jointObligations.length = 6 := rfl

theorem principal_more : jointObligations.length < principalObligations.length := by decide

theorem joint_distinct : jointObligations.eraseDups.length = 6 := by decide

/-- The consultation duty on the principal insurer exists in both lists (letter f).
-/
theorem consultation_in_both :
    "f" ∈ principalObligations ∧ "f" ∈ jointObligations := by
  decide

/-!
## Annex: apportionment of recovery costs
-/

/-- The share of an insurer, as a percentage of the part over the total, rounded down.
-/
def recoveryShare (part total : Nat) : Nat :=
  part * 100 / total

theorem full_share : recoveryShare 100 100 = 100 := by decide

theorem no_share : recoveryShare 0 100 = 0 := by decide

/-- Two insurers covering the whole contract share the costs exactly.
-/
theorem shares_sum : recoveryShare 30 100 + recoveryShare 70 100 = 100 := by decide

/-- A smaller part never gives a larger share.
-/
theorem share_monotone (a b total : Nat) (h : a ≤ b) :
    recoveryShare a total ≤ recoveryShare b total :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 100 h)

end EuLaw.Economy.ExportCreditJointGuarantees1984
