import EuLawLean.Institutions.OfficialJournal

/-!
# Free supply of agricultural products to the Caucasus and Central Asia

Council Regulation (EC) No 1975/95 of 4 August 1995 on actions for the free supply of
agricultural products to the peoples of Georgia, Armenia, Azerbaijan, Kyrgyzstan and Tajikistan
(OJ L 191, 12.8.1995, p. 2), version 31995R1975, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1995/1975/oj

Checked figures and rules:
* Art. 1: free supply to the five countries of products available from intervention, or
  mobilised on the Community market where intervention has none.
* Art. 2: supply costs by tendering or, for urgency or transport difficulties, by direct
  agreement; no export refunds; transport costs borne by the Community in so far as the
  recipients do not take the products over; the price must not disturb the market and must
  allow a counterpart fund, except for an exceptional targeted free distribution.
* Art. 3: expenditure limited to 80 million ECU.
* Art. 4: the Commission executes and monitors, and independent experts carry out a full ex
  post facto evaluation, whose report goes to the Member States; detailed rules through the
  management committee.
* Art. 5: the accounting value follows Art. 13 of Regulation (EEC) No 729/70.
* Art. 6: entry into force on the day following publication, 13 August 1995 for the OJ of
  12 August 1995.

Assumptions:
* The ECU amount is a whole number compared on the expenditure only.

Outside the model: the product list, which the Regulation leaves to be determined. The
accounting value of Art. 5 is an input, fixed by the EAGGF procedure.
-/

namespace EuLaw.Trade.CaucasusSupply1995

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: countries and source of the products -/

/-- The five recipient countries of Art. 1. -/
inductive Country where
  | georgia
  | armenia
  | azerbaijan
  | kyrgyzstan
  | tajikistan
  deriving DecidableEq, Repr

/-- The five countries in the order of Art. 1. -/
def countries : List Country :=
  [.georgia, .armenia, .azerbaijan, .kyrgyzstan, .tajikistan]

/-- Art. 1: five countries.
    -/
theorem five_countries : countries.length = 5 := rfl

/-- Art. 1: all distinct. -/
theorem countries_distinct : countries.eraseDups.length = 5 := by decide

/-- The two sources of the products (Art. 1). -/
inductive Source where
  | intervention
  | marketMobilisation
  deriving DecidableEq, Repr

/-- Art. 1: intervention stock when there is one, the market only when it is temporarily
    unavailable.
    -/
def sourceAllowed (interventionStockAvailable : Bool) : Source → Bool
  | .intervention => interventionStockAvailable
  | .marketMobilisation => !interventionStockAvailable

/-- Art. 1: with intervention stock, the market is not used. -/
theorem market_only_without_stock : sourceAllowed true .marketMobilisation = false := rfl

/-- Art. 1: without intervention stock, the market is used. -/
theorem market_when_no_stock : sourceAllowed false .marketMobilisation = true := rfl

/-- Art. 1: exactly one source is open at any time. -/
theorem exactly_one_source (b : Bool) :
    (sourceAllowed b .intervention || sourceAllowed b .marketMobilisation) = true ∧
      (sourceAllowed b .intervention && sourceAllowed b .marketMobilisation) = false := by
  cases b <;> exact ⟨rfl, rfl⟩

/-! ## Art. 2: procedures, costs and price -/

/-- The two award procedures of Art. 2(3). -/
inductive AwardProcedure where
  | tender
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(3): direct agreement for urgency or transport difficulties.
    -/
def procedureAllowed (urgentOrHardTransport : Bool) : AwardProcedure → Bool
  | .tender => true
  | .directAgreement => urgentOrHardTransport

/-- Art. 2(3): without urgency or transport difficulties, no direct agreement. -/
theorem no_direct_agreement : procedureAllowed false .directAgreement = false := rfl

/-- Art. 2(5): transport costs are borne by the Community in so far as the recipients do not
    take the products over.
    -/
def transportBorneByCommunity (recipientsTakeOver : Bool) : Bool :=
  !recipientsTakeOver

/-- Art. 2(5): the recipients taking over the products, the Community bears nothing. -/
theorem no_transport_cost_if_taken_over : transportBorneByCommunity true = false := rfl

/-- Art. 2(4): no export refund for the products consigned. -/
def refundGranted (consigned : Bool) : Bool :=
  !consigned

/-- Art. 2(4): the consigned products get no refund. -/
theorem no_refund : refundGranted true = false := rfl

/-- Art. 2(6): the sale price does not disturb the market and allows a counterpart fund. -/
def priceAcceptable (disturbsMarket : Bool) (allowsCounterpart : Bool) : Bool :=
  !disturbsMarket && allowsCounterpart

/-- Art. 2(6): a disturbing price is refused. -/
theorem disturbing_price_refused : priceAcceptable true true = false := rfl

/-- Art. 2(6): without a counterpart fund the price is refused. -/
theorem no_counterpart_refused : priceAcceptable false false = false := rfl

/-- Art. 2(6): a suitable price is accepted. -/
theorem suitable_price : priceAcceptable false true = true := rfl

/-- Art. 2(7): a targeted free distribution is the exception in which the emergency-aid
    procedures bear the expenses.
    -/
def emergencyProceduresApply (targetedFreeDistribution : Bool) : Bool :=
  targetedFreeDistribution

/-- Art. 2(7): for a targeted free distribution the emergency procedures apply. -/
theorem targeted_free_distribution : emergencyProceduresApply true = true := rfl

/-! ## Art. 3: the expenditure limit -/

/-- Art. 3: the limit in ECU. -/
def maxEcu : Nat := 80000000

/-- Art. 3: expenditure within the limit. -/
def withinBudget (spent : Nat) : Bool :=
  decide (spent ≤ maxEcu)

/-- Art. 3: exactly 80 million is allowed. -/
theorem at_limit : withinBudget 80000000 = true := by decide

/-- Art. 3: one ECU more is not. -/
theorem above_limit : withinBudget 80000001 = false := by decide

/-! ## Art. 4: evaluation and committee -/

/-- The independent evaluation of Art. 4(2). -/
structure Evaluation where
  independentExperts : Bool
  fullExPost : Bool
  madeAvailable : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): an evaluation is valid when independent, complete and made available.
    -/
def evaluationValid (e : Evaluation) : Bool :=
  e.independentExperts && e.fullExPost && e.madeAvailable

/-- Art. 4(2): an evaluation by non-independent experts is invalid. -/
theorem non_independent_invalid (f a : Bool) :
    evaluationValid ⟨false, f, a⟩ = false := by
  cases f <;> cases a <;> rfl

/-- Art. 4(3): a detailed rule is valid only when adopted by the management committee. -/
def ruleValid (adopted : Bool) (byCommittee : Bool) : Bool :=
  !adopted || byCommittee

/-- Art. 4(3): a rule adopted outside the committee is invalid. -/
theorem rule_outside_committee : ruleValid true false = false := rfl

/-! ## Art. 6: entry into force -/

/-- Art. 6: publication on 12 August 1995 (OJ L 191). -/
def published : Date := ⟨1995, 8, 12⟩

/-- Art. 6: adoption on 4 August 1995. -/
def adopted : Date := ⟨1995, 8, 4⟩

/-- Art. 6: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 6: 13 August 1995. -/
theorem entry_eq : entryDate = ⟨1995, 8, 13⟩ := by decide

/-- Art. 6: exactly one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 6: adopted eight days before publication. -/
theorem adopted_eight_days_before : adopted.toDays + 8 = published.toDays := by decide

/-! ## Art. 5: accounting value -/

/-- The origin of a product disposed of. -/
inductive ProductOrigin where
  | interventionStock
  | communityMarket
  deriving DecidableEq, Repr

/-- Art. 5: an accounting value is fixed, by the procedure of Article 13 of Regulation (EEC)
    No 729/70, for the products from intervention stocks; the value itself is an input. -/
def accountingValue (fixedByProcedure : Option Nat) : ProductOrigin → Option Nat
  | .interventionStock => fixedByProcedure
  | .communityMarket => none

/-- Art. 5: products bought on the market have no accounting value under this Article. -/
theorem market_products_no_accounting_value (v : Option Nat) :
    accountingValue v .communityMarket = none := rfl

/-- Art. 5: no accounting value exists before the procedure has fixed one. -/
theorem no_value_before_procedure (o : ProductOrigin) : accountingValue none o = none := by
  cases o <;> rfl

end EuLaw.Trade.CaucasusSupply1995
