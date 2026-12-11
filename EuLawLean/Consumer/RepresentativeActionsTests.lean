import EuLawLean.Consumer.RepresentativeActions

/-!
# Representative Actions Directive 2020/1828: tests

Realistic representative actions run through `EuLaw.Consumer.RepresentativeActions`: the dates
of Arts. 21 to 25, the dated Annex I, designation of a consumer association under Art. 4(3), the
Art. 8(4) consultation, opt-in and opt-out under Art. 9, third-party funding under Art. 10,
settlements, costs and limitation periods. Evaluative findings are stated as assumptions of each
test.
-/

namespace EuLaw.Consumer.RepresentativeActionsTests

open EuLaw.Time EuLaw.Consumer EuLaw.Consumer.RepresentativeActions

/-! ## Dates and regime (Arts. 21, 22, 24 and 25) -/

#guard inForce == ⟨2020, 12, 24⟩
#guard regime ⟨2023, 6, 24⟩ == .dir2009_22
#guard regime ⟨2023, 6, 25⟩ == .dir2020_1828
#guard regime ⟨2026, 12, 11⟩ == .dir2020_1828

/-! ## Annex I by date -/

-- 66 original points plus the Digital Markets Act on the application date.
#guard (annexAt ⟨2023, 6, 25⟩).length == 67
-- The consolidated version of 2 August 2026: 71 entries, numbered up to 70.
#guard (annexAt ⟨2026, 8, 2⟩).length == 71
#guard ((annexAt ⟨2026, 8, 2⟩).map (·.point)).foldl max 0 == 70
-- Two points (68): the Digital Services Act and the AI Act.
#guard ((annexAt ⟨2026, 8, 2⟩).filter (·.point == 68)).length == 2
#guard (annexAt ⟨2026, 8, 1⟩).length == 70
-- Cyber Resilience Act from 11 December 2027; point (44) deleted from 20 September 2028.
#guard (annexAt ⟨2027, 12, 11⟩).length == 72
#guard (annexAt ⟨2028, 9, 20⟩).length == 71
-- Point (8): Directive 2001/95/EC until 12 December 2024, then Regulation (EU) 2023/988.
#guard inAnnex ⟨.directive, 2001, 95⟩ ⟨2024, 12, 12⟩
#guard !inAnnex ⟨.directive, 2001, 95⟩ ⟨2024, 12, 13⟩
#guard inAnnex ⟨.regulation, 2023, 988⟩ ⟨2024, 12, 13⟩
#guard !inAnnex ⟨.regulation, 2023, 988⟩ ⟨2024, 12, 12⟩
-- Point (27): the ecodesign Directive gives way to Regulation (EU) 2024/1781 on 18 July 2024.
#guard inAnnex ⟨.directive, 2009, 125⟩ ⟨2024, 7, 17⟩
#guard inAnnex ⟨.regulation, 2024, 1781⟩ ⟨2024, 7, 18⟩
#guard !inAnnex ⟨.directive, 2009, 125⟩ ⟨2024, 7, 18⟩
-- The AI Act from 2 August 2026, the Data Act from 12 September 2025.
#guard !inAnnex ⟨.regulation, 2024, 1689⟩ ⟨2026, 8, 1⟩
#guard inAnnex ⟨.regulation, 2024, 1689⟩ ⟨2026, 8, 2⟩
#guard inAnnex ⟨.regulation, 2023, 2854⟩ ⟨2025, 9, 12⟩
-- The GDPR (point 56, Meta Platforms Ireland, C-319/20, para. 80) and the ODR Regulation.
#guard inAnnex ⟨.regulation, 2016, 679⟩ ⟨2023, 6, 25⟩
#guard inAnnex ⟨.regulation, 2013, 524⟩ ⟨2028, 9, 19⟩
#guard !inAnnex ⟨.regulation, 2013, 524⟩ ⟨2028, 9, 20⟩
-- The Damages Directive 2014/104/EU is not listed.
#guard !inAnnex ⟨.directive, 2014, 104⟩ ⟨2026, 12, 11⟩

/-! ## Scope (Art. 2(1)) -/

/-- An airline systematically refusing compensation under Regulation (EC) No 261/2004 (Annex I,
    point 13); the refusal policy harms the collective interests of its passengers. -/
def airline : Infringement :=
  { byTrader := true, provision := ⟨.regulation, 2004, 261⟩, infringes := true,
    harmsCollectiveInterests := true }

#guard inScope airline ⟨2024, 4, 2⟩
#guard !inScope airline ⟨2023, 6, 24⟩
-- The practice stopped before the action: still within scope.
#guard inScope { airline with ceased := true } ⟨2024, 4, 2⟩
-- A public authority acting outside any trade is not a trader.
#guard !inScope { airline with byTrader := false } ⟨2024, 4, 2⟩

/-- A cyber-security defect in a connected toy, before and after the Cyber Resilience Act enters
    Annex I. -/
def toy : Infringement :=
  { byTrader := true, provision := ⟨.regulation, 2024, 2847⟩, infringes := true,
    harmsCollectiveInterests := true }

#guard !inScope toy ⟨2027, 12, 10⟩
#guard inScope toy ⟨2027, 12, 11⟩

/-- A standard gym contract term allowing unilateral price increases without a valid reason,
    creating an imbalance contrary to good faith (Directive 93/13/EEC, Annex I, point 2). -/
def priceTerm : UnfairTerms.Term := { imbalance := true, traderCouldExpectAgreement := false }

#guard UnfairTerms.unfair .minimum .b2c priceTerm
#guard inScope (unfairTermInfringement .minimum .b2c priceTerm true) ⟨2025, 1, 15⟩
-- A term negotiated individually in one contract and not in general use is outside.
#guard !inScope (unfairTermInfringement .minimum .b2c priceTerm false) ⟨2025, 1, 15⟩

/-! ## Qualified entities (Arts. 3(6), 3(7) and 4) -/

#guard actionKind "BE" "BE" == .domestic
#guard actionKind "BE" "NL" == .crossBorder

/-- A consumer association whose public activity started on 15 March 2023. -/
def youngAssociation : Entity := { model with activityStart := ⟨2023, 3, 15⟩ }

-- Art. 4(3)(a): 12 months are complete on 15 March 2024.
#guard !meetsArt4_3 youngAssociation ⟨2024, 3, 14⟩
#guard meetsArt4_3 youngAssociation ⟨2024, 3, 15⟩
-- Started on 29 February 2024: the 12 months end on 28 February 2025.
#guard twelveMonthsActivity ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩
#guard !twelveMonthsActivity ⟨2024, 2, 29⟩ ⟨2025, 2, 27⟩
-- Art. 4(3)(d): an association in insolvency proceedings fails.
#guard !meetsArt4_3 { model with insolvencyProceedings := true } ⟨2024, 3, 1⟩
-- Art. 4(3)(e): independence without conflict procedures is not enough.
#guard !meetsArt4_3 { model with conflictProcedures := false } ⟨2024, 3, 1⟩
#guard mustDesignateCrossBorder true model ⟨2024, 3, 1⟩
#guard !mustDesignateCrossBorder false model ⟨2024, 3, 1⟩
-- Art. 4(4) and (5): a lenient national test for domestic actions, unless 4(5) is used.
#guard mayDesignate {} .domestic youngAssociation ⟨2023, 9, 1⟩ true
#guard !mayDesignate { domesticUsesArt4_3 := true } .domestic youngAssociation ⟨2023, 9, 1⟩ true
#guard !mayDesignate {} .crossBorder youngAssociation ⟨2023, 9, 1⟩ true
/-- Art. 4(7): a consumer ombudsman designated as a public body. -/
def ombudsman : Entity := { youngAssociation with publicBody := true }
#guard mayDesignate { designatePublicBodies := true } .crossBorder ombudsman ⟨2023, 9, 1⟩ false
#guard !mayDesignate {} .crossBorder ombudsman ⟨2023, 9, 1⟩ false
#guard adHocAvailable { adHocDesignation := true } .domestic
#guard !adHocAvailable { adHocDesignation := true } .crossBorder

/-! ## Monitoring and standing (Arts. 5 and 6) -/

#guard nextAssessmentDue ⟨2023, 12, 26⟩ == ⟨2028, 12, 26⟩
#guard !retainsStatus { model with nonProfit := false } ⟨2024, 3, 1⟩
#guard crossBorderStanding true true
#guard !crossBorderStanding true false

/-! ## Injunctions and the Art. 8(4) consultation -/

/-- Art. 8(3): no mandate, no proof of loss, no proof of fault. -/
def facts : InjunctionFacts := ⟨false, false, false⟩
#guard injunctionAvailable .provisionalInjunction facts true false
#guard !injunctionAvailable .definitiveInjunction facts true false
#guard injunctionAvailable .definitiveInjunction facts true true

-- Request for consultation received on Monday 3 March 2025: two weeks end on 17 March.
/-- Art. 8(4): a Member State requiring prior consultation. -/
def consulting : NationalOptions := { priorConsultation := true }
#guard consultationLastDay ⟨2025, 3, 3⟩ == Date.toDays ⟨2025, 3, 17⟩
#guard !mayBring consulting .definitiveInjunction (some ⟨2025, 3, 3⟩) false ⟨2025, 3, 17⟩
#guard mayBring consulting .definitiveInjunction (some ⟨2025, 3, 3⟩) false ⟨2025, 3, 18⟩
-- The trader ceased within the two weeks.
#guard !mayBring consulting .definitiveInjunction (some ⟨2025, 3, 3⟩) true ⟨2025, 4, 1⟩
-- No consultation sent.
#guard !mayBring consulting .definitiveInjunction none false ⟨2025, 4, 1⟩
-- A provisional measure and a Member State without the option.
#guard mayBring consulting .provisionalInjunction none false ⟨2025, 3, 4⟩
#guard mayBring {} .definitiveInjunction none false ⟨2025, 3, 4⟩

/-! ## Redress: opt-in and opt-out (Art. 9) -/

/-- A Member State with an opt-out mechanism. -/
def optOutState : NationalOptions := { optOut := true }

-- A silent resident of the forum State is bound; a silent consumer from another State is not.
#guard bound optOutState ⟨true, false, false⟩
#guard !bound optOutState ⟨false, false, false⟩
#guard bound optOutState ⟨false, true, false⟩
#guard !bound optOutState ⟨true, false, true⟩
-- An opt-in State.
#guard !bound {} ⟨true, false, false⟩
#guard bound {} ⟨true, true, false⟩
-- Art. 9(4): same cause against the same trader is barred; another trader is not.
#guard barredByEarlier [⟨"hidden fees 2024", "AirCo"⟩] ⟨"hidden fees 2024", "AirCo"⟩
#guard !barredByEarlier [⟨"hidden fees 2024", "AirCo"⟩] ⟨"hidden fees 2024", "JetCo"⟩

/-! ## Funding (Art. 10) -/

/-- Art. 10(2)(b): a redress action funded by a competitor of the defendant airline. -/
def fundedByRival : Funding := { thirdParty := true, defendantIsCompetitor := true }
#guard !fundingCompliant fundedByRival
#guard fundingResponse fundedByRival true == .changeFunding
#guard fundingResponse fundedByRival false == .rejectStanding
#guard fundingResponse { thirdParty := true } false == .none
#guard fundingCompliant { thirdParty := false, undueInfluence := true }
#guard mustDiscloseFunding .redress true
#guard !mustDiscloseFunding .definitiveInjunction true
#guard consumerMaySueAfterRejection [] ⟨"hidden fees 2024", "AirCo"⟩

/-! ## Settlements, costs and information (Arts. 11 to 13) -/

/-- Art. 11(2): a settlement with no ground for refusal. -/
def fairDeal : Settlement := ⟨false, false, false⟩
#guard settlementOutcome {} fairDeal == .binding
#guard settlementOutcome {} { fairDeal with unenforceable := true } == .actionContinues
#guard settlementOutcome { refuseUnfairSettlements := true } { fairDeal with unfair := true } == .actionContinues
#guard consumerBoundBySettlement {} fairDeal true
#guard !consumerBoundBySettlement { settlementOptOut := true } fairDeal true
#guard payer .qualifiedEntity == .trader
#guard !consumerPaysCosts true false
#guard consumerPaysCosts true true
#guard traderMustInform {} true false false
#guard !traderMustInform {} true true false
#guard !traderMustInform { informOnlyOnRequest := true } true false false

/-! ## Limitation periods (Arts. 16 and 22(3)) -/

#guard !art16Required true ⟨2023, 1, 10⟩
#guard art16Required true ⟨2023, 7, 1⟩
#guard !art16Required false ⟨2023, 7, 1⟩

-- A three-year (1095-day) period starting on day 0; the action runs from day 900 to day 1500.
#guard expiryDay .suspension 0 1095 900 1500 == 1695
#guard expiryDay .interruption 0 1095 900 1500 == 2595
-- An action brought after expiry does not revive the claim.
#guard expiryDay .suspension 0 1095 1200 1500 == 1095

end EuLaw.Consumer.RepresentativeActionsTests
