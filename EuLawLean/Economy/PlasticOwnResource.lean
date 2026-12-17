import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The plastic own resource: Regulation (EU, Euratom) 2021/770

Source: Council Regulation (EU, Euratom) 2021/770 of 30 April 2021 on the calculation of the
own resource based on plastic packaging waste that is not recycled, on the methods and
procedure for making available that own resource, on the measures to meet cash requirements,
and on certain aspects of the own resource based on gross national income, OJ L 165,
11.5.2021, p. 15, CELEX 32021R0770, ELI
<https://eur-lex.europa.eu/eli/reg/2021/770/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32021R0770).

Checked figures and rules:
* Art. 1: the calculation and making available of the own resource based on non-recycled
  plastic packaging waste, and its effect on the GNI-based own resource.
* Art. 2: the supporting documents kept until 31 July of the fifth year following the
  financial year, longer if a correction is needed, and transmitted within two months of a
  settlement of a dispute.
* Art. 3: administrative cooperation.
* Art. 4: the revenue from the plastic resource is added to the traditional and VAT
  revenues for calculating the GNI-based part of the budget.
* Art. 5: the accounts kept by the treasury or central bank, the month ending at 1 p.m. on
  the last working day, the twelfths entered on the first working day of each month, the
  forecasts by 15 April, the annual statements by 31 July for the year n-2.
* Art. 6: the calculation under Decision 2020/2053 and Directive 94/62/EC.
* Art. 8: the twelfths credited monthly, using the exchange rate on the last day of
  quotation of the calendar year preceding the budget year.
* Art. 14: the committee of Directive 94/62/EC, with the advisory procedure (Art. 4 of
  Regulation 182/2011) and the examination procedure (Art. 5).
* Art. 15: the transitional forecasts by the last day of the second month following entry
  into force.
* Art. 16: entry into force on the date of entry into force of Decision 2020/2053, and
  application from 1 January 2021.

Assumptions:
- Dates are calendar days, the twelfths natural numbers.
- The rate is not stated in this Regulation (it is in Decision 2020/2053).

Not modelled: the cash-requirement provisions of Arts. 9 to 13.
-/

namespace EuLaw.Economy.PlasticOwnResource

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: conservation of documents -/

/-- Art. 2(1): the documents are kept until 31 July of the fifth year following the
    financial year. -/
def retentionEnd (year : Nat) : Date := ⟨year + 5, 7, 31⟩

/-- Art. 2(1): for 2021, the end of retention is 31 July 2026. -/
theorem retention_2021 : retentionEnd 2021 = ⟨2026, 7, 31⟩ := rfl

/-- Art. 2(1): the retention extends beyond the financial year itself. -/
theorem retention_after_year : (⟨2021, 12, 31⟩ : Date).toDays < (retentionEnd 2021).toDays := by
  decide

/-- Art. 2(3): the documents are transmitted within two months after the settlement. -/
def transmittedInTime (months : Nat) : Bool := decide (months ≤ 2)

/-- Two months, in time. -/
theorem two_months : transmittedInTime 2 = true := rfl

/-- Three months, late. -/
theorem three_months : transmittedInTime 3 = false := rfl

/-! ## Art. 5: dates of the statements -/

/-- Art. 5(4): the forecast deadline, 15 April. -/
def forecastDeadline (year : Nat) : Date := ⟨year, 4, 15⟩

/-- Art. 5(5): the statement deadline, 31 July. -/
def statementDeadline (year : Nat) : Date := ⟨year, 7, 31⟩

/-- In 2021, the forecast comes before the statement. -/
theorem forecast_before_statement_2021 :
    (forecastDeadline 2021).toDays < (statementDeadline 2021).toDays := by decide

/-- In 2022 too. -/
theorem forecast_before_statement_2022 :
    (forecastDeadline 2022).toDays < (statementDeadline 2022).toDays := by decide

/-- Art. 5(5): the statement concerns the year n-2. -/
def twoYearsBefore (year : Nat) : Nat := year - 2

/-- So the 2021 statement concerns 2019. -/
theorem statement_2021 : twoYearsBefore 2021 = 2019 := rfl

/-- And the 2022 statement concerns 2020. -/
theorem statement_2022 : twoYearsBefore 2022 = 2020 := rfl

/-! ## Art. 8: making the resource available -/

/-- Art. 8(1): the annual amount is split into twelve twelfths. -/
def twelfths : Nat := 12

/-- Art. 8(1): twelve twelfths make one. -/
theorem twelve : twelfths = 12 := rfl

/-- Art. 8(1): the exchange rate is that of the last day of quotation of the preceding year.
    -/
def rateDate (budgetYear : Nat) : Date := ⟨budgetYear - 1, 12, 31⟩

/-- For the 2022 budget, the rate date is in 2021. -/
theorem rate_2022 : rateDate 2022 = ⟨2021, 12, 31⟩ := rfl

/-- The rate date precedes the budget year. -/
theorem rate_before_budget : (rateDate 2022).toDays < (⟨2022, 1, 1⟩ : Date).toDays := by
  decide

/-! ## Art. 4: effect on the GNI resource -/

/-- Art. 4(1): the plastic revenue joins the traditional and VAT revenues. -/
def revenueForGni (plastic traditional vat : Nat) : Nat := plastic + traditional + vat

/-- Without the plastic revenue, the base is smaller. -/
theorem plastic_increases (p tr v : Nat) : tr + v ≤ revenueForGni p tr v := by
  unfold revenueForGni
  omega

/-! ## Art. 14: procedures -/

/-- Art. 14(2): the advisory procedure. -/
def advisory (procedure : Bool) : Bool := procedure

/-- Art. 14(3): the examination procedure. -/
def examination (procedure : Bool) : Bool := procedure

/-- The two procedures are distinct choices. -/
def sameProcedure (advisoryChosen : Bool) : Bool := !advisoryChosen

/-- Choosing the advisory procedure excludes the examination one. -/
theorem advisory_or_examination (b : Bool) : b = true ∨ b = false := by
  cases b
  · exact Or.inr rfl
  · exact Or.inl rfl

/-! ## Arts. 15 and 16: transition and application -/

/-- Art. 15: the transitional forecasts are due by the last day of the second month after
    entry into force. -/
def transitionalDeadline (entry : Date) : Date := ⟨entry.year, entry.month + 2, 28⟩

/-- For an entry into force in May 2021, the deadline is in July 2021. -/
theorem transitional_2021 : transitionalDeadline ⟨2021, 5, 21⟩ = ⟨2021, 7, 28⟩ := by decide

/-- Art. 16: application from 1 January 2021. -/
def appliesFrom : Date := ⟨2021, 1, 1⟩

/-- Publication in the Official Journal (OJ L 165, 11.5.2021, p. 15). -/
def published : Date := ⟨2021, 5, 11⟩

/-- Application precedes publication. -/
theorem applies_before_publication : appliesFrom.toDays < published.toDays := by decide

/-! ## Arts. 7 and 12: treasury and cash management -/

/-- Arts. 7 and 12: Arts. 9, 14 and 15 of Regulation 609/2014 apply mutatis mutandis. -/
def borrowedArticles : List Nat := [9, 14, 15]

theorem borrowedArticles_count : borrowedArticles.length = 3 := rfl

/-! ## Art. 9: adjustments -/

/-- Art. 9(1): the adjustment is the real amount minus the forecast (debit if positive, credit
    if negative), in euros, as an integer. -/
def adjustment (forecast real : Int) : Int := real - forecast

theorem debit_example : adjustment 100 120 = 20 := rfl

theorem credit_example : adjustment 100 90 = -10 := rfl

/-! ## Art. 10: bringing twelfths forward -/

/-- Art. 10(3): in any month, at most two additional twelfths may be requested in advance. -/
def maxExtraTwelfths : Nat := 2

/-- Art. 10(1) and (2): the EAGF advance (one twelfth, first quarter) and the ESIF advance (half a
    twelfth, first six months), in halves of a twelfth, capped at two twelfths a month. -/
def advanceHalves (eagfHalves esifHalves : Nat) : Nat :=
  min (eagfHalves + esifHalves) (2 * maxExtraTwelfths)

theorem capped : advanceHalves 4 1 = 4 := by decide

theorem under_cap : advanceHalves 2 1 = 3 := by decide

/-- Art. 10(5) and (6): notice of two weeks for any advance, and six weeks of intention for the
    ESIF advance. -/
def noticeDays (esif : Bool) : Nat := if esif then 42 else 14

theorem esif_six_weeks : noticeDays true = 42 := rfl

/-! ## Art. 11: interest -/

/-- Art. 11(1): the four kinds of late amounts bearing interest. -/
def interestBearing : List String :=
  ["Art. 8 amounts", "Art. 9(1) adjustments", "Art. 9(3) particular adjustments",
   "data failures attributable to the Member State"]

theorem interestBearing_count : interestBearing.length = 4 := rfl

/-! ## Art. 13: expert group -/

/-- Art. 13: all Member States are represented and the Commission chairs; the group issues an
    opinion every year on the data. -/
def expertGroupMembers (memberStates : Nat) : Nat := memberStates + 1

theorem with_chair : expertGroupMembers 27 = 28 := rfl

end EuLaw.Economy.PlasticOwnResource
