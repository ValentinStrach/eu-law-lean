import EuLawLean.Transport.MaritimeCabotage

/-!
# Regulation (EEC) No 3577/92: concrete cases

Routes are real but the operators, ships and measures are invented; tonnages are approximate.
-/

namespace EuLaw.Transport.MaritimeCabotage.Tests

open EuLaw.Time
open EuLaw.Transport.MaritimeCabotage

/-! ## Art. 2(1): classification -/

/-- Barcelona to Palma de Mallorca, a ro-pax service. -/
def barcelonaPalma : Carriage :=
  { carriesPassengersOrGoods := true, normallyRemunerated := true, sameMemberState := true,
    origin := .mainlandPort, destination := .islandPort }

/-- Marseille to Le Havre, a coastal cargo voyage without island calls. -/
def marseilleLeHavre : Carriage := { barcelonaPalma with destination := .mainlandPort }

/-- Den Helder to a gas platform on the Dutch continental shelf. -/
def denHelderPlatform : Carriage := { barcelonaPalma with destination := .offshoreInstallation }

/-- Algeciras to Ceuta. -/
def algecirasCeuta : Carriage := { barcelonaPalma with destination := .ceutaMelilla }

/-- Towing a drilling rig on the open sea off Greece (C-251/04). -/
def rigTowage : Carriage := { barcelonaPalma with carriesPassengersOrGoods := false }

#guard classify barcelonaPalma == some .island
#guard classify marseilleLeHavre == some .mainland
#guard classify { marseilleLeHavre with callsAtIsland := true } == some .island
#guard classify denHelderPlatform == some .offshoreSupply
#guard classify algecirasCeuta == some .island
#guard classify rigTowage == none
-- A voyage between two Member States is not cabotage.
#guard classify { barcelonaPalma with sameMemberState := false } == none

/-! ## Art. 2(2) and Art. 1: beneficiaries -/

/-- A Maltese shipping company. -/
def malteseCompany : Shipowner :=
  { naturalPerson := false, establishedInMemberState := true, principalPlaceInMemberState := true,
    effectiveControlInMemberState := true }

/-- A Norwegian company controlled by Danish nationals (Art. 2(2)(c)). -/
def norwegianCompany : Shipowner :=
  { naturalPerson := false, establishedInMemberState := false,
    controlledByMemberStateNationals := true }

/-- A Danish-flag ship that meets the Danish cabotage conditions. -/
def danishShip : Ship := { flag := some .other, compliesFlagStateConditions := true }

/-- A Bahamas-flag ship. -/
def bahamasShip : Ship := { flag := none, compliesFlagStateConditions := true }

/-- A Maltese-flag ship that does not meet the Maltese cabotage conditions. -/
def nonCompliantShip : Ship := { flag := some .other, compliesFlagStateConditions := false }

#guard communityShipowner malteseCompany danishShip
#guard communityShipowner norwegianCompany danishShip
#guard !communityShipowner norwegianCompany bahamasShip
#guard beneficiary malteseCompany danishShip ⟨2026, 12, 11⟩
#guard !beneficiary malteseCompany danishShip ⟨1992, 12, 31⟩
#guard !beneficiary malteseCompany bahamasShip ⟨2026, 12, 11⟩
-- Art. 1(2): the flag-State conditions were suspended until 31 December 1996.
#guard beneficiary malteseCompany nonCompliantShip ⟨1996, 12, 31⟩
#guard !beneficiary malteseCompany nonCompliantShip ⟨1997, 1, 1⟩

/-! ## Art. 3: manning -/

/-- Piraeus to Heraklion, a 30 000 gt ferry. -/
def piraeusHeraklion : Service :=
  { kind := .island, grossTonnage := 30000, regularPassengerOrFerry := true, hostState := .greece,
    mediterranean := true, regularIslandService := true }

/-- Genoa to Cagliari, an 8 000 gt container feeder arriving from Tunisia. -/
def genoaCagliari : Service :=
  { kind := .island, cargoVessel := true, grossTonnage := 8000, adjacentInternationalVoyage := true,
    hostState := .other, mediterranean := true }

/-- A 400 gt coaster between two mainland ports. -/
def smallCoaster : Service := { kind := .mainland, grossTonnage := 400, hostState := .other }

/-- A 90 000 gt cruise liner calling at Spanish islands. -/
def cruiseLiner : Service :=
  { kind := .island, cruise := true, grossTonnage := 90000, hostState := .spain,
    mediterranean := true }

/-- A platform supply vessel. -/
def supplyVessel : Service := { kind := .offshoreSupply, grossTonnage := 3000, hostState := .other }

#guard manning piraeusHeraklion ⟨2026, 12, 11⟩ == .hostState
#guard manning genoaCagliari ⟨2026, 12, 11⟩ == .flagState
#guard manning genoaCagliari ⟨1998, 12, 31⟩ == .hostState
#guard manning { genoaCagliari with adjacentInternationalVoyage := false } ⟨2026, 12, 11⟩ == .hostState
#guard manning smallCoaster ⟨2026, 12, 11⟩ == .flagStateHostMayApply
#guard manning { smallCoaster with grossTonnage := 650 } ⟨2026, 12, 11⟩ == .flagState
#guard manning cruiseLiner ⟨2026, 12, 11⟩ == .flagState
#guard manning supplyVessel ⟨2026, 12, 11⟩ == .notAddressed

/-! ## Art. 4: public service measures -/

/-- Obligations on Balearic routes: ports, frequency and rates, open to all. -/
def balearicPSO : PublicServiceMeasure :=
  { instrument := .obligations, regularIslandService := true,
    requirements := [.portsToBeServed, .frequency, .rates] }

/-- The same obligations under a justified prior authorisation scheme (Analir, point 1). -/
def authorisedPSO : PublicServiceMeasure :=
  { balearicPSO with
    priorAuthorisation := true, realPublicServiceNeed := true,
    necessaryAndProportionate := true, objectiveCriteriaKnownInAdvance := true }

#guard lawful balearicPSO
#guard !lawful { balearicPSO with requirements := [.frequency, .other] }
#guard !lawful { balearicPSO with reservedTo := some .spain }
#guard !lawful { balearicPSO with compensation := true, compensationReservedTo := some .spain }
#guard lawful { balearicPSO with compensation := true }
#guard !lawful { balearicPSO with regularIslandService := false }
-- Analir, point 1: prior authorisation needs a real need, proportionality, known criteria.
#guard !lawful { balearicPSO with priorAuthorisation := true }
#guard lawful authorisedPSO
-- Analir, point 3: obligations and contracts on the same route.
#guard !lawful { balearicPSO with instrument := .both }
#guard lawful { balearicPSO with instrument := .both, realPublicServiceNeed := true, concurrentUseJustified := true }
-- A contract alone is not checked against the Art. 4(2) list of obligations.
#guard lawful { balearicPSO with instrument := .contracts, requirements := [.other] }

/-- A Spanish applicant meeting the conditions. -/
def spanishApplicant : Applicant :=
  { nationality := .spain, communityShipowner := true, meetsObjectiveConditions := true }

/-- An Italian applicant meeting the same conditions. -/
def italianApplicant : Applicant := { spanishApplicant with nationality := .other }

#guard admitted balearicPSO spanishApplicant && admitted balearicPSO italianApplicant
#guard !admitted { balearicPSO with reservedTo := some .spain } italianApplicant
-- Analir, point 2: a shipowner with tax debts fails the solvency condition.
#guard !admitted balearicPSO { italianApplicant with meetsObjectiveConditions := false }

/-! ## Arts. 4(3) and 6(4): existing contracts -/

/-- A contract concluded in 1990, expiring on 31 December 1999. -/
def oldContract : ExistingContract :=
  { concluded := ⟨1990, 6, 1⟩, expiry := ⟨1999, 12, 31⟩, compliant := false }

/-- A Croatian contract concluded in 2010, expiring in 2020. -/
def croatianContract : ExistingContract :=
  { concluded := ⟨2010, 3, 1⟩, expiry := ⟨2020, 3, 1⟩, compliant := false, croatian := true }

#guard mayContinue oldContract ⟨1999, 12, 31⟩
#guard !mayContinue oldContract ⟨2000, 1, 1⟩
#guard !mayContinue { oldContract with concluded := ⟨1994, 1, 1⟩ } ⟨1995, 1, 1⟩
#guard mayContinue croatianContract ⟨2016, 12, 31⟩
#guard !mayContinue croatianContract ⟨2017, 1, 1⟩
#guard !mayContinue { croatianContract with concluded := ⟨2013, 7, 1⟩ } ⟨2014, 1, 1⟩

/-! ## Art. 5: safeguard measures -/

/-- Art. 2(5): an oversupplied island market with no improvement forecast. -/
def disturbed : MarketFacts :=
  { excessSupplyLikely := true, dueToCabotage := true, threatToShipowners := true,
    forecastImprovement := false }

#guard mayRequest disturbed
#guard !mayRequest { disturbed with forecastImprovement := true }
-- Request received on Monday 5 January 2026; no holidays: 30 working days end on 16 February.
#guard decisionDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 2, 16⟩ : Date).toDays
#guard !memberStateMayApply [] ⟨2026, 1, 5⟩ ⟨2026, 2, 16⟩ false
#guard memberStateMayApply [] ⟨2026, 1, 5⟩ ⟨2026, 2, 17⟩ false
#guard !memberStateMayApply [] ⟨2026, 1, 5⟩ ⟨2026, 2, 17⟩ true
#guard durationOk .commissionExclusion 12 && !durationOk .commissionExclusion 13
#guard durationOk .emergencyProvisional 3 && !durationOk .emergencyProvisional 4
#guard latestEnd .commissionExclusion ⟨2026, 3, 1⟩ == ⟨2027, 3, 1⟩
#guard latestEnd .emergencyProvisional ⟨2026, 3, 1⟩ == ⟨2026, 6, 1⟩

/-! ## Art. 6: expired derogations -/

/-- A cruise along the Spanish Mediterranean coast. -/
def spanishCruise : Service :=
  { kind := .mainland, cruise := true, grossTonnage := 40000, hostState := .spain,
    mediterranean := true }

/-- Las Palmas to Santa Cruz de Tenerife. -/
def canaryFerry : Service :=
  { kind := .island, grossTonnage := 20000, regularPassengerOrFerry := true, hostState := .spain,
    listedArchipelago := true }

#guard exempted spanishCruise ⟨1994, 12, 31⟩
#guard !exempted spanishCruise ⟨1995, 1, 1⟩
#guard exempted canaryFerry ⟨1998, 12, 31⟩
#guard !exempted canaryFerry ⟨1999, 1, 1⟩
#guard exempted piraeusHeraklion ⟨2003, 12, 31⟩
#guard !exempted piraeusHeraklion ⟨2004, 1, 1⟩
-- North Sea services were never exempted.
#guard !exempted { smallCoaster with hostState := .other } ⟨1993, 6, 1⟩

/-- A 500 gt cruise ship between Split and Dubrovnik. -/
def dalmatianCruise : Service :=
  { kind := .mainland, cruise := true, grossTonnage := 500, hostState := .croatia,
    betweenCroatianPorts := true }

/-- A Croatian company. -/
def croatianCompany : Shipowner := { malteseCompany with croatianCompany := true }

/-- A Croatian-flag ship. -/
def croatianShip : Ship := { flag := some .croatia, compliesFlagStateConditions := true }

#guard !mayProvide malteseCompany danishShip dalmatianCruise ⟨2014, 12, 31⟩
#guard mayProvide croatianCompany croatianShip dalmatianCruise ⟨2014, 12, 31⟩
#guard mayProvide malteseCompany danishShip dalmatianCruise ⟨2015, 1, 1⟩
#guard art6_6Available ⟨2014, 12, 31⟩ && !art6_6Available ⟨2015, 1, 1⟩
-- Art. 5: an area excluded by a safeguard measure.
#guard !mayProvide malteseCompany danishShip piraeusHeraklion ⟨2026, 12, 11⟩ (excluded := true)

/-! ## Arts. 7 to 11 -/

#guard standstillBreached true ⟨1994, 1, 1⟩ && !standstillBreached true ⟨1992, 6, 1⟩
#guard art8Compliant [1, 2] [1, 2, 3] && !art8Compliant [1, 4] [1, 2, 3]
#guard art9Compliant true true && !art9Compliant false true
#guard reportDueBefore 0 == ⟨1995, 1, 1⟩ && reportDueBefore 16 == ⟨2027, 1, 1⟩
#guard entryIntoForce == ⟨1993, 1, 1⟩

end EuLaw.Transport.MaritimeCabotage.Tests
