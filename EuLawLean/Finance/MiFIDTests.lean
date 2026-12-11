import EuLawLean.Finance.MiFID

/-!
# Tests for MiFID II (Directive 2014/65/EU)

Realistic cases: the scope exemptions of an energy group, a proprietary trading firm and a
corporate treasury; an optional national exemption for a tied investment intermediary; a
robo-adviser's authorisation and its six-month decision period; client categorisation of
companies, individuals and municipalities; execution-only on an online brokerage; inducements
of independent and non-independent advisers; position limits on gas, oil and wheat contracts;
passporting by services and by branch.
-/

namespace EuLaw.Finance.MiFID.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Finance.MiFID

/-! ## Dates -/

#guard applies ⟨2026, 12, 11⟩
#guard !applies ⟨2017, 12, 31⟩
#guard applies ⟨2018, 1, 3⟩

/-! ## Annex I -/

#guard allInvestmentServices.length == 9
#guard allAncillaryServices.length == 7
#guard allInstruments.length == 11
-- MiCA merges A(6) and A(7): both services are behind its class.
#guard ofMiCA .a6a7UnderwritingPlacing == [.a .underwritingFirmCommitment, .a .placingWithoutFirmCommitment]
#guard ofMiCA .none == []
-- Art. 4(1)(1): a natural person is not an investment firm.
#guard isInvestmentFirm true true [.investmentAdvice]
#guard !isInvestmentFirm false true [.investmentAdvice]

/-! ## Art. 2: exemptions -/

-- An energy group's trading arm: own-account dealing in power futures, ancillary, no HFT.
def energyTrader : CommodityAncillary :=
  { dealsOwnAccount := true, executesClientOrders := false, providesServices := false,
    onlyMainBusinessCounterparties := false, ancillary := true, financialGroup := false,
    highFrequency := false, reportsOnRequest := true }
#guard (Exemption.commodityAncillary energyTrader).applies
#guard !(Exemption.commodityAncillary { energyTrader with highFrequency := true }).applies
#guard !(Exemption.commodityAncillary { energyTrader with ancillary := false }).applies
-- Hedging services offered to customers of the main business keep the exemption.
#guard (Exemption.commodityAncillary { energyTrader with providesServices := true, onlyMainBusinessCounterparties := true }).applies
#guard !(Exemption.commodityAncillary { energyTrader with providesServices := true }).applies

-- A proprietary trading firm that is a member of an MTF: not exempt under point (d).
def propFirm : OwnAccountDealer :=
  { otherServices := false, marketMaker := false, venueMember := true,
    nonFinancialRiskReducing := false, highFrequency := false, executesClientOrders := false }
#guard !(Exemption.ownAccount propFirm).applies
-- A corporate treasury that trades on a venue only to reduce its risks: exempt.
#guard (Exemption.ownAccount { propFirm with nonFinancialRiskReducing := true }).applies
-- A market maker never benefits from point (d).
#guard !(Exemption.ownAccount { propFirm with venueMember := false, marketMaker := true }).applies

-- An airline subject to the ETS buying allowances for its own compliance.
#guard (Exemption.etsOperator ⟨false, false, false⟩).applies
#guard !(Exemption.etsOperator ⟨true, false, false⟩).applies

-- A tax adviser giving incidental investment advice, not separately charged: point (k).
#guard outOfScope [.incidentalAdvice false]
#guard !outOfScope [.incidentalAdvice true]
-- A TSO running a secondary market in transmission rights is not exempt for it (point (n)).
#guard !outOfScope [.tso true true]
#guard outOfScope [.tso true false]
#guard outOfScope [.crowdfunding]
#guard outOfScope [.insurance true]
#guard !outOfScope [.insurance false]
#guard !outOfScope []

-- Art. 2(4) indicator: EUR 2.5 billion of OTC notional is below the threshold; EUR 3 billion is not.
#guard (AncillaryElements.mk 250000000000 false false).indicator
#guard !(AncillaryElements.mk 300000000000 false false).indicator
#guard (AncillaryElements.mk 900000000000 true false).indicator

/-! ## Art. 3 and authorisation -/

-- A national investment intermediary: advice and transmission of orders in funds to banks only.
def intermediary : OptionalExemption :=
  { optionExercised := true, nationallyRegulated := true, holdsClientAssets := false,
    onlyRtoOrAdvice := true, transmitsOnlyToEligible := true, localEnergyHedging := false,
    etsHedging := false }
#guard intermediary.applies
#guard !{ intermediary with holdsClientAssets := true }.applies
#guard !{ intermediary with optionExercised := false }.applies
#guard !requiresAuthorisation true [] intermediary
#guard requiresAuthorisation true [] { intermediary with optionExercised := false }
#guard !requiresAuthorisation true [.collectiveInvestment] { intermediary with optionExercised := false }

-- A robo-adviser applying for advice and portfolio management with EUR 75 000 of capital,
-- against a requirement (IFD Art. 9) taken as EUR 75 000.
def roboApplication : Application :=
  { services := [.investmentAdvice, .portfolioManagement], ancillary := [.safekeeping],
    initialCapital := 7500000, requiredInitialCapital := 7500000, otherRequirementsMet := true }
#guard roboApplication.grantable
#guard !{ roboApplication with initialCapital := 7499999 }.grantable
#guard !{ roboApplication with services := [] }.grantable
#guard !{ roboApplication with otherRequirementsMet := false }.grantable

-- Art. 7(3): complete application on 15 March 2026; decision by Tuesday 15 September 2026.
#guard decisionTimely [] ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩
#guard !decisionTimely [] ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩
-- Six months from 10 April 2026 end on Saturday 10 October: extended to Monday 12 October.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 4, 10⟩) == ⟨2026, 10, 12⟩
#guard !decisionTimely [] ⟨2026, 4, 10⟩ ⟨2026, 10, 13⟩

/-! ## Annex II: client categories -/

-- A mid-cap with EUR 25 m balance sheet, EUR 30 m turnover, EUR 3 m own funds: large (two of three).
#guard (Undertaking.mk 2500000000 3000000000 300000000).large
-- A start-up with only a EUR 25 m balance sheet: not large.
#guard !(Undertaking.mk 2500000000 1000000000 100000000).large
-- Exactly at the thresholds: "meeting" them suffices.
#guard (Undertaking.mk 2000000000 4000000000 0).large
#guard (PerSe.regulated .creditInstitution).qualifies
#guard !(PerSe.largeUndertaking ⟨0, 0, 0⟩).qualifies

def fullProcedure : OptUpProcedure := ⟨true, true, true, true, true⟩

-- A former bond trader (three years at a bank) with a EUR 600 000 portfolio.
def exTrader : OptUpProfile := ⟨0, 0, 0, 0, 60000000, 36⟩
#guard exTrader.criteriaMet == 2
#guard mayTreatAsProfessional .standard exTrader fullProcedure
#guard !mayTreatAsProfessional .standard exTrader { fullProcedure with separateAcknowledgement := false }
#guard !mayTreatAsProfessional .standard exTrader { fullProcedure with adequateAssessment := false }
-- Exactly EUR 500 000 does not "exceed" the threshold; eleven months are not a year.
#guard !mayTreatAsProfessional .standard ⟨0, 0, 0, 0, 50000000, 36⟩ fullProcedure
#guard !mayTreatAsProfessional .standard ⟨0, 0, 0, 0, 60000000, 11⟩ fullProcedure
-- An active day trader: 40 trades in one quarter and none after averages 10 per quarter.
#guard mayTreatAsProfessional .standard ⟨40, 0, 0, 0, 60000000, 0⟩ fullProcedure
#guard !mayTreatAsProfessional .standard ⟨9, 10, 10, 10, 60000000, 0⟩ fullProcedure
-- A wealthy heir with EUR 10 m and no experience: one criterion only.
#guard !mayTreatAsProfessional .standard ⟨0, 0, 0, 0, 1000000000, 0⟩ fullProcedure
-- A municipality under alternative national criteria, and under additional ones.
#guard mayTreatAsProfessional (.alternative true) ⟨0, 0, 0, 0, 0, 0⟩ fullProcedure
#guard !mayTreatAsProfessional (.additional true) ⟨0, 0, 0, 0, 0, 0⟩ fullProcedure
#guard mayTreatAsProfessional (.additional true) exTrader fullProcedure

-- A bank is professional; a pension fund that signed an opt-down agreement is retail.
#guard (ClientFacts.mk true false false).professional
#guard (ClientFacts.mk true true false).retail
#guard (ClientFacts.mk false false true).professional
#guard (ClientFacts.mk false false false).retail

/-! ## Art. 25 and Art. 30: suitability, appropriateness, execution-only -/

-- A retail client buys listed shares on an online broker at its own initiative.
def listedShareOrder : ExecutionOnly :=
  { instrument := .share true false false, clientInitiative := true, clientWarned := true,
    conflictsComplied := true, newCredit := false }
#guard requiredAssessment .execution listedShareOrder == .none
#guard requiredAssessment .receptionTransmission listedShareOrder == .none
-- The same share promoted by the broker: appropriateness.
#guard requiredAssessment .execution { listedShareOrder with clientInitiative := false } == .appropriateness
-- A share embedding a derivative, a structured UCITS, a CFD: appropriateness.
#guard requiredAssessment .execution { listedShareOrder with instrument := .share true false true } == .appropriateness
#guard requiredAssessment .execution { listedShareOrder with instrument := .ucits true } == .appropriateness
#guard requiredAssessment .execution { listedShareOrder with instrument := .ucits false } == .none
#guard requiredAssessment .execution { listedShareOrder with instrument := .complex } == .appropriateness
-- Margin lending on the order: no execution-only.
#guard requiredAssessment .execution { listedShareOrder with newCredit := true } == .appropriateness
-- Advice and portfolio management: suitability; dealing on own account: appropriateness.
#guard requiredAssessment .investmentAdvice listedShareOrder == .suitability
#guard requiredAssessment .dealingOwnAccount listedShareOrder == .appropriateness
-- A bank trading with another bank: eligible counterparty, no Art. 25 assessment.
def bankEcp : EcpFacts := ⟨true, false, false, false⟩
#guard assessmentFor bankEcp .dealingOwnAccount { listedShareOrder with instrument := .complex } == .none
#guard assessmentFor { bankEcp with requestedClientTreatment := true } .dealingOwnAccount listedShareOrder == .appropriateness
-- A large corporate under national rules needs its express confirmation.
#guard !(EcpFacts.mk false true false false).eligible
#guard (EcpFacts.mk false true true false).eligible
-- Advice to an eligible counterparty is outside Art. 30(1).
#guard assessmentFor bankEcp .investmentAdvice listedShareOrder == .suitability

/-! ## Art. 24: inducements -/

#guard regimeFor .investmentAdvice true == .independentAdvice
#guard regimeFor .investmentAdvice false == .general
#guard regimeFor .portfolioManagement false == .portfolioManagement
#guard regimeFor .execution true == .general

-- A fund distributor's trail commission, disclosed and funding ongoing advice.
def trail : Benefit :=
  { thirdParty := true, monetary := true, minor := false, disclosed := true,
    enhancesQuality := true, impairsBestInterest := false, enablingPayment := false,
    retained := true }
#guard compliant .general trail
#guard !compliant .independentAdvice trail
#guard !compliant .portfolioManagement trail
-- Passed on to the client in full: compliant even for independent advice.
#guard compliant .independentAdvice { trail with retained := false }
-- Undisclosed or harmful commission under the general regime.
#guard !compliant .general { trail with disclosed := false }
#guard !compliant .general { trail with impairsBestInterest := true }
-- A disclosed seminar on a fund range (minor non-monetary benefit).
def seminar : Benefit := { trail with monetary := false, minor := true }
#guard compliant .independentAdvice seminar
#guard !compliant .independentAdvice { seminar with disclosed := false }
-- Fees paid by the client itself are not inducements.
#guard compliant .independentAdvice { trail with thirdParty := false }
-- Custody and settlement fees under the general regime.
#guard compliant .general { trail with enhancesQuality := false, disclosed := false, enablingPayment := true }

/-! ## Art. 57: position limits -/

-- A gas futures contract with 400 000 lots average open interest: critical or significant.
def gasFuture : CommodityContract := ⟨false, true, 400000⟩
#guard limitsApply gasFuture
-- An oil contract with 250 000 lots: no position limit.
#guard !limitsApply ⟨false, true, 250000⟩
#guard limitsApply ⟨false, true, 300000⟩
-- A milling wheat future with 50 000 lots: agricultural, always limited.
#guard limitsApply ⟨true, true, 50000⟩
-- An agricultural contract not traded on any venue.
#guard !limitsApply ⟨true, false, 50000⟩
-- A trader with 12 000 lots against a 10 000 lot limit breaches; hedges are not counted.
#guard breach gasFuture 10000 [⟨12000, none⟩]
#guard !breach gasFuture 10000 [⟨50000, some .nonFinancialHedge⟩, ⟨9000, none⟩]
#guard breach gasFuture 10000 [⟨5000, some .liquidityProvision⟩, ⟨6000, none⟩, ⟨5000, none⟩]
#guard !breach ⟨false, true, 250000⟩ 10000 [⟨12000, none⟩]
-- ESMA's opinion on limits notified on 1 June 2026 is due by Monday 3 August 2026.
#guard Date.ofDays (esmaOpinionDeadline [] ⟨2026, 6, 1⟩) == ⟨2026, 8, 3⟩

/-! ## Arts. 34 and 35: passporting -/

#guard passportable roboApplication false ⟨[.investmentAdvice], [.safekeeping]⟩
#guard !passportable roboApplication false ⟨[.execution], []⟩
#guard !passportable roboApplication false ⟨[], [.safekeeping]⟩
#guard !passportable roboApplication true ⟨[.investmentAdvice], []⟩

-- Notification received on 15 January 2027: forwarded by Monday 15 February 2027.
#guard Date.ofDays (art34ForwardDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 2, 15⟩
-- Branch information received on 15 January 2027: three months, to 15 April 2027 (Thursday).
#guard Date.ofDays (art35CommunicationDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 4, 15⟩
-- Change notice on 31 January for a change on 28 February: one month (end of month).
#guard changeNoticeTimely ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩
#guard !changeNoticeTimely ⟨2026, 2, 1⟩ ⟨2026, 2, 28⟩

-- Branch: transmission on 2 March 2026; two months end on Saturday 2 May, extended to 4 May.
#guard !branchMayCommence [] ⟨2026, 3, 2⟩ none ⟨2026, 5, 4⟩
#guard branchMayCommence [] ⟨2026, 3, 2⟩ none ⟨2026, 5, 5⟩
-- The host authority answered on 10 April: the branch may start then.
#guard branchMayCommence [] ⟨2026, 3, 2⟩ (some ⟨2026, 4, 10⟩) ⟨2026, 4, 10⟩
#guard !branchMayCommence [] ⟨2026, 3, 2⟩ (some ⟨2026, 4, 10⟩) ⟨2026, 4, 9⟩

end EuLaw.Finance.MiFID.Tests
