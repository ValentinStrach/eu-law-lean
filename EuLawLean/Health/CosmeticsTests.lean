import EuLawLean.Health.Cosmetics

/-!
# Tests: Cosmetic Products Regulation (EC) No 1223/2009

Illustrative products; concentrations in pcm (1 % = 1000). Annex entries are simplified
illustrations of the annex mechanics, not quotations of the lists, except phenoxyethanol
(Annex V, entry 29: maximum 1,0 %).
-/

namespace EuLaw.Health.Cosmetics.Tests

open EuLaw.Time EuLaw.Health.Cosmetics

-- Art. 2(1)(a), (2): a face cream, a toothpaste, a food supplement, an eye drop
def faceCream : Product := ⟨.externalParts, .applied, .keepingInGoodCondition⟩
def toothpaste : Product := ⟨.teethOrOralMucosa, .applied, .cleaning⟩
def supplement : Product := ⟨.externalParts, .ingested, .changingAppearance⟩
def eyeDrops : Product := ⟨.otherPart, .applied, .protecting⟩
def medicatedCream : Product := ⟨.externalParts, .applied, .other⟩

#guard isCosmeticProduct faceCream
#guard isCosmeticProduct toothpaste
#guard !isCosmeticProduct supplement
#guard !isCosmeticProduct eyeDrops
#guard !isCosmeticProduct medicatedCream

-- Art. 2(1)(k): nano titanium dioxide at 25 nm; a 150 nm pigment; a soluble 20 nm material
#guard isNanomaterial ⟨true, true, true, 25⟩
#guard isNanomaterial ⟨true, false, true, 100⟩
#guard !isNanomaterial ⟨true, true, true, 150⟩
#guard !isNanomaterial ⟨false, false, true, 20⟩
#guard !isNanomaterial ⟨true, true, false, 20⟩

-- Art. 2(1)(p)
#guard Outcome.serious .hospitalisation
#guard !Outcome.serious .minor

-- Art. 4: responsible person
def euMaker : SupplyFacts := { imported := false, manufacturerInEU := true }
def importedLipstick : SupplyFacts := { imported := true, manufacturerInEU := false }
def outsideMaker : SupplyFacts := { imported := false, manufacturerInEU := false }
def outsideMakerMandate : SupplyFacts :=
  { imported := false, manufacturerInEU := false, mandateAccepted := true }
def privateLabel : SupplyFacts :=
  { imported := true, manufacturerInEU := false, distributorOwnName := true }

#guard responsiblePerson euMaker == some .manufacturer
#guard responsiblePerson importedLipstick == some .importer
#guard responsiblePerson outsideMaker == none
#guard responsiblePerson outsideMakerMandate == some .mandatedPerson
#guard responsiblePerson privateLabel == some .distributor
#guard !hasResponsiblePerson outsideMaker

-- Art. 10: assessment by a toxicologist on 1 March 2026 for a placing on 1 June 2026
def assessment : SafetyAssessment := ⟨true, .toxicology, ⟨2026, 3, 1⟩, true⟩
#guard assessmentValid ⟨2026, 6, 1⟩ assessment
#guard !assessmentValid ⟨2026, 3, 1⟩ assessment
#guard !assessmentValid ⟨2026, 6, 1⟩ { assessment with assessor := .unqualified }

-- Art. 11: file kept until 15 May 2036 for a last batch on 15 May 2026
def pif : PIF := ⟨true, true, true, false, true⟩
#guard pifComplete false pif
#guard !pifComplete true pif
#guard pifRetentionEnd ⟨2026, 5, 15⟩ == ⟨2036, 5, 15⟩
#guard mustKeepPif (some ⟨2026, 5, 15⟩) ⟨2036, 5, 15⟩
#guard !mustKeepPif (some ⟨2026, 5, 15⟩) ⟨2036, 5, 16⟩
#guard mustKeepPif none ⟨2050, 1, 1⟩
-- 29 February last batch: retention ends on 28 February ten years later
#guard pifRetentionEnd ⟨2028, 2, 29⟩ == ⟨2038, 2, 28⟩

-- Art. 13: CPNP notification
def cpnp : Notification := ⟨⟨2026, 5, 20⟩, true, true, true, false⟩
#guard notificationOk ⟨2026, 6, 1⟩ true true false cpnp
#guard !notificationOk ⟨2026, 6, 1⟩ true true true cpnp
#guard !notificationOk ⟨2026, 5, 20⟩ true true false cpnp

-- Art. 14 and annex mechanics: phenoxyethanol (Annex V entry 29, maximum 1,0 %)
def phenoxyEntry : AnnexCondition := { maxConcPcm := some 1000 }
def phenoxy (c : Nat) : Ingredient :=
  { name := "PHENOXYETHANOL", concPcm := c, role := .preservative, annexV := [phenoxyEntry] }
#guard ingredientOk .leaveOn (phenoxy 800)
#guard ingredientOk .leaveOn (phenoxy 1000)
#guard !ingredientOk .leaveOn (phenoxy 1200)
-- a preservative not listed in Annex V
def unlistedPreservative : Ingredient :=
  { name := "NEW PRESERVATIVE", concPcm := 100, role := .preservative }
#guard !ingredientOk .rinseOff unlistedPreservative
-- an Annex III restriction for rinse-off products only, used in a leave-on product
def rinseOnly : AnnexCondition := { productType := some .rinseOff, maxConcPcm := some 2000 }
def restricted : Ingredient := { name := "SUBSTANCE R", concPcm := 1500, annexIII := [rinseOnly] }
#guard ingredientOk .rinseOff restricted
#guard !ingredientOk .leaveOn restricted
-- Preamble point 3: a listed UV-filter in nano form needs an entry covering nanomaterials
def uvEntry : AnnexCondition := { maxConcPcm := some 25000 }
def uvNanoEntry : AnnexCondition := { maxConcPcm := some 25000, coversNano := true }
def tio2 (nano : Bool) (entries : List AnnexCondition) : Ingredient :=
  { name := "TITANIUM DIOXIDE", concPcm := 10000, nano := nano, role := .uvFilter,
    annexVI := entries }
#guard ingredientOk .leaveOn (tio2 false [uvEntry])
#guard !ingredientOk .leaveOn (tio2 true [uvEntry])
#guard ingredientOk .leaveOn (tio2 true [uvEntry, uvNanoEntry])
-- Art. 14(1)(e)(ii): a UV-filter used as a non-UV ingredient above its Annex VI limit
def uvAsOther : Ingredient :=
  { name := "UV SUBSTANCE", concPcm := 30000, annexVI := [uvEntry] }
#guard !ingredientOk .leaveOn uvAsOther
-- Art. 14(1)(a) and Art. 17: Annex II substance, intended and as a trace
def leadAcetate : Ingredient := { name := "LEAD ACETATE", concPcm := 10, annexII := true }
#guard !ingredientOk .leaveOn leadAcetate
#guard ingredientOk .leaveOn { leadAcetate with unavoidableTrace := true }
#guard listedName (tio2 true []) == "TITANIUM DIOXIDE (nano)"

-- Art. 15: CMR substances
def cmr1B : Ingredient := { name := "CMR 1B", concPcm := 50, cmr := [.c1B] }
def cmr1BExc : Ingredient :=
  { cmr1B with foodSafety := true, noAlternative := true, knownExposure := true, sccsSafe := true }
def cmr2 : Ingredient := { name := "CMR 2", concPcm := 50, cmr := [.c2] }
def cmrMixed : Ingredient := { name := "MIXED", concPcm := 50, cmr := [.c2, .c1A], cat2SccsSafe := true }
#guard !ingredientOk .leaveOn cmr1B
#guard ingredientOk .leaveOn cmr1BExc
#guard !ingredientOk .leaveOn { cmr1BExc with knownExposure := false }
#guard !ingredientOk .leaveOn cmr2
#guard ingredientOk .leaveOn { cmr2 with cat2SccsSafe := true }
-- 1A in one class prevails over a favourable category 2 evaluation in another
#guard !ingredientOk .leaveOn cmrMixed

-- Annex V preamble point 2: formaldehyde warning
#guard !formaldehydeWarningRequired 10
#guard formaldehydeWarningRequired 11
#guard formaldehydeLabelOk 50 false true ⟨2024, 5, 1⟩ ⟨2026, 7, 31⟩
#guard !formaldehydeLabelOk 50 false true ⟨2024, 5, 1⟩ ⟨2026, 8, 1⟩
#guard !formaldehydeLabelOk 50 false true ⟨2024, 8, 1⟩ ⟨2025, 1, 1⟩
#guard formaldehydeLabelOk 50 true false ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩

-- Art. 16: nanomaterials
def nanoCream : NanoFacts := { containsNano := true }
#guard nanoNotifiedInTime nanoCream ⟨2026, 7, 1⟩ (some ⟨2026, 1, 1⟩)
#guard !nanoNotifiedInTime nanoCream ⟨2026, 7, 1⟩ (some ⟨2026, 1, 2⟩)
#guard nanoNotifiedInTime { nanoCream with annexIIIConform := true } ⟨2026, 7, 1⟩ none
#guard nanoNotifiedInTime { nanoCream with legacy := true } ⟨2012, 6, 1⟩ (some ⟨2013, 7, 11⟩)
#guard !nanoNotifiedInTime { nanoCream with legacy := true } ⟨2012, 6, 1⟩ (some ⟨2013, 7, 12⟩)
#guard nanoNotifiedInTime { containsNano := false } ⟨2026, 7, 1⟩ none

-- Art. 18: animal testing, C-592/14
def test2014Tox : AnimalTest := ⟨⟨2014, 5, 1⟩, .repeatedDoseToxicity, none, true, false⟩
def test2014ThirdCountry : AnimalTest := ⟨⟨2014, 5, 1⟩, .other, none, false, false⟩
def test2012Repro : AnimalTest := ⟨⟨2012, 5, 1⟩, .reproductiveToxicity, none, true, false⟩
#guard triggersMarketingBan test2014Tox
#guard !triggersMarketingBan test2014ThirdCountry
#guard triggersMarketingBan { test2014ThirdCountry with reliedOnForEU := true }
#guard !triggersMarketingBan test2012Repro
#guard triggersMarketingBan { test2012Repro with alternativeValidatedOn := some ⟨2011, 1, 1⟩ }
#guard !triggersMarketingBan { test2014Tox with derogation := true }
#guard marketingBanned [test2014ThirdCountry, test2014Tox]

-- Art. 19(1)(b), (c), (g)
#guard nominalContentRequired 50000 false false
#guard !nominalContentRequired 4000 false false
#guard !nominalContentRequired 50000 true false
#guard durabilityLabelOk 24 true ⟨true, false⟩
#guard !durabilityLabelOk 24 true ⟨false, true⟩
#guard durabilityLabelOk 30 true ⟨true, false⟩
#guard !durabilityLabelOk 31 true ⟨true, false⟩
#guard durabilityLabelOk 31 true ⟨false, true⟩
#guard durabilityLabelOk 36 false ⟨false, false⟩
#guard ingredientOrderOk [70000, 15000, 3000, 1000, 500, 800, 100]
#guard !ingredientOrderOk [70000, 3000, 15000]
#guard !ingredientOrderOk [70000, 500, 1000]
#guard ingredientOrderOk []

-- Art. 23
#guard mustNotify .distributor .hospitalisation
#guard !mustNotify .endUserOrHealthProfessional .death
#guard transmittedTo .distributor == [.otherAuthorities, .responsiblePerson]

-- Placing on the market: a day cream with a nano UV-filter (exempt under Art. 16(2))
def dayCream : Dossier :=
  { product := faceCream, supply := euMaker, safe := true, assessment := assessment, pif := pif,
    notification := some cpnp,
    nano := { containsNano := true, onlyArt14Regulated := true },
    productType := .leaveOn,
    ingredients := [phenoxy 800, tio2 true [uvNanoEntry]],
    durabilityMonths := 36, label := ⟨false, true⟩ }
#guard mayPlace ⟨2026, 6, 1⟩ dayCream
#guard !mayPlace ⟨2026, 6, 1⟩ { dayCream with ingredients := [phenoxy 800, cmr1B] }
#guard !mayPlace ⟨2026, 6, 1⟩ { dayCream with supply := outsideMaker }
#guard !mayPlace ⟨2026, 6, 1⟩ { dayCream with notification := none }
#guard !mayPlace ⟨2026, 6, 1⟩ { dayCream with tests := [test2014Tox] }
#guard !mayPlace ⟨2026, 6, 1⟩ { dayCream with label := ⟨true, false⟩ }

/-- Art. 15(2): a product with a CMR 1B substance under the exception, declared in the CPNP
def cpnpCmr : Notification := { cpnp with cmrDeclared := true }
def exceptionCream : Dossier :=
  { dayCream with ingredients := [phenoxy 800, cmr1BExc], notification := some cpnpCmr }
#guard mayPlace ⟨2026, 6, 1⟩ exceptionCream
#guard !mayPlace ⟨2026, 6, 1⟩ { exceptionCream with notification := some cpnp }

-- Non-vacuity witness for `mayPlace` (Arts. 3 to 19): a compliant product exists. -/
theorem mayPlace_witness : ∃ p d, mayPlace p d = true := ⟨⟨2026, 6, 1⟩, dayCream, by decide⟩

end EuLaw.Health.Cosmetics.Tests
