import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Financial support to transport infrastructure projects: Regulation (EEC) No 4048/88

Source: Council Regulation (EEC) No 4048/88 of 19 December 1988 on the grant of financial
support to transport infrastructure projects, OJ L 356, 24.12.1988, pp. 5-6, ELI
<http://data.europa.eu/eli/reg/1988/4048/oj>, CELEX 31988R4048.

## Version used

The original text 31988R4048, read on EUR-Lex on 24 December 2026. It was never amended or
consolidated. EUR-Lex marks it "In force", with date of effect 24 December 1988 and "No end
date". The Regulation is however spent in substance: Art. 1 grants support only "within the
limit of the appropriations entered in the 1988 and 1989 budgets", so no new support can be
granted under it, and Arts. 2 and 3 only govern support granted under it. No repealing act
exists. The module models what the text says, with its budget years.

## Checked figures and rules

* Art. 1: within the appropriations of the 1988 and 1989 budgets, and under the conditions of
  Arts. 2 and 3, the Community contributes to the cost of eleven listed projects (Project 1,
  studies and preparatory work, to Project 11, transalpine routes to Italy).
* Art. 2(1): support may not exceed 25 % of the total cost of each project or of the stage
  supported; up to 50 % for studies carried out preparatory to construction work.
* Art. 2(2): contributions from all Community budget sources shall not normally exceed 50 % of
  the total cost of the project or of the part assisted, save where Community provisions
  stipulate higher rates.
* Art. 2(3): an advance payment of no more than 40 % of the Community contribution may be
  provided to accelerate the execution of projects.
* Art. 2(4): the amount of the contributions is decided by the Commission in agreement with the
  Member States involved.
* Art. 3(1): where a project has not been carried out as planned, or the conditions are not
  fulfilled, the Commission may reduce or cancel the support by decision; any sum paid
  incorrectly is repaid by the beneficiary within 12 months of notification of the decision.
* Art. 3(2): on-the-spot checks or inquiries are carried out by the competent authorities of
  the Member State concerned and by representatives of the Commission or other persons it
  authorises; the Commission informs the Member State in advance.
* Art. 3(3): the four purposes (a) to (d) of the checks.
* Art. 3(4): the Commission may suspend payment if a check reveals irregularities, or a
  substantial change in the nature or conditions of the project for which its approval has not
  been sought.
* Art. 4: entry into force on the day of publication, 24 December 1988.

## Assumptions

* Amounts are in whole currency units (for instance euro cents); rates are in basis points and
  caps are compared exactly by cross-multiplication, without division.
* Art. 2(1): the raised 50 % cap attaches to the kind of expenditure (studies preparatory to
  construction work), not to Project 1 as such; the cost base (whole project or stage) is an
  input.
* Art. 2(2): "save where Community provisions stipulate higher rates" is read as replacing the
  50 % ceiling by the higher rate of such a provision when there is one; a provision with a
  lower rate does not lower the ceiling here. "Normally" is not modelled further.
* Art. 3(1): the "sum paid incorrectly" is the part of the amount paid that exceeds the support
  as reduced or cancelled by the decision.
* Art. 3(1): the 12-month repayment period is computed under Regulation 1182/71 (Art. 3), which
  applies to acts of the Council, from the date of notification; public holidays are an input.
* Art. 3(2): "by the competent authorities of the Member State concerned and by
  representatives of the Commission" is read as a joint check needing both sides; the Commission
  side may be its representatives or other persons it authorises.
* The second sentence of Art. 3(2) is garbled in the English text ("The Commission deadlines
  for the performance of checks"); it is read as the Commission fixing the deadlines and
  informing the Member State in advance.
* Arts. 1 and 2(4) and 3 use "may": the model states when the Commission may act, not that it
  must.

Not modelled: the route sections listed under each project (kept only as a project label),
the Member States involved in each project, the budget appropriations themselves (an input),
Regulation 4059/86, and Arts. 206a and 209 of the EEC Treaty.
-/

namespace EuLaw.Transport.InfrastructureSupport1988

open EuLaw.Time

/-! ## Supported projects and budgets (Art. 1) -/

/-- Art. 1: the eleven projects listed in the Regulation. -/
inductive Project where
  /-- Art. 1, Project 1: studies and preparatory work. -/
  | studies
  /-- Art. 1, Project 2: combined transport network UK-Benelux-Modane-Turin-Bari. -/
  | combinedTransport
  /-- Art. 1, Project 3: RDS-TMC road traffic information system in the Rhone Valley. -/
  | rdsTmcRhone
  /-- Art. 1, Project 4: improvement of routes to the Iberian peninsula. -/
  | iberianRoutes
  /-- Art. 1, Project 5: infrastructure associated with the Channel tunnel. -/
  | channelTunnel
  /-- Art. 1, Project 6: high-speed railway London-Paris-Brussels-Amsterdam-Cologne. -/
  | highSpeedRail
  /-- Art. 1, Project 7: North-South transit route in Ireland (Dublin ring road). -/
  | irishTransit
  /-- Art. 1, Project 8: Scanlink, Ringsted-Odense electrification. -/
  | scanlink
  /-- Art. 1, Project 9: modernisation of transit routes to Greece. -/
  | greekTransit
  /-- Art. 1, Project 10: international links in frontier regions. -/
  | frontierLinks
  /-- Art. 1, Project 11: transalpine routes to Italy (Brenner, Verona-Bologna). -/
  | transalpine
  deriving DecidableEq, Repr

/-- Art. 1: the projects in the order of the Regulation. -/
def projects : List Project :=
  [.studies, .combinedTransport, .rdsTmcRhone, .iberianRoutes, .channelTunnel, .highSpeedRail,
   .irishTransit, .scanlink, .greekTransit, .frontierLinks, .transalpine]

/-- Art. 1: the number given to each project in the Regulation. -/
def Project.number : Project → Nat
  | .studies => 1
  | .combinedTransport => 2
  | .rdsTmcRhone => 3
  | .iberianRoutes => 4
  | .channelTunnel => 5
  | .highSpeedRail => 6
  | .irishTransit => 7
  | .scanlink => 8
  | .greekTransit => 9
  | .frontierLinks => 10
  | .transalpine => 11

/-- Art. 1: eleven projects are listed. -/
theorem project_count : projects.length = 11 := rfl

/-- Art. 1: the list follows the numbering 1 to 11 of the Regulation. -/
theorem projects_numbered : projects.map Project.number = List.range' 1 11 := rfl

/-- Art. 1: every project is in the list. -/
theorem mem_projects (p : Project) : p ∈ projects := by
  cases p <;> simp [projects]

/-- Art. 1: the budget years whose appropriations fund the support, 1988 and 1989. -/
def fundingBudgetYear (y : Nat) : Bool := y == 1988 || y == 1989

/-- Art. 1: no appropriation of a budget after 1989 can fund support under this Regulation;
    the support programme is spent. -/
theorem spent_after_1989 (y : Nat) (h : 1989 < y) : fundingBudgetYear y = false := by
  unfold fundingBudgetYear
  have h1 : y ≠ 1988 := by omega
  have h2 : y ≠ 1989 := by omega
  simp [h1, h2]

/-- Art. 1: the 2026 budget does not fund support under the Regulation. -/
theorem not_2026 : fundingBudgetYear 2026 = false := rfl

/-- Art. 1: support is granted only to a listed project, from a 1988 or 1989 appropriation,
    and within the appropriations available. -/
def withinArticle1 (year support available : Nat) : Bool :=
  fundingBudgetYear year && decide (support ≤ available)

/-- Art. 1: support above the appropriations available is never within Art. 1. -/
theorem above_appropriations (y s a : Nat) (h : a < s) : withinArticle1 y s a = false := by
  unfold withinArticle1
  simp [Nat.not_le_of_lt h]

/-! ## Rates (Art. 2(1) and (2)) -/

/-- Art. 2(1): the kind of expenditure supported. -/
inductive Expenditure where
  /-- Art. 2(1), first sentence: the project or stage itself (construction work). -/
  | works
  /-- Art. 2(1), second sentence: studies carried out preparatory to construction work. -/
  | preparatoryStudies
  deriving DecidableEq, Repr

/-- Art. 2(1): the cap in basis points, 25 % in general and 50 % for preparatory studies. -/
def capBp : Expenditure → Nat
  | .works => 2500
  | .preparatoryStudies => 5000

/-- Art. 2(1): the cap for studies is twice the general cap. -/
theorem studies_cap_double : capBp .preparatoryStudies = 2 * capBp .works := rfl

/-- Art. 2(1): `support` does not exceed `bp` basis points of `cost`, compared exactly. -/
def withinBp (bp support cost : Nat) : Bool := decide (support * 10000 ≤ bp * cost)

/-- Art. 2(1): the exact comparison as a proposition. -/
theorem withinBp_iff (bp s c : Nat) : withinBp bp s c = true ↔ s * 10000 ≤ bp * c :=
  ⟨of_decide_eq_true, decide_eq_true⟩

/-- Art. 2(1): the support under this Regulation is within the cap for its kind. -/
def withinCap (e : Expenditure) (support cost : Nat) : Bool := withinBp (capBp e) support cost

/-- Art. 2(1): exactly 25 % of the cost of works is allowed. -/
theorem works_quarter : withinCap .works 2500000 10000000 = true := by decide

/-- Art. 2(1): one unit above 25 % is refused. -/
theorem works_above_quarter : withinCap .works 2500001 10000000 = false := by decide

/-- Art. 2(1): 40 % is refused for works but allowed for preparatory studies. -/
theorem forty_percent :
    withinCap .works 400 1000 = false ∧ withinCap .preparatoryStudies 400 1000 = true := by
  decide

/-- Art. 2(1): what is allowed for works is allowed for preparatory studies. -/
theorem works_implies_studies (s c : Nat) (h : withinCap .works s c = true) :
    withinCap .preparatoryStudies s c = true := by
  rw [withinCap, withinBp_iff] at h ⊢
  simp only [capBp] at h ⊢
  omega

/-- Art. 2(1): the cap is monotone downwards in the support. -/
theorem cap_mono_support (e : Expenditure) {s1 s2 c : Nat} (h : s2 ≤ s1)
    (hs : withinCap e s1 c = true) : withinCap e s2 c = true := by
  rw [withinCap, withinBp_iff] at hs ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) hs

/-- Art. 2(2): the ceiling for all Community budget sources together, 50 %, or the higher rate
    stipulated by another Community provision (`some r`, in basis points). -/
def overallCeilingBp (higherRate : Option Nat) : Nat :=
  match higherRate with
  | none => 5000
  | some r => max 5000 r

/-- Art. 2(2): the ceiling is never below 50 %. -/
theorem overall_ceiling_ge (r : Option Nat) : 5000 ≤ overallCeilingBp r := by
  cases r <;> simp [overallCeilingBp]
  omega

/-- Art. 2(2): the contributions from all Community budget sources (this Regulation and the
    others) stay within the overall ceiling. -/
def withinOverall (higherRate : Option Nat) (thisSupport otherCommunity cost : Nat) : Bool :=
  withinBp (overallCeilingBp higherRate) (thisSupport + otherCommunity) cost

/-- Art. 2(1) and (2): support for works at the 25 % cap leaves room for other Community
    sources up to another 25 % of the cost under the normal ceiling. -/
theorem quarter_leaves_quarter :
    withinOverall none 2500 2500 10000 = true ∧ withinOverall none 2500 2501 10000 = false := by
  decide

/-- Art. 2(1) and (2): support for works within its cap is, on its own, within the overall
    ceiling. -/
theorem works_alone_within_overall (r : Option Nat) (s c : Nat)
    (h : withinCap .works s c = true) : withinOverall r s 0 c = true := by
  have hr := overall_ceiling_ge r
  rw [withinCap, withinBp_iff] at h
  rw [withinOverall, withinBp_iff, Nat.add_zero]
  simp only [capBp] at h
  exact Nat.le_trans h (Nat.le_trans (Nat.mul_le_mul_right c (by omega : 2500 ≤ 5000))
    (Nat.mul_le_mul_right c hr))

/-- Art. 2(1) and (2): preparatory studies supported at 50 % leave no room for any other
    Community source under the normal ceiling. -/
theorem studies_half_exhausts (other : Nat) (h : 0 < other) :
    withinOverall none 5000 other 10000 = false := by
  rw [withinOverall, Bool.eq_false_iff]
  intro hw
  rw [withinBp_iff] at hw
  simp only [overallCeilingBp] at hw
  omega

/-- Art. 2(2): another Community provision stipulating 75 % raises the overall ceiling. -/
theorem higher_rate_example :
    withinOverall (some 7500) 2500 4500 10000 = true ∧
    withinOverall none 2500 4500 10000 = false := by decide

/-! ## Advance payment (Art. 2(3)) -/

/-- Art. 2(3): the advance is at most 40 %, in basis points. -/
def advanceCapBp : Nat := 4000

/-- Art. 2(3): an advance of at most 40 % of the Community contribution. -/
def advanceAllowed (advance contribution : Nat) : Bool :=
  withinBp advanceCapBp advance contribution

/-- Art. 2(3): 40 % of a contribution of 2 500 000 is allowed, one more unit is not. -/
theorem advance_example :
    advanceAllowed 1000000 2500000 = true ∧ advanceAllowed 1000001 2500000 = false := by
  decide

/-- Art. 2(1) and (3): for works, an advance within its cap on support within its cap is at
    most 10 % of the cost of the project (40 % of 25 %). -/
theorem advance_at_most_tenth_of_cost (a s c : Nat) (ha : advanceAllowed a s = true)
    (hs : withinCap .works s c = true) : a * 100 ≤ 10 * c := by
  rw [advanceAllowed, withinBp_iff] at ha
  rw [withinCap, withinBp_iff] at hs
  simp only [advanceCapBp, capBp] at ha hs
  omega

/-! ## Decision on the amount (Art. 2(4)) -/

/-- Art. 2(4): the amount is decided by the Commission in agreement with the Member States
    involved; `memberStatesAgree` is true when all of them agree. -/
def amountDecided (commissionDecision memberStatesAgree : Bool) : Bool :=
  commissionDecision && memberStatesAgree

/-- Art. 2(4): without the agreement of the Member States involved there is no amount. -/
theorem no_amount_without_agreement (c : Bool) : amountDecided c false = false := by
  cases c <;> rfl

/-- Art. 2(4): the Member States alone cannot fix the amount. -/
theorem no_amount_without_commission (m : Bool) : amountDecided false m = false := rfl

/-! ## Reduction, cancellation and repayment (Art. 3(1)) -/

/-- Art. 3(1): the facts of a supported project relevant to reduction or cancellation. -/
structure Execution where
  /-- Art. 3(1): the project has been carried out as planned. -/
  carriedOutAsPlanned : Bool
  /-- Art. 3(1): the conditions imposed by the provisions governing the measure are met. -/
  conditionsFulfilled : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the Commission may reduce or cancel the support by decision. -/
def mayReduceOrCancel (e : Execution) : Bool :=
  !e.carriedOutAsPlanned || !e.conditionsFulfilled

/-- Art. 3(1): a project carried out as planned and meeting the conditions keeps its
    support. -/
theorem compliant_keeps_support : mayReduceOrCancel ⟨true, true⟩ = false := rfl

/-- Art. 3(1): either ground alone is enough. -/
theorem either_ground (b : Bool) :
    mayReduceOrCancel ⟨false, b⟩ = true ∧ mayReduceOrCancel ⟨b, false⟩ = true := by
  cases b <;> decide

/-- Art. 3(1): the sum paid incorrectly, the part of `paid` above the support as fixed by the
    decision (`0` on cancellation). -/
def sumToRepay (paid revisedSupport : Nat) : Nat := paid - revisedSupport

/-- Art. 3(1): after cancellation, everything paid is repaid. -/
theorem cancellation_repays_all (paid : Nat) : sumToRepay paid 0 = paid := Nat.sub_zero paid

/-- Art. 3(1): a reduction to an amount not below what was paid gives nothing to repay. -/
theorem nothing_to_repay (paid revised : Nat) (h : paid ≤ revised) :
    sumToRepay paid revised = 0 := Nat.sub_eq_zero_of_le h

/-- Art. 3(1): the repayment period, 12 months from notification. -/
def repaymentPeriod : Reg1182_71.Period := .months 12

/-- Art. 3(1) with Art. 3 of Regulation 1182/71: the last day for repayment, given the public
    holidays `hol` and the date of notification of the decision. -/
def repaymentDeadline (hol : List Date) (notified : Date) : Date :=
  Reg1182_71.periodEndDate hol notified repaymentPeriod

/-- Art. 3(1): the deadline is never earlier than the same date twelve months later. -/
theorem deadline_after_twelve_months (hol : List Date) (n : Date) :
    (n.addMonths 12).toDays ≤ Reg1182_71.periodEnd hol n repaymentPeriod :=
  Reg1182_71.lastDay_le_periodEnd hol n repaymentPeriod

/-- Art. 3(1): a repayment on day `paidOn` is in time. -/
def repaidInTime (hol : List Date) (notified paidOn : Date) : Bool :=
  decide (paidOn ≤ repaymentDeadline hol notified)

/-! ## On-the-spot checks (Art. 3(2) and (3)) -/

/-- Art. 3(2): who carries out on-the-spot checks or inquiries. -/
inductive Inspector where
  /-- Art. 3(2): the competent authorities of the Member State concerned. -/
  | memberStateAuthority
  /-- Art. 3(2): representatives of the Commission. -/
  | commissionRepresentative
  /-- Art. 3(2): other persons authorised for the purpose by the Commission. -/
  | authorisedByCommission
  deriving DecidableEq, Repr

/-- Art. 3(2): an inspector acting for the Commission. -/
def Inspector.forCommission : Inspector → Bool
  | .memberStateAuthority => false
  | .commissionRepresentative => true
  | .authorisedByCommission => true

/-- Art. 3(2): an on-the-spot check is carried out by the competent authorities of the Member
    State concerned and by the Commission side (its representatives or persons it authorises),
    and the Member State was informed in advance. -/
def checkProperlyArranged (team : List Inspector) (memberStateInformedInAdvance : Bool) :
    Bool :=
  team.contains .memberStateAuthority && team.any Inspector.forCommission &&
    memberStateInformedInAdvance

/-- Art. 3(2): a check without prior information of the Member State is not properly
    arranged. -/
theorem must_inform (team : List Inspector) : checkProperlyArranged team false = false := by
  simp [checkProperlyArranged]

/-- Art. 3(2): the Member State's authorities alone do not make the check of Art. 3(2). -/
theorem member_state_alone (b : Bool) :
    checkProperlyArranged [.memberStateAuthority] b = false := by
  cases b <;> rfl

/-- Art. 3(2): the Commission side alone does not make it either. -/
theorem commission_alone (b : Bool) :
    checkProperlyArranged [.commissionRepresentative, .authorisedByCommission] b = false := by
  cases b <;> rfl

/-- Art. 3(2): a joint check with a person authorised by the Commission, notified in
    advance. -/
theorem joint_check :
    checkProperlyArranged [.memberStateAuthority, .authorisedByCommission] true = true := rfl

/-- Art. 3(3): the purposes of on-the-spot checks or inquiries. -/
inductive Purpose where
  /-- Art. 3(3)(a): conformity of administrative practices with Community rules. -/
  | administrativePractice
  /-- Art. 3(3)(b): existence of supporting documents and their correspondence to the
      projects. -/
  | supportingDocuments
  /-- Art. 3(3)(c): the conditions under which operations are executed and checked. -/
  | executionConditions
  /-- Art. 3(3)(d): conformity of the projects with the conditions of the support. -/
  | conformityWithConditions
  deriving DecidableEq, Repr

/-- Art. 3(3): the four purposes, points (a) to (d). -/
def purposes : List Purpose :=
  [.administrativePractice, .supportingDocuments, .executionConditions,
   .conformityWithConditions]

/-- Art. 3(3): four purposes. -/
theorem purpose_count : purposes.length = 4 := rfl

/-! ## Suspension of payment (Art. 3(4)) -/

/-- Art. 3(4): the findings of a check relevant to suspension. -/
structure CheckFindings where
  /-- Art. 3(4): the check reveals irregularities. -/
  irregularities : Bool
  /-- Art. 3(4): the check reveals a substantial change in the nature or conditions of the
      project. -/
  substantialChange : Bool
  /-- Art. 3(4): the Commission's approval was sought for that change. -/
  approvalSought : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): the Commission may suspend payment of the contribution. -/
def maySuspend (f : CheckFindings) : Bool :=
  f.irregularities || (f.substantialChange && !f.approvalSought)

/-- Art. 3(4): a substantial change approved on request is no ground for suspension. -/
theorem approved_change_no_suspension :
    maySuspend ⟨false, true, true⟩ = false := rfl

/-- Art. 3(4): an unapproved substantial change is a ground for suspension. -/
theorem unapproved_change_suspends : maySuspend ⟨false, true, false⟩ = true := rfl

/-- Art. 3(4): irregularities are a ground whatever else is found. -/
theorem irregularities_suspend (c a : Bool) : maySuspend ⟨true, c, a⟩ = true := rfl

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: publication in OJ L 356 of 24 December 1988. -/
def published : Date := ⟨1988, 12, 24⟩

/-- Art. 4: entry into force on the day of publication. -/
def entryIntoForce : Date := ⟨1988, 12, 24⟩

/-- Art. 4: the date agrees with the Official Journal rule "on the day of its publication". -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published
      (some .dayOfPublication) = entryIntoForce := rfl

/-- Art. 1 and 4: the Regulation entered into force within the 1988 budget year, so both
    budgets it draws on could still be used. -/
theorem in_force_in_1988 : entryIntoForce.year = 1988 ∧ fundingBudgetYear 1988 = true :=
  ⟨rfl, rfl⟩

end EuLaw.Transport.InfrastructureSupport1988
