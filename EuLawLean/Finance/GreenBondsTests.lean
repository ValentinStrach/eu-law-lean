import EuLawLean.Finance.GreenBonds

/-!
# Tests for the European Green Bonds module (Regulation (EU) 2023/2631, consolidated 9 January 2024)

Realistic cases: a EUR 500 million corporate European Green Bond with a wind farm, a CapEx plan,
operating expenditure and the flexibility pocket; a sovereign bond financing subsidies; the
portfolio approach; grandfathering after an amendment of the technical screening criteria;
reporting periods and deadlines; securitisation; the voluntary templates; the registration of
external reviewers and the transitional regime; ESMA fines and periodic penalty payments.
Working-day deadlines are computed without public holidays (an empty holiday list).
-/

namespace EuLaw.Finance.GreenBonds.Tests

open EuLaw.Time EuLaw.Finance.GreenBonds
open EuLaw.Finance.SustainableFinance.Taxonomy (Activity Objective)

/-- Helper for the tests: EUR million, in cents (Art. 4). -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Dates (Art. 72) -/

#guard entryIntoForce == ⟨2023, 12, 20⟩
-- Art. 72(3): the Art. 69 notification regime already applied on 1 January 2024.
#guard applies .early ⟨2024, 1, 1⟩
#guard !applies .general ⟨2024, 12, 20⟩
#guard applies .general ⟨2024, 12, 21⟩
#guard !applies .thirdCountry ⟨2026, 6, 20⟩
#guard applies .thirdCountry ⟨2026, 6, 21⟩
-- Art. 15a: ESAP submission only from 10 January 2030.
#guard !esapSubmission ⟨2029, 12, 31⟩
#guard esapSubmission ⟨2030, 1, 10⟩
-- Art. 71: reports in December 2028 and December 2031.
#guard reviewReport 1 == ⟨2031, 12, 21⟩

/-! ## Activities (Art. 4 with Art. 3 of Regulation 2020/852) -/

/-- Test fixture (Art. 4(1)): onshore wind, aligned with the technical screening criteria. -/
def wind : Activity :=
  { contributes := fun o => o == .climateMitigation, harms := fun _ => false,
    minimumSafeguards := true, screeningCriteria := true }

/-- Test fixture (Art. 5(1)(a)): an activity without technical screening criteria in force. -/
def noCriteria : Activity :=
  { contributes := fun o => o == .biodiversity, harms := fun _ => false,
    minimumSafeguards := true, screeningCriteria := false }

/-- Test fixture (Art. 7(1)): a building renovation not yet aligned. -/
def renovation : Activity :=
  { contributes := fun o => o == .climateMitigation, harms := fun _ => false,
    minimumSafeguards := true, screeningCriteria := false }

/-- Test fixture (Art. 5(1)): an activity harming water, outside even the pocket. -/
def harmful : Activity :=
  { contributes := fun o => o == .climateMitigation, harms := fun o => o == .water,
    minimumSafeguards := true, screeningCriteria := true }

#guard wind.aligned
#guard !noCriteria.aligned && alignedExceptTSC noCriteria
#guard !alignedExceptTSC harmful

/-! ## A EUR 500 million corporate European Green Bond (Arts. 4, 5, 7) -/

/-- Test fixture (Art. 4(1)(a)): EUR 300 million for a wind farm. -/
def windFarm : Item := { category := .fixedAsset, amount := mio 300, activity := wind, date := ⟨2025, 3, 15⟩ }
/-- Test fixture (Art. 7(1)): EUR 100 million of capital expenditure under a CapEx plan. -/
def capexItem : Item :=
  { category := .capex, amount := mio 100, activity := renovation, date := ⟨2025, 6, 1⟩, capexPlan := true }
/-- Test fixture (Art. 4(1)(c)): EUR 20 million of operating expenditure from 1 June 2022. -/
def opexItem : Item := { category := .opex, amount := mio 20, activity := wind, date := ⟨2022, 6, 1⟩ }
/-- Test fixture (Art. 5(1)(a)): EUR 70 million in the flexibility pocket. -/
def flexItem : Item :=
  { category := .fixedAsset, amount := mio 70, activity := noCriteria, date := ⟨2025, 3, 15⟩,
    flex := some .noCriteriaInForce }
/-- Test fixture (Art. 4(1)(d)): EUR 8 million of loans granted in 2027. -/
def loanItem : Item := { category := .financialAsset, amount := mio 8, activity := wind, date := ⟨2027, 5, 1⟩ }

/-- Test fixture (Art. 4): issued 15 March 2025, seven years, EUR 2 million issuance costs. -/
def corpBond : Bond :=
  { kind := .corporate, issuance := ⟨2025, 3, 15⟩, maturity := ⟨2032, 3, 15⟩,
    proceeds := mio 500, issuanceCosts := mio 2,
    items := [windFarm, capexItem, opexItem, flexItem, loanItem],
    capexPlanDeadline := some ⟨2030, 12, 31⟩ }

#guard corpBond.base == mio 498
#guard corpBond.allocated == mio 498
-- EUR 70 million is 14,06 % of EUR 498 million: within the 15 % pocket.
#guard corpBond.flexAmount == mio 70
#guard corpBond.fullyAllocated
#guard 85 * corpBond.base ≤ 100 * corpBond.alignedAmount

/-- Test fixture (Art. 5(1)): EUR 80 million in the pocket, EUR 90 million for the CapEx plan. -/
def tooFlexible : Bond :=
  { corpBond with items := [windFarm, { capexItem with amount := mio 90 }, opexItem,
      { flexItem with amount := mio 80 }, loanItem] }

-- 80 / 498 = 16,06 %: above 15 %, the bond is not compliant.
#guard tooFlexible.allocated == mio 498
#guard !tooFlexible.fullyAllocated

/-- Test fixture (Art. 4(1)(c)): operating expenditure from 1 January 2022, more than three years
    before issuance. -/
def oldOpex : Item := { opexItem with date := ⟨2022, 1, 1⟩ }
#guard categoryOk .corporate ⟨2025, 3, 15⟩ opexItem
#guard !categoryOk .corporate ⟨2025, 3, 15⟩ oldOpex
-- Art. 4(1)(d): loans created up to 15 March 2030 count, not later ones.
#guard categoryOk .corporate ⟨2025, 3, 15⟩ { loanItem with date := ⟨2030, 3, 15⟩ }
#guard !categoryOk .corporate ⟨2025, 3, 15⟩ { loanItem with date := ⟨2030, 4, 1⟩ }

-- Art. 7(2): no CapEx plan deadline, or one after maturity, fails.
#guard !({ corpBond with capexPlanDeadline := none }).fullyAllocated
#guard !({ corpBond with capexPlanDeadline := some ⟨2032, 6, 30⟩ }).fullyAllocated
-- Art. 5(1): a harmful activity cannot fill the pocket.
#guard !flexUse .corporate ⟨2025, 3, 15⟩ { flexItem with activity := harmful }
-- Art. 5(1): the pocket needs a ground under point (a) or (b).
#guard !flexUse .corporate ⟨2025, 3, 15⟩ { flexItem with flex := none }

/-! ## A sovereign bond (Arts. 4(3), 13) -/

/-- Test fixture (Art. 4(3)): EUR 2 billion of subsidies for heat pumps. -/
def subsidies : Item :=
  { category := .publicExpenditure, amount := mio 2000, activity := wind, date := ⟨2026, 1, 1⟩ }

/-- Test fixture (Art. 4(3)): a EUR 10 billion sovereign European Green Bond. -/
def sovBond : Bond :=
  { kind := .sovereign, issuance := ⟨2026, 1, 20⟩, maturity := ⟨2046, 1, 20⟩,
    proceeds := mio 10000, items := [subsidies, { windFarm with amount := mio 8000 }] }

#guard sovBond.fullyAllocated
-- The same subsidies are not an admissible use for a company.
#guard !({ sovBond with kind := .corporate }).fullyAllocated
-- Art. 13: external reviewer alone, or with the State auditor reviewing allocation.
#guard postReviewersOk ⟨true, true⟩ && stateAuditorReviewsAllocation .sovereign ⟨true, true⟩
#guard !postReviewersOk ⟨false, true⟩

/-! ## Portfolio approach and financial assets (Arts. 4(2), 6, 8(2)) -/

-- A bank: EUR 1,2 billion of green mortgages against EUR 1 billion of outstanding EuGBs.
#guard portfolioCovered (mio 1200) (mio 1000)
#guard !portfolioCovered (mio 1000) (mio 1000)
-- Criteria that stopped applying on 30 June 2026 still count for a report of 30 June 2033.
#guard portfolioAssetEligible true ⟨2026, 6, 30⟩ ⟨2033, 6, 30⟩
#guard !portfolioAssetEligible true ⟨2026, 6, 30⟩ ⟨2033, 7, 1⟩
-- Art. 6(2): a fund investing via three layers into wind farms; not into a fourth layer.
#guard chainOk .corporate 3 .fixedAsset true
#guard !chainOk .corporate 4 .fixedAsset true
#guard !chainOk .corporate 2 .financialAsset true
#guard chainOk .sovereign 1 .publicExpenditure true

/-! ## CapEx plan and grandfathering (Arts. 7(3), 8) -/

-- CapEx plan deadline 31 December 2030: assessment by Monday 3 March 2031.
#guard Date.ofDays (capexAssessmentDeadline [] ⟨2030, 12, 31⟩) == ⟨2031, 3, 3⟩
#guard capexPlanRequired .capex true && !capexPlanRequired .fixedAsset true
-- Amended criteria applying from 1 January 2027: seven years end on Sunday 1 January 2034,
-- extended to Monday 2 January 2034.
#guard Date.ofDays (realignmentDeadline [] ⟨2027, 1, 1⟩) == ⟨2034, 1, 2⟩
#guard !mustMeetAmended [] .unallocated ⟨2027, 1, 1⟩ ⟨2034, 1, 2⟩
#guard mustMeetAmended [] .unallocated ⟨2027, 1, 1⟩ ⟨2034, 1, 3⟩
#guard mustMeetAmended [] .capexPlanPending ⟨2027, 1, 1⟩ ⟨2034, 1, 3⟩
#guard !mustMeetAmended [] .allocated ⟨2027, 1, 1⟩ ⟨2040, 1, 1⟩
#guard realignmentPlanInTime [] ⟨2027, 1, 1⟩ ⟨2033, 12, 1⟩

/-! ## Designation at issuance (Arts. 3, 9, 10, 14, 15, 17) -/

/-- Test fixture (Art. 14): a full prospectus with the CapEx plan summary. -/
def fullProspectus : Prospectus := ⟨false, true, true, true, true⟩

/-- Test fixture (Arts. 10 and 15): the corporate issue with a positive pre-issuance review. -/
def corpIssue : Issue :=
  { bond := corpBond, factsheet := true, preReview := some .positive,
    prospectus := fullProspectus, publishedBeforeIssuance := true }

#guard mayUseDesignation corpIssue
#guard !mayUseDesignation { corpIssue with preReview := some .negative }
#guard !mayUseDesignation { corpIssue with preReview := none }
-- Art. 14(4): no CapEx plan summary.
#guard !mayUseDesignation { corpIssue with prospectus := ⟨false, true, true, true, false⟩ }
-- Art. 72(2): no European Green Bond before 21 December 2024.
#guard !mayUseDesignation { corpIssue with bond := { corpBond with issuance := ⟨2024, 6, 1⟩ } }
-- Art. 17: synthetic securitisation.
#guard !mayUseDesignation { corpIssue with synthetic := true }
-- Art. 14(2): a Member State bond needs no prospectus.
#guard prospectusOk true ⟨true, false, false, false, false⟩
-- Art. 9: no approval for an issuer in a listed jurisdiction.
#guard !prospectusApprovable true true && prospectusApprovable false true

/-! ## Reporting (Arts. 11, 12, 15) -/

-- Art. 11(1): issued 15 March 2025; periods end 15 March 2026, 2027...
#guard reportPeriodEnd ⟨2025, 3, 15⟩ none 0 == ⟨2026, 3, 15⟩
#guard reportPeriodEnd ⟨2025, 3, 15⟩ none 1 == ⟨2027, 3, 15⟩
-- or, at the issuer's option, at the end of each calendar year.
#guard firstEndOk ⟨2025, 3, 15⟩ (calendarYearEnd ⟨2025, 3, 15⟩)
#guard reportPeriodEnd ⟨2025, 3, 15⟩ (some ⟨2025, 12, 31⟩) 1 == ⟨2026, 12, 31⟩
#guard !firstEndOk ⟨2025, 3, 15⟩ ⟨2026, 12, 31⟩
-- Reports until full allocation (period 2) and completion of the CapEx plan (period 5).
#guard reportDue 5 2 (some 5) && !reportDue 6 2 (some 5)
-- Art. 11(7): period ending 31 December 2025, public by Monday 28 September 2026.
#guard Date.ofDays (publicationDeadline [] ⟨2025, 12, 31⟩) == ⟨2026, 9, 28⟩
#guard Date.ofDays (reviewerHandover [] ⟨2025, 12, 31⟩) == ⟨2026, 6, 30⟩
-- Art. 11(4) to (6): review of the final report; portfolio reports unless unchanged.
#guard postReviewRequired .gradual ⟨true, false, false⟩
#guard !postReviewRequired .gradual ⟨false, false, true⟩
#guard postReviewRequired .portfolio ⟨false, false, true⟩
#guard postReviewRequired .gradual ⟨false, true, false⟩
-- Art. 12: impact report in 2028 after full allocation in 2027.
#guard impactReportOk ⟨2027, 6, 30⟩ ⟨2028, 3, 31⟩ ⟨2032, 3, 15⟩
#guard !impactReportOk ⟨2027, 6, 30⟩ ⟨2027, 3, 31⟩ ⟨2032, 3, 15⟩
-- Art. 15(1): documents online until 15 March 2033; ESMA notified within 30 days.
#guard availableUntil ⟨2032, 3, 15⟩ == ⟨2033, 3, 15⟩
#guard Date.ofDays (esmaNotificationDeadline [] ⟨2026, 9, 25⟩) == ⟨2026, 10, 26⟩
-- Art. 15(2), (3): with a prospectus, its language; otherwise English is enough.
#guard !languageOk true false true true
#guard languageOk false false true false

/-! ## Securitisation (Arts. 16 to 18) -/

-- Two originators, 30 % and 70 % of the pool: pro rata shares of EUR 100 million.
#guard proRata (mio 100) 30 100 == mio 30
#guard proRata (mio 100) 70 100 == mio 70
#guard !exposureAllowed .fossilChain true
#guard exposureAllowed .fossilPower true && !exposureAllowed .fossilPower false
#guard originatorBears .proceedsAndReports && !originatorBears .prospectus

/-! ## Voluntary templates (Arts. 20, 21) -/

#guard (preIssuanceElements .marketedGreen).length == 5
#guard (preIssuanceElements .sustainabilityLinked).contains .bondStructure
#guard supervisedUnder44 true ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ && !supervisedUnder44 true ⟨2031, 1, 1⟩ ⟨2030, 1, 1⟩

/-! ## External reviewers (Arts. 22 to 43, 69, 70) -/

/-- Test fixture (Art. 69): a Union reviewer that notified ESMA but is not yet registered. -/
def notifiedOnly : Reviewer := ⟨false, true, false, false⟩

#guard reviewerTitle ⟨2024, 12, 20⟩ == .notYet
#guard mayReview notifiedOnly ⟨2025, 2, 1⟩
#guard mayReview notifiedOnly ⟨2026, 6, 21⟩
#guard !mayReview notifiedOnly ⟨2026, 6, 22⟩
#guard mayReview { notifiedOnly with registered := true } ⟨2026, 6, 22⟩
#guard !transitionalRepresentativeOk ⟨true, true, false, false⟩

-- Application received Monday 2 February 2026: completeness by 2 March 2026 (Art. 23(3)),
-- recognition by 16 March 2026 (Art. 42(5)).
#guard Date.ofDays (completenessDeadline [] .registration ⟨2026, 2, 2⟩) == ⟨2026, 3, 2⟩
#guard Date.ofDays (completenessDeadline [] .recognition ⟨2026, 2, 2⟩) == ⟨2026, 3, 16⟩
-- Complete on 2 March 2026: decision by 4 May 2026, or 25 May 2026 with outsourcing.
#guard Date.ofDays (decisionDeadline [] .registration ⟨2026, 3, 2⟩ false) == ⟨2026, 5, 4⟩
#guard Date.ofDays (decisionDeadline [] .registration ⟨2026, 3, 2⟩ true) == ⟨2026, 5, 25⟩
-- Art. 43(3): no extension for an endorsement.
#guard decisionDeadline [] .endorsement ⟨2026, 3, 2⟩ true == decisionDeadline [] .endorsement ⟨2026, 3, 2⟩ false
-- Adopted Monday 4 May 2026: effect on Monday 11 May 2026.
#guard Date.ofDays (takesEffect [] ⟨2026, 5, 4⟩) == ⟨2026, 5, 11⟩
#guard (⟨true, true, true, true, true⟩ : Applicant).registrable
#guard !(⟨true, true, false, true, true⟩ : Applicant).registrable
-- Art. 24(1): change notified 1 September 2026; ESMA objects on 3 November 2026, in time.
#guard Date.ofDays (objectionDeadline [] ⟨2026, 9, 1⟩) == ⟨2026, 11, 3⟩
#guard changeBlocked [] ⟨2026, 9, 1⟩ (some ⟨2026, 11, 3⟩)
#guard !changeBlocked [] ⟨2026, 9, 1⟩ (some ⟨2026, 11, 4⟩)
#guard !outsourcingOk false true
-- Art. 34: records until 15 March 2037, or 2042 after withdrawal.
#guard recordsKeptUntil ⟨2032, 3, 15⟩ false == ⟨2037, 3, 15⟩
#guard recordsKeptUntil ⟨2032, 3, 15⟩ true == ⟨2042, 3, 15⟩
#guard significantShareholder 1000 0 && !significantShareholder 999 999
#guard !mayIssueReview true false false && !mayIssueReview false false true
#guard earliestThirdCountryWithdrawal ⟨2026, 9, 1⟩ == ⟨2026, 10, 1⟩

/-! ## Supervision and penalties (Arts. 44, 45, 49, 59 to 61) -/

#guard supervisor false false == .prospectusAuthority
#guard supervisor false true == .securitisationAuthority
#guard supervisor true false == .none
-- Suspension from Monday 13 April 2026: at most until Monday 27 April 2026.
#guard Date.ofDays (suspensionEnd [] ⟨2026, 4, 13⟩) == ⟨2026, 4, 27⟩
#guard designationStatementFrom ⟨2026, 5, 31⟩ == ⟨2026, 8, 31⟩
-- Art. 49(4)(e): EUR 1 million maximum for a company with EUR 1 billion turnover (EUR 500 000
-- reached); EUR 400 000 is enough only up to EUR 80 million of turnover (0,5 % reached).
#guard nationalMaxOk true (eur 1000000) (mio 1000) none
#guard nationalMaxOk true (eur 400000) (mio 50) none
#guard !nationalMaxOk true (eur 400000) (mio 100) none
#guard !nationalMaxOk false (eur 50000) 0 (some (eur 30000))
-- Art. 59(2)(a): registered 1 March 2026 and never used: withdrawal after 1 March 2029.
#guard !unusedRegistration ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ false
#guard unusedRegistration ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ false
-- Art. 60: EUR 20 000 to 200 000, at least the benefit.
#guard fine (eur 50000) 0 == eur 50000
#guard fine (eur 10000) 0 == eur 20000
#guard fine (eur 300000) 0 == eur 200000
#guard fine (eur 100000) (eur 350000) == eur 350000
#guard singleFine [eur 30000, eur 120000, eur 45000] == eur 120000
-- Art. 61: EUR 1 million average daily turnover: EUR 30 000 per day; natural person with
-- EUR 1 000 daily income: EUR 20 per day.
#guard dailyPenalty false (eur 1000000) == eur 30000
#guard dailyPenalty true (eur 1000) == eur 20
#guard penaltyEnd ⟨2026, 3, 1⟩ == ⟨2026, 9, 1⟩
-- Ten days of delay from 10 March 2026.
#guard totalPenalty false (eur 1000000) ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 20⟩ == eur 300000
-- Delay running past 1 September 2026 is capped at the six months.
#guard totalPenalty false (eur 100) ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ == eur 3 * 184

end EuLaw.Finance.GreenBonds.Tests
