import EuLawLean.Transport.RoadsideInspections

/-! # Directive 2014/47/EU: roadside decisions and boundary cases -/

namespace EuLaw.Transport.RoadsideInspections.Tests

open EuLaw.Time
open EuLaw.Transport.Roadworthiness (Deficiency)

private def truck : Vehicle := { category := .mno .N3, designSpeed := 90, commercial := true }
private def tractor : Vehicle := {
  category := .t .T2b, designSpeed := 41, commercial := true, mainlyPublicCommercialHaulage := true }
private def onDay : Date := ⟨2026, 12, 12⟩

-- Art. 2 and Art. 26: the public-road commercial tractor is inspected but is outside the
-- quota and mandatory risk group. Keep legacy and current tractor designations separate.
#guard entryIntoForce == ⟨2014, 5, 19⟩
#guard nationalMeasures ⟨2017, 5, 19⟩ ⟨2017, 5, 20⟩ true true true
#guard !nationalMeasures ⟨2017, 5, 20⟩ ⟨2017, 5, 21⟩ true true true
#guard scope truck ⟨2018, 5, 19⟩ == .outsideMinimum
#guard scope truck ⟨2018, 5, 20⟩ == .roadsideAndRiskGroup
#guard !riskSystemApplies truck ⟨2019, 5, 19⟩
#guard riskSystemApplies truck ⟨2019, 5, 20⟩
#guard scope { truck with designSpeed := 25 } onDay == .outsideMinimum
#guard scope { truck with designSpeed := 25.1 } onDay == .roadsideAndRiskGroup
#guard scope { truck with category := .mno .O4 } onDay == .roadsideAndRiskGroup
#guard scope { truck with category := .mno .N1 } onDay == .outsideMinimum
#guard scope { truck with commercial := false } onDay == .outsideMinimum
#guard scope { tractor with previouslyT5 := true } ⟨2022, 9, 26⟩ == .roadsideOnly
#guard scope tractor ⟨2022, 9, 26⟩ == .outsideMinimum
#guard scope tractor ⟨2022, 9, 27⟩ == .roadsideOnly
#guard scope { tractor with designSpeed := 40 } onDay == .outsideMinimum
#guard scope { tractor with mainlyPublicCommercialHaulage := false } onDay == .outsideMinimum
#guard !riskSystemApplies tractor onDay

-- Arts. 5 and 6: a fleet not divisible by twenty needs the next whole inspection.
-- On a Union aggregate the above-5% state can offset the below-5% state.
#guard !unionTargetMet 50 1001 && unionTargetMet 51 1001
#guard !unionTargetMet 1 100 && unionTargetMet (1+9) (100+100)

private def emptyYear : Checks := ⟨0, 0, 0, 0⟩
private def cleanYear : Checks := { inspections := 2 }
private def recent : Checks := { inspections := 2, major := 1, minor := 1 }
private def oldest : Checks := { inspections := 1, dangerous := 1 }
-- Annex I: two clean checks in the middle year count. Annual and overall risk denominators
-- are counts of inspections, including periodic or admitted voluntary tests.
#guard recent.annualScore == some (11/2)
#guard overallScore recent cleanYear oldest == some (73/5)
#guard overallScore oldest cleanYear recent == some (131/5)
#guard overallScore emptyYear cleanYear emptyYear == some 0
#guard overallScore emptyYear emptyYear emptyYear == none
#guard overallScore { emptyYear with minor := 1 } cleanYear oldest == none
#guard riskBand 29.99 == some .low && riskBand 30 == some .medium
#guard riskBand 80 == some .medium && riskBand 80.01 == some .high
#guard riskBand 101 == none
#guard selectionGround false true false && selectionGround false false true

-- Arts. 7 to 11: paper and electronic evidence and qualified inspectors.
private def electronicOnly : InspectionEvidence := ⟨true, false, true⟩
#guard electronicOnly.met true && !electronicOnly.met false
#guard ({ electronicOnly with accessibleElectronicEvidence := false }).met true == false
#guard ({ electronicOnly with available := false }).met false
private def initial : InitialInspection := ⟨true, true, true, true, true⟩
#guard initial.outcome == some true
#guard ({ initial with earlierDeficienciesVerifiedIfAny := false }).outcome == none
#guard ({ initial with detailedCheckOrdered := false }).outcome == some false
#guard !detailedItem ⟨2024, 5, 31⟩ true false (some ⟨2024, 2, 29⟩)
#guard detailedItem ⟨2024, 5, 31⟩ true false (some ⟨2024, 2, 28⟩)
#guard detailedItem ⟨2024, 5, 31⟩ true true (some ⟨2024, 5, 30⟩)
#guard !detailedItem ⟨2024, 5, 31⟩ false true none
#guard detailedItem ⟨2024, 5, 31⟩ true false none
#guard inspectorEligible .mobile true true true true false true true
#guard !inspectorEligible .testingCentre true true true true false true true
#guard !inspectorEligible .mobile true true true false true true true
#guard siteSuitable .mobile true false false
#guard !siteSuitable .mobile false true true
#guard !siteSuitable .designated true false true

-- Arts. 12 to 15 and 18: the combined effect of two findings in the same area is assessed
-- by the inspector. The option to escalate is distinct from the conclusion of higher risk.
private def wear : Deficiency := ⟨.axlesWheels, .minor⟩
private def play : Deficiency := ⟨.axlesWheels, .minor⟩
private def fumes : Deficiency := ⟨.nuisance, .dangerous⟩
private def failedBrakes : Deficiency := ⟨.braking, .dangerous⟩
private def ordinary : UseFacts := ⟨false, false, false, false, false, false, false⟩
private def urgent : UseFacts := { ordinary with promptOrImmediateForDirectRoadRisk := true }
private def workshop : UseFacts := {
  urgent with authorityPermitsWorkshopJourney := true, fixedEnoughForWorkshop := true,
              noImmediateRiskToPeople := true, oneOfClosestCapableWorkshops := true }

#guard classify [wear, play] true false == some .minor
#guard classify [wear, play] true true == some .major
#guard classify [wear, ⟨.steering, .minor⟩] true true == some .minor
#guard classify [fumes, wear] false false == some .dangerous
#guard technicalOutcome [wear, play] true true ordinary .otherMember false ==
  (.repairBeforeUse, ⟨true, false, true, false⟩)
#guard technicalOutcome [wear, play] true false ordinary .otherMember false ==
  (.noArticle14Restriction, ⟨false, false, false, false⟩)
#guard (technicalOutcome [failedBrakes] false false workshop .domestic true).1 == .workshopJourneyOnly
#guard (technicalOutcome [failedBrakes] false false { workshop with noImmediateRiskToPeople := false }
    .domestic true).1 == .restrictedOrProhibited
#guard (technicalOutcome [failedBrakes] false false { workshop with oneOfClosestCapableWorkshops := false }
    .domestic true).1 == .restrictedOrProhibited
#guard (technicalOutcome [fumes] false false
    { ordinary with authorityPermitsConditionalUse := true, conditionsAndTimeMet := true }
    .thirdCountry false) == (.conditionalUse, ⟨false, false, false, true⟩)
#guard furtherUse (some .major) .cargoSecuring false ordinary == .noArticle14Restriction
#guard furtherUse (some .major) .cargoSecuring true ordinary == .repairBeforeUse
#guard recoveryRoute urgent && !recoveryRoute workshop
#guard followUp .otherMember none true == ⟨false, false, false, false⟩
#guard followUp .otherMember (some .minor) true == ⟨true, false, false, false⟩
#guard followUp .domestic (some .major) false == ⟨false, true, false, false⟩
#guard feePermitted true (some .minor) true true
#guard !feePermitted false (some .dangerous) true true && !feePermitted true none true true

-- Art. 16: even a clean detailed inspection requires a report and a copy for the driver.
#guard Reporting.met ⟨true, false, false, false, false⟩
#guard !Reporting.met ⟨true, true, true, false, true⟩
#guard Reporting.met ⟨true, true, true, true, true⟩
#guard !minimumRetentionMet ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩
#guard minimumRetentionMet ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩

end EuLaw.Transport.RoadsideInspections.Tests
