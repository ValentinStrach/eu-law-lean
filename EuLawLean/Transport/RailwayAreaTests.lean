import EuLawLean.Transport.RailwayArea

/-!
# Directive 2012/34/EU: concrete cases

Undertakings, networks, amounts and dates are invented illustrations. Amounts in euro cents,
traffic shares in basis points. `[]` means no public holidays besides weekends.
-/

namespace EuLaw.Transport.RailwayAreaTests

open EuLaw.Time EuLaw.Transport.RailwayArea

/-! ## Arts. 63 to 66 and Regulation 2026/1184: dates -/

#guard entryIntoForce == ⟨2012, 12, 15⟩
#guard transpositionDeadline == ⟨2015, 6, 16⟩
#guard repealOfPredecessors == ⟨2015, 6, 17⟩
#guard chaptersIIandIVBind true false == false
#guard chaptersIIandIVBind false false == true
-- Regulation 2026/1184, Art. 79(2): the December 2029 timetable keeps the old rules, not 2030.
#guard capacityRulesApply (timetableChange 2029) == true
#guard capacityRulesApply (timetableChange 2030) == false
#guard deletedBy2026_1184 7 2 == true
#guard deletedBy2026_1184 38 0 == true
#guard deletedBy2026_1184 54 0 == true
#guard deletedBy2026_1184 55 0 == false
#guard deletedBy2026_1184 7 0 == false

/-! ## Art. 2: exclusions -/

-- Art. 2(3): a stand-alone regional network may be taken out of Art. 7d and Chapter IV.
#guard excludes .art2_3 { art := 7, suffix := 4 } == true
#guard excludes .art2_3 { art := 31 } == true
-- Art. 2(3b): only the independence rules, not Art. 8.
#guard excludes .art2_3b { art := 8 } == false
-- Art. 2(4): local infrastructure: Arts. 7, 7a, 7c, but not 7b.
#guard excludes .art2_4Local { art := 7, suffix := 2 } == false
#guard excludes .art2_4Local { art := 7, suffix := 3 } == true
-- Art. 2(8a): the regulatory body (Art. 56) keeps its powers, charging (Art. 31) does not apply.
#guard excludes .art2_8a { art := 56 } == false
#guard excludes .art2_8a { art := 31 } == true
#guard excludes .art2_10 { art := 14 } == false
#guard excludes .art2_10 { art := 13 } == true
#guard excludes .art2_11 { art := 32, para := 4 } == true
#guard excludes .art2_11 { art := 32, para := 1 } == false

-- Art. 2(9): the Channel Tunnel shuttle operator.
#guard channelShuttleApplies { art := 6, para := 1 } == true
#guard channelShuttleApplies { art := 6, para := 2 } == false
#guard channelShuttleApplies { art := 11 } == true
#guard channelShuttleApplies { art := 17 } == false

-- Art. 2(1): a tram-train operator on a stand-alone network, independent or group-owned.
#guard art2_1Applies true false { art := 7 } == false
#guard art2_1Applies true true { art := 4 } == true
#guard art2_1Applies true true { art := 7 } == false
#guard art2_1Applies true false { art := 17 } == true

/-- Art. 2(3a): an 80 km freight feeder line run by a regional company for one quarry operator. -/
def quarryLine : LowTrafficLine :=
  { lengthKm := 80, freightFeeder := true, separateManager := true,
    singleFreightOperator := true, independentEssentialFunctions := false }

#guard art2_3aEligible quarryLine == true
#guard art2_3aEligible { quarryLine with lengthKm := 120 } == false
#guard art2_3aEligible { quarryLine with singleFreightOperator := false } == false

/-- Art. 2(8a): a 140 km broad-gauge line to a third country, separately managed. -/
def borderLine : IsolatedLine :=
  { lengthKm := 140, differentGauge := true, connectsThirdCountry := true, separateManager := true }

#guard art2_8aEligible borderLine == true
#guard art2_8aEligible { borderLine with lengthKm := 500 } == false
#guard art2_8aFirstPeriodEnd [] == ⟨2026, 12, 24⟩
#guard art2_8aRenewalOk 5 == true
#guard art2_8aRenewalOk 6 == false
#guard art2_8aNotificationOk ⟨2025, 12, 24⟩ ⟨2026, 12, 24⟩ == true
#guard art2_8aNotificationOk ⟨2025, 12, 25⟩ ⟨2026, 12, 24⟩ == false
#guard art2_13Excluded ⟨2010, 3, 1⟩ false false == true
#guard art2_13Excluded ⟨2017, 3, 1⟩ false false == false

/-! ## Art. 3: definitions -/

/-- Art. 3(31)(a): a State-owned holding controlling both the network and the incumbent. -/
def holdingGroup : GroupStructure :=
  { commonParent := true, imControlledByRU := false, ruControlledByIM := false,
    divisions := false, directStateControlOnly := false }

#guard verticallyIntegrated holdingGroup == true
-- Art. 3(31), third subparagraph: both held directly by the State, no intermediary.
#guard verticallyIntegrated { holdingGroup with commonParent := false, directStateControlOnly := true } == false
#guard isHighSpeed 300 270 true true == true
#guard isHighSpeed 190 270 true true == false
#guard isHighSpeed 300 270 false true == false

/-! ## Arts. 6, 7, 7a, 7c, 7d: separation and independence -/

#guard publicFundTransferForbidden .infrastructure .freight == true
#guard publicFundTransferForbidden .passengerPSO .passengerOther == true
#guard publicFundTransferForbidden .passengerOther .freight == false

#guard breachesArt7_3 false [.imManagementBoard, .ruManagementBoard] == true
#guard breachesArt7_3 false [.imSupervisoryBoard, .ruSupervisoryBoard] == true
-- Art. 7a(3): with an independent charging and allocation body, point (c) may be disapplied.
#guard breachesArt7_3 true [.imSupervisoryBoard, .ruSupervisoryBoard] == false
#guard breachesArt7_3 true [.essentialFunctions, .ruManagementBoard] == true
#guard breachesArt7_3 false [.imManagementBoard, .imSupervisoryBoard] == false
#guard payAllowed .particularRUPerformance == false
#guard payAllowed .systemPerformance == true

/-- Art. 7c(1): a railway undertaking of the group doing track renewal works. -/
def groupRU : Contractor :=
  { isRU := true, controlsRU := false, controlledByRU := false, sameGroup := true,
    exclusivelyEssential := false }

/-- Art. 7c(1)(a): a group subsidiary doing only path allocation. -/
def allocationSubsidiary : Contractor :=
  { isRU := false, controlsRU := false, controlledByRU := false, sameGroup := true,
    exclusivelyEssential := true }

#guard outsourcingAllowed true true .works groupRU == true
#guard outsourcingAllowed true true .essential groupRU == false
#guard outsourcingAllowed true true .essential allocationSubsidiary == true
#guard outsourcingAllowed true true .essential { allocationSubsidiary with exclusivelyEssential := false } == false
#guard outsourcingAllowed false true .works groupRU == false

/-- Art. 7d(4): a holding loan to the infrastructure manager at market rates in 2021. -/
def holdingLoan : Loan :=
  { lender := .otherEntity, borrower := .infrastructureManager, sameGroup := true,
    marketTerms := true, granted := ⟨2021, 5, 3⟩, disbursedAndServiced := true }

#guard loanAllowed holdingLoan == true
#guard loanAllowed { holdingLoan with marketTerms := false } == false
-- Art. 7d(2): an infrastructure manager lending to the group railway undertaking in 2021.
#guard loanAllowed { holdingLoan with lender := .infrastructureManager, borrower := .railwayUndertaking } == false
-- Art. 7d(5): the same loan granted in 2015 at market rates continues.
#guard loanAllowed { holdingLoan with lender := .infrastructureManager, borrower := .railwayUndertaking, granted := ⟨2015, 2, 1⟩ } == true
#guard dividendAllowed true == false

/-! ## Arts. 10, 11 and 38(4): access and the economic equilibrium test -/

#guard accessRight .freight false false == true
#guard accessRight .passenger true false == false
#guard accessRight .freight false true == false
#guard art10_1aMayAdopt [] ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false == true
#guard art10_1aMayAdopt [] ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ false == false
#guard art10_1aMayAdopt [] ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ true == false

#guard art11_1MayLimit true true == true
#guard art11_1MayLimit false true == false
#guard mayRequestTest .pscOperator == true
#guard mayRequestTest .accessSeeker == false
-- Art. 11(2): information received on Saturday 31 January 2026; one month ends Saturday
-- 28 February, so the request may still be made on Monday 2 March.
#guard testRequestDeadline [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩
#guard testDecisionDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 4, 13⟩
#guard reconsiderationDeadline [] ⟨2026, 4, 13⟩ == ⟨2026, 5, 13⟩

-- Art. 38(4): open-access notice for the timetable starting 12 December 2026 (13 December).
#guard timetableChange 2026 == ⟨2026, 12, 12⟩
#guard art38_4NoticeOk ⟨2025, 6, 12⟩ (timetableChange 2026) == true
#guard art38_4NoticeOk ⟨2025, 6, 13⟩ (timetableChange 2026) == false
#guard art38_4InformDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 3, 12⟩

/-- Art. 11(5)(a): exclusive rights awarded in 2010, uncompensated, contract to 2030. -/
def legacyExclusive : Art11_5Case :=
  { exclusiveRightAwarded := some ⟨2010, 1, 1⟩, tenderedAuthorisation := none,
    noCompensation := true, originalEnd := ⟨2030, 12, 31⟩ }

#guard art11_5Limited legacyExclusive ⟨2026, 12, 1⟩ == true
#guard art11_5Limited legacyExclusive ⟨2026, 12, 26⟩ == false
#guard art11_5Limited { legacyExclusive with noCompensation := false } ⟨2026, 12, 1⟩ == false
-- Art. 11(5)(b): an authorisation tendered in January 2019 is too late.
#guard art11_5Limited { legacyExclusive with exclusiveRightAwarded := none, tenderedAuthorisation := some ⟨2019, 1, 10⟩ } ⟨2026, 6, 1⟩ == false
#guard art11_5Limited { legacyExclusive with exclusiveRightAwarded := none, tenderedAuthorisation := some ⟨2018, 11, 30⟩ } ⟨2026, 6, 1⟩ == true

/-! ## Arts. 17 to 25: licensing -/

/-- A new freight operator with EUR 5 million of resources and EUR 4.2 million of obligations
    over 12 months. -/
def newFreightOperator : LicenceApplicant :=
  { resources12MonthsCents := 500000000, obligations12MonthsCents := 420000000 }

#guard licenceGrantable newFreightOperator == true
#guard licenceGrantable { newFreightOperator with arrears := true } == false
#guard licenceGrantable { newFreightOperator with obligations12MonthsCents := 600000000 } == false
#guard licenceGrantable { newFreightOperator with repute := { bankrupt := true } } == false
#guard licenceGrantable { newFreightOperator with establishedInLicensingState := false } == false
#guard licenceGrantable { newFreightOperator with liabilityCover := false } == false
#guard mayOperate true false == false
#guard reviewIntervalOk 5 == true
#guard reviewIntervalOk 6 == false
#guard temporaryLicencePossible .financialFitness true == true
#guard temporaryLicencePossible .other true == false
#guard temporaryLicenceEnd [] ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
#guard inactivityGround ⟨2026, 1, 10⟩ ⟨2026, 7, 10⟩ false none == true
#guard inactivityGround ⟨2026, 1, 10⟩ ⟨2026, 7, 9⟩ false none == false
#guard inactivityGround ⟨2026, 1, 10⟩ ⟨2026, 7, 10⟩ false none 9 == false
#guard inactivityGround ⟨2024, 1, 10⟩ ⟨2026, 7, 10⟩ true (some ⟨2026, 1, 10⟩) == true
#guard mustNotRetain true false == true
#guard licenceDecisionDeadline [] ⟨2026, 9, 15⟩ == ⟨2026, 12, 15⟩
-- Art. 25(2) with Reg 1182/71: three months end on Christmas Day 2025; next working day.
#guard licenceDecisionDeadline Reg1182_71.christmas2025 ⟨2025, 9, 25⟩ == ⟨2025, 12, 29⟩

/-! ## Arts. 31 and 32: charging -/

/-- Art. 31(3): a 300 km run at a direct cost of EUR 1.80 per train-km, with a mark-up. -/
def interCityRun : TrainCharge := { directCostCents := 54000, markupCents := 150000 }

#guard interCityRun.total == 204000
#guard ({ directCostCents := 54000 } : TrainCharge).total == 54000
#guard environmentalChargingAllowed true false == false
#guard environmentalChargingAllowed false false == true
#guard serviceFacilityChargeOk 11000 10000 1000 == true
#guard serviceFacilityChargeOk 11001 10000 1000 == false
#guard ancillaryChargeOk false 99999 100 0 == true
#guard maintenanceChargeOk 5000 4000 == false

/-- Art. 32(1): an open-access high-speed segment that can pay far more than direct cost. -/
def highSpeedSegment : Segment :=
  { kind := .passengerOther, currentlyOperated := true, canPayCents := 400000,
    bearableReturnCents := 50000, markupCents := 150000 }

/-- Art. 32(1): a freight segment able to pay direct cost plus a modest return, not the
    mark-up. -/
def freightSegment : Segment :=
  { kind := .freight, currentlyOperated := true, canPayCents := 70000,
    bearableReturnCents := 5000, markupCents := 20000 }

#guard markupOk 54000 highSpeedSegment == true
-- Counterexample: a mark-up above the bearable return prices freight out.
#guard markupOk 54000 freightSegment == false
#guard markupOk 54000 { freightSegment with markupCents := 5000 } == true
-- Art. 32(1), fifth subparagraph: a future segment carries no mark-up.
#guard markupOk 54000 { highSpeedSegment with currentlyOperated := false } == false
#guard segmentListOk [.freight, .passengerPSO, .passengerOther, .further 1] == true
#guard segmentListOk [.freight, .passengerOther] == false
#guard segmentReviewOk ⟨2021, 4, 1⟩ ⟨2026, 4, 1⟩ == true
#guard segmentReviewOk ⟨2021, 4, 1⟩ ⟨2026, 4, 2⟩ == false
#guard etcsDifferentiationOk 1000 1000 == true
#guard etcsDifferentiationOk 1001 1000 == false
-- Art. 27(4) and Art. 32(6), C-538/23: changing only mark-up amounts needs no advance notice.
#guard networkStatementOk ⟨2025, 12, 12⟩ ⟨2026, 4, 13⟩ == true
#guard essentialChangeNoticeOk .markupAmountOnly ⟨2025, 12, 1⟩ ⟨2025, 12, 12⟩ == true
#guard essentialChangeNoticeOk (.other true) ⟨2025, 9, 12⟩ ⟨2025, 12, 12⟩ == true
#guard essentialChangeNoticeOk (.other true) ⟨2025, 9, 13⟩ ⟨2025, 12, 12⟩ == false

/-! ## Arts. 38 to 46 and Annex VII: capacity allocation -/

#guard isTransfer true true == false
#guard isTransfer true false == true
#guard pathDurationOk 1 == true
#guard pathDurationOk 2 == false
#guard frameworkDurationOk { years := 5 } == true
#guard frameworkDurationOk { years := 8 } == false
#guard frameworkDurationOk { years := 8, justified := true } == true
#guard frameworkDurationOk { years := 20, justified := true } == false
#guard frameworkDurationOk { years := 20, justified := true, specialisedInfrastructure := true, exceptional := true } == true

-- Annex VII, point (2): the change dates.
#guard timetableChange 2025 == ⟨2025, 12, 13⟩
#guard timetableChange 2030 == capacityRegulationCutoff
#guard (timetableChange 2030).weekday == .saturday
#guard juneAdjustment 2026 == ⟨2026, 6, 13⟩
-- Annex VII, points (3) to (6), for the timetable changing on 12 December 2026.
#guard requestDeadlineOk ⟨2026, 4, 13⟩ (timetableChange 2026) == true
#guard requestDeadlineOk ⟨2025, 12, 1⟩ (timetableChange 2026) == false
#guard provisionalPathsOk ⟨2026, 1, 12⟩ (timetableChange 2026) == true
#guard provisionalPathsOk ⟨2026, 1, 13⟩ (timetableChange 2026) == false
#guard draftTimetableOk ⟨2026, 7, 6⟩ ⟨2026, 4, 13⟩ == true
#guard draftTimetableOk ⟨2026, 8, 14⟩ ⟨2026, 4, 13⟩ == false
#guard draftUpdateOk ⟨2026, 11, 12⟩ (timetableChange 2026) == true
#guard draftUpdateOk ⟨2026, 11, 13⟩ (timetableChange 2026) == false
-- Annex VII, point (7).
#guard maxCrossingDelayHours ⟨2019, 12, 13⟩ == 10
#guard maxCrossingDelayHours ⟨2019, 12, 14⟩ == 18
#guard pathKept ⟨2026, 3, 1⟩ 17 false == true
#guard pathKept ⟨2026, 3, 1⟩ 19 false == false
#guard pathKept ⟨2026, 3, 1⟩ 2 true == false

/-- Annex VII: a two-month full closure for track renewal. -/
def closure : Restriction := { days := 60, trafficBp := 10000 }
/-- Annex VII: a 30-day single-track working cutting 60 % of trains. -/
def singleTrack : Restriction := { days := 30, trafficBp := 6000 }
/-- Annex VII: a weekend possession cutting 60 % of trains. -/
def weekendPossession : Restriction := { days := 2, trafficBp := 6000 }
/-- Annex VII: a night possession cutting 20 % of trains over five days. -/
def nightWorks : Restriction := { days := 5, trafficBp := 2000 }

#guard closure.major == true
#guard coordinationLead closure == some (18, 0)
#guard closure.reroutingCriteria == true
-- Counterexample: exactly 30 days triggers point (16) but not point (17).
#guard singleTrack.alternativesOnRequest == true
#guard singleTrack.reroutingCriteria == false
#guard coordinationLead singleTrack == some (13, 15)
#guard weekendPossession.major == false
#guard weekendPossession.short == true
#guard coordinationLead weekendPossession == some (13, 15)
#guard nightWorks.short == true
#guard coordinationLead nightWorks == none
#guard publicationsOk ⟨2024, 12, 12⟩ ⟨2025, 12, 12⟩ (timetableChange 2026) == true
#guard publicationsOk ⟨2024, 12, 13⟩ ⟨2025, 12, 12⟩ (timetableChange 2026) == false
#guard coordinationOk closure ⟨2025, 6, 12⟩ (timetableChange 2026) == true
#guard coordinationOk closure ⟨2025, 6, 13⟩ (timetableChange 2026) == false
#guard coordinationOk singleTrack ⟨2025, 10, 27⟩ (timetableChange 2026) == true
#guard coordinationOk singleTrack ⟨2025, 10, 28⟩ (timetableChange 2026) == false
#guard offeredPathsLeadMonths .passenger == 4
#guard offeredPathsLeadMonths .freight == 1

-- Art. 45(3) and Art. 46(6).
#guard consultationPeriodOk ⟨2026, 7, 6⟩ ⟨2026, 8, 6⟩ == true
#guard consultationPeriodOk ⟨2026, 7, 6⟩ ⟨2026, 8, 5⟩ == false
#guard allocationDisputeDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 3, 16⟩
#guard coordinationDisclosure.length == 4

/-! ## Arts. 55 and 56: the regulatory body -/

#guard mustWithdraw ⟨2025, 6, 30⟩ ⟨2026, 6, 30⟩ == true
#guard mustWithdraw ⟨2025, 6, 30⟩ ⟨2026, 7, 1⟩ == false
#guard coolingOffOk ⟨2025, 6, 30⟩ ⟨2026, 6, 30⟩ == true
#guard coolingOffOk ⟨2025, 6, 30⟩ ⟨2026, 6, 29⟩ == false
#guard userConsultationOk ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ == true
#guard userConsultationOk ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ == false
#guard informationDeadline [] ⟨2026, 3, 2⟩ 0 == ⟨2026, 4, 2⟩
#guard informationDeadline [] ⟨2026, 3, 2⟩ 3 == ⟨2026, 4, 16⟩
#guard complaintFirstStepDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 4, 2⟩
-- Art. 56(9): six weeks from 14 November 2025 end on Boxing Day; next working day.
#guard complaintDecisionDeadline Reg1182_71.christmas2025 ⟨2025, 11, 14⟩ == ⟨2025, 12, 29⟩
#guard suspensiveEffectPossible false == false
-- C-144/20: amendment on own initiative without discrimination, remedying an infringement.
#guard ownInitiativeAmendmentLawful true false == true
#guard ownInitiativeAmendmentLawful true true == false
-- C-582/22: civil courts may order the refund, but expired charges must be reviewable.
#guard nationalReviewRegimeOk true false true == true
#guard nationalReviewRegimeOk false true true == false

end EuLaw.Transport.RailwayAreaTests
