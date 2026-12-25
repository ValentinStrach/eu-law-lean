import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Customs.CommonTransit1988

/-!
# Application of the EEC-EFTA Joint Committee Decisions No 1/89 "Simplification of
formalities" and "Common transit": Council Regulation (EEC) No 2011/89

Council Regulation (EEC) No 2011/89 of 19 June 1989 concerning the application of Decision
No 1/89 of the EEC-EFTA Joint Committee "Simplification of formalities" amending Annex II to the
Convention on the simplification of formalities in trade in goods and the application of
Decision No 1/89 of the EEC-EFTA Joint Committee "Common Transit" amending Appendices I, II and
III to the Convention of 20 May 1987 on a common transit procedure, OJ L 200, 13.7.1989,
pp. 1 to 2, ELI <http://data.europa.eu/eli/reg/1989/2011/oj>, CELEX 31989R2011.

## Version used

The original text (31989R2011), read on EUR-Lex on 24 December 2026. EUR-Lex lists no
consolidated version and marks the act "In force". The Regulation has three articles; the
substance is in the two Joint Committee Decisions attached to it, which are modelled here as far
as the EUR-Lex text gives their operative rules.

## Checked figures and rules

* Recitals: both Conventions (simplification of formalities, OJ L 134, 22.5.1987, p. 2; common
  transit, OJ L 226, 13.8.1987, p. 1) were concluded between the EEC, Austria, Finland, Iceland,
  Norway, Sweden and Switzerland. The Joint Committees act under Art. 11(3) and Art. 15(3) of the
  respective Conventions.
* Art. 1: Decision 1/89 "Simplification of formalities" (SF) of 3 May 1989 applies in the
  Community. Art. 2: Decision 1/89 "Common transit" (CT) of 3 May 1989 applies in the Community.
  Art. 3: entry into force on the day following publication (13 July 1989), so 14 July 1989.
* SF Art. 1 and CT Art. 4(1): colour marking of the copies of the forms: copies 1, 2, 3, 5
  continuous margin red, green, yellow, blue; copies 4, 6, 7, 8 broken margin blue, red, green,
  yellow; combined copies 1/6, 2/7, 3/8, 4/5 a continuous and a broken margin red, green,
  yellow, blue; width about 3 mm, broken margin of 3 mm squares separated by 3 mm.
* SF Art. 2(1) and CT Art. 4(2): box 8 (consignee) optional for export, obligatory for transit
  unless the consignee is established outside the territory of the Contracting Parties and the
  Party allows it to be left blank; no identification number at the export stage.
* SF Art. 2(2), CT Art. 4(3) and (5): box 31 (packages and description).
* CT Art. 4(4) and (6): box 35, total gross mass in the first box 35 only.
* SF Art. 3 and CT Art. 5: old forms usable until stocks are exhausted and at the latest until
  31 December 1991.
* SF Art. 4: in force 1 July 1989, SF Art. 2 from 1 October 1989. CT Art. 6: in force 1 July
  1989, CT Arts. 1, 2(1), (2), (10), (11), (12), 3 and 4(2) to (6) from 1 October 1989.
* CT Art. 1 (Appendix I, Art. 26(4)): no change of office of destination for a T 1 document
  endorsed "Export from ... subject to restrictions" or "... subject to duty" (13 languages).
* CT Art. 2(1) and (2) (Appendix II, Arts. 8 and 8a): special loading lists.
* CT Art. 2(5) (Appendix II, Art. 45(3)): TR Transfer Note number of eight digits preceded by
  "TR".
* CT Art. 2(8) (Appendix II, Art. 61(2)): authentication by the railway authority of the last
  station, or, where the operation ends in an EFTA country that so stipulates, by the customs
  office responsible for that station.
* CT Art. 2(10) and (11) (Appendix II, Arts. 84(2) and 85(2)): authentication of T 2 L and
  T 2 L bis documents.
* CT Art. 2(12) (Appendix II, Art. 92a): waiver of signature of T 2 L documents ("Signature
  waived", 13 languages).
* CT Art. 3, Annex C: certificate of guarantee valid in 18 countries (12 Member States and 6 EFTA
  States); Annex D: flat-rate guarantee voucher of up to ECU 7 000 for one operation.

## Assumptions

* The Community application date of each Decision rule is the later of the date given by the
  Decision and the entry into force of the Regulation (14 July 1989). The Decisions bound the
  parties from 1 July 1989; the Regulation made them part of Community law only from 14 July.
* Appendix II, Art. 8(2) waives only condition (a) of Art. 8(1) (electronic records); the
  conditions (b) and (c) on design and particulars still apply to descriptive export lists.
* The broken margin is counted from a square at the top edge, so an edge of length `L` mm holds
  `(L + 3) / 6` whole squares.
* Is the act still meaningful? Austria, Finland and Sweden joined the Union on 1 January 1995 and
  are no longer EFTA parties to the Conventions; Iceland, Norway and Switzerland remain. Both
  Conventions still exist with more parties (Liechtenstein, Turkey, the United Kingdom and
  others), but Annex II and Appendices I to III have since been replaced in full several times,
  and the transitional periods ended on 31 December 1991. The amendments applied by this
  Regulation are therefore spent in substance, although EUR-Lex still lists the Regulation as in
  force. The rules are modelled as they read in 1989; `stillEftaParty` records the change of
  membership. The later replacement of the Appendices is not modelled.

Not modelled: the layout of the Annex A to D forms beyond the guarantee countries and the
voucher amount; in Appendix II, Art. 38(3) (an Italian and Portuguese language correction), the
scope of the TR procedure in Art. 44, the box for the number of lists in Art. 45(4), Art. 61(1)
and the deletion of Art. 61(3); the box layout of Art. 85(2); and the Conventions themselves.
-/

namespace EuLaw.Customs.EFTASimplification1989

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Parties to the Conventions (recitals) -/

/-- The parties to both Conventions named in the recitals: the same seven as for the common
    transit Convention modelled in `CommonTransit1988` (recitals 1 and 4). -/
def conventionParties : List String := EuLaw.Customs.CommonTransit1988.conventionParties

/-- Seven parties (recitals 1 and 4). -/
theorem parties_count : conventionParties.length = 7 := rfl

/-- The six EFTA States parties to the Conventions in 1989 (recitals 1 and 4). -/
inductive EftaState where
  /-- The Republic of Austria. -/
  | austria
  /-- The Republic of Finland. -/
  | finland
  /-- The Republic of Iceland. -/
  | iceland
  /-- The Kingdom of Norway. -/
  | norway
  /-- The Kingdom of Sweden. -/
  | sweden
  /-- The Swiss Confederation. -/
  | switzerland
  deriving DecidableEq, Repr

/-- All six EFTA States of 1989 (recitals 1 and 4). -/
def allEftaStates : List EftaState :=
  [.austria, .finland, .iceland, .norway, .sweden, .switzerland]

/-- Six of them (recitals 1 and 4). -/
theorem efta_count : allEftaStates.length = 6 := rfl

/-- Date of accession to the Union, if any (assumption on current meaning: Austria, Finland and
    Sweden acceded on 1 January 1995). -/
def unionAccession : EftaState → Option Date
  | .austria | .finland | .sweden => some ⟨1995, 1, 1⟩
  | _ => none

/-- Whether a 1989 EFTA State is still an EFTA party, outside the Union, on date `d`
    (assumption on current meaning). -/
def stillEftaParty (s : EftaState) (d : Date) : Bool :=
  match unionAccession s with
  | some a => decide (d < a)
  | none => true

/-- On the date of this module only Iceland, Norway and Switzerland remain EFTA parties among the
    1989 EFTA States (assumption on current meaning). -/
theorem efta_today :
    allEftaStates.filter (stillEftaParty · ⟨2026, 12, 24⟩) =
      [.iceland, .norway, .switzerland] := by decide

/-- In 1989 all six were EFTA parties (recitals 1 and 4). -/
theorem efta_1989 :
    allEftaStates.filter (stillEftaParty · ⟨1989, 7, 14⟩) = allEftaStates := by decide

/-! ## The two Decisions applied (Arts. 1 and 2) -/

/-- The two Joint Committee Decisions No 1/89 applied by the Regulation. -/
inductive Decision where
  /-- Decision 1/89 "Simplification of formalities", amending Annex II to the Convention on the
      simplification of formalities in trade in goods (Art. 1). -/
  | simplification
  /-- Decision 1/89 "Common transit", amending Appendices I, II and III to the Convention of
      20 May 1987 on a common transit procedure (Art. 2). -/
  | commonTransit
  deriving DecidableEq, Repr

/-- The parts of the Convention amended by each Decision (Arts. 1 and 2). -/
def amends : Decision → List String
  | .simplification => ["Annex II"]
  | .commonTransit => ["Appendix I", "Appendix II", "Appendix III"]

/-- The Article of the Convention empowering the Joint Committee (recitals 1 and 4): Art. 11(3)
    of the simplification Convention, Art. 15(3) of the transit Convention. -/
def empoweringArticle : Decision → String
  | .simplification => "11(3)"
  | .commonTransit => "15(3)"

/-- Both Decisions were adopted at Innsbruck on 3 May 1989 (Arts. 1 and 2). -/
def decisionDate (_ : Decision) : Date := ⟨1989, 5, 3⟩

/-- Both Decisions enter into force on 1 July 1989 (SF Art. 4, CT Art. 6, first
    subparagraphs). -/
def decisionInForce (_ : Decision) : Date := ⟨1989, 7, 1⟩

/-- Arts. 1 and 2: each Decision applies in the Community. -/
def appliesInCommunity (_ : Decision) : Bool := true

/-! ## Entry into force of the Regulation (Art. 3) -/

/-- Adoption of the Regulation, Luxembourg, 19 June 1989. -/
def adoptedOn : Date := ⟨1989, 6, 19⟩

/-- Publication in OJ L 200, 13 July 1989. -/
def publishedOn : Date := ⟨1989, 7, 13⟩

/-- Art. 3: entry into force on the day following publication. -/
def inForceOn : Date := entryIntoForce publishedOn (some .dayFollowing)

/-- Art. 3: that is 14 July 1989. -/
theorem inForceOn_eq : inForceOn = ⟨1989, 7, 14⟩ := by decide

/-- Art. 3 and SF Art. 4, CT Art. 6: the Regulation entered into force after the Decisions. -/
theorem regulation_after_decisions (d : Decision) : decisionInForce d < inForceOn := by
  cases d <;> decide

/-- The later of two dates. -/
def laterOf (a b : Date) : Date := if a ≤ b then b else a

/-- Community application date of a Decision rule applicable from `d` (Arts. 1 to 3, with the
    assumption that the Regulation's entry into force is the earliest possible date). -/
def communityApplication (d : Date) : Date := laterOf d inForceOn

/-- Rules applicable from 1 July 1989 apply in the Community from 14 July 1989 (Art. 3). -/
theorem july_rules_from_regulation :
    communityApplication ⟨1989, 7, 1⟩ = ⟨1989, 7, 14⟩ := by decide

/-- Rules deferred to 1 October 1989 keep that date (SF Art. 4, CT Art. 6). -/
theorem october_rules_keep_date :
    communityApplication ⟨1989, 10, 1⟩ = ⟨1989, 10, 1⟩ := by decide

/-! ## Deferred application dates (SF Art. 4, CT Art. 6) -/

/-- Provisions of the SF Decision. -/
inductive SfProvision where
  /-- SF Art. 1: colour marking. -/
  | art1
  /-- SF Art. 2: boxes 8 and 31. -/
  | art2
  /-- SF Art. 3: old forms. -/
  | art3
  /-- SF Art. 4: entry into force. -/
  | art4
  deriving DecidableEq, Repr

/-- SF Art. 4: in force 1 July 1989; Art. 2 applies from 1 October 1989. -/
def sfApplication : SfProvision → Date
  | .art2 => ⟨1989, 10, 1⟩
  | _ => ⟨1989, 7, 1⟩

/-- Provisions of the CT Decision (points of Arts. 2 and 4 by number). -/
inductive CtProvision where
  /-- CT Art. 1: Appendix I, Art. 26(4). -/
  | art1
  /-- CT Art. 2, point `n` (1 to 12): Appendix II. -/
  | art2 (n : Nat)
  /-- CT Art. 3: Annexes A to D. -/
  | art3
  /-- CT Art. 4, point `n` (1 to 6): Appendix III. -/
  | art4 (n : Nat)
  /-- CT Art. 5: old forms. -/
  | art5
  /-- CT Art. 6: entry into force. -/
  | art6
  deriving DecidableEq, Repr

/-- CT Art. 6 second subparagraph: the provisions applying only from 1 October 1989. -/
def ctDeferred : CtProvision → Bool
  | .art1 => true
  | .art2 n => n == 1 || n == 2 || n == 10 || n == 11 || n == 12
  | .art3 => true
  | .art4 n => 2 ≤ n && n ≤ 6
  | _ => false

/-- CT Art. 6: application date of a provision. -/
def ctApplication (p : CtProvision) : Date :=
  if ctDeferred p then ⟨1989, 10, 1⟩ else ⟨1989, 7, 1⟩

/-- CT Art. 6: the colour marking (Art. 4(1)) applies from 1 July 1989, unlike the box rules. -/
theorem ct_colour_not_deferred :
    ctApplication (.art4 1) = ⟨1989, 7, 1⟩ ∧ ctApplication (.art4 2) = ⟨1989, 10, 1⟩ := by
  decide

/-- CT Art. 6: the TR Transfer Note number (Art. 2(5)) applies from 1 July 1989, the T 2 L
    authentication (Art. 2(10)) from 1 October 1989. -/
theorem ct_tr_and_t2l :
    ctApplication (.art2 5) = ⟨1989, 7, 1⟩ ∧
      ctApplication (.art2 10) = ⟨1989, 10, 1⟩ := by
  decide

/-- SF Art. 4 and CT Art. 6: every deferred date is 1 October 1989 and no rule applies before
    1 July 1989. -/
theorem ct_application_bounds (p : CtProvision) :
    (⟨1989, 7, 1⟩ : Date) ≤ ctApplication p ∧
      ctApplication p ≤ (⟨1989, 10, 1⟩ : Date) := by
  unfold ctApplication; split <;> decide

/-! ## Colour marking of copies (SF Art. 1, CT Art. 4(1)) -/

/-- Colours of the margins (SF Art. 1, CT Art. 4(1)). -/
inductive Colour where
  /-- Red. -/
  | red
  /-- Green. -/
  | green
  /-- Yellow. -/
  | yellow
  /-- Blue. -/
  | blue
  deriving DecidableEq, Repr

/-- Kind of margin at the right-hand edge (SF Art. 1, CT Art. 4(1)). -/
inductive Margin where
  /-- A continuous margin. -/
  | continuous
  /-- A broken margin of squares. -/
  | broken
  deriving DecidableEq, Repr

/-- SF Art. 1(a), CT Art. 4(1)(a): the margin of copy `n` (1 to 8) of an eight-copy set
    (Appendices 1 and 3 of Annex I to the simplification Convention, Annexes I and III to
    Appendix III to the transit Convention). -/
def eightCopyMargin : Nat → Option (Margin × Colour)
  | 1 => some (.continuous, .red)
  | 2 => some (.continuous, .green)
  | 3 => some (.continuous, .yellow)
  | 5 => some (.continuous, .blue)
  | 4 => some (.broken, .blue)
  | 6 => some (.broken, .red)
  | 7 => some (.broken, .green)
  | 8 => some (.broken, .yellow)
  | _ => none

/-- SF Art. 1(b), CT Art. 4(1)(b): the colour of combined copy `k` (1 to 4, for 1/6, 2/7, 3/8,
    4/5) of a four-copy set, which bears both a continuous and a broken margin of that colour. -/
def fourCopyColour : Nat → Option Colour
  | 1 => some .red
  | 2 => some .green
  | 3 => some .yellow
  | 4 => some .blue
  | _ => none

/-- The pairs of the eight-copy set combined on a four-copy form (SF Art. 1(b)). -/
def combinedPair : Nat → Option (Nat × Nat)
  | 1 => some (1, 6)
  | 2 => some (2, 7)
  | 3 => some (3, 8)
  | 4 => some (4, 5)
  | _ => none

/-- SF Art. 1: combined copy `k` of a four-copy form has the colour of both copies it combines,
    one bearing a continuous and the other a broken margin of that colour. -/
def combinedConsistent (k : Nat) : Bool :=
  match combinedPair k, fourCopyColour k with
  | some (a, b), some c =>
    (eightCopyMargin a == some (.continuous, c) && eightCopyMargin b == some (.broken, c)) ||
    (eightCopyMargin a == some (.broken, c) && eightCopyMargin b == some (.continuous, c))
  | _, _ => false

/-- SF Art. 1(a) and (b): the two colour schemes are consistent for all four combined copies. -/
theorem combined_consistent : [1, 2, 3, 4].all combinedConsistent = true := by decide

/-- SF Art. 1(a): exactly four copies have a continuous margin and four a broken one. -/
theorem four_and_four :
    ([1, 2, 3, 4, 5, 6, 7, 8].filter fun n =>
      (eightCopyMargin n).map (·.1) == some .continuous).length = 4 := by decide

/-- SF Art. 1, last subparagraph: margin width about 3 mm. -/
def marginWidthMm : Nat := 3

/-- SF Art. 1, last subparagraph: squares of 3 mm side. -/
def squareSideMm : Nat := 3

/-- SF Art. 1, last subparagraph: squares separated by 3 mm. -/
def squareGapMm : Nat := 3

/-- Whole squares on an edge of `lengthMm`, counted from a square at the top (assumption). -/
def squaresOnEdge (lengthMm : Nat) : Nat := (lengthMm + squareGapMm) / (squareSideMm + squareGapMm)

/-! ## Box 8, consignee (SF Art. 2(1), CT Art. 4(2)) -/

/-- Purpose of the formality for which the single document is used (SF Art. 2(1)). -/
inductive Purpose where
  /-- Export formalities. -/
  | export
  /-- Transit. -/
  | transit
  deriving DecidableEq, Repr

/-- SF Art. 2(1), CT Art. 4(2): whether box 8 must be completed. For export it is optional for
    the Contracting Parties (`partyRequiresForExport`); for transit it is obligatory, unless the
    consignee is established outside the territory of the Contracting Parties and the Party
    allows the box to be left blank. -/
def box8Required (p : Purpose) (partyRequiresForExport consigneeOutside partyAllowsBlank : Bool) :
    Bool :=
  match p with
  | .export => partyRequiresForExport
  | .transit => !(consigneeOutside && partyAllowsBlank)

/-- SF Art. 2(1): for transit, a consignee inside the territory must always be entered. -/
theorem transit_inside_required (e a : Bool) : box8Required .transit e false a = true := by
  cases a <;> rfl

/-- SF Art. 2(1): the dispensation for transit needs both an outside consignee and the Party's
    permission. -/
theorem transit_blank_iff (e o a : Bool) :
    box8Required .transit e o a = false ↔ o = true ∧ a = true := by
  cases o <;> cases a <;> simp [box8Required]

/-- SF Art. 2(1): the consignee's identification number need not be shown at the export
    stage. -/
def identificationNumberRequiredAtExport : Bool := false

/-! ## Box 31, packages and description (SF Art. 2(2), CT Art. 4(3) and (5)) -/

/-- The particulars entered in box 31 (SF Art. 2(2), CT Art. 4(3) and (5)). -/
structure Box31 where
  /-- Marks, numbers, number and kind of packages, the number of unpackaged goods, or "bulk". -/
  packagesOrBulk : Bool
  /-- The normal trade description. -/
  tradeDescription : Bool
  /-- The particulars necessary to identify the goods. -/
  identifyingParticulars : Bool
  /-- A description precise enough to allow classification. -/
  preciseForClassification : Bool
  /-- The particulars required by specific rules (excise duties, etc.). -/
  specificRuleParticulars : Bool
  /-- The identifying marks of the containers. -/
  containerMarks : Bool
  deriving DecidableEq, Repr

/-- The situation of the declaration relevant to box 31 (SF Art. 2(2)). -/
structure Box31Context where
  /-- The single document is used for export purposes (SF Art. 2(2)) or is a T 2 L document
      (CT Art. 4(5)): identifying particulars needed. -/
  identificationNeeded : Bool
  /-- Box 33 "Commodity Code" must be completed. -/
  box33Required : Bool
  /-- Specific rules require further particulars. -/
  specificRules : Bool
  /-- Containers are used. -/
  containers : Bool
  deriving DecidableEq, Repr

/-- SF Art. 2(2), CT Art. 4(3) and (5): box 31 is properly completed. -/
def box31Complete (c : Box31Context) (b : Box31) : Bool :=
  b.packagesOrBulk && b.tradeDescription &&
  (!c.identificationNeeded || b.identifyingParticulars) &&
  (!c.box33Required || b.preciseForClassification) &&
  (!c.specificRules || b.specificRuleParticulars) &&
  (!c.containers || b.containerMarks)

/-- SF Art. 2(2): "the normal trade description must be entered in all cases". -/
theorem box31_needs_description (c : Box31Context) (b : Box31) (h : box31Complete c b = true) :
    b.tradeDescription = true := by
  simp [box31Complete] at h; exact h.1.1.1.1.2

/-! ## Box 35, gross mass (CT Art. 4(4) and (6)) -/

/-- CT Art. 4(4) and (6): where the declaration or T 2 L document concerns several types of
    goods, the total gross mass (kg) goes in the first box 35 and the other boxes 35 are not
    completed. -/
def box35Entries (masses : List Nat) : List (Option Nat) :=
  match masses with
  | [] => []
  | _ :: rest => some masses.sum :: rest.map (fun _ => none)

/-- CT Art. 4(4): one box per type of goods. -/
theorem box35_length (m : List Nat) : (box35Entries m).length = m.length := by
  cases m <;> simp [box35Entries]

/-! ## Old forms (SF Art. 3, CT Art. 5) -/

/-- SF Art. 3, CT Art. 5: last day on which old forms may be used. -/
def oldFormsDeadline : Date := ⟨1991, 12, 31⟩

/-- SF Art. 3, CT Art. 5: an old form may still be used on `d` while stocks last and at the latest
    until 31 December 1991. -/
def oldFormUsable (d : Date) (stocksExhausted : Bool) : Bool :=
  !stocksExhausted && decide (d ≤ oldFormsDeadline)

/-- SF Art. 3, CT Art. 5: from 1 January 1992 no old form may be used, whatever the stocks. -/
theorem old_forms_ended (s : Bool) : oldFormUsable ⟨1992, 1, 1⟩ s = false := by
  cases s <;> decide

/-! ## Change of office of destination (CT Art. 1, Appendix I, Art. 26(4)) -/

/-- Endorsements on a T 1 document (CT Art. 1). -/
inductive Endorsement where
  /-- No endorsement. -/
  | none
  /-- "Export from ... subject to restrictions". -/
  | subjectToRestrictions
  /-- "Export from ... subject to duty". -/
  | subjectToDuty
  deriving DecidableEq, Repr

/-- CT Art. 1 (Appendix I, Art. 26(4), third subparagraph): a change of office of destination
    may be authorised only for a T 1 document bearing neither endorsement. -/
def changeOfDestinationPossible (e : Endorsement) : Bool := e == .none

/-- CT Art. 1: the languages of the endorsements (ES, DA, DE, EL, EN, FR, IT, NL, PT, FI, IS,
    NO, SV). -/
def endorsementLanguages : List String :=
  ["es", "da", "de", "el", "en", "fr", "it", "nl", "pt", "fi", "is", "no", "sv"]

/-- CT Art. 1: 13 languages, so 26 endorsements in the list. -/
theorem endorsements_count : 2 * endorsementLanguages.length = 26 := rfl

/-! ## Special loading lists (CT Art. 2(1) and (2), Appendix II, Arts. 8 and 8a) -/

/-- The firm and list asking for the Art. 8 facility (Appendix II, Art. 8). -/
structure LoadingList where
  /-- (a) produced by a firm whose records are based on an electronic or automatic
      data-processing system. -/
  edpRecords : Bool
  /-- (b) designed and completed for easy use by the customs and statistical authorities. -/
  usableByAuthorities : Bool
  /-- (c) shows for each item number, kind, marks and numbers of packages, description,
      country of dispatch/export and gross mass in kilograms. -/
  requiredParticulars : Bool
  /-- Art. 8(2): a descriptive list drawn up for dispatch/export formalities. -/
  descriptiveExportList : Bool
  deriving DecidableEq, Repr

/-- Appendix II, Art. 8(1) and (2): the customs authorities may allow the list. Art. 8(2) waives
    condition (a) for descriptive export lists (assumption: (b) and (c) still apply). -/
def specialListAllowable (l : LoadingList) : Bool :=
  (l.edpRecords || l.descriptiveExportList) && l.usableByAuthorities && l.requiredParticulars

/-- Appendix II, Art. 8(1)(c): without the required particulars no special list is allowed. -/
theorem no_particulars_no_list (l : LoadingList) (h : l.requiredParticulars = false) :
    specialListAllowable l = false := by
  simp [specialListAllowable, h]

/-- Appendix II, Art. 8a: special lists for T 1 or T 2 operations involving only one type of
    goods, for EDP firms already authorised under Art. 8 whose computer programmes need it. -/
def singleTypeListAllowable (edpRecords authorisedArt8 neededByProgrammes : Bool) : Bool :=
  edpRecords && authorisedArt8 && neededByProgrammes

/-! ## TR Transfer Note (CT Art. 2(5), Appendix II, Art. 45(3)) -/

/-- Appendix II, Art. 45(3): the number is eight digits preceded by the letters "TR". -/
def validTRNumber (s : String) : Bool :=
  let cs := s.toList
  cs.length == 10 && cs.take 2 == ['T', 'R'] && (cs.drop 2).all Char.isDigit

/-! ## Authentication at the last station (CT Art. 2(8), Appendix II, Art. 61(2)) -/

/-- The railway documents covered by Appendix II, Art. 61(2). -/
inductive RailDocument where
  /-- The International Consignment Note. -/
  | consignmentNote
  /-- The International Express Parcels Consignment Note. -/
  | expressParcelsNote
  /-- The TR Transfer Note. -/
  | trTransferNote
  deriving DecidableEq, Repr

/-- Appendix II, Art. 61(2), second subparagraph: the sheets to authenticate. -/
def sheetsToAuthenticate : RailDocument → List Nat
  | .trTransferNote => [1, 2]
  | _ => [2]

/-- Who authenticates the sheets (Appendix II, Art. 61(2)). -/
inductive Authenticator where
  /-- The railway authority responsible for the last railway station. -/
  | railwayAuthority
  /-- The customs office responsible for the last station. -/
  | customsOffice
  deriving DecidableEq, Repr

/-- Appendix II, Art. 61(2), second and third subparagraphs: the railway authority, unless the
    operation ends in an EFTA country that stipulates production at the customs office. -/
def authenticator (endsInEfta eftaStipulatesCustoms : Bool) : Authenticator :=
  if endsInEfta && eftaStipulatesCustoms then .customsOffice else .railwayAuthority

/-- Appendix II, Art. 61(2): an operation ending in the Community is always authenticated by the
    railway authority. -/
theorem community_end_railway (s : Bool) : authenticator false s = .railwayAuthority := rfl

/-- Appendix II, Art. 61(2), first subparagraph: the reference to each transit document gives
    type, office of issue, date and registration number. -/
structure TransitReference where
  /-- Type of the transit document. -/
  docType : Bool
  /-- Office of issue. -/
  officeOfIssue : Bool
  /-- Date. -/
  date : Bool
  /-- Registration number. -/
  registrationNumber : Bool
  deriving DecidableEq, Repr

/-- Appendix II, Art. 61(2), first subparagraph: the reference is complete. -/
def TransitReference.complete (r : TransitReference) : Bool :=
  r.docType && r.officeOfIssue && r.date && r.registrationNumber

/-! ## T 2 L authentication (CT Art. 2(10) and (11), Appendix II, Arts. 84(2), 85(2)) -/

/-- Appendix II, Art. 84(2)(a): the elements of the authentication of a T 2 L document. -/
structure T2LAuthentication where
  /-- Name and stamp of the customs office. -/
  officeNameAndStamp : Bool
  /-- Signature of the competent official. -/
  officialSignature : Bool
  /-- Date of authentication. -/
  date : Bool
  /-- A registration number. -/
  registrationNumber : Bool
  /-- The number of the dispatch or export declaration. -/
  declarationNumber : Bool
  /-- Made on application by the person concerned. -/
  onApplication : Bool
  deriving DecidableEq, Repr

/-- Appendix II, Art. 84(2)(a): a valid T 2 L authentication, with either a registration number
    or the declaration number. -/
def T2LAuthentication.valid (a : T2LAuthentication) : Bool :=
  a.onApplication && a.officeNameAndStamp && a.officialSignature && a.date &&
    (a.registrationNumber || a.declarationNumber)

/-- How the T 2 L number is inserted on a T 2 L bis document (Appendix II, Art. 84(2)(b)). -/
inductive BisInsertion where
  /-- By a stamp incorporating the name of the customs office of departure. -/
  | officeStamp
  /-- By hand, with the official stamp of the office (`true`) or without it (`false`). -/
  | byHand (officialStamp : Bool)
  deriving DecidableEq, Repr

/-- Appendix II, Art. 84(2)(b): a T 2 L bis document is authenticated when it shows the T 2 L
    number, inserted by stamp or by hand with the official stamp. -/
def bisValid (showsT2LNumber : Bool) : BisInsertion → Bool
  | .officeStamp => showsT2LNumber
  | .byHand s => showsT2LNumber && s

/-- Appendix II, Art. 84(2)(b): a number written by hand without the official stamp is not
    enough. -/
theorem bis_hand_needs_stamp : bisValid true (.byHand false) = false := rfl

/-! ## Waiver of signature on T 2 L documents (CT Art. 2(12), Appendix II, Art. 92a) -/

/-- Appendix II, Art. 92a(1): the customs authorities may authorise the authorised consignor not
    to sign T 2 L documents bearing the special stamp of Annex IX and drawn up by an electronic
    or automatic data-processing system, subject to a prior written undertaking acknowledging
    liability for all such documents. -/
def signatureWaiverAllowable (specialStamp edpDrawnUp priorUndertaking : Bool) : Bool :=
  specialStamp && edpDrawnUp && priorUndertaking

/-- Appendix II, Art. 92a(1): no waiver without the prior written undertaking. -/
theorem waiver_needs_undertaking (s e : Bool) : signatureWaiverAllowable s e false = false := by
  cases s <;> cases e <;> rfl

/-- Appendix II, Art. 92a(2): the English wording in the signature box. -/
def waiverWordingEn : String := "Signature waived"

/-- Appendix II, Art. 92a(2): 13 language versions of the wording. -/
def waiverWordingCount : Nat := 13

/-! ## Guarantees (CT Art. 3, Annexes C and D) -/

/-- Annex C (TC 31): the countries for which the certificate of guarantee may be valid: the 12
    Member States of 1989 and the six EFTA States. -/
def guaranteeCountries : List String :=
  ["Belgium", "Denmark", "Germany", "Greece", "Spain", "France", "Ireland", "Italy",
   "Luxembourg", "Netherlands", "Portugal", "United Kingdom",
   "Austria", "Finland", "Iceland", "Norway", "Sweden", "Switzerland"]

/-- Annex C: 18 countries, all distinct. -/
theorem guarantee_countries : guaranteeCountries.eraseDups.length = 18 := by decide

/-- Annex D (TC 32): a flat-rate guarantee voucher covers up to ECU 7 000 for one operation. -/
def voucherCapEcu : Nat := 7000

/-- Annex D: whether one voucher covers an operation of `amountEcu`. -/
def voucherCovers (amountEcu : Nat) : Bool := amountEcu ≤ voucherCapEcu

end EuLaw.Customs.EFTASimplification1989
