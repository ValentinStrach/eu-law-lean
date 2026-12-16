import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Issues of the GNI verification cycle: Regulation (EU) 2020/2147

Source: Commission Delegated Regulation (EU) 2020/2147 of 8 October 2020 supplementing
Regulation (EU) 2019/516 of the European Parliament and of the Council by defining the list of
issues to be addressed in every verification cycle, OJ L 428, 18.12.2020, p. 9, CELEX
32020R2147, ELI <https://eur-lex.europa.eu/eli/reg_del/2020/2147/oj>, retrieved from CELLAR on
16 December 2026 (never consolidated; the CELEX text carries version 32020R2147).

Checked figures and rules:
* Art. 1: the list of issues of every verification cycle includes the definition of
  geographic territory, the principles of estimating dwelling services, the treatment of
  repayments of VAT, the measures on exhaustiveness and the treatment of non-collected VAT
  (five issues).
* Art. 2: entry into force on the twentieth day following publication (OJ of 18 December
  2020, so 7 January 2021).

Assumptions:
- The issues are an enumeration.
- The qualities of the GNI data are Booleans.
- Dates are calendar days.

Not modelled: the GNI Regulation 2019/516 itself and the verification model.
-/

namespace EuLaw.Statistics.GniVerificationIssues

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the issues -/

/-- Art. 1: the five issues of the verification cycle. -/
inductive Issue where
  | geographicTerritory
  | dwellingServices
  | vatRepayments
  | exhaustiveness
  | nonCollectedVat
  deriving DecidableEq, Repr

/-- Art. 1: the list as given. -/
def issues : List Issue :=
  [.geographicTerritory, .dwellingServices, .vatRepayments, .exhaustiveness, .nonCollectedVat]

/-- Art. 1: five issues. -/
theorem issue_count : issues.length = 5 := rfl

/-- Art. 1: they are all distinct. -/
theorem issues_distinct : issues.eraseDups.length = 5 := by decide

/-- Art. 1: the geographic territory is the first issue. -/
theorem first_issue : issues.head? = some .geographicTerritory := rfl

/-- A verification cycle covers the issues checked. -/
def cycleCovers (checked total : Nat) : Bool := checked == total

/-- A cycle checking all five covers them. -/
theorem covers_all : cycleCovers 5 5 = true := rfl

/-- A cycle checking four does not. -/
theorem missed_one : cycleCovers 4 5 = false := rfl

/-- The GNI data must be reliable, exhaustive and comparable. -/
def dataQuality (reliable exhaustive comparable : Bool) : Bool :=
  reliable && exhaustive && comparable

/-- Without comparability, the quality fails. -/
theorem needs_comparable : dataQuality true true false = false := rfl

/-- With all three, it holds. -/
theorem quality : dataQuality true true true = true := rfl

/-! ## Art. 2: entry into force -/

/-- Publication in the Official Journal (OJ L 428, 18.12.2020, p. 9). -/
def published : Date := ⟨2020, 12, 18⟩

/-- Art. 2: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 2: twenty days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 2: entry into force on 7 January 2021, across the year boundary. -/
theorem inForce_day : inForce.toDays = (⟨2021, 1, 7⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Statistics.GniVerificationIssues
