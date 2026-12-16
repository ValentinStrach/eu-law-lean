import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Manual handling of loads: Council Directive 90/269/EEC

Source: Council Directive 90/269/EEC of 29 May 1990 on the minimum health and safety
requirements for the manual handling of loads where there is a risk particularly of back
injury to workers (the fourth individual directive within the meaning of Art. 16(1) of
Directive 89/391/EEC), OJ L 156, 21.6.1990, p. 9, ELI
<http://data.europa.eu/eli/dir/1990/269/oj>, consolidated version 01990L0269-20190726
(Directive (EU) 2019/1243 on delegation), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the fourth individual directive, with minimum requirements.
* Art. 2: `manual handling of loads` means any transporting or supporting of a load by
  one or more workers, including lifting, putting down, pushing, pulling, carrying and
  moving.
* Art. 3(1): the employer first avoids the manual handling, in particular with mechanical
  equipment; Art. 3(2) where it cannot be avoided, he assesses the risks, taking
  account of Annex I.
* Art. 4: workstation organisation, with the prior assessment of the health and safety
  conditions (Annex I).
* Art. 5: Annex II applies for the Art. 6(3)(b) and Arts. 14 and 15 of Directive
  89/391/EEC.
* Art. 6(1): information on the weight of a load and on the centre of gravity of the
  heaviest side of an eccentrically loaded package; Art. 6(2): training.
* Art. 7: consultation and participation of workers (Art. 11 of Directive 89/391/EEC).
* Art. 8 and Art. 8a: the Commission may amend the Annexes by delegated acts, for five
  years from 26 July 2019, report nine months before the end, tacit extension unless
  opposed within three months of the end of each period, revocation effective the day
  after publication, objection within two months extended by two months.
* Art. 8b: the urgency procedure.
* Art. 9: transposition by 31 December 1992.
* Art. 10: the Directive is addressed to the Member States.
* Annex I: four groups of reference factors: the characteristics of the load, the
  physical effort, the working environment and the requirements of the activity.
* Annex II: three individual risk factors: physical unsuitability, unsuitable clothing,
  footwear or personal effects, inadequate knowledge or training.

Assumptions: none. Not modelled: the detailed lists of Annex I beyond its four groups.
-/

namespace EuLaw.Social.ManualHandling

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definition and obligations (Arts. 1 to 4) -/

/-- Art. 1: the Directive is the fourth individual directive under Art. 16(1) of
    89/391. -/
def individualDirectiveNumber : Nat := 4

/-- Art. 2: the handling operations listed: transporting or supporting, with the five
    further named operations. -/
def handlingOperations : List String :=
  ["lifting", "putting down", "pushing", "pulling", "carrying", "moving"]

/-- Art. 2: six named operations. -/
theorem operation_count : handlingOperations.length = 6 := rfl

/-- Art. 2: whether an operation is manual handling. -/
def isHandling (op : String) : Bool := handlingOperations.contains op

/-- Art. 2: carrying is handling. -/
theorem carrying_is_handling : isHandling "carrying" = true := by decide

/-- Art. 2: an operation outside the list, such as driving, is not manual handling of a load. -/
theorem driving_is_not : isHandling "driving" = false := by decide

/-- Art. 3: the employer first avoids the handling with mechanical equipment, and
    assesses the risk only when it cannot be avoided. -/
inductive AvoidanceStep where
  /-- Mechanical or organizational means.
      The risk assessment (Annex I).
      The information and training (Art. 6). -/
  | mechanicalMeans
  | riskAssessment
  | informationAndTraining
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 6: the three steps of the obligation, in order. -/
def obligationSteps : List AvoidanceStep :=
  [.mechanicalMeans, .riskAssessment, .informationAndTraining]

/-- Art. 3: three steps, the avoidance first. -/
theorem steps_ordered : obligationSteps.head? = some .mechanicalMeans := rfl

/-- Art. 3(2): the risk assessment applies only where the handling could not be
    avoided. -/
def assessmentRequired (avoided : Bool) : Bool := !avoided

/-- Art. 3(2): avoided, no assessment.
    Otherwise, the assessment.
    -/
theorem assessment_when_not_avoided : assessmentRequired false = true := rfl

/-- Art. 3(2): avoided, nothing to assess. -/
theorem no_assessment_when_avoided : assessmentRequired true = false := rfl

/-- Art. 4: the two workstation duties: assess the conditions and reduce the back
    injury risk. -/
inductive WorkstationDuty where
  | assessConditions
  | reduceRisk
  deriving DecidableEq, Repr

/-- Art. 4: the two duties of points (a) and (b). -/
def workstationDuties : List WorkstationDuty := [.assessConditions, .reduceRisk]

/-- Art. 4: two duties. -/
theorem duty_count : workstationDuties.length = 2 := rfl

/-! ## Annexes and information (Arts. 5 and 6) -/

/-- Annex I: the four groups of reference factors. -/
def annexIGroups : List String :=
  ["characteristics of the load", "physical effort", "working environment",
   "requirements of the activity"]

/-- Annex I: four groups. -/
theorem annexI_count : annexIGroups.length = 4 := rfl

/-- Annex II: the three individual risk factors. -/
def annexIIFactors : List String :=
  ["physically unsuited", "unsuitable clothing, footwear or personal effects",
   "inadequate knowledge or training"]

/-- Annex II: three factors. -/
theorem annexII_count : annexIIFactors.length = 3 := rfl

/-- Art. 6(1): the two pieces of information on the load. -/
def loadInformation : List String := ["weight of the load",
  "centre of gravity of the heaviest side when eccentrically loaded"]

/-- Art. 6(1): two pieces. -/
theorem load_information_count : loadInformation.length = 2 := rfl

/-- Art. 6(2): the training covers both Annexes. -/
def trainingAnnexes : List String := ["I", "II"]

/-- Art. 6(2): two Annexes. -/
theorem training_annexes_count : trainingAnnexes.length = 2 := rfl

/-! ## Delegation and final provisions (Arts. 8 to 10) -/

/-- Art. 8a(2): the delegation runs for five years from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 8a(2): the delegation period in months. -/
def delegationMonths : Nat := 60

/-- Art. 8a(2): the end of the first period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths delegationMonths

/-- Art. 8a(2): the report is due by 26 October 2023, nine months before the end. -/
def reportDeadline : Date := delegationFrom.addMonths (delegationMonths - 9)

/-- Art. 8a(2): the opposition is due by 26 April 2024, three months before the end. -/
def oppositionDeadline : Date := delegationFrom.addMonths (delegationMonths - 3)

/-- Art. 8a(2): the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ reportDeadline = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline = ⟨2024, 4, 26⟩ := by decide

/-- Art. 8a(2): the report precedes the opposition. -/
theorem report_before_opposition : reportDeadline.toDays < oppositionDeadline.toDays := by
  decide

/-- Art. 8a(6): the objection period of two months, extended once by two months. -/
def objectionMaxMonths : Nat := 4

/-- Art. 8a(3): a revocation takes effect the day after publication of the
    decision. -/
def revocationEffective (publication : Date) : Date := publication.addDays 1

/-- Art. 8a(3): a revocation published on 1 March 2026 takes effect on 2 March
    2026. -/
theorem revocation_2026 : revocationEffective ⟨2026, 3, 1⟩ = ⟨2026, 3, 2⟩ := by decide

/-- Art. 8b(1): under the urgency procedure, a delegated act enters into force without
    delay and applies unless objected.
    Art. 8b(2): on objection, the Commission repeals it immediately.
    -/
def urgencyOutcome (objected : Bool) : String :=
  if objected then "repealed" else "applies"

/-- Art. 8b: no objection, the act applies. -/
theorem urgency_applies : urgencyOutcome false = "applies" := rfl

/-- Art. 8b: objection, immediately repealed. -/
theorem urgency_repealed : urgencyOutcome true = "repealed" := rfl

/-- Art. 9(1): the transposition deadline, 31 December 1992. -/
def transpositionDeadline : Date := ⟨1992, 12, 31⟩

/-- Art. 9(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 9(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨1992, 12, 31⟩ = true := by decide

/-- Art. 9(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨1993, 1, 1⟩ = false := by decide

end EuLaw.Social.ManualHandling
