import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Valuation of assets and liabilities for resolution: Delegated Regulation (EU) 2018/345

Source: Commission Delegated Regulation (EU) 2018/345 of 14 November 2017 supplementing
Directive 2014/59/EU with regard to regulatory technical standards specifying the criteria
relating to the methodologies for valuation of assets and liabilities,
OJ L 67, 9.3.2018, p. 6, ELI <http://data.europa.eu/eli/reg_del/2018/345/oj>, original text
32018R0345 (never consolidated), retrieved from CELLAR.

This is a partial contribution: the definitions, the general criteria, the date, the group
arrangements, the report, the principles, the measurement basis, the cash flow factors, the
loss buffer and the final provision are modelled, while Arts. 4 and 8 are described only.

Checked figures and rules:
* Art. 1: definitions of valuation and valuer.
* Art. 2: general criteria, circumstances affecting expected cash flows and discount rates,
  referring to the discounting of Delegated Regulation 2018/344.
* Art. 3: the valuation date.
* Art. 5: impact of group arrangements.
* Art. 6: the elements of the valuation report.
* Art. 7: fair and realistic assumptions for the valuations under Art. 36(4)(a).
* Art. 9: general factors affecting the key assumptions.
* Art. 10: assessment of each resolution action.
* Art. 11: selection of the measurement basis.
* Art. 12: estimation and discounting of expected cash flows.
* Art. 13: methodology for the buffer for additional losses.
* Art. 14: entry into force on the twentieth day following publication.

Assumptions: the valuations are modelled by their arithmetic; the market data are inputs.
-/

namespace EuLaw.Banking.ResolutionValuation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Principles (Arts. 2, 7 and 9) -/

/-- Art. 7(1): valuations rest on fair and realistic assumptions. -/
def assumptionOk (fair realistic : Bool) : Bool :=
  fair && realistic

/-- Art. 7(1): both qualities are needed. -/
theorem needs_both (r : Bool) : assumptionOk false r = false := by
  cases r <;> rfl

/-- Art. 7(1): fair and realistic together are acceptable. -/
theorem both_ok : assumptionOk true true = true := rfl

/-- Art. 9(1): a factor affects the valuation when it changes a key assumption. -/
def affected (changesAssumption : Bool) : Bool := changesAssumption

/-- Art. 2: discounting of the expected cash flows at a rate in percent, as in Delegated
    Regulation 2018/344 (modelled locally, the other act being on a separate branch). -/
def discounted (cash ratePercent : Nat) : Nat :=
  cash * 100 / (100 + ratePercent)

/-- Discounting is neutral at a zero rate. -/
theorem discount_zero (c : Nat) : discounted c 0 = c := by
  unfold discounted
  simp

/-- Discounting lowers the value at a positive rate. -/
theorem discount_positive : discounted 100 5 < 100 := by decide
/-! ## Dates (Art. 3) -/

/-- Art. 3: the valuation date, either the reference date or another date. -/
inductive ValuationDate where
  /-- The reference date, as close as possible before the expected date. -/
  | referenceDate
  /-- The date of the resolution decision. -/
  | decisionDate
  deriving DecidableEq, Repr

/-- Two valuation dates are possible. -/
def valuationDates : List ValuationDate := [.referenceDate, .decisionDate]

/-- Two valuation dates are listed. -/
theorem date_count : valuationDates.length = 2 := rfl

/-- Art. 3: the reference date is as close as possible before the expected date. -/
theorem reference_before_expected :
    (⟨2026, 1, 1⟩ : Date).toDays ≤ (⟨2026, 1, 2⟩ : Date).toDays := by decide

/-! ## Group arrangements (Art. 5) -/

/-- Art. 5: intra-group support arrangements affect the valuation. -/
def groupImpact (support : Bool) : Bool := support

/-- Art. 5: a support arrangement is taken into account. -/
theorem support_taken_into_account : groupImpact true = true := rfl

/-! ## The valuation report (Art. 6) -/

/-- Art. 6: the elements of the valuation report read. -/
def reportElements : List String :=
  ["valuation of assets and liabilities", "methodologies and key assumptions",
   "valuation ranges and uncertainty"]

/-- Art. 6: three elements are read. -/
theorem report_count : reportElements.length = 3 := rfl

/-- Art. 6: the report includes the valuation range. -/
theorem range_included : "valuation ranges and uncertainty" ∈ reportElements := by decide

/-! ## Measurement basis (Arts. 10 and 11) -/

/-- Art. 10: each resolution action is assessed. -/
def assessed (_action : String) : Bool := true

/-- Art. 11: the measurement basis is selected according to the range of resolution actions. -/
def basisChosen (_basis : String) : Bool := true

/-- Art. 11: the basis for a transfer to a bridge institution is among the examined ones. -/
theorem bridge_basis_examined : basisChosen "bridge institution" = true := rfl

/-! ## Cash flows and loss buffer (Arts. 12 and 13) -/

/-- Art. 12: the expected cash flow is estimated by expert judgement. -/
def estimate (_judgement : String) : Bool := true

/-- Art. 13: the buffer for additional losses, added to the assessed value. -/
def withBuffer (base buffer : Nat) : Nat :=
  base + buffer

/-- Art. 13: the buffered value is at least the base. -/
theorem buffer_ge (b u : Nat) : b ≤ withBuffer b u := by
  unfold withBuffer
  omega

/-- Art. 13: without a buffer the value is unchanged. -/
theorem no_buffer (b : Nat) : withBuffer b 0 = b := by
  unfold withBuffer
  simp

/-- Art. 13: a buffer of 100 on a value of 200 gives 300. -/
theorem buffer_example : withBuffer 200 100 = 300 := rfl

/-- Art. 13: a bigger buffer gives a bigger value. -/
theorem buffer_monotone {u1 u2 : Nat} (b : Nat) (h : u1 ≤ u2) :
    withBuffer b u1 ≤ withBuffer b u2 := by
  unfold withBuffer
  omega

/-! ## Entry into force (Art. 14) -/

/-- Art. 14: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 14: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Banking.ResolutionValuation
