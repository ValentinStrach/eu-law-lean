import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1760/2006: recruitment on the Bulgaria and Romania accession

Source: Council Regulation (EC, Euratom) No 1760/2006 of 28 November 2006 introducing, on
the occasion of the accession of Bulgaria and Romania to the European Union, special
temporary measures for recruitment of officials, OJ L 335, 1.12.2006, p. 5, ELI
<http://data.europa.eu/eli/reg/2006/1760/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1760>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  temporary period ended on 31 December 2011, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the two acceding States as data, the appointment window proved to open only
  on or after the 1 January 2007 accession date, to end after it, and the end date of
  31 December 2011 proved inclusive at its boundary; the six derogated provisions of the
  Staff Regulations as data.
* Art. 1(2): the competition duty, proved to exempt the three senior grades of the text
  (AD 16, AD 15 and AD 14) and to apply to the other grades.
* Art. 2: entry into force on 2 December 2006, the day after the 1 December 2006
  publication, proved before the accession date.

## Assumptions and readings

* The actual date of accession is taken as 1 January 2007, as the text leaves it as "the
  actual date of accession".
-/

namespace EuLaw.Institutions.AccessionRecruitment2007

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the acceding States and the appointment window -/

/-- Art. 1(1): the two acceding Member States. -/
def accedingStates : List String := ["Bulgaria", "Romania"]

theorem accedingStates_length : accedingStates.length = 2 := rfl
theorem bulgaria_included : "Bulgaria" ∈ accedingStates := by decide
theorem poland_not_included : "Poland" ∉ accedingStates := by decide

/-- The actual date of accession, 1 January 2007. -/
def accessionDate : Date := ⟨2007, 1, 1⟩

/-- Art. 1(1): appointments are possible only from the accession date. -/
def appointmentAllowed (d : Date) : Bool := decide (accessionDate.toDays ≤ d.toDays)

theorem no_appointment_before : appointmentAllowed ⟨2006, 12, 31⟩ = false := by decide
theorem appointment_on_accession : appointmentAllowed ⟨2007, 1, 1⟩ = true := by decide

/-- Art. 1(1): the temporary measures end on 31 December 2011. -/
def temporaryEnd : Date := ⟨2011, 12, 31⟩

theorem window_ordered : accessionDate < temporaryEnd := by decide

/-- The end date is inclusive; the next day is outside. -/
def withinTemporaryPeriod (d : Date) : Bool := decide (d.toDays ≤ temporaryEnd.toDays)

theorem last_day_inside : withinTemporaryPeriod ⟨2011, 12, 31⟩ = true := by decide
theorem next_day_outside : withinTemporaryPeriod ⟨2012, 1, 1⟩ = false := by decide

/-- The window lasts five years. -/
theorem window_five_years : accessionDate.addMonths 60 = ⟨2012, 1, 1⟩ := by decide

/-- Art. 1(1): the derogated provisions of the Staff Regulations as data. -/
def derogatedProvisions : List String :=
  ["Art. 4(2)", "Art. 4(3)", "Art. 7(1)", "Art. 27(2)", "Art. 29(1)(a)", "Art. 29(1)(b)"]

theorem derogatedProvisions_length : derogatedProvisions.length = 6 := rfl
theorem art27_second_derogated : "Art. 27(2)" ∈ derogatedProvisions := by decide
theorem art29_c_not_derogated : "Art. 29(1)(c)" ∉ derogatedProvisions := by decide

/-! ## Art. 1(2): the competition duty -/

/-- Art. 1(2)(b): the grade bands, the senior grades being exempt from competitions. -/
inductive GradeBand where
  | ad16
  | ad15
  | ad14
  | other
  deriving DecidableEq, Repr

/-- Only AD 16, AD 15 and AD 14 are exempt: Director-General or equivalent is AD 16 or
AD 15, Director or equivalent AD 15 or AD 14. -/
def competitionRequired : GradeBand → Bool
  | .ad16 => false
  | .ad15 => false
  | .ad14 => false
  | .other => true

theorem senior_grades_exempt :
    competitionRequired .ad16 = false ∧ competitionRequired .ad15 = false ∧
    competitionRequired .ad14 = false := by decide

theorem other_grades_need_competition : competitionRequired .other = true := rfl

/-! ## Art. 2: entry into force -/

/-- OJ L 335 of 1 December 2006. -/
def publication : Date := ⟨2006, 12, 1⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2006, 12, 2⟩ := by decide

/-- Entry precedes the accession: the measures applied from the accession onwards. -/
theorem entry_before_accession : entryOn publication < accessionDate := by decide

end EuLaw.Institutions.AccessionRecruitment2007
