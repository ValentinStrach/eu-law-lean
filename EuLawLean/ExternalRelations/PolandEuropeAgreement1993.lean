import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 3492/93: procedures for applying the Europe Agreement with Poland

Source: Council Regulation (EC) No 3492/93 of 13 December 1993 on certain procedures for
applying the Europe Agreement establishing an association between the European Communities
and their Member States, of the one part, and the Republic of Poland, of the other part,
OJ L 319, 21.12.1993, p. 4, ELI <http://data.europa.eu/eli/reg/1993/3492/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/31993R3492>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 22 December 1993, the day after the OJ of 21 December 1993,
  and application from the entry into force of the Europe Agreement.

## Provisions modelled

* Art. 5: the safeguard cascade, five working days for the Commission to inform and ten for a
  referral to the Council, the two periods proved ordered, computed with `addWorkingDays` and
  bounded below.
* Art. 5: the Council's two months and the thirty-day consultations, as Regulation 1182/71
  periods bounded below.
* Art. 6(2): the Commission's five-working-day decision, proved the same period as the first
  step of Art. 5.
* Art. 11: entry into force one day after publication, proved on 22 December 1993, and
  application from the Europe Agreement's entry into force modelled as a separate date, proved
  not to apply between the two with a concrete Agreement date.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* Not modelled: the agricultural procedures, the Association Council referral, compatibility
  decisions, anti-dumping, and the committee and final provisions (as in the sibling act for
  Hungary, Regulation 3491/93).
-/

namespace EuLaw.ExternalRelations.PolandEuropeAgreement1993

open EuLaw.Time EuLaw.Institutions

/-! ## Art. 5: working-day steps and periods -/

/-- Five working days for the Commission to inform. -/
def informationWorkingDays : Nat := 5

/-- Ten working days for a referral to the Council. -/
def referralWorkingDays : Nat := 10

/-- The first step is shorter than the second. -/
theorem working_days_ordered : informationWorkingDays < referralWorkingDays := by decide

/-- The five-working-day deadline from a request date. -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays informationWorkingDays

/-- It is at least five calendar days after the request. -/
theorem five_days_le_informationDeadline (hol : List Date) (d : Date) :
    d.toDays + 5 ≤ informationDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 5

/-- The ten-working-day deadline from the notification. -/
def referralDeadline (hol : List Date) (notified : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol notified.toDays referralWorkingDays

/-- It is at least ten calendar days after the notification. -/
theorem ten_days_le_referralDeadline (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ referralDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 10

/-- The five days of Art. 6(2) are the same period as the first step of Art. 5. -/
theorem urgency_same_five : (5 : Nat) = informationWorkingDays := rfl

/-- The Council's two months. -/
def councilMonths : Nat := 2

/-- The end of the Council's period. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months councilMonths)

/-- It never falls before two months after the referral. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-- The thirty-day consultation period. -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- It never falls before thirty days. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-! ## Art. 11: entry into force and application -/

/-- OJ L 319 of 21 December 1993. -/
def publication : Date := ⟨1993, 12, 21⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 22 December 1993. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1993, 12, 22⟩ := by decide

/-- Art. 11: application from the Europe Agreement's entry into force. -/
def applies (agreementEntry : Date) (d : Date) : Bool :=
  decide (agreementEntry ≤ d)

/-- With the Agreement entering into force on 1 February 1994, the Regulation does not apply on
    its own entry into force day. -/
theorem not_applying_at_entry : applies ⟨1994, 2, 1⟩ ⟨1993, 12, 22⟩ = false := by decide

/-- It applies from the Agreement's entry into force on. -/
theorem applying_from_agreement : applies ⟨1994, 2, 1⟩ ⟨1994, 2, 1⟩ = true := by decide

end EuLaw.ExternalRelations.PolandEuropeAgreement1993
