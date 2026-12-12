import EuLawLean.Economy.Assistance
import EuLawLean.Institutions.OfficialJournal

/-!
# SURE: Council Regulation (EU) 2020/672

Council Regulation (EU) 2020/672 of 19 May 2020 on the establishment of a European instrument
for temporary support to mitigate unemployment risks in an emergency (SURE) following the
COVID-19 outbreak, OJ L 159, 20.5.2020, p. 1, ELI <http://data.europa.eu/eli/reg/2020/672/oj>.

Version used: the original OJ text (CELEX 32020R0672), retrieved from CELLAR on
11 December 2026. CELLAR records no amending act and no corrigendum, and links no judgment of
the Court of Justice to the act. Pending proposals were not checked against their text; none is
modelled.

The Regulation is still in force: the period during which a Council implementing decision may
be adopted has ended (Art. 12(3), unless extended under Art. 12(4)), but the loans, the borrowings,
the guarantees of Art. 11 and the reporting of Art. 14 continue. No Council decision extending the
period was read in this run: the number of six-month extensions is a parameter.

## Units

Amounts are natural numbers of euro cents (`billion` is EUR 1 000 000 000 in cents). Interest
rates are in basis points. Percentage caps are computed exactly (the caps of Arts. 9 and 12 are
whole numbers of cents). GNI shares are any natural-number weights (for instance the amounts of
column (1) of Table 3 of the 2020 budget, which were not read in this run and are parameters).

## Checked figures and rules

* Art. 1: subject matter; financing primarily of short-time work schemes or similar measures,
  and, as an ancillary, of health-related measures, in particular in the workplace.
* Art. 2: the Instrument complements national measures (not a separate test).
* Art. 3(1): a Member State may request assistance where its actual and possibly also planned
  public expenditure has suddenly and severely increased as of 1 February 2020 due to national
  measures directly related to short-time work schemes and similar measures; Art. 3(2): use
  primarily for those schemes and, where applicable, for health-related measures.
* Art. 4: the assistance is a loan; the Commission borrows on behalf of the Union under the
  Council implementing decision.
* Art. 5: maximum EUR 100 000 000 000 for all Member States.
* Art. 6(1): Council implementing decision on a Commission proposal; Art. 6(2): consultation of
  the Member State, evidence, verification of the increase and of Art. 9; Art. 6(3): content
  (amount, maximum average maturity, pricing formula, maximum number of instalments, availability
  period, other detailed rules; assessment of Art. 3; description of the measures); Art. 6(4):
  needs and other requests considered (equal treatment, solidarity, proportionality,
  transparency).
* Art. 7: disbursement in instalments.
* Art. 8(1): euros only; Art. 8(2): loan agreement with the Art. 220(5) Financial Regulation
  provisions; Art. 8(3): refinancing or restructuring at the beneficiary's request where an
  improvement of the interest rate is possible; Art. 8(4): the EFC is kept informed.
* Art. 9(1): the loans to the three Member States with the largest share may not exceed 60 % of
  the maximum amount (EUR 60 billion); Art. 9(2): the amounts due by the Union in a given year may
  not exceed 10 % of the maximum amount (EUR 10 billion); Art. 9(3): roll-over where necessary.
* Art. 10(2): special account with the national central bank; principal and interest transferred
  20 TARGET2 business days before the due date.
* Art. 11: counter-guarantees, irrevocable, unconditional and on demand; calls pro rata to GNI
  shares; on a default, additional calls on the others pro rata to their GNI shares recomputed
  without the defaulting State, which stays liable; each call capped by the guarantee contributed;
  Art. 11(5): the own-resources margin is examined first; Art. 11(6): assigned revenue.
* Art. 12(1): available only once all Member States have contributed at least 25 % of the
  maximum amount (EUR 25 billion), in proportion to their GNI shares in the 2020 budget;
  Art. 12(2): the Commission informs the Council; Art. 12(3): decisions may be adopted until
  31 December 2022; Art. 12(4): extensions by six months each time, on a Commission proposal,
  where the Art. 14 report finds the disturbance continues.
* Art. 13(2): six-monthly information where a request rests on planned expenditure.
* Art. 14(1): report within six months of availability and every six months thereafter;
  Art. 14(2): with an extension proposal where appropriate.
* Art. 15: not applicable to the United Kingdom (`MemberState` has the 27 Member States).
* Art. 16: entry into force on the date of publication, 20 May 2020.

## Assumptions

* Art. 5: the maximum applies to the sum of the loan amounts granted by Council implementing
  decisions, not to the amount outstanding (repayments do not free room).
* Art. 3(1): "increased as of 1 February 2020" is read as an increase starting on or after that
  date; "sudden and severe" and the link to short-time work are Boolean inputs.
* Arts. 1(2) and 3(2): "primarily" is read as a strict majority of the amount financed; the
  health-related share is the ancillary part.
* Art. 9(1): the three largest shares are computed on the total granted to each Member State
  (all its decisions added up), including the decision under examination.
* Art. 9(2): the schedule lists the amounts falling due from the Union on its borrowings per
  year; whether interest is included is left to the input.
* Art. 12(1): "correspond to the relative shares" is checked with a rounding tolerance `tol`
  (in cents per Member State) chosen by the user.
* Art. 12(4): each extension adds six months to 31 December 2022, so the ends are month ends
  (30 June 2023, 31 December 2023, ...).
* Art. 14(1): time limits in months follow Reg. 1182/71 Art. 3(2)(c) through `Date.addMonths`;
  each report date is counted from the day of availability (not chained).
-/

namespace EuLaw.Economy.SURE

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState allStates)
open EuLaw.Economy.Assistance (withinCeiling businessDaysBefore businessDaysBefore_antitone
  businessDaysBefore_le)

/-! ## Dates (Arts. 3, 12 and 16) -/

/-- Art. 16 (signature): adopted at Brussels on 19 May 2020. -/
def adopted : Date := ⟨2020, 5, 19⟩

/-- Art. 16: published in OJ L 159 of 20 May 2020. -/
def published : Date := ⟨2020, 5, 20⟩

/-- Art. 16: entry into force "on the date of its publication". -/
def inForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 16: the Regulation entered into force on 20 May 2020. -/
theorem inForce_eq : inForce = ⟨2020, 5, 20⟩ := rfl

/-- Art. 3(1): the increase in public expenditure counts as of 1 February 2020. -/
def expenditureFrom : Date := ⟨2020, 2, 1⟩

/-- Art. 12(3): the period of availability ends on 31 December 2022. -/
def availabilityBaseEnd : Date := ⟨2022, 12, 31⟩

/-! ## Amounts (Arts. 5, 9 and 12) -/

/-- Helper for Art. 5: EUR 1 000 000 000 in euro cents. -/
def billion : Nat := 100000000000

/-- Art. 5: the maximum amount of financial assistance, EUR 100 000 000 000 for all Member
    States, in cents. -/
def maxAmount : Nat := 100 * billion

/-- Art. 9(1): 60 % of the maximum amount of Art. 5. -/
def topThreeCap : Nat := maxAmount * 60 / 100

/-- Art. 9(2): 10 % of the maximum amount of Art. 5. -/
def annualDueCap : Nat := maxAmount * 10 / 100

/-- Art. 12(1): 25 % of the maximum amount of Art. 5. -/
def guaranteeThreshold : Nat := maxAmount * 25 / 100

/-- Arts. 5, 9 and 12: the caps are EUR 100, 60, 10 and 25 billion, without rounding. -/
theorem caps_eq : maxAmount = 10000000000000 ∧ topThreeCap = 60 * billion ∧
    annualDueCap = 10 * billion ∧ guaranteeThreshold = 25 * billion := by decide

/-! ## Art. 3: request and use of the assistance -/

/-- Art. 3(1) (with Arts. 1(2) and 2): the facts that open the right to request assistance. -/
structure Request where
  /-- Art. 3(1): day from which the expenditure increased. -/
  increaseFrom : Date
  /-- Art. 3(1): the increase is sudden and severe (qualitative, an input). -/
  suddenAndSevere : Bool
  /-- Art. 3(1): due to national measures directly related to short-time work schemes and
      similar measures. -/
  directlyRelated : Bool
  /-- Arts. 1(2) and 3(1): linked to the exceptional occurrence caused by the COVID-19 outbreak. -/
  covidLinked : Bool

/-- Art. 3(1): a Member State may request financial assistance under the Instrument. -/
def mayRequest (r : Request) : Bool :=
  decide (expenditureFrom ≤ r.increaseFrom) && r.suddenAndSevere && r.directlyRelated &&
    r.covidLinked

/-- Art. 3(1): an increase that started before 1 February 2020 does not qualify. -/
theorem no_request_before_feb2020 (r : Request) (h : r.increaseFrom < expenditureFrom) :
    mayRequest r = false := by
  have h1 : r.increaseFrom.toDays < expenditureFrom.toDays := h
  have h2 : ¬ expenditureFrom ≤ r.increaseFrom := fun h3 => by
    have h4 : expenditureFrom.toDays ≤ r.increaseFrom.toDays := h3
    omega
  simp [mayRequest, h2]

/-- Arts. 1(2), 3(2) and 6(3)(c): the measures that may be financed. -/
inductive Measure where
  /-- Art. 3(2): national short-time work schemes. -/
  | shortTimeWork
  /-- Art. 3(2): similar measures protecting employees and the self-employed. -/
  | similarMeasure
  /-- Arts. 1(2) and 3(2): relevant health-related measures, in particular in the workplace
      (ancillary). -/
  | healthRelated
  deriving DecidableEq, Repr

/-- Art. 1(2): only health-related measures are ancillary. -/
def Measure.ancillary : Measure → Bool
  | .healthRelated => true
  | _ => false

/-- Arts. 1(2) and 3(2): the assistance is used primarily for short-time work schemes or similar
    measures (assumption: a strict majority of the amounts, given as pairs of measure and
    amount). -/
def usedPrimarily (uses : List (Measure × Nat)) : Bool :=
  let main : Nat := ((uses.filter (fun u => !u.1.ancillary)).map (·.2)).foldr (· + ·) 0
  let anc : Nat := ((uses.filter (fun u => u.1.ancillary)).map (·.2)).foldr (· + ·) 0
  decide (anc < main)

/-- Art. 6(3)(c): every measure financed is described in the decision. -/
def usesCovered (described : List Measure) (uses : List (Measure × Nat)) : Bool :=
  uses.all (fun u => described.contains u.1)

/-! ## Arts. 4, 6 and 7: the Council implementing decision and the loan -/

/-- Art. 8(1): currency of the borrowing and lending operations. -/
inductive Currency where
  /-- The euro. -/
  | euro
  /-- Any other currency. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1): borrowing and lending operations are carried out in euros only. -/
def currencyAllowed (c : Currency) : Bool := c == .euro

/-- Art. 6(3): the content of the Council implementing decision granting a loan (Art. 4: the
    assistance takes the form of a loan). -/
structure Decision where
  /-- The beneficiary Member State. -/
  beneficiary : MemberState
  /-- Art. 6(3)(a): amount of the loan, in cents. -/
  amount : Nat
  /-- Art. 6(3)(a): maximum average maturity, in years. -/
  maxAverageMaturity : Nat
  /-- Art. 6(3)(a): a pricing formula is stated. -/
  pricingFormula : Bool
  /-- Art. 6(3)(a): maximum number of instalments. -/
  maxInstalments : Nat
  /-- Art. 6(3)(a): availability period of the loan, in months. -/
  availabilityMonths : Nat
  /-- Art. 6(3)(a): the other detailed rules needed for granting the assistance. -/
  otherRules : Bool
  /-- Art. 6(3)(b): assessment of compliance with the conditions of Art. 3. -/
  art3Assessment : Bool
  /-- Art. 6(3)(c): the measures that may be financed. -/
  measures : List Measure

/-- Art. 6(3): the decision contains every mandatory element. -/
def Decision.contentComplete (d : Decision) : Bool :=
  decide (0 < d.amount) && decide (0 < d.maxAverageMaturity) && d.pricingFormula &&
    decide (0 < d.maxInstalments) && decide (0 < d.availabilityMonths) && d.otherRules &&
    d.art3Assessment && !d.measures.isEmpty

/-- Art. 6(1), (2) and (4): the procedural steps before the Council adopts the decision. -/
structure Procedure where
  /-- Art. 6(1): proposal from the Commission. -/
  commissionProposal : Bool
  /-- Art. 6(2): the Commission consulted the Member State without undue delay. -/
  consulted : Bool
  /-- Art. 6(2): the Member State provided appropriate evidence. -/
  evidence : Bool
  /-- Art. 6(2): the Commission verified the sudden and severe increase in expenditure. -/
  increaseVerified : Bool
  /-- Art. 6(4): the Council considered existing and expected needs and the other requests. -/
  needsConsidered : Bool

/-- Art. 6(1), (2) and (4): all procedural steps are fulfilled (the Art. 9 check of Art. 6(2) is
    in `mayAdopt`). -/
def Procedure.ok (p : Procedure) : Bool :=
  p.commissionProposal && p.consulted && p.evidence && p.increaseVerified && p.needsConsidered

/-- Art. 7: the loan is disbursed in instalments, at most the number set by the decision under
    Art. 6(3)(a), and (assumption) never more than the amount of the loan. -/
def instalmentsOk (d : Decision) (instalments : List Nat) : Bool :=
  decide (0 < instalments.length) && decide (instalments.length ≤ d.maxInstalments) &&
    decide (instalments.foldr (· + ·) 0 ≤ d.amount)

/-! ## Art. 9(1): the three largest borrowers -/

/-- Art. 9(1): the loans granted, one pair (beneficiary, amount in cents) per decision. -/
abbrev Portfolio := List (MemberState × Nat)

/-- Art. 5: the total granted to all Member States. -/
def totalGranted (p : Portfolio) : Nat := (p.map (·.2)).foldr (· + ·) 0

/-- Art. 9(1): the total granted to one Member State. -/
def grantedTo (p : Portfolio) (ms : MemberState) : Nat :=
  ((p.filter (fun e => decide (e.1 = ms))).map (·.2)).foldr (· + ·) 0

/-- Art. 9(1): the totals per Member State. -/
def perState (p : Portfolio) : List Nat := allStates.map (grantedTo p)

/-- Helper for Art. 9(1): insert an amount into the three largest so far (in decreasing order). -/
def ins3 (x : Nat) (t : Nat × Nat × Nat) : Nat × Nat × Nat :=
  if t.1 ≤ x then (x, t.1, t.2.1)
  else if t.2.1 ≤ x then (t.1, x, t.2.1)
  else if t.2.2 ≤ x then (t.1, t.2.1, x)
  else t

/-- Helper for Art. 9(1): the three largest amounts of a list, in decreasing order. -/
def top3 : List Nat → Nat × Nat × Nat
  | [] => (0, 0, 0)
  | a :: l => ins3 a (top3 l)

/-- Art. 9(1): the sum of the three largest amounts. -/
def top3Sum (l : List Nat) : Nat := (top3 l).1 + (top3 l).2.1 + (top3 l).2.2

/-- Art. 9(1): the share of the three largest borrowers stays within 60 % of the maximum
    amount of Art. 5. -/
def topThreeOk (p : Portfolio) : Bool := decide (top3Sum (perState p) ≤ topThreeCap)

/-- Helper for Art. 9(1): inserting keeps the largest and the new amount below the new largest. -/
theorem ins3_fst (x : Nat) (t : Nat × Nat × Nat) :
    x ≤ (ins3 x t).1 ∧ t.1 ≤ (ins3 x t).1 := by
  unfold ins3
  by_cases h1 : t.1 ≤ x <;> by_cases h2 : t.2.1 ≤ x <;> by_cases h3 : t.2.2 ≤ x <;>
    simp [h1, h2, h3] <;> omega

/-- Helper for Art. 9(1): every amount is at most the largest. -/
theorem le_top3_fst (l : List Nat) : ∀ x ∈ l, x ≤ (top3 l).1 := by
  induction l with
  | nil => intro x hx; simp at hx
  | cons a l ih =>
    intro x hx
    have h := ins3_fst a (top3 l)
    simp only [top3]
    rcases List.mem_cons.mp hx with rfl | hx
    · exact h.1
    · exact Nat.le_trans (ih x hx) h.2

/-- Helper for Art. 9(1): every Member State appears in `allStates`. -/
theorem mem_allStates (ms : MemberState) : ms ∈ allStates := by
  cases ms <;> simp [allStates]

/-- Art. 9(1): when the rule is met, no single Member State has more than EUR 60 billion. -/
theorem single_state_le_cap (p : Portfolio) (h : topThreeOk p = true) (ms : MemberState) :
    grantedTo p ms ≤ topThreeCap := by
  have h' : top3Sum (perState p) ≤ topThreeCap := of_decide_eq_true h
  unfold top3Sum at h'
  have hm : grantedTo p ms ∈ perState p := List.mem_map.mpr ⟨ms, mem_allStates ms, rfl⟩
  have := le_top3_fst (perState p) _ hm
  omega

/-- Art. 5: a new loan keeps the total granted within EUR 100 billion (reuses the ceiling test of
    the balance-of-payments facility). -/
def withinMaximum (granted new : Nat) : Bool := withinCeiling maxAmount granted new

/-! ## Art. 9(2): amounts due by the Union per year -/

/-- Art. 9(2): the Union's repayment schedule, pairs (year, amount due in cents). -/
abbrev Schedule := List (Nat × Nat)

/-- Art. 9(2): the amounts due by the Union in year `y`. -/
def dueIn : Schedule → Nat → Nat
  | [], _ => 0
  | e :: s, y => (if e.1 = y then e.2 else 0) + dueIn s y

/-- Art. 9(2): in every year of the schedule, at most 10 % of the maximum amount falls due. -/
def annualCapOk (s : Schedule) : Bool := s.all (fun e => decide (dueIn s e.1 ≤ annualDueCap))

/-- Helper for Art. 9(2): a year absent from the schedule has nothing due. -/
theorem dueIn_eq_zero (s : Schedule) (y : Nat) (h : ∀ e ∈ s, e.1 ≠ y) : dueIn s y = 0 := by
  induction s with
  | nil => rfl
  | cons e s ih =>
    have h1 : e.1 ≠ y := h e (by simp)
    have h2 := ih (fun e' he' => h e' (by simp [he']))
    simp [dueIn, h1, h2]

/-- Art. 9(2): if the schedule passes the check, the cap holds in every year, listed or not. -/
theorem annual_cap_every_year (s : Schedule) (h : annualCapOk s = true) (y : Nat) :
    dueIn s y ≤ annualDueCap := by
  by_cases hy : ∃ e ∈ s, e.1 = y
  · obtain ⟨e, he, rfl⟩ := hy
    simp only [annualCapOk, List.all_eq_true, decide_eq_true_eq] at h
    exact h e he
  · rw [dueIn_eq_zero s y (fun e he h' => hy ⟨e, he, h'⟩)]
    exact Nat.zero_le _

/-! ## Arts. 6 and 12: adoption of a decision within the period of availability -/

/-- Art. 12(3), (4): the end of the period of availability after `n` six-month extensions. -/
def availabilityEnd (n : Nat) : Date := availabilityBaseEnd.addMonths (6 * n)

/-- Art. 12(4): the Council may extend the period on a Commission proposal where the Art. 14
    report concludes that the severe economic disturbance continues. -/
def mayExtend (reportFindsContinuation commissionProposal : Bool) : Bool :=
  reportFindsContinuation && commissionProposal

/-- Art. 12(4): an extension never shortens the period of availability. -/
theorem base_le_availabilityEnd (n : Nat) : availabilityBaseEnd ≤ availabilityEnd n :=
  Date.toDays_le_addMonths (by decide) _

/-- Arts. 6(1) and 12: a decision may be adopted on day `d` only once the Instrument is available
    (Art. 12(1), (2)), from entry into force and until the end of the period (Art. 12(3), (4)). -/
def decisionWindowOpen (available : Bool) (extensions : Nat) (d : Date) : Bool :=
  available && decide (inForce ≤ d) && decide (d ≤ availabilityEnd extensions)

/-- Art. 12(3): after the end of the period no decision may be adopted. -/
theorem window_closed_after (available : Bool) (n : Nat) (d : Date)
    (h : availabilityEnd n < d) : decisionWindowOpen available n d = false := by
  have h1 : (availabilityEnd n).toDays < d.toDays := h
  have h2 : ¬ d ≤ availabilityEnd n := fun h3 => by
    have h4 : d.toDays ≤ (availabilityEnd n).toDays := h3
    omega
  simp [decisionWindowOpen, h2]

/-- Art. 12(3): without extension, no decision may be adopted on 11 December 2026. -/
theorem window_closed_2026 : decisionWindowOpen true 0 ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 12(3): non-vacuity, the window was open on 1 June 2022 once the Instrument was
    available. -/
theorem window_open_2022 : decisionWindowOpen true 0 ⟨2022, 6, 1⟩ = true := by decide

/-- Arts. 3, 5, 6, 9(1) and 12: the Council may adopt `dec` on day `d`, given the decisions
    already adopted (`p`). -/
def mayAdopt (d : Date) (available : Bool) (extensions : Nat) (req : Request) (proc : Procedure)
    (p : Portfolio) (dec : Decision) : Bool :=
  decisionWindowOpen available extensions d && mayRequest req && proc.ok && dec.contentComplete &&
    withinMaximum (totalGranted p) dec.amount && topThreeOk (p ++ [(dec.beneficiary, dec.amount)])

/-- Art. 5: an adopted decision keeps the total granted within EUR 100 billion. -/
theorem mayAdopt_within_max {d : Date} {av : Bool} {n : Nat} {req : Request} {proc : Procedure}
    {p : Portfolio} {dec : Decision} (h : mayAdopt d av n req proc p dec = true) :
    totalGranted p + dec.amount ≤ maxAmount := by
  simp only [mayAdopt, withinMaximum, withinCeiling, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 9(1): after an adopted decision, the beneficiary has at most EUR 60 billion. -/
theorem mayAdopt_beneficiary_le {d : Date} {av : Bool} {n : Nat} {req : Request}
    {proc : Procedure} {p : Portfolio} {dec : Decision}
    (h : mayAdopt d av n req proc p dec = true) :
    grantedTo (p ++ [(dec.beneficiary, dec.amount)]) dec.beneficiary ≤ topThreeCap := by
  simp only [mayAdopt, Bool.and_eq_true] at h
  exact single_state_le_cap _ h.2 _

/-- Art. 12(3): no decision is adopted after the period of availability. -/
theorem mayAdopt_false_after (d : Date) (av : Bool) (n : Nat) (req : Request) (proc : Procedure)
    (p : Portfolio) (dec : Decision) (h : availabilityEnd n < d) :
    mayAdopt d av n req proc p dec = false := by
  simp [mayAdopt, window_closed_after av n d h]

/-! ## Arts. 8 and 10: lending operations and repayment -/

/-- Art. 8(3): refinancing or restructuring at the beneficiary's request, where the interest
    rate on the loan improves (rates in basis points). -/
def mayRefinance (requested : Bool) (oldRate newRate : Nat) : Bool :=
  requested && decide (newRate < oldRate)

/-- Art. 8(3): unlike Art. 7(2) of Regulation 332/2002, SURE does not forbid a refinancing that
    lengthens the duration: a counterexample to carrying the balance-of-payments limit over. -/
theorem refinancing_unlike_bop :
    mayRefinance true 50 40 = true ∧
      Assistance.BoP.refinancingAllowed 5 7 100 100 = false := by decide

/-- Art. 10(2): the day number by which principal and interest are transferred to the ESCB
    account, 20 TARGET2 business days before the due date (`hol`: TARGET2 closing days). -/
def transferDayNumber (hol : List Date) (due : Date) : Nat := businessDaysBefore hol 20 due.toDays

/-- Art. 10(2): the transfer date. -/
def transferDay (hol : List Date) (due : Date) : Date := Date.ofDays (transferDayNumber hol due)

/-- Art. 10(2): the transfer is at least 20 calendar days before the due date. -/
theorem transfer_at_least_20_days (hol : List Date) (due : Date) :
    transferDayNumber hol due ≤ due.toDays - 20 := businessDaysBefore_le hol 20 _

/-- Art. 10(2): the SURE transfer (20 business days) is never later than the EFSM transfer
    (14 business days, Art. 8(2) of Regulation 407/2010) for the same due date. -/
theorem transfer_before_efsm (hol : List Date) (due : Date) :
    transferDayNumber hol due ≤ businessDaysBefore hol 14 due.toDays :=
  businessDaysBefore_antitone hol (by decide) _

/-! ## Art. 11: guarantees of the Member States -/

/-- Art. 11(2): the form of a Member State's guarantee. -/
structure Guarantee where
  /-- Art. 11(3): overall amount of the guarantee, in cents. -/
  amount : Nat
  /-- Art. 11(2): irrevocable. -/
  irrevocable : Bool
  /-- Art. 11(2): unconditional. -/
  unconditional : Bool
  /-- Art. 11(2): on demand. -/
  onDemand : Bool

/-- Art. 11(2): contributions are irrevocable, unconditional and on-demand guarantees. -/
def Guarantee.valid (g : Guarantee) : Bool := g.irrevocable && g.unconditional && g.onDemand

/-- Arts. 11(4) and 12(1): the sum of a weight over a list of Member States. -/
def totalOf (w : MemberState → Nat) (l : List MemberState) : Nat := (l.map w).foldr (· + ·) 0

/-- Art. 11(4): the call on a Member State, pro rata to its share in Union GNI (`gni`), for an
    amount called (rounded down). -/
def firstCall (gni : MemberState → Nat) (amount : Nat) (ms : MemberState) : Nat :=
  amount * gni ms / totalOf gni allStates

/-- Art. 11(4): the additional call on another Member State when `defaulter` fails to honour
    `shortfall`, pro rata to GNI shares adapted without the defaulting State. -/
def additionalCall (gni : MemberState → Nat) (defaulter : MemberState) (shortfall : Nat)
    (ms : MemberState) : Nat :=
  if ms = defaulter then 0 else shortfall * gni ms / (totalOf gni allStates - gni defaulter)

/-- Art. 11(4), last sentence: a call is limited by what remains of the guarantee contributed. -/
def cappedCall (guarantee alreadyCalled call : Nat) : Nat := min call (guarantee - alreadyCalled)

/-- Art. 11(4): the defaulting State receives no additional call (it remains liable for its own
    call). -/
theorem additionalCall_defaulter (gni : MemberState → Nat) (d : MemberState) (s : Nat) :
    additionalCall gni d s d = 0 := by simp [additionalCall]

/-- Art. 11(4): the calls never exceed the guarantee contributed. -/
theorem cappedCall_within (guarantee alreadyCalled call : Nat) (h : alreadyCalled ≤ guarantee) :
    alreadyCalled + cappedCall guarantee alreadyCalled call ≤ guarantee := by
  simp only [cappedCall, Nat.min_def]
  split <;> omega

/-- Art. 11(4): a larger amount called means a larger (or equal) call on each Member State. -/
theorem firstCall_mono (gni : MemberState → Nat) {a b : Nat} (h : a ≤ b) (ms : MemberState) :
    firstCall gni a ms ≤ firstCall gni b ms :=
  Nat.div_le_div_right (Nat.mul_le_mul_right (gni ms) h)

/-- Art. 11(5): before calling, the Commission is expected to examine the own-resources margin;
    the examination does not affect the nature of the guarantees (Art. 11(5), second sentence),
    so a valid guarantee may be called whatever the outcome. -/
def mayCall (g : Guarantee) (_marginExamined : Bool) : Bool := g.valid

/-! ## Art. 12(1): availability of the Instrument -/

/-- Helper for Art. 12(1): absolute difference of natural numbers. -/
def absDiff (a b : Nat) : Nat := (a - b) + (b - a)

/-- Art. 12(1): every Member State has contributed. -/
def allContributed (c : MemberState → Nat) : Bool := allStates.all (fun ms => decide (0 < c ms))

/-- Art. 12(1): the contribution of `ms` corresponds to its GNI share, within `tol` cents:
    `|c ms - gni ms * C / G| ≤ tol`, computed without division. -/
def proportional (gni c : MemberState → Nat) (tol : Nat) (ms : MemberState) : Bool :=
  decide (absDiff (c ms * totalOf gni allStates) (gni ms * totalOf c allStates) ≤
    tol * totalOf gni allStates)

/-- Art. 12(1): the Instrument becomes available once all Member States have contributed at
    least 25 % of the maximum amount, in proportion to their GNI shares. -/
def available (gni c : MemberState → Nat) (tol : Nat) : Bool :=
  allContributed c && decide (guaranteeThreshold ≤ totalOf c allStates) &&
    allStates.all (proportional gni c tol)

/-- Art. 12(1): availability needs a contribution from each Member State. -/
theorem available_each (gni c : MemberState → Nat) (tol : Nat)
    (h : available gni c tol = true) (ms : MemberState) : 0 < c ms := by
  simp only [available, allContributed, Bool.and_eq_true, List.all_eq_true,
    decide_eq_true_eq] at h
  exact h.1.1 ms (mem_allStates ms)

/-- Art. 12(1): availability needs EUR 25 billion of guarantees in total. -/
theorem available_threshold (gni c : MemberState → Nat) (tol : Nat)
    (h : available gni c tol = true) : 25 * billion ≤ totalOf c allStates := by
  simp only [available, Bool.and_eq_true, decide_eq_true_eq] at h
  have : guaranteeThreshold = 25 * billion := by decide
  omega

/-! ## Arts. 13 and 14: information and reporting -/

/-- Art. 13(2): the beneficiary informs the Commission every six months where its request rests,
    fully or in part, on planned public expenditure. -/
def plannedExpenditureInfoDue (basedOnPlanned : Bool) : Bool := basedOnPlanned

/-- Art. 13(2): the `k`th six-monthly information (k = 0 is the first), counted from `start`. -/
def plannedInfoDate (start : Date) (k : Nat) : Date := start.addMonths (6 * (k + 1))

/-- Art. 14(1): the `k`th report (k = 0 is the first), within six months of the day the
    Instrument became available and every six months thereafter. -/
def reportDeadline (availableOn : Date) (k : Nat) : Date := availableOn.addMonths (6 * (k + 1))

/-- Art. 14(1): no report is due before the Instrument became available. -/
theorem availableOn_le_report {a : Date} (ha : a.Valid) (k : Nat) : a ≤ reportDeadline a k :=
  Date.toDays_le_addMonths ha _

/-- Art. 14(2): the report carries an extension proposal where appropriate, which is the
    Commission proposal needed under Art. 12(4). -/
def extensionProposed (reportFindsContinuation appropriate : Bool) : Bool :=
  reportFindsContinuation && appropriate

/-- Arts. 12(4) and 14(2): a proposal accompanying a report that finds continuation allows the
    Council to extend. -/
theorem proposal_allows_extension (r a : Bool) (h : extensionProposed r a = true) :
    mayExtend r (extensionProposed r a) = true := by
  simp only [extensionProposed, Bool.and_eq_true] at h
  simp [mayExtend, extensionProposed, h.1, h.2]

/-- Art. 15: the Regulation applies to the 27 Member States; the United Kingdom is not one of
    them. -/
theorem art15_member_states : allStates.length = 27 := by decide

end EuLaw.Economy.SURE
