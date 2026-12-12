import EuLawLean.Competition.MotorVehicleAgreements

/-!
# Motor vehicle distribution and repair agreements

A garage is authorised for supplier 1 and services a vehicle from supplier 2. Compare the
particular clauses, the vertical agreement as a whole and the dates at which it is assessed.
-/

namespace EuLaw.Competition.BlockExemptions.MotorVehicle.Tests

open EuLaw.Time

/-! ## Art. 1. Independent operators and group links -/

private def garage : Operator := ⟨[1], [2]⟩
#guard (Customer.repairer garage).status 1 == .authorisedRepairer
#guard (Customer.repairer garage).status 2 == .independentRepairer
#guard (Customer.distributor garage).status 1 == .independentDistributor
#guard (Customer.distributor garage).status 2 == .authorisedDistributor

private def half : Powers := ⟨50, 100, 2, 4, false⟩
private def majority : Powers := { half with votes := 51 }
#guard !half.controls
#guard !connected []
#guard connected [.downstream majority]
#guard connected [.upstream { half with appointments := 3 }]
#guard !connected [.commonParent majority half]
#guard connected [.commonParent majority majority]
#guard connected [.jointGroup { half with mayManageAffairs := true }]
#guard connected [.jointlyHeld majority]

private def today : Date := ⟨2026, 12, 12⟩
private def base : Case :=
  { vertical := ⟨2, true, true, true, true⟩
    vehicle := ⟨true, true, 4⟩
    supplier := 2
    subject := .repairOrMaintenance
    agreementClauses := []
    terms := { vber := { supplierShares := [2000], buyerShares := [500] } } }

#guard base.covered today
#guard !{ base with vertical := { base.vertical with parties := 1 } }.covered today
#guard !{ base with vertical := { base.vertical with differentLevels := false } }.covered today
#guard !{ base with vertical := { base.vertical with withinArt101_1 := false } }.covered today
#guard !{ base with vehicle := ⟨true, true, 2⟩ }.covered today
#guard { base with vehicle := ⟨true, true, 3⟩ }.covered today
#guard !{ base with vehicle := ⟨true, false, 4⟩ }.covered today
#guard !{ base with vehicle := ⟨false, true, 4⟩ }.covered today
#guard { base with subject := .spareParts .necessaryConsumable }.covered today
#guard { base with subject := .spareParts .replacement }.covered today
#guard !{ base with subject := .spareParts .fuel }.covered today
#guard !{ base with subject := .spareParts .repairTool }.covered today
#guard { base with subject := .other }.route today == .outside

/-! ## Arts. 2 and 3. New vehicles, old and new general rules -/

private def legacyNew : Case :=
  { base with subject := .newVehicle, newVehicleMet1400 := true }

#guard legacyNew.route ⟨2010, 5, 31⟩ == .outside
#guard legacyNew.route ⟨2010, 6, 1⟩ == .newVehicle1400
#guard legacyNew.covered ⟨2013, 5, 31⟩
#guard !{ legacyNew with newVehicleMet1400 := false }.covered ⟨2013, 5, 31⟩
#guard legacyNew.route ⟨2013, 6, 1⟩ == .newVehicleGeneral
#guard !legacyNew.covered ⟨2013, 6, 1⟩
#guard { legacyNew with terms := { base.terms with met330OnDay := true } }.covered ⟨2013, 6, 1⟩
#guard legacyNew.covered ⟨2022, 6, 1⟩
#guard legacyNew.covered today

/-! ## Arts. 4 and 5. The general test and the additional aftermarket restrictions -/

private def system : Distribution := ⟨true, true⟩
private def partsBan : Clause :=
  .memberSaleBan system true .replacement (.repairer garage) true

/- One contract for both servicing and spare parts. Even an ordinary parts discount
   cannot retain the block exemption when the same contract contains the sales ban. -/
private def mixed : Case := { base with agreementClauses := [partsBan] }
#guard !mixed.covered today
#guard !{ mixed with subject := .spareParts .necessaryConsumable }.covered today
#guard { mixed with subject := .spareParts .necessaryConsumable, agreementClauses := [] }.covered today

#guard partsBan.ground 2 == some .sparePartsToIndependentRepairers
#guard partsBan.ground 1 == none
#guard { base with supplier := 1, agreementClauses := [partsBan] }.covered today
#guard (Clause.memberSaleBan ⟨true, false⟩ true .replacement (.repairer garage) true).ground 2 == none
#guard (Clause.memberSaleBan system false .replacement (.repairer garage) true).ground 2 == none
#guard (Clause.memberSaleBan system true .fuel (.repairer garage) true).ground 2 == none
#guard (Clause.memberSaleBan system true .replacement (.distributor garage) true).ground 2 == none
#guard (Clause.memberSaleBan system true .replacement (.repairer garage) false).ground 2 == none

private def toolBan : Clause := .supplierSaleBan true .diagnostic (.repairer garage)
#guard toolBan.ground 1 == some .partsSupplierSales
#guard toolBan.ground 2 == some .partsSupplierSales
#guard (Clause.supplierSaleBan true .otherEquipment (.distributor garage)).ground 2 ==
  some .partsSupplierSales
#guard (Clause.supplierSaleBan true .repairTool .endUser).ground 2 == some .partsSupplierSales
#guard (Clause.supplierSaleBan true .necessaryConsumable .endUser).ground 2 == some .partsSupplierSales
#guard (Clause.supplierSaleBan true .unrelated .endUser).ground 2 == none
#guard (Clause.supplierSaleBan false .diagnostic .endUser).ground 2 == none
#guard (Clause.supplierSaleBan true .diagnostic .other).ground 2 == none

private def markBan : Clause := .markBan true true true
#guard markBan.ground 2 == some .componentLogo
#guard (Clause.markBan false true true).ground 2 == none
#guard (Clause.markBan true false true).ground 2 == none
#guard (Clause.markBan true true false).ground 2 == none
#guard !{ base with agreementClauses := [.markBan true false true, markBan] }.covered today
#guard !{ base with terms := { base.terms with restrictions := [.componentLogo] } }.covered today
#guard !{ base with terms := { base.terms with generalBenefitRemoved := true } }.covered today
#guard !{ base with terms := { vber := { base.terms.vber with buyerShares := [3001] } } }.covered today

/- Art. 4 and Regulation 2022/720 Art. 5. An excessive post-term non-compete falls
   outside the exemption. A separate permitted term survives only if severable. -/
private def excess : Vertical.Obligation := .postTerm ⟨true, true, true, 24⟩
private def valid : Vertical.Obligation := .nonCompete ⟨some 24, false, 0⟩
private def separable : Case :=
  { base with terms :=
    { vber := { base.terms.vber with obligations := [valid, excess] }
      excludedCanBeSevered := true } }
private def inseparable : Case :=
  { separable with terms := { separable.terms with excludedCanBeSevered := false } }

#guard separable.covered today
#guard separable.coveredObligations today == some [valid]
#guard !inseparable.covered today
#guard inseparable.coveredObligations today == some []
#guard { separable with agreementClauses := [partsBan] }.coveredObligations today == some []
#guard separable.coveredObligations ⟨2023, 5, 31⟩ == none

/- The post-2022 record cannot by itself establish the exemption on 31 May 2022. -/
#guard !base.covered ⟨2022, 5, 31⟩
#guard { base with terms := { base.terms with met330OnDay := true } }.covered ⟨2022, 5, 31⟩
#guard base.covered ⟨2022, 6, 1⟩

/- The old regime's eligibility at the cutoff is supplied independently. Current conditions
   are no longer met. No transitional general exemption can remove a specific Art. 5 bar. -/
private def transition : Case :=
  { base with terms :=
    { vber := { base.terms.vber with supplierShares := [3100] }
      inForceOn31May2022 := true
      met330On31May2022 := true } }

#guard transition.covered ⟨2022, 6, 1⟩
#guard transition.covered ⟨2023, 5, 31⟩
#guard !transition.covered ⟨2023, 6, 1⟩
#guard !{ transition with agreementClauses := [toolBan] }.covered ⟨2023, 5, 31⟩
#guard !{ transition with terms := { transition.terms with met330On31May2022 := false } }.covered
  ⟨2023, 5, 31⟩

/-! ## Arts. 6 to 8. A hypothetical network regulation, evaluation and expiry -/

private def network : Disapplication := ⟨5001, ⟨2026, 1, 15⟩, ⟨2026, 7, 15⟩, true⟩
private def affected : Case := { base with regulation := some network }
#guard affected.covered ⟨2026, 7, 14⟩
#guard !affected.covered ⟨2026, 7, 15⟩
#guard { base with regulation := some { network with parallelCoverage := 5000 } }.covered today
#guard { base with regulation := some { network with appliesFrom := ⟨2026, 7, 14⟩ } }.covered today
#guard { base with
  regulation := some { network with sameMarketAndSpecifiedRestraints := false } }.covered today
#guard !reviewCompliant false (some ⟨2028, 5, 30⟩)
#guard !reviewCompliant true none
#guard reviewCompliant true (some ⟨2028, 5, 30⟩)
#guard !reviewCompliant true (some ⟨2028, 5, 31⟩)
#guard base.covered ⟨2028, 5, 31⟩
#guard !base.covered ⟨2028, 6, 1⟩

end EuLaw.Competition.BlockExemptions.MotorVehicle.Tests
