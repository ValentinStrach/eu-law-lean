import EuLawLean.Finance.AMLA

/-!
# Tests for the AMLA module (Regulation (EU) 2024/1620, consolidated 10 November 2025)

Realistic cases: application dates, the first and later selections of directly supervised
entities (a pool of banks, an insurer, a payment institution and a crypto-asset service provider,
then 41 qualifying groups), the deadlines of the selection, transfers and reviews around
Christmas, pecuniary sanctions for a large bank and a small payment institution, periodic penalty
payments, and the voting rules of the General and Executive Boards.
-/

namespace EuLaw.Finance.AMLA.Tests

open EuLaw.Time EuLaw.Finance.AMLA

/-! ## Dates (Arts. 4, 106, 108) -/

#guard seatCity == "Frankfurt am Main" && seatMemberState == .germany
#guard entryIntoForce == ⟨2024, 6, 26⟩
-- Governance articles applied from entry into force, supervision rules from 1 July 2025.
#guard appliesFrom 61 == ⟨2024, 6, 26⟩
#guard appliesFrom 22 == ⟨2025, 7, 1⟩
#guard appliesFrom 13 == ⟨2025, 7, 1⟩
#guard appliesFrom 103 == ⟨2025, 12, 31⟩
-- Art. 11 for a non-financial supervisor: voluntary in 2027, binding from 27 June 2028.
#guard !art11Applies false ⟨2027, 1, 1⟩
#guard art11Applies true ⟨2027, 1, 1⟩
#guard art11Applies false ⟨2028, 6, 27⟩

/-! ## Selection (Arts. 12, 13, 106) -/

-- A bank group in 14 Member States, high residual risk.
/-- Test fixture (Art. 13): bank group A. -/
def bankA : Entity := ⟨1, 14, .high, 30, 100, [.germany, .france, .netherlands], [.germany]⟩
-- A bank in six Member States, high risk, 10 % of transactions with third countries.
/-- Test fixture (Art. 13): bank B. -/
def bankB : Entity := ⟨2, 6, .high, 10, 100, [.spain], [.spain]⟩
-- A payment institution in five Member States: outside Art. 12(1).
/-- Test fixture (Art. 13): payment institution C. -/
def paymentC : Entity := ⟨3, 5, .high, 50, 100, [.malta], [.malta]⟩
-- An insurer in 20 Member States with a substantial risk profile.
/-- Test fixture (Art. 13): insurer D. -/
def insurerD : Entity := ⟨4, 20, .substantial, 5, 100, [.ireland, .luxembourg], [.luxembourg]⟩
-- A crypto-asset service provider in six Member States, 40 % with third countries.
/-- Test fixture (Art. 13): crypto-asset service provider E. -/
def caspE : Entity := ⟨5, 6, .high, 40, 100, [.cyprus], [.cyprus]⟩

/-- Test fixture (Art. 13): the pool assessed. -/
def pool : List Entity := [bankA, bankB, paymentC, insurerD, caspE]

#guard qualifying pool == [bankA, bankB, caspE]
#guard !inScope paymentC && inScope insurerD && !qualifies insurerD
-- No cap: all three qualifying entities are selected.
#guard mainSelection none pool == [bankA, bankB, caspE]
-- The ranking mechanism at small scale: with room for two, the crypto-asset provider beats
-- bank B on the third-country ratio (same number of Member States).
#guard mainSelection (some 2) pool == [bankA, caspE]
#guard ranksAhead bankA caspE && ranksAhead caspE bankB && !ranksAhead bankB caspE
-- Later selection: Malta has no selected entity, so the payment institution established there
-- with a high risk profile is added (Art. 13(3)); Spain and Germany are covered.
#guard fullSelection false none pool [.malta, .spain, .germany] == [bankA, bankB, caspE, paymentC]
-- Luxembourg: the only entity there has a substantial profile, nobody is added.
#guard fullSelection false none pool [.luxembourg] == [bankA, bankB, caspE]
-- First selection: no additional selection (Art. 106(3)).
#guard fullSelection true none pool [.malta] == [bankA, bankB, caspE]
#guard additionalPick pool .malta == some paymentC

-- 41 qualifying groups in 6 to 15 Member States, ratio equal to the identifier in percent.
/-- Test fixture (Art. 106(2)): 41 qualifying groups. -/
def bigPool : List Entity := (List.range 41).map (fun i => ⟨i, 6 + i % 10, .high, i, 100, [], []⟩)

#guard (qualifying bigPool).length == 41
-- First selection: capped at 40; group 0 (six Member States, lowest ratio) drops out.
#guard selectionCap true 41 none == some 40
#guard (mainSelection (selectionCap true 41 none) bigPool).length == 40
#guard !(mainSelection (selectionCap true 41 none) bigPool).any (fun e => e.id == 0)
#guard (mainSelection (selectionCap true 41 none) bigPool).any (fun e => e.id == 10)
-- Later selection: a limit of 40 is invalid (must exceed 40), so all 41 are selected; 41 is valid.
#guard selectionCap false 41 (some 40) == none
#guard (mainSelection (selectionCap false 41 (some 40)) bigPool).length == 41
#guard selectionCap false 41 (some 41) == some 41
-- With exactly 40 qualifying in the first selection there is no cap at all.
#guard selectionCap true 40 none == none

/-! ## Timeline of the selection (Art. 13(4) and (6)) -/

-- First selection commenced on 1 July 2027: six months end on Saturday 1 January 2028 (also New
-- Year), moved to Monday 3 January.
#guard Date.ofDays (selectionConclusionDeadline [] firstSelectionDeadline) == ⟨2028, 1, 3⟩
-- If 3 January 2028 were also a holiday at the seat, Tuesday 4 January.
#guard Date.ofDays (selectionConclusionDeadline [⟨2027, 12, 25⟩, ⟨2028, 1, 1⟩, ⟨2028, 1, 3⟩]
  firstSelectionDeadline) == ⟨2028, 1, 4⟩
-- List published on 3 January 2028: direct supervision from 3 July 2028.
#guard directSupervisionStart ⟨2028, 1, 3⟩ == ⟨2028, 7, 3⟩
-- Second selection three years after the first commenced.
#guard selectionStart firstSelectionDeadline 1 == ⟨2030, 7, 1⟩
-- A bank left off the second list stays supervised until supervision under it starts.
#guard remainsSupervised true false ⟨2031, 1, 1⟩ ⟨2030, 12, 31⟩
#guard !remainsSupervised true false ⟨2031, 1, 1⟩ ⟨2031, 1, 1⟩
#guard remainsSupervised true true ⟨2031, 1, 1⟩ ⟨2031, 6, 1⟩

/-! ## Transfers (Arts. 14 and 32) -/

-- Request of 1 September 2028: two months end on 1 November, unless a later transfer date is
-- proposed.
#guard Date.ofDays (art14AssessmentDeadline [] ⟨2028, 9, 1⟩ ⟨2028, 9, 15⟩) == ⟨2028, 11, 1⟩
#guard Date.ofDays (art14AssessmentDeadline [] ⟨2028, 9, 1⟩ ⟨2029, 1, 1⟩) == ⟨2029, 1, 1⟩
#guard art14MayAgree ⟨false, false, true⟩ && !art14MayAgree ⟨false, false, false⟩

/-- Test fixture (Art. 32): holidays assumed at the seat around Christmas 2026. -/
def hol : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

-- Request to act notified on Monday 14 December 2026: ten working days end on 30 December.
#guard Date.ofDays (art32ReplyDeadline hol ⟨2026, 12, 14⟩) == ⟨2026, 12, 30⟩
#guard Date.ofDays (art32ReplyDeadline [] ⟨2026, 12, 14⟩) == ⟨2026, 12, 28⟩
-- Commission request received on 31 January 2027: decision by Monday 1 March.
#guard Date.ofDays (art32CommissionDeadline [] ⟨2027, 1, 31⟩) == ⟨2027, 3, 1⟩
-- Decision notified on 22 December 2026: the entity is deemed selected on 11 January 2027.
#guard Date.ofDays (art32DeemedSelected hol ⟨2026, 12, 22⟩) == ⟨2027, 1, 11⟩
-- Extension request for a transfer expiring on 1 December 2029.
#guard art32ExtensionAdmissible ⟨2029, 10, 1⟩ ⟨2029, 12, 1⟩ false
#guard !art32ExtensionAdmissible ⟨2029, 10, 2⟩ ⟨2029, 12, 1⟩ false
#guard !art32ExtensionAdmissible ⟨2029, 6, 1⟩ ⟨2029, 12, 1⟩ true
#guard art32LengthValid 36 && !art32LengthValid 37

/-! ## Administrative measures and publication (Arts. 21, 23, 25) -/

#guard measuresAvailable ⟨false, true, false⟩ && !measuresAvailable ⟨false, false, false⟩
#guard ppEnforceable .governanceChange && !ppEnforceable .recommendation
#guard !ppEnforceable .publicStatement
#guard mustPublishMeasure .restrictBusiness ⟨true, false, false⟩
#guard !mustPublishMeasure .restrictBusiness ⟨false, true, false⟩
#guard publicationUntil ⟨2029, 3, 1⟩ == ⟨2034, 3, 1⟩
#guard !nonPublicationAllowed true false && nonPublicationAllowed false false

/-! ## Pecuniary sanctions (Art. 22, Annexes I and II) -/

-- Annex II: CDD (AMLR Art. 20), transfer of funds information (TFR Art. 7), group-wide policies.
#guard annexIIKind .amlr 20 == some .cdd
#guard annexIIKind .tfr 7 == some .other
#guard annexIIKind .amlr 16 == some .groupWide
#guard annexIIKind .tfr 23 == some .internalControls
#guard annexIIKind .amlr 100 == none
#guard category .cdd true == some .a && category .other false == some .d
#guard category .internalControls true == none

-- Large bank group, EUR 2 billion turnover: basic range for point (a) up to EUR 20 million.
#guard maxBasic (eur 2000000000) .a == eur 20000000
#guard basicInRange (eur 2000000000) .a (eur 5000000)
#guard !basicInRange (eur 2000000000) .a (eur 400000)

/-- Test fixture (Annex I): intentional breach lasting more than six months. -/
def intentLong : Factors := ⟨0, true, false, true, false, false, false, false, false⟩

-- EUR 5 million x (1 + 0,5 + 2) = EUR 17,5 million, plus EUR 1 million benefit.
#guard sanction (eur 2000000000) .a (eur 5000000) intentLong (eur 1000000) == eur 18500000

/-- Test fixture (Annex I): systemic weaknesses and no remedial action. -/
def systemicNoRemedy : Factors := ⟨0, false, true, false, true, false, false, false, false⟩

-- Small payment institution, EUR 3 million turnover, point (b): EUR 100 000 x 2,9 = 290 000;
-- with a EUR 50 000 benefit it hits the 10 % ceiling of EUR 300 000.
#guard sanction (eur 3000000) .b (eur 100000) systemicNoRemedy 0 == eur 290000
#guard sanction (eur 3000000) .b (eur 100000) systemicNoRemedy (eur 50000) == eur 300000

/-- Test fixture (Annex I): every aggravating factor, one repetition. -/
def allAggravating : Factors := ⟨1, true, true, true, true, true, false, false, false⟩

-- Point (c): EUR 2 million x 6 = 12 million, capped at EUR 10 million.
#guard sanction 0 .c (eur 2000000) allAggravating 0 == eur 10000000
-- Point (e): no ceiling after coefficients.
#guard sanction 0 .e (eur 1000000) allAggravating 0 == eur 6000000

/-- Test fixture (Annex I): self-reporting and voluntary measures. -/
def reportedAndFixed : Factors := ⟨0, false, false, false, false, false, false, true, true⟩

-- Coefficients 0,4 and 0,6 together already remove the whole basic amount.
#guard adjustedAmount (eur 1000000) reportedAndFixed == 0
#guard adjustedAmount (eur 1000000) noFactors == eur 1000000

/-! ## Periodic penalty payments (Art. 23) -/

-- Legal person with EUR 365 million turnover: at most EUR 30 000 a day.
#guard ppDailyCap true (eur 365000000) 365 == eur 30000
-- Natural person with EUR 73 000 income: at most EUR 4 a day.
#guard ppDailyCap false (eur 73000) 365 == eur 4
-- Notified on 15 March 2028: six months to 15 September 2028.
#guard ppEnd ⟨2028, 3, 15⟩ false == ⟨2028, 9, 15⟩
-- Notified on 31 August 2028: first period to 28 February 2029, additional one to 28 August.
#guard ppEnd ⟨2028, 8, 31⟩ false == ⟨2029, 2, 28⟩
#guard ppEnd ⟨2028, 8, 31⟩ true == ⟨2029, 8, 28⟩
-- Total over 184 days at the daily maximum: EUR 5,52 million.
#guard ppTotalCap (eur 30000) ⟨2028, 3, 15⟩ ⟨2028, 9, 15⟩ == eur 5520000

/-! ## Review (Arts. 72 and 74) -/

-- Sanction decision notified on 15 September 2028: review requested by Monday 16 October.
#guard Date.ofDays (reviewRequestDeadline [] ⟨2028, 9, 15⟩) == ⟨2028, 10, 16⟩
-- Request received on 10 October 2028: opinion by 11 December (10 December is a Sunday).
#guard Date.ofDays (reviewOpinionDeadline [] ⟨2028, 10, 10⟩) == ⟨2028, 12, 11⟩
-- Suspension request deemed rejected from 25 October.
#guard Date.ofDays (suspensionDeemedRejected [] ⟨2028, 10, 10⟩) == ⟨2028, 10, 25⟩
#guard aborDecides 3 && !aborDecides 2

/-! ## Oversight and FIUs (Arts. 30, 34, 35, 40, 48, 51) -/

#guard cycleLengthValid 7 && !cycleLengthValid 8
#guard Date.ofDays (art34RecommendationDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 9, 2⟩
-- Formal opinion: 1 December 2026, or with the extension 1 January 2027, a holiday, so 4 January.
#guard Date.ofDays (art34OpinionDeadline [] ⟨2026, 9, 1⟩ false) == ⟨2026, 12, 1⟩
#guard Date.ofDays (art34OpinionDeadline hol ⟨2026, 9, 1⟩ true) == ⟨2027, 1, 4⟩
#guard followUpDue ⟨2027, 5, 1⟩ == ⟨2029, 5, 1⟩
#guard !fiuParticipationMandatory 2 && fiuParticipationMandatory 3
#guard Date.ofDays (jointAnalysisInviteDeadline [] ⟨2026, 12, 10⟩) == ⟨2026, 12, 15⟩
#guard Date.ofDays (jointAnalysisLaunchDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 31⟩
#guard Date.ofDays (jointAnalysisLaunchDeadline hol ⟨2026, 12, 11⟩) == ⟨2027, 1, 4⟩
#guard Date.ofDays (rtsObjectionEnd [] ⟨2026, 3, 16⟩ false) == ⟨2026, 6, 16⟩

/-! ## Governance (Arts. 57 to 70, 77, 102) -/

-- General Board of 28 voting members.
#guard adopted 28 15 13 false
#guard adopted 28 14 14 true && !adopted 28 14 14 false
-- With abstentions, 14 in favour is not a majority of 28, and there is no casting vote.
#guard !adopted 28 14 10 true
-- Executive Board of six: a 3-3 split is decided by the Chair; of seven, 3-3 fails.
#guard adopted (executiveBoardVoting false) 3 3 true
#guard !adopted (executiveBoardVoting true) 3 3 true
-- Qualified majority (Art. 61(2)): Germany, France, Italy and Poland can block; three small
-- States cannot.
#guard !decide (generalBoardQmv EuLaw.Institutions.population2026
  (EuLaw.Institutions.againstOnly [.germany, .france, .italy, .poland]))
#guard decide (generalBoardQmv EuLaw.Institutions.population2026
  (EuLaw.Institutions.againstOnly [.malta, .cyprus, .luxembourg]))
#guard canRequestMeeting 10 28 && !canRequestMeeting 9 28
#guard twoThirds 19 28 && !twoThirds 18 28
-- A term starting on 24 February 2025 ends on 24 February 2029; assessment window.
#guard termEnd ⟨2025, 2, 24⟩ == ⟨2029, 2, 24⟩
#guard inAssessmentWindow 12 ⟨2028, 6, 1⟩ (termEnd ⟨2025, 2, 24⟩)
#guard !inAssessmentWindow 12 ⟨2027, 12, 1⟩ (termEnd ⟨2025, 2, 24⟩)
#guard edTermEnd ⟨2025, 3, 1⟩ == ⟨2030, 3, 1⟩
#guard mayExtend false && !mayExtend true
-- Cooling-off: a member leaving on 30 June 2028 may join a selected entity from 30 December 2029.
#guard !mayJoinSelectedEntity ⟨2028, 6, 30⟩ ⟨2029, 12, 29⟩
#guard mayJoinSelectedEntity ⟨2028, 6, 30⟩ ⟨2029, 12, 30⟩
#guard decide (programmingAdoption 2026 < programmingTransmission 2026)
#guard decide (thematicPlansDue 2026 < programmingTransmission 2026)
#guard annualReportDue 2027 == ⟨2027, 7, 1⟩
#guard feeRatioOk 20 100 && !feeRatioOk 21 100
#guard evaluationDue 1 == ⟨2035, 12, 31⟩

end EuLaw.Finance.AMLA.Tests
