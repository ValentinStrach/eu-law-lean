import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Competition.MergerProcedure

/-!
# Regulation (EU) 2023/1114 on markets in crypto-assets (MiCA) and Regulation (EU) 2023/2859
# establishing the European single access point (ESAP)

## MiCA: sources and status on 10 December 2026

Source: OJ L 150, 9.6.2023, p. 40,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32023R1114>. Text checked against
the latest consolidated version 02023R1114-20240109 (CELLAR, retrieved 10 December 2026), which
incorporates:

* M1 Regulation (EU) 2023/2869 (ESAP omnibus), Art. 18: new Art. 110a (submission to ESAP from
  10 January 2030);
* corrigenda 32023R1114R(01) to R(06) (e.g. Arts. 45(4), 92(2) and 111(1) third subparagraph).

CELLAR lists no other amending act. The Commission's market integration and supervision package of
4 December 2025 (procedure 2025/0383(COD)) would transfer the authorisation and supervision of
crypto-asset service providers (CASPs) to ESMA; it is a pending proposal on 10 December 2026 and is
not modelled. The Art. 140 review (consultation 2026, ESMA response of 30 September 2026) has not
yet produced a proposal.

In force since 29 June 2023 (twentieth day after publication on 9 June 2023, Art. 149(1)).
Art. 149: Titles III (asset-referenced tokens) and IV (e-money tokens) apply from 30 June 2024; the
rest from 30 December 2024; the empowerments listed in Art. 149(4) from 29 June 2023. The CASP
transitional period of Art. 143(3) ended on 1 July 2026 (earlier where a Member State shortened it),
so on 10 December 2026 no CASP may operate under grandfathering.

## Modelled provisions (MiCA)

* Art. 2: scope (excluded persons, unique non-fungible crypto-assets, Art. 2(4) instruments) and the
  three categories of Art. 3(1)(5) to (7): e-money tokens (EMT), asset-referenced tokens (ART),
  other crypto-assets.
* Title II (Arts. 4, 5, 8, 10, 13): offers to the public of other crypto-assets: the Art. 4(3)
  exclusions (free offers, mining rewards, existing utility tokens, limited networks with the
  EUR 1 000 000 notification), the Art. 4(2) white paper exemptions (fewer than 150 persons per
  Member State, at most EUR 1 000 000 over 12 months, qualified investors), loss of all exemptions
  when admission to trading is announced (Art. 4(4)), voluntary white papers (Art. 4(8)); the
  20 working day notification (Art. 8(5)); publication of results (Art. 10(1)); the 14 day right
  of withdrawal and reimbursement (Art. 13).
* Title III (ARTs): authorisation and its exemptions (Art. 16(2): EUR 5 000 000 average outstanding
  value, qualified investors), the Arts. 20-21 timeline, reporting above EUR 100 000 000 (Art. 22),
  the means-of-exchange cap (Art. 23: 1 million transactions and EUR 200 000 000 per day, the
  highest estimate, 40 working day plan), own funds (Art. 35: EUR 350 000, 2 % of the reserve, a
  quarter of fixed overheads; add-ons of up to 20 % and of 20 % to 40 %), reserve coverage and
  deposit minima (Art. 36(4)(d), (7), Art. 45(7)(b)), redemption at no fee and the interest ban
  (Arts. 39, 40), significance (Art. 43: at least three of seven criteria, 10 million holders,
  EUR 5 000 000 000, 2.5 million transactions and EUR 500 000 000; first report or two consecutive
  reports), EBA procedure periods, significant issuers' 3 % (Art. 45(5)).
* Title IV (EMTs): authorisation (Art. 48), issuance and redemption at par without fee (Art. 49),
  the 30 % deposit rule (Art. 54), significance (Art. 56) with the 80 % national derogation
  (Art. 56(7), 57(5)), Art. 58(3) extension of the cap to non-Union currencies.
* Title V (CASPs): the ten services (Art. 3(1)(16)), authorisation routes (Art. 59), notification
  by financial entities and the MiFID equivalences (Art. 60), reverse solicitation (Art. 61), the
  Art. 63 timeline, cross-border start (Art. 65(4)), prudential requirements with Annex IV classes
  (EUR 50 000 / 125 000 / 150 000) and the insurance policy (Art. 67), significant CASPs
  (Art. 85: 15 million active users).
* Title VI (market abuse): scope (Art. 86), inside information (Art. 87), delayed disclosure
  (Art. 88(2)), insiders (Art. 89(5)), administrative fines (Art. 111(2), (3), (5)) and EBA fines
  and periodic penalty payments (Arts. 131, 132).
* Art. 143: transitional measures (offers ended before 30 December 2024, legacy admitted
  crypto-assets with white papers by 31 December 2027, CASP grandfathering to 1 July 2026 or a
  shorter national period, legacy ART issuers).

## ESAP (Regulation (EU) 2023/2859): sources and status

Source: OJ L, 2023/2859, 20.12.2023; consolidated version 02023R2859-20260702 (CELLAR, retrieved
10 December 2026), incorporating M1 Directive (EU) 2024/1760 (CSDDD, Annex Part B point 17) and M2
Regulation (EU) 2024/3005 (ESG rating activities, Annex Part A point 20, applicable from
2 July 2026). In force since 9 January 2024 (Art. 15). ESAP's operation is phased by the sectoral
acts as amended by Regulation (EU) 2023/2869 and Directive (EU) 2023/2864:

* phase 1, from 10 July 2026: Short Selling Regulation, Prospectus Regulation, Transparency
  Directive (ESMA launched the data collection on 10 July 2026);
* phase 2, from 10 January 2028: e.g. credit rating agencies, EuVECA, EuSEF, MAR, PRIIPs,
  benchmarks, PEPP, SFDR, UCITS, Accounting Directive;
* phase 3, from 10 January 2030: e.g. CRR, Audit Regulation, MiFIR, ELTIF, SFTR, MMF, IFR, MiCA
  (Art. 110a), EuGB, CRD, BRRD, MiFID II, Solvency II, AIFMD, IDD, IORP II, IFD, covered bonds,
  takeover bids, shareholder rights, statutory audit, financial conglomerates.

Correction to the brief: "phases 10 July 2027 / 2028 / 2030" mixes up two schedules. 10 July 2027
is the date by which ESMA must establish ESAP (Art. 1(1)); 10 July 2028 is the deadline for the
machine translation and notification functions (Art. 7(2)); the submission phases are 10 July
2026, 10 January 2028 and 10 January 2030. Voluntary submissions are possible from
10 January 2030 (Art. 3(1)). CSDDD and the ESG rating Regulation set their own dates and are not
in the phase table.

Modelled (ESAP): the dates; phase per sectoral act; Art. 1(2) (no submission before the sectoral
application date); data formats and automated validations (Art. 2(3), (4), Art. 5(1)(c), (2),
(3)); retention (Art. 5(1)(g): at least 10 years, personal data at most 5 years; historical
information at most 5 years, Art. 5(12)); historical information (Art. 2(9)); free access and
cost-based fees (Art. 8); availability of at least 97 % per month (Art. 11(1)(c)); review and
postponement by at most 36 months (Arts. 13, 14).

## Conventions and assumptions

* Amounts are natural numbers of euros; percentages are exact natural number arithmetic, rounding
  down (2 % of `r` is `r * 2 / 100`). Thresholds "higher than" are strict, "never exceeds" is `≤`,
  "at least" is `≥`.
* Working day periods use `EuLaw.Competition.MergerProcedure.addWorkingDays` (Reg 1182/71: the
  period starts on the next working day). "At least 20 working days before" publication (Art. 8(5))
  is read as: the 20th working day after the notification ends before the publication day.
* The 14 day periods of Art. 13 are calendar day periods under Reg 1182/71 Art. 3.
* Art. 143(3) "until 1 July 2026": 1 July 2026 is the last day of grandfathering (ESMA statement
  ESMA75-113276571-1679).
* Art. 111(3) and (5)(j) list a fixed amount and a turnover percentage; the national maximum must
  reach both, so it is modelled as the higher of the two, and also at least the profit multiple
  (Art. 111(2)(c), (5)(h)). Art. 131(3), (4): likewise the higher of the turnover percentage and
  twice the profit.
* Art. 23(2): "whichever is higher" is applied separately to the number and to the value of
  transactions.
-/

namespace EuLaw.Finance.MiCA

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEndDate)
open EuLaw.Competition.MergerProcedure (addWorkingDays)

/-! ## Dates (Arts. 143, 149) -/

/-- Art. 149(1): entry into force, twentieth day after publication on 9 June 2023. -/
def entryIntoForce : Date := ⟨2023, 6, 29⟩
/-- Art. 149(3): Titles III and IV apply from 30 June 2024. -/
def tokenTitlesApplication : Date := ⟨2024, 6, 30⟩
/-- Art. 149(2): general date of application. -/
def application : Date := ⟨2024, 12, 30⟩
/-- Art. 143(3): last day of the CASP transitional period. -/
def caspTransitionEnd : Date := ⟨2026, 7, 1⟩
/-- Art. 143(2)(b): legacy admitted crypto-assets need a white paper by this date. -/
def legacyWhitePaperDeadline : Date := ⟨2027, 12, 31⟩
/-- Art. 110a(1), (4) (inserted by Reg 2023/2869): submission to ESAP from this date. -/
def esapSubmission : Date := ⟨2030, 1, 10⟩

/-- Which rules of MiCA apply on a given day (Art. 149). -/
inductive Stage where
  | notInForce
  | inForceNotApplicable
  | tokenTitlesOnly
  | full
  deriving DecidableEq, Repr

def stage (d : Date) : Stage :=
  if d < entryIntoForce then .notInForce
  else if d < tokenTitlesApplication then .inForceNotApplicable
  else if d < application then .tokenTitlesOnly
  else .full

/-- On 10 December 2026 MiCA applies in full. -/
theorem stage_10_december_2026 : stage ⟨2026, 12, 10⟩ = .full := by decide

/-- The ART and EMT titles applied six months before the rest. -/
theorem stage_july_2024 : stage ⟨2024, 7, 1⟩ = .tokenTitlesOnly := by decide

/-! ## Scope and categories (Arts. 2 and 3) -/

/-- Art. 2(2): persons to which MiCA does not apply. -/
inductive ExcludedPerson where
  | intraGroupOnly
  | insolvencyAdministrator
  | centralBankOrPublicAuthority
  | eib
  | efsfOrEsm
  | publicInternationalOrganisation
  deriving DecidableEq, Repr

/-- How a token purports to keep a stable value (Art. 3(1)(6), (7)). -/
inductive Stabilisation where
  /-- No stable value claimed. -/
  | none
  /-- References the value of one official currency. -/
  | oneOfficialCurrency
  /-- References another value or right or a combination, including several currencies. -/
  | otherReference
  deriving DecidableEq, Repr

/-- The features of a crypto-asset relevant to its category. -/
structure Token where
  /-- Art. 2(3): unique and not fungible with other crypto-assets. -/
  uniqueNonFungible : Bool
  /-- Art. 2(4): qualifies as a financial instrument, deposit, funds (other than an EMT),
      securitisation position, insurance, pension or social security product. -/
  excludedInstrument : Bool
  stabilisation : Stabilisation
  deriving DecidableEq, Repr

inductive Category where
  | outOfScope
  | emt
  | art
  | other
  deriving DecidableEq, Repr

/-- Art. 2(3), (4) and Art. 3(1)(6), (7): the category of a crypto-asset. -/
def classify (t : Token) : Category :=
  if t.uniqueNonFungible || t.excludedInstrument then .outOfScope
  else match t.stabilisation with
    | .oneOfficialCurrency => .emt
    | .otherReference => .art
    | .none => .other

/-- A token referencing a basket of currencies is an ART, never an EMT (Art. 3(1)(6), (7)). -/
theorem basket_is_art (t : Token) (h1 : t.uniqueNonFungible = false)
    (h2 : t.excludedInstrument = false) (h3 : t.stabilisation = .otherReference) :
    classify t = .art := by
  simp [classify, h1, h2, h3]

/-- An EMT references exactly one official currency. -/
theorem emt_iff (t : Token) : classify t = .emt ↔
    t.uniqueNonFungible = false ∧ t.excludedInstrument = false ∧
      t.stabilisation = .oneOfficialCurrency := by
  cases h1 : t.uniqueNonFungible <;> cases h2 : t.excludedInstrument <;>
    cases h3 : t.stabilisation <;> simp [classify, h1, h2, h3]

/-- A financial instrument stays under MiFID even if it is a stablecoin (Art. 2(4)(a)). -/
theorem financial_instrument_out_of_scope (t : Token) (h : t.excludedInstrument = true) :
    classify t = .outOfScope := by
  simp [classify, h]

/-! ## Title II: offers of other crypto-assets (Arts. 4 to 15) -/

/-- An offer to the public of a crypto-asset other than an ART or EMT. -/
structure Offer where
  offerorIsLegalPerson : Bool
  /-- Largest number of persons acting on own account addressed in one Member State. -/
  maxOffereesPerMemberState : Nat
  /-- Total consideration in the Union over the 12 months from the start of the offer (EUR). -/
  consideration12m : Nat
  qualifiedInvestorsOnly : Bool
  /-- Art. 4(3)(a): offered for free ... -/
  free : Bool
  /-- ... unless personal data, fees or other benefits are given in exchange (Art. 4(3) second
      subparagraph). -/
  personalDataOrFees : Bool
  /-- Art. 4(3)(b): created as a reward for maintaining the ledger or validating transactions. -/
  validationReward : Bool
  /-- Art. 4(3)(c): utility token for a good or service that exists or is in operation. -/
  utilityExisting : Bool
  /-- Art. 4(3)(d): usable only in a limited network of merchants. -/
  limitedNetwork : Bool
  /-- Art. 4(4): the offeror makes known its intention to seek admission to trading. -/
  announcesAdmission : Bool
  /-- Art. 4(8): a white paper is drawn up voluntarily. -/
  voluntaryWhitePaper : Bool
  deriving DecidableEq, Repr

namespace Offer

/-- One million euros, the Art. 4(2)(b) and 4(3) third subparagraph threshold. -/
def oneMillion : Nat := 1000000

/-- Art. 4(3)(a) with its second subparagraph. -/
def reallyFree (o : Offer) : Bool := o.free && !o.personalDataOrFees

/-- Art. 4(3) and (4): Title II does not apply. -/
def excludedFromTitleII (o : Offer) : Bool :=
  !o.announcesAdmission &&
    (o.reallyFree || o.validationReward || o.utilityExisting || o.limitedNetwork)

/-- Art. 4(3), (4), (8): Title II applies to the offer. -/
def titleIIApplies (o : Offer) : Bool := !o.excludedFromTitleII || o.voluntaryWhitePaper

/-- Art. 4(2), (4): the white paper exemptions. -/
def smallOfferExempt (o : Offer) : Bool :=
  !o.announcesAdmission &&
    (decide (o.maxOffereesPerMemberState < 150) || decide (o.consideration12m ≤ oneMillion) ||
      o.qualifiedInvestorsOnly)

/-- Art. 4(1)(b) to (d): a white paper must be drawn up, notified and published. -/
def whitePaperRequired (o : Offer) : Bool :=
  (o.titleIIApplies && !o.smallOfferExempt) || o.voluntaryWhitePaper

/-- Art. 4(1)(a): only a legal person may make the offer (where Title II applies). -/
def offerorEligible (o : Offer) : Bool := !o.titleIIApplies || o.offerorIsLegalPerson

/-- Art. 4(3) third subparagraph: limited network offers above EUR 1 000 000 in a 12-month period
    must be notified to the competent authority. -/
def limitedNetworkNotification (o : Offer) : Bool :=
  o.limitedNetwork && decide (o.consideration12m > oneMillion)

end Offer

/-- Art. 4(4): announcing an admission to trading removes every exemption. -/
theorem announce_requires_whitePaper (o : Offer) (h : o.announcesAdmission = true) :
    o.whitePaperRequired = true := by
  simp [Offer.whitePaperRequired, Offer.titleIIApplies, Offer.excludedFromTitleII,
    Offer.smallOfferExempt, h]

/-- Art. 4(2)(b): an offer of exactly EUR 1 000 000 is exempt from the white paper, whatever
    the number of offerees. -/
theorem one_million_exempt (o : Offer) (h1 : o.announcesAdmission = false)
    (h2 : o.consideration12m = 1000000) : o.smallOfferExempt = true := by
  simp [Offer.smallOfferExempt, Offer.oneMillion, h1, h2]

/-- The exemptions are alternatives: a large offer to 149 persons per Member State is exempt. -/
theorem fewer_than_150_exempt (o : Offer) (h1 : o.announcesAdmission = false)
    (h2 : o.maxOffereesPerMemberState ≤ 149) : o.smallOfferExempt = true := by
  simp [Offer.smallOfferExempt, h1]; omega

/-- An airdrop against personal data is not "free" (Art. 4(3) second subparagraph). -/
theorem airdrop_for_data_not_free (o : Offer) (h : o.personalDataOrFees = true) :
    o.reallyFree = false := by
  simp [Offer.reallyFree, h]

/-- Art. 8(5): the white paper is notified at least 20 working days before publication. -/
def notificationTimely (hol : List Date) (notification publication : Date) : Bool :=
  decide (addWorkingDays hol notification.toDays 20 < publication.toDays)

/-- Art. 10(1): results of a time-limited offer within 20 working days of the subscription end. -/
def resultsDeadline (hol : List Date) (subscriptionEnd : Date) : Date :=
  Date.ofDays (addWorkingDays hol subscriptionEnd.toDays 20)

/-- Art. 13: does a retail holder have a right of withdrawal? -/
def withdrawalRight (retail admittedBeforePurchase : Bool) : Bool :=
  retail && !admittedBeforePurchase

/-- Art. 13(1): the withdrawal period of 14 calendar days from the agreement (Reg 1182/71). -/
def withdrawalEnd (hol : List Date) (agreement : Date) : Date :=
  periodEndDate hol agreement (.days 14)

/-- Art. 13(5): a withdrawal after the end of a time-limited subscription period is excluded. -/
def withdrawalOpen (hol : List Date) (agreement : Date) (subscriptionEnd : Option Date)
    (d : Date) : Bool :=
  decide (d ≤ withdrawalEnd hol agreement) &&
    (match subscriptionEnd with | some e => decide (d ≤ e) | none => true)

/-- Art. 13(2): reimbursement within 14 days of being informed. -/
def reimbursementDeadline (hol : List Date) (informed : Date) : Date :=
  periodEndDate hol informed (.days 14)

/-! ## Title III: asset-referenced tokens -/

/-- Art. 16(2)(a): EUR 5 000 000 average outstanding value over 12 months. -/
def artSmallIssuerThreshold : Nat := 5000000

/-- Art. 16(1), (2): authorisation (or the credit institution route of Art. 17) is required. -/
def artAuthorisationRequired (avgOutstanding12m : Nat) (linkedToExemptNetwork qualifiedOnly : Bool) :
    Bool :=
  !((decide (avgOutstanding12m ≤ artSmallIssuerThreshold) && !linkedToExemptNetwork) ||
    qualifiedOnly)

/-- The exemption is at most EUR 5 000 000: any larger issuer must be authorised. -/
theorem art_authorisation_above_threshold (v : Nat) (h : v > 5000000) :
    artAuthorisationRequired v false false = true := by
  have : ¬ v ≤ 5000000 := by omega
  simp [artAuthorisationRequired, artSmallIssuerThreshold, this]

/-- Arts. 20 and 21: the latest day for the authorisation decision on an ART application, given
    the day the application is complete, the suspension (capped at 20 working days, Art. 20(3)) and
    the day the EBA, ESMA and ECB opinions are received: the draft decision comes within 60
    working days; the opinions within 20 more; the decision within 25 working days of them. -/
def artDraftDecisionDeadline (hol : List Date) (complete : Date) (suspension : Nat) : Nat :=
  addWorkingDays hol complete.toDays (60 + min suspension 20)

def artDecisionDeadline (hol : List Date) (opinionsReceived : Date) : Nat :=
  addWorkingDays hol opinionsReceived.toDays 25

/-- Art. 20(3): no suspension can push the draft decision beyond 80 working days. -/
theorem artDraftDecision_bounded (hol : List Date) (c : Date) (s : Nat) :
    artDraftDecisionDeadline hol c s ≤ addWorkingDays hol c.toDays 80 :=
  EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol _ (by omega)

/-- Art. 22(1): quarterly reporting for ARTs with an issue value above EUR 100 000 000. -/
def quarterlyReporting (issueValue : Nat) : Bool := decide (issueValue > 100000000)

/-- Art. 23(2): the competent authority uses the highest of the issuer's, its own and the
    central bank's estimates (number, value per day). -/
def assessedUse (issuer own centralBank : Nat × Nat) : Nat × Nat :=
  (max issuer.1 (max own.1 centralBank.1), max issuer.2 (max own.2 centralBank.2))

/-- Art. 23(1): the means-of-exchange cap: more than 1 million transactions and more than
    EUR 200 000 000 per day, both. -/
def exchangeCapReached (u : Nat × Nat) : Bool :=
  decide (u.1 > 1000000) && decide (u.2 > 200000000)

/-- Art. 23(1)(b): plan within 40 working days of reaching the threshold. -/
def capPlanDeadline (hol : List Date) (reached : Date) : Date :=
  Date.ofDays (addWorkingDays hol reached.toDays 40)

/-- The issuer cannot escape the cap by understating its use: if any estimate reaches it, the
    assessed use does. -/
theorem cap_highest_estimate (i o c : Nat × Nat) (h : exchangeCapReached c = true) :
    exchangeCapReached (assessedUse i o c) = true := by
  simp [exchangeCapReached, assessedUse] at *; omega

/-- Both limits are needed: many small payments alone do not trigger the cap. -/
theorem cap_needs_both : exchangeCapReached (5000000, 150000000) = false := by decide

/-- Art. 35(1) and Art. 45(5): the own funds requirement of an ART issuer, the highest of
    EUR 350 000, 2 % (3 % if significant) of the average reserve over six months, and a quarter of
    the fixed overheads of the preceding year. -/
def artOwnFunds (avgReserve fixedOverheads : Nat) (significant : Bool) : Nat :=
  max 350000 (max (avgReserve * (if significant then 3 else 2) / 100) (fixedOverheads / 4))

/-- Art. 35(3), (5): the competent authority may raise the reserve-based amount by up to 20 %
    (risk assessment) and must, after stress tests, set it between 20 % and 40 % higher. -/
def riskAddOnAllowed (pct : Nat) : Bool := decide (pct ≤ 20)
def stressAddOnAllowed (pct : Nat) : Bool := decide (20 ≤ pct) && decide (pct ≤ 40)

/-- The reserve-based amount raised by an add-on of `pct` %. -/
def reserveAmountWithAddOn (avgReserve : Nat) (significant : Bool) (pct : Nat) : Nat :=
  avgReserve * (if significant then 3 else 2) * (100 + pct) / 10000

/-- The floor of EUR 350 000 always applies. -/
theorem artOwnFunds_floor (r o : Nat) (s : Bool) : 350000 ≤ artOwnFunds r o s :=
  Nat.le_max_left _ _

/-- Significance never lowers own funds (2 % becomes 3 %). -/
theorem artOwnFunds_significant_ge (r o : Nat) : artOwnFunds r o false ≤ artOwnFunds r o true := by
  simp only [artOwnFunds, ↓reduceIte, Bool.false_eq_true]
  have : r * 2 / 100 ≤ r * 3 / 100 := Nat.div_le_div_right (by omega)
  omega

/-- More reserve, more own funds. -/
theorem artOwnFunds_mono_reserve (o : Nat) (s : Bool) {a b : Nat} (h : a ≤ b) :
    artOwnFunds a o s ≤ artOwnFunds b o s := by
  unfold artOwnFunds
  have : a * (if s then 3 else 2) / 100 ≤ b * (if s then 3 else 2) / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Art. 36(7): the reserve at market prices covers at least all holders' claims. -/
def reserveCovers (reserveValue claims : Nat) : Bool := decide (claims ≤ reserveValue)

/-- Art. 36(4)(d) and Art. 45(7)(b): deposits in credit institutions of at least 30 % (60 % for
    significant ARTs) of the amount referenced in each official currency. -/
def artDepositsSufficient (deposits referenced : Nat) (significant : Bool) : Bool :=
  decide (referenced * (if significant then 60 else 30) ≤ deposits * 100)

/-- Arts. 39(3), 49(6): redemption is free of charge (outside recovery measures of Art. 46). -/
def redemptionFee (_value : Nat) : Nat := 0

/-- Arts. 40, 50: any remuneration linked to holding time is prohibited interest. -/
def prohibitedInterest (linkedToHoldingPeriod : Bool) : Bool := linkedToHoldingPeriod

/-! ## Significance (Arts. 43, 44, 56, 57) -/

/-- The data for the seven Art. 43(1) criteria in one reporting period. -/
structure SignificanceData where
  holders : Nat
  valueIssued : Nat
  marketCap : Nat
  reserveSize : Nat
  txPerDay : Nat
  txValuePerDay : Nat
  /-- (d) the issuer is a DMA gatekeeper. -/
  gatekeeper : Bool
  /-- (e) significance on an international scale. -/
  international : Bool
  /-- (f) interconnectedness with the financial system. -/
  interconnected : Bool
  /-- (g) the issuer issues another ART or EMT and provides a crypto-asset service. -/
  otherTokenAndService : Bool
  deriving DecidableEq, Repr

namespace SignificanceData

def critHolders (d : SignificanceData) : Bool := decide (d.holders > 10000000)
def critValue (d : SignificanceData) : Bool :=
  decide (max d.valueIssued (max d.marketCap d.reserveSize) > 5000000000)
def critTransactions (d : SignificanceData) : Bool :=
  decide (d.txPerDay > 2500000) && decide (d.txValuePerDay > 500000000)

/-- Art. 43(1): the number of criteria met. -/
def criteriaMet (d : SignificanceData) : Nat :=
  [d.critHolders, d.critValue, d.critTransactions, d.gatekeeper, d.international,
    d.interconnected, d.otherTokenAndService].countP id

/-- Art. 43(2): at least three criteria. -/
def meets (d : SignificanceData) : Bool := decide (3 ≤ d.criteriaMet)

end SignificanceData

/-- Two consecutive reports both meeting the criteria (Art. 43(2)(b)). -/
def twoConsecutive : List SignificanceData → Bool
  | a :: b :: rest => (a.meets && b.meets) || twoConsecutive (b :: rest)
  | _ => false

/-- Art. 43(2), Art. 56(1): EBA classifies the token as significant on the first report after
    authorisation, or on any two consecutive reports (reports in chronological order). -/
def classifiedSignificant : List SignificanceData → Bool
  | [] => false
  | first :: rest => first.meets || twoConsecutive (first :: rest)

/-- A single later report never suffices: after a first report that fails, one isolated
    report meeting the criteria between two failing ones does not lead to classification. -/
theorem isolated_report_insufficient (a b c : SignificanceData) (ha : a.meets = false)
    (hc : c.meets = false) : classifiedSignificant [a, b, c] = false := by
  simp [classifiedSignificant, twoConsecutive, ha, hc]

/-- Art. 43 procedure: 20 working days for observations, final decision within 60 working days
    of the draft notification, transfer of supervision to EBA within 20 working days. -/
def eBAFinalDecisionDeadline (hol : List Date) (draftNotified : Date) : Date :=
  Date.ofDays (addWorkingDays hol draftNotified.toDays 60)
def supervisionTransferDeadline (hol : List Date) (decisionNotified : Date) : Date :=
  Date.ofDays (addWorkingDays hol decisionNotified.toDays 20)

/-- Art. 56(7), Art. 57(5): a significant EMT denominated in a non-euro Member State currency
    stays with the national authority if at least 80 % of holders and of transaction volume are
    in the home Member State. -/
def emtStaysNational (memberStateCurrencyNotEuro : Bool) (holdersPct volumePct : Nat) : Bool :=
  memberStateCurrencyNotEuro && decide (80 ≤ holdersPct) && decide (80 ≤ volumePct)

/-- A euro EMT that is significant always moves to EBA supervision. -/
theorem euro_emt_to_eba (h v : Nat) : emtStaysNational false h v = false := rfl

/-! ## Title IV: e-money tokens -/

/-- Art. 48(1): issuer authorised as a credit institution or e-money institution. -/
inductive EmtIssuer where
  | creditInstitution
  | emoneyInstitution
  | other
  deriving DecidableEq, Repr

def mayIssueEmt : EmtIssuer → Bool
  | .creditInstitution | .emoneyInstitution => true
  | .other => false

/-- Art. 48(6): notify the intention at least 40 working days before the offer. -/
def emtNotificationTimely (hol : List Date) (notification offer : Date) : Bool :=
  decide (addWorkingDays hol notification.toDays 40 ≤ offer.toDays)

/-- Art. 49(3), (4): issuance and redemption at par: the amount paid on redemption equals the
    monetary value held (the issuer receives that amount on issuance). -/
def emtRedemptionAmount (unitsHeld : Nat) : Nat := unitsHeld

/-- Art. 54(a): at least 30 % of the funds received deposited in separate accounts in credit
    institutions. -/
def emtDepositsSufficient (deposits fundsReceived : Nat) : Bool :=
  decide (fundsReceived * 30 ≤ deposits * 100)

/-- Art. 58(1)(b): an e-money institution issuing a significant EMT is subject to Art. 35 with
    the 3 % of Art. 45(5), instead of the e-money capital rules. -/
def significantEmtOwnFunds (avgReserve fixedOverheads : Nat) : Nat :=
  artOwnFunds avgReserve fixedOverheads true

/-- Art. 58(3): the Art. 23 cap applies to EMTs in a currency that is not a Member State's. -/
def emtCapApplies (memberStateCurrency : Bool) : Bool := !memberStateCurrency

/-! ## Title V: crypto-asset service providers -/

/-- Art. 3(1)(16): the ten crypto-asset services. -/
inductive Service where
  | custody
  | tradingPlatform
  | exchangeForFunds
  | exchangeForCrypto
  | execution
  | placing
  | receptionTransmission
  | advice
  | portfolioManagement
  | transfer
  deriving DecidableEq, Repr

/-- Annex IV: the class required by one service. -/
def Service.classLevel : Service → Nat
  | .tradingPlatform => 3
  | .custody | .exchangeForFunds | .exchangeForCrypto => 2
  | _ => 1

/-- Annex IV: the class of a CASP authorised for the given services (0 if none). -/
def caspClass (services : List Service) : Nat :=
  services.foldr (fun s acc => max s.classLevel acc) 0

/-- Annex IV: permanent minimum capital by class. -/
def minCapital : Nat → Nat
  | 0 => 0
  | 1 => 50000
  | 2 => 125000
  | _ => 150000

/-- Art. 67(1): prudential safeguards of at least the higher of the Annex IV amount and a quarter
    of the fixed overheads of the preceding year (Art. 67(2): projected overheads in the first
    year). -/
def caspPrudential (services : List Service) (fixedOverheads : Nat) : Nat :=
  max (minCapital (caspClass services)) (fixedOverheads / 4)

theorem minCapital_mono {a b : Nat} (h : a ≤ b) : minCapital a ≤ minCapital b := by
  rcases a with _ | _ | _ | a <;> rcases b with _ | _ | _ | b <;> simp [minCapital] <;> omega

theorem minCapital_ge_three {n : Nat} (h : 3 ≤ n) : minCapital n = 150000 := by
  rcases n with _ | _ | _ | n <;> simp [minCapital] at * 

theorem caspClass_cons (s : Service) (l : List Service) :
    caspClass l ≤ caspClass (s :: l) := Nat.le_max_right _ _

/-- Adding a service never lowers the prudential requirement. -/
theorem caspPrudential_add_service (s : Service) (l : List Service) (o : Nat) :
    caspPrudential l o ≤ caspPrudential (s :: l) o := by
  unfold caspPrudential
  have := minCapital_mono (caspClass_cons s l)
  omega

/-- An exchange operating a trading platform needs at least EUR 150 000. -/
theorem trading_platform_150k (l : List Service) (o : Nat) :
    150000 ≤ caspPrudential (.tradingPlatform :: l) o := by
  have h : 3 ≤ caspClass (.tradingPlatform :: l) := Nat.le_max_left _ _
  unfold caspPrudential
  rw [minCapital_ge_three h]
  exact Nat.le_max_left _ _

/-- Art. 67(5): the insurance policy alternative. -/
structure InsurancePolicy where
  initialTermMonths : Nat
  cancellationNoticeDays : Nat
  authorisedInsurer : Bool
  thirdParty : Bool
  disclosedOnWebsite : Bool
  deriving DecidableEq, Repr

def InsurancePolicy.eligible (p : InsurancePolicy) : Bool :=
  decide (12 ≤ p.initialTermMonths) && decide (90 ≤ p.cancellationNoticeDays) &&
    p.authorisedInsurer && p.thirdParty && p.disclosedOnWebsite

/-- Art. 60: financial entities that may provide crypto-asset services on notification. -/
inductive FinancialEntity where
  | creditInstitution
  | csd
  | investmentFirm
  | marketOperator
  | emoneyInstitution
  | ucitsManagementCompany
  | aifm
  deriving DecidableEq, Repr

/-- MiFID II Annex I services and activities used for the Art. 60(3) equivalences. -/
inductive MiFIDService where
  | a1ReceptionTransmission
  | a2Execution
  | a3DealingOwnAccount
  | a4PortfolioManagement
  | a5InvestmentAdvice
  | a6a7UnderwritingPlacing
  | a8a9MtfOtf
  | b1Safekeeping
  | none
  deriving DecidableEq, Repr

/-- Art. 60(3)(a) to (h): the equivalent MiFID service. -/
def mifidEquivalent : Service → MiFIDService
  | .custody => .b1Safekeeping
  | .tradingPlatform => .a8a9MtfOtf
  | .exchangeForFunds | .exchangeForCrypto => .a3DealingOwnAccount
  | .execution => .a2Execution
  | .placing => .a6a7UnderwritingPlacing
  | .receptionTransmission => .a1ReceptionTransmission
  | .advice => .a5InvestmentAdvice
  | .portfolioManagement => .a4PortfolioManagement
  | .transfer => .none

/-- Art. 60(1) to (6): may the entity provide the service on notification? `mifidAuthorised` is the
    list of MiFID services of an investment firm; `fundServices` says whether a UCITS management
    company or AIFM is authorised for the equivalent portfolio management and non-core services;
    `ownEmt` whether an e-money institution acts on the EMTs it issues. -/
def mayProvideOnNotification (e : FinancialEntity) (s : Service) (mifidAuthorised : List MiFIDService)
    (fundServices ownEmt : Bool) : Bool :=
  match e with
  | .creditInstitution => true
  | .csd => s == .custody
  | .investmentFirm => mifidEquivalent s != .none && mifidAuthorised.contains (mifidEquivalent s)
  | .marketOperator => s == .tradingPlatform
  | .emoneyInstitution => ownEmt && (s == .custody || s == .transfer)
  | .ucitsManagementCompany | .aifm =>
      fundServices &&
        (s == .receptionTransmission || s == .advice || s == .portfolioManagement)

/-- Transfer services have no MiFID equivalent, so investment firms need a CASP authorisation for
    them (Art. 60(3) lists no equivalence). -/
theorem investment_firm_no_transfer (m : List MiFIDService) (f e : Bool) :
    mayProvideOnNotification .investmentFirm .transfer m f e = false := by
  simp [mayProvideOnNotification, mifidEquivalent]

/-- A market operator may only run a trading platform on notification. -/
theorem market_operator_only_platform (s : Service) (m : List MiFIDService) (f e : Bool)
    (h : mayProvideOnNotification .marketOperator s m f e = true) : s = .tradingPlatform := by
  simpa [mayProvideOnNotification] using h

/-- Art. 60(1) to (6): notification at least 40 working days before the first provision. -/
def art60NotificationTimely (hol : List Date) (notification start : Date) : Bool :=
  decide (addWorkingDays hol notification.toDays 40 ≤ start.toDays)

/-- Art. 59(1), Art. 61: how a person may lawfully provide crypto-asset services in the Union. -/
inductive Route where
  | caspAuthorisation
  | art60Notification
  | reverseSolicitation
  | none
  deriving DecidableEq, Repr

/-- Art. 61: reverse solicitation covers only a service initiated by the client at its own
    exclusive initiative, never after any solicitation in the Union, and never new types of
    crypto-assets or services (Art. 61(2)). -/
def reverseSolicitationApplies (thirdCountryFirm clientInitiated firmSolicited newProduct : Bool) :
    Bool :=
  thirdCountryFirm && clientInitiated && !firmSolicited && !newProduct

/-- Art. 63: CASP authorisation timeline. Acknowledgement within 5 working days, completeness
    within 25 working days of receipt, decision within 40 working days of a complete application,
    plus a suspension of at most 20 working days (Art. 63(12)); notification within 5 working
    days of the decision. -/
def caspCompletenessDeadline (hol : List Date) (receipt : Date) : Date :=
  Date.ofDays (addWorkingDays hol receipt.toDays 25)
def caspDecisionDeadline (hol : List Date) (complete : Date) (suspension : Nat) : Date :=
  Date.ofDays (addWorkingDays hol complete.toDays (40 + min suspension 20))

/-- Art. 63(12): the information request must come no later than the 20th working day. -/
def informationRequestTimely (hol : List Date) (complete request : Date) : Bool :=
  decide (request.toDays ≤ addWorkingDays hol complete.toDays 20)

/-- Art. 65(4): cross-border provision may begin on receipt of the home authority's information or
    at the latest on the 15th calendar day after submitting the information. -/
def crossBorderStart (submitted : Date) (informed : Option Date) : Date :=
  let latest := submitted.addDays 15
  match informed with
  | some i => if i ≤ latest then i else latest
  | none => latest

/-- The home authority cannot delay cross-border provision beyond 15 days. -/
theorem crossBorderStart_le (s : Date) (i : Option Date) :
    crossBorderStart s i ≤ s.addDays 15 := by
  unfold crossBorderStart
  cases i with
  | none => exact Nat.le_refl _
  | some i => dsimp only; split <;> first | assumption | exact Nat.le_refl _

/-- Art. 85(1): a CASP is significant with at least 15 million active users in the Union on
    average over the previous calendar year. -/
def significantCasp (avgDailyActiveUsers : Nat) : Bool := decide (15000000 ≤ avgDailyActiveUsers)

/-- Art. 85(2): notification within two months of reaching the threshold. -/
def significantCaspNotification (reached : Date) : Date := reached.addMonths 2

/-! ## Title VI: market abuse (Arts. 86 to 92) -/

/-- Art. 86(1): the market abuse rules concern crypto-assets admitted to trading or for which
    admission has been requested, on or off a trading platform, in the Union or elsewhere. -/
def marketAbuseScope (admitted requested : Bool) : Bool := admitted || requested

/-- Art. 87(1)(a): the elements of inside information. -/
structure Information where
  precise : Bool
  nonPublic : Bool
  relatesToIssuerOrAsset : Bool
  /-- Art. 87(4): a reasonable holder would likely use it for investment decisions. -/
  likelySignificantPriceEffect : Bool
  deriving DecidableEq, Repr

def Information.inside (i : Information) : Bool :=
  i.precise && i.nonPublic && i.relatesToIssuerOrAsset && i.likelySignificantPriceEffect

/-- Art. 88(2): disclosure may be delayed only if all three conditions are met. -/
def mayDelayDisclosure (prejudice notMisleading confidentiality : Bool) : Bool :=
  prejudice && notMisleading && confidentiality

/-- Art. 89(5): primary insiders. -/
inductive InsiderSource where
  | managementBody
  | capitalHolding
  | employmentOrDltRole
  | criminalActivity
  deriving DecidableEq, Repr

/-- Art. 89(5): the prohibition applies to primary insiders and to anyone who knows or ought to
    know the information is inside information. -/
def insiderProhibitionApplies (source : Option InsiderSource) (knowsOrOughtToKnow : Bool) : Bool :=
  source.isSome || knowsOrOughtToKnow

/-- Art. 89(1), (2): insider dealing: using inside information to acquire or dispose of the
    crypto-assets, or to cancel or amend an earlier order. -/
def insiderDealing (i : Information) (covered usesIt : Bool) : Bool :=
  i.inside && covered && usesIt

/-- Information already public cannot found insider dealing. -/
theorem public_info_no_insider_dealing (i : Information) (c u : Bool) (h : i.nonPublic = false) :
    insiderDealing i c u = false := by
  simp [insiderDealing, Information.inside, h]

/-! ## Penalties (Arts. 111, 131, 132) -/

/-- Art. 111(1): the groups of infringements. -/
inductive Infringement where
  /-- (a) Arts. 4 to 14. -/
  | titleII
  /-- (b) ART issuer obligations. -/
  | artIssuer
  /-- (c) EMT issuer obligations. -/
  | emtIssuer
  /-- (d) CASP obligations. -/
  | casp
  /-- (e) Art. 88, disclosure of inside information. -/
  | disclosure88
  /-- (e) Arts. 89 to 92, insider dealing, unlawful disclosure, manipulation, prevention. -/
  | abuse89to92
  deriving DecidableEq, Repr

/-- Art. 111(2)(d), (5)(i): minimum maximum fine for a natural person, given the profit gained or
    loss avoided (multiplied by 2, or by 3 for market abuse). -/
def maxFineNatural (i : Infringement) (profit : Nat) : Nat :=
  match i with
  | .disclosure88 => max 1000000 (3 * profit)
  | .abuse89to92 => max 5000000 (3 * profit)
  | _ => max 700000 (2 * profit)

/-- Art. 111(3), (5)(j): turnover percentage in per mille. -/
def turnoverPerMille : Infringement → Nat
  | .titleII => 30
  | .artIssuer | .emtIssuer => 125
  | .casp => 50
  | .disclosure88 => 20
  | .abuse89to92 => 150

def fixedLegal : Infringement → Nat
  | .disclosure88 => 2500000
  | .abuse89to92 => 15000000
  | _ => 5000000

def profitMultiple : Infringement → Nat
  | .disclosure88 | .abuse89to92 => 3
  | _ => 2

/-- Art. 111(2)(c), (3), (5)(h), (j): the national maximum fine for a legal person must reach at
    least this amount (turnover of the last approved, consolidated where applicable, accounts). -/
def maxFineLegal (i : Infringement) (turnover profit : Nat) : Nat :=
  max (max (fixedLegal i) (turnover * turnoverPerMille i / 1000)) (profitMultiple i * profit)

/-- The maximum for market manipulation reaches EUR 15 000 000, 15 % of turnover and three times
    the profit. -/
theorem abuse_fine_bounds (t p : Nat) :
    15000000 ≤ maxFineLegal .abuse89to92 t p ∧ t * 150 / 1000 ≤ maxFineLegal .abuse89to92 t p ∧
      3 * p ≤ maxFineLegal .abuse89to92 t p := by
  simp only [maxFineLegal, fixedLegal, turnoverPerMille, profitMultiple]; omega

/-- Issuer infringements (12.5 %) weigh more than CASP infringements (5 %) and Title II (3 %). -/
theorem issuer_fine_ge_casp (t p : Nat) :
    maxFineLegal .casp t p ≤ maxFineLegal .artIssuer t p ∧
      maxFineLegal .titleII t p ≤ maxFineLegal .casp t p := by
  simp only [maxFineLegal, fixedLegal, turnoverPerMille, profitMultiple]
  have h1 : t * 50 / 1000 ≤ t * 125 / 1000 := Nat.div_le_div_right (by omega)
  have h2 : t * 30 / 1000 ≤ t * 50 / 1000 := Nat.div_le_div_right (by omega)
  omega

/-- Art. 111(5)(f): a repeated infringement of Arts. 89 to 92 entails a management ban of at
    least 10 years. -/
def minRepeatBanYears (i : Infringement) (repeated : Bool) : Nat :=
  if i == .abuse89to92 && repeated then 10 else 0

/-- Art. 131(3), (4): EBA fines for issuers of significant ARTs (12.5 % of turnover) and EMTs
    (10 %), or twice the profit. -/
def ebaMaxFine (significantArt : Bool) (turnover profit : Nat) : Nat :=
  max (turnover * (if significantArt then 125 else 100) / 1000) (2 * profit)

/-- Art. 132(3): periodic penalty per day: 3 % of average daily turnover (legal persons) or 2 % of
    average daily income (natural persons). -/
def periodicPenaltyPerDay (naturalPerson : Bool) (avgDaily : Nat) : Nat :=
  avgDaily * (if naturalPerson then 2 else 3) / 100

/-- Art. 132(4): at most six months from notification of the decision. -/
def periodicPenaltyEnd (notified : Date) : Date := notified.addMonths 6

/-! ## Transitional measures (Art. 143) -/

/-- Art. 143(1): Arts. 4 to 15 do not apply to offers that ended before 30 December 2024. -/
def titleIIAppliesToOffer (offerEnd : Option Date) : Bool :=
  match offerEnd with
  | some e => decide (application ≤ e)
  | none => true

/-- Art. 143(3) second subparagraph: a Member State may only shorten the period. -/
def transitionEnd (nationalEnd : Option Date) : Date :=
  match nationalEnd with
  | some e => if e ≤ caspTransitionEnd then e else caspTransitionEnd
  | none => caspTransitionEnd

theorem transitionEnd_le (n : Option Date) : transitionEnd n ≤ caspTransitionEnd := by
  unfold transitionEnd
  cases n with
  | none => exact Nat.le_refl _
  | some e => dsimp only; split <;> first | assumption | exact Nat.le_refl _

/-- Art. 143(3): a CASP that provided services under national law before 30 December 2024 may
    continue until the end of the transitional period or the decision on its application,
    whichever is sooner. -/
def grandfathered (providedBefore : Bool) (nationalEnd : Option Date) (decision : Option Date)
    (d : Date) : Bool :=
  providedBefore && decide (d ≤ transitionEnd nationalEnd) &&
    (match decision with | some x => decide (d < x) | none => true)

/-- On 10 December 2026 grandfathering is over everywhere: an unauthorised CASP must have stopped. -/
theorem no_grandfathering_10_december_2026 (p : Bool) (n x : Option Date) :
    grandfathered p n x ⟨2026, 12, 10⟩ = false := by
  have h1 := transitionEnd_le n
  have h2 : caspTransitionEnd.toDays < (⟨2026, 12, 10⟩ : Date).toDays := by decide
  have h3 : ¬ ((⟨2026, 12, 10⟩ : Date) ≤ transitionEnd n) := fun h => by
    have h1' : (transitionEnd n).toDays ≤ caspTransitionEnd.toDays := h1
    have h' : (⟨2026, 12, 10⟩ : Date).toDays ≤ (transitionEnd n).toDays := h
    omega
  simp [grandfathered, h3]

/-- Art. 143(2)(b): trading platforms must ensure a white paper for legacy admitted crypto-assets. -/
def legacyWhitePaperDue (admittedBefore2025 : Bool) (d : Date) : Bool :=
  admittedBefore2025 && decide (legacyWhitePaperDeadline < d)

/-- Art. 143(4): ART issuers (not credit institutions) active before 30 June 2024 may continue if
    they applied before 30 July 2024, until the decision. -/
def legacyArtIssuer (activeBefore : Bool) (applied : Date) (decision : Option Date) (d : Date) :
    Bool :=
  activeBefore && decide (applied < ⟨2024, 7, 30⟩) &&
    (match decision with | some x => decide (d < x) | none => true)

/-! ## ESAP submission of MiCA information (Art. 110a) -/

/-- Art. 110a(1): inside information disclosed under Art. 88 must also be submitted to the
    collection body from 10 January 2030; Art. 110a(4): the registers of Arts. 109 and 110, with
    ESMA as collection body. -/
def esapSubmissionRequired (d : Date) : Bool := decide (esapSubmission ≤ d)

end EuLaw.Finance.MiCA

/-! # Regulation (EU) 2023/2859 (ESAP) -/

namespace EuLaw.Finance.ESAP

open EuLaw.Time

/-- Art. 15: entry into force, twentieth day after publication on 20 December 2023. -/
def entryIntoForce : Date := ⟨2024, 1, 9⟩
/-- Art. 1(1): ESMA establishes and operates ESAP by this date. -/
def establishment : Date := ⟨2027, 7, 10⟩
/-- Art. 7(2): machine translation and notification services. -/
def translationAndNotification : Date := ⟨2028, 7, 10⟩
/-- Art. 7(2): presentation of voluntary information; Art. 3(2): voluntary collection bodies. -/
def voluntaryReadiness : Date := ⟨2030, 1, 9⟩
/-- Art. 3(1): voluntary submissions possible from this date. -/
def voluntaryStart : Date := ⟨2030, 1, 10⟩
/-- Art. 13(1): Commission review report. -/
def reviewReport : Date := ⟨2029, 1, 10⟩

/-- The submission phases set by Regulation (EU) 2023/2869 and Directive (EU) 2023/2864. -/
inductive Phase where
  | one
  | two
  | three
  deriving DecidableEq, Repr

def Phase.start : Phase → Date
  | .one => ⟨2026, 7, 10⟩
  | .two => ⟨2028, 1, 10⟩
  | .three => ⟨2030, 1, 10⟩

/-- The Union acts of the Annex whose information goes to ESAP, with the phase in which their
    ESAP article (inserted by 2023/2869 or 2023/2864) applies. CSDDD 2024/1760 and the ESG rating
    Regulation 2024/3005 set their own dates and are left out. -/
inductive SectoralAct where
  -- phase 1
  | shortSelling | prospectus | transparency
  -- phase 2
  | creditRatingAgencies | euveca | eusef | mar | priips | benchmarks | pepp | sfdr | ucits
  | accounting
  -- phase 3
  | crr | auditRegulation | mifir | eltif | sftr | mmf | ifr | mica | euGreenBonds
  | financialConglomerates | takeoverBids | statutoryAudit | shareholderRights | solvencyII
  | aifmd | crd | brrd | mifid | idd | iorp | ifd | coveredBonds
  deriving DecidableEq, Repr

def SectoralAct.phase : SectoralAct → Phase
  | .shortSelling | .prospectus | .transparency => .one
  | .creditRatingAgencies | .euveca | .eusef | .mar | .priips | .benchmarks | .pepp | .sfdr
  | .ucits | .accounting => .two
  | _ => .three

/-- Art. 1(2): information is not submitted to collection bodies for ESAP before the sectoral
    application date. -/
def mandatorySubmissionPossible (a : SectoralAct) (d : Date) : Bool := decide (a.phase.start ≤ d)

/-- Art. 3(1): voluntary submission from 10 January 2030. -/
def voluntarySubmissionPossible (d : Date) : Bool := decide (voluntaryStart ≤ d)

/-- MiCA falls in the last phase, on the same day as voluntary submissions. -/
theorem mica_phase_three : SectoralAct.mica.phase.start = voluntaryStart := rfl

/-- Phase 1 collection started before ESAP must be publicly operational (10 July 2027). -/
theorem phase_one_before_establishment : Phase.one.start < establishment := by decide

/-- Art. 2(3), (4), Art. 5(1)(c): a submission and its automated validation. -/
structure Submission where
  /-- Art. 2(3): an open, machine-extractable, human-readable format. -/
  dataExtractable : Bool
  /-- The sectoral act requires a machine-readable format (e.g. ESEF/XBRL). -/
  machineReadableRequired : Bool
  machineReadable : Bool
  metadataComplete : Bool
  sealRequired : Bool
  sealed : Bool
  inScope : Bool
  manifestlyInappropriate : Bool
  deriving DecidableEq, Repr

namespace Submission

/-- Art. 5(1)(c)(i): the format check. -/
def formatOk (s : Submission) : Bool :=
  if s.machineReadableRequired then s.machineReadable else s.dataExtractable

/-- Art. 5(1)(c): all automated validations. -/
def validationsPass (s : Submission) : Bool :=
  s.formatOk && s.metadataComplete && (!s.sealRequired || s.sealed)

/-- Art. 5(3): the collection body shall reject a submission failing the validations. -/
def mustReject (s : Submission) : Bool := !s.validationsPass

/-- Art. 5(2): it may also reject manifestly inappropriate, abusive or out-of-scope information. -/
def mayReject (s : Submission) : Bool := s.mustReject || s.manifestlyInappropriate || !s.inScope

end Submission

/-- A PDF where XBRL is required is always rejected, whatever its metadata. -/
theorem wrong_format_rejected (s : Submission) (h1 : s.machineReadableRequired = true)
    (h2 : s.machineReadable = false) : s.mustReject = true := by
  simp [Submission.mustReject, Submission.validationsPass, Submission.formatOk, h1, h2]

/-- Art. 5(1)(g), (12): how many years information stays available on ESAP: at least 10, but at
    most 5 where the metadata flag personal data, and at most 5 for historical information
    (unless the sectoral act provides otherwise). -/
def retentionYears (personalData historical : Bool) : Nat :=
  if personalData || historical then 5 else 10

/-- Art. 2(9): historical information was made public no earlier than five years before the
    application date of the ESAP submission requirement. -/
def isHistorical (published applicationDate : Date) : Bool :=
  decide (published < applicationDate) && decide (applicationDate ≤ published.addMonths 60)

/-- Art. 8(4): users with free access in all cases. -/
inductive FreeUser where
  | unionBody | competentAuthority | essMember | escbMember | resolutionAuthority
  | nationalGovernment | researchEducationPressNgo | regulatoryUse
  deriving DecidableEq, Repr

/-- Art. 8(1), (2): access is free; fees only for high-cost or bulk services, never above ESMA's
    direct costs, and never for the Art. 8(4) users. -/
def feeLawful (fee directCost : Nat) (bulkOrHighCost : Bool) (freeUser : Option FreeUser) : Bool :=
  if freeUser.isSome || !bulkOrHighCost then fee == 0 else decide (fee ≤ directCost)

/-- Art. 11(1)(c): availability of at least 97 % of the time per month, excluding announced
    maintenance. -/
def availabilityOk (minutesUp minutesExclMaintenance : Nat) : Bool :=
  decide (minutesExclMaintenance * 97 ≤ minutesUp * 100)

/-- Art. 13(4): a postponement after the review is at most 36 months. -/
def postponementLawful (months : Nat) (severeDifficulties : Bool) : Bool :=
  severeDifficulties && decide (months ≤ 36)

/-- Art. 14(2): the delegated power lasts 12 months from publication of the review report. -/
def delegationEnd (reportPublished : Date) : Date := reportPublished.addMonths 12

/-- Art. 14(6): objection period of three months, extendable by three. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 3)

/-- Phase 3 information can be postponed at most to 10 January 2033. -/
theorem latest_phase_three (m : Nat) (h : postponementLawful m true = true) :
    m ≤ 36 := by
  simpa [postponementLawful] using h

end EuLaw.Finance.ESAP
