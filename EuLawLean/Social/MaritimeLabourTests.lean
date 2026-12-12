import EuLawLean.Social.MaritimeLabour

/-! # Directive 2009/13/EC: employment, repatriation and financial security examples -/

namespace EuLaw.Social.MaritimeLabourTests

open EuLaw.Time EuLaw.Social.MaritimeLabour

private def deckhand : Service := ⟨true, true, false, .ordinary, true⟩

-- Arts. 1, 5 and 7: publication in 2009 did not bring the Directive into force.
#guard entryIntoForce == ⟨2013, 8, 20⟩
#guard originalTranspositionBy == ⟨2014, 8, 20⟩
#guard regimeOn ⟨2013, 8, 19⟩ true false == .beforeImplementation
#guard regimeOn ⟨2013, 8, 20⟩ true false == .original
#guard regimeOn ⟨2014, 8, 20⟩ false false == .original
#guard amendmentInForce == ⟨2018, 2, 15⟩
#guard regimeOn ⟨2018, 2, 14⟩ true true == .original
#guard regimeOn ⟨2018, 2, 15⟩ true true == .amended
#guard regimeOn ⟨2020, 2, 15⟩ false false == .original
#guard regimeOn ⟨2020, 2, 16⟩ false false == .amended

-- Annex, definitions 1-5: ocean-going commercial cargo vessel; separate in-scope findings.
#guard deckhand.covered
#guard !({ deckhand with kind := .fishingOrSimilar }).covered
#guard !({ deckhand with confinedToExcludedWaters := true }).covered
#guard !({ deckhand with memberStateFlag := false }).covered

-- A2.1: applied and incorporated collective agreements have distinct documentation duties.
#guard Engagement.evidenced (.employee true true true true true)
#guard !Engagement.evidenced (.employee true true false true true)
#guard Engagement.evidenced (.other true true)
#guard !languageDocuments .incorporated true false false false
#guard languageDocuments .incorporated true false true false
#guard !languageDocuments .applicable false true false false
#guard languageDocuments .applicable false true false true
#guard !serviceRecordOk true true false true
#guard serviceRecordOk true true false false

private def contract : Particulars :=
  { seafarerIdentity := true, ownerNameAndAddress := true, placeAndDate := true, capacity := true,
    payAmountOrFormula := true, leaveAmountOrFormula := true, benefits := true,
    rightToRepatriation := true, collective := .incorporated, refersToCollective := true,
    additionalNationalParticulars := true, term := .indefinite true (some 14) (some 7) }

#guard contract.complete 7 7
#guard !({ contract with refersToCollective := false }).complete 7 7
#guard !({ contract with term := .indefinite true (some 7) (some 14) }).complete 7 7
#guard !({ contract with term := .fixed none }).complete 7 7
#guard ({ contract with term := .fixed (some ⟨2026, 12, 31⟩) }).complete 7 7
#guard !({ contract with term := .voyage true false }).complete 7 7
#guard !earlyNoticeSufficient 7 6 false && earlyNoticeSufficient 7 7 false
#guard !earlyNoticeSufficient 14 7 false && earlyNoticeSufficient 14 0 true
#guard !earlyNoticeSufficient 6 6 true
-- Art. 2(5), Reg. 2.4: six full months give 15 days. No cash substitution while employed.
#guard leaveAllocationOk ⟨2025, 1, 1⟩ ⟨2025, 7, 1⟩ 30 0 false
#guard !leaveAllocationOk ⟨2025, 1, 1⟩ ⟨2025, 7, 1⟩ 29 1 false
#guard leaveAllocationOk ⟨2025, 1, 1⟩ ⟨2025, 7, 1⟩ 29 1 true

private def start : Date := ⟨2024, 2, 29⟩
private def agreedMax : Date := ⟨2025, 2, 27⟩

-- A2.5.1: an admissible service maximum can be a day before the 12-month anniversary.
#guard lawfulServiceMaximum start agreedMax
#guard !lawfulServiceMaximum start ⟨2025, 2, 28⟩
#guard repatriationDue deckhand start ⟨2025, 2, 26⟩ (some agreedMax) {} == some false
#guard repatriationDue deckhand start agreedMax (some agreedMax) {} == some true
#guard repatriationDue deckhand start ⟨2025, 2, 26⟩ none {} == none
#guard repatriationDue deckhand start ⟨2025, 2, 28⟩ none {} == some true
#guard repatriationDue deckhand start ⟨2024, 5, 1⟩ none
  { agreementExpiredAbroad := true } == some true
#guard repatriationDue deckhand start ⟨2024, 5, 1⟩ none
  { terminatedBySeafarerForJustifiedReason := true } == some true
#guard !chargePermitted .startingDeposit true
#guard !chargePermitted .recoverFromWagesOrEntitlements false
#guard chargePermitted .recoverFromWagesOrEntitlements true
#guard fallback true true false false == .flagStateMustArrange
#guard fallback true false true true == .departureOrNationalityStateMayArrange
#guard fallback false false false true == .noFallback

private def unpaid : Abandonment := { violatesTerms := true, unpaidContractualWageMonths := 2 }
private def suppliesCut : Abandonment := { violatesTerms := true, leftWithoutNecessarySupport := true }

-- A2.5.2(2), (8): unpaid wages are one of several independent grounds.
#guard !({ unpaid with unpaidContractualWageMonths := 1 }).established
#guard unpaid.established && suppliesCut.established
#guard !({ unpaid with violatesTerms := false }).established
#guard !promptAssistanceDue .original deckhand unpaid .seafarer true
#guard promptAssistanceDue .amended deckhand suppliesCut .nominatedRepresentative true
#guard !promptAssistanceDue .amended deckhand unpaid .other true
#guard !promptAssistanceDue .amended deckhand unpaid .seafarer false

-- Four months of €2 000 wages and, separately, up to four months of €200 other entitlements.
-- Five months of wages and two months of allowances are due. None of the flight or food
-- expenses shares the ceiling. Receipt of €300 for the same loss is offset only if authorised.
private def claim : Assistance :=
  { wages := fixedRate 200000 1000000, otherEntitlements := fixedRate 20000 40000,
    repatriation := 85000, otherReasonableExpenses := 12000, remainingEssentialNeeds := 33000 }
#guard claim.minimumCover == 970000
#guard ({ claim with otherEntitlements := fixedRate 20000 100000 }).minimumCover == 1010000
#guard paymentDue (regimeOn ⟨2020, 2, 16⟩ false false) deckhand unpaid .seafarer true claim false 30000 ==
  some 970000
#guard paymentDue .amended deckhand unpaid .nominatedRepresentative true claim true 30000 == some 940000
#guard paymentDue .amended deckhand unpaid .other true claim false 0 == none
#guard transferableRights 1000000 940000 == 940000

-- A2.5.2 and A4.2.1: compulsory security versus carrying its evidence. Provider-specific
-- documents cannot be substituted by two copies of one provider's document.
private def evidence (id : Nat) : SecurityDocument :=
  ⟨id, .abandonment, true, true, true, true, true, true, true, true, true⟩
#guard repatriationSecurityRequired .original true
#guard !evidenceRequired .abandonment true false false
#guard evidenceRequired .abandonment true false true
#guard evidenceRequired .occupationalDeathOrDisability true false false
#guard !carriesEvidence .abandonment [] []
#guard !carriesEvidence .abandonment [1, 2] [evidence 1, evidence 1]
#guard !carriesEvidence .abandonment [1, 2] [evidence 1, { evidence 2 with englishOrTranslated := false }]
#guard carriesEvidence .abandonment [1, 2] [evidence 1, evidence 2]
#guard !carriesEvidence .occupationalDeathOrDisability [1] [evidence 1]
#guard cessationTimingOk ⟨2027, 6, 1⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 11, 1⟩)
#guard !cessationTimingOk ⟨2027, 6, 1⟩ ⟨2026, 12, 1⟩ (some ⟨2026, 11, 2⟩)
#guard cessationTimingOk ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ none
-- Occupational cover is formally terminated on the agreed expiry date. The crew must still
-- have been told in advance and the flag authority must receive the provider's notification.
#guard !occupationalTerminationOk ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ false (some ⟨2027, 5, 31⟩)
#guard !occupationalTerminationOk ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true none
#guard occupationalTerminationOk ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true (some ⟨2027, 6, 1⟩)
#guard !occupationalTerminationOk ⟨2027, 6, 1⟩ ⟨2027, 5, 1⟩ true (some ⟨2027, 4, 2⟩)
#guard coveredContractualClaim ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ true true true
#guard !coveredContractualClaim ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true true true
#guard compensationRoute true true true == .interimToAvoidHardship
#guard compensationRoute false false true == .fullWithoutDelay

end EuLaw.Social.MaritimeLabourTests
