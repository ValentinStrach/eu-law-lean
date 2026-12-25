import EuLawLean.Agriculture.ForestReproductiveMaterial

/-!
# Tests for the FRM Regulation, Regulation (EU) 2026/1392

Worked cases for the dates and applicability (Arts. 31, 33, 37 to 39), scope (Art. 2), Annex VI,
approval of basic material (Arts. 4, 6, 15(4), 22, 23), the national register (Art. 15), the
marketing check (Arts. 5, 7, 10, 20, 21), operators (Arts. 10 to 12, 17), lots and mixing
(Art. 19), labels and documents (Art. 20), derogations (Arts. 24, 25), imports (Arts. 26, 27)
and the transitional rules (Art. 38). Percentages in basis points.
-/

namespace EuLaw.Agriculture.ForestReproductiveMaterialTests

open EuLaw.Time
open EuLaw.Agriculture.ForestReproductiveMaterial
open EuLaw.Agriculture.ForestReproductive (Category BasicType)

/-! ## Dates and applicability -/

-- Art. 39: published 26 June 2026, in force 16 July 2026, applicable 17 July 2031.
#guard inForce == ⟨2026, 7, 16⟩
#guard applies ⟨2026, 12, 24⟩ == false
#guard applies ⟨2031, 7, 16⟩ == false
#guard applies ⟨2031, 7, 17⟩ == true
#guard regimeOn ⟨2026, 12, 24⟩ == .directive1999
#guard regimeOn ⟨2032, 1, 1⟩ == .regulation
-- Art. 25(4) and 33(1): adaptation by 17 July 2032, reports 2036, 2041, 2046.
#guard art25AdaptationDeadline == ⟨2032, 7, 17⟩
#guard reportDue 0 == ⟨2036, 7, 17⟩
#guard reportDue 1 == ⟨2041, 7, 17⟩
#guard reportDue 2 == ⟨2046, 7, 17⟩

/-! ## Scope (Art. 2) and Annex VI -/

#guard (Taxon.species .fagusSylvatica).covered == true
#guard (Taxon.species .notListed).covered == false
-- Larix x eurolepis: covered through its listed parents, and an artificial hybrid.
#guard larixEurolepis.covered == true
#guard larixEurolepis.artificialHybrid == true
-- A natural hybrid of Quercus robur and Q. petraea is covered and not artificial.
#guard (Taxon.hybrid .quercusRobur .quercusPetraea false).artificialHybrid == false
-- A hybrid of a Populus species with an unlisted species is still covered (Art. 2(1)).
#guard (Taxon.hybrid .populusSpp .notListed true).covered == true
#guard Species.scientificName .pseudotsugaMenziesii == "Pseudotsuga menziesii (Mirb.) Franco"
-- Art. 2(4): exclusions.
#guard Use.excluded .forestry == false
#guard Use.excluded .ornamental == true
#guard Use.excluded (.exportOnly true) == true
#guard Use.excluded (.testingScienceSelection false) == false
-- Seed cleaning by an unregistered processor: not excluded; by a carrier: excluded.
#guard Use.excluded (.serviceContract true true true false false) == false
#guard Use.excluded (.serviceContract true true true false true) == true
-- Art. 2(3): a species marketed in two Member States may be added.
#guard annexIAdditionAllowed false 2 false == true
#guard annexIAdditionAllowed false 1 false == false
#guard annexIRemovalRequired false 1 false == true
-- Annex VI, the full table.
#guard annexVITable .seedSource .sourceIdentified == true
#guard annexVITable .seedSource .selected == false
#guard annexVITable .seedSource .tested == false
#guard annexVITable .stand .sourceIdentified == true
#guard annexVITable .stand .selected == true
#guard annexVITable .stand .qualified == false
#guard annexVITable .stand .tested == true
#guard annexVITable .seedOrchard .qualified == true
#guard annexVITable .parentsOfFamily .tested == true
#guard annexVITable .clone .selected == false
#guard annexVITable .clonalMixture .sourceIdentified == false
#guard reinspectionRequired .sourceIdentified == false
#guard reinspectionRequired .tested == true
#guard regionOfProvenanceRequired .selected == true
#guard regionOfProvenanceRequired .qualified == false

/-! ## Approval of basic material (Arts. 4, 6, 15(4), 22, 23) -/

def day : Date := ⟨2032, 3, 1⟩

-- A Douglas fir seed orchard approved by the authority for qualified FRM.
def orchard : Approval :=
  ⟨.seedOrchard, .qualified, .competentAuthority, .annex, true, true, some 4711, false⟩
#guard orchard.approved day == true
-- Art. 4(6): re-inspection shows the requirements are no longer met.
#guard { orchard with stillMet := false }.approved day == false
-- Annex VI: a seed orchard cannot be approved for selected FRM.
#guard { orchard with category := .selected }.approved day == false

-- Art. 23: a clone provisionally approved for tested FRM on 1 March 2032.
def clone : Approval :=
  ⟨.clone, .tested, .competentAuthority, .provisional ⟨2032, 3, 1⟩ true, false, true, some 88,
    false⟩
#guard clone.approved ⟨2042, 3, 1⟩ == true
#guard clone.approved ⟨2042, 3, 2⟩ == false
#guard { clone with basis := .provisional ⟨2032, 3, 1⟩ false }.approved day == false

-- Art. 22: a Nordic seed source approved by an authorised operator.
def nordic : Approval :=
  ⟨.seedSource, .sourceIdentified, .art22Operator true true true true, .annex, true, true,
    some 5, false⟩
#guard nordic.approved day == true
-- Without the remoteness condition (Art. 22(1)(c)) the operator may not approve.
#guard { nordic with approver := .art22Operator true true true false }.approved day == false

-- Art. 6: conservation stand approved by an authorised operator, for conservation only.
def conservationStand : Approval :=
  ⟨.stand, .selected, .conservationOperator true, .annex, true, true, some 9, true⟩
#guard conservationStand.approved day == true
#guard { conservationStand with conservationPurpose := false }.approved day == false

-- Art. 15(4): a stand in a Directive register since 2015 is registered without procedure.
def oldStand : Approval :=
  ⟨.stand, .sourceIdentified, .competentAuthority, .grandfathered ⟨2015, 5, 4⟩, false, true,
    some 12, false⟩
#guard oldStand.approved day == true
#guard grandfathered (some ⟨2031, 7, 16⟩) == true
#guard grandfathered (some ⟨2031, 7, 17⟩) == false
#guard grandfathered none == false

/-! ## National register (Art. 15(3)) -/

def entry : RegisterEntry :=
  ⟨"Picea abies Karst.", .selected, .stand, 301, .regionAndPosition, 12, 2, false, false⟩
#guard entry.ok == true
#guard { entry with location := .exactPositions }.ok == false
-- A tested clone needs exact positions, the GM indication and the place of production.
def testedEntry : RegisterEntry :=
  ⟨"Populus spp.", .tested, .clone, 302, .exactPositions, 1, 1, true, true⟩
#guard testedEntry.ok == true
#guard { testedEntry with gmIndication := false }.ok == false
#guard { testedEntry with placeOfProduction := false }.ok == false

/-! ## Marketing (Arts. 5, 7, 10, 20, 21) -/

-- A delivered seed lot of selected Fagus sylvatica in September 2031.
def beech : Consignment where
  date := ⟨2031, 9, 15⟩
  use := .forestry
  taxon := .species .fagusSylvatica
  category := .selected
  basicType := .stand
  basicApproved := true
  gm := .conventional
  form := .seedLot
  stage := .delivered
  label := some .competentAuthority
  codesReferenced := true
  operatorDocument := true
  qualityPestsOk := true
  plantHealthOk := true
  seedInfo := some ⟨some (9600, 50, 350), true, true, true, false⟩
  smallQuantity := false
  firstBuyer := false
  sealed := true
  recalcitrant := false
  operatorEstablished := true
  operatorRegistered := true
  temporaryAuthorisation := false

#guard verdict beech == .permitted
-- The same lot on 24 December 2026: the Regulation does not yet apply.
#guard verdict { beech with date := ⟨2026, 12, 24⟩ } == .notYetApplicable
#guard verdict { beech with label := none } == .refused .noOfficialLabel
-- A lot held and offered for sale only needs the code references and no document.
#guard verdict { beech with stage := .heldForSale, label := none, operatorDocument := false } ==
  .permitted
#guard verdict { beech with operatorDocument := false } == .refused .noOperatorDocument
#guard verdict { beech with label := some (.operator false) } == .refused .noOfficialLabel
#guard verdict { beech with label := some (.operator true) } == .permitted
#guard verdict { beech with sealed := false } == .refused .notSealed
def fresh : SeedInfo := ⟨some (9600, 50, 350), false, true, false, false⟩
#guard verdict { beech with seedInfo := some fresh } == .refused .seedInformation
-- Art. 5(5): first buyer before the germination result.
#guard verdict { beech with seedInfo := some fresh, firstBuyer := true } == .permitted
#guard verdict { beech with operatorRegistered := false } == .refused .operatorNotRegistered
#guard verdict { beech with qualityPestsOk := false } == .refused .qualityPests
#guard verdict { beech with basicType := .seedSource } == .refused .categoryNotAllowed
#guard verdict { beech with use := .exportOnly true } == .excluded
#guard verdict { beech with taxon := .species .notListed } == .nationalMeasures

-- Planting stock of Larix x eurolepis: not as source-identified, but as qualified from a
-- seed orchard.
def larch : Consignment :=
  { beech with taxon := larixEurolepis, form := .plantingStock, category := .sourceIdentified,
               seedInfo := none }
#guard verdict larch == .refused .categoryNotAllowed
#guard verdict { larch with category := .qualified, basicType := .seedOrchard } == .permitted
-- Art. 7: a temporary authorisation relaxes the category rule.
#guard verdict { larch with temporaryAuthorisation := true } == .permitted
-- Art. 5(2)(d): a category 1 NGT poplar clone, declared, as tested.
def poplar : Consignment :=
  { beech with taxon := .species .populusSpp, form := .partsOfPlants, basicType := .clone,
               category := .tested, gm := .ngt1 true, seedInfo := none }
#guard verdict poplar == .permitted
#guard verdict { poplar with gm := .ngt1 false } == .refused .gmNotAllowed
#guard verdict { poplar with category := .qualified } == .refused .gmNotAllowed
-- Art. 5(2)(c): a GMO not authorised for cultivation, even under Art. 7.
#guard verdict { poplar with gm := .gmo false true, temporaryAuthorisation := true } ==
  .refused .gmNotAllowed
#guard verdict { poplar with gm := .ngt2 true true } == .permitted
#guard verdict { poplar with gm := .ngt2 true false } == .refused .gmNotAllowed
-- Art. 21: recalcitrant acorns need no seal.
#guard packagingOk .seedLot false true == true
#guard packagingOk .otherSeedUnits false false == false
#guard packagingOk .plantingStock false false == true
-- Art. 7(1)(a): at most 12 months.
#guard art7DurationOk ⟨2032, 1, 1⟩ ⟨2033, 1, 1⟩ == true
#guard art7DurationOk ⟨2032, 1, 1⟩ ⟨2033, 1, 2⟩ == false
-- Art. 5(3): an artificial hybrid seed lot needs the hybrid percentage.
#guard seedInfoOk true false false ⟨some (9600, 50, 350), true, true, true, false⟩ == false
#guard seedInfoOk true true false ⟨some (9600, 50, 350), false, true, false, false⟩ == true
#guard purityOk (some (9600, 50, 300)) == false
#guard firstBuyerDerogation true true false == false

/-! ## Professional operators (Arts. 10 to 12, 17) -/

#guard operatorOk true [1, 2] [1, 2, 3] true == true
#guard operatorOk true [1, 4] [1, 2, 3] true == false
-- Art. 10(4): a document of 3 March 2032 is kept until at least 31 December 2042.
#guard retentionUntil ⟨2032, 3, 3⟩ == ⟨2042, 12, 31⟩
-- Art. 17(7): consignment of 3 March 2032, records until 3 March 2042.
#guard Date.ofDays (consignmentRecordsUntil ⟨2032, 3, 3⟩) == ⟨2042, 3, 3⟩
-- Art. 11(1): an operator asking for sampling and testing, qualified for both.
def nursery : Art11Application := ⟨true, (false, true, true), (false, true, true), true, true⟩
#guard nursery.eligible == true
#guard { nursery with qualified := (false, true, false) }.eligible == false
#guard { nursery with asked := (false, false, false) }.eligible == false
-- Art. 12: corrective action by 30 June 2033.
#guard art12Status false none ⟨2033, 6, 30⟩ ⟨2033, 6, 1⟩ == .correctiveActionPending
#guard art12Status false (some ⟨2033, 6, 20⟩) ⟨2033, 6, 30⟩ ⟨2033, 8, 1⟩ == .maintained
#guard art12Status false (some ⟨2033, 7, 5⟩) ⟨2033, 6, 30⟩ ⟨2033, 8, 1⟩ ==
  .withdrawnOrModified
#guard art12Status false none ⟨2033, 6, 30⟩ ⟨2033, 7, 1⟩ == .withdrawnOrModified
-- Art. 17(3): provisional label without a collection date.
#guard (ProvisionalLabel.ok ⟨some 4711, some ⟨2032, 10, 2⟩, "Sylva Seeds", 350⟩) == true
#guard (ProvisionalLabel.ok ⟨some 4711, none, "Sylva Seeds", 350⟩) == false
#guard CertEvent.notificationRequired .mixing == true
#guard CertEvent.refersToEarlier .importation == true
#guard CertEvent.refersToEarlier .harvest == false

/-! ## Lots and mixing (Art. 19) -/

def lotA : Lot :=
  ⟨1, 7, .sourceIdentified, .seedSource, .unit 10, 3, .nonIndigenous, .seed, [2031]⟩
def lotB : Lot := ⟨2, 7, .sourceIdentified, .stand, .unit 11, 3, .unknown, .seed, [2032]⟩

-- Art. 19(3)(c), (d): seed source with stand, non-indigenous with unknown, region code.
#guard (mix lotA lotB 3).map (·.basicType) == some .seedSource
#guard (mix lotA lotB 3).map (·.origin) == some .unknown
#guard (mix lotA lotB 3).map (·.ref) == some (.region 3)
#guard (mix lotA lotB 3).map (·.years) == some [2031, 2032]
-- Different regions of provenance: refused.
#guard mix lotA { lotB with region := 4 } 3 == none
-- Two qualified lots from different units: refused; same unit, two years: allowed.
def lotQ : Lot := ⟨5, 7, .qualified, .seedOrchard, .unit 20, 3, .unknown, .seed, [2031]⟩
#guard mix lotQ { lotQ with ref := .unit 21 } 6 == none
#guard (mix lotQ { lotQ with years := [2033] } 6).map (·.ref) == some (.unit 20)
-- Mixing autochthonous with non-indigenous material: origin not determined.
#guard mix { lotA with origin := .autochthonous } lotB 3 == none
#guard (propagate lotQ 9).category == .qualified

/-! ## Official label and document (Art. 20) -/

def label : OfficialLabel :=
  ⟨77, [.production], 4711, "Populus spp.", .tested, .unit 88, true, some 1234, true, true⟩
#guard labelOk .tested true label == true
-- "provisionally approved" omitted, or used without a provisional approval.
#guard labelOk .tested true { label with provisionallyApproved := false } == false
#guard labelOk .tested false label == false
#guard labelOk .tested true { label with operatorCode := none } == false
def doc : OperatorDocument :=
  ⟨true, 2000, true, some ⟨2032, 4, 1⟩, some 55, true,
    some ⟨some (9600, 50, 350), false, true, false, false⟩⟩
-- A small quantity of seed: germination items not required.
#guard documentOk true false true doc == true
#guard documentOk true false false doc == false
#guard documentOk false false false { doc with recipient := false } == false

/-! ## Derogations and imports (Arts. 24 to 27) -/

#guard experimentAllowed 2 == true
#guard experimentAllowed 1 == false
def request : Art25Request := ⟨true, true, false, true, true, true, true⟩
#guard request.grantable == true
#guard { request with environment := false }.grantable == false
def shipment : ImportCase := ⟨true, false, true, true, true, true⟩
#guard importAllowed shipment == true
#guard importAllowed { shipment with priorNotice := false } == false
#guard importAllowed { shipment with equivalence := false } == false
#guard importAllowed { shipment with equivalence := false, temporaryDerogation := true } == true
#guard art26TemporaryPossible 1 true true == true
#guard art26TemporaryPossible 0 true true == false

/-! ## Penalties and transitional rules (Arts. 34, 38) -/

#guard art34FloorMet 50000 80000 false == false
#guard art34FloorMet 90000 80000 false == true
-- Art. 38: oak seedlings produced in 2030 under the Directive, sold in 2033 with the label.
#guard oldStockMarketable ⟨2030, 11, 1⟩ oldStockStatement == true
#guard oldStockMarketable ⟨2030, 11, 1⟩ "FRM" == false
#guard directiveCertificateUsable ⟨2030, 11, 1⟩ .directive == true
#guard directiveCertificateUsable ⟨2030, 11, 1⟩ .national == false

end EuLaw.Agriculture.ForestReproductiveMaterialTests
