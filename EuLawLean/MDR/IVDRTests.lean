import EuLawLean.MDR.IVDR

/-!
# Regulation (EU) 2017/746 (IVDR): tests with stylised cases

The devices are invented. Classifications follow the text of Annex VIII; the guidance of the
Medical Device Coordination Group (MDCG 2020-16) is not relied on.
-/

namespace EuLaw.MDR.IVDRTests

open EuLaw.Time EuLaw.MDR.IVDR

/-! ## Art. 113: dates -/

#guard entryIntoForce == ⟨2017, 5, 25⟩
#guard applies == ⟨2022, 5, 26⟩
-- Art. 113(3)(e): UDI carriers on class D labels from 2023, class A from 2027.
#guard udiCarrierFrom .D == ⟨2023, 5, 26⟩
#guard udiCarrierFrom .A == ⟨2027, 5, 26⟩

/-! ## Annex VIII: classification -/

/-- Screening of donated blood for HIV (Rule 1, first indent). -/
def bloodScreening : Purpose := { rule1 := [.donationSafety] }
#guard classify bloodScreening == .D

/- A viral load assay for a life-threatening infection (Rule 1, third indent). -/
#guard classify { rule1 := [.infectiousLoad] } == .D

/- ABO grouping (Rule 2, listed marker) and a minor blood group antigen (Rule 2). -/
#guard classify { bloodGrouping := true, listedMarker := true } == .D
#guard classify { bloodGrouping := true } == .C

/- A chlamydia test (Rule 3(a)), a companion diagnostic (Rule 3(f)), a cancer marker
    (Rule 3(h)), a genetic test (Rule 3(i)). -/
#guard classify { rule3 := [.sexuallyTransmitted] } == .C
#guard classify { rule3 := [.companion] } == .C
#guard classify { rule3 := [.cancer] } == .C
#guard classify { rule3 := [.genetic] } == .C

/- Self-tests (Rule 4(a)): blood glucose for diabetics is class C; pregnancy, cholesterol and
    urine strips are class B. -/
#guard classify { selfTesting := true } == .C
#guard classify { selfTesting := true, selfTestException := some .pregnancy } == .B
#guard classify { selfTesting := true, selfTestException := some .cholesterol } == .B
#guard classify { selfTesting := true, selfTestException := some .urineAnalytes } == .B

/- An HIV self-test: Rule 1 and Rule 4 both apply, the higher class wins (Section 1.9). -/
#guard classify { rule1 := [.highPropagation], selfTesting := true } == .D

/- A near-patient CRP test: Rule 4(b) sets no class, and Rule 6 gives class B. -/
#guard classify { nearPatient := true } == .B
/- A near-patient troponin test for a life-threatening condition: Rule 3(k). -/
#guard classify { nearPatient := true, rule3 := [.lifeThreateningManagement] } == .C

/- Rule 5: a specimen receptacle, a general buffer, an analyser. -/
#guard classify { rule5 := some .specimenReceptacle } == .A
#guard classify { rule5 := some .generalLaboratory } == .A
#guard classify { rule5 := some .instrument } == .A

/- Rule 6: a test for vitamin D levels with no special purpose. -/
#guard classify {} == .B

/- Rule 7: a control without an assigned value. -/
#guard classify { controlWithoutValue := true } == .B

/- Section 1.8: an assay for hepatitis C status (Rule 3(e)) also claimed for screening
    donated blood (Rule 1): class D. -/
#guard classifyAll { rule3 := [.infectiveStatus] } [bloodScreening] == .D

/- Sections 1.4 to 1.6: the calibrator of a class D assay is class D; an accessory is
    classified in its own right. -/
#guard productClass (.follows .D) { rule5 := some .generalLaboratory } [] == .D
#guard productClass .ownRight { rule5 := some .generalLaboratory } [] == .A

/-! ## Art. 48: conformity assessment -/

-- A class D blood screening assay with an EU reference laboratory, no common
-- specifications, first certification of its type.
#guard (route { cls := .D, referenceLaboratory := true, commonSpecifications := false,
                firstCertification := true }) ==
  some { annexes := [9], notifiedBody := true, review := .everyDevice,
         referenceLaboratoryTesting := true, expertPanel := true }
-- The same assay certified under Annexes X and XI.
#guard ((route { cls := .D, alternativeRoute := true }).map Route.annexes) == some [10, 11]
-- A class C companion diagnostic: every device's documentation, and a medicines authority.
#guard (route { cls := .C, companion := true }) ==
  some { annexes := [9], notifiedBody := true, review := .everyDevice, medicinesAuthority := true }
-- A class C self-test for glucose: one device per generic group, plus Section 5.1.
#guard (route { cls := .C, selfOrNearPatient := true }) ==
  some { annexes := [9], notifiedBody := true, review := .perGenericGroup, section5_1 := true }
-- A class B pregnancy self-test.
#guard (route { cls := .B, selfOrNearPatient := true }) ==
  some { annexes := [9], notifiedBody := true, review := .perCategory, section5_1 := true }
-- Class A: self-declared, unless sterile.
#guard (route { cls := .A }) == some { annexes := [], notifiedBody := false, review := .none }
#guard ((route { cls := .A, sterile := true }).map Route.review) == some .sterileAspects
-- A device for performance study.
#guard (route { cls := .D, performanceStudy := true }) == none

-- Art. 50(1): a new class D certificate is notified, a renewal is not.
#guard scrutinyNotification .D .initial
#guard !scrutinyNotification .D .renewal
#guard !scrutinyNotification .C .initial

/-! ## Art. 5(5): in-house devices -/

/-- A hospital laboratory test meeting every condition but (d). -/
def lab : InHouse :=
  { notTransferred := true, qualityManagement := true, iso15189 := true, noEquivalent := false,
    informsAuthority := true, publicDeclaration := true, documentation := true,
    manufacturedPerDocumentation := true, reviewsExperience := true }

#guard lab.exempt .C false ⟨2026, 12, 11⟩
-- From 31 December 2030 point (d) applies: an equivalent device on the market ends the
-- exemption.
#guard !lab.exempt .C false ⟨2030, 12, 31⟩
#guard ({ lab with noEquivalent := true } : InHouse).exempt .C false ⟨2030, 12, 31⟩
-- A kit made on an industrial scale by the hospital's spin-off is not in-house.
#guard !({ lab with industrialScale := true } : InHouse).exempt .C false ⟨2026, 12, 11⟩
-- Point (g): documentation is required for class D, and for class C only where the Member
-- State extends it.
#guard !({ lab with documentation := false } : InHouse).exempt .D false ⟨2026, 12, 11⟩
#guard ({ lab with documentation := false } : InHouse).exempt .C false ⟨2026, 12, 11⟩
#guard !({ lab with documentation := false } : InHouse).exempt .C true ⟨2026, 12, 11⟩
-- Before 26 May 2024 only point (a) applied.
#guard ({ lab with iso15189 := false } : InHouse).exempt .C false ⟨2023, 1, 10⟩
#guard !({ lab with iso15189 := false } : InHouse).exempt .C false ⟨2024, 5, 26⟩

/-! ## Art. 10a: supply interruptions -/

def stop : SupplyInterruption := { anticipated := ⟨2027, 6, 30⟩, seriousHarmForeseeable := true }
#guard stop.timely ⟨2026, 12, 30⟩
#guard !stop.timely ⟨2027, 1, 1⟩
#guard ({ stop with exceptional := true } : SupplyInterruption).timely ⟨2027, 6, 1⟩
-- Art. 10a applies from 10 January 2025: an interruption on 1 December 2024 needed no notice,
-- one on 1 March 2025 was covered by a notice given on 10 January 2025.
#guard ({ anticipated := ⟨2024, 12, 1⟩, seriousHarmForeseeable := true } : SupplyInterruption).timely ⟨2024, 11, 30⟩
#guard ({ anticipated := ⟨2025, 3, 1⟩, seriousHarmForeseeable := true } : SupplyInterruption).timely ⟨2025, 1, 10⟩
#guard !({ anticipated := ⟨2025, 3, 1⟩, seriousHarmForeseeable := true } : SupplyInterruption).timely ⟨2025, 1, 11⟩

/-! ## Arts. 82, 83 and 113(3)(f): vigilance -/

-- A false negative leading to a death, known on Wednesday 2 December 2026: 10 days, to
-- Saturday 12 December, moved to Monday 14 December (Reg 1182/71 Art. 3(4)).
#guard Date.ofDays (reportDeadline [] { awareness := ⟨2026, 12, 2⟩, deathOrDeterioration := true })
  == ⟨2026, 12, 14⟩
-- A serious public health threat known on Friday 4 December 2026: two working days, Tuesday.
#guard Date.ofDays (reportDeadline [] { awareness := ⟨2026, 12, 4⟩, publicHealthThreat := true })
  == ⟨2026, 12, 8⟩
-- Reporting channel with no notice yet, and with a notice on 15 January 2027.
#guard channel none ⟨2027, 12, 1⟩ == .nationalAuthority
#guard channel (some ⟨2027, 1, 15⟩) ⟨2027, 7, 14⟩ == .nationalAuthority
#guard channel (some ⟨2027, 1, 15⟩) ⟨2027, 7, 15⟩ == .eudamed
#guard decision2010_227Repealed (some ⟨2027, 1, 15⟩) == some ⟨2027, 7, 15⟩
-- Art. 83: more false positives than the stated specificity.
#guard ({ erroneousResults := true } : TrendFacts).reportRequired
#guard !({} : TrendFacts).reportRequired

/-! ## Art. 110: certificates and legacy devices -/

/-- A list A certificate (Annex II to the Directive) issued on 1 March 2019, ending on
    28 February 2024, with a written agreement signed in January 2024. -/
def certA : Certificate :=
  { issued := ⟨2019, 3, 1⟩, expiry := ⟨2024, 2, 28⟩, agreementBeforeExpiry := true }

#guard certA.validUntil == ⟨2027, 12, 31⟩
-- Without the agreement, the certificate ended in February 2024.
#guard ({ certA with agreementBeforeExpiry := false } : Certificate).validUntil == ⟨2024, 2, 28⟩
-- Withdrawn on 15 March 2023: valid until 14 March 2023, and not extended.
#guard ({ certA with withdrawn := some ⟨2023, 3, 15⟩ } : Certificate).validUntil == ⟨2023, 3, 14⟩
-- A certificate ending after 9 July 2024 is extended without conditions.
#guard ({ certA with expiry := ⟨2024, 10, 1⟩, agreementBeforeExpiry := false } :
  Certificate).validUntil == ⟨2027, 12, 31⟩
-- An Annex VI certificate of 2016 ending in 2026 became void on 27 May 2025: last day 26 May.
#guard ({ issued := ⟨2016, 9, 1⟩, expiry := ⟨2026, 9, 1⟩, annexVI := true } :
  Certificate).validUntil == ⟨2025, 5, 26⟩

/-- A self-declared class C cancer marker under the Directive, declaration of 2019. -/
def tumourMarker : LegacyDevice :=
  { cls := .C, basis := .selfDeclared ⟨2019, 6, 1⟩, qmsInPlace := some ⟨2025, 3, 1⟩,
    applicationLodged := some ⟨2026, 4, 30⟩, writtenAgreement := some ⟨2026, 9, 1⟩ }

#guard tumourMarker.endDate == some ⟨2028, 12, 31⟩
#guard tumourMarker.mayPlaceOnMarket ⟨2028, 12, 31⟩
#guard !tumourMarker.mayPlaceOnMarket ⟨2029, 1, 1⟩
-- Without a written agreement, it may be placed on the market until 26 September 2026 only.
#guard ({ tumourMarker with writtenAgreement := none } : LegacyDevice).mayPlaceOnMarket ⟨2026, 9, 26⟩
#guard !({ tumourMarker with writtenAgreement := none } : LegacyDevice).mayPlaceOnMarket ⟨2026, 9, 27⟩
-- A significant change in design ends the transition at once.
#guard !({ tumourMarker with significantChange := true } : LegacyDevice).mayPlaceOnMarket ⟨2026, 1, 5⟩
-- Units placed on the market in time may be sold afterwards (Art. 110(4)).
#guard tumourMarker.mayMakeAvailable ⟨2028, 12, 1⟩ ⟨2031, 3, 1⟩

-- A self-declared class B device: until 2029, application by 26 May 2027.
def vitaminD : LegacyDevice := { cls := .B, basis := .selfDeclared ⟨2015, 1, 1⟩ }
#guard vitaminD.endDate == some ⟨2029, 12, 31⟩
#guard vitaminD.applicationDeadline == ⟨2027, 5, 26⟩
-- No QMS by 26 May 2025: off the market from 27 May 2025.
#guard vitaminD.mayPlaceOnMarket ⟨2025, 5, 26⟩
#guard !vitaminD.mayPlaceOnMarket ⟨2025, 5, 27⟩
-- A non-sterile class A buffer is not a legacy device; a sterile specimen tube is.
#guard ({ cls := .A, basis := .selfDeclared ⟨2015, 1, 1⟩ } : LegacyDevice).endDate == none
#guard ({ cls := .A, sterile := true, basis := .selfDeclared ⟨2015, 1, 1⟩ } : LegacyDevice).endDate
  == some ⟨2029, 12, 31⟩

-- A device with the extended list A certificate: until 31 December 2027.
def hivAssay : LegacyDevice :=
  { cls := .D, basis := .certificate certA, qmsInPlace := some ⟨2024, 1, 1⟩,
    applicationLodged := some ⟨2025, 2, 1⟩, writtenAgreement := some ⟨2025, 6, 1⟩ }
#guard hivAssay.endDate == some ⟨2027, 12, 31⟩
#guard hivAssay.mayPlaceOnMarket ⟨2027, 12, 31⟩
#guard !hivAssay.mayPlaceOnMarket ⟨2028, 1, 1⟩

end EuLaw.MDR.IVDRTests
