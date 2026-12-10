import EuLawLean.Time.Calendar

/-!
# Directive 2011/16/EU as amended by Directive (EU) 2023/2226 (DAC8): crypto-asset service
# providers, Art. 8ad and Annex VI

Sources: consolidated text 02011L0016-20260101,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02011L0016-20260101>; Directive
(EU) 2023/2226, OJ L, 24.10.2023, <https://eur-lex.europa.eu/eli/dir/2023/2226/oj>.

* Directive 2023/2226 Art. 2(1): transposition by 31 December 2025, application from
  1 January 2026 (Art. 2(2), (3): TIN provisions from 1 January 2028 and 1 January 2030).
* Annex VI, Section IV, B(3): a Reporting Crypto-Asset Service Provider (RCASP) is any
  crypto-asset service provider (Art. 3(1)(15) of Regulation (EU) 2023/1114, MiCA) and any
  Crypto-Asset Operator that effectuates Exchange Transactions for or on behalf of a Reportable
  User.
* Section IV, A(4): a Reportable Crypto-Asset is any crypto-asset other than a Central Bank
  Digital Currency, Electronic Money, or one that the RCASP has adequately determined cannot be
  used for payment or investment purposes.
* Section IV, C(3): a Reportable Retail Payment Transaction is a Transfer of Reportable
  Crypto-Assets in consideration of goods or services for a value exceeding USD 50 000 (or the
  equivalent in another currency). Section IV, D(2): for such a transaction effectuated for a
  merchant, the merchant's customer is also treated as a Crypto-Asset User, provided the RCASP
  must verify the customer's identity under domestic anti-money laundering rules.
* Section II, D: the information is reported annually in the calendar year following the year to
  which it relates, first for 2026. The Directive sets no day: each Member State does.
* Art. 8ad(6): the competent authority exchanges it within nine months following the end of the
  calendar year, so by 30 September of the following year (first by 30 September 2027).

Assumptions: amounts are in US dollar cents (conversion of other currencies is an input);
"exceeding" is strict. Not modelled: the nexus rules and the exemptions for providers reporting
elsewhere (Section I), the content of the report (Section II, B), due diligence (Section III),
the Crypto-Asset User and Reportable User tests beyond the retail-payment extension, penalties
(Art. 25a), and the CRS changes made by DAC8 to Annex I.
-/

namespace EuLaw.Tax.DAC.DAC8

open EuLaw.Time

/-- Date from which the Member States apply DAC8 (Directive 2023/2226 Art. 2(1)). -/
def applicationDate : Date := ⟨2026, 1, 1⟩

/-- Section IV, A(4). -/
structure CryptoAsset where
  centralBankDigitalCurrency : Bool := false
  electronicMoney : Bool := false
  /-- The RCASP has adequately determined that it cannot be used for payment or investment. -/
  noPaymentOrInvestmentUse : Bool := false
  deriving DecidableEq, Repr

def CryptoAsset.reportable (c : CryptoAsset) : Bool :=
  !c.centralBankDigitalCurrency && !c.electronicMoney && !c.noPaymentOrInvestmentUse

/-- A Transfer of crypto-assets. -/
structure Transfer where
  asset : CryptoAsset := {}
  /-- In consideration of goods or services. -/
  forGoodsOrServices : Bool := true
  /-- Value in US dollar cents. -/
  valueUsdCents : Nat
  deriving DecidableEq, Repr

/-- USD 50 000 in cents. -/
def retailThresholdCents : Nat := 5000000

/-- Section IV, C(3). -/
def reportableRetailPayment (t : Transfer) : Bool :=
  t.asset.reportable && t.forGoodsOrServices && t.valueUsdCents > retailThresholdCents

/-- Section IV, D(2): the merchant's customer is treated as a Crypto-Asset User. -/
def customerIsUser (t : Transfer) (amlVerificationRequired : Bool) : Bool :=
  reportableRetailPayment t && amlVerificationRequired

/-- Section II, D: the report on calendar year `y` is due during year `y + 1`; the last
    possible day under the Directive is 31 December, national law sets the actual day. -/
def reportingWindow (y : Nat) : Date × Date := (⟨y + 1, 1, 1⟩, ⟨y + 1, 12, 31⟩)

/-- Art. 8ad(6): exchange within nine months following the end of the calendar year. -/
def exchangeDeadline (y : Nat) : Date := (⟨y, 12, 31⟩ : Date).addMonths 9

/-- Section II, D: years for which reporting is due. -/
def reportingYear (y : Nat) : Bool := y ≥ 2026

/-! ## Theorems -/

/-- A payment of USD 50 000 or less is never a Reportable Retail Payment Transaction. -/
theorem not_retail_le_threshold (t : Transfer) (h : t.valueUsdCents ≤ 5000000) :
    reportableRetailPayment t = false := by
  have : ¬ t.valueUsdCents > 5000000 := by omega
  simp [reportableRetailPayment, retailThresholdCents, this]

/-- Stablecoins qualifying as Electronic Money and CBDCs are outside the regime. -/
theorem emoney_not_retail (t : Transfer) (h : t.asset.electronicMoney = true) :
    reportableRetailPayment t = false := by
  simp [reportableRetailPayment, CryptoAsset.reportable, h]

/-! ## Tests -/

-- Paying a car worth USD 60 000 in bitcoin: reportable; USD 50 000 exactly: not.
#guard reportableRetailPayment { valueUsdCents := 6000000 }
#guard !reportableRetailPayment { valueUsdCents := 5000000 }
#guard customerIsUser { valueUsdCents := 6000000 } true
#guard !customerIsUser { valueUsdCents := 6000000 } false
-- In Electronic Money (an e-money token): not reportable.
#guard !reportableRetailPayment { asset := { electronicMoney := true }, valueUsdCents := 6000000 }

-- First reporting year 2026: report during 2027, exchange by 30 September 2027.
#guard !reportingYear 2025 && reportingYear 2026
#guard reportingWindow 2026 == (⟨2027, 1, 1⟩, ⟨2027, 12, 31⟩)
#guard exchangeDeadline 2026 == ⟨2027, 9, 30⟩

end EuLaw.Tax.DAC.DAC8
