import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Council Regulation (EEC) No 154/74: protective measures under the Lebanon Agreement

Source: Council Regulation (EEC) No 154/74 of 17 December 1973 on the protective measures provided
in the Agreement between the European Economic Community and the Lebanese Republic, OJ L 18,
22.1.1974, p. 95, <https://eur-lex.europa.eu/eli/reg/1974/154/oj>, text of CELEX 31974R0154
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31974R0154>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): the Commission decides on protective measures within three working days of a
  Member State request, the measures immediately applicable.
* Art. 1(2): a Member State may refer the decision to the Council within ten working days.
* Art. 2(1): the Commission may authorise a Member State to take protective measures.
* Art. 2(2): in urgency a Member State may impose quantitative restrictions, the Commission
  deciding within five working days of the notification whether to retain, modify or abolish them.
* Art. 2(3): referral to the Council within ten working days, with a suspension that ends thirty
  days after the referral if the Council has not acted.
* Art. 3: consultations in an advisory committee.
* Art. 4 and Art. 5: Treaty protective clauses and agricultural market organisations unaffected.
* Art. 6: notification to the Joint Committee by the Commission.
* Art. 7: entry into force on the third day following publication, applying from the entry into
  force of the Agreement; Art. 2(2) and (3) apply only until 31 December 1974.

Assumptions and readings:
* Working days are counted with `addWorkingDays`, without holidays.
* The thirty-day suspension end is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.ExternalRelations.LebanonProtectiveMeasures1974

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1 and Art. 2: the decision deadlines -/

/-- Art. 1(1): the decision deadline on a request, three working days.
-/
def requestDecisionDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 3

/-- Art. 2(2): the decision deadline on a notified national measure, five working days.
-/
def urgencyDecisionDeadline (notified : Date) : Nat :=
  addWorkingDays [] notified.toDays 5

/-- Art. 1 and Art. 2: on the same date, the request decision is not later than the urgency one.
-/
theorem request_not_later (d : Date) :
    requestDecisionDeadline d ≤ urgencyDecisionDeadline d :=
  addWorkingDays_mono [] d.toDays (by decide)

/-- Art. 1(1): the request deadline is never before three working days.
-/
theorem request_not_before_three (d : Date) : d.toDays + 3 ≤ requestDecisionDeadline d :=
  le_addWorkingDays [] d.toDays 3

/-- Art. 2(2): the urgency deadline is never before five working days.
-/
theorem urgency_not_before_five (d : Date) : d.toDays + 5 ≤ urgencyDecisionDeadline d :=
  le_addWorkingDays [] d.toDays 5

/-! ## Art. 1 and Art. 2: referral and suspension -/

/-- Art. 1(2) and 2(3): the referral deadline, ten working days.
-/
def referralDeadline (notified : Date) : Nat :=
  addWorkingDays [] notified.toDays 10

/-- The referral window is longer than the urgency decision period.
-/
theorem referral_after_urgency (d : Date) :
    urgencyDecisionDeadline d ≤ referralDeadline d :=
  addWorkingDays_mono [] d.toDays (by decide)

/-- Art. 2(3): the suspension ends thirty days after the referral, as a Reg 1182/71 period.
-/
def suspensionEnd (referred : Date) : Nat :=
  periodEnd [] referred (.days 30)

/-- Art. 2(3): the suspension never ends before thirty days.
-/
theorem suspension_not_before_thirty (d : Date) : d.toDays + 30 ≤ suspensionEnd d :=
  days_le_periodEnd [] d 30

/-! ## Art. 7: entry into force and the 1974 sunset -/

/-- Publication date, from the OJ header ("22.1.1974"). -/
def publicationDate : Date := ⟨1974, 1, 22⟩

/-- Art. 7: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 7: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Art. 7: the sunset of Art. 2(2) and (3).
-/
def urgencySunset : Date := ⟨1974, 12, 31⟩

/-- Art. 7: the sunset comes after entry into force.
-/
theorem sunset_after_entry : entryDay < urgencySunset.toDays := by
  have h := entry_not_before_third_day
  decide

end EuLaw.ExternalRelations.LebanonProtectiveMeasures1974
