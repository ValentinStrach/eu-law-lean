import EuLawLean.CriminalProcedure.NonCashFraud

/-!
# Directive (EU) 2019/713: tests

Worked cases for `NonCashFraud.lean`. The cases are invented and typical of the Directive: a
skimming gang at cash machines, a phishing campaign harvesting card data sold on a forum, a
bank employee misusing a client's credentials, a payment-redirection attack on a company's
accounting system, and a seller of skimming devices.
-/

namespace EuLaw.CriminalProcedure.NonCashFraudTests

open EuLaw.Time EuLaw.CriminalProcedure.NonCashFraud
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis)

/-! ## Dates, addressees and replacement (Arts. 18 to 22) -/

-- Art. 22: published 10 May 2019, in force 30 May 2019.
#guard entryIntoForce == ⟨2019, 5, 30⟩
#guard monitoringProgrammeDue == ⟨2019, 8, 31⟩
#guard transpositionDeadline == ⟨2021, 5, 31⟩
#guard complianceReportDue == ⟨2023, 5, 31⟩
#guard evaluationReportDue == ⟨2026, 5, 31⟩
-- Recitals 38 and 39: Denmark and Ireland not bound; Framework Decision 2001/413 still binds them.
#guard !bound .ireland
#guard !bound .denmark
#guard bound .otherMemberState
#guard applicableInstrument .ireland == .frameworkDecision2001_413
#guard referenceToFrameworkDecisionMeans .otherMemberState == .directive2019_713

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): a bank card: protected by chip and PIN, not legal tender, enables payments, corporeal. -/
def card : InstrumentFacts := ⟨true, false, true, true⟩
/-- Art. 2(a): card number, expiry date and CVV: non-corporeal record enabling online payments. -/
def cardData : InstrumentFacts := ⟨true, false, true, false⟩
/-- Art. 2(a) and recital 8: a payment app downloaded without the user's credentials (recital 8). -/
def bareApp : InstrumentFacts := ⟨true, false, false, false⟩
/-- Art. 2(a): a euro banknote, legal tender. -/
def banknote : InstrumentFacts := ⟨true, true, true, true⟩

#guard card.isNonCash
#guard cardData.isNonCash
#guard !bareApp.isNonCash
#guard !banknote.isNonCash

/-- Art. 2(d): a bitcoin-like token, a virtual currency. -/
def token : ValueFacts := ⟨true, false, false, true, true⟩
/-- Art. 2(d): a digital euro issued by the central bank (recital 10). -/
def digitalEuro : ValueFacts := ⟨true, true, true, true, true⟩
#guard token.isVirtualCurrency
#guard !digitalEuro.isVirtualCurrency
#guard isDigitalMeansOfExchange false token
#guard isDigitalMeansOfExchange true digitalEuro

/-! ## Arts. 3 and 4: a skimming gang -/

/-- Art. 3(b): using cloned cards at an ATM. -/
def atmCashOut : UseFacts := ⟨card, .counterfeitOrFalsified, true, true⟩
#guard atmCashOut.offence == some .fraudulentUseCounterfeit
/-- Art. 3(a): paying with a stolen card. -/
def stolenCardPurchase : UseFacts := ⟨card, .stolen, true, true⟩
#guard stolenCardPurchase.offence == some .fraudulentUseStolen
/-- Recital 13: the holder paying with her own card commits nothing. -/
def ownCard : UseFacts := ⟨card, .lawful, true, true⟩
#guard ownCard.offence == none

/-- Art. 4(a): a pickpocket stealing a card. -/
def pickpocket : CorporealFacts := ⟨.theftOrAppropriation, card, .lawful, true, false, false⟩
/-- Art. 4(b): a member of the gang cloning cards. -/
def cloner : CorporealFacts := ⟨.counterfeitingOrFalsification, card, .lawful, true, true, false⟩
/-- Art. 4(c): a mule carrying cloned cards. -/
def mule : CorporealFacts := ⟨.possession, card, .counterfeitOrFalsified, true, false, true⟩
/-- Art. 4(d): a buyer of stolen cards. -/
def buyer : CorporealFacts := ⟨.procurement, card, .stolen, true, false, true⟩
#guard pickpocket.offence == some .theftCorporeal
#guard cloner.offence == some .counterfeitingCorporeal
#guard mule.offence == some .possessionCorporeal
#guard buyer.offence == some .procurementCorporeal
/-- Possession without intent of fraudulent use is outside Art. 4(c). -/
def finder : CorporealFacts := ⟨.possession, card, .stolen, true, false, false⟩
#guard finder.offence == none
/-- Card data is not corporeal: outside Art. 4. -/
def dataAsCorporeal : CorporealFacts := ⟨.possession, cardData, .stolen, true, false, true⟩
#guard dataAsCorporeal.offence == none

/-! ## Art. 5: phishing and a forum selling card data -/

/-- Art. 5(a): data obtained through illegal access and interception (Directive 2013/40/EU). -/
def phisher : NonCorporealFacts :=
  ⟨.obtainment, cardData, .unlawfullyObtained, true, false, false, [.illegalAccess, .interception],
    false, false⟩
#guard phisher.offence == some .obtainmentNonCorporeal
/-- Art. 5(a): obtainment by social engineering alone is outside the mandatory core. -/
def talker : NonCorporealFacts :=
  ⟨.obtainment, cardData, .unlawfullyObtained, true, false, false, [], false, false⟩
#guard talker.offence == none
/-- Art. 5(a) and recital 15: a bank employee entrusted with credentials and misusing them. -/
def employee : NonCorporealFacts :=
  ⟨.misappropriation, cardData, .lawful, true, false, false, [], true, false⟩
#guard employee.offence == some .obtainmentNonCorporeal
/-- Art. 5(c): holding a dump of card data knowing its origin. -/
def holder : NonCorporealFacts :=
  ⟨.holding, cardData, .unlawfullyObtained, true, false, true, [], false, true⟩
#guard holder.offence == some .holdingNonCorporeal
/-- Art. 5(d): buying the dump on a forum, and selling it. -/
def forumBuyer : NonCorporealFacts :=
  ⟨.procurement, cardData, .unlawfullyObtained, true, false, true, [], false, false⟩
/-- Art. 5(d): the seller of the dump on the forum. -/
def forumSeller : NonCorporealFacts :=
  ⟨.supply, cardData, .unlawfullyObtained, true, false, true, [], false, false⟩
#guard forumBuyer.offence == some .procurementNonCorporeal
#guard forumSeller.offence == some .supplyNonCorporeal
#guard Offence.supplyNonCorporeal.cite == "Art. 5(d)"

/-! ## Arts. 6 and 7: payment redirection and skimming devices -/

/-- Art. 6(b): altering the IBAN in a company's accounting system to divert a payment. -/
def ibanSwap : SystemFraudFacts := ⟨true, true, true, [.dataManipulation], true, true⟩
#guard ibanSwap.isOffence
/-- Art. 6: authorised change by the IT department, no offence. -/
def authorisedChange : SystemFraudFacts := ⟨true, true, true, [.dataManipulation], false, true⟩
#guard !authorisedChange.isOffence
#guard Offence.informationSystemFraud.cite == "Art. 6"

/-- Art. 7: selling skimming devices designed for counterfeiting cards (Art. 4(b)). -/
def skimmerShop : ToolFacts := ⟨.sale, true, [.counterfeitingCorporeal], true⟩
#guard skimmerShop.isOffence
/-- Art. 7: a card reader sold for legitimate use is not designed for an offence. -/
def posTerminal : ToolFacts := ⟨.sale, false, [], false⟩
#guard !posTerminal.isOffence
/-- Art. 7: mere possession of a skimmer is not listed. -/
def skimmerOwner : ToolFacts := ⟨.possession, true, [.counterfeitingCorporeal], true⟩
#guard !skimmerOwner.isOffence

/-! ## Arts. 8 and 9: attempt and penalties -/

#guard modeRequired .fraudulentUseCounterfeit .attempt
#guard !modeRequired .possessionCorporeal .attempt
#guard modeRequired .procurementCorporeal .attempt
#guard !modeRequired .tools .attempt
#guard modeRequired .tools .aidingAndAbetting

-- Art. 9(2) to (6): floors in months.
#guard floorOf .fraudulentUseStolen false == 24
#guard floorOf .holdingNonCorporeal false == 12
#guard floorOf .informationSystemFraud false == 36
#guard floorOf .tools false == 24
#guard floorOf .holdingNonCorporeal true == 60
#guard floorOf .tools true == 24
/-- A national maximum of 3 years for Art. 6 complies; 2 years does not. -/
def ibanCase : PenaltyCase := ⟨.informationSystemFraud, .perpetration, false⟩
#guard maximumCompliant ibanCase 36
#guard !maximumCompliant ibanCase 24
/-- Art. 9(6): skimming gang as a criminal organisation: 4 years is not enough, 5 years is. -/
def gangCase : PenaltyCase := ⟨.counterfeitingCorporeal, .perpetration, true⟩
#guard !maximumCompliant gangCase 48
#guard maximumCompliant gangCase 60
-- An attempt has no numeric floor in Art. 9(2) to (6).
#guard maximumCompliant ⟨.informationSystemFraud, .attempt, false⟩ 6

/-! ## Arts. 10 and 11: legal persons -/

/-- Art. 10(2): a payment processor whose manager let staff sell card data for the company's benefit. -/
def processor : LegalPersonFacts :=
  ⟨.withLegalPersonality, .supplyNonCorporeal, .perpetration, true, none, true⟩
#guard liabilityBasis processor == some .lackOfSupervision
/-- Art. 10(1)(b): the same sale decided by a director. -/
def directorCase : LegalPersonFacts :=
  ⟨.withLegalPersonality, .supplyNonCorporeal, .perpetration, true, some .decisions, false⟩
#guard liabilityBasis directorCase == some .leadingPosition
/-- Arts. 8(2) and 10: attempted supply is not punishable, so no liability for it. -/
def attemptedSupply : LegalPersonFacts :=
  ⟨.withLegalPersonality, .supplyNonCorporeal, .attempt, true, some .decisions, false⟩
#guard liabilityBasis attemptedSupply == none
#guard art11Compliant .lackOfSupervision [.fine, .exclusionFromPublicFunding] true
#guard !art11Compliant .leadingPosition [.windingUp, .closure] true

/-! ## Art. 12: jurisdiction -/

/-- Art. 12(2): a French national in Spain using a server in Brazil, seen from Spain. -/
def spainView : JurisdictionFacts := ⟨true, false, false, false, false, false⟩
/-- Art. 12(1)(b): the view of France, Member State of nationality. -/
def franceView : JurisdictionFacts := ⟨false, false, true, false, false, false⟩
#guard jurisdictionMandatory spainView
#guard jurisdictionMandatory franceView
/-- Art. 12(3)(c): Italy, where the defrauded company is established: optional and notified. -/
def italyView : JurisdictionFacts := ⟨false, false, false, false, false, true⟩
#guard !jurisdictionMandatory italyView
#guard informCommission italyView true
#guard italyView.art12_3Listed

/-! ## Arts. 14 to 18 -/

-- Art. 14(1): urgent request received at minute 600 (10:00 on day 0).
#guard urgentReplyDue 600 == 1140
#guard replyCompliant 600 ⟨1000, true, true⟩
#guard !replyCompliant 600 ⟨1000, true, false⟩
#guard replyCompliant 600 ⟨1000, false, false⟩
#guard !replyCompliant 600 ⟨1140, true, true⟩
#guard (ContactPointDuties.mk true true true).compliant
#guard !(ReportingDuties.mk true false).compliant
-- Art. 16: identity misuse victims, and legal person victims.
#guard art16_1Owed .naturalPerson true true
#guard !art16_1Owed .legalPerson true false
#guard art16_3Owed .legalPerson
#guard !art16_3Owed .naturalPerson
#guard (LegalPersonVictimInfo.mk true true true true true).compliant
-- Art. 18(3).
#guard countsInRegisteredOffences .tools .incitement
#guard !countsInProsecutions .tools .incitement
#guard (Statistics.mk true true true true true).compliant

end EuLaw.CriminalProcedure.NonCashFraudTests
