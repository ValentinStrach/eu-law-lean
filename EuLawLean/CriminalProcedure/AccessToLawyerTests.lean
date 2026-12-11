import EuLawLean.CriminalProcedure.AccessToLawyer

/-!
# Directive 2013/48/EU: tests

Worked cases for `AccessToLawyer.lean`. Time points are hours since the person was made aware of
the suspicion. The cases are invented and typical: an arrest followed by questioning, a speeding
fine, a suspect on a remote island, a detained foreign national, a European arrest warrant.
-/

namespace EuLaw.CriminalProcedure.AccessToLawyerTests

open EuLaw.Time EuLaw.CriminalProcedure EuLaw.CriminalProcedure.AccessToLawyer

/-! ## Art. 2: scope -/

#guard applies .ongoing .notMinor .otherAuthority false
#guard !applies .beforeAwareness .notMinor .otherAuthority true
#guard !applies .concluded .notMinor .criminalCourt false
-- Art. 2(4)(a): a speeding fine by a traffic authority: outside, but the court on appeal inside.
#guard !applies .ongoing .nonCriminalAuthority .otherAuthority false
#guard applies .ongoing .nonCriminalAuthority .criminalCourt false
-- Art. 2(4)(b): no custodial sanction, but the person is arrested: full application.
#guard applies .ongoing .noCustodialSanction .otherAuthority true
#guard appliesEAW true

/-! ## Art. 3(2): start of access -/

-- Arrested at hour 2 (undue delay allowance until hour 4), questioned at hour 6.
def arrest : Triggers := ⟨some 6, none, some 4, none⟩
#guard accessStart arrest == some 4
#guard timely arrest (some 3)
#guard timely arrest (some 4)
#guard !timely arrest (some 5)
#guard !timely arrest none
-- Summoned only: access due in due time before the hearing (hour 100).
def summons : Triggers := ⟨none, none, none, some 100⟩
#guard accessStart summons == some 100
-- An identity parade at hour 1 comes first.
def parade : Triggers := ⟨some 6, some 1, some 4, none⟩
#guard accessStart parade == some 1
-- No trigger yet: nothing is due.
#guard accessStart ⟨none, none, none, none⟩ == none
#guard timely ⟨none, none, none, none⟩ none
-- Art. 3(5): suspect on a remote island; point (c) suspended, questioning at hour 30 governs.
def island : Triggers := ⟨some 30, none, some 3, none⟩
#guard accessStart island.withoutDeprivation == some 30

/-! ## Art. 3(3) and (4) -/

#guard lawyerMayAttend .identityParade true true
#guard lawyerMayAttend .reconstruction true true
#guard !lawyerMayAttend .confrontation true false
#guard !lawyerMayAttend .other true true
#guard art33Compliant ⟨true, true, true⟩ false
#guard !art33Compliant ⟨true, true, false⟩ false
#guard !art33Compliant ⟨false, true, true⟩ false
#guard art33Compliant ⟨false, false, false⟩ true
#guard arrangementsRequired true false
#guard !arrangementsRequired true true

/-! ## Art. 4 -/

#guard confidential .telephone
#guard !art4Compliant .meeting true

/-! ## Arts. 3(5), 3(6), 5(3) and 8: derogations -/

#guard kidnappingDerogation.lawful
-- Art. 8(1)(c): justified only by the seriousness of the offence.
def offenceOnly : Derogation := { kidnappingDerogation with basedExclusivelyOnOffence := true }
#guard !offenceOnly.lawful
-- Art. 3(6): applied at trial.
def atTrial : Derogation := { kidnappingDerogation with preTrial := false }
#guard !atTrial.lawful
-- Art. 8(2): decided by the police without judicial review.
def policeOnly : Derogation := { kidnappingDerogation with decider := .otherNotReviewable }
#guard !policeOnly.lawful
-- Art. 8(2): not recorded.
def unrecorded : Derogation := { kidnappingDerogation with recorded := false }
#guard !unrecorded.lawful
-- Art. 8(1)(b): open-ended.
def openEnded : Derogation := { kidnappingDerogation with strictlyTimeLimited := false }
#guard !openEnded.lawful
-- Art. 3(5): geographical remoteness, decided by a reviewable prosecutor.
def remote : Derogation :=
  { kidnappingDerogation with
    kind := .remoteness
    reason := none
    geographicallyRemote := true
    decider := .otherReviewable }
#guard remote.lawful
-- Art. 5(3) and 8(3): no reasoning or recording required, any stage.
def thirdParty : Derogation :=
  { kidnappingDerogation with
    kind := .thirdParty
    preTrial := false
    exceptional := false
    reason := some .jeopardyToProceedings
    reasoned := false
    recorded := false }
#guard thirdParty.lawful
#guard !({ thirdParty with reason := none } : Derogation).lawful
-- Art. 10(3): in EAW proceedings only Art. 5(3) is available.
#guard derogationAvailable .eaw .thirdParty
#guard !derogationAvailable .eaw .investigative
#guard derogationAvailable .criminal .remoteness

/-! ## Art. 5 -/

#guard art5Recipients 40 true true false false == [.nominatedPerson]
#guard art5Recipients 40 true false false false == []
#guard art5Recipients 40 false true false false == []
#guard art5Recipients 16 true true false false == [.nominatedPerson, .parentalResponsibilityHolder]
#guard art5Recipients 16 true false true false == [.otherAppropriateAdult]
#guard art5Recipients 16 true true false true == [.childWelfareAuthority]
#guard art5Recipients 18 true false false false == []

/-! ## Arts. 6 and 7 -/

#guard art6Compliant true true false
#guard art6Compliant true false true
#guard !art6Compliant true false false
-- A Moroccan national arrested in Belgium.
#guard consulatesToInform "BE" ["MA"] [] true true == ["MA"]
#guard consulatesToInform "BE" ["MA"] [] true false == []
-- A dual Brazilian and Portuguese national chooses Portugal only.
#guard consulatesToInform "FR" ["BR", "PT"] ["PT"] true true == ["PT"]
#guard consulatesToInform "FR" ["BR", "PT"] [] true true == []
#guard consulatesToInform "FR" ["BR", "PT"] ["US"] true true == []
-- A Belgian and Moroccan national in Belgium is not a non-national.
#guard consulatesToInform "BE" ["BE", "MA"] ["MA"] true true == []
#guard consularRightAvailable .visit true true
#guard !consularRightAvailable .legalRepresentation false true

/-! ## Art. 9: waiver -/

def waiver : Waiver := ⟨true, true, true, true, true, 5, none⟩
#guard waiver.valid && waiver.compliant
#guard waiver.inEffect 5
#guard !waiver.inEffect 4
#guard (waiver.revoke 12).inEffect 11
#guard !(waiver.revoke 12).inEffect 12
-- Art. 9(3): a later second revocation does not revive the waiver.
#guard !((waiver.revoke 6).revoke 10).inEffect 7
#guard !(({ waiver with voluntary := false } : Waiver)).valid
#guard !(({ waiver with recorded := false } : Waiver)).compliant
#guard (({ waiver with recorded := false } : Waiver)).valid

/-! ## Art. 10: EAW -/

#guard art10Compliant eawRights false
#guard art10Compliant [.toldOfIssuingStateLawyer] true
#guard !art10Compliant [.accessWithoutUndueDelay, .meetAndCommunicate, .lawyerAtHearing] false
#guard appliesMutatisMutandis 7 false
#guard !appliesMutatisMutandis 8 false
#guard appliesMutatisMutandis 8 true
#guard !appliesMutatisMutandis 3 true
#guard issuingAuthorityToBeInformed true false
#guard !issuingAuthorityToBeInformed true true

/-! ## Arts. 12 and 13 -/

#guard remedyDue true
#guard fairnessAssessmentRequired false true
#guard !fairnessAssessmentRequired false false
#guard !art13Compliant true false

/-! ## Arts. 15 to 18 -/

#guard entryIntoForce == ⟨2013, 11, 26⟩
#guard transpositionDeadline == ⟨2016, 11, 27⟩
#guard commissionReportDue == ⟨2019, 11, 28⟩
#guard !bound .ireland
#guard !bound .denmark
#guard bound .otherMemberState

end EuLaw.CriminalProcedure.AccessToLawyerTests
