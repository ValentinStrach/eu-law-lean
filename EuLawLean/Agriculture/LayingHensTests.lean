import EuLawLean.Agriculture.LayingHens

/-!
# Tests for the protection of laying hens, Directive 1999/74/EC

Realistic cases for scope (Art. 1), definitions (Art. 2), alternative systems (Art. 4),
unenriched cages and their ban (Art. 5, C-339/13, C-351/13), enriched cages (Art. 6), the Annex
and the final provisions (Arts. 7 to 14). Lengths of equipment in mm, areas in cm2.
-/

namespace EuLaw.Agriculture.LayingHens.Tests

open EuLaw.Time
open EuLaw.Agriculture.LayingHens

/-! ## Scope and definitions -/

-- Art. 1(2): a backyard flock of 300 hens, a 350-hen farm, a 40 000-bird breeder farm.
def backyard : Establishment := ⟨300, false⟩
def smallFarm : Establishment := ⟨350, false⟩
def breederFarm : Establishment := ⟨40000, true⟩

#guard inScope backyard == false
#guard inScope smallFarm == true
#guard inScope breederFarm == false
#guard regime backyard == .generalFarmingOnly
#guard regime smallFarm == .thisDirective

-- Art. 2(2)(a): a commercial layer; a breeder hen whose eggs go to a hatchery; a pullet.
#guard Bird.isLayingHen ⟨true, true, false⟩ == true
#guard Bird.isLayingHen ⟨true, true, true⟩ == false
#guard Bird.isLayingHen ⟨true, false, false⟩ == false

-- Art. 2(2)(d): an aviary tier 40 cm wide, 10 % slope, 50 cm headroom; the same in a nest box;
-- a tier with only 40 cm headroom.
#guard Area.usable ⟨40, 1000, 50, false⟩ == true
#guard Area.usable ⟨40, 1000, 50, true⟩ == false
#guard Area.usable ⟨40, 1000, 40, false⟩ == false
-- Art. 2(2)(b) and (c): a nest box with a plastic floor; one with a wire mesh floor; wood shavings.
#guard Nest.isNest ⟨true, false⟩ == true
#guard Nest.isNest ⟨true, true⟩ == false
#guard isLitter true true == true

/-! ## Alternative systems (Art. 4) -/

-- A free-range aviary with 9 000 hens on 1 000 m2 of usable area (exactly 9 per m2), three
-- levels, 1 286 individual nests, nipple drinkers and 20 popholes giving 20 m of opening.
def aviary : AlternativeSystem :=
  { hens := 9000, newOrRebuilt := true, feederMm := 900000, drinker := .nippleOrCup,
    drinkingPoints := 900, plumbedIn := true, nests := 1286, perchMm := 1350000,
    litteredCm2 := 2250000, groundCm2 := 6000000, multiLevel := true, levels := 3,
    levelHeadroomCm := 50, openRuns := true, popholes := 20, popholeHeightCm := 40,
    popholeWidthCm := 50, popholesAlongBuilding := true, openingCm := 2000,
    runsAdequate := true, usableCm2 := 10000000 }
-- One hen too many; a fifth level; popholes 30 cm high; a group nest instead of individual nests.
def overstocked : AlternativeSystem := { aviary with hens := 9001 }
def fiveLevels : AlternativeSystem := { aviary with levels := 5 }
def lowPopholes : AlternativeSystem := { aviary with popholeHeightCm := 30 }
def groupNests : AlternativeSystem := { aviary with nests := 0, groupNestCm2 := 750000 }

#guard aviary.meetsArt4 false ⟨2026, 3, 1⟩ == true
#guard overstocked.densityOk == false
#guard overstocked.meetsArt4 false ⟨2026, 3, 1⟩ == false
#guard fiveLevels.levelsOk == false
#guard lowPopholes.runsOk == false
-- Art. 4(1)(1)(c): 75 m2 of group nest takes 9 000 hens (120 per m2).
#guard groupNests.nestsOk == true
#guard ({ groupNests with groupNestCm2 := 749000 }).nestsOk == false
#guard compliant {} {} ⟨2026, 3, 1⟩ (.alternative aviary) == true

-- Art. 4(1) and (2): an existing barn (not rebuilt) with 10 hens per m2 escapes Art. 4 in 2005
-- but not in 2007; a new barn is caught from 2002.
def oldBarn : AlternativeSystem :=
  { hens := 10000, feederMm := 1000000, troughMm := 250000, nests := 1500, perchMm := 1500000,
    litteredCm2 := 3500000, groundCm2 := 10000000, usableCm2 := 10000000,
    usableIsGround := true, appliedOn1999 := true }
#guard art4Applies false ⟨2005, 6, 1⟩ == false
#guard art4Applies false ⟨2007, 1, 1⟩ == true
#guard art4Applies true ⟨2002, 1, 1⟩ == true
#guard art4Applies true ⟨2001, 12, 31⟩ == false
#guard oldBarn.compliant false ⟨2005, 6, 1⟩ == true
#guard oldBarn.compliant false ⟨2008, 6, 1⟩ == false
-- Art. 4(1)(4): the 12 per m2 derogation, if authorised, covers it until 31 December 2011.
#guard oldBarn.compliant true ⟨2008, 6, 1⟩ == true
#guard oldBarn.compliant true ⟨2011, 12, 31⟩ == true
#guard oldBarn.compliant true ⟨2012, 1, 1⟩ == false

/-! ## Unenriched cages (Art. 5) -/

-- A battery cage for 5 hens: 2 750 cm2 (550 per hen), 50 cm trough, nipples, 40 cm high over
-- 70 % of the area, 38 cm minimum, 12 % slope.
def battery : UnenrichedCage :=
  { hens := 5, areaCm2 := 2750, troughMm := 500, nipplesOrCups := true, highShareBp := 7000,
    minHeightCm := 38, slopeBp := 1200 }
-- The same cage with a sixth hen (458 cm2 per hen, below the Art. 5(1)(1) minimum).
def crowded : UnenrichedCage := { battery with hens := 6 }

#guard battery.meetsArt5 false == true
#guard crowded.meetsArt5 false == false
-- Art. 5(1)(5): a 16 % slope on non-rectangular mesh needs the Member State's permission.
#guard ({ battery with slopeBp := 1600, nonRectangularMesh := true }).meetsArt5 false == false
#guard ({ battery with slopeBp := 1600, nonRectangularMesh := true }).meetsArt5 true == true
-- Arts. 5(1) and 12: in 2002 the crowded cage was still under Directive 88/166, not in 2003.
#guard crowded.compliant false false ⟨2002, 6, 1⟩ == true
#guard crowded.compliant false false ⟨2003, 1, 1⟩ == false
-- Art. 5(2), C-339/13 and C-351/13: the compliant battery cage is unlawful from 1 January 2012.
#guard battery.compliant false false ⟨2011, 12, 31⟩ == true
#guard battery.compliant false false ⟨2012, 1, 1⟩ == false
-- Art. 5(3): in Mayotte until 31 December 2017.
#guard battery.compliant true false ⟨2017, 12, 31⟩ == true
#guard battery.compliant true false ⟨2018, 1, 1⟩ == false
#guard newUnenrichedCageAllowed false ⟨2002, 12, 31⟩ == true
#guard newUnenrichedCageAllowed false ⟨2003, 1, 1⟩ == false
#guard newUnenrichedCageAllowed true ⟨2013, 12, 31⟩ == true
#guard newUnenrichedCageAllowed true ⟨2014, 1, 1⟩ == false
#guard mayotteEggsLawful true true == true
#guard mayotteEggsLawful false true == false
#guard compliant {} {} ⟨2026, 3, 1⟩ (.unenriched battery) == false

/-! ## Enriched cages (Art. 6) -/

-- A colony cage for 60 hens: 4.5 m2, 3.6 m2 usable, 20 cm minimum height, 9 m of perch, 7.2 m
-- of trough.
def colony : EnrichedCage :=
  { hens := 60, areaCm2 := 45000, usableCm2 := 36000, minHeightCm := 20, perchMm := 9000,
    troughMm := 7200 }
-- One hen too many; a two-hen cage of 1 500 cm2; no claw-shortening device; 80 cm aisles.
def colony61 : EnrichedCage := { colony with hens := 61 }
def tinyCage : EnrichedCage :=
  { hens := 2, areaCm2 := 1500, usableCm2 := 1200, minHeightCm := 45, perchMm := 300,
    troughMm := 240 }
def noClaw : EnrichedCage := { colony with clawShortening := false }
def narrowAisle : EnrichedCage := { colony with aisleCm := 80 }

#guard colony.meetsArt6 == true
#guard colony61.meetsArt6 == false
#guard tinyCage.meetsArt6 == false
#guard noClaw.meetsArt6 == false
#guard narrowAisle.meetsArt6 == false
#guard colony.compliant ⟨2026, 3, 1⟩ == true
#guard compliant {} {} ⟨2026, 3, 1⟩ (.enriched colony) == true
-- The 60-hen colony cage has 750 cm2 per hen against 550 cm2 in the battery cage.
#guard colony.areaCm2 / colony.hens == 750
#guard battery.areaCm2 / battery.hens == 550
#guard minAreaPerHen .unenriched < minAreaPerHen .enriched

/-! ## Annex -/

-- Annex, point 8: beak trimming at 7 days by qualified staff; at 12 days; without authorisation.
#guard BeakTrimming.lawful ⟨true, true, 7, true⟩ == true
#guard BeakTrimming.lawful ⟨true, true, 12, true⟩ == false
#guard BeakTrimming.lawful ⟨false, true, 7, true⟩ == false
-- Annex, point 1: a farm where the hens are not inspected every day.
#guard compliant {} { inspectionsPerDay := 0 } ⟨2026, 3, 1⟩ (.enriched colony) == false
-- Annex, point 4: dead hens left for two days.
#guard compliant {} { deadRemovedDaily := false } ⟨2026, 3, 1⟩ (.alternative aviary) == false

/-! ## Final provisions -/

-- Art. 7: an unregistered 20 000-hen farm; the backyard flock needs no registration.
#guard registrationOk ⟨20000, false⟩ false false == false
#guard registrationOk ⟨20000, false⟩ true true == true
#guard registrationOk backyard false false == true
-- Art. 8(2): the report on 2025 is due by 31 August 2026.
#guard reportDeadline 2025 = ⟨2026, 8, 31⟩
-- Art. 10: proposals submitted on 1 January 2005 call for Council action by 1 January 2006.
#guard councilDeadline ⟨2005, 1, 1⟩ = ⟨2006, 1, 1⟩
-- Art. 12: Directive 88/166 until 31 December 2002, Art. 5 from 1 January 2003.
#guard cageRules ⟨2002, 12, 31⟩ == .dir88_166
#guard cageRules ⟨2003, 1, 1⟩ == .art5
-- Art. 14: in force on 3 August 1999.
#guard inForce = ⟨1999, 8, 3⟩
-- Art. 13(2): a national ban on enriched cages respecting the Treaty, notified.
#guard stricterNationalRuleAllowed true true == true

end EuLaw.Agriculture.LayingHens.Tests
