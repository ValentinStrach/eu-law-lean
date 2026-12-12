import EuLawLean.Climate.CarbonCertification

/-! # Regulation 2024/3012. Quality criteria and independent verification -/

namespace EuLaw.Climate.CarbonRemovals.Cases

open EuLaw.Time

-- Art. 1. Scope and criteria for the specific ETS exception.
#guard entryIntoForce == ⟨2024, 12, 26⟩
#guard !Source.outsideEts.inScope false
#guard !Source.etsOther.inScope true
#guard !(Source.etsBiofuelCapture true false).inScope true
#guard !(Source.etsBiofuelCapture false true).inScope true
#guard (Source.etsBiofuelCapture true true).inScope true
#guard !(Source.etsBiofuelCapture true true).inScope false

-- Art. 2 and Art. 9(1). Boundaries for groups and activity periods.
#guard !(Applicant.group 1 true true true).ready
#guard (Applicant.group 2 true true true).ready
#guard !(Applicant.group 2 true true false).ready
#guard !(Activity.farming true 4 true).supports .sequestration
#guard (Activity.farming true 5 true).supports .sequestration
#guard (Activity.farming true 5 false).supports .soil
#guard !(Activity.farming true 5 false).supports .sequestration
#guard !(Activity.product true 34 true true).supports .product
#guard (Activity.product true 35 true true).supports .product
#guard !(Activity.product true 35 false true).supports .product
#guard !(Activity.product true 35 true false).supports .product
#guard !(Activity.permanent true true true false).supports .permanent
#guard !(Activity.permanent true true false true).supports .product

-- Hypothetical findings for a qualifying project, without asserting that any
-- particular scheme has obtained recognition.
private def day : Date := ⟨2030, 5, 1⟩
private def assessor : Body := ⟨true, true, false, true, true, false, false, true⟩
private def verified : Verification :=
  ⟨assessor, true, true, true, true, true, true, true⟩
private def project : Project where
  inUnion := true
  source := .outsideEts
  applicant := .operator
  activity := .permanent true true false false
  claim := .permanent ⟨-2500, -10000, 3000⟩
  methodApplicableAndUsed := true
  quantification := ⟨true, true, true, true, true, false⟩
  baseline := .standardised true true
  beyondStatutory := false
  incentiveNecessary := false
  safeguards := ⟨true, true, true, true, true, false, false, true, true⟩
  sustainability := ⟨true, true, false, false, false⟩

-- Art. 3, Art. 4(12), Arts. 5-10. An adequate net amount cannot cure a
-- missing monitoring condition, professional conflict or missing audit.
#guard project.eligible verified day
#guard !project.eligible verified ⟨2024, 12, 25⟩
#guard !project.eligible {verified with qualityConfirmed := false} day
#guard !project.eligible {verified with participatesInRecognisedScheme := false} day
#guard !project.eligible {verified with body := {assessor with operatorOrOwnershipLink := true}} day
#guard project.eligible {verified with body :=
    {assessor with accreditedForScope := false, recognisedForScope := true}} day
#guard !({project with methodApplicableAndUsed := false} : Project).eligible verified day
#guard !({project with activity := .permanent true true false true} : Project).quality
#guard !({project with claim := .permanent ⟨-1000, -4000, 3000⟩} : Project).quality
#guard !({project with baseline := .specific true true false} : Project).quality
#guard !({project with quantification := {project.quantification with
    uncertaintyReported := false}} : Project).quality
#guard !({project with sustainability := {project.sustainability with
    claimsBeyondMinimum := true}} : Project).quality

-- Art. 4(4), (13) and Art. 7(2). Additional requirements only for farming.
private def farm : Farming where
  removals := ⟨{}, {co2 := -3000}⟩
  soil := ⟨⟨{co2 := 1000}, {}⟩, ⟨{}, {}⟩⟩
  lifecycle := {co2 := 500}
  shareForRemovals := 400
  shareForSoil := 100

private def group : Project := {project with
  applicant := .group 3 true true true
  activity := .farming true 5 true
  claim := .jointSoil farm
  quantification := {project.quantification with tierThreeInventoryCompatible := true}
  sustainability := {project.sustainability with biodiversityAndEcosystemsBenefit := true}}

#guard group.eligible verified day
#guard !({group with activity := .farming true 5 false} : Project).quality
#guard !({group with sustainability := project.sustainability} : Project).quality
#guard !({group with quantification := project.quantification} : Project).quality
#guard ({group with quantification := {project.quantification with
    tierThreeFeasible := false}} : Project).quality
#guard ({group with claim := .sequestration farm} : Project).quality
#guard !({group with
  claim := .sequestration farm
  sustainability := project.sustainability} : Project).quality

end EuLaw.Climate.CarbonRemovals.Cases
