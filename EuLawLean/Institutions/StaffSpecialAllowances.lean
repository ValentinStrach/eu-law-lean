import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.StaffRegulations
import EuLawLean.Institutions.ShiftworkAllowance

/-!
# Special allowances for particularly arduous work: Council Regulation (EC, Euratom) No 858/2004

Source: Council Regulation (EC, Euratom) No 858/2004 of 29 April 2004 determining the rates and
conditions of the special allowances provided for in Article 56c of the Staff Regulations which
may be granted to compensate for particularly arduous working conditions, OJ L 161, 30.4.2004,
p. 14, corrected by the corrigendum OJ L 206, 9.6.2004, p. 6 (which republishes the whole text),
ELI <http://data.europa.eu/eli/reg/2004/858/oj>, CELEX 32004R0858.

## Version used

Consolidated version 02004R0858-20040501, the only one listed by EUR-Lex (it exists only in
Dutch and also takes in a Dutch-only corrigendum, OJ L 205, 6.8.2005, p. 39). The English
wording is that of the corrigendum OJ L 206, 9.6.2004; its figures match the OJ L 161 text and
the Dutch consolidated text. EUR-Lex marks the act as in force with no end date and records no
amending act, only the two corrigenda (checked on 24 December 2026).

## Checked figures and rules

* Art. 1: special allowances for officials called upon to do particularly arduous work.
* Art. 2: allowances in points; one point is 0,032 % of the basic salary of grade 1, step 1
  (footnote: grade D*1, step 1 from 1 May 2004 to 30 April 2006); adjusted by the correction
  coefficient; paid monthly. Grade 1 step 1 is now AST 1, step 1, the Art. 66 figure of
  `StaffRegulations.minimumSubsistence` (EUR 3 754,39, table of 1 July 2025). That salary is
  updated each year under Art. 65 and Annex XI of the Staff Regulations, so the euro value of a
  point moves with it; the 0,032 % rate and the points of this act have never been amended.
* Art. 3(1): sixteen conditions with points per hour of actual work for function groups AD and
  AST: I(a) 10, 50, 34, 25, 20; I(b) 16, 10, 6, 2, 2; II(a) 2; II(b) 2 (more than 85 dB);
  II(c) 2 and 5 (more than 6 metres), II(c) granted by decision of the appointing authority
  after consulting, where appropriate, a joint committee; III(a) 2 (substances in the Annex);
  III(b) 5 (certified explosives expert).
* Art. 3(2): prompt chronological record of the work; the appointing authority may dispense
  with it where the hours can be taken as the same every month.
* Art. 4: no aggregation within item I, nor within items II and III, nor between I and III;
  where more than one allowance would be due at the same time only the highest is paid.
* Art. 5: at most 1 500 points per official per month, subject to Art. 2 of Regulation 300/76
  (600 points for an official entitled to the shiftwork allowance, checked in the consolidated
  version 01976R0300-20190101 and reused from `ShiftworkAllowance.arduousCap`).
* Art. 6: by analogy to temporary, auxiliary and contract staff.
* Art. 7: report to the Council in April each year (numbers and hours; expenditure).
* Art. 8: Regulation 1799/72 repealed on the day this Regulation enters into force.
* Art. 9: entry into force on 1 May 2004.
* Annex: the four groups of substances (A corrosive and asphyxiating, B toxic, C highly
  flammable or explosive, D dirty), each in handling and in technical processes.

## Assumptions

* Art. 4, first paragraph: "nor may those provided for in items II and III" is read as treating
  items II and III together as one group (so II cannot be aggregated with III either). The other
  reading (no aggregation within II and within III separately) is `payablePerHourAlt`; the two
  differ only where conditions of items II and III arise at the same time
  (`readings_differ_example`), and the main reading never pays more (`main_le_alt`).
* Art. 4, third paragraph: for conditions arising at the same time, the payable points per hour
  are those of the admissible combination with the most points (one condition of item I plus
  one of item II, or one condition of item III alone).
* Hours of actual work are whole hours. Amounts are in euro cents; the point value is applied
  to the total points in one step, rounding down once; the correction coefficient is in basis
  points (10000 = 100 %), rounding down.
* Art. 5: the cap applies to the monthly total of points before conversion to money.
* Whether the conditions of Art. 3(1) are met in fact (for example "particularly uncomfortable"
  clothing, "exceptional risks", "conditions which make the work arduous") is an input.

Not modelled: the appointing authority's supervision procedure under Art. 3(2) beyond the
dispensation rule, the content of the Art. 7 report, the amendment clause of the Annex, the
current correction coefficients and the annual salary updates.
-/

namespace EuLaw.Institutions.StaffSpecialAllowances

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3(1): the conditions and their points -/

/-- Art. 3(1): the three items of the table. -/
inductive Item where
  /-- Item I: safety of the individual. -/
  | safety
  /-- Item II: place of work. -/
  | place
  /-- Item III: nature of work. -/
  | nature
  deriving DecidableEq, Repr

/-- Art. 3(1): the sixteen special working conditions of the table. -/
inductive Condition where
  /-- Art. 3(1), I(a)(1): special heavy clothing. -/
  | heavyClothing
  /-- Art. 3(1), I(a)(2): self-contained protective suits against fire. -/
  | fireSuit
  /-- Art. 3(1), I(a)(3): other self-contained protective suits. -/
  | otherSelfContainedSuit
  /-- Art. 3(1), I(a)(4): protective clothing with self-contained breathing apparatus. -/
  | clothingSelfContainedBreathing
  /-- Art. 3(1), I(a)(5): other protective clothing with breathing apparatus. -/
  | clothingOtherBreathing
  /-- Art. 3(1), I(b)(1): self-contained breathing apparatus. -/
  | selfContainedBreathing
  /-- Art. 3(1), I(b)(2): complete respirators. -/
  | completeRespirator
  /-- Art. 3(1), I(b)(3): anti-dust respirators. -/
  | antiDustRespirator
  /-- Art. 3(1), I(b)(4): other protective apparatus against toxic, asphyxiating, corrosive
      substances. -/
  | otherProtectiveApparatus
  /-- Art. 3(1), I(b)(5): glove-boxes and remote handling devices. -/
  | gloveBox
  /-- Art. 3(1), II(a): confined spaces without daylight, cluttered, crossed by high-tension
      cables or high-temperature pipework. -/
  | confined
  /-- Art. 3(1), II(b): spaces with an average sound volume exceeding 85 decibels. -/
  | noisy
  /-- Art. 3(1), II(c)(1): underground passages. -/
  | underground
  /-- Art. 3(1), II(c)(2): work more than 6 metres above the ground with exceptional risks. -/
  | height
  /-- Art. 3(1), III(a): handling or working with substances listed in the Annex in arduous
      conditions. -/
  | annexSubstances
  /-- Art. 3(1), III(b): work with explosives as a certified explosives expert. -/
  | explosivesExpert
  deriving DecidableEq, Repr

/-- Art. 3(1): all sixteen conditions, in the order of the table. -/
def allConditions : List Condition :=
  [.heavyClothing, .fireSuit, .otherSelfContainedSuit, .clothingSelfContainedBreathing,
   .clothingOtherBreathing, .selfContainedBreathing, .completeRespirator, .antiDustRespirator,
   .otherProtectiveApparatus, .gloveBox, .confined, .noisy, .underground, .height,
   .annexSubstances, .explosivesExpert]

/-- Art. 3(1): the item of the table to which a condition belongs. -/
def Condition.item : Condition → Item
  | .heavyClothing | .fireSuit | .otherSelfContainedSuit | .clothingSelfContainedBreathing
  | .clothingOtherBreathing | .selfContainedBreathing | .completeRespirator
  | .antiDustRespirator | .otherProtectiveApparatus | .gloveBox => .safety
  | .confined | .noisy | .underground | .height => .place
  | .annexSubstances | .explosivesExpert => .nature

/-- Art. 3(1): points per hour of actual work, for function groups AD and AST. -/
def Condition.points : Condition → Nat
  | .heavyClothing => 10
  | .fireSuit => 50
  | .otherSelfContainedSuit => 34
  | .clothingSelfContainedBreathing => 25
  | .clothingOtherBreathing => 20
  | .selfContainedBreathing => 16
  | .completeRespirator => 10
  | .antiDustRespirator => 6
  | .otherProtectiveApparatus => 2
  | .gloveBox => 2
  | .confined => 2
  | .noisy => 2
  | .underground => 2
  | .height => 5
  | .annexSubstances => 2
  | .explosivesExpert => 5

/-- Art. 3(1), II(c): dangerous sites; the allowance is granted by decision of the appointing
    authority after consulting, where appropriate, a joint committee. -/
def Condition.needsAppointingAuthorityDecision : Condition → Bool
  | .underground | .height => true
  | _ => false

/-- Art. 3(1): the table has sixteen conditions: ten in item I, four in II, two in III. -/
theorem condition_counts :
    allConditions.length = 16 ∧
    (allConditions.filter (·.item == .safety)).length = 10 ∧
    (allConditions.filter (·.item == .place)).length = 4 ∧
    (allConditions.filter (·.item == .nature)).length = 2 := by decide

/-- Art. 3(1), I(a)(2): the self-contained protective suit against fire is the highest rate of
    the table, 50 points per hour. -/
theorem fireSuit_highest : ∀ c ∈ allConditions, c.points ≤ Condition.fireSuit.points := by
  decide

/-- Art. 3(1): every condition is worth at least 2 points per hour. -/
theorem points_at_least_two : ∀ c ∈ allConditions, 2 ≤ c.points := by decide

/-- Art. 3(1): no condition of items II or III is worth more than 5 points per hour. -/
theorem place_nature_at_most_five :
    ∀ c ∈ allConditions, c.item ≠ .safety → c.points ≤ 5 := by decide

/-- Art. 3(1), II(c): only the two dangerous-site conditions need a decision of the appointing
    authority. -/
theorem decision_only_dangerous_sites :
    (allConditions.filter (·.needsAppointingAuthorityDecision)) = [.underground, .height] := by
  decide

/-! ## Art. 3(2): the record of work -/

/-- Art. 3(2): the work must be recorded promptly and in chronological order, unless the hours
    can be taken as the same every month and the appointing authority dispenses with the
    record. -/
def recordRequired (hoursConstantEachMonth dispensedByAuthority : Bool) : Bool :=
  !(hoursConstantEachMonth && dispensedByAuthority)

/-- Art. 3(2): the authority may dispense with the record only where the hours are constant. -/
theorem record_required_if_hours_vary (d : Bool) : recordRequired false d = true := by
  cases d <;> rfl

/-! ## Art. 4: no aggregation, highest allowance only -/

/-- Art. 4, first and second paragraphs (main reading): two allowances may be aggregated only
    if one falls under item I and the other under item II. -/
def aggregable (a b : Item) : Bool :=
  (a == .safety && b == .place) || (a == .place && b == .safety)

/-- Art. 4, first paragraph: allowances within item I are not aggregated. -/
theorem not_within_safety : aggregable .safety .safety = false := rfl

/-- Art. 4, second paragraph: items I and III are not aggregated. -/
theorem not_safety_nature : aggregable .safety .nature = false := rfl

/-- Art. 4 (main reading): item II is not aggregated with item III. -/
theorem not_place_nature : aggregable .place .nature = false := rfl

/-- Art. 4: items I and II may be aggregated. -/
theorem safety_place : aggregable .safety .place = true := rfl

/-- Helper for Art. 4: the highest points among the conditions of one item. -/
def maxOfItem (i : Item) (cs : List Condition) : Nat :=
  (cs.filter (·.item == i)).foldl (fun m c => max m c.points) 0

/-- Art. 4, third paragraph (main reading): the points per hour for conditions arising at the
    same time: the best admissible combination, one condition of item I with one of item II,
    or one condition of item III alone. -/
def payablePerHour (cs : List Condition) : Nat :=
  max (maxOfItem .safety cs + maxOfItem .place cs) (maxOfItem .nature cs)

/-- Art. 4, other reading of the first paragraph: no aggregation within II and within III
    separately, so II may be aggregated with III. -/
def payablePerHourAlt (cs : List Condition) : Nat :=
  max (maxOfItem .safety cs + maxOfItem .place cs) (maxOfItem .place cs + maxOfItem .nature cs)

/-- Art. 4: the main reading never pays more than the other reading. -/
theorem main_le_alt (cs : List Condition) : payablePerHour cs ≤ payablePerHourAlt cs := by
  unfold payablePerHour payablePerHourAlt
  omega

/-- Art. 4: the readings differ where items II and III arise at the same time: noisy space and
    explosives work give 5 points under the main reading and 7 under the other. -/
theorem readings_differ_example :
    payablePerHour [.noisy, .explosivesExpert] = 5 ∧
    payablePerHourAlt [.noisy, .explosivesExpert] = 7 := by decide

/-- Art. 4, first paragraph: two item I conditions at the same time give only the highest
    (fire suit and anti-dust respirator: 50, not 56). -/
theorem two_safety_highest_only : payablePerHour [.fireSuit, .antiDustRespirator] = 50 := by
  decide

/-- Art. 4, second paragraph: item I and item III at the same time give only the highest. -/
theorem safety_nature_highest_only :
    payablePerHour [.gloveBox, .explosivesExpert] = 5 := by decide

/-- Art. 4: items I and II at the same time are aggregated. -/
theorem safety_place_aggregated : payablePerHour [.fireSuit, .height] = 55 := by decide

/-- Art. 3(1): a single condition gives its own points. -/
theorem single_condition : ∀ c ∈ allConditions, payablePerHour [c] = c.points := by decide

/-! ## Art. 5: the monthly cap -/

/-- Art. 5: at most 1 500 points per official per month. -/
def monthlyCap : Nat := 1500

/-- Art. 5 with Art. 2 of Regulation 300/76: an official entitled to the shiftwork allowance
    receives at most 600 points; otherwise at most 1 500. -/
def capFor (shiftworkAllowance : Bool) : Nat :=
  if shiftworkAllowance then ShiftworkAllowance.arduousCap else monthlyCap

/-- Art. 5 with Art. 2 of Regulation 300/76: the shiftwork cap is the lower one. -/
theorem shiftwork_cap_lower : capFor true < capFor false := by decide

/-- One period of work in a month: the conditions arising at the same time and the hours of
    actual work under them (Art. 3(1) and Art. 4). -/
structure WorkPeriod where
  /-- Art. 3(1): the conditions arising at the same time during the period. -/
  conditions : List Condition
  /-- Art. 3(1): hours of actual work. -/
  hours : Nat
  deriving Repr

/-- Arts. 3 and 4: the points earned in a month before the cap. -/
def rawMonthlyPoints (ps : List WorkPeriod) : Nat :=
  ps.foldl (fun acc p => acc + p.hours * payablePerHour p.conditions) 0

/-- Art. 5: the points paid in a month, capped. -/
def monthlyPoints (shiftworkAllowance : Bool) (ps : List WorkPeriod) : Nat :=
  min (rawMonthlyPoints ps) (capFor shiftworkAllowance)

/-- Art. 5: the monthly points never exceed 1 500. -/
theorem monthly_points_le_cap (s : Bool) (ps : List WorkPeriod) :
    monthlyPoints s ps ≤ monthlyCap := by
  unfold monthlyPoints capFor
  cases s <;> simp [ShiftworkAllowance.arduousCap, monthlyCap] <;> omega

/-- Art. 5 with Art. 2 of Regulation 300/76: with a shiftwork allowance, at most 600 points. -/
theorem shiftwork_points_le_600 (ps : List WorkPeriod) : monthlyPoints true ps ≤ 600 := by
  unfold monthlyPoints capFor
  simp only [ite_true, ShiftworkAllowance.arduousCap]
  exact Nat.min_le_right _ _

/-- Art. 5: 30 hours in a fire suit (1 500 points) reach the cap exactly. -/
theorem thirty_fire_suit_hours_at_cap :
    rawMonthlyPoints [⟨[.fireSuit], 30⟩] = monthlyCap := by decide

/-! ## Art. 2: value of a point and monthly amount -/

/-- Art. 2: one point is 0,032 % of the basic salary of grade 1, step 1, i.e. 32 per 100 000. -/
def pointRatePer100k : Nat := 32

/-- Art. 2: the reference salary now in use, AST 1 step 1 of the Art. 66 table of the Staff
    Regulations (1 July 2025), in cents. -/
def referenceSalaryCents : Nat := StaffRegulations.minimumSubsistence

/-- Art. 2: the reference salary is the Art. 66 basic salary of grade 1, step 1. -/
theorem reference_is_grade1_step1 :
    StaffRegulations.basicSalary ⟨.AST, 1⟩ 1 = some referenceSalaryCents :=
  StaffRegulations.minimumSubsistence_eq

/-- Art. 2: the amount in cents for a number of points, before the correction coefficient
    (rounded down once). -/
def pointsToCents (points salaryCents : Nat) : Nat :=
  points * salaryCents * pointRatePer100k / 100000

/-- Art. 2: the correction coefficient in basis points applied to the amount (rounded down). -/
def adjust (cents coefficientBp : Nat) : Nat := cents * coefficientBp / 10000

/-- Arts. 2 and 5: the monthly allowance in cents for a month of work. -/
def monthlyAllowanceCents (shiftworkAllowance : Bool) (ps : List WorkPeriod)
    (salaryCents coefficientBp : Nat) : Nat :=
  adjust (pointsToCents (monthlyPoints shiftworkAllowance ps) salaryCents) coefficientBp

/-- Art. 2: with the salary of 1 July 2025, 100 points are worth EUR 120,14. -/
theorem hundred_points_value : pointsToCents 100 referenceSalaryCents = 12014 := by decide

/-- Arts. 2 and 5: the ceiling of 1 500 points is worth EUR 1 802,10 at a coefficient of
    100 % with the salary of 1 July 2025. -/
theorem cap_value : pointsToCents monthlyCap referenceSalaryCents = 180210 := by decide

/-- Art. 2: more points never give a smaller amount. -/
theorem pointsToCents_mono (a b s : Nat) (h : a ≤ b) :
    pointsToCents a s ≤ pointsToCents b s := by
  unfold pointsToCents
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h))

/-- Art. 2: a coefficient of 100 % leaves the amount unchanged. -/
theorem adjust_neutral (c : Nat) : adjust c 10000 = c := by
  unfold adjust
  exact Nat.mul_div_cancel c (by decide)

/-- Art. 2, footnote: from 1 May 2004 to 30 April 2006 the reference was grade D*1, step 1. -/
def transitionalReference (d : Date) : Bool :=
  decide ((⟨2004, 5, 1⟩ : Date) ≤ d ∧ d ≤ ⟨2006, 4, 30⟩)

/-! ## Art. 6: other staff -/

/-- Art. 6: the categories of staff to which the Regulation applies. -/
inductive StaffCategory where
  /-- Art. 1: officials. -/
  | official
  /-- Art. 6: temporary staff, by analogy. -/
  | temporary
  /-- Art. 6: auxiliary staff, by analogy. -/
  | auxiliary
  /-- Art. 6: contract staff, by analogy. -/
  | contract
  deriving DecidableEq, Repr

/-- Arts. 1 and 6: the Regulation applies to officials directly and to other staff by analogy;
    every category named is covered. -/
def applies : StaffCategory → Bool
  | _ => true

/-- Art. 6: applies by analogy rather than directly to non-officials. -/
def byAnalogy : StaffCategory → Bool
  | .official => false
  | _ => true

/-! ## Arts. 7 to 9: report, repeal, entry into force -/

/-- Art. 7: the Commission reports to the Council in April each year. -/
def reportMonth : Nat := 4

/-- Art. 9: publication in OJ L 161 of 30 April 2004. -/
def publication : Date := ⟨2004, 4, 30⟩

/-- Art. 9: entry into force on the fixed date of 1 May 2004. -/
def entry : Date := entryIntoForce publication (some (.fixed ⟨2004, 5, 1⟩))

/-- Art. 9: entry into force on 1 May 2004, the day after publication. -/
theorem entry_eq : entry = ⟨2004, 5, 1⟩ ∧ entry.toDays = publication.toDays + 1 := by decide

/-- Art. 8: Regulation 1799/72 is repealed on the day this Regulation enters into force. -/
def repealDate1799 : Date := entry

/-- Art. 9 and Art. 2, footnote: the transitional reference starts on entry into force and
    ends on 30 April 2006. -/
theorem transitional_bounds :
    transitionalReference entry = true ∧ transitionalReference ⟨2006, 4, 30⟩ = true ∧
    transitionalReference ⟨2006, 5, 1⟩ = false := by decide

/-! ## Annex: substances for item III(a) -/

/-- Annex: the four groups of substances. -/
inductive SubstanceGroup where
  /-- Annex, A: corrosive and asphyxiating substances. -/
  | corrosive
  /-- Annex, B: toxic substances. -/
  | toxic
  /-- Annex, C: highly flammable and/or explosive substances. -/
  | flammable
  /-- Annex, D: dirty products. -/
  | dirty
  deriving DecidableEq, Repr

/-- Annex: the two ways of exposure in each group. -/
inductive Exposure where
  /-- Annex, point 1 of each group: in handling. -/
  | handling
  /-- Annex, point 2 of each group: in technical processes. -/
  | technicalProcess
  deriving DecidableEq, Repr

/-- Art. 3(1), III(a) with the Annex: an activity qualifies if it is listed in the Annex for its
    group and exposure and the conditions make the work arduous (both facts are inputs). -/
def annexQualifies (_g : SubstanceGroup) (_e : Exposure) (listed arduous : Bool) : Bool :=
  listed && arduous

/-- Art. 3(1), III(a): a listed substance handled in conditions that are not arduous gives no
    allowance. -/
theorem listed_not_arduous (g : SubstanceGroup) (e : Exposure) :
    annexQualifies g e true false = false := rfl

end EuLaw.Institutions.StaffSpecialAllowances
