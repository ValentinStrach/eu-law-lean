import EuLawLean.CriminalProcedure.EuroCounterfeiting

/-!
# Directive 2014/62/EU: tests

Worked cases for `EuroCounterfeiting.lean`. The cases are invented and typical of the Directive:
a print shop producing counterfeit EUR 50 notes, a courier bringing them across a border, a shop
assistant passing on a note she received in good faith, a supplier of hologram foils, a mint
employee striking extra coins at night, the protection of a new note series before its issue,
the jurisdiction of euro-area and other Member States, and the transmission of seized notes and
coins to the analysis centres.
-/

namespace EuLaw.CriminalProcedure.EuroCounterfeitingTests

open EuLaw.Time EuLaw.CriminalProcedure.EuroCounterfeiting
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis)

/-! ## Dates, Member States bound and replacement (Arts. 12 to 15) -/

-- Art. 15: published 21 May 2014, in force 22 May 2014.
#guard entryIntoForce == ⟨2014, 5, 22⟩
#guard transpositionDeadline == ⟨2016, 5, 23⟩
#guard commissionReportDue == ⟨2019, 5, 23⟩
-- Recitals on Protocols No 21 and 22: Ireland bound, Denmark not.
#guard (State.participating .ireland).bound
#guard !State.denmark.bound
#guard State.otherNonParticipating.bound
-- Art. 13: the Framework Decision still governs Denmark.
#guard applicableInstrument .denmark == .frameworkDecision2000_383
#guard referenceToFrameworkDecisionMeans (.participating .italy) == .directive2014_62

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): EUR 50 notes in circulation. -/
def eur50 : CurrencyFacts := ⟨.note, true, false, true⟩
/-- Art. 2(a): US dollar notes, legally in circulation in the United States. -/
def usd100 : CurrencyFacts := ⟨.note, true, false, false⟩
/-- Art. 3(3): a new euro note series designated for circulation but not yet issued. -/
def newSeries : CurrencyFacts := ⟨.note, false, true, true⟩
/-- Art. 2(a): Deutsche Mark notes, no longer legal tender and not designated for circulation. -/
def deutscheMark : CurrencyFacts := ⟨.note, false, false, false⟩
/-- Art. 2(a): a gift card is not a note or coin. -/
def giftCard : CurrencyFacts := ⟨.other, true, false, false⟩

#guard eur50.isCurrency
#guard usd100.isCurrency
#guard !newSeries.isCurrency && newSeries.protected
#guard !deutscheMark.protected
#guard !giftCard.protected
-- Art. 2(b): a central bank exercising State authority is not a legal person.
#guard !Entity.stateOrPublicAuthority.isLegalPerson

/-! ## Offences (Art. 3) -/

/-- Art. 3(1)(a): an offset print shop producing fake EUR 50 notes. -/
def printShop : ConductFacts := ⟨.makingOrAltering, eur50, false, true, true, false, false⟩
#guard printShop.offence == some ⟨.a, false, false⟩
#guard (printShop.offence.map Offence.cite) == some "Art. 3(1)(a)"

/-- Art. 3(1)(c): a courier importing a parcel of fake notes, knowing what they are, for sale to
    distributors. -/
def courier : ConductFacts :=
  ⟨.trafficking .import, eur50, false, true, false, true, true⟩
#guard courier.offence == some ⟨.c, false, false⟩
/-- Art. 3(1)(c): a parcel carrier who does not know the content commits no offence. -/
def innocentCarrier : ConductFacts :=
  ⟨.trafficking .transport, eur50, false, true, false, true, false⟩
#guard innocentCarrier.offence == none

/-- Art. 3(1)(b): a shop assistant knowingly paying with a fake note she received as change. -/
def shopAssistant : ConductFacts := ⟨.uttering, eur50, false, true, true, false, true⟩
#guard shopAssistant.offence == some ⟨.b, false, false⟩

/-- Art. 3(1)(d)(ii): a supplier of hologram foils for euro notes. -/
def hologramSupplier : ConductFacts :=
  ⟨.means .making .securityFeatures, eur50, false, true, true, false, false⟩
#guard hologramSupplier.offence == some ⟨.d, false, false⟩
/-- Art. 3(1)(d): owning an ordinary inkjet printer is not covered. -/
def printerOwner : ConductFacts :=
  ⟨.means .possession .generalPurpose, eur50, false, true, true, false, false⟩
#guard printerOwner.offence == none

/-- Art. 3(2): a mint employee striking two-euro coins at night beyond the authorised quota. -/
def mintEmployee : ConductFacts :=
  ⟨.makingOrAltering, ⟨.coin, true, false, true⟩, true, true, true, false, false⟩
#guard mintEmployee.offence == some ⟨.a, true, false⟩
#guard (mintEmployee.offence.map Offence.cite) == some "Art. 3(2) and 3(1)(a)"

/-- Art. 3(3): a forger imitating the new series before its issue. -/
def earlyForger : ConductFacts :=
  ⟨.makingOrAltering, newSeries, false, true, true, false, false⟩
#guard earlyForger.offence == some ⟨.a, false, true⟩

/-- Art. 3(1)(a): counterfeiting US dollars is covered too (other currencies). -/
def dollarForger : ConductFacts := ⟨.makingOrAltering, usd100, false, true, true, false, false⟩
#guard dollarForger.offence == some ⟨.a, false, false⟩

/-- Art. 3: imitating Deutsche Mark notes for a film is not an offence (not currency). -/
def filmProps : ConductFacts :=
  ⟨.makingOrAltering, deutscheMark, false, true, true, false, false⟩
#guard filmProps.offence == none

/-! ## Incitement, aiding and abetting and attempt (Art. 4) -/

#guard modeRequired ⟨.a, false, false⟩ .attempt
#guard modeRequired ⟨.c, false, false⟩ .attempt
#guard modeRequired ⟨.b, true, false⟩ .attempt
#guard !modeRequired ⟨.d, false, false⟩ .attempt
#guard !modeRequired ⟨.d, false, true⟩ .attempt
#guard modeRequired ⟨.d, false, false⟩ .aidingAbetting

/-! ## Sanctions for natural persons (Art. 5) -/

-- Art. 5(3): print shop: at least eight years; a seven-year maximum fails, 12 years complies.
#guard requirement ⟨⟨.a, false, false⟩, .perpetration, false⟩ == .minMaximumMonths 96
#guard !maximumCompliant ⟨⟨.a, false, false⟩, .perpetration, false⟩ 84
#guard maximumCompliant ⟨⟨.a, false, false⟩, .perpetration, false⟩ 144
-- Art. 5(4): courier: at least five years.
#guard requirement ⟨⟨.c, false, false⟩, .perpetration, false⟩ == .minMaximumMonths 60
#guard !maximumCompliant ⟨⟨.c, false, false⟩, .perpetration, false⟩ 36
-- Art. 5(5): the shop assistant who received the note in good faith: a fine may suffice.
#guard maximumCompliant ⟨⟨.b, false, false⟩, .perpetration, true⟩ 0
#guard !maximumCompliant ⟨⟨.b, false, false⟩, .perpetration, false⟩ 0
-- Art. 5(2): hologram supplier and mint employee: imprisonment must be available.
#guard requirement ⟨⟨.d, false, false⟩, .perpetration, false⟩ == .imprisonment
#guard maximumCompliant ⟨⟨.d, false, false⟩, .perpetration, false⟩ 6
#guard requirement ⟨⟨.a, true, false⟩, .perpetration, false⟩ == .imprisonment
-- Art. 5(3) with Art. 3(3): the early forger.
#guard requirement ⟨⟨.a, false, true⟩, .perpetration, false⟩ == .minMaximumMonths 96
-- Arts. 4 and 5(1): the attempt to print notes is under Art. 5(1) only.
#guard requirement ⟨⟨.a, false, false⟩, .attempt, false⟩ == .effectiveOnly
#guard art5_1Compliant ⟨.d, false, false⟩ .attempt false
#guard !art5_1Compliant ⟨.a, false, false⟩ .attempt false

/-! ## Legal persons (Arts. 6 and 7) -/

/-- Art. 6(1)(b): a printing company whose managing director ordered the print run. -/
def printingCompany : LegalPersonFacts :=
  ⟨.withLegalPersonality, ⟨.a, false, false⟩, .perpetration, true, some .decisions, false⟩
#guard liabilityBasis printingCompany == some .leadingPosition
/-- Art. 6(2): a security-printing firm whose foreman sold foils, unsupervised. -/
def foilFirm : LegalPersonFacts :=
  ⟨.withLegalPersonality, ⟨.d, false, false⟩, .perpetration, true, none, true⟩
#guard liabilityBasis foilFirm == some .lackOfSupervision
/-- Art. 2(b): a national central bank exceeding its quota is not liable as a legal person. -/
def centralBank : LegalPersonFacts :=
  ⟨.stateOrPublicAuthority, ⟨.a, true, false⟩, .perpetration, true, some .control, false⟩
#guard liabilityBasis centralBank == none
-- Art. 6(1): the foreman acted for himself, not for the firm.
#guard liabilityBasis { foilFirm with forBenefit := false } == none
-- Art. 6(3): the managing director remains prosecutable.
#guard naturalPersonsProsecutable (liabilityBasis printingCompany)
-- Art. 7: fines are mandatory, the others optional.
#guard art7Compliant .leadingPosition [.fine, .closure] true
#guard !art7Compliant .lackOfSupervision [.windingUp, .closure] true

/-! ## Jurisdiction (Art. 8) -/

/-- Art. 8(2)(b): notes printed in a third country and detected in circulation in Germany. -/
def thirdCountryPrint : JurisdictionFacts := ⟨false, false, true, false, true⟩
#guard jurisdictionMandatory (.participating .germany) ⟨2026, 3, 1⟩ thirdCountryPrint
-- Art. 8(2): Bulgaria joined the euro on 1 January 2026; no euro head before that.
#guard !jurisdictionMandatory (.participating .bulgaria) ⟨2025, 6, 1⟩ thirdCountryPrint
#guard jurisdictionMandatory (.participating .bulgaria) ⟨2026, 6, 1⟩ thirdCountryPrint
-- Art. 8(2): Poland has no euro head; Denmark is not bound.
#guard !jurisdictionMandatory .otherNonParticipating ⟨2026, 6, 1⟩ thirdCountryPrint
#guard !jurisdictionMandatory .denmark ⟨2026, 6, 1⟩ ⟨true, true, true, true, true⟩
/-- Art. 8(2)(a): the forger is arrested in Ireland and not extradited. -/
def arrestedInIreland : JurisdictionFacts := ⟨false, false, true, true, false⟩
#guard jurisdictionMandatory (.participating .ireland) ⟨2026, 6, 1⟩ arrestedInIreland
/-- Art. 8(2): the same facts for counterfeit dollars: no euro head. -/
def dollarsAbroad : JurisdictionFacts := ⟨false, false, false, true, true⟩
#guard !jurisdictionMandatory (.participating .ireland) ⟨2026, 6, 1⟩ dollarsAbroad
-- Art. 8(1)(b): a Swedish national counterfeiting abroad.
#guard jurisdictionMandatory .otherNonParticipating ⟨2026, 6, 1⟩
  ⟨false, true, false, false, false⟩
-- Art. 8(2), second subparagraph: no double criminality for making and its attempt.
#guard doubleCriminalityExcluded ⟨.a, false, false⟩ .attempt
#guard doubleCriminalityExcluded ⟨.a, true, true⟩ .perpetration
#guard !doubleCriminalityExcluded ⟨.c, false, false⟩ .perpetration

/-! ## Investigative tools (Art. 9) -/

/-- Art. 9: tools available in organised crime cases. -/
def organisedCrimeTools : List Tool :=
  [.interception, .covertSurveillance, .controlledDelivery, .undercover]
#guard meetsSeriousCrimeBenchmark organisedCrimeTools
  [.interception, .covertSurveillance, .controlledDelivery, .undercover, .financialInvestigation]
#guard !meetsSeriousCrimeBenchmark organisedCrimeTools [.interception]
#guard !art9Compliant organisedCrimeTools [.interception] false

/-! ## Analysis of seized counterfeits (Art. 10) -/

#guard centreFor .note == some .nationalAnalysisCentre
#guard centreFor .coin == some .coinNationalAnalysisCentre

/-- Art. 10: seized EUR 50 notes sent to the National Analysis Centre two weeks after seizure,
    long before judgment. -/
def promptSamples : SampleFacts :=
  ⟨.note, true, true, true, some ⟨2026, 3, 15⟩, some ⟨2027, 2, 1⟩⟩
#guard promptSamples.compliant
/-- Art. 10: coins kept in the court registry until after the final judgment. -/
def lateCoins : SampleFacts :=
  ⟨.coin, true, true, false, some ⟨2027, 4, 1⟩, some ⟨2027, 2, 1⟩⟩
#guard !lateCoins.compliant
/-- Art. 10: proceedings still pending, notes not yet transmitted; the outer limit is not passed. -/
def pending : SampleFacts := ⟨.note, true, true, true, none, none⟩
#guard pending.latestMet
-- Art. 10: transmitted on the day of the final decision: the outer limit is met.
#guard ({ promptSamples with transmitted := some ⟨2027, 2, 1⟩ } : SampleFacts).latestMet
-- Art. 10: counterfeit dollars are outside the duty.
#guard ({ lateCoins with euro := false } : SampleFacts).compliant

end EuLaw.CriminalProcedure.EuroCounterfeitingTests
