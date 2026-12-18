import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 595/98: procedures for the Estonia Europe Agreement

Source: Council Regulation (EC) No 595/98 of 9 March 1998 on certain procedures for applying the
Europe Agreement establishing an association between the European Communities and their Member
States, of the one part, and the Republic of Estonia, of the other part, OJ L 79, 17.3.1998,
p. 5, <https://eur-lex.europa.eu/eli/reg/1998/595/oj>, text of CELEX 31998R0595 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/31998R0595>) on 18 December 2026. The act
was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1 and Art. 2: tariff quotas and ceilings of Annex V, with the committee procedure and a
  deferral of the Commission's measures of not more than three months where they differ from
  the committee's opinion (Art. 2(2)).
* Art. 3 to Art. 5: protective measures, competition under Art. 63 (Art. 4), and anti-dumping under
  Regulation 384/96 with Art. 32(2) and (3)(b) or (d) of the Agreement.
* Art. 6: safeguard measures under Arts. 29 and 30; information within five working days, a
  referral to the Council within 10 working days, consultations within the Association Council
  deemed completed 30 days after notification, and a Council decision within 20 working days of
  the consultations (Art. 6(1)) or two months (Art. 6(8)).
* Art. 7: exceptional circumstances, the Commission deciding within five working days of a
  request.
* Art. 8 and Art. 9: textiles under Protocol 1 and agricultural products dealt with elsewhere.
* Art. 10: notification to the Association Council by the Commission.
* Art. 11: the Treaty safeguard measures remain applicable.
* Art. 12: entry into force on the day following publication, applying from 1 February 1998.

Assumptions and readings:
- Working days are counted with `addWorkingDays`, without holidays.
- The Agreement was signed in Brussels on 12 June 1995; the trade and trade-related provisions
  had applied since 1 January 1995 under the 1994 free-trade agreement signed on 19 December
  1994.
-/

namespace EuLaw.ExternalRelations.EstoniaEuropeAgreement1998

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
  EuLaw.Institutions.OfficialJournal

/-!
## Art. 6 and Art. 7: the working-day deadlines
-/

/-- Art. 6(1) and (3): the five-working-day information deadline.
-/
def informDeadline (received : Date) : Nat :=
  addWorkingDays [] received.toDays 5

/-- Art. 6(1) and (6): the ten-working-day referral deadline.
-/
def referralDeadline (notified : Date) : Nat :=
  addWorkingDays [] notified.toDays 10

/-- The referral window is not shorter than the information deadline.
-/
theorem referral_not_shorter (d : Date) : informDeadline d ≤ referralDeadline d :=
  addWorkingDays_mono [] d.toDays (by decide)

/-- Art. 6(4): consultations deemed completed thirty days after notification.
-/
def consultationEnd (notified : Date) : Nat :=
  periodEnd [] notified (.days 30)

/-- Art. 6(1): the Council may decide twenty working days after the consultations. -/
def councilWorkingDayDecision (finishDay : Nat) : Nat :=
  addWorkingDays [] finishDay 20

/-- Art. 6(1): the Council decision comes at least fifty days after the notification (30 days
of consultations plus at least 20 days).
-/
theorem council_decision_at_least_fifty (notified : Date) :
    notified.toDays + 50 ≤ councilWorkingDayDecision (consultationEnd notified) := by
  unfold councilWorkingDayDecision consultationEnd
  have h1 := le_addWorkingDays [] (periodEnd [] notified (.days 30)) 20
  have h2 := days_le_periodEnd [] notified 30
  omega

/-- Art. 6(8): the Council alternative decision within two months, as a Reg 1182/71 period.
-/
def councilMonthDecision (referred : Date) : Nat :=
  periodEnd [] referred (.months 2)

/-- Art. 6(8): the two-month period never ends before two months.
-/
theorem council_not_before_two_months (d : Date) :
    (d.addMonths 2).toDays ≤ councilMonthDecision d := by
  have h := lastDay_le_periodEnd [] d (.months 2)
  simpa [Period.lastDay, councilMonthDecision] using h

/-!
## Art. 2: the deferral
-/

/-- Art. 2(2): the maximum deferral, in months.
-/
def deferralMonths : Nat := 3

/-- Art. 2(2): the deferral period as a Reg 1182/71 period.
-/
def deferralEnd (communicated : Date) : Nat :=
  periodEnd [] communicated (.months deferralMonths)

/-- Art. 2(2): the deferral never ends before three months.
-/
theorem deferral_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ deferralEnd d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, deferralMonths, deferralEnd] using h

/-!
## Art. 12: entry into force and application
-/

/-- Publication date, from the OJ reference ("17/03/1998").
-/
def publicationDate : Date := ⟨1998, 3, 17⟩

/-- Art. 12: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 12: application from 1 February 1998.
-/
def applicationDate : Date := ⟨1998, 2, 1⟩

/-- Art. 12: the application date precedes publication, so application is retroactive.
-/
theorem retroactive : applicationDate.toDays < publicationDate.toDays := by
  decide

/-!
## The two earlier trade dates
-/

/-- The 1994 free-trade agreement date, from the recital ("19 December 1994").
-/
def freeTradeAgreementDate : Date := ⟨1994, 12, 19⟩

/-- The Europe Agreement signing date, from the recital ("12 June 1995").
-/
def europeAgreementDate : Date := ⟨1995, 6, 12⟩

/-- The trade provisions applied from 1 January 1995, before the Europe Agreement was signed.
-/
theorem trade_applied_before_signature :
    (⟨1995, 1, 1⟩ : Date).toDays < europeAgreementDate.toDays := by
  decide

/-- The free-trade agreement precedes the Europe Agreement.
-/
theorem free_trade_before_europe :
    freeTradeAgreementDate.toDays < europeAgreementDate.toDays := by
  decide

end EuLaw.ExternalRelations.EstoniaEuropeAgreement1998
