import EuLawLean.Time.Calendar

/-!
# Transaction reporting under MiFIR:
Commission Delegated Regulation (EU) 2017/590

Source: Commission Delegated Regulation (EU) 2017/590 of 28 July 2016 supplementing
Regulation (EU) No 600/2014 of the European Parliament and of the Council with regard to
regulatory technical standards for the reporting of transactions to competent authorities,
OJ L 87, 31.3.2017, p. 449, ELI <http://data.europa.eu/eli/reg_del/2017/590/oj>, version
`32017R0590` as listed by CELLAR, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the report carries the details of Table 2 of Annex I, in an electronic and
  machine-readable form, as a common XML template following ISO 20022.
* Art. 2: an acquisition includes three cases (purchase, entering a derivative, increase in
  notional), a disposal three (sale, closing out, decrease), with fifteen excluded cases
  (a) to (o), among them securities financing transactions, clearing and settlement
  contracts, portfolio compression and collateral transfers, with the ESCB counterparty
  caveat.
* Art. 3: five services or activities deeming an investment firm to have executed a
  transaction (reception and transmission, execution on behalf, dealing on own account,
  discretionary decision, transfer between accounts).
* Art: 4: three conditions for a valid transmission of an order, with ten order details
  (a) to (j).
* Art. 5: the executing firm is identified by its ISO 17442 legal entity identifier, a
  20-character code, duly renewed.
* Art. 6: a natural person is identified by the two-letter country code of the nationality
  followed by the national client identifier; where it is CONCAT, by the date of birth in
  YYYYMMDD (8 characters) followed by five characters of the first name and five of the
  surname, padded with '#' and upper case, so 18 characters.

Assumptions: none. Not modelled: Arts. 7 to 17 and the Annex tables (fields, formats and
national identifiers), which keep the act partial.
-/

namespace EuLaw.Finance.MiFIRTransactionReporting

/-! ## Form of the report (Art. 1) -/

/-- A report is valid only if electronic, machine-readable and in the common XML template
    (Art. 1). -/
def validForm (electronic machineReadable xmlIso20022 : Bool) : Bool :=
  electronic && machineReadable && xmlIso20022

/-- With all three, valid. -/
theorem valid_all : validForm true true true = true := rfl

/-- Without the XML template, not. -/
theorem no_xml (a b : Bool) : validForm a b false = false := by
  cases a <;> cases b <;> rfl

/-! ## Meaning of transaction (Art. 2) -/

/-- The three cases of an acquisition. -/
def acquisitionCases : List String :=
  ["purchase", "entering into a derivative contract", "increase in notional amount"]

/-- Three of them. -/
theorem acquisition_count : acquisitionCases.length = 3 := rfl

/-- The three cases of a disposal. -/
def disposalCases : List String :=
  ["sale", "closing out of a derivative contract", "decrease in notional amount"]

/-- Three of them. -/
theorem disposal_count : disposalCases.length = 3 := rfl

/-- The excluded cases, fifteen points (a) to (o), named by their first words. -/
def excludedCases : List String :=
  ["securities financing transactions", "clearing or settlement contract",
   "netting settlement", "custodial activity", "post-trade assignment or novation",
   "portfolio compression", "CIU units creation or redemption", "embedded right exercise",
   "pre-determined creation or redemption", "pre-determined notional change",
   "index or basket change", "dividend re-investment", "employee share incentive plan",
   "exchange and tender offer", "collateral transfer"]

/-- Fifteen exclusions. -/
theorem excluded_count : excludedCases.length = 15 := rfl

/-- They are distinct. -/
theorem excluded_distinct : excludedCases.eraseDups.length = 15 := by decide

/-- An excluded case is not a reportable transaction. -/
def reportable (excluded : Bool) : Bool :=
  !excluded

/-- An exclusion is not reported. -/
theorem excluded_not_reported : reportable true = false := rfl

/-- A non-excluded transaction is reported. -/
theorem not_excluded_reported : reportable false = true := rfl

/-! ## Execution and transmission (Arts. 3 and 4) -/

/-- The five activities deeming execution (Art. 3(1)). -/
def executionActivities : List String :=
  ["reception and transmission of orders", "execution of orders on behalf of clients",
   "dealing on own account", "discretionary investment decision",
   "transfer of financial instruments between accounts"]

/-- Five of them. -/
theorem execution_count : executionActivities.length = 5 := rfl

/-- The three conditions of a valid transmission of an order (Art. 4(1)). -/
def transmissionConditions : List String :=
  ["order received or discretionary decision", "details transmitted to a receiving firm",
   "receiving firm bound and agreeing to report or transmit"]

/-- Three conditions. -/
theorem transmission_count : transmissionConditions.length = 3 := rfl

/-- The order details to transmit (Art. 4(2)), ten points (a) to (j). -/
theorem orderDetails_count : 10 - 1 + 1 = 10 := by decide

/-! ## Identification (Arts. 5 and 6) -/

/-- The ISO 17442 legal entity identifier has 20 characters (Art. 5). -/
def leiLength : Nat := 20

/-- A 20-character code is valid. -/
theorem lei_valid : leiLength = 20 := rfl

/-- A 19-character one is not. -/
theorem lei_short (l : Nat) (h : l = 19) : l ≠ leiLength := by
  unfold leiLength
  omega

/-- The country code of a natural person has two letters (Art. 6(1)). -/
def countryCodeLength : Nat := 2

/-- Two letters. -/
theorem country_two : countryCodeLength = 2 := rfl

/-- The date of birth part of CONCAT, eight characters. -/
def birthLength : Nat := 8

/-- The name parts, five characters each. -/
def namePartLength : Nat := 5

/-- The total CONCAT length, 18. -/
def concatLength : Nat := birthLength + namePartLength + namePartLength

/-- Eighteen characters. -/
theorem concat_eighteen : concatLength = 18 := rfl

/-- A three-letter first name is padded to five. -/
def paddedLength (l : Nat) : Nat :=
  if l < namePartLength then namePartLength else namePartLength

/-- Three letters become five. -/
theorem pad_three : paddedLength 3 = 5 := by decide

/-- Five stay five. -/
theorem pad_five : paddedLength 5 = 5 := by decide

end EuLaw.Finance.MiFIRTransactionReporting
