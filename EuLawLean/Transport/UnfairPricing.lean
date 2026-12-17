import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 4057/86: unfair pricing practices in maritime transport

Source: Council Regulation (EEC) No 4057/86 of 22 December 1986 on unfair pricing practices in
maritime transport, OJ L 378, 31.12.1986, p. 14, ELI
<http://data.europa.eu/eli/reg/1986/4057/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31986R4057>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 18 fixes the entry into force on 1 July 1987, after adoption on 22 December 1986.

## Provisions modelled

* Art. 2: a redressive duty only for an actual major injury; a threat of injury leads to an
  examination only, both directions proved.
* Art. 3(b): unfair pricing practices, rates lower than normal for at least six months and made
  possible by non-commercial advantages of a third State, the five/six month boundary proved and
  each condition proved necessary.
* Art. 3(c): the normal freight rate, the comparable actual rate when there is one, otherwise
  the constructed rate of costs plus a reasonable margin of profit.
* Art. 4: the nine injury indicators as data, counted and distinct, and the non-attribution of
  injury caused by other factors.
* Art. 5: a complaint needs evidence of both the practice and the injury.
* Art. 6: the four consultation matters as data.
* Art. 7: the investigation period of not less than six months before initiation, the boundary
  proved.
* Art. 9: the proceeding stands terminated when the Council has not decided within one month,
  both directions proved.
* Art. 11: the Council's two-month decision period as a Regulation 1182/71 period.
* Art. 13(3): the duty ceiling is the normal minus the charged rate, and the duty actually
  imposed is the lesser of that ceiling and the adequate amount, proved never above the ceiling.
* Art. 13(4)(b): the 90-day retroactive window after breach or withdrawal of an undertaking,
  proved at both boundaries and for a later date.
* Art. 14: a review at an interested party's request needs at least one year since the
  investigation, the boundary proved.
* Art. 15: the five-year lapse and the six-month notice window, proved to start six months
  before expiry and not seven.
* Art. 16: the three-month refund application period as a Regulation 1182/71 period.
* Art. 18: entry into force on 1 July 1987, proved after adoption.

## Assumptions and readings

* Art. 3(b): "at least six months" is modelled as a number of consecutive months.
* Art. 3(c) chooses the comparable rate when available, the constructed rate otherwise, as the
  text's "or otherwise" says.
* Art. 13(3): the "adequate" amount is the lesser duty that would remove the injury, an input;
  the imposed duty is its minimum with the ceiling.
* Art. 13(4)(b): dates are day numbers.
* Art. 15: dates use `Date.addMonths`; the notice window is the six months before expiry.
* Not modelled, and named in the articles JSON: Arts. 1 (objective), 8 (confidentiality),
  10 (undertakings beyond the boundary modelled), 12 (trade-policy considerations),
  17 (final provisions, which the CELLAR article list omits).
-/

namespace EuLaw.Transport.UnfairPricing

open EuLaw.Time

/-! ## Art. 2: when a redressive duty may be applied -/

/-- Art. 2: a redressive duty answers an actual major injury; a mere threat leads to an
    examination only. -/
def dutyAllowed (majorInjury : Bool) : Bool :=
  majorInjury

theorem injury_allows_duty : dutyAllowed true = true := rfl

theorem threat_alone_does_not : dutyAllowed false = false := rfl

/-! ## Art. 3: definitions -/

/-- Art. 3(b): the minimum duration of the lower rates, six months. -/
def minimumMonths : Nat := 6

/-- Art. 3(b): unfair pricing needs rates below normal, sustained for at least six months, and
    made possible by non-commercial advantages granted by a third State. -/
def isUnfairPricing (belowNormalRates : Bool) (consecutiveMonths : Nat)
    (thirdStateAdvantages : Bool) : Bool :=
  belowNormalRates && decide (minimumMonths ≤ consecutiveMonths) && thirdStateAdvantages

/-- Five months of lower rates do not suffice. -/
theorem five_months_not_enough : isUnfairPricing true 5 true = false := by decide

/-- Six months do. -/
theorem six_months_enough : isUnfairPricing true 6 true = true := by decide

/-- Without State advantages there is no unfair pricing, however long the rates stayed low. -/
theorem needs_advantages (m : Nat) : isUnfairPricing true m false = false := by
  unfold isUnfairPricing
  cases decide (minimumMonths ≤ m) <;> rfl

/-- Without lower-than-normal rates there is none either. -/
theorem needs_low_rates (m : Nat) (a : Bool) : isUnfairPricing false m a = false := rfl

/-- Art. 3(c): the normal freight rate is the comparable rate actually charged, or otherwise
    the constructed rate, costs plus a reasonable margin of profit. -/
def normalRate (comparableRate : Option Nat) (costs profit : Nat) : Nat :=
  match comparableRate with
  | some r => r
  | none => costs + profit

/-- A comparable rate is used as it stands. -/
theorem comparable_used : normalRate (some 120) 100 20 = 120 := rfl

/-- Without one, the constructed rate is used. -/
theorem constructed_when_absent : normalRate none 100 20 = 120 := rfl

theorem constructed_is_cost_plus_profit (c p : Nat) : normalRate none c p = c + p := rfl

/-! ## Art. 4: injury -/

/-- The economic indicators of Art. 4(1)(b). -/
inductive InjuryIndicator where
  | sailings
  | capacityUtilisation
  | cargoBookings
  | marketShare
  | freightRates
  | profits
  | returnOnCapital
  | investment
  | employment
  deriving DecidableEq, Repr

/-- The nine indicators, in the order of the text. -/
def injuryIndicators : List InjuryIndicator :=
  [.sailings, .capacityUtilisation, .cargoBookings, .marketShare, .freightRates, .profits,
   .returnOnCapital, .investment, .employment]

theorem injuryIndicators_length : injuryIndicators.length = 9 := rfl

theorem injuryIndicators_nodup : injuryIndicators.Nodup := by decide

/-- Art. 4(3): injury caused by other factors is not attributed to the unfair pricing. -/
def attributableToPractices (otherFactorsAlsoCausing : Bool) : Bool :=
  !otherFactorsAlsoCausing

theorem not_attributed_with_other_causes : attributableToPractices true = false := rfl

theorem attributed_without_other_causes : attributableToPractices false = true := rfl

/-! ## Arts. 5 and 6: complaint and consultation -/

/-- Art. 5(2): a complaint needs sufficient evidence of the practice and of the injury
    resulting from it. -/
def complaintAdmissible (evidenceOfPractice evidenceOfInjury : Bool) : Bool :=
  evidenceOfPractice && evidenceOfInjury

theorem evidence_of_practice_alone : complaintAdmissible true false = false := rfl

theorem evidence_of_injury_alone : complaintAdmissible false true = false := rfl

theorem admissible_with_both : complaintAdmissible true true = true := rfl

/-- The four matters consultation covers, Art. 6(4)(a) to (d). -/
inductive ConsultationMatter where
  | existenceAndAmount
  | injury
  | causalLink
  | appropriateMeasures
  deriving DecidableEq, Repr

/-- Art. 6(4), in the order of the text. -/
def consultationMatters : List ConsultationMatter :=
  [.existenceAndAmount, .injury, .causalLink, .appropriateMeasures]

theorem consultationMatters_length : consultationMatters.length = 4 := rfl

theorem consultationMatters_nodup : consultationMatters.Nodup := by decide

/-! ## Art. 7: investigation period -/

/-- Art. 7(1)(c): the investigation normally covers not less than six months before the
    initiation of the proceeding. -/
def investigationPeriodOk (months : Nat) : Bool :=
  decide (minimumMonths ≤ months)

theorem five_months_refused : investigationPeriodOk 5 = false := by decide

theorem six_months_accepted : investigationPeriodOk 6 = true := by decide

/-! ## Art. 9: termination -/

/-- Art. 9(1): the proceeding stands terminated if the Council has not decided otherwise within
    one month. -/
def staysTerminated (councilDecidedWithinMonth : Bool) : Bool :=
  !councilDecidedWithinMonth

theorem terminated_when_council_silent : staysTerminated false = true := rfl

theorem not_terminated_when_council_decides : staysTerminated true = false := rfl

/-! ## Art. 11: the Council's two months -/

/-- Art. 11: day number at whose end the Council's two-month decision period expires
    (a Regulation 1182/71 period, holidays are a parameter). -/
def councilDecisionDeadline (hol : List Date) (proposal : Date) : Nat :=
  Reg1182_71.periodEnd hol proposal (.months 2)

/-- The deadline never falls before two months after the proposal. -/
theorem lastDay_le_councilDecisionDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDecisionDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-! ## Art. 13: duties -/

/-- Art. 13(3): the duty may not exceed the difference between the freight rate charged and the
    normal freight rate. -/
def dutyCeiling (charged normal : Nat) : Nat :=
  normal - charged

/-- Art. 13(3): the duty actually imposed is the lesser of that ceiling and the amount adequate
    to remove the injury. -/
def actualDuty (charged normal adequate : Nat) : Nat :=
  min (dutyCeiling charged normal) adequate

/-- The imposed duty never exceeds the ceiling. -/
theorem actual_le_ceiling (c n a : Nat) : actualDuty c n a ≤ dutyCeiling c n :=
  Nat.min_le_left _ _

/-- When the adequate amount is above the ceiling, the ceiling is imposed. -/
theorem ceiling_when_adequate_high (c n a : Nat) (h : dutyCeiling c n ≤ a) :
    actualDuty c n a = dutyCeiling c n :=
  Nat.min_eq_left h

/-- When the adequate amount is below it, the lesser duty is imposed. -/
theorem lesser_duty_taken (c n a : Nat) (h : a ≤ dutyCeiling c n) :
    actualDuty c n a = a :=
  Nat.min_eq_right h

/-- Art. 13(4)(b): after breach or withdrawal of an undertaking, duties may reach cargo loaded
    or discharged not more than 90 days before the application date (day numbers). -/
def withinRetroWindow (applicationDate loadingDate : Nat) : Bool :=
  decide (loadingDate ≤ applicationDate ∧ applicationDate ≤ loadingDate + 90)

/-- Ninety days before: within the window. -/
theorem ninety_days_before : withinRetroWindow 1000 910 = true := by decide

/-- Ninety-one days before: outside. -/
theorem ninety_one_days_before : withinRetroWindow 1000 909 = false := by decide

/-- After the application date: outside. -/
theorem after_application : withinRetroWindow 1000 1001 = false := by decide

/-! ## Art. 14: review -/

/-- Art. 14(1): a review at an interested party's request needs at least one year since the
    conclusion of the investigation. -/
def reviewAllowed (yearsSinceInvestigation : Nat) : Bool :=
  decide (1 ≤ yearsSinceInvestigation)

theorem review_too_early : reviewAllowed 0 = false := by decide

theorem review_after_one_year : reviewAllowed 1 = true := by decide

/-! ## Art. 15: lapse and notice -/

/-- Art. 15(1): measures lapse five years after entry into force, last amendment or
    confirmation. -/
def lapseDate (measureStart : Date) : Date :=
  measureStart.addMonths 60

/-- Art. 15(2): the expiry notice is published within the six months before expiry. -/
def inNoticeWindow (expiry notice : Date) : Bool :=
  decide (notice.addMonths 6 ≥ expiry ∧ notice ≤ expiry)

/-- Six months before expiry: in the window. -/
theorem six_months_before : inNoticeWindow ⟨2026, 6, 1⟩ ⟨2026, 1, 1⟩ = true := by decide

/-- Just under six months before: outside. -/
theorem under_six_months_before : inNoticeWindow ⟨2026, 6, 1⟩ ⟨2025, 11, 30⟩ = false := by
  decide

/-- After expiry: outside. -/
theorem after_expiry : inNoticeWindow ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = false := by decide

/-! ## Art. 16: refund -/

/-- Art. 16(2): day number at whose end the three-month refund application period expires
    (a Regulation 1182/71 period). -/
def refundDeadline (hol : List Date) (determination : Date) : Nat :=
  Reg1182_71.periodEnd hol determination (.months 3)

/-- The deadline never falls before three months after the determination. -/
theorem lastDay_le_refundDeadline (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ refundDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 3)

/-! ## Art. 18: entry into force -/

/-- Art. 18: entry into force on 1 July 1987. -/
def entryDate : Date := ⟨1987, 7, 1⟩

/-- The Regulation was adopted on 22 December 1986. -/
def adoptionDate : Date := ⟨1986, 12, 22⟩

theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-! ## Art. 1: objective -/

/-- Art. 1: the procedure targets unfair pricing by third-country shipowners in international
    cargo liner shipping that seriously disrupts the freight pattern on a route to, from or
    within the Community and causes or threatens major injury. -/
def withinObjective (thirdCountryOwner linerCargo communityRoute seriousDisruption injuryOrThreat : Bool) :
    Bool :=
  thirdCountryOwner && linerCargo && communityRoute && seriousDisruption && injuryOrThreat

theorem community_owner_outside : withinObjective false true true true true = false := rfl

theorem threat_suffices : withinObjective true true true true true = true := rfl

/-! ## Art. 8: confidentiality -/

/-- Art. 8(2): confidential information is revealed only with the supplier's specific
    permission. -/
def mayReveal (confidentialRequested supplierPermits : Bool) : Bool :=
  !confidentialRequested || supplierPermits

theorem confidential_kept : mayReveal true false = false := rfl

/-- Art. 8(2)(b): a confidentiality request must give reasons and a non-confidential summary
    (or why none is possible). -/
def requestValid (reasons summaryOrWhyNot : Bool) : Bool := reasons && summaryOrWhyNot

/-- Art. 8(4): an unwarranted request, with the supplier refusing disclosure, lets the
    information be disregarded; so does a warranted one without any summary. -/
def mayDisregard (warranted supplierRefusesDisclosure summaryGiven : Bool) : Bool :=
  (!warranted && supplierRefusesDisclosure) || (warranted && !summaryGiven)

theorem unwarranted_disregarded : mayDisregard false true true = true := rfl

theorem warranted_with_summary_kept : mayDisregard true true true = false := rfl

/-! ## Art. 10: undertakings -/

/-- Art. 10(1): an acceptable undertaking may end the investigation without duties; save in
    exceptional circumstances it must come before the end of the Art. 7(4)(c)(iii) period. -/
def undertakingAdmissible (offeredInPeriod exceptional : Bool) : Bool :=
  offeredInPeriod || exceptional

theorem late_undertaking : undertakingAdmissible false false = false := rfl

/-- Art. 10(3): not offering an undertaking does not prejudice the case. -/
def prejudicesCase (_undertakingRefused : Bool) : Bool := false

theorem refusal_no_prejudice : prejudicesCase true = false := rfl

/-! ## Art. 12: considerations for the duties -/

/-- Art. 12: the Council also weighs external trade policy, port interests and shipping
    policy of the Member States concerned. -/
def dutyConsiderations : List String :=
  ["external trade policy", "port interests", "shipping policy"]

theorem dutyConsiderations_count : dutyConsiderations.length = 3 := rfl

end EuLaw.Transport.UnfairPricing
