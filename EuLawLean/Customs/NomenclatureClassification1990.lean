import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC) No 28/90: classification of goods in the CN starch codes

Source: Commission Regulation (EEC) No 28/90 of 4 January 1990 concerning the
classification of certain goods in the codes 1108 11 00, 1108 12 00, 1108 13 00 and
1108 14 00 of the combined nomenclature, OJ L 3, 6.1.1990, p. 9, ELI
<http://data.europa.eu/eli/reg/1990/28/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31990R0028>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the four CN codes of the goods, extracted from the Annex table, proved to be
  exactly the four codes named in the title, eight digits long, pairwise distinct, all
  under heading 1108.
* Art. 2: the repeal of Regulation 463/87 as data.
* Art. 3: the fixed entry-into-force date of 1 March 1990, proved to follow the
  6 January 1990 publication by 54 days and proved not to be a twentieth-day date.

## Assumptions and readings

* The goods descriptions are not modelled.
-/

namespace EuLaw.Customs.NomenclatureClassification1990

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the classified goods -/

/-- The four CN codes named in the title. -/
def titleCodes : List String := ["11081100", "11081200", "11081300", "11081400"]

/-- Art. 1: the codes of the goods in the Annex table, extracted from the cells. -/
def annexCodes : List String := ["11081100", "11081200", "11081300", "11081400"]

/-- The Annex classifies goods in exactly the four codes of the title. -/
theorem annex_eq_title : annexCodes = titleCodes := rfl

/-- The heading is the first four digits. -/
def headingOf (code : String) : String := (code.take 4).toString

/-- All four codes are under heading 1108. -/
theorem all_heading_1108 :
    annexCodes.all (fun c => headingOf c == "1108") = true := by
  decide

/-- The four codes are pairwise distinct. -/
theorem codes_distinct : annexCodes.eraseDups.length = 4 := by decide

/-- Each code is eight digits long. -/
theorem codes_eight : annexCodes.all (fun c => decide (c.length = 8)) = true := by decide

/-! ## Art. 2: repeal -/

/-- Art. 2: the repealed Regulation. -/
def repealed : String := "463/87"

theorem repealed_string : repealed = "463/87" := rfl

/-! ## Art. 3: entry into force -/

/-- OJ L 3 of 6 January 1990. -/
def publication : Date := ⟨1990, 1, 6⟩

/-- Art. 3: entry into force on the fixed date of 1 March 1990. -/
def entryDate : Date := ⟨1990, 3, 1⟩

/-- Entry follows publication. -/
theorem entry_after_publication : publication < entryDate := by decide

/-- The gap is 54 days. -/
theorem gap_days : entryDate.toDays - publication.toDays = 54 := by decide

/-- The date is not the twentieth day after publication (26 January 1990), which the
Regulation 1182/71 default would have given.
-/
theorem not_twentieth_day : publication.addDays 20 ≠ entryDate := by decide

end EuLaw.Customs.NomenclatureClassification1990
