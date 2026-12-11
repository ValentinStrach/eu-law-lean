import EuLawLean.Aviation.AirServices

/-!
# Regulation (EC) No 1008/2008: concrete cases

Carriers, routes and figures are hypothetical but realistic. Amounts in euro cents.
-/

namespace EuLaw.Aviation.AirServices.Tests

open EuLaw.Time
open EuLaw.Aviation.AirServices

-- Art. 3: licence requirement and the Art. 3(3) exemptions.
#guard licenceRequired true true .ordinary
#guard !licenceRequired true true .localFlight
#guard !licenceRequired true true .nonPowerOrUltralight
#guard !licenceRequired true false .ordinary

-- Art. 5(3), Assumption 1: a 9 t turboprop with 30 seats is small only on the disjunctive reading.
def turboprop : Aircraft := { mtomKg := 9000, seats := 30 }
#guard turboprop.small
#guard !turboprop.smallBoth
def a320 : Aircraft := { mtomKg := 78000, seats := 180 }
#guard !a320.small

-- Art. 5(1): a start-up whose cash turns negative in month 20 fails the 24-month test.
def startUp : FinancialCase :=
  { fleet := [a320, a320], scheduled := true, turnover := 0, netCapital := 0,
    cashPlan := List.replicate 19 (500000000 : Int) ++ [-1000000] ++ List.replicate 10 (100 : Int),
    threeMonthCosts := 3000000000, resourcesWithoutIncome := 3500000000, businessPlanYears := 3,
    infoRequired := false, authorityAppliesFullTest := false }
#guard !startUp.meets24Months
#guard startUp.meets3Months
#guard !startUp.meetsConditions

-- The same start-up with a positive cash plan over 24 months passes.
def startUpOk : FinancialCase := { startUp with cashPlan := List.replicate 36 (200000000 : Int) }
#guard startUpOk.meetsConditions

-- Art. 5(1)(b): resources without income below three months of costs fail.
def startUpThin : FinancialCase := { startUpOk with resourcesWithoutIncome := 2999999999 }
#guard !startUpThin.meetsConditions

-- Art. 5(2): a business plan of two years is not enough.
def startUpShortPlan : FinancialCase := { startUpOk with businessPlanYears := 2 }
#guard !startUpShortPlan.meetsConditions

-- Art. 5(3): an air taxi with small aircraft and EUR 120 000 of net capital qualifies.
def airTaxi : FinancialCase :=
  { fleet := [turboprop], scheduled := false, turnover := 150000000, netCapital := 12000000,
    cashPlan := [], threeMonthCosts := 0, resourcesWithoutIncome := 0, businessPlanYears := 0,
    infoRequired := false, authorityAppliesFullTest := false }
#guard airTaxi.smallRegime
#guard airTaxi.meetsConditions
-- EUR 99 999.99 of net capital is not enough.
def airTaxiPoor : FinancialCase := { airTaxi with netCapital := 9999999 }
#guard !airTaxiPoor.meetsConditions
-- The authority cannot opt for the full test below EUR 3 million and without scheduled services.
def airTaxiOpted : FinancialCase := { airTaxi with authorityAppliesFullTest := true }
#guard airTaxiOpted.smallRegime
-- With turnover above EUR 3 million it can, and then the full test applies.
def airTaxiBig : FinancialCase := { airTaxiOpted with turnover := 300000001 }
#guard !airTaxiBig.smallRegime
#guard !airTaxiBig.meetsConditions

-- Art. 4(f): 50 % EU ownership fails, 50.01 % passes, a third-country agreement overrides.
#guard witnessApplicant.entitled
def halfOwned : Applicant := { witnessApplicant with euOwnership := 5000 }
#guard !halfOwned.entitled
def justOver : Applicant := { witnessApplicant with euOwnership := 5001 }
#guard justOver.entitled
def swissOwned : Applicant := { witnessApplicant with euOwnership := 0, thirdCountryAgreement := true }
#guard swissOwned.entitled
-- Majority ownership without effective control fails.
def noControl : Applicant := { witnessApplicant with euOwnership := 9000, euEffectiveControl := false }
#guard !noControl.entitled
-- Art. 11: missing mail insurance fails.
def noMailCover : Applicant := { witnessApplicant with insuredMail := false }
#guard !noMailCover.entitled

-- Art. 7(3): documents issued 1 March 2026 may be presented on 1 June, not on 2 June.
#guard reputeDocumentFresh ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
#guard !reputeDocumentFresh ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩

-- Art. 8: review, resubmission, accounts, shareholdings.
#guard firstReviewDate ⟨2025, 4, 15⟩ == ⟨2027, 4, 15⟩
#guard mustResubmit ⟨2026, 1, 10⟩ false none ⟨2026, 7, 11⟩
#guard !mustResubmit ⟨2026, 1, 10⟩ false none ⟨2026, 7, 10⟩
#guard mustResubmit ⟨2020, 1, 10⟩ true (some ⟨2026, 2, 1⟩) ⟨2026, 8, 2⟩
#guard !mustResubmit ⟨2020, 1, 10⟩ true (some ⟨2026, 2, 1⟩) ⟨2026, 8, 1⟩
#guard auditedAccountsDeadline [] ⟨2025, 12, 31⟩ == ⟨2026, 6, 30⟩
#guard shareholdingNotifiable 1000
#guard !shareholdingNotifiable 999
-- 3 January 2027 is a Sunday: Art. 3(4) of Reg. 1182/71 moves the end to Monday.
#guard shareholdingNotificationDeadline [] ⟨2026, 12, 20⟩ == ⟨2027, 1, 4⟩
#guard revisedPlanDecisionDeadline [] ⟨2026, 9, 1⟩ == ⟨2026, 12, 1⟩
#guard !art8Para4to6Apply [turboprop] false 100000000 true
#guard art8Para4to6Apply [turboprop] true 100000000 true
#guard art8Para4to6Apply [a320] false 0 false

-- Art. 9: a carrier unable to meet 12 months of obligations, safe and restructurable.
def struggling : Review :=
  { canMeet12Months := false, safetyAtRisk := false, realisticReconstruction := true,
    aocSuspendedOrWithdrawn := false, falseInformation := false, accountsOverdue := false,
    goodReputeLost := false, assessedOn := ⟨2026, 11, 2⟩ }
#guard permitted struggling .suspendOrRevoke
#guard permitted struggling .temporaryLicence
#guard !permitted struggling .covidDeferral
#guard !permitted struggling .maintain
-- Art. 9(1a): the same assessment in June 2020 allowed the COVID-19 deferral.
def struggling2020 : Review := { struggling with assessedOn := ⟨2020, 6, 15⟩ }
#guard permitted struggling2020 .covidDeferral
-- Safety at risk: no temporary licence.
def atRisk2026 : Review := { struggling with safetyAtRisk := true }
#guard !permitted atRisk2026 .temporaryLicence
-- Art. 9(5): AOC withdrawn from a solvent carrier: only suspension or revocation.
def aocLost : Review := { struggling with canMeet12Months := true, aocSuspendedOrWithdrawn := true }
#guard permitted aocLost .suspendOrRevoke
#guard !permitted aocLost .maintain
#guard temporaryLicenceMaxMonths == 12
#guard financialReviewDeadline [] ⟨2026, 3, 31⟩ == ⟨2026, 6, 30⟩
#guard accountsRequestDeadline [] ⟨2026, 7, 15⟩ == ⟨2026, 8, 17⟩
#guard applicationDecisionDeadline [] ⟨2026, 2, 1⟩ == ⟨2026, 5, 1⟩
-- With 1 May 2026 as a public holiday the decision is due on Monday 4 May.
#guard applicationDecisionDeadline [⟨2026, 5, 1⟩] ⟨2026, 2, 1⟩ == ⟨2026, 5, 4⟩

-- Art. 13: wet lease of a third-country aircraft for exceptional needs.
def exceptional : WetLease :=
  { thirdCountryRegistered := true, safetyEquivalent := true, agreementException := false,
    ground := .exceptionalNeeds, euAlternativeReasonable := false, periods := [7, 7],
    strictlyNecessary := 0, endangersSafety := false }
#guard exceptional.mayApprove
def exceptionalThird : WetLease := { exceptional with periods := [7, 7, 3] }
#guard !exceptionalThird.mayApprove
def exceptionalLong : WetLease := { exceptional with periods := [8] }
#guard !exceptionalLong.mayApprove
-- The M2 carve-out: under an international wet-lease agreement the limits do not apply.
def underAgreement : WetLease := { exceptionalThird with agreementException := true }
#guard underAgreement.mayApprove
-- Safety equivalence is always required.
def noSafetyLease : WetLease := { underAgreement with safetyEquivalent := false }
#guard !noSafetyLease.mayApprove
-- Seasonal lease: renewable without limit, unless EU-registered aircraft are a reasonable option.
#guard seasonalLease.mayApprove
def seasonalAvoidable : WetLease := { seasonalLease with euAlternativeReasonable := true }
#guard !seasonalAvoidable.mayApprove
-- Operational difficulties: limited to the duration strictly necessary.
def grounded : WetLease :=
  { exceptional with ground := .operationalDifficulties, periods := [3], strictlyNecessary := 2 }
#guard !grounded.mayApprove
def groundedOk : WetLease := { grounded with periods := [2] }
#guard groundedOk.mayApprove
#guard mayRefuseForReciprocity false

-- Art. 15: intra-Community services.
#guard mayOperateIntraEU true false false
#guard !mayOperateIntraEU true true false
#guard mayOperateIntraEU true true true
#guard !memberStateMayRequirePermit

-- Art. 16: an island route.
def islandRoute : PSORoute :=
  { kind := .peripheralOrDevelopment, vital := true, necessary := true, outermostRegion := false,
    expectedPassengers := 8000 }
#guard islandRoute.mayImpose
#guard islandRoute.nationalNoticeAllowed
#guard islandRoute.exclusiveAccessAllowed false 48
#guard !islandRoute.exclusiveAccessAllowed false 49
#guard !islandRoute.exclusiveAccessAllowed true 12
def outermostRoute : PSORoute := { islandRoute with outermostRegion := true, expectedPassengers := 250000 }
#guard outermostRoute.exclusiveAccessAllowed false 60
#guard !outermostRoute.exclusiveAccessAllowed false 61
#guard !outermostRoute.nationalNoticeAllowed
def commercialRoute : PSORoute := { islandRoute with kind := .other }
#guard !commercialRoute.mayImpose
#guard psoEntryIntoForceValid ⟨2026, 4, 1⟩ ⟨2026, 10, 25⟩
#guard !psoEntryIntoForceValid ⟨2026, 4, 1⟩ ⟨2026, 3, 29⟩
#guard psoExpired 12
#guard !psoExpired 11
#guard emergencyCarrierAllowed [7]
#guard !emergencyCarrierAllowed [8]
#guard !emergencyCarrierAllowed [4, 3]

-- Art. 17: tender deadlines and compensation.
#guard tenderDeadlineValid ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩
#guard !tenderDeadlineValid ⟨2026, 3, 15⟩ ⟨2026, 5, 14⟩
#guard renewalPublicationValid ⟨2026, 4, 1⟩ ⟨2026, 10, 1⟩
#guard !renewalPublicationValid ⟨2026, 4, 2⟩ ⟨2026, 10, 1⟩
-- Costs EUR 5 million, revenue EUR 3.5 million, profit EUR 0.2 million: cap EUR 1.7 million.
#guard compensationAllowed 170000000 500000000 350000000 20000000
#guard !compensationAllowed 170000001 500000000 350000000 20000000
#guard tenderDocumentsDeadline [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩
#guard psoJustificationDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 3, 16⟩
#guard psoReviewDecisionDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩

-- Art. 19(2): a city with two airports.
def twoAirports : AirportSystem :=
  { sameCityOrConurbation := true, accessMinutes := 75, publicTransport := true, servicesOffered := true }
#guard twoAirports.distributionAllowed
def farAirport : AirportSystem := { twoAirports with accessMinutes := 95 }
#guard !farAirport.distributionAllowed
#guard distributionDecisionDeadline [] ⟨2026, 2, 1⟩ == ⟨2026, 8, 3⟩

-- Art. 20: environmental measures.
#guard environmentalMeasureValid ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ 36
#guard !environmentalMeasureValid ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ 37
#guard !environmentalMeasureValid ⟨2026, 1, 2⟩ ⟨2026, 4, 1⟩ 12
#guard environmentalContestDeadline [] ⟨2026, 1, 2⟩ == ⟨2026, 2, 2⟩

-- Art. 21: a volcanic ash closure of 10 days, prolonged twice with agreement.
def ashCloud : EmergencyMeasure := { initialDays := 10, prolongations := [(14, true), (7, true)] }
#guard ashCloud.lawful
#guard ashCloud.totalDays == 31
def ashNoAgreement : EmergencyMeasure := { ashCloud with prolongations := [(14, false)] }
#guard !ashNoAgreement.lawful
def ashLongFirst : EmergencyMeasure := { ashCloud with initialDays := 15 }
#guard !ashLongFirst.lawful
#guard longEmergency.totalDays == 112
-- Art. 21a: COVID-19 measures in 2020 needed no agreement; from 2021 they did.
#guard !commissionAgreementNeeded true ⟨2020, 4, 1⟩
#guard commissionAgreementNeeded true ⟨2021, 1, 1⟩
#guard commissionAgreementNeeded false ⟨2020, 4, 1⟩

-- Art. 22: pricing freedom (C-487/12; C-290/16).
#guard precludedByPricingFreedom .freeCheckedBaggage
#guard !precludedByPricingFreedom .unfairTermsReview
#guard !precludedByPricingFreedom .psoPricingStandard

-- Art. 23: a fare of EUR 49.99 with tax EUR 12.00, airport charge EUR 8.50, and an unforeseeable
-- surcharge of EUR 3.00 that is not part of the final price at publication.
def items : List PriceItem :=
  [{ kind := .tax, amount := 1200, unavoidable := true, foreseeable := true },
   { kind := .airportCharge, amount := 850, unavoidable := true, foreseeable := true },
   { kind := .otherCharge, amount := 300, unavoidable := true, foreseeable := false }]
def goodOffer : Offer :=
  { fare := 4999, items := items, shownFare := 4999, shownFinal := some 7049, itemised := true }
#guard goodOffer.finalPrice == 7049
#guard goodOffer.compliant
-- Showing only the fare.
def fareOnly : Offer := { goodOffer with shownFinal := none }
#guard !fareOnly.compliant
-- C-290/16: folding the airport charge into the displayed fare.
def folded : Offer := { goodOffer with shownFare := 5849 }
#guard !folded.compliant
-- C-487/12: checked baggage of EUR 25 as an optional supplement, opt-in.
def baggage : Supplement := { amount := 2500, shownAtStart := true, preselected := false }
def screen : Display :=
  { fromMemberState := true, offers := [goodOffer, goodOffer], supplements := [baggage],
    discriminates := false }
#guard screen.compliant
-- C-573/13: one fare in the list without its final price.
def screenPartial : Display := { screen with offers := [goodOffer, fareOnly] }
#guard !screenPartial.compliant
-- Pre-ticked baggage.
def screenPreticked : Display := { screen with supplements := [{ baggage with preselected := true }] }
#guard !screenPreticked.compliant
-- Art. 23(2): residence-based fares.
def screenResidence : Display := { screen with discriminates := true }
#guard !screenResidence.compliant
-- Services from a third-country airport are outside Art. 23(1).
def screenAbroad : Display := { screenPartial with fromMemberState := false }
#guard screenAbroad.compliant

-- Art. 24a: groundhandling derogations.
#guard groundhandlingProlongationAllowed ⟨2021, 6, 30⟩ ⟨2022, 12, 31⟩
#guard !groundhandlingProlongationAllowed ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩
#guard directGroundhandlingEnd ⟨2020, 4, 1⟩ == some ⟨2021, 12, 31⟩
#guard directGroundhandlingEnd ⟨2021, 10, 1⟩ == some ⟨2022, 4, 1⟩
#guard directGroundhandlingEnd ⟨2022, 1, 1⟩ == none

-- Arts. 25a, 27 and 28.
#guard delegationEnd == ⟨2021, 5, 28⟩
#guard repealed.length == 3
#guard inForce == ⟨2008, 11, 1⟩

end EuLaw.Aviation.AirServices.Tests
