import EuLawLean.Agriculture.MedicatedFeed

/-!
# Tests for medicated feed, Regulation (EU) 2019/4

Realistic cases for the key dates (Arts. 7(3), 15, 20, 22, 24 and 26), scope and the export
exemption (Art. 2), approval exemptions (Art. 13), the transitional declaration (Art. 15),
prescription validity, treatment limits and the 50 % ration rule (Art. 16), the use rules
(Art. 17), the labelling tolerances (Art. 9(3), Annex IV) and the Annex II, III and V lists.
Fixture names are generic; they describe no real product.
-/

namespace EuLaw.Agriculture.MedicatedFeed.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Agriculture.MedicatedFeed

/-! ## Key dates (Arts. 7(3), 15, 20, 22, 24 and 26) -/

-- Art. 26: published 7.1.2019 (OJ L 4); entry into force on the twentieth day after: 27.1.2019.
#guard published == ⟨2019, 1, 7⟩
#guard entryIntoForce == ⟨2019, 1, 27⟩
#guard decide (published < entryIntoForce)
-- Art. 26(2): application from 28.1.2022.
#guard application == ⟨2022, 1, 28⟩
#guard decide (entryIntoForce < application)
-- Art. 22(2): penalty rules due on the date of application.
#guard penaltiesNotificationDue == application
-- Art. 15(1): declaration due 28.7.2022; Art. 7(3): cross-contamination levels due 28.1.2023.
#guard approvalDeclarationDue == ⟨2022, 7, 28⟩
#guard crossContaminationLevelsDue == ⟨2023, 1, 28⟩
#guard decide (application < approvalDeclarationDue ∧ approvalDeclarationDue < crossContaminationLevelsDue)
-- Art. 20(2): five-year delegation from 27.1.2019; report 9 months and opposition 3 months
-- before the end on 27.1.2024.
#guard delegationPeriodEnd == ⟨2024, 1, 27⟩
#guard delegationReportDue == ⟨2023, 4, 27⟩
#guard extensionOppositionDue == ⟨2023, 10, 27⟩
#guard decide (delegationStart < delegationReportDue ∧ delegationReportDue < extensionOppositionDue
  ∧ extensionOppositionDue < delegationPeriodEnd)
-- Art. 24: the Art. 7(3) delegated acts may be adopted from entry into force, before application.
#guard decide (entryIntoForce < application)

/-! ## Scope and definitions (Arts. 2 and 3) -/

-- Art. 2(1)(c): Arts. 9, 16, 17 and 18 do not apply to export-labelled products; Art. 8 does.
#guard articleAppliesToExport 9 == false
#guard articleAppliesToExport 16 == false
#guard articleAppliesToExport 17 == false
#guard articleAppliesToExport 18 == false
#guard articleAppliesToExport 8 == true
-- Art. 2(2): a veterinary medicinal product alone is out of scope; included in medicated feed it
-- is in scope.
#guard vmpInScope false == false
#guard vmpInScope true == true
-- Art. 3(2)(a) and (b): a product cannot be both medicated feed and an intermediate product.
example : ¬ (∃ ready h v e, isMedicatedFeed ready h v = true ∧
    isIntermediateProduct ready h e = true) := by
  rintro ⟨ready, h, v, e, hm, hi⟩
  exact medicatedFeed_xor_intermediate ready h v e hm hi

/-! ## Operators, obligations, approval and transition (Arts. 4, 5, 8, 10, 13, 15) -/

-- Art. 13(1) and (2): approval required for producers, exempt for the three Art. 13(2) categories.
#guard approvalRequired .feedMill == true
#guard approvalRequired .mobileMixer == true
#guard approvalRequired .onFarmMixer == true
#guard approvalRequired .farmerOwnUse == false
#guard approvalRequired .traderNoPremises == false
#guard approvalRequired .sealedTransportOrStorage == false
-- Art. 4(2): the own-farm farmer is exempt from Art. 4(1) but Annex I Section 5 still applies.
#guard annexIComplianceRequired .farmerOwnUse == false
#guard annexISection5Required .farmerOwnUse == true
-- Art. 8: no anticipated production for on-farm or mobile mixers, nor with Art. 112/113 products.
#guard anticipatedProductionAllowed .onFarmMixer false == false
#guard anticipatedProductionAllowed .mobileMixer false == false
#guard anticipatedProductionAllowed .feedMill false == true
#guard anticipatedProductionAllowed .feedMill true == false
-- Art. 10(2): the sealed-packaging exemption only for mobile mixers supplying directly.
#guard packagingExemption .mobileMixer true == true
#guard packagingExemption .mobileMixer false == false
#guard packagingExemption .feedMill true == false
-- Art. 15: on 28.7.2022 activities may continue without the declaration; on 29.7.2022 the
-- approval must be suspended.
#guard mayContinueUnderTransitional false ⟨2022, 7, 28⟩ == true
#guard mayContinueUnderTransitional false ⟨2022, 7, 29⟩ == false
#guard suspensionRequired false ⟨2022, 7, 29⟩ == true
#guard suspensionRequired true ⟨2022, 7, 29⟩ == false
-- Art. 5: an unauthorised veterinary medicinal product can never be used (Art. 5(1)).
def compAllOk : CompositionCheck :=
  ⟨true, true, true, true, true⟩
def compUnauthorised : CompositionCheck :=
  ⟨false, true, true, true, true⟩
#guard compositionCompliant compAllOk == true
#guard compositionCompliant compUnauthorised == false
#guard compositionCompliant { compAllOk with totalWithinMaximum := false } == false

/-! ## Prescription validity, treatment and ration rules (Art. 16) -/

def rxAntimicrobialFood : Prescription :=
  { basis := .diagnosedDisease, issued := ⟨2022, 1, 28⟩, animalClass := .foodProducing,
    antimicrobialVmps := 1, containsAntibiotic := true, dailyRationBp := 6000,
    ruminants := true, complementaryFeedBp := 5000, mineralFeed := false }

-- Art. 16(8): five days for antimicrobials, whatever the animal class: valid on 2.2.2022
-- (28.1.2022 + 5 days), invalid on 3.2.2022.
#guard rxAntimicrobialFood.validOn ⟨2022, 2, 2⟩ == true
#guard rxAntimicrobialFood.validOn ⟨2022, 2, 3⟩ == false

def rxFoodNoAntimicrobial : Prescription :=
  { basis := .diagnosedDisease, issued := ⟨2022, 1, 28⟩, animalClass := .foodProducing,
    antimicrobialVmps := 0, containsAntibiotic := false, dailyRationBp := 5000,
    ruminants := false, complementaryFeedBp := 0, mineralFeed := false }

-- Art. 16(8): three weeks for food-producing animals: valid on 18.2.2022 (28.1.2022 + 21 days),
-- invalid on 19.2.2022.
#guard rxFoodNoAntimicrobial.validOn ⟨2022, 2, 18⟩ == true
#guard rxFoodNoAntimicrobial.validOn ⟨2022, 2, 19⟩ == false

def rxNonFood : Prescription :=
  { basis := .immunological, issued := ⟨2022, 1, 28⟩, animalClass := .nonFoodOther,
    antimicrobialVmps := 0, containsAntibiotic := false, dailyRationBp := 5000,
    ruminants := false, complementaryFeedBp := 0, mineralFeed := false }

-- Art. 16(8): six months for non-food-producing animals other than fur animals:
-- valid on 28.7.2022 (28.1.2022 + 6 months), invalid on 29.7.2022.
#guard rxNonFood.validOn ⟨2022, 7, 28⟩ == true
#guard rxNonFood.validOn ⟨2022, 7, 29⟩ == false

-- Art. 16(8): ordering of the validity periods for any date of issuance.
example (d : Date) (hd : d.Valid) :
    (Period.days 5).lastDay d < (Period.weeks 3).lastDay d ∧
    (Period.weeks 3).lastDay d < (Period.months 6).lastDay d :=
  validity_periods_ordered d hd
-- Art. 16(7): two weeks is always strictly shorter than one month.
example (d : Date) (hd : d.Valid) :
    (Period.weeks 2).lastDay d < (Period.months 1).lastDay d :=
  antibiotic_treatment_shorter d hd
-- Art. 16(6) and 17(7): the five-year record retention outlasts the six-month validity.
example (d : Date) (hd : d.Valid) :
    (Period.months 6).lastDay d < (recordRetentionEnd d).toDays :=
  retention_outlasts_validity d hd

-- Art. 16(9): at most one antimicrobial-containing veterinary medicinal product per
-- prescription.
#guard atMostOneAntimicrobial rxFoodNoAntimicrobial == true
#guard atMostOneAntimicrobial rxAntimicrobialFood == true
#guard atMostOneAntimicrobial { rxAntimicrobialFood with antimicrobialVmps := 2 } == false
-- Art. 16(10)(c): at least 50 % (5000 bp) of the daily feed ration on a dry matter basis.
#guard rationShareOk 5000 == true
#guard rationShareOk 4999 == false
-- Art. 16(10)(c) for ruminants: at least 50 % of the complementary feed, except mineral feed.
#guard ruminantShareOk 5000 false == true
#guard ruminantShareOk 4000 false == false
#guard ruminantShareOk 4000 true == true
-- Art. 16(7): the single-treatment rule applies to food-producing and fur animals only.
#guard singleTreatmentOnly .foodProducing == true
#guard singleTreatmentOnly .fur == true
#guard singleTreatmentOnly .nonFoodOther == false
-- Art. 16(5): professional prescriptions exclude antimicrobials and stay in one Member State.
#guard professionalPrescriptionConstraints true true == false
#guard professionalPrescriptionConstraints false true == true
#guard professionalPrescriptionConstraints false false == false
-- Art. 16(11): Union-wide recognition only for the Art. 16(2), (3) and (4) bases.
#guard recognisedThroughoutUnion .diagnosedDisease == true
#guard recognisedThroughoutUnion .immunological == true
#guard recognisedThroughoutUnion .antiparasiticInfestation == true
#guard recognisedThroughoutUnion .qualifiedProfessional == false

/-! ## Labelling, tolerances, advertising, lists (Arts. 9, 11; Annexes II to V) -/

-- Annex II: 24 antimicrobial active substances, all distinct.
#guard annexII.length == 24
#guard annexII.eraseDups.length == 24
#guard ("Colistin" ∈ annexII)
#guard !("Aspirin" ∈ annexII)
-- Annex III: 10 label particulars; Art. 9(1): all are required.
#guard annexIII.length == 10
#guard labelCompliant annexIII == true
#guard labelCompliant (annexIII.erase .disposalWarning) == false
-- Annex V: 16 prescription items (Art. 16(6)).
#guard annexV.length == 16
-- Annex IV: antimicrobials 10 % (1000 bp); others ±10 % above 500 mg/kg, ±20 % at or below.
#guard toleranceBp true 100 == 1000
#guard toleranceBp true 600 == 1000
#guard toleranceBp false 500 == 2000
#guard toleranceBp false 501 == 1000
-- Annex IV worked examples (Art. 9(3)): 10 % of 1000 mg/kg is 100 mg/kg.
#guard withinTolerance 1000 1100 (toleranceBp true 1000) == true
#guard withinTolerance 1000 1101 (toleranceBp true 1000) == false
-- ±10 % at 600 mg/kg: 660 ok, 661 not.
#guard withinTolerance 600 660 (toleranceBp false 600) == true
#guard withinTolerance 600 661 (toleranceBp false 600) == false
-- ±20 % at 400 mg/kg: 480 ok, 481 not.
#guard withinTolerance 400 480 (toleranceBp false 400) == true
#guard withinTolerance 400 481 (toleranceBp false 400) == false
-- Art. 11(1): advertising only exclusively to veterinarians; Art. 11(3) and (4): no promotional
-- distribution of antimicrobials.
#guard advertisingAllowed true == true
#guard advertisingAllowed false == false
#guard promotionalDistributionAllowed false true == true
#guard promotionalDistributionAllowed true true == false
-- Art. 17(3): no prophylaxis with antimicrobial medicated feed.
#guard prophylaxisAllowed true == false
#guard prophylaxisAllowed false == true
-- Art. 17(2): use only per prescription, for the identified animals, without cross-contamination
-- and not expired.
#guard useCompliant true true true true == true
#guard useCompliant true true true false == false
-- Art. 23: on-farm mixing without veterinary medicinal products is exempt from Annex II to
-- Regulation (EC) No 183/2005; mixing with them requires Annex II compliance.
#guard reg183_2005Art5 true false == true
#guard reg183_2005Art5 false false == false

end EuLaw.Agriculture.MedicatedFeed.Tests
