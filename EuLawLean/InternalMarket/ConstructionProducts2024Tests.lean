import EuLawLean.InternalMarket.ConstructionProducts2024

/-!
# Regulation (EU) 2024/3110 (new Construction Products Regulation): tests

Worked cases on 25 December 2026 and later through
`EuLaw.InternalMarket.ConstructionProducts2024`: application dates, scope, the regime of a
product family during the transition from Regulation 305/2011, declarations of performance and
conformity, CE marking, economic operators, the Annex IX systems and the simplified procedures.
-/

namespace EuLaw.InternalMarket.ConstructionProducts2024Tests

open EuLaw.Time EuLaw.InternalMarket.ConstructionProducts2024

/-! ## Application dates (Arts. 92, 96) -/

-- Art. 96: Art. 2 (scope) applied from entry into force on 7 January 2025.
#guard (Provision.art 2).appliesOn ⟨2025, 1, 7⟩ = true
-- Art. 96: Art. 13 (declaration) applied only from 8 January 2026.
#guard (Provision.art 13).appliesOn ⟨2025, 12, 31⟩ = false
#guard (Provision.art 13).appliesOn ⟨2026, 1, 8⟩ = true
-- Art. 96: Art. 5(7) early, Art. 5(8) (implementing act making a standard mandatory) not.
#guard (Provision.para 5 7).appliesFrom == ⟨2025, 1, 7⟩
#guard (Provision.para 5 8).appliesFrom == ⟨2026, 1, 8⟩
-- Art. 96: Annex IX (systems) early, Annex V (model declaration) from 2026.
#guard (Provision.annex 9).appliesFrom == ⟨2025, 1, 7⟩
#guard (Provision.annex 5).appliesFrom == ⟨2026, 1, 8⟩
-- Art. 96: on 25 December 2026 the penalties article does not yet apply.
#guard (Provision.art 92).appliesOn referenceDay = false
#guard (Provision.art 92).appliesOn ⟨2027, 1, 8⟩ = true
-- Art. 96: there is no Article 97.
#guard (Provision.art 97).appliesOn referenceDay = false

/-! ## Scope (Arts. 2, 3) -/

-- Art. 3(1): ready-mixed concrete supplied to the site for a foundation.
def concrete : Item := {}
#guard concrete.inScope = true
-- Art. 3(1): a cement additive that must first go into another product is not one itself.
def additive : Item := { needsPriorIntegration := true }
#guard additive.isConstructionProduct = false
-- Art. 2(1)(b): unless its manufacturer requests to be covered as a part or material.
#guard ({ additive with partOnRequest := true } : Item).inScope = true
-- Art. 2(2)(a): an escalator is outside.
#guard ({ liftOrEscalator := true } : Item).inScope = false
-- Art. 2(3): bricks exempted for La Reunion cannot bear the CE marking there.
#guard ({ outermostExempted := true } : Item).mayBearCE = false
#guard ({ outermostExempted := true } : Item).placedInUnion = false
-- Art. 3(17): a door set of frame, leaf and hinges from one supplier is a kit.
#guard isKit 3 true = true
#guard isKit 1 true = false
-- Art. 3(20), (25): reclaimed bricks cleaned only are used; steel beams re-rolled with an
-- essential transformation are remanufactured; never installed means new.
#guard status true false .checkCleanRepair == some .used
#guard status true false .transformEssential == some .remanufactured
#guard status false false .none == some .new
#guard status true true .none == none

/-! ## Regime of a product family (Art. 95) -/

-- Bricks under EN 771-1 listed under 305/2011, no implementing act yet: old regime in 2026.
def bricks : Family := {}
#guard bricks.regime referenceDay == .old
#guard bricks.mayOptIn referenceDay = false
-- A family whose standard is made mandatory on 1 March 2026: new rules from 1 March 2027,
-- voluntary use from the adoption.
def precast : Family := { implementingAct := some ⟨2026, 3, 1⟩ }
#guard precast.newRulesFrom == some ⟨2027, 3, 1⟩
#guard precast.regime referenceDay == .old
#guard precast.mayOptIn referenceDay = true
#guard precast.regime ⟨2027, 3, 1⟩ == .both
-- Art. 95(10): the old reference must be withdrawn by 1 March 2028.
#guard precast.withdrawalDeadline == some ⟨2028, 3, 1⟩
-- Once withdrawn on 1 December 2027, only the new regime remains.
def precastWithdrawn : Family :=
  { precast with old := { henWithdrawnOn := some ⟨2027, 12, 1⟩ } }
#guard precastWithdrawn.regime ⟨2027, 11, 30⟩ == .both
#guard precastWithdrawn.regime ⟨2027, 12, 1⟩ == .new
-- Art. 95(9): a later date set in the implementing act (1 January 2029) prevails.
def windows : Family :=
  { implementingAct := some ⟨2026, 6, 15⟩, laterDate := some ⟨2029, 1, 1⟩ }
#guard windows.newRulesMandatory ⟨2027, 6, 15⟩ = false
#guard windows.newRulesMandatory ⟨2029, 1, 1⟩ = true
-- A product with no old standard and no implementing act is outside both regimes.
#guard ({ old := { coveredByHEN := false } } : Family).regime referenceDay == .none
-- Arts. 94, 95(8): even a never-withdrawn old standard stops on 8 January 2040.
#guard bricks.regime ⟨2040, 1, 8⟩ == .none
-- Art. 95(4): an anchor with an old ETA may be placed until 9 January 2036 only.
def anchorOld : ConstructionProducts.Coverage := { coveredByHEN := false, conformsToETA := true }
#guard ({ old := anchorOld } : Family).regime ⟨2036, 1, 9⟩ == .old
#guard ({ old := anchorOld } : Family).regime ⟨2036, 1, 10⟩ == .none

/-! ## Declaration of performance and conformity (Arts. 13 to 16) -/

-- Art. 13(1): insulation boards covered by a mandatory performance standard.
def boards : Placing := {}
#guard boards.dopcRequired = true
#guard boards.mayBeMadeAvailable true false = false
#guard boards.mayBeMadeAvailable true true = true
-- Art. 13(2): a non-compliant product may not be made available even with a declaration.
#guard boards.mayBeMadeAvailable false true = false
-- Art. 13(1): a novel facade kit with only an ETA may, but need not, have a declaration.
def facadeKit : Placing := { performanceSpec := false, etaIssued := true }
#guard facadeKit.dopcRequired = false
#guard facadeKit.dopcPossible = true
-- Art. 14(b): hand-made lime mortar for a listed cathedral.
def limeMortar : Placing :=
  { usesExemption := true,
    facts := { heritage := true, nonSeries := true, protectedWorks := true,
               nationalRules := true } }
#guard limeMortar.dopcRequired = false
-- Art. 14(a): a staircase made in series is not exempt.
def seriesStair : Placing :=
  { usesExemption := true,
    facts := { customMade := true, nonSeries := false, specificOrder := true,
               singleWorkByManufacturer := true, nationalRulesAndSupervision := true } }
#guard seriesStair.dopcRequired = true
-- Art. 13(1), 7(2): product requirements set by a delegated act must also be verified.
#guard ({ productRequirements := true } : Placing).mustVerifyRequirements = true
-- Art. 15(3), (1): a declaration for a product subject to product requirements must say so.
#guard ({} : Declaration).valid true referenceDay = false
#guard ({ requirementsStatement := true } : Declaration).valid true referenceDay = true
-- Art. 15(3)(a): a declaration missing climate change total (point (a)) fails in 2026.
#guard ({ envDeclared := [1, 2, 3] } : Declaration).valid false referenceDay = false
-- Art. 15(3)(b): from 9 January 2030, points (e) to (m) as well.
def fullDecl : Declaration := { envDeclared := List.range 13 }
#guard fullDecl.valid false ⟨2030, 1, 9⟩ = true
#guard fullDecl.valid false ⟨2032, 1, 9⟩ = false
-- Art. 16(1): 500 bags to five sites need 500 copies; a pallet to one user needs one; none
-- where the declaration is in a digital product passport.
#guard copiesRequired 500 false false = 500
#guard copiesRequired 500 true false = 1
#guard copiesRequired 500 false true = 0
#guard supplyLawful (.copies 1) 40 true true = true
#guard supplyLawful (.copies 1) 40 false true = false
-- Art. 16(2): a website charging for access is not a lawful derogation.
#guard supplyLawful (.website {}) 40 false true = true
#guard supplyLawful (.website { freeOfCharge := false }) 40 false true = false
-- Art. 16(4): languages of the Member State are required.
#guard supplyLawful (.website {}) 40 false false = false

/-! ## CE marking (Arts. 17 to 19) -/

-- Arts. 17, 18: a system 4 product with all particulars.
def ce4 : CEMarking := {}
#guard ce4.lawful = true
-- Art. 18(3): affixed after placing on the market is unlawful.
#guard ({ beforePlacing := false } : CEMarking).lawful = false
-- Art. 18(2)(f): system 2+ needs the notified body number.
#guard ({ systems := [.s2plus] } : CEMarking).lawful = false
#guard ({ systems := [.s2plus], particulars := { bodyNumber := true } } : CEMarking).lawful
  = true
-- Art. 18(2)(c): a Chinese manufacturer must show its authorised representative.
#guard ({ particulars := { representativeNeeded := true } } : CEMarking).lawful = false
-- Art. 18(1): loose aggregates: on the accompanying documents when no label or packaging.
#guard ({ placement := .documents, productPossible := false,
          labelOrPackagingPossible := false } : CEMarking).lawful = true
#guard ({ placement := .documents } : CEMarking).lawful = false
-- Art. 18(2)(a): a used window deinstalled in 2019 and CE marked in 2026.
#guard yearDigits 2026 (some 2019) == [19, 26]
#guard yearDigits 2026 none == [26]
-- Art. 18(2): codes replaced by a carrier to a website declaration.
def webCodes : Particulars :=
  { typeCode := false, declarationCode := false, websiteCarrier := true }
#guard webCodes.complete false = true
#guard ({ typeCode := false } : Particulars).complete false = false
-- Art. 17(1): Art. 30 of Regulation 765/2008: affixed by a distributor is unlawful.
#guard ({ general := { affixedBy := .distributor } } : CEMarking).lawful = false
-- Art. 19(4): a brochure claim must already be in the declaration.
#guard claimAllowed false false = false
#guard claimAllowed false true = true

/-! ## Economic operators (Arts. 20 to 29) -/

-- Art. 20(4): a distributor supplied on 3 February 2027 keeps documents until 3 February 2037.
#guard retentionEnd ⟨2027, 2, 3⟩ == ⟨2037, 2, 3⟩
-- Art. 20(4): request received Friday 4 June 2027, 10 days end Monday 14 June 2027.
#guard presentationDeadline [] ⟨2027, 6, 4⟩ == (⟨2027, 6, 14⟩ : Date).toDays
-- Art. 22(12): four working days is late.
#guard riskNoticeTimely 3 = true
#guard riskNoticeTimely 4 = false
-- Art. 22(7): no deadline while the passport delegated act is not in force.
#guard dppDeadline none == none
#guard dppDeadline (some ⟨2027, 5, 1⟩) == some ⟨2028, 11, 1⟩
-- Art. 22(8): spare parts for 10 years, or 7 if the delegated act says so.
#guard sparePartsUntil ⟨2030, 6, 30⟩ none == ⟨2040, 6, 30⟩
#guard sparePartsUntil ⟨2030, 6, 30⟩ (some 7) == ⟨2037, 6, 30⟩
-- Art. 22(5): sealant without the professional label is deemed for consumers.
#guard deemedForConsumers false = true
-- Art. 23(1): a Turkish manufacturer without representative breaches; with one it complies.
#guard ({ appointed := false } : Mandate).lawful = false
#guard ({} : Mandate).lawful = true
#guard ({ manufacturerInUnion := true, appointed := false } : Mandate).lawful = true
-- Art. 23(2)(c): a mandate without the termination power is insufficient.
def noTermination : Mandate :=
  { tasks := [.keepDocuments, .provideInformation, .informRisk, .cooperate] }
#guard noTermination.lawful = false
-- Art. 24(2): an importer who did not see the technical documentation may not place.
def allButDoc : List Check :=
  [.ceMarking, .declaration, .identification, .instructions, .passport]
#guard mayProceed .importer false true allButDoc = false
#guard mayProceed .importer false true (.technicalDocumentation :: allButDoc) = true
-- Art. 24(9): selling to end users adds the importer details check.
#guard mayProceed .importer true true (.technicalDocumentation :: allButDoc) = false
-- Art. 25(2): a distributor checks the importer details.
#guard mayProceed .distributor false true allButDoc = false
#guard mayProceed .distributor false true (.importerDetails :: allButDoc) = true
-- Art. 27(2): a fulfilment centre checks CE, declaration and instructions.
#guard mayProceed .fulfilmentServiceProvider false true [.ceMarking, .declaration, .instructions]
  = true
-- Art. 26(1)(a): a DIY chain selling tiles under its own brand is a manufacturer.
#guard deemedManufacturer .distributor { ownName := true } = true
-- Art. 26(1)(c): an importer changing the declared use too.
#guard deemedManufacturer .importer { differentDeclaredUse := true } = true
-- Art. 26(3): a distributor adding a Polish translation is not.
#guard deemedManufacturer .distributor { translates := true } = false
-- Art. 26(2)(a): a reclamation yard placing used bricks covered by used-product rules is.
#guard deemedManufacturer .distributor { placesQualifyingUsed := true } = true
-- Art. 29(1): a Swiss web shop priced in euro targets the Union unless it excludes it.
#guard ({ memberStateCurrency := true } : Offer).targetsUnion = true
#guard ({ memberStateCurrency := true, excludesUnion := true } : Offer).targetsUnion = false
#guard ({} : Offer).targetsUnion = false
-- Art. 20(1): Chapter III applies to an ETA-based CE marked product even without new rules.
#guard chapterIIIApplies false true = true
#guard chapterIIIApplies false false = false

/-! ## Assessment and verification systems (Annex IX) and simplified procedures -/

-- Annex IX: structural steel (system 2+): the body certifies factory production control.
#guard deliverable .s2plus == some .fpcCertificate
#guard (bodyTasks .s2plus).contains .auditTesting = false
-- Annex IX, point 1: fire doors (system 1+) with audit testing.
#guard (bodyTasks .s1plus).contains .auditTesting = true
-- Annex IX, point 4: environmental validation (3+) issues a validation report.
#guard deliverable .s3plus == some .validationReport
-- Annex IX, point 6: system 4, no notified body, no deliverable.
#guard deliverable .s4 == none
#guard bodyTasks .s4 == []
-- Art. 10(2): reaction to fire in 1 and environment in 3+ combine the body tasks.
#guard (combinedBodyTasks [.s1, .s3plus]).contains .validation = true
#guard (combinedBodyTasks [.s1, .s3plus]).contains .auditTesting = false
-- Annex IX, point 7(e): with an ETA the system 1 body no longer assesses performance.
#guard (withETA true (bodyTasks .s1)).contains .performanceAssessment = false
-- Art. 59(1)(c): shared results need the other manufacturer's authorisation.
#guard art59Lawful .sharedResults true false = false
#guard art59Lawful .systemOfComponents true false = true
-- Art. 60: a micro-enterprise making clay pavers under system 3 may use the route.
#guard art60Available true .s3 = true
#guard art60Available false .s3 = false
#guard art60Available true .s2plus = false
-- Art. 61: open only where Art. 14(a) is met.
#guard art61Available seriesStair.facts = false
def bespokeStair : Ex14Facts :=
  { customMade := true, nonSeries := true, specificOrder := true,
    singleWorkByManufacturer := true, nationalRulesAndSupervision := true }
#guard art61Available bespokeStair = true

/-! ## Transitional rules for bodies and documents (Art. 95) -/

-- Art. 95(2): a 305/2011 notified body not re-designated is still notified on 8 January 2030
-- but not on 9 January 2030.
#guard deemedNotified true false ⟨2030, 1, 8⟩ = true
#guard deemedNotified true false ⟨2030, 1, 9⟩ = false
#guard deemedNotified true true ⟨2031, 1, 1⟩ = true
-- Art. 95(6): an ETA under an unlisted EAD becomes a request.
#guard treatedAsRequest false = true
-- Art. 95(7): an old test report serves if the type corresponds and the method is valid.
#guard oldDocumentUsable true true = true
#guard oldDocumentUsable true false = false
-- Art. 95(8): an old listed standard not withdrawn counts as a performance standard.
#guard treatedAsPerformanceStandard true false = true

end EuLaw.InternalMarket.ConstructionProducts2024Tests
