import EuLawLean.Digital.GigabitInfrastructure

/-!
# Tests for Regulation (EU) 2024/1309 (Gigabit Infrastructure Act)

Dates of the Regulation are checked against Arts. 16, 18 and 19 and the Official Journal.
Requests, permits, buildings and disputes are illustrative. Holiday lists are empty (weekends
only) unless stated. 2 March 2026 is a Monday; 31 May 2026 is a Sunday.
-/

namespace EuLaw.Digital.GigabitInfrastructureTests

open EuLaw.Time EuLaw.Digital.GigabitInfrastructure

/-! ## Timeline (Arts. 18, 19) -/

#guard entryIntoForce = ⟨2024, 5, 11⟩
#guard appliesFrom 5 6 = ⟨2024, 5, 11⟩
#guard appliesFrom 11 6 = ⟨2024, 5, 11⟩
#guard !applies 17 0 ⟨2024, 5, 14⟩
#guard applies 17 0 ⟨2024, 5, 15⟩
#guard !applies 3 7 ⟨2025, 11, 11⟩
#guard applies 3 7 ⟨2025, 11, 12⟩
#guard !applies 10 1 ⟨2026, 2, 11⟩
#guard applies 10 3 ⟨2026, 2, 12⟩
#guard !applies 4 3 ⟨2026, 5, 11⟩
#guard applies 12 3 ⟨2026, 5, 12⟩
-- Art. 12(4) is not deferred by Art. 19(3)(d); neither is Art. 6(2).
#guard applies 12 4 ⟨2025, 11, 12⟩
#guard applies 6 2 ⟨2025, 11, 12⟩
#guard reportDue = ⟨2028, 5, 12⟩
-- Art. 18: the Directive and the Regulation hand over without gap or overlap.
#guard directiveInForce .other ⟨2025, 11, 11⟩
#guard !directiveInForce .other ⟨2025, 11, 12⟩
#guard directiveInForce .inBuilding ⟨2026, 2, 11⟩
#guard !directiveInForce .inBuilding ⟨2026, 2, 12⟩
#guard directiveInForce .transparency ⟨2026, 5, 11⟩
#guard !directiveInForce .permitInformation ⟨2026, 5, 12⟩
#guard directiveInForce .plannedWorks ⟨2026, 5, 11⟩ != applies 6 1 ⟨2026, 5, 11⟩
-- Overlap in the text: Directive Art. 8(3), (4) (label, exemptions) survive until
-- 12 February 2026 while Art. 10(6) to (8) apply from 12 November 2025.
#guard directiveInForce .inBuilding ⟨2026, 1, 15⟩ && applies 10 6 ⟨2026, 1, 15⟩

/-! ## Definitions (Art. 2) -/

def board5of10 : Body := ⟨true, true, false, false, 10, 5⟩
def board6of10 : Body := { board5of10 with publicAppointees := 6 }
def publicFunded : Body := { board5of10 with mostlyPublicFinanced := true }
def commercial : Body := { board6of10 with generalInterest := false }
#guard !board5of10.governedByPublicLaw
#guard board6of10.governedByPublicLaw
#guard publicFunded.governedByPublicLaw
#guard !commercial.governedByPublicLaw

#guard (Activity.utility .electricity).isNetworkOperator
#guard Activity.transport.isNetworkOperator
#guard !Activity.other.isNetworkOperator

def duct : Asset := ⟨.passiveElement, true, false, false⟩
def darkFibre : Asset := ⟨.cable, true, true, false⟩
def townHallRoof : Asset := ⟨.building, false, true, false⟩
def privateRoof : Asset := ⟨.building, false, false, false⟩
def drinkingWaterDuct : Asset := { duct with drinkingWater := true }
#guard duct.isPhysicalInfrastructure
#guard !darkFibre.isPhysicalInfrastructure
#guard townHallRoof.isPhysicalInfrastructure
#guard !privateRoof.isPhysicalInfrastructure
#guard !drinkingWaterDuct.isPhysicalInfrastructure
#guard maxHarmonisedList.length = 9

/-! ## Access (Art. 3) -/

#guard requiredTerms .publicSectorBody = [.fair, .reasonable, .nonDiscriminatory]
#guard requiredTerms .networkOperator = [.fair, .reasonable]
#guard (pricingFactors true).length = 6
#guard (pricingFactors false).length = 4

def goodRequest : AccessRequest := ⟨true, true, true, true, true, true⟩
#guard goodRequest.valid
#guard !({ goodRequest with specifiesTimeFrame := false } : AccessRequest).valid

def utilityPoles : Infrastructure := ⟨.networkOperator, false, false, false⟩
def regulatedDucts : Infrastructure := { utilityPoles with regulatedAccess := true }
def churchTower : Infrastructure := ⟨.publicSectorBody, false, true, false⟩
def substation : Infrastructure := { utilityPoles with nationalCritical := true }
#guard accessDutyApplies utilityPoles
#guard !accessDutyApplies regulatedDucts
#guard !accessDutyApplies churchTower

def farmBuilding : PrivateBuildingCase := ⟨true, true, false, false, false, false⟩
#guard privateBuildingDuty farmBuilding
#guard !privateBuildingDuty { farmBuilding with sameTypeVHCN := true }
#guard !privateBuildingDuty { farmBuilding with optionExercised := false }

-- Art. 3(7): request complete on Monday 2 March 2026; reasons due by Thursday 2 April 2026.
#guard Date.ofDays (refusalDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 4, 2⟩
def noActive : ActiveAccessOption := ⟨false, false, false, false⟩
def legacyActive : ActiveAccessOption := ⟨true, true, true, true⟩
def spaceRefusal : Refusal := ⟨[.lackOfSpace], true, true, ⟨2026, 4, 2⟩⟩
#guard refusalLawful [] noActive utilityPoles ⟨2026, 3, 2⟩ spaceRefusal
#guard !refusalLawful [] noActive utilityPoles ⟨2026, 3, 2⟩ { spaceRefusal with communicatedOn := ⟨2026, 4, 3⟩ }
#guard !refusalLawful [] noActive utilityPoles ⟨2026, 3, 2⟩ { spaceRefusal with detailedReasons := false }
-- Art. 3(7): no detailed reasons needed for national critical infrastructure.
#guard refusalLawful [] noActive substation ⟨2026, 3, 2⟩ { spaceRefusal with detailedReasons := false }
-- Art. 3(6): the active-access ground only in Member States applying it on 11 May 2024.
def activeRefusal : Refusal := { spaceRefusal with grounds := [.activeWholesale] }
#guard !refusalLawful [] noActive utilityPoles ⟨2026, 3, 2⟩ activeRefusal
#guard refusalLawful [] legacyActive utilityPoles ⟨2026, 3, 2⟩ activeRefusal
#guard RefusalGround.interference.maxHarmonised
#guard !RefusalGround.passiveWholesale.maxHarmonised

/-! ## Transparency (Arts. 4, 6) -/

-- Request on Monday 2 March 2026: 10 working days end Monday 16 March; extended, 23 March.
#guard Date.ofDays (infoDeadline [] ⟨2026, 3, 2⟩ false) = ⟨2026, 3, 16⟩
#guard Date.ofDays (infoDeadline [] ⟨2026, 3, 2⟩ true) = ⟨2026, 3, 23⟩
-- A public holiday on Monday 9 March 2026 moves the deadline by one working day.
#guard Date.ofDays (infoDeadline [⟨2026, 3, 9⟩] ⟨2026, 3, 2⟩ false) = ⟨2026, 3, 17⟩
#guard Date.ofDays (surveyDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 4, 2⟩
#guard minInfo.length = 3
#guard plannedWorksInfo.length = 5
#guard infoLimitAvailable false .publicBuildingSecurity
#guard !infoLimitAvailable true .publicBuildingSecurity
#guard smallMunicipalityExemption 3499 12
#guard !smallMunicipalityExemption 3500 12
#guard !smallMunicipalityExemption 3000 13
#guard transparencyApplies ⟨false, false, false, false⟩
#guard !transparencyApplies ⟨false, false, false, true⟩
-- Art. 6(1): works starting within six months must be published; two months before a permit.
#guard publicationDue ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩
#guard !publicationDue ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩
#guard publishedInTime ⟨2026, 1, 1⟩ (some ⟨2026, 3, 1⟩)
#guard !publishedInTime ⟨2026, 1, 1⟩ (some ⟨2026, 2, 28⟩)
#guard publishedInTime ⟨2026, 1, 1⟩ none

/-! ## Coordination (Art. 5) -/

def roadWorks : CoordinationRequest :=
  { publiclyFinanced := true, writtenReasonable := true, unrecoverableCosts := false,
    initiatorInControl := true, asSoonAsPossible := true, submittedOn := ⟨2026, 3, 2⟩,
    finalProject := some ⟨2026, 4, 2⟩, betweenEcnProviders := false, areaProcedures := [],
    intentionExpressed := false, publicWholesaleRural := false, exemptedWorks := false }
#guard mustCoordinate roadWorks
#guard !mustCoordinate { roadWorks with finalProject := some ⟨2026, 4, 1⟩ }
#guard !mustCoordinate { roadWorks with publiclyFinanced := false }
#guard !mustCoordinate { roadWorks with unrecoverableCosts := true }
def fibreOverbuild : CoordinationRequest :=
  { roadWorks with betweenEcnProviders := true, areaProcedures := [.invitation] }
#guard !mustCoordinate fibreOverbuild
#guard capacityDuty fibreOverbuild true
#guard mustCoordinate { fibreOverbuild with intentionExpressed := true }

/-! ## Permits (Arts. 7 to 9) -/

-- Complete application on Monday 2 March 2026.
#guard Date.ofDays (earlyRejectionDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 3, 23⟩
#guard Date.ofDays (completenessDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 3, 30⟩
#guard earlyRejectionAllowed [] ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false
#guard !earlyRejectionAllowed [] ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ true
#guard !earlyRejectionAllowed [] ⟨2026, 3, 2⟩ ⟨2026, 3, 24⟩ false
#guard Date.ofDays (permitDeadline [] ⟨2026, 3, 2⟩ 0) = ⟨2026, 7, 2⟩
#guard Date.ofDays (permitDeadline [] ⟨2026, 3, 2⟩ 2) = ⟨2026, 9, 2⟩
#guard Date.ofDays (permitDeadline [] ⟨2026, 3, 2⟩ 4) = ⟨2026, 11, 2⟩
-- Four months from Saturday 31 January 2026 end on Sunday 31 May: moved to Monday 1 June.
#guard Date.ofDays (permitDeadline [] ⟨2026, 1, 31⟩ 0) = ⟨2026, 6, 1⟩
-- Art. 7(6): national three months are shorter and prevail; expropriation has no deadline.
#guard (rightOfWayDeadline [] ⟨2026, 3, 2⟩ (some (.months 3)) false).map Date.ofDays = some ⟨2026, 6, 2⟩
#guard (rightOfWayDeadline [] ⟨2026, 3, 2⟩ (some (.months 6)) false).map Date.ofDays = some ⟨2026, 7, 2⟩
#guard (rightOfWayDeadline [] ⟨2026, 3, 2⟩ none false).map Date.ofDays = some ⟨2026, 7, 2⟩
#guard rightOfWayDeadline [] ⟨2026, 3, 2⟩ none true = none
def ext4 : Extension := ⟨4, true, true, false, false⟩
#guard ext4.lawful
#guard !({ ext4 with months := 5 } : Extension).lawful
#guard ({ ext4 with months := 5, otherDeadlines := true } : Extension).lawful
#guard !({ ext4 with forUnrequestedInfo := true } : Extension).lawful
#guard !({ ext4 with groundsPublished := false } : Extension).lawful
#guard feeLawful false 100_00 120_00
#guard !feeLawful false 150_00 120_00
#guard feeLawful true 150_00 120_00

-- Art. 8(1): tacit approval after Thursday 2 July 2026, not for rights of way.
def silentPermit : PermitCase := ⟨false, false, none⟩
#guard outcome [] ⟨2026, 3, 2⟩ 0 silentPermit ⟨2026, 7, 2⟩ = .pending
#guard outcome [] ⟨2026, 3, 2⟩ 0 silentPermit ⟨2026, 7, 3⟩ = .deemedGranted
#guard outcome [] ⟨2026, 3, 2⟩ 0 { silentPermit with rightOfWay := true } ⟨2026, 7, 3⟩ = .pending
#guard outcome [] ⟨2026, 3, 2⟩ 0 { silentPermit with derogation := true } ⟨2026, 7, 3⟩ = .pending
#guard outcome [] ⟨2026, 3, 2⟩ 2 silentPermit ⟨2026, 7, 3⟩ = .pending
def refusedInTime : PermitCase := ⟨false, false, some (⟨2026, 6, 30⟩, false)⟩
#guard outcome [] ⟨2026, 3, 2⟩ 0 refusedInTime ⟨2026, 7, 10⟩ = .refused
-- A refusal after the deadline does not undo the tacit grant.
def refusedLate : PermitCase := ⟨false, false, some (⟨2026, 7, 6⟩, false)⟩
#guard outcome [] ⟨2026, 3, 2⟩ 0 refusedLate ⟨2026, 7, 10⟩ = .deemedGranted
#guard outcome [] ⟨2026, 3, 2⟩ 0 { refusedLate with rightOfWay := true } ⟨2026, 7, 10⟩ = .refused
#guard derogationLawful false true
#guard !derogationLawful false false
#guard Date.ofDays (meetingDeadline [] ⟨2026, 7, 6⟩) = ⟨2026, 9, 7⟩

def smallTrench : Works := ⟨.smallScale, false, false, false, false⟩
#guard !permitNeeded smallTrench
#guard permitNeeded { smallTrench with kind := .other }
#guard !permitNeeded { smallTrench with authorityRequires := true }
#guard permitNeeded { smallTrench with authorityRequires := true, protectedSite := true }
#guard permitNeeded { smallTrench with otherUnionAct := true }

/-! ## In-building (Arts. 10, 11) -/

def flats : Building := ⟨true, some ⟨2026, 2, 13⟩, true, none, false, true, false⟩
#guard fibreDuty flats
#guard accessPointDuty flats
#guard !fibreDuty { flats with permitApplication := some ⟨2026, 2, 12⟩ }
#guard !accessPointDuty { flats with multiDwelling := false }
#guard fibreDuty { flats with multiDwelling := false }
#guard !fibreDuty { flats with exemptCategory := true }
def epbdHouse : Building := ⟨false, none, false, some ⟨2026, 2, 12⟩, false, true, false⟩
#guard renovationDuty epbdHouse
#guard !renovationDuty { epbdHouse with epbdRenovation := some ⟨2026, 2, 11⟩ }
#guard !renovationDuty { epbdHouse with disproportionateCost := true }
#guard !renovationDuty { epbdHouse with technicallyFeasible := false }
#guard !accessPointDuty epbdHouse
-- Art. 10(3), second sentence: multi-dwelling renovation needs an access point even where the
-- fibre wiring would be disproportionate.
def epbdFlats : Building := { epbdHouse with multiDwelling := true, disproportionateCost := true }
#guard accessPointDuty epbdFlats
#guard !renovationDuty epbdFlats
#guard !fibreDuty epbdFlats
#guard standardElements.length = 7
#guard labelEligible true true true
#guard !labelEligible false true true

def oldBlock : InBuildingCase := ⟨true, false, true, true⟩
#guard inBuildingAccessRight oldBlock
#guard terminationRight oldBlock
#guard !terminationRight { oldBlock with fibreReadyAvailable := true }
#guard !terminationRight { oldBlock with ownerOrSubscriberAgrees := false }

/-! ## Single information points, bodies, penalties (Arts. 12, 14, 15) -/

#guard sipCompliant ⟨2026, 5, 11⟩ false false
#guard !sipCompliant ⟨2026, 5, 12⟩ true false
#guard sipCompliant ⟨2026, 5, 12⟩ true true
#guard !bodyIndependent true false true
#guard penaltiesAdequate true true true true

/-! ## Dispute settlement (Art. 13) -/

#guard Date.ofDays (disputeDeadline [] ⟨2026, 3, 2⟩ .access) = ⟨2026, 7, 2⟩
#guard Date.ofDays (disputeDeadline [] ⟨2026, 3, 2⟩ .information) = ⟨2026, 4, 2⟩
#guard Date.ofDays (disputeDeadline [] ⟨2026, 3, 2⟩ .coordination) = ⟨2026, 4, 2⟩
#guard decisionTimely [] ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ .access false
#guard !decisionTimely [] ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ .inBuilding false
#guard decisionTimely [] ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ .inBuilding true
#guard !referralOpen [] .access ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ false false
#guard referralOpen [] .access ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ false false
#guard referralOpen [] .access ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ true false
#guard !referralOpen [] .inBuilding ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ false true
#guard !mayFixTerms .information
#guard mayFixTerms .coordination

/-! ## Regulation 2015/2120 as amended by Art. 17 -/

#guard EuLaw.Digital.OpenInternet.art5aInForce ⟨2032, 6, 30⟩
#guard !EuLaw.Digital.OpenInternet.art5aInForce ⟨2032, 7, 1⟩
#guard EuLaw.Digital.OpenInternet.equalPricingFrom = ⟨2029, 1, 1⟩

end EuLaw.Digital.GigabitInfrastructureTests
