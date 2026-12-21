import EuLawLean.Institutions.OfficialJournal

/-!
# Re-evaluation of approved food additives

Commission Regulation (EU) No 257/2010 of 25 March 2010 setting up a programme for the
re-evaluation of approved food additives in accordance with Regulation (EC) No 1333/2008 of
the European Parliament and of the Council on food additives (OJ L 80, 26.3.2010, p. 19),
consolidated 02010R0257-20210327 with Implementing Regulation (EU) 2021/148.
ELI: https://eur-lex.europa.eu/eli/reg/2010/257/oj

Checked figures and rules:
* Art. 1: the programme follows Art. 32 of Regulation (EC) No 1333/2008; additives already
  re-evaluated when the Regulation was adopted (Annex I) are not evaluated again.
* Art. 2(a): an approved additive was authorised before 20 January 2009 and is listed in
  Directive 94/35/EC (sweeteners), 94/36/EC (colours) or 95/2/EC (other additives).
* Art. 3(1): colours by 31 December 2015, other additives by 31 December 2018, sweeteners by
  31 December 2020, in that order. Art. 3(2): Annex II sets earlier specific deadlines, so
  those additives come first in their class. Art. 3(3): EFSA may start at any moment on a
  Commission request or its own initiative, but only on new scientific evidence.
* Art. 4: the five examination steps: original opinion, original dossier where available,
  operator data, Commission and Member State data, and literature since the last evaluation.
* Art. 5: an open call for data, with a reasonable period after entry into force, on seven
  listed data categories (a) to (g).
* Art. 6: data within the period set, collective submission possible, a further call with a
  deadline set considering the operators' view, late information ignored unless exceptional and
  agreed by the Commission, and removal from the Union list when data are missing
  (Art. 10(3) of Regulation (EC) No 1333/2008).
* Art. 7: information on environment risks from production, use or waste is passed to EFSA and
  the Commission.
* Art. 7a: where safety cannot be confirmed the Commission may take further steps; where the
  requested data are missing or insufficient the additive may be removed from the Union list.
* Art. 7b: pre-submission advice at the request of the operator, on the rules and on the
  content required.
* Art. 7c: without delay, notification of a study's title, scope, laboratory and starting and
  planned completion dates; a laboratory also names the commissioner.
* Art. 7d: before the standard formats of Art. 39f of Regulation (EC) No 178/2002, an
  electronic format allowing download, printing and searching; afterwards the standard ones.
* Art. 7e: the consultation of stakeholders and the public runs on the non-confidential
  version of the data.
* Art. 8: a confidentiality request needs a verifiable justification (Art. 12 of
  Regulation (EC) No 1331/2008).
* Art. 9: every December a progress report to the Commission and the Member States.
* Art. 10: entry into force on the twentieth day following publication, 15 April 2010.

Assumptions:
* The dates and the additive lists of Annexes I and II are transcribed as data; the Annex II
  deadlines are grouped per functional class and only the latest deadline of each class is
  proved against the overall deadline, since the Annex assigns each item to groups by E
  number ranges.

Not modelled: the definitions of business operator and original dossier (Art. 2(b) to (d)),
which are roles rather than rules, and the assignment of each Annex II item to a group.
-/

namespace EuLaw.Health.FoodAdditiveReevaluation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: programme and approved additives -/

/-- The three groups of the old food additive directives, in the order of Art. 3(1). -/
inductive FunctionalClass where
  | colour
  | other
  | sweetener
  deriving DecidableEq, Repr

/-- Art. 2(a): the cut-off of the approved-additive definition. -/
def cutOff : Date := ⟨2009, 1, 20⟩

/-- An additive and whether it is listed in one of the three old directives. -/
structure Additive where
  eNumber : String
  authorised : Date
  inOldDirectiveList : Bool
  deriving Repr

/-- Art. 2(a): approved when authorised before 20 January 2009 and listed in one of the three
    directives. -/
def isApproved (a : Additive) : Bool :=
  decide (a.authorised.toDays < cutOff.toDays) && a.inOldDirectiveList

/-- Art. 2(a): authorised the day before the cut-off, an additive is approved. -/
theorem approved_day_before :
    isApproved ⟨"E 100", ⟨2009, 1, 19⟩, true⟩ = true := by decide

/-- Art. 2(a): authorised on 20 January 2009 itself, it is not: the text says "before". -/
theorem not_approved_on_cutOff :
    isApproved ⟨"E 100", ⟨2009, 1, 20⟩, true⟩ = false := by decide

/-- Art. 2(a): an additive absent from the three old directives is not approved. -/
theorem not_approved_unlisted (d : Date) :
    isApproved ⟨"E 100", d, false⟩ = false := by
  simp [isApproved]

/-- Art. 1(2): an approved additive whose re-evaluation is already completed (Annex I) is not
    re-evaluated again. -/
def needsReevaluation (a : Additive) (completed : Bool) : Bool :=
  isApproved a && !completed

/-- Art. 1(2): a completed re-evaluation is not redone. -/
theorem completed_not_reevaluated (a : Additive) : needsReevaluation a true = false := by
  simp [needsReevaluation]

/-- Art. 1(2): an unapproved additive is not re-evaluated either. -/
theorem unapproved_not_reevaluated (a : Additive) (c : Bool) (h : isApproved a = false) :
    needsReevaluation a c = false := by
  simp [needsReevaluation, h]

/-! ## Art. 3: priorities and deadlines -/

/-- Art. 3(1): the completion deadline of each functional class. -/
def classDeadline : FunctionalClass → Date
  | .colour => ⟨2015, 12, 31⟩
  | .other => ⟨2018, 12, 31⟩
  | .sweetener => ⟨2020, 12, 31⟩

/-- Art. 3(1): the three deadlines are ordered, colours first, sweeteners last. -/
theorem class_deadlines_ordered :
    (classDeadline .colour).toDays < (classDeadline .other).toDays ∧
      (classDeadline .other).toDays < (classDeadline .sweetener).toDays := by decide

/-- Art. 3(2): the specific deadlines of Annex II Part I for colours. -/
def colourSpecific : List Date := [⟨2010, 4, 15⟩, ⟨2010, 12, 31⟩, ⟨2015, 12, 31⟩]

/-- Art. 3(2): the specific deadlines of Annex II Part II for additives other than colours and
    sweeteners. -/
def otherSpecific : List Date := [⟨2015, 12, 31⟩, ⟨2016, 12, 31⟩, ⟨2018, 12, 31⟩]

/-- The latest day number of a list of dates. -/
def latest (l : List Date) : Nat := l.foldl (fun m d => max m d.toDays) 0

/-- Art. 3(2): every specific colour deadline of Annex II falls within the overall colour
    deadline. -/
theorem colour_specific_within : latest colourSpecific ≤ (classDeadline .colour).toDays := by
  decide

/-- Art. 3(2): every specific deadline for the other additives falls within the overall
    deadline of 31 December 2018. -/
theorem other_specific_within : latest otherSpecific ≤ (classDeadline .other).toDays := by
  decide

/-- Art. 3(3): EFSA may start a re-evaluation at any moment on a Commission request or its own
    initiative, but only if new scientific evidence emerges. -/
def mayStartEarly (commissionRequest ownInitiative newEvidence : Bool) : Bool :=
  (commissionRequest || ownInitiative) && newEvidence

/-- Art. 3(3): without new scientific evidence no early start is possible, whatever the
    request. -/
theorem early_requires_evidence (r o : Bool) : mayStartEarly r o false = false := by
  cases r <;> cases o <;> rfl

/-- Art. 3(3): with evidence, EFSA may start early on its own initiative, without any
    Commission request. -/
theorem own_initiative_start : mayStartEarly false true true = true := rfl

/-! ## Art. 4: re-evaluation procedure -/

/-- The five examination steps of Art. 4. -/
structure Examination where
  originalOpinion : Bool
  /-- Whether the original dossier is available (Art. 4(b)). -/
  dossierAvailable : Bool
  dossierExamined : Bool
  operatorData : Bool
  commissionData : Bool
  literature : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the five steps, the original dossier only where available. -/
def examinationComplete (e : Examination) : Bool :=
  e.originalOpinion && e.operatorData && e.commissionData && e.literature &&
    (!e.dossierAvailable || e.dossierExamined)

/-- Art. 4(c): the examination takes the data submitted by the interested operators and
    parties.
    -/
theorem complete_takes_operator_data (e : Examination)
    (h : examinationComplete e = true) : e.operatorData = true := by
  simp only [examinationComplete, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-- Art. 4(e): the literature since the last evaluation is part of the examination. -/
theorem complete_takes_literature (e : Examination)
    (h : examinationComplete e = true) : e.literature = true := by
  simp only [examinationComplete, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 4(b): when the original dossier is available it must have been examined. -/
theorem complete_examines_available_dossier (e : Examination)
    (h : examinationComplete e = true) (ha : e.dossierAvailable = true) :
    e.dossierExamined = true := by
  simp only [examinationComplete, Bool.and_eq_true] at h
  simpa [ha] using h.2

/-- Art. 4(b): without an original dossier the other four steps are enough. -/
theorem complete_without_dossier :
    examinationComplete ⟨true, false, false, true, true, true⟩ = true := rfl

/-! ## Arts. 5 and 6: call for data and submission -/

/-- Art. 5(1): the timetable of the call for data ends after entry into force. -/
def reasonableTimetable (entry deadline : Date) : Bool :=
  decide (entry.toDays < deadline.toDays)

/-- Art. 5(1): a timetable ending on or before entry into force is not reasonable. -/
theorem no_timetable_before_entry (entry deadline : Date)
    (h : deadline.toDays ≤ entry.toDays) : reasonableTimetable entry deadline = false := by
  simp [reasonableTimetable, Nat.not_lt.mpr h]

/-- Art. 5(2): the seven data categories (a) to (g). -/
def dataCategories : List String :=
  ["study reports", "safety data not previously reviewed", "specifications",
   "manufacturing process", "analytical methods", "human exposure",
   "reaction and fate in food"]

/-- Art. 5(2): seven categories. -/
theorem seven_data_categories : dataCategories.length = 7 := rfl

/-- Art. 5(2): they are distinct. -/
theorem data_categories_distinct : dataCategories.eraseDups.length = 7 := by decide

/-- Art. 6(1): data are on time within the period set in the call for data. -/
def submittedOnTime (submitted deadline : Date) : Bool :=
  decide (submitted.toDays ≤ deadline.toDays)

/-- Art. 6(1): a submission after the deadline is not on time. -/
theorem late_not_on_time (submitted deadline : Date)
    (h : deadline.toDays < submitted.toDays) : submittedOnTime submitted deadline = false := by
  simp [submittedOnTime, Nat.not_le.mpr h]

/-- Art. 6(4): late information is ignored unless it is exceptional and EFSA, with the
    Commission's agreement, takes it into account. -/
def lateDataConsidered (late exceptional commissionAgrees : Bool) : Bool :=
  !late || (exceptional && commissionAgrees)

/-- Art. 6(4): information submitted in time is always taken into account. -/
theorem on_time_always_considered (e c : Bool) : lateDataConsidered false e c = true := by
  cases e <;> cases c <;> rfl

/-- Art. 6(4): late information without the Commission's agreement is ignored. -/
theorem late_without_agreement_ignored : lateDataConsidered true false false = false := rfl

/-- Art. 6(4): late information that is exceptional and accepted is taken into account. -/
theorem late_exception_considered : lateDataConsidered true true true = true := rfl

/-! ## Art. 7: environment information and Arts. 7a to 7e (Regulation 2021/148) -/

/-- Art. 7: with environment-risk information available, EFSA and the Commission must be
    informed. -/
def environmentDutyMet (infoAvailable informed : Bool) : Bool :=
  !infoAvailable || informed

/-- Art. 7: available information not passed on leaves the duty unmet. -/
theorem environment_duty_fails : environmentDutyMet true false = false := rfl

/-- Art. 7: with nothing available the duty is met.
    -/
theorem environment_duty_empty : environmentDutyMet false false = true := rfl

/-- Art. 7a(2): the additive may be removed from the Union list when safety could not be
    confirmed and the requested data were not submitted or do not allow confirmation. -/
def mayRemove (safetyConfirmed dataSubmitted dataSufficient : Bool) : Bool :=
  !safetyConfirmed && (!dataSubmitted || !dataSufficient)

/-- Art. 7a(2): a confirmed safe additive is never removed on this ground. -/
theorem confirmed_no_removal (d s : Bool) : mayRemove true d s = false := by
  cases d <;> cases s <;> rfl

/-- Art. 7a(2): unconfirmed safety without submitted data allows removal. -/
theorem missing_data_may_remove : mayRemove false false true = true := rfl

/-- Art. 7a(2): unconfirmed safety with insufficient data allows removal. -/
theorem insufficient_data_may_remove : mayRemove false true false = true := rfl

/-- Art. 7a(2): unconfirmed safety with sufficient submitted data does not allow removal. -/
theorem sufficient_data_no_removal : mayRemove false true true = false := rfl

/-- Art. 7b: the elements of the pre-submission advice. -/
structure Advice where
  requested : Bool
  onRules : Bool
  onContent : Bool
  deriving DecidableEq, Repr

/-- Art. 7b: advice at the operator's request, on the rules and on the content required. -/
def adviceProvided (a : Advice) : Bool :=
  a.requested && a.onRules && a.onContent

/-- Art. 7b: no advice without a request. -/
theorem advice_needs_request : adviceProvided ⟨false, true, true⟩ = false := rfl

/-- Art. 7b: the advice covers both the rules and the content. -/
theorem advice_on_rules_and_content (a : Advice) (h : adviceProvided a = true) :
    a.onRules = true ∧ a.onContent = true := by
  simp only [adviceProvided, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

/-- Art. 7c: the elements notified for a study. -/
structure StudyNotification where
  title : Bool
  scope : Bool
  laboratory : Bool
  startDate : Bool
  plannedCompletion : Bool
  /-- The operators or parties who commissioned the study. -/
  commissioner : Bool
  deriving DecidableEq, Repr

/-- Art. 7c: an operator notifies title, scope, laboratory and the two dates; a laboratory
    also names the commissioner. -/
def notificationComplete (fromLaboratory : Bool) (n : StudyNotification) : Bool :=
  n.title && n.scope && n.laboratory && n.startDate && n.plannedCompletion &&
    (!fromLaboratory || n.commissioner)

/-- Art. 7c: a laboratory's notification names the commissioner. -/
theorem laboratory_gives_commissioner (n : StudyNotification)
    (h : notificationComplete true n = true) : n.commissioner = true := by
  simp only [notificationComplete, Bool.and_eq_true] at h
  exact h.2

/-- Art. 7c: an operator's notification need not name the commissioner. -/
theorem operator_notification :
    notificationComplete false ⟨true, true, true, true, true, false⟩ = true := rfl

/-- Art. 7c: a laboratory's notification without the commissioner is incomplete. -/
theorem laboratory_notification_incomplete :
    notificationComplete true ⟨true, true, true, true, true, false⟩ = false := rfl

/-- Art. 7d: the data formats. -/
inductive DataFormat where
  | electronic
  | standard
  deriving DecidableEq, Repr

/-- Art. 7d: before the standard formats are adopted, an electronic format allowing download,
    printing and searching; afterwards, the standard formats. -/
def formatAccepted (standardFormatsAdopted : Bool) : DataFormat → Bool
  | .electronic => !standardFormatsAdopted
  | .standard => standardFormatsAdopted

/-- Art. 7d: exactly one of the two formats is accepted at any time. -/
theorem exactly_one_format (b : Bool) :
    (formatAccepted b .electronic || formatAccepted b .standard) = true ∧
      (formatAccepted b .electronic && formatAccepted b .standard) = false := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- Art. 7e: the consultation runs on the non-confidential version, with stakeholders and the
    public. -/
structure Consultation where
  stakeholders : Bool
  generalPublic : Bool
  nonConfidentialVersion : Bool
  deriving DecidableEq, Repr

/-- Art. 7e: a complete consultation covers both groups on the non-confidential version. -/
def consultationComplete (c : Consultation) : Bool :=
  c.stakeholders && c.generalPublic && c.nonConfidentialVersion

/-- Art. 7e: no consultation without the non-confidential version. -/
theorem no_consultation_without_version (s p : Bool) :
    consultationComplete ⟨s, p, false⟩ = false := by
  cases s <;> cases p <;> rfl

/-! ## Arts. 8 and 9: confidentiality and monitoring -/

/-- Art. 8: a confidentiality request is granted only when justified. -/
def confidentialityGranted (requested justified : Bool) : Bool :=
  requested && justified

/-- Art. 8: no confidentiality without a verifiable justification. -/
theorem no_confidentiality_without_justification (r : Bool) :
    confidentialityGranted r false = false := by
  cases r <;> rfl

/-- Art. 8: a justified request is granted. -/
theorem confidentiality_on_request : confidentialityGranted true true = true := rfl

/-- Art. 9: the progress report, in December of each year. -/
def progressReport (year : Nat) : Date := ⟨year, 12, 1⟩

/-! ## Art. 10: entry into force -/

/-- Art. 10: publication on 26 March 2010 (OJ L 80, 26.3.2010).
    -/
def published : Date := ⟨2010, 3, 26⟩

/-- Art. 10: entry into force on the twentieth day following publication.
    -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 10: 15 April 2010. -/
theorem entry_eq : entryDate = ⟨2010, 4, 15⟩ := by decide

/-- Art. 10: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-- Arts. 9 and 10: the first progress report, December 2010, comes after entry into force. -/
theorem first_report_after_entry : entryDate.toDays < (progressReport 2010).toDays := by decide

/-! ## Annex I -/

/-- Annex I: the E numbers whose re-evaluation was completed when the Regulation was adopted,
    so not re-evaluated again under Art. 1(2). -/
def annexICompleted : List String :=
  ["E 102", "E 104", "E 110", "E 122", "E 124", "E 129", "E 160d", "E 173", "E 214",
   "E 215", "E 218", "E 219", "E 234", "E 235", "E 473", "E 474", "E 901"]

/-- Annex I lists seventeen additives. -/
theorem annexI_count : annexICompleted.length = 17 := rfl

/-- Annex I has no duplicate. -/
theorem annexI_distinct : annexICompleted.eraseDups.length = 17 := by decide

end EuLaw.Health.FoodAdditiveReevaluation
