import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 71/86/EEC: guarantees for short-term export credit transactions

Source: Council Directive 71/86/EEC of 1 February 1971 on harmonisation of the basic provisions
in respect of guarantees for short-term transactions (political risks) with public buyers or
with private buyers, OJ L 36, 13.2.1971, p. 14,
<https://eur-lex.europa.eu/eli/dir/1971/86/oj>, text of CELEX 31971L0086 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31971L0086>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: Member States put into force the harmonised provisions of the Annex.
* Art. 2: credit insurance organisations guaranteeing for the State insure the transactions
  within those provisions.
* Art. 3(1): the harmonised provisions apply to supplier-credit transactions with a credit
  risk of less than 24 months (or credit plus manufacturing risk under 24 months cumulatively,
  the manufacturing risk itself under 12 months), with a public or private buyer.
* Art. 3(2): only political risks are covered.
* Art. 4: the Advisory Committee for Export Credit Insurance may be consulted on the uniform
  application.
* Art. 5: addressed to the Member States (recorded).
* Annex Art. 1: the qualifying period for claims must not be shorter than six months.
* Annex Art. 2: the basic list of loss events is events C to H inclusive, plus event B for
  public buyers.

Assumptions and readings:
* Month counts are natural numbers compared strictly where the text says "less than".
* The Annex provisions beyond the modelled ones (extent of guarantee, indemnification
  principles) are recorded in the docstring only.
-/

namespace EuLaw.Economy.ExportCreditGuarantees1971

/-! ## Art. 3: the scope of the harmonised provisions -/

/-- Art. 3(1): the credit risk limit, in months.
-/
def creditRiskMonths : Nat := 24

/-- Art. 3(1): the manufacturing risk limit, in months.
-/
def manufacturingRiskMonths : Nat := 12

/-- Art. 3(1): a credit risk is within scope when strictly under 24 months.
-/
def creditRiskInScope (m : Nat) : Bool :=
  decide (m < creditRiskMonths)

theorem twenty_three_months_in_scope : creditRiskInScope 23 = true := by decide

theorem twenty_four_months_out : creditRiskInScope 24 = false := by decide

/-- Art. 3(1): a manufacturing risk is within scope when strictly under 12 months.
-/
def manufacturingRiskInScope (m : Nat) : Bool :=
  decide (m < manufacturingRiskMonths)

theorem eleven_months_in_scope : manufacturingRiskInScope 11 = true := by decide

theorem twelve_months_out : manufacturingRiskInScope 12 = false := by decide

/-- Art. 3(1): the manufacturing risk limit is shorter than the credit risk one.
-/
theorem manufacturing_shorter : manufacturingRiskMonths < creditRiskMonths := by decide

/-- Art. 3(1): a cumulative period is within scope when strictly under 24 months.
-/
def cumulativeInScope (m : Nat) : Bool :=
  decide (m < creditRiskMonths)

theorem cumulative_shares_the_credit_limit :
    ∀ m, cumulativeInScope m = creditRiskInScope m := fun _ => rfl

/-- Art. 3: the two buyer kinds.
-/
inductive BuyerKind where
  | publicBuyer
  | privateBuyer
  deriving DecidableEq, Repr

/-- Art. 3(1): both buyer kinds are covered.
-/
def buyerCovered : BuyerKind → Bool
  | .publicBuyer => true
  | .privateBuyer => true

theorem both_buyers_covered :
    buyerCovered .publicBuyer = true ∧ buyerCovered .privateBuyer = true := by
  decide

/-- Art. 3(2): the two risk kinds.
-/
inductive RiskKind where
  | political
  | commercial
  deriving DecidableEq, Repr

/-- Art. 3(2): only political risks are covered.
-/
def riskCovered : RiskKind → Bool
  | .political => true
  | .commercial => false

theorem political_covered : riskCovered .political = true := rfl

theorem commercial_not_covered : riskCovered .commercial = false := rfl

/-! ## Annex: the qualifying period and the loss events -/

/-- Annex Art. 1: the minimum qualifying period for claims, in months.
-/
def minimumQualifyingMonths : Nat := 6

/-- Annex Art. 1: a qualifying period is admissible from six months.
-/
def qualifyingAdmissible (m : Nat) : Bool :=
  decide (minimumQualifyingMonths ≤ m)

theorem five_months_refused : qualifyingAdmissible 5 = false := by decide

theorem six_months_accepted : qualifyingAdmissible 6 = true := by decide

/-- Annex Art. 2: the basic list of events, C to H.
-/
def basicEvents : List String := ["C", "D", "E", "F", "G", "H"]

theorem basicEvents_count : basicEvents.length = 6 := rfl

theorem basicEvents_distinct : basicEvents.eraseDups.length = 6 := by decide

/-- Annex Art. 2: for public buyers, event B is added.
-/
def publicBuyerEvents : List String := "B" :: basicEvents

theorem publicBuyerEvents_count : publicBuyerEvents.length = 7 := rfl

theorem eventB_for_public_buyer : "B" ∈ publicBuyerEvents := by decide

theorem eventB_not_in_basic : "B" ∉ basicEvents := by decide

end EuLaw.Economy.ExportCreditGuarantees1971
