import EuLawLean.Environment.MarineStrategy

/-! Tests for Directive 2008/56/EC (Marine Strategy Framework Directive), consolidated
02008L0056-20170607. -/

namespace EuLaw.Environment.MarineStrategy

open EuLaw.Time
open EuLaw.Time.Reg1182_71

-- Art. 27: published 25 June 2008, in force 15 July 2008; Arts. 7(1), 26(1), 23.
#guard entryIntoForce == ⟨2008, 7, 15⟩
#guard transpositionDeadline == ⟨2010, 7, 15⟩
#guard competentAuthorityList == ⟨2011, 1, 15⟩
#guard subdivisionNotification == transpositionDeadline
#guard reviewOfDirective == ⟨2023, 7, 15⟩
-- Art. 7(2): a change effective on 31 August 2026: six months end on 28 February 2027 (Sunday),
-- so on Monday 1 March 2027.
#guard competentAuthorityChange [] ⟨2026, 8, 31⟩ == ⟨2027, 3, 1⟩

-- Arts. 2, 3(1) and 26(3).
def exclusiveEconomicZone : Waters :=
  { seawardOfBaseline := true, withinJurisdiction := true, adjacentToOverseas := false,
    coastalWFD := false, aspectAddressedElsewhere := false }
def overseasWaters : Waters := { exclusiveEconomicZone with adjacentToOverseas := true }
def coastalAddressed : Waters :=
  { seawardOfBaseline := false, withinJurisdiction := true, adjacentToOverseas := false,
    coastalWFD := true, aspectAddressedElsewhere := true }
def coastalNotAddressed : Waters := { coastalAddressed with aspectAddressedElsewhere := false }
#guard applies exclusiveEconomicZone false
#guard !applies exclusiveEconomicZone true
#guard !overseasWaters.marine
#guard !coastalAddressed.marine
#guard coastalNotAddressed.marine
-- Art. 26(3): a land-locked Member State transposes Arts. 6 and 7 only.
#guard mustTranspose false 7
#guard mustTranspose false 6
#guard !mustTranspose false 5
#guard mustTranspose true 5

-- Art. 4.
#guard Subregion.macaronesia.region == .northEastAtlantic
#guard Subregion.adriatic.region == .mediterranean
#guard Region.baltic.subregions == []
#guard Region.mediterranean.subregions ==
  [.westernMediterranean, .adriatic, .ionianCentral, .aegeanLevantine]
#guard (Subdivision.mk .mediterranean (some .adriatic) true).allowed
-- A Baltic subdivision cannot claim the Greater North Sea subregion.
#guard !(Subdivision.mk .baltic (some .greaterNorthSea) true).allowed
#guard !(Subdivision.mk .blackSea none false).allowed

-- Art. 5(2).
#guard initialDeadline .initialAssessment == ⟨2012, 7, 15⟩
#guard initialDeadline .targets == ⟨2012, 7, 15⟩
#guard initialDeadline .monitoring == ⟨2014, 7, 15⟩
#guard monitoringDeadline none == ⟨2014, 7, 15⟩
#guard monitoringDeadline (some ⟨2013, 1, 1⟩) == ⟨2013, 1, 1⟩
#guard initialDeadline .programme == ⟨2015, 12, 31⟩
-- Arts. 5(2)(b)(ii) and 13(10): a programme established on 31 March 2016 must operate by
-- 31 March 2017 under Art. 13(10), but the 2016 limit comes first.
#guard operationalWithinYear [] ⟨2016, 3, 31⟩ == ⟨2017, 3, 31⟩
#guard firstProgrammeOperational [] ⟨2016, 3, 31⟩ == ⟨2016, 12, 31⟩
#guard firstProgrammeOperational [] ⟨2015, 6, 15⟩ == ⟨2016, 6, 15⟩
-- Art. 5(3).
#guard (UrgentPlan.mk true true false true).conforms
#guard !(UrgentPlan.mk true true true true).conforms

-- Art. 17(2): the cycle.
#guard reviewDeadline .initialAssessment 1 == ⟨2018, 7, 15⟩
#guard reviewDeadline .gesDetermination 2 == ⟨2024, 7, 15⟩
#guard reviewDeadline .targets 3 == ⟨2030, 7, 15⟩
#guard reviewDeadline .monitoring 1 == ⟨2020, 7, 15⟩
#guard reviewDeadline .monitoring 2 == ⟨2026, 7, 15⟩
#guard reviewDeadline .programme 1 == ⟨2021, 12, 31⟩
#guard reviewDeadline .programme 2 == ⟨2027, 12, 31⟩
#guard (reviewDeadline .programme 1).addMonths 72 == reviewDeadline .programme 2
-- C-510/20: 15 July 2018 is a Sunday, yet it is the deadline; Regulation 1182/71 would have
-- moved it to Monday 16 July 2018.
#guard (reviewDeadline .initialAssessment 1).weekday == .sunday
#guard periodEndDate [] ⟨2012, 7, 15⟩ (.years 6) == ⟨2018, 7, 16⟩
-- Bulgaria's first step on 16 July 2018 was late; an update on 15 July 2018 would be in time.
#guard !reviewedInTime .initialAssessment 1 (some ⟨2018, 7, 16⟩)
#guard reviewedInTime .initialAssessment 1 (some ⟨2018, 7, 15⟩)
#guard !reviewedInTime .targets 1 none

-- Arts. 9(2), 10(2), 11(3), 13(9), 17(3): three months.
-- C-510/20: details of the updates due by 15 October 2018 (a Monday).
#guard updateSendingDeadline [] .initialAssessment 1 == ⟨2018, 10, 15⟩
#guard notificationDeadline [] ⟨2012, 7, 15⟩ == ⟨2012, 10, 15⟩
-- Established on 15 October 2020: three months end on Friday 15 January 2021.
#guard notificationDeadline [] ⟨2020, 10, 15⟩ == ⟨2021, 1, 15⟩
-- Established on 30 November 2025: 28 February 2026 is a Saturday, so Monday 2 March 2026.
#guard notificationDeadline [] ⟨2025, 11, 30⟩ == ⟨2026, 3, 2⟩
#guard Notification.programme.recipients == [.commission, .otherMemberStates]
#guard Notification.updates.recipients.length == 3
-- Arts. 12, 16, 15, 18, 19(3), 20(1).
#guard commissionOpinionDeadline [] ⟨2016, 3, 31⟩ == ⟨2016, 9, 30⟩
#guard commissionResponseDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
#guard interimReportDeadline [] ⟨2016, 3, 31⟩ == ⟨2019, 4, 1⟩
#guard eeaDataDeadline [] ⟨2026, 6, 10⟩ == ⟨2026, 12, 10⟩
#guard firstEvaluationReport [] ⟨2016, 10, 31⟩ == ⟨2018, 10, 31⟩
#guard firstEvaluationReport [] ⟨2018, 6, 1⟩ == ⟨2019, 12, 31⟩

-- Annex I.
#guard allDescriptors.length == 11
#guard Descriptor.marineLitter.number == 10
#guard Descriptor.energyAndNoise.number == 11
def gesAll : GesDetermination :=
  { used := allDescriptors, justified := fun _ => false, basedOnInitialAssessment := true,
    annexIIIConsidered := true }
-- A Member State with no commercial fisheries leaves out descriptor 3 and justifies it.
def gesNoFish : GesDetermination :=
  { gesAll with used := allDescriptors.filter (· != .commercialFish),
                justified := fun d => d == .commercialFish }
def gesNoFishUnjustified : GesDetermination := { gesNoFish with justified := fun _ => false }
#guard gesAll.lawful
#guard gesNoFish.excluded == [.commercialFish]
#guard gesNoFish.lawful
#guard !gesNoFishUnjustified.lawful
#guard gesAll.attained (fun _ => true)
#guard !gesAll.attained (fun d => d != .marineLitter)
-- The excluded descriptor does not count for attainment.
#guard gesNoFish.attained (fun d => d != .commercialFish)

-- Arts. 8, 10, 11.
#guard (Assessment.mk true true true true false).complete
#guard !(Assessment.mk true true false true true).complete
#guard (Targets.mk true true false).conform
#guard !(Monitoring.mk true true false).conforms

-- Art. 13 and Annex VI.
def programme2016 : Programme :=
  { measures := [.inputControls, .spatialTemporalControls, .communication],
    basedOnAssessmentAndTargets := true, integratesOtherUnionLaw := true, costEffective := true,
    impactAssessed := true,
    protectedAreas := [.natura .sac, .natura .spa, .agreed],
    implementationIndicated := true, watersBeyondConsidered := true }
#guard programme2016.conforms
#guard !{ programme2016 with protectedAreas := [] }.conforms
#guard !{ programme2016 with impactAssessed := false }.conforms
#guard programme2016.protectedAreas.all ProtectedArea.namedInArt13_4
#guard !(ProtectedArea.natura .proposedSCI).namedInArt13_4

-- Art. 14.
def portExtension : ExceptionCase :=
  { ground := .overridingPublicInterest, shortfall := .notInEveryAspect,
    identifiedInProgramme := true, substantiated := true, regionalConsequencesConsidered := true,
    adHocMeasures := true, preventsDeterioration := true, publicInterestOutweighs := true,
    compromisesRegion := false, compromisesOtherStates := false }
#guard portExtension.valid
#guard !{ portExtension with compromisesOtherStates := true }.valid
#guard !{ portExtension with preventsDeterioration := false }.valid
#guard !{ portExtension with publicInterestOutweighs := false }.valid
#guard !{ portExtension with identifiedInProgramme := false }.valid
-- Ground (e) excuses the time schedule only.
def slowRecovery : ExceptionCase :=
  { portExtension with ground := .naturalConditions, shortfall := .notInTime,
                       preventsDeterioration := false }
#guard slowRecovery.valid
#guard !{ slowRecovery with shortfall := .notInEveryAspect }.valid
#guard !{ portExtension with shortfall := .notInTime }.valid
#guard notResponsibleExample.valid
-- Art. 14(4).
#guard (Dispensation.mk .monitoring true false true true false).valid
#guard !(Dispensation.mk .initialAssessment true true true true false).valid
#guard !(Dispensation.mk .programme false false true true false).valid
#guard !(Dispensation.mk .programme false true true true true).valid

-- Art. 1(1).
#guard gesTargetYear == 2020
#guard programmeOperationalBy.year < gesTargetYear

end EuLaw.Environment.MarineStrategy
