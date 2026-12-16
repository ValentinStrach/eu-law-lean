import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Anti-dumping duty on iron or steel fasteners: Regulation (EU) 2022/191

Source: Commission Implementing Regulation (EU) 2022/191 of 16 February 2022 imposing a
definitive anti-dumping duty on imports of certain iron or steel fasteners originating in the
People's Republic of China, OJ L 36, 17.2.2022, p. 1, CELEX 32022R0191, ELI
<https://eur-lex.europa.eu/eli/reg_impl/2022/191/oj>, consolidated version
02022R0191-20260922 (amended eleven times), retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1(1): the product concerned (wood screws, self-tapping screws, other screws and bolts
  with heads, washers, of iron or steel other than stainless, with the CN and TARIC codes).
* Art. 1(2): the duty rates, in tenths of a percent: Jiangsu Yongyi Fastener 22,1 %, Ningbo
  Jinding Fastening Piece 46,1 %, Wenzhou Junhao Industry 48,8 %, other cooperating companies
  of the Annex 39,6 %, all other companies 86,5 %.
* Art. 1(3): the individual rates apply only on presentation of a valid commercial invoice
  with the declaration; otherwise the residual rate applies.
* Art. 2: a new exporting producer may be added, providing three kinds of evidence (no
  export during the investigation period of 1 July 2019 to 30 June 2020, no relation to a
  company under measures, actual or irrevocable contractual exports).
* Art. 3: the registration under Regulation 2021/970 is discontinued and that Regulation
  repealed, no definitive duty is levied retroactively on registered imports, and the data
  are no longer kept.
* Art. 4: entry into force on the day following publication (OJ of 17 February 2022, so
  18 February 2022).

Assumptions:
- The rates are in tenths of a percent (22,1 % is 221).
- The conditions are Booleans.
- Dates are calendar days.

Not modelled: the recitals (dumping, injury, Union interest) and the company tables of the
Annex.
-/

namespace EuLaw.Trade.FastenerAntiDumping

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the duty rates -/

/-- A company rate. -/
structure CompanyRate where
  company : String
  rateTenths : Nat
  deriving Repr

/-- Art. 1(2): the three individual rates. -/
def individualRates : List CompanyRate :=
  [⟨"Jiangsu Yongyi Fastener", 221⟩, ⟨"Ningbo Jinding Fastening Piece", 461⟩,
    ⟨"Wenzhou Junhao Industry", 488⟩]

/-- Art. 1(2): three individual rates. -/
theorem individual_count : individualRates.length = 3 := rfl

/-- Art. 1(2): the cooperating companies' rate. -/
def cooperatingRate : Nat := 396

/-- Art. 1(2): the residual rate. -/
def residualRate : Nat := 865

/-- Art. 1(2): every individual rate is below the residual one. -/
theorem individual_below_residual :
    individualRates.all (fun r => decide (r.rateTenths < residualRate)) = true := rfl

/-- Art. 1(2): the cooperating rate is below the residual one. -/
theorem cooperating_below_residual : cooperatingRate < residualRate := by decide

/-- Art. 1(2): the individual rates are distinct and ordered (22,1, 46,1, 48,8). -/
theorem individual_ordered : 221 < 461 ∧ 461 < 488 := by decide

/-- Art. 1(2): the cooperating average lies below the highest individual rate. -/
theorem cooperating_below_highest : cooperatingRate < 488 := by decide

/-- Art. 1(3): the applicable rate depends on a valid invoice. -/
def applicableRate (individual residual : Nat) (validInvoice : Bool) : Nat :=
  if validInvoice then individual else residual

/-- Art. 1(3): with a valid invoice, the individual rate. -/
theorem with_invoice : applicableRate 221 865 true = 221 := rfl

/-- Art. 1(3): without it, the residual rate. -/
theorem without_invoice : applicableRate 221 865 false = 865 := rfl

/-! ## Art. 2: new exporting producers -/

/-- Art. 2: the three kinds of evidence. -/
def newProducerConditions : List String :=
  ["no export during the investigation period", "no relation to a company under measures",
    "actual or irrevocable contractual exports"]

/-- Art. 2: three conditions. -/
theorem new_producer_count : newProducerConditions.length = 3 := rfl

/-- Art. 2: the investigation period. -/
def investigationStart : Date := ⟨2019, 7, 1⟩

/-- Art. 2: its end. -/
def investigationEnd : Date := ⟨2020, 6, 30⟩

/-- Art. 2: the period is exactly one year (the day after its end is the first anniversary). -/
theorem investigation_one_year :
    investigationEnd.toDays + 1 = (⟨2020, 7, 1⟩ : Date).toDays := by decide

/-- Art. 2: the period is ordered. -/
theorem investigation_ordered : investigationStart.toDays < investigationEnd.toDays := by decide

/-! ## Art. 3: registration -/

/-- Art. 3(1): the registration of Regulation 2021/970 is discontinued.
    (The repealed Regulation is no longer active.) -/
def registrationActive (repealed : Bool) : Bool := !repealed

/-- Art. 3(1): after the repeal, no registration. -/
theorem registration_after_repeal : registrationActive true = false := rfl

/-- Art. 3(2): no definitive duty is levied retroactively on registered imports. -/
def retroactiveDuty : Bool := false

/-- Art. 3(2): no retroactive duty. -/
theorem no_retroactive_duty : retroactiveDuty = false := rfl

/-! ## Art. 4: entry into force -/

/-- Publication in the Official Journal (OJ L 36, 17.2.2022, p. 1). -/
def published : Date := ⟨2022, 2, 17⟩

/-- Art. 4: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 4: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 4: entry into force on 18 February 2022. -/
theorem inForce_day : inForce.toDays = (⟨2022, 2, 18⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Trade.FastenerAntiDumping
