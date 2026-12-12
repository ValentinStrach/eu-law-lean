import EuLawLean.Climate.ShippingMRV

/-!
# Tests for Regulation (EU) 2015/757 (shipping MRV)

Thresholds, dates and emission factors are those of the Regulation (consolidated version
02015R0757-20250101). Ships, voyages, fuel quantities, global warming potentials and holiday
lists are illustrative, not data on real ships or the values of Delegated Regulation 2020/1044.
-/

namespace EuLaw.Climate.ShippingMRVTests

open EuLaw.Time
open EuLaw.Climate.ShippingMRV

-- Art. 26 and Art. 23(2): dates.
#guard inForce == ⟨2015, 7, 1⟩
#guard Institutions.OfficialJournal.entryIntoForce amend2023Published none == ⟨2023, 6, 5⟩

-- Art. 2(1): 5 000 GT and above (inclusive), commercial transport of cargo or passengers.
def bulker : Vessel := { gt := 5000 }
def smallBulker : Vessel := { gt := 4999 }
def coaster : Vessel := { gt := 2500, category := .generalCargo }
def tinyCoaster : Vessel := { gt := 399, category := .generalCargo }
def supplyShip : Vessel := { gt := 1200, category := .offshore }
def bigSupplyShip : Vessel := { gt := 8000, category := .offshore }
def frigate : Vessel := { gt := 6000, exclusion := .warship }
def trawler : Vessel := { gt := 7000, exclusion := .fishCatchingOrProcessing }
#guard covered bulker 2018 .cargo == true
#guard covered bulker 2018 .passengers == true
#guard covered bulker 2018 .noCommercialTransport == false
#guard covered smallBulker 2026 .cargo == false

-- Art. 2(1a): general cargo ships of 400 to 4 999 GT, from 1 January 2025, cargo only.
#guard covered coaster 2024 .cargo == false
#guard covered coaster 2025 .cargo == true
#guard covered coaster 2025 .passengers == false
#guard covered tinyCoaster 2025 .cargo == false

-- Art. 2(1a), (1b): offshore ships of 400 GT and above, from 2025, all voyages.
#guard covered supplyShip 2024 .noCommercialTransport == false
#guard covered supplyShip 2025 .noCommercialTransport == true
#guard covered bigSupplyShip 2024 .noCommercialTransport == false
#guard covered bigSupplyShip 2025 .noCommercialTransport == true

-- Art. 2(2): exclusions.
#guard covered frigate 2025 .cargo == false
#guard covered trawler 2025 .cargo == false

-- Art. 2(1c): CH4 and N2O from 2024.
#guard gasCovered .co2 2018 == true
#guard gasCovered .ch4 2023 == false
#guard gasCovered .n2o 2024 == true

-- Annex I, Part A: 100 t of HFO emit 311.4 t CO2, 5 kg CH4 and 18 kg N2O.
def hfo100 : List FuelUse := [{ fuel := .hfo, tonnes := 100 }]
#guard co2Grams hfo100 == 311400000
#guard ch4Grams hfo100 0 == 5000
#guard n2oGrams hfo100 == 18000
-- Illustrative GWPs (inputs, not read from Delegated Regulation 2020/1044).
def gwp : Gwp := { ch4 := 28, n2o := 265 }
#guard co2eGrams gwp 2023 hfo100 0 == 311400000
#guard co2eGrams gwp 2024 hfo100 0 == 311400000 + 28 * 5000 + 265 * 18000

-- Annex I, Part A, point 2: LNG slip. 100 t of LNG in a medium-speed Otto engine slip 3.1 t.
def lng100 : List FuelUse := [{ fuel := .lng, tonnes := 100 }]
#guard slippedFuel 100 .ottoMedium == 3100000
#guard co2Grams lng100 == 275000000
-- Counterexample to "LNG always emits less": with slip counted as CH4, LNG exceeds HFO in CO2e.
#guard co2eGrams gwp 2024 lng100 (slippedFuel 100 .ottoMedium) > co2eGrams gwp 2024 hfo100 0
#guard co2eGrams gwp 2024 lng100 (slippedFuel 100 .dieselSlow) < co2eGrams gwp 2024 hfo100 0

-- Annex I, Part B: method A needs BDN on board.
#guard methodAllowed .a false == false
#guard methodAllowed .c false == true
#guard Method.d.calculation == false

-- Art. 6(1), (2): monitoring plan to the verifier.
#guard planToVerifierDeadline [] ⟨2016, 1, 1⟩ ⟨2016, 3, 1⟩ == ⟨2017, 8, 31⟩
-- A ship first in scope on 10 March 2025, first call that day: two months, 10 May 2025 is a
-- Saturday, so Monday 12 May 2025 (Reg 1182/71, Art. 3(4)).
#guard planToVerifierDeadline [] ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ == ⟨2025, 5, 12⟩
-- Art. 6(6), (7): to the administering authority.
#guard planToAuthorityDeadline [] ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ == ⟨2024, 4, 1⟩
#guard planToAuthorityDeadline [] ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ == ⟨2025, 6, 10⟩
-- Art. 6(8): approval.
#guard approvalDeadline [] ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ == ⟨2025, 6, 6⟩
#guard approvalDeadline [] ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ == ⟨2025, 7, 10⟩

-- Art. 6(3): a plan without a revision record sheet is incomplete.
#guard planComplete requiredElements == true
#guard planComplete (requiredElements.filter (· != .revisionRecord)) == false
#guard requiredElements.length == 10

-- Art. 7(4), (5).
#guard verifierAssesses .changeOfCompany == false
#guard authorityApproves .changeOfCompany == true
#guard verifierAssesses .incorrectData == true
#guard authorityApproves .nonConformity == false

-- Art. 9(2): more than 300 voyages, all touching a Member State port.
#guard perVoyageExempt true 300 == false
#guard perVoyageExempt true 301 == true
#guard perVoyageExempt false 1000 == false

-- Art. 10 and Annex II, Part B: a ro-pax ship's year (illustrative).
def v1 : Voyage := { leg := .intraEU, fuelTonnes := 40, co2e := 125, distance := 300, hoursAtSea := 20, cargo := 5000 }
def v2 : Voyage := { leg := .outbound, fuelTonnes := 60, co2e := 190, distance := 500, hoursAtSea := 30, cargo := 4000 }
def v3 : Voyage := { leg := .inbound, fuelTonnes := 50, co2e := 160, distance := 450, hoursAtSea := 28, cargo := 3000 }
def year1 : AnnualData := { voyages := [v1, v2, v3], inPort := 25, atBerth := 20, inPortFuel := 8 }
#guard year1.legEmissions .intraEU == 125
#guard year1.legEmissions .outbound == 190
#guard year1.total == 500
#guard year1.fuel == 158
#guard year1.distance == 1250
#guard year1.hoursAtSea == 78
#guard v1.transportWork == 1500000
#guard year1.transportWork == 1500000 + 2000000 + 1350000
-- Fuel per distance: 158 000 kg / 1 250 nm = 126 kg per nm (rounded down).
#guard year1.fuelPerDistance == 126
#guard year1.emissionsPerDistance == 400
#guard ({ voyages := [] } : AnnualData).fuelPerDistance == 0

-- Annex II, Part C with Directive 2003/87/EC (via EuLaw.Climate.Compliance): intra 125 t at
-- 100 %, outbound and inbound 350 t at 50 %, in port 25 t at 100 %: 325 t in scope.
#guard year1.etsEmissions 0 false 2026 == 325
-- 2024: 40 % phase-in, 2025: 70 %.
#guard year1.etsEmissions 0 false 2024 == 130
#guard year1.etsEmissions 0 false 2025 == 227
-- Ice class until 2030: minus 5 %.
#guard year1.etsEmissions 0 true 2026 == 308
#guard year1.etsEmissions 0 true 2031 == 325
-- Art. 12(3-b) outermost-region voyages: 100 t of the intra-EU emissions excluded until 2030.
#guard year1.etsEmissions 100 false 2026 == 225
#guard year1.etsEmissions 100 false 2031 == 325
-- Directive 2003/87/EC Art. 12(3-b), Maritime GD1 section 2.3.3: Lisbon, Funchal
-- (Madeira), Porto. Both 50 t legs qualify. The 1 t in Lisbon, 3 t in Funchal and
-- 2 t in Porto can all be related to a qualifying voyage. Only 4 t of the 6 t
-- were at berth; the rest arose from related movements within port.
private def portugalMainland : EtsPort := .member .PT false
private def madeira : EtsPort := .member .PT true
private def lisbon : PortActivity := {port := portugalMainland, tonnes := 1, outgoingTo := some madeira}
private def funchal : PortActivity :=
  {port := madeira, tonnes := 3, incomingFrom := some portugalMainland, outgoingTo := some portugalMainland}
private def porto : PortActivity := {port := portugalMainland, tonnes := 2, incomingFrom := some madeira}
private def madeiraItinerary : AnnualData :=
  {voyages := [{v1 with co2e := 50}, {v1 with co2e := 50}], inPort := 6, atBerth := 4,
   portActivities := [lisbon, funchal, porto]}
#guard funchal.outermostRelatedTonnes == 3
#guard madeiraItinerary.total == 106
#guard madeiraItinerary.etsEmissions 100 false 2026 == 0
#guard madeiraItinerary.etsEmissions 100 false 2030 == 0
#guard madeiraItinerary.etsEmissions 100 false 2031 == 106
#guard companyAggregate [madeiraItinerary.toEts 100 false] 2026 == 0
-- A separate 4 t stop in Lisbon linked only to Spain and a third country still counts.
private def unrelatedLisbon : PortActivity :=
  {port := portugalMainland, tonnes := 4, incomingFrom := some (.member .ES false), outgoingTo := some .other}
private def mixedItinerary : AnnualData :=
  {madeiraItinerary with inPort := 10, portActivities := [lisbon, funchal, porto, unrelatedLisbon]}
#guard mixedItinerary.etsEmissions 100 false 2026 == 4
-- A mainland French call linked to Réunion qualifies. A voyage from the Canaries to
-- Madeira fails the same-State condition, even though both endpoints are outermost.
#guard (EtsPort.member .FR false).outermostVoyageTo (.member .FR true)
#guard (EtsPort.member .PT true).outermostVoyageTo (.member .PT true)
#guard !(EtsPort.member .ES true).outermostVoyageTo madeira
#guard !(EtsPort.other.outermostVoyageTo madeira)
-- A voyage can contribute no emissions to this reporting year while the associated
-- port activity does. Cap that attribution against this year's in-port amount only.
#guard ({voyages := [], inPort := 2, portActivities := [porto]} : AnnualData).etsEmissions 0 false 2030 == 0
#guard (year1.toEts 0 false).outermostRelatedInPort == 0
#guard ({year1 with inPort := 2, portActivities := [funchal]}).etsEmissions 0 false 2026 == 300
-- Art. 11a: company aggregate equals the surrender obligation.
#guard companyAggregate [year1.toEts 0 false, year1.toEts 0 true] 2026 ==
  Compliance.shippingObligation [year1.toEts 0 false, year1.toEts 0 true] 2026

-- Art. 11(1), 11a: reporting deadlines.
#guard reportDeadline 2018 == ⟨2019, 4, 30⟩
#guard reportDeadline 2023 == ⟨2024, 4, 30⟩
#guard reportDeadline 2024 == ⟨2025, 3, 31⟩
#guard earlierDateAllowed 2025 ⟨2026, 2, 28⟩ == true
#guard earlierDateAllowed 2025 ⟨2026, 2, 27⟩ == false
#guard earlierDateAllowed 2022 ⟨2023, 3, 15⟩ == false
#guard aggregateDeadline 2023 == none
#guard aggregateDeadline 2024 == some ⟨2025, 3, 31⟩
-- Art. 11(2): change of company completed 15 September 2025: three months, 15 December 2025.
#guard changeOfCompanyDeadline [] ⟨2025, 9, 15⟩ == ⟨2025, 12, 15⟩

-- Arts. 13, 17, 18, 21.
#guard docIssued (verdict false) == true
#guard docIssued (verdict true) == false
#guard docExpiry 2025 == ⟨2027, 6, 30⟩
#guard docExpiry 2027 == ⟨2029, 6, 30⟩
#guard carryDeadline 2025 == ⟨2026, 6, 30⟩
#guard publicationDeadline 2026 == ⟨2026, 6, 30⟩

-- Art. 20(3), (5).
#guard expulsionPossible 2 true true == true
#guard expulsionPossible 1 true true == false
#guard expulsionPossible 3 false true == false
#guard refusesEntry true .NL (some .MT) == true
#guard refusesEntry true .MT (some .MT) == false
#guard flagDetains true .MT (some .MT) == true
#guard refusesEntry true .FR none == true
#guard orderInForce true true == false
#guard derogationAvailable true true false == true
#guard derogationAvailable true true true == false

-- Art. 23(2), (5).
#guard Delegation.added2023.firstPeriodEnd == ⟨2028, 6, 5⟩
#guard objectionEnd [] ⟨2023, 7, 3⟩ true true == ⟨2023, 9, 4⟩
#guard objectionEnd [] ⟨2024, 3, 4⟩ true false == ⟨2024, 7, 4⟩

end EuLaw.Climate.ShippingMRVTests
