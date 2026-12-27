import EuLawLean.Energy.Efficiency
import EuLawLean.Institutions.OfficialJournal

/-!
# Harmonised efficiency reference values for cogeneration: Delegated Regulation (EU) 2015/2402

Commission Delegated Regulation (EU) 2015/2402 of 12 October 2015 reviewing harmonised
efficiency reference values for separate production of electricity and heat in application of
Directive 2012/27/EU of the European Parliament and of the Council and repealing Commission
Implementing Decision 2011/877/EU, OJ L 333, 19.12.2015, p. 54.
ELI: http://data.europa.eu/eli/reg_del/2015/2402/oj. CELEX: 32015R2402.

## Version used

Consolidated version 02015R2402-20240101 (EUR-Lex, read on 25 December 2026, status "In force",
no end of validity). Its only amendment is Commission Delegated Regulation (EU) 2023/2104 of
4 July 2023 (M1, OJ L, 4.10.2023), which replaces Annexes I, II and IV from 1 January 2024
(adding the "From 2024" column, splitting G11 and O14). The Regulation was adopted under
Art. 14(10) of Directive 2012/27/EU, repealed on 12 October 2025; Art. 33(1) of Directive (EU)
2023/1791 now empowers the Commission to review "the harmonised efficiency reference values laid
down in Regulation (EU) 2015/2402", and Annex III of that Directive uses them in its primary
energy savings formula. No later delegated act replacing the values was found.

## Checked figures and rules

* Annex I: electricity reference values for the 20 fuel rows (S1 to S6, L7 to L9, G10, G11A,
  G11B, G12, G13, O14A, O14B, O15 to O18) and the three year-of-construction columns (before
  2016, 2016 to 2023, from 2024), transcribed in per mille of efficiency (44,2 % is 442); the
  "Other" rows have no value before 2016.
* Annex II: heat reference values for hot water, steam and direct use of exhaust gases, in
  percent (stored in per mille); dashes are `none`. Footnote (1): plus 5 points for steam
  without condensate return; footnote (2): direct heat values from 250 degrees C.
* Annex III: climatic correction of 0,1 point per degree C away from 15 degrees C, only for
  gaseous fuels; climate zones (Art. 2(1) second subparagraph: spread of 5 degrees C or more,
  notification; borders at least 4 degrees C apart).
* Annex IV: grid loss factors by connection voltage, off-site and on-site, weighted by the
  shares of electricity (the Annex IV example, 45,4 %, is reproduced).
* Art. 2(3): Annex III before Annex IV. Art. 3: values by year of construction for 10 years,
  then those of a unit of 10 years of age. Art. 4: heat values by year of construction only.
  Art. 5: retrofit above 50 % of the cost of a new unit. Art. 6: fuel mix weighted by energy
  input. Art. 8: entry into force on the day following publication, application 1.1.2016.

## Assumptions

* Art. 3(1) and (2): in calendar year `y`, a unit whose year of construction is `c` uses the
  column of year `max c (y - 10)`: years `c` to `c + 10` use the column of `c`, and from the
  eleventh year following `c` (year `c + 11`) the column of a unit that is 10 years old in that
  year. This also matches Annex III, point (d)(iii), of Directive (EU) 2023/1791.
* Annex III: annual average temperatures are whole degrees C (the Annex speaks of "every
  degree"); "G11" in point (b), not amended by M1, covers both G11A and G11B.
* Annex IV: the weighted mean uses the quantities of electricity consumed on site and fed into
  the grid, as in the Annex IV example. Corrected values are kept as exact fractions
  `num / den` (per mille); `roundPm` rounds half up to 0,1 point only for display.
* Art. 5: only the last retrofit counts; "exceeds 50 %" is strict.
* Art. 6: the climatic correction depends on the fuel and is applied per fuel before the
  weighting; the grid factor is fuel independent and commutes with the weighting (proved).
* Waste heat at exactly 200 degrees C fits neither O14A (> 200) nor O14B (< 200); it is left
  unclassified (`none`).

Not modelled: the review recitals, the content of Decision 2011/877/EU repealed by Art. 7,
the notification procedure for climate zones, the earlier versions of Annexes I, II and IV
(before 1.1.2024), and the alternative calculation of Annex III, point (c), of Directive (EU)
2023/1791.
-/

namespace EuLaw.Energy.CogenerationReferenceValues

open EuLaw.Time EuLaw.Energy.Efficiency

/-! ## Fuels and periods (Annexes I and II) -/

/-- Annexes I and II: the fuel categories. -/
inductive Category
  /-- Annexes I and II: solids. -/
  | solids
  /-- Annexes I and II: liquids. -/
  | liquids
  /-- Annexes I and II: gaseous. -/
  | gaseous
  /-- Annexes I and II: other. -/
  | other
  deriving DecidableEq, Repr

/-- Annexes I and II (as replaced by Delegated Regulation (EU) 2023/2104): the energy sources. -/
inductive Fuel
  /-- S1: hard coal including anthracite, bituminous coal, sub-bituminous coal, coke,
      semi-coke, pet coke. -/
  | s1
  /-- S2: lignite, lignite briquettes, oil shale. -/
  | s2
  /-- S3: peat, peat briquettes. -/
  | s3
  /-- S4: dry biomass including wood and other solid biomass (pellets, briquettes, dried
      woodchips, clean and dry waste wood, nut shells, olive and other stones). -/
  | s4
  /-- S5: other solid biomass, including all wood not under S4 and black and brown liquor. -/
  | s5
  /-- S6: municipal and industrial waste (non-renewable) and renewable or biodegradable
      waste. -/
  | s6
  /-- L7: heavy fuel oil, gas/diesel oil, other oil products. -/
  | l7
  /-- L8: bio-liquids including bio-methanol, bioethanol, bio-butanol, biodiesel, other biofuels
      and all e-liquids. -/
  | l8
  /-- L9: waste liquids including biodegradable and non-renewable waste (tallow, fat, spent
      grain). -/
  | l9
  /-- G10: natural gas, LPG, LNG and biomethane. -/
  | g10
  /-- G11A: traded hydrogen (hydrogen sold from its supplier to a cogeneration unit
      operator). -/
  | g11a
  /-- G11B: refinery gases, synthesis gas, hydrogen (by-product), e-gases. -/
  | g11b
  /-- G12: biogas produced from anaerobic digestion, landfill and sewage treatment. -/
  | g12
  /-- G13: coke oven gas, blast furnace gas, mining gas and other recovered gases (excluding
      refinery gas). -/
  | g13
  /-- O14A: waste heat, input temperature above 200 degrees C. -/
  | o14a
  /-- O14B: waste heat, input temperature below 200 degrees C. -/
  | o14b
  /-- O15: nuclear. -/
  | o15
  /-- O16: solar thermal. -/
  | o16
  /-- O17: geothermal. -/
  | o17
  /-- O18: other fuels not mentioned above. -/
  | o18
  deriving DecidableEq, Repr

/-- Annexes I and II: the category of each energy source. -/
def Fuel.category : Fuel → Category
  | .s1 | .s2 | .s3 | .s4 | .s5 | .s6 => .solids
  | .l7 | .l8 | .l9 => .liquids
  | .g10 | .g11a | .g11b | .g12 | .g13 => .gaseous
  | _ => .other

/-- Annex I, rows O14A and O14B: classification of waste heat by input temperature in degrees
    C. The text covers "> 200" and "< 200" only, so exactly 200 degrees C gives `none`. -/
def wasteHeatFuel (tempC : Nat) : Option Fuel :=
  if 200 < tempC then some .o14a else if tempC < 200 then some .o14b else none

/-- Annex I: waste heat at exactly 200 degrees C falls in neither row (a gap in the text). -/
theorem wasteHeat_200_gap : wasteHeatFuel 200 = none := by decide

/-- Annexes I and II: the year-of-construction columns. -/
inductive Period
  /-- Annexes I and II: "Before 2016". -/
  | before2016
  /-- Annexes I and II: "2016-2023". -/
  | from2016to2023
  /-- Annexes I and II: "From 2024". -/
  | from2024
  deriving DecidableEq, Repr

/-- Annexes I and II: the column of a year of construction `y`. -/
def Period.ofYear (y : Nat) : Period :=
  if y < 2016 then .before2016 else if y ≤ 2023 then .from2016to2023 else .from2024

/-- Annexes I and II: chronological rank of the columns. -/
def Period.rank : Period → Nat
  | .before2016 => 0
  | .from2016to2023 => 1
  | .from2024 => 2

/-- Annexes I and II: a later year of construction never falls in an earlier column. -/
theorem Period.ofYear_mono {a b : Nat} (h : a ≤ b) :
    (Period.ofYear a).rank ≤ (Period.ofYear b).rank := by
  unfold Period.ofYear
  (repeat' split) <;> simp [Period.rank] <;> omega

/-! ## Annex I: electricity -/

/-- Art. 1 and Annex I (as replaced by Delegated Regulation (EU) 2023/2104): harmonised
    efficiency reference value for separate production of electricity, in per mille of
    efficiency (net calorific value, ISO conditions: 15 degrees C, 1,013 bar, 60 % relative
    humidity). The "Other" rows have no value before 2016 (`none`). -/
def elecRef : Fuel → Period → Option Nat
  | .s1, .before2016 => some 442 | .s1, .from2016to2023 => some 442 | .s1, .from2024 => some 530
  | .s2, .before2016 => some 418 | .s2, .from2016to2023 => some 418 | .s2, .from2024 => some 530
  | .s3, .before2016 => some 390 | .s3, .from2016to2023 => some 390 | .s3, .from2024 => some 530
  | .s4, .before2016 => some 330 | .s4, .from2016to2023 => some 370 | .s4, .from2024 => some 370
  | .s5, .before2016 => some 250 | .s5, .from2016to2023 => some 300 | .s5, .from2024 => some 300
  | .s6, .before2016 => some 250 | .s6, .from2016to2023 => some 250 | .s6, .from2024 => some 250
  | .l7, .before2016 => some 442 | .l7, .from2016to2023 => some 442 | .l7, .from2024 => some 530
  | .l8, .before2016 => some 442 | .l8, .from2016to2023 => some 442 | .l8, .from2024 => some 442
  | .l9, .before2016 => some 250 | .l9, .from2016to2023 => some 290 | .l9, .from2024 => some 290
  | .g10, .before2016 => some 525 | .g10, .from2016to2023 => some 530
  | .g10, .from2024 => some 530
  | .g11a, .before2016 => some 442 | .g11a, .from2016to2023 => some 442
  | .g11a, .from2024 => some 530
  | .g11b, .before2016 => some 442 | .g11b, .from2016to2023 => some 442
  | .g11b, .from2024 => some 442
  | .g12, .before2016 => some 420 | .g12, .from2016to2023 => some 420
  | .g12, .from2024 => some 420
  | .g13, .before2016 => some 350 | .g13, .from2016to2023 => some 350
  | .g13, .from2024 => some 350
  | .o14a, .from2016to2023 => some 300 | .o14a, .from2024 => some 300
  | .o14b, .from2016to2023 => some 300 | .o14b, .from2024 => some 200
  | .o15, .from2016to2023 => some 330 | .o15, .from2024 => some 330
  | .o16, .from2016to2023 => some 300 | .o16, .from2024 => some 300
  | .o17, .from2016to2023 => some 195 | .o17, .from2024 => some 195
  | .o18, .from2016to2023 => some 300 | .o18, .from2024 => some 300
  | _, .before2016 => none

/-- Comparison of optional values: true unless both exist and the first is larger. -/
def optLe : Option Nat → Option Nat → Bool
  | some a, some b => decide (a ≤ b)
  | _, _ => true

/-- Annex I: for every energy source except O14B, a later column never has a lower electricity
    reference value (the comparison technology only improves). -/
theorem elecRef_mono_except_o14b (f : Fuel) (hf : f ≠ .o14b) (p q : Period)
    (h : p.rank ≤ q.rank) : optLe (elecRef f p) (elecRef f q) = true := by
  cases f <;> cases p <;> cases q <;> simp_all [Period.rank, elecRef, optLe]

/-- Annex I: O14B (waste heat below 200 degrees C) is the one row whose value falls, from
    30,0 % (2016 to 2023) to 20,0 % (from 2024). -/
theorem elecRef_o14b_falls :
    elecRef .o14b .from2024 = some 200 ∧ elecRef .o14b .from2016to2023 = some 300 := by decide

/-- Annex I: from 2024 hard coal, lignite, peat, oil, natural gas and traded hydrogen share the
    same reference value of 53,0 %. -/
theorem elecRef_2024_fuel_neutral :
    ∀ f ∈ [Fuel.s1, .s2, .s3, .l7, .g10, .g11a], elecRef f .from2024 = some 530 := by decide

/-- Annex I: no electricity reference value exceeds 53,0 %. -/
theorem elecRef_le_530 (f : Fuel) (p : Period) (v : Nat) (h : elecRef f p = some v) :
    v ≤ 530 := by
  cases f <;> cases p <;> simp [elecRef] at h <;> omega

/-- Annex I: the "Other" rows (O14A to O18) have no value before 2016; every other row has a
    value in every column. -/
theorem elecRef_isSome_iff (f : Fuel) (p : Period) :
    (elecRef f p).isSome = true ↔ ¬ (f.category = .other ∧ p = .before2016) := by
  cases f <;> cases p <;> simp [elecRef, Fuel.category]

/-! ## Annex II: heat -/

/-- Annex II: the form of the useful heat. -/
inductive HeatMedium
  /-- Annex II: hot water. -/
  | hotWater
  /-- Annex II: steam (footnote (1)). -/
  | steam
  /-- Annex II: direct use of exhaust gases (footnote (2)). -/
  | directExhaust
  deriving DecidableEq, Repr

/-- Art. 1 and Annex II (as replaced by Delegated Regulation (EU) 2023/2104): the heat values
    (hot water, steam, direct use of exhaust gases) in percent; a dash is `none`. -/
def heatRow : Fuel → Period → Option (Nat × Nat × Option Nat)
  | .s1, .before2016 => some (88, 83, some 80) | .s1, .from2016to2023 => some (88, 83, some 80)
  | .s1, .from2024 => some (92, 87, some 84)
  | .s2, .before2016 => some (86, 81, some 78) | .s2, .from2016to2023 => some (86, 81, some 78)
  | .s2, .from2024 => some (92, 87, some 84)
  | .s3, .before2016 => some (86, 81, some 78) | .s3, .from2016to2023 => some (86, 81, some 78)
  | .s3, .from2024 => some (92, 87, some 84)
  | .s4, .before2016 => some (86, 81, some 78) | .s4, .from2016to2023 => some (86, 81, some 78)
  | .s4, .from2024 => some (86, 81, some 78)
  | .s5, .before2016 => some (80, 75, some 72) | .s5, .from2016to2023 => some (80, 75, some 72)
  | .s5, .from2024 => some (80, 75, some 72)
  | .s6, .before2016 => some (80, 75, some 72) | .s6, .from2016to2023 => some (80, 75, some 72)
  | .s6, .from2024 => some (80, 75, some 72)
  | .l7, .before2016 => some (89, 84, some 81) | .l7, .from2016to2023 => some (85, 80, some 77)
  | .l7, .from2024 => some (92, 87, some 84)
  | .l8, .before2016 => some (89, 84, some 81) | .l8, .from2016to2023 => some (85, 80, some 77)
  | .l8, .from2024 => some (85, 80, some 77)
  | .l9, .before2016 => some (80, 75, some 72) | .l9, .from2016to2023 => some (75, 70, some 67)
  | .l9, .from2024 => some (75, 70, some 67)
  | .g10, .before2016 => some (90, 85, some 82)
  | .g10, .from2016to2023 => some (92, 87, some 84)
  | .g10, .from2024 => some (92, 87, some 84)
  | .g11a, .before2016 => some (89, 84, some 81)
  | .g11a, .from2016to2023 => some (90, 85, some 82)
  | .g11a, .from2024 => some (92, 87, some 84)
  | .g11b, .before2016 => some (89, 84, some 81)
  | .g11b, .from2016to2023 => some (90, 85, some 82)
  | .g11b, .from2024 => some (90, 85, some 82)
  | .g12, .before2016 => some (70, 65, some 62)
  | .g12, .from2016to2023 => some (80, 75, some 72)
  | .g12, .from2024 => some (80, 75, some 72)
  | .g13, .before2016 => some (80, 75, some 72)
  | .g13, .from2016to2023 => some (80, 75, some 72)
  | .g13, .from2024 => some (80, 75, some 72)
  | .o14a, .from2016to2023 => some (92, 87, none) | .o14a, .from2024 => some (92, 87, none)
  | .o14b, .from2016to2023 => some (92, 87, none) | .o14b, .from2024 => some (92, 87, none)
  | .o15, .from2016to2023 => some (92, 87, none) | .o15, .from2024 => some (92, 87, none)
  | .o16, .from2016to2023 => some (92, 87, none) | .o16, .from2024 => some (92, 87, none)
  | .o17, .from2016to2023 => some (92, 87, none) | .o17, .from2024 => some (92, 87, none)
  | .o18, .from2016to2023 => some (92, 87, none) | .o18, .from2024 => some (92, 87, none)
  | _, .before2016 => none

/-- Annex II: in every row the steam value is 5 points below the hot water value, and the direct
    exhaust value, where there is one, 8 points below; only the "Other" rows lack it. -/
theorem heatRow_structure (f : Fuel) (p : Period) (hw st : Nat) (de : Option Nat)
    (h : heatRow f p = some (hw, st, de)) :
    st + 5 = hw ∧ (de = some (hw - 8) ∨ (de = none ∧ f.category = .other)) := by
  cases f <;> cases p <;> simp only [heatRow, Option.some.injEq, Prod.mk.injEq, reduceCtorEq] at h
    <;> obtain ⟨rfl, rfl, rfl⟩ := h <;> decide

/-- Annex II, footnote (2): values for direct heat are used where the temperature reaches
    250 degrees C or higher. -/
def directHeatApplies (exhaustTempC : Nat) : Bool := 250 ≤ exhaustTempC

/-- Annex II with footnote (1): the heat reference value in per mille of efficiency for a fuel,
    column and medium. Where a steam plant does not account for the condensate return, the steam
    value is increased by 5 points. -/
def heatRef (f : Fuel) (p : Period) (m : HeatMedium) (noCondensateReturn : Bool) :
    Option Nat :=
  (heatRow f p).bind fun (hw, st, de) =>
    match m with
    | .hotWater => some (10 * hw)
    | .steam => some (10 * (if noCondensateReturn then st + 5 else st))
    | .directExhaust => de.map (10 * ·)

/-- Annex II, footnote (1): for steam without condensate return the reference value equals the
    hot water value. -/
theorem heatRef_steam_noCondensate (f : Fuel) (p : Period) :
    heatRef f p .steam true = heatRef f p .hotWater false := by
  cases f <;> cases p <;> rfl

/-- Annex II: no heat reference value exceeds 92 %. -/
theorem heatRef_le_920 (f : Fuel) (p : Period) (m : HeatMedium) (b : Bool) :
    optLe (heatRef f p m b) (some 920) = true := by
  cases f <;> cases p <;> cases m <;> cases b <;> decide

/-! ## Arts. 3 to 5: year of construction and the 10-year rule -/

/-- Art. 5: a retrofit of a cogeneration unit. -/
structure Retrofit where
  /-- Art. 5: investment cost of the retrofit. -/
  cost : Nat
  /-- Art. 5: investment cost of a new comparable cogeneration unit. -/
  newUnitCost : Nat
  /-- Art. 5: calendar year in which the retrofitted unit first produces electricity. -/
  firstElectricityYear : Nat
  deriving Repr, DecidableEq

/-- Art. 5: the retrofit cost exceeds 50 % of the cost of a new comparable unit (strictly). -/
def Retrofit.substantial (r : Retrofit) : Bool := r.newUnitCost < 2 * r.cost

/-- Arts. 3(3) and 5: the year of construction is the calendar year in which the unit first
    produces electricity, or that of the retrofitted unit after a substantial retrofit (only the
    last retrofit is given). -/
def yearOfConstruction (firstElectricityYear : Nat) : Option Retrofit → Nat
  | some r => if r.substantial then r.firstElectricityYear else firstElectricityYear
  | none => firstElectricityYear

/-- Art. 5: a retrofit costing exactly half of a new unit does not reset the year. -/
theorem retrofit_half_no_reset (y : Nat) (r : Retrofit) (h : r.newUnitCost = 2 * r.cost) :
    yearOfConstruction y (some r) = y := by
  simp [yearOfConstruction, Retrofit.substantial, h]

/-- Art. 3(1), (2): the year whose Annex I column applies in calendar year `y` to a unit built
    in year `c`: its own year for 10 years, then that of a unit of 10 years of age. -/
def elecRefYear (c y : Nat) : Nat := max c (y - 10)

/-- Art. 3(1): during the year of construction and the 10 years that follow, the values of the
    year of construction apply. -/
theorem elecRefYear_first_ten {c y : Nat} (h : y ≤ c + 10) : elecRefYear c y = c := by
  simp [elecRefYear]; omega

/-- Art. 3(2): from the eleventh year following the year of construction, the values of a unit
    of 10 years of age apply, each for one year. -/
theorem elecRefYear_after_ten {c y : Nat} (h : c + 11 ≤ y) : elecRefYear c y = y - 10 := by
  simp [elecRefYear]; omega

/-- Art. 3: the applicable column never moves backwards as the unit ages. -/
theorem elecRefYear_mono {c y y' : Nat} (h : y ≤ y') : elecRefYear c y ≤ elecRefYear c y' := by
  simp [elecRefYear]; omega

/-- Art. 3 and Annex I: the electricity reference value (before corrections) in calendar year
    `y` for a unit of fuel `f` built in year `c`. -/
def elecRefAt (f : Fuel) (c y : Nat) : Option Nat :=
  elecRef f (Period.ofYear (elecRefYear c y))

/-- Art. 3 and Annex I: from 2026 every unit, whatever its age and fuel, has an electricity
    reference value (the "Before 2016" column no longer applies to anyone). -/
theorem elecRefAt_isSome_from_2026 (f : Fuel) (c y : Nat) (hy : 2026 ≤ y) :
    (elecRefAt f c y).isSome = true := by
  have h16 : 2016 ≤ elecRefYear c y :=
    Nat.le_trans (by omega) (Nat.le_max_right c (y - 10))
  have hp : Period.ofYear (elecRefYear c y) ≠ .before2016 := by
    unfold Period.ofYear
    split
    · omega
    · split <;> simp
  unfold elecRefAt
  generalize Period.ofYear (elecRefYear c y) = p at hp
  cases f <;> cases p <;> simp [elecRef] at hp ⊢

/-- Art. 3 and Annex I: from 2034 every unit uses the "From 2024" column. -/
theorem elecRefAt_from_2034 (f : Fuel) (c y : Nat) (hy : 2034 ≤ y) :
    elecRefAt f c y = elecRef f .from2024 := by
  have h24 : 2024 ≤ elecRefYear c y :=
    Nat.le_trans (by omega) (Nat.le_max_right c (y - 10))
  have : Period.ofYear (elecRefYear c y) = .from2024 := by
    unfold Period.ofYear
    split
    · omega
    · split
      · omega
      · rfl
  simp [elecRefAt, this]

/-- Arts. 3 and Annex I: as a unit ages its electricity reference value never falls, except for
    O14B, so the primary energy savings test can only get harder. -/
theorem elecRefAt_aging (f : Fuel) (hf : f ≠ .o14b) (c y y' : Nat) (h : y ≤ y') :
    optLe (elecRefAt f c y) (elecRefAt f c y') = true :=
  elecRef_mono_except_o14b f hf _ _ (Period.ofYear_mono (elecRefYear_mono h))

/-- Art. 4: the heat reference value depends only on the year of construction; there is no
    10-year rule for heat. -/
def heatRefFor (f : Fuel) (c : Nat) (m : HeatMedium) (noCondensateReturn : Bool) :
    Option Nat :=
  heatRef f (Period.ofYear c) m noCondensateReturn

/-- Arts. 3 and 4: for a natural gas unit built in 2010, in 2026 the electricity value has moved
    to the 2016 to 2023 column (53,0 %), while the heat value stays in the "Before 2016" column
    (90 % for hot water). -/
theorem elec_rolls_heat_stays :
    elecRefAt .g10 2010 2026 = some 530 ∧ heatRefFor .g10 2010 .hotWater false = some 900 := by
  decide

/-! ## Art. 2 and Annex III: climatic correction -/

/-- Annex III, point (b): the ambient temperature correction applies only to gaseous fuels (G10,
    G11, G12, G13; G11 read as covering G11A and G11B). -/
def climateApplies (f : Fuel) : Bool := f.category == .gaseous

/-- Art. 2(1) and Annex III, point (a): 0,1 point (1 per mille) of efficiency lost for every
    degree C above 15 degrees C and gained for every degree below, for gaseous fuels.
    `tempC` is the annual average temperature in whole degrees C. -/
def climateCorrected (f : Fuel) (ref : Nat) (tempC : Int) : Int :=
  if climateApplies f then (ref : Int) + (15 - tempC) else ref

/-- Annex III, point (a), example: at 10 degrees C the value rises by 0,5 points. -/
theorem climate_example : climateCorrected .g10 530 10 = 535 := by decide

/-- Annex III, point (b): non-gaseous fuels are never corrected for climate. -/
theorem climate_nongaseous (f : Fuel) (hf : f.category ≠ .gaseous) (ref : Nat) (t : Int) :
    climateCorrected f ref t = ref := by
  simp [climateCorrected, climateApplies, hf]

/-- Annex III, point (a): a warmer climate never raises the reference value. -/
theorem climate_antitone (f : Fuel) (ref : Nat) {t t' : Int} (h : t ≤ t') :
    climateCorrected f ref t' ≤ climateCorrected f ref t := by
  unfold climateCorrected; split <;> omega

/-- Annex III, point (c): a climate zone between two isotherms (whole degrees C) with the
    average annual ambient temperature applied in it. -/
structure ClimateZone where
  /-- Annex III, point (c): lower bordering isotherm. -/
  lower : Int
  /-- Annex III, point (c): upper bordering isotherm. -/
  upper : Int
  /-- Annex III, point (c): average annual ambient temperature applied in the zone. -/
  average : Int
  deriving Repr, DecidableEq

/-- Art. 2(1), second subparagraph: several climate zones may be used if official data show
    differences in the annual ambient temperature of 5 degrees C or more, subject to
    notification to the Commission. -/
def zonesAllowed (warmest coldest : Int) (notified : Bool) : Bool :=
  decide (5 ≤ warmest - coldest) && notified

/-- Annex III, point (c): zones listed from warmest to coldest are valid if each zone's
    isotherms differ by at least 4 degrees C, adjacent zones share their border isotherm, and
    their applied average temperatures differ by at least 4 degrees C. -/
def validZoning : List ClimateZone → Bool
  | [] => true
  | [z] => decide (4 ≤ z.upper - z.lower)
  | z :: w :: rest => decide (4 ≤ z.upper - z.lower) && decide (w.upper = z.lower) &&
      decide (4 ≤ z.average - w.average) && validZoning (w :: rest)

/-- Annex III, point (c), example: zones 9 to 13 degrees C (average 11) and 5 to 9 degrees C
    (average 7) are valid, for a Member State ranging from 12 to 6 degrees C. -/
theorem zoning_example :
    zonesAllowed 12 6 true = true ∧ validZoning [⟨9, 13, 11⟩, ⟨5, 9, 7⟩] = true := by
  decide

/-! ## Art. 2 and Annex IV: avoided grid losses -/

/-- Annex IV: the connection voltage levels. -/
inductive VoltageBand
  /-- Annex IV: at least 345 kV. -/
  | kv345
  /-- Annex IV: at least 200 and below 345 kV. -/
  | kv200
  /-- Annex IV: at least 100 and below 200 kV. -/
  | kv100
  /-- Annex IV: at least 50 and below 100 kV. -/
  | kv50
  /-- Annex IV: at least 12 and below 50 kV. -/
  | kv12
  /-- Annex IV: at least 0,45 and below 12 kV. -/
  | kv045
  /-- Annex IV: below 0,45 kV. -/
  | low
  deriving DecidableEq, Repr

/-- Annex IV: the band of a connection voltage given in volts. -/
def VoltageBand.ofVolts (v : Nat) : VoltageBand :=
  if 345000 ≤ v then .kv345 else if 200000 ≤ v then .kv200 else if 100000 ≤ v then .kv100
  else if 50000 ≤ v then .kv50 else if 12000 ≤ v then .kv12 else if 450 ≤ v then .kv045
  else .low

/-- Annex IV (as replaced by Delegated Regulation (EU) 2023/2104): correction factor, in per
    mille, for electricity used on site (`onSite = true`) or fed into the grid (off-site). -/
def gridFactor (onSite : Bool) : VoltageBand → Nat
  | .kv345 => if onSite then 976 else 1000
  | .kv200 => if onSite then 963 else 972
  | .kv100 => if onSite then 951 else 963
  | .kv50 => if onSite then 936 else 952
  | .kv12 => if onSite then 914 else 935
  | .kv045 => if onSite then 891 else 918
  | .low => if onSite then 851 else 888

/-- Annex IV: the on-site factor is always lower than the off-site factor (on-site use avoids
    more grid losses). -/
theorem gridFactor_onSite_lt (b : VoltageBand) : gridFactor true b < gridFactor false b := by
  cases b <;> decide

/-- Annex IV: no factor exceeds 1; off-site at 345 kV or more there is no correction. -/
theorem gridFactor_le_1000 (s : Bool) (b : VoltageBand) : gridFactor s b ≤ 1000 := by
  cases s <;> cases b <;> decide

/-- Annex IV: a higher connection voltage never gives a lower factor. -/
theorem gridFactor_mono (s : Bool) {v v' : Nat} (h : v ≤ v') :
    gridFactor s (VoltageBand.ofVolts v) ≤ gridFactor s (VoltageBand.ofVolts v') := by
  cases s <;> simp only [VoltageBand.ofVolts] <;> (repeat' split) <;> simp [gridFactor] <;>
    omega

/-- Art. 2(2) and Annex IV: the weighted factor numerator, in per mille times kWh, for
    `onSite` kWh used on site and `offSite` kWh fed into the grid. -/
def weightedFactor (v onSite offSite : Nat) : Nat :=
  gridFactor true (VoltageBand.ofVolts v) * onSite +
    gridFactor false (VoltageBand.ofVolts v) * offSite

/-- Art. 2(2) and Annex IV: the grid loss corrected value as an exact fraction
    `(num, den)` in per mille, from a value `ref` in per mille. -/
def gridCorrected (ref v onSite offSite : Nat) : Nat × Nat :=
  (ref * weightedFactor v onSite offSite, 1000 * (onSite + offSite))

/-- Rounding of a fraction `num / den` (per mille) half up to a whole per mille (0,1 point),
    for display as in the Annex IV example. -/
def roundPm (num den : Nat) : Nat := (2 * num + den) / (2 * den)

/-- Annex IV: the grid loss correction never raises a reference value. -/
theorem gridCorrected_le (ref v onSite offSite : Nat) :
    (gridCorrected ref v onSite offSite).1 ≤ ref * (gridCorrected ref v onSite offSite).2 := by
  simp only [gridCorrected, weightedFactor]
  have h1 := gridFactor_le_1000 true (VoltageBand.ofVolts v)
  have h2 := gridFactor_le_1000 false (VoltageBand.ofVolts v)
  apply Nat.mul_le_mul_left
  rw [Nat.mul_add]
  exact Nat.add_le_add (Nat.mul_le_mul_right _ h1) (Nat.mul_le_mul_right _ h2)

/-- Annex IV, example: a 2020 natural gas engine at 380 V using 85 % of its electricity on site
    gets 53 % x (0,851 x 85 % + 0,888 x 15 %) = 45,4 %. -/
theorem annexIV_example :
    elecRefAt .g10 2020 2026 = some 530 ∧ gridCorrected 530 380 85 15 = (45397150, 100000) ∧
      roundPm 45397150 100000 = 454 := by decide

/-- Art. 2(3): the climatic correction (Annex III) comes before the grid correction (Annex IV).
    The order matters: correcting `ref` by `c` points and then applying a factor `f` differs from
    the reverse order whenever `c ≠ 0` and `f ≠ 1`. -/
theorem order_matters (ref c f : Int) (hc : c ≠ 0) (hf : f ≠ 1000) :
    (ref + c) * f ≠ ref * f + c * 1000 := by
  intro h
  have : c * (f - 1000) = 0 := by rw [Int.mul_sub]; rw [Int.add_mul] at h; omega
  rcases Int.mul_eq_zero.mp this with h' | h' <;> omega

/-- Art. 2 and Annex I: the corrected electricity reference value in calendar year `y`, as an
    exact fraction `(num, den)` in per mille: Annex I value by year of construction (Art. 3),
    then Annex III, then Annex IV (Art. 2(3)). -/
def elecReference (f : Fuel) (c y : Nat) (tempC : Int) (v onSite offSite : Nat) :
    Option (Nat × Nat) :=
  (elecRefAt f c y).map fun r =>
    gridCorrected (climateCorrected f r tempC).toNat v onSite offSite

/-! ## Art. 6: fuel mix -/

/-- Art. 6: numerator of the weighted mean of reference values `(value, energy input)`. -/
def mixNum (xs : List (Nat × Nat)) : Nat := (xs.map fun p => p.1 * p.2).foldr (· + ·) 0

/-- Art. 6: total energy input, the denominator of the weighted mean. -/
def mixDen (xs : List (Nat × Nat)) : Nat := (xs.map (·.2)).foldr (· + ·) 0

/-- Art. 6: the weighted mean never exceeds the largest reference value used. -/
theorem mix_le_max (xs : List (Nat × Nat)) (m : Nat) (h : ∀ p ∈ xs, p.1 ≤ m) :
    mixNum xs ≤ m * mixDen xs := by
  induction xs with
  | nil => simp [mixNum, mixDen]
  | cons p ps ih =>
    simp only [mixNum, mixDen, List.map_cons, List.foldr_cons] at *
    rw [Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right _ (h p (by simp)))
      (ih fun q hq => h q (by simp [hq]))

/-- Art. 6: the weighted mean is never below the smallest reference value used. -/
theorem min_le_mix (xs : List (Nat × Nat)) (m : Nat) (h : ∀ p ∈ xs, m ≤ p.1) :
    m * mixDen xs ≤ mixNum xs := by
  induction xs with
  | nil => simp [mixNum, mixDen]
  | cons p ps ih =>
    simp only [mixNum, mixDen, List.map_cons, List.foldr_cons] at *
    rw [Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right _ (h p (by simp)))
      (ih fun q hq => h q (by simp [hq]))

/-- Arts. 2(2) and 6: the grid factor is the same for all fuels, so applying it to each fuel's
    value before weighting or to the weighted mean gives the same result. -/
theorem mix_grid_commute (xs : List (Nat × Nat)) (w : Nat) :
    mixNum (xs.map fun p => (p.1 * w, p.2)) = mixNum xs * w := by
  induction xs with
  | nil => simp [mixNum]
  | cons p ps ih =>
    simp only [mixNum, List.map_cons, List.map_map, List.foldr_cons] at *
    rw [Nat.add_mul, ← ih, Nat.mul_right_comm]

/-! ## Link with Annex III of Directive (EU) 2023/1791: primary energy savings -/

/-- Directive (EU) 2023/1791, Annex III, points (a), (b) and (d), with Arts. 2 to 4 of this
    Regulation: whether a unit is high-efficiency cogeneration on date `d`, given its fuel, year
    of construction `c`, climate, connection, heat medium and efficiencies `h` (CHP Hη) and `e`
    (CHP Eη) in per mille. The calendar year of the 10-year rule is `d.year`. `none` when the
    tables give no value. Because Ref Eη is the fraction `num / den`, the electricity pair is
    passed as `(e x den, num)`, which is exact (`pesAtLeast_scale_elec`). -/
def highEfficiency (u : CogenFacts) (d : Date) (f : Fuel) (c : Nat) (tempC : Int)
    (v onSite offSite : Nat) (m : HeatMedium) (noCondensateReturn : Bool) (h e : Nat) :
    Option Bool := do
  let (num, den) ← elecReference f c d.year tempC v onSite offSite
  let rh ← heatRefFor f c m noCondensateReturn
  pure (isHighEfficiency u d h rh (e * den) num)

/-- Annex IV with Directive (EU) 2023/1791, Annex III, point (b): the grid loss correction never
    makes a unit fail a primary energy savings threshold it meets with the uncorrected Annex I
    value. -/
theorem grid_correction_helps {t h rh e ref v onSite offSite : Nat} (hd : 0 < onSite + offSite)
    (hp : pesAtLeast t h rh e ref = true) :
    pesAtLeast t h rh (e * (gridCorrected ref v onSite offSite).2)
      (gridCorrected ref v onSite offSite).1 = true := by
  have hk : 0 < (gridCorrected ref v onSite offSite).2 := by
    simp only [gridCorrected]; omega
  have hs := (pesAtLeast_scale_elec t h rh e ref _ hk).mpr hp
  exact pesAtLeast_antitone_refE (gridCorrected_le ref v onSite offSite) hs

/-- Art. 3 with Directive (EU) 2023/1791, Annex III: for every fuel except O14B, if a unit meets
    a savings threshold with the values of a later year, it met it with those of any earlier
    year (same efficiencies, no corrections). -/
theorem aging_never_helps {f : Fuel} (hf : f ≠ .o14b) {c y y' t h rh e a b : Nat} (hy : y ≤ y')
    (ha : elecRefAt f c y = some a) (hb : elecRefAt f c y' = some b)
    (hp : pesAtLeast t h rh e b = true) : pesAtLeast t h rh e a = true := by
  have := elecRefAt_aging f hf c y y' hy
  rw [ha, hb] at this
  simp only [optLe, decide_eq_true_eq] at this
  exact pesAtLeast_antitone_refE this hp

/-! ## Art. 8 and Delegated Regulation (EU) 2023/2104: dates -/

/-- Art. 8: publication in the Official Journal (OJ L 333, 19.12.2015). -/
def published : Date := ⟨2015, 12, 19⟩

/-- Art. 8, first paragraph: entry into force on the first day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 7, read with Art. 8, first paragraph: Implementing Decision 2011/877/EU is repealed
    from the entry into force of this Regulation (20 December 2015). -/
def decision2011_877Repealed : Date := entryIntoForce

/-- Art. 8, second paragraph: the Regulation applies from 1 January 2016. -/
def applicationDate : Date := ⟨2016, 1, 1⟩

/-- Delegated Regulation (EU) 2023/2104: the replaced Annexes I, II and IV apply from
    1 January 2024. -/
def amendment2023Application : Date := ⟨2024, 1, 1⟩

/-- Art. 8: the Regulation entered into force on 20 December 2015, before it applied. -/
theorem entryIntoForce_value :
    entryIntoForce = ⟨2015, 12, 20⟩ ∧ entryIntoForce < applicationDate := by decide

/-- Art. 8 and Annexes I and II: the "2016-2023" column starts in the year the Regulation
    applies, and the "From 2024" column in the year the 2023 amendment applies. -/
theorem columns_match_dates :
    Period.ofYear applicationDate.year = .from2016to2023 ∧
      Period.ofYear (applicationDate.year - 1) = .before2016 ∧
      Period.ofYear amendment2023Application.year = .from2024 ∧
      Period.ofYear (amendment2023Application.year - 1) = .from2016to2023 := by decide

/-- Directive (EU) 2023/1791, Arts. 33(1) and 38: the Regulation, adopted under Directive
    2012/27/EU, applied long before that Directive was repealed (12 October 2025) and is now
    referred to by the recast. -/
theorem applies_before_parent_repeal : applicationDate < repeal2012_27 := by decide

end EuLaw.Energy.CogenerationReferenceValues
