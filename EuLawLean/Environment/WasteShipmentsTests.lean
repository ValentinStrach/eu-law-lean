import EuLawLean.Environment.WasteShipments

/-! Tests for Regulation (EU) 2024/1157 on shipments of waste, consolidated 02024R1157-20260730
(with Delegated Regulation 2024/3230 and Regulation 2026/1703). -/

namespace EuLaw.Environment.WasteShipments

open EuLaw.Time

-- Arts. 85 and 86: dates.
#guard entryIntoForce == ⟨2024, 5, 20⟩
#guard appliesFrom "9" == ⟨2026, 5, 21⟩
#guard appliesFrom "41" == ⟨2024, 5, 20⟩
#guard appliesFrom "39(1)(d)" == ⟨2026, 11, 21⟩
#guard appliesFrom "40" == ⟨2027, 5, 21⟩
#guard appliesFrom "40(3)(b)" == ⟨2026, 5, 21⟩
#guard appliesFrom "73" == ⟨2026, 1, 1⟩
#guard appliesFrom "83(5)" == ⟨2020, 8, 20⟩
#guard old1013AppliesUntil "37" == ⟨2027, 5, 21⟩
#guard old1013AppliesUntil "51" == ⟨2025, 12, 31⟩
#guard old1013AppliesUntil "4" == ⟨2026, 5, 21⟩
#guard oldConsentCompletionLimit == ⟨2027, 5, 21⟩
#guard oldPreConsentedShipmentLimit == ⟨2029, 5, 21⟩
#guard oldPreConsentExpiry == ⟨2029, 5, 20⟩
#guard repeal1418 == ⟨2027, 5, 21⟩

-- Art. 85(3): old acknowledgement keeps 1013/2006; a new notification falls under 2024/1157.
#guard intraUnionRegime (some ⟨2026, 5, 15⟩) ⟨2026, 7, 1⟩ == .reg1013_2006
#guard intraUnionRegime (some ⟨2026, 5, 22⟩) ⟨2026, 7, 1⟩ == .reg2024_1157
#guard intraUnionRegime none ⟨2026, 5, 20⟩ == .reg1013_2006
#guard intraUnionRegime none ⟨2026, 5, 21⟩ == .reg2024_1157

-- Waste used below.
def paper : Waste := ⟨.annexIII, false, false, false, false, false, true, 5000⟩
def tinyPaper : Waste := ⟨.annexIII, false, false, false, false, false, true, 15⟩
def batteries : Waste := ⟨.annexIV, true, false, false, false, false, false, 20000⟩
def msw : Waste := ⟨.unclassified, false, false, false, true, false, false, 24000⟩
def pet : Waste := ⟨.annexIII, false, false, false, false, true, true, 10000⟩
def dirtyScrap : Waste := ⟨.annexIII, false, true, false, false, false, true, 8000⟩
def sample : Waste := ⟨.annexIV, true, false, false, false, false, false, 100⟩
def bigSample : Waste := ⟨.annexIV, true, false, false, false, false, false, 300⟩
def mixture : Waste := ⟨.annexIIIA, false, false, false, false, false, false, 3000⟩

-- Art. 4(4): green waste above 20 kg under Art. 18; up to 20 kg outside both procedures.
#guard intraUnionProcedure paper .recovery false false == .generalInformation
#guard intraUnionProcedure tinyPaper .recovery false false == .noRequirement
#guard intraUnionProcedure mixture .recovery false false == .generalInformation
-- Art. 4(2): amber, hazardous, contaminated or mixed municipal waste for recovery.
#guard intraUnionProcedure batteries .recovery false false == .notification
#guard intraUnionProcedure dirtyScrap .recovery false false == .notification
#guard intraUnionProcedure msw .recovery false false == .notification
-- Art. 4(1) and (3): disposal.
#guard intraUnionProcedure paper .disposal false false == .notification
#guard intraUnionProcedure msw .disposal false false == .prohibited
#guard intraUnionProcedure msw .disposal true true == .prohibited
-- Art. 4(5): analysis up to 250 kg, or more if agreed.
#guard intraUnionProcedure sample .recovery true false == .generalInformation
#guard intraUnionProcedure sample .disposal true false == .generalInformation
#guard intraUnionProcedure bigSample .recovery true false == .notification
#guard intraUnionProcedure bigSample .recovery true true == .generalInformation

-- Arts. 3(6) and 5(1): notifiers.
#guard designatedNotifier (fun _ => false) == .holder
#guard designatedNotifier (fun p => p == .collector || p == .dealerOrBroker) == .collector
#guard mayNotify .originalProducer false
#guard !mayNotify .dealerOrBroker false
#guard mayNotify .dealerOrBroker true

-- Art. 7: guarantee covering 2 000 EUR transport, 5 000 EUR treatment, 30 EUR a day storage.
def costs : CoverCosts := ⟨200000, 500000, 3000⟩
#guard minimumCover costs == 970000
#guard guaranteeSufficient 970000 costs
#guard !guaranteeSufficient 969999 costs
#guard guaranteeTimely 10 10 20 false
#guard !guaranteeTimely 15 10 20 false
#guard guaranteeTimely 15 10 20 true
#guard guaranteeReleased true false false
#guard !guaranteeReleased false false true
#guard guaranteeReleased false true true

-- Art. 8 and 14(15): Monday 1 June 2026, no holidays: 10 working days end on 15 June.
#guard InfoStep.dispatchRequest.deadline [] ⟨2026, 6, 1⟩ false == (⟨2026, 6, 15⟩ : Date).toDays
#guard InfoStep.dispatchRequest.deadline [] ⟨2026, 6, 1⟩ true == (⟨2026, 6, 8⟩ : Date).toDays
#guard InfoStep.dispatchFurther.deadline [] ⟨2026, 6, 1⟩ false == (⟨2026, 6, 10⟩ : Date).toDays
#guard InfoStep.otherFurther.deadline [] ⟨2026, 6, 1⟩ true == (⟨2026, 6, 4⟩ : Date).toDays
-- A public holiday on Thursday 4 June 2026 pushes the end by one working day.
#guard InfoStep.dispatchRequest.deadline [⟨2026, 6, 4⟩] ⟨2026, 6, 1⟩ false == (⟨2026, 6, 16⟩ : Date).toDays

-- Art. 9(1): informed Monday 1 June 2026, decision by Wednesday 1 July 2026.
#guard decisionDeadline [] ⟨2026, 6, 1⟩ == (⟨2026, 7, 1⟩ : Date).toDays
-- Art. 14(14) and (16): seven working days, or 30 days where more time is needed.
#guard preConsentedDecisionDeadline [] ⟨2026, 6, 1⟩ false == (⟨2026, 6, 10⟩ : Date).toDays
#guard preConsentedDecisionDeadline [] ⟨2026, 6, 1⟩ true == (⟨2026, 7, 1⟩ : Date).toDays

-- Art. 9(1): tacit consent of the authority of transit only.
#guard tacitConsent .transit none 100 101
#guard !tacitConsent .transit none 100 100
#guard !tacitConsent .transit (some 95) 100 120
#guard tacitConsent .transit (some 110) 100 120
#guard !tacitConsent .destination none 100 120

-- Art. 9(4) and 14(12): validity.
#guard consentExpiry ⟨2026, 6, 1⟩ [] false == (⟨2027, 6, 1⟩ : Date).toDays
#guard consentExpiry ⟨2026, 6, 1⟩ [] true == (⟨2029, 6, 1⟩ : Date).toDays
#guard consentExpiry ⟨2026, 6, 1⟩ [(⟨2027, 3, 1⟩ : Date).toDays, (⟨2026, 12, 31⟩ : Date).toDays] false == (⟨2026, 12, 31⟩ : Date).toDays

-- Art. 16(2): movement document Monday 1 June 2026; start Wednesday 3 June is in time.
#guard submittedInTime [] ⟨2026, 6, 1⟩ ⟨2026, 6, 3⟩
#guard !submittedInTime [] ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩
-- Friday 5 June: the weekend does not count, so Monday 8 June is too early.
#guard !submittedInTime [] ⟨2026, 6, 5⟩ ⟨2026, 6, 8⟩
#guard submittedInTime [] ⟨2026, 6, 5⟩ ⟨2026, 6, 9⟩

-- Art. 9(5): a shipment within validity.
def plan : ShipmentPlan := ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 3⟩, ⟨2026, 6, 5⟩, (⟨2027, 6, 1⟩ : Date).toDays⟩
def latePlan : ShipmentPlan := ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 3⟩, ⟨2027, 6, 2⟩, (⟨2027, 6, 1⟩ : Date).toDays⟩
#guard mayShip [] plan
#guard !mayShip [] latePlan
#guard !mayShip [] { plan with allConsents := false }

-- Arts. 16(5), 44(2)(i): receipt Friday 5 June 2026.
#guard confirmationDeadline [] ⟨2026, 6, 5⟩ false == (⟨2026, 6, 9⟩ : Date).toDays
#guard confirmationDeadline [] ⟨2026, 6, 5⟩ true == (⟨2026, 6, 10⟩ : Date).toDays
-- Art. 16(6): 30 days after completion, capped one year after receipt.
#guard certificateDeadline [] ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ == (⟨2026, 8, 31⟩ : Date).toDays
#guard certificateDeadline [] ⟨2026, 6, 1⟩ ⟨2027, 5, 20⟩ == (⟨2027, 6, 1⟩ : Date).toDays
#guard completionDeadline [] ⟨2026, 6, 1⟩ == (⟨2027, 6, 1⟩ : Date).toDays

-- Art. 17.
#guard changeReplyDeadline [] ⟨2026, 6, 1⟩ == (⟨2026, 6, 8⟩ : Date).toDays
#guard newNotificationRequired true false false
#guard !newNotificationRequired true true false
#guard newNotificationRequired true true true
#guard !newNotificationRequired false false true

-- Art. 11: disposal conditions.
def landfillCase : DisposalCase :=
  ⟨true, true, true, true, true, true, true, true, true, true, false⟩
#guard mayConsentToDisposal .dispatch landfillCase
#guard !mayConsentToDisposal .destination { landfillCase with noDomesticDisposal := false }
#guard mayConsentToDisposal .destination { landfillCase with noDomesticDisposal := false, smallQuantity := true }
#guard !mayConsentToDisposal .dispatch { landfillCase with notMixedMunicipal := false }
#guard mayConsentToDisposal .transit { landfillCase with notRecoverable := false }
#guard !mayConsentToDisposal .transit { landfillCase with noConviction := false }

-- Art. 12.
#guard mayObject .transit .conviction
#guard !mayObject .transit .uneconomicRecovery
#guard mayObject .destination .networkProtection
#guard ObjectionGround.reported .dispatchRecoveryStandards
#guard !ObjectionGround.reported .conviction
#guard groundDAvailable false false false
#guard !groundDAvailable false true false
#guard !groundEAvailable true
#guard notificationLapses true false
#guard !notificationLapses true true
#guard generalNotificationAllowed true true true

-- Art. 14.
#guard !preConsentEligible true
#guard preConsentDecisionDeadline [] ⟨2026, 6, 1⟩ == (⟨2026, 7, 27⟩ : Date).toDays
#guard preConsentApproved true false false
#guard !preConsentApproved true false true
#guard !preConsentApproved false true false
#guard preConsentValidUntil ⟨2026, 6, 1⟩ none == ⟨2036, 6, 1⟩
#guard preConsentValidUntil ⟨2026, 6, 1⟩ (some 60) == ⟨2031, 6, 1⟩

-- Art. 20.
#guard retentionUntil ⟨2026, 9, 1⟩ == ⟨2031, 9, 1⟩

-- Arts. 22 and 25: aware Monday 1 June 2026.
#guard takeBackDeadline [] ⟨2026, 6, 1⟩ true none == (⟨2026, 7, 1⟩ : Date).toDays
-- 90 days end on Sunday 30 August 2026, moved to Monday 31 August.
#guard takeBackDeadline [] ⟨2026, 6, 1⟩ false none == (⟨2026, 8, 31⟩ : Date).toDays
#guard takeBackDeadline [] ⟨2026, 6, 1⟩ true (some 60) == (⟨2026, 7, 31⟩ : Date).toDays
#guard !takeBackRequired false true
#guard takeBackRequired false false
#guard illegalTakeBackParty true true false == .notifier
#guard illegalTakeBackParty true false true == .authorityOfDispatch
#guard illegalTakeBackParty false false true == .deemedNotifier
#guard alternativeArrangementAllowed true false true
#guard !alternativeArrangementAllowed true true true
#guard alternativeArrangementAllowed true true false

-- Art. 24.
#guard costBearer (fun _ => true) == .initialNotifier
#guard costBearer (fun b => b == .authorityOfDispatch) == .authorityOfDispatch
#guard costBearer (fun _ => false) == .asAgreed
#guard costsAfterGuarantee 1000000 970000 == 30000
#guard costsAfterGuarantee 900000 970000 == 0

-- Art. 27.
#guard !electronicExchangeRequired ⟨2026, 5, 20⟩
#guard electronicExchangeRequired ⟨2026, 5, 21⟩

-- Arts. 38 and 44(6).
#guard !dispatchMayDecide ⟨2026, 6, 1⟩ ⟨2026, 7, 31⟩ false
#guard dispatchMayDecide ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ false
#guard dispatchMayDecide ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ true

-- Exports: countries and contexts.
def norway : Country := ⟨true, true, true, false⟩
def switzerland : Country := ⟨true, true, true, true⟩
def turkey : Country := ⟨true, false, true, false⟩
def farCountry : Country := ⟨false, false, true, false⟩
def clean : ExportContext :=
  { importProhibited := false, art11Fulfilled := true, esmDoubt := false, annexVPart2 := false,
    notifiedHazardous := false, excluded39_3 := false, onArt41List := false,
    licensedFacility := false, interimOutsideList := false, countryRequiresNotification := false,
    interimThenNonOECD := false, prohibited45_6 := false, trial := false, lab := false,
    takeBack := false }
def listed : ExportContext := { clean with onArt41List := true, licensedFacility := true }
def listedStrict : ExportContext := { listed with countryRequiresNotification := true }
def labCtx : ExportContext := { clean with lab := true }
def takeBackCtx : ExportContext := { clean with takeBack := true }
def doubtful : ExportContext := { clean with esmDoubt := true }

-- Before 21 May 2026: Regulation 1013/2006.
#guard exportProcedure paper .recovery turkey clean ⟨2026, 5, 1⟩ == none
-- Art. 37: disposal only to EFTA Basel Parties.
#guard exportProcedure paper .disposal norway clean ⟨2026, 8, 1⟩ == some .notification
#guard exportProcedure paper .disposal norway doubtful ⟨2026, 8, 1⟩ == some .prohibited
#guard exportProcedure paper .disposal turkey clean ⟨2026, 8, 1⟩ == some .prohibited
#guard exportProcedure paper .disposal turkey takeBackCtx ⟨2026, 8, 1⟩ == some .notification
-- Art. 44: OECD Decision countries.
#guard exportProcedure paper .recovery turkey clean ⟨2026, 8, 1⟩ == some .generalInformation
#guard exportProcedure batteries .recovery turkey clean ⟨2026, 8, 1⟩ == some .notification
#guard exportProcedure pet .recovery turkey clean ⟨2026, 8, 1⟩ == some .notification
#guard exportProcedure msw .recovery switzerland clean ⟨2026, 8, 1⟩ == some .notification
#guard exportProcedure msw .recovery turkey clean ⟨2026, 8, 1⟩ == some .prohibited
#guard exportProcedure sample .recovery turkey labCtx ⟨2026, 8, 1⟩ == some .notification
#guard exportProcedure { sample with kg := 20 } .recovery turkey labCtx ⟨2026, 8, 1⟩ == some .generalInformation
-- Art. 39: hazardous waste to non-OECD Decision countries.
#guard exportProcedure batteries .recovery farCountry clean ⟨2026, 8, 1⟩ == some .prohibited
#guard exportProcedure dirtyScrap .recovery farCountry listed ⟨2027, 8, 1⟩ == some .prohibited
-- Art. 39(1)(d): plastic B3011 from 21 November 2026; before, Art. 40(3)(b) notification.
#guard exportProcedure pet .recovery farCountry clean ⟨2026, 8, 1⟩ == some .notification
#guard exportProcedure pet .recovery farCountry clean ⟨2026, 11, 21⟩ == some .prohibited
-- Art. 40: green waste to non-OECD Decision countries, from 21 May 2027.
#guard exportProcedure paper .recovery farCountry clean ⟨2026, 8, 1⟩ == none
#guard exportProcedure paper .recovery farCountry clean ⟨2027, 5, 21⟩ == some .prohibited
#guard exportProcedure paper .recovery farCountry listed ⟨2027, 5, 21⟩ == some .generalInformation
#guard exportProcedure paper .recovery farCountry listedStrict ⟨2027, 5, 21⟩ == some .notification
#guard exportProcedure { paper with baselAnnexIX := false } .recovery farCountry listed ⟨2027, 5, 21⟩ == some .notification
#guard exportProcedure paper .recovery farCountry { listed with interimOutsideList := true } ⟨2027, 5, 21⟩ == some .prohibited

-- Art. 41.
#guard listAdoptionDeadline == ⟨2026, 11, 21⟩
#guard viewsDeadline ⟨2027, 1, 15⟩ false == ⟨2027, 3, 15⟩
#guard viewsDeadline ⟨2027, 1, 15⟩ true == ⟨2027, 5, 15⟩
#guard removeFromList false true
#guard !removeFromList true true

end EuLaw.Environment.WasteShipments
