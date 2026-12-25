import EuLawLean.Energy.HVDCConnection

/-!
# Regulation (EU) 2016/1447 (NC HVDC): tests

Worked cases for `HVDCConnection.lean`. The Continental Europe periods (RfG: 30 and 60 minutes;
HVDC: two hours in the three middle bands and 20 minutes at 51.5 to 52.0 Hz) are an
illustrative national choice.
-/

namespace EuLaw.Energy.HVDCConnectionTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.HVDCConnection

/-! ## Dates (Arts. 4(2)(b), 5(4), 75(1), 76(2), 78(1), 86) -/

#guard entryIntoForceDate == ⟨2016, 9, 28⟩
#guard applicationDate == ⟨2019, 9, 8⟩
#guard contractDeadline == ⟨2018, 9, 28⟩
#guard contractNotificationDeadline == ⟨2019, 3, 28⟩
#guard criteriaDeadline == ⟨2017, 6, 28⟩
#guard guidanceDeadline == ⟨2017, 3, 28⟩
#guard monitoringListDeadline == ⟨2017, 9, 28⟩
#guard generalRequirementsDeadline == ⟨2018, 9, 28⟩
#guard appliesFrom (some .art78) == ⟨2016, 9, 28⟩
#guard appliesFrom none == ⟨2019, 9, 8⟩

/-! ## Scope (Art. 3) -/

/-- A 320 kV interconnector between two Continental Europe control areas. -/
def interconnector : ScopeFacts :=
  { kind := .interconnector, connectionVoltageV := 320000, crossBorderImpact := false,
    area := some .continentalEurope, tsoLinked := false }

#guard interconnector.inScope
-- an embedded link on a 30 kV distribution network without cross-border impact: out of scope
#guard !({ interconnector with kind := .embeddedDistribution, connectionVoltageV := 30000 }
  : ScopeFacts).inScope
-- the same with a demonstrated cross-border impact: in scope (Art. 3(1)(d), 3(7)(a))
/-- An embedded 30 kV distribution link with a demonstrated cross-border impact. -/
def embeddedImpact : ScopeFacts :=
  { interconnector with
    kind := .embeddedDistribution, connectionVoltageV := 30000, crossBorderImpact := true }

#guard embeddedImpact.inScope
-- exactly 110 kV is not "below 110 kV"
#guard ({ interconnector with connectionVoltageV := 110000 } : ScopeFacts).inScope
#guard !({ interconnector with connectionVoltageV := 109999 } : ScopeFacts).inScope
-- an island system not synchronous with any of the five areas (Art. 3(7)(b))
#guard !({ interconnector with area := none } : ScopeFacts).inScope
-- a TSO-owned embedded transmission link skips Arts. 55 to 59, 69 to 74 and 84 (Art. 3(3))
#guard ({ interconnector with kind := .embeddedTransmission, tsoLinked := true }
  : ScopeFacts).art3_3Excludes 57
#guard !({ interconnector with kind := .embeddedTransmission, tsoLinked := true }
  : ScopeFacts).art3_3Excludes 11
#guard !({ interconnector with tsoLinked := true } : ScopeFacts).art3_3Excludes 57
-- DC-connected PPMs (Art. 3(2)): offshore wind DC-connected to Continental Europe is in scope
#guard ppmInScope .toSynchronousArea (some .continentalEurope) false
#guard !ppmInScope .singlePointNonSynchronous (some .continentalEurope) false
#guard ppmInScope .singlePointNonSynchronous none true
-- Art. 38: a 900 MW offshore wind farm at 66 kV, Continental Europe limits: type D
#guard ppmType (GridConnectionGenerators.Thresholds.atLimits .continentalEurope) 66000
  900000000 == some .D

/-! ## Existing systems (Art. 4) -/

/-- A history with a contract signed on the last day and notified on the last day. -/
def lastDay : HistoryFacts :=
  { connected := none, contract := some ⟨2018, 9, 28⟩,
    contractNotified := some ⟨2019, 3, 28⟩, authorityDetermination := none }

#guard isExisting lastDay
#guard !isExisting { lastDay with contract := some ⟨2018, 9, 29⟩ }
#guard !isExisting { lastDay with contractNotified := some ⟨2019, 3, 29⟩ }
-- the same contract is too late under the generators code (17 May 2018)
#guard !lastDay.isExisting
-- connected on the day of entry into force
#guard isExisting { lastDay with connected := some ⟨2016, 9, 28⟩, contract := none }
-- the authority's determination prevails (Art. 4(2), third subparagraph)
#guard !isExisting { lastDay with authorityDetermination := some false }

/-- An existing interconnector without any Art. 4(1) decision. -/
def oldLink : Installation :=
  { scope := interconnector, history := lastDay, decidedArticles := [] }

#guard oldLink.requirementApplies 33 ⟨2020, 1, 1⟩
#guard oldLink.requirementApplies 26 ⟨2020, 1, 1⟩
#guard !oldLink.requirementApplies 11 ⟨2020, 1, 1⟩
#guard !oldLink.requirementApplies 33 ⟨2019, 9, 7⟩
-- after an Art. 4(1)(b) decision extending Art. 11
#guard ({ oldLink with decidedArticles := [11] } : Installation).requirementApplies 11
  ⟨2020, 1, 1⟩
-- Art. 3(6): a new non-compliant link without derogation is refused
#guard mustRefuseConnection true false false
#guard !mustRefuseConnection true false true
-- Art. 65(3)(b): a transitional period ending two years after the decision is lawful
#guard transitionalPeriodLawful ⟨2022, 3, 1⟩ ⟨2024, 3, 1⟩
#guard !transitionalPeriodLawful ⟨2022, 3, 1⟩ ⟨2024, 3, 2⟩
-- Art. 8(1): a consultation from 1 February to 1 March lasts one month
#guard consultationLongEnough ⟨2023, 2, 1⟩ ⟨2023, 3, 1⟩
#guard !consultationLongEnough ⟨2023, 2, 1⟩ ⟨2023, 2, 28⟩
#guard contractAmendmentDeadline ⟨2022, 3, 1⟩ == ⟨2025, 3, 1⟩

/-! ## Frequency (Arts. 11, 12, 39, Annexes I, II, VI) -/

/-- Illustrative RfG periods for Continental Europe (30 and 60 minutes). -/
def rfgCe : GridConnectionGenerators.TsoPeriods := ⟨1800, 3600, 0⟩

/-- Illustrative HVDC periods: two hours, and 20 minutes at 51.5 to 52.0 Hz. -/
def hvCe : HvdcTsoPeriods := ⟨7200, 7200, 7200, 1200⟩

#guard rfgCe.valid .continentalEurope
#guard hvCe.valid .continentalEurope rfgCe
-- exactly 90 minutes is not "longer than" the 90 minutes of Annex VI
#guard !({ hvCe with mid := 5400 } : HvdcTsoPeriods).valid .continentalEurope rfgCe
-- 15 minutes at 51.5 to 52.0 Hz is not longer than the PPM 15 minutes
#guard !({ hvCe with top := 900 } : HvdcTsoPeriods).valid .continentalEurope rfgCe
-- Great Britain RfG periods: 90 minutes in the mid band, so the HVDC mid band must exceed it
#guard !(⟨7200, 5401, 7200, 1200⟩ : HvdcTsoPeriods).valid .greatBritain ⟨0, 6000, 0⟩
#guard hvdcWithstand hvCe 50000 == .unlimited
#guard hvdcWithstand hvCe 49000 == .unlimited
#guard hvdcWithstand hvCe 48900 == .forSeconds 7200
#guard hvdcWithstand hvCe 47400 == .forSeconds 60
#guard hvdcWithstand hvCe 51700 == .forSeconds 1200
#guard hvdcWithstand hvCe 46900 == .notRequired
#guard ppmWithstand 48000 == .forSeconds 5400
#guard ppmWithstand 51800 == .forSeconds 900
#guard ppmWithstand 47100 == .forSeconds 20
#guard covers (hvdcWithstand hvCe 47100) (ppmWithstand 47100)
-- Art. 11(4): a reduction limit only below 49 Hz
#guard powerReductionMayBeLimited 48900
#guard !powerReductionMayBeLimited 49000
-- Art. 12 and Art. 39(3): 2.2 Hz/s
#guard hvdcRocofWithstand 2200
#guard !ppmRocofWithstand 2200
#guard hvdcRocofWithstand (-2500)
#guard !hvdcRocofWithstand (-2501)
-- Annex II: a typical FSM setting (200 mHz deadband, 5 % droops, 10 mHz, 0.5 s, 30 s)
#guard (⟨200, 500, 500, 10, 500, 30⟩ : FsmSettings).valid false
#guard !(⟨200, 500, 500, 10, 600, 30⟩ : FsmSettings).valid false
#guard !(⟨200, 500, 500, 10, 500, 45⟩ : FsmSettings).valid false
#guard (⟨200, 500, 500, 10, 500, 45⟩ : FsmSettings).valid true
#guard !(⟨600, 500, 500, 10, 500, 30⟩ : FsmSettings).valid false
#guard fsmDelayNeedsJustification 700
#guard lfsmOValid 50200 500
#guard !lfsmOValid 50100 500
#guard lfsmUValid 49800 500
#guard !lfsmUValid 49400 500
#guard !lfsmUValid 49500 5

/-! ## Other figures (Arts. 13, 22, 28, 39(1), 41(1)) -/

#guard activePowerDelayNeedsJustification 11
#guard !activePowerDelayNeedsJustification 10
#guard powerReversalNeedsJustification 2500
#guard voltageControlValid 100 1000 30
#guard !voltageControlValid 100 50 30
#guard !voltageControlValid 600 1000 30
#guard synchronisationLevelValid 500
#guard !synchronisationLevelValid 501
#guard fastSignalInTime 100
#guard !fastSignalInTime 101

/-! ## Voltage (Arts. 18, 40, 48, Annexes III, VII, VIII) -/

/-- Illustrative Annex III periods. -/
def vp : HvdcVoltagePeriods := ⟨1800, 3600, 1800⟩

#guard vp.valid
#guard !({ vp with nordicT5High := 4000 } : HvdcVoltagePeriods).valid
#guard !({ vp with ceT4High := 600 } : HvdcVoltagePeriods).valid
#guard voltageBase 220000 == some .from110To300
#guard voltageBase 400000 == some .from300To400
#guard voltageBase 300000 == some .from300To400
#guard voltageBase 66000 == none
#guard hvdcVoltageWithstand vp .continentalEurope .from300To400 10800 == .forSeconds 3600
#guard hvdcVoltageWithstand vp .continentalEurope .from300To400 10900 == .forSeconds 3600
#guard hvdcVoltageWithstand vp .greatBritain .from300To400 10800 == .forSeconds 900
#guard hvdcVoltageWithstand vp .baltic .from300To400 8800 == .unlimited
#guard hvdcVoltageWithstand vp .nordic .from300To400 8800 == .notRequired
#guard hvdcVoltageWithstand vp .irelandNorthernIreland .from110To300 11180 == .unlimited

/-- Illustrative Annex VII periods (no change to the unlimited band, 20 and 30 minutes). -/
def ds : DcVoltageSpec := ⟨none, 1200, 1800⟩

#guard ppmVoltageWithstand ds .from110To300 8700 == .forSeconds 3600
#guard ppmVoltageWithstand ds .from110To300 11150 == .unlimited
#guard ppmVoltageWithstand ds .from110To300 11190 == .forSeconds 1200
#guard remoteEndVoltageWithstand ds .from110To300 11190 == .unlimited
#guard ppmVoltageWithstand ds .from300To400 11000 == .forSeconds 1800
#guard ppmVoltageWithstand { ds with upper := some 600 } .from110To300 11150 == .forSeconds 600
-- U-Q/Pmax (Annex IV, VII, VIII)
#guard hvdcProfileValid .irelandNorthernIreland 10500 2000
#guard !hvdcProfileValid .continentalEurope 10500 2000
#guard !hvdcProfileValid .nordic 9000 2000
#guard ppmProfileValid 9500 1000
#guard !ppmProfileValid 9500 900
#guard remoteEndProfileValid 9500 900

/-! ## Fault ride through (Annex V) -/

#guard (⟨0, 5000, 8500, 150, 1500, 3000⟩ : FrtProfile).valid
#guard !(⟨0, 5000, 8500, 300, 1500, 3000⟩ : FrtProfile).valid
#guard !(⟨0, 5000, 8500, 150, 1500, 1000⟩ : FrtProfile).valid
#guard !(⟨0, 5000, 8500, 150, 1500, 11000⟩ : FrtProfile).valid

/-! ## Operational notification (Arts. 55 to 64) -/

#guard procedure == [.eon, .ion, .fon]
#guard notificationRequired interconnector { lastDay with contract := none }
#guard !notificationRequired interconnector lastDay
#guard eonIssuable true true
#guard (⟨true, true, true, true, true, true, false⟩ : IonDocuments).complete false
#guard !(⟨true, true, true, true, true, true, false⟩ : IonDocuments).complete true
#guard ionMaxEnd ⟨2024, 1, 15⟩ == ⟨2026, 1, 15⟩
-- an ION extended to 20 months on substantial progress
#guard hvdcIonPeriodLawful ⟨2024, 1, 15⟩ ⟨2025, 9, 15⟩ true true none false
#guard !hvdcIonPeriodLawful ⟨2024, 1, 15⟩ ⟨2025, 9, 15⟩ true false none false
-- beyond 24 months: derogation requested a month before expiry and granted
#guard hvdcIonPeriodLawful ⟨2024, 1, 15⟩ ⟨2026, 7, 15⟩
  true true (some ⟨2025, 12, 15⟩) true
-- requested after expiry: lawful only for a DC-connected PPM (Art. 62(5))
#guard !hvdcIonPeriodLawful ⟨2024, 1, 15⟩ ⟨2026, 7, 15⟩
  true true (some ⟨2026, 2, 1⟩) true
#guard ppmIonPeriodLawful ⟨2024, 1, 15⟩ ⟨2026, 7, 15⟩ true true (some ⟨2026, 2, 1⟩) true
-- Art. 59(2): a failure expected to last four months needs a LON, two months does not
#guard lonRequired ⟨2025, 3, 1⟩ ⟨2025, 7, 1⟩
#guard !lonRequired ⟨2025, 3, 1⟩ ⟨2025, 5, 1⟩
#guard lonPeriodLawful ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ false false none false
#guard !lonPeriodLawful ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false false none false
-- Art. 59(7): referral six months after the refusal
#guard lonReferralInTime ⟨2025, 4, 10⟩ ⟨2025, 10, 10⟩
#guard !lonReferralInTime ⟨2025, 4, 10⟩ ⟨2025, 10, 11⟩
-- Art. 58(4): referral open six months after the rejection was notified
#guard fonReferralOpen ⟨2025, 1, 20⟩ ⟨2025, 7, 20⟩ false false
#guard !fonReferralOpen ⟨2025, 1, 20⟩ ⟨2025, 7, 19⟩ false false

/-! ## Derogations (Arts. 77 to 83) -/

/-- A complete RfG-style request base. -/
def base : GridConnectionGenerators.OwnerRequest := ⟨true, true, true, true, true⟩

#guard (⟨base, false, false, false⟩ : OwnerRequest).complete
-- point (f): a DC-connected PPM without the converter station evidence
#guard !(⟨base, true, false, false⟩ : OwnerRequest).complete
#guard (⟨base, true, true, false⟩ : OwnerRequest).complete
-- Art. 81(1): no cost-benefit analysis needed under the relief
#guard (⟨{ base with reasoningAndCba := false }, false, false, true⟩ : OwnerRequest).complete
#guard !(⟨{ base with reasoningAndCba := false }, false, false, false⟩ : OwnerRequest).complete
-- request received 3 March 2025
#guard completenessDeadline ⟨2025, 3, 3⟩ == (Date.toDays ⟨2025, 3, 17⟩)
#guard forwardDeadline ⟨2025, 3, 3⟩ false false == (Date.toDays ⟨2025, 9, 3⟩)
#guard forwardDeadline ⟨2025, 3, 3⟩ true true == (Date.toDays ⟨2025, 12, 3⟩)
#guard tsoAssessmentDeadline ⟨2025, 3, 10⟩ == (Date.toDays ⟨2025, 5, 10⟩)
#guard decisionDeadline ⟨2025, 9, 3⟩ none == (Date.toDays ⟨2026, 3, 3⟩)
#guard decisionDeadline ⟨2025, 9, 3⟩ (some ⟨2026, 2, 1⟩) == (Date.toDays ⟨2026, 5, 1⟩)
#guard deemedWithdrawnIncomplete ⟨2025, 3, 10⟩ none
#guard !deemedWithdrawnIncomplete ⟨2025, 3, 10⟩ (some ⟨2025, 4, 10⟩)
#guard deemedWithdrawnIncomplete ⟨2025, 3, 10⟩ (some ⟨2025, 4, 11⟩)
#guard !deemedWithdrawnByAuthority ⟨2025, 3, 10⟩ none false true
#guard criteriaReviewAllowed ⟨2024, 5, 1⟩ ⟨2025, 5, 1⟩
#guard !criteriaReviewAllowed ⟨2024, 5, 1⟩ ⟨2025, 4, 30⟩
#guard registerDue ⟨2025, 1, 31⟩ == ⟨2025, 7, 31⟩
#guard mayRevoke false (some .agency)
#guard !mayRevoke false none
#guard operatorRequestDecisionStart ⟨2025, 3, 3⟩
  true (some ⟨2025, 8, 1⟩) == ⟨2025, 8, 1⟩

/-! ## Regulatory aspects (Art. 5) -/

#guard mayAskRegulator ⟨2024, 1, 10⟩ ⟨2024, 7, 10⟩ false
#guard !mayAskRegulator ⟨2024, 1, 10⟩ ⟨2024, 7, 9⟩ false
#guard complaintDeadline ⟨2024, 1, 10⟩ true 0 == (Date.toDays ⟨2024, 5, 10⟩)
#guard nextGuidanceDue ⟨2017, 3, 28⟩ == ⟨2019, 3, 28⟩

end EuLaw.Energy.HVDCConnectionTests
