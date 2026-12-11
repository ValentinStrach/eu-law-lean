import EuLawLean.Programmes.ISFBorders

/-!
# Internal Security Fund, borders and visa: tests

Worked cases for `ISFBorders.lean` (Regulation (EU) No 515/2014, consolidated version
`02014R0515-20200328`). Amounts are in euro cents, rates in basis points. Annex I amounts are
those of the Regulation; border lengths, traffic figures, claims and projects are illustrative.
-/

namespace EuLaw.Programmes.ISFBorders.Tests

open EuLaw.Time EuLaw.Programmes.ISFBorders

/-! ## Dates and status (Arts. 1, 20 to 23; Regulation 2021/1148, Arts. 33 and 34) -/

#guard entryIntoForce == ⟨2014, 5, 21⟩
#guard inPeriod ⟨2014, 1, 1⟩
#guard inPeriod ⟨2020, 12, 31⟩
#guard !inPeriod ⟨2021, 1, 1⟩
#guard !inPeriod ⟨2013, 12, 31⟩
#guard regimeForProgramming ⟨2017, 6, 1⟩ == some .isf515
#guard regimeForProgramming ⟨2026, 12, 11⟩ == some .bmvi
#guard regimeForProgramming ⟨2013, 6, 1⟩ == none
-- An action initiated under Regulation 515/2014 stays under it until closure, even in 2023.
#guard regimeForAction true == .isf515
#guard regimeForAction false == .bmvi
#guard repeal574Date == ⟨2014, 1, 1⟩
#guard reviewDue == ⟨2020, 6, 30⟩

/-! ## Phased projects (Regulation 2021/1148, Art. 33(4)) -/

-- A EUR 6 million border surveillance system started in 2019 and split into two phases.
def surveillance : PhasedProject := ⟨true, eur 6000000, true, true, true, true⟩
#guard surveillance.mayContinue
-- The same project selected under direct management cannot use Art. 33(4).
def directProject : PhasedProject := { surveillance with sharedManagement := false }
#guard !directProject.mayContinue
-- A project of exactly EUR 2 500 000 does not exceed the threshold.
def smallProject : PhasedProject := { surveillance with totalCost := eur 2500000 }
#guard !smallProject.mayContinue

/-! ## Closure (Regulation 514/2014 as amended by Regulation 2022/585) -/

#guard expenditureEligible ⟨2020, 3, 1⟩ ⟨2024, 6, 30⟩
#guard !expenditureEligible ⟨2020, 3, 1⟩ ⟨2024, 7, 1⟩
#guard !expenditureEligible ⟨2013, 12, 31⟩ ⟨2014, 2, 1⟩
#guard closureDocumentsDue == ⟨2024, 12, 31⟩
#guard commissionExPostDue == ⟨2025, 6, 30⟩

/-! ## Definitions (Art. 2) -/

#guard temporaryExternalBorder .full .boundPending
#guard temporaryExternalBorder .boundPending .boundPending
#guard !temporaryExternalBorder .full .full
#guard !temporaryExternalBorder .full .other
-- Large numbers crossing under urgent pressure: emergency assistance available (Art. 14(1)).
#guard emergencyAssistanceAvailable ⟨true, true, false⟩
#guard emergencyAssistanceAvailable ⟨false, false, true⟩
#guard !emergencyAssistanceAvailable ⟨false, true, false⟩

/-! ## Eligible actions (Art. 4) -/

-- New border crossing point building at a temporary external border: excluded (Art. 4(3)).
#guard !(Proposal.eligible ⟨.borderInfrastructure, true, false, false⟩)
#guard Proposal.eligible ⟨.borderInfrastructure, false, false, false⟩
-- Staff costs of reintroduced internal border control: excluded (Art. 4(4)).
#guard !(Proposal.eligible ⟨.operatingEquipment, false, true, false⟩)
-- Scanners used only to check cargo: excluded (Art. 4(5)).
#guard !(Proposal.eligible ⟨.operatingEquipment, false, false, true⟩)
#guard Action.thirdCountryEurosur.thirdCountry
#guard !Action.training.thirdCountry

/-! ## Budget (Arts. 5 and 6) -/

#guard globalResources == 276000000000
#guard Envelope.nationalProgrammes.amount == 155100000000
#guard Envelope.itSystems.amount == 79100000000
#guard Envelope.specialTransit.amount == 15400000000
#guard Envelope.commissionInitiative.amount == 26400000000
#guard (envelopes.map Envelope.amount).sum == globalResources
#guard (nationalParts.map NationalPart.amount).sum == Envelope.nationalProgrammes.amount
#guard totalResources (eur 50000000) == eur 2810000000
#guard midTermAmount none == eur 128000000
#guard midTermAmount (some (eur 100000000)) == eur 100000000
#guard etiasAdditional == eur 96500000
#guard Means.unionActions.management == [.direct, .indirect]
#guard Means.specialTransitScheme.management == [.shared]
#guard Means.itSystems.management == []
#guard reallocationTargets.length == 3

-- Commission envelope: EUR 90 million for Union actions, 160 for emergencies, 14 for TA.
def goodUse : CommissionUse := ⟨eur 90000000, eur 160000000, eur 14000000⟩
#guard goodUse.complies
-- Only EUR 70 million (26,5 %) for Union actions: below the 30 % floor.
def lowUnion : CommissionUse := ⟨eur 70000000, eur 180000000, eur 14000000⟩
#guard !lowUnion.complies
-- Total above EUR 264 million.
def overUse : CommissionUse := ⟨eur 100000000, eur 160000000, eur 14000000⟩
#guard !overUse.complies

/-! ## Allocations: Art. 6(2) and (5) -/

-- Lithuania's basic amount, EUR 24 704 873: 10 % is EUR 2 470 487,30.
def ltUse : BasicUse := ⟨basicAmount .LT, eur 2500000, eur 7000000, eur 1300000, false⟩
#guard ltUse.meetsFloors
def ltLowEurosur : BasicUse := { ltUse with eurosur := eur 2000000 }
#guard !ltLowEurosur.complies
#guard ({ ltLowEurosur with explanationAccepted := true } : BasicUse).complies
-- Croatia (accession 2013) benefiting from the Schengen Facility: no allocation (Art. 6(5)).
#guard !receivesAllocation (some 2013) true
#guard receivesAllocation (some 2013) false
#guard receivesAllocation none true

/-! ## Annex I -/

#guard basicAmount .ES == eur 195366875
#guard basicAmount .GR == eur 166814388
#guard basicAmount .LT == eur 24704873
#guard basicAmount .LI == eur 5000000
#guard basicAmount .IE == 0
#guard basicAmount .UK == 0
#guard columnSum Row.minimum == 169285714
#guard columnSum Row.fixed == 1106714285
#guard columnSum Row.total == 1275999999
#guard (states.map basicAmount).sum + eur 1 == NationalPart.basic.amount

/-! ## Specific actions (Art. 7, Annex II) -/

#guard specificAmountAvailable true .highPressureBorderControl
#guard !specificAmountAvailable false .consularCooperation

/-! ## Mid-term review (Art. 8) -/

-- Two Member States: X with 1 000 km of maritime border at high threat (weight 10 000),
-- Y with 2 000 km at normal threat (weight 4 000); mid-term pot EUR 128 million.
def secs : List Section :=
  [⟨.GR, true, 1000, .high⟩, ⟨.FR, true, 2000, .normal⟩, ⟨.FI, false, 1300, .medium⟩]
-- Maritime part: 45 % of EUR 128 million = EUR 57,6 million; GR gets 10/14 of it.
#guard bpOf (eur 128000000) BorderCategory.maritime.weightBp == eur 57600000
#guard borderShare (eur 128000000) secs true .GR == 4114285714
#guard borderShare (eur 128000000) secs true .FR == 1645714285
#guard borderShare (eur 128000000) secs true .FI == 0
-- Land part: Finland alone takes the whole 38 %.
#guard borderShare (eur 128000000) secs false .FI == eur 48640000
-- Airports: 17 % = EUR 21,76 million; 20 % of crossings, 10 % of refusals.
#guard airportShare (eur 128000000) ⟨20, 100, 10, 100⟩ == 217600000 + 108800000
#guard maritimeLimit true == .highThreatAreas
#guard maritimeLimit false == .territorialSea
#guard midTermDeadline == ⟨2017, 6, 1⟩

/-! ## Operating support (Art. 10, Annex III) -/

-- Greece, national programme of EUR 166 814 388: up to EUR 66 725 755,20 operating support.
#guard withinOperatingCap (basicAmount .GR) 6672575520
#guard !withinOperatingCap (basicAmount .GR) 6672575521
#guard operatingSupportAllowed ⟨true, true, true⟩ (eur 100000000) (eur 30000000)
#guard !operatingSupportAllowed ⟨true, false, true⟩ (eur 100000000) (eur 30000000)
#guard operatingItemEligible .borders .realEstate
#guard operatingItemEligible .itSystems .securePremises
#guard !operatingItemEligible .visas .itOperationalManagement

/-! ## Special Transit Scheme (Art. 11) -/

-- Lithuania claims EUR 20 million in a year, EUR 140 million already paid: capped at 14.
#guard stsSupport .LT (eur 20000000) (eur 140000000) == eur 14000000
#guard stsSupport .LT (eur 20000000) (eur 50000000) == eur 20000000
#guard stsSupport .LV (eur 20000000) 0 == 0
-- 100 000 facilitated transit documents at an illustrative fee of EUR 35.
#guard foregoneFees 100000 (eur 35) == eur 3500000
#guard StsCost.training.eligible
#guard !StsCost.visaIssuing.eligible

/-! ## Technical assistance (Art. 16) -/

#guard commissionTaAnnualCap == eur 1700000
-- Greece: 5 % of EUR 166 814 388 plus EUR 500 000.
#guard memberStateTaCap (basicAmount .GR) == 834071940 + eur 500000
#guard memberStateTaCap 0 == eur 500000

/-! ## Co-financing (Regulation 514/2014, Art. 16) -/

#guard maxContribution .standard (eur 1000000) == eur 750000
#guard maxContribution .specificAction (eur 1000000) == eur 900000
#guard maxContribution .memberStateTechnicalAssistance (eur 1000000) == eur 1000000
#guard maxContribution .operatingSupport (eur 1000000) == eur 1000000

/-! ## Delegated acts (Art. 17) -/

#guard delegationEnd == ⟨2021, 5, 21⟩
#guard extendedEnd == ⟨2024, 5, 21⟩
#guard delegationInForce ⟨2019, 10, 15⟩ false false
#guard delegationInForce ⟨2023, 1, 1⟩ false false
#guard !delegationInForce ⟨2023, 1, 1⟩ true false
#guard !delegationInForce ⟨2019, 10, 15⟩ false true
#guard !delegationInForce ⟨2024, 5, 21⟩ false false
#guard revocationEffective ⟨2020, 3, 2⟩ none == ⟨2020, 3, 3⟩
#guard revocationEffective ⟨2020, 3, 2⟩ (some ⟨2020, 4, 1⟩) == ⟨2020, 4, 1⟩
#guard delegatedActMayEnterIntoForce ⟨2019, 10, 15⟩ ⟨2019, 12, 16⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2019, 10, 15⟩ ⟨2019, 12, 16⟩ true false false
#guard delegatedActMayEnterIntoForce ⟨2019, 10, 15⟩ ⟨2019, 11, 1⟩ false false true
#guard !delegatedActMayEnterIntoForce ⟨2019, 10, 15⟩ ⟨2020, 1, 10⟩ false true false

/-! ## Transitional provisions (Art. 21) -/

-- EUR 2 million approved in 2012, closure documents missing, EUR 300 000 under appeal.
#guard autoDecommitted ⟨2012, 9, 1⟩ false (eur 2000000) (eur 300000) == eur 1700000
#guard autoDecommitted ⟨2012, 9, 1⟩ true (eur 2000000) 0 == 0
#guard autoDecommitted ⟨2010, 9, 1⟩ false (eur 2000000) 0 == 0
#guard decommitDeadline == ⟨2017, 12, 31⟩

end EuLaw.Programmes.ISFBorders.Tests
