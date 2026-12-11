import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 4/2009: maintenance obligations

Source: Council Regulation (EC) No 4/2009 of 18 December 2008 on jurisdiction, applicable law,
recognition and enforcement of decisions and cooperation in matters relating to maintenance
obligations, OJ L 7, 10.1.2009, p. 1, ELI <http://data.europa.eu/eli/reg/2009/4/oj>. Text used:
the consolidated version 02009R0004-20260716, retrieved from CELLAR on 11 December 2026, the
latest consolidated version. Amendments checked: Implementing Regulations 1142/2011 (Annexes X
and XI), 2015/228 (Annexes I to VII), 2018/1937 and 2026/1397 (Annex X, administrative
authorities) and Council Regulation 517/2013 (Croatian accession, annex entries). None of them
changes the articles modelled here; the annexes are not modelled.

Territorial application, from the recitals of the original text 32009R0004 (OJ L 7, 10.1.2009,
p. 1), read on CELLAR on 11 December 2026: Ireland takes part (recital 46); the United Kingdom did
not take part in the adoption, without prejudice to a later acceptance under Article 4 of the
Protocol on its position (recital 47); Denmark is not bound, without prejudice to its applying
the amendments made to Regulation 44/2001 under Article 3 of the Agreement of 19 October 2005
(recital 48). Recital 20 gives Ireland "domicile" instead of "nationality" (Art. 2(3)). The
position of the Member States under the Protocol comes from Council Decision 2009/941/EC
(CELEX 32009D0941, OJ L 331, 16.12.2009, p. 17), read on CELLAR on 11 December 2026: Ireland
takes part (recital 10), the United Kingdom (recital 11) and Denmark (recital 12) are not bound.
The Member State type is `BrusselsIa.Country`, in which `isMS` includes Denmark; the United
Kingdom is a third State today.

## Checked figures and rules

* Art. 1(1): maintenance obligations arising from a family relationship, parentage, marriage or
  affinity.
* Art. 3: four general heads: defendant's habitual residence, creditor's habitual residence,
  court competent for status proceedings or parental responsibility proceedings to which the
  maintenance matter is ancillary, unless that jurisdiction is based solely on the nationality of
  one of the parties.
* Art. 4(1): choice of a court of a Member State of habitual residence or nationality of a party
  or, between (former) spouses, of the matrimonial court or the last common habitual residence of
  at least one year; conditions met when the agreement is concluded or when the court is seised;
  exclusive unless agreed otherwise. Art. 4(2): in writing. Art. 4(3): not for a child under 18.
  Art. 4(4): exclusive choice of a Lugano State court that is not a Member State: the Lugano
  Convention applies, except for children under 18.
* Art. 5: appearance, unless entered to contest jurisdiction.
* Art. 6: courts of the common nationality, only where no Member State court has jurisdiction
  under Arts. 3 to 5 and no Lugano court under the Convention.
* Art. 7: forum necessitatis, exceptional, sufficient connection with the forum.
* Art. 8: a debtor cannot seek modification elsewhere while the creditor remains habitually
  resident in the State of origin; exceptions in Art. 8(2)(a) to (d), the last two only for a
  2007 Hague Convention Contracting State of origin.
* Arts. 9, 12, 13: seising, lis pendens (stay, then decline), related actions (may stay; may
  decline at first instance if the first court has jurisdiction and its law permits
  consolidation).
* Art. 15: the 2007 Hague Protocol in the Member States bound by it (main rules below).
* Arts. 16, 17: decisions from a Protocol State: recognition and enforceability without a
  declaration. Art. 21: refusal or suspension of enforcement.
* Arts. 23, 24, 26: decisions from a State not bound by the Protocol: recognition, grounds of
  refusal, declaration of enforceability. Art. 30: declaration at the latest 30 days after the
  formalities. Art. 32(5): appeal within 30 days of service, 45 days if the party against whom
  enforcement is sought resides in another Member State. Art. 34(2): appeal decided within 90
  days.
* Art. 44(5): no security for costs. Art. 46: free legal aid for creditor applications under
  Art. 56 for parent-child maintenance towards a person under 21; may be refused as manifestly
  unfounded except for applications under Art. 56(1)(a) and (b). Art. 47(1), (2): otherwise
  national law; most favourable aid in recognition and enforcement for a party who had aid in
  the State of origin.
* Arts. 75, 76: applies from 18 June 2011 to proceedings instituted from that date.

2007 Hague Protocol on the law applicable to maintenance obligations, annexed to Council
Decision 2009/941/EC (OJ L 331, 16.12.2009, p. 19; text read on CELLAR in CELEX 32009D0941 on
11 December 2026), as applied through Art. 15:

* Protocol Art. 1(1): same material scope as Art. 1(1) of the Regulation. Art. 2: the law
  designated may be that of a non-Contracting State.
* Protocol Art. 3(1): the law of the creditor's habitual residence, save where the Protocol
  provides otherwise; Art. 3(2): after a change of residence, the new law as from the change.
* Protocol Art. 4(1): parents towards their children; persons other than parents towards persons
  under 21, except the Art. 5 relationships; children towards their parents. Art. 4(2): lex fori
  if the creditor cannot obtain maintenance under the Art. 3 law. Art. 4(3): lex fori if the
  creditor seised the authority of the debtor's habitual residence, then the creditor's law.
  Art. 4(4): failing all those, the law of the common nationality, if any.
* Protocol Art. 5: spouses, ex-spouses, parties to an annulled marriage: Art. 3 does not apply if
  a party objects and another State's law has a closer connection with the marriage.
* Protocol Art. 6: special defence, outside parent-child obligations towards a child and Art. 5.
* Protocol Art. 7: designation of the law of the forum State for a particular proceeding.
* Protocol Art. 8(1): nationality or habitual residence of either party at designation, law of
  the property regime, law of the divorce or legal separation; Art. 8(2): in writing or durable
  record, signed by both; Art. 8(3): not for persons under 18 or impaired adults; Art. 8(5):
  not applied where manifestly unfair or unreasonable unless the parties were fully informed.
* Protocol Art. 11: the matters governed by the applicable law. Art. 14: needs of the creditor,
  resources of the debtor and any compensation in place of periodical payments are always taken
  into account.

## Case law

No judgment is cited: C-184/14 A v B and C-468/18 R v P were not read on CELLAR in this run.

## Assumptions

* Jurisdiction is computed per Member State, not per court within it ("the court for the
  place").
* Denmark: under the Agreement (recital 48) Denmark is treated as applying the Regulation except
  Chapter III (applicable law) and Chapter VII (Central Authorities), and, not being bound by the
  Protocol, its decisions follow Section 2 of Chapter IV. The Danish notification of 14 January
  2009 that limits the application in this way was not read in this run.
* Art. 2(3): for Ireland, "nationality" in Arts. 3, 4 and 6 reads as domicile (likewise Protocol
  Art. 9 for Arts. 4 and 6); the caller supplies the relevant lists.
* Art. 4(3): the age of the child is taken when the court is seised (`childAge`).
* Art. 4(4): when the parties validly chose a Lugano State court exclusively, the outcome is the
  Lugano Convention; appearance before a Member State court is then not modelled.
* Art. 5 applies even against an exclusive choice (it confers jurisdiction "apart from" the other
  provisions).
* Art. 7: the outcome lists the forum, but hearing the case remains discretionary.
* Art. 21: refusal for prescription takes precedence, then mandatory suspension, then the
  discretionary grounds. Limitation periods are counted in whole years; the right is extinguished
  once the longer period has fully run.
* Art. 32(5): a party resident in a third State has 30 days. Periods are computed with
  Regulation 1182/71 and the holidays of the Member State of enforcement.
* Art. 46: the age under 21 is taken at the time of the application.
* Protocol Art. 4(4): if no law gives maintenance and there is no common nationality, the last
  law designated by Art. 4 applies (lex fori on the ordinary path, the creditor's law under
  Art. 4(3)). Protocol Art. 6: "towards a child" is read as every parent-to-child obligation.
* Protocol Arts. 7 and 8: the designation bases and the facts of Art. 8(5) are supplied by the
  caller. A designation under Art. 7 for the proceeding is applied before one under Art. 8 (both
  operate "notwithstanding Articles 3 to 6"). Art. 8(4) (renunciation), Art. 10 (public bodies),
  Art. 13 (public policy) and Art. 15 (internal conflicts) are not modelled.
* Protocol Art. 3(2): `creditorLawOn` takes the residence history as a list of start dates.

Not modelled: Arts. 2, 10, 11, 14, 18 to 20, 22, 25, 27 to 29, 31, 33, 35 to 43 (documents,
translation, procedure details), 45, 48 (court settlements and authentic instruments), Chapter VII
(Central Authorities, Arts. 49 to 63), Arts. 64 to 74 (public bodies, final provisions), the
annexes.
-/

namespace EuLaw.CivilJustice.Maintenance

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country)

/-! ## Scope and territorial application (Arts. 1, 15, 16, 76) -/

/-- Art. 1(1): the relationship from which the maintenance obligation arises, with its direction
    (needed by the 2007 Hague Protocol). `nonFamily` is an obligation not arising from a family
    relationship, parentage, marriage or affinity (for instance a contractual annuity). -/
inductive Relationship where
  | parentToChild
  | childToParent
  | spouses
  | formerSpouses
  | otherFamily
  | affinity
  | nonFamily
  deriving DecidableEq, Repr

/-- Art. 1(1): whether the obligation is within the material scope. -/
def Relationship.inScope : Relationship → Bool
  | .nonFamily => false
  | _ => true

/-- Art. 4(1)(c) and Protocol Art. 5: obligations between spouses or former spouses (including,
    for Protocol Art. 5, parties to a marriage which has been annulled). -/
def Relationship.isSpousal : Relationship → Bool
  | .spouses | .formerSpouses => true
  | _ => false

/-- Art. 1(2): the States to which the Regulation applies (Denmark through the 2005 Agreement). -/
def appliesRegulation (c : Country) : Bool := c.isMS

/-- Art. 15 and the Danish Agreement: Chapter III (applicable law) is not applied by Denmark. -/
def appliesChapterIII (c : Country) : Bool := c.isMS && c != .DK

/-- Arts. 15 to 17: the Member States bound by the 2007 Hague Protocol (all but Denmark). -/
def protocolBound (c : Country) : Bool := c.isMS && c != .DK

/-- Art. 76, third paragraph: the date from which the Regulation applies. -/
def applicationDate : Date := ⟨2011, 6, 18⟩

/-- Art. 75(1): the Regulation applies to proceedings instituted as from its date of
    application. -/
def appliesToProceedings (instituted : Date) : Bool := decide (applicationDate ≤ instituted)

/-- Helper for Arts. 4(3) and 46: age in completed years on date `d` of a person born on
    `birth`. -/
def ageOn (birth d : Date) : Nat :=
  if d.month * 100 + d.day ≥ birth.month * 100 + birth.day then d.year - birth.year
  else d.year - birth.year - 1

/-! ## Jurisdiction (Arts. 3 to 7) -/

/-- Arts. 3 to 7: the provision on which a Member State's jurisdiction rests. -/
inductive Ground where
  | defendantResidence
  | creditorResidence
  | ancillaryStatus
  | ancillaryParental
  | choice
  | appearance
  | subsidiary
  | necessitatis
  deriving DecidableEq, Repr

/-- Arts. 3 to 7: a Member State whose courts have jurisdiction, and the ground. -/
structure Head where
  /-- The Member State. -/
  state : Country
  /-- The ground of jurisdiction. -/
  ground : Ground
  deriving DecidableEq, Repr

/-- Art. 3(c), (d): proceedings on status or parental responsibility to which the maintenance
    matter is ancillary, and whether their jurisdiction rests solely on a party's nationality. -/
structure Ancillary where
  /-- The Member State whose court hears the main proceedings. -/
  state : Country
  /-- Whether that court's jurisdiction is based solely on the nationality of one party. -/
  solelyNationality : Bool
  deriving DecidableEq, Repr

/-- Art. 4: a choice of court agreement. -/
structure Agreement where
  /-- The State whose court or courts are chosen. -/
  chosen : Country
  /-- Art. 4(2): in writing, or a durable electronic record. -/
  inWriting : Bool
  /-- Art. 4(1), last subparagraph: exclusive unless the parties agreed otherwise. -/
  exclusive : Bool := true
  /-- Art. 4(1)(c)(i): the chosen court has jurisdiction in the spouses' matrimonial dispute. -/
  matrimonialCourt : Bool := false
  /-- Art. 4(1)(c)(ii): months of the spouses' last common habitual residence in the chosen
      State, if it was their last common habitual residence (0 otherwise). -/
  lastCommonResidenceMonths : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5: the defendant enters an appearance before a court of `state`. -/
structure Appearance where
  /-- The State of the court. -/
  state : Country
  /-- Whether the appearance was entered to contest jurisdiction. -/
  toContest : Bool
  deriving DecidableEq, Repr

/-- Art. 7: facts for the forum necessitatis. -/
structure Necessity where
  /-- The Member State of the court seised. -/
  state : Country
  /-- Proceedings cannot reasonably be brought or conducted, or would be impossible, in a third
      State with which the dispute is closely connected. -/
  thirdStateImpossible : Bool
  /-- The dispute has a sufficient connection with the forum. -/
  sufficientConnection : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 to 7: the facts of a maintenance claim relevant to jurisdiction. -/
structure Claim where
  /-- Art. 1(1): the relationship. -/
  relationship : Relationship
  /-- Art. 4(3): age of the child when the obligation is towards a child, at seising. -/
  childAge : Option Nat := none
  /-- Habitual residence of the creditor when the court is seised. -/
  creditorResidence : Country
  /-- Habitual residence of the debtor when the court is seised. -/
  debtorResidence : Country
  /-- Whether the debtor is the defendant (false: the debtor sues, e.g. for a reduction). -/
  debtorIsDefendant : Bool := true
  /-- Art. 4(1), second subparagraph: habitual residences of the parties when the agreement
      was concluded. -/
  residencesAtAgreement : List Country := []
  /-- Nationalities (Art. 2(3): domicile where used) of the creditor. -/
  creditorNationalities : List Country := []
  /-- Nationalities (Art. 2(3): domicile where used) of the debtor. -/
  debtorNationalities : List Country := []
  /-- Art. 3(c): ancillary status proceedings. -/
  statusProceedings : Option Ancillary := none
  /-- Art. 3(d): ancillary parental responsibility proceedings. -/
  parentalProceedings : Option Ancillary := none
  /-- Art. 4: choice of court agreement. -/
  agreement : Option Agreement := none
  /-- Art. 5: appearance of the defendant. -/
  appearance : Option Appearance := none
  /-- Art. 6: a court of a Lugano State that is not a Member State has jurisdiction under the
      Convention. -/
  luganoCourtCompetent : Bool := false
  /-- Art. 7: forum necessitatis facts. -/
  necessity : Option Necessity := none
  deriving Repr

/-- Art. 3(a): the habitual residence of the defendant. -/
def Claim.defendantResidence (c : Claim) : Country :=
  if c.debtorIsDefendant then c.debtorResidence else c.creditorResidence

/-- Art. 4(3): the dispute concerns maintenance towards a child under 18. -/
def Claim.childUnder18 (c : Claim) : Bool :=
  match c.childAge with
  | some a => decide (a < 18)
  | none => false

/-- Art. 3(c), (d): the head conferred by ancillary proceedings, if any. -/
def ancillaryHead (g : Ground) : Option Ancillary → List Head
  | some a => if a.state.isMS && !a.solelyNationality then [⟨a.state, g⟩] else []
  | none => []

/-- Art. 3: the general heads of jurisdiction. -/
def Claim.art3 (c : Claim) : List Head :=
  (if c.defendantResidence.isMS then [⟨c.defendantResidence, .defendantResidence⟩] else []) ++
  (if c.creditorResidence.isMS then [⟨c.creditorResidence, .creditorResidence⟩] else []) ++
  ancillaryHead .ancillaryStatus c.statusProceedings ++
  ancillaryHead .ancillaryParental c.parentalProceedings

/-- Art. 4(1)(a), (b), (c): the chosen State qualifies, at conclusion or at seising. -/
def Claim.choiceQualifies (c : Claim) (a : Agreement) : Bool :=
  [c.creditorResidence, c.debtorResidence].contains a.chosen ||
  c.residencesAtAgreement.contains a.chosen ||
  c.creditorNationalities.contains a.chosen || c.debtorNationalities.contains a.chosen ||
  (c.relationship.isSpousal && (a.matrimonialCourt || decide (12 ≤ a.lastCommonResidenceMonths)))

/-- Art. 4(1) to (3): a valid choice of a Member State court. -/
def Claim.agreementValid (c : Claim) (a : Agreement) : Bool :=
  !c.childUnder18 && a.inWriting && a.chosen.isMS && c.choiceQualifies a

/-- Art. 4(4): the Lugano States that are not Member States. -/
def isLuganoThirdState : Country → Bool
  | .CH | .NO | .IS => true
  | _ => false

/-- Art. 4(4): the parties chose a Lugano State court exclusively, outside disputes on children
    under 18; the Lugano Convention then applies. -/
def Claim.luganoChoice (c : Claim) : Option Country :=
  match c.agreement with
  | some a =>
      if isLuganoThirdState a.chosen && a.exclusive && a.inWriting && !c.childUnder18 then
        some a.chosen
      else none
  | none => none

/-- Art. 4: the head conferred by a valid choice. -/
def Claim.agreementHeads (c : Claim) : List Head :=
  match c.agreement with
  | some a => if c.agreementValid a then [⟨a.chosen, .choice⟩] else []
  | none => []

/-- Art. 4(1), last subparagraph: the valid choice is exclusive. -/
def Claim.exclusiveChoice (c : Claim) : Bool :=
  match c.agreement with
  | some a => c.agreementValid a && a.exclusive
  | none => false

/-- Art. 5: the head conferred by appearance. -/
def Claim.appearanceHeads (c : Claim) : List Head :=
  match c.appearance with
  | some ap => if ap.state.isMS && !ap.toContest then [⟨ap.state, .appearance⟩] else []
  | none => []

/-- Arts. 3 to 5: the heads before the residual rules. -/
def Claim.mainHeads (c : Claim) : List Head :=
  (if c.exclusiveChoice then c.agreementHeads else c.art3 ++ c.agreementHeads) ++
    c.appearanceHeads

/-- Art. 6: the Member States of the parties' common nationality. -/
def Claim.commonNationalityMS (c : Claim) : List Country :=
  c.creditorNationalities.filter fun s => s.isMS && c.debtorNationalities.contains s

/-- Art. 6: subsidiary jurisdiction, excluded where a Lugano court has jurisdiction. -/
def Claim.subsidiaryHeads (c : Claim) : List Head :=
  if c.luganoCourtCompetent then [] else c.commonNationalityMS.map fun s => ⟨s, .subsidiary⟩

/-- Art. 7: forum necessitatis. -/
def Claim.necessitatisHeads (c : Claim) : List Head :=
  match c.necessity with
  | some n =>
      if n.state.isMS && n.thirdStateImpossible && n.sufficientConnection then
        [⟨n.state, .necessitatis⟩]
      else []
  | none => []

/-- Arts. 6 and 7: Art. 7 only where Art. 6 gives nothing. -/
def Claim.residualHeads (c : Claim) : List Head :=
  if c.subsidiaryHeads.isEmpty then c.necessitatisHeads else c.subsidiaryHeads

/-- Arts. 1 to 7: the outcome of the jurisdiction test. -/
inductive Outcome where
  /-- Art. 1(1): not a maintenance obligation within the scope. -/
  | outOfScope
  /-- Art. 4(4): the Lugano Convention applies to the chosen Lugano State court. -/
  | luganoConvention (state : Country)
  /-- The Member States whose courts have jurisdiction (empty: none, Art. 10). -/
  | forums (heads : List Head)
  deriving Repr

/-- Arts. 3 to 7: the heads in the outcome (empty for the first two outcomes). -/
def Outcome.heads : Outcome → List Head
  | .forums hs => hs
  | _ => []

/-- Arts. 1 to 7: the decision procedure for jurisdiction. -/
def jurisdiction (c : Claim) : Outcome :=
  if !c.relationship.inScope then .outOfScope
  else match c.luganoChoice with
    | some s => .luganoConvention s
    | none => if c.mainHeads.isEmpty then .forums c.residualHeads else .forums c.mainHeads

/-! ## Limit on proceedings (Art. 8) -/

/-- Art. 8: a debtor's application to modify a decision, or for a new decision. -/
structure ModificationBid where
  /-- The State where the decision was given. -/
  origin : Country
  /-- Whether the origin is a 2007 Hague Convention Contracting State (if not a Member State). -/
  originHagueContracting : Bool := false
  /-- The creditor was habitually resident in the State of origin when the decision was given. -/
  creditorResidentAtDecision : Bool
  /-- The creditor remains habitually resident there. -/
  creditorStillResident : Bool
  /-- The Member State where the debtor brings proceedings. -/
  forum : Country
  /-- Art. 8(2)(a): agreement under Art. 4 on that forum. -/
  agreedUnderArt4 : Bool := false
  /-- Art. 8(2)(b): the creditor submits under Art. 5. -/
  creditorAppears : Bool := false
  /-- Art. 8(2)(c): the Hague State of origin cannot or refuses to exercise jurisdiction. -/
  originDeclines : Bool := false
  /-- Art. 8(2)(d): the Hague decision cannot be recognised or declared enforceable in the
      forum. -/
  notRecognisable : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the exceptions; points (c) and (d) concern a Hague Contracting State of origin. -/
def ModificationBid.excepted (b : ModificationBid) : Bool :=
  b.agreedUnderArt4 || b.creditorAppears ||
    (!b.origin.isMS && (b.originDeclines || b.notRecognisable))

/-- Art. 8(1): the debtor cannot bring the proceedings in the forum. -/
def ModificationBid.barred (b : ModificationBid) : Bool :=
  (b.origin.isMS || b.originHagueContracting) && b.creditorResidentAtDecision &&
    b.creditorStillResident && b.forum.isMS && b.forum != b.origin && !b.excepted

/-! ## Lis pendens and related actions (Arts. 9, 12, 13) -/

/-- Art. 9: proceedings pending in a Member State, with the date of seising. -/
structure Pending where
  /-- The State of the court. -/
  state : Country
  /-- Art. 9: the date on which the court is deemed seised. -/
  seised : Date
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: the relation between two sets of proceedings. -/
structure Concurrent where
  /-- The proceedings first brought. -/
  first : Pending
  /-- The other proceedings. -/
  second : Pending
  /-- Art. 12: same cause of action and same parties. -/
  sameCauseAndParties : Bool
  /-- Art. 13(3): related actions. -/
  related : Bool := false
  /-- Art. 12(2): the jurisdiction of the court first seised is established. -/
  firstEstablished : Bool := false
  /-- Art. 13(2): both actions pending at first instance. -/
  firstInstance : Bool := true
  /-- Art. 13(2): the first court has jurisdiction over both and its law permits
      consolidation. -/
  consolidationPossible : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: what the court seised second does. -/
inductive CourtAction where
  | proceed
  | stay
  | decline
  | mayStay
  | mayStayOrDecline
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: the action of the court seised second (of its own motion under Art. 12;
    discretionary under Art. 13, declining only on a party's application). -/
def secondCourtAction (k : Concurrent) : CourtAction :=
  if k.first.state == k.second.state || !decide (k.first.seised < k.second.seised) then .proceed
  else if k.sameCauseAndParties then (if k.firstEstablished then .decline else .stay)
  else if k.related then
    (if k.firstInstance && k.consolidationPossible then .mayStayOrDecline else .mayStay)
  else .proceed

/-! ## Applicable law: Art. 15 and the 2007 Hague Protocol -/

/-- Protocol Art. 8: a designation of the applicable law by the parties. -/
structure Designation where
  /-- The designated law. -/
  law : Country
  /-- Art. 8(1)(a) to (d): the law is one the parties may designate (nationality or habitual
      residence of a party at designation, law of the property regime or of divorce). -/
  permittedBasis : Bool
  /-- Art. 8(2): in writing or recorded in an accessible medium, and signed by both parties. -/
  inWriting : Bool
  /-- Art. 8(3): the creditor is an adult who, by reason of an impairment or insufficiency of
      personal faculties, cannot protect his or her interest. -/
  impairedAdult : Bool := false
  /-- Art. 8(5): applying the law would lead to manifestly unfair or unreasonable consequences
      and the parties were not fully informed and aware of the consequences at designation. -/
  unfairUninformed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15: the facts relevant to the law applicable under the Protocol. -/
structure LawCase where
  /-- The Member State of the authority seised. -/
  forum : Country
  /-- The relationship. -/
  relationship : Relationship
  /-- Age of the creditor (Protocol Arts. 4(1)(b) and 8(3)). -/
  creditorAge : Nat
  /-- Habitual residence of the creditor (Protocol Art. 3). -/
  creditorResidence : Country
  /-- Habitual residence of the debtor (Protocol Arts. 4(3) and 6). -/
  debtorResidence : Country
  /-- Whether the creditor brought the proceedings (Protocol Art. 4(3)). -/
  creditorIsClaimant : Bool := true
  /-- Common nationality of the parties (Protocol Arts. 4(4) and 6). -/
  commonNationality : Option Country := none
  /-- The laws under which the creditor can obtain maintenance from the debtor. -/
  obtainable : List Country := []
  /-- Protocol Art. 5: a spouse objects to the law of the creditor's residence. -/
  spouseObjects : Bool := false
  /-- Protocol Art. 5: the State with a closer connection with the marriage, if any. -/
  closerConnection : Option Country := none
  /-- Protocol Art. 7: the parties expressly and validly designated the law of the forum State
      for this proceeding (Art. 7(2): if made before the proceedings, in a signed agreement in
      writing or durable record). -/
  proceedingDesignation : Bool := false
  /-- Protocol Art. 8: a designation. -/
  designation : Option Designation := none
  deriving Repr

/-- Protocol Arts. 3 to 8: the rule that designates the law. -/
inductive LawBasis where
  | proceedingDesignation
  | designation
  | creditorResidence
  | lexFori
  | commonNationality
  | closerConnection
  deriving DecidableEq, Repr

/-- Protocol Art. 4(1): the privileged relationships (parents towards children, others than
    parents towards persons under 21 except spouses, children towards parents). -/
def LawCase.privileged (l : LawCase) : Bool :=
  match l.relationship with
  | .parentToChild | .childToParent => true
  | .otherFamily | .affinity => decide (l.creditorAge < 21)
  | _ => false

/-- Protocol Art. 4: the creditor can obtain maintenance under the law of `s`. -/
def LawCase.obtains (l : LawCase) (s : Country) : Bool := l.obtainable.contains s

/-- Protocol Art. 8: the valid designation, if any (not for persons under 18 or impaired
    adults, Art. 8(3); not applied in the case of Art. 8(5)). -/
def LawCase.validDesignation (l : LawCase) : Option Country :=
  match l.designation with
  | some d =>
      if d.permittedBasis && d.inWriting && !decide (l.creditorAge < 18) && !d.impairedAdult &&
          !d.unfairUninformed then
        some d.law
      else none
  | none => none

/-- Protocol Art. 4(4): the common nationality, failing which the law designated before. -/
def LawCase.nationalityOr (l : LawCase) (fallback : Country × LawBasis) : Country × LawBasis :=
  match l.commonNationality with
  | some n => (n, .commonNationality)
  | none => fallback

/-- Protocol Art. 4(2) to (4): the cascade for the privileged relationships. -/
def LawCase.privilegedLaw (l : LawCase) : Country × LawBasis :=
  if l.creditorIsClaimant && l.forum == l.debtorResidence then
    if l.obtains l.forum then (l.forum, .lexFori)
    else if l.obtains l.creditorResidence then (l.creditorResidence, .creditorResidence)
    else l.nationalityOr (l.creditorResidence, .creditorResidence)
  else if l.obtains l.creditorResidence then (l.creditorResidence, .creditorResidence)
  else if l.obtains l.forum then (l.forum, .lexFori)
  else l.nationalityOr (l.forum, .lexFori)

/-- Protocol Art. 5: spouses and former spouses. -/
def LawCase.spousalLaw (l : LawCase) : Country × LawBasis :=
  match l.closerConnection with
  | some s =>
      if l.spouseObjects && s != l.creditorResidence then (s, .closerConnection)
      else (l.creditorResidence, .creditorResidence)
  | none => (l.creditorResidence, .creditorResidence)

/-- Art. 15 with Protocol Arts. 3 to 8: the applicable law; `none` where the forum does not
    apply Chapter III (Denmark, third States), which then follows its own rules. Protocol
    Art. 7 is applied first, then Art. 8, then Arts. 5, 4 and 3. -/
def applicableLaw (l : LawCase) : Option (Country × LawBasis) :=
  if !appliesChapterIII l.forum then none
  else if l.proceedingDesignation then some (l.forum, .proceedingDesignation)
  else match l.validDesignation with
    | some s => some (s, .designation)
    | none =>
      if l.relationship.isSpousal then some l.spousalLaw
      else if l.privileged then some l.privilegedLaw
      else some (l.creditorResidence, .creditorResidence)

/-- Protocol Art. 6: the debtor's special defence, outside parent-to-child and spousal
    obligations, when no obligation exists under the law of the debtor's residence nor under
    the law of the common nationality, if any. -/
def LawCase.specialDefence (l : LawCase) (obligationUnder : Country → Bool) : Bool :=
  match l.relationship with
  | .parentToChild | .spouses | .formerSpouses => false
  | _ =>
    !obligationUnder l.debtorResidence &&
      (match l.commonNationality with
       | some n => !obligationUnder n
       | none => true)

/-- Protocol Art. 3(2): the law of the creditor's habitual residence on date `d`, from the
    residence history (start date, State), taking the latest residence begun on or before `d`. -/
def creditorLawOn (history : List (Date × Country)) (d : Date) : Option Country :=
  history.foldl (fun acc e => if decide (e.1 ≤ d) then
    (match acc with
     | some (s, _) => if decide (s ≤ e.1) then some e else acc
     | none => some e) else acc) none |>.map Prod.snd

/-- Protocol Art. 11: matters for which the applicable law is consulted. -/
inductive Matter where
  /-- Art. 11(a): whether, to what extent and from whom maintenance may be claimed. -/
  | entitlement
  /-- Art. 11(b): retroactive maintenance. -/
  | retroactive
  /-- Art. 11(c): basis of calculation and indexation. -/
  | calculation
  /-- Art. 11(d): who may institute proceedings. -/
  | standing
  /-- Art. 11(d): procedural capacity and representation, excluded. -/
  | proceduralCapacity
  /-- Art. 11(e): prescription or limitation periods. -/
  | limitation
  /-- Art. 11(f): extent of the debtor's obligation towards a public body seeking
      reimbursement. -/
  | publicBodyReimbursement
  deriving DecidableEq, Repr

/-- Protocol Art. 11: whether the applicable law governs the matter. -/
def Matter.governedByApplicableLaw : Matter → Bool
  | .proceduralCapacity => false
  | _ => true

/-- Protocol Art. 14: the factors always taken into account in fixing the amount, whatever the
    applicable law. -/
structure AmountFactors where
  /-- The needs of the creditor were considered. -/
  creditorNeeds : Bool
  /-- The resources of the debtor were considered. -/
  debtorResources : Bool
  /-- Any compensation awarded in place of periodical payments was considered. -/
  lumpSumCompensation : Bool
  deriving DecidableEq, Repr

/-- Protocol Art. 14: the amount was determined lawfully as to the mandatory factors. -/
def AmountFactors.compliant (f : AmountFactors) : Bool :=
  f.creditorNeeds && f.debtorResources && f.lumpSumCompensation

/-- Protocol Art. 8(3): a designation never applies to a creditor under 18. -/
theorem validDesignation_minor (l : LawCase) (h : l.creditorAge < 18) :
    l.validDesignation = none := by
  unfold LawCase.validDesignation
  cases l.designation with
  | none => rfl
  | some d => simp [h]

/-- Protocol Art. 4(2): a privileged creditor who obtains nothing under the law of residence
    falls back on the forum, outside Art. 4(3). -/
theorem privileged_lexFori (l : LawCase) (h3 : (l.creditorIsClaimant && l.forum == l.debtorResidence) = false)
    (hc : l.obtains l.creditorResidence = false) (hf : l.obtains l.forum = true) :
    l.privilegedLaw = (l.forum, .lexFori) := by
  simp [LawCase.privilegedLaw, h3, hc, hf]

/-! ## Recognition and enforcement (Chapter IV) -/

/-- Art. 16: the route of a decision from `origin` enforced in `enforcement`. -/
inductive Route where
  /-- Section 1 (Arts. 17 to 22): no exequatur. -/
  | noExequatur
  /-- Section 2 (Arts. 23 to 38): declaration of enforceability. -/
  | exequatur
  /-- Not a cross-border case between Member States. -/
  | notCovered
  deriving DecidableEq, Repr

/-- Art. 16: the route, by the origin's position under the Protocol: Art. 17 (recognition and
    enforceability without a declaration) or Art. 23 and Art. 26 (recognition, declaration of
    enforceability). -/
def route (origin enforcement : Country) : Route :=
  if !origin.isMS || !enforcement.isMS || origin == enforcement then .notCovered
  else if protocolBound origin then .noExequatur else .exequatur

/-- Art. 21: the debtor's objection to enforcement in the Member State of enforcement. -/
structure Objection where
  /-- Art. 21(2): the debtor applies. -/
  debtorApplies : Bool := true
  /-- Whole years elapsed since the right to enforce arose. -/
  elapsedYears : Nat
  /-- Limitation period of the Member State of origin, in years. -/
  limitationOrigin : Nat
  /-- Limitation period of the Member State of enforcement, in years. -/
  limitationEnforcement : Nat
  /-- Art. 21(2), second subparagraph: irreconcilable with a decision recognisable there. -/
  irreconcilable : Bool := false
  /-- Art. 21(2), third subparagraph: the other decision only modifies on changed
      circumstances. -/
  modification : Bool := false
  /-- Art. 21(3), first subparagraph: a review under Art. 19 is pending in the State of
      origin. -/
  reviewPending : Bool := false
  /-- Art. 21(3), second subparagraph: enforceability suspended in the State of origin. -/
  suspendedInOrigin : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21: the response of the competent authority of enforcement. -/
inductive Response where
  | refuse
  | suspend
  | mayRefuse
  | maySuspend
  | enforce
  deriving DecidableEq, Repr

/-- Art. 21(2), first subparagraph: extinguished under the law with the longer period. -/
def Objection.prescribed (o : Objection) : Bool :=
  decide (max o.limitationOrigin o.limitationEnforcement ≤ o.elapsedYears)

/-- Art. 21(2), (3): the response to the debtor's application. -/
def art21 (o : Objection) : Response :=
  if !o.debtorApplies then .enforce
  else if o.prescribed then .refuse
  else if o.suspendedInOrigin then .suspend
  else if o.irreconcilable && !o.modification then .mayRefuse
  else if o.reviewPending then .maySuspend
  else .enforce

/-- Art. 24: facts on the grounds of refusal of recognition (Section 2). -/
structure RecognitionFacts where
  /-- Art. 24(a): manifestly contrary to public policy (not on jurisdiction rules). -/
  publicPolicy : Bool := false
  /-- Art. 24(b): default of appearance without timely service. -/
  defaultWithoutService : Bool := false
  /-- Art. 24(b): the defendant failed to challenge the decision when possible. -/
  failedToChallenge : Bool := false
  /-- Art. 24(c): irreconcilable with a decision of the State addressed. -/
  irreconcilableLocal : Bool := false
  /-- Art. 24(d): irreconcilable with an earlier recognisable decision (same cause, parties). -/
  irreconcilableEarlier : Bool := false
  /-- Art. 24, last subparagraph: the decision only modifies an earlier one on changed
      circumstances. -/
  modification : Bool := false
  deriving DecidableEq, Repr

/-- Art. 24 (and Art. 34(1) on appeal): recognition is refused. -/
def art24Refused (f : RecognitionFacts) : Bool :=
  f.publicPolicy || (f.defaultWithoutService && !f.failedToChallenge) ||
    (!f.modification && (f.irreconcilableLocal || f.irreconcilableEarlier))

/-- Art. 30: latest day (day number) for the declaration of enforceability, 30 days after the
    completion of the formalities of Art. 28 (save exceptional circumstances). -/
def declarationDeadline (hol : List Date) (formalities : Date) : Nat :=
  periodEnd hol formalities (.days 30)

/-- Art. 32(5): the appeal period in days, by the habitual residence of the party against whom
    enforcement is sought. -/
def appealPeriodDays (declaringState residence : Country) : Nat :=
  if residence.isMS && residence != declaringState then 45 else 30

/-- Art. 32(5): last day (day number) for an appeal against the declaration, from service. -/
def appealDeadline (hol : List Date) (service : Date) (declaringState residence : Country) : Nat :=
  periodEnd hol service (.days (appealPeriodDays declaringState residence))

/-- Art. 34(2): last day (day number) for the appeal court's decision, 90 days from seising. -/
def appealDecisionDeadline (hol : List Date) (seised : Date) : Nat :=
  periodEnd hol seised (.days 90)

/-! ## Legal aid (Arts. 44 to 47) -/

/-- Art. 56(1): the type of a creditor's application through the Central Authorities. -/
inductive Art56Application where
  | recognition
  | enforcement
  | establishment
  | establishmentNoRecognition
  | modificationHere
  | modificationElsewhere
  deriving DecidableEq, Repr

/-- Art. 46(2): applications under Art. 56(1)(a) and (b), where free aid cannot be refused on the
    merits. -/
def Art56Application.isAOrB : Art56Application → Bool
  | .recognition | .enforcement => true
  | _ => false

/-- Arts. 46 and 47: an application or proceedings in which legal aid is sought. -/
structure AidRequest where
  /-- Art. 46(1): a creditor's application under Art. 56, if any. -/
  art56 : Option Art56Application := none
  /-- The relationship. -/
  relationship : Relationship
  /-- Age of the person to whom maintenance is owed, at the application. -/
  creditorAge : Nat
  /-- Art. 46(2): the authority considers the application manifestly unfounded. -/
  manifestlyUnfounded : Bool := false
  /-- Art. 47(2): recognition, enforceability or enforcement proceedings. -/
  recognitionOrEnforcement : Bool := false
  /-- Art. 47(2): the party had legal aid or a cost exemption in the State of origin. -/
  aidInOrigin : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 46 and 47: the legal aid regime. -/
inductive AidOutcome where
  /-- Art. 46(1): free legal aid. -/
  | free
  /-- Art. 46(2): free legal aid, which the authority may refuse as manifestly unfounded. -/
  | freeButRefusable
  /-- Art. 47(2): most favourable aid of the State of enforcement. -/
  | mostFavourable
  /-- Art. 47(1): national law (means and merits tests). -/
  | nationalLaw
  deriving DecidableEq, Repr

/-- Arts. 46 and 47: the legal aid regime that applies. -/
def legalAid (r : AidRequest) : AidOutcome :=
  match r.art56 with
  | some k =>
      if r.relationship == .parentToChild && decide (r.creditorAge < 21) then
        (if r.manifestlyUnfounded && !k.isAOrB then .freeButRefusable else .free)
      else if r.recognitionOrEnforcement && r.aidInOrigin then .mostFavourable
      else .nationalLaw
  | none => if r.recognitionOrEnforcement && r.aidInOrigin then .mostFavourable else .nationalLaw

/-- Art. 44(5): no security, bond or deposit may be required for costs in maintenance
    proceedings. -/
def securityForCostsAllowed : Bool := false

/-! ## Theorems -/

/-- Art. 4(3): no agreement is valid in a dispute on maintenance towards a child under 18. -/
theorem agreementValid_child (c : Claim) (a : Agreement) (h : c.childUnder18 = true) :
    c.agreementValid a = false := by
  simp [Claim.agreementValid, h]

/-- Helper for Art. 4(3): no choice head for a child under 18. -/
theorem agreementHeads_child (c : Claim) (h : c.childUnder18 = true) : c.agreementHeads = [] := by
  unfold Claim.agreementHeads
  cases c.agreement with
  | none => rfl
  | some a => simp [agreementValid_child c a h]

/-- Helper for Art. 4(3): no exclusive choice for a child under 18. -/
theorem exclusiveChoice_child (c : Claim) (h : c.childUnder18 = true) :
    c.exclusiveChoice = false := by
  unfold Claim.exclusiveChoice
  cases c.agreement with
  | none => rfl
  | some a => simp [agreementValid_child c a h]

/-- Helper for Art. 4(4): no Lugano choice for a child under 18. -/
theorem luganoChoice_child (c : Claim) (h : c.childUnder18 = true) : c.luganoChoice = none := by
  unfold Claim.luganoChoice
  cases c.agreement with
  | none => rfl
  | some a => simp [h]

/-- Helper for Art. 3: ancillary heads have the given ground. -/
theorem ground_of_mem_ancillaryHead {g : Ground} {o : Option Ancillary} {h : Head}
    (hm : h ∈ ancillaryHead g o) : h.ground = g := by
  unfold ancillaryHead at hm
  split at hm
  · split at hm
    · simp at hm; subst hm; rfl
    · simp at hm
  · simp at hm

/-- Helper for Art. 3: no Art. 3 head rests on a choice. -/
theorem art3_not_choice (c : Claim) (h : Head) (hm : h ∈ c.art3) : h.ground ≠ .choice := by
  unfold Claim.art3 at hm
  simp only [List.mem_append] at hm
  rcases hm with ((h1 | h2) | h3) | h4
  · split at h1 <;> simp at h1; subst h1; simp
  · split at h2 <;> simp at h2; subst h2; simp
  · rw [ground_of_mem_ancillaryHead h3]; simp
  · rw [ground_of_mem_ancillaryHead h4]; simp

/-- Helper for Art. 5: appearance heads do not rest on a choice. -/
theorem appearance_not_choice (c : Claim) (h : Head) (hm : h ∈ c.appearanceHeads) :
    h.ground ≠ .choice := by
  unfold Claim.appearanceHeads at hm
  split at hm
  · split at hm
    · simp at hm; subst hm; simp
    · simp at hm
  · simp at hm

/-- Helper for Art. 6: subsidiary heads do not rest on a choice. -/
theorem subsidiary_not_choice (c : Claim) (h : Head) (hm : h ∈ c.subsidiaryHeads) :
    h.ground ≠ .choice := by
  unfold Claim.subsidiaryHeads at hm
  split at hm
  · simp at hm
  · simp only [List.mem_map] at hm
    obtain ⟨_, _, rfl⟩ := hm
    simp

/-- Helper for Art. 7: forum necessitatis heads do not rest on a choice. -/
theorem necessitatis_not_choice (c : Claim) (h : Head) (hm : h ∈ c.necessitatisHeads) :
    h.ground ≠ .choice := by
  unfold Claim.necessitatisHeads at hm
  cases hn : c.necessity with
  | none => simp [hn] at hm
  | some n =>
    simp only [hn] at hm
    split at hm
    · simp at hm; simp [hm]
    · simp at hm

/-- Helper for Arts. 6 and 7: residual heads do not rest on a choice. -/
theorem residual_not_choice (c : Claim) (h : Head) (hm : h ∈ c.residualHeads) :
    h.ground ≠ .choice := by
  unfold Claim.residualHeads at hm
  split at hm
  · exact necessitatis_not_choice c h hm
  · exact subsidiary_not_choice c h hm

/-- Art. 4(3): a court never derives jurisdiction from a choice of court in a dispute on
    maintenance towards a child under 18. -/
theorem choice_never_child (c : Claim) (h : c.childUnder18 = true) :
    ∀ hd ∈ (jurisdiction c).heads, hd.ground ≠ .choice := by
  intro hd hm
  unfold jurisdiction at hm
  rw [luganoChoice_child c h] at hm
  split at hm
  · simp [Outcome.heads] at hm
  · simp only at hm
    split at hm
    · exact residual_not_choice c hd hm
    · simp only [Outcome.heads, Claim.mainHeads, exclusiveChoice_child c h, agreementHeads_child c h,
        List.append_nil, List.mem_append] at hm
      rcases hm with h1 | h2
      · exact art3_not_choice c hd (by simpa using h1)
      · exact appearance_not_choice c hd h2

/-- Arts. 16(2) and 17: a decision given in a Member State bound by the Protocol is enforced in
    another Member State without exequatur. -/
theorem protocol_no_exequatur (o e : Country) (ho : o.isMS = true) (he : e.isMS = true)
    (hne : o ≠ e) (hp : protocolBound o = true) : route o e = .noExequatur := by
  simp [route, ho, he, hne, hp]

/-- Arts. 15 to 17: every Member State other than Denmark is bound by the Protocol. -/
theorem protocolBound_iff (c : Country) : protocolBound c = true ↔ c.isMS = true ∧ c ≠ .DK := by
  simp [protocolBound]

/-- Counterexample, Arts. 16(3) and 26: Danish decisions applying the Regulation still need a
    declaration of enforceability. -/
theorem denmark_needs_exequatur : route .DK .DE = .exequatur := by decide

/-- Art. 32(5): the appeal period of a party resident in another Member State is never shorter. -/
theorem appealPeriodDays_le (s r : Country) : 30 ≤ appealPeriodDays s r ∧ appealPeriodDays s r ≤ 45 := by
  unfold appealPeriodDays; split <;> omega

/-- Helper for Art. 32(5): a longer period in days never ends earlier (Reg 1182/71). -/
theorem periodEnd_days_le (hol : List Date) (ev : Date) {m n : Nat} (hm : 2 ≤ m) (hmn : m ≤ n) :
    periodEnd hol ev (.days m) ≤ periodEnd hol ev (.days n) := by
  have h1 := nextWorkingDay_mono hol (show ev.toDays + m ≤ ev.toDays + n by omega)
  have hn : 2 ≤ n := by omega
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, decide_eq_true hm, decide_eq_true hn,
    ite_true, ge_iff_le]
  exact Nat.max_le.mpr ⟨Nat.le_trans h1 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 32(5): for the same service, the 30-day deadline never ends after the 45-day one. -/
theorem appeal_periods_ordered (hol : List Date) (service : Date) (s r : Country)
    (hr : r.isMS = true) (hne : r ≠ s) :
    appealDeadline hol service s s ≤ appealDeadline hol service s r := by
  unfold appealDeadline
  apply periodEnd_days_le hol service <;> simp [appealPeriodDays, hr, hne]

/-- Art. 32(5): any appeal period ends at least 30 days after service. -/
theorem appealDeadline_ge (hol : List Date) (service : Date) (s r : Country) :
    service.toDays + 30 ≤ appealDeadline hol service s r := by
  have h := days_le_periodEnd hol service (appealPeriodDays s r)
  have := (appealPeriodDays_le s r).1
  unfold appealDeadline; omega

/-- Art. 8(1): the debtor is barred only while the creditor remains resident in the State of
    origin. -/
theorem barred_requires_residence (b : ModificationBid) (h : b.barred = true) :
    b.creditorStillResident = true := by
  simp only [ModificationBid.barred, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-- Art. 8(2)(b): the creditor's appearance in the debtor's forum lifts the bar. -/
theorem appearance_lifts_bar (b : ModificationBid) (h : b.creditorAppears = true) :
    b.barred = false := by
  simp [ModificationBid.barred, ModificationBid.excepted, h]

/-- Art. 12: a court seised later of the same cause between the same parties in another Member
    State never simply proceeds. -/
theorem lis_pendens_no_proceed (k : Concurrent) (hs : k.first.state ≠ k.second.state)
    (ht : k.first.seised < k.second.seised) (hc : k.sameCauseAndParties = true) :
    secondCourtAction k = .stay ∨ secondCourtAction k = .decline := by
  unfold secondCourtAction
  simp only [hs, ht, hc, beq_iff_eq, decide_true, Bool.not_true, Bool.or_false, ite_true]
  split <;> simp_all

/-- Art. 21(2): prescription is judged under the longer period: no refusal on that ground
    while that period runs, even if the shorter one has expired. -/
theorem longer_period_prevails (o : Objection)
    (h : o.elapsedYears < max o.limitationOrigin o.limitationEnforcement) :
    o.prescribed = false := by
  simp [Objection.prescribed]; omega

/-- Art. 21(2): once prescribed, always prescribed later. -/
theorem prescribed_mono (o : Objection) (k : Nat) (h : o.prescribed = true) :
    ({ o with elapsedYears := o.elapsedYears + k } : Objection).prescribed = true := by
  simp [Objection.prescribed] at *; omega

/-- Art. 21(3), second subparagraph: suspension in the State of origin compels suspension unless
    the right is prescribed. -/
theorem suspended_in_origin (o : Objection) (ha : o.debtorApplies = true)
    (hp : o.prescribed = false) (hs : o.suspendedInOrigin = true) : art21 o = .suspend := by
  simp [art21, ha, hp, hs]

/-- Art. 24, last subparagraph: a modification on changed circumstances is never refused as
    irreconcilable. -/
theorem modification_not_irreconcilable (f : RecognitionFacts) (hm : f.modification = true)
    (hp : f.publicPolicy = false) (hd : f.defaultWithoutService = false) :
    art24Refused f = false := by
  simp [art24Refused, hm, hp, hd]

/-- Art. 46(2): free legal aid for applications under Art. 56(1)(a) and (b) concerning a child
    under 21 cannot be refused on the merits. -/
theorem free_aid_a_b (r : AidRequest) (k : Art56Application) (hk : k.isAOrB = true)
    (h56 : r.art56 = some k) (hr : r.relationship = .parentToChild) (ha : r.creditorAge < 21) :
    legalAid r = .free := by
  simp [legalAid, h56, hr, ha, hk]

/-- Counterexample, Art. 3(c): a status court whose jurisdiction rests solely on nationality
    confers no maintenance jurisdiction. -/
theorem nationality_only_status_excluded :
    ancillaryHead .ancillaryStatus (some ⟨.FR, true⟩) = [] := by decide

/-- Example for Art. 5: spouses chose French courts exclusively; the defendant appears in Italy
    without contesting. -/
def spousesWithAppearance : Claim :=
  { relationship := .spouses
    creditorResidence := .FR
    debtorResidence := .DE
    agreement := some { chosen := .FR, inWriting := true }
    appearance := some ⟨.IT, false⟩ }

/-- Counterexample, Art. 5: an exclusive choice does not yield a single forum when the defendant
    appears elsewhere without contesting. -/
theorem appearance_beside_exclusive_choice :
    (jurisdiction spousesWithAppearance).heads =
      [⟨.FR, .choice⟩, ⟨.IT, .appearance⟩] := by decide

/-- Example for Art. 3: a child of 8 living in Austria claims from the father living in
    Germany. -/
def childAustria : Claim :=
  { relationship := .parentToChild
    childAge := some 8
    creditorResidence := .AT
    debtorResidence := .DE }

/-- Non-vacuity, Art. 3: the child may sue in either State. -/
theorem jurisdiction_witness :
    (jurisdiction childAustria).heads =
      [⟨.DE, .defendantResidence⟩, ⟨.AT, .creditorResidence⟩] := by decide

/-- Non-vacuity, Art. 46(1): a free legal aid outcome exists. -/
theorem legalAid_witness :
    ∃ r : AidRequest, legalAid r = .free :=
  ⟨{ art56 := some .establishment, relationship := .parentToChild, creditorAge := 19 }, by decide⟩

/-- Art. 15: Denmark does not apply Chapter III; its courts follow their own rules. -/
theorem denmark_no_protocol (l : LawCase) (h : l.forum = .DK) : applicableLaw l = none := by
  simp [applicableLaw, appliesChapterIII, h]

end EuLaw.CivilJustice.Maintenance
