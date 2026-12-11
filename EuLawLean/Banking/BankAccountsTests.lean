import EuLawLean.Banking.BankAccounts

/-!
# Directive 86/635/EEC: tests

Invented institutions and figures. A German savings bank (Sparkasse) affiliated to a central
body, a Luxembourg universal bank with branches in Belgium and France, a Dutch financial holding
company. Amounts in cents.
-/

namespace EuLaw.Banking.BankAccountsTests

open EuLaw.Time EuLaw.Banking.BankAccounts

/-! ## Scope (Art. 2) -/

def luxBank : Institution :=
  { creditInstitution := true, companyOrFirm := true, fourthDirectiveForm := true,
    financialInstitutionOutside78_660 := false, listed77_780 := false,
    affiliatedToCentralBody := false, named := none }
def sparkasse : Institution := { luxBank with affiliatedToCentralBody := true }
def leasingFirm : Institution :=
  { luxBank with creditInstitution := false, financialInstitutionOutside78_660 := true }
def friendlySociety : Institution := { luxBank with named := some .friendlySocietyUK }
def notAFirm : Institution := { luxBank with companyOrFirm := false, fourthDirectiveForm := false }

def noExcl : Exclusions := ⟨false, false, false⟩
def allExcl : Exclusions := ⟨true, true, true⟩

-- Art. 2(1)(a): a credit institution organised as a company is covered.
#guard applies noExcl luxBank == true
-- Art. 2(1)(b): a financial institution left out of 78/660 by its Art. 1(2) is covered.
#guard applies noExcl leasingFirm == true
-- Art. 2(1)(a): not a company or firm within Art. 58, and no 78/660 form: outside.
#guard applies noExcl notAFirm == false
-- Art. 2(2)(b): the Member State may leave out an affiliated savings bank...
#guard applies allExcl sparkasse == false
-- ...but only if the whole with its central body has consolidated accounts.
#guard affiliatedExclusionLawful allExcl false == false
#guard affiliatedExclusionLawful allExcl true == true
-- Art. 2(2)(c): a named institution may be left out; the option is the Member State's.
#guard applies allExcl friendlySociety == false
#guard applies noExcl friendlySociety == true
-- Art. 2(4): adaptations for a specialised institution, but never less information.
def specialisedOK : NationalDerogation := ⟨false, true, true, true, false⟩
def specialisedLess : NationalDerogation := ⟨false, true, true, true, true⟩
#guard specialisedOK.permitted == true
#guard specialisedLess.permitted == false
-- Art. 2(4) with Art. 47(2): notification by 30 June 1994.
#guard derogationNotificationDeadline == ⟨1994, 6, 30⟩

-- Art. 1(1) second sentence: Art. 37 is set aside for fair-valued items, Art. 4 is not.
#guard valuationRuleApplies .art37 true == false
#guard valuationRuleApplies .art37 false == true
#guard valuationRuleApplies .other true == true
#guard redirectedTo .profitAndLoss == ["26", "27", "28"]

/-! ## Balance sheet (Arts. 3 to 12) -/

#guard assets.length == 16
#guard (assets.map Asset.number).getLast? == some 16
#guard Asset.loansToCustomers.title == "Loans and advances to customers"
#guard Liability.subordinated.title == "Subordinated liabilities"
#guard (liabilities true).map Liability.label ==
  ["1", "2", "3", "4", "5", "6", "6A", "7", "8", "9", "10", "11", "12", "13", "14"]
#guard Asset.treasuryBills.subItems.length == 2
#guard Liability.owedToCustomers.subItems.length == 4
#guard Liability.provisions.subItems.length == 3
#guard PL.incomeFromSecurities.subItems.length == 3
#guard Liability.subordinated.subItems == []
-- Art. 4: the result for the year under the two national presentations.
#guard resultItem .separate false == .inl .lossForYear
#guard resultItem .combined true == .inr .profitOrLossForYear
-- Art. 4a: liquidity presentation only if permitted and equivalent.
#guard presentationAllowed true false .byLiquidity == false
#guard presentationAllowed true true .byLiquidity == true
-- Art. 3: combination of lettered sub-items under national rules only.
#guard mayCombine .letteredSubItem true == true
#guard mayCombine .letteredSubItem false == false
#guard mayCombine .indent true == false

-- Art. 8: a pledged bond stays on the balance sheet; a pledged share received as collateral
-- does not; cash collateral does.
#guard onBalanceSheet false .ownPledged == true
#guard onBalanceSheet false .collateralOther == false
#guard onBalanceSheet false .collateralCash == true
-- Art. 10: trust funds with legal title, unless the off-balance option and special rules apply.
#guard onBalanceSheet false .trustWithTitle == true
#guard onBalanceSheet true .trustWithTitle == false
#guard onBalanceSheet false .forThirdParties == false

-- Art. 9: a bank funds EUR 20 million of a syndicated loan but guarantees EUR 30 million.
#guard syndicateContingent 2000000000 3000000000 == 1000000000
#guard syndicateContingent 2000000000 1500000000 == 0

-- Art. 11: overnight money (24 hours) and one working day are repayable on demand; 48 hours not.
#guard repayableOnDemand false (some 24) false == true
#guard repayableOnDemand false none true == true
#guard repayableOnDemand false (some 48) false == false

-- Art. 12: a classic repo, a sale with an option and an FX forward.
def classicRepo : Transfer := ⟨true, true, false⟩
def sellBuyOption : Transfer := ⟨true, false, false⟩
def fxForward : Transfer := ⟨true, true, true⟩
#guard classifyRepo classicRepo == .genuine
#guard classifyRepo sellBuyOption == .optionToRepurchase
#guard classifyRepo fxForward == .notARepo
-- Art. 12(4): EUR 10 million received in a genuine repo is owed to the transferee.
#guard transferorLiability (classifyRepo classicRepo) 1000000000 == 1000000000
#guard transferorShowsAssets (classifyRepo classicRepo) == true
-- Art. 12(5): with an option, the repurchase price is a commitment (Off-balance sheet item 2).
#guard transferorCommitment (classifyRepo sellBuyOption) 1010000000 == 1010000000
#guard transfereeShowsAssets (classifyRepo sellBuyOption) == true

/-! ## Contents of the items (Arts. 13 to 25) -/

def bundesbankReserve : Claim := ⟨true, true, true, false, false, false, false⟩
def bundesbankTermDeposit : Claim := ⟨true, false, true, false, false, false, false⟩
def bund : Claim := ⟨false, false, false, true, true, true, false⟩
def municipalBondNotEligible : Claim := ⟨false, false, false, true, true, false, false⟩
def interbankLoan : Claim := ⟨false, false, true, false, false, false, false⟩
def mortgage : Claim := ⟨false, false, false, false, false, false, false⟩
def bankBond : Claim := ⟨false, false, true, true, false, false, false⟩
-- Art. 13(2): readily available central bank balance in item 1; a term deposit in item 3.
#guard claimItem bundesbankReserve == .cash
#guard claimItem bundesbankTermDeposit == .loansToCreditInstitutions
-- Art. 14(1): eligible government paper in item 2; not eligible in item 5.
#guard claimItem bund == .treasuryBills
#guard claimItem municipalBondNotEligible == .debtSecurities
-- Arts. 15 and 16: loans to banks and customers; a bond issued by a bank goes to item 5.
#guard claimItem interbankLoan == .loansToCreditInstitutions
#guard claimItem mortgage == .loansToCustomers
#guard claimItem bankBond == .debtSecurities

def tier2Bond : Debt := ⟨true, true, false⟩
def certificateOfDeposit : Debt := ⟨false, true, false⟩
def interbankDeposit : Debt := ⟨false, false, true⟩
def retailDeposit : Debt := ⟨false, false, false⟩
-- Art. 21: a subordinated bond is item 8, not item 3.
#guard debtItem tier2Bond == .subordinated
-- Art. 20(1): certificates of deposit are debts evidenced by certificates.
#guard debtItem certificateOfDeposit == .debtsEvidencedByCertificates
#guard debtItem interbankDeposit == .owedToCreditInstitutions
#guard debtItem retailDeposit == .owedToCustomers
-- Art. 19(2): savings deposits under national law in 2(a); other sight deposits in 2(b)(ba).
#guard customerSubItem true true == "2(a)"
#guard customerSubItem false true == "2(b)(ba)"
-- Arts. 22 and 23.
#guard equityItem true false == .revaluationReserve
#guard equityItem false true == .reserves
-- Art. 20(2), Arts. 24 and 25.
#guard ownAcceptance true true == true
#guard offBalanceItem true false == some .contingentLiabilities
#guard offBalanceItem false true == some .commitments

/-! ## Profit and loss account (Arts. 26 to 34) -/

#guard vertical.length == 23
#guard vItem 8 == some .generalAdministrative
#guard hItem (.charges, 15) == some .resultForYear
#guard hItem (.income, 11) == some .resultForYear
#guard vItem 24 == none
#guard art34Heading.consistent == false
#guard art33Heading.consistent == true
-- Art. 26: a Member State prescribing only the vertical layout, with the performance statement.
def onlyVertical : PLOptions := ⟨true, false, true⟩
#guard plLayoutAllowed onlyVertical true .horizontal == false
#guard plLayoutAllowed onlyVertical true .performanceStatement == true
#guard plLayoutAllowed onlyVertical false .performanceStatement == false
-- Arts. 29 to 32.
#guard sourceItem .timeBasedFee == .interestReceivable
#guard sourceItem .dividend == .incomeFromSecurities
#guard sourceItem .exchange == .netFinancialOperations
-- Arts. 32, 33(2), 34: liquidity reserve securities with the Art. 37 option go to item 11/12.
#guard securitiesResultItem true false false == .valueAdjLoans
#guard securitiesResultItem true false true == .netFinancialOperations
#guard securitiesResultItem true true false == .valueAdjFinancialFixed
-- Art. 33(4): no separate note where set-off is permitted.
#guard separateNoteRequired true true == false
#guard separateNoteRequired false true == true

/-! ## Valuation (Arts. 35 to 39) -/

#guard valuedAsFixed .intangibleAssets false == true
#guard valuedAsFixed .debtSecurities false == false
#guard financialFixed .participatingInterests false == true
#guard financialFixed .debtSecurities true == true
-- Art. 35(2): participating interests are fixed assets whatever the intention.
#guard valuedAsFixed .participatingInterests false == true
-- Art. 35(3): a bond bought at 102 repayable at 100: premium 2, written off over two years.
#guard premium 10200 10000 == 200
#guard discount 10200 10000 == 0
#guard premiumScheduleOK 200 [100, 100] == true
#guard premiumScheduleOK 200 [100, 50] == false
-- Art. 36(1): EUR 1 000 of unrealised gain disclosed; not with the Art. 37 option (37(2)(c)).
#guard art36Disclosure false .purchasePrice 500000 600000 == 100000
#guard art36Disclosure true .purchasePrice 500000 600000 == 0
#guard art36Disclosure true .marketValue 500000 600000 == 100000
#guard lowerOfCostOrMarket 500000 450000 == 450000

-- Art. 37(2)(a): loans EUR 800 million, interbank EUR 150 million, liquidity securities
-- EUR 50 million: total EUR 1 000 million, cap EUR 40 million.
def base : Art37Base := ⟨15000000000, 80000000000, 5000000000⟩
#guard base.total == 100000000000
#guard hiddenReserveCap base == 4000000000
#guard hiddenReserveAllowed true true base 4000000000 == true
#guard hiddenReserveAllowed true true base 4000000001 == false
#guard hiddenReserveAllowed false true base 1 == false
-- Art. 37(2)(a): not where the particular risks of banking do not require it.
#guard hiddenReserveAllowed true false base 1 == false
#guard keptReserve 3000000000 none == 3000000000
-- Art. 38: the fund is open in a Member State with the Art. 37 option, without any cap.
#guard fundStatus true == .mustPermit
#guard fundStatus false == .mayPermit
#guard fundAvailable false false == false
#guard fundAllocationAllowed true true 9000000000 == true
#guard fundNetMovement 500000000 800000000 == -300000000
-- Art. 39: options for historical rates and forward rates.
#guard translationRate true false .fixedUncovered == .historical
#guard translationRate false true .forward == .forwardAtBalanceSheetDate
#guard translationRate true true .monetary == .spotAtBalanceSheetDate

/-! ## Notes (Arts. 40 and 41) -/

-- Art. 40(2)(a): subordinated debt of 100 split 50, 30, 10, 10: two borrowings exceed 10 %.
#guard largeBorrowings [5000, 3000, 1000, 1000] == [5000, 3000]
-- Exactly 10 % does not exceed: no individual disclosure.
#guard largeBorrowings [1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000] == []
-- Art. 40(3)(a): balance sheet date 31 December 2026.
def bs : Date := ⟨2026, 12, 31⟩
#guard maturityBand bs ⟨2027, 3, 31⟩ == .upTo3Months
#guard maturityBand bs ⟨2027, 4, 1⟩ == .upTo1Year
#guard maturityBand bs ⟨2027, 12, 31⟩ == .upTo1Year
#guard maturityBand bs ⟨2031, 12, 31⟩ == .upTo5Years
#guard maturityBand bs ⟨2032, 1, 1⟩ == .over5Years
-- Art. 40(3)(a) third subparagraph: an amortising loan, each instalment in its own band.
def instalments : List (Date × Nat) :=
  [(⟨2027, 3, 31⟩, 100000), (⟨2027, 9, 30⟩, 100000), (⟨2029, 9, 30⟩, 100000),
    (⟨2033, 9, 30⟩, 100000)]
#guard bandTotal bs instalments .upTo3Months == 100000
#guard bandTotal bs instalments .over5Years == 100000
-- Art. 40(5): interest 900, securities 50, commissions 200, trading 30, other 20.
#guard grossIncome 90000 5000 20000 3000 2000 == 120000
-- Art. 40(7): totals per category.
#guard bodyTotal [(.managerial, 300000), (.supervisory, 100000), (.managerial, 50000)] .managerial
  == 350000
#guard notes41.length == 8
#guard valueAdjustmentsSeparate true == false

/-! ## Consolidated accounts (Arts. 42 and 43) -/

def dutchHolding : Parent := ⟨false, true, true⟩
-- Art. 42(2): a financial holding of banks consolidates, unless the Member State uses Art. 5
-- of 83/349.
#guard consolidatesUnderDirective false dutchHolding == true
#guard consolidatesUnderDirective true dutchHolding == false
-- Art. 43(2)(a): no size exemption, even for a small bank group.
#guard bankSizeExempt true .small == false
-- Art. 43(2)(b): a wholly owned bank subsidiary of an EU parent.
def sub : EuLaw.Company.Accounting.IntermediateParent := ⟨true, 100, false, false, true⟩
#guard bankIntermediateExempt false sub false false == true
#guard bankIntermediateExempt true sub false true == false
#guard bankIntermediateExempt true sub true true == true
#guard rescueAccountsAttached true true == true

/-! ## Publication, audit and final provisions (Arts. 44 to 48) -/

#guard publicationStates "LU" ["BE", "FR"] == ["LU", "BE", "FR"]
#guard copyPriceLawful 1500 2000 == true
#guard copyPriceLawful 2500 2000 == false
#guard savingsBankAuditDerogation true true true == true
#guard firstApplies true ⟨1992, 1, 1⟩ == false
#guard firstApplies true ⟨1993, 4, 1⟩ == true
#guard reviewDate == ⟨1998, 1, 1⟩

end EuLaw.Banking.BankAccountsTests
