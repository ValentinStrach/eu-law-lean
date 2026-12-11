import EuLawLean.Programmes.HorizonEurope

/-!
# Horizon Europe: tests

Worked cases for `HorizonEurope.lean` (Regulation (EU) 2021/695, consolidated version
02021R0695-20251224). Amounts are in euro cents; the organisations are illustrative and whether
a third country is associated is an input.
-/

namespace EuLaw.Programmes.HorizonEurope.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Programmes.HorizonEurope

/-! ## Period and transition (Arts. 12(9), 56 to 58) -/

#guard inProgrammePeriod ⟨2021, 1, 1⟩
#guard inProgrammePeriod ⟨2026, 12, 11⟩
#guard !inProgrammePeriod ⟨2028, 1, 1⟩
-- A Horizon 2020 grant signed in 2020 stays under Regulation 1290/2013 (Art. 57(1)).
#guard regimeOf ⟨2020, 11, 3⟩ false == .horizon2020
-- An action of a Horizon 2020 work plan launched in 2021 also stays under it.
#guard regimeOf ⟨2021, 3, 1⟩ true == .horizon2020
#guard regimeOf ⟨2021, 3, 1⟩ false == .horizonEurope
-- Art. 12(9): a cost of February 2021 before an application of June 2021 is eligible only if the
-- financing decision so provides.
#guard costEligibleInTime ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ true
#guard !costEligibleInTime ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ false
#guard !costEligibleInTime ⟨2020, 12, 15⟩ ⟨2021, 6, 1⟩ true
#guard appropriationAllowed 2029 true
#guard !appropriationAllowed 2029 false

/-! ## Budget (Arts. 7(1), 12, 13) -/

#guard envelopeTotal == 9557600000000
#guard Part.amount .excellentScience == 2354600000000
#guard Component.amount .erc == 1502700000000
#guard (Part.components .innovativeEurope).length == 3
#guard !transferAllowed .civil .defence

-- Art. 12(5): moving EUR 37 million from 'widening participation' to 'reforming the European R&I
-- system' keeps the Widening total and stays within 10 % on both lines.
/-- Art. 12(5): shift of EUR 37 million within the Widening part. -/
def shiftWidening : Component → Nat
  | .widening => mEur 2805
  | .reformingEra => mEur 407
  | c => c.amount
#guard deviationOk shiftWidening

-- Moving EUR 284 million (10 % of the widening line) makes 'reforming' grow by 77 %: refused.
/-- Art. 12(5): shift of EUR 284 million within the Widening part. -/
def shiftWideningLarge : Component → Nat
  | .widening => mEur 2558
  | .reformingEra => mEur 654
  | c => c.amount
#guard !deviationOk shiftWideningLarge

-- Any change to the JRC line is refused, even by EUR 1 million.
/-- Art. 12(5): shift of EUR 1 million away from the JRC line. -/
def shiftJrc : Component → Nat
  | .jrc => mEur 1969
  | .health => mEur 6894
  | c => c.amount
#guard !deviationOk shiftJrc

-- Moving EUR 1 billion from Digital to Health: Health +14,5 %, refused.
/-- Art. 12(5): shift of EUR 1 billion from Digital to Health. -/
def shiftHealth : Component → Nat
  | .digital => mEur 12462
  | .health => mEur 7893
  | c => c.amount
#guard !deviationOk shiftHealth

-- Moving EUR 600 million from Digital to Health: Health +8,7 %, Digital -4,5 %, accepted.
/-- Art. 12(5): shift of EUR 600 million from Digital to Health. -/
def shiftHealthSmall : Component → Nat
  | .digital => mEur 12862
  | .health => mEur 7493
  | c => c.amount
#guard deviationOk shiftHealthSmall

-- Art. 12(6): EUR 4 billion of administrative expenses on EUR 80 billion of indirect actions is
-- exactly 5 %.
#guard adminCapOk (mEur 4000) (mEur 80000)
#guard !adminCapOk (mEur 4001) (mEur 80000)
#guard climateTargetMet (mEur 35) (mEur 100)
#guard !climateTargetMet (mEur 34) (mEur 100)

-- Art. 13(3): an illustrative NextGenerationEU amount of EUR 4 000 million gives EUR 1 000
-- million per line.
#guard ngeuShare (mEur 4000) .eic == mEur 1000

/-! ## Widening and association (Arts. 2, 16) -/

#guard wideningMemberStates.contains .portugal
#guard !wideningMemberStates.contains .austria
#guard isSmallMidCap false 499
#guard !isSmallMidCap false 500
#guard !isSmallMidCap true 100

/-- Art. 16(1)(d): all three criteria met. -/
def goodCriteria : Criteria := ⟨true, true, true⟩
/-- Art. 16(2): an agreement meeting points (a) to (d). -/
def goodAgreement : CERV.Agreement := ⟨true, true, true, true⟩
-- A point (d) country fulfilling the criteria with a compliant agreement is associated.
#guard associated ⟨.other, false, goodCriteria, some goodAgreement⟩
-- Without an agreement, or with an agreement giving it decision-making power, it is not.
#guard !associated ⟨.other, false, goodCriteria, none⟩
#guard !associated ⟨.other, false, goodCriteria, some ⟨true, true, false, true⟩⟩
-- An EEA EFTA State is associated under the EEA Agreement, and to the whole Programme.
#guard associated ⟨.eeaEfta, true, ⟨false, false, false⟩, none⟩
#guard !partialExclusionAllowed .eeaEfta
#guard partialExclusionAllowed .neighbourhood

/-! ## Participation (Arts. 22, 23) -/

/-- Art. 22: a Portuguese university. -/
def uniLisbon : Entity := ⟨"University (PT)", .memberState .portugal, 1, false⟩
/-- Art. 22: a German research and technology organisation. -/
def rtoGermany : Entity := ⟨"RTO (DE)", .memberState .germany, 2, false⟩
/-- Art. 22: a Norwegian SME (associated country). -/
def smeNorway : Entity := ⟨"SME (NO)", .associated "NO", 3, false⟩
/-- Art. 22: a second, independent Norwegian SME. -/
def smeNorwaySister : Entity := ⟨"SME sister (NO)", .associated "NO", 4, false⟩
/-- Art. 22: a French subsidiary controlled by the German organisation. -/
def subsidiaryGermany : Entity := ⟨"Subsidiary of RTO (FR)", .memberState .france, 2, false⟩
/-- Art. 22: a US laboratory (non-associated). -/
def labUS : Entity := ⟨"Lab (US)", .nonAssociated "US", 5, false⟩
/-- Art. 22: the JRC, deemed in a separate Member State. -/
def jrc : Entity := ⟨"JRC", .memberState .belgium, 6, true⟩
/-- Art. 22: a Belgian university. -/
def uniBelgium : Entity := ⟨"University (BE)", .memberState .belgium, 7, false⟩

-- Three independent entities in Portugal, Germany and Norway: eligible.
#guard consortiumOk [uniLisbon, rtoGermany, smeNorway]
-- Adding a US laboratory does not harm (Art. 22(1)).
#guard consortiumOk [uniLisbon, rtoGermany, smeNorway, labUS]
-- Two entities only: not eligible.
#guard !consortiumOk [uniLisbon, rtoGermany]
-- Three countries but the French entity is controlled by the German one: not independent.
#guard !consortiumOk [uniLisbon, rtoGermany, subsidiaryGermany]
-- Two Norwegian entities and one Portuguese: only two countries.
#guard !consortiumOk [uniLisbon, smeNorway, smeNorwaySister]
-- No entity in a Member State: Norway, Norway, United States.
#guard !consortiumOk [smeNorway, smeNorwaySister, labUS]
-- Art. 22(9): the JRC counts as in another Member State, even next to a Belgian university.
#guard consortiumOk [jrc, uniBelgium, smeNorway]
-- The work programme may depart from para. 2 in duly justified cases.
#guard participationOk .researchInnovation true false [uniLisbon]
#guard !participationOk .innovation false false [uniLisbon, rtoGermany]
-- Art. 22(3): an ERC grant hosted by a single Norwegian entity, or an MSCA action.
#guard participationOk .ercFrontier false false [smeNorway]
#guard participationOk .trainingMobility false false [uniLisbon]
#guard !participationOk .eic false false [labUS]
-- Art. 22(4): a coordination and support action by a US laboratory only in exceptional cases.
#guard !participationOk .coordinationSupport false false [labUS]
#guard participationOk .coordinationSupport false true [labUS]
-- Art. 23(2): the US laboratory bears its own costs unless identified or essential.
#guard !fundingEligible (.nonAssociated "US") true false false
#guard fundingEligible (.nonAssociated "US") true false true
#guard fundingEligible (.associated "NO") false false false

/-! ## Evaluation, time-to-grant, review (Arts. 27, 28, 30, 31) -/

#guard financialCapacityVerified true 50000000 false
#guard !financialCapacityVerified true 49999999 false
#guard financialCapacityVerified false 1000 true
#guard awardCriteria .ercFrontier == [.excellence]
#guard (awardCriteria .innovation).length == 3

-- Art. 31: call closing on Tuesday 2 September 2025: inform by Monday 2 February 2026; the eight
-- months end on Saturday 2 May 2026, so the grant must be signed by Monday 4 May 2026.
#guard Date.ofDays (informDeadline [] ⟨2025, 9, 2⟩) == ⟨2026, 2, 2⟩
#guard Date.ofDays (signDeadline [] ⟨2025, 9, 2⟩) == ⟨2026, 5, 4⟩
-- A work programme setting four months shortens the information period.
#guard Date.ofDays (informDeadline [] ⟨2025, 9, 2⟩ (some 4)) == ⟨2026, 1, 2⟩
-- A work programme cannot lengthen it.
#guard informDeadline [] ⟨2025, 9, 2⟩ (some 7) == informDeadline [] ⟨2025, 9, 2⟩
-- Signing on 6 May 2026 is late, unless the action is an ERC action or under ethics review.
#guard !inTime (signDeadline [] ⟨2025, 9, 2⟩) ⟨2026, 5, 6⟩ (mayExceed false false false)
#guard inTime (signDeadline [] ⟨2025, 9, 2⟩) ⟨2026, 5, 6⟩ (mayExceed false false true)

-- Art. 30(3): results communicated on 26 November 2025; day 30 is 26 December, a holiday, so the
-- request may be made until Monday 29 December 2025.
#guard Date.ofDays (reviewDeadline christmas2025 ⟨2025, 11, 26⟩) == ⟨2025, 12, 29⟩
#guard reviewRequestInTime christmas2025 ⟨2025, 11, 26⟩ ⟨2025, 12, 29⟩
#guard !reviewRequestInTime christmas2025 ⟨2025, 11, 26⟩ ⟨2025, 12, 30⟩

/-! ## Funding rates and costs (Arts. 34 to 37) -/

-- An innovation action: a company at 70 %, a university at 100 %.
#guard rateOk .innovation false false 10000 7000
#guard !rateOk .innovation false false 10000 7500
#guard rateOk .innovation true false 10000 10000
-- The work programme may fix a lower maximum.
#guard !rateOk .researchInnovation false false 8000 9000
-- Programme co-fund: 30 %, or up to 70 % in identified and justified cases, never below 30 %.
#guard rateOk .cofund false false 10000 3000
#guard !rateOk .cofund false false 10000 5000
#guard rateOk .cofund false true 10000 5000
#guard !rateOk .cofund false true 10000 2500

-- EUR 1 000 000 direct costs including EUR 200 000 subcontracting: indirect EUR 200 000, total
-- EUR 1 200 000; EUR 840 000 at 70 %.
def partnerCosts : Costs := { direct := 100000000, subcontracting := 20000000 }
#guard partnerCosts.indirect == 20000000
#guard contribution partnerCosts 10000 == 120000000
#guard contribution partnerCosts 7000 == 84000000
#guard cfsRequired 32500000
#guard !cfsRequired 32499999

-- Art. 37(3): 5 % of EUR 2 500 000 is EUR 125 000, capped by an initial pre-financing of
-- EUR 100 000.
#guard mechanismContribution 250000000 150000000 mechanismDefaultBp == 12500000
#guard mechanismContribution 250000000 10000000 mechanismDefaultBp == 10000000
#guard !mechanismRateOk 900

-- Art. 41(8): action ending on 31 August 2026; request until 31 August 2027.
#guard accessRequestInTime [] ⟨2026, 8, 31⟩ ⟨2027, 8, 31⟩ none
#guard !accessRequestInTime [] ⟨2026, 8, 31⟩ ⟨2027, 9, 1⟩ none
#guard accessRequestInTime [] ⟨2026, 8, 31⟩ ⟨2028, 1, 15⟩ (some ⟨2028, 2, 1⟩)

/-! ## EIC (Arts. 47 and 48) -/

#guard pathfinderTopUpOk 5000000
#guard !pathfinderTopUpOk 5000001
#guard grantOnlyOk .startupOrSme true false 250000000
#guard !grantOnlyOk .startupOrSme true false 250000001
#guard !grantOnlyOk .smallMidCap true false 100000000
#guard !grantOnlyOk .startupOrSme false false 100000000
#guard acceleratorSizeOk .scaleUpEquity .smallMidCap false
#guard !acceleratorSizeOk .blended .smallMidCap false
#guard acceleratorSizeOk .blended .smallMidCap true
-- Art. 48(9): EUR 1 750 000 grant on EUR 2 500 000 eligible costs is exactly 70 %.
#guard acceleratorGrantOk 175000000 250000000
#guard !acceleratorGrantOk 175000001 250000000
#guard mayIncludeDefence .scaleUpEquity
#guard !mayIncludeDefence .grantOnly
-- Art. 48(2): an Austrian start-up owned by a non-associated investor needs guarantees.
#guard !defenceEligible .union true false
#guard defenceEligible .union true true
#guard defenceEligible .ukraine false false
#guard !defenceEligible .ukraine true true
#guard acceleratorSeal .smallMidCap true true
#guard !acceleratorSeal .other true true

end EuLaw.Programmes.HorizonEurope.Tests
