import EuLawLean.Consumer.MortgageCredit
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2023/2225 on credit agreements for consumers

The second Consumer Credit Directive, repealing Directive 2008/48/EC. ELI:
<http://data.europa.eu/eli/dir/2023/2225/oj>. Published in OJ L, 2023/2225, 30.10.2023. Version
used: the text as published (CELLAR consolidated version 02023L2225-20231030), retrieved from
CELLAR on 11 December 2026. CELLAR records no amending act and no corrigendum, so the dates of
Art. 48 (transposition by 20 November 2025, application from 20 November 2026) are those of the
original text: no postponement of the application date is recorded. Pending proposals were not
checked against their text; none is modelled.

## Checked figures and rules

* Art. 49: entry into force on the twentieth day following publication (19 November 2023, the
  date also used in Arts. 4(1) and 26(4)).
* Art. 48(1): transposition by 20 November 2025, application from 20 November 2026.
* Art. 47: Directive 2008/48/EC repealed with effect from 20 November 2026; it continues to apply
  to credit agreements existing on that date until their termination, except that Arts. 23, 24,
  25(1), second sentence, 25(2), 28 and 39 apply to all existing open-end credit agreements.
* Art. 3(1) to (3), (10): consumer, creditor, credit agreement (instalment contracts for the
  continuing supply of services or goods of the same kind are not credit agreements), total
  amount of credit.
* Art. 2(2)(a) to (l): the twelve exclusions; (c) more than EUR 100 000 (no lower threshold:
  the EUR 200 floor of Directive 2008/48 is gone); (h) interest-free deferred payment without a
  third party, payable within 50 days, and, for suppliers that are not SMEs selling at a distance
  online, only without a third party offering or purchasing the credit and payable within
  14 days: buy-now-pay-later through a third party is therefore in scope.
* Art. 2(3): unsecured credit above EUR 100 000 for the renovation of residential immovable
  property stays in scope.
* Art. 2(4): overrunning: only Arts. 1, 2, 3, 17, 19, 25, 31, 35, 36 and 39 to 50, and Art. 18
  unless the Member State decides otherwise. Art. 2(5): optional exemption of deferred debit
  cards (credit or payment institution, repayment within 40 days, interest-free with limited
  charges). Art. 2(6) and (7): the articles a Member State may limit itself to for credit
  unions and for arrears arrangements (with Art. 21 applying only in part), and the exemption of
  credit unions whose share is insignificant, all of them below 1 % (Art. 2(6), second
  subparagraph; the yearly review of the third subparagraph is not modelled). Art. 2(8): the
  optional disapplication for credits below EUR 200, interest-free credits and credits repayable
  within three months with insignificant charges.
* Art. 4: conversion at the rate of 19 November 2023, rounding by at most EUR 10.
* Art. 8(1) to (4): the warning "Caution! Borrowing money costs money" and the standard
  information of an advertisement that shows a rate or a cost figure.
* Art. 10(1): reminder of the right of withdrawal between one and seven days after conclusion
  when the information was given less than one day before the consumer was bound. Art. 10(3) and
  (4): the twelve key elements of the first part of the SECCI on one page, or on two pages with
  points (a) to (g) on the first page. Art. 10(5): the seventeen further elements. Art. 10(8):
  draft agreement free of charge on request if the creditor is willing to conclude.
* Art. 17: no credit without prior request and explicit agreement.
* Art. 18: assessment on relevant, verified information, excluding special categories of data
  (18(3)) and social networks (18(3)), not based exclusively on credit history (18(11)); credit
  only if obligations are likely to be met (18(6)); no cancellation for an incorrect assessment
  unless the consumer knowingly withheld or falsified information (18(7)); human intervention
  rights for automated assessments (18(8)); information on rejection (18(9)); reassessment
  before a significant increase (18(10)). Art. 35(1), second subparagraph: no assessment needed
  for a forbearance modification that does not significantly increase the total amount payable.
* Art. 24(3) and 25(4): 30 days' notice of a reduction or cancellation of an overdraft facility
  or of overrunning; Art. 24(4) and 25(5): repayment in 12 equal monthly instalments.
* Art. 26: 14 calendar days, from conclusion or from receipt of the contractual information if
  later (26(1)); if that information was never received, expiry 12 months and 14 days after
  conclusion, unless the consumer was not informed of the right of withdrawal (26(2)); extension
  to a longer return policy for linked credit (26(3)); dispatch before expiry suffices (26(1),
  third subparagraph); repayment of capital and interest at the borrowing rate within 30 calendar
  days of dispatch, with no other compensation than non-refundable public charges (26(5)).
* Art. 28(1): consumer notice of at most one month; creditor notice of at least two months.
* Art. 29: compensation only during a fixed-rate period (29(2)), none for insurance repayments,
  overdraft facilities or variable-rate periods (29(3)); at most 1 % of the amount repaid where
  more than one year remains, 0.5 % otherwise (29(2)); the optional threshold of at most
  EUR 10 000 in 12 months (29(4)(a)) and higher compensation for a proven loss (29(4)(b)); in
  every case at most the interest the consumer would have paid until the agreed end (29(5)).
* Art. 30 and Annex III: the APR equation, reused from the Annex I model of Directive 2014/17
  (`EuLaw.Consumer.MortgageCredit`, same equation and remarks); the costs included (Art. 3(5),
  Art. 30(2)); the assumptions of Annex III, Part II, points (a), (d), (e), (h), (i) and (j).
* Art. 31: Member States must adopt measures such as caps on borrowing rates, APRs or total
  costs; the Directive sets no figure. Report by 20 November 2026, publication by the
  Commission by 20 November 2027, EBA report by 20 November 2029.
* Art. 44(1): penalties notified by 20 November 2026. Art. 46: evaluation by 20 November 2029
  and every four years thereafter; crowdfunding assessment by 20 November 2025.

## Assumptions

* "Credit agreements existing on 20 November 2026" (Arts. 2(2)(l) and 47) are those concluded
  before that day: an agreement concluded on 20 November 2026 falls under this Directive, whose
  national measures apply from that day (Art. 48(1)).
* Evaluative findings (thoroughness of the assessment, likelihood of repayment, "significant"
  increase, "limited" late charges, "insignificant" charges, fairness of costs) are Boolean or
  numeric inputs.
* "Within 50 days", "within 14 days", "within 40 days", "within three months" include the last
  day. "Exceeds one year" (Art. 29(2)) is read on dates: the agreed end falls after the same day
  of the following year.
* Art. 26: the period runs from the day after the starting day and is extended by Regulation
  1182/71 (`Reg1182_71.periodEnd`), as in `EuLaw.Consumer.Dir2011_83`; "12 months and 14 days"
  is 12 months, then 14 days, from conclusion. If the information arrives after that cap had
  expired (and the consumer was informed of the right), the right has expired; if it arrives
  before, the 14 days run from receipt.
* Art. 26(5)(b): interest accrues per day at the borrowing rate on an actual/365 basis, rounded
  down to the cent. The 30-day repayment period also follows Regulation 1182/71.
* Art. 29: the standard cap is the lower of the justified costs, the percentage cap and the
  interest foregone; under the option of Art. 29(4)(b), compensation is limited to the actual
  loss (higher or lower than the percentage cap), and still to the interest foregone (29(5)).
  Percentages are applied in basis points and rounded down.
* Art. 2(6) and (7) are applied at article level: Art. 21, which applies only in part, is
  reported as partly applicable.
* Annex III, Part I: the formula is not in the extracted text (it is an image); the variables,
  remarks (a) to (e) and the equation described in words are those of Annex I of Directive
  2014/17, whose model is reused: equal periods only (remark (c) with days is not modelled).

Not modelled: Arts. 5 to 7, 9, 11 to 16, 19 to 23, 27, 32 to 45 beyond the dates and options
listed above; Annexes I (SECCI template), II and IV. Inconsistency noted: Art. 10(5)(d) refers
to Annex III, Part II, point (c), whereas the SECCI template in Annex I refers to Part II,
point (b), for the same indication.

No CJEU judgment is linked to this Directive by CELLAR; none is cited.
-/

namespace EuLaw.Consumer.ConsumerCredit

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 44, 46 to 49) -/

/-- Art. 49 with the OJ reference: publication in OJ L, 2023/2225, of 30 October 2023. -/
def published : Date := ⟨2023, 10, 30⟩

/-- Art. 49: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 49: the Directive entered into force on 19 November 2023 (the date of Arts. 4(1) and
    26(4)). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 11, 19⟩ := by decide

/-- Art. 48(1), first subparagraph: transposition deadline. -/
def transpositionDeadline : Date := ⟨2025, 11, 20⟩

/-- Art. 48(1), second subparagraph: the national measures apply from 20 November 2026. -/
def applicationDate : Date := ⟨2026, 11, 20⟩

/-- Art. 47, first paragraph: Directive 2008/48/EC is repealed with effect from 20 November 2026. -/
def repealOf2008_48 : Date := applicationDate

/-- Art. 44(1): penalty rules notified to the Commission by 20 November 2026. Art. 31(3): the
    Member States report on their measures to limit costs by the same date. -/
def penaltiesNotification : Date := ⟨2026, 11, 20⟩

/-- Art. 31(3): the Commission makes the national measures public by 20 November 2027. -/
def capsPublication : Date := ⟨2027, 11, 20⟩

/-- Art. 31(4): EBA report on the measures to limit costs by 20 November 2029. -/
def ebaReport : Date := ⟨2029, 11, 20⟩

/-- Art. 46(2): assessment of crowdfunding between consumers by 20 November 2025. -/
def crowdfundingAssessment : Date := ⟨2025, 11, 20⟩

/-- Art. 46(1): the `k`-th evaluation (k = 0 for the first) is due by 20 November of
    2029 + 4k. -/
def evaluationDue (k : Nat) : Date := ⟨2029 + 4 * k, 11, 20⟩

/-- Arts. 47 to 49: the dates are in order: entry into force, transposition, application. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < applicationDate ∧
      applicationDate < capsPublication ∧ capsPublication < ebaReport := by decide

/-- Arts. 2(2)(l) and 47: the regime governing a credit agreement. -/
inductive Regime where
  /-- Directive 2008/48/EC, for agreements existing on 20 November 2026. -/
  | dir2008_48
  /-- This Directive. -/
  | dir2023_2225
  deriving DecidableEq, Repr

/-- Arts. 2(2)(l) and 47, second paragraph: an agreement concluded before 20 November 2026 is an
    existing agreement (see Assumptions). -/
def existing (concluded : Date) : Bool := decide (concluded.toDays < applicationDate.toDays)

/-- Arts. 2(2)(l) and 47: existing agreements stay under Directive 2008/48 until their
    termination; later agreements fall under this Directive. -/
def regime (concluded : Date) : Regime :=
  if existing concluded then .dir2008_48 else .dir2023_2225

/-- Arts. 2(2)(l) and 47, third paragraph: the provisions of this Directive that apply to all
    open-end credit agreements existing on 20 November 2026. -/
def openEndTransitional : List String :=
  ["Art. 23", "Art. 24", "Art. 25(1), second sentence", "Art. 25(2)", "Art. 28", "Art. 39"]

/-- Arts. 2(2)(l) and 47, third paragraph: the provisions of this Directive that apply to an
    agreement concluded on `concluded`, open-end or not, if it is an existing agreement. -/
def transitionalProvisions (concluded : Date) (openEnd : Bool) : List String :=
  if existing concluded && openEnd then openEndTransitional else []

/-- Art. 47: the regime switches exactly on 20 November 2026. -/
theorem regime_switch :
    regime ⟨2026, 11, 19⟩ = .dir2008_48 ∧ regime ⟨2026, 11, 20⟩ = .dir2023_2225 := by decide

/-- Art. 47: the regime is monotone in time: once this Directive governs new agreements, it
    governs every later one. -/
theorem regime_mono {a b : Date} (h : a ≤ b) (ha : regime a = .dir2023_2225) :
    regime b = .dir2023_2225 := by
  have h' : a.toDays ≤ b.toDays := h
  unfold regime existing at *
  by_cases hb : b.toDays < applicationDate.toDays
  · by_cases hA : a.toDays < applicationDate.toDays
    · simp [hA] at ha
    · omega
  · simp [hb]

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(10) and 2(2)(c): EUR 100 000 in cents. -/
def upperThreshold : Nat := 10000000

/-- Art. 2(2)(h): a deferred payment offered by a supplier of goods or provider of services. -/
structure DeferredPayment where
  /-- A third party offers the credit (a buy-now-pay-later provider). -/
  thirdPartyOffersCredit : Bool
  /-- A third party purchases the credit (relevant only under the second subparagraph). -/
  thirdPartyPurchasesCredit : Bool := false
  /-- Free of interest and without any other charges. -/
  interestAndChargeFree : Bool := true
  /-- Only limited charges for late payment, imposed in accordance with national law. -/
  onlyLimitedLateCharges : Bool := true
  /-- Days after delivery within which the whole payment is due. -/
  daysAfterDelivery : Nat
  /-- The supplier is a micro, small or medium-sized enterprise (Recommendation 2003/361/EC). -/
  supplierIsSME : Bool
  /-- The supplier offers information society services concluding distance contracts. -/
  onlineDistanceSale : Bool
  deriving Repr, DecidableEq

/-- Art. 2(2)(h), second subparagraph: the stricter conditions apply to suppliers that are not
    SMEs and sell at a distance through information society services. -/
def DeferredPayment.stricter (d : DeferredPayment) : Bool := !d.supplierIsSME && d.onlineDistanceSale

/-- Art. 2(2)(h): the deferred payment is excluded from the Directive. -/
def DeferredPayment.excluded (d : DeferredPayment) : Bool :=
  if d.stricter then
    !d.thirdPartyOffersCredit && !d.thirdPartyPurchasesCredit &&
      decide (d.daysAfterDelivery ≤ 14) && d.interestAndChargeFree && d.onlyLimitedLateCharges
  else
    !d.thirdPartyOffersCredit && d.interestAndChargeFree && d.onlyLimitedLateCharges &&
      decide (d.daysAfterDelivery ≤ 50)

/-- Art. 2(4), (5) and Annex III: the form of the credit, as far as it matters for the scope. -/
inductive Form where
  /-- A loan, deferred payment or similar financial accommodation (Art. 3(3)). -/
  | loan
  /-- An overdraft facility (Art. 3(18)). -/
  | overdraftFacility
  /-- Overrunning, a tacitly accepted overdraft (Art. 3(19)). -/
  | overrunning
  /-- A deferred debit card (Art. 2(5)): provided by a credit or payment institution, repayable
      within `repayDays`, free of interest with only limited charges. -/
  | deferredDebitCard (byInstitution : Bool) (repayDays : Nat) (interestFreeLimited : Bool)
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: the facts of a credit agreement relevant to the scope. -/
structure Credit where
  /-- Art. 3(1): the borrower is a natural person acting outside trade, business or profession. -/
  consumer : Bool := true
  /-- Art. 3(2): the creditor grants credit in the course of its trade, business or profession. -/
  creditorInBusiness : Bool := true
  /-- Art. 3(3): a contract for the continuing supply of services or goods of the same kind paid
      by instalments during their provision (not a credit agreement). -/
  continuingSupplyInstalments : Bool := false
  /-- Art. 3(10): total amount of credit, in cents. -/
  totalAmount : Nat
  /-- Art. 2(2)(a): secured by a mortgage or comparable security on immovable property. -/
  securedOnImmovable : Bool := false
  /-- Art. 2(2)(b): purpose to acquire or retain property rights in land or a building. -/
  purposeLandOrBuilding : Bool := false
  /-- Art. 2(3): purpose is the renovation of residential immovable property. -/
  residentialRenovation : Bool := false
  /-- Art. 2(2)(d): employer credit to employees as a secondary activity, free of interest or
      below market, not offered to the public. -/
  employerCredit : Bool := false
  /-- Art. 2(2)(e): credit by an investment firm or credit institution for a transaction in
      financial instruments in which it is involved. -/
  investmentCredit : Bool := false
  /-- Art. 2(2)(f): outcome of a settlement in court or before a statutory authority. -/
  courtSettlement : Bool := false
  /-- Art. 2(2)(g): hiring or leasing without an obligation or option to purchase. -/
  leaseWithoutPurchase : Bool := false
  /-- Art. 2(2)(h): a deferred payment by the supplier, if the credit is one. -/
  deferred : Option DeferredPayment := none
  /-- Art. 2(2)(i): deferred payment, free of charge, of an existing debt. -/
  freeDeferralOfDebt : Bool := false
  /-- Art. 2(2)(j): pawn credit limited to the deposited item. -/
  pawn : Bool := false
  /-- Art. 2(2)(k): statutory loans to a restricted public on favourable terms. -/
  statutoryRestricted : Bool := false
  /-- Art. 2(2)(l): day of conclusion. -/
  concluded : Date
  /-- Form of the credit. -/
  form : Form := .loan
  deriving Repr

/-- Art. 3(3): the agreement is a credit agreement between a consumer and a creditor. -/
def Credit.isCreditAgreement (c : Credit) : Bool :=
  c.consumer && c.creditorInBusiness && !c.continuingSupplyInstalments

/-- Art. 2(2)(c) with 2(3): above EUR 100 000, unless unsecured residential renovation. -/
def Credit.excludedByAmount (c : Credit) : Bool :=
  decide (upperThreshold < c.totalAmount) && !(c.residentialRenovation && !c.securedOnImmovable)

/-- Art. 2(2)(h): helper reading the deferred payment exclusion. -/
def Credit.excludedDeferred (c : Credit) : Bool :=
  match c.deferred with
  | some d => d.excluded
  | none => false

/-- Art. 2(2)(a) to (l): one of the exclusions applies. -/
def Credit.excluded (c : Credit) : Bool :=
  c.securedOnImmovable || c.purposeLandOrBuilding || c.excludedByAmount || c.employerCredit ||
    c.investmentCredit || c.courtSettlement || c.leaseWithoutPurchase || c.excludedDeferred ||
    c.freeDeferralOfDebt || c.pawn || c.statutoryRestricted || existing c.concluded

/-- Art. 2(4)(b), (5): options of the Member State. -/
structure Options where
  /-- Art. 2(5): deferred debit cards meeting the conditions are exempted. -/
  exemptDeferredDebitCards : Bool := false
  /-- Art. 2(4)(b): Art. 18 does not apply to overrunning. -/
  overrunningWithoutArt18 : Bool := false
  deriving Repr, DecidableEq

/-- Art. 2(5): the credit is a deferred debit card exempted by the Member State. -/
def Options.exempts (o : Options) (c : Credit) : Bool :=
  match c.form with
  | .deferredDebitCard inst days free => o.exemptDeferredDebitCards && inst && free && decide (days ≤ 40)
  | _ => false

/-- Arts. 2 and 3: the Directive applies to the credit agreement. -/
def inScope (o : Options) (c : Credit) : Bool :=
  c.isCreditAgreement && !c.excluded && !o.exempts c

/-- Art. 2(4)(a): the articles applying to overrunning. -/
def overrunningArticles : List Nat := [1, 2, 3, 17, 19, 25, 31, 35, 36]

/-- Arts. 2(1) and 2(4): article `n` of the Directive applies to the credit. -/
def articleApplies (o : Options) (c : Credit) (n : Nat) : Bool :=
  inScope o c &&
    match c.form with
    | .overrunning =>
        overrunningArticles.contains n || (decide (39 ≤ n) && decide (n ≤ 50)) ||
          (n == 18 && !o.overrunningWithoutArt18)
    | _ => decide (1 ≤ n) && decide (n ≤ 50)

/-- Art. 2(6) and (7): extent to which an article applies under the limited regimes. -/
inductive Extent where
  /-- The article applies. -/
  | full
  /-- Only some paragraphs or points apply (Art. 21). -/
  | part
  /-- The article does not apply. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(6): credit unions: Arts. 1, 2, 3, 7, 8, 11, 19, 20, part of 21, 23, 25 and 28 to 50. -/
def creditUnionExtent (n : Nat) : Extent :=
  if n == 21 then .part
  else if [1, 2, 3, 7, 8, 11, 19, 20, 23, 25].contains n || (decide (28 ≤ n) && decide (n ≤ 50))
    then .full else .none

/-- Art. 2(6), second subparagraph: a Member State may exempt a credit union whose own credit
    agreements are insignificant in the national total, provided all such organisations together
    account for less than 1 % of the total value of existing credit agreements (cents). -/
def creditUnionExemptionPossible (ownInsignificant : Bool) (allUnionsTotal nationalTotal : Nat) :
    Bool :=
  ownInsignificant && decide (allUnionsTotal * 100 < nationalTotal)

/-- Art. 2(7): arrears arrangements: Arts. 1, 2, 3, 7, 8, 11, 19, 20, part of 21, 23, 25, 28 to 38
    and 40 to 50 (not Art. 39). -/
def arrearsExtent (n : Nat) : Extent :=
  if n == 21 then .part
  else if [1, 2, 3, 7, 8, 11, 19, 20, 23, 25].contains n || (decide (28 ≤ n) && decide (n ≤ 38)) ||
      (decide (40 ≤ n) && decide (n ≤ 50))
    then .full else .none

/-- Art. 2(8): the Member State may disapply Arts. 8(3)(d) to (f), 10(5), 11(4) and 21(3) to
    credits below EUR 200, interest-free credits, or credits repayable within three months with
    only insignificant charges. -/
def smallCreditOption (totalAmount : Nat) (interestAndChargeFree : Bool) (repayMonths : Nat)
    (insignificantCharges : Bool) : Bool :=
  decide (totalAmount < 20000) || interestAndChargeFree ||
    (decide (repayMonths ≤ 3) && insignificantCharges)

/-- Art. 2(2)(c): above EUR 100 000 a credit that is not for residential renovation is out of
    scope. -/
theorem above_threshold_out (o : Options) (c : Credit) (h : upperThreshold < c.totalAmount)
    (hr : c.residentialRenovation = false) : inScope o c = false := by
  simp [inScope, Credit.excluded, Credit.excludedByAmount, h, hr]

/-- Art. 2(2)(c): there is no lower threshold: the amount never excludes a credit of at most
    EUR 100 000. -/
theorem no_lower_threshold (c : Credit) (h : c.totalAmount ≤ upperThreshold) :
    c.excludedByAmount = false := by
  have : ¬ upperThreshold < c.totalAmount := by omega
  simp [Credit.excludedByAmount, this]

/-- Art. 2(2)(a): a credit secured on immovable property is out of scope whatever its amount. -/
theorem secured_out (o : Options) (c : Credit) (h : c.securedOnImmovable = true) :
    inScope o c = false := by
  simp [inScope, Credit.excluded, h]

/-- Arts. 2(2)(l) and 47: an agreement concluded before 20 November 2026 is outside this
    Directive (save the transitional provisions for open-end credit). -/
theorem existing_out (o : Options) (c : Credit) (h : c.concluded.toDays < applicationDate.toDays) :
    inScope o c = false := by
  simp [inScope, Credit.excluded, existing, h]

/-- Art. 2(2)(h): buy-now-pay-later through a third party offering the credit is never excluded
    by the deferred payment exclusion. -/
theorem third_party_bnpl_not_excluded (d : DeferredPayment) (h : d.thirdPartyOffersCredit = true) :
    d.excluded = false := by
  unfold DeferredPayment.excluded
  split <;> simp [h]

/-- Art. 2(2)(h): the 14-day condition is stricter than the 50-day one: whatever is excluded
    under the stricter rule would be excluded under the general rule. -/
theorem stricter_implies_general (d : DeferredPayment) (h : d.stricter = true)
    (he : d.excluded = true) :
    (!d.thirdPartyOffersCredit && d.interestAndChargeFree && d.onlyLimitedLateCharges &&
      decide (d.daysAfterDelivery ≤ 50)) = true := by
  simp only [DeferredPayment.excluded, h, ↓reduceIte, Bool.and_eq_true, Bool.not_eq_true',
    decide_eq_true_eq] at he ⊢
  obtain ⟨⟨⟨⟨h1, _⟩, h3⟩, h4⟩, h5⟩ := he
  exact ⟨⟨⟨h1, h4⟩, h5⟩, by omega⟩

/-- Art. 2(2)(h): a 30-day interest-free deferred payment by an online retailer that is not an
    SME is in scope, while the same offer by an SME is excluded. -/
def bnplLarge : DeferredPayment :=
  { thirdPartyOffersCredit := false, daysAfterDelivery := 30, supplierIsSME := false,
    onlineDistanceSale := true }

/-- Art. 2(2)(h): counterexample: the exclusion depends on the size of the supplier. -/
theorem bnpl_size_matters :
    bnplLarge.excluded = false ∧ DeferredPayment.excluded { bnplLarge with supplierIsSME := true } = true := by
  decide

/-- Art. 2(3): non-vacuity witness: an unsecured EUR 150 000 renovation loan concluded in 2027
    is in scope. -/
theorem renovation_witness :
    inScope {}
      { totalAmount := 15000000, residentialRenovation := true, concluded := ⟨2027, 3, 1⟩ } =
      true := by decide

/-- Art. 2(4): only the listed articles apply to overrunning; the right of withdrawal (Art. 26)
    does not. -/
theorem overrunning_no_withdrawal (o : Options) (c : Credit) (h : c.form = .overrunning) :
    articleApplies o c 26 = false := by
  simp [articleApplies, h, overrunningArticles]

/-! ## Conversion into national currency (Art. 4) -/

/-- Art. 4(1): the exchange rate used is that of 19 November 2023. -/
def conversionRateDate : Date := ⟨2023, 11, 19⟩

/-- Art. 4(2): the rounding of a converted amount does not exceed EUR 10 (amounts in euro cents
    equivalent). -/
def roundingAllowed (exact rounded : Nat) : Bool :=
  decide (rounded ≤ exact + 1000) && decide (exact ≤ rounded + 1000)

/-- Art. 4(1) and 49: the conversion date is the day of entry into force. -/
theorem conversion_at_entry : conversionRateDate = entryIntoForce := by decide

/-! ## Advertising (Art. 8) -/

/-- Art. 8(3): the items of standard information in advertising. -/
inductive AdItem where
  /-- (a) borrowing rate and charges included in the total cost. -/
  | borrowingRate
  /-- (b) total amount of credit. -/
  | totalAmount
  /-- (c) annual percentage rate of charge. -/
  | apr
  /-- (d) duration, where applicable. -/
  | duration
  /-- (e) cash price and advance payment, for deferred payment for specific goods or services. -/
  | cashPrice
  /-- (f) total amount payable and instalments, where applicable. -/
  | totalPayable
  deriving DecidableEq, Repr

/-- Art. 8: an advertisement concerning credit agreements. -/
structure Advert where
  /-- Art. 8(1): the warning "Caution! Borrowing money costs money" or equivalent is shown. -/
  warning : Bool
  /-- Art. 8(2): the advert indicates an interest rate or a figure on the cost of credit. -/
  showsCostFigure : Bool
  /-- Art. 8(3)(d): a duration applies. -/
  hasDuration : Bool := true
  /-- Art. 8(3)(e): deferred payment for specific goods or services. -/
  deferredForGoods : Bool := false
  /-- Art. 8(3)(f): a total amount payable and instalments apply. -/
  hasInstalments : Bool := true
  /-- Art. 8(3), second subparagraph: the medium can display information visually. -/
  visual : Bool := true
  /-- The items actually given, by means of a representative example (Art. 8(4)). -/
  items : List AdItem
  deriving Repr

/-- Art. 8(3): the items required in an advertisement that shows a cost figure. -/
def Advert.required (a : Advert) : List AdItem :=
  [.borrowingRate, .totalAmount, .apr] ++ (if a.hasDuration then [.duration] else []) ++
    (if a.deferredForGoods && a.visual then [.cashPrice] else []) ++
    (if a.hasInstalments && a.visual then [.totalPayable] else [])

/-- Art. 8(1) to (4): the advertisement complies. -/
def Advert.compliant (a : Advert) : Bool :=
  a.warning && (!a.showsCostFigure || a.required.all a.items.contains)

/-- Art. 8(1): no advertisement complies without the warning, even one with no figures. -/
theorem no_warning_not_compliant (a : Advert) (h : a.warning = false) : a.compliant = false := by
  simp [Advert.compliant, h]

/-- Art. 8(3)(c): an advertisement showing a cost figure must show the APR. -/
theorem figure_requires_apr (a : Advert) (h : a.compliant = true) (hf : a.showsCostFigure = true) :
    AdItem.apr ∈ a.items := by
  simp only [Advert.compliant, hf, Bool.not_true, Bool.false_or, Bool.and_eq_true,
    List.all_eq_true] at h
  have := h.2 .apr (by simp [Advert.required])
  simpa using this

/-! ## Pre-contractual information (Art. 10) -/

/-- Art. 10(3)(a) to (l): the key elements of the first part of the SECCI. -/
inductive KeyInfo where
  /-- (a) identity of the creditor and credit intermediary. -/
  | identity
  /-- (b) total amount of credit. -/
  | totalAmount
  /-- (c) duration. -/
  | duration
  /-- (d) borrowing rate or rates. -/
  | borrowingRate
  /-- (e) APR and total amount payable. -/
  | aprAndTotalPayable
  /-- (f) goods or services and cash price (deferred payment and linked credit only). -/
  | goodsAndCashPrice
  /-- (g) costs of late payment. -/
  | latePaymentCosts
  /-- (h) amount, number and frequency of payments. -/
  | payments
  /-- (i) warning on missing or late payments. -/
  | missedPaymentWarning
  /-- (j) right of withdrawal and its period. -/
  | withdrawal
  /-- (k) right of early repayment and compensation. -/
  | earlyRepayment
  /-- (l) address, telephone number and email address. -/
  | contact
  deriving DecidableEq, Repr

/-- Art. 10(3): all twelve key elements, in order. -/
def KeyInfo.all : List KeyInfo :=
  [.identity, .totalAmount, .duration, .borrowingRate, .aprAndTotalPayable, .goodsAndCashPrice,
    .latePaymentCosts, .payments, .missedPaymentWarning, .withdrawal, .earlyRepayment, .contact]

/-- Art. 10(4): points (a) to (g) go on the first page when two pages are used. -/
def KeyInfo.firstPage : KeyInfo → Bool
  | .identity | .totalAmount | .duration | .borrowingRate | .aprAndTotalPayable
  | .goodsAndCashPrice | .latePaymentCosts => true
  | _ => false

/-- Art. 10(3)(f): the key elements required, point (f) only for deferred payment for specific
    goods or services and linked credit agreements. -/
def KeyInfo.required (goodsOrLinked : Bool) : List KeyInfo :=
  KeyInfo.all.filter (fun k => k != .goodsAndCashPrice || goodsOrLinked)

/-- Art. 10(3) and (4): the first part of the SECCI, on one or two pages. -/
structure FirstPart where
  /-- Elements on the first page. -/
  page1 : List KeyInfo
  /-- Elements on the second page (empty if one page). -/
  page2 : List KeyInfo
  deriving Repr

/-- Art. 10(3) and (4): the layout is valid: every required element appears; on one page if
    they can be displayed prominently on one page; otherwise points (a) to (g) on the first. -/
def FirstPart.valid (fitsOnOnePage goodsOrLinked : Bool) (f : FirstPart) : Bool :=
  (KeyInfo.required goodsOrLinked).all (fun k => f.page1.contains k || f.page2.contains k) &&
    (if fitsOnOnePage then f.page2.isEmpty
     else (KeyInfo.required goodsOrLinked).all (fun k => !k.firstPage || f.page1.contains k))

/-- Art. 10(5)(a) to (q): the elements shown after the key elements. -/
inductive FurtherInfo where
  | typeOfCredit | drawdownConditions | rateConditions | drawdownWarning | accountCharges
  | representativeExample | notaryCosts | ancillaryService | sureties | compensationMethod
  | databaseResult | draftCopyRight | personalisedPrice | bindingPeriod | adr
  | nonComplianceWarning | repaymentSchedule
  deriving DecidableEq, Repr

/-- Art. 10(5): the seventeen further elements, points (a) to (q). -/
def FurtherInfo.all : List FurtherInfo :=
  [.typeOfCredit, .drawdownConditions, .rateConditions, .drawdownWarning, .accountCharges,
    .representativeExample, .notaryCosts, .ancillaryService, .sureties, .compensationMethod,
    .databaseResult, .draftCopyRight, .personalisedPrice, .bindingPeriod, .adr,
    .nonComplianceWarning, .repaymentSchedule]

/-- Art. 10(3) and (5): twelve key elements and seventeen further elements. -/
theorem secci_counts : KeyInfo.all.length = 12 ∧ FurtherInfo.all.length = 17 := by decide

/-- Art. 10(1), second subparagraph: a reminder of the right of withdrawal is due when the
    information was provided less than one day (24 hours) before the consumer was bound. -/
def reminderRequired (hoursBeforeBound : Nat) : Bool := decide (hoursBeforeBound < 24)

/-- Art. 10(1), second subparagraph: the reminder is sent between one and seven days after the
    conclusion (or the binding offer). -/
def reminderInTime (concluded sent : Date) : Bool :=
  decide (concluded.toDays + 1 ≤ sent.toDays) && decide (sent.toDays ≤ concluded.toDays + 7)

/-- Art. 10(8): the creditor must supply a free draft agreement on request if willing to
    conclude. -/
def draftCopyDue (requested willingToConclude : Bool) : Bool := requested && willingToConclude

/-- Art. 10(4): a one-page layout with every element is valid even if two pages are allowed. -/
theorem onePage_valid (g : Bool) :
    FirstPart.valid false g ⟨KeyInfo.all, []⟩ = true := by
  cases g <;> decide

/-- Art. 10(4): counterexample: on two pages, the APR may not be moved to the second page. -/
theorem apr_on_second_page_invalid :
    FirstPart.valid false true
      ⟨KeyInfo.all.filter (· != .aprAndTotalPayable), [.aprAndTotalPayable]⟩ = false := by decide

/-! ## Unsolicited credit and creditworthiness (Arts. 17, 18, 35) -/

/-- Art. 17: credit may be granted only on prior request and with explicit agreement. -/
def grantingAllowed (priorRequest explicitAgreement : Bool) : Bool :=
  priorRequest && explicitAgreement

/-- Art. 18: the creditworthiness assessment. -/
structure Assessment where
  /-- Art. 18(1): thorough, in the interest of the consumer. -/
  thorough : Bool
  /-- Art. 18(3): information appropriately verified. -/
  verified : Bool
  /-- Art. 18(3): special categories of data (Art. 9(1) GDPR) are used. -/
  usesSpecialCategoryData : Bool := false
  /-- Art. 18(3): social networks are used as an external source. -/
  usesSocialNetworks : Bool := false
  /-- Art. 18(11): the assessment is based exclusively on the credit history. -/
  onlyCreditHistory : Bool := false
  /-- Art. 18(6): the obligations are likely to be met as required. -/
  likelyToMeetObligations : Bool
  /-- Art. 18(8): automated processing of personal data is used. -/
  automated : Bool := false
  deriving Repr, DecidableEq

/-- Art. 18(1), (3) and (11): the assessment rests on a permitted basis. -/
def Assessment.permitted (a : Assessment) : Bool :=
  a.thorough && a.verified && !a.usesSpecialCategoryData && !a.usesSocialNetworks &&
    !a.onlyCreditHistory

/-- Art. 18(6): the creditor makes the credit available only on a positive, permitted
    assessment. -/
def Assessment.mayGrant (a : Assessment) : Bool := a.permitted && a.likelyToMeetObligations

/-- Art. 18(7): the creditor may cancel or modify the agreement to the consumer's detriment for an
    incorrect assessment only if the consumer knowingly withheld or falsified information. -/
def mayCancelForIncorrectAssessment (consumerWithheldOrFalsified : Bool) : Bool :=
  consumerWithheldOrFalsified

/-- Art. 18(8): the rights forming human intervention. -/
inductive HumanRight where
  /-- (a) explanation of the assessment and of the logic of the automated processing. -/
  | explanation
  /-- (b) expressing one's own point of view. -/
  | pointOfView
  /-- (c) review of the assessment and of the decision. -/
  | review
  deriving DecidableEq, Repr

/-- Art. 18(8): the human intervention rights available. -/
def humanRights (automated : Bool) : List HumanRight :=
  if automated then [.explanation, .pointOfView, .review] else []

/-- Art. 18(9): what the consumer is told on rejection. -/
inductive RejectionNotice where
  /-- The rejection, without delay. -/
  | rejection
  /-- Referral to debt advisory services, where relevant. -/
  | debtAdvice
  /-- The use of automated processing, the right to human assessment and how to contest. -/
  | automatedAndContest
  deriving DecidableEq, Repr

/-- Art. 18(9): the notices due on rejection. -/
def rejectionNotices (debtAdviceRelevant automated : Bool) : List RejectionNotice :=
  [.rejection] ++ (if debtAdviceRelevant then [.debtAdvice] else []) ++
    (if automated then [.automatedAndContest] else [])

/-- Art. 18(1) and (10) with Art. 35(1), second subparagraph: an assessment is required before
    conclusion, before a significant increase of the total amount of credit, but not for a
    forbearance modification that does not significantly increase the total amount payable. -/
inductive Occasion where
  /-- Before concluding the agreement (Art. 18(1)). -/
  | conclusion
  /-- Agreed increase of the total amount of credit; `significant` per Art. 18(10). -/
  | increase (significant : Bool)
  /-- Forbearance modification of terms (Art. 35(1)(b)); `significantIncrease` of the total
      amount payable. -/
  | forbearance (significantIncrease : Bool)
  deriving DecidableEq, Repr

/-- Arts. 18(1), 18(10) and 35(1): an assessment is required on this occasion. -/
def assessmentRequired : Occasion → Bool
  | .conclusion => true
  | .increase s => s
  | .forbearance s => s

/-- Art. 18(3): social networks as a source make the credit unavailable on that assessment. -/
theorem socialNetworks_no_grant (a : Assessment) (h : a.usesSocialNetworks = true) :
    a.mayGrant = false := by
  simp [Assessment.mayGrant, Assessment.permitted, h]

/-- Art. 18(6): a grant implies the obligations are likely to be met. -/
theorem grant_implies_likely (a : Assessment) (h : a.mayGrant = true) :
    a.likelyToMeetObligations = true := by
  simp only [Assessment.mayGrant, Bool.and_eq_true] at h
  exact h.2

/-- Art. 18(8): an automated assessment brings all three rights. -/
theorem automated_three_rights : (humanRights true).length = 3 := by decide

/-! ## Overdraft facilities, overrunning and open-end credit (Arts. 24, 25, 28) -/

/-- Arts. 24(3) and 25(4): a reduction or cancellation notified on `notified` may take effect at
    the earliest 30 days later (day number). -/
def earliestReductionEffect (notified : Date) : Nat := notified.toDays + 30

/-- Arts. 24(4) and 25(5): the amount drawn beyond the reduced limit may be repaid in 12 equal
    monthly instalments. -/
def reductionInstalments : Nat := 12

/-- Art. 28(1): the consumer's notice period (months) is valid if at most one month. -/
def consumerNoticeValid (months : Nat) : Bool := decide (months ≤ 1)

/-- Art. 28(1): the creditor's notice period (months) is valid if at least two months. -/
def creditorNoticeValid (months : Nat) : Bool := decide (2 ≤ months)

/-- Art. 28(1): no single notice period is valid for both parties. -/
theorem notice_asymmetry (m : Nat) : !(consumerNoticeValid m && creditorNoticeValid m) := by
  simp only [consumerNoticeValid, creditorNoticeValid]
  by_cases h : m ≤ 1
  · have : ¬ 2 ≤ m := by omega
    simp [this]
  · simp [h]

/-! ## Right of withdrawal (Art. 26) -/

/-- Art. 26: facts of a withdrawal. -/
structure Withdrawal where
  /-- Day of conclusion of the credit agreement. -/
  concluded : Date
  /-- Day on which the consumer received the contractual terms and information of Arts. 20
      and 21, if at all. -/
  termsReceived : Option Date
  /-- The consumer was informed of the right of withdrawal under Art. 21(1)(p). -/
  informedOfRight : Bool := true
  /-- Art. 26(3): for a linked credit to buy a good, the days of a full-refund return policy
      (0 if none). -/
  returnPolicyDays : Nat := 0
  deriving Repr, DecidableEq

/-- Art. 26(1) and (3): the length of the period, 14 days or the longer return policy. -/
def Withdrawal.days (w : Withdrawal) : Nat := max 14 w.returnPolicyDays

/-- Art. 26(1)(a) and (b): the later of conclusion and receipt of the information. -/
def Withdrawal.start (w : Withdrawal) (r : Date) : Date :=
  if w.concluded.toDays ≤ r.toDays then r else w.concluded

/-- Art. 26(2): 12 months and 14 days after conclusion (day number). -/
def Withdrawal.cap (hol : List Date) (w : Withdrawal) : Nat :=
  periodEnd hol (w.concluded.addMonths 12) (.days 14)

/-- Art. 26(1) and (2): the last day of the withdrawal period; `none` if it never expires (the
    information was not received and the consumer was not informed of the right). -/
def Withdrawal.deadline (hol : List Date) (w : Withdrawal) : Option Nat :=
  match w.termsReceived with
  | some r =>
      if w.informedOfRight && decide (w.cap hol < r.toDays) then some (w.cap hol)
      else some (periodEnd hol (w.start r) (.days w.days))
  | none => if w.informedOfRight then some (w.cap hol) else none

/-- Art. 26(1), third subparagraph: the notification dispatched on `dispatched` is in time. -/
def Withdrawal.inTime (hol : List Date) (w : Withdrawal) (dispatched : Date) : Bool :=
  match w.deadline hol with
  | some d => decide (dispatched.toDays ≤ d)
  | none => true

/-- Art. 26(5)(b): last day for repaying the capital and interest after dispatch. -/
def repaymentDeadline (hol : List Date) (dispatched : Date) : Nat :=
  periodEnd hol dispatched (.days 30)

/-- Art. 26(5)(b): interest at the agreed borrowing rate (basis points) on the capital for the
    days between drawdown and repayment (actual/365, rounded down). -/
def withdrawalInterest (capital rateBp days : Nat) : Nat := capital * rateBp * days / 3650000

/-- Art. 26(5), second subparagraph: what the creditor may claim on withdrawal: capital,
    interest, and non-refundable charges paid to a public administrative body, nothing else. -/
def withdrawalClaim (capital interest publicCharges : Nat) : Nat :=
  capital + interest + publicCharges

/-- Art. 26(1): with the information received in time, the period is at least 14 days from the
    later of conclusion and receipt. -/
theorem withdrawal_at_least_14 (hol : List Date) (w : Withdrawal) (r : Date)
    (h : w.termsReceived = some r) (hc : r.toDays ≤ w.cap hol) :
    ∃ d, w.deadline hol = some d ∧ (w.start r).toDays + 14 ≤ d := by
  have hn : ¬ w.cap hol < r.toDays := by omega
  refine ⟨periodEnd hol (w.start r) (.days w.days), by simp [Withdrawal.deadline, h, hn], ?_⟩
  have h1 := days_le_periodEnd hol (w.start r) w.days
  have h2 : 14 ≤ w.days := Nat.le_max_left _ _
  omega

/-- Art. 26(2), second sentence: without the information and without being informed of the right,
    the period never expires. -/
theorem uninformed_no_expiry (hol : List Date) (w : Withdrawal) (h : w.termsReceived = none)
    (hi : w.informedOfRight = false) (d : Date) : w.inTime hol d = true := by
  simp [Withdrawal.inTime, Withdrawal.deadline, h, hi]

/-- Art. 26(3): a longer return policy never shortens the period. -/
theorem returnPolicy_mono (w : Withdrawal) (n : Nat) (h : w.returnPolicyDays ≤ n) :
    w.days ≤ Withdrawal.days { w with returnPolicyDays := n } := by
  simp only [Withdrawal.days]
  omega

/-- Art. 26(1) and (5)(b): the repayment deadline is at least 30 days after dispatch. -/
theorem repayment_after_dispatch (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ repaymentDeadline hol d := days_le_periodEnd hol d 30

/-! ## Early repayment (Art. 29) -/

/-- Art. 29: facts of an early repayment. -/
structure EarlyRepayment where
  /-- Amount of credit subject to early repayment, in cents. -/
  amount : Nat
  /-- Total repaid early in the 12 months up to and including this repayment (Art. 29(4)(a)). -/
  repaidInTwelveMonths : Nat
  /-- Day of the early repayment. -/
  repaidOn : Date
  /-- Agreed date of termination of the credit agreement. -/
  agreedEnd : Date
  /-- Art. 29(2) and (3)(c): the repayment falls within a fixed borrowing rate period. -/
  fixedRatePeriod : Bool
  /-- Art. 29(3)(a): made under a credit repayment insurance. -/
  insuranceRepayment : Bool := false
  /-- Art. 29(3)(b): the credit is an overdraft facility. -/
  overdraftFacility : Bool := false
  /-- Art. 29(2): fair, objectively justified costs directly linked to the early repayment. -/
  justifiedCosts : Nat
  /-- Art. 29(4)(b): the loss actually suffered (rate difference and administrative costs). -/
  actualLoss : Nat
  /-- Art. 29(5): interest the consumer would have paid until the agreed end. -/
  interestForegone : Nat
  deriving Repr, DecidableEq

/-- Art. 29(4): options of the Member State. -/
structure RepaymentOptions where
  /-- Art. 29(4)(a): compensation only above this amount (cents) repaid within 12 months. -/
  threshold : Option Nat := none
  /-- Art. 29(4)(b): higher compensation on proof of a higher loss. -/
  higherCompensation : Bool := false
  deriving Repr, DecidableEq

/-- Art. 29(4)(a): the threshold may not exceed EUR 10 000 within 12 months. -/
def RepaymentOptions.valid (o : RepaymentOptions) : Bool :=
  match o.threshold with
  | some t => decide (t ≤ 1000000)
  | none => true

/-- Art. 29(2): the period between early repayment and agreed end exceeds one year. -/
def EarlyRepayment.moreThanOneYear (e : EarlyRepayment) : Bool :=
  decide ((e.repaidOn.addMonths 12).toDays < e.agreedEnd.toDays)

/-- Art. 29(2): the cap in basis points: 1 % beyond one year, 0.5 % otherwise. -/
def EarlyRepayment.capBp (e : EarlyRepayment) : Nat := if e.moreThanOneYear then 100 else 50

/-- Art. 29(2) to (4)(a): the creditor is entitled to compensation at all. -/
def entitled (o : RepaymentOptions) (e : EarlyRepayment) : Bool :=
  e.fixedRatePeriod && !e.insuranceRepayment && !e.overdraftFacility &&
    match o.threshold with
    | some t => decide (t < e.repaidInTwelveMonths)
    | none => true

/-- Art. 29(2), (4)(b) and (5): the maximum compensation in cents. -/
def maxCompensation (o : RepaymentOptions) (e : EarlyRepayment) : Nat :=
  if entitled o e then
    if o.higherCompensation then min e.actualLoss e.interestForegone
    else min (min e.justifiedCosts (e.amount * e.capBp / 10000)) e.interestForegone
  else 0

/-- Art. 29(5): the compensation never exceeds the interest the consumer would have paid. -/
theorem comp_le_interest (o : RepaymentOptions) (e : EarlyRepayment) :
    maxCompensation o e ≤ e.interestForegone := by
  unfold maxCompensation
  split
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- Art. 29(2): without the option of Art. 29(4)(b), compensation is at most 1 % of the amount
    repaid. -/
theorem comp_le_one_percent (o : RepaymentOptions) (e : EarlyRepayment)
    (h : o.higherCompensation = false) : maxCompensation o e ≤ e.amount * 100 / 10000 := by
  have hr : e.capBp ≤ 100 := by unfold EarlyRepayment.capBp; split <;> omega
  have h2 : e.amount * e.capBp / 10000 ≤ e.amount * 100 / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ hr)
  unfold maxCompensation
  split
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    exact Nat.le_trans (Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)) h2
  · exact Nat.zero_le _

/-- Art. 29(2): within the last year, compensation is at most 0.5 % of the amount repaid. -/
theorem comp_le_half_percent (o : RepaymentOptions) (e : EarlyRepayment)
    (h : o.higherCompensation = false) (hy : e.moreThanOneYear = false) :
    maxCompensation o e ≤ e.amount * 50 / 10000 := by
  have hr : e.capBp = 50 := by simp [EarlyRepayment.capBp, hy]
  unfold maxCompensation
  split
  · simp only [h, Bool.false_eq_true, ↓reduceIte, hr]
    exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

/-- Art. 29(3)(b) and (c): no compensation for an overdraft facility or outside a fixed-rate
    period. -/
theorem no_comp_overdraft_or_variable (o : RepaymentOptions) (e : EarlyRepayment)
    (h : e.overdraftFacility = true ∨ e.fixedRatePeriod = false) : maxCompensation o e = 0 := by
  have : entitled o e = false := by
    rcases h with h | h <;> simp [entitled, h]
  simp [maxCompensation, this]

/-- Art. 29(4)(a): below a valid national threshold, no compensation is due. -/
theorem below_threshold_no_comp (e : EarlyRepayment) (t : Nat) (h : e.repaidInTwelveMonths ≤ t) :
    maxCompensation { threshold := some t } e = 0 := by
  have : ¬ t < e.repaidInTwelveMonths := by omega
  simp [maxCompensation, entitled, this]

/-! ## Annual percentage rate of charge (Arts. 3(5), 30, Annex III) -/

/-- Art. 3(5) and 30(2): the kinds of cost. -/
inductive CostKind where
  /-- Interest. -/
  | interest
  /-- Commissions, fees and other charges known to the creditor. -/
  | commission
  /-- Taxes. -/
  | tax
  /-- Notarial costs (Art. 3(5): excluded). -/
  | notarial
  /-- Ancillary service; `compulsory` if required to obtain the credit or the marketed terms. -/
  | ancillary (compulsory : Bool)
  /-- Charges for non-compliance with the agreement (Art. 30(2): excluded). -/
  | defaultCharge
  /-- Charges payable whether the purchase is made in cash or on credit (Art. 30(2): excluded). -/
  | cashOrCredit
  /-- Account and payment means costs; `optionalAndSeparate` if the account is optional and its
      costs are clearly and separately identified (Art. 30(2), second subparagraph). -/
  | account (optionalAndSeparate : Bool)
  /-- A cost not known to the creditor (Art. 3(5)). -/
  | unknownToCreditor
  deriving DecidableEq, Repr

/-- Art. 3(5) and 30(2): the cost enters the total cost of credit used for the APR. -/
def CostKind.inAPR : CostKind → Bool
  | .interest | .commission | .tax => true
  | .ancillary c => c
  | .account o => !o
  | .notarial | .defaultCharge | .cashOrCredit | .unknownToCreditor => false

/-- Art. 3(5): a cost item in cents. -/
structure Cost where
  /-- Kind of the cost. -/
  kind : CostKind
  /-- Amount in cents. -/
  amount : Nat
  deriving Repr, DecidableEq

/-- Art. 3(5) and 30(2): the total cost of the credit to the consumer. -/
def totalCost : List Cost → Nat
  | [] => 0
  | c :: cs => (if c.kind.inAPR then c.amount else 0) + totalCost cs

/-- Art. 3(6): total amount payable, the total amount of credit plus the total cost. -/
def totalPayable (totalAmount : Nat) (cs : List Cost) : Nat := totalAmount + totalCost cs

/-- Art. 3(5): adding a notarial cost does not change the total cost. -/
theorem notarial_excluded (x : Nat) (cs : List Cost) :
    totalCost (⟨.notarial, x⟩ :: cs) = totalCost cs := by simp [totalCost, CostKind.inAPR]

/-- Art. 3(5): a compulsory insurance premium is included; an optional one is not. -/
theorem compulsory_insurance_counts (x : Nat) (cs : List Cost) :
    totalCost (⟨.ancillary true, x⟩ :: cs) = x + totalCost cs ∧
      totalCost (⟨.ancillary false, x⟩ :: cs) = totalCost cs := by
  simp [totalCost, CostKind.inAPR]

/-- Art. 30(1) and Annex III, Part I: the APR in tenths of a percent for a schedule of
    drawdowns and repayments, solved by the Annex I model of Directive 2014/17 (same basic
    equation and remarks). -/
def apr (s : MortgageCredit.Schedule) : Option Nat := MortgageCredit.aprcOf s

/-- Art. 30(1) and Annex III, Part I: the equation holds at the per-period factor `num / den`. -/
def equationHolds (s : MortgageCredit.Schedule) (num den : Nat) : Bool :=
  MortgageCredit.satisfies s num den

/-- Annex III, Part II (a): with freedom of drawdown, the total amount is drawn immediately and
    in full. -/
def freeDrawdown (totalAmount : Nat) : List MortgageCredit.Flow := [⟨0, totalAmount⟩]

/-- Annex III, Part II (d): an overdraft of unknown duration is assumed to last three months. -/
def overdraftMonths (known : Option Nat) : Nat := known.getD 3

/-- Annex III, Part II (e)(i): an open-end credit other than an overdraft is assumed to run for
    one year (months). -/
def openEndMonths : Nat := 12

/-- Annex III, Part II (h): a ceiling not yet agreed is assumed to be EUR 1 500 (cents). -/
def assumedCeiling (agreed : Option Nat) : Nat := agreed.getD 150000

/-- Annex III, Part II (i): offers for a limited period or amount: the highest rate applies for
    the whole duration (reuses Directive 2014/17's model). -/
def assumedRate (rates : List Nat) : Nat := MortgageCredit.highestRate rates

/-- Annex III, Part II (j): after the fixed period the rate is the one resulting from the agreed
    indicator at the time of calculation (indicator plus margin, basis points). -/
def rateAfterFixed (indicatorNow margin : Nat) : Nat := indicatorNow + margin

/-- Annex III, Part II (j), compared with Annex I, Part II (e), of Directive 2014/17:
    counterexample: the consumer credit assumption does not floor the rate at the fixed rate,
    so it can be lower than the mortgage credit one. -/
theorem rateAfterFixed_differs_from_mcd :
    rateAfterFixed 200 100 < MortgageCredit.rateAfterFixedPeriod 300 500 := by decide

/-- Annex III, Part II (h): an agreed ceiling is used as such. -/
theorem assumedCeiling_agreed (x : Nat) : assumedCeiling (some x) = x := rfl

/-- Annex III, Part I: a one-year loan of EUR 1 000 repaid with EUR 1 100 after 12 months has an
    APR of exactly 10 %. -/
theorem apr_example_ten_percent :
    equationHolds
      { perYear := 1, drawdowns := freeDrawdown 100000, payments := [⟨1, 110000⟩] }
      11000 10000 = true := by decide

/-! ## Measures to limit costs (Art. 31) -/

/-- Art. 31(1) and (2): national measures against excessive borrowing rates, APRs or total
    costs; the Directive leaves the form and the figures to the Member States. -/
structure NationalMeasures where
  /-- APR cap in basis points, if any. -/
  aprCapBp : Option Nat := none
  /-- Borrowing rate cap in basis points, if any. -/
  rateCapBp : Option Nat := none
  /-- Cap on the total cost as basis points of the total amount of credit, if any. -/
  totalCostCapBp : Option Nat := none
  /-- Another measure effectively preventing abuse (Art. 31(1), "such as caps"). -/
  otherMeasure : Bool := false
  deriving Repr, DecidableEq

/-- Art. 31(1): the Member State has introduced a measure. -/
def NationalMeasures.introduced (m : NationalMeasures) : Bool :=
  m.aprCapBp.isSome || m.rateCapBp.isSome || m.totalCostCapBp.isSome || m.otherMeasure

/-- Helper for Art. 31(1): a value is within an optional cap. -/
def withinCap (cap : Option Nat) (x : Nat) : Bool :=
  match cap with
  | some c => decide (x ≤ c)
  | none => true

/-- Art. 31(1): the credit respects the national caps. -/
def NationalMeasures.respects (m : NationalMeasures) (aprBp rateBp totalCost totalAmount : Nat) :
    Bool :=
  withinCap m.aprCapBp aprBp && withinCap m.rateCapBp rateBp &&
    withinCap (m.totalCostCapBp.map (fun c => c * totalAmount / 10000)) totalCost

/-- Art. 31(1): a lower APR still respects the caps. -/
theorem respects_antitone (m : NationalMeasures) {a b : Nat} (r tc ta : Nat) (hab : a ≤ b)
    (h : m.respects b r tc ta = true) : m.respects a r tc ta = true := by
  unfold NationalMeasures.respects withinCap at *
  cases hc : m.aprCapBp with
  | none => simp_all
  | some c =>
    simp only [hc, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨⟨by omega, h.1.2⟩, h.2⟩

/-- Art. 31(1): non-vacuity witness: an APR cap of 20 % rejects an
    APR of 25 % and accepts one of 12 %. -/
theorem cap_witness :
    ({ aprCapBp := some 2000 } : NationalMeasures).respects 2500 2000 0 100000 = false ∧
      ({ aprCapBp := some 2000 } : NationalMeasures).respects 1200 1000 0 100000 = true := by
  decide

end EuLaw.Consumer.ConsumerCredit
