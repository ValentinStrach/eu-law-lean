import EuLawLean.Programmes.NDICI

/-!
# NDICI-Global Europe: tests

Worked cases for `NDICI.lean` (Regulation (EU) 2021/947, consolidated version
02021R0947-20260524, as amended by Regulation (EU) 2026/995). Amounts are in euro cents; the
applicants, measures and operations are illustrative.
-/

namespace EuLaw.Programmes.NDICI.Tests

open EuLaw.Time EuLaw.Programmes.NDICI

/-! ## Dates (Arts. 1, 49, 50, 51) -/

#guard entryIntoForce == ⟨2021, 6, 14⟩
#guard applicationDate == ⟨2021, 1, 1⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard repealDate .reg2017_1601 == ⟨2021, 8, 1⟩
#guard repealDate .dec466_2014 == ⟨2022, 1, 1⟩
#guard eibMandateCovers ⟨2021, 12, 31⟩
#guard !eibMandateCovers ⟨2022, 1, 1⟩

/-! ## Budget (Arts. 6 and 17) -/

#guard envelope == 7946200000000
#guard geographic == 6038800000000
#guard regionMin .neighbourhood == 1932300000000
#guard regionMin .subSaharanAfrica == 2918100000000
#guard regionMin .asiaPacific == 848900000000
#guard regionMin .americasCaribbean == 339500000000
#guard thematicAmount .globalChallenges == 272600000000
#guard rapidResponse == 318200000000
#guard cushion == 953400000000
#guard art9WithinCeiling (eur 270000000)
#guard !art9WithinCeiling (eur 270000001)

-- The cushion: EUR 2 billion more for Sub-Saharan Africa lets that area rise above its floor.
def africaBoost : GeoArea → Nat
  | .subSaharanAfrica => regionMin .subSaharanAfrica + eur 2000000000
  | a => regionMin a

def cushionAfrica : CushionUse := ⟨eur 2000000000, 0, 0⟩

#guard cushionAfrica.valid
#guard regionalOk africaBoost (cushionAfrica.amount .geographic)
-- Without the cushion money the same split does not add up.
#guard !regionalOk africaBoost geographic
-- Cutting Asia and the Pacific to fund the Neighbourhood is not allowed.
def shiftFromAsia : GeoArea → Nat
  | .asiaPacific => regionMin .asiaPacific - eur 500000000
  | .neighbourhood => regionMin .neighbourhood + eur 500000000
  | a => regionMin a

#guard !regionalOk shiftFromAsia geographic
-- Using more than the whole cushion is not valid.
#guard !(CushionUse.valid ⟨eur 5000000000, eur 3000000000, eur 2000000000⟩)

/-! ## Spending targets (Arts. 3(4), 20, 22) -/

#guard odaTargetMet 93 100
#guard !odaTargetMet 92 100
#guard incentiveIndicative == eur 1932300000
#guard cbcIndicativeMax == eur 966150000
#guard cbcCofinancingOk 90 100
#guard !cbcCofinancingOk 91 100
#guard cbcPrefinancingOk 80 100

/-! ## Military actors and excluded activities (Arts. 9, 29) -/

def trainingCase : MilitaryCase := ⟨true, true, true, true, .development⟩

#guard trainingCase.allowed
#guard !({ trainingCase with use := .combatTraining }).allowed
#guard !({ trainingCase with consensus := false }).allowed

def coalPlant : ExclusionCheck := ⟨false, false, true, true, false, false⟩

#guard coalPlant.excluded
#guard !({ coalPlant with strictlyNecessary := true, mitigated := true }).excluded
#guard ({ coalPlant with humanRightsRisk := true, strictlyNecessary := true, mitigated := true }).excluded

/-! ## Exceptional assistance measures and adoption (Arts. 23(6), 25, 27(3)) -/

def eam : ExceptionalMeasure := ⟨18, 6, 6, true, false⟩

#guard eam.valid
#guard eam.totalMonths == 30
#guard eam.endDate ⟨2025, 3, 1⟩ == ⟨2027, 9, 1⟩
#guard !(ExceptionalMeasure.valid ⟨18, 7, 0, true, false⟩)
#guard !(ExceptionalMeasure.valid ⟨18, 6, 0, false, false⟩)
#guard ExceptionalMeasure.valid ⟨12, 0, 0, false, true⟩
#guard secondMeasureOk true 18
#guard !secondMeasureOk false 12

-- Individual measure of EUR 5 million: no examination; EUR 5 000 001: examination.
#guard !examinationRequired .individual false (eur 5000000)
#guard examinationRequired .individual false (eur 5000001)
-- Exceptional assistance measure of EUR 20 million: no examination.
#guard !examinationRequired .exceptional true (eur 20000000)
#guard examinationRequired .exceptional true (eur 20000001)
-- Rapid response action plan of EUR 8 million: no examination.
#guard !examinationRequired .actionPlan true (eur 8000000)
#guard examinationRequired .actionPlan false (eur 8000000)
-- The two readings of Art. 25(2)(b) for a special measure outside rapid response.
#guard exemptWide .special false (eur 8000000)
#guard !exemptNarrow .special false (eur 8000000)
-- Technical amendment: +EUR 2 million on EUR 15 million is within 20 %; +EUR 4 million is not.
#guard technicalAmendmentExempt (eur 15000000) (eur 2000000) false
#guard !technicalAmendmentExempt (eur 15000000) (eur 4000000) false
-- 20 % of EUR 80 million exceeds the EUR 10 million cap.
#guard !technicalAmendmentExempt (eur 80000000) (eur 16000000) false
#guard communicationDeadline ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard difficultConditionsGrantOk (eur 1000000) 18 12 true
#guard !difficultConditionsGrantOk (eur 1000000) 18 12 false
#guard !difficultConditionsGrantOk (eur 1000001) 12 0 false

/-! ## Eligibility (Art. 28) -/

def geoAfrica : Procedure := { funding := .geographic .subSaharanAfrica }
def kenya : Country := { odaRecipient := true }
def india : Country := { odaRecipient := true, g20 := true }
def usa : Country := { oecd := true, g20 := true }
def russiaC : Country := { russia := true }

#guard eligible geoAfrica { nationality := kenya }
#guard !eligible geoAfrica { nationality := india }
#guard eligible { geoAfrica with countryParticipates := true } { nationality := india }
#guard !eligible geoAfrica { nationality := usa }
#guard eligible { geoAfrica with inLdcOrHipc := true } { nationality := usa }
#guard eligible geoAfrica { nationality := usa, internationalOrganisation := true }
#guard !eligible { funding := .geographic .neighbourhood } { nationality := russiaC }
#guard eligible { funding := .geographic .neighbourhood, russiaParticipates := true }
  { nationality := russiaC }
-- A natural person needs no establishment.
#guard eligible geoAfrica { nationality := kenya, legalPerson := false, established := false }
-- Human Rights and Democracy: open to all; a restriction under Art. 28(9) still applies.
#guard eligible { funding := .thematic .humanRights } { nationality := usa }
#guard !eligible { funding := .thematic .humanRights, restricted := true } { nationality := kenya }
-- Global Challenges is not open without limitations.
#guard !eligible { funding := .thematic .globalChallenges } { nationality := usa }
#guard eligible { funding := .thematic .globalChallenges, derogation := true } { nationality := usa }
#guard supplyOriginEligible usa
#guard nonLegalEntityEligible (.thematic .humanRights) true
#guard !nonLegalEntityEligible (.thematic .civilSociety) true

/-! ## Carry-over, decommitment, EFSD (Arts. 30, 31(8)) -/

#guard carryOverUntil 2025 == ⟨2026, 12, 31⟩
#guard decommitmentDate 2022 == ⟨2027, 12, 31⟩
#guard efsdSurplusToEfsdPlus 2026
#guard !efsdSurplusToEfsdPlus 2024
#guard efsdCallCoveredByEfsdPlus 2026 (eur 12000000)
#guard !efsdCallCoveredByEfsdPlus 2026 (eur 10000000)
#guard !efsdCallCoveredByEfsdPlus 2028 (eur 50000000)

/-! ## External Action Guarantee (Art. 31) -/

#guard guaranteeCeiling == 5344900000000
#guard mayGuarantee ⟨2025, 6, 30⟩ (eur 50000000000) (eur 3449000000)
#guard !mayGuarantee ⟨2025, 6, 30⟩ (eur 50000000000) (eur 3449000001)
#guard !mayGuarantee ⟨2028, 1, 15⟩ 0 (eur 1000000)
-- After a delegated act raising the ceiling by 10 %.
#guard mayGuarantee ⟨2025, 6, 30⟩ (eur 55000000000) (eur 1000000000) (eur 58793900000)
#guard delegatedCeilingOk (eur 58793900000)
#guard provisioningRateOk .macroFinancial 900
#guard !provisioningRateOk .sovereignLending 1000
#guard provisioningRateOk .other 5000
#guard !provisioningRateOk .other 5100
#guard provisioning guaranteeCeiling 900 == eur 4810410000
#guard provisioningSource .ipaBeneficiary == .ipaIII
#guard provisioningSource .partnerCountry == .geographicEnvelope

/-! ## EIB and contributions (Arts. 36, 37) -/

#guard implementer .sovereign false == .eibExclusive
#guard implementer .sovereign true == .otherCounterparts
#guard implementer .privateSector false == .openCompetition
#guard classifySubSovereign true true == .nonCommercialSubSovereign
#guard classifySubSovereign true false == .commercialSubSovereign
#guard eibExclusiveCover (eur 1000000000) == eur 600000000
#guard !eibOperationCovered true
#guard formAllowed .eeaParty .guarantee
#guard !formAllowed .thirdCountry .guarantee
#guard formAllowed .otherThirdParty .cash
#guard needsBoardAndApproval .thirdCountry
#guard !needsBoardAndApproval .eeaParty
#guard guaranteeContributionsOk (eur 26000000000)
#guard !guaranteeContributionsOk (eur 27000000000)
#guard !guaranteeContributionsCallable 1
#guard guaranteeContributionsCallable 0

/-! ## Reporting and evaluation (Arts. 41, 42, 44) -/

#guard annualReportDue 2026 == some ⟨2026, 11, 30⟩
#guard annualReportDue 2021 == none
#guard isGuaranteeEvaluationYear 2027
#guard !isGuaranteeEvaluationYear 2026
#guard guaranteeEvaluationDue 1 == ⟨2027, 12, 31⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

end EuLaw.Programmes.NDICI.Tests
