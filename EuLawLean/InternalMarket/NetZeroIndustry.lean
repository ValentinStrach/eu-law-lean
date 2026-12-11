import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Procurement.Thresholds

/-!
# Regulation (EU) 2024/1735: Net-Zero Industry Act

Regulation (EU) 2024/1735 of the European Parliament and of the Council of 13 June 2024 on
establishing a framework of measures for strengthening Europe's net-zero technology
manufacturing ecosystem and amending Regulation (EU) 2018/1724, OJ L, 2024/1735, 28.6.2024,
ELI <http://data.europa.eu/eli/reg/2024/1735/oj>, CELEX 32024R1735.

Version used: the consolidated text 02024R1735-20250817, retrieved from CELLAR on 11 December
2026. It includes the corrigendum C1 (printed in the consolidated text as "OJ L 90111, 5.2.2025",
correcting Art. 23(11)) and Commission Delegated Regulation (EU) 2025/1463 (M1, OJ L 1463,
28.7.2025), which replaces the Annex (sub-categories, final products and specific components);
Art. 46(7) empowers the Commission to amend the Annex. CELLAR records
no amending act after M1. The implementing and delegated acts adopted under Arts. 13(2), 23(12),
25(5), 26(3), 29(2) and 33(3) were not read; only the empowerments and their dates are modelled,
and their content (the Art. 23(1) threshold, the Art. 29(2) supply shares) is a parameter.

Pending proposals were not checked against their text; none is modelled.

CELLAR links no judgment of the Court of Justice to the Regulation; none is relied on.

## Modelled

* The nineteen net-zero technologies of Art. 4(1) and the sub-categories of the Annex (as
  replaced by M1), with points (a) to (k) used by Art. 25 and (a) to (j) used by Art. 26.
* Scope (Art. 2), "primarily used" and the net-zero technology test (Art. 3(1), (10), (11)),
  energy-intensive industry decarbonisation projects (Art. 3(17)).
* Manufacturing benchmarks (Art. 5).
* Single points of contact (Art. 6(1)), the permit-granting time limits for net-zero technology
  manufacturing projects (Art. 9) and net-zero strategic projects (Art. 16), with the
  extensions of Art. 9(6) and (7), the periods not counted (Art. 9(4), (5), (9)), the
  completeness check and schedule (Art. 9(10), (11)), shorter national limits (Art. 9(13)), and
  the environmental-assessment periods of Art. 10.
* Selection criteria for net-zero strategic projects (Art. 13), application and recognition
  (Art. 14), the public-interest presumption (Arts. 15(3), 18(4)).
* The Union CO2 injection capacity objective (Art. 20) and the contributions of authorised oil
  and gas producers (Art. 23), with the reporting dates of Arts. 21 and 24.
* Public procurement (Art. 25), auctions (Art. 26), other forms of public intervention
  (Art. 28), with the transitional rules of Art. 49(3) and (4).
* Net-zero regulatory sandboxes (Art. 33) and SME priority access (Art. 34).
* Entry into force and application (Art. 49) and the review dates of Arts. 19(3), 42(3), 44(2)
  and 46(1).

Not modelled: the objectives of Art. 1, information and support duties (Arts. 7, 8, 11, 12),
the Net-zero Acceleration Valleys beyond Art. 18(4) (Arts. 17, 18), coordination of financing
(Art. 19, beyond its dates), CO2 transport infrastructure (Art. 22), pre-commercial procurement
(Art. 27), coordination of market-access initiatives (Art. 29; the Art. 29(2) supply shares are
an input of Art. 25(7)), skills and academies (Arts. 30 to 32), governance bodies (Arts. 35 to
40), national energy and climate plans (Art. 41), monitoring (Art. 42, beyond its date), the
delegation of power on Art. 23 arrangements (Art. 43), committee and confidentiality (Arts. 45,
47) and the amendment of Regulation (EU) 2018/1724 (Art. 48, modelled
in `EuLaw.Digital.SingleDigitalGateway`). The final products and components of the Annex are
not listed one by one; only its sub-categories are.

## Checked figures and rules

* Art. 2(1), (3): critical raw materials excluded; energy-intensive industry decarbonisation
  projects covered except by Arts. 5, 25, 26 and 28; Arts. 33 and 34 also cover other
  innovative technologies.
* Art. 4(1): nineteen technologies, points (a) to (s).
* Art. 5(1): at least 40 % of the Union's annual deployment needs (2030 targets); 15 % of world
  production by 2040, unless the increased capacity would be significantly higher than the 2040
  deployment needs.
* Art. 6(1): single points of contact by 30 December 2024.
* Art. 9(1), (2): 12 months below 1 GW, 18 months at 1 GW or more, 18 months when capacity is
  not measured in GW; Art. 9(6): once, at most 3 months, before expiry; Art. 9(7): 6 months,
  within 6 months of the start; Art. 9(5): at least 30 days for additional information;
  Art. 9(10): completeness within 45 days of receipt, a second request within 30 days of the
  second submission; Art. 9(11): schedule within two months of receipt.
* Art. 10(1): scoping opinion within 45 days; Art. 10(3), (4): reasoned conclusion within
  90 days, extendable by 20 days; Art. 10(5): consultation of 30 to 85 days, 90 days at most in
  the cases of Art. 6(4), second subparagraph, of Directive 2011/92/EU.
* Art. 13(1)(a)(i): import dependence of more than 50 %.
* Art. 14(3): assessment within one month of the complete application; Art. 14(4): updated
  deadline at most 30 days after the original; Art. 14(5): Commission assessment within
  20 working days.
* Art. 16(1), (2): 9 months below 1 GW, 12 months at 1 GW or more, 18 months for storage
  permits, 12 months when capacity is not measured in GW.
* Art. 20(1), (2): at least 50 million tonnes of CO2 a year by 2030; sites designed to operate
  at least five years; Art. 20(3): report by 30 June 2027 and every two years.
* Art. 21(1): storage data by 30 December 2024; Art. 21(2): yearly reports from 30 December
  2024.
* Art. 23(1): pro-rata on production from 1 January 2020 to 31 December 2023; Art. 23(2):
  entities reported by 30 September 2024; Art. 23(4): plans by 30 June 2025; Art. 23(6):
  progress reports by 30 June 2026 and yearly; Art. 23(7)(b): exemption request before the end
  of 2027; Art. 23(11): assessment by 31 December 2028; Art. 23(13): penalties by 30 June 2026.
* Art. 24(1): assessment of the CO2 market by 30 June 2027.
* Art. 25(1): points (a) to (k); Art. 25(7): more than 50 % from one third country, or an
  increase of at least 10 percentage points on average for two consecutive years reaching at
  least 40 %; at most 50 % of value from each third country; charge of at least 10 %;
  Art. 25(10): cost differences above 20 % presumed disproportionate.
* Art. 26(1): points (a) to (j); Art. 26(4): each criterion at least 5 %, combined 15 % to 30 %;
  Art. 26(5): cost differences above 15 % per auction; Art. 26(7): at least 30 % of the yearly
  volume or 6 GW a year; Art. 26(10): auctions with projects of at most 10 MW may be excluded;
  Art. 26(11): two-year computation for Member States with at most 2 auctions a year.
* Art. 28(2): additional compensation due to the resilience criterion and points (b) and (c)
  of Art. 28(4) at most 5 % of the cost, 15 % for schemes targeting energy poverty; the cap does
  not cover compensation due to point (a) (environmental sustainability).
* Art. 33(1): sandbox contact points by 30 March 2025.
* Art. 49: entry into force on the day following publication (28 June 2024, so 29 June 2024);
  application from 29 June 2024; Art. 25(1) restricted until 30 June 2026 (EUR 25 million);
  Arts. 26 and 28 from 30 December 2025.

## Assumptions

* Art. 9(6) and (7) may be combined: Art. 9(6) lists the limits of Art. 9(7) among those it may
  extend, so the longest limit is the base limit plus 6 and 3 months.
* The permit-granting clock starts at the acknowledgement of completeness (Arts. 3(19) and
  9(10)); the periods of Art. 9(10) and (11) run from receipt of the application.
* The periods excluded by Art. 9(4), (5) and (9) (and, for strategic projects, Art. 16(3)) are
  given as a number of days by which the start of the period is postponed; the months are then
  counted under Regulation 1182/71. Art. 9(5) and (9) refer only to the limits of Art. 9(1) and
  (2); for strategic projects only the step excluded by Art. 16(3) should be entered.
* Art. 49(3): the cumulative reading is supported by recital 77 (read on CELLAR in this run):
  application is deferred "for public buyers which are not central purchasing bodies and for
  contracts of a value below EUR 25 million".
* Art. 16(2) (12 months, capacity not in GW) is read as covering strategic CO2 capture and CO2
  transport projects; Art. 9 does not cover CO2 storage, capture or transport projects that are
  not strategic, so they have no time limit here.
* Art. 49(3): "contracts concluded by central purchasing bodies ... and for contracts of a value
  equal to or higher than EUR 25 million" is read cumulatively (see recital 77 below); the other
  reading (either condition) is given as `art25_1AppliesEither` and is wider.
* Art. 49(3): "until 30 June 2026" includes 30 June 2026; the date that counts is the launch of
  the procedure.
* Art. 25(7): "increased by at least 10 percentage points on average for two consecutive years"
  is read as an increase of at least 20 points over the two years.
* Arts. 25(10), 26(5): the cost difference is taken relative to the cheaper option.
* Art. 26(4): the 5 % and 15 % floors always bind; the 30 % ceiling does not bind where the
  Member State uses the higher weighting allowed by the second sentence (an input).
* Art. 26(7), (10): an undersubscribed share is removed from the volume auctioned; whether the
  Member State uses the optional exclusions is an input.
* Art. 26(1): whether a technology of points (a) to (j) is a renewable energy technology
  (Art. 3(3)) is an input.
* Art. 23(1): the pro-rata share is taken over the entities at or above the threshold, rounded
  down to the tonne; the threshold is a parameter.
* Qualitative conditions (contribution to the objectives, significant capacity, best available
  technology, risks) are Boolean inputs.
-/

namespace EuLaw.InternalMarket.NetZeroIndustry

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Net-zero technologies (Art. 4, Annex) -/

/-- The net-zero technologies of Art. 4(1), points (a) to (s), in that order. -/
inductive Technology where
  /-- Art. 4(1)(a): solar technologies. -/
  | solar
  /-- Art. 4(1)(b): onshore wind and offshore renewable technologies. -/
  | windAndOffshoreRenewable
  /-- Art. 4(1)(c): battery and energy storage technologies. -/
  | batteryAndStorage
  /-- Art. 4(1)(d): heat pumps and geothermal energy technologies. -/
  | heatPumpsAndGeothermal
  /-- Art. 4(1)(e): hydrogen technologies, including electrolysers and fuel cells. -/
  | hydrogen
  /-- Art. 4(1)(f): sustainable biogas and biomethane technologies. -/
  | biogasAndBiomethane
  /-- Art. 4(1)(g): CCS technologies. -/
  | ccs
  /-- Art. 4(1)(h): electricity grid technologies, including charging and digitalisation. -/
  | electricityGrid
  /-- Art. 4(1)(i): nuclear fission energy technologies, including the fuel cycle. -/
  | nuclearFission
  /-- Art. 4(1)(j): sustainable alternative fuels technologies. -/
  | sustainableAlternativeFuels
  /-- Art. 4(1)(k): hydropower technologies. -/
  | hydropower
  /-- Art. 4(1)(l): renewable energy technologies not covered above. -/
  | otherRenewable
  /-- Art. 4(1)(m): energy system-related energy efficiency technologies. -/
  | energyEfficiency
  /-- Art. 4(1)(n): renewable fuels of non-biological origin technologies. -/
  | rfnbo
  /-- Art. 4(1)(o): biotech climate and energy solutions. -/
  | biotech
  /-- Art. 4(1)(p): transformative industrial technologies for decarbonisation. -/
  | transformativeIndustrial
  /-- Art. 4(1)(q): CO2 transport and utilisation technologies. -/
  | co2TransportAndUtilisation
  /-- Art. 4(1)(r): wind propulsion and electric propulsion technologies for transport. -/
  | windAndElectricPropulsion
  /-- Art. 4(1)(s): nuclear technologies not covered above. -/
  | otherNuclear
  deriving DecidableEq, Repr

/-- Art. 4(1): the position of the point, (a) = 1 to (s) = 19. -/
def Technology.point : Technology → Nat
  | .solar => 1
  | .windAndOffshoreRenewable => 2
  | .batteryAndStorage => 3
  | .heatPumpsAndGeothermal => 4
  | .hydrogen => 5
  | .biogasAndBiomethane => 6
  | .ccs => 7
  | .electricityGrid => 8
  | .nuclearFission => 9
  | .sustainableAlternativeFuels => 10
  | .hydropower => 11
  | .otherRenewable => 12
  | .energyEfficiency => 13
  | .rfnbo => 14
  | .biotech => 15
  | .transformativeIndustrial => 16
  | .co2TransportAndUtilisation => 17
  | .windAndElectricPropulsion => 18
  | .otherNuclear => 19

/-- Art. 4(1): the full list. -/
def Technology.all : List Technology :=
  [.solar, .windAndOffshoreRenewable, .batteryAndStorage, .heatPumpsAndGeothermal, .hydrogen,
   .biogasAndBiomethane, .ccs, .electricityGrid, .nuclearFission, .sustainableAlternativeFuels,
   .hydropower, .otherRenewable, .energyEfficiency, .rfnbo, .biotech, .transformativeIndustrial,
   .co2TransportAndUtilisation, .windAndElectricPropulsion, .otherNuclear]

/-- Art. 25(1), (7): the technology is in Art. 4(1), points (a) to (k). -/
def Technology.inPointsAtoK (t : Technology) : Bool := t.point ≤ 11

/-- Art. 26(1): the technology is in Art. 4(1), points (a) to (j). -/
def Technology.inPointsAtoJ (t : Technology) : Bool := t.point ≤ 10

/-- Art. 4(1): nineteen technologies, each listed once. -/
theorem all_length : Technology.all.length = 19 := by decide

/-- Art. 4(1): the list is complete. -/
theorem mem_all (t : Technology) : t ∈ Technology.all := by
  cases t <;> decide

/-- Art. 4(1): points are distinct, so the numbering identifies the technology. -/
theorem point_injective {s t : Technology} (h : s.point = t.point) : s = t := by
  cases s <;> cases t <;> simp [Technology.point] at h ⊢

/-- Arts. 25 and 26: every technology within the auction rules is within the procurement rules. -/
theorem atoJ_imp_atoK (t : Technology) (h : t.inPointsAtoJ = true) : t.inPointsAtoK = true := by
  simp only [Technology.inPointsAtoJ, Technology.inPointsAtoK, decide_eq_true_eq] at h ⊢
  omega

/-- Arts. 25 and 26: hydropower (point (k)) is the only technology under Art. 25 but not under
    Art. 26. -/
theorem atoK_not_atoJ_iff (t : Technology) :
    (t.inPointsAtoK = true ∧ t.inPointsAtoJ = false) ↔ t = .hydropower := by
  cases t <;> decide

/-- The sub-categories of net-zero technologies in the Annex, as replaced by Delegated
    Regulation (EU) 2025/1463. -/
inductive SubCategory where
  /-- Annex, solar: photovoltaic technologies. -/
  | photovoltaic
  /-- Annex, solar: solar thermal electric technologies. -/
  | solarThermalElectric
  /-- Annex, solar: solar thermal technologies. -/
  | solarThermal
  /-- Annex, solar: other solar technologies. -/
  | otherSolar
  /-- Annex, wind: onshore wind technologies. -/
  | onshoreWind
  /-- Annex, wind: offshore wind technologies. -/
  | offshoreWind
  /-- Annex, wind: other offshore renewable technologies (tidal stream, wave). -/
  | otherOffshoreRenewable
  /-- Annex, storage: battery technologies. -/
  | battery
  /-- Annex, storage: electrochemical storage technologies. -/
  | electrochemicalStorage
  /-- Annex, storage: gravitational storage technologies. -/
  | gravitationalStorage
  /-- Annex, storage: thermal energy storage technologies. -/
  | thermalStorage
  /-- Annex, storage: compressed or liquefied gas energy storage technologies. -/
  | compressedGasStorage
  /-- Annex, storage: other energy storage technologies. -/
  | otherStorage
  /-- Annex: heat pump technologies. -/
  | heatPump
  /-- Annex: geothermal energy technologies. -/
  | geothermal
  /-- Annex, hydrogen: electrolysers. -/
  | electrolysers
  /-- Annex, hydrogen: hydrogen fuel cells. -/
  | fuelCells
  /-- Annex, hydrogen: other hydrogen technologies. -/
  | otherHydrogen
  /-- Annex: sustainable biogas technologies. -/
  | biogas
  /-- Annex: sustainable biomethane technologies. -/
  | biomethane
  /-- Annex, CCS: carbon capture technologies. -/
  | carbonCapture
  /-- Annex, CCS: carbon storage technologies. -/
  | carbonStorage
  /-- Annex, grid: electricity grid technologies. -/
  | gridTechnologies
  /-- Annex, grid: electric charging technologies for transport. -/
  | electricCharging
  /-- Annex, grid: technologies to digitalise the grid and other grid technologies. -/
  | gridDigitalisation
  /-- Annex: nuclear fission energy technologies. -/
  | nuclearFission
  /-- Annex: nuclear fuel cycle technologies. -/
  | nuclearFuelCycle
  /-- Annex: sustainable alternative fuels technologies. -/
  | sustainableAlternativeFuels
  /-- Annex: hydropower technologies. -/
  | hydropower
  /-- Annex, other renewable: osmotic energy technologies. -/
  | osmotic
  /-- Annex, other renewable: ambient energy technologies (other than heat pumps). -/
  | ambientEnergy
  /-- Annex, other renewable: biomass technologies. -/
  | biomass
  /-- Annex, other renewable: landfill gas technologies. -/
  | landfillGas
  /-- Annex, other renewable: sewage treatment plant gas technologies. -/
  | sewageGas
  /-- Annex, other renewable: other renewable energy technologies. -/
  | otherRenewable
  /-- Annex: energy system-related energy efficiency technologies. -/
  | energyEfficiency
  /-- Annex: heat and cold grid technologies. -/
  | heatAndColdGrid
  /-- Annex: other energy system-related energy efficiency technologies. -/
  | otherEnergyEfficiency
  /-- Annex: renewable fuels of non-biological origin technologies. -/
  | rfnbo
  /-- Annex: biotech climate and energy solutions. -/
  | biotech
  /-- Annex: transformative industrial technologies for decarbonisation. -/
  | transformativeIndustrial
  /-- Annex: CO2 transport technologies. -/
  | co2Transport
  /-- Annex: CO2 utilisation technologies. -/
  | co2Utilisation
  /-- Annex: wind propulsion technologies. -/
  | windPropulsion
  /-- Annex: electric propulsion technologies. -/
  | electricPropulsion
  /-- Annex: other nuclear technologies (such as nuclear fusion). -/
  | otherNuclear
  deriving DecidableEq, Repr

/-- Annex: the Art. 4(1) technology under which each sub-category is listed. -/
def SubCategory.technology : SubCategory → Technology
  | .photovoltaic | .solarThermalElectric | .solarThermal | .otherSolar => .solar
  | .onshoreWind | .offshoreWind | .otherOffshoreRenewable => .windAndOffshoreRenewable
  | .battery | .electrochemicalStorage | .gravitationalStorage | .thermalStorage
  | .compressedGasStorage | .otherStorage => .batteryAndStorage
  | .heatPump | .geothermal => .heatPumpsAndGeothermal
  | .electrolysers | .fuelCells | .otherHydrogen => .hydrogen
  | .biogas | .biomethane => .biogasAndBiomethane
  | .carbonCapture | .carbonStorage => .ccs
  | .gridTechnologies | .electricCharging | .gridDigitalisation => .electricityGrid
  | .nuclearFission | .nuclearFuelCycle => .nuclearFission
  | .sustainableAlternativeFuels => .sustainableAlternativeFuels
  | .hydropower => .hydropower
  | .osmotic | .ambientEnergy | .biomass | .landfillGas | .sewageGas | .otherRenewable =>
    .otherRenewable
  | .energyEfficiency | .heatAndColdGrid | .otherEnergyEfficiency => .energyEfficiency
  | .rfnbo => .rfnbo
  | .biotech => .biotech
  | .transformativeIndustrial => .transformativeIndustrial
  | .co2Transport | .co2Utilisation => .co2TransportAndUtilisation
  | .windPropulsion | .electricPropulsion => .windAndElectricPropulsion
  | .otherNuclear => .otherNuclear

/-- Art. 46(7) and the Annex: every technology of Art. 4(1) has at least one sub-category. -/
theorem every_technology_has_subcategory (t : Technology) :
    ∃ s : SubCategory, s.technology = t := by
  cases t
  all_goals first
    | exact ⟨.photovoltaic, rfl⟩ | exact ⟨.onshoreWind, rfl⟩ | exact ⟨.battery, rfl⟩
    | exact ⟨.heatPump, rfl⟩ | exact ⟨.electrolysers, rfl⟩ | exact ⟨.biogas, rfl⟩
    | exact ⟨.carbonCapture, rfl⟩ | exact ⟨.gridTechnologies, rfl⟩
    | exact ⟨.nuclearFission, rfl⟩ | exact ⟨.sustainableAlternativeFuels, rfl⟩
    | exact ⟨.hydropower, rfl⟩ | exact ⟨.osmotic, rfl⟩ | exact ⟨.energyEfficiency, rfl⟩
    | exact ⟨.rfnbo, rfl⟩ | exact ⟨.biotech, rfl⟩ | exact ⟨.transformativeIndustrial, rfl⟩
    | exact ⟨.co2Transport, rfl⟩ | exact ⟨.windPropulsion, rfl⟩ | exact ⟨.otherNuclear, rfl⟩

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 3(1): the form in which a technology is manufactured. -/
inductive ItemKind where
  /-- A final product. -/
  | finalProduct
  /-- A specific component, including processed material (Art. 3(2), (11)). -/
  | specificComponent
  /-- Specific machinery. -/
  | specificMachinery
  deriving DecidableEq, Repr

/-- An item for which net-zero technology status is in question (Art. 3(1), (10), (11)). -/
structure Item where
  /-- The Art. 4(1) technology concerned, if any. -/
  technology : Option Technology
  /-- Final product, specific component or specific machinery. -/
  kind : ItemKind
  /-- Listed in the Annex for that technology. -/
  listedInAnnex : Bool := false
  /-- Evidence of essentiality provided to the national competent authority (Art. 3(10)). -/
  evidenceProvided : Bool := false
  /-- Produced in an energy-intensive industry decarbonisation project (Art. 3(10), (17)). -/
  eiiProject : Bool := false
  /-- A critical raw material within Regulation (EU) 2024/1252 (Arts. 2(1), 3(11)). -/
  criticalRawMaterial : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(10): "primarily used". Annex listing covers final products and components; evidence
    covers final products, components and machinery; no evidence is needed for energy-intensive
    industry decarbonisation projects. -/
def Item.primarilyUsed (i : Item) : Bool :=
  match i.kind with
  | .finalProduct | .specificComponent => i.listedInAnnex || i.evidenceProvided || i.eiiProject
  | .specificMachinery => i.evidenceProvided || i.eiiProject

/-- Art. 3(1), with the exclusion of critical raw materials (Arts. 2(1), 3(11)): the item is a
    net-zero technology. Final products of a listed technology are covered as such. -/
def Item.isNetZeroTechnology (i : Item) : Bool :=
  i.technology.isSome && !i.criticalRawMaterial &&
    (i.kind == .finalProduct || i.primarilyUsed)

/-- Art. 2(1): critical raw materials are never net-zero technologies. -/
theorem crm_excluded (i : Item) (h : i.criticalRawMaterial = true) :
    i.isNetZeroTechnology = false := by
  simp [Item.isNetZeroTechnology, h]

/-- Art. 3(10): machinery needs evidence (or an energy-intensive project); the Annex does not
    list machinery. -/
theorem machinery_needs_evidence (i : Item) (hk : i.kind = .specificMachinery)
    (he : i.evidenceProvided = false) (hp : i.eiiProject = false) :
    i.isNetZeroTechnology = false := by
  simp [Item.isNetZeroTechnology, Item.primarilyUsed, hk, he, hp]

/-- Art. 3(17): the sectors of energy-intensive industry decarbonisation projects. -/
inductive Sector where
  | steel | aluminium | nonFerrousMetals | chemicals | cement | lime | glass | ceramics
  | fertilisers | pulpAndPaper
  /-- Any other sector. -/
  | other
  deriving DecidableEq, Repr

/-- An energy-intensive industry project (Art. 3(17)). -/
structure EiiProject where
  /-- The sector of the commercial facility. -/
  sector : Sector
  /-- An energy-intensive business within Art. 17(1)(a) of Directive 2003/96/EC. -/
  energyIntensiveBusiness : Bool
  /-- Part of the supply chain of a net-zero technology. -/
  partOfSupplyChain : Bool
  /-- Reduces emission rates significantly and permanently, as far as technically feasible. -/
  significantPermanentReduction : Bool
  deriving DecidableEq, Repr

/-- Art. 3(17): the project is an energy-intensive industry decarbonisation project. -/
def EiiProject.qualifies (p : EiiProject) : Bool :=
  p.sector != .other && p.energyIntensiveBusiness && p.partOfSupplyChain &&
    p.significantPermanentReduction

/-- Art. 2: what the Regulation is applied to. -/
inductive Subject where
  /-- A net-zero technology (Art. 2(1)). -/
  | netZeroTechnology
  /-- An energy-intensive industry decarbonisation project (Art. 2(3)). -/
  | eiiProject
  /-- An "other innovative technology" (Art. 3(13)) that is not a net-zero technology: only
      Arts. 33 and 34 apply (Art. 2(1)). Innovative net-zero technologies (Art. 3(12)) are
      net-zero technologies. -/
  | innovativeTechnology
  /-- A critical raw material under Regulation (EU) 2024/1252 (Art. 2(1)). -/
  | criticalRawMaterial
  deriving DecidableEq, Repr

/-- Art. 2(1), (3): whether Article `n` applies to the subject. -/
def appliesTo : Subject → Nat → Bool
  | .netZeroTechnology, _ => true
  | .eiiProject, n => !(n == 5 || n == 25 || n == 26 || n == 28)
  | .innovativeTechnology, n => n == 33 || n == 34
  | .criticalRawMaterial, _ => false

/-- Art. 2(3): energy-intensive projects are outside the benchmarks and the market-access rules
    of Arts. 5, 25, 26 and 28, and within the permit-granting rules. -/
theorem eii_exclusions :
    appliesTo .eiiProject 5 = false ∧ appliesTo .eiiProject 25 = false ∧
    appliesTo .eiiProject 26 = false ∧ appliesTo .eiiProject 28 = false ∧
    appliesTo .eiiProject 9 = true ∧ appliesTo .eiiProject 16 = true := by decide

/-- Art. 2(2): the Regulation applicable to an integrated production facility is that of its
    final product. -/
inductive IntegratedRegime where
  /-- Regulation (EU) 2024/1252 (critical raw materials). -/
  | criticalRawMaterialsAct
  /-- This Regulation. -/
  | netZeroIndustryAct
  deriving DecidableEq, Repr

/-- Art. 2(2): the final product decides. -/
def integratedFacilityRegime (finalProductIsCrm : Bool) : IntegratedRegime :=
  if finalProductIsCrm then .criticalRawMaterialsAct else .netZeroIndustryAct

/-! ## Benchmarks (Art. 5) -/

/-- Art. 5(1)(a): the benchmark, in per cent of annual deployment needs. -/
def deploymentBenchmarkPct : Nat := 40

/-- Art. 5(1)(b): the world-production share aimed at by 2040, in per cent. -/
def worldSharePct : Nat := 15

/-- Art. 5(1)(a): Union manufacturing capacity reaches at least 40 % of the Union's annual
    deployment needs (same unit for both). -/
def meetsDeploymentBenchmark (capacity needs : Nat) : Bool :=
  deploymentBenchmarkPct * needs ≤ 100 * capacity

/-- Art. 5(1)(b): the status of the 2040 world-share aim. -/
inductive WorldShareStatus where
  /-- 15 % of world production reached. -/
  | reached
  /-- Not reached: the increased Union share is still to be pursued. -/
  | toBePursued
  /-- Not pursued: the increase would be significantly higher than the 2040 deployment needs. -/
  | excepted
  deriving DecidableEq, Repr

/-- Art. 5(1)(b): the 2040 aim and its exception. -/
def worldShareStatus (unionProduction worldProduction : Nat)
    (significantlyAbove2040Needs : Bool) : WorldShareStatus :=
  if worldSharePct * worldProduction ≤ 100 * unionProduction then .reached
  else if significantlyAbove2040Needs then .excepted
  else .toBePursued

/-- Art. 5(1)(a): more capacity never loses the benchmark. -/
theorem deploymentBenchmark_mono {c₁ c₂ : Nat} (needs : Nat) (h : c₁ ≤ c₂)
    (h₁ : meetsDeploymentBenchmark c₁ needs = true) : meetsDeploymentBenchmark c₂ needs = true := by
  unfold meetsDeploymentBenchmark deploymentBenchmarkPct at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 5(1)(a): the boundary is inclusive (40 of 100 meets it, 39 does not). -/
theorem deploymentBenchmark_boundary :
    meetsDeploymentBenchmark 40 100 = true ∧ meetsDeploymentBenchmark 39 100 = false := by
  decide

/-! ## Single points of contact and permit-granting time limits (Arts. 6, 9, 10, 16) -/

/-- Art. 6(1): single points of contact are to be established or designated by this date. -/
def singlePointsOfContactBy : Date := ⟨2024, 12, 30⟩

/-- Arts. 9(1), (2) and 16(1), (2): the yearly manufacturing capacity of a project. -/
inductive Capacity where
  /-- Measured in GW; the value is given in MW (1 GW = 1 000 MW). -/
  | measuredMW (mw : Nat)
  /-- Not measured in GW. -/
  | notInGW
  deriving DecidableEq, Repr

/-- The kind of project in a permit-granting process (Arts. 3(16), 3(18), 9, 16). -/
inductive PermitProject where
  /-- A net-zero technology manufacturing project (Art. 3(16)). -/
  | manufacturing (c : Capacity)
  /-- All permits needed to operate a CO2 storage site (Art. 16(1)(c)). -/
  | storageSite
  /-- A CO2 capture project or CO2 transport infrastructure project (Art. 3(18)). -/
  | captureOrTransport
  deriving DecidableEq, Repr

/-- Arts. 9(1), (2) (ordinary) and 16(1)(a), (b), (2) (strategic): time limit in months for a
    manufacturing project. -/
def manufacturingLimit (strategic : Bool) : Capacity → Nat
  | .measuredMW mw =>
    if strategic then (if mw < 1000 then 9 else 12) else (if mw < 1000 then 12 else 18)
  | .notInGW => if strategic then 12 else 18

/-- Arts. 9 and 16: the base time limit in months, or `none` where neither article sets one. -/
def baseLimitMonths (strategic : Bool) : PermitProject → Option Nat
  | .manufacturing c => some (manufacturingLimit strategic c)
  | .storageSite => if strategic then some 18 else none
  | .captureOrTransport => if strategic then some 12 else none

/-- Extensions of the time limit (Art. 9(6), (7), applied to Art. 16 by the same paragraphs). -/
structure Extensions where
  /-- Art. 9(7): six months for exceptional risks to health and safety. -/
  healthSafety : Bool := false
  /-- Art. 9(6): exceptional extension, in months (once, at most 3). -/
  exceptionalMonths : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 9(6): the exceptional extension is at most 3 months. -/
def Extensions.valid (e : Extensions) : Bool := e.exceptionalMonths ≤ 3

/-- Art. 9(6), (7): the months added. -/
def Extensions.months (e : Extensions) : Nat :=
  (if e.healthSafety then 6 else 0) + e.exceptionalMonths

/-- Art. 9(13): a shorter national time limit replaces the Union one. -/
def withNational (base : Nat) : Option Nat → Nat
  | none => base
  | some n => min n base

/-- Arts. 9 and 16: the applicable time limit in months, after any shorter national limit
    (Art. 9(13)) and the extensions (Art. 9(6), (7)). -/
def limitMonths (strategic : Bool) (p : PermitProject) (e : Extensions)
    (national : Option Nat := none) : Option Nat :=
  (baseLimitMonths strategic p).map (fun b => withNational b national + e.months)

/-- Arts. 9(1) and 16(1): for manufacturing projects, strategic status never lengthens the time
    limit. -/
theorem strategic_le_ordinary (c : Capacity) :
    manufacturingLimit true c ≤ manufacturingLimit false c := by
  cases c with
  | measuredMW mw => by_cases h : mw < 1000 <;> simp [manufacturingLimit, h]
  | notInGW => decide

/-- Art. 16(1)(c): the comparison does not extend to storage sites: a strategic storage project
    has 18 months, more than any strategic manufacturing project. -/
theorem storage_longer_than_strategic_manufacturing (c : Capacity) :
    manufacturingLimit true c < 18 ∧ baseLimitMonths true .storageSite = some 18 := by
  cases c with
  | measuredMW mw => by_cases h : mw < 1000 <;> simp [manufacturingLimit, baseLimitMonths, h]
  | notInGW => decide

/-- Arts. 9(1) and 16(1): a larger capacity never shortens the time limit. -/
theorem manufacturingLimit_mono (s : Bool) {m₁ m₂ : Nat} (h : m₁ ≤ m₂) :
    manufacturingLimit s (.measuredMW m₁) ≤ manufacturingLimit s (.measuredMW m₂) := by
  simp only [manufacturingLimit]
  cases s <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> split <;> split <;> omega

/-- Arts. 9 and 16: no base limit exceeds 18 months. -/
theorem baseLimit_le_18 (s : Bool) (p : PermitProject) (n : Nat)
    (h : baseLimitMonths s p = some n) : n ≤ 18 := by
  cases p with
  | manufacturing c =>
    simp only [baseLimitMonths, Option.some.injEq] at h
    subst h
    cases c with
    | measuredMW mw =>
      simp only [manufacturingLimit]; cases s <;> simp only [Bool.false_eq_true, ite_true,
        ite_false] <;> split <;> omega
    | notInGW => cases s <;> decide
  | storageSite =>
    cases s <;> simp [baseLimitMonths] at h; omega
  | captureOrTransport =>
    cases s <;> simp [baseLimitMonths] at h; omega

/-- Art. 9(6), (7): valid extensions add at most 9 months. -/
theorem extensions_le_9 (e : Extensions) (h : e.valid = true) : e.months ≤ 9 := by
  simp only [Extensions.valid, decide_eq_true_eq] at h
  simp only [Extensions.months]
  split <;> omega

/-- Arts. 9 and 16: the longest possible time limit is 27 months. -/
theorem limit_le_27 (s : Bool) (p : PermitProject) (e : Extensions) (nat : Option Nat)
    (he : e.valid = true) (n : Nat) (h : limitMonths s p e nat = some n) : n ≤ 27 := by
  simp only [limitMonths] at h
  cases hb : baseLimitMonths s p with
  | none => simp [hb] at h
  | some b =>
    simp only [hb, Option.map_some, Option.some.injEq] at h
    have h1 := baseLimit_le_18 s p b hb
    have h2 := extensions_le_9 e he
    have h3 : withNational b nat ≤ b := by
      cases nat with
      | none => simp [withNational]
      | some k => simp only [withNational]; omega
    omega

/-- Art. 9(1): the 1 GW threshold, inclusive for the longer limit (999 MW: 12 months;
    1 000 MW: 18 months). -/
theorem gw_threshold :
    manufacturingLimit false (.measuredMW 999) = 12 ∧
    manufacturingLimit false (.measuredMW 1000) = 18 := by decide

/-- Arts. 9(1), (2), 16 and Reg 1182/71: the day by which the comprehensive decision is due,
    counted in `months` from the acknowledgement of completeness (Art. 9(10)), postponed by the
    `excludedDays` not counted under Art. 9(4), (5) and (9) or, for strategic projects,
    Art. 16(3). -/
def permitDeadline (hol : List Date) (start : Date) (months excludedDays : Nat) : Nat :=
  periodEnd hol (start.addDays excludedDays) (.months months)

/-- Art. 9(4), (5), (9): excluded periods never bring the deadline forward. -/
theorem permitDeadline_excluded_mono (hol : List Date) (start : Date) (m : Nat) {k₁ k₂ : Nat}
    (h : k₁ ≤ k₂) : permitDeadline hol start m k₁ ≤ permitDeadline hol start m k₂ :=
  periodEnd_mono (Date.addDays_valid start k₁) (Date.addDays_valid start k₂)
    (Date.addDays_mono start h) hol _

/-- Arts. 9 and 16: the deadline is never before the start plus the excluded days. -/
theorem start_le_permitDeadline (hol : List Date) (start : Date) (m k : Nat) :
    start.toDays + k ≤ permitDeadline hol start m k := by
  unfold permitDeadline
  have h1 := lastDay_le_periodEnd hol (start.addDays k) (.months m)
  have h2 := Date.toDays_le_addMonths (Date.addDays_valid start k) m
  have h3 : (start.addDays k).toDays = start.toDays + k := (Date.ofDays_spec _).2
  simp only [Period.lastDay] at h1
  omega

/-- Art. 9(6): the exceptional extension must be decided before the time limit expires (on or
    before its last day). -/
def exceptionalExtensionTimely (decision : Date) (expiry : Nat) : Bool :=
  decision.toDays ≤ expiry

/-- Art. 9(7): the health and safety extension must be decided within 6 months of the start of
    the permit-granting process. -/
def healthSafetyExtensionTimely (hol : List Date) (start decision : Date) : Bool :=
  decision.toDays ≤ periodEnd hol start (.months 6)

/-- Art. 9(5): the date for additional information is at least 30 days after the
    notification. -/
def additionalInfoDateValid (notification due : Date) : Bool :=
  notification.toDays + 30 ≤ due.toDays

/-- Art. 9(10): the completeness acknowledgement (or request) is due within 45 days of receipt. -/
def completenessDue (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 45)

/-- Art. 9(10): a second request for information is due within 30 days of the second
    submission. -/
def secondRequestDue (hol : List Date) (secondSubmission : Date) : Nat :=
  periodEnd hol secondSubmission (.days 30)

/-- Art. 9(11): the detailed schedule is due within two months of receipt. -/
def scheduleDue (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 2)

/-- Art. 10(1): the scoping opinion is due within 45 days of the request. -/
def scopingOpinionDue (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.days 45)

/-- Art. 10(3), (4): the reasoned conclusion is due within 90 days of receiving all necessary
    information and completing the consultations, extendable once by at most 20 days. -/
def reasonedConclusionDue (hol : List Date) (allInformation : Date) (extensionDays : Nat) :
    Nat :=
  periodEnd hol allInformation (.days (90 + min extensionDays 20))

/-- Art. 10(5): the consultation period lies between 30 and 85 days, or up to 90 days in the
    cases of Art. 6(4), second subparagraph, of Directive 2011/92/EU. -/
def consultationPeriodValid (days : Nat) (art6_4SecondSubpara : Bool) : Bool :=
  30 ≤ days && days ≤ (if art6_4SecondSubpara then 90 else 85)

/-- Art. 10(4): the extension of the reasoned-conclusion period is capped at 20 days. -/
theorem reasonedConclusion_cap (hol : List Date) (d : Date) (k : Nat) :
    reasonedConclusionDue hol d k = reasonedConclusionDue hol d (min k 20) := by
  simp only [reasonedConclusionDue]
  rw [Nat.min_eq_left (Nat.min_le_right k 20)]

/-! ## Net-zero strategic projects (Arts. 13 to 15) -/

/-- A net-zero technology manufacturing project seeking recognition (Art. 13(1)). -/
structure ManufacturingProject where
  /-- Located in the Union. -/
  inUnion : Bool := true
  /-- Contributes to the objectives of Art. 1, including the climate or energy targets. -/
  contributesToObjectives : Bool := true
  /-- Art. 13(1)(a)(i): Union dependence on third-country imports, in basis points. -/
  importDependenceBp : Nat := 0
  /-- Art. 13(1)(a)(ii): significant capacity with a substantive contribution to 2030. -/
  significantCapacity : Bool := false
  /-- Art. 13(1)(a)(iii): significant Union share of world production, crucial for resilience. -/
  significantWorldShare : Bool := false
  /-- Art. 13(1)(b): access to best available technology or first-of-a-kind products. -/
  bestAvailableOrFirstOfAKind : Bool := false
  /-- Art. 13(1)(b)(i): workforce measures. -/
  workforceMeasures : Bool := false
  /-- Art. 13(1)(b)(ii): contribution to SME competitiveness. -/
  smeCompetitiveness : Bool := false
  /-- Art. 13(1)(c): improved sustainability, performance or circularity practices. -/
  sustainabilityPractices : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(1)(a): resilience through added capacity. -/
def ManufacturingProject.criterionA (p : ManufacturingProject) : Bool :=
  decide (p.importDependenceBp > 5000) || p.significantCapacity || p.significantWorldShare

/-- Art. 13(1)(b): positive impact on the supply chain, with workforce or SME measures. -/
def ManufacturingProject.criterionB (p : ManufacturingProject) : Bool :=
  p.bestAvailableOrFirstOfAKind && (p.workforceMeasures || p.smeCompetitiveness)

/-- Art. 13(1): the selection criteria for manufacturing projects. -/
def ManufacturingProject.meetsCriteria (p : ManufacturingProject) : Bool :=
  p.inUnion && p.contributesToObjectives &&
    (p.criterionA || p.criterionB || p.sustainabilityPractices)

/-- A CO2 storage project (Art. 13(3)). -/
structure StorageProject where
  /-- Art. 13(3)(a): in the Union, its exclusive economic zones or continental shelf. -/
  inUnionWaters : Bool
  /-- Art. 13(3)(b): contributes to the Art. 20 objective. -/
  contributesToArt20 : Bool
  /-- Art. 13(3)(c): has applied for a storage permit under Directive 2009/31/EC. -/
  permitApplied : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3), first subparagraph: all three criteria are met. Related capture and transport
    projects follow the storage project (second subparagraph). -/
def StorageProject.meetsCriteria (p : StorageProject) : Bool :=
  p.inUnionWaters && p.contributesToArt20 && p.permitApplied

/-- Art. 13(4), (5): routes to recognition on written request, without formal application. -/
structure FastTrack where
  /-- Art. 13(4): in a less developed or transition region or a Just Transition Fund territory,
      eligible for cohesion funding, with the award procedure completed. -/
  cohesionRegionAwarded : Bool := false
  /-- Art. 13(5): Innovation Fund, IPCEI, European Hydrogen Valleys or Hydrogen Bank support for
      investment in manufacturing capacity, for a project in the Union contributing to Art. 1(1). -/
  unionFundedManufacturing : Bool := false
  deriving DecidableEq, Repr

/-- The outcome of a recognition request (Arts. 13 and 14). -/
inductive Recognition where
  /-- The Member State shall recognise the project. -/
  | recognise
  /-- The Member State may refuse: technology outside its energy mix (Art. 13(6)). -/
  | mayRefuse
  /-- Not a net-zero strategic project. -/
  | notStrategic
  deriving DecidableEq, Repr

/-- Arts. 13(1), (4) to (6): recognition of a manufacturing project. A written request is
    enough on a fast track (Art. 13(4), (5)); Art. 13(6) allows a qualifying project to be
    refused where its technology is outside the Member State's energy mix. -/
def recognition (p : ManufacturingProject) (f : FastTrack) (outsideEnergyMix : Bool) :
    Recognition :=
  if !(f.cohesionRegionAwarded || f.unionFundedManufacturing || p.meetsCriteria) then
    .notStrategic
  else if outsideEnergyMix then .mayRefuse
  else .recognise

/-- Art. 13(1)(a)(i): exactly 50 % import dependence is not enough; just above is. -/
theorem import_dependence_boundary :
    ({ importDependenceBp := 5000 } : ManufacturingProject).criterionA = false ∧
    ({ importDependenceBp := 5001 } : ManufacturingProject).criterionA = true := by decide

/-- Art. 13(1)(b): best available technology alone is not enough. -/
theorem criterionB_needs_measure :
    ({ bestAvailableOrFirstOfAKind := true } : ManufacturingProject).meetsCriteria = false := by
  decide

/-- Art. 13(5): a fast-track project is recognised without meeting Art. 13(1), unless the
    Member State relies on Art. 13(6). -/
theorem fastTrack_recognised (p : ManufacturingProject) :
    recognition p { unionFundedManufacturing := true } false = .recognise := by
  simp [recognition]

/-- Art. 14(3): the assessment is due within one month of the acknowledged complete
    application. -/
def recognitionDue (hol : List Date) (completeAcknowledged : Date) : Nat :=
  periodEnd hol completeAcknowledged (.months 1)

/-- Art. 14(4): an updated deadline is at most 30 days after the original one. -/
def updatedDeadlineValid (original updated : Nat) : Bool := updated ≤ original + 30

/-- Art. 14(5): the Commission assesses a rejected application within 20 working days of
    receiving it. -/
def commissionAssessmentDue (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 20

/-- Art. 14(5): the Commission's 20 working days take at least 20 calendar days. -/
theorem commissionAssessment_after (hol : List Date) (d : Date) :
    d.toDays + 20 ≤ commissionAssessmentDue hol d :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 20

/-- Art. 14(7): grounds on which recognition may be repealed, after hearing the promoter. -/
def mayRepeal (substantialChanges noLongerMeetsCriteria incorrectInformation heard : Bool) :
    Bool :=
  heard && (substantialChanges || noLongerMeetsCriteria || incorrectInformation)

/-- Arts. 15(3) and 18(4): net-zero strategic projects and manufacturing projects in a
    Net-zero Acceleration Valley are in the public interest. -/
def inPublicInterest (strategic inValley : Bool) : Bool := strategic || inValley

/-! ## CO2 injection capacity (Arts. 20 to 24) -/

/-- Art. 20(1): the Union objective, in tonnes of CO2 a year by 2030. -/
def injectionObjectiveTonnes : Nat := 50000000

/-- A geological storage site (Art. 20(1), (2)). -/
structure StorageSite where
  /-- Annual injection capacity, tonnes of CO2 per year (Art. 3(28)). -/
  capacityTonnes : Nat
  /-- Permitted under Directive 2009/31/EC. -/
  permitted : Bool := true
  /-- In the territory of the Union, its exclusive economic zones or continental shelf. -/
  inUnionWaters : Bool := true
  /-- Combined with enhanced hydrocarbon recovery. -/
  enhancedRecovery : Bool := false
  /-- Design operating life, in years. -/
  designYears : Nat := 20
  deriving DecidableEq, Repr

/-- Art. 20(1): the site counts towards the objective. -/
def StorageSite.counts (s : StorageSite) : Bool :=
  s.permitted && s.inUnionWaters && !s.enhancedRecovery

/-- Art. 20(2): the site is designed to operate for at least five years. -/
def StorageSite.designCompliant (s : StorageSite) : Bool := 5 ≤ s.designYears

/-- Art. 20(1): capacity counted towards the objective. -/
def countedCapacity : List StorageSite → Nat
  | [] => 0
  | s :: l => (if s.counts then s.capacityTonnes else 0) + countedCapacity l

/-- Art. 20(1): the objective is met. -/
def objectiveMet (sites : List StorageSite) : Bool :=
  injectionObjectiveTonnes ≤ countedCapacity sites

/-- Art. 20(1): an enhanced-hydrocarbon-recovery site never counts. -/
theorem ehr_not_counted (s : StorageSite) (h : s.enhancedRecovery = true) :
    s.counts = false := by
  simp [StorageSite.counts, h]

/-- Art. 20(1): adding a site never lowers the counted capacity. -/
theorem countedCapacity_cons (s : StorageSite) (l : List StorageSite) :
    countedCapacity l ≤ countedCapacity (s :: l) := by
  simp only [countedCapacity]
  omega

/-- Art. 20(3): the Commission's progress report for the `k`-th two-year cycle (from 2027). -/
def injectionReportDate (k : Nat) : Date := ⟨2027 + 2 * k, 6, 30⟩

/-- Art. 21(1): storage data published and Art. 21(2): first yearly report, by this date. -/
def storageDataBy : Date := ⟨2024, 12, 30⟩

/-- Art. 23(1): the reference production period, start. -/
def productionPeriodStart : Date := ⟨2020, 1, 1⟩

/-- Art. 23(1): the reference production period, end. -/
def productionPeriodEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 23(2): Member States report the entities and volumes by this date. -/
def entitiesReportedBy : Date := ⟨2024, 9, 30⟩

/-- Art. 23(4): entities submit their plans by this date. -/
def plansBy : Date := ⟨2025, 6, 30⟩

/-- Art. 23(6): the yearly progress report for year `k` (from 2026). -/
def progressReportDate (k : Nat) : Date := ⟨2026 + k, 6, 30⟩

/-- Art. 23(13): penalties are laid down by this date. -/
def penaltiesBy : Date := ⟨2026, 6, 30⟩

/-- Art. 23(11): the Commission's assessment of imbalances, and Art. 20(5) the possible 2040
    proposal, by this date. -/
def imbalanceAssessmentBy : Date := ⟨2028, 12, 31⟩

/-- Art. 24(1): the assessment of the market for captured CO2 is due by this date. -/
def co2MarketAssessmentBy : Date := ⟨2027, 6, 30⟩

/-- Art. 23(1): production counted for the pro-rata calculation (entities below the threshold
    are excluded). -/
def eligibleProduction (threshold p : Nat) : Nat := if threshold ≤ p then p else 0

/-- Art. 23(1): total production of the entities at or above the threshold. -/
def eligibleTotal (threshold : Nat) : List Nat → Nat
  | [] => 0
  | p :: l => eligibleProduction threshold p + eligibleTotal threshold l

/-- Art. 23(1): the individual contribution (tonnes a year) of an entity with production `p`,
    pro rata of the eligible total `total`, rounded down. -/
def contribution (target threshold total p : Nat) : Nat :=
  target * eligibleProduction threshold p / total

/-- Art. 23(1): the sum of the contributions of a list of entities. -/
def sumContributions (target threshold total : Nat) : List Nat → Nat
  | [] => 0
  | p :: l => contribution target threshold total p + sumContributions target threshold total l

/-- Helper for Art. 23(1): rounding down twice never exceeds rounding the sum. -/
theorem div_add_div_le (x y t : Nat) : x / t + y / t ≤ (x + y) / t := by
  rcases Nat.eq_zero_or_pos t with h | h
  · subst h; simp
  · rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    have := Nat.div_mul_le_self x t
    have := Nat.div_mul_le_self y t
    omega

/-- Helper for Art. 23(1): the contributions are bounded by the pro-rata share of the total. -/
theorem sumContributions_le (target threshold total : Nat) (ps : List Nat) :
    sumContributions target threshold total ps ≤ target * eligibleTotal threshold ps / total := by
  induction ps with
  | nil => simp [sumContributions, eligibleTotal]
  | cons p l ih =>
    simp only [sumContributions, eligibleTotal, contribution, Nat.mul_add]
    have := div_add_div_le (target * eligibleProduction threshold p)
      (target * eligibleTotal threshold l) total
    omega

/-- Art. 23(1): the individual contributions never add up to more than the target. -/
theorem contributions_le_target (target threshold : Nat) (ps : List Nat) :
    sumContributions target threshold (eligibleTotal threshold ps) ps ≤ target := by
  have h := sumContributions_le target threshold (eligibleTotal threshold ps) ps
  generalize eligibleTotal threshold ps = t at h ⊢
  rcases Nat.eq_zero_or_pos t with h0 | h0
  · subst h0; simp at h; omega
  · rw [Nat.mul_div_cancel target h0] at h; exact h

/-- Art. 23(1): an entity below the threshold contributes nothing. -/
theorem below_threshold_zero (target threshold total p : Nat) (h : p < threshold) :
    contribution target threshold total p = 0 := by
  simp [contribution, eligibleProduction, show ¬ threshold ≤ p by omega]

/-- Art. 23(1): rounding down can leave part of the target unallocated. -/
theorem contributions_rounding_gap :
    sumContributions 10 0 (eligibleTotal 0 [1, 1, 1]) [1, 1, 1] = 9 := by decide

/-- Art. 23(7): the exemption conditions: the injection capacity of permitted sites with a final
    investment decision in the Member State exceeds the contributions, and the request is made
    before the end of 2027. -/
def exemptionAvailable (capacityInMemberState sumOfContributions : Nat)
    (consistentWithPermitsAndFid : Bool) (request : Date) : Bool :=
  decide (sumOfContributions < capacityInMemberState) && consistentWithPermitsAndFid &&
    decide (request ≤ (⟨2027, 12, 31⟩ : Date))

/-- Art. 23(9): an exempted entity may trade only capacity beyond the exempted contributions. -/
def tradableCapacity (capacity exemptedContributions : Nat) : Nat :=
  capacity - exemptedContributions

/-! ## Public procurement (Art. 25) -/

/-- Art. 49(3): until this date Art. 25(1) is restricted. -/
def art25TransitionEnd : Date := ⟨2026, 6, 30⟩

/-- Art. 49(3): EUR 25 million, in cents. -/
def art25TransitionValueCents : Nat := 2500000000

/-- A public procurement procedure within Directive 2014/23/EU, 2014/24/EU or 2014/25/EU
    (Art. 3(23)) concerning a net-zero technology. -/
structure ProcurementCase where
  /-- The net-zero technology in the subject matter (or included in the works). -/
  technology : Technology
  /-- A works contract or works concession (Art. 25(1), (3)). -/
  works : Bool := false
  /-- Concluded by a central purchasing body (Art. 49(3)). -/
  centralPurchasingBody : Bool := false
  /-- Estimated value, in cents. -/
  valueCents : Nat
  /-- Launch of the procedure. -/
  launched : Date
  deriving DecidableEq, Repr

/-- Art. 25(1) with Art. 49(3): the minimum environmental sustainability requirements apply
    (cumulative reading of Art. 49(3)). -/
def art25_1Applies (p : ProcurementCase) : Bool :=
  p.technology.inPointsAtoK &&
    (decide (art25TransitionEnd < p.launched) ||
      (p.centralPurchasingBody && decide (art25TransitionValueCents ≤ p.valueCents)))

/-- Art. 49(3), the other reading: during the transition either a central purchasing body or a
    value of at least EUR 25 million is enough. -/
def art25_1AppliesEither (p : ProcurementCase) : Bool :=
  p.technology.inPointsAtoK &&
    (decide (art25TransitionEnd < p.launched) ||
      p.centralPurchasingBody || decide (art25TransitionValueCents ≤ p.valueCents))

/-- Art. 49(3): the cumulative reading is never wider than the other one. -/
theorem art25_1_cumulative_le (p : ProcurementCase) (h : art25_1Applies p = true) :
    art25_1AppliesEither p = true := by
  simp only [art25_1Applies, art25_1AppliesEither, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  rcases h with ⟨h1, h2 | ⟨h3, _⟩⟩
  · exact ⟨h1, Or.inl (Or.inl h2)⟩
  · exact ⟨h1, Or.inl (Or.inr h3)⟩

/-- Art. 25(1): hydropower (point (k)) is covered; nuclear fission (point (i)) is covered;
    wind propulsion (point (r)) is not. -/
theorem art25_scope_examples :
    Technology.hydropower.inPointsAtoK = true ∧ Technology.nuclearFission.inPointsAtoK = true ∧
    Technology.windAndElectricPropulsion.inPointsAtoK = false := by decide

/-- Art. 25(3): works contracts and concessions need at least one of a social clause, a
    cybersecurity requirement or a timely-delivery obligation. -/
def art25_3Met (socialClause cybersecurity timelyDelivery : Bool) : Bool :=
  socialClause || cybersecurity || timelyDelivery

/-- Art. 25(7): third-country supply data determined by the Commission under Art. 29(2), in
    basis points of Union supply, for the main supplying third country. -/
structure SupplyShare where
  /-- Share in the most recent year. -/
  currentBp : Nat
  /-- Share two years earlier. -/
  twoYearsEarlierBp : Nat
  deriving DecidableEq, Repr

/-- Art. 25(7), second subparagraph: the resilience conditions are triggered. -/
def resilienceTriggered (s : SupplyShare) : Bool :=
  decide (5000 < s.currentBp) ||
    (decide (4000 ≤ s.currentBp) && decide (s.twoYearsEarlierBp + 2000 ≤ s.currentBp))

/-- Art. 25(7)(a), (b): no more than 50 % of the value from any single third country. -/
def perCountryShareCompliant (sharesBp : List Nat) : Bool :=
  sharesBp.all (· ≤ 5000)

/-- Art. 25(7)(d): the minimum charge for non-observance, 10 % of the value (cents). -/
def minimumCharge (valueCents : Nat) : Nat := valueCents * 1000 / 10000

/-- Art. 25(7), (8), (11): the resilience conditions apply. The GPA rule (para. 8) and a
    decision under para. 11(b) after a failed procedure disapply them; Art. 25(9) does not. -/
def art25_7Applies (t : Technology) (s : SupplyShare) (gpaSignatoryOrigin skipAfterFailure : Bool) :
    Bool :=
  t.inPointsAtoK && resilienceTriggered s && !gpaSignatoryOrigin && !skipAfterFailure

/-- Art. 25(7), first subparagraph: a contract under a framework agreement is covered when the
    estimated value of the agreement reaches the Directive 2014/24/EU threshold (Art. 4 of that
    Directive, reused from `EuLaw.Procurement`; thresholds are in euros, values here in cents). -/
def frameworkAgreementCovered (t : EuLaw.Procurement.Thresholds)
    (p : EuLaw.Procurement.Procurement) (valueCents : Nat) : Bool :=
  t.covered p (valueCents / 100)

/-- Art. 25(10): cost differences above 20 % may be presumed disproportionate. -/
def art25CostDisproportionate (costWith costWithout : Nat) : Bool :=
  120 * costWithout < 100 * costWith

/-- Art. 25(9): exceptions to paragraphs 1 to 4 (single supplier, no suitable tenders in a
    similar procedure in the previous two years, disproportionate cost or incompatibility). -/
def art25_9Exception (singleSupplier noSuitableTendersWithinTwoYears
    disproportionateOrIncompatible : Bool) : Bool :=
  singleSupplier || noSuitableTendersWithinTwoYears || disproportionateOrIncompatible

/-- Art. 25(7): the 40 % limb requires a 20-point rise over two years: 45 % after 30 % triggers,
    45 % after 26 % does not. -/
theorem resilience_trigger_examples :
    resilienceTriggered ⟨4500, 2500⟩ = true ∧ resilienceTriggered ⟨4500, 2600⟩ = false ∧
    resilienceTriggered ⟨5001, 5001⟩ = true ∧ resilienceTriggered ⟨5000, 5000⟩ = false := by
  decide

/-- Art. 25(7): a share above 50 % always triggers, whatever the trend. -/
theorem above_half_triggers (s : SupplyShare) (h : 5000 < s.currentBp) :
    resilienceTriggered s = true := by
  simp [resilienceTriggered, h]

/-- Art. 25(8): the GPA rule disapplies Art. 25(7). -/
theorem gpa_disapplies (t : Technology) (s : SupplyShare) (b : Bool) :
    art25_7Applies t s true b = false := by
  simp [art25_7Applies]

/-! ## Auctions (Art. 26) and other public intervention (Art. 28) -/

/-- Art. 49(4): Arts. 26 and 28 apply from this date. -/
def arts26And28From : Date := ⟨2025, 12, 30⟩

/-- Art. 26(1): the auction rules apply to renewable energy technologies of Art. 4(1), points
    (a) to (j). Whether the technology is a renewable energy technology (Art. 3(3)) is an
    input. -/
def art26Applies (t : Technology) (renewableEnergyTechnology : Bool) (auction : Date) : Bool :=
  t.inPointsAtoJ && renewableEnergyTechnology && decide (arts26And28From ≤ auction)

/-- Art. 26(1), (2): the criteria built into an auction. -/
structure AuctionCriteria where
  /-- Art. 26(1)(a)(i): responsible business conduct. -/
  responsibleBusinessConduct : Bool
  /-- Art. 26(1)(a)(ii): cyber security and data security. -/
  cyberSecurity : Bool
  /-- Art. 26(1)(a)(iii): ability to deliver fully and on time. -/
  deliveryAbility : Bool
  /-- Art. 26(2), second subparagraph: the resilience contribution. -/
  resilience : Bool
  /-- Art. 26(2), fourth subparagraph, (a): environmental sustainability beyond the minimum. -/
  environmentalSustainability : Bool
  /-- Art. 26(2), fourth subparagraph, (b): innovation. -/
  innovation : Bool
  /-- Art. 26(2), fourth subparagraph, (c): energy system integration. -/
  systemIntegration : Bool
  deriving DecidableEq, Repr

/-- Art. 26(1), (2): the auction design includes the pre-qualification criteria, the resilience
    contribution and at least one other contribution. -/
def AuctionCriteria.compliant (c : AuctionCriteria) : Bool :=
  c.responsibleBusinessConduct && c.cyberSecurity && c.deliveryAbility && c.resilience &&
    (c.environmentalSustainability || c.innovation || c.systemIntegration)

/-- Art. 26(4): weights of the sustainability and resilience criteria used as award criteria
    (basis points): each at least 5 %, together at least 15 % and at most 30 %, unless the
    higher weighting allowed by the second sentence is used. -/
def weightsCompliant (weightsBp : List Nat) (higherWeightingUsed : Bool) : Bool :=
  weightsBp.all (500 ≤ ·) && decide (1500 ≤ weightsBp.sum) &&
    (decide (weightsBp.sum ≤ 3000) || higherWeightingUsed)

/-- Art. 26(5): cost differences above 15 % per auction may be presumed disproportionate. -/
def art26CostDisproportionate (costWith costWithout : Nat) : Bool :=
  115 * costWithout < 100 * costWith

/-- An auction for the deployment of renewable energy (Art. 26(7), (10)). -/
structure Auction where
  /-- Volume auctioned, in MW. -/
  volumeMW : Nat
  /-- Maximum project size, in MW. -/
  maxProjectMW : Nat
  /-- Paragraphs 1 to 5 of Art. 26 applied. -/
  criteriaApplied : Bool
  /-- Undersubscribed share, in MW (Art. 26(10)). -/
  undersubscribedMW : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 26(10): the volume counted, with the optional exclusions of small auctions and of the
    undersubscribed share of auctions applying the criteria. -/
def Auction.counted (excludeSmall : Bool) (a : Auction) : Nat :=
  if excludeSmall && decide (a.maxProjectMW ≤ 10) then 0
  else if a.criteriaApplied then a.volumeMW - a.undersubscribedMW else a.volumeMW

/-- Art. 26(7): the counted volume to which paragraphs 1 to 5 applied. -/
def Auction.covered (excludeSmall : Bool) (a : Auction) : Nat :=
  if a.criteriaApplied then a.counted excludeSmall else 0

/-- Art. 26(7): total counted volume of a year. -/
def totalVolume (excludeSmall : Bool) : List Auction → Nat
  | [] => 0
  | a :: l => a.counted excludeSmall + totalVolume excludeSmall l

/-- Art. 26(7): total volume to which the criteria applied. -/
def coveredVolume (excludeSmall : Bool) : List Auction → Nat
  | [] => 0
  | a :: l => a.covered excludeSmall + coveredVolume excludeSmall l

/-- Art. 26(7): at least 30 % of the volume, or at least 6 GW (6 000 MW), a year. -/
def volumeTest (total covered : Nat) : Bool :=
  decide (3 * total ≤ 10 * covered) || decide (6000 ≤ covered)

/-- Art. 26(7): the yearly obligation of a Member State. -/
def volumeObligationMet (excludeSmall : Bool) (auctions : List Auction) : Bool :=
  volumeTest (totalVolume excludeSmall auctions) (coveredVolume excludeSmall auctions)

/-- Art. 26(11): a Member State with at most 2 auctions a year in each of the previous 2 years
    may compute the share over 2 years. -/
def twoYearComputationAllowed (auctionsYear1 auctionsYear2 : Nat) : Bool :=
  auctionsYear1 ≤ 2 && auctionsYear2 ≤ 2

/-- Art. 26(7): more covered volume never breaks the obligation. -/
theorem volumeTest_mono (total : Nat) {c₁ c₂ : Nat} (h : c₁ ≤ c₂)
    (h₁ : volumeTest total c₁ = true) : volumeTest total c₂ = true := by
  simp only [volumeTest, Bool.or_eq_true, decide_eq_true_eq] at h₁ ⊢
  omega

/-- Art. 26(7): 6 GW is enough whatever the total volume. -/
theorem sixGW_enough (total c : Nat) (h : 6000 ≤ c) : volumeTest total c = true := by
  simp [volumeTest, h]

/-- Art. 26(7): applying the criteria to the whole volume always complies. -/
theorem all_covered_complies (t : Nat) : volumeTest t t = true := by
  simp only [volumeTest, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-- Art. 26(7): the covered volume never exceeds the total counted volume. -/
theorem covered_le_total (e : Bool) (l : List Auction) : coveredVolume e l ≤ totalVolume e l := by
  induction l with
  | nil => simp [coveredVolume, totalVolume]
  | cons a l ih =>
    simp only [coveredVolume, totalVolume, Auction.covered]
    split <;> omega

/-- Art. 26(4): weights of 5 %, 5 % and 5 % meet the floors; 4 %, 6 % and 5 % do not. -/
theorem weights_examples :
    weightsCompliant [500, 500, 500] false = true ∧
    weightsCompliant [400, 600, 500] false = false ∧
    weightsCompliant [1500, 1500, 1000] false = false ∧
    weightsCompliant [1500, 1500, 1000] true = true := by decide

/-- Art. 28(2): the cap, in cents, on additional financial compensation due to the resilience
    criterion and points (b) and (c) of Art. 28(4): 5 % of the cost, 15 % for schemes targeting
    citizens living in energy poverty. Compensation due to point (a) is not capped. -/
def maxAdditionalCompensation (costCents : Nat) (energyPoverty : Bool) : Nat :=
  costCents * (if energyPoverty then 1500 else 500) / 10000

/-- Art. 28(2): energy-poverty schemes allow at least as much compensation. -/
theorem energyPoverty_cap_ge (c : Nat) :
    maxAdditionalCompensation c false ≤ maxAdditionalCompensation c true := by
  simp only [maxAdditionalCompensation]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left c (by decide))

/-- Art. 28(4): the contribution of a product to resilience and at least one of
    sustainability, innovation and system integration. -/
def art28ContributionMet (resilience sustainability innovation systemIntegration : Bool) :
    Bool :=
  resilience && (sustainability || innovation || systemIntegration)

/-! ## Net-zero regulatory sandboxes (Arts. 33 and 34) -/

/-- Art. 33(1): contact points are to be established or designated by this date. -/
def sandboxContactPointsBy : Date := ⟨2025, 3, 30⟩

/-- Art. 33(2): a Member State shall establish a sandbox at the request of a developer of
    innovative net-zero technologies that is eligible and selected. -/
def mustEstablishSandbox (innovative eligible selected : Bool) : Bool :=
  innovative && eligible && selected

/-- Art. 33(5): the sandbox plan may be approved: it respects Union law and national essential
    requirements, and exceptional risks are met by adequate safeguards. -/
def sandboxPlanApprovable (respectsLaw exceptionalRisk adequateSafeguards : Bool) : Bool :=
  respectsLaw && (!exceptionalRisk || adequateSafeguards)

/-- Art. 33(5): testing is suspended while an identified significant risk is not mitigated. -/
def mustSuspend (significantRisk mitigated : Bool) : Bool := significantRisk && !mitigated

/-- Art. 34(1)(a): SMEs and start-ups that meet the eligibility conditions have priority. -/
def hasPriority (smeOrStartUp eligible : Bool) : Bool := smeOrStartUp && eligible

/-- Art. 33(5): an exceptional risk without safeguards blocks approval. -/
theorem exceptional_risk_blocks (r : Bool) : sandboxPlanApprovable r true false = false := by
  cases r <;> rfl

/-! ## Dates (Arts. 19, 42, 44, 46, 49) -/

/-- Art. 49(1): publication in the Official Journal, 28 June 2024. -/
def published : Date := ⟨2024, 6, 28⟩

/-- Art. 49(1): entry into force on the day following publication; Art. 49(2): application. -/
def inForce : Date := ⟨2024, 6, 29⟩

/-- Art. 49(1): the day following publication is 29 June 2024. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing) = inForce := by
  decide

/-- Art. 19(3): the Platform's financing recommendations for cycle `k`, every two years. -/
def financingRecommendationDate (k : Nat) : Date := ⟨2024 + 2 * k, 9, 30⟩

/-- Art. 42(3): Member State monitoring reports for cycle `k`, every three years. -/
def monitoringReportDate (k : Nat) : Date := ⟨2027 + 3 * k, 3, 15⟩

/-- Art. 44(2): the delegation of power runs for five years from 29 June 2024 (tacitly
    extended); counted under Reg 1182/71 Art. 3(2)(c), the period ends on 29 June 2029. -/
def delegationEnd : Date := ⟨2029, 6, 29⟩

/-- Art. 46(1): the Commission's evaluation for cycle `k`, every three years. -/
def evaluationDate (k : Nat) : Date := ⟨2028 + 3 * k, 6, 30⟩

/-- Art. 13(2): the implementing act with guidelines on the strategic project criteria is due
    by this date. -/
def strategicGuidelinesBy : Date := ⟨2025, 3, 1⟩

/-- Arts. 25(5), 26(3), 46(7): due date of the implementing acts on procurement and auctions and
    of the delegated act on the Annex. -/
def implementingActsBy : Date := ⟨2025, 3, 30⟩

/-- Art. 49 and the dates of the Regulation: the main deadlines follow entry into force in this
    order. -/
theorem dates_ordered :
    inForce < entitiesReportedBy ∧ entitiesReportedBy < singlePointsOfContactBy ∧
    singlePointsOfContactBy < strategicGuidelinesBy ∧
    strategicGuidelinesBy < sandboxContactPointsBy ∧ sandboxContactPointsBy < plansBy ∧
    plansBy < arts26And28From ∧ arts26And28From < art25TransitionEnd ∧
    art25TransitionEnd < injectionReportDate 0 ∧ injectionReportDate 0 < evaluationDate 0 := by
  decide

end EuLaw.InternalMarket.NetZeroIndustry
