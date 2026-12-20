import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1615/2004: termination of the hot-rolled coils proceedings

Source: Council Regulation (EC) No 1615/2004 of 13 September 2004 terminating the anti-dumping
proceedings concerning imports of certain flat-rolled products of iron or non-alloy steel, of a
width of 600 mm or more, not clad, plated or coated, in coils, not further worked than
hot-rolled, originating in India, Taiwan and Serbia and Montenegro, OJ L 294, 17.9.2004, p. 1,
<https://eur-lex.europa.eu/eli/reg/2004/1615/oj>, text of CELEX 32004R1615 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004R1615>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the anti-dumping proceedings on hot-rolled coils from Taiwan, Serbia and Montenegro,
  and India are terminated.
* Art. 2: entry into force on the day following publication, and application from 20 March 2003.
* Recitals: the non-discrimination principle of Art. 9(5) of the basic Regulation, given that no
  measures were imposed on Egypt, Slovakia and Turkey because the Council did not adopt the
  Commission proposal in time; the review of the Bulgaria and South Africa duties (initiated by
  a notice of 20 December 2001) was terminated by Regulation 1616/2004; the investigation on
  Egypt, Slovakia and Turkey had to be concluded on 20 March 2003; the termination is therefore
  retroactive to that date for the three other countries.

Assumptions and readings:
* The identical treatment rule is modelled as equality of the measure decisions.
* The retroactivity is more than a year before publication, which is proved.
-/

namespace EuLaw.Trade.SteelCoilsAD2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the countries -/

/-- Art. 1: the three countries whose proceedings are terminated. -/
def terminatedCountries : List String := ["Taiwan", "Serbia and Montenegro", "India"]

theorem terminatedCountries_count : terminatedCountries.length = 3 := rfl

theorem terminatedCountries_distinct : terminatedCountries.eraseDups.length = 3 := by decide

/-- Recital 5: the three countries on which no measures were imposed.
-/
def noMeasuresCountries : List String := ["Egypt", "Slovakia", "Turkey"]

theorem noMeasuresCountries_count : noMeasuresCountries.length = 3 := rfl

/-- The two groups are disjoint.
-/
theorem groups_disjoint :
    terminatedCountries.all (fun c => !noMeasuresCountries.contains c) = true := by
  decide

/-! ## Non-discrimination -/

/-- The identical treatment rule: two sources receive the same measure decision. -/
def identicalTreatment (measuresA measuresB : Bool) : Bool :=
  measuresA == measuresB

/-- With no measures on one group, none on the other is consistent.
-/
theorem consistency_without_measures : identicalTreatment false false = true := rfl

/-- Measures on one group only would discriminate.
-/
theorem discrimination_detected : identicalTreatment true false = false := rfl

/-! ## Art. 2: entry into force and retroactivity -/

/-- Art. 2: the retroactivity date, 20 March 2003.
-/
def retroactivityDate : Date := ⟨2003, 3, 20⟩

/-- Publication date, from the OJ header ("17.9.2004").
-/
def publicationDate : Date := ⟨2004, 9, 17⟩

/-- Art. 2: application precedes publication.
-/
theorem retroactive : retroactivityDate.toDays < publicationDate.toDays := by
  decide

/-- Art. 2: the retroactivity covers more than a year.
-/
theorem more_than_a_year : retroactivityDate.toDays + 365 < publicationDate.toDays := by
  decide

/-- Art. 2: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("13 September 2004").
-/
def adoptionDate : Date := ⟨2004, 9, 13⟩

theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

/-! ## The review notice -/

/-- Recital 4: the initiation notice, 20 December 2001.
-/
def reviewNoticeDate : Date := ⟨2001, 12, 20⟩

/-- The notice precedes the retroactivity date.
-/
theorem notice_before_retroactivity : reviewNoticeDate.toDays < retroactivityDate.toDays := by
  decide

end EuLaw.Trade.SteelCoilsAD2004
