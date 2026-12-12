import EuLawLean.Agriculture.FruitPlants

/-!
# Tests for the marketing of fruit plant propagating material, Directive 2008/90/EC

Realistic cases for Annex I and scope (Art. 1), the categories (Art. 2(5) to (8)), the marketing
conditions and derogations (Art. 3), suppliers (Arts. 5, 6, 8), varieties (Art. 7), labelling and
local circulation (Arts. 9, 10), imports (Art. 12), follow-up (Art. 16) and dates (Arts. 19 to 23).
-/

namespace EuLaw.Agriculture.FruitPlants.Tests

open EuLaw.Time
open EuLaw.Agriculture.FruitPlants

/-! ## Annex I and scope -/

#guard annexI.length == 23
#guard Taxon.botanicalName .prunusAvium == "Prunus avium (L.) L."
#guard Taxon.isGenus .malus && !Taxon.isGenus .juglansRegia

-- An apple scion (Malus), a grapevine rootstock with nothing grafted, and a Pyrus scion grafted
-- onto a quince-like rootstock of another genus.
def appleScope : ScopeFacts := ⟨.listed .malus, false, false, false, false⟩
def vineScope : ScopeFacts := ⟨.other, false, false, false, false⟩
def graftedRootstock : ScopeFacts := ⟨.other, true, false, false, false⟩
-- Cherry trees for export: identified and isolated, or identified but mixed with domestic stock.
def exportIsolated : ScopeFacts := ⟨.listed .prunusAvium, false, true, true, true⟩
def exportMixed : ScopeFacts := ⟨.listed .prunusAvium, false, true, true, false⟩
-- A citrus hybrid.
def citrange : ScopeFacts := ⟨.hybrid .poncirus, false, false, false, false⟩

#guard inScope appleScope == true
#guard inScope vineScope == false
#guard inScope graftedRootstock == true
#guard inScope exportIsolated == false
#guard inScope exportMixed == true
#guard inScope citrange == true

/-! ## Marketing and suppliers (Arts. 2(9), 2(10), 5, 6) -/

-- A free transfer of scions to another nursery for commercial exploitation is marketing.
def freeScions : Transfer := ⟨false, true, true, false⟩
-- Moving plants between two fields of the same nursery is not.
def internalMove : Transfer := ⟨false, false, false, false⟩
#guard isMarketing freeScions == true
#guard isMarketing internalMove == false

-- A professional nursery; a garden centre selling only to amateurs; a hobby grower.
def nursery : Operator := ⟨true, [.producing, .marketing], false⟩
def gardenCentre : Operator := ⟨true, [.marketing], true⟩
def hobbyist : Operator := ⟨false, [.producing], true⟩
#guard registrationRequired nursery true == true
#guard registrationRequired gardenCentre true == false
#guard registrationRequired gardenCentre false == true
#guard registrationRequired hobbyist false == false
#guard recordsRequired nursery true true == true
#guard recordsRequired gardenCentre true true == false
-- Art. 6(3): a sale on 15 March 2026 is recorded until at least 15 March 2029.
#guard recordsKeptUntil ⟨2026, 3, 15⟩ == ⟨2029, 3, 15⟩
-- Art. 6(2): a regulated organism at 3 % where 0 % is allowed must be reported; an unregulated one
-- need not.
#guard mustReport true 0 300 == true
#guard mustReport false 0 300 == false
#guard mustReport true 100 100 == false

/-! ## Categories (Art. 2(5) to (8)) and Art. 3(1) -/

-- Pre-basic apple mother plant material.
def preBasicApple : Material :=
  ⟨.propagatingMaterial, true, none, false, true, false, [.basicMaterial], [.preBasic], true,
   true, true⟩
-- Basic budwood grafted from it, intended for certified material.
def basicBudwood : Material :=
  ⟨.propagatingMaterial, true, some .preBasic, false, true, false, [.certifiedPropagating],
   [.basic], true, true, true⟩
-- Certified maiden apple trees produced from basic budwood, intended for fruit production.
def certifiedTrees : Material :=
  ⟨.fruitPlant, true, some .basic, false, true, false, [.fruits], [.certified], true, true, true⟩
-- The same trees without official inspection: no longer certified, but CAC if they meet the CAC
-- requirements.
def cacTrees : Material :=
  ⟨.fruitPlant, false, some .basic, false, true, false, [.fruits], [.cac], false, true, true⟩
-- Certified rootstock seedlings raised from certified seed of rootstock material.
def rootstockSeedlings : Material :=
  ⟨.propagatingMaterial, false, some .certified, false, false, true, [.rootstocks, .fruitPlants],
   [.certified], true, true, true⟩
-- Strawberry runners lacking varietal purity.
def impureRunners : Material :=
  ⟨.propagatingMaterial, false, none, false, true, false, [.fruitPlants], [.cac], false, true, false⟩

#guard qualifies .preBasic preBasicApple == true
#guard qualifies .basic basicBudwood == true
#guard qualifies .certified certifiedTrees == true
#guard qualifies .preBasic certifiedTrees == false
#guard qualifies .certified cacTrees == false
#guard qualifies .cac cacTrees == true
#guard qualifies .certified rootstockSeedlings == true
#guard qualifies .cac impureRunners == false

#guard marketedCategory certifiedTrees (some .certified) == some .certified
-- A "basic" certificate for fruit plants is not valid under Art. 3(1)(b).
#guard marketedCategory certifiedTrees (some .basic) == none
#guard marketedCategory cacTrees none == some .cac
#guard marketedCategory impureRunners none == none

/-! ## Varieties (Art. 7) -/

-- A protected apple variety; an old cherry variety marketed since 1990 with a recognised
-- description; a strawberry variety first marketed on 30 September 2012 (not "before").
def protectedApple : Variety := ⟨false, true, false, false, false, none, false, false⟩
def oldCherry : Variety := ⟨false, false, false, false, false, some ⟨1990, 5, 1⟩, true, false⟩
def lateStrawberry : Variety := ⟨false, false, false, false, false, some ⟨2012, 9, 30⟩, true, false⟩
-- An amateur heritage pear of no intrinsic value with a recognised description.
def heritagePear : Variety := ⟨false, false, false, false, false, none, true, true⟩
-- A rootstock not belonging to a variety (e.g. a seedling rootstock of a species).
def seedlingRootstock : Variety := ⟨true, false, false, false, false, none, false, false⟩

#guard varietyAdmissible protectedApple == true
#guard commonlyKnown oldCherry == true
#guard commonlyKnown lateStrawberry == false
#guard varietyOk heritagePear .cac true true == true
#guard varietyOk heritagePear .cac false true == false
#guard varietyOk heritagePear .certified true true == false
#guard varietyOk seedlingRootstock .certified false false == true

def noGmo : Authorisations := ⟨false, false, false, false⟩
def gmoUnauthorised : Authorisations := ⟨true, false, false, false⟩
#guard mayBeRegistered ⟨true, true, none, false, noGmo⟩ == true
#guard mayBeRegistered ⟨false, false, some ⟨2005, 1, 1⟩, true, noGmo⟩ == true
#guard mayBeRegistered ⟨false, false, some ⟨2013, 1, 1⟩, true, noGmo⟩ == false
#guard mayBeRegistered ⟨true, true, none, false, gmoUnauthorised⟩ == false

/-! ## Whole offers (Arts. 1, 3, 7, 9, 10) -/

def noOptions : MemberStateOptions := ⟨false, false, false⟩
def allOptions : MemberStateOptions := ⟨true, true, true⟩
def officialLabel : Labelling := ⟨true, .officialCertification, false, false, false, false⟩
def supplierDoc : Labelling := ⟨true, .supplierDocument, true, true, false, false⟩
def retailInfo : Labelling := ⟨true, .productInformation, false, false, true, false⟩
def notLocal : LocalCirculation := ⟨false, false⟩
def localGrower : LocalCirculation := ⟨true, true⟩

-- Certified apple trees of a protected variety with an official label.
def certifiedOffer : Offer :=
  ⟨appleScope, certifiedTrees, some .certified, noGmo, none, protectedApple, false, false,
   officialLabel, notLocal⟩
-- The same trees sold as CAC with only an official label instead of a supplier's document.
def cacWrongDoc : Offer :=
  ⟨appleScope, cacTrees, none, noGmo, none, protectedApple, false, false, officialLabel, notLocal⟩
def cacRightDoc : Offer := { cacWrongDoc with labelling := supplierDoc }
-- Retail of CAC trees to amateurs with product information only.
def cacRetail : Offer := { cacWrongDoc with labelling := retailInfo }
-- Impure runners sold by a small local grower: Art. 10 does not lift Art. 3(1).
def localImpure : Offer :=
  ⟨appleScope, impureRunners, none, noGmo, none, protectedApple, false, false, retailInfo,
   localGrower⟩
-- Selection material of an unregistered variety authorised under Art. 3(4)(b).
def selectionDerog : Derogation := ⟨.selectionWork, true, true, true⟩
def selectionOffer : Offer :=
  ⟨appleScope, impureRunners, none, noGmo, some selectionDerog, lateStrawberry, false, false,
   retailInfo, notLocal⟩
-- The same, for unauthorised GM material.
def gmSelection : Offer := { selectionOffer with auth := gmoUnauthorised }
-- An excessive quantity under the derogation.
def bulkDerog : Offer :=
  { selectionOffer with derogation := some ⟨.trialsOrScience, true, true, false⟩ }

#guard verdict noOptions certifiedOffer == .allowed
#guard verdict noOptions cacWrongDoc == .prohibited
#guard verdict noOptions cacRightDoc == .allowed
#guard verdict noOptions cacRetail == .prohibited
#guard verdict allOptions cacRetail == .allowed
#guard verdict allOptions localImpure == .prohibited
#guard verdict noOptions selectionOffer == .allowed
#guard verdict allOptions gmSelection == .prohibited
#guard verdict noOptions bulkDerog == .prohibited
#guard verdict noOptions { certifiedOffer with scope := vineScope } == .outOfScope

/-! ## Third countries, control, committee and dates -/

-- Art. 12(2): national import conditions on 1 June 2025 and on 11 December 2026 (no extension),
-- and with a hypothetical extension to 31 December 2028.
#guard nationalImportRegime false none ⟨2025, 6, 1⟩ == true
#guard nationalImportRegime false none ⟨2025, 12, 31⟩ == true
#guard nationalImportRegime false none ⟨2026, 12, 11⟩ == false
#guard nationalImportRegime false (some ⟨2028, 12, 31⟩) ⟨2026, 12, 11⟩ == true
#guard nationalImportRegime true none ⟨2025, 6, 1⟩ == false

#guard followUp true false == .none
#guard followUp false true == .bringIntoCompliance
#guard followUp false false == .banMarketing
#guard supplierMeasuresInForce true true == false
#guard nationalMeasureAllowed ⟨true, false, true⟩ == true
#guard nationalMeasureAllowed ⟨true, false, false⟩ == false
#guard mayDelegate true false == false

#guard periodMonths (procedureFor .specificRequirements) == 3
#guard periodMonths (procedureFor .thirdCountries) == 1

-- Art. 21: material from a 2010 mother tree, certified in 2017, marketed in June 2018 and in
-- March 2019.
#guard transitionalMarketing ⟨2018, 6, 1⟩ ⟨2010, 4, 1⟩ ⟨2017, 3, 1⟩ true true == true
#guard transitionalMarketing ⟨2018, 12, 31⟩ ⟨2010, 4, 1⟩ ⟨2017, 3, 1⟩ true true == true
#guard transitionalMarketing ⟨2019, 3, 1⟩ ⟨2010, 4, 1⟩ ⟨2017, 3, 1⟩ true true == false
#guard transitionalMarketing ⟨2018, 6, 1⟩ ⟨2012, 9, 30⟩ ⟨2017, 3, 1⟩ true true == false
#guard repealedDirectiveApplies ⟨2012, 9, 29⟩ && !repealedDirectiveApplies ⟨2012, 9, 30⟩

-- Non-vacuity: the CAC category needs no official inspection.
example : qualifies .cac cacTrees = true ∧ cacTrees.officiallyInspected = false := by decide

end EuLaw.Agriculture.FruitPlants.Tests
