import EuLawLean.InternalMarket.ConstructionProducts

/-!
# Regulation (EU) No 305/2011 (construction products): tests

Realistic cases run through `EuLaw.InternalMarket.ConstructionProducts`: the repeal in stages by
Regulation (EU) 2024/3110, declarations of performance for bricks, windows, on-site concrete and
heritage lime mortar, CE marking, the Annex V systems, the simplified procedures and the notified
body windows.
-/

namespace EuLaw.InternalMarket.ConstructionProductsTests

open EuLaw.Time EuLaw.InternalMarket.ConstructionProducts

/-! ## Repeal in stages (Arts. 94 and 95 of Regulation 2024/3110) -/

-- Art. 94: Art. 4 (declaration of performance) is still in force in 2030; Art. 1 is not.
#guard (Provision.art 4).inForceOn ⟨2030, 6, 1⟩ = true
#guard (Provision.art 1).inForceOn ⟨2030, 6, 1⟩ = false
-- Art. 94: Art. 1 was in force on the last day before the first stage.
#guard (Provision.art 1).inForceOn ⟨2026, 1, 7⟩ = true
#guard (Provision.art 1).inForceOn ⟨2026, 1, 8⟩ = false
-- Art. 94: Art. 21 (European Technical Assessment) and Annex IV went in 2026; Annex V stays.
#guard (Provision.art 21).repealDate == ⟨2026, 1, 8⟩
#guard (Provision.annex 4).repealDate == ⟨2026, 1, 8⟩
#guard (Provision.annex 5).repealDate == ⟨2040, 1, 8⟩
-- Art. 94: the emergency procedures of Arts. 38a to 38d stay until 2040.
#guard Provision.emergencyArt.inForceOn ⟨2039, 12, 31⟩ = true
#guard Provision.emergencyArt.inForceOn ⟨2040, 1, 8⟩ = false
-- Art. 94: Art. 64 (Standing Committee) stays; Art. 59 (market surveillance) went.
#guard (Provision.art 64).retained = true
#guard (Provision.art 59).retained = false

-- Art. 95(3), (8): a brick covered by EN 771-1 listed before 2026 stays under 305/2011.
def brick : Coverage := {}
#guard cpr2011Applies brick ⟨2028, 3, 1⟩ = true
-- Art. 95(10): once the reference is withdrawn on 1 July 2031, it no longer does.
def brickWithdrawn : Coverage := { henWithdrawnOn := some ⟨2031, 7, 1⟩ }
#guard cpr2011Applies brickWithdrawn ⟨2031, 6, 30⟩ = true
#guard cpr2011Applies brickWithdrawn ⟨2031, 7, 1⟩ = false
-- Art. 95(4): an anchor with an ETA may be placed until 9 January 2036, not after.
def anchor : Coverage := { coveredByHEN := false, conformsToETA := true }
#guard cpr2011Applies anchor ⟨2036, 1, 9⟩ = true
#guard cpr2011Applies anchor ⟨2036, 1, 10⟩ = false
-- Art. 95(5): an EAD superseded by a new specification closes the ETA route at once.
#guard cpr2011Applies { anchor with eadSuperseded := true } ⟨2030, 1, 1⟩ = false
-- Art. 95(4): the EADs themselves are valid until 9 January 2031.
#guard eadValid ⟨2031, 1, 9⟩ = true
#guard eadValid ⟨2031, 1, 10⟩ = false
-- Art. 94: nothing applies from 8 January 2040.
#guard cpr2011Applies brick ⟨2040, 1, 8⟩ = false
-- Art. 95(9), (10): implementing act adopted on 15 March 2027: new rules from 15 March 2028,
-- old references withdrawn by 15 March 2029.
#guard newRulesApplyFrom ⟨2027, 3, 15⟩ none == ⟨2028, 3, 15⟩
#guard withdrawalDeadline ⟨2027, 3, 15⟩ none == ⟨2029, 3, 15⟩
-- Art. 95(9): a later date set in the act prevails, an earlier one does not.
#guard newRulesApplyFrom ⟨2027, 3, 15⟩ (some ⟨2029, 1, 1⟩) == ⟨2029, 1, 1⟩
#guard newRulesApplyFrom ⟨2027, 3, 15⟩ (some ⟨2027, 6, 1⟩) == ⟨2028, 3, 15⟩

/-! ## Definitions (Art. 2) -/

-- Art. 2(1): a window installed permanently is a construction product; scaffolding is not.
#guard ({} : Product).isConstructionProduct = true
#guard ({ permanentIncorporation := false } : Product).isConstructionProduct = false
-- Art. 2(2): a door set with frame, leaf and fittings from one manufacturer is a kit.
#guard ({ components := 3 } : Product).isKit = true
#guard ({ components := 1 } : Product).isKit = false
-- Art. 2(27): 8 staff and EUR 1.5 million turnover is a micro-enterprise; 12 staff is not.
#guard isMicroEnterprise 8 150000000 300000000 = true
#guard isMicroEnterprise 12 150000000 150000000 = false

/-! ## Declaration of performance (Arts. 4 to 7) -/

-- Art. 4(1): clay bricks covered by a harmonised standard need a declaration.
#guard ({} : Placing).dopRequired = true
-- Art. 4(1): a product with neither a harmonised standard nor an ETA needs none.
#guard ({ coveredByHEN := false } : Placing).dopRequired = false
-- Art. 5(b): ready-mixed concrete produced on site, the manufacturer refrains.
def onSiteConcrete : Placing := { facts := { onSite := true }, refrains := true }
#guard onSiteConcrete.dopRequired = false
-- Art. 5: if national rules where it is used require the declaration, no derogation.
#guard { onSiteConcrete with declarationRequiredWhereUsed := true }.dopRequired = true
-- Art. 5(a): a custom staircase for one identified building, all conditions met.
def staircase : Placing := { facts := { nonSeries := true, specificOrder := true, singleWork := true, responsibleForIncorporation := true }, refrains := true }
#guard staircase.dopRequired = false
-- Art. 5(a): without the manufacturer's responsibility for safe incorporation, no ground.
#guard { staircase with facts := { staircase.facts with responsibleForIncorporation := false } }.dopRequired = true
-- Art. 5(c): lime mortar made traditionally to restore a listed church.
def limeMortar : Placing := { facts := { traditional := true, protectedWorks := true }, refrains := true }
#guard limeMortar.dopRequired = false
#guard limeMortar.facts.grounds == [.heritage]
-- Art. 5: an ETA-only product cannot use the derogation.
#guard { limeMortar with coveredByHEN := false, etaIssued := true }.dopRequired = true
-- Art. 4(2): advertising thermal performance outside the declaration is not allowed.
#guard ({} : Placing).mayGivePerformanceInfo true false = false
#guard ({} : Placing).mayGivePerformanceInfo true true = true
-- Art. 4(2): after an Art. 5 derogation, information may be given without a declaration.
#guard onSiteConcrete.mayGivePerformanceInfo false false = true

-- Art. 6: a declaration for a window under EN 14351-1, system 3.
def windowDoP : Declaration :=
  { productType := "WIN-2026-01", systems := [.s3], specification := "EN 14351-1:2006+A2:2016",
    intendedUses := ["external pedestrian doorsets and windows"],
    characteristics := [{ name := "Thermal transmittance", performance := .level 11, requiredWhereMadeAvailable := true }, { name := "Air permeability", performance := .cls "4" }, { name := "Resistance to wind load" }] }
#guard windowDoP.valid = true
-- Art. 6(3)(e): a characteristic required where made available cannot be left "NPD".
def windowNPD : Declaration := { windowDoP with characteristics := [{ name := "Thermal transmittance", requiredWhereMadeAvailable := true }, { name := "Air permeability", performance := .cls "4" }] }
#guard windowNPD.valid = false
-- Art. 6(3)(c): all "NPD" is not a declaration.
#guard { windowDoP with characteristics := [{ name := "Air permeability" }] }.valid = false
-- Art. 6(2)(b): the system must be stated.
#guard { windowDoP with systems := [] }.valid = false
-- Art. 6(3)(g): with an ETA every characteristic in it must be declared.
def burglar : Characteristic := { name := "Burglar resistance", inETA := true }
#guard { windowDoP with etaIssued := true, characteristics := windowDoP.characteristics ++ [burglar] }.valid = false

-- Art. 7(1): 500 windows to one contractor in one batch: one copy suffices.
#guard copiesToSupply 500 true = 1
#guard copiesToSupply 500 false = 500
-- Art. 7(2): paper requested but only an e-mail sent: not compliant.
#guard ({ units := 1, copies := 1, paperRequested := true } : Supply).compliant = false
#guard ({ units := 1, copies := 1, paperRequested := true, paperSupplied := true } : Supply).compliant = true
-- Art. 7(3): website publication under the delegated act.
#guard ({ units := 40, copies := 0, website := true, paperRequested := true } : Supply).compliant = true
-- Art. 7(4): wrong language.
#guard ({ units := 1, copies := 1, language := false } : Supply).compliant = false

/-! ## CE marking (Arts. 8 and 9) -/

-- Art. 8(2): no declaration, no CE marking.
#guard ({ dopDrawnUp := false } : CEMarking).lawful = false
#guard ({} : CEMarking).lawful = true
-- Art. 8(1), Art. 30(1) of Regulation 765/2008: affixed by a distributor.
#guard ({ general := { affixedBy := .distributor } } : CEMarking).lawful = false
-- Art. 9(2): system 1 (fire doors) requires the notified body number.
#guard ({ systems := [.s1] } : CEMarking).lawful = false
#guard ({ systems := [.s1], notifiedBodyNumber := some 1234 } : CEMarking).lawful = true
-- Art. 9(1): on the delivery note although the product could bear it.
#guard ({ placement := .documents } : CEMarking).lawful = false
-- Art. 9(1): loose aggregates: on the accompanying documents.
#guard ({ placement := .documents, productOrLabelPossible := false } : CEMarking).lawful = true
-- Art. 9(3): affixed after placing on the market.
#guard ({ beforePlacing := false } : CEMarking).lawful = false
-- Art. 9(2): year missing.
#guard ({ particulars := { year := false } } : CEMarking).lawful = false
-- Art. 8(3), (4): national marks and obstacles.
#guard nationalMarkingAllowed true = false
#guard mayImpede true true = false
#guard mayImpede true false = true

/-! ## Economic operators (Arts. 11 to 16) -/

-- Art. 11(2): placed on 15 March 2026, documents kept until 15 March 2036.
#guard retentionEnd ⟨2026, 3, 15⟩ == ⟨2036, 3, 15⟩
-- Art. 11(2): placed on 29 February 2028, kept until 29 February 2038 clamps to 28 February.
#guard retentionEnd ⟨2028, 2, 29⟩ == ⟨2038, 2, 28⟩
-- Art. 11(2), second subparagraph: a delegated act could set 15 years for a family.
#guard retentionEnd ⟨2026, 3, 15⟩ 15 == ⟨2041, 3, 15⟩
-- Arts. 12(2)(a), 13(8): the representative and the importer keep the declaration.
#guard keepsDoP .authorisedRepresentative = true
#guard keepsDoP .importer = true
-- Art. 12(1): the mandate cannot include drawing up the technical documentation.
#guard ({ technicalDocumentation := true } : Mandate).lawful = false
#guard ({} : Mandate).lawful = true
-- Art. 15: a distributor selling insulation panels under its own brand.
#guard treatedAsManufacturer .distributor true false = true
#guard treatedAsManufacturer .distributor false false = false
-- Art. 13(2): an importer who suspects non-conformity may not place the product.
#guard ({ suspectsNonConformity := true } : ImporterChecks).mayPlace = false
#guard ({} : ImporterChecks).mayPlace = true
-- Art. 14(2): a distributor without instructions in the national language.
#guard distributorMayMakeAvailable true true false true false = false

/-! ## Harmonised standards (Art. 17) -/

-- Art. 17(5): coexistence from 1 November 2026 to 1 November 2027.
#guard basisAllowed .harmonisedStandard ⟨2026, 11, 1⟩ ⟨2027, 11, 1⟩ ⟨2026, 10, 31⟩ = false
#guard basisAllowed .nationalStandard ⟨2026, 11, 1⟩ ⟨2027, 11, 1⟩ ⟨2027, 5, 1⟩ = true
#guard basisAllowed .nationalStandard ⟨2026, 11, 1⟩ ⟨2027, 11, 1⟩ ⟨2027, 11, 1⟩ = false
-- C-630/16 Anstar: anchors cast into concrete with a structural function are covered by
-- EN 1090-1; without one the ruling does not decide.
#guard en1090Covers true true = some true
#guard en1090Covers true false = none

/-! ## Annex V -/

-- Annex V: notified bodies per system.
#guard AVCPSystem.s1plus.notifiedBody = some .productCertification
#guard AVCPSystem.s2plus.notifiedBody = some .fpcCertification
#guard AVCPSystem.s3.notifiedBody = some .laboratory
#guard AVCPSystem.s3plus.notifiedBody = some .assessmentValidation
#guard AVCPSystem.s4.involvesNotifiedBody = false
-- Annex V: five systems involve a notified body.
#guard (AVCPSystem.all.filter AVCPSystem.involvesNotifiedBody).length = 5
-- Annex V, point 1.6: with an ETA, the system 1 certification body skips the type assessment.
#guard withETA true (bodyTasks .s1) == [.initialInspection, .continuingSurveillance]
#guard withETA true (manufacturerTasks .s4) == [.fpc]
-- Annex V, point 1: deliverables.
#guard AVCPSystem.s2plus.deliverable = some .fpcCertificate
#guard AVCPSystem.s3.deliverable = none

/-! ## Simplified procedures (Arts. 36 to 38) -/

-- Art. 36(1)(b): sharing a competitor's test results with its authorisation, system 4.
#guard ({ ground := .sharedResults } : ATDUse).lawful = true
#guard ({ ground := .sharedResults, authorisation := false } : ATDUse).lawful = false
-- Art. 36(2): under system 1 the ATD must be verified.
#guard ({ ground := .withoutTesting, system := .s1 } : ATDUse).lawful = false
#guard ({ ground := .withoutTesting, system := .s1, verified := true } : ATDUse).lawful = true
-- Art. 37: a micro-enterprise making system 3 products may treat them as system 4.
#guard effectiveSystem true true true .s3 = .s4
#guard effectiveSystem false true true .s3 = .s3
#guard effectiveSystem true true true .s2plus = .s2plus
#guard art37Lawful (isMicroEnterprise 6 90000000 50000000) true .s3 true true = true
#guard art37Lawful true true .s1 true true = false
-- Art. 38: a custom-made steel bridge component, system 2+, no verification needed.
#guard ({ system := .s2plus } : Art38Use).lawful = true
#guard ({ system := .s1plus } : Art38Use).lawful = false
#guard ({ system := .s1plus, verified := true } : Art38Use).lawful = true
#guard ({ singleWork := false } : Art38Use).lawful = false

/-! ## Emergency procedures and notified bodies -/

-- Art. 38a: emergency mode deactivated.
#guard emergencyDoPMayBeDrawnUp { emergencyMode := false } = false
#guard emergencyDoPMayBeDrawnUp {} = true
-- Art. 38c(6): declarations placed under the emergency remain valid absent risk.
#guard emergencyDoPRemainsValid true false = true
#guard emergencyDoPRemainsValid true true = false
-- Art. 48(5): notified on Monday 2 March 2026 with accreditation: 2 weeks end Monday
-- 16 March, the body may act from 17 March.
#guard Date.ofDays (mayActFrom [] ⟨2026, 3, 2⟩ true) == ⟨2026, 3, 17⟩
-- Art. 48(5): without accreditation: 2 months end Saturday 2 May, moved to Monday 4 May;
-- the body may act from 5 May.
#guard Date.ofDays (mayActFrom [] ⟨2026, 3, 2⟩ false) == ⟨2026, 5, 5⟩
-- Art. 52(3) to (5), 53(1)(a).
#guard certificateAction .initialFailed = .refuse
#guard informAuthority (certificateAction .correctiveFailed) = true
#guard informAuthority (certificateAction .initialOK) = false

/-! ## Delegated acts (Arts. 61 and 63) -/

-- Art. 61(1): first period ended on 24 April 2016, report due by 24 October 2015.
#guard delegationPeriodEnd 0 == ⟨2016, 4, 24⟩
#guard delegationReportDue 0 == ⟨2015, 10, 24⟩
-- Art. 61(1): the current period (the fourth) ends on 24 April 2031.
#guard delegationPeriodEnd 3 == ⟨2031, 4, 24⟩
-- Art. 63(1): notified on 10 June 2026, objection period ends 10 September 2026 (Thursday);
-- extended, 10 December 2026 (Thursday).
#guard Date.ofDays (objectionPeriodEnd [] ⟨2026, 6, 10⟩ false) == ⟨2026, 9, 10⟩
#guard Date.ofDays (objectionPeriodEnd [] ⟨2026, 6, 10⟩ true) == ⟨2026, 12, 10⟩

end EuLaw.InternalMarket.ConstructionProductsTests
