import EuLawLean.Migration.AMIF

/-!
# Regulation (EU) 2021/1147 (AMIF): tests

Invented but realistic programmes, projects and admissions, checked with `#guard`: the budget,
the thematic facility, pre-financing, co-financing, the minimum shares, the mid-term review,
the resettlement and relocation lump sums, operating support, eligible entities, emergency
assistance, reporting deadlines and the Annex I allocation key. Figures for Member States are
hypothetical inputs, not statistics.
-/

namespace EuLaw.Migration.AMIF.Tests

open EuLaw.Time EuLaw.Migration.AMIF
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 1 and 40) -/

#guard entryIntoForce == ⟨2021, 7, 15⟩
#guard inPeriod ⟨2021, 1, 1⟩ && inPeriod ⟨2027, 12, 31⟩ && !inPeriod ⟨2028, 1, 1⟩
#guard !inPeriod ⟨2020, 12, 31⟩

/-! ## Budget (Arts. 10 and 13) -/

#guard envelope == 988200000000
#guard programmesAmount + thematicAmount == envelope
#guard annexIAmount + midTermAmount == programmesAmount
-- Art. 10(3): EUR 41 504 400 of technical assistance is the cap.
#guard technicalAssistanceOk 4150440000 && !technicalAssistanceOk 4150500000
-- Art. 10(4): Italy transfers 5 % of a EUR 400 million ERDF allocation, not 6 %.
#guard transferInOk .erdf 40000000000 2000000000 && !transferInOk .erdf 40000000000 2400000000
#guard transferUseOk .italy .italy && !transferUseOk .italy .greece
-- Art. 13(2): EUR 45 million of the mid-term amount left unallocated goes to the thematic facility.
#guard thematicAfterMidTerm 100000000000 == thematicAmount + 4500000000

/-! ## Thematic facility (Art. 11) -/

#guard !annexIIIOnly .emergencyAssistance (some .exceptionalInflux)
#guard !annexIIIOnly .emergencyAssistance (some .massInflux)
#guard annexIIIOnly .emergencyAssistance (some .thirdCountry)
#guard annexIIIOnly .unionActions none && annexIIIOnly .resettlement none
-- Art. 11(4) and (9): EUR 800 million for solidarity and EUR 200 million for local integration.
#guard thematicMinimaOk 80000000000 20000000000
#guard !thematicMinimaOk 70000000000 20000000000
#guard selectable false && !selectable true

/-! ## Pre-financing (Art. 14) -/

#guard cumulativePrefinancingBp 2021 2021 == 400
#guard cumulativePrefinancingBp 2021 2023 == 1200
-- Art. 14(2): a programme adopted in 2022 receives 4 % + 3 % in 2022.
#guard cumulativePrefinancingBp 2022 2021 == 0 && cumulativePrefinancingBp 2022 2022 == 700
#guard cumulativePrefinancingBp 2022 2030 == 2700

/-! ## Co-financing (Art. 15) -/

-- A EUR 1 million reception project: EUR 750 000 at most from the Union.
#guard contributionOk .standard .total 75000000 25000000 75000000
#guard !contributionOk .standard .total 75000000 25000000 75000001
-- Alternatives to detention (Annex IV): 90 %.
#guard contributionOk .annexIV .total 100000000 0 90000000
#guard AnnexIVAction.alternativesToDetention.rateBp == 9000
-- Operating support, emergency assistance and solidarity actions: 100 %.
#guard contributionOk .operatingSupport .total 100000000 0 100000000
#guard contributionOk .solidarity .total 100000000 0 100000000
-- Public-only base: EUR 600 000 public and EUR 400 000 private: 75 % of 600 000 only.
#guard contributionOk .standard .publicOnly 60000000 40000000 45000000
#guard !contributionOk .standard .publicOnly 60000000 40000000 45000001

/-! ## Programmes (Art. 16) -/

-- A EUR 100 million programme: EUR 15 million each to asylum and to legal migration.
#guard minimumSharesOk 10000000000 1500000000 1500000000 false false
-- Only EUR 10 million to legal migration, without explanation: non-compliant.
#guard !minimumSharesOk 10000000000 1500000000 1000000000 false false
-- With a detailed explanation for objective (b): compliant.
#guard minimumSharesOk 10000000000 1500000000 1000000000 false true
-- The explanation for (b) does not cover a shortfall under (a).
#guard !minimumSharesOk 10000000000 1000000000 1500000000 false true
#guard thirdCountryProjectApprovable true true && !thirdCountryProjectApprovable true false

/-! ## Mid-term review (Art. 17) and specific actions (Art. 18) -/

#guard midTermEffective == ⟨2025, 1, 1⟩
#guard referenceYears false == [2017, 2018, 2019] && referenceYears true == [2021, 2022, 2023]
-- EUR 200 million initial allocation, EUR 185 million covered: 7,5 % uncovered, eligible.
#guard midTermEligible 20000000000 18500000000
-- EUR 170 million covered: 15 % uncovered, not eligible.
#guard !midTermEligible 20000000000 17000000000
#guard specificFundingReuseOk false false && !specificFundingReuseOk true false

/-! ## Resettlement and humanitarian admission (Art. 19) -/

def syrianFamilyHead : Admission := { route := .unionResettlement, groups := [] }
def afghanJudge : Admission := { route := .humanitarianAdmission, groups := [.protectionNeeds] }
def sudaneseChild : Admission :=
  { route := .nationalResettlement, groups := [.unaccompaniedMinor, .womenChildrenAtRisk] }
def eritreanAdult : Admission := { route := .humanitarianAdmission, groups := [] }
def spouse : Admission := { route := .unionResettlement, groups := [], familyMember := true }
def noShow : Admission := { route := .unionResettlement, groups := [], effective := false }

#guard syrianFamilyHead.amount == 1000000
#guard afghanJudge.amount == 800000
-- Art. 19(4): two vulnerable groups, one amount of EUR 8 000.
#guard sudaneseChild.amount == 800000
#guard eritreanAdult.amount == 600000
-- Art. 19(5): the spouse counts only where accepted; Art. 19(7): a no-show counts nothing.
#guard spouse.claimable true == 1000000 && spouse.claimable false == 0
#guard noShow.claimable true == 0
#guard resettlementTotal true [syrianFamilyHead, afghanJudge, sudaneseChild, eritreanAdult, spouse, noShow] == 4200000

/-! ## Relocation and transfers (Art. 20) -/

#guard relocationAllocated .applicant false true == 1000000
#guard relocationAllocated .beneficiary true true == 1200000
-- Art. 20(4): no effective transfer, no amount.
#guard relocationAllocated .beneficiary false false == 0
#guard dublinTransferContribution true true == 50000
#guard dublinTransferContribution false true == 0

/-! ## Operating support (Art. 21) -/

-- EUR 120 million programme: at most EUR 18 million of operating support.
#guard operatingSupportOk 12000000000 1800000000
#guard !operatingSupportOk 12000000000 1800000001
#guard opCostEligible .returnObjective .staff && !opCostEligible .asylum .other

/-! ## International organisations (Art. 22) and entities (Art. 24) -/

#guard !verificationsRequired (Programmes.BMVI.IOProject.mk true true false)
#guard verificationsRequired (Programmes.BMVI.IOProject.mk false true false)
#guard ioAccountsDeadline 2026 == ⟨2026, 10, 15⟩

def twoPartners : Programmes.BMVI.Consortium := ⟨2, 1⟩
def thirdCountryOnly : Programmes.BMVI.Consortium := ⟨3, 0⟩

#guard entityEligible .memberState false none
#guard entityEligible .associatedThirdCountry true none
#guard !entityEligible .associatedThirdCountry false none
#guard entityEligible .listedThirdCountry false (some twoPartners)
#guard !entityEligible .listedThirdCountry false (some thirdCountryOnly)
#guard !entityEligible .naturalPerson true (some twoPartners)

/-! ## Emergency assistance (Art. 31) -/

def decision2022 : TemporaryProtection.CouncilDecision :=
  ⟨true, true, true, some ⟨2022, 3, 4⟩, true, true⟩

def ukraineInflux : Emergency :=
  { case := .massInflux, councilDecision := some decision2022, dulyJustified := true }
def influxNoDecision : Emergency := { case := .massInflux, dulyJustified := true }
def islandArrivals : Emergency := { case := .exceptionalInflux, dulyJustified := true }

#guard ukraineInflux.qualifies && !influxNoDecision.qualifies && islandArrivals.qualifies
#guard tpActivated (some decision2022) && !tpActivated none
#guard emergencyPrefinancingBp == 9500
#guard emergencyCostEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩
#guard !emergencyCostEligibleInTime ⟨2020, 12, 1⟩ ⟨2021, 6, 1⟩
#guard emergencyDecisionEnd ⟨2025, 3, 10⟩ == ⟨2026, 9, 10⟩
#guard !emergencyDecisionInForce ⟨2025, 3, 10⟩ ⟨2026, 9, 11⟩

/-! ## Cumulative financing (Art. 32) -/

def amifPart : Programmes.CERV.Contribution := ⟨"AMIF", 600, [1, 2]⟩
def esfPart : Programmes.CERV.Contribution := ⟨"ESF+", 300, [3]⟩
def esfOverlap : Programmes.CERV.Contribution := ⟨"ESF+", 300, [2]⟩

#guard cumulativeOk 1000 [amifPart, esfPart]
#guard !cumulativeOk 1000 [amifPart, esfOverlap]
#guard sealOfExcellence ⟨true, true, true⟩ && !sealOfExcellence ⟨true, true, false⟩

/-! ## Reporting (Arts. 33 to 35) and acts (Arts. 37 and 38) -/

#guard aprDue 2027 && !aprDue 2032
#guard aprPeriod 2024 == (⟨2022, 7, 1⟩, ⟨2023, 6, 30⟩)
#guard aprPeriod 2023 == (⟨2021, 1, 1⟩, ⟨2022, 6, 30⟩)
#guard Date.ofDays (observationsEnd [] ⟨2026, 2, 16⟩) == ⟨2026, 4, 16⟩
#guard deemedAccepted [] ⟨2026, 2, 16⟩ none
#guard !deemedAccepted [] ⟨2026, 2, 16⟩ (some ⟨2026, 4, 1⟩)
#guard objectionEnd [] ⟨2026, 3, 2⟩ false < objectionEnd [] ⟨2026, 3, 2⟩ true
#guard procedureOf 35 == .advisory && procedureOf 11 == .examination
#guard procedureOf 31 == .urgency

/-! ## Transitional provisions (Art. 39) -/

def phased : Programmes.BMVI.PhasedProject := ⟨true, 80000000, true, true, true, true⟩
def phasedSmall : Programmes.BMVI.PhasedProject := { phased with totalCost := 50000000 }

#guard phasedMayContinue phased && !phasedMayContinue phasedSmall

/-! ## Allocation key (Annex I) -/

#guard fixedAmount .malta == 2800000000 && fixedAmount .germany == 800000000
#guard countedFirstPermits 1000 200 150 50 == 600

-- Three hypothetical participants, figures in thousands of persons.
def dataA : Data := ⟨300, 0, 120, 5, 2000, 150, 80, 25⟩
def dataB : Data := ⟨100, 0, 60, 3, 1500, 120, 60, 20⟩
def dataC : Data := ⟨100, 0, 20, 2, 500, 30, 60, 5⟩
def participants : List (MemberState × Data) :=
  [(.germany, dataA), (.italy, dataB), (.greece, dataC)]

-- Fixed amounts: 8 + 8 + 28 million.
#guard fixedTotal (participants.map Prod.fst) == 4400000000
-- The three allocations stay within the Annex I amount.
#guard initialAllocation participants .germany dataA false + initialAllocation participants .italy dataB false + initialAllocation participants .greece dataC false ≤ annexIAmount
-- Greece's higher fixed amount: more than its criteria share alone.
#guard initialAllocation participants .greece dataC false > criteriaAllocation (annexIAmount - 4400000000) dataC (totalData (participants.map Prod.snd)) false
-- More applicants for Italy (totals unchanged) raise its allocation.
#guard criteriaAllocation 1000000 dataB (totalData [dataA, dataB, dataC]) false < criteriaAllocation 1000000 { dataB with applicants := 70 } (totalData [dataA, dataB, dataC]) false
-- Mid-term: the same data over the eligible States share EUR 1 045 million.
#guard midTermAllocation [dataA, dataB, dataC] dataA false ≤ midTermAmount

end EuLaw.Migration.AMIF.Tests
