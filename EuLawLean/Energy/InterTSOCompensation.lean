import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.ACER
import EuLawLean.Energy.Renewables

/-!
# Commission Regulation (EU) No 838/2010: inter-TSO compensation and transmission charging

Source: Commission Regulation (EU) No 838/2010 of 23 September 2010 on laying down guidelines
relating to the inter-transmission system operator compensation mechanism and a common
regulatory approach to transmission charging, OJ L 250, 24.9.2010, pp. 5 to 11
(ELI: <http://data.europa.eu/eli/reg/2010/838/oj>), CELEX 32010R0838.

The Regulation was adopted under Regulation (EC) No 714/2009 (Art. 18(5), on the guidelines
for the inter-TSO compensation mechanism of its Art. 13 and the network charges of its
Art. 14). Regulation 714/2009 was repealed by Regulation (EU) 2019/943 (Art. 70), whose Art. 49
now governs the inter-TSO compensation mechanism and whose Art. 18 governs network charges;
references to Regulation 714/2009 are read under its correlation table. The Regulation keeps
its references to Regulation 714/2009 (for instance to point 2 of Annex I, congestion
management) and to Directive 2009/28/EC; they are kept as written here.

## Version used

Original text (32010R0838). EUR-Lex lists no consolidated version and no amending act; the
page header reads "In force" (read on 25 December 2026). Arts. 1 to 3 and the Annex
(Part A, points 1 to 7; Part B, points 1 to 5) are all in force; none is deleted.

## Checked figures and rules

* Art. 3: entry into force on the 20th day following publication (24 September 2010), that
  is 14 October 2010; application from 3 March 2011.
* Annex, Part A, point 1.2: the ITC fund compensates (1) losses and (2) the costs of making
  infrastructure available; point 4.1: the two are calculated separately.
* Point 1.3: contributions under points 6 and 7, payments under points 4 and 5; all
  contributions and payments at the latest within six months of the end of the period.
* Point 1.6: transit is the lower of the absolute imports and exports on interconnections,
  normally hourly; imports and exports are reduced in proportion to the share of capacity
  allocated incompatibly with point 2 of Annex I to Regulation 714/2009; flows with third
  countries under point 7.1 are included notwithstanding that reduction.
* Point 1.7: net flow is the absolute value of exports to minus imports from ITC countries,
  reduced, for parties bordering point 7.1 third countries, by the lower of the opposite net
  flow with those third countries and the net flow with ITC countries.
* Point 1.8: load is the electricity leaving the transmission system to distribution systems,
  to end consumers connected to it and to producers for generation.
* Point 4.2: losses from transits are actual losses minus the estimated losses without
  transits; point 4.4: valued on the basis approved by the regulatory authority, or, absent
  one, as estimated by ENTSO for Electricity.
* Point 5.2: the annual infrastructure compensation sum is apportioned by the transit factor
  (75 %) and the load factor (25 %); point 5.4: the sum is EUR 100 000 000 until the Agency
  has made its assessment and the Commission has determined the sum; point 5.3: assessment
  with best endeavours within two years of the date of application.
* Point 6.1: contributions in proportion to the absolute net flows.
* Points 7.1 to 7.3: transmission system use fee, in EUR/MWh, on scheduled imports and
  exports with third countries outside the mechanism, set in advance at the estimated
  contribution per MWh of a participating TSO.
* Points 2.2 and 3.1: participation of third-country TSOs applying Union electricity law
  (the Energy Community territories in particular); multi-party agreements with TSOs that
  signed the voluntary agreement of 16 December 2009; point 3.3: an adjustment of the
  infrastructure sum recommended by such an agreement needs Commission approval.
* Part B, points 2 and 3: annual average transmission charges paid by producers (charges
  divided by measured energy injected, excluding connection assets, ancillary services and
  specific loss charges) within 0 to 0,5 EUR/MWh; 0 to 1,2 in Denmark, Sweden and Finland;
  0 to 2,5 in Ireland, Great Britain and Northern Ireland; 0 to 2,0 in Romania.
* Part B, point 5: Agency opinion by 1 January 2014 on the ranges after 1 January 2015.

## Assumptions

* Energy in MWh and money in euro cents, as natural numbers (losses, which may be negative,
  as integers). Proportional apportionments (points 5.2 and 6.1) are computed exactly as
  fractions; the payable amount is rounded down to the cent. The rounding is not in the text:
  the residue left by rounding is proved to be less than one cent per TSO.
* Point 1.6, third subparagraph: "notwithstanding" the reduction, flows on interconnections
  with point 7.1 third countries are counted in full (not reduced).
* Point 1.7: the net import (export) flow with the third countries is the positive part of
  imports minus exports (exports minus imports) with those countries; a party that borders
  no such country has zero flows with them, so the adjustment is then void (proved).
* Point 5.2: the load factor of a TSO is T^2 / (L + T); to keep it exact the common
  denominator is the product of every TSO's (L + T), a zero denominator counting as 1 (a TSO
  with L + T = 0 has T = 0 and a nil factor). When there are no transits at all, nothing is
  apportioned (the text is silent).
* Point 1.3 and points 6 and 7: the amount to be raised by contributions is the sum of the
  payments (losses and infrastructure) less the use fee revenue, floored at zero.
* Point 7.3: the "contribution per megawatt hour" is the projected contribution amount
  divided by the projected sum of net flows, rounded down to the cent.
* Point 7.1: the text joins its two conditions with "or". Read literally, a TSO of a country
  applying Union law (which participates under point 2.2) that has concluded no multi-party
  agreement would pay the fee. The model uses the systematic reading (fee only where neither
  participation nor a multi-party agreement exists) and proves where the literal reading
  differs (`useFeeLiteral`).
* Part B: the range is checked exactly (charges at most the cap times the energy injected),
  with no rounding of the average. With no energy injected, only nil charges comply. The
  entries for Great Britain and Northern Ireland are kept as written; their application after
  the withdrawal of the United Kingdom is not modelled.
* The Agency's tasks under this Regulation (points 1.4, 3.3, 4.4, 5.1, 5.3, Part B points 4
  and 5) are read today as tasks under Art. 13 of Regulation 2019/942 (tasks under guidelines).

Not modelled: the method of the losses calculation itself (point 4.3), the content of the
Agency's assessment (points 5.3, 5.5), the Commission opinion procedure on multi-party
agreements (points 3.5, 3.6), information duties (point 1.4) and the transitional
co-operation before ENTSO for Electricity existed (point 1.5).
-/

namespace EuLaw.Energy.InterTSOCompensation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: entry into force and application -/

/-- Art. 3: publication in OJ L 250 of 24 September 2010. -/
def publication : Date := ⟨2010, 9, 24⟩

/-- Art. 3, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 3, first paragraph: the Regulation entered into force on 14 October 2010. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 10, 14⟩ := by decide

/-- Art. 3, second paragraph: the Regulation applies from 3 March 2011. -/
def application : Date := ⟨2011, 3, 3⟩

/-- Annex, Part A, point 5.3: the Agency uses best endeavours to assess the infrastructure
    within two years of the date of application. -/
def assessmentTarget : Date := application.addMonths 24

/-- Annex, Part B, point 5: the Agency's opinion on the ranges is due by 1 January 2014. -/
def rangeOpinionDeadline : Date := ⟨2014, 1, 1⟩

/-- Annex, Part B, point 5: the opinion concerns the ranges for the period after
    1 January 2015. -/
def newRangePeriodStart : Date := ⟨2015, 1, 1⟩

/-- Art. 3 and Annex, points A.5.3 and B.5: entry into force precedes application, which
    precedes the assessment target (3 March 2013), the range opinion deadline and the start
    of the new range period. -/
theorem dates_ordered :
    entryIntoForce < application ∧ application < assessmentTarget ∧
    assessmentTarget = ⟨2013, 3, 3⟩ ∧ assessmentTarget < rangeOpinionDeadline ∧
    rangeOpinionDeadline < newRangePeriodStart := by decide

/-- Annex, Part A, point 1.3: contributions and payments are made at the latest within six
    months of the end of the period to which they apply. -/
def paymentDeadline (periodEnd : Date) : Date := periodEnd.addMonths 6

/-- Annex, Part A, point 1.3: a payment is in time if made by the deadline. -/
def paymentInTime (periodEnd paid : Date) : Bool := decide (paid ≤ paymentDeadline periodEnd)

/-- Annex, Part A, point 1.3: the deadline never falls before the end of the period. -/
theorem periodEnd_le_paymentDeadline {e : Date} (he : e.Valid) : e ≤ paymentDeadline e :=
  Date.toDays_le_addMonths he 6

/-- Annex, Part A, point 1.3: a payment on the last day of the period is always in time. -/
theorem payment_at_period_end_in_time {e : Date} (he : e.Valid) : paymentInTime e e = true := by
  simp [paymentInTime, periodEnd_le_paymentDeadline he]

/-! ## Exact proportional apportionment (points 5.2 and 6.1) -/

/-- Annex, Part A, points 5.2 and 6.1: the amount due to (or from) a party holding weight `w`
    out of a total weight `S`, when `total` is shared "in proportion to" the weights, rounded
    down to the cent (assumption). -/
def portion (total w S : Nat) : Nat := total * w / S

/-- Annex, Part A, points 5.2 and 6.1: the apportionment of `total` among the weights `ws`. -/
def apportion (total : Nat) (ws : List Nat) : List Nat :=
  ws.map (fun w => portion total w ws.sum)

/-- Sum of floors is at most the floor of the sum (helper for points 5.2 and 6.1). -/
theorem sum_portion_le (t S : Nat) :
    ∀ ws : List Nat, (ws.map (fun w => portion t w S)).sum ≤ t * ws.sum / S
  | [] => by simp
  | w :: ws => by
    have ih := sum_portion_le t S ws
    simp only [List.map_cons, List.sum_cons, portion, Nat.mul_add] at *
    exact Nat.le_trans (Nat.add_le_add_left ih _) Nat.div_add_div_le_add_div

/-- Annex, Part A, points 5.2 and 6.1: the apportioned amounts never exceed the amount shared
    (rounding never creates money). -/
theorem apportion_sum_le (t : Nat) (ws : List Nat) : (apportion t ws).sum ≤ t := by
  unfold apportion
  refine Nat.le_trans (sum_portion_le t ws.sum ws) ?_
  rcases Nat.eq_zero_or_pos ws.sum with h | h
  · simp [h]
  · simp [Nat.mul_div_cancel t h]

/-- Helper: each rounded share loses less than one cent. -/
theorem portion_lower (t w S : Nat) (hS : 0 < S) : t * w + 1 ≤ S * (portion t w S + 1) :=
  Nat.lt_mul_div_succ (t * w) hS

/-- Helper: summed form of `portion_lower`. -/
theorem sum_portion_lower (t S : Nat) (hS : 0 < S) :
    ∀ ws : List Nat,
      t * ws.sum + ws.length ≤ S * ((ws.map (fun w => portion t w S)).sum + ws.length)
  | [] => by simp
  | w :: ws => by
    have ih := sum_portion_lower t S hS ws
    have h1 := portion_lower t w S hS
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add] at *
    omega

/-- Annex, Part A, points 5.2 and 6.1: the rounding residue is less than one cent per party,
    so the amounts apportioned are the whole amount up to that residue. -/
theorem apportion_residue (t : Nat) (ws : List Nat) (h : 0 < ws.sum) :
    t < (apportion t ws).sum + ws.length := by
  have hl := sum_portion_lower t ws.sum h ws
  have hlen : 0 < ws.length := by
    cases ws with
    | nil => simp at h
    | cons _ _ => simp
  unfold apportion
  have : t * ws.sum < ws.sum * ((ws.map (fun w => portion t w ws.sum)).sum + ws.length) := by
    omega
  rw [Nat.mul_comm] at this
  exact Nat.lt_of_mul_lt_mul_left this

/-- Annex, Part A, points 5.2 and 6.1: exactly proportional before rounding, the share of `w`
    is the largest whole amount `p` with `p * S ≤ total * w`. -/
theorem portion_exact (t w S : Nat) (hS : 0 < S) :
    portion t w S * S ≤ t * w ∧ t * w < (portion t w S + 1) * S := by
  refine ⟨Nat.div_mul_le_self _ _, ?_⟩
  have h1 := portion_lower t w S hS
  have h2 : (portion t w S + 1) * S = S * (portion t w S + 1) := Nat.mul_comm _ _
  omega

/-- Annex, Part A, points 5.2 and 6.1: a party with nil weight gets (or pays) nothing. -/
theorem portion_zero (t S : Nat) : portion t 0 S = 0 := by simp [portion]

/-- Annex, Part A, points 5.2 and 6.1: the share of a party grows with its own weight when the
    weights of the others (`R`) are unchanged. -/
theorem portion_mono_own (t R : Nat) {x y : Nat} (hxy : x ≤ y) :
    portion t x (x + R) ≤ portion t y (y + R) := by
  unfold portion
  rcases Nat.eq_zero_or_pos (y + R) with hy | hy
  · have hx0 : x = 0 := by omega
    subst hx0; simp
  rcases Nat.eq_zero_or_pos (x + R) with hx | hx
  · have : x = 0 := by omega
    subst this; simp
  apply (Nat.le_div_iff_mul_le hy).2
  have hk : t * x / (x + R) * (x + R) ≤ t * x := Nat.div_mul_le_self _ _
  have hkt : t * x / (x + R) ≤ t := by
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm (x + R) t]
    exact Nat.mul_le_mul_left t (by omega)
  have hd : y + R = (x + R) + (y - x) := by omega
  rw [hd, Nat.mul_add]
  have h2 : t * x / (x + R) * (y - x) ≤ t * (y - x) := Nat.mul_le_mul_right _ hkt
  have h3 : t * y = t * x + t * (y - x) := by
    rw [← Nat.mul_add]; congr 1; omega
  omega

/-- Helper: the sum of a sum of two maps. -/
theorem sum_map_add {α : Type} (f g : α → Nat) :
    ∀ l : List α, (l.map (fun a => f a + g a)).sum = (l.map f).sum + (l.map g).sum
  | [] => rfl
  | a :: l => by simp only [List.map_cons, List.sum_cons, sum_map_add f g l]; omega

/-- Helper: a constant factor comes out of a sum. -/
theorem sum_map_mul_const {α : Type} (f : α → Nat) (c : Nat) :
    ∀ l : List α, (l.map (fun a => f a * c)).sum = (l.map f).sum * c
  | [] => by simp
  | a :: l => by simp only [List.map_cons, List.sum_cons, sum_map_mul_const f c l, Nat.add_mul]

/-! ## Point 1.6: transits -/

/-- Annex, Part A, point 1.6: one interconnection of a national transmission system, over one
    hour. -/
structure Interconnection where
  /-- Point 1.6: absolute amount of imports on the interconnection (MWh). -/
  imports : Nat
  /-- Point 1.6: absolute amount of exports on the interconnection (MWh). -/
  exports : Nat
  /-- Point 1.6, second subparagraph: share of the capacity allocated in a manner not
      compatible with point 2 of Annex I to Regulation 714/2009, in basis points. -/
  incompatibleBp : Nat
  /-- Point 1.6, third subparagraph: interconnection with a third country to which point 7.1
      applies. -/
  perimeter : Bool
  deriving DecidableEq, Repr

/-- Annex, Part A, point 1.6, second and third subparagraphs: the counted part of an amount,
    reduced in proportion to the incompatibly allocated share, except on interconnections with
    point 7.1 third countries, which are counted in full (assumption on "notwithstanding"). -/
def Interconnection.counted (ic : Interconnection) (amount : Nat) : Nat :=
  if ic.perimeter then amount else amount * (10000 - min ic.incompatibleBp 10000) / 10000

/-- Annex, Part A, point 1.6: counted imports of an interconnection. -/
def Interconnection.countedImports (ic : Interconnection) : Nat := ic.counted ic.imports

/-- Annex, Part A, point 1.6: counted exports of an interconnection. -/
def Interconnection.countedExports (ic : Interconnection) : Nat := ic.counted ic.exports

/-- Annex, Part A, point 1.6, first subparagraph: the transit of one hour, the lower of the
    counted imports and the counted exports on all interconnections of the system. -/
def hourlyTransit (ics : List Interconnection) : Nat :=
  min (ics.map Interconnection.countedImports).sum (ics.map Interconnection.countedExports).sum

/-- Annex, Part A, point 1.6: the transit of a period, summed hour by hour. -/
def periodTransit (hours : List (List Interconnection)) : Nat :=
  (hours.map hourlyTransit).sum

/-- Annex, Part A, point 1.6, second subparagraph: the reduction never increases an amount. -/
theorem counted_le (ic : Interconnection) (a : Nat) : ic.counted a ≤ a := by
  unfold Interconnection.counted
  split
  · exact Nat.le_refl a
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm 10000]
    exact Nat.mul_le_mul_left a (by omega)

/-- Annex, Part A, point 1.6, second subparagraph: the larger the incompatibly allocated share,
    the less is counted. -/
theorem counted_anti (ic : Interconnection) (a b : Nat) (h : ic.incompatibleBp ≤ b) :
    ({ ic with incompatibleBp := b } : Interconnection).counted a ≤ ic.counted a := by
  unfold Interconnection.counted
  cases ic.perimeter
  · simp only [Bool.false_eq_true, ↓reduceIte]
    apply Nat.div_le_div_right
    apply Nat.mul_le_mul_left
    omega
  · simp

/-- Annex, Part A, point 1.6, second subparagraph: an interconnection allocated wholly in an
    incompatible manner adds nothing, unless it is with a point 7.1 third country. -/
theorem counted_full_incompatible (ic : Interconnection) (a : Nat) (h : 10000 ≤ ic.incompatibleBp)
    (hp : ic.perimeter = false) : ic.counted a = 0 := by
  simp [Interconnection.counted, hp, Nat.min_eq_right h]

/-- Annex, Part A, point 1.6, third subparagraph: flows with point 7.1 third countries are
    counted in full whatever their allocation. -/
theorem counted_perimeter (ic : Interconnection) (a : Nat) (hp : ic.perimeter = true) :
    ic.counted a = a := by
  simp [Interconnection.counted, hp]

/-- Annex, Part A, point 1.6: the hourly transit is at most the imports and at most the
    exports. -/
theorem hourlyTransit_le (ics : List Interconnection) :
    hourlyTransit ics ≤ (ics.map Interconnection.countedImports).sum ∧
    hourlyTransit ics ≤ (ics.map Interconnection.countedExports).sum := by
  unfold hourlyTransit; omega

/-- Annex, Part A, point 1.6: summed hour by hour, the transit is never more than the transit
    computed on the totals of the period (the hourly basis cannot inflate transits). -/
theorem periodTransit_le_totals : ∀ hours : List (List Interconnection),
    periodTransit hours ≤
      min (hours.map (fun h => (h.map Interconnection.countedImports).sum)).sum
          (hours.map (fun h => (h.map Interconnection.countedExports).sum)).sum
  | [] => by simp [periodTransit]
  | h :: hs => by
    have ih := periodTransit_le_totals hs
    simp only [periodTransit, List.map_cons, List.sum_cons, hourlyTransit] at *
    omega

/-! ## Points 1.7 and 1.8: net flow and load -/

/-- Annex, Part A, point 1.7: the flows of one national transmission system over the period. -/
structure Flows where
  /-- Point 1.7: total exports to countries whose TSOs participate in the mechanism (MWh). -/
  expITC : Nat
  /-- Point 1.7: total imports from countries whose TSOs participate (MWh). -/
  impITC : Nat
  /-- Point 1.7, second subparagraph: exports to third countries to which point 7.1 applies
      (zero for a party bordering none) (MWh). -/
  expThird : Nat
  /-- Point 1.7, second subparagraph: imports from those third countries (MWh). -/
  impThird : Nat
  deriving DecidableEq, Repr

/-- Annex, Part A, point 1.7, first subparagraph: the absolute value of the difference between
    exports to and imports from ITC countries. -/
def Flows.netITC (f : Flows) : Nat := f.expITC - f.impITC + (f.impITC - f.expITC)

/-- Annex, Part A, point 1.7(1)(a): net import flows from the point 7.1 third countries. -/
def Flows.netImpThird (f : Flows) : Nat := f.impThird - f.expThird

/-- Annex, Part A, point 1.7(2)(a): net export flows to the point 7.1 third countries. -/
def Flows.netExpThird (f : Flows) : Nat := f.expThird - f.impThird

/-- Annex, Part A, point 1.7: the net flow after the adjustments of the second subparagraph:
    a net exporter to ITC countries is reduced by the lower of its net imports from the third
    countries and its net exports to ITC countries (point (1)); a net importer by the lower of
    its net exports to the third countries and its net imports from ITC countries
    (point (2)). -/
def Flows.netFlow (f : Flows) : Nat :=
  if f.impITC < f.expITC then f.netITC - min f.netImpThird f.netITC
  else if f.expITC < f.impITC then f.netITC - min f.netExpThird f.netITC
  else f.netITC

/-- Annex, Part A, point 1.7: the adjustment only ever reduces the net flow. -/
theorem netFlow_le_netITC (f : Flows) : f.netFlow ≤ f.netITC := by
  unfold Flows.netFlow; split <;> (try split) <;> omega

/-- Annex, Part A, point 1.7: with no flows with point 7.1 third countries (in particular for a
    party bordering none), the net flow is the plain ITC net flow. -/
theorem netFlow_no_third (f : Flows) (he : f.expThird = 0) (hi : f.impThird = 0) :
    f.netFlow = f.netITC := by
  unfold Flows.netFlow Flows.netImpThird Flows.netExpThird; simp [he, hi]

/-- Annex, Part A, point 1.7(1): a net exporter to ITC countries that also exports on balance
    to the third countries keeps its full net flow (only opposite flows are offset). -/
theorem netFlow_same_direction_export (f : Flows) (h : f.impITC < f.expITC)
    (ht : f.impThird ≤ f.expThird) : f.netFlow = f.netITC := by
  unfold Flows.netFlow Flows.netImpThird; simp [h]; omega

/-- Annex, Part A, point 1.7(1): for a net exporter to ITC countries that imports on balance
    from the third countries, the adjusted net flow is its overall net export position on all
    borders, floored at zero. -/
theorem netFlow_export_overall (f : Flows) (h : f.impITC < f.expITC)
    (ht : f.expThird ≤ f.impThird) :
    f.netFlow = (f.expITC + f.expThird) - (f.impITC + f.impThird) := by
  unfold Flows.netFlow Flows.netImpThird Flows.netITC; simp [h]; omega

/-- Annex, Part A, point 1.7(2): the same for a net importer from ITC countries that exports
    on balance to the third countries. -/
theorem netFlow_import_overall (f : Flows) (h : f.expITC < f.impITC)
    (ht : f.impThird ≤ f.expThird) :
    f.netFlow = (f.impITC + f.impThird) - (f.expITC + f.expThird) := by
  unfold Flows.netFlow Flows.netExpThird Flows.netITC
  simp [h, Nat.not_lt.2 (Nat.le_of_lt h)]; omega

/-- Annex, Part A, point 1.7: the net flow is symmetric: swapping all exports and imports
    leaves it unchanged. -/
theorem netFlow_swap (f : Flows) :
    ({ expITC := f.impITC, impITC := f.expITC, expThird := f.impThird,
       impThird := f.expThird } : Flows).netFlow = f.netFlow := by
  unfold Flows.netFlow Flows.netImpThird Flows.netExpThird Flows.netITC
  simp only
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Annex, point 1.8: the load of a national transmission system. -/
structure Load where
  /-- Point 1.8: electricity exiting to connected distribution systems (MWh). -/
  toDistribution : Nat
  /-- Point 1.8: electricity exiting to end consumers connected to the transmission system
      (MWh). -/
  toEndConsumers : Nat
  /-- Point 1.8: electricity exiting to producers for consumption in generation (MWh). -/
  toProducers : Nat
  deriving DecidableEq, Repr

/-- Annex, point 1.8: the load is the total of the three exits. -/
def Load.total (l : Load) : Nat := l.toDistribution + l.toEndConsumers + l.toProducers

/-! ## Point 4: compensation for losses -/

/-- Annex, Part A, point 4.2: losses from transits, the actual losses of the period minus the
    estimated losses had no transits occurred (MWh; it can be negative when transits reduce
    losses). -/
def transitLosses (actual withoutTransits : Int) : Int := actual - withoutTransits

/-- Annex, Part A, point 4.4: the unit value of losses (cents per MWh), on the basis approved by
    the regulatory authority, or, where none was approved for the period, as estimated by
    ENTSO for Electricity. -/
def lossUnitValue (approved : Option Nat) (entsoeEstimate : Nat) : Nat :=
  approved.getD entsoeEstimate

/-- Annex, Part A, points 4.2 and 4.4: the value of the losses compensation of one TSO
    (cents). -/
def lossCompensation (actual withoutTransits : Int) (approved : Option Nat)
    (entsoeEstimate : Nat) : Int :=
  transitLosses actual withoutTransits * (lossUnitValue approved entsoeEstimate : Int)

/-- Annex, Part A, point 4.2: with no extra losses due to transits there is no losses
    compensation. -/
theorem lossCompensation_no_transit (a : Int) (p : Option Nat) (e : Nat) :
    lossCompensation a a p e = 0 := by
  simp [lossCompensation, transitLosses]

/-- Annex, Part A, point 4.4, first subparagraph: an approved national basis prevails over the
    ENTSO for Electricity estimate. -/
theorem approved_basis_prevails (p e : Nat) : lossUnitValue (some p) e = p := rfl

/-- Annex, Part A, point 4.2: more actual losses give more compensation (for a non-negative
    unit value, which holds by construction). -/
theorem lossCompensation_mono (a b w : Int) (p : Option Nat) (e : Nat) (h : a ≤ b) :
    lossCompensation a w p e ≤ lossCompensation b w p e := by
  unfold lossCompensation transitLosses
  exact Int.mul_le_mul_of_nonneg_right (by omega) (Int.natCast_nonneg _)

/-! ## Point 5: compensation for infrastructure -/

/-- Annex, Part A, point 5.4: the default annual cross-border infrastructure compensation sum,
    EUR 100 000 000, in cents. -/
def defaultInfraSum : Nat := 100000000 * 100

/-- Annex, Part A, points 5.1 and 5.4: the annual sum (cents) is the amount determined by the
    Commission once the Agency has carried out its assessment; until both, it is
    EUR 100 000 000. -/
def annualInfraSum (assessmentDone : Bool) (determined : Option Nat) : Nat :=
  match assessmentDone, determined with
  | true, some s => s
  | _, _ => defaultInfraSum

/-- Annex, Part A, point 5.4: without the Agency's assessment, a Commission figure has no
    effect and the default sum applies. -/
theorem infraSum_needs_assessment (d : Option Nat) :
    annualInfraSum false d = defaultInfraSum := rfl

/-- Annex, Part A, point 5.4: the default sum is EUR 100 million. -/
theorem defaultInfraSum_eur : defaultInfraSum / 100 = 100000000 := by decide

/-- Annex, Part A, point 3.3: an adjustment recommended by a multi-party agreement replaces the
    sum only once approved by the Commission. -/
def effectiveInfraSum (base : Nat) (recommended : Option Nat) (approved : Bool) : Nat :=
  match recommended, approved with
  | some s, true => s
  | _, _ => base

/-- Annex, Part A, point 3.3: without Commission approval the sum is unchanged. -/
theorem adjustment_needs_approval (b : Nat) (r : Option Nat) :
    effectiveInfraSum b r false = b := by cases r <;> rfl

/-- Annex, Part A, point 5.2: the data of one national transmission system for the
    apportionment. -/
structure TsoData where
  /-- Point 5.2: transits on the national transmission system (point 1.6) (MWh). -/
  transit : Nat
  /-- Point 5.2: load of the national transmission system (point 1.8) (MWh). -/
  load : Nat
  deriving DecidableEq, Repr

/-- Annex, Part A, point 5.2(2): the denominator load plus transits, a zero counting as 1
    (assumption). -/
def TsoData.den (d : TsoData) : Nat := max 1 (d.load + d.transit)

/-- Annex, Part A, point 5.2(2): the common denominator of all load factor quantities. -/
def commonDen (ds : List TsoData) : Nat := (ds.map TsoData.den).prod

/-- Annex, Part A, point 5.2(2): the load factor quantity T^2 / (L + T) of a TSO, multiplied
    by the common denominator so that it is a whole number. -/
def lfWeight (ds : List TsoData) (d : TsoData) : Nat := d.transit ^ 2 * commonDen ds / d.den

/-- Annex, Part A, point 5.2(1): total transits on all national transmission systems. -/
def totalTransit (ds : List TsoData) : Nat := (ds.map TsoData.transit).sum

/-- Annex, Part A, point 5.2(2): the sum of the load factor quantities of all systems. -/
def totalLf (ds : List TsoData) : Nat := (ds.map (lfWeight ds)).sum

/-- Annex, Part A, point 5.2: the weight of a TSO, 75 % of its transit factor plus 25 % of its
    load factor, over the common denominator 4 * total transits * total load quantities:
    3/4 * T/TT + 1/4 * q/Q = (3 * T * Q + q * TT) / (4 * TT * Q). -/
def infraWeight (ds : List TsoData) (d : TsoData) : Nat :=
  3 * d.transit * totalLf ds + lfWeight ds d * totalTransit ds

/-- Annex, Part A, point 5.2: the infrastructure compensation of each TSO (cents). -/
def infraCompensation (sum : Nat) (ds : List TsoData) : List Nat :=
  apportion sum (ds.map (infraWeight ds))

/-- Helper: the denominator of a member divides the common denominator. -/
theorem den_dvd_commonDen {d : TsoData} :
    ∀ {ds : List TsoData}, d ∈ ds → d.den ∣ commonDen ds
  | [], h => by simp at h
  | e :: es, h => by
    simp only [commonDen, List.map_cons, List.prod_cons] at *
    rcases List.mem_cons.1 h with h | h
    · subst h; exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_trans (den_dvd_commonDen h) (Nat.dvd_mul_left _ _)

/-- Annex, Part A, point 5.2(2): the load factor quantity is exact (no rounding): it equals
    T^2 times the common denominator divided by (L + T). -/
theorem lfWeight_exact {ds : List TsoData} {d : TsoData} (h : d ∈ ds) :
    lfWeight ds d * d.den = d.transit ^ 2 * commonDen ds := by
  unfold lfWeight
  exact Nat.div_mul_cancel (Nat.dvd_trans (den_dvd_commonDen h) (Nat.dvd_mul_left _ _))

/-- Annex, Part A, point 5.2: a TSO hosting no transits has a nil weight, hence receives no
    infrastructure compensation. -/
theorem infraWeight_no_transit (ds : List TsoData) (d : TsoData) (h : d.transit = 0) :
    infraWeight ds d = 0 := by
  simp [infraWeight, lfWeight, h]

/-- Annex, Part A, point 5.2: the weights add up to 4 * TT * Q, the transit factor part making
    up three quarters (3 * TT * Q) and the load factor part one quarter (TT * Q), so the two
    factors are weighted 75 % and 25 %. -/
theorem infraWeight_sum (ds : List TsoData) :
    (ds.map (fun d => 3 * d.transit * totalLf ds)).sum = 3 * totalTransit ds * totalLf ds ∧
    (ds.map (fun d => lfWeight ds d * totalTransit ds)).sum = totalTransit ds * totalLf ds ∧
    (ds.map (infraWeight ds)).sum = 4 * totalTransit ds * totalLf ds := by
  have h1 : (ds.map (fun d => 3 * d.transit * totalLf ds)).sum =
      3 * totalTransit ds * totalLf ds := by
    rw [sum_map_mul_const (fun d => 3 * d.transit) (totalLf ds) ds]
    have : (ds.map (fun d => 3 * d.transit)).sum = 3 * totalTransit ds := by
      unfold totalTransit
      induction ds with
      | nil => rfl
      | cons a l ih => simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]
    rw [this]
  have h2 : (ds.map (fun d => lfWeight ds d * totalTransit ds)).sum =
      totalTransit ds * totalLf ds := by
    rw [sum_map_mul_const (lfWeight ds) (totalTransit ds) ds]; unfold totalLf
    exact Nat.mul_comm _ _
  refine ⟨h1, h2, ?_⟩
  unfold infraWeight
  rw [sum_map_add (fun d => 3 * d.transit * totalLf ds) (fun d => lfWeight ds d * totalTransit ds),
    h1, h2]
  simp only [Nat.mul_assoc]; omega

/-- Annex, Part A, points 5.2 and 1.3: the infrastructure compensation paid out never exceeds
    the annual sum, and falls short of it by less than one cent per TSO. -/
theorem infraCompensation_balanced (s : Nat) (ds : List TsoData)
    (h : 0 < (ds.map (infraWeight ds)).sum) :
    (infraCompensation s ds).sum ≤ s ∧ s < (infraCompensation s ds).sum + ds.length := by
  refine ⟨apportion_sum_le _ _, ?_⟩
  have := apportion_residue s (ds.map (infraWeight ds)) h
  simpa [infraCompensation] using this

/-! ## Point 6: contributions to the ITC fund -/

/-- Annex, Part A, point 1.3 and points 4 to 7: the amount to be raised by contributions, the
    payments (losses compensations and infrastructure sum) less the use fee revenue, floored
    at zero (assumption). -/
def amountToRaise (losses : List Int) (infraSum feeRevenue : Nat) : Nat :=
  (losses.sum + (infraSum : Int) - (feeRevenue : Int)).toNat

/-- Annex, Part A, point 6.1: the contributions of the TSOs, in proportion to the absolute
    value of their net flows (point 1.7) as a share of the sum of all net flows. -/
def contributions (amount : Nat) (fs : List Flows) : List Nat :=
  apportion amount (fs.map Flows.netFlow)

/-- Annex, Part A, point 6.1: the contributions never exceed the amount to be raised and fall
    short of it by less than one cent per TSO: they balance the fund. -/
theorem contributions_balance (a : Nat) (fs : List Flows) (h : 0 < (fs.map Flows.netFlow).sum) :
    (contributions a fs).sum ≤ a ∧ a < (contributions a fs).sum + fs.length := by
  refine ⟨apportion_sum_le _ _, ?_⟩
  have := apportion_residue a (fs.map Flows.netFlow) h
  simpa [contributions] using this

/-- Annex, Part A, points 1.3 and 6.1: with the use fee revenue, the contributions cover the
    payments up to the rounding residue and never exceed what is to be raised. -/
theorem fund_balanced (l : List Int) (s r : Nat) (fs : List Flows)
    (h : 0 < (fs.map Flows.netFlow).sum) (hp : (r : Int) ≤ l.sum + s) :
    ((contributions (amountToRaise l s r) fs).sum + r : Int) ≤ l.sum + s ∧
    l.sum + s < ((contributions (amountToRaise l s r) fs).sum + fs.length + r : Int) := by
  have ⟨h1, h2⟩ := contributions_balance (amountToRaise l s r) fs h
  have ha : (amountToRaise l s r : Int) = l.sum + s - r := by
    unfold amountToRaise; omega
  omega

/-- Annex, Part A, point 6.1: a TSO whose net flow grows, the others' unchanged, contributes
    at least as much. -/
theorem contribution_mono (a R : Nat) {x y : Nat} (h : x ≤ y) :
    portion a x (x + R) ≤ portion a y (y + R) :=
  portion_mono_own a R h

/-- Annex, Part A, points 1.7 and 6.1: a TSO with a nil net flow contributes nothing. -/
theorem no_net_flow_no_contribution (a S : Nat) : portion a 0 S = 0 := portion_zero a S

/-! ## Point 7: transmission system use fee -/

/-- Annex, Part A, point 7.3: the use fee for the year (cents per MWh), the estimated
    contribution per MWh of net flow of a participating TSO, from the projected amount and the
    projected net flows. -/
def useFee (projectedAmount projectedNetFlows : Nat) : Nat := projectedAmount / projectedNetFlows

/-- Annex, Part A, point 7.2: the fee levied on scheduled imports and exports with a third
    country (cents). -/
def useFeeCharge (fee scheduledMWh : Nat) : Nat := fee * scheduledMWh

/-- Annex, Part A, point 7.3: a third country flow of `x` MWh never pays more than a
    participating TSO with a net flow of `x` MWh would contribute on the same projection. -/
theorem useFee_le_equivalent (a n x : Nat) :
    useFeeCharge (useFee a n) x ≤ portion a x n := by
  unfold useFeeCharge useFee portion
  rcases Nat.eq_zero_or_pos n with hn | hn
  · simp [hn]
  apply (Nat.le_div_iff_mul_le hn).2
  rw [Nat.mul_right_comm, Nat.mul_comm a x]
  rw [Nat.mul_comm (a / n * n) x]
  exact Nat.mul_le_mul_left x (Nat.div_mul_le_self a n)

/-- Annex, Part A, point 7.3: on the projection, the fee rate times the projected net flows
    never exceeds the projected amount. -/
theorem useFee_not_overrecovering (a n : Nat) : useFee a n * n ≤ a := Nat.div_mul_le_self a n

/-- Annex, Part A, points 2.2, 3 and 7.1: position of the TSO of a country with regard to the
    mechanism. -/
structure ThirdCountryTso where
  /-- Points 2.2 and 7.1(1): the country has concluded an agreement with the Union whereby it
      has adopted and applies Union law in the field of electricity (for instance the Energy
      Community territories of Art. 9 of the Treaty). -/
  unionLawAgreement : Bool
  /-- Point 3.1: the TSO signed, on 16 December 2009, the voluntary agreement between TSOs on
      inter-TSO compensation. -/
  signedVoluntary2009 : Bool
  /-- Points 3 and 7.1(2): the TSO has concluded a multi-party agreement. -/
  multiParty : Bool
  deriving DecidableEq, Repr

/-- Annex, Part A, point 2.2: the TSO is entitled to participate in the mechanism. -/
def ThirdCountryTso.mayParticipate (t : ThirdCountryTso) : Bool := t.unionLawAgreement

/-- Annex, Part A, point 3.1: ENTSO for Electricity facilitates a multi-party agreement with
    TSOs of countries without such an agreement that signed the 2009 voluntary agreement. -/
def ThirdCountryTso.multiPartyEligible (t : ThirdCountryTso) : Bool :=
  !t.unionLawAgreement && t.signedVoluntary2009

/-- Annex, Part A, point 7.1, literal reading: the fee is paid where the country has no
    agreement or the TSO has no multi-party agreement. -/
def ThirdCountryTso.useFeeLiteral (t : ThirdCountryTso) : Bool :=
  !t.unionLawAgreement || !t.multiParty

/-- Annex, Part A, point 7.1, systematic reading (used): the fee is paid on flows with third
    countries that neither participate (point 2.2) nor are covered by a multi-party agreement
    (point 3). -/
def ThirdCountryTso.useFee (t : ThirdCountryTso) : Bool :=
  !t.unionLawAgreement && !t.multiParty

/-- Annex, Part A, point 7.1: the systematic reading never charges where the literal one does
    not. -/
theorem useFee_implies_literal (t : ThirdCountryTso) (h : t.useFee = true) :
    t.useFeeLiteral = true := by
  cases t; revert h; simp [ThirdCountryTso.useFee, ThirdCountryTso.useFeeLiteral]
  intro h _; simp [h]

/-- Annex, Part A, points 2.2 and 7.1: the readings differ for a TSO of a country applying Union
    law (entitled to participate) without a multi-party agreement: the literal reading would
    charge it the fee. -/
theorem readings_differ :
    (ThirdCountryTso.mk true false false).mayParticipate = true ∧
    (ThirdCountryTso.mk true false false).useFeeLiteral = true ∧
    (ThirdCountryTso.mk true false false).useFee = false := by decide

/-- Annex, Part A, points 3.1 and 7.1: a TSO eligible for a multi-party agreement stops paying
    the fee once it concludes one. -/
theorem multiParty_removes_fee (t : ThirdCountryTso) (h : t.multiParty = true) :
    t.useFee = false := by simp [ThirdCountryTso.useFee, h]

/-- Annex, Part A, points 2.2 and 3.1: a participating TSO is never eligible for a multi-party
    agreement, the two routes being exclusive. -/
theorem participation_excludes_multiParty (t : ThirdCountryTso) (h : t.mayParticipate = true) :
    t.multiPartyEligible = false := by
  simp [ThirdCountryTso.mayParticipate, ThirdCountryTso.multiPartyEligible] at *; simp [h]

/-- Annex, Part A, point 2.1: network access charges include no additional charge for hosting
    cross-border flows. -/
def accessChargesLawful (crossBorderSurcharge : Nat) : Bool := crossBorderSurcharge == 0

/-! ## Agency tasks and Regulation 2019/942 -/

/-- The tasks of the Agency under this Regulation. -/
inductive AgencyTask where
  /-- Annex, Part A, point 1.4: annual report on the mechanism and the fund. -/
  | itcReport
  /-- Annex, Part A, point 4.4: verification of the criteria for valuing losses. -/
  | lossValuation
  /-- Annex, Part A, points 5.1 and 5.3: proposal on the infrastructure sum. -/
  | infraProposal
  /-- Annex, Part A, point 3.3: opinion on an adjustment recommended by a multi-party
      agreement. -/
  | adjustmentOpinion
  /-- Annex, Part B, points 4 and 5: monitoring of the ranges and opinion on them. -/
  | rangeOpinion
  deriving DecidableEq, Repr

/-- Assumption: each task is today a task under a guideline, Art. 13 of Regulation 2019/942. -/
def AgencyTask.basis : AgencyTask → EuLaw.Energy.ACER.Basis
  | _ => .art13

/-- Regulation 2019/942, Art. 24(2), read with this Regulation: no act of the Agency under this
    Regulation can be adopted by the Director without the favourable opinion of the Board of
    Regulators. -/
theorem agency_task_needs_board (t : AgencyTask) :
    EuLaw.Energy.ACER.directorMayAdopt t.basis false = false := by
  cases t <;> rfl

/-! ## Part B: transmission charges paid by producers -/

/-- Annex, Part B, point 3: an area for which a range is set: a Member State, or Great Britain
    or Northern Ireland as written in the text. -/
inductive Area where
  /-- Annex, Part B, point 3: a Member State (reusing the list of Regulation 2018/2001). -/
  | ms (m : EuLaw.Energy.Renewables.MemberState)
  /-- Annex, Part B, point 3: Great Britain. -/
  | greatBritain
  /-- Annex, Part B, point 3: Northern Ireland. -/
  | northernIreland
  deriving DecidableEq, Repr

/-- Annex, Part B, point 3: the upper end of the range (cents per MWh): 0,5 EUR/MWh in general,
    1,2 in Denmark, Sweden and Finland, 2,0 in Romania and 2,5 in Ireland, Great Britain and
    Northern Ireland. The lower end is 0 everywhere. -/
def cap : Area → Nat
  | .ms .DK | .ms .SE | .ms .FI => 120
  | .ms .RO => 200
  | .ms .IE | .greatBritain | .northernIreland => 250
  | .ms _ => 50

/-- Annex, Part B, point 2: the transmission tariff charges paid by producers in a year. -/
structure ProducerCharges where
  /-- Point 2: the transmission tariff charges counted (cents; negative if producers are paid). -/
  tariff : Int
  /-- Point 2(1): charges for physical assets for connection or its upgrade (cents). -/
  connectionAssets : Nat
  /-- Point 2(2): charges related to ancillary services (cents). -/
  ancillary : Nat
  /-- Point 2(3): specific system loss charges (cents). -/
  specificLosses : Nat
  /-- Point 2: total measured energy injected annually by producers (MWh). -/
  injected : Nat
  deriving DecidableEq, Repr

/-- Annex, Part B, point 2: all charges, before the exclusions. -/
def ProducerCharges.gross (c : ProducerCharges) : Int :=
  c.tariff + c.connectionAssets + c.ancillary + c.specificLosses

/-- Annex, Part B, point 2, second subparagraph: the charges counted, after the three
    exclusions. -/
def ProducerCharges.counted (c : ProducerCharges) : Int :=
  c.gross - c.connectionAssets - c.ancillary - c.specificLosses

/-- Annex, Part B, points 1 to 3: the annual average lies within the range of the area, checked
    exactly: 0 ≤ charges / energy ≤ cap, that is 0 ≤ charges ≤ cap * energy. -/
def withinRange (a : Area) (c : ProducerCharges) : Bool :=
  decide (0 ≤ c.counted ∧ c.counted ≤ (cap a : Int) * c.injected)

/-- Annex, Part B, point 2: the annual average, rounded down to the cent per MWh (zero when
    nothing is injected), for information. -/
def ProducerCharges.average (c : ProducerCharges) : Int := c.counted / (c.injected : Int)

/-- Annex, Part B, point 2: the counted charges are exactly the tariff charges. -/
theorem counted_eq (c : ProducerCharges) : c.counted = c.tariff := by
  simp [ProducerCharges.counted, ProducerCharges.gross]; omega

/-- Annex, Part B, point 2, second subparagraph: the excluded charges have no effect on the
    range check, however large. -/
theorem exclusions_irrelevant (a : Area) (c : ProducerCharges) (x y z : Nat) :
    withinRange a { c with connectionAssets := x, ancillary := y, specificLosses := z } =
      withinRange a c := by
  simp [withinRange, counted_eq]

/-- Annex, Part B, point 3: the lower end 0 excludes net payments to producers. -/
theorem negative_charges_outside (a : Area) (c : ProducerCharges) (h : c.counted < 0) :
    withinRange a c = false := by
  simp [withinRange]; omega

/-- Annex, Part B, point 3: every range lies between 0,5 and 2,5 EUR/MWh at its upper end. -/
theorem cap_bounds (a : Area) : 50 ≤ cap a ∧ cap a ≤ 250 := by
  cases a with
  | ms m => cases m <;> decide
  | greatBritain => decide
  | northernIreland => decide

/-- Annex, Part B, point 3: charges within the general range are within the range of every
    area. -/
theorem general_range_everywhere (c : ProducerCharges) (a : Area)
    (h : withinRange (.ms .DE) c = true) : withinRange a c = true := by
  have hb := (cap_bounds a).1
  have h50 : cap (.ms .DE) = 50 := rfl
  simp only [withinRange, decide_eq_true_eq, h50] at *
  refine ⟨h.1, Int.le_trans h.2 ?_⟩
  exact Int.mul_le_mul_of_nonneg_right (by omega) (Int.natCast_nonneg _)

/-- Annex, Part B, point 3: the ranges are ordered: general below Denmark, Sweden and Finland,
    below Romania, below Ireland, Great Britain and Northern Ireland. -/
theorem caps_ordered :
    cap (.ms .DE) < cap (.ms .DK) ∧ cap (.ms .DK) = cap (.ms .SE) ∧
    cap (.ms .SE) = cap (.ms .FI) ∧ cap (.ms .FI) < cap (.ms .RO) ∧
    cap (.ms .RO) < cap (.ms .IE) ∧ cap (.ms .IE) = cap .greatBritain ∧
    cap .greatBritain = cap .northernIreland := by decide

/-- Annex, Part B, point 1: lower charges for the same energy stay within the range (as long as
    they are not negative). -/
theorem withinRange_lower (a : Area) (c : ProducerCharges) (t : Int) (h0 : 0 ≤ t)
    (ht : t ≤ c.tariff) (h : withinRange a c = true) :
    withinRange a { c with tariff := t } = true := by
  simp [withinRange, counted_eq] at *; omega

/-- Annex, Part B, point 1: more energy injected for the same charges stays within the range. -/
theorem withinRange_more_energy (a : Area) (c : ProducerCharges) (e : Nat) (he : c.injected ≤ e)
    (h : withinRange a c = true) : withinRange a { c with injected := e } = true := by
  simp [withinRange, counted_eq] at *
  refine ⟨h.1, Int.le_trans h.2 ?_⟩
  exact Int.mul_le_mul_of_nonneg_left (by omega) (Int.natCast_nonneg _)

/-- Annex, Part B, points 2 and 3: within the range, the rounded average is at most the cap. -/
theorem average_le_cap (a : Area) (c : ProducerCharges) (hi : 0 < c.injected)
    (h : withinRange a c = true) : c.average ≤ cap a := by
  simp [withinRange] at h
  unfold ProducerCharges.average
  exact Int.ediv_le_of_le_mul (by omega) h.2

end EuLaw.Energy.InterTSOCompensation
