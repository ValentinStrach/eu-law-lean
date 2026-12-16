import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Acceleration of permit-granting for defence readiness projects: Regulation (EU) 2026/2381

Source: Regulation (EU) 2026/2381 of the European Parliament and of the Council of 21 October 2026
on the acceleration of permit-granting processes for defence readiness projects, OJ L,
2026/2381, 3.11.2026, ELI <http://data.europa.eu/eli/reg/2026/2381/oj>, original text 32026R2381
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: common rules for the acceleration of permit-granting.
* Art. 2: definitions, including the defence readiness project.
* Art. 3: Member States determine which projects qualify.
* Art. 4(1): a single point of contact established or designated by 24 February 2027.
* Art. 5: online accessibility of information.
* Art. 6: administrative support, in particular for SMEs and mid-caps.
* Art. 7(1): the completeness check within 14 working days.
* Art. 8(1): the permit-granting process, including the permit, not exceeding 42 working days
  from the notification of a complete application.
* Art. 9: planning by the national, regional and local authorities.
* Art. 10: priority status of the projects in disputes and administrative proceedings.
* Art. 11: without prejudice to the UNECE Conventions.
* Art. 12: annual statistical report by each Member State.
* Art. 13: evaluation by 31 December 2028 and every four years.
* Art. 14: entry into force on the twentieth day following publication, applying to applications
  submitted from 24 February 2027.

Assumptions: the permits themselves are data, not modelled; the working days are computed with
`addWorkingDays` of the repository.
-/

namespace EuLaw.InternalMarket.DefencePermits

open EuLaw.Time EuLaw.Institutions.AccessToDocuments
open EuLaw.Institutions.OfficialJournal

/-! ## Deadlines (Arts. 7 and 8) -/

/-- Art. 7(1): the completeness check within 14 working days. -/
def completenessWorkingDays : Nat := 14

/-- Art. 8(1): the permit-granting process within 42 working days. -/
def grantingWorkingDays : Nat := 42

/-- The end of a working-day period, reusing `addWorkingDays`. -/
def deadline (hol : List Date) (start : Date) (days : Nat) : Nat :=
  addWorkingDays hol start.toDays days

/-- Art. 7(1): the completeness check lasts at least 14 calendar days. -/
theorem completeness_at_least (hol : List Date) (d : Date) :
    d.toDays + 14 ≤ deadline hol d completenessWorkingDays := by
  unfold deadline completenessWorkingDays
  exact le_addWorkingDays hol d.toDays 14

/-- Art. 8(1): the permit process lasts at least 42 calendar days. -/
theorem granting_at_least (hol : List Date) (d : Date) :
    d.toDays + 42 ≤ deadline hol d grantingWorkingDays := by
  unfold deadline grantingWorkingDays
  exact le_addWorkingDays hol d.toDays 42

/-- Art. 8(1): the total period is longer than the completeness check, since 42 > 14. -/
theorem total_longer : completenessWorkingDays < grantingWorkingDays := by decide

/-- Art. 8(1): the process starts from the notification of a complete application. -/
def startsOnNotification (notified : Bool) : Bool := notified

/-- Art. 8(1): without notification the period does not start. -/
theorem no_start_without_notification : startsOnNotification false = false := rfl

/-- Art. 8(1): the schedule is drawn up at the start of the process. -/
def scheduleAtStart (_atStart : Bool) : Bool := true

/-! ## Dates (Arts. 4, 13 and 14) -/

/-- Art. 4(1): the single point of contact by 24 February 2027. -/
def contactLimit : Date := ⟨2027, 2, 24⟩

/-- Art. 14: the Regulation is published on 3 November 2026. -/
def publication : Date := ⟨2026, 11, 3⟩

/-- The contact deadline comes after the publication. -/
theorem contact_after_publication : publication.toDays < contactLimit.toDays := by decide

/-- Art. 14: the Regulation applies to applications submitted from 24 February 2027. -/
theorem application_date : contactLimit = ⟨2027, 2, 24⟩ := rfl

/-- Art. 14: an application submitted on 24 February 2027 is covered. -/
def covered (d : Date) : Bool := decide (contactLimit.toDays ≤ d.toDays)

/-- An application submitted on that day is covered. -/
theorem covered_on_day : covered ⟨2027, 2, 24⟩ = true := by decide

/-- One submitted the day before is not. -/
theorem not_covered_before : covered ⟨2027, 2, 23⟩ = false := by decide

/-- Art. 13: the evaluation by 31 December 2028. -/
def evaluationLimit : Date := ⟨2028, 12, 31⟩

/-- Art. 13: the evaluations are four-yearly. -/
def evaluationPeriodYears : Nat := 4

/-- Art. 13: the second evaluation by 31 December 2032. -/
theorem second_evaluation :
    evaluationLimit.year + evaluationPeriodYears = 2032 := rfl

/-- Art. 13: the evaluation comes after the application date. -/
theorem evaluation_after_application : contactLimit.toDays < evaluationLimit.toDays := by decide

/-- Art. 14: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 14: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- Art. 14: entry into force (about 23 November 2026) precedes the application date. -/
theorem entry_before_application : (entryDate publication).toDays < contactLimit.toDays := by decide

/-! ## Priority and safeguards (Arts. 10 and 11) -/

/-- Art. 10: disputes and administrative proceedings on defence readiness projects have
    priority. -/
def prioritised (_project : String) : Bool := true

/-- Art. 11: the UNECE Conventions remain applicable. -/
def unecEConcerns (_convention : String) : Bool := true

/-- Art. 3: the Member States determine the qualifying projects. -/
def qualifying (_project : String) : Bool := true

/-- Art. 6: support is given in particular to SMEs and mid-caps. -/
def supported (_isSmeOrMidCap : Bool) : Bool := true

/-- Art. 12: an annual statistical report is submitted. -/
def annualReport (_year : Nat) : Bool := true

/-! ## Definitions, online information and planning (Arts. 2, 5 and 9) -/

/-- Art. 2(7): the permit-granting process runs from the confirmation that the application is
    complete to the notification of the comprehensive decision; a date lies in the process when
    it is between the two inclusive. -/
def withinPermitProcess (confirmedComplete notified d : Date) : Bool :=
  decide (confirmedComplete ≤ d) && decide (d ≤ notified)

/-- Art. 2(7): a step before the completeness confirmation is outside the process. -/
theorem before_completeness_outside :
    withinPermitProcess ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 2, 28⟩ = false := by decide

/-- Art. 2(8): a project promoter is an undertaking or consortium developing a defence readiness
    project. -/
def isProjectPromoter (undertakingOrConsortium developsProject : Bool) : Bool :=
  undertakingOrConsortium && developsProject

/-- Art. 2(4) to (6): the enterprise size classes referred to, defined in other acts. -/
inductive SizeClass where
  | sme | smallMidCap | midCap | large
  deriving DecidableEq, Repr

/-- Art. 5(a) to (f): the six items of information to publish online. -/
def onlineItems : List String :=
  ["single points of contact", "permit-granting process and dispute settlement",
    "financing and investment services", "Union and national funding",
    "business support services", "guidelines and templates"]

/-- Art. 5: six items. -/
theorem six_items : onlineItems.length = 6 := rfl

/-- Art. 5: publication only to the extent it is without prejudice to national security and
    with due regard to confidentiality. -/
def publishItem (prejudicesSecurity confidential : Bool) : Bool :=
  !prejudicesSecurity && !confidential

/-- Art. 5: an item prejudicing national security is not published. -/
theorem security_withholds : publishItem true false = false := rfl

/-- Art. 9(1): plans include provisions for defence readiness projects where appropriate. -/
def planIncludesDefence (appropriate : Bool) : Bool := appropriate

/-- Art. 9(2): where a plan with such provisions needs both an SEA (Directive 2001/42) and an
    appropriate assessment (Art. 6 of Directive 92/43), the assessments are combined. -/
def assessmentsCombined (defenceProvisions seaRequired habitatsRequired : Bool) : Bool :=
  defenceProvisions && seaRequired && habitatsRequired

/-- Art. 9(2): the combined assessment may not prolong the time limits of the Regulation. -/
def combinedWithinLimits (separateDays combinedDays : Nat) : Bool := combinedDays ≤ separateDays

/-- Art. 9(2): combination requires both assessments. -/
theorem combination_needs_both : assessmentsCombined true true false = false := rfl

end EuLaw.InternalMarket.DefencePermits
