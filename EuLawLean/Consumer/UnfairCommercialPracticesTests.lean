import EuLawLean.Consumer.UnfairCommercialPractices

/-!
# Unfair Commercial Practices Directive: tests

Realistic practices, and the facts of Ving Sverige (C-122/10), CHS Tour Services (C-435/11) and
VTB-VAB (C-261/07), run through `EuLaw.Consumer.UnfairCommercialPractices`. Evaluative findings
(deception, effect on the transactional decision, diligence) are stated as assumptions of each
test.
-/

namespace EuLaw.Consumer.UnfairCommercialPracticesTests

open EuLaw.Time EuLaw.Consumer.UnfairCommercialPractices

/-! ## Versions and dates (Arts. 19 and 20, Directives 2019/2161 and 2024/825) -/

#guard !applies ⟨2007, 12, 11⟩
#guard applies ⟨2007, 12, 12⟩
#guard versionAt ⟨2022, 5, 27⟩ == .original
#guard versionAt ⟨2022, 5, 28⟩ == .omnibus
#guard versionAt ⟨2026, 9, 26⟩ == .omnibus
#guard versionAt ⟨2026, 9, 27⟩ == .greenTransition
#guard versionAt ⟨2026, 12, 11⟩ == .greenTransition
#guard entryIntoForce == ⟨2005, 6, 12⟩

/-- Effect that leads the consumer to a decision he would not otherwise have taken, after being
    deceived and with his ability to decide on an informed basis impaired. -/
def decisive : Effect :=
  { deceived := true, informedDecisionImpaired := true, transactionalDecision := true }

/-- Same deception, no effect on any transactional decision. -/
def harmless : Effect := { deceived := true, informedDecisionImpaired := true }

/-! ## Scope (Arts. 2 and 3) -/

/-- A practice reaching a consumer with a decisive effect and false price information. -/
def falsePrice : Practice :=
  { effectOn := fun _ => decisive,
    action := { falseInformation := true, elements := [.price] } }

#guard assess ⟨2015, 3, 2⟩ falsePrice == .unfair .misleadingAction
-- Before 12 December 2007 the national rules need not yet apply (Art. 19).
#guard assess ⟨2007, 1, 15⟩ falsePrice == .outOfScope
-- Business-to-business: a sole trader buying for his business is not a consumer (Art. 2(a)).
#guard assess ⟨2015, 3, 2⟩ { falsePrice with scope := { outsideTrade := false } } == .outOfScope
-- Art. 3(10): hallmarking of precious metal articles.
#guard assess ⟨2015, 3, 2⟩ { falsePrice with scope := { preciousMetalHallmark := true } }
  == .outOfScope
-- Art. 3(1): an after-sales practice is covered.
#guard assess ⟨2015, 3, 2⟩ { falsePrice with scope := { stage := .after } }
  == .unfair .misleadingAction

/-! ## Transactional decision: the counterexample -/

/- False price information that does not cause, and is not likely to cause, any transactional
    decision is not misleading and not unfair (Art. 6(1)). -/
#guard assess ⟨2015, 3, 2⟩ { falsePrice with effectOn := fun _ => harmless } == .notUnfair
/- The same practice, if it is a false "only today" claim listed in Annex I, point 7, is unfair
    without any assessment of its effect. -/
#guard assess ⟨2015, 3, 2⟩ { falsePrice with effectOn := fun _ => harmless, annexI := [.p7] }
  == .unfair (.annexI .p7)

/-! ## CHS Tour Services (C-435/11): false exclusivity in a travel brochure -/

/-- Brochure stating that hotels are available only through the tour operator, which was false
    although the operator had done everything to secure exclusivity (diligent). -/
def chsBrochure : Practice :=
  { effectOn := fun _ => decisive,
    action := { falseInformation := true, elements := [.mainCharacteristics] },
    contraryToDiligence := false }

#guard assess ⟨2011, 1, 13⟩ chsBrochure == .unfair .misleadingAction

/-! ## VTB-VAB (C-261/07): combined offers -/

/- Combined offers are not in Annex I: a national per se ban is precluded (Art. 4, Art. 5(5)),
    while the Art. 3(9) fields remain open. -/
#guard !perSeBanCompatible ⟨2009, 4, 23⟩ .general true
#guard perSeBanCompatible ⟨2009, 4, 23⟩ .financialServices false
-- Original Art. 3(5): stricter rules implementing minimum harmonisation directives, to 2013.
#guard perSeBanCompatible ⟨2009, 4, 23⟩ .minimumHarmonisationTransition true
#guard !perSeBanCompatible ⟨2009, 4, 23⟩ .minimumHarmonisationTransition false
#guard !perSeBanCompatible ⟨2014, 1, 1⟩ .minimumHarmonisationTransition true
-- Amended Art. 3(5): rules on unsolicited home visits, from 28 May 2022.
#guard !perSeBanCompatible ⟨2022, 5, 27⟩ .unsolicitedVisits true
#guard perSeBanCompatible ⟨2022, 5, 28⟩ .unsolicitedVisits true
-- A ban on the doorstep sales channel as such fails the conditions (recital 55, 2019/2161).
#guard !perSeBanCompatible ⟨2023, 3, 1⟩ .unsolicitedVisits false

/-- A combined offer (free fuel-station service with each purchase) that neither misleads nor
    distorts the behaviour of the average consumer. -/
def combinedOffer : Practice := { effectOn := fun _ => {} }

#guard assess ⟨2008, 4, 1⟩ combinedOffer == .notUnfair

/-! ## Ving Sverige (C-122/10): newspaper advertisement for a trip -/

/-- Newspaper advertisement: destination, dates, an entry-level price; no booking possible in the
    advertisement itself; the trader's geographical address is not given. -/
def vingAd : Communication :=
  { indicatesCharacteristics := true, indicatesPrice := true, enablesDecision := true,
    purchaseOpportunity := false }

#guard invitationToPurchase vingAd
#guard (materialItems .original vingAd).length == 3

/-- The advertisement omits the trader's address and leads consumers to book (assumed). -/
def vingPractice : Practice :=
  { effectOn := fun _ => { transactionalDecision := true },
    communication := vingAd,
    omission := { omitted := [.traderIdentityAddress] } }

#guard assess ⟨2008, 9, 15⟩ vingPractice == .unfair .misleadingOmission
-- Art. 7(3): the trader's identity and address are on the website referred to: not omitted.
#guard assess ⟨2008, 9, 15⟩ { vingPractice with omission := {} } == .notUnfair

/-! ## Online marketplaces, rankings and reviews (Art. 7(4)(f), 7(4a), 7(6)) -/

/-- An online marketplace with a search function that does not disclose the main ranking
    parameters; consumers choose the top-ranked offer (assumed). -/
def marketplace : Practice :=
  { effectOn := fun _ => { transactionalDecision := true },
    communication := { searchFunction := true },
    omission := { omitted := [.rankingParameters] } }

#guard assess ⟨2022, 5, 27⟩ marketplace == .notUnfair
#guard assess ⟨2022, 5, 28⟩ marketplace == .unfair .misleadingOmission
-- Art. 7(4a), last sentence: providers of online search engines are excluded.
#guard assess ⟨2023, 1, 10⟩ { marketplace with communication :=
  { searchFunction := true, onlineSearchEngine := true } } == .notUnfair

/-- A shop showing reviews without saying whether they are checked. -/
def reviewShop : Practice :=
  { effectOn := fun _ => { transactionalDecision := true },
    communication := { reviewsAccess := true },
    omission := { omitted := [.reviewVerification] } }

#guard assess ⟨2023, 6, 1⟩ reviewShop == .unfair .misleadingOmission
#guard assess ⟨2021, 6, 1⟩ reviewShop == .notUnfair

/-! ## Dual quality (Art. 6(2)(c)) -/

/-- A detergent marketed as identical across Member States but with a significantly different
    composition, without objective justification; consumers buy it (assumed). -/
def detergent : Practice :=
  { effectOn := fun _ => { transactionalDecision := true },
    action := { dualQuality := { marketedAsIdentical := true, significantlyDifferent := true } } }

#guard assess ⟨2022, 5, 27⟩ detergent == .notUnfair
#guard assess ⟨2022, 5, 28⟩ detergent == .unfair .misleadingAction
#guard assess ⟨2022, 5, 28⟩ { detergent with action := { dualQuality :=
  { marketedAsIdentical := true, significantlyDifferent := true, objectivelyJustified := true } } }
  == .notUnfair

/-! ## Annex I: concrete points -/

/-- A carbon-neutral claim based on offsetting (Annex I, point 4c, from 27 September 2026). -/
def offsetFacts : ListedFacts := { ghgImpactClaim := true, basedOnOffsetting := true }

#guard listedFromFacts offsetFacts == [.p4c]

/-- The offsetting claim, which (assumed) has no effect on the consumers' decisions. -/
def offsetClaim : Practice :=
  { effectOn := fun _ => {}, annexI := listedFromFacts offsetFacts }

#guard assess ⟨2026, 9, 26⟩ offsetClaim == .notUnfair
#guard assess ⟨2026, 9, 27⟩ offsetClaim == .unfair (.annexI .p4c)

/-- Point 14: members pay for a promised return that depends on recruitment. Of EUR 1,000
    promised to existing members, EUR 600 comes from entrants, EUR 400 from product sales. -/
def paidRecruitment : ListedFacts :=
  { pyramidConsideration := true, profitDependsOnRecruitment := true,
    fromRecruitment := 60_000, fromSales := 40_000 }

#guard listedFromFacts paidRecruitment == [.p14]
#guard listedFromFacts { paidRecruitment with fromRecruitment := 40_000, fromSales := 60_000 } == []
-- Under the itemised strict-majority reading, move one cent across a balanced split.
#guard listedFromFacts { paidRecruitment with fromRecruitment := 50_000, fromSales := 50_000 } == []
#guard listedFromFacts { paidRecruitment with fromRecruitment := 50_001, fromSales := 49_999 } == [.p14]
#guard listedFromFacts { paidRecruitment with pyramidConsideration := false } == []
#guard listedFromFacts { paidRecruitment with profitDependsOnRecruitment := false } == []

/-- C-515/12, 4finance, para. 33 (illustrative figures): a new customer pays one cent
    to join. The trader pays a EUR 100 referral bonus, funding the remaining EUR 99.99
    from its marketing budget. There are no product sales to fund the bonus. -/
def sponsoredReferral : ListedFacts :=
  { paidRecruitment with fromRecruitment := 1, fromSales := 0, fromOtherSources := 9_999 }

#guard listedFromFacts sponsoredReferral == []
#guard assess ⟨2026, 12, 1⟩ { annexI := listedFromFacts sponsoredReferral } == .notUnfair
-- A misleading price in the very same promotion can still trigger Art. 6(1).
#guard assess ⟨2026, 12, 1⟩ { falsePrice with annexI := listedFromFacts sponsoredReferral } ==
  .unfair .misleadingAction
-- A one-cent entry payment has no statutory minimum: many such payments can fund a return.
#guard listedFromFacts { paidRecruitment with fromRecruitment := 100, fromSales := 0 } == [.p14]

-- C-667/15, Loterie Nationale: the national court may find that entrants principally fund
-- existing members through an intermediary pool. The source of the money remains material.
#guard listedFromFacts { paidRecruitment with
  fromRecruitment := 0, indirectlyFromNewMembers := 60_000 } == [.p14]
#guard listedFromFacts { sponsoredReferral with
  fromRecruitment := 0, indirectlyFromNewMembers := 1 } == []
-- Where the court assesses capped winnings and entrants' recurrent stakes without allocating
-- individual cents, a finding on the principal source can be supplied directly.
def pooledReturns (mainlyFromEntrants : Bool) : ListedFacts :=
  { pyramidConsideration := true, profitDependsOnRecruitment := true,
    primaryNewMemberFundingFinding := some mainlyFromEntrants }
#guard assess ⟨2026, 12, 1⟩ { annexI := listedFromFacts (pooledReturns true) } == .unfair (.annexI .p14)
#guard listedFromFacts (pooledReturns false) == []

/- Point 20: a "free" phone with a EUR 4.99 activation fee; postage alone is unavoidable. -/
#guard listedFromFacts { describedAsFree := true, payableBeyondUnavoidable := 499 } == [.p20]
#guard listedFromFacts { describedAsFree := true, payableBeyondUnavoidable := 0 } == []

/- Point 23b: reviews stated to be verified without any checks; listed only from 28 May 2022. -/
#guard listedFromFacts { statesReviewsGenuine := true } == [.p23b]
#guard assess ⟨2022, 5, 27⟩ { effectOn := fun _ => {}, annexI := [.p23b] } == .notUnfair
#guard assess ⟨2022, 5, 28⟩ { effectOn := fun _ => {}, annexI := [.p23b] }
  == .unfair (.annexI .p23b)

#guard BlacklistItem.isAggressive .p29
#guard !BlacklistItem.isAggressive .p23j
#guard allItems.length == 47

/-! ## Aggressive practices (Arts. 8 and 9) -/

/-- Doorstep seller who refuses to leave and exploits a bereavement. -/
def doorstep : Practice :=
  { effectOn := fun _ => { freedomImpaired := true, transactionalDecision := true },
    aggression := { means := [.harassment, .undueInfluence],
                    factors := [.timingLocationNaturePersistence, .exploitingMisfortune] } }

#guard assess ⟨2019, 2, 4⟩ doorstep == .unfair .aggressive
#guard assess ⟨2019, 2, 4⟩ { doorstep with aggression := { factors := [.threateningLanguage] } }
  == .notUnfair
-- Annex I, point 25, takes precedence as ground.
#guard assess ⟨2019, 2, 4⟩ { doorstep with annexI := [.p25] } == .unfair (.annexI .p25)

/-! ## Vulnerable consumers (Art. 5(3)) and the general clause (Art. 5(2)) -/

/-- Effect only on credulous consumers. -/
def onlyCredulous : Benchmark → Effect
  | .averageVulnerableMember => { informedDecisionImpaired := true, transactionalDecision := true }
  | _ => {}

/-- A miracle-cure style practice contrary to diligence that affects only credulous consumers. -/
def credulityPractice : Practice :=
  { effectOn := onlyCredulous,
    audience := { vulnerableOnly := some .credulity, foreseeable := true },
    contraryToDiligence := true }

#guard assess ⟨2018, 7, 1⟩ credulityPractice == .unfair .generalClause
-- Not foreseeable by the trader: assessed against the average consumer.
#guard assess ⟨2018, 7, 1⟩ { credulityPractice with audience :=
  { vulnerableOnly := some .credulity, foreseeable := false } } == .notUnfair
-- Diligent trader: the general clause is not met.
#guard assess ⟨2018, 7, 1⟩ { credulityPractice with contraryToDiligence := false } == .notUnfair

/-! ## Enforcement and redress (Arts. 10 to 12) -/

#guard judicialRecourseOpen false false
#guard !judicialRecourseOpen true false
#guard hasStanding true true
#guard orderAvailable true false true false false == some .prohibition
#guard orderAvailable true true false false false == some .cessation
#guard remedies .original true true == []
#guard remedies .omnibus true true == [.compensation, .priceReduction, .termination]
#guard remedies .greenTransition true false == [.compensation]
#guard claimTreatedInaccurate true true false
#guard !claimTreatedInaccurate true true true

/-! ## Penalties (Art. 13) -/

-- EUR 100 million turnover: the maximum must reach at least EUR 4 million.
#guard minimumMaximumFine ⟨true, some 100000000⟩ == some 4000000
#guard compliantMaximumFine ⟨true, some 100000000⟩ 4000000
#guard !compliantMaximumFine ⟨true, some 100000000⟩ 3999999
-- No turnover information: EUR 2 million.
#guard minimumMaximumFine ⟨true, none⟩ == some 2000000
#guard !compliantMaximumFine ⟨true, none⟩ 1999999
-- Not a CPC coordinated action: only Art. 13(1) applies.
#guard minimumMaximumFine ⟨false, some 100000000⟩ == none
#guard finesRuleApplies ⟨2022, 5, 28⟩
#guard !finesRuleApplies ⟨2022, 5, 27⟩
#guard !fineAvailable true .generalClause false
#guard fineAvailable true .generalClause true
#guard fineAvailable true .misleadingOmission false

end EuLaw.Consumer.UnfairCommercialPracticesTests
