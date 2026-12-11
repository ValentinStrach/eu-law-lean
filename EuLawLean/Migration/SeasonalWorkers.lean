import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2014/36/EU: seasonal workers

Directive 2014/36/EU of the European Parliament and of the Council of 26 February 2014 on the
conditions of entry and stay of third-country nationals for the purpose of employment as
seasonal workers, OJ L 94, 28.3.2014, p. 375, ELI <http://data.europa.eu/eli/dir/2014/36/oj>,
CELEX 32014L0036.

## Version used

The original text (32014L0036). The Directive has not been amended. No pending proposal is
modelled.

## Checked figures and rules

* Art. 2(1) and (3)(a) to (c): applicants residing outside the Member States; three excluded
  groups.
* Arts. 5 and 6: documents for stays of up to 90 days and above 90 days; Art. 6(7): travel
  document valid at least as long as the authorisation, with the national options of a margin
  of at most three months, issue within the last 10 years and two blank pages.
* Art. 7: volumes of admission.
* Art. 8: mandatory (Art. 8(1)), if-appropriate (Art. 8(2)) and optional (Art. 8(3), (4))
  grounds for rejection, including the abolition of a full-time position within the 12 months
  before the application (Art. 8(4)(b)).
* Art. 9: the same three tiers for withdrawal.
* Art. 12(1) and (2): the authorisations for short and long stays and the national choice of
  scheme.
* Art. 14: maximum stay of five to nine months in any 12-month period; employer hiring period
  not shorter than that maximum.
* Art. 15: one extension with the same employer and one with another employer, more if national
  law allows, never beyond the maximum (Art. 15(7)); optional refusals (Art. 15(6), (8)).
* Art. 16(1): facilitated re-entry after at least one admission within the previous five years
  with full compliance.
* Art. 17(2): compensation after a withdrawal under Art. 9(2) or 9(3)(b) to (d).
* Art. 18(1) to (3): decision within 90 days, suspended while information is awaited; stay
  during an extension procedure.
* Art. 19(2) and 20(2)(a): costs paid by the employer are not recoverable and rent is never
  deducted automatically.
* Art. 23(2): the three allowed restrictions of equal treatment.
* Arts. 26 to 29: statistics from reference year 2017 within six months, reports every three
  years from 30 September 2019, transposition by 30 September 2016, entry into force on the day
  following publication (29 March 2014).

## Assumptions

* Lengths of stay, of the maximum period and of extensions are in whole months; a single
  continuous stay is checked against `addMonths`.
* "Within the 12 months immediately preceding" (Art. 8(4)(b)) and "within the previous five
  years" (Art. 16(1)) are computed with `addMonths` from the earlier date.
* Qualitative conditions (adequate accommodation, sickness insurance, threats, employer
  defaults) are Boolean inputs.

Not modelled: definitions (Art. 3) beyond the 90-day split, more favourable provisions
(Art. 4), cooperation and information (Arts. 10, 11), competent authorities (Art. 13), the
level of fees (Art. 19(1)), placement (Art. 21), the content of the rights (Arts. 22, 23(1)),
monitoring and complaints (Arts. 24, 25), and the Visa Code rules for short-stay visas.
-/

namespace EuLaw.Migration.SeasonalWorkers

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 26 to 29) -/

/-- Publication in OJ L 94 of 28 March 2014. -/
def published : Date := ⟨2014, 3, 28⟩

/-- Art. 29: entry into force on the day following publication (29 March 2014). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 28(1): transposition by 30 September 2016. -/
def transpositionDeadline : Date := ⟨2016, 9, 30⟩

/-- Art. 26(2): the first reference year for statistics. -/
def firstReferenceYear : Nat := 2017

/-- Art. 26(2): statistics for reference year `y` are due within six months of its end. -/
def statisticsDue (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 27: Commission report by 30 September 2019, then every three years. -/
def reportDue (n : Nat) : Date := ⟨2019 + 3 * n, 9, 30⟩

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(3)(a) to (c): third-country nationals to whom the Directive does not apply. -/
inductive Exclusion where
  /-- Art. 2(3)(a): service providers and posted workers of undertakings in another Member
      State. -/
  | serviceProvider
  /-- Art. 2(3)(b): family members of Union citizens who exercised free movement. -/
  | unionCitizenFamily
  /-- Art. 2(3)(c): free movement rights equivalent to those of Union citizens. -/
  | equivalentFreeMovement
  deriving DecidableEq, Repr

/-- Art. 2(1): the Directive covers applicants residing outside the Member States; a seasonal
    worker already admitted may apply from inside for an extension (Art. 15). -/
def inScope (residesOutside extensionApplication : Bool) (exclusions : List Exclusion) : Bool :=
  (residesOutside || extensionApplication) && exclusions.isEmpty

/-- Arts. 5, 6 and 12: stays of up to 90 days follow Art. 5, longer stays Art. 6. -/
def isShortStay (days : Nat) : Bool := decide (days ≤ 90)

/-! ## National choices (Arts. 6(7), 8, 12, 14 and 15) -/

/-- Art. 12(1), second subparagraph: the authorisations a Member State uses for short stays. -/
inductive ShortScheme where
  /-- Points (a) and (c): a short-stay visa, or a work permit for visa-exempt nationals. -/
  | visa
  /-- Points (b) and (c): a short-stay visa and a work permit, or a work permit alone for
      visa-exempt nationals. -/
  | visaAndWorkPermit
  deriving DecidableEq, Repr

/-- Art. 12(2), second subparagraph: the single authorisation a Member State uses for long
    stays. -/
inductive LongScheme where
  /-- Point (a): a long-stay visa. -/
  | longStayVisa
  /-- Point (b): a seasonal worker permit. -/
  | permit
  /-- Point (c): a seasonal worker permit and a long-stay visa. -/
  | permitAndVisa
  deriving DecidableEq, Repr

/-- The authorisations of Art. 12. -/
inductive Authorisation where
  | shortStayVisa
  | shortStayVisaAndWorkPermit
  | workPermit
  | longStayVisa
  | seasonalWorkerPermit
  | permitAndLongStayVisa
  deriving DecidableEq, Repr

/-- The choices a Member State makes when transposing. -/
structure NationalLaw where
  /-- Art. 14(1): maximum period of stay in any 12-month period, in months. -/
  maxStayMonths : Nat
  /-- Art. 14(2): maximum hiring period of an employer in any 12-month period, if set. -/
  employerHiringMonths : Option Nat := none
  /-- Art. 12(1): the short-stay scheme. -/
  shortScheme : ShortScheme := .visa
  /-- Art. 12(2): the long-stay scheme. -/
  longScheme : LongScheme := .permit
  /-- Art. 15(2): more than one extension with the same employer is allowed. -/
  repeatSameEmployer : Bool := false
  /-- Art. 15(4): more than one extension with another employer is allowed. -/
  repeatOtherEmployer : Bool := false
  /-- Arts. 8(3) and 15(6): the Member State checks whether the vacancy can be filled
      otherwise. -/
  labourMarketTest : Bool := false
  /-- Art. 6(7)(a): required validity of the travel document beyond the stay, in months. -/
  travelDocMarginMonths : Nat := 0
  /-- Art. 6(7)(b): the travel document must have been issued within the last 10 years. -/
  travelDocIssuedWithin10Years : Bool := false
  /-- Art. 6(7)(c): the travel document must contain two blank pages. -/
  twoBlankPages : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 6(7) and 14: the national choices stay within the margins of the Directive. -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  decide (5 ≤ l.maxStayMonths) && decide (l.maxStayMonths ≤ 9) &&
  l.employerHiringMonths.all (l.maxStayMonths ≤ ·) && decide (l.travelDocMarginMonths ≤ 3)

/-- Art. 14(1): in a compliant Member State, the maximum stay is between five and nine
    months. -/
theorem maxStay_range (l : NationalLaw) (h : l.compliant = true) :
    5 ≤ l.maxStayMonths ∧ l.maxStayMonths ≤ 9 := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1, h.1.1.2⟩

/-- Art. 12(1): the authorisation issued for a short stay. -/
def shortAuthorisation (l : NationalLaw) (visaExempt : Bool) : Authorisation :=
  if visaExempt then .workPermit else
  match l.shortScheme with
  | .visa => .shortStayVisa
  | .visaAndWorkPermit => .shortStayVisaAndWorkPermit

/-- Art. 12(2): the authorisation issued for a long stay. -/
def longAuthorisation (l : NationalLaw) : Authorisation :=
  match l.longScheme with
  | .longStayVisa => .longStayVisa
  | .permit => .seasonalWorkerPermit
  | .permitAndVisa => .permitAndLongStayVisa

/-- Art. 12: the authorisation for a stay of `days` days. -/
def authorisation (l : NationalLaw) (days : Nat) (visaExempt : Bool) : Authorisation :=
  if isShortStay days then shortAuthorisation l visaExempt else longAuthorisation l

/-- Art. 12: a stay of more than 90 days never gets a short-stay visa. -/
theorem long_no_short_visa (l : NationalLaw) (d : Nat) (v : Bool) (h : 90 < d) :
    authorisation l d v ≠ .shortStayVisa := by
  have : isShortStay d = false := by simp only [isShortStay, decide_eq_false_iff_not]; omega
  unfold authorisation longAuthorisation
  rw [this]
  cases l.longScheme <;> simp

/-! ## Admission criteria (Arts. 5 and 6) -/

/-- The application file. -/
structure Application where
  /-- Length of the intended stay, in days. -/
  stayDays : Nat
  /-- Arts. 5(1)(a), 6(1)(a): a valid work contract or binding job offer with the required
      particulars. -/
  contract : Bool := true
  /-- Arts. 5(2), 6(2): the conditions comply with applicable law, collective agreements and
      practice. -/
  conditionsComply : Bool := true
  /-- Arts. 5(1)(b), 6(1)(b): sickness insurance. -/
  sicknessInsurance : Bool := true
  /-- Arts. 5(1)(c), 6(1)(c): adequate accommodation. -/
  accommodation : Bool := true
  /-- Arts. 5(3), 6(3): no recourse to social assistance (sufficient resources for long stays). -/
  resources : Bool := true
  /-- Arts. 5(4), 6(6): regulated profession conditions, where required. -/
  regulatedProfession : Bool := true
  /-- Art. 6(4): threat to public policy, public security or public health. -/
  threat : Bool := false
  /-- Arts. 5(5), 6(5): risk of illegal immigration or no intention to leave. -/
  overstayRisk : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(7): the travel document of an applicant for a long stay. -/
structure TravelDocument where
  /-- Date of issue. -/
  issued : Date
  /-- Expiry date. -/
  expires : Date
  /-- Number of blank pages. -/
  blankPages : Nat
  deriving DecidableEq, Repr

/-- Art. 6(7): the travel document covers the authorisation ending on `authEnd` and meets the
    national options for an application lodged on `applied`. -/
def travelDocumentOk (l : NationalLaw) (t : TravelDocument) (applied authEnd : Date) : Bool :=
  decide (authEnd.addMonths l.travelDocMarginMonths ≤ t.expires) &&
  (!l.travelDocIssuedWithin10Years || decide (applied ≤ t.issued.addMonths 120)) &&
  (!l.twoBlankPages || decide (2 ≤ t.blankPages))

/-- Art. 6(7): without national options, the document only has to cover the authorisation. -/
theorem travelDocument_minimal (l : NationalLaw) (t : TravelDocument) (a e : Date)
    (h0 : l.travelDocMarginMonths = 0) (h1 : l.travelDocIssuedWithin10Years = false)
    (h2 : l.twoBlankPages = false) :
    travelDocumentOk l t a e = decide (e.addMonths 0 ≤ t.expires) := by
  simp [travelDocumentOk, h0, h1, h2]

/-- Art. 5 (stays of up to 90 days) or Art. 6 (longer stays, with the travel document check
    given as `docOk`). -/
def criteriaMet (a : Application) (docOk : Bool := true) : Bool :=
  a.contract && a.conditionsComply && a.sicknessInsurance && a.accommodation && a.resources &&
  a.regulatedProfession && !a.overstayRisk &&
  (isShortStay a.stayDays || (!a.threat && docOk))

/-- Art. 6(4): a threat bars a long stay but is left to the Visa Code for a short one. -/
theorem threat_long_stay (a : Application) (h : 90 < a.stayDays) (ht : a.threat = true) :
    criteriaMet a = false := by
  have : isShortStay a.stayDays = false := by
    simp only [isShortStay, decide_eq_false_iff_not]; omega
  simp [criteriaMet, this, ht]

/-! ## Rejection (Arts. 7 and 8) -/

/-- The facts relevant to rejection, withdrawal and extension. -/
structure Facts where
  /-- Arts. 8(1)(b), 9(1)(a): documents fraudulently acquired, falsified or tampered with. -/
  fraud : Bool := false
  /-- Arts. 8(2)(a), 9(2)(a): employer sanctioned for undeclared work or illegal employment. -/
  employerSanctioned : Bool := false
  /-- Arts. 8(2)(b), 9(2)(b): employer wound up or without economic activity. -/
  insolvent : Bool := false
  /-- Arts. 8(2)(c), 9(2)(c): employer sanctioned under Art. 17. -/
  article17Sanction : Bool := false
  /-- Arts. 8(3), 15(6): the vacancy can be filled from the national, Union or resident
      workforce. -/
  vacancyFillable : Bool := false
  /-- Arts. 8(4)(a), 9(3)(b): employer's obligations on social security, tax, labour rights
      not met. -/
  employerDefault : Bool := false
  /-- Arts. 8(4)(b), 9(3)(d): date on which the employer abolished a full-time position to
      create the vacancy. -/
  positionAbolished : Option Date := none
  /-- Art. 8(4)(c): obligations from a previous admission not complied with. -/
  previousBreach : Bool := false
  /-- Art. 7: the national volume of admission is exhausted. -/
  volumeExhausted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(4)(b): the position was abolished within the 12 months immediately preceding the
    application. -/
def abolishedRecently (f : Facts) (applied : Date) : Bool :=
  f.positionAbolished.any fun d => decide (d ≤ applied) && decide (applied ≤ d.addMonths 12)

/-- Art. 8(1): the application must be rejected. -/
def mustReject (a : Application) (f : Facts) (docOk : Bool := true) : Bool :=
  !criteriaMet a docOk || f.fraud

/-- Art. 8(2): grounds on which the application is rejected "if appropriate". -/
def rejectIfAppropriate (f : Facts) : Bool :=
  f.employerSanctioned || f.insolvent || f.article17Sanction

/-- Arts. 7 and 8: the application may be rejected. -/
def mayReject (l : NationalLaw) (a : Application) (f : Facts) (applied : Date)
    (docOk : Bool := true) : Bool :=
  mustReject a f docOk || rejectIfAppropriate f || f.volumeExhausted ||
  (l.labourMarketTest && f.vacancyFillable) || f.employerDefault ||
  abolishedRecently f applied || f.previousBreach

/-- Art. 8: every mandatory ground may also be relied on. -/
theorem must_imp_may (l : NationalLaw) (a : Application) (f : Facts) (d : Date) (doc : Bool)
    (h : mustReject a f doc = true) : mayReject l a f d doc = true := by
  simp [mayReject, h]

/-- Art. 8(3): without a labour market test, a fillable vacancy is no ground for rejection. -/
theorem no_test_no_rejection (l : NationalLaw) (a : Application) (f : Facts) (d : Date)
    (doc : Bool) (hl : l.labourMarketTest = false) :
    mayReject l a { f with vacancyFillable := true } d doc = mayReject l a f d doc := by
  simp [mayReject, mustReject, rejectIfAppropriate, abolishedRecently, hl]

/-- Art. 12: an applicant who meets Art. 5 or 6 and no ground of Art. 8 is issued an
    authorisation unless an optional ground is used. -/
def entitled (l : NationalLaw) (a : Application) (f : Facts) (applied : Date)
    (docOk : Bool := true) : Bool :=
  !mayReject l a f applied docOk

/-! ## Withdrawal (Art. 9) -/

/-- Art. 9(1): withdrawal is mandatory for fraud or a stay for other purposes. -/
def mustWithdraw (f : Facts) (otherPurpose : Bool) : Bool := f.fraud || otherPurpose

/-- Arts. 9(2) to (4): the authorisation may be withdrawn. `breachOfContract` is Art.
    9(3)(c), `criteriaLost` Art. 9(3)(a), `protectionSought` Art. 9(4). -/
def mayWithdraw (f : Facts) (applied : Date)
    (otherPurpose criteriaLost breachOfContract protectionSought : Bool) : Bool :=
  mustWithdraw f otherPurpose || rejectIfAppropriate f || criteriaLost || f.employerDefault ||
  breachOfContract || abolishedRecently f applied || protectionSought

/-- Art. 17(2): withdrawal on an employer ground (Art. 9(2), 9(3)(b) to (d)) makes the employer
    liable to compensate the seasonal worker. -/
def compensationDue (f : Facts) (applied : Date) (breachOfContract : Bool) : Bool :=
  rejectIfAppropriate f || f.employerDefault || breachOfContract || abolishedRecently f applied

/-! ## Duration and extension (Arts. 14 and 15) -/

/-- Art. 14(1): months of stay within a 12-month period are allowed. -/
def stayAllowed (l : NationalLaw) (months : Nat) : Bool := decide (months ≤ l.maxStayMonths)

/-- Art. 14(1): ten months in a 12-month period are never allowed in a compliant Member
    State. -/
theorem ten_months_never (l : NationalLaw) (h : l.compliant = true) :
    stayAllowed l 10 = false := by
  have := (maxStay_range l h).2
  simp only [stayAllowed, decide_eq_false_iff_not]; omega

/-- Art. 14(1): the latest day of a single continuous stay starting on `entry`. -/
def latestDeparture (l : NationalLaw) (entry : Date) : Date := entry.addMonths l.maxStayMonths

/-- Art. 14(2): an employer hiring period within the national maximum. -/
def hiringAllowed (l : NationalLaw) (months : Nat) : Bool :=
  l.employerHiringMonths.all (months ≤ ·)

/-- Art. 15: a request to extend the stay. -/
structure ExtensionRequest where
  /-- Art. 15(1), (3): with the same employer or with another one. -/
  sameEmployer : Bool
  /-- Extensions of the same kind already granted. -/
  previous : Nat
  /-- Months of stay already used in the 12-month period. -/
  usedMonths : Nat
  /-- Months of stay after the extension. -/
  totalMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 15(1) to (4): the number of extensions of this kind still open. -/
def extensionAvailable (l : NationalLaw) (r : ExtensionRequest) : Bool :=
  r.previous == 0 || (if r.sameEmployer then l.repeatSameEmployer else l.repeatOtherEmployer)

/-- Art. 15(7): the extension must be refused once the maximum stay is reached. -/
def mustRefuseExtension (l : NationalLaw) (r : ExtensionRequest) : Bool :=
  decide (l.maxStayMonths ≤ r.usedMonths) || !stayAllowed l r.totalMonths

/-- Art. 15(1) and (3): the seasonal worker is entitled to the extension where the criteria
    are met, the grounds of Arts. 8(1)(b), 8(2) and (if used) 8(4) are absent, the kind of
    extension is still open and the maximum is respected. -/
def extensionEntitled (l : NationalLaw) (r : ExtensionRequest) (criteria noGrounds : Bool) :
    Bool :=
  criteria && noGrounds && extensionAvailable l r && !mustRefuseExtension l r

/-- Art. 15(1) and (3): the first extension with the same employer and the first with another
    employer are always available. -/
theorem first_extension_available (l : NationalLaw) (r : ExtensionRequest) (h : r.previous = 0) :
    extensionAvailable l r = true := by
  simp [extensionAvailable, h]

/-- Art. 15(7): reaching the maximum always bars the extension. -/
theorem no_extension_at_max (l : NationalLaw) (r : ExtensionRequest) (c g : Bool)
    (h : l.maxStayMonths ≤ r.usedMonths) : extensionEntitled l r c g = false := by
  have : mustRefuseExtension l r = true := by
    simp [mustRefuseExtension, h]
  simp [extensionEntitled, this]

/-- Art. 15(6) and (8): the extension may also be refused for a fillable vacancy (labour
    market test) or a protection application. -/
def mayRefuseExtension (l : NationalLaw) (r : ExtensionRequest) (f : Facts)
    (protectionSought : Bool) : Bool :=
  mustRefuseExtension l r || (l.labourMarketTest && f.vacancyFillable) || protectionSought

/-! ## Re-entry (Art. 16) -/

/-- Art. 16(1): re-entry is facilitated after an admission within the previous five years, all
    stays having respected the conditions. -/
def reentryFacilitated (lastAdmission applied : Date) (compliedEachStay : Bool) : Bool :=
  compliedEachStay && decide (lastAdmission ≤ applied) &&
  decide (applied ≤ lastAdmission.addMonths 60)

/-! ## Procedure (Art. 18) -/

/-- Art. 18(1) and (3): last day for the decision, 90 days after the complete application,
    extended by any suspension. -/
def decisionDeadline (hol : List Date) (complete : Date) (suspendedDays : Nat := 0) : Nat :=
  periodEnd hol complete (.days (90 + suspendedDays))

/-- Art. 18(1): the deadline is never less than 90 days after the complete application. -/
theorem decision_after_90 (hol : List Date) (d : Date) (s : Nat) :
    d.toDays + 90 ≤ decisionDeadline hol d s := by
  unfold decisionDeadline
  have := days_le_periodEnd hol d (90 + s)
  omega

/-- Art. 18(2): the seasonal worker may stay while an extension or renewal is examined if the
    application was lodged before the authorisation expired and the Art. 14(1) period has not
    run out. -/
def mayStayPending (applied authExpiry : Date) (usedMonths : Nat) (l : NationalLaw) : Bool :=
  decide (applied ≤ authExpiry) && decide (usedMonths < l.maxStayMonths)

/-! ## Costs, accommodation and equal treatment (Arts. 19, 20 and 23) -/

/-- Art. 19(2): travel and sickness insurance costs paid by the employer are recoverable from
    the seasonal worker: never. -/
def employerCostRecoverable : Bool := false

/-- Art. 20(2)(a): rent for accommodation arranged by the employer may be deducted from the
    wage automatically: never. -/
def automaticRentDeduction : Bool := false

/-- Art. 23(1): areas of equal treatment. -/
inductive EqualTreatment where
  | employmentTerms
  | association
  | backPay
  | socialSecurity
  | goodsAndServices
  | adviceServices
  | education
  | diplomas
  | taxBenefits
  deriving DecidableEq, Repr

/-- Art. 23(2): the areas where a Member State may restrict equal treatment. -/
def mayRestrict : EqualTreatment → Bool
  | .socialSecurity => true
  | .education => true
  | .taxBenefits => true
  | _ => false

/-- Art. 23(2): pay and working conditions are never restricted. -/
theorem employment_terms_protected : mayRestrict .employmentTerms = false := rfl

end EuLaw.Migration.SeasonalWorkers
