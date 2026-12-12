import EuLawLean.Climate.CarbonCertification
import EuLawLean.Institutions.Comitology

/-!
# Certification schemes, review dates and delegated powers

Regulation (EU) 2024/3012, OJ L of 6 December 2024, CELEX 32024R3012.
<https://eur-lex.europa.eu/eli/reg/2024/3012/oj/eng>
English text checked on 12 December 2026. Corrigenda (01) to (04) concern other languages.

Dates are valid civil dates. Calendar validity and minimum intervals between
reviews use anniversary dates. For procedural periods running from an event
the Regulation 1182/71 calculation takes a list of applicable holidays.
-/

namespace EuLaw.Climate.CarbonRemovals

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-- Art. 4(9). At least every five years the Commission must review the
standardised baseline. An update is required only where appropriate. -/
def baselineReviewBy (last : Date) : Date := last.addMonths 60

/-- Art. 4(9). On the actual day of entry into force the new baseline does
not yet apply to an activity starting that day. -/
def updatedBaselineApplies (methodEntry activityStart : Date) : Bool :=
  decide (methodEntry < activityStart)

/-- Art. 4(9). A current period cannot acquire the new standardised baseline
merely because monitoring continues after the change. -/
theorem baseline_not_retroactive {start change : Date} (h : start ≤ change) :
    updatedBaselineApplies change start = false := by
  exact decide_eq_false (Nat.not_lt.mpr h)

/-- Art. 9(3). A more frequent audit specified by the method shortens the
maximum interval. The input date is the next method deadline, if any. -/
def recertificationBy (last : Date) (methodDeadline : Option Date) : Date :=
  let limit := last.addMonths 60
  match methodDeadline with
  | none => limit
  | some d => if d < limit then d else limit

/-- Art. 9(3). Even a longer schedule cannot push re-certification past five years. -/
theorem five_year_cap (last : Date) (methodDeadline : Option Date) :
    recertificationBy last methodDeadline ≤ last.addMonths 60 := by
  cases methodDeadline with
  | none => exact Nat.le_refl _
  | some d =>
    unfold recertificationBy
    dsimp
    split
    · exact Nat.le_of_lt (by assumption)
    · exact Nat.le_refl _

/-- Art. 9(2)-(3), Art. 14(1). The confidential version of an audit report
is a summary, whereas the annual operations report may be aggregated. -/
inductive Publication where
  | full | summary | aggregated
  deriving DecidableEq, Repr

/-- Art. 9(2)-(3). Review by the scheme precedes publication of the report.
The certificate itself remains public, including when a summary is necessary. -/
def auditPublication (confidentialityRequiresSummary : Bool) : Publication :=
  if confidentialityRequiresSummary then .summary else .full

/-- Art. 10(4). The supervisor can request all necessary information. A
non-conformity triggers immediate notice to the body and scheme and publication. -/
structure SupervisionDuties where
  provideAuditDetails : Bool
  notifyBodyAndScheme : Bool
  publishNonconformity : Bool
  deriving DecidableEq, Repr

/-- Art. 10(4). A finding triggers disclosure even absent an information request. -/
def supervisionDuties (request finding : Bool) : SupervisionDuties :=
  ⟨request, finding, finding⟩

/-- Art. 11(2)-(4). Selected publication duties applicable to recognised
schemes, with the register of bodies refreshed at least annually. -/
structure Disclosures where
  transparentFeesOnWebsite : Bool
  accessibleComplaintsAndAppeals : Bool
  proceduresInRegistry : Bool
  allBodiesListed : Bool
  accreditorOrRecogniserListed : Bool
  supervisorListed : Bool
  lastPublication : Date
  deriving Repr

/-- Art. 11(2), (4). The annual interval is measured from the preceding publication. -/
def Disclosures.current (r : Disclosures) (day : Date) : Bool :=
  r.transparentFeesOnWebsite && r.accessibleComplaintsAndAppeals &&
    r.proceduresInRegistry && r.allBodiesListed && r.accreditorOrRecogniserListed &&
    r.supervisorListed && decide (r.lastPublication ≤ day ∧ day ≤ r.lastPublication.addMonths 12)

/-- Art. 12(2). The fee implementing act is adopted in the last quarter
preceding the calendar year of application. -/
def feeWindow (applicationYear : Nat) (adoption : Date) : Bool :=
  adoption.year + 1 == applicationYear && 10 ≤ adoption.month && adoption.month ≤ 12

/-- Art. 13(1). A recognition decision, with its first effective day, last
valid day and any earlier withdrawal effective from the given date. -/
structure Recognition where
  start : Date
  last : Date
  withdrawnFrom : Option Date
  deriving Repr

/-- Art. 13(1), (3). Reject a purported recognition longer than five years.
Treat the fifth anniversary as the latest permissible last day. -/
def Recognition.valid (r : Recognition) (day : Date) : Bool :=
  decide (r.start ≤ day ∧ day ≤ r.last ∧ r.last ≤ r.start.addMonths 60) &&
    r.withdrawnFrom.all (fun d => decide (day < d))

/-- Art. 13(2). Public and private schemes have different notifying parties. -/
inductive Notifier where
  | memberState | legalRepresentative
  deriving DecidableEq, Repr

/-- Art. 13(2). Party notifying the recognition application to the Commission. -/
def notifier (publicScheme : Bool) : Notifier :=
  if publicScheme then .memberState else .legalRepresentative

/-- Art. 13(3). A substantiated concern requires investigation and action.
Repeal for failure to implement the rules requires appropriate consultation. -/
def recognitionResponse (substantiated failure consulted : Bool) : Bool × Bool :=
  (substantiated, failure && consulted)

/-- Art. 14(1). The deadline and calendar year covered by an annual report.
Assess recognition and at least twelve months of operation as of the fixed
30 April deadline. The report includes fraud and remedial action. -/
def annualReport (r : Recognition) (started : Date) (year : Nat) : Option (Date × Nat) :=
  let deadline := Date.mk year 4 30
  if r.valid deadline && decide (started.addMonths 12 ≤ deadline)
  then some (deadline, year - 1) else none

/-- Art. 14(1). Use aggregated public reporting only when necessary to
preserve confidentiality of commercially sensitive information. -/
def annualPublication (confidentialityRequiresAggregation : Bool) : Publication :=
  if confidentialityRequiresAggregation then .aggregated else .full

/-- Art. 15(1)-(2). These are the only two Annex amendments authorised here. -/
inductive Annex where
  | methodology | certificate | registry
  deriving DecidableEq, Repr

/-- Art. 15. Technical progress can justify adaptation of I or II.
New activity types and scientific progress concern I alone. -/
def amendmentAllowed (annex : Annex) (emergingActivity scientific technical : Bool) : Bool :=
  match annex with
  | .methodology => emergingActivity || scientific || technical
  | .certificate => technical
  | .registry => false

/-- Art. 8(2) and Art. 16(2). Methodology, registry and Annex powers are
conferred indefinitely from 26 December 2024. The end, if any, is the effective
revocation date of that particular power by Parliament or Council. -/
def delegationActive (onDay : Date) (revokedFrom : Option Date) : Bool :=
  decide (entryIntoForce ≤ onDay) && revokedFrom.all fun d => decide (onDay < d)

/-- Art. 16(3). Revocation takes effect on the day after publication or a
specified later date. This affects the power to adopt further acts only. -/
def revocationEffective (publication : Date) (specified : Option Date) : Date :=
  let next := publication.addDays 1
  match specified with
  | none => next
  | some d => if next < d then d else next

/-- Art. 16(4)-(6). Inputs concern timely action by the two institutions.
An objection and early clearance from the same institution are inconsistent,
so an objection takes precedence. -/
structure Scrutiny where
  notified : Date
  expertsConsultedBeforeAdoption : Bool
  simultaneousNotification : Bool
  parliamentExtends : Bool
  councilExtends : Bool
  parliamentObjects : Bool
  councilObjects : Bool
  parliamentClearedEarly : Bool
  councilClearedEarly : Bool
  deriving Repr

/-- Art. 16(6). Either institution can obtain the single two-month extension.
Compute a four-month period from the original notification if extended. -/
def Scrutiny.lastDay (s : Scrutiny) (holidays : List Date) : Nat :=
  periodEnd holidays s.notified
    (.months (if s.parliamentExtends || s.councilExtends then 4 else 2))

/-- Art. 16(4)-(6). Procedural clearance as of the beginning of a day. Supply
only responses already received. This does not substitute for publication or
any later entry date specified in the act. -/
def Scrutiny.cleared (s : Scrutiny) (holidays : List Date) (day : Date) : Bool :=
  s.expertsConsultedBeforeAdoption && s.simultaneousNotification &&
    decide (s.notified ≤ day) && !s.parliamentObjects && !s.councilObjects &&
    ((s.parliamentClearedEarly && s.councilClearedEarly) ||
      decide (s.lastDay holidays < day.toDays))

/-- Art. 16(6). A timely objection by either institution defeats clearance. -/
theorem objection_blocks (s : Scrutiny) (holidays : List Date) (day : Date)
    (h : s.parliamentObjects = true ∨ s.councilObjects = true) :
    s.cleared holidays day = false := by
  rcases h with hp | hc
  · simp [Scrutiny.cleared, hp]
  · simp [Scrutiny.cleared, hc]

/-- Art. 17. Apply the examination procedure in Art. 5 of Regulation 182/2011
to the Climate Change Committee. All Member States participate. This act adds
no special no-opinion bar. Other bars depend on the subject of the draft. -/
def committeeOutcome (subject : Comitology.Subject) (ballot : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome {subject := subject} ballot

/-- Art. 18(2). Initial Commission application report to Parliament and Council. -/
def initialReportBy : Date := ⟨2027, 12, 27⟩

/-- Art. 18(2). Follow-up reports are tied to the actual outcome of a subsequent
Paris Agreement global stocktake. -/
def stocktakeReportBy (holidays : List Date) (outcome : Date) : Date :=
  periodEndDate holidays outcome (.months 6)

/-- Art. 18(3)-(4). Common deadline for the agricultural review (enteric
fermentation and manure management) and assessment of Paris Art. 6 alignment.
Neither an assessment nor a proposal extends the scope by itself. -/
def assessmentsBy : Date := ⟨2026, 7, 31⟩

end EuLaw.Climate.CarbonRemovals
