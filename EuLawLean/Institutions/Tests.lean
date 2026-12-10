import EuLawLean.Institutions.Theorems

/-!
# Council voting: stylised configurations

Stylised votes (not actual Council votes) with the 2026 population figures (Council Decision
(EU, Euratom) 2025/2427). Approximate population shares are given in the comments.
-/

namespace EuLaw.Institutions.Tests

open EuLaw.Institutions MemberState

/-- Votes: `no` vote against, `abst` abstain, all others in favour. -/
def votes (no abst : List MemberState) (s : MemberState) : Vote :=
  if s ∈ no then .against else if s ∈ abst then .abstain else .inFavour

/-! ## Art. 16(4) TEU, all 27 members -/

-- Italy, Poland, Czechia and Slovakia against, Germany, Belgium and Bulgaria abstain: the seven
-- not in favour hold 47.6 % of the population. Rejected.
example : ¬ Adopted .qmv true
    (ballot2026 (votes [italy, poland, czechia, slovakia] [germany, belgium, bulgaria])) := by
  decide

-- Poland, Hungary and Slovakia against, Austria abstains: four members with 13.6 %. Adopted.
example : Adopted .qmv true
    (ballot2026 (votes [poland, hungary, slovakia] [austria])) := by decide

-- Germany, Poland, Austria and Belgium against (31.4 %): adopted; with Hungary (33.5 %) still
-- adopted; with Czechia instead of Hungary (33.8 %) adopted; with both (35.9 %) blocked.
example : Adopted .qmv true (ballot2026 (votes [germany, poland, austria, belgium] [])) := by
  decide
example : Adopted .qmv true
    (ballot2026 (votes [germany, poland, austria, belgium, hungary] [])) := by decide
example : Adopted .qmv true
    (ballot2026 (votes [germany, poland, austria, belgium, czechia] [])) := by decide
example : ¬ Adopted .qmv true
    (ballot2026 (votes [germany, poland, austria, belgium, hungary, czechia] [])) := by decide

-- Abstaining instead of voting against changes nothing under qualified majority.
example : ¬ Adopted .qmv true
    (ballot2026 (votes [] [germany, poland, austria, belgium, hungary, czechia])) := by decide

-- Ioannina: the four States of the third configuration (31.4 %) cannot block, but they
-- represent more than 19.25 % of the population, so the Council discusses the issue first.
example : IoanninaTriggered false (ballot2026 (votes [germany, poland, austria, belgium] [])) := by
  decide

-- Abstentions do not count as opposition for Ioannina.
example : ¬ IoanninaTriggered false
    (ballot2026 (votes [] [germany, poland, austria, belgium])) := by decide

/-! ## Art. 238(3)(a) TFEU: not all members participate -/

/-- A stylised enhanced cooperation without Hungary, Ireland and Denmark (24 participants). -/
def participants24 : List MemberState := allStates.filter (· ∉ [hungary, ireland, denmark])

-- The participating population is 431 197 404; Germany and France alone exceed 35 % of it
-- (35.3 %), so a blocking minority needs only three members.
#guard participants24.length = 24
#guard minBlockers (ballotOf population2026 participants24 fun _ => .inFavour) = 2

-- Germany, France and Malta block (35.4 % of the participating population) ...
example : ¬ Adopted .qmv false
    (ballotOf population2026 participants24 (votes [germany, france, malta] [])) := by decide

-- ... whereas Germany and France alone cannot (one member short of the minimum plus one).
example : Adopted .qmv false
    (ballotOf population2026 participants24 (votes [germany, france] [])) := by decide

-- 55 % of 24 is 13.2, so fourteen participants must be in favour: eleven against block.
example : ¬ Adopted .qmv false
    (ballotOf population2026 participants24
      (votes [bulgaria, finland, slovakia, croatia, lithuania, slovenia, latvia, estonia, cyprus,
        luxembourg, malta] [])) := by decide
example : Adopted .qmv false
    (ballotOf population2026 participants24
      (votes [finland, slovakia, croatia, lithuania, slovenia, latvia, estonia, cyprus,
        luxembourg, malta] [])) := by decide

/-! ## Art. 238(2) and 238(3)(b) TFEU: not on a proposal from the Commission -/

-- Full Council: twenty in favour needed; seven small States against: adopted.
example : Adopted .reinforcedQmv true
    (ballot2026 (votes [lithuania, slovenia, latvia, estonia, cyprus, luxembourg, malta] [])) := by
  decide

/-- 26 participants, as in a vote where the member representing the Member State concerned does
not take part (Art. 354 TFEU). -/
def participants26 : List MemberState := allStates.filter (· ≠ hungary)

-- 72 % of 26 is 18.72, so nineteen are needed: seven against pass, eight block.
example : Adopted .reinforcedQmv false
    (ballotOf population2026 participants26
      (votes [lithuania, slovenia, latvia, estonia, cyprus, luxembourg, malta] [])) := by decide
example : ¬ Adopted .reinforcedQmv false
    (ballotOf population2026 participants26
      (votes [croatia, lithuania, slovenia, latvia, estonia, cyprus, luxembourg, malta] [])) := by
  decide

/-! ## Unanimity and simple majority -/

-- Three abstentions do not prevent unanimity (Art. 238(4) TFEU) ...
example : Adopted .unanimity true (ballot2026 (votes [] [austria, ireland, malta])) := by decide
-- ... one vote against does.
example : ¬ Adopted .unanimity true (ballot2026 (votes [luxembourg] [austria])) := by decide
-- Everybody abstaining adopts nothing.
example : ¬ Adopted .unanimity true (ballot2026 fun _ => .abstain) := by decide

-- Simple majority: fourteen of 27 in favour suffice, thirteen do not, whatever the population.
example : Adopted .simpleMajority true
    (ballot2026 (votes [germany, france, italy, spain, poland, romania, netherlands, belgium,
      czechia, portugal, sweden, greece, hungary] [])) := by decide
example : ¬ Adopted .simpleMajority true
    (ballot2026 (votes [] [germany, france, italy, spain, poland, romania, netherlands, belgium,
      czechia, portugal, sweden, greece, hungary, austria])) := by decide

end EuLaw.Institutions.Tests
