import EuLawLean.Company.InsuranceAccounts

/-!
# Directive 91/674/EEC: tests

Fictitious insurance undertakings run through `EuLaw.Company.InsuranceAccounts`: scope under
Arts. 2 to 4, the balance sheet and profit and loss layouts, a composite insurer's profit and loss
account with allocated investment return, valuation of investments, land and debt securities,
technical provisions (unearned premiums, unexpired risks, claims outstanding, discounting,
Art. 61 methods), notes, consolidation and publication. National options are assumptions of the
tests, not the law of a particular Member State. Amounts are in euro cents.
-/

namespace EuLaw.Company.InsuranceAccountsTests

open EuLaw.Time EuLaw.Company.InsuranceAccounts

-- Scope (Arts. 2 to 4)
def motorInsurer : Undertaking := { nonLifeUndertaking := true }
def excludedMutual : Undertaking := { nonLifeUndertaking := true, excludedNonLifeMutual := true }
def lifeCompany : Undertaking := { lifeUndertaking := true }
def friendlySociety : Undertaking := { lifeUndertaking := true, excludedLifeBody := true }
def reinsurer : Undertaking := { reinsurance := true }
def art4BodyMainly : Undertaking := { art4Body := true, mainlyInsurance := true }
def art4BodyOther : Undertaking := { art4Body := true, mainlyInsurance := false }
def syndicate : Undertaking := { companyOrFirm := false, lloyds := true }
def partnershipNotCompany : Undertaking := { companyOrFirm := false, nonLifeUndertaking := true }
#guard isInsuranceUndertaking motorInsurer == true
#guard isInsuranceUndertaking excludedMutual == false
#guard isInsuranceUndertaking lifeCompany == true
#guard isInsuranceUndertaking friendlySociety == false
#guard isInsuranceUndertaking reinsurer == true
#guard isInsuranceUndertaking art4BodyMainly == true
#guard isInsuranceUndertaking art4BodyOther == false
#guard isInsuranceUndertaking syndicate == true
#guard isInsuranceUndertaking partnershipNotCompany == false

-- Art. 2(2): group pension funds and third-party assets
def ringFencedFund : ThirdPartyAssets :=
  { groupPensionFund := true, inOwnName := true, legalTitle := true, ringFenced := true }
def clientAssets : ThirdPartyAssets :=
  { groupPensionFund := false, inOwnName := false, legalTitle := false, ringFenced := false }
#guard thirdPartyPresentations true ringFencedFund == some [.onBalanceSheet, .offBalanceSheet]
#guard thirdPartyPresentations false ringFencedFund == some [.onBalanceSheet]
#guard thirdPartyPresentations true clientAssets == some [.notShown]

-- Art. 3 and Art. 26: health insurance on a life basis
#guard lifeRulesForHealth true true false false == true
#guard lifeRulesForHealth false true true true == true
#guard lifeRulesForHealth false true false true == false
#guard lifeRulesForHealth true false false false == false
#guard ageingReservesInOtherTP false == true

-- Art. 4(2): Lloyd's aggregate accounts
#guard aggregateAccounts [12000000, -3000000, 500000] == 9500000

-- Art. 6: layout
#guard (assetLines false).length == 29
#guard (liabilityLines false false).length == 31
#guard (liabilityLines true true).length == 26
#guard ((liabilityLines false false).filter (·.heading == .C)).length == 11
#guard (liabilityLines true false).any (·.split == .reinsurance) == false
#guard itemC1Label true == "Provision for unearned premiums and unexpired risks"

-- Art. 5: combination only under national rules
#guard ((assetLines false).filter assetCombinable).map (·.label) |>.contains "Other loans"
#guard ((liabilityLines false false).filter liabilityCombinable).all (·.heading == .E)
#guard combinationAllowed false true == false
#guard ((plLines false false).filter plCombinable).length == 24

-- Arts. 9 to 32: where items go
#guard AssetKind.floatingRateSecurity.item == (.C, 3, 2)
#guard AssetKind.policyLoan.item == (.C, 3, 5)
#guard AssetKind.policyLoan.amountInNotes == true
#guard AssetKind.sightDeposit.item == (.F, 2, 0)
#guard AssetKind.timeDeposit.item == (.C, 3, 6)
#guard AssetKind.tontineInvestment.item == (.D, 0, 0)
#guard LiabilityKind.unexpiredRisks.item {} false == (.C, 0, 6)
#guard LiabilityKind.unexpiredRisks.item { unexpiredInC1 := true } false == (.C, 0, 1)
#guard LiabilityKind.unearnedPremiums.item { lifeUnearnedInC2 := true } true == (.C, 0, 2)
#guard LiabilityKind.lifeClaimsOutstanding.item { lifeClaimsInC2 := true } true == (.C, 0, 2)
#guard LiabilityKind.revaluationReserve.item {} false == (.A, 3, 0)
#guard LiabilityKind.unallocatedFunds.item {} false == (.Ba, 0, 0)

-- Art. 6: the result
#guard resultItem .separateItems (-500) == .inl .H
#guard resultItem .separateItems 500 == .inr .I
#guard resultItem .inCapitalAndReserves (-500) == .inr .A

-- Art. 18: acquisition costs
#guard dacPresentations false true false == [.assetGII, .deductedFromUnearnedPremiums]
#guard dacPresentations true false true == [.expensed]
#guard dacDeductionInNotes .deductedFromLifeProvision == true

-- Art. 30: equalisation
#guard equalisationPresentation true false == .technicalProvisionC5
#guard equalisationPresentation false true == .reserveDisclosedInNotes

-- Arts. 8 and 50 to 53
#guard Rule78.art15_3.appliesTo .C 3 == false
#guard Rule78.art33_1c.appliesTo .F 3 == true
#guard Rule78.art39.appliesTo .E 2 == true
#guard Rule78.art39.appliesTo .C 2 == false

-- Art. 33: technical accounts
#guard technicalAccountFor false true false .reinsuranceLife == .life
#guard technicalAccountFor true true false .reinsuranceLife == .nonLife
#guard technicalAccountFor true true true .reinsuranceLife == .life

-- Art. 34: a composite insurer (EUR figures in cents)
def nonLifeYear : NonLifeAccount :=
  { grossPremiumsWritten := 100000000, outwardReinsurancePremiums := 20000000,
    changeGrossUnearned := -5000000, changeUnearnedReinsurersShare := 1000000,
    claimsPaidGross := 50000000, claimsPaidReinsurersShare := 10000000,
    changeClaimsGross := 8000000, changeClaimsReinsurersShare := 2000000,
    acquisitionCosts := 15000000, changeDeferredAcquisitionCosts := -1000000,
    administrativeExpenses := 6000000, reinsuranceCommissions := 3000000,
    changeEqualisation := -1500000 }
def lifeYear : LifeAccount :=
  { grossPremiumsWritten := 80000000, outwardReinsurancePremiums := 4000000,
    investmentIncome := 30000000, claimsPaidGross := 40000000,
    changeLifeProvisionGross := -45000000, changeLifeProvisionReinsurersShare := -2000000,
    acquisitionCosts := 7000000, administrativeExpenses := 3000000,
    investmentCharges := 2000000 }
def ntYear : NonTechnicalAccount :=
  { investmentIncome := 12000000, investmentCharges := 1000000, taxOnOrdinary := 4000000 }
def composite : ProfitAndLoss := { nonLife := nonLifeYear, life := lifeYear, nonTechnical := ntYear }
#guard nonLifeYear.earnedPremiums == 76000000
#guard nonLifeYear.claimsIncurred == 46000000
#guard nonLifeYear.netOperatingExpenses == 17000000
#guard nonLifeYear.balance 0 == 11500000
#guard nonLifeYear.balance 4000000 == 15500000
#guard lifeYear.balance 0 == 11000000
#guard composite.profitOrLoss 0 0 == 29500000
-- Art. 43: allocating EUR 40 000 to non-life and EUR 30 000 out of life changes nothing overall.
#guard composite.profitOrLoss 4000000 3000000 == 29500000

-- Arts. 35, 36, 38
def premiums : PremiumComponents :=
  { amountsDue := 110000000, taxesLevied := 10000000, reinsuranceAccepted := 5000000,
    portfolioEntries := 1000000, portfolioWithdrawals := 500000, cancellations := 2000000 }
#guard premiums.grossPremiumsWritten == 103500000
#guard outwardReinsurancePremiums 20000000 500000 300000 == 20200000
#guard claimsIncurred 50000000 30000000 25000000 1000000 == 54000000
#guard runOffDifference 25000000 18000000 5000000 == 2000000

-- Arts. 42, 44, 67, 37
#guard investmentIncomeAccount .composite true == .life
#guard investmentIncomeAccount .composite false == .nonTechnical
#guard consolidatedInvestmentAccount true .lifeOnly true == .nonTechnical
#guard unrealisedInLifeAccount false .D == true
#guard unrealisedInLifeAccount false .C == false
#guard unrealisedInNonTechnical false true == false
#guard lifeUnearnedChangeItem true == (6, 1)

-- Arts. 45, 46, 46a: bases of valuation
#guard permittedBases .permitCurrentValue false false == [.purchasePrice, .currentValue]
#guard permittedBases .requireCurrentValue false false == [.currentValue]
#guard permittedBases .purchasePriceOnly true false == [.currentValue]
#guard permittedBases .purchasePriceOnly true true == [.fairValue]
#guard disclosedInNotes false .purchasePrice == .currentValue
#guard disclosedInNotes true .purchasePrice == .fairValue
#guard uniformMethod false [.currentValue, .currentValue] == true
#guard uniformMethod false [.currentValue, .purchasePrice] == false
#guard uniformMethod true [.currentValue, .purchasePrice] == true
#guard currentValueDisclosureDeadline true == ⟨1999, 1, 1⟩
#guard currentValueDisclosureDeadline false == ⟨1997, 1, 1⟩

-- Art. 48: balance sheet on Thursday 31 December 2026 is a holiday; last trading day 30 December.
def quotes : List (Date × Nat) := [(⟨2026, 12, 29⟩, 10100), (⟨2026, 12, 30⟩, 10250), (⟨2027, 1, 4⟩, 9900)]
#guard lastQuote ⟨2026, 12, 31⟩ quotes == some (⟨2026, 12, 30⟩, 10250)
#guard lastQuote ⟨2026, 12, 28⟩ quotes == none
#guard currentValueOther ⟨2026, 12, 31⟩ quotes 9000 0 false == 10250
#guard currentValueOther ⟨2026, 12, 31⟩ quotes 9000 150 true == 10100
#guard currentValueOther ⟨2026, 12, 28⟩ quotes 9000 0 false == 9000

-- Art. 49: land and buildings
#guard landValuationUpToDate ⟨2021, 12, 31⟩ ⟨2026, 12, 31⟩ == true
#guard landValuationUpToDate ⟨2021, 12, 30⟩ ⟨2026, 12, 31⟩ == false
#guard landHistory 500000000 [.diminution 450000000, .diminution 480000000] == 450000000
#guard landHistory 500000000 [.diminution 450000000, .newValuation 520000000] == 520000000
#guard landCurrentValue none 300000000 0 false == 300000000
#guard landCurrentValue (some 400000000) 300000000 10000000 true == 390000000

-- Art. 55: a bond bought at 104 repayable at 100 in four years
#guard debtBookValue {} 10400 10000 4 1 == 10000
#guard debtBookValue { instalments := true } 10400 10000 4 1 == 10300
#guard debtBookValue { instalments := true } 10400 10000 4 4 == 10000
#guard debtBookValue {} 9600 10000 4 1 == 9600
#guard debtBookValue { instalments := true } 9600 10000 4 2 == 9800
#guard debtBookValue { atRepayable := true } 9600 10000 4 2 == 10000
#guard securityValue true 10000 9500 == 9500

-- Arts. 25, 54, 57, 58: a 365-day policy written on 1 October 2026
#guard proRata 36500 ⟨2026, 10, 1⟩ ⟨2027, 10, 1⟩ ⟨2026, 12, 31⟩ == 27400
#guard unearnedPremiums false 36500 ⟨2026, 10, 1⟩ ⟨2027, 10, 1⟩ ⟨2026, 12, 31⟩ == none
#guard unexpiredRisks 40000 27400 5000 == 7600
#guard unexpiredRisks 30000 27400 5000 == 0
#guard provisionsSufficient 100 120 == false

-- Arts. 27, 28, 60
def motorClaims : ClaimsEstimate :=
  { reportedUltimate := 9000000, incurredNotReported := 2000000, settlementCosts := 500000,
    paid := 3000000, recoveries := 400000 }
#guard claimsOutstanding false motorClaims == 8100000
#guard claimsOutstanding true motorClaims == 8500000
#guard lifeAssuranceProvision 100000000 30000000 == 70000000
#guard lifeClaimsProvision 500000 20000 30000 == 550000

-- Art. 60(1)(g): discounting of liability claims settled on average in 2031
def liabilityDiscount : DiscountCase :=
  { accountingDate := ⟨2026, 12, 31⟩, expectedSettlement := ⟨2031, 6, 30⟩,
    prudentialBasis := true, allCostFactors := true, adequateData := true,
    rateBp := 250, prudentEstimateBp := 300, fiveYearIncomeBp := 280, lastYearIncomeBp := 260 }
def shortTailDiscount : DiscountCase := { liabilityDiscount with expectedSettlement := ⟨2029, 12, 31⟩ }
def aggressiveRate : DiscountCase := { liabilityDiscount with rateBp := 270 }
#guard explicitDiscountingAllowed true liabilityDiscount == true
#guard explicitDiscountingAllowed false liabilityDiscount == false
#guard explicitDiscountingAllowed true shortTailDiscount == false
#guard explicitDiscountingAllowed true aggressiveRate == false
#guard implicitDiscountingAllowed == false

-- Art. 61
#guard method1Provision 1000000 600000 500000 == 500000
#guard method1Provision 1000000 600000 300000 == 400000
#guard method1ReplacementDeadline ⟨2023, 12, 31⟩ == ⟨2026, 12, 31⟩
#guard method2LagAllowed ⟨2025, 12, 31⟩ ⟨2026, 12, 31⟩ == true
#guard method2LagAllowed ⟨2025, 9, 30⟩ ⟨2026, 12, 31⟩ == false

-- Art. 63: notes
#guard reinsuranceSplitRequired 10000000 100000000 == true
#guard reinsuranceSplitRequired 9999999 100000000 == false
#guard groupThreshold == 1000000000
def groups : List (ClassGroup × Nat) :=
  [(.motorThirdPartyLiability, 900000000), (.fireAndOtherDamage, 700000000),
   (.accidentAndHealth, 400000000), (.legalExpenses, 100000000), (.assistance, 1200000000)]
#guard groupDisclosed groups (.assistance, 1200000000) == true
#guard groupDisclosed groups (.fireAndOtherDamage, 700000000) == true
#guard groupDisclosed groups (.accidentAndHealth, 400000000) == false
#guard groupDisclosed groups (.legalExpenses, 100000000) == false
#guard lifeFigureRequired 1000000 10000000 == false
#guard lifeFigureRequired 1000001 10000000 == true
#guard geographicalFigureRequired 500000 10000000 == false
#guard geographicalFigureRequired 600000 10000000 == true
#guard ({ acquisition := 300, renewal := 100, collection := 50 } : Commissions).total == 450

-- Arts. 4(2), 65, 66
def insuranceHolding : ParentUndertaking := { holdingObject := true, subsidiariesMainlyInsurance := true }
#guard groupAccounts false insuranceHolding == .consolidated
#guard groupAccounts true insuranceHolding == .notUnderArt65
#guard groupAccounts false { lloyds := true } == .aggregate
#guard groupAccounts true { insurance := true } == .consolidated
#guard excludedArticles83_349.contains 6
#guard sizeParticulars true == [.grossPremiumsWritten]
#guard horizontalGroup true false false true == true
#guard eliminationDerogation true true false == false
#guard balanceSheetDateUsable ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ == true
-- Six months counted with `Date.addMonths`: 30 June reaches 30 December, not 31 December.
#guard balanceSheetDateUsable ⟨2026, 6, 30⟩ ⟨2026, 12, 30⟩ == true
#guard balanceSheetDateUsable ⟨2026, 3, 31⟩ ⟨2026, 12, 31⟩ == false
#guard uniformValuationRequired true false == false

-- Art. 68
#guard annualReportAvailability true == .availableAtHeadOffice
#guard accountsAvailability false false == .availableAtHeadOffice
#guard copyPriceLawful 2000 1500 == false

-- Arts. 70, 71
#guard transpositionDeadline == ⟨1993, 12, 31⟩
#guard coveredUnderDeferral ⟨1995, 4, 1⟩ == true
#guard coveredUnderDeferral ⟨1994, 7, 1⟩ == false
#guard reviewDate == ⟨2000, 1, 1⟩

-- Bridge (assumption): an insurer is a public-interest entity
#guard EuLaw.Company.Audit.isPIE (entityKind motorInsurer) false == true
#guard EuLaw.Company.Audit.isPIE (entityKind excludedMutual) false == false

end EuLaw.Company.InsuranceAccountsTests
