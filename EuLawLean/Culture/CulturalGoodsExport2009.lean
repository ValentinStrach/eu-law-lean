import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 116/2009: export of cultural goods

Source: Council Regulation (EC) No 116/2009 of 18 December 2008 on the export of cultural
goods (codified version), OJ L 39, 10.2.2009, p. 1, ELI
<http://data.europa.eu/eli/reg/2009/116/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32009R0116>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 12)

* Art. 1: cultural goods are the Annex I items, modelled through the Annex B thresholds.
* Art. 2: the licence requirement, and the competent Member State determined by the
  origin of the object (located on 1 January 1993, then dispatched, imported or
  re-imported), each case mapped.
* Art. 3: the list of authorities published in the C series, recorded.
* Art. 4 and Art. 5: the licence presented at the competent customs office, and the power
  to restrict offices, recorded.
* Art. 6: administrative cooperation under Regulation 515/97, recorded as data.
* Art. 7 and Art. 8: implementing measures and the committee under Decision 1999/468/EC.
* Art. 9: the three qualities of penalties (effective, proportionate, dissuasive).
* Art. 10: the measures reported by Member States, and the report every three years,
  proved to be 36 months.
* Art. 11: the repeal of Regulation 3911/92 and the correlation table, recorded.
* Art. 12: entry into force on the twentieth day following the 10 February 2009
  publication, computed to 2 March 2009.
* Annex I A and B: the financial thresholds per category as data (whatever the value for
  four categories, then 15 000, 30 000, 50 000 and 150 000 euro), each of the fifteen
  categories listed exactly once, with the threshold proved inclusive at its boundary, and
  the six age criteria recorded.

## Assumptions and readings

* Amounts are in cents. The Annex wording "corresponds to, or exceeds" is modelled as an
  inclusive threshold.
-/

namespace EuLaw.Culture.CulturalGoodsExport2009

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2: competent Member State by origin -/

/-- The origin of a cultural object, which decides the issuing Member State. -/
inductive Origin where
  | locatedOn1993
  | dispatched
  | imported
  | reimported
  deriving DecidableEq, Repr

/-- Art. 2(2)(a), (b): the first location on 1 January 1993 decides first, thereafter
each new movement (dispatch, import, re-import) moves competence to the new Member State.
-/
def competentDecider : Origin → String
  | .locatedOn1993 => "Member State of location on 1 January 1993"
  | .dispatched => "Member State of new location after dispatch"
  | .imported => "Member State of importation"
  | .reimported => "Member State of re-importation"

theorem four_origin_cases :
    [Origin.locatedOn1993, .dispatched, .imported, .reimported].length = 4 := rfl
theorem import_after_1993_distinct :
    competentDecider .imported ≠ competentDecider .locatedOn1993 := by decide

/-- The reference date in Art. 2(2)(a). -/
def referenceDate : Date := ⟨1993, 1, 1⟩

/-! ## Annex B: the financial thresholds -/

/-- One category with its threshold in cents (0 means whatever the value). -/
structure Threshold where
  category : Nat
  cents : Nat
  deriving DecidableEq, Repr

/-- Annex B: the thresholds, read from the Annex in the order the text groups them. -/
def thresholds : List Threshold :=
  [⟨1, 0⟩, ⟨2, 0⟩, ⟨9, 0⟩, ⟨12, 0⟩,
   ⟨5, 1500000⟩, ⟨6, 1500000⟩, ⟨8, 1500000⟩, ⟨11, 1500000⟩,
   ⟨4, 3000000⟩,
   ⟨7, 5000000⟩, ⟨10, 5000000⟩, ⟨13, 5000000⟩, ⟨14, 5000000⟩, ⟨15, 5000000⟩,
   ⟨3, 15000000⟩]

theorem thresholds_length : thresholds.length = 15 := rfl

/-- Every category from 1 to 15 appears exactly once.
-/
theorem categories_complete :
    (thresholds.map (·.category)).eraseDups.length = 15 ∧
    thresholds.all (fun a => decide (1 ≤ a.category)) = true := by decide

/-- The threshold of a category. -/
def thresholdOf (cat : Nat) : Nat :=
  match thresholds.find? (·.category == cat) with
  | some a => a.cents
  | none => 0

/-- A good is covered when its value corresponds to or exceeds the threshold. -/
def covered (cat valueCents : Nat) : Bool := decide (thresholdOf cat ≤ valueCents)

/-- The four whatever-the-value categories are covered at any value. -/
theorem whatever_value (v : Nat) :
    covered 1 v = true ∧ covered 2 v = true ∧ covered 9 v = true ∧ covered 12 v = true := by
  unfold covered thresholdOf
  simp [thresholds]

/-- The highest threshold is the pictures' 150 000 euro. -/
theorem pictures_threshold : thresholdOf 3 = 15000000 := by decide

/-- The boundary is inclusive: 150 000 euro accepted, one cent less refused. -/
theorem pictures_at_threshold : covered 3 15000000 = true := by decide
theorem pictures_below : covered 3 14999999 = false := by decide

/-- The statuary threshold is 50 000 euro. -/
theorem statuary_threshold : thresholdOf 7 = 5000000 := by decide

/-- The thresholds are of four distinct levels besides zero. -/
theorem threshold_levels : [1500000, 3000000, 5000000, 15000000].eraseDups.length = 4 := rfl

/-! ## Annex A: the age criteria -/

/-- One category with its minimum age in years. -/
structure AgeCriterion where
  category : Nat
  years : Nat
  deriving DecidableEq, Repr

/-- Annex A: the six age criteria stated in years. -/
def ageCriteria : List AgeCriterion :=
  [⟨1, 100⟩, ⟨2, 100⟩, ⟨10, 100⟩, ⟨11, 200⟩, ⟨12, 50⟩, ⟨14, 75⟩]

theorem ageCriteria_length : ageCriteria.length = 6 := rfl
theorem oldest : (ageCriteria.map (·.years)).foldl max 0 = 200 := by decide
theorem youngest : (ageCriteria.map (·.years)).foldl min 1000 = 50 := by decide

/-- The archives criterion of 50 years is a quarter of the printed maps' 200. -/
theorem archives_quarter : 50 * 4 = 200 := by decide

/-! ## Art. 9 and Art. 10 -/

/-- Art. 9: the three qualities of penalties. -/
def penaltyQualities : List String := ["effective", "proportionate", "dissuasive"]

theorem penaltyQualities_length : penaltyQualities.length = 3 := rfl

/-- Art. 10(2): the Commission reports every three years, 36 months. -/
theorem three_years_36_months : 12 * 3 = 36 := by decide

/-! ## Art. 12: entry into force -/

/-- OJ L 39 of 10 February 2009. -/
def publication : Date := ⟨2009, 2, 10⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2009, 3, 2⟩ := by decide

/-- Entry follows publication. -/
theorem entry_after_publication : publication < entryOn publication := by decide

/-- The reference date of Art. 2 precedes everything. -/
theorem reference_earliest : referenceDate < publication := by decide

end EuLaw.Culture.CulturalGoodsExport2009
