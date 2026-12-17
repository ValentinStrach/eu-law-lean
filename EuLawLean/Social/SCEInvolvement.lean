import EuLawLean.Time.Calendar

/-!
# Directive 2003/72/EC: employee involvement in the European Cooperative Society

Source: Council Directive 2003/72/EC of 22 July 2003 supplementing the Statute for a European
Cooperative Society with regard to the involvement of employees, OJ L 207, 18.8.2003, p. 25,
ELI <http://data.europa.eu/eli/dir/2003/72/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32003L0072>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 8(1), (2): the trigger of Arts. 3 to 7, at least 50 employees in at least two Member
  States, both boundaries proved, and the national-rules case for fewer than 50 employees or a
  single Member State, each proved.
* Art. 8(3): the two routes reopening Arts. 3 to 7 after registration, a request by one third
  of the employees (boundary proved) or the total reaching 50 employees in two Member States,
  each route proved sufficient alone.
* Art. 3(4): the special negotiating body's decisions by absolute majority of its members,
  provided that majority also represents an absolute majority of the employees, both proved
  necessary.
* Art. 3(4): the two-thirds rule for a reduction of participation rights, its boundary proved.
* Art. 3(4): the participation coverage thresholds of 25 % (merger) and 50 % (other ways),
  proved to discriminate: a 30 % participation meets the merger threshold and not the other.

## Assumptions and readings

* Shares are in basis points (25 % is 2500), counts in natural numbers.
* "Absolute majority" is the strict majority, `2 * votes > total`, so exactly half is not
  enough.
* Not modelled: the content of employee involvement (Arts. 4 to 7), the general meeting
  participation (Arts. 9 to 19), and the confidential-information and protection rules.
-/

namespace EuLaw.Social.SCEInvolvement

/-! ## Art. 8: who triggers the involvement rules -/

/-- Art. 8(1): the employee threshold, 50. -/
def employeeThreshold : Nat := 50

/-- Art. 8(1): the Member State threshold, two. -/
def memberStateThreshold : Nat := 2

/-- Art. 8(1): Arts. 3 to 7 apply with at least 50 employees in at least two Member States. -/
def involvementApplies (employees memberStates : Nat) : Bool :=
  decide (employeeThreshold ≤ employees) && decide (memberStateThreshold ≤ memberStates)

/-- Exactly 50 employees in two Member States: applies. -/
theorem at_both_limits : involvementApplies 50 2 = true := by decide

/-- 49 employees: national rules (Art. 8(2)). -/
theorem below_50 : involvementApplies 49 2 = false := by decide

/-- 50 employees in one Member State only: national rules too (Art. 8(2)). -/
theorem one_member_state : involvementApplies 50 1 = false := by decide

/-- One employee short in one dimension is enough to leave the involvement rules out. -/
theorem needs_both (e ms : Nat) (h : involvementApplies e ms = true) :
    employeeThreshold ≤ e ∧ memberStateThreshold ≤ ms := by
  simp only [involvementApplies, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2⟩

/-- Art. 8(3): a request by at least one third of the employees, rounded up, reopens Arts. 3
    to 7. The comparison `3 * requesting ≥ total` keeps it exact. -/
def oneThirdRequest (requesting total : Nat) : Bool :=
  decide (total ≤ 3 * requesting)

/-- Ten of thirty is one third: enough. -/
theorem exactly_one_third : oneThirdRequest 10 30 = true := by decide

/-- Nine of thirty is not. -/
theorem below_one_third : oneThirdRequest 9 30 = false := by decide

/-- Three of nine, also exactly one third. -/
theorem one_third_of_nine : oneThirdRequest 3 9 = true := by decide

/-- Art. 8(3): the involvement rules are reopened by the one-third request OR by the workforce
    reaching 50 employees in two Member States. -/
def reopened (oneThirdRoute reachedThreshold : Bool) : Bool :=
  oneThirdRoute || reachedThreshold

/-- The request alone reopens. -/
theorem request_alone : reopened true false = true := rfl

/-- The threshold alone reopens. -/
theorem threshold_alone : reopened false true = true := rfl

/-- Neither does not. -/
theorem neither : reopened false false = false := rfl

/-! ## Art. 3(4): majorities in the special negotiating body -/

/-- The strict majority: more than half, so exactly half is not enough. -/
def absoluteMajority (votes total : Nat) : Bool :=
  decide (total < 2 * votes)

/-- Five of ten is exactly half: not enough. -/
theorem half_not_majority : absoluteMajority 5 10 = false := by decide

/-- Six of ten is a majority. -/
theorem six_of_ten : absoluteMajority 6 10 = true := by decide

/-- Four of seven is a majority. -/
theorem four_of_seven : absoluteMajority 4 7 = true := by decide

/-- Art. 3(4): a decision needs a majority of the members AND a majority of the employees
    represented. -/
def decisionValid (memberVotes memberTotal employeeVotes employeeTotal : Nat) : Bool :=
  absoluteMajority memberVotes memberTotal && absoluteMajority employeeVotes employeeTotal

/-- Both majorities: valid. -/
theorem valid_with_both : decisionValid 6 10 6 10 = true := by decide

/-- Members' majority but employees' minority: invalid. -/
theorem invalid_without_employee_majority : decisionValid 6 10 5 10 = false := by decide

/-- The converse too. -/
theorem invalid_without_member_majority : decisionValid 5 10 6 10 = false := by decide

/-- The two-thirds rule for approving a reduction of participation rights. -/
def twoThirds (votes total : Nat) : Bool :=
  decide (2 * total ≤ 3 * votes)

/-- Six of nine is two thirds: enough. -/
theorem exactly_two_thirds : twoThirds 6 9 = true := by decide

/-- Five of nine is not. -/
theorem below_two_thirds : twoThirds 5 9 = false := by decide

/-- The participation coverage threshold: 25 % for a merger, 50 % otherwise, in basis
    points. -/
def participationThresholdBp (merger : Bool) : Nat :=
  if merger then 2500 else 5000

/-- A 30 % participation meets the merger threshold. -/
theorem thirty_pct_merger : decide (participationThresholdBp true ≤ 3000) = true := by decide

/-- It does not meet the threshold for other ways of establishing an SCE. -/
theorem thirty_pct_other : decide (participationThresholdBp false ≤ 3000) = false := by
  decide

end EuLaw.Social.SCEInvolvement
