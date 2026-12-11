import EuLawLean.CriminalProcedure.VictimsRights

/-!
# Directive 2012/29/EU: tests

Worked cases for `VictimsRights.lean`. The cases are invented and typical of the situations the
Directive addresses (a burglary victim from another Member State, the family of a person killed
in a road crime, a child abused by a parent).
-/

namespace EuLaw.CriminalProcedure.VictimsRightsTests

open EuLaw.Time EuLaw.CriminalProcedure.VictimsRights
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates, versions and addressees (Arts. 27 to 32) -/

-- Art. 31: published 14 November 2012, in force the next day.
#guard entryIntoForce == ⟨2012, 11, 15⟩
#guard transpositionDeadline == ⟨2015, 11, 16⟩
-- Art. 28 (2012 wording): 2017, 2020, 2023, 2026.
#guard dataDue 3 == ⟨2026, 11, 16⟩
#guard reviewReportDue == ⟨2032, 7, 2⟩
-- Directive 2026/1472: in force 20 July 2026, transposition 2 July 2028.
#guard amendmentInForce == ⟨2026, 7, 20⟩
#guard obligationsVersion ⟨2015, 1, 1⟩ == none
#guard obligationsVersion ⟨2026, 12, 11⟩ == some .original
#guard obligationsVersion ⟨2028, 7, 1⟩ == some .original
#guard obligationsVersion ⟨2028, 7, 2⟩ == some .amended2026
-- Denmark not bound, Ireland bound (opt-in under Protocol No 21).
#guard bound .denmark == false
#guard bound .ireland == true
#guard frameworkDecisionReplaced .otherMemberState

/-! ## Art. 2: definitions -/

-- Burglary victim.
def burglaryVictim : Claimant := ⟨true, true, none, false⟩
-- Partner of a cyclist killed by a drunk driver, cohabiting for ten years.
def partnerOfDeceased : Claimant := ⟨true, false, some .cohabitingPartner, true⟩
-- A company defrauded.
def company : Claimant := ⟨false, true, none, false⟩
-- A neighbour shocked by the killing.
def neighbour : Claimant := ⟨true, false, some .other, true⟩

#guard isVictim burglaryVictim
#guard isVictim partnerOfDeceased
#guard !isVictim company
#guard !isVictim neighbour
#guard isChild 17
#guard !isChild 18
-- Art. 24(2): age unknown, looks young.
#guard presumedChild none true
#guard !presumedChild (some 19) true
-- Art. 2(2): limit to two family members.
#guard beneficiaries (some 2) ["spouse", "son", "sister"] == ["spouse", "son"]
#guard beneficiaries none ["spouse", "son", "sister"] == ["spouse", "son", "sister"]

/-! ## Arts. 3 to 5: first contact and complaint -/

#guard Communication.compliant ⟨true, true⟩
#guard !Communication.compliant ⟨false, true⟩
#guard mayBeAccompanied true false false
#guard !mayBeAccompanied true false true

-- A German tourist robbed in Lisbon: eleven items, including point (g).
#guard (art4Owed true true).length == 11
#guard (art4Owed true false).length == 10
#guard art4Owed false true == []
-- The leaflet given to a resident victim, without point (g).
def domesticLeaflet : List InfoItem :=
  [.support, .complaintProcedure, .protection, .legalAdvice, .compensation, .interpretation,
   .complaintsAboutAuthority, .contactDetails, .restorativeJustice, .expenses]
#guard art4Compliant true false domesticLeaflet true
#guard !art4Compliant true false domesticLeaflet false
#guard !art4Compliant true true domesticLeaflet true

-- Art. 5: a free translated acknowledgement for the tourist; a charged one fails.
def ackFree : ComplaintHandling := ⟨true, true, false, true, true, true, 0⟩
def ackCharged : ComplaintHandling := ⟨true, true, false, true, true, true, 2500⟩
#guard ackFree.compliant
#guard !ackCharged.compliant

/-! ## Art. 6: information about the case -/

#guard caseInfoOwed .trialTimeAndPlace true true false false
#guard !caseInfoOwed .trialTimeAndPlace true false false false
#guard caseInfoOwed .finalJudgment true false true false
#guard !caseInfoOwed .stateOfProceedings true true false true
#guard reasonsOwed .decisionNotToProceed false
#guard !reasonsOwed .finalJudgment true
#guard !reasonsOwed .trialTimeAndPlace false
#guard releaseNotificationOwed true true false
#guard !releaseNotificationOwed false true false

/-! ## Art. 7: interpretation and translation -/

#guard interpretationOwed false true .courtHearing
#guard !interpretationOwed true true .interview
#guard !interpretationOwed false false .interview
#guard LanguageAssistance.compliant true ⟨true, 0⟩
#guard !LanguageAssistance.compliant true ⟨true, 8000⟩
#guard LanguageAssistance.compliant false ⟨false, 0⟩
#guard oralSummaryAllowed false

/-! ## Arts. 8 to 11 -/

#guard supportAccess true .beforeAwareness false false
#guard !supportAccess true .concluded false true
#guard supportAccess true .concluded true false
#guard art9Compliant true [.informationAndAdvice, .referral, .emotionalSupport, .practicalAdvice]
#guard !art9Compliant false [.informationAndAdvice, .referral, .emotionalSupport, .practicalAdvice]
#guard hearingCompliant true true true
#guard !hearingCompliant true true false
#guard reviewRight false false false
#guard !reviewRight false false true
#guard reviewRight true true true
#guard sameAuthorityMayReview true true

/-! ## Art. 12: restorative justice -/

def mediation : RestorativeProcess := ⟨true, true, false, true, true, true⟩
def mediationWithdrawn : RestorativeProcess := { mediation with consentWithdrawn := true }
#guard mediation.permitted
#guard !mediationWithdrawn.permitted
#guard !mayDisclose false false

/-! ## Arts. 13 to 17 -/

#guard legalAidAccess true
#guard reimbursementPossible true
#guard propertyReturned true true false
#guard !propertyReturned true true true
#guard compensationDecisionOwed false
#guard mayComplainAtResidence true false false
#guard mayComplainAtResidence false true true
#guard mustTransmit false

/-! ## Arts. 19 to 24: protection -/

#guard contactAvoided true false
#guard Investigation.compliant ⟨true, true, true, true, true⟩
#guard !Investigation.compliant ⟨true, true, true, false, true⟩
-- A 9-year-old abused by a parent.
#guard specificProtectionNeeds (isChild 9) false
#guard assessmentRequired true
#guard specialMeasureApplies true true false false false
#guard !specialMeasureApplies true true false true false
#guard sameSexInterviewer true true false false
#guard !sameSexInterviewer true true true false
#guard specialRepresentative (isChild 9) true false
#guard !specialRepresentative (isChild 30) true true
#guard ownLegalRepresentation true true true

end EuLaw.CriminalProcedure.VictimsRightsTests
