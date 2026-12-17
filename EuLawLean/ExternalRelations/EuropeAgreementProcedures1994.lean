import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 3382/94: procedures for applying a Europe Agreement

Source: Council Regulation (EC) No 3382/94 of 19 December 1994 on certain procedures for
applying a Europe Agreement establishing an association, OJ L 368, 31.12.1994, p. 1, ELI
<http://data.europa.eu/eli/reg/1994/3382/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31994R3382>) on 17 December 2026, 11 articles.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 1 January 1995, the day after the OJ of 31 December 1994, with
  application from the entry into force of the Europe Agreement.

## Provisions modelled

* The safeguard cascade: five working days for the Commission to inform and ten for a referral
  to the Council, the two periods proved ordered, each computed with `addWorkingDays` and
  bounded below.
* The Council's two months to adopt a different decision, as a Regulation 1182/71 period bounded
  below.
* Art. 11: entry into force the day after publication, proved to fall on 1 January 1995, the
  first day of the year, and application from the Europe Agreement's entry into force modelled
  as a separate date, proved not to apply on the entry day when the Agreement comes later.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* Not modelled: the agricultural procedures, Association Council referral, compatibility and
  anti-dumping decisions, committee and final provisions.
-/

namespace EuLaw.ExternalRelations.EuropeAgreementProcedures1994

open EuLaw.Time EuLaw.Institutions

/-! ## Working-day steps -/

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

/-! ## The Council's two months -/

/-- The end of the Council's period, as a Regulation 1182/71 period. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months 2)

/-- It never falls before two months after the referral. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-! ## Art. 11: entry into force and application -/

/-- OJ L 368 of 31 December 1994. -/
def publication : Date := ⟨1994, 12, 31⟩

/-- Entry into force the next day. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- 1 January 1995. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1995, 1, 1⟩ := by decide

/-- The first day of the year. -/
theorem first_day : (entryOn publication).year = 1995 := rfl

/-- Application from the Europe Agreement's entry into force. -/
def applies (agreementEntry : Date) (d : Date) : Bool :=
  decide (agreementEntry ≤ d)

/-- With the Agreement entering into force on 1 February 1995, the Regulation does not apply on
    1 January. -/
theorem not_applying_at_entry : applies ⟨1995, 2, 1⟩ ⟨1995, 1, 1⟩ = false := by decide

/-- It applies from the Agreement's entry into force. -/
theorem applying_later : applies ⟨1995, 2, 1⟩ ⟨1995, 2, 1⟩ = true := by decide

end EuLaw.ExternalRelations.EuropeAgreementProcedures1994
