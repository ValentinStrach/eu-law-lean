import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2003/8/EC (legal aid in cross-border disputes)

Council Directive 2003/8/EC of 27 January 2003 to improve access to justice in cross-border
disputes by establishing minimum common rules relating to legal aid for such disputes
(OJ L 26, 31.1.2003, p. 41; corrigendum OJ L 32, 2003, p. 15, as cited in C-279/09).

ELI: <http://data.europa.eu/eli/dir/2003/8/oj>. Version used: 02003L0008-20030131 (CELEX
32003L0008), retrieved from CELLAR on 11 December 2026. CELLAR records no amending act, so the
original text is the text in force. Recitals 33 and 34 were read: Ireland and the United
Kingdom took part; Denmark is not bound. For applications involving the United Kingdom,
Art. 69(1)(a) of the [Withdrawal Agreement, consolidated 3 February 2026](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02020W%2FTXT-20260203)
preserves applications received by the receiving authority before the end of the transition.
For historical applications Art. 2(3) uses membership at submission, including the
[2004, 2007 and 2013 accessions](https://european-union.europa.eu/principles-countries-history/eu-enlargement_en).
Dates used for that cutoff are Brussels dates (31 December 2020 ends at 23:00 UK time).
A request for an acknowledgement within seven days under Art. 69(1)(a) can establish timely
receipt; it does not extend the receipt deadline. Domestic assistance may go further (Art. 19),
including under [SI 2019/505, regs. 8 and 9](https://www.legislation.gov.uk/uksi/2019/505/regulation/8)
and [SSI 2020/441, reg. 13](https://www.legislation.gov.uk/ssi/2020/441/regulation/13/made).

## Checked figures and rules

* Art. 1: civil and commercial matters whatever the nature of the court; not revenue, customs
  or administrative matters; "Member State" excludes Denmark (Art. 1(3)).
* Art. 2: a dispute is cross-border when the applicant is domiciled or habitually resident in a
  Member State other than the Member State where the court sits or where the decision is to be
  enforced; domicile under Art. 59 of Regulation 44/2001 (now Art. 62 of Regulation 1215/2012,
  reused from `BrusselsIa`); the relevant moment is the submission of the application.
* Art. 3: natural persons; appropriate aid covers pre-litigation advice (Art. 3(2)(a)) and
  assistance, representation and costs (Art. 3(2)(b)), with the opposing party's costs in a
  loser-pays State; Art. 3(3) litigant-in-person procedures; Art. 3(4) contributions; Art. 3(5)
  refund.
* Art. 4: Union citizens and third-country nationals residing lawfully in a Member State.
* Art. 5: inability to meet the costs; thresholds (Art. 5(3)) cannot block an applicant who
  proves inability because of differences in the cost of living (Art. 5(4)); other mechanisms
  (Art. 5(5)).
* Art. 6: manifestly unfounded actions (Art. 6(1)); refusal after pre-litigation advice
  (Art. 6(2)); importance and nature of the case (Art. 6(3)).
* Art. 7: interpretation, translation and travel costs covered by the forum State.
* Art. 8: local lawyer until receipt in the forum State, and translation of the application,
  covered by the State of domicile or habitual residence.
* Art. 9: continuity for enforcement, recognition elsewhere, appeal; re-examination option.
* Arts. 10 and 11: extrajudicial procedures; authentic instruments.
* Art. 12: the forum State grants or refuses aid.
* Art. 13: submission to the transmitting or receiving authority, languages, refusal to
  transmit, transmission within 15 days (Reg 1182/71), no legalisation, no charge.
* Art. 14: designation of authorities, information before 30 November 2004, modifications at
  least two months ahead.
* Art. 15: information, reasons, review, judicial review of administrative appeals.
* Art. 16: standard forms by 30 May 2003 (transmission) and 30 November 2004 (application).
* Art. 17: committee, Arts. 3 and 7 of Decision 1999/468/EC (Art. 3: advisory procedure).
* Arts. 18 to 23: information, more favourable provisions, precedence over the 1977 Strasbourg
  Agreement and the 1980 Hague Convention, transposition by 30 November 2004 (Art. 3(2)(a) by
  30 May 2006), entry into force on publication (31 January 2003), addressees.

## Case law (operative parts read on CELLAR)

* C-670/15 Šalplachta (26 July 2017): Arts. 3, 8 and 12 read together: legal aid granted by the
  forum State, where a person domiciled or resident in another Member State applied in that
  forum State, also covers the costs of translating the supporting documents needed to process
  the application. Art. 8(b) is therefore an exception for applications submitted through the
  transmitting authority (`payer`).
* C-279/09 DEB (22 December 2010): Art. 47 of the Charter may be relied on by legal persons and
  may cover dispensation from advance payment of costs and a lawyer's assistance. The Directive
  itself covers natural persons only (Art. 3(1)); aid to legal persons stays national law
  (Art. 19).

Pending proposals were not checked against their text; none is modelled.

## Assumptions

* Domiciles and habitual residence are findings of fact (Art. 62 Brussels Ia leaves domicile to
  national law). A dispute is cross-border if any one of the applicant's domiciles or habitual
  residence is a bound Member State other than the forum or enforcement State; an applicant
  domiciled in the forum State but habitually resident elsewhere qualifies.
* Denmark is a third State for this Directive although it applies Brussels Ia by agreement.
* Art. 1(2): civil matters include family, succession and employment matters; "in particular"
  is read as excluding all public-law matters.
* Art. 4 is read as the personal scope: third-country nationals not lawfully resident are not
  covered by the Directive (national law may cover them, Art. 19).
* Art. 5: resources and costs are amounts in cents assessed by the forum authority (Art. 5(2));
  "unable" means disposable resources below the costs; "totally unable" means no disposable
  resources. A proof under Art. 5(4) is a finding of inability and suffices with or without a
  threshold.
* Arts. 3(3), 3(5), 6, 9(4), 13(3), 13(6) are options or permissions: the model computes what
  the Directive requires when a Member State uses every option it has taken (`NationalOptions`).
* Art. 8(a): costs incurred on the day of receipt in the forum State are covered.
* Art. 13(4): the 15 days run from the latest of the receipt of the completed application and of
  the translated supporting documents.
* Art. 14(4): "no later than two months before" is checked as notification plus two calendar
  months on or before the date the modification enters into force.
-/

namespace EuLaw.CivilJustice.LegalAid

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.Institutions.OfficialJournal (Language)

/-! ## Dates (Arts. 14, 16, 21 and 22) -/

/-- Art. 22: entry into force on the date of publication (OJ L 26, 31.1.2003). -/
def entryIntoForce : Date := ⟨2003, 1, 31⟩

/-- Art. 21(1): general transposition deadline. -/
def transposition : Date := ⟨2004, 11, 30⟩

/-- Art. 21(1): transposition deadline for pre-litigation advice, Art. 3(2)(a). -/
def transpositionPreLitigation : Date := ⟨2006, 5, 30⟩

/-- Art. 16(2): the standard form for transmission is established by 30 May 2003. -/
def transmissionFormBy : Date := ⟨2003, 5, 30⟩

/-- Art. 16(2): the standard form for applications is established by 30 November 2004. -/
def applicationFormBy : Date := ⟨2004, 11, 30⟩

/-- Art. 14(4): the information of Art. 14(2) and (3) is communicated before this date. -/
def informationBefore : Date := ⟨2004, 11, 30⟩

/-- Art. 14(4): first communication in time (strictly before 30 November 2004). -/
def informationInTime (d : Date) : Bool := decide (d < informationBefore)

/-- Art. 14(4): a modification is notified no later than two months before it enters into force. -/
def modificationInTime (notified effective : Date) : Bool :=
  decide (notified.addMonths 2 ≤ effective)

/-- Art. 21(1): the dates follow each other: entry into force, transmission form, general
    transposition, pre-litigation advice. -/
theorem dates_ordered :
    entryIntoForce < transmissionFormBy ∧ transmissionFormBy < transposition ∧
    transposition < transpositionPreLitigation ∧ applicationFormBy = transposition := by
  decide

/-! ## Scope (Arts. 1, 2, 4 and 23) -/

/-- Art. 1(3) and Art. 23: the Member States bound by the Directive: the Member States of
    `BrusselsIa.Country` except Denmark (recital 34). Ireland takes part (recital 33). -/
def bound (c : Country) : Bool := c.isMS && c != .DK

/-- Art. 1(3): Denmark is not a Member State for this Directive. -/
theorem bound_DK : bound .DK = false := by decide

/-- Art. 1(2): the matter of the dispute. -/
inductive Matter where
  /-- Art. 1(2): civil matters, whatever the court (family and succession included). -/
  | civil
  /-- Art. 1(2): commercial matters. -/
  | commercial
  /-- Art. 1(2): employment disputes, a civil matter (the case in C-670/15 was before a labour
      court). -/
  | employment
  /-- Art. 1(2): revenue matters. -/
  | revenue
  /-- Art. 1(2): customs matters. -/
  | customs
  /-- Art. 1(2): administrative matters. -/
  | administrative
  deriving DecidableEq, Repr

/-- Art. 1(2): matters within the scope. -/
def Matter.inScope : Matter → Bool
  | .civil | .commercial | .employment => true
  | _ => false

/-- Art. 2(1) and (2): where the applicant is domiciled (Art. 59 of Regulation 44/2001, now
    Art. 62 of Regulation 1215/2012) or habitually resident. -/
structure Connections where
  /-- Art. 2(2): the States of domicile. -/
  domiciles : List Country
  /-- Art. 2(1): the State of habitual residence. -/
  habitualResidence : Option Country
  deriving DecidableEq, Repr

/-- Art. 2(1): all connecting States of the applicant. -/
def Connections.states (k : Connections) : List Country :=
  k.domiciles ++ k.habitualResidence.toList

/-- Art. 2(1): the State whose court or enforcement the application concerns. -/
inductive Venue where
  /-- Art. 2(1): the Member State where the court is sitting. -/
  | court (state : Country)
  /-- Art. 2(1): the Member State where the decision is to be enforced. -/
  | enforcement (state : Country)
  deriving DecidableEq, Repr

/-- Art. 2(1): the State of the venue. -/
def Venue.state : Venue → Country
  | .court s => s
  | .enforcement s => s

/-- Arts. 2 and 13(1) and Withdrawal Agreement Arts. 69(1)(a) and 126: UK participation uses the Brussels date
    the competent receiving authority received the legal aid application. A receipt by the
    transmitting authority is insufficient. None means receipt has not been established. -/
def boundForReceipt (receipt : Option Date) (s : Country) : Bool :=
  if s == .UK then receipt.any (fun d => decide (entryIntoForce ≤ d ∧ d < ⟨2021, 1, 1⟩))
  else bound s

/-- Art. 2(1), (3): the earliest date the State can participate while the Directive is in
    force. For States joining after publication, this is their accession date. Denmark and
    third States remain excluded separately by `boundForReceipt`. -/
private def earliestParticipation : Country → Date
  | .CY | .CZ | .EE | .HU | .LV | .LT | .MT | .PL | .SK | .SI => ⟨2004, 5, 1⟩
  | .BG | .RO => ⟨2007, 1, 1⟩
  | .HR => ⟨2013, 7, 1⟩
  | _ => entryIntoForce

/-- Art. 2(1): domicile or habitual residence in a participating State other than the venue. -/
private def crossBorderAmong (participates : Country → Bool) (k : Connections) (s : Country) : Bool :=
  participates s && k.states.any (fun c => participates c && c != s)

/-- Art. 2(1): the ordinary cross-border test for the venue State `s` under current membership. -/
def crossBorder (k : Connections) (s : Country) : Bool := crossBorderAmong bound k s

/-- Art. 2(1): characterisation of a cross-border dispute. -/
theorem crossBorder_iff (k : Connections) (s : Country) :
    crossBorder k s = true ↔ bound s = true ∧ ∃ c ∈ k.states, bound c = true ∧ c ≠ s := by
  simp [crossBorder, crossBorderAmong, List.any_eq_true]

/-- Art. 2(1): an applicant whose only connections are with the venue State is not in a
    cross-border dispute. -/
theorem crossBorder_local (k : Connections) (s : Country) (h : ∀ c ∈ k.states, c = s) :
    crossBorder k s = false := by
  unfold crossBorder crossBorderAmong
  have : k.states.any (fun c => bound c && c != s) = false := by
    rw [List.any_eq_false]
    intro c hc
    simp [h c hc]
  simp [this]

/-- Art. 1(3) and Art. 2(1): no dispute before Danish courts is covered. -/
theorem crossBorder_DK (k : Connections) : crossBorder k .DK = false := by
  simp [crossBorder, crossBorderAmong, bound_DK]

/-- Art. 2(1): connections with third States or Denmark alone never make a dispute cross-border. -/
theorem crossBorder_needs_bound (k : Connections) (s : Country)
    (h : ∀ c ∈ k.states, bound c = false) : crossBorder k s = false := by
  unfold crossBorder crossBorderAmong
  have : k.states.any (fun c => bound c && c != s) = false := by
    rw [List.any_eq_false]
    intro c hc
    simp [h c hc]
  simp [this]

/-- Art. 2(3): the applicant's connections over time; each entry gives the connections from its
    date on, in chronological order. -/
abbrev History := List (Date × Connections)

/-- Art. 2(3): the connections in force on a date. -/
def History.asOf (h : History) (d : Date) : Option Connections :=
  ((h.filter (fun e => decide (e.1 ≤ d))).getLast?).map (·.2)

/-- Art. 2(3) fixes the applicant's connections at submission. For a UK connection,
    Withdrawal Agreement Art. 69(1)(a) separately requires receipt by the receiving
    authority before the cutoff. A receipt cannot precede submission. -/
def crossBorderAt (h : History) (submitted : Date) (v : Venue)
    (received : Option Date := none) : Bool :=
  let receipt := received.filter (fun d => decide (submitted ≤ d))
  let participates := fun s => boundForReceipt receipt s && decide (earliestParticipation s ≤ submitted)
  (h.asOf submitted).any (fun k => crossBorderAmong participates k v.state)

/-- Helper for Art. 2(3): a later entry does not change the connections at an earlier date. -/
theorem asOf_append_later (h : History) {d d' : Date} (k : Connections) (hlt : d < d') :
    History.asOf (h ++ [(d', k)]) d = h.asOf d := by
  have hn : ¬ (d' ≤ d) := by
    intro hle
    have h1 : d.toDays < d'.toDays := hlt
    have h2 : d'.toDays ≤ d.toDays := hle
    omega
  simp [History.asOf, List.filter_append, hn]

/-- Art. 2(3): a move after the submission of the application does not change whether the
    dispute is cross-border. -/
theorem crossBorderAt_move_after (h : History) {submitted moved : Date} (k : Connections)
    (v : Venue) (hlt : submitted < moved) (received : Option Date := none) :
    crossBorderAt (h ++ [(moved, k)]) submitted v received = crossBorderAt h submitted v received := by
  simp only [crossBorderAt, asOf_append_later h k hlt]

/-- Arts. 3(1) and 4: the applicant's status. -/
inductive Status where
  /-- Art. 4: a Union citizen. -/
  | unionCitizen
  /-- Art. 4: a third-country national residing lawfully in a Member State. -/
  | lawfulResidentTCN
  /-- Art. 4: any other third-country national (outside the Directive). -/
  | otherTCN
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4: the applicant. -/
structure Applicant where
  /-- Art. 3(1): only natural persons are entitled. -/
  natural : Bool
  /-- Art. 4. -/
  status : Status
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4: personal scope. -/
def Applicant.entitled (a : Applicant) : Bool := a.natural && a.status != .otherTCN

/-- Art. 3(1): a legal person is never entitled under the Directive (see C-279/09 for Art. 47 of
    the Charter). -/
theorem legal_person_not_entitled (s : Status) : Applicant.entitled ⟨false, s⟩ = false := rfl

/-! ## Extent of legal aid (Arts. 3, 7 and 8) -/

/-- Art. 3(2): the elements of appropriate legal aid. -/
inductive Item where
  /-- Art. 3(2)(a): pre-litigation advice with a view to a settlement. -/
  | preLitigationAdvice
  /-- Art. 3(2)(b): legal assistance and representation in court. -/
  | representation
  /-- Art. 3(2)(b): exemption from, or assistance with, the cost of proceedings. -/
  | proceedingsCosts
  /-- Art. 3(2)(b): the costs referred to in Art. 7. -/
  | crossBorderCosts
  /-- Art. 3(2)(b): fees to persons mandated by the court. -/
  | courtMandatedFees
  /-- Art. 3(2), second subparagraph: the opposing party's costs. -/
  | opposingPartyCosts
  deriving DecidableEq, Repr

/-- Art. 3(2) second subparagraph and Art. 3(3): facts of the proceedings. -/
structure Proceedings where
  /-- Art. 3(2): the losing party is liable for the opposing party's costs in the forum State. -/
  loserPays : Bool
  /-- Art. 3(2): the recipient lost the case. -/
  recipientLost : Bool
  /-- Art. 3(2): legal aid would have covered those costs for a resident recipient. -/
  coveredForResident : Bool
  /-- Art. 3(3): proceedings designed for litigants to make their case in person. -/
  litigantInPerson : Bool
  /-- Art. 3(3): the court or competent authority decided otherwise (equality of parties or
      complexity). -/
  representationOrdered : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3): whether appropriate legal aid must include the item. -/
def Proceedings.requires (p : Proceedings) : Item → Bool
  | .representation => !p.litigantInPerson || p.representationOrdered
  | .opposingPartyCosts => p.loserPays && p.recipientLost && p.coveredForResident
  | _ => true

/-- Art. 21(1): date from which the Member States must have transposed the item. -/
def Item.dueFrom : Item → Date
  | .preLitigationAdvice => transpositionPreLitigation
  | _ => transposition

/-- Art. 3(3): representation is required in ordinary proceedings. -/
theorem representation_required (p : Proceedings) (h : p.litigantInPerson = false) :
    p.requires .representation = true := by
  simp [Proceedings.requires, h]

/-- Art. 3(2): no State has to pay the opposing party's costs when it has no loser-pays rule
    (a natural "always covered" property fails). -/
theorem opposing_costs_need_loserPays (p : Proceedings) (h : p.loserPays = false) :
    p.requires .opposingPartyCosts = false := by
  simp [Proceedings.requires, h]

/-- Art. 3(5): a refund may be ordered if the Member State provides for it and the financial
    situation substantially improved or the grant relied on inaccurate information. -/
def refundMayBeOrdered (option improved inaccurate : Bool) : Bool :=
  option && (improved || inaccurate)

/-- Art. 7: costs directly related to the cross-border nature of the dispute. -/
inductive CrossBorderCost where
  /-- Art. 7(a): interpretation. -/
  | interpretation
  /-- Art. 7(b): translation of documents required by the court or authority, presented by the
      recipient and necessary for the resolution of the case. -/
  | translation (required presented necessary : Bool)
  /-- Art. 7(c): travel costs where physical presence is required in court and the persons
      cannot be heard to the court's satisfaction by other means. -/
  | travel (presenceRequired noOtherMeans : Bool)
  deriving DecidableEq, Repr

/-- Art. 7: whether legal aid granted in the forum State covers the cost. -/
def CrossBorderCost.covered : CrossBorderCost → Bool
  | .interpretation => true
  | .translation r p n => r && p && n
  | .travel pr no => pr && no

/-- Art. 13(1): where the application is submitted. -/
inductive Route where
  /-- Art. 13(1)(a): to the transmitting authority of the State of domicile or residence. -/
  | transmitting
  /-- Art. 13(1)(b): directly to the receiving authority of the forum or enforcement State. -/
  | receiving
  deriving DecidableEq, Repr

/-- Arts. 7, 8 and 12: the costs to allocate. -/
inductive Cost where
  /-- Art. 8(a): a local lawyer or adviser in the State of domicile or residence. -/
  | localAdvice
  /-- Art. 8(b): translation of the application and supporting documents. -/
  | applicationTranslation (route : Route)
  /-- Art. 7: costs related to the cross-border nature of the dispute. -/
  | crossBorder (c : CrossBorderCost)
  /-- Arts. 3(2) and 12: the other elements of legal aid. -/
  | item (i : Item)
  deriving DecidableEq, Repr

/-- Arts. 8 and 12: which State provides the aid. -/
inductive Payer where
  /-- Art. 8: the State of domicile or habitual residence. -/
  | residenceState
  /-- Arts. 7 and 12: the State where the court sits (or where enforcement is sought). -/
  | forumState
  deriving DecidableEq, Repr

/-- Arts. 7, 8 and 12, as read in C-670/15: the forum State bears every cost except local
    advice (Art. 8(a)) and the translation of an application submitted to the transmitting
    authority (Art. 8(b)); translations for an application lodged in the forum State are borne
    by the forum State. -/
def payer : Cost → Payer
  | .localAdvice => .residenceState
  | .applicationTranslation .transmitting => .residenceState
  | .applicationTranslation .receiving => .forumState
  | .crossBorder _ => .forumState
  | .item _ => .forumState

/-- Art. 8 is the exception: only two costs fall on the State of residence. -/
theorem payer_residence_iff (c : Cost) :
    payer c = .residenceState ↔ c = .localAdvice ∨ c = .applicationTranslation .transmitting := by
  cases c with
  | localAdvice => simp [payer]
  | applicationTranslation r => cases r <;> simp [payer]
  | crossBorder _ => simp [payer]
  | item _ => simp [payer]

/-- C-670/15: an application lodged directly in the forum State has its supporting documents
    translated at the expense of that State. -/
theorem c670_15 : payer (.applicationTranslation .receiving) = .forumState := rfl

/-- Art. 8(a): local advice costs are covered until the application has been received in the
    forum State (`none`: not yet received). -/
def localAdviceCovered (incurred : Date) (receivedInForum : Option Date) : Bool :=
  match receivedInForum with
  | some r => decide (incurred ≤ r)
  | none => true

/-! ## Conditions (Arts. 5 and 6) -/

/-- Art. 5(3): whether resources exceed the national threshold. -/
def above : Option Nat → Nat → Bool
  | some t, d => decide (t < d)
  | none, _ => false

/-- Art. 5: the financial test on cents: thresholds (Art. 5(3)), proof of inability because of
    the cost of living (Art. 5(4)) and other mechanisms (Art. 5(5)). -/
def financialTest (threshold : Option Nat) (disposable costs : Nat) (colProof other : Bool) : Bool :=
  !other && ((!above threshold disposable && decide (disposable < costs)) || colProof)

/-- Art. 5: the applicant's economic situation as assessed by the forum authority (Art. 5(2)). -/
structure Means where
  /-- Art. 5(2): disposable resources (income, capital, family situation, dependants), cents. -/
  disposable : Nat
  /-- Art. 5(1): costs of proceedings referred to in Art. 3(2), cents. -/
  costs : Nat
  /-- Art. 5(3): national threshold, cents. -/
  threshold : Option Nat
  /-- Art. 5(4): proof of inability because of cost-of-living differences. -/
  costOfLivingProof : Bool
  /-- Art. 5(5): effective access to other mechanisms covering the costs. -/
  otherMechanism : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the financial condition. -/
def Means.financialOk (m : Means) : Bool :=
  financialTest m.threshold m.disposable m.costs m.costOfLivingProof m.otherMechanism

/-- Art. 5(1): degree of inability. -/
inductive Inability where
  /-- Art. 5(1): able to meet the costs. -/
  | able
  /-- Art. 5(1): partly unable. -/
  | partly
  /-- Art. 5(1): totally unable. -/
  | totally
  deriving DecidableEq, Repr

/-- Art. 5(1): partly or totally unable to meet the costs. -/
def Means.inability (m : Means) : Inability :=
  if m.costs ≤ m.disposable then .able else if m.disposable = 0 then .totally else .partly

/-- Art. 5(4): a threshold cannot prevent aid to an applicant proving inability because of
    cost-of-living differences. -/
theorem art5_4 (t : Option Nat) (d c : Nat) : financialTest t d c true false = true := by
  simp [financialTest]

/-- Art. 5(3): above the threshold and without the Art. 5(4) proof, aid is refused even if the
    applicant cannot meet the costs (thresholds are a deeming rule). -/
theorem threshold_blocks (t d c : Nat) (h : t < d) :
    financialTest (some t) d c false false = false := by
  simp [financialTest, above, h]

/-- Art. 5(5): access to another mechanism excludes the financial condition. -/
theorem other_mechanism (t : Option Nat) (d c : Nat) (p : Bool) :
    financialTest t d c p true = false := by
  simp [financialTest]

/-- Art. 5: fewer resources or higher costs never lose the financial condition. -/
theorem financialTest_mono {t : Option Nat} {d d' c c' : Nat} {p o : Bool} (hd : d' ≤ d)
    (hc : c ≤ c') (h : financialTest t d c p o = true) : financialTest t d' c' p o = true := by
  cases t <;> cases o <;> cases p <;> simp_all [financialTest, above] <;> omega

/-- Art. 5(1): without threshold, the financial test is inability to meet the costs. -/
theorem financialTest_none (d c : Nat) :
    financialTest none d c false false = decide (d < c) := by
  simp [financialTest, above]

/-- Art. 6: facts relevant to the merits. -/
structure MeritsCase where
  /-- Art. 6(1): the action appears manifestly unfounded. -/
  manifestlyUnfounded : Bool
  /-- Art. 6(2): pre-litigation advice was offered. -/
  adviceOffered : Bool
  /-- Art. 6(2): the merits give grounds to refuse further aid. -/
  weakMerits : Bool
  /-- Art. 6(2): access to justice remains guaranteed. -/
  accessGuaranteed : Bool
  /-- Art. 6(3): damage to reputation without material or financial loss. -/
  reputationOnly : Bool
  /-- Art. 6(3): a claim arising directly out of the applicant's trade or self-employment. -/
  tradeClaim : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(5), 5(3), 6(1), 6(2), 9(4) and 13(6): options taken by a Member State. -/
structure NationalOptions where
  /-- Art. 6(1): rejection of manifestly unfounded actions. -/
  rejectUnfounded : Bool
  /-- Art. 6(2): refusal of further aid after pre-litigation advice. -/
  refuseAfterAdvice : Bool
  /-- Art. 9(4): re-examination at any stage. -/
  reexamination : Bool
  /-- Art. 3(5): refund. -/
  refund : Bool
  /-- Art. 13(6): repayment of translation costs if the application is rejected. -/
  repayTranslation : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the Member State may reject the application (`further`: aid beyond the
    pre-litigation advice). -/
def mayRejectOnMerits (o : NationalOptions) (c : MeritsCase) (further : Bool) : Bool :=
  (o.rejectUnfounded && c.manifestlyUnfounded) ||
    (further && o.refuseAfterAdvice && c.adviceOffered && c.weakMerits && c.accessGuaranteed)

/-- Art. 6(3): the nature of the case may be taken into account (the importance to the applicant
    is always considered). -/
def MeritsCase.natureMayCount (c : MeritsCase) : Bool := c.reputationOnly || c.tradeClaim

/-- Art. 6: a Member State that took no merits option never rejects on the merits. -/
theorem no_option_no_merits_rejection (o : NationalOptions) (c : MeritsCase) (f : Bool)
    (h1 : o.rejectUnfounded = false) (h2 : o.refuseAfterAdvice = false) :
    mayRejectOnMerits o c f = false := by
  simp [mayRejectOnMerits, h1, h2]

/-- Art. 6(2): pre-litigation advice itself cannot be refused under Art. 6(2). -/
theorem advice_not_refused_6_2 (o : NationalOptions) (c : MeritsCase)
    (h : c.manifestlyUnfounded = false) : mayRejectOnMerits o c false = false := by
  simp [mayRejectOnMerits, h]

/-! ## The application (Arts. 1 to 6 and 12) -/

/-- Arts. 1 to 6: an application for legal aid. -/
structure Application where
  /-- Arts. 3(1) and 4. -/
  applicant : Applicant
  /-- Art. 1(2). -/
  matter : Matter
  /-- Art. 2(3). -/
  history : History
  /-- Art. 2(3): date of submission. -/
  submitted : Date
  /-- Art. 2(1). -/
  venue : Venue
  /-- Art. 5. -/
  means : Means
  /-- Art. 6. -/
  merits : MeritsCase
  /-- Art. 13(1)(b), Withdrawal Agreement Art. 69(1)(a): receipt by the authority of the
      forum or enforcement State, including applications forwarded under Art. 13(4). -/
  receivingAuthorityReceipt : Option Date := none

/-- Arts. 1 to 4: the application falls within the Directive. -/
def Application.withinDirective (a : Application) : Bool :=
  a.matter.inScope && a.applicant.entitled && crossBorderAt a.history a.submitted a.venue a.receivingAuthorityReceipt

/-- Art. 12: the State whose competent authority grants or refuses aid (without prejudice to
    Art. 8). -/
def Application.grantingState (a : Application) : Country := a.venue.state

/-- Arts. 3, 5, 6 and 12: the forum State must grant legal aid for the proceedings. -/
def Application.mustGrant (o : NationalOptions) (a : Application) : Bool :=
  a.withinDirective && a.means.financialOk && !mayRejectOnMerits o a.merits true

/-- Arts. 2 and 3: legal aid is only due in a cross-border dispute. -/
theorem mustGrant_crossBorder (o : NationalOptions) (a : Application)
    (h : a.mustGrant o = true) : crossBorderAt a.history a.submitted a.venue a.receivingAuthorityReceipt = true := by
  simp only [Application.mustGrant, Application.withinDirective, Bool.and_eq_true] at h
  exact h.1.1.2

/-- Art. 2(1) and Withdrawal Agreement Art. 69(1)(a): recording no receipt cannot
    establish the cross-border condition for a UK venue, whatever the applicant's moves. -/
theorem uk_venue_needs_receipt (h : History) (d : Date) (v : Venue) (hv : v.state = .UK) :
    crossBorderAt h d v none = false := by
  cases hx : h.asOf d <;> simp [crossBorderAt, hx, crossBorderAmong, boundForReceipt, hv]

/-- Art. 5(4): within the Directive and on the merits, the cost-of-living proof secures aid
    whatever the threshold. -/
theorem mustGrant_of_colProof (o : NationalOptions) (a : Application)
    (hw : a.withinDirective = true) (hp : a.means.costOfLivingProof = true)
    (ho : a.means.otherMechanism = false) (hm : mayRejectOnMerits o a.merits true = false) :
    a.mustGrant o = true := by
  simp [Application.mustGrant, Means.financialOk, financialTest, hw, hp, ho, hm]

/-! ## Continuity and other procedures (Arts. 9 to 11) -/

/-- Art. 9: the later stages. -/
inductive Stage where
  /-- Art. 9(1): enforcement in the forum State. -/
  | enforcementInForum
  /-- Art. 9(2): recognition or enforcement in another Member State. -/
  | recognitionElsewhere (state : Country)
  /-- Art. 9(3): appeal by or against the recipient. -/
  | appeal
  deriving DecidableEq, Repr

/-- Art. 9(1) to (4): legal aid continues (`stillMet`: the conditions of Arts. 3(3), 3(5), 5 and
    6 are still met on re-examination). For recognition elsewhere, the receipt is that of the
    receiving authority for the relevant legal aid application (Withdrawal Agreement Art. 69(1)(a)). -/
def continues (o : NationalOptions) (stillMet : Bool) (stage : Stage)
    (receivingAuthorityReceipt : Option Date := none) : Bool :=
  match stage with
  | .appeal => stillMet
  | .recognitionElsewhere s =>
      boundForReceipt receivingAuthorityReceipt s && (!o.reexamination || stillMet)
  | .enforcementInForum => !o.reexamination || stillMet

/-- Art. 9(2): the law governing the aid at each stage. -/
def governingLaw (forum : Country) : Stage → Country
  | .recognitionElsewhere s => s
  | _ => forum

/-- Art. 9(1) and (4): without re-examination, aid continues for enforcement in the forum. -/
theorem enforcement_continues (o : NationalOptions) (s : Bool) (h : o.reexamination = false) :
    continues o s .enforcementInForum = true := by
  simp [continues, h]

/-- Art. 9(3): on appeal the conditions of Arts. 5 and 6 are always rechecked. -/
theorem appeal_rechecked (o : NationalOptions) : continues o false .appeal = false := rfl

/-- Arts. 10 and 11: proceedings for which aid is due. -/
inductive Procedure where
  /-- Arts. 2 and 3: court proceedings. -/
  | court
  /-- Art. 9(1) and (2): enforcement of a judgment. -/
  | enforcement
  /-- Art. 10: extrajudicial procedure, required by law or ordered by the court. -/
  | extrajudicial (requiredByLaw orderedByCourt : Bool)
  /-- Art. 11: enforcement of an authentic instrument in another Member State. -/
  | authenticInstrument
  deriving DecidableEq, Repr

/-- Arts. 10 and 11: whether the procedure attracts legal aid under the Directive. -/
def Procedure.covered : Procedure → Bool
  | .extrajudicial l c => l || c
  | _ => true

/-! ## Procedure (Arts. 13 to 15) -/

/-- Art. 13(2): languages accepted by the receiving authority. -/
structure ReceivingLanguages where
  /-- Art. 13(2)(a): official languages of the receiving State that are Union languages. -/
  official : List Language
  /-- Art. 13(2)(b) and Art. 14(3): other Union languages notified as acceptable. -/
  notified : List Language
  deriving DecidableEq, Repr

/-- Art. 13(2): the application may be completed in this language. -/
def ReceivingLanguages.accepts (r : ReceivingLanguages) (l : Language) : Bool :=
  r.official.contains l || r.notified.contains l

/-- Art. 14(3): notifying more languages never reduces what is accepted. -/
theorem accepts_notify_more (r : ReceivingLanguages) (l l' : Language)
    (h : r.accepts l = true) : ReceivingLanguages.accepts ⟨r.official, l' :: r.notified⟩ l = true := by
  simp only [ReceivingLanguages.accepts, Bool.or_eq_true, List.contains_cons] at *
  rcases h with h | h
  · exact Or.inl h
  · right; simp at h ⊢; exact Or.inr h

/-- Art. 13(3): the transmitting authority may refuse to transmit a manifestly unfounded
    application or one manifestly outside the scope (with reasons and review, Art. 15(2), (3)). -/
def mayRefuseTransmission (manifestlyUnfounded manifestlyOutside : Bool) : Bool :=
  manifestlyUnfounded || manifestlyOutside

/-- Art. 13(5): documents transmitted are exempt from legalisation. -/
def legalisationRequired : Bool := false

/-- Art. 13(6): the transmitting authority's services are free of charge (cents). -/
def transmissionFee : Nat := 0

/-- Art. 13(6): the State of residence may claim back translation costs if the application is
    rejected and its law so provides. -/
def mayClaimTranslation (o : NationalOptions) (rejected : Bool) : Bool :=
  o.repayTranslation && rejected

/-- Helper for Art. 13(4): the latest of a date and a list of dates. -/
def latest : Date → List Date → Date
  | s, [] => s
  | s, d :: ds => latest (if s ≤ d then d else s) ds

/-- Art. 13(4): the date on which the application is complete: the latest of the receipt of the
    application in an accepted language and of the translated supporting documents. -/
def completeOn (received : Date) (documents : List Date) : Date := latest received documents

/-- Art. 13(4): last day (day number) for transmission, 15 days after completion, computed under
    Regulation 1182/71. -/
def transmissionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days 15)

/-- Art. 13(4): the same, as a date. -/
def transmissionDeadlineDate (hol : List Date) (complete : Date) : Date :=
  Date.ofDays (transmissionDeadline hol complete)

/-- Art. 13(4): transmission in time. -/
def transmittedInTime (hol : List Date) (complete sent : Date) : Bool :=
  decide (sent.toDays ≤ transmissionDeadline hol complete)

/-- Helper for Art. 13(4): the start date is not after the latest date. -/
theorem le_latest (s : Date) (ds : List Date) : s.toDays ≤ (latest s ds).toDays := by
  induction ds generalizing s with
  | nil => simp [latest]
  | cons d ds ih =>
    simp only [latest]
    have h1 := ih (if s ≤ d then d else s)
    have h2 : s.toDays ≤ (if s ≤ d then d else s).toDays := by
      split
      · rename_i h; exact h
      · exact Nat.le_refl _
    omega

/-- Helper for Art. 13(4): every listed date is not after the latest date. -/
theorem mem_le_latest (s : Date) (ds : List Date) : ∀ d ∈ ds, d.toDays ≤ (latest s ds).toDays := by
  induction ds generalizing s with
  | nil => simp
  | cons d ds ih =>
    intro x hx
    simp only [latest]
    rcases List.mem_cons.mp hx with rfl | hx
    · have h1 := le_latest (if s ≤ x then x else s) ds
      have h2 : x.toDays ≤ (if s ≤ x then x else s).toDays := by
        split
        · exact Nat.le_refl _
        · rename_i h
          have h' : ¬ s.toDays ≤ x.toDays := h
          omega
      omega
    · exact ih _ x hx

/-- Art. 13(4): the period never ends before 15 days after the documents are complete. -/
theorem deadline_after_completion (hol : List Date) (received : Date) (docs : List Date) :
    received.toDays + 15 ≤ transmissionDeadline hol (completeOn received docs) := by
  have h1 := le_latest received docs
  have h2 := days_le_periodEnd hol (completeOn received docs) 15
  unfold transmissionDeadline completeOn at *
  omega

/-- Art. 13(4): a supporting document translated later postpones the deadline, never brings it
    forward. -/
theorem deadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    transmissionDeadline hol a ≤ transmissionDeadline hol b :=
  periodEnd_days_mono h hol 15

/-- Art. 13(4) with Art. 3(4) of Regulation 1182/71: the deadline is a working day. -/
theorem deadline_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (transmissionDeadline hol c) = true :=
  periodEnd_isWorking hol c _

/-- Art. 15(2) and (3): the decision on a legal aid application. -/
inductive Outcome where
  /-- Granted in full. -/
  | granted
  /-- Art. 15(2): partially rejected. -/
  | partlyRejected
  /-- Art. 15(2): totally rejected. -/
  | rejected
  deriving DecidableEq, Repr

/-- Art. 15(2): reasons are required for any total or partial rejection. -/
def reasonsRequired : Outcome → Bool
  | .granted => false
  | _ => true

/-- Art. 15(3): who rejected the application. -/
inductive Decider where
  /-- An administrative authority. -/
  | administrative
  /-- A court whose decision on the substance is open to a judicial remedy. -/
  | court
  /-- Art. 15(3): a court against whose decision on the substance there is no judicial remedy. -/
  | courtLastInstance
  /-- Art. 15(3): a court of appeal. -/
  | appealCourt
  deriving DecidableEq, Repr

/-- Art. 15(3): review or appeal must be available, unless the Member State uses the exemption. -/
def reviewRequired (exempts : Bool) : Decider → Bool
  | .courtLastInstance | .appealCourt => !exempts
  | _ => true

/-- Art. 15(4): administrative appeals against a refusal or cancellation under Art. 6 are always
    subject to judicial review. -/
def judicialReviewRequired (administrativeAppeal art6Ground : Bool) : Bool :=
  administrativeAppeal && art6Ground

/-- Art. 15(3): an administrative rejection is always reviewable. -/
theorem administrative_reviewable (e : Bool) : reviewRequired e .administrative = true := rfl

/-! ## Final provisions (Arts. 17 to 20) -/

/-- Art. 17(2): the comitology procedure for the standard forms of Art. 16. -/
inductive Comitology where
  /-- Art. 17(2): Arts. 3 (advisory procedure) and 7 of Decision 1999/468/EC. -/
  | advisory
  deriving DecidableEq, Repr

/-- Art. 17(2): the procedure that applies. -/
def committeeProcedure : Comitology := .advisory

/-- Art. 18: channels for informing the public and professional circles on legal aid systems. -/
inductive InformationChannel where
  /-- Art. 18: the European Judicial Network (Decision 2001/470/EC), named in particular. -/
  | europeanJudicialNetwork
  /-- Art. 18: any other channel. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18: the channel the Directive names. -/
def namedChannel : InformationChannel := .europeanJudicialNetwork

/-- Art. 19: a national rule complies with the minimum standard if it grants at least what the
    Directive requires. -/
def complies (required granted : Bool) : Bool := !required || granted

/-- Art. 19: more favourable arrangements are always allowed. -/
theorem more_favourable (r : Bool) : complies r true = true := by simp [complies]

/-- Art. 20: instruments on the transmission of legal aid applications. -/
inductive Instrument where
  /-- The Directive. -/
  | directive
  /-- Art. 20(a): European Agreement of 27 January 1977 (Strasbourg), with the 2001 Protocol. -/
  | strasbourg1977
  /-- Art. 20(b): Hague Convention of 25 October 1980 on International Access to Justice. -/
  | hague1980
  deriving DecidableEq, Repr

/-- Art. 20: between Member States and within its scope the Directive takes precedence;
    otherwise the agreement applies (recital 32). For a UK case the receipt is that of the
    receiving authority (Withdrawal Agreement Art. 69(1)(a)). -/
def applicable (origin forum : Country) (inScope : Bool) (agreement : Instrument)
    (receivingAuthorityReceipt : Option Date := none) : Instrument :=
  if boundForReceipt receivingAuthorityReceipt origin &&
      boundForReceipt receivingAuthorityReceipt forum && inScope then .directive else agreement

/-- Art. 20 and recital 32: relations with Denmark stay under the agreement. -/
theorem denmark_agreement (f : Country) (s : Bool) (i : Instrument) :
    applicable .DK f s i = i := by
  simp [applicable, boundForReceipt, bound_DK]

/-! ## Non-vacuity -/

/-- Non-vacuity for Arts. 2, 5 and 12: a person resident in Poland suing in Germany. -/
def exampleApplication : Application where
  applicant := ⟨true, .unionCitizen⟩
  matter := .employment
  history := [(⟨2020, 1, 1⟩, ⟨[.PL], some .PL⟩)]
  submitted := ⟨2026, 3, 2⟩
  venue := .court .DE
  means := ⟨50000, 300000, some 200000, false, false⟩
  merits := ⟨false, false, false, false, false, false⟩

/-- Non-vacuity for Arts. 6 and 9(4): a Member State that took no option. -/
def noOptions : NationalOptions := ⟨false, false, false, false, false⟩

/-- Non-vacuity for Arts. 3, 5 and 6: the example must be granted. -/
theorem exampleApplication_granted : exampleApplication.mustGrant noOptions = true := by decide

/-- Art. 14(1): each Member State designates transmitting and receiving authorities. -/
inductive AuthorityRole where
  | transmitting | receiving
  deriving DecidableEq, Repr

/-- Art. 15(1): the applicant is kept fully informed of the processing of the application. -/
def processingInformed (fullyInformed : Bool) : Bool := fullyInformed

end EuLaw.CivilJustice.LegalAid
