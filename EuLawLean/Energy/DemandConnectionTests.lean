import EuLawLean.Energy.DemandConnection

/-!
# Regulation (EU) 2016/1388 (DCC): tests

Worked cases for `DemandConnection.lean`. The TSO periods used (40 minutes, 45 minutes, 30
minutes; Annex II periods of 30, 45 and 50 minutes) are illustrative national choices within
the limits of Annexes I and II.
-/

namespace EuLaw.Energy.DemandConnectionTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.DemandConnection
open EuLaw.Energy.GridConnectionGenerators (SynchronousArea Withstand TsoPeriods)

/-! ## Dates (Arts. 4(2)(b), 6(4), 51(1), 56(1), 57(2), 59) -/

#guard publication == ⟨2016, 8, 18⟩
#guard entryIntoForceDate == ⟨2016, 9, 7⟩
#guard applicationDate == ⟨2019, 8, 18⟩
#guard contractDeadline == ⟨2018, 9, 7⟩
#guard contractNotificationDeadline == ⟨2019, 3, 7⟩
#guard criteriaDeadline == ⟨2017, 6, 7⟩
#guard generalRequirementsDeadline == ⟨2018, 9, 7⟩
#guard guidanceDeadline == ⟨2017, 3, 7⟩
#guard monitoringListDeadline == ⟨2017, 9, 7⟩
#guard appliesFrom (some .art51) == ⟨2016, 9, 7⟩
#guard appliesFrom none == ⟨2019, 8, 18⟩

/-! ## Scope (Arts. 3, 5) -/

-- a battery storage plant in Continental Europe is outside the scope (Art. 3(2)(b))
#guard ({ area := some .continentalEurope, storage := true, pumpStorage := none }
  : ScopeFacts).excluded
-- a reversible pump-storage plant is excluded (Art. 5(1))
#guard (⟨some .continentalEurope, true, some .generatingAndPumping⟩ : ScopeFacts).excluded
-- a pumping-only station is a demand facility within scope (Art. 5(2))
#guard !({ area := some .nordic, storage := true, pumpStorage := some .pumpingOnly }
  : ScopeFacts).excluded
-- a steel works on a non-synchronous island system is outside the scope (Art. 3(2)(a))
#guard ({ area := none, storage := false, pumpStorage := none } : ScopeFacts).excluded
-- an ordinary industrial demand facility in Ireland is within scope
#guard !({ area := some .irelandNorthernIreland, storage := false, pumpStorage := none }
  : ScopeFacts).excluded
-- two heat pumps that cannot be operated independently count as one demand unit (Art. 3(3))
#guard treatedAsOneUnit false false
#guard !treatedAsOneUnit true false

/-! ## Existing and new (Art. 4) -/

/-- A data centre connected in 2015. -/
def dataCentre : HistoryFacts := ⟨some ⟨2015, 3, 1⟩, none, none, none⟩

/-- A chemical plant whose transformers were ordered on 7 September 2018 and notified on
    7 March 2019 (both last days). -/
def chemicalPlant : HistoryFacts := ⟨none, some ⟨2018, 9, 7⟩, some ⟨2019, 3, 7⟩, none⟩

/-- The same plant notified one day late. -/
def latePlant : HistoryFacts := ⟨none, some ⟨2018, 9, 7⟩, some ⟨2019, 3, 8⟩, none⟩

#guard dataCentre.isExisting
#guard chemicalPlant.isExisting
#guard !latePlant.isExisting
-- connected on 8 September 2016, the day after entry into force: new
#guard !(⟨some ⟨2016, 9, 8⟩, none, none, none⟩ : HistoryFacts).isExisting
-- the regulatory authority may decide that it is existing anyway (Art. 4(2), third subpara.)
#guard (⟨some ⟨2016, 9, 8⟩, none, none, some true⟩ : HistoryFacts).isExisting
-- same contract dates under the generators code would be late (RfG deadline 17 May 2018)
#guard !(⟨none, some ⟨2018, 9, 7⟩, some ⟨2019, 3, 7⟩, none⟩
  : GridConnectionGenerators.HistoryFacts).isExisting

/-- A modernised transmission-connected factory, within scope. -/
def factory : ScopeFacts := ⟨some .continentalEurope, false, none⟩

-- existing and substantially modified at 220 kV: caught by Art. 4(1)(a)
#guard existingCaught .tcDemandFacility 220000 true false
-- an existing demand unit at 400 V cannot be caught by Art. 4(1)(a), only by (b)
#guard !existingCaught .demandUnit 400 true false
#guard existingCaught .demandUnit 400 false true
-- an existing demand unit at 20 kV can be caught by Art. 4(1)(a)
#guard existingCaught .demandUnit 20000 true false
-- a new factory: requirements apply from 18 August 2019, not the day before
#guard requirementsApply factory false false ⟨2019, 8, 18⟩
#guard !requirementsApply factory false false ⟨2019, 8, 17⟩
-- an existing factory not caught by Art. 4(1): no requirements
#guard !requirementsApply factory true false ⟨2024, 1, 1⟩
-- refusal of a non-compliant new distribution system without derogation (Art. 3(1))
#guard mustRefuseConnection (.distributionSystem false) true false false
#guard !mustRefuseConnection (.distributionSystem true) true false true
#guard mustRefuseDrService true false

/-! ## Frequency (Art. 12, Annex I) -/

/-- Illustrative TSO periods: 40 minutes at 47,5 to 48,5 Hz, 45 minutes at 48,5 to 49,0 Hz,
    30 minutes at 51,0 to 51,5 Hz (Baltic). -/
def tp : TsoPeriods := ⟨2400, 2700, 1800⟩

#guard periodsValid tp .continentalEurope
#guard periodsValid tp .baltic
-- 45 minutes is too short for Great Britain (at least 90 minutes at 48,5 to 49,0 Hz)
#guard !periodsValid tp .greatBritain
#guard annexI .continentalEurope tp 50000 == .unlimited
#guard annexI .continentalEurope tp 49000 == .unlimited
#guard annexI .continentalEurope tp 48800 == .forSeconds 2700
#guard annexI .continentalEurope tp 48000 == .forSeconds 2400
#guard annexI .continentalEurope tp 51200 == .forSeconds 1800
#guard annexI .continentalEurope tp 47200 == .notRequired
#guard annexI .nordic tp 48000 == .forSeconds 1800
#guard annexI .greatBritain tp 47200 == .forSeconds 20
#guard annexI .greatBritain tp 51800 == .forSeconds 900
#guard annexI .greatBritain tp 48000 == .forSeconds 5400
#guard annexI .irelandNorthernIreland tp 51300 == .forSeconds 5400
#guard annexI .baltic tp 51300 == .forSeconds 1800
-- same as the generators code, Table 2
#guard annexI .greatBritain tp 47200 == GridConnectionGenerators.withstand .greatBritain tp 47200
-- demand units with demand response share the ranges (Arts. 28(2)(a), 29(2)(a))
#guard unitFrequencyWithstand .nordic tp 51400 == .forSeconds 1800

/-! ## Voltage (Art. 13, Annex II) -/

/-- Illustrative Annex II periods: 30, 45 and 50 minutes. -/
def vp : VoltagePeriods := ⟨1800, 2700, 3000⟩

#guard vp.valid
-- 70 minutes exceeds the 60-minute ceiling for Continental Europe
#guard !(⟨4200, 2700, 3000⟩ : VoltagePeriods).valid
-- a Nordic period of 10 minutes is lawful (no floor), a CE period of 10 minutes is not
#guard (⟨1800, 2700, 600⟩ : VoltagePeriods).valid
#guard !(⟨600, 2700, 3000⟩ : VoltagePeriods).valid
#guard voltageClass 20000 == .below110
#guard voltageClass 110000 == .from110to300
#guard voltageClass 220000 == .from110to300
#guard voltageClass 300000 == .from300to400
#guard voltageClass 400000 == .from300to400
-- 220 kV, Continental Europe: 1,10 pu unlimited, 1,13 pu for the TSO period
#guard annexII .none vp .continentalEurope 220000 11000 == .unlimited
#guard annexII .none vp .continentalEurope 220000 11300 == .forSeconds 1800
#guard annexII .none vp .continentalEurope 220000 11600 == .notRequired
-- 220 kV, Nordic: 1,07 pu 60 minutes
#guard annexII .none vp .nordic 220000 10700 == .forSeconds 3600
-- 220 kV, Great Britain: 1,10 pu unlimited, 1,11 pu nothing
#guard annexII .none vp .greatBritain 220000 11000 == .unlimited
#guard annexII .none vp .greatBritain 220000 11100 == .notRequired
-- 400 kV: Continental Europe 1,07 pu for the TSO period, GB 15 minutes, Baltic unlimited
#guard annexII .none vp .continentalEurope 400000 10700 == .forSeconds 2700
#guard annexII .none vp .greatBritain 400000 10700 == .forSeconds 900
#guard annexII .none vp .baltic 400000 10700 == .unlimited
#guard annexII .none vp .baltic 330000 11200 == .forSeconds 1200
-- Spain (Art. 13(4)): 1,0875 pu unlimited, 1,09 pu back to the TSO period
#guard annexII ⟨true, false⟩ vp .continentalEurope 400000 10875 == .unlimited
#guard annexII ⟨true, false⟩ vp .continentalEurope 400000 10900 == .forSeconds 2700
-- the Spanish option has no effect on the 220 kV table
#guard annexII ⟨true, false⟩ vp .continentalEurope 220000 11300 == .forSeconds 1800
-- Baltic option (Art. 13(5)) at 400 kV: 1,12 pu is no longer covered (CE stops at 1,10)
#guard annexII ⟨false, true⟩ vp .baltic 400000 11200 == .notRequired
-- below 0,90 pu nothing; below 110 kV the TSO specifies the range (Art. 13(7))
#guard annexII .none vp .continentalEurope 400000 8900 == .notRequired
#guard annexII .none vp .continentalEurope 20000 10000 == .notRequired
-- demand units: Annex II from 110 kV, the operator's normal range below
#guard unitVoltageRule 110000 == .annexII
#guard unitVoltageRule 20000 == .operatorNormalRange

/-! ## Reactive power, short circuit, protection (Arts. 14, 15, 17) -/

-- a facility importing 100 MW and exporting 20 MW: cap 48 Mvar
#guard reactiveCap 100000 20000 == 48000
#guard reactiveRangeLawful 48000 100000 20000 false
#guard !reactiveRangeLawful 50000 100000 20000 false
#guard reactiveRangeLawful 50000 100000 20000 true
-- the no-export band: 20 MW flow on 100 MW import capability is below 25 %
#guard noReactiveExportBand 20000 100000
#guard !noReactiveExportBand 25000 100000
#guard Priority.transmissionProtection.rank < Priority.powerRestriction.rank
#guard shortCircuitReportDue 1500 1000
#guard !shortCircuitReportDue 1000 1000
-- unplanned event on 1 March: report by 8 March
#guard unplannedReportInTime ⟨2025, 3, 1⟩ ⟨2025, 3, 8⟩
#guard !unplannedReportInTime ⟨2025, 3, 1⟩ ⟨2025, 3, 9⟩
-- planned outage on 15 March: inform by 8 March
#guard plannedReportInTime ⟨2025, 3, 15⟩ ⟨2025, 3, 8⟩
#guard !plannedReportInTime ⟨2025, 3, 15⟩ ⟨2025, 3, 9⟩

/-! ## Low frequency demand disconnection (Art. 19(1)) -/

/-- A relay settable from 45 to 50 Hz in 10 mHz steps, 100 ms, lock-out 20 to 90 %. -/
def relay : LfddRelay := ⟨45000, 50000, 10, 100, 20, 90, true⟩

#guard relay.compliant
-- 200 ms operating time is too slow
#guard !({ relay with operatingTimeMs := 200 }).compliant
-- 0,1 Hz steps cannot reach every 0,05 Hz setting
#guard !({ relay with stepMhz := 100 }).compliant
-- a range starting at 47,5 Hz is too narrow
#guard !({ relay with minSettingMhz := 47500 }).compliant

/-! ## Operational notification (Arts. 22 to 26, 31 to 33) -/

#guard procedure .tcDemandFacility 220000 == [.eon, .ion, .fon]
#guard procedure .demandUnit 400 == [.installationDocument]
#guard procedure .demandUnit 1000 == [.installationDocument]
#guard procedure .demandUnit 10000 == [.drud, .fon]
#guard eonIssuable true true
#guard !eonIssuable true false
#guard (Status.ion ⟨2021, 6, 30⟩).mayOperate ⟨2021, 6, 30⟩
#guard !(Status.ion ⟨2021, 6, 30⟩).mayOperate ⟨2021, 7, 1⟩
#guard !Status.eon.mayOperate ⟨2021, 1, 1⟩
-- ION issued 1 March 2020: 24 months end on 1 March 2022
#guard ionMaxEnd ⟨2020, 3, 1⟩ == ⟨2022, 3, 1⟩
#guard ionPeriodLawful ⟨2020, 3, 1⟩ ⟨2022, 3, 1⟩ true true none false
#guard !ionPeriodLawful ⟨2020, 3, 1⟩ ⟨2022, 3, 1⟩ true false none false
#guard ionPeriodLawful ⟨2020, 3, 1⟩ ⟨2022, 9, 1⟩ true true (some ⟨2022, 2, 28⟩) true
#guard !ionPeriodLawful ⟨2020, 3, 1⟩ ⟨2022, 9, 1⟩ true true (some ⟨2022, 3, 1⟩) true
#guard fonIssuable false true true
#guard !fonIssuable true false false
#guard fonReferralOpen ⟨2023, 1, 10⟩ ⟨2023, 7, 10⟩ false false
#guard !fonReferralOpen ⟨2023, 1, 10⟩ ⟨2023, 7, 9⟩ false false
-- incident reported after 20 hours: in time; after 30 hours: late unless 48 hours agreed
#guard incidentReportedInTime 20 0
#guard !incidentReportedInTime 30 0
#guard incidentReportedInTime 30 48
-- transformer failure on 1 April, repair expected 15 July: LON needed
#guard lonRequired ⟨2024, 4, 1⟩ ⟨2024, 7, 15⟩
#guard !lonRequired ⟨2024, 4, 1⟩ ⟨2024, 7, 1⟩
#guard lonPeriodLawful ⟨2024, 4, 10⟩ ⟨2025, 4, 10⟩ ⟨2024, 10, 10⟩ true true none false
#guard !lonPeriodLawful ⟨2024, 4, 10⟩ ⟨2025, 4, 11⟩ ⟨2024, 10, 10⟩ true true none false
#guard lonReferralInTime ⟨2025, 5, 2⟩ ⟨2025, 11, 2⟩
#guard !lonReferralInTime ⟨2025, 5, 2⟩ ⟨2025, 11, 3⟩

/-- A complete installation document for a 50 kW heat pump pool. -/
def heatPumps : InstallationDocument := ⟨true, true, true, true, true⟩

#guard heatPumps.complete
#guard !({ heatPumps with certificates := false }).complete
#guard installationSubmittedInTime ⟨2024, 5, 1⟩ ⟨2024, 5, 2⟩
#guard !installationSubmittedInTime ⟨2024, 5, 2⟩ ⟨2024, 5, 2⟩
#guard fonForDrud 20000 true
#guard !fonForDrud 400 true

/-! ## Demand response (Arts. 27 to 30) -/

#guard DrService.activePower.remote
#guard !DrService.systemFrequency.remote
#guard DrService.veryFastActivePower.article == 30
-- a unit inside a transmission-connected demand facility complies individually
#guard !mayComplyCollectively true
#guard mayComplyCollectively false
-- 49,95 Hz to 49,90 Hz in 500 ms is 100 mHz/s
#guard rocofOver500ms 49950 49900 == 100
#guard mustWithstandRocof 49950 49900 1000
#guard !mustWithstandRocof 50000 49000 1000
-- dead band of +/- 50 mHz: 50,10 Hz increase, 49,90 Hz decrease, 49,98 Hz no response
#guard sfcResponse 50 50100 == .increase
#guard sfcResponse 50 49900 == .decrease
#guard sfcResponse 50 49980 == .none
#guard sfcResponse 50 50050 == .none
-- 5-minute delay, 0,2 s updates, 0,01 Hz detection, 0,05 Hz offset: compliant
#guard (⟨300, 200, 10, 50⟩ : SfcController).compliant
-- a 10-minute random delay is too long
#guard !(⟨600, 200, 10, 50⟩ : SfcController).compliant
#guard vfapcResponseLawful 2000
#guard !vfapcResponseLawful 2500

/-! ## Derogations (Arts. 51 to 54) -/

/-- A complete request by a DSO for a new substation. -/
def dsoRequest : OwnerRequest := ⟨true, true, true, true, true⟩

#guard dsoRequest.complete
#guard !({ dsoRequest with noAdverseCrossBorderEffect := false }).complete
#guard criteriaReviewAllowed ⟨2020, 1, 15⟩ ⟨2021, 1, 15⟩
#guard !criteriaReviewAllowed ⟨2020, 1, 15⟩ ⟨2021, 1, 14⟩
#guard !newCriteriaApply ⟨2021, 3, 1⟩ ⟨2021, 2, 1⟩
#guard thirdPartyMayRequest 400
#guard !thirdPartyMayRequest 10000
#guard thirdPartyMaySubstituteDetails 230 12 true
#guard !thirdPartyMaySubstituteDetails 230 12 false
-- request received 3 March 2025: completeness by 17 March 2025
#guard completenessDeadline ⟨2025, 3, 3⟩ == (⟨2025, 3, 17⟩ : Date).toDays
#guard forwardMonths true true == 9
#guard forwardDeadline ⟨2025, 3, 3⟩ false false == (⟨2025, 9, 3⟩ : Date).toDays
#guard decisionDeadline ⟨2025, 9, 3⟩ none == (⟨2026, 3, 3⟩ : Date).toDays
#guard decisionDeadline ⟨2025, 9, 3⟩ (some ⟨2026, 2, 1⟩) == (⟨2026, 5, 1⟩ : Date).toDays
#guard deemedWithdrawnIncomplete ⟨2025, 3, 10⟩ none
#guard !deemedWithdrawnIncomplete ⟨2025, 3, 10⟩ (some ⟨2025, 4, 10⟩)
#guard deemedWithdrawnIncomplete ⟨2025, 3, 10⟩ (some ⟨2025, 4, 11⟩)
#guard deemedWithdrawnByAuthority ⟨2025, 5, 5⟩ (some ⟨2025, 7, 6⟩) false false
#guard !deemedWithdrawnByAuthority ⟨2025, 5, 5⟩ (some ⟨2025, 7, 6⟩) false true
#guard art53DecisionStart ⟨2025, 1, 10⟩ true (some ⟨2025, 6, 20⟩) == ⟨2025, 6, 20⟩
#guard tsoAssessmentDeadline ⟨2025, 1, 10⟩ true == (⟨2025, 8, 10⟩ : Date).toDays
#guard complianceSuspended true ⟨2025, 1, 10⟩ ⟨2025, 4, 1⟩ (some ⟨2025, 6, 1⟩)
#guard !complianceSuspended true ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ (some ⟨2025, 6, 1⟩)
#guard derogationInForce ⟨2025, 6, 1⟩ ⟨2030, 6, 1⟩ ⟨2028, 1, 1⟩ false
#guard !derogationInForce ⟨2025, 6, 1⟩ ⟨2030, 6, 1⟩ ⟨2028, 1, 1⟩ true
#guard registerUpdateInTime ⟨2025, 1, 31⟩ ⟨2025, 7, 31⟩
#guard !registerUpdateInTime ⟨2025, 1, 31⟩ ⟨2025, 8, 1⟩

/-! ## Regulatory aspects and existing subjects (Arts. 4, 6, 9, 48, 58) -/

#guard mayAskRegulator ⟨2024, 1, 15⟩ ⟨2024, 7, 15⟩ false
#guard !mayAskRegulator ⟨2024, 1, 15⟩ ⟨2024, 7, 14⟩ false
#guard proposalDecisionDeadline ⟨2018, 9, 7⟩ == ⟨2019, 3, 7⟩
#guard complaintDeadline ⟨2025, 2, 1⟩ true 0 == (⟨2025, 6, 1⟩ : Date).toDays
#guard consultationLongEnough ⟨2025, 2, 1⟩ ⟨2025, 3, 1⟩
#guard !consultationLongEnough ⟨2025, 2, 1⟩ ⟨2025, 2, 28⟩
#guard quantitativeCbaAllowed 120 100 true
#guard !quantitativeCbaAllowed 100 100 true
#guard cbaReportDeadline ⟨2025, 1, 31⟩ == ⟨2025, 4, 30⟩
#guard transitionalPeriodLawful ⟨2025, 6, 1⟩ ⟨2027, 6, 1⟩
#guard !transitionalPeriodLawful ⟨2025, 6, 1⟩ ⟨2027, 6, 2⟩
#guard consultationReportDeadline ⟨2025, 3, 1⟩ == ⟨2025, 9, 1⟩
#guard extensionDecisionDeadline ⟨2025, 3, 1⟩ == (⟨2025, 9, 1⟩ : Date).toDays
#guard reassessmentAllowed ⟨2020, 5, 1⟩ ⟨2023, 5, 1⟩
#guard !reassessmentAllowed ⟨2020, 5, 1⟩ ⟨2023, 4, 30⟩
#guard contractAmendmentDeadline ⟨2025, 6, 1⟩ == ⟨2028, 6, 1⟩

end EuLaw.Energy.DemandConnectionTests
