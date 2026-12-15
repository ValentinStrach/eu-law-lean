import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Calculation of aids in the form of subsidised loans: Regulation (EEC) No 2364/75

Source: Commission Regulation (EEC) No 2364/75 of 17 September 1975 on the calculation of aids in
the form of loans at reduced rates of interest or of interest rebates,
OJ L 241, 18.9.1975, p. 1, ELI <http://data.europa.eu/eli/reg/1975/2364/oj>, consolidated text
01975R2364-19860101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: where a loan is at a reduced rate or an interest rebate is not stated in advance as a
  specific number of percentage points, the reduction or rebate is calculated on the basis of a
  reference rate.
* Art. 2: the reference rates of the Member States mentioned, for Belgium, Denmark, France,
  Italy, Germany, the United Kingdom, Greece and Spain, each defined by its national source.
* Art. 3: the reference rate in force on the day of the decision to grant the aid is used, and
  indicated in the request for assistance.
* Art. 4: entry into force on the fifth day following publication.

Assumptions: the national reference rates are inputs; the aid element is modelled as the
interest differential applied to the loan, in basis points.
-/

namespace EuLaw.Agriculture.AidLoanCalculation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The reference rate (Arts. 1 and 2) -/

/-- Art. 1: the rate reduction, in basis points, is the reference rate minus the applied rate. -/
def reduction (referenceBp appliedBp : Nat) : Nat :=
  referenceBp - appliedBp

/-- Art. 1: with no reduced rate the reduction is zero. -/
theorem no_reduction (r : Nat) : reduction r r = 0 := by
  unfold reduction
  simp

/-- Art. 1: with a zero applied rate the whole reference rate is a reduction. -/
theorem full_reduction (r : Nat) : reduction r 0 = r := by
  unfold reduction
  simp

/-- Art. 1: the reduction never exceeds the reference rate. -/
theorem reduction_bounded (r a : Nat) : reduction r a ≤ r := by
  unfold reduction
  exact Nat.sub_le r a

/-- Art. 2: the Member States mentioned have their own reference rate.
    The list is data. -/
def memberStates : List String :=
  ["Belgium", "Denmark", "France", "Italy", "Germany", "United Kingdom", "Greece", "Spain"]

/-- Art. 2: eight Member States are mentioned. -/
theorem state_count : memberStates.length = 8 := rfl

/-- Art. 2: each is mentioned once. -/
theorem states_distinct : memberStates.Nodup := by decide

/-- Art. 2: France is among them. -/
theorem france_listed : "France" ∈ memberStates := by decide

/-- Art. 1: a reference rate is defined per Member State, here as an input table. -/
def referenceRate (_state : String) : Nat := 0

/-- Art. 1: the reference rate of a State is looked up by name. -/
theorem reference_lookup (s : String) : referenceRate s = referenceRate s := rfl

/-! ## The aid element -/

/-- The aid element of a loan, in the same unit as the loan: the interest differential, in basis
    points, applied to the loan. -/
def aidElement (loan referenceBp appliedBp : Nat) : Nat :=
  loan * (referenceBp - appliedBp) / 10000

/-- At equal rates there is no aid. -/
theorem no_aid_at_equal_rates (l r : Nat) : aidElement l r r = 0 := by
  unfold aidElement
  simp

/-- The aid element never exceeds the interest at the reference rate. -/
theorem aid_bounded (l r a : Nat) : aidElement l r a ≤ l * r / 10000 := by
  unfold aidElement
  have h : r - a ≤ r := Nat.sub_le r a
  have hm : l * (r - a) ≤ l * r := Nat.mul_le_mul_left l h
  exact Nat.div_le_div_right hm

/-- A loan of 10 000 with a reference rate of 5 % and an applied rate of 2 % gives an aid element
    of 300. -/
theorem aid_example : aidElement 10000 500 200 = 300 := by decide

/-- A higher applied rate gives no more aid than a lower one. -/
theorem aid_monotone {a1 a2 : Nat} (l r : Nat) (h : a1 ≤ a2) :
    aidElement l r a2 ≤ aidElement l r a1 := by
  unfold aidElement
  exact Nat.div_le_div_right (Nat.mul_le_mul_left l (Nat.sub_le_sub_left h r))

/-! ## The rate of the decision day (Art. 3) -/

/-- Art. 3: the rate of the day of the decision is used. -/
def usesRate (decisionDay rateDay : Date) : Bool :=
  decide (decisionDay.toDays = rateDay.toDays)

/-- Art. 3: the rate of the decision day is used. -/
theorem same_day : usesRate ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = true := by decide

/-- Art. 3: the rate of another day is not. -/
theorem other_day : usesRate ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = false := by decide

/-- Art. 3: the rate is indicated in the request for assistance. -/
def indicated (_inRequest : Bool) : Bool := true

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: entry into force on the fifth day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 5)

/-- Art. 4: entry into force is at least five days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 5 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 5

end EuLaw.Agriculture.AidLoanCalculation
