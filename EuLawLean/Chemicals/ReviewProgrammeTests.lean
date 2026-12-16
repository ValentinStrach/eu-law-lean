import EuLawLean.Chemicals.ReviewProgramme

/-!
# Tests: Regulation (EU) No 1062/2014 on the review programme

Concrete cases for the inclusion conditions (Art. 2), the deadlines (Arts. 5 to 8, 6a),
withdrawal (Arts. 11 and 12), redefinition and invitation (Arts. 13 and 14), notification
(Art. 17), the non-approval cases (Art. 20), the transitional periods (Art. 21) and entry
into force (Art. 24).
-/

namespace EuLaw.Chemicals.ReviewProgramme

open EuLaw.Time

/-! ## Arts. 1 and 2: the review programme -/

#guard inReviewProgramme { existingActiveSubstance := true, productType := true, listed := true, includedByAct := false, nonApproval := false, latestRepealed := false } == true
#guard inReviewProgramme { existingActiveSubstance := true, productType := true, listed := true, includedByAct := true, nonApproval := false, latestRepealed := false } == false
#guard inReviewProgramme { existingActiveSubstance := true, productType := true, listed := true, includedByAct := false, nonApproval := true, latestRepealed := false } == false
#guard inReviewProgramme { existingActiveSubstance := true, productType := true, listed := true, includedByAct := false, nonApproval := true, latestRepealed := true } == true

/-! ## Arts. 3 to 5: application, fees, validation -/

#guard mayApply false == false
#guard rejectsForUnpaidFee false == true
#guard rejectsForUnpaidFee true == false
#guard validates true false == true
#guard validates false false == false

/-! ## Arts. 6, 6a, 7 and 8: deadlines -/

#guard evaluationDeadline 100 200 == 465
#guard evaluationDeadline 100 600 == 600
#guard ukEntries.length == 18
#guard opinionDeadline 10 == 280
#guard consultationClosed 60 == false
#guard consultationClosed 61 == true

/-! ## Arts. 10 to 14: participants -/

#guard takeoverAllowed false == false
#guard timely 5 5 == true
#guard timely 6 5 == false
#guard registerUpdated false true == false
#guard registerUpdated true true == true
#guard informsCommission true false == false
#guard redefined 5 5 == false
#guard redefined 5 6 == true
#guard invitationCovers [1, 2] [2] 1 == true
#guard invitationCovers [1, 2] [2] 2 == false

/-! ## Arts. 15 to 20: grounds and notification -/

#guard eligibilityGrounds.length == 3
#guard notificationAccepted true false == false
#guard notificationAccepted true true == true
#guard publishedAsUnsupported false false == false
#guard nonApprovalGrounds.length == 3

/-! ## Arts. 21 to 24: transitional periods and entry into force -/

#guard stopMarketMonths < stockUseMonths
#guard publicationStopMonths < publicationStockMonths
#guard laterOf 5 3 == 5
#guard inForceAfterRepeal true == false
#guard inForce.toDays == (⟨2014, 10, 30⟩ : Date).toDays

end EuLaw.Chemicals.ReviewProgramme
