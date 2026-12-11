import EuLawLean.Banking.CoveredBonds

/-!
# Directive (EU) 2019/2162: tests

Invented programmes. A mortgage bank in Germany with EUR 1 billion of covered bonds outstanding,
a public undertaking programme, and a pre-2022 bond with tap issues. Amounts in euro cents.
-/

namespace EuLaw.Banking.CoveredBondsTests

open EuLaw.Time EuLaw.Banking.CoveredBonds

/-! ## Dates (Arts. 30 to 33) -/

-- Art. 33: publication on 18 December 2019, entry into force on 7 January 2020.
#guard inForce == ⟨2020, 1, 7⟩
-- Art. 32(1): the national measures apply from 8 July 2022, not before.
#guard nationalMeasuresApply ⟨2022, 7, 7⟩ == false
#guard nationalMeasuresApply ⟨2022, 7, 8⟩ == true
-- Art. 26a: ESAP submission from 10 January 2030.
#guard esapSubmissionRequired ⟨2030, 1, 9⟩ == false
#guard esapSubmissionRequired ⟨2030, 1, 10⟩ == true

/-! ## Dual recourse (Art. 4) -/

def bankDE : Issuer := { isCreditInstitution := true, establishedInUnion := true }
def smciDK : Issuer :=
  { isCreditInstitution := true, establishedInUnion := true, specialisedMortgage := true }
def bankUS : Issuer := { isCreditInstitution := true, establishedInUnion := false }

-- Art. 2: a third-country bank is out of scope.
#guard inScope bankDE == true
#guard inScope bankUS == false
-- Art. 4(1): in resolution, the claim on the issuer and the priority claim, no estate claim.
#guard claims .resolution true == [.againstIssuer, .priorityOnCoverAssets]
def allThree : List Claim := [.againstIssuer, .priorityOnCoverAssets, .residualAgainstEstate]
#guard claims .insolvency true == allThree
-- Art. 4(1): a derivative counterparty only if the contract meets Art. 11.
#guard (Holder.derivativeCounterparty false).hasDualRecourse == false
#guard Holder.investor.hasDualRecourse == true
-- Art. 4(1)(b), (c): EUR 10 million bond, cover pool realises EUR 8 million, unsecured dividend
-- 25 %: 8 million + 25 % of 2 million = EUR 8.5 million.
#guard priorityRecovery 1000000000 800000000 == 800000000
#guard residualClaim 1000000000 800000000 == 200000000
#guard totalRecovery 1000000000 800000000 2500 == 850000000
-- Art. 4(2): a cover pool larger than the obligation gives no more than the obligation.
#guard totalRecovery 1000000000 1500000000 10000 == 1000000000
-- Art. 4(3): the senior residual rank only for a specialised mortgage credit institution.
#guard residualRank smciDK true == .seniorToOrdinaryUnsecured
#guard residualRank bankDE true == .pariPassuOrdinaryUnsecured
#guard residualRank smciDK false == .pariPassuOrdinaryUnsecured
-- Art. 5.
#guard bankruptcyRemote true == false

/-! ## Eligible assets (Arts. 6 to 9) -/

def goodClaim : ClaimForPayment :=
  { minimumValueDeterminable := true, validAndEnforceable := true, onlyMaturityCondition := true,
    secured := true, securityEnforceable := true, securityPerfected := true,
    recoverableWithoutDelay := true }
def unenforceableClaim : ClaimForPayment := { goodClaim with securityEnforceable := false }
-- A ship mortgage with a public register; an aircraft without a register but with a certificate.
def shipMortgage : CoverAsset := .highQuality goodClaim (.physical true true false)
def aircraftNoRegister : CoverAsset := .highQuality goodClaim (.physical true false true)
def waterUtility : PublicUndertaking :=
  { essentialServicesEntrusted := true, publiclySupervised := true, feeFlexibility := false,
    statutoryGrants := true, profitLossTransfer := false }
def unsupervisedUtility : PublicUndertaking := { waterUtility with publiclySupervised := false }

-- Art. 6(1)(a): a CRR Art. 129 asset only if the issuer meets Art. 129(1a) to (3).
#guard (CoverAsset.crr129 true).eligible false == true
#guard (CoverAsset.crr129 false).eligible false == false
-- Art. 6(2)(b): an unenforceable security disqualifies the asset.
#guard (CoverAsset.highQuality unenforceableClaim (.physical true true false)).eligible false == false
-- Art. 6(3): alternative certification counts only where national law provides for it.
#guard shipMortgage.eligible false == true
#guard aircraftNoRegister.eligible false == false
#guard aircraftNoRegister.eligible true == true
-- Art. 6(3)(b): an exposure to a supervised counterparty.
#guard (CoverAsset.highQuality goodClaim (.exposure false true)).eligible false == true
-- Art. 6(4): statutory grants suffice for revenue powers; public supervision is required.
#guard (CoverAsset.publicUndertaking waterUtility).eligible false == true
#guard (CoverAsset.publicUndertaking unsupervisedUtility).eligible false == false
-- Art. 6(3): liens of EUR 300 000 on a property worth EUR 400 000 contribute EUR 280 000.
#guard physicalContribution 30000000 40000000 false == 28000000
-- Art. 6(3): liens below 70 % contribute in full.
#guard physicalContribution 20000000 40000000 false == 20000000
-- Art. 6(3): no 70 % cap for collateral securing Art. 6(1)(a) assets.
#guard physicalContribution 30000000 40000000 true == 30000000
-- Art. 6(5): a valuation above both market value and mortgage lending value fails.
#guard valuationOk 40000000 42000000 35000000 true true == true
#guard valuationOk 45000000 42000000 35000000 true true == false
#guard valuationOk 40000000 42000000 35000000 true false == false
-- Art. 7: collateral outside the Union only under the national option.
#guard outsideUnionCollateralOk false true true true == false
-- Art. 8(e): step 2 only after an allowed downgrade.
#guard cqsOk 1 false == true
#guard cqsOk 2 false == false
#guard cqsOk 2 true == true
-- Art. 9(3): a loan originated by a leasing company needs the option and an assessment.
#guard jointFundingOk true false true true == true
#guard jointFundingOk true false true false == false
#guard jointFundingOk true true false false == true

/-! ## Derivatives, segregation, monitor, information (Arts. 11 to 14) -/

def swap : Derivative :=
  { hedgingOnly := true, documented := true, segregated := true, survivesInsolvency := true,
    meetsNationalRules := true }
-- Art. 11(1)(d): a swap terminable on the issuer's insolvency cannot be in the pool.
#guard swap.admissible == true
#guard ({ swap with survivesInsolvency := false } : Derivative).admissible == false
-- Art. 13(3): an internal monitor only where national law allows it.
#guard (Monitor.internal true true true).ok false == false
#guard (Monitor.internal true true true).ok true == true
#guard (Monitor.external true false).ok false == false
-- Art. 14(2): half-yearly reporting is not enough; all seven items are required.
#guard investorInformationOk 3 InfoItem.all true == true
#guard investorInformationOk 6 InfoItem.all true == false
#guard investorInformationOk 3 [.values, .isins, .risks] true == false

/-! ## Coverage (Art. 15) -/

def seg : Segregation :=
  { identifiable := true, legallySegregated := true, protectedFromThirdParties := true,
    survivesInsolvency := true }
-- EUR 1 billion of bonds, EUR 40 million interest, EUR 5 million winding-down costs.
def liabs : Liabilities :=
  { principal := 100000000000, interest := 4000000000, derivatives := 0,
    windDownCosts := 500000000 }
-- EUR 1.1 billion primary assets, EUR 50 million substitution, EUR 30 million liquid assets.
def cover : Cover :=
  { primary := 110000000000, substitution := 5000000000, liquid := 3000000000,
    derivativeClaims := 0, defaultedUncollateralised := 0, aggregatePrincipal := 105000000000 }
-- The same with EUR 120 million of uncollateralised defaulted loans.
def coverWithDefaults : Cover := { cover with defaultedUncollateralised := 12000000000 }

#guard liabs.total == 104500000000
#guard cover.contributing == 118000000000
#guard overcollateralisation cover liabs == 13500000000
-- Art. 15(2): covered; also with a 2 % statutory overcollateralisation; not with 15 %.
#guard meetsCoverage cover liabs 0 == true
#guard meetsCoverage cover liabs 200 == true
#guard meetsCoverage cover liabs 1500 == false
-- Art. 15(4): defaulted uncollateralised claims do not contribute.
#guard coverWithDefaults.contributing == 106000000000
#guard meetsCoverage coverWithDefaults liabs 200 == false
-- Art. 15(6): nominal principle.
#guard nominalMet cover liabs 0 false == true
-- Counterexample: interest-rich assets give total coverage but too little principal.
def coverLowPrincipal : Cover := { cover with aggregatePrincipal := 98000000000 }
#guard meetsCoverage coverLowPrincipal liabs 0 == true
#guard nominalMet coverLowPrincipal liabs 0 false == false
-- Art. 15(7): EUR 25 million of future net interest closes the EUR 20 million gap, only with
-- the derogation.
#guard nominalMet coverLowPrincipal liabs 2500000000 true == true
#guard nominalMet coverLowPrincipal liabs 2500000000 false == false
#guard art15_7Applies true true true false == false
-- Art. 15(6), (8): a method giving 120 % instead of 113 % is not allowed; 110 % is.
#guard alternativeCalculationAllowed 120 100 113 100 == false
#guard alternativeCalculationAllowed 110 100 113 100 == true

/-! ## Liquidity buffer (Art. 16) -/

-- Day 1: EUR 10 million interest due, EUR 3 million received. Day 2: EUR 9 million received.
-- Day 3: EUR 20 million principal due, EUR 1 million received.
def day1 : DayFlows := { principal := 0, interest := 1000000000, derivativeOut := 0, inflows := 300000000 }
def day2 : DayFlows := { principal := 0, interest := 0, derivativeOut := 0, inflows := 900000000 }
def day3 : DayFlows := { principal := 2000000000, interest := 0, derivativeOut := 0, inflows := 100000000 }
def flows : List DayFlows := [day1, day2, day3]

-- Art. 16(2): cumulative net outflows 7, -2, 17 million: the requirement is EUR 17 million,
-- not the EUR 26 million sum of the gross net outflows of days 1 and 3.
#guard bufferRequirement flows == 1700000000
-- Art. 16(2): flows only on day 181 are outside the horizon.
def quiet : DayFlows := { principal := 0, interest := 0, derivativeOut := 0, inflows := 0 }
def flowsLate : List DayFlows := List.replicate 180 quiet ++ [day3]
#guard bufferRequirement flowsLate == 0
#guard bufferRequirement (List.replicate 179 quiet ++ [day3]) == 1900000000

def holdings : List LiquidHolding :=
  [ { asset := .lcrAsset .unrelated, value := 2000000000 },
    { asset := .lcrAsset .self, value := 5000000000 },
    { asset := .shortTermDeposit 3, value := 1000000000 },
    { asset := .shortTermExposure 3, value := 500000000 },
    { asset := .shortTermExposure 1, value := 400000000, defaultedUncollateralised := true } ]

-- Art. 16(3): own bonds, a step 3 exposure and a defaulted claim do not count; a step 3
-- deposit does.
#guard bufferValue holdings == 3000000000
#guard (LiquidAsset.lcrAsset .parentPublicSectorEntity).eligible == true
#guard (LiquidAsset.lcrAsset .closeLinkSSPE).eligible == false
-- Art. 16(6): no buffer for match-funded bonds under the exemption.
#guard bufferRequired false false == true
#guard bufferRequired true true == false
#guard bufferRequired true false == true
-- Art. 16(4): an overlap of one day leaves days 2 and 3: cumulative -9 and +10 million; an
-- overlap of three days leaves nothing.
#guard bufferRequirementAfterOverlap flows 0 == 1700000000
#guard bufferRequirementAfterOverlap flows 1 == 1000000000
#guard bufferRequirementAfterOverlap flows 3 == 0
-- Art. 16(5): the principal of an extendable bond counted at the final maturity (day 200
-- instead of day 3), outside the horizon.
#guard principalDay 3 200 true true == 200
#guard principalDay 3 200 true false == 3

/-! ## Extendable maturity (Art. 17) -/

def soft : Extension :=
  { objectiveTriggers := true, notDiscretionary := true, triggersInTerms := true,
    investorInformation := true, finalMaturityDeterminable := true, rankingPreserved := true,
    structuralFeaturesUnchanged := true, extensionMonths := 12 }

-- Art. 17(1): only where national law allows extendable structures.
#guard soft.ok true == true
#guard soft.ok false == false
#guard ({ soft with notDiscretionary := false } : Extension).ok true == false
-- Art. 3(17): scheduled maturity 15 March 2027, extended by twelve months if triggered.
#guard maturity ⟨2027, 3, 15⟩ soft false == ⟨2027, 3, 15⟩
#guard maturity ⟨2027, 3, 15⟩ soft true == ⟨2028, 3, 15⟩
#guard finalMaturity ⟨2028, 2, 29⟩ soft == ⟨2029, 2, 28⟩

/-! ## Whole programmes -/

def lawDE : NationalLaw := { statutoryOcBp := 200 }
def lawWithSoftBullets : NationalLaw := { statutoryOcBp := 200, extendableAllowed := true }

def pfandbrief : Programme :=
  { issuer := bankDE, permission := true, assets := [shipMortgage, .crr129 true],
    segregation := seg, derivatives := [swap], cover := cover, liabilities := liabs,
    flows := flows, liquid := holdings }

#guard pfandbrief.compliant lawDE == true
-- Art. 19(1): no permission.
#guard ({ pfandbrief with permission := false } : Programme).compliant lawDE == false
-- Art. 16: a buffer of EUR 30 million cannot cover EUR 40 million of cumulative outflow.
def bigOutflow : DayFlows := { principal := 4000000000, interest := 0, derivativeOut := 0, inflows := 0 }
#guard ({ pfandbrief with flows := [bigOutflow] } : Programme).compliant lawDE == false
-- Art. 16(6): the same bonds under match funding and the national exemption.
def matchFundedPgm : Programme := { pfandbrief with flows := [bigOutflow], matchFunded := true }
def lawMatchFunding : NationalLaw := { lawDE with matchFundingExemption := true }
#guard matchFundedPgm.compliant lawMatchFunding == true
#guard matchFundedPgm.compliant lawDE == false
-- Art. 16(4): an overlap covering day 1 removes the EUR 40 million outflow of that day.
#guard ({ pfandbrief with flows := [bigOutflow] } : Programme).compliant { lawDE with overlapDays := 30 } == true
-- Art. 17: a soft bullet needs the national option.
#guard ({ pfandbrief with extension := some soft } : Programme).compliant lawDE == false
#guard ({ pfandbrief with extension := some soft } : Programme).compliant lawWithSoftBullets == true
-- Art. 6(4): a public undertaking programme at 113 % meets the 10 % minimum; at 105 % it fails.
def utilityProgramme : Programme :=
  { pfandbrief with assets := [.publicUndertaking waterUtility], publicUndertakingPrimary := true }
#guard requiredOcBp lawDE utilityProgramme == 1000
#guard utilityProgramme.compliant lawDE == true
def coverThin : Cover := { cover with primary := 102000000000 }
#guard coverThin.contributing == 110000000000
#guard ({ pfandbrief with cover := coverThin } : Programme).compliant lawDE == true
#guard ({ utilityProgramme with cover := coverThin } : Programme).compliant lawDE == false

/-! ## Penalties and publication (Arts. 23 and 24) -/

-- Art. 23(1)(n): a single buffer shortfall does not require a penalty; a persistent one does.
#guard penaltyRequired .liquidityBuffer false false == false
#guard penaltyRequired .liquidityBuffer true false == true
#guard penaltyRequired .noPermission false false == true
-- Art. 23(1) second subparagraph: criminal penalties only.
#guard penaltyRequired .noPermission false true == false
#guard measuresComplete [.withdrawPermission, .publicStatement, .ceaseAndDesist] == false
#guard measuresComplete [.pecuniaryPenalty, .withdrawPermission, .publicStatement, .ceaseAndDesist] == true
-- Art. 24(8): four years online is too short; personal data kept eleven years too long.
#guard publicationPeriodOk 4 4 == false
#guard publicationPeriodOk 5 10 == true
#guard publicationPeriodOk 6 11 == false
#guard anonymousPublication false true false == true

/-! ## Labels (Arts. 26 and 27) -/

#guard mayUseLabel true false .european == true
#guard mayUseLabel true false .europeanPremium == false
#guard mayUseLabel true true .europeanPremium == true
-- Art. 26(1)(c): the published lists.
def issued : List (String × Bool × Bool) :=
  [("DE000A1", true, true), ("DE000A2", true, false), ("DE000A3", false, true)]
#guard labelList issued .european == ["DE000A1", "DE000A2"]
#guard labelList issued .europeanPremium == ["DE000A1"]

/-! ## UCITS, BRRD and transitional measures (Arts. 28 to 30) -/

#guard ucitsLimitBp true false true == 2500
#guard ucitsLimitBp false false true == 500
#guard ucitsLimitBp true false false == 500
-- Art. 29: a pre-2022 UCITS bond remains a covered bond for BRRD.
#guard brrdCoveredBond false ⟨2018, 5, 2⟩ true == true
#guard brrdCoveredBond false ⟨2023, 5, 2⟩ true == false
-- Art. 30(1): issued on 7 July 2022 under UCITS Art. 52(4): grandfathered; on 8 July: not.
#guard grandfathered ⟨2022, 7, 7⟩ true == true
#guard grandfathered ⟨2022, 7, 8⟩ true == false
#guard articleApplies 16 true == false
#guard articleApplies 14 true == true
#guard articleApplies 16 false == true

-- Art. 30(2): a EUR 500 million bond opened in 2021, tapped by EUR 750 million in 2023.
def tap : TapIssue :=
  { isinOpened := ⟨2021, 3, 1⟩, tapDate := ⟨2023, 9, 15⟩, maturity := ⟨2027, 3, 1⟩,
    tapsAfterCutoff := 75000000000, outstandingAtCutoff := 50000000000,
    totalAtMaturity := 125000000000, collateralInMemberState := true }
#guard tapGrandfathered true tap == true
#guard tapGrandfathered false tap == false
-- Art. 30(1), (2): a bond that did not meet UCITS Art. 52(4) at issue.
#guard tapGrandfathered true { tap with ucits52_4AtIssue := false } == false
-- Art. 30(2): a tap on 9 July 2024 is too late; taps above twice the outstanding fail; a
-- maturity on 8 July 2027 fails; EUR 6.1 billion at maturity fails.
#guard tapGrandfathered true { tap with tapDate := ⟨2024, 7, 9⟩ } == false
#guard tapGrandfathered true { tap with tapDate := ⟨2024, 7, 8⟩ } == true
#guard tapGrandfathered true { tap with tapsAfterCutoff := 100000000001 } == false
#guard tapGrandfathered true { tap with maturity := ⟨2027, 7, 8⟩ } == false
#guard tapGrandfathered true { tap with totalAtMaturity := 610000000000 } == false

end EuLaw.Banking.CoveredBondsTests
