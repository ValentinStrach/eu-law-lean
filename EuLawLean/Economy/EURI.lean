import EuLawLean.Budget.MFF
import EuLawLean.Economy.Assistance
import EuLawLean.Agriculture.RuralDevelopment
import EuLawLean.Institutions.OfficialJournal

/-!
# European Union Recovery Instrument (NextGenerationEU): Council Regulation (EU) 2020/2094

Council Regulation (EU) 2020/2094 of 14 December 2020 establishing a European Union Recovery
Instrument to support the recovery in the aftermath of the COVID-19 crisis, OJ L 433I,
22.12.2020, p. 23, ELI <http://data.europa.eu/eli/reg/2020/2094/oj>. Legal basis: Art. 122 TFEU.

Version used: the original text 32020R2094, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the original text is the text in force. Pending
proposals were not checked against their text; none is modelled.

The act is not spent on 11 December 2026: payments under Art. 3(9) may still be made until
31 December 2026, and after that date for technical and administrative assistance and for the
exceptional payments needed to honour obligations towards third parties.

## Units

Amounts of Arts. 2 and 3 are in EUR million at 2018 prices, the unit of the text. Conversions to
current prices (Art. 2(1) second subparagraph) are in euro cents, computed with the 2 % deflator
of `EuLaw.Budget.MFF.revalue` (Regulation 2020/2093, Art. 4(2)) and rounded down. Percentages
are checked without division (`100 * part ≥ 60 * whole`).

## Checked figures and rules

* Art. 1(1), (2): the Instrument supports the recovery after the COVID-19 crisis; the support
  finances "in particular" the seven kinds of measures of points (a) to (g), to tackle the
  adverse economic consequences of the crisis or the immediate funding needs to avoid its
  re-emergence. Art. 1(3): carried out under specific Union programmes, including technical and
  administrative assistance.
* Art. 2(1): up to EUR 750 000 million in 2018 prices, on the basis of the empowerment of Art. 5
  of the Own Resources Decision; for implementation, a fixed deflator of 2 % per year; for
  commitment appropriations it applies to the annual instalments.
* Art. 2(2)(a): up to EUR 384 400 million of non-repayable support and repayable support through
  financial instruments: (i) EUR 47 500 million for the 2014-2020 structural and cohesion
  programmes reinforced until 2022; (ii) EUR 312 500 million for the recovery and resilience
  programme; (iii) EUR 1 900 million for civil protection; (iv) EUR 5 000 million for research
  and innovation; (v) EUR 10 000 million for the transition to a climate-neutral economy;
  (vi) EUR 7 500 million for rural development. The six amounts add up to EUR 384 400 million.
* Art. 2(2)(b): up to EUR 360 000 million of loans to Member States for the recovery and
  resilience programme; Art. 2(2)(c): up to EUR 5 600 million of provisioning for budgetary
  guarantees for internal-policy investment programmes. The three strands add up to
  EUR 750 000 million.
* Art. 3(1): the amounts of points (a) and (c) are external assigned revenue under Art. 21(5) of
  the Financial Regulation (EUR 390 000 million together); Art. 3(2): the EUR 360 000 million are
  used for loans.
* Art. 3(3): commitment appropriations for points (a) and (c) available automatically from the
  entry into force of the Own Resources Decision.
* Art. 3(4): legal commitments for point (a) and, where appropriate, point (c) by
  31 December 2023; at least 60 % of the amount of point (a) by 31 December 2022.
* Art. 3(5): loan decisions by 31 December 2023.
* Art. 3(6): guarantees up to the amount corresponding to the provisioning at the provisioning
  rate of the basic act; only for operations approved by the counterparts by 31 December 2023;
  the guarantee agreements require 60 % of the guarantees to be approved by 31 December 2022;
  non-repayable support from the provisioning committed by 31 December 2023.
* Art. 3(7): paragraphs 4 to 6 do not apply to technical and administrative assistance;
  Art. 3(8): its costs are financed from the Union budget.
* Art. 3(9): payments by 31 December 2026, except technical and administrative assistance and,
  exceptionally, payments after 2026 needed to honour obligations towards third parties
  (including a definitive judgment against the Union) under a commitment, decision or approval
  made in time on terms compliant with the 2026 deadline.
* Art. 4: Commission report to the Council by 31 October 2022.
* Art. 5: not applicable to or in the United Kingdom; "Member States" excludes it.
* Art. 6: entry into force on the day following publication (22 December 2020), so on
  23 December 2020.

## Links with other modules

* `EuLaw.Economy.Assistance.RRF` (Regulation 2021/241): its EUR 312 500 million of grants and
  EUR 360 000 million of loans are those of Art. 2(2)(a)(ii) and (b); its loan and payment
  deadlines are those of Art. 3(5) and (9) (theorems `rrf_*`).
* `EuLaw.Agriculture.RuralDevelopment` (Regulation 2020/2220, Art. 58a(1)): its EURI resources,
  EUR 2 387 718 000 for 2021 and EUR 5 682 768 840 for 2022 in current prices, are exactly the
  2 % revaluation of annual instalments of EUR 2 250 million and EUR 5 250 million at 2018
  prices, which add up to the EUR 7 500 million of Art. 2(2)(a)(vi) (`rural_instalments`).
* `EuLaw.Budget.MFF` (Regulation 2020/2093): the deflator, and the distinct "EURI Instrument" of
  its Art. 10a, which covers interest costs of the borrowing and is not part of this Regulation.

## Case law

CELLAR links C-156/21 and C-157/21 (16 February 2022, Hungary and Poland v Parliament and
Council) to this act. Both dismiss actions against Regulation 2020/2092; they cite 2020/2094
only through recital 7 of that Regulation and, in the account of the procedure, the
Parliament's reliance on the Art. 3(4) deadlines (60 % by 31 December 2022, all by
31 December 2023) to ask for an expedited procedure. No rule is taken from them.

## Assumptions

* "By 31 December 2023" and the other deadlines include the day itself.
* Art. 3(4) second sentence does not say in which prices the 60 % is measured; the check takes
  the committed amount and the amount of point (a) in the same price basis. In 2018 prices the
  threshold is EUR 230 640 million.
* Art. 3(4) applies to point (c) only "where appropriate"; whether it does is an input. The
  60 % rule of Art. 3(4) is read as applying to point (a) only; for point (c) the 60 % rule is
  the contractual one of Art. 3(6).
* Art. 2(1): an instalment of year `y` is revalued by 1.02 to the power `y - 2018`, as in
  Art. 4(2) of Regulation 2020/2093.
* The entry into force of the Own Resources Decision (Art. 3(3)) is a parameter: Decision
  2020/2053 was not read in this run.
* The Art. 3(9) exception needs a timely commitment, decision or approval, terms compliant with
  the 2026 deadline, and the necessity to honour obligations towards third parties; the last
  two are Boolean inputs.
* Art. 1(2) lists the measures "in particular": the list is not exhaustive, so the purpose test
  of Art. 1(2) (consequences of the crisis or immediate funding needs) is modelled separately
  from the list.
-/

namespace EuLaw.Economy.EURI

open EuLaw.Time

/-! ## Art. 1: subject matter and purpose -/

/-- Art. 1(2)(a) to (g): the measures the Instrument finances in particular. -/
inductive Measure where
  /-- Art. 1(2)(a): restoring employment and job creation. -/
  | employment
  /-- Art. 1(2)(b): reforms and investments for sustainable growth, cohesion and resilience. -/
  | reformsAndInvestments
  /-- Art. 1(2)(c): businesses affected by the crisis, in particular SMEs, including direct
      financial investment in enterprises. -/
  | businesses
  /-- Art. 1(2)(d): research and innovation in response to the crisis. -/
  | researchInnovation
  /-- Art. 1(2)(e): Union crisis preparedness, stockpiling and rapid-response infrastructure. -/
  | crisisPreparedness
  /-- Art. 1(2)(f): just transition to a climate-neutral economy. -/
  | justTransition
  /-- Art. 1(2)(g): agriculture and rural development. -/
  | agricultureRural
  deriving DecidableEq, Repr

/-- Art. 1(2): the seven listed measures. -/
def Measure.all : List Measure :=
  [.employment, .reformsAndInvestments, .businesses, .researchInnovation, .crisisPreparedness,
   .justTransition, .agricultureRural]

/-- Art. 1(2): the list has seven points, (a) to (g). -/
theorem Measure.all_length : Measure.all.length = 7 := by decide

/-- Art. 1(2): every measure is in the list. -/
theorem Measure.mem_all (m : Measure) : m ∈ Measure.all := by
  cases m <;> decide

/-- Art. 1(2): a measure is within the purpose of the Instrument if it tackles the adverse
    economic consequences of the COVID-19 crisis or the immediate funding needs to avoid a
    re-emergence of that crisis. The list of Art. 1(2) is not exhaustive ("in particular"). -/
def withinPurpose (tacklesConsequences avoidsReemergence : Bool) : Bool :=
  tacklesConsequences || avoidsReemergence

/-- Art. 1(3): the measures are carried out under specific Union programmes; Art. 1(3) second
    sentence: they include technical and administrative assistance. -/
def carriedOutUnderUnionProgramme (underSpecificProgramme : Bool) : Bool := underSpecificProgramme

/-! ## Art. 2: amounts in EUR million at 2018 prices -/

/-- Art. 2(1): overall amount, EUR million at 2018 prices. -/
def overallAmount : Nat := 750000

/-- Art. 2(2): the three strands of the Instrument. -/
inductive Strand where
  /-- Art. 2(2)(a): non-repayable support and repayable support through financial
      instruments. -/
  | nonRepayable
  /-- Art. 2(2)(b): loans to Member States. -/
  | loans
  /-- Art. 2(2)(c): provisioning for budgetary guarantees and related expenditure. -/
  | provisioning
  deriving DecidableEq, Repr

/-- Art. 2(2)(a), (b), (c): cap of each strand, EUR million at 2018 prices. -/
def Strand.cap : Strand → Nat
  | .nonRepayable => 384400
  | .loans => 360000
  | .provisioning => 5600

/-- Art. 2(2): the three strands. -/
def Strand.all : List Strand := [.nonRepayable, .loans, .provisioning]

/-- Art. 2(1), (2): the three strands add up to the overall amount of EUR 750 000 million. -/
theorem strands_sum :
    Strand.cap .nonRepayable + Strand.cap .loans + Strand.cap .provisioning = overallAmount := by
  decide

/-- Art. 2(2)(a)(i) to (vi): the six envelopes of non-repayable support. -/
inductive Envelope where
  /-- Point (i): structural and cohesion programmes 2014-2020 as reinforced until 2022. -/
  | cohesion2014
  /-- Point (ii): programme financing recovery and resilience via reforms and investments. -/
  | recoveryResilience
  /-- Point (iii): civil protection programmes. -/
  | civilProtection
  /-- Point (iv): research and innovation programmes. -/
  | researchInnovation
  /-- Point (v): programmes for territories in transition to a climate-neutral economy. -/
  | climateTransition
  /-- Point (vi): development in rural areas. -/
  | ruralDevelopment
  deriving DecidableEq, Repr

/-- Art. 2(2)(a)(i) to (vi): cap of each envelope, EUR million at 2018 prices. -/
def Envelope.cap : Envelope → Nat
  | .cohesion2014 => 47500
  | .recoveryResilience => 312500
  | .civilProtection => 1900
  | .researchInnovation => 5000
  | .climateTransition => 10000
  | .ruralDevelopment => 7500

/-- Art. 2(2)(a)(i) and (iv): envelopes that expressly include support through financial
    instruments. -/
def Envelope.financialInstrumentsNamed : Envelope → Bool
  | .cohesion2014 | .researchInnovation => true
  | _ => false

/-- Art. 2(2)(a): the six envelopes. -/
def Envelope.all : List Envelope :=
  [.cohesion2014, .recoveryResilience, .civilProtection, .researchInnovation,
   .climateTransition, .ruralDevelopment]

/-- Art. 2(2)(a): every envelope is in the list. -/
theorem Envelope.mem_all (e : Envelope) : e ∈ Envelope.all := by
  cases e <;> decide

/-- Art. 2(2)(a): the six envelopes add up to the EUR 384 400 million of point (a). -/
theorem envelopes_sum :
    (Envelope.all.map Envelope.cap).foldr (· + ·) 0 = Strand.cap .nonRepayable := by decide

/-- Art. 2(2)(a)(ii) and (b): the recovery and resilience programme receives EUR 672 500 million
    at 2018 prices, about 89.7 % of the Instrument (896 per mille, rounded down). -/
theorem recoveryResilience_total :
    Envelope.cap .recoveryResilience + Strand.cap .loans = 672500 ∧
    1000 * (Envelope.cap .recoveryResilience + Strand.cap .loans) / overallAmount = 896 := by
  decide

/-- Art. 2(2): an allocation of the Instrument among the envelopes and strands, EUR million at
    2018 prices. -/
structure Allocation where
  /-- Art. 2(2)(a)(i). -/
  cohesion2014 : Nat
  /-- Art. 2(2)(a)(ii). -/
  recoveryResilience : Nat
  /-- Art. 2(2)(a)(iii). -/
  civilProtection : Nat
  /-- Art. 2(2)(a)(iv). -/
  researchInnovation : Nat
  /-- Art. 2(2)(a)(v). -/
  climateTransition : Nat
  /-- Art. 2(2)(a)(vi). -/
  ruralDevelopment : Nat
  /-- Art. 2(2)(b). -/
  loans : Nat
  /-- Art. 2(2)(c). -/
  provisioning : Nat
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): the amount of an allocation under point (a). -/
def Allocation.envelope (a : Allocation) : Envelope → Nat
  | .cohesion2014 => a.cohesion2014
  | .recoveryResilience => a.recoveryResilience
  | .civilProtection => a.civilProtection
  | .researchInnovation => a.researchInnovation
  | .climateTransition => a.climateTransition
  | .ruralDevelopment => a.ruralDevelopment

/-- Art. 2(2)(a): total non-repayable support of an allocation. -/
def Allocation.nonRepayable (a : Allocation) : Nat :=
  a.cohesion2014 + a.recoveryResilience + a.civilProtection + a.researchInnovation +
    a.climateTransition + a.ruralDevelopment

/-- Art. 2(1): total of an allocation. -/
def Allocation.total (a : Allocation) : Nat := a.nonRepayable + a.loans + a.provisioning

/-- Art. 2(2): every amount is within its "up to" cap. -/
def Allocation.withinCaps (a : Allocation) : Bool :=
  decide (a.cohesion2014 ≤ 47500 ∧ a.recoveryResilience ≤ 312500 ∧ a.civilProtection ≤ 1900 ∧
    a.researchInnovation ≤ 5000 ∧ a.climateTransition ≤ 10000 ∧ a.ruralDevelopment ≤ 7500 ∧
    a.loans ≤ 360000 ∧ a.provisioning ≤ 5600)

/-- Helper for Art. 2(2): `withinCaps` as a conjunction of inequalities. -/
theorem Allocation.withinCaps_iff (a : Allocation) :
    a.withinCaps = true ↔
      a.cohesion2014 ≤ 47500 ∧ a.recoveryResilience ≤ 312500 ∧ a.civilProtection ≤ 1900 ∧
      a.researchInnovation ≤ 5000 ∧ a.climateTransition ≤ 10000 ∧ a.ruralDevelopment ≤ 7500 ∧
      a.loans ≤ 360000 ∧ a.provisioning ≤ 5600 := by
  unfold Allocation.withinCaps
  exact decide_eq_true_iff

/-- Art. 2(2): within the caps, every envelope respects its own cap. -/
theorem Allocation.envelope_le {a : Allocation} (h : a.withinCaps = true) (e : Envelope) :
    a.envelope e ≤ e.cap := by
  rw [Allocation.withinCaps_iff] at h
  cases e <;> simp only [Allocation.envelope, Envelope.cap] <;> omega

/-- Art. 2(2)(a): an allocation within the caps gives at most EUR 384 400 million of
    non-repayable support. -/
theorem Allocation.nonRepayable_le {a : Allocation} (h : a.withinCaps = true) :
    a.nonRepayable ≤ Strand.cap .nonRepayable := by
  rw [Allocation.withinCaps_iff] at h
  simp only [Allocation.nonRepayable, Strand.cap]
  omega

/-- Art. 2(1): an allocation within the caps never exceeds EUR 750 000 million. -/
theorem Allocation.total_le {a : Allocation} (h : a.withinCaps = true) :
    a.total ≤ overallAmount := by
  rw [Allocation.withinCaps_iff] at h
  simp only [Allocation.total, Allocation.nonRepayable, overallAmount]
  omega

/-- Art. 2(2): the allocation exhausting every cap. -/
def Allocation.full : Allocation :=
  ⟨47500, 312500, 1900, 5000, 10000, 7500, 360000, 5600⟩

/-- Art. 2: non-vacuity, the full allocation is lawful and reaches EUR 750 000 million. -/
theorem Allocation.full_ok :
    Allocation.full.withinCaps = true ∧ Allocation.full.total = overallAmount := by decide

/-- Art. 2(2): the overall cap alone is not enough. An allocation of EUR 750 000 million in
    total can breach the cap of an envelope (here EUR 400 000 million of loans). -/
theorem Allocation.total_not_sufficient :
    ∃ a : Allocation, a.total ≤ overallAmount ∧ a.withinCaps = false :=
  ⟨⟨47500, 272500, 1900, 5000, 10000, 7500, 400000, 5600⟩, by decide, by decide⟩

/-! ## Art. 2(1) second subparagraph: current prices -/

/-- Units for Art. 2(1): EUR million to euro cents. -/
def millionToCents (m : Nat) : Nat := m * 100000000

/-- Art. 2(1) second subparagraph: an amount of EUR million at 2018 prices in euro cents at the
    prices of year `y`, with the fixed 2 % deflator. -/
def currentPrices (amountM y : Nat) : Nat := Budget.MFF.revalue (millionToCents amountM) y

/-- Art. 2(1) second subparagraph: for commitment appropriations the deflator applies to each
    annual instalment `(year, EUR million at 2018 prices)`; result in euro cents. -/
def instalmentsCurrent : List (Nat × Nat) → Nat
  | [] => 0
  | (y, a) :: rest => currentPrices a y + instalmentsCurrent rest

/-- Art. 2(1): the total of annual instalments, EUR million at 2018 prices. -/
def instalments2018 : List (Nat × Nat) → Nat
  | [] => 0
  | (_, a) :: rest => a + instalments2018 rest

/-- Art. 2(1): at 2018 prices nothing changes. -/
theorem currentPrices_2018 (a : Nat) : currentPrices a 2018 = millionToCents a := by
  simp [currentPrices, Budget.MFF.revalue_2018]

/-- Art. 2(1): the deflator never lowers an amount. -/
theorem le_currentPrices (a y : Nat) : millionToCents a ≤ currentPrices a y :=
  Budget.MFF.le_revalue _ _

/-- Art. 2(1): a later instalment year never gives a lower amount. -/
theorem currentPrices_mono_year (a : Nat) {y y' : Nat} (h : y ≤ y') :
    currentPrices a y ≤ currentPrices a y' :=
  Budget.MFF.revalue_mono_year _ h

/-- Art. 2(1): instalments in current prices are never below their 2018 total. -/
theorem instalments2018_le_current (l : List (Nat × Nat)) :
    millionToCents (instalments2018 l) ≤ instalmentsCurrent l := by
  induction l with
  | nil => simp [instalments2018, instalmentsCurrent, millionToCents]
  | cons p rest ih =>
    obtain ⟨y, a⟩ := p
    have h1 := le_currentPrices a y
    show millionToCents (a + instalments2018 rest) ≤ currentPrices a y + instalmentsCurrent rest
    unfold millionToCents at h1 ih ⊢
    rw [Nat.add_mul]
    exact Nat.add_le_add h1 ih

/-- Art. 2(1), (2)(a)(vi), bridged to Art. 58a(1) of Regulation 2020/2220: the EURI resources
    for rural development, EUR 2 387 718 000 (2021) and EUR 5 682 768 840 (2022) in current
    prices, are the instalments of EUR 2 250 million and EUR 5 250 million at 2018 prices, which
    add up to the EUR 7 500 million of point (vi). -/
theorem rural_instalments :
    currentPrices 2250 2021 = Agriculture.RuralDevelopment.euri2021 ∧
    currentPrices 5250 2022 = Agriculture.RuralDevelopment.euri2022 ∧
    2250 + 5250 = Envelope.cap .ruralDevelopment := by decide

/-- Art. 2(1) second subparagraph: revaluing instalment by instalment differs from revaluing the
    total at the last year. With the rural development instalments, the second gives
    EUR 8 118 241 200 instead of EUR 8 070 486 840. -/
theorem instalments_matter :
    instalmentsCurrent [(2021, 2250), (2022, 5250)] = 807048684000 ∧
    currentPrices 7500 2022 = 811824120000 := by decide

/-! ## Art. 3(1) to (3): budgetary treatment -/

/-- Art. 3(1), (2): how each strand enters the budget. -/
inductive Treatment where
  /-- Art. 3(1): external assigned revenue under Art. 21(5) of the Financial Regulation. -/
  | externalAssignedRevenue
  /-- Art. 3(2): used for loans to Member States. -/
  | loansToMemberStates
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): treatment of each strand. -/
def Strand.treatment : Strand → Treatment
  | .nonRepayable | .provisioning => .externalAssignedRevenue
  | .loans => .loansToMemberStates

/-- Art. 3(1): the external assigned revenue is EUR 390 000 million at 2018 prices. -/
theorem externalAssignedRevenue_total :
    ((Strand.all.filter (fun s => s.treatment == .externalAssignedRevenue)).map Strand.cap).foldr
      (· + ·) 0 = 390000 := by decide

/-- Art. 3(3): commitment appropriations for points (a) and (c) are made available automatically,
    up to the amounts of those points, from the entry into force of the Own Resources Decision
    (a parameter). Loans under point (b) are not commitment appropriations. -/
def commitmentAppropriationsAvailable (ordInForce d : Date) (s : Strand) : Bool :=
  s.treatment == .externalAssignedRevenue && decide (ordInForce ≤ d)

/-- Art. 3(3): never for loans. -/
theorem no_commitment_appropriations_for_loans (o d : Date) :
    commitmentAppropriationsAvailable o d .loans = false := by
  simp [commitmentAppropriationsAvailable, Strand.treatment]

/-- Art. 3(3): once available, they stay available. -/
theorem commitmentAppropriations_mono {o d d' : Date} (s : Strand) (h : d ≤ d')
    (ha : commitmentAppropriationsAvailable o d s = true) :
    commitmentAppropriationsAvailable o d' s = true := by
  simp only [commitmentAppropriationsAvailable, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨ha.1, ?_⟩
  show o.toDays ≤ d'.toDays
  have h1 : o.toDays ≤ d.toDays := ha.2
  have h2 : d.toDays ≤ d'.toDays := h
  omega

/-! ## Art. 3(4) to (9): deadlines -/

/-- Art. 3(4), (6) second sentence: 60 % deadline, 31 December 2022. -/
def sixtyPercentDeadline : Date := ⟨2022, 12, 31⟩
/-- Art. 3(4), (5), (6): commitment, loan decision and approval deadline, 31 December 2023. -/
def commitmentDeadline : Date := ⟨2023, 12, 31⟩
/-- Art. 3(9): payment deadline, 31 December 2026. -/
def paymentDeadline : Date := ⟨2026, 12, 31⟩
/-- Art. 4: report to the Council by 31 October 2022. -/
def reportDeadline : Date := ⟨2022, 10, 31⟩

/-- Art. 3(4) to (9): the acts subject to a deadline. -/
inductive Step where
  /-- Art. 3(4): legal commitment for support under point (a). -/
  | legalCommitmentA
  /-- Art. 3(4): legal commitment for support under point (c), where appropriate. -/
  | legalCommitmentC
  /-- Art. 3(5): decision granting a loan under point (b). -/
  | loanDecision
  /-- Art. 3(6) first sentence: approval by the counterpart of an operation supported by a
      budgetary guarantee. -/
  | guaranteedOperationApproval
  /-- Art. 3(6) third sentence: legal commitment for non-repayable support from the
      provisioning of point (c). -/
  | provisioningNonRepayable
  /-- Art. 3(9): payment. -/
  | payment
  /-- Art. 1(3), 3(7), (9): technical and administrative assistance. -/
  | technicalAssistance
  deriving DecidableEq, Repr

/-- Art. 3(4) to (9): the deadline of each step; none for technical and administrative
    assistance (Art. 3(7), (9)). -/
def Step.deadline : Step → Option Date
  | .legalCommitmentA | .legalCommitmentC | .loanDecision | .guaranteedOperationApproval
  | .provisioningNonRepayable => some commitmentDeadline
  | .payment => some paymentDeadline
  | .technicalAssistance => none

/-- Art. 3(4) to (9): a step taken on date `d` is in time (deadline day included). -/
def timely (s : Step) (d : Date) : Bool :=
  match s.deadline with
  | none => true
  | some dl => decide (d ≤ dl)

/-- Art. 3(7): technical and administrative assistance is never late. -/
theorem technicalAssistance_timely (d : Date) : timely .technicalAssistance d = true := rfl

/-- Art. 3: the deadlines are in order: report, 60 %, commitments, payments. -/
theorem deadlines_ordered :
    reportDeadline < sixtyPercentDeadline ∧ sixtyPercentDeadline < commitmentDeadline ∧
    commitmentDeadline < paymentDeadline := by decide

/-- Art. 3(4) to (9): a step in time on a date is in time on every earlier date. -/
theorem timely_antitone (s : Step) {d d' : Date} (h : d ≤ d') (ht : timely s d' = true) :
    timely s d = true := by
  unfold timely at *
  cases hs : s.deadline with
  | none => rfl
  | some dl =>
    rw [hs] at ht
    simp only [decide_eq_true_eq] at *
    show d.toDays ≤ dl.toDays
    have h1 : d.toDays ≤ d'.toDays := h
    have h2 : d'.toDays ≤ dl.toDays := ht
    omega

/-- Art. 3(4) second sentence: at least 60 % of the amount of point (a) committed by
    31 December 2022 (both amounts in the same price basis). -/
def sixtyPercentMet (amountA committedBy2022 : Nat) : Bool :=
  decide (60 * amountA ≤ 100 * committedBy2022)

/-- Art. 3(4): in 2018 prices the threshold is EUR 230 640 million. -/
theorem sixtyPercent_2018 :
    sixtyPercentMet (Strand.cap .nonRepayable) 230640 = true ∧
    sixtyPercentMet (Strand.cap .nonRepayable) 230639 = false := by decide

/-- Art. 3(4): committing more never breaks the 60 % rule. -/
theorem sixtyPercentMet_mono {a c c' : Nat} (h : c ≤ c') (hm : sixtyPercentMet a c = true) :
    sixtyPercentMet a c' = true := by
  simp only [sixtyPercentMet, decide_eq_true_eq] at *
  omega

/-- Art. 3(4): commitments of point (a), cumulated at the two deadlines, against the amount of
    point (a), all in the same price basis. -/
structure CommitmentRecord where
  /-- Amount of point (a) in the chosen price basis. -/
  amountA : Nat
  /-- Cumulated legal commitments entered into by 31 December 2022. -/
  by2022 : Nat
  /-- Cumulated legal commitments entered into by 31 December 2023. -/
  by2023 : Nat
  deriving DecidableEq, Repr

/-- Art. 3(4): the record complies: 60 % by end 2022, cumulated commitments never decrease and
    never exceed the amount of point (a). Commitments after 31 December 2023 are excluded by
    `timely`. -/
def CommitmentRecord.compliant (r : CommitmentRecord) : Bool :=
  sixtyPercentMet r.amountA r.by2022 && decide (r.by2022 ≤ r.by2023) &&
    decide (r.by2023 ≤ r.amountA)

/-- Art. 3(4): a compliant record has at least 60 % committed by end 2023 too. -/
theorem CommitmentRecord.sixty_by2023 {r : CommitmentRecord} (h : r.compliant = true) :
    sixtyPercentMet r.amountA r.by2023 = true := by
  simp only [CommitmentRecord.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact sixtyPercentMet_mono h.1.2 h.1.1

/-- Art. 3(6) first sentence: the budgetary guarantees corresponding to a provisioning amount at
    the provisioning rate of the basic act (in basis points, positive). -/
def guaranteeCapacity (provisioning rateBp : Nat) : Nat :=
  provisioning * 10000 / rateBp

/-- Art. 3(6): at a 100 % provisioning rate the guarantee equals the provisioning. -/
theorem guaranteeCapacity_full (p : Nat) : guaranteeCapacity p 10000 = p := by
  simp [guaranteeCapacity]

/-- Art. 3(6): a lower provisioning rate allows a larger guarantee. -/
theorem guaranteeCapacity_antitone (p : Nat) {r r' : Nat} (hr : 0 < r) (h : r ≤ r') :
    guaranteeCapacity p r' ≤ guaranteeCapacity p r := by
  unfold guaranteeCapacity
  exact Nat.div_le_div_left h hr

/-- Art. 3(6) first sentence: a guarantee is granted only for an operation approved by the
    counterpart by 31 December 2023, within the guarantee capacity. -/
def guaranteeAllowed (approval : Date) (guaranteedSoFar amount capacity : Nat) : Bool :=
  timely .guaranteedOperationApproval approval && decide (guaranteedSoFar + amount ≤ capacity)

/-- Art. 3(6) second sentence: the guarantee agreement requires operations of at least 60 % of
    the guarantee to be approved by 31 December 2022; this checks that requirement on the
    figures. -/
def guaranteeSixtyMet (guarantee approvedBy2022 : Nat) : Bool :=
  sixtyPercentMet guarantee approvedBy2022

/-- Art. 3(8): who bears the costs of technical and administrative assistance. -/
inductive CostSource where
  /-- Art. 3(8): the Union budget. -/
  | unionBudget
  /-- Art. 2: the amounts of the Instrument. -/
  | instrument
  deriving DecidableEq, Repr

/-- Art. 3(8): technical and administrative assistance for the implementation of the Instrument
    (preparatory, monitoring, control, audit, evaluation, corporate IT) is financed from the
    Union budget; the other steps from the Instrument. -/
def Step.costSource : Step → CostSource
  | .technicalAssistance => .unionBudget
  | _ => .instrument

/-- Art. 3(9): a payment made on date `d` is lawful: always for technical and administrative
    assistance; otherwise only under a commitment, decision or approval made in time, and either
    by 31 December 2026 or, exceptionally, later when the terms complied with the 2026 deadline
    and the payment is needed to honour obligations towards third parties (including a
    definitive judgment against the Union). -/
def paymentLawful (d : Date) (technicalAssistance basisTimely termsCompliant
    neededForThirdParties : Bool) : Bool :=
  technicalAssistance ||
    (basisTimely && (timely .payment d || (termsCompliant && neededForThirdParties)))

/-- Art. 3(9): a payment under a late commitment is never lawful (outside technical
    assistance). -/
theorem payment_late_basis (d : Date) (t n : Bool) :
    paymentLawful d false false t n = false := by
  simp [paymentLawful]

/-- Art. 3(9): a payment in time under a timely commitment is lawful. -/
theorem payment_in_time (d : Date) (h : d ≤ paymentDeadline) (t n : Bool) :
    paymentLawful d false true t n = true := by
  have : timely .payment d = true := by
    simp only [timely, Step.deadline, decide_eq_true_eq]; exact h
  simp [paymentLawful, this]

/-- Art. 3(9): after 2026 a payment is lawful only through the third-party exception. -/
theorem payment_after_2026 (d : Date) (h : paymentDeadline < d) (b t n : Bool) :
    paymentLawful d false b t n = (b && t && n) := by
  have : timely .payment d = false := by
    simp only [timely, Step.deadline, decide_eq_false_iff_not]
    intro h'
    have h1 : paymentDeadline.toDays < d.toDays := h
    have h2 : d.toDays ≤ paymentDeadline.toDays := h'
    omega
  cases b <;> cases t <;> cases n <;> simp [paymentLawful, this]

/-! ## Phases -/

/-- Art. 6: publication in OJ L 433I on 22 December 2020. -/
def published : Date := ⟨2020, 12, 22⟩

/-- Art. 6: entry into force on the day following publication. -/
def inForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 6: in force on 23 December 2020. -/
theorem inForce_eq : inForce = ⟨2020, 12, 23⟩ := by decide

/-- Art. 3: what may still happen under the Instrument on a date. -/
inductive Phase where
  /-- Before entry into force (Art. 6). -/
  | notInForce
  /-- Commitments, loan decisions and approvals still possible (Art. 3(4) to (6)). -/
  | commitments
  /-- Only payments under earlier commitments (Art. 3(9)). -/
  | paymentsOnly
  /-- Only technical assistance and exceptional third-party payments (Art. 3(9)). -/
  | closed
  deriving DecidableEq, Repr

/-- Art. 3 and 6: the phase on date `d`. -/
def phase (d : Date) : Phase :=
  if d < inForce then .notInForce
  else if d ≤ commitmentDeadline then .commitments
  else if d ≤ paymentDeadline then .paymentsOnly
  else .closed

/-- Art. 3(4) to (6): in the commitment phase every commitment-type step is in time. -/
theorem commitments_timely {d : Date} (h : phase d = .commitments) (s : Step)
    (hs : s ≠ .payment) : timely s d = true := by
  unfold phase at h
  by_cases h1 : d < inForce
  · simp [h1] at h
  · by_cases h2 : d ≤ commitmentDeadline
    · have h3 : d ≤ paymentDeadline := by
        show d.toDays ≤ paymentDeadline.toDays
        have : d.toDays ≤ commitmentDeadline.toDays := h2
        have : commitmentDeadline.toDays < paymentDeadline.toDays := deadlines_ordered.2.2
        omega
      cases s <;> simp_all [timely, Step.deadline]
    · simp [h1, h2] at h
      split at h <;> simp at h

/-- Art. 3(4), (5): after the commitment phase no legal commitment or loan decision is in
    time. -/
theorem no_commitment_after_2023 {d : Date} (h : commitmentDeadline < d) :
    timely .legalCommitmentA d = false ∧ timely .loanDecision d = false := by
  have h1 : commitmentDeadline.toDays < d.toDays := h
  constructor <;>
  · simp only [timely, Step.deadline, decide_eq_false_iff_not]
    intro h'
    have h2 : d.toDays ≤ commitmentDeadline.toDays := h'
    omega

/-! ## Arts. 4 and 5 -/

/-- Art. 4: the report is due before the 60 % deadline, so it covers the first phase. -/
theorem report_before_sixty : reportDeadline < sixtyPercentDeadline := deadlines_ordered.1

/-- Art. 5(1): the Regulation does not apply to or in the United Kingdom. -/
def appliesTo (isUnitedKingdom : Bool) : Bool := !isUnitedKingdom

/-- Art. 5(2): "Member States" in this Regulation does not include the United Kingdom. -/
def isMemberStateForRegulation (isUnionMemberState isUnitedKingdom : Bool) : Bool :=
  isUnionMemberState && !isUnitedKingdom

/-! ## Links with Regulation 2021/241 (Recovery and Resilience Facility) -/

/-- Art. 2(2)(a)(ii) and (b): the RRF amounts of Art. 6(1) of Regulation 2021/241, in euros, are
    the amounts of this Regulation. -/
theorem rrf_amounts :
    Economy.Assistance.RRF.grants2018 = Envelope.cap .recoveryResilience * 1000000 ∧
    Economy.Assistance.RRF.loans2018 = Strand.cap .loans * 1000000 := by decide

/-- Art. 3(5) and (9): the RRF loan deadline (Art. 14(1) of Regulation 2021/241) and payment
    deadline (Art. 24(1)) are those of this Regulation. -/
theorem rrf_deadlines :
    Economy.Assistance.RRF.loanGrantDeadline = commitmentDeadline ∧
    Economy.Assistance.RRF.paymentDeadline = paymentDeadline := by decide

end EuLaw.Economy.EURI
