import EuLawLean.Customs.Nomenclature
import EuLawLean.Customs.Duty
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 150/2003: suspension of import duties on weapons and military equipment

Council Regulation (EC) No 150/2003 of 21 January 2003 suspending import duties on certain
weapons and military equipment, OJ L 25, 30.1.2003, p. 1,
ELI <http://data.europa.eu/eli/reg/2003/150/oj>.

Version used: the original text `32003R0150`, retrieved from CELLAR on 11 December 2026. CELLAR
records a single consolidated version (`02003R0150-20030101`, i.e. the original text) and no
amending act (queried on 11 December 2026, both by the amendment relation and by any act pointing
to the Regulation). It records three corrigenda, `32003R0150R(01)` (Swedish, 2003),
`32003R0150R(02)` (Greek, 2003) and `32003R0150R(03)` (Polish, 2006), which concern those
language versions only, not the English text used. Pending proposals were not checked against
their text; none is modelled.

The Regulation is based on Art. 26 EC and refers to the Community Customs
Code, Regulation (EEC) No 2913/92 (Arts. 21, 59 to 76, 82 and 87), and to its implementing
Regulation (EEC) No 2454/93 (Art. 292(3)), both since repealed and replaced by the Union Customs
Code, Regulation (EU) No 952/2013 (see `EuLaw.Customs.UCC`). The correspondence of those
references with the UCC was not checked against the UCC correlation table in this run, so the
end-use procedure itself is not modelled here: only the rules this Regulation lays down.

## Checked figures and rules

* Art. 1: subject matter: the conditions for the autonomous suspension of import duties on
  certain weapons and military equipment imported by or on behalf of the authorities in charge
  of the military defence of the Member States from third countries.
* Art. 2(1): the duties of the Common Customs Tariff on the goods listed in Annex I are
  "totally suspended" when the goods are used by, or on behalf of, the military forces of a
  Member State, individually or in cooperation with other States, for (i) defending the
  territorial integrity of the Member State, (ii) participating in international peace keeping
  or support operations, or (iii) other military purposes like the protection of EU nationals
  from social or military unrest.
* Art. 2(2): also totally suspended for (a) parts, components or subassemblies for incorporation
  in or fitting to goods in Annex I and II (or parts thereof), or for their repair,
  refurbishment or maintenance; (b) goods imported for training or testing of goods in
  Annex I and II.
* Art. 2(3): Annex I goods and Art. 2(2) goods are subject to end-use conditions; customs
  supervision of the end use ends three years after the date of release for free circulation.
* Art. 2(4): use of Annex I goods for training, or their temporary use in the customs territory
  by the military or other forces for civil purposes due to unforeseen or natural disasters,
  is not a violation of the end use of Art. 2(1).
* Art. 3(1): the request for entry for free circulation is accompanied by a certificate issued
  by the competent authority of the Member State for whose military forces the goods are
  destined, in the form of Annex III, submitted to the customs authorities of the importing
  Member State together with the goods; it may replace the customs declaration.
* Art. 3(2): for reasons of military confidentiality, certificate and goods may instead be
  submitted to other authorities designated by the importing Member State; the issuing
  authority then sends, before 31 January and 31 July of each year, a summary report to the
  customs authorities of its Member State covering the six months immediately preceding the
  month of submission, with the number and issuing date of the certificates, the date of
  importation, and the total value and gross weight of the goods.
* Art. 3(3): data processing techniques may be used for issuing and presenting the certificate.
* Art. 3(4): Art. 3 applies mutatis mutandis to goods listed in Annex II.
* Art. 4: except in the cases of Art. 2(4), any diversion of Annex I or Art. 2(2) goods from the
  use of Art. 2(1) within the period of customs supervision is notified by the authority that
  issued the certificate or uses the goods to the customs authorities of its Member State.
* Art. 5(1): each Member State communicates to the Commission the authorities competent to
  issue the certificate, with a specimen of their stamp, and the authority that can release the
  goods in the cases of Art. 3(2); the Commission forwards this to the other Member States.
* Art. 5(2): where the goods are entered for free circulation in a Member State other than the
  issuing one, the customs authorities of the importing Member State forward a copy of the
  certificate to the customs administration of the issuing Member State; where they were
  released by other authorities under Art. 3(2), those authorities forward the copy directly to
  the issuing authority.
* Art. 5(3): the issuing authority keeps a copy of the certificates and the documentary evidence
  for three years following the expiry of the customs supervision.
* Art. 6: the Commission informs the Member States of any request by a Member State with a view
  to a proposal to amend Annexes I and II.
* Art. 7(1): each Member State informs the Commission of the administrative implementation
  within six months after entry into force; Art. 7(2): no later than three months after the end
  of each calendar year, the total number of certificates and the total value and gross weight
  of the goods imported.
* Art. 8: entry into force on the day following publication (published 30 January 2003, so in
  force on 31 January 2003); applies from 1 January 2003.
* Annex I: 89 four-digit CN headings (CN 2003, Regulation (EC) No 1832/2002) in chapters 28 to
  94; Annex II: 14 headings "with a conventional rate of duty 'free'", for which the procedure of
  Art. 3 can be applied. The two lists are disjoint. Annex III: the certificate form (an image
  in the text; not modelled).

Case law: Case C-294/05 Commission v Sweden (Grand Chamber, 15 December 2009), read on CELLAR in
this run: Sweden failed to fulfil its obligations by not paying own resources not collected
from 1 January 1998 to 31 December 2002 on imports of war material and dual-use goods
(operative point 1); para. 41 infers from the suspension "from 1 January 2003" that duties were
owed before that date. Hence the suspension never applies to imports before 1 January 2003.

## Assumptions

* Annexes I and II list four-digit CN headings only, with no description of the goods (checked
  on the CELLAR HTML in this run). Membership of the heading is modelled as necessary. Some
  headings are general (passenger cars of 8703, bags of 4202), so the titles of the Annexes
  ("weapons and military equipment") are read as a further condition: the input
  `militaryEquipment`. Codes are compared with the 2003 headings, not with CN 2027.
* Art. 2(2) goods need not fall in a listed heading themselves; the goods they serve must. Parts
  of parts ("or parts, components or subassemblies thereof") are traced to the final Annex good,
  given as `targetCode`.
* The military-use condition of Art. 2(1) also governs Art. 2(2) goods (Arts. 2(3) and 4 refer to
  "the use specified in Article 2(1)" for them).
* Annex II goods are duty-free under the conventional rate; they are never "suspended", but the
  certificate procedure of Art. 3 is available for them (Art. 3(4)); they are not under the
  end-use supervision of Art. 2(3), which names only Annex I and Art. 2(2) goods.
* Art. 2(4) is read literally: it protects Annex I goods only. Training with Art. 2(2)(b) goods is
  their own declared use and is not a diversion.
* "Ends three years after the date of release": supervision covers days strictly before the
  same calendar date three years later (`addMonths 36`). Art. 5(3) retention ends 36 months
  after that date.
* "Before 31 January and 31 July": the report is timely if sent strictly before that date.
* Art. 7(2): "no later than three months after the end of each calendar year" is 31 March of the
  following year, inclusive.
* No exclusion of goods for non-military purposes is stated as such; it follows from the
  purposes listed in Art. 2(1) (recital 3: other military imports pay the CCT duties).
-/

namespace EuLaw.Customs.WeaponsDutySuspension

open EuLaw.Time EuLaw.Customs EuLaw.Institutions

/-! ## Dates (Art. 8) -/

/-- Art. 8: date of adoption, 21 January 2003. -/
def adoption : Date := ⟨2003, 1, 21⟩

/-- Art. 8: date of publication in OJ L 25, 30 January 2003. -/
def publication : Date := ⟨2003, 1, 30⟩

/-- Art. 8, first paragraph: entry into force on the day following publication. -/
def entryIntoForceDate : Date :=
  OfficialJournal.entryIntoForce publication (some .dayFollowing)

/-- Art. 8, second paragraph: the Regulation applies as from 1 January 2003. -/
def applicationDate : Date := ⟨2003, 1, 1⟩

/-- Art. 8: entry into force on 31 January 2003. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2003, 1, 31⟩ := by decide

/-- Art. 8: the Regulation applies retroactively, before its entry into force. -/
theorem application_before_entryIntoForce : applicationDate < entryIntoForceDate := by decide

/-- Art. 8: the suspension applies to goods released for free circulation on or after
    1 January 2003; before that date duties were owed (C-294/05, para. 41). -/
def applies (release : Date) : Bool := decide (applicationDate ≤ release)

/-! ## Annexes I and II (CN 2003 headings) -/

/-- Annex I: the 89 headings of the list of weapons and military equipment on which import
    duties are suspended (CN codes applicable on 1 January 2003). -/
def annexI : List Nat :=
  [2804, 2825, 3601, 3602, 3603, 3604, 3606, 3701, 3702, 3703, 3705, 3707, 3824, 3926, 4202,
   4911, 5608, 6116, 6210, 6211, 6217, 6305, 6307, 6506, 7308, 7311, 7314, 7326, 7610, 8413,
   8414, 8415, 8418, 8419, 8421, 8424, 8427, 8472, 8479, 8502, 8516, 8518, 8521, 8525, 8526,
   8527, 8528, 8531, 8535, 8536, 8539, 8543, 8544, 8701, 8703, 8704, 8705, 8709, 8710, 8711,
   8716, 8801, 8802, 8804, 8805, 8901, 8903, 8906, 8907, 9004, 9005, 9006, 9008, 9013, 9014,
   9015, 9020, 9022, 9025, 9027, 9030, 9031, 9302, 9303, 9304, 9306, 9307, 9404, 9406]

/-- Annex II: the 14 headings of weapons and military equipment with a conventional rate of
    duty "free" for which the import procedures of Art. 3 can be applied. -/
def annexII : List Nat :=
  [4901, 8426, 8428, 8429, 8430, 8470, 8471, 8517, 8524, 9018, 9019, 9021, 9026, 9301]

/-- Annexes I and II: the number of headings listed (89 and 14). -/
theorem annex_lengths : annexI.length = 89 ∧ annexII.length = 14 := by decide

/-- Annexes I and II: no heading is in both lists. -/
theorem annexes_disjoint : annexI.all (fun h => !annexII.contains h) = true := by decide

/-- Annexes I and II: every heading is in an existing HS chapter (Art. 3 of Reg 2658/87). -/
theorem annexes_valid_chapters :
    (annexI ++ annexII).all (fun h => Nomenclature.validChapter (h / 100)) = true := by decide

/-- Annex I: the HS chapters it draws on. -/
def annexIChapters : List Nat :=
  [28, 36, 37, 38, 39, 42, 49, 56, 61, 62, 63, 65, 73, 76, 84, 85, 87, 88, 89, 90, 93, 94]

/-- Annex I: every heading falls in one of `annexIChapters`, and every such chapter is used. -/
theorem annexIChapters_spec :
    annexI.all (fun h => annexIChapters.contains (h / 100)) = true ∧
    annexIChapters.all (fun c => annexI.any (fun h => h / 100 == c)) = true := by decide

/-- Annexes I and II. -/
inductive Annex where
  /-- Annex I: duty suspended (Art. 2(1)). -/
  | I
  /-- Annex II: conventional rate "free", Art. 3 procedure available (Art. 3(4)). -/
  | II
  deriving DecidableEq, Repr

/-- Annexes I and II: the heading of an eight-digit CN code is listed in the annex. -/
def listedIn (code : Nat) : Annex → Bool
  | .I => annexI.contains (Nomenclature.heading code)
  | .II => annexII.contains (Nomenclature.heading code)

/-- Annexes I and II: a code is never listed in both annexes. -/
theorem not_listed_both (code : Nat) (h : listedIn code .I = true) :
    listedIn code .II = false := by
  simp only [listedIn] at *
  generalize Nomenclature.heading code = k at *
  have hall := annexes_disjoint
  rw [List.all_eq_true] at hall
  have := hall k (List.contains_iff_mem.mp h)
  simpa using this

/-! ## The import (Arts. 1 to 3) -/

/-- Art. 2: the ground on which the suspension or the procedure is claimed. -/
inductive Basis where
  /-- Art. 2(1): goods listed in Annex I. -/
  | annexI
  /-- Art. 2(2)(a): parts, components or subassemblies for goods in Annex I or II (or parts
      thereof), for incorporation, fitting, repair, refurbishment or maintenance. -/
  | parts (target : Annex)
  /-- Art. 2(2)(b): goods for training or testing of goods in Annex I or II. -/
  | trainingTesting (target : Annex)
  /-- Art. 3(4): goods listed in Annex II, conventional rate "free". -/
  | annexII
  deriving DecidableEq, Repr

/-- Arts. 1 and 2(1): who imports or uses the goods. -/
inductive Actor where
  /-- The authorities in charge of military defence (Art. 1) or the military forces (Art. 2(1))
      of a Member State, individually or in cooperation with other States. -/
  | military
  /-- On behalf of them (Arts. 1 and 2(1)). -/
  | onBehalfOfMilitary
  /-- Anyone else (police, civil authorities, private buyers). -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 1 and 2(1): imported or used by or on behalf of the military. -/
def Actor.eligible : Actor → Bool
  | .military | .onBehalfOfMilitary => true
  | .other => false

/-- Art. 2(1): the purposes of use. -/
inductive Purpose where
  /-- Art. 2(1): defending the territorial integrity of the Member State. -/
  | territorialDefence
  /-- Art. 2(1): international peace keeping or support operations. -/
  | peaceOperation
  /-- Art. 2(1): other military purposes, like protecting EU nationals from unrest. -/
  | otherMilitary
  /-- Not a purpose of Art. 2(1): civil or other non-military use (recital 3). -/
  | nonMilitary
  deriving DecidableEq, Repr

/-- Art. 2(1): the purpose is one of those listed. -/
def Purpose.military : Purpose → Bool
  | .nonMilitary => false
  | _ => true

/-- Arts. 3(1) and 3(2): where the certificate and the goods are presented. -/
inductive Presentation where
  /-- Art. 3(1): to the customs authorities of the importing Member State. -/
  | customs
  /-- Art. 3(2): to other authorities designated by the importing Member State, for reasons of
      military confidentiality. -/
  | designatedAuthority
  deriving DecidableEq, Repr

/-- Art. 3: the certificate accompanying the request for entry for free circulation. -/
structure Certificate where
  /-- Art. 3(1): Member State whose competent authority issued it. -/
  issuingState : String
  /-- Art. 3(1): issued by an authority competent under Art. 5(1). -/
  competentAuthority : Bool := true
  /-- Art. 3(1): in the form set out in Annex III. -/
  annexIIIForm : Bool := true
  /-- Art. 3(1): submitted together with the goods to which it refers. -/
  withGoods : Bool := true
  /-- Arts. 3(1) and 3(2): to whom it is presented. -/
  presentedTo : Presentation := .customs
  /-- Art. 3(3): issued and presented by data processing techniques. -/
  electronic : Bool := false
  /-- Art. 3(2): certificate number. -/
  number : Nat := 0
  /-- Art. 3(2): issuing date. -/
  issued : Date := ⟨2003, 1, 1⟩
  deriving Repr

/-- Arts. 1 to 3: an import for which the suspension (or the procedure) is claimed. -/
structure Import where
  /-- Annexes I and II: eight-digit CN code of the goods. -/
  code : Nat
  /-- Art. 2: the basis of the claim. -/
  basis : Basis
  /-- Annexes I and II, titles: the goods are weapons or military equipment (assumption). -/
  militaryEquipment : Bool := true
  /-- Art. 2(2): CN code of the Annex goods served by parts or training goods. -/
  targetCode : Nat := 0
  /-- Art. 1: imported from a third country. -/
  fromThirdCountry : Bool := true
  /-- Art. 1: who imports. -/
  importer : Actor := .military
  /-- Art. 2(1): who uses the goods. -/
  user : Actor := .military
  /-- Art. 2(1): the purpose of use. -/
  purpose : Purpose
  /-- Art. 2(3): date of release for free circulation. -/
  release : Date
  /-- Art. 3(1): Member State of release for free circulation. -/
  importingState : String
  /-- Art. 3(1): Member State for whose military forces the goods are destined. -/
  destinationState : String
  /-- Art. 3: the certificate, if any. -/
  certificate : Option Certificate
  deriving Repr

/-- Art. 2 and Annexes I and II: the goods are eligible goods for the basis claimed. -/
def Import.eligibleGoods (i : Import) : Bool :=
  match i.basis with
  | .annexI => i.militaryEquipment && listedIn i.code .I
  | .parts t | .trainingTesting t => i.militaryEquipment && listedIn i.targetCode t
  | .annexII => i.militaryEquipment && listedIn i.code .II

/-- Art. 3(1) and (2): a valid certificate from the competent authority of the Member State of
    destination, in the Annex III form, presented with the goods (to customs or, under
    Art. 3(2), to a designated authority; electronically allowed by Art. 3(3)). -/
def Import.certified (i : Import) : Bool :=
  match i.certificate with
  | none => false
  | some c => c.competentAuthority && c.annexIIIForm && c.withGoods &&
      c.issuingState == i.destinationState

/-- Arts. 1 and 2(1): the military conditions: imported from a third country by or on behalf
    of the defence authorities, used by or on behalf of the military forces for a listed
    purpose. -/
def Import.militaryUse (i : Import) : Bool :=
  i.fromThirdCountry && i.importer.eligible && i.user.eligible && i.purpose.military

/-- Art. 2(1) and (2): the basis gives a suspension (Annex II goods are already free). -/
def Basis.suspends : Basis → Bool
  | .annexII => false
  | _ => true

/-- Arts. 2(1), 2(2), 3 and 8: the CCT duties are totally suspended. -/
def Import.suspended (i : Import) : Bool :=
  applies i.release && i.basis.suspends && i.eligibleGoods && i.militaryUse && i.certified

/-- Art. 3(4): the certificate procedure of Art. 3 applies to Annex II goods. -/
def Import.annexIIProcedure (i : Import) : Bool :=
  applies i.release && i.basis == .annexII && i.eligibleGoods && i.militaryUse && i.certified

/-- Art. 3(1): the certificate may replace the customs declaration. -/
def Import.certificateReplacesDeclaration (i : Import) : Bool :=
  i.suspended || i.annexIIProcedure

/-- Art. 2(1): import duties due: nothing when suspended, otherwise the CCT duty
    (`Duty.Rates.amount`, in cents). -/
def Import.dutyDue (i : Import) (r : Duty.Rates) (t : Duty.Treatment) (q : Duty.Quantity) :
    Nat :=
  if i.suspended then 0 else r.amount t q

/-- Art. 2(1): "totally suspended": no duty is due. -/
theorem dutyDue_suspended (i : Import) (r : Duty.Rates) (t : Duty.Treatment)
    (q : Duty.Quantity) (h : i.suspended = true) : i.dutyDue r t q = 0 := by
  simp [Import.dutyDue, h]

/-- Art. 2(1): the suspension never increases the duty. -/
theorem dutyDue_le (i : Import) (r : Duty.Rates) (t : Duty.Treatment) (q : Duty.Quantity) :
    i.dutyDue r t q ≤ r.amount t q := by
  unfold Import.dutyDue
  split <;> omega

/-- Art. 2(1) and recital 3: goods for a non-military purpose pay the CCT duty. -/
theorem nonMilitary_pays (i : Import) (r : Duty.Rates) (t : Duty.Treatment)
    (q : Duty.Quantity) (h : i.purpose = .nonMilitary) : i.dutyDue r t q = r.amount t q := by
  simp [Import.dutyDue, Import.suspended, Import.militaryUse, h, Purpose.military]

/-- Art. 3(1): without a certificate there is no suspension. -/
theorem no_certificate_no_suspension (i : Import) (h : i.certificate = none) :
    i.suspended = false := by
  simp [Import.suspended, Import.certified, h]

/-- Art. 3(1): a certificate from a Member State other than the one of destination does not
    suffice. -/
theorem wrong_issuer (i : Import) (c : Certificate) (hc : i.certificate = some c)
    (h : c.issuingState ≠ i.destinationState) : i.suspended = false := by
  simp [Import.suspended, Import.certified, hc, h]

/-- Art. 8 and C-294/05: no suspension for goods released before 1 January 2003. -/
theorem before_2003 (i : Import) (h : i.release < applicationDate) : i.suspended = false := by
  have : applies i.release = false := by
    simp only [applies, decide_eq_false_iff_not]
    intro hle
    exact absurd (Nat.lt_of_lt_of_le h hle) (Nat.lt_irrefl _)
  simp [Import.suspended, this]

/-- Art. 1: goods not imported by or on behalf of the defence authorities are not suspended. -/
theorem other_importer (i : Import) (h : i.importer = .other) : i.suspended = false := by
  simp [Import.suspended, Import.militaryUse, h, Actor.eligible]

/-- Art. 3(4): Annex II goods are never "suspended", only given the procedure. -/
theorem annexII_not_suspended (i : Import) (h : i.basis = .annexII) : i.suspended = false := by
  simp [Import.suspended, h, Basis.suspends]

/-- Art. 3(4) and Art. 2(1): the procedure and the suspension are exclusive. -/
theorem procedure_exclusive (i : Import) :
    !(i.suspended && i.annexIIProcedure) = true := by
  cases hb : i.basis <;> simp [Import.suspended, Import.annexIIProcedure, hb, Basis.suspends]

/-- Art. 2(1) and Annex I: Annex I goods listed in Annex II are impossible, so the Annex II
    procedure and the Annex I suspension never concern the same code. -/
theorem annexI_code_not_procedure (i : Import) (h : listedIn i.code .I = true) :
    i.annexIIProcedure = false := by
  have h2 := not_listed_both i.code h
  cases hb : i.basis <;>
    simp [Import.annexIIProcedure, Import.eligibleGoods, hb, h2]

/-! ## End use and diversion (Arts. 2(3), 2(4) and 4) -/

/-- Art. 2(3): Annex I and Art. 2(2) goods are subject to end-use conditions; Annex II goods
    are not named. -/
def Basis.endUse : Basis → Bool
  | .annexII => false
  | _ => true

/-- Art. 2(3): customs supervision of the end use ends three years after release. -/
def supervisionEnd (release : Date) : Date := release.addMonths 36

/-- Art. 2(3): the day is within the period of customs supervision. -/
def underSupervision (i : Import) (d : Date) : Bool :=
  i.suspended && i.basis.endUse && decide (i.release ≤ d) && decide (d < supervisionEnd i.release)

/-- Arts. 2(1), 2(4) and 4: a later use of the goods. -/
inductive LaterUse where
  /-- Art. 2(1): the declared military use. -/
  | declared
  /-- Art. 2(4): use for training purposes. -/
  | training
  /-- Art. 2(4): temporary use in the customs territory by the military or other forces for
      civil purposes due to unforeseen or natural disasters. -/
  | disasterRelief
  /-- Any other use, sale or transfer (a diversion). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(4): the use does not violate the end use (literal reading: Annex I goods only;
    training is the declared use of Art. 2(2)(b) goods). -/
def tolerated (b : Basis) (u : LaterUse) : Bool :=
  match u, b with
  | .declared, _ => true
  | .training, .annexI => true
  | .training, .trainingTesting _ => true
  | .disasterRelief, .annexI => true
  | _, _ => false

/-- Art. 4: a diversion within the period of supervision must be notified to the customs
    authorities by the authority that issued the certificate or uses the goods. -/
def mustNotify (i : Import) (u : LaterUse) (d : Date) : Bool :=
  underSupervision i d && !tolerated i.basis u

/-- Art. 2(4): training with Annex I goods is never notifiable. -/
theorem training_annexI (i : Import) (d : Date) (h : i.basis = .annexI) :
    mustNotify i .training d = false := by
  simp [mustNotify, tolerated, h]

/-- Art. 2(4), literal reading: disaster relief with Art. 2(2)(a) parts is notifiable within
    supervision (counterexample to extending the tolerance). -/
theorem disaster_parts (i : Import) (d : Date) (t : Annex) (h : i.basis = .parts t)
    (hs : underSupervision i d = true) : mustNotify i .disasterRelief d = true := by
  simp [mustNotify, tolerated, h, hs]

/-- Art. 2(3): no notification duty once supervision has ended. -/
theorem no_notify_after (i : Import) (u : LaterUse) (d : Date)
    (h : supervisionEnd i.release ≤ d) : mustNotify i u d = false := by
  have : decide (d < supervisionEnd i.release) = false := by
    simp only [decide_eq_false_iff_not]
    intro hlt
    exact absurd (Nat.lt_of_lt_of_le hlt h) (Nat.lt_irrefl _)
  simp [mustNotify, underSupervision, this]

/-- Art. 2(3): Annex II goods are not under end-use supervision. -/
theorem annexII_no_supervision (i : Import) (d : Date) (h : i.basis = .annexII) :
    underSupervision i d = false := by
  simp [underSupervision, h, Basis.endUse]

/-- Art. 2(3): release precedes the end of supervision. -/
theorem release_le_supervisionEnd {r : Date} (hr : r.Valid) : r ≤ supervisionEnd r :=
  Date.toDays_le_addMonths hr 36

/-! ## Reports under Art. 3(2) -/

/-- Art. 3(2): deadline of the summary report covering an import released on `d`: imports from
    January to June go into the report due before 31 July of the same year, imports from July
    to December into the report due before 31 January of the following year. -/
def reportDeadline (d : Date) : Date :=
  if d.month ≤ 6 then ⟨d.year, 7, 31⟩ else ⟨d.year + 1, 1, 31⟩

/-- Art. 3(2): the report due on `deadline` covers the six months immediately preceding the
    month of submission. -/
def coveredByReport (deadline d : Date) : Bool :=
  if deadline.month == 7 then d.year == deadline.year && 1 ≤ d.month && d.month ≤ 6
  else d.year + 1 == deadline.year && 7 ≤ d.month && d.month ≤ 12

/-- Art. 3(2): every import is covered by the report of `reportDeadline`. -/
theorem covered_by_own_report (d : Date) (h1 : 1 ≤ d.month) (h2 : d.month ≤ 12) :
    coveredByReport (reportDeadline d) d = true := by
  unfold coveredByReport reportDeadline
  by_cases hm : d.month ≤ 6 <;> simp [hm] <;> omega

/-- Art. 3(2): the report is due after the import (comparing calendar keys). -/
theorem import_before_report (d : Date) (h2 : d.month ≤ 12) (hd : d.day ≤ 31) :
    d.key < (reportDeadline d).key := by
  unfold reportDeadline Date.key
  by_cases hm : d.month ≤ 6 <;> simp [hm] <;> omega

/-- Art. 3(2): the contents of a summary report line. -/
structure ReportLine where
  /-- Art. 3(2): certificate number. -/
  certificateNumber : Nat
  /-- Art. 3(2): issuing date of the certificate. -/
  issued : Date
  /-- Art. 3(2): date of importation. -/
  imported : Date
  /-- Art. 3(2): total value, in cents. -/
  valueCents : Nat
  /-- Art. 3(2): gross weight, in kg. -/
  grossKg : Nat
  deriving Repr

/-- Art. 3(2): a report is owed for imports presented to designated authorities. -/
def reportOwed (i : Import) : Bool :=
  match i.certificate with
  | some c => c.presentedTo == .designatedAuthority
  | none => false

/-- Art. 3(2): the report is sent in time ("before" the deadline). -/
def reportTimely (deadline sent : Date) : Bool := decide (sent < deadline)

/-! ## Copies and records (Art. 5) -/

/-- Art. 5(2): forwarding of a copy of the certificate. -/
inductive Forwarding where
  /-- Same Member State: no forwarding. -/
  | none
  /-- Art. 5(2), first subparagraph: customs of the importing Member State to the customs
      administration of the issuing Member State. -/
  | customsToCustoms
  /-- Art. 5(2), second subparagraph: the designated authorities directly to the issuing
      authority. -/
  | directToIssuer
  deriving DecidableEq, Repr

/-- Art. 5(2): which forwarding of a copy of the certificate is required. -/
def forwarding (i : Import) : Forwarding :=
  match i.certificate with
  | none => .none
  | some c =>
    if c.issuingState == i.importingState then .none
    else match c.presentedTo with
      | .customs => .customsToCustoms
      | .designatedAuthority => .directToIssuer

/-- Art. 5(2): no forwarding when importing and issuing Member State coincide. -/
theorem forwarding_same_state (i : Import) (c : Certificate) (hc : i.certificate = some c)
    (h : c.issuingState = i.importingState) : forwarding i = .none := by
  simp [forwarding, hc, h]

/-- Art. 5(3): end of the retention period: three years after the expiry of supervision. -/
def retentionEnd (release : Date) : Date := (supervisionEnd release).addMonths 36

/-- Arts. 2(3) and 5(3): release, end of supervision and end of retention are in order. -/
theorem retention_order {r : Date} (hr : r.Valid) :
    r ≤ supervisionEnd r ∧ supervisionEnd r ≤ retentionEnd r :=
  ⟨release_le_supervisionEnd hr,
   Date.toDays_le_addMonths (Date.addMonths_valid hr 36) 36⟩

/-- Art. 5(1): what each Member State communicates to the Commission (Boolean inputs). -/
structure Communication where
  /-- Art. 5(1): names of the authorities competent to issue the certificate. -/
  issuingAuthorities : Bool
  /-- Art. 5(1): specimen of the stamp used by them. -/
  stampSpecimen : Bool
  /-- Art. 5(1): authority that can release the goods in the cases of Art. 3(2). -/
  releasingAuthority : Bool
  deriving Repr

/-- Art. 5(1): the communication is complete. -/
def Communication.complete (c : Communication) : Bool :=
  c.issuingAuthorities && c.stampSpecimen && c.releasingAuthority

/-- Art. 6: the Commission informs the Member States of a request to amend Annexes I or II. -/
def commissionInforms (requestLodged : Bool) : Bool := requestLodged

/-! ## Reports to the Commission (Art. 7) -/

/-- Art. 7(1): report on administrative implementation, within six months after entry into
    force. -/
def implementationReportDeadline : Date := entryIntoForceDate.addMonths 6

/-- Art. 7(1): the deadline is 31 July 2003. -/
theorem implementationReportDeadline_eq : implementationReportDeadline = ⟨2003, 7, 31⟩ := by
  rw [implementationReportDeadline, entryIntoForceDate_eq]
  decide

/-- Art. 7(2): yearly statistics for calendar year `y` are due by 31 March of year `y + 1`. -/
def statisticsDeadline (y : Nat) : Date := (Date.mk y 12 31).addMonths 3

/-- Art. 7(2): three months after 31 December is 31 March. -/
theorem statisticsDeadline_eq (y : Nat) : statisticsDeadline y = ⟨y + 1, 3, 31⟩ := by
  simp only [statisticsDeadline, Date.addMonths]
  have h1 : (y * 12 + (12 - 1) + 3) / 12 = y + 1 := by omega
  have h2 : (y * 12 + (12 - 1) + 3) % 12 + 1 = 3 := by omega
  rw [h1, h2]
  rfl

/-- Art. 7(2): the yearly statistics. -/
structure YearlyStatistics where
  /-- Art. 7(2): total number of certificates issued. -/
  certificates : Nat
  /-- Art. 7(2): total value of goods imported, in cents. -/
  valueCents : Nat
  /-- Art. 7(2): total gross weight, in kg. -/
  grossKg : Nat
  deriving Repr

/-- Art. 7(2): statistics aggregated from the report lines of a year. -/
def YearlyStatistics.ofLines (ls : List ReportLine) : YearlyStatistics :=
  ⟨ls.length, (ls.map (·.valueCents)).foldr (· + ·) 0, (ls.map (·.grossKg)).foldr (· + ·) 0⟩

/-- Art. 7(2): the statistics are timely when sent on or before the deadline. -/
def statisticsTimely (y : Nat) (sent : Date) : Bool := decide (sent ≤ statisticsDeadline y)

/-! ## Non-vacuity -/

/-- Arts. 2(1) and 3: a witness: a German army import of an Annex I item (heading 8710, tanks)
    in 2025 with a German certificate is suspended. -/
def witness : Import :=
  { code := Nomenclature.cn 8710 0 0, basis := .annexI, purpose := .territorialDefence,
    release := ⟨2025, 3, 10⟩, importingState := "DE", destinationState := "DE",
    certificate := some { issuingState := "DE" } }

/-- Arts. 2(1) and 3: the witness is suspended. -/
theorem witness_suspended : witness.suspended = true := by decide

end EuLaw.Customs.WeaponsDutySuspension
