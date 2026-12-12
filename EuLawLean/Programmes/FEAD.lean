import EuLawLean.Time.Calendar
import EuLawLean.Regional.CPR2014
import EuLawLean.Regional.Funds2014

/-!
# Fund for European Aid to the Most Deprived (FEAD): Regulation (EU) No 223/2014

Regulation (EU) No 223/2014 of the European Parliament and of the Council of 11 March 2014 on the
Fund for European Aid to the Most Deprived, OJ L 72, 12.3.2014, p. 1,
ELI <http://data.europa.eu/eli/reg/2014/223/oj>.

Version used: the consolidated text `02014R0223-20240301` retrieved from CELLAR. It includes every
amending act CELLAR records: the Financial Regulation 2018/1046 (M1), Regulation 2020/559 (M2:
Arts. 9(4), 13(1) second subparagraph, 20(1a), 22(4) second subparagraph, 26(2)(a) and (c), 26a
to 26c, 30(1a)), REACT-EU 2021/177 (M3: Art. 6(2) first sentence, Art. 6a, Art. 27(4), Art. 63a),
CARE 2022/562 (M4: Art. 9(4) third subparagraph, Art. 20(1b), Art. 22(4) third subparagraph),
Regulation 2022/613 (M5: Art. 6a(4) second and third subparagraphs) and STEP 2024/795 (M6:
Arts. 13(5), 22(2a), 45(6), 48 second paragraph). No amending act dated after 1 March 2024 is
recorded, so the consolidated text is the text in force. The attribution of paragraphs to M1 to
M6 above is read from the amendment markers of the consolidated text; the model relies only on
the consolidated wording. No judgment of the Court of Justice is
linked to the act by CELLAR; none is cited. Pending proposals were not checked against their
text; none is modelled.

Amounts are in euro cents (`eur n` is EUR `n`); rates are percentages or basis points. Deadlines
reuse the calendar of `EuLaw.Time` and the 2014-2020 closure helpers of `Regional.CPR2014`, whose
rules (Regulation (EU) No 1303/2013) the FEAD Regulation mirrors without applying them (FEAD is
outside the CPR).

## Legal status

In force (CELLAR). The programming period (Art. 1: 2014-2020, REACT-EU resources until 2022,
Art. 6a(2)) and the eligibility period (Art. 22(2): until 31 December 2023) are over, but closure
is under way: the closure documents and final implementation report were due by 15 February 2026
(Arts. 13(5), 48), the Commission then accepts the accounts and pays the final balance
(Arts. 50, 52), and the availability of documents (Art. 51), financial corrections (Arts. 53 to
57) and decommitment at closure (Art. 59(2)) still run. The act is not spent.

## Corrections to the brief

* The minimum allocation of EUR 3 500 000 per Member State is in Art. 6(2), second sentence, not
  Art. 6(4). Art. 6(4) allocates 0,35 % of the global resources to technical assistance at the
  initiative of the Commission.
* Accompanying measures are not capped "up to 5 %": Art. 26(2)(e) reimburses them at a flat rate
  of 5 % of the purchase costs of point (a) (or of the value of intervention food). The 5 %
  ceiling is that of technical assistance at the initiative of Member States (Art. 27(4)).
* The temporary 100 % co-financing covers two accounting years, 2020-2021 (Art. 20(1a), on
  request and by approved programme amendment) and 2021-2022 (Art. 20(1b), by notification of the
  financial tables), not only 2020-2021. Unlike the CPR (Art. 25a(1b) as amended by STEP), the
  FEAD Regulation has no 100 % rate for the final accounting year (`no_100_final_year`).
* Pre-financing: 11 % of the Fund's overall contribution (Art. 44(1)); for REACT-EU resources an
  extra 11 % of the 2021 allocation (Art. 6a(4) first subparagraph), plus 4 % paid in 2022, or
  34 % for Member States with arrivals from Ukraine above 1 % of their population (Art. 6a(4)
  second subparagraph).
* The other figures of the brief match the text: EUR 3 395 684 880 in 2011 prices (Art. 6(1)),
  85 % (Art. 20(1)), eligibility from 1 December 2013 to 31 December 2023 (Art. 22(2)).

## Checked figures and rules

* Art. 1 and Art. 64: the Fund covers 1 January 2014 to 31 December 2020; entry into force on the
  day of publication (12 March 2014), application from 1 January 2014.
* Art. 2(14): accounting years run from 1 July to 30 June; the final one from 1 July 2023 to
  30 June 2024 (same naming as `CPR2014.ayOf`).
* Art. 6(1) and Annex II: EUR 3 395 684 880 in 2011 prices, seven annual instalments of
  EUR 485 097 840 (`annexII_sum`).
* Art. 6(2) and Annex III: 28 national allocations totalling EUR 3 383 800 000
  (`annexIII_sum`); minimum EUR 3 500 000 for the whole period (`minimum_respected`), reached by
  six Member States (`six_at_minimum`).
* Art. 6(3): indexation at 2 % per year. Art. 6(4) and Art. 27(1): 0,35 % for technical
  assistance at the initiative of the Commission; the gap between Annex II and Annex III,
  EUR 11 884 880, stays within that 0,35 % (`commission_reserve_within`).
* Art. 6a: REACT-EU additional resources (optional, external assigned revenue), programme period
  until 31 December 2022, commitments in 2021 and 2022 decommitted only at closure, extra
  pre-financing (11 %, then 4 % or 34 %), co-financing up to 100 %. Art. 63a: not for the United
  Kingdom.
* Art. 7(1): operational programmes due within six months of entry into force (12 September
  2014). Art. 7(4) last subparagraph: accompanying activities are not compulsory where assistance
  goes solely to children in childcare or comparable facilities.
* Art. 8(2), (3): observations within three months, approval within six months of submission.
  Art. 9(3): amendments approved within four months; Art. 9(4): notified modifications (COVID-19
  and the Ukraine migratory challenges) within one month, effective no earlier than adoption.
* Art. 13(1), (4), (5): annual implementation reports by 30 June of each year 2015 to 2023 (the
  2019 report by 30 September 2020); Commission observations within two months, else deemed
  accepted; final report by 15 February 2026.
* Arts. 17(1), (2) and 18: mid-term evaluation by 31 December 2018, an OP II evaluation before
  31 December 2022, ex post evaluation by 31 December 2024.
* Art. 20: co-financing up to 85 %; 100 % for the accounting years 2020-2021 (Art. 20(1a)) and
  2021-2022 (Art. 20(1b)) under their conditions; Art. 20(3): Commission technical assistance at
  100 %. Art. 21: plus 10 percentage points, at most 100 %, under financial assistance
  (Regulation 407/2010 for euro Member States, 332/2002 for the others, or the ESM); Art. 21(2)
  and Art. 40(2): capped at the maximum Fund contribution.
* Art. 22: eligibility between 1 December 2013 and 31 December 2023; the bar on completed
  operations (Art. 22(3)); amendment start dates (Art. 22(4)) with the COVID-19 (1 February 2020)
  and Ukraine (24 February 2022) derogations; Art. 22(2a): flat-rate actions carried out by the
  final interim payment application (31 July 2025).
* Art. 23(4a), (5): vouchers only exchangeable for assistance; distribution free of charge.
* Art. 25(1)(c) and (3)(d): lump sums and draft budgets only up to EUR 100 000 of public support.
* Art. 26(2): OP I eligible costs, flat rates of 1 % (transport and storage when a public body
  purchases), 5 % (administrative costs) and 5 % (accompanying measures); Art. 26(3): indirect
  costs up to 15 % of direct staff costs; Art. 26(3a): a correction of purchase costs does not
  reduce the 5 % flat rates; Art. 26(4): ineligible costs.
* Arts. 26b and 26c: COVID-19 suspension and cessation after 31 January 2020 and their
  conditions.
* Art. 27(4): Member State technical assistance up to 5 % of the allocation at adoption plus 5 %
  of the REACT-EU resources.
* Art. 30(2): irregularities above EUR 10 000 notified, save the three exceptions; recovery may be
  waived up to EUR 250.
* Art. 31(5): one body may host the audit authority only for an OP II of at most EUR 250 000 000.
* Art. 34(1): non-statistical samples cover at least 5 % of operations and 10 % of expenditure;
  limited audit for an OP I of at most EUR 35 000 000.
* Art. 40(1): interim payments at 90 % of the co-financed amount (`CPR2014.interimPayment`).
* Art. 42(2): beneficiaries paid within 90 days. Art. 44: pre-financing 11 %, reimbursed if no
  payment application within 24 months, cleared at closure.
* Art. 45(2), (5), (6): final interim application by 31 July after the accounting year (31 July
  2025 for the final one), payment within 60 days, 2025 interim payments capped at 1 % of the
  programme's appropriations. Art. 46(1): interruption up to six months, plus three.
* Arts. 48 and 50(1), (7): closure documents of the final accounting year by 15 February 2026;
  examination by 31 May of the following year; additional amount within 30 days of acceptance.
* Art. 51(1): documents available two or three years from 31 December following the accounts.
* Art. 52(2): final balance three months after the acceptance of the final accounts or one month
  after the acceptance of the final report, whichever is later.
* Art. 58(1): at most one audit before the accounts for operations up to EUR 150 000.
* Arts. 59 to 61: n+3 decommitment (REACT-EU at closure), decommitment at closure for missing
  documents, exceptions (legal proceedings, force majeure) and their yearly procedure (31 January,
  30 June, 30 September).

Not modelled: objectives and principles (Arts. 3 to 5), the content of programmes (Art. 7(2) to
(6)), exchange of good practices, monitoring committees and review meetings (Arts. 10 to 12, 14),
evaluation content (Arts. 15, 16), information (Art. 19), forms of support (Art. 24), the
functions of the authorities and Commission (Arts. 28, 29, 32, 33, 35 to 37), payment mechanics
(Arts. 39, 41, 43), suspension of payments (Art. 47), the preparation of the accounts (Art. 49),
financial corrections and repayment (Arts. 53 to 57), delegation and committee (Arts. 62, 63),
Annexes I and IV.

## Assumptions

1. Art. 26(2)(c), (e): "5 % of the costs referred to in point (a); or 5 % of the value of the food
   products disposed of": where a programme uses both purchased food and intervention food, each
   5 % applies to its own base, so the flat-rate base is the sum of the two (`flatBase`).
2. Art. 26(3a) protects only the flat rates of points (c) and (e); the 1 % flat rate of point (b)
   follows the corrected purchase costs (`afterPurchaseCorrection`).
3. Art. 22(4) second and third subparagraphs: the derogating dates never make eligibility start
   later than the amendment rule (the earlier of the two applies).
4. Art. 6(3): the 2 % indexation is compounded each year from 2011 prices and rounded down to the
   cent each year; the Regulation does not state the rounding.
5. Art. 6a(4) second subparagraph: "greater than 1 %" is strict (`100 * arrivals > population`).
6. Art. 51(1): "31 December following the submission of the accounts" is 31 December of the year
   of submission (submissions are due in February or March).
7. Art. 20(1a), (1b): "before the submission" is strict (the approval or notification precedes the
   final interim payment application by at least a day).
8. Art. 30(2): the EUR 10 000 threshold also applies to the cases reported "in all other cases";
   the three exceptions apply whatever the amount.
-/

namespace EuLaw.Programmes.FEAD

open EuLaw.Time
open EuLaw.Regional

/-- Amounts in euro cents: `eur n` is EUR `n` (convention of this module, Art. 6). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 1, 7, 64) -/

/-- Art. 64: published in OJ L 72 of 12 March 2014. -/
def publication : Date := ⟨2014, 3, 12⟩

/-- Art. 64: the Regulation enters into force on the day of its publication. -/
def entryIntoForce : Date := publication

/-- Art. 64: the Regulation applies from 1 January 2014. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 1: last day of the period of the Fund. -/
def periodEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 6a(2): programmes benefitting from REACT-EU resources run until 31 December 2022. -/
def reactPeriodEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 1 and Art. 6a(2): end of the programme period, with or without REACT-EU resources. -/
def programmeEnd (react : Bool) : Date := if react then reactPeriodEnd else periodEnd

/-- Art. 1: a date falls in the period of the Fund (1 January 2014 to 31 December 2020). -/
def inPeriod (d : Date) : Bool :=
  decide (applicationDate.key ≤ d.key) && decide (d.key ≤ periodEnd.key)

/-- Art. 7(1): operational programmes are due within six months of entry into force. -/
def programmeDeadline : Date := entryIntoForce.addMonths 6

/-- Art. 64: the Regulation applies retroactively, from before its entry into force. -/
theorem applies_retroactively : applicationDate < entryIntoForce := by decide

/-- Art. 6a(2): REACT-EU resources extend the programme period by two years. -/
theorem react_extends : (programmeEnd false).key < (programmeEnd true).key := by decide

/-! ## Global resources and allocations (Art. 6, Annexes II and III) -/

/-- Art. 6(1): EUR 3 395 684 880 in 2011 prices for 2014-2020. -/
def globalResources : Nat := eur 3395684880

/-- Annex II: the annual commitment appropriation, EUR 485 097 840 in 2011 prices, the same in
each year 2014 to 2020. -/
def annualInstalment : Nat := eur 485097840

/-- Annex II: the annual breakdown, as (year, amount) pairs. -/
def annexII : List (Nat × Nat) := (List.range 7).map fun i => (2014 + i, annualInstalment)

/-- Art. 6(1) and Annex II: the seven instalments add up to the global resources. -/
theorem annexII_sum : (annexII.map Prod.snd).sum = globalResources := by decide

/-- Annex III: the 28 Member States of 2014, in the order of the Annex. -/
inductive State where
  | belgium | bulgaria | czechRepublic | denmark | germany | estonia | ireland | greece | spain
  | france | croatia | italy | cyprus | latvia | lithuania | luxembourg | hungary | malta
  | netherlands | austria | poland | portugal | romania | slovenia | slovakia | finland | sweden
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Annex III: every Member State listed. -/
def State.all : List State :=
  [.belgium, .bulgaria, .czechRepublic, .denmark, .germany, .estonia, .ireland, .greece, .spain,
   .france, .croatia, .italy, .cyprus, .latvia, .lithuania, .luxembourg, .hungary, .malta,
   .netherlands, .austria, .poland, .portugal, .romania, .slovenia, .slovakia, .finland, .sweden,
   .unitedKingdom]

/-- Annex III: the allocation for 2014-2020 per Member State, in euro, 2011 prices. -/
def allocationEur : State → Nat
  | .belgium => 65500000 | .bulgaria => 93000000 | .czechRepublic => 20700000
  | .denmark => 3500000 | .germany => 70000000 | .estonia => 7100000 | .ireland => 20200000
  | .greece => 249300000 | .spain => 499900000 | .france => 443000000 | .croatia => 32500000
  | .italy => 595000000 | .cyprus => 3500000 | .latvia => 36400000 | .lithuania => 68500000
  | .luxembourg => 3500000 | .hungary => 83300000 | .malta => 3500000
  | .netherlands => 3500000 | .austria => 16000000 | .poland => 420000000
  | .portugal => 157000000 | .romania => 391300000 | .slovenia => 18200000
  | .slovakia => 48900000 | .finland => 20000000 | .sweden => 7000000
  | .unitedKingdom => 3500000

/-- Annex III: the allocation in euro cents. -/
def allocation (s : State) : Nat := eur (allocationEur s)

/-- Annex III: the stated total, EUR 3 383 800 000. -/
def annexIIITotal : Nat := eur 3383800000

/-- Annex III: the national allocations add up to the stated total. -/
theorem annexIII_sum : (State.all.map allocation).sum = annexIIITotal := by decide

/-- Art. 6(2) second sentence: the minimum for each Member State is EUR 3 500 000 for the whole
period. -/
def minimumAllocation : Nat := eur 3500000

/-- Art. 6(2): every allocation of Annex III respects the minimum. -/
theorem minimum_respected : State.all.all (fun s => decide (minimumAllocation ≤ allocation s)) =
    true := by decide

/-- Art. 6(2): six Member States receive exactly the minimum (Denmark, Cyprus, Luxembourg, Malta,
the Netherlands and the United Kingdom). -/
theorem six_at_minimum :
    (State.all.filter (fun s => allocation s == minimumAllocation)).length = 6 := by decide

/-- Art. 6(4) and Art. 27(1): technical assistance at the initiative of the Commission, 0,35 % of
an amount (rounded down). -/
def commissionTACeiling (amount : Nat) : Nat := amount * 35 / 10000

/-- Art. 6(4): the part of the global resources not allocated in Annex III is EUR 11 884 880,
within 0,35 % of the global resources (which is EUR 11 884 897,08). -/
theorem commission_reserve_within :
    globalResources - annexIIITotal = eur 11884880 ∧
    globalResources - annexIIITotal ≤ commissionTACeiling globalResources := by decide

/-- Art. 6(3): an amount in 2011 prices indexed at 2 % per year over `n` years, rounded down to
the cent each year (Assumption 4). -/
def indexed (amount : Nat) : Nat → Nat
  | 0 => amount
  | n + 1 => indexed amount n * 102 / 100

/-- Art. 6(3): the annual instalment of year `y` in current prices (indexed from 2011). -/
def instalmentCurrent (y : Nat) : Nat := indexed annualInstalment (y - 2011)

/-- Art. 6(3): indexation never lowers an amount from one year to the next. -/
theorem indexed_step (a n : Nat) : indexed a n ≤ indexed a (n + 1) := by
  show indexed a n ≤ indexed a n * 102 / 100
  exact (Nat.le_div_iff_mul_le (by decide)).2 (by omega)

/-- Art. 6(3): indexation is monotone in the number of years. -/
theorem indexed_mono (a : Nat) {m n : Nat} (h : m ≤ n) : indexed a m ≤ indexed a n := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (indexed_step a _)

/-! ## REACT-EU additional resources (Arts. 6a, 63a) -/

/-- Art. 63a: Art. 6a does not apply to or in the United Kingdom. -/
def reactAvailable (s : State) : Bool := s != .unitedKingdom

/-- Art. 6a(3) first subparagraph: REACT-EU budget commitments are made in 2021 and 2022. -/
def reactCommitmentYear (y : Nat) : Bool := y == 2021 || y == 2022

/-- Art. 6a(4) first subparagraph: extra pre-financing of 11 % of the REACT-EU resources
allocated for 2021. -/
def reactPrefinancing (alloc2021 : Nat) : Nat := alloc2021 * 11 / 100

/-- Art. 6a(4) second subparagraph: arrivals of persons from Ukraine between 24 February and
23 March 2022 greater than 1 % of the national population (Assumption 5). -/
def ukraineAffected (arrivals population : Nat) : Bool := decide (population < 100 * arrivals)

/-- Art. 6a(4) second subparagraph: the rate of the additional initial pre-financing paid in
2022, 4 %, or 34 % for affected Member States. -/
def reactExtraRate (arrivals population : Nat) : Nat :=
  if ukraineAffected arrivals population then 34 else 4

/-- Art. 6a(4) second subparagraph: the additional initial pre-financing paid in 2022. -/
def reactExtraPrefinancing (alloc2021 arrivals population : Nat) : Nat :=
  alloc2021 * reactExtraRate arrivals population / 100

/-- Art. 6a(4): REACT-EU initial pre-financing never exceeds 45 % of the 2021 allocation. -/
theorem react_prefinancing_le (a arr pop : Nat) :
    reactPrefinancing a + reactExtraPrefinancing a arr pop ≤ a * 45 / 100 := by
  unfold reactPrefinancing reactExtraPrefinancing reactExtraRate
  split
  · have h := CPR2014.div_add_div_le (a * 11) (a * 34) 100
    rw [show a * 11 + a * 34 = a * 45 by omega] at h
    exact h
  · have h := CPR2014.div_add_div_le (a * 11) (a * 4) 100
    rw [show a * 11 + a * 4 = a * 15 by omega] at h
    exact Nat.le_trans h (Nat.div_le_div_right (by omega))

/-- Art. 6a(4) second subparagraph: the Ukraine rate is never lower. -/
theorem reactExtraRate_ge (arr pop : Nat) : 4 ≤ reactExtraRate arr pop := by
  unfold reactExtraRate; split <;> omega

/-! ## Co-financing (Arts. 6a(5), 20, 21, 40) -/

/-- Art. 20(1): the co-financing rate of an operational programme is up to 85 %; Art. 6a(5): up
to 100 % for REACT-EU resources. -/
def maxRate (react : Bool) : Nat := if react then 100 else 85

/-- Art. 20(3): technical assistance of the Commission may be financed at 100 %. -/
def commissionTARate : Nat := 100

/-- Art. 20(1a), (1b): a 100 % rate may apply to expenditure declared for the accounting years
2020-2021 and 2021-2022 (named by their end year, as `CPR2014.ayOf`). -/
def temporary100 (ay : Nat) : Bool := ay == 2021 || ay == 2022

/-- Art. 20(1a) and (1b): how the 100 % rate is obtained. -/
inductive Route100 where
  /-- Art. 20(1a): request and programme amendment under Art. 9, approved by the Commission. -/
  | approvedAmendment
  /-- Art. 20(1b): notification of the revised financial tables, no Commission decision. -/
  | notification
  deriving DecidableEq, Repr

/-- Art. 20(1a), (1b): the route for each accounting year with a temporary 100 % rate. -/
def route100 (ay : Nat) : Option Route100 :=
  if ay = 2021 then some .approvedAmendment else if ay = 2022 then some .notification else none

/-- Art. 20(1a), (1b): a 100 % request, with the date of the Commission approval (1a) or of the
notification (1b), and the date of the final interim payment application of the year. -/
structure Request100 where
  /-- The accounting year (by end year). -/
  ay : Nat
  /-- Date of the approval (Art. 20(1a)) or notification (Art. 20(1b)). -/
  actedOn : Date
  /-- Date of submission of the final interim payment application of that year (Art. 45(2)). -/
  finalInterimSubmitted : Date

/-- Art. 20(1a) second subparagraph and Art. 20(1b) second subparagraph: the 100 % rate applies
only if the approval or notification comes before the final interim payment application
(Assumption 7). -/
def rate100Applies (r : Request100) : Bool :=
  temporary100 r.ay && decide (r.actedOn.key < r.finalInterimSubmitted.key)

/-- Art. 21(1)(a) to (c): the kinds of financial assistance that trigger the top-up. -/
inductive Assistance where
  /-- Art. 21(1)(a): Union assistance under Regulation (EU) No 407/2010. -/
  | efsm
  /-- Art. 21(1)(b): medium-term assistance under Regulation (EC) No 332/2002. -/
  | balanceOfPayments
  /-- Art. 21(1)(c): assistance under the Treaty establishing the ESM. -/
  | esm
  deriving DecidableEq, Repr

/-- Art. 21(1)(a) to (c): point (a) only for euro Member States, point (b) only for the others,
point (c) for all. -/
def art21Condition (euro : Bool) : Assistance → Bool
  | .efsm => euro
  | .balanceOfPayments => !euro
  | .esm => true

/-- Arts. 20 and 21: the rate applied to declared expenditure: 100 % in a temporary year where it
applies, otherwise the programme rate raised by 10 percentage points under Art. 21, at most
100 %. -/
def applicableRate (ay programmeRate : Nat) (use100 art21 : Bool) : Nat :=
  if temporary100 ay && use100 then 100 else min 100 (programmeRate + if art21 then 10 else 0)

/-- Art. 21(1): the increased rate never exceeds 100 %. -/
theorem applicableRate_le (ay r : Nat) (u t : Bool) : applicableRate ay r u t ≤ 100 := by
  unfold applicableRate; split <;> omega

/-- Arts. 20 and 21: a higher programme rate never lowers the applicable rate. -/
theorem applicableRate_mono (ay : Nat) {r s : Nat} (h : r ≤ s) (u t : Bool) :
    applicableRate ay r u t ≤ applicableRate ay s u t := by
  unfold applicableRate; split <;> omega

/-- Counterexample to "FEAD follows the CPR": the CPR has a 100 % rate for the final accounting
year 2023-2024 (CPR Art. 25a(1b)), FEAD does not. -/
theorem no_100_final_year :
    CPR2014.temporary100 2024 = true ∧ temporary100 2024 = false := ⟨rfl, rfl⟩

/-- Art. 20(1a), (1b): the FEAD 100 % years are CPR 100 % years. -/
theorem temporary100_sub_cpr (ay : Nat) (h : temporary100 ay = true) :
    CPR2014.temporary100 ay = true := by
  unfold temporary100 at h; unfold CPR2014.temporary100
  simp only [Bool.or_eq_true, beq_iff_eq] at h ⊢
  omega

/-- Art. 40(1): interim payments are 90 % of the amount obtained by applying the co-financing
rate to the eligible public expenditure (same formula as `CPR2014.interimPayment`). -/
def interimPayment (expenditure rate : Nat) : Nat := CPR2014.interimPayment expenditure rate

/-- Art. 40(1): the interim payment never exceeds the co-financed amount. -/
theorem interim_le (e r : Nat) : interimPayment e r ≤ CPR2014.atRate e r :=
  CPR2014.interim_le e r

/-- Art. 21(2) and Art. 40(2): payments never exceed the maximum contribution of the Fund fixed in
the decision approving the programme. -/
def capped (due maxContribution : Nat) : Nat := min due maxContribution

/-! ## Eligibility (Arts. 22, 23, 25, 26, 26b, 26c) -/

/-- Art. 22(2): first day of eligibility, 1 December 2013. -/
def eligibilityStart : Date := ⟨2013, 12, 1⟩

/-- Art. 22(2): last day of eligibility, 31 December 2023. -/
def eligibilityEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 22(4) second subparagraph: COVID-19 crisis response operations, from 1 February 2020. -/
def covidStart : Date := ⟨2020, 2, 1⟩

/-- Art. 22(4) third subparagraph: operations for migratory challenges caused by the Russian
aggression, from 24 February 2022. -/
def ukraineStart : Date := ⟨2022, 2, 24⟩

/-- Art. 22(4): kinds of operation with their own starting date after a programme amendment. -/
inductive OpKind where
  /-- Art. 22(4) first subparagraph. -/
  | ordinary
  /-- Art. 22(4) second subparagraph. -/
  | covidResponse
  /-- Art. 22(4) third subparagraph. -/
  | ukraineMigration
  deriving DecidableEq, Repr

/-- Art. 22(2), (4): first day of eligibility of expenditure; `amendment` is the date the request
for the amendment that made it eligible was submitted, if any (Assumption 3). -/
def eligibleFrom (k : OpKind) : Option Date → Date
  | none => eligibilityStart
  | some a =>
    match k with
    | .ordinary => a
    | .covidResponse => CPR2014.earlier a covidStart
    | .ukraineMigration => CPR2014.earlier a ukraineStart

/-- Art. 22(2): expenditure paid on `paid` is eligible. -/
def eligible (k : OpKind) (amendment : Option Date) (paid : Date) : Bool :=
  decide ((eligibleFrom k amendment).key ≤ paid.key) && decide (paid.key ≤ eligibilityEnd.key)

/-- Art. 22(2): nothing paid after 31 December 2023 is eligible. -/
theorem not_eligible_after_end (k : OpKind) (a : Option Date) (p : Date)
    (h : eligibilityEnd.key < p.key) : eligible k a p = false := by
  unfold eligible
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-- Art. 22(4): the crisis derogations never start eligibility later than the ordinary rule. -/
theorem covid_no_later (a : Option Date) :
    (eligibleFrom .covidResponse a).key ≤ (eligibleFrom .ordinary a).key := by
  cases a with
  | none => exact Nat.le_refl _
  | some a => exact CPR2014.earlier_le_left a covidStart

/-- Art. 22(2): FEAD eligibility starts one month before the CPR's (1 January 2014, CPR
Art. 65(2)) and before the Regulation entered into force. -/
theorem starts_before_cpr :
    eligibilityStart.key < CPR2014.periodStart.key ∧ eligibilityStart < entryIntoForce := by
  decide

/-- Art. 22(2): the end of eligibility is the same as under the CPR. -/
theorem same_end_as_cpr : eligibilityEnd = CPR2014.eligibilityEnd := rfl

/-- Art. 22(3): an operation physically completed or fully implemented before the application
cannot be selected. -/
def maySelect (completedBeforeApplication : Bool) : Bool := !completedBeforeApplication

/-- Art. 22(2a) with Art. 45(6): actions reimbursed at flat rates under Art. 26(2)(b) to (e) must
be carried out by the final interim payment application for the final accounting year
(31 July 2025). -/
def flatRateActionsDeadline : Date := CPR2014.finalInterimDeadline CPR2014.finalAY

/-- Art. 22(2a): the deadline is 31 July 2025, as for the Funds of the CPR (STEP). -/
theorem flatRateActionsDeadline_eq :
    flatRateActionsDeadline = ⟨2025, 7, 31⟩ ∧
    flatRateActionsDeadline = Funds2014.finalInterimApplication := ⟨rfl, rfl⟩

/-- Art. 23(4a), (5): assistance is distributed free of charge, directly or through vouchers or
cards exchangeable only against food or basic material assistance. -/
def distributionAllowed (chargeToRecipient : Nat) (viaVoucher exchangeableOnlyForAssistance : Bool) :
    Bool :=
  chargeToRecipient == 0 && (!viaVoucher || exchangeableOnlyForAssistance)

/-- Art. 25(1)(c) and (3)(d): ceiling of public support for lump sums and draft-budget
amounts, EUR 100 000. -/
def lumpSumCeiling : Nat := eur 100000

/-- Art. 25(1)(c): a lump sum is allowed only up to EUR 100 000 of public support. -/
def lumpSumAllowed (publicSupport : Nat) : Bool := decide (publicSupport ≤ lumpSumCeiling)

/-- Art. 26(2): costs of an OP I operation. -/
structure OpICosts where
  /-- Art. 26(2)(a): purchase of food, basic material assistance and protective equipment. -/
  purchase : Nat
  /-- Art. 26(2)(c), (e): value of intervention food disposed of under Art. 16 of Reg. 1308/2013. -/
  interventionValue : Nat
  /-- Art. 26(2)(b): a public body purchases and provides to partner organisations. -/
  publicPurchase : Bool
  /-- Art. 26(2)(b): actual transport and storage costs, in duly justified cases. -/
  actualTransport : Option Nat
  /-- Art. 26(2)(d): food donation costs of partner organisations. -/
  donations : Nat
  /-- Art. 26(2)(e): accompanying measures undertaken and declared by the partner organisations. -/
  accompanying : Bool

/-- Art. 26(2)(c), (e): base of the 5 % flat rates (Assumption 1). -/
def flatBase (c : OpICosts) : Nat := c.purchase + c.interventionValue

/-- Art. 26(2)(b): transport and storage, at 1 % of the purchase costs or actual costs, only where
a public body purchases. -/
def transportStorage (c : OpICosts) : Nat :=
  if c.publicPurchase then
    match c.actualTransport with
    | some x => x
    | none => c.purchase / 100
  else 0

/-- Art. 26(2)(c): administrative, preparation, transport and storage costs of the partner
organisations at a flat rate of 5 %. -/
def adminFlat (c : OpICosts) : Nat := flatBase c * 5 / 100

/-- Art. 26(2)(e): accompanying measures at a flat rate of 5 %. -/
def accompanyingFlat (c : OpICosts) : Nat := if c.accompanying then flatBase c * 5 / 100 else 0

/-- Art. 26(2): the eligible costs of an OP I operation. -/
def opIEligible (c : OpICosts) : Nat :=
  c.purchase + transportStorage c + adminFlat c + c.donations + accompanyingFlat c

/-- Art. 26(2)(c), (e): the two 5 % flat rates together never exceed 10 % of their base. -/
theorem flat_rates_le (c : OpICosts) :
    100 * (adminFlat c + accompanyingFlat c) ≤ 10 * flatBase c := by
  have h := Nat.div_mul_le_self (flatBase c * 5) 100
  unfold adminFlat accompanyingFlat
  split <;> omega

/-- Art. 26(3a): the eligible costs after a reduction `cut` of the purchase costs for
non-compliance by the purchasing body: the 5 % flat rates keep their original base
(Assumption 2). -/
def afterPurchaseCorrection (c : OpICosts) (cut : Nat) : Nat :=
  let c' := { c with purchase := c.purchase - cut }
  c'.purchase + transportStorage c' + adminFlat c + c.donations + accompanyingFlat c

/-- Helper for Art. 26(3a): reducing the purchase costs never raises transport and storage. -/
theorem transportStorage_cut (c : OpICosts) (cut : Nat) :
    transportStorage { c with purchase := c.purchase - cut } ≤ transportStorage c := by
  unfold transportStorage
  cases c.publicPurchase <;> cases c.actualTransport <;> simp
  exact Nat.div_le_div_right (by omega)

/-- Art. 26(3a): a correction of the purchase costs never raises the eligible costs and leaves
the flat rates of points (c) and (e) untouched. -/
theorem afterPurchaseCorrection_le (c : OpICosts) (cut : Nat) :
    afterPurchaseCorrection c cut ≤ opIEligible c := by
  have h := transportStorage_cut c cut
  unfold afterPurchaseCorrection opIEligible
  simp only at h ⊢
  omega

/-- Art. 26(3): indirect costs of technical assistance at a flat rate of up to 15 % of eligible
direct staff costs. -/
def indirectCostsAllowed (indirect directStaff : Nat) : Bool :=
  decide (100 * indirect ≤ 15 * directStaff)

/-- Art. 26(4): cost items. -/
inductive CostItem where
  /-- Art. 26(4)(a). -/
  | interestOnDebt
  /-- Art. 26(4)(b). -/
  | infrastructure
  /-- Art. 26(4)(c). -/
  | secondHandGoods
  /-- Art. 26(4)(d): VAT, recoverable or not under national legislation. -/
  | vat (recoverable : Bool)
  /-- Any other cost (eligibility under national rules, Art. 26(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 26(4): the excluded costs; VAT only where non-recoverable. -/
def costItemEligible : CostItem → Bool
  | .interestOnDebt | .infrastructure | .secondHandGoods => false
  | .vat r => !r
  | .other => true

/-- Arts. 26b(1)(a) and 26c(1)(a): the suspension or cessation must come after 31 January 2020. -/
def covidCutoff : Date := ⟨2020, 1, 31⟩

/-- Art. 26b(1): an OP II or technical assistance operation suspended because of COVID-19. -/
structure Suspension where
  /-- Art. 26b(1)(a). -/
  suspendedOn : Date
  /-- Art. 26b(1)(b). -/
  dueToCovid : Bool
  /-- Art. 26b(1)(c). -/
  incurredAndPaid : Bool
  /-- Art. 26b(1)(d): genuine, unrecoverable cost. -/
  genuineCost : Bool
  /-- Art. 26b(1)(e): limited to the suspension period. -/
  withinSuspension : Bool

/-- Art. 26b(1): expenditure during the suspension may be eligible if all five conditions hold. -/
def suspensionEligible (s : Suspension) : Bool :=
  decide (covidCutoff.key < s.suspendedOn.key) && s.dueToCovid && s.incurredAndPaid &&
    s.genuineCost && s.withinSuspension

/-- Art. 26c(1): expenditure of an operation not fully implemented because of COVID-19. -/
def cessationEligible (ceasedOn : Date) (dueToCovid priorIncurredAndPaid : Bool) : Bool :=
  decide (covidCutoff.key < ceasedOn.key) && dueToCovid && priorIncurredAndPaid

/-- Art. 26b(1)(a): no suspension on or before 31 January 2020 qualifies. -/
theorem suspension_needs_cutoff (s : Suspension) (h : s.suspendedOn.key ≤ covidCutoff.key) :
    suspensionEligible s = false := by
  unfold suspensionEligible
  have : ¬ (covidCutoff.key < s.suspendedOn.key) := by omega
  simp [this]

/-! ## Technical assistance (Art. 27) -/

/-- Art. 27(4): technical assistance at the initiative of Member States, up to 5 % of the Fund
allocation at adoption plus 5 % of the REACT-EU resources of Art. 6a(1). -/
def msTACeiling (allocationAtAdoption reactResources : Nat) : Nat :=
  allocationAtAdoption * 5 / 100 + reactResources * 5 / 100

/-- Art. 27(4): REACT-EU resources only raise the ceiling. -/
theorem msTACeiling_mono (a : Nat) {r s : Nat} (h : r ≤ s) : msTACeiling a r ≤ msTACeiling a s := by
  unfold msTACeiling
  have := Nat.div_le_div_right (c := 100) (Nat.mul_le_mul_right 5 h)
  omega

/-- Art. 7(4) last subparagraph: accompanying activities are compulsory for partner
organisations delivering assistance, except where it goes solely to the most deprived children in
childcare or comparable facilities. -/
def accompanyingRequired (solelyChildrenInChildcare : Bool) : Bool := !solelyChildrenInChildcare

/-! ## Programmes, reports and evaluations (Arts. 8, 9, 13, 17, 18) -/

/-- Art. 8(2): the Commission may make observations within three months of submission. -/
def observationsDue (submitted : Date) : Date := submitted.addMonths 3

/-- Art. 8(3): the Commission approves a programme within six months of submission. -/
def approvalDue (submitted : Date) : Date := submitted.addMonths 6

/-- Art. 9(3): an amendment is approved within four months of submission. -/
def amendmentApprovalDue (submitted : Date) : Date := submitted.addMonths 4

/-- Art. 9(4): modifications exempt from approval are notified within one month of the
decision. -/
def modificationNoticeDue (decision : Date) : Date := decision.addMonths 1

/-- Art. 9(4) second subparagraph: the entry into force of a modification is not earlier than its
adoption. -/
def modificationDateValid (adopted effective : Date) : Bool := decide (adopted.key ≤ effective.key)

/-- Helper for Arts. 8 and 9: adding more months gives a strictly later date (by key). -/
theorem addMonths_key_lt (d : Date) {k l : Nat} (h : k < l) :
    (d.addMonths k).key < (d.addMonths l).key := by
  have hk := daysInMonth_le ((d.year * 12 + (d.month - 1) + k) / 12)
    ((d.year * 12 + (d.month - 1) + k) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Arts. 8 and 9: observations come before approval, amendments are approved sooner than
programmes. -/
theorem procedure_order (d : Date) :
    (observationsDue d).key < (approvalDue d).key ∧
    (amendmentApprovalDue d).key < (approvalDue d).key :=
  ⟨addMonths_key_lt d (by decide), addMonths_key_lt d (by decide)⟩

/-- Art. 13(1): the annual implementation report on financial year `y` (submitted from 2015 to
2023), due 30 June of the next year; the 2019 report by 30 September 2020. -/
def annualReportDue (y : Nat) : Option Date :=
  if 2014 ≤ y ∧ y ≤ 2022 then
    some (if y = 2019 then ⟨2020, 9, 30⟩ else ⟨y + 1, 6, 30⟩)
  else none

/-- Art. 13(4): the Commission informs the Member State of its observations within two months of
receipt; otherwise the report is deemed accepted. -/
def reportDeemedAccepted (received asOf : Date) (observationsSent : Option Date) : Bool :=
  match observationsSent with
  | some o => decide ((received.addMonths 2).key < o.key) &&
      decide ((received.addMonths 2).key < asOf.key)
  | none => decide ((received.addMonths 2).key < asOf.key)

/-- Art. 13(5) and Art. 48 second paragraph: final report and closure documents of the final
accounting year by 15 February 2026. -/
def closureDocumentsDue : Date := ⟨2026, 2, 15⟩

/-- Art. 13(5) and Art. 48: the same date as for the Funds of the CPR after STEP. -/
theorem closure_same_as_cpr :
    closureDocumentsDue = Funds2014.closureDocumentsExtended ∧
    closureDocumentsDue = CPR2014.docsDeadline CPR2014.finalAY false := ⟨rfl, rfl⟩

/-- Art. 17(1): the Commission's mid-term evaluation by 31 December 2018. -/
def midTermEvaluationDue : Date := ⟨2018, 12, 31⟩

/-- Art. 17(2): at least one OP II evaluation before 31 December 2022. -/
def opIIEvaluationBefore : Date := ⟨2022, 12, 31⟩

/-- Art. 18: ex post evaluation completed by 31 December 2024. -/
def expostEvaluationDue : Date := ⟨2024, 12, 31⟩

/-! ## Controls (Arts. 30, 31, 34, 51, 58) -/

/-- Art. 30(2) second subparagraph: irregularities that need not be notified. -/
inductive IrregularityCase where
  /-- Art. 30(2)(a): failure to execute solely owing to the beneficiary's bankruptcy. -/
  | bankruptcyOnly
  /-- Art. 30(2)(b): disclosed voluntarily by the beneficiary before detection. -/
  | voluntaryDisclosure
  /-- Art. 30(2)(c): detected and corrected before inclusion in a statement of expenditure. -/
  | correctedBeforeDeclaration
  /-- Any other case, in particular preceding a bankruptcy or suspected fraud. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 30(2): irregularities exceeding EUR 10 000 of Fund contribution are notified, save the
three exceptions (Assumption 8). -/
def mustNotify (contribution : Nat) (k : IrregularityCase) : Bool :=
  decide (eur 10000 < contribution) && k == .other

/-- Art. 30(2) fourth subparagraph: recovery may be waived up to EUR 250 per operation and
accounting year, interest excluded. -/
def mayWaiveRecovery (amount : Nat) : Bool := decide (amount ≤ eur 250)

/-- Art. 31(5): the audit authority may be part of the same body as the managing authority only
for an OP II of at most EUR 250 000 000 of Fund support. -/
def auditAuthorityMayShareBody (opII : Bool) (support : Nat) : Bool :=
  opII && decide (support ≤ eur 250000000)

/-- Art. 34(1) fifth subparagraph: a non-statistical sample covers at least 5 % of operations and
10 % of expenditure declared in the accounting year. -/
def nonStatisticalSampleOk (opsSampled opsTotal expSampled expTotal : Nat) : Bool :=
  decide (5 * opsTotal ≤ 100 * opsSampled) && decide (10 * expTotal ≤ 100 * expSampled)

/-- Art. 34(1) sixth subparagraph: an OP I of at most EUR 35 000 000 may be audited by an annual
system audit only. -/
def limitedAuditAllowed (opI : Bool) (support : Nat) : Bool :=
  opI && decide (support ≤ eur 35000000)

/-- Art. 51(1): supporting documents remain available until 31 December of the year of
submission of the accounts plus three years (operations under EUR 1 000 000) or two years
(other operations, or by choice of the managing authority) (Assumption 6). -/
def documentsAvailableUntil (accountsSubmitted : Date) (totalEligible : Nat)
    (twoYearRule : Bool) : Date :=
  let years := if totalEligible < eur 1000000 && !twoYearRule then 3 else 2
  ⟨accountsSubmitted.year + years, 12, 31⟩

/-- Art. 58(1): the audit limit of an operation before the accounts of its completion year. -/
inductive AuditLimit where
  /-- Operations up to EUR 150 000: one audit in total. -/
  | onceOverall
  /-- Other operations: one audit per accounting year. -/
  | oncePerYear
  deriving DecidableEq, Repr

/-- Art. 58(1): operations up to EUR 150 000 get at most one audit overall. -/
def auditLimit (totalEligible : Nat) : AuditLimit :=
  if totalEligible ≤ eur 150000 then .onceOverall else .oncePerYear

/-! ## Payments (Arts. 42, 44 to 46, 50, 52) -/

/-- Art. 42(2): the beneficiary is paid within 90 days of the payment claim. -/
def beneficiaryPaymentDue (claim : Date) : Date := CPR2014.beneficiaryPaymentDue claim

/-- Art. 44(1): pre-financing of 11 % of the Fund's overall contribution to the programme. -/
def prefinancing (contribution : Nat) : Nat := contribution * 11 / 100

/-- Art. 44(3): the pre-financing is reimbursed if no payment application is sent within
24 months of the first pre-financing payment; `firstApplication` is the date of the first
application, if any, and `asOf` the date of assessment. -/
def prefinancingReimbursable (firstPaid asOf : Date) (firstApplication : Option Date) : Bool :=
  let deadline := firstPaid.addMonths 24
  match firstApplication with
  | some a => decide (deadline.key < a.key)
  | none => decide (deadline.key < asOf.key)

/-- Art. 45(2), (6): the final interim payment application of accounting year `y` is due by
31 July after its end; 31 July 2025 for the final accounting year. -/
def finalInterimDeadline (y : Nat) : Date := CPR2014.finalInterimDeadline y

/-- Art. 45(5): the Commission pays an interim payment within 60 days of registration. -/
def interimPaymentDue (registered : Date) : Date := CPR2014.interimPaymentDue registered

/-- Art. 45(6) second subparagraph: interim payments in 2025 are capped at 1 % of the total
financial appropriations of the programme; the excess clears pre-financing at closure. Unlike
CPR Art. 135(6), no exception is made for REACT-EU resources. -/
def paid2025 (due alreadyPaid appropriations : Nat) : Nat :=
  CPR2014.paid2025 due alreadyPaid appropriations

/-- Art. 45(6): payments in 2025 stay within the 1 % cap. -/
theorem paid2025_within_cap (d p a : Nat) (hp : p ≤ CPR2014.cap2025 a) :
    p + paid2025 d p a ≤ CPR2014.cap2025 a := CPR2014.paid2025_within_cap d p a hp

/-- Art. 46(1): the payment deadline is interrupted for at most six months, plus three if the
Member State agrees. -/
def interruptionMaxEnd (start : Date) (msAgrees : Bool) : Date :=
  CPR2014.interruptionMaxEnd start msAgrees

/-- Art. 50(1): the Commission examines the accounts of accounting year `y` by 31 May of the next
year. -/
def examinationDeadline (y : Nat) : Date := CPR2014.acceptanceDeadline y

/-- Art. 50(7): any additional amount is paid within 30 days of the acceptance of the accounts. -/
def additionalAmountDue (accepted : Date) : Date := CPR2014.clearanceDue accepted

/-- Art. 52(2): the final balance is paid within three months of the acceptance of the accounts of
the final accounting year or one month of the acceptance of the final report, whichever is
later. -/
def finalBalanceDue (accountsAccepted reportAccepted : Date) : Date :=
  CPR2014.finalBalanceDue accountsAccepted reportAccepted

/-- Art. 52(2): the final balance is never due before either trigger. -/
theorem finalBalanceDue_after (a r : Date) :
    (a.addMonths 3).key ≤ (finalBalanceDue a r).key ∧
    (r.addMonths 1).key ≤ (finalBalanceDue a r).key := CPR2014.finalBalanceDue_after a r

/-! ## Decommitment (Arts. 6a(3), 59 to 61) -/

/-- Art. 59(1): commitments of year `c` not used by 31 December of the third following year are
decommitted; Art. 6a(3) second subparagraph: REACT-EU commitments (2021, 2022) only at
closure (`none`). -/
def decommitDeadline (c : Nat) : Option Date := if c ≤ 2020 then some ⟨c + 3, 12, 31⟩ else none

/-- Art. 59(1): the FEAD n+3 rule coincides with the CPR's (CPR Art. 136(1)). -/
theorem decommit_as_cpr (c : Nat) : decommitDeadline c = CPR2014.decommitDeadline c := rfl

/-- Art. 59(1): the last n+3 deadline (2020 commitments) is the end of eligibility. -/
theorem last_n3_end : decommitDeadline 2020 = some eligibilityEnd := rfl

/-- Arts. 59(1) and 60(1): the amount decommitted, given the commitments, the amounts covered by
pre-financing, interim payments and payment applications, and the excepted amounts. -/
def decommitted (committed covered excepted : Nat) : Nat :=
  CPR2014.decommitted committed covered excepted

/-- Art. 60(1): exceptions only reduce the decommitment. -/
theorem decommitted_exceptions (c v : Nat) {e f : Nat} (h : e ≤ f) :
    decommitted c v f ≤ decommitted c v e := by
  unfold decommitted CPR2014.decommitted; omega

/-- Art. 59(2): commitments still open on 31 December 2023 are decommitted if a closure
document of Art. 52(1) is late. -/
def closureDecommitment (openOn2023 : Nat) (docsOnTime : Bool) : Nat :=
  CPR2014.closureDecommitment openOn2023 docsOnTime

/-- Art. 60(1) third subparagraph: the reduction may be requested once for up to a year,
otherwise once per year of suspension or force majeure. -/
def exceptionRequests (years : Nat) : Nat := CPR2014.exceptionRequests years

/-- Art. 60(2) and Art. 61: the yearly decommitment procedure for amounts to be declared by the
end of year `y`: exceptions notified by 31 January, revised financing plan by 30 June,
Commission amendment by 30 September of year `y + 1`. -/
def decommitProcedure (y : Nat) : Date × Date × Date :=
  (⟨y + 1, 1, 31⟩, ⟨y + 1, 6, 30⟩, ⟨y + 1, 9, 30⟩)

/-- Arts. 60(2) and 61: the three steps are in order. -/
theorem decommitProcedure_order (y : Nat) :
    (decommitProcedure y).1.key < (decommitProcedure y).2.1.key ∧
    (decommitProcedure y).2.1.key < (decommitProcedure y).2.2.key := by
  simp only [decommitProcedure, Date.key]; omega

end EuLaw.Programmes.FEAD
