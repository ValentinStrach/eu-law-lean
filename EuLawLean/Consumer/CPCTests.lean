import EuLawLean.Consumer.CPC
import EuLawLean.Consumer.Dir2011_83
import EuLawLean.Consumer.Dir2019_771
import EuLawLean.Consumer.UnfairCommercialPractices

/-!
# CPC Regulation (EU) 2017/2394: tests

Realistic cross-border cases run through `EuLaw.Consumer.CPC`: the Art. 3 definitions with the
Council population figures for 2026, the Annex linked to the Consumer modules (refused
withdrawals under Directive 2011/83, refused remedies under Directive 2019/771, fines under
Directives 93/13 and 2005/29), the Art. 11 and 12 deadlines under Regulation 1182/71, refusals,
coordinated actions and the database storage limit.
-/

namespace EuLaw.Consumer.CPCTests

open EuLaw.Time EuLaw.Consumer.CPC
open EuLaw.Institutions (MemberState allStates population2026 unionPop)
open EuLaw.Institutions.MemberState

/-- Test helper: the set of the Member States of a list. -/
def inList (l : List MemberState) : StateSet := fun s => decide (s ∈ l)

/-- Test helper: the `n` most populous Member States in 2026 (`allStates` is in that order). -/
def largest (n : Nat) : List MemberState := allStates.take n

/-- Test helper: the `n` least populous Member States in 2026. -/
def smallest (n : Nat) : List MemberState := allStates.drop (27 - n)

/-! ## Dates (Arts. 37, 40, 41, 42) -/

#guard entryIntoForce == ⟨2018, 1, 16⟩
#guard !applies ⟨2020, 1, 16⟩
#guard applies ⟨2020, 1, 17⟩
#guard regimeAt ⟨2019, 6, 1⟩ == .reg2006_2004
#guard regimeAt ⟨2026, 12, 11⟩ == .reg2017_2394
#guard prioritiesDue 0 == ⟨2020, 1, 17⟩
#guard prioritiesDue 4 == ⟨2028, 1, 17⟩
#guard reportDue == ⟨2023, 1, 17⟩

/-! ## Annex -/

#guard annexActs.length == 29
#guard (annexActs.map AnnexAct.point) == [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 23, 24, 25, 26, 27, 28, 29, 30]
#guard !(annexActs.map AnnexAct.point).contains 22 && deletedPoints == [22]
#guard (annexActs.filter (fun a => a.insertedBy.isSome)).length == 5
#guard (annexActs.filter (fun a => a.module.isSome)).length == 21
#guard AnnexAct.consumerRights.module == some "Consumer/Dir2011_83"
#guard AnnexAct.saleOfGoods.module == some "Consumer/Dir2019_771"
#guard AnnexAct.unfairTerms.module == some "Consumer/UnfairTerms"
#guard AnnexAct.ePrivacy.restrictedTo == some "Article 13"
#guard AnnexAct.distanceFinancial.module == none
-- Art. 2(10) and Art. 23(3): mortgage credit and payment accounts.
#guard !mutualAssistanceApplies .mortgageCredit && !mutualAssistanceApplies .paymentAccounts
#guard mutualAssistanceApplies .consumerRights
#guard ebaObserver .paymentAccounts && !ebaObserver .airPassengers
#guard (annexActs.filter AnnexAct.art21FloorModelled).length == 2

/-! ## Art. 3: definitions -/

-- An airline established in Ireland displays misleading prices to consumers in Germany and
-- France: intra-Union and widespread under Art. 3(3)(a).
/-- Misleading air fares by an Irish airline harming German and French consumers. -/
def airline : Conduct :=
  { act := .airServices, trader := 1, practice := 10, interest := 100, start := 0, stop := 365,
    anchors := [ireland], harmed := inList [germany, france] }

#guard intraUnion airline
#guard widespreadA airline
#guard widespread (.single airline)
#guard !unionDimension population2026 (.single airline)
#guard covered population2026 (.single airline)

-- A German retailer selling only to German consumers from Germany: purely domestic.
/-- A domestic German practice. -/
def domestic : Conduct :=
  { act := .consumerRights, trader := 2, practice := 20, interest := 200, start := 0, stop := 30,
    anchors := [germany], harmed := inList [germany] }

#guard !intraUnion domestic
#guard !covered population2026 (.single domestic)

-- A German web shop harming Austrian consumers only: intra-Union, not widespread.
/-- A German web shop selling to Austria. -/
def webShop : Conduct := { domestic with harmed := inList [austria] }

#guard intraUnion webShop
#guard !widespreadA webShop

-- Assumption 1: the anchors are alternatives. Established in Ireland, acting from Germany,
-- harming German and Irish consumers only: for the anchor Ireland only Germany is "other", for
-- the anchor Germany only Ireland, so intra-Union but not widespread.
/-- An Irish trader operating from Germany for German and Irish consumers. -/
def twoAnchors : Conduct :=
  { airline with anchors := [ireland, germany], harmed := inList [ireland, germany] }

#guard intraUnion twoAnchors
#guard !widespreadA twoAnchors

-- Art. 3(3)(b): three domestic subsidiaries of one group trader use the same unlawful practice
-- concurrently in France, Italy and Spain; no act is intra-Union, yet the pattern is widespread.
/-- The French act of the pattern. -/
def frAct : Conduct :=
  { act := .unfairCommercialPractices, trader := 7, practice := 70, interest := 700, start := 10,
    stop := 100, anchors := [france], harmed := inList [france] }

/-- The Italian act of the pattern. -/
def itAct : Conduct := { frAct with start := 20, stop := 120, anchors := [italy], harmed := inList [italy] }

/-- The Spanish act of the pattern. -/
def esAct : Conduct := { frAct with start := 50, stop := 90, anchors := [spain], harmed := inList [spain] }

#guard widespreadB [frAct, itAct, esAct]
#guard !intraUnionCase (.pattern [frAct, itAct, esAct])
#guard covered population2026 (.pattern [frAct, itAct, esAct])
-- Only two Member States: not widespread.
#guard !widespreadB [frAct, itAct]
-- Not concurrent: the Spanish act starts after the French one ended.
#guard !widespreadB [frAct, itAct, { esAct with start := 101, stop := 130 }]
-- Another practice: no common features.
#guard !widespreadB [frAct, itAct, { esAct with practice := 71 }]
-- Another trader: no common features.
#guard !widespreadB [frAct, itAct, { esAct with trader := 8 }]

/-! ## Art. 3(4): Union dimension with the 2026 population figures -/

#guard unionPop population2026 == 452162974
-- Two-thirds of the Union population is 301 441 982.67, so 301 441 983 people are needed.
#guard 3 * 301441983 ≥ 2 * unionPop population2026 && 3 * 301441982 < 2 * unionPop population2026
-- The 18 most populous Member States (432 358 972 people): Union dimension.
#guard popOf population2026 (inList (largest 18)) == 432358972
#guard twoThirds population2026 (inList (largest 18))
-- The 17 most populous: enough people but too few Member States.
#guard !twoThirds population2026 (inList (largest 17))
-- The 6 most populous already hold 317 378 616 people, yet fail the count.
#guard 3 * popOf population2026 (inList (largest 6)) ≥ 2 * unionPop population2026
#guard !twoThirds population2026 (inList (largest 6))
-- The 18 least populous (93 772 053 people): enough Member States, too few people.
#guard popOf population2026 (inList (smallest 18)) == 93772053
#guard 3 * stateCount (inList (smallest 18)) ≥ 2 * 27
#guard !twoThirds population2026 (inList (smallest 18))
-- Without Germany, the 18 most populous others still qualify (354 296 950 people).
#guard twoThirds population2026 (inList ((allStates.erase germany).take 18))
-- Without both Germany and France, even the 18 most populous others (289 535 357 people) fail:
-- no infringement sparing both can have a Union dimension in 2026.
#guard popOf population2026 (inList (((allStates.erase germany).erase france).take 18)) == 289535357
#guard !twoThirds population2026 (inList (((allStates.erase germany).erase france).take 18))

/-- A subscription trap of a Dutch platform harming consumers in the 18 most populous States. -/
def platform : Conduct :=
  { airline with act := .unfairCommercialPractices, anchors := [netherlands], harmed := inList (largest 18) }

#guard unionDimension population2026 (.single platform)
-- The same practice in the 18 least populous Member States: widespread, no Union dimension.
#guard widespread (.single { platform with harmed := inList (smallest 18) })
#guard !unionDimension population2026 (.single { platform with harmed := inList (smallest 18) })
-- Art. 2(1): a ceased infringement is still in scope.
#guard inScope population2026 ⟨.single platform, true⟩

/-! ## Annex acts: reuse of the Consumer modules -/

-- Annex, point 20: a web shop refusing a withdrawal sent on 2 January 2026 for a coat delivered
-- on 19 December 2025 infringes Directive 2011/83, which the consumer could still exercise.
#guard Dir2011_83.canWithdraw Dir2011_83.christmas2025 Dir2011_83.coat ⟨2026, 1, 2⟩
#guard AnnexAct.consumerRights.point == 20

-- Annex, point 3: a seller refusing remedies for a defect appearing 18 months after delivery
-- infringes Directive 2019/771 (two-year liability).
/-- A sale delivered on 10 January 2025. -/
def sale : Dir2019_771.Contract := { concludedOn := ⟨2025, 1, 10⟩, deliveredOn := ⟨2025, 1, 10⟩ }

#guard Dir2019_771.sellerLiable Dir2019_771.directiveMinimum sale ⟨2026, 7, 10⟩
#guard AnnexAct.saleOfGoods.point == 3

-- Penalties: EUR 30 million turnover in the Member States concerned.
#guard UnfairTerms.minimumMaximum (fineCase .coordinatedAction (some 30000000)) == some 1200000
#guard UnfairTerms.minimumMaximum (fineCase .coordinatedAction none) == some 2000000
#guard UnfairTerms.minimumMaximum (fineCase .mutualAssistance (some 30000000)) == none
#guard UnfairCommercialPractices.compliantMaximumFine (fineCase .coordinatedAction (some 30000000)) 1200000
#guard !UnfairCommercialPractices.compliantMaximumFine (fineCase .coordinatedAction (some 30000000)) 1000000
#guard penaltyBasis true == .regulation && penaltyBasis false == .nationalLawOnly

/-! ## Art. 9: minimum powers -/

/-- A Member State with an investigating authority and an enforcing authority. -/
def investigator : List Power := allPowers.filter Power.investigation

/-- The enforcing authority: every other power. -/
def enforcer : List Power := allPowers.filter (fun p => !p.investigation)

#guard complies [investigator, enforcer]
#guard !complies [investigator]
#guard !complies [investigator, enforcer.erase .publication]
#guard (allPowers.filter Power.investigation).length == 4
#guard (allPowers.filter Power.enforcement).length == 8
#guard onlineMeasureAvailable true true && !onlineMeasureAvailable false true

/-! ## Arts. 11 to 14: mutual assistance -/

-- Request received on Thursday 5 March 2026: 30 days end on Saturday 4 April, so Monday
-- 6 April; with Easter Monday as a holiday, Tuesday 7 April.
#guard Date.ofDays (informationDeadline [] ⟨2026, 3, 5⟩ none) == ⟨2026, 4, 6⟩
#guard Date.ofDays (informationDeadline [⟨2026, 4, 6⟩] ⟨2026, 3, 5⟩ none) == ⟨2026, 4, 7⟩
-- Agreed period of 45 days.
#guard Date.ofDays (informationDeadline [] ⟨2026, 3, 5⟩ (some 45)) == ⟨2026, 4, 20⟩
-- Enforcement: 6 months end on Saturday 5 September, so Monday 7 September 2026.
#guard Date.ofDays (enforcementDeadline [] ⟨2026, 3, 5⟩ none) == ⟨2026, 9, 7⟩
-- With a reasoned extension to 9 months: Saturday 5 December, so Monday 7 December 2026.
#guard Date.ofDays (enforcementDeadline [] ⟨2026, 3, 5⟩ (some (.months 9))) == ⟨2026, 12, 7⟩

/-- Proceedings pending only in the applicant's Member State. -/
def applicantOnly : ParallelProceedings := ⟨false, true⟩

/-- Commitments accepted with a time limit of 30 June 2026, not implemented. -/
def pending : Commitments := ⟨true, ⟨2026, 6, 30⟩, false⟩

#guard mayRefuseInformation applicantOnly [.parallelProceedings]
#guard !mayRefuseEnforcement applicantOnly pending ⟨2026, 6, 1⟩ [.judicial]
#guard mayRefuseEnforcement applicantOnly pending ⟨2026, 6, 1⟩ [.commitmentsPending]
#guard !mayRefuseEnforcement applicantOnly pending ⟨2026, 7, 15⟩ [.commitmentsPending]
#guard failedToImplement pending ⟨2026, 7, 15⟩
#guard mayRefuseEnforcement applicantOnly pending ⟨2026, 7, 15⟩ [.commitmentsPending, .noInfringement]
#guard applicantLiableForCosts true true && !applicantLiableForCosts false true

/-! ## Chapter IV: coordinated actions -/

#guard consensus [true, true, true] && !consensus [true, false, true]
#guard coordinator .byAuthorities (some france) == .authority france
#guard coordinator .byAuthorities none == .commission
#guard coordinator .afterCommissionNotice (some france) == .commission
#guard communicatesCommonPosition (.authority france) none == .authority france
-- Commission notification on Friday 30 January 2026: 1 month ends Saturday 28 February, so
-- Monday 2 March 2026.
#guard Date.ofDays (resultsDeadline [] ⟨2026, 1, 30⟩) == ⟨2026, 3, 2⟩
#guard mayDecline false false [.notOccurred]
#guard !mayDecline true false [.commitmentsImplemented]
#guard mayDecline true true [.commitmentsImplemented]
#guard mustJoin true false false [] && !mustJoin true false false [.negligibleImpact]
#guard acceptCommitments true true && !acceptCommitments true false
#guard ({ noCommitmentsInTime := true } : Art21Facts).listed && !(({} : Art21Facts).listed)
#guard closes [france, italy, spain] (inList [france, italy, spain]) false
#guard !closes [france, italy, spain] (inList [france, italy]) false
#guard mustAlert true true true && !boundByExternalAlert

/-! ## Art. 35(3): storage limit -/

#guard Date.ofDays (retentionEnd (.closed ⟨2026, 12, 11⟩)) == ⟨2031, 12, 11⟩
#guard mayStore (.closed ⟨2026, 12, 11⟩) ⟨2031, 12, 11⟩
#guard !mayStore (.closed ⟨2026, 12, 11⟩) ⟨2031, 12, 12⟩
#guard Date.ofDays (retentionEnd (.entered ⟨2024, 2, 29⟩)) == ⟨2029, 2, 28⟩

end EuLaw.Consumer.CPCTests
