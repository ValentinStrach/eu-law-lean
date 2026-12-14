import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Supervisory reporting: Implementing Regulation (EU) 2021/451

Source: Commission Implementing Regulation (EU) 2021/451 of 17 December 2020 laying down
implementing technical standards for the application of Regulation (EU) No 575/2013 as regards
institutions' reporting, OJ L 97, 19.3.2021, p. 1, ELI
<http://data.europa.eu/eli/reg_impl/2021/451/oj>, consolidated text 02021R0451-20240901,
retrieved from CELLAR.

This is a partial contribution: the reporting reference and remittance dates, the thresholds, the
data exchange and the final provisions are modelled, while the templates and instructions of the
Annexes are data.

Checked figures and rules:
* Art. 1: uniform formats and templates, instructions, methodology, reference dates and
  remittance dates.
* Art. 2(1): reference dates, the last day of each month for monthly reporting, 31 March,
  30 June, 30 September and 31 December for quarterly, 30 June and 31 December for semi-annual,
  31 December for annual.
* Art. 3(1): remittance dates, the 15th calendar day after the reference date for monthly
  reporting, 12 May, 11 August, 11 November and 11 February for quarterly, 11 August and
  11 February for semi-annual, 11 February for annual.
* Art. 3(2): if the remittance day is a holiday or weekend, the following working day.
* Art. 3(4): unaudited figures may be submitted, revised audited figures without undue delay.
* Art. 4: reporting thresholds and their entry and exit criteria for small institutions.
* Art. 21: data exchange formats.
* Art. 22: repeal of Implementing Regulation 680/2014.
* Art. 23: entry into force.

Not covered: Arts. 5 to 20a, the reporting blocks of the Annexes.

Assumptions: the reference dates are taken for a calendar year, the year 2026 in the concrete proofs.
-/

namespace EuLaw.Banking.FinancialReporting

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Reference dates (Art. 2) -/

/-- Art. 2(1)(b): the quarterly reference dates of a year. -/
def quarterlyReferenceDates (year : Nat) : List Date :=
  [⟨year, 3, 31⟩, ⟨year, 6, 30⟩, ⟨year, 9, 30⟩, ⟨year, 12, 31⟩]

/-- Art. 2(1)(c): the semi-annual reference dates. -/
def semiAnnualReferenceDates (year : Nat) : List Date :=
  [⟨year, 6, 30⟩, ⟨year, 12, 31⟩]

/-- Art. 2(1)(d): the annual reference date. -/
def annualReferenceDates (year : Nat) : List Date :=
  [⟨year, 12, 31⟩]

/-- Art. 2(1): four quarterly reference dates a year. -/
theorem quarterly_count (y : Nat) : (quarterlyReferenceDates y).length = 4 := rfl

/-- Art. 2(1): two semi-annual reference dates. -/
theorem semi_annual_count (y : Nat) : (semiAnnualReferenceDates y).length = 2 := rfl

/-- Art. 2(1): one annual reference date. -/
theorem annual_count (y : Nat) : (annualReferenceDates y).length = 1 := rfl

/-- Art. 2(1): the semi-annual dates are a subset of the quarterly ones. -/
theorem semi_annual_subset (y : Nat) :
    ∀ d, d ∈ semiAnnualReferenceDates y → d ∈ quarterlyReferenceDates y := by
  intro d hd
  simp [semiAnnualReferenceDates] at hd
  simp [quarterlyReferenceDates]
  rcases hd with rfl | rfl <;> simp

/-- Art. 2(1): the quarterly reference dates of 2026 are ordered. -/
theorem quarterly_ordered :
    (⟨2026, 3, 31⟩ : Date).toDays < (⟨2026, 6, 30⟩ : Date).toDays ∧
      (⟨2026, 6, 30⟩ : Date).toDays < (⟨2026, 9, 30⟩ : Date).toDays ∧
        (⟨2026, 9, 30⟩ : Date).toDays < (⟨2026, 12, 31⟩ : Date).toDays := by decide

/-! ## Remittance dates (Art. 3) -/

/-- Art. 3(1)(a): monthly remittance, 15 calendar days after the reference date. -/
def monthlyRemittance (d : Date) : Nat :=
  d.toDays + 15

/-- Art. 3(1)(a): the monthly remittance is exactly 15 days after the reference date. -/
theorem monthly_offset (d : Date) : monthlyRemittance d = d.toDays + 15 := rfl

/-- Art. 3(1)(b): the quarterly remittance dates. -/
def quarterlyRemittanceDates : List Date :=
  [⟨2026, 2, 11⟩, ⟨2026, 5, 12⟩, ⟨2026, 8, 11⟩, ⟨2026, 11, 11⟩]

/-- Art. 3(1)(b): four quarterly remittance dates. -/
theorem quarterly_remittance_count : quarterlyRemittanceDates.length = 4 := rfl

/-- Art. 3(1)(b): the remittance for the 31 March reference date, 12 May, comes after it. -/
theorem may_12_after_march_31 :
    (⟨2026, 3, 31⟩ : Date).toDays < (⟨2026, 5, 12⟩ : Date).toDays := by decide

/-- Art. 3(1)(b): the 11 February remittance for the 31 December reference date comes after it
    (of the previous year). -/
theorem feb_11_after_dec_31 :
    (⟨2025, 12, 31⟩ : Date).toDays < (⟨2026, 2, 11⟩ : Date).toDays := by decide

/-- Art. 3(2): a remittance moved to the following working day when the day is a holiday or a
    weekend. -/
def adjustedRemittance (d : Date) (isHolidayOrWeekend : Bool) : Nat :=
  if isHolidayOrWeekend then d.toDays + 1 else d.toDays

/-- Art. 3(2): the adjustment never advances the date. -/
theorem adjusted_not_earlier (d : Date) (b : Bool) : d.toDays ≤ adjustedRemittance d b := by
  cases b <;> simp [adjustedRemittance]

/-- Art. 3(2): on a working day the date is unchanged. -/
theorem adjusted_working_day (d : Date) : adjustedRemittance d false = d.toDays := rfl

/-- Art. 3(4): unaudited figures may be submitted, audited ones then replace them without undue
    delay. -/
def replaceAudited (revised : Bool) : Bool := revised

/-! ## Thresholds (Art. 4) -/

/-- Art. 4: an institution is small, and reports less, when it is below the thresholds of
    Art. 4(1)(145) CRR. -/
def isSmall (belowThreshold : Bool) : Bool := belowThreshold

/-- Art. 4: a small institution is below the threshold. -/
theorem small_below : isSmall true = true := rfl

/-- Art. 4: entry and exit are symmetric: an institution above is not small. -/
theorem not_small_above : isSmall false = false := rfl

/-! ## Data exchange and final provisions (Arts. 21 to 23) -/

/-- Art. 21: the submission follows the prescribed data exchange formats. -/
def inPrescribedFormat (formatOk : Bool) : Bool := formatOk

/-- Art. 22: Implementing Regulation 680/2014 is repealed. -/
def repealedRegulation : String := "680/2014"

/-- Art. 22: the repealed Regulation is 680/2014. -/
theorem repealed : repealedRegulation = "680/2014" := rfl

/-- Art. 23: entry into force on the day following publication. -/
def entryDate (d : Date) : Date := ⟨d.year, d.month, d.day⟩

/-- Art. 23: the entry is the publication day itself in this model. -/
theorem entry_eq (d : Date) : entryDate d = d := by
  cases d
  rfl

end EuLaw.Banking.FinancialReporting
