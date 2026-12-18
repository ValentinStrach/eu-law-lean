import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1219/2012: bilateral investment agreements of Member States

Source: Regulation (EU) No 1219/2012 of the European Parliament and of the Council of
12 December 2012 establishing transitional arrangements for bilateral investment agreements
between Member States and third countries, OJ L 351, 20.12.2012, p. 40,
<https://eur-lex.europa.eu/eli/reg/2012/1219/oj>, text of CELEX 32012R1219 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32012R1219>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: scope, investment protection provisions of bilateral investment agreements.
* Art. 2: notification by 8 February 2013 (or 30 days after accession) of agreements signed
  before 1 December 2009.
* Art. 3: maintenance in force until a Union agreement with the same third country enters into
  force.
* Art. 4: the list published every 12 months, the first time no later than three months after
  the notification deadline.
* Art. 5 and Art. 6: assessment and duty of cooperation; consultations of no more than 90 days,
  then 60 days for the Commission to indicate measures.
* Art. 7 to Art. 11: authorisation to amend or conclude an agreement, the notification at least
  five months before formal negotiations (Art. 8(3)), the four grounds of refusal (Art. 9(1)),
  the Commission participation in negotiations (Art. 10), and the Commission decision within
  90 days (Art. 11(5)).
* Art. 12: agreements signed between 1 December 2009 and 9 January 2013, notified by
  8 February 2013, with the Commission decision within 180 days (Art. 12(4)).
* Art. 13 to Art. 15: conduct, confidentiality (Art. 14), and the review report by 10 January
  2020.
* Art. 16: the Committee for Investment Agreements.
* Art. 17: entry into force on the twentieth day following publication.

Assumptions and readings:
* Day counts are calendar periods modelled with `periodEnd` where they are legal time limits.
* The 9 January 2013 date is both the end of the Art. 12 window and, as proved below, the date
  of entry into force.
-/

namespace EuLaw.Trade.BilateralInvestment2012

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 2 and Art. 12: the agreement windows -/

/-- Art. 2: the signing cut-off for agreements notified under Chapter II.
-/
def signingCutoff : Date := ⟨2009, 12, 1⟩

/-- Art. 12(1): the end of the second window.
-/
def secondWindowEnd : Date := ⟨2013, 1, 9⟩

/-- Art. 2: an agreement signed before the cut-off.
-/
def signedBeforeCutoff (signed : Date) : Bool :=
  decide (signed.toDays < signingCutoff.toDays)

theorem last_day_2009_november_covered : signedBeforeCutoff ⟨2009, 11, 30⟩ = true := by decide

theorem cutoff_day_not_covered : signedBeforeCutoff ⟨2009, 12, 1⟩ = false := by decide

/-- Art. 12(1): an agreement signed in the second window, from the cut-off included to
9 January 2013 excluded.
-/
def inSecondWindow (signed : Date) : Bool :=
  decide (signingCutoff.toDays ≤ signed.toDays ∧ signed.toDays < secondWindowEnd.toDays)

theorem first_day_of_window : inSecondWindow ⟨2009, 12, 1⟩ = true := by decide

theorem last_day_before_end : inSecondWindow ⟨2013, 1, 8⟩ = true := by decide

theorem end_day_excluded : inSecondWindow ⟨2013, 1, 9⟩ = false := by decide

theorem day_before_window : inSecondWindow ⟨2009, 11, 30⟩ = false := by decide

/-! ## Art. 2: the notification deadline -/

/-- Art. 2: the notification deadline.
-/
def notificationDeadline : Date := ⟨2013, 2, 8⟩

/-- Art. 2: the 30-day deadline after accession, as a Reg 1182/71 period.
-/
def accessionNotificationDeadline (accession : Date) : Nat :=
  periodEnd [] accession (.days 30)

/-- Art. 2: the 30-day period never ends before thirty days.
-/
theorem accession_not_before_thirty_days (d : Date) :
    d.toDays + 30 ≤ accessionNotificationDeadline d :=
  days_le_periodEnd [] d 30

/-! ## Art. 4: the publication -/

/-- Art. 4(1): the list is published every 12 months.
-/
def listPeriodMonths : Nat := 12

/-- Art. 4(2): the first publication is due three months after the notification deadline.
-/
def firstPublicationDeadline : Date := notificationDeadline.addMonths 3

/-- Art. 4(2): the first publication is on 8 May 2013.
-/
theorem first_publication_date : firstPublicationDeadline.toDays = (⟨2013, 5, 8⟩ : Date).toDays := by
  decide

/-- Art. 4: three months is less than the annual period.
-/
theorem publication_soon : 3 < listPeriodMonths := by decide

/-! ## Art. 6, Art. 11 and Art. 12: the decision periods -/

/-- Art. 6(2): the maximum length of consultations, in days.
-/
def consultationMaxDays : Nat := 90

/-- Art. 6(3): the period for the Commission to indicate measures, in days.
-/
def measuresIndicationDays : Nat := 60

/-- Art. 6: the indication period is shorter than the consultations.
-/
theorem indication_shorter : measuresIndicationDays < consultationMaxDays := by decide

/-- Art. 11(5): the Commission decides within 90 days.
-/
def authorisationDecisionDays : Nat := 90

/-- Art. 12(4): the Commission decides within 180 days.
-/
def signedAgreementDecisionDays : Nat := 180

/-- The Art. 12 decision period is twice the Art. 11 one.
-/
theorem later_window_longer : authorisationDecisionDays < signedAgreementDecisionDays := by
  decide

/-- The Art. 11 decision period equals the maximum consultation length.
-/
theorem decision_equals_consultation : authorisationDecisionDays = consultationMaxDays := rfl

/-! ## Art. 8: the lead time -/

/-- Art. 8(3): the notification is transmitted at least five months before the negotiations.
-/
def minimumLeadMonths : Nat := 5

/-- Art. 8(3): the lead is less than a year.
-/
theorem lead_under_a_year : minimumLeadMonths < 12 := by decide

/-! ## Art. 9: the grounds of refusal -/

/-- Art. 9(1): the four grounds of refusal.
-/
inductive RefusalGround where
  | conflictWithUnionLaw
  | superfluous
  | inconsistentWithExternalAction
  | obstacleToUnionAgreements
  deriving DecidableEq, Repr

/-- Art. 9(1)(a) to (d): the four grounds.
-/
def refusalGrounds : List RefusalGround :=
  [.conflictWithUnionLaw, .superfluous, .inconsistentWithExternalAction,
   .obstacleToUnionAgreements]

theorem refusalGrounds_count : refusalGrounds.length = 4 := rfl

theorem refusalGrounds_distinct : refusalGrounds.eraseDups.length = 4 := by decide

/-! ## Art. 15 and Art. 17: the review and entry into force -/

/-- Art. 15(1): the review report date.
-/
def reviewReportDate : Date := ⟨2020, 1, 10⟩

/-- Publication date, from the OJ header ("20.12.2012"). -/
def publicationDate : Date := ⟨2012, 12, 20⟩

/-- Art. 17: entry into force on the twentieth day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 17: entry into force is 20 days after publication.
-/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 12 and Art. 17: entry into force is exactly 9 January 2013, the end of the second
window.
-/
theorem entry_is_window_end : entryDate.toDays = secondWindowEnd.toDays := by
  decide

/-- Art. 17 and Art. 15: entry into force precedes the review report of 2020.
-/
theorem entry_before_review : entryDate.toDays < reviewReportDate.toDays := by
  decide

end EuLaw.Trade.BilateralInvestment2012
