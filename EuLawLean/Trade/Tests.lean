import EuLawLean.Trade.Dumping
import EuLawLean.Trade.Measures
import EuLawLean.Trade.Timeline
import EuLawLean.Trade.AntiSubsidy

/-!
# Trade defence: a stylised anti-dumping investigation

An invented case loosely shaped like the electric-bicycle investigations: imports of e-bikes
from a fictional country, Freedonia, all figures invented. Amounts in cents per unit unless
stated. Each step names the article applied.
-/

namespace EuLaw.Trade.Tests

open EuLaw.Time EuLaw.Trade.Dumping EuLaw.Trade.Measures EuLaw.Trade.Timeline

/-! ## Initiation: standing and negligible imports (Art. 5(4), 5(7)) -/

-- Union production 1 000 000 units: 380 000 support, 100 000 oppose, the rest silent.
#guard Support.standing ⟨380000, 100000, 1000000⟩

-- Union consumption 2 000 000 units: Freedonia 150 000 (7.5 %), Ruritania 15 000 (0.75 %),
-- Elbonia 12 000 (0.6 %). The two small ones total 1.35 % < 3 %: no proceeding against them.
def countries : List CountryImports :=
  [⟨"Freedonia", 150000⟩, ⟨"Ruritania", 15000⟩, ⟨"Elbonia", 12000⟩]
#guard notNegligible 2000000 countries ⟨"Freedonia", 150000⟩
#guard !notNegligible 2000000 countries ⟨"Ruritania", 15000⟩
#guard !notNegligible 2000000 countries ⟨"Elbonia", 12000⟩

/-! ## Exporter A: domestic prices (Art. 2(1), (2), (4), (10)) -/

-- Weighted average cost of production plus SG&A: 500.00 per unit.
def exporterA : NVFacts :=
  { domestic := [⟨300, 62000⟩, ⟨200, 48000⟩, ⟨500, 60000⟩], unionQty := 4000, wavgCost := 50000 }

-- Domestic sales (1 000 units) are 25 % of Union sales: representative (>= 5 %).
#guard representative (totalQty exporterA.domestic) exporterA.unionQty
-- 200 of 1 000 units are below cost: exactly 20 %, so below-cost sales are substantial and
-- disregarded (Art. 2(4) third subparagraph: "not less than 20 %").
#guard substantialBelowCost 50000 exporterA.domestic
#guard exporterA.basis == .domesticPrices
-- Normal value: (300 x 620 + 500 x 600) / 800 = 607.50.
#guard exporterA.normalValue ⟨0, 0, 0⟩ == 60750
-- Fair comparison: domestic inland freight 15.00 and credit 2.50 deducted from normal value.
def adjA : List Adjustment :=
  [⟨.transportInsuranceHandling, .normalValue, 1500⟩, ⟨.credit, .normalValue, 250⟩]
#guard validAdjustments adjA
#guard adjusted (exporterA.normalValue ⟨0, 0, 0⟩) .normalValue adjA == 59000

-- Two product types. City e-bikes: normal value 590.00, 2 500 units at ex-works 500.00 (CIF
-- 520.00). Mountain e-bikes: normal value 700.00, 1 500 units at 720.00 (CIF 740.00).
def typesA : List TypeComparison :=
  [⟨59000, 2500, 2500 * 50000, 2500 * 52000⟩, ⟨70000, 1500, 1500 * 72000, 1500 * 74000⟩]

-- W-W: 22 500 000 - 3 000 000 = 19 500 000 cents over a CIF value of 241 000 000: 8.09 %.
#guard wwAmount typesA == 19500000
#guard marginBp typesA == 809
-- With zeroing (prohibited, C-351/04) the mountain type would be ignored: 9.33 %.
#guard zeroedAmount typesA == 22500000
#guard zeroedAmount typesA * 10000 / (totalCif typesA : Int) == 933
#guard dumping typesA && !deMinimis typesA

/-! ## Exporter B: significant distortions (Art. 2(6a)) -/

-- Domestic sales would be representative, but significant distortions are found: the normal
-- value is constructed from undistorted benchmarks: cost 520.00, SG&A 50.00, profit 30.00.
def exporterB : NVFacts :=
  { significantDistortions := true, domestic := [⟨5000, 45000⟩], unionQty := 10000,
    wavgCost := 40000 }
#guard exporterB.basis == .undistortedBenchmarks
#guard exporterB.normalValue ⟨52000, 5000, 3000⟩ == 60000
-- 10 000 units at ex-works 420.00, CIF 440.00: margin 180 000 000 / 440 000 000 = 40.90 %.
def typesB : List TypeComparison := [⟨60000, 10000, 10000 * 42000, 10000 * 44000⟩]
#guard marginBp typesB == 4090

/-! ## Exporter C: de minimis (Art. 9(3)) -/

-- 1 000 units at ex-works 492.00 against a normal value of 500.00, CIF 500.00: 1.60 %.
def typesC : List TypeComparison := [⟨50000, 1000, 1000 * 49200, 1000 * 50000⟩]
#guard marginBp typesC == 160
#guard deMinimis typesC

/-! ## Injury margins and duties (Art. 7(2) to (2d), 9(4)) -/

-- Union industry cost 550.00, target profit 8 %: target price 594.00. Landed price of A:
-- CIF 520.00 plus 6 % conventional duty = 551.20; of B: 440.00 + 6 % = 466.40.
def injuryA : Underselling :=
  { unionCost := 55000, targetProfitBp := 800, importPrice := 55120, cif := 52000 }
def injuryB : Underselling :=
  { unionCost := 55000, targetProfitBp := 800, importPrice := 46640, cif := 44000 }
#guard injuryA.targetPrice == 59400
#guard injuryA.marginBp == 823
#guard injuryB.marginBp == 2900

-- A: lesser duty, min(8.09 %, 8.23 %) = 8.09 %.
#guard (DutyFindings.duty { dumpingBp := 809, injuryBp := 823 }) == 809
-- B: lesser duty would give 29.00 %; an export tax on aluminium, at 18 % of the cost of
-- production, is a raw-material distortion (Art. 7(2a)), and the Commission finds the full
-- duty in the Union interest (Art. 7(2b)): 40.90 %.
#guard (DutyFindings.duty { dumpingBp := 4090, injuryBp := 2900 }) == 2900
#guard (DutyFindings.duty
    { dumpingBp := 4090, injuryBp := 2900, distortedRawMaterial := some (18, 100),
      unionInterestFullDuty := true }) == 4090
-- C: de minimis, no duty.
#guard (DutyFindings.duty { dumpingBp := 160, injuryBp := 1500 }) == 0

/-! ## Sampling (Art. 17, 9(6)) -/

-- The sample is A, B and C, weighted by CIF export value (EUR million). C's de minimis margin
-- is disregarded: ceiling (8.09 x 241 + 40.90 x 440) / 681 = 29.28 %.
def sample : List SampledMargin := [⟨809, 241, false⟩, ⟨4090, 440, false⟩, ⟨160, 50, false⟩]
#guard sampleCeiling sample == 2928
-- If B's margin had been set on facts available (Art. 18), only A would count.
#guard sampleCeiling [⟨809, 241, false⟩, ⟨4090, 440, true⟩, ⟨160, 50, false⟩] == 809

/-! ## Timeline (Art. 5(9), 7(1), 19a, 6(9), 11(2)) -/

private def hol : List Date := [⟨2025, 12, 25⟩, ⟨2025, 12, 26⟩, ⟨2026, 1, 1⟩]

-- Complaint delivered 3 October 2025, initiation 20 November 2025, provisional duties 10 July
-- 2026 (within 60 days to 8 months), pre-disclosure 12 June 2026, definitive measures by
-- 20 January 2027.
#guard initiationDeadline hol ⟨2025, 10, 3⟩ == Date.toDays ⟨2025, 11, 20⟩
#guard provisionalTimely hol ⟨2025, 11, 20⟩ (Date.toDays ⟨2026, 7, 10⟩)
#guard preDisclosureDay (Date.toDays ⟨2026, 7, 10⟩) == Date.toDays ⟨2026, 6, 12⟩
#guard definitiveDeadline hol ⟨2025, 11, 20⟩ == Date.toDays ⟨2027, 1, 20⟩

-- Definitive measures from 12 January 2027 expire on 12 January 2032 without review.
#guard inForce (expiryDay ⟨2027, 1, 12⟩) none (Date.toDays ⟨2032, 1, 12⟩)
#guard !inForce (expiryDay ⟨2027, 1, 12⟩) none (Date.toDays ⟨2032, 1, 13⟩)
-- An expiry review initiated on 9 January 2032 keeps them in force pending its outcome; not
-- concluded by Monday 11 April 2033 (15 months; 9 April is a Saturday), they lapse.
def review : ExpiryReview :=
  { initiated := Date.toDays ⟨2032, 1, 9⟩, deadline := reviewDeadline [] ⟨2032, 1, 9⟩,
    concluded := none, maintained := false, renewedExpiry := 0 }
#guard Date.ofDays (reviewDeadline [] ⟨2032, 1, 9⟩) == ⟨2033, 4, 11⟩
#guard inForce (expiryDay ⟨2027, 1, 12⟩) (some review) (Date.toDays ⟨2033, 3, 1⟩)
#guard !inForce (expiryDay ⟨2027, 1, 12⟩) (some review) (Date.toDays ⟨2033, 4, 12⟩)

-- A duty of 8.09 % on a consignment of 100 city e-bikes at CIF 520.00: 4 206.80.
#guard 100 * 52000 * 809 / 10000 == 420680

/-! ## Anti-subsidy parallel (Regulation 2016/1037) -/

-- If Freedonia also subsidised B by 12 % and the injury margin were 29 %, the full 12 % is
-- countervailed by default.
#guard (AntiSubsidy.CVDFindings.duty { subsidyBp := 1200, injuryBp := 2900 }) == 1200

end EuLaw.Trade.Tests
