import EuLawLean.Food.MineralWaters

/-!
# Tests for Directive 2009/54/EC (natural mineral waters)

Realistic cases for Arts. 1 to 11, 15 and 17, Annexes I to III, Commission Directive 2003/40/EC
and Commission Regulation (EU) No 115/2010.
-/

namespace EuLaw.Food.MineralWatersTests

open EuLaw.Time EuLaw.Food EuLaw.Food.MineralWaters

-- Annex I, Section I: an alpine spring meeting the definition, and a surface water that does not.
def alpine : Nature := ⟨true, true, true, true, true, true⟩
def surface : Nature := { alpine with underground := false }
#guard alpine.satisfies && !surface.satisfies

-- Art. 1(1), (2): a domestic water and an imported one with a 2024 certificate.
def domestic : Water := { extraction := .memberState, nature := alpine, recognised := true }
def imported : Water :=
  { extraction := .thirdCountry, nature := alpine, recognised := true,
    certification := some ⟨2024, 3, 1⟩ }
#guard domestic.recognisable ⟨2026, 12, 11⟩
#guard imported.recognisable ⟨2026, 12, 11⟩
-- Art. 1(2): five-year validity; the certificate lapses on 1 March 2029.
#guard imported.recognisable ⟨2029, 2, 28⟩
#guard !imported.recognisable ⟨2029, 3, 1⟩
#guard !({ imported with certification := none } : Water).recognisable ⟨2026, 12, 11⟩

-- Art. 2, Art. 1(3) and Art. 15: spa water used at source, medicinal water, export water.
#guard mayBeMarketed domestic ⟨2026, 12, 11⟩ true
#guard !mayBeMarketed { domestic with curativeAtSource := true } ⟨2026, 12, 11⟩ true
#guard !mayBeMarketed { domestic with medicinalProduct := true } ⟨2026, 12, 11⟩ true
#guard !mayBeMarketed { domestic with forExport := true } ⟨2026, 12, 11⟩ true
#guard !mayBeMarketed { domestic with recognised := false } ⟨2026, 12, 11⟩ true

-- Annex I, Section I, point 2: a pre-1980 water with 1 200 mg of solids per kg.
#guard clinicalAnalysesOptional true false 1200 30
#guard clinicalAnalysesOptional true false 400 300
#guard !clinicalAnalysesOptional true false 400 100
#guard !clinicalAnalysesOptional false true 1200 300

-- Annex II, point 2(d): tank transport authorised domestically on the reference dates.
#guard tankReferenceDate .naturalMineral = ⟨1980, 7, 17⟩
#guard tankReferenceDate .spring = ⟨1996, 12, 13⟩
#guard tankTransportAllowed true true && !tankTransportAllowed false true
#guard exploitationLawful true true true (tankTransportAllowed true true)
#guard !exploitationLawful true true true (tankTransportAllowed false true)
#guard !exploitationLawful false true false false
-- Annex II, point 3: pollution found, Art. 5 no longer met: bottling stops.
#guard mustSuspend true false && !mustSuspend true true
-- Art. 6.
#guard containerOk true && !containerOk false

-- Art. 4(1)(a): iron removal by decanting after aeration.
#guard allowed {} (.separateUnstable true)
#guard !allowed { altersEssential := true } (.separateUnstable true)
-- Art. 4(1)(b): ozone-enriched air against arsenic, notified, under Directive 2003/40, Art. 5.
#guard allowed {} (.ozoneSeparation .arsenic)
#guard allowed {} (.ozoneSeparation .manganese)
#guard !allowed { commissionConditions := false } (.ozoneSeparation .arsenic)
#guard !allowed {} (.ozoneSeparation .other)
-- Art. 4(1)(c) with Regulation 115/2010: activated alumina against fluoride.
#guard allowed {} (.separateUndesirable .fluoride)
#guard !allowed { notifiedControlled := false } (.separateUndesirable .fluoride)
#guard !allowed {} (.separateUndesirable .iron)
-- Regulation 115/2010, Art. 3(1): notified on 1 March, used on 1 June; not on 31 May.
#guard aluminaNotificationOk ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩
#guard !aluminaNotificationOk ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩
-- Art. 4(1)(d): de-gassing by vacuum (physical) but not by a chemical binder.
#guard allowed {} (.removeCO2 true false)
#guard !allowed {} (.removeCO2 false false)
-- Art. 4(2), (3): CO2 may be added; UV, chlorine and ozone disinfection, silver ions may not.
#guard allowed {} (.addCO2 false)
#guard !allowed {} (.disinfect .ultraviolet) && !allowed {} (.disinfect .chlorine)
#guard !allowed {} (.disinfect .ozone) && !allowed {} .addBacteriostatic
#guard !allowed {} .addOther
#guard !allowed { changesColonyCount := true } (.separateUnstable false)
#guard allAllowed {} [.separateUnstable true, .addCO2 true]
#guard !allAllowed {} [.separateUnstable true, .disinfect .ultraviolet]

-- Art. 5(1): counts within 12 hours of bottling at 4 °C.
#guard bottledLimitOk ⟨80, 15⟩ && !bottledLimitOk ⟨120, 15⟩ && !bottledLimitOk ⟨80, 25⟩
#guard measurementValid 10 40 && !measurementValid 14 40 && !measurementValid 10 60
#guard withinSourceGuide ⟨15, 4⟩ && !withinSourceGuide ⟨25, 4⟩
-- Art. 5(2): Pseudomonas in 250 ml, anaerobes in 100 ml (larger than 50 ml).
#guard (Finding.breach ⟨.pseudomonasAeruginosa, 250, true⟩)
#guard !(Finding.breach ⟨.sulphiteReducingAnaerobes, 100, true⟩)
#guard (Finding.breach ⟨.sulphiteReducingAnaerobes, 50, true⟩)
#guard art5_2Ok false [⟨.eColi, 250, false⟩, ⟨.faecalStreptococci, 250, false⟩]
#guard !art5_2Ok true []

def cleanBatch : Microbiology :=
  { bottled := ⟨40, 6⟩, hoursAfterBottling := 8, tempTenths := 42, pathogens := false,
    findings := [⟨.eColi, 250, false⟩, ⟨.sulphiteReducingAnaerobes, 50, false⟩],
    normalIncrease := true, organolepticDefect := false }
#guard cleanBatch.ok
#guard !({ cleanBatch with organolepticDefect := true } : Microbiology).ok
#guard !({ cleanBatch with hoursAfterBottling := 20 } : Microbiology).ok

-- Annex I, Section III and Art. 7(1): four sparkling waters and a de-gassed one.
def natural : Gas := { effervescent := true, atSource := 3000, bottled := 2950, tolerance := 100 }
def fortified : Gas := { natural with bottled := 6000 }
def carbonatedGas : Gas := { natural with foreignCO2 := true }
def still : Gas := { effervescent := false, atSource := 20, bottled := 20 }
#guard natural.category = some .naturallyCarbonated
#guard fortified.category = some .fortifiedFromSpring
#guard carbonatedGas.category = some .carbonated
#guard still.category = none
#guard salesDescription natural.category none = ["naturally carbonated natural mineral water"]
#guard salesDescription fortified.category none = ["natural mineral water fortified with gas from the spring"]
#guard decarbonation [.removeCO2 true true] = some .fully
#guard decarbonation [.removeCO2 true false] = some .partially
#guard salesDescription none (decarbonation [.removeCO2 true false]) = ["natural mineral water", "partially de-carbonated"]
#guard decarbonation [.separateUnstable false] = none

-- Art. 7(2), Directive 2003/40, Arts. 4, 6, Regulation 115/2010, Art. 4.
#guard requiredStatements [] 300 = [.analyticalComposition, .placeAndSpringName]
#guard requiredStatements [.ozoneSeparation .iron] 300 = [.analyticalComposition, .placeAndSpringName, .ozoneTreatment]
#guard (requiredStatements [.separateUndesirable .fluoride] 1400).contains .fluorideRemoval
#guard (requiredStatements [] 1800).contains .fluorideWarning
#guard !(requiredStatements [] 1500).contains .fluorideWarning
#guard labelOk [] 1800 [.analyticalComposition, .placeAndSpringName, .fluorideWarning, .fluorideContent]
#guard !labelOk [] 1800 [.analyticalComposition, .placeAndSpringName]
#guard aluminaWording = "water subjected to an authorised adsorption technique"

-- Art. 8(1), (3): place name, letter size 1,5 times (15 mm against 10 mm).
#guard placeNameOk true false && !placeNameOk false false
#guard letterSizeOk true 150 90 100 60 && !letterSizeOk true 140 90 100 60
#guard letterSizeOk false 10 10 100 100

-- Art. 8(2) with C-207/14 and C-462/23: two exits of one deposit sold as two brands.
def exitA : Exit := ⟨1, 42⟩
def exitB : Exit := ⟨1, 42⟩
#guard !singleTradeDescription [⟨exitA, "Rogla"⟩, ⟨exitB, "Donat"⟩]
#guard singleTradeDescription [⟨exitA, "Rogla"⟩, ⟨exitB, "Rogla"⟩]
-- Same deposit but different characteristics: not the same spring.
#guard singleTradeDescription [⟨exitA, "Rogla"⟩, ⟨⟨1, 43⟩, "Donat"⟩]

-- Annex III: three waters.
def veryLowWater : Analysis := { fixedResidue := 30, sodium := 2, calcium := 4 }
def richWater : Analysis :=
  { fixedResidue := 2500, bicarbonate := 1800, calcium := 400, magnesium := 110, sodium := 120 }
def salty : Analysis := { fixedResidue := 900, sodium := 250, chloride := 300, fluorideUg := 1100 }
#guard Indication.veryLowMineralContent.meets veryLowWater
#guard Indication.lowMineralContent.meets veryLowWater
#guard Indication.lowSodiumDiet.meets veryLowWater
#guard !Indication.richInMineralSalts.meets veryLowWater
#guard Indication.richInMineralSalts.meets richWater
#guard Indication.containsBicarbonate.meets richWater && Indication.containsCalcium.meets richWater
#guard Indication.containsMagnesium.meets richWater && !Indication.containsSodium.meets richWater
#guard Indication.containsSodium.meets salty && Indication.containsChloride.meets salty
#guard Indication.containsFluoride.meets salty && !Indication.lowMineralContent.meets salty
#guard Indication.acidic.meets { fixedResidue := 100, freeCO2 := 300 }
#guard Indication.containsIron.meets { fixedResidue := 100, ferrousIronUg := 1500 }
#guard Indication.containsSulphate.meets { fixedResidue := 600, sulphate := 250 }
#guard allIndications.length = 16
#guard Indication.lowSodiumDiet.wording = "Suitable for a low-sodium diet"
-- Art. 9(2): no Annex criterion for infant food: national criterion decides.
#guard Indication.infantFood.authorised veryLowWater true true
#guard !Indication.infantFood.authorised veryLowWater false true
#guard !Indication.lowMineralContent.authorised veryLowWater true false
-- C-157/14: 20 mg/l of total sodium is too much for a low-sodium diet claim.
#guard !Indication.lowSodiumDiet.authorised { fixedResidue := 200, sodium := 20 } true true
#guard Indication.lowSodiumDiet.authorised { fixedResidue := 200, sodium := 19 } true true
#guard !NutritionHealthClaims.veryLowSodium { energyKcal := 0, sodium := 1, naturalMineralWater := true }
-- Art. 9(2): disease claims; "stimulates digestion" with national authorisation.
#guard !claimAllowed .diseaseProperty veryLowWater true true true
#guard claimAllowed .nationallyAuthorisable veryLowWater false false true
#guard claimAllowed (.annexIII .veryLowMineralContent) veryLowWater false true false
-- Art. 9(1)(b): table water may not be called "mineral water".
#guard !mineralWaterTermAllowed false

-- Art. 9(4) and C-462/23: spring waters.
def springOk : SpringWater :=
  { naturalStateBottledAtSource := true, annexII := true, art5 := true, springNamed := true,
    treatmentInfo := true, art8 := true, treatments := [.separateUnstable false],
    drinkingWaterDirective := true }
#guard springOk.termAllowed {} []
#guard !({ springOk with springNamed := false } : SpringWater).termAllowed {} []
#guard !({ springOk with art8 := false } : SpringWater).termAllowed {} []
#guard !({ springOk with treatments := [.disinfect .ultraviolet] } : SpringWater).termAllowed {} []
#guard ({ springOk with treatments := [.disinfect .ultraviolet] } : SpringWater).termAllowed {} [.disinfect .ultraviolet]

-- Arts. 10, 11.
#guard !tradeMayBeImpeded true false true
#guard tradeMayBeImpeded true true true
#guard tradeMayBeImpeded false false false

-- Art. 17 and Regulation 1169/2011.
#guard Institutions.OfficialJournal.entryIntoForce published none = ⟨2009, 7, 16⟩
#guard !bottle.nutritionRequired

end EuLaw.Food.MineralWatersTests
