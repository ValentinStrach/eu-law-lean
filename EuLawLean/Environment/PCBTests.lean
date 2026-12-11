import EuLawLean.Environment.PCB

/-! Tests for Council Directive 96/59/EC on the disposal of PCBs and PCTs, consolidated
01996L0059-20090807. -/

namespace EuLaw.Environment.PCB

open EuLaw.Time

-- Arts. 4(1), 11, 12 and 13: dates.
#guard adoption == ⟨1996, 9, 16⟩
#guard repealOf76_403 == adoption
#guard transpositionDeadline == ⟨1998, 3, 16⟩
-- C-46/01 and C-83/02: summaries, plans and outlines due by 16 September 1999.
#guard inventorySummaryDeadline == ⟨1999, 9, 16⟩
#guard plansDeadline .original == ⟨1999, 9, 16⟩
-- C-508/06: Malta, on accession.
#guard plansDeadline .malta == ⟨2004, 5, 1⟩
#guard inventoriedEquipmentDeadline == ⟨2010, 12, 31⟩
-- C-46/01: Italy had still not communicated in 2001.
#guard communicationLate inventorySummaryDeadline none
#guard communicationLate inventorySummaryDeadline (some ⟨2001, 3, 30⟩)
#guard !communicationLate inventorySummaryDeadline (some ⟨1999, 9, 16⟩)
#guard !communicationLate (plansDeadline .malta) (some ⟨2004, 4, 30⟩)

-- Art. 2(a): substances and mixtures.
#guard (Material.pure .polychlorinatedTerphenyls).isPCB
#guard (Material.pure .monomethylDibromodiphenylMethane).isPCB
#guard !(Material.mixture 0).isPCB
#guard !(Material.mixture 50).isPCB
#guard (Material.mixture 51).isPCB
#guard (Material.mixture 300).isPCB
-- Art. 2(c): used PCBs are PCBs which are waste.
#guard isUsedPCB (.mixture 1000) true
#guard !isUsedPCB (.mixture 1000) false
#guard !isUsedPCB (.mixture 40) true

-- Art. 2(f): disposal operations.
#guard isDisposal .d9 false false
#guard isDisposal .d15 false false
#guard !isDisposal .d5 true true
#guard isDisposal .d12 true true
#guard !isDisposal .d12 true false
#guard !isDisposal .d12 false true

-- Arts. 2(a), 4(2) and 9: classes.
#guard classify 50 == .notPCB
#guard classify 51 == .contaminated
#guard classify 500 == .contaminated
#guard classify 501 == .above005
#guard classify 20000 == .above005

-- Fixtures.
def oldTransformer : Equipment := ⟨.transformer, some 600000, true, true, false, 250000⟩
def bandTransformer : Equipment := ⟨.transformer, some 300, false, true, false, 8000⟩
def smallCapacitor : Equipment := ⟨.otherCapacitor, none, false, true, false, 1200⟩
def cleanTransformer : Equipment := ⟨.transformer, some 20, false, true, false, 400000⟩
def retrofilledUndecontaminated : Equipment := ⟨.transformer, some 30, true, true, false, 9000⟩
def retrofilledDecontaminated : Equipment := ⟨.transformer, some 30, true, true, true, 9000⟩
def capacitorSet : Equipment :=
  ⟨.powerCapacitor, some 900000, true, true, false, combinedSetVolume [2000, 2000, 2000]⟩

-- Art. 2(b): equipment containing PCBs.
#guard oldTransformer.containsPCBs
#guard bandTransformer.containsPCBs
#guard smallCapacitor.containsPCBs
#guard !cleanTransformer.containsPCBs
#guard retrofilledUndecontaminated.containsPCBs
#guard !retrofilledDecontaminated.containsPCBs

-- Art. 4(1): inventory.
#guard oldTransformer.subjectToInventory
#guard bandTransformer.subjectToInventory
#guard !smallCapacitor.subjectToInventory
#guard !cleanTransformer.subjectToInventory
#guard capacitorSet.subjectToInventory
#guard combinedSetVolume [2000, 2000, 2000] == 6000
#guard !exceedsInventoryVolume 5000

-- Arts. 4(2) and 4(3): inventory items.
#guard (oldTransformer.requiredItems true).length == 5
#guard (bandTransformer.requiredItems true).length == 3
#guard (bandTransformer.requiredItems false).length == 5
#guard (smallCapacitor.requiredItems true).isEmpty

-- Arts. 4(2) and 4(5): labels.
#guard oldTransformer.acceptableLabels == [.inventoried]
#guard bandTransformer.acceptableLabels == [.contaminatedBelow005, .inventoried]
#guard smallCapacitor.acceptableLabels.isEmpty
#guard oldTransformer.doorLabelRequired

-- Arts. 3, 4(2) and 9(2): regimes and dates.
#guard oldTransformer.regime == .byEnd2010
#guard oldTransformer.regime.deadline == some ⟨2010, 12, 31⟩
#guard bandTransformer.regime == .endOfUsefulLife
#guard bandTransformer.regime.deadline == none
#guard smallCapacitor.regime == .asSoonAsPossible
#guard cleanTransformer.regime == .notCovered
#guard retrofilledUndecontaminated.regime == .byEnd2010
#guard capacitorSet.regime == .byEnd2010
#guard allowedRoutes .usedPCBs == [.disposal]
#guard allowedRoutes .equipment == [.decontamination, .disposal]

-- Art. 9(1): transformer decontamination.
#guard oldTransformer.art9_1Applies
#guard !bandTransformer.art9_1Applies
#guard (TransformerDecontamination.mk 40 true true true true).art9_1Compliant
#guard !(TransformerDecontamination.mk 200 true true true true).art9_1Compliant
#guard (TransformerDecontamination.mk 200 false true true true).art9_1Compliant
#guard !(TransformerDecontamination.mk 40 true true true false).art9_1Compliant
#guard (TransformerDecontamination.mk 400 true true true true).conditionsBD

-- Arts. 5 and 7: prohibitions and maintenance.
#guard !permitted .toppingUpTransformer
#guard !permitted .separationForReuse
#guard !permitted .incinerationOnShip
#guard permitted (.maintenance true true true)
#guard !permitted (.maintenance true true false)
#guard !permitted (.maintenance false true true)

-- Arts. 6 and 8.
#guard mustTransferToLicensed false (some oldTransformer)
#guard !mustTransferToLicensed false (some smallCapacitor)
#guard mustTransferToLicensed true none
#guard mustRemoveSeparately smallCapacitor true true true
#guard !mustRemoveSeparately smallCapacitor true true false
#guard !mustRemoveSeparately oldTransformer true true true
#guard undertakingCompliant true (.incineration true)
#guard !undertakingCompliant true (.other true false)
#guard !undertakingCompliant false (.incineration true)

-- Art. 13(2).
#guard OldReference.reg259_93_art2j.construedAs == "Article 8 of Directive 96/59/EC"

end EuLaw.Environment.PCB
