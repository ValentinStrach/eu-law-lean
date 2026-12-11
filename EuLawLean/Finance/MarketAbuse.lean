import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Finance.MiFID

/-!
# Market Abuse Regulation (EU) No 596/2014 (MAR), as amended by the Listing Act 2024/2809

Regulation (EU) No 596/2014 of the European Parliament and of the Council of 16 April 2014 on
market abuse (market abuse regulation), OJ L 173, 12.6.2014, p. 1,
ELI <http://data.europa.eu/eli/reg/2014/596/oj>, as in force on 11 December 2026.

## Versions and amendments

* Consolidated version 02014R0596-20260605 (M1 2016/1011, M2 2016/1033, M3 2019/2115,
  M4 2023/2869, M5 2024/2809, corrigendum C1), read on CELLAR on 11 December 2026.
* Earlier consolidated version 02014R0596-20210101, read on CELLAR on 11 December 2026 for the
  wording before the Listing Act: Art. 17(4)(b) "delay of disclosure is not likely to mislead the
  public" and the second subparagraph allowing delay of the stages of a protracted process;
  Art. 19(8) EUR 5 000 and Art. 19(9) option to raise to EUR 20 000; Art. 30(2)(j) legal persons:
  EUR 15 000 000 or 15 %, EUR 2 500 000 or 2 % (Arts. 16 and 17), EUR 1 000 000 (Arts. 18 to 20).
* Listing Act, Regulation (EU) 2024/2809 (OJ L, 2024/2809, 14.11.2024), Art. 2 amends MAR. Its
  Art. 4 (read on CELLAR): entry into force on the twentieth day after publication, so
  4 December 2024; Art. 2, point (6)(a), (b), (c) and (e) (Art. 17(1), (1a), (4), (4a) and (7))
  apply from 5 June 2026; Member States comply with Art. 2, point (14)(a) (Art. 30(2)) by
  5 June 2026. Every other MAR amendment (Arts. 5, 7(1)(d), 11, 18, 19(8), (9), (12), (12a))
  applies from 4 December 2024.
* Commission Delegated Regulation (EU) 2016/1052 (buy-back and stabilisation RTS), Art. 3(2)
  and (3), read on CELLAR: price condition and the 25 % daily volume limit.

## Checked figures and rules

* Art. 2(1) and (2): scope by trading venue; spot commodity contracts, instruments affecting
  spot contracts and benchmarks only for Arts. 12 and 15.
* Art. 5(1) to (5): buy-back purposes and conditions; Delegated Regulation 2016/1052 Art. 3(3)
  25 % of the average daily volume and Art. 3(2) price limit; stabilisation conditions and the
  report by the end of the seventh daily market session.
* Art. 7(1), (2), (3), (4): the elements of inside information; intermediate steps.
* Arts. 8, 9, 10, 14: insider dealing, recommending, the persons covered (Art. 8(4)),
  legitimate behaviour (Art. 9(1) to (6)), unlawful disclosure, prohibition.
* Art. 11(1a), (4), (8): bond negotiations with qualified investors, the optional market
  sounding safe harbour (six conditions), records kept at least five years.
* Arts. 12 and 15: market manipulation (Boolean elements), prohibition.
* Art. 17(1), (4), (4a), (5), (7): disclosure as soon as possible; protracted processes before
  and after 5 June 2026; delay conditions in both versions; delay by financial institutions;
  disclosure when confidentiality is lost; the website retention of five years.
* Art. 18(5) and (6): insider lists retained at least five years after drawing up or update;
  SME growth market issuers may list only persons with regular access.
* Art. 19(1), (1a), (3), (8), (9), (11), (12), (12a): notification within three business days,
  publication within two business days, EUR 5 000 then EUR 20 000 per calendar year without
  netting, national options, the 20 % exposure exemption, the closed period of 30 calendar days.
* Art. 30(2)(h), (i), (j): maxima of at least three times the profit, EUR 5 000 000, 1 000 000 and
  500 000 for natural persons; the legal person maxima before and after the Listing Act.
* Art. 39: entry into force on 2 July 2014, application from 3 July 2016.

## CJEU case law (operative parts read on CELLAR on 11 December 2026)

* C-19/11 Geltl (28 June 2012), interpreting Directives 2003/6 and 2003/124: intermediate steps
  of a protracted process may be precise information; a future event is covered if there is a
  realistic prospect that it will occur, whatever the magnitude of its price effect. Now codified
  in Art. 7(2) and (3); used for the field `existsOrRealisticProspect`.
* C-628/13 Lafonta (11 March 2015), interpreting the same Directives: precise information does
  not require that the direction of the price effect can be inferred (`isInside_lafonta`).

## Not modelled

Art. 3 (definitions, used informally), Art. 4 (notifications of instruments), Art. 6
(exemptions for monetary and public debt management and climate policy), Art. 13 (accepted
market practices, an input), Art. 16 (detection and reporting of suspicious orders), Art. 20
(investment recommendations), Art. 21, Arts. 22 to 29 (competent authorities, ESMA, the
cross-border order data mechanism of Art. 25a), Art. 31 to 34 (exercise of sanctioning powers,
reporting of breaches, publication), Arts. 35 to 39 except the dates. Art. 12(2) examples and
the Annex I indicators are folded into Boolean inputs.

## Assumptions

* Amounts are in euro cents; percentages in basis points; a percentage of turnover is rounded
  down to the cent.
* Art. 30(2)(j): "EUR 15 000 000 or 15 % of turnover" is read as the higher of the two. The
  figures are floors on the national maximum (Art. 30(3) allows higher ones); the model gives the
  floor. The post-Listing Act legal person figures are used from 5 June 2026, the compliance date
  of Art. 4(4) of Regulation 2024/2809. Art. 30(2)(h) (three times the profit) adds to that floor.
* Art. 19(8): the transaction that brings the calendar-year total to the threshold is itself
  notifiable; each person (PDMR or closely associated person) has its own total; the threshold is
  the one applicable on the date of the transaction (the change of 4 December 2024 is not
  pro-rated within 2024).
* Art. 19(11): the closed period is the 30 calendar days immediately preceding the day of the
  announcement; that day itself is not in the period.
* Art. 5(5): daily market sessions are the working days of the trading venue (the holiday list).
* Qualitative elements (precision, significance, use, manipulative signal, legitimate interest,
  confidentiality) are Boolean inputs.
-/

namespace EuLaw.Finance.MarketAbuse

open EuLaw.Time

/-- Helper for Arts. 19 and 30: an amount in euros, expressed in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Art. 39; Regulation 2024/2809, Art. 4) -/

/-- Art. 39(1): publication in the Official Journal (OJ L 173, 12.6.2014). -/
def published : Date := ⟨2014, 6, 12⟩

/-- Art. 39(1): entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 39(1): the Regulation entered into force on 2 July 2014. -/
theorem inForce_eq : inForce = ⟨2014, 7, 2⟩ := by decide

/-- Art. 39(2): general date of application. -/
def application : Date := ⟨2016, 7, 3⟩

/-- Art. 39(2): whether the Regulation applies on date `d`. -/
def applies (d : Date) : Bool := decide (application ≤ d)

/-- Regulation 2024/2809 (Listing Act), Art. 4(1): publication date (14 November 2024) from
    which entry into force is counted. -/
def listingActPublished : Date := ⟨2024, 11, 14⟩

/-- Regulation 2024/2809, Art. 4(1): entry into force on the twentieth day after publication. -/
def listingActInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce listingActPublished none

/-- Regulation 2024/2809, Art. 4(1): in force on 4 December 2024. -/
theorem listingActInForce_eq : listingActInForce = ⟨2024, 12, 4⟩ := by decide

/-- Regulation 2024/2809, Art. 4(3) and (4): deferred application of the Art. 17 amendments and
    compliance date for the Art. 30(2) amendments. -/
def listingActDeferred : Date := ⟨2026, 6, 5⟩

/-- Regulation 2024/2809, Art. 4(1): the non-deferred MAR amendments apply on `d`. -/
def listingActApplies (d : Date) : Bool := decide (listingActInForce ≤ d)

/-- Regulation 2024/2809, Art. 4(3): the new Art. 17(1), (4) and (7) apply on `d`. -/
def newArt17 (d : Date) : Bool := decide (listingActDeferred ≤ d)

/-- Regulation 2024/2809, Art. 4: the deferred date follows entry into force. -/
theorem listingAct_dates_ordered : listingActInForce < listingActDeferred := by decide

/-- Helper for Art. 17: whenever the new Art. 17 applies, the other amendments apply too. -/
theorem listingActApplies_of_newArt17 (d : Date) (h : newArt17 d = true) :
    listingActApplies d = true := by
  have h0 : listingActInForce.toDays < listingActDeferred.toDays := listingAct_dates_ordered
  simp only [newArt17, listingActApplies, decide_eq_true_eq] at *
  show listingActInForce.toDays ≤ d.toDays
  have h1 : listingActDeferred.toDays ≤ d.toDays := h
  omega

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): a financial instrument (class as in MiFID II Annex I, Section C) and its venues. -/
structure Instrument where
  /-- MiFID II Annex I, Section C class. -/
  kind : MiFID.FinancialInstrument
  /-- Art. 2(1)(a): admitted to a regulated market, or a request for admission made. -/
  regulatedMarket : Bool
  /-- Art. 2(1)(b): traded on, admitted to or requested for an MTF. -/
  mtf : Bool
  /-- Art. 2(1)(c): traded on an OTF. -/
  otf : Bool
  /-- Art. 2(1)(d): price or value depends on or affects an instrument in points (a) to (c)
      (credit default swaps, contracts for difference). -/
  linked : Bool

/-- Art. 2(1): the instrument is within the scope of the Regulation, on or off venue
    (Art. 2(3)) and for acts in the Union or a third country (Art. 2(4)). -/
def Instrument.inScope (i : Instrument) : Bool :=
  i.regulatedMarket || i.mtf || i.otf || i.linked

/-- Arts. 14 and 15: the three forms of market abuse. -/
inductive Prohibition where
  /-- Art. 14(a) and (b). -/
  | insiderDealing
  /-- Art. 14(c). -/
  | unlawfulDisclosure
  /-- Art. 15. -/
  | manipulation
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the object of a transaction, order or behaviour. -/
inductive Subject where
  /-- Art. 2(1), first subparagraph. -/
  | instrument (i : Instrument)
  /-- Art. 2(1), second subparagraph: auctions of emission allowances on an auction platform. -/
  | auctionedProduct
  /-- Art. 2(2)(a): spot commodity contract; flags: wholesale energy product, effect on an
      instrument of paragraph 1. -/
  | spotCommodity (wholesaleEnergy affectsInstrument : Bool)
  /-- Art. 2(2)(b): instrument with an effect on a spot commodity contract whose price depends
      on it. -/
  | instrumentAffectingSpot (affectsSpot : Bool)
  /-- Art. 2(2)(c): behaviour in relation to benchmarks. -/
  | benchmark

/-- Art. 2: whether a prohibition reaches the subject. -/
def covers : Prohibition → Subject → Bool
  | _, .instrument i => i.inScope
  | _, .auctionedProduct => true
  | .manipulation, .spotCommodity w a => !w && a
  | .manipulation, .instrumentAffectingSpot a => a
  | .manipulation, .benchmark => true
  | _, _ => false

/-- Art. 2(2): spot commodity contracts are reached only by the manipulation rules. -/
theorem spotCommodity_only_manipulation (p : Prohibition) (w a : Bool)
    (h : covers p (.spotCommodity w a) = true) : p = .manipulation := by
  revert h; cases p <;> cases w <;> cases a <;> decide

/-- Art. 2(2)(c): benchmarks are reached only by the manipulation rules. -/
theorem benchmark_only_manipulation (p : Prohibition) (h : covers p .benchmark = true) :
    p = .manipulation := by
  revert h; cases p <;> decide

/-! ## Inside information (Art. 7) -/

/-- Art. 7(1): the four types of inside information. -/
inductive InfoKind where
  /-- Art. 7(1)(a): issuers and financial instruments. -/
  | general
  /-- Art. 7(1)(b): commodity derivatives. -/
  | commodity
  /-- Art. 7(1)(c): emission allowances and auctioned products. -/
  | emission
  /-- Art. 7(1)(d): pending client orders. -/
  | pendingOrder
  deriving DecidableEq, Repr

/-- Art. 7: the facts relevant to whether information is inside information. -/
structure Information where
  /-- Art. 7(1): type. -/
  kind : InfoKind
  /-- Art. 7(2): circumstances that exist or may reasonably be expected to come into existence
      (C-19/11 Geltl: a realistic prospect on an overall assessment). -/
  existsOrRealisticProspect : Bool
  /-- Art. 7(2): specific enough to draw a conclusion on the possible price effect. -/
  specificEnough : Bool
  /-- Whether the direction of the price effect can be inferred (irrelevant: C-628/13 Lafonta). -/
  directionInferable : Bool
  /-- Art. 7(1): the information has been made public. -/
  madePublic : Bool
  /-- Art. 7(1): relates, directly or indirectly, to issuers or instruments. -/
  relatesToIssuerOrInstrument : Bool
  /-- Art. 7(4): a reasonable investor would be likely to use it in investment decisions. -/
  reasonableInvestorWouldUse : Bool
  /-- Art. 7(1)(b): reasonably expected or required to be disclosed on the commodity markets. -/
  disclosureExpected : Bool
  /-- Art. 7(4), second subparagraph: physical operations of a participant at or below the
      Art. 17(2) emission threshold. -/
  smallEmitterPhysical : Bool

/-- Art. 7(2): information of a precise nature. -/
def Information.precise (i : Information) : Bool :=
  i.existsOrRealisticProspect && i.specificEnough

/-- Art. 7(4): likely significant effect on prices. -/
def Information.significant (i : Information) : Bool :=
  match i.kind with
  | .emission => i.reasonableInvestorWouldUse && !i.smallEmitterPhysical
  | _ => i.reasonableInvestorWouldUse

/-- Art. 7(1)(b): the extra condition for commodity derivatives. -/
def Information.kindCondition (i : Information) : Bool :=
  match i.kind with
  | .commodity => i.disclosureExpected
  | _ => true

/-- Art. 7(1): precise, not public, relating to issuers or instruments, likely significant. -/
def Information.isInside (i : Information) : Bool :=
  i.precise && !i.madePublic && i.relatesToIssuerOrInstrument && i.significant &&
    i.kindCondition

/-- Art. 7(1): information made public is not inside information. -/
theorem isInside_public (i : Information) (h : i.madePublic = true) : i.isInside = false := by
  simp [Information.isInside, h]

/-- Art. 7(2), as read in C-628/13 Lafonta: the direction of the price effect is irrelevant. -/
theorem isInside_lafonta (i : Information) (b : Bool) :
    ({ i with directionInferable := b } : Information).isInside = i.isInside := rfl

/-- Art. 7(1) and (2): imprecise information is never inside information. -/
theorem isInside_precise (i : Information) (h : i.isInside = true) : i.precise = true := by
  simp only [Information.isInside, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Art. 7(2) and (3): a step of a protracted process. -/
structure Step where
  /-- The information about the step. -/
  info : Information
  /-- Whether the step is the final circumstance or event of the process. -/
  final : Bool

/-- Art. 7(3): an intermediate step is inside information if, by itself, it meets the criteria. -/
def Step.isInside (s : Step) : Bool := s.info.isInside

/-! ## Insider dealing and legitimate behaviour (Arts. 8, 9, 14) -/

/-- Art. 8(4): how the person came to possess the inside information. -/
inductive Source where
  /-- Art. 8(4)(a): member of the administrative, management or supervisory bodies. -/
  | memberOfBodies
  /-- Art. 8(4)(b): holding in the capital. -/
  | shareholder
  /-- Art. 8(4)(c): employment, profession or duties. -/
  | employment
  /-- Art. 8(4)(d): criminal activities. -/
  | criminal
  /-- Art. 8(4), second subparagraph: any other circumstances. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(4): a person in possession of inside information. -/
structure Insider where
  /-- Art. 8(4): source. -/
  source : Source
  /-- Art. 8(4), second subparagraph: knows or ought to know that it is inside information. -/
  knowsOrOughtToKnow : Bool

/-- Art. 8(4): primary insiders are covered; others when they know or ought to know. -/
def Insider.covered (p : Insider) : Bool :=
  match p.source with
  | .other => p.knowsOrOughtToKnow
  | _ => true

/-- Art. 9: the legitimate behaviours. -/
inductive Legitimate where
  /-- Art. 9(1): legal person with effective internal arrangements and no influence. -/
  | chineseWall (arrangements noInfluence : Bool)
  /-- Art. 9(2)(a): market maker or counterparty in the normal course. -/
  | marketMaker (normalCourse : Bool)
  /-- Art. 9(2)(b): execution of third-party orders in the normal course. -/
  | orderExecution (normalCourse : Bool)
  /-- Art. 9(3): obligation due in good faith, arising from an order, agreement or legal
      obligation before possession. -/
  | priorObligation (goodFaith before : Bool)
  /-- Art. 9(4): public takeover or merger; information public or no longer inside at approval;
      not stake-building. -/
  | takeover (cleansedAtApproval stakeBuilding : Bool)
  /-- Art. 9(5): own knowledge of one's own decision to trade. -/
  | ownDecision

/-- Art. 9: whether the legitimate behaviour is made out. -/
def Legitimate.holds : Legitimate → Bool
  | .chineseWall a n => a && n
  | .marketMaker n => n
  | .orderExecution n => n
  | .priorObligation g b => g && b
  | .takeover c s => c && !s
  | .ownDecision => true

/-- Art. 8(1) and (2): a dealing in, or recommendation about, the instruments concerned. -/
structure Dealing where
  /-- Art. 8(4): the person. -/
  person : Insider
  /-- Art. 8(1): the information possessed. -/
  info : Information
  /-- Art. 8(1): uses it by acquiring or disposing, or by cancelling or amending an order
      (an attempt counts under Art. 14(a)). -/
  usesInfo : Bool
  /-- Art. 9: legitimate behaviours invoked. -/
  legitimate : List Legitimate
  /-- Art. 9(6): the competent authority establishes an illegitimate reason. -/
  illegitimateReason : Bool

/-- Arts. 8 and 9: insider dealing is made out. -/
def Dealing.insiderDealing (x : Dealing) : Bool :=
  x.person.covered && x.info.isInside && x.usesInfo &&
    (!(x.legitimate.any Legitimate.holds) || x.illegitimateReason)

/-- Art. 9(6): an illegitimate reason defeats every Art. 9 defence. -/
theorem insiderDealing_illegitimate (x : Dealing) (hc : x.person.covered = true)
    (hi : x.info.isInside = true) (hu : x.usesInfo = true) (hr : x.illegitimateReason = true) :
    x.insiderDealing = true := by
  simp [Dealing.insiderDealing, hc, hi, hu, hr]

/-- Art. 7(1): no insider dealing on information already public. -/
theorem insiderDealing_public (x : Dealing) (h : x.info.madePublic = true) :
    x.insiderDealing = false := by
  simp [Dealing.insiderDealing, isInside_public x.info h]

/-! ## Unlawful disclosure and market soundings (Arts. 10, 11) -/

/-- Art. 11(4): the six conditions of the optional market sounding safe harbour. -/
structure Sounding where
  /-- Art. 11(4)(a). -/
  consent : Bool
  /-- Art. 11(4)(b). -/
  informedNoDealing : Bool
  /-- Art. 11(4)(c). -/
  informedNoCancel : Bool
  /-- Art. 11(4)(d). -/
  informedConfidential : Bool
  /-- Art. 11(4)(e). -/
  recordKept : Bool
  /-- Art. 11(4)(f). -/
  recordProvided : Bool

/-- Art. 11(4): disclosure in a sounding meeting all conditions is deemed made in the normal
    exercise of employment, profession or duties. -/
def Sounding.safeHarbour (s : Sounding) : Bool :=
  s.consent && s.informedNoDealing && s.informedNoCancel && s.informedConfidential &&
    s.recordKept && s.recordProvided

/-- Art. 11(8): end of the minimum retention of sounding records (five years). -/
def soundingRecordsUntil (made : Date) : Date := made.addMonths 60

/-- Art. 10(1): a disclosure of information to another person. -/
structure Disclosure where
  /-- Art. 10(1), second subparagraph with Art. 8(4). -/
  person : Insider
  /-- The information disclosed. -/
  info : Information
  /-- Art. 10(1): normal exercise of an employment, profession or duties. -/
  normalExercise : Bool
  /-- Art. 11(4): a market sounding, if any. -/
  sounding : Option Sounding
  /-- Art. 11(1a): bond terms negotiated with qualified investors only (from 4 December 2024). -/
  qualifiedInvestorBond : Bool

/-- Arts. 10 and 11: the disclosure is unlawful on date `d`. -/
def Disclosure.unlawful (d : Date) (x : Disclosure) : Bool :=
  let sounding := match x.sounding with
    | some s => s.safeHarbour
    | none => false
  x.person.covered && x.info.isInside &&
    !(x.normalExercise || sounding || (x.qualifiedInvestorBond && listingActApplies d))

/-- Art. 11(4): a sounding meeting all conditions is never unlawful disclosure. -/
theorem sounding_safe (d : Date) (x : Disclosure) (s : Sounding) (hs : x.sounding = some s)
    (h : s.safeHarbour = true) : x.unlawful d = false := by
  simp [Disclosure.unlawful, hs, h]

/-- Art. 14: the conduct prohibited by Art. 14. -/
inductive Conduct where
  /-- Art. 14(a): insider dealing. -/
  | deal (x : Dealing)
  /-- Art. 14(b) with Art. 8(2): recommending or inducing (`usesInfo` = recommends on the
      basis of the information). -/
  | recommend (x : Dealing)
  /-- Art. 14(c): unlawful disclosure. -/
  | disclose (x : Disclosure)

/-- Art. 14: the conduct infringes the prohibition on date `d`. -/
def Conduct.infringesArt14 (d : Date) : Conduct → Bool
  | .deal x => x.insiderDealing
  | .recommend x => x.insiderDealing
  | .disclose x => x.unlawful d

/-! ## Market manipulation (Arts. 12, 15) and the safe harbour (Art. 5) -/

/-- Art. 12(1): the elements of market manipulation, as Boolean inputs. -/
structure Behaviour where
  /-- Art. 12(1)(a)(i) and (ii): false or misleading signal, or abnormal or artificial price. -/
  falseSignalOrArtificialPrice : Bool
  /-- Art. 12(1)(a): legitimate reasons and conformity with an accepted market practice
      (Art. 13). -/
  legitimateAndAcceptedPractice : Bool
  /-- Art. 12(1)(b): fictitious device or deception. -/
  fictitiousDevice : Bool
  /-- Art. 12(1)(c): dissemination of information giving false or misleading signals, where the
      person knew or ought to have known that it was false or misleading. -/
  misleadingDissemination : Bool
  /-- Art. 12(1)(d): benchmark manipulation. -/
  benchmarkManipulation : Bool
  /-- Art. 5(1) or (4): within the buy-back or stabilisation safe harbour. -/
  art5SafeHarbour : Bool

/-- Art. 12(1): market manipulation. -/
def Behaviour.manipulation (b : Behaviour) : Bool :=
  (b.falseSignalOrArtificialPrice && !b.legitimateAndAcceptedPractice) || b.fictitiousDevice ||
    b.misleadingDissemination || b.benchmarkManipulation

/-- Arts. 5 and 15: the behaviour infringes the prohibition of market manipulation. -/
def Behaviour.infringesArt15 (b : Behaviour) : Bool := b.manipulation && !b.art5SafeHarbour

/-- Art. 12(1)(a): an accepted market practice excuses only the signal limb, not a fictitious
    device. -/
theorem accepted_practice_not_device (b : Behaviour) (h : b.fictitiousDevice = true) :
    b.manipulation = true := by
  simp [Behaviour.manipulation, h]

/-- Art. 5(2): the sole purposes of a buy-back programme. -/
inductive BuyBackPurpose where
  /-- Art. 5(2)(a). -/
  | reduceCapital
  /-- Art. 5(2)(b). -/
  | exchangeableDebt
  /-- Art. 5(2)(c). -/
  | employeeShares
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3) with Delegated Regulation 2016/1052, Art. 3(2) and (3): one trading day of a
    buy-back programme. -/
structure BuyBackDay where
  /-- Art. 5(2). -/
  purpose : BuyBackPurpose
  /-- Art. 5(1)(a): full details disclosed before trading starts. -/
  detailsDisclosed : Bool
  /-- Art. 5(1)(b) and (3): trades reported and disclosed in aggregated form. -/
  reported : Bool
  /-- Shares purchased that trading day. -/
  purchased : Nat
  /-- Delegated Regulation 2016/1052, Art. 3(3): average daily volume (shares). -/
  averageDailyVolume : Nat
  /-- Purchase price, in cents. -/
  price : Nat
  /-- Delegated Regulation 2016/1052, Art. 3(2): price of the last independent trade. -/
  lastIndependentTrade : Nat
  /-- Delegated Regulation 2016/1052, Art. 3(2): highest current independent purchase bid. -/
  highestBid : Nat

/-- Delegated Regulation 2016/1052, Art. 3(3): at most 25 % of the average daily volume. -/
def BuyBackDay.volumeOk (b : BuyBackDay) : Bool := decide (4 * b.purchased ≤ b.averageDailyVolume)

/-- Delegated Regulation 2016/1052, Art. 3(2): not above the higher of the last independent
    trade and the highest current independent bid. -/
def BuyBackDay.priceOk (b : BuyBackDay) : Bool :=
  decide (b.price ≤ max b.lastIndependentTrade b.highestBid)

/-- Art. 5(1): the buy-back exemption from Arts. 14 and 15 for that day. -/
def BuyBackDay.safeHarbour (b : BuyBackDay) : Bool :=
  b.purpose != .other && b.detailsDisclosed && b.reported && b.volumeOk && b.priceOk

/-- Delegated Regulation 2016/1052, Art. 3(3): the limit is exactly 25 %. -/
theorem volumeOk_iff (b : BuyBackDay) :
    b.volumeOk = true ↔ 100 * b.purchased ≤ 25 * b.averageDailyVolume := by
  simp only [BuyBackDay.volumeOk, decide_eq_true_eq]; omega

/-- Delegated Regulation 2016/1052, Art. 3(3): buying fewer shares keeps within the limit. -/
theorem volumeOk_mono (b : BuyBackDay) (n : Nat) (hn : n ≤ b.purchased) (h : b.volumeOk = true) :
    ({ b with purchased := n } : BuyBackDay).volumeOk = true := by
  simp only [BuyBackDay.volumeOk, decide_eq_true_eq] at *; omega

/-- Art. 5(4): stabilisation conditions. -/
structure Stabilisation where
  /-- Art. 5(4)(a). -/
  limitedPeriod : Bool
  /-- Art. 5(4)(b). -/
  disclosedAndNotified : Bool
  /-- Art. 5(4)(c). -/
  priceLimits : Bool
  /-- Art. 5(4)(d). -/
  rtsConditions : Bool

/-- Art. 5(4): the stabilisation exemption from Arts. 14 and 15. -/
def Stabilisation.safeHarbour (s : Stabilisation) : Bool :=
  s.limitedPeriod && s.disclosedAndNotified && s.priceLimits && s.rtsConditions

/-- Art. 5(5): last day (day number) to notify stabilisation transactions: the end of the seventh
    daily market session after execution (sessions = working days of the venue). -/
def stabilisationReportDue (hol : List Date) (executed : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol executed.toDays 7

/-! ## Public disclosure (Art. 17) -/

/-- Art. 17(1) and (7): the issuer must disclose the inside information now, on date `d`.
    From 5 June 2026 only the final step of a protracted process is to be disclosed, unless
    confidentiality is lost (Art. 17(7)); before, every step that is inside information was. -/
def mustDisclose (d : Date) (s : Step) (directlyConcerns confidentialityLost : Bool) : Bool :=
  s.isInside && directlyConcerns && (!newArt17 d || s.final || confidentialityLost)

/-- Art. 17(1) from 5 June 2026: an intermediate step need not be disclosed while confidential. -/
theorem intermediate_not_disclosed (d : Date) (s : Step) (dc : Bool) (hd : newArt17 d = true)
    (hf : s.final = false) : mustDisclose d s dc false = false := by
  simp [mustDisclose, hd, hf]

/-- Art. 17(1) before 5 June 2026: an intermediate step that is inside information had to be
    disclosed (subject to delay under Art. 17(4)). -/
theorem intermediate_disclosed_before (d : Date) (s : Step) (hd : newArt17 d = false)
    (hi : s.isInside = true) : mustDisclose d s true false = true := by
  simp [mustDisclose, hd, hi]

/-- Art. 17(7): a leak revives the duty to disclose an intermediate step. -/
theorem leak_revives (d : Date) (s : Step) (hi : s.isInside = true) :
    mustDisclose d s true true = true := by
  simp [mustDisclose, hi]

/-- Arts. 7(3), 8 and 17(1): an intermediate step exempt from disclosure is still inside
    information, so dealing on it is still insider dealing. -/
theorem intermediate_still_inside (d : Date) (s : Step) (x : Dealing) (hd : newArt17 d = true)
    (hf : s.final = false) (hi : s.isInside = true) (hx : x.info = s.info)
    (hc : x.person.covered = true) (hu : x.usesInfo = true) (hl : x.legitimate = []) :
    mustDisclose d s true false = false ∧ x.insiderDealing = true := by
  refine ⟨intermediate_not_disclosed d s true hd hf, ?_⟩
  have : x.info.isInside = true := by rw [hx]; exact hi
  simp [Dealing.insiderDealing, hc, this, hu, hl]

/-- Art. 17(4): facts on which a delay of disclosure is assessed. -/
structure DelayFacts where
  /-- Art. 17(4)(a): immediate disclosure likely to prejudice legitimate interests. -/
  prejudice : Bool
  /-- Art. 17(4)(b) before 5 June 2026: delay not likely to mislead the public. -/
  notMisleading : Bool
  /-- Art. 17(4)(b) from 5 June 2026: not in contrast with the latest public announcement. -/
  notInContrast : Bool
  /-- Art. 17(4)(c): confidentiality can be ensured. -/
  confidentialityEnsured : Bool

/-- Art. 17(4): the issuer may delay disclosure on date `d` (version by date). -/
def canDelay (d : Date) (f : DelayFacts) : Bool :=
  f.prejudice && (if newArt17 d then f.notInContrast else f.notMisleading) &&
    f.confidentialityEnsured

/-- Art. 17(4)(c) and (7): no delay without confidentiality. -/
theorem canDelay_confidential (d : Date) (f : DelayFacts) (h : f.confidentialityEnsured = false) :
    canDelay d f = false := by
  simp [canDelay, h]

/-- Art. 17(4)(b): the two versions differ: a delay that would mislead but is not in contrast
    with earlier announcements was barred before 5 June 2026 and is allowed after. -/
theorem canDelay_versions_differ :
    canDelay ⟨2026, 6, 4⟩ ⟨true, false, true, true⟩ = false ∧
      canDelay ⟨2026, 6, 5⟩ ⟨true, false, true, true⟩ = true := by decide

/-- Art. 17(4), third subparagraph: the written explanation is given only on request for issuers
    only on an SME growth market, or where the Member State so provides. -/
def explanationOnlyOnRequest (smeGrowthOnly memberStateOption : Bool) : Bool :=
  smeGrowthOnly || memberStateOption

/-- Art. 17(5): delay by a credit or financial institution for financial stability. -/
structure StabilityDelay where
  /-- Art. 17(5)(a). -/
  stabilityRisk : Bool
  /-- Art. 17(5)(b). -/
  publicInterest : Bool
  /-- Art. 17(5)(c). -/
  confidentialityEnsured : Bool
  /-- Art. 17(5)(d): consent of the competent authority. -/
  authorityConsent : Bool

/-- Art. 17(5): all four conditions. -/
def StabilityDelay.allowed (s : StabilityDelay) : Bool :=
  s.stabilityRisk && s.publicInterest && s.confidentialityEnsured && s.authorityConsent

/-- Art. 17(1), second subparagraph: end of the minimum website retention (five years). -/
def websiteUntil (posted : Date) : Date := posted.addMonths 60

/-! ## Insider lists (Art. 18) -/

/-- Art. 18(5): end of the minimum retention of the insider list (five years after it was drawn
    up or last updated). -/
def insiderListUntil (lastDrawnOrUpdated : Date) : Date := lastDrawnOrUpdated.addMonths 60

/-- Art. 18(5): a later update extends the retention. -/
theorem insiderListUntil_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    insiderListUntil a ≤ insiderListUntil b :=
  Date.addMonths_mono ha hb h 60

/-- Art. 18(1) and (6): whether a person with access to inside information must be listed. -/
def mustList (smeGrowthOnly memberStateRequiresAll regularAccess : Bool) : Bool :=
  !smeGrowthOnly || memberStateRequiresAll || regularAccess

/-! ## Managers' transactions (Art. 19) -/

/-- Art. 19(8): the threshold of the Regulation on date `d` (EUR 5 000, EUR 20 000 from
    4 December 2024). -/
def baseThreshold (d : Date) : Nat := if listingActApplies d then eur 20000 else eur 5000

/-- Art. 19(9): thresholds a competent authority may adopt (EUR 20 000 before 4 December 2024;
    EUR 50 000 or EUR 10 000 after). -/
def optionAllowed (d : Date) (x : Nat) : Bool :=
  if listingActApplies d then x == eur 50000 || x == eur 10000 else x == eur 20000

/-- Art. 19(8) and (9): the threshold applicable on `d`, given a national decision if any. -/
def threshold (d : Date) (national : Option Nat) : Nat :=
  match national with
  | some x => if optionAllowed d x then x else baseThreshold d
  | none => baseThreshold d

/-- Art. 19(9): every threshold lies between EUR 5 000 and EUR 50 000. -/
theorem threshold_bounds (d : Date) (n : Option Nat) :
    eur 5000 ≤ threshold d n ∧ threshold d n ≤ eur 50000 := by
  unfold threshold optionAllowed baseThreshold
  cases n with
  | none => cases listingActApplies d <;> simp [eur]
  | some x =>
    cases listingActApplies d <;> simp only [Bool.false_eq_true, ↓reduceIte] <;>
      by_cases h1 : x = eur 50000 <;> by_cases h2 : x = eur 10000 <;> by_cases h3 : x = eur 20000 <;>
      simp_all [eur]

/-- Art. 19(1): a transaction by a PDMR or closely associated person. -/
structure Tx where
  /-- Date of the transaction. -/
  date : Date
  /-- Gross amount in cents (Art. 19(8): added without netting). -/
  amount : Nat

/-- Art. 19(8): total of the transactions of a list in calendar year `y`. -/
def yearSum (y : Nat) : List Tx → Nat
  | [] => 0
  | t :: ts => (if t.date.year = y then t.amount else 0) + yearSum y ts

/-- Helper for Art. 19(8): the yearly total of concatenated lists. -/
theorem yearSum_append (y : Nat) : ∀ a b : List Tx, yearSum y (a ++ b) = yearSum y a + yearSum y b
  | [], b => by simp [yearSum]
  | t :: ts, b => by
    simp only [List.cons_append, yearSum, yearSum_append y ts b, Nat.add_assoc]

/-- Art. 19(1), third subparagraph, and (8): transaction `t`, after the earlier transactions
    `prior` of the same person, is notifiable under threshold `thr`. -/
def notifiable (thr : Nat) (prior : List Tx) (t : Tx) : Bool :=
  decide (thr ≤ yearSum t.date.year prior + t.amount)

/-- Art. 19(9): a lower threshold triggers at least as often. -/
theorem notifiable_mono_threshold {thr thr' : Nat} (h : thr' ≤ thr) (prior : List Tx) (t : Tx)
    (hn : notifiable thr prior t = true) : notifiable thr' prior t = true := by
  simp only [notifiable, decide_eq_true_eq] at *; omega

/-- Art. 19(8): more earlier transactions in the year never switch the obligation off. -/
theorem notifiable_mono_prior (thr : Nat) (prior more : List Tx) (t : Tx)
    (hn : notifiable thr prior t = true) : notifiable thr (prior ++ more) t = true := by
  simp only [notifiable, decide_eq_true_eq, yearSum_append] at *; omega

/-- Art. 19(8): a larger transaction triggers at least as often. -/
theorem notifiable_mono_amount (thr : Nat) (prior : List Tx) (t : Tx) (k : Nat)
    (hn : notifiable thr prior t = true) :
    notifiable thr prior { t with amount := t.amount + k } = true := by
  simp only [notifiable, decide_eq_true_eq] at *; omega

/-- Art. 19(8): the total resets each calendar year, so an obligation reached in one year does
    not carry over (counterexample to "once notifiable, always notifiable"). -/
theorem notifiable_resets :
    notifiable (eur 20000) [⟨⟨2026, 3, 2⟩, eur 25000⟩] ⟨⟨2026, 12, 1⟩, eur 100⟩ = true ∧
      notifiable (eur 20000) [⟨⟨2026, 3, 2⟩, eur 25000⟩] ⟨⟨2027, 1, 4⟩, eur 100⟩ = false := by
  decide

/-- Art. 19(1a)(a) and (b): exposure to the issuer of at most 20 % (2 000 basis points) of a fund
    or portfolio; (c) composition not known and not knowable. -/
def linkedExempt (exposureBps : Nat) (unknowable : Bool) : Bool :=
  decide (exposureBps ≤ 2000) || unknowable

/-- Art. 19(1): last day (day number) for the notification, three business days after the
    transaction. -/
def notificationDue (hol : List Date) (tx : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol tx.toDays 3

/-- Art. 19(3): last day (day number) for the issuer's publication, two business days after
    receipt. -/
def publicationDue (hol : List Date) (received : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol received.toDays 2

/-- Art. 19(1): the notification period lasts at least three calendar days. -/
theorem notificationDue_ge (hol : List Date) (tx : Date) : tx.toDays + 3 ≤ notificationDue hol tx :=
  EuLaw.Competition.MergerProcedure.add_le_addWorkingDays hol tx.toDays 3

/-- Art. 19(1) and (3): publication on receipt of a notification sent on the last day falls
    after the notification deadline. -/
theorem publication_after_notification (hol : List Date) (tx : Date) :
    notificationDue hol tx ≤ EuLaw.Competition.MergerProcedure.addWorkingDays hol tx.toDays 5 :=
  EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol tx.toDays (by decide)

/-- Art. 19(11): trade date `t` lies in the closed period before announcement date `a`. -/
def inClosedPeriod (a t : Date) : Bool :=
  decide (t.toDays < a.toDays ∧ a.toDays ≤ t.toDays + 30)

/-- Art. 19(11): the closed period is exactly the 30 calendar days before the announcement. -/
theorem inClosedPeriod_iff (a t : Date) (k : Nat) (h : t.toDays + k = a.toDays) :
    inClosedPeriod a t = true ↔ 1 ≤ k ∧ k ≤ 30 := by
  simp only [inClosedPeriod, decide_eq_true_eq]
  constructor
  · intro h'; omega
  · intro h'; omega

/-- Art. 19(12) and (12a): the ground relied on to trade during a closed period. -/
inductive ClosedPeriodGround where
  /-- No ground. -/
  | none
  /-- Art. 19(12)(a): exceptional circumstances, with the issuer's permission. -/
  | exceptional (issuerPermits : Bool)
  /-- Art. 19(12)(b): employee schemes or no change of beneficial interest, with permission. -/
  | employeeScheme (issuerPermits : Bool)
  /-- Art. 19(12a): no active investment decision, external factors or predetermined terms
      (the issuer shall allow; from 4 December 2024). -/
  | passive

/-- Art. 19(11) to (12a): whether a person may trade on `d` before announcement `a`. -/
def mayTrade (d a : Date) (pdmr : Bool) (g : ClosedPeriodGround) : Bool :=
  !pdmr || !inClosedPeriod a d ||
    match g with
    | .none => false
    | .exceptional p => p
    | .employeeScheme p => p
    | .passive => listingActApplies d

/-- Art. 19(11): a closely associated person who is not a PDMR is not bound by the closed
    period. -/
theorem closedPeriod_only_pdmr (d a : Date) (g : ClosedPeriodGround) :
    mayTrade d a false g = true := by
  simp [mayTrade]

/-- Art. 19(11): a PDMR without a ground may not trade the day before the announcement. -/
theorem closedPeriod_day_before (a t : Date) (h : t.toDays + 1 = a.toDays) :
    mayTrade t a true .none = false := by
  have : inClosedPeriod a t = true := (inClosedPeriod_iff a t 1 h).2 ⟨Nat.le_refl 1, by decide⟩
  simp [mayTrade, this]

/-! ## Administrative fines (Art. 30) -/

/-- Art. 30(2)(i) and (j): the groups of infringements with their own maxima. -/
inductive Group where
  /-- Arts. 14 and 15. -/
  | art14_15
  /-- Art. 16. -/
  | art16
  /-- Art. 17. -/
  | art17
  /-- Arts. 18 and 19. -/
  | art18_19
  /-- Art. 20. -/
  | art20
  deriving DecidableEq, Repr

/-- Art. 30(2)(i): minimum level of the maximum fine for natural persons. -/
def naturalMax : Group → Nat
  | .art14_15 => eur 5000000
  | .art16 | .art17 => eur 1000000
  | .art18_19 | .art20 => eur 500000

/-- Helper for Art. 30(2)(j): `bps` basis points of the turnover, rounded down. -/
def pctOf (bps turnover : Nat) : Nat := turnover * bps / 10000

/-- Helper for Art. 30(2)(j): a higher rate gives a higher amount. -/
theorem pctOf_mono {a b : Nat} (h : a ≤ b) (t : Nat) : pctOf a t ≤ pctOf b t :=
  Nat.div_le_div_right (Nat.mul_le_mul_left t h)

/-- Art. 30(2)(j): facts about a legal person. -/
structure LegalFacts where
  /-- Total annual turnover (consolidated where applicable), in cents. -/
  turnover : Nat
  /-- Art. 30(2)(j)(iii) and (iv): the turnover-based amount is deemed disproportionately low. -/
  disproportionatelyLow : Bool
  /-- Art. 30(2)(j)(iii) and (iv): SME for which the Member State uses the lower alternative. -/
  smeAlternative : Bool

/-- Art. 30(2)(j) as amended by Regulation 2024/2809: minimum level of the maximum fine for legal
    persons. -/
def legalMaxNew (g : Group) (f : LegalFacts) : Nat :=
  match g, f.disproportionatelyLow, f.smeAlternative with
  | .art14_15, _, _ => max (eur 15000000) (pctOf 1500 f.turnover)
  | .art16, _, _ => max (eur 2500000) (pctOf 200 f.turnover)
  | .art17, false, _ => pctOf 200 f.turnover
  | .art17, true, false => max (eur 2500000) (pctOf 200 f.turnover)
  | .art17, true, true => max (eur 1000000) (pctOf 200 f.turnover)
  | .art18_19, false, _ => pctOf 80 f.turnover
  | .art18_19, true, false => max (eur 1000000) (pctOf 80 f.turnover)
  | .art18_19, true, true => max (eur 400000) (pctOf 80 f.turnover)
  | .art20, _, _ => max (eur 1000000) (pctOf 80 f.turnover)

/-- Art. 30(2)(j) before Regulation 2024/2809: minimum level of the maximum fine for legal
    persons. -/
def legalMaxOld (g : Group) (turnover : Nat) : Nat :=
  match g with
  | .art14_15 => max (eur 15000000) (pctOf 1500 turnover)
  | .art16 | .art17 => max (eur 2500000) (pctOf 200 turnover)
  | .art18_19 | .art20 => eur 1000000

/-- Art. 30(2)(j); Regulation 2024/2809, Art. 4(4): the version applicable on `d`. -/
def legalMax (d : Date) (g : Group) (f : LegalFacts) : Nat :=
  if newArt17 d then legalMaxNew g f else legalMaxOld g f.turnover

/-- Art. 30(2)(h): the maximum must also reach three times the profit gained or loss avoided. -/
def requiredMaximum (base profit : Nat) : Nat := max base (3 * profit)

/-- Art. 30(2)(h): a larger profit never lowers the required maximum. -/
theorem requiredMaximum_mono (base : Nat) {p q : Nat} (h : p ≤ q) :
    requiredMaximum base p ≤ requiredMaximum base q := by
  simp only [requiredMaximum]; omega

/-- Art. 30(2)(i): the natural person maxima are ordered: Arts. 18 to 20 below Arts. 16 and 17
    below Arts. 14 and 15. -/
theorem naturalMax_ordered :
    naturalMax .art18_19 < naturalMax .art17 ∧ naturalMax .art17 < naturalMax .art14_15 := by
  decide

/-- Art. 30(2)(i): market abuse carries the highest maximum for natural persons. -/
theorem naturalMax_top (g : Group) : naturalMax g ≤ naturalMax .art14_15 := by
  cases g <;> decide

/-- Art. 30(2)(j) as amended: market abuse carries the highest maximum for legal persons,
    whatever the turnover. -/
theorem legalMaxNew_top (g : Group) (f : LegalFacts) :
    legalMaxNew g f ≤ legalMaxNew .art14_15 f := by
  have h1 := pctOf_mono (show 80 ≤ 200 by decide) f.turnover
  have h2 := pctOf_mono (show 200 ≤ 1500 by decide) f.turnover
  rcases f with ⟨t, low, sme⟩
  simp only at h1 h2
  cases g <;> cases low <;> cases sme <;> simp only [legalMaxNew, eur] <;> omega

/-- Art. 30(2)(i) and (j): for market abuse, a legal person's maximum is at least a natural
    person's. -/
theorem legal_ge_natural_market_abuse (d : Date) (f : LegalFacts) :
    naturalMax .art14_15 ≤ legalMax d .art14_15 f := by
  simp only [legalMax, legalMaxNew, legalMaxOld, naturalMax, eur]
  split <;> omega

/-- Art. 30(2)(i) and (j): counterexample: for Arts. 18 and 19, an SME legal person can face a
    lower maximum (EUR 400 000) than a natural person (EUR 500 000). -/
theorem legal_below_natural_sme :
    legalMax ⟨2026, 12, 11⟩ .art18_19 ⟨eur 1000000, true, true⟩ < naturalMax .art18_19 := by
  decide

/-- Art. 30(2)(j)(i): the turnover limb of 15 % binds above EUR 100 000 000 of turnover. -/
theorem turnover_limb_binds :
    legalMaxNew .art14_15 ⟨eur 200000000, false, false⟩ = eur 30000000 := by decide

/-! ## Non-vacuity -/

/-- Witness: a board member who sells shares on precise, non-public, price-sensitive
    information, with no Art. 9 defence, commits insider dealing (Arts. 7, 8, 14). -/
def boardMemberSale : Dealing where
  person := ⟨.memberOfBodies, false⟩
  info := ⟨.general, true, true, false, false, true, true, false, false⟩
  usesInfo := true
  legitimate := []
  illegitimateReason := false

/-- Non-vacuity of Arts. 8 and 14: the witness infringes Art. 14(a). -/
theorem witness_insiderDealing :
    (Conduct.deal boardMemberSale).infringesArt14 ⟨2026, 12, 11⟩ = true := by decide

/-- Non-vacuity of Art. 9: a market maker in the normal course is not caught. -/
theorem witness_marketMaker :
    ({ boardMemberSale with legitimate := [.marketMaker true] } : Dealing).insiderDealing =
      false := by decide

end EuLaw.Finance.MarketAbuse
