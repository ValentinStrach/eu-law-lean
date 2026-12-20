import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Commission Regulation (EC) No 2375/2002: tariff quota for common wheat

Source: Commission Regulation (EC) No 2375/2002 of 27 December 2002 opening and providing for
the administration of Community tariff quotas for common wheat of a quality other than high
quality from third countries and derogating from Council Regulation (EEC) No 1766/92, OJ L 358,
31.12.2002, p. 88, <https://eur-lex.europa.eu/eli/reg/2002/2375/oj>, consolidated version
02002R2375-20080101, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02002R2375-20080101>) on 18 December 2026.

Checked figures and rules:
* Art. 1: the import duty for common wheat of CN code 1001 90 99 of a quality other than high
  quality is fixed in the framework of the quota; imports above the quantities of Art. 3 fall
  back on Art. 10(1) of Regulation 1766/92.
* Art. 2: a tariff quota of 2 989 240 tonnes opened on 1 January each year, with a duty of
  EUR 12 per tonne; Regulations 1291/2000, 1342/2003 and 1301/2006 apply.
* Art. 3: three subquotas, 572 000 tonnes for the United States (09.4123), 38 853 for Canada
  (09.4124) and 2 378 387 for other third countries (09.4125); subquota III divided into four
  quarters of 594 597 tonnes (three) and 594 596 tonnes (one), and unused quantities of
  subquotas I and II may be transferred with the third country's agreement.
* Art. 5: one licence application per serial number and per week, lodged by Friday at 13.00;
  the authorities notify the Commission by Monday at 18.00; licences issued on the fourth
  working day following that notification.
* Art. 6: the period of validity is calculated from the actual day of issue.
* Art. 9: one country of origin per application and licence, the licence valid only for that
  origin.
* Art. 10: the security is EUR 30 per tonne.
* Art. 11: a certificate of origin is required for release into free circulation.
* Art. 12: entry into force on the third day following publication, applying from 1 January
  2003.

Assumptions and readings:
* Tonnes are natural numbers; EUR amounts are kept in cents (EUR 12 is 1200, EUR 30 is 3000).
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period: the OJ of
  31 December 2002 being a Tuesday, it ends on Friday 3 January 2003.
* Not modelled: the licence administration details, the reduction coefficients, the
  Regulation 1249/96 quality definition and the Annexes.
-/

namespace EuLaw.Agriculture.WheatQuota2002

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1: within and above the quota -/

/-- Art. 1: an imported quantity is within the quota when it does not exceed it.
-/
def withinQuota (imported quota : Nat) : Bool :=
  decide (imported ≤ quota)

theorem at_quota_within : withinQuota 100 100 = true := by decide

theorem above_quota_outside : withinQuota 101 100 = false := by decide

/-! ## Art. 2 and Art. 3: the quota and the subquotas -/

/-- Art. 2(1): the total tariff quota, in tonnes. -/
def totalQuotaTonnes : Nat := 2989240

/-- Art. 3(1): subquota I for the United States, in tonnes. -/
def usSubquotaTonnes : Nat := 572000

/-- Art. 3(1): subquota II for Canada, in tonnes. -/
def canadaSubquotaTonnes : Nat := 38853

/-- Art. 3(1): subquota III for other third countries, in tonnes. -/
def otherSubquotaTonnes : Nat := 2378387

/-- Art. 3(1): the three subquotas exactly make the total quota. -/
theorem subquotas_sum :
    usSubquotaTonnes + canadaSubquotaTonnes + otherSubquotaTonnes = totalQuotaTonnes := by
  decide

/-- Art. 3(1): subquota III is the largest.
-/
theorem other_subquota_largest :
    usSubquotaTonnes < otherSubquotaTonnes ∧ canadaSubquotaTonnes < otherSubquotaTonnes := by
  decide

/-- Art. 3(1): the three serial numbers. -/
def subquotaSerialNumbers : List String := ["09.4123", "09.4124", "09.4125"]

theorem serials_count : subquotaSerialNumbers.length = 3 := rfl

theorem serials_distinct : subquotaSerialNumbers.eraseDups.length = 3 := by decide

/-- Art. 3(3): the four quarterly quantities of subquota III.
-/
def quarterlyQuantities : List Nat := [594597, 594597, 594597, 594596]

/-- Art. 3(3): the four quarters exactly make subquota III.
-/
theorem quarterly_sum : quarterlyQuantities.sum = otherSubquotaTonnes := by decide

theorem quarterly_count : quarterlyQuantities.length = 4 := rfl

/-- Art. 3(3): the last quarter is the smallest by one tonne.
-/
theorem last_quarter_smallest :
    quarterlyQuantities.all (fun q => decide (594596 ≤ q)) = true := by decide

/-- Art. 2(2): the duty within the quota, in cents per tonne.
-/
def dutyCentsPerTonne : Nat := 1200

/-- Art. 10: the security, in cents per tonne.
-/
def securityCentsPerTonne : Nat := 3000

/-- Art. 2(2) and Art. 10: the security exceeds the duty.
-/
theorem security_above_duty : dutyCentsPerTonne < securityCentsPerTonne := by decide

/-- Art. 2(3): the Regulations applying in addition.
-/
def applicableRegulations : List String := ["1291/2000", "1342/2003", "1301/2006"]

theorem applicableRegulations_count : applicableRegulations.length = 3 := rfl

/-! ## Art. 5: applications and issue -/

/-- Art. 5(1): at most one application per serial number and week.
-/
def maxApplicationsPerSerialWeek : Nat := 1

/-- Art. 5(1): admissibility. -/
def admissible (applications : Nat) : Bool :=
  decide (applications ≤ maxApplicationsPerSerialWeek)

theorem one_application_admissible : admissible 1 = true := by decide

theorem two_applications_inadmissible : admissible 2 = false := by decide

/-- Art. 5(1): applications are lodged by Friday 13.00; 3 January 2003 was a Friday.
-/
theorem lodgement_day_is_friday : (⟨2003, 1, 3⟩ : Date).weekday = .friday := by decide

/-- Art. 5(3) and (4): the notification is due on Monday; 6 January 2003 was a Monday.
-/
theorem notification_day_is_monday : (⟨2003, 1, 6⟩ : Date).weekday = .monday := by decide

/-- Art. 5(4): licences are issued on the fourth working day following the notification
deadline.
-/
def licenceIssueDay (notificationDeadline : Date) : Nat :=
  addWorkingDays [] notificationDeadline.toDays 4

/-- Art. 5(4): the issue day is never before four working days.
-/
theorem issue_not_before_four_working_days (d : Date) :
    d.toDays + 4 ≤ licenceIssueDay d :=
  le_addWorkingDays [] d.toDays 4

/-! ## Art. 9: one country of origin -/

/-- Art. 9: an application and licence name one origin at most.
-/
def singleOrigin (origins : List String) : Bool :=
  decide (origins.length ≤ 1)

theorem one_origin_valid : singleOrigin ["CL"] = true := by decide

theorem two_origins_invalid : singleOrigin ["CL", "US"] = false := by decide

/-! ## Art. 12: entry into force and application -/

/-- Publication date, from the OJ reference ("31.12.2002"). -/
def publicationDate : Date := ⟨2002, 12, 31⟩

/-- Art. 12: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 12: the period never ends before the third day.
-/
theorem entry_not_before_third_day :
    publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Art. 12: application from 1 January 2003.
-/
def applicationDate : Date := ⟨2003, 1, 1⟩

/-- Art. 12: the application date precedes entry into force, so application is retroactive.
-/
theorem application_retroactive :
    applicationDate.toDays < entryDay := by
  decide

end EuLaw.Agriculture.WheatQuota2002
