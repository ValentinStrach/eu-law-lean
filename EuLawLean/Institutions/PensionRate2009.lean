import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Pension scheme contribution rate adjustment of 2009: Regulation (EC, Euratom)
No 1295/2009

Source: Council Regulation (EU, Euratom) No 1295/2009 of 22 December 2009 adjusting with
effect from 1 July 2009 the rate of contribution to the pension scheme of officials and
other servants of the European Union, OJ L 348, 29.12.2009, p. 9, ELI
<http://data.europa.eu/eli/reg/2009/1295/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Recital: on 1 September 2009 Eurostat submitted the report on the 2009 actuarial
  assessment; the contribution rate required to maintain the actuarial balance of the
  pension scheme is 11,3 % of the basic salary.
* Art. 1: with effect from 1 July 2009, the rate of the contribution referred to in
  Art. 83(2) of the Staff Regulations is 11,3 % of the basic salary.
* Art. 2: entry into force on the day following publication (OJ of 29 December 2009, so
  30 December 2009); the effect date of Art. 1 precedes entry into force by six months,
  a retroactive adjustment.

Assumptions: the rate is in basis points (11,3 % as 1130); the rate the Regulation
replaces is a parameter, not a figure of this act; the reference article of the Staff
Regulations is Art. 83(2).
-/

namespace EuLaw.Institutions.PensionRate2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The new rate (Art. 1) -/

/-- Art. 1: the adjusted contribution rate, in basis points of the basic salary. -/
def contributionRateBp : Nat := 1130

/-- Art. 1: the contributing article of the Staff Regulations. -/
def staffRegulationsArticle : String := "83(2)"

/-- Art. 1: the rate is 11,3 %. -/
theorem rate_value : contributionRateBp = 1130 := rfl

/-- Art. 1: the contribution of a basic salary, in basis-point arithmetic. -/
def contributionOn (salaryCents : Nat) : Nat := salaryCents * contributionRateBp / 10000

/-- Art. 1: a basic salary of EUR 100 000 contributes EUR 11 300. -/
theorem contribution_example : contributionOn 10000000 = 1130000 := by decide

/-- Art. 1: the contribution is monotone in the salary. -/
theorem contribution_mono (a b : Nat) (h : a ≤ b) :
    contributionOn a ≤ contributionOn b := by
  unfold contributionOn
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 1: the effect date is 1 July 2009. -/
def effectDate : Date := ⟨2009, 7, 1⟩

/-- Art. 1: the rate in force at a date, if any. -/
def rateAt (d : Date) : Option Nat :=
  if effectDate.toDays ≤ d.toDays then some contributionRateBp else none

/-- Art. 1: the rate holds on the effect date itself. -/
theorem rate_on_effect_date : rateAt ⟨2009, 7, 1⟩ = some 1130 := by decide

/-- Art. 1: the day before the effect date, the adjusted rate does not yet hold. -/
theorem rate_before_effect : rateAt ⟨2009, 6, 30⟩ = none := by decide

/-! ## Entry into force and retroactivity (Art. 2) -/

/-- Art. 2: publication in the Official Journal on 29 December 2009. -/
def published : Date := ⟨2009, 12, 29⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 30 December 2009. -/
theorem entry_eq : entryDate = ⟨2009, 12, 30⟩ := by decide

/-- Arts. 1 and 2: the adjustment is retroactive: its effect date precedes entry into
    force by 182 days. -/
theorem retroactive_span : entryDate.toDays = effectDate.toDays + 182 := by decide

/-- Arts. 1 and 2: the effect precedes the publication, and both precede entry into
    force. -/
theorem dates_ordered :
    effectDate.toDays < published.toDays ∧ published.toDays < entryDate.toDays := by
  decide

/-- Arts. 1 and 2: the rate already holds at entry into force. -/
theorem rate_at_entry : rateAt entryDate = some 1130 := by decide

end EuLaw.Institutions.PensionRate2009
