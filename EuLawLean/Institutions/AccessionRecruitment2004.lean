import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC, Euratom) No 401/2004: recruitment during the 2004 accession

Source: Council Regulation (EC, Euratom) No 401/2004 of 23 February 2004 introducing, on
the occasion of the accession of Cyprus, the Czech Republic, Estonia, Hungary, Latvia,
Lithuania, Malta, Poland, Slovakia and Slovenia, special temporary measures for
recruitment of officials of the European Communities, OJ L 67, 5.3.2004, p. 1, ELI
<http://data.europa.eu/eli/reg/2004/401/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004R0401>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  temporary period ended on 31 December 2010, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the ten acceding Member States as data, the appointment window proved to open
  only on or after the accession date of 1 May 2004 and to end after the temporary period
  of 31 December 2010, the latter proved inclusive at its boundary, and the seven
  derogated provisions of the Staff Regulations as data.
* Art. 1(2): the competition duty, proved to apply to the ordinary grades and not to
  A1 and A2.
* Art. 2: the eleven existing official languages as data, proved to be only part of the
  twenty languages of the enlarged Union (eleven plus the nine new languages of the
  acceding States, Greek already existing).
* Art. 3: entry into force on the third day following the 5 March 2004 publication, a
  Regulation 1182/71 period computed to 9 March 2004 (the third day, 8 March, is a Monday
  but Art. 3(5) ends a three-day period on its second working day), proved before the
  accession date.

## Assumptions and readings

* The actual date of accession is taken as 1 May 2004 (Treaty of Accession 2003), the date
  the text leaves as "the actual date of accession".
* The nine new official languages are the national languages of the acceding States other
  than Greek (Cyprus): Czech, Estonian, Hungarian, Latvian, Lithuanian, Maltese, Polish,
  Slovak and Slovenian. Turkish was not made an official language.
-/

namespace EuLaw.Institutions.AccessionRecruitment2004

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the acceding States and the appointment window -/

/-- Art. 1(1): the ten acceding Member States. -/
def accedingStates : List String :=
  ["Cyprus", "the Czech Republic", "Estonia", "Hungary", "Latvia", "Lithuania", "Malta",
   "Poland", "Slovakia", "Slovenia"]

theorem accedingStates_length : accedingStates.length = 10 := rfl
theorem cyprus_included : "Cyprus" ∈ accedingStates := by decide
theorem greece_not_included : "Greece" ∉ accedingStates := by decide

/-- The actual date of accession, 1 May 2004. -/
def accessionDate : Date := ⟨2004, 5, 1⟩

/-- Art. 1(1): appointments are possible only from the accession date. -/
def appointmentAllowed (d : Date) : Bool := decide (accessionDate.toDays ≤ d.toDays)

theorem no_appointment_before : appointmentAllowed ⟨2004, 4, 30⟩ = false := by decide
theorem appointment_on_accession : appointmentAllowed ⟨2004, 5, 1⟩ = true := by decide

/-- Art. 1(1): the temporary measures end on 31 December 2010. -/
def temporaryEnd : Date := ⟨2010, 12, 31⟩

/-- The window is non-empty: the accession precedes its end. -/
theorem window_ordered : accessionDate < temporaryEnd := by decide

/-- The end date is inclusive; the next day is outside. -/
def withinTemporaryPeriod (d : Date) : Bool := decide (d.toDays ≤ temporaryEnd.toDays)

theorem last_day_inside : withinTemporaryPeriod ⟨2010, 12, 31⟩ = true := by decide
theorem next_day_outside : withinTemporaryPeriod ⟨2011, 1, 1⟩ = false := by decide

/-- Art. 1(1): the derogated provisions of the Staff Regulations as data. -/
def derogatedProvisions : List String :=
  ["Art. 4(2)", "Art. 4(3)", "Art. 7(1)", "Art. 27(3)", "Art. 29(1)(a)", "Art. 29(1)(b)",
   "Art. 29(1)(c)"]

theorem derogatedProvisions_length : derogatedProvisions.length = 7 := rfl
theorem art4_derogated : "Art. 4(2)" ∈ derogatedProvisions := by decide
theorem art28_not_derogated : "Art. 28" ∉ derogatedProvisions := by decide

/-! ## Art. 1(2): the competition duty -/

/-- Art. 1(2)(b): the grade bands, A1 and A2 being exempt from competitions. -/
inductive GradeBand where
  | a1
  | a2
  | other
  deriving DecidableEq, Repr

/-- A competition is required for every band except A1 and A2. -/
def competitionRequired : GradeBand → Bool
  | .a1 => false
  | .a2 => false
  | .other => true

theorem senior_grades_exempt :
    competitionRequired .a1 = false ∧ competitionRequired .a2 = false := by decide
theorem other_grades_need_competition : competitionRequired .other = true := rfl

/-! ## Art. 2: the existing official languages -/

/-- Art. 2: the eleven existing official languages (2004, before the accession). -/
def existingLanguages : Nat := 11

/-- The nine official languages brought by the acceding States (Greek already being
official). -/
def newLanguages : Nat := 9

/-- The eleven existing languages are only part of the twenty of the enlarged Union.
-/
theorem eleven_of_twenty : existingLanguages + newLanguages = 20 := by decide
theorem not_all_languages : existingLanguages < existingLanguages + newLanguages := by
  decide

/-! ## Art. 3: entry into force -/

/-- OJ L 67 of 5 March 2004. -/
def publication : Date := ⟨2004, 3, 5⟩

/-- Art. 3: entry into force on the third day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

/-- The third day following publication falls on Monday 8 March 2004, but the period being
of three days, Regulation 1182/71 Art. 3(5) ends it on the second working day, 9 March 2004.
-/
theorem entryIntoForce_eq : entryOn publication = ⟨2004, 3, 9⟩ := by decide

/-- The third calendar day is 8 March 2004. -/
theorem third_day : (⟨2004, 3, 8⟩ : Date).toDays = publication.toDays + 3 := by decide

/-- The Regulation entered into force before the accession date: its measures applied from
the accession onwards. -/
theorem entry_before_accession : entryOn publication < accessionDate := by decide

end EuLaw.Institutions.AccessionRecruitment2004
