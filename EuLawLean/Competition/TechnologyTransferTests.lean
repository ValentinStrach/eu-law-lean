import EuLawLean.Competition.TechnologyTransfer

/-!
# Technology transfer safe harbour

The cases use licences for industrial process patents and secret manufacturing know-how.
Sales use the same monetary or physical units within each estimate.
-/

namespace EuLaw.Competition.TechnologyTransfer.Tests

open EuLaw.Time
open EuLaw.Competition.BlockExemptions
open TechTransfer

private def sales (amount total : Nat) : Evidence := ⟨some ⟨amount, total, []⟩, none⟩
private def annual (licensor licensee total : Nat) : Parties :=
  ⟨sales licensor total, sales licensee total⟩
private def licence : Agreement :=
  { competitorsAtConclusion := false, competitorsNow := false }
private def relevant : ReferenceYears := .preceding (annual 30 15 100)
private def live : Case :=
  { agreement := licence, restrictsUnderArticle101_1 := true,
    licensedRights := [.protectedRight], history := ⟨2026, [[relevant]]⟩ }
private def opening : Date := ⟨2026, 5, 1⟩

/- Art. 2 and Art. 9: outright assignment, assignment retaining risk, outside licensing
   arrangement and public disclosure of know-how by the licensee. -/
#guard live.assess opening == .ordinary
#guard { live with agreement.transfer := .productionAssignment true }.assess opening == .ordinary
#guard { live with agreement.transfer := .productionAssignment false }.assess opening == .noBlockExemption
#guard { live with agreement.withinOtherBER := true }.assess opening == .noBlockExemption
#guard { live with restrictsUnderArticle101_1 := false }.assess opening == .outsideArticle101_1
#guard { live with licensedRights := [.expiredInvalidOrPublic] }.assess opening == .noBlockExemption
#guard { live with licensedRights := [.knowHowMadePublicByLicensee] }.assess opening == .ordinary
#guard { live with
    licensedRights := [.knowHowMadePublicByLicensee],
    agreement.agreementInForce := false }.assess opening == .noBlockExemption
#guard ancillaryUnderArticle2 (live.assess opening) true true
#guard !ancillaryUnderArticle2 (live.assess opening) false true

/- Art. 4: a wholesale retailer distinction, incorporation versus other own use, a change
   in competitive relationship, and material amendment of the original licence. -/
#guard { live with agreement.restrictions := [.retailSelectiveEndUsers] }.assess opening == .noBlockExemption
#guard { live with agreement.restrictions := [.wholesaleToEndUsers] }.assess opening == .ordinary
#guard { live with agreement.restrictions := [.ownUseWithoutIncorporation] }.assess opening == .ordinary
#guard { live with agreement.restrictions := [.ownUse false] }.assess opening == .noBlockExemption
#guard { live with agreement.restrictions := [.otherAllocation true] }.assess opening == .noBlockExemption
private def newlyCompeting : Case :=
  { live with
    agreement.competitorsNow := true, agreement.restrictions := [.price .maximum],
    history := ⟨2026, [[.preceding (annual 11 9 100)]]⟩ }
#guard newlyCompeting.assess opening == .ordinary
#guard { newlyCompeting with agreement.materiallyAmended := true }.assess opening == .noBlockExemption
#guard { newlyCompeting with history := ⟨2026, [[.preceding (annual 11 10 100)]]⟩ }.assess opening ==
  .noBlockExemption
#guard { live with
    agreement.competitorsAtConclusion := true,
    agreement.restrictions := [.price .maximum] }.assess opening == .ordinary

/- Art. 5: only a severable exclusive grant-back is sent for individual assessment.
   The same licence with an inseparable excluded obligation loses its safe harbour. -/
private def grantBack : Case := { live with agreement.obligations := [.exclusiveGrantBack] }
#guard grantBack.assess opening == .remainder 1
#guard !ancillaryUnderArticle2 (grantBack.assess opening) true false
#guard { grantBack with agreement.excludedClausesSeverable := false }.assess opening == .noBlockExemption
#guard { live with agreement.obligations := [.knowHowChallenge, .terminationOnChallenge true] }.assess opening ==
  .ordinary
#guard { live with agreement.obligations := [.noChallenge, .terminationOnChallenge false] }.assess opening ==
  .remainder 2
#guard { live with agreement.restrictions := [.ownTechnology, .researchRestriction true] }.assess opening ==
  .remainder 1

/- Art. 8(a),(c),(d): value takes priority, and joint control gives an equal fractional
   allocation. Use product sales by all licensees for a technology's footprint. -/
#guard (Evidence.mk (some ⟨19, 100, []⟩) (some ⟨35, 100, []⟩)).share == some 1900
#guard (Evidence.mk none (some ⟨35, 100, []⟩)).share == some 3500
#guard (Evidence.mk (some ⟨4, 0, []⟩) (some ⟨35, 100, []⟩)).share == none
#guard (technologySales 0 [15, 10] 200).share == some 1250
#guard (technologySales 0 [0] 200).share == some 0
#guard (Sales.mk 20 100 [⟨21, 2⟩]).share == some 3050
#guard (Sales.mk 20 100 [⟨21, 0⟩]).share == none

/- Art. 8(b): the last year's market share is 40% after a temporary movement. Its
   market sales were ten times larger. The equal-weight three-year mean is exactly 30%.
   One more unit of sales takes the mean above the ceiling without rounding it down. -/
private def averaged : ReferenceYears := .three (annual 20 10 100) (annual 30 10 100) (annual 400 100 1000)
private def fractional : ReferenceYears := .three (annual 20 10 100) (annual 30 10 100) (annual 401 100 1000)
#guard { live with history := ⟨2026, [[.preceding (annual 400 100 1000)]]⟩ }.assess opening == .noBlockExemption
#guard { live with history := ⟨2026, [[averaged]]⟩ }.assess opening == .ordinary
#guard { live with history := ⟨2026, [[fractional]]⟩ }.assess opening == .noBlockExemption
#guard { live with history := ⟨2026, [[.three (annual 20 10 100) ⟨{}, {}⟩ (annual 400 100 1000)]]⟩ }.assess opening ==
  .insufficientEvidence
-- Annual maxima must not be averaged: the weaker party alternates.
#guard (ReferenceYears.three (annual 40 10 100) (annual 10 40 100) (annual 10 10 100)).thresholdInput false ==
  some 2000
-- Combining before rounding keeps 1/3 and 2/3 of the same share exact.
#guard (ReferenceYears.preceding (annual 1 2 15)).thresholdInput true == some 2000

/- Art. 8(e), Guidelines para. 120, Example 2. First above-threshold assessment is
   2028 using 2027 sales. The three following years are 2029, 2030, 2031. -/
private def above : ReferenceYears := .preceding (annual 40 40 100)
private def history (yearsAbove : Nat) : MarketHistory :=
  ⟨2026, [[.preceding (annual 0 25 100), .preceding (annual 15 30 100)] ++ List.replicate yearsAbove above]⟩
#guard { live with history := history 4 }.assess ⟨2031, 12, 31⟩ == .ordinary
#guard { live with history := history 5 }.assess ⟨2032, 1, 1⟩ == .noBlockExemption
#guard { live with history := history 4 }.assess ⟨2032, 1, 1⟩ == .insufficientEvidence
#guard marketsWithin 3000 [[2000, 3100, 2000, 2000, 2000, 2000], [2000, 2000, 2000, 2000, 2000, 3100]]
#guard !marketsWithin 3000 [[2000, 3100], [2000]]

/- Art. 3, Art. 8(e) and Guidelines paras. 107 and 117. The licence is used to
   manufacture pumps in two geographic product markets. The licensor's local shares below
   are percentages, and the licensee has 10% throughout. -/
private def years (shares : List Nat) : List ReferenceYears :=
  shares.map (fun share => .preceding (annual share 10 100))

private def stableTechnology := years [15, 15, 15, 15, 15, 15]
private def west : ProductMarket :=
  ⟨"Western pump market", 2026, years [20, 31, 20, 20, 20, 20], [stableTechnology]⟩
private def east : ProductMarket :=
  ⟨"Eastern pump market", 2026, years [20, 20, 20, 20, 20, 31], [stableTechnology]⟩
private def lastYear : Date := ⟨2031, 12, 31⟩

-- The western share fell back below 30%; the eastern share has just crossed 30%.
-- Both markets qualify. Moving the first crossing on either market does not exhaust
-- the other market's grace.
#guard { live with productMarkets := [west, east] }.assess lastYear == .ordinary

-- A high western technology share has now exhausted its own grace. Although the western
-- product share is only 20%, this local product/technology combination fails. The eastern
-- product keeps the exemption. The whole agreement cannot be given either uniform result.
private def westWithHighTechnology : ProductMarket :=
  { west with technologies := [years [20, 31, 31, 31, 31, 31]] }
private def pumpLicence : Case := { live with productMarkets := [westWithHighTechnology, east] }
#guard pumpLicence.assess lastYear == .variesByProductMarket
#guard pumpLicence.outcomesByProductMarket lastYear ==
  [("Western pump market", .noBlockExemption), ("Eastern pump market", .ordinary)]

-- Even within one product scope, an earlier excess in its product-market test does not
-- consume the technology market's grace. Both tests now pass.
#guard { live with productMarkets := [{ west with technologies := [east.product] }] }.assess lastYear == .ordinary

-- Missing evidence on one applicable technology market does not erase the other
-- geographic product market's established protection.
#guard { live with productMarkets := [{ west with technologies := [[]] }, east] }.outcomesByProductMarket lastYear ==
  [("Western pump market", .insufficientEvidence), ("Eastern pump market", .ordinary)]

/- Art. 6 and Art. 7: an actual intervention matters. Half the market is insufficient;
   the Commission's regulation cannot apply until six months after adoption. -/
private def national : Case :=
  { live with
    withdrawal := some (.national ⟨2026, 11, 1⟩ true true),
    incompatibleEffectsInDecisionTerritory := true }
#guard national.assess ⟨2026, 10, 31⟩ == .ordinary
#guard national.assess ⟨2026, 11, 1⟩ == .noBlockExemption
#guard { national with withdrawal := some (.national opening true false) }.assess opening == .ordinary
#guard { national with incompatibleEffectsInDecisionTerritory := false }.assess ⟨2026, 11, 1⟩ == .ordinary
private def networks : Disapplication := ⟨5001, ⟨2026, 5, 6⟩, ⟨2026, 11, 6⟩, true⟩
#guard { live with disapplication := some networks }.assess ⟨2026, 11, 5⟩ == .ordinary
#guard { live with disapplication := some networks }.assess ⟨2026, 11, 6⟩ == .noBlockExemption
#guard !{ networks with networkCoverageBP := 5000 }.applies ⟨2026, 11, 6⟩
#guard !{ networks with applicableFrom := ⟨2026, 11, 5⟩ }.applies ⟨2026, 11, 6⟩

/- Arts. 10 and 11. The old-law status is ascertained on 30 April 2026. A current
   initial 31% assessment is outside the safe harbour, and the relief has a fixed end. -/
private def grandfathered : Case :=
  { live with
    history := ⟨2026, [[.preceding (annual 31 15 100), above]]⟩,
    inForce30Apr2026 := true, met316On30Apr2026 := true }
#guard grandfathered.assess ⟨2027, 4, 30⟩ == .transitional
#guard grandfathered.assess ⟨2027, 5, 1⟩ == .noBlockExemption
#guard { grandfathered with inForce30Apr2026 := false }.assess ⟨2027, 4, 30⟩ == .noBlockExemption
#guard { grandfathered with met316On30Apr2026 := false }.assess ⟨2027, 4, 30⟩ == .noBlockExemption
#guard { grandfathered with disapplication := some networks }.assess ⟨2027, 4, 30⟩ == .noBlockExemption
#guard { grandfathered with history.markets := [] }.assess ⟨2027, 4, 30⟩ == .currentOrTransitional
#guard live.assess ⟨2026, 4, 30⟩ == .outsidePeriod
#guard { live with history.firstAssessmentYear := 2038 }.assess ⟨2038, 4, 30⟩ == .ordinary
#guard live.assess ⟨2038, 5, 1⟩ == .outsidePeriod

end EuLaw.Competition.TechnologyTransfer.Tests
