import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Programmes.EDFFinancial

/-!
# Implementation of the 11th European Development Fund: Council Regulation (EU) 2015/322

Council Regulation (EU) 2015/322 of 2 March 2015 on the implementation of the 11th European
Development Fund, OJ L 58, 3.3.2015, p. 1, CELEX 32015R0322,
ELI <http://data.europa.eu/eli/reg/2015/322/oj>.

Version used: the original text `32015R0322` retrieved from CELLAR (21 articles, none deleted).
CELLAR records no amending act and no corrigendum, so the OJ text is the text in force. No
judgment of the Court of Justice is linked to the act by CELLAR; none is cited. Pending proposals
were not checked against their text; none is modelled.

The Regulation works largely by reference to two texts that were not read in this run: the
Internal Agreement on the financing of the 11th EDF (OJ L 210, 6.8.2013, p. 1), which fixes the
voting weights (its Art. 8(2)) and the qualified majority and blocking minority (its Art. 8(3)),
and Annex IV to the ACP-EU Partnership Agreement, whose Art. 20 holds the rules on nationality
and origin. Both are therefore inputs here: the weights, the qualified majority threshold and the
blocking minority are parameters (`QMRule`, `Ballot`), and the nationality and origin rules are
not modelled (Art. 13 is a pure reference).

Amounts are in euro cents (`eurMillion n` is EUR `n` million).

## Differences from the brief

* The Regulation contains no rule on forms of financing, on ex ante assessment and no time limit
  of the type "Commission decision within X days". Implementation follows the EDF Financial
  Regulation (Art. 8, see `EuLaw.Programmes.EDFFinancial`); whether that Regulation covers those
  matters was not checked in this run. The time limits that the
  Regulation itself sets are: an opinion of the EDF Committee within at most 30 days, deferral
  of measures for at most 30 days plus up to 30 days (Art. 14(3)), submission of urgent measures
  at the latest 14 days after adoption (Art. 14(4)), information of the EDF Committee within one
  month (Art. 9(4)), the Commission's three weeks and two weeks in the Investment Facility
  procedure (Art. 16(5)), and the dates of Arts. 5(2)(e), 15, 18 and 21.
* The Regulation states no rule of nationality or origin of its own: Art. 13 refers to Art. 20
  of Annex IV to the ACP-EU Partnership Agreement.
* The voting weights and the qualified majority are not in the text (Art. 14(3) and Art. 16(1)
  refer to Art. 8 of the Internal Agreement); they are modelled as inputs.

## Checked figures and rules

* Recital 3: EUR 30 506 million in total, of which EUR 29 089 million for the ACP States,
  EUR 364,5 million for the OCTs and EUR 1 052,5 million for Commission support expenditure
  (of which at least EUR 76,3 million for impact measures); the split adds up (`recital3_split`).
* Art. 1(3): the Union aim that at least 90 % of overall external assistance counts as ODA over
  2014-2020 (an aim taken into account, not a condition). Art. 1(4): actions eligible under
  Regulation 1257/96 are in principle not funded, except for continuity from crisis to stable
  conditions.
* Art. 3(1) to (3): allocations within the financial limits of Art. 2 of the Internal Agreement;
  the four criteria of the differentiated approach; priority for the countries most in need;
  exchange of views in the EDF Committee on the method.
* Art. 4(2) to (4): joint programming except in the circumstances of Art. 4(3), where the
  Commission manages the resources itself; at most three sectors of concentration, in principle.
* Art. 5(2) and (3): five cases in which no strategy paper is needed with the partner's consent
  (point (e): a national cycle starting before 1 January 2017), no strategy paper for an
  initial 2014-2020 allocation not exceeding EUR 50 million, and a strategy paper whenever the
  partner does not accept these options. Art. 5(4) to (6): the multiannual indicative programme,
  its contents and the intra-ACP strategy prepared jointly by the Commission and the ACP
  secretariat.
* Art. 6(2): ad hoc review of the strategy for countries and regions in crisis, post-crisis or
  fragility situations.
* Art. 7: approval of programming documents under Art. 14, transmission to the Joint
  Parliamentary Assembly at the same time, later endorsement by the ACP State or region,
  substantial modifications under Art. 14, urgent modifications under Art. 14(4).
* Art. 8: implementation under the EDF Financial Regulation (Regulation 2015/323, then
  Regulation 2018/1877 from 6 December 2018).
* Art. 9(1) to (5): annual action programmes, multiannual programmes of up to three years for
  recurrent actions, individual and special measures; the EDF Committee procedure above
  EUR 5 million (programmes and individual measures) and EUR 10 million (special measures);
  non-substantial amendments (budget change below 20 % of the initial budget and not exceeding
  EUR 10 million); information of the Committee within one month; withdrawal of a project on a
  request backed by a blocking minority; urgency procedure for individual and special measures
  and amendments; support expenditure programmes always under Art. 14.
* Art. 10: voluntary contributions do not affect the overall allocation; earmarking only in
  duly justified circumstances, with assigned revenue for contributions entrusted to the
  Commission; changes adopted under Art. 9; prior information of the Council and the EDF
  Committee, or of the IF Committee.
* Art. 11: no specific taxes generated; taxes eligible only under the EDF Financial Regulation.
* Art. 12(2) to (4): audit by the Commission and the Court of Auditors, investigations by OLAF,
  empowering clauses in agreements and contracts.
* Art. 14: the EDF Committee procedure: opinion within the time limit set by the chair, at most
  30 days; qualified majority of weighted votes; immediate application of measures in
  accordance with the opinion; otherwise communication to the Council, deferral of at most
  30 days, extendable by up to 30 days in exceptional circumstances, and a different Council
  decision by the same qualified majority within the period; urgent measures applying
  immediately, submitted at the latest 14 days after adoption and repealed on a negative
  opinion; prior information on the suspension of budget support.
* Art. 15: the African Peace Facility: action programmes on a request of the African Union
  endorsed by the ACP Committee of Ambassadors, discussion in the Council working groups and the
  Political and Security Committee, approval by Coreper by qualified majority before adoption;
  prior approval of each intervention by the Political and Security Committee; annual activity
  report; evaluation no later than 2018.
* Art. 16: the IF Committee: only the Member States' members vote, two-year term of the chair,
  qualified majority, at least four meetings a year, matters for approval and for opinion,
  global allocations, the Commission's deemed favourable opinion after three weeks, final
  proposals two weeks before the Committee, no EIB action under Art. 16(3)(a) to (c) without a
  favourable opinion, loan without subsidy after a negative opinion, increase of up to 20 %.
* Art. 17: participation of non-ACP developing countries and regional bodies, and additional
  funding for OCTs and outermost regions.
* Art. 18(2), (4), (7) and (8): follow-up report one year after a discussion, annual report from
  2016 and its recipients, performance review by the end of 2018, independent mid-term review of
  the IF.
* Art. 19: annual climate and biodiversity estimate and Rio marker tracking.
* Art. 20: application in accordance with Decision 2010/427/EU (EEAS).
* Art. 21: entry into force on the third day following publication, 6 March 2015.

## Assumptions

1. Time limits (Arts. 9(4), 14(3), 14(4) and the three weeks of Art. 16(5)) are counted under
   Regulation 1182/71 (`Reg1182_71.periodEnd`), as for the EDF Financial Regulation; the
   Regulation itself does not say so. The "two weeks before" of Art. 16(5) is counted as
   14 calendar days back from the date of sending to the IF Committee.
2. Art. 14(3): the qualified majority is computed on the total weighted votes of all Member
   States listed in the ballot (absent members are listed as abstaining), and an opinion exists
   only if a qualified majority is reached for or against the draft (`Opinion.noOpinion`
   otherwise). Measures adopted when no opinion is delivered are treated as in accordance with
   the opinion and apply immediately (the text addresses only measures "not in accordance").
3. Art. 9(4): the blocking minority is a share of the weighted votes in basis points plus an
   optional minimum number of Member States (`QMRule.blockingBp`, `QMRule.blockingMinStates`),
   both taken from Art. 8(3) of the Internal Agreement as inputs.
4. Art. 9(4): the list of non-substantial amendments ("such as") is read as closed for the
   purpose of the model: changes other than an extension of the implementation period, a
   reassignment within the budget or a budget change within the limits are treated as
   substantial. A substantial amendment needs the Art. 14 procedure only if the amended measure
   exceeds the threshold.
5. Art. 9(4), third subparagraph, and Art. 14(4): the urgency procedure applies to individual
   and special measures and amendments, not to the adoption of new action programmes, and only
   where the Art. 14 procedure would otherwise apply: below the thresholds, and for
   non-substantial amendments, the Commission adopts alone anyway (`.commissionInforms`).
6. Art. 5(2) and (3): the partner's consent and the acceptability of the options are one input
   (`Partner.acceptsOption`).
7. Art. 7(2) and (3): adjustments of programming documents that are not substantial do not
   need the Art. 14 procedure.
8. Art. 8: the reference to the Financial Regulation of Art. 10(2) of the Internal Agreement is
   read as dynamic: Regulation 2015/323 until 5 December 2018, Regulation 2018/1877 from its
   entry into force (`EDFFinancial.entryIntoForce`), which repealed Regulation 2015/323.
9. "In advance" (Arts. 10(5) and 14(2)) means strictly before the event.
-/

namespace EuLaw.Programmes.EDF11

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Units, dates and envelope -/

/-- Helper for Arts. 5(3), 9(4) and recital 3: EUR `n` million in euro cents. -/
def eurMillion (n : Nat) : Nat := n * 100000000

/-- Art. 21: date of publication in the Official Journal (OJ L 58, 3.3.2015). -/
def published : Date := ⟨2015, 3, 3⟩

/-- Art. 21: entry into force on the third day following that of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 21: the Regulation entered into force on 6 March 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 3, 6⟩ := by decide

/-- Art. 21: the Regulation is in force on a date. -/
def inForce (d : Date) : Bool := decide (entryIntoForce ≤ d)

/-- Recital 3 (Internal Agreement): aggregate amount of the 11th EDF, EUR 30 506 million; the
    financial limits within which Art. 3(1) allocations are made. -/
def aggregateAmount : Nat := eurMillion 30506

/-- Recital 3: amount allocated to the ACP States, EUR 29 089 million. -/
def acpAmount : Nat := eurMillion 29089

/-- Recital 3: amount allocated to the OCTs, EUR 364,5 million. -/
def octAmount : Nat := 36450000000

/-- Recital 3: support expenditure of the Commission, EUR 1 052,5 million. -/
def supportExpenditure : Nat := 105250000000

/-- Recital 3: floor for impact measures within support expenditure, EUR 76,3 million. -/
def impactMeasuresFloor : Nat := 7630000000

/-- Recital 3: the three envelopes add up to the aggregate amount. -/
theorem recital3_split : acpAmount + octAmount + supportExpenditure = aggregateAmount := by decide

/-- Recital 3: the impact-measure floor fits within support expenditure. -/
theorem impactFloor_le : impactMeasuresFloor ≤ supportExpenditure := by decide

/-! ## Objectives (Art. 1) -/

/-- Art. 1(3): the Union aim that at least 90 % of overall external assistance over 2014-2020
    counts as ODA. Programming takes the aim into account; it is not an eligibility condition. -/
def odaAimMet (odaAmount totalExternal : Nat) : Bool :=
  decide (90 * totalExternal ≤ 100 * odaAmount)

/-- Art. 1(4): an action covered by and eligible under Regulation 1257/96 (humanitarian aid) is in
    principle not funded, unless needed for continuity of cooperation from crisis to stable
    conditions for development. -/
def fundableDespite1257 (eligibleUnder1257 continuityNeeded : Bool) : Bool :=
  !eligibleUnder1257 || continuityNeeded

/-! ## Allocation and programming (Arts. 3 to 7) -/

/-- Art. 3(1): the multiannual indicative allocations stay within the financial limits of
    Art. 2 of the Internal Agreement. -/
def withinFinancialLimits (allocations : List Nat) (limit : Nat) : Bool :=
  decide (allocations.sum ≤ limit)

/-- Art. 3(2)(a) to (d): the four bases of the differentiated approach. -/
inductive AllocationCriterion where
  | needs
  | capacities
  | commitmentsAndPerformance
  | potentialImpact
  deriving DecidableEq, Repr

/-- Art. 3(2), first subparagraph: the full list of criteria. -/
def allocationCriteria : List AllocationCriterion :=
  [.needs, .capacities, .commitmentsAndPerformance, .potentialImpact]

/-- Art. 3(2): every criterion is in the list, and there are four. -/
theorem allocationCriteria_complete (c : AllocationCriterion) :
    c ∈ allocationCriteria ∧ allocationCriteria.length = 4 := by
  cases c <;> decide

/-- Art. 3(2), second subparagraph, and Art. 6: situation of a partner country. -/
inductive Situation where
  | leastDeveloped
  | lowIncome
  | crisis
  | postCrisis
  | fragile
  | vulnerable
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2), second subparagraph: the countries most in need get priority in allocation. -/
def priorityInAllocation : Situation → Bool
  | .other => false
  | _ => true

/-- Art. 6(2): an ad hoc review of the cooperation strategy may be carried out for countries or
    regions in crisis, post-crisis or fragility situations. -/
def adHocReviewAvailable : Situation → Bool
  | .crisis | .postCrisis | .fragile => true
  | _ => false

/-- Art. 3(3): the EDF Committee holds an exchange of views on the allocation method (no
    opinion is required). -/
def allocationMethodNeedsOpinion : Bool := false

/-- Art. 4(2) and (3): how programming is undertaken. -/
inductive ProgrammingMode where
  /-- Art. 4(2): jointly with the partner country or region. -/
  | joint
  /-- Art. 4(3): specific provisions, the Commission managing the resources itself. -/
  | managedByCommission
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): joint programming, except in the circumstances of Art. 3(3) and 4(5) of
    Annex IV to the ACP-EU Partnership Agreement. -/
def programmingMode (specialCircumstances : Bool) : ProgrammingMode :=
  if specialCircumstances then .managedByCommission else .joint

/-- Art. 4(4): bilateral assistance concentrated, in principle, on at most three sectors. -/
def concentrationRespected (sectors : Nat) : Bool := decide (sectors ≤ 3)

/-- Art. 5(2)(a) to (e): the cases in which no strategy paper is required. -/
inductive Exemption where
  /-- Art. 5(2)(a): development plan accepted by the Commission. -/
  | developmentPlan
  /-- Art. 5(2)(b): joint multiannual programming document with the Member States. -/
  | jointProgramming
  /-- Art. 5(2)(c): existing Joint Framework Document. -/
  | jointFramework
  /-- Art. 5(2)(d): regions with a strategy jointly agreed with the Union. -/
  | regionalJointStrategy
  /-- Art. 5(2)(e): countries synchronising with a new national cycle starting on `start`. -/
  | newNationalCycle (start : Date)
  deriving DecidableEq, Repr

/-- Art. 5(2)(e): the national cycle must start before 1 January 2017. -/
def cycleCutoff : Date := ⟨2017, 1, 1⟩

/-- Art. 5(2): whether an exemption applies to a country (`isRegion = false`) or a region;
    point (d) is for regions only and point (e) for countries only. -/
def Exemption.applies (isRegion : Bool) : Exemption → Bool
  | .regionalJointStrategy => isRegion
  | .newNationalCycle start => !isRegion && decide (start < cycleCutoff)
  | _ => true

/-- Art. 5(2) and (3): a partner country or region for the strategy paper requirement. -/
structure Partner where
  /-- A region rather than a country. -/
  isRegion : Bool
  /-- Art. 5(3): initial allocation for the 2014-2020 period, in cents. -/
  initialAllocation : Nat
  /-- Art. 5(2): the situations of points (a) to (e) that exist. -/
  exemptions : List Exemption
  /-- Art. 5(2) and (3): consent of the partner, which accepts the option. -/
  acceptsOption : Bool
  deriving Repr

/-- Art. 5(3): the EUR 50 million ceiling for small allocations. -/
def smallAllocationCeiling : Nat := eurMillion 50

/-- Art. 5(3): the initial allocation does not exceed EUR 50 million. -/
def Partner.smallAllocation (p : Partner) : Bool :=
  decide (p.initialAllocation ≤ smallAllocationCeiling)

/-- Art. 5(2) and (3), last subparagraph: a strategy paper is required unless the partner
    accepts an option of Art. 5(2) or 5(3). -/
def Partner.strategyPaperRequired (p : Partner) : Bool :=
  !(p.acceptsOption && (p.exemptions.any (Exemption.applies p.isRegion) || p.smallAllocation))

/-- Art. 5(3): a small allocation accepted by the partner needs no strategy paper. -/
theorem small_no_paper (p : Partner) (ha : p.acceptsOption = true)
    (hs : p.initialAllocation ≤ smallAllocationCeiling) : p.strategyPaperRequired = false := by
  simp [Partner.strategyPaperRequired, Partner.smallAllocation, ha, hs]

/-- Art. 5(3), last subparagraph: without the partner's acceptance a strategy paper is always
    prepared. -/
theorem refusal_requires_paper (p : Partner) (ha : p.acceptsOption = false) :
    p.strategyPaperRequired = true := by
  simp [Partner.strategyPaperRequired, ha]

/-- Art. 5(5): elements of a multiannual indicative programme. -/
inductive MipElement where
  | prioritySectors
  | specificObjectives
  | expectedResults
  | performanceIndicators
  | overallAllocation
  | allocationPerPriorityArea
  | contributionToStrategy
  | contributionToAgendaForChange
  deriving DecidableEq, Repr

/-- Art. 5(5): all the required elements. -/
def mipElements : List MipElement :=
  [.prioritySectors, .specificObjectives, .expectedResults, .performanceIndicators,
    .overallAllocation, .allocationPerPriorityArea, .contributionToStrategy,
    .contributionToAgendaForChange]

/-- Art. 5(4) and (5): a multiannual indicative programme. -/
structure Mip where
  /-- Art. 5(5): the elements it sets out. -/
  elements : List MipElement
  /-- Art. 5(4): based on a dialogue with the partner (not in the Art. 4(3) case). -/
  dialogue : Bool
  /-- Art. 5(4): subject of an agreement with the partner. -/
  agreed : Bool
  deriving Repr

/-- Art. 5(4) and (5): the programme sets out every element and, except in the circumstances
    of Art. 4(3), rests on dialogue and agreement with the partner. -/
def Mip.lawful (m : Mip) (specialCircumstances : Bool) : Bool :=
  mipElements.all m.elements.contains && (specialCircumstances || (m.dialogue && m.agreed))

/-- Art. 5(1) and (6): level of a programming document. -/
inductive Level where
  | national
  | regional
  | intraACP
  deriving DecidableEq, Repr

/-- Art. 5(1) and (6): who draws up the strategy paper. -/
inductive Drafter where
  /-- Art. 5(1): the Union and the partner country or region. -/
  | unionAndPartner
  /-- Art. 5(6): the Commission and the ACP through the ACP secretariat. -/
  | commissionAndAcpSecretariat
  deriving DecidableEq, Repr

/-- Art. 5(1) and (6): the drafter by level. -/
def drafter : Level → Drafter
  | .intraACP => .commissionAndAcpSecretariat
  | _ => .unionAndPartner

/-! ## The procedures (Art. 14) and their use (Arts. 7 and 9) -/

/-- Art. 14(3): a vote cast in the EDF Committee, in the IF Committee (Art. 16(1)) or in the
    Council or Coreper (Arts. 14(3) and 15(b)). -/
inductive Vote where
  | favour
  | against
  | abstain
  deriving DecidableEq, Repr

/-- Art. 14(3): a Member State's ballot with its weight under Art. 8(2) of the Internal
    Agreement (an input). -/
structure Ballot where
  /-- Weighted votes of the Member State. -/
  weight : Nat
  /-- Its vote. -/
  vote : Vote
  deriving Repr

/-- Art. 14(3) and Art. 9(4): the qualified majority and blocking minority of Art. 8(3) of the
    Internal Agreement (inputs). -/
structure QMRule where
  /-- Share of the weighted votes required, in basis points. -/
  thresholdBp : Nat
  /-- Minimum number of Member States in the majority. -/
  minStates : Nat
  /-- Art. 9(4): share of the weighted votes forming a blocking minority, in basis points. -/
  blockingBp : Nat
  /-- Art. 9(4): minimum number of Member States in a blocking minority (0 if none). -/
  blockingMinStates : Nat
  deriving Repr

/-- Helper for Art. 14(3): the total weighted votes. -/
def totalWeight : List Ballot → Nat
  | [] => 0
  | b :: bs => b.weight + totalWeight bs

/-- Helper for Art. 14(3): the weighted votes cast as `v`. -/
def weightOf (v : Vote) : List Ballot → Nat
  | [] => 0
  | b :: bs => (if b.vote = v then b.weight else 0) + weightOf v bs

/-- Helper for Art. 14(3): the number of Member States voting `v`. -/
def countOf (v : Vote) : List Ballot → Nat
  | [] => 0
  | b :: bs => (if b.vote = v then 1 else 0) + countOf v bs

/-- Helper for Art. 14(3): votes for and against never exceed the total. -/
theorem favour_add_against_le (bs : List Ballot) :
    weightOf .favour bs + weightOf .against bs ≤ totalWeight bs := by
  induction bs with
  | nil => simp [weightOf, totalWeight]
  | cons b bs ih =>
    simp only [weightOf, totalWeight]
    cases hv : b.vote <;> simp <;> omega

/-- Art. 14(3), Art. 15(b) and Art. 16(1): a qualified majority of weighted votes for `v`. -/
def qualifiedMajority (r : QMRule) (v : Vote) (bs : List Ballot) : Bool :=
  decide (r.thresholdBp * totalWeight bs ≤ weightOf v bs * 10000) &&
    decide (r.minStates ≤ countOf v bs)

/-- Art. 14(3): a lower threshold is easier to reach. -/
theorem qualifiedMajority_antitone {r r' : QMRule} (ht : r.thresholdBp ≤ r'.thresholdBp)
    (hs : r.minStates ≤ r'.minStates) (v : Vote) (bs : List Ballot)
    (h : qualifiedMajority r' v bs = true) : qualifiedMajority r v bs = true := by
  simp only [qualifiedMajority, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  have hm : r.thresholdBp * totalWeight bs ≤ r'.thresholdBp * totalWeight bs :=
    Nat.mul_le_mul_right _ ht
  omega

/-- Art. 14(3): with a threshold above one half, there cannot be a qualified majority both for
    and against the same draft. -/
theorem qualifiedMajority_exclusive (r : QMRule) (bs : List Ballot) (hr : 5000 < r.thresholdBp)
    (hpos : 0 < totalWeight bs) :
    ¬ (qualifiedMajority r .favour bs = true ∧ qualifiedMajority r .against bs = true) := by
  intro ⟨h1, h2⟩
  simp only [qualifiedMajority, Bool.and_eq_true, decide_eq_true_eq] at h1 h2
  have hs := favour_add_against_le bs
  have hm : 5001 * totalWeight bs ≤ r.thresholdBp * totalWeight bs :=
    Nat.mul_le_mul_right _ (show 5001 ≤ r.thresholdBp by omega)
  omega

/-- Art. 9(4), second subparagraph: the Member States supporting a withdrawal request (voting
    `favour` on it) form a blocking minority. -/
def blockingMinority (r : QMRule) (bs : List Ballot) : Bool :=
  decide (r.blockingBp * totalWeight bs ≤ weightOf .favour bs * 10000) &&
    decide (r.blockingMinStates ≤ countOf .favour bs)

/-- Art. 9(4): when the blocking minority and the qualified majority together exceed all the
    votes, a blocking minority for withdrawal leaves no qualified majority against it. -/
theorem blocking_excludes_majority (r : QMRule) (bs : List Ballot)
    (hr : 10000 < r.thresholdBp + r.blockingBp) (hpos : 0 < totalWeight bs)
    (h : blockingMinority r bs = true) : qualifiedMajority r .against bs = false := by
  simp only [blockingMinority, Bool.and_eq_true, decide_eq_true_eq] at h
  cases hq : qualifiedMajority r .against bs with
  | false => rfl
  | true =>
    simp only [qualifiedMajority, Bool.and_eq_true, decide_eq_true_eq] at hq
    have hs := favour_add_against_le bs
    have hd : (r.thresholdBp + r.blockingBp) * totalWeight bs =
        r.thresholdBp * totalWeight bs + r.blockingBp * totalWeight bs := Nat.add_mul _ _ _
    have hm : 10001 * totalWeight bs ≤ (r.thresholdBp + r.blockingBp) * totalWeight bs :=
      Nat.mul_le_mul_right _ (show 10001 ≤ r.thresholdBp + r.blockingBp by omega)
    omega

/-- Art. 14(3): the opinion of the EDF Committee. -/
inductive Opinion where
  | favourable
  | unfavourable
  /-- No qualified majority either way (assumption 2). -/
  | noOpinion
  deriving DecidableEq, Repr

/-- Art. 14(3): the opinion delivered by qualified majority on the draft measures. -/
def opinion (r : QMRule) (bs : List Ballot) : Opinion :=
  if qualifiedMajority r .favour bs then .favourable
  else if qualifiedMajority r .against bs then .unfavourable
  else .noOpinion

/-- Art. 14(3): with a threshold above one half, a qualified majority against yields an
    unfavourable opinion. -/
theorem opinion_unfavourable (r : QMRule) (bs : List Ballot) (hr : 5000 < r.thresholdBp)
    (hpos : 0 < totalWeight bs) (h : qualifiedMajority r .against bs = true) :
    opinion r bs = .unfavourable := by
  have hx := qualifiedMajority_exclusive r bs hr hpos
  cases hf : qualifiedMajority r .favour bs with
  | true => exact absurd ⟨hf, h⟩ hx
  | false => simp [opinion, hf, h]

/-- Art. 14(3): the longest time limit the chair may set for the opinion. -/
def maxOpinionDays : Nat := 30

/-- Art. 14(3): the chair's time limit is lawful. -/
def opinionLimitLawful (days : Nat) : Bool := decide (days ≤ maxOpinionDays)

/-- Art. 14(3): day number of the last day for the opinion, the chair's limit capped at
    30 days from submission of the draft. -/
def opinionDeadline (hol : List Date) (submitted : Date) (chairDays : Nat) : Nat :=
  periodEnd hol submitted (.days (min chairDays maxOpinionDays))

/-- Art. 14(3): the Committee has at least the chair's limit, up to 30 days. -/
theorem opinionDeadline_ge (hol : List Date) (s : Date) (d : Nat) :
    s.toDays + min d maxOpinionDays ≤ opinionDeadline hol s d :=
  days_le_periodEnd hol s _

/-- Art. 14(3): measures are in accordance with the opinion: as drafted after a favourable
    opinion, or when no opinion is delivered (assumption 2); never after an unfavourable one. -/
def inAccordance (o : Opinion) (asDrafted : Bool) : Bool :=
  match o with
  | .favourable => asDrafted
  | .unfavourable => false
  | .noOpinion => true

/-- Art. 14(3), third subparagraph: maximum deferral, 30 days, prolonged by up to 30 days in
    exceptional circumstances. -/
def maxDeferralDays (exceptional : Bool) : Nat := if exceptional then 60 else 30

/-- Art. 14(3): the deferral never exceeds 60 days. -/
theorem maxDeferralDays_le (e : Bool) : maxDeferralDays e ≤ 60 := by
  cases e <;> decide

/-- Art. 14(3): day number of the end of the deferral, counted from the communication to the
    Council. -/
def deferralEnd (hol : List Date) (communicated : Date) (exceptional : Bool) : Nat :=
  periodEnd hol communicated (.days (maxDeferralDays exceptional))

/-- Art. 14(3): result of the procedure for measures adopted by the Commission. -/
inductive Result where
  /-- The measures apply immediately. -/
  | appliesImmediately
  /-- The measures apply at the end of the deferral. -/
  | appliesAfterDeferral
  /-- The Council took a different decision within the deferral. -/
  | councilDecision
  deriving DecidableEq, Repr

/-- Art. 14(3): measures in accordance apply immediately; otherwise they are communicated to
    the Council, which may, by the same qualified majority and within the deferral, take a
    different decision. -/
def result (r : QMRule) (o : Opinion) (asDrafted : Bool) (hol : List Date) (communicated : Date)
    (exceptional : Bool) (council : Option (Date × List Ballot)) : Result :=
  if inAccordance o asDrafted then .appliesImmediately
  else
    match council with
    | some (d, bs) =>
      if d.toDays ≤ deferralEnd hol communicated exceptional && qualifiedMajority r .favour bs
      then .councilDecision else .appliesAfterDeferral
    | none => .appliesAfterDeferral

/-- Art. 14(3): after a favourable opinion, measures adopted as drafted apply immediately,
    whatever the Council does. -/
theorem favourable_applies (r : QMRule) (hol : List Date) (c : Date) (e : Bool)
    (council : Option (Date × List Ballot)) :
    result r .favourable true hol c e council = .appliesImmediately := by
  simp [result, inAccordance]

/-- Art. 14(4): last day (day number) for submitting urgent measures to the EDF Committee,
    at the latest 14 days after adoption. -/
def urgentSubmissionDeadline (hol : List Date) (adopted : Date) : Nat :=
  periodEnd hol adopted (.days 14)

/-- Art. 14(4): the chair has at least 14 days after adoption. -/
theorem urgentSubmission_ge (hol : List Date) (a : Date) :
    a.toDays + 14 ≤ urgentSubmissionDeadline hol a :=
  days_le_periodEnd hol a 14

/-- Art. 14(4), third subparagraph: urgent measures are repealed immediately on a negative
    opinion; otherwise they stay in force for the duration of the document or measure. -/
def urgentMeasureRepealed (o : Opinion) : Bool := o == .unfavourable

/-- Art. 14(2), second subparagraph: the Committee is informed in advance of the suspension (or
    resumption) of a budget support programme it gave a positive opinion on. -/
def budgetSupportInformedInTime (informed event : Date) : Bool := decide (informed < event)

/-- Arts. 7 and 9: the decision route. -/
inductive Route where
  /-- Art. 14(1) to (3): the EDF Committee procedure. -/
  | committee
  /-- Art. 14(4): the urgency procedure. -/
  | urgency
  /-- Art. 9(4): adoption by the Commission, informing the Committee within one month. -/
  | commissionInforms
  /-- Art. 7(2): adjustment without the procedure (assumption 7). -/
  | noProcedure
  deriving DecidableEq, Repr

/-- Art. 7: a step concerning programming documents. -/
inductive ProgrammingStep where
  /-- Art. 7(1): approval, with the indicative allocations. -/
  | approval
  /-- Art. 7(3): substantial modification of the strategy, documents or allocation. -/
  | substantialModification
  /-- Art. 7(4): modification on imperative grounds of urgency. -/
  | urgentModification
  /-- Art. 7(2): other adjustment after the reviews of Annex IV. -/
  | adjustment
  deriving DecidableEq, Repr

/-- Art. 7(1), (3) and (4): the route for programming documents. -/
def programmingRoute : ProgrammingStep → Route
  | .approval | .substantialModification => .committee
  | .urgentModification => .urgency
  | .adjustment => .noProcedure

/-- Art. 7(1), second subparagraph: transmission to the Joint Parliamentary Assembly at the same
    time as to the EDF Committee. -/
def jpaTransmissionLawful (toCommittee toJpa : Date) : Bool := decide (toJpa = toCommittee)

/-- Art. 7(1), third subparagraph: a country or region without a signed programming document
    remains eligible only under the conditions of Art. 4(3). -/
def eligibleWithoutSignedDocument (art4_3Conditions : Bool) : Bool := art4_3Conditions

/-! ## Action programmes and measures (Art. 9) -/

/-- Art. 9(1), (3) and (5): kinds of financing decision. -/
inductive MeasureKind where
  | annualProgramme
  | multiannualProgramme
  | individualMeasure
  | specialMeasure
  /-- Art. 9(5): action programmes for support expenditure (Art. 6 of the Internal Agreement). -/
  | supportExpenditureProgramme
  deriving DecidableEq, Repr

/-- Art. 9(1), second subparagraph: multiannual programmes only for recurrent actions and for up
    to three years. -/
def multiannualLawful (recurrent : Bool) (years : Nat) : Bool := recurrent && decide (years ≤ 3)

/-- Art. 9(3): grounds for a special measure: the Art. 4(3) circumstances, or unforeseen and
    duly justified needs or exceptional circumstances. -/
def specialMeasureGround (art4_3 unforeseenNeeds exceptional : Bool) : Bool :=
  art4_3 || unforeseenNeeds || exceptional

/-- Art. 9(4) and (5): threshold above which the EDF Committee procedure applies (`none`:
    always). -/
def committeeThreshold : MeasureKind → Option Nat
  | .specialMeasure => some (eurMillion 10)
  | .supportExpenditureProgramme => none
  | _ => some (eurMillion 5)

/-- Art. 9(4) and (5): the measure needs the Art. 14 procedure (Union assistance exceeding the
    threshold). -/
def needsCommittee (k : MeasureKind) (amount : Nat) : Bool :=
  match committeeThreshold k with
  | none => true
  | some t => decide (t < amount)

/-- Art. 9(4): a larger amount never escapes the procedure. -/
theorem needsCommittee_mono (k : MeasureKind) {a b : Nat} (hab : a ≤ b)
    (h : needsCommittee k a = true) : needsCommittee k b = true := by
  unfold needsCommittee at *
  cases hk : committeeThreshold k with
  | none => rfl
  | some t =>
    rw [hk] at h
    simp only [decide_eq_true_eq] at h ⊢
    omega

/-- Art. 9(4): a special measure needing the procedure would need it as an individual measure. -/
theorem special_implies_individual (a : Nat) (h : needsCommittee .specialMeasure a = true) :
    needsCommittee .individualMeasure a = true := by
  simp only [needsCommittee, committeeThreshold, eurMillion, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 9(4): the converse fails: EUR 7 million needs the procedure as an individual measure but
    not as a special measure. -/
theorem special_threshold_higher :
    needsCommittee .individualMeasure (eurMillion 7) = true ∧
      needsCommittee .specialMeasure (eurMillion 7) = false := by decide

/-- Art. 9(4), first subparagraph: kinds of amendment. -/
inductive Amendment where
  | extendPeriod
  | reassignWithinBudget
  /-- An increase or reduction of the budget by `delta` cents. -/
  | budgetChange (delta : Nat)
  /-- Any other change (assumption 4). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(4): ceiling of a non-substantial budget change, EUR 10 million. -/
def amendmentCap : Nat := eurMillion 10

/-- Art. 9(4): a non-substantial amendment: a technical adjustment, a budget change below 20 %
    of the initial budget and not exceeding EUR 10 million, not substantially affecting the
    objectives. -/
def nonSubstantial (initialBudget : Nat) (a : Amendment) (affectsObjectives : Bool) : Bool :=
  !affectsObjectives &&
    match a with
    | .extendPeriod | .reassignWithinBudget => true
    | .budgetChange d => decide (d * 100 < 20 * initialBudget) && decide (d ≤ amendmentCap)
    | .other => false

/-- Art. 9(4): a non-substantial budget change stays below 20 % and within EUR 10 million. -/
theorem nonSubstantial_bounds (b d : Nat) (af : Bool)
    (h : nonSubstantial b (.budgetChange d) af = true) :
    d * 5 < b ∧ d ≤ amendmentCap := by
  simp only [nonSubstantial, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 9(4): the EUR 10 million cap binds for large programmes: 15 % of EUR 100 million is
    substantial. -/
theorem cap_binds :
    nonSubstantial (eurMillion 100) (.budgetChange (eurMillion 15)) false = false := by decide

/-- Art. 9(4): the adoption route of a new programme or measure. -/
def adoptionRoute (k : MeasureKind) (amount : Nat) (urgent : Bool) : Route :=
  if needsCommittee k amount then
    if urgent && (k == .individualMeasure || k == .specialMeasure) then .urgency else .committee
  else .commissionInforms

/-- Art. 9(4) and (5): the route of an amendment (assumptions 4 and 5). -/
def amendmentRoute (k : MeasureKind) (amendedAmount initialBudget : Nat) (a : Amendment)
    (affectsObjectives urgent : Bool) : Route :=
  if k == .supportExpenditureProgramme then .committee
  else if nonSubstantial initialBudget a affectsObjectives then .commissionInforms
  else if needsCommittee k amendedAmount then (if urgent then .urgency else .committee)
  else .commissionInforms

/-- Art. 9(4) (assumption 5): the urgency procedure is used only where the Art. 14 procedure
    would otherwise apply. -/
theorem urgency_only_above_threshold (k : MeasureKind) (a : Nat) (u : Bool)
    (h : adoptionRoute k a u = .urgency) : needsCommittee k a = true := by
  unfold adoptionRoute at h
  cases hn : needsCommittee k a with
  | true => rfl
  | false => simp [hn] at h

/-- Art. 9(5): support expenditure programmes always go through the Committee. -/
theorem supportExpenditure_committee (amount : Nat) :
    adoptionRoute .supportExpenditureProgramme amount false = .committee := by
  simp [adoptionRoute, needsCommittee, committeeThreshold]

/-- Art. 9(4), third subparagraph (assumption 5): a new annual programme never uses the
    urgency procedure. -/
theorem annual_not_urgent (a : Nat) (u : Bool) : adoptionRoute .annualProgramme a u ≠ .urgency := by
  unfold adoptionRoute
  cases u <;> simp <;> split <;> simp

/-- Art. 9(4), first subparagraph: day number of the last day for informing the EDF Committee,
    one month after adoption. -/
def informDeadline (hol : List Date) (adopted : Date) : Nat := periodEnd hol adopted (.months 1)

/-- Art. 9(4), second subparagraph: the fate of a project whose withdrawal is requested. -/
inductive Withdrawal where
  /-- No blocking minority: the programme is adopted with the project. -/
  | kept
  /-- Withdrawn and later resubmitted as an individual measure under Art. 14. -/
  | resubmittedAsIndividualMeasure
  /-- Withdrawn and not pursued (the Commission, in line with the Member States' views). -/
  | dropped
  deriving DecidableEq, Repr

/-- Art. 9(4), second subparagraph: outcome of a withdrawal request. -/
def withdrawal (r : QMRule) (bs : List Ballot) (commissionDrops : Bool) : Withdrawal :=
  if blockingMinority r bs then
    if commissionDrops then .dropped else .resubmittedAsIndividualMeasure
  else .kept

/-! ## Additional contributions, taxes and financial interests (Arts. 8, 10 to 13) -/

/-- Art. 8: the EDF Financial Regulation applied to implementation. -/
inductive FinancialRegulation where
  | reg2015_323
  | reg2018_1877
  deriving DecidableEq, Repr

/-- Art. 8 (assumption 8): the EDF Financial Regulation applicable on a date. -/
def financialRegulation (d : Date) : FinancialRegulation :=
  if EuLaw.Programmes.EDFFinancial.entryIntoForce ≤ d then .reg2018_1877 else .reg2015_323

/-- Art. 10(1): additional voluntary contributions do not change the overall allocation of the
    11th EDF. -/
def overallAllocationAfter (allocation _voluntary : Nat) : Nat := allocation

/-- Art. 10(2): earmarking only in duly justified circumstances; earmarked contributions
    entrusted to the Commission are assigned revenue. -/
def earmarkingAllowed (dulyJustified : Bool) : Bool := dulyJustified

/-- Art. 10(2): earmarked contributions entrusted to the Commission are assigned revenue. -/
def assignedRevenue (earmarked entrustedToCommission : Bool) : Bool :=
  earmarked && entrustedToCommission

/-- Art. 10(5): whom the contributing Member State informs. -/
inductive Informed where
  /-- The Council and the EDF Committee (contributions to the Commission). -/
  | councilAndEdfCommittee
  /-- The Council and the IF Committee (contributions to the EIB). -/
  | councilAndIfCommittee
  deriving DecidableEq, Repr

/-- Art. 10(5): the bodies to inform, by entrusted entity. -/
def informedBodies (toEib : Bool) : Informed :=
  if toEib then .councilAndIfCommittee else .councilAndEdfCommittee

/-- Art. 10(5): the information is given in advance. -/
def contributionInformedInTime (informed contributed : Date) : Bool :=
  decide (informed < contributed)

/-- Art. 10(4): changes resulting from contributions follow Art. 9. -/
def contributionChangeRoute (k : MeasureKind) (amendedAmount initialBudget : Nat)
    (a : Amendment) (affectsObjectives urgent : Bool) : Route :=
  amendmentRoute k amendedAmount initialBudget a affectsObjectives urgent

/-- Art. 11: Union assistance does not generate specific taxes, duties or charges; such taxes
    are eligible only under the conditions of the EDF Financial Regulation. -/
def taxEligible (generatedByAssistance meetsFinancialRegulation : Bool) : Bool :=
  !generatedByAssistance && meetsFinancialRegulation

/-- Art. 12(2) and (3): bodies with audit, verification or investigation powers. -/
inductive Controller where
  | commission
  | courtOfAuditors
  | olaf
  deriving DecidableEq, Repr

/-- Art. 12(4): agreements, contracts and grant decisions empower the three controllers. -/
def agreementCompliant (empowered : List Controller) : Bool :=
  [Controller.commission, .courtOfAuditors, .olaf].all empowered.contains

/-- Art. 13: the source of the rules on nationality and origin (not modelled further). -/
def nationalityOriginSource : String :=
  "Article 20 of Annex IV to the ACP-EU Partnership Agreement"

/-! ## African Peace Facility (Art. 15) -/

/-- Art. 15(a) and (b): the steps before a Peace Facility action programme is adopted. -/
structure ApfProgramme where
  /-- Art. 15(a): request of the African Union. -/
  auRequest : Bool
  /-- Art. 15(a): endorsed by the ACP Committee of Ambassadors. -/
  acpEndorsed : Bool
  /-- Art. 15(a): annex with the decision-making procedures per type of intervention. -/
  hasProcedureAnnex : Bool
  /-- Art. 15(b): discussed by the Council working groups and the Political and Security
      Committee. -/
  discussed : Bool
  deriving Repr

/-- Art. 15(b): the Commission may adopt the programme once Coreper approves it by the qualified
    majority of Art. 8(3) of the Internal Agreement. -/
def apfAdoptable (r : QMRule) (p : ApfProgramme) (coreper : List Ballot) : Bool :=
  p.auRequest && p.acpEndorsed && p.hasProcedureAnnex && p.discussed &&
    qualifiedMajority r .favour coreper

/-- Art. 15(d): an intervention needs the prior approval of the Political and Security
    Committee; for a new peace support operation the working groups are consulted first. -/
def apfInterventionMayProceed (pscApproved newPeaceSupportOperation consulted : Bool) : Bool :=
  pscApproved && (!newPeaceSupportOperation || consulted)

/-- Art. 15, last subparagraph: the Commission's evaluation of the Facility, no later than
    2018. -/
def apfEvaluationDeadline : Date := ⟨2018, 12, 31⟩

/-! ## Investment Facility Committee (Art. 16) -/

/-- Art. 16(1): participants in the IF Committee. -/
inductive IfParticipant where
  | memberState
  | commission
  | councilSecretariatObserver
  | eeasObserver
  deriving DecidableEq, Repr

/-- Art. 16(1): only the members designated by the Member States (or alternates) vote. -/
def ifVotes : IfParticipant → Bool
  | .memberState => true
  | _ => false

/-- Art. 16(1): the chair's two-year term. -/
def chairTermEnd (elected : Date) : Date := elected.addMonths 24

/-- Art. 16(1): at least four meetings a year. -/
def meetingsSufficient (meetings : Nat) : Bool := decide (4 ≤ meetings)

/-- Art. 16(2) and (3): proposals put to the IF Committee or decided by the EIB. -/
inductive IfMatter where
  /-- Art. 16(2)(a) to (d): guidelines, strategies and business plans, annual reports,
      policy documents (for approval). -/
  | approvalMatter
  /-- Art. 16(3)(a): interest subsidy. -/
  | interestSubsidy
  /-- Art. 16(3)(b): IF investment after a negative opinion of the Commission. -/
  | afterCommissionNegative
  /-- Art. 16(3)(c): other IF proposals under the operational guidelines. -/
  | otherIfProposal
  /-- Art. 16(3)(d): the EIB's result measurement framework. -/
  | resultFramework
  /-- Art. 16(6), third subparagraph: own-resources loans and IF investments needing no
      opinion. -/
  | noOpinionRequired
  deriving DecidableEq, Repr

/-- Art. 16(6), first subparagraph: the EIB does not proceed with a matter of Art. 16(3)(a) to
    (c) without a favourable opinion; Art. 16(2) matters need approval. -/
def requiresFavourable : IfMatter → Bool
  | .approvalMatter | .interestSubsidy | .afterCommissionNegative | .otherIfProposal => true
  | _ => false

/-- Art. 16(6): the EIB may go ahead (it may still decide not to). -/
def eibMayProceed (m : IfMatter) (favourable : Bool) : Bool := !requiresFavourable m || favourable

/-- Art. 16(6), fourth subparagraph: after a negative opinion on an interest subsidy the EIB may
    still grant the loan, without the subsidy. -/
def loanWithoutSubsidyAllowed : Bool := true

/-- Art. 16(5), last subparagraph: the Commission's opinion on an EIB proposal. -/
inductive CommissionStance where
  | negative
  | deemedFavourable
  | pending
  deriving DecidableEq, Repr

/-- Art. 16(5): day number of the end of the Commission's three weeks. -/
def commissionWindowEnd (hol : List Date) (submitted : Date) : Nat :=
  periodEnd hol submitted (.weeks 3)

/-- Art. 16(5): the Commission is deemed favourable unless it notifies a negative opinion within
    three weeks of submission. -/
def commissionStance (hol : List Date) (submitted asOf : Date) (negative : Option Date) :
    CommissionStance :=
  match negative with
  | some n =>
    if n.toDays ≤ commissionWindowEnd hol submitted then .negative
    else if commissionWindowEnd hol submitted < asOf.toDays then .deemedFavourable else .pending
  | none => if commissionWindowEnd hol submitted < asOf.toDays then .deemedFavourable else .pending

/-- Art. 16(5): the final proposal is submitted to the Commission at least two weeks before it
    is sent to the IF Committee. -/
def finalProposalInTime (toCommission toIf : Date) : Bool :=
  decide (toCommission.toDays + 14 ≤ toIf.toDays)

/-- Art. 16(6), fifth subparagraph: the EIB may increase an IF loan or investment by up to 20 %,
    keeping its essential objective. -/
def increaseWithinDiscretion (original new : Nat) (objectiveUnchanged : Bool) : Bool :=
  objectiveUnchanged && decide (new * 100 ≤ original * 120)

/-- Art. 16(6): an increase within the EIB's discretion is at most 20 %. -/
theorem increase_bound (o n : Nat) (h : increaseWithinDiscretion o n true = true) :
    n * 5 ≤ o * 6 := by
  simp only [increaseWithinDiscretion, Bool.true_and, decide_eq_true_eq] at h
  omega

/-- Art. 16(6), sixth subparagraph: an increase of an Art. 2(7) interest subsidy needs a new IF
    Committee opinion. -/
def subsidyIncreaseNeedsOpinion (subsidyIncreased : Bool) : Bool := subsidyIncreased

/-- Art. 16(3), second subparagraph: a sub-allocation under a global allocation respects the
    maximum per project. -/
def subAllocationLawful (amount maxPerProject : Nat) : Bool := decide (amount ≤ maxPerProject)

/-! ## Third countries, monitoring and reporting (Arts. 17 to 20) -/

/-- Art. 17: participants in regional cooperation. -/
inductive Participant where
  | acpState
  | nonAcpDevelopingCountry
  | regionalBodyWithAcp
  | oct
  | outermostRegion
  deriving DecidableEq, Repr

/-- Art. 17: eligibility for the regional funds of Art. 1(2)(a)(i) of the Internal Agreement. -/
def eligibleForRegionalFunds (p : Participant) (commissionDecides regionalOrCrossBorder
    compliesArt6AnnexIV eligibleOtherInstrument : Bool) : Bool :=
  match p with
  | .acpState => true
  | .nonAcpDevelopingCountry | .regionalBodyWithAcp =>
    commissionDecides && regionalOrCrossBorder && compliesArt6AnnexIV && eligibleOtherInstrument
  | .oct | .outermostRegion => false

/-- Art. 17: OCTs and outermost regions take part with funding additional to those funds. -/
def additionalFunding : Participant → Bool
  | .oct | .outermostRegion => true
  | _ => false

/-- Art. 17: OCTs and outermost regions never draw on the regional ACP funds. -/
theorem additional_not_regional (p : Participant) (h : additionalFunding p = true)
    (a b c d : Bool) : eligibleForRegionalFunds p a b c d = false := by
  cases p <;> simp_all [additionalFunding, eligibleForRegionalFunds]

/-- Art. 18(4): the annual implementation report is due from 2016. -/
def annualReportDue (year : Nat) : Bool := decide (2016 ≤ year)

/-- Art. 18(4): recipients of the annual report. -/
inductive Recipient where
  | council
  | europeanParliament
  | eesc
  | committeeOfRegions
  deriving DecidableEq, Repr

/-- Art. 18(4): the report is submitted to the Council and sent to the three other bodies. -/
def reportRecipients : List Recipient := [.council, .europeanParliament, .eesc, .committeeOfRegions]

/-- Art. 18(2): the Commission reports back on follow-up actions one year after the discussion
    in the EDF Committee. -/
def followUpReportDate (discussed : Date) : Date := discussed.addMonths 12

/-- Art. 18(7): the performance review, at the latest by the end of 2018. -/
def performanceReviewDeadline : Date := ⟨2018, 12, 31⟩

/-- Art. 18(8): the mid-term review of the IF is carried out by an independent external
    expert. -/
def ifMidTermReviewIndependent : Bool := true

/-- Art. 19: the climate and biodiversity estimate is annual and uses the Rio markers. -/
def climateTracking : String := "annual estimate; Rio markers (OECD methodology)"

/-- Art. 20: the Regulation applies in accordance with Decision 2010/427/EU (EEAS). -/
def eeasDecision : String := "Council Decision 2010/427/EU"

/-! ## Order of dates and non-vacuity -/

/-- Arts. 5(2)(e), 15, 18(7) and 21: entry into force precedes the 2017 cycle cut-off, and the
    performance review and the Peace Facility evaluation fall at the end of 2018. -/
theorem dates_ordered :
    entryIntoForce < cycleCutoff ∧ cycleCutoff < performanceReviewDeadline ∧
      performanceReviewDeadline = apfEvaluationDeadline := by decide

/-- Art. 9(4) and Art. 14(3): non-vacuity: an annual programme of EUR 20 million goes to the
    Committee, obtains a favourable opinion and applies immediately. -/
theorem witness :
    adoptionRoute .annualProgramme (eurMillion 20) false = .committee ∧
      opinion ⟨7000, 2, 3000, 0⟩ [⟨60, .favour⟩, ⟨20, .favour⟩, ⟨20, .against⟩] = .favourable ∧
      result ⟨7000, 2, 3000, 0⟩ .favourable true [] ⟨2026, 1, 5⟩ false none =
        .appliesImmediately := by decide

end EuLaw.Programmes.EDF11
