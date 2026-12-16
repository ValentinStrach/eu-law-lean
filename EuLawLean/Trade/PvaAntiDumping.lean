import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Anti-dumping duties on polyvinyl alcohols: Regulation (EU) 2020/1336

Source: Commission Implementing Regulation (EU) 2020/1336 of 25 September 2020 imposing
definitive anti-dumping duties on imports of certain polyvinyl alcohols originating in the
People's Republic of China, OJ L 315, 29.9.2020, p. 1, CELEX 32020R1336, ELI
<https://eur-lex.europa.eu/eli/reg_impl/2020/1336/oj>, retrieved from CELLAR on 16 December
2026 (never consolidated; the CELEX text carries version 32020R1336).

Checked figures and rules:
* Art. 1(1): the product concerned, with a viscosity from 3 to 61 mPa s and a degree of
  hydrolysis from 80,0 to 99,9 mol % (ISO 15023-2), CN code ex 3905 30 00.
* Art. 1(2): the duty rates, in tenths of a percent: Shuangxin Group 72,9 %, Sinopec Group
  17,3 %, Wan Wei Group 55,7 %, other cooperating companies 57,9 %, all other companies
  72,9 %.
* Art. 1(3): the individual rates only with a valid commercial invoice with the declaration,
  otherwise the residual rate.
* Art. 1(4): an exemption for products imported for manufacturing dry-blend adhesives for
  the carton board industry, under the end-use procedure of Art. 254 of Regulation 952/2013.
* Art. 2: a new exporting producer may be added, providing three kinds of evidence (no export
  during the investigation period of 1 July 2018 to 30 June 2019, no relation to a company
  under measures, actual or irrevocable exports), and gets the 57,9 % rate.
* Art. 3: entry into force on the day following publication (OJ of 29 September 2020, so
  30 September 2020).

Assumptions:
- The rates are in tenths of a percent, the mol percentage in tenths, the viscosity in mPa s.
- The conditions are Booleans.
- Dates are calendar days.

Not modelled: the recitals (dumping, injury, Union interest) and Annex I.
-/

namespace EuLaw.Trade.PvaAntiDumping

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(1): the product ranges -/

/-- A value within a range. -/
def inRange (value lo hi : Nat) : Bool := decide (lo ≤ value) && decide (value ≤ hi)

/-- The viscosity range, 3 to 61 mPa s. -/
def viscosityIn (value : Nat) : Bool := inRange value 3 61

/-- At 3 mPa s, in. -/
theorem viscosity_3 : viscosityIn 3 = true := rfl

/-- At 2, out. -/
theorem viscosity_2 : viscosityIn 2 = false := rfl

/-- At 61, in. -/
theorem viscosity_61 : viscosityIn 61 = true := rfl

/-- At 62, out. -/
theorem viscosity_62 : viscosityIn 62 = false := rfl

/-- The hydrolysis range, 80,0 to 99,9 mol % (in tenths). -/
def hydrolysisIn (value : Nat) : Bool := inRange value 800 999

/-- At 80,0 %, in. -/
theorem hydrolysis_800 : hydrolysisIn 800 = true := rfl

/-- At 79,9 %, out. -/
theorem hydrolysis_799 : hydrolysisIn 799 = false := rfl

/-- At 99,9 %, in. -/
theorem hydrolysis_999 : hydrolysisIn 999 = true := rfl

/-- At 100,0 %, out. -/
theorem hydrolysis_1000 : hydrolysisIn 1000 = false := rfl

/-- The product concerned needs both ranges. -/
def isProduct (viscosity hydrolysis : Nat) : Bool :=
  viscosityIn viscosity && hydrolysisIn hydrolysis

/-- Both are needed: a correct viscosity with too high a hydrolysis is not the product. -/
theorem needs_both : isProduct 10 1000 = false := rfl

/-! ## Art. 1(2): the rates -/

/-- The Shuangxin rate, in tenths of a percent. -/
def shuangxinRate : Nat := 729

/-- The Sinopec rate. -/
def sinopecRate : Nat := 173

/-- The Wan Wei rate. -/
def wanWeiRate : Nat := 557

/-- The cooperating rate. -/
def cooperatingRate : Nat := 579

/-- The residual rate. -/
def residualRate : Nat := 729

/-- The Shuangxin rate equals the residual one. -/
theorem shuangxin_is_residual : shuangxinRate = residualRate := rfl

/-- The Sinopec rate is the lowest. -/
theorem sinopec_lowest : sinopecRate < wanWeiRate := by decide

/-- The cooperating rate is above Wan Wei. -/
theorem cooperating_above_wanwei : wanWeiRate < cooperatingRate := by decide

/-- The cooperating rate is below the residual. -/
theorem cooperating_below_residual : cooperatingRate < residualRate := by decide

/-- The four rates are strictly ordered except that Shuangxin equals the residual. -/
theorem rates_ordered :
    sinopecRate < wanWeiRate ∧ wanWeiRate < cooperatingRate ∧ cooperatingRate < residualRate :=
  ⟨by decide, by decide, by decide⟩

/-- Art. 1(3): the applicable rate depends on a valid invoice. -/
def applicableRate (individual residual : Nat) (validInvoice : Bool) : Nat :=
  if validInvoice then individual else residual

/-- With a valid invoice, the individual rate. -/
theorem with_invoice : applicableRate 173 729 true = 173 := rfl

/-- Without it, the residual. -/
theorem without_invoice : applicableRate 173 729 false = 729 := rfl

/-! ## Art. 1(4): the end-use exemption -/

/-- The exemption applies only under the end-use procedure. -/
def exempted (endUseProcedure : Bool) : Bool := endUseProcedure

/-- Without the procedure, no exemption. -/
theorem no_exemption_without_procedure : exempted false = false := rfl

/-! ## Art. 2: new exporting producers -/

/-- The three kinds of evidence for a new exporting producer. -/
def newProducerConditions : List String :=
  ["no export during the investigation period", "no relation to a company under measures",
    "actual or irrevocable exports"]

/-- Three conditions. -/
theorem new_producer_count : newProducerConditions.length = 3 := rfl

/-- The investigation period. -/
def investigationStart : Date := ⟨2018, 7, 1⟩

/-- Its end. -/
def investigationEnd : Date := ⟨2019, 6, 30⟩

/-- The period is exactly one year. -/
theorem investigation_one_year :
    investigationEnd.toDays + 1 = (⟨2019, 7, 1⟩ : Date).toDays := by decide

/-! ## Art. 3: entry into force -/

/-- Publication in the Official Journal (OJ L 315, 29.9.2020, p. 1). -/
def published : Date := ⟨2020, 9, 29⟩

/-- Entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- One day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Entry into force on 30 September 2020. -/
theorem inForce_day : inForce.toDays = (⟨2020, 9, 30⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Trade.PvaAntiDumping
