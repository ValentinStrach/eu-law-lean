import EuLawLean.Time.Calendar

/-!
# Emoluments of the members not appointed to the Single Commission: Regulation No 423/67

Source: Regulation No 423/67/EEC, 6/67/Euratom of the Council of 25 July 1967 determining the
emoluments of members of the EEC and EAEC Commissions and of the High Authority who have not
been appointed members of the Single Commission of the European Communities,
OJ P 187, 8.8.1967, p. 6, ELI <http://data.europa.eu/eli/reg/1967/423/oj>, original text
31967R0423 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the former members of the High Authority and of the two Commissions who ceased to hold
  office under Art. 32 of the Merger Treaty and were not appointed to the Single Commission are
  entitled, from 1 August 1967 to 31 December 1967, to the basic salary, family allowances and
  residence allowance of Regulation 422/67. If they take up a new gainful activity, the gross
  monthly remuneration is deducted. Art. 7(3) second sentence and 7(4) apply by analogy.
* Art. 2: Arts. 5, 11, 12, 13, 15, 17, 18, 19 and 21 of Regulation 422/67 apply, and Arts. 7, 8
  and 9 from 1 January 1968.

Assumptions: the amounts are inputs; only the periods, the deduction and the list of applicable
articles are modelled.
-/

namespace EuLaw.Institutions.InstitutionalTransition1967

open EuLaw.Time

/-! ## The three predecessors and the Single Commission -/

/-- The institutions merged in 1967. -/
inductive Predecessor where
  /-- The High Authority of the ECSC. -/
  | highAuthority
  /-- The EEC Commission. -/
  | eecCommission
  /-- The EAEC Commission. -/
  | eaecCommission
  deriving DecidableEq, Repr

/-- The three predecessors. -/
def predecessors : List Predecessor :=
  [.highAuthority, .eecCommission, .eaecCommission]

/-- Three bodies preceded the Single Commission. -/
theorem predecessor_count : predecessors.length = 3 := rfl

/-- After the Merger Treaty there is a single Commission. -/
def singleCommissionCount : Nat := 1

/-- Three became one. -/
theorem merged : singleCommissionCount < predecessors.length := by decide

/-- Art. 1: the merger was made under Art. 32 of the Merger Treaty. -/
def mergerArticle : Nat := 32

/-- Art. 1: Art. 32 is the merger provision. -/
theorem merger_art32 : mergerArticle = 32 := rfl

/-! ## The transitional period (Art. 1) -/

/-- Art. 1: the entitlement starts on 1 August 1967. -/
def startDate : Date := ⟨1967, 8, 1⟩

/-- Art. 1: and ends on 31 December 1967. -/
def endDate : Date := ⟨1967, 12, 31⟩

/-- Art. 1: the period is ordered. -/
theorem period_ordered : startDate.toDays < endDate.toDays := by decide

/-- Art. 1: five months, August to December 1967. -/
theorem five_months : endDate.month - startDate.month + 1 = 5 := rfl

/-- Art. 1: a date is within the period. -/
def within (d : Date) : Bool :=
  decide (startDate.toDays ≤ d.toDays) && decide (d.toDays ≤ endDate.toDays)

/-- Art. 1: 1 October 1967 is within. -/
theorem october_within : within ⟨1967, 10, 1⟩ = true := by decide

/-- Art. 1: 1 January 1968 is not. -/
theorem january_outside : within ⟨1968, 1, 1⟩ = false := by decide

/-! ## Deduction of a new activity (Art. 1) -/

/-- Art. 1: the gross monthly remuneration of a new activity is deducted from the payment. -/
def payable (entitlement newRemuneration : Nat) : Nat :=
  entitlement - newRemuneration

/-- The payment never exceeds the entitlement. -/
theorem payable_le (e n : Nat) : payable e n ≤ e := by
  unfold payable
  exact Nat.sub_le e n

/-- A remuneration above the entitlement leaves nothing payable. -/
theorem nothing_payable (e n : Nat) (h : e ≤ n) : payable e n = 0 := by
  unfold payable
  exact Nat.sub_eq_zero_of_le h

/-- An example: 1000 of entitlement and 400 of remuneration give 600. -/
theorem payable_example : payable 1000 400 = 600 := rfl

/-- Without a new activity the full entitlement is paid. -/
theorem no_new_activity (e : Nat) : payable e 0 = e := by
  unfold payable
  simp

/-! ## Applicable provisions (Art. 2) -/

/-- Art. 2: the articles of Regulation 422/67 applying from the start. -/
def applicableArticles : List Nat :=
  [5, 11, 12, 13, 15, 17, 18, 19, 21]

/-- Art. 2: nine articles are listed. -/
theorem applicable_count : applicableArticles.length = 9 := rfl

/-- Art. 2: the articles applying from 1 January 1968. -/
def laterArticles : List Nat := [7, 8, 9]

/-- Art. 2: three articles apply later. -/
theorem later_count : laterArticles.length = 3 := rfl

/-- Art. 2: the later application date. -/
def laterDate : Date := ⟨1968, 1, 1⟩

/-- Art. 2: the later date follows the end of the transitional period. -/
theorem later_after_period : endDate.toDays < laterDate.toDays := by decide

/-- Art. 2: article 7 is not in the early list. -/
theorem seven_not_early : 7 ∉ applicableArticles := by decide

/-- Art. 2: article 5 is not in the later list. -/
theorem five_not_later : 5 ∉ laterArticles := by decide

end EuLaw.Institutions.InstitutionalTransition1967
