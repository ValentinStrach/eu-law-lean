import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.Restructuring
import EuLawLean.Copyright.CollectiveManagement

/-!
# Directive 2014/50/EU: supplementary pension rights of workers moving between Member States

Source: Directive 2014/50/EU of the European Parliament and of the Council of 16 April 2014 on
minimum requirements for enhancing worker mobility between Member States by improving the
acquisition and preservation of supplementary pension rights, OJ L 128, 30.4.2014, p. 1,
ELI <https://eur-lex.europa.eu/eli/dir/2014/50/oj>, CELEX 32014L0050. Text retrieved from CELLAR
on 11 December 2026 (<http://publications.europa.eu/resource/celex/32014L0050>). CELLAR lists
no consolidated version of the Directive, so the version used is the original text
32014L0050.

Checked figures and rules:
* Art. 2(1): the Directive applies to supplementary pension schemes, except schemes covered by
  Regulation (EC) No 883/2004. Art. 2(2): it does not apply to (a) schemes that, on the date of
  entry into force, no longer accept new active members and remain closed to them; (b) schemes
  under intervention measures of administrative or judicial authorities to preserve or restore
  their financial situation, the exclusion not extending beyond the end of the intervention;
  (c) insolvency guarantee schemes, compensation schemes and national pension reserve funds;
  (d) a one-off payment by the employer at the end of employment not related to retirement
  provision. Art. 2(3): invalidity and survivor's benefits are excluded, except the provisions
  of Arts. 5 and 6 on survivor's benefits. Art. 2(4): only periods of employment after
  transposition (Art. 8). Art. 2(5): not moves within a single Member State.
* Art. 3: definitions, in particular (d) waiting period (employment before membership),
  (e) vesting period (active membership), (g) outgoing worker (an active scheme member whose
  employment ends for reasons other than becoming eligible for a supplementary pension and who
  moves between Member States), (h) deferred beneficiary, (i) dormant pension rights.
* Art. 4(1)(a): the combined waiting and vesting period does not exceed three years for
  outgoing workers. Art. 4(1)(b): a minimum age for vesting does not exceed 21 years.
  Art. 4(1)(c): an outgoing worker without vested rights is reimbursed the contributions paid by
  or on his behalf, or, where he bears the investment risk, either the sum of the contributions
  or the investment value arising from them. Recital 17: minimum ages for membership are not
  addressed. Recital 19: the investment value may be more or less than the contributions.
* Art. 4(2) and Art. 5(4): collective agreements may lay down different provisions if they give
  no less favourable protection and create no obstacles to freedom of movement.
* Art. 5(1): vested rights can remain in the scheme; their initial value is calculated when the
  employment ends. Art. 5(2): dormant rights are treated in line with active members' rights or
  pensions in payment, or in other fair ways such as (a) safeguarding the nominal value,
  (b) applying (i) a rate of interest built into the scheme or (ii) the scheme's return on
  investments, (c) adjusting in line with inflation or salaries, subject to a proportionate
  limit. Art. 5(3): Member States may allow schemes to pay a capital sum equal to the value of
  the vested rights, with the worker's informed consent including as to charges, if the value
  does not exceed a national threshold notified to the Commission.
* Art. 6: on request, active members get information on (a) acquisition conditions and their
  effect on termination, (b) the value of vested rights or an assessment made no more than
  12 months before the request, (c) the future treatment of dormant rights, plus a written
  statement advising them to consider investment advice where early access by capital sum is
  possible (Art. 6(1)); deferred beneficiaries get (a) the value of dormant rights or an
  assessment no more than 12 months old and (b) the treatment conditions (Art. 6(2)); surviving
  beneficiaries the same as regards survivor's benefits (Art. 6(3)); information is clear, in
  writing, within a reasonable period, and Member States may limit it to once a year
  (Art. 6(4)).
* Art. 7(1): Member States may adopt or keep more favourable provisions.
* Art. 8(1): transposition by 21 May 2018. Art. 9: Member States' information by 21 May 2019,
  Commission report by 21 May 2020. Art. 10: entry into force on the twentieth day following
  publication (30 April 2014), that is 20 May 2014.

## Assumptions

* Art. 4(1)(a): the waiting period runs from the first day of employment and the vesting period
  from the first day of membership; both are counted in whole calendar months, a period of `n`
  months from a first day being complete on the eve of the same date `n` months later (the
  date is computed with `Reg1182_71.Period.lastDay`, which applies the month-end rule of
  Art. 3(2)(c) of Regulation 1182/71; Art. 3(4) of that Regulation, no expiry on a holiday, is
  not applied). Membership starts on the day after the waiting period is complete. Three years
  are 36 months: employment from 1 September 2019 to 31 August 2022 is three years.
* A worker satisfies a period condition if the period is complete on or before the last day of
  employment, and an age condition if the birthday falls on or before that day.
* Art. 4(1)(b): a person reaches age `a` on the day `Period.years a` from birth ends, so a person
  born on 29 February reaches the age on 28 February in non-leap years.
* Recital 17: a minimum age for membership is a separate condition, not capped by the
  Directive. Membership starts at the later of the end of the waiting period and the day the
  membership age is reached.
* Art. 2(4): the national transposition date is a parameter (by default the deadline of
  Art. 8(1)). The Directive guarantees vesting only on the basis of employment from that date:
  the three years are counted from the later of the start of employment and transposition.
* Art. 2(2)(a): a scheme is excluded while it remains closed, if it was closed to new active
  members on or before the date of entry into force; reopening ends the exclusion.
  Art. 2(2)(b): the exclusion runs from the first day of the intervention up to and including
  its last day.
* Art. 4(1)(c): which contributions "paid on behalf of" the worker are refundable is left to
  national law, collective agreements or contracts; the refundable contributions are an input
  in cents. A refund of more than the minimum is compliant (Art. 7(1)).
* Art. 5(2): changes in value are rates in basis points per adjustment, with a direction
  (increase or decrease), rounded down. The rate of interest built into the scheme is taken as
  non-negative; the return on investments, and the development of active members' rights or of
  pensions in payment, may be negative. The fairness of "other ways" is a judgement, so the
  resulting value is an input.
* Art. 6(1)(b) and 6(2)(a): an assessment is recent enough if the request falls no later than
  the day the 12-month period from the assessment ends. Art. 6(4): with the once-a-year option,
  a new request must be answered from the day one year after the last answer.

Not modelled: Art. 1 (subject matter); the non-regression clause of Art. 7(2); the reference to
the Directive in national measures (Art. 8(2)); the relation with Art. 11 of Directive
2003/41/EC (Art. 6(5)); the notification of the threshold to the Commission (Art. 5(3), last
sentence) beyond a flag; the content of "reasonable period" (Art. 6(4)), which the Directive does
not quantify.
-/

namespace EuLaw.Social.PensionPortability

open EuLaw.Time

/-! ## Dates (Arts. 8 to 10) -/

/-- Publication in the Official Journal, OJ L 128, 30.4.2014. -/
def publication : Date := ⟨2014, 4, 30⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 8(1): transposition deadline, 21 May 2018. -/
def transpositionDeadline : Date := ⟨2018, 5, 21⟩

/-- Art. 9(1): Member States communicate information on the application by 21 May 2019. -/
def memberStateInformationDeadline : Date := ⟨2019, 5, 21⟩

/-- Art. 9(2): Commission report by 21 May 2020. -/
def commissionReportDeadline : Date := ⟨2020, 5, 21⟩

/-- Art. 10: the Directive entered into force on 20 May 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 5, 20⟩ := by decide

/-- Arts. 8 to 10: the dates are in order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
      transpositionDeadline < memberStateInformationDeadline ∧
      memberStateInformationDeadline < commissionReportDeadline := by decide

/-! ## Scope (Art. 2) -/

/-- The kind of arrangement. -/
inductive Arrangement where
  /-- Art. 3(b): an occupational retirement pension scheme linked to employment. -/
  | supplementaryScheme
  /-- Art. 2(1): a scheme covered by Regulation (EC) No 883/2004. -/
  | socialSecurity883
  /-- Art. 2(2)(c). -/
  | insolvencyGuarantee
  /-- Art. 2(2)(c). -/
  | compensationScheme
  /-- Art. 2(2)(c). -/
  | pensionReserveFund
  /-- Art. 2(2)(d): a one-off end-of-employment payment not related to retirement provision. -/
  | oneOffPayment
  deriving DecidableEq, Repr

/-- A pension scheme, for the scope of Art. 2. -/
structure Scheme where
  arrangement : Arrangement := .supplementaryScheme
  /-- Art. 2(2)(a): date from which the scheme no longer accepts new active members. -/
  closedFrom : Option Date := none
  /-- Art. 2(2)(a): date on which the scheme reopened to new active members. -/
  reopenedOn : Option Date := none
  /-- Art. 2(2)(b): intervention measures, first day and (if ended) last day. -/
  intervention : Option (Date × Option Date) := none
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): closed to new active members on the date of entry into force, and still
    closed on `t`. -/
def Scheme.closedExcluded (s : Scheme) (t : Date) : Bool :=
  match s.closedFrom with
  | none => false
  | some c =>
    decide (c ≤ entryIntoForce) &&
      (match s.reopenedOn with
       | none => true
       | some r => decide (t < r))

/-- Art. 2(2)(b): under intervention measures on `t`; the exclusion does not extend beyond the
    end of the intervention. -/
def Scheme.interventionExcluded (s : Scheme) (t : Date) : Bool :=
  match s.intervention with
  | none => false
  | some (b, e) =>
    decide (b ≤ t) &&
      (match e with
       | none => true
       | some e => decide (t ≤ e))

/-- Arts. 2(1) and 2(2): the scheme is within the scope of the Directive on `t`. -/
def Scheme.inScope (s : Scheme) (t : Date) : Bool :=
  s.arrangement == .supplementaryScheme && !s.closedExcluded t && !s.interventionExcluded t

/-- The benefits attached to a scheme. -/
inductive Benefit where
  | retirement
  | invalidity
  | survivor
  deriving DecidableEq, Repr

/-- The three operative rules of the Directive. -/
inductive Rule where
  /-- Art. 4. -/
  | acquisition
  /-- Art. 5. -/
  | preservation
  /-- Art. 6. -/
  | information
  deriving DecidableEq, Repr

/-- Art. 2(3): invalidity and survivor's benefits are excluded, except the provisions of
    Arts. 5 and 6 relating to survivor's benefits. -/
def Benefit.governedBy : Benefit → Rule → Bool
  | .retirement, _ => true
  | .invalidity, _ => false
  | .survivor, .acquisition => false
  | .survivor, .preservation => true
  | .survivor, .information => true

/-- Art. 2(2)(c): insolvency guarantee schemes are never in scope. -/
theorem insolvencyGuarantee_out (s : Scheme) (t : Date) (h : s.arrangement = .insolvencyGuarantee) :
    s.inScope t = false := by
  simp [Scheme.inScope, h]

/-- Art. 2(2)(b): once the intervention has ended, its exclusion no longer applies. -/
theorem intervention_ends (s : Scheme) (b e t : Date) (h : s.intervention = some (b, some e))
    (ht : e < t) : s.interventionExcluded t = false := by
  have ht' : e.toDays < t.toDays := ht
  simp only [Scheme.interventionExcluded, h]
  have : ¬ (t ≤ e) := fun h' => by have : t.toDays ≤ e.toDays := h'; omega
  simp [this]

/-! ## Outgoing workers (Arts. 2(5) and 3) -/

/-- Why the employment relationship ends. -/
inductive EndReason where
  /-- The worker becomes eligible for a supplementary pension. -/
  | pensionEligibility
  | other
  deriving DecidableEq, Repr

/-- The end of an employment relationship. -/
structure Departure where
  /-- Art. 3(c): the worker was an active scheme member. -/
  activeMember : Bool
  reason : EndReason
  /-- Art. 2(5) and Art. 3(g): the worker moves between Member States. -/
  movesBetweenMemberStates : Bool
  deriving DecidableEq, Repr

/-- Art. 3(g): outgoing worker. -/
def Departure.outgoing (d : Departure) : Bool :=
  d.activeMember && d.reason == .other && d.movesBetweenMemberStates

/-- Art. 2(5): a worker moving within a single Member State is never an outgoing worker. -/
theorem not_outgoing_within_state (d : Departure) (h : d.movesBetweenMemberStates = false) :
    d.outgoing = false := by
  simp [Departure.outgoing, h]

/-! ## Acquisition (Art. 4(1)(a) and (b)) -/

/-- Art. 4(1)(a): maximum combined waiting and vesting period, three years in months. -/
def maxCombinedMonths : Nat := 36

/-- Art. 4(1)(b): maximum minimum age for vesting. -/
def maxVestingAge : Nat := 21

/-- The acquisition conditions of a scheme. -/
structure Rules where
  /-- Art. 3(d): waiting period, months of employment before membership. -/
  waitingMonths : Nat := 0
  /-- Art. 3(e): vesting period, months of active membership. -/
  vestingMonths : Nat := 0
  /-- Art. 4(1)(b): minimum age for vesting, in years. -/
  vestingAge : Option Nat := none
  /-- Minimum age for membership (recital 17: not addressed by the Directive). -/
  membershipAge : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): the total combined period. -/
def Rules.combinedMonths (r : Rules) : Nat := r.waitingMonths + r.vestingMonths

/-- Art. 4(1)(b): the vesting age, if any, is at most 21. -/
def vestingAgeOk : Option Nat → Bool
  | none => true
  | some a => decide (a ≤ maxVestingAge)

/-- Art. 4(1)(a) and (b): the scheme's conditions comply for outgoing workers. -/
def Rules.compliant (r : Rules) : Bool :=
  decide (r.combinedMonths ≤ maxCombinedMonths) && vestingAgeOk r.vestingAge

/-- A worker's career in the scheme. -/
structure Career where
  birth : Date
  /-- First day of employment. -/
  start : Date
  /-- Last day of employment. -/
  termination : Date
  deriving DecidableEq, Repr

/-- The later of two dates. -/
def laterOf (a b : Date) : Date := if a ≤ b then b else a

/-- Art. 3(d) and recital 17: start of membership, at the end of the waiting period or, if
    later, when the membership age is reached. -/
def Rules.membershipStart (r : Rules) (c : Career) : Date :=
  match r.membershipAge with
  | none => c.start.addMonths r.waitingMonths
  | some a => laterOf (c.start.addMonths r.waitingMonths) (c.birth.addMonths (12 * a))

/-- Art. 3(e): the first day after the completed vesting period (the same date, `vestingMonths`
    months after the first day of membership). -/
def Rules.vestingDay (r : Rules) (c : Career) : Nat :=
  (Reg1182_71.Period.months r.vestingMonths).lastDay (r.membershipStart c)

/-- Art. 4(1)(b): the vesting age condition is met by the last day of employment. -/
def Rules.ageMet (r : Rules) (c : Career) : Bool :=
  match r.vestingAge with
  | none => true
  | some a => decide ((Reg1182_71.Period.years a).lastDay c.birth ≤ c.termination.toDays)

/-- Art. 3(f): the rights are vested at the end of employment under the scheme's rules. -/
def Rules.vested (r : Rules) (c : Career) : Bool :=
  decide (r.vestingDay c ≤ c.termination.toDays + 1) && r.ageMet c

/-- Arts. 2(4) and 4(1): what the Directive guarantees an outgoing worker: three years of
    employment after transposition and age 21 by the end of employment. -/
def guaranteeMet (transposition : Date) (c : Career) : Bool :=
  decide ((Reg1182_71.Period.years 3).lastDay (laterOf c.start transposition) ≤
      c.termination.toDays + 1) &&
    decide ((Reg1182_71.Period.years maxVestingAge).lastDay c.birth ≤ c.termination.toDays)

theorem laterOf_valid {a b : Date} (ha : a.Valid) (hb : b.Valid) : (laterOf a b).Valid := by
  unfold laterOf; split <;> assumption

theorem le_laterOf_left (a b : Date) : a ≤ laterOf a b := by
  unfold laterOf
  split
  · assumption
  · show a.toDays ≤ a.toDays; exact Nat.le_refl _

/-- If `b` is not later than `a`, `laterOf a b` is `a`. -/
theorem laterOf_eq_left {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : b ≤ a) :
    laterOf a b = a := by
  have h' : b.toDays ≤ a.toDays := h
  unfold laterOf
  split
  · rename_i hab
    have : a.toDays ≤ b.toDays := hab
    exact Date.eq_of_toDays_eq hb ha (by omega)
  · rfl

/-- Without a membership age, or with one reached by the start of employment, membership starts
    at the end of the waiting period. -/
theorem membershipStart_eq (r : Rules) (c : Career) (hs : c.start.Valid) (hb : c.birth.Valid)
    (hm : ∀ a, r.membershipAge = some a → c.birth.addMonths (12 * a) ≤ c.start) :
    r.membershipStart c = c.start.addMonths r.waitingMonths := by
  unfold Rules.membershipStart
  cases hma : r.membershipAge with
  | none => rfl
  | some a =>
    apply laterOf_eq_left (Date.addMonths_valid hs _) (Date.addMonths_valid hb _)
    have h1 : (c.birth.addMonths (12 * a)).toDays ≤ c.start.toDays := hm a hma
    have h2 := Date.toDays_le_addMonths hs r.waitingMonths
    show (c.birth.addMonths (12 * a)).toDays ≤ (c.start.addMonths r.waitingMonths).toDays
    omega

/-- Art. 4(1)(a): under compliant rules, the vesting period ends at the latest three years after
    the start of employment, if any membership age was reached by then. -/
theorem vestingDay_le_three_years (r : Rules) (c : Career) (hr : r.compliant = true)
    (hs : c.start.Valid) (hb : c.birth.Valid)
    (hm : ∀ a, r.membershipAge = some a → c.birth.addMonths (12 * a) ≤ c.start) :
    r.vestingDay c ≤ (Reg1182_71.Period.years 3).lastDay c.start := by
  have hc : r.waitingMonths + r.vestingMonths ≤ 36 := by
    simp [Rules.compliant, Rules.combinedMonths, maxCombinedMonths] at hr; exact of_decide_eq_true hr.1
  have e : r.vestingDay c = ((c.start.addMonths r.waitingMonths).addMonths r.vestingMonths).toDays := by
    unfold Rules.vestingDay
    rw [membershipStart_eq r c hs hb hm]
    rfl
  rw [e]
  have h1 : (c.start.addMonths r.waitingMonths).addMonths r.vestingMonths ≤
      c.start.addMonths (r.waitingMonths + r.vestingMonths) :=
    Copyright.CollectiveManagement.addMonths_addMonths_le hs _ _
  have h2 : c.start.addMonths (r.waitingMonths + r.vestingMonths) ≤ c.start.addMonths 36 :=
    Company.Restructuring.addMonths_le_addMonths hs hc
  have h1' : _ ≤ _ := h1
  have h2' : _ ≤ _ := h2
  show _ ≤ (c.start.addMonths (12 * 3)).toDays
  exact Nat.le_trans h1' h2'

/-- Art. 4(1)(a) and (b) in one condition. -/
theorem Rules.compliant_iff (r : Rules) :
    r.compliant = true ↔
      r.combinedMonths ≤ maxCombinedMonths ∧ ∀ a, r.vestingAge = some a → a ≤ maxVestingAge := by
  unfold Rules.compliant
  cases h : r.vestingAge <;> simp [vestingAgeOk]

/-- Art. 4(1)(b): under compliant rules, a worker aged 21 by the end of employment meets any
    vesting age condition. -/
theorem ageMet_of_21 (r : Rules) (c : Career) (hr : r.compliant = true) (hb : c.birth.Valid)
    (h21 : (Reg1182_71.Period.years maxVestingAge).lastDay c.birth ≤ c.termination.toDays) :
    r.ageMet c = true := by
  have hage := ((Rules.compliant_iff r).mp hr).2
  unfold Rules.ageMet
  cases ha : r.vestingAge with
  | none => rfl
  | some a =>
    have ha21 : a ≤ 21 := hage a ha
    have h := Company.Restructuring.addMonths_le_addMonths hb (show 12 * a ≤ 12 * 21 by omega)
    have h' : (c.birth.addMonths (12 * a)).toDays ≤ (c.birth.addMonths (12 * 21)).toDays := h
    have e : (Reg1182_71.Period.years maxVestingAge).lastDay c.birth =
        (c.birth.addMonths (12 * 21)).toDays := rfl
    simp only [decide_eq_true_eq]
    show (c.birth.addMonths (12 * a)).toDays ≤ _
    omega

/-- Arts. 2(4) and 4(1)(a), (b): rights vest at the latest after the maximum period. An outgoing
    worker under compliant rules who has worked three years after transposition and is 21 by the
    end of employment has vested rights, provided any membership age (recital 17) was reached at
    the start of employment. -/
theorem vested_of_guarantee (r : Rules) (c : Career) (transposition : Date)
    (hr : r.compliant = true) (hs : c.start.Valid) (hb : c.birth.Valid)
    (ht : transposition.Valid)
    (hm : ∀ a, r.membershipAge = some a → c.birth.addMonths (12 * a) ≤ c.start)
    (hg : guaranteeMet transposition c = true) : r.vested c = true := by
  simp only [guaranteeMet, Bool.and_eq_true, decide_eq_true_eq] at hg
  obtain ⟨h3, h21⟩ := hg
  have hmono := Reg1182_71.lastDay_mono hs (laterOf_valid hs ht)
    (le_laterOf_left c.start transposition) (.years 3)
  have hv := vestingDay_le_three_years r c hr hs hb hm
  simp only [Rules.vested, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨by omega, ageMet_of_21 r c hr hb h21⟩

/-- Recital 17, counterexample: the Directive does not cap a minimum age for membership. A
    compliant scheme admitting members from age 25 leaves a worker who joined at 18 and leaves
    at 24, after almost six years of service, without vested rights. -/
def lateMembership : Rules := { vestingMonths := 12, membershipAge := some 25 }

/-- A worker born on 15 January 2000, employed from 7 January 2019 to 31 December 2024. -/
def youngMover : Career := ⟨⟨2000, 1, 15⟩, ⟨2019, 1, 7⟩, ⟨2024, 12, 31⟩⟩

theorem membershipAge_not_capped :
    lateMembership.compliant = true ∧ guaranteeMet transpositionDeadline youngMover = true ∧
      lateMembership.vested youngMover = false := by decide

/-- Art. 2(4), counterexample: service before transposition does not count towards the
    guarantee. A worker employed from 1 January 2016 to 31 December 2019 (four years) is not
    guaranteed vesting, even though a compliant scheme with a three-year vesting period vests
    his rights. -/
theorem preTransposition_service_not_guaranteed :
    guaranteeMet transpositionDeadline ⟨⟨1980, 3, 1⟩, ⟨2016, 1, 1⟩, ⟨2019, 12, 31⟩⟩ = false ∧
      ({ vestingMonths := 36 } : Rules).vested ⟨⟨1980, 3, 1⟩, ⟨2016, 1, 1⟩, ⟨2019, 12, 31⟩⟩ =
        true := by decide

/-! ## More favourable provisions (Art. 7(1)) -/

/-- An optional age is no higher than another (`none`: no age condition). -/
def ageLe : Option Nat → Option Nat → Bool
  | none, _ => true
  | some _, none => false
  | some a, some b => decide (a ≤ b)

/-- Art. 7(1): rules `r'` are at least as favourable as `r` for acquisition. -/
def Rules.atLeastAsFavourable (r' r : Rules) : Bool :=
  decide (r'.combinedMonths ≤ r.combinedMonths) && ageLe r'.vestingAge r.vestingAge

/-- Art. 7(1): more favourable rules than compliant rules are compliant. -/
theorem compliant_of_more_favourable (r' r : Rules) (h : r'.atLeastAsFavourable r = true)
    (hr : r.compliant = true) : r'.compliant = true := by
  rw [Rules.compliant_iff] at hr ⊢
  unfold Rules.atLeastAsFavourable at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  refine ⟨Nat.le_trans h1 hr.1, fun a ha => ?_⟩
  rw [ha] at h2
  cases hb : r.vestingAge with
  | none => rw [hb] at h2; simp [ageLe] at h2
  | some b =>
    rw [hb] at h2
    simp only [ageLe, decide_eq_true_eq] at h2
    exact Nat.le_trans h2 (hr.2 b hb)

/-! ## Refund of contributions (Art. 4(1)(c)) -/

/-- Who bears the investment risk (recital 19). -/
inductive RiskBearer where
  /-- The scheme or the employer, in particular in defined benefit schemes. -/
  | schemeOrEmployer
  /-- The outgoing worker, in particular in defined contribution schemes. -/
  | worker
  deriving DecidableEq, Repr

/-- The contributions of an outgoing worker without vested rights, in cents. -/
structure Contributions where
  /-- Contributions paid by or on behalf of the worker, refundable under national law,
      collective agreements or contracts. -/
  refundable : Nat
  /-- The investment value arising from these contributions. -/
  investmentValue : Nat := 0
  risk : RiskBearer := .schemeOrEmployer
  deriving DecidableEq, Repr

/-- Art. 4(1)(c): a refund of `paid` cents complies: at least the contributions, or, where the
    worker bears the investment risk, at least the investment value. -/
def refundCompliant (k : Contributions) (paid : Nat) : Bool :=
  decide (k.refundable ≤ paid) || (k.risk == .worker && decide (k.investmentValue ≤ paid))

/-- Art. 4(1)(c) and recital 19: where the scheme or employer bears the risk, the refund is
    always at least the contributions. -/
theorem refund_ge_contributions (k : Contributions) (h : k.risk = .schemeOrEmployer) (paid : Nat)
    (hc : refundCompliant k paid = true) : k.refundable ≤ paid := by
  simp [refundCompliant, h] at hc
  exact hc

/-- Art. 4(1)(c) and recital 19, counterexample: where the worker bears the investment risk, a
    compliant refund can be below the contributions paid (EUR 5,000 paid, investments worth
    EUR 4,200). -/
theorem refund_may_be_below_contributions :
    ∃ k paid, refundCompliant k paid = true ∧ paid < k.refundable :=
  ⟨{ refundable := 500000, investmentValue := 420000, risk := .worker }, 420000, by decide⟩

/-- Art. 4(1)(c): refunding the contributions is always compliant. -/
theorem refund_contributions_compliant (k : Contributions) :
    refundCompliant k k.refundable = true := by
  simp [refundCompliant]

/-! ## What happens when an outgoing worker leaves (Arts. 4(1)(c) and 5(1)) -/

/-- The effect of a departure under the Directive. -/
inductive Outcome where
  /-- The Directive does not apply (Arts. 2 and 3(g)). -/
  | notCovered
  /-- Art. 4(1)(c): no vested rights, contributions reimbursed. -/
  | refund
  /-- Art. 5(1): vested rights remain in the scheme as dormant rights. -/
  | dormant
  deriving DecidableEq, Repr

/-- Arts. 2, 3(g), 4(1)(c) and 5(1). -/
def outcome (s : Scheme) (r : Rules) (d : Departure) (c : Career) : Outcome :=
  if s.inScope c.termination && d.outgoing then
    if r.vested c then .dormant else .refund
  else .notCovered

/-- Arts. 4 and 5(1): under compliant rules, an outgoing worker who meets the guarantee keeps
    dormant rights; he is never left with a mere refund. -/
theorem outcome_dormant_of_guarantee (s : Scheme) (r : Rules) (d : Departure) (c : Career)
    (transposition : Date) (hsc : s.inScope c.termination = true) (ho : d.outgoing = true)
    (hr : r.compliant = true) (hs : c.start.Valid) (hb : c.birth.Valid)
    (ht : transposition.Valid)
    (hm : ∀ a, r.membershipAge = some a → c.birth.addMonths (12 * a) ≤ c.start)
    (hg : guaranteeMet transposition c = true) : outcome s r d c = .dormant := by
  simp [outcome, hsc, ho, vested_of_guarantee r c transposition hr hs hb ht hm hg]

/-! ## Collective agreements (Arts. 4(2) and 5(4)) -/

/-- Provisions laid down by the social partners by collective agreement. -/
structure CollectiveProvisions where
  memberStateAllows : Bool
  noLessFavourable : Bool
  noObstacleToMovement : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 5(4): the different provisions are valid. -/
def CollectiveProvisions.valid (p : CollectiveProvisions) : Bool :=
  p.memberStateAllows && p.noLessFavourable && p.noObstacleToMovement

/-- Arts. 4(2) and 5(4): less favourable collective provisions are never valid. -/
theorem collective_less_favourable_invalid (p : CollectiveProvisions)
    (h : p.noLessFavourable = false) : p.valid = false := by
  simp [CollectiveProvisions.valid, h]

/-! ## Treatment of dormant rights (Art. 5(2)) -/

/-- A change of `bp` basis points, upwards or downwards, rounded down. -/
def change (v : Nat) (down : Bool) (bp : Nat) : Nat :=
  if down then v - v * bp / 10000 else v + v * bp / 10000

/-- Art. 5(2): ways of treating the value of dormant rights. -/
inductive Treatment where
  /-- In line with the value of the rights of active scheme members. -/
  | activeMembers (down : Bool) (bp : Nat)
  /-- In line with the development of pension benefits in payment. -/
  | pensionsInPayment (down : Bool) (bp : Nat)
  /-- Art. 5(2)(a): safeguarding the nominal value. -/
  | nominal
  /-- Art. 5(2)(b)(i): a rate of interest built into the scheme. -/
  | schemeInterest (bp : Nat)
  /-- Art. 5(2)(b)(ii): the return on investments of the scheme. -/
  | investmentReturn (down : Bool) (bp : Nat)
  /-- Art. 5(2)(c): adjustment with inflation or salaries, subject to a proportionate limit. -/
  | indexed (indexBp limitBp : Nat)
  /-- Art. 5(2): another way considered fair; the resulting value is an input. -/
  | otherFair (newValue : Nat)
  deriving DecidableEq, Repr

/-- How the scheme's rights are acquired, for the examples of Art. 5(2)(a) to (c). -/
inductive Design where
  /-- Art. 5(2)(a): an entitlement to a nominal sum. -/
  | nominalSum
  /-- Art. 5(2)(b): the value of accrued rights changes over time. -/
  | valueChanges
  /-- Art. 5(2)(c): the value of accrued rights is adjusted, e.g. for inflation or salaries. -/
  | adjusted
  deriving DecidableEq, Repr

/-- Art. 5(2): the treatment is one the Directive admits for the design. The first two options
    and "other ways ... fair" apply to any design; examples (a) to (c) each to their own. -/
def Treatment.admissible : Treatment → Design → Bool
  | .activeMembers .., _ => true
  | .pensionsInPayment .., _ => true
  | .otherFair _, _ => true
  | .nominal, .nominalSum => true
  | .schemeInterest _, .valueChanges => true
  | .investmentReturn .., .valueChanges => true
  | .indexed .., .adjusted => true
  | _, _ => false

/-- Art. 5(2): the value of dormant rights after one adjustment. -/
def Treatment.adjust : Treatment → Nat → Nat
  | .activeMembers down bp, v => change v down bp
  | .pensionsInPayment down bp, v => change v down bp
  | .nominal, v => v
  | .schemeInterest bp, v => change v false bp
  | .investmentReturn down bp, v => change v down bp
  | .indexed i lim, v => change v false (min i lim)
  | .otherFair w, _ => w

/-- Art. 5(2) applied repeatedly, starting from the initial value fixed at the end of
    employment (Art. 5(1)). -/
def adjustAll (t : Treatment) (initial : Nat) : Nat → Nat
  | 0 => initial
  | n + 1 => t.adjust (adjustAll t initial n)

/-- Art. 5(2)(a): the nominal value is safeguarded, whatever the number of adjustments. -/
theorem nominal_preserved (v n : Nat) : adjustAll .nominal v n = v := by
  induction n with
  | zero => rfl
  | succ n ih => simp [adjustAll, Treatment.adjust, ih]

/-- Art. 5(2)(b)(i): a rate of interest built into the scheme never reduces the value. -/
theorem interest_never_decreases (bp v : Nat) : v ≤ (Treatment.schemeInterest bp).adjust v := by
  simp [Treatment.adjust, change]

/-- Art. 5(2)(c): indexation never reduces the value. -/
theorem indexed_never_decreases (i lim v : Nat) : v ≤ (Treatment.indexed i lim).adjust v := by
  simp [Treatment.adjust, change]

/-- Art. 5(2)(c): the proportionate limit never gives more than full indexation. -/
theorem indexed_le_unlimited (i lim v : Nat) :
    (Treatment.indexed i lim).adjust v ≤ (Treatment.indexed i i).adjust v := by
  simp only [Treatment.adjust, change, Bool.false_eq_true, ite_false, Nat.min_self]
  have h1 : v * min i lim ≤ v * i := Nat.mul_le_mul_left v (Nat.min_le_left i lim)
  have h2 : v * min i lim / 10000 ≤ v * i / 10000 := Nat.div_le_div_right h1
  omega

/-- Art. 5(2)(b)(ii), counterexample: fair treatment does not mean the value never falls. A
    negative return of 8 % on EUR 10,000 of dormant rights is admissible and leaves EUR 9,200. -/
theorem dormant_value_may_fall :
    (Treatment.investmentReturn true 800).admissible .valueChanges = true ∧
      (Treatment.investmentReturn true 800).adjust 1000000 = 920000 := by decide

/-! ## Small benefits paid out as a capital sum (Art. 5(3)) -/

/-- Art. 5(3): the Member State's choice. -/
structure SmallBenefitRule where
  /-- The Member State allows schemes to pay a capital sum. -/
  allowed : Bool := false
  /-- Threshold in cents, notified to the Commission. -/
  threshold : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5(3): the scheme may pay a capital sum instead of keeping the vested rights. -/
def SmallBenefitRule.mayPayOut (p : SmallBenefitRule) (value : Nat) (informedConsent : Bool)
    (chargesExplained : Bool) : Bool :=
  p.allowed && decide (value ≤ p.threshold) && informedConsent && chargesExplained

/-- Art. 5(3): the capital sum is equivalent to the value of the vested rights. -/
def capitalSum (value : Nat) : Nat := value

/-- Art. 5(3): never without the worker's informed consent. -/
theorem no_payout_without_consent (p : SmallBenefitRule) (v : Nat) (c : Bool) :
    p.mayPayOut v false c = false := by
  simp [SmallBenefitRule.mayPayOut]

/-- Art. 5(3): never above the threshold. -/
theorem no_payout_above_threshold (p : SmallBenefitRule) (v : Nat) (h : p.threshold < v)
    (c c' : Bool) : p.mayPayOut v c c' = false := by
  have : ¬ v ≤ p.threshold := by omega
  simp [SmallBenefitRule.mayPayOut, this]

/-- Art. 5(3): a lower value never loses the option. -/
theorem payout_mono (p : SmallBenefitRule) {v w : Nat} (h : v ≤ w) (c c' : Bool)
    (hw : p.mayPayOut w c c' = true) : p.mayPayOut v c c' = true := by
  simp only [SmallBenefitRule.mayPayOut, Bool.and_eq_true, decide_eq_true_eq] at hw ⊢
  exact ⟨⟨⟨hw.1.1.1, Nat.le_trans h hw.1.1.2⟩, hw.1.2⟩, hw.2⟩

/-! ## Information (Art. 6) -/

/-- Who asks. -/
inductive Requester where
  /-- Art. 6(1). -/
  | activeMember
  /-- Art. 6(2). -/
  | deferredBeneficiary
  /-- Art. 6(3): surviving beneficiaries, as regards the payment of survivor's benefits. -/
  | survivingBeneficiary
  deriving DecidableEq, Repr

/-- Items of information. -/
inductive Item where
  /-- Art. 6(1)(a). -/
  | acquisitionConditions
  /-- Art. 6(1)(b). -/
  | vestedValue
  /-- Art. 6(1)(c). -/
  | futureDormantTreatment
  /-- Art. 6(1), second subparagraph: written statement on taking advice. -/
  | adviceStatement
  /-- Art. 6(2)(a). -/
  | dormantValue
  /-- Art. 6(2)(b). -/
  | dormantTreatment
  deriving DecidableEq, Repr

/-- Arts. 6(1) to (3): items to be provided on request; `earlyCapitalAccess` if the scheme
    allows early access to vested rights through a capital sum. -/
def requiredItems : Requester → Bool → List Item
  | .activeMember, earlyCapitalAccess =>
    [.acquisitionConditions, .vestedValue, .futureDormantTreatment] ++
      (if earlyCapitalAccess then [.adviceStatement] else [])
  | .deferredBeneficiary, _ => [.dormantValue, .dormantTreatment]
  | .survivingBeneficiary, _ => [.dormantValue, .dormantTreatment]

/-- Art. 6(1)(b) and 6(2)(a): an assessment carried out no more than 12 months before the
    request. -/
def assessmentRecent (assessed request : Date) : Bool :=
  decide (assessed ≤ request) &&
    decide (request.toDays ≤ (Reg1182_71.Period.months 12).lastDay assessed)

/-- Art. 6(4): the request must be answered; with the once-a-year option, not before one year
    after the last answer. -/
def mustAnswer (onceAYear : Bool) (lastAnswer : Option Date) (request : Date) : Bool :=
  if onceAYear then
    match lastAnswer with
    | none => true
    | some l => decide ((Reg1182_71.Period.years 1).lastDay l ≤ request.toDays)
  else true

/-- A reply to a request for information. -/
structure Reply where
  items : List Item
  /-- Date of the value or assessment given. -/
  assessedOn : Date
  /-- Art. 6(4). -/
  written : Bool
  /-- Art. 6(4). -/
  clear : Bool
  /-- Art. 6(4): a reasonable period, not quantified by the Directive. -/
  withinReasonablePeriod : Bool
  deriving DecidableEq, Repr

/-- Arts. 6(1) to (4): the reply complies. -/
def Reply.compliant (rep : Reply) (rq : Requester) (earlyCapitalAccess : Bool)
    (request : Date) : Bool :=
  (requiredItems rq earlyCapitalAccess).all (rep.items.contains ·) &&
    assessmentRecent rep.assessedOn request && rep.written && rep.clear &&
    rep.withinReasonablePeriod

/-- Art. 6(3): surviving beneficiaries get the same information as deferred beneficiaries. -/
theorem survivor_same_as_deferred (b : Bool) :
    requiredItems .survivingBeneficiary b = requiredItems .deferredBeneficiary b := rfl

/-- Art. 6(1), second subparagraph: the advice statement is due exactly where the scheme allows
    early access through a capital sum. -/
theorem adviceStatement_iff (b : Bool) :
    Item.adviceStatement ∈ requiredItems .activeMember b ↔ b = true := by
  cases b <;> simp [requiredItems]

/-- Art. 6(4): an oral reply never complies. -/
theorem oral_reply_not_compliant (rep : Reply) (rq : Requester) (b : Bool) (d : Date)
    (h : rep.written = false) : rep.compliant rq b d = false := by
  simp [Reply.compliant, h]

/-- Art. 6(4): without the once-a-year option, every request is answered. -/
theorem mustAnswer_without_option (l : Option Date) (d : Date) : mustAnswer false l d = true :=
  rfl

/-- Art. 6(4): a first request is always answered. -/
theorem mustAnswer_first (o : Bool) (d : Date) : mustAnswer o none d = true := by
  cases o <;> rfl

/-! ## Arts. 1, 7(2) and 11 -/

/-- Art. 1: the subject matter: rules facilitating workers' freedom of movement by reducing the
    obstacles created by certain rules of supplementary pension schemes linked to employment. -/
inductive SubjectMatter where
  | supplementaryPensionObstaclesToMobility
  deriving DecidableEq, Repr

/-- Art. 7(2): existing levels of acquisition, preservation and information rights, before and
    after transposition, as natural-number scores (higher is more favourable). -/
structure ExistingLevels where
  acquisition : Nat
  preservation : Nat
  information : Nat
  deriving Repr

/-- Art. 7(2): transposition may not be used as a reason to reduce any existing right; a
    reduction justified by the transposition breaches the non-regression clause. -/
def nonRegressionRespected (before after : ExistingLevels) (justifiedByTransposition : Bool) :
    Bool :=
  !justifiedByTransposition ||
    (decide (before.acquisition ≤ after.acquisition) &&
     decide (before.preservation ≤ after.preservation) &&
     decide (before.information ≤ after.information))

/-- Art. 7(2): keeping every level unchanged always respects the clause. -/
theorem nonRegression_refl (l : ExistingLevels) (j : Bool) : nonRegressionRespected l l j = true := by
  simp [nonRegressionRespected]

/-- Art. 11: the Directive is addressed to the Member States; persons are bound only through the
    national measures. -/
def art11Addressees : List String := ["Member States"]

end EuLaw.Social.PensionPortability
