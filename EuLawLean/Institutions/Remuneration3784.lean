import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Annual adjustment of remuneration and pensions: Council Regulation (EEC, Euratom,
ECSC) No 3784/87

Source: Council Regulation (EEC, Euratom, ECSC) No 3784/87 of 21 December 1987 adjusting
the remuneration and pensions of officials and other servants of the European Communities
and the weightings applied thereto, OJ L 307, 29.10.1987, p. 1, ELI
<http://data.europa.eu/eli/reg/1987/3784/oj>, original text (never consolidated),
retrieved from CELLAR. Sibling of Regulation 2151/87 on the weightings.

Checked figures and rules:
* Art. 1, with effect from 1 July 1986: the salary table, and four Annex VII amounts
  raised: Bfrs 4 800 to 4 814, 6 183 to 6 201, 11 045 to 11 076, 5 524 to 5 540.
* Art. 2: the salary table for other servants.
* Art. 3: the fixed allowances, Bfrs 2 890 (grades C4, C5) and 4 430 (grades C1 to C3).
* Art. 4: the pensions accrued by 1 July 1986 recalculated on the new table.
* Art. 5: the weightings, with effect from 1 May 1986, 16 May 1986 and 1 July 1986;
  Art. 5(4) the pension weightings per Art. 82(1) of the Staff Regulations.
* Art. 6: the Annex VII table.
* Art. 7: the shiftwork allowances of Regulation 300/76 fixed at Bfrs 8 375, 13 820 and
  18 844.
* Art. 8: the amounts of Regulation 260/68 weighted by 2,997047.
* Art. 9, with effect from 1 July 1987: the salary table, and the same four amounts
  raised again: 4 814 to 4 939, 6 201 to 6 362, 11 076 to 11 364, 5 540 to 5 684.
* Art. 10 to Art. 12: the other servants, the fixed allowances (2 965 and 4 545) and the
  pensions.
* Art. 13: the reference date of Art. 63 of the Staff Regulations moves to 1 July 1987.
* Art. 14: the weightings, 1 May 1987, 16 May 1987 and 1 July 1987, pensions per
  Art. 82(1).
* Art. 15: the Annex VII table.
* Art. 16: the shiftwork allowances fixed at Bfrs 8 593, 14 179 and 19 334.
* Art. 17: the amounts of Regulation 260/68 weighted by 3,074970.
* Art. 18 (the entry article, not in the CELLAR article list): entry into force on the
  day following publication (OJ of 29 October 1987, so 30 October 1987), while the
  measures apply from 1 May 1986, retroactively.

Assumptions: Bfrs amounts in whole francs, weightings in millionths. Not modelled: the
salary tables themselves, printed as images in the OJ.
-/

namespace EuLaw.Institutions.Remuneration3784

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Annex VII amounts (Arts. 1 and 9) -/

/-- The four amounts after the 1986 adjustment, in the text's order. -/
def annexAmounts1986 : List Nat := [4814, 6201, 11076, 5540]

/-- The four amounts after the 1987 adjustment. -/
def annexAmounts1987 : List Nat := [4939, 6362, 11364, 5684]

/-- Four amounts each year. -/
theorem amounts_counts : annexAmounts1986.length = 4 ∧ annexAmounts1987.length = 4 :=
  ⟨rfl, rfl⟩

/-- The 1987 amounts are all above the 1986 ones, pairwise. -/
theorem raised_1987 :
    (annexAmounts1986.zip annexAmounts1987).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- The first 1986 amount, 4 814, is the one that replaced 4 800. -/
theorem first_amount : annexAmounts1986[0]? = some 4814 := by decide

/-! ## Fixed allowances (Arts. 3 and 11) -/

/-- The 1986 fixed allowances: C4/C5 and C1/C3, in Bfrs. -/
def fixedAllowance1986 : Nat × Nat := (2890, 4430)

/-- The 1987 ones. -/
def fixedAllowance1987 : Nat × Nat := (2965, 4545)

/-- The lower grades get less than the higher ones, both years. -/
theorem lower_grades_less :
    fixedAllowance1986.1 < fixedAllowance1986.2 ∧ fixedAllowance1987.1 < fixedAllowance1987.2 :=
  ⟨by decide, by decide⟩

/-- Each allowance was raised in 1987. -/
theorem allowance_raised :
    fixedAllowance1986.1 < fixedAllowance1987.1 ∧ fixedAllowance1986.2 < fixedAllowance1987.2 :=
  ⟨by decide, by decide⟩

/-! ## Shiftwork allowances (Arts. 7 and 16) -/

/-- The 1986 shiftwork allowances. -/
def shift1986 : List Nat := [8375, 13820, 18844]

/-- The 1987 ones. -/
def shift1987 : List Nat := [8593, 14179, 19334]

/-- Three each year. -/
theorem shift_counts : shift1986.length = 3 ∧ shift1987.length = 3 := ⟨rfl, rfl⟩

/-- They are increasing within each year. -/
theorem shift_increasing :
    8375 < 13820 ∧ 13820 < 18844 ∧ 8593 < 14179 ∧ 14179 < 19334 := by decide

/-- Each 1987 allowance exceeds its 1986 counterpart. -/
theorem shift_raised :
    (shift1986.zip shift1987).all (fun p => decide (p.1 < p.2)) = true := by decide

/-! ## Weightings of the Regulation 260/68 amounts (Arts. 8 and 17) -/

/-- The weighting factors in millionths. -/
def weightingFactor1986 : Nat := 2997047

/-- The 1987 factor. -/
def weightingFactor1987 : Nat := 3074970

/-- The factor increased. -/
theorem factor_increased : weightingFactor1986 < weightingFactor1987 := by decide

/-- The factor applied to an amount. -/
def weighted (amount factorMillions : Nat) : Nat := amount * factorMillions / 1000000

/-- A 100-franc amount at the 1986 factor. -/
theorem weighted_1986 : weighted 100 weightingFactor1986 = 299 := by decide

/-- A 100-franc amount at the 1987 factor. -/
theorem weighted_1987 : weighted 100 weightingFactor1987 = 307 := by decide

/-! ## Dates (Arts. 5, 14 and 18) -/

/-- The three reference days of each yearly round: 1 May, 16 May and 1 July. -/
def roundDays (year : Nat) : List Date := [⟨year, 5, 1⟩, ⟨year, 5, 16⟩, ⟨year, 7, 1⟩]

/-- The 1986 round. -/
theorem round_1986 : roundDays 1986 = [⟨1986, 5, 1⟩, ⟨1986, 5, 16⟩, ⟨1986, 7, 1⟩] := rfl

/-- The 1987 round repeats the same three days. -/
theorem same_day_pattern : (roundDays 1986).map (·.day) = (roundDays 1987).map (·.day) := rfl

/-- Publication in the Official Journal on 29 October 1987. -/
def published : Date := ⟨1987, 10, 29⟩

/-- Entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Entered into force on 30 October 1987. -/
theorem entry_eq : entryDate = ⟨1987, 10, 30⟩ := by decide

/-- The earliest date of effect, 1 May 1986. -/
def earliestEffect : Date := ⟨1986, 5, 1⟩

/-- The measures are retroactive: the earliest effect precedes the publication by 546
    days. -/
theorem retroactive : published.toDays - earliestEffect.toDays = 546 := by decide

end EuLaw.Institutions.Remuneration3784
