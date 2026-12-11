import EuLawLean.Social.EuropeanWorksCouncils

/-!
# Tests: Directive 2009/38/EC, European Works Councils

Concrete cases checked at build time. Member States are numbered (1 Germany, 2 France,
3 Poland in the narratives). The groups, figures and dates are invented illustrations. No
public holidays are given, so only weekends shift the end of periods under Reg. 1182/71.
-/

namespace EuLaw.Social.EuropeanWorksCouncilsTests

open EuLaw.Time
open EuLaw.Social.EuropeanWorksCouncils

/-! ## Art. 2(1)(a): Community-scale undertaking -/

-- 900 in Germany and 160 in France: 1 060 employees, two Member States with at least 150.
def plant : List Staff := [⟨1, 900⟩, ⟨2, 160⟩]
#guard isCommunityScaleUndertaking plant
-- 149 in France: only one Member State reaches 150.
def plant149 : List Staff := [⟨1, 1200⟩, ⟨2, 149⟩]
#guard !isCommunityScaleUndertaking plant149
-- Two establishments in Germany add up (100 + 60 = 160).
def splitPlant : List Staff := [⟨1, 100⟩, ⟨1, 60⟩, ⟨2, 900⟩]
#guard isCommunityScaleUndertaking splitPlant
#guard employeesIn splitPlant 1 == 160
-- 990 employees: below 1 000 although two Member States reach 150.
def small : List Staff := [⟨1, 500⟩, ⟨2, 490⟩]
#guard !isCommunityScaleUndertaking small

/-! ## Art. 2(1)(c): Community-scale group -/

-- German parent with 5 000, French subsidiary with 800, Polish subsidiary with 120.
def group : List GroupUndertaking :=
  [⟨1, [⟨1, 5000⟩]⟩, ⟨2, [⟨2, 800⟩]⟩, ⟨3, [⟨3, 120⟩]⟩]
#guard isCommunityScaleGroup group
#guard groupTotal group == 5920
-- Without the French subsidiary, only one group undertaking reaches 150.
def groupNoFrance : List GroupUndertaking := [⟨1, [⟨1, 5000⟩]⟩, ⟨3, [⟨3, 120⟩]⟩]
#guard !isCommunityScaleGroup groupNoFrance
-- The parent alone, with 5 000 in Germany and 200 in France, is a Community-scale undertaking
-- but a single undertaking is not a group.
def parentOnly : List GroupUndertaking := [⟨1, [⟨1, 5000⟩, ⟨2, 200⟩]⟩]
#guard isCommunityScaleUndertaking [⟨1, 5000⟩, ⟨2, 200⟩]
#guard !isCommunityScaleGroup parentOnly
-- Two subsidiaries in the same Member State are not "in different Member States".
def sameSeat : List GroupUndertaking := [⟨1, [⟨1, 900⟩]⟩, ⟨1, [⟨1, 300⟩]⟩]
#guard !isCommunityScaleGroup sameSeat

/-! ## Art. 3: controlling undertaking -/

def holdingFacts : ControlFacts := ⟨true, true, false, false, false, false, false⟩
def appointFacts : ControlFacts := ⟨false, false, true, false, false, false, false⟩
#guard isControlling holdingFacts
#guard !isControlling { holdingFacts with rebutted := true }
#guard !isControlling { holdingFacts with excludedHolding := true }
#guard !isControlling { holdingFacts with officeHolderOnly := true }
-- Art. 3(7): the undertaking able to appoint the board prevails.
#guard resolveControl [(7, holdingFacts), (8, appointFacts)] == some 8
#guard resolveControl [(7, holdingFacts)] == some 7

/-! ## Art. 4: responsibility and information -/

#guard responsible true false == .centralManagement
#guard responsible false true == .representativeAgent
#guard responsible false false == .largestEmployer
-- C-62/99 Bofrost: the duty applies before control is established.
#guard mustSupply ⟨true, true, true, false⟩
#guard !mustSupply ⟨true, false, true, false⟩

/-! ## Art. 1(4): transnational matters -/

-- Closure of plants in Germany and France.
#guard transnational .original ⟨false, [1, 2], []⟩
-- Closure in Germany with production moved to Poland: only the amended wording catches it.
#guard !transnational .original ⟨false, [1], [3]⟩
#guard transnational .amended2025 ⟨false, [1], [3]⟩
-- A purely German matter.
#guard !transnational .amended2025 ⟨false, [1, 1], [1]⟩

/-! ## Art. 5(1): request -/

-- 60 employees in a German plant and 40 in a French one.
def joint : List Signature := [⟨1, 10, 60⟩, ⟨2, 20, 40⟩]
#guard validRequest joint
-- Two German plants only.
#guard !validRequest [⟨1, 10, 60⟩, ⟨1, 11, 40⟩]
-- 99 employees.
#guard !validRequest [⟨1, 10, 60⟩, ⟨2, 20, 39⟩]
-- Separate requests add up only under the amended text.
def separate : List (List Signature) := [[⟨1, 10, 60⟩], [⟨2, 20, 40⟩]]
#guard !validRequests .original separate
#guard validRequests .amended2025 separate

/-! ## Art. 5(2)(b) and Annex I(1)(c): seats -/

-- 5 000 / 800 / 120 out of 5 920: 9, 2 and 1 seats.
#guard snbSeats [5000, 800, 120] == [9, 2, 1]
#guard sumNat (snbSeats [5000, 800, 120]) == 12
#guard ewcSeats [5000, 800, 120] == [9, 2, 1]
-- Exactly 10 % gives one seat, just over gives two.
#guard snbSeats [100, 900] == [1, 9]
#guard snbSeats [101, 899] == [2, 9]
-- Gender balance (amended): 5 women and 7 men on 12 seats, but not 4 and 8.
#guard genderBalanced 5 7
#guard !genderBalanced 4 8

/-! ## Art. 5(5), Art. 6(5): votes and the two-year bar -/

#guard twoThirds 12 18
#guard !twoThirds 11 18
#guard majority 10 18
#guard !majority 9 18
-- Decision on 15 January 2030: new request from 16 January 2032, or after an agreed year.
#guard earliestNewRequest ⟨2030, 1, 15⟩ none == ⟨2032, 1, 16⟩
#guard earliestNewRequest ⟨2030, 1, 15⟩ (some 12) == ⟨2031, 1, 16⟩

/-! ## Art. 7, Art. 14b: subsidiary requirements -/

-- Request on Thursday 1 February 2029, under the amended text.
def neg : Negotiation := ⟨⟨2029, 2, 1⟩, false, none, none, none, false⟩
-- Six months end on Wednesday 1 August 2029.
#guard refusalDeadline [] neg == (⟨2029, 8, 1⟩ : Date).toDays
-- No first meeting convened: Annex I from 2 August 2029.
#guard !subsidiaryApply [] .amended2025 neg ⟨2029, 8, 1⟩
#guard subsidiaryApply [] .amended2025 neg ⟨2029, 8, 2⟩
-- First meeting on 1 June 2029; three years end on Sunday 1 February 2032, moved to Monday.
def negStarted : Negotiation := { neg with started := some ⟨2029, 6, 1⟩ }
#guard deadlockDeadline [] .amended2025 negStarted == (⟨2032, 2, 2⟩ : Date).toDays
#guard !subsidiaryApply [] .amended2025 negStarted ⟨2029, 8, 2⟩
#guard !subsidiaryApply [] .amended2025 negStarted ⟨2032, 2, 2⟩
#guard subsidiaryApply [] .amended2025 negStarted ⟨2032, 2, 3⟩
-- Art. 14b: two years for a formerly exempted group, Saturday 1 February 2031 moved to Monday.
def negExempted : Negotiation := { negStarted with formerlyExempted := true }
#guard deadlockDeadline [] .amended2025 negExempted == (⟨2031, 2, 3⟩ : Date).toDays
#guard subsidiaryApply [] .amended2025 negExempted ⟨2031, 2, 4⟩
#guard !subsidiaryApply [] .original negExempted ⟨2031, 2, 4⟩
-- Art. 5(5) decision on 15 January 2030: Annex I never applies.
def negDecided : Negotiation := { negStarted with art55Decision := some ⟨2030, 1, 15⟩ }
#guard !subsidiaryApply [] .amended2025 negDecided ⟨2032, 2, 3⟩
-- An agreement on 10 October 2031 also excludes it.
def negAgreed : Negotiation := { negStarted with agreement := some ⟨2031, 10, 10⟩ }
#guard !subsidiaryApply [] .amended2025 negAgreed ⟨2032, 2, 3⟩
-- Both sides agree to apply Annex I at once.
#guard subsidiaryApply [] .amended2025 { negStarted with jointDecision := true } ⟨2029, 6, 2⟩

/-! ## Arts. 14, 14a -/

def revised2010 : PriorAgreement := ⟨false, some ⟨2010, 3, 1⟩, false⟩
#guard exemptArt14 revised2010 ⟨2027, 12, 31⟩
#guard !exemptArt14 revised2010 ⟨2028, 1, 2⟩
#guard !exemptArt14 ⟨false, some ⟨2011, 6, 6⟩, false⟩ ⟨2020, 1, 1⟩
#guard !exemptArt14 { revised2010 with expired := true } ⟨2020, 1, 1⟩
#guard exemptArt14 ⟨true, none, false⟩ ⟨2020, 1, 1⟩
-- Agreement of 1 April 2015, adaptation requested on 1 March 2028.
#guard art14aEligible ⟨2015, 4, 1⟩ ⟨2028, 3, 1⟩ true
#guard !art14aEligible ⟨2029, 3, 1⟩ ⟨2029, 4, 1⟩ true
#guard !art14aEligible ⟨2015, 4, 1⟩ ⟨2027, 12, 1⟩ true
-- Two years end on Friday 1 March 2030.
#guard !art14aFallback [] ⟨2028, 3, 1⟩ none ⟨2030, 3, 1⟩
#guard art14aFallback [] ⟨2028, 3, 1⟩ none ⟨2030, 3, 2⟩

/-! ## Annex I and dates -/

#guard ordinaryMeetingsPerYear (regimeOn ⟨2029, 1, 1⟩) == 1
#guard ordinaryMeetingsPerYear (regimeOn ⟨2029, 1, 2⟩) == 2
#guard selectCommitteeOk 5
#guard !selectCommitteeOk 0
#guard reviewDate ⟨2027, 2, 28⟩ == ⟨2031, 2, 28⟩
#guard exceptionalMeetingRight .original true false
#guard !exceptionalMeetingRight .amended2025 true false
#guard regimeOn ⟨2028, 12, 31⟩ == .original
#guard decide (transpositionDeadline < applicationDate)
#guard decide (applicationDate < reportDue)

end EuLaw.Social.EuropeanWorksCouncilsTests
