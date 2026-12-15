import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Valuation for the treatment of shareholders and creditors: Delegated Regulation (EU) 2018/344

Source: Commission Delegated Regulation (EU) 2018/344 of 14 November 2017 supplementing Directive
2014/59/EU with regard to regulatory technical standards specifying the criteria relating to the
methodologies for valuation of differences in treatment, OJ L 67, 9.3.2018, p. 3, ELI
<http://data.europa.eu/eli/reg_del/2018/344/oj>, original text 32018R0344 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the valuation for normal insolvency treatment based on information existing at the
  resolution decision date; the actual treatment based on the actual treatment date; the
  reference date.
* Art. 2: an inventory of identifiable and contingent assets, and a list of all claims and
  contingent claims classified.
* Art. 3: the steps, (a) the treatment under normal insolvency proceedings and (b) the actual
  treatment, compared to establish whether a difference exists under Art. 74(2) of Directive
  2014/59/EU.
* Art. 4: normal insolvency treatment as the discounted amount of expected cash flows, discounted
  at rates reflecting timing, circumstances at the resolution decision date, risk-free rates and
  risk premia.
* Art. 5: actual treatment, the claims outstanding after write-down or conversion assigned to the
  shareholders and creditors at the resolution decision date.
* Art. 6: the elements of the valuation report, at least a summary with valuation ranges and
  uncertainty, the key methodologies and assumptions with their sensitivity, and an explanation.
* Art. 7: entry into force on the twentieth day following publication.

Assumptions: the valuations are modelled by their arithmetic, not by the market data.
-/

namespace EuLaw.Banking.DifferenceInTreatment

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Principles (Art. 1) -/

/-- Art. 1(1): the valuation uses facts known at the resolution decision date. -/
def knownAt (informationDate decisionDate : Date) : Bool :=
  decide (informationDate.toDays ≤ decisionDate.toDays)

/-- Art. 1(1): information of the decision date is known. -/
theorem on_decision_date : knownAt ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = true := by decide

/-- Art. 1(1): later information is not known at that date. -/
theorem later_unknown : knownAt ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ = false := by decide

/-- Art. 1(3): the reference date is the resolution decision date, which precedes the actual
    treatment date. -/
theorem reference_before_actual :
    (⟨2026, 1, 1⟩ : Date).toDays < (⟨2026, 6, 1⟩ : Date).toDays := by decide

/-! ## The difference in treatment (Art. 3) -/

/-- Art. 3: the difference between normal insolvency treatment and actual treatment, zero when
    the actual treatment is at least as favourable. -/
def difference (normalInsolvency actualTreatment : Nat) : Nat :=
  normalInsolvency - actualTreatment

/-- Art. 3: no difference when the actual treatment is at least the normal one. -/
theorem no_difference (n a : Nat) (h : n ≤ a) : difference n a = 0 := by
  unfold difference
  exact Nat.sub_eq_zero_of_le h

/-- Art. 3: a positive difference when the normal treatment is better. -/
theorem positive_difference : difference 100 80 = 20 := rfl

/-- Art. 3: the actual treatment exceeds the normal one, no difference. -/
theorem better_actual : difference 80 100 = 0 := rfl

/-- Art. 3: the no-creditor-worse-off principle, a difference of zero. -/
def noCreditorWorseOff (normalInsolvency actualTreatment : Nat) : Bool :=
  decide (actualTreatment ≥ normalInsolvency)

/-- The principle holds exactly when the difference is zero. -/
theorem principle_iff_zero (n a : Nat) :
    noCreditorWorseOff n a = true ↔ difference n a = 0 := by
  unfold noCreditorWorseOff difference
  simp only [decide_eq_true_eq]
  constructor
  · intro h
    exact Nat.sub_eq_zero_of_le h
  · intro h
    omega

/-! ## Discounted cash flows (Art. 4) -/

/-- Art. 4: the discounted value of a cash amount at a rate in percent. -/
def discounted (cash ratePercent : Nat) : Nat :=
  cash * 100 / (100 + ratePercent)

/-- Art. 4: at a zero rate the value is unchanged. -/
theorem no_discount (c : Nat) : discounted c 0 = c := by
  unfold discounted
  simp

/-- Art. 4: a positive rate gives a lower value for a positive cash amount. -/
theorem discount_lowers : discounted 100 5 < 100 := by decide

/-- Art. 4: the value is 95 for 100 at 5 %. -/
theorem discount_example : discounted 100 5 = 95 := by decide

/-- Art. 4: a higher rate never gives more. -/
theorem discount_monotone {r1 r2 : Nat} (c : Nat) (h : r1 ≤ r2) :
    discounted c r2 ≤ discounted c r1 := by
  unfold discounted
  exact Nat.div_le_div_left (by omega) (by omega)

/-- Art. 4: the sum of the discounted cash flows. -/
def presentValue (flows : List Nat) (rate : Nat) : Nat :=
  flows.foldl (fun acc cf => acc + discounted cf rate) 0

/-- Art. 4: with a zero rate, the present value is the sum of the flows. -/
theorem present_value_zero_rate : presentValue [50, 50] 0 = 100 := by decide

/-! ## Inventory and report (Arts. 2 and 6) -/

/-- Art. 2: the inventory covers identifiable and contingent assets. -/
def inventoryTypes : List String := ["identifiable assets", "contingent assets", "claims", "contingent claims"]

/-- Art. 2: four kinds are inventoried. -/
theorem inventory_count : inventoryTypes.length = 4 := rfl

/-- Art. 6: the elements of the valuation report read. -/
def reportElements : List String :=
  ["summary with valuation ranges and uncertainty", "key methodologies and assumptions",
   "sensitivity explanation"]

/-- Art. 6: three elements are read. -/
theorem report_count : reportElements.length = 3 := rfl

/-- Art. 6: the report includes a presentation of valuation ranges. -/
theorem ranges_included : "summary with valuation ranges and uncertainty" ∈ reportElements := by
  decide

/-! ## Entry into force (Art. 7) -/

/-- Art. 7: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 7: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Banking.DifferenceInTreatment
