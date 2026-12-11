import EuLawLean.Chemicals.Detergents

/-!
# Regulation (EC) No 648/2004 on detergents: tests

Realistic cases for Arts. 3 to 6, 4a, 11, 13a, 14, 15 and 16 and Annexes III, V, VIa and VII,
and for the repeal by Regulation (EU) 2026/405 (Arts. 35 to 37 of that Regulation). The
products and test results are invented for illustration; the surfactant of Annex V and its
CAS number are those of the Annex.
-/

namespace EuLaw.Chemicals.Detergents.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Chemicals.Detergents

/-! ## Annex III and Art. 4 -/

-- Linear alkylbenzene sulfonate: 73 % in the CO2 headspace test (reference method) at day 28.
def lasTest : UltimateTest := { method := .isoCO2Headspace, levelBp := 7300, days := 28 }
#guard lasTest.passes
-- Exactly 60 % passes, 59,99 % fails.
#guard ({ lasTest with levelBp := 6000 } : UltimateTest).passes
#guard !({ lasTest with levelBp := 5999 } : UltimateTest).passes
-- Same level reached only on day 29: fails.
#guard !({ lasTest with days := 29 } : UltimateTest).passes
-- Pre-adapted inoculum: does not count.
#guard !({ lasTest with preAdapted := true } : UltimateTest).passes
-- DOC die-away at 65 %: fails (70 % needed); at 72 % passes only if justified.
def docTest : UltimateTest := { method := .docDieAway, levelBp := 7200, days := 28, justified := true }
#guard docTest.passes
#guard !({ docTest with levelBp := 6500 } : UltimateTest).passes
#guard !({ docTest with justified := false } : UltimateTest).passes
#guard UltimateMethod.isoCO2Headspace.isReference && !UltimateMethod.miti.isReference

def las : Surfactant := { ultimateTests := [lasTest], primaryBp := 9500 }
#guard art4Status las == .free

-- The Annex V surfactant: fails Annex III (45 %), passes Annex II (90 %), industrial use.
def guerbetTest : UltimateTest := { method := .isoCO2Headspace, levelBp := 4500, days := 28 }
def guerbet : Surfactant :=
  { ultimateTests := [guerbetTest], primaryBp := 9000, industrialOrInstitutional := true }
#guard art4Status guerbet == .derogationRoute
-- The same surfactant in a consumer detergent: no derogation route (Art. 4(2)).
def guerbetConsumer : Surfactant := { guerbet with industrialOrInstitutional := false }
#guard art4Status guerbetConsumer == .barred
-- Primary biodegradability of 75 %: no derogation (Art. 4(3)).
def poorPrimary : Surfactant := { guerbet with primaryBp := 7500 }
#guard art4Status poorPrimary == .noDerogation
-- A later passing result suffices (Art. 9(1): one or more results).
def guerbetRetested : Surfactant := { guerbet with ultimateTests := [guerbetTest, lasTest] }
#guard art4Status guerbetRetested == .free

-- Art. 3(1): a quaternary ammonium compound listed as an active substance, used in a
-- product-type 2 disinfectant, is exempt; used as a preservative (product-type 6) it is not.
def quat : Surfactant :=
  { ultimateTests := [], primaryBp := 0, activeSubstance := true,
    biocidalUse := some .pt2, biocideStatus := .listed }
#guard art4Status quat == .exemptDisinfectant
def quatPreservative : Surfactant := { quat with biocidalUse := some .pt6 }
#guard art4Status quatPreservative == .noDerogation
def quatUnlisted : Surfactant := { quat with biocideStatus := .none }
#guard !quatUnlisted.exemptDisinfectant

/-! ## Arts. 5 and 6 -/

#guard derogationRequestDeadline == ⟨2007, 10, 8⟩
-- Art. 6(2): request on 1 October 2007 for a surfactant in use in 2005: maintained.
#guard surfactantMayBePlaced guerbet (.pending ⟨2007, 10, 1⟩ true true) ⟨2008, 5, 1⟩
-- Request on 9 October 2007: too late.
#guard !surfactantMayBePlaced guerbet (.pending ⟨2007, 10, 9⟩ true true) ⟨2008, 5, 1⟩
-- Not in use in 2005, or application invalid under Art. 5(3): no interim right.
#guard !surfactantMayBePlaced guerbet (.pending ⟨2006, 1, 10⟩ false true) ⟨2008, 5, 1⟩
#guard !surfactantMayBePlaced guerbet (.pending ⟨2006, 1, 10⟩ true false) ⟨2008, 5, 1⟩
-- No request at all: banned.
#guard !surfactantMayBePlaced guerbet .none ⟨2008, 5, 1⟩
-- Granted until 27 June 2019 (Annex V).
#guard surfactantMayBePlaced guerbet (.granted (some ⟨2019, 6, 27⟩)) ⟨2019, 6, 27⟩
#guard !surfactantMayBePlaced guerbet (.granted (some ⟨2019, 6, 27⟩)) ⟨2019, 6, 28⟩
-- Refused on 1 March 2010 with a phase-out until 1 March 2012 (two years): lawful.
#guard phaseOutLawful ⟨2010, 3, 1⟩ ⟨2012, 3, 1⟩
#guard !phaseOutLawful ⟨2010, 3, 1⟩ ⟨2012, 3, 2⟩
#guard surfactantMayBePlaced guerbet (.refused ⟨2010, 3, 1⟩ (some ⟨2012, 3, 1⟩)) ⟨2011, 6, 1⟩
#guard !surfactantMayBePlaced guerbet (.refused ⟨2010, 3, 1⟩ (some ⟨2012, 3, 1⟩)) ⟨2012, 3, 2⟩
-- A phase-out of three years is not lawful, so no placing even within it.
#guard !surfactantMayBePlaced guerbet (.refused ⟨2010, 3, 1⟩ (some ⟨2013, 3, 1⟩)) ⟨2011, 6, 1⟩
#guard !surfactantMayBePlaced guerbet (.refused ⟨2010, 3, 1⟩ none) ⟨2010, 3, 2⟩

-- Annex V.
#guard annexVAllows "147993-59-7" .bottleWashing ⟨2019, 1, 1⟩
#guard !annexVAllows "147993-59-7" .metalCleaning ⟨2019, 7, 1⟩
#guard !annexVAllows "000000-00-0" .bottleWashing ⟨2019, 1, 1⟩
#guard annexVI.isEmpty

-- Art. 5(1): fee of 2 000 euros for a processing cost of 2 500 euros.
#guard feeLawful 200000 250000 && !feeLawful 300000 250000

-- Art. 5(3): application complete on Thursday 26 June 2025; six months end on Friday
-- 26 December 2025, a holiday in the list, so the period ends on Monday 29 December 2025.
#guard (evaluationDeadline christmas2025 ⟨2025, 6, 26⟩) == ⟨2025, 12, 29⟩
#guard (infoRequestDeadline [] ⟨2025, 6, 26⟩) == ⟨2025, 9, 26⟩
-- The further-information request comes before the evaluation deadline.
#guard (infoRequestDeadline [] ⟨2025, 6, 26⟩).toDays < (evaluationDeadline [] ⟨2025, 6, 26⟩).toDays
-- Information requested on 15 January 2020: supplied on 1 December 2020 (valid) or on
-- 1 February 2021 (invalid).
#guard applicationValid [] (some ⟨2020, 1, 15⟩) (some ⟨2020, 12, 1⟩) ⟨2021, 6, 1⟩
#guard !applicationValid [] (some ⟨2020, 1, 15⟩) (some ⟨2021, 2, 1⟩) ⟨2021, 6, 1⟩
-- Not yet answered: still valid on 15 January 2021, invalid from 16 January 2021.
#guard applicationValid [] (some ⟨2020, 1, 15⟩) none ⟨2021, 1, 15⟩
#guard !applicationValid [] (some ⟨2020, 1, 15⟩) none ⟨2021, 1, 16⟩
#guard applicationValid [] none none ⟨2021, 6, 1⟩
#guard applicationComplete true true true && !applicationComplete true true false
-- Arts. 5(4) and 6(3): evaluation received on Monday 3 March 2025: 12 months end on
-- Tuesday 3 March 2026, 18 months on Thursday 3 September 2026.
#guard (commissionDeadline [] ⟨2025, 3, 3⟩ false) == ⟨2026, 3, 3⟩
#guard (commissionDeadline [] ⟨2025, 3, 3⟩ true) == ⟨2026, 9, 3⟩
-- Art. 15(2): information on Monday 2 June 2025, 90 days end on Sunday 31 August 2025, so on
-- Monday 1 September 2025.
#guard (safeguardDeadline [] ⟨2025, 6, 2⟩) == ⟨2025, 9, 1⟩

def criteria : Art6Criteria := { lowDispersive := true, specificIIOnly := true, riskSmall := true }
#guard criteria.allMet
#guard !({ criteria with lowDispersive := false } : Art6Criteria).allMet

/-! ## Phosphorus (Art. 4a, Annex VIa, Art. 14) -/

def powder : Detergent := { purpose := .laundry, forNonProfessionals := true }
def tablets : Detergent := { purpose := .automaticDishwasher, forNonProfessionals := true }
def professionalLaundry : Detergent := { purpose := .laundry, forNonProfessionals := false }
def floorCleaner : Detergent := { purpose := .other, forNonProfessionals := true }

-- Laundry: 0,45 g passes, 0,5 g and 0,52 g fail from 30 June 2013, pass the day before.
#guard phosphorusCompliant powder 450 ⟨2014, 1, 1⟩
#guard !phosphorusCompliant powder 500 ⟨2013, 6, 30⟩
#guard !phosphorusCompliant powder 520 ⟨2014, 1, 1⟩
#guard phosphorusCompliant powder 520 ⟨2013, 6, 29⟩
-- Dishwasher: 0,35 g allowed on 31 December 2016, not on 1 January 2017; 0,29 g allowed.
#guard phosphorusCompliant tablets 350 ⟨2016, 12, 31⟩
#guard !phosphorusCompliant tablets 350 ⟨2017, 1, 1⟩
#guard phosphorusCompliant tablets 290 ⟨2017, 1, 1⟩
-- Professional laundry and floor cleaners: no Union limit.
#guard phosphorusCompliant professionalLaundry 5000 ⟨2020, 1, 1⟩
#guard phosphorusCompliant floorCleaner 5000 ⟨2020, 1, 1⟩
-- Dose: 75 g of powder at 6 000 mg P/kg = 450 mg (below 0,5 g); 85 g = 510 mg.
#guard doseBelow 6000 75 500 && !doseBelow 6000 85 500
#guard standardLoadGrams (heavyDuty false) == 4500 && standardLoadGrams (heavyDuty true) == 2500
#guard referenceSoiling (heavyDuty false) == .normallySoiled
#guard mediumHardnessMicromol == 2500 && dishwasherPlaceSettings == 12

-- Art. 14(2): national limit for professional laundry detergents, if justified.
#guard nationalRuleUnlisted professionalLaundry true true
#guard !nationalRuleUnlisted powder true true
-- Art. 14(3): a national dishwasher rule in force in 2012 remains until 31 December 2016.
#guard existingRuleMayRemain tablets true ⟨2016, 12, 31⟩
#guard !existingRuleMayRemain tablets true ⟨2017, 1, 1⟩
-- Art. 14(4): new national dishwasher rule adopted in 2015: allowed; in 2017: not.
#guard newDishwasherRuleAllowed tablets ⟨2015, 1, 1⟩ true true
#guard !newDishwasherRuleAllowed tablets ⟨2017, 1, 2⟩ true true
#guard !newDishwasherRuleAllowed tablets ⟨2012, 3, 18⟩ true true
-- Art. 16: no decision otherwise, so the dishwasher limit applies.
#guard dishwasherLimitApplies false

/-! ## Labelling (Art. 11, Annex VII) -/

-- 12 % anionic surfactants: "5 % or over but less than 15 %".
#guard labelEntry .anionicSurfactants 120000 == some (.band .from5to15)
-- 0,15 % phosphonates: not declared; 3 % zeolites: "less than 5 %"; 35 % soap: "30 % and more".
#guard labelEntry .phosphonates 1500 == none
#guard labelEntry .zeolites 30000 == some (.band .lt5)
#guard labelEntry .soap 350000 == some (.band .from30)
-- Enzymes at 10 mg/kg and a preservative at 50 mg/kg: named.
#guard labelEntry .enzymes 10 == some .named
#guard labelEntry .preservationAgents 50 == some .named
-- Limonene (allergenic fragrance) at 150 mg/kg named, at 80 mg/kg and at exactly 0,01 % not.
#guard labelEntry .allergenicFragrance 150 == some .named
#guard labelEntry .allergenicFragrance 80 == none
#guard labelEntry .allergenicFragrance 100 == none
#guard labelEntry .other 500000 == none
-- Industrial product with safety data sheets, not sold to the public: no content label needed.
#guard !annexVIIARequired false true
#guard annexVIIARequired true true
-- Data sheet bands (Annex VII C).
#guard sheetBandOf 150000 == .from10 && sheetBandOf 100000 == .from10
#guard sheetBandOf 50000 == .from1to10 && sheetBandOf 5000 == .from01to1 && sheetBandOf 999 == .lt01
#guard websiteListRequired false false && !websiteListRequired true true

def fullLabel : Label :=
  { productName := true, responsibleParty := true, datasheetContact := true, content := true,
    instructions := true, website := true, dosage := true }
def labelNoDosage : Label := { fullLabel with dosage := false }
#guard labelComplete powder fullLabel
#guard !labelComplete powder labelNoDosage
#guard labelComplete floorCleaner labelNoDosage
#guard datasheetDutyMet true true 0 && !datasheetDutyMet true true 1500

/-! ## Delegated acts (Art. 13a) -/

#guard delegationPeriodEnd 0 == ⟨2017, 4, 19⟩
#guard delegationPeriodEnd 1 == ⟨2022, 4, 19⟩
#guard objectionPeriodEnd ⟨2016, 1, 15⟩ false == ⟨2016, 3, 15⟩
#guard objectionPeriodEnd ⟨2016, 1, 15⟩ true == ⟨2016, 5, 15⟩
#guard delegatedActInForce false && !delegatedActInForce true

/-! ## Placing on the market, repeal and transition -/

#guard regimeOn ⟨2005, 10, 7⟩ == .oldDirectives
#guard regimeOn ⟨2005, 10, 8⟩ == .reg648
#guard regimeOn ⟨2029, 9, 22⟩ == .reg648
#guard regimeOn ⟨2029, 9, 23⟩ == .reg2026_405
#guard applicable ⟨2026, 12, 11⟩ && !applicable ⟨2029, 9, 23⟩
-- Art. 36 of Regulation 2026/405.
#guard mayBeMadeAvailable true ⟨2029, 9, 1⟩ ⟨2040, 1, 1⟩
#guard mayBeMadeAvailable true ⟨2030, 3, 1⟩ ⟨2030, 9, 23⟩
#guard !mayBeMadeAvailable true ⟨2030, 3, 1⟩ ⟨2030, 9, 24⟩
#guard !mayBeMadeAvailable true ⟨2030, 9, 23⟩ ⟨2030, 9, 23⟩
#guard !mayBeMadeAvailable false ⟨2029, 9, 1⟩ ⟨2029, 9, 2⟩

-- REACH: 5 tonnes of a surfactant per year must be registered; 500 kg need not.
#guard !reachOk false false 5000 && reachOk false true 5000 && reachOk false false 500

-- Non-vacuity: a phosphate-free consumer laundry powder with LAS, placed in 2026.
def powderPlacement : Placement :=
  { detergent := powder, established := true, surfactants := [(las, .none)],
    phosphorusMg := 0, placed := ⟨2026, 12, 11⟩ }
#guard mayPlace powderPlacement
-- With the Guerbet surfactant and no derogation, or by a non-EU manufacturer: not allowed.
def guerbetPlacement : Placement := { powderPlacement with surfactants := [(las, .none), (guerbet, .none)] }
#guard !mayPlace guerbetPlacement
def offshorePlacement : Placement := { powderPlacement with established := false }
#guard !mayPlace offshorePlacement
-- Placed on 23 September 2029: governed by Regulation 2026/405.
def latePlacement : Placement := { powderPlacement with placed := ⟨2029, 9, 23⟩ }
#guard !mayPlace latePlacement
-- But it complies with this Regulation, so Art. 36(2) of Regulation 2026/405 lets it be made
-- available until 23 September 2030.
#guard compliant648 latePlacement
#guard transitionalPlacementAvailable latePlacement ⟨2030, 9, 23⟩
#guard !transitionalPlacementAvailable latePlacement ⟨2030, 9, 24⟩
#guard transitionalPlacementAvailable powderPlacement ⟨2045, 1, 1⟩
-- Art. 14(1): no national ban of a compliant detergent on biodegradability grounds.
#guard !nationalRestrictionAllowed true true && nationalRestrictionAllowed true false

-- Roles (Art. 2(10)).
#guard isManufacturer .importer && isManufacturer (.distributor true) && !isManufacturer (.distributor false)

end EuLaw.Chemicals.Detergents.Tests
