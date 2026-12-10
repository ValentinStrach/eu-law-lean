import EuLawLean.Tax.Pillar2.TopUpTax
import EuLawLean.Tax.Pillar2.Scope

/-!
# Directive (EU) 2022/2523 (Pillar Two): worked examples

All figures in euros. Fiscal year 2026 is the calendar year 2026 (starts 1 January 2026), so the
Art. 48 row "2025" applies under the EU text (9.6 % payroll, 7.6 % assets); the OECD reading
(9.4 % and 7.4 %) is shown for comparison.
-/

namespace EuLaw.Tax.Pillar2.Tests

open EuLaw.Time EuLaw.Tax.Pillar2 EuLaw.Tax.Pillar2.Jurisdiction

/-! ## Carve-out rates (Art. 48) -/

example : carveOutRates ⟨2026, 1, 1⟩ = some ⟨96, 76⟩ := by decide
example : oecdCarveOutRates 2026 = some ⟨94, 74⟩ := by decide
/-- A fiscal year starting 31 December 2025 uses the same row. -/
example : carveOutRates ⟨2025, 12, 31⟩ = some ⟨96, 76⟩ := by decide
/-- First calendar fiscal year in scope (2024): 10 % and 8 %. -/
example : carveOutRates ⟨2024, 1, 1⟩ = some ⟨100, 80⟩ := by decide
/-- Fiscal year 2023 (calendar): outside the Directive. -/
example : carveOutRates ⟨2023, 1, 1⟩ = none := by decide
/-- From fiscal years starting 31 December 2033: back to 5 %. -/
example : carveOutRates ⟨2034, 1, 1⟩ = some standardRates := by decide

/-! ## Low-taxed jurisdiction: EUR 100m profit taxed at 9 %, fiscal year 2026 -/

/-- Net qualifying income 100m, covered taxes 9m, payroll 20m, tangible assets 50m. -/
def lowTax : Jurisdiction :=
  { netQualifyingIncome := 100000000, adjustedCoveredTaxes := 9000000,
    eligiblePayroll := 20000000, eligibleAssets := 50000000 }

def rates2026 : CarveOutRates := ⟨96, 76⟩

example : lowTax.etrBasisPoints = 900 := by decide
example : lowTax.lowTaxed = true := by decide
/-- SBIE: 9.6 % x 20m + 7.6 % x 50m = 1.92m + 3.8m. -/
example : sbie rates2026 lowTax = 5720000 := by decide
/-- Excess profit 94.28m, top-up tax percentage 6 %: top-up tax 5 656 800. -/
example : baseTopUpTax rates2026 lowTax = 5656800 := by decide
example : jurisdictionalTopUpTax rates2026 lowTax = 5656800 := by decide
/-- OECD reading of the transitional rates: SBIE 5.58m, top-up tax 5 665 200. -/
example : baseTopUpTax ⟨94, 74⟩ lowTax = 5665200 := by decide
/-- Standard 5 % rates: SBIE 3.5m, top-up tax 5 790 000. -/
example : baseTopUpTax standardRates lowTax = 5790000 := by decide
/-- Election not to apply the SBIE (Art. 28(2)): 6 % of 100m. -/
example : baseTopUpTax noCarveOut lowTax = 6000000 := by decide
/-- A QDMTT of the same amount leaves nothing to collect under the IIR or the UTPR. -/
example : jurisdictionalTopUpTax rates2026 { lowTax with domesticTopUpTax := 5656800 } = 0 := by decide
/-- A larger QDMTT does not create a negative top-up tax. -/
example : jurisdictionalTopUpTax rates2026 { lowTax with domesticTopUpTax := 7000000 } = 0 := by decide

/-! ## Jurisdiction taxed at 16 % -/

def highTax : Jurisdiction := { lowTax with adjustedCoveredTaxes := 16000000 }

example : highTax.lowTaxed = false := by decide
example : baseTopUpTax rates2026 highTax = 0 := by decide
example : baseTopUpTax rates2026 highTax = 0 :=
  baseTopUpTax_eq_zero_of_etr_ge rates2026 highTax (by decide)

/-! ## IIR and UTPR -/

/-- A parent owning 80 % (20m of the 100m qualifying income attributable to other owners). -/
example : iirTopUpTax 5656800 100000000 20000000 = 4525440 := by decide
example : iirTopUpTax 5656800 100000000 0 = 5656800 := by decide
/-- Art. 14(4): the UTPR picks up the 20 % not charged under the IIR. -/
example : utprTopUpOfEntity 5656800 4525440 false = 1131360 := by decide
example : utprTopUpOfEntity 5656800 5656800 true = 0 := by decide

/-- Two UTPR Member States: 100 employees and 50m assets; 300 employees and 150m assets. -/
def utprStates : List UtprJurisdiction := [⟨100, 50000000⟩, ⟨300, 150000000⟩]

example : utprStates.map (utprAllocation 1000000 utprStates) = [250000, 750000] := by decide
/-- Same employees, different assets: 50 % x 1/2 + 50 % x 1/4 = 37.5 %. -/
example : [⟨100, 50000000⟩, ⟨100, 150000000⟩].map
    (utprAllocation 1000000 [⟨100, 50000000⟩, ⟨100, 150000000⟩]) = [375000, 625000] := by decide

/-! ## Scope (Art. 2) -/

/-- A group with EUR 700m revenue in each of the four preceding years is out of scope. -/
example : inScope [⟨700000000, 12⟩, ⟨700000000, 12⟩, ⟨700000000, 12⟩, ⟨700000000, 12⟩] = false :=
  by decide
/-- Two of the four years at or above EUR 750m: in scope. -/
example : inScope [⟨800000000, 12⟩, ⟨700000000, 12⟩, ⟨750000000, 12⟩, ⟨700000000, 12⟩] = true :=
  by decide
/-- Only one year at the threshold: out of scope. -/
example : inScope [⟨800000000, 12⟩, ⟨700000000, 12⟩, ⟨700000000, 12⟩, ⟨700000000, 12⟩] = false :=
  by decide
/-- A fifth, older year is not looked at. -/
example : inScope [⟨800000000, 12⟩, ⟨700000000, 12⟩, ⟨700000000, 12⟩, ⟨700000000, 12⟩,
    ⟨900000000, 12⟩] = false := by decide
/-- Art. 2(2): a six-month year with EUR 400m revenue meets the adjusted threshold (375m). -/
example : (⟨400000000, 6⟩ : PrecedingYear).meetsThreshold = true := by decide

/-! ## Excluded entities (Art. 2(3)) -/

/-- 96 % owned by a pension fund, holding assets for it: excluded under Art. 2(3)(b). -/
example : ({ ownedByExcludedBp := 9600, holdingOrAncillary := true } : EntityFacts).isExcluded =
  true := by decide
/-- The same with the election of the second subparagraph: not excluded. -/
example : ({ ownedByExcludedBp := 9600, holdingOrAncillary := true, electionNotExcluded := true } :
  EntityFacts).isExcluded = false := by decide
/-- 90 % owned and holding: neither (b) nor (c). -/
example : ({ ownedByExcludedBp := 9000, holdingOrAncillary := true } : EntityFacts).isExcluded =
  false := by decide
/-- 90 % owned, income almost all excluded dividends: excluded under Art. 2(3)(c). -/
example : ({ ownedByExcludedBp := 9000, excludedDividendIncome := true } :
  EntityFacts).isExcluded = true := by decide
example : ({ kind := some .governmentalEntity, electionNotExcluded := true } :
  EntityFacts).isExcluded = true := by decide

/-! ## De minimis (Art. 30) -/

/-- Revenue 8m, 9m, 12m (average 9.67m), income 0.5m, 1.5m, -0.2m (average 0.6m). -/
example : deMinimis [⟨8000000, 500000⟩, ⟨9000000, 1500000⟩, ⟨12000000, -200000⟩] = true := by decide
/-- Average revenue exactly 10m: not below. -/
example : deMinimis [⟨10000000, 0⟩, ⟨10000000, 0⟩, ⟨10000000, 0⟩] = false := by decide
/-- Average income 1.2m: fails. -/
example : deMinimis [⟨5000000, 1200000⟩, ⟨5000000, 1200000⟩] = false := by decide
/-- A loss always passes the income test. -/
example : deMinimis [⟨9000000, -5000000⟩] = true := by decide

/-! ## Transitional CbCR Safe Harbour -/

def cbcr : CbcrData :=
  { totalRevenue := 500000000, profitBeforeTax := 100000000, simplifiedCoveredTaxes := 16500000,
    eligiblePayroll := 20000000, eligibleAssets := 50000000 }

/-- Fiscal year 2026: 16.5 % is below the 17 % transition rate, routine profits test fails. -/
example : tcshApplies .jan2026 ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ cbcr = false := by decide
/-- At 17 % it passes. -/
example : tcshApplies .jan2026 ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩
    { cbcr with simplifiedCoveredTaxes := 17000000 } = true := by decide
/-- Fiscal year 2025: 16.5 % passes the 16 % rate. -/
example : tcshApplies .jan2026 ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ cbcr = true := by decide
/-- Fiscal year 2027: only available under the January 2026 extension. -/
example : tcshApplies .dec2022 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩
    { cbcr with simplifiedCoveredTaxes := 17000000 } = false := by decide
example : tcshApplies .jan2026 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩
    { cbcr with simplifiedCoveredTaxes := 17000000 } = true := by decide
/-- Fiscal year 2028: outside the transition period. -/
example : tcshApplies .jan2026 ⟨2028, 1, 1⟩ ⟨2028, 12, 31⟩
    { cbcr with simplifiedCoveredTaxes := 17000000 } = false := by decide
/-- Routine profits: profit 5m below the 5.72m SBIE. -/
example : tcshApplies .jan2026 ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩
    { cbcr with profitBeforeTax := 5000000, simplifiedCoveredTaxes := 0 } = true := by decide
/-- De minimis: revenue 9m, profit 0.9m. -/
example : tcshApplies .jan2026 ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩
    { totalRevenue := 9000000, profitBeforeTax := 900000, simplifiedCoveredTaxes := 0 } = true :=
  by decide

/-! ## Initial phase (Art. 49), delayed application (Art. 50), Side-by-Side -/

/-- Five jurisdictions, 40m of assets abroad, in scope since entry into force: domestic IIR
    top-up tax relief for fiscal years beginning before 31 December 2028. -/
example : initialPhaseRelief 5 40000000 ⟨2024, 1, 1⟩ true false ⟨2028, 1, 1⟩ = true := by decide
example : initialPhaseRelief 5 40000000 ⟨2024, 1, 1⟩ true false ⟨2029, 1, 1⟩ = false := by decide
/-- UTPR relief runs one year longer. -/
example : initialPhaseRelief 5 40000000 ⟨2024, 1, 1⟩ true true ⟨2029, 1, 1⟩ = true := by decide
/-- Seven jurisdictions: not in the initial phase. -/
example : initialPhaseRelief 7 40000000 ⟨2024, 1, 1⟩ true false ⟨2026, 1, 1⟩ = false := by decide

example : delayedApplication true ⟨2029, 1, 1⟩ = true := by decide
example : delayedApplication true ⟨2030, 1, 1⟩ = false := by decide

/-- Side-by-Side Safe Harbour: UPE jurisdiction listed from 2026, elected. -/
example : sbsSafeHarbour (some 2026) true ⟨2026, 1, 1⟩ = true := by decide
example : sbsSafeHarbour (some 2026) true ⟨2025, 1, 1⟩ = false := by decide
example : afterSafeHarbour (sbsSafeHarbour (some 2026) true ⟨2026, 1, 1⟩) 5656800 = 0 := by decide
example : upeSafeHarbour true true ⟨2026, 1, 1⟩ = true := by decide

/-! ## Top-up tax information return -/

/-- Transition year 2024: due 30 June 2026 (Art. 51). -/
example : girDeadline ⟨2024, 12, 31⟩ true = ⟨2026, 6, 30⟩ := by decide
/-- Fiscal year 2025: due 31 March 2027 (Art. 44(7)). -/
example : girDeadline ⟨2025, 12, 31⟩ false = ⟨2027, 3, 31⟩ := by decide
/-- First exchange (DAC9): 6 months after 30 June 2026, i.e. 30 December 2026. -/
example : exchangeDeadline ⟨2026, 6, 30⟩ true = ⟨2026, 12, 30⟩ := by decide

end EuLaw.Tax.Pillar2.Tests
