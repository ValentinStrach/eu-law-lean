import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2024/1233: the Single Permit Directive (recast)

Directive (EU) 2024/1233 of the European Parliament and of the Council of 24 April 2024 on a
single application procedure for a single permit for third-country nationals to reside and work
in the territory of a Member State and on a common set of rights for third-country workers
legally residing in a Member State (recast), OJ L, 2024/1233, 30.4.2024, ELI
<http://data.europa.eu/eli/dir/2024/1233/oj>, CELEX 32024L1233. It recasts and repeals
Directive 2011/98/EU (Art. 19).

## Version used

The original text (32024L1233). CELLAR records no amending act and no corrigendum, and links no
judgment of the Court of Justice to the act. No judgment is cited here: the recitals refer to
case law, but no judgment was read in this run. Pending proposals were not checked against their
text; none is modelled. Ireland and Denmark are not bound (recitals 51 and 52).

## Checked figures and rules

* Art. 2: third-country national (point (1)) and third-country worker (point (2)).
* Art. 3(1): the three routes into scope, (a) applicants for work, (b) persons admitted for other
  purposes who may work and hold a permit in the format of Regulation (EC) No 1030/2002, (c)
  persons admitted for work. Art. 3(2)(a) to (l): the twelve excluded groups. Art. 3(3): the
  national option to disapply Chapter II to work authorisations of at most six months and to
  students. Art. 3(4): Chapter II never applies to work on the basis of a visa. Art. 3(5):
  Chapter III applies to beneficiaries (not applicants) of national protection who may work.
* Art. 4(1): who submits (worker, employer, or either, as each Member State decides). Art. 4(2):
  applications from outside, from holders of a valid residence permit, and, as a national
  option, from others legally present. Art. 4(3): a decision to issue is due when the
  requirements are met. Art. 4(4): the requisite visa where permits are issued only on the
  territory.
* Art. 5(2): decision within 90 days of a complete application, the labour market check
  included. Art. 5(4): that period and the Art. 8(3) extension are suspended while additional
  information is awaited; rejection if it is not provided within the deadline set.
* Art. 6 and Art. 7: work information on the permit and no additional labour market permits
  (Boolean inputs only).
* Art. 8(1) and (2): reasons, proportionality, appeal body and time limit in the notice. Art.
  8(3): the 90 days may be extended by an additional 30 days. Art. 8(4): the 45 days of
  Art. 11(3) may be extended by 15 days.
* Art. 10: fees paid by the employer cannot be recovered from the worker.
* Art. 11(1): the rights of the holder during validity. Art. 11(2) and (3): change of employer;
  notification, labour market check (only where applications are checked), minimum period with
  the first employer capped at six months, the contract and the validity of the permit, waived
  for a serious breach by the employer; suspension of at most 45 days from notification, during
  which the Member State may oppose. Art. 11(4): unemployment is not in itself a ground for
  withdrawal up to three months in total, six months after more than two years as holder,
  provided the start (and end) is notified; longer national periods; resources may be required
  beyond three months; stay pending verification of a new employer. Art. 11(5): stay during
  renewal. Art. 11(6): three more months after particularly exploitative working conditions.
* Art. 12(1)(a) to (h): the eight fields of equal treatment for Art. 3(1)(b) and (c) workers.
  Art. 12(2)(a)(i) to (iii), (b) (with the protected core: in employment, or employed for at
  least six months and registered as unemployed, and the family benefits carve-out), (c),
  (d)(i) and (ii): the optional restrictions. Art. 12(4): export of statutory old-age,
  invalidity and death pensions.
* Art. 13(3) and Art. 14(1) and (2): access to employer-provided accommodation only with the
  worker's consent; complaint channels (Boolean inputs only).
* Art. 17: Commission report by 21 May 2029; statistics first by 30 June 2028, then yearly,
  within six months after the end of the calendar year of reference.
* Art. 18(1): transposition of the amended provisions by 21 May 2026. Art. 19: repeal of
  Directive 2011/98/EU from 22 May 2026. Art. 20: entry into force on the twentieth day after
  publication (20 May 2024); the unchanged provisions apply from 22 May 2026.

## Assumptions

* The periods of 90, 30, 45 and 15 days are computed with Regulation (EEC, Euratom) No 1182/71
  (`periodEnd`), as in the other migration modules; the suspension under Art. 5(4) is added in
  days.
* The Art. 11(3) suspension covers the day of notification and the following days up to the end
  of the period; the change of employer is allowed from the next day. An opposition after the
  end of the period is not an opposition under Art. 11(3) and has no effect in this model
  (withdrawal on other grounds is not modelled).
* The minimum period of Art. 11(3)(c) runs from the start of the employment with the first
  employer, and is counted in calendar months with `Date.addMonths`.
* The total period of unemployment under Art. 11(4) is an input in months: the text counts in
  months and does not say how several shorter periods in days are added up. "Holder of the single
  permit for more than two years" runs from a date given as input (the first permit, renewals
  included), and is strict: exactly two years still gives three months.
* The Art. 11(6) extension of three months is added on top of any longer national period under
  Art. 11(4), second subparagraph.
* Art. 12(2)(b): the protected core is read as "in employment" or "employed for at least six
  months and registered as unemployed". Art. 12(2)(a)(i): "have been employed" is an input.
* Art. 12(2)(a)(iv) (prerequisites such as language proficiency and tuition fees), Art. 12(3)
  (withdrawal and non-renewal unaffected) and the public policy proviso of Art. 12(1)(b) are
  not modelled.
* Art. 3(5) lifts only the exclusion of Art. 3(2)(h) for beneficiaries; the person must still
  come under Art. 3(1), and Art. 12(1) still requires point (b) or (c).
* Family benefits are a branch of social security, so the limitation of Art. 12(2)(b), first
  subparagraph, also applies to them, besides the carve-out of the second subparagraph.
* The rental of a private residence is saved only from Art. 12(2)(d)(ii); it can still be
  limited to workers in employment under Art. 12(2)(d)(i).
* Art. 17(2): the first communication (by 30 June 2028) concerns calendar year 2027.
* Art. 11(5): the renewal must have been applied for before the permit expires.
* Art. 11(3): where notification is required, the suspension runs for the whole national
  period (at most 45 days) unless the Member State opposes; an earlier clearance is not
  modelled.
* Art. 4(2): applications from persons not legally present are outside the rule
  (`Location.irregular`).
* The module applies the recast to dates from 22 May 2026 and Directive 2011/98/EU before; the
  effect of late transposition is not modelled.

Not modelled: Art. 1 (subject matter), Art. 9 and Art. 16 (information), Art. 13(1) and (2)
(monitoring and penalties), Art. 15 (more favourable provisions), Art. 21 (addressees).
-/

namespace EuLaw.Migration.SinglePermit

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 17 to 20) -/

/-- Publication in the Official Journal, L series, 30 April 2024 (basis of Art. 20). -/
def published : Date := ⟨2024, 4, 30⟩

/-- Art. 20, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 20, first paragraph: the Directive entered into force on 20 May 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 20⟩ := by decide

/-- Art. 18(1): the provisions listed there must be transposed by 21 May 2026. -/
def transpositionDeadline : Date := ⟨2026, 5, 21⟩

/-- Art. 19: Directive 2011/98/EU is repealed with effect from 22 May 2026. -/
def repealDate : Date := ⟨2026, 5, 22⟩

/-- Art. 20, second paragraph: the unchanged provisions apply from 22 May 2026. -/
def applicationDate : Date := ⟨2026, 5, 22⟩

/-- Arts. 18 to 20: transposition deadline, repeal and application follow each other with no
    gap: the repeal and the application date are the day after the transposition deadline. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ repealDate = transpositionDeadline.addDays 1 ∧
      applicationDate = repealDate := by
  decide

/-- Art. 18(1): the provisions to be transposed by 21 May 2026 (the substantive amendments, recital
    53). -/
def transposedProvisions : List String :=
  ["2(2)", "3(2)", "3(5)", "4(1)", "4(2)", "4(4)", "5(2)", "5(3)", "5(4)", "6(1)", "7(1)",
   "8(2)", "8(3)", "8(4)", "9", "10", "11(1)(d)", "11(2)", "11(3)", "11(4)", "11(5)", "11(6)",
   "12(1)(a)", "12(1)(b)", "12(1)(g)", "12(1)(h)", "12(2)(d)(ii)", "13", "14", "16", "17"]

/-- Art. 20, second paragraph: the provisions listed there, which apply from 22 May 2026 (the
    unchanged provisions, recital 53). -/
def unchangedProvisions : List String :=
  ["1", "2(1)", "2(3)", "2(4)", "3(1)", "3(3)", "3(4)", "4(3)", "4(5)", "5(1)", "6(2)", "7(2)",
   "8(1)", "11(1)(a)", "11(1)(b)", "11(1)(c)", "12(1)(c)", "12(1)(d)", "12(1)(e)", "12(1)(f)",
   "12(2)(a)", "12(2)(b)", "12(2)(c)", "12(2)(d)(i)", "12(3)", "12(4)", "15"]

/-- Arts. 18(1) and 20: the date from which a provision (written as in the lists) applies or
    must be transposed; the final provisions (Arts. 18 to 21) take effect on entry into
    force. -/
def appliesFrom (provision : String) : Option Date :=
  if transposedProvisions.contains provision then some transpositionDeadline
  else if unchangedProvisions.contains provision then some applicationDate
  else if ["18", "19", "20", "21"].contains provision then some entryIntoForce
  else none

/-- Art. 19: the act governing the single permit on a given date. -/
inductive Act where
  /-- Directive 2011/98/EU, repealed from 22 May 2026. -/
  | dir2011_98
  /-- Directive (EU) 2024/1233. -/
  | dir2024_1233
  deriving DecidableEq, Repr

/-- Arts. 19 and 20: Directive 2011/98/EU before 22 May 2026, the recast from that day. -/
def governingAct (d : Date) : Act := if d < repealDate then .dir2011_98 else .dir2024_1233

/-- Art. 19: from the repeal date on, the recast governs. -/
theorem recast_after_repeal (d : Date) (h : repealDate ≤ d) : governingAct d = .dir2024_1233 := by
  have : ¬ d < repealDate := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [governingAct, this]

/-- Art. 17(1): first Commission report on the application of the Directive. -/
def commissionReportDeadline : Date := ⟨2029, 5, 21⟩

/-- Art. 17(2): the first reference year for the statistics (communicated by 30 June 2028). -/
def firstStatisticsYear : Nat := 2027

/-- Art. 17(2): statistics for calendar year `year` are due within six months after its end. -/
def statisticsDeadline (hol : List Date) (year : Nat) : Nat :=
  periodEnd hol ⟨year, 12, 31⟩ (.months 6)

/-- Art. 17(2): statistics are due for each calendar year from 2027 on. -/
def statisticsDue (year : Nat) : Bool := decide (firstStatisticsYear ≤ year)

/-! ## Definitions and scope (Arts. 2 and 3) -/

/-- Art. 2(1): a third-country national is a person who is not a citizen of the Union. -/
def isThirdCountryNational (unionCitizen : Bool) : Bool := !unionCitizen

/-- Art. 2(2): a third-country worker is a third-country national admitted, legally residing
    and allowed to work in an employment relationship in the Member State. -/
def isThirdCountryWorker (unionCitizen admitted legallyResiding allowedToWorkAsEmployee : Bool) :
    Bool :=
  isThirdCountryNational unionCitizen && admitted && legallyResiding && allowedToWorkAsEmployee

/-- Art. 3(1): the three routes into the scope of the Directive. -/
inductive Route where
  /-- Art. 3(1)(a): applies to reside in a Member State for the purpose of work. -/
  | applicant
  /-- Art. 3(1)(b): admitted for other purposes, allowed to work, with a permit in the format of
      Regulation (EC) No 1030/2002. -/
  | otherPurposeWorker
  /-- Art. 3(1)(c): admitted for the purpose of work. -/
  | admittedForWork
  deriving DecidableEq, Repr

/-- Art. 3(2)(a) to (l): the excluded groups. -/
inductive Exclusion where
  /-- Art. 3(2)(a): family members of Union citizens who have exercised free movement. -/
  | unionFamilyMember
  /-- Art. 3(2)(b): persons with free movement rights equivalent to Union citizens. -/
  | equivalentFreeMovement
  /-- Art. 3(2)(c): posted workers, for as long as they are posted. -/
  | posted
  /-- Art. 3(2)(d): intra-corporate transferees under Directive 2014/66/EU. -/
  | intraCorporateTransferee
  /-- Art. 3(2)(e): seasonal workers under Directive 2014/36/EU. -/
  | seasonalWorker
  /-- Art. 3(2)(e): au pairs. -/
  | auPair
  /-- Art. 3(2)(f): temporary protection under Directive 2001/55/EC, or applicants for it. -/
  | temporaryProtection
  /-- Art. 3(2)(g): beneficiaries of or applicants for international protection. -/
  | internationalProtection
  /-- Art. 3(2)(h): beneficiaries of national protection. -/
  | nationalProtectionBeneficiary
  /-- Art. 3(2)(h): applicants for national protection without a final decision. -/
  | nationalProtectionApplicant
  /-- Art. 3(2)(i): long-term residents under Directive 2003/109/EC. -/
  | longTermResident
  /-- Art. 3(2)(j): persons whose removal has been suspended. -/
  | removalSuspended
  /-- Art. 3(2)(k): self-employed workers. -/
  | selfEmployed
  /-- Art. 3(2)(l): seafarers on a ship registered in or flying the flag of a Member State. -/
  | seafarer
  deriving DecidableEq, Repr

/-- Art. 3(5): the only exclusion lifted for Chapter III, for beneficiaries of national
    protection (not applicants). -/
def Exclusion.liftedForChapterIII : Exclusion → Bool
  | .nationalProtectionBeneficiary => true
  | _ => false

/-- Arts. 3 and 12: the situation of a third-country national. -/
structure Person where
  /-- Art. 3(1): the route into scope, if any. -/
  route : Option Route
  /-- Art. 3(2): the excluded groups the person belongs to. -/
  exclusions : List Exclusion := []
  /-- Art. 3(1)(b) and 3(5): allowed to work. -/
  allowedToWork : Bool := true
  /-- Art. 3(1)(b): holds a residence permit in the format of Regulation (EC) No 1030/2002. -/
  uniformPermit : Bool := true
  /-- Art. 3(4) and 12(2)(b): allowed to work on the basis of a visa. -/
  workOnVisa : Bool := false
  /-- Art. 3(3) and 12(2)(b): authorised to work for a period not exceeding six months. -/
  shortWork : Bool := false
  /-- Art. 3(3) and 12(2)(b): admitted for the purpose of study. -/
  student : Bool := false
  /-- Art. 12(2)(a)(ii): admitted under Directive (EU) 2016/801. -/
  admittedUnder2016_801 : Bool := false
  /-- Art. 12(2): currently in employment. -/
  employed : Bool := true
  /-- Art. 12(2)(a)(i): has been employed. -/
  previouslyEmployed : Bool := false
  /-- Art. 12(2)(b): months of employment completed. -/
  monthsEmployed : Nat := 0
  /-- Art. 12(2)(a)(i) and (b): registered as unemployed. -/
  registeredUnemployed : Bool := false
  /-- Art. 12(1)(f): deemed resident for tax purposes in the Member State. -/
  taxResident : Bool := true
  /-- Art. 12(2)(c): the family members for whom benefits are claimed reside in the Member
      State. -/
  familyResidesHere : Bool := true

/-- Art. 3(1): the person comes under one of points (a), (b) or (c). -/
def inArt3_1 (p : Person) : Bool :=
  match p.route with
  | none => false
  | some .applicant => true
  | some .admittedForWork => true
  | some .otherPurposeWorker => p.allowedToWork && p.uniformPermit

/-- Art. 3(1) and (2): the Directive applies. -/
def inScope (p : Person) : Bool := inArt3_1 p && p.exclusions.isEmpty

/-- Art. 4(1): who submits the application. -/
inductive Submitter where
  /-- The third-country national. -/
  | worker
  /-- The employer. -/
  | employer
  deriving DecidableEq, Repr

/-- Arts. 3(3) and (4): the Member State's choices that shape the scope of Chapter II and the
    rest of the national rules used by this module. -/
structure NationalLaw where
  /-- Art. 4(1): who may submit an application. -/
  submitters : List Submitter := [Submitter.worker]
  /-- Art. 4(2): applications from other third-country nationals legally present accepted. -/
  acceptOtherLegallyPresent : Bool := false
  /-- Art. 4(4): single permits issued only on the territory. -/
  issuesOnlyOnTerritory : Bool := false
  /-- Art. 3(3): Chapter II disapplied for short work authorisations and students. -/
  art3_3Option : Bool := false
  /-- Art. 11(3)(a): change of employer to be notified. -/
  notifyChange : Bool := false
  /-- Art. 11(3), third subparagraph: days of suspension after a notification (at most 45). -/
  changeSuspensionDays : Nat := 45
  /-- Art. 11(3)(b): labour market check on a change of employer. -/
  labourMarketCheckOnChange : Bool := false
  /-- Art. 11(3)(b): labour market check on applications for a single permit. -/
  labourMarketCheckOnApplications : Bool := false
  /-- Art. 11(3)(c): minimum months with the first employer (0: none). -/
  minPeriodMonths : Nat := 0
  /-- Art. 11(4), second subparagraph: additional months of tolerated unemployment. -/
  extraUnemploymentMonths : Nat := 0

/-- Art. 3(3) and (4): Chapter II (single application procedure and single permit) applies. -/
def chapterIIApplies (l : NationalLaw) (p : Person) : Bool :=
  inScope p && !p.workOnVisa && !(l.art3_3Option && (p.shortWork || p.student))

/-- Art. 3(2) and (5): Chapter III (equal treatment) applies: the exclusions of Art. 3(2) apply,
    except point (h) for beneficiaries of national protection allowed to work. -/
def chapterIIIApplies (p : Person) : Bool :=
  inArt3_1 p && p.exclusions.all (fun e => e.liftedForChapterIII && p.allowedToWork)

/-- Art. 3(3) and (4): Chapter II applies only within the scope of the Directive. -/
theorem chapterII_inScope (l : NationalLaw) (p : Person) (h : chapterIIApplies l p = true) :
    inScope p = true := by
  unfold chapterIIApplies at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 3(4): Chapter II never applies to work on the basis of a visa. -/
theorem visa_no_chapterII (l : NationalLaw) (p : Person) (h : p.workOnVisa = true) :
    chapterIIApplies l p = false := by
  simp [chapterIIApplies, h]

/-- Art. 3(3) and (5): whoever is within the scope is covered by Chapter III. -/
theorem inScope_chapterIII (p : Person) (h : inScope p = true) : chapterIIIApplies p = true := by
  unfold inScope at h
  unfold chapterIIIApplies
  simp only [Bool.and_eq_true] at h
  obtain ⟨h1, h2⟩ := h
  cases hx : p.exclusions with
  | nil => simp [h1]
  | cons e es => simp [hx] at h2

/-- Art. 3(2): every excluded group is outside the scope. -/
theorem excluded_not_inScope (p : Person) (e : Exclusion) (h : e ∈ p.exclusions) :
    inScope p = false := by
  unfold inScope
  cases hx : p.exclusions with
  | nil => rw [hx] at h; cases h
  | cons a as => simp

/-- Art. 3(5): the converse of `inScope_chapterIII` fails: a beneficiary of national protection
    allowed to work is outside the Directive but covered by Chapter III. -/
theorem chapterIII_not_inScope :
    ∃ p : Person, chapterIIIApplies p = true ∧ inScope p = false :=
  ⟨{ route := some .otherPurposeWorker, exclusions := [.nationalProtectionBeneficiary] },
    by decide, by decide⟩

/-- Art. 3(4): Chapter III can apply without Chapter II (work on the basis of a visa). -/
theorem chapterIII_without_chapterII :
    ∃ p : Person, chapterIIIApplies p = true ∧ chapterIIApplies {} p = false :=
  ⟨{ route := some .admittedForWork, workOnVisa := true }, by decide, by decide⟩

/-- Art. 3(2)(h) and (5): an applicant for national protection gets no equal treatment. -/
theorem protection_applicant_excluded :
    chapterIIIApplies
      { route := some .otherPurposeWorker, exclusions := [.nationalProtectionApplicant] } =
        false := by
  decide

/-! ## Single application procedure (Arts. 4 and 5) -/

/-- Art. 4(1): the national choice is lawful if at least one submitter is designated. -/
def submissionRuleValid (l : NationalLaw) : Bool := !l.submitters.isEmpty

/-- Art. 4(1): whether this submitter may apply. -/
def maySubmit (l : NationalLaw) (s : Submitter) : Bool := l.submitters.contains s

/-- Art. 4(2): where the applicant is when applying. -/
inductive Location where
  /-- Residing outside the Member State. -/
  | outside
  /-- Residing in the Member State with a valid residence permit. -/
  | residentWithPermit
  /-- Otherwise legally present in the Member State. -/
  | otherLegallyPresent
  /-- Not legally present (not addressed by Art. 4(2)). -/
  | irregular
  deriving DecidableEq, Repr

/-- Art. 4(2): the application must be examined (or, for others legally present, may be, as a
    national option). -/
def examinable (l : NationalLaw) : Location → Bool
  | .outside => true
  | .residentWithPermit => true
  | .otherLegallyPresent => l.acceptOtherLegallyPresent
  | .irregular => false

/-- Art. 4(3): a decision to issue, amend or renew is due when the requirements of Union or
    national law are met; it is a single administrative act for residence and work. -/
def mustIssue (requirementsMet : Bool) : Bool := requirementsMet

/-- Art. 4(4): the Member State issues the requisite visa where it issues single permits only on
    its territory and the requirements are met. -/
def mustIssueVisa (l : NationalLaw) (requirementsMet : Bool) (loc : Location) : Bool :=
  l.issuesOnlyOnTerritory && requirementsMet && decide (loc = .outside)

/-- Art. 8(3): the extension of the decision period, in days. -/
def extensionDays : Bool → Nat
  | true => 30
  | false => 0

/-- Arts. 5(2), 5(4) and 8(3): length of the decision period: 90 days, plus 30 if extended,
    plus the days of suspension while additional information is awaited. -/
def decisionPeriodDays (extended : Bool) (suspended : Nat) : Nat :=
  90 + extensionDays extended + suspended

/-- Arts. 5(2), 5(4) and 8(3): last day for the decision, counted from the submission of a
    complete application. -/
def decisionDeadline (hol : List Date) (complete : Date) (extended : Bool := false)
    (suspended : Nat := 0) : Nat :=
  periodEnd hol complete (.days (decisionPeriodDays extended suspended))

/-- Helper for Arts. 5(2) and 8(3): a longer period in days never ends earlier. -/
theorem periodEnd_days_le_days (hol : List Date) (d : Date) {m n : Nat} (hm : 2 ≤ m)
    (h : m ≤ n) : periodEnd hol d (.days m) ≤ periodEnd hol d (.days n) := by
  have e1 : (Period.days m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have e2 : (Period.days n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  unfold periodEnd
  simp only [e1, e2, ↓reduceIte]
  simp only [Period.lastDay]
  have := nextWorkingDay_mono hol (show d.toDays + m ≤ d.toDays + n by omega)
  omega

/-- Art. 5(2): the decision is never due before 90 days after the complete application. -/
theorem decision_after_90 (hol : List Date) (c : Date) (e : Bool) (s : Nat) :
    c.toDays + 90 ≤ decisionDeadline hol c e s := by
  have := days_le_periodEnd hol c (decisionPeriodDays e s)
  unfold decisionDeadline
  unfold decisionPeriodDays at this ⊢
  omega

/-- Art. 8(3): an extended decision is never due before 120 days after the complete
    application. -/
theorem extended_after_120 (hol : List Date) (c : Date) (s : Nat) :
    c.toDays + 120 ≤ decisionDeadline hol c true s := by
  have := days_le_periodEnd hol c (decisionPeriodDays true s)
  unfold decisionDeadline
  simp only [decisionPeriodDays, extensionDays] at this ⊢
  omega

/-- Art. 8(3): the extension never brings the deadline forward. -/
theorem extension_later (hol : List Date) (c : Date) (s : Nat) :
    decisionDeadline hol c false s ≤ decisionDeadline hol c true s := by
  unfold decisionDeadline decisionPeriodDays
  apply periodEnd_days_le_days <;> simp only [extensionDays] <;> omega

/-- Art. 5(4): a longer suspension never brings the deadline forward. -/
theorem decisionDeadline_suspension_mono (hol : List Date) (c : Date) (e : Bool) {s t : Nat}
    (h : s ≤ t) : decisionDeadline hol c e s ≤ decisionDeadline hol c e t := by
  unfold decisionDeadline decisionPeriodDays
  apply periodEnd_days_le_days
  · omega
  · omega

/-- Art. 5(2): a later complete application never brings the deadline forward. -/
theorem decisionDeadline_mono {a b : Date} (h : a ≤ b) (hol : List Date) (e : Bool) (s : Nat) :
    decisionDeadline hol a e s ≤ decisionDeadline hol b e s :=
  periodEnd_days_mono h hol _

/-- Art. 5(4): days of suspension, from the request for additional information to its
    receipt. -/
def suspensionDays (requested received : Date) : Nat := received.toDays - requested.toDays

/-- Art. 5(4): the application may be rejected if the additional information was not provided
    within the deadline set. -/
def mayRejectIncomplete (infoDeadline asOf : Date) (received : Option Date) : Bool :=
  match received with
  | some r => decide (infoDeadline < r)
  | none => decide (infoDeadline < asOf)

/-! ## The permit and procedural safeguards (Arts. 6 to 10) -/

/-- Arts. 6 and 7: how a single permit or another residence permit is issued. -/
structure PermitIssue where
  /-- Art. 6(1) and 7(1): the permission to work is indicated on the permit. -/
  workInfoIndicated : Bool
  /-- Art. 6(2) and 7(2): additional permits issued as proof of labour market access. -/
  additionalLabourPermits : Nat := 0

/-- Arts. 6 and 7: the permit shows the permission to work and no additional permit is
    issued. -/
def permitIssueCompliant (i : PermitIssue) : Bool :=
  i.workInfoIndicated && i.additionalLabourPermits == 0

/-- Art. 8(1) and (2): the written notice of a rejection or withdrawal. -/
structure AdverseNotice where
  /-- Art. 8(1): reasons given. -/
  reasons : Bool
  /-- Art. 8(2): specific circumstances and proportionality taken into account. -/
  proportionate : Bool
  /-- Art. 8(2): court or administrative authority for an appeal specified. -/
  namesAppealBody : Bool
  /-- Art. 8(2): time limit for the appeal specified. -/
  statesAppealTimeLimit : Bool

/-- Art. 8(1) and (2): the notice meets the procedural safeguards. -/
def noticeCompliant (n : AdverseNotice) : Bool :=
  n.reasons && n.proportionate && n.namesAppealBody && n.statesAppealTimeLimit

/-- Art. 10: amount of the fee recovered from the worker that is lawful: none, when the employer
    paid it. -/
def lawfulFeeRecovery (payer : Submitter) (recoveredCents : Nat) : Bool :=
  match payer with
  | .employer => recoveredCents == 0
  | .worker => true

/-! ## Rights of the holder, change of employer, unemployment (Art. 11) -/

/-- Art. 11(1)(a) to (d): the rights conferred by the single permit. -/
inductive HolderRight where
  /-- Art. 11(1)(a): enter and reside. -/
  | enterAndReside
  /-- Art. 11(1)(b): free access to the entire territory. -/
  | freeAccessTerritory
  /-- Art. 11(1)(c): the authorised employment activity. -/
  | employmentActivity
  /-- Art. 11(1)(d): information about the holder's rights. -/
  | information
  deriving DecidableEq, Repr

/-- Art. 11(1): the rights held on day `d`, during the validity of the permit. -/
def rightsOn (issued expiry d : Date) : List HolderRight :=
  if issued ≤ d ∧ d ≤ expiry then
    [.enterAndReside, .freeAccessTerritory, .employmentActivity, .information]
  else []

/-- Art. 11(3): the conditions set for a change of employer are lawful: a labour market check
    only where applications are checked, a minimum period of at most six months, a suspension
    of at most 45 days. -/
def changeConditionsLawful (l : NationalLaw) : Bool :=
  (!l.labourMarketCheckOnChange || l.labourMarketCheckOnApplications) &&
    decide (l.minPeriodMonths ≤ 6) && decide (l.changeSuspensionDays ≤ 45)

/-- Art. 11(3)(c), second subparagraph: day number on which the minimum period with the first
    employer ends: the national period, capped at six months, the end of the contract and the
    expiry of the permit. -/
def minPeriodEnd (l : NationalLaw) (start contractEnd expiry : Date) : Nat :=
  min (start.addMonths (min l.minPeriodMonths 6)).toDays (min contractEnd.toDays expiry.toDays)

/-- Art. 11(3)(c): the minimum period never exceeds the contract. -/
theorem minPeriodEnd_le_contract (l : NationalLaw) (s c e : Date) :
    minPeriodEnd l s c e ≤ c.toDays := by
  unfold minPeriodEnd
  exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- Art. 11(3)(c): the minimum period never exceeds the validity of the permit. -/
theorem minPeriodEnd_le_expiry (l : NationalLaw) (s c e : Date) :
    minPeriodEnd l s c e ≤ e.toDays := by
  unfold minPeriodEnd
  exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)

/-- Art. 11(3)(c): a national minimum period longer than six months is cut to six months. -/
theorem minPeriodEnd_le_six (l : NationalLaw) (s c e : Date) (h : 6 ≤ l.minPeriodMonths) :
    minPeriodEnd l s c e ≤ (s.addMonths 6).toDays := by
  unfold minPeriodEnd
  rw [Nat.min_eq_right h]
  exact Nat.min_le_left _ _

/-- Art. 11(3)(c): the holder may change employer on day `d` once the minimum period is over,
    or earlier in case of a serious breach by the employer. -/
def minPeriodAllowsChange (l : NationalLaw) (start contractEnd expiry d : Date)
    (seriousBreach : Bool) : Bool :=
  seriousBreach || decide (minPeriodEnd l start contractEnd expiry ≤ d.toDays)

/-- Art. 11(3), third subparagraph, and Art. 8(4): days for which the change of employer may be
    suspended after notification: at most 45, plus 15 if extended; none without a notification
    requirement. -/
def changeSuspension (l : NationalLaw) (extended : Bool) : Nat :=
  if l.notifyChange then min l.changeSuspensionDays 45 + (if extended then 15 else 0) else 0

/-- Art. 11(3) and Art. 8(4): the suspension never exceeds 60 days. -/
theorem changeSuspension_le_60 (l : NationalLaw) (e : Bool) : changeSuspension l e ≤ 60 := by
  have := Nat.min_le_right l.changeSuspensionDays 45
  unfold changeSuspension
  cases l.notifyChange <;> cases e <;> simp <;> omega

/-- Art. 11(3), third subparagraph: last day on which the Member State may oppose the change of
    employer. -/
def oppositionDeadline (hol : List Date) (l : NationalLaw) (notified : Date) (extended : Bool) :
    Nat :=
  periodEnd hol notified (.days (changeSuspension l extended))

/-- Art. 11(3): the status of a notified change of employer. -/
inductive ChangeStatus where
  /-- The holder may work for the new employer. -/
  | allowed
  /-- The right to change is suspended while the authorities verify the conditions. -/
  | suspended
  /-- The Member State has opposed the change within the period. -/
  | opposed
  deriving DecidableEq, Repr

/-- Art. 11(2) and (3), third subparagraph: status on day `d` of a change notified on
    `notified`, with an opposition made on the given date, if any. -/
def changeStatus (hol : List Date) (l : NationalLaw) (notified : Date) (extended : Bool)
    (opposition : Option Date) (d : Date) : ChangeStatus :=
  if l.notifyChange then
    if opposition.any (fun o => decide (o.toDays ≤ oppositionDeadline hol l notified extended) &&
        decide (o.toDays ≤ d.toDays)) then .opposed
    else if d.toDays ≤ oppositionDeadline hol l notified extended then .suspended
    else .allowed
  else .allowed

/-- Art. 11(2): without a notification requirement, the change is never suspended or
    opposed. -/
theorem no_notification_allowed (hol : List Date) (l : NationalLaw) (h : l.notifyChange = false)
    (n : Date) (e : Bool) (o : Option Date) (d : Date) : changeStatus hol l n e o d = .allowed := by
  simp [changeStatus, h]

/-- Art. 11(3): an opposition after the period has no effect. -/
theorem late_opposition_ineffective (hol : List Date) (l : NationalLaw) (n : Date) (e : Bool)
    (o d : Date) (h : oppositionDeadline hol l n e < o.toDays) :
    changeStatus hol l n e (some o) d ≠ .opposed := by
  unfold changeStatus
  split
  · split
    · rename_i hc
      simp only [Option.any, Bool.and_eq_true, decide_eq_true_eq] at hc
      omega
    · split <;> simp
  · simp

/-- Art. 11(3): without opposition, the change is allowed once the period is over. -/
theorem allowed_after_period (hol : List Date) (l : NationalLaw) (n : Date) (e : Bool) (d : Date)
    (h : oppositionDeadline hol l n e < d.toDays) : changeStatus hol l n e none d = .allowed := by
  have : ¬ d.toDays ≤ oppositionDeadline hol l n e := by omega
  simp [changeStatus, this]

/-- Art. 11(4)(a): the holder has held the single permit for more than two years on `asOf`. -/
def heldMoreThanTwoYears (holderSince asOf : Date) : Bool :=
  decide (holderSince.addMonths 24 < asOf)

/-- Art. 11(4)(a), second subparagraph, and Art. 11(6): months of unemployment tolerated: three,
    or six after more than two years, plus any longer national period, plus three months after
    particularly exploitative working conditions. -/
def allowedUnemploymentMonths (l : NationalLaw) (moreThanTwoYears exploitation : Bool) : Nat :=
  (if moreThanTwoYears then 6 else 3) + l.extraUnemploymentMonths + (if exploitation then 3 else 0)

/-- Art. 11(4)(a) and (b): unemployment is not in itself a ground for withdrawal when its total
    stays within the tolerated months and its start (and end) was notified. -/
def unemploymentNotAGround (l : NationalLaw) (moreThanTwoYears exploitation notified : Bool)
    (monthsUnemployed : Nat) : Bool :=
  notified && decide (monthsUnemployed ≤ allowedUnemploymentMonths l moreThanTwoYears exploitation)

/-- Art. 11(4)(a): at least three months are always tolerated. -/
theorem three_le_allowed (l : NationalLaw) (m e : Bool) : 3 ≤ allowedUnemploymentMonths l m e := by
  unfold allowedUnemploymentMonths
  cases m <;> cases e <;> simp <;> omega

/-- Art. 11(4): three notified months of unemployment are never a ground for withdrawal. -/
theorem three_months_protected (l : NationalLaw) (m e : Bool) :
    unemploymentNotAGround l m e true 3 = true := by
  unfold unemploymentNotAGround
  simp only [Bool.true_and]
  exact decide_eq_true (three_le_allowed l m e)

/-- Art. 11(4)(b): unnotified unemployment is not protected. -/
theorem unnotified_unprotected (l : NationalLaw) (m e : Bool) (k : Nat) :
    unemploymentNotAGround l m e false k = false := by
  simp [unemploymentNotAGround]

/-- Art. 11(4)(a): more than two years as holder never shortens the tolerated period. -/
theorem allowed_mono_years (l : NationalLaw) (e : Bool) :
    allowedUnemploymentMonths l false e + 3 = allowedUnemploymentMonths l true e := by
  unfold allowedUnemploymentMonths
  cases e <;> simp <;> omega

/-- Art. 11(6): exploitative working conditions add exactly three months. -/
theorem exploitation_adds_three (l : NationalLaw) (m : Bool) :
    allowedUnemploymentMonths l m true = allowedUnemploymentMonths l m false + 3 := by
  unfold allowedUnemploymentMonths
  cases m <;> simp <;> omega

/-- Art. 11(4), fourth subparagraph: evidence of sufficient resources may be required for
    unemployment longer than three months. -/
def mayRequireResources (monthsUnemployed : Nat) : Bool := decide (3 < monthsUnemployed)

/-- Art. 11(4), last subparagraph: a holder who found a new employer within the allowed period
    stays, even after it expires, until the conditions of Art. 11(3) are verified. -/
def mayStayPendingVerification (foundWithinPeriod conditionsImposed verified : Bool) : Bool :=
  foundWithinPeriod && conditionsImposed && !verified

/-- Art. 11(4)(a): end of a single uninterrupted period of unemployment starting on `start`
    and lasting the tolerated number of months. -/
def unemploymentLimit (start : Date) (allowedMonths : Nat) : Date := start.addMonths allowedMonths

/-- Art. 11(5): the holder stays as if holding a permit while a renewal applied for before
    expiry is pending. -/
def mayStayDuringRenewal (applied expiry : Date) (decided : Bool) : Bool :=
  decide (applied ≤ expiry) && !decided

/-! ## Equal treatment (Art. 12) -/

/-- Art. 12(1): the fields of equal treatment. -/
inductive Field where
  /-- Art. 12(1)(a): terms of employment and working conditions. -/
  | workingConditions
  /-- Art. 12(1)(b): strike, industrial action, freedom of association. -/
  | association
  /-- Art. 12(1)(c): education and vocational training. -/
  | education
  /-- Art. 12(1)(c) and 12(2)(a)(iii): study and maintenance grants and loans. -/
  | studyGrants
  /-- Art. 12(1)(d): recognition of diplomas and qualifications. -/
  | diplomas
  /-- Art. 12(1)(e): branches of social security under Regulation (EC) No 883/2004. -/
  | socialSecurity
  /-- Art. 12(1)(e) and 12(2)(b), second subparagraph: family benefits. -/
  | familyBenefits
  /-- Art. 12(1)(f): tax benefits. -/
  | taxBenefits
  /-- Art. 12(1)(g): goods and services available to the public. -/
  | goodsServices
  /-- Art. 12(1)(g) and 12(2)(d)(ii): rental of a private residence. -/
  | privateRental
  /-- Art. 12(1)(g) and 12(2)(d)(ii): other access to housing (public housing, purchase). -/
  | otherHousing
  /-- Art. 12(1)(h): advice services of employment offices. -/
  | employmentAdvice
  deriving DecidableEq, Repr

/-- Art. 12(2): the restrictions a Member State has chosen. -/
structure Restrictions where
  /-- Art. 12(2)(a)(i): education limited to those employed, or formerly employed and
      registered as unemployed. -/
  educationEmployedOnly : Bool := false
  /-- Art. 12(2)(a)(ii): education excluding workers admitted under Directive (EU) 2016/801. -/
  educationExclude2016_801 : Bool := false
  /-- Art. 12(2)(a)(iii): grants and loans excluded. -/
  excludeGrants : Bool := false
  /-- Art. 12(2)(b), first subparagraph: social security rights limited. -/
  limitSocialSecurity : Bool := false
  /-- Art. 12(2)(b), second subparagraph: family benefits excluded for short work, students and
      visa workers. -/
  familyBenefitsCarveOut : Bool := false
  /-- Art. 12(2)(c): tax benefits limited to family members residing in the Member State. -/
  taxFamilyResidence : Bool := false
  /-- Art. 12(2)(d)(i): goods and services limited to those in employment. -/
  goodsEmployedOnly : Bool := false
  /-- Art. 12(2)(d)(ii): access to housing restricted, except the rental of a private
      residence. -/
  restrictHousing : Bool := false

/-- Art. 3(1): the routes giving equal treatment under Art. 12(1) (points (b) and (c)). -/
def Route.equalTreatment : Route → Bool
  | .applicant => false
  | .otherPurposeWorker => true
  | .admittedForWork => true

/-- Art. 12(1): the worker is covered by equal treatment: Chapter III applies and the worker
    comes under Art. 3(1)(b) or (c). -/
def equalTreatmentCovered (p : Person) : Bool :=
  chapterIIIApplies p && p.route.any Route.equalTreatment

/-- Art. 12(2)(b): the protected core of social security: in employment, or employed for at
    least six months and registered as unemployed. -/
def socialSecurityProtected (p : Person) : Bool :=
  p.employed || (decide (6 ≤ p.monthsEmployed) && p.registeredUnemployed)

/-- Art. 12(1) and (2): equal treatment with nationals in a field, after the national
    restrictions. -/
def entitled (r : Restrictions) (p : Person) : Field → Bool
  | .workingConditions => equalTreatmentCovered p
  | .association => equalTreatmentCovered p
  | .diplomas => equalTreatmentCovered p
  | .employmentAdvice => equalTreatmentCovered p
  | .education => equalTreatmentCovered p &&
      (!r.educationEmployedOnly || p.employed || (p.previouslyEmployed && p.registeredUnemployed))
      && !(r.educationExclude2016_801 && p.admittedUnder2016_801)
  | .studyGrants => equalTreatmentCovered p &&
      (!r.educationEmployedOnly || p.employed || (p.previouslyEmployed && p.registeredUnemployed))
      && !(r.educationExclude2016_801 && p.admittedUnder2016_801) && !r.excludeGrants
  | .socialSecurity => equalTreatmentCovered p && (!r.limitSocialSecurity || socialSecurityProtected p)
  | .familyBenefits => equalTreatmentCovered p &&
      (!r.limitSocialSecurity || socialSecurityProtected p) &&
      !(r.familyBenefitsCarveOut && (p.shortWork || p.student || p.workOnVisa))
  | .taxBenefits => equalTreatmentCovered p && p.taxResident &&
      (!r.taxFamilyResidence || p.familyResidesHere)
  | .goodsServices => equalTreatmentCovered p && (!r.goodsEmployedOnly || p.employed)
  | .privateRental => equalTreatmentCovered p && (!r.goodsEmployedOnly || p.employed)
  | .otherHousing => equalTreatmentCovered p && (!r.goodsEmployedOnly || p.employed) &&
      !r.restrictHousing

/-- Art. 12(2): points (a), (b), (d) and (h) of Art. 12(1) admit no restriction. -/
theorem core_fields_unrestricted (r : Restrictions) (p : Person) (f : Field)
    (hf : f = .workingConditions ∨ f = .association ∨ f = .diplomas ∨ f = .employmentAdvice) :
    entitled r p f = equalTreatmentCovered p := by
  rcases hf with rfl | rfl | rfl | rfl <;> rfl

/-- Art. 12(2): entitlement implies coverage under Art. 12(1). -/
theorem entitled_covered (r : Restrictions) (p : Person) (f : Field) (h : entitled r p f = true) :
    equalTreatmentCovered p = true := by
  cases f <;> simp only [entitled, Bool.and_eq_true] at h <;>
    first | exact h | exact h.1 | exact h.1.1 | exact h.1.1.1 | exact h.1.1.1.1

/-- Art. 12(2)(b): a worker in employment keeps equal treatment in social security. -/
theorem employed_social_security (r : Restrictions) (p : Person) (h : p.employed = true) :
    entitled r p .socialSecurity = equalTreatmentCovered p := by
  simp [entitled, socialSecurityProtected, h]

/-- Art. 12(1): an applicant under Art. 3(1)(a) is not yet covered by equal treatment. -/
theorem applicant_not_covered (p : Person) (h : p.route = some .applicant) :
    equalTreatmentCovered p = false := by
  simp [equalTreatmentCovered, h, Route.equalTreatment]

/-- Art. 12(1): without restrictions, a tax-resident covered worker is entitled in every
    field. -/
theorem no_restrictions_full (p : Person) (h : p.taxResident = true) (f : Field) :
    entitled {} p f = equalTreatmentCovered p := by
  cases f <;> simp [entitled, h]

/-- Art. 12(2)(b): the protection of workers in employment does not extend to family benefits:
    an employed visa worker can be excluded from them. -/
theorem employed_family_benefits_excludable :
    ∃ (r : Restrictions) (p : Person), p.employed = true ∧
      entitled r p .socialSecurity = true ∧ entitled r p .familyBenefits = false :=
  ⟨{ familyBenefitsCarveOut := true }, { route := some .admittedForWork, workOnVisa := true },
    rfl, by decide, by decide⟩

/-- Arts. 3 and 12: non-vacuity: a worker in scope, under Chapter II and entitled to equal
    treatment in every field even under all restrictions. -/
theorem nonvacuous :
    ∃ p : Person, inScope p = true ∧ chapterIIApplies {} p = true ∧
      ∀ f : Field, entitled
        { educationEmployedOnly := true, educationExclude2016_801 := true,
          limitSocialSecurity := true, familyBenefitsCarveOut := true,
          taxFamilyResidence := true, goodsEmployedOnly := true } p f = true :=
  ⟨{ route := some .admittedForWork }, by decide, by decide, fun f => by cases f <;> decide⟩

/-- Art. 12(4): the pension branches exported to a third country. -/
inductive PensionBranch where
  /-- Old age. -/
  | oldAge
  /-- Invalidity. -/
  | invalidity
  /-- Death (survivors). -/
  | death
  /-- Any other benefit. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(4): statutory pensions for old age, invalidity and death based on previous
    employment are paid to workers (or survivors) in a third country under the same conditions
    and at the same rates as to nationals. -/
def exportedLikeNationals : PensionBranch → Bool
  | .oldAge | .invalidity | .death => true
  | .other => false

/-! ## Inspections and complaints (Arts. 13 and 14) -/

/-- Art. 13(3): inspection of employer-provided accommodation, where national law provides it
    for nationals, requires the worker's consent. -/
def mayInspectAccommodation (nationalLawProvides workerConsents : Bool) : Bool :=
  nationalLawProvides && workerConsents

/-- Art. 14(1): the channels for complaints against employers. -/
inductive ComplaintChannel where
  /-- Art. 14(1)(a): directly. -/
  | direct
  /-- Art. 14(1)(b): through third parties with a legitimate interest. -/
  | thirdParty
  /-- Art. 14(1)(c): through a competent authority, where national law provides it. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 14(1): the channels a Member State must ensure. -/
def complaintChannels (authorityProvided : Bool) : List ComplaintChannel :=
  [.direct, .thirdParty] ++ (if authorityProvided then [.authority] else [])

/-- Art. 14(2): a third party may act in proceedings on behalf of or in support of the worker
    only with the worker's consent. -/
def thirdPartyMayAct (legitimateInterest workerConsents : Bool) : Bool :=
  legitimateInterest && workerConsents

end EuLaw.Migration.SinglePermit
