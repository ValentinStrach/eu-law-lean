import EuLawLean.Security.ExplosivesPrecursors

/-!
# Tests for the Explosives Precursors Regulation 2019/1148 (`EuLawLean.Security.ExplosivesPrecursors`)

Realistic cases on scope and definitions (Arts. 2 and 3, Annexes I and II), the restriction and
licensing (Arts. 5 and 6), sales (Art. 8), reporting (Art. 9), safeguard measures (Art. 14),
delegated acts (Arts. 15 to 17) and the transitional and final provisions (Arts. 19 to 23).
-/

namespace EuLaw.Security.ExplosivesPrecursors.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Security.ExplosivesPrecursors
open EuLaw.GDPR.Breach (minuteOf)

-- Annex I figures

#guard AnnexI.hydrogenPeroxide.limitValue = 1200 && AnnexI.hydrogenPeroxide.upperLimit = some 3500
#guard AnnexI.nitricAcid.limitValue = 300 && AnnexI.nitricAcid.upperLimit = some 1000
#guard AnnexI.sulphuricAcid.limitValue = 1500 && AnnexI.sulphuricAcid.upperLimit = some 4000
#guard AnnexI.nitromethane.limitValue = 1600 && AnnexI.nitromethane.upperLimit = some 10000
#guard AnnexI.ammoniumNitrate.limitValue = 1600 && AnnexI.ammoniumNitrate.upperLimit = none
#guard AnnexI.all.length = 9 && AnnexII.all.length = 9
#guard AnnexI.hydrogenPeroxide.cas = "7722-84-1"
#guard AnnexII.acetone.cas = "67-64-1"

-- Fixtures

/-- Art. 5(1): a 6 % hydrogen peroxide hair bleach. -/
def hairBleach : Product := { annexI := fun | .hydrogenPeroxide => 600 | _ => 0 }

/-- Art. 3(12): a 12 % hydrogen peroxide solution, exactly at the limit value. -/
def peroxide12 : Product := { annexI := fun | .hydrogenPeroxide => 1200 | _ => 0 }

/-- Art. 5(3): a 50 % hydrogen peroxide solution, above the upper limit of 35 %. -/
def peroxide50 : Product := { annexI := fun | .hydrogenPeroxide => 5000 | _ => 0 }

/-- Art. 5(3): pure nitromethane model fuel. -/
def nitromethaneFuel : Product := { annexI := fun | .nitromethane => 10000 | _ => 0 }

/-- Annex I: an ammonium nitrate fertiliser with 33,5 % nitrogen. -/
def anFertiliser : Product := { annexI := fun | .ammoniumNitrate => 3350 | _ => 0 }

/-- Annex II: an acetone nail-polish remover. -/
def nailPolishRemover : Product := { annexII := fun | .acetone => 9000 | _ => 0 }

/-- Art. 3(13): a homogeneous cleaning product with 8 ingredients and 0,5 % nitric acid. -/
def cleaner : Product :=
  { annexI := fun | .nitricAcid => 50 | _ => 0, homogeneous := true, ingredients := 8 }

/-- Annex II notes (2)-(3): fine aluminium powder (150 micrometres, 80 % aluminium). -/
def fineAluminium : Product :=
  { annexII := fun | .aluminiumPowders => 8000 | _ => 0, fineParticles := true }

/-- Annex II notes (2)-(3): coarse aluminium granules (particle size above 200 micrometres). -/
def coarseAluminium : Product := { annexII := fun | .aluminiumPowders => 8000 | _ => 0 }

/-- Art. 2(2)(b): a firework containing potassium perchlorate. -/
def firework : Product :=
  { annexI := fun | .potassiumPerchlorate => 6000 | _ => 0, exclusion := some .pyrotechnicArticle }

/-- Art. 5(3): Ireland-like regime licensing hydrogen peroxide and nitromethane, recognising
    French licences. -/
def ie : Regime :=
  { ms := "IE", licensing := fun | .hydrogenPeroxide | .nitromethane => true | _ => false,
    recognises := fun c => c == "FR" }

/-- Art. 5(1): a Member State without any licensing regime. -/
def strict : Regime := { ms := "DE" }

/-- Art. 14(2): a Member State lowering the hydrogen peroxide limit to 8 %. -/
def lowered : Regime := { ms := "NL", nationalLimitI := fun | .hydrogenPeroxide => some 800 | _ => none }

/-- Art. 14(3): a Member State restricting acetone above 50 %. -/
def acetoneLimit : Regime := { ms := "BE", nationalLimitII := fun | .acetone => some 5000 | _ => none }

-- Arts. 2 and 3

#guard hairBleach.regulated && !hairBleach.restricted
#guard peroxide12.regulated && !peroxide12.restricted
#guard peroxide50.restricted
#guard nailPolishRemover.regulated && !nailPolishRemover.restricted
#guard !cleaner.regulated
#guard fineAluminium.regulated && !coarseAluminium.regulated
#guard !firework.regulated && !firework.restricted
#guard anFertiliser.restricted

-- Art. 5

#guard publicAccess strict hairBleach = .allowed
#guard publicAccess strict peroxide12 = .allowed
#guard publicAccess strict peroxide30 = .prohibited
#guard publicAccess ie peroxide30 = .licenceRequired [.hydrogenPeroxide]
#guard publicAccess ie peroxide50 = .prohibited
#guard publicAccess ie nitromethaneFuel = .licenceRequired [.nitromethane]
#guard publicAccess ie anFertiliser = .prohibited
#guard publicAccess ie chlorateWeedkiller = .prohibited
#guard publicAccess strict nailPolishRemover = .allowed
#guard publicAccess acetoneLimit nailPolishRemover = .prohibited
#guard publicAccess lowered hairBleach = .allowed
#guard publicAccess lowered peroxide12 = .prohibited
#guard publicAccess strict firework = .allowed

-- Art. 6

/-- Art. 6(3): a licence issued in Ireland on 1 March 2025 for three years. -/
def ieLicence : Licence :=
  { issuer := "IE", issued := ⟨2025, 3, 1⟩, expires := ⟨2028, 3, 1⟩,
    substances := [.hydrogenPeroxide] }

/-- Art. 6(3): a licence one day too long. -/
def tooLong : Licence := { ieLicence with expires := ⟨2028, 3, 2⟩ }

/-- Art. 6(7): a French licence. -/
def frLicence : Licence := { ieLicence with issuer := "FR" }

/-- Art. 6(7): a Spanish licence, not recognised in Ireland. -/
def esLicence : Licence := { ieLicence with issuer := "ES" }

/-- Art. 6(5): a revoked licence. -/
def revoked : Licence := { ieLicence with withdrawn := true }

#guard ieLicence.lawfulValidity && !tooLong.lawfulValidity
#guard ieLicence.validAt ⟨2026, 12, 11⟩ && !ieLicence.validAt ⟨2028, 3, 2⟩
#guard frLicence.acceptedIn ie && !esLicence.acceptedIn ie

/-- Art. 6(2): an applicant about whom the authority has reasonable doubts. -/
def doubtful : Application :=
  { demonstrableNeed := true, alternativesAvailable := false, relevantConvictions := true,
    secureStorage := true, reasonableDoubt := true }

/-- Art. 6(1): a pool owner with a legitimate need for 30 % hydrogen peroxide. -/
def poolOwner : Application := { doubtful with relevantConvictions := false, reasonableDoubt := false }

#guard mayIssue ie peroxide30 [.hydrogenPeroxide] poolOwner
#guard !mayIssue ie peroxide30 [.hydrogenPeroxide] doubtful
#guard !mayIssue ie peroxide50 [.hydrogenPeroxide] poolOwner
#guard !mayIssue strict peroxide30 [.hydrogenPeroxide] poolOwner
#guard feeLawful 5000 6000 && !feeLawful 7000 6000

-- Art. 6(9): request received on Friday 4 December 2026, reply by Friday 18 December 2026.
#guard criminalRecordReplyDue [] ⟨2026, 12, 4⟩ = (⟨2026, 12, 18⟩ : Date).toDays

-- Arts. 5 and 8(1)

#guard saleToPublicLawful ie peroxide30 (some ieLicence) true ⟨2026, 12, 11⟩
#guard saleToPublicLawful ie peroxide30 (some frLicence) true ⟨2026, 12, 11⟩
#guard !saleToPublicLawful ie peroxide30 (some esLicence) true ⟨2026, 12, 11⟩
#guard !saleToPublicLawful ie peroxide30 (some ieLicence) false ⟨2026, 12, 11⟩
#guard !saleToPublicLawful ie peroxide30 (some revoked) true ⟨2026, 12, 11⟩
#guard !saleToPublicLawful ie nitromethaneFuel (some ieLicence) true ⟨2026, 12, 11⟩
#guard !saleToPublicLawful ie peroxide50 (some ieLicence) true ⟨2026, 12, 11⟩
#guard saleToPublicLawful strict hairBleach none false ⟨2026, 12, 11⟩

-- Art. 7(1)

#guard supplyChainNotices peroxide30 = [.restriction, .reporting]
#guard supplyChainNotices nailPolishRemover = [.reporting]
#guard supplyChainNotices cleaner = []

-- Art. 8(2)-(4)

#guard !verificationRequired (some ⟨2025, 3, 10⟩) ⟨2026, 3, 10⟩ false
#guard verificationRequired (some ⟨2025, 3, 10⟩) ⟨2026, 3, 11⟩ false
#guard verificationRequired (some ⟨2025, 3, 10⟩) ⟨2025, 9, 1⟩ true

/-- Art. 8(2): a farmer's complete statement. -/
def farmer : CustomerStatement := { identity := true, business := true, intendedUse := true }

#guard professionalSaleCleared true farmer true false
#guard !professionalSaleCleared true { farmer with business := false } true false
#guard !professionalSaleCleared false farmer true true && mustReportUnderArt8 true
#guard retentionEnd ⟨2025, 8, 31⟩ = ⟨2027, 2, 28⟩

-- Art. 9

#guard mustReport .economicOperator .suspiciousTransaction nailPolishRemover false
#guard mustReport .onlineMarketplace .suspiciousTransaction anFertiliser false
#guard !mustReport .professionalUser .suspiciousTransaction anFertiliser false
#guard mustReport .professionalUser .significantLoss anFertiliser false
#guard mustReport .generalPublic .significantLoss peroxide30 true
#guard !mustReport .generalPublic .significantLoss hairBleach true
#guard !mustReport .economicOperator .suspiciousTransaction cleaner false
#guard ({ uncommonQuantities := true } : Indicators).any && !({} : Indicators).any

-- Art. 9(4): suspicion at 14:30 on 4 December 2026, report before 15:00 on 5 December 2026.
#guard reportDeadline (minuteOf ⟨2026, 12, 4⟩ 14 30) = minuteOf ⟨2026, 12, 5⟩ 15 0
#guard reportOnTime (minuteOf ⟨2026, 12, 4⟩ 14 30) (minuteOf ⟨2026, 12, 5⟩ 14 59)
#guard !reportOnTime (minuteOf ⟨2026, 12, 4⟩ 14 30) (minuteOf ⟨2026, 12, 5⟩ 15 0)

-- Arts. 4 and 14

#guard art4Compatible .safeguard && !art4Compatible .none
#guard commissionDecisionDue [] ⟨2026, 10, 1⟩ = (⟨2026, 11, 30⟩ : Date).toDays
#guard safeguardGrandfathered ⟨2020, 6, 1⟩ && !safeguardGrandfathered ⟨2021, 2, 1⟩

-- Arts. 15 to 17

#guard delegatedActPermitted [.modifyLimitI .hydrogenPeroxide 1000]
#guard delegatedActPermitted [.addToAnnexII "sulphur"]
#guard !delegatedActPermitted [.addToAnnexI "sulphur"]
#guard !delegatedActPermitted [.modifyLimitI .nitricAcid 200, .addToAnnexII "sulphur"]
#guard delegationEnd 0 = ⟨2024, 7, 31⟩ && delegationEnd 1 = ⟨2029, 7, 31⟩
#guard delegationReportDue 0 = ⟨2023, 10, 31⟩
#guard delegationOppositionDue 0 = ⟨2024, 4, 30⟩
#guard objectionPeriodEnd ⟨2026, 3, 15⟩ false = ⟨2026, 5, 15⟩
#guard objectionPeriodEnd ⟨2026, 3, 15⟩ true = ⟨2026, 7, 15⟩
#guard delegatedActInForce true false false false && !delegatedActInForce false false false false

-- Arts. 18 to 23

#guard reachEntry58Deleted = [2, 3]
#guard memberStateReportDue 0 = ⟨2022, 2, 2⟩ && memberStateReportDue 4 = ⟨2026, 2, 2⟩
#guard inForce = ⟨2019, 7, 31⟩
#guard governing ⟨2021, 1, 31⟩ = .reg98_2013 && governing ⟨2021, 2, 1⟩ = .reg2019_1148
#guard oldLicenceEnd ⟨2023, 12, 31⟩ = ⟨2022, 2, 2⟩
#guard oldLicenceEnd ⟨2021, 6, 30⟩ = ⟨2021, 6, 30⟩
#guard transitionalPossession ⟨2020, 5, 1⟩ ⟨2022, 2, 2⟩
#guard !transitionalPossession ⟨2020, 5, 1⟩ ⟨2022, 2, 3⟩
#guard !transitionalPossession ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩
#guard awarenessCompliant 1 && !awarenessCompliant 0

end EuLaw.Security.ExplosivesPrecursors.Tests
