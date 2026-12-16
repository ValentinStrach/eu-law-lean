import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Provisional anti-dumping duty on hot-rolled stainless steel: Regulation (EU) 2020/508

Source: Commission Implementing Regulation (EU) 2020/508 of 7 April 2020 imposing a
provisional anti-dumping duty on imports of certain hot rolled stainless steel sheets and
coils originating in Indonesia, the People's Republic of China and Taiwan, OJ L 110,
8.4.2020, p. 3, CELEX 32020R0508, ELI
<https://eur-lex.europa.eu/eli/reg_impl/2020/508/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32020R0508).

Checked figures and rules:
* Art. 1(1): the product concerned (flat-rolled stainless steel, hot-rolled, with an exclusion
  for wide and thick products not in coils), under nine HS codes, originating in the PRC,
  Taiwan and Indonesia.
* Art. 1(2): the provisional rates, in tenths of a percent: Indonesia 17,0 % for all;
  the PRC: Shanxi Taigang, Taiyuan Taigang Daming, Tisco Guangdong and Tianjin TISCO 18,9 %,
  Fujian Fuxin 14,5 %, Xiangshui Defeng 17,4 %, Fujian Dingxin 17,4 %, all other 18,9 %;
  Taiwan: Yieh United 6,0 %, Tang Eng 6,0 %, Walsin Lihwa 7,5 %, all other 7,5 %.
* Art. 1(3): the individual rates only with a valid invoice and declaration, else the
  residual rate.
* Art. 1(4): release for free circulation against a security deposit equal to the provisional
  duty.
* Art. 2: written comments within 15 calendar days of entry into force, hearing requests
  within 5 calendar days.
* Art. 3: entry into force on the day following publication (OJ of 8 April 2020, so 9 April
  2020), Art. 1 applying for six months.

Assumptions:
- The rates are in tenths of a percent.
- The durations are in months and days.
- Dates are calendar days.

Not modelled: the recitals (dumping, injury, Union interest) and the dumping margins.
-/

namespace EuLaw.Trade.StainlessSteelProvisional

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the rates -/

/-- A company rate, in tenths of a percent. -/
structure CompanyRate where
  company : String
  rateTenths : Nat
  deriving Repr

/-- Art. 1(2): the PRC individual rates. -/
def prcRates : List CompanyRate :=
  [⟨"Shanxi Taigang", 189⟩, ⟨"Taiyuan Taigang Daming", 189⟩, ⟨"Tisco Guangdong", 189⟩,
    ⟨"Tianjin TISCO", 189⟩, ⟨"Fujian Fuxin", 145⟩, ⟨"Xiangshui Defeng", 174⟩,
    ⟨"Fujian Dingxin", 174⟩]

/-- Art. 1(2): the PRC residual rate. -/
def prcResidual : Nat := 189

/-- Art. 1(2): each PRC individual rate is at most the residual. -/
theorem prc_within :
    prcRates.all (fun r => decide (r.rateTenths ≤ prcResidual)) = true := rfl

/-- Art. 1(2): the Taiwan individual rates. -/
def taiwanRates : List Nat := [60, 60, 75]

/-- Art. 1(2): the Taiwan residual rate. -/
def taiwanResidual : Nat := 75

/-- Art. 1(2): each Taiwan individual rate is at most the residual. -/
theorem taiwan_within : taiwanRates.all (fun r => decide (r ≤ taiwanResidual)) = true := rfl

/-- Art. 1(2): the two 6,0 % rates are equal. -/
theorem taiwan_equal : taiwanRates.head? = some 60 ∧ taiwanRates[1]? = some 60 := ⟨rfl, rfl⟩

/-- Art. 1(2): the Taiwan residual is below the PRC residual. -/
theorem taiwan_below_prc : taiwanResidual < prcResidual := by decide

/-- Art. 1(2): the Taiwan residual is below the Indonesian rate. -/
theorem taiwan_below_indonesia : taiwanResidual < 170 := by decide

/-- Art. 1(2): the Indonesian rate. -/
def indonesiaRate : Nat := 170

/-- Art. 1(2): the Indonesian rate is below the PRC residual. -/
theorem indonesia_below_prc : indonesiaRate < prcResidual := by decide

/-- Art. 1(3): the applicable rate depends on a valid invoice. -/
def applicableRate (individual residual : Nat) (validInvoice : Bool) : Nat :=
  if validInvoice then individual else residual

/-- Without invoice, the residual rate. -/
theorem without_invoice : applicableRate 145 189 false = 189 := rfl

/-- With it, the individual rate. -/
theorem with_invoice : applicableRate 145 189 true = 145 := rfl

/-- Art. 1(4): the security deposit equals the provisional duty. -/
def securityDeposit (duty : Nat) : Nat := duty

/-- The deposit is the duty itself. -/
theorem deposit_eq (d : Nat) : securityDeposit d = d := rfl

/-! ## Art. 2: the deadlines -/

/-- Art. 2(2) and (3): hearing requests within five days. -/
def hearingDays : Nat := 5

/-- Art. 2(1): comments within fifteen days. -/
def commentDays : Nat := 15

/-- Five days come before fifteen. -/
theorem hearing_before_comments : hearingDays < commentDays := by decide

/-- A request on the tenth day is late for a hearing but in time for comments. -/
theorem tenth_day : decide (hearingDays < 10) = true ∧ decide (10 ≤ commentDays) = true := by
  decide

/-! ## Art. 3: entry into force and duration -/

/-- Publication in the Official Journal (OJ L 110, 8.4.2020, p. 3). -/
def published : Date := ⟨2020, 4, 8⟩

/-- Entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- One day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Entry into force on 9 April 2020. -/
theorem inForce_day : inForce.toDays = (⟨2020, 4, 9⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 3: the duty applies for six months, ending on 9 October 2020, 183 days later. -/
theorem six_months :
    (⟨2020, 10, 9⟩ : Date).toDays = (⟨2020, 4, 9⟩ : Date).toDays + 183 := by decide

/-- Six months is half a year. -/
def provisionalMonths : Nat := 6

end EuLaw.Trade.StainlessSteelProvisional
