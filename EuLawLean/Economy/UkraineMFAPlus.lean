import EuLawLean.Economy.Assistance
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Budget.MFF

/-!
# Macro-financial assistance + to Ukraine for 2023: Regulation (EU) 2022/2463

Regulation (EU) 2022/2463 of the European Parliament and of the Council of 14 December 2022
establishing an instrument for providing support to Ukraine for 2023 (macro-financial
assistance +), OJ L 322, 16.12.2022, p. 1, CELEX 32022R2463,
ELI <http://data.europa.eu/eli/reg/2022/2463/oj>.

Version used: the original text 32022R2463, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, and links no judgment of the Court of Justice to the
act; none is cited. Pending proposals were not checked against their text; none is modelled.

## Corrections to the task brief (verified against the text)

* The EUR 18 billion ceiling is in Art. 4(1) (and the guarantee ceiling in Art. 5(1)), not in
  Art. 1, which only states the subject matter.
* Availability: 1 January 2023 to 31 December 2023, with possible disbursement until
  31 March 2024 (Art. 4(1)).
* The interest rate subsidy is Art. 17 (with Art. 4(2) for the period 2023 to 2027 and
  Art. 7(1) for the Member State contributions as external assigned revenue); Art. 7 is about
  contributions, not the subsidy itself.
* Maximum loan duration: 35 years (Art. 16(2)). "No repayment of the principal before 2033" is
  only in recital 67, not in an article; it is recorded as `recitalPrincipalFrom` and is not a
  legal test.
* No provisioning is constituted and no provisioning rate is set (Art. 16(3), second
  subparagraph); the loans are not covered by the External Action Guarantee (Art. 16(3), first
  subparagraph).
* Regulation 2024/792 (Ukraine Facility) does not amend this Regulation according to CELLAR and
  its text was not read in this run; the relationship is not modelled. Only the separate MFF
  guarantee for the Ukraine Facility loans (Art. 2(3), third subparagraph, of Regulation
  2020/2093, already modelled in `EuLaw.Budget.MFF`) is recalled.

## Units

Amounts are natural numbers of euro cents (EUR 18 000 000 000 is `1800000000000`). GNI keys are
plain weights in any common unit. Pro rata shares round down. Dates are `EuLaw.Time.Date`.

## Checked figures and rules

* Art. 1: three forms of Union funding: loans, non-repayable support, interest rate subsidy.
* Art. 2: general objective; specific objectives (a) macro-financial stability, (b) reform
  agenda, (c) rehabilitation and relief.
* Art. 3: six areas of support, points (a) to (f).
* Art. 4(1): loans up to EUR 18 000 000 000 for 1 January to 31 December 2023, disbursement
  until 31 March 2024; available progressively as Member State guarantees enter into force,
  never above the amounts guaranteed; available in full once an amendment to the MFF Regulation
  guaranteeing these loans under the Union budget applies. Art. 4(2): additional support for the
  interest rate subsidy (Art. 17), 1 January 2023 to 31 December 2027, possibly beyond, subject
  to Art. 7(1). Art. 4(3): additional amounts of Art. 7(2) and (4) may be non-repayable support
  for the objectives of Art. 2(2)(b) and (c). Art. 4(4): support expenditure.
* Art. 5(1): Member State guarantees up to EUR 18 000 000 000 in total; Art. 5(2): irrevocable,
  unconditional, on demand; Art. 5(3): contribution key = share in Union GNI (2023 budget);
  Art. 5(4): effective from the entry into force of each guarantee agreement; Art. 5(5): called
  amounts are external assigned revenue (Art. 21(2)(a)(ii) FR); Art. 5(6): the diversified
  funding strategy is examined first, without affecting the on-demand nature; Art. 5(7):
  recoveries reimbursed to Member States up to the calls they honoured.
* Art. 6: (a) duty to honour calls; (b) calls pro rata to the key, proportionately adjusted
  until all agreements are in force; (c) calls ensure repayment of the Union's borrowing;
  (d) additional calls on the other Member States pro rata to their keys without the
  defaulter's; the defaulter stays liable; each call is limited to the Member State's overall
  guarantee; (f) the guarantee ceases to be callable once the MFF amendment applies.
* Art. 7(1): Member State contributions for the subsidy, key = GNI share from the budget of
  year n - 1, available once the agreement is in force; Art. 7(2): additional amounts;
  Art. 7(3): external assigned revenue (Art. 21(2)(a)(ii) FR); Art. 7(4): third countries and
  parties contribute only to non-repayable support (Art. 21(2)(d) and (e) FR).
* Art. 8: precondition (democratic mechanisms, multi-party parliamentary system, rule of law,
  human rights), monitored before disbursements.
* Art. 9: MoU with policy conditions, financial planning, reporting; examination procedure.
* Art. 10: reporting requirements in the MoU; Commission verification.
* Art. 11: release in instalments, each in one or more tranches.
* Art. 12(1): request with a report; Art. 12(2): (a) precondition, (b) reporting,
  (c) satisfactory progress; Art. 12(3): all policy conditions verified before the maximum
  amount is disbursed.
* Art. 13(1): may reduce, suspend or cancel if funding needs decrease fundamentally;
  Art. 13(2): shall suspend or cancel if Art. 12(2) is not met.
* Art. 14: operational assessment, possibly joint with Decisions 2022/1201 and 2022/1628.
* Art. 15: information to Parliament and Council; reasons without delay under Art. 13(2).
* Art. 16(1): borrowing under Art. 220a FR; Art. 16(2): loan agreement, maximum duration
  35 years; Art. 16(3): no External Action Guarantee, no provisioning, no provisioning rate.
* Art. 17(1): the Union may bear interest (interest rate subsidy) and administrative costs,
  except costs of early repayment, subject to available resources; Art. 17(2): yearly request.
* Art. 18: financing agreement with only points (a), (b) and (c) of Art. 220(5) FR.
* Art. 19: committee; Art. 5 of Regulation 182/2011 (examination procedure).
* Art. 20(1): annual report, points (a) to (c); Art. 20(2): ex-post evaluation not later than
  two years after the end of the availability period.
* Art. 21: entry into force on the day following publication: 17 December 2022.

## Assumptions

* Art. 4(1): "available for the period from 1 January 2023 to 31 December 2023" is read as the
  period in which the Commission may decide to release (commit) loan support; disbursement of a
  released amount may follow until 31 March 2024.
* Art. 4(1), third subparagraph, and Art. 6(f): the MFF amendment is taken to be Regulation
  2022/2496, which inserted Art. 2(3), second subparagraph, of Regulation 2020/2093 (guarantee
  for financial assistance to Ukraine "available for the years 2023 and 2024"; read in the
  consolidated MFF text). That subparagraph does not name this Regulation, and the date of
  application of 2022/2496 was not read: it is a parameter `budgetFrom`.
* Art. 12(3): "the maximum amount" is a parameter (the amount set for the loans); the instalment
  that brings the total disbursed to it needs all policy conditions verified.
* Art. 13: reduction (only in Art. 13(1)) is allowed only when the Art. 12(2) requirements are
  met; when they are not, Art. 13(2) leaves only suspension or cancellation.
* Art. 16(2): the 35 years run from the disbursement of each tranche.
* Art. 20(2): the availability period ends on 31 December 2023 (Art. 4(1)); counting from the
  disbursement deadline of 31 March 2024 instead is shown as an alternative.
* Art. 5(3) and 7(1): the GNI figures of the budgets were not read; keys are inputs.
-/

namespace EuLaw.Economy.UkraineMFAPlus

open EuLaw.Time

/-! ## Arts. 1 to 3: forms, objectives, areas -/

/-- Art. 1(1): the forms of Union funding under the Instrument. -/
inductive Form where
  /-- Art. 4(1) and 16: loans. -/
  | loan
  /-- Art. 4(3) and 18: non-repayable support. -/
  | nonRepayable
  /-- Art. 4(2) and 17: interest rate subsidy. -/
  | interestSubsidy
  deriving DecidableEq, Repr

/-- Art. 2(2): the specific objectives. -/
inductive Objective where
  /-- Art. 2(2)(a): macro-financial stability, easing financing constraints. -/
  | macroFinancialStability
  /-- Art. 2(2)(b): reform agenda towards the pre-accession process. -/
  | reformAgenda
  /-- Art. 2(2)(c): rehabilitation of critical functions and infrastructure, relief. -/
  | rehabilitation
  deriving DecidableEq, Repr

/-- Art. 4(3): non-repayable support finances only the objectives of Art. 2(2)(b) and (c). -/
def Objective.nonRepayableEligible : Objective → Bool
  | .macroFinancialStability => false
  | _ => true

/-- Art. 3: the areas of support, points (a) to (f). -/
inductive Area where
  /-- Art. 3(a): Ukraine's funding needs. -/
  | fundingNeeds
  /-- Art. 3(b): rehabilitation of infrastructure. -/
  | rehabilitation
  /-- Art. 3(c): sectoral and institutional reforms. -/
  | reforms
  /-- Art. 3(d): preparation for reconstruction. -/
  | reconstructionPreparation
  /-- Art. 3(e): regulatory alignment and single market integration. -/
  | alignment
  /-- Art. 3(f): administrative capacity, technical assistance. -/
  | administrativeCapacity
  deriving DecidableEq, Repr

/-! ## Art. 21: entry into force; Art. 4: periods -/

/-- Art. 21 (OJ header): published in OJ L 322 of 16 December 2022. -/
def published : Date := ⟨2022, 12, 16⟩

/-- Art. 21: entry into force on the day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 21: the Regulation entered into force on 17 December 2022. -/
theorem inForce_eq : inForce = ⟨2022, 12, 17⟩ := by decide

/-- Art. 4(1): first day of the period of the loan support. -/
def periodStart : Date := ⟨2023, 1, 1⟩

/-- Art. 4(1): last day of the period of the loan support. -/
def periodEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 4(1): last day on which loan support may be disbursed. -/
def disbursementDeadline : Date := ⟨2024, 3, 31⟩

/-- Art. 4(2): last day of the period of the additional support (interest rate subsidy), which
may be extended beyond under Art. 7(1). -/
def subsidyPeriodEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 4 and 21: the dates are in order. -/
theorem dates_in_order :
    inForce < periodStart ∧ periodStart ≤ periodEnd ∧ periodEnd < disbursementDeadline ∧
      disbursementDeadline < subsidyPeriodEnd := by decide

/-! ## Arts. 4(1), 5 and 6: loans and Member State guarantees -/

/-- Art. 4(1): maximum loan support, EUR 18 000 000 000, in cents. -/
def loanCeiling : Nat := 1800000000000

/-- Art. 5(1): maximum total of the Member State guarantees, EUR 18 000 000 000, in cents. -/
def guaranteeCeiling : Nat := 1800000000000

/-- Arts. 4(1) and 5(1): the guarantees can cover the whole loan amount. -/
theorem guaranteeCeiling_eq_loanCeiling : guaranteeCeiling = loanCeiling := rfl

/-- Arts. 5(3), 5(4) and 7(1): an agreement between the Commission and a Member State: the
Member State's GNI (its key), the amount (guarantee or contribution, cents) and the date the
agreement enters into force, if it has. -/
structure Agreement where
  /-- Art. 5(3), Art. 7(1): the Member State's GNI, the weight of its key. -/
  gni : Nat
  /-- Art. 5(1), Art. 7(1): the amount guaranteed or contributed, in cents. -/
  amount : Nat
  /-- Art. 5(4), Art. 7(1): entry into force of the agreement. -/
  effective : Option Date
  deriving Repr

/-- Art. 5(4), Art. 7(1), second subparagraph: the agreement is in force on `d`. -/
def Agreement.effectiveOn (a : Agreement) (d : Date) : Bool :=
  match a.effective with
  | some e => decide (e ≤ d)
  | none => false

/-- Helper for Art. 5(4): once in force, an agreement stays in force. -/
theorem Agreement.effectiveOn_mono (a : Agreement) {x y : Date} (h : x ≤ y)
    (hx : a.effectiveOn x = true) : a.effectiveOn y = true := by
  rcases a with ⟨_, _, _ | e⟩
  · simp [Agreement.effectiveOn] at hx
  · simp only [Agreement.effectiveOn, decide_eq_true_eq] at hx ⊢
    have h1 : e.toDays ≤ x.toDays := hx
    have h2 : x.toDays ≤ y.toDays := h
    show e.toDays ≤ y.toDays
    omega

/-- Art. 4(1), second subparagraph, Art. 7(1): total amount of the agreements in force on `d`. -/
def inForceAmount : List Agreement → Date → Nat
  | [], _ => 0
  | a :: as, d => (if a.effectiveOn d then a.amount else 0) + inForceAmount as d

/-- Helper for Art. 4(1): the amount in force never decreases over time. -/
theorem inForceAmount_mono (as : List Agreement) {x y : Date} (h : x ≤ y) :
    inForceAmount as x ≤ inForceAmount as y := by
  induction as with
  | nil => simp [inForceAmount]
  | cons a as ih =>
    simp only [inForceAmount]
    have hm := a.effectiveOn_mono h
    by_cases hx : a.effectiveOn x = true
    · simp only [hx, hm hx, ↓reduceIte]; omega
    · simp only [hx, Bool.false_eq_true, ↓reduceIte]; split <;> omega

/-- Art. 5(1): total amount of all agreements, in force or not. -/
def totalAmount : List Agreement → Nat
  | [] => 0
  | a :: as => a.amount + totalAmount as

/-- Art. 5(1): the guarantees stay within EUR 18 000 000 000. -/
def guaranteesWithinCeiling (gs : List Agreement) : Bool := decide (totalAmount gs ≤ guaranteeCeiling)

/-- Helper for Art. 5(1): the amount in force is at most the total amount. -/
theorem inForceAmount_le_total (as : List Agreement) (d : Date) :
    inForceAmount as d ≤ totalAmount as := by
  induction as with
  | nil => simp [inForceAmount, totalAmount]
  | cons a as ih => simp only [inForceAmount, totalAmount]; split <;> omega

/-- Art. 4(1), third subparagraph, and Art. 6(f): whether the guarantee of the loans under the
Union budget (an amendment to the MFF Regulation) applies on `d`; `budgetFrom` is its date of
application, if any. -/
def budgetGuaranteeOn (budgetFrom : Option Date) (d : Date) : Bool :=
  match budgetFrom with
  | some b => decide (b ≤ d)
  | none => false

/-- Helper for Art. 4(1): once the budget guarantee applies, it keeps applying. -/
theorem budgetGuaranteeOn_mono (bf : Option Date) {x y : Date} (h : x ≤ y)
    (hx : budgetGuaranteeOn bf x = true) : budgetGuaranteeOn bf y = true := by
  rcases bf with _ | b
  · simp [budgetGuaranteeOn] at hx
  · simp only [budgetGuaranteeOn, decide_eq_true_eq] at hx ⊢
    have h1 : b.toDays ≤ x.toDays := hx
    have h2 : x.toDays ≤ y.toDays := h
    show b.toDays ≤ y.toDays
    omega

/-- Art. 4(1): the loan support available on `d`: progressively up to the guarantees in force
(second subparagraph), in full once the budget guarantee applies (third subparagraph). -/
def availableOn (gs : List Agreement) (budgetFrom : Option Date) (d : Date) : Nat :=
  if budgetGuaranteeOn budgetFrom d then loanCeiling else min loanCeiling (inForceAmount gs d)

/-- Art. 4(1): never more than EUR 18 000 000 000. -/
theorem availableOn_le_ceiling (gs : List Agreement) (bf : Option Date) (d : Date) :
    availableOn gs bf d ≤ loanCeiling := by
  unfold availableOn; split <;> omega

/-- Art. 4(1), second subparagraph: without the budget guarantee, never more than the amounts
covered by the guarantee agreements in force. -/
theorem availableOn_le_guaranteed (gs : List Agreement) (bf : Option Date) (d : Date)
    (h : budgetGuaranteeOn bf d = false) : availableOn gs bf d ≤ inForceAmount gs d := by
  unfold availableOn; simp only [h, Bool.false_eq_true, ↓reduceIte]; omega

/-- Art. 4(1), third subparagraph: once the budget guarantee applies, the support is available
in full, whatever the guarantees. -/
theorem availableOn_full (gs : List Agreement) (bf : Option Date) (d : Date)
    (h : budgetGuaranteeOn bf d = true) : availableOn gs bf d = loanCeiling := by
  unfold availableOn; simp only [h, ↓reduceIte]

/-- Art. 4(1): availability grows over time ("progressively"). -/
theorem availableOn_mono (gs : List Agreement) (bf : Option Date) {x y : Date} (h : x ≤ y) :
    availableOn gs bf x ≤ availableOn gs bf y := by
  have hg := inForceAmount_mono gs h
  have hb := budgetGuaranteeOn_mono bf h
  unfold availableOn
  by_cases hx : budgetGuaranteeOn bf x = true
  · simp only [hx, hb hx, ↓reduceIte]; omega
  · simp only [hx, Bool.false_eq_true, ↓reduceIte]
    by_cases hy : budgetGuaranteeOn bf y = true
    · simp only [hy, ↓reduceIte]; omega
    · simp only [hy, Bool.false_eq_true, ↓reduceIte]; omega

/-- Art. 4(1) with Art. 11(1): a release decision of `decided` and a disbursement on `d` of
`amount`, with `disbursed` already paid out: the decision falls in 2023, the disbursement
between the decision and 31 March 2024, and the total stays within the support available on
the day of disbursement (`EuLaw.Economy.Assistance.withinCeiling`). -/
def disbursementAllowed (gs : List Agreement) (bf : Option Date) (decided d : Date)
    (disbursed amount : Nat) : Bool :=
  decide (periodStart ≤ decided) && decide (decided ≤ periodEnd) && decide (decided ≤ d) &&
    decide (d ≤ disbursementDeadline) &&
    EuLaw.Economy.Assistance.withinCeiling (availableOn gs bf d) disbursed amount

/-- Art. 4(1): nothing is disbursed after 31 March 2024. -/
theorem no_disbursement_after_deadline (gs : List Agreement) (bf : Option Date)
    (decided d : Date) (disbursed amount : Nat) (h : disbursementDeadline < d) :
    disbursementAllowed gs bf decided d disbursed amount = false := by
  have h' : ¬ d.toDays ≤ disbursementDeadline.toDays := by
    have : disbursementDeadline.toDays < d.toDays := h
    omega
  have hd : decide (d ≤ disbursementDeadline) = false := decide_eq_false h'
  simp [disbursementAllowed, hd]

/-- Art. 4(1): the total disbursed never exceeds EUR 18 000 000 000. -/
theorem disbursed_le_ceiling (gs : List Agreement) (bf : Option Date) (decided d : Date)
    (disbursed amount : Nat) (h : disbursementAllowed gs bf decided d disbursed amount = true) :
    disbursed + amount ≤ loanCeiling := by
  simp only [disbursementAllowed, Bool.and_eq_true, decide_eq_true_eq,
    EuLaw.Economy.Assistance.withinCeiling] at h
  have := availableOn_le_ceiling gs bf d
  omega

/-- Helper for Art. 6(b) and (d), Art. 5(3): `amount * w / total`, rounded down. -/
def proRata (amount w total : Nat) : Nat := amount * w / total

/-- Helper for Art. 6(b): a pro rata share never exceeds the amount shared. -/
theorem proRata_le {amount w total : Nat} (h : w ≤ total) : proRata amount w total ≤ amount := by
  unfold proRata
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm total]
  exact Nat.mul_le_mul (Nat.le_refl amount) h

/-- Helper for Art. 6(b): a larger call never gives a smaller share. -/
theorem proRata_mono {a b : Nat} (w total : Nat) (h : a ≤ b) :
    proRata a w total ≤ proRata b w total := by
  unfold proRata
  exact Nat.div_le_div_right (Nat.mul_le_mul h (Nat.le_refl w))

/-- Art. 6(b): the GNI of the Member States whose guarantee agreement is in force on `d`; the
contribution key is proportionately adjusted to them until all agreements are in force. -/
def participatingGni : List Agreement → Date → Nat
  | [], _ => 0
  | a :: as, d => (if a.effectiveOn d then a.gni else 0) + participatingGni as d

/-- Art. 6(f): a Member State guarantee is callable on `d` if its agreement is in force and the
budget guarantee does not yet apply. -/
def callable (g : Agreement) (budgetFrom : Option Date) (d : Date) : Bool :=
  g.effectiveOn d && !budgetGuaranteeOn budgetFrom d

/-- Art. 6(b) and (d), last sentence: the amount called from `g` for a call of `call` on `d`,
pro rata to its key among the agreements in force, limited to the part of its guarantee not yet
called (`alreadyCalled`). -/
def callShare (gs : List Agreement) (budgetFrom : Option Date) (d : Date) (call : Nat)
    (g : Agreement) (alreadyCalled : Nat) : Nat :=
  if callable g budgetFrom d then
    min (g.amount - alreadyCalled) (proRata call g.gni (participatingGni gs d))
  else 0

/-- Art. 6(d), last sentence: the guarantee called from a Member State is limited, in all
circumstances, to the overall amount of its guarantee. -/
theorem callShare_within_guarantee (gs : List Agreement) (bf : Option Date) (d : Date)
    (call : Nat) (g : Agreement) (c : Nat) (hc : c ≤ g.amount) :
    c + callShare gs bf d call g c ≤ g.amount := by
  unfold callShare; split <;> omega

/-- Art. 6(f) with Art. 4(1), third subparagraph: once the budget guarantee applies, no Member
State guarantee can be called and the support is available in full. -/
theorem budget_guarantee_exclusive (gs : List Agreement) (bf : Option Date) (d : Date)
    (h : budgetGuaranteeOn bf d = true) (g : Agreement) (call c : Nat) :
    callable g bf d = false ∧ callShare gs bf d call g c = 0 ∧
      availableOn gs bf d = loanCeiling := by
  have hc : callable g bf d = false := by simp [callable, h]
  refine ⟨hc, ?_, availableOn_full gs bf d h⟩
  simp [callShare, hc]

/-- Art. 6(d): where `defaulter` fails to honour a call for `missing`, the additional call on
`g`: pro rata to its key among the agreements in force without the defaulter's key, limited to
the part of its guarantee not yet called. -/
def additionalCall (gs : List Agreement) (budgetFrom : Option Date) (d : Date)
    (defaulter : Agreement) (missing : Nat) (g : Agreement) (alreadyCalled : Nat) : Nat :=
  if callable g budgetFrom d then
    min (g.amount - alreadyCalled)
      (proRata missing g.gni (participatingGni gs d - defaulter.gni))
  else 0

/-- Art. 6(d): additional calls also stay within each Member State's overall guarantee. -/
theorem additionalCall_within_guarantee (gs : List Agreement) (bf : Option Date) (d : Date)
    (df : Agreement) (m : Nat) (g : Agreement) (c : Nat) (hc : c ≤ g.amount) :
    c + additionalCall gs bf d df m g c ≤ g.amount := by
  unfold additionalCall; split <;> omega

/-- Art. 5(7): amounts recovered from Ukraine reimbursed to the Member States, up to the
guarantee calls they honoured. -/
def reimbursement (recovered honoured : Nat) : Nat := min recovered honoured

/-- Art. 5(7): reimbursement never exceeds the calls honoured. -/
theorem reimbursement_le_honoured (r h : Nat) : reimbursement r h ≤ h := Nat.min_le_right _ _

/-- Art. 5(2): the qualities every Member State guarantee must have. -/
structure GuaranteeTerms where
  /-- Art. 5(2): irrevocable. -/
  irrevocable : Bool
  /-- Art. 5(2): unconditional. -/
  unconditional : Bool
  /-- Art. 5(2): on demand. -/
  onDemand : Bool
  deriving Repr

/-- Art. 5(2): a guarantee is valid only if irrevocable, unconditional and on demand; Art. 5(6):
the prior examination of the diversified funding strategy does not affect these qualities. -/
def GuaranteeTerms.valid (t : GuaranteeTerms) : Bool :=
  t.irrevocable && t.unconditional && t.onDemand

/-! ## Arts. 4(2), 4(3), 7 and 17: contributions and the interest rate subsidy -/

/-- Art. 7: who contributes. -/
inductive Contributor where
  /-- Art. 7(1) and (2): a Member State. -/
  | memberState
  /-- Art. 7(4): an interested third country or party. -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 7(1), (2), (4) with Art. 4(2) and (3): which forms a contributor may finance; third
countries and parties contribute only to non-repayable support. -/
def mayFund : Contributor → Form → Bool
  | _, .loan => false
  | .memberState, _ => true
  | .thirdParty, .nonRepayable => true
  | .thirdParty, .interestSubsidy => false

/-- Art. 7(3) and (4), Art. 5(5): the point of Art. 21(2) of the Financial Regulation under which
the contribution is external assigned revenue. -/
def assignedRevenuePoint : Contributor → String
  | .memberState => "Art. 21(2)(a)(ii)"
  | .thirdParty => "Art. 21(2)(d) and (e)"

/-- Art. 7(1): the GNI shares for contributions for year `n` come from the last budget adopted
for year `n - 1`. -/
def keyBudgetYear (n : Nat) : Nat := n - 1

/-- Art. 4(2): additional support for the interest rate subsidy covers 2023 to 2027 and may go
beyond 2027 subject to Art. 7(1) (`extended`: Member State contributions renewed). -/
def subsidySupportYear (y : Nat) (extended : Bool) : Bool :=
  decide (2023 ≤ y) && (decide (y ≤ 2027) || extended)

/-- Art. 7(1), second subparagraph: subsidy resources available on `d`: the amounts of the
contribution agreements in force. -/
def subsidyResourcesOn (cs : List Agreement) (d : Date) : Nat := inForceAmount cs d

/-- Art. 17(1): costs related to the loans. -/
inductive Cost where
  /-- Art. 17(1): interest. -/
  | interest
  /-- Art. 17(1): administrative costs of borrowing and lending. -/
  | administrative
  /-- Art. 17(1): costs related to early repayment, excluded. -/
  | earlyRepayment
  deriving DecidableEq, Repr

/-- Art. 17(1): the Union may cover interest and administrative costs, not early repayment
costs. -/
def Cost.coverable : Cost → Bool
  | .earlyRepayment => false
  | _ => true

/-- Art. 17(1): total of the coverable costs. -/
def coverableTotal : List (Cost × Nat) → Nat
  | [] => 0
  | (c, x) :: cs => (if c.coverable then x else 0) + coverableTotal cs

/-- Art. 17: what the Union covers in a year: on Ukraine's request for that year (Art. 17(2)),
the coverable costs up to the available resources (Art. 17(1)). -/
def unionCovers (requested : Bool) (resources : Nat) (costs : List (Cost × Nat)) : Nat :=
  if requested then min resources (coverableTotal costs) else 0

/-- Art. 17(1): "subject to available resources". -/
theorem unionCovers_le_resources (r : Bool) (res : Nat) (cs : List (Cost × Nat)) :
    unionCovers r res cs ≤ res := by
  unfold unionCovers; split <;> omega

/-- Art. 17(2): nothing without a request. -/
theorem unionCovers_no_request (res : Nat) (cs : List (Cost × Nat)) :
    unionCovers false res cs = 0 := by simp [unionCovers]

/-- Art. 17(1): early repayment costs are never covered. -/
theorem early_repayment_not_covered (r : Bool) (res x : Nat) (cs : List (Cost × Nat)) :
    unionCovers r res ((.earlyRepayment, x) :: cs) = unionCovers r res cs := by
  simp [unionCovers, coverableTotal, Cost.coverable]

/-- Art. 17(1): more resources never reduce the coverage. -/
theorem unionCovers_mono (r : Bool) {a b : Nat} (h : a ≤ b) (cs : List (Cost × Nat)) :
    unionCovers r a cs ≤ unionCovers r b cs := by
  unfold unionCovers; split <;> omega

/-! ## Arts. 8 to 15: conditions, release, suspension, information -/

/-- Art. 8(1): the elements of the precondition. -/
structure Precondition where
  /-- Art. 8(1): effective democratic mechanisms, including a multi-party parliamentary
  system. -/
  democraticMechanisms : Bool
  /-- Art. 8(1): the rule of law. -/
  ruleOfLaw : Bool
  /-- Art. 8(1): respect for human rights. -/
  humanRights : Bool
  deriving Repr

/-- Art. 8(1): the precondition is met when all three elements are upheld (assessed by the
Commission and the EEAS under Art. 8(2), taking martial law into account). -/
def Precondition.met (p : Precondition) : Bool := p.democraticMechanisms && p.ruleOfLaw && p.humanRights

/-- Arts. 9, 10 and 12: the Commission's assessment of a request for funds. -/
structure ReleaseAssessment where
  /-- Art. 12(1): a request for funds with a report under the MoU. -/
  requestWithReport : Bool
  /-- Art. 12(2)(a), Art. 8: the precondition. -/
  precondition : Precondition
  /-- Art. 12(2)(b), Art. 10: satisfactory implementation of the reporting requirements. -/
  reporting : Bool
  /-- Art. 12(2)(c), Art. 9(1): satisfactory progress on the policy conditions of the MoU. -/
  progress : Bool
  /-- Art. 12(3): all policy conditions of the MoU verified as fulfilled. -/
  allPolicyConditions : Bool
  deriving Repr

/-- Art. 12(2): the three requirements for a release. -/
def ReleaseAssessment.requirementsMet (a : ReleaseAssessment) : Bool :=
  a.precondition.met && a.reporting && a.progress

/-- Art. 12: the Commission may release an instalment of `amount`, with `disbursed` already paid
out, if Ukraine requested it with a report, the Art. 12(2) requirements are met and, where the
instalment reaches `maxAmount`, all policy conditions are verified (Art. 12(3)). -/
def mayRelease (a : ReleaseAssessment) (maxAmount disbursed amount : Nat) : Bool :=
  a.requestWithReport && a.requirementsMet &&
    (decide (disbursed + amount < maxAmount) || a.allPolicyConditions)

/-- Art. 12(2)(a) with Art. 8: no release when the precondition fails. -/
theorem no_release_without_precondition (a : ReleaseAssessment) (m d x : Nat)
    (h : a.precondition.met = false) : mayRelease a m d x = false := by
  simp [mayRelease, ReleaseAssessment.requirementsMet, h]

/-- Art. 12(3): the last instalment, reaching the maximum amount, needs all policy conditions. -/
theorem last_instalment_needs_all_conditions (a : ReleaseAssessment) (m d x : Nat)
    (hm : m ≤ d + x) (h : mayRelease a m d x = true) : a.allPolicyConditions = true := by
  simp only [mayRelease, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h.2 with h2 | h2
  · omega
  · exact h2

/-- Art. 11(1): an instalment, disbursed in one or more tranches (amounts in cents). -/
structure Instalment where
  /-- Art. 11(1): the tranches of the instalment. -/
  tranches : List Nat
  deriving Repr

/-- Art. 11(1): an instalment has at least one tranche. -/
def Instalment.wellFormed (i : Instalment) : Bool := !i.tranches.isEmpty

/-- Art. 11(1): the amount of an instalment. -/
def Instalment.amount (i : Instalment) : Nat := i.tranches.foldr (· + ·) 0

/-- Art. 13: the Commission's possible decisions on the support. -/
inductive Measure where
  /-- Art. 12(2): release. -/
  | release
  /-- Art. 13(1): reduce the amount. -/
  | reduce
  /-- Art. 13(1) and (2): suspend. -/
  | suspend
  /-- Art. 13(1) and (2): cancel. -/
  | cancel
  deriving DecidableEq, Repr

/-- Art. 13: whether a measure is open to the Commission, given whether the Art. 12(2)
requirements are met and whether Ukraine's funding needs decreased fundamentally. -/
def permitted (requirementsMet needsDecreased : Bool) : Measure → Bool
  | .release => requirementsMet
  | .reduce => requirementsMet && needsDecreased
  | .suspend => !requirementsMet || needsDecreased
  | .cancel => !requirementsMet || needsDecreased

/-- Art. 13(2): when the requirements are not met, only suspension or cancellation remain. -/
theorem unmet_requirements_suspend_or_cancel (nd : Bool) (m : Measure)
    (h : permitted false nd m = true) : m = .suspend ∨ m = .cancel := by
  cases m <;> simp_all [permitted]

/-- Art. 13(1): without a fundamental decrease of needs and with the requirements met, only
release is open. -/
theorem normal_case_release_only (m : Measure) (h : permitted true false m = true) :
    m = .release := by
  cases m <;> simp_all [permitted]

/-- Art. 15, second sentence: a suspension or cancellation under Art. 13(2) must be explained
to the European Parliament and the Council without delay. -/
def mustInformReasonsWithoutDelay (requirementsMet : Bool) (m : Measure) : Bool :=
  !requirementsMet && (m == .suspend || m == .cancel)

/-- Art. 14: the operational assessment may be conducted together with those under these
Decisions. -/
def jointAssessmentDecisions : List String := ["2022/1201", "2022/1628"]

/-! ## Arts. 16, 18, 19: borrowing, loan terms, financing agreement, committee -/

/-- Art. 16(2): maximum duration of the loans, in years. -/
def maxDurationYears : Nat := 35

/-- Art. 16(2): a tranche disbursed on `disbursed` maturing on `maturity` respects the maximum
duration of 35 years (counted from disbursement, an assumption). -/
def maturityOk (disbursed maturity : Date) : Bool :=
  decide (maturity ≤ disbursed.addMonths (maxDurationYears * 12))

/-- Recital 67 (not an article): the principal is not to be repaid before 2033; a policy
statement for the loan agreement, not a legal test of the Regulation. -/
def recitalPrincipalFrom : Nat := 2033

/-- Art. 16(3), first subparagraph: the loans are not supported by the External Action
Guarantee of Regulation 2021/947. -/
def externalActionGuarantee : Bool := false

/-- Art. 16(3), second subparagraph: no provisioning rate is set (basis points). -/
def provisioningRateBp : Nat := 0

/-- Art. 16(3), second subparagraph: the provisioning for an amount of loans. -/
def provisioning (amount : Nat) : Nat := amount * provisioningRateBp / 10000

/-- Art. 16(3): no provisioning is constituted, whatever the amount. -/
theorem no_provisioning (amount : Nat) : provisioning amount = 0 := by
  simp [provisioning, provisioningRateBp]

/-- Art. 16(1): the borrowing follows Art. 220a of the Financial Regulation (the diversified
funding strategy, also examined before guarantee calls under Art. 5(6)). -/
def borrowingBasisFR : String := "Art. 220a"

/-- Art. 18: the financing agreement contains only points (a), (b) and (c) of Art. 220(5) of
the Financial Regulation. -/
def financingAgreementPoints : List Char := ['a', 'b', 'c']

/-- Art. 9(3) and 19(2): the MoU is adopted under Art. 5 of Regulation 182/2011 (examination
procedure). -/
def committeeProcedureArticle : Nat := 5

/-! ## Art. 20: reporting -/

/-- Art. 20(2): the ex-post evaluation is due not later than two years after the end of the
availability period `endOfAvailability`. -/
def expostDeadline (endOfAvailability : Date) : Date := endOfAvailability.addMonths 24

/-- Art. 20(2) with Art. 4(1): counting from 31 December 2023, the ex-post evaluation is due by
31 December 2025. -/
theorem expost_deadline_2025 : expostDeadline periodEnd = ⟨2025, 12, 31⟩ := by decide

/-- Art. 20(2), alternative reading: counting from the disbursement deadline, 31 March 2026. -/
theorem expost_deadline_alternative : expostDeadline disbursementDeadline = ⟨2026, 3, 31⟩ := by
  decide

/-! ## Link with the MFF Regulation -/

/-- Art. 4(1), third subparagraph, and Art. 6(f): the MFF Regulation (Art. 2(3), second
subparagraph, inserted by Regulation 2022/2496) mobilises a guarantee for financial assistance
to Ukraine available for 2023 and 2024 over and above the MFF ceilings. -/
theorem mff_guarantee_years :
    EuLaw.Budget.MFF.Guarantee.ukraine2023.years = some (2023, 2024) := rfl

/-- Art. 4(1): the MFA+ loan period and disbursement deadline fall within the years 2023 and
2024 covered by the MFF guarantee. -/
theorem period_within_mff_years :
    periodStart.year = 2023 ∧ disbursementDeadline.year = 2024 := ⟨rfl, rfl⟩

end EuLaw.Economy.UkraineMFAPlus
