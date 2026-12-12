/-!
# Regulation (EU) No 1215/2012 (Brussels Ia): international jurisdiction

Source: consolidated version 02012R1215-20150226, retrieved from CELLAR on 10 December 2026
(<https://eur-lex.europa.eu/eli/reg/2012/1215/2015-02-26/eng>), the latest consolidated
version. The Regulation applies from 10 January 2015 (Art. 81). It has been amended only by
Regulation (EU) No 542/2014 (Arts. 71a to 71d: the Unified Patent Court and the Benelux Court of
Justice are "courts of a Member State") and Commission Delegated Regulation (EU) 2015/281
(Annexes I and II). No amendment was adopted in 2024 to 2026. Denmark applies it under the
Agreement of 19 October 2005 (OJ L 299, 16.11.2005, p. 62) and its notification of
20 December 2012 (OJ L 79, 21.3.2013, p. 4); it is treated as a Member State here.

## Review status (described, not modelled)

* Commission report on the application of the Regulation under Art. 79, COM(2025) 268 of
  2 June 2025, with staff working document SWD(2025) 135: the Regulation works well overall;
  the report flags Arts. 7(1) and 7(2) (many references to the Court of Justice), collective
  redress, defendants domiciled in third States, and the lis pendens rules as candidates for
  review.
* Call for evidence for a review opened in September 2026; the public consultation closed on
  24 November 2026; three options (no action, targeted clarification, comprehensive reform with
  jurisdiction over non-EU defendants and collective redress). A proposal is tentatively planned
  for Q4 2027 (Clifford Chance briefing "Brussels Ia Regulation Reform", October 2026; not
  confirmed on an official page). Nothing is pending before the legislature on 10 December 2026.

## What is modelled

A decision procedure `jurisdiction` returning the Member States whose courts have international
jurisdiction over a dispute:

1. Art. 1: scope (civil and commercial matters; exclusions in Art. 1(1) and 1(2)).
2. Art. 24: exclusive jurisdiction regardless of domicile, which overrides choice of court
   (Art. 25(4)) and appearance (Art. 26(1)); Art. 27 makes any other court decline.
3. Sections 3 to 5 (insurance Arts. 10 to 16, consumers Arts. 17 to 19, employment Arts. 20 to
   23), with the limits on agreements in Arts. 15, 19 and 23 (Art. 25(4)).
4. Art. 25: choice of court, exclusive unless agreed otherwise, regardless of domicile.
5. Art. 26: appearance, with the information duty of Art. 26(2).
6. Otherwise Art. 4 (domicile of the defendant, Arts. 62 and 63), Art. 7(1), 7(2) and 7(5).
7. Art. 6: a defendant not domiciled in a Member State is sued under national law, subject to
   Arts. 18(1), 21(2), 24 and 25 (outcome `residual`).

The result is at the level of the Member State. Arts. 7, 18(1) and 21(1)(b) also fix the local
court ("the courts for the place"); that venue rule is not modelled.

## Case law that shapes the rules

* Art. 7(1)(b): C-381/08 Car Trim (goods: place of physical delivery at final destination);
  C-386/05 Color Drack (several places: principal delivery, an input here); C-204/08 Rehder
  (air transport: both the place of departure and the place of arrival).
* Art. 7(2): C-21/76 Bier (place of the event giving rise to the damage, or place where the
  damage occurred, at the claimant's option); C-364/93 Marinari (only the initial, direct
  damage counts); C-68/93 Shevill (the court of the place of damage only for the damage in its
  State: the "mosaic"); C-509/09 and C-161/10 eDate (online: full jurisdiction also at the
  victim's centre of interests); C-194/16 Bolagsupplysningen and C-251/20 Gtflix Tv (removal
  and rectification only before a court with full jurisdiction; damages for the local harm in
  each State where content is accessible). C-59/19 Wikingerhof: contract or tort is an input.
* Art. 17(1)(c): C-585/08 and C-144/09 Pammer and Hotel Alpenhof (list of indicia of
  "directing" activities; mere accessibility of a website is not enough); C-190/11 Muhlleitner
  (no need for a distance contract); C-218/12 Emrek (no causal link needed between the website
  and the conclusion of the contract). C-297/14 Hobohm, paras. 33 to 40: a later contract may
  qualify through a close link to a previous contract within the directed activity.
* Art. 17(1): for mixed-purpose contracts, the professional element must be negligible to
  qualify for consumer jurisdiction ([Milivojević, C-630/17](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62017CJ0630)).
  The court may also consider a legitimate impression arising from the person's conduct
  ([Wurth Automotive, C-177/22](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62022CJ0177)).
* Art. 13(2) with Art. 11(1)(b): C-463/06 FBTO v Odenbreit (the injured party may sue the
  insurer directly at its own domicile).
* Arts. 15, 19, 23: C-154/11 Mahamdia (an agreement cannot take away the weaker party's fora;
  it can only add to them).
* Art. 26: C-150/80 Elefanten Schuh (appearance prevails over a choice-of-court agreement).
* Art. 24(4): C-339/22 BSH Hausgerate v Electrolux (Grand Chamber, 25 February 2025): Art. 24(4)
  covers only rights registered in a Member State; for a third-State patent the court of the
  defendant's domicile keeps jurisdiction and may rule on validity with inter partes effect.

## Assumptions

* Domicile of natural persons (Art. 62: national law of the State concerned) is an input; a
  legal person is domiciled at its statutory seat, central administration and principal place of
  business (Art. 63(1)), possibly three States.
* Places (delivery, provision of services, event, damage, centre of interests, workplace) and
  qualifications (contract or tort, directed activities, large risks, formal and substantive
  validity of an agreement, Art. 24 object) are inputs.
* Pammer: assess the professional's intention before the contract was concluded. Circumstantial
  evidence such as a neutral domain needs an overall assessment by the national court. Where
  this remains open, the computed fora include only grounds established on the supplied facts.
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62008CJ0585>.
* An agreement departing from Sections 3 to 5 that is not permitted may still be relied on by
  the weaker party as an additional forum (Mahamdia), whether worded as exclusive or not.
* Art. 26 is applied to defendants domiciled in a Member State only (Art. 6(1) does not list
  it); for others national law decides.
* Art. 7 places outside the Union give no forum; Art. 7(1)(c) then sends to Art. 7(1)(a), the
  place of performance of the obligation in question (Tessili, input).
* A Lugano State (Switzerland, Norway, Iceland) is a third State here; Art. 73(1) gives priority
  to the 2007 Lugano Convention, whose rules are close but not modelled.

Not modelled: Art. 7(3), (4), (6), (7), Art. 8 (co-defendants, third parties, counter-claims),
Art. 9, Art. 11(1)(c) (co-insurers), Art. 13(1) and (3), Art. 15(4), Art. 35 (provisional
measures), Arts. 33 and 34 (third-State lis pendens), Arts. 71a to 71d (Unified Patent Court).
-/

namespace EuLaw.CivilJustice.BrusselsIa

/-! ## States -/

/-- Member States (with Denmark, by the 2005 Agreement) and some third States. -/
inductive Country where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | EL | HU | IE | IT | LV | LT | LU | MT
  | NL | PL | PT | RO | SK | SI | ES | SE
  /-- Third States. CH, NO and IS are Lugano States (Art. 73(1)). -/
  | UK | US | CH | NO | IS | CN | JP | TR | other
  deriving DecidableEq, Repr

/-- Whether the State is bound by the Regulation. -/
def Country.isMS : Country → Bool
  | .UK | .US | .CH | .NO | .IS | .CN | .JP | .TR | .other => false
  | _ => true

open Country

/-! ## Scope (Art. 1) -/

/-- The subject matter of the dispute. -/
inductive Matter where
  /-- Art. 1(1): civil and commercial matters, whatever the nature of the court. -/
  | civilCommercial
  /-- Art. 1(1): revenue, customs or administrative matters. -/
  | revenueCustomsAdministrative
  /-- Art. 1(1): liability of the State for acta iure imperii. -/
  | actaIureImperii
  /-- Art. 1(2)(a): status and legal capacity of natural persons, matrimonial property. -/
  | statusOrMatrimonialProperty
  /-- Art. 1(2)(b): bankruptcy, winding-up of insolvent companies, compositions. -/
  | insolvency
  /-- Art. 1(2)(c): social security. -/
  | socialSecurity
  /-- Art. 1(2)(d): arbitration. -/
  | arbitration
  /-- Art. 1(2)(e): maintenance obligations from family relationships. -/
  | maintenance
  /-- Art. 1(2)(f): wills and succession. -/
  | succession
  deriving DecidableEq, Repr

/-- Art. 1: only civil and commercial matters not excluded by Art. 1(2) are in scope. -/
def Matter.inScope : Matter → Bool
  | .civilCommercial => true
  | _ => false

/-! ## Domicile (Arts. 62 and 63) -/

/-- A party. -/
inductive Person where
  /-- Art. 62: a natural person, domiciled where the law of that State says. -/
  | natural (domicile : Country)
  /-- Art. 63(1): a company or other legal person: (a) statutory seat, (b) central
      administration, (c) principal place of business. -/
  | legal (statutorySeat centralAdministration principalPlace : Country)
  deriving DecidableEq, Repr

/-- Art. 17(1), C-630/17 Milivojević, para. 88: only a natural person can contract as
    a consumer under Section 4. -/
def Person.isNatural : Person → Bool
  | .natural _ => true
  | .legal .. => false

/-- All the States where the party is domiciled. -/
def Person.domiciles : Person → List Country
  | .natural d => [d]
  | .legal s a p => [s, a, p]

/-- The Member States where the party is domiciled. -/
def Person.euDomiciles (p : Person) : List Country := p.domiciles.filter Country.isMS

/-- Domiciled in a Member State (Art. 4(1)). -/
def Person.euDomiciled (p : Person) : Bool := !p.euDomiciles.isEmpty

/-! ## Fora -/

/-- A Member State whose courts have jurisdiction. `full = false` means jurisdiction limited to
    the damage sustained in that State (Shevill, eDate, Gtflix). -/
structure Forum where
  state : Country
  full : Bool := true
  deriving DecidableEq, Repr

/-- Full jurisdiction in each of the listed States that is a Member State. -/
def fullAt (cs : List Country) : List Forum :=
  (cs.filter Country.isMS).map fun c => { state := c }

/-! ## Special jurisdiction (Art. 7) -/

/-- The claim, as classified (C-59/19 Wikingerhof: contract if the interpretation of the
    contract is indispensable). -/
inductive Claim where
  /-- Art. 7(1)(b), first indent: sale of goods; the place where the goods were or should have
      been delivered (Car Trim; Color Drack: principal place), and the place of performance of
      the obligation in question for Art. 7(1)(c) and (a). -/
  | saleOfGoods (delivery : Country) (obligationPlace : Country)
  /-- Art. 7(1)(b), second indent: provision of services; the places where they were or should
      have been provided (Rehder: departure and arrival of a flight). -/
  | services (places : List Country) (obligationPlace : Country)
  /-- Art. 7(1)(a): other contracts; the place of performance of the obligation in question. -/
  | otherContract (obligationPlace : Country)
  /-- Art. 7(2): tort; the place of the causal event and the places of initial damage. -/
  | tort (event : Country) (damage : List Country)
  /-- Art. 7(2), online infringement of personality rights: place of establishment of the
      publisher (causal event, Shevill), the victim's centre of interests (eDate,
      Bolagsupplysningen), the States where the content is accessible (Gtflix); `removal` for a
      claim for rectification or removal. -/
  | onlinePersonality (event : Country) (centreOfInterests : Country)
      (accessible : List Country) (removal : Bool)
  /-- A claim with no special forum. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1) and 7(2): the special fora for the claim. -/
def Claim.fora : Claim → List Forum
  | .saleOfGoods del ob => if del.isMS then fullAt [del] else fullAt [ob]
  | .services ps ob => if (ps.filter Country.isMS).isEmpty then fullAt [ob] else fullAt ps
  | .otherContract ob => fullAt [ob]
  | .tort ev dmg =>
      fullAt [ev] ++ (dmg.filter Country.isMS).map fun c => { state := c, full := dmg == [c] }
  | .onlinePersonality ev coi acc removal =>
      fullAt [ev, coi] ++
        (if removal then [] else (acc.filter Country.isMS).map fun c => { state := c, full := false })
  | .other => []

/-! ## Consumer contracts (Art. 17) -/

/-- Pammer and Hotel Alpenhof, paras. 83 and 93: evidence that a trader "directs" its activities
    to the consumer's Member State. -/
structure Indicia where
  /-- The international nature of the activity (e.g. tourism). -/
  internationalNature : Bool := false
  /-- Telephone numbers with the international code. -/
  foreignDialCode : Bool := false
  /-- A top-level domain name other than that of the trader's State, or a neutral one such as
      ".com" or ".eu". -/
  otherTopLevelDomain : Bool := false
  /-- Itineraries from other Member States. -/
  itineraryFromAbroad : Bool := false
  /-- Mention of an international clientele from other Member States. -/
  internationalClientele : Bool := false
  /-- Reservation and confirmation in a different language, or use of a currency other than
      that generally used in the trader's State (Pammer, paras. 84 and 93). -/
  foreignLanguageOrCurrency : Bool := false
  /-- Pammer, para. 81: paid search placement specifically intended to reach consumers in
      other Member States including the State of this consumer's domicile. -/
  searchEngineTargeting : Bool := false
  /-- Mere accessibility of the website in the consumer's State (para. 94: not sufficient). -/
  accessible : Bool := false
  /-- Pammer, para. 81: before conclusion the trader expressly offered the relevant services
      or goods in the consumer's Member State, naming that State. -/
  expresslyOffersInConsumerState : Bool := false
  /-- Art. 17(1)(c), Pammer, paras. 83 to 85 and 92 to 93: the national court's overall
      finding on targeting this State before conclusion, including evidence outside the list. -/
  courtFinding : Option Bool := none
  deriving DecidableEq, Repr

/-- Art. 17(1)(c), Pammer, paras. 76 to 85 and 92 to 94: clear expressions of intention
    establish targeting. An international phone code or a neutral domain can support a
    finding, yet neither automatically establishes it. `none` leaves that assessment open.
    Mere access to the site, with no other evidence, does not establish targeting. -/
def Indicia.directedActivity? (i : Indicia) : Option Bool :=
  match i.courtFinding with
  | some finding => some finding
  | none =>
      if i.expresslyOffersInConsumerState || i.searchEngineTargeting then some true
      else if i.internationalNature || i.foreignDialCode || i.otherTopLevelDomain ||
          i.itineraryFromAbroad || i.internationalClientele || i.foreignLanguageOrCurrency then none
      else some false

/-- Art. 17(1)(c): targeting of the consumer's State is established on the supplied facts. -/
def Indicia.directs (i : Indicia) : Bool := i.directedActivity? == some true

/-- Art. 17(1)(c): the relationship of the disputed contract to the relevant activity. -/
inductive ActivityLink where
  | unrelated
  | withinActivity
  /-- C-297/14 Hobohm, paras. 33 to 40 (on the predecessor, Art. 15(1)(c) of Regulation
      44/2001). The national court finds a close link to an earlier contract: relevant indicia
      include the same parties in law or fact, the same specific subject and economic objective,
      and a second contract complementing the first to achieve that objective. The targeting
      evidence concerns the earlier activity.
      <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62014CJ0297>. -/
  | closelyLinkedToEarlierContract
  deriving DecidableEq, Repr

/-- Art. 17: facts about a natural person invoking jurisdiction for a consumer contract. -/
structure ConsumerContract where
  /-- Art. 17(1)(a): sale of goods on instalment credit terms. -/
  instalmentSale : Bool := false
  /-- Art. 17(1)(b): loan to finance the sale of goods. -/
  creditForGoods : Bool := false
  /-- Art. 17(1)(c): the trader pursues activities in the consumer's Member State. -/
  pursuesInConsumerState : Bool := false
  /-- Art. 17(1)(c): indicia that the trader directs activities to that State. -/
  indicia : Indicia := {}
  /-- Art. 17(3): a contract of transport. -/
  transport : Bool := false
  /-- Art. 17(3): for an inclusive price, a combination of travel and accommodation. -/
  packageTravel : Bool := false
  /-- Art. 17(1)(c): no link to the activity is presumed from the trader's presence or advertising. -/
  activityLink : ActivityLink := .unrelated
  /-- Art. 17(1), C-630/17 Milivojević, paras. 89 to 94: the court finds a professional
      purpose beyond a negligible part of the transaction, even if private use predominates.
      Consider current and intended future use at conclusion (C-177/22 Wurth Automotive). -/
  nonnegligibleProfessionalUse : Bool := false
  /-- Art. 17(1), C-464/01 Gruber, paras. 51 to 54 and C-177/22 Wurth Automotive:
      the person's conduct gave the counterparty, acting in good faith, the legitimate
      impression that this was a business transaction. A delivery address or job title is
      evidence whose significance the court evaluates in context. -/
  createdLegitimateBusinessImpression : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(1) and (3): Section 4 applies. The connection to the activity in point (c)
    does not require the trader's website to have caused the sale (Emrek, C-218/12), or the
    contract to have been concluded at a distance (Muhlleitner, C-190/11). -/
def ConsumerContract.qualifies (k : ConsumerContract) : Bool :=
  let withinRelevantActivity := match k.activityLink with
    | .unrelated => false
    | .withinActivity => k.pursuesInConsumerState || k.indicia.directs
    | .closelyLinkedToEarlierContract => k.indicia.directs
  !k.nonnegligibleProfessionalUse && !k.createdLegitimateBusinessImpression &&
    (!k.transport || k.packageTravel) && (k.instalmentSale || k.creditForGoods || withinRelevantActivity)

/-! ## Regimes -/

/-- Which section of Chapter II governs. -/
inductive Regime where
  | general
  /-- Section 3. `weakIsClaimant`: the policyholder, insured, beneficiary or injured party
      (Art. 13(2)) sues the insurer. `harmfulEvent`: for liability insurance or insurance of
      immovable property, the place of the harmful event (Art. 12). `largeRisk`: a risk under
      Art. 16 (Art. 15(5)). -/
  | insurance (weakIsClaimant : Bool) (harmfulEvent : Option Country) (largeRisk : Bool)
  /-- Section 4. -/
  | consumer (consumerIsClaimant : Bool) (contract : ConsumerContract)
  /-- Section 5. `habitualWork`: the State where or from where the employee habitually works or
      last did (Art. 21(1)(b)(i)); `none` if there is no such State, then the place of the
      engaging business (Art. 21(1)(b)(ii)). -/
  | employment (employeeIsClaimant : Bool) (habitualWork : Option Country)
      (engagingBusiness : Country)
  deriving DecidableEq, Repr

/-! ## Exclusive jurisdiction (Art. 24) -/

/-- The object of the proceedings under Art. 24. -/
inductive Exclusive where
  /-- Art. 24(1): rights in rem in, or tenancies of, immovable property. -/
  | immovable (situs : Country)
  /-- Art. 24(1), second subparagraph: tenancy for temporary private use of at most six
      consecutive months. -/
  | shortTenancy (situs : Country) (tenantNatural : Bool) (sameStateDomicile : Bool)
  /-- Art. 24(2): validity, nullity or dissolution of a company or decisions of its organs; seat
      under the private international law of the forum. -/
  | company (seat : Country)
  /-- Art. 24(3): validity of entries in public registers. -/
  | register (kept : Country)
  /-- Art. 24(4): registration or validity of patents, trade marks, designs, raised by action or
      defence. Only a Member State registration counts (BSH v Electrolux). -/
  | registeredRight (registration : Country)
  /-- Art. 24(5): enforcement of judgments. -/
  | enforcement (state : Country)
  deriving DecidableEq, Repr

/-- The Member States with exclusive jurisdiction. Empty if the place is a third State. -/
def Exclusive.states (defendant : Person) : Exclusive → List Country
  | .immovable s => [s].filter Country.isMS
  | .shortTenancy s nat same =>
      if s.isMS then
        s :: (if nat && same then defendant.euDomiciles.filter (· != s) else [])
      else []
  | .company s => [s].filter Country.isMS
  | .register s => [s].filter Country.isMS
  | .registeredRight s => [s].filter Country.isMS
  | .enforcement s => [s].filter Country.isMS

/-! ## Choice of court (Art. 25) -/

/-- An agreement conferring jurisdiction. -/
structure Agreement where
  /-- The designated State. -/
  chosen : Country
  /-- Art. 25(1)(a) to (c) and 25(2). -/
  formallyValid : Bool := true
  /-- Art. 25(1): not null and void as to substantive validity under the law of the chosen
      State (including its conflict rules, recital 20). -/
  substantivelyValid : Bool := true
  /-- Art. 25(1): exclusive unless the parties agreed otherwise. -/
  exclusive : Bool := true
  /-- Arts. 15(1), 19(1), 23(1): entered into after the dispute arose. -/
  afterDispute : Bool := false
  /-- Arts. 15(3), 19(3): both parties domiciled or habitually resident in this State when the
      contract was concluded (and the agreement is assumed not contrary to its law). -/
  sameStateAtConclusion : Option Country := none
  deriving DecidableEq, Repr

/-- Art. 25(1): a valid agreement designating the courts of a Member State. -/
def Agreement.valid (a : Agreement) : Bool :=
  a.chosen.isMS && a.formallyValid && a.substantivelyValid

/-! ## Disputes -/

/-- A cross-border dispute. -/
structure Dispute where
  matter : Matter := .civilCommercial
  claimant : Person
  defendant : Person
  claim : Claim := .other
  regime : Regime := .general
  /-- Art. 24 object, if any. -/
  exclusive : Option Exclusive := none
  /-- Art. 7(5): the dispute arises out of the operations of a branch, agency or other
      establishment situated in this State. -/
  branch : Option Country := none
  agreement : Option Agreement := none
  /-- Art. 26(1): the Member State whose court the defendant appeared before, other than to
      contest jurisdiction. -/
  appearance : Option Country := none
  /-- Art. 26(2): a weaker-party defendant was informed of the right to contest jurisdiction
      and the consequences of entering or not entering an appearance. -/
  informed : Bool := true
  /-- Arts. 26(1) and 31(2): when submission by that appearance was effective, on the same
      timeline as seising. Omit when its timing has not been established. -/
  appearanceMoment : Option Nat := none
  deriving Repr

namespace Dispute

variable (d : Dispute)

/-- The regime actually applicable: a consumer contract not covered by Art. 17 falls under the
    general rules. -/
def effRegime : Regime :=
  match d.regime with
  | .consumer w k =>
      if k.qualifies && (if w then d.claimant else d.defendant).isNatural then .consumer w k else .general
  | r => r

/-- Whether the weaker party (Sections 3 to 5) is the claimant; `none` under the general
    rules. -/
def weakIsClaimant : Option Bool :=
  match d.effRegime with
  | .general => none
  | .insurance w _ _ => some w
  | .consumer w _ => some w
  | .employment w _ _ => some w

/-- A weaker party is the claimant. -/
def weakClaimant : Bool := d.weakIsClaimant == some true

/-- A weaker party is the defendant (Arts. 26(2), 31(4), 45(1)(e)(i)). -/
def weakDefendant : Bool := d.weakIsClaimant == some false

/-- Domicile of the insurer, trader or employer sued by the weaker party, including the deemed
    domicile of Arts. 11(2), 17(2) and 20(2) at its branch. -/
def strongDomiciles : List Country :=
  if d.defendant.euDomiciled then d.defendant.euDomiciles
  else match d.branch with
    | some b => [b].filter Country.isMS
    | none => []

/-- Art. 24: the States with exclusive jurisdiction (empty if none). -/
def exclusiveStates : List Country :=
  match d.exclusive with
  | some e => e.states d.defendant
  | none => []

/-- The fora under the Regulation before choice of court and appearance. -/
def regulationFora : List Forum :=
  match d.effRegime with
  | .general =>
      if d.defendant.euDomiciled then
        fullAt d.defendant.domiciles ++ d.claim.fora ++ fullAt d.branch.toList
      else []
  | .insurance w harm _ =>
      if w then
        if d.strongDomiciles.isEmpty then []
        -- Art. 11(1)(a), (b) with 13(2), Art. 12, Art. 7(5) by Art. 10.
        else fullAt d.strongDomiciles ++ fullAt d.claimant.domiciles ++ fullAt harm.toList ++
          fullAt d.branch.toList
      -- Art. 14(1).
      else fullAt d.defendant.domiciles
  | .consumer w _ =>
      if w then
        -- Art. 18(1), Art. 7(5) by Art. 17(1); the consumer's domicile "regardless of the
        -- domicile of the other party".
        (if d.strongDomiciles.isEmpty then [] else fullAt d.strongDomiciles ++ fullAt d.branch.toList)
          ++ fullAt d.claimant.domiciles
      -- Art. 18(2).
      else fullAt d.defendant.domiciles
  | .employment w hw eng =>
      if w then
        -- Art. 21(1)(a), 7(5) by Art. 20(1); Art. 21(1)(b), also for a non-EU employer (21(2)).
        (if d.strongDomiciles.isEmpty then [] else fullAt d.strongDomiciles ++ fullAt d.branch.toList)
          ++ (match hw with
              | some h => fullAt [h]
              | none => fullAt [eng])
      -- Art. 22(1).
      else fullAt d.defendant.domiciles

/-- Arts. 15, 19 and 23 (with Art. 25(4)): the agreement may depart from the protective
    section. Under the general rules every valid agreement counts. -/
def agreementPermitted (a : Agreement) : Bool :=
  match d.effRegime with
  | .general => true
  | .insurance _ _ large =>
      a.afterDispute || large || a.sameStateAtConclusion == some a.chosen
  | .consumer _ _ => a.afterDispute || a.sameStateAtConclusion == some a.chosen
  | .employment _ _ _ => a.afterDispute

/-- Art. 25(1): the State designated by an effective exclusive agreement. -/
def exclusiveChoice : Option Country :=
  match d.agreement with
  | some a => if a.valid && d.agreementPermitted a && a.exclusive then some a.chosen else none
  | none => none

/-- Arts. 25, 15(2), 19(2), 23(2): the effect of the agreement on the fora. -/
def withAgreement (base : List Forum) : List Forum :=
  match d.agreement with
  | none => base
  | some a =>
      if !a.valid then base
      else if d.agreementPermitted a then
        (if a.exclusive then [{ state := a.chosen }] else { state := a.chosen } :: base)
      -- Mahamdia: the weaker party may rely on it as an additional forum.
      else if d.weakClaimant then { state := a.chosen } :: base
      else base

/-- Art. 26: the court before which the defendant entered an appearance; for a weaker-party
    defendant only after the information of Art. 26(2). -/
def appearanceFora : List Forum :=
  match d.appearance with
  | some c => if c.isMS && (d.informed || !d.weakDefendant) then [{ state := c }] else []
  | none => []

/-- Whether the Regulation fully governs: the defendant is domiciled (or deemed domiciled by
    Arts. 11(2), 17(2), 20(2)) in a Member State. -/
def defendantDomiciled : Bool :=
  if d.weakClaimant then !d.strongDomiciles.isEmpty else d.defendant.euDomiciled

end Dispute

/-! ## The decision procedure -/

/-- Outcome of the jurisdiction test. -/
inductive Outcome where
  /-- Art. 1: the Regulation does not apply. -/
  | outsideScope
  /-- Art. 24: only these courts (several only under the short-tenancy rule). -/
  | exclusive (states : List Country)
  /-- The Regulation determines these fora, and only these (Art. 5(1)). -/
  | courts (fora : List Forum)
  /-- Art. 6(1): national law of each Member State, in addition to these fora under
      Arts. 18(1) and 21(2). -/
  | residual (fora : List Forum)
  deriving DecidableEq, Repr

/-- Jurisdiction under Brussels Ia. -/
def jurisdiction (d : Dispute) : Outcome :=
  if !d.matter.inScope then .outsideScope
  else if !d.exclusiveStates.isEmpty then .exclusive d.exclusiveStates
  else
    let fora := d.withAgreement d.regulationFora
    if d.defendantDomiciled then .courts (fora ++ d.appearanceFora)
    else if d.exclusiveChoice.isSome then .courts fora
    else .residual fora

/-- The Member States whose courts have jurisdiction under the Regulation itself. -/
def Outcome.states : Outcome → List Country
  | .outsideScope => []
  | .exclusive s => s
  | .courts f => f.map (·.state)
  | .residual f => f.map (·.state)

/-- Whether the courts of `c` have jurisdiction under the Regulation (possibly limited). -/
def Dispute.competent (d : Dispute) (c : Country) : Bool := (jurisdiction d).states.contains c

/-- Whether the courts of `c` have jurisdiction over the whole claim. -/
def Dispute.competentFull (d : Dispute) (c : Country) : Bool :=
  match jurisdiction d with
  | .outsideScope => false
  | .exclusive s => s.contains c
  | .courts f => f.contains { state := c }
  | .residual f => f.contains { state := c }

end EuLaw.CivilJustice.BrusselsIa
