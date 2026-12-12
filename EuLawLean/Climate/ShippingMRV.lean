import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Climate.Compliance
import EuLawLean.Climate.Cap
import EuLawLean.Climate.EffortSharing

/-!
# Regulation (EU) 2015/757: monitoring, reporting and verification of greenhouse gas emissions
# from maritime transport (shipping MRV)

Regulation (EU) 2015/757 of the European Parliament and of the Council of 29 April 2015 on the
monitoring, reporting and verification of greenhouse gas emissions from maritime transport, and
amending Directive 2009/16/EC (OJ L 123, 19.5.2015, p. 55), ELI
http://data.europa.eu/eli/reg/2015/757/oj.

Version used: consolidated text 02015R0757-20250101, which incorporates all four amending acts
recorded by CELLAR: Delegated Regulation (EU) 2016/2071 (M1, Annex II, Part A, point 1),
Regulation (EU) 2023/957 (M2, extension to methane, nitrous oxide, offshore ships and general
cargo ships, link with the EU ETS), Delegated Regulation (EU) 2023/2776 (M3, Annexes I and II)
and Delegated Regulation (EU) 2024/3214 (M4, Annex I, point AA, offshore ships, and Annex II,
Part C, point 1.2, second paragraph, RFNBO, RCF and synthetic low-carbon fuels), as marked in the
consolidated text. No later amendment is
recorded. Pending proposals were not checked against their text; none is modelled. CELLAR links
no judgment of the Court of Justice to this Regulation; none is cited.

The EU ETS side (Directive 2003/87/EC) is reused, not restated: `EuLaw.Climate.Compliance`
(Arts. 3ga, 3gb, 12(3-b), 12(3-e): voyage shares, 40 % / 70 % / 100 % phase-in, ice-class
reduction, surrender deadline) and `EuLaw.Climate.Cap` (Art. 9: cap increases for non-CO2
maritime emissions from 2026 and for offshore ships from 2027).

## Checked figures and rules

* Art. 2(1): ships "of 5 000 gross tonnage and above", for voyages "for transporting for
  commercial purposes cargo or passengers" to or from a port of call of a Member State, and
  within such ports.
* Art. 2(1a): "From 1 January 2025", general cargo ships "below 5 000 gross tonnage but not
  below 400 gross tonnage" (voyages transporting cargo for commercial purposes) and offshore ships
  of the same size (all voyages). Art. 2(1b): from 1 January 2025, offshore ships of 5 000 GT and
  above (all voyages).
* Art. 2(1c): CO2; CH4 and N2O "with regard to emissions released from 2024 onwards".
* Art. 2(2): warships, naval auxiliaries, fish-catching or fish-processing ships, wooden ships
  of a primitive build, ships not propelled by mechanical means and government ships used for
  non-commercial purposes are excluded.
* Art. 3, point (m): the reporting period is the calendar year.
* Art. 6(1): monitoring plan to the verifier "By 31 August 2017"; Art. 6(2): for ships first in
  scope after 31 August 2017, "no later than two months after" the first call in a port of a
  Member State. Art. 6(6): plan reflecting CH4 and N2O to the administering authority "By
  1 April 2024"; Art. 6(7): for ships first in scope after 1 January 2024, "no later than three
  months after" the first call. Art. 6(8): approval "By 6 June 2025"; for ships first in the
  scope of Directive 2003/87/EC after 1 January 2024, "within four months" of the first call.
  Art. 6(3): the ten elements (a) to (j) of a plan.
* Art. 7(2): five situations (a) to (e) requiring a modification; Art. 7(4): (b), (c), (d) are
  assessed by the verifier; Art. 7(5): (a) to (d) are approved by the administering authority.
* Art. 8: monitoring per voyage and per year "From 1 January 2018".
* Art. 9(1): seven per-voyage parameters (a) to (g). Art. 9(2): exemption from per-voyage
  monitoring if all voyages start from or end at a Member State port and the ship performs "more
  than 300 voyages".
* Art. 10: annual parameters (a) to (k), with Annex II, Part B indicators.
* Art. 11(1): emissions report "From 2019, by 30 April of each year"; "From 2025, by 31 March of
  each year" for the previous year, and the administering authority may require an earlier date
  "but not earlier than by 28 February". Art. 11(2): after a change of company, a verified report
  "no later than three months" after completion.
* Art. 11a(2), (3): company-level aggregated emissions data "From 2025 ... by 31 March", earlier
  date not before 28 February.
* Art. 13(3), (4): verification report "verified as satisfactory" unless uncorrected
  misstatements or non-conformities lead to material misstatements.
* Art. 17(1): document of compliance on the basis of the verification report; Art. 17(3): valid
  "for the period of 18 months after the end of the reporting period".
* Art. 18: "By 30 June of the year following the end of a reporting period" ships carry a valid
  document of compliance.
* Art. 20(3): expulsion order for failure "for two or more consecutive reporting periods" where
  other enforcement measures have failed, after the company could submit observations; every
  other Member State refuses entry, the flag Member State detains. Art. 20(5): derogation for
  Member States without maritime ports, not for one whose authority is an administering
  authority.
* Art. 21(1): Commission publication "By 30 June each year".
* Art. 23(2): delegations for five years from 1 July 2015 (Arts. 5(2), 15(5), 16(3)) and from
  5 June 2023 (Arts. 6(8), 7(5), 11(4), 11a(4), 13(6)). Art. 23(5): objection period of two
  months, extendable by two months, without extension for the acts adopted by 1 October 2023
  under Arts. 5(2), second subparagraph, 6(8), second subparagraph, and 11(4).
* Art. 26: "This Regulation shall enter into force on 1 July 2015."
* Annex I, Part A: CO2 equivalent converts CH4 and N2O with their 100-year global warming
  potentials "as referred to in the Annex to Delegated Regulation (EU) 2020/1044".
  Point 2: default emission factors (tonne of gas per tonne of fuel): HFO 3,114 CO2, 0,00005 CH4,
  0,00018 N2O (columns 3 to 5, in g per g of fuel, as the text below the table says); LFO 3,151,
  0,00005, 0,00018; MDO/MGO 3,206, 0,00005, 0,00018; LNG 2,750, 0, 0,00011,
  with slip coefficients Cj of 3,1 % (LNG Otto, dual fuel medium speed), 1,7 % (LNG Otto, dual
  fuel slow speed), 0,2 % (LNG Diesel, dual fuel slow speed), 2,6 % (LBSI).
* Annex I, Part B: methods A (BDN and stocktakes), B (tank monitoring), C (flow meters),
  D (direct measurement); A, B, C are the calculation approach; A "shall not be used when BDN are
  not available on board".
* Annex II, Part A, point 1(c): transport work = distance travelled x cargo carried. Part B: the
  four mandatory energy efficiency indicators.
* Annex II, Part C, points 1.3 to 1.7: 50 % for voyages between a Member State port and a
  third-country port (1.3), zero for Art. 12(3-b) voyages (part of 1.5), minus 5 % for ice-class
  ships (1.6, Art. 12(3-e)), and for reporting years 2024 and 2025 the Art. 3gb phase-in
  percentages (1.7). These factors are those of `Compliance.Ship.scaled`, which this module
  reuses; points 1.2, 1.4 and the Art. 12(3-d), (3-c) part of 1.5 are not modelled.

## Correction to the brief

* The threshold is "5 000 gross tonnage and above" (not strictly above).
* From 2025 the extension covers offshore ships too (Art. 2(1a), (1b)), not only general cargo
  ships of 400 to 5 000 GT.
* The emissions report is due by 30 April (from 2019) and by 31 March (from 2025, reports on 2024
  and later), not by 31 January (Art. 11(1)); the company-level data also by 31 March (Art. 11a).
* The 30 June date is Art. 18 (carriage on board); Art. 17(3) sets validity at 18 months after the
  end of the reporting period.
* Art. 6 also has the 1 April 2024, three-month, 6 June 2025 and four-month dates.
* The 40 % / 70 % / 100 % surrender is Art. 3gb of Directive 2003/87/EC; this Regulation refers to
  it only in Annex II, Part C, point 1.7, for reporting years 2024 and 2025.

## Units

Fuel is in whole tonnes; gas masses are in grams; emission factors in grams of gas per tonne of
fuel (3,114 t/t = 3 114 000 g/t). Per-voyage and annual CO2 equivalents are whole tonnes. Slip
coefficients are in tenths of a percent.

## Assumptions

* Annex I, Part A: the formulae themselves are images not present in the extracted text. Only
  what the text and the term table state is modelled: the CO2 (and CH4, N2O) of a fuel is its mass
  times its emission factor, summed over fuels (Art. 3, point (j), and "adding the CO2 emissions
  of all fuels i used"); CO2 equivalent is CO2 plus GWP times CH4 and N2O. The global warming
  potentials (Delegated Regulation 2020/1044, not read in this run) are inputs. Methane released
  by slip is an input; `slippedFuel` only computes the slipped fuel mass from the Cj table.
* Only the four fossil fuel rows read in full (HFO, LFO, MDO/MGO, LNG) are encoded.
* Art. 10(c) to (f): voyages between Member State ports, voyages departing from them and voyages
  to them are read as disjoint (departing and arriving meaning to or from a third country), and
  the total (b) as their sum plus all in-port emissions; emissions at berth (f) are part of the
  in-port emissions.
* Annex II, Part C, points 1.3 and 1.5: in-port emissions have a 100% geographic share.
  For ETS surrender, related port activities receive the same outermost-voyage derogation
  through 2030, including at the mainland endpoint. Supply each activity once within the
  reporting year. MRV annual totals still include all in-port emissions.
* Annex II, Part C, point 1.1, Art. 3, point (q), and Art. 10(k): the ETS amount covers only the
  ships, activities and gases within Directive 2003/87/EC. The MRV scope is wider (CH4 and N2O
  from 2024, general cargo and offshore ships of 400 to 5 000 GT, offshore ships from 2025), and
  which of them the Directive covers, and from when, is Directive content not checked here. The
  `AnnualData` passed to `toEts` must already be restricted to them; this module does not filter.
* Art. 11a(1): the company aggregate rounds once, after summing the ships (as
  `Compliance.shippingObligation`); the delegated act under Art. 11a(4) was not read.
* Art. 2: `covered` is about a voyage to or from, or a stay within, a port of call of a Member
  State; other voyages are outside the Regulation and are not represented. The offshore category
  of Annex I, point AA (a list of ship types, icebreakers excluded) is an input.
* `reportDeadline` also returns a date for years before 2018, when no report was due.
* Art. 23(2): "five years from" a date is computed as 60 months with `Date.addMonths`.
* Art. 11(1): from 2025 the 31 March deadline governs the report; the 30 April deadline of the
  first subparagraph is read as applying to reporting years 2018 to 2023.
* "No later than n months after" (Arts. 6(2), 6(7), 6(8), 11(2)) and the Art. 23(5) objection
  period are computed with Regulation 1182/71 (`Reg1182_71.periodEndDate`); fixed calendar dates
  are not shifted.
* Art. 6(8): for ships first in the ETS scope after 1 January 2024, the four-month rule applies
  instead of 6 June 2025.
* Art. 17(3): 18 months after 31 December of year `y` is 30 June of year `y + 2`
  (`Date.addMonths` takes the last day of the shorter month).
* Annex II, Part B indicators are rounded down; a zero denominator gives zero.
* Art. 23(2): 2023/957 was published on 16 May 2023; its own entry-into-force article was not
  read, but the twentieth day after publication is 5 June 2023, the date Art. 23(2) names.

## Not modelled

Arts. 4, 12, 14 to 16 (principles, formats, verifier duties and accreditation), 19, 22, 22a, 24,
25, the remaining content of reports and documents (Arts. 11(3), 17(2), 21(2)), fuels other than
HFO, LFO, MDO/MGO and LNG, Annex I, Part C (data management), Annex II, Part C, points 1.2
(biomass, RFNBO), 1.4 (Art. 12(3a), (3b)) and 1.5 as to Art. 12(3-d), (3-c), and point 2, and
Annex III.
-/

namespace EuLaw.Climate.ShippingMRV

open EuLaw.Time
open EuLaw.Climate.EffortSharing (MemberState)

/-! ## Dates of the Regulation -/

/-- Art. 26: the Regulation entered into force on 1 July 2015. -/
def inForce : Date := ⟨2015, 7, 1⟩

/-- Art. 8: monitoring starts on 1 January 2018. -/
def monitoringStart : Date := ⟨2018, 1, 1⟩

/-- Art. 23(2): Regulation (EU) 2023/957 (M2) was published on 16 May 2023 (OJ L 130, p. 105);
    helper for the second subparagraph. -/
def amend2023Published : Date := ⟨2023, 5, 16⟩

/-- Art. 23(2), second subparagraph: the delegations added in 2023 run from 5 June 2023. -/
def amend2023DelegationStart : Date := ⟨2023, 6, 5⟩

/-- Art. 23(2): the date of 5 June 2023 is the twentieth day following the publication of
    Regulation (EU) 2023/957. -/
theorem amend2023_twentieth_day :
    Institutions.OfficialJournal.entryIntoForce amend2023Published none =
      amend2023DelegationStart := by decide

/-! ## Scope, Art. 2 -/

/-- Art. 2(1a), (1b): ship categories that matter for the scope. -/
inductive Category where
  /-- General cargo ship (Art. 2(1a)). -/
  | generalCargo
  /-- Offshore ship (Art. 2(1a), (1b); Annex I, Part A, point AA). -/
  | offshore
  /-- Any other ship. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): ships to which the Regulation does not apply. -/
inductive Exclusion where
  | none
  | warship
  | navalAuxiliary
  | fishCatchingOrProcessing
  | primitiveWooden
  | notMechanicallyPropelled
  | governmentNonCommercial
  deriving DecidableEq, Repr

/-- Art. 2(1), (1a): what a voyage transports for commercial purposes. -/
inductive Purpose where
  | cargo
  | passengers
  | noCommercialTransport
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 3, point (e): a ship, with its gross tonnage. -/
structure Vessel where
  /-- Gross tonnage (Art. 3, point (e)). -/
  gt : Nat
  /-- Category (Art. 2(1a), (1b)). -/
  category : Category := .other
  /-- Exclusion under Art. 2(2), if any. -/
  exclusion : Exclusion := .none
  deriving Repr

/-- Art. 2(1a), (1b): the extension applies "From 1 January 2025" (year of the emissions). -/
def from2025 (y : Nat) : Bool := decide (2025 ≤ y)

/-- Art. 2(1): ships of 5 000 GT and above, voyages transporting cargo or passengers for
    commercial purposes. -/
def largeShipRule (v : Vessel) (p : Purpose) : Bool :=
  decide (5000 ≤ v.gt) && p != .noCommercialTransport

/-- Art. 2(1a): general cargo ships of 400 GT to below 5 000 GT, voyages transporting cargo for
    commercial purposes (year condition apart). -/
def smallCargoRule (v : Vessel) (p : Purpose) : Bool :=
  v.category == .generalCargo && decide (400 ≤ v.gt) && decide (v.gt < 5000) && p == .cargo

/-- Art. 2(1a), (1b): offshore ships of 400 GT and above, all voyages (year condition apart). -/
def offshoreRule (v : Vessel) : Bool :=
  v.category == .offshore && decide (400 ≤ v.gt)

/-- Art. 2: the emissions of a voyage with purpose `p` released in year `y` by ship `v` are
    within the scope of the Regulation. -/
def covered (v : Vessel) (y : Nat) (p : Purpose) : Bool :=
  v.exclusion == .none &&
    (largeShipRule v p || (from2025 y && smallCargoRule v p) || (from2025 y && offshoreRule v))

/-- Helper for Art. 2(1a), (1b): once reached, 2025 stays reached. -/
theorem from2025_mono {y y' : Nat} (h : y ≤ y') (hy : from2025 y = true) : from2025 y' = true := by
  simp only [from2025, decide_eq_true_eq] at *; omega

/-- Art. 2: a ship covered in one year is covered in every later year (the Regulation only ever
    widened its scope). -/
theorem covered_mono_year (v : Vessel) (p : Purpose) {y y' : Nat} (h : y ≤ y')
    (hc : covered v y p = true) : covered v y' p = true := by
  have hm := from2025_mono h
  simp only [covered] at *
  cases hy : from2025 y <;> cases hy' : from2025 y' <;> simp_all

/-- Art. 2(2): an excluded ship is never covered. -/
theorem excluded_not_covered (v : Vessel) (y : Nat) (p : Purpose) (h : v.exclusion ≠ .none) :
    covered v y p = false := by
  simp [covered, h]

/-- Art. 2(1): before 2025 ships below 5 000 GT are never covered. -/
theorem small_before_2025 (v : Vessel) (y : Nat) (p : Purpose) (hg : v.gt < 5000)
    (hy : y < 2025) : covered v y p = false := by
  have h1 : from2025 y = false := by simp [from2025]; omega
  have h2 : largeShipRule v p = false := by simp [largeShipRule]; omega
  simp [covered, h1, h2]

/-- Art. 2(1), (1a), (1b): a larger ship is never less covered than a smaller one of the same
    category, for the same voyage. -/
theorem covered_mono_gt (v : Vessel) (y : Nat) (p : Purpose) {g : Nat} (hg : v.gt ≤ g)
    (hc : covered v y p = true) : covered { v with gt := g } y p = true := by
  cases p <;> cases hcat : v.category <;> cases hf : from2025 y <;>
    simp_all [covered, largeShipRule, smallCargoRule, offshoreRule] <;> omega

/-- Art. 2(1a): a general cargo ship of 400 to below 5 000 GT carrying only passengers is not
    covered, even from 2025 (counterexample to "all ships of 400 GT and above from 2025"). -/
theorem smallCargo_passengers_not_covered (v : Vessel) (y : Nat) (hg : v.gt < 5000)
    (hcat : v.category = .generalCargo) : covered v y .passengers = false := by
  simp [covered, largeShipRule, smallCargoRule, offshoreRule, hcat]; omega

/-! ## Greenhouse gases, Art. 2(1c) -/

/-- Art. 2(1c): the greenhouse gases covered. -/
inductive Gas where
  | co2
  | ch4
  | n2o
  deriving DecidableEq, Repr

/-- Art. 2(1c): gas `g` released in year `y` is covered; CH4 and N2O "from 2024 onwards". -/
def gasCovered (g : Gas) (y : Nat) : Bool := g == .co2 || decide (2024 ≤ y)

/-- Art. 2(1c)(a): CO2 is always covered. -/
theorem co2_always (y : Nat) : gasCovered .co2 y = true := rfl

/-- Art. 2(1c)(b), (c): CH4 and N2O are covered exactly from 2024. -/
theorem nonCO2_iff (g : Gas) (hg : g ≠ .co2) (y : Nat) : gasCovered g y = true ↔ 2024 ≤ y := by
  cases g <;> simp_all [gasCovered]

/-- Art. 2(1c) with Art. 9 of Directive 2003/87/EC (`EuLaw.Climate.Cap`): CH4 and N2O are
    monitored from 2024, while the ETS cap is increased for non-CO2 maritime emissions only from
    2026, and for offshore ships (monitored from 2025) only in 2027. -/
theorem mrv_precedes_cap (off : Nat) :
    gasCovered .ch4 2024 = true ∧ Cap.increase off 2025 = 0 ∧
      Cap.increase off 2026 = Cap.maritimeNonCO2Increase2026 ∧ Cap.increase off 2027 = off ∧
      covered { gt := 400, category := .offshore } 2025 .noCommercialTransport = true := by
  simp [gasCovered, Cap.increase, covered, from2025, largeShipRule, offshoreRule]

/-! ## Emissions, Annex I, Part A -/

/-- Annex I, Part A, point 2: the fossil fuels whose default factors are encoded. -/
inductive Fuel where
  /-- HFO, ISO 8217 grades RME to RMK. -/
  | hfo
  /-- LFO, ISO 8217 grades RMA to RMD. -/
  | lfo
  /-- MDO or MGO, ISO 8217 grades DMX to DMB. -/
  | mdoMgo
  /-- LNG. -/
  | lng
  deriving DecidableEq, Repr

/-- Annex I, Part A, point 2: default CO2 emission factor, grams of CO2 per tonne of fuel. -/
def co2Factor : Fuel → Nat
  | .hfo => 3114000
  | .lfo => 3151000
  | .mdoMgo => 3206000
  | .lng => 2750000

/-- Annex I, Part A, point 2: default CH4 emission factor, grams of CH4 per tonne of fuel. -/
def ch4Factor : Fuel → Nat
  | .hfo => 50
  | .lfo => 50
  | .mdoMgo => 50
  | .lng => 0

/-- Annex I, Part A, point 2: default N2O emission factor, grams of N2O per tonne of fuel. -/
def n2oFactor : Fuel → Nat
  | .hfo => 180
  | .lfo => 180
  | .mdoMgo => 180
  | .lng => 110

/-- Annex I, Part A, point 2: LNG engine types with a slip coefficient. -/
inductive LngEngine where
  /-- LNG Otto (dual fuel medium speed). -/
  | ottoMedium
  /-- LNG Otto (dual fuel slow speed). -/
  | ottoSlow
  /-- LNG Diesel (dual fuel slow speed). -/
  | dieselSlow
  /-- Lean-Burn Spark-Ignited (LBSI). -/
  | lbsi
  deriving DecidableEq, Repr

/-- Annex I, Part A, point 2: slip coefficient Cj, in tenths of a percent of the fuel mass. -/
def slipCoefficient : LngEngine → Nat
  | .ottoMedium => 31
  | .ottoSlow => 17
  | .dieselSlow => 2
  | .lbsi => 26

/-- Annex I, Part A, term Cj: grams of LNG slipped from `tonnes` of LNG used in engine `e`. -/
def slippedFuel (tonnes : Nat) (e : LngEngine) : Nat := tonnes * 1000 * slipCoefficient e

/-- Annex I, Part A: a quantity of fuel consumed, in tonnes (term Mi). -/
structure FuelUse where
  /-- Fuel type. -/
  fuel : Fuel
  /-- Mass consumed, in tonnes. -/
  tonnes : Nat
  deriving Repr

/-- Annex I, Part A: CO2 emitted, in grams, adding the CO2 of all fuels used. -/
def co2Grams (us : List FuelUse) : Nat := (us.map fun u => u.tonnes * co2Factor u.fuel).sum

/-- Annex I, Part A: CH4 emitted, in grams, from combustion plus the CH4 released by slip
    (`slip`, an input). -/
def ch4Grams (us : List FuelUse) (slip : Nat) : Nat :=
  (us.map fun u => u.tonnes * ch4Factor u.fuel).sum + slip

/-- Annex I, Part A: N2O emitted, in grams. -/
def n2oGrams (us : List FuelUse) : Nat := (us.map fun u => u.tonnes * n2oFactor u.fuel).sum

/-- Annex I, Part A: 100-year global warming potentials of CH4 and N2O, from the Annex to
    Delegated Regulation (EU) 2020/1044 (inputs: that act is not read here). -/
structure Gwp where
  /-- GWP of CH4. -/
  ch4 : Nat
  /-- GWP of N2O. -/
  n2o : Nat
  deriving Repr

/-- Annex I, Part A, with Art. 2(1c): emissions in grams of CO2 equivalent for year `y`; CH4
    and N2O count from 2024. -/
def co2eGrams (gwp : Gwp) (y : Nat) (us : List FuelUse) (slip : Nat) : Nat :=
  co2Grams us + (if 2024 ≤ y then gwp.ch4 * ch4Grams us slip + gwp.n2o * n2oGrams us else 0)

/-- Annex I, Part A: CO2 equivalent is never below CO2. -/
theorem co2_le_co2e (gwp : Gwp) (y : Nat) (us : List FuelUse) (slip : Nat) :
    co2Grams us ≤ co2eGrams gwp y us slip := Nat.le_add_right _ _

/-- Art. 2(1c): before 2024 only CO2 counts. -/
theorem co2e_before_2024 (gwp : Gwp) (y : Nat) (us : List FuelUse) (slip : Nat) (h : y < 2024) :
    co2eGrams gwp y us slip = co2Grams us := by
  simp only [co2eGrams]; split <;> omega

/-- Art. 2(1c): for the same fuel, reported CO2 equivalent never decreases over the years. -/
theorem co2e_mono_year (gwp : Gwp) (us : List FuelUse) (slip : Nat) {y y' : Nat} (h : y ≤ y') :
    co2eGrams gwp y us slip ≤ co2eGrams gwp y' us slip := by
  simp only [co2eGrams]
  generalize gwp.ch4 * ch4Grams us slip + gwp.n2o * n2oGrams us = x
  split <;> split <;> omega

/-- Annex I, Part A: more fuel never means less CO2. -/
theorem co2Grams_append (us vs : List FuelUse) : co2Grams (us ++ vs) = co2Grams us + co2Grams vs := by
  simp [co2Grams, List.sum_append]

/-- Annex I, Part A, point 2: MDO/MGO has the highest CO2 factor of the four fuels, LNG the
    lowest. -/
theorem co2Factor_bounds (f : Fuel) : co2Factor .lng ≤ co2Factor f ∧ co2Factor f ≤ co2Factor .mdoMgo := by
  cases f <;> decide

/-! ## Monitoring methods, Annex I, Part B -/

/-- Annex I, Part B: the four monitoring methods. -/
inductive Method where
  /-- Method A: BDN and periodic stocktakes of fuel tanks. -/
  | a
  /-- Method B: bunker fuel tank monitoring on board. -/
  | b
  /-- Method C: flow meters. -/
  | c
  /-- Method D: direct emissions measurement. -/
  | d
  deriving DecidableEq, Repr

/-- Annex I, Part B: methods A, B and C follow the calculation approach, D the measurement
    approach. -/
def Method.calculation : Method → Bool
  | .d => false
  | _ => true

/-- Annex I, Part B, point 1: method A "shall not be used when BDN are not available on board". -/
def methodAllowed (m : Method) (bdnOnBoard : Bool) : Bool := m != .a || bdnOnBoard

/-- Annex I, Part B: without BDN on board, every method other than A remains available. -/
theorem allowed_without_bdn (m : Method) : methodAllowed m false = true ↔ m ≠ .a := by
  cases m <;> simp [methodAllowed]

/-! ## Monitoring plan, Arts. 6 and 7 -/

/-- Art. 6(1): first deadline for monitoring plans, 31 August 2017. -/
def planDeadline2017 : Date := ⟨2017, 8, 31⟩

/-- Art. 6(1), (2): deadline to submit the monitoring plan to the verifier, for a ship first in
    scope on `firstInScope` whose first call in a Member State port is `firstCall`. -/
def planToVerifierDeadline (hol : List Date) (firstInScope firstCall : Date) : Date :=
  if planDeadline2017 < firstInScope then
    Reg1182_71.periodEndDate hol firstCall (.months 2)
  else planDeadline2017

/-- Art. 6(6), (7): deadline to submit the plan reflecting CH4 and N2O to the administering
    authority: 1 April 2024, or three months after the first call for ships first in scope after
    1 January 2024. -/
def planToAuthorityDeadline (hol : List Date) (firstInScope firstCall : Date) : Date :=
  if (⟨2024, 1, 1⟩ : Date) < firstInScope then
    Reg1182_71.periodEndDate hol firstCall (.months 3)
  else ⟨2024, 4, 1⟩

/-- Art. 6(8), first subparagraph: deadline for the administering authority to approve the plan:
    6 June 2025, or four months after the first call for ships first in the scope of Directive
    2003/87/EC after 1 January 2024. -/
def approvalDeadline (hol : List Date) (firstInEtsScope firstCall : Date) : Date :=
  if (⟨2024, 1, 1⟩ : Date) < firstInEtsScope then
    Reg1182_71.periodEndDate hol firstCall (.months 4)
  else ⟨2025, 6, 6⟩

/-- Helper for Arts. 6(2), (7), (8): a longer period in months from a valid date ends no
    earlier. -/
theorem addMonths_toDays_mono {c : Date} (hc : c.Valid) {m n : Nat} (h : m ≤ n) :
    (c.addMonths m).toDays ≤ (c.addMonths n).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hc m) (Date.addMonths_valid hc n)
  have d1 := daysInMonth_le ((c.year * 12 + (c.month - 1) + m) / 12)
    ((c.year * 12 + (c.month - 1) + m) % 12 + 1)
  simp only [Date.key, Date.addMonths]
  generalize c.year * 12 + (c.month - 1) = i at *
  have e1 : min c.day (daysInMonth ((i + m) / 12) ((i + m) % 12 + 1)) ≤ 31 :=
    Nat.le_trans (Nat.min_le_right _ _) d1
  rcases Nat.eq_or_lt_of_le h with h' | h'
  · subst h'; exact Nat.le_refl _
  · omega

/-- Helper for Arts. 6(2), (7), (8): the end of a period of `m` months from a valid date is no
    later than that of `n ≥ m` months. -/
theorem periodEnd_months_mono (hol : List Date) {c : Date} (hc : c.Valid) {m n : Nat}
    (h : m ≤ n) (hm : 1 ≤ m) :
    Reg1182_71.periodEnd hol c (.months m) ≤ Reg1182_71.periodEnd hol c (.months n) := by
  have h1 := Reg1182_71.nextWorkingDay_mono hol (addMonths_toDays_mono hc h)
  simp only [Reg1182_71.periodEnd, Reg1182_71.Period.twoDaysOrMore, Reg1182_71.Period.lastDay]
  have hm' : decide (m ≥ 1) = true := by simp; omega
  have hn' : decide (n ≥ 1) = true := by simp; omega
  simp only [hm', hn', ↓reduceIte]
  omega

/-- Art. 6(2), (7), (8): for a ship first in scope after 1 January 2024, the plan is due to the
    verifier no later than to the administering authority, and the authority's approval
    deadline is no earlier (two, three and four months after the first call). -/
theorem new_ship_deadlines_ordered (hol : List Date) (s c : Date) (hc : c.Valid)
    (hs : (⟨2024, 1, 1⟩ : Date) < s) :
    (planToVerifierDeadline hol s c).toDays ≤ (planToAuthorityDeadline hol s c).toDays ∧
      (planToAuthorityDeadline hol s c).toDays ≤ (approvalDeadline hol s c).toDays := by
  have h17 : planDeadline2017 < s := by
    show planDeadline2017.toDays < s.toDays
    have : planDeadline2017.toDays < (⟨2024, 1, 1⟩ : Date).toDays := by decide
    exact Nat.lt_trans this hs
  simp only [planToVerifierDeadline, planToAuthorityDeadline, approvalDeadline, h17, hs,
    ↓reduceIte, Reg1182_71.periodEndDate]
  have e := fun n => (Date.ofDays_spec (Reg1182_71.periodEnd hol c (.months n))).2
  rw [e 2, e 3, e 4]
  exact ⟨periodEnd_months_mono hol hc (by omega) (by omega),
    periodEnd_months_mono hol hc (by omega) (by omega)⟩

/-- Art. 6(3): the elements (a) to (j) that a monitoring plan contains at least. -/
inductive PlanElement where
  | shipIdentification
  | companyAndContact
  | emissionSources
  | sourceListProcedures
  | voyageCompleteness
  | fuelConsumptionProcedures
  | emissionFactors
  | activityDataProcedures
  | dataGapMethod
  | revisionRecord
  deriving DecidableEq, Repr

/-- Art. 6(3): the list of the ten required elements. -/
def requiredElements : List PlanElement :=
  [.shipIdentification, .companyAndContact, .emissionSources, .sourceListProcedures,
    .voyageCompleteness, .fuelConsumptionProcedures, .emissionFactors, .activityDataProcedures,
    .dataGapMethod, .revisionRecord]

/-- Art. 6(3): a plan containing `els` has at least every required element. -/
def planComplete (els : List PlanElement) : Bool := requiredElements.all (· ∈ els)

/-- Art. 6(3): the list is exhaustive: ten elements, (a) to (j). -/
theorem requiredElements_complete (e : PlanElement) : e ∈ requiredElements := by
  cases e <;> simp [requiredElements]

/-- Art. 7(2): situations requiring a modification of the monitoring plan. -/
inductive Trigger where
  /-- Point (a): change of company. -/
  | changeOfCompany
  /-- Point (b): new emission sources or new fuels. -/
  | newSourcesOrFuels
  /-- Point (c): change in availability of data affecting accuracy. -/
  | dataAvailability
  /-- Point (d): data found to be incorrect. -/
  | incorrectData
  /-- Point (e): non-conformity requiring revision under Art. 13(1). -/
  | nonConformity
  deriving DecidableEq, Repr

/-- Art. 7(4): modifications under points (b), (c) and (d) are assessed by the verifier. -/
def verifierAssesses : Trigger → Bool
  | .newSourcesOrFuels | .dataAvailability | .incorrectData => true
  | _ => false

/-- Art. 7(5): modifications under points (a) to (d) are approved by the administering
    authority. -/
def authorityApproves : Trigger → Bool
  | .nonConformity => false
  | _ => true

/-- Art. 7(4), (5): whatever the verifier assesses, the authority approves; a change of company
    is approved without assessment. -/
theorem assessed_then_approved (t : Trigger) (h : verifierAssesses t = true) :
    authorityApproves t = true := by
  cases t <;> simp_all [verifierAssesses, authorityApproves]

/-! ## Per-voyage monitoring, Art. 9 -/

/-- Art. 9(2): exemption from per-voyage monitoring when every voyage starts from or ends at a
    Member State port and the ship performs more than 300 voyages in the reporting period. -/
def perVoyageExempt (allVoyagesTouchEU : Bool) (scheduledVoyages : Nat) : Bool :=
  allVoyagesTouchEU && decide (300 < scheduledVoyages)

/-- Art. 9(2)(b): "more than 300": 300 voyages are not enough. -/
theorem exempt_needs_301 (b : Bool) (n : Nat) (h : perVoyageExempt b n = true) : 301 ≤ n := by
  simp [perVoyageExempt] at h; omega

/-- Art. 9(2): the exemption is monotone in the number of voyages. -/
theorem exempt_mono (b : Bool) {n n' : Nat} (h : n ≤ n') (he : perVoyageExempt b n = true) :
    perVoyageExempt b n' = true := by
  simp only [perVoyageExempt, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨he.1, by omega⟩

/-- Art. 10(c) to (e): kind of voyage. -/
inductive Leg where
  /-- Between ports under a Member State's jurisdiction (Art. 10(c)). -/
  | intraEU
  /-- Departed from a Member State port to a port outside (Art. 10(d)). -/
  | outbound
  /-- To a Member State port from a port outside (Art. 10(e)). -/
  | inbound
  deriving DecidableEq, Repr

/-- Art. 9(1): the per-voyage parameters (a) to (g). -/
structure Voyage where
  /-- Point (a): ports of departure and arrival, reduced to the kind of voyage. -/
  leg : Leg
  /-- Point (b): fuel consumed, in tonnes. -/
  fuelTonnes : Nat
  /-- Point (c): greenhouse gas emitted, tonnes CO2 equivalent. -/
  co2e : Nat
  /-- Point (d): distance travelled, nautical miles (Annex II, Part A, point 1(b)). -/
  distance : Nat
  /-- Point (e): time spent at sea, hours. -/
  hoursAtSea : Nat
  /-- Point (f): cargo carried (tonnes, cubic metres or passengers, Annex II, Part A, (d)). -/
  cargo : Nat
  deriving Repr

/-- Art. 9(1)(g) and Annex II, Part A, point 1(c): transport work is distance times cargo. -/
def Voyage.transportWork (v : Voyage) : Nat := v.distance * v.cargo

/-! ## Annual monitoring, Art. 10 and Annex II, Part B -/

/-- Art. 10(k), Annex II Part C point 1.5 and Directive 2003/87/EC Art. 12(3-b).
    Jurisdiction and outermost-region status are assessed for actual ports of call. -/
inductive EtsPort where
  | member (state : MemberState) (inOutermostRegion : Bool)
  | other
  deriving Repr

/-- Art. 12(3-b) of Directive 2003/87/EC. At least one end is in an outermost region
    and both belong to the same Member State. Also covers voyages between two such regions. -/
def EtsPort.outermostVoyageTo : EtsPort → EtsPort → Bool
  | .member a outerA, .member b outerB => a == b && (outerA || outerB)
  | _, _ => false

/-- Art. 10(k), Annex II Part C point 1.5. A disjoint amount of emissions released
    within a port of call in this reporting year. Supply the other endpoints of the
    incoming and/or outgoing voyages to which the activity actually relates. -/
structure PortActivity where
  port : EtsPort
  tonnes : Nat
  incomingFrom : Option EtsPort := none
  outgoingTo : Option EtsPort := none
  deriving Repr

/-- Art. 12(3-b) of Directive 2003/87/EC. Activity related to a qualifying voyage
    at either endpoint benefits, including at the mainland port. An intermediate
    stop related to two qualifying voyages contributes its emissions only once. -/
def PortActivity.outermostRelatedTonnes (p : PortActivity) : Nat :=
  if p.incomingFrom.any (·.outermostVoyageTo p.port) || p.outgoingTo.any p.port.outermostVoyageTo
  then p.tonnes else 0

/-- Art. 10: the annual data of one ship (aggregated from per-voyage data, Annex II, Part B). -/
structure AnnualData where
  /-- Voyages of the reporting period. -/
  voyages : List Voyage
  /-- Emissions within Member State ports, tonnes CO2 equivalent. -/
  inPort : Nat := 0
  /-- Of which at berth (Art. 10(f)). -/
  atBerth : Nat := 0
  /-- Fuel consumed within ports, tonnes. -/
  inPortFuel : Nat := 0
  /-- Annex II Part C point 1.5: port activities documented for the Art. 12(3-b)
      exemption. They are part of `inPort`, not additional MRV emissions. -/
  portActivities : List PortActivity := []
  deriving Repr

/-- Art. 10(c), (d), (e): aggregated emissions of the voyages of kind `l`. -/
def AnnualData.legEmissions (a : AnnualData) (l : Leg) : Nat :=
  ((a.voyages.filter (fun v => v.leg == l)).map (·.co2e)).sum

/-- Art. 10(b): total aggregated emissions within the scope: the three kinds of voyage plus the
    emissions within ports. -/
def AnnualData.total (a : AnnualData) : Nat :=
  a.legEmissions .intraEU + a.legEmissions .outbound + a.legEmissions .inbound + a.inPort

/-- Art. 10(a): total fuel consumed, tonnes. -/
def AnnualData.fuel (a : AnnualData) : Nat := (a.voyages.map (·.fuelTonnes)).sum + a.inPortFuel

/-- Art. 10(g): total distance travelled. -/
def AnnualData.distance (a : AnnualData) : Nat := (a.voyages.map (·.distance)).sum

/-- Art. 10(h): total time spent at sea, hours. -/
def AnnualData.hoursAtSea (a : AnnualData) : Nat := (a.voyages.map (·.hoursAtSea)).sum

/-- Art. 10(i): total transport work. -/
def AnnualData.transportWork (a : AnnualData) : Nat := (a.voyages.map (·.transportWork)).sum

/-- Helper for Annex II, Part B: a ratio rounded down, zero for a zero denominator. -/
def ratio (num den : Nat) : Nat := if den = 0 then 0 else num / den

/-- Art. 10(j), Annex II, Part B: fuel consumption per distance, kg per nautical mile. -/
def AnnualData.fuelPerDistance (a : AnnualData) : Nat := ratio (a.fuel * 1000) a.distance

/-- Art. 10(j), Annex II, Part B: fuel consumption per transport work, grams per unit. -/
def AnnualData.fuelPerTransportWork (a : AnnualData) : Nat :=
  ratio (a.fuel * 1000000) a.transportWork

/-- Art. 10(j), Annex II, Part B: emissions per distance, kg CO2 equivalent per nautical mile. -/
def AnnualData.emissionsPerDistance (a : AnnualData) : Nat := ratio (a.total * 1000) a.distance

/-- Art. 10(j), Annex II, Part B: emissions per transport work, grams CO2 equivalent per unit. -/
def AnnualData.emissionsPerTransportWork (a : AnnualData) : Nat :=
  ratio (a.total * 1000000) a.transportWork

/-- Helper for Art. 10(b): the filtered sums over the three kinds partition the sum over all
    voyages. -/
theorem legs_partition (vs : List Voyage) :
    ((vs.filter (fun v => v.leg == .intraEU)).map (·.co2e)).sum +
      ((vs.filter (fun v => v.leg == .outbound)).map (·.co2e)).sum +
      ((vs.filter (fun v => v.leg == .inbound)).map (·.co2e)).sum = (vs.map (·.co2e)).sum := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    cases hx : x.leg <;> simp [hx] <;> omega

/-- Art. 10(b): the total equals all voyage emissions plus the in-port emissions. -/
theorem total_eq (a : AnnualData) : a.total = (a.voyages.map (·.co2e)).sum + a.inPort := by
  simp only [AnnualData.total, AnnualData.legEmissions]
  rw [← legs_partition a.voyages]

/-- Art. 10(c), (f): each component is bounded by the total (berth emissions being part of the
    in-port emissions). -/
theorem intra_le_total (a : AnnualData) : a.legEmissions .intraEU ≤ a.total := by
  simp only [AnnualData.total]; omega

/-! ## EU ETS link, Art. 10(k), Art. 11a and Annex II, Part C -/

/-- Annex II, Part C, points 1.3, 1.5 and 1.6: the annual data of a ship as the input of the ETS
    computation of `EuLaw.Climate.Compliance`; `outermost` is the part of the intra-EU emissions
    covered by Art. 12(3-b) of Directive 2003/87/EC. Assess port activities separately,
    limiting the amount to actual in-port emissions. `ice` is the Art. 12(3-e) derogation. -/
def AnnualData.toEts (a : AnnualData) (outermost : Nat) (ice : Bool) : Compliance.Ship :=
  { intraEU := a.legEmissions .intraEU - min outermost (a.legEmissions .intraEU)
    extraEU := a.legEmissions .outbound + a.legEmissions .inbound
    atBerth := a.inPort
    outermost := min outermost (a.legEmissions .intraEU)
    iceClass := ice
    outermostRelatedInPort := min a.inPort (a.portActivities.map PortActivity.outermostRelatedTonnes).sum }

/-- Art. 10(k) and Annex II, Part C, points 1.3, 1.5 (Art. 12(3-b) only), 1.6 and 1.7: total
    aggregated emissions of the ship to be reported under Directive 2003/87/EC for year `y`, in
    tonnes, rounded down. The input must already be limited to the ships and gases the Directive
    covers (Annex II, Part C, point 1.1); this is not checked here. -/
def AnnualData.etsEmissions (a : AnnualData) (outermost : Nat) (ice : Bool) (y : Nat) : Nat :=
  (a.toEts outermost ice).scaled y / 1000000

/-- Art. 11a(1): aggregated emissions data at company level, summing the ships' Part C amounts
    and rounding once. -/
def companyAggregate (ships : List Compliance.Ship) (y : Nat) : Nat :=
  (ships.map fun s => s.scaled y).sum / 1000000

/-- Art. 11a with Art. 12(3) of Directive 2003/87/EC: the verified company-level aggregate is
    exactly the number of allowances the shipping company surrenders. -/
theorem companyAggregate_eq_surrender (ships : List Compliance.Ship) (y : Nat) :
    companyAggregate ships y = Compliance.shippingObligation ships y := rfl

/-- Annex II, Part C, point 1.7: the phase-in of Art. 3gb (40 % for 2024, 70 % for 2025) applies
    for reporting years 2024 and 2025 and is 100 % from 2026. -/
theorem phaseIn_values :
    Compliance.phaseIn 2024 = 40 ∧ Compliance.phaseIn 2025 = 70 ∧ Compliance.phaseIn 2026 = 100 := by
  decide

/-- Annex II, Part C: the amount reported under the Directive never exceeds the MRV total. -/
theorem etsEmissions_le_total (a : AnnualData) (o : Nat) (ice : Bool) (y : Nat) :
    a.etsEmissions o ice y ≤ a.total := by
  simp only [AnnualData.etsEmissions, Compliance.Ship.scaled]
  have hp : Compliance.phaseIn y ≤ 100 := by
    simp only [Compliance.phaseIn]; split <;> (try split) <;> (try split) <;> omega
  have hi : (a.toEts o ice).iceFactor y ≤ 100 := by
    simp only [Compliance.Ship.iceFactor]; split <;> omega
  have hs : (a.toEts o ice).scope y ≤ 100 * a.total := by
    simp only [Compliance.Ship.scope, AnnualData.toEts, AnnualData.total]; split <;> omega
  have h1 := Nat.mul_le_mul (Nat.mul_le_mul hs hp) hi
  exact Nat.div_le_of_le_mul (by omega)

/-! ## Reporting, Arts. 11 and 11a -/

/-- Art. 11(1): the first emissions report (2019) covers reporting year 2018. -/
def firstReportingYear : Nat := 2018

/-- Art. 11(1): deadline for the verified emissions report on reporting year `y`: 30 April of the
    next year (from 2019), 31 March from 2025. -/
def reportDeadline (y : Nat) : Date :=
  if 2024 ≤ y then ⟨y + 1, 3, 31⟩ else ⟨y + 1, 4, 30⟩

/-- Art. 11(1), second subparagraph, and Art. 11a(3): an earlier date `d` the administering
    authority may require for reporting year `y` (from 2024): not before 28 February. -/
def earlierDateAllowed (y : Nat) (d : Date) : Bool :=
  decide (2024 ≤ y) && decide ((⟨y + 1, 2, 28⟩ : Date) ≤ d) && decide (d ≤ reportDeadline y)

/-- Art. 11a(2): deadline for the verified company-level aggregated emissions data on reporting
    year `y`, which exists from 2025 (reporting year 2024). -/
def aggregateDeadline (y : Nat) : Option Date :=
  if 2024 ≤ y then some ⟨y + 1, 3, 31⟩ else none

/-- Art. 11(2): deadline for the previous company's verified report after a change of company
    completed on `completion`. -/
def changeOfCompanyDeadline (hol : List Date) (completion : Date) : Date :=
  Reg1182_71.periodEndDate hol completion (.months 3)

/-- Art. 11(1), 11a(2): from reporting year 2024 the emissions report and the company-level data
    are due on the same day. -/
theorem aggregate_same_day (y : Nat) (h : 2024 ≤ y) : aggregateDeadline y = some (reportDeadline y) := by
  simp [aggregateDeadline, reportDeadline, h]

/-! ## Verification and document of compliance, Arts. 13, 17 and 18 -/

/-- Art. 13(3), (4): outcome of the verification of an emissions report. -/
inductive Verdict where
  | satisfactory
  | doesNotComply
  deriving DecidableEq, Repr

/-- Art. 13(3), (4): the report does not comply only where communicated misstatements or
    non-conformities were not corrected and lead to material misstatements. -/
def verdict (uncorrectedMaterial : Bool) : Verdict :=
  if uncorrectedMaterial then .doesNotComply else .satisfactory

/-- Art. 17(1): a document of compliance is issued on the basis of a satisfactory verification
    report. -/
def docIssued (v : Verdict) : Bool := v == .satisfactory

/-- Art. 17(3): last day of validity of the document of compliance for reporting year `y`:
    18 months after 31 December. -/
def docExpiry (y : Nat) : Date := (⟨y, 12, 31⟩ : Date).addMonths 18

/-- Art. 18: date by which ships carry a valid document of compliance for reporting year `y`. -/
def carryDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 21(1): the Commission publishes the reported information by 30 June of year `z`. -/
def publicationDeadline (z : Nat) : Date := ⟨z, 6, 30⟩

/-- Art. 17(3): the document of compliance on year `y` expires on 30 June of year `y + 2`. -/
theorem docExpiry_eq (y : Nat) : docExpiry y = ⟨y + 2, 6, 30⟩ := by
  have h1 : (y * 12 + 11 + 18) / 12 = y + 2 := by omega
  have h2 : (y * 12 + 11 + 18) % 12 = 5 := by omega
  simp only [docExpiry, Date.addMonths, Nat.reduceSub, h1, h2]
  simp [daysInMonth]

/-- Art. 18 and Art. 21(1): the Commission publishes on the day the documents must be on board. -/
theorem publication_with_carriage (y : Nat) : publicationDeadline (y + 1) = carryDeadline y := rfl

/-- Art. 13 and 17(1): a document of compliance is issued exactly when no uncorrected material
    misstatement remains. -/
theorem docIssued_iff (u : Bool) : docIssued (verdict u) = true ↔ u = false := by
  cases u <;> decide

/-- Helper for Arts. 11, 17 and 18: a date of a given year with a valid month and day. -/
theorem valid_date (y m d : Nat) (hy : 1 ≤ y) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (hd1 : 1 ≤ d)
    (hd : d ≤ daysInMonth y m) : (⟨y, m, d⟩ : Date).Valid := ⟨hy, hm1, hm2, hd1, hd⟩

/-- Arts. 11(1), 17(3) and 18, with Art. 12(3) of Directive 2003/87/EC: from reporting year 2024,
    the report is due (31 March) before the document must be on board (30 June), which is before
    the ETS surrender (30 September), which is before the document expires (30 June, two years
    after). -/
theorem deadlines_ordered (y : Nat) (h : 2024 ≤ y) :
    reportDeadline y < carryDeadline y ∧ carryDeadline y < Compliance.surrenderDeadline y ∧
      Compliance.surrenderDeadline y < docExpiry y := by
  rw [docExpiry_eq, Compliance.deadline_september y (by omega)]
  simp only [reportDeadline, carryDeadline, h, ↓reduceIte]
  have v1 : (⟨y + 1, 3, 31⟩ : Date).Valid := valid_date _ _ _ (by omega) (by decide) (by decide)
    (by decide) (by simp [daysInMonth])
  have v2 : (⟨y + 1, 6, 30⟩ : Date).Valid := valid_date _ _ _ (by omega) (by decide) (by decide)
    (by decide) (by simp [daysInMonth])
  have v3 : (⟨y + 1, 9, 30⟩ : Date).Valid := valid_date _ _ _ (by omega) (by decide) (by decide)
    (by decide) (by simp [daysInMonth])
  have v4 : (⟨y + 2, 6, 30⟩ : Date).Valid := valid_date _ _ _ (by omega) (by decide) (by decide)
    (by decide) (by simp [daysInMonth])
  refine ⟨Date.toDays_lt_of_key_lt v1 v2 ?_, Date.toDays_lt_of_key_lt v2 v3 ?_,
    Date.toDays_lt_of_key_lt v3 v4 ?_⟩ <;> simp only [Date.key] <;> omega

/-! ## Penalties and expulsion, Art. 20 -/

/-- Art. 20(3), first subparagraph: an expulsion order may be issued after failures for two or
    more consecutive reporting periods, where other enforcement measures failed and the company
    could submit observations. -/
def expulsionPossible (consecutiveFailures : Nat) (otherMeasuresFailed heard : Bool) : Bool :=
  decide (2 ≤ consecutiveFailures) && otherMeasuresFailed && heard

/-- Art. 20(3), first subparagraph: Member State `port` refuses entry under an expulsion order,
    unless it is the flag Member State. -/
def refusesEntry (order : Bool) (port : MemberState) (flag : Option MemberState) : Bool :=
  order && flag != some port

/-- Art. 20(3), first subparagraph: the flag Member State detains the ship instead. -/
def flagDetains (order : Bool) (port : MemberState) (flag : Option MemberState) : Bool :=
  order && flag == some port

/-- Art. 20(3), third subparagraph: the order ends with the notification of a valid document of
    compliance. -/
def orderInForce (issued validDocNotified : Bool) : Bool := issued && !validDocNotified

/-- Art. 20(3): under an order, every Member State either refuses entry or, as flag State,
    detains the ship, never both. -/
theorem refuse_xor_detain (port : MemberState) (flag : Option MemberState) :
    refusesEntry true port flag = !flagDetains true port flag := by
  simp [refusesEntry, flagDetains, bne]

/-- Art. 20(3): one failed reporting period is never enough for an expulsion order. -/
theorem no_expulsion_after_one (o h : Bool) : expulsionPossible 1 o h = false := by
  simp [expulsionPossible]

/-- Art. 20(5): a Member State may derogate from Art. 20 if it has no maritime port and has
    closed its register or has no ships in scope, unless its authority is an administering
    authority. -/
def derogationAvailable (noMaritimePorts closedRegisterOrNoShips administeringAuthority : Bool) :
    Bool :=
  noMaritimePorts && closedRegisterOrNoShips && !administeringAuthority

/-! ## Delegated acts, Art. 23 -/

/-- Art. 23(2): the two groups of delegations. -/
inductive Delegation where
  /-- Arts. 5(2), 15(5), 16(3). -/
  | original
  /-- Arts. 6(8), 7(5), 11(4), 11a(4), 13(6). -/
  | added2023
  deriving DecidableEq, Repr

/-- Art. 23(2): start of the five-year period of a delegation. -/
def Delegation.start : Delegation → Date
  | .original => inForce
  | .added2023 => amend2023DelegationStart

/-- Art. 23(2): end of the first five-year period (tacitly extended unless opposed). -/
def Delegation.firstPeriodEnd (g : Delegation) : Date := g.start.addMonths 60

/-- Art. 23(5): end of the objection period for a delegated act notified on `notified`: two
    months, extended by two at the initiative of Parliament or Council, except for the acts
    adopted by 1 October 2023 under Art. 5(2), second subparagraph, 6(8), second subparagraph,
    or 11(4) (`early2023`). -/
def objectionEnd (hol : List Date) (notified : Date) (extended early2023 : Bool) : Date :=
  Reg1182_71.periodEndDate hol notified (.months (if extended && !early2023 then 4 else 2))

/-- Art. 23(2): the first periods end on 1 July 2020 and 5 June 2028. -/
theorem firstPeriodEnds :
    Delegation.original.firstPeriodEnd = ⟨2020, 7, 1⟩ ∧
      Delegation.added2023.firstPeriodEnd = ⟨2028, 6, 5⟩ := by decide

end EuLaw.Climate.ShippingMRV
