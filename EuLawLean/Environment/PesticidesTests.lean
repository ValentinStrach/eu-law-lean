import EuLawLean.Environment.Pesticides

/-! Tests for Directive 2009/128/EC (sustainable use of pesticides), consolidated
02009L0128-20190726. -/

namespace EuLaw.Environment.Pesticides

open EuLaw.Time
open EuLaw.Chemicals.PlantProtection (Approval Route LowRiskProduct)

-- Arts. 23 and 24: dates.
#guard entryIntoForce == ⟨2009, 11, 25⟩
#guard transpositionDeadline == ⟨2011, 11, 26⟩
#guard commissionReports == [⟨2014, 11, 26⟩, ⟨2018, 11, 26⟩]

-- Arts. 2(1) and 3(10): biocides are outside the scope.
#guard inScope .plantProtectionProduct
#guard !inScope .biocidalProduct
#guard isAerialSpraying .helicopter
#guard !isAerialSpraying .ground

-- Art. 4(2): plan of 26 November 2012, reviews in 2017 and 2022 are on time; next due 2027.
#guard chainOnTime napReviewDue ⟨2012, 11, 26⟩ [⟨2017, 11, 20⟩, ⟨2022, 11, 1⟩]
#guard napReviewDue ⟨2022, 11, 1⟩ == ⟨2027, 11, 1⟩
-- A review six years after the plan is late.
#guard !chainOnTime napReviewDue ⟨2012, 11, 26⟩ [⟨2018, 12, 1⟩]

def napOk : NationalActionPlan :=
  { objectivesTargetsMeasuresTimetables := true, indicatorsForSubstancesOfConcern := true,
    useReductionTargets := true, describesArts5To15 := true, describesIpm := true,
    publicParticipation := true, communicated := ⟨2012, 11, 20⟩ }
def napLate : NationalActionPlan := { napOk with communicated := ⟨2013, 3, 1⟩ }
#guard napCompliant napOk
#guard !napCompliant napLate

-- Arts. 5(2) and 6: certificates and sales.
def cert : Certificate :=
  { holder := .professionalUser, granted := ⟨2014, 3, 1⟩, validUntil := some ⟨2024, 3, 1⟩,
    withdrawn := false }
#guard cert.validOn ⟨2020, 1, 1⟩
#guard !cert.validOn ⟨2025, 1, 1⟩
#guard !({ cert with withdrawn := true } : Certificate).validOn ⟨2020, 1, 1⟩
def saleToFarmer : Sale :=
  { professionalProduct := true, buyerCertificate := some cert, informationGiven := false,
    date := ⟨2020, 5, 4⟩ }
def saleNoCert : Sale := { saleToFarmer with buyerCertificate := none }
def saleExpired : Sale := { saleToFarmer with date := ⟨2025, 5, 4⟩ }
def saleEarly : Sale := { saleNoCert with date := ⟨2015, 11, 25⟩ }
def saleGarden : Sale :=
  { professionalProduct := false, buyerCertificate := none, informationGiven := true,
    date := ⟨2020, 5, 4⟩ }
#guard saleLawful saleToFarmer
#guard !saleLawful saleNoCert
#guard !saleLawful saleExpired
#guard saleLawful saleEarly
#guard saleLawful saleGarden
#guard !saleLawful { saleGarden with informationGiven := false }

-- Art. 6(1): micro-distributor exemption.
def garden : Distributor :=
  { sufficientCertifiedStaff := false, isMicro := true, sellsOnlyNonProfessionalProducts := true,
    sellsHazardousFormulations := false, exemptionUsed := true }
#guard distributorCompliant garden ⟨2020, 1, 1⟩
#guard !distributorCompliant { garden with sellsHazardousFormulations := true } ⟨2020, 1, 1⟩
#guard distributorCompliant { garden with sellsHazardousFormulations := true } ⟨2015, 1, 1⟩

-- Art. 8(1): five-year interval before 2020, three years after.
#guard maxIntervalMonths ⟨2016, 5, 10⟩ == 60
#guard maxIntervalMonths ⟨2020, 1, 1⟩ == 36
#guard nextDue ⟨2016, 5, 10⟩ == ⟨2021, 5, 10⟩
#guard nextDue ⟨2021, 5, 10⟩ == ⟨2024, 5, 10⟩
-- 29 February is clamped to 28 February three years later.
#guard nextDue ⟨2024, 2, 29⟩ == ⟨2027, 2, 28⟩
-- Counterexample: a later inspection can be due earlier.
#guard nextDue ⟨2019, 12, 31⟩ == ⟨2024, 12, 31⟩
#guard nextDue ⟨2020, 1, 1⟩ == ⟨2023, 1, 1⟩

-- Art. 8(2): first inspection deadlines.
def oldSprayer : Equipment := { purchase := ⟨2005, 4, 1⟩, newWhenPurchased := false }
def newSprayer : Equipment := { purchase := ⟨2021, 3, 15⟩, newWhenPurchased := true }
#guard firstInspectionDeadline oldSprayer == ⟨2016, 11, 26⟩
#guard firstInspectionDeadline newSprayer == ⟨2026, 3, 15⟩
-- Inspections 2016, 2021, 2024 are on time; the sprayer is lawful through 2027.
#guard chainOnTime nextDue ⟨2016, 5, 10⟩ [⟨2021, 4, 1⟩, ⟨2024, 3, 1⟩]
#guard lawfulInUse oldSprayer [⟨2016, 5, 10⟩, ⟨2021, 4, 1⟩, ⟨2024, 3, 1⟩] ⟨2026, 6, 1⟩
#guard !lawfulInUse oldSprayer [⟨2016, 5, 10⟩, ⟨2021, 4, 1⟩, ⟨2024, 3, 1⟩] ⟨2027, 3, 2⟩
-- An inspection in May 2022 after one in May 2016 (six years later) is late.
#guard !chainOnTime nextDue ⟨2016, 5, 10⟩ [⟨2022, 5, 10⟩]
-- Never inspected: lawful until 26 November 2016, not after.
#guard lawfulInUse oldSprayer [] ⟨2016, 11, 26⟩
#guard !lawfulInUse oldSprayer [] ⟨2016, 11, 27⟩
#guard lawfulInUse newSprayer [] ⟨2025, 12, 1⟩

-- Art. 8(3): derogations.
#guard mayApplyDifferentIntervals .handheldOrKnapsack true false
#guard !mayApplyDifferentIntervals .handheldOrKnapsack false false
#guard mayApplyDifferentIntervals (.boomSprayer 250) true true
#guard !mayApplyDifferentIntervals (.boomSprayer 301) true true
#guard mayApplyDifferentIntervals (.boomSprayer 300) true true
#guard !mayApplyDifferentIntervals .aircraftMounted true true
#guard mayExempt .handheldOrKnapsack true true
#guard !mayExempt .handheldOrKnapsack true false
#guard !mayExempt .trainMounted true true

-- Art. 8(4) and Annex II: a field sprayer without blower ignores point 11.
def allOkButBlower : AnnexIIPoint → Bool
  | .blower => false
  | _ => true
#guard passesInspection true false allOkButBlower
#guard !passesInspection true true allOkButBlower
#guard annexIIPoints.length == 11

-- Art. 8(6): recognition of a foreign certificate under a three-year own interval.
#guard mustRecognise true ⟨2023, 6, 1⟩ ⟨2026, 5, 1⟩ 36
#guard !mustRecognise true ⟨2023, 6, 1⟩ ⟨2026, 7, 1⟩ 36
#guard !mustRecognise false ⟨2023, 6, 1⟩ ⟨2024, 1, 1⟩ 36

-- Art. 9: aerial spraying.
#guard aerialSprayingAllowed exemplaryRequest ⟨2024, 6, 1⟩
#guard failedConditions exemplaryRequest ⟨2024, 6, 1⟩ == []
def nearHomes : AerialRequest := { exemplaryRequest with nearResidentialAreas := true }
#guard failedConditions nearHomes ⟨2024, 6, 1⟩ == [.residentialDistance]
def noBat : AerialRequest := { exemplaryRequest with driftReducingBAT := false }
-- Drift technology required as from 2013 only.
#guard aerialSprayingAllowed noBat ⟨2012, 6, 1⟩
#guard !aerialSprayingAllowed noBat ⟨2013, 6, 1⟩
-- Transitional evidence instead of a certificate: only before the certification system.
def noCert : AerialRequest := { exemplaryRequest with operatorCertificate := false }
def noSystem : AerialRequest := { noCert with certificationSystemInPlace := false }
def evidence : AerialRequest := { noSystem with otherEvidenceAccepted := true }
#guard aerialSprayingAllowed evidence ⟨2012, 6, 1⟩
#guard !aerialSprayingAllowed evidence ⟨2014, 6, 1⟩
-- Deemed approval needs the Member State to provide for it and an approved plan.
def notDeemed : AerialRequest :=
  { exemplaryRequest with route := .underPlan true true true .noAnswerInTime false }
#guard failedConditions notDeemed ⟨2024, 6, 1⟩ == [.requestApproved]
def noPlan : AerialRequest :=
  { exemplaryRequest with route := .underPlan false true true .noAnswerInTime true }
#guard !aerialSprayingAllowed noPlan ⟨2024, 6, 1⟩
-- Under a plan with an express answer.
def answered (a : Answer) : AerialRequest :=
  { exemplaryRequest with route := .underPlan true true true a false }
#guard aerialSprayingAllowed (answered .approved) ⟨2024, 6, 1⟩
#guard !aerialSprayingAllowed (answered .refused) ⟨2024, 6, 1⟩
#guard !aerialSprayingAllowed (answered .pending) ⟨2024, 6, 1⟩
-- Single request in an emergency, approved by the accelerated procedure.
def emergency : AerialRequest := { exemplaryRequest with route := .single true .approved }
#guard aerialSprayingAllowed emergency ⟨2024, 6, 1⟩
#guard !aerialSprayingAllowed { emergency with route := .single false .approved } ⟨2024, 6, 1⟩
-- Art. 9(2)(a): clear advantages suffice even with a viable alternative.
def withAlternative : AerialRequest := { exemplaryRequest with noViableAlternative := false }
def advantages : AerialRequest := { withAlternative with clearAdvantages := true }
#guard aerialSprayingAllowed advantages ⟨2024, 6, 1⟩
#guard !aerialSprayingAllowed withAlternative ⟨2024, 6, 1⟩
-- Art. 9(2)(e): bystander measures are needed only near public areas.
def noBystander : AerialRequest := { exemplaryRequest with bystanderMeasuresInApproval := false }
def remote : AerialRequest := { noBystander with nearPublicAreas := false }
#guard aerialSprayingAllowed remote ⟨2024, 6, 1⟩
#guard !aerialSprayingAllowed noBystander ⟨2024, 6, 1⟩

-- Art. 11(2)(c) and Art. 12.
#guard !useOrStorageAllowed .safeguardZone
#guard useOrStorageAllowed .outside
#guard art12Compliant .schoolGround .prohibited
#guard !art12Compliant .playground .unrestricted
#guard art12Compliant .other .unrestricted
def lowRiskSpray : LowRiskProduct := { substances := [some (.active .lowRisk)] }
#guard consideredFirst lowRiskSpray false
#guard !consideredFirst { substances := [some (.active .standard)] } false

-- Art. 13.
#guard handlingCompliant (fun _ => true) true
#guard !handlingCompliant (fun o => o != .tankMixtureDisposal) true

-- Art. 14 and Annex III.
#guard ipmCompliant (fun _ => false) ⟨2013, 12, 31⟩
#guard !ipmCompliant (fun p => p != .monitoring) ⟨2014, 1, 1⟩
#guard ipmCompliant (fun _ => true) ⟨2020, 1, 1⟩
#guard treatmentJustified 12 (some 10)
#guard !treatmentJustified 8 (some 10)
#guard preferredMethod true == .nonChemical

-- Art. 15 and Annex IV.
#guard groupOf (some (.active .lowRisk)) == some .g1
#guard groupOf (some (.active .candidateForSubstitution)) == some .g3
#guard groupOf none == some .g4
#guard groupOf (some .basic) == none
def q2022 : Quantities := { g1 := 1000, g2 := 50000, g3 := 4000, g4 := 100 }
#guard hri q2022 == 1000 + 400000 + 64000 + 6400
-- Baseline 2011-2013 average of 600000: a value of 471400 scores 78.
#guard index (hri q2022) 600000 610000 590000 == some 78
#guard index 5 0 0 0 == none
#guard hriPublicationDeadline 2022 == ⟨2024, 8, 31⟩

-- Arts. 19 and 20a.
#guard feeLawful true 5000 6000
#guard !feeLawful true 7000 6000
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDue 0 == ⟨2023, 10, 26⟩
#guard oppositionDeadline 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard objectionPeriodEnd ⟨2025, 3, 10⟩ true == ⟨2025, 7, 10⟩

end EuLaw.Environment.Pesticides
