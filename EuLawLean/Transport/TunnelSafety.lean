import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Minimum safety requirements for tunnels in the trans-European road network:
Directive 2004/54/EC

Source: Directive 2004/54/EC of the European Parliament and of the Council of 29 April 2004
on minimum safety requirements for tunnels in the trans-European road network, OJ L 167,
30.4.2004, p. 39, ELI <http://data.europa.eu/eli/dir/2004/54/oj>, consolidated version of
7 August 2009 (`02004L0054-20090807`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Directive applies to tunnels longer than 500 metres, protecting human life,
  the environment and tunnel installations.
* Art. 2: the trans-European road network, emergency services and tunnel length (the
  longest traffic lane on the fully enclosed part) defined.
* Art. 3(2): alternative risk-reduction measures are accepted only where protection is
  equivalent or improved, and not for design-stage tunnels.
* Art. 4: one administrative authority per tunnel, or a joint authority or two with prior
  agreement for a tunnel in two Member States; operation may be suspended when the safety
  requirements are not met.
* Art. 5(3): the incident report goes to the Safety Officer, the administrative authority
  and the emergency services within one month.
* Art. 6(1): the Safety Officer is independent and takes no instruction on safety issues.
* Art. 7: the inspection entity is functionally independent from the Tunnel Manager, and
  the administrative authority may perform the function.
* Art. 8: the authority is notified by 1 May 2006 and its changes within three months.
* Arts. 9 and 10: the design-approval cut-off of 1 May 2006.
* Art. 11: existing tunnels (open by 30 April 2006) assessed by 30 October 2006, Member
  State report by 30 April 2007, refurbishment finished by 30 April 2014, extendable by
  five years where the tube length ratio exceeds the European average.
* Art. 12(2): inspections at most six years apart.
* Art. 13: risk analyses by a body independent from the Tunnel Manager.
* Art. 14: the Commission notifies a derogation application within one month, and it is
  granted if no objection is made within three months.
* Art. 15: reports every two years, by the end of September of the following year.
* Art. 17: the committee procedure, with a three-month period.
* Art. 18: transposition by 30 April 2006, exactly two years after publication.
* Art. 19: entry into force on the date of publication, 30 April 2004.
* Art. 20: addressed to the Member States.

Assumptions: none. Not modelled: the safety measures of Annex I, the commissioning and
safety documentation of Annex II, and the detailed roles of the Annexes, which keep the
act partial.
-/

namespace EuLaw.Transport.TunnelSafety

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1(2): tunnels longer than 500 metres. -/
def inScope (lengthM : Nat) : Bool :=
  lengthM > 500

/-- At 500 m the tunnel is not in scope. -/
theorem scope_500 : inScope 500 = false := by decide

/-- At 501 m it is. -/
theorem scope_501 : inScope 501 = true := by decide

/-- A longer tunnel is in scope whenever a shorter one is. -/
theorem inScope_mono {a b : Nat} (h : a ≤ b) (ha : inScope a = true) : inScope b = true := by
  unfold inScope at *
  simp only [decide_eq_true_eq] at ha ⊢
  omega

/-- Art. 1(1): the protected objects. -/
def protectedObjects : List String :=
  ["human life", "the environment", "tunnel installations"]

/-- Three of them. -/
theorem protectedObjects_count : protectedObjects.length = 3 := rfl

/-! ## Definitions (Art. 2) -/

/-- Art. 2: the three defined terms. -/
def definedTerms : List String :=
  ["trans-European road network", "emergency services", "tunnel length"]

/-- Three definitions. -/
theorem definedTerms_count : definedTerms.length = 3 := rfl

/-! ## Alternative measures (Art. 3) -/

/-- Art. 3(2): alternative measures accepted only if the protection is equivalent or
    improved, and not for design-stage tunnels. -/
def alternativeAccepted (equivalentOrImproved designStage : Bool) : Bool :=
  equivalentOrImproved && !designStage

/-- An equivalent measure is accepted for an operating tunnel. -/
theorem equivalent_accepted : alternativeAccepted true false = true := rfl

/-- A weaker one is refused. -/
theorem weaker_refused : alternativeAccepted false false = false := rfl

/-- Even an equivalent one is refused at the design stage. -/
theorem design_stage_refused : alternativeAccepted true true = false := rfl

/-! ## The administrative authority (Art. 4) -/

/-- Art. 4(3): for a tunnel in two Member States, a joint authority or two authorities
    acting with prior agreement. -/
def crossBorderArrangement (jointAuthority priorAgreement : Bool) : Bool :=
  jointAuthority || priorAgreement

/-- A joint authority suffices. -/
theorem joint_suffices : crossBorderArrangement true false = true := rfl

/-- Two authorities without prior agreement do not. -/
theorem two_without_agreement : crossBorderArrangement false false = false := rfl

/-- Art. 4(5): operation may be suspended or restricted when the safety requirements are
    not met. -/
def maySuspend (requirementsMet : Bool) : Bool :=
  !requirementsMet

/-- Not met, possible. -/
theorem suspend_when_not_met : maySuspend false = true := rfl

/-- Met, not possible. -/
theorem no_suspend_when_met : maySuspend true = false := rfl

/-! ## Tunnel manager and Safety Officer (Arts. 5 and 6) -/

/-- Art. 5(3): the recipients of the incident report. -/
def incidentRecipients : List String :=
  ["Safety Officer", "administrative authority", "emergency services"]

/-- Three recipients. -/
theorem incidentRecipients_count : incidentRecipients.length = 3 := rfl

/-- The one-month incident report deadline, read with Regulation 1182/71. -/
def incidentReportDeadline (incident : Date) : Date :=
  periodEndDate [] incident (.months 1)

/-- It never precedes the incident. -/
theorem incident_deadline_after {d : Date} (hd : d.Valid) :
    d.toDays ≤ (incidentReportDeadline d).toDays := by
  have h1 : d.toDays ≤ (d.addMonths 1).toDays := Date.toDays_le_addMonths hd 1
  have h2 : (d.addMonths 1).toDays ≤ (incidentReportDeadline d).toDays := by
    simpa [incidentReportDeadline, periodEndDate, Period.lastDay] using
      lastDay_le_periodEnd [] d (.months 1)
  exact Nat.le_trans h1 h2

/-- Art. 6(1): the Safety Officer is independent and takes no instruction on safety issues. -/
def independent (underInstructions : Bool) : Bool :=
  !underInstructions

/-- Without instructions, independent. -/
theorem independent_without_instructions : independent false = true := rfl

/-- With instructions, not independent. -/
theorem not_independent_with : independent true = false := rfl

/-! ## Inspection entity (Art. 7) -/

/-- The roles of the Directive. -/
inductive Role where
  | administrativeAuthority
  | tunnelManager
  | safetyOfficer
  | inspectionEntity
  deriving DecidableEq, Repr

/-- Art. 7: the entity performing inspections must be functionally independent from the
    Tunnel Manager; the administrative authority may perform the function. -/
def mayInspect (r : Role) : Bool :=
  r ≠ .tunnelManager

/-- The administrative authority may inspect. -/
theorem admin_authority_may_inspect : mayInspect .administrativeAuthority = true := by decide

/-- An inspection entity may. -/
theorem inspection_entity_may : mayInspect .inspectionEntity = true := by decide

/-- The Tunnel Manager may not inspect itself. -/
theorem tunnel_manager_may_not : mayInspect .tunnelManager = false := by decide

/-! ## Notification (Art. 8) -/

/-- Art. 8: a change in the notified information is communicated within three months. -/
def notificationDeadline (change : Date) : Date :=
  change.addMonths 3

/-- The deadline never precedes the change. -/
theorem notification_deadline_after {d : Date} (hd : d.Valid) :
    d.toDays ≤ (notificationDeadline d).toDays := Date.toDays_le_addMonths hd 3

/-! ## Timetable for existing tunnels (Art. 11) -/

/-- Art. 11(1): tunnels open to traffic by 30 April 2006. -/
def openBy : Date := ⟨2006, 4, 30⟩

/-- Arts. 9 and 10: the design-approval cut-off, 1 May 2006. -/
def designCutoff : Date := ⟨2006, 5, 1⟩

/-- The cut-off is the day after the opening date. -/
theorem cutoff_next_day : openBy.addDays 1 = designCutoff := by decide

/-- Art. 11(1): compliance assessment by 30 October 2006. -/
def assessmentDeadline : Date := ⟨2006, 10, 30⟩

/-- Art. 11(5): the Member State report by 30 April 2007. -/
def reportDeadline : Date := ⟨2007, 4, 30⟩

/-- Art. 11(6): refurbishment finished by 30 April 2014. -/
def refurbishmentEnd : Date := ⟨2014, 4, 30⟩

/-- Art. 11(7): the five-year extension. -/
def extendedEnd : Date := ⟨2019, 4, 30⟩

/-- The four dates are ordered. -/
theorem deadlines_ordered :
    assessmentDeadline.toDays < reportDeadline.toDays ∧
    reportDeadline.toDays < refurbishmentEnd.toDays ∧
    refurbishmentEnd.toDays < extendedEnd.toDays := by decide

/-- Art. 11(7): the extension needs a tube length ratio above the European average. -/
def mayExtend (ratioBp europeanAverageBp : Nat) : Bool :=
  ratioBp > europeanAverageBp

/-- Above the average, possible. -/
theorem extend_above : mayExtend 101 100 = true := by decide

/-- At the average, not. -/
theorem extend_at_average : mayExtend 100 100 = false := by decide

/-- Art. 18(1): transposition by 30 April 2006. -/
def transpositionDeadline : Date := ⟨2006, 4, 30⟩

/-- The assessment deadline is exactly six months after transposition. -/
theorem assessment_six_months : transpositionDeadline.addMonths 6 = assessmentDeadline := by
  decide

/-! ## Inspections (Art. 12) -/

/-- Art. 12(2): at most six years between two inspections. -/
def overdue (yearsSinceInspection : Nat) : Bool :=
  yearsSinceInspection > 6

/-- Six years is still in time. -/
theorem six_not_overdue : overdue 6 = false := by decide

/-- Seven is late. -/
theorem seven_overdue : overdue 7 = true := by decide

/-! ## Derogation (Art. 14) -/

/-- Art. 14(4): granted when neither the Commission nor a Member State objects within
    three months. -/
def derogationGranted (objection : Bool) : Bool :=
  !objection

/-- No objection, granted. -/
theorem granted_without_objection : derogationGranted false = true := rfl

/-- An objection, refused. -/
theorem refused_with_objection : derogationGranted true = false := rfl

/-- Art. 14(3) and (4): the Commission notifies within one month, before the three-month
    objection period ends. -/
theorem notification_before_objection : (1 : Nat) < 3 := by decide

/-! ## Reporting (Art. 15) -/

/-- Art. 15(1): the report on a two-year period is due by the end of September of the
    following year. -/
def reportingDeadline (periodEndYear : Nat) : Date :=
  ⟨periodEndYear + 1, 9, 30⟩

/-- For the period ending in 2020, 30 September 2021. -/
theorem reporting_2020 : reportingDeadline 2020 = ⟨2021, 9, 30⟩ := rfl

/-- Art. 15(2): the plan for existing tunnels is notified by 30 October 2006.
    -/
def planDeadline : Date := ⟨2006, 10, 30⟩

/-- The plan deadline is the assessment deadline. -/
theorem plan_eq_assessment : planDeadline = assessmentDeadline := rfl

/-! ## Committee (Art. 17) -/

/-- Art. 17(2): the committee period is three months. -/
def committeeMonths : Nat := 3

/-- Three. -/
theorem committee_three : committeeMonths = 3 := rfl

/-! ## Publication (Arts. 18 to 20) -/

/-- Published on 30 April 2004 (OJ L 167). -/
def publishedOn : Date := ⟨2004, 4, 30⟩

/-- Art. 19: entry into force on the date of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry date is the publication date itself. -/
theorem entry_eq_publication (d : Date) : entryOn d = d := rfl

/-- Art. 18(1): transposition exactly two years after publication. -/
theorem transposition_two_years : publishedOn.addMonths 24 = transpositionDeadline := by
  decide

/-- Art. 20: addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-- One class of addressee. -/
theorem addressees_count : addressees.length = 1 := rfl

end EuLaw.Transport.TunnelSafety
