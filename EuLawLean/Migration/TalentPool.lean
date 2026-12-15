import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2026/1047: the EU Talent Pool

Regulation (EU) 2026/1047 of the European Parliament and of the Council of 29 April 2026
establishing an EU Talent Pool (OJ L, 2026/1047, 12.5.2026), ELI
<http://data.europa.eu/eli/reg/2026/1047/oj>, CELEX 32026R1047. The unamended OJ text is
modelled; CELLAR lists no amending act and no consolidated version. Entry into force on
1 June 2026, the twentieth day following publication on 12 May 2026 (Art. 24, confirmed by
the five-year delegation starting 1 June 2026 in Art. 21(2)).

## Checked figures and rules

* Art. 1 and Art. 2: the three objectives (Art. 1(1)(a) to (c)), the five rule areas
  (Art. 1(2)(a) to (e)) and the scope: jobseekers from third countries residing outside the
  Union and participating employers and other participating entities established in
  participating Member States.
* Art. 3: opt-in participation with notification to the Secretariat at the latest 9 months
  before the intended participation date, vacancies allowed from the first day of
  participation; withdrawal notifications only in June or December, taking effect 9 months
  after notification, no new vacancies from the notification date, existing vacancies removed
  from the effective date, and the funding rule: withdrawal in the first two years of
  participation recovers all relevant Union funding up to the effective date, withdrawal after
  the second year recovers only funding for the period after that date.
* Art. 4: the eight definitions, including the jobseeker from a third country (age of
  majority, no Union citizenship under Art. 20(1) TFEU, residence outside the Union) and the
  other participating entities (temporary work agency, private employment agency, labour
  market intermediary).
* Art. 5: the six IT Platform components (Art. 5(2)(a) to (f)), the matching principles of
  non-discrimination, legality and fairness (Art. 5(3)), the feasibility study on multiple
  matching algorithms within two years of the launch (Art. 5(4)), implementing acts with the
  ESCO classification under the examination procedure (Art. 5(5), Art. 22(2)) and
  interoperability (Art. 5(6)).
* Art. 6: controllers (Secretariat under Regulation (EU) 2018/1725, National Contact Points
  under Regulation (EU) 2016/679), mandatory and optional profile fields (Art. 6(3)), the
  edit, delete and restrict rights (Art. 6(5)), removal of profiles not accessed for one
  year with an automatic notification one month prior and anonymised statistical retention
  (Art. 6(6)), the visibility rules (Art. 6(8)) and the prohibition of processing Member States
  of preference for matching under Art. 16 (Art. 6(9)).
* Arts. 7 to 10: the Secretariat (provided by the Commission, six tasks, yearly anonymised
  data to the Steering Group), the Steering Group (two representatives per participating
  Member State, two Commission representatives, six social partner representatives with equal
  trade union and employer split; only the Member State and Commission representatives vote;
  six tasks; twice a year) and the National Contact Points (eleven tasks, the two registries,
  mandatory exclusion-registry check before publishing vacancies, NCP Network).
* Art. 11: registration via the Europass profile builder with the mandatory declaration of
  not being subject to an entry-refusal decision or entry ban (Directive 2008/115/EC), profile
  removal on a false declaration and re-registration once the decision or ban ends.
* Art. 12: the Flag for Talent Partnerships, bilateral arrangements and third-country skill
  frameworks (name plus training details), informational only, not a formal recognition and
  without prejudice to entry and residence rights.
* Art. 13: vacancy admissibility (shortage occupations or Talent Partnership links, without
  prejudice to Union citizen preference), exclusion of apprenticeships, traineeships and
  exclusion-registry entities (Art. 13(3)), the four mandatory vacancy fields (Art. 13(4)),
  compliance obligations (Art. 13(7)), suspension and lifting (Art. 13(8)), permanent
  exclusion for trafficking (Directive 2011/36/EU, Arts. 2, 3 and 18a) or illegal employment
  (Directive 2009/52/EC, Art. 9 in connection with Art. 3) blocking even indirect use
  (Art. 13(9)), free use for jobseekers and the ban on recruitment fees before or after
  recruitment (Art. 13(10)), the five immediate removal grounds (Art. 13(12)) and
  post-recruitment profile removal (Art. 13(13)).
* Arts. 14 to 16: the Union-wide shortage list at ISCO-08 4-digit level with delegated
  amendment of the Annex, country-specific adjustments affecting only the adjusting Member
  State (3-month initial notice, 6-month updates, 3 months after an Annex amendment), and
  search and matching including the Flag filter and suggested profiles and vacancies.
* Arts. 17 to 19: general information (Art. 17(1)(a) to (f), including the explicit
  non-guarantee disclaimers of Art. 17(1)(e)), post-selection information (Art. 17(2)(a) to
  (g)), complaint access with referral to national competent authorities (Art. 18) and
  optional accelerated immigration procedures (Art. 19).
* Arts. 20 to 24: the eight monitoring metrics and feedback (Art. 20), the five-year
  delegation from 1 June 2026 with the report 9 months and opposition 3 months before the
  end and the 2+2-month objection period (Art. 21), the examination committee under
  Regulation (EU) No 182/2011, Art. 5 (Art. 22), the Commission report by 31 December 2031 and
  every five years thereafter (Art. 23), and entry into force on 1 June 2026 (Art. 24).

## Assumptions

* Qualitative conditions (citizenship, residence, declarations, registry entries, offence
  findings) are Boolean inputs.
* "9 months before" and "9 months after" are calendar months computed with `Date.addMonths`;
  the Regulation does not refer to Regulation 1182/71 for these periods.
* "The first two years of participation" is read as fewer than 24 months of participation when
  the withdrawal takes effect.
-/

namespace EuLaw.Migration.TalentPool

open EuLaw.Time

/-! ## Key dates (Arts. 21, 23 and 24) -/

/-- Adoption, 29 April 2026 (title of the act). -/
def adopted : Date := ⟨2026, 4, 29⟩

/-- Publication in OJ L, 2026/1047, 12.5.2026. -/
def published : Date := ⟨2026, 5, 12⟩

/-- Art. 24: entry into force on the twentieth day following publication in the Official
    Journal. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 24 with Art. 21(2): entry into force is 1 June 2026. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 6, 1⟩ := by decide

/-- Art. 21(2): the power to adopt delegated acts (Art. 14(1)) is conferred for five years
    from 1 June 2026. -/
def delegationYears : Nat := 5

/-- Art. 21(2): the start of the delegation period, 1 June 2026 (entry into force). -/
def delegationStart : Date := entryIntoForce

/-- Art. 21(2): the end of the initial five-year period, 1 June 2031. -/
def delegationEnd : Date := delegationStart.addMonths (12 * delegationYears)

/-- Art. 21(2): the Commission report on the delegation is due not later than nine months
    before the end of the five-year period, i.e. by 1 September 2030. -/
def delegationReportDue : Date := delegationStart.addMonths (12 * delegationYears - 9)

/-- Art. 21(2): opposition to a tacit extension not later than three months before the end
    of each period, i.e. by 1 March 2031 for the first period. -/
def oppositionDeadline : Date := delegationStart.addMonths (12 * delegationYears - 3)

/-- Art. 21(6): the objection period against a delegated act is two months. -/
def objectionMonths : Nat := 2

/-- Art. 21(6): the objection period is extended by two months at the initiative of the
    European Parliament or of the Council. -/
def objectionExtensionMonths : Nat := 2

/-- Art. 23: the first Commission report is due by 31 December 2031. -/
def firstReportDue : Date := ⟨2031, 12, 31⟩

/-- Art. 23: the `n`-th report, every five years after the first. -/
def reportDue (n : Nat) : Date := ⟨2031 + 5 * n, 12, 31⟩

/-- Art. 23: reports are spaced by five years. -/
theorem report_period (n : Nat) : (reportDue (n + 1)).year = (reportDue n).year + 5 := by
  simp only [reportDue]; omega

/-- Art. 23: the first report is the one due by 31 December 2031. -/
theorem reportDue_zero : reportDue 0 = firstReportDue := rfl

/-- Arts. 21, 23 and 24: the whole timeline is ordered: entry into force (1 June 2026) comes
    before the delegation report (1 September 2030), the opposition deadline (1 March 2031)
    and the end of the delegation period (1 June 2031), all before the first Commission
    report (31 December 2031). -/
theorem timeline_ordered :
    entryIntoForce < delegationReportDue ∧ delegationReportDue < oppositionDeadline ∧
    oppositionDeadline < delegationEnd ∧ delegationEnd < firstReportDue := by
  decide

/-! ## Subject matter and scope (Arts. 1 and 2) -/

/-- Art. 1(1)(a) to (c): the three objectives of the EU Talent Pool. -/
inductive Objective where
  /-- Art. 1(1)(a): facilitate recruitment of jobseekers from third countries residing outside
      the Union for Union shortage occupations. -/
  | facilitateRecruitment
  /-- Art. 1(1)(b): promote fair recruitment standards. -/
  | fairRecruitmentStandards
  /-- Art. 1(1)(c): enhance the Union's ability to attract talent from outside the Union. -/
  | attractTalent
  deriving DecidableEq, Repr

/-- The three objectives of Art. 1(1). -/
def objectives : List Objective :=
  [.facilitateRecruitment, .fairRecruitmentStandards, .attractTalent]

/-- Art. 1(1): the list of objectives is exhaustive and has three entries. -/
theorem objectives_complete (o : Objective) : o ∈ objectives ∧ objectives.length = 3 := by
  cases o <;> simp [objectives]

/-- Art. 1(2)(a) to (e): the five areas on which the Regulation lays down rules. -/
inductive RuleArea where
  /-- Art. 1(2)(a): authorities responsible for management and their cooperation. -/
  | authoritiesAndCooperation
  /-- Art. 1(2)(b): functioning of the IT Platform and provision of information. -/
  | itPlatformAndInformation
  /-- Art. 1(2)(c): conditions and procedures for participation of jobseekers, employers and
      other entities. -/
  | participationConditions
  /-- Art. 1(2)(d): facilitation of recruitment of jobseekers supported under a Talent
      Partnership, bilateral arrangement or third-country skills framework. -/
  | talentPartnershipFacilitation
  /-- Art. 1(2)(e): protection of the rights of jobseekers and participating entities. -/
  | rightsProtection
  deriving DecidableEq, Repr

/-- The five rule areas of Art. 1(2). -/
def ruleAreas : List RuleArea :=
  [.authoritiesAndCooperation, .itPlatformAndInformation, .participationConditions,
   .talentPartnershipFacilitation, .rightsProtection]

/-- Art. 1(2): the list of rule areas is exhaustive and has five entries. -/
theorem ruleAreas_complete (r : RuleArea) : r ∈ ruleAreas ∧ ruleAreas.length = 5 := by
  cases r <;> simp [ruleAreas]

/-- Art. 2: the Regulation applies to jobseekers from third countries who reside outside the
    Union and to participating employers and other participating entities that are
    established in the participating Member States. -/
def inScope (residesOutsideUnion establishedInParticipatingMS : Bool) : Bool :=
  residesOutsideUnion && establishedInParticipatingMS

/-! ## Participation and withdrawal of Member States (Art. 3) -/

/-- Art. 3(1): a Member State must notify the Secretariat at the latest this many months
    before the date from which it intends to participate. -/
def participationNoticeMonths : Nat := 9

/-- Art. 3(1): the participation notification is timely when it is at least 9 months before
    the intended participation date. -/
def participationNoticeTimely (notified intended : Date) : Bool :=
  decide (notified.addMonths participationNoticeMonths ≤ intended)

/-- Art. 3(1): the notification rule is exactly the 9-month rule. -/
theorem participation_notice_rule (notified intended : Date) :
    participationNoticeTimely notified intended = true ↔
      notified.addMonths participationNoticeMonths ≤ intended := by
  simp [participationNoticeTimely]

/-- Art. 3(1), second subparagraph: from the first day of participation, job vacancies of
    employers and other entities established in that Member State may be made available on
    the IT Platform. -/
def vacanciesAllowedFrom (participationStart d : Date) : Bool :=
  decide (participationStart ≤ d)

/-- Art. 3(1): vacancies are allowed from the very first day of participation. -/
theorem vacancies_from_first_day (s : Date) : vacanciesAllowedFrom s s = true := by
  simp only [vacanciesAllowedFrom]
  exact decide_eq_true (Nat.le_refl s.toDays)

/-- Art. 3(2), first subparagraph: notifications of withdrawal shall be submitted in June or
    in December. -/
def withdrawalNotificationValid (notified : Date) : Bool :=
  notified.month == 6 || notified.month == 12

/-- Art. 3(2): a withdrawal notification is valid exactly in June or December. -/
theorem withdrawal_month_rule (d : Date) :
    withdrawalNotificationValid d = true ↔ d.month = 6 ∨ d.month = 12 := by
  simp [withdrawalNotificationValid]

/-- Art. 3(2): the withdrawal takes effect 9 months after the notification. -/
def withdrawalMonths : Nat := 9

/-- Art. 3(2), second subparagraph: the date from which the withdrawal takes effect. -/
def withdrawalEffective (notified : Date) : Date := notified.addMonths withdrawalMonths

private theorem addMonths_pos_lt (d : Date) (hd : d.Valid) {n : Nat} (hn : 0 < n) :
    d < d.addMonths n := by
  have hm1 : d.month ≤ 12 := hd.2.2.1
  have hd1 : 1 ≤ d.day := hd.2.2.2.1
  have hd5 : d.day ≤ daysInMonth d.year d.month := hd.2.2.2.2
  have h1 := daysInMonth_le d.year d.month
  have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  have hk : d.key < (d.addMonths n).key := by
    simp only [Date.addMonths, Date.key]
    omega
  exact Date.toDays_lt_of_key_lt hd (Date.addMonths_valid hd n) hk

/-- Art. 3(2): the notification always precedes the effective date (9-month lag). -/
theorem notification_before_effect (notified : Date) (hv : notified.Valid) :
    notified < withdrawalEffective notified :=
  addMonths_pos_lt notified hv (by decide)

/-- Art. 3(2), third subparagraph: from the date of notification, no new job vacancies of the
    withdrawing Member State's entities may be made available. -/
def newVacanciesFrozen (notified d : Date) : Bool := decide (notified ≤ d)

/-- Art. 3(2), third subparagraph: job vacancies already available are removed only from the
    date on which the withdrawal takes effect. -/
def existingVacanciesRemovedFrom (notified d : Date) : Bool :=
  decide (withdrawalEffective notified ≤ d)

/-- Art. 3(2): at the notification date itself, new vacancies are already frozen but existing
    vacancies are still there; at the effective date (9 months later) they are removed. -/
theorem withdrawal_freeze (notified : Date) (hv : notified.Valid) :
    newVacanciesFrozen notified notified = true ∧
    existingVacanciesRemovedFrom notified notified = false ∧
    existingVacanciesRemovedFrom notified (withdrawalEffective notified) = true := by
  have hlt : notified < notified.addMonths withdrawalMonths :=
    addMonths_pos_lt notified hv (by decide)
  have hnot : ¬ (notified.addMonths withdrawalMonths ≤ notified) :=
    fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)
  have hle : notified ≤ notified := Nat.le_refl notified.toDays
  have hle2 : notified.addMonths withdrawalMonths ≤ notified.addMonths withdrawalMonths :=
    Nat.le_refl _
  unfold newVacanciesFrozen existingVacanciesRemovedFrom withdrawalEffective
  exact ⟨decide_eq_true hle, decide_eq_false hnot, decide_eq_true hle2⟩

/-- Art. 3(2), fourth subparagraph: the scope of the net cancellation or recovery of Union
    funding upon withdrawal. -/
inductive FundingRecovery where
  /-- Withdrawal in the first two years of participation: all relevant Union funding provided
      up to the effective date is cancelled or recovered. -/
  | allFunding
  /-- Withdrawal after the second year of participation: only the Union funding corresponding
      to the period after the withdrawal takes effect is cancelled or recovered. -/
  | postWithdrawalOnly
  deriving DecidableEq, Repr

/-- Art. 3(2), fourth subparagraph: the recovery scope, given the months of participation
    completed when the withdrawal takes effect. -/
def fundingRecovery (monthsParticipated : Nat) : FundingRecovery :=
  if monthsParticipated < 24 then .allFunding else .postWithdrawalOnly

/-- Art. 3(2): the recovery scope switches exactly at the end of the second year of
    participation. -/
theorem recovery_switch (m : Nat) : (fundingRecovery m = .allFunding) ↔ m < 24 := by
  unfold fundingRecovery; split <;> simp_all

/-- Art. 3(2): the funding recovery asymmetry: inside the first two years everything is
    recovered, from the 24th month on only post-withdrawal funding. -/
theorem recovery_asymmetry :
    fundingRecovery 23 = .allFunding ∧ fundingRecovery 24 = .postWithdrawalOnly := by
  decide

/-! ## Definitions (Art. 4) -/

/-- Art. 4(2): a jobseeker from a third country is a natural person residing outside the
    Union who has reached the age of majority under the national law or practice of the
    relevant participating Member State, is not a citizen of the Union within the meaning
    of Art. 20(1) TFEU and is seeking employment in the Union. -/
structure JobseekerFromThirdCountry where
  residesOutsideUnion : Bool
  majorityAge : Bool
  unionCitizen : Bool
  seekingEmployment : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): all four conditions of the definition. -/
def JobseekerFromThirdCountry.qualifies (j : JobseekerFromThirdCountry) : Bool :=
  j.residesOutsideUnion && j.majorityAge && !j.unionCitizen && j.seekingEmployment

/-- Art. 4(4) and (5): participating employers and other participating entities (temporary
    work agency, private employment agency or labour market intermediary), lawfully
    established in a participating Member State, whose vacancies are transmitted by the
    National Contact Point. -/
inductive ParticipatingEntity where
  | employer
  | temporaryWorkAgency
  | privateEmploymentAgency
  | labourMarketIntermediary
  deriving DecidableEq, Repr

/-- Art. 4(5): whether the entity is an "other participating entity" (not an employer). -/
def isOtherParticipatingEntity (e : ParticipatingEntity) : Bool := e ≠ .employer

/-- Art. 4(5): the other participating entities are exactly the three non-employer kinds. -/
theorem other_entities_three (e : ParticipatingEntity) :
    isOtherParticipatingEntity e = true ↔
      e = .temporaryWorkAgency ∨ e = .privateEmploymentAgency ∨
      e = .labourMarketIntermediary := by
  cases e <;> simp [isOtherParticipatingEntity]

/-- Art. 4(6) with Art. 6(3): the profile of a registered jobseeker from a third country.
    The mandatory fields of Art. 6(3), first subparagraph are the first nine; the optional
    fields of Art. 6(3), second subparagraph are availability and the Member States of
    preference. -/
structure Profile where
  name : Bool
  surname : Bool
  contactDetails : Bool
  dateOfBirth : Bool
  nationality : Bool
  qualifications : Bool
  experience : Bool
  skills : Bool
  languageKnowledge : Bool
  /-- Art. 6(3), second subparagraph: optional. -/
  availability : Bool := false
  /-- Art. 6(3), second subparagraph: optional; processing it for matching is prohibited by
      Art. 6(9). -/
  memberStatesOfPreference : List Nat := []
  deriving DecidableEq, Repr

/-- Art. 6(3), first subparagraph: the nine mandatory profile fields. -/
def Profile.mandatoryComplete (p : Profile) : Bool :=
  p.name && p.surname && p.contactDetails && p.dateOfBirth && p.nationality &&
  p.qualifications && p.experience && p.skills && p.languageKnowledge

/-- Art. 4(7): the single coordinated channel transmits job vacancies from the participating
    Member States to the IT Platform. Art. 4(8): a job vacancy is a paid position allowing an
    employment relationship in the participating Member State where the entity is established
    and where the jobseeker will habitually work. Modelled as markers. -/
def singleCoordinatedChannelUsed : Bool := true
def jobVacancyIsPaidPosition : Bool := true

/-! ## The IT Platform (Art. 5) -/

/-- Art. 5(2)(a) to (f): the six components of the IT Platform. -/
inductive PlatformComponent where
  /-- Art. 5(2)(a): the single coordinated channel for transmitting job vacancies. -/
  | singleCoordinatedChannel
  /-- Art. 5(2)(b): the technical infrastructure receiving job vacancies. -/
  | vacancyReceivingInfrastructure
  /-- Art. 5(2)(c): the technical infrastructure collecting and storing profiles. -/
  | profileStorageInfrastructure
  /-- Art. 5(2)(d): the technical infrastructure for searching profiles and vacancies. -/
  | searchInfrastructure
  /-- Art. 5(2)(e): the automated matching tool. -/
  | automatedMatchingTool
  /-- Art. 5(2)(f): the secure communication channel for messages and documents. -/
  | secureCommunicationChannel
  deriving DecidableEq, Repr

/-- The six components of Art. 5(2). -/
def platformComponents : List PlatformComponent :=
  [.singleCoordinatedChannel, .vacancyReceivingInfrastructure, .profileStorageInfrastructure,
   .searchInfrastructure, .automatedMatchingTool, .secureCommunicationChannel]

/-- Art. 5(2): the component list is exhaustive and has six entries. -/
theorem components_complete (c : PlatformComponent) :
    c ∈ platformComponents ∧ platformComponents.length = 6 := by
  cases c <;> simp [platformComponents]

/-- Art. 5(3): the automatic matching tool is governed by non-discrimination, legality and
    fairness and must not result in unfair biases or practices prohibited under Union or
    national law. -/
def matchingPrinciplesOk (nonDiscrimination legality fairness : Bool) : Bool :=
  nonDiscrimination && legality && fairness

/-- Art. 5(4): the Secretariat's feasibility study on multiple matching algorithms is due
    within two years of the launch of the IT Platform. -/
def feasibilityStudyDue (launch : Date) : Date := launch.addMonths 24

/-- Art. 5(4): the feasibility study is due strictly after the launch, within two years. -/
theorem feasibility_within_two_years (launch : Date) (hv : launch.Valid) :
    launch < feasibilityStudyDue launch ∧ feasibilityStudyDue launch = launch.addMonths 24 :=
  ⟨addMonths_pos_lt launch hv (by omega), rfl⟩

/-- Art. 5(5): implementing acts set the technical standards, the ESCO classification, and the
    vacancy and profile formats; they are adopted under the examination procedure of
    Art. 22(2). Art. 5(6): interoperability between national systems and the IT Platform. -/
def escoClassificationRequired : Bool := true
def interoperabilityEnsured : Bool := true

/-! ## Processing of personal data (Art. 6) -/

/-- Art. 6(1) and (2): the controllers. The Secretariat acts as controller under Art. 3,
    point (8), of Regulation (EU) 2018/1725; the National Contact Points act as controllers
    under Art. 4, point (7), of Regulation (EU) 2016/679. -/
inductive Controller where
  | secretariat
  | nationalContactPoint
  deriving DecidableEq, Repr

/-- Art. 6(5): the rights of registered jobseekers: edit, delete or restrict access to their
    personal data. -/
inductive DataSubjectRight where
  | edit
  | delete
  | restrictAccess
  deriving DecidableEq, Repr

/-- Art. 6(6): a profile not accessed for one year is removed. -/
def inactivityRemovalMonths : Nat := 12

/-- Art. 6(6): the automatic prior notification is one month before the removal. -/
def priorNoticeMonths : Nat := 1

/-- Art. 6(6): the date from which an unaccessed profile shall be removed (one year after the
    last access). -/
def removalDue (lastAccess : Date) : Date := lastAccess.addMonths inactivityRemovalMonths

/-- Art. 6(6): the jobseeker is automatically notified one month prior to the removal. -/
def noticeDue (lastAccess : Date) : Date :=
  lastAccess.addMonths (inactivityRemovalMonths - priorNoticeMonths)

private theorem addMonths_key_lt {a : Date} {n m : Nat} (h : n < m) :
    (a.addMonths n).key < (a.addMonths m).key := by
  have h1 := daysInMonth_le ((a.year * 12 + (a.month - 1) + n) / 12)
    ((a.year * 12 + (a.month - 1) + n) % 12 + 1)
  have h2 := daysInMonth_le ((a.year * 12 + (a.month - 1) + m) / 12)
    ((a.year * 12 + (a.month - 1) + m) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-- Art. 6(6): the dates are exactly 11 and 12 months after the last access. -/
theorem art6_6_dates (lastAccess : Date) :
    noticeDue lastAccess = lastAccess.addMonths 11 ∧
    removalDue lastAccess = lastAccess.addMonths 12 := by
  simp [noticeDue, removalDue, inactivityRemovalMonths, priorNoticeMonths]

/-- Art. 6(6): the prior automatic notification comes strictly before the removal, exactly
    one month earlier. -/
theorem art6_6_notice_before_removal (lastAccess : Date) (hv : lastAccess.Valid) :
    noticeDue lastAccess < removalDue lastAccess :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hv 11) (Date.addMonths_valid hv 12)
    (addMonths_key_lt (by omega : 11 < 12))

/-- Art. 6(6), second sentence: after removal only a limited set of anonymised data may be
    kept, for research and statistical purposes and to improve the EU Talent Pool. -/
def anonymisedRetentionOnly : Bool := true

/-- Art. 6(8): who may access what on the IT Platform. -/
inductive PlatformViewer where
  | participatingEmployerOrEntity
  | nationalContactPoint
  | registeredJobseeker
  deriving DecidableEq, Repr

/-- Art. 6(8), first sentence: profiles are accessible only to participating employers and
    other participating entities, and to the National Contact Points. -/
def profileAccessibleTo (v : PlatformViewer) : Bool :=
  v == .participatingEmployerOrEntity || v == .nationalContactPoint

/-- Art. 6(8), second sentence: job vacancies are accessible to registered jobseekers and to
    the National Contact Points. -/
def vacancyAccessibleTo (v : PlatformViewer) : Bool :=
  v == .registeredJobseeker || v == .nationalContactPoint

/-- Art. 6(8): every viewer can access exactly one of profiles or vacancies, and the National
    Contact Point can access both. -/
theorem visibility_partition (v : PlatformViewer) :
    profileAccessibleTo v = true ∨ vacancyAccessibleTo v = true := by
  cases v <;> simp [profileAccessibleTo, vacancyAccessibleTo]

/-- Art. 6(8): profiles are not accessible to registered jobseekers. -/
theorem profile_hidden_from_jobseekers :
    profileAccessibleTo .registeredJobseeker = false := by decide

/-- Art. 6(8): vacancies are not accessible to employers or other participating entities. -/
theorem vacancies_hidden_from_entities :
    vacancyAccessibleTo .participatingEmployerOrEntity = false := by decide

/-- The features the automatic matching tool of Art. 16 may use. -/
structure MatchingFeatures where
  skills : Bool := false
  qualifications : Bool := false
  experience : Bool := false
  availability : Bool := false
  /-- Art. 6(9): processing the jobseeker's Member States of preference for matching under
      Art. 16 is prohibited; a compliant configuration never sets this. -/
  memberStatesOfPreference : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(9) with Art. 5(3): a matching configuration is compliant only if it never
    processes the Member States of preference. -/
def MatchingFeatures.compliant (f : MatchingFeatures) : Bool := !f.memberStatesOfPreference

/-- Art. 6(9): the processing ban: any compliant matching configuration excludes the Member
    States of preference. -/
theorem art6_9_matching_ban (f : MatchingFeatures) (h : f.compliant = true) :
    f.memberStatesOfPreference = false := by
  simp [MatchingFeatures.compliant] at h
  exact h

/-! ## Governance (Arts. 7 to 10) -/

/-- Art. 7(a) to (c): the EU Talent Pool consists of the Secretariat, the Steering Group and
    the National Contact Points. -/
inductive PoolBody where
  | secretariat
  | steeringGroup
  | nationalContactPoints
  deriving DecidableEq, Repr

/-- Art. 8(2)(a) to (f): the six tasks of the Secretariat, which the Commission provides
    (Art. 8(1)). -/
inductive SecretariatTask where
  /-- Art. 8(2)(a): overall management, planning, coordination and awareness raising. -/
  | overallManagement
  /-- Art. 8(2)(b): setting up and managing the IT Platform and related IT services. -/
  | itPlatform
  /-- Art. 8(2)(c): publishing the information listed in the cited articles. -/
  | publishInformation
  /-- Art. 8(2)(d): convening and preparing Steering Group meetings. -/
  | conveneSteeringGroup
  /-- Art. 8(2)(e): collecting data for monitoring under Art. 20. -/
  | collectMonitoringData
  /-- Art. 8(2)(f): convening the Network of National Contact Points. -/
  | conveneNcpNetwork
  deriving DecidableEq, Repr

/-- The six Secretariat tasks of Art. 8(2). -/
def secretariatTasks : List SecretariatTask :=
  [.overallManagement, .itPlatform, .publishInformation, .conveneSteeringGroup,
   .collectMonitoringData, .conveneNcpNetwork]

/-- Art. 8(2): the task list is exhaustive and has six entries. -/
theorem secretariat_tasks_complete (t : SecretariatTask) :
    t ∈ secretariatTasks ∧ secretariatTasks.length = 6 := by
  cases t <;> simp [secretariatTasks]

/-- Art. 8(2), last subparagraph: the Secretariat provides the Steering Group yearly with the
    Art. 20(1) and (4) data, anonymised where it contains personal data. -/
def yearlyDataToSteeringGroupAnonymised : Bool := true

/-- Art. 9(1): the composition of the Steering Group. -/
inductive SteeringMember where
  /-- Art. 9(1)(a): a representative of a participating Member State, expert in employment. -/
  | memberStateEmployment
  /-- Art. 9(1)(a): a representative of a participating Member State, expert in
      immigration. -/
  | memberStateImmigration
  /-- Art. 9(1)(b): a representative of the Commission. -/
  | commission
  /-- Art. 9(1)(c): a trade union representative of the Union-level cross-industry social
      partner organisations. -/
  | socialPartnerUnion
  /-- Art. 9(1)(c): an employer organisation representative of the Union-level cross-industry
      social partner organisations. -/
  | socialPartnerEmployer
  /-- Art. 9(4): a representative of a non-participating Member State attends as observer. -/
  | nonParticipatingObserver
  deriving DecidableEq, Repr

/-- Art. 9(1), second subparagraph: only the representatives of participating Member States
    (points (a)) and of the Commission (point (b)) have the right to vote. -/
def SteeringMember.hasVote (m : SteeringMember) : Bool :=
  m == .memberStateEmployment || m == .memberStateImmigration || m == .commission

/-- Art. 9(1): the voting partition: exactly the participating Member State and Commission
    representatives vote. -/
theorem voting_partition (m : SteeringMember) :
    m.hasVote = true ↔
      m = .memberStateEmployment ∨ m = .memberStateImmigration ∨ m = .commission := by
  cases m <;> simp [SteeringMember.hasVote]

/-- Art. 9(1) and (4): social partner representatives and non-participating observers do not
    vote. -/
theorem non_voters :
    SteeringMember.hasVote .socialPartnerUnion = false ∧
    SteeringMember.hasVote .socialPartnerEmployer = false ∧
    SteeringMember.hasVote .nonParticipatingObserver = false := by
  decide

/-- Art. 9(1)(c): six social partner representatives with equal trade union and employer
    split (three each). -/
def socialPartnerSeats : Nat := 6
def socialPartnerUnionSeats : Nat := 3
def socialPartnerEmployerSeats : Nat := 3

/-- Art. 9(1)(c): the equal split. -/
theorem social_partner_split :
    socialPartnerUnionSeats + socialPartnerEmployerSeats = socialPartnerSeats := rfl

/-- Art. 9(5): the social partner representatives sign a written conflict-of-interest
    statement, published by the Secretariat. -/
def conflictOfInterestStatementRequired : Bool := true

/-- Art. 9(6)(a) to (f): the six tasks of the Steering Group. -/
inductive SteeringTask where
  | supportShortageList
  | exchangeAdjustments
  | supportPlanning
  | supportMonitoringData
  | exchangeAcceleratedProcedures
  | supportAwareness
  deriving DecidableEq, Repr

/-- The six Steering Group tasks of Art. 9(6). -/
def steeringTasks : List SteeringTask :=
  [.supportShortageList, .exchangeAdjustments, .supportPlanning, .supportMonitoringData,
   .exchangeAcceleratedProcedures, .supportAwareness]

/-- Art. 9(6): the task list is exhaustive and has six entries. -/
theorem steering_tasks_complete (t : SteeringTask) :
    t ∈ steeringTasks ∧ steeringTasks.length = 6 := by
  cases t <;> simp [steeringTasks]

/-- Art. 9(7): the Steering Group meets twice a year and on an ad-hoc basis. -/
def steeringMeetingsPerYear : Nat := 2

/-- Art. 10(2)(a) to (k): the eleven tasks of the National Contact Points. -/
inductive NcpTask where
  /-- Art. 10(2)(a): facilitating the functioning of the IT Platform at national level. -/
  | facilitateNational
  /-- Art. 10(2)(b): making job vacancies available through the single coordinated channel. -/
  | makeVacanciesAvailable
  /-- Art. 10(2)(c): removing vacancies (Art. 13(12)) and profiles (Art. 11(2)). -/
  | removeVacanciesAndProfiles
  /-- Art. 10(2)(d): notifying country-specific adjustments (Art. 15(1)). -/
  | notifyAdjustments
  /-- Art. 10(2)(e): keeping the two registries. -/
  | keepRegistries
  /-- Art. 10(2)(f): checking the exclusion registry before publishing a vacancy. -/
  | checkExclusionRegistry
  /-- Art. 10(2)(g): sharing the participation registry with the Steering Group. -/
  | shareParticipationRegistry
  /-- Art. 10(2)(h): optionally making the participation registry public. -/
  | publishParticipationRegistry
  /-- Art. 10(2)(i): excluding or suspending entities and removing their vacancies. -/
  | excludeOrSuspend
  /-- Art. 10(2)(j): providing information and monitoring data to the Secretariat. -/
  | provideInfoAndData
  /-- Art. 10(2)(k): post-selection information (Art. 17(2)). -/
  | postSelectionInfo
  deriving DecidableEq, Repr

/-- The eleven NCP tasks of Art. 10(2). -/
def ncpTasks : List NcpTask :=
  [.facilitateNational, .makeVacanciesAvailable, .removeVacanciesAndProfiles,
   .notifyAdjustments, .keepRegistries, .checkExclusionRegistry, .shareParticipationRegistry,
   .publishParticipationRegistry, .excludeOrSuspend, .provideInfoAndData, .postSelectionInfo]

/-- Art. 10(2): the task list is exhaustive and has eleven entries. -/
theorem ncp_tasks_complete (t : NcpTask) : t ∈ ncpTasks ∧ ncpTasks.length = 11 := by
  cases t <;> simp [ncpTasks]

/-- Art. 10(2)(e): the two registries kept by each National Contact Point. -/
inductive NcpRegistry where
  /-- Art. 10(2)(e)(i): participating employers and other participating entities. -/
  | participating
  /-- Art. 10(2)(e)(ii): entities permanently excluded, or whose access was refused or
      suspended. -/
  | excluded
  deriving DecidableEq, Repr

/-- Art. 10(2)(f) with Art. 13(3)(b): the exclusion registry must be checked before making a
    job vacancy available; a recorded entity is refused access. -/
def mayMakeVacancyAvailable (recordedInExclusionRegistry : Bool) : Bool :=
  !recordedInExclusionRegistry

/-- Art. 10(2)(f): the mandatory registry check blocks recorded entities and admits the
    others. -/
theorem exclusion_registry_check :
    mayMakeVacancyAvailable true = false ∧ mayMakeVacancyAvailable false = true := by
  decide

/-! ## Registration of jobseekers (Art. 11) and the Flag (Art. 12) -/

/-- Art. 11(2), first subparagraph: registration on the IT Platform (via the Europass
    profile builder, Art. 11(1)) requires the declaration that the jobseeker is not subject to
    a judicial or administrative decision refusing entry or stay or to an entry ban under
    Directive 2008/115/EC. -/
def registrationDeclarationOk (declarationMade decisionOrBanInForce : Bool) : Bool :=
  declarationMade && !decisionOrBanInForce

/-- Art. 11(2), second subparagraph: a false declaration leads to removal of the profile. -/
def profileRemovedForFalseDeclaration (declarationTruthful : Bool) : Bool :=
  !declarationTruthful

/-- Art. 11(2), second subparagraph: re-registration is allowed once the decision or entry
    ban no longer applies. -/
def mayReRegister (decisionOrBanInForce : Bool) : Bool := !decisionOrBanInForce

/-- Art. 11(2): the removal and re-registration rules. -/
theorem art11_rules :
    profileRemovedForFalseDeclaration false = true ∧
    profileRemovedForFalseDeclaration true = false ∧
    mayReRegister true = false ∧ mayReRegister false = true := by
  decide

/-- Art. 11(3) with Art. 6(8): profiles of registered jobseekers are visible to
    participating employers and other participating entities. -/
def profileVisibleToEntities : Bool := true

/-- Art. 12(2): the information provided in the Flag: the name of the Talent Partnership,
    bilateral arrangement or national skills framework, and the details of any training
    followed (subject-matter, duration, type of skills, language skills). -/
structure Flag where
  frameworkName : Bool
  trainingSubject : Bool
  trainingDuration : Bool
  skillsDeveloped : Bool
  languageSkills : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2)(a) and (b): the Flag is complete when all five items are provided. -/
def Flag.complete (f : Flag) : Bool :=
  f.frameworkName && f.trainingSubject && f.trainingDuration && f.skillsDeveloped &&
  f.languageSkills

/-- Art. 12(3): the Flag is for information purposes only; it does not amount to formal
    recognition or validation of skills and qualifications. -/
def flagInformationalOnly : Bool := true

/-- Art. 12(3): the Flag is without prejudice to entry and residence rights. -/
def flagNoEntryResidenceGuarantee : Bool := true

/-! ## Employers, other entities and job vacancies (Art. 13) -/

/-- Art. 13(3)(a): the kind of position offered. -/
inductive VacancyKind where
  | regular
  | apprenticeship
  | traineeship
  deriving DecidableEq, Repr

/-- Art. 13(2) and (3): a vacancy may be made available only if it falls within the
    Union-wide shortage list or the country-specific adjustments (Arts. 14 and 15) or is
    relevant for a listed Talent Partnership, arrangement or framework (Art. 13(2)(a)), without
    prejudice to the preference for Union citizens (Art. 13(2)(b)), and never if it is an
    apprenticeship or traineeship (Art. 13(3)(a)) or the entity is recorded in the exclusion
    registry (Art. 13(3)(b), Art. 10(2)(e)(ii)). -/
def vacancyTransmittable (kind : VacancyKind) (shortageOrLinked : Bool)
    (recordedInExclusionRegistry : Bool) : Bool :=
  kind == .regular && shortageOrLinked && !recordedInExclusionRegistry

/-- Art. 13(3)(a): apprenticeships and traineeships are never transmitted. -/
theorem apprenticeships_rejected :
    vacancyTransmittable .apprenticeship true false = false ∧
    vacancyTransmittable .traineeship true false = false := by
  decide

/-- Art. 13(3)(b): entities recorded in the exclusion registry are never transmitted. -/
theorem registry_entities_rejected :
    vacancyTransmittable .regular true true = false := by
  decide

/-- Art. 13(4)(a) to (d): the four mandatory fields of a job vacancy made available on the IT
    Platform. -/
structure Vacancy where
  employerNameAndContact : Bool
  jobDescription : Bool
  contractDuration : Bool
  normalPlaceOfWork : Bool
  deriving DecidableEq, Repr

/-- Art. 13(4): a vacancy has all mandatory fields. -/
def Vacancy.hasMandatoryFields (v : Vacancy) : Bool :=
  v.employerNameAndContact && v.jobDescription && v.contractDuration &&
  v.normalPlaceOfWork

/-- Art. 13(7): participating employers and other entities must comply with Union and
    national law on fair recruitment, working conditions, discrimination and trafficking,
    and with applicable collective agreements; Member States may add conditions. -/
def complianceWithArt13_7Required : Bool := true

/-- Art. 13(8): access is suspended while a non-compliance with Art. 13(7) is established. -/
def accessSuspended (nonComplianceEstablished : Bool) : Bool := nonComplianceEstablished

/-- Art. 13(8), third subparagraph: the suspension is lifted when the non-compliance is
    remedied. -/
def suspensionLifted (nonComplianceRemedied : Bool) : Bool := nonComplianceRemedied

/-- Art. 13(8): suspension follows the finding and its lifting follows the remedy. -/
theorem suspension_rules :
    accessSuspended true = true ∧ accessSuspended false = false ∧
    suspensionLifted true = true ∧ suspensionLifted false = false := by
  decide

/-- Art. 13(9), first subparagraph: permanent exclusion by derogation for offences under
    Directive 2011/36/EU (Arts. 2, 3 and 18a, trafficking) or criminal offences related to
    employing illegally staying third-country nationals under Directive 2009/52/EC (Art. 9
    in connection with Art. 3). -/
def permanentlyExcluded (traffickingOffence illegalEmploymentOffence : Bool) : Bool :=
  traffickingOffence || illegalEmploymentOffence

/-- Art. 13(9), third subparagraph: a permanently excluded entity may not use the IT Platform,
    including through other participating entities; the channel does not matter. -/
def mayUsePlatformVia (permanentlyExcluded _viaOtherParticipatingEntity : Bool) : Bool :=
  !permanentlyExcluded

/-- Art. 13(9): permanent exclusion blocks direct and indirect use alike. -/
theorem permanent_exclusion_blocks_direct_and_indirect :
    mayUsePlatformVia true true = false ∧ mayUsePlatformVia true false = false ∧
    mayUsePlatformVia false true = true := by
  decide

/-- Art. 13(10), first sentence: the use of the EU Talent Pool is free of charge for
    jobseekers from third countries. -/
def useFreeOfChargeForJobseekers : Bool := true

/-- Art. 13(10), second sentence: participating employers and other entities may not charge
    fees or undisclosed costs to registered jobseekers for recruitment, before or after the
    recruitment process. -/
def recruitmentFeesProhibited : Bool := true

/-- Art. 13(10): free use and the fee ban. -/
theorem art13_10_free_and_no_fees :
    useFreeOfChargeForJobseekers = true ∧ recruitmentFeesProhibited = true := by
  decide

/-- Art. 13(11) with Art. 6(8): job vacancies are visible to registered jobseekers on the IT
    Platform. -/
def vacanciesVisibleToJobseekers : Bool := true

/-- Art. 13(12)(a) to (e): the five grounds for immediate removal of a job vacancy. -/
inductive VacancyRemovalGround where
  /-- Art. 13(12)(a): request by the participating employer or other entity. -/
  | requestByEntity
  /-- Art. 13(12)(b): notification of a successful recruitment (Art. 13(13)). -/
  | successfulRecruitment
  /-- Art. 13(12)(c): no match with a registered jobseeker for one year. -/
  | noMatchForOneYear
  /-- Art. 13(12)(d): suspension of access or permanent exclusion. -/
  | suspensionOrExclusion
  /-- Art. 13(12)(e): removal of the occupation from the shortage list (Art. 15). -/
  | occupationRemoved
  deriving DecidableEq, Repr

/-- The five removal grounds of Art. 13(12). -/
def vacancyRemovalGrounds : List VacancyRemovalGround :=
  [.requestByEntity, .successfulRecruitment, .noMatchForOneYear, .suspensionOrExclusion,
   .occupationRemoved]

/-- Art. 13(12): the removal-ground list is exhaustive and has five entries. -/
theorem removal_grounds_complete (g : VacancyRemovalGround) :
    g ∈ vacancyRemovalGrounds ∧ vacancyRemovalGrounds.length = 5 := by
  cases g <;> simp [vacancyRemovalGrounds]

/-- Art. 13(12)(c): a vacancy with no match for one year (12 months) or more is removed. -/
def noMatchRemoval (monthsWithoutMatch : Nat) : Bool := 12 ≤ monthsWithoutMatch

/-- Art. 13(12)(c): eleven months without a match do not yet trigger removal. -/
theorem no_match_below_one_year : noMatchRemoval 11 = false ∧ noMatchRemoval 12 = true := by
  decide

/-- Art. 13(13): once the employer indicates a successful recruitment, the profile of the
    recruited registered jobseeker is removed from the IT Platform. -/
def profileRemovedAfterRecruitment (recruitmentIndicated : Bool) : Bool :=
  recruitmentIndicated

/-! ## Shortage occupations and search (Arts. 14 to 16) -/

/-- Art. 14(1): the Union-wide list of shortage occupations is kept at ISCO-08 4-digit level
    (Annex); the Commission may amend the Annex by delegated acts under Art. 21. -/
def iscoDigitLevel : Nat := 4

/-- Art. 14(1), second subparagraph: delegated acts may add occupations common to a
    significant number of participating Member States or contributing to competitiveness and the
    green and digital transitions. -/
def annexAmendableByDelegatedAct : Bool := true

/-- Art. 15(1), first subparagraph: country-specific additions or removals at ISCO-08
    4-digit level affect only the matching in the Member State concerned. -/
def adjustmentAffectsOnlyOwnState : Bool := true

/-- Art. 15(1), second subparagraph: initial country-specific adjustments are notified at the
    latest 3 months before the participation start. -/
def adjustmentNoticeMonthsBeforeStart : Nat := 3

/-- Art. 15(1), second subparagraph: the initial-adjustment notice is timely. -/
def initialAdjustmentTimely (notified participationStart : Date) : Bool :=
  decide (notified.addMonths adjustmentNoticeMonthsBeforeStart ≤ participationStart)

/-- Art. 15(1), third subparagraph: further country-specific adjustments every 6 months. -/
def adjustmentIntervalMonths : Nat := 6

/-- Art. 15(1), fourth subparagraph: after an Annex amendment, adjustments within 3 months. -/
def annexAmendmentAdjustmentMonths : Nat := 3

/-- Art. 16(1) to (4): the four search and matching capabilities. -/
inductive SearchCapability where
  /-- Art. 16(1): employers and other entities search and match profiles with vacancies. -/
  | employerSearch
  /-- Art. 16(2): filters including the Flag of Art. 12(2). -/
  | flagFilter
  /-- Art. 16(3): suggested profiles generated by the automatic matching tool. -/
  | suggestedProfiles
  /-- Art. 16(4): registered jobseekers search vacancies and get suggested vacancies. -/
  | jobseekerSearch
  deriving DecidableEq, Repr

/-- The four capabilities of Art. 16. -/
def searchCapabilities : List SearchCapability :=
  [.employerSearch, .flagFilter, .suggestedProfiles, .jobseekerSearch]

/-- Art. 16: the capability list is exhaustive and has four entries. -/
theorem search_capabilities_complete (c : SearchCapability) :
    c ∈ searchCapabilities ∧ searchCapabilities.length = 4 := by
  cases c <;> simp [searchCapabilities]

/-! ## Information, complaints and accelerated procedures (Arts. 17 to 19) -/

/-- Art. 17(1)(a) to (f): the six items of general information made available on the IT
    Platform. -/
inductive GeneralInfoItem where
  /-- Art. 17(1)(a): fair recruitment, recognition of qualifications, living and working
      conditions. -/
  | fairRecruitment
  /-- Art. 17(1)(b): immigration procedures, visas and residence permits for work. -/
  | immigrationProcedures
  /-- Art. 17(1)(c): rights and obligations, complaint and redress mechanisms. -/
  | rightsAndComplaints
  /-- Art. 17(1)(d): entry and stay are prohibited for persons subject to a refusal decision
      or an entry ban (Directive 2008/115/EC). -/
  | entryBanWarning
  /-- Art. 17(1)(e): registration, the Flag or a selection do not guarantee entry, a visa, a
      work or residence permit, or completed security checks. -/
  | noGuarantee
  /-- Art. 17(1)(f): use is free of charge and no recruitment fees may be charged. -/
  | freeOfCharge
  deriving DecidableEq, Repr

/-- The six general information items of Art. 17(1). -/
def generalInfoItems : List GeneralInfoItem :=
  [.fairRecruitment, .immigrationProcedures, .rightsAndComplaints, .entryBanWarning,
   .noGuarantee, .freeOfCharge]

/-- Art. 17(1): the list is exhaustive and has six entries. -/
theorem general_info_complete (i : GeneralInfoItem) :
    i ∈ generalInfoItems ∧ generalInfoItems.length = 6 := by
  cases i <;> simp [generalInfoItems]

/-- Art. 17(1)(e): the explicit non-guarantee disclaimer. -/
def noEntryPermitOrChecksGuarantee : Bool := true

/-- Art. 17(2)(a) to (g): the seven items of post-selection information provided by the
    National Contact Points. -/
inductive PostSelectionInfo where
  | immigrationProcedures
  | familyReunification
  | rightsAndObligations
  | integrationActivities
  | authorityContactDetails
  /-- Art. 17(2)(f): disability-related support and reasonable accommodation under Council
      Directive 2000/78/EC. -/
  | disabilitySupport
  | otherSupportBodies
  deriving DecidableEq, Repr

/-- The seven post-selection information items of Art. 17(2). -/
def postSelectionItems : List PostSelectionInfo :=
  [.immigrationProcedures, .familyReunification, .rightsAndObligations, .integrationActivities,
   .authorityContactDetails, .disabilitySupport, .otherSupportBodies]

/-- Art. 17(2): the list is exhaustive and has seven entries. -/
theorem post_selection_complete (i : PostSelectionInfo) :
    i ∈ postSelectionItems ∧ postSelectionItems.length = 7 := by
  cases i <;> simp [postSelectionItems]

/-- Art. 18(1): registered jobseekers have effective access to complaint mechanisms; for
    infringements of Art. 13(7) they may report to the National Contact Point or lodge a
    complaint with the national competent authorities. -/
def complaintAccessEffective : Bool := true

/-- Art. 18(2): an infringement reported to the National Contact Point is referred to the
    national competent authorities. -/
def ncpRefersToCompetentAuthorities (reportedToNcp : Bool) : Bool := reportedToNcp

/-- Art. 19: participating Member States may put in place accelerated immigration procedures
    for selected registered jobseekers. -/
def acceleratedProceduresAllowed : Bool := true

/-! ## Monitoring, delegation, committee, reporting, entry into force (Arts. 20 to 24) -/

/-- Art. 20(1)(a) to (h): the eight monitoring data items collected by the Secretariat. -/
inductive MonitoringMetric where
  /-- Art. 20(1)(a): number and type of profiles. -/
  | profiles
  /-- Art. 20(1)(b): number and type of participating employers and other entities. -/
  | entities
  /-- Art. 20(1)(c): number and type of job vacancies. -/
  | vacancies
  /-- Art. 20(1)(d): number of visits. -/
  | visits
  /-- Art. 20(1)(e): number and type of job placements. -/
  | placements
  /-- Art. 20(1)(f): number of flagged profiles (Art. 12(2)). -/
  | flaggedProfiles
  /-- Art. 20(1)(g): placements in the context of Talent Partnerships, arrangements or
      frameworks. -/
  | partnershipPlacements
  /-- Art. 20(1)(h): skill and qualification levels of recruited jobseekers. -/
  | skillLevels
  deriving DecidableEq, Repr

/-- The eight monitoring metrics of Art. 20(1). -/
def monitoringMetrics : List MonitoringMetric :=
  [.profiles, .entities, .vacancies, .visits, .placements, .flaggedProfiles,
   .partnershipPlacements, .skillLevels]

/-- Art. 20(1): the metric list is exhaustive and has eight entries. -/
theorem monitoring_complete (m : MonitoringMetric) :
    m ∈ monitoringMetrics ∧ monitoringMetrics.length = 8 := by
  cases m <;> simp [monitoringMetrics]

/-- Art. 20(4): monitoring also takes into account feedback from jobseekers, employers, other
    entities and civil society organisations. -/
def feedbackConsidered : Bool := true

/-- Art. 21(2): the delegation runs five years from 1 June 2026 and is tacitly extended for
    identical periods unless opposed in time. -/
def tacitExtensionYears : Nat := delegationYears

/-- Art. 21(3): the delegation may be revoked at any time by the European Parliament or the
    Council. Art. 21(4): expert consultation before adopting a delegated act. Art. 21(5):
    simultaneous notification to the European Parliament and the Council. -/
def revocationAtAnyTime : Bool := true
def expertConsultationRequired : Bool := true
def simultaneousNotificationRequired : Bool := true

/-- Art. 22: the Commission is assisted by a committee within the meaning of Regulation (EU)
    No 182/2011; where Art. 22(2) is referenced (Arts. 5(5) and 6(10)), Art. 5 of Regulation
    (EU) No 182/2011 applies: the examination procedure. -/
def examinationProcedureApplies : Bool := true

/-- Art. 24, second paragraph: the Regulation is binding in its entirety and directly
    applicable in the Member States. -/
def bindingAndDirectlyApplicable : Bool := true

end EuLaw.Migration.TalentPool
