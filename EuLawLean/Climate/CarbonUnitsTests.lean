import EuLawLean.Climate.CarbonUnits

/-! # Regulation 2024/3012. Issuance, double counting and monitoring -/

namespace EuLaw.Climate.CarbonRemovals.RegistryTests

open EuLaw.Time

-- Art. 9(3) and Art. 12. Hypothetical complete re-certification of 2.5 t CO2e.
private def project : Project where
  inUnion := true
  source := .outsideEts
  applicant := .operator
  activity := .permanent true true false false
  claim := .permanent ⟨0, -3000, 500⟩
  methodApplicableAndUsed := true
  quantification := ⟨true, true, true, true, false, false⟩
  baseline := .specific true true false
  beyondStatutory := true
  incentiveNecessary := true
  safeguards := ⟨true, true, true, true, true, false, false, false, false⟩
  sustainability := ⟨true, true, false, false, false⟩

private def body : Body := ⟨true, false, true, true, true, false, false, true⟩
private def day : Date := ⟨2028, 12, 14⟩
private def launch : Option Date := some ⟨2028, 12, 15⟩
private def request : Request where
  project := project
  verification := ⟨body, true, true, true, true, true, true, true⟩
  certificate := .updated ⟨2028, 10, 31⟩ ⟨2028, 11, 12⟩ day ⟨2029, 12, 14⟩
  certifiedQuantity := 2
  scheme := 8
  output := 21
  serial := 301
  registry := .scheme 8
  monitoringEnded := false
  storageProven := false

private def first : Entry := ⟨301, 21, .permanent, .available⟩
private def second : Entry := ⟨302, 21, .permanent, .available⟩
private def migrated : Request := {request with registry := .union, serial := 302}
#guard issuer 8 launch day == .scheme 8
#guard issuer 8 launch ⟨2028, 12, 15⟩ == .union
#guard issuer 8 none registryDeadline == .scheme 8
#guard issue [] request launch day == some [first]
#guard issue [] {request with certificate := .initial} launch day == none
#guard issue [] request launch ⟨2028, 12, 13⟩ == none
#guard issue [] migrated launch day == none
#guard issue [] request launch registryDeadline == none
#guard issue [] migrated launch ⟨2029, 12, 15⟩ == none
#guard issue [first] migrated launch registryDeadline == some [second, first]
#guard issue [first] {migrated with serial := 301} launch registryDeadline == none
#guard issue [first] {migrated with certifiedQuantity := 1} launch registryDeadline == none
#guard issue [first, second] {migrated with serial := 303, certifiedQuantity := 3} launch registryDeadline == none
#guard issue [{first with status := .cancelled}, second]
  {migrated with serial := 303} launch registryDeadline == none
#guard alreadyIssued [first, second] 21 .soil == 0
#guard withinAmount 1 2000
#guard !withinAmount 1 1999

-- Art. 1(2), Art. 12(4)-(5). A single holder and no external compliance use.
private def assigned : Entry := ⟨401, 75, .sequestration, .allocated 21⟩
#guard assigned.usableBy 21 .unionObjectives
#guard !assigned.usableBy 22 .unionObjectives
#guard !assigned.usableBy 21 .internationalCompliance
#guard !assigned.usableBy 21 .thirdPartyNdc
#guard !(assigned.closeMonitoring false).usableBy 21 .unionObjectives
#guard (assigned.closeMonitoring true).usableBy 21 .unionObjectives
#guard !expires .soil true false
#guard !expires .permanent true false
#guard expires .product true false
#guard !expires .product false false

-- Art. 6(5). Deemed release and registry expiry are different tests. The
-- historical label alone cannot establish continued compliance.
#guard deemedReleased .permanent true false false
#guard !deemedReleased .permanent true false true
#guard deemedReleased .product true false false
#guard !deemedReleased .sequestration true true false
#guard !deemedReleased .soil true false false

end EuLaw.Climate.CarbonRemovals.RegistryTests
