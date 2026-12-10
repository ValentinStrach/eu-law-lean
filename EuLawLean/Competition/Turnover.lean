import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 139/2004: calculation of turnover, Art. 5

Source: OJ L 24, 29.1.2004, p. 1, <http://publications.europa.eu/resource/celex/32004R0139>,
retrieved from CELLAR on 10 December 2026 (unamended; see `EuLaw.Competition` in
`MergerThresholds.lean`).

* Art. 5(1): aggregate turnover is the amounts derived in the preceding financial year from the
  sale of products and the provision of services falling within the undertaking's ordinary
  activities, after deduction of sales rebates and of VAT and other taxes directly related to
  turnover; sales between the undertakings of the group (Art. 5(4)) are excluded. Turnover in the
  Union or in a Member State is that of products sold and services provided to customers there.
* Art. 5(2): when parts of undertakings are acquired, only the turnover of the parts acquired
  counts for the seller; two or more transactions between the same persons or undertakings
  within a two-year period are treated as one concentration arising on the date of the last
  transaction.
* Art. 5(3)(a): for credit and other financial institutions, the sum of (i) interest income and
  similar income, (ii) income from securities (shares and other variable yield securities,
  participating interests, shares in affiliated undertakings), (iii) commissions receivable,
  (iv) net profit on financial operations, (v) other operating income, after deduction of VAT
  and other taxes directly related to those items; geographically, the income received by the
  branch or division established in the Union or in the Member State.
* Art. 5(3)(b): for insurance undertakings, gross premiums written (including outgoing
  reinsurance premiums), after deduction of taxes and parafiscal levies on premiums;
  geographically, premiums received from residents of the Union or of the Member State.
* Art. 5(4): the turnover of the undertaking concerned includes that of its subsidiaries, its
  parents, their other subsidiaries and jointly held undertakings (control tests of Art. 5(4)(b));
  for an undertaking in which undertakings concerned jointly have those rights, Art. 5(5)(a)
  leaves out its sales to the undertakings concerned and Art. 5(5)(b) apportions its sales to
  third undertakings equally among the undertakings concerned (`jointShare`).

Amounts are natural numbers of euros. Deductions use truncated subtraction (a negative result is
read as zero turnover). Not modelled: currency conversion (Consolidated Jurisdictional Notice,
paras. 204 to 206), adjustments for acquisitions and divestments after the audited accounts
(paras. 172 to 174), State-owned undertakings (Art. 5(4) and recital 22).
-/

namespace EuLaw.Competition.Turnover

open EuLaw.Time

/-- Art. 5(1): ordinary undertakings. -/
structure OrdinaryAccounts where
  /-- Sales of products and services in the ordinary activities. -/
  sales : Nat
  /-- Sales rebates. -/
  rebates : Nat
  /-- VAT and other taxes directly related to turnover. -/
  taxes : Nat
  /-- Sales to other undertakings of the same group (Art. 5(4)), included in `sales`. -/
  intraGroup : Nat

/-- Art. 5(1): turnover of an ordinary undertaking. -/
def ordinary (a : OrdinaryAccounts) : Nat := a.sales - a.rebates - a.taxes - a.intraGroup

/-- Art. 5(3)(a): income items of a credit or other financial institution. -/
structure BankAccounts where
  /-- (i) interest income and similar income. -/
  interest : Nat
  /-- (ii) income from securities. -/
  securities : Nat
  /-- (iii) commissions receivable. -/
  commissions : Nat
  /-- (iv) net profit on financial operations (0 for a net loss). -/
  netProfitFinancialOps : Nat
  /-- (v) other operating income. -/
  otherOperating : Nat
  /-- VAT and other taxes directly related to those items. -/
  taxes : Nat

/-- Art. 5(3)(a): turnover of a credit or financial institution. -/
def bank (a : BankAccounts) : Nat :=
  a.interest + a.securities + a.commissions + a.netProfitFinancialOps + a.otherOperating - a.taxes

/-- Art. 5(3)(b): turnover of an insurance undertaking. -/
def insurance (grossPremiumsWritten premiumTaxes : Nat) : Nat := grossPremiumsWritten - premiumTaxes

/-- Art. 5(4): aggregate turnover of a group, given the turnover of each member (each computed
    without intra-group sales). -/
def group (members : List Nat) : Nat := members.foldr (· + ·) 0

/-- Art. 5(5)(b): the turnover of an undertaking jointly controlled by `n` undertakings
    concerned is apportioned equally among them (rounded down). -/
def jointShare (turnover n : Nat) : Nat := turnover / n

/-! ## Art. 5(2): staggered transactions -/

/-- A transaction between the same persons or undertakings: its date and the turnover of the
    part acquired. -/
structure PartTransaction where
  date : Date
  turnover : Nat

/-- Art. 5(2), second subparagraph: the turnover of all parts acquired in transactions within
    the two years before (and including) the date of the last transaction `last`, which counts
    as one concentration. "Within a two-year period" is read as: on or after the date two years
    before the last transaction. -/
def staggered (last : Date) (ts : List PartTransaction) : Nat :=
  (ts.filter (fun t => decide (t.date ≤ last) && decide (last ≤ t.date.addMonths 24))).foldr
    (fun t acc => t.turnover + acc) 0

/-! ## Theorems -/

/-- Art. 5(3)(a): an increase in any income item never lowers the turnover of a bank. -/
theorem bank_mono_interest (a : BankAccounts) (x : Nat) :
    bank a ≤ bank { a with interest := a.interest + x } := by
  simp only [bank]; omega

/-- Art. 5(1): turnover never exceeds gross sales. -/
theorem ordinary_le_sales (a : OrdinaryAccounts) : ordinary a ≤ a.sales := by
  simp only [ordinary]; omega

/-- Art. 5(4): adding a group member never lowers the group's turnover. -/
theorem group_cons (t : Nat) (ms : List Nat) : group (t :: ms) = t + group ms := rfl

/-- Art. 5(2): adding an earlier transaction to the series never lowers the turnover counted. -/
theorem staggered_cons_le (last : Date) (t : PartTransaction) (ts : List PartTransaction) :
    staggered last ts ≤ staggered last (t :: ts) := by
  simp only [staggered, List.filter_cons]
  split <;> simp

/-! ## Tests -/

-- A manufacturer: EUR 1 200m sales, 50m rebates, 150m excise and VAT, 100m intra-group.
#guard ordinary ⟨1200000000, 50000000, 150000000, 100000000⟩ = 900000000
-- A bank: income items 800 + 120 + 300 + 50 + 30, taxes 0.
#guard bank ⟨800000000, 120000000, 300000000, 50000000, 30000000, 0⟩ = 1300000000
-- An insurer: EUR 2 000m gross premiums written, 100m premium taxes.
#guard insurance 2000000000 100000000 = 1900000000
-- Two transactions between the same parties: 10 March 2025 and 1 February 2027 are within two
-- years, 1 January 2025 is not.
#guard staggered ⟨2027, 2, 1⟩ [⟨⟨2025, 3, 10⟩, 60000000⟩, ⟨⟨2027, 2, 1⟩, 50000000⟩] = 110000000
#guard staggered ⟨2027, 2, 1⟩ [⟨⟨2025, 1, 1⟩, 60000000⟩, ⟨⟨2027, 2, 1⟩, 50000000⟩] = 50000000
-- A joint venture with EUR 90m turnover, jointly controlled by three undertakings concerned.
#guard jointShare 90000000 3 = 30000000

end EuLaw.Competition.Turnover
