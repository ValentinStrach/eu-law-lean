import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 3491/93: procedures for applying the Europe Agreement with Hungary

Source: Council Regulation (EC) No 3491/93 of 13 December 1993 on certain procedures for
applying the Europe Agreement establishing an association between the European Communities and
Hungary, OJ L 319, 21.12.1993, p. 1, ELI <http://data.europa.eu/eli/reg/1993/3491/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31993R3491>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 22 December 1993, the day after the OJ of 21 December 1993,
  and application from the entry into force of the Europe Agreement, a separate and later
  date.

## Provisions modelled

* Art. 5: the safeguard cascade, five working days for the Commission to inform, ten for a
  referral to the Council, the two periods proved ordered and each computed with
  `addWorkingDays` and bounded below.
* Art. 5: the Council's two months to adopt a different decision, as a Regulation 1182/71
  period bounded below.
* Art. 6(2): the Commission's five-working-day decision on a Member State request, proved the
  same period as the first step of Art. 5.
* Art. 11: entry into force one day after publication, proved on 22 December 1993, and the
  application from the Europe Agreement's entry into force modelled as a separate date, with a
  concrete Agreement date showing that the Regulation does not apply between its own entry into
  force and that date.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* The Europe Agreement's entry into force is a parameter (Art. 11 refers to it without a date).
* Not modelled: the agricultural procedures (Art. 1), the Association Council referral (Art. 2),
  the compatibility decisions (Art. 3), anti-dumping (Art. 4), and the remaining committee and
  final provisions.
-/

namespace EuLaw.ExternalRelations.HungaryEuropeAgreement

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

/-- The ten-working-day deadline from the notification. -/
def referralDeadline (hol : List Date) (notified : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol notified.toDays referralWorkingDays

/-- It is at least ten calendar days after the notification. -/
theorem ten_days_le_referralDeadline (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ referralDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 10

/-- The five days of Art. 6(2) are the same period as the first step of Art. 5. -/
theorem urgency_same_five : (5 : Nat) = informationWorkingDays := rfl

/-! ## Art. 5: the Council's two months -/

/-- The end of the Council's two-month period (a Regulation 1182/71 period, holidays are a
    parameter). -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months 2)

/-- The deadline never falls before two months after the referral. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-! ## Art. 11: entry into force and application -/

/-- OJ L 319 of 21 December 1993. -/
def publication : Date := ⟨1993, 12, 21⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 22 December 1993. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1993, 12, 22⟩ := by decide

/-- Art. 11: the Regulation applies from the Europe Agreement's entry into force, a separate
    date. -/
def applies (agreementEntry : Date) (d : Date) : Bool :=
  decide (agreementEntry ≤ d)

/-- With the Agreement entering into force on 1 February 1994, the Regulation does not apply on
    its own entry into force day. -/
theorem not_applying_at_entry : applies ⟨1994, 2, 1⟩ ⟨1993, 12, 22⟩ = false := by decide

/-- It applies from the Agreement's entry into force on. -/
theorem applying_from_agreement : applies ⟨1994, 2, 1⟩ ⟨1994, 2, 1⟩ = true := by decide

end EuLaw.ExternalRelations.HungaryEuropeAgreement
