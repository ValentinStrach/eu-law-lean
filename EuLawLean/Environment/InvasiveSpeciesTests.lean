import EuLawLean.Environment.InvasiveSpecies

/-! Tests for Regulation (EU) No 1143/2014 (invasive alien species), consolidated
02014R1143-20191214. The Union list below is illustrative: neither the membership of the
species nor the inclusion dates are taken from the implementing acts. -/

namespace EuLaw.Environment.InvasiveSpecies

open EuLaw.Time

-- Fixtures.
def crayfish : Organism :=
  { name := "Procambarus clarkii", introducedOutsideRange := true, adverseImpactFound := true }
def removedSp : Organism :=
  { name := "Removed species", introducedOutsideRange := true, adverseImpactFound := true }
def gmoCrayfish : Organism := { crayfish with gmo := true }
def testList : UnionList :=
  [{ species := "Procambarus clarkii", included := ⟨2027, 8, 2⟩ },
   { species := "Removed species", included := ⟨2027, 8, 2⟩, removed := some ⟨2030, 1, 1⟩ }]
def keepCrayfish (d : Date) : Conduct := { organism := crayfish, date := d, activity := .keep }
def act (a : Activity) (d : Date) : Conduct := { organism := crayfish, date := d, activity := a }
def lab : ContainedHolding := ⟨true, true, true⟩
def labConditions : PermitConditions :=
  { holding := lab, qualifiedPersonnel := true, safeTransport := true, isAnimal := true,
    marked := true, riskManaged := true, contingencyApproved := true, specimens := 50,
    capacity := 100 }
def researchPermit : Permit := { purpose := .research, conditions := labConditions }
def medicinalPermit : Permit := { purpose := .medicinal, conditions := labConditions }
def publicInterestPermit : Permit :=
  { purpose := .compellingPublicInterest, conditions := labConditions, commissionAuthorised := true }
def unauthorisedPermit : Permit := { publicInterestPermit with commissionAuthorised := false }
def overCapacity : Permit := { researchPermit with conditions := { labConditions with specimens := 150 } }
def unmarked : Permit := { researchPermit with conditions := { labConditions with marked := false } }
def withdrawnPermit : Permit := { researchPermit with withdrawn := true }
def research : Exemptions := { permit := some researchPermit }
def pet : CompanionAnimal := { keptSince := ⟨2026, 5, 1⟩, commercial := false, containedNoReproductionOrEscape := true }
def latePet : CompanionAnimal := { pet with keptSince := ⟨2027, 9, 1⟩ }
def petEx : Exemptions := { companion := some pet }
def shop : CommercialStock := { acquired := ⟨2027, 1, 1⟩, contained := true }
def openShop : CommercialStock := { shop with contained := false }
def none' : Exemptions := {}
def plantConditions : PermitConditions := { labConditions with marked := false, isAnimal := false }
def plantPermit : Permit := { researchPermit with conditions := plantConditions }
def lateShop : CommercialStock := { shop with acquired := ⟨2027, 9, 1⟩ }

-- Art. 33 and fixed dates.
#guard entryIntoForce == ⟨2015, 1, 1⟩
#guard officialControlsDeadline == ⟨2016, 1, 2⟩
#guard outermostListDeadline == ⟨2017, 1, 2⟩

-- Arts. 2 and 3: scope.
#guard crayfish.inScope
#guard !gmoCrayfish.inScope
#guard !({ crayfish with adverseImpactFound := false } : Organism).inScope
#guard !({ crayfish with naturalRangeShift := true } : Organism).inScope

-- Art. 3(3) and 4: the list is in force from inclusion until removal.
#guard !testList.listed "Procambarus clarkii" ⟨2027, 8, 1⟩
#guard testList.listed "Procambarus clarkii" ⟨2027, 8, 2⟩
#guard testList.listed "Removed species" ⟨2029, 12, 31⟩
#guard !testList.listed "Removed species" ⟨2030, 1, 1⟩
#guard testList.inclusionDate "Procambarus clarkii" == some ⟨2027, 8, 2⟩
#guard testList.inclusionDate "Vulpes vulpes" == none

-- Art. 7(1): keeping a listed species without any exemption is unlawful.
#guard restricted testList (keepCrayfish ⟨2028, 1, 10⟩)
#guard !lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) none'
-- Before the inclusion, or for an excluded organism, Art. 7 does not bite.
#guard lawful [] testList (keepCrayfish ⟨2027, 8, 1⟩) none'
#guard lawful [] testList { keepCrayfish ⟨2028, 1, 10⟩ with organism := gmoCrayfish } none'
-- After removal from the list (Art. 4(2)(b)).
#guard lawful [] testList { organism := removedSp, date := ⟨2030, 2, 1⟩, activity := .keep } none'
#guard !lawful [] testList { organism := removedSp, date := ⟨2029, 2, 1⟩, activity := .keep } none'
-- Art. 7(1) only covers intentional conduct; Art. 6(1) outermost regions.
#guard lawful [] testList { keepCrayfish ⟨2028, 1, 10⟩ with intentional := false } none'
#guard lawful [] testList { keepCrayfish ⟨2028, 1, 10⟩ with outermostRegion := true } none'
-- Art. 7(1)(d): transport to an eradication facility.
#guard lawful [] testList { act .transport ⟨2028, 1, 10⟩ with toEradicationFacility := true } none'
#guard !lawful [] testList (act .transport ⟨2028, 1, 10⟩) none'

-- Art. 8: a research permit covers keeping, breeding and transport, not sale or release.
#guard lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) research
#guard lawful [] testList (act .breed ⟨2028, 1, 10⟩) research
#guard lawful [] testList (act .bringInto ⟨2028, 1, 10⟩) research
#guard !lawful [] testList (act .placeOnMarket ⟨2028, 1, 10⟩) research
#guard !lawful [] testList (act .release ⟨2028, 1, 10⟩) research
-- Art. 8(2): capacity, marking of animals; Art. 8(5): withdrawal.
#guard labConditions.met
#guard !lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) { permit := some overCapacity }
#guard !lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) { permit := some unmarked }
#guard lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) { permit := some plantPermit }
#guard !lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) { permit := some withdrawnPermit }
-- Art. 8(1), second sentence: medicinal use only if the Member State includes it.
#guard !lawful [] testList (act .useOrExchange ⟨2028, 1, 10⟩) { permit := some medicinalPermit }
#guard lawful [] testList (act .useOrExchange ⟨2028, 1, 10⟩) { permit := some medicinalPermit, msMedicinal := true }
-- Art. 9: other activities need the Commission's authorisation (sale read as covered).
#guard lawful [] testList (act .placeOnMarket ⟨2028, 1, 10⟩) { permit := some publicInterestPermit }
#guard !lawful [] testList (act .placeOnMarket ⟨2028, 1, 10⟩) { permit := some unauthorisedPermit }
#guard !lawful [] testList (act .release ⟨2028, 1, 10⟩) { permit := some publicInterestPermit }
-- Art. 9(2): 60 days from receipt on 15 January 2026 end on Monday 16 March 2026.
#guard authorisationDecisionDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 3, 16⟩
#guard authorisable true ⟨true, true, true, true, true, true, true, true, true⟩ labConditions true
#guard !authorisable true ⟨true, true, false, true, true, true, true, true, true⟩ labConditions true
#guard !authorisable false ⟨true, true, true, true, true, true, true, true, true⟩ labConditions true

-- Art. 31: a pet kept before the listing may be kept and moved, not bred or given away.
#guard lawful [] testList (keepCrayfish ⟨2035, 1, 1⟩) petEx
#guard lawful [] testList (act .transport ⟨2035, 1, 1⟩) petEx
#guard !lawful [] testList (act .breed ⟨2035, 1, 1⟩) petEx
#guard !lawful [] testList (act .useOrExchange ⟨2035, 1, 1⟩) petEx
#guard !lawful [] testList (keepCrayfish ⟨2035, 1, 1⟩) { companion := some latePet }
#guard !lawful [] testList (keepCrayfish ⟨2035, 1, 1⟩) { companion := some { pet with alive := false } }
#guard !lawful [] testList (keepCrayfish ⟨2035, 1, 1⟩) { companion := some { pet with commercial := true } }

-- Art. 32: inclusion on Monday 2 August 2027; one year to sell to private buyers, two years to sell
-- to Art. 8 establishments or to cull.
#guard art32WindowEnd [] ⟨2027, 8, 2⟩ .toNonCommercialUser == ⟨2028, 8, 2⟩
#guard art32WindowEnd [] ⟨2027, 8, 2⟩ .toEstablishment == ⟨2029, 8, 2⟩
#guard art32WindowEnd [] ⟨2027, 8, 2⟩ .cull == ⟨2029, 8, 2⟩
-- An inclusion on Saturday 1 August 2026: the one-year window ends on Sunday 1 August 2027 and
-- rolls over to Monday 2 August 2027.
#guard art32WindowEnd [] ⟨2026, 8, 1⟩ .toNonCommercialUser == ⟨2027, 8, 2⟩
#guard lawful [] testList (act .placeOnMarket ⟨2028, 8, 2⟩) { stock := some (shop, .toNonCommercialUser) }
#guard !lawful [] testList (act .placeOnMarket ⟨2028, 8, 3⟩) { stock := some (shop, .toNonCommercialUser) }
#guard lawful [] testList (act .placeOnMarket ⟨2029, 8, 2⟩) { stock := some (shop, .toEstablishment) }
#guard !lawful [] testList (act .placeOnMarket ⟨2029, 8, 3⟩) { stock := some (shop, .toEstablishment) }
-- Counterexample: 18 months after inclusion, a sale to a research institute is still allowed, a sale
-- to a private keeper is not.
#guard lawful [] testList (act .placeOnMarket ⟨2029, 2, 2⟩) { stock := some (shop, .toEstablishment) }
#guard !lawful [] testList (act .placeOnMarket ⟨2029, 2, 2⟩) { stock := some (shop, .toNonCommercialUser) }
-- Culling: keeping and transport allowed without containment, sale is not part of culling.
#guard lawful [] testList (act .transport ⟨2029, 6, 1⟩) { stock := some (openShop, .cull) }
#guard !lawful [] testList (act .placeOnMarket ⟨2029, 6, 1⟩) { stock := some (openShop, .cull) }
#guard !lawful [] testList (act .transport ⟨2029, 6, 1⟩) { stock := some (openShop, .toEstablishment) }
-- A stock bought after the inclusion is not covered.
#guard !lawful [] testList (act .keep ⟨2028, 1, 1⟩) { stock := some (lateShop, .toEstablishment) }
-- Art. 32(3): an aquaculture permit running to 2030 is withdrawn; one ending in January 2029 is not.
#guard aquaculturePermitWithdrawn [] ⟨2027, 8, 2⟩ ⟨2030, 1, 1⟩
#guard !aquaculturePermitWithdrawn [] ⟨2027, 8, 2⟩ ⟨2029, 1, 1⟩

-- Art. 10.
#guard emergencyMeasuresAllowed false true true
#guard !emergencyMeasuresAllowed true true true
#guard !emergencyNotificationRequired [.keep, .breed]
#guard emergencyNotificationRequired [.keep, .placeOnMarket]
#guard emergencyNotificationRequired [.bringInto]
-- 24 months from 15 January 2026 end on Saturday 15 January 2028, so on Monday 17 January.
#guard Date.ofDays (emergencyRiskAssessmentDay [] ⟨2026, 1, 15⟩) == ⟨2028, 1, 17⟩
#guard emergencyFollowUp false true false == .repealOrAmend
#guard emergencyFollowUp false false true == .repealMayListNationally
#guard emergencyFollowUp false false false == .maintain

-- Arts. 13 and 14, for a Union list adopted on a hypothetical 15 January 2026.
#guard Date.ofDays (pathwayAnalysisDay [] ⟨2026, 1, 15⟩) == ⟨2027, 7, 15⟩
#guard Date.ofDays (surveillanceDay [] ⟨2026, 1, 15⟩) == ⟨2027, 7, 15⟩
#guard Date.ofDays (actionPlanDay [] ⟨2026, 1, 15⟩) == ⟨2029, 1, 15⟩

-- Art. 15.
#guard controlPasses false false
#guard controlPasses true true
#guard !controlPasses true false

-- Art. 16.
#guard mustNotify ⟨true, false, false⟩
#guard mustNotify ⟨false, false, true⟩
#guard !mustNotify ⟨false, false, false⟩

-- Art. 17(1): three months from the notification.
#guard eradicationDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 4, 15⟩
-- 31 January plus three months: 30 April (no 31 April).
#guard eradicationDeadline [] ⟨2026, 1, 31⟩ == ⟨2026, 4, 30⟩
-- 6 June 2026 is a Saturday: the period ends on Monday 8 June.
#guard eradicationDeadline [] ⟨2026, 3, 6⟩ == ⟨2026, 6, 8⟩
-- With a public holiday on 15 April 2026.
#guard eradicationDeadline [⟨2026, 4, 15⟩] ⟨2026, 1, 15⟩ == ⟨2026, 4, 16⟩

-- Art. 18: two months from detection on 15 January 2026 end on Sunday 15 March, so Monday 16 March.
#guard Date.ofDays (derogationDecisionDay [] ⟨2026, 1, 15⟩) == ⟨2026, 3, 16⟩
#guard response ⟨true, false, false⟩ true false == .manage
#guard response ⟨true, false, false⟩ true true == .eradicate
#guard response ⟨true, false, false⟩ false false == .eradicate
#guard response ⟨false, false, false⟩ true false == .eradicate

-- Arts. 19 and 20.
#guard Date.ofDays (managementDay [] ⟨2027, 8, 2⟩) == ⟨2029, 2, 2⟩
#guard commercialUseInManagement true true true
#guard !commercialUseInManagement true false true
#guard restorationRequired true false
#guard !restorationRequired true true

-- Art. 4.
#guard ListingCriteria.met ⟨true, true, true, true, true⟩
#guard !ListingCriteria.met ⟨true, true, true, false, true⟩
#guard mustRemove true ⟨true, false, true, true, true⟩
#guard nextComprehensiveReview ⟨2016, 8, 3⟩ == ⟨2022, 8, 3⟩
#guard requestComplete true true true

-- Arts. 6, 11 and 12.
#guard !appliesInOutermostRegion 13
#guard appliesInOutermostRegion 9
#guard !appliesToNativeRegional 24
#guard appliesToNativeRegional 15
#guard nationalConcernMeasure 8
#guard !nationalConcernMeasure 9

-- Art. 24.
#guard reportDue 0 == ⟨2019, 6, 1⟩
#guard reportDue 1 == ⟨2025, 6, 1⟩
#guard reportDue 2 == ⟨2031, 6, 1⟩
#guard reportItems.length == 9

-- Arts. 27 and 29.
#guard mayAdopt .favourable
#guard !mayAdopt .noOpinion
#guard delegationStartYear 1 == 2020
#guard objectionMonths true == 4

-- Non-vacuity: a restricted conduct made lawful by a permit.
example : restricted testList (keepCrayfish ⟨2028, 1, 10⟩) = true ∧
    lawful [] testList (keepCrayfish ⟨2028, 1, 10⟩) research = true := by decide

end EuLaw.Environment.InvasiveSpecies
