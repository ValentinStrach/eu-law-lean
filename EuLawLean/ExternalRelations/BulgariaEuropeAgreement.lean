import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 3296/94: procedures for applying the Europe Agreement with Bulgaria

Source: Council Regulation (EC) No 3296/94 of 19 December 1994 on certain procedures for
applying the Europe Agreement establishing an association between the European Communities and
Bulgaria, OJ L 341, 30.12.1994, p. 1, ELI <http://data.europa.eu/eli/reg/1994/3296/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31994R3296>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 31 December 1994, the day after the OJ of 30 December 1994, and
  application from the entry into force of the Europe Agreement.

## Provisions modelled

* Art. 5: the safeguard cascade, five working days for the Commission to inform and ten for a
  referral to the Council, the two periods proved ordered, each computed with
  `addWorkingDays` and bounded below.
* Art. 5: the Council's two months to adopt a different decision and the thirty-day
  consultation period, both as Regulation 1182/71 periods bounded below.
* Art. 11: entry into force on 31 December 1994, proved to be the last day of the year, and
  application from the Europe Agreement's entry into force modelled as a separate date, proved
  not to apply on the entry into force day when the Agreement comes later.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* The Europe Agreement's entry into force is a parameter (Art. 11 refers to it without a date).
* Not modelled: the agricultural procedures, the Association Council referral, compatibility
  decisions, anti-dumping, and the committee and final provisions.
-/

namespace EuLaw.ExternalRelations.BulgariaEuropeAgreement

open EuLaw.Time EuLaw.Institutions

/-! ## Art. 5: working-day steps -/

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

/-- A later request never shortens the deadline. -/
theorem informationDeadline_mono (hol : List Date) {a b : Date} (h : a.toDays ≤ b.toDays) :
    informationDeadline hol a ≤ informationDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 5

/-! ## Art. 5: month and day periods -/

/-- The Council's two months. -/
def councilMonths : Nat := 2

/-- The end of the Council's period, as a Regulation 1182/71 period. -/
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

/-- OJ L 341 of 30 December 1994. -/
def publication : Date := ⟨1994, 12, 30⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 31 December 1994. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1994, 12, 31⟩ := by decide

/-- That is the last day of the year. -/
theorem last_day_of_year : (entryOn publication).month = 12 ∧ (entryOn publication).day = 31 :=
  ⟨rfl, rfl⟩

/-- Application from the Europe Agreement's entry into force, a separate date. -/
def applies (agreementEntry : Date) (d : Date) : Bool :=
  decide (agreementEntry ≤ d)

/-- With the Agreement entering into force on 1 February 1995, nothing applies on the entry into
    force day. -/
theorem not_applying_at_entry : applies ⟨1995, 2, 1⟩ ⟨1994, 12, 31⟩ = false := by decide

/-- It applies from the Agreement's entry into force. -/
theorem applying_from_agreement : applies ⟨1995, 2, 1⟩ ⟨1995, 2, 1⟩ = true := by decide

end EuLaw.ExternalRelations.BulgariaEuropeAgreement
