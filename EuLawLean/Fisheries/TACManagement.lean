import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Fisheries.Quotas
import EuLawLean.Fisheries.LandingObligation

/-!
# Regulation (EC) No 847/96: year-to-year management of TACs and quotas

Council Regulation (EC) No 847/96 of 6 May 1996 introducing additional conditions for
year-to-year management of TACs and quotas (OJ L 115, 9.5.1996, p. 3), ELI
<http://data.europa.eu/eli/reg/1996/847/oj>.

Source: consolidated version 01996R0847-20100101 (1 January 2010), retrieved from CELLAR on
11 December 2026, and the original OJ text (retrieved from CELLAR the same day) for the deleted
Art. 5. The only amending act recorded by CELLAR is M1, Council Regulation (EC) No 1224/2009
(OJ L 343, 22.12.2009, p. 1): its Art. 121(1) reads "In Regulation (EC) No 847/96, Article 5
shall be deleted", and its Art. 124 makes it apply from 1 January 2010 (of Art. 121, only
paras. 3 to 11 are deferred to 2011). Regulation (EU) No 1380/2013 (CFP) does not amend Regulation 847/96: its
Art. 15(9) adds, for stocks subject to the landing obligation, a separate year-to-year
flexibility of up to 10 % of permitted landings, to which Art. 105 of Regulation 1224/2009
applies (modelled in `EuLaw.Fisheries.LandingObligation`). The original OJ text of Regulation
1380/2013, read on CELLAR on the same day (not a consolidated version), does not mention
Regulation 847/96 outside the title of Regulation 1224/2009. Art. 21(4) of Regulation 2847/93,
to which Art. 1(2) refers, was read in its original OJ text on CELLAR on the same day.
Pending proposals were not checked against their text; none is modelled.

Units: quantities in kilograms. Percentages are compared exactly by cross multiplication. The
historical Art. 5(2) deduction is computed exactly in thousandths of a kilogram (overfishing in
tenths of a kilogram times a factor in hundredths), then rounded up to whole kilograms.

## Checked figures and rules

* Art. 1(1): precautionary TACs apply to stocks for which no scientifically-based evaluation of
  fishing possibilities is available specifically for the year in which the TACs are set;
  analytical TACs apply otherwise.
* Art. 1(2): permitted landings of a Member State are its quota allocated by the Council
  (Art. 8(4) of Regulation 3760/92) as modified by exchanges (Art. 9 of Regulation 3760/92), the
  compensation under Art. 21(4) of Regulation 2847/93, the quantities withheld under Art. 4(2)
  and the deductions under Art. 5.
* Art. 2: when fixing TACs the Council decides (first indent) which stocks are subject to a
  precautionary or an analytical TAC, on the basis of scientific advice; (second indent) the
  stocks to which Arts. 3 or 4 do not apply, on the basis of biological status and commitments
  with third countries; (third indent) the stocks subject to the Art. 5(2) deductions, on the
  basis of their biological status.
* Art. 3(1): when more than 75 % of a precautionary TAC has been utilised before 31 October of
  the year of application, a Member State with a quota for the stock may request an increase of
  the TAC, with supporting biological information and the magnitude of the revision; the
  Commission examines it within 20 working days and proposes an amendment to the Council if it
  finds it justified; the Member State is informed of the result.
* Art. 3(2): Member States may take catches up to 5 % in excess of permitted landings; those
  catches count as exceeding permitted landings for the Art. 5 deductions.
* Art. 3(3): when more than 75 % of a quota for a stock subject to a precautionary TAC has been
  utilised before 31 October, the Member State may request permission to land additional
  quantities, not exceeding 10 % of the appropriate quota; the Commission decides within 20
  working days (procedure of Art. 36 of Regulation 2847/93); the quantity granted counts as
  exceeding permitted landings for the Art. 5 deductions.
* Art. 4(1): Art. 3(2) and (3) also apply to stocks subject to an analytical TAC (Art. 3(1) does
  not).
* Art. 4(2): for stocks subject to an analytical TAC, except those referred to in Art. 5(2), a
  Member State may ask the Commission, before 31 October of the year of application of the quota,
  to withhold a maximum of 10 % of its quota to be transferred to the following year; the
  Commission adds the quantity withheld to the relevant quota.
* Art. 5 (original text, applicable from 1 January 1998 to 31 December 2009, deleted by
  Art. 121(1) of Regulation 1224/2009): (1) except for the Art. 5(2) stocks, all landings in
  excess of permitted landings are deducted from the quota of the same stock in the following
  year (factor 1.00); (2) for the stocks designated under the third indent of Art. 2, the
  deduction is graduated: the first 10 % times 1.00, the next 10 % up to 20 % in total times
  1.10, the next 20 % up to 40 % in total times 1.20, any further overfishing beyond 40 % times
  1.40; a deduction of overfishing times 1.00 applies in all cases of overfishing of 100 tonnes
  or less; an additional 3 % of the quantity fished in excess is deducted for each successive
  year in which permitted landings are overfished by more than 10 %; (3) without prejudice to
  Art. 21(4) of Regulation 2847/93 (not modelled).
* Art. 6: entry into force on 1 January 1997; Art. 5 applies from 1 January 1998.
* Case C-140/00 Commission v United Kingdom (14 November 2002), para. 38: Regulation 847/96
  came into force on 1 January 1997 and does not apply to the fishing years 1991 to 1996 (the
  5 % margin of Art. 3(2) could not be relied on for them).

## Assumptions

* Art. 5 is deleted, but Arts. 1(2), 2 (third indent), 3(2), 3(3) and 4(2) still refer to it.
  From 1 January 2010 those references are read as references to the deduction of quotas
  under Art. 105 of Regulation 1224/2009 (modelled in `EuLaw.Fisheries.Quotas`, in its current
  version with the table of Regulation 2015/812; the original 2010 table, which had an "up to
  5 %" band, is not modelled). The correlation table of Regulation 1224/2009 maps Art. 5 of
  Regulation 847/96 to Art. 106 (deduction of fishing effort), which does not fit quota
  overfishing; it is not followed here.
* "Stocks referred to in Article 5(2)" (Art. 4(2)) are those designated by the Council under the
  third indent of Art. 2; the designation is kept as an input after the deletion of Art. 5.
* Art. 2, second indent ("Articles 3 or 4 shall not apply"): two separate Council switches. For
  an analytical stock, Art. 3(2) and (3) apply only through Art. 4(1), so they are unavailable if
  either Art. 3 or Art. 4 is disapplied for it.
* "Before 31 October" is strict: on 31 October itself the condition fails. The utilisation
  threshold is checked at a date of the same year (the date the utilisation figure refers to).
  Art. 3(1) and (3) set no deadline for the request itself; Art. 4(2) does.
* "Its quota" (Art. 4(2)) and "the appropriate quota" (Art. 3(3)) are the quota allocated for
  the year, an input; whether the 10 % is computed on the allocated or on the adapted quota is
  left to the caller.
* Art. 1(2): exchanges received, compensation received and quantities carried in from the
  previous year under Art. 4(2) increase permitted landings; exchanges given, compensation
  deducted, quantities withheld for the following year and deductions reduce them (truncated at
  zero). Art. 21(4) of Regulation 2847/93 (original text) remedies the prejudice of a Member
  State whose fishing was halted before its quota was exhausted, possibly by deductions from the
  quota of the Member State which overfished, allocated to the prejudiced Member States; hence
  compensation works in both directions.
* The 20 working days of Arts. 3(1) and 3(3) run from the day the Commission receives the
  request (the text does not say), counted under Regulation 1182/71 with the holidays of the
  Commission.
* Art. 5(2) is applied band by band, as the words "the first 10 %, the next 10 %" say (unlike
  the current Art. 105 of Regulation 1224/2009, whose factor applies to the whole quantity).
  The 100-tonne rule "in all cases" also excludes the 3 % surcharge. The surcharge counts the
  number `n` of successive years, immediately preceding the year concerned, in which permitted
  landings were overfished by more than 10 %; it applies only if the year concerned is also
  overfished by more than 10 %, and only to Art. 5(2) stocks.
* The deduction regime is chosen by the date on which the deduction is operated: none before
  1 January 1998, Art. 5 from 1 January 1998 to 31 December 2009, Art. 105 of Regulation
  1224/2009 from 1 January 2010.
* Art. 3(2) and (3) are read as cumulative: a Member State may land the Art. 3(3) additional
  quantity and still use the 5 % margin of Art. 3(2), all of it counting as overfishing
  (`cumulative_not_one_for_one`).
-/

namespace EuLaw.Fisheries.TACManagement

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1(1) and Art. 2: kinds of TAC and Council decisions -/

/-- Art. 1(1): the two kinds of TAC. -/
inductive TacKind where
  /-- No scientifically-based evaluation specifically for the year. -/
  | precautionary
  /-- Otherwise. -/
  | analytical
  deriving DecidableEq, Repr

/-- Art. 1(1): the kind of TAC follows from whether a scientifically-based evaluation of fishing
    possibilities is available specifically for the year in which the TAC is set. -/
def tacKind (specificEvaluation : Bool) : TacKind :=
  if specificEvaluation then .analytical else .precautionary

/-- Art. 2: the decisions the Council takes for a stock when fixing TACs. -/
structure CouncilDecision where
  /-- First indent: precautionary or analytical TAC. -/
  kind : TacKind
  /-- Second indent: Art. 3 does not apply to the stock. -/
  art3Disapplied : Bool
  /-- Second indent: Art. 4 does not apply to the stock. -/
  art4Disapplied : Bool
  /-- Third indent: the stock is subject to the Art. 5(2) deductions. -/
  art5_2Stock : Bool
  deriving DecidableEq, Repr

/-- Art. 2, first indent, read with Art. 1(1): the kind chosen matches the scientific advice
    available for the year. -/
def CouncilDecision.consistent (c : CouncilDecision) (specificEvaluation : Bool) : Bool :=
  c.kind == tacKind specificEvaluation

/-- Art. 1(1): the two kinds are exclusive and exhaustive. -/
theorem tacKind_cases (e : Bool) :
    (tacKind e = .analytical ↔ e = true) ∧ (tacKind e = .precautionary ↔ e = false) := by
  cases e <;> simp [tacKind]

/-! ## Art. 1(2): permitted landings -/

/-- Art. 1(2): the elements of a Member State's permitted landings from a stock for a year. -/
structure QuotaAccount where
  /-- Quota allocated by the Council (Art. 8(4) of Regulation 3760/92). -/
  allocated : Nat
  /-- Quantities received in exchanges (Art. 9 of Regulation 3760/92). -/
  exchangedIn : Nat
  /-- Quantities given in exchanges. -/
  exchangedOut : Nat
  /-- Compensation received under Art. 21(4) of Regulation 2847/93. -/
  compensationIn : Nat
  /-- Quantities deducted under Art. 21(4) of Regulation 2847/93 to compensate others. -/
  compensationOut : Nat
  /-- Quantity withheld in the previous year and added under Art. 4(2), second subparagraph. -/
  carriedIn : Nat
  /-- Quantity withheld this year under Art. 4(2) for the following year. -/
  withheld : Nat
  /-- Deductions for overfishing (Art. 5; from 2010 Art. 105 of Regulation 1224/2009). -/
  deductions : Nat
  deriving DecidableEq, Repr

/-- Art. 1(2): permitted landings, in kilograms. -/
def QuotaAccount.permitted (a : QuotaAccount) : Nat :=
  a.allocated + a.exchangedIn + a.compensationIn + a.carriedIn
    - (a.exchangedOut + a.compensationOut + a.withheld + a.deductions)

/-- Art. 1(2) with Art. 4(2): a quantity carried in from the previous year adds to permitted
    landings one for one, when the reductions do not exceed the additions. -/
theorem permitted_carriedIn (a : QuotaAccount) (w : Nat)
    (h : a.exchangedOut + a.compensationOut + a.withheld + a.deductions ≤
      a.allocated + a.exchangedIn + a.compensationIn + a.carriedIn) :
    ({ a with carriedIn := a.carriedIn + w }).permitted = a.permitted + w := by
  simp only [QuotaAccount.permitted]; omega

/-- Art. 1(2): deductions never increase permitted landings. -/
theorem permitted_deductions_anti (a : QuotaAccount) (d : Nat) :
    ({ a with deductions := a.deductions + d }).permitted ≤ a.permitted := by
  simp only [QuotaAccount.permitted]; omega

/-! ## Common conditions of Arts. 3 and 4 -/

/-- Arts. 3(1), 3(3) and 4(2): 31 October of year `y`. -/
def october31 (y : Nat) : Date := ⟨y, 10, 31⟩

/-- Arts. 3(1), 3(3) and 4(2): the date `d` is in year `y` and strictly before 31 October. -/
def beforeOct31 (y : Nat) (d : Date) : Bool :=
  d.year == y && decide (d.toDays < (october31 y).toDays)

/-- Arts. 3(1) and 3(3): more than 75 % of `total` has been utilised. -/
def moreThan75 (utilised total : Nat) : Bool := decide (75 * total < utilised * 100)

/-- Arts. 3(1) and 3(3): the Commission's 20 working days, from day number `received`. -/
def commissionDeadline (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 20

/-- Arts. 3(1) and 3(3): the deadline is at least 20 calendar days after receipt. -/
theorem commissionDeadline_ge (hol : List Date) (r : Date) :
    r.toDays + 20 ≤ commissionDeadline hol r :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 20

/-- Arts. 3(1) and 3(3): a later request never has an earlier deadline. -/
theorem commissionDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    commissionDeadline hol a ≤ commissionDeadline hol b :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono_start hol h 20

/-! ## Art. 3(1): increase of a precautionary TAC -/

/-- Art. 3(1): a Member State's request for an increase of a TAC. -/
structure TacIncreaseRequest where
  /-- Year of application of the TAC. -/
  year : Nat
  /-- The TAC, in kilograms. -/
  tac : Nat
  /-- Quantity of the TAC utilised as at `asOf`. -/
  utilised : Nat
  /-- Date the utilisation figure refers to. -/
  asOf : Date
  /-- The requesting Member State has a quota for the stock. -/
  hasQuota : Bool
  /-- Relevant supporting biological information accompanies the request. -/
  biologicalInformation : Bool
  /-- The request indicates the magnitude of the revision. -/
  magnitudeIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1), with Art. 2 second indent and Art. 4(1): a Member State may request an increase
    of the TAC (precautionary TACs only). -/
def mayRequestTacIncrease (c : CouncilDecision) (r : TacIncreaseRequest) : Bool :=
  c.kind == .precautionary && !c.art3Disapplied && r.hasQuota &&
    moreThan75 r.utilised r.tac && beforeOct31 r.year r.asOf

/-- Art. 3(1), second sentence: the request is complete. -/
def TacIncreaseRequest.complete (r : TacIncreaseRequest) : Bool :=
  r.biologicalInformation && r.magnitudeIndicated

/-- Art. 3(1) and 4(1): no TAC increase request for an analytical TAC. -/
theorem no_tac_increase_analytical (c : CouncilDecision) (r : TacIncreaseRequest)
    (h : c.kind = .analytical) : mayRequestTacIncrease c r = false := by
  simp [mayRequestTacIncrease, h]

/-- Art. 3(1): no request when 75 % or less of the TAC has been utilised. -/
theorem no_tac_increase_at_75 (c : CouncilDecision) (r : TacIncreaseRequest)
    (h : r.utilised * 100 ≤ 75 * r.tac) : mayRequestTacIncrease c r = false := by
  have : moreThan75 r.utilised r.tac = false := by
    simp only [moreThan75, decide_eq_false_iff_not]; omega
  simp [mayRequestTacIncrease, this]

/-! ## Art. 3(2) and (3), Art. 4(1): margin and additional landings -/

/-- Art. 3(2) and (3) via Art. 4(1), with Art. 2 second indent: the stock may use them. -/
def art3_2_3Available (c : CouncilDecision) : Bool :=
  match c.kind with
  | .precautionary => !c.art3Disapplied
  | .analytical => !c.art3Disapplied && !c.art4Disapplied

/-- Art. 3(2): catches stay within 5 % in excess of permitted landings. -/
def withinMargin (permitted catches : Nat) : Bool := decide (catches * 100 ≤ 105 * permitted)

/-- Art. 3(2): the catches are allowed (margin available and respected). -/
def catchesAllowed (c : CouncilDecision) (permitted catches : Nat) : Bool :=
  if art3_2_3Available c then withinMargin permitted catches else decide (catches ≤ permitted)

/-- Art. 3(2), second sentence, and Art. 3(3), last sentence: the quantity counted as exceeding
    permitted landings for the deductions (the margin is not free). -/
def excess (permitted catches : Nat) : Nat := EuLaw.Fisheries.Quotas.overfishing permitted catches

/-- Art. 3(3): a request to land additional quantities. -/
structure AdditionalLandingRequest where
  /-- Year of application of the quota. -/
  year : Nat
  /-- The appropriate quota, in kilograms. -/
  quota : Nat
  /-- Quantity of the quota utilised as at `asOf`. -/
  utilised : Nat
  /-- Date the utilisation figure refers to. -/
  asOf : Date
  /-- Additional quantity requested. -/
  additional : Nat
  deriving DecidableEq, Repr

/-- Art. 3(3), with Art. 4(1): the request is admissible (more than 75 % used before 31 October,
    additional quantity at most 10 % of the quota). -/
def mayRequestAdditional (c : CouncilDecision) (r : AdditionalLandingRequest) : Bool :=
  art3_2_3Available c && moreThan75 r.utilised r.quota && beforeOct31 r.year r.asOf &&
    EuLaw.Fisheries.LandingObligation.withinTenPercent r.quota r.additional

/-- Art. 4(1): Art. 3(3) does not depend on the kind of TAC when neither Art. 3 nor Art. 4 is
    disapplied. -/
theorem additional_kind_irrelevant (c : CouncilDecision) (r : AdditionalLandingRequest)
    (h3 : c.art3Disapplied = false) (h4 : c.art4Disapplied = false) :
    mayRequestAdditional c r = mayRequestAdditional { c with kind := .precautionary } r := by
  cases hk : c.kind <;> simp [mayRequestAdditional, art3_2_3Available, hk, h3, h4]

/-- Art. 3(3): the additional quantity is at most 10 % of the quota. -/
theorem additional_cap (c : CouncilDecision) (r : AdditionalLandingRequest)
    (h : mayRequestAdditional c r = true) : r.additional * 10 ≤ r.quota := by
  simp only [mayRequestAdditional, EuLaw.Fisheries.LandingObligation.withinTenPercent,
    Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 3(2): within the margin, the excess is at most 5 % of permitted landings. -/
theorem margin_excess_le (p x : Nat) (h : withinMargin p x = true) : excess p x * 20 ≤ p := by
  simp only [withinMargin, decide_eq_true_eq] at h
  simp only [excess, EuLaw.Fisheries.Quotas.overfishing]; omega

/-- Art. 3(2): permitted landings are always within the margin (non-vacuity). -/
theorem withinMargin_self (p : Nat) : withinMargin p p = true := by
  simp only [withinMargin, decide_eq_true_eq]; omega

/-! ## Art. 4(2): carry-over to the following year -/

/-- Art. 4(2): a request to withhold part of a quota for the following year. -/
structure WithholdRequest where
  /-- Year of application of the quota. -/
  year : Nat
  /-- The Member State's quota, in kilograms. -/
  quota : Nat
  /-- Quantity to withhold. -/
  withheld : Nat
  /-- Date of the request to the Commission. -/
  requestDate : Date
  deriving DecidableEq, Repr

/-- Art. 4(2): the request is admissible: analytical TAC, not an Art. 5(2) stock, Art. 4 not
    disapplied (Art. 2 second indent), before 31 October, at most 10 % of the quota. -/
def mayWithhold (c : CouncilDecision) (r : WithholdRequest) : Bool :=
  c.kind == .analytical && !c.art4Disapplied && !c.art5_2Stock &&
    beforeOct31 r.year r.requestDate &&
    EuLaw.Fisheries.LandingObligation.withinTenPercent r.quota r.withheld

/-- Art. 4(2), second subparagraph: the following year's quota after the Commission adds the
    quantity withheld (reusing the CFP banking arithmetic). -/
def nextYearQuota (nextAllocated withheld : Nat) : Nat :=
  EuLaw.Fisheries.LandingObligation.nextYearQuota nextAllocated withheld 0

/-- Art. 4(2): the cap. A lawful withholding is at most 10 % of the quota. -/
theorem withhold_cap (c : CouncilDecision) (r : WithholdRequest)
    (h : mayWithhold c r = true) : r.withheld * 10 ≤ r.quota := by
  simp only [mayWithhold, EuLaw.Fisheries.LandingObligation.withinTenPercent,
    Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(2): the cap in whole kilograms: at most a tenth of the quota, rounded down. -/
theorem withhold_le_tenth (c : CouncilDecision) (r : WithholdRequest)
    (h : mayWithhold c r = true) : r.withheld ≤ r.quota / 10 :=
  (Nat.le_div_iff_mul_le (by decide)).mpr (withhold_cap c r h)

/-- Art. 4(2): the following year's quota grows by at most 10 % of this year's quota. -/
theorem nextYearQuota_cap (c : CouncilDecision) (r : WithholdRequest) (n : Nat)
    (h : mayWithhold c r = true) : nextYearQuota n r.withheld * 10 ≤ n * 10 + r.quota := by
  have := withhold_cap c r h
  simp only [nextYearQuota, EuLaw.Fisheries.LandingObligation.nextYearQuota]; omega

/-- Art. 4(2): the following year's quota never falls below its allocation. -/
theorem nextYearQuota_ge (n w : Nat) : n ≤ nextYearQuota n w := by
  simp only [nextYearQuota, EuLaw.Fisheries.LandingObligation.nextYearQuota]; omega

/-- Art. 4(2): no withholding for a precautionary TAC. -/
theorem no_withhold_precautionary (c : CouncilDecision) (r : WithholdRequest)
    (h : c.kind = .precautionary) : mayWithhold c r = false := by
  simp [mayWithhold, h]

/-- Art. 4(2): no withholding for a stock designated under Art. 2, third indent. -/
theorem no_withhold_art5_2 (c : CouncilDecision) (r : WithholdRequest)
    (h : c.art5_2Stock = true) : mayWithhold c r = false := by
  simp [mayWithhold, h]

/-- Art. 4(2): no withholding requested on or after 31 October. -/
theorem no_withhold_late (c : CouncilDecision) (r : WithholdRequest)
    (h : (october31 r.year).toDays ≤ r.requestDate.toDays) : mayWithhold c r = false := by
  have : beforeOct31 r.year r.requestDate = false := by
    simp only [beforeOct31, Bool.and_eq_false_iff, decide_eq_false_iff_not]; omega
  simp [mayWithhold, this]

/-- Helper for Art. 4(2): a lawful withholding is also within the 10 % banking limit of
    Art. 15(9) of Regulation 1380/2013. -/
theorem withhold_within_cfp_flexibility (c : CouncilDecision) (r : WithholdRequest)
    (h : mayWithhold c r = true) :
    EuLaw.Fisheries.LandingObligation.flexibilityLawful r.quota r.withheld 0 = true := by
  simp only [mayWithhold, Bool.and_eq_true] at h
  simp only [EuLaw.Fisheries.LandingObligation.flexibilityLawful,
    EuLaw.Fisheries.LandingObligation.withinTenPercent, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  omega

/-! ## Art. 5 (historical, 1998 to 2009): deductions for overfishing -/

/-- Art. 5(2): the graduated deduction, without the 100-tonne rule and the surcharge, in
    thousandths of a kilogram, for overfishing `o` and permitted landings `p` (kilograms). With
    `x = 10 * o` (tenths of a kilogram), 10 % of `p` is `p` tenths. -/
def art5BandsMilli (o p : Nat) : Nat :=
  min (10 * o) p * 100 + (min (10 * o) (2 * p) - min (10 * o) p) * 110 +
    (min (10 * o) (4 * p) - min (10 * o) (2 * p)) * 120 + (10 * o - min (10 * o) (4 * p)) * 140

/-- Art. 5(2), second subparagraph: the 3 % surcharge for `n` successive years of overfishing by
    more than 10 %, in thousandths of a kilogram. -/
def art5SurchargeMilli (o p n : Nat) : Nat :=
  if p < 10 * o then 30 * o * n else 0

/-- Art. 5(2): the deduction in thousandths of a kilogram, with the 100-tonne rule. -/
def art5_2Milli (o p n : Nat) : Nat :=
  if o ≤ EuLaw.Fisheries.Quotas.hundredTonnes then o * 1000
  else art5BandsMilli o p + art5SurchargeMilli o p n

/-- Art. 5(1) and (2): the deduction in thousandths of a kilogram; `stock2` marks a stock
    designated under Art. 2, third indent. -/
def art5Milli (stock2 : Bool) (o p n : Nat) : Nat :=
  if stock2 then art5_2Milli o p n else o * 1000

/-- Art. 5: the deduction rounded up to whole kilograms. -/
def art5Kg (stock2 : Bool) (o p n : Nat) : Nat := (art5Milli stock2 o p n + 999) / 1000

/-- Art. 5(2): the bands never deduct less than the overfishing. -/
theorem art5Bands_ge (o p : Nat) : o * 1000 ≤ art5BandsMilli o p := by
  simp only [art5BandsMilli]; omega

/-- Art. 5(2): without the surcharge, the deduction is at most 1.40 times the overfishing. -/
theorem art5Bands_le (o p : Nat) : art5BandsMilli o p ≤ o * 1400 := by
  simp only [art5BandsMilli]; omega

/-- Art. 5(2): more overfishing never gives a smaller graduated deduction. -/
theorem art5Bands_mono {o o' : Nat} (p : Nat) (h : o ≤ o') :
    art5BandsMilli o p ≤ art5BandsMilli o' p := by
  simp only [art5BandsMilli]; omega

/-- Art. 5(2): within the first 10 %, the deduction equals the overfishing. -/
theorem art5Bands_first {o p : Nat} (h : 10 * o ≤ p) : art5BandsMilli o p = o * 1000 := by
  simp only [art5BandsMilli]; omega

/-- Art. 5(1) and (2): the deduction is never less than the overfishing. -/
theorem art5_ge (s : Bool) (o p n : Nat) : o * 1000 ≤ art5Milli s o p n := by
  have := art5Bands_ge o p
  simp only [art5Milli, art5_2Milli]
  split
  · split
    · omega
    · omega
  · omega

/-- Art. 5(1) and (2): the deduction in kilograms is at least the overfishing. -/
theorem art5Kg_ge (s : Bool) (o p n : Nat) : o ≤ art5Kg s o p n := by
  have := art5_ge s o p n
  simp only [art5Kg]
  apply (Nat.le_div_iff_mul_le (by decide)).mpr
  omega

/-- Art. 5(2), 100-tonne rule: overfishing of 100 tonnes or less is deducted one for one. -/
theorem art5_small (o p n : Nat) (h : o ≤ 100000) : art5_2Milli o p n = o * 1000 := by
  unfold art5_2Milli
  split
  · rfl
  · simp only [EuLaw.Fisheries.Quotas.hundredTonnes] at *; omega

/-- Art. 5(2): the surcharge grows with the number of successive years. -/
theorem art5Surcharge_mono (o p : Nat) {n n' : Nat} (h : n ≤ n') :
    art5SurchargeMilli o p n ≤ art5SurchargeMilli o p n' := by
  simp only [art5SurchargeMilli]
  split
  · exact Nat.mul_le_mul_left _ h
  · exact Nat.le_refl _

/-- Art. 5(2): with no successive year, the deduction is at most 1.40 times the overfishing. -/
theorem art5_2_le_first_year (o p : Nat) : art5_2Milli o p 0 ≤ o * 1400 := by
  have := art5Bands_le o p
  simp only [art5_2Milli, art5SurchargeMilli]
  split
  · omega
  · split <;> omega

/-- Art. 5(2): counterexample. With successive years of overfishing the 1.40 bound fails (20
    successive years: 1.40 plus 0.60 on the 150 t of a 1 000 t quota). -/
theorem art5_surcharge_exceeds_bands : 150000 * 1400 < art5_2Milli 150000 1000000 20 := by
  decide

/-- Art. 3(2) with Art. 5 (1998 to 2009): within the 5 % margin the excess is deducted one for
    one, whatever the stock. -/
theorem margin_art5_one_for_one (s : Bool) (p x n : Nat) (h : withinMargin p x = true) :
    art5Milli s (excess p x) p n = excess p x * 1000 := by
  have hm := margin_excess_le p x h
  simp only [art5Milli, art5_2Milli, art5SurchargeMilli]
  split
  · split
    · rfl
    · rw [art5Bands_first (by omega)]; split <;> omega
  · rfl

/-- Art. 3(2) with Art. 105 of Regulation 1224/2009 (from 2010): within the 5 % margin the
    excess is deducted one for one, even with aggravating circumstances. -/
theorem margin_art105_one_for_one (p x : Nat) (g : EuLaw.Fisheries.Quotas.Aggravation)
    (h : withinMargin p x = true) :
    EuLaw.Fisheries.Quotas.deductionHundredths (excess p x) p g = excess p x * 100 := by
  have hm := margin_excess_le p x h
  simp only [EuLaw.Fisheries.Quotas.deductionHundredths,
    EuLaw.Fisheries.Quotas.band_up_to_10 (show excess p x * 100 ≤ 10 * p by omega),
    EuLaw.Fisheries.Quotas.no_additional_up_to_10 g (show excess p x * 100 ≤ 10 * p by omega)]
  omega

/-- Arts. 3(2) and 3(3), read as cumulative, with Art. 105 of Regulation 1224/2009:
    counterexample to "lawful use of Art. 3 is deducted one for one". On a 1 000 t quota, 100 t
    of additional landings under Art. 3(3) and the 5 % margin give 150 t over permitted
    landings, which falls in the 1.2 band. -/
theorem cumulative_not_one_for_one :
    EuLaw.Fisheries.LandingObligation.withinTenPercent 1000000 100000 = true ∧
      withinMargin 1000000 1050000 = true ∧
      EuLaw.Fisheries.Quotas.deductionKg (excess 1000000 1150000) 1000000 ⟨false, false, false⟩
        = 180000 := by
  decide

/-- Art. 4(2): non-vacuity. Withholding exactly 10 % of a 2 000 t analytical quota on
    30 October is lawful, so the cap of `withhold_cap` is reached. -/
theorem withhold_cap_attained :
    ∃ (c : CouncilDecision) (r : WithholdRequest), mayWithhold c r = true ∧
      r.withheld * 10 = r.quota :=
  ⟨⟨.analytical, false, false, false⟩, ⟨2026, 2000000, 200000, ⟨2026, 10, 30⟩⟩, by decide, rfl⟩

/-! ## Art. 6 and the deletion of Art. 5: which deduction applies -/

/-- Art. 6, first paragraph: entry into force. -/
def entryIntoForce : Date := ⟨1997, 1, 1⟩

/-- Art. 6, second paragraph: Art. 5 applies from 1 January 1998. -/
def art5From : Date := ⟨1998, 1, 1⟩

/-- Art. 121(1) and Art. 124 of Regulation 1224/2009: Art. 5 is deleted from 1 January 2010. -/
def art5DeletedFrom : Date := ⟨2010, 1, 1⟩

/-- Art. 6: the Regulation applies on date `d` (C-140/00, para. 38: not to 1991 to 1996). -/
def inForce (d : Date) : Bool := decide (entryIntoForce ≤ d)

/-- Art. 6 and Regulation 1224/2009, Arts. 121(1) and 124: the deduction regimes. -/
inductive DeductionRegime where
  /-- Before 1 January 1998: Art. 5 not yet applicable. -/
  | notApplicable
  /-- 1 January 1998 to 31 December 2009: Art. 5 of this Regulation. -/
  | art5
  /-- From 1 January 2010: Art. 105 of Regulation 1224/2009. -/
  | controlRegulation
  deriving DecidableEq, Repr

/-- Art. 6 and Regulation 1224/2009, Arts. 121(1) and 124: the regime for a deduction operated
    on date `d`. -/
def deductionRegime (d : Date) : DeductionRegime :=
  if d < art5From then .notApplicable
  else if d < art5DeletedFrom then .art5
  else .controlRegulation

/-- Arts. 1(2), 3(2), 3(3) and 5, read with Art. 105 of Regulation 1224/2009 from 2010: the
    deduction in kilograms operated on `d`, for overfishing `o` of permitted landings `p`;
    `stock2` marks an Art. 2 third-indent stock, `n` the successive years for the Art. 5(2)
    surcharge, `g` the Art. 105(3) aggravating circumstances. From 2010 this uses the current
    Art. 105 table of `EuLaw.Fisheries.Quotas` (the original 2010 table is not modelled). -/
def deductionKg (d : Date) (stock2 : Bool) (o p n : Nat) (g : EuLaw.Fisheries.Quotas.Aggravation) :
    Option Nat :=
  match deductionRegime d with
  | .notApplicable => none
  | .art5 => some (art5Kg stock2 o p n)
  | .controlRegulation => some (EuLaw.Fisheries.Quotas.deductionKg o p g)

/-- Arts. 5 and 6 with Art. 105 of Regulation 1224/2009: whenever a deduction applies, it is at
    least the overfished quantity. -/
theorem deductionKg_ge (d : Date) (s : Bool) (o p n : Nat) (g : EuLaw.Fisheries.Quotas.Aggravation)
    (k : Nat) (h : deductionKg d s o p n g = some k) : o ≤ k := by
  simp only [deductionKg] at h
  split at h
  · cases h
  · cases h; exact art5Kg_ge s o p n
  · cases h; exact EuLaw.Fisheries.Quotas.overfishing_le_deductionKg o p g

/-- Art. 6 and Regulation 1224/2009, Art. 124: the three regimes follow each other in time. -/
theorem deductionRegime_order :
    deductionRegime ⟨1997, 12, 31⟩ = .notApplicable ∧ deductionRegime art5From = .art5 ∧
      deductionRegime ⟨2009, 12, 31⟩ = .art5 ∧ deductionRegime art5DeletedFrom = .controlRegulation := by
  decide

/-- Art. 6: Art. 5 applied one year after entry into force, and was deleted twelve years later. -/
theorem dates_in_order : entryIntoForce < art5From ∧ art5From < art5DeletedFrom := by decide

end EuLaw.Fisheries.TACManagement
