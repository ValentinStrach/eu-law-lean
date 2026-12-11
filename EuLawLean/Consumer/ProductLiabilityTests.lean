import EuLawLean.Consumer.ProductLiability

/-!
# Product Liability Directive 2024/2853: tests

Realistic claims run through `EuLaw.Consumer.ProductLiability`: a smart thermostat whose update
causes a fire, an e-bike battery sold by a non-EU manufacturer through a fulfilment centre, a
hobby open-source library, and a latent injury from a medical implant. Evaluative findings
(safety expectations, plausibility, excessive difficulty) are stated as assumptions of each test.
-/

namespace EuLaw.Consumer.ProductLiabilityTests

open EuLaw.Time EuLaw.Consumer.ProductLiability

/-! ## Regime by date (Arts. 2(1), 21, 22 and 23) -/

#guard regime ⟨2026, 12, 8⟩ == .dir85_374
#guard regime ⟨2026, 12, 9⟩ == .dir2024_2853
#guard regime ⟨2020, 3, 1⟩ == .dir85_374
#guard regime ⟨2031, 7, 14⟩ == .dir2024_2853
#guard newDirectiveApplies ⟨2026, 12, 9⟩ && !oldDirectiveApplies ⟨2026, 12, 9⟩
#guard !newDirectiveApplies ⟨2026, 12, 8⟩ && oldDirectiveApplies ⟨2026, 12, 8⟩
#guard entryIntoForce == ⟨2024, 12, 8⟩
#guard evaluationDue 0 == ⟨2030, 12, 9⟩
#guard evaluationDue 1 == ⟨2035, 12, 9⟩

/-! ## Scope (Arts. 2 and 4) -/

-- A smart thermostat app sold as part of the device, placed on the market in March 2027.
def thermostatApp : ScopeFacts := { kind := .software, placedOn := ⟨2027, 3, 1⟩ }
-- A hobby open-source library published without any commercial activity.
def hobbyLibrary : ScopeFacts :=
  { kind := .software, placedOn := ⟨2027, 3, 1⟩, freeOpenSource := true, commercialActivity := false }
-- The same library, monetised by its developer through paid support.
def paidLibrary : ScopeFacts := { hobbyLibrary with commercialActivity := true }
-- A cloud service integrated into a robot vacuum is a related service, not a product.
def cloudService : ScopeFacts := { kind := .relatedService, placedOn := ⟨2027, 3, 1⟩ }
-- A dishwasher placed on the market in 2025 stays under Directive 85/374.
def oldDishwasher : ScopeFacts := { kind := .movable, placedOn := ⟨2025, 6, 2⟩ }

#guard thermostatApp.inScope
#guard !hobbyLibrary.inScope
#guard paidLibrary.inScope
#guard !cloudService.inScope
#guard ItemKind.relatedService.isComponent true
#guard !ItemKind.relatedService.isComponent false
#guard !oldDishwasher.inScope
#guard ({ thermostatApp with kind := .digitalManufacturingFile } : ScopeFacts).inScope
#guard !({ thermostatApp with nuclearConvention := true } : ScopeFacts).inScope

/-! ## Claimants (Art. 5) -/

#guard Claimant.injuredPerson.mayClaim
#guard Claimant.subrogated.mayClaim
#guard Claimant.representative.mayClaim
#guard !Claimant.legalPersonOwnDamage.mayClaim

/-! ## Damage (Art. 6) -/

-- Fire caused by the thermostat: burns, a damaged sofa, family photos lost, the thermostat itself.
def burns : Head := { damage := .personalInjury, material := 420000, nonMaterial := 800000 }
def sofa : Head := { damage := .property {}, material := 129900 }
def photos : Head := { damage := .data false, material := 30000 }
def thermostat : Head := { damage := .property { defectiveProductItself := true }, material := 24900 }
def officeLaptop : Head :=
  { damage := .property { exclusivelyProfessional := true }, material := 180000 }
def clientDatabase : Head := { damage := .data true, material := 500000 }
-- A scratched kettle worth EUR 3.50: no lower threshold.
def kettle : Head := { damage := .property {}, material := 350 }
-- Anxiety without medical recognition is not compensable; diagnosed PTSD is.
def anxiety : Head := { damage := .psychological false, material := 20000 }
def ptsd : Head := { damage := .psychological true, material := 20000 }

#guard sofa.award false == 129900
#guard thermostat.award false == 0
#guard officeLaptop.award false == 0
#guard clientDatabase.award false == 0
#guard photos.award false == 30000
#guard kettle.award false == 350
#guard anxiety.award true == 0
#guard ptsd.award true == 20000
#guard burns.award true == 1220000
#guard burns.award false == 420000
#guard totalAward false [burns, sofa, photos, thermostat] == 579900
#guard totalAward true [burns, sofa, photos, thermostat] == 1379900

-- Art. 13(2): the injured person ignored a warning, reduction of 25 %; Art. 15: a cap of EUR 1,000
-- in the terms of sale has no effect.
def careless : Fault := { injuredFaultBp := 2500 }
#guard finalAward 579900 careless (some 100000) == 434925
#guard finalAward 579900 { thirdPartyContributed := true } none == 579900

/-! ## Defectiveness and burden of proof (Arts. 7, 9 and 10) -/

#guard ({ belowExpectedSafety := true } : DefectFacts).defective
#guard !({ betterProductAvailable := true } : DefectFacts).defective
#guard assessmentMoment ⟨2027, 3, 1⟩ (some ⟨2030, 1, 1⟩) == ⟨2030, 1, 1⟩
#guard assessmentMoment ⟨2027, 3, 1⟩ none == ⟨2027, 3, 1⟩

-- The manufacturer refuses to disclose the update logs the court ordered (Art. 9(1)); the fire
-- is typical of the overheating defect alleged.
def refusedLogs : ProofFacts :=
  { damageProven := true, disclosure := { requested := true, plausible := true },
    typicallyConsistent := true }
#guard refusedLogs.disclosure.failed
#guard refusedLogs.defectEstablished
#guard refusedLogs.causationEstablished
#guard refusedLogs.claimMadeOut
-- The manufacturer rebuts the presumption of defectiveness.
#guard !({ refusedLogs with defectRebutted := true } : ProofFacts).claimMadeOut
-- Without a plausible claim no disclosure is ordered and no presumption arises.
def implausible : ProofFacts :=
  { refusedLogs with disclosure := { requested := true, plausible := false } }
#guard !implausible.claimMadeOut

-- An AI medical device: technical complexity, defect and causation shown to be likely (Art. 10(4)).
def complexAI : ProofFacts :=
  { damageProven := true, excessiveDifficultyDefect := true, defectLikely := true,
    excessiveDifficultyCausation := true, causationLikely := true }
#guard complexAI.claimMadeOut
#guard !({ complexAI with causationLikely := false } : ProofFacts).claimMadeOut

-- An e-bike battery that explodes while charging normally: obvious malfunction.
def exploding : ProofFacts :=
  { damageProven := true, obviousMalfunction := true, causationProven := true }
#guard exploding.claimMadeOut

/-! ## Liable operators (Arts. 8, 12 and 14) -/

-- E-bike battery made in a third country, no importer and no authorised representative, shipped
-- by an EU fulfilment centre.
def ebike : Chain :=
  { manufacturerOutsideUnion := true, fulfilmentServiceProvider := true }
#guard liable ebike ⟨2028, 1, 1⟩ .fulfilmentServiceProvider
#guard !liable ebike ⟨2028, 1, 1⟩ .importer
#guard liableRoles ebike ⟨2028, 1, 1⟩ == [.manufacturer, .fulfilmentServiceProvider]
#guard jointAndSeveral ebike ⟨2028, 1, 1⟩
-- With an importer, the fulfilment centre drops out.
#guard !liable { ebike with importer := true } ⟨2028, 1, 1⟩ .fulfilmentServiceProvider
#guard liable { ebike with importer := true } ⟨2028, 1, 1⟩ .importer

-- No Union operator can be identified; the shop receives a request on 31 January 2028.
def anonymous : Chain :=
  { unionOperatorIdentified := false, distributorRequest := some { receivedOn := ⟨2028, 1, 31⟩ } }
-- The month ends on 29 February 2028 (leap year).
#guard !liable anonymous ⟨2028, 2, 29⟩ .distributor
#guard liable anonymous ⟨2028, 3, 1⟩ .distributor
-- The shop names its supplier on 28 February 2028: in time.
def answered : Chain :=
  { anonymous with
    distributorRequest := some { receivedOn := ⟨2028, 1, 31⟩, identifiedOn := some ⟨2028, 2, 28⟩ } }
#guard !liable answered ⟨2028, 6, 1⟩ .distributor
-- Late answer on 2 March 2028: the shop stays liable.
def lateAnswer : Chain :=
  { anonymous with
    distributorRequest := some { receivedOn := ⟨2028, 1, 31⟩, identifiedOn := some ⟨2028, 3, 2⟩ } }
#guard liable lateAnswer ⟨2028, 6, 1⟩ .distributor
-- Art. 8(4): a marketplace meeting Art. 6(3) DSA that also fails to answer.
def marketplace : Chain :=
  { anonymous with
    platformInScope := true
    platformDsaCondition := true
    platformRequest := some { receivedOn := ⟨2028, 1, 31⟩ } }
#guard liable marketplace ⟨2028, 4, 1⟩ .onlinePlatform
#guard !liable { marketplace with platformDsaCondition := false } ⟨2028, 4, 1⟩ .onlinePlatform
#guard mayPursue ebike ⟨2028, 1, 1⟩ .fulfilmentServiceProvider .manufacturer
#guard !mayPursue ebike ⟨2028, 1, 1⟩ .fulfilmentServiceProvider .importer

-- Art. 12(2): a start-up supplying a software component agreed a waiver of recourse.
#guard !({ microOrSmall := true, waiverAgreed := true } : SoftwareRecourse).recourse
#guard ({ microOrSmall := false, waiverAgreed := true } : SoftwareRecourse).recourse

/-! ## Exemptions (Arts. 11 and 18) -/

-- The thermostat manufacturer argues the defect arose after sale, but it came from an update it
-- pushed itself.
def updateDefect : ExemptionFacts :=
  { role := .manufacturer, defectLater := true, cause := .software, withinControl := true }
#guard !updateDefect.exempt false
-- A user's own tampering outside the manufacturer's control.
def tampering : ExemptionFacts := { role := .manufacturer, defectLater := true }
#guard tampering.exempt false
-- Development risk: exempt, unless the Member State keeps an Art. 18 measure.
def unknowable : ExemptionFacts := { role := .manufacturer, developmentRisk := true }
#guard unknowable.exempt false
#guard !unknowable.exempt true
-- Art. 11(1)(f) is only for component manufacturers.
#guard ({ role := .componentManufacturer, componentDesign := true } : ExemptionFacts).exempt false
#guard !({ role := .manufacturer, componentDesign := true } : ExemptionFacts).exempt false
#guard ({ role := .distributor, notMadeAvailable := true } : ExemptionFacts).exempt false
#guard !({ role := .distributor, notPlaced := true } : ExemptionFacts).exempt false
#guard devRiskMeasureAdmissible true true true
#guard !devRiskMeasureAdmissible false true true
-- Art. 18(5): notified on 15 March 2027; opinion on 1 June 2027 ends the standstill early.
#guard standstillEnd ⟨2027, 3, 15⟩ none == ⟨2027, 9, 15⟩
#guard standstillEnd ⟨2027, 3, 15⟩ (some ⟨2027, 6, 1⟩) == ⟨2027, 6, 1⟩
#guard !NationalMeasure.threshold.allowed
#guard NationalMeasure.devRiskLiability.allowed

/-! ## Limitation and expiry (Arts. 16 and 17) -/

-- Fire on 10 January 2029; defect known on 5 May 2029; manufacturer identified on 1 March 2029.
def fireAwareness : Awareness := ⟨⟨2029, 1, 10⟩, ⟨2029, 5, 5⟩, ⟨2029, 3, 1⟩⟩
def thermostatExpiry : ExpiryFacts := { placedOn := ⟨2027, 3, 1⟩ }
#guard fireAwareness.start == ⟨2029, 5, 5⟩
#guard limitationEnd fireAwareness == ⟨2032, 5, 5⟩
#guard thermostatExpiry.endDate == ⟨2037, 3, 1⟩
#guard timely fireAwareness thermostatExpiry ⟨2032, 5, 5⟩
#guard !timely fireAwareness thermostatExpiry ⟨2032, 5, 6⟩
-- National suspension of 30 days during mediation (Art. 16(2)).
#guard timely fireAwareness thermostatExpiry ⟨2032, 6, 1⟩ 30

-- A hip implant placed on the market on 29 February 2028; latent injury discovered in 2040.
def implant : ExpiryFacts := { placedOn := ⟨2028, 2, 29⟩, latentPersonalInjury := true }
def implantAwareness : Awareness := ⟨⟨2040, 9, 1⟩, ⟨2041, 2, 1⟩, ⟨2041, 2, 1⟩⟩
#guard implant.endDate == ⟨2053, 2, 28⟩
#guard timely implantAwareness implant ⟨2042, 1, 15⟩
#guard !timely implantAwareness { implant with latentPersonalInjury := false } ⟨2042, 1, 15⟩
-- A substantial modification on 1 July 2031 restarts the ten years.
#guard ({ thermostatExpiry with modifiedOn := some ⟨2031, 7, 1⟩ } : ExpiryFacts).endDate == ⟨2041, 7, 1⟩

/-! ## Goods with digital elements (Directive 2019/771) -/

#guard digitalComponent (.continuous 24)
#guard !digitalComponent .none

end EuLaw.Consumer.ProductLiabilityTests
