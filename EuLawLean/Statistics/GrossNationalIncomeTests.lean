import EuLawLean.Statistics.GrossNationalIncome

/-!
# Examples for Regulation (EU) 2019/516

Synthetic accounts in millions of euros converted to exact cents. All
observations, revisions, reviews and votes are illustrative.
-/

namespace EuLaw.Statistics.GrossNationalIncome.Tests

open EuLaw.Time EuLaw.Institutions

/-- Art. 1. Convert millions of euros to cents before computing balances. -/
private def m (x : Int) : Int := x * 100000000

/-- Art. 1(2)-(3). GDP of EUR 250 billion. Residents receive EUR 3 billion
    more in compensation than domestic producers pay. Net property income
    is minus EUR 11 billion, giving a net external deficit of EUR 8 billion.
    Domestic property flows of EUR 36 billion appear on both sides. -/
private def base : Accounts := {
  production := ⟨[m 5000, m 57000, m 163000], m 31000, m 6000⟩
  expenditure := ⟨m 177000, m 52000, m 116000, m 95000⟩
  domestic := ⟨m 122000, m 35000, m 8000, m 87000, m 14000⟩
  resident := ⟨m 125000, m 35000, m 8000, m 87000, m 14000⟩
  property := ⟨m 45000, m 56000⟩
  external := ⟨m 21000, m 29000⟩
  gdp := m 250000
  gni := m 242000
}

-- Art. 1(2)(a)-(c) and (3). Separate checks expose sign and basis errors.
#guard base.production.gdp == m 250000
#guard base.expenditure.gdp == m 250000
#guard base.domestic.total == m 250000
#guard residentGNI base.resident base.property == m 242000
#guard gniFromGDP base.gdp base.external == m 242000
#guard base.reconciled
#guard !({ base with external := ⟨m 29000, m 21000⟩ } : Accounts).reconciled
#guard !({ base with resident := base.domestic } : Accounts).reconciled
#guard !({ base with production.productSubsidies := m 5999 } : Accounts).reconciled
#guard !({ base with expenditure.imports := m 95001 } : Accounts).reconciled
#guard !({ base with domestic.grossMixedIncome := m 13999 } : Accounts).reconciled

/-- Art. 1(2)(c) and (3). A mistaken shift between the two balancing
    items of resident income escapes an aggregate-only check. -/
private def shifted : Accounts :=
  { base with
    resident.grossOperatingSurplus := m 86900
    resident.grossMixedIncome := m 14100 }

#guard residentGNI shifted.resident shifted.property == base.gni
#guard !shifted.reconciled

/-- Art. 1(3). A loss of EUR 1 billion in net taxes due to a cross-border
    payment reduces GNI, leaving the full domestic tax base in GDP. -/
private def taxOutflow : Accounts :=
  { base with
    resident.productionAndImportTaxes := m 34000
    external.payable := m 30000
    gni := m 241000 }

#guard taxOutflow.reconciled
#guard !({ taxOutflow with external.payable := m 29000 } : Accounts).reconciled

-- Art. 1(3). A surplus, balanced income and an intermediate negative
-- balance in a very open economy. Subtracting in Nat would return 60 here.
#guard gniFromGDP (m 250000) ⟨m 29000, m 21000⟩ == m 258000
#guard gniFromGDP (m 250000) ⟨m 21000, m 21000⟩ == m 250000
#guard gniFromGDP (m 50) ⟨m 60, m 70⟩ == m 40
#guard gniFromGDP (m 50) ⟨m 10, m 70⟩ == m (-10)

-- Art. 2(2). Saturday 30 September and Monday 1 October are tested
-- in different years. The 2018 reference year is first filed in 2019.
#guard timely 2022 ⟨2023, 9, 30⟩
#guard !timely 2022 ⟨2023, 10, 2⟩
#guard !timely 2028 ⟨2029, 10, 1⟩
#guard !timely 2025 ⟨2026, 9, 31⟩
#guard !timely 2025 ⟨2025, 9, 30⟩
#guard !timely 2024 ⟨2026, 9, 30⟩
#guard !timely 2018 ⟨2019, 4, 17⟩
#guard timely 2018 ⟨2019, 4, 18⟩

/-- Art. 2(2)-(3). A benchmark revision for 2022 increases both imports
    and exports, leaving GDP and GNI unchanged. -/
private def revised : Observation :=
  ⟨2022, { base with expenditure := ⟨m 177000, m 52000, m 116300, m 95300⟩ }⟩

/-- Art. 2(2). An unchanged vintage creates no duty to resubmit it. -/
private def ledger : List Comparison :=
  [⟨base, revised⟩, ⟨base, ⟨2023, base⟩⟩]

/-- Art. 2. Annual Eurostat delivery including the older correction. -/
private def filing : Delivery := {
  sent := ⟨2026, 9, 30⟩
  standard := .esa2010
  annual := ⟨2025, base⟩
  earlier := [revised]
  report := some ⟨true, [.sources], [2022]⟩
}

#guard revisions ledger == [revised]
#guard filing.compliant ledger [.sources]
#guard !({ filing with earlier := [] } : Delivery).compliant ledger [.sources]
#guard !({ filing with earlier := [⟨2022, base⟩] } : Delivery).compliant ledger [.sources]
#guard !({ filing with earlier := [revised, revised] } : Delivery).compliant ledger []
#guard !({ filing with standard := .esa95 } : Delivery).compliant ledger []
#guard !({ filing with sent := ⟨2026, 10, 1⟩ } : Delivery).compliant ledger []
#guard !({ filing with annual.year := 2024 } : Delivery).compliant ledger []
#guard !({ filing with annual.data.gni := m 258000 } : Delivery).compliant ledger []
#guard !filing.compliant ledger [.sources, .methods]
#guard !({ filing with report := some ⟨true, [.sources], []⟩ } : Delivery).compliant ledger []
#guard !({ filing with report := some ⟨false, [], []⟩ } : Delivery).compliant [] []
#guard !({ filing with report := none } : Delivery).compliant [] []
#guard ({ filing with earlier := [], report := some ⟨true, [], []⟩ } : Delivery).compliant [] []

/-- Art. 3(1)-(2). An inventory delivered through the electronic entry point. -/
private def inventory : Inventory :=
  ⟨true, .esa2010, [1,2,3,4,5,6,7,8,9,10], true, true, false, false⟩

#guard inventory.complete
#guard !({ inventory with processTables := false } : Inventory).complete
#guard !({ inventory with chapters := [1,2,3,4,5,6,7,9,10] } : Inventory).complete
#guard initialInventoryOnTime ⟨2021, 12, 31⟩
#guard !initialInventoryOnTime ⟨2022, 1, 1⟩
-- The five-year update cap applies even without a major change.
#guard updateOnTime [] ⟨2021,12,31⟩ ⟨2026,12,31⟩ ⟨2026,12,31⟩ none
#guard !updateOnTime [] ⟨2021,12,31⟩ ⟨2027,1,1⟩ ⟨2027,1,1⟩ none
-- Twelve months from 14 June 2024 end on a Saturday. The following
-- Monday is in time under Regulation 1182/71, with no supplied holidays.
#guard updateOnTime [] ⟨2021,12,31⟩ ⟨2025,6,12⟩ ⟨2025,6,16⟩ (some ⟨2024,6,14⟩)
#guard !updateOnTime [] ⟨2021,12,31⟩ ⟨2025,6,12⟩ ⟨2025,6,17⟩ (some ⟨2024,6,14⟩)

/-- Art. 3(2)-(3). Extra cost and disproportion are found, but the
    undertaking is justified on this assumed assessment. -/
private def rules : InventoryRules := ⟨true, true, true, true, true, false, true⟩

#guard rules.compliant .mayAdopt
#guard !({ rules with unjustified := true } : InventoryRules).compliant .mayAdopt
#guard !({ rules with guideWithExpertGroup := false } : InventoryRules).compliant .mustAdopt

/-- Art. 4. An opinion in 2025 does not satisfy the annual task in 2026. -/
private def group : ExpertGroup := ⟨allStates, true, true, true, [2025]⟩

#guard group.compliant 2025
#guard !group.compliant 2026
#guard !({ group with represented := allStates.erase .malta } : ExpertGroup).compliant 2025

/-- Art. 5. All five issues are considered in one verification cycle. -/
private def review : Verification := ⟨true, true, true, true, true, true, cycleIssues⟩

#guard review.complete
#guard !({ review with usesVerified := false } : Verification).complete
#guard !({ review with addressed := cycleIssues.erase .uncollectedVAT } : Verification).complete
#guard (Findings.mk true true true).satisfactory
#guard !(Findings.mk true false true).satisfactory
#guard !(Findings.mk true true false).satisfactory
#guard !(Findings.mk false true true).satisfactory
#guard measureAllowed [.dwellingServices] true true .mustAdopt
#guard !measureAllowed [] true true .mustAdopt
#guard !measureAllowed [.exhaustiveness] false true .mayAdopt

/-- Art. 6. A visit with peer assistance and an ESS transmission needed
    for verification, approved by the provider of the confidential data. -/
private def visit : Visit := {
  host := .ireland
  appropriate := true
  checksAggregatesAndComponents := true
  checksESA := true
  uses := [{ channel := .essTransmission, identifiability := .direct,
             atEurostat := true, providerApproval := true, necessary := true }]
  otherSafeguards := true
  experts := [⟨.denmark, true, true, true⟩]
}

#guard visit.permitted
#guard ({ visit with experts := [] } : Visit).permitted
#guard !({ visit with host := .denmark } : Visit).permitted
#guard !({ visit with experts := [⟨.denmark, true, false, true⟩] } : Visit).permitted
#guard !({ visit with experts := [⟨.denmark, true, true, false⟩] } : Visit).permitted
#guard !({ visit with uses := [{ channel := .release, identifiability := .direct }] }
  : Visit).permitted

-- Art. 7(2)-(3). An opposition on the last allowable day blocks renewal.
#guard (delegationReportDue 0).addMonths 9 == termEnd 0
#guard (oppositionDue 0).addMonths 3 == termEnd 0
#guard (termEnd 0).addDays 1 == termStart 1
#guard empowered 0 ⟨2024,4,17⟩ [⟨2024,1,17⟩] none
#guard !empowered 1 ⟨2024,4,18⟩ [⟨2024,1,17⟩] none
#guard empowered 1 ⟨2024,4,18⟩ [⟨2024,1,18⟩] none
#guard !empowered 2 ⟨2029,4,18⟩ [⟨2024,1,17⟩] none
#guard revocationEffective ⟨2026,1,31⟩ none == ⟨2026,2,1⟩
#guard revocationEffective ⟨2026,1,31⟩ (some ⟨2026,3,1⟩) == ⟨2026,3,1⟩
#guard !empowered 1 ⟨2026,3,1⟩ [] (some ⟨2026,3,1⟩)

/-- Art. 7(4)-(6). Hypothetical act notified on 12 January 2026.
    The ordinary period runs through 12 March, the extended one through 12 May. -/
private def act : DelegatedAct :=
  ⟨⟨2026,1,12⟩, allStates, true, false, false, .pending, .pending⟩

#guard !act.passes 1 [] none [] ⟨2026,3,12⟩
#guard act.passes 1 [] none [] ⟨2026,3,13⟩
#guard !({ act with immediateJointNotice := false } : DelegatedAct).passes 1 [] none [] ⟨2026,3,13⟩
#guard !({ act with consultedBefore := allStates.erase .spain } : DelegatedAct).passes
  1 [] none [] ⟨2026,3,13⟩
#guard !({ act with parliament := .objects ⟨2026,3,12⟩ } : DelegatedAct).cleared [] ⟨2026,3,13⟩
#guard ({ act with council := .objects ⟨2026,3,13⟩ } : DelegatedAct).cleared [] ⟨2026,3,13⟩
#guard !({ act with councilExtends := true } : DelegatedAct).cleared [] ⟨2026,5,12⟩
#guard ({ act with councilExtends := true, parliamentExtends := true } :
  DelegatedAct).cleared [] ⟨2026,5,13⟩
#guard !({ act with council := .waives ⟨2026,1,19⟩ } : DelegatedAct).cleared [] ⟨2026,1,20⟩
#guard ({ act with council := .waives ⟨2026,1,19⟩, parliament := .waives ⟨2026,1,20⟩ } :
  DelegatedAct).cleared [] ⟨2026,1,20⟩

-- Art. 8. Positive, negative and no opinion in the ESS Committee.
#guard committeeOutcome population2026 (fun _ => .inFavour) == .mustAdopt
#guard committeeOutcome population2026 (fun _ => .against) == .cannotAdopt
#guard committeeOutcome population2026 (fun _ => .abstain) == .mayAdopt

-- Arts. 9 to 11 and Annex. Both institutions, both repeals, split
-- references and provisions for which the Annex gives no counterpart.
#guard applicationReportOnTime ⟨2022,12,30⟩ ⟨2022,12,31⟩
#guard !applicationReportOnTime ⟨2022,12,31⟩ ⟨2023,1,1⟩
#guard !repealedOn .regulation1287_2003 ⟨2019,4,17⟩
#guard repealedOn .directive89_130 ⟨2019,4,18⟩
#guard repealedOn .regulation1287_2003 ⟨2019,4,18⟩
#guard successors .directive89_130 1 == [(1, some 1), (1, some 3)]
#guard successors .directive89_130 5 == [(2, some 3)]
#guard successors .directive89_130 7 == []
#guard successors .regulation1287_2003 5 (some 1) == [(5, none)]
#guard successors .regulation1287_2003 5 (some 2) == []
#guard successors .regulation1287_2003 8 == [(11, none)]

end EuLaw.Statistics.GrossNationalIncome.Tests
