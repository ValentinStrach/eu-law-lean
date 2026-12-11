import EuLawLean.Environment.Seveso

/-! Tests for Directive 2012/18/EU (Seveso III), text 32012L0018. -/

namespace EuLaw.Environment.Seveso

open EuLaw.Time

-- Art. 33 and Art. 31(1): dates.
#guard entryIntoForce == ⟨2012, 8, 13⟩
#guard application == ⟨2015, 6, 1⟩
#guard art30Application == ⟨2014, 2, 15⟩

-- Art. 2: scope.
#guard inScope none none
#guard !inScope (some .military) (some .processing)
#guard inScope (some .mining) (some .processing)
#guard inScope (some .landfill) (some .tailings)
#guard !inScope (some .landfill) none
#guard !inScope (some .offshoreGasStorage) (some .onshoreGasStorage)
#guard !inScope (some .pipeline) (some .onshoreGasStorage)

-- Annex I: tables.
#guard Category.H1.qq .lower == 5000
#guard Category.P3b.qq .upper == 50000000
#guard Category.E2.qq .lower == 200000
#guard Named.phosgene.qq .upper == 750
#guard Named.chlorine.entry == 10
#guard Named.propylamine.entry == 42
#guard Category.O1.group == none

-- Fixtures (kg). The Part 1 categories of named substances are inputs chosen for the tests.
/-- Annex I, Part 2, entry 10: chlorine. -/
def chlorine (kg : Nat) : Item := ⟨.named .chlorine, [], kg, false⟩
/-- Annex I, Part 2, entry 18: liquefied flammable gases. -/
def lpg (kg : Nat) (cs : List Category) : Item := ⟨.named .liquefiedFlammableGas, cs, kg, false⟩
/-- Annex I, Part 2, entry 22: methanol. -/
def methanol (kg : Nat) (cs : List Category) : Item := ⟨.named .methanol, cs, kg, false⟩
/-- Annex I, Part 1: a substance in one category. -/
def cat (c : Category) (kg : Nat) : Item := ⟨.unnamed, [c], kg, false⟩

-- Art. 3(2) and (3): a single substance, chlorine 10 t / 25 t.
#guard classify [chlorine 9999] == none
#guard classify [chlorine 10000] == some .lower
#guard classify [chlorine 24999] == some .lower
#guard classify [chlorine 25000] == some .upper
-- Liquefied flammable gases 50 t / 200 t; petroleum products 2 500 t / 25 000 t.
#guard classify [lpg 60000 []] == some .lower
#guard classify [lpg 200000 []] == some .upper
#guard classify [⟨.named .petroleumProducts, [], 3000000, false⟩] == some .lower
#guard classify [⟨.named .petroleumProducts, [], 25000000, false⟩] == some .upper
-- Ammonium nitrate, technical grade (Note 15): 350 t / 2 500 t.
#guard classify [⟨.named .ammoniumNitrate15, [], 400000, false⟩] == some .lower
#guard classify [⟨.named .ammoniumNitrate16, [], 50000, false⟩] == some .upper
-- Phosgene 0,3 t / 0,75 t.
#guard classify [⟨.named .phosgene, [], 299, false⟩] == none
#guard classify [⟨.named .phosgene, [], 750, false⟩] == some .upper

-- Note 21: propylamine 500 t / 2 000 t, but P5a quantities (10 t / 50 t) where it is in P5a.
#guard classify [⟨.named .propylamine, [], 400000, false⟩] == none
#guard classify [⟨.named .propylamine, [.P5a], 20000, false⟩] == some .lower
#guard classify [⟨.named .propylamine, [.P5a], 60000, false⟩] == some .upper
#guard classify [⟨.named .propylamine, [.P5b], 60000, false⟩] == some .lower

-- Note 6: an unnamed substance in H2 and P5a takes the lower quantity (10 t).
#guard classify [⟨.unnamed, [.H2, .P5a], 12000, false⟩] == some .lower
-- A substance in no category and not named is not a dangerous substance.
#guard classify [⟨.unnamed, [], 99000000, false⟩] == none

-- Note 4(a): health sum 3/5 + 25/50 = 1,1 for the lower tier, 0,275 for the upper tier.
#guard classify sumOnly == some .lower
-- 15/20 + 60/200 = 1,05: upper-tier by the sum.
#guard classify [cat .H1 15000, cat .H2 60000] == some .upper
#guard !(([cat .H1 15000, cat .H2 60000] : List Item).any (Item.reachesAlone .upper))
-- Note 4(b): LPG in P2 30/50 + methanol in P5c 250/500 = 1,1.
#guard classify [lpg 30000 [.P2], methanol 250000 [.P5c]] == some .lower
-- Named substances outside the groups count only on their own.
#guard classify [lpg 30000 [], methanol 250000 []] == none
-- Note 4(c): E1 60/100 + E2 100/200 = 1,1.
#guard classify [cat .E1 60000, cat .E2 100000] == some .lower
-- Section O is never summed: O1 90/100 + O3 40/50.
#guard classify [cat .O1 90000, cat .O3 40000] == none
-- The three sums are separate.
#guard classify acrossGroups == none

-- Note 3: 2 % rule. An isolated 0,1 t of H1 is ignored; 0,2 t is not.
#guard classify [cat .H1 4900, ⟨.unnamed, [.H1], 100, true⟩] == none
#guard classify [cat .H1 4900, ⟨.unnamed, [.H1], 200, true⟩] == some .lower
#guard classify [cat .H1 4900, cat .H1 100] == some .lower

-- Annex I and Note 7: categories from CLP classifications.
#guard Category.ofCLP false (.acuteTox .gas .cat3) == [.H2]
#guard Category.ofCLP false (.acuteTox .oral .cat3) == []
#guard Category.ofCLP true (.acuteTox .oral .cat3) == [.H2]
#guard Category.ofCLP false (.acuteTox .dermal .cat3) == []
#guard Category.ofCLP false (.stotSE 1) == [.H3]
#guard Category.ofCLP false (.stotSE 2) == []
#guard Category.ofCLP false (.aquaticChronic .c2) == [.E2]
#guard Category.ofCLP false (.aquaticChronic .c3) == []
#guard Category.ofCLPList false [.acuteTox .dermal .cat1, .aquaticAcute1] == [.H1, .E1]

-- Arts. 2 and 3: scope and tier together.
#guard subjectTier (some .military) none [chlorine 30000] == none
#guard subjectTier (some .mining) (some .processing) [chlorine 30000] == some .upper

-- Duties by tier.
#guard duties .lower == [.notification, .mapp]
#guard (duties .upper).contains .safetyReport
#guard !(duties .lower).contains .internalEmergencyPlan

-- Art. 3(5) to (7): status.
#guard status ⟨2010, 1, 1⟩ none == .existing
#guard status ⟨2016, 3, 1⟩ none == .new
#guard status ⟨2015, 6, 1⟩ none == .new
#guard status ⟨2000, 1, 1⟩ (some true) == .new
#guard status ⟨2000, 1, 1⟩ (some false) == .other
#guard status ⟨2018, 1, 1⟩ (some false) == .other

-- Arts. 7(2) and 8(2): existing establishments, one year from 1 June 2015 (a Wednesday in 2016).
#guard notificationDeadline [] .existing application false == some (.onDate ⟨2016, 6, 1⟩)
#guard notificationDeadline [] .new application false == some .beforeConstructionOrOperation
#guard notificationDeadline [] .existing application true == none
-- 14 March 2021 is a Sunday: the period ends on Monday 15 March 2021.
#guard notificationDeadline [] .other ⟨2020, 3, 14⟩ false == some (.onDate ⟨2021, 3, 15⟩)

-- Art. 10(3): safety report.
#guard safetyReportDeadline [] .lower .new application false == none
#guard safetyReportDeadline [] .upper .new application false ==
  some .beforeConstructionOrOperation
#guard safetyReportDeadline [] .upper .existing application false == some (.onDate ⟨2016, 6, 1⟩)
#guard safetyReportDeadline [] .upper .existing application true == none
-- 10 January 2021 is a Sunday: Monday 11 January 2021.
#guard safetyReportDeadline [] .upper .other ⟨2019, 1, 10⟩ false == some (.onDate ⟨2021, 1, 11⟩)

-- Art. 12: emergency plans.
#guard emergencyPlanDeadline [] .upper .new application false == some .beforeOperation
#guard emergencyPlanDeadline [] .upper .existing application true == none
#guard emergencyPlanDeadline [] .upper .existing application false == some (.onDate ⟨2016, 6, 1⟩)
#guard emergencyPlanDeadline [] .lower .existing application false == none
#guard externalPlanDeadline [] ⟨2023, 5, 2⟩ false == some ⟨2025, 5, 2⟩
#guard externalPlanDeadline [] ⟨2023, 5, 2⟩ true == none
#guard planTestDeadline [] ⟨2022, 9, 15⟩ == ⟨2025, 9, 15⟩

-- Arts. 8(4), 10(5) and 14(2): five years.
#guard fiveYearReview [] ⟨2021, 6, 1⟩ == ⟨2026, 6, 1⟩

-- Art. 20: inspections.
#guard siteVisitDeadline [] .upper ⟨2025, 3, 10⟩ == ⟨2026, 3, 10⟩
#guard siteVisitDeadline [] .lower ⟨2025, 3, 10⟩ == ⟨2028, 3, 10⟩
#guard nextSiteVisit [] .upper true ⟨2025, 3, 10⟩ == none
#guard nextSiteVisit [] .lower false ⟨2025, 3, 10⟩ == some ⟨2028, 3, 10⟩
#guard conclusionsDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 5, 15⟩
#guard additionalInspectionDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩

-- Art. 18(2): one year; 25 December 2026 is a public holiday here, so Monday 28 December.
#guard accidentReportDeadline [⟨2026, 12, 25⟩] ⟨2025, 12, 25⟩ == ⟨2026, 12, 28⟩

-- Arts. 21(2) and 29(1): reports.
#guard memberStateReport 0 == ⟨2019, 9, 30⟩
#guard memberStateReport 1 == ⟨2023, 9, 30⟩
#guard commissionReport 1 == ⟨2024, 9, 30⟩

-- Art. 11: a change of tier triggers a review.
#guard reviewOnModification false [chlorine 15000] [chlorine 30000]
#guard !reviewOnModification false [chlorine 15000] [chlorine 20000]
#guard reviewOnModification true [chlorine 15000] [chlorine 20000]
-- Entering the scope is not an Art. 11 change of tier.
#guard !reviewOnModification false [chlorine 5000] [chlorine 15000]

-- Art. 19(1).
#guard prohibition true false == some true
#guard prohibition false true == some false
#guard prohibition false false == none

end EuLaw.Environment.Seveso
