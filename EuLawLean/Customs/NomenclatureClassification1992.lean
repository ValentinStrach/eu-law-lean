import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 3513/92: classification of goods in the combined nomenclature

Source: Commission Regulation (EEC) No 3513/92 of 3 December 1992 concerning the
classification of certain goods in the combined nomenclature, OJ L 355, 5.12.1992, p. 12,
ELI <http://data.europa.eu/eli/reg/1992/3513/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R3513>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the three goods of the Annex table with their CN codes, extracted from the
  HTML cells, proved eight digits long, pairwise distinct and covering three different
  chapters (15, 17 and 22).
* Art. 2: the three-month continuation of non-conforming binding tariff information for
  holders of a binding contract, proved to end after the entry into force of the
  Regulation.
* Art. 3: entry into force on the twenty-first day following the 5 December 1992
  publication, a Regulation 1182/71 period, proved to be 28 December 1992 (the twenty-first
  day being Saturday 26 December, the following Monday is the first working day).

## Assumptions and readings

* The goods descriptions are not modelled, only their codes.
-/

namespace EuLaw.Customs.NomenclatureClassification1992

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the classified goods -/

/-- One classified good: its item number in the Annex and its CN code. -/
structure ClassifiedGood where
  item : Nat
  code : String
  deriving DecidableEq, Repr

/-- Art. 1: the three goods of the Annex (prepared oil in capsules, grape must, fermented
carrot juice). -/
def classifiedGoods : List ClassifiedGood :=
  [⟨1, "15179099"⟩, ⟨2, "17029090"⟩, ⟨3, "22029010"⟩]

theorem classifiedGoods_length : classifiedGoods.length = 3 := rfl

/-- Every code has eight digits. -/
theorem codes_eight_chars :
    classifiedGoods.all (fun g => decide (g.code.length = 8)) = true := by decide

/-- The codes are pairwise distinct: removing duplicates keeps all three. -/
theorem codes_distinct : (classifiedGoods.map (·.code)).eraseDups.length = 3 := by decide

/-- The chapter is the first two digits of the code. -/
def chapterOf (g : ClassifiedGood) : String := (g.code.take 2).toString

/-- The three goods fall in three distinct chapters. -/
theorem chapters :
    chapterOf ⟨1, "15179099"⟩ = "15" ∧ chapterOf ⟨2, "17029090"⟩ = "17" ∧
    chapterOf ⟨3, "22029010"⟩ = "22" := by decide

/-! ## Art. 2: continuation of binding tariff information -/

/-- Art. 2: non-conforming binding tariff information may still be invoked for three
months by holders of a binding contract. -/
def btiContinuationMonths : Nat := 3

/-- OJ L 355 of 5 December 1992. -/
def publication : Date := ⟨1992, 12, 5⟩

/-- Three months after publication. -/
theorem bti_end : publication.addMonths btiContinuationMonths = ⟨1993, 3, 5⟩ := by decide

/-! ## Art. 3: entry into force -/

/-- Art. 3: entry into force on the twenty-first day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 21)

/-- The twenty-first day following publication is 26 December 1992, a Saturday, so under
Regulation 1182/71 Art. 3(4) entry into force is on Monday 28 December 1992. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 12, 28⟩ := by decide

/-- The twenty-first calendar day itself is 26 December. -/
theorem twenty_first_day : (⟨1992, 12, 26⟩ : Date).toDays = publication.toDays + 21 := by
  decide

/-- The three-month continuation of Art. 2 outlasts the entry into force: it still runs
after the Regulation applies. -/
theorem bti_after_entry : entryOn publication < (⟨1993, 3, 5⟩ : Date) := by decide

end EuLaw.Customs.NomenclatureClassification1992
