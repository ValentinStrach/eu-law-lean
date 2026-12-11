import EuLawLean.Transport.IntelligentTransport

/-!
# Directive 2010/40/EU: concrete cases

Roads, traffic counts and dates are invented illustrations.
-/

namespace EuLaw.Transport.IntelligentTransportTests

open EuLaw.Time EuLaw.Transport.IntelligentTransport

/-! ## Locations (Annex III) -/

/-- Annex III: a motorway section of the core trans-European network. -/
def coreRoad : Location := { tenT := .core }
/-- Annex III: a road of the comprehensive trans-European network. -/
def compRoad : Location := { tenT := .comprehensive }
/-- Annex III: a motorway outside the trans-European network. -/
def motorway : Location := { otherMotorway := true }
/-- Annex III: a primary road section with exactly 8 500 vehicles a day. -/
def primary8500 : Location := { primaryRoad := true, aadt := 8500 }
/-- Annex III: a primary road section with 8 501 vehicles a day. -/
def primary8501 : Location := { primaryRoad := true, aadt := 8501 }
/-- Annex III: a street of an urban-node city with exactly 7 000 vehicles a day. -/
def cityStreet7000 : Location := { urbanNodeCity := true, aadt := 7000 }
/-- Annex III: a street of an urban-node city with 7 001 vehicles a day. -/
def cityStreet7001 : Location := { urbanNodeCity := true, aadt := 7001 }
/-- Annex III: a local road outside every coverage of point 1. -/
def villageRoad : Location := {}
/-- Art. 6a(1), fifth subparagraph: a core-network bypass completed on 1 June 2030. -/
def newBypass : Location := { tenT := .core, completion := some ⟨2030, 6, 1⟩ }
/-- Annex III, point 4: a railway station in an urban node. -/
def cityStation : Location := { urbanNode := true }
/-- Annex III, point 4: a rural bus stop. -/
def ruralStop : Location := {}

/-! ## Art. 6a(1): speed limits (Annex III, point 1.1) -/

/-- Art. 6a(1), second subparagraph: a new speed limit on the core network in March 2026. -/
def speedCoreNew : Info := ⟨.speedLimits, coreRoad, ⟨2026, 3, 1⟩⟩
#guard dueDate false speedCoreNew = some ⟨2026, 3, 1⟩
#guard required false speedCoreNew ⟨2026, 3, 1⟩
#guard !required false speedCoreNew ⟨2026, 2, 28⟩
#guard napAccessRequired false speedCoreNew ⟨2026, 3, 1⟩

/-- Art. 6a(1), third subparagraph: a speed limit set in 2024 on the core network. -/
def speedCoreOld : Info := ⟨.speedLimits, coreRoad, ⟨2024, 5, 1⟩⟩
#guard dueDate false speedCoreOld = some ⟨2027, 12, 31⟩
#guard !required false speedCoreOld ⟨2027, 12, 30⟩
#guard required false speedCoreOld ⟨2027, 12, 31⟩

/-- Annex III: on the comprehensive network the 2026 speed limit is legacy data, due end 2028. -/
def speedCompEarly : Info := ⟨.speedLimits, compRoad, ⟨2026, 3, 1⟩⟩
#guard dueDate false speedCompEarly = some ⟨2028, 12, 31⟩

/-- Annex III: a speed limit set on the comprehensive network in 2027 is due at once. -/
def speedCompLate : Info := ⟨.speedLimits, compRoad, ⟨2027, 2, 1⟩⟩
#guard dueDate false speedCompLate = some ⟨2027, 2, 1⟩

/-- Annex III: other motorways are covered whatever their traffic (Assumption 1). -/
def speedMotorway : Info := ⟨.speedLimits, motorway, ⟨2027, 2, 1⟩⟩
#guard dueDate false speedMotorway = some ⟨2027, 2, 1⟩

/-- Annex III: "more than 8 500 vehicles" is strict. -/
def speedPrimary8500 : Info := ⟨.speedLimits, primary8500, ⟨2027, 2, 1⟩⟩
/-- Annex III: a primary road section above the threshold. -/
def speedPrimary8501 : Info := ⟨.speedLimits, primary8501, ⟨2027, 2, 1⟩⟩
#guard dueDate false speedPrimary8500 = none
#guard dueDate false speedPrimary8501 = some ⟨2027, 2, 1⟩

/-- Annex III: the 7 000 option, strict threshold. -/
def speedCity7000 : Info := ⟨.speedLimits, cityStreet7000, ⟨2027, 2, 1⟩⟩
/-- Annex III: a city street above the 7 000 threshold. -/
def speedCity7001 : Info := ⟨.speedLimits, cityStreet7001, ⟨2027, 2, 1⟩⟩
#guard dueDate false speedCity7000 = some ⟨2027, 2, 1⟩
#guard dueDate true speedCity7000 = none
#guard dueDate true speedCity7001 = some ⟨2027, 2, 1⟩
#guard limitNotificationDeadline .speedLimits = some ⟨2026, 12, 31⟩
#guard limitNotificationDeadline .circulationPlans = some ⟨2028, 12, 31⟩
#guard limitNotificationDeadline .oneWayStreets = none

/-- Annex III: a village road is outside point 1.1. -/
def speedVillage : Info := ⟨.speedLimits, villageRoad, ⟨2027, 2, 1⟩⟩
#guard dueDate false speedVillage = none

/-! ## Art. 6a(1), fifth subparagraph: infrastructure completed later -/

/-- Art. 6a(1): a speed limit planned in 2026 for a bypass opened in June 2030. -/
def bypassPlanned : Info := ⟨.speedLimits, newBypass, ⟨2026, 3, 1⟩⟩
#guard dueDate false bypassPlanned = some ⟨2030, 6, 1⟩
/-- Art. 6a(1): a speed limit changed after opening is due at once. -/
def bypassChanged : Info := ⟨.speedLimits, newBypass, ⟨2030, 7, 1⟩⟩
#guard dueDate false bypassChanged = some ⟨2030, 7, 1⟩

/-! ## Point 1.1: other traffic regulations -/

/-- Annex III: one-way streets are covered in urban-node cities only. -/
def oneWayCore : Info := ⟨.oneWayStreets, coreRoad, ⟨2026, 1, 5⟩⟩
/-- Annex III: a one-way street in an urban-node city. -/
def oneWayCity : Info := ⟨.oneWayStreets, cityStreet7000, ⟨2026, 1, 5⟩⟩
#guard dueDate false oneWayCore = none
#guard dueDate false oneWayCity = some ⟨2026, 1, 5⟩

/-- Annex III: freight delivery rules made in 2025 await a delegated act for their legacy date. -/
def freightOld : Info := ⟨.freightDelivery, cityStreet7001, ⟨2025, 6, 1⟩⟩
#guard dueDate false freightOld = none
/-- Annex III: freight delivery rules made in 2027 are due at once. -/
def freightNew : Info := ⟨.freightDelivery, cityStreet7001, ⟨2027, 1, 4⟩⟩
#guard dueDate false freightNew = some ⟨2027, 1, 4⟩

/-- Annex III: traffic circulation plans only from 31 December 2028. -/
def planEarly : Info := ⟨.circulationPlans, compRoad, ⟨2028, 6, 1⟩⟩
#guard dueDate false planEarly = none

/-! ## Point 1.2: state of the network (note 1) -/

/-- Annex III, note 1: a road closure on the core network in mid-2025 is never due. -/
def closureOld : Info := ⟨.roadClosures, coreRoad, ⟨2025, 6, 1⟩⟩
/-- Annex III: a road closure on the core network in January 2026 is due at once. -/
def closureNew : Info := ⟨.roadClosures, coreRoad, ⟨2026, 1, 10⟩⟩
/-- Annex III: the same closure on the comprehensive network is not yet covered. -/
def closureComp : Info := ⟨.roadClosures, compRoad, ⟨2026, 1, 10⟩⟩
#guard dueDate false closureOld = none
#guard !required false closureOld ⟨2040, 1, 1⟩
#guard dueDate false closureNew = some ⟨2026, 1, 10⟩
#guard dueDate false closureComp = none

/-! ## Point 2: truck parking -/

/-- Annex III, point 2: static data of a core-network parking area recorded in 2024. -/
def parkingOld : Info := ⟨.parkingStatic, coreRoad, ⟨2024, 1, 1⟩⟩
#guard dueDate false parkingOld = some ⟨2026, 12, 31⟩
/-- Annex III, point 2: dynamic availability on 1 January 2028. -/
def parkingLive : Info := ⟨.parkingAvailability, compRoad, ⟨2028, 1, 1⟩⟩
#guard dueDate false parkingLive = some ⟨2028, 1, 1⟩

/-! ## Point 3: safety-related events -/

/-- Annex III, point 3: a wrong-way driver on a motorway outside the TEN-T. -/
def wrongWay : Info := ⟨.wrongWayDriver, motorway, ⟨2026, 1, 1⟩⟩
#guard dueDate false wrongWay = some ⟨2026, 1, 1⟩
/-- Annex III, point 3: reduced visibility in June 2026 is not yet covered. -/
def fog : Info := ⟨.reducedVisibility, motorway, ⟨2026, 6, 1⟩⟩
#guard dueDate false fog = none
/-- Annex III, point 3: no coverage of a village road. -/
def wrongWayVillage : Info := ⟨.wrongWayDriver, villageRoad, ⟨2026, 1, 1⟩⟩
#guard dueDate false wrongWayVillage = none

/-! ## Point 4: access nodes -/

/-- Annex III, point 4: a station in an urban node, 2027. -/
def stationNew : Info := ⟨.accessNodes, cityStation, ⟨2027, 1, 1⟩⟩
/-- Annex III, point 4: a rural stop, mid-2027. -/
def ruralStopEarly : Info := ⟨.accessNodes, ruralStop, ⟨2027, 6, 1⟩⟩
/-- Annex III, point 4: a rural stop, 2029. -/
def ruralStopLate : Info := ⟨.accessNodes, ruralStop, ⟨2029, 1, 1⟩⟩
#guard dueDate false stationNew = some ⟨2027, 1, 1⟩
#guard dueDate false ruralStopEarly = none
#guard dueDate false ruralStopLate = some ⟨2029, 1, 1⟩

/-! ## Art. 4 and compliance -/

/-- Art. 4(21) and (23): data published as a PDF scan: not machine-readable. -/
def pdfOnly : DataState := { machineReadable := false, obtainableViaNAP := true }
/-- Art. 4(21) and (23): DATEX II feed on the NAP. -/
def napFeed : DataState := { machineReadable := true, obtainableViaNAP := true }
#guard !compliant false speedCoreNew pdfOnly ⟨2026, 3, 1⟩
#guard compliant false speedCoreNew napFeed ⟨2026, 3, 1⟩
#guard compliant false closureOld pdfOnly ⟨2030, 1, 1⟩

/-- Art. 4(26): a regional trunk road designated as primary road. -/
def trunkRoad : RoadFacts :=
  { outsideUrbanAreas := true, designated := true, connectsMajorCitiesOrRegions := true,
    comprehensiveTenT := false, motorway := false }
#guard trunkRoad.isPrimaryRoad
#guard !({ trunkRoad with motorway := true } : RoadFacts).isPrimaryRoad

/-! ## Art. 6a(2) and Annex IV -/

#guard srtiRequired coreRoad ⟨2026, 12, 31⟩
#guard !srtiRequired coreRoad ⟨2026, 12, 30⟩
#guard srtiRequired compRoad ⟨2027, 1, 1⟩
#guard !srtiRequired motorway ⟨2030, 1, 1⟩

/-! ## Art. 7(4): dates in delegated acts -/

/-- Art. 7(4): a delegated act entering into force on 1 June 2025. -/
def actInForce : Date := ⟨2025, 6, 1⟩
#guard validNewDataDate actInForce ⟨2027, 6, 1⟩
#guard !validNewDataDate actInForce ⟨2027, 5, 31⟩
#guard validLegacyDate actInForce none false ⟨2029, 6, 1⟩
#guard !validLegacyDate actInForce none false ⟨2029, 5, 31⟩
#guard !validLegacyDate actInForce (some (dec31 2028)) true ⟨2031, 12, 31⟩
#guard validLegacyDate actInForce (some (dec31 2028)) true ⟨2032, 12, 31⟩
#guard validLegacyDate actInForce (some (dec31 2028)) false ⟨2030, 12, 31⟩
#guard validLegacyColumn actInForce (some (dec31 2026)) false true .notApplicable
#guard !validLegacyColumn actInForce (some (dec31 2026)) false false .notApplicable
-- Annex III, point 2: the Annex itself has a one-year gap that a delegated act could not set.
#guard !validLegacyDate actInForce (some (dec31 2025)) false (dec31 2026)
#guard singleArea [.roadSafety, .roadSafety]
#guard !singleArea [.roadSafety, .informationMobility]
#guard DataType.area .parkingStatic = .roadSafety
#guard DataType.area .accessNodes = .informationMobility

/-! ## Art. 7a: interim measures -/

/-- Art. 7a: a six-month suspension adopted on 1 March 2027 after a C-ITS trust failure. -/
def suspension : InterimMeasure := { adopted := ⟨2027, 3, 1⟩, validityMonths := 6 }
/-- Art. 7a(4): a measure stating twelve months. -/
def overlong : InterimMeasure := { adopted := ⟨2027, 3, 1⟩, validityMonths := 12 }
/-- Art. 7a(2): a qualifying emergency. -/
def trustFailure : Emergency :=
  { unforeseen := true, servicesCompromised := true, seriousImpact := true,
    ordinaryMeansInsufficient := true }
#guard trustFailure.allowsMeasures
#guard !({ trustFailure with ordinaryMeansInsufficient := false } : Emergency).allowsMeasures
#guard suspension.lawfulValidity
#guard !overlong.lawfulValidity
#guard overlong.expiry = ⟨2027, 11, 1⟩
#guard required false speedCoreNew ⟨2027, 4, 1⟩
#guard !requiredSubjectTo false [suspension] speedCoreNew ⟨2027, 4, 1⟩
#guard requiredSubjectTo false [suspension] speedCoreNew ⟨2027, 9, 1⟩
#guard mustRepealBy (some ⟨2027, 5, 1⟩) (some ⟨2027, 4, 1⟩) = some ⟨2027, 4, 1⟩
#guard mustRepealBy none (some ⟨2027, 4, 1⟩) = some ⟨2027, 4, 1⟩

/-! ## Art. 10 -/

#guard treatment true true true true = .anonymised
#guard treatment false true true true = .pseudonymised
#guard treatment true false false true = .identifiable
#guard processingPermitted true true
#guard !processingPermitted true false
#guard processingPermitted false false

/-! ## Arts. 4a, 6, 12, 17, 18a, 19 -/

#guard inForce = ⟨2010, 8, 26⟩
#guard deploymentProposalDeadline ⟨2013, 5, 15⟩ = ⟨2014, 5, 15⟩
#guard workingProgrammeDeadline = ⟨2024, 12, 21⟩
#guard periodBoundary 1 = ⟨2033, 12, 20⟩
#guard delegationReportDeadline 1 = ⟨2033, 3, 20⟩
#guard revocationEffect ⟨2026, 5, 10⟩ none = ⟨2026, 5, 11⟩
#guard revocationEffect ⟨2026, 5, 10⟩ (some ⟨2026, 7, 1⟩) = ⟨2026, 7, 1⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ false = ⟨2026, 3, 15⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ true = ⟨2026, 5, 15⟩
#guard !mayEnterIntoForce ⟨2026, 1, 15⟩ false false none ⟨2026, 3, 14⟩
#guard mayEnterIntoForce ⟨2026, 1, 15⟩ false false none ⟨2026, 3, 15⟩
#guard mayEnterIntoForce ⟨2026, 1, 15⟩ false false (some ⟨2026, 2, 1⟩) ⟨2026, 2, 1⟩
#guard !mayEnterIntoForce ⟨2026, 1, 15⟩ true true none ⟨2026, 12, 1⟩
#guard memberStateReportDeadline 0 = ⟨2025, 3, 21⟩
#guard memberStateReportDeadline 1 = ⟨2028, 3, 21⟩
#guard commissionReportDeadline 0 = ⟨2026, 3, 21⟩
#guard reviewDeadline = ⟨2028, 12, 31⟩

/-! ## Properties: witness and counterexamples -/

/-- Art. 6a(1): non-vacuity, a new speed limit on the core network is due. -/
theorem witness_required : required false speedCoreNew ⟨2026, 3, 1⟩ = true := by decide

/-- Art. 6a(1) and Annex III, note 1: being required is not monotone in the creation date; a
    closure recorded in January 2026 is due, one recorded in June 2025 never is. -/
theorem not_mono_in_creation :
    required false closureNew ⟨2030, 1, 1⟩ = true ∧ required false closureOld ⟨2030, 1, 1⟩ = false :=
  by decide

/-- Art. 7a: under a suspension, "once required, always required" fails. -/
theorem suspension_breaks_mono :
    requiredSubjectTo false [suspension] speedCoreNew ⟨2027, 2, 28⟩ = true ∧
      requiredSubjectTo false [suspension] speedCoreNew ⟨2027, 4, 1⟩ = false := by decide

end EuLaw.Transport.IntelligentTransportTests
