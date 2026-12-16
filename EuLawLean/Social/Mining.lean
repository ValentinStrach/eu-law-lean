import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safety and health in the mineral-extracting industries: Directive 92/104/EEC

Source: Council Directive 92/104/EEC of 3 December 1992 on the minimum requirements for
improving the safety and health protection of workers in surface and underground
mineral-extracting industries (the twelfth individual Directive within the meaning of
Art. 16(1) of Directive 89/391/EEC), OJ L 404, 31.12.1992, p. 10, ELI
<http://data.europa.eu/eli/dir/1992/104/oj>, consolidated version 01992L0104-20070627,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the twelfth individual directive.
* Art. 2: the definitions, the surface and underground extraction of minerals.
* Art. 3: general obligations, including the safety and health document and the
  coordination on shared workplaces, as in the drilling directive.
* Art. 4: protection from fire, explosions and health-endangering atmospheres.
* Art. 5: escape and rescue facilities.
* Art. 6: communication, warning and alarm systems.
* Art. 7 and Art. 8: information and health surveillance.
* Art. 9: consultation.
* Art. 10: new workplaces satisfy the Annex at once; existing ones as soon as possible
  and at the latest NINE years after the transposition date (1 December 2003, for a
  transposition on 3 December 1994) - a longer period than the five years of the drilling
  and on-shore oil and gas directive.
* Art. 11: purely technical adjustments of the Annex.
* Art. 12: Member States may decide not to apply the Directive to mineral-extraction by
  dredging, provided that they ensure the protection of the workers concerned.
* Art. 13: transposition not later than 24 months after the adoption of 3 December 1992,
  so by 3 December 1994.
* Art. 14: addressees.

Assumptions: none. Not modelled: the detailed Annex requirements.
-/

namespace EuLaw.Social.Mining

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and obligations (Arts. 1 to 9) -/

/-- Art. 1: the twelfth individual directive under Art. 16(1) of 89/391. -/
def individualDirectiveNumber : Nat := 12

/-- Art. 1: the twelfth is numbered twelve. -/
theorem twelfth_is_twelve : individualDirectiveNumber = 12 := rfl

/-- Art. 4: the three hazards, fire, explosions and dangerous atmospheres. -/
def hazards : List String := ["fire", "explosions", "health-endangering atmospheres"]

/-- Art. 4: three hazards. -/
theorem hazard_count : hazards.length = 3 := rfl

/-- Art. 5: escape means are provided and maintained together. -/
def escapeProvided (means maintained : Bool) : Bool := means && maintained

/-- Art. 5: maintained means are provided. -/
theorem escape_ok : escapeProvided true true = true := rfl

/-- Art. 5: without maintenance, the means do not count. -/
theorem escape_not_maintained : escapeProvided true false = false := by
  cases true <;> rfl

/-- Art. 6: the alarm systems enable assistance, escape and rescue. -/
def alarmEnabled (assistance escape rescue : Bool) : Bool := assistance && escape && rescue

/-- Art. 6: all three services are needed. -/
theorem alarm_all (a e : Bool) : alarmEnabled a e false = false := by
  cases a <;> cases e <;> rfl

/-! ## Workplaces and dredging (Arts. 10 and 12) -/

/-- Art. 10(2): the existing workplaces get nine years. -/
def existingWorkplacesMonths : Nat := 108

/-- Art. 10: the deadline of a workplace, existing or new, from the transposition date. -/
def worksDeadline (existing : Bool) (transposition : Date) : Date :=
  if existing then transposition.addMonths existingWorkplacesMonths else transposition

/-- Art. 10(2): from 3 December 1994, the existing workplaces must comply by
    3 December 2003. -/
theorem existing_deadline :
    worksDeadline true ⟨1994, 12, 3⟩ = ⟨2003, 12, 3⟩ := by decide

/-- Art. 10(1): a new workplace complies at once. -/
theorem new_deadline : worksDeadline false ⟨1994, 12, 3⟩ = ⟨1994, 12, 3⟩ := rfl

/-- Art. 12: the dredging exemption is left to the Member States, which must still
    protect the workers. -/
def dredgingExempt (exempt : Bool) (workersProtected : Bool) : Bool :=
  !exempt || workersProtected

/-- Art. 12: without the exemption, the Directive applies. -/
theorem dredging_not_exempt : dredgingExempt false false = true := rfl

/-- Art. 12: with the exemption, the protection of the workers is still required. -/
theorem dredging_exempt_protected : dredgingExempt true true = true := rfl

/-- Art. 12: an exemption without protection is not lawful. -/
theorem dredging_exempt_unprotected : dredgingExempt true false = false := rfl

/-! ## Transposition (Art. 13) -/

/-- Art. 13(1): adoption on 3 December 1992. -/
def adopted : Date := ⟨1992, 12, 3⟩

/-- Art. 13(1): transposition not later than 24 months after adoption. -/
def transpositionDeadline : Date := adopted.addMonths 24

/-- Art. 13(1): the deadline is 3 December 1994. -/
theorem transposition_eq : transpositionDeadline = ⟨1994, 12, 3⟩ := by decide

/-- Art. 13(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 13(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨1994, 12, 3⟩ = true := by decide

/-- Art. 13(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨1994, 12, 4⟩ = false := by decide

end EuLaw.Social.Mining
