import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Minimum safety and health requirements for the workplace: Directive 89/654/EEC

Source: Council Directive 89/654/EEC of 30 November 1989 concerning the minimum safety
and health requirements for the workplace (the first individual directive within the
meaning of Art. 16(1) of Directive 89/391/EEC), OJ L 393, 30.12.1989, p. 1, ELI
<http://data.europa.eu/eli/dir/1989/654/oj>, consolidated version 01989L0654-20190726
(Directive (EU) 2019/1243 on delegation), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the first individual directive of the 89/391 family.
* Art. 2: the definition of the workplace, the premises of the undertaking and any other
  place within the undertaking's area.
* Art. 3: workplaces used for the first time after 31 December 1992 satisfy Annex I.
* Art. 4: workplaces already in use before 1 January 1993 satisfy Annex II three years
  after that date at the latest, 1 January 1996.
* Art. 5: modifications, extensions and conversions after 31 December 1992 are brought
  in line with Annex I.
* Art. 6: four general employer duties: exits clear, maintenance and repair, cleaning,
  safety equipment maintained.
* Art. 7 and Art. 8: information and consultation of workers (Arts. 10 and 11 of
  Directive 89/391/EEC).
* Art. 9, 9a and 9b: amendment of the Annexes by delegated acts, five years from
  26 July 2019, report nine months before the end, tacit extension unless opposed within
  three months, revocation, objection within two months extended by two; Art. 9b the
  urgency procedure, the act entering into force without delay and repealed on
  objection.
* Art. 10: transposition by 31 December 1992, and by 31 December 1994 for the Hellenic
  Republic.
* Art. 11: addressees.
* Annexes I and II: the minimum requirements for new and existing workplaces.

Assumptions: none. Not modelled: the detailed requirements of Annexes I and II.
-/

namespace EuLaw.Social.Workplace

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## First directive and workplace definition (Arts. 1 and 2) -/

/-- Art. 1: the Directive is the first individual directive under Art. 16(1) of
    89/391. -/
def individualDirectiveNumber : Nat := 1

/-- Art. 1: the first is numbered one. -/
theorem first_is_one : individualDirectiveNumber = 1 := rfl

/-- Art. 2: the two parts of the workplace's area: the premises and any other place. -/
def workplaceParts : List String := ["premises of the undertaking or establishment",
                                     "any other place within the area"]

/-- Art. 2: two. -/
theorem workplace_parts_count : workplaceParts.length = 2 := rfl

/-! ## Applying which Annex (Arts. 3 to 5) -/

/-- Arts. 3 and 4: new workplaces follow Annex I, existing ones Annex II. -/
inductive UseKind where
  /-- Used for the first time after 31 December 1992 (Art. 3).
      A modification after that date (Art. 5) is treated like a new workplace. -/
  | newWorkplace
  /-- Already in use before 1 January 1993 (Art. 4). -/
  | existingWorkplace
  deriving DecidableEq, Repr

/-- Arts. 3 to 5: the Annex applicable to each kind. -/
def annexFor : UseKind → String
  | .newWorkplace => "Annex I"
  | .existingWorkplace => "Annex II"

/-- Art. 3: the new workplaces follow Annex I. -/
theorem new_annex : annexFor .newWorkplace = "Annex I" := rfl

/-- Art. 4: the existing workplaces follow Annex II. -/
theorem existing_annex : annexFor .existingWorkplace = "Annex II" := rfl

/-- Art. 4: existing workplaces had three years from 1 January 1993 to comply, so by
    1 January 1996. -/
def existingWorkplacesDeadline : Date := (⟨1993, 1, 1⟩ : Date).addMonths 36

/-- Art. 4: the deadline is 1 January 1996. -/
theorem existing_deadline_eq : existingWorkplacesDeadline = ⟨1996, 1, 1⟩ := by decide

/-! ## General requirements (Art. 6) -/

/-- Art. 6: the four general duties of the employer. -/
def generalDuties : List String :=
  ["traffic routes and exits kept clear", "maintenance and rapid repair",
   "cleaning to an adequate hygiene level", "maintenance and checking of safety equipment"]

/-- Art. 6: four duties. -/
theorem general_duties_count : generalDuties.length = 4 := rfl

/-- Art. 6: the first duty is absolute in time (`at all times`), unlike the others. -/
theorem exits_always : generalDuties[0]? = some "traffic routes and exits kept clear" := rfl

/-! ## Delegation and transposition (Arts. 9a and 10) -/

/-- Art. 9a(2): the delegation runs for five years from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 9a(2): the end of the period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths 60

/-- Art. 9a(2): the report is due by 26 October 2023. -/
def reportDeadline : Date := delegationFrom.addMonths 51

/-- Art. 9a(2): the opposition is due by 26 April 2024. -/
def oppositionDeadline : Date := delegationFrom.addMonths 57

/-- Art. 9a(2): the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ reportDeadline = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline = ⟨2024, 4, 26⟩ := by decide

/-- Art. 9a(6): the objection period of two months, extended once by two months. -/
def objectionMaxMonths : Nat := 4

/-- Art. 9b: under urgency, the act applies unless objected, and is repealed on objection. -/
def urgencyOutcome (objected : Bool) : String :=
  if objected then "repealed" else "applies"

/-- Art. 9b(1): no objection, the act applies. -/
theorem urgency_applies : urgencyOutcome false = "applies" := rfl

/-- Art. 9b(2): an objection repeals it. -/
theorem urgency_repealed : urgencyOutcome true = "repealed" := rfl

/-- Art. 10(1): the general transposition deadline, 31 December 1992. -/
def generalTransposition : Date := ⟨1992, 12, 31⟩

/-- Art. 10(1): the Hellenic Republic's later deadline, 31 December 1994. -/
def hellenicTransposition : Date := ⟨1994, 12, 31⟩

/-- Art. 10(1): the Greek deadline is two years later. -/
theorem greece_later : hellenicTransposition.toDays = generalTransposition.toDays + 730 := by
  decide

/-- Art. 10(1): whether a transposition date is in time for a Member State, Greece
    excepted. -/
def transposedBy (hellenic : Bool) (d : Date) : Bool :=
  if hellenic then decide (d.toDays ≤ hellenicTransposition.toDays)
  else decide (d.toDays ≤ generalTransposition.toDays)

/-- Art. 10(1): 31 December 1994 is late for the other States. -/
theorem other_late_in_1994 : transposedBy false ⟨1994, 12, 31⟩ = false := by decide

/-- Art. 10(1): 31 December 1994 is in time for Greece. -/
theorem greece_in_time : transposedBy true ⟨1994, 12, 31⟩ = true := by decide

end EuLaw.Social.Workplace
