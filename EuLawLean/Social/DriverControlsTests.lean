import EuLawLean.Social.DriverControls

/-! # Directive (EU) 2020/1057, declarations and controls -/

namespace EuLaw.Social.PostingDrivers

open EuLaw.Time EuLaw.Institutions

private def details : List Field := [.homeContact, .driverIdentity, .residence,
  .drivingLicence, .contractStart, .applicableLaw, .postingStart, .postingEnd, .plates, .serviceKinds]
private def full : List Field := .communityLicenceNumber :: details

#guard termsAvailable true true true true true
#guard !termsAvailable true true true true false
#guard !treatmentAllowed true true
#guard treatmentAllowed true false
#guard completeDeclaration true full
#guard completeDeclaration false (.operatorIdentity :: details)
#guard !completeDeclaration true (.operatorIdentity :: details)
#guard !completeDeclaration false details
#guard full.all (fun f => !completeDeclaration true (full.erase f))
#guard declarationMet true true full true true 100 100
#guard !declarationMet true true full true true 101 100
#guard !declarationMet true true full false true 99 100
#guard !declarationMet true true full true false 99 100
#guard declarationMet false true [] false false 101 100

private def roadside : List Document := [.declaration, .carriage, .tachograph]
private def later : List Document :=
  [.carriage, .tachograph, .remuneration, .employment, .timesheets, .payment]

#guard lawfulDemand .postedRoadside roadside
#guard !lawfulDemand .bilateralRoadside roadside
#guard lawfulDemand .bilateralRoadside [.carriage, .tachograph]
#guard !lawfulDemand .postedRoadside [.employment]
#guard lawfulDemand .afterPosting later
#guard !lawfulDemand .afterPosting [.declaration]
#guard !lawfulDemand .afterPosting [.other]
#guard documentsAvailable .postedRoadside roadside [.declaration] [.carriage, .tachograph] [] ==
  some true
#guard documentsAvailable .postedRoadside roadside [.declaration] [.carriage] [] == some false
#guard documentsAvailable .bilateralRoadside roadside roadside [] [] == none
#guard documentsAvailable .afterPosting later later [] [] == some false
#guard documentsAvailable .afterPosting later [] [] later == some true

private def requested : Date := ⟨2026, 6, 1⟩
private def last : Date := ⟨2026, 7, 27⟩
private def next : Date := ⟨2026, 7, 28⟩
private def homeDue : Date := ⟨2026, 9, 1⟩

#guard operatorBy [] requested == last
#guard operatorBy [last] requested == next
#guard !assistanceTrigger [] true requested last none
#guard assistanceTrigger [] true requested next none
#guard !assistanceTrigger [] false requested next none
#guard !assistanceTrigger [] true requested next (some last)
#guard assistanceTrigger [] true requested next (some next)
#guard !assistanceTrigger [last] true requested next none
#guard homeAuthorityBy [] next == homeDue
#guard homeAuthorityBy [⟨2026, 8, 3⟩] next == ⟨2026, 9, 2⟩
#guard assistanceMet [] next homeDue true true true
#guard !assistanceMet [] next (homeDue.addDays 1) true true true
#guard !assistanceMet [] next homeDue false true true
#guard !assistanceMet [] next homeDue true true false
#guard storageAnniversary ⟨2024, 2, 29⟩ == ⟨2026, 2, 28⟩
#guard mayShare true true true true true true true true
#guard !mayShare true true false true true true true true
#guard !mayShare true true true true true false true true
#guard !mayShare true true true true true true false true
#guard !mayShare true true true true true true true false
#guard interfaceActBy == ⟨2021, 2, 2⟩

#guard !workingTimeCheckAllowed false true true
#guard !workingTimeCheckAllowed false false false
#guard workingTimeCheckAllowed true true false
#guard workingTimeCheckAllowed false false true
#guard !higherRateAvailable 90 100
#guard higherRateAvailable 91 100
#guard !higherRateAvailable 101 100
#guard coverageMet 100 3 false
#guard !coverageMet 101 3 false
#guard !coverageMet 100 3 true
#guard coverageMet 100 4 true
#guard !coverageMet 101 4 true
#guard !targetedChecksMet true false true false true
#guard !targetedChecksMet true true true true false
#guard targetedChecksMet true true true true true

private def concerted : JointCheck := ⟨[.DE, .FR], true, true⟩
#guard jointChecksMet (List.replicate 6 concerted)
#guard !jointChecksMet (List.replicate 5 concerted)
#guard !jointChecksMet ({concerted with simultaneous := false} :: List.replicate 5 concerted)
#guard !jointChecksMet (List.replicate 6 {concerted with authorities := [.DE, .DE]})
#guard !jointChecksMet (List.replicate 6 {concerted with authorities := [.DE, .CH]})
#guard exchangeDays .ordinary (some 30) == 25
#guard exchangeDays .ordinary (some 15) == 15
#guard exchangeDays .simpleRegister none == 3
#guard exchangeDays .urgent (some 2) == 2
#guard exchangeDays .insufficientReasons none == 10
#guard exchangeDays .difficulty (some 4) == 10
#guard exchangeBy [] next .ordinary none == homeDue
#guard exchangeBy [] next .urgent none == ⟨2026, 7, 31⟩
#guard exchangeBy [] next .difficulty none == ⟨2026, 8, 11⟩
#guard !useIMI true && useIMI false
#guard annexEntries application
#guard !annexEntries ⟨2020, 7, 31⟩
#guard committeeDecision false (ballot2026 (fun _ => .abstain)) == .mayAdopt
#guard committeeDecision true (ballot2026 (fun _ => .abstain)) == .cannotAdopt
#guard committeeDecision false (ballot2026 (fun _ => .inFavour)) == .mustAdopt
#guard sanctionsRequired .consignor true true false true
#guard sanctionsRequired .freightForwarder true true true false
#guard !sanctionsRequired .contractor true true false false
#guard !sanctionsRequired .subcontractor true false true true
#guard !sanctionsRequired .other true true true true
#guard penaltyRulesMet true true true true true true
#guard !penaltyRulesMet true true true true true false
#guard !enforcementMet true true false
#guard evaluationBy == ⟨2025, 12, 31⟩
#guard !trainingMet true true false true
#guard transpositionMet ⟨2022, 1, 3⟩ application true true true true
#guard !transpositionMet application (application.addDays 1) true true true true
#guard !transpositionMet application application true true true false

#guard evaluationMet (.initial evaluationBy true true) true true false false false
#guard !evaluationMet (.initial (evaluationBy.addDays 1) true true) true true false false false
#guard !evaluationMet (.initial evaluationBy true false) true true true true true
#guard !evaluationMet (.initial evaluationBy true true) true true true true false
#guard evaluationMet (.subsequent true) true true true true false
#guard !evaluationMet (.subsequent false) true true true true true
#guard addressee .BE && addressee .LT && !addressee .CH && !addressee .IS

end EuLaw.Social.PostingDrivers
