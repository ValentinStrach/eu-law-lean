import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.Terrorism
import EuLawLean.CriminalProcedure.InformationSystemsAttacks
import EuLawLean.GDPR.Breach

/-!
# Directive (EU) 2019/713 on combating fraud and counterfeiting of non-cash means of payment

Source: Directive (EU) 2019/713 of the European Parliament and of the Council of 17 April 2019 on
combating fraud and counterfeiting of non-cash means of payment and replacing Council Framework
Decision 2001/413/JHA, OJ L 123, 10.5.2019, p. 18, ELI <http://data.europa.eu/eli/dir/2019/713/oj>,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32019L0713>).

## Version used and amendments checked

Version used: the original text `32019L0713`. CELLAR records no amending act, no corrigendum and
no judgment of the Court of Justice linked to the Directive, so the original text is the text in
force on 11 December 2026. Pending proposals were not checked against their text; none is
modelled.

The United Kingdom and Ireland did not take part in the adoption and are not bound (recital 38,
Protocol No 21); Denmark is not bound (recital 39, Protocol No 22). This differs from Directive
2013/40/EU, which binds Ireland. The United Kingdom is no longer a Member State and is not
modelled. The `State` type of `PresumptionOfInnocence` (Denmark and Ireland not bound) is reused.
From `Terrorism` the types `Entity` (same definition of legal person, Art. 2(g) here) and
`LeadingBasis` (Art. 10(1)(a) to (c) here) are reused; `Terrorism.Sanction` is not, because
Art. 11 here lists six optional sanctions, temporary exclusion from public funding (Art. 11(b))
included. From `InformationSystemsAttacks` (Directive 2013/40/EU) the type `Offence` is reused for
the predicate offences of Art. 5(a). The eight-hour period of Art. 14(1) reuses
`GDPR.Breach.hourPeriodEnd`, which applies Art. 3(1) and (2)(a) of Regulation 1182/71.

## Checked figures and rules

* Art. 1: minimum rules on offences and sanctions; Member States may go further.
* Art. 2: (a) non-cash payment instrument: a protected device, object or record, other than legal
  tender, enabling alone or with a procedure the transfer of money or monetary value, including
  through digital means of exchange; (b) protected: safeguarded against imitation or fraudulent
  use; (c) digital means of exchange: electronic money (Directive 2009/110/EC) or virtual currency;
  (d) virtual currency: a digital representation of value not issued or guaranteed by a central
  bank or public authority, without the legal status of currency or money, accepted as a means of
  exchange, transferable, storable and tradable electronically; (e), (f) information system and
  computer data as in Directive 2013/40/EU; (g) legal person, States, public bodies exercising
  State authority and public international organisations excluded.
* Art. 3: intentional fraudulent use of (a) a stolen or otherwise unlawfully appropriated or
  obtained instrument, (b) a counterfeit or falsified instrument.
* Art. 4 (corporeal instruments): (a) theft or other unlawful appropriation; (b) fraudulent
  counterfeiting or falsification; (c) possession of a stolen or otherwise unlawfully
  appropriated, or counterfeit or falsified instrument for fraudulent use; (d) procurement for
  oneself or another (receipt, appropriation, purchase, transfer, import, export, sale, transport,
  distribution) of a stolen, counterfeit or falsified instrument for fraudulent use.
* Art. 5 (non-corporeal instruments): (a) unlawful obtainment, at least where it involved an
  offence of Arts. 3 to 6 of Directive 2013/40/EU, or misappropriation; (b) fraudulent
  counterfeiting or falsification; (c) holding of an unlawfully obtained, counterfeit or falsified
  instrument for fraudulent use, at least if the unlawful origin is known at the time of holding;
  (d) procurement for oneself or another, including sale, transfer, distribution or making
  available, for fraudulent use.
* Art. 6: performing or causing a transfer of money, monetary value or virtual currency, causing an
  unlawful loss of property for another to make an unlawful gain, by (a) hindering or interfering
  with an information system or (b) introducing, altering, deleting, transmitting or suppressing
  computer data, both without right, intentionally.
* Art. 7: producing, procuring, importing, exporting, selling, transporting, distributing or making
  available a device, instrument, computer data or other means primarily designed or specifically
  adapted to commit an offence of Art. 4(a) or (b), Art. 5(a) or (b) or Art. 6, at least with the
  intention that it be used. Possession is not listed.
* Art. 8: incitement and aiding and abetting for Arts. 3 to 7 (8(1)); attempt for Art. 3,
  Art. 4(a), (b), (d), Art. 5(a), (b) and Art. 6, and for Art. 5(d) at least the attempted
  fraudulent procurement for oneself or another (8(2)). Not for Art. 4(c), Art. 5(c) or Art. 7.
* Art. 9: effective, proportionate and dissuasive penalties for Arts. 3 to 8 (9(1)); floors of the
  maximum term of imprisonment: two years for Art. 3, Art. 4(a), (b) and Art. 5(a), (b) (9(2)); one
  year for Art. 4(c), (d) and Art. 5(c), (d) (9(3)); three years for Art. 6 (9(4)); two years for
  Art. 7 (9(5)); five years for Arts. 3 to 6 within a criminal organisation (Framework Decision
  2008/841/JHA), irrespective of the penalty in that Decision (9(6)). Art. 7 is not aggravated.
* Art. 10: liability of legal persons for Arts. 3 to 8 offences committed for their benefit by a
  person with a leading position (representation, decisions, control) (10(1)), or made possible by
  lack of supervision or control (10(2)); natural persons remain prosecutable (10(3)).
* Art. 11: for liability under Art. 10(1) or (2) alike, sanctions include criminal or non-criminal
  fines, and may include six others, (a) to (f).
* Art. 12: territorial jurisdiction, the offender physically present on the territory being
  enough irrespective of where the information system used is (12(1)(a), 12(2)); nationality,
  with no double-criminality condition (12(1)(b)); information of the Commission for other
  extraterritorial jurisdiction, including habitual residence, benefit of a legal person
  established there, and a victim who is a national or habitual resident (12(3)).
* Art. 13: effective investigative tools (13(1)); information required by national law reaches the
  authorities without undue delay (13(2)).
* Art. 14: operational national point of contact available 24 hours a day, seven days a week;
  urgent requests answered within eight hours of receipt, at least indicating whether the request
  will be answered, its form and the estimated time (14(1)); the Commission, Europol and Eurojust
  informed (14(2)).
* Art. 15: reporting channels (15(1)); encouragement of financial institutions to report suspected
  fraud (15(2)).
* Art. 16: information and advice, and a list of dedicated institutions, for natural and legal
  persons harmed by offences committed by misusing personal data (16(1)); optional single online
  tools (16(2)); four items of information for legal persons that are victims (16(3)).
* Art. 17: prevention and awareness-raising.
* Art. 18: Commission monitoring programme by 31 August 2019 (18(1)); statistics on offences of
  Arts. 3 to 8 registered and on persons prosecuted and convicted for Arts. 3 to 7 (18(2), (3));
  annual transmission (18(4)).
* Art. 19: Framework Decision 2001/413/JHA is replaced for the Member States bound, and references
  to it are construed as references to the Directive.
* Art. 20: transposition by 31 May 2021. Art. 21: Commission reports by 31 May 2023 (compliance)
  and 31 May 2026 (evaluation).
* Art. 22: entry into force on the twentieth day after publication (10 May 2019), that is
  30 May 2019.

## Assumptions

* The floors of Art. 9(2) to (6) bind the offences of Arts. 3 to 7 as perpetrated; incitement,
  aiding and abetting and attempt (Art. 8) are governed by Art. 9(1) only, since Art. 9(2) to (6)
  refer to Arts. 3 to 7, not to Art. 8.
* Art. 8(2), second sentence: for Art. 5(d) attempt is required only for the acquisition for
  oneself or another ("attempted fraudulent procurement ... for oneself or another"), not for the
  sale, transfer, distribution or making available, which are therefore modelled as a separate
  value `supplyNonCorporeal` of the same point (d).
* Art. 5(c) and (d): for a non-corporeal instrument, a stolen or misappropriated instrument is read
  as "unlawfully obtained". Art. 4(c) and (d) are read literally: 4(c) omits "obtained", 4(d)
  omits "otherwise unlawfully appropriated" (see `art4d_gap`).
* Art. 5(a): "misappropriation" is read with recital 15 as the knowing use without right of an
  instrument by the person entrusted with it; it is an input.
* Art. 5(a) and (c): "at least" sets the minimum; national law may criminalise more (Art. 1,
  `nationalLawCompliant`).
* Art. 6: "without right" is not defined in this Directive; it is an input.
* Art. 12(2): the Directive has no limb for a target information system on the territory (unlike
  Directive 2013/40/EU, Art. 12(2)(b)); an offence committed from abroad falls under Art. 12(1)(a)
  only if part of it is committed on the territory, an input.
* Art. 12(3): the duty to inform the Commission concerns jurisdiction beyond the mandatory heads
  of Art. 12(1); the three listed situations are examples ("including").
* Art. 14(1): the form and estimated time of the answer are owed only where the request will be
  answered.
* Recital 19: where national law provides separate offences leading to more severe sanctions, no
  specific aggravating circumstance is needed; the criminal organisation floor is a fact input.
* A later opt-in of Ireland under Art. 4 of Protocol No 21 was not checked.
* Imprisonment terms are in months.

The last part of the module details Arts. 13 to 18.
-/

namespace EuLaw.CriminalProcedure.NonCashFraud

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis)

/-! ## Dates, addressees and replacement (Arts. 18 to 22) -/

/-- Art. 22: publication in OJ L 123 of 10 May 2019. -/
def publication : Date := ⟨2019, 5, 10⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 18(1): the Commission's monitoring programme by 31 August 2019. -/
def monitoringProgrammeDue : Date := ⟨2019, 8, 31⟩

/-- Art. 20(1): transposition deadline, 31 May 2021. -/
def transpositionDeadline : Date := ⟨2021, 5, 31⟩

/-- Art. 21(1): Commission report on compliance by 31 May 2023. -/
def complianceReportDue : Date := ⟨2023, 5, 31⟩

/-- Art. 21(2): Commission evaluation report by 31 May 2026. -/
def evaluationReportDue : Date := ⟨2026, 5, 31⟩

/-- Art. 22: the Directive entered into force on 30 May 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 5, 30⟩ := by decide

/-- Arts. 18, 20 to 22: the dates are in chronological order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < monitoringProgrammeDue ∧
      monitoringProgrammeDue < transpositionDeadline ∧
      transpositionDeadline < complianceReportDue ∧ complianceReportDue < evaluationReportDue := by
  decide

/-- Art. 22 with recitals 38 and 39: Denmark and Ireland are not bound. -/
def bound (s : State) : Bool := s.bound

/-- Recital 38: unlike Directive 2013/40/EU, this Directive does not bind Ireland. -/
theorem ireland_not_bound_here :
    bound .ireland = false ∧ InformationSystemsAttacks.bound .ireland = true := by
  decide

/-- Art. 19: the instrument governing a Member State. -/
inductive Instrument where
  /-- Framework Decision 2001/413/JHA. -/
  | frameworkDecision2001_413
  /-- Directive (EU) 2019/713. -/
  | directive2019_713
  deriving DecidableEq, Repr

/-- Art. 19, first paragraph: the Framework Decision is replaced for the Member States bound; it
    keeps binding the others (Denmark, Ireland). -/
def applicableInstrument (s : State) : Instrument :=
  if bound s then .directive2019_713 else .frameworkDecision2001_413

/-- Art. 19, second paragraph: for a Member State bound, a reference to Framework Decision
    2001/413/JHA is construed as a reference to the Directive. -/
def referenceToFrameworkDecisionMeans (s : State) : Instrument := applicableInstrument s

/-- Art. 19: Denmark and Ireland stay under the Framework Decision. -/
theorem framework_decision_still_binds :
    applicableInstrument .denmark = .frameworkDecision2001_413 ∧
      applicableInstrument .ireland = .frameworkDecision2001_413 ∧
      applicableInstrument .otherMemberState = .directive2019_713 := by
  decide

/-- Art. 1: minimum rules. A national law complies if it punishes every case the Directive
    requires to be punishable; it may punish more. -/
def nationalLawCompliant (required nationalPunishes : Bool) : Bool :=
  !required || nationalPunishes

/-- Art. 1: punishing more than required is always compliant. -/
theorem stricter_ok (r : Bool) : nationalLawCompliant r true = true := by
  cases r <;> rfl

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a) and (b): facts about a device, object or record. -/
structure InstrumentFacts where
  /-- Art. 2(b): safeguarded against imitation or fraudulent use (design, coding, signature). -/
  protectedAgainstImitation : Bool
  /-- Art. 2(a): legal tender (excluded). -/
  legalTender : Bool
  /-- Art. 2(a) and recital 8: alone or with a procedure, it actually enables the holder or user
      to transfer money or monetary value, including through digital means of exchange. -/
  enablesTransfer : Bool
  /-- Arts. 4 and 5: corporeal (a card) or non-corporeal (card data, an app with credentials). -/
  corporeal : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a): the object is a non-cash payment instrument. -/
def InstrumentFacts.isNonCash (i : InstrumentFacts) : Bool :=
  i.protectedAgainstImitation && !i.legalTender && i.enablesTransfer

/-- Art. 2(a): legal tender (banknotes, coins) is never a non-cash payment instrument. -/
theorem legal_tender_excluded (i : InstrumentFacts) (h : i.legalTender = true) :
    i.isNonCash = false := by
  simp [InstrumentFacts.isNonCash, h]

/-- Art. 2(a) and recital 8: a mobile payment application without the authorisation needed to
    transfer money is not an instrument. -/
theorem app_without_authorisation (i : InstrumentFacts) (h : i.enablesTransfer = false) :
    i.isNonCash = false := by
  simp [InstrumentFacts.isNonCash, h]

/-- Art. 2(d): facts about a digital representation of value. -/
structure ValueFacts where
  /-- Art. 2(d): a digital representation of value. -/
  digitalRepresentation : Bool
  /-- Art. 2(d): issued or guaranteed by a central bank or a public authority. -/
  issuedByCentralBankOrPublicAuthority : Bool
  /-- Art. 2(d): has the legal status of a currency or money. -/
  legalStatusOfCurrency : Bool
  /-- Art. 2(d): accepted by natural or legal persons as a means of exchange. -/
  acceptedAsMeansOfExchange : Bool
  /-- Art. 2(d): can be transferred, stored and traded electronically. -/
  electronicallyTransferable : Bool
  deriving DecidableEq, Repr

/-- Art. 2(d): virtual currency. Attachment to a legally established currency is irrelevant. -/
def ValueFacts.isVirtualCurrency (v : ValueFacts) : Bool :=
  v.digitalRepresentation && !v.issuedByCentralBankOrPublicAuthority &&
    !v.legalStatusOfCurrency && v.acceptedAsMeansOfExchange && v.electronicallyTransferable

/-- Art. 2(d) and recital 10: a central bank digital currency is not a virtual currency. -/
theorem central_bank_currency_not_virtual (v : ValueFacts)
    (h : v.issuedByCentralBankOrPublicAuthority = true) : v.isVirtualCurrency = false := by
  simp [ValueFacts.isVirtualCurrency, h]

/-- Art. 2(c): digital means of exchange are electronic money or virtual currency. -/
def isDigitalMeansOfExchange (electronicMoney : Bool) (v : ValueFacts) : Bool :=
  electronicMoney || v.isVirtualCurrency

/-- Art. 2(g): States, public bodies exercising State authority and public international
    organisations are not legal persons (reusing `Terrorism.Entity`, same definition). -/
theorem public_bodies_not_legal_persons :
    Entity.stateOrPublicAuthority.isLegalPerson = false ∧
      Entity.publicInternationalOrganisation.isLegalPerson = false := by
  decide

/-! ## Offences (Arts. 3 to 7) -/

/-- Arts. 3 to 7: the offences, point by point. -/
inductive Offence where
  /-- Art. 3(a): fraudulent use of a stolen or otherwise unlawfully appropriated or obtained
      instrument. -/
  | fraudulentUseStolen
  /-- Art. 3(b): fraudulent use of a counterfeit or falsified instrument. -/
  | fraudulentUseCounterfeit
  /-- Art. 4(a): theft or other unlawful appropriation of a corporeal instrument. -/
  | theftCorporeal
  /-- Art. 4(b): fraudulent counterfeiting or falsification of a corporeal instrument. -/
  | counterfeitingCorporeal
  /-- Art. 4(c): possession of a corporeal instrument for fraudulent use. -/
  | possessionCorporeal
  /-- Art. 4(d): procurement of a corporeal instrument for fraudulent use. -/
  | procurementCorporeal
  /-- Art. 5(a): unlawful obtainment or misappropriation of a non-corporeal instrument. -/
  | obtainmentNonCorporeal
  /-- Art. 5(b): fraudulent counterfeiting or falsification of a non-corporeal instrument. -/
  | counterfeitingNonCorporeal
  /-- Art. 5(c): holding of a non-corporeal instrument for fraudulent use. -/
  | holdingNonCorporeal
  /-- Art. 5(d): procurement (acquisition) for oneself or another of a non-corporeal instrument
      for fraudulent use. -/
  | procurementNonCorporeal
  /-- Art. 5(d): sale, transfer, distribution or making available of a non-corporeal instrument
      for fraudulent use (see Assumptions). -/
  | supplyNonCorporeal
  /-- Art. 6: fraud related to information systems. -/
  | informationSystemFraud
  /-- Art. 7: tools used for committing offences. -/
  | tools
  deriving DecidableEq, Repr

/-- Arts. 3 to 7: the article defining each offence. -/
def Offence.article : Offence → Nat
  | .fraudulentUseStolen | .fraudulentUseCounterfeit => 3
  | .theftCorporeal | .counterfeitingCorporeal | .possessionCorporeal
  | .procurementCorporeal => 4
  | .obtainmentNonCorporeal | .counterfeitingNonCorporeal | .holdingNonCorporeal
  | .procurementNonCorporeal | .supplyNonCorporeal => 5
  | .informationSystemFraud => 6
  | .tools => 7

/-- Arts. 3 to 5: the point of the article ("" for Arts. 6 and 7). -/
def Offence.point : Offence → String
  | .fraudulentUseStolen | .theftCorporeal | .obtainmentNonCorporeal => "a"
  | .fraudulentUseCounterfeit | .counterfeitingCorporeal | .counterfeitingNonCorporeal => "b"
  | .possessionCorporeal | .holdingNonCorporeal => "c"
  | .procurementCorporeal | .procurementNonCorporeal | .supplyNonCorporeal => "d"
  | .informationSystemFraud | .tools => ""

/-- Arts. 3 to 7: the citation of the offence. -/
def Offence.cite (o : Offence) : String :=
  if o.point == "" then s!"Art. {o.article}" else s!"Art. {o.article}({o.point})"

/-- Arts. 3 to 7: the article numbers range from 3 to 7. -/
theorem article_range (o : Offence) : 3 ≤ o.article ∧ o.article ≤ 7 := by
  cases o <;> decide

/-- Arts. 3 to 5: the origin of the instrument used, possessed, held or procured. -/
inductive Origin where
  /-- Stolen. -/
  | stolen
  /-- Otherwise unlawfully appropriated. -/
  | otherwiseUnlawfullyAppropriated
  /-- Unlawfully obtained. -/
  | unlawfullyObtained
  /-- Counterfeit or falsified. -/
  | counterfeitOrFalsified
  /-- Lawfully held (the legitimate holder, recital 13). -/
  | lawful
  deriving DecidableEq, Repr

/-- Art. 4(c): stolen or otherwise unlawfully appropriated, or counterfeit or falsified. -/
def Origin.art4c : Origin → Bool
  | .stolen | .otherwiseUnlawfullyAppropriated | .counterfeitOrFalsified => true
  | _ => false

/-- Art. 4(d): stolen, counterfeit or falsified. -/
def Origin.art4d : Origin → Bool
  | .stolen | .counterfeitOrFalsified => true
  | _ => false

/-- Art. 5(c) and (d): unlawfully obtained, counterfeit or falsified (see Assumptions). -/
def Origin.art5 : Origin → Bool
  | .lawful => false
  | _ => true

/-- Art. 3: facts of a use of an instrument. -/
structure UseFacts where
  /-- Art. 2(a): the instrument. -/
  instrument : InstrumentFacts
  /-- Art. 3(a) or (b): its origin. -/
  origin : Origin
  /-- Art. 3: the use is fraudulent. -/
  fraudulentUse : Bool
  /-- Art. 3: committed intentionally. -/
  intentional : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the offence committed by the use, if any. -/
def UseFacts.offence (f : UseFacts) : Option Offence :=
  if f.intentional && f.fraudulentUse && f.instrument.isNonCash then
    match f.origin with
    | .counterfeitOrFalsified => some .fraudulentUseCounterfeit
    | .lawful => none
    | _ => some .fraudulentUseStolen
  else none

/-- Art. 3 and recital 13: the legitimate holder's use is never an Art. 3 offence. -/
theorem lawful_use_not_offence (f : UseFacts) (h : f.origin = .lawful) : f.offence = none := by
  simp [UseFacts.offence, h]

/-- Art. 4: the conduct concerning a corporeal instrument. -/
inductive CorporealConduct where
  /-- Art. 4(a): theft or other unlawful appropriation. -/
  | theftOrAppropriation
  /-- Art. 4(b): counterfeiting or falsification. -/
  | counterfeitingOrFalsification
  /-- Art. 4(c): possession. -/
  | possession
  /-- Art. 4(d): procurement for oneself or another (receipt, appropriation, purchase, transfer,
      import, export, sale, transport, distribution). -/
  | procurement
  deriving DecidableEq, Repr

/-- Art. 4: facts concerning a corporeal instrument. -/
structure CorporealFacts where
  /-- Art. 4(a) to (d): the conduct. -/
  conduct : CorporealConduct
  /-- Art. 2(a): the instrument. -/
  instrument : InstrumentFacts
  /-- Art. 4(c) and (d): the origin of the instrument possessed or procured. -/
  origin : Origin
  /-- Art. 4: committed intentionally. -/
  intentional : Bool
  /-- Art. 4(b): the counterfeiting or falsification is fraudulent. -/
  fraudulent : Bool
  /-- Art. 4(c) and (d): for fraudulent use. -/
  forFraudulentUse : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the offence committed, if any. -/
def CorporealFacts.offence (f : CorporealFacts) : Option Offence :=
  if f.intentional && f.instrument.isNonCash && f.instrument.corporeal then
    match f.conduct with
    | .theftOrAppropriation => some .theftCorporeal
    | .counterfeitingOrFalsification =>
      if f.fraudulent then some .counterfeitingCorporeal else none
    | .possession =>
      if f.forFraudulentUse && f.origin.art4c then some .possessionCorporeal else none
    | .procurement =>
      if f.forFraudulentUse && f.origin.art4d then some .procurementCorporeal else none
  else none

/-- Art. 4: a non-corporeal instrument falls outside Art. 4. -/
theorem art4_needs_corporeal (f : CorporealFacts) (h : f.instrument.corporeal = false) :
    f.offence = none := by
  simp [CorporealFacts.offence, h]

/-- Art. 4(c) and (d), literal reading: possessing an "otherwise unlawfully appropriated" card for
    fraudulent use is covered by 4(c), but buying it is not covered by 4(d), which lists only
    stolen, counterfeit or falsified instruments. -/
theorem art4d_gap :
    (CorporealFacts.mk .possession ⟨true, false, true, true⟩ .otherwiseUnlawfullyAppropriated
      true false true).offence = some .possessionCorporeal ∧
    (CorporealFacts.mk .procurement ⟨true, false, true, true⟩ .otherwiseUnlawfullyAppropriated
      true false true).offence = none := by
  decide

/-- Art. 5: the conduct concerning a non-corporeal instrument. -/
inductive NonCorporealConduct where
  /-- Art. 5(a): unlawful obtainment. -/
  | obtainment
  /-- Art. 5(a): misappropriation. -/
  | misappropriation
  /-- Art. 5(b): counterfeiting or falsification. -/
  | counterfeitingOrFalsification
  /-- Art. 5(c): holding. -/
  | holding
  /-- Art. 5(d): procurement (acquisition) for oneself or another. -/
  | procurement
  /-- Art. 5(d): sale, transfer, distribution or making available. -/
  | supply
  deriving DecidableEq, Repr

/-- Art. 5: facts concerning a non-corporeal instrument. -/
structure NonCorporealFacts where
  /-- Art. 5(a) to (d): the conduct. -/
  conduct : NonCorporealConduct
  /-- Art. 2(a): the instrument. -/
  instrument : InstrumentFacts
  /-- Art. 5(c) and (d): the origin of the instrument held or procured. -/
  origin : Origin
  /-- Art. 5: committed intentionally. -/
  intentional : Bool
  /-- Art. 5(b): the counterfeiting or falsification is fraudulent. -/
  fraudulent : Bool
  /-- Art. 5(c) and (d): for fraudulent use. -/
  forFraudulentUse : Bool
  /-- Art. 5(a): the offences of Directive 2013/40/EU involved in the obtainment. -/
  predicateOffences : List InformationSystemsAttacks.Offence
  /-- Art. 5(a) and recital 15: misappropriation, the knowing use without right by the person
      entrusted with the instrument. -/
  entrustedAndUsedWithoutRight : Bool
  /-- Art. 5(c): the unlawful origin is known at the time of the holding. -/
  originKnownWhenHeld : Bool
  deriving DecidableEq, Repr

/-- Art. 5(a): the obtainment involved an offence of Arts. 3 to 6 of Directive 2013/40/EU (the
    tools offence of its Art. 7 is not a predicate). -/
def predicateMet (ps : List InformationSystemsAttacks.Offence) : Bool :=
  ps.any (fun o => decide (o.article ≤ 6))

/-- Art. 5: the offence that must at least be punishable, if any. -/
def NonCorporealFacts.offence (f : NonCorporealFacts) : Option Offence :=
  if f.intentional && f.instrument.isNonCash && !f.instrument.corporeal then
    match f.conduct with
    | .obtainment =>
      if predicateMet f.predicateOffences then some .obtainmentNonCorporeal else none
    | .misappropriation =>
      if f.entrustedAndUsedWithoutRight then some .obtainmentNonCorporeal else none
    | .counterfeitingOrFalsification =>
      if f.fraudulent then some .counterfeitingNonCorporeal else none
    | .holding =>
      if f.forFraudulentUse && f.origin.art5 && f.originKnownWhenHeld then
        some .holdingNonCorporeal
      else none
    | .procurement =>
      if f.forFraudulentUse && f.origin.art5 then some .procurementNonCorporeal else none
    | .supply =>
      if f.forFraudulentUse && f.origin.art5 then some .supplyNonCorporeal else none
  else none

/-- Art. 5(a): an obtainment involving only the tools offence of Directive 2013/40/EU is not
    within the mandatory core. -/
theorem tools_not_predicate : predicateMet [.tools] = false := by decide

/-- Art. 5(a): phishing that involves illegal access (Art. 3 of Directive 2013/40/EU) is. -/
theorem access_is_predicate : predicateMet [.illegalAccess] = true := by decide

/-- Art. 5(d) and recital 15: procurement does not depend on proof of the predicate offence of the
    unlawful obtainment. -/
theorem procurement_needs_no_predicate (f : NonCorporealFacts) (h : f.conduct = .procurement)
    (ps : List InformationSystemsAttacks.Offence) :
    ({ f with predicateOffences := ps }).offence = f.offence := by
  simp [NonCorporealFacts.offence, h]

/-- Art. 5(c): holding without knowledge of the unlawful origin is outside the mandatory core. -/
theorem holding_needs_knowledge (f : NonCorporealFacts) (h1 : f.conduct = .holding)
    (h2 : f.originKnownWhenHeld = false) : f.offence = none := by
  simp [NonCorporealFacts.offence, h1, h2]

/-- Art. 6: the means used. -/
inductive SystemMeans where
  /-- Art. 6(a): hindering or interfering with the functioning of an information system. -/
  | hinderingOrInterfering
  /-- Art. 6(b): introducing, altering, deleting, transmitting or suppressing computer data. -/
  | dataManipulation
  deriving DecidableEq, Repr

/-- Art. 6: facts of a fraud related to information systems. -/
structure SystemFraudFacts where
  /-- Art. 6: performing or causing a transfer of money, monetary value or virtual currency. -/
  transfer : Bool
  /-- Art. 6: thereby causing an unlawful loss of property for another person. -/
  lossToAnother : Bool
  /-- Art. 6: in order to make an unlawful gain for the perpetrator or a third party. -/
  aimOfUnlawfulGain : Bool
  /-- Art. 6(a) or (b): the means used. -/
  means : List SystemMeans
  /-- Art. 6(a) and (b): without right. -/
  withoutRight : Bool
  /-- Art. 6: committed intentionally. -/
  intentional : Bool
  deriving DecidableEq, Repr

/-- Art. 6: the elements of the offence. -/
def SystemFraudFacts.isOffence (f : SystemFraudFacts) : Bool :=
  f.intentional && f.transfer && f.lossToAnother && f.aimOfUnlawfulGain && f.withoutRight &&
    !f.means.isEmpty

/-- Art. 6: a loss caused without the aim of an unlawful gain is not covered. -/
theorem no_gain_no_offence (f : SystemFraudFacts) (h : f.aimOfUnlawfulGain = false) :
    f.isOffence = false := by
  simp [SystemFraudFacts.isOffence, h]

/-- Art. 7: the offences a tool may be designed for. -/
def Offence.art7Target : Offence → Bool
  | .theftCorporeal | .counterfeitingCorporeal | .obtainmentNonCorporeal
  | .counterfeitingNonCorporeal | .informationSystemFraud => true
  | _ => false

/-- Art. 7: conduct concerning a tool. -/
inductive ToolConduct where
  /-- Art. 7: producing. -/
  | production
  /-- Art. 7: procurement for oneself or another. -/
  | procurement
  /-- Art. 7: import. -/
  | importation
  /-- Art. 7: export. -/
  | exportation
  /-- Art. 7: sale. -/
  | sale
  /-- Art. 7: transport. -/
  | transport
  /-- Art. 7: distribution. -/
  | distribution
  /-- Art. 7: making available. -/
  | makingAvailable
  /-- Mere possession (not listed in Art. 7). -/
  | possession
  deriving DecidableEq, Repr

/-- Art. 7: the listed conduct. -/
def ToolConduct.listed : ToolConduct → Bool
  | .possession => false
  | _ => true

/-- Art. 7: facts concerning a device, instrument, computer data or other means. -/
structure ToolFacts where
  /-- Art. 7: the conduct. -/
  conduct : ToolConduct
  /-- Art. 7: primarily designed or specifically adapted for committing offences. -/
  designedOrAdapted : Bool
  /-- Art. 7: the offences for which it is designed or adapted. -/
  purposes : List Offence
  /-- Art. 7: at least, the intention that the means be used. -/
  intendedToBeUsed : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the elements of the tools offence. -/
def ToolFacts.isOffence (f : ToolFacts) : Bool :=
  f.conduct.listed && f.designedOrAdapted && f.purposes.any Offence.art7Target &&
    f.intendedToBeUsed

/-- Art. 7: mere possession of a skimming device is not covered. -/
theorem possession_not_covered (f : ToolFacts) (h : f.conduct = .possession) :
    f.isOffence = false := by
  simp [ToolFacts.isOffence, h, ToolConduct.listed]

/-- Art. 7, counterexample: a tool designed only for the possession offence of Art. 4(c) is not
    within Art. 7. -/
theorem possession_purpose_not_target :
    (ToolFacts.mk .sale true [.possessionCorporeal] true).isOffence = false := by
  decide

/-! ## Incitement, aiding and abetting and attempt (Art. 8) -/

/-- Art. 8: the mode of participation. -/
inductive Mode where
  /-- Arts. 3 to 7: commission of the offence itself. -/
  | perpetration
  /-- Art. 8(1): incitement. -/
  | incitement
  /-- Art. 8(1): aiding and abetting. -/
  | aidingAndAbetting
  /-- Art. 8(2): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 8(2): the offences whose attempt must be punishable. -/
def Offence.attemptRequired : Offence → Bool
  | .possessionCorporeal | .holdingNonCorporeal | .supplyNonCorporeal | .tools => false
  | _ => true

/-- Art. 8: the Member States must make the mode punishable for the offence. -/
def modeRequired (o : Offence) : Mode → Bool
  | .attempt => o.attemptRequired
  | _ => true

/-- Art. 8(2): attempt is not required exactly for Art. 4(c), Art. 5(c), the supply limb of
    Art. 5(d) and Art. 7. -/
theorem attempt_not_required_iff (o : Offence) :
    modeRequired o .attempt = false ↔
      (o = .possessionCorporeal ∨ o = .holdingNonCorporeal ∨ o = .supplyNonCorporeal ∨
        o = .tools) := by
  cases o <;> decide

/-- Art. 8(2), second sentence: attempted acquisition of stolen card data is punishable. -/
theorem attempted_procurement_required : modeRequired .procurementNonCorporeal .attempt = true :=
  rfl

/-! ## Penalties for natural persons (Art. 9) -/

/-- Art. 9(2) to (5): the floor of the maximum term of imprisonment, in months. -/
def Offence.floorMonths : Offence → Nat
  | .possessionCorporeal | .procurementCorporeal | .holdingNonCorporeal
  | .procurementNonCorporeal | .supplyNonCorporeal => 12
  | .informationSystemFraud => 36
  | _ => 24

/-- Art. 9(6): floor of the maximum term within a criminal organisation, five years in months. -/
def organisationFloorMonths : Nat := 5 * 12

/-- Art. 9(6): the criminal organisation floor applies to Arts. 3 to 6 only. -/
def Offence.organisationAggravates (o : Offence) : Bool := decide (o.article ≤ 6)

/-- Art. 9(2) to (6): the floor of the maximum term for an offence, committed or not within the
    framework of a criminal organisation. -/
def floorOf (o : Offence) (criminalOrganisation : Bool) : Nat :=
  if criminalOrganisation && o.organisationAggravates then organisationFloorMonths
  else o.floorMonths

/-- Art. 9(2) to (6): every floor lies between one and five years. -/
theorem floorOf_bounds (o : Offence) (b : Bool) : 12 ≤ floorOf o b ∧ floorOf o b ≤ 60 := by
  cases o <;> cases b <;> decide

/-- Art. 9(6): the criminal organisation never lowers the floor. -/
theorem floorOf_mono (o : Offence) : floorOf o false ≤ floorOf o true := by
  cases o <;> decide

/-- Art. 9(6): an offence of Arts. 3 to 6 within a criminal organisation has a five-year floor. -/
theorem organisation_five_years (o : Offence) (h : o.article ≤ 6) :
    floorOf o true = organisationFloorMonths := by
  simp [floorOf, Offence.organisationAggravates, h]

/-- Art. 9(5) and (6), counterexample: the tools offence is not aggravated by a criminal
    organisation; its floor stays at two years. -/
theorem tools_not_aggravated : floorOf .tools true = 24 := by decide

/-- Art. 9(2) to (4): the floors are ordered one, two and three years. -/
theorem floors_ordered :
    Offence.possessionCorporeal.floorMonths < Offence.fraudulentUseStolen.floorMonths ∧
      Offence.fraudulentUseStolen.floorMonths < Offence.informationSystemFraud.floorMonths ∧
      Offence.informationSystemFraud.floorMonths < organisationFloorMonths := by
  decide

/-- Art. 9: a case for the penalty rules. -/
structure PenaltyCase where
  /-- Arts. 3 to 7: the offence. -/
  offence : Offence
  /-- Art. 8: the mode. -/
  mode : Mode
  /-- Art. 9(6): committed within the framework of a criminal organisation. -/
  criminalOrganisation : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2) to (6): the required floor of the statutory maximum term, if the Directive fixes
    one (perpetration only, see Assumptions). -/
def requiredFloor (c : PenaltyCase) : Option Nat :=
  match c.mode with
  | .perpetration => some (floorOf c.offence c.criminalOrganisation)
  | _ => none

/-- Art. 9(2) to (6): a national statutory maximum (months) meets the floor. -/
def maximumCompliant (c : PenaltyCase) (statutoryMaxMonths : Nat) : Bool :=
  match requiredFloor c with
  | none => true
  | some f => decide (f ≤ statutoryMaxMonths)

/-- Art. 9: compliance is monotone in the statutory maximum. -/
theorem maximumCompliant_mono (c : PenaltyCase) {m m' : Nat} (hm : m ≤ m')
    (h : maximumCompliant c m = true) : maximumCompliant c m' = true := by
  unfold maximumCompliant at *
  cases hr : requiredFloor c with
  | none => rfl
  | some f =>
    rw [hr] at h
    simp only [decide_eq_true_eq] at h ⊢
    omega

/-- Art. 9(6): a five-year statutory maximum always meets the Directive. -/
theorem five_years_always_enough (c : PenaltyCase) :
    maximumCompliant c organisationFloorMonths = true := by
  rcases c with ⟨o, m, b⟩
  have hb := (floorOf_bounds o b).2
  cases m <;> simp [maximumCompliant, requiredFloor, organisationFloorMonths, hb]

/-- Art. 9(4), counterexample: a two-year maximum does not suffice for Art. 6. -/
theorem two_years_not_enough_for_art6 :
    maximumCompliant ⟨.informationSystemFraud, .perpetration, false⟩ 24 = false := by
  decide

/-- Art. 9(3), non-vacuity: a one-year maximum suffices for possession of a skimmed card. -/
theorem one_year_enough_for_possession :
    maximumCompliant ⟨.possessionCorporeal, .perpetration, false⟩ 12 = true := by
  decide

/-- Art. 9(1): effective, proportionate and dissuasive penalties for every offence of Arts. 3 to
    8 (a qualitative duty, recorded as an input). -/
def art9_1Compliant (o : Offence) (m : Mode) (effectiveProportionateDissuasive : Bool) : Bool :=
  !modeRequired o m || effectiveProportionateDissuasive

/-! ## Legal persons (Arts. 10 and 11) -/

/-- Art. 10(1) and (2): the basis of the liability of a legal person. -/
inductive LiabilityBasis where
  /-- Art. 10(1): offence by a person having a leading position. -/
  | leadingPosition
  /-- Art. 10(2): lack of supervision or control made the offence possible. -/
  | lackOfSupervision
  deriving DecidableEq, Repr

/-- Art. 10: facts for the liability of a legal person. -/
structure LegalPersonFacts where
  /-- Art. 2(g): the entity. -/
  entity : Entity
  /-- Arts. 3 to 7: the offence. -/
  offence : Offence
  /-- Art. 8: the mode. -/
  mode : Mode
  /-- Art. 10(1) and (2): committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 10(1)(a) to (c): the perpetrator's leading position, if any. -/
  leadingPosition : Option LeadingBasis
  /-- Art. 10(2): committed by a person under its authority, made possible by the lack of
      supervision or control by a person in a leading position. -/
  lackOfSupervision : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the basis on which the legal person can be held liable, if any (the
    leading-position basis prevails where both are met). -/
def liabilityBasis (f : LegalPersonFacts) : Option LiabilityBasis :=
  if f.entity.isLegalPerson && modeRequired f.offence f.mode && f.forBenefit then
    if f.leadingPosition.isSome then some .leadingPosition
    else if f.lackOfSupervision then some .lackOfSupervision
    else none
  else none

/-- Art. 2(g) and Art. 10: a public body exercising State authority is never liable. -/
theorem state_not_liable (f : LegalPersonFacts) (h : f.entity = .stateOrPublicAuthority) :
    liabilityBasis f = none := by
  simp [liabilityBasis, h, Entity.isLegalPerson]

/-- Art. 10: no liability for an offence not committed for the legal person's benefit. -/
theorem no_benefit_not_liable (f : LegalPersonFacts) (h : f.forBenefit = false) :
    liabilityBasis f = none := by
  simp [liabilityBasis, h]

/-- Art. 10(3): liability of the legal person does not exclude proceedings against natural
    persons who are perpetrators, inciters or accessories. -/
def naturalPersonsProsecutable (_basis : Option LiabilityBasis) : Bool := true

/-- Art. 11: the sanctions against legal persons. -/
inductive Sanction where
  /-- Art. 11: criminal or non-criminal fines (mandatory). -/
  | fine
  /-- Art. 11(a): exclusion from entitlement to public benefits or aid. -/
  | exclusionFromBenefits
  /-- Art. 11(b): temporary exclusion from access to public funding, tenders, grants and
      concessions included. -/
  | exclusionFromPublicFunding
  /-- Art. 11(c): temporary or permanent disqualification from commercial activities. -/
  | disqualification
  /-- Art. 11(d): placing under judicial supervision. -/
  | judicialSupervision
  /-- Art. 11(e): judicial winding-up. -/
  | windingUp
  /-- Art. 11(f): temporary or permanent closure of establishments used for the offence. -/
  | closure
  deriving DecidableEq, Repr

/-- Art. 11: for liability under Art. 10(1) or (2) alike, the sanctions are effective,
    proportionate and dissuasive and include fines; the others are optional. -/
def art11Compliant (_b : LiabilityBasis) (available : List Sanction)
    (effectiveProportionateDissuasive : Bool) : Bool :=
  effectiveProportionateDissuasive && available.contains .fine

/-- Art. 11: unlike Art. 11(2) of Directive 2013/40/EU, fines are mandatory also for liability
    for lack of supervision (Art. 10(2)). -/
theorem fine_needed_for_lack_of_supervision :
    art11Compliant .lackOfSupervision [.judicialSupervision] true = false ∧
      InformationSystemsAttacks.art11Compliant .lackOfSupervision [.judicialSupervision] true =
        true := by
  decide

/-! ## Jurisdiction (Art. 12) -/

/-- Art. 12: facts relevant to the jurisdiction of a Member State. -/
structure JurisdictionFacts where
  /-- Art. 12(2): the offender committed the offence when physically present on the territory. -/
  offenderPresent : Bool
  /-- Art. 12(1)(a): another part of the offence was committed on the territory. -/
  otherPartInTerritory : Bool
  /-- Art. 12(1)(b): the offender is a national. -/
  offenderNational : Bool
  /-- Art. 12(3)(a): the offender has his or her habitual residence on the territory. -/
  offenderHabitualResident : Bool
  /-- Art. 12(3)(b): committed for the benefit of a legal person established on the territory. -/
  benefitOfLocalLegalPerson : Bool
  /-- Art. 12(3)(c): committed against a national or a habitual resident. -/
  victimNationalOrResident : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1)(a) and (2): the offence is committed in whole or in part on the territory. -/
def JurisdictionFacts.territorial (f : JurisdictionFacts) : Bool :=
  f.offenderPresent || f.otherPartInTerritory

/-- Art. 12(1): the Member State must establish jurisdiction. -/
def jurisdictionMandatory (f : JurisdictionFacts) : Bool :=
  f.territorial || f.offenderNational

/-- Art. 12(3)(a) to (c): the listed extraterritorial situations. -/
def JurisdictionFacts.art12_3Listed (f : JurisdictionFacts) : Bool :=
  f.offenderHabitualResident || f.benefitOfLocalLegalPerson || f.victimNationalOrResident

/-- Art. 12(3): the Member State must inform the Commission when it establishes jurisdiction
    over an offence committed outside its territory beyond the mandatory heads (see
    Assumptions). -/
def informCommission (f : JurisdictionFacts) (establishes : Bool) : Bool :=
  establishes && !jurisdictionMandatory f

/-- Art. 12(2): an offender acting from the territory falls within the jurisdiction, wherever the
    information system used is. -/
theorem present_offender_covered (f : JurisdictionFacts) (h : f.offenderPresent = true) :
    jurisdictionMandatory f = true := by
  simp [jurisdictionMandatory, JurisdictionFacts.territorial, h]

/-- Art. 12(1)(b): nationality jurisdiction has no double-criminality condition, unlike
    Art. 12(1)(b) of Directive 2013/40/EU. -/
theorem nationality_unconditional :
    jurisdictionMandatory ⟨false, false, true, false, false, false⟩ = true ∧
      InformationSystemsAttacks.jurisdictionMandatory
        ⟨false, false, false, true, false, false, false⟩ = false := by
  decide

/-- Art. 12(3)(c): jurisdiction based only on the victim's nationality is optional and must be
    notified. -/
theorem victim_based_notified :
    informCommission ⟨false, false, false, false, false, true⟩ true = true := by
  decide

/-- Art. 12(3): no notification is owed for mandatory jurisdiction. -/
theorem mandatory_no_notification (f : JurisdictionFacts) (h : jurisdictionMandatory f = true)
    (b : Bool) : informCommission f b = false := by
  simp [informCommission, h]

/-! ## Investigation, exchange of information and reporting (Arts. 13 to 15) -/

/-- Art. 13: the investigation duties (qualitative, recorded as inputs). -/
structure InvestigationDuties where
  /-- Art. 13(1): investigative tools as used against organised or serious crime, effective,
      proportionate and available. -/
  effectiveTools : Bool
  /-- Art. 13(2): information required by national law reaches the authorities without undue
      delay. -/
  informationWithoutUndueDelay : Bool
  deriving DecidableEq, Repr

/-- Art. 13: both duties met. -/
def InvestigationDuties.compliant (d : InvestigationDuties) : Bool :=
  d.effectiveTools && d.informationWithoutUndueDelay

/-- Art. 14(1) with Regulation 1182/71 Art. 3(1) and (2)(a): the first minute after the eight
    hours following receipt (minute count, as in `GDPR.Breach`) of an urgent request. -/
def urgentReplyDue (receivedAt : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 8 receivedAt

/-- Art. 14(1): the reply of the competent authority to an urgent request. -/
structure UrgentReply where
  /-- Art. 14(1): minute at which the reply is given. -/
  sentAt : Nat
  /-- Art. 14(1): whether the request will be answered. -/
  willAnswer : Bool
  /-- Art. 14(1): the form of the answer and the estimated time are indicated. -/
  formAndTimeIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1): the reply is timely and complete (form and time owed only if the request will be
    answered, see Assumptions). -/
def replyCompliant (receivedAt : Nat) (r : UrgentReply) : Bool :=
  decide (r.sentAt < urgentReplyDue receivedAt) && (!r.willAnswer || r.formAndTimeIndicated)

/-- Art. 14(1): the eight hours never end before eight full hours from receipt. -/
theorem eight_hours_at_least (t : Nat) : t + 8 * 60 ≤ urgentReplyDue t := by
  unfold urgentReplyDue EuLaw.GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 14(1): a reply sent at or after the end of the eight hours is late, whatever its
    content. -/
theorem late_reply_not_compliant (t : Nat) (r : UrgentReply) (h : urgentReplyDue t ≤ r.sentAt) :
    replyCompliant t r = false := by
  have : ¬ r.sentAt < urgentReplyDue t := by omega
  simp [replyCompliant, this]

/-- Art. 14: the organisational duties (recorded as inputs). -/
structure ContactPointDuties where
  /-- Art. 14(1): operational national point of contact available 24 hours a day, seven days a
      week. -/
  pointOfContact24_7 : Bool
  /-- Art. 14(1): procedures for urgent requests. -/
  urgentProcedures : Bool
  /-- Art. 14(2): the Commission, Europol and Eurojust informed of the point of contact. -/
  commissionEuropolEurojustInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 14: all duties met. -/
def ContactPointDuties.compliant (d : ContactPointDuties) : Bool :=
  d.pointOfContact24_7 && d.urgentProcedures && d.commissionEuropolEurojustInformed

/-- Art. 15: reporting duties (recorded as inputs). -/
structure ReportingDuties where
  /-- Art. 15(1): appropriate reporting channels. -/
  reportingChannels : Bool
  /-- Art. 15(2): financial institutions and other legal persons encouraged to report suspected
      fraud without undue delay. -/
  institutionsEncouraged : Bool
  deriving DecidableEq, Repr

/-- Art. 15: both duties met. -/
def ReportingDuties.compliant (d : ReportingDuties) : Bool :=
  d.reportingChannels && d.institutionsEncouraged

/-! ## Victims and prevention (Arts. 16 and 17) -/

/-- Art. 16: the kind of victim. -/
inductive VictimKind where
  /-- A natural person. -/
  | naturalPerson
  /-- A legal person. -/
  | legalPerson
  deriving DecidableEq, Repr

/-- Art. 16(1): information and advice (a) and the list of dedicated institutions (b) are owed to
    natural and legal persons harmed by an offence of Arts. 3 to 8 committed by misusing personal
    data. -/
def art16_1Owed (_k : VictimKind) (harmed misusingPersonalData : Bool) : Bool :=
  harmed && misusingPersonalData

/-- Art. 16(3): the four items of information owed to legal persons that are victims (natural
    persons have them under Directive 2012/29/EU, recital 34). -/
def art16_3Owed : VictimKind → Bool
  | .legalPerson => true
  | .naturalPerson => false

/-- Art. 16(3)(a) to (d): the information given to a legal person victim. -/
structure LegalPersonVictimInfo where
  /-- Art. 16(3)(a): complaint procedures and the victim's role. -/
  complaintProcedures : Bool
  /-- Art. 16(3)(b): the right to receive information about the case. -/
  rightToCaseInformation : Bool
  /-- Art. 16(3)(c): procedures for complaints if the victim's rights are not respected. -/
  remedies : Bool
  /-- Art. 16(3)(d): contact details for communications about the case. -/
  contactDetails : Bool
  /-- Art. 16(3): given without undue delay after the first contact. -/
  withoutUndueDelay : Bool
  deriving DecidableEq, Repr

/-- Art. 16(3): the information is complete and timely. -/
def LegalPersonVictimInfo.compliant (i : LegalPersonVictimInfo) : Bool :=
  i.complaintProcedures && i.rightToCaseInformation && i.remedies && i.contactDetails &&
    i.withoutUndueDelay

/-- Art. 17: prevention through information and awareness-raising campaigns and research and
    education programmes (recorded as an input). -/
def art17Compliant (appropriateActionTaken : Bool) : Bool := appropriateActionTaken

/-! ## Statistics (Art. 18) -/

/-- Art. 18(3): number of offences registered covers Arts. 3 to 8, every mode included. -/
def countsInRegisteredOffences (_o : Offence) (_m : Mode) : Bool := true

/-- Art. 18(3): persons prosecuted and convicted cover Arts. 3 to 7, that is perpetration only. -/
def countsInProsecutions (_o : Offence) : Mode → Bool
  | .perpetration => true
  | _ => false

/-- Art. 18(3): the two scopes differ for Art. 8 (an attempt is registered, but its prosecution
    need not be counted). -/
theorem statistics_scopes_differ :
    countsInRegisteredOffences .fraudulentUseStolen .attempt = true ∧
      countsInProsecutions .fraudulentUseStolen .attempt = false := by
  decide

/-- Art. 18(2) to (4): the statistical system. -/
structure Statistics where
  /-- Art. 18(2): a system for recording, producing and providing anonymised data. -/
  anonymisedSystem : Bool
  /-- Art. 18(3): number of offences registered. -/
  offencesRegistered : Bool
  /-- Art. 18(3): number of persons prosecuted. -/
  personsProsecuted : Bool
  /-- Art. 18(3): number of persons convicted. -/
  personsConvicted : Bool
  /-- Art. 18(4): data transmitted to the Commission each year. -/
  transmittedAnnually : Bool
  deriving DecidableEq, Repr

/-- Art. 18(2) to (4): the statistics meet the minimum. -/
def Statistics.compliant (s : Statistics) : Bool :=
  s.anonymisedSystem && s.offencesRegistered && s.personsProsecuted && s.personsConvicted &&
    s.transmittedAnnually

/-! ## Investigations, contact points, victims, prevention and monitoring: the remaining rules
    (Arts. 13 to 18) -/

/-- Art. 13(1): an investigative tool made available to a service in a case. -/
structure InvestigativeTool where
  effective : Bool
  /-- Proportionate to the crime committed. -/
  proportionate : Bool
  /-- Available to the persons, units or services investigating or prosecuting. -/
  available : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): the three qualities of the tools. -/
def InvestigativeTool.ok (t : InvestigativeTool) : Bool :=
  t.effective && t.proportionate && t.available

/-- Art. 13(1): the duty bears on Arts. 3 to 8, hence on every offence and mode of the
    Directive. -/
theorem tools_scope (o : Offence) : 3 ≤ o.article ∧ o.article ≤ 8 := by
  cases o <;> decide

/-- Art. 13(2): the paragraph creates no reporting duty: it only speeds up information that
    national law already obliges a person to submit. -/
def submissionOwed (nationalLawObliges : Bool) : Bool := nationalLawObliges

/-- Art. 14(1): the existing networks of operational contact points may serve. -/
inductive ContactPointChoice where
  | newPoint
  | existingNetwork
  deriving DecidableEq, Repr

/-- Art. 14(1): either choice is lawful if the point is operational at every hour of the week. -/
def contactPointOk (_c : ContactPointChoice) (hoursPerDay daysPerWeek : Nat) : Bool :=
  hoursPerDay == 24 && daysPerWeek == 7

/-- Art. 14(1): a point closed at week-ends fails, even one of an existing network. -/
theorem weekend_closure (c : ContactPointChoice) : contactPointOk c 24 5 = false := by
  cases c <;> decide

/-- Art. 14(2): the notification of the contact point and what follows it. -/
structure ContactPointNotice where
  current : String
  /-- What the Commission, Europol and Eurojust hold. -/
  lastNotified : String
  /-- What the Commission forwarded to the other Member States. -/
  forwarded : String
  deriving DecidableEq, Repr

/-- Art. 14(2): the information is updated as necessary and forwarded. -/
def ContactPointNotice.upToDate (n : ContactPointNotice) : Bool :=
  n.lastNotified == n.current && n.forwarded == n.lastNotified

/-- Art. 14(2): when both duties are met the other Member States know the current point. -/
theorem others_know_current (n : ContactPointNotice) (h : n.upToDate = true) :
    n.forwarded = n.current := by
  simp [ContactPointNotice.upToDate] at h
  rw [h.2, h.1]

/-- Art. 15(1) and (2): channels are a duty to provide; reporting by financial institutions and
    other legal persons is encouraged, not compulsory under the Directive. -/
inductive Force where
  | obligation
  | encouragement
  deriving DecidableEq, Repr

/-- Arts. 15 and 16: the force of each measure. -/
inductive SupportMeasure where
  /-- Art. 15(1). -/
  | reportingChannels
  /-- Art. 15(2). -/
  | reportingByInstitutions
  /-- Art. 16(1)(a): advice on protection against the consequences, such as reputational damage. -/
  | adviceToVictims
  /-- Art. 16(1)(b): list of institutions on identity-related crime and victim support. -/
  | listOfInstitutions
  /-- Art. 16(2): single national online information tools. -/
  | onlineTool
  deriving DecidableEq, Repr

/-- Arts. 15(1), (2) and 16(1), (2): the addressee's freedom on each measure. For Art. 15(2) the
    Member State must encourage; the institution itself is only encouraged. -/
def SupportMeasure.force : SupportMeasure → Force
  | .reportingChannels | .adviceToVictims | .listOfInstitutions => .obligation
  | .reportingByInstitutions | .onlineTool => .encouragement

/-- Art. 16(1): what a Member State gives a victim of identity misuse. -/
def victimSupportOk (advice institutionsList : Bool) (k : VictimKind)
    (harmed misusingPersonalData : Bool) : Bool :=
  !art16_1Owed k harmed misusingPersonalData || (advice && institutionsList)

/-- Art. 16(1): the list of institutions alone is not enough. -/
theorem list_alone_insufficient (k : VictimKind) :
    victimSupportOk false true k true true = false := by cases k <;> decide

/-- Art. 17: the preventive actions named by the text. -/
inductive PreventiveAction where
  | informationCampaign
  | awarenessCampaign
  | researchProgramme
  | educationProgramme
  | other
  deriving DecidableEq, Repr

/-- Art. 17: some action is taken, on the internet among other means, with stakeholders where
    appropriate; the listed actions are examples ("such as"). -/
def preventionOk (actions : List PreventiveAction) (cooperationAppropriate cooperates : Bool) :
    Bool :=
  !actions.isEmpty && (!cooperationAppropriate || cooperates)

/-- Art. 17: a Member State that takes no action fails. -/
theorem no_action_fails (a c : Bool) : preventionOk [] a c = false := rfl

/-- Art. 18(1): the monitoring programme of the Commission. -/
structure MonitoringProgramme where
  established : Date
  /-- The means by which the data are collected. -/
  means : Bool
  /-- The intervals. -/
  intervals : Bool
  /-- The action of the Commission and of the Member States in collecting, sharing and
      analysing. -/
  actions : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1): in time and complete. -/
def MonitoringProgramme.ok (p : MonitoringProgramme) : Bool :=
  decide (p.established.toDays ≤ monitoringProgrammeDue.toDays) && p.means && p.intervals &&
    p.actions

/-- Art. 18(4): the consolidated review of the Commission: published each year and submitted to
    the competent specialised agencies and bodies of the Union. -/
def consolidatedReviewOk (publishedYears reportingYears : List Nat) (submitted : Bool) : Bool :=
  reportingYears.all publishedYears.contains && submitted

/-- Art. 18(4): a year without a published review is a gap. -/
theorem missing_review : consolidatedReviewOk [2022, 2024] [2022, 2023, 2024] true = false := by
  decide

end EuLaw.CriminalProcedure.NonCashFraud
