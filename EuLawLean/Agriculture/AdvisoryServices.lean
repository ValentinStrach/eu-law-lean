import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Agricultural advisory services in Italy: Council Regulation (EEC) No 270/79

Source: Council Regulation (EEC) No 270/79 of 6 February 1979 on the development of
agricultural advisory services in Italy, OJ L 38, 14.2.1979, p. 6, ELI
<http://data.europa.eu/eli/reg/1979/270/oj>, consolidated version
01979R0270-19950101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a common measure under Art. 6 of Regulation 729/70, financed by the Guidance
  Section of the EAGGF, for permanent agricultural information and guidance to Italian
  farmers.
* Art. 2: the outline plan of advisory work, drawn up by Italy, covering the training of
  advisers and their use, reviewed at least once every four years.
* Art. 3: the information the plan contains, notably the numbers of advisers trained each
  year and the three kinds of staff (advisory service leaders, general advisers,
  specialist advisers).
* Art. 4: the Commission approves the plan.
* Art. 6 and Art. 7: the training courses and the candidates' qualifications.
* Art. 11: the standard amount per adviser trained, installed or newly installed, 12 500
  ECU; the reimbursement rate, 50 % for the Mezzogiorno and 40 % for the rest; the Fund
  aid for at most six years of work; at least 60 % of the trained advisers working in the
  Mezzogiorno.
* Art. 12: the reimbursement applications cover a calendar year's expenditure and are
  submitted before 1 July of the following year.
* Art. 13: the Commission's report to the Parliament and Council before 1 August each
  year.
* Art. 15: entry into force on the third day following publication.

Assumptions: amounts in ECU, rates in whole percents. Not modelled: the Annex.
-/

namespace EuLaw.Agriculture.AdvisoryServices

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Rates and amounts (Art. 11) -/

/-- The reimbursement rate, 50 % in the Mezzogiorno, 40 % elsewhere. -/
def ratePct (mezzogiorno : Bool) : Nat := if mezzogiorno then 50 else 40

/-- The two rates. -/
theorem rates : ratePct true = 50 ∧ ratePct false = 40 := ⟨rfl, rfl⟩

/-- The Mezzogiorno rate is ten points higher. -/
theorem mezzogiorno_higher : ratePct false + 10 = ratePct true := by decide

/-- The standard amount per adviser, 12 500 ECU. -/
def standardEcu : Nat := 12500

/-- The Fund aid per adviser in the Mezzogiorno, 6 250 ECU. -/
theorem aid_mezzogiorno : standardEcu * ratePct true / 100 = 6250 := by decide

/-- Elsewhere, 5 000 ECU. -/
theorem aid_others : standardEcu * ratePct false / 100 = 5000 := by decide

/-- The Mezzogiorno aid is 25 % higher than the other. -/
theorem quarter_more : standardEcu * ratePct false / 100 * 125 / 100 = 6250 := by decide

/-- The Fund aid extends over at most six years of work. -/
def withinMaxYears (years : Nat) : Bool := decide (years ≤ 6)

/-- Six years are within. -/
theorem six_within : withinMaxYears 6 = true := by decide

/-- Seven are not. -/
theorem seven_outside : withinMaxYears 7 = false := by decide

/-- At least 60 % of the trained advisers work in the Mezzogiorno, in basis points. -/
def mezzogiornoShareOk (shareBp : Nat) : Bool := decide (6000 ≤ shareBp)

/-- Exactly 60 % is enough. -/
theorem share_60 : mezzogiornoShareOk 6000 = true := by decide

/-- 59,99 % is not. -/
theorem share_5999 : mezzogiornoShareOk 5999 = false := by decide

/-- Art. 2(2): the outline plan is reviewed at least every four years. -/
def reviewOk (yearsSinceReview : Nat) : Bool := decide (yearsSinceReview ≤ 4)

/-- Four years, still in time. -/
theorem review_at_4 : reviewOk 4 = true := by decide

/-- Five years, overdue. -/
theorem review_at_5 : reviewOk 5 = false := by decide

/-! ## The three kinds of staff (Art. 3) -/

/-- The three kinds of advisory staff named. -/
def adviserKinds : List String :=
  ["advisory service leaders", "general advisers", "specialist advisers"]

/-- Three. -/
theorem adviser_kind_count : adviserKinds.length = 3 := rfl

/-- They are distinct. -/
theorem adviser_kinds_distinct : adviserKinds.eraseDups.length = 3 := by decide

/-! ## Dates (Arts. 12, 13 and 15) -/

/-- Art. 12: the reimbursement application for a year's expenditure is due by 1 July of
    the following year. -/
def reimbursementDeadline (year : Nat) : Date := ⟨year + 1, 7, 1⟩

/-- Art. 12: for the 1994 expenditure, 1 July 1995. -/
theorem reimbursement_1994 : reimbursementDeadline 1994 = ⟨1995, 7, 1⟩ := by decide

/-- Art. 13: the annual report before 1 August. -/
def reportDeadline (year : Nat) : Date := ⟨year, 8, 1⟩

/-- Arts. 12 and 13: the report of the year after comes one month after the reimbursement
    deadline. -/
theorem report_one_month_later :
    (reportDeadline 1995).toDays = (reimbursementDeadline 1994).toDays + 31 := by decide

/-- Art. 15: publication in the Official Journal on 14 February 1979. -/
def published : Date := ⟨1979, 2, 14⟩

/-- Art. 15: entry on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 15: entered into force on 17 February 1979. -/
theorem entry_eq : entryDate = ⟨1979, 2, 17⟩ := by decide

/-- The Regulation of 6 February 1979 was adopted eight days before its publication. -/
def adopted : Date := ⟨1979, 2, 6⟩

/-- Eight days. -/
theorem eight_days : published.toDays - adopted.toDays = 8 := by decide

end EuLaw.Agriculture.AdvisoryServices
