import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 930/2003: termination of the farmed salmon proceedings

Source: Council Regulation (EC) No 930/2003 of 26 May 2003 terminating the anti-dumping and
anti-subsidy proceedings concerning imports of farmed Atlantic salmon originating in Norway and
the anti-dumping proceeding concerning imports of farmed Atlantic salmon originating in Chile and
the Faeroe Islands, OJ L 133, 29.5.2003, p. 1,
<https://eur-lex.europa.eu/eli/reg/2003/930/oj>, text of CELEX 32003R0930 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32003R0930>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the anti-dumping and anti-subsidy proceedings on farmed Atlantic salmon of four CN
  codes originating in Norway are terminated.
* Art. 2: the anti-dumping proceeding on the same products originating in Chile and the Faeroe
  Islands is terminated.
* Art. 3: entry into force on the day following publication.

Assumptions and readings:
* The Regulation has three articles; the long recitals (dumping and subsidy margins, injury
  indicators, prices) are not modelled.
* The two proceedings terminated for Norway are the anti-dumping and the anti-subsidy ones; only
  the anti-dumping one for Chile and the Faeroe Islands.
-/

namespace EuLaw.Trade.SalmonAD2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Art. 2: products, countries and proceedings -/

/-- The four CN codes covered, identical in both articles. -/
def coveredCnCodes : List String :=
  ["ex 0302 12 00", "ex 0303 22 00", "ex 0304 10 13", "ex 0304 20 13"]

theorem coveredCnCodes_count : coveredCnCodes.length = 4 := rfl

theorem coveredCnCodes_distinct : coveredCnCodes.eraseDups.length = 4 := by decide

/-- The proceeding types.
-/
inductive ProceedingType where
  | antiDumping
  | antiSubsidy
  deriving DecidableEq, Repr

/-- Art. 1: the two proceedings terminated for Norway.
-/
def norwayProceedings : List ProceedingType := [.antiDumping, .antiSubsidy]

/-- Art. 2: the single proceeding terminated for Chile and the Faeroe Islands.
-/
def chileFaeroeProceedings : List ProceedingType := [.antiDumping]

/-- Art. 1 and Art. 2: Norway is covered by both proceeding types, the others by one only.
-/
theorem norway_more : chileFaeroeProceedings.length < norwayProceedings.length := by decide

/-- Art. 1: the country concerned.
-/
def norwayCountries : List String := ["Norway"]

/-- Art. 2: the two countries concerned.
-/
def chileFaeroeCountries : List String := ["Chile", "Faeroe Islands"]

theorem chileFaeroe_count : chileFaeroeCountries.length = 2 := rfl

theorem chileFaeroe_distinct : chileFaeroeCountries.eraseDups.length = 2 := by decide

/-- The two articles concern different countries.
-/
theorem countries_disjoint :
    norwayCountries.all (fun c => !chileFaeroeCountries.contains c) = true := by
  decide

/-- Three countries are concerned in all.
-/
theorem total_countries : (norwayCountries ++ chileFaeroeCountries).length = 3 := rfl

/-! ## Art. 3: entry into force -/

/-- Publication date, from the OJ header ("29/05/2003"). -/
def publicationDate : Date := ⟨2003, 5, 29⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("26 May 2003"). -/
def adoptionDate : Date := ⟨2003, 5, 26⟩

theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

end EuLaw.Trade.SalmonAD2003
