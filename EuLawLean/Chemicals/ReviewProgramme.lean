import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Work programme for the examination of existing active substances: Regulation (EU) No 1062/2014

Source: Commission Delegated Regulation (EU) No 1062/2014 of 4 August 2014 on the work
programme for the systematic examination of all existing active substances contained in
biocidal products referred to in Regulation (EU) No 528/2012 of the European Parliament and of
the Council, OJ L 294, 10.10.2014, p. 1, CELEX 32014R1062, ELI
<https://eur-lex.europa.eu/eli/reg/2014/1062/oj>, consolidated version 02014R1062-20220619
(amended by Regulation 2017/698, Delegated Regulations 2019/227, 2020/1031 and
2021/1968), retrieved from CELLAR on 16 December 2026. The Biocidal Products Regulation
528/2012 is modelled in `EuLawLean/Chemicals/Biocides.lean`.

Checked figures and rules:
* Art. 1: the Regulation carries out the work programme for the systematic examination of
  all existing active substances referred to in Art. 89 of Regulation 528/2012.
* Art. 2: a substance/product-type combination is included in the review programme when it
  is listed in Annex II, has not been the subject of an inclusion Directive or an approval
  Regulation under Art. 89(1) of Regulation 528/2012, and has not been the subject of a
  non-approval decision, or its latest non-approval decision has been repealed; the
  participant and the evaluating competent authority are defined.
* Art. 3: an application only from a participant whose notification was found compliant by
  the Agency (and only categories 1 to 6 of Annex I), within two years of the declaration of
  compliance.
* Art. 4: the Agency informs of its fees and rejects the application if they are unpaid
  within 30 days; on receipt it accepts the application with a date and code; the evaluating
  competent authority has 30 days to inform of its fees and rejects if unpaid within 30 days.
* Art. 5: validation within 30 days of the fee payment; at the latest on 3 January 2015 for
  dossiers received under Regulation 1451/2007; no assessment of the data; incomplete
  applications get a time limit normally of at most 90 days, then validation within 30 days
  of the additional information or rejection with partial reimbursement.
* Art. 6: evaluation of the validated application with one report for several participants;
  the report within 365 days of the last starting event or the Annex III time limit,
  whichever is later; 30 days of written comments; suspension for additional information of
  at most 365 days for new concerns and 180 days otherwise; cumulative-effects concerns
  documented under Annex XV Section II.3 of Regulation 1907/2006; proposals on CLP Art. 37(1)
  and consultations on Art. 5(1)(d) and (e) or Art. 10(1)(d) of Regulation 528/2012.
* Art. 6a: the applications for which the United Kingdom authority was evaluating before
  30 March 2019, for the 18 entries 79, 85, 113, 171, 187, 188, 321, 345, 346, 458, 531, 554,
  571, 599, 609, 1045, 1046 and 1047 of Annex II; fees by 30 April 2019; the report by
  31 December 2020 or the Annex III limit, whichever is later.
* Art. 7: the Agency starts its opinion within three months of acceptance of the report or
  the Annex III limit, whichever is later, and submits the opinion within 270 days of the
  start.
* Art. 8: the candidate-for-substitution criteria of Art. 10(1) of Regulation 528/2012 are
  examined; a public consultation of at most 60 days precedes the opinion.
* Art. 9: on receipt of the opinion the Commission prepares a draft decision under Art. 89(1)
  or Art. 28(1) of Regulation 528/2012.
* Art. 10: takeover or sharing of the participant role by agreement, with access to all the
  data, through a joint notification in the Register; the person is treated as having
  submitted a dossier or letter of access for Art. 95 of Regulation 528/2012.
* Art. 11: withdrawal when the participant informs of it, misses the Art. 3(2) application,
  is rejected under Art. 4(1), 4(4) or 5(4), misses the Art. 6(5) information, or fails to
  pay fees; timely unless after the assessment report is submitted to the applicant.
* Art. 12: the evaluating authority informs the Agency of a timely withdrawal, the Agency
  updates the Register, and informs the Commission when all participants withdrew and the
  role was previously taken over.
* Art. 13: a new substance identity after consultation, the Agency updating the Register.
* Art. 14: an open invitation to take over after a timely withdrawal or a redefinition, with
  12 months to notify.
* Art. 15: the three grounds for eligibility (reliance on guidance, food and feed
  derogation, product-type shift).
* Art. 16: declarations of interest within 12 months of the publication of the decision or
  guidance, or by 30 October 2015; publication by the Agency; 6 months from publication to
  notify; the conditions where a combination is considered notified.
* Art. 17: notification to the Agency in IUCLID format with the Annex I information, the
  evaluating authority's agreement, fee unpaid within 30 days means rejection, verification
  within 30 days, a 30-day correction period and then a decision within 30 days; appeals
  under Art. 77 of Regulation 528/2012; the Register updates.
* Art. 18: inclusion in the review programme after a compliant notification.
* Art. 19: publication of no notification or of a rejected one.
* Art. 20: the non-approval decision where all participants withdrew, no notification was
  submitted, or the identity only partially covered.
* Art. 21: products no longer made available after 24 months and stocks usable until
  30 months (Arts. 15(b) and (c)); the same periods from the later of entry into force and
  the decision or guidance for Art. 15(a); 12 and 18 months after the Art. 16(4)
  publication for Art. 16(4) cases.
* Art. 22: the essential-use application within 18 months of the non-approval decision,
  60 days of comments after publication, and the conditions on the Member State.
* Art. 23: repeal of Regulation 1451/2007, references read as references to this
  Regulation.
* Art. 24: entry into force on the twentieth day following publication (OJ of 10 October
  2014, so 30 October 2014).

Assumptions:
* The Annexes are not reproduced: Annex II is a list of combinations and Annex I a list of
  information requirements.
* Durations in days are the act's own figures; months are calendar months
  (`Date.addMonths`).
* The Agency's and Commission's internal steps are modelled as Boolean preconditions.

Not modelled: the Annexes (except a few structural facts), the detailed content of Annex III
to Regulation 528/2012, and the substantive approval criteria.
-/

namespace EuLaw.Chemicals.ReviewProgramme

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: the review programme -/

/-- A substance/product-type combination, as defined in Art. 2(b). -/
structure Combination where
  /-- The active substance already existed on 14 May 2000 (Art. 89 of Regulation 528/2012).
      -/
  existingActiveSubstance : Bool
  /-- It is contained in a biocidal product of a given product-type. -/
  productType : Bool
  /-- It is listed in Annex II. -/
  listed : Bool
  /-- It was the subject of an inclusion Directive or an approval Regulation under
      Art. 89(1) of Regulation 528/2012. -/
  includedByAct : Bool
  /-- It was the subject of a non-approval decision. -/
  nonApproval : Bool
  /-- The latest non-approval decision has been repealed. -/
  latestRepealed : Bool
  deriving Repr

/-- Art. 2(b): the combination is included in the review programme. -/
def inReviewProgramme (c : Combination) : Bool :=
  c.existingActiveSubstance && c.productType && c.listed && !c.includedByAct &&
    (!c.nonApproval || c.latestRepealed)

/-- Art. 2(b)(i): a combination already covered by an inclusion Directive or an approval
    Regulation is not in the review programme. -/
theorem included_act_excludes (c : Combination) (h : inReviewProgramme c = true) :
    c.includedByAct = false := by
  cases hinc : c.includedByAct <;> simp_all [inReviewProgramme]

/-- Art. 2(b)(ii): a non-approval decision keeps the combination out. -/
theorem non_approval_excluded :
    inReviewProgramme { existingActiveSubstance := true, productType := true, listed := true, includedByAct := false, nonApproval := true, latestRepealed := false } = false := rfl

/-- Art. 2(b)(ii): a repealed non-approval decision no longer keeps it out. -/
theorem repealed_non_approval_included :
    inReviewProgramme { existingActiveSubstance := true, productType := true, listed := true, includedByAct := false, nonApproval := true, latestRepealed := true } = true := rfl

/-- Art. 2(b): a combination not listed in Annex II is not in the programme. -/
theorem unlisted_excluded :
    inReviewProgramme { existingActiveSubstance := true, productType := true, listed := false, includedByAct := false, nonApproval := false, latestRepealed := false } = false := rfl

/-! ## Art. 3: application -/

/-- Art. 3(1): an application is open only to a participant with a compliant notification.
    -/
def mayApply (notificationCompliant : Bool) : Bool := notificationCompliant

/-- Art. 3(1): without a compliant notification there is no application. -/
theorem no_application_without_compliance : mayApply false = false := rfl

/-- Art. 3(2): the application is submitted within two years of the declaration of
    compliance. -/
def applicationDeadline (declaration : Date) : Date := declaration.addMonths 24

/-- Art. 3(2): the deadline is two years after the declaration. -/
theorem application_deadline (d : Date) :
    applicationDeadline d = d.addMonths 24 := rfl

/-! ## Art. 4: fees -/

/-- Art. 4(1): the days to pay the Agency's fees. -/
def agencyFeeDays : Nat := 30

/-- Art. 4(1): an unpaid fee leads to rejection. -/
def rejectsForUnpaidFee (paid : Bool) : Bool := !paid

/-- Art. 4(1): the unpaid application is rejected. -/
theorem unpaid_rejected : rejectsForUnpaidFee false = true := rfl

/-- Art. 4(1): the paid application is not rejected. -/
theorem paid_not_rejected : rejectsForUnpaidFee true = false := rfl

/-! ## Art. 5: validation -/

/-- Art. 5(1): the days for validation after payment. -/
def validationDays : Nat := 30

/-- Art. 5(2): the latest validation date for dossiers received under Regulation
    1451/2007. -/
def validationLimit : Date := ⟨2015, 1, 3⟩

/-- Art. 5(4): the usual time limit for additional information, in days. -/
def additionalInfoDays : Nat := 90

/-- Art. 5(4): a validated application is complete, so validation needs all conditions.
    -/
def validates (complete : Bool) (additionalInfoSufficient : Bool) : Bool :=
  complete || additionalInfoSufficient

/-- Art. 5(4): a complete application is validated. -/
theorem complete_validated : validates true false = true := rfl

/-- Art. 5(4): a complete set of additional information is validated. -/
theorem additional_validated : validates false true = true := rfl

/-- Art. 5(4): neither means rejection. -/
theorem neither_rejected : validates false false = false := rfl

/-! ## Art. 6: evaluation -/

/-- Art. 6(3): the evaluation period, in days. -/
def evaluationDays : Nat := 365

/-- Art. 6(3): the report is sent on the later of 365 days from the last starting event and
    the Annex III limit. -/
def evaluationDeadline (start annexLimit : Nat) : Nat := max (start + evaluationDays) annexLimit

/-- Art. 6(3): the deadline is at least 365 days after the starting event. -/
theorem deadline_at_least_365 (s a : Nat) : s + evaluationDays ≤ evaluationDeadline s a :=
  Nat.le_max_left _ _

/-- Art. 6(3)(b): the deadline is at least the Annex III limit. -/
theorem deadline_at_least_annex (s a : Nat) : a ≤ evaluationDeadline s a :=
  Nat.le_max_right _ _

/-- Art. 6(4): the days for written comments on the report. -/
def commentDays : Nat := 30

/-- Art. 6(5)(a): the maximum suspension for concerns not addressed before, in days. -/
def suspensionNewConcerns : Nat := 365

/-- Art. 6(5)(b): the maximum suspension in other cases, in days. -/
def suspensionOther : Nat := 180

/-- Art. 6(5): new concerns allow a longer suspension. -/
theorem new_concerns_longer : suspensionOther < suspensionNewConcerns := by decide

/-! ## Art. 6a: applications evaluated by the United Kingdom authority -/

/-- Art. 6a(1): the 18 entries of Annex II concerned. -/
def ukEntries : List Nat :=
  [79, 85, 113, 171, 187, 188, 321, 345, 346, 458, 531, 554, 571, 599, 609, 1045, 1046, 1047]

/-- Art. 6a(1): eighteen entries. -/
theorem uk_entry_count : ukEntries.length = 18 := rfl

/-- Art. 6a(1): entry 79 is concerned. -/
theorem entry_79 : 79 ∈ ukEntries := by decide

/-- Art. 6a(3): the report deadline, the later of 31 December 2020 and the Annex III limit.
    -/
def ukDeadline (annexLimit : Nat) : Nat := max (⟨2020, 12, 31⟩ : Date).toDays annexLimit

/-- Art. 6a(3)(b): never before the Annex III limit. -/
theorem uk_not_before_annex (a : Nat) : a ≤ ukDeadline a := Nat.le_max_right _ _

/-! ## Art. 7: opinion of the Agency -/

/-- Art. 7(2): the months for starting the opinion preparation. -/
def opinionStartMonths : Nat := 3

/-- Art. 7(2): the opinion is submitted within 270 days of the start. -/
def opinionDays : Nat := 270

/-- Art. 7(2): the opinion deadline. -/
def opinionDeadline (start : Nat) : Nat := start + opinionDays

/-- Art. 7(2): the opinion is due after the start of its preparation. -/
theorem opinion_after_start (s : Nat) : s ≤ opinionDeadline s := Nat.le_add_right _ _

/-! ## Art. 8: candidates for substitution -/

/-- Art. 8(2): the maximum public consultation, in days. -/
def consultationDays : Nat := 60

/-- Art. 8(2): the consultation is closed after 60 days. -/
def consultationClosed (days : Nat) : Bool := decide (consultationDays < days)

/-- Art. 8(2): open on the sixtieth day. -/
theorem open_at_60 : consultationClosed 60 = false := rfl

/-- Art. 8(2): closed after it. -/
theorem closed_at_61 : consultationClosed 61 = true := rfl

/-! ## Art. 9: Commission decision -/

/-- Art. 9: the draft decision follows the Agency's opinion. -/
def draftDecision (opinionReceived : Bool) : Bool := opinionReceived

/-- Art. 9: no draft decision without the opinion. -/
theorem no_decision_without_opinion : draftDecision false = false := rfl

/-! ## Art. 10: taking over or sharing the participant role -/

/-- Art. 10(1): the takeover requires the right to refer to all the data. -/
def takeoverAllowed (dataAccess : Bool) : Bool := dataAccess

/-- Art. 10(1): without data access, no takeover. -/
theorem no_access_no_takeover : takeoverAllowed false = false := rfl

/-- Art. 10(4): for Art. 95 of Regulation 528/2012, a person having taken over the role is
    treated as having submitted a dossier or a letter of access. -/
def treatedAsDossierHolder (tookOver : Bool) : Bool := tookOver

/-! ## Art. 11: withdrawal -/

/-- Art. 11(1): the cases of withdrawal. -/
inductive WithdrawalGround where
  | informedAgency
  | missedApplication
  | rejectedApplication
  | missedInformation
  | unpaidFees
  deriving DecidableEq, Repr

/-- Art. 11(1): the five cases. -/
def withdrawalGrounds : List WithdrawalGround :=
  [.informedAgency, .missedApplication, .rejectedApplication, .missedInformation, .unpaidFees]

/-- Art. 11(1): five cases. -/
theorem withdrawal_ground_count : withdrawalGrounds.length = 5 := rfl

/-- Art. 11(2): a withdrawal is timely unless it comes after the report is submitted to the
    applicant. -/
def timely (withdrawalDay reportDay : Nat) : Bool := decide (withdrawalDay ≤ reportDay)

/-- Art. 11(2): on the day of the report, the withdrawal is timely. -/
theorem same_day_timely : timely 5 5 = true := rfl

/-- Art. 11(2): before the report, timely. -/
theorem before_report_timely : timely 4 5 = true := rfl

/-- Art. 11(2): after the report, late. -/
theorem after_report_late : timely 6 5 = false := rfl

/-! ## Art. 12: consequences of a timely withdrawal -/

/-- Art. 12(2): the Agency updates the Register on a timely withdrawal it knows of. -/
def registerUpdated (timelyWithdrawal knownToAgency : Bool) : Bool :=
  timelyWithdrawal && knownToAgency

/-- Art. 12(2): a late withdrawal does not lead to an update. -/
theorem late_no_update (k : Bool) : registerUpdated false k = false := rfl

/-- Art. 12(3): the Commission is informed when all withdrew and the role was already taken
    over. -/
def informsCommission (allWithdrew roleTakenOver : Bool) : Bool :=
  allWithdrew && roleTakenOver

/-- Art. 12(3): both conditions are needed. -/
theorem informs_needs_both : informsCommission true false = false := rfl

/-! ## Art. 13: redefinition -/

/-- Art. 13(1): a new identity after a redefinition. -/
def redefined (oldId newId : Nat) : Bool := oldId != newId

/-- Art. 13(1): the same identity is not a redefinition. -/
theorem same_identity_not_redefined (n : Nat) : redefined n n = false := by
  simp [redefined]

/-- Art. 14(1)(b): the invitation covers the substances under the existing identity but not
    the new one. -/
def invitationCovers (existingIdentity newIdentity : List Nat) (s : Nat) : Bool :=
  decide (s ∈ existingIdentity) && !decide (s ∈ newIdentity)

/-- Art. 14(1)(b): a substance only in the old identity is covered. -/
theorem covers_old : invitationCovers [1, 2] [2] 1 = true := rfl

/-- Art. 14(1)(b): a substance in the new identity is not. -/
theorem covers_not_new : invitationCovers [1, 2] [2] 2 = false := rfl

/-! ## Art. 14: open invitation -/

/-- Art. 14(2): the months to notify after the invitation. -/
def invitationMonths : Nat := 12

/-! ## Art. 15: eligibility for inclusion -/

/-- Art. 15: the grounds for eligibility. -/
inductive EligibilityGround where
  /-- (a) reliance on published guidance or written advice. -/
  | reliedOnGuidance
  /-- (b) the food and feed derogation of Regulation 1451/2007. -/
  | foodFeedDerogation
  /-- (c) a product-type shift. -/
  | productTypeShift
  deriving DecidableEq, Repr

/-- Art. 15: the three grounds. -/
def eligibilityGrounds : List EligibilityGround :=
  [.reliedOnGuidance, .foodFeedDerogation, .productTypeShift]

/-- Art. 15: three grounds. -/
theorem eligibility_ground_count : eligibilityGrounds.length = 3 := rfl

/-! ## Art. 16: declarations of interest -/

/-- Art. 16(1)(a): the months after publication of the decision or guidance. -/
def declarationMonths : Nat := 12

/-- Art. 16(1)(b) and (c): the fixed date for the 2015 cases. -/
def declarationBy2015 : Date := ⟨2015, 10, 30⟩

/-- Art. 16(5): the months after publication to notify. -/
def notificationMonths : Nat := 6

/-- Art. 16(5): a notification is possible within six months of the publication. -/
def notificationOpen (publishedDay day : Nat) : Bool :=
  decide (day ≤ publishedDay + notificationMonths * 30)

/-- Art. 16(5): open on the publication day. -/
theorem open_on_publication (p : Nat) : notificationOpen p p = true := by
  simp [notificationOpen]

/-! ## Art. 17: notification procedure -/

/-- Art. 17(4) and (5): the days to pay the fee, or to verify. -/
def notificationDays : Nat := 30

/-- Art. 17(5): the days to correct an incomplete notification. -/
def correctionDays : Nat := 30

/-- Art. 17(4) and (5): the notification is accepted only when paid and compliant. -/
def notificationAccepted (feePaid compliant : Bool) : Bool := feePaid && compliant

/-- Art. 17(4): unpaid, the notification is rejected. -/
theorem unpaid_notification_rejected : notificationAccepted false true = false := rfl

/-- Art. 17(5): non-compliant, the notification is rejected. -/
theorem non_compliant_rejected : notificationAccepted true false = false := rfl

/-- Art. 17(5): paid and compliant, it is accepted. -/
theorem compliant_notification_accepted : notificationAccepted true true = true := rfl

/-! ## Arts. 18 to 20: inclusion and non-approval -/

/-- Art. 18: the combination is included after a compliant notification. -/
def includedAfter (notifiedOrCompliant : Bool) : Bool := notifiedOrCompliant

/-- Art. 19: information published when there is no notification or it was rejected. -/
def publishedAsUnsupported (noNotification notificationRejected : Bool) : Bool :=
  noNotification || notificationRejected

/-- Art. 19: a rejected notification is published. -/
theorem rejected_published : publishedAsUnsupported false true = true := rfl

/-- Art. 20(1): the cases for a draft non-approval decision. -/
inductive NonApprovalGround where
  /-- (a) all participants timely withdrew. -/
  | allWithdrew
  /-- (b) no notification, or a rejected one. -/
  | noNotification
  /-- (c) the identity is only partially covered. -/
  | partialIdentity
  deriving DecidableEq, Repr

/-- Art. 20(1): the three cases. -/
def nonApprovalGrounds : List NonApprovalGround :=
  [.allWithdrew, .noNotification, .partialIdentity]

/-- Art. 20(1): three cases. -/
theorem non_approval_ground_count : nonApprovalGrounds.length = 3 := rfl

/-! ## Art. 21: transitional measures -/

/-- Art. 21(1)(a): the months until the product may no longer be made available. -/
def stopMarketMonths : Nat := 24

/-- Art. 21(1)(b): the months during which stocks may be used. -/
def stockUseMonths : Nat := 30

/-- Art. 21(3)(a): the months after the Art. 19 publication. -/
def publicationStopMonths : Nat := 12

/-- Art. 21(3)(b): the months of stock use after the Art. 19 publication. -/
def publicationStockMonths : Nat := 18

/-- Art. 21(1): stocks may be used after the product is no longer made available. -/
theorem stock_after_market : stopMarketMonths < stockUseMonths := by decide

/-- Art. 21(3): the same order after the publication. -/
theorem publication_stock_after_market : publicationStopMonths < publicationStockMonths := by
  decide

/-- Art. 21(2): for Art. 15(a) cases, the periods run from the later of entry into force
    and the decision or guidance. -/
def laterOf (entry decision : Nat) : Nat := max entry decision

/-- Art. 21(2): never before either date. -/
theorem later_not_before (e d : Nat) : e ≤ laterOf e d := Nat.le_max_left _ _

/-! ## Art. 22: essential use -/

/-- Art. 22(1): the months after the non-approval decision to apply for a derogation. -/
def derogationMonths : Nat := 18

/-- Art. 22(3): the days for comments on the published application. -/
def derogationCommentDays : Nat := 60

/-! ## Arts. 23 and 24: repeal and entry into force -/

/-- Art. 23: Regulation 1451/2007 is repealed. -/
def inForceAfterRepeal (oldAct : Bool) : Bool := !oldAct

/-- Art. 23: the old Regulation is no longer in force. -/
theorem old_act_repealed : inForceAfterRepeal true = false := rfl

/-- Art. 23: this Regulation is. -/
theorem current_act_in_force : inForceAfterRepeal false = true := rfl

/-- Publication in the Official Journal (OJ L 294, 10.10.2014, p. 1). -/
def published : Date := ⟨2014, 10, 10⟩

/-- Art. 24: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 24: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 24: entry into force on 30 October 2014. -/
theorem inForce_day : inForce.toDays = (⟨2014, 10, 30⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Chemicals.ReviewProgramme
