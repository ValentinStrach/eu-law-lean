import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Directive (EU) 2016/802 relating to a reduction in the sulphur content of certain liquid fuels
  (codification)

Source: Directive (EU) 2016/802 of the European Parliament and of the Council of 11 May 2016,
OJ L 132, 21.5.2016, p. 58, ELI <http://data.europa.eu/eli/dir/2016/802/oj>, version 32016L0802
(CELLAR). CELLAR records no amending act and no corrigendum, so the original text is the text in
force. It codifies Council Directive 1999/32/EC as amended by Directives 2005/33/EC, 2009/30/EC
and 2012/33/EU (Annex III, Part A), which it repeals (Art. 19).

Units: sulphur content in hundredths of a per cent by mass (so 1,00 % = 100 and
0,10 % = 10); SO2 emissions of combustion plants in mg/Nm3 at 3 % oxygen by volume on a dry
basis; CO2 in hundredths of a per cent by volume; the Annex I ratios in tenths.

Checked figures and rules:
* Art. 1(2): the eight uses to which the limits do not apply; outermost regions only if air
  quality standards are respected and no heavy fuel oil above 3 % by mass is used (1(2)(d));
  damage only with reasonable measures and prompt repair, never with intent or recklessness
  (1(2)(g)); abatement methods under Arts. 8 and 10, without prejudice to Art. 5 (1(2)(h)).
* Art. 2: heavy fuel oil (CN codes, or less than 65 % by volume distilled at 250 °C by ASTM D86,
  or distillation not determinable), gas oil (CN codes, or less than 65 % at 250 °C and at least
  85 % at 350 °C; road diesel and fuels for non-road mobile machinery and tractors excluded),
  marine fuel, marine diesel oil (ISO 8217 grade DMB), marine gas oil (DMX, DMA, DMZ), passenger
  ship (more than 12 passengers), ships at berth, placing on the market (export in cargo tanks
  excluded), outermost regions (Art. 349 TFEU).
* Art. 3(1): heavy fuel oil at most 1,00 % by mass. Art. 3(2), until 31 December 2015, and
  Art. 3(3), from 1 January 2016: derogations for monitored combustion plants meeting the SO2
  emission limits of Directive 2001/80/EC or of Annex V to Directive 2010/75/EU, or a monthly
  average of at most 1 700 mg/Nm3, and for refineries averaging at most 1 700 mg/Nm3; a plant
  burning heavy fuel oil above 1,00 % needs a permit with emission limits.
* Art. 4: gas oil at most 0,10 % by mass.
* Art. 5: marine fuels used in the territory at most 3,50 % by mass, except fuels supplied to
  ships using abatement methods in closed mode.
* Art. 6(1): territorial seas, exclusive economic zones and pollution control zones: 3,50 % from
  18 June 2014 and 0,50 % from 1 January 2020, for all flags.
* Art. 6(2): within SOx Emission Control Areas: 1,00 % until 31 December 2014, 0,10 % from
  1 January 2015. Art. 6(3): for a new area designated by the IMO, paragraph 2 applies 12 months
  after the designation enters into force.
* Art. 6(4) and the second subparagraph of 6(5): Member States enforce at least for ships flying
  their flag and, in their ports, ships of all flags (for 6(4) only Member States bordering a
  SOx Emission Control Area).
* Art. 6(5): passenger ships on regular services to or from Union ports, outside SOx Emission
  Control Areas: 1,50 % until 1 January 2020.
* Art. 6(6) and 6(9): logbooks and bunker delivery notes with a sealed sample; 6(8): the
  non-availability defence (record, evidence of purchase attempts, no deviation required).
* Art. 6(10): marine diesel oil placed on the market at most 1,50 %; Art. 7(3): marine gas oil
  placed on the market at most 0,10 %.
* Art. 7(1) and (2): ships at berth at most 0,10 %, with time allowed for fuel changeover; not
  where the published timetable has the ship at berth for less than two hours, nor for ships
  that switch off all engines and use shore-side electricity.
* Art. 8 and Annex I: abatement methods allowed for all flags as an alternative to Arts. 6 and 7
  if they continuously achieve equivalent reductions; Annex I ratios SO2 (ppm) / CO2 (% v/v):
  151,7 for 3,50 %, 65,0 for 1,50 %, 43,3 for 1,00 %, 21,7 for 0,50 %, 4,3 for 0,10 %, only for
  petroleum-based distillate or residual fuel oils. Annex II: washwater from chemical exhaust gas
  cleaning not discharged unless shown harmless; with caustic soda, MEPC.184(59) and pH at most
  8,0 suffice; biofuel mixtures must meet Arts. 5, 6(1), (2), (5) and 7.
* Art. 9: approval under Directive 96/98/EC or the procedure of Art. 3(2) of Regulation (EC)
  No 2099/2002.
* Art. 10: trials exempt from Arts. 6 and 7 if notified at least 6 months before, permits of at
  most 18 months, continuous tamper-proof monitoring, equivalent reductions, waste management,
  impact assessment, and results public within 6 months of the end.
* Art. 12: in a supply crisis the Commission may authorise a higher limit under Arts. 3 and 4 for
  at most 6 months; referral to the Council within 1 month, Council decision within 2 months.
* Art. 13: sampling from the date the limit comes into force; logbooks and bunker delivery notes,
  sampling at delivery (MEPC.182(59)) or in tanks and sealed samples; reference methods
  ISO 8754 (2003) or EN ISO 14596:2007.
* Art. 14(1): Member State reports by 30 June on the preceding year; Commission report within
  12 months.
* Art. 16: delegation for 5 years from 17 December 2012, tacitly extended; report 9 months and
  opposition 3 months before the end; objection period 3 months, extendable by 3 months.
* Art. 17(2): examination procedure; no opinion bars adoption.
* Art. 18: fines may at least deprive offenders of the economic benefit and increase for repeated
  infringements.
* Art. 19: repeal of Directive 1999/32/EC. Art. 20: entry into force on the twentieth day after
  publication, 10 June 2016.

Differences from the figures given with the task:
* Art. 7(2)(a): the berth rule does not start "after two hours at berth". It applies from
  arrival (after the changeover time); it is lifted only where, according to published
  timetables, the ship is due to be at berth for less than two hours.
* Art. 6(5): the 1,50 % limit applies to passenger ships on regular services only outside SOx
  Emission Control Areas and only until 1 January 2020. Marine diesel oil (1,50 %) and marine
  gas oil (0,10 %) are limits on placing on the market (Arts. 6(10) and 7(3)), not on use.
* The Mediterranean Sea is not named in the Directive. Art. 6(3) gives the rule: paragraph 2
  applies 12 months after the IMO designation enters into force. The date of entry into force of
  the Mediterranean designation is an input of the tests, not read in this run.

Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

Assumptions:
* Art. 1(2)(d)(ii): the cap of 3 % is checked against the highest sulphur content of heavy fuel
  oil used in the region (`maxHfoSulphurInRegion`).
* Art. 2(a)(ii) and (b): road diesel and fuels for non-road mobile machinery and tractors, which
  Art. 2(b) excludes from gas oil, are left outside both definitions (they fall under Directive
  98/70/EC, see `EuLaw.Energy.FuelQuality`); the CN code routes are Boolean inputs.
* Art. 3(2) and (3): a plant in the scope of Directive 2001/80/EC is classified by the provision of
  that Directive applicable to it (`PlantKind`); from 1 January 2016 such plants fall under
  Art. 3(3)(a) if within Chapter III of Directive 2010/75/EU and under (b) otherwise. The permit
  requirement of the last subparagraph of Art. 3(3) is applied at every date.
* Art. 5: applied only where the ship is within the territory (`inTerritory`); Art. 6(1) covers
  the exclusive economic zone and pollution control zones from 18 June 2014.
* Art. 6(2)(a) and 6(5): the codified text gives no start date; the limits are applied from the
  date a SOx Emission Control Area applies (`Seca.appliesFrom`) and without start date for 6(5).
* Art. 6(5): "until 1 January 2020" is read as up to 31 December 2019; from 1 January 2020
  Art. 6(1)(b) is stricter anyway.
* Art. 7(1): the changeover time allowed is an input (`changeoverWindow`); Art. 7(2)(a) needs a
  published timetable (`scheduledBerthMinutes = none` if there is none).
* Art. 8(2): the binding limit is the strictest of Arts. 6 and 7 at the time and place; Art. 5
  still applies to a ship using abatement methods unless they operate in closed mode.
* Arts. 10, 12 and 16: periods in months are computed with `Date.addMonths`; "at least 6 months
  before" means the notification date plus 6 months is not after the start of the trial; the
  2-month period of the Council in Art. 12 runs from the referral.
* Art. 14(1): the Commission's 12 months run from 30 June of the reporting year.
-/

namespace EuLaw.Environment.SulphurFuels

open EuLaw.Time

/-! ## Dates (Arts. 19 and 20) -/

/-- Art. 20: publication in OJ L 132 of 21 May 2016. -/
def published : Date := ⟨2016, 5, 21⟩

/-- Art. 20: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 20: the Directive entered into force on 10 June 2016. -/
theorem inForce_eq : inForce = ⟨2016, 6, 10⟩ := by decide

/-- Art. 19: Directive 1999/32/EC is repealed; it governs only dates before the entry into force
of this Directive. -/
def repealedDirectiveGoverns (d : Date) : Bool := d < inForce

/-! ## Scope and exclusions (Art. 1) -/

/-- Art. 1(2), second subparagraph, points (a) to (h): uses to which the limits do not apply. -/
inductive Exclusion where
  | researchAndTesting
  | processingBeforeCombustion
  | refiningIndustry
  | outermostRegion
  | militaryService
  | shipSafetyOrSavingLife
  | damage
  | abatementMethod
  deriving DecidableEq, Repr

/-- Art. 1(2)(d), (g) and (h): the facts on which the conditional exclusions depend. -/
structure ExclusionFacts where
  /-- Art. 1(2)(d)(i): air quality standards respected in the outermost region. -/
  airQualityRespected : Bool := true
  /-- Art. 1(2)(d)(ii): highest sulphur content of heavy fuel oil used in the region. -/
  maxHfoSulphurInRegion : Nat := 0
  /-- Art. 1(2)(g): all reasonable measures taken after the damage. -/
  reasonableMeasures : Bool := true
  /-- Art. 1(2)(g): repair as soon as possible. -/
  promptRepair : Bool := true
  /-- Art. 1(2)(g), last sentence: owner or master acted with intent or recklessly. -/
  intentOrReckless : Bool := false
  /-- Art. 1(2)(h): the abatement method complies with Arts. 8 and 10. -/
  abatementCompliant : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(2)(d)(ii): heavy fuel oil above 3 % by mass may not be used in outermost regions. -/
def outermostHfoCap : Nat := 300

/-- Art. 1(2): whether the exclusion applies, given its conditions. -/
def exclusionApplies (f : ExclusionFacts) : Exclusion → Bool
  | .outermostRegion => f.airQualityRespected && decide (f.maxHfoSulphurInRegion ≤ outermostHfoCap)
  | .damage => f.reasonableMeasures && f.promptRepair && !f.intentOrReckless
  | .abatementMethod => f.abatementCompliant
  | _ => true

/-- Art. 1(2)(g): intent or recklessness always defeats the damage exclusion. -/
theorem damage_reckless (f : ExclusionFacts) (h : f.intentOrReckless = true) :
    exclusionApplies f .damage = false := by
  simp [exclusionApplies, h]

/-- Art. 2(n): the outermost regions referred to in Art. 349 TFEU. -/
inductive OutermostRegion where
  | frenchOverseasDepartments
  | azores
  | madeira
  | canaryIslands
  deriving DecidableEq, Repr

/-! ## Definitions of the fuels (Art. 2) -/

/-- Art. 2(d) and (e): ISO 8217, Table I grades relevant to marine diesel and gas oil. -/
inductive IsoGrade where
  | DMX
  | DMA
  | DMZ
  | DMB
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a) to (e): the facts that classify a liquid fuel. -/
structure Fuel where
  /-- Art. 2(a) to (c): petroleum-derived liquid fuel. -/
  petroleumDerived : Bool := true
  /-- Art. 2(c): intended for use or in use on board a vessel. -/
  marine : Bool := false
  /-- Art. 2(d) and (e): ISO 8217 grade of a marine fuel. -/
  isoGrade : IsoGrade := .other
  /-- Art. 2(a)(i): CN codes 2710 19 51 to 2710 19 68, 2710 20 31, 2710 20 35 or 2710 20 39. -/
  cnHeavy : Bool := false
  /-- Art. 2(b)(i): CN codes 2710 19 25, 2710 19 29, 2710 19 47, 2710 19 48, 2710 20 17 or
  2710 20 19. -/
  cnGasOil : Bool := false
  /-- Art. 2(b), last subparagraph: diesel fuel of Directive 98/70/EC or fuel for non-road mobile
  machinery and agricultural tractors. -/
  dieselOrNonRoad : Bool := false
  /-- Art. 2(a)(ii) and (b)(ii): per cent by volume (including losses) distilled at 250 °C by
  ASTM D86; `none` if it cannot be determined by that method. -/
  distils250 : Option Nat := none
  /-- Art. 2(b)(ii): per cent by volume (including losses) distilled at 350 °C. -/
  distils350 : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 2(a) to (e): the categories of fuel with a sulphur limit. -/
inductive FuelClass where
  | heavyFuelOil
  | gasOil
  | marineDieselOil
  | marineGasOil
  | otherMarineFuel
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(b): gas oil, by CN code or by distillation (less than 65 % at 250 °C, at least 85 % at
350 °C), excluding marine fuel, road diesel and non-road fuels. -/
def isGasOil (f : Fuel) : Bool :=
  f.petroleumDerived && !f.marine && !f.dieselOrNonRoad &&
    (f.cnGasOil ||
      match f.distils250 with
      | some p => decide (p < 65) && decide (85 ≤ f.distils350)
      | none => false)

/-- Art. 2(a): heavy fuel oil, by CN code, or by distillation (less than 65 % at 250 °C or not
determinable), other than gas oil and marine fuel. -/
def isHeavyFuelOil (f : Fuel) : Bool :=
  f.petroleumDerived && !f.marine && !f.dieselOrNonRoad && !isGasOil f &&
    (f.cnHeavy ||
      match f.distils250 with
      | some p => decide (p < 65)
      | none => true)

/-- Art. 2(a) to (e): classification of a liquid fuel. -/
def classify (f : Fuel) : FuelClass :=
  if !f.petroleumDerived then .outside
  else if f.marine then
    match f.isoGrade with
    | .DMB => .marineDieselOil
    | .DMX | .DMA | .DMZ => .marineGasOil
    | .other => .otherMarineFuel
  else if isGasOil f then .gasOil
  else if isHeavyFuelOil f then .heavyFuelOil
  else .outside

/-- Art. 2(a)(ii): gas oil is never heavy fuel oil. -/
theorem gasOil_not_heavy (f : Fuel) (h : isGasOil f = true) : isHeavyFuelOil f = false := by
  simp [isHeavyFuelOil, h]

/-- Art. 2(c): a marine fuel is never classified as heavy fuel oil or gas oil. -/
theorem marine_not_landFuel (f : Fuel) (h : f.marine = true) :
    classify f ≠ .heavyFuelOil ∧ classify f ≠ .gasOil := by
  unfold classify
  cases hp : f.petroleumDerived <;> simp [h] <;> cases f.isoGrade <;> simp

/-- Art. 2(a)(ii), second sentence: a non-marine petroleum fuel whose distillation cannot be
determined by ASTM D86, and which is not gas oil by CN code or excluded, is heavy fuel oil. -/
theorem undetermined_is_heavy (f : Fuel) (hp : f.petroleumDerived = true) (hm : f.marine = false)
    (hd : f.dieselOrNonRoad = false) (hc : f.cnGasOil = false) (h250 : f.distils250 = none) :
    classify f = .heavyFuelOil := by
  simp [classify, isGasOil, isHeavyFuelOil, hp, hm, hd, hc, h250]

/-- Art. 2(m): supply for export in ships' cargo tanks is not placing on the market. -/
def placingOnMarket (forExportInCargoTanks : Bool) : Bool := !forExportInCargoTanks

/-- Art. 2(i): a passenger ship carries more than 12 passengers (crew and children under one
year not counted). -/
def isPassengerShip (passengers : Nat) : Bool := decide (12 < passengers)

/-! ## Heavy fuel oil and gas oil (Arts. 3, 4 and 12) -/

/-- Art. 3(1): maximum sulphur content of heavy fuel oil, 1,00 % by mass. -/
def hfoLimit : Nat := 100

/-- Art. 3(2)(b) to (d) and 3(3)(a) to (c): monthly average SO2 emissions of at most
1 700 mg/Nm3 at 3 % oxygen by volume on a dry basis. -/
def monthlySO2Cap : Nat := 1700

/-- Art. 3(3): the derogations of paragraph 3 apply from 1 January 2016 (paragraph 2 until
31 December 2015). -/
def hfoPhaseTwo : Date := ⟨2016, 1, 1⟩

/-- Art. 3(2) and (3): the kind of combustion plant burning the heavy fuel oil. -/
inductive PlantKind where
  /-- Art. 3(2)(a): Directive 2001/80/EC plant subject to its Art. 4(1), (2) or 4(3)(a). -/
  | lcp2001Main
  /-- Art. 3(2)(b): Directive 2001/80/EC plant subject to its Art. 4(3)(b) and 4(6). -/
  | lcp2001Other
  /-- Art. 3(3)(a): plant in the scope of Chapter III of Directive 2010/75/EU. -/
  | iedChapterIII
  /-- Art. 3(2)(d) and 3(3)(c): combustion in a refinery (emissions averaged over its plants). -/
  | refinery
  /-- Art. 3(2)(c) and 3(3)(b): any other plant. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3): the facts of a combustion plant. -/
structure Plant where
  kind : PlantKind
  /-- Art. 3(2)(a) and 3(3)(a): complies with the SO2 emission limits of Directive 2001/80/EC
  or Annex V to Directive 2010/75/EU. -/
  compliesWithElv : Bool := false
  /-- Art. 3(3)(a): those emission limit values are applicable under Directive 2010/75/EU. -/
  elvApplicable : Bool := true
  /-- Monthly average SO2 emissions in mg/Nm3 at 3 % O2, dry (for a refinery, the average of
  Art. 3(2)(d) or 3(3)(c)). -/
  monthlySO2 : Nat
  /-- Art. 3(2) and (3): appropriate monitoring of emissions by the competent authorities. -/
  monitored : Bool := true
  /-- Art. 3(3), last subparagraph: permit specifying the emission limits. -/
  permitWithElv : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(2), until 31 December 2015, and Art. 3(3), from 1 January 2016: whether a plant may
burn heavy fuel oil above 1,00 %. -/
def hfoDerogation (d : Date) (p : Plant) : Bool :=
  p.monitored &&
    (if d < hfoPhaseTwo then
      match p.kind with
      | .lcp2001Main => p.compliesWithElv
      | _ => decide (p.monthlySO2 ≤ monthlySO2Cap)
    else
      match p.kind with
      | .iedChapterIII =>
        if p.elvApplicable then p.compliesWithElv else decide (p.monthlySO2 ≤ monthlySO2Cap)
      | _ => decide (p.monthlySO2 ≤ monthlySO2Cap))

/-- Art. 3: whether heavy fuel oil with sulphur content `s` may be used in plant `p` on date
`d`. -/
def hfoUseLawful (d : Date) (s : Nat) (p : Plant) : Bool :=
  decide (s ≤ hfoLimit) || (hfoDerogation d p && p.permitWithElv)

/-- Art. 3(1): fuel within 1,00 % is lawful in every plant. -/
theorem hfo_within_limit (d : Date) (s : Nat) (p : Plant) (h : s ≤ hfoLimit) :
    hfoUseLawful d s p = true := by
  simp [hfoUseLawful, h]

/-- Art. 3(2) and (3): without monitoring there is no derogation. -/
theorem hfo_unmonitored (d : Date) (s : Nat) (p : Plant) (hm : p.monitored = false)
    (hs : hfoLimit < s) : hfoUseLawful d s p = false := by
  simp [hfoUseLawful, hfoDerogation, hm]
  omega

/-- Art. 3: lawfulness is preserved by a lower sulphur content. -/
theorem hfo_mono (d : Date) (p : Plant) {s t : Nat} (hst : s ≤ t)
    (h : hfoUseLawful d t p = true) : hfoUseLawful d s p = true := by
  simp only [hfoUseLawful, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · left; exact Nat.le_trans hst h
  · right; exact h

/-- Art. 4: maximum sulphur content of gas oil, 0,10 % by mass. -/
def gasOilLimit : Nat := 10

/-- Art. 12: a Commission authorisation of a higher limit after a sudden change in supply. -/
structure SupplyAuthorisation where
  higherLimit : Nat
  start : Date
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 12: the authorisation may not exceed 6 months. -/
def SupplyAuthorisation.valid (a : SupplyAuthorisation) : Bool := decide (a.months ≤ 6)

/-- Art. 12: whether a valid authorisation covers date `d`. -/
def SupplyAuthorisation.covers (a : SupplyAuthorisation) (d : Date) : Bool :=
  a.valid && decide (a.start ≤ d) && decide (d < a.start.addMonths a.months)

/-- Arts. 3, 4 and 12: the limit applicable on date `d`, raised by an authorisation covering it. -/
def effectiveLimit (base : Nat) (auth : Option SupplyAuthorisation) (d : Date) : Nat :=
  match auth with
  | some a => if a.covers d then max base a.higherLimit else base
  | none => base

/-- Art. 12: an authorisation never lowers the limit of Art. 3 or 4. -/
theorem base_le_effective (base : Nat) (auth : Option SupplyAuthorisation) (d : Date) :
    base ≤ effectiveLimit base auth d := by
  unfold effectiveLimit
  split
  · split
    · exact Nat.le_max_left _ _
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 12: an authorisation of more than 6 months has no effect. -/
theorem overlong_authorisation (a : SupplyAuthorisation) (h : 6 < a.months) (base : Nat)
    (d : Date) : effectiveLimit base (some a) d = base := by
  simp [effectiveLimit, SupplyAuthorisation.covers, SupplyAuthorisation.valid]
  omega

/-- Art. 12: any Member State may refer the decision to the Council within 1 month. -/
def councilReferralDeadline (notified : Date) : Date := notified.addMonths 1

/-- Art. 12: the Council may adopt a different decision within 2 months (of the referral). -/
def councilDecisionDeadline (referral : Date) : Date := referral.addMonths 2

/-! ## Marine fuels (Arts. 5 to 7) -/

/-- Art. 5: marine fuels used in the territory at most 3,50 % by mass. -/
def marineTerritoryLimit : Nat := 350

/-- Art. 6(1)(a): 3,50 % from 18 June 2014. -/
def general350From : Date := ⟨2014, 6, 18⟩

/-- Art. 6(1)(b): 0,50 % from 1 January 2020. -/
def general050From : Date := ⟨2020, 1, 1⟩

/-- Art. 6(2)(b): 0,10 % in SOx Emission Control Areas from 1 January 2015. -/
def seca010From : Date := ⟨2015, 1, 1⟩

/-- Art. 6(5): the passenger ship limit applies until 1 January 2020. -/
def passengerUntil : Date := ⟨2020, 1, 1⟩

/-- Art. 6(1): limit in territorial seas, exclusive economic zones and pollution control zones. -/
def generalLimit (d : Date) : Option Nat :=
  if general050From ≤ d then some 50
  else if general350From ≤ d then some 350
  else none

/-- Art. 6(2): limit within SOx Emission Control Areas (1,00 %, then 0,10 %). -/
def secaLimit (d : Date) : Nat := if seca010From ≤ d then 10 else 100

/-- Art. 6(5): limit for passenger ships on regular services outside SOx Emission Control
Areas. -/
def passengerLimit (d : Date) : Option Nat := if d < passengerUntil then some 150 else none

/-- Art. 7(1): ships at berth at most 0,10 % by mass. -/
def berthLimit : Nat := 10

/-- Art. 7(2)(a): the berth rule does not apply to stays due to last less than two hours. -/
def shortStayMinutes : Nat := 120

/-- Art. 2(h) and 6(2), (3): a SOx Emission Control Area and the date from which Art. 6(2)
applies to it. -/
structure Seca where
  name : String
  appliesFrom : Date
  deriving DecidableEq, Repr

/-- Art. 6(3): for a new area designated by the IMO, Art. 6(2) applies 12 months after the
designation enters into force. -/
def newSecaApplication (designationInForce : Date) : Date := designationInForce.addMonths 12

/-- Arts. 5 to 7: where a ship is, what it is and what it does. -/
structure Situation where
  /-- Art. 5: within the territory of a Member State (including its territorial sea). -/
  inTerritory : Bool := true
  /-- Art. 6(2): the SOx Emission Control Area the waters fall within, if any. -/
  seca : Option Seca := none
  /-- Art. 6(5) with Art. 2(i) and (j): passenger ship on regular services to or from a Union
  port. -/
  passengerRegular : Bool := false
  /-- Art. 2(l): ship at berth in a Union port. -/
  atBerth : Bool := false
  /-- Art. 7(1): within the time allowed to complete the fuel changeover after arrival or
  before departure. -/
  changeoverWindow : Bool := false
  /-- Art. 7(2)(a): time due at berth in minutes according to published timetables. -/
  scheduledBerthMinutes : Option Nat := none
  /-- Art. 7(2)(b): all engines switched off and shore-side electricity used. -/
  shorePower : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): whether the waters are in a SOx Emission Control Area applying on `d`. -/
def inSeca (d : Date) (s : Situation) : Bool :=
  match s.seca with
  | some z => decide (z.appliesFrom ≤ d)
  | none => false

/-- Art. 7(1) and (2): whether the berth limit applies. -/
def berthRuleApplies (s : Situation) : Bool :=
  s.atBerth && !s.changeoverWindow && !s.shorePower &&
    !(match s.scheduledBerthMinutes with
      | some m => decide (m < shortStayMinutes)
      | none => false)

/-- Helper for Arts. 6 and 7: the stricter of two optional limits. -/
def minOpt : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- Helper for Arts. 5 to 7: fuel `x` respects an optional limit. -/
def within : Option Nat → Nat → Bool
  | some l, x => decide (x ≤ l)
  | none, _ => true

/-- Helper for Arts. 6 and 7: meeting the stricter of two limits is meeting both. -/
theorem within_minOpt (a b : Option Nat) (x : Nat) :
    within (minOpt a b) x = true ↔ within a x = true ∧ within b x = true := by
  cases a <;> cases b <;> simp [within, minOpt, Nat.le_min]

/-- Art. 6(2): the SOx Emission Control Area limit, where applicable. -/
def secaPart (d : Date) (s : Situation) : Option Nat :=
  if inSeca d s then some (secaLimit d) else none

/-- Art. 6(5): the passenger ship limit, where applicable (outside SOx Emission Control Areas). -/
def passengerPart (d : Date) (s : Situation) : Option Nat :=
  if s.passengerRegular && !inSeca d s then passengerLimit d else none

/-- Art. 7(1): the berth limit, where applicable. -/
def berthPart (s : Situation) : Option Nat :=
  if berthRuleApplies s then some berthLimit else none

/-- Arts. 6 and 7: the binding limit, the strictest of those applicable (`none`: no limit under
those Articles). This is the limit to which Art. 8(2) requires equivalence. -/
def bindingLimit (d : Date) (s : Situation) : Option Nat :=
  minOpt (generalLimit d) (minOpt (secaPart d s) (minOpt (passengerPart d s) (berthPart s)))

/-- Art. 5: the general 3,50 % cap on use in the territory. -/
def art5Part (s : Situation) : Option Nat :=
  if s.inTerritory then some marineTerritoryLimit else none

/-- Arts. 5 to 7: whether marine fuel with sulphur content `x` may be used. -/
def fuelCompliant (d : Date) (s : Situation) (x : Nat) : Bool :=
  within (art5Part s) x && within (bindingLimit d s) x

/-- Arts. 5 to 7: the maximum sulphur content allowed (`none`: none of them applies). -/
def maxSulphur (d : Date) (s : Situation) : Option Nat := minOpt (art5Part s) (bindingLimit d s)

/-- Helper for Arts. 5 to 7: compliance is respecting each applicable limit. -/
theorem fuelCompliant_iff (d : Date) (s : Situation) (x : Nat) :
    fuelCompliant d s x = true ↔
      within (art5Part s) x = true ∧ within (generalLimit d) x = true ∧
      within (secaPart d s) x = true ∧ within (passengerPart d s) x = true ∧
      within (berthPart s) x = true := by
  simp only [fuelCompliant, bindingLimit, Bool.and_eq_true, within_minOpt]

/-- Arts. 5 to 7: a fuel with less sulphur than a compliant one is compliant. -/
theorem fuelCompliant_mono (d : Date) (s : Situation) {x y : Nat} (hxy : x ≤ y)
    (h : fuelCompliant d s y = true) : fuelCompliant d s x = true := by
  have hw : ∀ o : Option Nat, within o y = true → within o x = true := by
    intro o ho
    cases o <;> simp [within] at ho ⊢
    omega
  rw [fuelCompliant_iff] at h ⊢
  exact ⟨hw _ h.1, hw _ h.2.1, hw _ h.2.2.1, hw _ h.2.2.2.1, hw _ h.2.2.2.2⟩

/-- Helper for Arts. 5 to 7: a fuel within a limit respects it. -/
theorem within_le {l x : Nat} (h : x ≤ l) : within (some l) x = true := by
  simp [within, h]

/-- Arts. 5 to 7 (non-vacuity): marine fuel of at most 0,10 % complies everywhere, always. -/
theorem low_sulphur_always (d : Date) (s : Situation) {x : Nat} (hx : x ≤ 10) :
    fuelCompliant d s x = true := by
  rw [fuelCompliant_iff]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold art5Part; split
    · exact within_le (show x ≤ 350 by omega)
    · rfl
  · unfold generalLimit; split
    · simp [within]; omega
    · split <;> simp [within] <;> omega
  · unfold secaPart secaLimit; split
    · split <;> simp [within] <;> omega
    · simp [within]
  · unfold passengerPart passengerLimit; split
    · split <;> simp [within] <;> omega
    · simp [within]
  · unfold berthPart; split
    · exact within_le (show x ≤ 10 by omega)
    · rfl

/-- Art. 7(1): a ship at berth to which the rule applies must use at most 0,10 %. -/
theorem berth_limit (d : Date) (s : Situation) (x : Nat) (hb : berthRuleApplies s = true)
    (h : fuelCompliant d s x = true) : x ≤ 10 := by
  rw [fuelCompliant_iff] at h
  have := h.2.2.2.2
  simp [berthPart, hb, within, berthLimit] at this
  exact this

/-- Art. 6(1)(b): from 1 January 2020 no marine fuel above 0,50 % in Member State waters. -/
theorem global_cap_2020 (d : Date) (s : Situation) (x : Nat) (hd : general050From ≤ d)
    (h : fuelCompliant d s x = true) : x ≤ 50 := by
  rw [fuelCompliant_iff] at h
  have := h.2.1
  simp [generalLimit, hd, within] at this
  exact this

/-- Art. 6(2)(b): from 1 January 2015, at most 0,10 % in an applicable SOx Emission Control
Area. -/
theorem seca_limit (d : Date) (s : Situation) (x : Nat) (hd : seca010From ≤ d)
    (hs : inSeca d s = true) (h : fuelCompliant d s x = true) : x ≤ 10 := by
  rw [fuelCompliant_iff] at h
  have := h.2.2.1
  simp [secaPart, hs, secaLimit, hd, within] at this
  exact this

/-- Art. 7(2)(b): a ship on shore-side power with all engines off is outside the berth rule. -/
theorem shorePower_exempt (s : Situation) (h : s.shorePower = true) :
    berthRuleApplies s = false := by
  simp [berthRuleApplies, h]

/-- Art. 6(1): the general limit only tightens over time. -/
theorem generalLimit_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) (x : Nat)
    (h2 : within (generalLimit d₂) x = true) : within (generalLimit d₁) x = true := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  unfold generalLimit at h2 ⊢
  by_cases a1 : general050From ≤ d₁
  · have a1' : general050From.toDays ≤ d₁.toDays := a1
    have a2 : general050From ≤ d₂ := show general050From.toDays ≤ d₂.toDays by omega
    simp [a1, a2, within] at h2 ⊢
    exact h2
  · by_cases b1 : general350From ≤ d₁
    · have b1' : general350From.toDays ≤ d₁.toDays := b1
      have b2 : general350From ≤ d₂ := show general350From.toDays ≤ d₂.toDays by omega
      simp only [a1, b1, ite_false, ite_true, within, decide_eq_true_eq]
      by_cases a2 : general050From ≤ d₂
      · simp [a2, within] at h2; omega
      · simp [a2, b2, within] at h2; exact h2
    · simp [a1, b1, within]

/-- Art. 6(2): the SOx Emission Control Area limit only tightens over time. -/
theorem secaLimit_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) : secaLimit d₂ ≤ secaLimit d₁ := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  unfold secaLimit
  by_cases a1 : seca010From ≤ d₁
  · have a1' : seca010From.toDays ≤ d₁.toDays := a1
    have a2 : seca010From ≤ d₂ := show seca010From.toDays ≤ d₂.toDays by omega
    simp [a1, a2]
  · simp only [a1, ite_false]
    split <;> omega

/-- Art. 6(3): a new SOx Emission Control Area applies no earlier than its designation. -/
theorem newSeca_after (d : Date) (hd : d.Valid) : d ≤ newSecaApplication d :=
  Date.toDays_le_addMonths hd 12

/-- Art. 6(4) and 6(5), second subparagraph: the Member State must enforce at least for ships
flying its flag and, in its ports, ships of all flags (for 6(4), if it borders a SOx Emission
Control Area). -/
def mustEnforce (flagState inItsPorts : Bool) : Bool := flagState || inItsPorts

/-- Art. 6(8): what a non-compliant ship presents to the competent authority. -/
structure NonAvailabilityEvidence where
  /-- Art. 6(8)(a): record of actions taken to attempt compliance. -/
  record : Bool
  /-- Art. 6(8)(b): attempt to purchase compliant fuel in accordance with the voyage plan. -/
  purchaseAttempt : Bool
  /-- Art. 6(8)(b): attempts to locate alternative sources. -/
  alternativesSought : Bool
  /-- Art. 6(8)(b): despite best efforts, no compliant fuel was made available. -/
  noneAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 6(8), third subparagraph: with the full evidence the Member State takes all
circumstances into account, and may decide not to take control measures; it is not obliged to. -/
def controlWaiverPossible (e : NonAvailabilityEvidence) : Bool :=
  e.record && e.purchaseAttempt && e.alternativesSought && e.noneAvailable

/-- Art. 6(8), second subparagraph: a ship is not required to deviate from its voyage or delay it
unduly to achieve compliance. -/
def deviationRequired : Bool := false

/-- Art. 6(9)(b): the bunker delivery note documents the sulphur content and is accompanied by a
sealed sample signed by the receiving ship's representative. -/
def bunkerDeliveryDocumented (noteStatesSulphur sealedSampleSigned : Bool) : Bool :=
  noteStatesSulphur && sealedSampleSigned

/-- Arts. 6(10) and 7(3): limits on placing marine diesel oil (1,50 %) and marine gas oil
(0,10 %) on the market. -/
def placingOnMarketLimit : FuelClass → Option Nat
  | .marineDieselOil => some 150
  | .marineGasOil => some 10
  | _ => none

/-- Arts. 2(m), 6(10) and 7(3): whether a supply of marine fuel is lawful as to sulphur. -/
def supplyLawful (c : FuelClass) (forExportInCargoTanks : Bool) (x : Nat) : Bool :=
  !placingOnMarket forExportInCargoTanks || within (placingOnMarketLimit c) x

/-! ## Emission abatement methods (Arts. 8 to 10, Annexes I and II) -/

/-- Annex I: the sulphur limits of Arts. 6 and 7 and Regulations 14.1 and 14.4 of Annex VI to
MARPOL. -/
def annexILimits : List Nat := [350, 150, 100, 50, 10]

/-- Annex I: ratio SO2 (ppm) / CO2 (% v/v), in tenths, for each sulphur limit. -/
def annexIRatio : Nat → Option Nat
  | 350 => some 1517
  | 150 => some 650
  | 100 => some 433
  | 50 => some 217
  | 10 => some 43
  | _ => none

/-- Annex I: every limit listed has a ratio, and a stricter limit has a stricter ratio. -/
theorem annexI_ordered :
    (∀ l ∈ annexILimits, (annexIRatio l).isSome = true) ∧
    (∀ a ∈ annexILimits, ∀ b ∈ annexILimits, a < b →
      ((annexIRatio a).getD 0) < ((annexIRatio b).getD 0)) := by
  decide

/-- Helper for Annex I: the stricter of two limits taken from a list is in the list. -/
theorem minOpt_mem {L : List Nat} {a b : Option Nat} (ha : ∀ l, a = some l → l ∈ L)
    (hb : ∀ l, b = some l → l ∈ L) : ∀ l, minOpt a b = some l → l ∈ L := by
  intro l h
  cases a with
  | none => exact hb l (by simpa [minOpt] using h)
  | some x =>
    cases b with
    | none => exact ha l (by simpa [minOpt] using h)
    | some y =>
      simp only [minOpt, Option.some.injEq] at h
      subst h
      rw [Nat.min_def]
      split
      · exact ha x rfl
      · exact hb y rfl

/-- Annex I: every limit of Arts. 6 and 7 has an equivalent ratio. -/
theorem binding_in_annexI (d : Date) (s : Situation) :
    ∀ l, bindingLimit d s = some l → l ∈ annexILimits := by
  have hg : ∀ l, generalLimit d = some l → l ∈ annexILimits := by
    intro l h; unfold generalLimit at h
    split at h
    · cases h; decide
    · split at h
      · cases h; decide
      · cases h
  have hs : ∀ l, secaPart d s = some l → l ∈ annexILimits := by
    intro l h; unfold secaPart secaLimit at h
    split at h
    · split at h <;> (cases h; decide)
    · cases h
  have hp : ∀ l, passengerPart d s = some l → l ∈ annexILimits := by
    intro l h; unfold passengerPart passengerLimit at h
    split at h
    · split at h
      · cases h; decide
      · cases h
    · cases h
  have hb : ∀ l, berthPart s = some l → l ∈ annexILimits := by
    intro l h; unfold berthPart berthLimit at h
    split at h
    · cases h; decide
    · cases h
  exact minOpt_mem hg (minOpt_mem hs (minOpt_mem hp hb))

/-- Art. 8(2) and Annex I: continuous emission measurement of a ship using an abatement method. -/
structure Measurement where
  /-- SO2 in ppm. -/
  so2Ppm : Nat
  /-- CO2 in hundredths of a per cent by volume (5 % = 500). -/
  co2 : Nat
  /-- Annex I, note: petroleum-based distillate or residual fuel oil is used. -/
  petroleumBased : Bool := true
  deriving DecidableEq, Repr

/-- Art. 8(2) and Annex I: the emissions are equivalent to the sulphur limit `l`
(SO2 / CO2 ratio at most the Annex I value). -/
def equivalent (l : Nat) (m : Measurement) : Bool :=
  m.petroleumBased &&
    match annexIRatio l with
    | some r => decide (1000 * m.so2Ppm ≤ r * m.co2)
    | none => false

/-- Art. 8 and Annex II: an abatement method in use. -/
structure Abatement where
  measurement : Measurement
  /-- Art. 5: operating in closed mode. -/
  closedMode : Bool := false
  /-- Art. 8(4) and Annex II: meets the criteria of the applicable instruments. -/
  annexIICriteria : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 5, 8(1) and 8(2): a ship using an abatement method complies if it achieves reductions
equivalent to the binding limit of Arts. 6 and 7 and meets Annex II; Art. 5 still applies unless
the method operates in closed mode. -/
def abatementCompliant (d : Date) (s : Situation) (x : Nat) (a : Abatement) : Bool :=
  (a.closedMode || within (art5Part s) x) && a.annexIICriteria &&
    match bindingLimit d s with
    | some l => equivalent l a.measurement
    | none => true

/-- Arts. 5 to 8: compliance of a ship by fuel or by an abatement method. -/
def shipCompliant (d : Date) (s : Situation) (x : Nat) : Option Abatement → Bool
  | none => fuelCompliant d s x
  | some a => fuelCompliant d s x || abatementCompliant d s x a

/-- Annex I, note: the ratio method does not apply to non-petroleum fuels. -/
theorem equivalent_needs_petroleum (l : Nat) (m : Measurement) (h : m.petroleumBased = false) :
    equivalent l m = false := by
  simp [equivalent, h]

/-- Art. 5: outside closed mode, fuel above 3,50 % in the territory is unlawful even with an
abatement method. -/
theorem art5_survives_abatement (d : Date) (s : Situation) (x : Nat) (a : Abatement)
    (ht : s.inTerritory = true) (hc : a.closedMode = false) (hx : marineTerritoryLimit < x) :
    shipCompliant d s x (some a) = false := by
  have h1 : within (art5Part s) x = false := by
    simp [art5Part, ht, within]; exact hx
  simp [shipCompliant, fuelCompliant, abatementCompliant, h1, hc]

/-- Annex II: the abatement methods with criteria. -/
inductive AbatementKind where
  /-- Mixture of marine fuel and boil-off gas (Commission Decision 2010/769/EU). -/
  | boilOffGas
  /-- Exhaust gas cleaning systems (Resolution MEPC.184(59)). -/
  | exhaustGasCleaning
  /-- Biofuels meeting CEN and ISO standards (Directive 2009/28/EC). -/
  | biofuels
  deriving DecidableEq, Repr

/-- Annex II: the caustic soda washwater pH ceiling, 8,0 (in tenths). -/
def washwaterPhMax : Nat := 80

/-- Annex II, exhaust gas cleaning: washwater from systems using chemicals may be discharged into
the sea only if shown harmless; with caustic soda, meeting MEPC.184(59) and a pH of at most 8,0
suffices. -/
def washwaterDischargeAllowed (usesChemicals causticSoda meetsMepc184 : Bool) (phTenths : Nat)
    (shownHarmless : Bool) : Bool :=
  !usesChemicals || shownHarmless || (causticSoda && meetsMepc184 && decide (phTenths ≤ washwaterPhMax))

/-- Annex II, biofuels: biofuel mixtures must themselves meet Arts. 5, 6(1), (2) and (5) and 7,
so they get no relief through Art. 8. -/
def biofuelMixtureCompliant (d : Date) (s : Situation) (x : Nat) : Bool := fuelCompliant d s x

/-- Art. 9: the approval route for abatement methods on ships flying a Member State flag. -/
inductive ApprovalRoute where
  /-- Art. 9(1): Directive 96/98/EC on marine equipment. -/
  | marineEquipment
  /-- Art. 9(2): the procedure of Art. 3(2) of Regulation (EC) No 2099/2002, taking into account
  IMO guidelines, trial results, environmental effects and the feasibility of monitoring. -/
  | cossProcedure
  deriving DecidableEq, Repr

/-- Art. 9: methods within Directive 96/98/EC are approved under it, others under COSS. -/
def approvalRoute (withinMarineEquipment : Bool) : ApprovalRoute :=
  if withinMarineEquipment then .marineEquipment else .cossProcedure

/-- Art. 10: a trial of a new abatement method. -/
structure Trial where
  /-- Art. 10(a): written notice to the Commission and port States concerned. -/
  notified : Date
  start : Date
  /-- Art. 10(b): duration of the permit in months. -/
  permitMonths : Nat
  ending : Date
  /-- Art. 10(g): date the full results are given to the Commission and made public. -/
  resultsPublic : Date
  /-- Art. 10(c): tamper-proof continuous monitoring of funnel gas emissions throughout. -/
  monitoring : Bool := true
  /-- Art. 10(d): equivalent emission reductions. -/
  equivalentReductions : Bool := true
  /-- Art. 10(e): proper waste management systems. -/
  wasteManagement : Bool := true
  /-- Art. 10(f): assessment of impacts on the marine environment. -/
  impactAssessment : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10: during a trial meeting all of (a) to (g), fuel meeting Arts. 6 and 7 is not
mandatory. -/
def Trial.exempt (t : Trial) : Bool :=
  decide (t.notified.addMonths 6 ≤ t.start) && decide (t.permitMonths ≤ 18) && t.monitoring &&
    t.equivalentReductions && t.wasteManagement && t.impactAssessment &&
    decide (t.resultsPublic ≤ t.ending.addMonths 6)

/-- Art. 10(b): a permit longer than 18 months never exempts. -/
theorem trial_too_long (t : Trial) (h : 18 < t.permitMonths) : t.exempt = false := by
  simp [Trial.exempt]
  intro _
  omega

/-! ## Sampling, reporting, delegation and penalties (Arts. 13 to 18) -/

/-- Art. 13(1): sampling starts on the date the relevant limit comes into force. -/
def samplingStart (limitInForce : Date) : Date := limitInForce

/-- Art. 13(2): means of sampling, analysis and inspection of marine fuel. -/
inductive InspectionMeans where
  /-- Art. 13(2)(a): ships' logbooks and bunker delivery notes (always). -/
  | logbooksAndDeliveryNotes
  /-- Art. 13(2)(b)(i): sampling while delivered, per Resolution MEPC.182(59). -/
  | samplingAtDelivery
  /-- Art. 13(2)(b)(ii): sampling in tanks and of sealed bunker samples. -/
  | samplingOnBoard
  deriving DecidableEq, Repr

/-- Art. 13(2): logbooks and bunker delivery notes are always inspected; sampling is used as
appropriate (on board only where technically and economically feasible). -/
def inspectionMeans (deliverySampling onBoardFeasible : Bool) : List InspectionMeans :=
  [.logbooksAndDeliveryNotes] ++ (if deliverySampling then [.samplingAtDelivery] else []) ++
    (if onBoardFeasible then [.samplingOnBoard] else [])

/-- Art. 13(3): the reference methods for determining the sulphur content. -/
inductive ReferenceMethod where
  | iso8754_2003
  | enIso14596_2007
  deriving DecidableEq, Repr

/-- Art. 13(3): logbooks and delivery notes are inspected whatever sampling is chosen. -/
theorem logbooks_always (a b : Bool) :
    InspectionMeans.logbooksAndDeliveryNotes ∈ inspectionMeans a b := by
  simp [inspectionMeans]

/-- Art. 14(1): Member State report on year `y`, due by 30 June of the following year. -/
def memberStateReportDue (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 14(1), second subparagraph: Commission report within 12 months of that date. -/
def commissionReportDue (y : Nat) : Date := (memberStateReportDue y).addMonths 12

/-- Art. 14(1): the Commission report comes one year after the Member State reports. -/
theorem commissionReportDue_eq (y : Nat) : commissionReportDue y = ⟨y + 2, 6, 30⟩ := by
  simp only [commissionReportDue, memberStateReportDue, Date.addMonths]
  have h1 : ((y + 1) * 12 + (6 - 1) + 12) / 12 = y + 2 := by omega
  have h2 : ((y + 1) * 12 + (6 - 1) + 12) % 12 + 1 = 6 := by omega
  rw [h1, h2]
  simp [daysInMonth]

/-- Art. 16(2): the delegation runs for periods of 5 years from 17 December 2012. -/
def delegationStart : Date := ⟨2012, 12, 17⟩

/-- Art. 16(2): end of the `k`-th period (counting from 0). -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2012 + 5 * (k + 1), 12, 17⟩

/-- Art. 16(2): the Commission report, not later than 9 months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := ⟨2012 + 5 * (k + 1), 3, 17⟩

/-- Art. 16(2): opposition to the tacit extension, not later than 3 months before the end. -/
def oppositionDeadline (k : Nat) : Date := ⟨2012 + 5 * (k + 1), 9, 17⟩

/-- Art. 16(2): report, opposition deadline and end of a period are in that order. -/
theorem delegation_order (k : Nat) :
    (delegationReportDue k).key < (oppositionDeadline k).key ∧
      (oppositionDeadline k).key < (delegationPeriodEnd k).key := by
  simp only [delegationReportDue, oppositionDeadline, delegationPeriodEnd, Date.key]
  omega

/-- Art. 16(5): end of the objection period of a delegated act, 3 months from notification,
extended by 3 months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 3)

/-- Art. 17(2): implementing acts follow the examination procedure, and a draft may not be
adopted where the committee delivers no opinion. -/
def committeeContext : Institutions.Comitology.Context := { noOpinionBars := true }

/-- Art. 17(2), second subparagraph: no opinion means the Commission cannot adopt the draft. -/
theorem noOpinion_bars (b : Institutions.Ballot)
    (h : Institutions.Comitology.examinationOpinion true b = .noOpinion) :
    Institutions.Comitology.examinationOutcome committeeContext b = .cannotAdopt := by
  simp [Institutions.Comitology.examinationOutcome, committeeContext, h,
    Institutions.Comitology.NoOpinionBarred]

/-- Art. 18, second paragraph: a fine that at least deprives the offender of the economic
benefit derived from the infringement (amounts in cents). -/
def fineDeprivesBenefit (fine benefit : Nat) : Bool := decide (benefit ≤ fine)

/-- Art. 18, second paragraph: fines for repeated infringements gradually increase. -/
def finesIncrease : List Nat → Bool
  | a :: b :: rest => decide (a < b) && finesIncrease (b :: rest)
  | _ => true

end EuLaw.Environment.SulphurFuels
