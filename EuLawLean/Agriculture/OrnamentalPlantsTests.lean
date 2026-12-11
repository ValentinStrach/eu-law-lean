import EuLawLean.Agriculture.OrnamentalPlants

/-!
# Tests for the marketing of propagating material of ornamental plants, Directive 98/56/EC

Realistic cases for the scope (Arts. 1 and 2), quality conditions (Arts. 4 and 5), varietal
references (Art. 9), suppliers (Arts. 6 and 7), marketing (Arts. 3 and 8), third countries
(Art. 11), inspection and measures (Arts. 12 and 13), trials (Art. 14), committee procedures
(Arts. 17 and 18), dates and the correlation table (Arts. 19 and 20).
-/

namespace EuLaw.Agriculture.OrnamentalPlants.Tests

open EuLaw.Time
open EuLaw.Agriculture.OrnamentalPlants

/-! ## Scope: Arts. 1 and 2 -/

-- Rose cuttings for rooting; young pelargonium plants grown on for resale; potted orchids
-- bought by a nursery and sold on as they are; tulip bulbs shipped to Canada, labelled and
-- stored apart; the same bulbs mixed in the general store.
def roseCuttings : Item := { intended := .propagation }
def youngPlants : Item := { intended := .production false false }
def pottedForResale : Item := { intended := .production true true }
def pottedForGarden : Item := { intended := .production true false }
def bulbsForCanada : Item := { intended := .propagation, forExport := true, exportIdentified := true, exportIsolated := true }
def bulbsMixedStore : Item := { bulbsForCanada with exportIsolated := false }

#guard roseCuttings.inScope == true
#guard youngPlants.inScope == true
#guard pottedForResale.inScope == true
-- Art. 2(1): production from complete plants not for further marketing is outside.
#guard pottedForGarden.inScope == false
#guard bulbsForCanada.inScope == false
#guard bulbsMixedStore.inScope == true
-- Art. 1(2), second indent: forestry seedlings covered by other marketing rules.
def forestSeedlings : Item := { intended := .propagation, ornamentalProducts := false, otherLegislation := true }
#guard forestSeedlings.inScope == false

-- Art. 2(2) and (3): a garden centre stocking cuttings markets them; a private gardener does not.
#guard isSupplier true true == true
#guard isSupplier false true == false
#guard isMarketing true .holdingInStock == true
#guard isMarketing true (.delivery false) == false
#guard isMarketing true .ownUse == false

-- Art. 2(4): a regional plant protection service under national supervision; a delegated
-- control association whose board members trade in propagating material.
#guard (Body.regionalState true).qualifies == true
#guard (Body.delegate true true false).qualifies == false
#guard (Body.approved true true true).qualifies == true

/-! ## Quality: Arts. 4 and 5 -/

-- Citrus budwood from a virus-tested mother plant, grafted on a viroid-tolerant rootstock;
-- the same on Poncirus-type susceptible rootstock.
def citrusOk : Material := { soundMaterial with kind := .citrus, citrusInitialChecked := true, citrusFreeSinceLastCycle := true, grafted := true, rootstockNotViroidSusceptible := true }
def citrusBadRootstock : Material := { citrusOk with rootstockNotViroidSusceptible := false }
#guard citrusOk.meetsConditions false == true
#guard citrusBadRootstock.meetsConditions false == false

-- Lily bulbs from an uninspected field; from a crop checked in the field.
def lilyUnchecked : Material := { soundMaterial with kind := .flowerBulb }
def lilyChecked : Material := { lilyUnchecked with bulbCropChecked := true }
#guard lilyUnchecked.meetsConditions false == false
#guard lilyChecked.meetsConditions false == true

-- Petunia seed: germination matters; a cutting does not need it.
def petuniaSeedPoor : Material := { soundMaterial with isSeed := true }
#guard petuniaSeedPoor.meetsConditions false == false
#guard { petuniaSeedPoor with germination := true }.meetsConditions false == true

-- Art. 5(1), fifth indent: varietal identity only matters with a varietal reference.
#guard soundMaterial.meetsConditions false == true
#guard soundMaterial.meetsConditions true == false

-- Art. 5(2): cuttings with visible mildew are treated or removed.
def mildewCuttings : Material := { soundMaterial with freeOfHarmfulOrganisms := false }
#guard mildewCuttings.art5_2 == .treatOrRemove
#guard soundMaterial.art5_2 == .none

-- Art. 4: lot without the required plant passport conditions.
#guard { soundMaterial with plantHealthOk := false }.meetsConditions false == false

-- Art. 5(5): a genus on the schedule whose additional conditions are not met.
#guard { soundMaterial with scheduleConditionsMet := false }.meetsConditions false == false

/-! ## Varietal references: Art. 9 -/

-- A protected rose variety; a supplier's own hosta selection listed with description and name;
-- the same listed by name only.
def protectedRose : Variety := { protectedByPVR := true }
def listedHosta : Variety := { onSupplierList := true, describedAndDenominated := true }
def nameOnlyHosta : Variety := { onSupplierList := true }
#guard (Reference.variety protectedRose).lawful == true
#guard (Reference.variety listedHosta).lawful == true
#guard (Reference.variety nameOnlyHosta).lawful == false
-- Art. 9(3): "Red geraniums" as a group, clearly not a variety name.
#guard (Reference.group true).lawful == true
#guard (Reference.group false).lawful == false

/-! ## Suppliers: Arts. 6 and 7 -/

-- A wholesale nursery not registered; the same registered under the plant health rules and
-- deemed registered; a market stall selling only to the public.
def wholesaleNursery : Supplier := { producer := true }
def deemedNursery : Supplier := { wholesaleNursery with deemedUnder77_93 := true }
def marketStall : Supplier := { onlyNonProfessionalBuyers := true }
#guard wholesaleNursery.art6Ok == false
#guard deemedNursery.art6Ok == true
#guard marketStall.art6Ok == true
#guard marketStall.recordDutyApplies == false
#guard deemedNursery.recordDutyApplies == true
-- Assumption: an unregistered wholesaler is still bound to keep records.
#guard wholesaleNursery.recordDutyApplies == true

-- Art. 7(1): a producer that monitors critical points but keeps no information on it.
#guard { deemedNursery with monitorsCriticalPoints := true, takesSamples := true, lotsSeparate := true }.art7_1Ok == false
#guard { deemedNursery with monitorsCriticalPoints := true, keepsMonitoringInfo := true, takesSamples := true, lotsSeparate := true }.art7_1Ok == true
#guard marketStall.art7_1Ok == true

-- Art. 7(2): a listed organism appears in a producer's greenhouse.
#guard mustReportOrganism true true true false == true
#guard mustReportOrganism true true false false == false

-- Art. 7(3): a sale on 15 March 2026 is kept at least until 15 March 2027 (a Monday).
def sale20260315 : Date := ⟨2026, 3, 15⟩
#guard Date.ofDays (recordsKeptUntil [] sale20260315) == ⟨2027, 3, 15⟩
#guard mayDiscardRecord [] sale20260315 ⟨2027, 3, 15⟩ == false
#guard mayDiscardRecord [] sale20260315 ⟨2027, 3, 16⟩ == true
-- A sale on 29 February 2028: the year ends on 28 February 2029 (a Wednesday).
#guard Date.ofDays (recordsKeptUntil [] ⟨2028, 2, 29⟩) == ⟨2029, 2, 28⟩
-- A sale on 13 March 2027: 13 March 2028 is a Monday, no shift.
#guard Date.ofDays (recordsKeptUntil [] ⟨2027, 3, 13⟩) == ⟨2028, 3, 13⟩
-- A sale on 11 March 2028: 11 March 2029 is a Sunday, shifted to Monday 12 March 2029.
#guard Date.ofDays (recordsKeptUntil [] ⟨2028, 3, 11⟩) == ⟨2029, 3, 12⟩

/-! ## Marketing: Arts. 3 and 8 -/

-- A nursery sells two lots of cuttings in one consignment with a supplier's document, with and
-- without recording the composition.
def twoLots : Sale := { material := soundMaterial, inLots := true, mixedConsignment := true, lotsRecorded := true, labelOrDocument := true }
def twoLotsUnrecorded : Sale := { twoLots with lotsRecorded := false }
#guard twoLots.mayMarket == true
#guard twoLotsUnrecorded.mayMarket == false
-- Art. 8(4): to a private buyer, the lot rule does not apply, the label still does.
def retailUnrecorded : Sale := { twoLotsUnrecorded with professionalBuyer := false }
#guard retailUnrecorded.mayMarket == true
#guard { retailUnrecorded with labelOrDocument := false }.mayMarket == false
-- Art. 3(2)(b): unlabelled seedlings delivered to a breeder for selection work.
def forSelection : Sale := { material := {}, exempt := some .selection }
#guard forSelection.mayMarket == true
-- Art. 9: sold under a variety name on a bare supplier list.
#guard { twoLots with reference := .variety nameOnlyHosta }.mayMarket == false
-- Art. 5(1), fifth indent: protected rose variety, identity confirmed.
#guard { twoLots with material := { soundMaterial with varietalIdentity := true }, reference := .variety protectedRose }.mayMarket == true

-- Art. 15: a national ban on compliant material on quality grounds is barred; a wild-flora
-- restriction is not caught.
#guard restrictionBarred true .quality false == true
#guard restrictionBarred true .other false == false
-- Arts. 10 and 16.
#guard releaseAllowed true false == true
#guard releaseAllowed true true == false
#guard lessStringentPossible true false == true

/-! ## Third countries: Art. 11 -/

-- Chrysanthemum cuttings from a Kenyan grower, no equivalence decision yet.
def kenyaCuttings : Import := { decision := .pending, ensuredBeforeImport := true, notified := true, contractEvidenceKept := true }
#guard kenyaCuttings.allowed == true
#guard kenyaCuttings.art11_3Ok == true
#guard { kenyaCuttings with notified := false }.art11_3Ok == false
#guard { kenyaCuttings with ensuredBeforeImport := false }.allowed == false
#guard ({ decision := .equivalent } : Import).art11_3Ok == true
#guard ({ decision := .notEquivalent, ensuredBeforeImport := true } : Import).allowed == false

/-! ## Inspection and measures: Arts. 12 and 13 -/

#guard ({ professional := .random, freeAccess := true } : Regime).art12Ok == true
#guard ({ professional := .none, retail := .systematic, freeAccess := true } : Regime).art12Ok == false
#guard ({ professional := .systematic, freeAccess := false } : Regime).art12Ok == false
#guard art13Outcome false true == .correctiveAction
#guard art13Outcome false false == .prohibition
#guard art13Outcome true false == .compliant
#guard supplierMeasuresStay true false == true
#guard supplierMeasuresStay true true == false

/-! ## Trials and committees: Arts. 14, 17 and 18 -/

#guard Performer.privateLab.mayPerform == false
#guard Performer.underStateResponsibility.mayPerform == true
-- EUR 250 000 requested against EUR 200 000 of appropriations.
#guard contributionWithinAppropriations 25000000 20000000 == false
#guard Measure.schedule.procedure.periodMonths == 3
#guard Measure.labelRules.procedure.periodMonths == 1
#guard Measure.labelRules.procedure.decisionArticles == [4, 7]

/-! ## Dates and correlation: Arts. 19 and 20 -/

-- C-135/01: German measures still not in force on 1 July 1999.
#guard transposedInTime none true == false
#guard transposedInTime (some ⟨1999, 6, 30⟩) false == true
#guard transposedInTime (some ⟨2001, 3, 22⟩) true == false
-- Art. 20(2): Art. 10 of Directive 91/682 (labelling) reads as Art. 8; Art. 16 as Art. 11.
#guard readOldReference 10 == [8]
#guard readOldReference 16 == [11]

end EuLaw.Agriculture.OrnamentalPlants.Tests
