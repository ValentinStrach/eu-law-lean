import EuLawLean.Economy.Enforcement

/-!
# Tests for Regulations (EU) No 1173/2011 and No 1174/2011

Real cases are named with the Council decision; GDP figures are rounded approximations (Eurostat
orders of magnitude) and only illustrate the caps. Other figures are hypothetical.
-/

namespace EuLaw.Economy.Enforcement.Tests

open EuLaw.Time
open EuLaw.Economy.Enforcement
open EuLaw.Economy.EuroSurveillance (Version versionAt)

/-! ## Dates and versions -/

#guard inForce == ⟨2011, 12, 13⟩
#guard versionAt ⟨2026, 12, 11⟩ == .original
#guard versionAt ⟨2027, 1, 15⟩ == .amended2026
#guard armCovered .original .preventive
#guard !armCovered .amended2026 .preventive
#guard armCovered .amended2026 .corrective
#guard appliesTo .bulgaria && !appliesTo .poland
#guard definitionPoints .amended2026 == [2]
#guard dialogueArticles .original == [4, 5, 6]
#guard dialogueArticles .amended2026 == [6]

/-! ## Amounts (Arts. 4 to 8 of 1173/2011) -/

-- a Member State with a GDP of EUR 500 billion in the preceding year
#guard amount .original .interestBearing 500000000000 == 1000000000
#guard amount .original .fine 500000000000 == 1000000000
-- after 2026: up to EUR 100 million every six months
#guard amount .amended2026 .fine 500000000000 == 100000000
#guard amendedFineTotal 500000000000 4 == 400000000
#guard FiscalRules.maxFinePerHalfYear 500000000000 == 250000000
#guard amount .amended2026 .interestBearing 500000000000 == 0
#guard Sanction.fixedAmount .original .fine
#guard !Sanction.fixedAmount .amended2026 .fine
#guard !Sanction.fixedAmount .original .statistics
#guard !Sanction.available .amended2026 .nonInterestBearing

/-! ## Triggers, time limits and reverse qualified majority -/

-- original text: failure to act on a significant deviation recommendation
#guard triggered .original ⟨true, false, false, false, false, false⟩ == [.interestBearing]
-- excessive deficit after a deposit, then no effective action
#guard triggered .original ⟨false, true, true, false, true, false⟩ == [.nonInterestBearing, .fine]
-- particularly serious non-compliance identified by the Commission
#guard triggered .original ⟨false, true, false, true, false, false⟩ == [.nonInterestBearing]
-- the same facts after 28 December 2026
#guard triggered .amended2026 ⟨true, true, true, true, true, false⟩ == [.fine]
-- after 2026 no fine while the procedure is held in abeyance or Art. 126(11) TFEU applies
#guard triggered .amended2026 ⟨false, true, true, false, true, true⟩ == []
-- the preventive trigger rests on Art. 6(2) of Regulation 1466/97 as it stood before 30 April 2024
#guard preventiveTriggerPossible ⟨2016, 7, 12⟩ && !preventiveTriggerPossible ⟨2027, 1, 15⟩
-- Council decision of Tuesday 12 July 2016 under Art. 126(8) TFEU: recommendation by 1 August,
-- reasoned request by 22 July
#guard recommendationDue [] ⟨2016, 7, 12⟩ == ⟨2016, 8, 1⟩
#guard reasonedRequestDue [] ⟨2016, 7, 12⟩ == ⟨2016, 7, 22⟩
-- Commission recommendation of 27 July 2016: ten days end on Saturday 6 August, so by Art. 3(4)
-- of Regulation 1182/71 on Monday 8 August; a rejection on 8 August stops it, on 9 August not
#guard !deemedAdopted [] ⟨2016, 7, 27⟩ (some ⟨2016, 8, 8⟩)
#guard deemedAdopted [] ⟨2016, 7, 27⟩ (some ⟨2016, 8, 9⟩)
#guard decidedAmount 1000000000 none == 1000000000
-- Portugal, 2016: 0,2 % of a 2015 GDP of EUR 179,37 billion is EUR 358 738 200 (recital 4 of
-- Council Implementing Decision (EU) 2017/2350 of 9 August 2016); after a reasoned request the
-- Commission recommended cancelling the fine, the Council did not reject it, and the decision of a
-- zero fine was deemed adopted on 9 August (the same for Spain, Decision (EU) 2017/2351)
#guard amount .original .fine 179369100000 == 358738200
#guard deemedAdopted [] ⟨2016, 7, 27⟩ none
#guard decidedAmount 0 none == 0
#guard mayRecommendReduction [] .original .fine .reasonedRequest ⟨2016, 7, 12⟩ (some ⟨2016, 7, 18⟩)
#guard !mayRecommendReduction [] .original .fine .reasonedRequest ⟨2016, 7, 12⟩ (some ⟨2016, 7, 25⟩)
#guard mayRecommendReduction [] .original .fine .exceptionalCircumstances ⟨2016, 7, 12⟩ none
#guard !mayRecommendReduction [] .original .interestBearing .exceptionalCircumstances ⟨2016, 7, 12⟩ none
#guard !mayRecommendReduction [] .amended2026 .fine .reasonedRequest ⟨2027, 3, 1⟩ (some ⟨2027, 3, 2⟩)

/-! ## Conversion and return -/

-- deposit of EUR 1 000 million with EUR 6 million interest converted into a non-interest-bearing
-- deposit of EUR 1 000 million
#guard convert 1006000000 1000000000 == ⟨1000000000, 6000000, 0⟩
-- GDP grew: the new deposit is EUR 1 040 million, EUR 34 million to pay
#guard convert 1006000000 1040000000 == ⟨1040000000, 0, 34000000⟩
-- fine without any deposit lodged: paid in full
#guard convert 0 1000000000 == ⟨1000000000, 0, 1000000000⟩
#guard returnedOnEnd 1000000000 6000000 == 1006000000
#guard bearsInterest .interestBearing && !bearsInterest .nonInterestBearing
#guard returnedOnAbrogation .original .nonInterestBearing 1000000000 == some 1000000000
#guard returnedOnAbrogation .original .fine 1000000000 == some 0
-- after the deletion of Art. 5 the text no longer says what happens to such a deposit
#guard returnedOnAbrogation .amended2026 .nonInterestBearing 1000000000 == none

/-! ## Manipulation of statistics (Art. 8) -/

-- Spain, Valencia deficit data: EUR 18,93 million, serious negligence (Council Decision (EU)
-- 2015/1289 of 13 July 2015); GDP 2014 about EUR 1 040 billion
#guard statisticsFineOk true 18930000 1040000000000
-- Austria, Land Salzburg debt data: EUR 26,82 million (Council Implementing Decision (EU)
-- 2018/818 of 28 May 2018); GDP 2017 about EUR 370 billion
#guard statisticsFineOk true 26820000 370000000000
-- the cap: 0,2 % of EUR 370 billion is EUR 740 million
#guard statisticsFineOk true 740000000 370000000000
#guard !statisticsFineOk true 740000001 370000000000
-- no fine without intent or serious negligence
#guard !statisticsFineOk false 1 370000000000
#guard proposalAllowed true true && !proposalAllowed true false
#guard delegatedActsPossible .original && !delegatedActsPossible .amended2026
#guard courtFineOk 370000000000 (.reduce 10000000)
#guard !courtFineOk 370000000000 (.increase 800000000)

/-! ## Destination, delegation, voting, review -/

-- before the ESM existed (2011), then after
#guard destination .original false == .efsf
#guard destination .original true == .stabilityMechanism
#guard destination .amended2026 true == .unionBudget
#guard delegationPeriodEnd 1 == ⟨2017, 12, 13⟩
#guard Date.ofDays (objectionEnd ⟨2012, 6, 29⟩ false) == ⟨2012, 8, 29⟩
#guard Date.ofDays (objectionEnd ⟨2012, 6, 29⟩ true) == ⟨2012, 10, 29⟩
-- a sanction on Italy: 20 voters
#guard (voters .italy).length == 20
#guard !(voters .italy).contains .italy
-- every voter rejects: qualified majority, the recommendation falls
#guard qualifiedMajority .italy (fun _ => .inFavour)
-- Germany and France alone against the rejection: 18 of 20 members (90 %) but only 49,1 % of the
-- voters' population (Germany and France hold 50,9 %), so the rejection fails
#guard !qualifiedMajority .italy (fun m => if m == .germany || m == .france then .against else .inFavour)
#guard reviewDue .original 2 == ⟨2024, 12, 14⟩
#guard reviewDue .amended2026 0 == ⟨2030, 12, 31⟩

/-! ## Regulation 1174/2011 -/

open R1174 in
section

#guard R1174.amount 500000000000 == 500000000
-- first non-compliance decision: a deposit
#guard due false [.sufficientPlan, .nonCompliance] == some .deposit
-- second successive one: the deposit becomes an annual fine
#guard due false [.sufficientPlan, .nonCompliance, .nonCompliance] == some .annualFineConversion
-- corrective action in between: back to a deposit
#guard due false [.nonCompliance, .correctiveActionTaken, .nonCompliance] == some .deposit
-- two successive insufficient plans: annual fine; one is not enough
#guard due false [.insufficientPlan] == none
#guard due false [.insufficientPlan, .insufficientPlan] == some .annualFinePlan
#guard due false [.insufficientPlan, .sufficientPlan, .insufficientPlan] == none
-- the strict reading: a non-compliance decision between two insufficient plans breaks them
#guard due false [.insufficientPlan, .nonCompliance, .insufficientPlan] == some .annualFinePlan
-- a third successive non-compliance decision renews the annual fine
#guard due false [.nonCompliance, .nonCompliance, .nonCompliance] == some .annualFineRenewed
#guard due true [.insufficientPlan, .nonCompliance, .insufficientPlan] == none
-- reasoned request within 10 days of the conditions being met
#guard R1174.mayRecommendReduction [] .reasonedRequest ⟨2027, 5, 3⟩ (some ⟨2027, 5, 13⟩)
#guard !R1174.mayRecommendReduction [] .reasonedRequest ⟨2027, 5, 3⟩ (some ⟨2027, 5, 14⟩)
-- EUR 500 million paid for 2027, corrective action taken on 1 July 2027 (day 182): 184 of 365
-- days returned
#guard dayOfYear ⟨2027, 7, 1⟩ == 182
#guard proRataReturn 500000000 ⟨2027, 7, 1⟩ == 252054794
-- action on 1 January: everything returned; on 31 December: one day
#guard proRataReturn 500000000 ⟨2027, 1, 1⟩ == 500000000
#guard proRataReturn 365000000 ⟨2027, 12, 31⟩ == 1000000
-- leap year 2028: 31 December is day 366
#guard dayOfYear ⟨2028, 12, 31⟩ == 366
#guard R1174.destination true == .stabilityMechanism

end

end EuLaw.Economy.Enforcement.Tests
