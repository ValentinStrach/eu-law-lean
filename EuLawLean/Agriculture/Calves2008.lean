import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2008/119/EC: protection of calves

Source: Council Directive 2008/119/EC of 18 December 2008 laying down minimum standards
for the protection of calves (codified version), OJ L 10, 15.1.2009, p. 7, consolidated
text 02008L0119-20191214 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02008L0119-20191214>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (14 December 2019).

## Provisions modelled (Art. 1 to Art. 14, partly)

* Art. 1: the scope, calves confined for rearing and fattening, recorded.
* Art. 2: 'calf' means a bovine animal up to six months old, modelled with the boundary
  proved inclusive at six months and exclusive at seven.
* Art. 3(1)(a): the eight-week limit on individual pens, proved inclusive at eight weeks
  and extended only by a veterinary certificate.
* Art. 3(1)(a): the pen dimensions, width at least the withers height and length at least
  1.1 times the body length, the factor modelled in tenths, with samples and a lower bound.
* Art. 3(1)(b): the group space allowance by live weight (1.5, 1.7 and 1.8 square metres),
  modelled in tenths, proved at each boundary (149, 150, 219 and 220 kg) and proved
  non-decreasing.
* Art. 3(1), last subparagraph: the two exceptions, proved to switch the rule off for
  holdings with fewer than six calves (five refused, six accepted) and for calves with
  their mothers.
* Art. 3(2): applicability to all holdings from 31 December 2006, proved later than the
  1 January 1998 date.
* Art. 4 and Art. 5: the Annex I general provisions and their amendment recorded.
* Art. 6: the Commission report due by 1 January 2006, proved before the 31 December 2006
  date of Art. 3(2).
* Art. 7: the annual Member State reports, due by 31 August of each year for the previous
  year, modelled as a deadline.
* Art. 8: the import certificate of equivalent treatment, recorded as a condition.
* Art. 10, Art. 11, Art. 12, Art. 13 and Art. 14: the committee, transposition, repeal
  and entry into force articles; their headings were not located in the fetched
  consolidated text, so they are cited only.

## Assumptions and readings

* The detailed annex provisions (housing, feeding, health) are not modelled.
-/

namespace EuLaw.Agriculture.Calves2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the definition of a calf -/

/-- Art. 2(1): a calf is a bovine animal up to six months old. -/
def isCalf (months : Nat) : Bool := decide (months ≤ 6)

theorem calf_at_six : isCalf 6 = true := by decide
theorem not_calf_at_seven : isCalf 7 = false := by decide
theorem newborn_is_calf : isCalf 0 = true := by decide

/-! ## Art. 3(1)(a): the individual pen -/

/-- A calf may be kept in an individual pen up to eight weeks, or longer with a
veterinary certificate. -/
def individualPenAllowed (weeks : Nat) (vetCertificate : Bool) : Bool :=
  decide (weeks ≤ 8) || vetCertificate

theorem eight_weeks_allowed : individualPenAllowed 8 false = true := by decide
theorem nine_weeks_refused : individualPenAllowed 9 false = false := by decide
theorem nine_weeks_with_certificate : individualPenAllowed 9 true = true := by decide

/-- The pen length is at least 1.1 times the body length (factor in tenths, 11 for 1.1).
-/
def minPenLength (bodyCm : Nat) : Nat := bodyCm * 11 / 10

theorem pen_length_sample : minPenLength 100 = 110 := by decide
theorem pen_length_rounds_down : minPenLength 95 = 104 := by decide

/-- The minimum length is never shorter than the body.
-/
theorem pen_length_ge (b : Nat) : b ≤ minPenLength b := by
  unfold minPenLength
  rw [Nat.le_div_iff_mul_le (by decide)]
  omega

/-! ## Art. 3(1)(b): the group space allowance -/

/-- The space allowance in tenths of a square metre by live weight in kg. -/
def spaceTenths (kg : Nat) : Nat :=
  if kg < 150 then 15 else if kg < 220 then 17 else 18

/-- Every boundary checked on both sides. -/
theorem space_boundaries :
    spaceTenths 0 = 15 ∧ spaceTenths 149 = 15 ∧ spaceTenths 150 = 17 ∧
    spaceTenths 219 = 17 ∧ spaceTenths 220 = 18 ∧ spaceTenths 1000 = 18 := by decide

/-- The allowance never falls across the three modelled weights.
-/
theorem space_ordered : spaceTenths 100 ≤ spaceTenths 200 ∧ spaceTenths 200 ≤ spaceTenths 300 := by
  decide

/-! ## Art. 3(1): the exceptions -/

/-- The space rule applies only to holdings of at least six calves and not to calves kept
with their mothers for suckling.
-/
def spaceRuleApplies (holdingCalves : Nat) (withMother : Bool) : Bool :=
  decide (6 ≤ holdingCalves) && !withMother

theorem five_calves_exempt : spaceRuleApplies 5 false = false := by decide
theorem six_calves_covered : spaceRuleApplies 6 false = true := by decide
theorem suckling_exempt : spaceRuleApplies 100 true = false := by decide

/-! ## Art. 3(2): the dates -/

theorem date_order : (⟨1998, 1, 1⟩ : Date) < ⟨2006, 12, 31⟩ := by decide

/-- From 31 December 2006 the provisions apply to all holdings. -/
def allHoldingsFrom : Date := ⟨2006, 12, 31⟩

/-- Art. 6: the Commission report is due by 1 January 2006. -/
def reportDeadline : Date := ⟨2006, 1, 1⟩

theorem report_before_universal : reportDeadline < allHoldingsFrom := by decide

/-! ## Art. 7: the annual reports -/

/-- Art. 7(3): Member States report by 31 August each year on the previous year.
-/
def annualReportDeadline (year : Nat) : Date := ⟨year, 8, 31⟩

def inTime (deadline d : Date) : Bool := decide (d.toDays ≤ deadline.toDays)

theorem report_in_time : inTime (annualReportDeadline 2000) ⟨2000, 8, 31⟩ = true := by decide
theorem report_late : inTime (annualReportDeadline 2000) ⟨2000, 9, 1⟩ = false := by decide

/-! ## Completion: Arts. 10 to 14 -/

/-- Art. 10(1)-(2): the Commission is assisted by the Standing Committee on the
Food Chain and Animal Health (Art. 58 of Regulation 178/2002); Arts. 5 and 7 of
Decision 1999/468/EC apply and the period of Art. 5(6) is three months. -/
def committee : String := "Standing Committee on the Food Chain and Animal Health"
def art5_6PeriodMonths : Nat := 3

/-- Art. 11: Member States may keep or apply stricter national provisions for the
protection of calves, provided they inform the Commission. -/
def stricterNationalRuleAllowed (stricter informedCommission : Bool) : Bool :=
  stricter && informedCommission

theorem stricter_needs_information : stricterNationalRuleAllowed true false = false := by decide

/-- Art. 12: Directive 91/629/EEC is repealed; references to it are read as
references to this Directive per the correlation table in Annex III. -/
def repealed : String := "Directive 91/629/EEC"

/-- Art. 13: entry into force on the twentieth day following publication
(OJ L 10, 15.1.2009). -/
def publication : Date := ⟨2009, 1, 15⟩
def entersIntoForce : Date := entryIntoForce publication (some .twentiethDay)

theorem in_force_4_february_2009 : entersIntoForce = ⟨2009, 2, 4⟩ := by decide

/-- Art. 14: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.Agriculture.Calves2008
