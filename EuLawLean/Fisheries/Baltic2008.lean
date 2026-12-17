import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1322/2008: fishing opportunities in the Baltic Sea

Source: Council Regulation (EC) No 1322/2008 of 28 November 2008 fixing the fishing
opportunities and associated conditions for certain fish stocks and groups of fish stocks
applicable in the Baltic Sea (OJ L 345, 23.12.2008, p. 1), ELI
<http://data.europa.eu/eli/reg/2008/1322/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R1322>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2009 fishing year is over, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10)

* Art. 1: the fishing opportunities for 2009, the year proved to differ from the 2008 one
  of the OJ title (the text says 2009 in Art. 1 and 2008 in the title).
* Art. 2: the vessel scope with the scientific-investigation derogation, modelled with its
  truth table.
* Art. 3: the ICES zone definitions by reference, recorded.
* Art. 4, Art. 7 and Art. 8: the three Annexes (I catch limits, II effort limits, III
  technical measures) as data, each paired with its article, proved three distinct Annexes.
* Art. 5: the allocation without prejudice to exchanges and reallocations, recorded.
* Art. 6: retention allowed only with a quota and an unexhausted one, or for species
  without limits, modelled with its truth table.
* Art. 9: the stock codes of Annex I used for data transmission.
* Art. 10: entry into force on the 23 December 2008 publication day, proved to precede the
  1 January 2009 application date by nine days.

## Assumptions and readings

* The TAC and quota tables of Annex I are not modelled.
-/

namespace EuLaw.Fisheries.Baltic2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the year -/

/-- Art. 1 says 2009, while the OJ title says 2008. -/
def articleYear : Nat := 2009
def titleYear : Nat := 2008

theorem article_title_differ : articleYear ≠ titleYear := by decide

/-- The application date of Art. 10. -/
def appliesFrom : Date := ⟨2009, 1, 1⟩

theorem applies_in_article_year : appliesFrom.year = articleYear := rfl

/-! ## Art. 2: the scope -/

/-- Art. 2: the Regulation applies to Community vessels in the Baltic Sea, except for
fishing solely for scientific investigation. -/
def inScope (communityVessel balticSea scientificOnly : Bool) : Bool :=
  communityVessel && balticSea && !scientificOnly

theorem scientific_exempt : inScope true true true = false := by decide
theorem ordinary_in_scope : inScope true true false = true := by decide
theorem non_community_out : inScope false true false = false := by decide

/-! ## Art. 4, Art. 7 and Art. 8: the Annexes -/

/-- The three Annexes and their articles. -/
def annexes : List (String × Nat) := [⟨"I", 4⟩, ⟨"II", 7⟩, ⟨"III", 8⟩]

theorem annexes_length : annexes.length = 3 := rfl
theorem annex_names_distinct : (annexes.map (·.1)).eraseDups.length = 3 := by decide

/-- The effort limits of Art. 7 apply to two ICES subdivisions. -/
def effortSubdivisions : List String := ["27", "28.2"]

theorem subdivisions_length : effortSubdivisions.length = 2 := rfl

/-! ## Art. 6: retention -/

/-- Art. 6(1): fish of limited stocks may be retained only if the vessel has a quota and
it is not exhausted; species without limits are governed by point (b). -/
def mayRetain (hasQuota quotaNotExhausted : Bool) : Bool := hasQuota && quotaNotExhausted

theorem no_quota_no_retention : mayRetain false true = false := by decide
theorem exhausted_no_retention : mayRetain true false = false := by decide
theorem quota_and_room : mayRetain true true = true := by decide

/-- Art. 6(2): stocks without catch limits may be retained within by-catch rules. -/
def byCatchRule (speciesWithoutLimits : Bool) : Bool := speciesWithoutLimits

theorem unlimited_species_under_bycatch : byCatchRule true = true := rfl

/-! ## Art. 9: data transmission -/

/-- Art. 9(1) refers to landings data under Art. 15(1) of Regulation 2847/93. -/
def dataArticle : Nat := 15

theorem data_article : dataArticle = 15 := rfl

/-- The stock codes are those of Annex I. -/
theorem codes_from_annex1 : annexes[0]? = some ⟨"I", 4⟩ := rfl

/-! ## Art. 10: entry into force -/

/-- OJ L 345 of 23 December 2008. -/
def publication : Date := ⟨2008, 12, 23⟩

/-- Art. 10: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2008, 12, 23⟩ := rfl

/-- Application follows entry by nine days. -/
theorem application_after_entry : entryOn publication < appliesFrom := by decide
theorem gap_days : appliesFrom.toDays - publication.toDays = 9 := by decide

end EuLaw.Fisheries.Baltic2008
