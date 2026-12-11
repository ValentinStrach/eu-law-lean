import EuLawLean.Finance.CreditRatingAgencies

/-!
# Tests for the Credit Rating Agencies module (Regulation (EC) No 1060/2009, consolidated
17 January 2025)

Realistic cases: scope and regulatory use of ratings, a registration file in 2027, the
conflicts test for shareholders of a CRA, cross-holdings between CRAs, re-securitisation
rotation, the 2027 sovereign calendar, ESMA fines for a large and a small CRA, periodic penalty
payments, the transitional use of ratings after a withdrawal and civil liability claims.
-/

namespace EuLaw.Finance.CreditRatingAgencies.Tests

open EuLaw.Time EuLaw.Finance.CreditRatingAgencies

/-! ## Scope and use (Arts. 2, 4, 5) -/

/-- Test fixture (Art. 2): a public corporate rating by a registered CRA. -/
def publicRating : RatingFacts :=
  ⟨true, true, false, false, false, false, false, false, false, false⟩
/-- Test fixture (Art. 2(2)(a)): a private rating on individual order. -/
def privateRating : RatingFacts :=
  ⟨true, false, true, false, false, false, false, false, false, false⟩
/-- Test fixture (Art. 2(2)(d)): a central bank rating meeting the four conditions. -/
def cbRating : RatingFacts :=
  ⟨true, true, false, false, false, true, true, true, true, true⟩

#guard publicRating.inScope
#guard !privateRating.inScope
#guard !cbRating.inScope

/-- Test fixture (Art. 4(3)): an endorsement meeting every condition except (g). -/
def endorsementNoG : Endorsement := ⟨true, true, true, true, true, true, false, true⟩
/-- Test fixture (Art. 5(1)): a certified third-country CRA. -/
def certified : Certification := ⟨true, true, true, true, true⟩

-- A rating of a registered Union CRA may be used by a bank for regulatory purposes.
#guard usableForRegulatoryPurposes .registered
-- Endorsement fails without (g), unless an equivalence decision exists (Art. 4(6)).
#guard !usableForRegulatoryPurposes (.endorsed endorsementNoG false)
#guard usableForRegulatoryPurposes (.endorsed endorsementNoG true)
-- Certified CRA: only for third-country entities or instruments.
#guard usableForRegulatoryPurposes (.thirdCountry certified true)
#guard !usableForRegulatoryPurposes (.thirdCountry certified false)
#guard !usableForRegulatoryPurposes .other

/-! ## Registration (Arts. 15 to 18) -/

-- Application received on Friday 8 January 2027: completeness assessed by Friday 5 February.
#guard Date.ofDays (completenessDay [] (Date.toDays ⟨2027, 1, 8⟩)) == ⟨2027, 2, 5⟩
-- Completeness notified on Monday 1 February 2027: decision by Monday 5 April (45 days).
#guard Date.ofDays (decisionDay [] (Date.toDays ⟨2027, 2, 1⟩) false false) == ⟨2027, 4, 5⟩
-- Extended for endorsement: 60 working days, Monday 26 April.
#guard Date.ofDays (decisionDay [] (Date.toDays ⟨2027, 2, 1⟩) false true) == ⟨2027, 4, 26⟩
-- A group: 55 working days (Monday 19 April), 70 if extended (Monday 10 May).
#guard Date.ofDays (decisionDay [] (Date.toDays ⟨2027, 2, 1⟩) true false) == ⟨2027, 4, 19⟩
#guard Date.ofDays (decisionDay [] (Date.toDays ⟨2027, 2, 1⟩) true true) == ⟨2027, 5, 10⟩
-- With an illustrative holiday on Monday 29 March 2027 the 45th working day is Tuesday 6 April.
#guard Date.ofDays (decisionDay [⟨2027, 3, 29⟩] (⟨2027, 2, 1⟩ : Date).toDays false false) == ⟨2027, 4, 6⟩
-- Decision adopted on Monday 5 April: effect and notification on Monday 12 April.
#guard Date.ofDays (effectDay [] (Date.toDays ⟨2027, 4, 5⟩)) == ⟨2027, 4, 12⟩
#guard Date.ofDays (notificationDay [] (Date.toDays ⟨2027, 4, 5⟩)) == ⟨2027, 4, 12⟩
-- List updated on 12 April: OJ publication by 12 May 2027.
#guard ojPublicationDue ⟨2027, 4, 12⟩ == ⟨2027, 5, 12⟩
-- Extension grounds of Art. 16(2).
#guard typicalExtensionGround true false false
#guard !typicalExtensionGround false false false
#guard mayApplyForRegistration true true
#guard !mayApplyForRegistration true false

/-! ## Withdrawal and supervisory measures (Arts. 20 and 24) -/

/-- Test fixture (Art. 20(1)(a)): a CRA whose last rating was on 10 January 2027. -/
def idleCRA : WithdrawalFacts := ⟨false, ⟨2027, 1, 10⟩, false, false⟩

#guard !idleCRA.mustWithdraw ⟨2027, 7, 9⟩
#guard idleCRA.mustWithdraw ⟨2027, 7, 10⟩

-- Withdrawal made public on Wednesday 3 March 2027.
#guard transitionalUseEnd [] ⟨2027, 3, 3⟩ true false == ⟨2027, 3, 17⟩
#guard transitionalUseEnd [] ⟨2027, 3, 3⟩ false false == ⟨2027, 6, 3⟩
#guard transitionalUseEnd [] ⟨2027, 3, 3⟩ false true == ⟨2027, 9, 3⟩
-- Decision adopted on Monday 1 March 2027: public by Monday 15 March.
#guard Date.ofDays (publicationDay [] (Date.toDays ⟨2027, 3, 1⟩)) == ⟨2027, 3, 15⟩

/-! ## Board and exemptions (Art. 6(3), Annex I Section A) -/

#guard boardOk 6 2
#guard !boardOk 7 2
#guard !boardOk 3 1
#guard independentTermOk 5 false
#guard !independentTermOk 4 true
#guard art6_3Eligible 35 true true true
#guard !art6_3Eligible 50 true true true
#guard groupExemptionsOk [true, false]
#guard !groupExemptionsOk [true, true]

/-! ## Conflicts of interest (Annex I Section B) -/

/-- Test fixture (point 3(aa)): 12 % shareholder of the CRA holding 11 % of the rated bank. -/
def bigHolder : Shareholder := ⟨1200, 1200, false, 1100, 0, false⟩
/-- Test fixture (point 3a(a)): 7 % shareholder of the CRA holding 6 % of the rated bank. -/
def midHolder : Shareholder := ⟨700, 700, false, 600, 0, false⟩
/-- Test fixture (point 3(ca)): 10 % voting rights, sitting on the rated entity's board. -/
def boardHolder : Shareholder := ⟨0, 1000, false, 0, 0, true⟩
/-- Test fixture: 4 % shareholder holding 30 % of the rated entity. -/
def smallHolder : Shareholder := ⟨400, 400, false, 3000, 0, false⟩

/-- Test fixture (point 3): a clean file with the given shareholders. -/
def file (sh : List Shareholder) : ConflictFacts := ⟨false, sh, false, 0, 0, false, false⟩

#guard (file [bigHolder]).newRating == .refrain
#guard (file [midHolder]).newRating == .issueWithDisclosure
#guard (file [boardHolder]).newRating == .refrain
#guard (file [smallHolder]).newRating == .issue
-- Point 3(ba): the rated entity holds 10 % of the CRA's voting rights.
#guard ({ file [] with ratedVotesInCRA := 1000 }).newRating == .refrain
#guard ({ file [] with ratedVotesInCRA := 999 }).newRating == .issue
-- Point 2: a client bringing 6 % of revenue is named, 5 % is not ("more than").
#guard mustDiscloseClient 6 100
#guard !mustDiscloseClient 5 100
-- Point 4: a 5 % shareholder may not advise the rated entity.
#guard consultancyBarred false midHolder
#guard !consultancyBarred false smallHolder

/-! ## Cross-holdings (Art. 6a) -/

/-- Test fixture (Art. 6a(1)(a)): 6 % of CRA A and 5 % of the capital of CRA B. -/
def crossA : CrossHolding := ⟨600, 600, 500, false, 0, false, false, false, false⟩

#guard crossA.prohibited
#guard !({ crossA with capitalInCRA := 400, votesInCRA := 400 }).prohibited
-- Through a diversified fund: point (a) does not apply, but 5 % of the votes does (b).
#guard !({ crossA with viaDiversifiedScheme := true }).prohibited
#guard ({ crossA with viaDiversifiedScheme := true, votesInOther := 500 }).prohibited
#guard !({ crossA with sameGroup := true }).prohibited
#guard ({ crossA with capitalInOther := 0, onBoard := true }).prohibited

/-! ## Re-securitisation rotation (Art. 6b) -/

-- A large CRA (300 rating staff, EUR 500 million turnover); contract of 1 March 2022.
#guard mayRateNewResec 300 (eur 500000000) [] ⟨2022, 3, 1⟩ ⟨2026, 3, 1⟩
#guard !mayRateNewResec 300 (eur 500000000) [] ⟨2022, 3, 1⟩ ⟨2026, 3, 2⟩
-- Four CRAs each above 10 %: no limit; exactly 10 % does not count.
#guard mayRateNewResec 300 (eur 500000000) [3000, 2500, 1500, 1200] ⟨2022, 3, 1⟩ ⟨2027, 1, 4⟩
#guard !mayRateNewResec 300 (eur 500000000) [3000, 2500, 1500, 1000] ⟨2022, 3, 1⟩ ⟨2027, 1, 4⟩
-- A CRA with EUR 8 million of rating turnover is outside the Article (Art. 6b(5)).
#guard mayRateNewResec 300 (eur 8000000) [] ⟨2022, 3, 1⟩ ⟨2027, 1, 4⟩
-- A 2010 contract counts from 20 June 2013 (Art. 6b(6)).
#guard resecIssuanceEnd ⟨2010, 1, 1⟩ == ⟨2017, 6, 20⟩
-- Cooling-off: four years at most, otherwise the contract's length.
#guard coolingOffEnd ⟨2026, 3, 1⟩ 72 == ⟨2030, 3, 1⟩
#guard coolingOffEnd ⟨2026, 3, 1⟩ 24 == ⟨2028, 3, 1⟩
#guard !mayContractAgain ⟨2026, 3, 1⟩ 48 ⟨2030, 3, 1⟩
#guard mayContractAgain ⟨2026, 3, 1⟩ 48 ⟨2030, 3, 2⟩
#guard mayMonitor ⟨2022, 3, 1⟩ ⟨2025, 12, 1⟩

/-! ## Analyst rotation (Annex I Section C) -/

#guard rotationLimitYears false .lead == some 4
#guard rotationLimitYears false .analyst == none
#guard rotationLimitYears true .analyst == some 5
#guard rotationLimitYears true .approver == some 7
#guard !mayJoinRatedEntity ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩
#guard mayJoinRatedEntity ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩

/-! ## Methodologies and sovereign ratings (Arts. 8 and 8a) -/

#guard nextReviewDue true ⟨2027, 3, 5⟩ == ⟨2027, 9, 5⟩
#guard nextReviewDue false ⟨2027, 3, 5⟩ == ⟨2028, 3, 5⟩
#guard consultationEnd ⟨2027, 1, 31⟩ == ⟨2027, 2, 28⟩
#guard reviewAfterChange ⟨2027, 2, 1⟩ == ⟨2027, 8, 1⟩

/-- Test fixture (Art. 8a(3)): calendar for 2027, published on 18 December 2026. -/
def cal2027 : SovereignCalendar :=
  ⟨2027, ⟨2026, 12, 18⟩, [⟨2027, 3, 5⟩, ⟨2027, 6, 4⟩, ⟨2027, 9, 3⟩], [⟨2027, 1, 8⟩]⟩

#guard isFriday ⟨2027, 3, 5⟩
#guard cal2027.ok
-- A fourth unsolicited date is not allowed.
#guard !({ cal2027 with unsolicited := cal2027.unsolicited ++ [(⟨2027, 12, 3⟩ : Date)] }).ok
-- Thursday 4 March 2027 is not a Friday.
#guard !({ cal2027 with unsolicited := [⟨2027, 3, 4⟩] }).ok
-- Published in November: not "at the end of December".
#guard !({ cal2027 with publishedOn := ⟨2026, 11, 27⟩ }).ok
-- Publication times in minutes from Friday 00:00: close 17:30, Monday opening 09:00.
#guard publicationTimeOk 1050 4860 1080
#guard !publicationTimeOk 1050 4860 1020
#guard !publicationTimeOk 1050 4860 4830
-- Off-calendar publication only with necessity and explanation (Art. 8a(4)).
#guard publicationOnCalendar cal2027 true ⟨2027, 6, 4⟩ false false
#guard !publicationOnCalendar cal2027 true ⟨2027, 6, 11⟩ false false
#guard publicationOnCalendar cal2027 true ⟨2027, 6, 11⟩ true true

/-! ## Several CRAs and ESAP (Arts. 8c, 8d, 13a) -/

/-- Test fixture (Art. 8c(2)): two unrelated CRAs. -/
def unrelated : PairLinks := ⟨false, false, false, false, false, false⟩

#guard doubleRatingOk 2 [unrelated]
#guard !doubleRatingOk 1 []
#guard !doubleRatingOk 2 [{ unrelated with sameGroup := true }]
#guard !art8dOk [3500, 3000] false
#guard art8dOk [3500, 3000] true
#guard art8dOk [3500, 800] false
#guard art8dOk [3500] false
#guard fineDue true true
#guard !fineDue true false
#guard !esapRequired ⟨2028, 1, 9⟩
#guard esapRequired ⟨2028, 1, 10⟩

/-! ## Fines (Art. 36a, Annexes III and IV) -/

-- Point 26a of Section I (rotation breach) is in bracket (a); point 53 in (b) and (c).
#guard brackets ⟨.conflicts, 26, 1⟩ == [.a]
#guard brackets ⟨.conflicts, 53, 0⟩ == [.b, .c]
#guard brackets ⟨.conflicts, 20, 1⟩ == [.h]
#guard brackets ⟨.obstacles, 3, 0⟩ == [.f]
#guard brackets ⟨.obstacles, 3, 1⟩ == [.e]
#guard brackets ⟨.disclosure, 4, 2⟩ == [.h]
-- Basic amount by turnover: low, middle (10 and 50 million included), high.
#guard basicAmount .a (eur 2000000) == eur 500000
#guard basicAmount .a (eur 10000000) == eur 625000
#guard basicAmount .a (eur 50000000) == eur 625000
#guard basicAmount .a (eur 60000000) == eur 750000
-- Large CRA, intentional rotation breach lasting over six months: EUR 1 875 000.
#guard fineFor .a (eur 60000000) [.overSixMonths, .intentional] [] 0 == eur 1875000
-- Small CRA (EUR 2 million turnover): the 20 % cap gives EUR 400 000.
#guard fineFor .a (eur 2000000) [.intentional] [] 0 == eur 400000
-- Section II point 3, middle bracket, self-reported short breach: 30 000 less 21 000.
#guard fineFor .f (eur 30000000) [] [.selfReported, .shortObstacleOrDisclosure] 0 == eur 9000
-- Two repetitions: 1,1 twice adds 20 %.
#guard fineFor .c (eur 60000000) [.repeated, .repeated] [] 0 == eur 240000
-- Financial benefit of EUR 80 000 exceeds the basic amount: the fine is the benefit.
#guard fineFor .f (eur 5000000) [] [] (eur 80000) == eur 80000
-- One act, two infringements: only the higher fine.
#guard fineForAct [eur 400000, eur 250000] == eur 400000
-- The short-duration mitigating factor is not available for Section I.
#guard !Mitigating.eligible ⟨.conflicts, 5, 0⟩ 3 .shortObstacleOrDisclosure
#guard Mitigating.eligible ⟨.disclosure, 5, 0⟩ 3 .shortObstacleOrDisclosure

/-! ## Periodic penalty payments (Art. 36b) -/

#guard periodicPenaltyDaily false (eur 100000) == eur 3000
#guard periodicPenaltyDaily true (eur 1000) == eur 20
#guard periodicPenaltyEnd ⟨2027, 3, 15⟩ == ⟨2027, 9, 15⟩

/-! ## Civil liability (Art. 35a) -/

/-- Test fixture (Art. 35a(1)): an investor who relied with due care on an inflated rating. -/
def investorClaim : Claim := ⟨.investor, true, true, true, true, false, false⟩
/-- Test fixture (Art. 35a(1)): an issuer whose own misleading data caused the error. -/
def issuerClaim : Claim := ⟨.issuer, true, true, true, false, true, true⟩

#guard investorClaim.available
#guard !({ investorClaim with reasonableReliance := false }).available
#guard !({ investorClaim with impact := false }).available
#guard !issuerClaim.available
#guard ({ issuerClaim with causedByIssuerInfo := false }).available
#guard (LiabilityClause.mk false true true).effective
#guard !(LiabilityClause.mk false true false).effective
#guard !(LiabilityClause.mk true true true).effective

/-! ## Records, fees and dates -/

#guard recordsKeptUntil ⟨2020, 1, 1⟩ none == ⟨2025, 1, 1⟩
#guard recordsKeptUntil ⟨2020, 1, 1⟩ (some ⟨2023, 6, 1⟩) == ⟨2026, 6, 1⟩
#guard recordsKeptUntil ⟨2020, 1, 1⟩ (some ⟨2021, 1, 1⟩) == ⟨2025, 1, 1⟩
#guard feesCoverExpenditure (eur 120000) (eur 100000)
#guard !feesCoverExpenditure (eur 90000) (eur 100000)
#guard art4_1Applies == ⟨2010, 12, 7⟩

end EuLaw.Finance.CreditRatingAgencies.Tests
