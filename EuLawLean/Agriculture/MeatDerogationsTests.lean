import EuLawLean.Agriculture.MeatDerogations

namespace EuLaw.Agriculture.MeatDerogationsTests

open EuLaw.Agriculture.MeatDerogations
open EuLaw.Time EuLaw.Time.Reg1182_71

/-! Concrete cases for Council Directive 91/498/EEC. -/

/-! ### Art. 1: the health mark -/

#guard healthMark true == .article4Paragraph3
#guard healthMark false == .chapterX

/-! ### Art. 2(1): end of the derogations -/

#guard derogationLastDay .otherMemberState == ⟨1995, 12, 31⟩
#guard derogationLastDay .sweden == ⟨1996, 12, 31⟩
#guard derogationLastDay .austria == ⟨1997, 12, 31⟩
#guard derogationLastDay .austria == derogationLastDay .finland
#guard (derogationLastDay .otherMemberState).toDays + 1 == generalComplianceDate.toDays

/-! ### Art. 2(2): applications, lists and approval -/

#guard appliedInTime ⟨1992, 3, 31⟩ == true
#guard appliedInTime ⟨1992, 4, 1⟩ == false
#guard applicationDeadline.toDays < listTransmissionDeadline.toDays
#guard nationalApproval true false == .kept
#guard nationalApproval true true == .withdrawn
#guard nationalApproval false false == .withdrawn
#guard approvalWithdrawalDate.toDays < (derogationLastDay .otherMemberState).toDays

-- Two months after 1 August 1992 (a Saturday) ends on Thursday 1 October 1992.
#guard periodEnd [] ⟨1992, 8, 1⟩ (.months 2) == (⟨1992, 10, 1⟩ : Date).toDays

/-! ### Art. 3: replacement date -/

#guard (⟨1992, 1, 1⟩ : Date).toDays < replacementDate.toDays
#guard replacementDate.toDays < (⟨1993, 1, 1⟩ : Date).toDays

/-! ### Art. 4: the Greek derogation -/

#guard inGreekSlaughterWindow 1992 ⟨1992, 2, 14⟩ == false
#guard inGreekSlaughterWindow 1992 ⟨1992, 2, 15⟩ == true
#guard inGreekSlaughterWindow 1992 ⟨1992, 5, 15⟩ == true
#guard inGreekSlaughterWindow 1992 ⟨1992, 5, 16⟩ == false
#guard (greekWindowEnd 1997).toDays <= greekDerogationEnd.toDays
#guard greekMarketOnly "GR" == true
#guard greekMarketOnly "FR" == false
#guard GreekMeatConditions.satisfied ⟨true, true⟩ == true
#guard GreekMeatConditions.satisfied ⟨true, false⟩ == false
#guard GreekMeatConditions.satisfied ⟨false, true⟩ == false

/-! ### Art. 7: transposition -/

#guard adoptionDate.toDays < secondParagraphTransposition.toDays
#guard secondParagraphTransposition.toDays < otherProvisionsTransposition.toDays

end EuLaw.Agriculture.MeatDerogationsTests
