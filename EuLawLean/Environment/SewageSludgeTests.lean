import EuLawLean.Environment.SewageSludge

/-! Tests for Council Directive 86/278/EEC (sewage sludge in agriculture), consolidated
01986L0278-20220101. -/

namespace EuLaw.Environment.SewageSludgeTests

open EuLaw.Time
open EuLaw.Environment.SewageSludge

/-- Annex I A, I B and Art. 5(2)(b): a Member State taking the upper end of every range, with an
    uplift of 50 %, the Annex I C procedure and a three-week waiting period. -/
def laxRules : NationalRules where
  soilLimit := fun m => (soilRange m).map Range.hi
  acidSoilLimit := fun _ => none
  alkalineUpliftPct := 50
  disposalLandDerogation := false
  procedure := .metalLoad
  sludgeLimit := fun _ => none
  maxSludgeKgPerHa := 0
  waitingDays := 21
  untreatedInjectionAuthorised := false

/-- Arts. 5(2)(a), 7(a), 8 and 12: a stricter Member State: lower end of the soil ranges, cadmium
    reduced to 0,5 mg/kg on acid soil, sludge limits at the lower end, 5 t of dry matter per
    hectare per year, six weeks of waiting, injection of untreated sludge authorised. -/
def strictRules : NationalRules where
  soilLimit := fun m => (soilRange m).map Range.lo
  acidSoilLimit := fun m => if m = .cadmium then some 5 else none
  alkalineUpliftPct := 0
  disposalLandDerogation := true
  procedure := .sludgeQuantity
  sludgeLimit := fun m => (sludgeRange m).map Range.lo
  maxSludgeKgPerHa := 5000
  waitingDays := 42
  untreatedInjectionAuthorised := true

/-- Art. 7(a) and Annex I A: rules with a two-week waiting period, invalid. -/
def shortWaitRules : NationalRules := { laxRules with waitingDays := 14 }

/-- Annex I A: rules with a lead limit of 400 mg/kg, above the range, invalid. -/
def highLeadRules : NationalRules :=
  { laxRules with soilLimit := fun m => if m = .lead then some 4000 else (soilRange m).map Range.hi }

/-- Annex I A note (2): rules with a 60 % uplift, invalid. -/
def bigUpliftRules : NationalRules := { laxRules with alkalineUpliftPct := 60 }

/-- Annex I A: a neutral soil with background concentrations. -/
def cleanSoil : Soil := ⟨fun _ => 5, 65, false, false⟩

/-- Annex I A: a neutral soil with 2 mg/kg of cadmium. -/
def cadmiumSoil : Soil := ⟨fun m => if m = .cadmium then 20 else 5, 65, false, false⟩

/-- Art. 8: an acid soil (pH 5,5) with 2 mg/kg of cadmium. -/
def acidCadmiumSoil : Soil := ⟨fun m => if m = .cadmium then 20 else 5, 55, false, false⟩

/-- Annex I A note (2): an alkaline soil with 200 mg/kg of copper. -/
def alkalineCopperSoil : Soil := ⟨fun m => if m = .copper then 2000 else 5, 75, true, false⟩

/-- Annex I A note (2): an alkaline soil with 220 mg/kg of copper (over 140 x 1,5 = 210). -/
def alkalineCopperHigh : Soil := ⟨fun m => if m = .copper then 2200 else 5, 75, true, false⟩

/-- Annex I A note (2): an alkaline soil with 400 mg/kg of lead (no uplift for lead). -/
def alkalineLeadSoil : Soil := ⟨fun m => if m = .lead then 4000 else 5, 75, true, false⟩

/-- Annex I A note (1): disposal land growing feed crops, with 5 mg/kg of cadmium. -/
def disposalSoil : Soil := ⟨fun m => if m = .cadmium then 50 else 5, 65, false, true⟩

-- Art. 3.
#guard regime .domesticUrban == .directive
#guard mayBeUsed .septicTank false
#guard !mayBeUsed .otherPlant false
#guard mayBeUsed .otherPlant true

-- Art. 2(b).
#guard isTreated (some .longTermStorage) true
#guard !isTreated (some .heat) false
#guard !isTreated none true

-- Annex I: the transcribed values.
#guard soilRange .mercury == some ⟨10, 15⟩
#guard soilRange .lead == some ⟨500, 3000⟩
#guard sludgeRange .zinc == some ⟨2500, 4000⟩
#guard sludgeRange .copper == some ⟨1000, 1750⟩
#guard annualLoadLimit .cadmium == some 150
#guard annualLoadLimit .mercury == some 100
#guard annualLoadLimit .zinc == some 30000
#guard soilRange .chromium == none

-- Validity of national rules (Annex I, Art. 7(a), Art. 8, Art. 12).
#guard laxRules.valid
#guard strictRules.valid
#guard !shortWaitRules.valid
#guard !highLeadRules.valid
#guard !bigUpliftRules.valid
#guard inAnnexRange ⟨10, 30⟩ 30
#guard !inAnnexRange ⟨10, 30⟩ 31

-- Art. 5(1).
#guard !soilProhibits laxRules cleanSoil
#guard !soilProhibits laxRules cadmiumSoil
#guard soilProhibits strictRules cadmiumSoil
-- Art. 8: at pH 5,5 the strict Member State's 0,5 mg/kg cadmium limit applies.
#guard !withinSoilLimit strictRules acidCadmiumSoil .cadmium
-- At pH 6,0 the soil is not "below 6".
#guard !({ acidCadmiumSoil with pHTenths := 60 } : Soil).acid
-- Without a national reduction the ordinary limit applies on acid soil.
#guard withinSoilLimit laxRules acidCadmiumSoil .cadmium

-- Annex I A note (2): 200 mg/kg copper passes with the 50 % uplift, 220 does not.
#guard withinSoilLimit laxRules alkalineCopperSoil .copper
#guard !withinSoilLimit laxRules alkalineCopperHigh .copper
#guard !withinSoilLimit laxRules alkalineLeadSoil .lead
-- The same 200 mg/kg on neutral soil is over the 140 mg/kg limit.
#guard !withinSoilLimit laxRules { alkalineCopperSoil with consistentlyAbove7 := false } .copper

-- Annex I A note (1): the derogation lifts the prohibition on disposal land.
#guard !soilProhibits strictRules disposalSoil
#guard soilProhibits strictRules { disposalSoil with disposalLand := false }

-- Art. 5(2)(a): sludge limits and quantity.
#guard procedureAOk strictRules (fun _ => 10) 4000
#guard !procedureAOk strictRules (fun _ => 10) 6000
#guard !procedureAOk strictRules (fun m => if m = .cadmium then 25 else 10) 4000

-- Art. 5(2)(b) and Annex I C: 10-year averages.
#guard procedureBOk (fun _ => [])
#guard procedureBOk (fun m => if m = .cadmium then List.replicate 10 150 else [])
#guard !procedureBOk (fun m => if m = .cadmium then List.replicate 10 151 else [])
#guard art5_2Ok laxRules cleanSoil (fun _ => 0) 0 (fun _ => [])

-- Art. 6(a) and (b), Art. 11.
#guard treatmentOk laxRules true false
#guard !treatmentOk laxRules false true
#guard treatmentOk strictRules false true
#guard !treatmentOk strictRules false false
#guard (Plant.mk 299 true).smallDomestic
#guard !(Plant.mk 299 false).smallDomestic
#guard !informationDuty true ⟨200, true⟩
#guard informationDuty false ⟨200, true⟩
#guard informationDuty true ⟨5000, true⟩

/-- Art. 7(a): pasture spread on 1 April 2027, grazed from 15 April 2027. -/
def pastureEarly : Plot := ⟨some ⟨2027, 4, 15⟩, [], none⟩

/-- Art. 7(a): pasture spread on 1 April 2027, grazed from 22 April 2027. -/
def pasture3Weeks : Plot := ⟨some ⟨2027, 4, 22⟩, [], none⟩

/-- Art. 7(b): an orchard. -/
def orchard : Plot := ⟨none, [.fruitTree], none⟩

/-- Art. 7(b): an orchard underplanted with strawberries. -/
def orchardStrawberries : Plot := ⟨none, [.fruitTree, .otherFruit], none⟩

/-- Art. 7(c): a carrot field harvested from 1 November to 30 November 2027. -/
def carrots : Plot := ⟨none, [], some (⟨2027, 11, 1⟩, ⟨2027, 11, 30⟩)⟩

-- Art. 7(a): 14 days is too soon; 21 days is enough with a three-week period, not with six weeks.
#guard art7Prohibited 21 ⟨2027, 4, 1⟩ pastureEarly
#guard !art7Prohibited 21 ⟨2027, 4, 1⟩ pasture3Weeks
#guard art7Prohibited strictRules.waitingDays ⟨2027, 4, 1⟩ pasture3Weeks
-- Art. 7(b).
#guard !art7Prohibited 21 ⟨2027, 4, 1⟩ orchard
#guard art7Prohibited 21 ⟨2027, 4, 1⟩ orchardStrawberries
-- Art. 7(c): 31 December 2026 is outside the 10 months, 1 January 2027 inside.
#guard !art7Prohibited 21 ⟨2026, 12, 31⟩ carrots
#guard art7Prohibited 21 ⟨2027, 1, 1⟩ carrots
#guard art7Prohibited 21 ⟨2027, 11, 30⟩ carrots
#guard !art7Prohibited 21 ⟨2027, 12, 1⟩ carrots

-- Annex II A.
#guard intervalOk .standard 6
#guard !intervalOk .standard 7
#guard !intervalOk .wasteWaterChanged 6
#guard intervalOk .stableOverYear 12
#guard nextAnalysisDue .standard ⟨2027, 1, 15⟩ == some ⟨2027, 7, 15⟩
#guard nextAnalysisDue .stableOverYear ⟨2027, 1, 15⟩ == some ⟨2028, 1, 15⟩
#guard nextAnalysisDue .smallPlant ⟨2027, 1, 15⟩ == none
#guard initialAnalysisDeadline ⟨1989, 6, 17⟩ none == ⟨1990, 6, 17⟩
#guard initialAnalysisDeadline ⟨1989, 6, 17⟩ (some ⟨1995, 3, 1⟩) == ⟨1995, 9, 1⟩
#guard initialAnalysisNeeded ⟨1989, 6, 17⟩ none
#guard !initialAnalysisNeeded ⟨1989, 6, 17⟩ (some ⟨1988, 9, 1⟩)
#guard initialAnalysisNeeded ⟨1989, 6, 17⟩ (some ⟨1988, 3, 1⟩)
#guard sludgeParameters.length == 12
#guard soilParameters.length == 8
#guard Metal.zinc.negligibleFrequencyNational
#guard !Metal.cadmium.negligibleFrequencyNational
-- Annex II B(1) and II C.
#guard soilAnalysisFirst false
#guard !soilAnalysisFirst true
#guard soilSampleOk 25 50000 true
#guard !soilSampleOk 25 60000 true
#guard samplingDepth 40 == 25
#guard samplingDepth 18 == 18
#guard samplingDepth 6 == 10
#guard detectionLimitOk 3 30
#guard !detectionLimitOk 4 30

-- Art. 10 and Art. 11.
#guard publicationDeadline 2026 == ⟨2027, 8, 31⟩
#guard (recordItems true).length == 2
#guard (recordItems false).length == 5
#guard !publicationRequired true

-- Art. 13 and Art. 15a.
#guard !delegable .annexIValues
#guard delegable .annexIIC
#guard delegationPeriodEnd 1 == ⟨2028, 7, 4⟩
#guard reportDeadline 1 == ⟨2027, 10, 4⟩
#guard objectionEnd ⟨2027, 3, 10⟩ false == ⟨2027, 5, 10⟩
#guard objectionEnd ⟨2027, 3, 10⟩ true == ⟨2027, 7, 10⟩

-- Art. 16.
#guard transposed (some ⟨1989, 6, 1⟩) true
#guard !transposed (some ⟨1990, 1, 1⟩) true
#guard !transposed none true

end EuLaw.Environment.SewageSludgeTests
