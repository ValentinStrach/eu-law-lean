import EuLawLean.Programmes.BMVI

/-!
# Border Management and Visa Instrument: tests

Worked cases for `BMVI.lean` (Regulation (EU) 2021/1148, consolidated version
`02021R1148-20260612`, as amended by Regulation (EU) 2024/1349). Amounts are in euro cents, rates
in basis points; the border data, Member State lists and projects are illustrative, not the
figures actually used by the Commission.
-/

namespace EuLaw.Programmes.BMVI.Tests

open EuLaw.Time EuLaw.Programmes.BMVI
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 1 and 34, Regulation 2024/1349) -/

#guard entryIntoForce == ⟨2021, 7, 15⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard !solidarityRulesApply ⟨2026, 6, 11⟩
#guard solidarityRulesApply ⟨2026, 6, 12⟩

/-! ## Eligibility of actions (Art. 5(4)) -/

-- Surveillance equipment at an internal border where controls are not yet lifted.
def internalBorder : ActionFacts := ⟨true, false, false, false⟩
-- The same action during an emergency situation.
def internalBorderEmergency : ActionFacts := ⟨true, false, false, true⟩
-- A customs scanner whose primary purpose is customs control.
def customsScanner : ActionFacts := ⟨false, false, true, false⟩
-- An ordinary border surveillance project.
def ordinary : ActionFacts := ⟨false, false, false, false⟩

#guard !internalBorder.eligible
#guard internalBorderEmergency.eligible
#guard !customsScanner.eligible
#guard ordinary.eligible

/-! ## Budget (Arts. 7 and 10) -/

#guard envelope == 524100000000
#guard programmesAmount + thematicAmount == envelope
#guard annexIAmount + midTermAmount == programmesAmount
#guard stsAmount == 20056800000
#guard additionalDestination == .thematicFacility
#guard technicalAssistanceOk 2725320000
#guard !technicalAssistanceOk 3000000000
-- Transfer of EUR 5 million from an ERDF allocation of EUR 100 million: allowed (5 %).
#guard transferInOk .erdf 10000000000 500000000
#guard !transferInOk .erdf 10000000000 500000001
#guard transferUseOk .greece .greece
#guard !transferUseOk .greece .italy
-- EUR 500 million of the mid-term amount allocated: EUR 111 million go to the facility.
#guard thematicAfterMidTerm 50000000000 == thematicAmount + 11100000000

/-! ## Thematic facility (Art. 8) -/

#guard Component.specificActions.annexIIIOnly
#guard !Component.emergencyAssistance.annexIIIOnly
#guard !selectable true

/-! ## Pre-financing (Art. 11) -/

-- Programme adopted in 2021 (before 1 July): one instalment a year.
#guard cumulativePrefinancingBp 2021 2021 == 400
#guard cumulativePrefinancingBp 2021 2023 == 1200
#guard cumulativePrefinancingBp 2021 2026 == 2700
-- Programme adopted in 2022: the 2021 instalment is paid in 2022.
#guard cumulativePrefinancingBp 2022 2021 == 0
#guard cumulativePrefinancingBp 2022 2022 == 700
#guard cumulativePrefinancingBp 2022 2030 == 2700

/-! ## Co-financing (Art. 12) -/

#guard maxRateBp .standard == 7500
#guard maxRateBp .annexIV == 9000
#guard maxRateBp .specificAction == 9000
#guard maxRateBp .specialTransitScheme == 10000
#guard maxRateBp .solidarity == 10000
-- EUR 1 million project, EUR 800 000 public and EUR 200 000 private: 75 % of the total.
#guard contributionOk .standard .total 80000000 20000000 75000000
#guard !contributionOk .standard .publicOnly 80000000 20000000 75000000
#guard contributionOk .standard .publicOnly 80000000 20000000 60000000
#guard contributionOk .emergency .total 100000000 0 100000000

/-! ## Programmes (Art. 13) -/

-- EUR 200 million programme, EUR 15 million for visa policy: below 10 %, needs explanation.
#guard !visaShareOk 20000000000 1500000000 false
#guard visaShareOk 20000000000 1500000000 true
#guard visaShareOk 20000000000 2000000000 false

-- A patrol vessel, standards met, registered, 25 % multipurpose use.
def vessel : Equipment := ⟨true, true, true, 100, 25⟩
-- The same vessel, not registered in the pool.
def vesselUnregistered : Equipment := { vessel with registeredInPool := false }
-- The same vessel, 40 % customs use.
def vesselCustoms : Equipment := { vessel with complementaryUse := 40 }

#guard vessel.compliant
#guard !vesselUnregistered.compliant
#guard !vesselCustoms.compliant

/-! ## Mid-term review (Art. 14) -/

#guard midTermEffective == ⟨2025, 1, 1⟩
#guard referenceYears true == [2021, 2022, 2023]
#guard referenceYears false == [2017, 2018, 2019]
-- Initial allocation EUR 100 million, payment applications for EUR 95 million.
#guard midTermEligible 10000000000 9500000000
#guard !midTermEligible 10000000000 9000000000
#guard midTermEligibleMinCoverage 10000000000 1000000000

/-! ## Specific actions and operating support (Arts. 15 to 17, Annex VII) -/

#guard specificFundingReuseOk false false
#guard !specificFundingReuseOk true false
-- EUR 300 million programme, EUR 99 million operating support: exactly 33 %.
#guard operatingSupportOk .poland 30000000000 9900000000
#guard !operatingSupportOk .poland 30000000000 9900000001
-- Lithuania: 33 % of the programme without the STS, plus the STS amount.
#guard operatingSupportOk .lithuania 30000000000 23338056000
#guard !operatingSupportOk .lithuania 30000000000 23338056001
#guard opCostEligible .borders .runningCosts
#guard !opCostEligible .visa .runningCosts
#guard opCostEligible .itSystems .itManagement
#guard !opCostEligible .itSystems .realEstate

/-! ## International organisations, entities, emergency (Arts. 18, 20, 22, 25) -/

#guard !(IOProject.mk true true false).verificationsRequired
#guard (IOProject.mk true false false).verificationsRequired
#guard (IOProject.mk true true true).verificationsRequired
#guard ioAccountsDeadline 2026 == ⟨2026, 10, 15⟩

#guard entityEligible .memberState none
#guard !entityEligible .listedThirdCountry none
#guard entityEligible .listedThirdCountry (some ⟨2, 1⟩)
#guard !entityEligible .listedThirdCountry (some ⟨2, 0⟩)
#guard !entityEligible .otherThirdCountry (some ⟨3, 2⟩)
#guard !entityEligible .naturalPerson none

#guard commissionTARateBp == 10000
#guard emergencyPrefinancingBp == 9500
#guard emergencyCostEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 9, 1⟩
#guard !emergencyCostEligibleInTime ⟨2020, 12, 1⟩ ⟨2021, 9, 1⟩
#guard emergencyDecisionEnd ⟨2025, 3, 10⟩ == ⟨2026, 9, 10⟩
#guard emergencyDecisionInForce ⟨2025, 3, 10⟩ ⟨2026, 9, 10⟩
#guard !emergencyDecisionInForce ⟨2025, 3, 10⟩ ⟨2026, 9, 11⟩

/-! ## Cumulative financing (Art. 26) -/

def bmviPart : CERV.Contribution := ⟨"BMVI", 600, [1, 2]⟩
def isfPart : CERV.Contribution := ⟨"ISF", 300, [3]⟩
def overlapping : CERV.Contribution := ⟨"ISF", 300, [2]⟩

#guard cumulativeOk 1000 [bmviPart, isfPart]
#guard !cumulativeOk 1000 [bmviPart, overlapping]
#guard !cumulativeOk 800 [bmviPart, isfPart]
#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, false, true⟩

/-! ## Monitoring and reporting (Arts. 27 to 29) -/

#guard milestoneYear == 2024 && targetYear == 2029 && outputBaseline == 0
#guard midTermEvaluationDeadline == ⟨2024, 12, 31⟩
#guard aprDue 2023 && aprDue 2031 && !aprDue 2032
#guard aprDeadline 2027 == ⟨2027, 2, 15⟩
-- Report received on Monday 16 February 2026: observations until Thursday 16 April 2026.
#guard Date.ofDays (observationsEnd [] ⟨2026, 2, 16⟩) == ⟨2026, 4, 16⟩
#guard deemedAccepted [] ⟨2026, 2, 16⟩ none
#guard !deemedAccepted [] ⟨2026, 2, 16⟩ (some ⟨2026, 4, 1⟩)
#guard deemedAccepted [] ⟨2026, 2, 16⟩ (some ⟨2026, 4, 20⟩)

/-! ## Delegated and implementing acts (Arts. 31 and 32) -/

#guard delegationEnd == ⟨2027, 12, 31⟩
#guard objectionEnd [] ⟨2026, 3, 2⟩ false < objectionEnd [] ⟨2026, 3, 2⟩ true
#guard !mayAdoptWithoutOpinion .examination
#guard mayAdoptWithoutOpinion .advisory

/-! ## Transitional provisions (Art. 33) -/

def phased : PhasedProject := ⟨true, 400000000, true, true, true, true⟩
def phasedSmall : PhasedProject := { phased with totalCost := 250000000 }

#guard phased.mayContinue
#guard !phasedSmall.mayContinue

/-! ## Allocation key (Annex I) -/

#guard fixedAmount .greece == 2800000000
#guard fixedAmount .malta == 2800000000
#guard fixedAmount .austria == 800000000
#guard stsOf .lithuania == stsAmount
#guard stsOf .latvia == 0
#guard landBp + seaBp + airportBp + consularBp == 10000
#guard weightedLength [⟨200, .high⟩, ⟨300, .medium⟩] == 1900
#guard weightedLength [⟨4000, .critical⟩, ⟨3000, .medium⟩] == 29000
#guard weightedLength [⟨90, .low⟩] == 90

-- Illustrative data for three participants.
def dGreece : Data := ⟨weightedLength [⟨200, .high⟩, ⟨300, .medium⟩],
  weightedLength [⟨4000, .critical⟩, ⟨3000, .medium⟩], 2000000, 30000, 5000000, 40000,
  30000000, 10000, 120, 900000⟩
def dLithuania : Data := ⟨weightedLength [⟨500, .high⟩, ⟨300, .medium⟩],
  weightedLength [⟨90, .low⟩], 6000000, 20000, 100000, 500, 3000000, 2000, 60, 400000⟩
def dAustria : Data := ⟨0, 0, 0, 0, 0, 0, 25000000, 5000, 150, 1100000⟩
def three : List (MemberState × Data) :=
  [(.greece, dGreece), (.lithuania, dLithuania), (.austria, dAustria)]

#guard fixedTotal (three.map Prod.fst) == 24456800000
#guard initialAllocation three .greece dGreece == 176538155288
#guard initialAllocation three .lithuania dLithuania == 87171585633
#guard initialAllocation three .austria dAustria == 41990259070
-- The three allocations exhaust the Art. 10(1)(a) amount up to rounding (9 cents).
def threeTotal : Nat := initialAllocation three .greece dGreece +
  initialAllocation three .lithuania dLithuania + initialAllocation three .austria dAustria
#guard annexIAmount - threeTotal == 9
-- Mid-term review (Art. 14(1)): the EUR 611 million by the criteria only.
#guard midTermAllocation [dGreece, dLithuania, dAustria] dGreece == 37744561601
#guard midTermAllocation [dGreece, dLithuania, dAustria] dAustria == 8948571304

end EuLaw.Programmes.BMVI.Tests
