import EuLawLean.Programmes.CEF

/-!
# Connecting Europe Facility: tests

Worked cases for `CEF.lean` (Regulation (EU) 2021/1153, consolidated version of 24 December
2025). Amounts are in euro cents, rates in basis points; the projects and entities are
illustrative.
-/

namespace EuLaw.Programmes.CEF.Tests

open EuLaw.Time EuLaw.Programmes.CEF

/-! ## Dates (Arts. 1, 29 and 30) -/

#guard entryIntoForce == ⟨2021, 7, 14⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard repealed.length == 2
#guard governedBy1316 true
-- An action completed in March 2029 needs appropriations beyond 2027 (Art. 29(4)).
#guard appropriationsBeyond2027Allowed ⟨2029, 3, 31⟩
#guard !appropriationsBeyond2027Allowed ⟨2027, 6, 30⟩

/-! ## Budget (Art. 4 and Annex Part II) -/

#guard envelope == 3371000000000
#guard sectorAmount .transport + sectorAmount .energy + sectorAmount .digital == envelope
#guard transportAmount .cohesionFund == eur 11286000000
#guard transportAmount .heading5 == eur 1691000000
#guard climateTarget == eur 20226000000
#guard renewableReference false == eur 875700000
#guard renewableReference true == eur 1167600000
#guard technicalAssistanceCap == eur 337100000
#guard technicalAssistanceOk (eur 337100000)
#guard !technicalAssistanceOk (eur 337100001)
#guard cohesionAmountKept (eur 11286000000)
#guard !cohesionAmountKept (eur 11000000000)
#guard cohesionCompetitive == eur 3385800000
#guard transportBlendingCap == eur 1283000000
#guard partIINetworksBp .heading1 == some 6000
#guard partIINetworksBp .heading5 == none

-- Art. 4(8): national allocations bind until 31 December 2023, open calls from 1 January 2024.
#guard nationalPhase ⟨2023, 12, 31⟩ && !openPhase ⟨2023, 12, 31⟩
#guard !nationalPhase ⟨2024, 1, 1⟩ && openPhase ⟨2024, 1, 1⟩

-- Art. 4(9): a low-income Member State that transferred EUR 1 billion has EUR 490 million
-- guaranteed until the end of 2024, nothing afterwards.
#guard guaranteed true ⟨2024, 6, 1⟩ (eur 1000000000) == eur 490000000
#guard guaranteed true ⟨2025, 1, 1⟩ (eur 1000000000) == 0
#guard guaranteed false ⟨2024, 6, 1⟩ (eur 1000000000) == 0

-- Art. 4(10): a Member State that transferred EUR 1 billion may receive up to EUR 1,7 billion
-- until the end of 2025.
#guard withinCohesionCap ⟨2025, 6, 1⟩ (eur 1000000000) (eur 1700000000)
#guard !withinCohesionCap ⟨2025, 6, 1⟩ (eur 1000000000) (eur 1700000001)
#guard withinCohesionCap ⟨2026, 1, 1⟩ (eur 1000000000) (eur 2500000000)

#guard cohesionUseAllowed .transportAction
#guard !cohesionUseAllowed .blendingOperation
#guard !cohesionUseAllowed .crossSectoralWorkProgramme

/-! ## Third countries (Art. 5) -/

def norway : Country := ⟨.eeaEfta, true, none⟩
def fullAgreement : Agreement := ⟨true, true, true, true, true⟩
def noReciprocity : Agreement := ⟨true, true, true, true, false⟩
def farCountry (a : Agreement) : Country := ⟨.other, false, some a⟩

#guard associated norway
#guard associated (farCountry fullAgreement)
#guard !associated (farCountry noReciprocity)
#guard thirdCountryAssistance true true
#guard !thirdCountryAssistance false true

/-! ## Eligible actions and envelopes (Arts. 4(12), 6(2), 9, 12) -/

#guard envelopeFits .militaryMobility (.transport .dualUse)
#guard !envelopeFits .transportGeneral (.transport .dualUse)
#guard !envelopeFits .militaryMobility (.transport .coreNetwork)
#guard envelopeFits .transportCohesion (.transport .coreNetwork)
#guard envelopeFits .digital (.digital .digitalCapacities)
#guard !envelopeFits .energy (.digital .backbone)
#guard (EligibleAction.energy .crossBorderRenewable).sector == .energy
-- Blending: transport only for Art. 9(2)(b) actions, never with Cohesion Fund money.
#guard blendingAllowed .transportGeneral (.transport .telematics)
#guard !blendingAllowed .transportGeneral (.transport .coreNetwork)
#guard !blendingAllowed .transportCohesion (.transport .telematics)
#guard blendingAllowed .energy (.energy .pci)
#guard actionEligible true true true
#guard !actionEligible true true false

-- Art. 12: a dual-use upgrade costing EUR 120 million, of which EUR 90 million is needed for
-- dual use, submitted by a company with the agreement of its Member State.
def bridgeUpgrade : DualUseProposal :=
  { byMemberStates := false, byEntityInMemberState := true, memberStateAgreement := true,
    onMilitaryList := true, militaryOnly := false, cost := eur 120000000,
    dualUseLevelCost := eur 90000000 }
def militaryDepot : DualUseProposal := { bridgeUpgrade with militaryOnly := true }

#guard bridgeUpgrade.eligible
#guard bridgeUpgrade.eligibleCost == eur 90000000
#guard !militaryDepot.eligible
#guard militaryDepot.eligibleCost == 0

/-! ## Synergies (Art. 10) -/

#guard isSynergyAction [.transport, .digital, .transport]
#guard !isSynergyAction [.energy, .energy]
#guard SynergeticElements.ok ⟨eur 20000000, eur 100000000, true, true⟩
#guard !SynergeticElements.ok ⟨eur 21000000, eur 100000000, true, true⟩

/-! ## Eligible entities (Art. 11) -/

def wpOpen : WorkProgrammeRules := ⟨false, false⟩
def wpSecure : WorkProgrammeRules := ⟨true, true⟩

#guard entityEligible ⟨.memberStateEntity, true⟩ .digital wpOpen false
#guard !entityEligible ⟨.memberStateEntity, true⟩ .digital wpSecure false
#guard entityEligible ⟨.memberStateEntity, true⟩ .transport wpSecure false
#guard !entityEligible ⟨.associatedThirdCountry, false⟩ .digital wpSecure false
#guard !entityEligible ⟨.naturalPerson, false⟩ .energy wpOpen true
#guard !entityEligible ⟨.internationalOrganisation, false⟩ .energy wpOpen false
#guard entityEligible ⟨.internationalOrganisation, false⟩ .energy wpSecure false
#guard entityEligible ⟨.nonAssociatedThirdCountry, false⟩ .energy wpOpen true
-- Art. 11(4): a restricted digital call is closed to international organisations and to
-- entities in overseas countries and territories, but not to Union bodies.
#guard !entityEligible ⟨.internationalOrganisation, false⟩ .digital wpSecure false
#guard !entityEligible ⟨.overseasCountryTerritory, false⟩ .digital wpSecure false
#guard entityEligible ⟨.overseasCountryTerritory, false⟩ .digital wpOpen false
#guard entityEligible ⟨.unionBody, false⟩ .digital wpSecure false
#guard !entityEligible ⟨.nonAssociatedThirdCountry, false⟩ .digital wpSecure true
#guard !entityEligible ⟨.nonAssociatedThirdCountry, false⟩ .energy wpOpen false
#guard submissionOk false true false
#guard !submissionOk false false false

/-! ## Cross-border renewable energy projects (Art. 7, Annex Part IV) -/

-- An offshore wind farm shared by two Member States under a Directive 2018/2001 arrangement:
-- benefits EUR 400 million against costs EUR 300 million; eligible cost EUR 200 million,
-- funding gap EUR 60 million.
def windProject : RenewableProject := ⟨true, true, eur 400000000, eur 300000000⟩
def windWorks : RenewableWorks :=
  { project := windProject, cbaPerformed := true, significantSavingsEvidence := true,
    needsGrant := true, fundingGap := eur 60000000, eligibleCost := eur 200000000 }
def bigGapWorks : RenewableWorks := { windWorks with fundingGap := eur 150000000 }
def viableWorks : RenewableWorks := { windWorks with needsGrant := false }

#guard windProject.qualifies
#guard !RenewableProject.qualifies ⟨true, true, eur 300000000, eur 300000000⟩
#guard windWorks.maxGrant == eur 60000000
#guard bigGapWorks.maxGrant == eur 100000000
#guard viableWorks.maxGrant == 0
#guard cbaItems.length == 7
#guard unusedRenewableUses 2023 == [.energyPci]
#guard unusedRenewableUses 2025 == [.energyPci, .financingMechanism]
#guard selectionGroupSize 27 == 28
#guard listReviewDue ⟨2024, 4, 30⟩ == ⟨2026, 4, 30⟩
#guard keepsStatus false true
#guard !keepsStatus true true
#guard digitalPci true true

/-! ## Award criteria (Art. 14) -/

#guard awardCriteria.length == 12
#guard sectorAssessment (.energy .crossBorderRenewable) == [.renewableConditions]
#guard sectorAssessment (.digital .vhcn) == [.digitalPriorities]

/-! ## Co-financing rates (Art. 15) -/

def study (e : Envelope) : Action := { envelope := e, kind := .study }
def works (e : Envelope) : Action := { envelope := e, kind := .works }

-- Studies: 50 %, 85 % with Cohesion Fund money.
#guard maxRate (study .transportGeneral) == 5000
#guard maxRate (study .transportCohesion) == 8500
#guard maxRate (study .militaryMobility) == 5000
#guard maxRate (study .digital) == 5000

-- Transport works, Art. 4(2)(a)(i).
#guard maxRate (works .transportGeneral) == 3000
#guard maxRate { works .transportGeneral with category := .telematics } == 5000
#guard maxRate { works .transportGeneral with category := .crossBorderLink } == 3000
def cbIntegrated : Action :=
  { works .transportGeneral with category := .crossBorderLink, highIntegration := true }
def cbJointVenture : Action := { cbIntegrated with integratedManagement := true }
def cbLooseJointVenture : Action :=
  { works .transportGeneral with category := .crossBorderLink, integratedManagement := true }
def railLink : Action := { cbIntegrated with railEarmark := true }

#guard maxRate cbIntegrated == 5000
#guard maxRate cbJointVenture == 5500
-- Joint venture without high integration: no increase.
#guard maxRate cbLooseJointVenture == 3000
-- Railway earmark of Annex Part II (Art. 15(2)(d)).
#guard maxRate railLink == 8500

-- Cohesion Fund amount.
#guard maxRate (works .transportCohesion) == 8500
#guard maxRate cohesionLinkLoose == 3000
#guard maxRate cohesionJointVenture == 9000

-- Military mobility.
#guard maxRate (works .militaryMobility) == 5000
#guard maxRate { works .militaryMobility with transfer413 := true } == 8500
#guard maxRate militaryFull == 9500
-- Point (ba) conditions without an Art. 4(13) transfer change nothing.
#guard maxRate { works .militaryMobility with midTermReviewConditions := true } == 5000
#guard prefinancingOk (eur 50000000) (eur 10000000)
#guard !prefinancingOk (eur 50000000) (eur 9999999)

-- Energy and digital.
#guard maxRate (works .energy) == 5000
#guard maxRate { works .energy with energyHighImpact := true } == 7500
#guard maxRate (works .digital) == 3000
#guard maxRate { works .digital with digitalTier := .crossBorder } == 5000
#guard maxRate { works .digital with digitalTier := .gigabitDrivers } == 7500
#guard maxRate { works .digital with digitalTier := .localWirelessLowValue } == 10000

-- Outermost regions (Art. 15(6)): 70 % for works, not lowering higher rates, not for studies.
#guard maxRate { works .transportGeneral with outermost := true } == 7000
#guard maxRate { works .energy with outermost := true } == 7000
#guard maxRate { works .energy with outermost := true, energyHighImpact := true } == 7500
#guard maxRate { works .transportCohesion with outermost := true } == 8500
#guard maxRate { study .digital with outermost := true } == 5000

-- Synergy actions (Art. 15(5)).
#guard synergyRate [5000, 3000] == 6000
#guard synergyRateRelative [5000, 3000] == 5500
#guard synergyRate [10000, 3000] == 10000

-- Grants: EUR 100 million of eligible works cost.
#guard maxGrant (eur 100000000) (maxRate (works .transportCohesion)) == eur 85000000
#guard maxGrant (eur 100000000) (maxRate (works .transportGeneral)) == eur 30000000

/-! ## Eligible costs (Art. 16) -/

def works1 : CostItem := ⟨eur 1000000, true, false, false, false⟩
def landItem : CostItem := ⟨eur 500000, true, false, true, false⟩
def vatItem : CostItem := ⟨eur 210000, true, false, false, true⟩
def abroadItem : CostItem := ⟨eur 300000, false, false, false, false⟩

#guard eligibleTotal .transportGeneral [works1, landItem, vatItem, abroadItem] == eur 1000000
#guard eligibleTotal .transportCohesion [works1, landItem, vatItem, abroadItem] == eur 1500000
#guard costEligible .energy { abroadItem with thirdCountryIndispensable := true }

/-! ## Reduction (Art. 18) -/

-- A study with a starting date of 1 March 2023 must start by 1 March 2024 (a Friday).
#guard Date.ofDays (startDeadline [] .study ⟨2023, 3, 1⟩) == ⟨2024, 3, 1⟩
#guard Date.ofDays (startDeadline [] .works ⟨2023, 3, 1⟩) == ⟨2025, 3, 3⟩
#guard lateStart [] .study ⟨2023, 3, 1⟩ (some ⟨2024, 3, 4⟩) ⟨2024, 6, 1⟩
#guard !lateStart [] .works ⟨2023, 3, 1⟩ (some ⟨2024, 3, 4⟩) ⟨2024, 6, 1⟩
#guard lateStart [] .study ⟨2023, 3, 1⟩ none ⟨2024, 6, 1⟩
#guard !lateStart [] .works ⟨2023, 3, 1⟩ none ⟨2024, 6, 1⟩

/-! ## Cumulative funding and Seal of Excellence (Art. 19) -/

#guard cumulativeOk (eur 10000000) [⟨"CEF", eur 5000000, [1, 2]⟩, ⟨"ERDF", eur 3000000, [3]⟩]
#guard !cumulativeOk (eur 10000000) [⟨"CEF", eur 5000000, [1, 2]⟩, ⟨"ERDF", eur 3000000, [2]⟩]
#guard !cumulativeOk (eur 7000000) [⟨"CEF", eur 5000000, [1]⟩, ⟨"ERDF", eur 3000000, [3]⟩]
#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, true, false⟩

/-! ## Work programmes, evaluation, delegation (Arts. 20, 23 and 26) -/

#guard firstWorkProgrammesDeadline == ⟨2021, 10, 15⟩
#guard interconnectionTargetBp 2020 == some 1000
#guard interconnectionTargetBp 2030 == some 1500
#guard secondStageOpen true true && !secondStageOpen true false
#guard interimDeadline == ⟨2025, 1, 1⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard mayAdoptDelegated ⟨2028, 12, 31⟩
#guard !mayAdoptDelegated ⟨2029, 1, 1⟩
-- Notified on 2 March 2026: two months end on Saturday 2 May, so Monday 4 May 2026.
#guard Date.ofDays (objectionEnd [] ⟨2026, 3, 2⟩ false) == ⟨2026, 5, 4⟩
#guard delegatedInForce [] ⟨2026, 3, 2⟩ false false false ⟨2026, 5, 5⟩
#guard !delegatedInForce [] ⟨2026, 3, 2⟩ false false false ⟨2026, 5, 4⟩
#guard delegatedInForce [] ⟨2026, 3, 2⟩ false false true ⟨2026, 3, 20⟩
#guard !delegatedInForce [] ⟨2026, 3, 2⟩ true false false ⟨2026, 6, 1⟩

end EuLaw.Programmes.CEF.Tests
