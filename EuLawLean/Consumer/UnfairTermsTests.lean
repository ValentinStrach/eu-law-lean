import EuLawLean.Consumer.UnfairTerms

/-!
# Unfair Contract Terms Directive: tests

Realistic loan and subscription terms, and the facts of the leading CJEU cases, run through the
model of `EuLaw.Consumer.UnfairTerms`. The evaluative findings (imbalance, good faith,
transparency, whether the contract can continue) are those of the Court's judgments or are stated
as assumptions of each test.
-/

namespace EuLaw.Consumer.UnfairTermsTests

open EuLaw.Time EuLaw.Consumer.UnfairTerms

/-! ## Scope -/

/-- A natural person borrowing for a business (a sole trader's van loan) is not a consumer. -/
def soleTrader : Parties := ⟨true, false, true⟩

/-- A term creating an imbalance contrary to good faith. -/
def badTerm : Term := { imbalance := true, traderCouldExpectAgreement := false }

#guard unfair .minimum .b2c badTerm
#guard !unfair .minimum soleTrader badTerm
#guard concludedInTime ⟨2008, 5, 12⟩
#guard !concludedInTime ⟨1994, 12, 31⟩
#guard concludedInTime ⟨1995, 1, 1⟩

/- Art. 1(2) and RWE Vertrieb: a gas supply term reproducing the statutory default conditions is
    excluded. -/
#guard !unfair .minimum .b2c { badTerm with reflectsMandatoryRule := true }

/- Art. 3(2): a negotiated term proved by the trader escapes, unless national law reviews
    negotiated terms (Art. 8a(1), first indent). -/
#guard !unfair .minimum .b2c { badTerm with negotiationProved := true }
#guard unfair { reviewNegotiated := true } .b2c { badTerm with negotiationProved := true }

/-! ## Foreign-currency loans (Kásler, Andriciuc, Dziubak) -/

/-- Andriciuc: the term obliging repayment of a CHF loan in CHF is the main subject matter. If
    the bank did not explain the exchange-rate risk, it is not plain and intelligible and is
    assessable; the national court found it unbalanced and contrary to good faith. -/
def chfRepaymentOpaque : Term :=
  { subject := .mainSubjectMatter
    transparency := ⟨true, false⟩
    imbalance := true
    traderCouldExpectAgreement := false }

#guard assessable .minimum .b2c chfRepaymentOpaque
#guard unfair .minimum .b2c chfRepaymentOpaque

/-- The same term with a full explanation of the risk (simulations of a strong depreciation of
    the local currency): excluded by Art. 4(2), whatever the imbalance. -/
def chfRepaymentExplained : Term := { chfRepaymentOpaque with transparency := .full }

#guard !assessable .minimum .b2c chfRepaymentExplained
#guard !unfair .minimum .b2c chfRepaymentExplained
/- Unless national law extends review to core terms (Caja de Ahorros). -/
#guard unfair { reviewCoreTerms := true } .b2c chfRepaymentExplained

/-- Kásler: the exchange-rate spread term (disbursement at the buying rate, repayment at the
    selling rate) is ancillary; it is assessable even if transparent. -/
def kaslerSpread : Term :=
  { subject := .ancillary, imbalance := true, traderCouldExpectAgreement := false }

#guard assessable .minimum .b2c kaslerSpread
#guard unfair .minimum .b2c kaslerSpread

/-- Kásler: the contract cannot continue without the exchange-rate term; annulling it would make
    the whole balance immediately due (particularly unfavourable), and Hungarian law has a
    dispositive provision (the official exchange rate). The court may substitute. -/
def kaslerConsequences : Consequences :=
  { canContinueWithout := false, annulmentPrejudicial := true, dispositiveProvision := true }

#guard outcome kaslerConsequences == .substitute
#guard contractSurvives kaslerConsequences

/-- Dziubak: removing the indexation terms changes the nature of the loan, so the contract cannot
    continue; there is no dispositive provision (only general clauses of equity), and the Dziubaks
    accept annulment. The contract falls. -/
def dziubakConsequences : Consequences :=
  { canContinueWithout := false, annulmentPrejudicial := false, dispositiveProvision := false,
    consumerAcceptsAnnulment := true }

#guard outcome dziubakConsequences == .annul
#guard !contractSurvives dziubakConsequences
/- Even with a dispositive provision, informed acceptance of annulment excludes substitution. -/
#guard outcome
    ({ dziubakConsequences with annulmentPrejudicial := true, dispositiveProvision := true })
  == .annul

/-! ## Spanish floor clauses (Gutiérrez Naranjo) -/

/-- A mortgage floor clause (minimum rate of 3.5 %) is a price term; the Tribunal Supremo found
    it not transparent. -/
def floorClause : Term :=
  { subject := .price, transparency := ⟨true, false⟩, imbalance := true,
    traderCouldExpectAgreement := false }

#guard unfair .minimum .b2c floorClause

/-- The excess interest paid because of the floor, by year (EUR), from 2010 to 2015. -/
def floorPayments : List Payment :=
  [ ⟨⟨2010, 6, 30⟩, 1100⟩, ⟨⟨2011, 6, 30⟩, 1050⟩, ⟨⟨2012, 6, 30⟩, 1200⟩,
    ⟨⟨2013, 6, 30⟩, 1300⟩, ⟨⟨2014, 6, 30⟩, 1400⟩, ⟨⟨2015, 6, 30⟩, 1450⟩ ]

/- Full restitution: EUR 7 500. -/
#guard restitution floorPayments == 7500
/- The Tribunal Supremo limitation to payments after 9 May 2013 would give only EUR 4 150. -/
#guard restitutionFrom ⟨2013, 5, 9⟩ floorPayments == 4150
/- The loan can continue at the ordinary variable rate: the clause is disapplied. -/
#guard outcome { canContinueWithout := true } == .disapply

/- Limitation (Raiffeisen Bank, BCP): a five-year period running from 21 December 2016 (the day
    of the judgment, taken as the day the consumer could know) allows a claim on 1 March 2021;
    counted from the conclusion of the loan (15 March 2006) it would be time-barred. -/
#guard restitutionInTime ⟨2016, 12, 21⟩ ⟨2021, 3, 1⟩ 5
#guard !restitutionInTime ⟨2006, 3, 15⟩ ⟨2021, 3, 1⟩ 5
#guard !restitutionInTime ⟨2016, 12, 21⟩ ⟨2021, 12, 22⟩ 5

/-! ## Late-payment interest (Banco Español de Crédito) -/

/- A car loan stipulating 29 % default interest: unfair; the court cannot reduce it to 19 %
    (the Spanish moderation rule), only disapply it. -/
#guard unfair .minimum .b2c { grey := [.e], imbalance := true, traderCouldExpectAgreement := false }
#guard !permitted { canContinueWithout := true } .moderate
/- Default interest under the term on a EUR 10 000 arrear for a year: EUR 2 900 stipulated,
    EUR 1 900 after moderation, EUR 0 after disapplication. -/
#guard amountOwed (outcome { canContinueWithout := true }) 2900 1900 0 == 0

/- Pannon: the consumer, duly informed, may keep the term (here a jurisdiction clause he finds
    convenient). -/
#guard outcome { canContinueWithout := true, consumerWaives := true } == .keepTerm
#guard termBinds .minimum .b2c badTerm { canContinueWithout := true, consumerWaives := true }
#guard !termBinds .minimum .b2c badTerm { canContinueWithout := true }

/-! ## Subscriptions and the grey list -/

/-- A one-year gym subscription renewed automatically unless cancelled three months before the
    end: Annex 1(h). The national court finds the deadline unreasonably early. -/
def gymRenewal : Term :=
  { grey := [.h], imbalance := true, traderCouldExpectAgreement := false }

#guard unfair .minimum .b2c gymRenewal
/- Without the term the subscription simply ends at its term. -/
#guard contractSurvives { canContinueWithout := true }

/- The same item with a one-week deadline, found reasonable: grey-listed but not unfair. -/
#guard !unfair .minimum .b2c { grey := [.h], imbalance := false }

/- A national black list of automatic renewals (Art. 8a(1), second indent) makes it unfair in all
    circumstances. -/
#guard unfair { blackList := [.h] } .b2c { grey := [.h] }

/- A streaming subscription of indeterminate duration where the provider may change the price
    with reasonable notice and the consumer may cancel at any time: carved out of (j). -/
#guard !GreyItem.listed .j
  ({ indeterminateDuration := true, reasonableNotice := true, consumerMayDissolve := true })
/- Without the right to cancel, (j) applies. -/
#guard GreyItem.listed .j { indeterminateDuration := true, reasonableNotice := true }

/- Price increase in a fixed-term subscription without a right to cancel: (l); an explicit CPI
    indexation formula is carved out (Annex 2(d)). -/
#guard GreyItem.listed .l {}
#guard !GreyItem.listed .l { explicitIndexation := true }

/- A bank changes the interest rate of a variable-rate loan for a valid reason, informs at the
    earliest opportunity and lets the consumer repay: carved out of (j) by Annex 2(b). -/
#guard !GreyItem.listed .j
  ({ financialServices := true, rateOrCharges := true, validReason := true,
     informsPromptly := true, consumerMayDissolve := true })

/- A foreign-currency purchase contract: (g), (j) and (l) do not apply (Annex 2(c)). -/
#guard !GreyItem.listed .g { marketLinked := true }
#guard GreyItem.listed .q { marketLinked := true }

/- Art. 6(1), Art. 7(1), Bank BPH, C-19/20: suppose the court finds a separately
    assessable bank fee unfair and the agreement can continue without that obligation. -/
private def separateFee : Severance := ⟨true, true, true, false⟩
private def continuingLoan : Consequences := { canContinueWithout := true }
#guard mayDisapplyElementAlone .minimum .b2c badTerm separateFee continuingLoan
#guard !mayDisapplyElementAlone .minimum .b2c badTerm
  { separateFee with deterrenceEnsuredByNationalLegislation := false } continuingLoan
#guard !mayDisapplyElementAlone .minimum .b2c badTerm
  { separateFee with separateObligation := false } continuingLoan
#guard !mayDisapplyElementAlone .minimum .b2c badTerm
  { separateFee with individuallyAssessable := false } continuingLoan
-- C-80/21 to C-82/21: retaining a conversion formula by rewriting its substance.
#guard !mayDisapplyElementAlone .minimum .b2c badTerm
  { separateFee with changesSubstance := true } continuingLoan
#guard !mayDisapplyElementAlone .minimum .b2c badTerm separateFee
  { continuingLoan with consumerWaives := true }
#guard !mayDisapplyElementAlone .minimum .b2c {} separateFee continuingLoan

-- C-19/20, paras. 72 to 75: the court finds the default-interest uplift is an entire
-- unfair term distinct from the ordinary interest obligation, although drafted together.
-- The whole-term remedy needs no finding about national legislation on partial deletion.
#guard !termBinds .minimum .b2c badTerm continuingLoan
#guard termBinds .minimum .b2c
  { subject := .price, transparency := .full } continuingLoan

/- Art. 6(2), C-70/03: the parties chose non-Member law. The court found a close
    connection. Even if that law would enforce this term, the EU minimum applies. -/
private def connectedChoice : LawChoice := ⟨true, true⟩
private def agreementDate : Date := ⟨2025, 6, 12⟩
#guard !termBindsAfterChoice connectedChoice agreementDate .b2c badTerm continuingLoan true
#guard !LawChoice.triggersSafeguard { connectedChoice with closeConnectionToMemberStates := false }
  agreementDate .b2c
#guard !LawChoice.triggersSafeguard { connectedChoice with nonMemberLawChosen := false }
  agreementDate .b2c
-- A contract concluded in Romania in October 2006 whose territorial connections were
-- exclusively Romanian then. Later accession does not supply an EU connection at conclusion.
#guard !LawChoice.triggersSafeguard ⟨true, false⟩ ⟨2006, 10, 5⟩ .b2c
#guard !connectedChoice.triggersSafeguard agreementDate soleTrader
#guard !connectedChoice.triggersSafeguard ⟨1994, 12, 31⟩ .b2c
#guard termBindsAfterChoice connectedChoice agreementDate .b2c badTerm
  { continuingLoan with consumerWaives := true } true
#guard !termBindsAfterChoice connectedChoice agreementDate .b2c {} continuingLoan false

-- Art. 2(b) and C-570/21 YYY: a bank lends to two people for a home renovation and
-- to refinance one borrower's business debt. Suppose the court examines both the use
-- of funds and the lender's condition that the debt be repaid, and finds the commercial
-- purpose limited and nonpredominant. The second borrower acts exclusively privately.
private def mixedBorrower := Parties.forNaturalPerson (.mixedUse false) true
private def privateJointBorrower := Parties.forNaturalPerson .privateUse true
#guard unfair .minimum mixedBorrower chfRepaymentOpaque
#guard unfair .minimum privateJointBorrower chfRepaymentOpaque
#guard !termBindsAfterChoice connectedChoice agreementDate mixedBorrower badTerm continuingLoan true
-- A finding that business predominates changes the position of that borrower.
#guard !unfair .minimum (.forNaturalPerson (.mixedUse true) true) chfRepaymentOpaque
#guard !unfair .minimum (.forNaturalPerson .professionalUse true) chfRepaymentOpaque
-- The Directive also requires a professional counterparty.
#guard !unfair .minimum (.forNaturalPerson (.mixedUse false) false) chfRepaymentOpaque

/-! ## Contra proferentem (Art. 5) -/

/- An ambiguous cancellation fee in a telecom contract: "the remaining fees" can mean EUR 0 (only
    fees already due), EUR 50 (one month) or EUR 120 (the remaining months). -/
#guard retainedReading .individual 50 [0, 120] == 0
#guard retainedReading .collective 50 [0, 120] == 120

/-! ## Ex officio review -/

/- Océano Grupo: a jurisdiction clause in favour of the seller's seat; the court has the
    contract before it. -/
#guard mustExamine { forum := .ordinary, elementsAvailable := true }
/- Mostaza Claro: arbitration clause in a mobile phone contract; annulment action of the award,
    unfairness not raised in the arbitration. -/
#guard mustExamine { forum := .arbitrationAnnulment, elementsAvailable := true }
/- Banco Español de Crédito: order for payment proceedings. -/
#guard mustExamine { forum := .paymentOrder, elementsAvailable := true }
/- Asturcom: enforcement of a final award; the duty depends on national equivalent review. -/
#guard mustExamine
  ({ forum := .awardEnforcement, elementsAvailable := true, nationalPublicPolicyReview := true })
#guard !mustExamine { forum := .awardEnforcement, elementsAvailable := true }
/- Without the elements of fact and law, there is no duty (the court may order measures of
    inquiry under national law). -/
#guard !mustExamine { forum := .ordinary, elementsAvailable := false }

/-! ## Penalties (Art. 8b) -/

/- A telecom operator with EUR 30 million turnover in the Member States concerned, in a CPC
    coordinated action: the maximum must be at least EUR 1.2 million. -/
#guard minimumMaximum ⟨true, some 30000000⟩ == some 1200000
#guard compliantMaximum ⟨true, some 30000000⟩ 1200000
#guard !compliantMaximum ⟨true, some 30000000⟩ 1199999
/- Turnover unknown: at least EUR 2 million. -/
#guard minimumMaximum ⟨true, none⟩ == some 2000000
/- A bank with EUR 800 million: at least EUR 32 million. -/
#guard minimumMaximum ⟨true, some 800000000⟩ == some 32000000
/- Rounding up: EUR 1 234 567 gives 49 382.68, so at least EUR 49 383. -/
#guard minimumMaximum ⟨true, some 1234567⟩ == some 49383
/- Outside Art. 21 of Regulation 2017/2394, no numerical floor. -/
#guard minimumMaximum ⟨false, some 30000000⟩ == none
/- Art. 8b(2): restricted penalties need a national black list or continued use after a final
    Art. 7(2) decision. -/
#guard !penaltyAvailable true false false
#guard penaltyAvailable true false true
#guard penaltiesApply ⟨2022, 5, 28⟩
#guard !penaltiesApply ⟨2022, 5, 27⟩

/-- Decided checks of the theorems on the cases. -/
example : unfair .minimum .b2c chfRepaymentOpaque = true := by decide
example : permitted dziubakConsequences .substitute = false := by decide

end EuLaw.Consumer.UnfairTermsTests

