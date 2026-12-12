import EuLawLean.Climate.PermanentCCU

/-! # Cases for Delegated Regulation (EU) 2024/2620 on permanent chemical binding -/

namespace EuLaw.Climate.PermanentCCUTests

open EuLaw.Climate.PermanentCCU EuLaw.Time

private def paver : Product := { use := .concrete, mineralCarbonate := true, placedOnMarket := true, forPermanentIncorporationInWorks := true }
private def plant : Process := ⟨.co2, true, true, true, true, .carbonDerivedFromCO2⟩
private def bound : CarbonBalance :=
  { grossKg := 1280, presentBeforeKg := 215, naturallyAbsorbedAfterKg := 45, otherUnattributableKg := 20 }
private def oct23 : Date := ⟨2024, 10, 23⟩
private def oct24 : Date := ⟨2024, 10, 24⟩
private def jan1 : Date := ⟨2025, 1, 1⟩

-- Art. 5. The product test opens on the twentieth day after OJ publication.
#guard entryIntoForce == oct24
#guard assess oct23 paver plant (some bound) == .outsidePeriod
#guard assess oct24 paver plant (some bound) == .recognised 1000

-- Art. 3(2), Annex (a)-(d). Both permitted uses of aggregates and all binder types.
#guard ([.unboundAggregate, .aggregateInMineralProduct, .cementConstituent, .limeConstituent,
  .otherHydraulicBinderConstituent, .concrete, .brick, .tile, .otherMasonryUnit] : List ProductUse).all
    fun u => ({ paver with use := u } : Product).listed
#guard !({ paver with use := .aggregateInNonMineralProduct } : Product).listed
#guard !({ paver with mineralCarbonate := false } : Product).listed
#guard !({ paver with placedOnMarket := false } : Product).listed
#guard !({ paver with forPermanentIncorporationInWorks := false } : Product).listed

-- Precipitated calcium carbonate for paper coating or fertiliser is not a listed use.
private def paperFiller : Product := { paver with use := .other, forPermanentIncorporationInWorks := false }
#guard assess jan1 paperFiller plant (some bound) == .notEligible
#guard assess jan1 { paver with use := .other } plant (some bound) == .notEligible

-- Arts. 1-3. Natural carbonation, physical entrapment, other gases or mere use of an
-- already carbon-containing feedstock cannot pass as utilisation of captured CO2.
#guard assess jan1 paver { plant with activelyControlled := false } (some bound) == .notEligible
#guard assess jan1 paver { plant with utilisedAsFeedstock := false } (some bound) == .notEligible
#guard assess jan1 paver { plant with allowsMeasurementAndDetermination := false } (some bound) == .notEligible
#guard assess jan1 paver { plant with capturedByTechnologyFromETSActivity := false } (some bound) == .notEligible
#guard assess jan1 paver { plant with gas := .ch4 } (some bound) == .notEligible
#guard assess jan1 paver { plant with binding := .physicalRetention } (some bound) == .notEligible
#guard assess jan1 paver { plant with binding := .noCO2Intermediate } (some bound) == .notEligible
#guard assess jan1 paver { plant with binding := .transformedCO2 } (some bound) == .recognised 1000
#guard assess jan1 paver plant none == .amountUndetermined
#guard assess jan1 paver plant (some { bound with grossKg := 279 }) == .amountUndetermined
#guard assess jan1 paver plant (some { bound with grossKg := 280 }) == .recognised 0

-- MRR Art. 49a(1) from reporting year 2025. Product recognition already exists in 2024.
-- 1,000 kg newly bound with non-zero-rated carbon in the ratio 2:3 of the total.
#guard installationDeductionKg ⟨2024, 12, 31⟩ paver plant (some bound) true ⟨2, 1⟩ == none
#guard installationDeductionKg jan1 paver plant (some bound) true ⟨2, 1⟩ == some (2000 / 3)
#guard installationDeductionKg jan1 paver plant (some bound) true ⟨0, 40⟩ == some 0
#guard installationDeductionKg jan1 paver plant none true ⟨0, 40⟩ == some 0
#guard installationDeductionKg jan1 paver plant (some bound) true ⟨40, 0⟩ == some 1000
#guard installationDeductionKg jan1 paver plant (some bound) true ⟨0, 0⟩ == none
#guard installationDeductionKg jan1 paver plant none true ⟨40, 0⟩ == none
#guard installationDeductionKg jan1 paver plant (some bound) false ⟨40, 0⟩ == some 0
#guard installationDeductionKg jan1 paperFiller plant (some bound) true ⟨40, 0⟩ == some 0

-- Arts. 2(6)-(7), 3(1)(b) and 4(2). A proposed product can have a durable building
-- use and a benign disposal pathway, yet also face routine incineration after discard.
private def retained : Pathway := ⟨true, false⟩
private def durable : Lifecycle := ⟨retained, retained, [retained], true⟩
private def incinerated : Lifecycle := { durable with otherNormalPaths := [retained, ⟨true, true⟩] }
#guard assess jan1 { paver with additionalNormalPaths := [retained] } plant (some bound) == .recognised 1000
#guard assess jan1 { paver with additionalNormalPaths := [retained, ⟨true, true⟩] } plant (some bound) == .notEligible
#guard durable.permanent
#guard !incinerated.permanent
#guard !({ durable with typicalUse := ⟨false, false⟩ } : Lifecycle).permanent
#guard !({ durable with allNormalPathsIdentified := false } : Lifecycle).permanent

private def request : UpdateRequest := ⟨true, true, plant, durable, true⟩
private def review : Review := ⟨true, true, true, [request], false, false, true, true⟩
#guard request.mustConsider
#guard !({ request with lifecycle := incinerated } : UpdateRequest).mustConsider
#guard !({ request with fromCompetentAuthority := false } : UpdateRequest).mustConsider
#guard !({ request with evidenceDulySupportsFindings := false } : UpdateRequest).mustConsider

-- Art. 4. Consideration need not result in amendment. Both the results and relevant
-- documentation must be public, including when a review confirms the existing list.
#guard review.compliant
#guard !({ review with requests := [{ request with takenIntoAccount := false }] } : Review).compliant
#guard !({ review with updateNecessary := true } : Review).compliant
#guard ({ review with updateNecessary := true, annexUpdated := true } : Review).compliant
#guard !({ review with relevantDocumentationPublic := false } : Review).compliant
#guard !({ review with resultsPublic := false } : Review).compliant
#guard !({ review with consideredMonitoringReportingVerificationImprovements := false } : Review).compliant

end EuLaw.Climate.PermanentCCUTests
