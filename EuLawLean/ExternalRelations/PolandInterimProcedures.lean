import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 518/92: procedures for applying the Interim Agreement with Poland

Source: Council Regulation (EEC) No 518/92 of 27 February 1992 on certain procedures for
applying the Interim Agreement on trade and trade-related matters between the European Economic
Community and the European Coal and Steel Community, of the one part, and the Republic of
Poland, of the other part, OJ L 56, 29.2.1992, p. 3, ELI
<http://data.europa.eu/eli/reg/1992/518/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R0518>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 1 March 1992, the day following the OJ of 29 February 1992, and
  application from 1 March 1992 or the Interim Agreement's entry into force, whichever is later.

## Provisions modelled

* Art. 5(1): five working days to inform, ten to refer to the Council, both as working-day
  deadlines computed with `addWorkingDays` and bounded below, the first proved shorter.
* Art. 5(7): ten working days after the consultations for the Commission's decision, proved the
  same period as the referral.
* Art. 5(8): the Council's two months to adopt a different decision, as a Regulation 1182/71
  period bounded below.
* Art. 5(4): the thirty-day consultation period, as a Regulation 1182/71 period bounded below.
* Art. 11: entry into force on 1 March 1992 (a Sunday), and the application date as the later
  of that date and the Agreement's entry into force, the `latest` function proved to return one
  of the two and proved never to precede 1 March 1992.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter).
* Not modelled: the agricultural procedures, anti-dumping, compatibility decisions, the
  exclusions, the notification duty and the Treaty safeguard reservation (as in the sibling act
  for Hungary, Regulation 519/92).
-/

namespace EuLaw.ExternalRelations.PolandInterimProcedures

open EuLaw.Time EuLaw.Institutions

/-! ## Art. 5(1), (7): working-day deadlines -/

/-- Art. 5(1): five working days for the Commission to inform. -/
def informationWorkingDays : Nat := 5

/-- Art. 5(1): ten working days for a referral to the Council. -/
def referralWorkingDays : Nat := 10

/-- The first period is shorter than the second. -/
theorem working_days_ordered : informationWorkingDays < referralWorkingDays := by decide

/-- The end of the five-working-day period, from the request. -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays informationWorkingDays

/-- Five working days are at least five calendar days. -/
theorem five_days_le_informationDeadline (hol : List Date) (d : Date) :
    d.toDays + 5 ≤ informationDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 5

/-- Art. 5(7): the Commission decides within ten working days of the end of the consultations. -/
def postConsultationWorkingDays : Nat := 10

/-- That is the same ten working days as the referral. -/
theorem same_ten : postConsultationWorkingDays = referralWorkingDays := rfl

/-- The decision deadline, from the consultations' end. -/
def decisionDeadline (hol : List Date) (consultationsEnd : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol consultationsEnd.toDays postConsultationWorkingDays

/-- Ten working days are at least ten calendar days. -/
theorem ten_days_le_decisionDeadline (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ decisionDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 10

/-! ## Art. 5(4), (8): month and day periods under Regulation 1182/71 -/

/-- Art. 5(4): the Joint Committee consultations are deemed completed after thirty days. -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- The consultation deadline never falls before thirty days. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-- Art. 5(8): the Council may adopt a different decision within two months. -/
def councilMonths : Nat := 2

/-- The end of that period, from the referral. -/
def councilDeadline (hol : List Date) (referral : Date) : Nat :=
  Reg1182_71.periodEnd hol referral (.months councilMonths)

/-- The Council deadline never falls before two months. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-! ## Art. 11: entry into force and application -/

/-- OJ L 56 of 29 February 1992. -/
def publication : Date := ⟨1992, 2, 29⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 1 March 1992 (a Sunday). -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 3, 1⟩ := by decide

/-- Art. 11: the earliest application date. -/
def earliestApplication : Date := ⟨1992, 3, 1⟩

/-- The later of two dates. -/
def latest (a b : Date) : Date :=
  if a ≤ b then b else a

/-- The application date is one of the two. -/
theorem application_is_one_of (agreementEntry : Date) :
    latest earliestApplication agreementEntry = earliestApplication ∨
      latest earliestApplication agreementEntry = agreementEntry := by
  unfold latest
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- It is never before 1 March 1992. -/
theorem not_before_march (agreementEntry : Date) :
    earliestApplication ≤ latest earliestApplication agreementEntry := by
  unfold latest
  split
  · assumption
  · exact Nat.le_refl _

end EuLaw.ExternalRelations.PolandInterimProcedures
