import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Council Regulation (EC) No 2248/2001: procedures for the Croatia agreements

Source: Council Regulation (EC) No 2248/2001 of 19 November 2001 on certain procedures for
applying the Stabilisation and Association Agreement between the European Communities and their
Member States, of the one part, and the Republic of Croatia, of the other part, and for
implementing the Interim Agreement between the European Community and the Republic of Croatia,
OJ L 304, 19.11.2001, p. 1, <https://eur-lex.europa.eu/eli/reg/2001/2248/oj>, consolidated
version 02001R2248-20030104, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02001R2248-20030104>) on 18 December 2026.

Checked figures and rules:
* Art. 1: subject matter, the procedures for the Interim Agreement and the SAA.
* Art. 2: baby-beef tariff quota, Art. 14(2) of the Interim Agreement and thereafter Art. 27(2)
  of the SAA.
* Art. 3: the committee of Art. 42 of Regulation 1254/1999, with a one-month opinion period.
* Art. 4: fishery products, Art. 15(1) of the Interim Agreement and thereafter Art. 28(1) of the
  SAA.
* Art. 5: the Customs Code Committee, with a three-month opinion period.
* Art. 6: prefential rates rounded down to the first decimal place, full exemption at 1 % or
  less (ad valorem) or EUR 1 or less (specific).
* Art. 7: technical adaptations.
* Art. 7a: general safeguard and shortage clauses, Arts. 25 and 26 of the Interim Agreement and
  thereafter Arts. 38 and 39 of the SAA; information within five working days, referral to the
  Council within 10 working days, the Council deciding within two months.
* Art. 7b, Art. 7c, Art. 7d, Art. 7e, Art. 7f and Art. 7g: anti-dumping and subsidies
  (Regulation 2026/97), competition, fraud and notification provisions (recorded).
* Art. 8: entry into force on the day of publication, applicable from the entry into force or
  provisional application of the Interim Agreement.

Assumptions and readings:
* The one-month and three-month opinion periods are Regulation 1182/71 periods.
* Percentages are in basis points, EUR amounts in cents.
* Working days are counted with `addWorkingDays`, without holidays.
-/

namespace EuLaw.ExternalRelations.CroatiaSaaProcedures2001

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 2 to Art. 4: the articles of the two agreements -/

/-- The two agreements.
-/
inductive AgreementKind where
  | interimAgreement
  | saa
  deriving DecidableEq, Repr

/-- Art. 2: the baby-beef article.
-/
def babyBeefArticle : AgreementKind → Nat
  | .interimAgreement => 14
  | .saa => 27

/-- Art. 4: the fishery article.
-/
def fisheryArticle : AgreementKind → Nat
  | .interimAgreement => 15
  | .saa => 28

/-- Art. 7a: the safeguard article.
-/
def safeguardArticle : AgreementKind → Nat
  | .interimAgreement => 25
  | .saa => 38

/-- Art. 7a: the shortage article.
-/
def shortageArticle : AgreementKind → Nat
  | .interimAgreement => 26
  | .saa => 39

/-- In each pair, the SAA article comes later than the Interim Agreement one.
-/
theorem saa_articles_later :
    babyBeefArticle .interimAgreement < babyBeefArticle .saa ∧
    fisheryArticle .interimAgreement < fisheryArticle .saa ∧
    safeguardArticle .interimAgreement < safeguardArticle .saa ∧
    shortageArticle .interimAgreement < shortageArticle .saa := by
  decide

/-- The four Interim Agreement articles are all different.
-/
theorem interim_articles_distinct :
    [babyBeefArticle .interimAgreement, fisheryArticle .interimAgreement,
     safeguardArticle .interimAgreement, shortageArticle .interimAgreement].eraseDups.length
      = 4 := by
  decide

/-! ## Art. 3 and Art. 5: the opinion periods -/

/-- Art. 3(2): the one-month opinion period of the beef committee.
-/
def beefOpinionMonths : Nat := 1

/-- Art. 5(2): the three-month opinion period of the Customs Code Committee.
-/
def customsOpinionMonths : Nat := 3

/-- The customs period is the longer one.
-/
theorem customs_period_longer : beefOpinionMonths < customsOpinionMonths := by decide

/-- A committee opinion period as a Reg 1182/71 period.
-/
def opinionDeadline (months : Nat) (consulted : Date) : Nat :=
  periodEnd [] consulted (.months months)

/-- An opinion period never ends before its month count.
-/
theorem opinion_not_before (months : Nat) (d : Date) :
    (d.addMonths months).toDays ≤ opinionDeadline months d := by
  have h := lastDay_le_periodEnd [] d (.months months)
  simpa [Period.lastDay, opinionDeadline] using h

/-! ## The assisting committees -/

/-- The three committees named in the Regulation.
-/
inductive AssistingCommittee where
  | beefCommittee
  | customsCodeCommittee
  | importAdvisoryCommittee
  deriving DecidableEq, Repr

/-- Art. 3, Art. 5 and Art. 7a: the three committees.
-/
def assistingCommittees : List AssistingCommittee :=
  [.beefCommittee, .customsCodeCommittee, .importAdvisoryCommittee]

theorem assistingCommittees_count : assistingCommittees.length = 3 := rfl

theorem assistingCommittees_distinct : assistingCommittees.eraseDups.length = 3 := by decide

/-! ## Art. 6: rounding and exemption -/

/-- Art. 6(1): rounding down to the first decimal place, from thousandths of a percent.
-/
def toTenths (thousandths : Nat) : Nat :=
  thousandths / 100

/-- Art. 6(1): rounding down never increases the rate.
-/
theorem rounding_never_increases (x : Nat) : toTenths x ≤ x :=
  Nat.div_le_self x 100

/-- Art. 6(2)(a): ad valorem full exemption at 1 % or less, in basis points.
-/
def fullExemptionAdValorem (bp : Nat) : Bool :=
  decide (bp ≤ 100)

theorem one_percent_exempt : fullExemptionAdValorem 100 = true := by decide

theorem above_one_percent_not_exempt : fullExemptionAdValorem 101 = false := by decide

/-- Art. 6(2)(b): specific full exemption at EUR 1 or less, in cents.
-/
def fullExemptionSpecific (cents : Nat) : Bool :=
  decide (cents ≤ 100)

theorem one_euro_exempt : fullExemptionSpecific 100 = true := by decide

theorem above_one_euro_not_exempt : fullExemptionSpecific 101 = false := by decide

/-! ## Art. 7a: the working-day deadlines -/

/-- Art. 7a(5) and (8): information within five working days of the request.
-/
def informDeadline (received : Date) : Nat :=
  addWorkingDays [] received.toDays 5

/-- Art. 7a(5): the deadline is never before five working days.
-/
theorem inform_not_before_five_days (d : Date) :
    d.toDays + 5 ≤ informDeadline d :=
  le_addWorkingDays [] d.toDays 5

/-- Art. 7a(7) and (8): referral to the Council within 10 working days of notification.
-/
def referralDeadline (notified : Date) : Nat :=
  addWorkingDays [] notified.toDays 10

/-- For the same date, the referral window is not shorter than the information deadline.
-/
theorem referral_not_shorter (d : Date) : informDeadline d ≤ referralDeadline d :=
  addWorkingDays_mono [] d.toDays (by decide)

/-- Art. 7a(7): the Council decides within two months, as a Reg 1182/71 period.
-/
def councilDecisionPeriod (referred : Date) : Nat :=
  periodEnd [] referred (.months 2)

/-- Art. 7a(7): the Council period never ends before two months.
-/
theorem council_not_before_two_months (d : Date) :
    (d.addMonths 2).toDays ≤ councilDecisionPeriod d := by
  have h := lastDay_le_periodEnd [] d (.months 2)
  simpa [Period.lastDay, councilDecisionPeriod] using h

end EuLaw.ExternalRelations.CroatiaSaaProcedures2001
