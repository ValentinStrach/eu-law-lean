import EuLawLean.Environment.MiningWaste

/-! Tests for Directive 2006/21/EC on the management of waste from extractive industries,
consolidated 02006L0021-20090807. -/

namespace EuLaw.Environment.MiningWaste

open EuLaw.Time

-- Arts. 24, 25 and 26: dates.
#guard entryIntoForce == ⟨2006, 5, 1⟩
#guard transposedInTime ⟨2008, 4, 30⟩
#guard !transposedInTime ⟨2008, 5, 1⟩
#guard inventoryDeadline == ⟨2012, 5, 1⟩
#guard existingComplianceDate true false false == some ⟨2012, 5, 1⟩
#guard existingComplianceDate true false true == some ⟨2014, 5, 1⟩
#guard existingComplianceDate true true false == none
#guard existingComplianceDate false false false == none

-- Art. 2: scope.
def quarrySpoil : Origin := ⟨true, true, false, false⟩
def canteenWaste : Origin := ⟨true, false, false, false⟩
def offshoreCuttings : Origin := ⟨true, true, true, false⟩
#guard inScope quarrySpoil
#guard landfillDirectiveExcluded quarrySpoil
#guard !inScope canteenWaste
#guard !inScope offshoreCuttings
-- Art. 10(2) and C-147/15: backfilling a quarry with non-extractive waste.
#guard !landfillMayApplyToVoidFilling false true
#guard landfillMayApplyToVoidFilling false false
#guard !landfillMayApplyToVoidFilling true false

-- Art. 2(3): relief by waste class.
def inertRock : ExtractiveWaste := ⟨.inert, false, false⟩
def tailings : ExtractiveWaste := ⟨.hazardousPlanned, false, false⟩
def redMud : ExtractiveWaste := ⟨.nonHazardousNonInert, false, false⟩
def drillCores : ExtractiveWaste := ⟨.nonHazardousNonInert, true, false⟩
def oilProspecting : ExtractiveWaste := ⟨.nonHazardousNonInert, true, true⟩
def peatWaste : ExtractiveWaste := ⟨.peat, false, false⟩
#guard !provisionApplies inertRock false false .art7
#guard provisionApplies inertRock true false .art7
#guard provisionApplies tailings false true .art14
#guard !provisionApplies redMud false true .art14
#guard provisionApplies redMud false true .art7
#guard provisionApplies redMud false true .art12_1to4
#guard !provisionApplies redMud false true .art12_5
#guard provisionApplies redMud false false .art14
#guard provisionApplies redMud true true .art14
#guard authorityMayReduce drillCores true
#guard !authorityMayReduce oilProspecting true
#guard !authorityMayReduce drillCores false
#guard authorityMayReduce peatWaste true
#guard !authorityMayReduce tailings true

-- Art. 3(15): waste facility periods.
#guard isWasteFacility true redMud false ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩
#guard isWasteFacility false tailings false ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩
def unexpected : ExtractiveWaste := ⟨.hazardousUnexpected, false, false⟩
#guard !isWasteFacility false unexpected false ⟨2026, 1, 1⟩ ⟨2026, 7, 1⟩
#guard isWasteFacility false unexpected false ⟨2026, 1, 1⟩ ⟨2026, 7, 2⟩
#guard !isWasteFacility false redMud false ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩
#guard isWasteFacility false redMud false ⟨2026, 1, 1⟩ ⟨2027, 1, 2⟩
#guard !isWasteFacility false drillCores false ⟨2026, 1, 1⟩ ⟨2028, 6, 1⟩
#guard !isWasteFacility false inertRock false ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩
#guard isWasteFacility false inertRock false ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩
-- Excavation voids backfilled for rehabilitation are never waste facilities.
#guard !isWasteFacility true tailings true ⟨2026, 1, 1⟩ ⟨2040, 1, 1⟩

-- Art. 9 and Annex III.
def damRisk : AnnexIII := ⟨true, false, false⟩
def lowRisk : AnnexIII := ⟨false, false, false⟩
#guard isCategoryA damRisk
#guard isCategoryA ⟨false, false, true⟩
#guard !isCategoryA lowRisk

-- Arts. 5, 6, 7 and 24(4): duties.
def noLegacy : Legacy := ⟨none, false, none⟩
def closing : Legacy := ⟨some ⟨2005, 12, 1⟩, true, some ⟨2010, 6, 30⟩⟩
def closingLate : Legacy := ⟨some ⟨2005, 12, 1⟩, true, some ⟨2011, 1, 1⟩⟩
def tailingsDam : Facility := ⟨damRisk, false, noLegacy⟩
def sevesoDam : Facility := ⟨damRisk, true, noLegacy⟩
def inertHeap : Facility := ⟨lowRisk, false, noLegacy⟩
def oldDam : Facility := ⟨damRisk, false, closing⟩
#guard art24_4 closing
#guard !art24_4 closingLate
#guard !art24_4 ⟨some ⟨2006, 5, 1⟩, true, some ⟨2010, 6, 30⟩⟩
#guard (duties tailingsDam tailings false).contains .majorAccidentPreventionPolicy
#guard (duties tailingsDam tailings false).contains .externalEmergencyPlan
#guard (duties tailingsDam inertRock false).contains .permit
#guard (duties sevesoDam tailings false).contains .mappDocumentInPlan
#guard !(duties sevesoDam tailings false).contains .majorAccidentPreventionPolicy
#guard (duties inertHeap inertRock false).contains .justifyNotCategoryA
#guard !(duties inertHeap inertRock false).contains .permit
#guard !(duties inertHeap inertRock false).contains .financialGuarantee
#guard (duties inertHeap redMud true).contains .permit
#guard !(duties inertHeap redMud true).contains .financialGuarantee
#guard !(duties oldDam tailings false).contains .majorAccidentPreventionPolicy
#guard (duties oldDam tailings false).contains .publicSafetyInformation
#guard !(duties oldDam tailings false).contains .wasteManagementPlan

-- Art. 5(4): five-year review; Art. 6(6): three-year information review.
#guard nextReview ⟨2020, 3, 15⟩ == ⟨2025, 3, 15⟩
#guard scheduledReview ⟨2020, 3, 15⟩ 0 == ⟨2025, 3, 15⟩
#guard scheduledReview ⟨2020, 3, 15⟩ 2 == ⟨2035, 3, 15⟩
-- A plan approved on 29 February 2024 is due for review on 28 February 2029.
#guard nextReview ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩
#guard !reviewOverdue ⟨2020, 3, 15⟩ ⟨2025, 3, 15⟩
#guard reviewOverdue ⟨2020, 3, 15⟩ ⟨2025, 3, 16⟩
#guard planInOrder ⟨2022, 1, 1⟩ ⟨2026, 12, 11⟩ false false
#guard !planInOrder ⟨2022, 1, 1⟩ ⟨2026, 12, 11⟩ true false
#guard !planInOrder ⟨2020, 1, 1⟩ ⟨2026, 12, 11⟩ false false
#guard nextInformationReview ⟨2023, 6, 1⟩ == ⟨2026, 6, 1⟩

-- Arts. 7, 8 and 16: permit.
def fullApplication : Application := ⟨true, true, true, true, false, true⟩
def openProcedure : Participation := ⟨true, true, true, true⟩
def goodCase : PermitCase := ⟨fullApplication, true, false, openProcedure, true, true, true⟩
def eiaCase : PermitCase := ⟨fullApplication, true, true, openProcedure, true, true, true⟩
def noComments : Participation := ⟨true, true, false, true⟩
def noCommentCase : PermitCase := ⟨fullApplication, true, false, noComments, true, true, true⟩
def noPlanInfo : Application := ⟨true, true, true, true, false, false⟩
def noPlanInfoCase : PermitCase := ⟨noPlanInfo, true, false, openProcedure, true, true, true⟩
-- Art. 2(3), third subparagraph: red mud with Art. 14 waived needs no guarantee in the application.
def noGuarantee : Application := ⟨true, true, true, false, false, false⟩
def waivedCase : PermitCase := ⟨noGuarantee, false, false, openProcedure, true, true, true⟩
def unwaivedCase : PermitCase := ⟨noGuarantee, true, false, openProcedure, true, true, true⟩
#guard mayGrant true goodCase
#guard !mayGrant true eiaCase
#guard !mayGrant true noCommentCase
-- Art. 6(3): external-plan information is needed only where Art. 6 applies.
#guard mayGrant false noPlanInfoCase
#guard !mayGrant true noPlanInfoCase
#guard mayGrant false waivedCase
#guard !mayGrant false unwaivedCase
#guard !mayOperate true false
#guard mayOperate false false
#guard mustReconsider [.batChange]
#guard !mustReconsider []
#guard transboundaryForwarding true false true
#guard !transboundaryForwarding false true true
#guard decisionPublished true true

-- Arts. 11, 12 and 14: operation, closure and guarantee.
#guard notifiedInTime 100 148
#guard !notifiedInTime 100 149
#guard reportingFrequencyOk 12
#guard !reportingFrequencyOk 18
#guard closureMayStart false false true
#guard !closureMayStart false false false
#guard finallyClosed ⟨true, true, true, true⟩
#guard !finallyClosed ⟨true, true, false, true⟩
#guard guaranteed ⟨true, true, true, true⟩ == [.afterClosure]
#guard (guaranteed ⟨true, true, false, true⟩).length == 3
#guard guaranteeSufficient 500000000 450000000
#guard !guaranteeSufficient 400000000 450000000
#guard operatorAfterClosureResponsible false

-- Art. 13(6): cyanide limits.
#guard cyanideLimitPpm true ⟨2008, 4, 30⟩ == none
#guard cyanideLimitPpm true ⟨2008, 5, 1⟩ == some 50
#guard cyanideLimitPpm true ⟨2013, 5, 1⟩ == some 25
#guard cyanideLimitPpm true ⟨2018, 4, 30⟩ == some 25
#guard cyanideLimitPpm true ⟨2018, 5, 1⟩ == some 10
#guard cyanideLimitPpm false ⟨2009, 1, 1⟩ == some 10

-- Art. 20: inventory.
#guard inInventory true false true
#guard !inInventory true false false
#guard !inInventory false true true

-- Non-vacuity of the Category A theorem.
example : Duty.majorAccidentPreventionPolicy ∈ duties tailingsDam tailings false :=
  ((categoryA_needs_mapp tailingsDam tailings false rfl rfl).2 rfl).1

end EuLaw.Environment.MiningWaste
