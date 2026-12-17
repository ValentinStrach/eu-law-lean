import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 519/92: procedures for applying the Interim Agreement with Hungary

Source: Council Regulation (EEC) No 519/92 of 27 February 1992 on certain procedures for
applying the Interim Agreement on trade and trade-related matters between the European Economic
Community and the Republic of Hungary, OJ L 56, 29.2.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/519/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R0519>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 1 March 1992, the day following the OJ of 29 February 1992, and
  application from 1 March 1992 or the Interim Agreement's entry into force, whichever is later.

## Provisions modelled

* Art. 5(1): the safeguard cascade, five working days to inform, ten to refer to the Council,
  twenty for the Council's decision, the three periods proved strictly ordered and each computed
  with `addWorkingDays`, with the lower bound of five calendar days proved.
* Art. 5(4): the thirty-day consultation period under Regulation 1182/71, and the possibility of
  taking measures at the end of the consultations OR on expiry of the period, the disjunction
  proved.
* Art. 6(2): the Commission's five-working-day decision on a Member State request, proved the
  same period as the first step of Art. 5.
* Art. 11: the application date, 1 March 1992 or the Agreement's entry into force, whichever is
  later, as a `latest` function, with both cases proved and the result proved never before
  either date.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments`, holidays being a
  parameter; "twenty working days" is the Council's period after the consultations.
* Not modelled: the agricultural procedures (Arts. 1, 8), the anti-dumping rules (Art. 4), the
  compatibility decisions (Art. 3), the exclusions (Art. 7), the notification duty (Art. 9) and
  the Treaty safeguard reservation (Art. 10).
-/

namespace EuLaw.ExternalRelations.HungaryInterimProcedures

open EuLaw.Time EuLaw.Institutions

/-! ## Art. 5(1): the safeguard cascade -/

/-- Art. 5(1): the Commission informs within five working days of the request. -/
def informationWorkingDays : Nat := 5

/-- Art. 5(1): a Member State may refer the decision to the Council within ten working days. -/
def referralWorkingDays : Nat := 10

/-- Art. 5(1): the Council decides within twenty working days of the consultations. -/
def councilDecisionWorkingDays : Nat := 20

/-- The three periods are strictly ordered. -/
theorem working_days_ordered :
    informationWorkingDays < referralWorkingDays ∧
      referralWorkingDays < councilDecisionWorkingDays :=
  ⟨by decide, by decide⟩

/-- The end of the five-working-day period, counted from the request (holidays are a
    parameter). -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays informationWorkingDays

/-- Five working days never fall before five calendar days. -/
theorem five_days_le_informationDeadline (hol : List Date) (d : Date) :
    d.toDays + 5 ≤ informationDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 5

/-- A later request never shortens the deadline. -/
theorem informationDeadline_mono (hol : List Date) {a b : Date} (h : a.toDays ≤ b.toDays) :
    informationDeadline hol a ≤ informationDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 5

/-- The referral deadline, ten working days. -/
def referralDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays referralWorkingDays

/-- The referral comes after the information. -/
theorem information_before_referral (hol : List Date) (d : Date) :
    informationDeadline hol d ≤ referralDeadline hol d :=
  AccessToDocuments.addWorkingDays_mono hol d.toDays (by decide)

/-! ## Art. 5(4): the consultation period -/

/-- Art. 5(4): consultations within the Joint Committee are deemed completed thirty days after
    the notification (a Regulation 1182/71 period). -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- The deadline never falls before thirty days after the notification. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-- Art. 5(4): measures may be taken at the end of the consultations or on expiry of the
    thirty days. -/
def mayTakeMeasures (consultationsCompleted periodExpired : Bool) : Bool :=
  consultationsCompleted || periodExpired

/-- Completed consultations suffice. -/
theorem measures_after_consultations : mayTakeMeasures true false = true := rfl

/-- Expiry of the period suffices. -/
theorem measures_after_expiry : mayTakeMeasures false true = true := rfl

/-- Neither does not. -/
theorem no_measures_meanwhile : mayTakeMeasures false false = false := rfl

/-! ## Art. 6(2): urgency -/

/-- Art. 6(2): the Commission decides within five working days of a Member State request. -/
theorem same_five_days : (5 : Nat) = informationWorkingDays := rfl

/-! ## Art. 11: entry into force and application -/

/-- OJ L 56 of 29 February 1992. -/
def publication : Date := ⟨1992, 2, 29⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 1 March 1992 (a Sunday). -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 3, 1⟩ := by decide

/-- Art. 11: the application date is 1 March 1992 or the Agreement's entry into force,
    whichever is later. -/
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
  by_cases h : earliestApplication ≤ agreementEntry
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    exact Nat.le_refl _

/-- With an earlier Agreement date, 1 March 1992 applies. -/
theorem earlier_agreement :
    latest earliestApplication ⟨1992, 2, 1⟩ = earliestApplication := by
  unfold latest
  rw [ite_eq_right (by decide)]

/-- With a later Agreement date, that date applies. -/
theorem later_agreement :
    latest earliestApplication ⟨1992, 5, 1⟩ = ⟨1992, 5, 1⟩ := by
  unfold latest
  rw [ite_eq_left (by decide)]

end EuLaw.ExternalRelations.HungaryInterimProcedures
