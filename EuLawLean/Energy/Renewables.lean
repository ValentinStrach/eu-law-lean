import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.Governance

/-!
# Renewable Energy Directive (EU) 2018/2001 (RED II as amended by RED III)

Directive (EU) 2018/2001 of the European Parliament and of the Council of 11 December 2018 on
the promotion of the use of energy from renewable sources (recast), OJ L 328, 21.12.2018, p. 82,
ELI <http://data.europa.eu/eli/dir/2018/2001/oj>.

Version used: consolidated text 02018L2001-20240716 (CELLAR), which includes Commission
Delegated Regulation (EU) 2022/759 (Annex VII, heat pumps used for cooling), Directive (EU)
2023/2413 (RED III: new targets, permit-granting Articles 15b to 16f, Articles 22a, 22b, new
Articles 25 to 27 and 29(10)), Commission Delegated Directive (EU) 2024/1405 (Annex IX) and
Directive (EU) 2024/1711 (electricity market design). CELLAR records no later amending act or
corrigendum. The transposition dates of Directive 2023/2413 itself are in that Directive, not
in the consolidated text; they were not checked and are not modelled. Pending proposals were not
checked against their text; none is modelled.

Shares, targets and percentages are in basis points (1 % = 100). Energy amounts are plain
natural numbers in any one unit (for instance TJ). Article 23(2), point (a), is deleted.

## Checked figures and rules

* Art. 3(1): binding Union target of at least 42,5 % in 2030 (reused from
  `Governance.unionTarget2030`), collective endeavour of 45 %, indicative 5 % of newly installed
  capacity from innovative technology. Art. 3(3): order of priorities for woody biomass;
  Art. 3(3a): derogations; Art. 3(3c): no direct support for roundwood or for incineration of
  waste without separate collection; Art. 3(3d): support for forest biomass in electricity-only
  installations. Art. 3(4): from 1 January 2021 the national share may not fall below the
  baseline, the 2020 target of Annex I, Part A (also its 2005 column).
* Art. 7: gross final consumption of renewable energy as the sum of electricity, heating and
  cooling and transport (Art. 7(1)); electricity excludes pumped storage and electricity used
  for RFNBOs (Art. 7(2)); cooperation adjustments (Art. 7(5), second subparagraph); aviation
  counted at most 6,18 % of gross final consumption, 4,12 % for Cyprus and Malta (Art. 7(5),
  third subparagraph). Art. 7 has no multipliers: they are in Art. 27(2).
* Art. 15a(1), (2): indicative 49 % in buildings in 2030; waste heat and cold counted up to
  20 % of the national share, the share then rising by half of what is counted.
* Arts. 15b(1), 15c(1), 15e(2), (3): mapping by 21 May 2025, acceleration area plans by
  21 February 2026, infrastructure areas designated before 20 November 2023, screening within
  30 days.
* Art. 16(2): completeness acknowledged within 30 days (acceleration areas) or 45 days
  (outside); Art. 16(3): electronic procedures by 21 November 2025; Art. 16(8): excluded periods.
* Art. 16a(1), (2): 12 months in acceleration areas (offshore 2 years, extension up to
  6 months); repowering, new plants under 150 kW and co-located storage 6 months (offshore wind
  12 months; extension 3 or 6 months). Art. 16a(4): screening 45 days, 30 days for plants under
  150 kW and repowering. Art. 16a(5): assessment within 6 months, extensible by 6 months.
  Art. 16a(6): tacit approval of intermediary steps.
* Art. 16b(1), (2): outside acceleration areas 2 years (offshore 3 years, extension up to
  6 months); repowering, under 150 kW and co-located storage 12 months (offshore 2 years,
  extension up to 3 months).
* Art. 16c(1): grid connection of a repowering that raises capacity by at most 15 % within
  3 months; Art. 16c(3): solar repowering without additional space exempt from screening.
* Art. 16d: solar equipment on artificial structures 3 months; 100 kW or less one month with
  tacit grant, threshold lowerable but above 10,8 kW.
* Art. 16e: heat pumps below 50 MW one month, ground source 3 months; grid connection within two
  weeks for up to 12 kW, or up to 50 kW for self-consumers whose generation is at least 60 % of
  the heat pump's capacity.
* Art. 16f: overriding public interest presumed from 21 February 2024 until climate neutrality.
* Art. 22a(1): industry indicative increase of 1,6 percentage points a year (waste heat up to
  0,4 counted, raising the increase by half); RFNBOs at least 42 % of hydrogen used in industry
  in 2030 and 60 % in 2035, with the exclusions of points (a) and (b).
  Art. 22b(1): reduction by 20 % in 2030 if on track and fossil hydrogen at most 23 % in 2030
  and 20 % in 2035.
* Art. 23(1): heating and cooling increase of at least 0,8 percentage points a year in 2021 to
  2025 and 1,1 in 2026 to 2030; waste heat and renewable electricity counted up to 0,4 each,
  raising the increase by half, up to 1,0 and 1,3. Art. 23(2)(b), (c): above 60 % the increase
  is fulfilled, above 50 % half of it. Annex Ia: national top-ups and resulting shares.
* Art. 24(4), (4a): district heating and cooling indicative 2,2 percentage points a year, with
  the same 50 % and 60 % flexibilities.
* Art. 25(1): 29 % renewable share or 14,5 % greenhouse gas intensity reduction in transport by
  2030; advanced biofuels and biogas (Annex IX, Part A) and RFNBOs together 1 % in 2025 and
  5,5 % in 2030, of which at least 1 percentage point RFNBOs; maritime RFNBOs 1,2 %.
* Art. 26(1): food and feed crops at most one point above their 2020 share, with a maximum of
  7 %; lower caps allow a proportionate cut of the target (50 % savings for the intensity
  option). Art. 26(2): high ILUC-risk fuels capped at the 2019 level, falling to 0 % by
  31 December 2030 at the latest.
* Art. 27(1): intensity reduction = savings / baseline, baseline EF(t) = 94 g CO2eq/MJ times the
  energy supplied until 2030, then fuels at 94 and electricity at ECF(e) = 183 (Annex V, Part C,
  point 19). Art. 27(2): multipliers 2 (Annex IX and RFNBOs), 4 (electricity in road), 1,5
  (rail, optional), 1,2 (Part A in aviation and maritime), 1,5 (RFNBOs in aviation and maritime);
  Part B capped at 1,7 % except in Cyprus and Malta; renewable electricity from the two-year
  average share unless directly connected. Art. 27(5): maritime energy counted at most 13 % of
  gross final consumption (Cyprus and Malta 5 %) until 31 December 2030. Art. 27(6): electricity
  for RFNBOs fully renewable on direct connection or demonstrated grid supply.
* Art. 29(1): scope thresholds (solid biomass 7,5 MW, gaseous 2 MW, biomethane over 200 m3/h);
  waste and residues other than agricultural, aquaculture, fisheries and forestry residues need
  only the savings criterion; municipal solid waste power is exempt from it. Art. 29(10): savings
  of 50 %, 60 %, 65 % for biofuels, transport biogas and bioliquids by installation start
  (5 October 2015, 31 December 2020); 70 % and 80 % for power, heating and cooling from biomass
  fuels by start date (20 November 2023), size (10 MW) and age (15 years). Annex V, Part C, and
  Annex VI, Part B: SAVING = (EF - EB) / EF and the comparators 94, 183, 212, 80 and 124.
* Art. 36(1): transposition by 30 June 2021 of Articles 2 to 13, 15 to 31 and 37; Art. 37: repeal
  of Directive 2009/28/EC with effect from 1 July 2021; Art. 38: entry into force on the third day
  after publication on 21 December 2018, so on 24 December 2018.

Case law: in C-624/22 (29 July 2024) the Court held that the mass balance system and voluntary
schemes of Articles 29 and 30 serve to assess sustainability, not to regulate the share of
renewable energy in co-processed fuels. Art. 30 is not modelled.

## Assumptions

* Art. 7(5): the aviation cap is a fraction of the unadjusted gross final consumption (aviation
  counted = min(aviation, 6,18 % of gross final consumption)).
* Art. 15a(2): the 20 % limit is relative to the indicative national share.
* Art. 22a(1): an RFNBO lot counts in the numerator only when its use counts in the denominator
  (RFNBOs are neither by-product hydrogen nor hydrogen from residual gas); the waste heat
  bonus has no ceiling other than the 0,4 limit.
* Art. 22b(1): "reduce ... by 20 % in 2030" is relative (42 % becomes 33,6 %) and concerns only
  the 2030 figure; a 2035 fossil share not yet known does not end the reduction.
* Art. 23(1): the 1,0 and 1,3 ceilings apply to the increase raised by waste heat and renewable
  electricity together; halves are rounded down in basis points; the flexibilities of
  Art. 23(2)(b), (c) and Art. 24(4a) are read on the current share, half of the increase rounded
  down.
* Annex Ia: the table does not say which flexibility each Member State used. The model infers it
  from the figures (half for DK, EE, LV, LT, FI; full for SE; none for the rest), and the
  resulting shares then equal flexible baseline (rounded down to 0,1 point) plus top-up for all
  27 Member States and both periods.
* Art. 27(2): the multipliers of point (e) stack with point (c) (Part A in aviation and
  maritime 2 x 1,2 = 2,4; RFNBOs there 2 x 1,5 = 3); multipliers apply to the numerator only.
* Art. 26(1): "accordingly" allows a cut of at most the gap between 7 % and the lower cap
  (half of it for the intensity option, the fuels saving 50 %).
* Art. 27(1)(a)(i), (ii): "multiplying the amount by their savings" means amount times the
  savings percentage times EF(t), so savings are in g CO2eq.
* Art. 29(10): where two points apply (gaseous installation of exactly 10 MW started in 2021 to
  2023) the higher threshold applies; "operating for 15 years" counts 180 months from the start of
  physical production; point (g) date is clamped between 1 January 2026 and 31 December 2029. No
  threshold is stated for solid biomass under 10 MW started between 1 January 2021 and
  20 November 2023, nor for older installations before their date under points (g), (h): the
  model returns `none`.
* Permit periods run in calendar months from the acknowledgement of completeness
  (`Date.addMonths`), the extension is granted once up to its maximum, and periods excluded by
  Art. 16(8) are added as days. Regulation 1182/71 is not applied to these maximum durations,
  which bind the Member States through national law.
-/

namespace EuLaw.Energy.Renewables

open EuLaw.Time

/-! ## Dates and final provisions (Arts. 36 to 38) -/

/-- Art. 38: publication in OJ L 328 of 21 December 2018. -/
def published : Date := ⟨2018, 12, 21⟩

/-- Art. 38: entry into force on the third day following publication. -/
def inForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 36(1): transposition deadline, 30 June 2021. -/
def transpositionDeadline : Date := ⟨2021, 6, 30⟩

/-- Art. 36(1): the original Articles to be transposed by 30 June 2021: Articles 2 to 13, 15 to
    31 and 37 (Annexes II, III and V to IX are also listed). -/
def mustTranspose (art : Nat) : Bool :=
  (2 ≤ art && art ≤ 13) || (15 ≤ art && art ≤ 31) || art == 37

/-- Art. 37: Directive 2009/28/EC is repealed with effect from 1 July 2021. -/
def repealOf2009_28 : Date := ⟨2021, 7, 1⟩

/-- Art. 37: on date `d`, is Directive 2009/28/EC still in force (its 2020 obligations of
    Art. 3(1) and Annex I, Part A, survive the repeal)? -/
def directive2009_28InForce (d : Date) : Bool := decide (d < repealOf2009_28)

/-- Art. 36(1) and Art. 37: the repeal takes effect the day after the transposition deadline. -/
theorem repeal_day_after_transposition :
    repealOf2009_28.toDays = transpositionDeadline.toDays + 1 := by decide

/-! ## Art. 3: binding Union target and biomass -/

/-- Art. 3(1), first subparagraph: binding Union target of at least 42,5 % for 2030, the value
    already used by the Governance Regulation module. -/
def bindingUnionTarget : Nat := Governance.unionTarget2030

/-- Art. 3(1), second subparagraph: collective endeavour to reach 45 % in 2030. -/
def unionAspiration : Nat := 4500

/-- Art. 3(1), third subparagraph: indicative 5 % of newly installed renewable capacity from
    innovative technology by 2030. -/
def innovativeTechTarget : Nat := 500

/-- Art. 3(1): is a Union share (basis points) at least the binding target? -/
def meetsBindingTarget (shareBp : Nat) : Bool := decide (bindingUnionTarget ≤ shareBp)

/-- Art. 3(1): does a Union share reach the 45 % endeavour? -/
def meetsAspiration (shareBp : Nat) : Bool := decide (unionAspiration ≤ shareBp)

/-- Art. 3(1), third subparagraph: innovative capacity is at least 5 % of new capacity. -/
def meetsInnovativeTarget (innovative newCapacity : Nat) : Bool :=
  decide (newCapacity * innovativeTechTarget ≤ innovative * 10000)

/-- Art. 3(1): the binding target is 42,5 %. -/
theorem bindingUnionTarget_eq : bindingUnionTarget = 4250 := rfl

/-- Art. 3(1): reaching the 45 % endeavour implies meeting the binding target. -/
theorem aspiration_implies_binding (s : Nat) (h : meetsAspiration s = true) :
    meetsBindingTarget s = true := by
  unfold meetsAspiration meetsBindingTarget unionAspiration at *
  simp only [decide_eq_true_eq] at *
  have : bindingUnionTarget = 4250 := rfl
  omega

/-- Art. 3(1): the binding target is below the endeavour (the converse fails). -/
theorem binding_not_aspiration : meetsBindingTarget 4300 = true ∧ meetsAspiration 4300 = false := by
  decide

/-- Art. 3(3), second subparagraph: uses of woody biomass in order of priority. -/
inductive WoodUse where
  | woodProducts
  | extendServiceLife
  | reuse
  | recycling
  | bioenergy
  | disposal
  deriving DecidableEq, Repr

/-- Art. 3(3), second subparagraph, points (a) to (f): rank in the order of priorities
    (1 = highest). -/
def WoodUse.rank : WoodUse → Nat
  | .woodProducts => 1
  | .extendServiceLife => 2
  | .reuse => 3
  | .recycling => 4
  | .bioenergy => 5
  | .disposal => 6

/-- Art. 3(3): bioenergy comes after every material use and before disposal only. -/
theorem bioenergy_second_last (u : WoodUse) (h : u ≠ .disposal) (h' : u ≠ .bioenergy) :
    u.rank < WoodUse.bioenergy.rank := by
  cases u <;> simp_all [WoodUse.rank]

/-- Art. 3(3a): grounds to derogate from the cascading principle. -/
inductive CascadeDerogation where
  /-- Art. 3(3a), first sentence: security of energy supply. -/
  | securityOfSupply
  /-- Art. 3(3a)(a): necessary forest management, thinning, wildfire prevention. -/
  | forestManagement
  /-- Art. 3(3a)(b): salvage logging after documented natural disturbances. -/
  | salvageLogging
  /-- Art. 3(3a)(c): woods unsuitable for local processing facilities. -/
  | unsuitableWood
  deriving DecidableEq, Repr

/-- Art. 3(3a): a derogation is allowed for security of supply; for the three feedstock grounds
    only where the local industry is quantitatively or technically unable to use the forest
    biomass for a higher added value. -/
def mayDerogateFromCascade (g : CascadeDerogation) (localIndustryUnable : Bool) : Bool :=
  match g with
  | .securityOfSupply => true
  | _ => localIndustryUnable

/-- Art. 3(3c): cases of direct financial support. -/
inductive SupportCase where
  /-- Art. 3(3c)(a): saw logs, veneer logs, industrial roundwood, stumps and roots for energy. -/
  | roundwoodForEnergy
  /-- Art. 3(3c)(b): renewable energy from waste incineration. -/
  | wasteIncineration (separateCollectionComplied : Bool)
  /-- Any other support. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(3c): Member States shall not grant direct financial support in these cases. -/
def directSupportBanned : SupportCase → Bool
  | .roundwoodForEnergy => true
  | .wasteIncineration ok => !ok
  | .other => false

/-- Art. 3(3d): facts on new or renewed support for electricity from forest biomass. -/
structure ForestBiomassPower where
  /-- Electricity-only installation. -/
  electricityOnly : Bool
  /-- Art. 3(3d)(a): region of a territorial just transition plan, reliant on solid fossil fuels. -/
  justTransitionRegion : Bool
  /-- Art. 3(3d)(a): meets the requirements of Art. 29(11). -/
  meetsArt29_11 : Bool
  /-- Art. 3(3d)(b): biomass CO2 capture and storage meeting Art. 29(11), second subparagraph. -/
  beccs : Bool
  /-- Art. 3(3d)(c): outermost region, limited period, phasing down. -/
  outermostPhaseDown : Bool
  deriving Repr

/-- Art. 3(3d): no new or renewed support for electricity-only forest biomass plants unless one
    of the conditions (a) to (c) is met. -/
def forestBiomassSupportAllowed (p : ForestBiomassPower) : Bool :=
  !p.electricityOnly || (p.justTransitionRegion && p.meetsArt29_11) || p.beccs ||
    p.outermostPhaseDown

/-- Annex I, Part A: the 27 Member States, in table order. -/
inductive MemberState where
  | BE | BG | CZ | DK | DE | EE | IE | EL | ES | FR | HR | IT | CY | LV | LT | LU | HU | MT | NL
  | AT | PL | PT | RO | SI | SK | FI | SE
  deriving DecidableEq, Repr

/-- Annex I: every Member State, in table order. -/
def allStates : List MemberState :=
  [.BE, .BG, .CZ, .DK, .DE, .EE, .IE, .EL, .ES, .FR, .HR, .IT, .CY, .LV, .LT, .LU, .HU, .MT,
   .NL, .AT, .PL, .PT, .RO, .SI, .SK, .FI, .SE]

/-- Annex I: 27 Member States. -/
theorem allStates_length : allStates.length = 27 := by decide

/-- Art. 7(5) and Art. 27(1), (2), (5): Cyprus and Malta have their own caps. -/
def MemberState.cyprusOrMalta : MemberState → Bool
  | .CY | .MT => true
  | _ => false

/-- Annex I, Part A, second column: share of renewable energy in 2005 (S2005). -/
def share2005 : MemberState → Nat
  | .BE => 220 | .BG => 940 | .CZ => 610 | .DK => 1700 | .DE => 580 | .EE => 1800 | .IE => 310
  | .EL => 690 | .ES => 870 | .FR => 1030 | .HR => 1260 | .IT => 520 | .CY => 290 | .LV => 3260
  | .LT => 1500 | .LU => 90 | .HU => 430 | .MT => 0 | .NL => 240 | .AT => 2330 | .PL => 720
  | .PT => 2050 | .RO => 1780 | .SI => 1600 | .SK => 670 | .FI => 2850 | .SE => 3980

/-- Art. 3(4) and Annex I, Part A, third column: the 2020 target (S2020), which is the baseline
    share from 1 January 2021. -/
def baselineShare : MemberState → Nat
  | .BE => 1300 | .BG => 1600 | .CZ => 1300 | .DK => 3000 | .DE => 1800 | .EE => 2500
  | .IE => 1600 | .EL => 1800 | .ES => 2000 | .FR => 2300 | .HR => 2000 | .IT => 1700
  | .CY => 1300 | .LV => 4000 | .LT => 2300 | .LU => 1100 | .HU => 1300 | .MT => 1000
  | .NL => 1400 | .AT => 3400 | .PL => 1500 | .PT => 3100 | .RO => 2400 | .SI => 2500
  | .SK => 1400 | .FI => 3800 | .SE => 4900

/-- Annex I, Part A: every 2020 target is above the 2005 share. -/
theorem share2005_lt_baseline (m : MemberState) : share2005 m < baselineShare m := by
  cases m <;> decide

/-- Art. 3(4): in year `y` the national share keeps at least the baseline (no duty before 2021). -/
def maintainsBaseline (m : MemberState) (y shareBp : Nat) : Bool :=
  y < 2021 || decide (baselineShare m ≤ shareBp)

/-- Art. 3(4) and Art. 32(4) of Regulation 2018/1999: from 2021 the baseline is kept exactly when
    the Governance gap is zero. -/
theorem maintainsBaseline_iff_gap (m : MemberState) (y s : Nat) (hy : 2021 ≤ y) :
    maintainsBaseline m y s = true ↔ Governance.baselineGap (baselineShare m) y s = 0 := by
  unfold maintainsBaseline Governance.baselineGap
  rw [ite_eq_left hy]
  have h1 : ¬ y < 2021 := by omega
  by_cases h : baselineShare m ≤ s
  · simp [h1, h]
  · simp [h1, h]; omega

/-! ## Art. 7: calculation of the share -/

/-- Art. 7(1) to (5): inputs of the share calculation, in one energy unit. -/
structure ShareInputs where
  /-- Art. 7(2): electricity produced from renewable sources, normalised under Annex II. -/
  electricityProduced : Nat
  /-- Art. 7(2): electricity from pumped storage of water previously pumped uphill. -/
  pumpedStorage : Nat
  /-- Art. 7(2): electricity used to produce RFNBOs. -/
  electricityForRfnbo : Nat
  /-- Art. 7(3): renewable heating and cooling. -/
  heatingCooling : Nat
  /-- Art. 7(4): renewable energy in transport. -/
  transport : Nat
  /-- Art. 7(5), second subparagraph: amounts received under Arts. 8, 10, 12 and 13. -/
  transfersIn : Nat
  /-- Art. 7(5), second subparagraph: amounts transferred to other Member States. -/
  transfersOut : Nat
  /-- Art. 7(5): gross final consumption of energy from all sources. -/
  grossFinal : Nat
  /-- Art. 7(5), third subparagraph: energy consumed in aviation. -/
  aviation : Nat
  /-- Art. 7(5), third subparagraph: Cyprus or Malta. -/
  cyprusOrMalta : Bool
  deriving Repr

/-- Art. 7(2): gross final consumption of renewable electricity. -/
def renewableElectricity (s : ShareInputs) : Nat :=
  s.electricityProduced - s.pumpedStorage - s.electricityForRfnbo

/-- Art. 7(1) and (5), second subparagraph: gross final consumption of renewable energy. -/
def renewableTotal (s : ShareInputs) : Nat :=
  renewableElectricity s + s.heatingCooling + s.transport + s.transfersIn - s.transfersOut

/-- Art. 7(5), third subparagraph: aviation cap, 6,18 %, or 4,12 % for Cyprus and Malta. -/
def aviationCapBp (cyMt : Bool) : Nat := if cyMt then 412 else 618

/-- Art. 7(5), third subparagraph: gross final consumption with aviation capped. -/
def adjustedGrossFinal (s : ShareInputs) : Nat :=
  s.grossFinal - s.aviation + min s.aviation (aviationCapBp s.cyprusOrMalta * s.grossFinal / 10000)

/-- Art. 7(5), first subparagraph: share of renewable energy (basis points). -/
def renewableShareBp (s : ShareInputs) : Nat := renewableTotal s * 10000 / adjustedGrossFinal s

/-- Art. 7(2): renewable electricity never exceeds production. -/
theorem renewableElectricity_le (s : ShareInputs) :
    renewableElectricity s ≤ s.electricityProduced := by
  unfold renewableElectricity; omega

/-- Art. 7(5): the aviation cap never increases the denominator. -/
theorem adjustedGrossFinal_le (s : ShareInputs) : adjustedGrossFinal s ≤ s.grossFinal := by
  unfold adjustedGrossFinal aviationCapBp
  split <;> omega

/-- Art. 7(5): the aviation cap can only raise the share. -/
theorem aviationCap_raises_share (s : ShareInputs) (h : 0 < adjustedGrossFinal s) :
    renewableTotal s * 10000 / s.grossFinal ≤ renewableShareBp s :=
  Nat.div_le_div_left (adjustedGrossFinal_le s) h

/-- Art. 7(5): below the cap, aviation is counted in full. -/
theorem aviation_below_cap (s : ShareInputs) (hc : s.cyprusOrMalta = false)
    (h : s.aviation * 10000 ≤ 618 * s.grossFinal) : adjustedGrossFinal s = s.grossFinal := by
  unfold adjustedGrossFinal aviationCapBp
  rw [hc]
  simp only [Bool.false_eq_true, ite_false]
  omega

/-! ## Art. 15a: buildings -/

/-- Art. 15a(1): indicative Union share of 49 % in buildings in 2030. -/
def buildingsTarget : Nat := 4900

/-- Art. 15a(2): waste heat and cold counted, at most 20 % of the national share. -/
def buildingsWasteHeatCounted (nationalShare wasteHeat : Nat) : Nat :=
  min wasteHeat (nationalShare / 5)

/-- Art. 15a(2): the national share rises by half of the waste heat and cold counted. -/
def buildingsShareWithWasteHeat (nationalShare wasteHeat : Nat) : Nat :=
  nationalShare + buildingsWasteHeatCounted nationalShare wasteHeat / 2

/-- Art. 15a(2): counting waste heat raises the share by at most a tenth. -/
theorem buildingsShare_bound (n w : Nat) :
    n ≤ buildingsShareWithWasteHeat n w ∧ buildingsShareWithWasteHeat n w ≤ n + n / 10 := by
  unfold buildingsShareWithWasteHeat buildingsWasteHeatCounted
  omega

/-! ## Arts. 15b to 16f: permit-granting -/

/-- Art. 15b(1): coordinated mapping by 21 May 2025. -/
def mappingDeadline : Date := ⟨2025, 5, 21⟩

/-- Art. 15c(1): plans designating renewables acceleration areas by 21 February 2026. -/
def accelerationAreasDeadline : Date := ⟨2026, 2, 21⟩

/-- Art. 15e(2): infrastructure areas designated before 20 November 2023 may be used for the
    exemptions if they underwent a strategic environmental assessment. -/
def infrastructureAreasCutoff : Date := ⟨2023, 11, 20⟩

/-- Art. 15e(3): screening in dedicated infrastructure areas finalised within 30 days. -/
def infrastructureScreeningDays : Nat := 30

/-- Art. 16(3): all permit-granting procedures in electronic form by 21 November 2025. -/
def electronicProceduresDeadline : Date := ⟨2025, 11, 21⟩

/-- Art. 16f: overriding public interest presumed by 21 February 2024. -/
def overridingInterestFrom : Date := ⟨2024, 2, 21⟩

/-- Art. 16f: is the plant presumed to be in the overriding public interest on date `d`?
    The Member State may restrict the presumption to parts of its territory, technologies or
    projects (`restrictedOut`). -/
def presumedOverridingInterest (d : Date) (climateNeutral restrictedOut : Bool) : Bool :=
  decide (overridingInterestFrom ≤ d) && !climateNeutral && !restrictedOut

/-- Art. 15c and Art. 16a, 16b: location of the project. -/
inductive Area where
  | acceleration
  | outside
  deriving DecidableEq, Repr

/-- Art. 16a(1), (2) and Art. 16b(1), (2): technology classes with their own periods. -/
inductive Tech where
  | onshore
  | offshoreWind
  | offshoreOther
  deriving DecidableEq, Repr

/-- Art. 16a(1), Art. 16b: offshore renewable energy projects. -/
def Tech.offshore : Tech → Bool
  | .onshore => false
  | _ => true

/-- Art. 16(1): a renewable energy project in the permit-granting procedure. -/
structure Project where
  /-- Art. 16a, 16b: inside or outside an acceleration area. -/
  area : Area
  /-- Art. 16a, 16b: technology. -/
  tech : Tech
  /-- Art. 16a(2), 16b(2): repowering of a renewable energy power plant. -/
  repowering : Bool
  /-- Art. 16a(2), 16b(2): co-located energy storage. -/
  colocatedStorage : Bool
  /-- Art. 16a(2), 16b(2): electrical capacity of a new installation, kW. -/
  capacityKW : Nat
  deriving Repr

/-- Art. 16a(2) and Art. 16b(2), second subparagraph: shorter procedure for repowering, new
    installations under 150 kW and co-located storage. -/
def Project.fastTrack (p : Project) : Bool :=
  p.repowering || p.colocatedStorage || decide (p.capacityKW < 150)

/-- Art. 16a(1), (2) and Art. 16b(1), (2): maximum duration in months by area, technology and
    fast track. -/
def monthsFor : Area → Tech → Bool → Nat
  | .acceleration, .offshoreWind, true => 12
  | .acceleration, _, true => 6
  | .acceleration, .onshore, false => 12
  | .acceleration, _, false => 24
  | .outside, .onshore, true => 12
  | .outside, _, true => 24
  | .outside, .onshore, false => 24
  | .outside, _, false => 36

/-- Art. 16a(1), (2) and Art. 16b(1), (2): maximum extension in months for extraordinary
    circumstances. -/
def extensionFor : Area → Tech → Bool → Nat
  | .acceleration, .offshoreWind, true => 6
  | .acceleration, _, true => 3
  | .acceleration, _, false => 6
  | .outside, _, true => 3
  | .outside, _, false => 6

/-- Art. 16a(1), (2) and Art. 16b(1), (2): maximum duration of the procedure, in months. -/
def maxMonths (p : Project) : Nat := monthsFor p.area p.tech p.fastTrack

/-- Art. 16a(1), (2) and Art. 16b(1), (2): maximum extension for extraordinary circumstances. -/
def maxExtensionMonths (p : Project) : Nat := extensionFor p.area p.tech p.fastTrack

/-- Art. 16a and 16b: duration with an extension of `e` months, capped at the maximum. -/
def totalMonths (p : Project) (e : Nat) : Nat := maxMonths p + min e (maxExtensionMonths p)

/-- Art. 16(2): days to acknowledge completeness of the application. -/
def ackDays : Area → Nat
  | .acceleration => 30
  | .outside => 45

/-- Art. 16(2): latest acknowledgement of completeness after receipt. -/
def ackDeadline (a : Area) (received : Date) : Date := received.addDays (ackDays a)

/-- Art. 16(2), (8) and Arts. 16a, 16b: latest final decision. The procedure starts at the
    acknowledgement of completeness; `excludedDays` are the periods of Art. 16(8) (construction,
    grid upgrades, judicial appeals) that do not count. -/
def permitDeadline (p : Project) (ack : Date) (e excludedDays : Nat) : Date :=
  (ack.addMonths (totalMonths p e)).addDays excludedDays

/-- Art. 16a and 16b: acceleration areas are never slower than outside. -/
theorem acceleration_le_outside (t : Tech) (b : Bool) :
    monthsFor .acceleration t b ≤ monthsFor .outside t b := by
  cases t <;> cases b <;> decide

/-- Art. 16a(2) and 16b(2): the fast track is never slower. -/
theorem fastTrack_le (a : Area) (t : Tech) : monthsFor a t true ≤ monthsFor a t false := by
  cases a <;> cases t <;> decide

/-- Arts. 16a and 16b: offshore projects (other than offshore wind on the fast track in an
    acceleration area) take at most twice the onshore period. -/
theorem offshore_le_double (a : Area) (b : Bool) :
    monthsFor a .offshoreOther b ≤ 2 * monthsFor a .onshore b := by
  cases a <;> cases b <;> decide

/-- Arts. 16a and 16b: no procedure, extension included, exceeds 42 months (offshore outside). -/
theorem totalMonths_le (p : Project) (e : Nat) : totalMonths p e ≤ 42 := by
  have h1 : maxMonths p ≤ 36 := by
    unfold maxMonths; cases p.area <;> cases p.tech <;> cases p.fastTrack <;> decide
  have h2 : maxExtensionMonths p ≤ 6 := by
    unfold maxExtensionMonths; cases p.area <;> cases p.tech <;> cases p.fastTrack <;> decide
  unfold totalMonths; omega

/-- Art. 16(2) and Arts. 16a, 16b: the deadline is never before the acknowledgement. -/
theorem ack_le_permitDeadline (p : Project) {ack : Date} (h : ack.Valid) (e x : Nat) :
    ack ≤ permitDeadline p ack e x := by
  have h1 := Date.toDays_le_addMonths h (totalMonths p e)
  have h2 := (Date.ofDays_spec ((ack.addMonths (totalMonths p e)).toDays + x)).2
  show ack.toDays ≤ (permitDeadline p ack e x).toDays
  unfold permitDeadline Date.addDays
  omega

/-- Art. 16a(4): days to finalise the screening in an acceleration area: 30 for installations
    under 150 kW and repowering, 45 for other new plants. -/
def screeningDays (p : Project) : Nat :=
  if p.repowering || decide (p.capacityKW < 150) then 30 else 45

/-- Art. 16a(5): assessment within six months of the decision finding likely significant
    unforeseen effects, extensible by up to six months. -/
def assessmentMonths (extended : Bool) : Nat := if extended then 12 else 6

/-- Art. 16a(3): exemption from a dedicated environmental impact assessment for projects in an
    acceleration area for their technology that comply with the rules of Art. 15c(1)(b), unless
    transboundary effects are likely or an affected Member State asks (Art. 7 of Directive
    2011/92/EU). -/
def eiaExempt (p : Project) (rightTechnology compliesWithRules transboundary : Bool) : Bool :=
  decide (p.area = .acceleration) && rightTechnology && compliesWithRules && !transboundary

/-- Art. 16a(6): silence of the authority approves an intermediary step, except where an
    assessment under Art. 16a(5) is required, national law has no tacit approval, or the
    decision is final (final decisions must be explicit). -/
def tacitApproval (silent assessmentRequired tacitInNationalLaw finalDecision : Bool) : Bool :=
  silent && !assessmentRequired && tacitInNationalLaw && !finalDecision

/-- Art. 16a(6): a final decision is never tacit. -/
theorem final_never_tacit (s a t : Bool) : tacitApproval s a t true = false := by
  cases s <;> cases a <;> cases t <;> rfl

/-- Art. 16c(1): months for the grid connection of a repowering that raises capacity by at most
    15 %; `none` when the increase is larger (or safety or compatibility concerns apply). -/
def repoweringGridMonths (oldKW newKW : Nat) (concerns : Bool) : Option Nat :=
  if newKW * 100 ≤ oldKW * 115 && !concerns then some 3 else none

/-- Art. 16c(3): solar repowering without additional space and complying with the original
    mitigation measures is exempt from screening and impact assessment. -/
def solarRepoweringExempt (additionalSpace compliesWithMitigation : Bool) : Bool :=
  !additionalSpace && compliesWithMitigation

/-- Art. 16d(2), second subparagraph: the one-month capacity threshold in watts: 100 kW, or a
    lower national threshold that stays above 10,8 kW. -/
def solarThresholdW (lowered : Option Nat) : Nat :=
  match lowered with
  | some t => if 10800 < t && t ≤ 100000 then t else 100000
  | none => 100000

/-- Art. 16d: facts on the installation of solar energy equipment. -/
structure SolarInstallation where
  /-- Capacity in watts. -/
  capacityW : Nat
  /-- Art. 16d(1): on an existing or future artificial structure. -/
  artificialStructure : Bool
  /-- Art. 16d(1): the structure's primary aim is solar production or storage. -/
  primaryAimEnergy : Bool
  /-- Art. 16d(1): artificial water surface (excluded). -/
  waterSurface : Bool
  /-- Art. 16d(1), second subparagraph: area excluded for heritage, defence or safety. -/
  excludedArea : Bool
  deriving Repr

/-- Art. 16d(1), (2): maximum duration in months (one month for small equipment, three months
    on artificial structures), `none` if neither applies. -/
def solarMonths (s : SolarInstallation) (lowered : Option Nat) : Option Nat :=
  if s.capacityW ≤ solarThresholdW lowered then some 1
  else if s.artificialStructure && !s.primaryAimEnergy && !s.waterSurface && !s.excludedArea
    then some 3 else none

/-- Art. 16d(2): silence after a complete application grants the permit if the capacity does not
    exceed the existing grid connection. -/
def solarTacitGrant (s : SolarInstallation) (lowered : Option Nat) (connectionW : Nat)
    (silent : Bool) : Bool :=
  silent && decide (s.capacityW ≤ solarThresholdW lowered) && decide (s.capacityW ≤ connectionW)

/-- Art. 16d(2): a national threshold never goes to 10,8 kW or below. -/
theorem solarThreshold_gt (l : Option Nat) : 10800 < solarThresholdW l := by
  unfold solarThresholdW
  split
  · split
    · rename_i h; simp only [Bool.and_eq_true, decide_eq_true_eq] at h; omega
    · omega
  · omega

/-- Art. 16e(1): maximum months for a heat pump below 50 MW (`none` from 50 MW). -/
def heatPumpMonths (capacityKW : Nat) (groundSource excludedArea : Bool) : Option Nat :=
  if capacityKW < 50000 && !excludedArea then some (if groundSource then 3 else 1) else none

/-- Art. 16e(2): heat pumps whose grid connection is permitted within two weeks of
    notification: up to 12 kW, or up to 50 kW for renewables self-consumers whose generation
    capacity is at least 60 % of the heat pump's, absent safety concerns, further works or
    incompatibility. -/
def heatPumpQuickConnection (elecKW : Nat) (selfConsumer : Bool) (generationKW : Nat)
    (concerns : Bool) : Bool :=
  !concerns && (decide (elecKW ≤ 12) ||
    (selfConsumer && decide (elecKW ≤ 50) && decide (60 * elecKW ≤ 100 * generationKW)))

/-- Art. 16e(2): connection deadline, two weeks after notification. -/
def heatPumpConnectionDeadline (notified : Date) : Date := notified.addDays 14

/-! ## Arts. 22a and 22b: industry -/

/-- Art. 22a(1), first subparagraph: indicative increase of 1,6 points a year. -/
def industryIncrease : Nat := 160

/-- Art. 22a(1), second subparagraph: required increase when waste heat and cold is counted
    (at most 0,4 points), raised by half of what is counted. -/
def industryRequiredIncrease (wasteHeat : Nat) : Nat := industryIncrease + min wasteHeat 40 / 2

/-- Art. 22a(1): the industry increase stays between 1,6 and 1,8 points. -/
theorem industryRequired_bounds (w : Nat) :
    160 ≤ industryRequiredIncrease w ∧ industryRequiredIncrease w ≤ 180 := by
  unfold industryRequiredIncrease industryIncrease; omega

/-- Art. 22a(1), fifth subparagraph, point (a): uses of hydrogen in industry. -/
inductive HydrogenUse where
  /-- Final energy and non-energy purposes (counted). -/
  | finalOrNonEnergy
  /-- Point (a)(i): intermediate product for conventional transport fuels and biofuels. -/
  | intermediateForFuels
  /-- Point (a)(ii): from decarbonising industrial residual gas, replacing that gas. -/
  | residualGas
  /-- Point (a)(iii): by-product or derived from by-products. -/
  | byProduct
  deriving DecidableEq, Repr

/-- Art. 22a(1): a lot of hydrogen used in industry (energy content, Annex III). -/
structure HydrogenLot where
  /-- Use of the lot. -/
  use : HydrogenUse
  /-- Renewable fuel of non-biological origin. -/
  rfnbo : Bool
  /-- Energy content. -/
  energy : Nat
  deriving Repr

/-- Art. 22a(1), fifth subparagraph, point (a): denominator. -/
def h2Denominator : List HydrogenLot → Nat
  | [] => 0
  | l :: ls => (if l.use = .finalOrNonEnergy then l.energy else 0) + h2Denominator ls

/-- Art. 22a(1), fifth subparagraph, point (b): numerator. -/
def h2Numerator : List HydrogenLot → Nat
  | [] => 0
  | l :: ls =>
    (if l.use = .finalOrNonEnergy ∧ l.rfnbo = true then l.energy else 0) + h2Numerator ls

/-- Art. 22a(1): the numerator never exceeds the denominator. -/
theorem h2Numerator_le (ls : List HydrogenLot) : h2Numerator ls ≤ h2Denominator ls := by
  induction ls with
  | nil => simp [h2Numerator, h2Denominator]
  | cons l ls ih =>
    simp only [h2Numerator, h2Denominator]
    by_cases h1 : l.use = .finalOrNonEnergy <;> by_cases h2 : l.rfnbo = true <;>
      simp [h1, h2] <;> omega

/-- Art. 22a(1), fifth subparagraph: RFNBO share of hydrogen in industry (basis points). -/
def rfnboIndustryShareBp (ls : List HydrogenLot) : Nat :=
  h2Numerator ls * 10000 / h2Denominator ls

/-- Art. 22a(1): the RFNBO share is at most 100 %. -/
theorem rfnboIndustryShare_le (ls : List HydrogenLot) : rfnboIndustryShareBp ls ≤ 10000 :=
  Nat.div_le_of_le_mul (by have := h2Numerator_le ls; omega)

/-- Art. 22b(1): RFNBO target in 2030 after a reduction by 20 % (33,6 %). -/
def reducedRfnbo2030 : Nat := 4200 - 4200 / 5

/-- Art. 22b(1): facts for the reduction. -/
structure ReductionFacts where
  /-- Art. 22b(1)(a): on track towards the national contribution of Art. 3(1). -/
  onTrack : Bool
  /-- Art. 22b(1)(b): share of fossil hydrogen consumed in 2030 (basis points). -/
  fossilHydrogen2030 : Nat
  /-- Art. 22b(1)(b): share of fossil hydrogen in 2035, if known. -/
  fossilHydrogen2035 : Option Nat
  deriving Repr

/-- Art. 22b(1): the reduction applies, and ceases when a condition fails. -/
def reductionApplies (f : ReductionFacts) : Bool :=
  f.onTrack && decide (f.fossilHydrogen2030 ≤ 2300) &&
    (match f.fossilHydrogen2035 with
     | none => true
     | some x => decide (x ≤ 2000))

/-- Art. 22a(1), fifth subparagraph, and Art. 22b(1): RFNBO target in industry for a year. -/
def rfnboIndustryTarget (year : Nat) (reduction : Bool) : Option Nat :=
  if year = 2030 then some (if reduction then reducedRfnbo2030 else 4200)
  else if year = 2035 then some 6000 else none

/-- Art. 22b(1): the reduced 2030 target is 33,6 %. -/
theorem reducedRfnbo2030_eq : reducedRfnbo2030 = 3360 := rfl

/-- Art. 22a(1) and 22b(1): the 2035 target is never reduced. -/
theorem target2035_fixed (r : Bool) : rfnboIndustryTarget 2035 r = some 6000 := by
  simp [rfnboIndustryTarget]

/-! ## Arts. 23 and 24: heating and cooling, district heating -/

/-- Art. 23(1): the two periods. -/
inductive HCPeriod where
  | p2021to2025
  | p2026to2030
  deriving DecidableEq, Repr

/-- Art. 23(1), first subparagraph: minimum average annual increase, 0,8 or 1,1 points. -/
def HCPeriod.base : HCPeriod → Nat
  | .p2021to2025 => 80
  | .p2026to2030 => 110

/-- Art. 23(1), second and fourth subparagraphs: upper limit 1,0 or 1,3 points. -/
def HCPeriod.cap : HCPeriod → Nat
  | .p2021to2025 => 100
  | .p2026to2030 => 130

/-- Art. 23(1), second and fourth subparagraphs: waste heat and cold, and renewable electricity
    from generators more than 100 % efficient, counted up to 0,4 points each. -/
def counted (x : Nat) : Nat := min x 40

/-- Art. 23(1): required average annual increase when `wh` (waste heat and cold) and `re`
    (renewable electricity) are counted. -/
def requiredIncrease (p : HCPeriod) (wh re : Nat) : Nat :=
  min p.cap (p.base + counted wh / 2 + counted re / 2)

/-- Art. 23(2)(b), (c) and Art. 24(4a): flexibility from the share already reached. -/
inductive Flex where
  | none
  | half
  | full
  deriving DecidableEq, Repr

/-- Art. 23(2)(b), (c) and Art. 24(4a): above 60 % the increase is fulfilled, above 50 % and up
    to 60 % half of it. -/
def flexOf (shareBp : Nat) : Flex :=
  if 6000 < shareBp then .full else if 5000 < shareBp then .half else .none

/-- Art. 23(2)(b), (c): the increase still to be achieved under a flexibility. -/
def Flex.apply : Flex → Nat → Nat
  | .none, r => r
  | .half, r => r / 2
  | .full, _ => 0

/-- Art. 23(1), (2): does an achieved average annual increase `achieved` (basis points a year),
    with `wh` and `re` counted, satisfy the requirement for a Member State with share
    `shareBp`? -/
def meetsHC (p : HCPeriod) (shareBp wh re achieved : Nat) : Bool :=
  decide ((flexOf shareBp).apply (requiredIncrease p wh re) ≤ achieved + counted wh + counted re)

/-- Art. 23(1): the requirement lies between the base increase and the upper limit. -/
theorem requiredIncrease_bounds (p : HCPeriod) (wh re : Nat) :
    p.base ≤ requiredIncrease p wh re ∧ requiredIncrease p wh re ≤ p.cap := by
  cases p <;> simp only [requiredIncrease, counted, HCPeriod.base, HCPeriod.cap] <;> omega

/-- Art. 23(1): counting waste heat or renewable electricity never makes compliance harder. -/
theorem counting_never_hurts (p : HCPeriod) (s wh re a : Nat) (h : meetsHC p s 0 0 a = true) :
    meetsHC p s wh re a = true := by
  unfold meetsHC requiredIncrease counted at *
  simp only [decide_eq_true_eq] at *
  generalize flexOf s = f at *
  cases p <;> cases f <;> simp only [HCPeriod.base, HCPeriod.cap, Flex.apply] at * <;> omega

/-- Art. 23(1), first subparagraph: average annual increase between two shares over `years`. -/
def averageIncrease (startShare endShare years : Nat) : Nat := (endShare - startShare) / years

/-- Annex Ia, first column: additional indicative top-up for 2021 to 2025 (basis points). -/
def topUp1 : MemberState → Nat
  | .BE => 100 | .BG => 70 | .CZ => 80 | .DK => 120 | .DE => 100 | .EE => 130 | .IE => 230
  | .EL => 130 | .ES => 90 | .FR => 130 | .HR => 80 | .IT => 110 | .CY => 80 | .LV => 70
  | .LT => 170 | .LU => 230 | .HU => 90 | .MT => 80 | .NL => 110 | .AT => 100 | .PL => 80
  | .PT => 70 | .RO => 80 | .SI => 80 | .SK => 80 | .FI => 60 | .SE => 70

/-- Annex Ia, second column: additional indicative top-up for 2026 to 2030 (basis points). -/
def topUp2 : MemberState → Nat
  | .BE => 70 | .BG => 40 | .CZ => 50 | .DK => 110 | .DE => 70 | .EE => 120 | .IE => 200
  | .EL => 100 | .ES => 60 | .FR => 100 | .HR => 50 | .IT => 80 | .CY => 50 | .LV => 60
  | .LT => 160 | .LU => 200 | .HU => 60 | .MT => 50 | .NL => 80 | .AT => 70 | .PL => 50
  | .PT => 40 | .RO => 50 | .SI => 50 | .SK => 50 | .FI => 50 | .SE => 70

/-- Annex Ia, third column: resulting annual increase with top-ups, without waste heat. -/
def resultingIncrease : MemberState → Nat
  | .BE => 180 | .BG => 150 | .CZ => 160 | .DK => 160 | .DE => 180 | .EE => 170 | .IE => 310
  | .EL => 210 | .ES => 170 | .FR => 210 | .HR => 160 | .IT => 190 | .CY => 160 | .LV => 110
  | .LT => 210 | .LU => 310 | .HU => 170 | .MT => 160 | .NL => 190 | .AT => 180 | .PL => 160
  | .PT => 150 | .RO => 160 | .SI => 160 | .SK => 160 | .FI => 100 | .SE => 70

/-- Annex Ia, footnotes: the Art. 23(2)(b), (c) flexibility taken into account, as inferred from
    the figures (see Assumptions). -/
def annexIaFlex : MemberState → Flex
  | .DK | .EE | .LV | .LT | .FI => .half
  | .SE => .full
  | _ => .none

/-- Annex Ia: the resulting increase is the flexible base (rounded down to 0,1 point) plus the
    top-up, for every Member State and both periods. -/
theorem annexIa_consistent (m : MemberState) :
    resultingIncrease m = (annexIaFlex m).apply HCPeriod.p2021to2025.base / 10 * 10 + topUp1 m ∧
    resultingIncrease m = (annexIaFlex m).apply HCPeriod.p2026to2030.base / 10 * 10 + topUp2 m := by
  cases m <;> decide

/-- Annex Ia: the naive reading "0,8 + top-up" fails for Denmark. -/
theorem annexIa_naive_fails : resultingIncrease .DK ≠ 80 + topUp1 .DK := by decide

/-- Art. 24(4): indicative district heating and cooling increase, 2,2 points a year. -/
def districtHeatingIncrease : Nat := 220

/-- Art. 24(4), (4a): increase still to be achieved given the current share. -/
def districtHeatingRequirement (shareBp : Nat) : Nat := (flexOf shareBp).apply districtHeatingIncrease

/-! ## Arts. 25 to 27: transport -/

/-- Art. 25(1), first subparagraph, point (a): the two options. -/
inductive TransportOption where
  | share
  | ghgIntensity
  deriving DecidableEq, Repr

/-- Art. 25(1)(a)(i): renewable share in transport of at least 29 % by 2030. -/
def transportShareTarget : Nat := 2900

/-- Art. 25(1)(a)(ii): greenhouse gas intensity reduction of at least 14,5 % by 2030. -/
def transportGhgTarget : Nat := 1450

/-- Art. 25(1)(b): combined share of advanced biofuels and biogas (Annex IX, Part A) and RFNBOs:
    1 % in 2025 and 5,5 % in 2030; no other year is set. -/
def advancedRfnboTarget : Nat → Option Nat
  | 2025 => some 100
  | 2030 => some 550
  | _ => none

/-- Art. 25(1)(b): at least 1 percentage point from RFNBOs in 2030. -/
def rfnboTransportFloor : Nat := 100

/-- Art. 25(1), third subparagraph: maritime RFNBO endeavour of 1,2 % from 2030. -/
def maritimeRfnboIndicative : Nat := 120

/-- Art. 27(2)(f) and Art. 27(1)(c)(iv): Annex IX, Part B cap of 1,7 %, none in Cyprus and Malta;
    a Member State may obtain approval for a higher limit. -/
def partBLimit (cyMt : Bool) (approved : Option Nat) : Option Nat :=
  if cyMt then none else some (max 170 (approved.getD 170))

/-- Art. 26(1), first subparagraph: food and feed crop cap, one point above the 2020 share, at
    most 7 %. -/
def cropCapBp (share2020 : Nat) : Nat := min (share2020 + 100) 700

/-- Art. 26(1), second subparagraph: below 1 % the cap may be raised to 2 % of road and rail. -/
def lowCropShare (share2020 : Nat) : Bool := decide (share2020 < 100)

/-- Art. 26(1), fourth subparagraph: largest cut of the share target with a cap below 7 %. -/
def maxShareTargetCut (capBp : Nat) : Nat := 700 - capBp

/-- Art. 26(1), fourth subparagraph: largest cut of the intensity target, crop fuels saving 50 %. -/
def maxGhgTargetCut (capBp : Nat) : Nat := (700 - capBp) / 2

/-- Art. 26(1): the crop cap never exceeds 7 %. -/
theorem cropCap_le (s : Nat) : cropCapBp s ≤ 700 := by unfold cropCapBp; omega

/-- Art. 26(2), second subparagraph: high ILUC-risk limit starts falling on 31 December 2023. -/
def highIlucDeclineStart : Date := ⟨2023, 12, 31⟩

/-- Art. 26(2), second subparagraph: and reaches 0 % by 31 December 2030 at the latest. -/
def highIlucZeroBy : Date := ⟨2030, 12, 31⟩

/-- Art. 26(2): cap on high ILUC-risk fuels (share in basis points); the 2019 level until the
    decline starts, 0 from 31 December 2030; in between the trajectory of the delegated act
    (not modelled, `none`); no cap for certified low ILUC-risk fuels. -/
def highIlucCap (level2019 : Nat) (certifiedLowIluc : Bool) (d : Date) : Option Nat :=
  if certifiedLowIluc then none
  else if d ≤ highIlucDeclineStart then some level2019
  else if highIlucZeroBy ≤ d then some 0 else none

/-- Art. 27(2): energy supplied to transport, by class (energy content, Annex III). -/
structure TransportSupply where
  /-- Art. 27(2)(a), Art. 27(5): all fuels and electricity supplied (maritime capped). -/
  total : Nat
  /-- Art. 26(1): biofuels from food and feed crops. -/
  crop : Nat
  /-- Annex IX, Part A advanced biofuels and biogas, road, rail and other modes. -/
  partA : Nat
  /-- Annex IX, Part A in aviation and maritime. -/
  partAAvMar : Nat
  /-- Annex IX, Part B biofuels and biogas. -/
  partB : Nat
  /-- RFNBOs, road, rail and other modes (Art. 25(2)(a): including intermediate products). -/
  rfnbo : Nat
  /-- RFNBOs in aviation and maritime. -/
  rfnboAvMar : Nat
  /-- Renewable electricity to road vehicles (Art. 27(2)(i)). -/
  elecRoad : Nat
  /-- Renewable electricity to rail. -/
  elecRail : Nat
  /-- Renewable electricity to other modes. -/
  elecOther : Nat
  /-- Other renewable fuels counted once. -/
  otherRenewable : Nat
  /-- Art. 25(3): recycled carbon fuels. -/
  recycledCarbon : Nat
  /-- Art. 26(1): the crop cap applied (basis points). -/
  cropCap : Nat
  /-- Art. 27(2)(f): Part B limit (basis points), `none` for Cyprus and Malta. -/
  partBCap : Option Nat
  /-- Art. 27(2)(d): the Member State applies the 1,5 rail multiplier. -/
  railBoost : Bool
  /-- Art. 25(3), Art. 27(2)(b): the Member State counts recycled carbon fuels. -/
  countRecycledCarbon : Bool
  deriving Repr

/-- Art. 26(1), Art. 27(2)(f): energy allowed under a cap in basis points of the total. -/
def capAt (limitBp total : Nat) : Nat := limitBp * total / 10000

/-- Art. 26(1): crop fuels counted. -/
def cropCounted (s : TransportSupply) : Nat := min s.crop (capAt s.cropCap s.total)

/-- Art. 27(2)(f): Part B fuels counted. -/
def partBCounted (s : TransportSupply) : Nat :=
  match s.partBCap with
  | none => s.partB
  | some l => min s.partB (capAt l s.total)

/-- Art. 27(2)(d): rail multiplier in hundredths. -/
def railFactor (s : TransportSupply) : Nat := if s.railBoost then 150 else 100

/-- Art. 27(2)(b) to (f): numerator in hundredths of an energy unit: factors 2 (Annex IX,
    RFNBOs), 2,4 and 3 (aviation and maritime), 4 (road electricity), 1,5 or 1 (rail). -/
def weightedRenewable (s : TransportSupply) : Nat :=
  100 * cropCounted s + 200 * s.partA + 240 * s.partAAvMar + 200 * partBCounted s +
  200 * s.rfnbo + 300 * s.rfnboAvMar + 400 * s.elecRoad + railFactor s * s.elecRail +
  100 * s.elecOther + 100 * s.otherRenewable +
  (if s.countRecycledCarbon then 100 * s.recycledCarbon else 0)

/-- Art. 25(1)(a)(i) and Art. 27(2): renewable share in transport (basis points). -/
def transportShareBp (s : TransportSupply) : Nat := weightedRenewable s * 100 / s.total

/-- Art. 25(1)(b) and Art. 27(2)(c), (e): weighted RFNBOs. -/
def weightedRfnbo (s : TransportSupply) : Nat := 200 * s.rfnbo + 300 * s.rfnboAvMar

/-- Art. 25(1)(b) and Art. 27(2)(c), (e): weighted Part A fuels and RFNBOs. -/
def weightedAdvancedRfnbo (s : TransportSupply) : Nat :=
  200 * s.partA + 240 * s.partAAvMar + weightedRfnbo s

/-- Art. 25(1)(b): combined share (basis points). -/
def advancedRfnboShareBp (s : TransportSupply) : Nat := weightedAdvancedRfnbo s * 100 / s.total

/-- Art. 25(1)(b): RFNBO share (basis points). -/
def rfnboShareBp (s : TransportSupply) : Nat := weightedRfnbo s * 100 / s.total

/-- Art. 25(1)(b): sub-targets met in `year` (2025: 1 %; 2030: 5,5 % with 1 point RFNBOs). -/
def meetsSubTargets (year : Nat) (s : TransportSupply) : Bool :=
  match advancedRfnboTarget year with
  | none => true
  | some t => decide (t ≤ advancedRfnboShareBp s) &&
      (year != 2030 || decide (rfnboTransportFloor ≤ rfnboShareBp s))

/-- Art. 25(1)(a): main 2030 obligation under the chosen option (`ghgBp` from Art. 27(1)). -/
def meetsMainTarget (o : TransportOption) (s : TransportSupply) (ghgBp : Nat) : Bool :=
  match o with
  | .share => decide (transportShareTarget ≤ transportShareBp s)
  | .ghgIntensity => decide (transportGhgTarget ≤ ghgBp)

/-- Art. 27(2)(c): each unit of Part A fuel in road adds 2 units to the numerator. -/
theorem weighted_partA (s : TransportSupply) (x : Nat) :
    weightedRenewable { s with partA := s.partA + x } = weightedRenewable s + 200 * x := by
  simp only [weightedRenewable, cropCounted, partBCounted, railFactor, capAt]
  omega

/-- Art. 27(2)(d): each unit of renewable electricity to road vehicles counts 4 times. -/
theorem weighted_elecRoad (s : TransportSupply) (x : Nat) :
    weightedRenewable { s with elecRoad := s.elecRoad + x } = weightedRenewable s + 400 * x := by
  simp only [weightedRenewable, cropCounted, partBCounted, railFactor, capAt]
  omega

/-- Art. 25(1): more Part A fuel never lowers the renewable share. -/
theorem share_mono_partA (s : TransportSupply) (x : Nat) :
    transportShareBp s ≤ transportShareBp { s with partA := s.partA + x } := by
  unfold transportShareBp
  rw [weighted_partA]
  exact Nat.div_le_div_right (by omega)

/-- Art. 26(1): crop fuels are counted only up to the cap. -/
theorem cropCounted_le (s : TransportSupply) : cropCounted s ≤ capAt s.cropCap s.total :=
  Nat.min_le_right _ _

/-- Art. 25(1)(b): the RFNBO part is within the combined share. -/
theorem rfnbo_le_advanced (s : TransportSupply) : rfnboShareBp s ≤ advancedRfnboShareBp s := by
  unfold rfnboShareBp advancedRfnboShareBp weightedAdvancedRfnbo
  exact Nat.div_le_div_right (by omega)

/-- Art. 27(5): maritime cap, 13 % of gross final consumption, 5 % for Cyprus and Malta. -/
def maritimeCapBp (cyMt : Bool) : Nat := if cyMt then 500 else 1300

/-- Art. 27(5): maritime energy counted in the denominator in `year` (cap until 2030). -/
def maritimeCounted (maritime grossFinal year : Nat) (cyMt : Bool) : Nat :=
  if year ≤ 2030 then min maritime (capAt (maritimeCapBp cyMt) grossFinal) else maritime

/-- Art. 27(5): the cap never raises the maritime energy counted. -/
theorem maritimeCounted_le (m g y : Nat) (c : Bool) : maritimeCounted m g y c ≤ m := by
  unfold maritimeCounted; split <;> omega

/-- Art. 27(1)(c)(iii), Art. 27(2)(i), Art. 23(1a): average renewable electricity share of the
    two previous years. -/
def twoYearAverage (s1 s2 : Nat) : Nat := (s1 + s2) / 2

/-- Art. 27(1)(c)(iii), Art. 27(2)(i): renewable electricity supplied to transport; full when
    obtained from a direct connection to a renewable installation. -/
def renewableElectricityToTransport (supplied avgShareBp : Nat) (direct : Bool) : Nat :=
  if direct then supplied else supplied * avgShareBp / 10000

/-- Art. 27(6), second and third subparagraphs: electricity used for RFNBOs counts as fully
    renewable on a direct connection to an installation commissioned no earlier than the RFNBO
    plant and not drawing from the grid, or on grid supply whose renewable nature is
    demonstrated. -/
def rfnboElectricityFullyRenewable (direct notEarlier noGridDraw gridDemonstrated : Bool) :
    Bool :=
  (direct && notEarlier && noGridDraw) || gridDemonstrated

/-- Annex V, Part C, point 19: fossil fuel comparator for transport EF(t), g CO2eq/MJ. -/
def efTransport : Nat := 94

/-- Annex V, Part C, point 19 and Art. 27(1)(a)(iii): comparator for electricity ECF(e). -/
def ecfElectricity : Nat := 183

/-- Art. 27(1)(a)(i), (ii): a lot of renewable fuel and its savings (basis points). -/
structure FuelLot where
  /-- Energy supplied to all transport modes. -/
  energy : Nat
  /-- Greenhouse gas emissions savings under Art. 31 or Art. 29a(3). -/
  savingBp : Nat
  deriving Repr

/-- Art. 27(1)(a)(i), (ii): emissions saved by renewable fuels (g CO2eq). -/
def fuelSavings : List FuelLot → Nat
  | [] => 0
  | l :: ls => l.energy * l.savingBp * efTransport / 10000 + fuelSavings ls

/-- Art. 27(1): inputs of the intensity calculation. -/
structure GhgInputs where
  /-- Fuels supplied to all transport modes. -/
  fuels : Nat
  /-- Electricity supplied to all transport modes. -/
  electricity : Nat
  /-- Renewable fuels with their savings. -/
  renewableFuels : List FuelLot
  /-- Renewable electricity supplied (Art. 27(1)(c)(iii)). -/
  renewableElectricity : Nat
  deriving Repr

/-- Art. 27(1)(a): total savings. -/
def ghgSavings (g : GhgInputs) : Nat :=
  fuelSavings g.renewableFuels + g.renewableElectricity * ecfElectricity

/-- Art. 27(1)(b): baseline; until 31 December 2030 all energy at EF(t), from 1 January 2031
    fuels at EF(t) and electricity at ECF(e). -/
def ghgBaseline (year : Nat) (g : GhgInputs) : Nat :=
  if year ≤ 2030 then (g.fuels + g.electricity) * efTransport
  else g.fuels * efTransport + g.electricity * ecfElectricity

/-- Art. 27(1)(d): greenhouse gas intensity reduction (basis points). -/
def ghgReductionBp (year : Nat) (g : GhgInputs) : Nat := ghgSavings g * 10000 / ghgBaseline year g

/-- Art. 27(1)(b): the 2031 baseline is never lower than the earlier one. -/
theorem baseline_rises (g : GhgInputs) {y1 y2 : Nat} (h1 : y1 ≤ 2030) (h2 : 2030 < y2) :
    ghgBaseline y1 g ≤ ghgBaseline y2 g := by
  unfold ghgBaseline efTransport ecfElectricity
  rw [ite_eq_left h1, ite_eq_right (by omega)]
  omega

/-- Art. 27(1)(b): the same savings give a lower or equal reduction from 2031. -/
theorem reduction_falls (g : GhgInputs) {y1 y2 : Nat} (h1 : y1 ≤ 2030) (h2 : 2030 < y2)
    (hp : 0 < ghgBaseline y1 g) : ghgReductionBp y2 g ≤ ghgReductionBp y1 g :=
  Nat.div_le_div_left (baseline_rises g h1 h2) hp

/-! ## Art. 29: sustainability and greenhouse gas saving criteria -/

/-- Art. 29(1): feedstock classes with different criteria. -/
inductive Feedstock where
  /-- Agricultural biomass (crops). -/
  | agricultural
  /-- Forest biomass. -/
  | forest
  /-- Agricultural, aquaculture, fisheries and forestry residues. -/
  | agriForestResidue
  /-- Other waste and residues. -/
  | otherWaste
  /-- Municipal solid waste used for electricity, heating and cooling. -/
  | municipalSolidWastePower
  deriving DecidableEq, Repr

/-- Art. 29(1), first and second subparagraphs: the sustainability criteria of Art. 29(2) to (7)
    apply, except to waste and residues other than agricultural, aquaculture, fisheries and
    forestry residues. -/
def sustainabilityRequired : Feedstock → Bool
  | .otherWaste | .municipalSolidWastePower => false
  | _ => true

/-- Art. 29(1), third subparagraph: municipal solid waste power is exempt from Art. 29(10). -/
def ghgCriterionRequired : Feedstock → Bool
  | .municipalSolidWastePower => false
  | _ => true

/-- Art. 29(1), fourth subparagraph: form of biomass fuel. -/
inductive BiomassForm where
  | solid
  | gaseous
  deriving DecidableEq, Repr

/-- Art. 29(1), fourth subparagraph, points (a), (b): biomass fuels must meet the criteria in
    installations of at least 7,5 MW (solid) or 2 MW (gaseous) total rated thermal input. -/
def biomassInScope (f : BiomassForm) (thermalInputKW : Nat) : Bool :=
  match f with
  | .solid => decide (7500 ≤ thermalInputKW)
  | .gaseous => decide (2000 ≤ thermalInputKW)

/-- Art. 29(1), fourth subparagraph, point (c)(i): installations producing gaseous biomass fuels
    with an average biomethane flow above 200 m3 methane equivalent per hour. -/
def biomethaneInScope (flowM3h : Nat) : Bool := decide (200 < flowM3h)

/-- Art. 29(10): the two families of thresholds. -/
inductive BioCategory where
  /-- Points (a) to (c): biofuels, biogas consumed in transport, bioliquids. -/
  | fuelOrBioliquid
  /-- Points (d) to (h): electricity, heating and cooling from biomass fuels. -/
  | biomassPower
  deriving DecidableEq, Repr

/-- Art. 29(10): an installation. -/
structure BioInstallation where
  /-- Points (a) to (c) or (d) to (h). -/
  category : BioCategory
  /-- Art. 29(10), second subparagraph: start of physical production. -/
  start : Date
  /-- Total rated thermal input, kW. -/
  thermalInputKW : Nat
  /-- Gaseous biomass fuels. -/
  gaseous : Bool
  deriving Repr

/-- Art. 29(10)(a): last start date for the 50 % threshold. -/
def lastOld : Date := ⟨2015, 10, 5⟩

/-- Art. 29(10)(b): last start date for the 60 % threshold. -/
def last2020 : Date := ⟨2020, 12, 31⟩

/-- Art. 29(10)(e) to (h): 1 January 2021. -/
def jan2021 : Date := ⟨2021, 1, 1⟩

/-- Art. 29(10)(d) to (f): 20 November 2023. -/
def nov2023 : Date := ⟨2023, 11, 20⟩

/-- Art. 29(10)(e), (g): 31 December 2029. -/
def dec2029 : Date := ⟨2029, 12, 31⟩

/-- Art. 29(10)(g), (h): 1 January 2026. -/
def jan2026 : Date := ⟨2026, 1, 1⟩

/-- Art. 29(10)(a) to (c): threshold in percent by start date: 50, 60 or 65. -/
def fuelThreshold (start : Date) : Nat :=
  if start.toDays ≤ lastOld.toDays then 50
  else if start.toDays ≤ last2020.toDays then 60 else 65

/-- Art. 29(10)(f) to (h): the date on which an installation has operated for 15 years. -/
def fifteenYears (start : Date) : Date := start.addMonths 180

/-- Helper for Art. 29(10)(g), (h): the later of two dates. -/
def laterOf (a b : Date) : Date := if a.toDays ≤ b.toDays then b else a

/-- Helper for Art. 29(10)(g): the earlier of two dates. -/
def earlierOf (a b : Date) : Date := if a.toDays ≤ b.toDays then a else b

/-- Art. 29(10)(d): started after 20 November 2023, 80 %. -/
def pointD (i : BioInstallation) : Option Nat :=
  if nov2023.toDays < i.start.toDays then some 80 else none

/-- Art. 29(10)(e): 10 MW or more, started 1 January 2021 to 20 November 2023: 70 % until
    31 December 2029, 80 % from 1 January 2030. -/
def pointE (i : BioInstallation) (asOf : Date) : Option Nat :=
  if jan2021.toDays ≤ i.start.toDays ∧ i.start.toDays ≤ nov2023.toDays ∧
      10000 ≤ i.thermalInputKW then
    some (if asOf.toDays ≤ dec2029.toDays then 70 else 80)
  else none

/-- Art. 29(10)(f): gaseous, 10 MW or less, started 1 January 2021 to 20 November 2023: 70 %
    before 15 years of operation, 80 % after. -/
def pointF (i : BioInstallation) (asOf : Date) : Option Nat :=
  if jan2021.toDays ≤ i.start.toDays ∧ i.start.toDays ≤ nov2023.toDays ∧
      i.thermalInputKW ≤ 10000 ∧ i.gaseous = true then
    some (if asOf.toDays < (fifteenYears i.start).toDays then 70 else 80)
  else none

/-- Art. 29(10)(g): 10 MW or more, started before 2021: 80 % after 15 years, at the earliest
    from 1 January 2026, at the latest from 31 December 2029. -/
def pointG (i : BioInstallation) (asOf : Date) : Option Nat :=
  if i.start.toDays < jan2021.toDays ∧ 10000 ≤ i.thermalInputKW ∧
      (earlierOf dec2029 (laterOf jan2026 (fifteenYears i.start))).toDays ≤ asOf.toDays then
    some 80
  else none

/-- Art. 29(10)(h): gaseous, 10 MW or less, started before 2021: 80 % after 15 years and at the
    earliest from 1 January 2026. -/
def pointH (i : BioInstallation) (asOf : Date) : Option Nat :=
  if i.start.toDays < jan2021.toDays ∧ i.thermalInputKW ≤ 10000 ∧ i.gaseous = true ∧
      (laterOf jan2026 (fifteenYears i.start)).toDays ≤ asOf.toDays then
    some 80
  else none

/-- Helper for Art. 29(10): the higher of two optional thresholds. -/
def optMax : Option Nat → Option Nat → Option Nat
  | none, b => b
  | some a, none => some a
  | some a, some b => some (max a b)

/-- Art. 29(10)(d) to (h): threshold for biomass power, heating and cooling on `asOf`. -/
def powerThreshold (i : BioInstallation) (asOf : Date) : Option Nat :=
  optMax (pointD i) (optMax (pointE i asOf) (optMax (pointF i asOf)
    (optMax (pointG i asOf) (pointH i asOf))))

/-- Art. 29(10): minimum savings in percent on `asOf`, `none` where no threshold applies. -/
def ghgThreshold (i : BioInstallation) (asOf : Date) : Option Nat :=
  match i.category with
  | .fuelOrBioliquid => some (fuelThreshold i.start)
  | .biomassPower => powerThreshold i asOf

/-- Art. 29(10)(a) to (c): a later start never lowers the threshold. -/
theorem fuelThreshold_mono {a b : Date} (h : a ≤ b) : fuelThreshold a ≤ fuelThreshold b := by
  have h' : a.toDays ≤ b.toDays := h
  unfold fuelThreshold
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 29(10)(a) to (c): thresholds lie between 50 % and 65 %. -/
theorem fuelThreshold_bounds (d : Date) : 50 ≤ fuelThreshold d ∧ fuelThreshold d ≤ 65 := by
  unfold fuelThreshold; split <;> (try split) <;> omega

/-- Helper for Art. 29(10): a value guarded by a condition is at most 80. -/
theorem ite_some_le {c : Prop} [Decidable c] {v : Nat} (hv : v ≤ 80) :
    ∀ t, (if c then some v else none) = some t → t ≤ 80 := by
  intro t h
  split at h
  · simp only [Option.some.injEq] at h; omega
  · simp at h

/-- Helper for Art. 29(10): the higher of two thresholds at most 80 is at most 80. -/
theorem optMax_le {a b : Option Nat} (ha : ∀ t, a = some t → t ≤ 80)
    (hb : ∀ t, b = some t → t ≤ 80) : ∀ t, optMax a b = some t → t ≤ 80 := by
  intro t h
  rcases a with _ | x <;> rcases b with _ | y
  · simp [optMax] at h
  · simp only [optMax] at h; exact hb t h
  · simp only [optMax, Option.some.injEq] at h; subst h; exact ha x rfl
  · simp only [optMax, Option.some.injEq] at h; subst h
    exact Nat.max_le.2 ⟨ha x rfl, hb y rfl⟩

/-- Art. 29(10)(d) to (h): no threshold for biomass power exceeds 80 %. -/
theorem powerThreshold_le (i : BioInstallation) (asOf : Date) :
    ∀ t, powerThreshold i asOf = some t → t ≤ 80 := by
  unfold powerThreshold pointD pointE pointF pointG pointH
  refine optMax_le (ite_some_le (by omega)) (optMax_le (ite_some_le ?_)
    (optMax_le (ite_some_le ?_) (optMax_le (ite_some_le (by omega)) (ite_some_le (by omega)))))
  · split <;> omega
  · split <;> omega

/-- Art. 29(10)(d): biomass power installations started after 20 November 2023 need 80 %, on
    any date. -/
theorem late_biomass_eighty (i : BioInstallation) (h : nov2023.toDays < i.start.toDays)
    (asOf : Date) : powerThreshold i asOf = some 80 := by
  have hj : jan2021.toDays ≤ nov2023.toDays := by decide
  have hD : pointD i = some 80 := by unfold pointD; rw [ite_eq_left h]
  have hE : pointE i asOf = none := by
    unfold pointE; rw [ite_eq_right]; exact fun hc => by have := hc.2.1; omega
  have hF : pointF i asOf = none := by
    unfold pointF; rw [ite_eq_right]; exact fun hc => by have := hc.2.1; omega
  have hG : pointG i asOf = none := by
    unfold pointG; rw [ite_eq_right]; exact fun hc => by have := hc.1; omega
  have hH : pointH i asOf = none := by
    unfold pointH; rw [ite_eq_right]; exact fun hc => by have := hc.1; omega
  unfold powerThreshold
  rw [hD, hE, hF, hG, hH]
  rfl

/-- Art. 29(10), points (a) to (c): biofuels always have a threshold. -/
theorem fuel_has_threshold (i : BioInstallation) (h : i.category = .fuelOrBioliquid)
    (asOf : Date) : ghgThreshold i asOf = some (fuelThreshold i.start) := by
  simp [ghgThreshold, h]

/-- Annex V, Part C, point 3, and Annex VI, Part B, point 3: SAVING = (EF - EB) / EF, in basis
    points, for a comparator `ef` and emissions `eb` (g CO2eq/MJ). -/
def savingBp (ef eb : Nat) : Nat := (ef - eb) * 10000 / ef

/-- Art. 29(10): do emissions `eb` against comparator `ef` reach `pct` percent savings? -/
def meetsSaving (pct ef eb : Nat) : Bool := decide (ef * pct ≤ (ef - eb) * 100)

/-- Art. 29(10): lower emissions never fail a threshold that higher emissions meet. -/
theorem meetsSaving_mono {pct ef e1 e2 : Nat} (h : e1 ≤ e2) (h2 : meetsSaving pct ef e2 = true) :
    meetsSaving pct ef e1 = true := by
  simp only [meetsSaving, decide_eq_true_eq] at *
  have : (ef - e2) * 100 ≤ (ef - e1) * 100 := Nat.mul_le_mul_right 100 (by omega)
  omega

/-- Annex VI, Part B, point 19: electricity comparator for biomass fuels (outermost regions 212). -/
def ecfElectricityBiomass (outermost : Bool) : Nat := if outermost then 212 else 183

/-- Annex V, Part C, point 19 and Annex VI, Part B, point 19: heat comparator (124 where a direct
    physical substitution of coal is shown, for biomass fuels). -/
def ecfHeat (coalSubstitution : Bool) : Nat := if coalSubstitution then 124 else 80

end EuLaw.Energy.Renewables
