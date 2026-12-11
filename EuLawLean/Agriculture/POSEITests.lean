import EuLawLean.Agriculture.POSEI

/-!
# Tests for agriculture in the outermost regions (POSEI), Regulation (EU) No 228/2013

Realistic cases for the regions and allocations (Arts. 1, 3, 30), the specific supply
arrangements (Arts. 10, 12, 13, 14, 16, 17, 18), local production (Arts. 19, 20), Réunion
interbranch rules (Art. 22a), Mayotte (Art. 22), State aid (Arts. 23, 28, 29) and dates
(Arts. 7, 23, 32, 33, 37). Amounts in cents.
-/

namespace EuLaw.Agriculture.POSEI.Tests

open EuLaw.Time
open EuLaw.Agriculture.POSEI

/-! ## Regions and allocations (Arts. 1, 3, 30) -/

#guard Region.reunion.envelope == .frenchOverseasDepartments
#guard Region.mayotte.envelope == .frenchOverseasDepartments
#guard Region.madeira.envelope == .azoresMadeira
#guard Region.canaryIslands.memberState == .spain
-- Saint-Martin: French allocation, but not a French overseas department for Art. 14.
#guard Region.saintMartin.envelope == .frenchOverseasDepartments
#guard Region.saintMartin.isFrenchOD == false
#guard singleProgramme [.france, .portugal, .spain] == true
#guard singleProgramme [.france, .france] == false

-- Art. 30(2) and (3): figures in cents.
#guard annualCeiling .frenchOverseasDepartments == 27841000000
#guard annualCeiling .azoresMadeira == 10621000000
#guard annualCeiling .canaryIslands == 26842000000
#guard supplyCap .canaryIslands == 7270000000
#guard banana2013 .azoresMadeira == 124000000

-- Canary Islands: EUR 80 million of supply claims and EUR 190 million for local production.
-- Supply is cut to EUR 72,7 million; the total to the EUR 268,42 million ceiling.
#guard unionFinancing .canaryIslands (meur 8000) (meur 19000) == meur 26270
#guard unionFinancing .canaryIslands (meur 8000) (meur 20000) == meur 26842
-- Azores and Madeira: a plan of EUR 20 million supply and EUR 85 million local fits.
#guard planWithinLimits .azoresMadeira (meur 2000) (meur 8500) == true
#guard unionFinancing .azoresMadeira (meur 2000) (meur 8500) == meur 10500
-- French departments: EUR 27 million supply exceeds the EUR 26,9 million cap.
#guard planWithinLimits .frenchOverseasDepartments (meur 2700) (meur 20000) == false

-- Art. 4(2): CMO top-up only in justified exceptional cases; no research financing.
#guard financingPermitted ⟨true, false, false, false⟩ == false
#guard financingPermitted ⟨true, true, false, false⟩ == true
#guard financingPermitted ⟨false, false, true, false⟩ == false

/-! ## Supply arrangements (Arts. 10, 12, 13) -/

-- Feed maize from Argentina into Réunion, within the balance, with certificate.
def maizeImport : SupplyOperation :=
  ⟨true, true, .thirdCountry, 5000, 12000, true, true, true, true, false⟩
-- French wheat to Guadeloupe from the Union market.
def wheatSupply : SupplyOperation :=
  ⟨true, true, .unionMarket, 3000, 4000, true, true, true, true, false⟩
-- The same wheat, already supplied with aid to Martinique.
def wheatAgain : SupplyOperation := { wheatSupply with benefitedElsewhere := true }
-- Maize beyond the remaining balance.
def maizeOver : SupplyOperation := { maizeImport with quantity := 13000 }
-- Third-country meat without equivalent veterinary guarantees.
def meatNoGuarantees : SupplyOperation := { maizeImport with equivalentGuarantees := false }
-- Customs warehouse release counts as a direct import.
def warehoused : SupplyOperation := { maizeImport with origin := .inwardProcessingOrWarehousing }
-- Operator not in the register.
def unregistered : SupplyOperation := { wheatSupply with registeredOperator := false }

#guard maizeImport.benefit == .dutyExemption
#guard wheatSupply.benefit == .supplyAid
#guard wheatAgain.benefit == .none
#guard maizeOver.benefit == .none
#guard meatNoGuarantees.benefit == .none
#guard warehoused.benefit == .dutyExemption
#guard unregistered.benefit == .none
-- Art. 10(4): equivalent guarantees are asked only of third-country products.
#guard ({ wheatSupply with equivalentGuarantees := false }).benefit == .supplyAid

-- Art. 13(1): advantage and pass-on; Art. 12(2): security only if necessary.
#guard advantage .supplyAid 0 450000 == 450000
#guard advantage .dutyExemption 120000 0 == 120000
#guard advantage .none 120000 450000 == 0
#guard security false 450000 == 0
#guard security true 450000 == 450000
#guard endUser .animalFeedOrInputs == .farmer
#guard passOnSatisfied 450000 450000 == true
#guard passOnSatisfied 450000 300000 == false

/-! ## Export and dispatch (Art. 14) -/

-- Unprocessed flour from Réunion to Mayotte: between French departments, no repayment.
def reunionMayotte : Movement := ⟨.reunion, .otherRegion .mayotte, false, false⟩
-- Unprocessed wheat from the Azores to Madeira: repayment (Art. 14(2)(c) is for processed goods).
def azoresMadeiraRaw : Movement := ⟨.azores, .otherRegion .madeira, false, false⟩
def azoresMadeiraProcessed : Movement := { azoresMadeiraRaw with processed := true }
-- Canary Islands biscuits exported to Morocco as regional trade.
def canaryRegional : Movement := ⟨.canaryIslands, .thirdCountry true, true, false⟩
-- Canary Islands raw sugar resold to Morocco unprocessed.
def canaryRawExport : Movement := ⟨.canaryIslands, .thirdCountry true, false, false⟩
-- Madeira beer dispatched to Lisbon beyond traditional quantities, and within them.
def madeiraBeerOver : Movement := ⟨.madeira, .restOfUnion, true, false⟩
def madeiraBeerTraditional : Movement := { madeiraBeerOver with withinTraditional := true }
-- Ship's stores in Martinique.
def shipStores : Movement := ⟨.martinique, .shipsAndAircraft, false, false⟩
-- Processed goods from Guadeloupe to the Canary Islands, not within traditional dispatches.
def guadeloupeCanary : Movement := ⟨.guadeloupe, .otherRegion .canaryIslands, true, false⟩
-- From Saint-Martin to Guadeloupe: Saint-Martin is not a department.
def saintMartinGuadeloupe : Movement := ⟨.saintMartin, .otherRegion .guadeloupe, false, false⟩

#guard repaymentRequired reunionMayotte == false
#guard repaymentRequired azoresMadeiraRaw == true
#guard repaymentRequired azoresMadeiraProcessed == false
#guard repaymentRequired canaryRegional == false
#guard repaymentRequired canaryRawExport == true
#guard repaymentRequired madeiraBeerOver == true
#guard repaymentRequired madeiraBeerTraditional == false
#guard repaymentRequired shipStores == false
#guard repaymentRequired guadeloupeCanary == true
#guard repaymentRequired saintMartinGuadeloupe == true
#guard repayment azoresMadeiraRaw 80000 == 80000
#guard repayment reunionMayotte 80000 == 0
#guard certificateRequiredForExport canaryRegional == false

-- Art. 14(5): Azores sugar.
#guard azoresSugarDispatchMax 2013 == some 2000
#guard azoresSugarDispatchMax 2026 == none

/-! ## Product rules (Arts. 15, 16, 17, 29) -/

#guard azoresRefiningOk 9800 == true
#guard azoresRefiningOk 10500 == false
-- 900 tonnes of skimmed milk powder at EUR 230: paid on 800 tonnes at EUR 210.
#guard smpAid 900 (eur 230) == eur 168000
#guard smpAid 500 (eur 200) == eur 100000
#guard riceDutyFree .reunion "10062017" == true
#guard riceDutyFree .reunion "10063098" == false
#guard riceDutyFree .martinique "10062017" == false
#guard tobaccoDutyFree .canaryIslands .rawTobacco2401 true true 18000 == true
#guard tobaccoDutyFree .canaryIslands .expanded true true 20500 == false
#guard tobaccoDutyFree .madeira .rawTobacco2401 true true 100 == false
#guard tobaccoDutyFree .canaryIslands .rawTobacco2401 false true 100 == false

/-! ## Controls (Art. 18) -/

#guard nonCompliance false true 450000 == ⟨450000, .revoked⟩
#guard nonCompliance false false 450000 == ⟨450000, .suspended⟩
#guard nonCompliance true true 450000 == ⟨0, .kept⟩
-- Certificate expired on 31 March 2026: 60 days end on 30 May 2026, a Saturday, so the
-- suspension runs to Monday 1 June 2026.
#guard suspensionEnd [] ⟨2026, 3, 31⟩ == ⟨2026, 6, 1⟩

/-! ## Local production (Arts. 19, 20) -/

def bananaGrower : Beneficiary := ⟨false, true, true, true, true⟩
def growerNoCommitment : Beneficiary := { bananaGrower with restorationCommitment := false }
#guard bananaGrower.eligible == true
#guard growerNoCommitment.eligible == false
#guard Action.wellDefined ⟨true, true, some 50000⟩ == true
#guard Action.wellDefined ⟨true, true, none⟩ == false
#guard wrongfulReimbursement 120000 90000 == 30000
#guard LogoUse.lawful ⟨true, true, true, false⟩ == false

/-! ## Rural development and Mayotte (Art. 22) -/

#guard rdMaxAmount .azores .azoresLakes 60000 == 120000
#guard rdMaxAmount .madeira .azoresLakes 60000 == 60000
#guard rdMaxAmount .reunion .landscapeStoneWalls 60000 == 120000
#guard approvalPermitted .mayotte ⟨2025, 10, 1⟩ == true
#guard approvalPermitted .reunion ⟨2025, 10, 1⟩ == false
#guard approvalPermitted .reunion ⟨2025, 6, 30⟩ == true
#guard mayotteSupportOk (meur 300) (meur 350) == true

/-! ## Réunion interbranch rules (Art. 22a) -/

def sugarIBO : Interbranch := ⟨true, true, true, 7200, true, true⟩
def smallIBO : Interbranch := { sugarIBO with shareBp := 6500 }
#guard extensionAllowed sugarIBO == true
#guard extensionAllowed smallIBO == false
#guard extensionAllowed { sugarIBO with exclusivelyReunion := false } == false
#guard operatorBound true true == true
#guard operatorBound true false == false
#guard nonMemberContributionMax true true true 500000 350000 == 350000
#guard nonMemberContributionMax true true false 500000 350000 == 0

/-! ## State aid (Arts. 23, 28) -/

#guard frenchSugarAidOk (meur 9000) == true
#guard frenchSugarAidOk (meur 9001) == false
-- Marketing year ending 30 September 2026: 30 days run to 30 October 2026, a Friday.
#guard sugarAidReportDeadline [] ⟨2026, 9, 30⟩ == ⟨2026, 10, 30⟩
#guard stateAidRulesApply .chapterIV == false
#guard stateAidRulesApply .additionalNational == true
-- 12 tonnes of tobacco at the maximum rate: aid on 10 tonnes, EUR 29 806,20.
#guard tobaccoAid 12000 298062 == 2980620
#guard tobaccoAid 4500 298062 == 1341279
#guard plantHealthContributionMax 1000000 == 750000

/-! ## Milk and cattle (Arts. 26, 27) -/

#guard uhtReconstitutedAllowed .madeira false true true == true
#guard uhtReconstitutedAllowed .martinique false true true == false
#guard uhtReconstitutedAllowed .martinique true true true == true
#guard uhtReconstitutedAllowed .azores true true true == false
#guard bovineExemptionRegion .guadeloupe == true
#guard bovineExemptionRegion .azores == false
#guard bovinePriority 5000 == true

/-! ## Dates (Arts. 7, 32, 33, 37) -/

#guard entryIntoForce == ⟨2013, 3, 21⟩
#guard art7Applicable ⟨2013, 4, 15⟩ false == some ⟨2013, 5, 15⟩
#guard art7Applicable ⟨2013, 4, 15⟩ true == none
#guard generalReportDeadline 2 == ⟨2025, 6, 30⟩
#guard delegationPeriodEnd 1 == ⟨2023, 3, 21⟩
#guard objectionPeriodEnd ⟨2026, 11, 30⟩ false == ⟨2027, 1, 30⟩
#guard objectionPeriodEnd ⟨2026, 11, 30⟩ true == ⟨2027, 3, 30⟩

end EuLaw.Agriculture.POSEI.Tests
