import EuLawLean.Energy.GasInteroperability

/-!
# Tests for Commission Regulation (EU) 2015/703 (gas interoperability and data exchange)

Worked cases: scope at interconnection and third-country points, the content and default
sources of an interconnection agreement, consultation and communication deadlines, a matching
cycle with the lesser rule and the 45, 90 and 120 minute steps, the harmonised matching
message, the operational balancing account and proportional allocation, exceptional event
information, units and reference conditions, Annex conversions, gas quality and odourisation
procedures, the common data exchange solutions and the dates of the act. The operators,
quantities and dates of the cases are illustrative.
-/

namespace EuLaw.Energy.GasInteroperabilityTests

open EuLaw.Time EuLaw.Energy.GasInteroperability

/-! ## Scope (Art. 1) -/

-- Art. 1(2): an ordinary interconnection point between two Member States.
#guard PointFacts.inScope ⟨true, false, false, false, false, false⟩ == true
-- Art. 1(3): a Member State with an Art. 49 derogation, no agreement: out of scope.
#guard PointFacts.inScope ⟨true, true, false, false, false, false⟩ == false
-- Art. 1(3): same, but the Member States agreed otherwise.
#guard PointFacts.inScope ⟨true, true, true, false, false, false⟩ == true
-- Art. 1(2): a third-country entry point, only by national decision.
#guard PointFacts.inScope ⟨false, false, false, true, false, false⟩ == false
#guard PointFacts.inScope ⟨false, false, false, true, true, false⟩ == true
-- Art. 17(1): a domestic gas quality measurement point is covered by Art. 17 only.
#guard PointFacts.inScope ⟨false, false, false, false, false, true⟩ == false
#guard PointFacts.art17Applies ⟨false, false, false, false, false, true⟩ == true

/-! ## Definitions (Art. 2) -/

-- Art. 2(c): processed 1 000 000 kWh on one side, 950 000 kWh on the other: 950 000 confirmed.
#guard lesserRule 1000000 950000 == 950000
#guard lesserRule 950000 1000000 == 950000
-- Art. 2(i): 500 000 kWh scheduled, 498 000 kWh measured: steering difference 2 000 kWh.
#guard steeringDifference 500000 498000 == 2000
#guard steeringDifference 500000 503000 == -3000
-- Art. 2(a): a compressor station failure, unplanned and not preventable, for a day.
#guard EventFacts.exceptional ⟨true, true, true, true⟩ == true
-- Art. 2(a): planned maintenance is not an exceptional event.
#guard EventFacts.exceptional ⟨false, true, true, true⟩ == false

/-! ## Interconnection agreements (Arts. 3 to 5, 11, 12) -/

#guard allTerms.length == 7
#guard allTerms.map Term.article == [6, 7, 8, 9, 10, 11, 12]
-- Art. 5(3): the operators did not agree on allocation: the ENTSOG template fills it.
#guard termSource .allocation false == .entsogTemplate
-- Art. 11(2): no agreed dispute mechanism: Regulations 44/2001 and 593/2008.
#guard termSource .disputes false == .statutoryFallback
#guard instrumentsApplying none == [.reg44_2001, .reg593_2008]
-- Art. 11(1): arbitration brings in the New York Convention.
#guard instrumentsApplying (some .arbitration) == [.newYorkConvention]
#guard instrumentsApplying (some .court) == []
#guard mechanismComplete true true == true
#guard mechanismComplete true false == false
-- Art. 12: no default amendment process.
#guard termSource .amendment false == .missing
#guard termSource .amendment true == .agreed
#guard amendmentRoute false == "dispute settlement mechanism (Art. 11)"
-- Art. 4(2): matching, allocation and exceptional events rules need consultation.
#guard allTerms.filter Term.needsConsultation == [.matching, .allocation, .exceptionalEvents]
-- Art. 4(2): invitation on 1 March 2026, conclusion on 1 May 2026: in time; 30 April: late.
#guard consultationTimely ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ == true
#guard consultationTimely ⟨2026, 3, 1⟩ ⟨2026, 4, 30⟩ == false
-- Art. 4(3): agreement amended on 25 June 2026, communicated by 5 July 2026.
#guard communicationDeadline ⟨2026, 6, 25⟩ == ⟨2026, 7, 5⟩
#guard mustCommunicate ⟨2015, 5, 21⟩ == true
#guard mustCommunicate ⟨2015, 5, 20⟩ == false

/-! ## Flow control and measurement (Arts. 6 and 7) -/

-- Art. 6(1)(c): no designation: the operator of the flow control equipment steers.
#guard steeringTso (none : Option String) "TSO B" == "TSO B"
#guard steeringTso (some "TSO A") "TSO B" == "TSO A"
-- Art. 6(2): a schedule of 24 hourly decisions for a 24-hour gas day.
#guard coversGasDay (List.replicate 24 ⟨20000, true⟩) 24 == true
#guard coversGasDay (List.replicate 23 ⟨20000, true⟩) 24 == false
-- Art. 6(4): alteration only on a listed ground.
#guard mayAlter [.exceptionalEvent] == true
#guard mayAlter [] == false
-- Art. 6(3): confirmed 300 000 and 180 000 kWh, account correction -5 000 kWh.
#guard scheduledFlow [300000, 180000] (-5000) == 475000
-- Art. 7(4): no agreement: the operator in control of the equipment and EN 1776.
#guard measurementResponsible (none : Option String) "TSO A" == "TSO A"
#guard measurementStandard none == "EN 1776"
#guard measurementStandard (some "agreed standard") == "agreed standard"
#guard measurementPrinciples.length == 11

/-! ## Matching (Art. 8) -/

-- Art. 8(2)(a): both sides get 950 000 kWh.
#guard confirmedPair 1000000 950000 == (950000, 950000)
-- Art. 8(5)(b): the operator in control of the flow control equipment matches by default.
#guard matchingTso (none : Option String) "TSO B" == "TSO B"
-- Art. 8(5)(c): processed at minute 40, confirmed at 85, users informed at 115: in time.
#guard (MatchingTimeline.mk 40 85 115).defaultOk == true
-- Art. 8(5)(c): processed quantities sent at minute 50: late under the default.
#guard (MatchingTimeline.mk 50 85 115).defaultOk == false
-- Art. 8(2)(d): users informed after 125 minutes: never lawful.
#guard (MatchingTimeline.mk 30 60 125).agreedOk == false
#guard (MatchingTimeline.mk 45 90 120).defaultOk == true
-- Art. 8(2)(b): another rule published 1 March 2026, comments until 1 May 2026: lawful.
#guard (MatchingRule.other ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩).lawful == true
#guard (MatchingRule.other ⟨2026, 3, 1⟩ ⟨2026, 4, 15⟩).lawful == false
#guard MatchingRule.lesser.lawful == true
-- Art. 8(5)(a): restriction needs both conditions.
#guard lesserRuleRestrictable true true == true
#guard lesserRuleRestrictable true false == false
-- Art. 8(4)(b): a full message and one without the direction of flow.
#guard messageComplete requiredItems == true
#guard messageComplete [.pointId, .userId, .counterpartyId, .startEnd, .gasDay, .quantities]
  == false

/-! ## Allocation (Art. 9) -/

-- Art. 9(3)(a): balance 10 000 kWh, steering difference 2 000 kWh: 12 000 kWh.
#guard obaAfter 10000 500000 498000 == 12000
-- Art. 9(3): limit 50 000 kWh: the users receive their confirmed quantities.
#guard allocationOutcome 12000 50000 false == .confirmedQuantities
#guard allocations .confirmedQuantities 498000 [300000, 200000] == [300000, 200000]
-- Art. 9(3): limit reached (60 000 kWh against 50 000), no extension: proportional.
#guard allocationOutcome (-60000) 50000 false == .proportionalToMeasured
#guard allocationOutcome (-60000) 50000 true == .confirmedQuantities
-- Art. 9(3): measured 498 000 kWh on confirmed 300 000 and 200 000 kWh.
#guard proportional 498000 [300000, 200000] == [298800, 199200]
-- Rounding down: measured 100 kWh on three equal confirmed quantities.
#guard proportional 100 [1, 1, 1] == [33, 33, 33]
-- Art. 9(4): an alternative allocation rule, comments only six weeks: not enough.
#guard commentPeriodOk ⟨2026, 9, 1⟩ ⟨2026, 10, 15⟩ == false

/-! ## Exceptional events (Art. 10) -/

#guard infoDue .adjacentTso false == [.impactOnFlow, .endOfEvent]
#guard infoDue .networkUser true == [.impactOnConfirmed, .endOfEvent]
#guard infoDue .networkUser false == []

/-! ## Units and conversion (Arts. 13, 14, Annex) -/

#guard commonUnit .energy == .kWh
#guard commonUnit .pressure == .bar
-- Art. 13(2): a pressure value in bar stated as gauge pressure: compliant.
#guard DataItem.compliant ⟨.pressure, .bar, some .gauge, none⟩ == true
-- Art. 13(2): a pressure value without absolute or gauge: not compliant.
#guard DataItem.compliant ⟨.pressure, .bar, none, none⟩ == false
-- Art. 13(2): GCV in kWh/m3 at 25/0 and 1,01325 bar(a): compliant and on the common basis.
#guard DataItem.compliant ⟨.gcv, .kWhPerCubicMetre, none, some commonReference⟩ == true
#guard DataItem.referenceOk ⟨.gcv, .kWhPerCubicMetre, none, some commonReference⟩ false
  == true
-- Art. 13(2), (3): GCV at 15/15 is only acceptable under the derogation.
#guard DataItem.referenceOk ⟨.gcv, .kWhPerCubicMetre, none, some ⟨15, 15, 101325⟩⟩ false
  == false
#guard DataItem.referenceOk ⟨.gcv, .kWhPerCubicMetre, none, some ⟨15, 15, 101325⟩⟩ true
  == true
#guard otherReferenceAllowed true true true == true
#guard otherReferenceAllowed false true true == false
-- Art. 13(2)(d): a GCV expressed in kWh instead of kWh/m3 is not compliant.
#guard DataItem.compliant ⟨.gcv, .kWh, none, some commonReference⟩ == false
-- Art. 14: composition data missing: Annex factors.
#guard conversionBasis false == .annexFactors
#guard conversionBasis true == .actualComposition
-- Annex: a GCV of 11 000 Wh/m3 at 25/20 is 11 811 Wh/m3 at 25/0 (factor 1,0738).
#guard convert .superiorCV .p25_20to25_0 11000 == 11811
-- Annex: a GCV of 11 000 Wh/m3 at 15/15 is 11 627 Wh/m3 at 0/0 (factor 1,0570).
#guard convert .superiorCV .p15_15to0_0 11000 == 11627
-- Annex: a Wobbe index of 14 000 Wh/m3 at 25/0 is 13 281 Wh/m3 at 15/15 (factor 0,9487).
#guard convert .wobbe .p25_0to15_15 14000 == 13281

/-! ## Gas quality and odourisation (Arts. 15 to 19) -/

-- Art. 15(2): regulatory requirement on 1 February 2026, steps by 1 February 2027.
#guard qualityDeadline ⟨2026, 2, 1⟩ == ⟨2027, 2, 1⟩
#guard qualitySequenceOk ⟨2026, 2, 1⟩
  [⟨2026, 4, 1⟩, ⟨2026, 6, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 10, 1⟩,
   ⟨2027, 1, 15⟩] == true
-- Out of sequence (consultation before the cost benefit analysis).
#guard qualitySequenceOk ⟨2026, 2, 1⟩
  [⟨2026, 4, 1⟩, ⟨2026, 9, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 10, 1⟩,
   ⟨2027, 1, 15⟩] == false
-- Too late (proposal on 1 March 2027).
#guard qualitySequenceOk ⟨2026, 2, 1⟩
  [⟨2026, 4, 1⟩, ⟨2026, 6, 1⟩, ⟨2026, 7, 1⟩, ⟨2026, 10, 1⟩,
   ⟨2027, 3, 1⟩] == false
-- Art. 16: publication every hour.
#guard publicationIntervalOk 60 == true
#guard publicationIntervalOk 90 == false
-- Art. 17(2): a directly connected glass plant adversely affected, no direct contract foreseen.
#guard eligibleRecipient .finalCustomer true true false == true
#guard eligibleRecipient .networkUserOnBehalf true true true == false
#guard eligibleRecipient .dso true true true == true
#guard eligibleRecipient .sso false true false == false
-- Art. 18(1): outlooks in 2017, 2018, 2020, 2022 respect the two-year rhythm; a gap does not.
#guard outlookScheduleOk [2017, 2018, 2020, 2022] == true
#guard outlookScheduleOk [2017, 2020] == false
-- Art. 19: requirement on 1 March 2026: agreement by 1 September 2026, plan by
-- 1 September 2027.
#guard odourAgreementDeadline ⟨2026, 3, 1⟩ == ⟨2026, 9, 1⟩
#guard odourPlanDeadline ⟨2026, 3, 1⟩ == ⟨2027, 9, 1⟩
#guard odourApprovalDeadline ⟨2027, 8, 1⟩ == ⟨2028, 2, 1⟩
#guard odourOutcome ⟨2026, 3, 1⟩ true none none == .agreement
#guard odourOutcome ⟨2026, 3, 1⟩ false (some ⟨2027, 8, 1⟩) (some ⟨2027, 12, 1⟩)
  == .approvedSolution
-- Approval only after seven months: shift to non-odourised gas.
#guard odourOutcome ⟨2026, 3, 1⟩ false (some ⟨2027, 8, 1⟩) (some ⟨2028, 3, 1⟩)
  == .shiftToNonOdourised
-- Proposal after the plan deadline.
#guard odourOutcome ⟨2026, 3, 1⟩ false (some ⟨2027, 10, 1⟩) (some ⟨2027, 12, 1⟩)
  == .shiftToNonOdourised
#guard maxShiftMonths == 48

/-! ## Data exchange (Arts. 20 to 23) -/

#guard counterparty true false == true
#guard counterparty false true == false
-- Art. 21(2)(a): nominations sent as Edig@s-XML files over AS4 on the internet.
#guard Solution.common ⟨.document, .as4, some .edigasXml, true⟩ == true
-- Art. 21(2)(a): a document-based exchange over HTTP/S instead of AS4 is not common.
#guard Solution.common ⟨.document, .https, some .edigasXml, true⟩ == false
-- Art. 21(2)(b): integrated exchange with the ENTSOG equivalent format.
#guard Solution.common ⟨.integrated, .httpsSoap, some .entsogEquivalent, true⟩ == true
#guard Solution.common ⟨.integrated, .httpsSoap, some .other, true⟩ == false
-- Art. 21(2)(c): a web portal over HTTP/S.
#guard Solution.common ⟨.interactive, .https, none, true⟩ == true
#guard Solution.common ⟨.interactive, .https, none, false⟩ == false
-- Art. 22: all security and availability duties.
#guard Security.ok ⟨true, true, true, true, true⟩ == true
#guard Security.ok ⟨true, true, false, true, true⟩ == false
#guard Availability.ok ⟨true, true, true, false⟩ == false
-- Art. 23(2): a solution in place since 2012, compatible, consulted and approved.
#guard legacyMayContinue ⟨2012, 1, 1⟩ true true true true == true
#guard legacyMayContinue ⟨2012, 1, 1⟩ true true true false == false

/-! ## Dates (Arts. 5, 25, 26) -/

#guard entryDate == ⟨2015, 5, 21⟩
#guard applies 8 ⟨2016, 4, 30⟩ == false
#guard applies 8 ⟨2016, 5, 1⟩ == true
#guard applies 5 ⟨2015, 5, 21⟩ == true
#guard applies 5 ⟨2015, 5, 20⟩ == false

end EuLaw.Energy.GasInteroperabilityTests
