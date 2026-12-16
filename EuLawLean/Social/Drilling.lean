import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safety and health in the mineral-extracting industries through drilling:
Directive 92/91/EEC

Source: Council Directive 92/91/EEC of 3 November 1992 concerning the minimum requirements
for improving the safety and health protection of workers in the mineral-extracting
industries through drilling (the eleventh individual Directive within the meaning of
Art. 16(1) of Directive 89/391/EEC), OJ L 348, 28.11.1992, p. 9, ELI
<http://data.europa.eu/eli/dir/1992/91/oj>, consolidated version 01992L0091-20070627,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the eleventh individual directive.
* Art. 2: the definitions, the industries extracting minerals through drilling by borehole.
* Art. 3: general obligations, including the safety and health document demonstrating the
  risks determined and assessed, the adequate measures, and the safe design, use and
  maintenance of the workplace and equipment; it is drawn up before work starts and
  revised after major changes; coordination where several undertakings are present.
* Art. 4: protection from fire, explosions and health-endangering atmospheres.
* Art. 5: escape and rescue facilities.
* Art. 6: communication, warning and alarm systems.
* Art. 7: information of workers.
* Art. 8: health surveillance.
* Art. 9: consultation of workers.
* Art. 10: workplaces used for the first time satisfy the Annex; workplaces already in use
  satisfy it as soon as possible and at the latest five years after the transposition
  date.
* Art. 11: committee.
* Art. 12: transposition not later than 24 months after adoption, so by 3 November 1994.
* Art. 13: addressees.
* Annex: Part A, common requirements for the on-shore and off-shore sectors, and
  Part B, off-shore.

Assumptions: the two sectors of the Annex are on-shore and off-shore. Not modelled:
the detailed Annex requirements.
-/

namespace EuLaw.Social.Drilling

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and document (Arts. 1 to 3) -/

/-- Art. 1: the eleventh individual directive under Art. 16(1) of 89/391. -/
def individualDirectiveNumber : Nat := 11

/-- Art. 1: the eleventh is numbered eleven. -/
theorem eleventh_is_eleven : individualDirectiveNumber = 11 := rfl

/-- Art. 3(2): the three demonstrated elements of the safety and health document. -/
def documentElements : List String :=
  ["risks determined and assessed", "adequate measures", "safe design, use and maintenance"]

/-- Art. 3(2): three elements. -/
theorem document_count : documentElements.length = 3 := rfl

/-- Art. 3(2): the document is drawn up before work starts and revised after major
    changes, so its two moments. -/
def documentMoments : List String := ["before work starts", "after major changes"]

/-- Art. 3(2): two moments. -/
theorem document_moments_count : documentMoments.length = 2 := rfl

/-- Art. 3(3): on a shared workplace, the employer in charge coordinates the safety
    measures. -/
def coordinationHeldBy (employerInCharge : Bool) : Bool := employerInCharge

/-- Art. 3(3): the employer in charge coordinates. -/
theorem coordination_by_one : coordinationHeldBy true = true := rfl

/-! ## Protection and rescue (Arts. 4 to 6) -/

/-- Art. 4: the three hazards to address, fire, explosions and dangerous
    atmospheres. -/
def hazards : List String := ["fire", "explosions", "health-endangering atmospheres"]

/-- Art. 4: three hazards. -/
theorem hazard_count : hazards.length = 3 := rfl

/-- Art. 5: escape and rescue means are provided and maintained on both sides of any
    workplace. -/
def escapeProvided (means maintained : Bool) : Bool := means && maintained

/-- Art. 5: maintained means are provided. -/
theorem escape_ok : escapeProvided true true = true := rfl

/-- Art. 5: unmaintained means are not. -/
theorem escape_not_maintained : escapeProvided true false = false := by
  cases true <;> rfl

/-- Art. 6: warning and communication systems enable assistance, escape and
    rescue. -/
def alarmEnabled (assistance escape rescue : Bool) : Bool := assistance && escape && rescue

/-- Art. 6: all three services needed. -/
theorem alarm_all (a e : Bool) : alarmEnabled a e false = false := by
  cases a <;> cases e <;> rfl

/-! ## Workplaces (Art. 10) -/

/-- Art. 10(1) and (2): the Annex applies fully to workplaces in use only from the transposition date, and for the existing ones within five years. -/
def existingWorkplacesMonths : Nat := 60

/-- Art. 10(2): the existing workplaces had five years, the new ones none. -/
def worksDeadline (existing : Bool) (transposition : Date) : Date :=
  if existing then transposition.addMonths existingWorkplacesMonths else transposition

/-- Art. 10: for a transposition on 3 November 1994, the existing workplaces must comply by 3 November 1999. -/
theorem existing_deadline :
    worksDeadline true ⟨1994, 11, 3⟩ = ⟨1999, 11, 3⟩ := by decide

/-- Art. 10: a new workplace complies from the transposition date itself. -/
theorem new_deadline : worksDeadline false ⟨1994, 11, 3⟩ = ⟨1994, 11, 3⟩ := rfl

/-! ## Transposition (Art. 12) -/

/-- Art. 12(1): adoption on 3 November 1992. -/
def adopted : Date := ⟨1992, 11, 3⟩

/-- Art. 12(1): transposition not later than 24 months after adoption. -/
def transpositionDeadline : Date := adopted.addMonths 24

/-- Art. 12(1): the transposition deadline is 3 November 1994. -/
theorem transposition_eq : transpositionDeadline = ⟨1994, 11, 3⟩ := by decide

/-- Art. 12(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 12(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨1994, 11, 3⟩ = true := by decide

/-- Art. 12(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨1994, 11, 4⟩ = false := by decide

end EuLaw.Social.Drilling
