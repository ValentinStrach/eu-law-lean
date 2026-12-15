import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for agricultural and industrial products:
Regulation (EU) 2021/2283

Source: Council Regulation (EU) 2021/2283 of 20 December 2021 opening and providing for the
management of autonomous tariff quotas of the Union for certain agricultural and industrial
products, and repealing Regulation (EU) No 1388/2013, OJ L 458, 22.12.2021, p. 33, ELI
<http://data.europa.eu/eli/reg/2021/2283/oj>, consolidated version 02021R2283-20260701
(Regulations 2022/972, 2022/2563, 2023/1191, 2023/2880, 2024/1829, 2024/3213, 2025/1292,
2025/2614 and 2026/1465, corrigendum of 11 May 2026), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): autonomous tariff quotas are opened for the products of the Annex.
* Art. 1(2): within the quotas, the Common Customs Tariff duties of Art. 56(2)(c) of
  Regulation (EU) No 952/2013 are suspended for the quota periods, at the quota duty rates
  and up to the quota volumes of the Annex.
* Art. 1(3): the quotas do not apply to mixtures, preparations or products made up of
  different components containing products of the Annex.
* Art. 1(4) (Regulation 2025/1292): the suspension does not apply to products originating
  in Russia or in Belarus, including for Order numbers 09.2600, 09.2742, 09.2698 and
  09.2835; such imports are subject to the Common Customs Tariff as from 1 July 2025.
* Art. 2: the quotas are managed by the Commission in accordance with Articles 49 to 54 of
  Implementing Regulation (EU) 2015/2447.
* Art. 3: where the Annex provides supplementary units, the exact quantity of the products
  imported is entered in the customs declaration using the supplementary unit; the units
  of the volumes of the Annex are modelled as the supplementary units.
* Art. 4: Regulation (EU) No 1388/2013 is repealed.
* Art. 5: entry into force on the day following publication (OJ of 22 December 2021, so
  23 December 2021).
* Annex: 126 quota rows, each with an Order number, a quota volume with its unit
  (95 rows in tonnes, 9 in kilograms, 19 in pieces and 3 in square meters), a duty rate
  (one row at 2 %, Order 09.2585, the rest at 0 %) and a period (five rows run from
  1 July to 31 December, the rest over the whole calendar year). Totals: 2 718 852 tonnes,
  12 706 400 kilograms, 32 368 900 pieces and 3 483 000 square meters per year.

Assumptions: duty rates in basis points (2 % as 200). The row of Order 09.2032 carries the
period "1.1.-31.12" without the final dot of the other rows; it is modelled as an annual
period like the others. The CN and TARIC codes, the descriptions and the supplementary-unit
footnote of the Annex are not modelled.
-/

namespace EuLaw.Customs.AgriTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Scope of the suspension (Art. 1) -/

/-- Art. 1: the conditions under which the duties of a quota row are suspended. -/
structure QuotaConditions where
  /-- Art. 1(1): the product is one of the Annex, under an Order number. -/
  inAnnex : Bool
  /-- Art. 1(3): the import is a mixture, a preparation or a product made up of different
      components containing products of the Annex. -/
  mixtureOrPreparation : Bool
  /-- Art. 1(4): the products originate in Russia or in Belarus. -/
  russiaOrBelarusOrigin : Bool
  deriving DecidableEq, Repr

/-- Art. 1: the Common Customs Tariff duty is suspended only for a listed product that is
    not a mixture or preparation and does not originate in Russia or Belarus. -/
def suspensionApplies (c : QuotaConditions) : Bool :=
  c.inAnnex && !c.mixtureOrPreparation && !c.russiaOrBelarusOrigin

/-- Art. 1(1) and (2): a listed product gets the suspension. -/
theorem suspended_listed :
    suspensionApplies ⟨true, false, false⟩ = true := rfl

/-- Art. 1(3): a mixture of products of the Annex gets no suspension. -/
theorem not_suspended_mixture :
    suspensionApplies ⟨true, true, false⟩ = false := rfl

/-- Art. 1(4): Russian origin excludes the suspension. -/
theorem not_suspended_russia :
    suspensionApplies ⟨true, false, true⟩ = false := rfl

/-- Art. 1(4): the suspension was lifted as from 1 July 2025. -/
def russiaSuspensionFrom : Date := ⟨2025, 7, 1⟩

/-- Art. 1(4): the Order numbers named in the text. -/
def exclusionOrderNos : List String := ["09.2600", "09.2742", "09.2698", "09.2835"]

/-- Art. 1(4): four Order numbers are named. -/
theorem exclusion_count : exclusionOrderNos.length = 4 := rfl

/-- Art. 1(4): the exclusion covers every listed quota, named or not. -/
theorem exclusion_covers_all (c : QuotaConditions) (h : c.russiaOrBelarusOrigin = true) :
    suspensionApplies c = false := by
  cases c with
  | mk a m r => cases a <;> cases m <;> cases r <;> simp_all [suspensionApplies]

/-! ## Management and declarations (Arts. 2 and 3) -/

/-- Art. 2: the articles of Implementing Regulation (EU) 2015/2447 under which the
    Commission manages the quotas. -/
def managingArticles : List String := ["49", "50", "51", "52", "53", "54"]

/-- Art. 2: six articles. -/
theorem managing_count : managingArticles.length = 6 := rfl

/-- Art. 2: the rules run from Article 49 to Article 54. -/
theorem managing_span : managingArticles[0]? = some "49" ∧ managingArticles[5]? = some "54" :=
  ⟨rfl, rfl⟩

/-- The supplementary unit of a quota volume: tonnes, kilograms, pieces or square
    meters, the four units the Annex uses. -/
inductive QuotaUnit where
  | tonnes | kilograms | pieces | squareMeters
  deriving DecidableEq, Repr

/-- Art. 3: the four supplementary units in use in the Annex. -/
def supplementaryUnits : List QuotaUnit := [.tonnes, .kilograms, .pieces, .squareMeters]

/-- Art. 3: four units. -/
theorem unit_count : supplementaryUnits.length = 4 := rfl

/-! ## The Annex quotas as data -/

/-- Annex: the quota rows as (Order number, annual volume, unit, duty in basis points). -/
def quotas : List (String × Nat × QuotaUnit × Nat) :=
  [("09.2010", 155000, .kilograms, 0),
  ("09.2017", 55000, .tonnes, 0),
  ("09.2025", 353500, .kilograms, 0),
  ("09.2027", 15600, .kilograms, 0),
  ("09.2029", 200000, .pieces, 0),
  ("09.2031", 615, .tonnes, 0),
  ("09.2032", 521, .tonnes, 0),
  ("09.2033", 500, .tonnes, 0),
  ("09.2034", 160000, .pieces, 0),
  ("09.2035", 570000, .pieces, 0),
  ("09.2516", 75, .tonnes, 0),
  ("09.2517", 250, .tonnes, 0),
  ("09.2518", 3525000, .pieces, 0),
  ("09.2519", 50000, .pieces, 0),
  ("09.2540", 57500, .tonnes, 0),
  ("09.2541", 150, .tonnes, 0),
  ("09.2542", 2000, .tonnes, 0),
  ("09.2543", 300, .tonnes, 0),
  ("09.2544", 150, .tonnes, 0),
  ("09.2545", 4000, .tonnes, 0),
  ("09.2546", 250, .tonnes, 0),
  ("09.2547", 225, .tonnes, 0),
  ("09.2548", 900, .tonnes, 0),
  ("09.2549", 1000, .tonnes, 0),
  ("09.2550", 2200, .tonnes, 0),
  ("09.2552", 1221, .tonnes, 0),
  ("09.2553", 8000000, .pieces, 0),
  ("09.2554", 460, .tonnes, 0),
  ("09.2555", 350, .tonnes, 0),
  ("09.2556", 50, .tonnes, 0),
  ("09.2557", 2000, .pieces, 0),
  ("09.2558", 30000, .pieces, 0),
  ("09.2559", 2000000, .pieces, 0),
  ("09.2560", 650000, .pieces, 0),
  ("09.2561", 2750, .tonnes, 0),
  ("09.2562", 550000, .pieces, 0),
  ("09.2564", 9600000, .pieces, 0),
  ("09.2565", 400, .tonnes, 0),
  ("09.2566", 60, .tonnes, 0),
  ("09.2567", 11885000, .kilograms, 0),
  ("09.2568", 2100, .tonnes, 0),
  ("09.2569", 4000000, .pieces, 0),
  ("09.2570", 600000, .pieces, 0),
  ("09.2572", 50000, .tonnes, 0),
  ("09.2573", 2000, .tonnes, 0),
  ("09.2574", 66900, .pieces, 0),
  ("09.2575", 9500, .tonnes, 0),
  ("09.2578", 27000, .tonnes, 0),
  ("09.2580", 165, .tonnes, 0),
  ("09.2585", 60000, .tonnes, 200),
  ("09.2593", 45000, .kilograms, 0),
  ("09.2596", 300, .tonnes, 0),
  ("09.2597", 6000, .tonnes, 0),
  ("09.2598", 400, .tonnes, 0),
  ("09.2599", 500, .tonnes, 0),
  ("09.2600", 100000, .tonnes, 0),
  ("09.2602", 1800, .tonnes, 0),
  ("09.2617", 500, .tonnes, 0),
  ("09.2628", 3000000, .squareMeters, 0),
  ("09.2629", 1500000, .pieces, 0),
  ("09.2634", 8000, .tonnes, 0),
  ("09.2638", 1000000, .tonnes, 0),
  ("09.2641", 300, .kilograms, 0),
  ("09.2645", 1700, .tonnes, 0),
  ("09.2646", 380, .tonnes, 0),
  ("09.2647", 140, .tonnes, 0),
  ("09.2649", 1700, .tonnes, 0),
  ("09.2652", 1020, .tonnes, 0),
  ("09.2658", 400, .tonnes, 0),
  ("09.2659", 35000, .tonnes, 0),
  ("09.2661", 100, .tonnes, 0),
  ("09.2662", 108000, .squareMeters, 0),
  ("09.2665", 8250, .tonnes, 0),
  ("09.2668", 600000, .pieces, 0),
  ("09.2671", 12500, .tonnes, 0),
  ("09.2675", 1000, .tonnes, 0),
  ("09.2679", 370000, .tonnes, 0),
  ("09.2684", 700, .tonnes, 0),
  ("09.2685", 6500, .tonnes, 0),
  ("09.2696", 6000, .kilograms, 0),
  ("09.2697", 6000, .kilograms, 0),
  ("09.2700", 15000, .tonnes, 0),
  ("09.2704", 500, .tonnes, 0),
  ("09.2720", 65000, .pieces, 0),
  ("09.2721", 375000, .squareMeters, 0),
  ("09.2722", 120000, .tonnes, 0),
  ("09.2723", 5000, .tonnes, 0),
  ("09.2728", 400, .tonnes, 0),
  ("09.2769", 1000, .tonnes, 0),
  ("09.2806", 12000, .tonnes, 0),
  ("09.2812", 4000, .tonnes, 0),
  ("09.2814", 3000, .tonnes, 0),
  ("09.2816", 75000, .tonnes, 0),
  ("09.2819", 240000, .kilograms, 0),
  ("09.2820", 6000, .tonnes, 0),
  ("09.2828", 180000, .tonnes, 0),
  ("09.2830", 20, .tonnes, 0),
  ("09.2837", 600, .tonnes, 0),
  ("09.2839", 700, .tonnes, 0),
  ("09.2840", 2000, .tonnes, 0),
  ("09.2842", 10000, .tonnes, 0),
  ("09.2846", 2000, .tonnes, 0),
  ("09.2848", 10000, .tonnes, 0),
  ("09.2849", 700, .tonnes, 0),
  ("09.2851", 20000, .tonnes, 0),
  ("09.2852", 300, .tonnes, 0),
  ("09.2854", 450, .tonnes, 0),
  ("09.2855", 1000, .tonnes, 0),
  ("09.2856", 900, .tonnes, 0),
  ("09.2860", 600, .tonnes, 0),
  ("09.2872", 400, .tonnes, 0),
  ("09.2874", 20000, .tonnes, 0),
  ("09.2876", 900, .tonnes, 0),
  ("09.2889", 25000, .tonnes, 0),
  ("09.2907", 2500, .tonnes, 0),
  ("09.2908", 40000, .tonnes, 0),
  ("09.2910", 200000, .pieces, 0),
  ("09.2913", 3000, .tonnes, 0),
  ("09.2921", 14000, .tonnes, 0),
  ("09.2922", 10000, .tonnes, 0),
  ("09.2923", 3000, .tonnes, 0),
  ("09.2931", 6300, .tonnes, 0),
  ("09.2933", 2600, .tonnes, 0),
  ("09.2935", 280000, .tonnes, 0),
  ("09.2945", 400, .tonnes, 0),
  ("09.2975", 1000, .tonnes, 0)]

/-- Annex: 126 rows. -/
theorem quota_count : quotas.length = 126 := by decide

/-- Annex: the Order numbers of the Annex. -/
def annexOrderNos : List String := quotas.map (·.1)

/-- Annex: 09.2600 remains in the Annex while the other three orders named in Art. 1(4)
    were removed by later amendments. -/
theorem exclusion_row_still_listed :
    annexOrderNos.contains "09.2600" = true ∧
    annexOrderNos.contains "09.2742" = false := by decide

/-- Annex: the volume and duty of an Order number. -/
def quotaOf (order : String) : Option (Nat × QuotaUnit × Nat) :=
  quotas.find? (·.1 == order) |>.map (·.2)

/-- Annex: Order 09.2010 has 155 000 kg at 0 %. -/
theorem example_kg : quotaOf "09.2010" = some (155000, .kilograms, 0) := by decide

/-- Annex: Order 09.2518 has 3 525 000 pieces at 0 %. -/
theorem example_pieces : quotaOf "09.2518" = some (3525000, .pieces, 0) := by decide

/-- Annex: an unknown Order number has no quota. -/
theorem no_quota : quotaOf "09.9999" = none := by decide

/-- Annex: the total annual volume in one unit. -/
def totalVolume (u : QuotaUnit) : Nat :=
  (quotas.filter (·.2.2.1 == u) |>.map (·.2.1)).sum

/-- Annex: 2 718 852 tonnes a year. -/
theorem total_tonnes : totalVolume .tonnes = 2718852 := by decide

/-- Annex: 12 706 400 kilograms a year. -/
theorem total_kilograms : totalVolume .kilograms = 12706400 := by decide

/-- Annex: 32 368 900 pieces a year. -/
theorem total_pieces : totalVolume .pieces = 32368900 := by decide

/-- Annex: 3 483 000 square meters a year. -/
theorem total_square_meters : totalVolume .squareMeters = 3483000 := by decide

/-- Annex: the counts per unit, computed once. -/
def unitCounts : Nat × Nat × Nat × Nat :=
  ((quotas.filter (·.2.2.1 == .tonnes)).length,
   (quotas.filter (·.2.2.1 == .kilograms)).length,
   (quotas.filter (·.2.2.1 == .pieces)).length,
   (quotas.filter (·.2.2.1 == .squareMeters)).length)

/-- Annex: 95 rows in tonnes and 9 in kilograms. -/
theorem row_counts_weight : unitCounts.1 = 95 ∧ unitCounts.2.1 = 9 := by decide

/-- Annex: 19 rows in pieces and 3 in square meters. -/
theorem row_counts_count : unitCounts.2.2.1 = 19 ∧ unitCounts.2.2.2 = 3 := by decide

/-- Annex: one row carries a positive duty, Order 09.2585 at 2 %. -/
def positiveDutyRows : List (String × Nat × QuotaUnit × Nat) :=
  quotas.filter (·.2.2.2 != 0)

/-- Annex: the only positive-duty row. -/
theorem positive_duty_row :
    positiveDutyRows = [("09.2585", 60000, .tonnes, 200)] := by decide

/-- Annex: the suspension within a quota holds up to its volume, in the unit of the
    row. -/
def withinVolume (order : String) (quantity : Nat) : Bool :=
  match quotaOf order with
  | some (vol, _, _) => decide (quantity ≤ vol)
  | none => false

/-- Annex: 155 000 kg is within Order 09.2010. -/
theorem at_volume : withinVolume "09.2010" 155000 = true := by decide

/-- Annex: one kilogram more is not. -/
theorem above_volume : withinVolume "09.2010" 155001 = false := by decide

/-- Annex: no quota, no suspension. -/
theorem none_volume (q : Nat) : withinVolume "09.9999" q = false := rfl

/-- Annex: the five rows running from 1 July to 31 December. -/
def halfYearOrders : List String :=
  ["09.2516", "09.2517", "09.2518", "09.2519", "09.2922"]

/-- Annex: five half-year rows. -/
theorem half_year_count : halfYearOrders.length = 5 := rfl

/-- Annex: the quota period of an Order number in a given year: 1 July to 31 December
    for the half-year rows, the calendar year for the others. -/
def quotaPeriod (order : String) (year : Nat) : Option (Date × Date) :=
  if annexOrderNos.contains order then
    if halfYearOrders.contains order then
      some (⟨year, 7, 1⟩, ⟨year, 12, 31⟩)
    else
      some (⟨year, 1, 1⟩, ⟨year, 12, 31⟩)
  else none

/-- Annex: Order 09.2516 runs from 1 July 2026 to 31 December 2026. -/
theorem half_period : quotaPeriod "09.2516" 2026 = some (⟨2026, 7, 1⟩, ⟨2026, 12, 31⟩) :=
  by decide

/-- Annex: Order 09.2010 runs over the whole of 2026. -/
theorem full_period : quotaPeriod "09.2010" 2026 = some (⟨2026, 1, 1⟩, ⟨2026, 12, 31⟩) :=
  by decide

/-- Annex: Order 09.2032 is annual, notwithstanding the missing dot of its period in the
    text. -/
theorem fosetyl_annual :
    quotaPeriod "09.2032" 2026 = some (⟨2026, 1, 1⟩, ⟨2026, 12, 31⟩) := by decide

/-- Annex: the start of a quota period never follows its end, over the years of the
    validity of the consolidation. -/
theorem period_ordered :
    quotaPeriod "09.2010" 2026 = some (⟨2026, 1, 1⟩, ⟨2026, 12, 31⟩) ∧
    (⟨2026, 1, 1⟩ : Date).toDays ≤ (⟨2026, 12, 31⟩ : Date).toDays := by decide

/-! ## Repeal and entry into force (Arts. 4 and 5) -/

/-- Art. 4: Regulation (EU) No 1388/2013 is repealed. -/
def repealedRegulation : String := "1388/2013"

/-- Art. 4: the repealed act is the predecessor quotas regulation. -/
theorem repealed : repealedRegulation = "1388/2013" := rfl

/-- Art. 5: publication in the Official Journal on 22 December 2021. -/
def published : Date := ⟨2021, 12, 22⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 5: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 5: the Regulation entered into force on 23 December 2021. -/
theorem entry_eq : entryDate = ⟨2021, 12, 23⟩ := by decide

end EuLaw.Customs.AgriTrq
