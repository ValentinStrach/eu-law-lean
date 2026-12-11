import EuLawLean.Food.PesticideResidues

/-!
# Tests for Regulation (EC) No 396/2005 (pesticide residues)

Realistic cases for Arts. 2, 3, 6, 7, 10 to 20, 28, 29, 31, 32, 35, 42, 49 and 50.
-/

namespace EuLaw.Food.PesticideResiduesTests

open EuLaw.Time EuLaw.Food.PesticideResidues

-- Fixtures (values are illustrative, not transcribed from the Annexes).
-- An Annex II MRL of 0,5 mg/kg for a fungicide on apples.
def applesFungicide : Listing := { specific := some (.annexII, { value := 500 }) }
-- An Annex II MRL set at the LOD, 0,01 mg/kg, for an insecticide on grapes.
def grapesAtLod : Listing := { specific := some (.annexII, { value := 10, atLod := true }) }
-- A temporary MRL in Annex III for honey, 0,05 mg/kg.
def honeyTemp : Listing := { specific := some (.annexIII, { value := 50 }) }
-- A substance in Annex IV (no MRL required), e.g. a basic substance.
def annexIVSubstance : Listing := { annexIV := true }
-- An Annex V default of 0,05 mg/kg for the substance, no specific MRL.
def annexVDefault : Listing := { annexV := some 50 }
-- No listing at all: the 0,01 mg/kg default.
def unlisted : Listing := {}

-- Art. 18(1)(a): the specific MRL.
#guard applicableMrl applesFungicide = some 500
#guard compliant applesFungicide 500
#guard !compliant applesFungicide 501
-- Art. 18(1)(b): default 0,01 mg/kg; Annex V default; Annex IV no limit.
#guard applicableMrl unlisted = some 10
#guard compliant unlisted 10
#guard !compliant unlisted 11
#guard applicableMrl annexVDefault = some 50
#guard compliant annexVDefault 40
#guard applicableMrl annexIVSubstance = none
#guard compliant annexIVSubstance 100000
-- Art. 15(1): Annex III MRLs are temporary.
#guard isTemporary honeyTemp
#guard !isTemporary applesFungicide

-- Art. 18(1): a lot with two residues, one above its MRL.
def appleLot : List (Listing × Nat) := [(applesFungicide, 320), (unlisted, 15)]
#guard !lotCompliant appleLot
#guard lotCompliant [(applesFungicide, 320), (unlisted, 7)]

-- Art. 2(2): apples for juice concentrate used as industrial alcohol feedstock (evidenced).
#guard !regulationApplies { use := .nonFoodManufacture, useEvidenced := true }
-- Art. 2(2): the claim without evidence does not take the product out of scope.
#guard regulationApplies { use := .nonFoodManufacture }
-- Art. 2(2)(b): seed potatoes for planting.
#guard !regulationApplies { use := .sowingOrPlanting, useEvidenced := true }
-- Art. 2(1): a product not covered by Annex I.
#guard !regulationApplies { inAnnexI := false }
-- Art. 2(3): treated before export, destination requires it: MRLs do not apply.
#guard !mrlsApply { exportTreated := true, destinationRequiresTreatment := true }
#guard mrlsApply { exportTreated := true }

-- Art. 18 and Art. 49(1): placing on the market.
#guard !mayPlace { residues := appleLot }
#guard mayPlace { residues := appleLot, producedOrImported := ⟨2008, 8, 31⟩ }
#guard !mayPlace { residues := appleLot, producedOrImported := ⟨2008, 9, 1⟩ }
-- Art. 18(3): stored apples fumigated after harvest, Annex II residue 0,8 mg/kg against 0,5.
def fumigatedLot : List (Listing × Nat) := [(applesFungicide, 800), (unlisted, 5)]
#guard !lotCompliant fumigatedLot
#guard mayPlace { residues := fumigatedLot, derogation := some (.fumigant true true true true) }
#guard !mayPlace { residues := fumigatedLot, derogation := some (.fumigant true false true true) }
#guard !mayPlace { residues := fumigatedLot, derogation := some (.fumigant true true true true), inAuthorisingState := false }
-- Art. 18(3) does not reach a residue above the default (15 against 10 µg/kg).
#guard !mayPlace { residues := appleLot, derogation := some (.fumigant true true true true) }
-- Art. 18(4): exceptional authorisation covers it if there is no unacceptable risk.
#guard mayPlace { residues := appleLot, derogation := some (.exceptional false) }
-- Art. 18(4): an unacceptable risk defeats the exceptional authorisation.
#guard !mayPlace { residues := appleLot, derogation := some (.exceptional true) }
#guard (Derogation.exceptional false).mustNotify
-- Art. 18(2): national bans barred for compliant lots and Annex IV substances.
#guard nationalBanBarred [(applesFungicide, 320), (annexIVSubstance, 900)]
#guard !nationalBanBarred appleLot

-- Art. 20(1): apple juice, factor 0,6 (3/5): raw MRL 0,5 mg/kg allows 300 µg/kg.
#guard processedCompliant none applesFungicide ⟨3, 5⟩ 300
#guard !processedCompliant none applesFungicide ⟨3, 5⟩ 301
-- Art. 20(1): raisins from grapes with an MRL at the LOD, drying factor 4: 40 µg/kg.
#guard processedCompliant none grapesAtLod ⟨4, 1⟩ 40
#guard !processedCompliant none grapesAtLod ⟨4, 1⟩ 41
-- Art. 20(1): an own MRL for the processed product prevails.
#guard processedCompliant (some 100) applesFungicide ⟨3, 5⟩ 100
#guard !processedCompliant (some 100) applesFungicide ⟨3, 5⟩ 150

-- Art. 19: blending a lot at 0,6 mg/kg with clean apples (MRL 0,5 mg/kg).
def hot : Input := { mass := 1000, listing := applesFungicide, residue := 600 }
def clean : Input := { mass := 3000, listing := applesFungicide, residue := 100 }
#guard mixtureWithin [hot, clean] 500
#guard !mixtureMayBePlaced [hot, clean] 500
#guard mixtureMayBePlaced [clean, clean] 500
#guard !mixingProhibited [hot, clean] false

-- Art. 3(2)(g): an import tolerance for a substance not authorised in the Union for
-- reasons other than public health.
#guard isImportTolerance { forImports := true, useNotAuthorisedNonHealth := true }
#guard !isImportTolerance { forImports := true }
-- Art. 6: applicants; Art. 6(4): recipient of an import tolerance application.
#guard mayApply (.healthInterest true)
#guard !mayApply (.healthInterest false)
#guard mayApply .memberState
#guard importToleranceRecipient true = .rapporteur
#guard importToleranceRecipient false = .designatedByCommission
-- Art. 10(1): an opinion without the anticipated LOD is incomplete.
#guard !(Opinion.complete { analyticalMethod := true, anticipatedLod := false, intakeRisk := true })

-- Art. 11(1): application received Monday 2 March 2026: three months end Tuesday 2 June 2026.
#guard Date.ofDays (efsaDeadline [] ⟨2026, 3, 2⟩ false 0) = ⟨2026, 6, 2⟩
-- Exceptional case: six months, Wednesday 2 September 2026.
#guard Date.ofDays (efsaDeadline [] ⟨2026, 3, 2⟩ true 0) = ⟨2026, 9, 2⟩
-- Art. 11(2): 30 days of suspension: 1 April + 3 months = Wednesday 1 July 2026.
#guard Date.ofDays (efsaDeadline [] ⟨2026, 3, 2⟩ false 30) = ⟨2026, 7, 1⟩
-- Art. 11(1): three months from 31 March 2026 end on the last day of June (Tuesday 30 June).
#guard Date.ofDays (efsaDeadline [] ⟨2026, 3, 31⟩ false 0) = ⟨2026, 6, 30⟩
-- Art. 7(2): a period of 25 months for supplementary information is unlawful.
#guard supplementaryPeriodLawful [] ⟨2026, 1, 15⟩ ⟨2027, 12, 15⟩
#guard !supplementaryPeriodLawful [] ⟨2026, 1, 15⟩ ⟨2028, 2, 15⟩
-- Art. 14(1): opinion received 15 May 2026: draft due Monday 17 August 2026 (15 August is a
-- Saturday).
#guard Date.ofDays (commissionDraftDeadline [] ⟨2026, 5, 15⟩) = ⟨2026, 8, 17⟩
-- Art. 13: request within two months of awareness on 10 February 2026: Friday 10 April 2026.
#guard Date.ofDays (reviewRequestDeadline [] ⟨2026, 2, 10⟩) = ⟨2026, 4, 10⟩
-- Art. 12(1): substance approved 1 July 2025: review due Wednesday 1 July 2026.
#guard Date.ofDays (reviewDeadline [] ⟨2025, 7, 1⟩) = ⟨2026, 7, 1⟩

-- Art. 15(1): approved substance to Annex II; non-approved, not in Annex II, to Annex III.
#guard targetAnnex true false none = some .annexII
#guard targetAnnex false false none = some .annexIII
#guard targetAnnex false true none = none
-- Art. 15(2): non-approval on 1 March 2025; deletion after one, two or four years.
#guard tempMrlDeletion ⟨2025, 3, 1⟩ false false false = ⟨2026, 3, 1⟩
#guard tempMrlDeletion ⟨2025, 3, 1⟩ true false true = ⟨2027, 3, 1⟩
#guard tempMrlDeletion ⟨2025, 3, 1⟩ true true true = ⟨2029, 3, 1⟩
#guard tempMrlDeletion ⟨2025, 3, 1⟩ true true false = ⟨2027, 3, 1⟩
-- Art. 16(2): honey MRL included 1 June 2020 reassessed by 1 June 2030; new product by 2024.
#guard reassessBy .honey ⟨2020, 6, 1⟩ ⟨2099, 1, 1⟩ = ⟨2030, 6, 1⟩
#guard reassessBy .newProduct ⟨2020, 6, 1⟩ ⟨2099, 1, 1⟩ = ⟨2024, 6, 1⟩
#guard reassessBy .essentialUse ⟨2020, 6, 1⟩ ⟨2022, 6, 1⟩ = ⟨2022, 6, 1⟩
-- Art. 17.
#guard !efsaOpinionNeeded true

-- Art. 28(3), Art. 29(2), Art. 31(1), Art. 32(5).
#guard !labQualified false
#guard communityProgrammeDraftDue 2027 = ⟨2027, 6, 30⟩
def fullReport : Report := { results := true, lods := true, proficiency := true, accreditation := true }
#guard reportCompliant fullReport 2026 ⟨2026, 8, 31⟩
#guard !reportCompliant fullReport 2026 ⟨2026, 9, 1⟩
#guard !reportCompliant { fullReport with lods := false } 2026 ⟨2026, 7, 1⟩
#guard annualReportDue 2027 = ⟨2027, 2, 28⟩
#guard annualReportDue 2028 = ⟨2028, 2, 29⟩
-- Art. 42(2): a fee above the actual cost, without a fixed scale.
#guard !feeLawful true 1200 1000 false
#guard feeLawful true 900 1000 false

-- Art. 35: event on Monday 7 December 2026.
-- Fresh produce: seven days, Monday 14 December 2026.
#guard Date.ofDays (emergencyDeadline [] ⟨2026, 12, 7⟩ true) = ⟨2026, 12, 14⟩
-- Otherwise 10 working days: Monday 21 December 2026.
#guard Date.ofDays (emergencyDeadline [] ⟨2026, 12, 7⟩ false) = ⟨2026, 12, 21⟩
-- With Christmas holidays: event Friday 19 December 2025, seven days end Friday 26 December
-- (a holiday), so Monday 29 December 2025.
#guard Date.ofDays (emergencyDeadline Reg1182_71.christmas2025 ⟨2025, 12, 19⟩ true) = ⟨2025, 12, 29⟩
#guard emergencyDeadline Reg1182_71.christmas2025 ⟨2025, 12, 19⟩ true ≤ emergencyDeadline Reg1182_71.christmas2025 ⟨2025, 12, 19⟩ false

-- Art. 50.
#guard inForce = ⟨2005, 4, 5⟩
#guard applicationDate = ⟨2008, 9, 1⟩
#guard chapterIIIApplies ⟨2008, 9, 1⟩
#guard !chapterIIIApplies ⟨2008, 8, 31⟩

end EuLaw.Food.PesticideResiduesTests
