import EuLawLean.InternalMarket.PPERegulation

/-!
# Regulation (EU) 2016/425 (personal protective equipment): tests

Realistic cases run through `EuLaw.InternalMarket.PPERegulation`: scope and exclusions,
classification of common PPE into the Annex I categories, the conformity assessment procedures
of Art. 19, the EU type-examination certificate, the CE marking, the duties of economic
operators, the emergency procedures and the transition from Directive 89/686/EEC.
-/

namespace EuLaw.InternalMarket.PPERegulationTests

open EuLaw.Time EuLaw.InternalMarket.PPERegulation

/-! ## Scope (Arts. 2 and 3) -/

-- Art. 2(1): a construction worker's safety helmet is within the Regulation.
#guard ({} : Product).inScope
-- Art. 2(2)(a): a soldier's ballistic vest is outside.
#guard !({ exclusion := some .armedForcesOrLawAndOrder } : Product).inScope
-- Art. 2(2)(b): a pepper-spray-proof visor for self-defence is outside; a karate head guard
-- intended for sport is inside.
#guard !({ exclusion := some (.selfDefence false) } : Product).inScope
#guard ({ exclusion := some (.selfDefence true) } : Product).inScope
-- Art. 2(2)(c): a rain cape for private use and household washing-up gloves are outside.
#guard !({ exclusion := some .privateNonExtremeWeather } : Product).inScope
#guard !({ exclusion := some .privateDishwashing } : Product).inScope
-- Art. 2(2)(d): life jackets for exclusive use on a seagoing vessel subject to the relevant treaties are outside;
-- without an applicable treaty they are inside.
#guard !({ exclusion := some (.seagoingVesselOrAircraft true) } : Product).inScope
#guard ({ exclusion := some (.seagoingVesselOrAircraft false) } : Product).inScope
-- Art. 2(2)(e): a motorcycle helmet approved under UNECE Regulation No 22 is outside.
#guard !({ exclusion := some .uneceReg22 } : Product).inScope
-- Art. 3(1)(b): a replacement filter for a respirator is PPE; a decorative strap is not.
#guard ({ kind := .interchangeableComponent true } : Product).isPPE
#guard !({ kind := .interchangeableComponent false } : Product).isPPE
-- Art. 3(1)(c): a lanyard with a karabiner to a temporary anchor is PPE.
#guard ({ kind := .connexionSystem true true true true } : Product).isPPE
-- Art. 3(1)(c): an anchor line needing drilling before use is not.
#guard !({ kind := .connexionSystem true true true false } : Product).isPPE

/-! ## Risk categories (Annex I) -/

-- Category I: gardening gloves (superficial mechanical injury), sunglasses, oven gloves for
-- surfaces up to 50 °C.
#guard classify [.superficialMechanical] == .I
#guard classify [.sunlightEyes false] == .I
#guard classify [.hotSurface 50] == .I
-- Category II: a bicycle helmet (impacts) and high-visibility clothing.
#guard classify [.other] == .II
-- Category II: eclipse glasses (observation of the sun).
#guard classify [.sunlightEyes true] == .II
-- Category III: a fall-arrest harness, a respirator, chainsaw trousers, hearing protectors,
-- a lifejacket.
#guard classify [.fallFromHeight] == .III
#guard classify [.hazardousSubstances] == .III
#guard classify [.chainsawCuts] == .III
#guard classify [.harmfulNoise] == .III
#guard classify [.drowning] == .III
-- Annex I III(e), (f): firefighter clothing for 100 °C environments is category III; a
-- freezer suit for -30 °C is category II; a polar suit for -50 °C is category III.
#guard classify [.heatEnvironment 100] == .III
#guard classify [.coldEnvironment (-30)] == .II
#guard classify [.coldEnvironment (-50)] == .III
-- Art. 18 (assumption): work gloves against cuts and chemicals take the highest category.
#guard classify [.superficialMechanical, .hazardousSubstances] == .III
#guard classify [.weakCleaningOrWater, .atmospheric false] == .I
#guard classify [.weakCleaningOrWater, .other] == .II

/-! ## Conformity assessment procedures (Art. 19) -/

-- Category I: Module A only.
#guard follows .I false [.A]
#guard !follows .I false [.B, .C]
-- Category II: Modules B and C; A alone is not enough.
#guard follows .II false [.B, .C]
#guard !follows .II false [.A]
-- Category III: B with C2 or D.
#guard follows .III false [.B, .C2]
#guard follows .III false [.B, .D]
#guard !follows .III false [.B, .C]
-- Art. 19, last subparagraph: a made-to-measure category III item may follow B and C.
#guard follows .III true [.B, .C]
-- Notified bodies: none under Module A, one under B and C.
#guard !involvesNotifiedBody [.A]
#guard involvesNotifiedBody [.B, .C]

/-! ## EU type-examination certificate (Annex V) and product checks (Annex VII) -/

-- Annex V point 6.1: issued 1 March 2024, expiring 1 March 2029 is lawful; 2 March 2029 is not.
#guard expiryOk ⟨2024, 3, 1⟩ ⟨2029, 3, 1⟩
#guard !expiryOk ⟨2024, 3, 1⟩ ⟨2029, 3, 2⟩
-- Annex V point 6.1: a renewed certificate is again limited to five years from renewal.
#guard expiryOk ⟨2028, 11, 15⟩ ⟨2033, 11, 15⟩
-- Annex V point 7.4: certificate expiring 1 March 2029; application on 1 September 2028
-- (6 months before) and on 1 March 2028 (12 months before) is timely; 1 February 2028 is too
-- early, 2 September 2028 too late.
#guard reviewApplicationTimely ⟨2029, 3, 1⟩ ⟨2028, 9, 1⟩
#guard reviewApplicationTimely ⟨2029, 3, 1⟩ ⟨2028, 3, 1⟩
#guard !reviewApplicationTimely ⟨2029, 3, 1⟩ ⟨2028, 2, 1⟩
#guard !reviewApplicationTimely ⟨2029, 3, 1⟩ ⟨2028, 9, 2⟩
-- Annex V points 7.5, 7.6: no change at all: simplified review; a new harmonised standard
-- changing the state of the art: full review.
#guard reviewKind false false == .simplified
#guard reviewKind false true == .full
#guard reviewKind true false == .full
-- Annex V point 8: the notified body keeps the file until 1 March 2034.
#guard notifiedBodyRetentionEnd ⟨2029, 3, 1⟩ == ⟨2034, 3, 1⟩
-- Annex VII point 4.2: first product check by 1 March 2025 for a certificate of 1 March 2024.
#guard firstCheckDeadline ⟨2024, 3, 1⟩ == ⟨2025, 3, 1⟩
#guard annualCheckOk ⟨2025, 2, 10⟩ ⟨2026, 2, 10⟩
#guard !annualCheckOk ⟨2025, 2, 10⟩ ⟨2026, 3, 10⟩

/-! ## CE marking (Arts. 16 and 17) -/

-- Art. 17(3): category III harness under Module D with notified body 0123 following the mark.
def harnessMarking : Marking := { nbNumber := some 123 }
#guard harnessMarking.lawful .III [.B, .D] 123
-- Art. 17(3): the number of a different body is wrong.
#guard !harnessMarking.lawful .III [.B, .D] 598
-- Art. 17(3) (assumption): a category II helmet needs no number.
#guard ({} : Marking).lawful .II [.B, .C] 0
-- Art. 17(1): disposable earplugs too small for the mark: packaging and documents.
def earplugMarking : Marking :=
  { onProduct := false, productUnsuitable := true, onPackagingAndDocuments := true,
    nbNumber := some 123 }
#guard earplugMarking.lawful .III [.B, .C2] 123
-- Art. 17(1): leaving the mark off a product that could bear it is unlawful.
#guard !({ onProduct := false, onPackagingAndDocuments := true } : Marking).lawful .I [.A] 0
-- Art. 30(1) of Regulation 765/2008 via Art. 16: a distributor may not affix the mark.
#guard !({ affixing := { affixedBy := .distributor } } : Marking).lawful .I [.A] 0
-- Art. 41(1)(b), (c): findings for a missing mark and a missing number.
#guard markingFindings none .I [.A] 0 == [.ceMissing]
#guard markingFindings (some {}) .III [.B, .C2] 123 == [.nbNumber]
#guard mustRequireEnd [.declaration]
#guard !restrictiveMeasures [] true
#guard restrictiveMeasures [.technicalDocumentation] true

/-! ## Economic operators (Arts. 8 to 13) -/

-- Art. 8(3), Annex V point 9: a category II helmet placed on 15 June 2020: documents kept
-- until 15 June 2030.
#guard retentionEnd ⟨2020, 6, 15⟩ == ⟨2030, 6, 15⟩
#guard mustKeep .manufacturer [.B, .C] .typeExaminationCertificate ⟨2020, 6, 15⟩ ⟨2030, 6, 15⟩
#guard !mustKeep .manufacturer [.B, .C] .typeExaminationCertificate ⟨2020, 6, 15⟩ ⟨2030, 6, 16⟩
-- Annex VII point 5.2: the test report is kept only under Module C2.
#guard mustKeep .manufacturer [.B, .C2] .testReport ⟨2020, 6, 15⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .manufacturer [.B, .D] .testReport ⟨2020, 6, 15⟩ ⟨2025, 1, 1⟩
-- Art. 10(8): the importer keeps the declaration, not the technical documentation.
#guard mustKeep .importer [.A] .declarationOfConformity ⟨2020, 6, 15⟩ ⟨2029, 1, 1⟩
#guard !mustKeep .importer [.A] .technicalDocumentation ⟨2020, 6, 15⟩ ⟨2029, 1, 1⟩
-- Art. 11: distributors keep nothing.
#guard !mustKeep .distributor [.A] .declarationOfConformity ⟨2020, 6, 15⟩ ⟨2021, 1, 1⟩
-- Art. 13: supplier identification until 10 years after receipt.
#guard identificationEnd ⟨2022, 1, 31⟩ == ⟨2032, 1, 31⟩
-- Art. 12: an importer selling gloves under its own trademark is the manufacturer.
#guard effectiveRole .importer true false == .manufacturer
#guard effectiveRole .importer false false == .importer
-- Art. 9: a written mandate for the minimum tasks is valid; an unwritten one is not.
#guard mandateValid true LowVoltage.mandateMinimum
#guard !mandateValid false LowVoltage.mandateMinimum
-- Art. 10(2), (4): an importer without the instructions in the local language may not place
-- the PPE; with them it may.
#guard importerMayPlace {} true
#guard !importerMayPlace {} false
#guard !importerMayPlace { manufacturerContact := false } true
-- Art. 11(2): a distributor who notes the importer's address is missing may not sell.
#guard !distributorMayMakeAvailable { importerContact := false }
#guard distributorMayMakeAvailable {}

/-! ## Making available and presumption (Arts. 4, 7, 14, 15) -/

#guard art4 true false
#guard !art4 true true
#guard mayShowAtFair false true
#guard presumedConforming true true true
#guard !presumedConforming true false true
-- Art. 15(3): gloves also covered by another act needing a declaration: one declaration.
#guard declarationsRequired 2 == 1

/-! ## Notification and safeguard periods (Arts. 28 and 38) -/

-- Art. 28(5): accredited body notified on Monday 2 March 2026: may act from 17 March 2026;
-- without accreditation, only after 4 May 2026 (2 May is a Saturday).
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true false ⟨2026, 3, 16⟩
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true false ⟨2026, 3, 17⟩
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 4⟩
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 5⟩
-- Art. 38(7): measure notified on 10 February 2026: deemed justified from 11 May 2026
-- (10 May is a Sunday, so the period ends on Monday 11 May; justified the next day).
#guard !deemedJustified [] ⟨2026, 2, 10⟩ none ⟨2026, 5, 11⟩
#guard deemedJustified [] ⟨2026, 2, 10⟩ none ⟨2026, 5, 12⟩
#guard !deemedJustified [] ⟨2026, 2, 10⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 6, 1⟩

/-! ## Emergency procedures (Arts. 41a to 41d) -/

#guard emergencyRulesApply true true true
#guard !emergencyRulesApply true false true
-- Art. 41c(4): an authorisation of Belgium recognised by Luxembourg.
def masksBE : Authorisation :=
  { grantedBy := "BE", recognisedBy := ["LU"], endDate := ⟨2027, 6, 30⟩ }
#guard masksBE.validIn "BE" && masksBE.validIn "LU" && !masksBE.validIn "FR"
#guard ({ masksBE with unionWide := true } : Authorisation).validIn "FR"
-- Art. 41c(6)(c): it may not outlast an emergency mode ending on 31 March 2027.
#guard !masksBE.endOk ⟨2027, 3, 31⟩
#guard masksBE.endOk ⟨2027, 6, 30⟩
-- Art. 41c(7): no CE marking.
#guard !mayBearCE true
-- Art. 41d(5): presumption up to the last day of the mode only.
#guard emergencyPresumption ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩
#guard !emergencyPresumption ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩

/-! ## Delegated acts (Art. 43) -/

#guard delegationPeriodEnd 1 == ⟨2028, 4, 21⟩
#guard reportTimely ⟨2022, 7, 21⟩ (delegationPeriodEnd 0)
#guard !reportTimely ⟨2022, 8, 1⟩ (delegationPeriodEnd 0)
#guard delegatedObjectionMonths true == 4

/-! ## Dates and transition (Arts. 46 to 48) -/

#guard inForce == ⟨2016, 4, 20⟩
#guard appliesFrom 8 == ⟨2018, 4, 21⟩
#guard appliesFrom 28 == ⟨2016, 10, 21⟩
#guard appliesFrom 44 == ⟨2016, 10, 21⟩
#guard appliesFrom 45 == ⟨2018, 3, 21⟩
-- Art. 47(1): gloves conforming to Directive 89/686 placed on 20 April 2019 may still be sold
-- in 2026; placed on 21 April 2019, they may not.
#guard legacyMayBeMadeAvailable ⟨2019, 4, 20⟩ true none
#guard !legacyMayBeMadeAvailable ⟨2019, 4, 21⟩ true none
-- Art. 47(2): a 2016 EC type-examination certificate expiring in 2021 covers placing in 2019;
-- one expiring in 2018 does not.
#guard legacyMayBeMadeAvailable ⟨2019, 1, 10⟩ true (some ⟨2021, 5, 1⟩)
#guard !legacyMayBeMadeAvailable ⟨2019, 1, 10⟩ true (some ⟨2018, 12, 31⟩)
-- Art. 47(2): a Directive certificate expiring in 2024 lapsed after 21 April 2023.
#guard legacyCertificateValid ⟨2024, 9, 1⟩ ⟨2023, 4, 21⟩
#guard !legacyCertificateValid ⟨2024, 9, 1⟩ ⟨2023, 4, 22⟩
-- Art. 47(2) (assumption): a Directive certificate expiring in 2024 supports placing a
-- compliant product in 2022, not in June 2023.
#guard typeExaminationBasisOk ⟨2022, 6, 1⟩ false (some ⟨2024, 9, 1⟩)
#guard !typeExaminationBasisOk ⟨2023, 6, 1⟩ false (some ⟨2024, 9, 1⟩)
#guard typeExaminationBasisOk ⟨2023, 6, 1⟩ true none
-- Art. 41a(3): after the emergency mode, only Art. 41c(7) still applies.
#guard art41c7Applies true true true && !emergencyRulesApply true true false
-- Arts. 4 and 47: a compliant new product is always fine.
#guard mayBeMadeAvailable true false ⟨2025, 1, 1⟩ false none

end EuLaw.InternalMarket.PPERegulationTests
