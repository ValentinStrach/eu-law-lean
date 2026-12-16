import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# General meetings of SEs and SCEs in 2020: Regulation (EU) 2020/699

Source: Council Regulation (EU) 2020/699 of 25 May 2020 on temporary measures concerning the
general meetings of European companies (SEs) and of European Cooperative Societies (SCEs),
OJ L 165, 27.5.2020, p. 25, CELEX 32020R0699, ELI
<https://eur-lex.europa.eu/eli/reg/2020/699/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32020R0699).

Checked figures and rules:
* Art. 1: where a general meeting of an SE is to be held in 2020 under Art. 54(1) of
  Regulation 2157/2001, it may be held within 12 months of the end of the financial year,
  provided it is held by 31 December 2020.
* Art. 2: the same for an SCE under Art. 54(1) of Regulation 1435/2003.
* Art. 3: entry into force on the day following publication (OJ of 27 May 2020, so 28 May
  2020).

Assumptions:
- The deadlines are calendar dates.
- The financial year end is a parameter.

Not modelled: Regulations 2157/2001 and 1435/2003 themselves.
-/

namespace EuLaw.Company.SeSceMeetings

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: the meeting deadline -/

/-- The hard cap, 31 December 2020. -/
def cap : Date := ⟨2020, 12, 31⟩

/-- The twelve-month window after the financial year end. -/
def windowEnd (financialYearEnd : Date) : Date := financialYearEnd.addMonths 12

/-- The effective deadline: the earlier of the window end and the cap. -/
def deadline (financialYearEnd : Date) : Nat :=
  min (windowEnd financialYearEnd).toDays cap.toDays

/-- Art. 1: the SE meeting deadline is that of the Regulation. -/
def seDeadline (financialYearEnd : Date) : Nat := deadline financialYearEnd

/-- Art. 2: the SCE meeting deadline is the same rule. -/
def sceDeadline (financialYearEnd : Date) : Nat := deadline financialYearEnd

/-- Arts. 1 and 2: the SE and the SCE have the same rule. -/
theorem se_sce_same (d : Date) : seDeadline d = sceDeadline d := rfl

/-- For a financial year ending on 31 December 2019, the window ends exactly at the cap. -/
theorem year_2019_at_cap : (windowEnd ⟨2019, 12, 31⟩).toDays = cap.toDays := by decide

/-- So the deadline is the cap. -/
theorem deadline_2019 : deadline ⟨2019, 12, 31⟩ = cap.toDays := by decide

/-- For a financial year ending on 30 June 2020, the window ends after the cap. -/
theorem year_2020_window_later : cap.toDays < (windowEnd ⟨2020, 6, 30⟩).toDays := by decide

/-- So the cap is binding. -/
theorem deadline_2020 : deadline ⟨2020, 6, 30⟩ = cap.toDays := by decide

/-- In every case, the meeting is held by 31 December 2020 at the latest. -/
theorem never_after_cap (d : Date) : deadline d ≤ cap.toDays := Nat.min_le_right _ _

/-- A meeting held within the window is allowed when the window ends before the cap. -/
theorem allowed_within_window (d : Date) (meeting : Date)
    (h2 : meeting.toDays ≤ (windowEnd d).toDays)
    (h3 : (windowEnd d).toDays ≤ cap.toDays) : meeting.toDays ≤ deadline d :=
  Nat.le_min.mpr ⟨h2, Nat.le_trans h2 h3⟩

/-! ## Art. 3: entry into force -/

/-- Publication in the Official Journal (OJ L 165, 27.5.2020, p. 25). -/
def published : Date := ⟨2020, 5, 27⟩

/-- Entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- One day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Entry into force on 28 May 2020. -/
theorem inForce_day : inForce.toDays = (⟨2020, 5, 28⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- The entry precedes the cap. -/
theorem entry_before_cap : inForce.toDays < cap.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Company.SeSceMeetings
