import EuLawLean.Institutions.Comitology

/-!
# Comitology: tests

Votes in examination and appeal committees with the 2026 population figures (Council Decision
(EU, Euratom) 2025/2427). Population shares in the comments are rounded down to 0.01 %.

## Glyphosate renewal, 2023

Commission Implementing Regulation (EU) 2023/2660 of 28 November 2023 renewing the approval of
glyphosate (OJ L, 2023/2660, 29.11.2023, retrieved from CELLAR on 10 December 2026), last
recitals: the Standing Committee on Plants, Animals, Food and Feed did not deliver an opinion
within the time limit laid down by its chair, the chair referred the draft to the appeal
committee, and the appeal committee did not deliver an opinion. The committee vote took place
on 13 October 2023 and the appeal committee vote on 16 November 2023 (Commission statement
STATEMENT/23/5792 of 16 November 2023).

The breakdown of the appeal committee vote is not in the official texts; it is taken from press
reports (Irish Farmers Journal, 21 November 2023; plant-protection.com, citing diplomatic
sources): 17 Member States in favour, Austria, Croatia and Luxembourg against, Germany, France,
Italy, Belgium, the Netherlands, Bulgaria and Malta abstaining (one report, Food Safety News,
lists only five abstentions). Reports of the 13 October committee vote disagree on its
breakdown, so it is not encoded. The populations used here are those of 2026, not 2023; the
result (no opinion) does not depend on that, the 17 States in favour being far from 65 %.

Glyphosate is a matter of protection of the health of humans, animals and plants, so under
Art. 5(4)(a) "no opinion" in the committee barred adoption; in the appeal committee Art. 6(3)
second subparagraph applies instead and the Commission could adopt, which it did.
-/

namespace EuLaw.Institutions.ComitologyTests

open EuLaw.Institutions EuLaw.Institutions.Comitology MemberState EuLaw.Time
  EuLaw.Time.Reg1182_71

/-- Votes: `no` vote against, `abst` abstain, all others in favour. -/
def votes (no abst : List MemberState) (s : MemberState) : Vote :=
  if s ∈ no then .against else if s ∈ abst then .abstain else .inFavour

/-- The participating Member States when the basic act does not apply to the listed ones. -/
def without (l : List MemberState) : List MemberState := allStates.filter (· ∉ l)

/-- Share of the population, in hundredths of a percent, rounded down. -/
def share (x total : Nat) : Nat := x * 10000 / total

/-! ## Glyphosate, appeal committee, 16 November 2023 (press reports) -/

/-- The reported appeal committee vote. -/
def glyphosateAppeal : Ballot :=
  ballot2026 (votes [austria, croatia, luxembourg]
    [germany, france, italy, belgium, netherlands, bulgaria, malta])

/-- The renewal of glyphosate: health protection. -/
def glyphosate : Context := { subject := .healthSafety }

-- 17 in favour with 41.92 % of the population; 3 against with 3.03 %.
#guard yesCount glyphosateAppeal = 17 ∧ againstCount glyphosateAppeal = 3
#guard share (yesPop glyphosateAppeal) (totalPop glyphosateAppeal) = 4192
#guard share (againstPop glyphosateAppeal) (totalPop glyphosateAppeal) = 303

-- Neither a qualified majority for nor against: no opinion.
example : examinationOpinion true glyphosateAppeal = .noOpinion := by decide

-- Had the committee itself voted like this, Art. 5(4)(a) would have barred adoption ...
example : examinationOutcome glyphosate glyphosateAppeal = .cannotAdopt := by decide
-- ... but in the appeal committee "no opinion" allows adoption (Art. 6(3)).
example : appealOutcome glyphosate glyphosateAppeal = .mayAdopt := by decide
example : finalOutcome glyphosate glyphosateAppeal (some glyphosateAppeal) = .mayAdopt := by
  decide

-- Germany voting in favour instead of abstaining: 18 States, 60.38 %, still no opinion.
def glyGermanyFor : Ballot :=
  ballot2026 (votes [austria, croatia, luxembourg]
    [france, italy, belgium, netherlands, bulgaria, malta])
#guard share (yesPop glyGermanyFor) (totalPop glyGermanyFor) = 6038
example : examinationOpinion true glyGermanyFor = .noOpinion := by decide
-- Germany and France in favour: 19 States, 75.56 %, a positive opinion.
def glyGermanyFranceFor : Ballot :=
  ballot2026 (votes [austria, croatia, luxembourg] [italy, belgium, netherlands, bulgaria, malta])
#guard share (yesPop glyGermanyFranceFor) (totalPop glyGermanyFranceFor) = 7556
example : examinationOpinion true glyGermanyFranceFor = .positive := by decide

/-- Under the withdrawn proposal COM(2017) 85 (Art. 6(1) second subparagraph as proposed), only
the 20 Member States voting for or against would have counted, under Art. 238(3)(a) TFEU: 17 of
20 in favour with 93.24 % of their population, a positive opinion. Not the law. -/
def glyphosateAppealProposal : Ballot :=
  ballotOf population2026 (without [germany, france, italy, belgium, netherlands, bulgaria, malta])
    (votes [austria, croatia, luxembourg] [])
#guard members glyphosateAppealProposal = 20
#guard share (yesPop glyphosateAppealProposal) (totalPop glyphosateAppealProposal) = 9324
example : examinationOpinion false glyphosateAppealProposal = .positive := by decide

/-! ## Stylised votes -/

-- Positive opinion: Hungary and Slovakia against, Austria abstains.
example : examinationOutcome {} (ballot2026 (votes [hungary, slovakia] [austria])) = .mustAdopt :=
  by decide

-- Blocking-minority clause: Germany, France and Italy against (46.83 %), the 24 others in
-- favour (53.16 %): the qualified majority is deemed attained, positive opinion.
def bigThreeAgainst : Ballot := ballot2026 (votes [germany, france, italy] [])
#guard share (againstPop bigThreeAgainst) (totalPop bigThreeAgainst) = 4683
example : examinationOpinion true bigThreeAgainst = .positive := by decide

/-- Negative opinion: the 15 most populous States against (91.84 %), Denmark abstains. -/
def negativeVote : Ballot :=
  ballot2026 (votes [germany, france, italy, spain, poland, romania, netherlands, belgium,
    czechia, portugal, sweden, greece, hungary, austria, bulgaria] [denmark])
#guard share (againstPop negativeVote) (totalPop negativeVote) = 9184
example : examinationOpinion true negativeVote = .negative := by decide
example : finalOutcome {} negativeVote none = .cannotAdopt := by decide
-- After a negative opinion the appeal committee can still allow adoption.
example : finalOutcome {} negativeVote (some glyphosateAppeal) = .mayAdopt := by decide

-- Abstention matters in comitology. Seven large States against (74.21 %) and eight abstaining:
-- no opinion. If the eight vote against instead, 15 States: negative opinion.
def sevenAgainst : Ballot := ballot2026 (votes
    [germany, france, italy, spain, poland, romania, netherlands]
    [belgium, czechia, portugal, sweden, greece, hungary, austria, bulgaria])
#guard share (againstPop sevenAgainst) (totalPop sevenAgainst) = 7421
example : examinationOpinion true sevenAgainst = .noOpinion := by decide
example : examinationOpinion true (ballot2026 (votes
    [germany, france, italy, spain, poland, romania, netherlands, belgium, czechia, portugal,
     sweden, greece, hungary, austria, bulgaria] [])) = .negative := by decide
-- In the Council the same switch changes nothing (`EuLaw.Institutions.qmv_againstToAbstain`).

/-- No opinion without any abstention: the 13 most populous States against (88.39 %), 14 in
favour (11.60 %). -/
def thirteenAgainst : Ballot := ballot2026 (votes
    [germany, france, italy, spain, poland, romania, netherlands, belgium, czechia, portugal,
     sweden, greece, hungary] [])
#guard share (againstPop thirteenAgainst) (totalPop thirteenAgainst) = 8839
example : examinationOpinion true thirteenAgainst = .noOpinion := by decide
-- 13 of 27 against is not a simple majority: the Commission may adopt (Art. 5(4) first
-- subparagraph), unless the basic act says otherwise (Art. 5(4)(b)).
example : examinationOutcome {} thirteenAgainst = .mayAdopt := by decide
example : examinationOutcome { noOpinionBars := true } thirteenAgainst = .cannotAdopt := by decide

/-- The 14 least populous States against (11.60 %), 13 in favour. -/
def smallStatesAgainst : Ballot :=
  ballot2026 (votes [austria, bulgaria, denmark, finland, slovakia, ireland, croatia, lithuania,
    slovenia, latvia, estonia, cyprus, luxembourg, malta] [])
#guard share (againstPop smallStatesAgainst) (totalPop smallStatesAgainst) = 1160

-- No opinion, but a simple majority of the 27 members opposes: Art. 5(4)(c) bars adoption.
example : examinationOpinion true smallStatesAgainst = .noOpinion := by decide
example : examinationOutcome {} smallStatesAgainst = .cannotAdopt := by decide
-- Art. 5(5): for definitive anti-dumping measures the draft goes to the appeal committee.
example : examinationOutcome { subject := .antiDumping } smallStatesAgainst = .referToAppeal :=
  by decide
-- Art. 6(4): for multilateral safeguard measures, no opinion in the appeal committee blocks.
example : appealOutcome { subject := .multilateralSafeguard } glyphosateAppeal = .cannotAdopt :=
  by decide

-- Advisory procedure (Art. 4): one vote per State, simple majority of the 27 members. The
-- glyphosate pattern is a positive opinion (17 of 27), which the Commission is not bound by.
example : advisoryOpinion glyphosateAppeal = .positive := by decide
example : advisoryOpinion smallStatesAgainst = .negative := by decide

/-! ## Art. 238(3) TFEU: not all Member States participate -/

-- A committee for an act that does not apply to Denmark (26 participants). Germany, France,
-- Italy and Spain against: no opinion (22 in favour, but less than 65 % of the population).
example : examinationOpinion false (ballotOf population2026 (without [denmark])
    (votes [germany, france, italy, spain] [])) = .noOpinion := by decide
-- Germany, France and Italy against: deemed attained (a blocking minority of the 26 needs at
-- least the three most populous States plus one).
example : examinationOpinion false (ballotOf population2026 (without [denmark])
    (votes [germany, france, italy] [])) = .positive := by decide

/-- Degenerate case (three participants with equal populations): two against, one in favour
satisfies both the deemed-attained clause of Art. 238(3)(a) and a qualified majority against.
The positive test is applied first. -/
def degenerate : Ballot := [(10, .inFavour), (10, .against), (10, .against)]
#guard decide (Adopted .qmv false degenerate ∧ QmvAgainst false degenerate)
#guard examinationOpinion false degenerate == .positive

/-! ## Written procedure (Art. 3(5)) -/

-- Members who stay silent count as in favour; an explicit abstention does not.
#guard yesCount (ballot2026 fun s => writtenVote (if s = germany then .abstain else .silent)) = 26
example : examinationOpinion true (ballot2026 fun _ => writtenVote .silent) = .positive := by
  decide

/-! ## Time limits -/

-- Referral to the appeal committee on Friday 19 December 2025 (holidays 25, 26 December and
-- 1 January): meeting at the earliest on 2 January 2026, at the latest on Friday 30 January
-- 2026; opinion by Thursday 19 February 2026.
#guard Date.ofDays (appealEarliestMeeting ⟨2025, 12, 19⟩) == ⟨2026, 1, 2⟩
#guard Date.ofDays (appealLatestMeeting christmas2025 ⟨2025, 12, 19⟩) == ⟨2026, 1, 30⟩
#guard Date.ofDays (appealOpinionDeadline christmas2025 ⟨2025, 12, 19⟩) == ⟨2026, 2, 19⟩

-- No opinion (with a bar) on Friday 13 October 2023: referral to the appeal committee by Monday
-- 13 November 2023, amended draft by Wednesday 13 December 2023.
#guard Date.ofDays (appealReferralDeadline [] ⟨2023, 10, 13⟩) == ⟨2023, 11, 13⟩
#guard Date.ofDays (amendedDraftDeadline [] ⟨2023, 10, 13⟩) == ⟨2023, 12, 13⟩

-- Draft and agenda sent on Monday 1 December 2025: meeting on 15 December 2025 at the earliest.
#guard Date.ofDays (earliestMeeting ⟨2025, 12, 1⟩) == ⟨2025, 12, 15⟩

-- Art. 5(5): committee meeting on Friday 13 October 2023: submission to the appeal committee
-- between 27 October and Monday 13 November 2023.
#guard (antiDumpingSubmissionWindow [] ⟨2023, 10, 13⟩).1 == (⟨2023, 10, 27⟩ : Date).toDays
#guard (antiDumpingSubmissionWindow [] ⟨2023, 10, 13⟩).2 == (⟨2023, 11, 13⟩ : Date).toDays

/-- Art. 5(5): hypothetical definitive anti-dumping measure, committee meeting
    on 13 October. The Commission reports the results and submits on the last day.
    The second window runs from 27 November to 13 December inclusive. -/
def tradeReferral : AntiDumpingReferral :=
  { committeeMeeting := ⟨2023, 10, 13⟩, consultationsCompleted := some ⟨2023, 10, 26⟩,
    membersInformed := ⟨2023, 11, 13⟩, draftSubmitted := ⟨2023, 11, 13⟩,
    appealMeeting := ⟨2023, 12, 13⟩, basicActDeadlinesMet := true }

/-- Art. 5(5): the 14 least populous Member States oppose, without a qualified majority. -/
def tradeCheck (r : AntiDumpingReferral) : Option Bool :=
  r.check [] { subject := .antiDumping } smallStatesAgainst

#guard tradeCheck tradeReferral == some true
#guard tradeCheck { tradeReferral with appealMeeting := ⟨2023, 11, 27⟩ } == some true
#guard tradeCheck { tradeReferral with appealMeeting := ⟨2023, 11, 26⟩ } == some false
#guard tradeCheck { tradeReferral with appealMeeting := ⟨2023, 12, 14⟩ } == some false
-- Different submission, same first meeting. The second deadline shifts to 11 December
-- because 10 December is a Sunday (Regulation 1182/71, Art. 3(4)).
#guard tradeCheck { tradeReferral with
  draftSubmitted := ⟨2023, 11, 10⟩, membersInformed := ⟨2023, 11, 10⟩,
  appealMeeting := ⟨2023, 12, 11⟩ } == some true
#guard tradeCheck { tradeReferral with
  draftSubmitted := ⟨2023, 11, 10⟩, membersInformed := ⟨2023, 11, 10⟩,
  appealMeeting := ⟨2023, 12, 12⟩ } == some false
-- The special rule applies to communicating the results as well as submitting the draft.
#guard tradeCheck { tradeReferral with membersInformed := ⟨2023, 10, 26⟩ } == some false
#guard tradeCheck { tradeReferral with membersInformed := ⟨2023, 11, 14⟩ } == some false
#guard tradeCheck { tradeReferral with draftSubmitted := ⟨2023, 11, 14⟩ } == some false
#guard tradeCheck { tradeReferral with consultationsCompleted := none } == some false
#guard tradeCheck { tradeReferral with consultationsCompleted := some ⟨2023, 11, 14⟩ } == some false
#guard tradeCheck { tradeReferral with basicActDeadlinesMet := false } == some false
-- No special procedure on another subject, without majority opposition, or on a negative opinion.
#guard tradeReferral.check [] {} smallStatesAgainst == none
#guard tradeReferral.check [] { subject := .antiDumping } thirteenAgainst == none
#guard tradeReferral.check [] { subject := .antiDumping } negativeVote == none
-- Art. 5(3): on a negative opinion the ordinary six-week rule still applies.
#guard appealMeetingInTime [] (examinationOutcome { subject := .antiDumping } negativeVote)
  tradeReferral.draftSubmitted ⟨2023, 12, 14⟩
-- Art. 3(7): justification can shorten only the ordinary wait, never predate submission.
#guard appealMeetingInTime [] .cannotAdopt tradeReferral.draftSubmitted ⟨2023, 11, 20⟩ true
#guard !appealMeetingInTime [] .cannotAdopt tradeReferral.draftSubmitted ⟨2023, 11, 12⟩ true
#guard !appealMeetingInTime [] .referToAppeal tradeReferral.draftSubmitted ⟨2023, 11, 20⟩ true

-- Art. 8: act adopted on Thursday 18 December 2025: submission to the committee by Friday
-- 2 January 2026 (1 January is a holiday); in force at most until 18 June 2026.
#guard Date.ofDays (art8SubmissionDeadline christmas2025 ⟨2025, 12, 18⟩) == ⟨2026, 1, 2⟩
#guard Date.ofDays (art8ValidityEnd ⟨2025, 12, 18⟩) == ⟨2026, 6, 18⟩
#guard art8RemainsInForce true .negative == false
#guard art8RemainsInForce false .negative == true

-- Art. 7: urgent agricultural measure after a negative opinion; repealed only if the appeal
-- committee delivers a negative opinion.
#guard mayAdoptExceptionally {} (some .agriculturalMarkets) negativeVote
#guard !mayAdoptExceptionally {} none negativeVote
#guard art7RemainsInForce .noOpinion && !art7RemainsInForce .negative

-- Art. 11: only for basic acts adopted under the ordinary legislative procedure.
#guard mustReviewAndInform true true && !mustReviewAndInform false true

end EuLaw.Institutions.ComitologyTests
