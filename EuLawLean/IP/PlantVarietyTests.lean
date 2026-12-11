import EuLawLean.IP.PlantVariety

/-!
# Concrete cases for Community plant variety rights (Regulation 2100/94)

Checked at build time with `#guard`. Findings left to the Office or the courts (distinctness,
uniformity, stability, essential derivation, denomination impediments) are inputs of each case.
Days on which the Office is closed are given explicitly (weekends are always closed).
-/

namespace EuLaw.IP.PlantVarietyTests

open EuLaw.Time
open EuLaw.IP.PlantVariety

/-- Day number of a date, to compare with computed deadlines. -/
def d (y m dd : Nat) : Nat := (Date.toDays ⟨y, m, dd⟩)

/-- Office closing days used in the examples (New Year's Day 2027). -/
def closed : List Date := [⟨2027, 1, 1⟩]

/-! ## Novelty (Art. 10) -/

/-- A sale in the Community exactly one year before the date of application. -/
def saleOneYear : Disposal := { date := ⟨2025, 12, 1⟩, place := .community }
/-- A sale in the Community one year and one day before the date of application. -/
def saleOneYearOneDay : Disposal := { date := ⟨2025, 11, 30⟩, place := .community }
/-- A sale outside the Community five and a half years before the date of application. -/
def saleOutside : Disposal := { date := ⟨2021, 6, 1⟩, place := .outside }
/-- The same sale, made to an official body for statutory purposes (Art. 10(2)). -/
def saleOfficial : Disposal := { saleOneYearOneDay with excluded := true }
/-- The same sale, made without the breeder's consent. -/
def saleNoConsent : Disposal := { saleOneYearOneDay with byOrWithConsentOfBreeder := false }

-- Art. 10(1)(a): "earlier than one year before": exactly one year is still fine
#guard isNew false ⟨2026, 12, 1⟩ [saleOneYear]
#guard !isNew false ⟨2026, 12, 1⟩ [saleOneYearOneDay]
-- Art. 10(1)(b): outside the Community, six years for trees and vines, four for others
#guard isNew true ⟨2026, 12, 1⟩ [saleOutside]
#guard !isNew false ⟨2026, 12, 1⟩ [saleOutside]
-- Art. 10(2) and Art. 10(1) (consent of the breeder)
#guard isNew false ⟨2026, 12, 1⟩ [saleOfficial]
#guard isNew false ⟨2026, 12, 1⟩ [saleNoConsent]
-- Date of application on 29 February: one year before is 28 February 2027
#guard yearsBefore ⟨2028, 2, 29⟩ 1 = ⟨2027, 2, 28⟩
#guard isNew false ⟨2028, 2, 29⟩ [{ date := ⟨2027, 2, 28⟩, place := .community }]
#guard !isNew false ⟨2028, 2, 29⟩ [{ date := ⟨2027, 2, 27⟩, place := .community }]
#guard isNew false ⟨2026, 12, 1⟩ []

/-! ## Priority (Art. 52) -/

/-- An earlier application filed on 10 March 2026, copies filed on 1 May 2027. -/
def claim : PriorityClaim := { earlierFiling := ⟨2026, 3, 10⟩, copiesFiled := some ⟨2027, 5, 1⟩ }
/-- The same claim without certified copies (Art. 52(5)). -/
def claimNoCopies : PriorityClaim := { claim with copiesFiled := none }
/-- The same claim after the earlier application was withdrawn (Art. 52(2)). -/
def claimWithdrawn : PriorityClaim := { claim with earlierStillExists := false }

/-- A sale in the Community on 1 June 2025. -/
def saleJune2025 : Disposal := { date := ⟨2025, 6, 1⟩, place := .community }

-- 12 months: 10 March 2027 (a Wednesday)
#guard priorityPeriodEnd closed ⟨2026, 3, 10⟩ = d 2027 3 10
#guard claim.valid closed ⟨2027, 3, 10⟩
#guard !claim.valid closed ⟨2027, 3, 11⟩
#guard !claimNoCopies.valid closed ⟨2027, 3, 10⟩
#guard !claimWithdrawn.valid closed ⟨2027, 3, 10⟩
-- Art. 52(3): novelty is tested at the priority date
#guard relevantDate closed ⟨2027, 3, 10⟩ (some claim) = ⟨2026, 3, 10⟩
#guard relevantDate closed ⟨2027, 3, 11⟩ (some claim) = ⟨2027, 3, 11⟩
#guard isNew false (relevantDate closed ⟨2027, 3, 10⟩ (some claim)) [saleJune2025]
#guard !isNew false ⟨2027, 3, 10⟩ [saleJune2025]

/-! ## Protectable varieties and denominations (Arts. 6 and 63) -/

/-- A distinct, uniform, stable variety sold eleven months before the application. -/
def apple : Candidate :=
  { treeOrVine := true, distinct := true, uniform := true, stable := true,
    disposals := [{ date := ⟨2026, 1, 15⟩, place := .community }] }
/-- The same variety with a misleading denomination (Art. 63(3)(f)). -/
def appleMisleading : Candidate := { apple with denomination := { misleading := true } }
/-- The same variety, not uniform (Art. 8). -/
def appleNotUniform : Candidate := { apple with uniform := false }

/-- Art. 63(3)(c): confusable with another variety's denomination. -/
def denomConfusable : DenominationFindings := { confusableWithOtherVariety := true }
/-- Art. 63(3)(c) proviso: the other variety no longer exists. -/
def denomGone : DenominationFindings := { denomConfusable with otherVarietyGoneWithoutSignificance := true }
/-- Art. 63(4): registered elsewhere under a different denomination. -/
def denomElsewhere : DenominationFindings := { differsFromRegisteredElsewhere := true }
/-- Art. 63(4) proviso: the denomination registered elsewhere is itself impeded. -/
def denomElsewhereImpeded : DenominationFindings := { denomElsewhere with registeredDenominationImpeded := true }

#guard apple.protectable ⟨2026, 12, 1⟩
#guard !appleMisleading.protectable ⟨2026, 12, 1⟩
#guard !appleNotUniform.protectable ⟨2026, 12, 1⟩
-- Art. 63(3)(c) proviso: the other variety no longer exists
#guard denomGone.suitable
#guard !denomConfusable.suitable
-- Art. 63(4): a different denomination registered in a Member State
#guard !denomElsewhere.suitable
#guard denomElsewhereImpeded.suitable

/-! ## Entitlement (Arts. 11 and 12) -/

-- One discovers, another develops: both are entitled (Art. 11(2))
#guard entitledPersons [⟨1, .discovered, 1⟩, ⟨2, .developed, 2⟩] [] = [1, 2]
-- An employee breeder; national law vests the right in the employer (Art. 11(4))
#guard entitledPersons [⟨1, .bred, 7⟩] [] = [7]
-- Written agreement on joint entitlement (Art. 11(3))
#guard entitledPersons [⟨1, .bred, 1⟩] [3] = [1, 3]
#guard entitledPersons [⟨1, .discovered, 1⟩] [3] = []
#guard mayApply .bodyRankingAsLegalPerson && !mayApply .other

/-! ## Rights, limitations and exhaustion (Arts. 13 to 16) -/

-- Art. 13(2): all seven acts on variety constituents need authorisation
#guard Act.all.all (requiresAuthorisation .same .constituents)
-- Art. 13(3): harvested material only after unauthorised use and no opportunity
#guard requiresAuthorisation .same (.harvested true false) .selling
#guard !requiresAuthorisation .same (.harvested true true) .selling
#guard !requiresAuthorisation .same (.harvested false false) .selling
-- Art. 13(4): direct products only where the implementing rules so provide
#guard !requiresAuthorisation .same (.directProduct false true false) .selling
-- Art. 13(5), (6): essentially derived varieties
#guard DerivationFindings.essentiallyDerived ⟨true, true, true⟩
#guard !DerivationFindings.essentiallyDerived ⟨true, false, true⟩
#guard requiresAuthorisation (.essentiallyDerived false) .constituents .production
#guard !requiresAuthorisation (.essentiallyDerived true) .constituents .production
#guard !requiresAuthorisation .unrelated .constituents .production

/-- A nursery multiplying the protected variety without a licence. -/
def nursery : Use := { relation := .same, material := .constituents, act := .production }
/-- A breeder crossing the protected variety (Art. 15(c)). -/
def breeder : Use := { nursery with purpose := .breeding }
/-- Commercial sale of a new variety bred from the protected one, not essentially derived
    (Art. 15(d)). -/
def newVariety : Use :=
  { relation := .unrelated, material := .constituents, act := .selling,
    purpose := .otherVarietyExploitation false }
/-- Commercial sale of an essentially derived variety (Art. 15(d) does not apply). -/
def edvSale : Use := { newVariety with relation := .essentiallyDerived false }
/-- Resale of seed bought from the holder (Art. 16). -/
def resale : Use := { nursery with act := .selling, disposed := some { byHolderInCommunity := true } }
/-- Multiplying seed bought from the holder, not intended at sale (Art. 16(a)). -/
def multiplyBought : Use :=
  { nursery with disposed := some { byHolderInCommunity := true, furtherPropagation := true } }

#guard nursery.infringes
#guard !{ nursery with authorised := true }.infringes
#guard !breeder.infringes
#guard !newVariety.infringes
#guard edvSale.infringes
#guard !resale.infringes
#guard multiplyBought.infringes

/-! ## Farm saving (Art. 14) and C-305/00 Schulin -/

/-- Farm-saved winter wheat. -/
def wheat : FarmSaving := { species := .wheat }
/-- Farm-saved hybrid rye. -/
def hybridRye : FarmSaving := { species := .rye, hybridOrSynthetic := true }
/-- Italian rye-grass outside Portugal. -/
def ryeGrassDE : FarmSaving := { species := .italianRyeGrass }
/-- Italian rye-grass in Portugal. -/
def ryeGrassPT : FarmSaving := { species := .italianRyeGrass, inPortugal := true }
/-- Fibre flax. -/
def flax : FarmSaving := { species := .fibreFlax }

-- 7 ha at 6 000 kg/ha = 42 t: small farmer; 20 ha at 5 000 kg/ha = 100 t: not small
#guard smallFarmer true 700 6000 false
#guard !smallFarmer true 2000 5000 false
#guard smallFarmer true 1840 5000 false   -- exactly 92 t
#guard farmSavingOutcome wheat (smallFarmer true 700 6000 false) = .freeOfRemuneration
#guard farmSavingOutcome wheat (smallFarmer true 2000 5000 false) = .equitableRemuneration
#guard farmSavingOutcome hybridRye true = .notAvailable
#guard farmSavingOutcome ryeGrassDE true = .notAvailable
#guard farmSavingOutcome ryeGrassPT true = .freeOfRemuneration
#guard farmSavingOutcome flax true = .notAvailable
#guard farmSavingOutcome { species := .linseed } false = .equitableRemuneration
#guard farmSavingOutcome { species := .potato } false = .equitableRemuneration
-- Schulin: an information request needs an indication of farm saving
#guard !mayRequireInformation wheat false
#guard mayRequireInformation wheat true
#guard !mayRequireInformation hybridRye true

/-! ## C-176/18 and Arts. 95 and 96 -/

#guard !fruitHarvestRequiresAuthorisation .provisionalProtection false
#guard !fruitHarvestRequiresAuthorisation .beforePublication false
#guard fruitHarvestRequiresAuthorisation .afterGrantUnauthorised false
#guard !fruitHarvestRequiresAuthorisation .afterGrantUnauthorised true
#guard !fruitHarvestRequiresAuthorisation .afterGrantAuthorised false
-- Art. 95: published 1 March 2026, granted 1 June 2027
#guard provisionalCompensation ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2026, 9, 15⟩
#guard !provisionalCompensation ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2026, 2, 28⟩
#guard !provisionalCompensation ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩
-- Art. 96: three years from knowledge (1 March 2031 is a Saturday: Monday 3 March)
#guard prescriptionEnd [] ⟨2027, 6, 1⟩ ⟨2027, 12, 31⟩ (some ⟨2028, 3, 1⟩) = d 2031 3 3
-- knowledge before grant: three years from grant (1 June 2030 is a Saturday)
#guard prescriptionEnd [] ⟨2027, 6, 1⟩ ⟨2027, 12, 31⟩ (some ⟨2026, 10, 1⟩) = d 2030 6 3
-- no knowledge: 30 years from the end of the act (31 December 2057 is a Monday)
#guard prescriptionEnd [] ⟨2027, 6, 1⟩ ⟨2027, 12, 31⟩ none = d 2057 12 31

/-! ## Duration (Art. 19) -/

#guard termEnd 2026 false .none = ⟨2051, 12, 31⟩
#guard termEnd 2026 true .none = ⟨2056, 12, 31⟩
-- Regulation 2470/96: potatoes, five more years; reduced by two years of national protection
#guard termEnd 2026 false .potato = ⟨2056, 12, 31⟩
#guard termEnd 2026 false .potato 2 = ⟨2054, 12, 31⟩
#guard termEnd 2026 false .potato 7 = ⟨2051, 12, 31⟩
-- Regulation 2021/1873: asparagus; a woody ornamental tree species
#guard termEnd 2026 false .asparagus = ⟨2056, 12, 31⟩
#guard termEnd 2026 true .woodyOrnamentals = ⟨2061, 12, 31⟩
-- Art. 19(3): surrender received on 10 March 2030 takes effect on 11 March
#guard surrenderEffective ⟨2030, 3, 10⟩ = d 2030 3 11
#guard inForce ⟨2026, 5, 4⟩ false .none 0 none ⟨2051, 12, 31⟩
#guard !inForce ⟨2026, 5, 4⟩ false .none 0 none ⟨2052, 1, 1⟩
#guard !inForce ⟨2026, 5, 4⟩ false .none 0 none ⟨2026, 5, 3⟩
#guard inForce ⟨2026, 5, 4⟩ false .none 0 (some (.surrender ⟨2030, 3, 10⟩)) ⟨2030, 3, 10⟩
#guard !inForce ⟨2026, 5, 4⟩ false .none 0 (some (.surrender ⟨2030, 3, 10⟩)) ⟨2030, 3, 11⟩
#guard !inForce ⟨2026, 5, 4⟩ false .none 0 (some .nullity) ⟨2027, 1, 1⟩
#guard inForce ⟨2026, 5, 4⟩ false .none 0 (some (.cancellation ⟨2029, 1, 1⟩)) ⟨2028, 12, 31⟩
#guard !inForce ⟨2026, 5, 4⟩ false .none 0 (some (.cancellation ⟨2029, 1, 1⟩)) ⟨2029, 1, 1⟩

/-! ## Nullity, cancellation and appeals (Arts. 20, 21, 67, 69) -/

#guard NullityGround.declared .notDistinctOrNotNew
#guard !NullityGround.declared (.notEntitled true)
#guard CancellationGround.mayCancel .noLongerUniformOrStable false
#guard !CancellationGround.mayCancel .feesUnpaid false
#guard CancellationGround.mayCancel .feesUnpaid true
#guard DecisionBasis.appealable .grant false && DecisionBasis.suspensive .grant false
#guard !DecisionBasis.appealable .compulsoryLicence true
#guard DecisionBasis.appealable .compulsoryLicence false && !DecisionBasis.suspensive .compulsoryLicence false
#guard !DecisionBasis.suspensive .nullity true
-- Decision served on 15 January 2027: notice by Monday 15 March, grounds by Monday 17 May
-- (15 May 2027 is a Saturday)
#guard appealNoticeEnd closed ⟨2027, 1, 15⟩ = d 2027 3 15
#guard appealGroundsEnd closed ⟨2027, 1, 15⟩ = d 2027 5 17

end EuLaw.IP.PlantVarietyTests
