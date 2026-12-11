import EuLawLean.Transport.ShipPollution

/-!
# Directive 2005/35/EC: concrete cases

Ships, places and findings are invented illustrations.
-/

namespace EuLaw.Transport.ShipPollutionTests

open EuLaw.Time EuLaw.Transport.ShipPollution

/-! ## Art. 3(1): zones -/

/-- Art. 3(1)(a): the port of Rotterdam, Marpol applicable. -/
def rotterdam : Location := { zone := .internalWaters }
/-- Art. 3(1)(b): the Italian territorial sea. -/
def italianTS : Location := { zone := .territorialSea }
/-- Art. 3(1)(b): the territorial sea of a third State (Tunisia). -/
def tunisianTS : Location := { zone := .territorialSea, ofMemberState := false }
/-- Art. 3(1)(d): the Finnish EEZ in the Gulf of Finland. -/
def finnishEEZ : Location := { zone := .eez }
/-- Art. 3(1)(c): a strait over which no Member State exercises jurisdiction. -/
def foreignStrait : Location := { zone := .strait, memberStateJurisdiction := false }
/-- Art. 3(1)(e): the high seas of the North Atlantic. -/
def atlantic : Location := { zone := .highSeas, ofMemberState := false }

#guard rotterdam.covered
#guard italianTS.covered
#guard !tunisianTS.covered
#guard finnishEEZ.covered
#guard !foreignStrait.covered
#guard atlantic.covered
#guard !({ zone := .internalWaters, marpolRegimeApplicable := false } : Location).covered

/-! ## Art. 3(2): ships -/

/-- A Panama-flagged tanker. -/
def tanker : Ship := { flag := .thirdState }
/-- A frigate of a Member State navy. -/
def frigate : Ship := { kind := .warship }
/-- A fleet replenishment tanker. -/
def replenisher : Ship := { kind := .navalAuxiliary }
/-- A State-owned research vessel on government non-commercial service. -/
def researchVessel : Ship := { kind := .stateShip, onlyGovernmentNonCommercial := true }
/-- A State-owned ferry in commercial service. -/
def stateFerry : Ship := { kind := .stateShip }
/-- An inland barge that does not go to sea. -/
def barge : Ship := { seagoing := false }

#guard frigate.excluded && replenisher.excluded && researchVessel.excluded
#guard !stateFerry.excluded && !tanker.excluded

/-! ## Arts. 3 and 4: discharges -/

/-- Art. 4(1)(a): oily bilge water discharged in the Finnish EEZ, no Marpol condition met. -/
def oilSpill : Discharge := { substance := .oil, location := finnishEEZ, ship := tanker }
/-- The same discharge from a frigate. -/
def frigateSpill : Discharge := { oilSpill with ship := frigate }
/-- The same discharge meeting Annex I Regulation 15 (15 ppm, en route). -/
def reg15Discharge : Discharge := { oilSpill with satisfiedRegs := [⟨1, "15"⟩] }
/-- Oil discharged citing an Annex II regulation: no exception for oil. -/
def wrongAnnex : Discharge := { oilSpill with satisfiedRegs := [⟨2, "13"⟩] }
/-- Garbage discharged in Arctic waters meeting Annex V Regulation 4.1 but not the Polar Code. -/
def arcticGarbage : Discharge :=
  { substance := .garbage, location := atlantic, ship := tanker, satisfiedRegs := [⟨5, "4.1"⟩],
    inPolarWaters := true }
/-- The same, also meeting section 5.2 of part II-A of the Polar Code. -/
def arcticGarbageOk : Discharge := { arcticGarbage with polarCodeMet := true }
/-- Packaged harmful substances jettisoned in polar waters under Annex III Regulation 8.1: no
    Polar Code section is cited in Art. 4(1)(c). -/
def arcticPackaged : Discharge :=
  { substance := .packagedHarmful, location := atlantic, satisfiedRegs := [⟨3, "8.1"⟩],
    inPolarWaters := true }
/-- EGCS washwater discharged in port without meeting Annex VI conditions. -/
def scrubberWash : Discharge := { substance := .egcsResidue, location := rotterdam }
/-- Sewage from a State ferry in commercial service in the Italian territorial sea. -/
def ferrySewage : Discharge := { substance := .sewage, location := italianTS, ship := stateFerry }
/-- Sewage from the research vessel: excluded. -/
def researchSewage : Discharge := { ferrySewage with ship := researchVessel }
/-- Oil discharged in the Tunisian territorial sea: outside the areas. -/
def tunisianSpill : Discharge := { oilSpill with location := tunisianTS }
/-- Oil discharged by an inland barge: not a ship within Art. 2(5). -/
def bargeSpill : Discharge := { oilSpill with ship := barge }

#guard oilSpill.inScope && oilSpill.infringement
#guard !frigateSpill.inScope && !frigateSpill.infringement
#guard reg15Discharge.inScope && !reg15Discharge.infringement
#guard wrongAnnex.infringement
#guard arcticGarbage.infringement
#guard !arcticGarbageOk.infringement
#guard !arcticPackaged.infringement
#guard scrubberWash.infringement
#guard ferrySewage.infringement
#guard !researchSewage.infringement
#guard !tunisianSpill.infringement
#guard !bargeSpill.infringement
-- Art. 3(2) and Art. 9: an EU-flagged tanker is treated the same.
#guard ({ oilSpill with ship := { tanker with flag := .memberState } } : Discharge).infringement

-- Non-vacuity of the Art. 4(1) theorems.
example : oilSpill.infringement = true := by decide
example : reg15Discharge.exceptionMet = true := by decide
-- Counterexample: meeting an Annex II condition does not excuse an oil discharge.
example : wrongAnnex.exceptionMet = false := by decide

/-! ## Art. 4(2): liability -/

#guard Person.company.liable && Person.naturalPerson.liable
#guard !Person.state.liable && !Person.internationalOrganisation.liable

/-! ## Art. 6 and Art. 16(2): port State -/

/-- A coastal Member State (Spain). -/
def spain : MemberStateProfile := {}
/-- A landlocked Member State (Austria). -/
def austria : MemberStateProfile := { directSeaAccess := false, seaports := false }

/-- Art. 6, Annex I point 1: oil record book irregularities on a ship in Algeciras. -/
def algeciras : PortCase :=
  { voluntarilyInPortOrTerminal := true, suspicion := true, suspectedLocation := finnishEEZ,
    factsIndicateInfringement := true }
/-- The same ship brought into port in distress, not voluntarily. -/
def distress : PortCase := { algeciras with voluntarilyInPortOrTerminal := false }
/-- An inspection that reveals nothing. -/
def clean : PortCase := { algeciras with factsIndicateInfringement := false }

#guard portActions spain algeciras == [.inspect, .applyDirective, .informFlagState]
#guard portActions spain clean == [.inspect]
#guard portActions spain distress == []
#guard portActions austria algeciras == []

/-! ## Art. 7: coastal State -/

#guard art7_1 finnishEEZ .otherMemberState == some .cooperateWithNextPortMemberState
#guard art7_1 finnishEEZ .thirdState == some .informAndRequestThirdState
#guard art7_1 finnishEEZ .informedMemberState == none
#guard art7_1 rotterdam .thirdState == none

/-- Art. 7(2), modelled on C-15/17: oil spill in the Finnish EEZ, ship detained when again passing
    through the EEZ. -/
def bosphorus : CoastalCase :=
  { shipNavigatingIn := .eez, infringementIn := .eez, infringement := true,
    clearObjectiveEvidence := true, majorDamageOrThreat := true }
/-- The same infringement committed on the high seas. -/
def highSeasCase : CoastalCase := { bosphorus with infringementIn := .highSeas }
/-- The same without a threat of major damage. -/
def minorCase : CoastalCase := { bosphorus with majorDamageOrThreat := false }

#guard art7_2Proceedings spain bosphorus
#guard !art7_2Proceedings spain highSeasCase
#guard !art7_2Proceedings spain minorCase
#guard !art7_2Proceedings austria bosphorus
#guard art7Actions spain finnishEEZ .thirdState bosphorus ==
  [.informAndRequestThirdState, .instituteProceedings, .informFlagState]
-- Art. 7(3), Assumption 8: no Art. 7 duty for a discharge in a third State's territorial sea.
#guard art7Actions spain tunisianTS .thirdState bosphorus == []
-- Art. 16(2) does not exempt from Art. 7(1).
#guard art7Actions austria finnishEEZ .otherMemberState bosphorus ==
  [.cooperateWithNextPortMemberState, .informFlagState]

/-! ## Art. 8 and Art. 8d: penalties -/

/-- A national system with administrative fines on the company. -/
def goodSystem : PenaltySystem := { finesOnCompany := true, effectiveProportionateDissuasive := true }
/-- A system fining only the master. -/
def masterOnly : PenaltySystem := { goodSystem with finesOnCompany := false }
/-- Art. 8(3): a system without administrative penalties using the court route. -/
def courtSystem : PenaltySystem :=
  { goodSystem with
    hasAdministrativePenalties := false
    administrativePenalties := false
    courtRoute := true }
/-- A system ignoring previous infringements. -/
def noRecidivism : PenaltySystem :=
  { goodSystem with circumstances := art8dCircumstances.filter (fun c => c != .previousInfringements) }

#guard goodSystem.compliant
#guard !masterOnly.compliant
#guard courtSystem.compliant
#guard !noRecidivism.compliant
#guard criminal2009ProvisionsApply false && !criminal2009ProvisionsApply true

/-! ## Art. 10(1)(d): CleanSeaNet target -/

#guard verificationTargetReached 200 50
#guard !verificationTargetReached 200 49

/-! ## Dates -/

#guard entryIntoForceDate == ⟨2005, 10, 1⟩
#guard amend2024InForce == ⟨2025, 1, 5⟩
#guard penaltyReportDeadline 2028 == ⟨2029, 6, 30⟩

end EuLaw.Transport.ShipPollutionTests
