import EuLawLean.InternalMarket.Fertilisers

/-!
# Regulation (EU) 2019/1009 (EU fertilising products): tests

Realistic cases run through `EuLaw.InternalMarket.Fertilisers`: the optional CE marking, the
cadmium limit for phosphate fertilisers and its 5 % P2O5 threshold, other contaminant limits,
copper and zinc, unlisted component materials, conformity assessment modules, compost, labels,
end-of-waste status and the digital labelling switch of Regulation (EU) 2024/2516.
-/

namespace EuLaw.InternalMarket.FertilisersTests

open EuLaw.Time EuLaw.InternalMarket.Fertilisers

/-! ## Scope and optional harmonisation (Arts. 1, 2) -/

-- Art. 2(2): a CE-marked NPK fertiliser is an EU fertilising product.
#guard regime {} == .euFertilisingProduct
-- Art. 41(2): the same product sold without CE marking stays under national rules.
#guard regime { ceMarked := false } == .nationalRules
-- Art. 1(1)(a): processed manure still subject to Regulation 1069/2009 is outside.
#guard regime { subjectTo1069 := true } == .outside
-- Art. 1(1)(b): a fungicide is outside.
#guard regime { plantProtection := true } == .outside

/-! ## Free movement (Art. 3) -/

-- Art. 3(1): a compliant product may not be impeded for its composition.
#guard mayImpede true .composition none 70000 == false
-- Art. 3(2): a Member State with a 2019 derogation and a 20 mg/kg P2O5 national limit may
-- refuse a phosphate fertiliser with 45 mg/kg P2O5.
def finnishStyle : CadmiumDerogation := { heldOn14July2019 := true, nationalLimit := 20000 }
#guard mayImpede true .composition (some finnishStyle) 45000 == true
#guard mayImpede true .composition (some finnishStyle) 15000 == false
-- Art. 3(2): no derogation for a Member State without one in 2019.
#guard mayImpede true .composition (some { finnishStyle with heldOn14July2019 := false }) 45000 == false
-- Art. 3(3): a rule on spreading periods is allowed; one requiring reformulation is not.
#guard useRuleAllowed true false false == true
#guard useRuleAllowed true true false == false

/-! ## Contaminant limits (Annex I) -/

-- A compound solid NPK 15-15-15 (15 % P2O5): a phosphate fertiliser.
def npkAnalysis (cdP2O5 : Nat) : Analysis :=
  { p2o5Bp := 1500, perKgP2O5 := fun | .cd => cdP2O5 | _ => 0,
    perKgDryMatter := fun | .ni => 20000 | .pb => 5000 | _ => 0,
    copper := 50000, zinc := 100000 }

def npk (cdP2O5 : Nat) : Product :=
  { pfc := .compoundSolidMacro, components := [{ name := "ammonium phosphate", cmc := some .c1 }],
    analysis := npkAnalysis cdP2O5, label := { designations := [.compoundSolidMacro] } }

-- PFC 1(C)(I) point 2(a)(ii): 60 mg Cd per kg P2O5 is the maximum; 60.001 exceeds it.
#guard (npk 60000).conforms == true
#guard (npk 60001).conforms == false
#guard (npk 59000).analysis.isPhosphate == true
-- The 5 % threshold: 4,99 % P2O5 is not a phosphate fertiliser, so 3 mg/kg dry matter applies.
#guard ({ p2o5Bp := 499 } : Analysis).isPhosphate == false
#guard ({ p2o5Bp := 500 } : Analysis).isPhosphate == true
def lowP : Product :=
  { npk 0 with analysis := { p2o5Bp := 499, perKgDryMatter := fun | .cd => 3500 | _ => 0 } }
#guard lowP.conforms == false
#guard ({ lowP with analysis := { p2o5Bp := 499, perKgDryMatter := fun | .cd => 3000 | _ => 0 } }).conforms == true
-- PFC 1(C)(I) point 2(d): nickel 100 mg/kg for an inorganic fertiliser, 50 for an organic one.
#guard limit .inorganicMacro false false .ni == some ⟨.dryMatter, 100000⟩
#guard limit .organicFertiliser false false .ni == some ⟨.dryMatter, 50000⟩
-- PFC 1(C)(I) point 2(h): perchlorate 50 mg/kg.
#guard (({ npk 50000 with analysis := { npkAnalysis 50000 with perKgDryMatter := fun | .perchlorate => 51000 | _ => 0 } }) : Product).conforms == false
-- PFC 1(C)(II): a zinc sulphate micronutrient fertiliser: cadmium measured per kg of micronutrients.
#guard limit .inorganicMicro false false .cd == some ⟨.perKgMicronutrients, 200000⟩
-- PFC 4 point 2a: nickel of a mineral growing medium for professional use is the bioavailable content.
#guard limit .growingMedium false true .ni == some ⟨.bioavailable, 50000⟩
#guard limit .growingMedium false false .ni == some ⟨.dryMatter, 50000⟩
-- PFC 5: a urease inhibitor has no contaminant limit in Annex I.
#guard limit .inhibitor true false .cd == none

/-! ## Copper and zinc -/

-- PFC 1(C)(I) point 3: 2 000 mg/kg zinc fails, unless intentionally added and declared.
#guard cuZnOk .inorganicMacro { zinc := 2000000 } == false
#guard cuZnOk .inorganicMacro { zinc := 2000000, zincAddedDeclared := true } == true
-- The exception is element by element: declaring zinc does not lift the copper limit.
#guard cuZnOk .inorganicMacro { copper := 700000, zincAddedDeclared := true } == false
-- PFC 4 point 3: copper 250 mg/kg is too much for a growing medium (200).
#guard cuZnOk .growingMedium { copper := 250000 } == false

/-! ## Component materials (Annex II) -/

-- A growing medium made of peat (CMC 1) and green-waste compost (CMC 3).
def pottingSoil : Product :=
  { pfc := .growingMedium,
    components := [{ name := "peat", cmc := some .c1 }, { name := "compost", cmc := some .c3 }],
    label := { designations := [.growingMedium] } }
#guard pottingSoil.conforms == true
-- Adding sewage sludge, which is in no CMC, makes it non-compliant.
def sludgeSoil : Product :=
  { pottingSoil with components := pottingSoil.components ++ [{ name := "sewage sludge", cmc := none }] }
#guard sludgeSoil.conforms == false
#guard mayMakeAvailable sludgeSoil == false
-- CMC 7: Rhizobium may be in a microbial plant biostimulant, not in a soil improver.
#guard cmc7Allowed .microbialBiostimulant { cmc := some .c7 } == true
#guard cmc7Allowed .organicSoilImprover { cmc := some .c7 } == false
#guard cmc7Ok .rhizobium true == true
#guard cmc7Ok (.other "Bacillus subtilis") true == false
-- CMC 8: 55 % solubility is not enough.
#guard cmc8Ok 5500 100 == false
#guard cmc8Ok 6500 600 == true

/-! ## Compost (CMC 3) -/

-- 58 °C for 14 days meets the last profile; 58 °C for 10 days meets none.
#guard compostProfileOk 58 14 == true
#guard compostProfileOk 58 10 == false
#guard compostProfileOk 72 3 == true
-- 2,8 g/kg of plastics: fine in 2025, too much from 16 July 2026.
#guard ({ plastics := 2800 } : CompostQuality).ok ⟨2025, 9, 1⟩ == true
#guard ({ plastics := 2800 } : CompostQuality).ok ⟨2026, 7, 16⟩ == false
-- Sum of impurities above 5 g/kg.
#guard ({ glass := 2500, metal := 2000, plastics := 1000 } : CompostQuality).ok ⟨2025, 1, 1⟩ == false

/-! ## PFC-specific figures -/

-- PFC 1(A)(I): a pelleted chicken manure fertiliser with 14 % organic carbon fails (15 %).
#guard pfcSpecificOk .solidOrganicFertiliser { organicCarbonBp := 1400 } == false
#guard pfcSpecificOk .solidOrganicFertiliser { organicCarbonBp := 3000 } == true
-- PFC 3(A): a soil improver with 18 % dry matter fails.
#guard pfcSpecificOk .organicSoilImprover { dryMatterBp := 1800, organicCarbonBp := 2000 } == false
-- PFC 1(C)(I)(a)(i-ii)(A): ammonium nitrate 33,5 % N: combustible 0,2 % max.
def an335 : Composition :=
  { totalNBp := 3350, nFromAmmoniumNitrateBp := 3350, combustibleCarbonBp := 20, pHTenths := 50 }
#guard ammoniumNitrateOk an335 == true
#guard ammoniumNitrateOk { an335 with combustibleCarbonBp := 30 } == false
-- Calcium ammonium nitrate 30 % N: 0,4 % allowed.
#guard ammoniumNitrateOk { an335 with totalNBp := 3000, nFromAmmoniumNitrateBp := 3000, combustibleCarbonBp := 30 } == true
-- pH 4,4 fails.
#guard ammoniumNitrateOk { an335 with pHTenths := 44 } == false
-- Annex I Part II point 6: 0,6 % unintentional phosphonates fail.
#guard phosphonatesOk { phosphonatesBp := 60 } == false

/-! ## Conformity assessment modules (Annex IV) -/

def an335Product : Product :=
  { pfc := .straightAmmoniumNitrateHighN, components := [{ cmc := some .c1 }], composition := an335,
    label := { designations := [.straightAmmoniumNitrateHighN] } }
-- Ammonium nitrate 33,5 % N: Module A1 only.
#guard moduleAllowed an335Product .A1 == true
#guard moduleAllowed an335Product .A == false
#guard moduleAllowed an335Product .D1 == false
-- NPK of CMC 1: Module A, B+C or D1.
#guard moduleAllowed (npk 10000) .A == true
#guard moduleAllowed (npk 10000) .BC == true
#guard moduleAllowed (npk 10000) .A1 == false
-- Potting soil with compost: Module D1 only.
#guard moduleAllowed pottingSoil .A == false
#guard moduleAllowed pottingSoil .BC == false
#guard moduleAllowed pottingSoil .D1 == true
-- A seaweed extract biostimulant (CMC 2): B+C, not A.
def seaweed : Product :=
  { pfc := .nonMicrobialBiostimulant, components := [{ cmc := some .c2 }],
    label := { designations := [.nonMicrobialBiostimulant] } }
#guard moduleAllowed seaweed .A == false
#guard moduleAllowed seaweed .BC == true
-- A blend with 30 % N from ammonium nitrate: Module A1 only.
#guard moduleAllowed { pfc := .blend, components := [], blendNFromAmmoniumNitrateBp := 3000 } .A1 == true
-- Notified body number after the CE marking under A1 and D1 only.
#guard Module.notifiedBodyNumber .D1 == true
#guard Module.notifiedBodyNumber .BC == false

/-! ## CE marking and economic operators -/

-- Art. 6(2): CE marking after Module A for the NPK; never for the sludge soil.
#guard mayAffixCE (npk 10000) .A true == true
#guard mayAffixCE (npk 10000) .A false == false
#guard mayAffixCE sludgeSoil .D1 true == false
-- Art. 18(3): under D1 the marking must carry the notified body's number.
#guard ({} : Marking).lawful .D1 == false
#guard ({ notifiedBodyNumberShown := true } : Marking).lawful .D1 == true
#guard ({} : Marking).lawful .A == true
-- Art. 17: an importer affixing the marking breaks Art. 30 of Regulation 765/2008.
#guard ({ affixing := { affixedBy := .importer } } : Marking).lawful .A == false
-- Art. 41: findings and response.
#guard markingFindings {} .D1 == [.notifiedBodyNumber]
#guard response (markingFindings {} .D1) false == .requireEnd
#guard response (markingFindings {} .D1) true == .restrict
#guard response [] true == .none
-- Art. 6(3): documentation placed on the market on 1 March 2024 is kept until 1 March 2029.
#guard retentionEnd ⟨2024, 3, 1⟩ == ⟨2029, 3, 1⟩
-- Art. 7(1): technical documentation cannot be delegated.
#guard Task.mandateable .drawUpTechnicalDocumentation == false
-- Art. 10, 11: an importer repackaging without its own brand writes "repackaged by".
#guard mustIndicatePackager .importer false false true == true
#guard mustIndicatePackager .importer true false true == false
-- Art. 8(2): missing technical documentation blocks the importer.
#guard ({ technicalDocumentation := false } : ImporterCheck).mayPlace == false
#guard ({} : DistributorCheck).mayMakeAvailable == true
-- Art. 13: a harmonised standard with published reference gives a presumption.
#guard presumedConforming .harmonisedStandard true false == true
#guard presumedConforming .harmonisedStandard false false == false

/-! ## Labelling (Annex III) -/

-- Point 1(a): the NPK labelled as an organic fertiliser fails.
#guard ({ npk 10000 with label := { designations := [.solidOrganicFertiliser] } } : Product).labelOk == false
-- Point 2: a second function may be claimed only if assessed.
#guard ({ pottingSoil with label := { designations := [.growingMedium, .organicSoilImprover] } } : Product).labelOk == false
#guard ({ pottingSoil with otherAssessedPFCs := [.organicSoilImprover], label := { designations := [.growingMedium, .organicSoilImprover] } } : Product).labelOk == true
-- Point 4: meat-and-bone meal (CMC 10, not manure) needs the 21-day grazing instruction.
def boneMeal : Product :=
  { pfc := .solidOrganicFertiliser, components := [{ cmc := some .c10 }],
    composition := { organicCarbonBp := 2000 }, label := { designations := [.solidOrganicFertiliser] } }
#guard boneMeal.conforms == false
#guard ({ boneMeal with label := { designations := [.solidOrganicFertiliser], grazingInstruction := true } } : Product).conforms == true
-- Point 9: "poor in chloride" with 35 g/kg chloride fails.
#guard ({ npk 10000 with analysis := { npkAnalysis 10000 with chloride := 35000000 }, label := { designations := [.compoundSolidMacro], poorInChlorideClaim := true } } : Product).labelOk == false

/-! ## End of waste (Art. 19) -/

-- Struvite recovered from waste water (CMC 12) in a compliant product ceases to be waste on the
-- day the declaration is drawn up.
def struvite : Product :=
  { pfc := .straightSolidMacro, components := [{ cmc := some .c12, wasDerivedFromWaste := true }],
    analysis := { p2o5Bp := 2800 }, label := { designations := [.straightSolidMacro] } }
#guard endOfWaste struvite (some ⟨2025, 4, 2⟩) == some ⟨2025, 4, 2⟩
#guard endOfWaste { struvite with components := [{ cmc := none, wasDerivedFromWaste := true }] } (some ⟨2025, 4, 2⟩) == none

/-! ## Dates and digital labelling -/

#guard inForce == ⟨2019, 7, 15⟩
#guard articleAppliesFrom 25 == ⟨2020, 4, 16⟩
#guard articleAppliesFrom 6 == ⟨2022, 7, 16⟩
#guard articleAppliesFrom 42 == ⟨2019, 7, 15⟩
-- Art. 52: an "EC fertiliser" placed in May 2022 may still be sold.
#guard ecFertiliserProtected ⟨2022, 5, 10⟩ == true
-- Art. 6(7) and Art. 11a: digital-only labels for bulk deliveries to traders from 1 May 2027.
#guard labelFormOk ⟨2026, 12, 1⟩ true false .digitalOnly == false
#guard labelFormOk ⟨2027, 5, 1⟩ true false .digitalOnly == true
#guard labelFormOk ⟨2027, 5, 1⟩ true true .digitalOnly == false
#guard labelFormOk ⟨2027, 5, 1⟩ true true .digitalAndPhysical == true

end EuLaw.InternalMarket.FertilisersTests
