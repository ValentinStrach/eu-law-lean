import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Anti-dumping duty on cold-rolled flat steel: Regulation (EU) 2022/2068

Source: Commission Implementing Regulation (EU) 2022/2068 of 26 October 2022 imposing a
definitive anti-dumping duty on imports of certain cold-rolled flat steel products
originating in the People's Republic of China and the Russian Federation following an expiry
review pursuant to Article 11(2) of Regulation (EU) 2016/1036, OJ L 277, 27.10.2022, p. 149,
CELEX 32022R2068, ELI <https://eur-lex.europa.eu/eli/reg_impl/2022/2068/oj>, retrieved from
CELLAR on 16 December 2026 (never consolidated; the CELEX text carries version 32022R2068).

Checked figures and rules:
* Art. 1(1): the product concerned (cold-rolled flat products of iron, non-alloy or other
  alloy steel, excluding stainless steel, with the exclusions of electrical steel, black
  plates, silicon-electrical steel and high-speed steel) and its CN and TARIC codes.
* Art. 1(2): the definitive duty rates: PRC, Angang Steel Company Limited 19,7 %, Tianjin
  Angang Tiantie Cold Rolled Sheets Co. Ltd. 19,7 %, other cooperating companies of the Annex
  20,5 %, all other companies 22,1 %; Russia, Magnitogorsk Iron & Steel Works OJSC 18,7 %,
  PAO Severstal 34 %, all other companies 36,1 %.
* Art. 1(3): the individual rates apply only on presentation of a valid commercial invoice
  with the declaration; otherwise the residual rate applies.
* Art. 1(4): a new exporting producer may be added, providing three kinds of evidence
  (no export during the original investigation period, no relation to a company subject to
  the measures, actual or irrevocably contracted exports).
* Art. 2: where the safeguard above-quota tariff duty of Implementing Regulation 2019/159
  exceeds the anti-dumping duty, only the safeguard duty is collected; where it is lower,
  the safeguard duty plus the difference is collected, so the total is the higher of the
  two; the anti-dumping duty collection is suspended while the safeguard duty applies, and
  the suspensions last as long as the safeguard duty.
* Art. 3: entry into force on the day following publication (OJ of 27 October 2022, so
  28 October 2022).

Assumptions:
* The duty rates are in tenths of a percent (19,7 % is 197).
* The two duty systems are compared in the same unit.
* Dates are calendar days.

Not modelled: the recitals (dumping, injury, Union interest) and the company tables beyond
the rates.
-/

namespace EuLaw.Trade.SteelAntiDumping

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the duty rates -/

/-- A company rate of the Regulation. -/
structure CompanyRate where
  company : String
  country : String
  rateTenths : Nat
  deriving Repr

/-- Art. 1(2): the individual company rates. -/
def individualRates : List CompanyRate :=
  [⟨"Angang Steel", "PRC", 197⟩, ⟨"Tianjin Angang Tiantie", "PRC", 197⟩,
    ⟨"Magnitogorsk Iron & Steel Works", "Russia", 187⟩, ⟨"PAO Severstal", "Russia", 340⟩]

/-- Art. 1(2): four individual rates. -/
theorem individual_count : individualRates.length = 4 := rfl

/-- Art. 1(2): the residual rate of the PRC, in tenths of a percent. -/
def residualPrc : Nat := 221

/-- Art. 1(2): the residual rate of Russia. -/
def residualRussia : Nat := 361

/-- Art. 1(2): the Angang rate is below the PRC residual. -/
theorem angang_below_residual : 197 < residualPrc := by decide

/-- Art. 1(2): the Magnitogorsk rate is below the Russian residual. -/
theorem magnitogorsk_below_residual : 187 < residualRussia := by decide

/-- Art. 1(2): the Severstal rate is below the Russian residual. -/
theorem severstal_below_residual : 340 < residualRussia := by decide

/-- Art. 1(2): the two residual rates differ. -/
theorem residuals_differ : residualPrc ≠ residualRussia := by decide

/-- Art. 1(3): the applicable rate depends on a valid invoice. -/
def applicableRate (individual residual : Nat) (validInvoice : Bool) : Nat :=
  if validInvoice then individual else residual

/-- Art. 1(3): with a valid invoice, the individual rate. -/
theorem with_invoice : applicableRate 197 221 true = 197 := rfl

/-- Art. 1(3): without it, the residual rate. -/
theorem without_invoice : applicableRate 197 221 false = 221 := rfl

/-- Art. 1(4): a new exporting producer provides three kinds of evidence. -/
def newProducerConditions : List String :=
  ["no export during the original investigation period", "no relation to a company under measures",
    "actual or irrevocable contractual exports"]

/-- Art. 1(4): three conditions. -/
theorem new_producer_condition_count : newProducerConditions.length = 3 := rfl

/-! ## Art. 2: interaction with the safeguard quota duty -/

/-- Art. 2(1) and (3): the duty collected is the higher of the anti-dumping and safeguard
    duties. -/
def collected (antiDumping safeguard : Nat) : Nat := max antiDumping safeguard

/-- Art. 2(1): where the safeguard duty exceeds the anti-dumping one, the safeguard alone. -/
theorem safeguard_higher : collected 197 300 = 300 := rfl

/-- Art. 2(3): where it is lower, the total is the anti-dumping duty: the safeguard plus the
    difference (197 = 200 + (300 - ... ) in the model, 200 + 100 = 300 would exceed, so the
    check is on the total). -/
theorem anti_dumping_higher : collected 300 200 = 300 := rfl

/-- Art. 2: the collected amount is always one of the two duties. -/
theorem collected_is_one (a b : Nat) : collected a b = a ∨ collected a b = b := by
  unfold collected
  by_cases h : a ≤ b
  · exact Or.inr (Nat.max_eq_right h)
  · exact Or.inl (Nat.max_eq_left (Nat.le_of_lt (Nat.lt_of_not_le h)))

/-- Art. 2(5): the suspension lasts as long as the safeguard duty applies. -/
def suspended (safeguardApplies : Bool) : Bool := safeguardApplies

/-! ## Art. 3: entry into force -/

/-- Publication in the Official Journal (OJ L 277, 27.10.2022, p. 149). -/
def published : Date := ⟨2022, 10, 27⟩

/-- Art. 3: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 3: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 3: entry into force on 28 October 2022. -/
theorem inForce_day : inForce.toDays = (⟨2022, 10, 28⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Trade.SteelAntiDumping
