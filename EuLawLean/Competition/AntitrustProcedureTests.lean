import EuLawLean.Competition.AntitrustProcedure

/-!
# Regulation (EC) No 773/2004: tests with stylised cases

Every case is invented: undertakings, dates and procedures are not those of any real decision.
Commission holidays are given explicitly where they matter (Good Friday 3 April 2026 and Easter
Monday 6 April 2026).
-/

namespace EuLaw.Competition.AntitrustProcedureTests

open EuLaw.Time EuLaw.Competition.AntitrustProcedure
open EuLaw.Competition.Antitrust.Fines (Leniency totalReduction)

/-! ## Arts. 1, 2 and 20 -/

#guard inScope true .art101
#guard !inScope true .other
#guard !inScope false .art102
#guard !inForce ⟨2004, 4, 30⟩
#guard inForce ⟨2004, 5, 1⟩

/-- A cartel case: settlement request on 15 January 2026, statement of objections on 2 March
    2026. -/
def cartel : Milestones :=
  { settlementRequest := some ⟨2026, 1, 15⟩, statementOfObjections := some ⟨2026, 3, 2⟩ }

-- Art. 2(1): the earlier step (the settlement request) is the deadline for initiation.
#guard cartel.deadline == some (⟨2026, 1, 15⟩ : Date).toDays
#guard cartel.initiationTimely ⟨2026, 1, 15⟩
#guard !cartel.initiationTimely ⟨2026, 2, 1⟩
-- No step taken yet: initiation is possible at any time.
#guard ({} : Milestones).initiationTimely ⟨2030, 1, 1⟩
-- Art. 2(3), (4): investigation and rejection of a complaint need no initiation.
#guard !Step.needsInitiation .investigation
#guard !Step.needsInitiation .complaintRejection
#guard Step.needsInitiation .statementOfObjections
#guard !ncaCompetentAfter true

/-! ## Arts. 3 and 4 -/

def interview : Interview :=
  { consent := true, legalBasisStated := true, purposeStated := true,
    voluntaryNatureRecalled := true, recorded := true, recordingAnnounced := true,
    copyForApproval := true }

#guard interview.lawful
-- Art. 3(1): the voluntary nature must be recalled.
#guard !({ interview with voluntaryNatureRecalled := false }).lawful
-- Art. 3(1): a recording the person was not told of.
#guard !({ interview with recordingAnnounced := false }).lawful

def salesAnswer : Explanation := { text := "prices discussed at fair", authorised := false }
#guard salesAnswer.rectificationLimitRequired
#guard record salesAnswer (some "only list prices") == ["prices discussed at fair", "only list prices"]

/-! ## Art. 4a -/

def immunityApplicant : Applicant :=
  { secretCartel := true, firstEnabling := true, significantAddedValue := true,
    conditionsMet := true }
def secondApplicant : Applicant :=
  { secretCartel := true, firstEnabling := false, significantAddedValue := true, rank := 2,
    pct := 25, conditionsMet := true }

#guard immunityApplicant.reward == .immunity
-- Point 13 of the Leniency Notice: a coercer gets at most a reduction.
#guard ({ immunityApplicant with coercer := true, pct := 40 }).reward == .reduction 1 40
-- Art. 4a(1) third subparagraph: cooperation stopped before the end of the proceedings.
#guard ({ secondApplicant with conditionsMet := false }).reward == .none
#guard secondApplicant.reward == .reduction 2 25
#guard decide secondApplicant.reward.Valid

-- Art. 4a(2), (3): a written or oral corporate statement; e-mails sent during the cartel are
-- pre-existing information.
#guard ({ voluntaryPresentation := true, draftedForProgramme := true, preExisting := false,
          oral := true } : LeniencySubmission).kind == .leniencyStatement
#guard ({ voluntaryPresentation := false, draftedForProgramme := false,
          preExisting := true } : LeniencySubmission).kind == .ordinary

/-! ## Arts. 5 to 9: complaints -/

def complaint : Complaint :=
  { legitimateInterest := true, formCComplete := true, paperCopies := 3,
    confidentialityClaimed := true, nonConfidentialVersion := true }

#guard complaint.admissible
#guard !({ complaint with paperCopies := 2 }).admissible
#guard !({ complaint with nonConfidentialVersion := false }).admissible
#guard !({ complaint with legitimateInterest := false }).admissible
#guard complainantInfo false == .nonConfidentialSO
#guard complainantInfo true == .natureAndSubjectMatter

/-- Art. 7(1): letter of 2 March 2026 with four weeks for comments (to Monday 30 March). -/
def letter : TimeLimit := { submission := .rejectionComments, set := ⟨2026, 3, 2⟩, period := .weeks 4 }

#guard Date.ofDays (letter.expiry []) == ⟨2026, 3, 30⟩
#guard ({ limit := letter } : Rejection).lawful
-- Three weeks is too short (Art. 17(2)).
#guard !({ limit := { letter with period := .weeks 3 } } : Rejection).lawful

-- No reply: pending until 30 March, deemed withdrawn from 31 March (Art. 7(3)).
#guard ({ limit := letter } : Rejection).state [] ⟨2026, 3, 30⟩ == .pending
#guard ({ limit := letter } : Rejection).state [] ⟨2026, 3, 31⟩ == .withdrawn
-- Views on 25 March that do not change the assessment: rejection by decision (Art. 7(2)).
#guard ({ limit := letter, views := some ⟨2026, 3, 25⟩ } : Rejection).state [] ⟨2026, 4, 20⟩
  == .rejected
-- Views that change the assessment.
#guard ({ limit := letter, views := some ⟨2026, 3, 25⟩, differentAssessment := true } : Rejection).state
  [] ⟨2026, 4, 20⟩ == .pursued
-- Late views (2 April) need not be taken into account: withdrawn.
#guard ({ limit := letter, views := some ⟨2026, 4, 2⟩ } : Rejection).state [] ⟨2026, 4, 20⟩
  == .withdrawn

-- Art. 8(1): access of the complainant.
#guard complainantMayAccess true true false
#guard !complainantMayAccess false true false
#guard !complainantMayAccess true true true
-- Art. 9.
#guard (RejectionGround.art13 "Bundeskartellamt").authorityToName == some "Bundeskartellamt"
#guard RejectionGround.insufficientGrounds.authorityToName == none

/-! ## Arts. 10 and 17: time limits -/

/-- Statement of objections notified on Monday 2 March 2026 with ten weeks to reply. -/
def reply : TimeLimit := { submission := .replyToSO, set := ⟨2026, 3, 2⟩, period := .weeks 10 }

#guard reply.lawful
#guard Date.ofDays (reply.expiry []) == ⟨2026, 5, 11⟩
#guard reply.inTime [] ⟨2026, 5, 11⟩
#guard !reply.inTime [] ⟨2026, 5, 12⟩
-- One month (to 2 April) is at least four weeks; 27 days is not.
#guard ({ reply with period := .months 1 }).lawful
#guard !({ reply with period := .days 27 }).lawful
-- Interim measures: one week suffices (Art. 17(2)).
#guard ({ reply with aim := .interim, period := .weeks 1 }).lawful
#guard !({ reply with aim := .interim, period := .days 6 }).lawful
-- Art. 17(1): no regard to the preparation time.
#guard !({ reply with hadRegard := false }).lawful

/-- A four-week limit set on Friday 6 March 2026 ends on Good Friday 3 April 2026: with the
    Commission holidays, it is extended to Tuesday 7 April (Reg 1182/71 Art. 3(4)). -/
def easter : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]
#guard Date.ofDays (({ reply with set := ⟨2026, 3, 6⟩, period := .weeks 4 }).expiry easter)
  == ⟨2026, 4, 7⟩

-- Art. 17(3): two weeks for settlement submissions and for Art. 16(3), one week for corrections
-- of settlement submissions, no minimum under Art. 13(1).
#guard Submission.settlementSubmission.minWeeks .finding == 2
#guard Submission.confidentiality.minWeeks .finding == 2
#guard Submission.settlementCorrection.minWeeks .finding == 1
#guard Submission.otherPersonViews.minWeeks .finding == 0
#guard !({ submission := .settlementSubmission, set := ⟨2026, 3, 2⟩, period := .days 10 }
          : TimeLimit).lawful

-- Art. 17(4): extension requested on 25 May for a limit expiring on 26 May.
#guard extensionLawful true ⟨2026, 5, 25⟩ (⟨2026, 5, 26⟩ : Date).toDays (⟨2026, 6, 9⟩ : Date).toDays
#guard !extensionLawful true ⟨2026, 5, 27⟩ (⟨2026, 5, 26⟩ : Date).toDays (⟨2026, 6, 9⟩ : Date).toDays
#guard !extensionLawful false ⟨2026, 5, 25⟩ (⟨2026, 5, 26⟩ : Date).toDays (⟨2026, 6, 9⟩ : Date).toDays

-- Art. 10(1), (3).
#guard soNotifiedToAll ["A", "B"] ["B", "A", "C"]
#guard !soNotifiedToAll ["A", "B"] ["A"]
#guard replyFormOK true true 0
#guard replyFormOK true false 31
#guard !replyFormOK true false 30

/-! ## Art. 10a: settlement -/

def settling : Settlement :=
  { interestInTime := true, submissionInTime := true, soReflects := true, confirmed := true }

#guard settling.settled
#guard !({ settling with discontinued := true }).settled
#guard !({ settling with soReflects := false }).settled
-- Settlement Notice point 33: 25 % leniency plus 10 % settlement.
#guard reduction secondApplicant settling == 35
#guard reduction { secondApplicant with conditionsMet := false } settling == 10
#guard reduction immunityApplicant settling == 100
#guard jointRepresentationRequired 2
#guard !jointRepresentationRequired 1
#guard !settlementInfoDisclosable false .fineRange
#guard !submissionLimitMaySet true false
#guard submissionLimitMaySet false false

/-! ## Arts. 11 to 14: hearings -/

#guard objectionsHeard [1, 2] [1, 2, 3]
#guard !objectionsHeard [1, 4] [1, 2, 3]
#guard heardInTime ⟨2026, 6, 15⟩ ⟨2026, 9, 1⟩
#guard entitledToHearing .addressee true none
#guard !entitledToHearing .addressee false none
-- Art. 12(2): a settling party whose statement of objections reflects its submission.
#guard !entitledToHearing .addressee true (some settling)
#guard entitledToHearing .addressee true (some { settling with soReflects := false })
#guard entitledToHearing .nca false none
#guard !entitledToHearing .complainant true none
#guard mayBeInvited .complainant true
#guard !mayBeInvited .complainant false
#guard mayBeInvited .invited false
#guard ({ hearingOfficer := true, isPublic := false, ncasInvited := true, recorded := true }
          : OralHearing).lawful
#guard !({ hearingOfficer := true, isPublic := true, ncasInvited := true, recorded := true }
          : OralHearing).lawful

/-! ## Arts. 15, 16 and 16a: access to the file and use -/

def corporateStatement : Document := { kind := .leniencyStatement, settlementEvidence := true }
def invoices : Document := { kind := .ordinary, basisOfRejection := true }
def secretPrices : Document := { kind := .ordinary, confidential := true }
def provenPrices : Document := { kind := .ordinary, confidential := true, necessaryToProve := true }
def memo : Document := { kind := .internal }

#guard access (.addressee true) corporateStatement == .premisesOnly
#guard access .settling corporateStatement == .premisesOnly
#guard access (.complainant true) corporateStatement == .none
#guard access .third corporateStatement == .none
#guard access (.addressee false) invoices == .none
#guard access (.addressee true) invoices == .full
#guard access (.complainant true) invoices == .full
-- A settling party sees only the Art. 10a(2) evidence.
#guard access .settling invoices == .none
#guard access (.addressee true) secretPrices == .none
#guard access (.addressee true) provenPrices == .full
#guard access (.complainant true) provenPrices == .none
#guard access (.addressee true) memo == .none
#guard confidentialityRespected true true
#guard !confidentialityRespected true false

#guard mayUse .leniencyOrSettlement .unionCourts false
#guard !mayUse .leniencyOrSettlement .fineAllocation false
#guard mayUse .leniencyOrSettlement .fineAllocation true
#guard !mayUse .leniencyOrSettlement .nationalCompetition true
#guard !mayUse .commissionDocument .nationalCompetition false
#guard mayUse .commissionDocument .nationalCompetition true
#guard mayUse .other .nationalCompetition false
#guard !mayUse .other .unrelated true

/-! ## Case law -/

#guard ({ exculpatory := true, usefulForDefence := true } : Undisclosed).breach
#guard !({ exculpatory := true, usefulForDefence := false } : Undisclosed).breach
#guard ({ exculpatory := false, reliedOn := true, soleProof := true } : Undisclosed).breach
#guard !({ exculpatory := false, reliedOn := true } : Undisclosed).breach

/-! ## Arts. 18 and 19 -/

#guard repealed.contains "2842/98"
#guard stepKeepsEffect "2843/98"
#guard !stepKeepsEffect "3385/94"

end EuLaw.Competition.AntitrustProcedureTests
