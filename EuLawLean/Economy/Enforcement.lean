import EuLawLean.Economy.EuroSurveillance
import EuLawLean.Economy.FiscalRules
import EuLawLean.Economy.Assistance
import EuLawLean.Institutions.OfficialJournal

/-!
# Euro area enforcement Regulations (EU) No 1173/2011 and No 1174/2011

Sources:
* Regulation (EU) No 1173/2011 of the European Parliament and of the Council of 16 November 2011
  on the effective enforcement of budgetary surveillance in the euro area, OJ L 306, 23.11.2011,
  p. 1, ELI <http://data.europa.eu/eli/reg/2011/1173/oj>, as amended by Regulation (EU)
  2026/2668 of 25 November 2026, OJ L, 8.12.2026, ELI
  <http://data.europa.eu/eli/reg/2026/2668/oj>. No consolidated version includes 2026/2668 yet;
  the original text (CELEX 32011R1173) and Article 1 of 2026/2668 were read from CELLAR on
  11 December 2026.
* Regulation (EU) No 1174/2011 of the European Parliament and of the Council of 16 November 2011
  on enforcement measures to correct excessive macroeconomic imbalances in the euro area, OJ L 306,
  23.11.2011, p. 8, ELI <http://data.europa.eu/eli/reg/2011/1174/oj>, never amended (CELLAR,
  11 December 2026; CELEX 32011R1174).

Both belong to the "six-pack" with Regulations 1466/97, 1467/97 (both amended in 2024), 1176/2011
and Directive 2011/85, and they enforce procedures modelled in `FiscalRules` and
`EuroSurveillance`.

## Legal status on 11 December 2026

* Both Regulations entered into force on 13 December 2011 (Art. 14 of 1173/2011 and Art. 8 of
  1174/2011: twentieth day following publication on 23 November 2011).
* Regulation 2026/2668 enters into force on 28 December 2026, the twentieth day following its
  publication on 8 December 2026 (its Art. 3), the same day as the amendments to Regulations
  472/2013 and 473/2013 (`EuroSurveillance.amendmentDate`). From then on Regulation 1173/2011
  only enforces the corrective arm: Chapter III (Art. 4, interest-bearing deposits), Arts. 5, 7,
  10, 11 and 8(4) and points 1 and 3 of Art. 2 are deleted, and the fine of Art. 6 becomes "up
  to 0,02 %" of GDP every six months. Both versions are modelled, selected by
  `EuroSurveillance.versionAt`.
* Regulation 2026/2668 has no transitional provision; sanctions decided before 28 December 2026
  are not addressed. The model applies the version in force on the date of the Council decision
  that triggers the sanction (assumption).

## Provisions modelled

Regulation 1173/2011:
* Arts. 1 and 2: scope (Member States whose currency is the euro, both arms or only the
  corrective arm), definitions by version. Art. 3: the decisions open to economic dialogue.
* Art. 4: interest-bearing deposit of 0,2 % of GDP, 20-day recommendation, reverse qualified
  majority within 10 days, amendment by qualified majority, reduction or cancellation on a
  reasoned request within 10 days, return with interest.
* Art. 5: non-interest-bearing deposit of 0,2 %, its two triggers, conversion of the
  interest-bearing deposit with return of the excess or payment of the shortfall.
* Art. 6: the fine of 0,2 % (original) with the two grounds of reduction and the conversion of the
  deposit; the fine of up to 0,02 % every six months (amended), compared with the fine of Art. 12
  of Regulation 1467/97.
* Art. 7: return of the deposit on abrogation. Art. 8: fines for the manipulation of statistics,
  cap of 0,2 %, investigation and right to be heard, delegated acts (original), unlimited
  jurisdiction of the Court. Art. 9: administrative nature. Art. 10: assignment of interest and
  fines (EFSF, then ESM; Union budget after 2026). Art. 11: delegation periods and objection
  period. Art. 12: voting of the euro area members other than the Member State concerned,
  Art. 238(3)(b) TFEU. Art. 13: review dates. Art. 14: entry into force.

Regulation 1174/2011:
* Arts. 1, 2: scope and definition. Art. 3: interest-bearing deposit and annual fine of 0,1 %, the
  two triggers of the annual fine, conversion, reverse qualified majority, 20-day recommendation,
  reduction or cancellation, pro rata return. Art. 4: assignment of fines. Art. 5: voting.
  Art. 6: economic dialogue. Art. 7: review. Art. 8: entry into force.

## Arithmetic and assumptions

* GDP and amounts are natural numbers of euros; rates are basis points (0,2 % = 20 bp). Amounts
  are rounded down to the euro.
* Time limits of days ("within 20 days", "within 10 days") are computed with Art. 3 of
  Regulation 1182/71, including the Art. 3(4) extension to the next working day; public holidays
  of the Council or the Commission are an input (`hol`). `FiscalRules.nonComplianceDeemedAdopted`
  does not apply Art. 3(4); `deemed_adopted_imp_fiscalRules` shows the model here is never
  stricter on the Council.
* Art. 4(1) of 1173/2011 (original) refers to the significant deviation procedure of
  Art. 6(2) of Regulation 1466/97, repealed by Regulation 2024/1263 from 30 April 2024 (recital 6
  of Regulation 2026/2668). Art. 4 can therefore only be triggered by a Council decision before
  that date (`preventiveTriggerPossible`).
* Regulation 2026/2668 deletes Art. 7 (return of the non-interest-bearing deposit on abrogation)
  without a transitional rule. What happens to a deposit lodged before 28 December 2026 and still
  held at a later abrogation is not addressed by the text and is returned as `none` by
  `returnedOnAbrogation`.
* Recital 7 of Regulation 2026/2668 and Arts. 11 and 12 of Regulation 1467/97: no fine under
  Art. 6 of 1173/2011 as amended is imposed while the excessive deficit procedure is in abeyance or
  where the Commission proposes fines under Art. 126(11) TFEU (`Facts.abeyanceOr126_11`).
* Art. 3(2)(b) of 1174/2011 converts the deposit into the annual fine but says nothing of the
  interest accrued on it; the model does not decide its fate. A third or later successive
  non-compliance decision imposes a new annual fine (`annualFineRenewed`), there being no deposit
  left to convert.
* Art. 3(2) of 1174/2011, "two successive" recommendations or decisions "in the same imbalance
  procedure": read as two consecutive Council acts on the same question (adequacy of the
  corrective action plan, or compliance), acts on the other question not breaking the sequence
  (`R1174.due false`). The strict reading, where any other act in between breaks it, is
  `R1174.due true`; every fine due under the strict reading is due under the adopted one
  (`R1174.fine_strict_imp_lenient`).
* Art. 3(7) of 1174/2011, "returned ... pro rata temporis": the share of the calendar year from the
  day the corrective action was taken, that day included.
* Art. 8(5) of 1173/2011: the Court may increase a fine for statistics; the model keeps the 0,2 %
  cap of Art. 8(2) as binding on the increased amount (`courtFineOk`), the other reading being
  that unlimited jurisdiction is not bound by it (`courtFineOkUncapped`).
* Facts such as a failure to take action, particularly serious non-compliance, exceptional
  economic circumstances or the interest accrued on a deposit are inputs.

Not modelled: the conditions of the underlying procedures, which are in `FiscalRules` (Regulations
1467/97 and 1176/2011) and in Regulation 2024/1263; the content of the review reports; the
procedure of the economic dialogue beyond the decisions it covers.
-/

namespace EuLaw.Economy.Enforcement

open EuLaw.Time
open EuLaw.Institutions (MemberState Ballot Vote)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Economy.EuroSurveillance (Version versionAt amendmentDate)

/-! ## Dates (Art. 14 of 1173/2011, Art. 8 of 1174/2011, Art. 3 of 2026/2668) -/

/-- Publication of both Regulations in OJ L 306 of 23 November 2011 (Art. 14 of 1173/2011,
    Art. 8 of 1174/2011). -/
def publication : Date := ⟨2011, 11, 23⟩

/-- Art. 14 of 1173/2011 and Art. 8 of 1174/2011: entry into force on the twentieth day
    following publication. -/
def inForce : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 14 of 1173/2011, Art. 8 of 1174/2011: 13 December 2011, the same day as Regulation
    1176/2011 (Art. 17 of that Regulation, `FiscalRules.mipEntryIntoForce`). -/
theorem inForce_eq : inForce = ⟨2011, 12, 13⟩ ∧ inForce = FiscalRules.mipEntryIntoForce := by
  decide

/-- Art. 3 of Regulation 2026/2668: publication on 8 December 2026. -/
def amendmentPublication : Date := ⟨2026, 12, 8⟩

/-- Art. 3 of Regulation 2026/2668: entry into force on the twentieth day following publication,
    28 December 2026, the date of `EuroSurveillance.amendmentDate`. -/
theorem amendment_in_force :
    entryIntoForce amendmentPublication (some .twentiethDay) = amendmentDate := by decide

/-- Art. 14 of 1173/2011: the original text applies on 11 December 2026, the amended text from
    28 December 2026. -/
theorem version_on_dates :
    versionAt ⟨2026, 12, 11⟩ = .original ∧ versionAt ⟨2026, 12, 27⟩ = .original ∧
    versionAt ⟨2026, 12, 28⟩ = .amended2026 := by decide

/-! ## Scope and definitions (Arts. 1, 2, 3 of 1173/2011) -/

/-- Art. 2 of 1173/2011: the two arms of the Stability and Growth Pact. -/
inductive Arm where
  /-- Art. 2(1) (original): multilateral surveillance under Regulation 1466/97. -/
  | preventive
  /-- Art. 2(2): the excessive deficit procedure, Art. 126 TFEU and Regulation 1467/97. -/
  | corrective
  deriving DecidableEq, Repr

/-- Art. 1(1) of 1173/2011: the original text enforces both arms; as replaced by Art. 1(1) of
    Regulation 2026/2668, only the corrective arm. -/
def armCovered : Version → Arm → Bool
  | .original, _ => true
  | .amended2026, a => a == .corrective

/-- Art. 1(2) of 1173/2011 and Art. 1(2) of 1174/2011: the Regulations apply to Member States
    whose currency is the euro (21 in 2026, `Assistance.usesEuro2026`). -/
def appliesTo (m : MemberState) : Bool := Assistance.usesEuro2026 m

/-- Art. 2 of 1173/2011: the definitions in the text of each version (points 1 and 3 deleted by
    Regulation 2026/2668). -/
def definitionPoints : Version → List Nat
  | .original => [1, 2, 3]
  | .amended2026 => [2]

/-- Art. 2(3) of 1173/2011 (original) and Art. 2 of 1174/2011: exceptional economic circumstances
    are those where an excess of the deficit over the reference value is exceptional within the
    second indent of Art. 126(2)(a) TFEU, as specified in Regulation 1467/97. -/
def exceptionalCircumstances (excessIsExceptionalUnder126_2a : Bool) : Bool :=
  excessIsExceptionalUnder126_2a

/-- Art. 3 of 1173/2011: the articles whose decisions may be discussed in the economic dialogue
    (Articles 4, 5 and 6; Article 6 only after Regulation 2026/2668). -/
def dialogueArticles : Version → List Nat
  | .original => [4, 5, 6]
  | .amended2026 => [6]

/-! ## Sanctions of Regulation 1173/2011 (Arts. 4 to 9) -/

/-- Arts. 4, 5, 6 and 8 of 1173/2011: the sanctions of the Regulation. -/
inductive Sanction where
  /-- Art. 4: interest-bearing deposit (preventive arm). -/
  | interestBearing
  /-- Art. 5: non-interest-bearing deposit (corrective arm). -/
  | nonInterestBearing
  /-- Art. 6: fine for not taking effective action (corrective arm). -/
  | fine
  /-- Art. 8: fine for the manipulation of statistics. -/
  | statistics
  deriving DecidableEq, Repr

/-- Arts. 4, 5, 6, 8: the article of each sanction. -/
def Sanction.article : Sanction → Nat
  | .interestBearing => 4
  | .nonInterestBearing => 5
  | .fine => 6
  | .statistics => 8

/-- Arts. 4 to 6: the arm each sanction enforces; Art. 8 enforces neither (data reporting). -/
def Sanction.arm : Sanction → Option Arm
  | .interestBearing => some .preventive
  | .nonInterestBearing | .fine => some .corrective
  | .statistics => none

/-- Art. 1 of Regulation 2026/2668, points (4), (6), (7): Chapter III (Art. 4) and Art. 5 are
    deleted; the fine of Art. 6 and Art. 8 remain. -/
def Sanction.available : Version → Sanction → Bool
  | .original, _ => true
  | .amended2026, s => s == .fine || s == .statistics

/-- Arts. 1(1) and 9 of 1173/2011 as amended: after 2026 no remaining sanction enforces the
    preventive arm. -/
theorem amended_no_preventive (s : Sanction) (h : s.available .amended2026 = true) :
    s.arm ≠ some .preventive := by
  cases s <;> simp_all [Sanction.available, Sanction.arm]

/-- Art. 9 of 1173/2011 (both versions): the sanctions are of an administrative nature. -/
def administrative (v : Version) (s : Sanction) : Bool := s.available v

/-- Arts. 4(1), 5(1), 6(1), 8(2): the rate in basis points of GDP: 0,2 % for every sanction in the
    original text; after 2026, up to 0,02 % for the fine of Art. 6 and up to 0,2 % for Art. 8. -/
def rateBp (v : Version) (s : Sanction) : Nat :=
  match v, s with
  | .original, _ => 20
  | .amended2026, .fine => 2
  | .amended2026, .statistics => 20
  | .amended2026, _ => 0

/-- Arts. 4(1), 5(1), 6(1) (original): the amount is fixed ("amounting to"); Art. 6(1) as amended
    ("up to") and Art. 8(2) ("shall not exceed") set a ceiling only. -/
def Sanction.fixedAmount : Version → Sanction → Bool
  | .original, .statistics => false
  | .original, _ => true
  | .amended2026, _ => false

/-- Arts. 4(1), 5(1), 6(1), 8(2): the amount (or ceiling) for a GDP of the preceding year
    (for Art. 6 as amended, the latest estimate of the previous year's GDP), rounded down. -/
def amount (v : Version) (s : Sanction) (gdp : Nat) : Nat := gdp * rateBp v s / 10000

/-- Arts. 4 to 8: no sanction exceeds 0,2 % of GDP, in either version. -/
theorem amount_le_02 (v : Version) (s : Sanction) (gdp : Nat) :
    10000 * amount v s gdp ≤ 20 * gdp := by
  unfold amount
  cases v <;> cases s <;> simp only [rateBp] <;> omega

/-- Art. 6(1) as amended: the fine is paid every six months until the Council assesses that
    effective action was taken in response to the notice under Art. 126(9) TFEU; the total after
    `n` six-month periods at the maximum. -/
def amendedFineTotal (gdp n : Nat) : Nat := n * amount .amended2026 .fine gdp

/-- Art. 6(1) of 1173/2011 as amended (0,02 %) never exceeds the six-monthly fine of Art. 12(1) of
    Regulation 1467/97 (0,05 %, `FiscalRules.maxFinePerHalfYear`). -/
theorem amended_fine_le_edp_fine (gdp : Nat) :
    amount .amended2026 .fine gdp ≤ FiscalRules.maxFinePerHalfYear gdp := by
  unfold amount FiscalRules.maxFinePerHalfYear
  simp only [rateBp]
  omega

/-- Art. 6(1): ten six-month periods (five years) of the amended fine at most equal the one-off
    fine of the original text (recital 5 of 2026/2668: smaller and more gradual sanctions). -/
theorem ten_periods_le_original (gdp : Nat) :
    amendedFineTotal gdp 10 ≤ amount .original .fine gdp := by
  unfold amendedFineTotal amount
  simp only [rateBp]
  omega

/-! ### Time limits and reverse qualified majority (Arts. 4 to 6 of 1173/2011, Art. 3 of 1174/2011) -/

/-- Arts. 4(1), 5(1), 6(1) of 1173/2011 and Art. 3(4) of 1174/2011: the Commission recommends the
    sanction within 20 days of the triggering Council decision (or of the conditions being met);
    the last day, with Art. 3(4) of Regulation 1182/71 and the public holidays `hol`. -/
def recommendationDue (hol : List Date) (trigger : Date) : Date :=
  Reg1182_71.periodEndDate hol trigger (.days 20)

/-- Arts. 4(4), 5(4), 6(4) of 1173/2011 and Art. 3(6) of 1174/2011: a reasoned request for
    reduction or cancellation is addressed to the Commission within 10 days of the triggering
    decision (or of the conditions being met); the last day. -/
def reasonedRequestDue (hol : List Date) (trigger : Date) : Date :=
  Reg1182_71.periodEndDate hol trigger (.days 10)

/-- Arts. 4(2), 5(2), 6(2) of 1173/2011 and Art. 3(3) of 1174/2011: the decision is deemed
    adopted unless the Council rejects the recommendation by qualified majority within 10 days of
    its adoption by the Commission (the same rule as Art. 10(4) of Regulation 1176/2011), the
    period ending on a working day under Art. 3(4) of Regulation 1182/71. -/
def deemedAdopted (hol : List Date) (recommendation : Date) (rejection : Option Date) : Bool :=
  match rejection with
  | none => true
  | some r => !decide (r.toDays ≤ Reg1182_71.periodEnd hol recommendation (.days 10))

/-- Arts. 4(2), 5(2), 6(2): a rejection in time without Art. 3(4) of Regulation 1182/71
    (`FiscalRules.nonComplianceDeemedAdopted`) is also in time with it. -/
theorem deemed_adopted_imp_fiscalRules (hol : List Date) (c : Date) (r : Option Date)
    (h : deemedAdopted hol c r = true) : FiscalRules.nonComplianceDeemedAdopted c r = true := by
  cases r with
  | none => rfl
  | some r =>
    simp only [deemedAdopted, Bool.not_eq_true', decide_eq_false_iff_not, Nat.not_le] at h
    simp only [FiscalRules.nonComplianceDeemedAdopted, Bool.not_eq_true', decide_eq_false_iff_not]
    intro hr
    have h1 : r.toDays ≤ (c.addDays 10).toDays := hr
    have h2 : (c.addDays 10).toDays = c.toDays + 10 := (Date.ofDays_spec _).2
    have h3 := Reg1182_71.lastDay_le_periodEnd hol c (.days 10)
    simp only [Reg1182_71.Period.lastDay] at h3
    omega

/-- Arts. 4(4) and 4(1): before Art. 3(4) of Regulation 1182/71, the last day for a reasoned
    request comes ten days before the last day for the Commission's recommendation. -/
theorem request_before_recommendation (d : Date) :
    (Reg1182_71.Period.days 10).lastDay d + 10 = (Reg1182_71.Period.days 20).lastDay d := by
  simp only [Reg1182_71.Period.lastDay] <;> omega

/-- Arts. 4(2), 5(2), 6(2): without a rejection the decision is adopted. -/
theorem adopted_without_rejection (hol : List Date) (r : Date) :
    deemedAdopted hol r none = true := rfl

/-- Arts. 4(3), 5(3), 6(3) of 1173/2011 and Art. 3(3) of 1174/2011: the Council may amend the
    recommendation by qualified majority and adopt the amended text. -/
def decidedAmount (recommended : Nat) (amendedByQmv : Option Nat) : Nat :=
  amendedByQmv.getD recommended

/-! ### Reduction or cancellation (Arts. 4(4), 5(4), 6(4)) -/

/-- Arts. 4(4), 5(4), 6(4): grounds on which the Commission may recommend reducing or cancelling a
    sanction. The fines on Portugal and Spain for 2016 were cancelled on this basis: the
    Commission recommended fines of zero after reasoned requests, and the Council did not reject
    them (Council Implementing Decisions (EU) 2017/2350 and 2017/2351 of 9 August 2016). -/
inductive Ground where
  | exceptionalCircumstances
  | reasonedRequest
  deriving DecidableEq, Repr

/-- Art. 4(4): only a reasoned request for the interest-bearing deposit; Arts. 5(4), 6(4): also
    exceptional economic circumstances; Art. 6(4) is deleted in 2026 (the amount is "up to"); Art. 8
    has no such paragraph. -/
def reductionGrounds : Version → Sanction → List Ground
  | .original, .interestBearing => [.reasonedRequest]
  | .original, .nonInterestBearing | .original, .fine => [.exceptionalCircumstances, .reasonedRequest]
  | _, _ => []

/-- Arts. 4(4), 5(4), 6(4): whether the Commission may recommend a reduction or cancellation; a
    reasoned request must reach the Commission within 10 days of the triggering decision. -/
def mayRecommendReduction (hol : List Date) (v : Version) (s : Sanction) (g : Ground)
    (trigger : Date) (request : Option Date) : Bool :=
  (reductionGrounds v s).contains g &&
  match g with
  | .exceptionalCircumstances => true
  | .reasonedRequest =>
    match request with
    | none => false
    | some r => decide (r ≤ reasonedRequestDue hol trigger)

/-- Art. 4(4) (preventive arm): exceptional economic circumstances, which concern an excessive
    deficit (Art. 2(3)), are no ground for reducing an interest-bearing deposit. -/
theorem preventive_no_exceptional (hol : List Date) (d : Date) (r : Option Date) :
    mayRecommendReduction hol .original .interestBearing .exceptionalCircumstances d r = false :=
  rfl

/-! ### Conversion and return (Arts. 4(6), 5(5), 6(5), 7) -/

/-- Arts. 5(5), 6(5) of 1173/2011 and Art. 3(2)(b) of 1174/2011: the result of converting what
    was lodged into what is now required. -/
structure Settlement where
  /-- Kept by the Commission as the new deposit or fine. -/
  kept : Nat
  /-- Returned to the Member State. -/
  returned : Nat
  /-- Paid in addition by the Member State. -/
  shortfall : Nat
  deriving DecidableEq, Repr

/-- Art. 5(5) second and third subparagraphs (interest-bearing deposit and interest into a
    non-interest-bearing deposit) and Art. 6(5) (non-interest-bearing deposit, or nothing, into the
    fine): the excess is returned, a shortfall is made up. -/
def convert (lodged required : Nat) : Settlement :=
  ⟨required, lodged - required, required - lodged⟩

/-- Arts. 5(5), 6(5): nothing is lost or created by a conversion. -/
theorem convert_balance (l r : Nat) :
    l + (convert l r).shortfall = (convert l r).kept + (convert l r).returned := by
  simp only [convert]; omega

/-- Arts. 5(5), 6(5): there is never both a return and a shortfall. -/
theorem convert_one_sided (l r : Nat) :
    (convert l r).returned = 0 ∨ (convert l r).shortfall = 0 := by
  simp only [convert]; omega

/-- Arts. 4, 5(5), 6(5) (original): along the escalation deposit, non-interest-bearing deposit,
    fine, all at 0,2 % of the same GDP, no top-up is ever needed and the interest accrued on the
    first deposit is what is returned. -/
theorem escalation_no_topup (gdp interest : Nat) :
    let d := amount .original .interestBearing gdp
    let n := amount .original .nonInterestBearing gdp
    let f := amount .original .fine gdp
    (convert (d + interest) n).shortfall = 0 ∧ (convert (d + interest) n).returned = interest ∧
    (convert n f).shortfall = 0 ∧ (convert n f).returned = 0 := by
  simp only [convert, amount, rateBp]
  omega

/-- Art. 4(6) (original): when the situation ends, the Council decides that the deposit and the
    interest accrued are returned. -/
def returnedOnEnd (deposit interest : Nat) : Nat := deposit + interest

/-- Art. 4(5): the interest rate reflects the Commission's credit risk and the investment period;
    the accrued interest is an input of `returnedOnEnd`. Art. 5(1) and 5(5): the deposit of Art. 5
    bears no interest. -/
def bearsInterest (s : Sanction) : Bool := s == .interestBearing

/-- Art. 7 (original): when the Council abrogates its decisions under Art. 126(12) TFEU, the
    non-interest-bearing deposit is returned; fines are not. Art. 7 is deleted in 2026 together
    with Art. 5 and no transitional rule covers a deposit still held: `none`, not addressed. -/
def returnedOnAbrogation (v : Version) (s : Sanction) (paid : Nat) : Option Nat :=
  match v, s with
  | .original, .nonInterestBearing => some paid
  | .amended2026, .nonInterestBearing => none
  | _, _ => some 0

/-- Art. 7 and Art. 15 of Regulation 1467/97: a fine is never returned on abrogation, a deposit is
    (original text). -/
theorem fine_not_returned (v : Version) (p : Nat) :
    returnedOnAbrogation v .fine p = some 0 ∧
    returnedOnAbrogation .original .nonInterestBearing p = some p ∧
    returnedOnAbrogation v .fine p = some (FiscalRules.reimbursedOnAbrogation p) := by
  cases v <;> exact ⟨rfl, rfl, rfl⟩

/-! ### Triggers (Arts. 4(1), 5(1), 6(1)) -/

/-- Arts. 4(1), 5(1), 6(1): facts about a euro area Member State relevant to the triggers. -/
structure Facts where
  /-- Art. 4(1): Council decision that the Member State failed to act on a recommendation under
      Art. 6(2) second subparagraph of Regulation 1466/97 (significant deviation). -/
  failedToActPreventive : Bool
  /-- Art. 5(1): Council decision under Art. 126(6) TFEU that an excessive deficit exists. -/
  excessiveDeficitDecision : Bool
  /-- Art. 5(1): the Member State lodged an interest-bearing deposit under Art. 4(1). -/
  lodgedInterestBearing : Bool
  /-- Art. 5(1): the Commission identified particularly serious non-compliance with the budgetary
      policy obligations of the Stability and Growth Pact. -/
  particularlySerious : Bool
  /-- Art. 6(1): Council decision under Art. 126(8) TFEU that no effective action was taken. -/
  noEffectiveAction : Bool
  /-- Recital 7 of Regulation 2026/2668, Arts. 11 and 12 of Regulation 1467/97: the procedure is
      in abeyance, or the Commission proposes fines under Art. 126(11) TFEU. -/
  abeyanceOr126_11 : Bool
  deriving Repr

/-- Arts. 4(1), 5(1), 6(1): the sanctions the Commission must recommend, in the version in force. -/
def triggered (v : Version) (x : Facts) : List Sanction :=
  (if (Sanction.available v .interestBearing && x.failedToActPreventive) then [.interestBearing]
    else []) ++
  (if (Sanction.available v .nonInterestBearing && x.excessiveDeficitDecision &&
      (x.lodgedInterestBearing || x.particularlySerious)) then [.nonInterestBearing] else []) ++
  (if x.noEffectiveAction && !(v == .amended2026 && x.abeyanceOr126_11) then [.fine] else [])

/-- Art. 5(1): an excessive deficit decision alone, without a previous deposit or particularly
    serious non-compliance, does not trigger a deposit. -/
theorem edp_alone_no_deposit :
    triggered .original ⟨false, true, false, false, false, false⟩ = [] := rfl

/-- Recital 7 of Regulation 2026/2668: after 2026 no fine while the procedure is in abeyance or
    Art. 126(11) fines are proposed. -/
theorem amended_abeyance_no_fine :
    triggered .amended2026 ⟨false, true, true, false, true, true⟩ = [] := rfl

/-- Art. 4(1) (original) and Regulation 2024/1263: the significant deviation procedure of
    Art. 6(2) of Regulation 1466/97 ended on 30 April 2024, so only a Council decision before that
    date can trigger an interest-bearing deposit. -/
def preventiveTriggerPossible (decision : Date) : Bool := decide (decision < ⟨2024, 4, 30⟩)

/-- Arts. 4, 5 deleted by Regulation 2026/2668: after 28 December 2026 only the fine can be
    triggered. -/
theorem amended_only_fine (x : Facts) (s : Sanction) (h : s ∈ triggered .amended2026 x) :
    s = .fine := by
  simp only [triggered, Sanction.available] at h
  revert h
  cases x.noEffectiveAction <;> cases x.abeyanceOr126_11 <;> simp

/-! ### Manipulation of statistics (Art. 8) -/

/-- Art. 8(1), (2): a fine on a Member State that intentionally or by serious negligence
    misrepresents deficit and debt data, not exceeding 0,2 % of GDP. Applied twice: Spain, EUR 18,93
    million (Council Decision (EU) 2015/1289), and Austria, EUR 26,82 million (Council Implementing
    Decision (EU) 2018/818). -/
def statisticsFineOk (intentionalOrSeriousNegligence : Bool) (fine gdp : Nat) : Bool :=
  intentionalOrSeriousNegligence && decide (10000 * fine ≤ 20 * gdp)

/-- Art. 8(3): the Commission's proposal may rest only on facts on which the Member State was
    heard and could comment, after the investigation. -/
def proposalAllowed (heardAfterInvestigation commentedOnAllFacts : Bool) : Bool :=
  heardAfterInvestigation && commentedOnAllFacts

/-- Art. 8(4) (original): delegated acts on the amount, investigations and rights of defence,
    exercised by Commission Delegated Decision 2012/678 of 29 June 2012; deleted by Regulation
    2026/2668 (recital 10). -/
def delegatedActsPossible : Version → Bool
  | .original => true
  | .amended2026 => false

/-- Art. 8(5): the Court of Justice may annul, reduce or increase the fine. -/
inductive CourtOutcome where
  | annul
  | reduce (to : Nat)
  | increase (to : Nat)
  deriving DecidableEq, Repr

/-- Art. 8(5) with Art. 8(2) (reading adopted): the fine after review stays within 0,2 %. -/
def courtFineOk (gdp : Nat) : CourtOutcome → Bool
  | .annul => true
  | .reduce t | .increase t => decide (10000 * t ≤ 20 * gdp)

/-- Art. 8(5), the other reading: unlimited jurisdiction, not bound by the cap of Art. 8(2). -/
def courtFineOkUncapped (_gdp : Nat) (_ : CourtOutcome) : Bool := true

/-- Art. 8(5): the readings differ for an increase above the cap (0,3 % of GDP). -/
theorem court_readings_differ :
    courtFineOk 1000 (.increase 3) = false ∧ courtFineOkUncapped 1000 (.increase 3) = true := by
  decide

/-! ### Assignment of interest and fines (Art. 10 of 1173/2011, Art. 4 of 1174/2011) -/

/-- Art. 10 of 1173/2011, Art. 4 of 1174/2011: where interest and fines go. -/
inductive Destination where
  /-- The European Financial Stability Facility. -/
  | efsf
  /-- Another stability mechanism created by the euro area Member States (the ESM). -/
  | stabilityMechanism
  /-- Art. 107 of Regulation 2024/2509: general revenue of the Union budget (universality). -/
  | unionBudget
  deriving DecidableEq, Repr

/-- Art. 10 of 1173/2011 (original) and Art. 4 of 1174/2011: other revenue under Art. 311 TFEU
    assigned to the EFSF, or to another stability mechanism once created; Art. 10 of 1173/2011 is
    deleted in 2026 and the fines become general revenue (recital 7 of Regulation 2026/2668). -/
def destination (v : Version) (stabilityMechanismCreated : Bool) : Destination :=
  match v with
  | .original => if stabilityMechanismCreated then .stabilityMechanism else .efsf
  | .amended2026 => .unionBudget

/-- Art. 10 (original): what is assigned: the interest on deposits under Art. 5 and the fines of
    Arts. 6 and 8 (not the interest on Art. 4 deposits, which is returned under Art. 4(6)). -/
def assignedArticles : List Nat := [5, 6, 8]

/-! ### Delegation (Art. 11, original) -/

/-- Art. 11(2): the delegation runs from 13 December 2011 for periods of three years; the end of
    period `k` (k = 0: 13 December 2014). -/
def delegationPeriodEnd (k : Nat) : Date := (⟨2011, 12, 13⟩ : Date).addMonths (36 * (k + 1))

/-- Art. 11(2): the Commission's report, no later than nine months before the end of the
    period. -/
def delegationReportDue (k : Nat) : Date := (⟨2011, 12, 13⟩ : Date).addMonths (36 * (k + 1) - 9)

/-- Art. 11(2): the Parliament or the Council may oppose the tacit extension no later than three
    months before the end of the period. -/
def oppositionDue (k : Nat) : Date := (⟨2011, 12, 13⟩ : Date).addMonths (36 * (k + 1) - 3)

/-- Art. 11(5): no objection within two months of notification, extended by two months (day
    number of the last day); the same rule as in the other six-pack acts. -/
def objectionEnd (notified : Date) (extended : Bool) : Nat :=
  (Reg1182_71.Period.months (if extended then 4 else 2)).lastDay notified

/-- Art. 11(2): the first period ends on 13 December 2014, with the report due by
    13 March 2014 and any opposition by 13 September 2014. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2014, 12, 13⟩ ∧ delegationReportDue 0 = ⟨2014, 3, 13⟩ ∧
    oppositionDue 0 = ⟨2014, 9, 13⟩ := by decide

/-- Art. 11(2): in each of the first five periods (to 2026), report, opposition and end of the
    period are in order. -/
theorem delegation_dates_ordered :
    ∀ k, k < 5 → delegationReportDue k ≤ oppositionDue k ∧ oppositionDue k ≤ delegationPeriodEnd k := by
  decide

/-! ### Voting (Art. 12 of 1173/2011, Art. 5 of 1174/2011) -/

/-- Art. 12(1) of 1173/2011 and Art. 5(1) of 1174/2011: only the euro area members of the Council
    vote, without the Member State concerned (2026 membership, `Assistance.usesEuro2026`). -/
def voters (concerned : MemberState) : List MemberState :=
  EuLaw.Institutions.allStates.filter (fun m => Assistance.usesEuro2026 m && m != concerned)

/-- Art. 12 of 1173/2011 and Art. 5 of 1174/2011: the ballot of the voting members, with the 2026
    population figures. -/
def ballot (concerned : MemberState) (v : MemberState → Vote) : Ballot :=
  EuLaw.Institutions.ballotOf EuLaw.Institutions.population2026 (voters concerned) v

/-- Art. 12(2) of 1173/2011 and Art. 5(2) of 1174/2011: a qualified majority under
    Art. 238(3)(b) TFEU, 72 % of the voting members representing 65 % of their population. -/
def qualifiedMajority (concerned : MemberState) (v : MemberState → Vote) : Bool :=
  decide (EuLaw.Institutions.ReinforcedQmvPartial (ballot concerned v))

/-- Art. 12(1): the Member State concerned never votes, and neither does a Member State outside
    the euro area. -/
theorem concerned_not_voting (c m : MemberState) (h : m ∈ voters c) :
    m ≠ c ∧ Assistance.usesEuro2026 m = true := by
  simp only [voters, List.mem_filter, Bool.and_eq_true, bne_iff_ne, ne_eq] at h
  exact ⟨h.2.2, h.2.1⟩

/-- Art. 12(1): with 21 euro area members in 2026, 20 vote on a sanction against one of them. -/
theorem twenty_voters : (voters .spain).length = 20 ∧ (voters .poland).length = 21 := by decide

/-- Art. 12(2), Art. 238(3)(b) TFEU: a rejection supported by the 15 voters other than the five
    most populous is no qualified majority (15 of 20 members is 75 %, but only 21,8 % of the
    population), so the sanction on Spain is deemed adopted. -/
theorem small_states_cannot_reject :
    qualifiedMajority .spain (fun m =>
      if m ∈ [.germany, .france, .italy, .netherlands, .belgium] then .against else .inFavour)
      = false := by decide

/-! ### Review (Art. 13 of 1173/2011, Art. 7 of 1174/2011) -/

/-- Art. 13(1) of 1173/2011 (original) and Art. 7(1) of 1174/2011: a report by 14 December 2014
    and every five years thereafter (`k = 0`: 2014); Art. 13(1) as replaced in 2026: by
    31 December 2030 and every five years thereafter. -/
def reviewDue : Version → Nat → Date
  | .original, k => ⟨2014 + 5 * k, 12, 14⟩
  | .amended2026, k => ⟨2030 + 5 * k, 12, 31⟩

/-- Art. 13: the review cycle followed that of Regulation 1176/2011 (Art. 16(1)), and after 2026
    follows that of Regulation 1467/97 (Art. 17a(1)). -/
theorem review_aligned (k : Nat) :
    reviewDue .original k = FiscalRules.mipReviewDeadline k ∧
    reviewDue .amended2026 k = FiscalRules.edpReviewDeadline k := ⟨rfl, rfl⟩

/-- Art. 13(4) (original): a report on euro-securities before the end of 2011 (spent). -/
def euroSecuritiesReportDue : Date := ⟨2011, 12, 31⟩

/-! ## Regulation 1174/2011 -/

namespace R1174

/-- Art. 3(5): the interest-bearing deposit or annual fine is 0,1 % of the GDP of the preceding
    year, in basis points. -/
def rateBp : Nat := 10

/-- Art. 3(5): the amount for a GDP, rounded down. -/
def amount (gdp : Nat) : Nat := gdp * rateBp / 10000

/-- Art. 3(5) of 1174/2011 and Arts. 4 to 6 of 1173/2011 (original): the imbalance sanctions are
    half the budgetary ones (recital 14 of 1174/2011: equal for all euro area Member States). -/
theorem half_of_budgetary : 2 * rateBp = Enforcement.rateBp .original .fine := rfl

/-- Art. 3(5) of 1174/2011 and Art. 6(1) of 1173/2011 as amended: a full year of budgetary fines
    (two six-month periods at 0,02 %) is below one annual imbalance fine. -/
theorem year_of_amended_fines_le (gdp : Nat) : amendedFineTotal gdp 2 ≤ amount gdp := by
  simp only [amendedFineTotal, Enforcement.amount, Enforcement.rateBp, amount, rateBp]
  omega

/-- The Council acts in one excessive imbalance procedure under Regulation 1176/2011 that matter
    for Art. 3. -/
inductive CouncilAct where
  /-- Art. 8(3) of 1176/2011: recommendation after an insufficient corrective action plan. -/
  | insufficientPlan
  /-- Art. 8(2) of 1176/2011: the plan is endorsed. -/
  | sufficientPlan
  /-- Art. 10(4) of 1176/2011: decision establishing non-compliance. -/
  | nonCompliance
  /-- Art. 10(1), (5) of 1176/2011: the recommended corrective action was taken. -/
  | correctiveActionTaken
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): the sanction the Commission must recommend. -/
inductive Sanction where
  /-- Art. 3(1): interest-bearing deposit. -/
  | deposit
  /-- Art. 3(2)(a): annual fine after two successive insufficient plans. -/
  | annualFinePlan
  /-- Art. 3(2)(b): annual fine by conversion of the deposit, after two successive
      non-compliance decisions. -/
  | annualFineConversion
  /-- Art. 3(2)(b) and recital 12: a further annual fine at a third or later successive
      non-compliance decision, the deposit having already been converted. -/
  | annualFineRenewed
  deriving DecidableEq, Repr

/-- Art. 3(2): numbers of successive negative acts on each question. -/
structure Streaks where
  plans : Nat
  nonCompliance : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): update after an act. With `strict`, any other act breaks both sequences; otherwise
    only a positive act on the same question does (the reading adopted). -/
def Streaks.step (strict : Bool) (s : Streaks) : CouncilAct → Streaks
  | .insufficientPlan => ⟨s.plans + 1, if strict then 0 else s.nonCompliance⟩
  | .sufficientPlan => ⟨0, if strict then 0 else s.nonCompliance⟩
  | .nonCompliance => ⟨if strict then 0 else s.plans, s.nonCompliance + 1⟩
  | .correctiveActionTaken => ⟨if strict then 0 else s.plans, 0⟩

/-- Art. 3(2): the sequences after a history of acts, in chronological order. -/
def streaks (strict : Bool) (h : List CouncilAct) : Streaks := h.foldl (Streaks.step strict) ⟨0, 0⟩

/-- Art. 3(1), (2): the sanction due after the last act of the history: a deposit after a
    non-compliance decision, converted into an annual fine from the second successive one; an
    annual fine from the second successive insufficient plan. -/
def due (strict : Bool) (h : List CouncilAct) : Option Sanction :=
  match h.getLast? with
  | some .insufficientPlan =>
    if 2 ≤ (streaks strict h).plans then some .annualFinePlan else none
  | some .nonCompliance =>
    let n := (streaks strict h).nonCompliance
    if 3 ≤ n then some .annualFineRenewed
    else if n = 2 then some .annualFineConversion else some .deposit
  | _ => none

/-- Art. 3(2): an annual fine is due. -/
def Sanction.isFine : Sanction → Bool
  | .deposit => false
  | _ => true

/-- Art. 3(2): one step never gives the strict reading longer sequences. -/
theorem step_le (s t : Streaks) (a : CouncilAct) (h1 : s.plans ≤ t.plans)
    (h2 : s.nonCompliance ≤ t.nonCompliance) :
    (Streaks.step true s a).plans ≤ (Streaks.step false t a).plans ∧
    (Streaks.step true s a).nonCompliance ≤ (Streaks.step false t a).nonCompliance := by
  cases a <;> simp only [Streaks.step, ite_true, Bool.false_eq_true, ite_false] <;> omega

/-- Art. 3(2): the same along a whole history, from any starting sequences. -/
theorem foldl_le (h : List CouncilAct) : ∀ s t : Streaks, s.plans ≤ t.plans →
    s.nonCompliance ≤ t.nonCompliance →
    (h.foldl (Streaks.step true) s).plans ≤ (h.foldl (Streaks.step false) t).plans ∧
    (h.foldl (Streaks.step true) s).nonCompliance ≤
      (h.foldl (Streaks.step false) t).nonCompliance := by
  induction h with
  | nil => intro s t h1 h2; exact ⟨h1, h2⟩
  | cons a l ih =>
    intro s t h1 h2
    have := step_le s t a h1 h2
    exact ih _ _ this.1 this.2

/-- Art. 3(2): the reading adopted counts at least as many successive acts as the strict one. -/
theorem streaks_le (h : List CouncilAct) :
    (streaks true h).plans ≤ (streaks false h).plans ∧
    (streaks true h).nonCompliance ≤ (streaks false h).nonCompliance :=
  foldl_le h _ _ (Nat.le_refl _) (Nat.le_refl _)

/-- Art. 3(2): whenever an annual fine is due under the strict reading, an annual fine is due
    under the reading adopted. -/
theorem fine_strict_imp_lenient (h : List CouncilAct) (s : Sanction)
    (hs : due true h = some s) (hf : s.isFine = true) :
    ∃ t, due false h = some t ∧ t.isFine = true := by
  have hle := streaks_le h
  unfold due at hs ⊢
  split at hs
  · by_cases h2 : 2 ≤ (streaks true h).plans
    · exact ⟨.annualFinePlan, by simp [show 2 ≤ (streaks false h).plans by omega], rfl⟩
    · simp [h2] at hs
  · by_cases h2 : 2 ≤ (streaks true h).nonCompliance
    · by_cases h3 : 3 ≤ (streaks false h).nonCompliance
      · exact ⟨.annualFineRenewed, by simp [h3], rfl⟩
      · exact ⟨.annualFineConversion,
          by simp [show (streaks false h).nonCompliance = 2 by omega], rfl⟩
    · have : (streaks true h).nonCompliance ≠ 2 := by omega
      simp only [show ¬ 3 ≤ (streaks true h).nonCompliance by omega, ite_false, this,
        Option.some.injEq] at hs
      subst hs; simp [Sanction.isFine] at hf
  · simp at hs

/-- Art. 3(1): a first non-compliance decision gives only a deposit, under both readings. -/
theorem first_noncompliance_deposit (b : Bool) : due b [.nonCompliance] = some .deposit := by
  cases b <;> rfl

/-- Art. 3(2)(b): the readings differ when an insufficient plan comes between two non-compliance
    decisions. -/
theorem readings_differ :
    due false [.nonCompliance, .insufficientPlan, .nonCompliance] = some .annualFineConversion ∧
    due true [.nonCompliance, .insufficientPlan, .nonCompliance] = some .deposit := by decide

/-- Art. 3(2)(b), 3(5): the deposit and the annual fine are both 0,1 % of the same GDP, so the
    conversion of the deposit (without its interest, whose fate the text leaves open) needs no
    top-up and leaves nothing to return. -/
theorem conversion_no_topup (gdp : Nat) :
    (convert (amount gdp) (amount gdp)).shortfall = 0 ∧
    (convert (amount gdp) (amount gdp)).returned = 0 := by
  simp only [convert]; omega

/-- Art. 3(6): grounds for reducing or cancelling the deposit or the fine: exceptional economic
    circumstances, or a reasoned request within 10 days of the conditions being met. -/
def mayRecommendReduction (hol : List Date) (g : Ground) (conditionsMet : Date)
    (request : Option Date) : Bool :=
  match g with
  | .exceptionalCircumstances => true
  | .reasonedRequest =>
    match request with
    | none => false
    | some r => decide (r ≤ reasonedRequestDue hol conditionsMet)

/-- Art. 3(7): day of the year of a date (1 January is day 1). -/
def dayOfYear (d : Date) : Nat := d.toDays - (⟨d.year, 1, 1⟩ : Date).toDays + 1

/-- Art. 3(7): if the Council concludes under Art. 10(1) of Regulation 1176/2011 that the
    corrective action was taken in the course of the year, the deposit (with its interest) or the
    fine paid for that year is returned pro rata temporis: the share of the year from the day of
    the action, that day included (assumption). -/
def proRataReturn (paid : Nat) (action : Date) : Nat :=
  paid * (daysInYear action.year - (dayOfYear action - 1)) / daysInYear action.year

/-- Art. 3(7): never more than what was paid. -/
theorem proRata_le (paid : Nat) (d : Date) : proRataReturn paid d ≤ paid := by
  unfold proRataReturn
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm (daysInYear d.year)]
  exact Nat.mul_le_mul_left _ (Nat.sub_le _ _)

/-- Art. 4: fines are other revenue (Art. 311 TFEU) assigned to the EFSF, or to another stability
    mechanism once created; Regulation 2026/2668 does not amend Regulation 1174/2011. -/
def destination (stabilityMechanismCreated : Bool) : Destination :=
  if stabilityMechanismCreated then .stabilityMechanism else .efsf

/-- Art. 4 of 1174/2011 and Art. 10 of 1173/2011: the two Regulations assigned fines in the same
    way until 2026; afterwards the budgetary fines go to the Union budget and the imbalance fines
    still to the stability mechanism. -/
theorem destinations_diverge (b : Bool) :
    destination b = Enforcement.destination .original b ∧
    destination true ≠ Enforcement.destination .amended2026 true := by
  cases b <;> decide

/-- Art. 6: the decisions open to economic dialogue are those under Art. 3. -/
def dialogueArticles : List Nat := [3]

end R1174

end EuLaw.Economy.Enforcement
