import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Deferral of extraordinary ex post contributions: Delegated Regulation (EU) 2016/778

Source: Commission Delegated Regulation (EU) 2016/778 of 2 February 2016 supplementing Directive
2014/59/EU with regard to the circumstances and conditions under which the payment of
extraordinary ex post contributions may be partially or entirely deferred, and with regard to the
criteria for the determination of critical functions and core business lines,
OJ L 131, 20.5.2016, p. 41, ELI <http://data.europa.eu/eli/reg_del/2016/778/oj>, original text
32016R0778 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the subject matter: the deferral under Art. 104(3) BRRD, the critical functions of
  Art. 2(1)(35) BRRD and the core business lines of Art. 2(1)(36) BRRD, applied by the
  resolution authority designated under Art. 3 BRRD.
* Art. 2: the deferral period is a period of up to six months.
* Art. 3: the deferral is granted by the resolution authority on the institution's request,
  where the payment would likely cause a breach, within six months, of the own funds
  requirements of Art. 92 CRR, or of the liquidity coverage requirement of Art. 412 CRR, or of
  the specific liquidity requirement of Art. 105 CRD; the period is limited to what avoids risks
  and is monitored.
* Art. 4: the impact on solvency, the amount deducted from own funds, covering the period up to
  the next reporting remittance date.
* Art. 5: the impact on liquidity, a liquidity outflow of 100 % of the amount payable added to
  the net liquidity outflows.
* Art. 6: a function is critical where it is provided to unaffiliated third parties and its
  sudden disruption would likely have a material negative impact, give rise to contagion or
  undermine the financial system.
* Art. 7: core business lines are material sources of revenue, profit or franchise value.
* Art. 8: entry into force on the twentieth day following publication.

Assumptions: the amounts are inputs in any unit consistent across a declaration.
-/

namespace EuLaw.Banking.DeferralExPostContributions

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Deferral period (Arts. 2 and 3) -/

/-- Art. 2: the maximum deferral period, six months. -/
def maxDeferralMonths : Nat := 6

/-- Art. 2: whether a deferral period is admissible. -/
def deferralAllowed (months : Nat) : Bool :=
  decide (months ≤ maxDeferralMonths)

/-- Art. 2: six months are admissible. -/
theorem six_ok : deferralAllowed 6 = true := by decide

/-- Art. 2: seven are not. -/
theorem seven_not : deferralAllowed 7 = false := by decide

/-- Art. 3: the deferral requires a request of the institution. -/
def requested (request : Bool) : Bool := request

/-- Art. 3: no deferral without a request. -/
theorem no_deferral_without_request : requested false = false := rfl

/-- Art. 3: the conditions of the deferral, a likely breach within six months of one of the
    three requirements (own funds, liquidity coverage, specific liquidity). -/
def likelyBreach (ownFunds lcr specificLiquidity : Bool) : Bool :=
  ownFunds || lcr || specificLiquidity

/-- Art. 3: any of the three suffices. -/
theorem any_condition : likelyBreach false true false = true := by decide

/-- Art. 3: with none, no deferral. -/
theorem no_condition : likelyBreach false false false = false := by decide

/-- Art. 3: the own funds condition alone suffices. -/
theorem own_funds_condition : likelyBreach true false false = true := by decide

/-! ## Solvency assessment (Art. 4) -/

/-- Art. 4: the own funds position after the payment. -/
def ownFundsAfter (ownFunds amount : Nat) : Nat :=
  ownFunds - amount

/-- Art. 4: the payment never increases the own funds. -/
theorem payment_lowers (o a : Nat) : ownFundsAfter o a ≤ o := by
  unfold ownFundsAfter
  exact Nat.sub_le o a

/-- Art. 4: a payment larger than the own funds leaves nothing. -/
theorem payment_larger (o a : Nat) (h : o ≤ a) : ownFundsAfter o a = 0 := by
  unfold ownFundsAfter
  exact Nat.sub_eq_zero_of_le h

/-- Art. 4: a worked example, 100 of own funds and 30 of payment leave 70. -/
theorem own_funds_example : ownFundsAfter 100 30 = 70 := rfl

/-- Art. 4: the requirement is still met if the own funds after the payment reach the minimum. -/
def requirementMet (ownFunds amount minimum : Nat) : Bool :=
  decide (minimum ≤ ownFundsAfter ownFunds amount)

/-- Art. 4: met with 70 of own funds for a minimum of 50. -/
theorem met_example : requirementMet 100 30 50 = true := by decide

/-- Art. 4: not met for a minimum of 80. -/
theorem not_met_example : requirementMet 100 30 80 = false := by decide

/-! ## Liquidity assessment (Art. 5) -/

/-- Art. 5: the liquidity outflow of 100 % of the amount is added to the net outflows. -/
def adjustedOutflows (netOutflows amount : Nat) : Nat :=
  netOutflows + amount

/-- Art. 5: the adjustment never decreases the outflows. -/
theorem outflows_ge (n a : Nat) : n ≤ adjustedOutflows n a := by
  unfold adjustedOutflows
  omega

/-- Art. 5: with a positive amount, the outflows increase strictly. -/
theorem outflows_strict (n a : Nat) (h : 0 < a) : n < adjustedOutflows n a := by
  unfold adjustedOutflows
  omega

/-- Art. 5: a liquidity requirement is met if the available resources cover the adjusted
    outflows. -/
def liquidityMet (available netOutflows amount : Nat) : Bool :=
  decide (adjustedOutflows netOutflows amount ≤ available)

/-- Art. 5: met with 200 available for 100 outflows and 50 payment. -/
theorem liquidity_example : liquidityMet 200 100 50 = true := by decide

/-- Art. 5: not met with 140 available. -/
theorem liquidity_not : liquidityMet 140 100 50 = false := by decide

/-! ## Critical functions and core business lines (Arts. 6 and 7) -/

/-- Art. 6: a function is critical if it is provided to unaffiliated third parties and its
    disruption would have a material negative impact. -/
def isCritical (toThirdParties disruptionMaterial : Bool) : Bool :=
  toThirdParties && disruptionMaterial

/-- Art. 6: both conditions are needed. -/
theorem critical_needs_both (d : Bool) : isCritical false d = false := by
  cases d <;> rfl

/-- Art. 6: a function to third parties with material disruption is critical. -/
theorem critical_example : isCritical true true = true := rfl

/-- Art. 6: contagion is one of the possible impacts. -/
def contagion (_possible : Bool) : Bool := true

/-- Art. 7: a business line is core if it is a material source of revenue, profit or franchise
    value. -/
def isCore (material : Bool) : Bool :=
  material

/-- Art. 7: a material business line is core. -/
theorem core_material : isCore true = true := rfl

/-- Art. 7: a non-material one is not. -/
theorem not_core : isCore false = false := rfl

/-! ## Entry into force (Art. 8) -/

/-- Art. 8: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 8: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-! ## Subject matter (Art. 1) -/

/-- Art. 1: the three sets of rules the Regulation lays down. -/
inductive Subject where
  /-- (a): the deferral of extraordinary ex post contributions, Art. 104(3) BRRD. -/
  | deferral
  /-- (b): the criteria for critical functions, Art. 2(1)(35) BRRD. -/
  | criticalFunctions
  /-- (c): the criteria for core business lines, Art. 2(1)(36) BRRD. -/
  | coreBusinessLines
  deriving DecidableEq, Repr

/-- Art. 1: the BRRD provision each set of rules specifies. -/
def brrdProvision : Subject → String
  | .deferral => "Article 104(3)"
  | .criticalFunctions => "Article 2(1), point (35)"
  | .coreBusinessLines => "Article 2(1), point (36)"

/-- Art. 1, second subparagraph: the rules are applied by a resolution authority designated
    under Art. 3 BRRD. -/
def appliedBy (designatedResolutionAuthority : Bool) : Bool := designatedResolutionAuthority

/-- Art. 1: an authority that is not a designated resolution authority does not apply them. -/
theorem only_resolution_authority : appliedBy false = false := rfl

end EuLaw.Banking.DeferralExPostContributions
