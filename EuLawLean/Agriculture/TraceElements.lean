import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Trace elements in fertilisers: Directive 89/530/EEC

Source: Council Directive 89/530/EEC of 18 September 1989 supplementing and amending
Directive 76/116/EEC in respect of the trace elements boron, cobalt, copper, iron,
manganese, molybdenum and zinc contained in fertilisers, OJ L 281, 23.10.1989, p. 116, CELEX
31989L0530, ELI <https://eur-lex.europa.eu/eli/dir/1989/530/oj>, consolidated version
01989L0530-19971226, retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: a fertiliser with only one trace element (boron, cobalt, copper, iron, manganese,
  molybdenum or zinc) meeting Chapter A of the Annex may be marked "EC FERTILIZER"; a
  mixture with at least two different trace elements may be so marked if it meets Chapter B.
* Art. 2: such fertilisers are packaged.
* Art. 3: the content is declared where the trace elements are added and present at least in
  the minimum quantities of Chapters C and D, and the fertiliser still meets Annex I of
  Directive 76/116/EEC; optional where they are normal ingredients of the raw materials.
* Art. 4: the compulsory markings: "EC FERTILIZER" in capitals, the type designation, the
  guaranteed content, and the chelated or complexed qualifier; the symbols are listed
  alphabetically (B, Co, Cu, Fe, Mn, Mo, Zn); trace-element content in percent by weight,
  in words and symbols, with the warning "To be used only where there is a recognized need.
  Do not exceed the appropriate dose rates."
* Art. 5: a Member State may require dose rates and conditions of use, clearly separated
  from the obligatory declarations, without impeding trade.
* Art. 6: the content is stated in the form of elements (B, Co, Cu, Fe, Mn, Mo, Zn), with
  the total content and, where its solubility is at least half of the total, the
  water-soluble content; if totally water-soluble, only that content; chelated or complexed
  content declared after the water-soluble one.
* Art. 7: the tolerance is 0,4 % in absolute terms above 2 % of content, and one fifth of the
  declared value at or below 2 %.
* Art. 8: Art. 9(1) of Directive 76/116/EEC is replaced: amendments adapting the Annexes to
  technical progress by the committee, and a fertiliser is included only if it does not
  adversely affect human or animal health or the environment and provides nutrients
  effectively.
* Art. 9: transposition within eighteen months of notification, and communication of the
  national provisions.
* Art. 10: addressed to the Member States.

Assumptions:
* Percentages are in hundredths of a percent (2 % is 200), so the 0,4 % tolerance is 40.
* The Annex chapters are Booleans ("meets Chapter A" and the like), and their tables are
  not reproduced.
* Quantities compared with the Annex minimums are in the unit of the Annex.

Not modelled: the Annex tables of Chapters A to E (minimum contents, forms, chelating agents)
beyond the order of the elements and the tolerance.
-/

namespace EuLaw.Agriculture.TraceElements

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the seven trace elements -/

/-- The trace elements of the Directive. -/
inductive TraceElement where
  | b
  | co
  | cu
  | fe
  | mn
  | mo
  | zn
  deriving DecidableEq, Repr

/-- Art. 4(b): the symbols listed alphabetically. -/
def declaredOrder : List TraceElement := [.b, .co, .cu, .fe, .mn, .mo, .zn]

/-- Art. 1: seven trace elements. -/
theorem element_count : declaredOrder.length = 7 := rfl

/-- The alphabetical rank of each symbol. -/
def symbolRank : TraceElement → Nat
  | .b => 0
  | .co => 1
  | .cu => 2
  | .fe => 3
  | .mn => 4
  | .mo => 5
  | .zn => 6

/-- Art. 4(b): the act's list is in alphabetical order. -/
theorem declared_in_order : declaredOrder.map symbolRank = [0, 1, 2, 3, 4, 5, 6] := rfl

/-- Art. 1: marking as an EC fertiliser, with Chapter A for a single element and Chapter B
    for a mixture of at least two. -/
def mayMark (elements : List TraceElement) (chapterA chapterB : Bool) : Bool :=
  (decide (elements.length = 1) && chapterA) || (decide (2 ≤ elements.length) && chapterB)

/-- Art. 1(1): one element meeting Chapter A may be marked. -/
theorem single_with_chapter_a : mayMark [.b] true false = true := rfl

/-- Art. 1(1): one element needs Chapter A, not Chapter B. -/
theorem single_needs_chapter_a : mayMark [.b] false true = false := rfl

/-- Art. 1(2): a mixture of two meeting Chapter B may be marked. -/
theorem mixture_with_chapter_b : mayMark [.cu, .zn] false true = true := rfl

/-- Art. 1(2): a mixture needs Chapter B, not Chapter A. -/
theorem mixture_needs_chapter_b : mayMark [.cu, .zn] true false = false := rfl

/-! ## Art. 2: packaging -/

/-- Art. 2: an EC fertiliser is packaged. -/
def mayMarketPackaged (packaged : Bool) : Bool := packaged

/-- Art. 2: unpackaged fertilisers may not be marketed as EC fertilisers. -/
theorem packaging_required : mayMarketPackaged false = false := rfl

/-! ## Art. 3: declaration -/

/-- Art. 3(1): the declaration is required where the elements are added and at least at the minimum
    quantity. -/
def declarationRequired (added : Bool) (quantity minimum : Nat) : Bool :=
  added && decide (minimum ≤ quantity)

/-- Art. 3(1): below the minimum, no declaration. -/
theorem below_minimum_no_declaration : declarationRequired true 9 10 = false := rfl

/-- Art. 3(1): at the minimum, the declaration. -/
theorem at_minimum_declaration : declarationRequired true 10 10 = true := rfl

/-- Art. 3(1): a non-added element is not declared. -/
theorem not_added_no_declaration : declarationRequired false 20 10 = false := rfl

/-! ## Art. 4: compulsory markings -/

/-- Art. 4: the compulsory markings (a) to (d). -/
def compulsoryMarkings : List String :=
  ["EC FERTILIZER", "designation of the type", "guaranteed content",
    "qualifier when chelated or complexed"]

/-- Art. 4: four markings. -/
theorem marking_count : compulsoryMarkings.length = 4 := rfl

/-! ## Art. 5: national indications -/

/-- Art. 5: a Member State may require dose rates and conditions of use without impeding
    trade. -/
def nationalDoseRateAllowed (impedesTrade : Bool) : Bool := !impedesTrade

/-- Art. 5: an impeding indication is not allowed. -/
theorem no_indication_if_impeding : nationalDoseRateAllowed true = false := rfl

/-! ## Art. 6: expression of the content -/

/-- Art. 6: the water-soluble content is declared when it is at least half of the total.
    (Both in hundredths of a percent.) -/
def waterSolubleDeclared (waterSoluble total : Nat) : Bool :=
  decide (total ≤ 2 * waterSoluble)

/-- Art. 6: exactly half is declared. -/
theorem declared_at_half : waterSolubleDeclared 50 100 = true := rfl

/-- Art. 6: less than half is not. -/
theorem not_declared_below_half : waterSolubleDeclared 49 100 = false := rfl

/-- Art. 6: a fully water-soluble element is declared (as water-soluble only). -/
theorem fully_soluble_declared : waterSolubleDeclared 100 100 = true := rfl

/-! ## Art. 7: tolerances -/

/-- Art. 7: the tolerance in hundredths of a percent: 0,4 above 2 %, one fifth otherwise.
    -/
def toleranceHundredths (declared : Nat) : Nat :=
  if 200 < declared then 40 else declared / 5

/-- Art. 7: above 2 %, the tolerance is 0,4. -/
theorem tolerance_above_two : toleranceHundredths 300 = 40 := rfl

/-- Art. 7: at 2 %, the absolute rule gives 40. -/
theorem tolerance_at_two : toleranceHundredths 200 = 40 := rfl

/-- Art. 7: below 2 %, one fifth of the declared value. -/
theorem tolerance_below_two : toleranceHundredths 100 = 20 := rfl

/-- Art. 7: at exactly 2 % the two rules coincide (a fifth of 2 % is 0,4 %). -/
theorem rules_coincide_at_two : toleranceHundredths 200 = 200 / 5 := rfl

/-! ## Arts. 8 to 10: inclusion, transposition, addressees -/

/-- Art. 8: a fertiliser is included after an Annex adaptation only if safe and effective.
    -/
def mayInclude (safe effective : Bool) : Bool := safe && effective

/-- Art. 8: without the health and environment condition, no inclusion. -/
theorem unsafe_not_included : mayInclude false true = false := rfl

/-- Art. 8: without the nutrient condition, no inclusion. -/
theorem ineffective_not_included : mayInclude true false = false := rfl

/-- Art. 9(1): transposition within eighteen months of notification. -/
def transpositionMonths : Nat := 18

/-- Art. 10: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 10: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

end EuLaw.Agriculture.TraceElements
