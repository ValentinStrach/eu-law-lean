import EuLawLean.Economy.Euro
import EuLawLean.Institutions.OfficialJournal

/-!
# Protection of the euro against counterfeiting: Council Regulation (EC) No 1338/2001

Council Regulation (EC) No 1338/2001 of 28 June 2001 laying down measures necessary for the
protection of the euro against counterfeiting, OJ L 181, 4.7.2001, p. 6,
ELI <http://data.europa.eu/eli/reg/2001/1338/oj>.

Version used: consolidated text 02001R1338-20090123, retrieved from CELLAR on 11 December 2026.
It includes the only amending act recorded by CELLAR, Council Regulation (EC) No 44/2009 of
18 December 2008 (M1, OJ L 17, 22.1.2009, p. 1, in force on the day following publication), and
the corrigendum OJ L 104, 23.4.2015, p. 52 (C1), which touched the last two sentences of
Art. 5(2) and the footnotes of Art. 6(1) and 6(1a) (ECB framework and lists of machines). The
corrigendum is later than the date of the consolidated version but is already in it. No later
amendment is recorded. Pending proposals were not checked against their text; none is modelled.

Also read in this run, from CELLAR: Council Regulation (EC) No 1339/2001 of 28 June 2001
extending the effects of Regulation 1338/2001 to the Member States which have not adopted the
euro (OJ L 181, 4.7.2001, p. 11) and Council Regulation (EC) No 45/2009 of 18 December 2008
replacing its Art. 1 (OJ L 17, 22.1.2009, p. 4, in force on the twentieth day following
publication).

## Units

Shares are in basis points (5 % is `500`). Dates use `EuLaw.Time.Date`; entry into force uses
`EuLaw.Institutions.OfficialJournal.entryIntoForce`. Whether a Member State has adopted the euro
on a date reuses `EuLaw.Economy.Euro.isEuroArea` (Annex to Regulation 974/98).

## Checked figures and rules

* Art. 1(1), (3): purpose; national criminal law unaffected.
* Art. 1(2): counterfeiting is (a) fraudulent making or altering of euro notes or coins,
  (b) fraudulent uttering of counterfeits, (c) import, export, transport, receiving or
  obtaining of counterfeits with a view to uttering and with knowledge that they are
  counterfeit, (d) fraudulent making, receiving, obtaining or possession of peculiarly adapted
  means or of protective components (holograms). Mere possession of counterfeit notes is not
  listed.
* Art. 2(a): counterfeit notes and coins are denominated in euro or have the appearance of euro
  notes or coins, and are fraudulently made or altered. Art. 2(b): the four tasks of competent
  national authorities, with their typical bodies ("in particular"). Arts. 2(c), (e) to (g):
  references to Directive 2006/48, the Geneva Convention of 20 April 1929, the Europol
  Convention and Directive 2007/64, recorded as written; their successor acts were not read.
* Art. 3(1): data on counterfeits discovered in the Member States are gathered and indexed by
  the competent national authorities and communicated to the ECB; Art. 3(2): the ECB gathers
  data on counterfeits discovered in non-member countries; Art. 3(3): access for competent
  national authorities, for the Commission within its areas of responsibility, and for Europol
  under an agreement with the ECB.
* Art. 4: the NAC is designated or established in agreement with the ECB; samples requested are
  provided without delay; new types meeting the ECB criteria go to the ECB; transport between
  authorities and Union institutions and bodies is permitted with transport orders at all
  times; evidence in criminal proceedings is preserved, part of a batch may be sent; the ECB
  sends results to the competent national authorities, the Commission and Europol.
* Art. 5: the same for coins, with the CNAC (no ECB agreement required) and the ETSC; the ECB
  provides the CNAC with coin data; the ETSC has access to the ECB coin data, and sends results
  to the competent national authorities and the ECB, which forwards them to Europol.
* Art. 6(1): credit institutions, payment service providers (within their payment activity),
  bureaux de change, transporters of funds, traders and casinos running ATMs on a secondary
  basis (within those activities) and any other institution processing and distributing cash
  to the public must check the authenticity of euro notes and coins received which they intend
  to put back into circulation; for notes, along ECB procedures; they must withdraw all euro
  notes and coins received which they know or have sufficient reason to believe to be
  counterfeit and hand them over immediately to the competent national authorities.
* Art. 6(1a): in Member States without the euro, checks by trained personnel or by a machine
  on the ECB list (notes) or the Commission list (coins).
* Art. 6(2): effective, proportionate and deterrent sanctions for breaches of Art. 6(1).
* Art. 6(3): national provisions for the first subparagraph of Art. 6(1) by 31 December 2011
  at the latest, with information to the Commission and the ECB.
* Art. 7: cooperation among Member States, Commission and ECB, and with Europol; three areas;
  early warning system of the national central offices, the ECB and, where necessary, the
  Commission.
* Art. 8: information on every case goes to the national central office, for forwarding to
  Europol through the Europol national unit.
* Art. 9: cooperation with non-member countries and international organisations in close
  association with the ECB; agreements must enable Art. 3(2) to be applied.
* Art. 10: lists of competent national authorities sent to the ECB and the Commission and
  published in the Official Journal.
* Art. 11: Arts. 3, 4, 7, 8 and 9 apply, as far as possible, to unauthorised euro notes.
* Art. 12: Arts. 1 to 11 have effect in the Member States which have adopted the euro;
  Art. 1 of Regulation 1339/2001 (as replaced by Regulation 45/2009) extends Arts. 1 to 11, as
  amended by Regulation 44/2009, to the other Member States.
* Art. 13: entry into force on the day of publication (4 July 2001), application from
  1 January 2002, and from publication for notes and coins not yet issued but intended to be
  issued; Art. 2 of Regulation 1339/2001 has the same dates.

## Case law

* C-772/21 (20 April 2023), operative part read in this run: the ECB minimum standards for
  automated fitness checking (Art. 6(2) of Decision ECB/2010/14) do not apply to cash handlers;
  but Arts. 3(1) and 10(1) of that Decision, read with Art. 6(1) of this Regulation, require
  cash handlers to remedy a situation where an inspection by a national central bank of a euro
  area Member State has shown that their machines cannot detect unfit notes below a 5 %
  tolerance level; and a Member State may not require cash handlers to comply with those
  minimum standards. Fitness checking is not in the text of Art. 6(1), which covers
  authenticity only: it enters through Decision ECB/2010/14, which was not read in this run.

## Assumptions

* Art. 1(2)(c) does not use the word "fraudulent": the intent to utter and the knowledge are its
  only conditions here. Points (a), (b), (d) require fraudulence.
* Art. 6(1): traders and casinos are within scope only for notes, since their secondary
  activity is the distribution of notes via ATMs.
* Art. 6(1): the withdrawal duty applies to all euro cash received on knowledge or sufficient
  reason to believe, whether or not the handler intends to recirculate it.
* Art. 6(1a) derogates from the second subparagraph (notes) but speaks of notes and coins: read
  as fixing the method for both in Member States without the euro. In euro area Member States,
  this Regulation fixes no method for coins (Regulation 1210/2010, not read, does).
* Art. 6(1a) reaches Member States without the euro only through Regulation 1339/2001 as
  replaced by Regulation 45/2009, whose reference to "Regulation 1338/2001 as amended by
  Regulation 44/2009" is read as static: the derogation applies there from 11 February 2009,
  the entry into force of 45/2009, not from 23 January 2009.
* Arts. 4(2), 5(2): the stated purpose of transport (facilitating authenticity checks) is read
  as a rationale, not a condition; the conditions are authorised endpoints and transport
  orders at all times.
* Arts. 4(3), 5(3): where suspected counterfeits are needed as evidence, the duty to provide
  samples gives way to an option to send part of the batch.
* C-772/21: a machine is "not capable of detecting, below a 5 % tolerance level" when the share
  of unfit notes it fails to detect is 5 % or more.
-/

namespace EuLaw.Economy.EuroCounterfeiting

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Art. 13; Regulations 44/2009, 1339/2001 and 45/2009) -/

/-- Art. 13: publication of Regulation 1338/2001 (OJ L 181, 4.7.2001); Regulation 1339/2001 was
    published in the same issue. -/
def published : Date := ⟨2001, 7, 4⟩

/-- Art. 13, first paragraph: entry into force on the day of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 13, second paragraph: general date of application. -/
def applicationDate : Date := ⟨2002, 1, 1⟩

/-- Art. 13, second paragraph (and Art. 2 of Regulation 1339/2001): the Regulation applies from
    1 January 2002 and, from publication, to notes and coins not yet issued but intended to be
    issued. -/
def applies (t : Date) (notYetIssued : Bool) : Bool :=
  decide (applicationDate ≤ t) || (notYetIssued && decide (published ≤ t))

/-- Art. 13: entry into force on 4 July 2001. -/
theorem inForce_eq : inForce = ⟨2001, 7, 4⟩ := rfl

/-- Art. 13: once applicable, the Regulation stays applicable. -/
theorem applies_mono {t t' : Date} (h : t ≤ t') (b : Bool) (ha : applies t b = true) :
    applies t' b = true := by
  have h' : t.toDays ≤ t'.toDays := h
  unfold applies at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  rcases ha with ha | ⟨hb, ha⟩
  · exact Or.inl (Nat.le_trans (show applicationDate.toDays ≤ t.toDays from ha) h')
  · exact Or.inr ⟨hb, Nat.le_trans (show published.toDays ≤ t.toDays from ha) h'⟩

/-- Art. 13: in autumn 2001 the Regulation already covered the euro notes and coins about to be
    issued, but not yet cash already issued. -/
theorem early_application :
    applies ⟨2001, 9, 1⟩ true = true ∧ applies ⟨2001, 9, 1⟩ false = false := by decide

/-- Regulation 44/2009 (amending Art. 6), Art. 2: published on 22 January 2009, in force on the
    day following publication. -/
def amend44Published : Date := ⟨2009, 1, 22⟩

/-- Art. 2 of Regulation 44/2009: entry into force. -/
def amend44InForce : Date := entryIntoForce amend44Published (some .dayFollowing)

/-- Regulation 45/2009 (replacing Art. 1 of Regulation 1339/2001), Art. 2: published on
    22 January 2009, in force on the twentieth day following publication. -/
def amend45InForce : Date := entryIntoForce amend44Published (some .twentiethDay)

/-- Art. 2 of Regulations 44/2009 and 45/2009: 23 January and 11 February 2009. -/
theorem amendments_inForce :
    amend44InForce = ⟨2009, 1, 23⟩ ∧ amend45InForce = ⟨2009, 2, 11⟩ := by decide

/-! ## Territorial application (Art. 12; Art. 1 of Regulation 1339/2001) -/

/-- Art. 12 and Art. 1 of Regulation 1339/2001: the provision giving effect to Arts. 1 to 11 in a
    Member State. -/
inductive Basis where
  /-- Art. 12: a Member State which has adopted the euro as its single currency. -/
  | art12
  /-- Art. 1 of Regulation 1339/2001: a Member State which has not adopted the euro. -/
  | reg1339
  deriving DecidableEq, Repr

/-- Art. 12: whether a Member State has adopted the euro on date `t`. A Member State is given by
    its entry in the Annex to Regulation 974/98 (`some k`), or `none` if it is not listed there. -/
def adoptedEuro (ms : Option Euro.Country) (t : Date) : Bool :=
  match ms with
  | some k => Euro.isEuroArea k t
  | none => false

/-- Art. 12 and Art. 1 of Regulation 1339/2001: the legal basis in a Member State on date `t`. -/
def basis (ms : Option Euro.Country) (t : Date) : Basis :=
  if adoptedEuro ms t then .art12 else .reg1339

/-- Art. 12 and Art. 1 of Regulation 1339/2001: Arts. 1 to 11 have effect in every Member State,
    on one basis or the other; Arts. 12 and 13 are the final provisions of 1338/2001 itself. -/
def articleHasEffect (art : Nat) : Bool := decide (1 ≤ art ∧ art ≤ 11)

/-- Art. 12: the basis is Art. 12 exactly when the Member State has adopted the euro. -/
theorem basis_art12_iff (ms : Option Euro.Country) (t : Date) :
    basis ms t = .art12 ↔ adoptedEuro ms t = true := by
  unfold basis; cases adoptedEuro ms t <;> simp

/-- Art. 12 with the Annex to Regulation 974/98: Bulgaria moved from Regulation 1339/2001 to
    Art. 12 on 1 January 2026. -/
theorem bulgaria_basis :
    basis (some .bulgaria) ⟨2025, 12, 31⟩ = .reg1339 ∧
    basis (some .bulgaria) ⟨2026, 1, 1⟩ = .art12 := by decide

/-! ## Art. 1(2): counterfeiting -/

/-- Art. 1(2): the conduct. `importing` and `exporting` avoid Lean keywords. -/
inductive Act where
  | making | altering | uttering | importing | exporting | transporting | receiving
  | obtaining | possessing
  deriving DecidableEq, Repr

/-- Art. 1(2): the object of the conduct. -/
inductive Obj where
  /-- Point (a): euro notes or coins being made or altered. -/
  | euroCash
  /-- Points (b), (c): counterfeit euro notes or coins (Art. 2(a)). -/
  | counterfeitCash
  /-- Point (d), first indent: instruments, articles, computer programs and other means
      peculiarly adapted for making or altering euro notes or coins. -/
  | adaptedMeans
  /-- Point (d), second indent: holograms or other protective components. -/
  | protectiveComponent
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): the four points (a) to (d). -/
inductive Point where
  | a | b | c | d
  deriving DecidableEq, Repr

/-- Art. 1(2): the point whose material description the conduct matches, if any. -/
def point : Act → Obj → Option Point
  | .making, .euroCash | .altering, .euroCash
  | .making, .counterfeitCash | .altering, .counterfeitCash => some .a
  | .uttering, .counterfeitCash => some .b
  | .importing, .counterfeitCash | .exporting, .counterfeitCash
  | .transporting, .counterfeitCash | .receiving, .counterfeitCash
  | .obtaining, .counterfeitCash => some .c
  | .making, .adaptedMeans | .receiving, .adaptedMeans | .obtaining, .adaptedMeans
  | .possessing, .adaptedMeans => some .d
  | .making, .protectiveComponent | .receiving, .protectiveComponent
  | .obtaining, .protectiveComponent | .possessing, .protectiveComponent => some .d
  | _, _ => none

/-- Art. 1(2): a conduct with its mental elements. -/
structure Conduct where
  act : Act
  object : Obj
  /-- Points (a), (b), (d): "fraudulent". -/
  fraudulent : Bool
  /-- Point (c): "with a view to uttering the same". -/
  withViewToUttering : Bool
  /-- Point (c): "with knowledge that they are counterfeit". -/
  knowsCounterfeit : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): the mental elements of each point. -/
def conditionMet : Point → Conduct → Bool
  | .c, c => c.withViewToUttering && c.knowsCounterfeit
  | _, c => c.fraudulent

/-- Art. 1(2): the conduct is counterfeiting within the meaning of the Regulation. -/
def isCounterfeiting (c : Conduct) : Bool :=
  match point c.act c.object with
  | some p => conditionMet p c
  | none => false

/-- Art. 1(2)(c): trafficking in counterfeits is counterfeiting exactly when both the intent to
    utter and the knowledge are present. -/
theorem pointC_iff (c : Conduct) (h : point c.act c.object = some .c) :
    isCounterfeiting c = true ↔ c.withViewToUttering = true ∧ c.knowsCounterfeit = true := by
  unfold isCounterfeiting; rw [h]; simp [conditionMet]

/-- Art. 1(2)(a), (b), (d): outside point (c), counterfeiting requires fraudulence. -/
theorem fraudulent_of_not_c (c : Conduct) (h : point c.act c.object ≠ some .c)
    (hc : isCounterfeiting c = true) : c.fraudulent = true := by
  unfold isCounterfeiting at hc
  cases hp : point c.act c.object with
  | none => rw [hp] at hc; exact absurd hc (by simp)
  | some p =>
    rw [hp] at hc
    cases p with
    | c => exact absurd hp h
    | a | b | d => exact hc

/-- Art. 1(2): mere possession of counterfeit notes or coins is not listed; possession counts
    only for the means and components of point (d). -/
theorem possession_of_counterfeits (c : Conduct) (ha : c.act = .possessing)
    (ho : c.object = .counterfeitCash) : isCounterfeiting c = false := by
  unfold isCounterfeiting; rw [ha, ho]; rfl

/-- Art. 1(2)(d): fraudulent possession of a hologram is counterfeiting (non-vacuity). -/
theorem hologram_possession :
    isCounterfeiting ⟨.possessing, .protectiveComponent, true, false, false⟩ = true := rfl

/-! ## Art. 2(a) and Art. 11: counterfeit and unauthorised notes -/

/-- Art. 2(a), Arts. 4 and 5: notes or coins. -/
inductive Medium where
  | note | coin
  deriving DecidableEq, Repr

/-- Art. 2(a) and Art. 11: an item found in circulation. -/
structure Item where
  medium : Medium
  /-- Art. 2(a): denominated in euro. -/
  euroDenominated : Bool
  /-- Art. 2(a): having the appearance of euro notes or coins. -/
  euroAppearance : Bool
  /-- Art. 2(a): fraudulently made or altered. -/
  fraudulentlyMadeOrAltered : Bool
  /-- Art. 11: produced with lawful facilities or equipment in violation of the rules on issue,
      or uttered in violation of the conditions of issue and without consent of the competent
      authorities. -/
  unauthorisedIssue : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a): counterfeit notes and coins. -/
def isCounterfeit (i : Item) : Bool :=
  (i.euroDenominated || i.euroAppearance) && i.fraudulentlyMadeOrAltered

/-- Art. 11: an unauthorised note: a note denominated in euro, not a counterfeit, issued without
    authority. Coins are not covered by Art. 11. -/
def isUnauthorisedNote (i : Item) : Bool :=
  i.medium == .note && i.euroDenominated && i.unauthorisedIssue && !isCounterfeit i

/-- Art. 11: the articles that apply, as far as possible, to unauthorised notes. -/
def art11Articles : List Nat := [3, 4, 7, 8, 9]

/-- Art. 11: Art. 5 (coins) and Art. 6 (duties of cash handlers) are not extended to unauthorised
    notes. -/
theorem art11_excludes_5_6 : 5 ∉ art11Articles ∧ 6 ∉ art11Articles := by decide

/-- Art. 11: a coin is never an unauthorised note. -/
theorem coin_not_unauthorised (i : Item) (h : i.medium = .coin) : isUnauthorisedNote i = false := by
  simp [isUnauthorisedNote, h]

/-- Art. 2(a) and Art. 11: the two categories are exclusive. -/
theorem unauthorised_not_counterfeit (i : Item) (h : isUnauthorisedNote i = true) :
    isCounterfeit i = false := by
  unfold isUnauthorisedNote at h
  cases hc : isCounterfeit i <;> simp_all

/-! ## Art. 2(b) and Art. 10: competent national authorities -/

/-- Art. 2(b): the four tasks of competent national authorities. -/
inductive Task where
  | identification | noteData | coinData | centralOfficeData
  deriving DecidableEq, Repr

/-- Art. 2(b): bodies named "in particular". -/
inductive Body where
  | nationalCentralBank | nationalMint | nationalCentralOffice | otherEmpoweredBody
  deriving DecidableEq, Repr

/-- Art. 2(b): the bodies named for each task (illustrative list; none for identification). -/
def namedBodies : Task → List Body
  | .identification => []
  | .noteData => [.nationalCentralBank, .otherEmpoweredBody]
  | .coinData => [.nationalMint, .nationalCentralBank, .otherEmpoweredBody]
  | .centralOfficeData => [.nationalCentralOffice]

/-- Art. 2(b): national mints are named only for coin data. -/
theorem mint_only_coins (t : Task) (h : Body.nationalMint ∈ namedBodies t) : t = .coinData := by
  cases t <;> simp_all [namedBodies]

/-- Arts. 3 to 10: the actors. -/
inductive Actor where
  | competentAuthority | nac | cnac | ecb | etsc | commission | europol
  | nationalCentralOffice | europolNationalUnit
  deriving DecidableEq, Repr

/-- Art. 10(1): the lists of competent national authorities go to the ECB and the Commission;
    Art. 10(2): they are published in the Official Journal. -/
def listRecipients : List Actor := [.ecb, .commission]

/-! ## Art. 3: technical and statistical data -/

/-- Art. 3(1), (2): where a counterfeit was discovered. -/
inductive Origin where
  | memberState | nonMemberCountry
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): who gathers the data. -/
def gatherer : Origin → Actor
  | .memberState => .competentAuthority
  | .nonMemberCountry => .ecb

/-- Art. 3(1), (2): the ECB stores every datum, whatever its origin. -/
def storer (_ : Origin) : Actor := .ecb

/-- Arts. 3(3), 5(2) and 5(4): bodies that may ask for access to data held by the ECB. -/
inductive Accessor where
  | competentAuthority | commission | europol | etsc | cnac
  deriving DecidableEq, Repr

/-- Art. 3(3): full access for competent national authorities; the Commission within its areas
    of responsibility; Europol under its agreement with the ECB. Art. 5(4): the ETSC, for coin
    data; Art. 5(2): the CNAC receives the ECB coin data. -/
def hasAccess (a : Accessor) (m : Medium) (withinCommissionAreas europolAgreement : Bool) : Bool :=
  match a with
  | .competentAuthority => true
  | .commission => withinCommissionAreas
  | .europol => europolAgreement
  | .etsc | .cnac => m == .coin

/-- Art. 3(3): without an agreement with the ECB, Europol has no access. -/
theorem europol_needs_agreement (m : Medium) (w : Bool) :
    hasAccess .europol m w false = false := rfl

/-- Arts. 3(3) and 5(4): the ETSC has no access to note data. -/
theorem etsc_no_note_data (w e : Bool) : hasAccess .etsc .note w e = false := rfl

/-! ## Arts. 4 and 5: the analysis centres -/

/-- Art. 4(1) and Art. 5(1): National Analysis Centre (notes) and Coin National Analysis
    Centre. -/
inductive Centre where
  | nac | cnac
  deriving DecidableEq, Repr

/-- Arts. 4(1), 5(1): the centre for each medium. -/
def centreFor : Medium → Centre
  | .note => .nac
  | .coin => .cnac

/-- Art. 4(1): the NAC is designated or established in agreement with the ECB; Art. 5(1) sets
    no such condition for the CNAC. -/
def needsEcbAgreement : Centre → Bool
  | .nac => true
  | .cnac => false

/-- Art. 4(2), 5(2): where new types of suspected counterfeit go; Art. 4(4), 5(4): who analyses
    and classifies them. -/
def analyst : Medium → Actor
  | .note => .ecb
  | .coin => .etsc

/-- Arts. 4(2), 5(2): the centre sends every new type of suspected counterfeit meeting the
    criteria adopted by the ECB (notes) or the ETSC (coins). -/
def mustForward (newType meetsCriteria : Bool) : Bool := newType && meetsCriteria

/-- Arts. 4(4), 5(4): recipients of the final results of the analysis. For notes: the
    competent national authorities, the Commission (within its areas) and Europol (from the
    ECB). For coins: the competent national authorities, the ECB (within its areas) and Europol
    (from the ECB). -/
def resultRecipients : Medium → List Actor
  | .note => [.competentAuthority, .commission, .europol]
  | .coin => [.competentAuthority, .ecb, .europol]

/-- Arts. 4(4), 5(4): who forwards results to Europol, under the agreement of Art. 3(3). -/
def europolRelay (_ : Medium) : Actor := .ecb

/-- Arts. 4(4), 5(4): results always reach the competent national authorities and Europol. -/
theorem results_reach_authorities_and_europol (m : Medium) :
    Actor.competentAuthority ∈ resultRecipients m ∧ Actor.europol ∈ resultRecipients m := by
  cases m <;> decide

/-- Art. 5(4): the coin results are not sent to the Commission under the Regulation. -/
theorem coin_results_not_commission : Actor.commission ∉ resultRecipients .coin := by decide

/-- Arts. 4(2), (3) and 5(2), (3): what the competent national authorities owe the centre. -/
inductive SampleDuty where
  /-- Provide the examples requested without delay. -/
  | provideWithoutDelay
  /-- Evidence in criminal proceedings: may send part of a batch. -/
  | mayTransmitPartOfBatch
  /-- No request and no evidence issue. -/
  | noDuty
  deriving DecidableEq, Repr

/-- Arts. 4(2), (3) and 5(2), (3): the sample duty. -/
def sampleDuty (requested neededAsEvidence : Bool) : SampleDuty :=
  if neededAsEvidence then .mayTransmitPartOfBatch
  else if requested then .provideWithoutDelay else .noDuty

/-- Arts. 4(3), 5(3): the evidence rule prevails over the duty to provide samples. -/
theorem evidence_prevails (r : Bool) : sampleDuty r true = .mayTransmitPartOfBatch := rfl

/-- Arts. 4(2), 5(2): a transport of counterfeits. -/
structure Transport where
  /-- Sent by a competent national authority or a Union institution or body. -/
  fromAuthorised : Bool
  /-- Received by a competent national authority or a Union institution or body. -/
  toAuthorised : Bool
  /-- Accompanied at all times by transport orders of those authorities. -/
  ordersAtAllTimes : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2), 5(2): the transport is permitted. -/
def transportPermitted (t : Transport) : Bool :=
  t.fromAuthorised && t.toAuthorised && t.ordersAtAllTimes

/-! ## Art. 6: cash handlers -/

/-- Art. 6(1), first subparagraph: the institutions and economic agents. -/
inductive Handler where
  | creditInstitution
  /-- Within the limits of their payment activity. -/
  | paymentServiceProvider
  | bureauDeChange
  | fundsTransporter
  /-- Traders, casinos and other agents distributing notes via ATMs on a secondary basis, within
      those secondary activities. -/
  | secondaryAtmOperator
  /-- Any other institution engaged in the processing and distribution to the public. -/
  | otherCashProcessor
  /-- Not engaged in the processing and distribution of cash to the public. -/
  | outsider
  deriving DecidableEq, Repr

/-- Art. 6(1), first subparagraph: the handler is bound for this medium. `withinLimit` is the
    payment activity (payment service providers) or the secondary ATM activity (traders,
    casinos). -/
def covered (h : Handler) (withinLimit : Bool) (m : Medium) : Bool :=
  match h with
  | .paymentServiceProvider => withinLimit
  | .secondaryAtmOperator => withinLimit && m == .note
  | .outsider => false
  | _ => true

/-- Art. 6(1): euro cash received by the handler. -/
structure Receipt where
  medium : Medium
  /-- First subparagraph: the handler intends to put it back into circulation. -/
  intendsRecirculation : Bool
  /-- Third subparagraph: the handler knows or has sufficient reason to believe it is
      counterfeit. -/
  suspected : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1), first subparagraph: the duty to check authenticity and detect counterfeits. -/
def mustCheck (h : Handler) (l : Bool) (r : Receipt) : Bool :=
  covered h l r.medium && r.intendsRecirculation

/-- Art. 6(1), third subparagraph: the duty to withdraw from circulation and to hand over
    immediately to the competent national authorities. -/
def mustWithdraw (h : Handler) (l : Bool) (r : Receipt) : Bool :=
  covered h l r.medium && r.suspected

/-- Art. 6(1): the handler may put the cash back into circulation. -/
def mayRecirculate (h : Handler) (l : Bool) (r : Receipt) (checked : Bool) : Bool :=
  !mustWithdraw h l r && (!mustCheck h l r || checked)

/-- Art. 6(1), third subparagraph: the withdrawal duty does not depend on the intention to
    recirculate. -/
theorem withdraw_indep_intent (h : Handler) (l : Bool) (r : Receipt) (b : Bool) :
    mustWithdraw h l { r with intendsRecirculation := b } = mustWithdraw h l r := rfl

/-- Art. 6(1): counterexample: a bank keeping suspected cash it does not intend to recirculate
    owes no check but must still withdraw and hand it over. -/
theorem withdraw_without_check :
    mustCheck .creditInstitution true ⟨.note, false, true⟩ = false ∧
    mustWithdraw .creditInstitution true ⟨.note, false, true⟩ = true := by decide

/-- Art. 6(1): a covered handler never recirculates suspected cash. -/
theorem no_recirculation_of_suspected (h : Handler) (l : Bool) (r : Receipt) (c : Bool)
    (hc : covered h l r.medium = true) (hs : r.suspected = true) :
    mayRecirculate h l r c = false := by
  simp [mayRecirculate, mustWithdraw, hc, hs]

/-- Art. 6(1): a covered handler recirculates only checked cash. -/
theorem recirculate_needs_check (h : Handler) (l : Bool) (r : Receipt)
    (hc : covered h l r.medium = true) (hi : r.intendsRecirculation = true) :
    mayRecirculate h l r false = false := by
  simp [mayRecirculate, mustCheck, hc, hi]

/-- Art. 6(1): payment service providers outside their payment activity, and anyone outside
    the list, owe nothing under Art. 6. -/
theorem outside_scope (r : Receipt) :
    mustCheck .paymentServiceProvider false r = false ∧ mustWithdraw .outsider true r = false := by
  constructor <;> rfl

/-- Art. 6(1): a casino's ATM activity covers notes, not coins (Assumption). -/
theorem atm_operator_notes_only : covered .secondaryAtmOperator true .coin = false := rfl

/-- Art. 6(1), second subparagraph, and Art. 6(1a): the means used for the authenticity check. -/
structure CheckMethod where
  /-- Second subparagraph: the procedures defined by the ECB (notes). -/
  followsEcbProcedures : Bool
  /-- Art. 6(1a), first indent: trained personnel. -/
  trainedPersonnel : Bool
  /-- Art. 6(1a), second indent: a machine on the ECB list (notes). -/
  machineOnEcbList : Bool
  /-- Art. 6(1a), second indent: a machine on the Commission list (coins). -/
  machineOnCommissionList : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1), second subparagraph, and Art. 6(1a): the check method complies. In euro area
    Member States, notes follow the ECB procedures and the Regulation fixes no method for coins;
    elsewhere, trained personnel or a listed machine (Assumptions). -/
def methodCompliant (euro : Bool) (m : Medium) (c : CheckMethod) : Bool :=
  if euro then m == .coin || c.followsEcbProcedures
  else c.trainedPersonnel || (m == .note && c.machineOnEcbList)
    || (m == .coin && c.machineOnCommissionList)

/-- Art. 6(1a) with Art. 12 and Regulation 1339/2001: the method in a given Member State on
    date `t`. -/
def methodCompliantIn (ms : Option Euro.Country) (t : Date) (m : Medium) (c : CheckMethod) :
    Bool :=
  methodCompliant (adoptedEuro ms t) m c

/-- Art. 6(1a): the derogation reaches the Member States without the euro from the entry into
    force of Regulation 45/2009 (Assumption). -/
def derogationApplies (ms : Option Euro.Country) (t : Date) : Bool :=
  !adoptedEuro ms t && decide (amend45InForce ≤ t)

/-- Art. 6(1a): a note machine on the ECB list does not validate a coin check. -/
theorem ecb_list_not_for_coins (c : CheckMethod) (ht : c.trainedPersonnel = false)
    (hm : c.machineOnCommissionList = false) : methodCompliant false .coin c = false := by
  simp [methodCompliant, ht, hm]

/-- Art. 6(1a): trained personnel suffice for every medium outside the euro area. -/
theorem trained_personnel_suffice (m : Medium) (c : CheckMethod) (h : c.trainedPersonnel = true) :
    methodCompliant false m c = true := by
  simp [methodCompliant, h]

/-- Art. 6(2): a handler fails its Art. 6(1) obligations. -/
def breach (h : Handler) (l : Bool) (r : Receipt)
    (checked withdrawn handedOverImmediately : Bool) : Bool :=
  (mustCheck h l r && !checked) || (mustWithdraw h l r && !(withdrawn && handedOverImmediately))

/-- Art. 6(2): national sanctions, as findings. -/
structure Sanctions where
  effective : Bool
  proportionate : Bool
  deterrent : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the sanctions are effective, proportionate and deterrent. -/
def sanctionsAdequate (s : Sanctions) : Bool := s.effective && s.proportionate && s.deterrent

/-- Art. 6(2): a handler outside the scope of Art. 6(1) is never in breach. -/
theorem no_breach_outside (r : Receipt) (a b c : Bool) :
    breach .outsider true r a b c = false := by
  simp [breach, mustCheck, mustWithdraw, covered]

/-- Art. 6(2): late hand-over of suspected cash is a breach, even after withdrawal. -/
theorem late_handover_breach :
    breach .fundsTransporter true ⟨.coin, true, true⟩ true true false = true := by decide

/-- Art. 6(3): deadline for the national provisions applying Art. 6(1), first subparagraph. -/
def implementationDeadline : Date := ⟨2011, 12, 31⟩

/-- Art. 6(3): the national provisions were adopted in time. -/
def implementedInTime (adopted : Date) : Bool := decide (adopted ≤ implementationDeadline)

/-- Art. 6(3): the Member States inform the Commission and the ECB forthwith. -/
def art6_3Recipients : List Actor := [.commission, .ecb]

/-- Art. 6(3) and Art. 2 of Regulation 44/2009: the deadline falls after the amendment took
    effect. -/
theorem deadline_after_amendment : amend44InForce < implementationDeadline := by decide

/-! ## C-772/21: fitness checking under Decision ECB/2010/14 -/

/-- C-772/21, operative part, point 1, second paragraph: the tolerance level, in basis points. -/
def fitnessTolerance : Nat := 500

/-- C-772/21, point 1, second paragraph: after an inspection by the national central bank of a
    euro area Member State showing that the handler's machines fail to detect unfit notes below
    the 5 % tolerance level, the handler must remedy. `undetectedBp` is the share of unfit notes
    not detected (Assumption: 5 % exactly is a failure). -/
def mustRemedy (euroNcbInspection : Bool) (undetectedBp : Nat) : Bool :=
  euroNcbInspection && decide (fitnessTolerance ≤ undetectedBp)

/-- C-772/21, point 1, first paragraph, and point 2: a national rule requiring cash handlers to
    comply with the ECB minimum standards for automated fitness checking is precluded, since
    those standards do not apply to cash handlers. -/
def nationalRulePrecluded (requiresEcbMinimumStandards : Bool) : Bool :=
  requiresEcbMinimumStandards

/-- C-772/21, point 1: the duty to remedy grows with the failure rate. -/
theorem mustRemedy_mono (e : Bool) {a b : Nat} (h : a ≤ b) (ha : mustRemedy e a = true) :
    mustRemedy e b = true := by
  unfold mustRemedy at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨ha.1, Nat.le_trans ha.2 h⟩

/-- C-772/21, point 1: no duty to remedy without an inspection finding. -/
theorem no_remedy_without_inspection (n : Nat) : mustRemedy false n = false := rfl

/-! ## Arts. 7 to 9: cooperation -/

/-- Art. 7(2): the three areas of cooperation. -/
inductive CooperationArea where
  | informationExchange | strategicAnalysis | mutualAssistance
  deriving DecidableEq, Repr

/-- Art. 7(2): the areas, all mandatory. -/
def cooperationAreas : List CooperationArea :=
  [.informationExchange, .strategicAnalysis, .mutualAssistance]

/-- Art. 7(3): the participants in the early warning system; the Commission where necessary. -/
def earlyWarningParticipant (a : Actor) (commissionNeeded : Bool) : Bool :=
  match a with
  | .nationalCentralOffice | .ecb => true
  | .commission => commissionNeeded
  | _ => false

/-- Art. 7(3): the system is set up "without prejudice to the role of Europol", which is not a
    participant. -/
theorem europol_not_early_warning (b : Bool) : earlyWarningParticipant .europol b = false := rfl

/-- Art. 8(1): the route of information on every case of counterfeiting detected. -/
def infoRoute : List Actor := [.nationalCentralOffice, .europolNationalUnit, .europol]

/-- Art. 8(1): the information reaches Europol only through the Europol national unit, after the
    national central office. -/
theorem infoRoute_order :
    infoRoute.head? = some .nationalCentralOffice ∧ infoRoute.getLast? = some .europol ∧
    Actor.europolNationalUnit ∈ infoRoute := by decide

/-- Art. 9(1): cooperation with non-member countries and international organisations is
    conducted by the Commission and the Member States in close association with the ECB. -/
def externalCooperationOk (closeAssociationWithEcb : Bool) : Bool := closeAssociationWithEcb

/-- Art. 9(2): an agreement with a non-member country must include provisions enabling Art. 3(2)
    (ECB gathering of data on counterfeits found there). -/
def agreementCompliant (enablesArt3_2 : Bool) : Bool := enablesArt3_2

/-- Arts. 3(2) and 9(2): data found in a non-member country are gathered by the ECB. -/
theorem nonMember_data_ecb : gatherer .nonMemberCountry = .ecb ∧ storer .nonMemberCountry = .ecb :=
  ⟨rfl, rfl⟩

/-! ## Wave completion: Arts. 2, 4, 5, 7 to 10 -/

/-- Art. 2(a): a counterfeit is a euro note or coin, or one with the appearance of one,
    fraudulently made or altered. -/
def art2Counterfeit (denominatedInEuro euroAppearance fraudulentlyMadeOrAltered : Bool) : Bool :=
  (denominatedInEuro || euroAppearance) && fraudulentlyMadeOrAltered

theorem lookalike_counterfeit : art2Counterfeit false true true = true := rfl

/-- Art. 2: the instruments the definitions refer to. -/
def art2References : List (String × String) :=
  [("credit institutions", "Directive 2006/48/EC, Art. 4(1)(a)"),
   ("Geneva Convention", "International Convention for the Suppression of Counterfeiting Currency, Geneva, 20 April 1929"),
   ("Europol Convention", "Convention of 26 July 1995"),
   ("payment service providers", "Directive 2007/64/EC, Art. 1(1)")]

/-- Art. 2(d): technical and statistical data, by kind. -/
inductive DataKind where
  | technicalDescription | countByOrigin
  deriving DecidableEq, Repr

/-- Art. 4(1) and 5(1): the NAC is designated in agreement with the ECB, the CNAC is not. -/
def designationNeedsEcb : Bool → Bool
  | true => true   -- notes (NAC)
  | false => false -- coins (CNAC)

/-- Arts. 4(3) and 5(3): when counterfeits are retained as evidence, a part of the batch may
    still be sent for examination. -/
def partOfBatchMaySend (_retainedAsEvidence : Bool) : Bool := true

/-- Arts. 4(2) and 5(2): counterfeits in transport are always accompanied by a transport order. -/
def transportLawful (permittedRoute accompaniedByOrder : Bool) : Bool :=
  permittedRoute && accompaniedByOrder

theorem transport_needs_order : transportLawful true false = false := rfl

/-- Art. 5(4): the ETSC has access to the coin data stored at the ECB. -/
def etscAccessToEcbCoinData : Bool := true

/-- Art. 7(1): the Commission and the ECB negotiate an agreement with Europol. -/
def europolAgreementNegotiators : List String := ["Commission", "European Central Bank"]

/-- Art. 8(1): the route of national information: national central office, Europol national
    unit, Europol. -/
def art8Route : List String := ["national central office", "Europol national unit", "Europol"]

/-- Art. 8(1): communication starts as soon as a case is detected. -/
def art8MustCommunicate (caseDetected : Bool) : Bool := caseDetected

/-- Art. 9(2): agreements with non-member countries include provisions applying Art. 3(2). -/
def art9AgreementOk (includesArt3_2 : Bool) : Bool := includesArt3_2

/-- Art. 10: the list of competent authorities is sent to the ECB and the Commission and
    published in the Official Journal. -/
structure AuthorityList where
  sentToEcb : Bool
  sentToCommission : Bool
  publishedInOJ : Bool

def AuthorityList.art10Ok (l : AuthorityList) : Bool :=
  l.sentToEcb && l.sentToCommission && l.publishedInOJ

theorem unpublished_list_fails : (AuthorityList.mk true true false).art10Ok = false := rfl

end EuLaw.Economy.EuroCounterfeiting
