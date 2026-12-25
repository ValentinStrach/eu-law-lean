import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Trade.CyprusOriginRules

/-!
# EEC-Cyprus origin rules adapted to the harmonized system: Council Regulation (EEC)
No 4264/88 applying Association Council Decision No 1/88

Source: Council Regulation (EEC) No 4264/88 of 13 December 1988 on the application of
Decision No 1/88 of the EEC-Cyprus Association Council amending, as a consequence of the
introduction of the harmonized system, the Protocol concerning the definition of the concept
of 'originating products' and methods of administrative cooperation, OJ L 378, 31.12.1988,
p. 1, ELI <http://data.europa.eu/eli/reg/1988/4264/oj>, CELEX 31988R4264.

## Version used

The original OJ text (CELEX 31988R4264), read on EUR-Lex on 25 December 2026. EUR-Lex lists
no consolidated version and flags the act "In force". The attached Decision No 1/88 of
21 November 1988, its Joint Declaration and its Annexes I to III are part of that text.

## Checked figures and rules

* Regulation, Art. 1: Decision No 1/88 applies in the Community; its text is attached.
* Regulation, Art. 2: entry into force on the day following publication (OJ of 31 December
  1988, so 1 January 1989); application from 1 January 1989.
* Decision, Art. 1: in the last subparagraph of Art. 1 of Protocol 2 "in List C in Annex IV"
  becomes "in Annex II" (the temporarily excluded products).
* Decision, Art. 2 (new Art. 3 of the Protocol): chapters and four digit headings of the
  harmonized system (HS); the change of heading rule (para. 2); the Annex III list rule
  replacing it (para. 3); the eight insufficient operations (a) to (h) (para. 4).
* Decision, Art. 3 (new Art. 4): "value" is the customs value at import, else the first
  ascertainable price; "ex works price" is net of internal taxes repaid on export.
* Decision, Art. 4: in Art. 6(2) "Article 3 (3)" becomes "Article 3 (4)" and "Brussels
  Nomenclature" becomes "harmonized system"; new Art. 6(4): sets originate when all components
  originate, or when the non-originating articles are worth at most 15 % of the ex works price.
* Decision, Art. 5: new Annexes I, II, III replace Annexes I to IV; Annexes V and VI become
  IV and V.
* Decision, Art. 6: exports before 1 January 1988 with EUR 1 or EUR 2 originate under the
  rules in force on 1 January 1988; earlier certificates accepted up to and including 31 May
  1988; Arts. 19 and 20 of the Protocol (retrospective and duplicate certificates) for goods
  exported before 1 January 1988.
* Decision, Art. 7: Decision No 1/79 is replaced. Art. 8: application from 1 January 1989.
* Joint Declaration: requests up to and including 31 December 1990; decision within three
  months of the request; reimbursement of duties on products imported after 1 January 1989.
* Annex I, Note 4: the vessel tests, 50 % ownership and 75 % of the crew; Note 2: returned
  goods; Note 7: ex works price and customs value (Brussels Convention of 15 December 1950).
* Annex II: seven entries in HS chapters 27, 29, 34 and 38, all "ex" entries.
* Annex III, Introductory Notes 3.5, 4.4, 6.1 to 6.4 and 7.1: insufficient processing beats
  the list rule; several percentages are not added; textile tolerances of 10 %, 20 % and 30 %;
  trimmings up to 10 % by weight; list rule for HS 8407, 8408 and 8409: 40 % of the ex works
  price.

## Assumptions

* Amounts are in cents, weights in grams, percentages whole numbers; "does not exceed" is `≤`.
* An HS heading is a four digit number; its chapter is the heading divided by 100.
* The list rule of Annex III is given as a Boolean outcome per product (the list itself, about
  500 entries, is data not reproduced), except the 40 % entries for engines.
* A working consisting only of operations (a) to (f) and (h), alone or combined (point (g)),
  is insufficient; an empty working is also insufficient. Simple mixing (point (e)) is
  insufficient only where one or more components are not originating, as the text says.
* Decision Art. 6 refers to 1 January 1988 (the HS start date) and to 31 May 1988, though the
  Decision was adopted on 21 November 1988 and applies from 1 January 1989: the dates are
  modelled as printed and the anomaly is proved.
* "Imported after 1 January 1989" in the Joint Declaration is read strictly.
* Spent: Cyprus joined the Union on 1 May 2004, so trade between Cyprus and the other Member
  States has no longer needed the Association origin Protocol since then. EUR-Lex still flags
  the act in force; it is modelled as written, and `spentFrom` records the accession date.

Not modelled: the full list of Annex III (only the engine entries), the Introductory Notes 1,
2, 3.1 to 3.4, 4.1 to 4.3 and 5 beyond what the predicates encode, Annex I Notes 1, 3, 5, 6,
and the Protocol articles not amended by the Decision.
-/

namespace EuLaw.ExternalRelations.CyprusOriginHarmonizedSystem

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Regulation, Arts. 1 and 2; Decision, Art. 8) -/

/-- Decision No 1/88 adopted by the Association Council on 21 November 1988 (Decision,
    final formula). -/
def decisionAdopted : Date := ⟨1988, 11, 21⟩

/-- The Regulation adopted on 13 December 1988 (Regulation, final formula). -/
def regulationAdopted : Date := ⟨1988, 12, 13⟩

/-- Publication in OJ L 378 of 31 December 1988 (Regulation, Art. 2). -/
def publication : Date := ⟨1988, 12, 31⟩

/-- Regulation, Art. 2, first paragraph: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publication (some .dayFollowing)

/-- Regulation, Art. 2, second paragraph, and Decision, Art. 8: application from
    1 January 1989. -/
def applicationDate : Date := ⟨1989, 1, 1⟩

/-- Regulation, Art. 2: the day following 31 December 1988 is 1 January 1989. -/
theorem entry_eq : entryDate = ⟨1989, 1, 1⟩ := by decide

/-- Regulation, Art. 2: entry into force and application coincide, no retroactivity. -/
theorem entry_eq_application : entryDate = applicationDate := by decide

/-- Decision, Art. 8 and Regulation, Art. 2: the Decision was adopted before the Regulation,
    which was adopted before publication. -/
theorem dates_ordered : decisionAdopted < regulationAdopted ∧ regulationAdopted < publication :=
  ⟨by decide, by decide⟩

/-- Regulation, Art. 1: the Decision applies in the Community from the application date. -/
def decisionAppliesInCommunity (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Regulation, Art. 1: not yet on the day of publication. -/
theorem not_on_publication : decisionAppliesInCommunity publication = false := by decide

/-- Cyprus joined the Union on 1 May 2004 (Act of Accession 2003): since then the Association
    origin rules no longer govern trade between Cyprus and the other Member States. This is an
    assumption recorded in the module docstring, not a rule of the act. -/
def spentFrom : Date := ⟨2004, 5, 1⟩

/-- Whether the Decision still served a purpose: applicable and before accession. -/
def operative (d : Date) : Bool := decisionAppliesInCommunity d && decide (d < spentFrom)

/-- The operative period lasted from 1 January 1989 to 30 April 2004. -/
theorem operative_bounds :
    operative ⟨1989, 1, 1⟩ = true ∧ operative ⟨2004, 4, 30⟩ = true ∧
      operative ⟨2004, 5, 1⟩ = false := by decide

/-! ## Decision, Art. 1: the exclusion annex -/

/-- Decision, Art. 1: the reference in the last subparagraph of Art. 1 of Protocol 2 before
    the amendment. -/
def exclusionRefBefore : String := "in List C in Annex IV"

/-- Decision, Art. 1: the reference after the amendment. -/
def exclusionRefAfter : String := "in Annex II"

/-- An entry of Annex II, products temporarily excluded from the Protocol (Decision, Art. 1
    and Annex II): a range of HS headings, each entry being an "ex" entry. -/
structure ExclusionEntry where
  /-- First heading of the entry. -/
  fromHeading : Nat
  /-- Last heading of the entry (equal to the first for a single heading). -/
  toHeading : Nat
  deriving DecidableEq, Repr

/-- Annex II: ex 2707, ex 2709 to 2715, ex 2901, ex 2902, ex 3403, ex 3404, ex 3811. -/
def annexII : List ExclusionEntry :=
  [⟨2707, 2707⟩, ⟨2709, 2715⟩, ⟨2901, 2901⟩, ⟨2902, 2902⟩,
   ⟨3403, 3403⟩, ⟨3404, 3404⟩, ⟨3811, 3811⟩]

/-- Annex II has seven entries. -/
theorem annexII_count : annexII.length = 7 := rfl

/-- Decision, Art. 2 (new Art. 3(1)): the chapter of a four digit heading. -/
def chapterOf (heading : Nat) : Nat := heading / 100

/-- Annex II: every entry lies in HS chapter 27, 29, 34 or 38 (fuels, oils, waxes,
    lubricating additives). -/
theorem annexII_chapters :
    annexII.all (fun e => [27, 29, 34, 38].contains (chapterOf e.fromHeading) &&
      chapterOf e.fromHeading == chapterOf e.toHeading) = true := by decide

/-- Decision, Art. 1 and Annex II: a product is temporarily excluded when its heading falls in
    an entry and, all entries being "ex" entries, it matches the description given there. -/
def temporarilyExcluded (heading : Nat) (matchesDescription : Bool) : Bool :=
  matchesDescription && annexII.any (fun e => e.fromHeading ≤ heading && heading ≤ e.toHeading)

/-- Annex II: crude oil of heading 2709 used as fuel is excluded; a product of 2709 outside the
    description is not, the entry being an "ex" entry. -/
theorem crude_oil : temporarilyExcluded 2709 true = true ∧
    temporarilyExcluded 2709 false = false := by decide

/-- Annex II: heading 2708 (pitch) lies between two entries and is not excluded. -/
theorem pitch_not_excluded : temporarilyExcluded 2708 true = false := by decide

/-- Decision, Art. 1, read with new Art. 33(5) of the Protocol (Decision No 3/90, modelled in
    `Trade.CyprusOriginRules`): the Annex II created here is the one whose products are
    reached by administrative cooperation only. -/
theorem annexII_cooperation_only :
    EuLaw.Trade.CyprusOriginRules.protocolApplies (temporarilyExcluded 2710 true) false = false :=
  by decide

/-! ## Decision, Art. 2: new Art. 3 of the Protocol -/

/-- New Art. 3(4): the operations always insufficient, points (a) to (f) and (h); point (g),
    the combination, follows from `insufficientWorking`. -/
inductive Operation where
  /-- Point (a): preservation during transport and storage. -/
  | preservation
  /-- Point (b): removal of dust, sifting, sorting, classifying, matching, washing, painting,
      cutting up. -/
  | simpleOperation
  /-- Point (c)(i): changes of packaging, breaking up and assembly of consignments. -/
  | packagingChange
  /-- Point (c)(ii): simple placing in bottles, bags, boxes and other simple packaging. -/
  | simplePackaging
  /-- Point (d): affixing marks, labels or like distinguishing signs. -/
  | marking
  /-- Point (e): simple mixing; the flag says whether every component is originating. -/
  | simpleMixing (allComponentsOriginating : Bool)
  /-- Point (f): simple assembly of parts into a complete article. -/
  | simpleAssembly
  /-- Point (h): slaughter of animals. -/
  | slaughter
  /-- Any other working or processing, outside the list of Art. 3(4). -/
  | other
  deriving DecidableEq, Repr

/-- New Art. 3(4): whether one operation is listed as insufficient. Point (e) applies only
    where one or more components of the mixture are not originating. -/
def Operation.listed : Operation → Bool
  | .simpleMixing allOrig => !allOrig
  | .other => false
  | _ => true

/-- New Art. 3(4)(g): a working made only of listed operations, alone or combined, is
    insufficient "whether or not there is a change of heading". -/
def insufficientWorking (ops : List Operation) : Bool := ops.all Operation.listed

/-- New Art. 3(4)(g): combining operations (a) to (f) never makes them sufficient. -/
theorem combination_insufficient :
    insufficientWorking [.preservation, .simplePackaging, .marking, .simpleAssembly] = true :=
  by decide

/-- New Art. 3(4)(e): mixing only originating components is not caught by point (e). -/
theorem mixing_originating_not_listed :
    insufficientWorking [.simpleMixing true] = false := by decide

/-- New Art. 3(4): one operation outside the list makes the working not merely insufficient. -/
theorem other_operation (ops : List Operation) :
    insufficientWorking (.other :: ops) = false := by
  simp [insufficientWorking, Operation.listed]

/-- New Art. 3(2): the change of heading rule: the product is classified in a heading different
    from those of all the non-originating materials. -/
def changeOfHeading (productHeading : Nat) (nonOrigHeadings : List Nat) : Bool :=
  nonOrigHeadings.all (· != productHeading)

/-- A manufacture of a product from non-originating materials (new Art. 3). -/
structure Manufacture where
  /-- New Art. 3(1): the four digit HS heading of the product obtained. -/
  productHeading : Nat
  /-- New Art. 3(2): the headings of the non-originating materials used. -/
  nonOrigHeadings : List Nat
  /-- New Art. 3(3): the outcome of the column 3 condition when the product is in the
      Annex III list, `none` when it is not. -/
  listRule : Option Bool := none
  /-- New Art. 3(4): the operations carried out. -/
  operations : List Operation
  deriving DecidableEq, Repr

/-- New Art. 3(2) to (4), with Annex III Introductory Note 3.5: sufficiently worked when the
    list rule (para. 3) or else the change of heading (para. 2) is met, and the working is not
    insufficient within para. 4. -/
def sufficientlyWorked (m : Manufacture) : Bool :=
  !insufficientWorking m.operations &&
    (match m.listRule with
      | some ok => ok
      | none => changeOfHeading m.productHeading m.nonOrigHeadings)

/-- New Art. 3(4) and Introductory Note 3.5: insufficient working defeats origin even with a
    change of heading. -/
theorem insufficient_defeats (m : Manufacture) (h : insufficientWorking m.operations = true) :
    sufficientlyWorked m = false := by
  simp [sufficientlyWorked, h]

/-- New Art. 3(3): for a listed product the list rule replaces the change of heading, so a
    change of heading does not help when the list rule fails. -/
theorem list_rule_replaces (h : Nat) (mats : List Nat) (ops : List Operation) :
    sufficientlyWorked ⟨h, mats, some false, ops⟩ = false := by
  simp [sufficientlyWorked]

/-- New Art. 3(2): materials of the same heading as the product block origin under the change of
    heading rule. -/
theorem same_heading_blocks (h : Nat) (mats : List Nat) (ops : List Operation) :
    sufficientlyWorked ⟨h, h :: mats, none, ops⟩ = false := by
  simp [sufficientlyWorked, changeOfHeading]

/-! ## Decision, Art. 3: new Art. 4 of the Protocol (value and ex works price) -/

/-- New Art. 4(1): the value of non-originating materials: the customs value at import or, if
    not known and not ascertainable, the first ascertainable price paid in the territory. -/
def materialValue (customsValue : Option Nat) (firstAscertainablePrice : Nat) : Nat :=
  customsValue.getD firstAscertainablePrice

/-- New Art. 4(1): the customs value, when known, prevails. -/
theorem customs_value_first (v p : Nat) : materialValue (some v) p = v := rfl

/-- New Art. 4(2): the ex works price minus internal taxes repaid or repayable on export. -/
def exWorksPrice (price repayableTaxes : Nat) : Nat := price - repayableTaxes

/-- A value is within `pct` per cent of the ex works price ("does not exceed"). -/
def withinPercent (value exWorks pct : Nat) : Bool := value * 100 ≤ pct * exWorks

/-- Annex III list, HS 8407, 8408 and 8409: the value of all materials used does not exceed
    40 % of the ex works price. -/
def engineHeadings : List Nat := [8407, 8408, 8409]

/-- Annex III list, HS 8407 to 8409: the 40 % rule. -/
def engineRule (materialsValue exWorks : Nat) : Bool := withinPercent materialsValue exWorks 40

/-- Annex III, HS 8407: exactly 40 % passes, one cent more fails. -/
theorem engine_boundary : engineRule 400000 1000000 = true ∧
    engineRule 400001 1000000 = false := by decide

/-- Annex III, Introductory Note 4.4: with several percentages, the total value of the
    non-originating materials may not exceed the highest, and each individual percentage holds
    for its materials; percentages are never added. Each pair is (value, percentage). -/
def severalPercentages (exWorks : Nat) (parts : List (Nat × Nat)) : Bool :=
  let highest := parts.foldl (fun acc p => max acc p.2) 0
  let total := parts.foldl (fun acc p => acc + p.1) 0
  withinPercent total exWorks highest && parts.all (fun p => withinPercent p.1 exWorks p.2)

/-- Note 4.4: 30 % plus 15 % of materials under limits of 40 % and 20 % fails, the total of
    45 % exceeding the highest limit although each part respects its own. -/
theorem not_added : severalPercentages 1000 [(300, 40), (150, 20)] = false := by decide

/-! ## Decision, Art. 4: Art. 6 of the Protocol -/

/-- Decision, Art. 4(1): the cross-reference and nomenclature in Art. 6(2), before and after. -/
def art6Replacements : List (String × String) :=
  [("Article 3 (3)", "Article 3 (4)"), ("Brussels Nomenclature", "harmonized system")]

/-- New Art. 6(4): a set within General Rule 3 of the HS; values in cents. -/
structure GoodsSet where
  /-- Whether every component article is originating. -/
  allOriginating : Bool
  /-- Value of the non-originating articles. -/
  nonOrigValue : Nat
  /-- Ex works price of the set. -/
  exWorks : Nat
  deriving DecidableEq, Repr

/-- New Art. 6(4): a set originates when all components originate or, mixed, when the
    non-originating articles do not exceed 15 % of its ex works price. -/
def setOriginates (s : GoodsSet) : Bool :=
  s.allOriginating || withinPercent s.nonOrigValue s.exWorks 15

/-- New Art. 6(4), second subparagraph: 15 % passes, a cent more fails. -/
theorem set_boundary : setOriginates ⟨false, 1500, 10000⟩ = true ∧
    setOriginates ⟨false, 1501, 10000⟩ = false := by decide

/-- New Art. 6(4): the tolerance is monotone, a cheaper non-originating part never hurts. -/
theorem set_monotone (a b e : Nat) (hab : a ≤ b) (h : setOriginates ⟨false, b, e⟩ = true) :
    setOriginates ⟨false, a, e⟩ = true := by
  simp [setOriginates, withinPercent] at *
  have : a * 100 ≤ b * 100 := Nat.mul_le_mul_right 100 hab
  omega

/-! ## Decision, Art. 5: annexes -/

/-- Decision, Art. 5: the fate of an old annex of Protocol 2: Annexes I to IV are replaced
    (`none`), V and VI become IV and V. -/
def oldAnnexBecomes : Nat → Option Nat
  | 5 => some 4
  | 6 => some 5
  | _ => none

/-- Decision, Art. 5(1): the new annexes I, II and III; four old annexes give way to three. -/
def newAnnexes : List Nat := [1, 2, 3]

/-- Decision, Art. 5: after the change the Protocol has five annexes, numbered 1 to 5. -/
theorem five_annexes :
    newAnnexes ++ ([5, 6].filterMap oldAnnexBecomes) = [1, 2, 3, 4, 5] := by decide

/-! ## Decision, Art. 6: transitional rules -/

/-- Decision, Art. 6: the HS reference date, 1 January 1988. -/
def hsDate : Date := ⟨1988, 1, 1⟩

/-- Decision, Art. 6(2): the last day of acceptance, 31 May 1988 inclusive. -/
def acceptanceEnd : Date := ⟨1988, 5, 31⟩

/-- Decision, Art. 6(1): goods exported before 1 January 1988 with a EUR 1 or EUR 2 are
    considered originating under the rules in force on 1 January 1988. -/
def underRulesOf1Jan1988 (exported : Date) (eur1OrEur2 : Bool) : Bool :=
  eur1OrEur2 && decide (exported < hsDate)

/-- Decision, Art. 6(2): a certificate issued before 1 January 1988 under the earlier rules is
    accepted up to and including 31 May 1988. -/
def oldCertificateAccepted (issued presented : Date) : Bool :=
  decide (issued < hsDate) && decide (presented ≤ acceptanceEnd)

/-- Decision, Art. 6(2): accepted on 31 May 1988, refused on 1 June 1988. -/
theorem acceptance_boundary :
    oldCertificateAccepted ⟨1987, 12, 20⟩ ⟨1988, 5, 31⟩ = true ∧
      oldCertificateAccepted ⟨1987, 12, 20⟩ ⟨1988, 6, 1⟩ = false := by decide

/-- Decision, Art. 6(3): Arts. 19 and 20 of the Protocol (retrospective and duplicate
    certificates) apply, under the earlier rules, to goods exported before 1 January 1988. -/
def retroOrDuplicateUnderOldRules (exported : Date) : Bool := decide (exported < hsDate)

/-- Decision, Arts. 6 and 8: the acceptance window had closed before the Decision was adopted
    and before it applied: the transitional dates, written for 1988, are spent on arrival. -/
theorem transitional_spent_on_arrival :
    acceptanceEnd < decisionAdopted ∧ acceptanceEnd < applicationDate :=
  ⟨by decide, by decide⟩

/-! ## Decision, Art. 7 -/

/-- Decision, Art. 7: the Decision replaced. -/
def replacedDecision : String := "Decision No 1/79"

/-! ## Joint Declaration on the review of the changes -/

/-- Joint Declaration: last day for a request, 31 December 1990 inclusive. -/
def reviewRequestEnd : Date := ⟨1990, 12, 31⟩

/-- Joint Declaration: a request for review is timely up to and including 31 December 1990. -/
def requestTimely (d : Date) : Bool := decide (d ≤ reviewRequestEnd)

/-- Joint Declaration: the Association Council decides within three months of the request. -/
def reviewDecisionDeadline (request : Date) : Date := request.addMonths 3

/-- Joint Declaration: a request on the last day must be decided by 31 March 1991. -/
theorem last_request_deadline : reviewDecisionDeadline reviewRequestEnd = ⟨1991, 3, 31⟩ := by
  decide

/-- Joint Declaration: duties improperly levied may be reimbursed on products imported after
    1 January 1989, if the rule is restored (read strictly). -/
def reimbursable (restored : Bool) (imported : Date) : Bool :=
  restored && decide (applicationDate < imported)

/-! ## Annex I: explanatory notes -/

/-- Annex I, Note 4 (Art. 2(f) of the Protocol): a vessel. -/
structure Vessel where
  /-- Registered or recorded in a Member State or in Cyprus. -/
  registered : Bool
  /-- Sails under the flag of a Member State or of Cyprus. -/
  flag : Bool
  /-- Percentage owned by nationals of the Member States and Cyprus. -/
  ownedByNationalsPct : Nat
  /-- Owned by a company meeting the head office, management, board and capital tests. -/
  qualifyingCompany : Bool
  /-- The captain and officers are all nationals. -/
  officersNationals : Bool
  /-- Crew members who are nationals. -/
  crewNationals : Nat
  /-- Total crew. -/
  crewTotal : Nat
  deriving DecidableEq, Repr

/-- Annex I, Note 4: "their vessels": registered, flagged, at least 50 % owned by nationals or
    owned by a qualifying company, all officers nationals, at least 75 % of the crew
    nationals. -/
def ourVessel (v : Vessel) : Bool :=
  v.registered && v.flag && (decide (50 ≤ v.ownedByNationalsPct) || v.qualifyingCompany) &&
    v.officersNationals && decide (v.crewTotal * 75 ≤ v.crewNationals * 100)

/-- Annex I, Note 4: the crew test is a threshold, at least 75 %. -/
theorem crew_threshold :
    ourVessel ⟨true, true, 60, false, true, 15, 20⟩ = true ∧
      ourVessel ⟨true, true, 60, false, true, 14, 20⟩ = false := by decide

/-- Annex I, Note 2: returned originating goods keep their status only if they are the same
    goods and underwent only operations needed to preserve them. -/
def returnedStillOriginating (sameGoods onlyPreservation : Bool) : Bool :=
  sameGoods && onlyPreservation

/-! ## Annex III: textile tolerances (Introductory Notes 6 and 7) -/

/-- Annex III, Introductory Note 6: the special textile materials. -/
inductive TextileCase where
  /-- Note 6.1: the general case. -/
  | general
  /-- Note 6.3: yarn of polyurethane segmented with flexible segments of polyether. -/
  | polyurethaneYarn
  /-- Note 6.4: strip with an aluminium or plastic core, width not exceeding 5 mm. -/
  | aluminiumStrip
  deriving DecidableEq, Repr

/-- Annex III, Notes 6.1, 6.3 and 6.4: the tolerance in per cent of weight. -/
def tolerancePct : TextileCase → Nat
  | .general => 10
  | .polyurethaneYarn => 20
  | .aluminiumStrip => 30

/-- Annex III, Notes 6.1 and 6.2: non-conforming basic textile materials may be disregarded
    within the tolerance, only for products of two or more basic textile materials. -/
def textileToleranceMet (c : TextileCase) (basicMaterials nonConformingWeight totalWeight : Nat) :
    Bool :=
  decide (2 ≤ basicMaterials) &&
    decide (nonConformingWeight * 100 ≤ tolerancePct c * totalWeight)

/-- Note 6.2: a product of a single basic textile material gets no tolerance. -/
theorem single_material_no_tolerance (c : TextileCase) (n t : Nat) :
    textileToleranceMet c 1 n t = false := by
  simp [textileToleranceMet]

/-- Notes 6.1, 6.3, 6.4: the special tolerances are wider than the general one. -/
theorem special_wider : tolerancePct .general < tolerancePct .polyurethaneYarn ∧
    tolerancePct .polyurethaneYarn < tolerancePct .aluminiumStrip := by decide

/-- Annex III, Note 7.1: non-conforming textile trimmings and accessories up to 10 % of the
    total weight of the textile materials; linings and interlinings do not count as
    trimmings. -/
def trimmingsAllowed (isLiningOrInterlining : Bool) (trimWeight totalWeight : Nat) : Bool :=
  !isLiningOrInterlining && decide (trimWeight * 100 ≤ 10 * totalWeight)

end EuLaw.ExternalRelations.CyprusOriginHarmonizedSystem
