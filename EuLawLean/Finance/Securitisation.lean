import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Banking.Prudential

/-!
# Securitisation Regulation (EU) 2017/2402 (partial)

Regulation (EU) 2017/2402 of the European Parliament and of the Council of 12 December 2017
laying down a general framework for securitisation and creating a specific framework for simple,
transparent and standardised securitisation, OJ L 347, 28.12.2017, p. 35,
ELI http://data.europa.eu/eli/reg/2017/2402/oj.

## Version used

Consolidated version 02017R2402-20210409 (CELLAR), which incorporates Regulation (EU) 2021/557
(the "capital markets recovery package": STS on-balance-sheet securitisations, Arts. 26a to 26e
and 43a; NPE securitisations, Arts. 2(24), 2(25), 2(31), 6(1) fourth subparagraph and 6(3a);
Art. 4(aa) and the investor notification for Annex II jurisdictions). CELLAR records no
amending act later than 2021/557, so the text consolidated on 9 April 2021 is taken as the text
applicable on 11 December 2026. Pending proposals were not checked against their text; none is
modelled.

## Checked figures and rules

* Art. 1: subject matter; the Regulation applies to institutional investors, originators,
  sponsors, original lenders and SSPEs.
* Art. 2(1): a securitisation tranches the credit risk of an exposure or pool, (a) payments
  depend on the performance of the exposures, (b) subordination of tranches determines the
  distribution of losses, (c) no exposure with all the characteristics of Art. 147(8) CRR
  (specialised lending). Art. 2(4): resecuritisation if at least one underlying exposure is a
  securitisation position. Art. 2(9) and (10): traditional and synthetic. Art. 2(12):
  institutional investors (a) to (g). Art. 2(18): first loss tranche, the most subordinated.
  Art. 2(25): NPE securitisation, NPEs at least 90 % of the pool's nominal value. Art. 2(31):
  non-refundable purchase price discount.
* Art. 3(1): sale to a retail client only after a suitability test, the seller satisfied of
  suitability and a report to the client; Art. 3(2): portfolio not above EUR 500 000: at most
  10 % of the portfolio in securitisation positions in aggregate, initial minimum amount
  EUR 10 000; Art. 3(4): cash deposits count, collateralised instruments do not.
* Art. 4: no SSPE in a third country on the AML high-risk list, on Annex I of the EU tax list, or
  without an Art. 26 OECD tax information agreement with a Member State; SSPE established after
  9 April 2021 in an Annex II jurisdiction: the investor notifies its tax authority.
* Art. 5(1): before holding a position an institutional investor (other than the originator,
  sponsor or original lender) verifies (a) and (b) credit granting where the originator is not
  a Union institution, (c) and (d) retention of at least 5 % under Art. 6 and its disclosure,
  (e) Art. 7 information, (f) NPE selection and pricing; Art. 5(3)(c): compliance of an STS
  securitisation with the STS criteria; Art. 5(5): sanction on the managing party when
  instructed.
* Art. 6(1): material net economic interest of not less than 5 %, ongoing, measured at
  origination; the originator retains if no agreement; no multiple application, no split
  among retainer types, no hedging; a sole-purpose entity is not an originator; servicer may
  retain in traditional NPE securitisations. Art. 6(2): adverse selection measured over the
  life of the transaction, at most 4 years. Art. 6(3): the five options (a) vertical slice of
  each tranche, (b) originator's interest in revolving securitisations, (c) random selection,
  at least 100 potentially securitised exposures, (d) first loss tranche topped up with
  tranches of the same or more severe risk profile not maturing earlier, (e) first loss
  exposure of every exposure; all at least 5 %. Art. 6(3a): NPE with a non-refundable purchase
  price discount: 5 % of the net value of the NPEs plus the nominal value of performing
  exposures. Art. 6(4): consolidated basis. Art. 6(5): exemption for exposures on or fully
  guaranteed by central governments, central banks, Member State regional and local
  authorities and PSEs, institutions with a risk weight of 50 % or less, national promotional
  banks, Art. 117 CRR MDBs. Art. 6(6): index transactions.
* Art. 7(1): quarterly (ABCP: monthly) loan-level information and investor reports, at the
  latest one month after the interest payment date; Art. 7(2)(e): website records kept for at
  least five years after maturity.
* Art. 8(1): ban on resecuritisation, except securities issued before 1 January 2019 and
  legitimate purposes under Art. 8(3) (winding-up, going concern, NPE investor interests) with
  the permission of the competent authority (Art. 8(2), consultation of at most 60 days);
  Art. 8(4): a fully supported ABCP programme is not a resecuritisation if no transaction is
  and there is no second layer of tranching.
* Art. 9(1): same credit-granting criteria as for non-securitised exposures; NPE purchased:
  sound selection and pricing; Art. 9(2): no self-certified residential loans; Art. 9(3) and
  (4): verification of the original lender by a purchasing originator.
* Art. 18: the STS designation requires compliance with Section 1, 2 or 2a, notification to
  ESMA, inclusion in the ESMA list, and originator, sponsor and SSPE established in the Union.
* Art. 19: non-ABCP traditional securitisations meeting Arts. 20 to 22 are STS.
* Art. 20: true sale without severe clawback (1) to (4); perfection triggers (5); eligibility
  criteria without active portfolio management (7); homogeneity, no transferable securities
  other than unlisted corporate bonds (8); no securitisation positions (9); underwriting (10);
  no defaulted or credit-impaired debtors (11): insolvency within three years, restructuring
  within three years unless at least one year old, without new arrears and disclosed; at
  least one payment made (12); repayment not predominantly from asset sales (13).
* Art. 21: retention (1); hedging only derivatives (2); market rates (3); after enforcement no
  cash trapping, sequential amortisation, no automatic liquidation (4); non-sequential
  structures revert on triggers (5); revolving triggers (a) to (d) (6); servicer (8).
* Art. 22: historical data of at least five years (1); external verification (2); liability
  cash flow model (3); environmental information for residential and auto loans (4); final
  documentation at the latest 15 days after closing (5).
* Art. 23: STS ABCP transactions (Art. 24) and programmes (Arts. 25 and 26).
* Art. 24(15): weighted average life at most one year and residual maturity at most three
  years, auto loans, auto leases and equipment leases three and a half and six years; no
  mortgage loans; Art. 24(14): historical data of five years, three for trade receivables and
  other short-term receivables; Art. 24(19): revolving triggers (a) and (b).
* Art. 25: sponsor a supervised credit institution, liquidity facility provider covering all
  liquidity, credit and dilution risks, solvency demonstrated, own due diligence; Art. 25(5):
  retention by the seller or the sponsor.
* Art. 26(1): at most 5 % of the aggregate exposures temporarily non-compliant with
  Art. 24(9) to (11); Art. 26(2): weighted average life of the programme at most two years;
  (3) fully supported; (4) no resecuritisation and no second layer of tranching; (5) no
  discretionary maturity clauses.
* Art. 26a: synthetic securitisations meeting Arts. 26b to 26e are STS on-balance-sheet.
* Art. 26b: originator authorised in the Union (1), core business (2), on balance sheet at
  closing (3), no further hedging (4), Art. 249 CRR (5), representations (6), no active
  portfolio management (7), homogeneity (8), no securitisation positions (9), no third-party
  underwriting (10), credit-impaired debtors (11), one payment (12).
* Art. 26c: retention by the originator or original lender (1); losses allocated from the
  most junior tranche, sequential amortisation or performance triggers (a) cumulative
  defaults or losses, (b) one backward-looking, (c) one forward-looking (5); revolving
  triggers (6); reference register (9).
* Art. 26d: five years of data (1), external verification before closing (2), cash flow model
  (3), final documentation within 15 days of closing (5).
* Art. 26e: interim payment at the latest six months after the credit event, at least the
  higher of the impairment and the IRB expected loss (2); extension period at most two years,
  premiums contingent on the performing amount, no guaranteed or upfront premiums or rebates,
  upfront allowed for counter-guaranteed national schemes (3); independent verification agent
  appointed before closing (4); originator termination grounds (a) to (f), time call only once
  the weighted average life of the initial portfolio has elapsed (5); investor termination
  (6); synthetic excess spread (7); forms of protection (8); collateral (10): 0 % risk-weighted
  debt securities of at most three months and not beyond the next payment date, cash at a
  third-party institution of credit quality step 3 or better, cash with the originator at step
  2 (step 3 if the authority allows) with the investor's consent, transfer within nine months
  of a downgrade; credit linked notes deemed compliant.
* Art. 27(1): joint notification by originator and sponsor; ABCP: sponsor only; synthetic:
  originator only; Art. 27(3): confirmation and declaration for non-institution originators;
  Art. 27(4): immediate notification on loss of STS status.
* Art. 32(1): infringements (a) to (h), negligence or intent; Art. 32(2): public statement,
  cease and desist, management ban, temporary STS notification ban (only infringements (e) and
  (f)), maximum pecuniary sanctions of at least EUR 5 000 000 for natural persons and for
  legal persons, up to 10 % of total annual net turnover for legal persons, at least twice the
  benefit, withdrawal of the Art. 28 authorisation (only infringement (h)); national currency
  value on 17 January 2018.
* Art. 43(1): the Regulation applies to securities issued on or after 1 January 2019;
  Art. 43(3): legacy STS; Art. 43(5): due diligence of the former rules for securitisations
  issued from 1 January 2011, or earlier with exposures added after 31 December 2014.
* Art. 43a(1) and (3): synthetic securitisations with protection effective before
  9 April 2021.
* Art. 48: entry into force on the twentieth day following publication (OJ of 28 December
  2017), application from 1 January 2019.

## Assumptions

* Amounts in euro cents, rates in basis points. Time limits run under Art. 3 of Regulation
  1182/71 (`Reg1182_71.periodEnd`), including the contractual six months of Art. 26e(2).
* Art. 3(2): "the initial minimum amount invested ... is EUR 10 000" is read as a floor on
  the amount of the sale; the 10 % cap applies to the existing positions plus the new one.
* Art. 6(3): each option is checked on the figures given (nominal amounts at origination);
  the RTS of Art. 6(7) (Delegated Regulation 2023/2175) are not modelled.
* Art. 6(3)(d): tranches used to top up the first loss tranche count only if flagged as of the
  same or a more severe risk profile and not maturing earlier.
* Arts. 20(11), 24(9), 26b(11): "within three years" is read as less than 36 months; the
  exception of point (i) and (ii) is read as applying to the restructuring limb only.
* Art. 32(2)(f): the text sets the maximum for a legal person as "at least EUR 5 000 000 ...
  or of up to 10 % of the total annual net turnover"; the model takes the higher of the two
  as the reference ceiling and adds point (g) (twice the benefit). National law may go higher.
* Qualitative criteria (true sale, homogeneity, documentation, expertise) are Boolean inputs.
-/

namespace EuLaw.Finance.Securitisation

open EuLaw.Time

/-- Helper for Arts. 3 and 32: euros in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Art. 6: `retained` is at least 5 % of `base` (reuses the CRR ratio test of the
    prudential module: 500 basis points). -/
def fivePct (retained base : Nat) : Bool := EuLaw.Banking.Prudential.meetsRatio retained 500 base

/-- Helper for Art. 6: `fivePct` as an inequality. -/
theorem fivePct_iff (r b : Nat) : fivePct r b = true ↔ 500 * b ≤ 10000 * r := by
  simp only [fivePct, EuLaw.Banking.Prudential.meetsRatio, decide_eq_true_eq]

/-! ## Dates (Arts. 4, 43, 43a and 48) -/

/-- Art. 48: publication in the Official Journal, OJ L 347, 28.12.2017. -/
def published : Date := ⟨2017, 12, 28⟩

/-- Art. 48: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 48: the Regulation entered into force on 17 January 2018. -/
theorem inForce_eq : inForce = ⟨2018, 1, 17⟩ := by decide

/-- Arts. 43(1) and 48: application from 1 January 2019. -/
def applicationDate : Date := ⟨2019, 1, 1⟩

/-- Art. 32(2)(e) and (f): reference date for the national currency value of EUR 5 000 000. -/
def currencyReferenceDate : Date := ⟨2018, 1, 17⟩

/-- Art. 32(2)(e): the currency reference date is the day of entry into force. -/
theorem currencyReferenceDate_eq_inForce : currencyReferenceDate = inForce := by decide

/-- Arts. 4 and 43a: the date of 9 April 2021 used by the amendments of Regulation 2021/557. -/
def amendment2021Date : Date := ⟨2021, 4, 9⟩

/-- Art. 43(1): the Regulation applies to securitisations whose securities are issued (Art. 43(9):
    whose initial positions are created) on or after 1 January 2019. -/
def applies (issue : Date) : Bool := decide (applicationDate ≤ issue)

/-- Art. 43(5): the due-diligence rules of the CRR, Delegated Regulation 2015/35 and Delegated
    Regulation 231/2013 as on 31 December 2018 continue to apply to securitisations issued from
    1 January 2011 to 31 December 2018, and to earlier ones with exposures added or substituted
    after 31 December 2014. -/
def legacyDueDiligence (issue : Date) (addedAfter2014 : Bool) : Bool :=
  !applies issue && (decide ((⟨2011, 1, 1⟩ : Date) ≤ issue) || addedAfter2014)

/-- Art. 43(1) and (5): the legacy due-diligence regime never applies to a securitisation to
    which the Regulation applies. -/
theorem legacy_excludes_new (issue : Date) (a : Bool) (h : applies issue = true) :
    legacyDueDiligence issue a = false := by
  simp [legacyDueDiligence, h]

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): a transaction or scheme; `tranches` are nominal amounts, most junior first
    (Art. 2(6) and (18)). -/
structure Scheme where
  /-- Art. 2(6): tranche nominal amounts, the first loss tranche first. -/
  tranches : List Nat
  /-- Art. 2(1)(a). -/
  paymentsDependOnPerformance : Bool
  /-- Art. 2(1)(b). -/
  subordinationDeterminesLosses : Bool
  /-- Art. 2(1)(c): exposures with all the characteristics of Art. 147(8) CRR. -/
  specialisedLending : Bool
  deriving Repr

/-- Art. 2(1): the credit risk is tranched (at least two tranches, Art. 2(6)). -/
def Scheme.tranched (s : Scheme) : Bool := decide (2 ≤ s.tranches.length)

/-- Art. 2(1): definition of a securitisation. -/
def Scheme.isSecuritisation (s : Scheme) : Bool :=
  s.tranched && s.paymentsDependOnPerformance && s.subordinationDeterminesLosses &&
    !s.specialisedLending

/-- Art. 2(1)(c): a specialised lending scheme is never a securitisation. -/
theorem specialisedLending_not_securitisation (s : Scheme) (h : s.specialisedLending = true) :
    s.isSecuritisation = false := by
  simp [Scheme.isSecuritisation, h]

/-- Art. 2(1): a single tranche is not a securitisation (no tranching). -/
theorem single_tranche_not_securitisation (s : Scheme) (h : s.tranches.length ≤ 1) :
    s.isSecuritisation = false := by
  have : s.tranched = false := by
    simp only [Scheme.tranched, decide_eq_false_iff_not]; omega
  simp [Scheme.isSecuritisation, this]

/-- Helper for Art. 2(1)(b) and Art. 26c(5): sum of a list of amounts. -/
def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

/-- Art. 2(1)(b) and Art. 26c(5) first subparagraph: losses allocated to the tranches in order
    of subordination, starting with the most junior tranche (list head). -/
def allocateLosses : List Nat → Nat → List Nat
  | [], _ => []
  | t :: ts, loss => min t loss :: allocateLosses ts (loss - min t loss)

/-- Art. 2(1)(b): the losses allocated equal the loss, up to the total of the tranches. -/
theorem allocateLosses_sum : ∀ (ts : List Nat) (loss : Nat),
    sumList (allocateLosses ts loss) = min loss (sumList ts)
  | [], _ => by simp [allocateLosses, sumList]
  | t :: ts, loss => by
    simp only [allocateLosses, sumList]
    rw [allocateLosses_sum ts]
    omega

/-- Helper for Art. 2(1)(b): no loss, no allocation. -/
theorem allocateLosses_zero : ∀ ts : List Nat, allocateLosses ts 0 = ts.map (fun _ => 0)
  | [] => rfl
  | t :: ts => by simp [allocateLosses, allocateLosses_zero ts]

/-- Art. 2(1)(b) and Art. 26c(5): a loss within the first loss tranche leaves every more senior
    tranche untouched. -/
theorem senior_protected (t loss : Nat) (ts : List Nat) (h : loss ≤ t) :
    allocateLosses (t :: ts) loss = loss :: ts.map (fun _ => 0) := by
  have h1 : min t loss = loss := by omega
  simp only [allocateLosses, h1, Nat.sub_self, allocateLosses_zero]

/-- Art. 2(4): a resecuritisation has at least one securitisation position among its underlying
    exposures; Art. 8(4): a fully supported ABCP programme is not one if none of its
    transactions is and there is no second layer of tranching at programme level. -/
def isResecuritisation (underlyingHasPositions fullySupportedABCPProgramme
    anyTransactionResec secondLayer : Bool) : Bool :=
  if fullySupportedABCPProgramme then anyTransactionResec || secondLayer
  else underlyingHasPositions

/-- Art. 2(25): an NPE securitisation has NPEs of at least 90 % of the pool's nominal value. -/
def isNPESecuritisation (npeNominal poolNominal : Nat) : Bool :=
  EuLaw.Banking.Prudential.meetsRatio npeNominal 9000 poolNominal

/-- Art. 2(12): kinds of investors. -/
inductive InvestorKind where
  | insurance | reinsurance | iorp
  /-- Art. 2(12)(d): only an AIFM managing or marketing AIFs in the Union. -/
  | aifm (inUnion : Bool)
  | ucitsManagementCompany | internallyManagedUcits | creditInstitution | investmentFirm
  | other
  deriving DecidableEq, Repr

/-- Art. 2(12): institutional investors. -/
def InvestorKind.institutional : InvestorKind → Bool
  | .aifm u => u
  | .other => false
  | _ => true

/-! ## Selling to retail clients (Art. 3) -/

/-- Art. 3(2): portfolio threshold, EUR 500 000. -/
def retailPortfolioThreshold : Nat := eur 500000

/-- Art. 3(2): initial minimum amount, EUR 10 000. -/
def retailMinInitial : Nat := eur 10000

/-- Art. 3: a proposed sale to a retail client. `portfolio` follows Art. 3(4) (cash deposits
    included, collateralised instruments excluded). -/
structure RetailSale where
  /-- Art. 3(1)(a). -/
  suitabilityTest : Bool
  /-- Art. 3(1)(b). -/
  suitable : Bool
  /-- Art. 3(1)(c). -/
  reported : Bool
  /-- Art. 3(4): the financial instrument portfolio, in cents. -/
  portfolio : Nat
  /-- Existing securitisation positions, in cents. -/
  existing : Nat
  /-- The amount of the sale, in cents. -/
  amount : Nat
  deriving Repr

/-- Art. 3(1) and (2): the sale is allowed. -/
def RetailSale.allowed (s : RetailSale) : Bool :=
  s.suitabilityTest && s.suitable && s.reported &&
    (if s.portfolio ≤ retailPortfolioThreshold then
      decide (10 * (s.existing + s.amount) ≤ s.portfolio) && decide (retailMinInitial ≤ s.amount)
    else true)

/-- Art. 3(2): together, the 10 % cap and the EUR 10 000 minimum exclude clients whose
    portfolio is below EUR 100 000. -/
theorem retail_small_portfolio_excluded (s : RetailSale) (h : s.portfolio < 10000000) :
    s.allowed = false := by
  have h1 : s.portfolio ≤ retailPortfolioThreshold := by
    simp only [retailPortfolioThreshold, eur]; omega
  unfold RetailSale.allowed
  simp only [h1, ↓reduceIte]
  by_cases hA : 10 * (s.existing + s.amount) ≤ s.portfolio
  · have hB : ¬ retailMinInitial ≤ s.amount := by
      simp only [retailMinInitial, eur]; omega
    simp [hB]
  · simp [hA]

/-- Art. 3(2): for a small portfolio, an allowed sale respects the 10 % cap. -/
theorem retail_cap (s : RetailSale) (hp : s.portfolio ≤ retailPortfolioThreshold)
    (h : s.allowed = true) : 10 * (s.existing + s.amount) ≤ s.portfolio := by
  unfold RetailSale.allowed at h
  simp only [hp, ↓reduceIte] at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2.1

/-! ## SSPEs in third countries (Art. 4) -/

/-- Art. 4: the third country of establishment of an SSPE. -/
structure ThirdCountry where
  /-- Art. 4(a): AML high-risk third country (Art. 9 of Directive 2015/849). -/
  amlHighRisk : Bool
  /-- Art. 4(aa): Annex I of the EU list of non-cooperative jurisdictions. -/
  annexI : Bool
  /-- Art. 4(b): agreement with a Member State on Art. 26 OECD standards. -/
  taxInformationAgreement : Bool
  deriving Repr

/-- Art. 4: the SSPE may be established there (`none`: in the Union). -/
def sspeLocationAllowed : Option ThirdCountry → Bool
  | none => true
  | some c => !c.amlHighRisk && !c.annexI && c.taxInformationAgreement

/-- Art. 4, second subparagraph: the investor notifies its tax authority of an investment in an
    SSPE established after 9 April 2021 in an Annex II jurisdiction (harmful tax regime). -/
def investorTaxNotification (established : Date) (annexII : Bool) : Bool :=
  annexII && decide (amendment2021Date < established)

/-! ## Risk retention (Art. 6) -/

/-- Helper for Art. 6(3): nominal amounts (first) of a list of pairs. -/
def sumFst : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.1 + sumFst ps

/-- Helper for Art. 6(3): retained amounts (second) of a list of pairs. -/
def sumSnd : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.2 + sumSnd ps

/-- Helper for Art. 6(3)(a), (b) and (e): every pair (nominal, retained) retains at least 5 %. -/
def allFivePct : List (Nat × Nat) → Bool
  | [] => true
  | p :: ps => fivePct p.2 p.1 && allFivePct ps

/-- Helper for Art. 6(3): 5 % of each item gives 5 % of the total. -/
theorem allFivePct_sum : ∀ l : List (Nat × Nat), allFivePct l = true →
    500 * sumFst l ≤ 10000 * sumSnd l
  | [], _ => by simp [sumFst, sumSnd]
  | p :: ps, h => by
    simp only [allFivePct, Bool.and_eq_true, fivePct_iff] at h
    have ih := allFivePct_sum ps h.2
    simp only [sumFst, sumSnd]
    omega

/-- Helper for Art. 6(3): 5 % of every item. -/
theorem allFivePct_mem : ∀ {l : List (Nat × Nat)} {p : Nat × Nat}, allFivePct l = true →
    p ∈ l → 500 * p.1 ≤ 10000 * p.2
  | [], _, _, hm => by cases hm
  | _ :: _, _, h, hm => by
    simp only [allFivePct, Bool.and_eq_true, fivePct_iff] at h
    cases hm with
    | head => exact h.1
    | tail _ hm' => exact allFivePct_mem h.2 hm'

/-- Art. 6(3): the five ways of retaining a material net economic interest. Amounts are nominal
    values at origination (Art. 6(1)). -/
inductive Retention where
  /-- Art. 6(3)(a): (nominal sold, retained) for each tranche sold or transferred. -/
  | verticalSlice (tranches : List (Nat × Nat))
  /-- Art. 6(3)(b): originator's interest in each securitised exposure, only for revolving
      securitisations or securitisations of revolving exposures. -/
  | sellersShare (revolving : Bool) (exposures : List (Nat × Nat))
  /-- Art. 6(3)(c): randomly selected non-securitised exposures; `pool` is the nominal value of
      the securitised exposures, `count` the number of potentially securitised exposures. -/
  | randomSelection (pool retained count : Nat) (randomlySelected : Bool)
  /-- Art. 6(3)(d): the first loss tranche, topped up if needed with tranches of the same or a
      more severe risk profile not maturing earlier (`topUpEligible`). -/
  | firstLossTranche (pool firstLoss topUp : Nat) (holdsFirstLoss topUpEligible : Bool)
  /-- Art. 6(3)(e): a first loss exposure in every securitised exposure. -/
  | firstLossExposure (exposures : List (Nat × Nat))
  deriving Repr

/-- Art. 6(3): the amount against which the 5 % is measured. -/
def Retention.base : Retention → Nat
  | .verticalSlice ts => sumFst ts
  | .sellersShare _ es => sumFst es
  | .randomSelection pool _ _ _ => pool
  | .firstLossTranche pool _ _ _ _ => pool
  | .firstLossExposure es => sumFst es

/-- Art. 6(3): the amount retained that counts. -/
def Retention.retained : Retention → Nat
  | .verticalSlice ts => sumSnd ts
  | .sellersShare _ es => sumSnd es
  | .randomSelection _ r _ _ => r
  | .firstLossTranche _ fl top _ elig => fl + (if elig then top else 0)
  | .firstLossExposure es => sumSnd es

/-- Art. 6(3): the retention qualifies as a material net economic interest of not less than
    5 %. -/
def Retention.qualifies : Retention → Bool
  | .verticalSlice ts => !ts.isEmpty && allFivePct ts
  | .sellersShare rev es => rev && !es.isEmpty && allFivePct es
  | .randomSelection pool r count rand => rand && decide (100 ≤ count) && fivePct r pool
  | .firstLossTranche pool fl top holds elig => holds && fivePct (fl + (if elig then top else 0)) pool
  | .firstLossExposure es => !es.isEmpty && allFivePct es

/-- Art. 6(1) and (3): every qualifying option retains at least 5 % of its base. -/
theorem Retention.floor : ∀ r : Retention, r.qualifies = true → 500 * r.base ≤ 10000 * r.retained
  | .verticalSlice ts, h => by
    simp only [Retention.qualifies, Bool.and_eq_true] at h
    exact allFivePct_sum ts h.2
  | .sellersShare _ es, h => by
    simp only [Retention.qualifies, Bool.and_eq_true] at h
    exact allFivePct_sum es h.2
  | .randomSelection _ _ _ _, h => by
    simp only [Retention.qualifies, Bool.and_eq_true, fivePct_iff] at h
    exact h.2
  | .firstLossTranche _ _ _ _ _, h => by
    simp only [Retention.qualifies, Bool.and_eq_true, fivePct_iff] at h
    exact h.2
  | .firstLossExposure es, h => by
    simp only [Retention.qualifies, Bool.and_eq_true] at h
    exact allFivePct_sum es h.2

/-- Art. 6(3)(a): a vertical slice retains at least 5 % of each tranche sold. -/
theorem verticalSlice_each (ts : List (Nat × Nat))
    (h : (Retention.verticalSlice ts).qualifies = true) (t : Nat × Nat) (ht : t ∈ ts) :
    500 * t.1 ≤ 10000 * t.2 := by
  simp only [Retention.qualifies, Bool.and_eq_true] at h
  exact allFivePct_mem h.2 ht

/-- Art. 6(3)(a): a vertical slice retains at least 5 % of all tranches sold together. -/
theorem verticalSlice_floor (ts : List (Nat × Nat))
    (h : (Retention.verticalSlice ts).qualifies = true) : 500 * sumFst ts ≤ 10000 * sumSnd ts :=
  Retention.floor _ h

/-- Art. 6(3)(b): the seller's share is available only for revolving securitisations, and
    retains at least 5 % of each securitised exposure. -/
theorem sellersShare_floor (rev : Bool) (es : List (Nat × Nat))
    (h : (Retention.sellersShare rev es).qualifies = true) :
    rev = true ∧ ∀ e ∈ es, 500 * e.1 ≤ 10000 * e.2 := by
  simp only [Retention.qualifies, Bool.and_eq_true] at h
  exact ⟨h.1.1, fun _ he => allFivePct_mem h.2 he⟩

/-- Art. 6(3)(c): random selection retains at least 5 % of the securitised exposures, out of at
    least 100 potentially securitised exposures. -/
theorem randomSelection_floor (pool r count : Nat) (rand : Bool)
    (h : (Retention.randomSelection pool r count rand).qualifies = true) :
    500 * pool ≤ 10000 * r ∧ 100 ≤ count := by
  simp only [Retention.qualifies, Bool.and_eq_true, fivePct_iff, decide_eq_true_eq] at h
  exact ⟨h.2, h.1.2⟩

/-- Art. 6(3)(d): the first loss tranche must be held, and with the eligible top-up it reaches
    5 % of the securitised exposures. -/
theorem firstLossTranche_floor (pool fl top : Nat) (holds elig : Bool)
    (h : (Retention.firstLossTranche pool fl top holds elig).qualifies = true) :
    holds = true ∧ 500 * pool ≤ 10000 * (fl + (if elig then top else 0)) := by
  simp only [Retention.qualifies, Bool.and_eq_true, fivePct_iff] at h
  exact h

/-- Art. 6(3)(e): a first loss exposure of at least 5 % of every securitised exposure. -/
theorem firstLossExposure_floor (es : List (Nat × Nat))
    (h : (Retention.firstLossExposure es).qualifies = true) :
    ∀ e ∈ es, 500 * e.1 ≤ 10000 * e.2 := by
  simp only [Retention.qualifies, Bool.and_eq_true] at h
  exact fun _ he => allFivePct_mem h.2 he

/-- Art. 6(3): below 5 %, no option qualifies. -/
theorem below_five_fails (r : Retention) (h : 10000 * r.retained < 500 * r.base) :
    r.qualifies = false := by
  cases hq : r.qualifies
  · rfl
  · have := Retention.floor r hq; omega

/-- Art. 6(3)(d): counterexample, a top-up with a less severe tranche does not count. -/
theorem topUp_must_be_eligible :
    (Retention.firstLossTranche 1000 30 100 true true).qualifies = true ∧
    (Retention.firstLossTranche 1000 30 100 true false).qualifies = false := by decide

/-- Art. 6(1): who may hold the retention. -/
inductive Retainer where
  | originator | sponsor | originalLender
  /-- Art. 6(1), fourth subparagraph: only in traditional NPE securitisations. -/
  | servicer
  deriving DecidableEq, Repr

/-- Art. 6(1): the retention arrangement of a securitisation. -/
structure RetentionArrangement where
  /-- Art. 6(1): the retainer agreed between originator, sponsor and original lender. -/
  agreed : Option Retainer
  /-- Art. 6(1), second subparagraph: the originator exists only to securitise exposures. -/
  originatorSolePurpose : Bool
  /-- Art. 6(1): split amongst different types of retainers. -/
  split : Bool
  /-- Art. 6(1): credit-risk mitigation or hedging of the retained interest. -/
  hedged : Bool
  /-- Art. 6(1), fourth subparagraph: traditional NPE securitisation. -/
  traditionalNPE : Bool
  /-- Art. 6(1), fourth subparagraph: servicer expertise and policies. -/
  servicerQualified : Bool
  /-- Art. 6(3) and (3a): the retention option used. -/
  retention : Retention
  deriving Repr

/-- Art. 6(1): absent agreement, the originator retains. -/
def RetentionArrangement.retainer (a : RetentionArrangement) : Retainer :=
  a.agreed.getD .originator

/-- Art. 6(1): the arrangement complies. -/
def RetentionArrangement.ok (a : RetentionArrangement) : Bool :=
  (match a.retainer with
    | .originator => !a.originatorSolePurpose
    | .servicer => a.traditionalNPE && a.servicerQualified
    | _ => true) &&
  !a.split && !a.hedged && a.retention.qualifies

/-- Art. 6(1) and (3): a compliant arrangement uses a qualifying retention option. -/
theorem RetentionArrangement.ok_qualifies (a : RetentionArrangement) (h : a.ok = true) :
    a.retention.qualifies = true := by
  cases hq : a.retention.qualifies
  · simp [RetentionArrangement.ok, hq] at h
  · rfl

/-- Art. 6(1): a hedged retention never complies. -/
theorem hedged_fails (a : RetentionArrangement) (h : a.hedged = true) : a.ok = false := by
  simp [RetentionArrangement.ok, h]

/-- Art. 6(3a): base for NPE securitisations with a non-refundable purchase price discount: net
    value of the NPEs plus the nominal value of performing exposures. -/
def npeBase (npeNominal discount performing : Nat) : Nat := (npeNominal - discount) + performing

/-- Art. 6(3a): the discount can only lower the base. -/
theorem npeBase_le (n d p : Nat) : npeBase n d p ≤ n + p := by unfold npeBase; omega

/-- Art. 6(3a): a larger discount gives a lower base. -/
theorem npeBase_antitone (n p : Nat) {d₁ d₂ : Nat} (h : d₁ ≤ d₂) :
    npeBase n d₂ p ≤ npeBase n d₁ p := by unfold npeBase; omega

/-- Art. 6(2): the horizon (years) over which adverse selection is measured. -/
def selectionHorizonYears (lifeYears : Nat) : Nat := min lifeYears 4

/-- Art. 6(2): never more than four years. -/
theorem selectionHorizon_le (l : Nat) : selectionHorizonYears l ≤ 4 := by
  unfold selectionHorizonYears; omega

/-- Art. 6(5): the entity on which, or fully guaranteed by which, all exposures are. -/
inductive Guarantor where
  | centralGovernmentOrBank
  /-- Art. 6(5)(b): only of Member States. -/
  | regionalLocalOrPSE (memberState : Bool)
  /-- Art. 6(5)(c): the risk weight in percent under Part Three, Title II, Chapter 2 CRR. -/
  | institution (riskWeightPct : Nat)
  | nationalPromotionalBank
  | listedMDB
  deriving DecidableEq, Repr

/-- Art. 6(5): the guarantor exempts the securitisation from Art. 6(1). -/
def Guarantor.exempts : Guarantor → Bool
  | .regionalLocalOrPSE ms => ms
  | .institution rw => decide (rw ≤ 50)
  | _ => true

/-- Art. 6(5) and (6): the retention requirement applies. -/
def retentionRequired (g : Option Guarantor) (indexTransaction : Bool) : Bool :=
  !indexTransaction && !(g.map Guarantor.exempts).getD false

/-! ## Due diligence (Art. 5) -/

/-- Art. 5(1)(a) to (d): where the originator or original lender is established. -/
inductive OriginatorLocation where
  /-- A Union credit institution or investment firm. -/
  | unionInstitution
  | unionOther
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 5(1) and (3): what an institutional investor verifies before holding a position. -/
structure DueDiligence where
  location : OriginatorLocation
  /-- Art. 5(1)(a) and (b). -/
  creditGrantingSound : Bool
  /-- Art. 5(1)(c) and (d). -/
  retention : Retention
  retentionDisclosed : Bool
  /-- Art. 5(1)(e). -/
  art7Information : Bool
  /-- Art. 5(1)(f). -/
  npe : Bool
  npeSelectionSound : Bool
  /-- Art. 5(3)(a) and (b). -/
  riskAssessment : Bool
  /-- Art. 5(3)(c). -/
  stsNotified : Bool
  stsComplianceAssessed : Bool
  deriving Repr

/-- Art. 5(1) and (3): the investor may hold the position. -/
def DueDiligence.mayHold (d : DueDiligence) : Bool :=
  (d.location == .unionInstitution || d.creditGrantingSound) &&
  d.retention.qualifies && d.retentionDisclosed && d.art7Information &&
  (!d.npe || d.npeSelectionSound) && d.riskAssessment &&
  (!d.stsNotified || d.stsComplianceAssessed)

/-- Art. 5(1)(c) and (d): a position may be held only with a retention of at least 5 %, wherever
    the originator is established. -/
theorem mayHold_floor (d : DueDiligence) (h : d.mayHold = true) :
    500 * d.retention.base ≤ 10000 * d.retention.retained := by
  unfold DueDiligence.mayHold at h
  simp only [Bool.and_eq_true] at h
  exact Retention.floor _ h.1.1.1.1.1.2

/-- Art. 5(1) and (5): the party that answers for the due diligence (and is sanctioned). -/
inductive DueDiligenceParty where
  | investor | managingParty
  deriving DecidableEq, Repr

/-- Art. 5(5): an instructed managing institutional investor answers for the due diligence. -/
def responsibleParty (instructedManager : Bool) : DueDiligenceParty :=
  if instructedManager then .managingParty else .investor

/-! ## Transparency (Art. 7) -/

/-- Art. 7(1)(a) and (e): reporting period in months, monthly for ABCP, otherwise quarterly. -/
def reportingPeriodMonths (abcp : Bool) : Nat := if abcp then 1 else 3

/-- Art. 7(1), third subparagraph: quarterly information at the latest one month after the
    interest payment date (day number). -/
def reportDeadline (hol : List Date) (interestDue : Date) : Nat :=
  Reg1182_71.periodEnd hol interestDue (.months 1)

/-- Art. 7(2)(e): website records kept at least five years after maturity. -/
def recordsKeptUntil (maturity : Date) : Date := maturity.addMonths 60

/-! ## Ban on resecuritisation (Art. 8) -/

/-- Art. 8(3): legitimate purposes. -/
inductive LegitimatePurpose where
  | windingUp | goingConcern | npeInvestorInterests
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): use of securitisation positions as underlying exposures is lawful. -/
def resecuritisationLawful (includesPositions : Bool) (issue : Date)
    (purpose : Option LegitimatePurpose) (permission : Bool) : Bool :=
  !includesPositions || !applies issue || (purpose.isSome && permission)

/-- Art. 8(1)(b) and (2): after 2018 a resecuritisation needs both a legitimate purpose and a
    permission. -/
theorem resecuritisation_needs_purpose (issue : Date) (p : Option LegitimatePurpose) (perm : Bool)
    (hi : applies issue = true) (h : resecuritisationLawful true issue p perm = true) :
    p.isSome = true ∧ perm = true := by
  simp only [resecuritisationLawful, hi, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact h

/-- Art. 8(2), second subparagraph: the consultation lasts no longer than 60 days (day number). -/
def consultationEnd (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 60)

/-- Art. 8(2): the consultation ends at least 60 days after notification. -/
theorem consultationEnd_ge (hol : List Date) (d : Date) : d.toDays + 60 ≤ consultationEnd hol d :=
  Reg1182_71.days_le_periodEnd hol d 60

/-! ## Credit granting (Art. 9) -/

/-- Art. 9(1) to (4): credit-granting criteria. -/
structure CreditGranting where
  /-- Art. 9(1): same criteria, processes and systems as for non-securitised exposures. -/
  sameCriteria : Bool
  /-- Art. 9(1), second subparagraph: NPEs purchased from a third party. -/
  purchasedNPE : Bool
  soundSelectionAndPricing : Bool
  /-- Art. 9(2): self-certified residential loans. -/
  selfCertifiedResidential : Bool
  /-- Art. 9(3): purchased exposures, original lender verified; Art. 9(4) exception. -/
  purchased : Bool
  originalLenderVerified : Bool
  art9_4Exception : Bool
  deriving Repr

/-- Art. 9: the criteria are met. -/
def CreditGranting.ok (c : CreditGranting) : Bool :=
  (if c.purchasedNPE then c.soundSelectionAndPricing else c.sameCriteria) &&
  !c.selfCertifiedResidential &&
  (!c.purchased || c.originalLenderVerified || c.art9_4Exception)

/-! ## Credit-impaired debtors (Arts. 20(11), 24(9), 26b(11)) -/

/-- Arts. 20(11), 24(9) and 26b(11): a debtor at the time of selection. -/
structure Debtor where
  /-- In default within Art. 178(1) CRR. -/
  inDefault : Bool
  /-- Months between insolvency or final enforcement and origination, if any. -/
  monthsSinceInsolvency : Option Nat
  /-- Months between a debt restructuring and the transfer (selection), if any. -/
  monthsSinceRestructuring : Option Nat
  newArrears : Bool
  restructuringDisclosed : Bool
  /-- Point (b): on an adverse credit registry. -/
  adverseRegistry : Bool
  /-- Point (c): credit score significantly worse than comparable exposures. -/
  worseScore : Bool
  deriving Repr

/-- Art. 20(11)(a)(i) and (ii): the restructuring exception. -/
def Debtor.restructuringExcepted (d : Debtor) : Bool :=
  match d.monthsSinceRestructuring with
  | none => true
  | some m => decide (36 ≤ m) || (decide (12 ≤ m) && !d.newArrears && d.restructuringDisclosed)

/-- Art. 20(11): the debtor is credit-impaired. -/
def Debtor.creditImpaired (d : Debtor) : Bool :=
  (match d.monthsSinceInsolvency with
    | none => false
    | some m => decide (m < 36)) ||
  !d.restructuringExcepted || d.adverseRegistry || d.worseScore

/-- Art. 20(11): the exposure must be excluded at selection. -/
def Debtor.excluded (d : Debtor) : Bool := d.inDefault || d.creditImpaired

/-- Art. 20(11)(a)(i): a restructuring of less than one year always excludes the debtor. -/
theorem recent_restructuring_excluded (d : Debtor) (m : Nat)
    (h : d.monthsSinceRestructuring = some m) (hm : m < 12) : d.excluded = true := by
  have : d.restructuringExcepted = false := by
    simp only [Debtor.restructuringExcepted, h]
    have h1 : decide (36 ≤ m) = false := by simp only [decide_eq_false_iff_not]; omega
    have h2 : decide (12 ≤ m) = false := by simp only [decide_eq_false_iff_not]; omega
    simp [h1, h2]
  simp [Debtor.excluded, Debtor.creditImpaired, this]

/-! ## Revolving triggers (Arts. 21(6), 24(19), 26c(6)) -/

/-- Arts. 21(6), 24(19) and 26c(6): early amortisation and revolving period triggers. -/
inductive RevolvingTrigger where
  | creditDeterioration | insolvencyEvent | valueBelowThreshold | insufficientNewExposures
  | lossesAboveThreshold
  deriving DecidableEq, Repr

/-- Art. 21(6)(a) to (d): triggers of a non-ABCP traditional STS securitisation. -/
def requiredNonABCP : List RevolvingTrigger :=
  [.creditDeterioration, .insolvencyEvent, .valueBelowThreshold, .insufficientNewExposures]

/-- Art. 24(19)(a) and (b): triggers of an STS ABCP transaction. -/
def requiredABCP : List RevolvingTrigger := [.creditDeterioration, .insolvencyEvent]

/-- Art. 26c(6)(a) to (c): triggers of an STS on-balance-sheet securitisation. -/
def requiredOnBalanceSheet : List RevolvingTrigger :=
  [.creditDeterioration, .lossesAboveThreshold, .insufficientNewExposures]

/-- Arts. 21(6), 24(19), 26c(6): every required trigger is present. -/
def triggersOk (required present : List RevolvingTrigger) : Bool :=
  required.all (fun t => present.contains t)

/-- Arts. 21(6) and 24(19): the non-ABCP triggers include the ABCP ones. -/
theorem nonABCP_triggers_cover_ABCP (ts : List RevolvingTrigger)
    (h : triggersOk requiredNonABCP ts = true) : triggersOk requiredABCP ts = true := by
  simp only [triggersOk, requiredNonABCP, requiredABCP, List.all_cons, List.all_nil,
    Bool.and_true, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, h.2.1⟩

/-! ## STS non-ABCP traditional securitisation (Arts. 18 to 22) -/

/-- Art. 20: simplicity criteria, as inputs. -/
structure SimplicityCriteria where
  /-- Art. 20(1) to (4). -/
  trueSale : Bool
  severeClawback : Bool
  /-- Art. 20(5): perfection triggers at least (a) to (c). -/
  perfectionTriggers : Bool
  /-- Art. 20(6). -/
  repsAndWarranties : Bool
  /-- Art. 20(7). -/
  activePortfolioManagement : Bool
  /-- Art. 20(8). -/
  homogeneous : Bool
  transferableSecurities : Bool
  /-- Art. 20(9). -/
  securitisationPositions : Bool
  /-- Art. 20(10). -/
  underwritingNoLessStringent : Bool
  selfCertifiedResidential : Bool
  /-- Art. 20(11). -/
  debtors : List Debtor
  /-- Art. 20(12). -/
  allPaidOnce : Bool
  revolvingShortTerm : Bool
  /-- Art. 20(13). -/
  dependsOnAssetSale : Bool
  deriving Repr

/-- Art. 20: the simplicity criteria are met. -/
def SimplicityCriteria.ok (s : SimplicityCriteria) : Bool :=
  s.trueSale && !s.severeClawback && s.perfectionTriggers && s.repsAndWarranties &&
  !s.activePortfolioManagement && s.homogeneous && !s.transferableSecurities &&
  !s.securitisationPositions && s.underwritingNoLessStringent && !s.selfCertifiedResidential &&
  s.debtors.all (fun d => !d.excluded) && (s.allPaidOnce || s.revolvingShortTerm) &&
  !s.dependsOnAssetSale

/-- Art. 21: standardisation criteria, as inputs. -/
structure StandardisationCriteria where
  /-- Art. 21(1): risk retention under Art. 6. -/
  arrangement : RetentionArrangement
  /-- Art. 21(2). -/
  hedgingDisclosed : Bool
  nonHedgingDerivatives : Bool
  /-- Art. 21(3). -/
  complexRates : Bool
  /-- Art. 21(4). -/
  cashTrapping : Bool
  sequentialAfterEnforcement : Bool
  reversedSeniority : Bool
  automaticLiquidation : Bool
  /-- Art. 21(5). -/
  nonSequential : Bool
  revertsToSequential : Bool
  /-- Art. 21(6). -/
  revolving : Bool
  triggers : List RevolvingTrigger
  /-- Art. 21(7), (9) and (10). -/
  documentation : Bool
  /-- Art. 21(8). -/
  servicerExpertise : Bool
  deriving Repr

/-- Art. 21: the standardisation criteria are met. -/
def StandardisationCriteria.ok (s : StandardisationCriteria) : Bool :=
  s.arrangement.ok && s.hedgingDisclosed && !s.nonHedgingDerivatives && !s.complexRates &&
  !s.cashTrapping && s.sequentialAfterEnforcement && !s.reversedSeniority &&
  !s.automaticLiquidation && (!s.nonSequential || s.revertsToSequential) &&
  (!s.revolving || triggersOk requiredNonABCP s.triggers) && s.documentation &&
  s.servicerExpertise

/-- Arts. 22(5) and 26d(5): final documentation at the latest 15 days after closing (day
    number). -/
def finalDocsDeadline (hol : List Date) (closing : Date) : Nat :=
  Reg1182_71.periodEnd hol closing (.days 15)

/-- Arts. 22(5) and 26d(5): the deadline is at least 15 days after closing. -/
theorem finalDocsDeadline_ge (hol : List Date) (c : Date) :
    c.toDays + 15 ≤ finalDocsDeadline hol c :=
  Reg1182_71.days_le_periodEnd hol c 15

/-- Art. 22: transparency criteria, as inputs. -/
structure TransparencyCriteria where
  /-- Art. 22(1): years of historical default and loss data. -/
  historicalDataYears : Nat
  /-- Art. 22(2). -/
  externalVerification : Bool
  /-- Art. 22(3). -/
  cashFlowModel : Bool
  /-- Art. 22(4): residential loans or auto loans or leases, environmental information. -/
  residentialOrAuto : Bool
  environmentalInfo : Bool
  /-- Art. 22(5). -/
  closing : Date
  finalDocsDay : Nat
  deriving Repr

/-- Art. 22: the transparency criteria are met. -/
def TransparencyCriteria.ok (hol : List Date) (t : TransparencyCriteria) : Bool :=
  decide (5 ≤ t.historicalDataYears) && t.externalVerification && t.cashFlowModel &&
  (!t.residentialOrAuto || t.environmentalInfo) &&
  decide (t.finalDocsDay ≤ finalDocsDeadline hol t.closing)

/-- Art. 19: a non-ABCP securitisation. -/
structure NonABCP where
  /-- Art. 19(1): traditional securitisation (Art. 2(9)). -/
  traditional : Bool
  abcp : Bool
  simplicity : SimplicityCriteria
  standardisation : StandardisationCriteria
  transparency : TransparencyCriteria
  deriving Repr

/-- Art. 19(1): the securitisation meets the STS requirements of Arts. 20 to 22. -/
def NonABCP.isSTS (hol : List Date) (n : NonABCP) : Bool :=
  n.traditional && !n.abcp && n.simplicity.ok && n.standardisation.ok && n.transparency.ok hol

/-- Arts. 19 and 21(1): an STS securitisation always carries a retention of at least 5 %. -/
theorem sts_retention_floor (hol : List Date) (n : NonABCP) (h : n.isSTS hol = true) :
    500 * n.standardisation.arrangement.retention.base ≤
      10000 * n.standardisation.arrangement.retention.retained := by
  have h1 : n.standardisation.ok = true := by
    cases hs : n.standardisation.ok
    · simp [NonABCP.isSTS, hs] at h
    · rfl
  have h2 : n.standardisation.arrangement.ok = true := by
    cases ha : n.standardisation.arrangement.ok
    · simp [StandardisationCriteria.ok, ha] at h1
    · rfl
  exact Retention.floor _ (RetentionArrangement.ok_qualifies _ h2)

/-- Art. 18: the STS designation may be used. -/
def mayUseSTSDesignation (meetsSection notified listed partiesInUnion : Bool) : Bool :=
  meetsSection && notified && listed && partiesInUnion

/-- Art. 43(2) and (3): STS for securitisations issued before 1 January 2019, if the listed
    criteria were met at issuance and the others at notification. -/
def legacySTS (metAtIssuance metAtNotification : Bool) : Bool :=
  metAtIssuance && metAtNotification

/-! ## STS ABCP securitisation (Arts. 23 to 26) -/

/-- Art. 24(14) and (15): asset classes with specific limits. -/
inductive ABCPAssetClass where
  | autoOrEquipmentLeases
  | tradeOrShortTermReceivables
  | other
  deriving DecidableEq, Repr

/-- Art. 24(15), second and third subparagraphs: maximum remaining weighted average life in
    months. -/
def walLimitMonths : ABCPAssetClass → Nat
  | .autoOrEquipmentLeases => 42
  | _ => 12

/-- Art. 24(15): maximum residual maturity of any exposure, in months. -/
def residualLimitMonths : ABCPAssetClass → Nat
  | .autoOrEquipmentLeases => 72
  | _ => 36

/-- Art. 24(14): minimum years of historical data. -/
def historicalDataMinYears : ABCPAssetClass → Nat
  | .tradeOrShortTermReceivables => 3
  | _ => 5

/-- Art. 24(15): the general limits are never above the auto and equipment ones. -/
theorem general_limits_le (c : ABCPAssetClass) :
    12 ≤ walLimitMonths c ∧ 36 ≤ residualLimitMonths c := by
  cases c <;> decide

/-- Art. 24: an ABCP transaction, as inputs. -/
structure ABCPTransaction where
  /-- Art. 24(1) to (8), (12), (13), (16) to (18) and (20), as one input. -/
  core : Bool
  /-- Art. 24(9). -/
  debtors : List Debtor
  /-- Art. 24(10). -/
  allPaidOnce : Bool
  revolvingShortTerm : Bool
  /-- Art. 24(11). -/
  dependsOnAssetSale : Bool
  /-- Art. 24(15). -/
  assetClass : ABCPAssetClass
  walMonths : Nat
  maxResidualMonths : Nat
  mortgageLoans : Bool
  /-- Art. 24(14). -/
  historicalDataYears : Nat
  /-- Art. 24(19). -/
  revolving : Bool
  triggers : List RevolvingTrigger
  /-- Amount funded by the programme, in cents (Art. 26(1)). -/
  amount : Nat
  deriving Repr

/-- Art. 24(9) to (11): the criteria for which Art. 26(1) tolerates temporary breaches. -/
def ABCPTransaction.meets9to11 (t : ABCPTransaction) : Bool :=
  t.debtors.all (fun d => !d.excluded) && (t.allPaidOnce || t.revolvingShortTerm) &&
  !t.dependsOnAssetSale

/-- Art. 24, other than (9) to (11). -/
def ABCPTransaction.meetsOthers (t : ABCPTransaction) : Bool :=
  t.core && decide (t.walMonths ≤ walLimitMonths t.assetClass) &&
  decide (t.maxResidualMonths ≤ residualLimitMonths t.assetClass) && !t.mortgageLoans &&
  decide (historicalDataMinYears t.assetClass ≤ t.historicalDataYears) &&
  (!t.revolving || triggersOk requiredABCP t.triggers)

/-- Arts. 23(1) and 24: an STS ABCP transaction. -/
def ABCPTransaction.isSTS (t : ABCPTransaction) : Bool := t.meetsOthers && t.meets9to11

/-- Art. 25: the sponsor of an ABCP programme. -/
structure Sponsor where
  /-- Art. 25(1). -/
  creditInstitution : Bool
  /-- Art. 25(2): liquidity facility covering all liquidity, credit and dilution risks. -/
  fullSupport : Bool
  /-- Art. 25(3). -/
  solvencyDemonstrated : Bool
  /-- Art. 25(4). -/
  dueDiligence : Bool
  /-- Art. 25(5): retention by the seller or the sponsor. -/
  retention : Retention
  deriving Repr

/-- Art. 25: the sponsor requirements are met. -/
def Sponsor.ok (s : Sponsor) : Bool :=
  s.creditInstitution && s.fullSupport && s.solvencyDemonstrated && s.dueDiligence &&
  s.retention.qualifies

/-- Art. 26(1): amount of the transactions not meeting Art. 24(9) to (11). -/
def nonCompliantAmount : List ABCPTransaction → Nat
  | [] => 0
  | t :: ts => (if t.meets9to11 then 0 else t.amount) + nonCompliantAmount ts

/-- Art. 26(1): aggregate amount funded by the programme. -/
def aggregateAmount : List ABCPTransaction → Nat
  | [] => 0
  | t :: ts => t.amount + aggregateAmount ts

/-- Art. 26(1): the non-compliant amount is part of the aggregate. -/
theorem nonCompliant_le_aggregate : ∀ ts, nonCompliantAmount ts ≤ aggregateAmount ts
  | [] => Nat.le_refl 0
  | t :: ts => by
    have := nonCompliant_le_aggregate ts
    simp only [nonCompliantAmount, aggregateAmount]
    split <;> omega

/-- Art. 26(1), second subparagraph: at most 5 % may be temporarily non-compliant. -/
def nonCompliantShareOk (ts : List ABCPTransaction) : Bool :=
  decide (10000 * nonCompliantAmount ts ≤ 500 * aggregateAmount ts)

/-- Art. 26: an ABCP programme. -/
structure ABCPProgramme where
  sponsor : Sponsor
  transactions : List ABCPTransaction
  /-- Art. 26(2). -/
  walMonths : Nat
  /-- Art. 26(4). -/
  resecuritisation : Bool
  secondLayer : Bool
  /-- Art. 26(5). -/
  discretionaryMaturityClauses : Bool
  /-- Art. 26(6). -/
  hedgingDisclosed : Bool
  /-- Art. 26(7) and (8). -/
  documentation : Bool
  servicerExpertise : Bool
  deriving Repr

/-- Arts. 23(2), 25 and 26: an STS ABCP programme (Art. 26(3): full support, in `Sponsor.ok`). -/
def ABCPProgramme.isSTS (p : ABCPProgramme) : Bool :=
  p.sponsor.ok && p.transactions.all (fun t => t.meetsOthers) &&
  nonCompliantShareOk p.transactions && decide (p.walMonths ≤ 24) && !p.resecuritisation &&
  !p.secondLayer && !p.discretionaryMaturityClauses && p.hedgingDisclosed && p.documentation &&
  p.servicerExpertise

/-- Art. 26(2): an STS programme has a weighted average life of at most two years. -/
theorem programme_wal (p : ABCPProgramme) (h : p.isSTS = true) : p.walMonths ≤ 24 := by
  by_cases hw : p.walMonths ≤ 24
  · exact hw
  · simp [ABCPProgramme.isSTS, hw] at h

/-! ## STS on-balance-sheet securitisation (Arts. 26a to 26e) -/

/-- Art. 26c(5), third subparagraph: performance triggers of a non-sequential structure. -/
structure SyntheticTriggers where
  /-- Point (a): cumulative defaults or cumulative losses. -/
  cumulative : Bool
  /-- Point (b): additional backward-looking triggers. -/
  backwardLooking : Nat
  /-- Point (c): forward-looking triggers. -/
  forwardLooking : Nat
  deriving Repr

/-- Art. 26c(5): the minimum set of performance triggers. -/
def SyntheticTriggers.ok (t : SyntheticTriggers) : Bool :=
  t.cumulative && decide (1 ≤ t.backwardLooking) && decide (1 ≤ t.forwardLooking)

/-- Art. 26e(10): collateral for credit protection under Art. 26e(8)(c). -/
inductive Collateral where
  /-- Point (a): 0 % risk-weighted debt securities. -/
  | zeroRwDebt (asOf maturity nextPayment : Date) (redeemable independentCustodian : Bool)
  /-- Point (b): cash with a third-party credit institution of the given credit quality step. -/
  | thirdPartyCash (cqs : Nat)
  /-- Second and third subparagraphs: cash on deposit with the originator or an affiliate. -/
  | originatorCash (cqs : Nat) (investorConsent authorityAllowsStep3 : Bool)
  /-- Fifth subparagraph: credit linked notes issued by the originator (Art. 218 CRR). -/
  | originatorCLN
  deriving Repr

/-- Art. 26e(10): the collateral is high-quality collateral. -/
def Collateral.eligible : Collateral → Bool
  | .zeroRwDebt asOf mat next red cust =>
    decide (mat ≤ asOf.addMonths 3) && decide (mat ≤ next) && red && cust
  | .thirdPartyCash q => decide (1 ≤ q) && decide (q ≤ 3)
  | .originatorCash q consent auth =>
    consent && decide (1 ≤ q) && (decide (q ≤ 2) || (decide (q = 3) && auth))
  | .originatorCLN => true

/-- Art. 26e(10), second and third subparagraphs: cash with the originator needs the
    investor's consent and at worst credit quality step 3. -/
theorem originatorCash_bounds (q : Nat) (c a : Bool)
    (h : (Collateral.originatorCash q c a).eligible = true) : c = true ∧ q ≤ 3 := by
  simp only [Collateral.eligible, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1.1, ?_⟩
  rcases h.2 with h2 | ⟨h2, _⟩ <;> omega

/-- Art. 26e(10): counterexample, step 3 suffices with a third party but not, without the
    authority's leave, with the originator. -/
theorem step3_asymmetry :
    (Collateral.thirdPartyCash 3).eligible = true ∧
    (Collateral.originatorCash 3 true false).eligible = false := by decide

/-- Art. 26e(10), fourth subparagraph: after a downgrade the collateral is moved within nine
    months (day number). -/
def collateralTransferDeadline (hol : List Date) (downgrade : Date) : Nat :=
  Reg1182_71.periodEnd hol downgrade (.months 9)

/-- Art. 26e(8): forms of credit protection. -/
inductive ProtectionForm where
  /-- Point (a): guarantee by an Art. 214(2)(a) to (d) CRR entity with a 0 % risk weight. -/
  | zeroRwGuarantee (zeroRiskWeight : Bool)
  /-- Point (b): guarantee counter-guaranteed by such an entity. -/
  | counterGuaranteed
  /-- Point (c): other protection meeting Art. 249 CRR, collateralised. -/
  | collateralised (meets249 : Bool) (c : Collateral)
  deriving Repr

/-- Art. 26e(8) to (10): the protection takes an allowed form. -/
def ProtectionForm.ok : ProtectionForm → Bool
  | .zeroRwGuarantee z => z
  | .counterGuaranteed => true
  | .collateralised m c => m && c.eligible

/-- Art. 26e(3), third and fourth subparagraphs: premium structure. -/
structure Premiums where
  contingentOnPerforming : Bool
  guaranteed : Bool
  upfront : Bool
  rebate : Bool
  /-- Fourth subparagraph: national guarantee scheme counter-guaranteed (State aid complied). -/
  nationalSchemeCounterGuaranteed : Bool
  deriving Repr

/-- Art. 26e(3): the premiums comply. -/
def Premiums.ok (p : Premiums) : Bool :=
  p.contingentOnPerforming && !p.guaranteed && !p.rebate &&
  (!p.upfront || p.nationalSchemeCounterGuaranteed)

/-- Art. 26e(7): synthetic excess spread. -/
structure ExcessSpread where
  /-- Point (a): fixed percentage of the outstanding balance. -/
  fixed : Bool
  /-- Points (c) and (d): IRB originator; committed amount per year and one-year expected loss
      (Art. 158 CRR), in cents. -/
  irb : Bool
  committedPerYear : Nat
  oneYearExpectedLoss : Nat
  /-- Points (b), (d) and (e): documentation. -/
  documented : Bool
  deriving Repr

/-- Art. 26e(7): the synthetic excess spread complies. -/
def ExcessSpread.ok (s : ExcessSpread) : Bool :=
  s.fixed && s.documented && (!s.irb || decide (s.committedPerYear ≤ s.oneYearExpectedLoss))

/-- Art. 26e(2): interim credit protection payment at the latest six months after the credit
    event (day number). -/
def interimPaymentDeadline (hol : List Date) (creditEvent : Date) : Nat :=
  Reg1182_71.periodEnd hol creditEvent (.months 6)

/-- Art. 26e(2): minimum interim payment, the higher of the accounting impairment and the IRB
    expected loss. -/
def interimPaymentMin (impairment irbExpectedLoss : Nat) : Nat := max impairment irbExpectedLoss

/-- Art. 26e(3): maximum extension period for the debt workout, two years (24 months). -/
def maxExtensionMonths : Nat := 24

/-- Art. 26e(5): reasons for which the originator may terminate early. -/
inductive OriginatorTermination where
  | investorInsolvency | investorFailureOrBreach | regulatoryEvent
  /-- Point (d): time call; months since closing and weighted average life of the initial
      reference portfolio, in months. -/
  | timeCall (elapsedMonths initialWalMonths : Nat)
  | cleanUpCall
  /-- Point (f): only for unfunded credit protection. -/
  | investorNotEligible (unfunded : Bool)
  | other
  deriving Repr

/-- Art. 26e(5): the early termination is permitted. -/
def OriginatorTermination.permitted : OriginatorTermination → Bool
  | .timeCall e w => decide (w ≤ e)
  | .investorNotEligible u => u
  | .other => false
  | _ => true

/-- Art. 26e(5)(d): no time call before the weighted average life has elapsed. -/
theorem early_timeCall_barred (e w : Nat) (h : e < w) :
    (OriginatorTermination.timeCall e w).permitted = false := by
  simp only [OriginatorTermination.permitted, decide_eq_false_iff_not]; omega

/-- Art. 26e(6): reasons for which the investors may terminate early. -/
inductive InvestorTermination where
  | premiumNotPaid | materialBreach | other
  deriving DecidableEq, Repr

/-- Art. 26e(6): the early termination by investors is permitted. -/
def InvestorTermination.permitted : InvestorTermination → Bool
  | .other => false
  | _ => true

/-- Arts. 26a to 26e: an on-balance-sheet synthetic securitisation, as inputs. -/
structure OnBalanceSheet where
  /-- Art. 26b(1). -/
  originatorAuthorisedInUnion : Bool
  /-- Art. 26b(2) and (3). -/
  coreBusiness : Bool
  onBalanceSheet : Bool
  /-- Art. 26b(4) and (5). -/
  furtherHedging : Bool
  crmArt249 : Bool
  /-- Art. 26b(6) to (10), as one input. -/
  assetCriteria : Bool
  /-- Art. 26b(11). -/
  debtors : List Debtor
  /-- Art. 26b(12). -/
  allPaidOnce : Bool
  paymentException : Bool
  /-- Art. 26c(1): retention by the originator or the original lender (not the sponsor). -/
  arrangement : RetentionArrangement
  /-- Art. 26c(5). -/
  nonSequential : Bool
  triggers : SyntheticTriggers
  /-- Art. 26c(6). -/
  revolving : Bool
  revolvingTriggers : List RevolvingTrigger
  /-- Art. 26c(2) to (4) and (7) to (10), as one input. -/
  standardisationOther : Bool
  /-- Art. 26d(1) to (3). -/
  historicalDataYears : Nat
  externalVerification : Bool
  cashFlowModel : Bool
  /-- Art. 26d(5). -/
  closing : Date
  finalDocsDay : Nat
  /-- Art. 26e(8) to (10). -/
  protection : ProtectionForm
  /-- Art. 26e(3). -/
  extensionMonths : Nat
  premiums : Premiums
  /-- Art. 26e(4): independent agent appointed before closing. -/
  verificationAgent : Bool
  /-- Art. 26e(7). -/
  excessSpread : Option ExcessSpread
  deriving Repr

/-- Art. 26c(1): only the originator or the original lender may retain. -/
def OnBalanceSheet.retainerOk (s : OnBalanceSheet) : Bool :=
  match s.arrangement.retainer with
  | .originator | .originalLender => s.arrangement.ok
  | _ => false

/-- Arts. 26a to 26e: the securitisation is an STS on-balance-sheet securitisation. -/
def OnBalanceSheet.isSTS (hol : List Date) (s : OnBalanceSheet) : Bool :=
  s.originatorAuthorisedInUnion && s.coreBusiness && s.onBalanceSheet && !s.furtherHedging &&
  s.crmArt249 && s.assetCriteria && s.debtors.all (fun d => !d.excluded) &&
  (s.allPaidOnce || s.paymentException) && s.retainerOk &&
  (!s.nonSequential || s.triggers.ok) &&
  (!s.revolving || triggersOk requiredOnBalanceSheet s.revolvingTriggers) &&
  s.standardisationOther && decide (5 ≤ s.historicalDataYears) && s.externalVerification &&
  s.cashFlowModel && decide (s.finalDocsDay ≤ finalDocsDeadline hol s.closing) &&
  s.protection.ok && decide (s.extensionMonths ≤ maxExtensionMonths) && s.premiums.ok &&
  s.verificationAgent && (s.excessSpread.map ExcessSpread.ok).getD true

/-- Art. 26c(1): a sponsor's retention does not make a synthetic securitisation STS. -/
theorem sponsor_retention_not_sts (hol : List Date) (s : OnBalanceSheet)
    (h : s.arrangement.retainer = .sponsor) : s.isSTS hol = false := by
  have : s.retainerOk = false := by simp [OnBalanceSheet.retainerOk, h]
  simp [OnBalanceSheet.isSTS, this]

/-- Art. 43a(1) and (3): synthetic securitisations whose protection became effective before
    9 April 2021 are STS only under the transitional conditions. -/
def legacyOnBalanceSheet (protectionEffective : Date) : Bool :=
  decide (protectionEffective < amendment2021Date)

/-! ## STS notification (Art. 27) -/

/-- Arts. 19, 23 and 26a: the kind of STS securitisation. -/
inductive STSKind where
  | nonABCP | abcpTransaction | abcpProgramme | onBalanceSheet
  deriving DecidableEq, Repr

/-- Art. 27(1): who notifies ESMA. -/
inductive Notifier where
  | originatorAndSponsorJointly | sponsorOnly | originatorOnly
  deriving DecidableEq, Repr

/-- Art. 27(1): the notifying party; within an ABCP programme the sponsor also notifies the
    transactions; for synthetic securitisations only the originator. -/
def notifier : STSKind → Notifier
  | .nonABCP => .originatorAndSponsorJointly
  | .abcpTransaction | .abcpProgramme => .sponsorOnly
  | .onBalanceSheet => .originatorOnly

/-- Art. 27(3): the notification is accompanied by a confirmation and a declaration on credit
    granting where the originator or original lender is not a Union institution. -/
def needsCreditGrantingConfirmation (l : OriginatorLocation) : Bool := l != .unionInstitution

/-! ## Administrative sanctions (Art. 32) -/

/-- Art. 32(1)(a) to (h): infringements. -/
inductive Infringement where
  | retention | transparency | creditGranting | stsDesignation | stsRequirements
  | misleadingNotification | lossOfStatusNotNotified | thirdPartyChanges
  deriving DecidableEq, Repr

/-- Art. 32(1): the article infringed. -/
def Infringement.article : Infringement → String
  | .retention => "Art. 6"
  | .transparency => "Art. 7"
  | .creditGranting => "Art. 9"
  | .stsDesignation => "Art. 18"
  | .stsRequirements => "Arts. 19 to 22, 23 to 26 or 26a to 26e"
  | .misleadingNotification => "Art. 27(1)"
  | .lossOfStatusNotNotified => "Art. 27(4)"
  | .thirdPartyChanges => "Art. 28(1)"

/-- Art. 32(2): sanctions and remedial measures. -/
inductive Measure where
  | publicStatement | ceaseAndDesist | managementBan | stsNotificationBan | pecuniary
  | authorisationWithdrawal
  deriving DecidableEq, Repr

/-- Art. 32(2): the measure is available for the infringement; points (d) and (h) are limited. -/
def Measure.available (i : Infringement) : Measure → Bool
  | .stsNotificationBan => i == .stsRequirements || i == .misleadingNotification
  | .authorisationWithdrawal => i == .thirdPartyChanges
  | _ => true

/-- Art. 32(1): sanctions apply in case of negligence or intentional infringement. -/
def sanctionable (negligentOrIntentional : Bool) : Bool := negligentOrIntentional

/-- Art. 32(2)(e) and (f): natural or legal person. -/
inductive Person where
  | natural | legal
  deriving DecidableEq, Repr

/-- Art. 32(2)(e) and (f): EUR 5 000 000. -/
def fixedCeiling : Nat := eur 5000000

/-- Art. 32(2)(f): 10 % of total annual net turnover, in basis points. -/
def turnoverCapBps : Nat := 1000

/-- Art. 32(2)(e) and (f): the ceiling before point (g). -/
def baseCeiling : Person → Nat → Nat
  | .natural, _ => fixedCeiling
  | .legal, turnover => max fixedCeiling (turnover * turnoverCapBps / 10000)

/-- Art. 32(2)(e) to (g): reference maximum pecuniary sanction, at least twice the benefit. -/
def maxPecuniary (p : Person) (turnover benefit : Nat) : Nat :=
  max (baseCeiling p turnover) (2 * benefit)

/-- Art. 32(2)(e) and (f): never below EUR 5 000 000. -/
theorem maxPecuniary_ge_fixed (p : Person) (t b : Nat) : fixedCeiling ≤ maxPecuniary p t b := by
  cases p <;> simp only [maxPecuniary, baseCeiling] <;> omega

/-- Art. 32(2)(g): at least twice the benefit, even above points (e) and (f). -/
theorem maxPecuniary_ge_benefit (p : Person) (t b : Nat) : 2 * b ≤ maxPecuniary p t b := by
  simp only [maxPecuniary]; omega

/-- Art. 32(2)(f): the ceiling of a legal person grows with turnover. -/
theorem maxPecuniary_mono_turnover (t₁ t₂ b : Nat) (h : t₁ ≤ t₂) :
    maxPecuniary .legal t₁ b ≤ maxPecuniary .legal t₂ b := by
  have : t₁ * turnoverCapBps / 10000 ≤ t₂ * turnoverCapBps / 10000 := by
    simp only [turnoverCapBps]; omega
  simp only [maxPecuniary, baseCeiling]; omega

/-- Art. 32(2)(e) and (f): a legal person's ceiling is never below a natural person's. -/
theorem legal_ge_natural (t b : Nat) : maxPecuniary .natural t b ≤ maxPecuniary .legal t b := by
  simp only [maxPecuniary, baseCeiling]; omega

end EuLaw.Finance.Securitisation
