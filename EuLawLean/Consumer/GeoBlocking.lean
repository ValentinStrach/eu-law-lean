import EuLawLean.InternalMarket.ServicesDirective
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2018/302 on unjustified geo-blocking (Geo-blocking Regulation)

Regulation (EU) 2018/302 of the European Parliament and of the Council of 28 February 2018 on
addressing unjustified geo-blocking and other forms of discrimination based on customers'
nationality, place of residence or place of establishment within the internal market and
amending Regulations (EC) No 2006/2004 and (EU) 2017/2394 and Directive 2009/22/EC,
OJ L 60 I, 2.3.2018, p. 1, ELI <http://data.europa.eu/eli/reg/2018/302/oj>, CELEX 32018R0302.
Version used: the original text (32018R0302), retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the original text is the text in force.
References to Regulation (EU) No 330/2010 (Art. 6) are read as references to its successor, the
vertical block exemption Regulation (EU) 2022/720 recorded in `EuLaw.Competition.BlockExemptions`;
Regulation (EC) No 2006/2004 (Art. 10(1)) was repealed by Regulation (EU) 2017/2394 (footnote 20
of the Regulation). This does not change the model.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: purpose (1); purely internal situations, where all the relevant elements of the
  transaction are confined to one Member State, are excluded (2; recital 7); the activities of
  Art. 2(2) of the Services Directive 2006/123/EC are excluded (3), reusing
  `EuLaw.InternalMarket.ServicesDirective.Field.excludedArt2_2` (financial, transport including
  passenger tickets (recital 9), healthcare, audiovisual (recital 8), gambling, and the others);
  taxation (4) and copyright (5) are without prejudice; compliance alone does not mean that the
  trader directs activities to the consumer's Member State under Rome I and Brussels Ia (6);
  Art. 20(2) of the Services Directive applies residually (7), reusing
  `ServicesDirective.accessConditionLawful`. The Court noted in Verein für Konsumenteninformation
  v Deutsche Bahn (C-28/18, para. 36) that the Regulation excludes transport services and applies
  only from 3 December 2018.
* Art. 2: consumer (12), customer (13: a consumer who is a national or resident of a Member State,
  or an undertaking established in a Member State, receiving or seeking to receive within the
  Union for the sole purpose of end use), goods (15: items sold by way of execution excluded),
  electronically supplied services (1, an input); the payment definitions (2) to (11) are those of
  Regulation 2015/751 and Directive 2015/2366 and are inputs.
* Art. 3: no blocking or limiting of access to an online interface (1) and no redirection without
  explicit consent (2, first subparagraph); after consented redirection the original version
  remains easily accessible (2, second subparagraph); exception where necessary to comply with
  Union law or national law in accordance with Union law (3, first subparagraph), with a duty to
  give a clear and specific explanation in the language of the interface first sought (3, second
  subparagraph).
* Art. 4: no different general conditions of access in the three situations of (1)(a) goods
  delivered to, or collected in, a Member State where the trader offers delivery or collection,
  (1)(b) electronically supplied services other than those whose main feature is access to
  copyright protected works, (1)(c) services received in a physical location within the territory
  of a Member State where the trader operates; differing conditions offered on a non-discriminatory
  basis to a territory or a group are allowed (2; recital 27); no obligation to comply with the
  customer's non-contractual national requirements or to inform about them (3); VAT-exempt small
  enterprises are released from (1)(b) only (4; recital 30); specific Union or national law
  preventing sale (5, first subparagraph) and national book price laws as to prices (5, second
  subparagraph).
* Art. 5: within the means of payment accepted, no different conditions for reasons of the
  customer's nationality, residence or establishment or of the location of the payment account,
  the place of establishment of the payment service provider or the place of issue of the payment
  instrument within the Union, for electronic credit transfers, direct debits or card payments in
  the same brand and category, with authentication fulfilled and in an accepted currency (1);
  withholding delivery until confirmation of initiation, where objectively justified (2; recital
  33); charges for cards whose interchange fees are not regulated under Chapter II of Regulation
  2015/751 and for payment services outside Regulation 260/2012, subject to national prohibitions
  or limits under Art. 62(5) of Directive 2015/2366 and to the trader's direct costs (3).
* Art. 6: agreements restricting active sales, and passive sales restrictions on transactions
  outside Arts. 3 to 5, are not affected (1); provisions on passive sales obliging the trader to
  breach Arts. 3, 4 or 5 are automatically void (2; recital 34).
* Art. 7: designation of enforcement bodies, effective, proportionate and dissuasive measures,
  communication to the Commission (inputs).
* Art. 8: designation of a body for practical assistance to consumers (input).
* Art. 9: review by 23 March 2020 and every five years thereafter.
* Art. 10: the Regulation is added to the Annexes of Regulation 2006/2004 (point 22) and Regulation
  2017/2394 (point 27) only when the customer is a consumer, and to Annex I of Directive 2009/22/EC
  (point 16) without that restriction.
* Art. 11: entry into force on the twentieth day following publication of 2 March 2018, that is
  22 March 2018 (reusing `EuLaw.Institutions.OfficialJournal.entryIntoForce`); application from
  3 December 2018; Art. 6 applies to provisions of agreements concluded before 2 March 2018 that
  comply with Art. 101 TFEU and equivalent national competition rules only from 23 March 2020.

## Assumptions

* Whether a measure is "for reasons related to" a protected ground is an input (`Ground`); a
  measure taken for any other reason is `Ground.neutral`.
* A natural person acting for trade purposes is treated as an undertaking for Art. 2(13).
* The three payment-location grounds of Art. 5(1) count only where the account, provider or place
  of issue is within the Union; they do not trigger Arts. 3 or 4, which name only nationality,
  residence and establishment.
* Art. 3(3) also lifts the duty of Art. 3(2), second subparagraph, since it disapplies "the
  prohibitions set out in paragraphs 1 and 2". The explanation duty of Art. 3(3) is a separate
  duty and does not revive the prohibitions.
* Art. 5(3) is modelled as worded: a charge meeting its conditions is not prevented by Art. 5(1).
  Recital 32 speaks of "non-discriminatory charges"; the article does not say so.
  I read a national limit as restricting the exception to the amount the applicable law permits
  (recital 32). A ceiling in cents is an input for this transaction, after applying any national
  calculation. No specific Member State's law is assumed. Non-monetary restrictions are outside
  the model.
* Art. 5(3): the two bases for charges correspond to the two exclusions in Art. 62(4) of
  Directive 2015/2366 (02015L2366-20250117). Apply the interchange-fee test to card payments.
  Otherwise, the ordinary exclusion of cards from Regulation 260/2012 under its Art. 1(2)(c)
  (02012R0260-20240408) would allow charges even for cards with regulated interchange fees.
  Classify a card used only to generate a transfer or direct debit by that underlying method.
* Art. 4(3) concerns non-contractual national requirements; the absence of an obligation to
  deliver cross-border follows from the wording of Art. 4(1)(a) (delivery to a place the trader
  offers) and recital 28, not from Art. 4(3).
* Taxation (Art. 1(4)) is not an exclusion from scope: `Field.taxation` is not caught by Art. 2(2)
  of the Services Directive, and Art. 1(4) only reserves the tax rules.
* Explicit consent to redirection, once given, is valid for later visits and may be withdrawn
  (recital 20); the model takes consent at the time of the visit as an input.
* Bundles (recital 10) are not modelled.
-/

namespace EuLaw.Consumer.GeoBlocking

open EuLaw.Time
open EuLaw.InternalMarket.ServicesDirective (Field Author accessConditionLawful)

/-! ## Dates: Arts. 9 and 11 -/

/-- Art. 11(1): publication in OJ L 60 I of 2 March 2018. -/
def publication : Date := ⟨2018, 3, 2⟩

/-- Art. 11(1), first subparagraph: entry into force on the twentieth day following publication. -/
def inForceDate : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 11(1), first subparagraph: entry into force on 22 March 2018. -/
theorem inForceDate_eq : inForceDate = ⟨2018, 3, 22⟩ := by decide

/-- Art. 11(1), second subparagraph: application from 3 December 2018. -/
def applicationDate : Date := ⟨2018, 12, 3⟩

/-- Art. 11(2): agreements concluded before 2 March 2018 may be grandfathered. -/
def grandfatherCutoff : Date := ⟨2018, 3, 2⟩

/-- Art. 11(2): Art. 6 applies to grandfathered provisions from 23 March 2020. -/
def grandfatherStart : Date := ⟨2020, 3, 23⟩

/-- Art. 11(1): the Regulation applies on date `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 11: entry into force precedes application. -/
theorem inForce_lt_application : inForceDate < applicationDate := by decide

/-- Art. 9(1): the `n`th Commission report is due by 23 March of 2020 + 5n. -/
def reviewDate (n : Nat) : Date := ⟨2020 + 5 * n, 3, 23⟩

/-- Art. 9(1): each report falls five years after the previous one, so reports are in order. -/
theorem reviewDate_key_lt (n : Nat) : (reviewDate n).key < (reviewDate (n + 1)).key := by
  simp only [reviewDate, Date.key]
  omega

/-! ## Grounds of discrimination: Arts. 3(1), 4(1) and 5(1) -/

/-- Arts. 3(1), 4(1) and 5(1): the reason for which the trader treats the customer differently. -/
inductive Ground where
  /-- Arts. 3 to 5: the customer's nationality. -/
  | nationality
  /-- Arts. 3 to 5: the customer's place of residence. -/
  | residence
  /-- Arts. 3 to 5: the customer's place of establishment. -/
  | establishment
  /-- Art. 5(1): the location of the payment account. -/
  | accountLocation
  /-- Art. 5(1): the place of establishment of the payment service provider. -/
  | pspEstablishment
  /-- Art. 5(1): the place of issue of the payment instrument. -/
  | instrumentIssue
  /-- Any other reason (not caught by the Regulation). -/
  | neutral
  deriving DecidableEq, Repr

/-- Arts. 3(1), 3(2) and 4(1): nationality, place of residence or place of establishment. -/
def Ground.customerGround : Ground → Bool
  | .nationality | .residence | .establishment => true
  | _ => false

/-- Art. 5(1): the three payment-location grounds. -/
def Ground.paymentLocation : Ground → Bool
  | .accountLocation | .pspEstablishment | .instrumentIssue => true
  | _ => false

/-- Helper for Arts. 3 to 5: a payment-location ground is not a customer ground. -/
theorem Ground.customerGround_of_paymentLocation (g : Ground) (h : g.paymentLocation = true) :
    g.customerGround = false := by
  cases g <;> simp_all [Ground.paymentLocation, Ground.customerGround]

/-! ## Scope: Arts. 1 and 2 -/

/-- Art. 2(12) and (13): the person seeking access. -/
structure Customer where
  /-- Art. 2(12): a natural person. -/
  naturalPerson : Bool
  /-- Art. 2(12): acting for purposes of a trade, business, craft or profession. -/
  actsForTrade : Bool
  /-- Art. 2(13): a consumer who is a national of, or resides in, a Member State. -/
  nationalOrResidentOfMS : Bool := true
  /-- Art. 2(13): an undertaking established in a Member State. -/
  establishedInMS : Bool := true
  /-- Art. 2(13): receives the service or purchases the good, or seeks to, within the Union. -/
  withinUnion : Bool := true
  /-- Art. 2(13): for the sole purpose of end use (not resale). -/
  endUseOnly : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(12): a consumer is a natural person acting outside his or her trade. -/
def Customer.isConsumer (c : Customer) : Bool := c.naturalPerson && !c.actsForTrade

/-- Art. 2(13): the person is a customer within the meaning of the Regulation. -/
def Customer.isCustomer (c : Customer) : Bool :=
  (if c.isConsumer then c.nationalOrResidentOfMS else c.establishedInMS) &&
    c.withinUnion && c.endUseOnly

/-- Art. 1(3) and Art. 2(15), (17): what is offered, goods or a service in a field of the
    Services Directive. -/
inductive Subject where
  /-- Art. 2(15): goods. -/
  | goods
  /-- Art. 2(17): a service, in the field `f` of Art. 2 of Directive 2006/123/EC. -/
  | service (f : Field)
  deriving DecidableEq, Repr

/-- Art. 1(3): the activities referred to in Art. 2(2) of Directive 2006/123/EC are excluded. -/
def Subject.excludedArt1_3 : Subject → Bool
  | .goods => false
  | .service f => f.excludedArt2_2

/-- Arts. 1 and 11: the transaction context common to Arts. 3, 4 and 5. -/
structure Context where
  /-- Art. 2(13): the customer. -/
  customer : Customer
  /-- Art. 1(3): the goods or service. -/
  subject : Subject
  /-- Art. 1(2): all relevant elements are confined within one Member State. -/
  purelyInternal : Bool := false
  /-- Art. 11(1): the date of the conduct. -/
  date : Date := ⟨2026, 12, 11⟩
  deriving DecidableEq, Repr

/-- Arts. 1(2), 1(3), 2(13) and 11(1): the Regulation applies to the context. -/
def Context.inScope (x : Context) : Bool :=
  applies x.date && x.customer.isCustomer && !x.purelyInternal && !x.subject.excludedArt1_3

/-- Art. 1(3): an excluded activity is out of scope. -/
theorem Context.inScope_of_excluded (x : Context) (h : x.subject.excludedArt1_3 = true) :
    x.inScope = false := by
  simp [Context.inScope, h]

/-- Art. 1(2): a purely internal situation is out of scope. -/
theorem Context.inScope_of_internal (x : Context) (h : x.purelyInternal = true) :
    x.inScope = false := by
  simp [Context.inScope, h]

/-- Art. 2(13): a buyer who is not a customer (for instance a reseller) is out of scope. -/
theorem Context.inScope_of_notCustomer (x : Context) (h : x.customer.isCustomer = false) :
    x.inScope = false := by
  simp [Context.inScope, h]

/-- Art. 11(1): before 3 December 2018 nothing applies. -/
theorem Context.inScope_of_early (x : Context) (h : applies x.date = false) :
    x.inScope = false := by
  simp [Context.inScope, h]

/-- Art. 1(3): every activity excluded by Art. 2(2) of the Services Directive is out of scope,
    whatever the customer and date. -/
theorem excluded_fields (c : Customer) (f : Field) (h : f.excludedArt2_2 = true) (p : Bool)
    (d : Date) : (Context.mk c (.service f) p d).inScope = false :=
  Context.inScope_of_excluded _ h

/-- Art. 1(6): whether the trader directs activities to the consumer's Member State depends on
    other evidence; compliance with Arts. 3 to 5 is not, on its own, such evidence. -/
def directsActivities (otherEvidence : Bool) (_compliesArts3to5 : Bool) : Bool := otherEvidence

/-- Art. 1(6): compliance alone never makes the trader direct activities to the consumer's
    Member State. -/
theorem compliance_not_directing (b : Bool) :
    directsActivities false true = false ∧ directsActivities b true = directsActivities b false :=
  ⟨rfl, rfl⟩

/-- Art. 1(7) with Art. 20(2) of Directive 2006/123/EC: outside the specific situations of this
    Regulation, a difference in the general conditions of access based on the recipient's
    nationality or residence is lawful only if directly justified by objective criteria. -/
def residualDifferenceLawful (objectivelyJustified : Bool) : Bool :=
  accessConditionLawful .provider true objectivelyJustified

/-- Art. 1(7): the residual test is exactly objective justification. -/
theorem residualDifferenceLawful_eq (j : Bool) : residualDifferenceLawful j = j := by
  cases j <;> rfl

/-! ## Art. 3: access to online interfaces -/

/-- Art. 3(1) and (2): what the trader does when the customer seeks access to its online
    interface (Art. 2(16)). -/
inductive Conduct where
  /-- Full access to the interface first sought. -/
  | fullAccess
  /-- Art. 3(1): blocking or limiting access, by technological measures or otherwise. -/
  | blockOrLimit
  /-- Art. 3(2): redirection to a version specific to customers of a nationality, residence or
      establishment, with or without the customer's explicit consent, the original version
      remaining easily accessible or not. -/
  | redirect (explicitConsent originalEasilyAccessible : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(3): the conduct blocks, limits or redirects. -/
def Conduct.restrictive : Conduct → Bool
  | .fullAccess => false
  | _ => true

/-- Art. 3: a case of access to an online interface. -/
structure InterfaceCase where
  /-- Arts. 1, 2 and 11: the context. -/
  ctx : Context
  /-- Art. 3(1), (2): the trader's conduct. -/
  conduct : Conduct
  /-- Art. 3(1), (2): the reason for it. -/
  reason : Ground
  /-- Art. 3(3): the conduct is necessary to comply with Union law, or national law in accordance
      with Union law, to which the trader's activities are subject. -/
  legalRequirement : Bool := false
  /-- Art. 3(3), second subparagraph: a clear and specific explanation was given. -/
  explanationGiven : Bool := false
  /-- Art. 3(3), second subparagraph: in the language of the interface first sought. -/
  explanationInOriginalLanguage : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2), first subparagraph: the trader blocks, limits or redirects without explicit
    consent, for a customer ground, outside the exception of Art. 3(3). -/
def InterfaceCase.prohibited (c : InterfaceCase) : Bool :=
  c.ctx.inScope && c.reason.customerGround && !c.legalRequirement &&
    match c.conduct with
    | .fullAccess => false
    | .blockOrLimit => true
    | .redirect consent _ => !consent

/-- Art. 3(2), second subparagraph: after consented redirection, the original version must remain
    easily accessible. -/
def InterfaceCase.originalAccessBreach (c : InterfaceCase) : Bool :=
  c.ctx.inScope && c.reason.customerGround && !c.legalRequirement &&
    match c.conduct with
    | .redirect true accessible => !accessible
    | _ => false

/-- Art. 3(3), second subparagraph: where the exception is used, a clear and specific explanation
    must be given in the language of the interface first sought. -/
def InterfaceCase.explanationBreach (c : InterfaceCase) : Bool :=
  c.ctx.inScope && c.reason.customerGround && c.legalRequirement && c.conduct.restrictive &&
    !(c.explanationGiven && c.explanationInOriginalLanguage)

/-- Art. 3: the trader complies with every duty of the article. -/
def InterfaceCase.compliant (c : InterfaceCase) : Bool :=
  !c.prohibited && !c.originalAccessBreach && !c.explanationBreach

/-- Art. 3: out of scope, the trader always complies. -/
theorem InterfaceCase.compliant_of_not_inScope (c : InterfaceCase) (h : c.ctx.inScope = false) :
    c.compliant = true := by
  simp [InterfaceCase.compliant, InterfaceCase.prohibited, InterfaceCase.originalAccessBreach,
    InterfaceCase.explanationBreach, h]

/-- Art. 3(1): blocking for a customer ground, without a legal requirement, is prohibited. -/
theorem art3_block (c : InterfaceCase) (hs : c.ctx.inScope = true)
    (hg : c.reason.customerGround = true) (hl : c.legalRequirement = false)
    (hc : c.conduct = .blockOrLimit) : c.prohibited = true := by
  simp [InterfaceCase.prohibited, hs, hg, hl, hc]

/-- Art. 3(2): explicit consent lifts the prohibition on redirection (but never on blocking). -/
theorem art3_consent (c : InterfaceCase) (a : Bool) (hc : c.conduct = .redirect true a) :
    c.prohibited = false := by
  simp [InterfaceCase.prohibited, hc]

/-- Art. 3(3): a legal requirement lifts both prohibitions of Art. 3(1) and (2). -/
theorem art3_legal (c : InterfaceCase) (hl : c.legalRequirement = true) :
    c.prohibited = false ∧ c.originalAccessBreach = false := by
  simp [InterfaceCase.prohibited, InterfaceCase.originalAccessBreach, hl]

/-- Art. 3: a reason other than nationality, residence or establishment is not caught. -/
theorem art3_neutral (c : InterfaceCase) (h : c.reason.customerGround = false) :
    c.compliant = true := by
  simp [InterfaceCase.compliant, InterfaceCase.prohibited, InterfaceCase.originalAccessBreach,
    InterfaceCase.explanationBreach, h]

/-! ## Art. 4: access to goods or services -/

/-- Art. 4(1): the situation in which the customer seeks to buy. -/
inductive Situation where
  /-- Art. 4(1)(a): goods delivered to, or collected at an agreed location in, a Member State
      where the trader offers delivery or collection in its general conditions of access; Art.
      2(15): items sold by way of execution are not goods. -/
  | goodsDelivery (inOfferedArea executionSale : Bool)
  /-- Art. 4(1)(b): electronically supplied services (Art. 2(1)), whose main feature may be access
      to and use of copyright protected works or other protected subject matter. -/
  | electronicService (copyrightMainFeature : Bool)
  /-- Art. 4(1)(c): services other than electronically supplied services, received in a physical
      location within the territory of a Member State where the trader operates. -/
  | onSiteService (inTerritoryWhereTraderOperates : Bool)
  /-- Any other situation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (c): the situation is one of the three covered. -/
def Situation.covered : Situation → Bool
  | .goodsDelivery offered execution => offered && !execution
  | .electronicService copyright => !copyright
  | .onSiteService inTerritory => inTerritory
  | .other => false

/-- Art. 4(4): the situation is that of point (b). -/
def Situation.isElectronic : Situation → Bool
  | .electronicService _ => true
  | _ => false

/-- Art. 4(1) and (2): how the trader treats the customer. -/
inductive Treatment where
  /-- The same general conditions of access as for other customers. -/
  | same
  /-- Art. 4(2): differing conditions offered to a territory or group on a non-discriminatory
      basis, open to any customer. -/
  | openTerritorialOffer
  /-- Art. 4(1): different general conditions of access (Art. 2(14)), including refusal; `priceOnly`
      when only the net sale price differs. -/
  | different (priceOnly : Bool)
  deriving DecidableEq, Repr

/-- Art. 4: a case of access to goods or services. -/
structure AccessCase where
  /-- Arts. 1, 2 and 11: the context. -/
  ctx : Context
  /-- Art. 4(1): the situation. -/
  situation : Situation
  /-- Art. 4(1), (2): the treatment. -/
  treatment : Treatment
  /-- Art. 4(1): the reason for it. -/
  reason : Ground
  /-- Art. 4(4): the trader is exempt from VAT under Chapter 1 of Title XII of Directive
      2006/112/EC (special scheme for small enterprises). -/
  vatSmeExempt : Bool := false
  /-- Art. 4(5), first subparagraph: a specific provision of Union law, or national law in
      accordance with Union law, prevents the sale to these customers or territories. -/
  lawPreventsSale : Bool := false
  /-- Art. 4(5), second subparagraph: books, where national law in accordance with Union law
      requires different prices in certain territories. -/
  bookPriceLaw : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(4) and (5), first subparagraph: the prohibition does not apply. -/
def AccessCase.exempt (c : AccessCase) : Bool :=
  (c.vatSmeExempt && c.situation.isElectronic) || c.lawPreventsSale

/-- Art. 4(1), read with (2), (4) and (5): the trader applies prohibited different general
    conditions of access. -/
def AccessCase.breach (c : AccessCase) : Bool :=
  c.ctx.inScope && c.reason.customerGround && c.situation.covered && !c.exempt &&
    match c.treatment with
    | .same => false
    | .openTerritorialOffer => false
    | .different priceOnly => !(c.bookPriceLaw && priceOnly)

/-- Art. 4(3): mere compliance with Art. 4(1) does not oblige the trader to comply with the
    non-contractual national legal requirements of the customer's Member State. -/
def mustMeetCustomerStateRules (_compliesArt4_1 : Bool) : Bool := false

/-- Art. 4(3): nor to inform customers about those requirements. -/
def mustInformOfCustomerStateRules (_compliesArt4_1 : Bool) : Bool := false

/-- Art. 4(3): compliance with Art. 4(1) brings no such obligation. -/
theorem art4_3 (b : Bool) :
    mustMeetCustomerStateRules b = false ∧ mustInformOfCustomerStateRules b = false := ⟨rfl, rfl⟩

/-- Art. 4: out of scope there is no breach. -/
theorem AccessCase.breach_of_not_inScope (c : AccessCase) (h : c.ctx.inScope = false) :
    c.breach = false := by
  simp [AccessCase.breach, h]

/-- Art. 4(1): the core prohibition; a covered situation, a customer ground, no exemption and a
    difference other than a book price required by law is a breach. -/
theorem art4_breach (c : AccessCase) (hs : c.ctx.inScope = true)
    (hg : c.reason.customerGround = true) (hc : c.situation.covered = true)
    (he : c.exempt = false) (p : Bool) (ht : c.treatment = .different p)
    (hb : (c.bookPriceLaw && p) = false) : c.breach = true := by
  simp [AccessCase.breach, hs, hg, hc, he, ht, hb]

/-- Art. 4(2): a differing offer open to all customers on a non-discriminatory basis is never a
    breach. -/
theorem art4_2 (c : AccessCase) (h : c.treatment = .openTerritorialOffer) : c.breach = false := by
  simp [AccessCase.breach, h]

/-- Art. 4(1)(a) and recital 28: refusing delivery to a Member State the trader does not offer
    delivery to is not a breach; there is no obligation to deliver cross-border. -/
theorem art4_no_delivery_duty (c : AccessCase) (e : Bool)
    (h : c.situation = .goodsDelivery false e) : c.breach = false := by
  simp [AccessCase.breach, Situation.covered, h]

/-- Art. 4(1)(b): electronically supplied copyright content is not a covered situation. -/
theorem art4_copyright (c : AccessCase) (h : c.situation = .electronicService true) :
    c.breach = false := by
  simp [AccessCase.breach, Situation.covered, h]

/-- Art. 4(4): the VAT small-enterprise exemption only matters for point (b). -/
theorem art4_4_only_b (c : AccessCase) (h : c.situation.isElectronic = false) :
    ({ c with vatSmeExempt := true } : AccessCase).breach = c.breach := by
  simp [AccessCase.breach, AccessCase.exempt, h]

/-- Art. 4(5): a legal impediment always lifts the prohibition. -/
theorem art4_5 (c : AccessCase) : ({ c with lawPreventsSale := true } : AccessCase).breach = false := by
  simp [AccessCase.breach, AccessCase.exempt]

/-- Art. 4: a payment-location reason alone does not trigger Art. 4. -/
theorem art4_paymentGround (c : AccessCase) (h : c.reason.paymentLocation = true) :
    c.breach = false := by
  simp [AccessCase.breach, Ground.customerGround_of_paymentLocation _ h]

/-! ## Art. 5: non-discrimination for reasons related to payment -/

/-- Art. 5(1)(a): the payment method. -/
inductive Method where
  /-- Art. 2(11): credit transfer. -/
  | creditTransfer
  /-- Art. 2(10): direct debit. -/
  | directDebit
  /-- Art. 2(3): a card-based payment instrument, within a brand (Art. 2(4)) and category the
      trader accepts or not. -/
  | card (acceptedBrandAndCategory : Bool)
  /-- Any other means (cash, cheque). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): credit transfer, direct debit, or a card in the same brand and category. -/
def Method.qualifies : Method → Bool
  | .creditTransfer | .directDebit => true
  | .card same => same
  | .other => false

/-- Art. 5(3): the basis of a charge for the use of a payment instrument. -/
inductive ChargeBasis where
  /-- Art. 5(3): a card-based instrument whose interchange fees are not regulated under Chapter II
      of Regulation (EU) 2015/751. -/
  | unregulatedCard
  /-- Art. 5(3): a payment service to which Regulation (EU) No 260/2012 does not apply. -/
  | outsideReg260
  /-- Any other instrument (not covered by Art. 5(3)). -/
  | regulated
  deriving DecidableEq, Repr

/-- Art. 5(3), read with Art. 62(4) PSD2: the service limb is for credit transfers and
    direct debits. A card payment must satisfy the interchange-fee test. -/
def ChargeBasis.exemptFor : Method → ChargeBasis → Bool
  | .card _, .unregulatedCard => true
  | .creditTransfer, .outsideReg260 | .directDebit, .outsideReg260 => true
  | _, _ => false

/-- Art. 5(1) to (3): the payment condition applied. -/
inductive PaymentCondition where
  /-- The same conditions as for other customers. -/
  | same
  /-- Art. 5(2): withholding delivery until confirmation that the payment was properly
      initiated, objectively justified or not. -/
  | withholdUntilConfirmed (objectivelyJustified : Bool)
  /-- Art. 5(3): a charge (in cents), against the trader's direct cost (in cents), on a basis,
      subject to a national ban or a transaction-specific ceiling under Art. 62(5) of
      Directive 2015/2366. An absent ceiling leaves the direct-cost cap in place. -/
  | charge (amountCents directCostCents : Nat) (basis : ChargeBasis) (nationalBan : Bool)
      (nationalCapCents : Option Nat := none)
  /-- Art. 5(1): any other different condition, including refusal of the transaction. -/
  | different
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): the condition is not prevented by Art. 5(1). -/
def PaymentCondition.allowed (m : Method) : PaymentCondition → Bool
  | .same => true
  | .withholdUntilConfirmed justified => justified
  | .charge amount cost basis ban cap =>
    basis.exemptFor m && !ban && decide (amount ≤ min cost (cap.getD cost))
  | .different => false

/-- Art. 5: a payment case. -/
structure PaymentCase where
  /-- Arts. 1, 2 and 11: the context. -/
  ctx : Context
  /-- Art. 5(1)(a): the method. -/
  method : Method
  /-- Art. 5(1): the means of payment is within the range the trader accepts. -/
  meansAccepted : Bool := true
  /-- Art. 5(1)(a): an electronic transaction. -/
  electronic : Bool := true
  /-- Art. 5(1)(b): authentication requirements of Directive 2015/2366 are fulfilled. -/
  authenticated : Bool := true
  /-- Art. 5(1)(c): in a currency the trader accepts. -/
  currencyAccepted : Bool := true
  /-- Art. 5(1): the account, provider or place of issue is within the Union. -/
  locationInUnion : Bool := true
  /-- Art. 5(1): the reason for the condition. -/
  reason : Ground
  /-- Art. 5(1) to (3): the condition. -/
  condition : PaymentCondition
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (c): the transaction is one Art. 5 protects. -/
def PaymentCase.qualifies (c : PaymentCase) : Bool :=
  c.meansAccepted && c.electronic && c.method.qualifies && c.authenticated && c.currencyAccepted

/-- Art. 5(1): the reason is one of the six grounds, the payment-location grounds within the
    Union. -/
def PaymentCase.reasonCaught (c : PaymentCase) : Bool :=
  c.reason.customerGround || (c.reason.paymentLocation && c.locationInUnion)

/-- Art. 5(1), read with (2) and (3): the trader applies prohibited different payment
    conditions. -/
def PaymentCase.breach (c : PaymentCase) : Bool :=
  c.ctx.inScope && c.qualifies && c.reasonCaught && !(c.condition.allowed c.method)

/-- Art. 5: out of scope there is no breach. -/
theorem PaymentCase.breach_of_not_inScope (c : PaymentCase) (h : c.ctx.inScope = false) :
    c.breach = false := by
  simp [PaymentCase.breach, h]

/-- Art. 5(1): refusing a qualifying payment because the card was issued in another Member State
    is a breach. -/
theorem art5_core (c : PaymentCase) (hs : c.ctx.inScope = true) (hq : c.qualifies = true)
    (hr : c.reason = .instrumentIssue) (hu : c.locationInUnion = true)
    (hc : c.condition = .different) : c.breach = true := by
  simp [PaymentCase.breach, PaymentCase.reasonCaught, Ground.customerGround,
    Ground.paymentLocation, PaymentCondition.allowed, hs, hq, hr, hu, hc]

/-- Art. 5(1) and recital 32: the trader remains free to choose which means of payment it accepts;
    outside that range there is no breach. -/
theorem art5_means (c : PaymentCase) (h : c.meansAccepted = false) : c.breach = false := by
  simp [PaymentCase.breach, PaymentCase.qualifies, h]

/-- Art. 5(2): objectively justified withholding is never a breach. -/
theorem art5_2 (c : PaymentCase) (h : c.condition = .withholdUntilConfirmed true) :
    c.breach = false := by
  simp [PaymentCase.breach, PaymentCondition.allowed, h]

/-- Art. 5(3): an allowed charge never exceeds the trader's direct cost, even if a national
    limit is higher. -/
theorem art5_3_cap (m : Method) (a k : Nat) (b : ChargeBasis) (ban : Bool)
    {cap : Option Nat} (h : (PaymentCondition.charge a k b ban cap).allowed m = true) : a ≤ k := by
  simp only [PaymentCondition.allowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.2 (Nat.min_le_left _ _)

/-- Art. 5(3): an allowed charge also respects any lower national ceiling. -/
theorem art5_3_national_cap (m : Method) (a k limit : Nat) (b : ChargeBasis) (ban : Bool)
    (h : (PaymentCondition.charge a k b ban (some limit)).allowed m = true) : a ≤ limit := by
  simp only [PaymentCondition.allowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.2 (Nat.min_le_right k limit)

/-- Art. 5(3): a national ban under Art. 62(5) of Directive 2015/2366 removes the charge
    exception regardless of any monetary ceiling. -/
theorem art5_3_ban (m : Method) (a k : Nat) (b : ChargeBasis) (cap : Option Nat := none) :
    (PaymentCondition.charge a k b true cap).allowed m = false := by
  simp [PaymentCondition.allowed]

/-- Art. 5(3): being outside Regulation 260/2012 alone never justifies a card surcharge. -/
theorem art5_3_card_basis (same : Bool) (a k : Nat) (b : ChargeBasis) (ban : Bool)
    {cap : Option Nat}
    (h : (PaymentCondition.charge a k b ban cap).allowed (.card same) = true) :
    b = .unregulatedCard := by
  cases b <;> simp_all [PaymentCondition.allowed, ChargeBasis.exemptFor]

/-- Art. 5(3): lowering a charge while keeping both ceilings fixed preserves the exception. -/
theorem art5_3_mono (m : Method) (a a' k : Nat) (b : ChargeBasis) (ban : Bool) (ha : a' ≤ a)
    {cap : Option Nat} (h : (PaymentCondition.charge a k b ban cap).allowed m = true) :
    (PaymentCondition.charge a' k b ban cap).allowed m = true := by
  simp only [PaymentCondition.allowed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans ha h.2⟩

/-- Art. 5(1): a payment-location ground outside the Union is not caught. -/
theorem art5_outsideUnion (c : PaymentCase) (hr : c.reason.paymentLocation = true)
    (hu : c.locationInUnion = false) : c.breach = false := by
  simp [PaymentCase.breach, PaymentCase.reasonCaught,
    Ground.customerGround_of_paymentLocation _ hr, hu]

/-! ## Art. 6: agreements on passive sales -/

/-- Art. 6: the kind of sales restriction (within the meaning of Regulation 330/2010). -/
inductive SalesRestriction where
  /-- Art. 6(1): a restriction of active sales. -/
  | active
  /-- Art. 6(1), (2): a restriction of passive sales. -/
  | passive
  deriving DecidableEq, Repr

/-- Art. 6(2): the restriction concerns passive sales. -/
def SalesRestriction.isPassive : SalesRestriction → Bool
  | .passive => true
  | .active => false

/-- Art. 6: a provision of an agreement imposing obligations on a trader. -/
structure Provision where
  /-- Art. 6(1), (2): active or passive sales. -/
  restriction : SalesRestriction
  /-- Art. 6(2): it obliges the trader to act in violation of Art. 3, 4 or 5. -/
  requiresBreachOfArts3to5 : Bool
  /-- Art. 11(2): the date the agreement was concluded. -/
  concluded : Date
  /-- Art. 11(2): it complies with Art. 101 TFEU and equivalent national competition law. -/
  competitionCompliant : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the date from which Art. 6 applies to the provision. -/
def Provision.art6Start (p : Provision) : Date :=
  if decide (p.concluded < grandfatherCutoff) && p.competitionCompliant then grandfatherStart
  else applicationDate

/-- Art. 6(2): the provision is automatically void on date `d`. -/
def Provision.voidArt6_2 (p : Provision) (d : Date) : Bool :=
  p.restriction.isPassive && p.requiresBreachOfArts3to5 && decide (p.art6Start ≤ d)

/-- Art. 11: Art. 6 never applies before the general date of application. -/
theorem Provision.application_le_art6Start (p : Provision) : applicationDate ≤ p.art6Start := by
  unfold Provision.art6Start
  split
  · decide
  · decide

/-- Art. 6(2): once void, a provision stays void. -/
theorem Provision.void_mono (p : Provision) {d d' : Date} (hd : d ≤ d')
    (h : p.voidArt6_2 d = true) : p.voidArt6_2 d' = true := by
  simp only [Provision.voidArt6_2, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hd⟩

/-- Art. 6(1): active sales restrictions are never void under Art. 6(2). -/
theorem Provision.active_not_void (p : Provision) (h : p.restriction = .active) (d : Date) :
    p.voidArt6_2 d = false := by
  simp [Provision.voidArt6_2, SalesRestriction.isPassive, h]

/-- Art. 6(1): passive sales restrictions on transactions outside Arts. 3 to 5 are not affected. -/
theorem Provision.outside_not_void (p : Provision) (h : p.requiresBreachOfArts3to5 = false)
    (d : Date) : p.voidArt6_2 d = false := by
  simp [Provision.voidArt6_2, h]

/-- Art. 6(2): nothing is void before 3 December 2018. -/
theorem Provision.not_void_early (p : Provision) (d : Date) (h : d < applicationDate) :
    p.voidArt6_2 d = false := by
  have h1 := p.application_le_art6Start
  have h2 : ¬ (p.art6Start ≤ d) := by
    intro h3
    exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h (Nat.le_trans h1 h3))
  simp [Provision.voidArt6_2, h2]

/-! ## Arts. 7, 8 and 10: enforcement and assistance -/

/-- Arts. 7 and 8: the measures a Member State must take. -/
structure MemberStateMeasures where
  /-- Art. 7(1): a body responsible for adequate and effective enforcement is designated. -/
  enforcementBody : Bool
  /-- Art. 7(2): rules on measures, effective, proportionate and dissuasive, are laid down and
      implemented. -/
  effectiveMeasures : Bool
  /-- Art. 7(3): the measures are communicated to the Commission. -/
  communicated : Bool
  /-- Art. 8: a body providing practical assistance to consumers is designated. -/
  assistanceBody : Bool
  deriving DecidableEq, Repr

/-- Arts. 7 and 8: the Member State has met its duties. -/
def MemberStateMeasures.compliant (m : MemberStateMeasures) : Bool :=
  m.enforcementBody && m.effectiveMeasures && m.communicated && m.assistanceBody

/-- Art. 10(1) and (2): the consumer protection cooperation Regulations cover infringements only
    when the customer is a consumer. -/
def cpcCovered (c : Customer) : Bool := c.isConsumer

/-- Art. 10(3): Annex I of Directive 2009/22/EC lists the Regulation without that restriction. -/
def injunctionsListed (_ : Customer) : Bool := true

/-- Art. 10: a business customer is outside CPC cooperation but the Regulation is still listed
    for injunctions. -/
theorem art10_business (c : Customer) (h : c.actsForTrade = true) :
    cpcCovered c = false ∧ injunctionsListed c = true := by
  simp [cpcCovered, Customer.isConsumer, h, injunctionsListed]

/-! ## Non-vacuity witnesses and counterexamples -/

/-- Art. 2(12) and (13): a consumer resident in a Member State, buying in December 2026. -/
def witnessConsumer : Customer := { naturalPerson := true, actsForTrade := false }

/-- Art. 1: a non-audiovisual electronic service (an e-book shop), in scope. -/
def ebookContext : Context := { customer := witnessConsumer, subject := .service .other }

/-- Arts. 3, 4(1)(b) and 5: the copyright carve-out is not a scope exclusion. Blocking an e-book
    shop to foreign residents breaches Art. 3, refusing them the e-book does not breach Art. 4,
    and refusing their card because of its place of issue breaches Art. 5. -/
theorem copyright_contrast :
    (InterfaceCase.mk ebookContext .blockOrLimit .residence false false false).prohibited = true ∧
    (AccessCase.mk ebookContext (.electronicService true) (.different false) .residence
      false false false).breach = false ∧
    (PaymentCase.mk ebookContext (.card true) true true true true true .instrumentIssue
      .different).breach = true := by
  decide

/-- Art. 1(3): the same blocking and refusal are lawful for an audiovisual service, which Art. 2(2)(g)
    of the Services Directive excludes. -/
theorem audiovisual_counterexample :
    (InterfaceCase.mk { ebookContext with subject := .service .audiovisual } .blockOrLimit
      .residence false false false).compliant = true ∧
    (AccessCase.mk { ebookContext with subject := .service .audiovisual }
      (.electronicService false) (.different false) .residence false false false).breach =
      false := by
  decide

/-- Art. 4(1)(b): non-vacuity; an electronic service refused for residence is a breach. -/
theorem art4_witness :
    (AccessCase.mk ebookContext (.electronicService false) (.different false) .residence
      false false false).breach = true := by
  decide

end EuLaw.Consumer.GeoBlocking
