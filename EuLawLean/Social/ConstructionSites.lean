import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Minimum safety and health requirements at construction sites: Directive 92/57/EEC

Source: Council Directive 92/57/EEC of 24 June 1992 on the implementation of minimum
safety and health requirements at temporary or mobile construction sites (the eighth
individual directive within the meaning of Art. 16(1) of Directive 89/391/EEC), OJ L 245,
26.8.1992, p. 6, ELI <http://data.europa.eu/eli/dir/1992/57/oj>, consolidated version
01992L0057-20190726 (Directive (EU) 2019/1243 on delegation), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the eighth individual directive, with the site definition of Art. 2(a).
* Art. 2: the definitions, among them the two coordinators for safety and health matters,
  one at the project preparation stage (Art. 5) and one at the execution stage (Art. 6).
* Art. 3(1): a coordinator is appointed for any site on which more than one contractor is
  present.
* Art. 3(2): a safety and health plan is drawn up before the site is set up.
* Art. 3(3): a prior notice, per Annex III, to the competent authorities where the work is
  scheduled to last longer than 30 working days with more than 20 workers occupied
  simultaneously, or where the volume of work exceeds 500 person-days.
* Art. 4: the project preparation stage principles.
* Art. 5: the coordinator's duties at the preparation stage, including the plan.
* Art. 6: the coordinator's duties at the execution stage.
* Art. 7: the responsibilities of the client, the project supervisor and the coordinator.
* Art. 8: the application to the self-employed.
* Art. 9: the employers' obligations, with Annex IV applying to the site requirements.
* Art. 10: the obligations of the self-employed and of other groups of persons.
* Art. 11: information of workers.
* Art. 12: consultation.
* Art. 13, 13a and 13b: amendment of the Annexes by delegated acts, five years from
  26 July 2019, report nine months before the end, tacit extension unless opposed within
  three months, revocation, objection within two months extended by two, urgency.
* Art. 13b: the urgency procedure for the delegated acts.
* Art. 14: transposition by 31 December 1993.
* Art. 15: addressees, the Member States.
* Annexes I to IV: the works list, the works involving particular risks, the content of
  the prior notice, and the minimum site requirements.

Assumptions: none. Not modelled: the content of Annexes I, II and IV beyond their roles.
-/

namespace EuLaw.Social.ConstructionSites

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Art. 1: the eighth individual directive under Art. 16(1) of 89/391. -/
def individualDirectiveNumber : Nat := 8

/-- Art. 1: the eighth is numbered eight. -/
theorem eighth_is_eight : individualDirectiveNumber = 8 := rfl

/-! ## Coordinators (Arts. 2 and 3) -/

/-- Art. 2: the two coordinator roles. -/
inductive CoordinatorRole where
  /-- At the project preparation stage (Art. 5). -/
  | preparationStage
  /-- At the project execution stage (Art. 6). -/
  | executionStage
  deriving DecidableEq, Repr

/-- Art. 2: two roles. -/
def coordinatorRoles : List CoordinatorRole := [.preparationStage, .executionStage]

/-- Art. 2: two. -/
theorem role_count : coordinatorRoles.length = 2 := rfl

/-- Art. 3(1): a coordinator is required where more than one contractor is present. -/
def coordinatorsRequired (contractors : Nat) : Bool := decide (1 < contractors)

/-- Art. 3(1): with one contractor, none is required. -/
theorem no_coordinator_single : coordinatorsRequired 1 = false := by decide

/-- Art. 3(1): with two, one is. -/
theorem coordinator_two : coordinatorsRequired 2 = true := by decide

/-! ## Prior notice (Art. 3(3)) -/

/-- Art. 3(3): the prior notice for a site with its scheduled days, simultaneous workers
    and total volume in person-days. -/
def noticeRequired (days workers personDays : Nat) : Bool :=
  (decide (30 < days) && decide (20 < workers)) || decide (500 < personDays)

/-- Art. 3(3): exactly 30 working days, with many workers and 500 person-days, is not
    enough. -/
theorem notice_day_boundary : noticeRequired 30 50 500 = false := by decide

/-- Art. 3(3): 31 days with exactly 20 workers is not enough by the first limb. -/
theorem notice_worker_boundary :
    noticeRequired 31 20 0 = false := by decide

/-- Art. 3(3): 31 days with 21 workers requires the notice. -/
theorem notice_first_limb : noticeRequired 31 21 0 = true := by decide

/-- Art. 3(3): exactly 500 person-days is not more than 500. -/
theorem notice_volume_boundary : noticeRequired 1 1 500 = false := by decide

/-- Art. 3(3): 501 person-days requires the notice, whatever the days and workers. -/
theorem notice_volume_limb : noticeRequired 1 1 501 = true := by decide

/-- Art. 3(3): a short, thinly-staffed site with a big volume is caught by the second
    limb. -/
theorem either_limb : noticeRequired 5 2 600 = true := by decide

/-! ## Responsibilities (Arts. 5 to 9) -/

/-- Art. 5 and Art. 6: the plan at the preparation stage is drawn up and at the execution
    stage applied and adapted. -/
inductive PlanStage where
  | drawnUp
  | appliedAndAdapted
  deriving DecidableEq, Repr

/-- Arts. 5 and 6: the two plan stages. -/
def planStages : List PlanStage := [.drawnUp, .appliedAndAdapted]

/-- Arts. 5 and 6: two. -/
theorem plan_stage_count : planStages.length = 2 := rfl

/-- Arts. 3, 7, 8 and 9: the chain of responsible actors. -/
def responsibleActors : List String :=
  ["client or project supervisor", "coordinator", "employers", "self-employed"]

/-- Four actors. -/
theorem actor_count : responsibleActors.length = 4 := rfl

/-- Art. 10: the other groups of persons covered by the Directive. -/
def otherGroups : List String := ["self-employed", "other groups of persons"]

/-- Art. 10: two. -/
theorem other_groups_count : otherGroups.length = 2 := rfl

/-- Art. 8: the self-employed are covered when they work on the site. -/
def selfEmployedCovered (onSite : Bool) : Bool := onSite

/-- Art. 8: on the site, they are covered. -/
theorem self_employed_on_site : selfEmployedCovered true = true := rfl

/-- Art. 8: elsewhere, not. -/
theorem self_employed_elsewhere : selfEmployedCovered false = false := rfl

/-! ## Annexes (Arts. 2, 3 and 9) -/

/-- The four Annexes, with their roles. -/
def annexes : List (String × String) :=
  [("I", "building and civil engineering works (Art. 2(a))"),
   ("II", "work involving particular risks (Art. 2(b))"),
   ("III", "content of the prior notice (Art. 3(3))"),
   ("IV", "minimum site requirements (Art. 9(a))")]

/-- Four Annexes. -/
theorem annex_count : annexes.length = 4 := rfl

/-- The prior-notice Annex is the third. -/
theorem notice_annex : annexes[2]? = some ("III", "content of the prior notice (Art. 3(3))") :=
  rfl

/-! ## Delegation and transposition (Arts. 13a and 14) -/

/-- Art. 13a(2): five years of delegation from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 13a(2): the end of the first period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths 60

/-- Art. 13a(2): the report by 26 October 2023. -/
def reportDeadline : Date := delegationFrom.addMonths 51

/-- Art. 13a(2): the opposition by 26 April 2024. -/
def oppositionDeadline : Date := delegationFrom.addMonths 57

/-- Art. 13a(2): the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ reportDeadline = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline = ⟨2024, 4, 26⟩ := by decide

/-- Art. 14(1): transposition by 31 December 1993. -/
def transpositionDeadline : Date := ⟨1993, 12, 31⟩

/-- Art. 14(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 14(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨1993, 12, 31⟩ = true := by decide

/-- Art. 14(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨1994, 1, 1⟩ = false := by decide

/-- Art. 13a(6): the objection period of two months, extended once by two. -/
def objectionMaxMonths : Nat := 4

/-- Art. 13b: under urgency the act applies unless objected, and is repealed on
    objection. -/
def urgencyOutcome (objected : Bool) : String :=
  if objected then "repealed" else "applies"

/-- Art. 13b(1): no objection, the act applies. -/
theorem urgency_applies : urgencyOutcome false = "applies" := rfl

/-- Art. 13b(2): an objection repeals it. -/
theorem urgency_repealed : urgencyOutcome true = "repealed" := rfl

end EuLaw.Social.ConstructionSites
