import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Temporary COVID-19 transport certificate measures: Regulation (EU) 2021/267

Source: Regulation (EU) 2021/267 of the European Parliament and of the Council of 16 February
2021 laying down specific and temporary measures in view of the persistence of the COVID-19
crisis concerning the renewal or extension of certain certificates, licences and
authorisations, the postponement of certain periodic checks and periodic training, in the
areas of road, rail and inland waterway transport and maritime security, OJ L 60, 22.2.2021,
p. 1, CELEX 32021R0267, ELI <https://eur-lex.europa.eu/eli/reg/2021/267/oj>, retrieved from
CELLAR on 16 December 2026 (never consolidated; the CELEX text carries version 32021R0267).

Checked figures and rules:
* Art. 1: the temporary measures on renewal and extension of certificates, licences and
  authorisations and postponement of checks and training, extending periods of Regulation
  2020/698.
* Art. 2 (CPC of drivers): the time limits expiring between 1 September 2020 and 30 June
  2021 extended by 10 months; those already extended by Regulation 2020/698 extended by six
  months or until 1 July 2021, whichever is later; the same for the "95" code marking and the
  driver qualification cards; a reasoned request by a Member State to the Commission by
  31 May 2021 for a further extension of at most six months; a Member State may decide not to
  apply the extension, informing the Commission by 3 March 2021.
* Art. 3 (driving licences): the 10-month extension and the six-month or 1 July 2021 rule, the
  request by 31 May 2021 and the opt-out notification by 3 March 2021, with the same six-month
  cap.
* Arts. 4 to 18: the same structure for the other transport areas.
* Art. 19: entry into force on the day following publication (OJ of 22 February 2021, so
  23 February 2021), application from 6 March 2021, certain opt-out paragraphs applying from
  23 February 2021, without affecting the retroactive effects of Arts. 2 to 18.

Assumptions:
- The window and dates are calendar dates.
- The extensions are in months.
- Requests and opt-outs are Booleans.

Not modelled: the sector-specific conditions of each of Arts. 2 to 18.
-/

namespace EuLaw.Transport.CovidCertificateExtensions

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The window and the extensions -/

/-- The window of expiries concerned, from 1 September 2020. -/
def windowStart : Date := ⟨2020, 9, 1⟩

/-- To 30 June 2021. -/
def windowEnd : Date := ⟨2021, 6, 30⟩

/-- The window is ordered. -/
theorem window_ordered : windowStart.toDays < windowEnd.toDays := by decide

/-- Art. 2(1): the extension of ten months. -/
def extensionTenMonths : Nat := 10

/-- Art. 2(2): the extension of six months. -/
def extensionSixMonths : Nat := 6

/-- The ten-month extension is longer than the six-month one. -/
theorem ten_longer : extensionSixMonths < extensionTenMonths := by decide

/-- Art. 2(2): the six months, or 1 July 2021, whichever gives the later date. -/
def sixMonthsOrJuly (expiry : Date) : Nat :=
  max (expiry.addMonths extensionSixMonths).toDays (⟨2021, 7, 1⟩ : Date).toDays

/-- The 1 July 2021 floor is never exceeded downward. -/
theorem july_floor (expiry : Date) :
    (⟨2021, 7, 1⟩ : Date).toDays ≤ sixMonthsOrJuly expiry := Nat.le_max_right _ _

/-- For an expiry at the end of the window, the six-month date wins (30 December 2021). -/
theorem window_end_six_months :
    sixMonthsOrJuly ⟨2021, 6, 30⟩ = (⟨2021, 12, 30⟩ : Date).toDays := by decide

/-- Art. 2(8): the Commission's further extension is capped at six months. -/
def commissionMaxMonths : Nat := 6

/-- The cap equals the ordinary extension. -/
theorem cap_six : commissionMaxMonths = extensionSixMonths := rfl

/-! ## The deadlines -/

/-- Art. 2(7): a further extension is requested by 31 May 2021. -/
def requestDeadline : Date := ⟨2021, 5, 31⟩

/-- Art. 2(9): a Member State opting out informs the Commission by 3 March 2021. -/
def optOutDeadline : Date := ⟨2021, 3, 3⟩

/-- The opt-out notification precedes the request deadline. -/
theorem opt_out_first : optOutDeadline.toDays < requestDeadline.toDays := by decide

/-- A Member State may decide not to apply the extension. -/
def optOutAllowed (informedCommission : Bool) : Bool := informedCommission

/-- Opting out requires informing the Commission. -/
theorem opt_out_needs_information : optOutAllowed false = false := rfl

/-- An opt-out does not impede holders relying on another Member State's extension. -/
def crossBorderReliance (_optedOut : Bool) : Bool := true

/-! ## Art. 3: driving licences -/

/-- Art. 3(1): the driving licences expiring in the window are extended by ten months. -/
theorem licence_ten : extensionTenMonths = 10 := rfl

/-- Art. 3(2): the six-month or 1 July 2021 rule applies to licences already extended. -/
theorem licence_six : extensionSixMonths = 6 := rfl

/-! ## Art. 19: entry into force and application -/

/-- Publication in the Official Journal (OJ L 60, 22.2.2021, p. 1). -/
def published : Date := ⟨2021, 2, 22⟩

/-- Art. 19: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 19: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 19: entry into force on 23 February 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 2, 23⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 19: application from 6 March 2021. -/
def appliesFrom : Date := ⟨2021, 3, 6⟩

/-- Art. 19: the first opt-out paragraphs apply from 23 February 2021, the entry day. -/
theorem early_from_entry : (⟨2021, 2, 23⟩ : Date).toDays = inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 19: entry precedes application. -/
theorem entry_before_application : inForce.toDays < appliesFrom.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 19: the retroactive effects of Arts. 2 to 18 are not affected. -/
def retroactivePreserved (preserved : Bool) : Bool := preserved

end EuLaw.Transport.CovidCertificateExtensions
