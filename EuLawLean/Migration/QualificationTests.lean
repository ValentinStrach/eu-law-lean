import EuLawLean.Migration.Qualification

/-!
# Regulation (EU) 2024/1347 (Qualification Regulation): tests

Invented but realistic applicants examined by a determining authority in December 2026,
checked with `#guard`: dates (Arts. 39, 41, 42), the status decision (Arts. 3, 6 to 10, 12,
13, 15, 17, 18), cessation and withdrawal (Arts. 11, 14, 16, 19), permits and travel
documents (Arts. 20, 23, 24, 25), and the link with Directive 2003/109/EC (Art. 40).
Holiday lists are hypothetical inputs.
-/

namespace EuLaw.Migration.Qualification.Tests

open EuLaw.Time EuLaw.Migration.Qualification

/-! ## Dates (Arts. 39, 40, 41 and 42) -/

#guard entryIntoForceDate == ⟨2024, 6, 11⟩
#guard regimeOn ⟨2026, 6, 11⟩ == .directive2011_95 && regimeOn ⟨2026, 6, 12⟩ == .regulation2024_1347
#guard regimeOn ⟨2026, 12, 11⟩ == .regulation2024_1347 && !applies ⟨2025, 1, 1⟩
#guard reportDue 0 == ⟨2028, 6, 13⟩ && reportDue 1 == ⟨2033, 6, 13⟩
#guard (informationDue 0).addMonths 9 == reportDue 0 && (informationDue 1).addMonths 9 == reportDue 1
-- Art. 40: an application for long-term resident status lodged on 12 June 2026 counts the whole
-- asylum procedure.
#guard LongTermResidents.ipRuleOn applicationDate == .whole
#guard LongTermResidents.ipRuleOn ⟨2026, 6, 11⟩ == .halfOr18Months

/-! ## Arts. 9 and 10: persecution and reasons -/

#guard ({ severeAccumulation := true } : PersecutionFacts).isPersecution
#guard !({} : PersecutionFacts).isPersecution
-- Art. 10(1)(d): a group needs both features; Art. 10(2): attributed opinion suffices.
#guard (SocialGroupFacts.mk true true).isGroup && !(SocialGroupFacts.mk true false).isGroup
#guard characteristicEstablished false true && !characteristicEstablished false false
#guard !mayExpectAdaptation true && mayExpectAdaptation false
#guard !({ reason := some .religion } : Nexus).holds
#guard ({ reason := some .religion, linkedToAbsenceOfProtection := true } : Nexus).holds

/-! ## Art. 15: serious harm -/

/-- Art. 15(c): a civilian under indiscriminate shelling in an internal armed conflict. -/
def shelling : ViolenceFacts := ⟨true, true, true, true⟩
/-- Art. 15(c): a combatant in the same conflict. -/
def soldier : ViolenceFacts := ⟨false, true, true, true⟩

#guard seriousHarmOf false false shelling == some .indiscriminateViolence
#guard seriousHarmOf false false soldier == none
#guard seriousHarmOf true true shelling == some .deathPenalty

/-! ## Status decisions (Arts. 3, 6, 7, 8, 12, 13, 17 and 18) -/

-- A journalist imprisoned by the State for her articles: refugee.
/-- Arts. 9 and 10(1)(e): fixture, a journalist persecuted by the State. -/
def journalist : Case :=
  { persecution := { severeViolation := true },
    nexus := { reason := some .politicalOpinion, linkedToActs := true } }

#guard journalist.outcome == .refugee

-- A shopkeeper threatened with death by a criminal gang for refusing to pay, no reason of
-- Art. 10, the police unable to protect: subsidiary protection.
/-- Arts. 6(c) and 15(a): fixture, a shopkeeper threatened by a gang. -/
def shopkeeper : Case :=
  { persecution := { severeViolation := true }, harm := some .deathPenalty, actor := .nonState }

#guard shopkeeper.outcome == .subsidiary

-- The same, with effective State protection available: no relevant actor (Art. 6(c)).
/-- Art. 7(2): fixture, effective State protection. -/
def stateProtects : ProtectionOffer := ⟨true, true, true⟩

#guard ({ shopkeeper with protection := { state := some stateProtects } }).outcome == .rejected
-- Protection that is only temporary does not count (Art. 7(2)).
#guard ({ shopkeeper with protection := { state := some ⟨true, false, true⟩ } }).outcome == .subsidiary

-- Art. 8: a family feud confined to one province; the capital is safe, reachable and liveable.
/-- Art. 8(1): fixture, a safe and reasonable internal protection alternative. -/
def capital : IPAFacts :=
  { safeLegalTravel := true, reasonablySettle := true, noRiskThere := true, basicNeeds := true }

#guard ({ shopkeeper with ipa := capital }).outcome == .rejected
-- Without basic needs met, no alternative.
#guard ({ shopkeeper with ipa := { capital with basicNeeds := false } }).outcome == .subsidiary
-- An unaccompanied minor without care arrangements (Art. 8(6)).
#guard ({ shopkeeper with ipa := { capital with unaccompaniedMinor := true } }).outcome == .subsidiary
#guard ({ shopkeeper with ipa := { capital with unaccompaniedMinor := true, careArrangements := true } }).outcome == .rejected
-- Art. 8(2): the State persecutes the journalist: presumption, no alternative examined.
#guard ({ journalist with ipa := capital }).outcome == .refugee
#guard mustExamineIPA false && !mustExamineIPA true
-- Unless the State controls only parts of the country.
#guard ({ journalist with ipa := { capital with stateControlsOnlyParts := true } }).outcome == .rejected

-- Art. 12(2)(a) and 17(1)(a): a former officer who took part in war crimes: neither status.
#guard ({ journalist with harm := some .torture, refugeeExclusions := [.crimeAgainstPeace], spExclusions := [.crimeAgainstPeace] }).outcome == .rejected
-- Art. 17(1)(d) alone does not exclude from refugee status ...
#guard ({ journalist with spExclusions := [.danger] }).outcome == .refugee
-- ... but with an Art. 14(2) refusal, neither status.
#guard ({ journalist with spExclusions := [.danger], securityRefusal := true }).outcome == .rejected
-- Art. 17(3): the optional exclusion, when used.
#guard ({ shopkeeper with optionalSPExclusion := true }).outcome == .rejected
-- Art. 12(1)(a): assistance of a UN agency other than UNHCR continues: excluded; ceased:
-- ipso facto entitled.
#guard ({ journalist with art1D := .receivingAssistance }).outcome == .rejected
#guard ({ art1D := .assistanceCeased } : Case).outcome == .refugee
#guard ({ art1D := .assistanceCeased, refugeeExclusions := [.unPurposes] } : Case).outcome == .rejected
-- Art. 5(2): self-created sur place risk, refused.
#guard ({ journalist with surPlaceRefusal := true }).outcome == .rejected
-- Art. 12(1)(b): Art. 1(E) excludes from refugee status only.
#guard art1ECase.outcome == .subsidiary
#guard witnessRefugee.outcome.protection == some .refugee && Outcome.rejected.protection == none

/-! ## Cessation and withdrawal (Arts. 11, 14, 16 and 19) -/

-- Art. 11(1)(e) after a durable regime change; blocked by compelling reasons.
#guard ({ grounds := [.circumstancesCeased], durableChange := true } : RefugeeCessationFacts).ceased
#guard !({ grounds := [.circumstancesCeased] } : RefugeeCessationFacts).ceased
#guard !({ grounds := [.circumstancesCeased], durableChange := true, compellingReasons := true } : RefugeeCessationFacts).ceased
-- Art. 11(1)(a): holidays spent under the protection of the persecuting State: not blocked.
#guard ({ grounds := [.reAvailed], compellingReasons := true } : RefugeeCessationFacts).ceased
-- Art. 14(1)(e): conviction plus danger; conviction alone is not enough.
#guard ({ convictedParticularlySerious := true, communityDanger := true } : RefugeeReview).mustWithdraw
#guard !({ convictedParticularlySerious := true } : RefugeeReview).mustWithdraw
#guard ({ securityDanger := true } : RefugeeReview).keepsGenevaRights
#guard !({ misrepresentation := true } : RefugeeReview).keepsGenevaRights
#guard ({ misrepresentation := true } : RefugeeReview).grounds == [.misrepresentation]
-- Art. 16: durable end of the armed conflict; Art. 16(3) compelling reasons.
#guard ({ cessation := { circumstancesChanged := true, durableChange := true } } : SPReview).mustWithdraw
#guard !({ cessation := { circumstancesChanged := true, durableChange := true, compellingReasons := true } } : SPReview).mustWithdraw
#guard ({ excluded := true } : SPReview).mustWithdraw
-- Art. 24(5): permits follow the status.
#guard !mayRevokeSPPermit {} && mayRevokeRefugeePermit { excluded := true }

/-! ## Permits and travel documents (Arts. 20, 23, 24 and 25) -/

-- Art. 24(4): permits issued on 11 December 2026.
#guard minExpiry .refugee false ⟨2026, 12, 11⟩ == ⟨2029, 12, 11⟩
#guard minExpiry .subsidiary false ⟨2026, 12, 11⟩ == ⟨2027, 12, 11⟩
#guard minExpiry .subsidiary true ⟨2027, 12, 11⟩ == ⟨2029, 12, 11⟩
#guard minExpiry .refugee true ⟨2029, 12, 11⟩ == ⟨2032, 12, 11⟩
-- A permit issued on 29 February 2028 runs at least to 28 February 2029.
#guard minExpiry .subsidiary false ⟨2028, 2, 29⟩ == ⟨2029, 2, 28⟩
#guard validityOk .subsidiary false 12 && !validityOk .subsidiary true 12 && !validityOk .refugee false 24
#guard minCumulativeMonths .refugee 2 == 108 && minCumulativeMonths .subsidiary 2 == 60
-- Art. 24(2): decision notified on Friday 11 December 2026: permit by Thursday 11 March 2027.
#guard issueDeadline [] ⟨2026, 12, 11⟩ == ⟨2027, 3, 11⟩
-- A hypothetical public holiday on 11 March 2027 moves it to 12 March.
#guard issueDeadline [⟨2027, 3, 11⟩] ⟨2026, 12, 11⟩ == ⟨2027, 3, 12⟩
-- Art. 20(3): granted on 1 December 2026, no permit yet.
#guard provisionalMeasuresAfter [] ⟨2026, 12, 1⟩ == ⟨2026, 12, 16⟩
#guard !provisionalMeasuresRequired [] ⟨2026, 12, 1⟩ none ⟨2026, 12, 16⟩
#guard provisionalMeasuresRequired [] ⟨2026, 12, 1⟩ none ⟨2026, 12, 17⟩
#guard provisionalMeasuresRequired [] ⟨2026, 12, 1⟩ (some ⟨2026, 12, 20⟩) ⟨2026, 12, 18⟩
#guard !provisionalMeasuresRequired [] ⟨2026, 12, 1⟩ (some ⟨2026, 12, 20⟩) ⟨2026, 12, 21⟩
-- Art. 24(3): fee of EUR 22.80 against an identity card fee of EUR 37.00.
#guard feeOk 2280 3700 && feeOk 0 3700 && !feeOk 4000 3700
-- Art. 23: the spouse and the excluded brother-in-law.
#guard ({} : FamilyMember).permitDue && !({ excluded := true } : FamilyMember).permitDue
#guard !({ convenienceUnion := true } : FamilyMember).permitDue
#guard !({ qualifiesIndividually := true } : FamilyMember).permitDue
#guard familyExpiryOk ⟨2029, 12, 11⟩ ⟨2029, 12, 11⟩ && !familyExpiryOk ⟨2029, 12, 11⟩ ⟨2030, 1, 1⟩
-- Art. 25: refugees always (absent compelling reasons); subsidiary only without a passport.
#guard travelDocumentDue .refugee false false && !travelDocumentDue .subsidiary false false
#guard travelDocumentDue .subsidiary false true && !travelDocumentDue .refugee true false
#guard !travelDocumentValidityOk ⟨2026, 12, 11⟩ ⟨2027, 12, 11⟩
#guard travelDocumentValidityOk ⟨2026, 12, 11⟩ ⟨2027, 12, 12⟩

end EuLaw.Migration.Qualification.Tests
