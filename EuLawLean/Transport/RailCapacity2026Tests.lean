import EuLawLean.Transport.RailCapacity2026

/-!
# Regulation (EU) 2026/1184: concrete cases

Infrastructure managers, lines, amounts and dates are invented illustrations. Shares in basis
points, amounts in euro cents, times in hours where stated.
-/

namespace EuLaw.Transport.RailCapacity2026Tests

open EuLaw.Time EuLaw.Transport.RailCapacity2026

/-! ## Art. 81: dates and staged application -/

-- Art. 81(1): published 10 June 2026, in force on 11 June 2026.
#guard entryIntoForceDate == ⟨2026, 6, 11⟩
-- Art. 75(2): five years from 11 June 2026, report nine months before the end.
#guard delegationEnd == ⟨2031, 6, 11⟩
#guard delegationReportDue == ⟨2030, 9, 11⟩
-- Annex I, Section 4: the timetable changes on 12 December 2026, 11 December 2027 and
-- 14 December 2030.
#guard RailwayArea.timetableChange 2026 == ⟨2026, 12, 12⟩
#guard RailwayArea.timetableChange 2027 == ⟨2027, 12, 11⟩
#guard RailwayArea.timetableChange 2030 == ⟨2030, 12, 14⟩

/-- Christmas Day 2026, the date of this formalisation. -/
def today : Date := ⟨2026, 12, 25⟩

-- On 25 December 2026: the crisis rules (Art. 49), the traffic framework (Art. 46), the capacity
-- framework (Art. 7), the definitions (Art. 5), the ENIM rules (Art. 58) and the empowerments
-- apply.
#guard applies ⟨49, 0⟩ today none == true
#guard applies ⟨46, 0⟩ today none == true
#guard applies ⟨7, 0⟩ today none == true
#guard applies ⟨5, 0⟩ today none == true
#guard applies ⟨58, 8⟩ today none == true
#guard applies ⟨42, 11⟩ today none == true
-- On 25 December 2026 the annual allocation process of the Regulation does not govern the
-- timetables of December 2026 or December 2027: the Directive does.
#guard applies ⟨34, 0⟩ today (some (RailwayArea.timetableChange 2027)) == false
#guard RailwayArea.capacityRulesApply (RailwayArea.timetableChange 2027) == true
-- Work on the December 2030 timetable done on 25 December 2026 already falls under Chapter II.
#guard applies ⟨20, 3⟩ today (some (RailwayArea.timetableChange 2030)) == true
#guard RailwayArea.capacityRulesApply (RailwayArea.timetableChange 2030) == false
-- The penalty rules (Art. 42(1)) apply only to rights for the December 2030 timetable onwards.
#guard applies ⟨42, 1⟩ ⟨2031, 3, 1⟩ (some (RailwayArea.timetableChange 2030)) == true
#guard applies ⟨42, 1⟩ ⟨2029, 3, 1⟩ (some (RailwayArea.timetableChange 2029)) == false
-- Art. 81(2)(a): the digital tools (Art. 66) and the one-stop shop for multi-network requests
-- (Art. 30(1)) only from 31 December 2027, whatever the timetable.
#guard applies ⟨66, 1⟩ today none == false
#guard applies ⟨66, 1⟩ ⟨2027, 12, 31⟩ none == true
#guard applies ⟨30, 1⟩ ⟨2028, 1, 15⟩ (some (RailwayArea.timetableChange 2028)) == true
#guard applies ⟨30, 2⟩ ⟨2028, 1, 15⟩ (some (RailwayArea.timetableChange 2028)) == false
-- Art. 81(2)(b): information on capacity (Art. 10(1)) from 1 January 2029, feasibility
-- assessments (Art. 10(3)) only for the December 2030 timetable onwards.
#guard applies ⟨10, 1⟩ ⟨2028, 12, 31⟩ none == false
#guard applies ⟨10, 1⟩ ⟨2029, 1, 1⟩ none == true
#guard applies ⟨10, 3⟩ ⟨2029, 1, 1⟩ (some (RailwayArea.timetableChange 2029)) == false
-- Art. 81(2)(d) and Art. 80(1): the deletions in the Directive and the repeal of Regulation
-- 913/2010 take effect on 14 December 2030.
#guard applies ⟨78, 1⟩ ⟨2030, 12, 13⟩ none == false
#guard applies ⟨78, 1⟩ ⟨2030, 12, 14⟩ none == true
#guard reg913InForce today == true
#guard reg913InForce ⟨2030, 12, 14⟩ == false
-- Art. 79(1): a framework agreement under Art. 42 of the Directive expiring in December 2032
-- still applies in 2031.
#guard oldFrameworkContinues ⟨2032, 12, 11⟩ ⟨2031, 6, 1⟩ == true
-- Art. 1(6): Cyprus without a railway system.
#guard appliesInMemberState true false == false
#guard appliesInMemberState false false == true
-- Art. 12(2): a refusal adopted on 3 March 2031 is notified by 13 March 2031.
#guard art12InformDeadline ⟨2031, 3, 3⟩ == ⟨2031, 3, 13⟩

/-! ## Annex I: schedules -/

/-- The working timetable entering into force on 13 December 2031. -/
def x2031 : Date := RailwayArea.timetableChange 2031

#guard x2031 == ⟨2031, 12, 13⟩
-- Annex I, Section 4: requests by X-9.5 (on 28 February 2031 they are on time; on 1 March
-- 2031 they are late and allocated first come, first served).
#guard requestDeadline.met ⟨2031, 2, 28⟩ x2031 == true
#guard isLateRequest ⟨2031, 3, 1⟩ x2031 == true
#guard principle .annual (isLateRequest ⟨2031, 3, 1⟩ x2031) == .firstComeFirstServed
#guard principle .annual (isLateRequest ⟨2031, 2, 20⟩ x2031) == .simultaneous
-- Draft offer by X-7.5, final offer by X-5.5, allocation by X-5.25 (Assumption 1).
#guard draftOffer.met ⟨2031, 4, 28⟩ x2031 == true
#guard draftOffer.met ⟨2031, 4, 29⟩ x2031 == false
#guard finalOffer.met ⟨2031, 6, 28⟩ x2031 == true
#guard allocationDeadline.met ⟨2031, 7, 6⟩ x2031 == true
#guard allocationDeadline.met ⟨2031, 7, 7⟩ x2031 == false
-- Annex I, Section 2: final capacity model by X-18, final capacity supply plan by X-11.
#guard modelFinal.met ⟨2030, 6, 13⟩ x2031 == true
#guard modelFinal.met ⟨2030, 6, 14⟩ x2031 == false
#guard supplyPlanFinal.met ⟨2031, 1, 13⟩ x2031 == true
-- Annex I, Section 2, point 2: for 2031 the draft strategy is due at X-38, for 2033 at X-39.
#guard strategyDraft 2031 == ⟨38, 0⟩
#guard (strategyDraft 2031).met ⟨2028, 10, 13⟩ x2031 == true
#guard strategyDraft 2033 == ⟨39, 0⟩
-- Annex I, Section 6: rolling planning request on 1 March 2031 for a first run on 15 April
-- 2031 (between four months and one month ahead); not two weeks ahead.
#guard rollingRequestOk ⟨2031, 3, 1⟩ ⟨2031, 4, 15⟩ == true
#guard rollingRequestOk ⟨2031, 4, 1⟩ ⟨2031, 4, 15⟩ == false
#guard rollingRequestOk ⟨2031, 1, 1⟩ ⟨2031, 6, 15⟩ == false
#guard rollingOfferDeadline ⟨2031, 3, 1⟩ == ⟨2031, 3, 16⟩
-- Rolling planning rights for 36 months from the first run, not 37.
#guard rollingDurationOk ⟨2031, 4, 15⟩ ⟨2034, 4, 15⟩ == true
#guard rollingDurationOk ⟨2031, 4, 15⟩ ⟨2034, 5, 15⟩ == false
-- Annex I, Section 7: ad hoc request at hour 0 for a train at hour 72: offer by hour 48.
#guard adHocOfferOk 0 48 72 == true
#guard adHocOfferOk 0 50 72 == false
-- A request for a train in three weeks: the offer within seven days.
#guard adHocOfferOk 0 170 504 == false
-- Annex I, Section 8: alternative within four days (single) or eight days (multi-network).
#guard alternativeOfferOk false 0 100 500 == false
#guard alternativeOfferOk true 0 100 500 == true

/-! ## Annex I, Section 3: capacity restrictions -/

-- Six weeks closing 70 % of the traffic: major impact, first publication X-24, coordination
-- X-18, final X-12.
#guard classify ⟨42, 7000⟩ == some .major
#guard firstPublicationLead .major == some ⟨24, 0⟩
#guard secondCoordinationLead .major == some ⟨18, 0⟩
-- Two weeks closing 40 %: high impact; coordination by X-13.5.
#guard classify ⟨14, 4000⟩ == some .high
#guard (secondCoordinationLead .high).map (·.met ⟨2030, 10, 28⟩ x2031) == some true
#guard (secondCoordinationLead .high).map (·.met ⟨2030, 10, 29⟩ x2031) == some false
-- A weekend closure of the whole line: medium impact.
#guard classify ⟨2, 10000⟩ == some .medium
-- A night possession affecting 20 % for five days: low impact, final publication X-4, paths
-- four months (passenger) or one month (freight) ahead.
#guard classify ⟨5, 2000⟩ == some .low
#guard finalPublicationLead .low == ⟨4, 0⟩
#guard lowImpactPathsLeadMonths .freight == 1
-- A restriction of 10 % for one day: below every class.
#guard classify ⟨1, 1000⟩ == none

/-! ## Annex II and Arts. 23 to 25: congestion -/

/-- A busy day: six hours at 96 %, the rest at 60 %. -/
def busyDay : DayProfile := ⟨List.replicate 6 9600 ++ List.replicate 18 6000⟩

/-- A day with six hours at 88 % (above 85 %, below 90 % and 95 %). -/
def mediumDay : DayProfile := ⟨List.replicate 6 8800 ++ List.replicate 18 6000⟩

/-- A quiet day. -/
def quietDay : DayProfile := ⟨List.replicate 24 5000⟩

-- 260 busy days: congested.
#guard utilisation .heterogeneous (List.replicate 260 busyDay ++ List.replicate 105 quietDay)
  == .congested
-- 240 busy days: not congested (250 needed) but highly utilised.
#guard utilisation .homogeneous (List.replicate 240 busyDay ++ List.replicate 125 quietDay)
  == .highlyUtilised
-- 220 days at 88 %: highly utilised with heterogeneous traffic (85 %), not with homogeneous
-- traffic (90 %).
#guard utilisation .heterogeneous (List.replicate 220 mediumDay ++ List.replicate 145 quietDay)
  == .highlyUtilised
#guard utilisation .homogeneous (List.replicate 220 mediumDay ++ List.replicate 145 quietDay)
  == .normal
-- Exactly four hours above the threshold do not count.
#guard (DayProfile.mk (List.replicate 4 9900)).exceeds 9500 == false
-- Art. 23(1)(b): partitioning required in the capacity model is a ground on its own.
#guard mustDeclare ⟨.normal, .normal, true, false, false⟩ == true
-- Art. 23(4): conflicting requests alone are not.
#guard mustDeclare ⟨.normal, .normal, false, false, true⟩ == false
-- Art. 24(1): declared on 1 February 2031, analysis by 1 August 2031; not needed if a plan was
-- carried out in March 2027 (within five years), needed if it dates from 2025.
#guard analysisDeadline ⟨2031, 2, 1⟩ == ⟨2031, 8, 1⟩
#guard analysisRequired ⟨2031, 2, 1⟩ (some ⟨2027, 3, 1⟩) false == false
#guard analysisRequired ⟨2031, 2, 1⟩ (some ⟨2025, 3, 1⟩) false == true
#guard analysisRequired ⟨2031, 2, 1⟩ none true == false
-- Art. 25(1): a plan only for congested elements, six months after the analysis.
#guard enhancementPlanRequired .highlyUtilised == false
#guard enhancementPlanDeadline ⟨2031, 7, 15⟩ == ⟨2032, 1, 15⟩
-- Art. 25(4), (5): no progress, but approval for non-viability: charges may continue.
#guard scarcityChargeAllowed true false false false false == false
#guard scarcityChargeAllowed true false true false true == true

/-! ## Arts. 28 to 39: rights and allocation -/

-- Art. 33(1): framework agreements carry capacity specifications, never train paths.
#guard formAllowed .framework .trainPath == false
-- Art. 36(1): ad hoc rights are train paths.
#guard formAllowed .adHoc .specification == false
-- Art. 28(3): a specification for three periods through rolling planning, not through the
-- annual process.
#guard durationAllowed .rolling .specification 3 == true
#guard durationAllowed .annual .specification 3 == false
-- Art. 34(2): a consistent request prevails over an accepted inconsistent one.
#guard prevails true false == true
#guard prevails false true == false
-- Art. 34(3), Art. 39: coordination failed for two similar intercity services: auction or
-- largest number of applicants, the latter with the regulatory body's approval.
#guard resolution false true == .auctionOrLargestNumber
#guard resolution false false == .formalRanking
#guard art39_6MethodOk false false == false
-- Art. 39(2)(c): three scenarios; the one scoring 87 is selected.
#guard best [⟨1, 70⟩, ⟨2, 87⟩, ⟨3, 81⟩] == some ⟨2, 87⟩
-- Art. 28(5): a transfer in period 5 excludes from periods 5 and 6.
#guard excludedAfterTransfer 5 6 == true
#guard excludedAfterTransfer 5 7 == false
-- Art. 28(5): a shipper names its railway undertaking on 1 May for a run on 11 May.
#guard railwayUndertakingNoticeOk ⟨2031, 5, 1⟩ ⟨2031, 5, 11⟩ true == true
#guard railwayUndertakingNoticeOk ⟨2031, 5, 2⟩ ⟨2031, 5, 11⟩ true == false
-- Art. 28(6): open access notice for the December 2031 timetable by 13 June 2030.
#guard art28_6NoticeOk ⟨2030, 6, 13⟩ x2031 == true
#guard art28_6NoticeOk ⟨2030, 6, 14⟩ x2031 == false
-- Art. 29(3), Art. 30(3): a path used 40 % against a 60 % quota over two months is cancelled;
-- a multi-network one only after coordination.
#guard mustCancelUnused 2 4000 6000 false false false == true
#guard mustCancelUnused 2 4000 6000 false true false == false
#guard mustCancelUnused 2 4000 6000 true false false == false
-- Art. 33(8), (9): durations.
#guard frameworkDurationOk { years := 5 } == true
#guard frameworkDurationOk { years := 8, newEntrantInvestment := true } == true
#guard frameworkDurationOk { years := 12, specialisedLongTermInvestment := true } == true

/-! ## Arts. 41 and 42: changes and penalties -/

-- Art. 41(7): force majeure on the second of three networks covers the whole route.
#guard forceMajeureWholeRoute [false, true, false] == true
-- Art. 42(2): no penalty for force majeure or a public order withdrawal.
#guard penaltyDue true .forceMajeure == false
#guard penaltyDue true .publicOrderWithdrawal == false
#guard penaltyDue true .other == true
-- Annex IV and Art. 42(5): 3 EUR per km, 250 km, modulation 1.5: 1 125 EUR.
#guard levelOk 300 == true
#guard levelOk 900 == false
#guard modulationOk 15 false == true
#guard penaltyCents 300 250 15 == 112500
-- The maximum modulation 2 only on cancellation.
#guard modulationOk 20 false == false
#guard modulationOk 20 true == true
-- Art. 42(8)(a): own network 300 EUR, others 500 and 400 EUR: 900 EUR (three times 300); if
-- the others were 100 and 200 EUR, the cap of 600 EUR applies.
#guard imMultiNetworkPenalty [30000] [30000, 50000, 40000] == 90000
#guard imMultiNetworkPenalty [30000] [30000, 10000, 20000] == 60000
-- Art. 42(9), (10).
#guard disputeDecisionDeadline ⟨2031, 5, 31⟩ == ⟨2031, 6, 30⟩
#guard competentBody true == .ofSinglePointOfContact
-- Art. 42(11): reviews in 2033 and 2035, not 2034.
#guard isPenaltyReviewYear 2033 == true
#guard isPenaltyReviewYear 2034 == false
#guard isPenaltyReviewYear 2035 == true

/-! ## Arts. 48 and 49: disruptions and crises -/

-- A landslide closing a cross-border line for 20 days, 80 % of cross-border trains affected.
#guard disruption 20 3000 8000 == some .multiNetwork
#guard incidentReportRequired true 20 == true
#guard incidentUpdateDue ⟨2027, 2, 1⟩ 1 == ⟨2027, 3, 3⟩
-- A five-day signalling failure affecting 60 % of domestic trains only.
#guard disruption 5 6000 1000 == some .network
-- A two-day closure is below the three-day criterion.
#guard disruption 2 10000 10000 == none
-- Art. 49(1): flooding with a critical effect, proportionate measures.
#guard emergencyMeasureAllowed true true true == true
#guard emergencyMeasureAllowed true true false == false

/-! ## Governance -/

-- Art. 58(8): 18 of 27 States form two thirds; 17 do not.
#guard enimAdopts 18 27 == true
#guard enimAdopts 17 27 == false
-- Art. 71(5): Board of 26 regulatory bodies: 18 votes needed.
#guard boardAdopts 18 26 == true
#guard boardAdopts 17 26 == false
-- Art. 54(1).
#guard panelOk 9 4 == true
#guard panelOk 10 4 == false
#guard panelMaxYears == 12
-- Art. 61(1): on 25 December 2026 the deadline for the network coordinator has passed.
#guard decide (networkCoordinatorDeadline < today) == true
-- Arts. 7, 46, 52, 74(1).
#guard recommendationDeadline .capacity == ⟨2027, 9, 12⟩
#guard fallbackDeadline .capacity == ⟨2029, 6, 12⟩
#guard fallbackDeadline .performance == ⟨2030, 2, 12⟩
-- Art. 63(3), Art. 57(3), Art. 70(4).
#guard erpAssessmentDeadline ⟨2026, 12, 10⟩ == ⟨2027, 2, 10⟩
#guard enimFeedbackEnd ⟨2027, 3, 1⟩ == ⟨2027, 4, 12⟩
#guard enrrbOpinionDeadline ⟨2027, 3, 1⟩ 0 == ⟨2027, 3, 29⟩
-- Art. 17(2): market studies of 2027 and 2032 are five years apart.
#guard marketStudyUpdateOk ⟨2027, 6, 1⟩ ⟨2032, 6, 1⟩ == true
#guard marketStudyUpdateOk ⟨2027, 6, 1⟩ ⟨2032, 6, 2⟩ == false

end EuLaw.Transport.RailCapacity2026Tests
