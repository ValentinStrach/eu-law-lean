import EuLawLean.CivilJustice.OrderForPayment

/-!
# European order for payment, Regulation 1896/2006: tests

Typical cross-border debt collection situations. Parties are fictitious.
-/

namespace EuLaw.CivilJustice.OrderForPayment.Tests

open EuLaw.CivilJustice.OrderForPayment
open EuLaw.Time

-- Territorial scope and application in time (Arts. 2(3), 33)
#guard bound .DE && bound .IE && bound .PL
#guard !bound .DK && !bound .UK && !bound .CH
#guard applies ⟨2008, 12, 12⟩
#guard !applies ⟨2008, 12, 11⟩

-- Material scope (Art. 2)
#guard ({ amount := 100 } : Claim).inScope
#guard !({ amount := 100, matter := .nonContractual } : Claim).inScope
#guard ({ amount := 100, matter := .nonContractual, agreedOrAdmitted := true } : Claim).inScope
#guard ({ amount := 100, matter := .nonContractual, jointOwnership := true } : Claim).inScope
#guard !({ amount := 100, matter := .willsSuccession } : Claim).inScope
#guard !({ amount := 100, matter := .socialSecurity } : Claim).inScope
#guard !({ amount := 100, matter := .insolvency } : Claim).inScope

-- Art. 4: due and specific
#guard !({ amount := 100, dueAtApplication := false } : Claim).eligible
#guard !({ amount := 0 } : Claim).eligible

-- Fixtures
/-- Arts. 2 to 12: the French supplier of the non-vacuity witness. -/
def base : Application := frenchSupplier
-- A Dutch online shop sues an Austrian consumer before a Dutch court: Art. 6(2) excludes it.
/-- Art. 6(2): consumer defendant sued outside his domicile. -/
def shopNL : Application :=
  { claim := { amount := 45000 }, claimant := { domicile := .NL },
    defendant := { domicile := .AT, consumer := true }, court := .NL, lodged := ⟨2026, 3, 2⟩,
    consumerContract := true }
/-- Art. 6(2): consumer defendant sued at his domicile. -/
def shopAT : Application := { shopNL with court := .AT }
-- Both parties in Italy: not cross-border.
/-- Art. 3(1): purely domestic case. -/
def domestic : Application :=
  { claim := { amount := 45000 }, claimant := { domicile := .IT }, defendant := { domicile := .IT },
    court := .IT, lodged := ⟨2026, 3, 2⟩ }
-- Same, but the defendant habitually resides in Spain: cross-border.
/-- Art. 3(1): habitual residence in another Member State. -/
def residentES : Application := { domestic with defendant := { domicile := .IT, habitualResidence := .ES } }
/-- Art. 9(1): incomplete application. -/
def incomplete : Application := { base with formComplete := false }
/-- Art. 10(1): claim founded only in part. -/
def partly : Application := { base with foundedAmount := 300000 }
/-- Art. 11(1)(b): clearly unfounded claim. -/
def unfounded : Application := { base with appearsFounded := false }

-- Arts. 3, 6, 8 to 12
#guard examine base == .issue
#guard !shopNL.jurisdiction && examine shopNL == .reject
#guard shopAT.jurisdiction && examine shopAT == .issue
#guard !domestic.crossBorder && examine domestic == .reject
#guard residentES.crossBorder && examine residentES == .issue
#guard examine incomplete == .rectify
#guard examine partly == .proposePart 300000
#guard examine unfounded == .reject
#guard examine danishClaimant == .reject
#guard afterProposal 300000 .accepted == some 300000
#guard afterProposal 300000 .refused == none
#guard afterRectification .accepted && !afterRectification .late
#guard !appealAgainstRejection && newApplicationAllowedAfterRejection

-- Art. 12(1): lodged Monday 2 March 2026, 30 days: Wednesday 1 April 2026
#guard Date.ofDays (issueTarget [] ⟨2026, 3, 2⟩ 0) == ⟨2026, 4, 1⟩
-- Ten days to rectify push the target to 11 April 2026 (Saturday), hence Monday 13 April.
#guard Date.ofDays (issueTarget [] ⟨2026, 3, 2⟩ 10) == ⟨2026, 4, 13⟩

-- Art. 16(2): order served Friday 6 March 2026; 30 days end Sunday 5 April, Easter Monday
-- 6 April is a holiday, so the period ends Tuesday 7 April 2026.
/-- Art. 16(2) with Reg 1182/71: Good Friday and Easter Monday 2026. -/
def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]
#guard Date.ofDays (oppositionDeadline easter2026 ⟨2026, 3, 6⟩) == ⟨2026, 4, 7⟩
#guard oppositionInTime easter2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩
#guard !oppositionInTime easter2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 8⟩

-- Art. 17: effect of opposition
#guard continuation easter2026 base ⟨2026, 3, 6⟩ (some ⟨2026, 4, 1⟩) false == .nationalProcedure
#guard continuation easter2026 { base with requestsSmallClaims := true } ⟨2026, 3, 6⟩ (some ⟨2026, 4, 1⟩) true == .smallClaims
#guard continuation easter2026 { base with requestsSmallClaims := true } ⟨2026, 3, 6⟩ (some ⟨2026, 4, 1⟩) false == .nationalProcedure
#guard continuation easter2026 { base with opposesTransfer := true } ⟨2026, 3, 6⟩ (some ⟨2026, 4, 1⟩) false == .terminated
#guard continuation easter2026 base ⟨2026, 3, 6⟩ (some ⟨2026, 4, 20⟩) false == .enforceable
#guard continuation easter2026 base ⟨2026, 3, 6⟩ none false == .enforceable

-- Art. 18(1): five days allowed for a statement to arrive
#guard !declarableEnforceable easter2026 ⟨2026, 3, 6⟩ 5 none ⟨2026, 4, 12⟩
#guard declarableEnforceable easter2026 ⟨2026, 3, 6⟩ 5 none ⟨2026, 4, 13⟩
#guard !declarableEnforceable easter2026 ⟨2026, 3, 6⟩ 5 (some ⟨2026, 4, 7⟩) ⟨2026, 5, 1⟩
#guard declarableEnforceable easter2026 ⟨2026, 3, 6⟩ 5 (some ⟨2026, 4, 10⟩) ⟨2026, 5, 1⟩

-- Art. 19: no exequatur in Member States; Denmark is outside
#guard recognisedWithoutExequatur true .SE
#guard !recognisedWithoutExequatur true .DK
#guard !recognisedWithoutExequatur false .SE

-- Art. 20: review
#guard !reviewAvailable easter2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩
#guard reviewAvailable easter2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 8⟩
#guard ({ servedUnderArt14 := true, serviceTooLate := true, actsPromptly := true } : ReviewGrounds).justified
#guard !({ servedUnderArt14 := true, serviceTooLate := true } : ReviewGrounds).justified
#guard ({ clearlyWrong := true } : ReviewGrounds).justified
#guard !inForceAfterReview { forceMajeure := true, actsPromptly := true }
#guard inForceAfterReview {}

-- Art. 22: refusal of enforcement
#guard enforceableAmount 500000 200000 none == 300000
#guard enforceableAmount 500000 0 (some ⟨true, true, true⟩) == 0
#guard enforceableAmount 500000 0 (some ⟨true, true, false⟩) == 500000

-- Arts. 23 and 24
#guard stayAvailable true false .security && !stayAvailable true false .stay
#guard !stayAvailable false true .protectiveOnly
#guard !representationMandatory .application && !representationMandatory .opposition

end EuLaw.CivilJustice.OrderForPayment.Tests
