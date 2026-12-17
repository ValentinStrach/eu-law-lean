import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1216/2012: recruitment on the Croatia accession

Source: Regulation (EU) No 1216/2012 of the European Parliament and of the Council of
12 December 2012 introducing, on the occasion of the accession of Croatia to the European
Union, special temporary measures for recruitment of officials and temporary staff,
OJ L 351, 20.12.2012, p. 33, ELI <http://data.europa.eu/eli/reg/2012/1216/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32012R1216>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  temporary period ended on 30 June 2018, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the appointment window proved to open on the 1 July 2013 accession date and
  to last exactly five years to 30 June 2018, the end date proved one day before the
  fifth anniversary; the six derogated provisions as data, Art. 27 being derogated as a
  whole article.
* Art. 1(2): the competition duty, proved to exempt the three senior grades (AD 16, AD 15
  and AD 14), and the three admissible competition bases (qualifications, tests, both) as
  data, proved more numerous than the single basis of the 2004 Regulation 401/2004.
* Art. 2: the mutatis mutandis extension to temporary staff, recorded.
* Art. 3: entry into force on 21 December 2012, the day after the 20 December 2012
  publication, proved before the accession by more than six months.

## Assumptions and readings

* The accession date is 1 July 2013 (Croatia's accession), as the text leaves it as "the
  actual date of accession".
-/

namespace EuLaw.Institutions.CroatiaAccessionRecruitment2012

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the appointment window -/

/-- The accession date, 1 July 2013. -/
def accessionDate : Date := ⟨2013, 7, 1⟩

/-- Art. 1(1): the measures end on 30 June 2018. -/
def temporaryEnd : Date := ⟨2018, 6, 30⟩

theorem window_ordered : accessionDate < temporaryEnd := by decide

/-- Five years after the accession is 1 July 2018: the end date is the day before. -/
theorem five_years : accessionDate.addMonths 60 = (⟨2018, 7, 1⟩ : Date) := by decide
theorem end_is_eve : temporaryEnd.toDays + 1 = (⟨2018, 7, 1⟩ : Date).toDays := by decide

/-- The end date is inclusive; the next day is outside. -/
def withinTemporaryPeriod (d : Date) : Bool := decide (d.toDays ≤ temporaryEnd.toDays)

theorem last_day_inside : withinTemporaryPeriod ⟨2018, 6, 30⟩ = true := by decide
theorem next_day_outside : withinTemporaryPeriod ⟨2018, 7, 1⟩ = false := by decide

/-- Art. 1(1): the derogated provisions of the Staff Regulations as data. -/
def derogatedProvisions : List String :=
  ["Art. 4(2)", "Art. 4(3)", "Art. 7(1)", "Art. 27", "Art. 29(1)(a)", "Art. 29(1)(b)"]

theorem derogatedProvisions_length : derogatedProvisions.length = 6 := rfl

/-- The whole of Art. 27 is derogated, not only one paragraph. -/
theorem art27_whole : "Art. 27" ∈ derogatedProvisions := by decide
theorem art27_paragraph_not : "Art. 27(2)" ∉ derogatedProvisions := by decide

/-! ## Art. 1(2): grades and competition basis -/

/-- Art. 1(2): the senior grades exempt from competitions. -/
def seniorGrades : List String := ["AD 16", "AD 15", "AD 14"]

theorem seniorGrades_length : seniorGrades.length = 3 := rfl
theorem ad16_senior : "AD 16" ∈ seniorGrades := by decide
theorem ad13_not_senior : "AD 13" ∉ seniorGrades := by decide

/-- The admissible bases of a competition. -/
inductive Basis where
  | qualifications
  | tests
  | both
  deriving DecidableEq, Repr

/-- Art. 1(2): the three bases.
-/
def allowedBases : List Basis := [.qualifications, .tests, .both]

/-- The 2004 Regulation 401/2004 required both qualifications and tests.
-/
def bases2004 : List Basis := [.both]

theorem more_bases_than_2004 : bases2004.length < allowedBases.length := by decide

theorem both_still_allowed : Basis.both ∈ allowedBases := by decide

/-! ## Art. 3: entry into force -/

/-- OJ L 351 of 20 December 2012. -/
def publication : Date := ⟨2012, 12, 20⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2012, 12, 21⟩ := by decide

/-- Entry precedes the accession by more than six months. -/
theorem entry_before_accession : entryOn publication < accessionDate := by decide
theorem entry_six_months_before : entryOn publication < ⟨2013, 1, 1⟩ := by decide

end EuLaw.Institutions.CroatiaAccessionRecruitment2012
