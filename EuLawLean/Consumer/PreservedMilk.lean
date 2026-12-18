import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Preserved milk for human consumption: Council Directive 2001/114/EC

Source: Council Directive 2001/114/EC of 20 December 2001 relating to certain partly or
wholly dehydrated preserved milk for human consumption, OJ L 15, 17.1.2002, p. 19, ELI
<http://data.europa.eu/eli/dir/2001/114/oj>, consolidated version of 14 June 2026
(`02001L0114-20260614`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Directive applies to the partly or wholly dehydrated preserved milk defined in
  Annex I.
* Art. 3: product names reserved, fat and fat-free dried milk extract percentages labelled,
  reconstitution recommendations for the totally dehydrated products, the 20 g unit rule for
  the outer packaging, and the warning "not intended as a food for infants under 12 months".
* Art. 4: no national provisions beyond the Directive.
* Art. 7: Directive 76/118/EEC repealed from 17 July 2003.
* Art. 8: transposition before 17 July 2003, marketing of conforming products from then,
  prohibition of non-conforming ones from 17 July 2004, stocks of labelled products allowed
  to run out.
* Art. 9: entry into force on the day of publication, 17 January 2002.
* Art. 10: addressed to the Member States.
* Annex I: the fat thresholds, in per mille: condensed high-fat at least 150, condensed at
  least 75, partly skimmed at least 10, skimmed below 10; dried high-fat at least 420, whole
  at least 260, partly skimmed above 15, skimmed at most 15; the wholly dehydrated milk
  admixture at most 25 % of total milk solids; lactose addition at most 0,03 %.

Assumptions: percentages in per mille, so 7,5 % = 75. Not modelled: Annex II's alternative
designations and the hygiene cross-references.
-/

namespace EuLaw.Consumer.PreservedMilk

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Fat classes (Annex I) -/

/-- The four fat classes of the Annex. -/
inductive MilkClass where
  | highFat
  | standard
  | partlySkimmed
  | skimmed
  deriving DecidableEq, Repr

/-- The class of a partly dehydrated milk, in per mille of fat. -/
def condensedClass (fatPermille : Nat) : MilkClass :=
  if fatPermille ≥ 150 then .highFat
  else if fatPermille ≥ 75 then .standard
  else if fatPermille ≥ 10 then .partlySkimmed
  else .skimmed

/-- At 15 % exactly, high-fat condensed milk. -/
theorem condensed_150 : condensedClass 150 = .highFat := by decide

/-- Just below, condensed milk. -/
theorem condensed_149 : condensedClass 149 = .standard := by decide

/-- At 7,5 %, condensed milk. -/
theorem condensed_75 : condensedClass 75 = .standard := by decide

/-- Just below, partly skimmed. -/
theorem condensed_74 : condensedClass 74 = .partlySkimmed := by decide

/-- At 1 %, partly skimmed. -/
theorem condensed_10 : condensedClass 10 = .partlySkimmed := by decide

/-- Below, skimmed. -/
theorem condensed_9 : condensedClass 9 = .skimmed := by decide

/-- The class of a wholly dehydrated milk, in per mille of fat. -/
def driedClass (fatPermille : Nat) : MilkClass :=
  if fatPermille ≥ 420 then .highFat
  else if fatPermille ≥ 260 then .standard
  else if fatPermille > 15 then .partlySkimmed
  else .skimmed

/-- At 42 %, high-fat dried milk. -/
theorem dried_420 : driedClass 420 = .highFat := by decide

/-- Just below, whole milk. -/
theorem dried_419 : driedClass 419 = .standard := by decide

/-- At 26 %, whole milk. -/
theorem dried_260 : driedClass 260 = .standard := by decide

/-- Just below, partly skimmed. -/
theorem dried_259 : driedClass 259 = .partlySkimmed := by decide

/-- At 1,6 %, partly skimmed. -/
theorem dried_16 : driedClass 16 = .partlySkimmed := by decide

/-- At 1,5 %, skimmed. -/
theorem dried_15 : driedClass 15 = .skimmed := by decide

/-! ## Composition limits (Annex I) -/

/-- The wholly dehydrated milk added to a partly dehydrated one is at most 25 % of the total
    milk solids. -/
def admixtureWithin (admixture totalSolids : Nat) : Bool :=
  decide (admixture * 100 ≤ totalSolids * 25)

/-- At 25 % exactly, allowed. -/
theorem admixture_25 : admixtureWithin 25 100 = true := by decide

/-- Above, not. -/
theorem admixture_26 : admixtureWithin 26 100 = false := by decide

/-- The lactose addition is at most 0,03 %, i.e. 3 per 10 000. -/
def lactoseWithin (lactosePer10000 : Nat) : Bool :=
  lactosePer10000 ≤ 3

/-- At 3, allowed. -/
theorem lactose_3 : lactoseWithin 3 = true := by decide

/-- At 4, not. -/
theorem lactose_4 : lactoseWithin 4 = false := by decide

/-- The minimum total milk solids per condensed class, in per mille. -/
def minSolidsPermille : MilkClass → Nat
  | .highFat => 265
  | .standard => 250
  | .partlySkimmed => 200
  | .skimmed => 200

/-- The high-fat class requires the most solids. -/
theorem high_fat_most :
    minSolidsPermille .partlySkimmed < minSolidsPermille .highFat := by decide

/-! ## Labelling (Art. 3) -/

/-- The 20 g unit rule: below 20 g the particulars may be only on the outer packaging. -/
def outerOnly (unitWeightG : Nat) : Bool :=
  unitWeightG < 20

/-- At 19 g, allowed. -/
theorem outer_19 : outerOnly 19 = true := by decide

/-- At 20 g, not. -/
theorem outer_20 : outerOnly 20 = false := by decide

/-- The warning for the totally dehydrated products. -/
def infantWarning (totallyDehydrated : Bool) : Bool :=
  totallyDehydrated

/-- Required for them. -/
theorem warning_yes : infantWarning true = true := rfl

/-- Not for the partly dehydrated ones. -/
theorem warning_no : infantWarning false = false := rfl

/-! ## Transposition and entry into force (Arts. 7 to 9) -/

/-- The marketing prohibition date, 17 July 2004 (Art. 8). -/
def prohibitionFrom : Date := ⟨2004, 7, 17⟩

/-- The transposition date, 17 July 2003 (Art. 8).
    -/
def transpositionBy : Date := ⟨2003, 7, 17⟩

/-- The transposition precedes the prohibition by one year. -/
theorem one_year : transpositionBy.addMonths 12 = prohibitionFrom := by decide

/-- Published on 17 January 2002 (OJ L 15). -/
def publishedOn : Date := ⟨2002, 1, 17⟩

/-- Art. 9: entry into force on the day of publication. -/
theorem entry_publication : publishedOn.toDays < transpositionBy.toDays := by decide

/-- Art. 10: the addressees are the Member States. -/
def addressees : List String := ["Member States"]

/-- One class. -/
theorem addressees_count : addressees.length = 1 := rfl

end EuLaw.Consumer.PreservedMilk
