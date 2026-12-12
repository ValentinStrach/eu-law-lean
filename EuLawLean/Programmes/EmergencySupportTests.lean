import EuLawLean.Programmes.EmergencySupport

/-!
# Emergency Support Instrument: tests

Worked cases for `EmergencySupport.lean` (Council Regulation (EU) 2016/369, consolidated version
`02016R0369-20200201`, with Regulation 2020/521). Amounts are in euro cents, rates in basis
points; the situations, partners and amounts are illustrative.
-/

namespace EuLaw.Programmes.EmergencySupport.Tests

open EuLaw.Time EuLaw.Programmes.EmergencySupport

/-! ## Dates (Arts. 8 and 9, Regulation 2020/521 Arts. 1 and 5) -/

#guard entryIntoForce == ⟨2016, 3, 16⟩
#guard refugeeLastDay == ⟨2019, 3, 16⟩
#guard art3_4LastDay == ⟨2019, 3, 18⟩
#guard refugees2016.covers ⟨2016, 3, 16⟩
#guard refugees2016.covers ⟨2019, 3, 16⟩
#guard !refugees2016.covers ⟨2019, 3, 17⟩
#guard !refugees2016.covers ⟨2016, 3, 15⟩
#guard covid2020.covers ⟨2020, 2, 1⟩
#guard covid2020.covers ⟨2022, 1, 31⟩
#guard !covid2020.covers ⟨2022, 2, 1⟩
#guard !covid2020.covers ⟨2020, 1, 31⟩
#guard covidRegInForce == ⟨2020, 4, 15⟩
#guard reportDeadline [] covidStart == ⟨2021, 2, 1⟩
#guard reportDeadline [] entryIntoForce == ⟨2017, 3, 16⟩

/-- A Council activation for an open-ended potential disaster (Art. 2(1), "where appropriate"). -/
def openEnded : Activation := ⟨true, true, ⟨2026, 6, 1⟩, none⟩

#guard openEnded.covers ⟨2030, 1, 1⟩
#guard !openEnded.covers ⟨2026, 5, 31⟩

/-! ## Conditions and activation (Arts. 1 and 2) -/

/-- A large earthquake affecting two Member States, beyond the Solidarity Fund and rescEU. -/
def earthquake : Situation := ⟨.natural, .ongoing, true, true, 2, false, false⟩

/-- A regional flood that the Solidarity Fund can handle alone. -/
def flood : Situation := ⟨.natural, .ongoing, true, true, 1, true, false⟩

/-- A potential man-made disaster (industrial accident risk) of exceptional scale. -/
def chemicalRisk : Situation := ⟨.manMade, .potential, true, true, 3, false, false⟩

#guard earthquake.meetsArt1
#guard !flood.meetsArt1
#guard chemicalRisk.meetsArt1
#guard covid2020.lawful covidSituation

/-- Without a Commission proposal there is no lawful activation. -/
def councilAlone : Activation := ⟨false, true, ⟨2026, 6, 1⟩, none⟩

#guard !councilAlone.lawful earthquake
#guard !openEnded.lawful flood

/-! ## Eligible actions (Art. 3 and Annex) -/

/-- Temporary field hospital (Annex point (b)) run by an NGO in the COVID-19 pandemic. -/
def fieldHospital : Action :=
  ⟨false, false, some .temporaryFacilities, .response, true, .ngo, false⟩

/-- The same facility after an earthquake, not 1257/96 aid. -/
def fieldHospitalQuake : Action := fieldHospital

/-- Shelter for refugees, humanitarian aid under 1257/96, by an international organisation. -/
def shelter : Action := ⟨true, false, none, .response, true, .internationalOrganisation, false⟩

/-- Ventilator production by a manufacturer, appropriate and necessary. -/
def ventilators : Action :=
  ⟨false, false, some .productionCapacity, .resurgencePrevention, true, .expertEntity, true⟩

/-- The same without the necessity finding. -/
def ventilatorsUnneeded : Action :=
  ⟨false, false, some .productionCapacity, .resurgencePrevention, true, .expertEntity, false⟩

/-- A partner that is not neutral. -/
def partisan : Action := ⟨true, false, none, .response, false, .ngo, false⟩

/-- Aftermath reconstruction support counted as directly related expenditure. -/
def aftermathLogistics : Action := ⟨false, true, none, .aftermath, true, .commission, false⟩

/-- An unrelated need. -/
def unrelatedNeed : Action := ⟨true, false, none, .unrelated, true, .ngo, false⟩

#guard fieldHospital.eligible covidSituation
#guard !fieldHospitalQuake.eligible earthquake
#guard shelter.eligible earthquake
#guard ventilators.eligible covidSituation
#guard !ventilatorsUnneeded.eligible covidSituation
#guard !partisan.eligible earthquake
#guard aftermathLogistics.eligible earthquake
#guard !unrelatedNeed.eligible earthquake
#guard annexActions.length == 11

/-! ## Financial intervention (Art. 4) -/

#guard managementAllowed .direct
#guard !managementAllowed .shared
#guard directAwardWithoutCall .direct
#guard !directAwardWithoutCall .shared
#guard !Source.unionBudget.externalAssignedRevenue
#guard Source.privateDonor.externalAssignedRevenue
#guard Source.memberState.externalAssignedRevenue
#guard capacityMet .ngo true false
#guard !capacityMet .internationalOrganisation true false
#guard capacityMet .internationalOrganisation true true
#guard Form.onBehalf.contractors == [.commission, .participantMemberStates]
#guard Form.wholesaler.ownProcurementRules
#guard !Form.jointProcurement.ownProcurementRules
#guard !Form.grant.ownProcurementRules

/-! ## Eligible costs (Art. 5, Regulation 2020/521 Arts. 2 and 4) -/

/-- EUR 2 000 000 of eligible costs. -/
def cost : Nat := 200000000

#guard unionFinancing 10000 cost == cost
#guard unionFinancing 7500 cost == 150000000
#guard unionFinancing 12000 cost == cost
#guard CostKind.partnerIndirect.eligibleFor .ngo
#guard !CostKind.partnerIndirect.eligibleFor .commission
#guard CostKind.management.eligibleFor .commission
#guard !CostKind.other.eligibleFor .ngo

-- Masks bought on 10 February 2020, before any application (Art. 5(5)).
#guard covidExpenditureEligible ⟨2020, 2, 10⟩
#guard !covidExpenditureEligible ⟨2020, 1, 20⟩

-- Testing campaign from 3 February to 31 March 2020, completed before the award.
#guard completedGrant ⟨2020, 2, 3⟩ ⟨2020, 3, 31⟩ true
-- Started in January 2020: refused.
#guard !completedGrant ⟨2020, 1, 15⟩ ⟨2020, 3, 31⟩ true
-- Completed on 20 April 2020, before the award: refused.
#guard !completedGrant ⟨2020, 2, 3⟩ ⟨2020, 4, 20⟩ true
-- Ongoing at the award: no retroactivity issue.
#guard completedGrant ⟨2020, 1, 15⟩ ⟨2020, 6, 30⟩ false
-- Started on 1 February 2020: the readings differ.
#guard completedGrant ⟨2020, 2, 1⟩ ⟨2020, 3, 31⟩ true
#guard !completedGrantStrict ⟨2020, 2, 1⟩ ⟨2020, 3, 31⟩ true

#guard draftContractsInTime 24
#guard !draftContractsInTime 25

/-! ## Arts. 6 and 7 -/

#guard art6Instruments.length == 8
#guard Body.courtOfAuditors.mayAudit
#guard !Body.olaf.mayAudit
#guard Body.olaf.mayInvestigate
#guard Instrument7.ioAgreement.needsAuditClause

end EuLaw.Programmes.EmergencySupport.Tests
