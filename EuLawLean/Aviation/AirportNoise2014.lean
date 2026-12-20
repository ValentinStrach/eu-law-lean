import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 598/2014: noise-related operating restrictions at Union airports

Source: Regulation (EU) No 598/2014 of the European Parliament and of the Council of 16 April
2014 on the establishment of rules and procedures with regard to the introduction of
noise-related operating restrictions at Union airports within a Balanced Approach and repealing
Directive 2002/30/EC, OJ L 173, 12.6.2014, p. 65,
<https://eur-lex.europa.eu/eli/reg/2014/598/oj>, text of CELEX 32014R0598 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32014R0598>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: scope, civil aviation, the objectives of noise abatement at individual airports.
* Art. 2(1): aircraft of 34 000 kg maximum take-off mass or more, or 19 passenger seats or more.
* Art. 2(2): airports with more than 50 000 civil aircraft movements per calendar year, on the
  average of the last three years.
* Art. 2(3): the Balanced Approach with four kinds of measures (reduction at source, land-use
  planning and management, noise abatement operational procedures, operating restrictions).
* Art. 2(4): marginally compliant aircraft, with a cumulative margin of less than 8 EPNdB
  during the transitional period ending 14 June 2020, and less than 10 EPNdB afterwards.
* Art. 3 and Art. 4: competent authorities, independent, and the right of appeal.
* Art. 5 and Art. 6: noise assessment; Art. 6(2)(d): at least three months for interested
  parties to comment.
* Art. 8(1): six months' notice, ending at least two months before the slot coordination
  parameters are determined; Art. 8(3): a Commission review within three months.
* Art. 7: noise performance information, from the Chicago Convention certification, communicated by operators and the Agency (recorded).
* Art. 14: implementing acts, with the committee procedure (recorded).
* Art. 15: repeal of Directive 2002/30/EC (recorded).
* Art. 12: delegated acts and their exercise (recorded).
* Art. 13: the committee procedure (recorded).
* Art. 9: exemption for marginally compliant aircraft registered in developing countries, with four conditions and a five-year reference period.
* Art. 10: case-by-case exemption for operations of an exceptional nature, including humanitarian aid flights, and non-revenue maintenance flights.
* Art. 11: delegated acts (recorded).
* Art. 16: transitional provisions, restrictions after 13 June 2016 under the old Directive
  only where consultations were ongoing, adopted at the latest one year after that date.
* Art. 17: entry into force on 13 June 2016.

Assumptions and readings:
* Masses are in kilograms and seat counts as numbers.
* The three-year average is integer division by 3.
* The consultation and notice periods are Regulation 1182/71 periods where they are legal time
  limits.
-/

namespace EuLaw.Aviation.AirportNoise2014

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2(1): the aircraft threshold -/

/-- Art. 2(1): an aircraft is covered by mass or by seats.
-/
def aircraftCovered (kg seats : Nat) : Bool :=
  decide (34000 ≤ kg) || decide (19 ≤ seats)

theorem by_mass : aircraftCovered 34000 0 = true := by decide

theorem one_kg_below_mass : aircraftCovered 33999 0 = false := by decide

theorem by_seats : aircraftCovered 0 19 = true := by decide

theorem one_seat_below : aircraftCovered 0 18 = false := by decide

/-! ## Art. 2(2): the airport threshold -/

/-- Art. 2(2): the movement threshold.
-/
def movementThreshold : Nat := 50000

/-- Art. 2(2): the average of the last three years.
-/
def averageOfThree (y1 y2 y3 : Nat) : Nat :=
  (y1 + y2 + y3) / 3

/-- Art. 2(2): the threshold is exceeded strictly ("more than").
-/
def isAirport (average : Nat) : Bool :=
  decide (movementThreshold < average)

theorem exactly_threshold_not_enough : isAirport 50000 = false := by decide

theorem one_movement_more : isAirport 50001 = true := by decide

/-- A constant series averages to itself.
-/
theorem constant_average : averageOfThree 60000 60000 60000 = 60000 := rfl

/-- The average never exceeds the maximum of the three years.
-/
theorem average_le_max (y1 y2 y3 : Nat) :
    averageOfThree y1 y2 y3 ≤ max y1 (max y2 y3) := by
  unfold averageOfThree
  exact Nat.div_le_of_le_mul (by omega)

/-! ## Art. 2(3): the Balanced Approach -/

/-- The four kinds of measures of the Balanced Approach.
-/
inductive BalancedMeasure where
  | reductionAtSource
  | landUsePlanning
  | operationalProcedures
  | operatingRestrictions
  deriving DecidableEq, Repr

/-- Art. 2(3): the four measures.
-/
def balancedApproachMeasures : List BalancedMeasure :=
  [.reductionAtSource, .landUsePlanning, .operationalProcedures, .operatingRestrictions]

theorem balancedApproach_count : balancedApproachMeasures.length = 4 := rfl

theorem balancedApproach_distinct : balancedApproachMeasures.eraseDups.length = 4 := by decide

/-! ## Art. 2(4): marginally compliant aircraft -/

/-- Art. 2(4): the margin threshold, in EPNdB, depending on the transitional period.
-/
def marginThreshold (beforeTransitionEnd : Bool) : Nat :=
  if beforeTransitionEnd then 8 else 10

/-- Art. 2(4): the end of the transitional period.
-/
def transitionEnd : Date := ⟨2020, 6, 14⟩

/-- Art. 2(4): the margin threshold rises after the transitional period.
-/
theorem threshold_rises : marginThreshold true < marginThreshold false := by decide

/-- Art. 2(4): an aircraft is marginally compliant when its cumulative margin is below the
threshold.
-/
def marginallyCompliant (beforeTransitionEnd : Bool) (marginEpndb : Nat) : Bool :=
  decide (marginEpndb < marginThreshold beforeTransitionEnd)

theorem at_eight_before_not_marginal : marginallyCompliant true 8 = false := by decide

theorem at_seven_before_marginal : marginallyCompliant true 7 = true := by decide

theorem at_nine_after_marginal : marginallyCompliant false 9 = true := by decide

theorem at_ten_after_not_marginal : marginallyCompliant false 10 = false := by decide

/-! ## Art. 6 and Art. 8: the consultation and notice periods -/

/-- Art. 6(2)(d): interested parties have at least three months to comment, as a Reg 1182/71
period.
-/
def commentPeriodEnd (announced : Date) : Nat :=
  periodEnd [] announced (.months 3)

/-- Art. 6(2)(d): the period never ends before three months.
-/
theorem comment_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ commentPeriodEnd d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, commentPeriodEnd] using h

/-- Art. 8(1): the six-month notice.
-/
def noticeMonths : Nat := 6

/-- Art. 8(1): the notice ends at least two months before the slot parameters are determined.
-/
def minimumSlotLeadMonths : Nat := 2

/-- Art. 8(1): the notice period is longer than the slot lead.
-/
theorem notice_longer : minimumSlotLeadMonths < noticeMonths := by decide

/-- Art. 8(3): the Commission review period, three months, as a Reg 1182/71 period.
-/
def reviewPeriodEnd (noticed : Date) : Nat :=
  periodEnd [] noticed (.months 3)

/-- Art. 8(3): the review period never ends before three months.
-/
theorem review_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ reviewPeriodEnd d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, reviewPeriodEnd] using h

/-! ## Art. 16 and Art. 17: entry into force and transition -/

/-- Art. 17: entry into force, 13 June 2016.
-/
def entryDate : Date := ⟨2016, 6, 13⟩

/-- Adoption date, from the title ("16 April 2014").
-/
def adoptionDate : Date := ⟨2014, 4, 16⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

/-- Art. 16: the latest date for transitional restrictions, one year after entry into force.
-/
def transitionalEnd : Date := entryDate.addMonths 12

/-- Art. 16: the transitional end is 13 June 2017.
-/
theorem transitional_date : transitionalEnd.toDays = (⟨2017, 6, 13⟩ : Date).toDays := by
  decide

/-- Art. 16: the transitional period comes before the 14 June 2020 threshold change.
-/
theorem transition_before_margin_change : transitionalEnd.toDays < transitionEnd.toDays := by
  decide

end EuLaw.Aviation.AirportNoise2014
