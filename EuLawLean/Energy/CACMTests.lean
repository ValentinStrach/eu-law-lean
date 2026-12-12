import EuLawLean.Energy.CACM

/-!
# Tests: CACM guideline (Commission Regulation (EU) 2015/1222)

Concrete cases checked at build time. Periods follow Regulation 1182/71 with no public holidays
unless stated. Times of day are minutes from 00:00 market time on the delivery day (noon day-ahead
is -720). Prices are in cents per MWh, amounts in cents, populations in millions (illustrative).
-/

namespace EuLaw.Energy.CACMTests

open EuLaw.Time EuLaw.Energy.CACM
open EuLaw.Institutions (Vote Ballot)

/-! ## Key dates (Art. 84 and deadlines counted from the entry into force) -/

#guard entryIntoForce == ⟨2015, 8, 14⟩
#guard Institutions.OfficialJournal.entryIntoForce publication none == entryIntoForce
-- C-648/18: events of December 2014 to February 2015 fall outside the temporal scope.
#guard !temporallyApplicable ⟨2015, 2, 1⟩
#guard temporallyApplicable ⟨2015, 8, 14⟩
-- Art. 5(1): monopoly notification by Wednesday 14 October 2015.
#guard eifDeadlineDate [] 2 == ⟨2015, 10, 14⟩
-- Art. 15(1): three months end on Saturday 14 November 2015, moved to Monday 16 November.
#guard eifDeadlineDate [] 3 == ⟨2015, 11, 16⟩
-- Art. 4(1): NEMO designation by Monday 14 December 2015.
#guard designationDeadline [] == ⟨2015, 12, 14⟩
-- Art. 82(3), (4): six months end on Sunday 14 February 2016, moved to Monday 15 February.
#guard monitoringDeadline [] == ⟨2016, 2, 15⟩
-- Art. 7(3): MCO plan by Thursday 14 April 2016; Arts. 16(1), 17(1): Tuesday 14 June 2016.
#guard eifDeadlineDate [] 8 == ⟨2016, 4, 14⟩
#guard eifDeadlineDate [] 10 == ⟨2016, 6, 14⟩
-- Art. 73(1): 12 months end on Sunday 14 August 2016; with 15 August as a holiday, 16 August.
#guard eifDeadlineDate [] 12 == ⟨2016, 8, 15⟩
#guard eifDeadlineDate [⟨2016, 8, 15⟩] 12 == ⟨2016, 8, 16⟩
-- Arts. 43(1), 44, 59(1), 69: 16 months; Arts. 36(3), 37(5), 40(1), 41(1): 18 months.
#guard eifDeadlineDate [] 16 == ⟨2016, 12, 14⟩
#guard eifDeadlineDate [] 18 == ⟨2017, 2, 14⟩
-- Art. 55(3) and Art. 31(1): 24 months, Monday 14 August 2017.
#guard eifDeadlineDate [] 24 == ⟨2017, 8, 14⟩
#guard biennialReportDue [] 0 == (⟨2017, 8, 14⟩ : Date).toDays
#guard productConsultationDue [] 1 == (⟨2019, 8, 14⟩ : Date).toDays
-- Art. 83(1): Ireland and Northern Ireland.
#guard !appliesInIreland 20 ⟨2017, 12, 31⟩
#guard appliesInIreland 20 ⟨2018, 1, 1⟩
#guard appliesInIreland 4 ⟨2016, 1, 1⟩
-- Art. 1(2): an island system without interconnection is out of scope.
#guard !inScope true false && inScope true true && inScope false false
#guard netPosition 500 200 == 300

/-! ## Art. 9: approval routes, deadlines and voting -/

#guard Methodology.firmnessDeadline.route == .agency
#guard Methodology.capacityCalculation.route == .allRegionNRAs
#guard Methodology.costSharing.route == .allRegionNRAs
#guard Methodology.cacmCosts.route == .eachNRA
#guard Methodology.firmnessDeadline.eifMonths == some 16
#guard Methodology.intradayCapacityPricing.eifMonths == some 24
#guard Methodology.capacityCalculation.ccrMonths == some 10
#guard Methodology.harmonisedCapacityCalculation.eifMonths == none
-- Art. 9(11): regional authorities that fail to agree lose the decision to the Agency.
#guard decider .allRegionNRAs true false == .regionNRAs
#guard decider .allRegionNRAs false false == .agency
#guard decider .allRegionNRAs true true == .agency
#guard decider .eachNRA false true == .nra
-- Art. 9(10): received by three authorities on 2, 16 and 9 March 2026; six months from the last
-- receipt end on Wednesday 16 September 2026.
#guard decisionDeadline [] ⟨2026, 3, 2⟩ [⟨2026, 3, 16⟩, ⟨2026, 3, 9⟩] == (⟨2026, 9, 16⟩ : Date).toDays
-- Art. 9(12): amendment requested on 30 April 2026: amended proposal by 30 June 2026; decision
-- two months after submission on 30 June: Sunday 30 August, moved to Monday 31 August 2026.
#guard amendedProposalDeadline [] ⟨2026, 4, 30⟩ == (⟨2026, 6, 30⟩ : Date).toDays
#guard amendedDecisionDeadline [] ⟨2026, 6, 30⟩ == (⟨2026, 8, 31⟩ : Date).toDays
#guard agencyDecisionDeadline [] ⟨2026, 9, 17⟩ == (⟨2027, 3, 17⟩ : Date).toDays
-- Art. 9(9): one week to forward to the Agency.
#guard forwardToAgencyDeadline [] ⟨2026, 3, 16⟩ == (⟨2026, 3, 23⟩ : Date).toDays
-- Art. 12(1): one month of consultation.
#guard consultationLongEnough ⟨2026, 1, 15⟩ ⟨2026, 2, 15⟩
#guard !consultationLongEnough ⟨2026, 1, 15⟩ ⟨2026, 2, 14⟩

-- Art. 9(2): four large Member States against and 23 small ones in favour: 85 % of the Member
-- States but only 42 % of the population, and four Member States form a blocking minority.
def bigFour (third fourth : Vote) : Ballot := [(83, .against), (68, .against), (59, third), (48, fourth)]
def smallOnes : Ballot := List.replicate 23 (8, .inFavour)
#guard !unionQualifiedMajority (bigFour .against .against ++ smallOnes) 442
-- With only three against, the qualified majority is deemed attained.
#guard unionQualifiedMajority (bigFour .against .inFavour ++ smallOnes) 442
-- Art. 9(3): a region of six Member States.
def region6 (first second : Vote) : Ballot := [(83, first), (68, second), (17, .inFavour), (11, .inFavour), (9, .inFavour), (1, .inFavour)]
#guard regionalTsoDecision (region6 .inFavour .inFavour) false
-- One against: 83 % of the Member States, 56 % of the population, but no blocking minority
-- (the minimum is one Member State above 35 % plus one more).
#guard regionalQualifiedMajority (region6 .against .inFavour)
#guard regionalTsoDecision (region6 .against .inFavour) false
-- Two against: blocking minority.
#guard !regionalTsoDecision (region6 .against .against) false
-- Excepted articles (e.g. Art. 44 fallback): one objection blocks.
#guard !regionalTsoDecision (region6 .against .inFavour) true
-- A region of four Member States decides by consensus; an abstention does not block it.
def region4 (v : Vote) : Ballot := [(83, .inFavour), (17, .inFavour), (11, .inFavour), (9, v)]
#guard !regionalTsoDecision (region4 .against) false
#guard regionalTsoDecision (region4 .abstain) false

/-! ## Arts. 4 to 6: NEMOs -/

def applicant : Applicant :=
  { resources := true, openInformation := true, costEfficientSeparateAccounts := true,
    businessSeparation := true, monopolyFeesNotUsedAbroad := false, isMonopoly := false,
    nonDiscrimination := true, surveillance := true, confidentiality := true, clearing := true,
    communication := true }

def monopolyApplicant : Applicant := { applicant with isMonopoly := true }

#guard applicant.meetsCriteria
-- Art. 6(1)(e) only bites on a national legal monopoly.
#guard !monopolyApplicant.meetsCriteria
#guard !refusalLawful applicant false
#guard refusalLawful applicant true
#guard initialTermEnd ⟨2015, 12, 14⟩ == ⟨2019, 12, 14⟩
#guard monopolyNotificationDeadline [] == (⟨2015, 10, 14⟩ : Date).toDays
-- C-394/21: a monopoly whose licence dates from 20 December 2001 may be maintained; one created
-- after 14 August 2015 may not.
#guard monopolyMayBeMaintained ⟨2001, 12, 20⟩ (some 1)
#guard !monopolyMayBeMaintained ⟨2016, 1, 1⟩ (some 1)
#guard !monopolyMayBeMaintained ⟨2001, 12, 20⟩ none
#guard mayRefuseFurtherNemos [] ⟨2001, 12, 20⟩ (some 1) (some ⟨2015, 10, 1⟩)
#guard !mayRefuseFurtherNemos [] ⟨2001, 12, 20⟩ (some 1) none
#guard !RefusalGround.protectExistingExchanges.valid
#guard RefusalGround.technicalObstacles.valid && RefusalGround.technicalObstacles.needsRemedyPlan
#guard !RefusalGround.deliveryMonopoly.needsRemedyPlan
#guard crossBorderNoticeInTime ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩
#guard !crossBorderNoticeInTime ⟨2026, 1, 11⟩ ⟨2026, 3, 10⟩
-- Art. 4(8): failure notified on 15 January 2026; compliance restored on 15 July 2026 is in time.
#guard !revocationRequired [] ⟨2026, 1, 15⟩ (some ⟨2026, 7, 15⟩)
#guard revocationRequired [] ⟨2026, 1, 15⟩ (some ⟨2026, 7, 16⟩)
#guard revocationRequired [] ⟨2026, 1, 15⟩ none
-- Art. 4(9): the host authority may suspend after three months (by 15 April 2026).
#guard suspensionPermitted [] ⟨2026, 1, 15⟩ (some ⟨2026, 5, 1⟩)
#guard !suspensionPermitted [] ⟨2026, 1, 15⟩ (some ⟨2026, 4, 15⟩)
#guard mcoTimescaleOk 12 && !mcoTimescaleOk 13

/-! ## Capacity calculation (Arts. 14 to 31) -/

#guard infoUpdateEarliest == -1980
#guard infoUpdateAllowed (-1980) && !infoUpdateAllowed (-1981)
#guard bordersAssignedOnce [1, 2, 3] [(1, 10), (2, 10), (3, 11)]
#guard !bordersAssignedOnce [1, 2, 3] [(1, 10), (1, 11), (2, 10), (3, 11)]
#guard mustMerge true true true true && !mustMerge true true true false
#guard approachLawful .flowBased true false false
#guard !approachLawful .cntc true true true
#guard approachLawful .cntc false true true
-- Art. 20(2): regions approved on Monday 2 March 2026: ten months end on Saturday 2 January 2027,
-- moved to Monday 4 January 2027.
#guard ccmDeadline [] ⟨2026, 3, 2⟩ == (⟨2027, 1, 4⟩ : Date).toDays
#guard crossRegionalImplementationMonths true == 18 && crossRegionalImplementationMonths false == 12
#guard parallelRunOk 6 && !parallelRunOk 5
#guard crossRegionalProposalDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 9, 2⟩ : Date).toDays
#guard (seeDeadlines [] ⟨2026, 3, 2⟩).2 == (⟨2028, 3, 2⟩ : Date).toDays
#guard italyExtensionDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 9, 2⟩ : Date).toDays
#guard !ConstraintKind.other.allowed && ConstraintKind.surplusIncreasing.allowed

-- Art. 29(7)(e): a 1 000 MW element with 200 MW reference flow and 100 MW reliability margin
-- keeps 700 MW, exactly 70 % (Art. 16(8) of Regulation 2019/943); a 150 MW margin falls short.
def cne : CriticalElement := { fmax := 1000, fref := 200, frm := 100, faac := 0 }
def cneWide : CriticalElement := { cne with frm := 150 }
#guard cne.ram == 700 && ramMeetsMinimum cne
#guard cneWide.ram == 650 && !ramMeetsMinimum cneWide
-- A negative margin stays negative (no silent floor).
#guard ({ fmax := 100, fref := 150, frm := 10, faac := 0 } : CriticalElement).ram == -60
#guard ntc 2000 150 300 == 1550
#guard !ReductionReason.other.allowed
#guard nextReductionReport ⟨2026, 1, 31⟩ == ⟨2026, 4, 30⟩
#guard mergingProcessDeadline [] ⟨2026, 1, 15⟩ ⟨2026, 2, 10⟩ == (⟨2026, 8, 10⟩ : Date).toDays
#guard cccSetupDeadline [] ⟨2026, 2, 10⟩ == (⟨2026, 6, 10⟩ : Date).toDays
#guard annualReviewOk ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ && !annualReviewOk ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩
#guard harmonisationDate == ⟨2020, 12, 31⟩
#guard (redispatchingDeadlines [] ⟨2026, 3, 2⟩).1 == (⟨2027, 7, 2⟩ : Date).toDays

/-! ## Bidding zone review (Arts. 32 to 34) -/

#guard !Launcher.single.specifiesArea && Launcher.memberStates.specifiesArea
#guard !singleLaunchAdmissible true false true true
#guard singleLaunchAdmissible false false true true
#guard workshopRequired false && !workshopRequired true
-- Launched on 15 January 2026: joint proposal by Thursday 15 April 2027; agreement within six
-- months of receipt on that day, by Friday 15 October 2027.
#guard jointProposalDeadline [] ⟨2026, 1, 15⟩ == (⟨2027, 4, 15⟩ : Date).toDays
#guard zoneAgreementDeadline [] ⟨2027, 4, 15⟩ == (⟨2027, 10, 15⟩ : Date).toDays
#guard methodologyAmendmentDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 6, 2⟩ : Date).toDays
#guard scenarioYears 2026 == (2027, 2036)
#guard nextAssessmentYear 2024 == 2027
#guard technicalReportYears ⟨2026, 6, 1⟩ == [2023, 2024, 2025]
#guard technicalReportDeadline [] ⟨2026, 6, 1⟩ == (⟨2027, 3, 1⟩ : Date).toDays

/-! ## Single day-ahead coupling (Arts. 37 to 50) -/

#guard daGateClosure == -720 && capacityPublication == -780 && scheduledExchangeInfoLimit == -510
#guard daGateOpeningOk (-780) && !daGateOpeningOk (-779)
#guard orderInTime (-721) && !orderInTime (-720)
#guard lateCapacityNoticeRequired (-770) && !lateCapacityNoticeRequired (-790)
#guard lateCapacityInTime (-750) && !lateCapacityInTime (-749)
-- Art. 42: 50 EUR/MWh in the exporting zone, 80 EUR/MWh in the importing zone, 100 MWh.
#guard daCapacityPrice 5000 8000 == 3000
#guard congestionIncome 100 5000 8000 == 300000
#guard chargeLawful 3000 5000 8000 && !chargeLawful 3100 5000 8000
#guard fallbackApplies 10 5 && !fallbackApplies 5 5
#guard algorithmProposalDeadline [] ⟨2026, 3, 2⟩ true == (⟨2026, 8, 3⟩ : Date).toDays
#guard reviewDeadline [] ⟨2026, 3, 2⟩ == (⟨2028, 3, 2⟩ : Date).toDays
#guard multiNemoDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 7, 2⟩ : Date).toDays

/-! ## Single intraday coupling (Arts. 51 to 64) -/

-- Gate opening at 15:00 day-ahead (-540): capacity due by 14:45.
#guard idCapacityInTime (-555) (-540) && !idCapacityInTime (-554) (-540)
-- Market time unit starting at 11:00 (660): gate closure at 10:00 is allowed, 09:50 is not.
#guard idGateClosureOk 600 660 && !idGateClosureOk 590 660 && !idGateClosureOk 670 660
#guard idTradingOpen 0 (-540) 600 && !idTradingOpen 600 (-540) 600
-- Art. 59(3) with Art. 8(1) of Regulation 2019/943: 60 minutes ahead was lawful in 2025, not in
-- February 2026 without a derogation (counterexample to reading Art. 59(3) alone), and lawful
-- with a derogation running until 31 December 2028; 75 minutes never.
#guard idGateClosureLawful ⟨2025, 6, 1⟩ 60 .none
#guard idGateClosureWithinHour 60 && !idGateClosureLawful ⟨2026, 2, 1⟩ 60 .none
#guard idGateClosureLawful ⟨2026, 2, 1⟩ 60 (.first ⟨2028, 12, 31⟩)
#guard !idGateClosureLawful ⟨2026, 2, 1⟩ 75 (.first ⟨2028, 12, 31⟩)
#guard auctionPauseOk 10 12 && !auctionPauseOk 11 12 && !auctionPauseOk 8 7
#guard publicationPeriodOk 5 && !publicationPeriodOk 4
#guard ranksBefore ⟨5000, 10⟩ ⟨4000, 1⟩ && ranksBefore ⟨5000, 10⟩ ⟨5000, 11⟩
#guard !ranksBefore ⟨5000, 11⟩ ⟨5000, 10⟩

/-! ## Clearing, settlement and congestion income (Arts. 68 and 73) -/

#guard balanced [500, -300, -200] && !balanced [500, -300]
-- Settlement on Monday 2 March 2026: transfer by 16 March, distribution by 23 March.
#guard transferDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard distributionDeadline [] ⟨2026, 3, 16⟩ == (⟨2026, 3, 23⟩ : Date).toDays

/-! ## Firmness (Arts. 69 to 72) -/

-- A firmness deadline at 11:00 day-ahead (60 minutes before gate closure) is lawful; 11:31 is not.
#guard firmnessDeadlineLawful (-780) && firmnessDeadlineLawful (-750) && !firmnessDeadlineLawful (-749)
#guard daCapacityFirm (-780) false 0 (-780) && !daCapacityFirm (-780) false 0 (-781)
-- Art. 46(2) case: capacity submitted at 11:20 is firm from 11:20.
#guard daCapacityFirm (-780) true (-760) (-760) && !daCapacityFirm (-780) true (-760) (-761)
#guard mayAdjust (-780) (-790) true && !mayAdjust (-780) (-700) true && mayAdjust (-780) (-700) false
#guard idCapacityFirm true
#guard !curtailmentAllowed (some .emergency) true && curtailmentAllowed (some .forceMajeure) false
#guard !curtailmentAllowed none false
#guard remedy .implicit .emergency true == .ccpNeutral
#guard remedy .explicit .emergency true == .priceDifference
#guard remedy .explicit .emergency false == .reimbursePrice
#guard remedy .explicit .forceMajeure true == .reimbursePrice
-- 50 MWh curtailed, capacity bought at 10 EUR/MWh, zone prices 40 and 90 EUR/MWh.
#guard compensation .priceDifference 50 1000 4000 9000 == 250000
#guard compensation .reimbursePrice 50 1000 4000 9000 == 50000
#guard compensation .ccpNeutral 50 1000 4000 9000 == 0

/-! ## Cost recovery (Arts. 75 to 80) -/

#guard recoverable true true true && !recoverable true false true
#guard costInformationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 6, 2⟩ : Date).toDays
#guard contributionProposalDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 5, 4⟩ : Date).toDays
#guard nemoRecoverable 1000 300 true == 700 && nemoRecoverable 1000 300 false == 0
#guard bearer .merging == .allTsos && bearer .calculators == .regionTsos
#guard bearer .firmness == .relevantTsos && bearer .coupling == .nemos
-- Art. 80(3): common costs of EUR 8 million.
#guard equalPot 800000000 == 100000000 && consumptionPot 800000000 == 500000000
#guard nemoPot 800000000 == 200000000
-- A country with 50 TWh of 2 500 TWh among 27 participating countries.
#guard countryShare 800000000 27 50 2500 == 13703703
#guard nemoShare 800000000 16 == 12500000
-- Odd amount: the pots still sum to the total.
#guard equalPot 1000003 + consumptionPot 1000003 + nemoPot 1000003 == 1000003

/-! ## Delegation (Art. 81) -/

#guard delegationLawful true true true && !delegationLawful true true false

end EuLaw.Energy.CACMTests
