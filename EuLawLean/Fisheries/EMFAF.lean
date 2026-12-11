import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Regional.CPR2021
import EuLawLean.Fisheries.IUU
import EuLawLean.Climate.EffortSharing

/-!
# Regulation (EU) 2021/1139: European Maritime, Fisheries and Aquaculture Fund (EMFAF)

Regulation (EU) 2021/1139 of the European Parliament and of the Council of 7 July 2021
establishing the European Maritime, Fisheries and Aquaculture Fund and amending Regulation (EU)
2017/1004 (OJ L 247, 13.7.2021, p. 1), ELI <http://data.europa.eu/eli/reg/2021/1139/oj>.

Source: the original text 32021R1139, retrieved from CELLAR on 11 December 2026. CELLAR records
no amending act and no corrigendum, so the original text is the text in force.
Pending proposals were not checked against their text; none is modelled.

The EMFAF is one of the Funds of the Common Provisions Regulation (EU) 2021/1060
(`EuLaw.Regional.CPR2021`, `Fund.emfaf`); the serious infringements of Art. 11(1)(a) reuse
`EuLaw.Fisheries.IUU.seriousInfringement`; the Member States of Annex V reuse
`EuLaw.Climate.EffortSharing.MemberState`.

Units: the budget figures of Arts. 4 to 7 and Annex V are in whole euros (every figure there is
a whole euro amount); the amounts of individual operations (Arts. 20, 40, 41) are in cents;
rates in basis points; vessel length in centimetres; engine power in kW; gross tonnage in
hundredths of GT.

## Checked figures and rules

* Art. 1: the EMFAF covers 1 January 2021 to 31 December 2027, the MFF period.
* Art. 2(2)(14): small-scale coastal fishing is fishing by marine and inland vessels of an
  overall length of less than 12 metres not using towed gear, or by fishers on foot.
* Art. 3: four priorities: (1) sustainable fisheries and aquatic biological resources;
  (2) sustainable aquaculture, processing and marketing; (3) sustainable blue economy and
  fishing and aquaculture communities; (4) international ocean governance.
* Art. 4(1): financial envelope EUR 6 108 000 000 in current prices; Art. 4(2) and (3): Title II
  under shared management, Title III under direct or indirect management.
* Art. 5(1): shared management EUR 5 311 000 000, broken down in Annex V. Art. 5(2): minimum
  allocations for the outermost regions: EUR 102 000 000 for the Azores and Madeira,
  EUR 82 000 000 for the Canary Islands, EUR 131 000 000 for Guadeloupe, French Guiana,
  Martinique, Mayotte, Réunion and Saint-Martin. Art. 5(3): the Art. 24 compensation does not
  exceed 60 % of each of those allocations, or 70 % where justified in the action plan.
  Art. 5(4): at least 15 % of the Union support per Member State goes to the specific objective
  of Art. 14(1)(d) (control and data); Member States with no access to Union waters may apply a
  lower percentage. Art. 5(5): support under Arts. 17 to 21 per Member State does not exceed the
  higher of EUR 6 000 000 and 15 % of its Union support.
* Art. 6 and Annex V: annual allocations 2021 to 2027 per Member State. Every row sums to its
  stated total and every column to the stated annual total (649 646 302; 867 704 926;
  833 435 808; 798 047 503; 707 757 512; 721 531 085; 732 876 864; together 5 311 000 000);
  Luxembourg receives nothing (all entries "-"); Spain has the largest allocation
  (EUR 1 120 441 924).
* Art. 7(1): direct and indirect management EUR 797 000 000. Art. 7(2): Commission-initiative
  support (technical assistance, SFPAs and RFMOs, network of local action groups) within a
  ceiling of 1,5 % of the Art. 4(1) envelope.
* Art. 10: Arts. 107 to 109 TFEU apply to aid to the fishery and aquaculture sector, but not to
  payments under the Regulation within the scope of Art. 42 TFEU; national financing going
  beyond the Regulation is treated as a whole under Art. 10(1).
* Art. 11(1): an application is inadmissible for a period laid down under Art. 11(4) where the
  operator (a) committed serious infringements under Art. 42 of Regulation 1005/2008, Art. 90 of
  Regulation 1224/2009 or other CFP legislation, (b) was involved with a vessel on the Union IUU
  vessel list or flying the flag of a non-cooperating third country, or (c) committed an
  environmental offence under Arts. 3 and 4 of Directive 2008/99 where the application is under
  Art. 27 (aquaculture). Art. 11(2): if such a situation occurs between the application and five
  years after the final payment, the support is recovered. Art. 11(3): fraud established by
  final decision (EMFF or EMFAF). Art. 11(4)(a): the period of inadmissibility is set by a
  delegated act and is at least one year. Art. 11(5): Member States may apply a longer period.
  The periods actually set by the delegated act are not modelled (its text was not read); the
  period is an input.
* Art. 12(1): Member States may select operations in scope of the priorities and specific
  objectives, not ineligible under Art. 13, and in accordance with Union law.
* Art. 13: ineligible operations (a) to (m), with the derogations of Arts. 17 to 22 and 26(2);
  point (l): investments on board vessels with fishing activities for less than 60 days in the
  two calendar years preceding the year of application.
* Art. 14(1): six specific objectives (a) to (f) under Priority 1; Art. 26(1): (a) aquaculture,
  (b) marketing and processing under Priority 2; Art. 29: one specific objective under
  Priority 3; Art. 31: one under Priority 4.
* Art. 15: a supported Union fishing vessel is not transferred or reflagged outside the Union
  during at least five years from the final payment.
* Art. 16: for inland fishing vessels Arts. 17(6)(a), 18(2)(a), 19(2)(a) and (d), Art. 20 and
  Art. 21(2)(a) to (d) do not apply, and the date of entry into service replaces the date of
  registration in Arts. 17(6)(d), (e), 18(2)(b) and 19(2)(c).
* Art. 17: first acquisition of a fishing vessel (Art. 17(7): not a transfer of a business) (or of partial ownership) by a natural person no
  more than 40 years of age at the date of the application who has worked at least five years as
  fisher or has adequate qualification; by a legal entity wholly owned by such persons; jointly by
  several such persons; partial ownership requires at least 33 %. The vessel: segment in balance,
  equipped for fishing, not longer than 24 metres, registered for at least three calendar years
  (small-scale coastal) or five calendar years (other vessels) preceding the year of the
  application, and for a maximum of 30 calendar years.
* Art. 18: replacement or modernisation of a main or ancillary engine of a vessel up to 24 metres:
  segment in balance, registered for at least five calendar years; the new engine has no more
  power in kW; for vessels other than small-scale coastal vessels it also emits at least 20 % less
  CO2. Art. 18(5): the reduction is met where manufacturer-certified information shows 20 % less
  CO2 or 20 % less fuel; where that information does not permit a comparison, where (a) the new
  engine uses an energy-efficient technology and is at least seven years younger, (b) it uses a
  fuel or propulsion system considered to emit less CO2, or (c) the Member State measures 20 %
  less CO2 or fuel under normal fishing effort.
* Art. 19: increase in gross tonnage for safety, working conditions or energy efficiency: segment
  in balance, not longer than 24 metres, registered for at least 10 calendar years, the new
  capacity compensated by the prior withdrawal without public aid of at least the same capacity
  from the same segment or from a segment not in balance; only the operations of Art. 19(3)(a)
  to (e).
* Art. 20: permanent cessation: (a) foreseen in an action plan under Art. 22(4) CFP,
  (b) scrapping or decommissioning and retrofitting, (c) vessel registered as active with at
  least 90 days of fishing at sea per year in the last two calendar years preceding the date of
  the application, (d) capacity removed and licences withdrawn, (e) no fishing vessel registered by
  the beneficiary within five years of the support. Art. 20(3): owners, and fishers with at least
  90 days per year at sea in the two calendar years preceding the year of the application, who
  cease all fishing for five years, with recovery proportionate to the period not respected.
* Art. 21: temporary cessation on the grounds of Art. 21(2)(a) to (e); fishing stopped for at
  least 30 days in a given calendar year (Art. 21(3)); for ground (a) a reduction of fishing
  effort is needed on scientific advice (Art. 21(4)); owners or operators of vessels registered as
  active, fishers on board, or fishers on foot with at least 120 days of activity during the last
  two calendar years (not for eel fisheries) (Art. 21(5)); at most 12 months per vessel or fisher
  during the programming period (Art. 21(6)).
* Art. 22(2): by way of derogation from Art. 13(k), on-board components for vessel tracking and
  electronic reporting, remote electronic monitoring, and continuous engine power monitoring.
* Art. 24 with Art. 63(6) CPR: compensation for the outermost regions may cover completed
  operations (`CPR2021.CompletionExemption.emfafOutermost`).
* Art. 40: maximum EMFAF co-financing rate 70 % of the eligible public expenditure per specific
  objective, 100 % for the specific objective of Art. 14(1)(e).
* Art. 41(1): maximum aid intensity 50 % of the total eligible expenditure; Art. 41(2) and
  Annex III: row 1 (Arts. 17, 18, 19) 40 %; row 2 landing obligation: selectivity 100 %, ports
  75 %, marketing of unwanted catches 75 %; row 3 health, safety and working conditions (not
  Art. 19) 75 %; rows 4 and 5 outermost regions and listed Greek and Croatian islands 85 %; row 6
  Art. 22 85 %; row 7 small-scale coastal fishing 100 %; row 8 public bodies and SGEI 100 %; row 9
  Art. 39 compensation 100 %; row 10 Arts. 23, 25 and Priority 4 100 %; row 11 exchange of
  fishing opportunities 100 %; row 12 running costs of local action groups 100 %; row 13 Art. 30
  with one of the criteria 100 %; row 14 other operations with all three criteria 100 %; row 15
  producer and interbranch organisations 75 %; row 16 financial instruments (not row 1) 100 %;
  row 17 sustainable aquaculture by SMEs 60 %; row 18 innovation 75 %; row 19 organisations of
  fishers or other collective beneficiaries 60 %. Art. 41(3): the highest of rows 2 to 19
  applies; Art. 41(4): row 1 prevails over rows 2 to 19.
* Art. 65(1): Regulation 508/2014 (EMFF) continues to apply to 2014-2020 programmes and
  operations.
* Art. 66: entry into force on the day following publication (14 July 2021); application from
  1 January 2021 for Title III.

## Assumptions

* Art. 17(2)(a): "no more than 40 years of age" means at most 40 completed years on the date of
  submission (a person is eligible until the day before the 41st birthday).
* Arts. 17(6)(d), (e), 18(2)(b), 19(2)(c): a calendar year counts only if the vessel was
  registered (or in service) throughout it, so the year of registration counts only when
  registration took place on 1 January.
* Art. 16(1): Art. 20 not applying to inland fishing vessels removes the derogation itself, so
  permanent cessation cannot be supported for them; Art. 21(2)(a) to (d) not applying leaves
  only ground (e). For Arts. 17(6)(a), 18(2)(a) and 19(2)(a), (d) it waives the condition.
* Art. 18(5): when the certified information permits a comparison (CO2 or fuel for both
  engines), only that comparison counts; the alternative cases of the second subparagraph apply
  only when no comparison is possible.
* Art. 21(6): the 12-month cap is applied to the sum of the days of temporary cessation as
  365 days (no leap day counted); the Regulation does not say how months and days convert.
* Art. 11: the period of inadmissibility runs from a start date fixed under the delegated act
  (Art. 11(4)(c)) for a number of months that is an input (at least 12, Art. 11(4)(a), longer
  under Art. 11(5)). Five-year periods (Arts. 11(2), 15, 20) end as Reg 1182/71 periods of years
  (`Period.years 5`) from the event.
* Art. 5(4): "no access to Union waters" and the lower percentage applied are inputs.
* Arts. 5(3) and 5(5): the percentage caps are rounded down to whole euros.
* Art. 17(3) and (4): a legal entity needs at least one owner, and a joint acquisition at least
  two buyers and is of the whole vessel (Art. 17(5) partial ownership is read for a single natural
  person or legal entity only).
* Arts. 17(6)(e): with full calendar years counted, the 30-year maximum tolerates the part year
  of registration (the count is strict for the minimums and lenient for the maximum).
* Art. 20(3): the recovery is pro rata by days of the five-year period not respected, rounded
  down to the cent.
* Art. 21(5), last subparagraph: the eel exception is applied to all three claimants, including
  fishers on foot.
* Art. 66: Title II applies from entry into force; the Regulation only states the 1 January 2021
  date for Title III (eligibility of expenditure from 1 January 2021 follows from Art. 63(2)
  CPR).
* Annex III rows that carry exclusions (row 3 not Art. 19, row 14 other than row 13, row 16 not
  row 1 operations) are classified by the user.

Not modelled: Arts. 8 and 9 (programming), 23 and 25 to 39 (specific measures, except the
specific objectives and the Art. 24 link), 42 to 47 (financial management, monitoring), Title
III (Arts. 48 to 61), Arts. 62 to 64, Annexes I, II and IV.
-/

namespace EuLaw.Fisheries.EMFAF

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Climate.EffortSharing (MemberState allStates)

/-! ## Dates and periods (Arts. 1, 65, 66) -/

/-- Art. 66: publication in the OJ (OJ L 247, 13.7.2021). -/
def publication : Date := ⟨2021, 7, 13⟩

/-- Art. 66: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 66: the Regulation entered into force on 14 July 2021. -/
theorem inForce_eq : inForce = ⟨2021, 7, 14⟩ := by decide

/-- Art. 1: first day of the EMFAF period, the same as the CPR programming period. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: last day of the EMFAF period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1 with Art. 63(2) CPR: the EMFAF period starts with the CPR programming period. -/
theorem periodStart_cpr : periodStart = EuLaw.Regional.CPR2021.periodStart := rfl

/-- Art. 1: the EMFAF as a Fund of the Common Provisions Regulation 2021/1060. -/
def fund : EuLaw.Regional.CPR2021.Fund := .emfaf

/-- Arts. 4(2), 4(3) and 66: the two Titles that spend the envelope. -/
inductive Title where
  /-- Title II: shared management (Art. 4(2)). -/
  | sharedManagement
  /-- Title III: direct or indirect management (Art. 4(3)). -/
  | directIndirect
  deriving DecidableEq, Repr

/-- Art. 66: Title III applies from 1 January 2021; Title II from entry into force (see
    Assumptions). -/
def Title.appliesFrom : Title → Date
  | .sharedManagement => inForce
  | .directIndirect => periodStart

/-- Art. 66: Title III applies retroactively, before entry into force. -/
theorem titleIII_retroactive : Title.directIndirect.appliesFrom < inForce := by decide

/-- Art. 65(1): the legal basis of an operation by programming period. -/
inductive Regime where
  /-- Regulation 508/2014 (EMFF), 2014-2020 programmes and operations. -/
  | emff
  /-- This Regulation. -/
  | emfaf
  deriving DecidableEq, Repr

/-- Art. 65(1) and (3): 2014-2020 programmes stay under the EMFF; 2021-2027 under the EMFAF. -/
def regimeFor (programmeFrom2021 : Bool) : Regime := if programmeFrom2021 then .emfaf else .emff

/-! ## Priorities and specific objectives (Arts. 3, 14, 26, 29, 31) -/

/-- Art. 3: the four priorities. -/
inductive Priority where
  | p1 | p2 | p3 | p4
  deriving DecidableEq, Repr

/-- Arts. 14(1), 26(1), 29 and 31: the specific objectives. -/
inductive SO where
  /-- Art. 14(1)(a): sustainable fishing activities. -/
  | p1a
  /-- Art. 14(1)(b): energy efficiency through engine replacement or modernisation. -/
  | p1b
  /-- Art. 14(1)(c): permanent and temporary cessation. -/
  | p1c
  /-- Art. 14(1)(d): control, enforcement and data. -/
  | p1d
  /-- Art. 14(1)(e): level playing field for the outermost regions. -/
  | p1e
  /-- Art. 14(1)(f): aquatic biodiversity and ecosystems. -/
  | p1f
  /-- Art. 26(1)(a): sustainable aquaculture. -/
  | p2a
  /-- Art. 26(1)(b): marketing, quality, added value and processing. -/
  | p2b
  /-- Art. 29: sustainable blue economy and communities. -/
  | p3
  /-- Art. 31: sea and ocean management. -/
  | p4
  deriving DecidableEq, Repr

/-- Arts. 14, 26, 29 and 31: the priority of each specific objective. -/
def SO.priority : SO → Priority
  | .p1a | .p1b | .p1c | .p1d | .p1e | .p1f => .p1
  | .p2a | .p2b => .p2
  | .p3 => .p3
  | .p4 => .p4

/-! ## Budget (Arts. 4, 5, 7) -/

/-- Art. 4(1): the financial envelope 2021-2027, in euros. -/
def envelope : Nat := 6108000000

/-- Art. 5(1): the part under shared management (Title II), in euros. -/
def sharedEnvelope : Nat := 5311000000

/-- Art. 7(1): the part under direct and indirect management (Title III), in euros. -/
def directEnvelope : Nat := 797000000

/-- Arts. 4(1), 5(1) and 7(1): the two parts add up to the envelope. -/
theorem envelope_split : sharedEnvelope + directEnvelope = envelope := by decide

/-- Art. 7(2): ceiling (1,5 % of the Art. 4(1) envelope) of the Commission-initiative support. -/
def commissionInitiativeCeiling : Nat := envelope * 150 / 10000

/-- Art. 7(2): the ceiling is EUR 91 620 000. -/
theorem commissionInitiativeCeiling_eq : commissionInitiativeCeiling = 91620000 := by decide

/-- Art. 7(2): Commission-initiative support within the 1,5 % ceiling. -/
def commissionInitiativeOk (amount : Nat) : Bool := amount ≤ commissionInitiativeCeiling

/-- Art. 7(2): the ceiling fits within the Title III envelope. -/
theorem commissionInitiativeCeiling_le : commissionInitiativeCeiling ≤ directEnvelope := by decide

/-! ## Annex V: allocations per Member State (Arts. 5(1) and 6) -/

/-- Annex V: annual allocations 2021 to 2027 in euros, in the order of the Annex. -/
def annexV : MemberState → List Nat
  | .BE => [4925394, 6578640, 6318823, 6050521, 5365973, 5470400, 5556420]
  | .BG => [10390512, 13878165, 13330060, 12764057, 11319949, 11540245, 11721710]
  | .CZ => [3670269, 4902222, 4708614, 4508683, 3998577, 4076392, 4140492]
  | .DK => [24582747, 32834129, 31537379, 30198278, 26781687, 27302881, 27732208]
  | .DE => [25908996, 34605542, 33238833, 31827487, 28226569, 28775883, 29228372]
  | .EE => [11912962, 15911637, 15283223, 14634286, 12978583, 13231157, 13439212]
  | .IE => [17414773, 23260170, 22341533, 21392895, 18972532, 19341754, 19645895]
  | .EL => [45869836, 61266389, 58846736, 56348059, 49972919, 50945434, 51746530]
  | .ES => [137053465, 183056482, 175826854, 168361115, 149312971, 152218730, 154612307]
  | .FR => [69372651, 92658097, 88998661, 85219712, 75578071, 77048886, 78260448]
  | .HR => [29808019, 39813303, 38240917, 36617179, 32474362, 33106342, 33626925]
  | .IT => [63388749, 84665656, 81321871, 77868885, 69058907, 70402853, 71509909]
  | .CY => [4685786, 6258605, 6011428, 5756178, 5104932, 5204279, 5286114]
  | .LV => [16498239, 22035996, 21165707, 20266995, 17974015, 18323805, 18611939]
  | .LT => [7484030, 9996101, 9601315, 9193636, 8153481, 8312155, 8442859]
  | .LU => [0, 0, 0, 0, 0, 0, 0]
  | .HU => [4612763, 6161072, 5917747, 5666475, 5025378, 5123176, 5203735]
  | .MT => [2669689, 3565790, 3424963, 3279536, 2908494, 2965097, 3011721]
  | .NL => [11978187, 15998755, 15366900, 14714410, 13049642, 13303600, 13512794]
  | .AT => [821763, 1097594, 1054246, 1009482, 895270, 912693, 927046]
  | .PL => [62675756, 83713340, 80407168, 76993019, 68282136, 69610965, 70705569]
  | .PT => [46307271, 61850651, 59407923, 56885418, 50449481, 51431271, 52240007]
  | .RO => [19871141, 26541038, 25492826, 24410382, 21648625, 22069926, 22416967]
  | .SI => [2927095, 3909597, 3755191, 3595743, 3188925, 3250985, 3302105]
  | .SK => [1862388, 2487512, 2389271, 2287821, 2028980, 2068465, 2100991]
  | .FI => [8777254, 11723405, 11260401, 10782276, 9562384, 9748476, 9901766]
  | .SE => [14176567, 18935038, 18187218, 17414975, 15444669, 15745235, 15992823]

/-- Annex V, column "TOTAL": the total stated for each Member State, in euros. -/
def annexVStatedTotal : MemberState → Nat
  | .BE => 40266171 | .BG => 84944698 | .CZ => 30005249 | .DK => 200969309
  | .DE => 211811682 | .EE => 97391060 | .IE => 142369552 | .EL => 374995903
  | .ES => 1120441924 | .FR => 567136526 | .HR => 243687047 | .IT => 518216830
  | .CY => 38307322 | .LV => 134876696 | .LT => 61183577 | .LU => 0 | .HU => 37710346
  | .MT => 21825290 | .NL => 97924288 | .AT => 6718094 | .PL => 512387953 | .PT => 378572022
  | .RO => 162450905 | .SI => 23929641 | .SK => 15225428 | .FI => 71755962 | .SE => 115896525

/-- Annex V, row "TOTAL": the stated annual totals 2021 to 2027, in euros. -/
def annexVAnnualTotals : List Nat :=
  [649646302, 867704926, 833435808, 798047503, 707757512, 721531085, 732876864]

/-- Arts. 5(1) and 6, Annex V: the Union financial support allocated to a Member State. -/
def allocation (m : MemberState) : Nat := (annexV m).sum

/-- Annex V: the allocation of a Member State for commitment year `y` (zero outside 2021-2027). -/
def allocationIn (m : MemberState) (y : Nat) : Nat :=
  if 2021 ≤ y ∧ y ≤ 2027 then (annexV m).getD (y - 2021) 0 else 0

/-- Annex V: every row sums to its stated total. -/
theorem annexV_rows (m : MemberState) : allocation m = annexVStatedTotal m := by
  cases m <;> decide

/-- Art. 5(1) and Annex V: the allocations add up to EUR 5 311 000 000. -/
theorem annexV_total : (allStates.map allocation).sum = sharedEnvelope := by decide

/-- Annex V: every column sums to the stated annual total. -/
theorem annexV_columns :
    [2021, 2022, 2023, 2024, 2025, 2026, 2027].map
      (fun y => (allStates.map (fun m => allocationIn m y)).sum) = annexVAnnualTotals := by
  decide

/-- Annex V: the annual totals add up to the shared-management envelope of Art. 5(1). -/
theorem annexV_annualTotals_sum : annexVAnnualTotals.sum = sharedEnvelope := by decide

/-- Annex V: Luxembourg receives no allocation. -/
theorem allocation_LU : allocation .LU = 0 := by decide

/-- Annex V: Spain has the largest allocation. -/
theorem allocation_le_ES (m : MemberState) : allocation m ≤ allocation .ES := by
  cases m <;> decide

/-- Annex V with Art. 86 CPR: allocations exist only for the commitment years 2021 to 2027. -/
theorem allocationIn_commitmentYear (m : MemberState) (y : Nat) (h : allocationIn m y ≠ 0) :
    EuLaw.Regional.CPR2021.commitmentYear y = true := by
  unfold allocationIn at h
  by_cases hy : 2021 ≤ y ∧ y ≤ 2027
  · simp only [EuLaw.Regional.CPR2021.commitmentYear, Bool.and_eq_true, decide_eq_true_eq]
    exact hy
  · simp only [hy, ↓reduceIte] at h; exact absurd rfl h

/-! ## Outermost regions (Arts. 5(2), 5(3), 24) -/

/-- Art. 5(2): the three groups of outermost regions with a minimum allocation. -/
inductive OutermostGroup where
  /-- Art. 5(2)(a): the Azores and Madeira. -/
  | azoresMadeira
  /-- Art. 5(2)(b): the Canary Islands. -/
  | canaryIslands
  /-- Art. 5(2)(c): Guadeloupe, French Guiana, Martinique, Mayotte, Réunion and Saint-Martin. -/
  | frenchRegions
  deriving DecidableEq, Repr

/-- Art. 5(2): the Member State concerned. -/
def OutermostGroup.state : OutermostGroup → MemberState
  | .azoresMadeira => .PT
  | .canaryIslands => .ES
  | .frenchRegions => .FR

/-- Art. 5(2): the minimum to allocate within the Annex V support, in euros. -/
def OutermostGroup.minimum : OutermostGroup → Nat
  | .azoresMadeira => 102000000
  | .canaryIslands => 82000000
  | .frenchRegions => 131000000

/-- Art. 5(2): the allocation to the outermost regions respects the minimum. -/
def outermostMinimumOk (g : OutermostGroup) (allocated : Nat) : Bool := g.minimum ≤ allocated

/-- Art. 5(2) with Annex V: each minimum fits within the Member State's allocation. -/
theorem outermost_minimum_feasible (g : OutermostGroup) :
    g.minimum ≤ allocation g.state := by
  cases g <;> decide

/-- Art. 5(3): the percentage cap of the Art. 24 compensation (70 % if justified in the action
    plan, otherwise 60 %). -/
def compensationCapPct : Bool → Nat
  | true => 70
  | false => 60

/-- Art. 5(3): the cap of the Art. 24 compensation on an outermost-region allocation, in euros. -/
def compensationCap (allocated : Nat) (justified : Bool) : Nat :=
  allocated * compensationCapPct justified / 100

/-- Art. 5(3): the compensation respects the cap. -/
def compensationOk (allocated compensation : Nat) (justified : Bool) : Bool :=
  compensation ≤ compensationCap allocated justified

/-- Art. 5(3): justification in the action plan can only raise the cap. -/
theorem compensationCap_justified (a : Nat) :
    compensationCap a false ≤ compensationCap a true := by
  show a * 60 / 100 ≤ a * 70 / 100
  omega

/-- Art. 5(3): the cap never exceeds the allocation. -/
theorem compensationCap_le (a : Nat) (j : Bool) : compensationCap a j ≤ a := by
  cases j
  · show a * 60 / 100 ≤ a
    omega
  · show a * 70 / 100 ≤ a
    omega

/-- Art. 24 with Art. 63(6) CPR: completed operations may be selected for the outermost-region
    compensation. -/
theorem outermost_completed_selectable :
    EuLaw.Regional.CPR2021.maySelect true .emfafOutermost = true := by decide

/-! ## Control share and fleet ceiling (Art. 5(4), 5(5)) -/

/-- Art. 5(4): required share for the specific objective of Art. 14(1)(d), in basis points: 15 %,
    or the lower percentage applied by a Member State with no access to Union waters. -/
def controlShareRequiredBp (noUnionWaters : Bool) (lowerBp : Nat) : Nat :=
  if noUnionWaters then min lowerBp 1500 else 1500

/-- Art. 5(4): the amount allocated to Art. 14(1)(d) reaches the required share. -/
def controlShareOk (allocated amount : Nat) (noUnionWaters : Bool) (lowerBp : Nat) : Bool :=
  allocated * controlShareRequiredBp noUnionWaters lowerBp ≤ amount * 10000

/-- Art. 5(4): a Member State with access to Union waters needs 15 %, whatever it claims. -/
theorem controlShare_unionWaters (a x l : Nat) :
    controlShareOk a x false l = decide (a * 1500 ≤ x * 10000) := by
  simp [controlShareOk, controlShareRequiredBp]

/-- Art. 5(4): the required share never exceeds 15 %. -/
theorem controlShareRequired_le (n : Bool) (l : Nat) : controlShareRequiredBp n l ≤ 1500 := by
  cases n
  · exact Nat.le_refl _
  · exact Nat.min_le_right _ _

/-- Art. 5(5): ceiling of the support under Arts. 17 to 21 per Member State, in euros: the
    higher of EUR 6 000 000 and 15 % of its Union support. -/
def fleetCeiling (allocated : Nat) : Nat := max 6000000 (allocated * 15 / 100)

/-- Art. 5(5): the support under Arts. 17 to 21 stays within the ceiling. -/
def fleetSupportOk (allocated fleetSupport : Nat) : Bool := fleetSupport ≤ fleetCeiling allocated

/-- Art. 5(5)(a): the ceiling is at least EUR 6 000 000. -/
theorem fleetCeiling_ge (a : Nat) : 6000000 ≤ fleetCeiling a := Nat.le_max_left _ _

/-- Art. 5(5): a larger allocation never lowers the ceiling. -/
theorem fleetCeiling_mono {a b : Nat} (h : a ≤ b) : fleetCeiling a ≤ fleetCeiling b := by
  unfold fleetCeiling
  have h1 : a * 15 / 100 ≤ b * 15 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right 15 h)
  exact Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans h1 (Nat.le_max_right _ _)⟩

/-- Art. 5(5): up to EUR 40 000 000 of support, the EUR 6 000 000 floor is the ceiling. -/
theorem fleetCeiling_small (a : Nat) (h : a ≤ 40000000) : fleetCeiling a = 6000000 := by
  unfold fleetCeiling
  exact Nat.max_eq_left (by omega)

/-- Art. 5(5), counterexample to "the ceiling is a share of the allocation": with no allocation
    (Luxembourg) the ceiling is still EUR 6 000 000. -/
theorem fleetCeiling_LU : fleetCeiling (allocation .LU) = 6000000 := by decide

/-! ## State aid (Art. 10) -/

/-- Art. 10: Arts. 107 to 109 TFEU apply, except to payments under the Regulation within the
    scope of Art. 42 TFEU; national financing beyond the Regulation is assessed as a whole under
    Art. 10(1). -/
def stateAidRulesApply (paymentUnderRegulation withinArt42 nationalTopUp : Bool) : Bool :=
  !(paymentUnderRegulation && withinArt42) || nationalTopUp

/-! ## Admissibility (Art. 11) -/

/-- Art. 11(1) and (3): grounds of inadmissibility. -/
inductive Ground where
  /-- Art. 11(1)(a): serious infringements (Art. 42 Reg 1005/2008, Art. 90 Reg 1224/2009, other
      CFP legislation). -/
  | seriousInfringement
  /-- Art. 11(1)(b): involvement with a vessel on the Union IUU vessel list or flying the flag of
      a non-cooperating third country. -/
  | iuuVessel
  /-- Art. 11(1)(c): environmental offences under Arts. 3 and 4 of Directive 2008/99 (only for
      applications under Art. 27). -/
  | environmentalOffence
  /-- Art. 11(3): fraud established by final decision (EMFF or EMFAF). -/
  | fraud
  deriving DecidableEq, Repr

/-- Art. 11(1)(a): the infringement is serious under Art. 42 of Reg 1005/2008 (via Art. 90 of Reg
    1224/2009, `IUU.seriousInfringement`) or under other CFP legislation. -/
def seriousInfringementGround (art90_2 : Bool) (art90_3 : Option Char) (otherCfp : Bool) : Bool :=
  IUU.seriousInfringement art90_2 art90_3 || otherCfp

/-- Art. 11(1), (3) and (4): a period of inadmissibility determined for an operator: the ground,
    the start date and the length in months. -/
structure Exclusion where
  /-- The ground (Art. 11(1) or (3)). -/
  ground : Ground
  /-- First day of the period (Art. 11(4)(c)). -/
  start : Date
  /-- Length in months (Art. 11(4)(a), (5)). -/
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 11(4)(a) and (5): the period lasts at least one year; longer national periods are
    allowed. -/
def Exclusion.durationOk (e : Exclusion) : Bool := 12 ≤ e.months

/-- Art. 11(1): the period covers an application submitted on `applied`; the environmental
    ground only counts for an application under Art. 27 (`aquaculture`). -/
def Exclusion.covers (e : Exclusion) (aquaculture : Bool) (applied : Date) : Bool :=
  (e.ground != .environmentalOffence || aquaculture) &&
    decide (e.start.toDays ≤ applied.toDays) &&
    decide (applied.toDays < (e.start.addMonths e.months).toDays)

/-- Art. 11(1) and (3): the application is inadmissible if any period covers it. -/
def inadmissible (exs : List Exclusion) (aquaculture : Bool) (applied : Date) : Bool :=
  exs.any (fun e => e.covers aquaculture applied)

/-- Art. 11: with no determination, an application is admissible. -/
theorem admissible_nil (a : Bool) (d : Date) : inadmissible [] a d = false := rfl

/-- Art. 11: further determinations only add inadmissibility. -/
theorem inadmissible_append (exs more : List Exclusion) (a : Bool) (d : Date)
    (h : inadmissible exs a d = true) : inadmissible (exs ++ more) a d = true := by
  unfold inadmissible at *
  rw [List.any_append, h]
  rfl

/-- Art. 11(1)(c): an environmental offence does not bar an application outside Art. 27. -/
theorem environmental_only_aquaculture (s : Date) (m : Nat) (d : Date) :
    inadmissible [⟨.environmentalOffence, s, m⟩] false d = false := by
  simp [inadmissible, Exclusion.covers]

/-- Arts. 11(2), 15 and 20: last day (day number) of the five years following an event, as a
    Reg 1182/71 period of years. -/
def fiveYearEnd (event : Date) : Nat := (Reg1182_71.Period.years 5).lastDay event

/-- Helper for Arts. 11(2), 15 and 20: the five years end after the event. -/
theorem le_fiveYearEnd {d : Date} (hd : d.Valid) : d.toDays ≤ fiveYearEnd d :=
  Date.toDays_le_addMonths hd 60

/-- Art. 11(2): a situation of Art. 11(1) occurring between the application and five years after
    the final payment leads to recovery of the support. -/
def recoveryRequired (applied finalPayment occurred : Date) : Bool :=
  decide (applied.toDays ≤ occurred.toDays) && decide (occurred.toDays ≤ fiveYearEnd finalPayment)

/-! ## Ineligible operations (Arts. 12, 13, 22(2), 26(2)) -/

/-- Art. 13: the ineligible operations or expenditure. -/
inductive Ineligible where
  /-- Art. 13(a): increase of fishing capacity (unless Art. 19). -/
  | capacityIncrease
  /-- Art. 13(b): equipment increasing the ability to find fish. -/
  | fishFinding
  /-- Art. 13(c): construction, acquisition or importation of vessels (unless Art. 17). -/
  | vesselAcquisition
  /-- Art. 13(d): transfer or reflagging to third countries, including joint ventures. -/
  | thirdCountryTransfer
  /-- Art. 13(e): temporary or permanent cessation (unless Arts. 20, 21). -/
  | cessation
  /-- Art. 13(f): exploratory fishing. -/
  | exploratoryFishing
  /-- Art. 13(g): transfer of ownership of a business. -/
  | businessTransfer
  /-- Art. 13(h): direct restocking, other than the excepted cases. -/
  | directRestocking
  /-- Art. 13(i): new ports or auction halls (new landing sites excepted). -/
  | newPortOrAuctionHall
  /-- Art. 13(j): market withdrawal mechanisms (unless Art. 26(2)). -/
  | marketWithdrawal
  /-- Art. 13(k): on-board investments to comply with Union law in force (unless Art. 22). -/
  | onBoardCompliance
  /-- Art. 13(l): on-board investments on vessels with under 60 days of activity. -/
  | lowActivityVessel
  /-- Art. 13(m): replacement or modernisation of an engine (unless Art. 18). -/
  | engineReplacement
  deriving DecidableEq, Repr

/-- Art. 13: the articles providing otherwise (Arts. 17 to 22 and 26); Art. 17(7): a supported
    first acquisition is not a transfer of ownership of a business under Art. 13(g). -/
def Ineligible.derogatingArticles : Ineligible → List Nat
  | .capacityIncrease => [19]
  | .vesselAcquisition => [17]
  | .businessTransfer => [17]
  | .cessation => [20, 21]
  | .marketWithdrawal => [26]
  | .onBoardCompliance => [22]
  | .engineReplacement => [18]
  | _ => []

/-- Art. 13: an operation falling under the listed categories is eligible only if each category
    is lifted by an article under which the operation is supported. -/
def eligibleUnderArt13 (hits : List Ineligible) (supportedUnder : List Nat) : Bool :=
  hits.all (fun c => c.derogatingArticles.any (fun a => a ∈ supportedUnder))

/-- Art. 13(l): fewer than 60 days of fishing activity in the two calendar years preceding the
    year of application bars on-board investments. -/
def lowActivity (daysInTwoYears : Nat) : Bool := daysInTwoYears < 60

/-- Art. 12(1): Member States may select an operation in scope of the specific objectives, not
    ineligible under Art. 13, and in accordance with Union law. -/
def selectable (inScope : Bool) (hits : List Ineligible) (supportedUnder : List Nat)
    (unionLawOk : Bool) : Bool :=
  inScope && eligibleUnderArt13 hits supportedUnder && unionLawOk

/-- Art. 13(b): no article lifts the bar on fish-finding equipment. -/
theorem fishFinding_never (s : List Nat) : eligibleUnderArt13 [.fishFinding] s = false := by
  simp [eligibleUnderArt13, Ineligible.derogatingArticles]

/-- Art. 13(d): no article lifts the bar on transfer to third countries. -/
theorem thirdCountry_never (s : List Nat) :
    eligibleUnderArt13 [.thirdCountryTransfer] s = false := by
  simp [eligibleUnderArt13, Ineligible.derogatingArticles]

/-- Art. 13: an operation in no category is not barred. -/
theorem eligible_nil (s : List Nat) : eligibleUnderArt13 [] s = true := rfl

/-- Art. 22(2): the on-board control components that derogate from Art. 13(k). -/
inductive ControlComponent where
  /-- Art. 22(2)(a): vessel tracking and electronic reporting. -/
  | trackingReporting
  /-- Art. 22(2)(b): remote electronic monitoring of the landing obligation. -/
  | remoteMonitoring
  /-- Art. 22(2)(c): continuous engine power monitoring. -/
  | enginePowerMonitoring
  deriving DecidableEq, Repr

/-- Art. 15: a supported Union fishing vessel may be transferred or reflagged outside the Union
    only after five years from the final payment. -/
def reflagAllowed (finalPayment transfer : Date) : Bool :=
  decide (fiveYearEnd finalPayment < transfer.toDays)

/-! ## Vessels (Arts. 2(2)(14), 16, 17 to 19) -/

/-- Arts. 2(2)(14), 16 to 19: the vessel data used by the fleet measures. -/
structure Vessel where
  /-- Overall length in centimetres. -/
  lengthCm : Nat
  /-- Uses towed gear (Art. 2(2)(14)(a)). -/
  towedGear : Bool
  /-- Inland fishing vessel (Art. 16). -/
  inland : Bool
  /-- Date of registration in the Union fleet register, or of entry into service for inland
      vessels (Art. 16(2)). -/
  registered : Date
  /-- The latest capacity report shows the segment in balance (Arts. 17(6)(a), 18(2)(a),
      19(2)(a)). -/
  segmentBalanced : Bool
  /-- Equipped for fishing activities (Art. 17(6)(b)). -/
  equipped : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(14)(a): small-scale coastal fishing vessel (under 12 m, no towed gear). -/
def Vessel.smallScaleCoastal (v : Vessel) : Bool := v.lengthCm < 1200 && !v.towedGear

/-- Arts. 17(6)(c), 18(1), 19(2)(b): not longer than 24 metres. -/
def Vessel.upTo24m (v : Vessel) : Bool := v.lengthCm ≤ 2400

/-- Arts. 17(6)(a), 18(2)(a), 19(2)(a) with Art. 16(1): the balance condition (waived for inland
    vessels). -/
def Vessel.balanceOk (v : Vessel) : Bool := v.inland || v.segmentBalanced

/-- Arts. 17(6)(d), (e), 18(2)(b), 19(2)(c) with Art. 16(2): full calendar years of registration
    (or service) preceding the year of application (see Assumptions). -/
def Vessel.calendarYears (v : Vessel) (applicationYear : Nat) : Nat :=
  if v.registered.month = 1 ∧ v.registered.day = 1 then applicationYear - v.registered.year
  else applicationYear - v.registered.year - 1

/-- Art. 2(2)(14): a small-scale coastal vessel is within the 24-metre limit. -/
theorem smallScale_upTo24m (v : Vessel) (h : v.smallScaleCoastal = true) : v.upTo24m = true := by
  simp only [Vessel.smallScaleCoastal, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [Vessel.upTo24m, decide_eq_true_eq]
  omega

/-! ## First acquisition of a fishing vessel (Art. 17) -/

/-- Art. 17(2): a natural person applying. -/
structure Person where
  /-- Date of birth. -/
  birth : Date
  /-- Years worked as fisher. -/
  yearsAsFisher : Nat
  /-- Adequate qualification acquired. -/
  qualified : Bool
  deriving DecidableEq, Repr

/-- Helper for Art. 17(2)(a): age in completed years on date `d`. -/
def ageAt (birth d : Date) : Nat :=
  if birth.month * 100 + birth.day ≤ d.month * 100 + d.day then d.year - birth.year
  else d.year - birth.year - 1

/-- Art. 17(2): no more than 40 years of age on the date of application, and five years as
    fisher or adequate qualification. -/
def Person.qualifies (p : Person) (applied : Date) : Bool :=
  ageAt p.birth applied ≤ 40 && (5 ≤ p.yearsAsFisher || p.qualified)

/-- Art. 17(2) to (4): who applies. -/
inductive Applicant where
  /-- Art. 17(2): a natural person. -/
  | natural (p : Person)
  /-- Art. 17(3): a legal entity owned by natural persons (`wholly` if wholly owned). -/
  | entity (owners : List Person) (wholly : Bool)
  /-- Art. 17(4): joint first acquisition by several natural persons. -/
  | joint (buyers : List Person)
  deriving Repr

/-- Art. 17(2) to (4): the applicant qualifies. -/
def Applicant.ok (applied : Date) : Applicant → Bool
  | .natural p => p.qualifies applied
  | .entity owners wholly => wholly && !owners.isEmpty && owners.all (·.qualifies applied)
  | .joint buyers => 2 ≤ buyers.length && buyers.all (·.qualifies applied)

/-- Art. 17(1), (4) and (5): the share acquired is the whole vessel or, for a natural person or a
    legal entity, at least 33 % (controlling rights); a joint acquisition is of the whole vessel. -/
def shareOk : Applicant → Nat → Bool
  | .joint _, s => s == 10000
  | _, s => 3300 ≤ s && s ≤ 10000

/-- Art. 17(6) with Art. 16: the vessel qualifies for first-acquisition support. -/
def Vessel.firstAcquisitionOk (v : Vessel) (applicationYear : Nat) : Bool :=
  v.balanceOk && v.equipped && v.upTo24m &&
    (if v.smallScaleCoastal then 3 else 5) ≤ v.calendarYears applicationYear &&
    v.calendarYears applicationYear ≤ 30

/-- Art. 17: support for the first acquisition of a fishing vessel. -/
def firstAcquisitionEligible (a : Applicant) (shareBp : Nat) (v : Vessel) (applied : Date) : Bool :=
  a.ok applied && shareOk a shareBp && v.firstAcquisitionOk applied.year

/-- Art. 17(2)(a): the age limit binds: a person aged 41 does not qualify. -/
theorem over40_not_qualified (p : Person) (d : Date) (h : 41 ≤ ageAt p.birth d) :
    p.qualifies d = false := by
  simp only [Person.qualifies, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; omega

/-- Art. 17(6)(c): no support for a vessel longer than 24 metres. -/
theorem firstAcquisition_length (a : Applicant) (s : Nat) (v : Vessel) (d : Date)
    (h : 2400 < v.lengthCm) : firstAcquisitionEligible a s v d = false := by
  have : v.upTo24m = false := by simp [Vessel.upTo24m]; omega
  simp [firstAcquisitionEligible, Vessel.firstAcquisitionOk, this]

/-! ## Engine replacement or modernisation (Art. 18) -/

/-- Art. 18(2)(c), (d) and (5): the engine data and the evidence of the CO2 reduction. -/
structure EngineCase where
  /-- Power of the current engine in kW. -/
  currentKw : Nat
  /-- Power of the new or modernised engine in kW. -/
  newKw : Nat
  /-- Manufacturer-certified CO2 emissions (current, new), if comparable (Art. 18(5)(a)). -/
  certifiedCo2 : Option (Nat × Nat)
  /-- Manufacturer-certified fuel consumption (current, new), if comparable (Art. 18(5)(b)). -/
  certifiedFuel : Option (Nat × Nat)
  /-- The new engine uses an identified energy-efficient technology (second subpara., (a)). -/
  efficientTechnology : Bool
  /-- Age difference between the engines in years (second subpara., (a)). -/
  ageGapYears : Nat
  /-- Fuel or propulsion considered to emit less CO2 (second subpara., (b)). -/
  lowerCarbonFuel : Bool
  /-- Member State measurement (current, new) of CO2 or fuel under normal fishing effort
      (second subpara., (c)). -/
  measured : Option (Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 18(2)(d) and (5): the new value is at least 20 % below the current value. -/
def twentyPctLess : Option (Nat × Nat) → Bool
  | some (old, new) => 5 * new ≤ 4 * old
  | none => false

/-- Art. 18(5): the 20 % CO2 reduction is met (first subparagraph when a comparison is possible,
    otherwise the second subparagraph; see Assumptions). -/
def EngineCase.co2ReductionMet (c : EngineCase) : Bool :=
  if c.certifiedCo2.isSome || c.certifiedFuel.isSome then
    twentyPctLess c.certifiedCo2 || twentyPctLess c.certifiedFuel
  else
    (c.efficientTechnology && 7 ≤ c.ageGapYears) || c.lowerCarbonFuel || twentyPctLess c.measured

/-- Art. 18(1) and (2) with Art. 16: support for replacing or modernising an engine. -/
def engineEligible (v : Vessel) (applicationYear : Nat) (c : EngineCase) : Bool :=
  v.upTo24m && v.balanceOk && 5 ≤ v.calendarYears applicationYear && c.newKw ≤ c.currentKw &&
    (v.smallScaleCoastal || c.co2ReductionMet)

/-- Art. 18(2)(c), (d): no support for an engine with more power. -/
theorem engine_no_more_power (v : Vessel) (y : Nat) (c : EngineCase) (h : c.currentKw < c.newKw) :
    engineEligible v y c = false := by
  have : ¬ c.newKw ≤ c.currentKw := by omega
  simp [engineEligible, this]

/-- Art. 18(2)(c): small-scale coastal vessels need no CO2 reduction. -/
theorem engine_smallScale_no_co2 (v : Vessel) (y : Nat) (c : EngineCase)
    (hs : v.smallScaleCoastal = true) :
    engineEligible v y c = (v.upTo24m && v.balanceOk && decide (5 ≤ v.calendarYears y) &&
      decide (c.newKw ≤ c.currentKw)) := by
  simp [engineEligible, hs]

/-! ## Increase in gross tonnage (Art. 19) -/

/-- Art. 19(3): the eligible purposes. -/
inductive GtPurpose where
  /-- Art. 19(3)(a): crew accommodation, sanitary, common areas, kitchen, shelter deck. -/
  | crewAccommodation
  /-- Art. 19(3)(b): fire prevention, safety and alarm, noise reduction. -/
  | safetySystems
  /-- Art. 19(3)(c): integrated bridge systems. -/
  | integratedBridge
  /-- Art. 19(3)(d): more efficient engine or propulsion within the certified power. -/
  | efficientEngine
  /-- Art. 19(3)(e): replacement or renovation of the bulbous bow. -/
  | bulbousBow
  deriving DecidableEq, Repr

/-- Art. 19(2)(d): where the compensating capacity was withdrawn. -/
inductive WithdrawnFrom where
  | sameSegment | unbalancedSegment | other
  deriving DecidableEq, Repr

/-- Art. 19(2)(d) and (3): the operation increasing gross tonnage. -/
structure GtIncrease where
  /-- The purpose (Art. 19(3)). -/
  purpose : GtPurpose
  /-- Increase in gross tonnage, in hundredths of GT. -/
  increase : Nat
  /-- Capacity withdrawn beforehand, in hundredths of GT. -/
  withdrawn : Nat
  /-- The withdrawal took place without public aid. -/
  withoutAid : Bool
  /-- Segment of the withdrawal. -/
  source : WithdrawnFrom
  /-- Better energy efficiency or lower CO2 (Art. 19(3)(d), (e)). -/
  improvesEfficiency : Bool
  /-- Engine power not exceeding the vessel's previously certified engine power (under Art. 40(1)
      Reg 1224/2009; for inland vessels that reference does not apply, Art. 16(1)), with the
      maximum power output certified by the manufacturer (Art. 19(3)(d)). -/
  withinCertifiedPower : Bool
  deriving DecidableEq, Repr

/-- Art. 19(3): the purpose conditions (for inland vessels Art. 16(1) only removes the reference
    to Reg 1224/2009 in point (d); the power cap and certification still apply). -/
def GtIncrease.purposeOk (g : GtIncrease) : Bool :=
  match g.purpose with
  | .efficientEngine => g.improvesEfficiency && g.withinCertifiedPower
  | .bulbousBow => g.improvesEfficiency
  | _ => true

/-- Art. 19(2)(d) with Art. 16(1): prior withdrawal without public aid of at least the same
    capacity from the same segment or a segment not in balance (waived for inland vessels). -/
def GtIncrease.compensated (g : GtIncrease) : Bool :=
  g.withoutAid && g.increase ≤ g.withdrawn && g.source != .other

/-- Art. 19: support for an increase in gross tonnage. -/
def gtEligible (v : Vessel) (applicationYear : Nat) (g : GtIncrease) : Bool :=
  v.balanceOk && v.upTo24m && 10 ≤ v.calendarYears applicationYear &&
    (v.inland || g.compensated) && g.purposeOk

/-! ## Permanent cessation (Art. 20) -/

/-- Art. 20(2): the conditions of the permanent cessation. -/
structure PermanentCessation where
  /-- Art. 20(2)(a): foreseen in an action plan under Art. 22(4) CFP. -/
  inActionPlan : Bool
  /-- Art. 20(2)(b): scrapping, or decommissioning and retrofitting. -/
  scrappedOrRetrofitted : Bool
  /-- Art. 20(2)(c): the vessel is registered as active. -/
  active : Bool
  /-- Art. 20(2)(c): days of fishing at sea in each of the last two calendar years. -/
  vesselDays : Nat × Nat
  /-- Art. 20(2)(d): capacity removed, licences and authorisations withdrawn. -/
  capacityRemoved : Bool
  deriving DecidableEq, Repr

/-- Art. 20(3): the beneficiary. -/
inductive PermanentBeneficiary where
  /-- Art. 20(3)(a): the owner of the vessel. -/
  | owner
  /-- Art. 20(3)(b): a fisher with days at sea on board in each of the last two calendar years. -/
  | fisher (days : Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 20(2)(c) and (3)(b): at least 90 days in each of the two years. -/
def ninetyEachYear (d : Nat × Nat) : Bool := 90 ≤ d.1 && 90 ≤ d.2

/-- Art. 20 with Art. 16(1): support for permanent cessation (none for inland vessels). -/
def permanentEligible (v : Vessel) (c : PermanentCessation) (b : PermanentBeneficiary) : Bool :=
  !v.inland && c.inActionPlan && c.scrappedOrRetrofitted && c.active &&
    ninetyEachYear c.vesselDays && c.capacityRemoved &&
    match b with
    | .owner => true
    | .fisher d => ninetyEachYear d

/-- Art. 16(1): no permanent cessation for inland fishing vessels. -/
theorem permanent_not_inland (v : Vessel) (c : PermanentCessation) (b : PermanentBeneficiary)
    (h : v.inland = true) : permanentEligible v c b = false := by
  simp [permanentEligible, h]

/-- Art. 20(2)(e): the beneficiary registers a fishing vessel within five years of the receipt
    of the support. -/
def registrationBarBreached (received registered : Date) : Bool :=
  decide (registered.toDays ≤ fiveYearEnd received)

/-- Art. 20(3), second subparagraph: amount (cents) recovered from a fisher who returns to fishing
    on `returned`, proportionate to the part of the five years not respected. -/
def fisherRecovery (paid : Nat) (received returned : Date) : Nat :=
  if returned.toDays < fiveYearEnd received then
    min paid (paid * (fiveYearEnd received - returned.toDays) /
      (fiveYearEnd received - received.toDays))
  else 0

/-- Art. 20(3): never more than the amount paid is recovered. -/
theorem fisherRecovery_le (p : Nat) (r t : Date) : fisherRecovery p r t ≤ p := by
  unfold fisherRecovery
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Art. 20(3): an earlier return to fishing never lowers the recovery. -/
theorem fisherRecovery_antitone (p : Nat) (r : Date) {t1 t2 : Date}
    (h : t1.toDays ≤ t2.toDays) : fisherRecovery p r t2 ≤ fisherRecovery p r t1 := by
  unfold fisherRecovery
  by_cases h2 : t2.toDays < fiveYearEnd r
  · have h1 : t1.toDays < fiveYearEnd r := by omega
    simp only [h1, h2, ↓reduceIte]
    exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _)
      (Nat.div_le_div_right (Nat.mul_le_mul_left p (by omega)))⟩
  · simp only [h2, ↓reduceIte]; exact Nat.zero_le _

/-! ## Temporary cessation (Art. 21) -/

/-- Art. 21(2): the grounds of temporary cessation. -/
inductive TempGround where
  /-- Art. 21(2)(a): conservation measures (Art. 7(1)(a), (b), (c), (i), (j) CFP, or RFMO). -/
  | conservation
  /-- Art. 21(2)(b): Commission measures for a serious threat (Art. 12 CFP). -/
  | commissionThreat
  /-- Art. 21(2)(c): Member State emergency measures (Art. 13 CFP). -/
  | nationalEmergency
  /-- Art. 21(2)(d): interruption of an SFPA by force majeure. -/
  | sfpaInterruption
  /-- Art. 21(2)(e): natural disasters, environmental incidents or health crises. -/
  | disasterOrCrisis
  deriving DecidableEq, Repr

/-- Art. 16(1): only ground (e) is available to inland fishing vessels. -/
def TempGround.availableInland : TempGround → Bool
  | .disasterOrCrisis => true
  | _ => false

/-- Art. 21(5): the claimant of temporary cessation support. -/
inductive TempClaimant where
  /-- Art. 21(5)(a): owner or operator of a vessel (`active` if registered as active). -/
  | vesselOwner (active : Bool)
  /-- Art. 21(5)(b): fisher on board. -/
  | fisherOnBoard
  /-- Art. 21(5)(c): fisher on foot. -/
  | fisherOnFoot
  deriving DecidableEq, Repr

/-- Art. 21: a request for temporary cessation support. -/
structure TempRequest where
  /-- Art. 21(2): the ground. -/
  ground : TempGround
  /-- Art. 21(4): scientific advice requires a reduction of fishing effort. -/
  adviceRequiresReduction : Bool
  /-- Art. 21(3): days stopped in the calendar year concerned (also the days compensated). -/
  stoppedDays : Nat
  /-- Art. 21(5): the claimant. -/
  claimant : TempClaimant
  /-- Art. 21(5): days of activity during the last two calendar years. -/
  activityDays : Nat
  /-- Art. 21(5), last subparagraph: eel fishery. -/
  eel : Bool
  /-- Inland fishing vessel (Art. 16(1)). -/
  inland : Bool
  /-- Art. 21(6): days already compensated in the programming period for the vessel or fisher. -/
  priorDays : Nat
  deriving DecidableEq, Repr

/-- Art. 21(6): the 12-month cap, in days (see Assumptions). -/
def tempCapDays : Nat := 365

/-- Art. 21(5)(a): an owner or operator needs a vessel registered as active. -/
def TempClaimant.ok : TempClaimant → Bool
  | .vesselOwner active => active
  | _ => true

/-- Art. 21 with Art. 16(1): the request qualifies. -/
def TempRequest.eligible (r : TempRequest) : Bool :=
  (!r.inland || r.ground.availableInland) &&
    (r.ground != .conservation || r.adviceRequiresReduction) &&
    30 ≤ r.stoppedDays && r.claimant.ok && (r.eel || 120 ≤ r.activityDays) &&
    r.priorDays + r.stoppedDays ≤ tempCapDays

/-- Art. 21(6): an eligible request keeps the total within 12 months. -/
theorem temp_cap (r : TempRequest) (h : r.eligible = true) :
    r.priorDays + r.stoppedDays ≤ tempCapDays := by
  simp only [TempRequest.eligible, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 21(3): an eligible request covers at least 30 days. -/
theorem temp_min (r : TempRequest) (h : r.eligible = true) : 30 ≤ r.stoppedDays := by
  simp only [TempRequest.eligible, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-! ## Co-financing (Art. 40) -/

/-- Art. 40: maximum EMFAF co-financing rate per specific objective, in basis points. -/
def coFinancingCapBp : SO → Nat
  | .p1e => 10000
  | _ => 7000

/-- Art. 40: the EMFAF contribution (cents) stays within the rate of the eligible public
    expenditure (cents). -/
def coFinancingOk (so : SO) (eligiblePublic emfaf : Nat) : Bool :=
  emfaf * 10000 ≤ eligiblePublic * coFinancingCapBp so

/-- Art. 40: only the outermost-region objective reaches 100 %. -/
theorem coFinancing_full_iff (so : SO) : coFinancingCapBp so = 10000 ↔ so = .p1e := by
  cases so <;> decide

/-! ## Aid intensity (Art. 41, Annex III) -/

/-- Annex III: the rows (row 2 split into its three indents). -/
inductive Row where
  /-- Row 1: Arts. 17, 18 and 19. -/
  | r1
  /-- Row 2, first indent: size or species selectivity of gear. -/
  | r2Selectivity
  /-- Row 2, second indent: port infrastructure for unwanted catches. -/
  | r2Ports
  /-- Row 2, third indent: marketing of unwanted catches. -/
  | r2Marketing
  /-- Row 3: health, safety and working conditions (not Art. 19). -/
  | r3
  /-- Row 4: outermost regions. -/
  | r4
  /-- Row 5: remote Greek islands and Dugi Otok, Vis, Mljet and Lastovo. -/
  | r5
  /-- Row 6: Art. 22. -/
  | r6
  /-- Row 7: small-scale coastal fishing. -/
  | r7
  /-- Row 8: public bodies and SGEI undertakings. -/
  | r8
  /-- Row 9: Art. 39 compensation. -/
  | r9
  /-- Row 10: Arts. 23, 25 and Priority 4. -/
  | r10
  /-- Row 11: systems for exchanging fishing opportunities. -/
  | r11
  /-- Row 12: running costs of local action groups. -/
  | r12
  /-- Row 13: Art. 30 with one of the criteria. -/
  | r13
  /-- Row 14: other operations with all three criteria. -/
  | r14
  /-- Row 15: producer and interbranch organisations. -/
  | r15
  /-- Row 16: financial instruments (not row 1). -/
  | r16
  /-- Row 17: sustainable aquaculture by SMEs. -/
  | r17
  /-- Row 18: innovative products, processes or equipment. -/
  | r18
  /-- Row 19: organisations of fishers or other collective beneficiaries. -/
  | r19
  deriving DecidableEq, Repr

/-- Annex III: the maximum aid intensity rate of each row, in basis points. -/
def Row.rateBp : Row → Nat
  | .r1 => 4000
  | .r2Selectivity => 10000
  | .r2Ports | .r2Marketing | .r3 => 7500
  | .r4 | .r5 | .r6 => 8500
  | .r7 | .r8 | .r9 | .r10 | .r11 | .r12 | .r13 | .r14 => 10000
  | .r15 => 7500
  | .r16 => 10000
  | .r17 => 6000
  | .r18 => 7500
  | .r19 => 6000

/-- Art. 41(1): the general maximum aid intensity, 50 %. -/
def defaultAidBp : Nat := 5000

/-- Art. 41: the maximum aid intensity of an operation falling under `rows` of Annex III: row 1
    prevails (Art. 41(4)); otherwise the highest of rows 2 to 19 (Art. 41(3)); otherwise 50 %
    (Art. 41(1)). Rows 2 to 19 are all at least 60 %, so starting from 50 % gives the highest
    row. -/
def maxAidBp (rows : List Row) : Nat :=
  if Row.r1 ∈ rows then Row.r1.rateBp else rows.foldr (fun r acc => max r.rateBp acc) defaultAidBp

/-- Annex III: rows 2 to 19 are all at least 60 %, above the general 50 %. -/
theorem rows_above_default (r : Row) (h : r ≠ .r1) : defaultAidBp < r.rateBp := by
  cases r <;> simp_all [Row.rateBp, defaultAidBp]

/-- Annex III: no rate exceeds 100 %. -/
theorem rate_le (r : Row) : r.rateBp ≤ 10000 := by cases r <;> decide

/-- Helper for Art. 41: the fold stays within 100 %. -/
theorem foldr_le (rows : List Row) :
    rows.foldr (fun r acc => max r.rateBp acc) defaultAidBp ≤ 10000 := by
  induction rows with
  | nil => decide
  | cons r rs ih =>
    simp only [List.foldr_cons]
    exact Nat.max_le.mpr ⟨rate_le r, ih⟩

/-- Art. 41: the maximum aid intensity never exceeds 100 %. -/
theorem maxAid_le (rows : List Row) : maxAidBp rows ≤ 10000 := by
  unfold maxAidBp
  split
  · decide
  · exact foldr_le rows

/-- Art. 41(4): row 1 prevails over every other row. -/
theorem maxAid_row1 (rows : List Row) (h : Row.r1 ∈ rows) : maxAidBp rows = 4000 := by
  simp [maxAidBp, h, Row.rateBp]

/-- Art. 41(3): among rows 2 to 19, a further row never lowers the rate. -/
theorem maxAid_cons (r : Row) (rows : List Row) (hr : r ≠ .r1) (h : Row.r1 ∉ rows) :
    maxAidBp rows ≤ maxAidBp (r :: rows) := by
  have h' : Row.r1 ∉ r :: rows := by
    intro hm
    rcases List.mem_cons.mp hm with he | he
    · exact hr he.symm
    · exact h he
  unfold maxAidBp
  simp only [h', h, ↓reduceIte, List.foldr_cons]
  exact Nat.le_max_right _ _

/-- Art. 41(4), counterexample to monotonicity: adding row 1 lowers small-scale coastal fishing
    from 100 % to 40 %. -/
theorem maxAid_row1_lowers : maxAidBp [.r7] = 10000 ∧ maxAidBp [.r7, .r1] = 4000 := by decide

/-- Art. 41: the public aid (cents) stays within the maximum intensity of the total eligible
    expenditure (cents). -/
def aidOk (rows : List Row) (eligible publicAid : Nat) : Bool :=
  publicAid * 10000 ≤ eligible * maxAidBp rows

/-! ## Non-vacuity -/

/-- Non-vacuity for Art. 17: a 30-year-old fisher with eight years at sea buying a 10-metre
    passive-gear vessel registered on 1 March 2015 qualifies in 2026. -/
theorem firstAcquisition_witness :
    firstAcquisitionEligible (.natural ⟨⟨1996, 5, 2⟩, 8, false⟩) 10000
      ⟨1000, false, false, ⟨2015, 3, 1⟩, true, true⟩ ⟨2026, 3, 10⟩ = true := by decide

end EuLaw.Fisheries.EMFAF
