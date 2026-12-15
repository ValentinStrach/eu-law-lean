import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The Brexit Adjustment Reserve: Regulation (EU) 2021/1755

Source: Regulation (EU) 2021/1755 of the European Parliament and of the Council of 6 October
2021 establishing the Brexit Adjustment Reserve, OJ L 357, 8.10.2021, p. 1, ELI
<http://data.europa.eu/eli/reg/2021/1755/oj>, consolidated version 02021R1755-20260212
(Regulation 2022/1165 inserting the transfer of Art. 4a), retrieved from CELLAR.

Checked figures and rules:
* Art. 1 and Art. 2: the Reserve counters the adverse consequences of the United Kingdom's
  withdrawal in the Member States and sectors most affected.
* Art. 3: the reference period runs from 1 January 2020 to 31 December 2023.
* Art. 4(1): all Member States are eligible. Art. 4(2): the maximum resources are
  EUR 5 470 435 000, the exact sum of the Annex I factors (EUR 656 452 200 for the fish
  factor, EUR 4 540 461 050 for trade and EUR 273 521 750 for the maritime border regions).
* Art. 4(3): pre-financing of EUR 4 321 749 000 in three instalments of
  EUR 1 697 933 000 (2021), EUR 1 298 919 000 (2022) and EUR 1 324 897 000 (2023); the
  remaining provisionally allocated amount is made available in 2025.
* Art. 4(4): a Member State with a fish-factor amount above EUR 10 million spends at least the
  lower of 50 % of that amount and 7 % of its provisional allocation on local and regional
  coastal communities; where the provisional allocation is not entirely used the required
  amount is proportionately reduced, and 50 % of any required amount left unused is deducted
  from the total accepted amount.
* Art. 4(5): the provisional allocations are set by implementing act.
* Art. 4a: by 1 March 2023 Member States could ask to transfer all or part of their allocation
  to the Recovery and Resilience Facility; recovered 2021 and 2022 instalments go to the
  Facility for the exclusive benefit of the transferring Member State, the Art. 4(4) amount is
  reduced proportionately, and a full transfer discharges Art. 10.
* Art. 5: eight eligible measure categories, (a) to (h).
* Art. 6: technical assistance of 2,5 % flat-rate, calculated as 25/975 of the accepted
  eligible expenditure.
* Art. 7: VAT and relocation are excluded from support.
* Art. 8: shared management under Art. 63 of the Financial Regulation; unused appropriations
  carried over automatically, usable until 31 December 2026, consumed first.
* Art. 9: the breakdown implementing act is a financing decision; the 2021 instalment is paid
  within 30 days, the 2022 and 2023 instalments by 30 April of each year.
* Art. 10: application by 30 September 2024, failing which the whole pre-financing is
  recovered.
* Art. 11: the application follows the Annex II template, with expenditure broken down at
  NUTS level 2.
* Art. 12: the total accepted amount is the accepted eligible expenditure plus the technical
  assistance; where it exceeds the pre-financing paid the difference is due up to the
  remaining provisional allocation, set by an implementing act that is a financing decision.
* Art. 13: amounts are in euro, converted at the Commission's monthly accounting rate.
* Art. 14: management and control systems, with the designated body and its description
  notified by 10 December 2021.
* Art. 15: irregularities and financial corrections under Art. 101 of the Financial
  Regulation, with observations invited within 2 months.
* Art. 16: information and communication actions on the Reserve.
* Art. 17: stock-take by June 2024, evaluation by 30 June 2027 and implementation report by
  30 June 2028.
* Art. 18: entry into force on the day following publication (OJ of 8 October 2021, so
  9 October 2021).

Assumptions:
- Amounts are in euro. The flat-rate share 25/975 mathematically yields the 2,5 % of the
  accepted expenditure plus its assistance.
- The Annex II and Annex III templates, the Annex I allocation steps and the NUTS breakdown
  are not modelled as data.

Not covered: the detailed content of the implementation report of Art. 11(2).
-/

namespace EuLaw.Programmes.BrexitAdjustmentReserve

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Resources (Art. 4 and Annex I) -/

/-- Art. 4(2): the maximum resources of the Reserve, in euro. -/
def maxResourcesEur : Nat := 5470435000

/-- Annex I: the amounts allocated through the three factors. -/
def fishFactorEur : Nat := 656452200

/-- Annex I: the trade factor. -/
def tradeFactorEur : Nat := 4540461050

/-- Annex I: the maritime border regions factor. -/
def maritimeFactorEur : Nat := 273521750

/-- Annex I: the three factors allocate exactly the maximum resources. -/
theorem factor_sum : fishFactorEur + tradeFactorEur + maritimeFactorEur = maxResourcesEur := by
  decide

/-- Art. 4(3)(a): the pre-financing instalments by year, in euro. -/
def instalments : List (Nat × Nat) := [(2021, 1697933000), (2022, 1298919000), (2023, 1324897000)]

/-- Art. 4(3)(a): three instalments in 2021, 2022 and 2023. -/
theorem instalment_count : instalments.length = 3 := rfl

/-- Art. 4(3)(a): the instalments total EUR 4 321 749 000 of pre-financing. -/
def prefinancingTotalEur : Nat := 4321749000

/-- Art. 4(3)(a): the instalments sum exactly to the pre-financing. -/
theorem instalments_sum : (instalments.map Prod.snd).sum = prefinancingTotalEur := by
  decide

/-- Art. 4(3): the remaining provisionally allocated amount made available in 2025. -/
def remainder2025Eur : Nat := maxResourcesEur - prefinancingTotalEur

/-- Art. 4(3)(b): the remainder is EUR 1 148 686 000. -/
theorem remainder_eq : remainder2025Eur = 1148686000 := by decide

/-! ## The coastal communities ring-fence (Art. 4(4)) -/

/-- Art. 4(4): the fish-factor threshold that triggers the ring-fence, EUR 10 million. -/
def fishTriggerEur : Nat := 10000000

/-- Art. 4(4): the amount that has to be spent on local and regional coastal communities: the
    lower of 50 % of the fish-factor amount (when it exceeds EUR 10 million) and 7 % of the
    provisional allocation. -/
def coastalRequired (fishAmount allocation : Nat) : Nat :=
  if decide (fishTriggerEur < fishAmount)
  then min (fishAmount / 2) (allocation * 7 / 100)
  else 0

/-- Art. 4(4): at the threshold no ring-fence applies, the text saying "exceeding". -/
theorem at_trigger_no : coastalRequired 10000000 200000000 = 0 := by decide

/-- Art. 4(4): one euro above, 50 % of the fish amount is lower and becomes required:
    EUR 5 000 000,5 truncated to 5 000 000. -/
theorem above_trigger_half : coastalRequired 10000001 200000000 = 5000000 := by decide

/-- Art. 4(4): with a small allocation the 7 % governs instead of the half. -/
theorem small_allocation_seven : coastalRequired 50000000 100000000 = 7000000 := by decide

/-- Art. 4(4): 50 % of the required amount left unused is deducted from the total accepted
    amount. -/
def coastalDeduction (required used : Nat) : Nat := (required - used) / 2

/-- Art. 4(4): no deduction when the ring-fence is fully used. -/
theorem deduction_all_used (r : Nat) : coastalDeduction r r = 0 := by
  unfold coastalDeduction
  simp

/-- Art. 4(4): an unused EUR 100 of required support costs EUR 50 of acceptance. -/
theorem deduction_example : coastalDeduction 100 0 = 50 := by decide

/-! ## Transfer to the Recovery and Resilience Facility (Art. 4a) -/

/-- Art. 4a(1): the transfer request had to be made by 1 March 2023. -/
def transferDeadline : Date := ⟨2023, 3, 1⟩

/-- Art. 4a(4): a full transfer discharges the application of Art. 10. -/
def applicationRequired (fullyTransferred : Bool) : Bool := !fullyTransferred

/-- Art. 4a(4): a full transfer discharges the application. -/
theorem full_transfer_discharges : applicationRequired true = false := rfl

/-- Art. 4a(4): without a full transfer the Art. 10 application stands. -/
theorem partial_transfer_keeps : applicationRequired false = true := rfl

/-! ## The measures and the exclusions (Arts. 5 to 8) -/

/-- Art. 5: the eight eligible measure categories, from (a) measures supporting businesses
    adversely affected to (h) measures for the reintegration of Union citizens. -/
def measureCategories : List String :=
  ["businesses and local communities adversely affected", "economic sectors most affected",
    "fisheries-dependent businesses and communities", "job creation and protection",
    "border, customs, SPS, security and fisheries controls",
    "certification and authorisation regimes", "communication and awareness",
    "reintegration of Union citizens"]

/-- Art. 5: eight categories. -/
theorem measure_count : measureCategories.length = 8 := rfl

/-- Art. 6(1): the technical assistance rate, 2,5 % in basis points. -/
def technicalAssistanceBp : Nat := 250

/-- Art. 6(2): the technical assistance as a flat rate of 25/975 of the accepted eligible
    expenditure. -/
def technicalAssistance (accepted : Nat) : Nat := accepted * 25 / 975

/-- Art. 6(2): assistance on an accepted expenditure of EUR 975 000 is EUR 25 000, its 2,5 %. -/
theorem ta_example : technicalAssistance 975000 = 25000 := by decide

/-- Art. 6(2): no expenditure, no assistance. -/
theorem ta_zero : technicalAssistance 0 = 0 := by decide

/-- Art. 7: VAT and relocation are excluded from the support of the Reserve. -/
def supportable (isVat isRelocation : Bool) : Bool := !(isVat || isRelocation)

/-- Art. 7: VAT is not supported. -/
theorem vat_excluded : supportable true false = false := by decide

/-- Art. 7: relocation is not supported. -/
theorem relocation_excluded : supportable false true = false := by decide

/-- Art. 7: a measure that is neither is supported. -/
theorem other_supported : supportable false false = true := by decide

/-- Art. 8(5): the appropriations may be used until 31 December 2026, carried over and consumed
    first in the following financial year. -/
def carryOverEnd : Date := ⟨2026, 12, 31⟩

/-! ## Instalments, applications and clearance (Arts. 9 to 12) -/

/-- Art. 9(3): the 2021 instalment is paid within 30 days of the implementing act. -/
def instalment2021Days : Nat := 30

/-- Art. 9(3): the 2022 and 2023 instalments are paid by 30 April of each year. -/
def instalmentDue (year : Nat) : Date := ⟨year, 4, 30⟩

/-- Art. 9(3): the two later instalment dates. -/
theorem instalment_dues : instalmentDue 2022 = ⟨2022, 4, 30⟩ ∧ instalmentDue 2023 = ⟨2023, 4, 30⟩ := by
  decide

/-- Art. 10(1): the application deadline, 30 September 2024. -/
def applicationDeadline : Date := ⟨2024, 9, 30⟩

/-- Art. 10(1): an application submitted on 30 September 2024 is on time. -/
def applicationOnTime (d : Date) : Bool :=
  decide (d.toDays ≤ applicationDeadline.toDays)

/-- Art. 10(1): the deadline day passes. -/
theorem on_deadline_ok : applicationOnTime ⟨2024, 9, 30⟩ = true := by decide

/-- Art. 10(1): 1 October 2024 is too late. -/
theorem after_deadline_not : applicationOnTime ⟨2024, 10, 1⟩ = false := by decide

/-- Art. 10(2): without a timely application the Commission recovers the total pre-financing
    paid to the Member State. -/
def recoverAmount (submitted : Bool) (prefinancingPaid : Nat) : Nat :=
  if submitted then 0 else prefinancingPaid

/-- Art. 10(2): no application, full recovery. -/
theorem full_recovery : recoverAmount false 4321749000 = 4321749000 := by decide

/-- Art. 10(2): an application cancels the recovery. -/
theorem no_recovery : recoverAmount true 4321749000 = 0 := by decide

/-- Art. 12(2): the total accepted amount. -/
def totalAccepted (eligible : Nat) : Nat := eligible + technicalAssistance eligible

/-- Art. 12(3): where the total accepted amount exceeds the pre-financing paid, the difference
    is due, up to the remaining provisional allocation. -/
def additionalDue (totalAcceptedEur prefinancingPaid provisional : Nat) : Nat :=
  min (totalAcceptedEur - prefinancingPaid) (provisional - prefinancingPaid)

/-- Art. 12(3): the due amount is capped by the remaining provisional allocation. -/
theorem due_capped (total pref prov : Nat) (_h : pref ≤ prov) :
    additionalDue total pref prov ≤ prov - pref :=
  Nat.min_le_right (total - pref) (prov - pref)

/-- Art. 12(3): fully pre-financed accepted amounts yield no additional payment. -/
theorem due_zero_when_covered (pref prov : Nat) (_h : pref ≤ prov) :
    additionalDue pref pref prov = 0 := by
  unfold additionalDue
  simp

/-! ## The euro and the management (Arts. 13 and 14) -/

/-- Art. 14(1)(d): the designated body and its management and control systems description are
    notified by 10 December 2021. -/
def designationLimit : Date := ⟨2021, 12, 10⟩

/-- Art. 14(1)(e): expenditure supported under other Union funds is not included. -/
def notDoubleFunded (supportedElsewhere : Bool) : Bool := !supportedElsewhere

/-- Art. 14(1)(e): double funding is excluded. -/
theorem double_excluded : notDoubleFunded true = false := rfl

/-- Art. 15(4): observations are invited within 2 months of the assessment of a financial
    correction. -/
def observationMonths : Nat := 2

/-! ## Reporting and evaluation (Art. 17) -/

/-- Art. 17(1): the stock-take deadline, June 2024. -/
def stocktakeLimit : Date := ⟨2024, 6, 30⟩

/-- Art. 17(2): the evaluation deadline. -/
def evaluationLimit : Date := ⟨2027, 6, 30⟩

/-- Art. 17(3): the final implementation report deadline. -/
def finalReportLimit : Date := ⟨2028, 6, 30⟩

/-- Art. 17: the reporting dates are ordered. -/
theorem reporting_ordered :
    stocktakeLimit.toDays < evaluationLimit.toDays ∧
      evaluationLimit.toDays < finalReportLimit.toDays := by
  decide

/-! ## Entry into force (Art. 18) -/

/-- Art. 18: publication in the OJ on 8 October 2021. -/
def published : Date := ⟨2021, 10, 8⟩

/-- Art. 18: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 18: entry into force is the day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 18: entry into force on 9 October 2021. -/
theorem entry_eq : entryDate = ⟨2021, 10, 9⟩ := by decide

/-- The reference period of Art. 3(1): 2020 to 2023. -/
def referenceFrom : Date := ⟨2020, 1, 1⟩

/-- Art. 3(1): the end of the reference period. -/
def referenceEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 3(1): the reference period is four years in total. -/
theorem reference_length : referenceFrom.year + 4 - 1 = referenceEnd.year := by decide

/-- Art. 3(1): the application deadline of Art. 10 follows the reference period. -/
theorem deadline_after_reference : referenceEnd.toDays < applicationDeadline.toDays := by decide

end EuLaw.Programmes.BrexitAdjustmentReserve
