import EuLawLean.Energy.Hydrocarbons

/-!
# Directive 94/22/EC (hydrocarbons authorizations): tests

Worked cases for `Hydrocarbons.lean`. Time limits follow Regulation 1182/71 with no public
holidays unless stated.
-/

namespace EuLaw.Energy.HydrocarbonsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.Hydrocarbons

/-! ## Key dates (Arts. 3(3), 7, 10, 11, 13, 14, 15) -/

#guard entryIntoForce == ⟨1994, 6, 30⟩
#guard openAreasNoticeDeadline == ⟨1994, 8, 30⟩
#guard competentAuthoritiesDeadline == ⟨1995, 5, 1⟩
#guard inTemporalScope ⟨1995, 7, 1⟩ && !inTemporalScope ⟨1995, 6, 30⟩
#guard singleEntityReservationAllowed ⟨1996, 12, 31⟩ && !singleEntityReservationAllowed ⟨1997, 1, 1⟩

/-! ## Art. 1: authorization -/

#guard Instrument.isAuthorization { activities := [.exploration, .production], exclusive := true, ownBehalfAndRisk := true }
#guard !Instrument.isAuthorization { activities := [.prospection], exclusive := false, ownBehalfAndRisk := true }
#guard !Instrument.isAuthorization { activities := [], exclusive := true, ownBehalfAndRisk := true }

/-! ## Arts. 2 and 8: refusals -/

def euCo : Entity := { name := "EU operator", controlledBy := none, publicEntity := false, singlePerson := true }
def foreignCo : Entity := { name := "Third-country operator", controlledBy := some "XX", publicEntity := false, singlePerson := true }

#guard refusalLawful true [] foreignCo .nationalSecurity
#guard !refusalLawful true [] euCo .nationalSecurity
#guard refusalLawful true ["XX"] foreignCo (.reciprocity false)
#guard !refusalLawful true ["YY"] foreignCo (.reciprocity false)
-- Art. 8(5): an international agreement bars the reciprocity refusal.
#guard !refusalLawful true ["XX"] foreignCo (.reciprocity true)
#guard refusalLawful true [] euCo (.noAward true) && !refusalLawful true [] euCo (.noAward false)
#guard refusalLawful false [] euCo .other && !refusalLawful true [] euCo .other

/-! ## Art. 3(2): the 90-day period -/

-- Published 1 March 2027: the earliest closing date is 30 May 2027.
#guard earliestClosing ⟨2027, 3, 1⟩ == ⟨2027, 5, 30⟩
-- Published 15 December 2026: earliest closing 15 March 2027 (16 + 31 + 28 + 15 days).
#guard earliestClosing ⟨2026, 12, 15⟩ == ⟨2027, 3, 15⟩

def notice (p c : Date) : Notice :=
  { initiative := .authority, published := p, closing := c, statesType := true, statesAreas := true, statesGrantDate := true, singlePersonPreference := false, statesPreference := false }

#guard (notice ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩).compliant
#guard !(notice ⟨2027, 3, 1⟩ ⟨2027, 5, 29⟩).compliant
-- Art. 3(2)(b): the same period after an application.
#guard ({ notice ⟨2027, 3, 1⟩ ⟨2027, 5, 29⟩ with initiative := .application } : Notice).periodOk == false
-- Art. 3(2), third subparagraph: a preference for single persons must be stated.
def prefNotice : Notice := { notice ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ with singlePersonPreference := true }
#guard !prefNotice.compliant
#guard ({ prefNotice with statesPreference := true } : Notice).compliant
-- Stricter reading with Reg. 1182/71 Art. 3(4): 30 May 2027 is a Sunday, so the period would end
-- on Monday 31 May 2027 and a closing on 30 May fails.
#guard (Date.weekday ⟨2027, 5, 30⟩) == .sunday
#guard !(notice ⟨2027, 3, 1⟩ ⟨2027, 5, 30⟩).periodOkWorking []
#guard (notice ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩).periodOkWorking []

/-! ## Art. 3: grants and exceptions -/

def base : Grant :=
  { date := ⟨2027, 9, 1⟩, isDenmark := false, notAGrant := none, notice := some (notice ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩), openArea := none, contiguous := none, danishRelinquishedArea := false, objectiveNonDiscriminatory := true }

-- A 61-day invitation with no exception is non-compliant.
#guard !art3Compliant base
-- Art. 3(3)(c): relinquished area, notice of available areas published 2 January 2027.
def openA : OpenAreaGrant := { ground := .relinquished, areasNotice := some ⟨2027, 1, 2⟩, applicationConsidered := ⟨2027, 2, 1⟩ }
#guard art3Compliant { base with openArea := some openA }
-- Art. 3(3): no application considered on the day of the notice itself.
#guard !art3Compliant { base with openArea := some { openA with applicationConsidered := ⟨2027, 1, 2⟩ } }
#guard !art3Compliant { base with openArea := some { openA with areasNotice := none } }
-- Art. 3(4): contiguous area.
#guard art3Compliant { base with contiguous := some ⟨true, true, true⟩ }
#guard !art3Compliant { base with contiguous := some ⟨true, true, false⟩ }
-- Art. 3(5)(a): transfer of an authorization.
#guard art3Compliant { base with notAGrant := some .transfer }
-- Art. 11: grant before 1 July 1995.
#guard art3Compliant { base with date := ⟨1995, 6, 30⟩ }
-- Art. 13: Danish areas relinquished on 8 July 2012, new grant on 1 December 2012.
def danish : Grant := { base with date := ⟨2012, 12, 1⟩, isDenmark := true, danishRelinquishedArea := true }
#guard art3Compliant danish
#guard !art3Compliant { danish with date := ⟨2012, 12, 31⟩ }
#guard !art3Compliant { danish with objectiveNonDiscriminatory := false }
#guard !art3Compliant { danish with isDenmark := false }

/-! ## Art. 4 and C-110/20 -/

def area : AreaAndDuration :=
  { priorGeometricDivision := false, areaKm2 := 700, justifiedAreaKm2 := 750, viaNotice := true, objectiveCriteriaPublished := true, durationMonths := 72, necessaryMonths := 72, exclusiveRetentionMonths := 72 }

#guard art4Ok area
#guard !art4Ok { area with areaKm2 := 800 }
#guard art4Ok { area with areaKm2 := 800, priorGeometricDivision := true }
#guard !art4Ok { area with objectiveCriteriaPublished := false }
#guard !art4Ok { area with durationMonths := 96 }
#guard !art4Ok { area with exclusiveRetentionMonths := 84 }
#guard prolongationAllowed true true && !prolongationAllowed true false
-- C-110/20: four contiguous permits just under the national cap of 750 km² per permit.
#guard adjacentPermitsCompatible 750 [749, 748, 749, 747] true true
#guard !adjacentPermitsCompatible 750 [749, 760] true true
#guard !adjacentPermitsCompatible 750 [749, 748] false true
#guard cumulativeEIARequired [749, 748] true && !cumulativeEIARequired [749] true

/-! ## Art. 5 -/

def rules : SelectionRules :=
  { criteria := [.technicalFinancialCapability, .workProgramme, .tieBreak], putUpForSale := false, criteriaPublished := some ⟨2027, 3, 1⟩, submissionOpens := ⟨2027, 3, 1⟩ }

#guard rules.ok
#guard !({ rules with putUpForSale := true } : SelectionRules).ok
#guard ({ rules with putUpForSale := true, criteria := [.technicalFinancialCapability, .workProgramme, .price] } : SelectionRules).ok
#guard !({ rules with criteria := [.technicalFinancialCapability, .workProgramme, .discriminatory] } : SelectionRules).ok
#guard !({ rules with criteriaPublished := some ⟨2027, 3, 2⟩ } : SelectionRules).ok
#guard !({ rules with criteria := [.workProgramme] } : SelectionRules).ok

def bids : List Bid := [⟨1, 80, 5⟩, ⟨2, 80, 7⟩, ⟨3, 60, 9⟩]
#guard bestMerit bids == 80
#guard (topBids bids).map (·.id) == [1, 2]
#guard tieBreakUsed bids
#guard !tieBreakUsed [⟨1, 80, 5⟩, ⟨2, 70, 7⟩]

def conduct : Conduct :=
  { authorityInitiative := true, atAllTimes := false, conditionsFrom := ⟨2027, 3, 1⟩, applicationsOpen := ⟨2027, 3, 1⟩, changesNotified := true, appliedNonDiscriminatorily := true, reasonsOnRequest := true }

#guard conduct.ok
#guard !({ conduct with authorityInitiative := false } : Conduct).ok
#guard !({ conduct with conditionsFrom := ⟨2027, 3, 2⟩ } : Conduct).ok
#guard !({ conduct with reasonsOnRequest := false } : Conduct).ok

/-! ## Art. 6 and C-364/18 -/

#guard publicInterestGrounds.length == 10
#guard Condition.ok { justification := .publicInterest .environment, withinExtent := true }
#guard !Condition.ok { justification := .publicInterest .taxRevenue, withinExtent := false }
#guard Condition.ok { justification := .hydrocarbonContribution, withinExtent := false }
#guard !Condition.ok { justification := .unrelated, withinExtent := true }
#guard (royaltyCondition .oilAndFuelsMediumLongTerm).ok && (royaltyCondition .gasShortTermMarket).ok

def stake : StateParticipation :=
  { receivesProcurementInfo := false, votesOnProcurement := false, combinedVotingBp := 5000, votesTransparentObjective := true, preventsCommercialManagement := false }

#guard stake.ok
#guard !({ stake with combinedVotingBp := 5001 } : StateParticipation).ok
#guard !({ stake with votesOnProcurement := true } : StateParticipation).ok
#guard oppositionAllowed .depletionPolicy true true && !oppositionAllowed .investment true true
#guard !oppositionAllowed .stateFinancialInterests false true
#guard separationOk true true true && !separationOk true true false && separationOk false false false
#guard procurementInfoDemandLawful true true && !procurementInfoDemandLawful false true
#guard negotiationMandatePossible false && !negotiationMandatePossible true

end EuLaw.Energy.HydrocarbonsTests
