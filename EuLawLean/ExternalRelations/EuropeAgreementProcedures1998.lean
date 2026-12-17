import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 594/98: procedures for applying a Europe Agreement

Source: Council Regulation (EC) No 594/98 of 9 March 1998 on certain procedures for applying a
Europe Agreement establishing an association, OJ L 79, 17.3.1998, p. 1, ELI
<http://data.europa.eu/eli/reg/1998/594/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31998R0594>) on 17 December 2026, 12 articles.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 12: entry into force on 18 March 1998, the day after the OJ of 17 March 1998, and
  application from 1 February 1998 - before the entry into force, so the Regulation is
  retroactive by 45 days.

## Provisions modelled

* Art. 6: the safeguard cascade - five working days for the Commission to inform and ten for a referral
  to the Council, the two periods proved ordered, each computed with `addWorkingDays` and
  bounded below.
* Art. 6: the Council's two months to adopt a different decision, as a Regulation 1182/71 period
  bounded below.
* Art. 6: the thirty-day consultations within the Association Council, deemed completed thirty
  days after notification, as a Regulation 1182/71 period bounded below.
* Art. 12: entry into force the day after publication, proved on 18 March 1998, and the
  application date of 1 February 1998 proved earlier (retroactivity), with the 45-day gap
  computed.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* This act belongs to the Europe Agreement procedures family (see also Regulations 3491/93,
  3492/93 and 3296/94 for Hungary, Poland and Bulgaria); the remaining articles are not
  modelled.
-/

namespace EuLaw.ExternalRelations.EuropeAgreementProcedures1998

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

/-! ## Month and day periods -/

/-- The Council's two months. -/
def councilMonths : Nat := 2

/-- The end of the Council's period. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months councilMonths)

/-- It never falls before two months after the referral. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-- The thirty-day consultations. -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- They never end before thirty days. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-! ## Art. 12: entry into force and retroactive application -/

/-- OJ L 79 of 17 March 1998. -/
def publication : Date := ⟨1998, 3, 17⟩

/-- Entry into force the next day. -/
def entryDate : Date := ⟨1998, 3, 18⟩

/-- Application from 1 February 1998. -/
def applicationDate : Date := ⟨1998, 2, 1⟩

/-- Entry after publication. -/
theorem entry_after_publication : publication < entryDate := by decide

/-- The application date is BEFORE the entry into force: the Regulation is retroactive. -/
theorem retroactive : applicationDate < entryDate := by decide

/-- Forty-five days of retroactivity. -/
theorem gap_days : entryDate.toDays - applicationDate.toDays = 45 := by decide

end EuLaw.ExternalRelations.EuropeAgreementProcedures1998
