import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.SchengenBorders
import EuLawLean.Migration.FamilyReunification
import EuLawLean.Migration.LongTermResidents

/-!
# Directive (EU) 2016/801: students, researchers, trainees, volunteers, pupils and au pairs

Directive (EU) 2016/801 of the European Parliament and of the Council of 11 May 2016 on the
conditions of entry and residence of third-country nationals for the purposes of research,
studies, training, voluntary service, pupil exchange schemes or educational projects and au
pairing (recast), OJ L 132, 21.5.2016, p. 21, ELI <http://data.europa.eu/eli/dir/2016/801/oj>,
CELEX 32016L0801.

## Version used

Consolidated version 02016L0801-20211117 (CELLAR), which includes the only amending act
recorded by CELLAR, Directive (EU) 2021/1883 (M1, the recast EU Blue Card Directive), which
amended Art. 2(2)(g) (exclusion of applicants for highly qualified employment). The
consolidated text carries no recitals, so the territorial position of particular Member States
is not asserted here: Art. 41 speaks only of "the Member States bound by this Directive".
Whether further amending acts or pending proposals exist after 17 November 2021 was not checked
in this run beyond the CELLAR list of amending acts; no proposal is modelled.

## Case law (operative parts read on CELLAR in this run)

* C-949/19 (10 March 2021), point 2: Art. 34(5), read with Art. 47 of the Charter, requires an
  appeal procedure against refusals of a visa for the purpose of studies within the meaning of
  the Directive, which must at some stage guarantee a judicial appeal (`Remedy`).
* C-14/23 (29 July 2024): (1) a Member State that has not transposed Art. 20(2)(f) may still
  refuse a study application made without a genuine intention of studying, under the general
  principle prohibiting abusive practices (`abuseRoute`); (2) an action limited to annulment
  satisfies Art. 34(5) if a new decision can be adopted within a short period of time.
* C-299/23 (19 June 2025): Art. 34(5) does not require an urgent exceptional appeal, interim
  orders to issue the permit, or a power of the court to substitute its assessment; the
  conditions must still allow a new decision within a short period of time.
* C-525/23 (13 November 2025): Art. 7(1)(e) precludes a national practice requiring, for
  consistent statements, that the resources be shown to be income or assets, their legal basis,
  and their availability "on a permanent and unrestricted basis as if they were his or her own";
  primacy applies even where the requirement comes from binding supreme-court case law
  (`sufficient_ignores_ownership`).

## Checked figures and rules

* Art. 1: subject matter (entry and residence for more than 90 days; intra-EU mobility).
* Art. 2(1): researchers, students, trainees and European Voluntary Service volunteers are
  mandatory categories; pupils (exchange schemes or educational projects), other volunteers and
  au pairs are optional. Art. 2(2)(a) to (g): seven excluded groups.
* Art. 3: definitions of researcher (doctorate or degree giving access to doctoral programmes,
  selected by a research organisation), student (full-time main activity), first and second
  Member State, authorisation, family members (Art. 4(1) of Directive 2003/86).
* Art. 4(2): more favourable national provisions allowed for Art. 10(2)(a) and Arts. 18, 22 to
  26, 34 and 35.
* Art. 5(3): entitlement to an authorisation where all conditions are met.
* Art. 6: volumes of admission (Art. 79(5) TFEU) for persons in an employment relationship,
  except students.
* Art. 7: general conditions (travel document, parental authorisation for minors, sickness
  insurance, fee, sufficient resources on an individual examination); Art. 7(2) address; Art.
  7(3) reference amount; Art. 7(6) threat to public policy, security or health bars admission.
* Arts. 8 to 10: hosting agreement with the contents of Art. 10(2)(a) to (e) and optional Art.
  10(3); written undertaking ending at the latest six months after the hosting agreement ends
  (Art. 8(2)), or at the start of the job-search permit; exemptions for approved research
  organisations (Art. 8(3)); approval for at least five years, ban on reapplying of up to five
  years (Art. 9(2) and (3)); confirmation within two months of expiry (Art. 10(7)).
* Art. 11: acceptance by a higher education institution; optional fees, language and study
  costs; enrolment insurance presumption (Art. 11(2)); exemptions for approved institutions
  (Art. 11(3)).
* Art. 12: pupils within national age limits, acceptance, programme, responsibility,
  accommodation; reciprocity option (Art. 12(2)).
* Art. 13: training agreement (Art. 13(1)(a)(i) to (v)); degree within the two years preceding
  the application or ongoing studies (Art. 13(1)(b)); undertaking ending at the latest six
  months after the training agreement (Art. 13(4)).
* Art. 14: volunteer agreement, third-party insurance (not for the European Voluntary Service,
  Art. 14(3)), national age limits (Art. 14(2)).
* Art. 15: approval of other host entities (enables the 60-day period of Art. 34(2)).
* Art. 16: au pairs aged between 18 and 30, older only in exceptional cases if the Member State
  allows it (Art. 16(1)(b)); at most 25 hours of duties per week and at least one free day per
  week (Art. 16(5)); minimum pocket money (Art. 16(6)).
* Art. 17: the remarks "researcher", "student", "school pupil", "trainee", "volunteer", "au
  pair" and "researcher-mobility".
* Art. 18: researchers and students at least one year or the shorter agreement or studies;
  at least two years for programme (and, for students, inter-institution agreement) cases if
  Art. 7 is met for that period; pupils and au pairs at most one year; trainees at most six
  months, longer under national law; volunteers at most one year, longer under national law;
  au pair renewal once for at most six months; travel document cap (Art. 18(8)).
* Arts. 20 and 21: mandatory and optional grounds for rejection and withdrawal; Art. 7(6) is a
  mandatory ground for rejection but only an optional ground for withdrawal (Art. 21(1)(a) and
  21(4)); Art. 21(5) labour-market test on renewal, not for a researcher staying with the same
  host entity; Art. 21(6) change of institution for students.
* Art. 22: equal treatment under Art. 12 of Directive 2011/98 or for goods and services; family
  benefits may be refused to researchers authorised for six months or less (Art. 22(2)(b)).
* Art. 23: teaching by researchers, optional cap. Art. 24(3): student work cap not less than 15
  hours per week.
* Art. 25: job-search or entrepreneurship stay of at least nine months; degree requirement not
  above EQF level 7; application at least 30 days before expiry if required; genuine-chance check
  not before three months.
* Art. 26: family members of researchers: no prospects or waiting requirement (Art. 26(2)),
  integration measures only after the permit (Art. 26(3)), decision within 90 days (Art. 26(4)),
  permit ending with the researcher's authorisation (Art. 26(5)).
* Arts. 27 to 32: short-term mobility of researchers up to 180 days in any 360-day period per
  Member State (Art. 28(1)); objection within 30 days of the complete notification (Arts.
  28(7), 30(2), 31(7)); long-term mobility above 180 days, national maximum of at least 360 days,
  decision within 90 days, application at least 30 days in advance if required (Art. 29);
  students in programmes or agreements up to 360 days per Member State, otherwise a full
  application under Arts. 7 and 11 (Art. 31(1)); re-entry to the first Member State (Art.
  32(4)(b)).
* Art. 34: decision within 90 days of the complete application, 60 days for approved host
  entities (Arts. 9 and 15); suspension while information is awaited (Art. 34(3)); written
  reasons (Art. 34(4)); legal challenge (Art. 34(5)).
* Arts. 38 to 42: statistics from reference year 2019, due within six months of the end of the
  year; first report by 23 May 2023; transposition by 23 May 2018; repeal of Directives
  2004/114 and 2005/71 with effect from 24 May 2018; entry into force on the day following
  publication (22 May 2016).

## Assumptions

* Periods in days (Arts. 25(5), 26(4), 28(7), 29(2), 31(7), 34) are computed with Regulation
  1182/71 (`periodEnd`); "at least 30 days before" a date is counted back in calendar days
  without adjustment.
* Art. 34(3): the suspension extends the period by the number of days it lasted.
* Art. 28(1): "any 360-day period" is every window of 360 consecutive days, both ends counted;
  stays are given per second Member State (one list per State). Mobility stays reuse
  `SchengenBorders.Stay` with `underPermit` left `false` (it must stay `false` here).
* Art. 24(3): only an hourly weekly cap is modelled; the Directive gives no conversion for "the
  equivalent in days or months per year".
* Art. 16(1)(b): both age bounds are inclusive.
* Arts. 8(3) and 11(3): "one or more" is read as at least one allowed exemption.
* Art. 6: volumes may apply to all categories except students, and only to persons the Member
  State considers to be in an employment relationship.
* Art. 13(1)(b): "within the two years preceding the date of application" means a degree
  obtained no earlier than 24 calendar months before the application.
* Art. 14(2): national age limits are applied to volunteers outside the European Voluntary
  Service only.
* Art. 18: the floors are binding; the ceilings are the Directive's standard and may be relaxed
  by more favourable national law (Art. 4(2)), modelled by `moreFavourableValidity`. The
  programme floor of Art. 18(1) and (2) applies to researchers in programmes and to students in
  programmes or inter-institution agreements (one Boolean).
* Art. 26(2) lifts only the prospects test and the minimum period of residence of Directive
  2003/86 (its Art. 3(1) and Art. 8); the one-year permit validity of Art. 3(1) is kept.
* C-14/23: the abuse refusal without transposition of Art. 20(2)(f) is limited to students, as
  in the ruling.
* Directive 2003/109 bridge: researchers reside on an ordinary ground; students and pupils on
  the study ground of Art. 3(2)(a); au pairs on the temporary grounds of Art. 3(2)(e); trainees
  and volunteers are not mapped.
* Qualitative conditions (contents of agreements, programmes, intentions, host defaults) are
  Boolean inputs.
-/

namespace EuLaw.Migration.StudentsResearchers

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Migration.SchengenBorders (Stay presence cnt cnt_le cnt_sub cnt_mono_len
  cnt_presence_le)

/-! ## Dates (Arts. 38 to 42) -/

/-- Art. 42: publication in OJ L 132 of 21 May 2016. -/
def published : Date := ⟨2016, 5, 21⟩

/-- Art. 42: entry into force on the day following that of publication (22 May 2016). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 40(1): transposition by 23 May 2018 at the latest. -/
def transpositionDeadline : Date := ⟨2018, 5, 23⟩

/-- Art. 41: Directives 2004/114/EC and 2005/71/EC are repealed with effect from 24 May 2018. -/
def repealDate : Date := ⟨2018, 5, 24⟩

/-- Art. 41: whether this Directive, rather than Directives 2004/114 and 2005/71, governs on
    date `d` (for the Member States bound by it). -/
def recastApplies (d : Date) : Bool := decide (repealDate ≤ d)

/-- Art. 39: first Commission report by 23 May 2023. -/
def firstReportDate : Date := ⟨2023, 5, 23⟩

/-- Art. 38(2): the first reference year is 2019. -/
def firstReferenceYear : Nat := 2019

/-- Art. 38(2): statistics for reference year `y` are due within six months of its end. -/
def statisticsDue (y : Nat) : Date := (⟨y, 12, 31⟩ : Date).addMonths 6

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(1) and Art. 3(2) to (8): the purposes of admission. -/
inductive Category where
  /-- Art. 3(2): researcher. -/
  | researcher
  /-- Art. 3(3): student. -/
  | student
  /-- Art. 3(5): trainee. -/
  | trainee
  /-- Art. 3(6): volunteer in the European Voluntary Service. -/
  | volunteerEVS
  /-- Art. 3(6): volunteer in another voluntary service scheme (optional). -/
  | volunteerOther
  /-- Art. 3(4): school pupil in a pupil exchange scheme or educational project (optional). -/
  | schoolPupil
  /-- Art. 3(8): au pair (optional). -/
  | auPair
  deriving DecidableEq, Repr

/-- Art. 2(1), first sentence: the categories every Member State must admit. -/
def Category.mandatory : Category → Bool
  | .researcher | .student | .trainee | .volunteerEVS => true
  | _ => false

/-- Art. 2(2)(a) to (g): the persons to whom the Directive does not apply. -/
inductive Exclusion where
  /-- Art. 2(2)(a): international or temporary protection, sought or granted. -/
  | protection
  /-- Art. 2(2)(b): expulsion suspended for reasons of fact or law. -/
  | expulsionSuspended
  /-- Art. 2(2)(c): family member of a Union citizen who has exercised free movement. -/
  | unionFamily
  /-- Art. 2(2)(d): long-term resident status under Directive 2003/109. -/
  | longTermResident
  /-- Art. 2(2)(e): free movement rights equivalent to those of Union citizens by agreement. -/
  | equivalentFreeMovement
  /-- Art. 2(2)(f): trainee employee in an intra-corporate transfer (Directive 2014/66). -/
  | ictTrainee
  /-- Art. 2(2)(g), as amended by Directive 2021/1883: applicant for highly qualified
      employment. -/
  | highlyQualified
  deriving DecidableEq, Repr

/-- Arts. 7(1), 7(2), 8(2) and 11(1): items of evidence that Arts. 8(3) and 11(3) allow
    Member States to waive for approved host entities. -/
inductive Evidence where
  /-- Art. 7(1)(c): sickness insurance. -/
  | sickness
  /-- Art. 7(1)(d): fee paid. -/
  | fee
  /-- Art. 7(1)(e): sufficient resources. -/
  | resources
  /-- Art. 7(2): address. -/
  | address
  /-- Art. 8(2): written undertaking of the research organisation. -/
  | undertaking
  /-- Art. 11(1)(b): study fees paid. -/
  | studyFees
  /-- Art. 11(1)(c): knowledge of the language of the course. -/
  | language
  /-- Art. 11(1)(d): resources for the study costs. -/
  | studyCosts
  deriving DecidableEq, Repr

/-- Art. 8(3): the evidence that may be waived for approved research organisations. -/
def Evidence.researchWaivable : Evidence → Bool
  | .sickness | .fee | .resources | .address | .undertaking => true
  | _ => false

/-- Art. 11(3): the evidence that may be waived for approved higher education institutions. -/
def Evidence.studyWaivable : Evidence → Bool
  | .fee | .address | .studyFees | .language | .studyCosts => true
  | _ => false

/-- Arts. 6 and 20: grounds for rejecting an application. -/
inductive Ground where
  /-- Art. 20(1)(a): general or specific conditions not met (Art. 7, including Art. 7(6)). -/
  | conditionsNotMet
  /-- Art. 20(1)(b): documents fraudulently acquired, falsified or tampered with. -/
  | fraud
  /-- Art. 20(1)(c): admission only through approved host entities, host not approved. -/
  | hostNotApproved
  /-- Art. 20(2)(a): host failed its obligations on social security, tax or labour. -/
  | hostObligations
  /-- Art. 20(2)(b): terms of employment not met. -/
  | employmentTerms
  /-- Art. 20(2)(c): host sanctioned for undeclared work or illegal employment. -/
  | hostSanctioned
  /-- Art. 20(2)(d): host established mainly to facilitate entry. -/
  | shamHost
  /-- Art. 20(2)(e): host wound up or without economic activity. -/
  | hostInsolvent
  /-- Art. 20(2)(f): would reside for other purposes. -/
  | otherPurpose
  /-- Art. 20(3): post could be filled from the national or Union labour market. -/
  | labourMarket
  /-- Art. 6: volumes of admission reached. -/
  | volumes
  deriving DecidableEq, Repr

/-- Art. 20(1): the mandatory grounds. -/
def Ground.mandatory : Ground → Bool
  | .conditionsNotMet | .fraud | .hostNotApproved => true
  | _ => false

/-- Arts. 6 and 20: all grounds, in the order of the text. -/
def allGrounds : List Ground :=
  [.conditionsNotMet, .fraud, .hostNotApproved, .hostObligations, .employmentTerms,
   .hostSanctioned, .shamHost, .hostInsolvent, .otherPurpose, .labourMarket, .volumes]

/-! ## National law: the options left to Member States -/

/-- Arts. 2(1), 4(2) and 7 to 34: the national transposition, with the options and figures the
    Directive leaves to Member States. -/
structure NationalLaw where
  /-- Art. 2(1): the Directive is applied to pupils. -/
  pupils : Bool := false
  /-- Art. 2(1): the Directive is applied to volunteers outside the European Voluntary
      Service. -/
  otherVolunteers : Bool := false
  /-- Art. 2(1): the Directive is applied to au pairs. -/
  auPairs : Bool := false
  /-- Art. 7(1)(a): the travel document must cover the planned stay. -/
  travelDocMustCoverStay : Bool := false
  /-- Art. 7(1)(d): evidence that the fee was paid is required. -/
  requireFee : Bool := false
  /-- Art. 7(2): an address is required. -/
  requireAddress : Bool := false
  /-- Art. 9(1): approval procedure for research organisations. -/
  researchApproval : Bool := false
  /-- Art. 8(3): evidence waived for approved research organisations. -/
  researchExemptions : List Evidence := []
  /-- Art. 8(2): written undertaking of the research organisation required. -/
  requireResearchUndertaking : Bool := false
  /-- Art. 10(3)(a): legal relationship in the hosting agreement required. -/
  requireLegalRelationship : Bool := false
  /-- Art. 10(3)(b): working conditions in the hosting agreement required. -/
  requireWorkingConditions : Bool := false
  /-- Art. 15(1): approval procedure for the other host entities. -/
  otherApproval : Bool := false
  /-- Art. 11(3): evidence waived for approved higher education institutions. -/
  studentExemptions : List Evidence := []
  /-- Art. 11(1)(b): study fees paid. -/
  requireStudyFees : Bool := false
  /-- Art. 11(1)(c): language knowledge. -/
  requireLanguage : Bool := false
  /-- Art. 11(1)(d): resources for study costs. -/
  requireStudyCosts : Bool := false
  /-- Art. 12(1)(a): minimum age of pupils. -/
  pupilMinAge : Nat := 0
  /-- Art. 12(1)(a): maximum age of pupils. -/
  pupilMaxAge : Nat := 99
  /-- Art. 12(2): pupils only from countries offering reciprocity. -/
  pupilReciprocity : Bool := false
  /-- Art. 13(1)(c) to (f): the optional evidence for trainees is required. -/
  requireTraineeExtras : Bool := false
  /-- Art. 13(2): traineeship in the same field and level as the degree or studies. -/
  requireSameField : Bool := false
  /-- Art. 13(3): proof that the traineeship does not replace a job. -/
  requireNoJobReplacement : Bool := false
  /-- Art. 14(1)(b): evidence on accommodation by the host entity is required. -/
  requireVolunteerAccommodation : Bool := false
  /-- Art. 14(1)(d): evidence of a basic introduction to the Member State is required. -/
  requireVolunteerIntroduction : Bool := false
  /-- Art. 14(2): minimum age of volunteers. -/
  volunteerMinAge : Option Nat := none
  /-- Art. 14(2): maximum age of volunteers. -/
  volunteerMaxAge : Option Nat := none
  /-- Art. 16(1)(b): au pairs above 30 admitted in exceptional cases. -/
  auPairAgeException : Bool := false
  /-- Art. 16(2): language knowledge or qualifications of au pairs required. -/
  requireAuPairQualification : Bool := false
  /-- Art. 16(3): placement only through a mediating organisation. -/
  onlyViaMediator : Bool := false
  /-- Art. 16(4): host family of a different nationality and without family links. -/
  requireUnrelatedFamily : Bool := false
  /-- Art. 16(6): minimum weekly pocket money of au pairs, in cents. -/
  auPairMinPocketMoneyCents : Nat := 0
  /-- Art. 20(1)(c) and Art. 37(2)(b): admission only through approved host entities. -/
  onlyApprovedHosts : Bool := false
  /-- Art. 20(2) and (3) and Art. 6: the optional grounds transposed. -/
  optionalGroundsTransposed : List Ground := []
  /-- Art. 18(8): authorisation capped by the validity of the travel document. -/
  travelDocCap : Bool := false
  /-- Art. 18(6): validity for the whole of a traineeship longer than six months. -/
  longerTraineeValidity : Bool := false
  /-- Art. 18(7): validity for the whole of a voluntary service longer than one year. -/
  longerVolunteerValidity : Bool := false
  /-- Art. 4(2): more favourable validity periods than those of Art. 18. -/
  moreFavourableValidity : Bool := false
  /-- Art. 18(4): one renewal for pupils. -/
  pupilRenewal : Bool := false
  /-- Art. 18(5): one renewal of at most six months for au pairs. -/
  auPairRenewal : Bool := false
  /-- Art. 18(6): one renewal for trainees. -/
  traineeRenewal : Bool := false
  /-- Art. 23: maximum teaching hours per week of researchers. -/
  teachingCapHours : Option Nat := none
  /-- Art. 24(3): maximum working hours per week of students. -/
  studentWorkHoursPerWeek : Nat := 20
  /-- Art. 25(1): length of the job-search or entrepreneurship permit, in months. -/
  jobSearchMonths : Nat := 9
  /-- Art. 25(2): minimum EQF level of the degree. -/
  minDegreeEQF : Option Nat := none
  /-- Art. 25(5): days before expiry by which the job-search application must be made. -/
  jobSearchApplyDaysBefore : Option Nat := none
  /-- Art. 25(7): months after issue from which a genuine chance may be required. -/
  genuineChanceCheckMonths : Option Nat := none
  /-- Art. 29(1): maximum period of long-term mobility of researchers, in days. -/
  longTermMobilityMaxDays : Option Nat := none
  /-- Art. 29(2)(d)(ii) and (e): long-term mobility applications 30 days in advance. -/
  requireEarlyMobilityApplication : Bool := false
  deriving Repr

/-- Art. 2(1): the optional grounds a Member State has transposed (Art. 20(2), (3), Art. 6). -/
def NationalLaw.applies (l : NationalLaw) (g : Ground) : Bool :=
  l.optionalGroundsTransposed.contains g

/-- Arts. 8(3) and 11(3): where an approval procedure exists, at least one item (and only
    allowed items) is waived. -/
def NationalLaw.exemptionsOk (l : NationalLaw) : Bool :=
  (!l.researchApproval || l.researchExemptions.any Evidence.researchWaivable) &&
  l.researchExemptions.all Evidence.researchWaivable &&
  (!l.otherApproval || l.studentExemptions.any Evidence.studyWaivable) &&
  l.studentExemptions.all Evidence.studyWaivable

/-- Art. 25(1), (2), (5) and (7): the job-search options within their bounds (nine months
    at least; EQF level 7 at most; 30 days at most; three months at least). -/
def NationalLaw.jobSearchOk (l : NationalLaw) : Bool :=
  decide (9 ≤ l.jobSearchMonths) && l.minDegreeEQF.all (· ≤ 7) &&
  l.jobSearchApplyDaysBefore.all (· ≤ 30) && l.genuineChanceCheckMonths.all (3 ≤ ·)

/-- Arts. 8(3), 11(3), 24(3), 25 and 29(1): the national figures respect the Directive. -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  l.exemptionsOk && l.jobSearchOk && l.longTermMobilityMaxDays.all (360 ≤ ·) &&
  decide (15 ≤ l.studentWorkHoursPerWeek)

/-- Art. 2(1): whether the Member State applies the Directive to a category. -/
def Category.opened (l : NationalLaw) : Category → Bool
  | .schoolPupil => l.pupils
  | .volunteerOther => l.otherVolunteers
  | .auPair => l.auPairs
  | _ => true

/-! ## Facts of an application (Arts. 7 to 16) -/

/-- Art. 7(1)(e): kinds of resources listed in its second sentence (and own means). -/
inductive Source where
  /-- The applicant's own means. -/
  | own
  /-- A grant. -/
  | grant
  /-- A scholarship or fellowship. -/
  | scholarship
  /-- A valid work contract or binding job offer. -/
  | work
  /-- A financial undertaking by a pupil exchange organisation, host entity, voluntary
      service organisation, host family or au pair organisation. -/
  | undertaking
  deriving DecidableEq, Repr

/-- Art. 7(1)(e): one resource, with its amount over the planned stay in cents.
    `ownedPermanently` records whether it is income or an asset held permanently and without
    restriction as the applicant's own (the criterion rejected in C-525/23). -/
structure Resource where
  /-- The kind of resource. -/
  source : Source
  /-- Amount over the planned stay, in cents. -/
  amountCents : Nat
  /-- Held permanently and without restriction as the applicant's own. -/
  ownedPermanently : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1)(e): the total of the resources, in cents. -/
def resourcesTotal (rs : List Resource) : Nat := (rs.map Resource.amountCents).sum

/-- Art. 7(1)(e) and 7(3): resources are sufficient if they cover the subsistence and return
    travel costs found on the individual examination (`needCents`); the reference amount of
    Art. 7(3) is only indicative. -/
def sufficientResources (rs : List Resource) (needCents : Nat) : Bool :=
  decide (needCents ≤ resourcesTotal rs)

/-- Art. 7: the general facts of the applicant. -/
structure General where
  /-- Art. 7(1)(a): valid travel document (and visa or permit where required). -/
  travelDocument : Bool := true
  /-- Art. 7(1)(a): remaining validity of the travel document, in months. -/
  travelDocMonths : Nat := 60
  /-- Art. 7(1)(b): minor under national law. -/
  minor : Bool := false
  /-- Art. 7(1)(b): parental authorisation for the planned stay. -/
  parentalAuthorisation : Bool := false
  /-- Art. 7(1)(c): sickness insurance for the planned stay. -/
  sicknessInsurance : Bool := true
  /-- Art. 7(1)(d): fee paid. -/
  feePaid : Bool := true
  /-- Art. 7(1)(e): resources. -/
  resources : List Resource := []
  /-- Art. 7(1)(e): needs found on the individual examination, in cents. -/
  needCents : Nat := 0
  /-- Art. 7(2): an address, temporary if the future one is not yet known. -/
  addressGiven : Bool := true
  /-- Art. 7(6): threat to public policy, public security or public health. -/
  threat : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(2) to (4): the hosting agreement. -/
structure HostingAgreement where
  /-- Art. 10(2)(a): title, purpose or area of the research. -/
  researchTitle : Bool := true
  /-- Art. 10(2)(b): undertaking of the researcher. -/
  researcherUndertaking : Bool := true
  /-- Art. 10(2)(c): undertaking of the organisation to host. -/
  organisationUndertaking : Bool := true
  /-- Art. 10(2)(d): start and end date or estimated duration. -/
  datesOrDuration : Bool := true
  /-- Art. 10(2)(e): mobility known at the time of application. -/
  mobilityKnown : Bool := false
  /-- Art. 10(2)(e): information on the intended mobility. -/
  mobilityInfo : Bool := false
  /-- Art. 10(3)(a): legal relationship. -/
  legalRelationship : Bool := true
  /-- Art. 10(3)(b): working conditions. -/
  workingConditions : Bool := true
  /-- Art. 10(4): research activity accepted by the relevant instances. -/
  accepted : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 8: facts of a researcher. -/
structure ResearcherFacts where
  /-- Art. 3(2): doctoral degree or a qualification giving access to doctoral programmes. -/
  qualification : Bool := true
  /-- Art. 3(2): selected by a research organisation. -/
  selected : Bool := true
  /-- Arts. 8(1) and 10: the hosting agreement or equivalent contract. -/
  agreement : HostingAgreement := {}
  /-- Art. 8(2): written undertaking of the research organisation. -/
  undertaking : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 3(3) and 11: facts of a student. -/
structure StudentFacts where
  /-- Art. 11(1)(a): accepted by a higher education institution. -/
  accepted : Bool := true
  /-- Art. 3(3): full-time course of study as main activity. -/
  fullTime : Bool := true
  /-- Art. 11(1)(b): fees paid. -/
  feesPaid : Bool := true
  /-- Art. 11(1)(c): language knowledge. -/
  language : Bool := true
  /-- Art. 11(1)(d): resources for study costs. -/
  studyCosts : Bool := true
  /-- Art. 11(2): sickness insurance by enrolment. -/
  insuredByEnrolment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12: facts of a school pupil. -/
structure PupilFacts where
  /-- Art. 12(1)(b): accepted by an education establishment. -/
  accepted : Bool := true
  /-- Art. 12(1)(c): recognised programme. -/
  programme : Bool := true
  /-- Art. 12(1)(d): responsibility of the establishment or a third party. -/
  responsibility : Bool := true
  /-- Art. 12(1)(e): accommodation. -/
  accommodation : Bool := true
  /-- Art. 12(2): national of a third country offering reciprocity. -/
  reciprocalCountry : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13: facts of a trainee. -/
structure TraineeFacts where
  /-- Art. 13(1)(a)(i) to (v): training agreement with all its contents. -/
  agreementComplete : Bool := true
  /-- Art. 13(1)(b): date of the higher education degree. -/
  degreeDate : Option Date := none
  /-- Art. 13(1)(b): pursuing a course of study leading to a degree. -/
  pursuingStudies : Bool := false
  /-- Art. 13(1)(c) to (f): the optional evidence. -/
  extras : Bool := true
  /-- Art. 13(2): same field and level. -/
  sameField : Bool := true
  /-- Art. 13(3): does not replace a job. -/
  notReplacingJob : Bool := true
  deriving DecidableEq, Repr

/-- Art. 14: facts of a volunteer. -/
structure VolunteerFacts where
  /-- Art. 14(1)(a)(i) to (vi): agreement with all its contents. -/
  agreementComplete : Bool := true
  /-- Art. 14(1)(b): accommodation meeting the national conditions. -/
  accommodation : Bool := true
  /-- Art. 14(1)(d): basic introduction to language, history, political and social structures. -/
  introduction : Bool := true
  /-- Art. 14(1)(c): third-party insurance of the host entity. -/
  thirdPartyInsurance : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16: facts of an au pair. -/
structure AuPairFacts where
  /-- Art. 16(1)(a): agreement with the host family. -/
  agreement : Bool := true
  /-- Art. 16(1)(b): exceptional case above the maximum age. -/
  exceptionalCase : Bool := false
  /-- Art. 16(1)(c): responsibility of the host family or mediating organisation. -/
  responsibility : Bool := true
  /-- Art. 16(5): hours of au pair duties per week. -/
  weeklyHours : Nat := 25
  /-- Art. 16(5): days per week free from duties. -/
  freeDaysPerWeek : Nat := 1
  /-- Art. 16(6): weekly pocket money, in cents. -/
  pocketMoneyCents : Nat := 0
  /-- Art. 16(2): language knowledge or qualifications. -/
  qualification : Bool := true
  /-- Art. 16(3): placed by a mediating organisation. -/
  viaMediator : Bool := true
  /-- Art. 16(4): host family of another nationality and without family links. -/
  unrelatedFamily : Bool := true
  deriving DecidableEq, Repr

/-- Art. 20(2)(a) to (e): facts about the host entity, host family or other body. -/
structure HostFacts where
  /-- Art. 20(2)(a). -/
  obligationsBreached : Bool := false
  /-- Art. 20(2)(b). -/
  employmentTermsUnmet : Bool := false
  /-- Art. 20(2)(c). -/
  sanctioned : Bool := false
  /-- Art. 20(2)(d). -/
  sham : Bool := false
  /-- Art. 20(2)(e). -/
  insolvent : Bool := false
  deriving DecidableEq, Repr

/-- An application for an authorisation (Arts. 5 and 7). -/
structure Applicant where
  /-- Art. 2(1): purpose of admission. -/
  category : Category
  /-- Age in whole years (Arts. 12(1)(a), 14(2), 16(1)(b)). -/
  age : Nat := 25
  /-- Art. 2(2): exclusions that apply. -/
  exclusions : List Exclusion := []
  /-- Date of application (Art. 13(1)(b)). -/
  applicationDate : Date := ⟨2026, 9, 1⟩
  /-- Planned stay, in months (Art. 7(1)(a)). -/
  plannedMonths : Nat := 12
  /-- Art. 7. -/
  general : General := {}
  /-- Arts. 8(3), 11(3), 34(2): hosted by an approved host entity. -/
  approvedHost : Bool := false
  /-- Art. 8. -/
  researcher : ResearcherFacts := {}
  /-- Art. 11. -/
  student : StudentFacts := {}
  /-- Art. 12. -/
  pupil : PupilFacts := {}
  /-- Art. 13. -/
  trainee : TraineeFacts := {}
  /-- Art. 14. -/
  volunteer : VolunteerFacts := {}
  /-- Art. 16. -/
  auPair : AuPairFacts := {}
  /-- Art. 20(2)(a) to (e). -/
  host : HostFacts := {}
  /-- Art. 20(1)(b): fraudulent, falsified or tampered documents. -/
  fraud : Bool := false
  /-- Art. 20(2)(f) and C-14/23: genuine intention to pursue the stated purpose. -/
  genuineIntention : Bool := true
  /-- Arts. 6 and 20(3): employment relationship. -/
  employment : Bool := false
  /-- Art. 20(3): the post could be filled from the national or Union labour market. -/
  postFillable : Bool := false
  /-- Art. 6: national volumes of admission reached. -/
  volumesReached : Bool := false
  deriving Repr

/-- Art. 2: the Directive applies to the application. -/
def inScope (l : NationalLaw) (a : Applicant) : Bool :=
  a.category.opened l && a.exclusions.isEmpty

/-- Arts. 8(3) and 11(3): evidence `e` is waived for this applicant. -/
def exempt (l : NationalLaw) (a : Applicant) (e : Evidence) : Bool :=
  a.approvedHost &&
    match a.category with
    | .researcher => l.researchApproval && l.researchExemptions.contains e && e.researchWaivable
    | .student => l.otherApproval && l.studentExemptions.contains e && e.studyWaivable
    | _ => false

/-- Art. 7(1)(a) to (e) and 7(2), without Art. 7(6); Art. 11(2) for students. -/
def generalMetExceptThreat (l : NationalLaw) (a : Applicant) : Bool :=
  let g := a.general
  g.travelDocument && (!l.travelDocMustCoverStay || decide (a.plannedMonths ≤ g.travelDocMonths)) &&
  (!g.minor || g.parentalAuthorisation) &&
  (g.sicknessInsurance || (a.category == .student && a.student.insuredByEnrolment) ||
    exempt l a .sickness) &&
  (!l.requireFee || g.feePaid || exempt l a .fee) &&
  (sufficientResources g.resources g.needCents || exempt l a .resources) &&
  (!l.requireAddress || g.addressGiven || exempt l a .address)

/-- Art. 7: the general conditions, including Art. 7(6). -/
def generalMet (l : NationalLaw) (a : Applicant) : Bool :=
  generalMetExceptThreat l a && !a.general.threat

/-- Arts. 3(2), 8 and 10: specific conditions for researchers. -/
def researcherMet (l : NationalLaw) (a : Applicant) : Bool :=
  let r := a.researcher
  let h := r.agreement
  r.qualification && r.selected && h.researchTitle && h.researcherUndertaking &&
  h.organisationUndertaking && h.datesOrDuration && (!h.mobilityKnown || h.mobilityInfo) &&
  (!l.requireLegalRelationship || h.legalRelationship) &&
  (!l.requireWorkingConditions || h.workingConditions) && h.accepted &&
  (!l.requireResearchUndertaking || r.undertaking || exempt l a .undertaking)

/-- Arts. 3(3) and 11: specific conditions for students. -/
def studentMet (l : NationalLaw) (a : Applicant) : Bool :=
  let s := a.student
  s.accepted && s.fullTime && (!l.requireStudyFees || s.feesPaid || exempt l a .studyFees) &&
  (!l.requireLanguage || s.language || exempt l a .language) &&
  (!l.requireStudyCosts || s.studyCosts || exempt l a .studyCosts)

/-- Art. 12: specific conditions for school pupils. -/
def pupilMet (l : NationalLaw) (a : Applicant) : Bool :=
  let p := a.pupil
  decide (l.pupilMinAge ≤ a.age) && decide (a.age ≤ l.pupilMaxAge) && p.accepted &&
  p.programme && p.responsibility && p.accommodation && (!l.pupilReciprocity || p.reciprocalCountry)

/-- Art. 13(1)(b): a degree obtained within the two years preceding the application. -/
def degreeRecent (application degree : Date) : Bool :=
  decide (degree ≤ application) && decide (application ≤ degree.addMonths 24)

/-- Art. 13: specific conditions for trainees. -/
def traineeMet (l : NationalLaw) (a : Applicant) : Bool :=
  let t := a.trainee
  t.agreementComplete && (t.pursuingStudies || t.degreeDate.any (degreeRecent a.applicationDate)) &&
  (!l.requireTraineeExtras || t.extras) && (!l.requireSameField || t.sameField) &&
  (!l.requireNoJobReplacement || t.notReplacingJob)

/-- Art. 14: specific conditions for volunteers; Art. 14(3) for the European Voluntary
    Service. -/
def volunteerMet (l : NationalLaw) (a : Applicant) : Bool :=
  let v := a.volunteer
  let evs := a.category == .volunteerEVS
  v.agreementComplete && (evs || v.thirdPartyInsurance) &&
  (!l.requireVolunteerAccommodation || v.accommodation) &&
  (evs || !l.requireVolunteerIntroduction || v.introduction) &&
  (evs || (l.volunteerMinAge.all (· ≤ a.age) && l.volunteerMaxAge.all (a.age ≤ ·)))

/-- Art. 16(1)(b): au pairs between 18 and 30, older only in exceptional cases allowed by the
    Member State. -/
def auPairAgeOk (l : NationalLaw) (age : Nat) (exceptional : Bool) : Bool :=
  decide (18 ≤ age) && (decide (age ≤ 30) || (l.auPairAgeException && exceptional))

/-- Art. 16(5): at most 25 hours of duties per week and at least one free day per week. -/
def auPairDutiesOk (hours freeDays : Nat) : Bool :=
  decide (hours ≤ 25) && decide (1 ≤ freeDays)

/-- Art. 16: specific conditions for au pairs. -/
def auPairMet (l : NationalLaw) (a : Applicant) : Bool :=
  let p := a.auPair
  p.agreement && auPairAgeOk l a.age p.exceptionalCase && p.responsibility &&
  auPairDutiesOk p.weeklyHours p.freeDaysPerWeek &&
  decide (l.auPairMinPocketMoneyCents ≤ p.pocketMoneyCents) &&
  (!l.requireAuPairQualification || p.qualification) && (!l.onlyViaMediator || p.viaMediator) &&
  (!l.requireUnrelatedFamily || p.unrelatedFamily)

/-- Art. 5(1)(b): the relevant specific conditions (Arts. 8, 11, 12, 13, 14 or 16). -/
def specificMet (l : NationalLaw) (a : Applicant) : Bool :=
  match a.category with
  | .researcher => researcherMet l a
  | .student => studentMet l a
  | .schoolPupil => pupilMet l a
  | .trainee => traineeMet l a
  | .volunteerEVS | .volunteerOther => volunteerMet l a
  | .auPair => auPairMet l a

/-! ## Rejection (Arts. 5(3), 6 and 20) -/

/-- Art. 6: volumes of admission may apply to persons in an employment relationship, except
    students. -/
def volumesMayApply (a : Applicant) : Bool := a.category != .student && a.employment

/-- Arts. 6 and 20: whether the facts of a ground are present. -/
def Ground.holds (l : NationalLaw) (a : Applicant) : Ground → Bool
  | .conditionsNotMet => !(generalMet l a && specificMet l a)
  | .fraud => a.fraud
  | .hostNotApproved => l.onlyApprovedHosts && !a.approvedHost
  | .hostObligations => a.host.obligationsBreached
  | .employmentTerms => a.host.employmentTermsUnmet
  | .hostSanctioned => a.host.sanctioned
  | .shamHost => a.host.sham
  | .hostInsolvent => a.host.insolvent
  | .otherPurpose => !a.genuineIntention
  | .labourMarket => a.employment && a.postFillable
  | .volumes => a.volumesReached && volumesMayApply a

/-- C-14/23, point 1: a study application without a genuine intention of studying may be
    refused under the general principle prohibiting abuse, even if Art. 20(2)(f) was not
    transposed. -/
def abuseRoute (g : Ground) (a : Applicant) : Bool :=
  g == .otherPurpose && a.category == .student

/-- Art. 20(1): the mandatory grounds that apply. -/
def mandatoryGrounds (l : NationalLaw) (a : Applicant) : List Ground :=
  allGrounds.filter (fun g => g.holds l a && g.mandatory)

/-- Arts. 6 and 20: the grounds on which rejection is lawful: mandatory grounds, optional grounds
    transposed by the Member State, and the C-14/23 abuse refusal. -/
def permittedGrounds (l : NationalLaw) (a : Applicant) : List Ground :=
  allGrounds.filter (fun g => g.holds l a && (g.mandatory || l.applies g || abuseRoute g a))

/-- Art. 20(1): the application must be rejected. -/
def mustReject (l : NationalLaw) (a : Applicant) : Bool := !(mandatoryGrounds l a).isEmpty

/-- Art. 5(3): the applicant is entitled to an authorisation (within scope and no lawful ground
    of rejection). -/
def entitled (l : NationalLaw) (a : Applicant) : Bool :=
  inScope l a && (permittedGrounds l a).isEmpty

/-- Helper for Art. 20(1): every mandatory ground is a lawful ground. -/
theorem mandatory_sub_permitted {l : NationalLaw} {a : Applicant} {g : Ground}
    (hg : g ∈ mandatoryGrounds l a) : g ∈ permittedGrounds l a := by
  simp only [mandatoryGrounds, permittedGrounds, List.mem_filter, Bool.and_eq_true,
    Bool.or_eq_true] at hg ⊢
  exact ⟨hg.1, hg.2.1, Or.inl (Or.inl hg.2.2)⟩

/-- Helper for Art. 20(1): a mandatory ground present forces rejection. -/
theorem mustReject_of_mem {l : NationalLaw} {a : Applicant} {g : Ground}
    (hg : g ∈ mandatoryGrounds l a) : mustReject l a = true := by
  unfold mustReject
  cases hm : mandatoryGrounds l a with
  | nil => rw [hm] at hg; simp at hg
  | cons x t => simp

/-- Arts. 5(3) and 20(1): an application that must be rejected never gives entitlement. -/
theorem not_entitled_of_mustReject {l : NationalLaw} {a : Applicant}
    (h : mustReject l a = true) : entitled l a = false := by
  have hex : ∃ g, g ∈ mandatoryGrounds l a := by
    cases hm : mandatoryGrounds l a with
    | nil => simp [mustReject, hm] at h
    | cons g t => exact ⟨g, by simp⟩
  obtain ⟨g, hg⟩ := hex
  have hp := mandatory_sub_permitted hg
  unfold entitled
  cases hpe : permittedGrounds l a with
  | nil => rw [hpe] at hp; simp at hp
  | cons x t => simp

/-- Arts. 7(6) and 20(1)(a): a threat to public policy, security or health is always rejected. -/
theorem threat_mustReject (l : NationalLaw) (a : Applicant) (h : a.general.threat = true) :
    mustReject l a = true :=
  mustReject_of_mem (g := .conditionsNotMet)
    (by simp [mandatoryGrounds, allGrounds, Ground.holds, Ground.mandatory, generalMet, h])

/-- C-14/23, point 1: a student without a genuine intention of studying may be refused in
    every Member State, whatever it transposed of Art. 20(2)(f). -/
theorem student_abuse_refusable (l : NationalLaw) (a : Applicant)
    (hc : a.category = .student) (hi : a.genuineIntention = false) :
    Ground.otherPurpose ∈ permittedGrounds l a := by
  simp [permittedGrounds, allGrounds, Ground.holds, abuseRoute, hc, hi]

/-- Art. 20(2)(f): for other categories, the ground is lawful only if transposed. -/
theorem otherPurpose_needs_transposition (l : NationalLaw) (a : Applicant)
    (hc : a.category ≠ .student) (ht : l.applies .otherPurpose = false) :
    Ground.otherPurpose ∉ permittedGrounds l a := by
  simp [permittedGrounds, allGrounds, Ground.mandatory, abuseRoute, hc, ht]

/-- Art. 6: students are never refused on the volumes of admission. -/
theorem students_outside_volumes (l : NationalLaw) (a : Applicant)
    (hc : a.category = .student) : Ground.volumes ∉ permittedGrounds l a := by
  simp [permittedGrounds, allGrounds, Ground.holds, volumesMayApply, hc]

/-- Art. 2(1): the mandatory categories are open in every Member State. -/
theorem mandatory_opened (l : NationalLaw) (c : Category) (h : c.mandatory = true) :
    c.opened l = true := by
  cases c <;> simp_all [Category.mandatory, Category.opened]

/-- Art. 2(2): an excluded person is outside the Directive. -/
theorem excluded_not_entitled (l : NationalLaw) (a : Applicant) (e : Exclusion)
    (h : e ∈ a.exclusions) : entitled l a = false := by
  cases hx : a.exclusions with
  | nil => rw [hx] at h; simp at h
  | cons x t => simp [entitled, inScope, hx]

/-! ## Art. 7(1)(e) and C-525/23: sufficient resources -/

/-- C-525/23: the total of resources does not depend on whether they are held permanently and
    without restriction as the applicant's own. -/
theorem total_ignores_ownership (rs : List Resource) (b : Bool) :
    resourcesTotal (rs.map fun r => { r with ownedPermanently := b }) = resourcesTotal rs := by
  induction rs with
  | nil => rfl
  | cons r t ih =>
    simp only [resourcesTotal, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]

/-- C-525/23: Art. 7(1)(e) precludes making sufficiency depend on ownership criteria. -/
theorem sufficient_ignores_ownership (rs : List Resource) (need : Nat) (b : Bool) :
    sufficientResources (rs.map fun r => { r with ownedPermanently := b }) need =
      sufficientResources rs need := by
  simp only [sufficientResources, total_ignores_ownership]

/-- Art. 7(1)(e), second sentence: an additional resource (a grant, a job offer, an
    undertaking) never makes resources insufficient. -/
theorem sufficient_cons (r : Resource) (rs : List Resource) (need : Nat)
    (h : sufficientResources rs need = true) : sufficientResources (r :: rs) need = true := by
  unfold sufficientResources resourcesTotal at *
  simp only [List.map_cons, List.sum_cons, decide_eq_true_eq] at *
  omega

/-! ## Art. 16: au pairs -/

/-- Art. 16(1)(b): nobody under 18 is admitted as an au pair. -/
theorem auPair_under18 (l : NationalLaw) (age : Nat) (e : Bool) (h : age < 18) :
    auPairAgeOk l age e = false := by
  simp only [auPairAgeOk, Bool.and_eq_false_iff]
  left; simp only [decide_eq_false_iff_not]; omega

/-- Art. 16(1)(b): without the national exception, nobody over 30 is admitted. -/
theorem auPair_over30 (l : NationalLaw) (age : Nat) (e : Bool)
    (hl : l.auPairAgeException = false) (h : 30 < age) : auPairAgeOk l age e = false := by
  simp only [auPairAgeOk, hl, Bool.false_and, Bool.or_false, Bool.and_eq_false_iff]
  right; simp only [decide_eq_false_iff_not]; omega

/-- Art. 16(5): duties are monotone: fewer hours never breach the limit. -/
theorem auPairDuties_mono {h₁ h₂ d : Nat} (hle : h₁ ≤ h₂) (h : auPairDutiesOk h₂ d = true) :
    auPairDutiesOk h₁ d = true := by
  simp only [auPairDutiesOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-! ## Art. 18: duration of authorisations -/

/-- Art. 18: the facts determining the validity of an authorisation. -/
structure Programme where
  /-- Duration of the hosting agreement, studies, scheme, traineeship, service or au pair
      agreement, in months. -/
  months : Nat
  /-- Art. 18(1) and (2), second subparagraphs: covered by a Union or multilateral programme
      with mobility measures (for students, also an agreement between institutions). -/
  mobilityProgramme : Bool := false
  /-- Art. 18(1) and (2): the general conditions of Art. 7 are met for two years or the whole
      period. -/
  generalMetThroughout : Bool := true
  /-- Art. 18(8): remaining validity of the travel document, in months. -/
  travelDocMonths : Nat := 120
  deriving DecidableEq, Repr

/-- Art. 18(1), (2), (4) to (7): the minimum validity before Art. 18(8). -/
def baseFloor (c : Category) (p : Programme) : Nat :=
  match c with
  | .researcher | .student =>
    min (if p.mobilityProgramme && p.generalMetThroughout then 24 else 12) p.months
  | .trainee => min 6 p.months
  | _ => min 12 p.months

/-- Art. 18(8): the travel document is shorter than one year (two years in the programme cases
    of Art. 18(1) and (2)). -/
def travelThreshold (c : Category) (p : Programme) : Nat :=
  if (c == .researcher || c == .student) && p.mobilityProgramme then 24 else 12

/-- Art. 18(8): the Member State caps the validity at that of the travel document. -/
def travelCapApplies (l : NationalLaw) (c : Category) (p : Programme) : Bool :=
  l.travelDocCap && decide (p.travelDocMonths < travelThreshold c p)

/-- Art. 18: the minimum validity of the authorisation, in months. -/
def floorMonths (l : NationalLaw) (c : Category) (p : Programme) : Nat :=
  if travelCapApplies l c p then min (baseFloor c p) p.travelDocMonths else baseFloor c p

/-- Art. 18(4) to (7): the Directive's maximum validity, in months: the duration of the scheme
    or agreement where shorter than the cap (`none` for researchers and students, who have only a
    floor). -/
def standardCeiling (l : NationalLaw) (c : Category) (p : Programme) : Option Nat :=
  match c with
  | .researcher | .student => none
  | .schoolPupil | .auPair => some (min 12 p.months)
  | .trainee =>
    if l.longerTraineeValidity && decide (6 < p.months) then some p.months else some (min 6 p.months)
  | .volunteerEVS | .volunteerOther =>
    if l.longerVolunteerValidity && decide (12 < p.months) then some p.months
    else some (min 12 p.months)

/-- Art. 18 with Arts. 4(2) and 18(8): a validity of `v` months is lawful. -/
def validityOk (l : NationalLaw) (c : Category) (p : Programme) (v : Nat) : Bool :=
  decide (floorMonths l c p ≤ v) &&
  ((standardCeiling l c p).all (v ≤ ·) || l.moreFavourableValidity) &&
  (!travelCapApplies l c p || decide (v ≤ p.travelDocMonths))

/-- Art. 18(1) and (2): the floor never exceeds two years. -/
theorem baseFloor_le_24 (c : Category) (p : Programme) : baseFloor c p ≤ 24 := by
  cases c <;> simp only [baseFloor] <;> (try split) <;> omega

/-- Art. 18(1) and (2): the programme floor is at least the ordinary floor. -/
theorem programme_floor_ge (c : Category) (p : Programme) :
    baseFloor c { p with mobilityProgramme := false } ≤ baseFloor c p := by
  cases hb : (p.mobilityProgramme && p.generalMetThroughout) <;> cases c <;>
    simp [baseFloor, hb] <;> omega

/-- Art. 18(1) and (2): a longer agreement or course never lowers the floor. -/
theorem baseFloor_mono (c : Category) (p : Programme) (m : Nat) (h : p.months ≤ m) :
    baseFloor c p ≤ baseFloor c { p with months := m } := by
  cases c <;> simp only [baseFloor] <;> (try split) <;> omega

/-- Art. 18(4) to (7): the ceiling is never below the floor without Art. 18(8). -/
theorem baseFloor_le_ceiling (l : NationalLaw) (c : Category) (p : Programme) (k : Nat)
    (h : standardCeiling l c p = some k) : baseFloor c p ≤ k := by
  cases c <;> simp only [standardCeiling, baseFloor] at h ⊢ <;>
    (try split at h) <;> simp_all <;> omega

/-! ## Art. 17: remarks on the permit -/

/-- Art. 17(1) and (2): the term entered on the residence permit or visa sticker. -/
def Category.remark : Category → String
  | .researcher => "researcher"
  | .student => "student"
  | .schoolPupil => "school pupil"
  | .trainee => "trainee"
  | .volunteerEVS | .volunteerOther => "volunteer"
  | .auPair => "au pair"

/-- Art. 17(4): the term entered for long-term mobility of a researcher. -/
def longTermMobilityRemark : String := "researcher-mobility"

/-! ## Arts. 18(4) to (6): renewals -/

/-- Art. 18(1), (2), (4) to (6): a further renewal is available after `done` renewals
    (researchers and students: renewed while Art. 21 does not apply; pupils, au pairs and
    trainees: once, if the Member State so decides). -/
def renewalAvailable (l : NationalLaw) (c : Category) (done : Nat) : Bool :=
  match c with
  | .researcher | .student => true
  | .schoolPupil => l.pupilRenewal && done == 0
  | .auPair => l.auPairRenewal && done == 0
  | .trainee => l.traineeRenewal && done == 0
  | _ => false

/-- Art. 18(5): the au pair renewal lasts at most six months. -/
def auPairRenewalOk (months : Nat) : Bool := decide (months ≤ 6)

/-- Art. 18(3): total residence for studies within the national maximum duration of studies,
    if one is set. -/
def studyResidenceOk (maxStudyMonths : Option Nat) (totalMonths : Nat) : Bool :=
  maxStudyMonths.all (totalMonths ≤ ·)

/-- Art. 18(9): where the first year is covered by a long-stay visa, the residence permit
    application is made before the visa expires. -/
def permitApplicationTimely (applied visaExpiry : Date) : Bool := decide (applied < visaExpiry)

/-- Art. 17(3): the authorisation of a researcher or student in a programme with mobility
    measures or an inter-institution agreement must refer to that programme or agreement. -/
def programmeReferenceRequired (c : Category) (inProgramme : Bool) : Bool :=
  (c == .researcher || c == .student) && inProgramme

/-! ## Withdrawal and non-renewal (Art. 21) -/

/-- Art. 21: facts relevant to withdrawal or non-renewal. -/
structure WithdrawalFacts where
  /-- Art. 21(1)(a): Art. 7 (except 7(6)), the specific conditions or Art. 18 no longer met. -/
  conditionsLost : Bool := false
  /-- Art. 21(1)(b): fraud. -/
  fraud : Bool := false
  /-- Art. 21(1)(c): host entity not approved where approval is required. -/
  hostNotApproved : Bool := false
  /-- Art. 21(1)(d): residing for other purposes. -/
  otherPurpose : Bool := false
  /-- Art. 21(2)(a), (c), (d), (e): host breaches, sanctions, sham or insolvency. -/
  hostDefault : Bool := false
  /-- Art. 21(2)(b): terms of employment not met. -/
  employmentTerms : Bool := false
  /-- Art. 21(2)(f): student exceeding the Art. 24 limits. -/
  workLimitExceeded : Bool := false
  /-- Art. 21(2)(f): student without sufficient progress. -/
  noProgress : Bool := false
  /-- Art. 21(4): public policy, public security or public health. -/
  threat : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21(1): the authorisation must be withdrawn or not renewed. -/
def mustWithdraw (f : WithdrawalFacts) : Bool :=
  f.conditionsLost || f.fraud || f.hostNotApproved || f.otherPurpose

/-- Art. 21(1), (2) and (4): withdrawal or non-renewal is lawful. -/
def mayWithdraw (c : Category) (f : WithdrawalFacts) : Bool :=
  mustWithdraw f || f.hostDefault || f.employmentTerms ||
  (c == .student && (f.workLimitExceeded || f.noProgress)) || f.threat

/-- Art. 21(6): a student threatened on the host grounds of Art. 21(2)(a), (c), (d) or (e)
    may apply to another institution and stay pending the decision. -/
def mayChangeInstitution (c : Category) (f : WithdrawalFacts) : Bool :=
  c == .student && f.hostDefault

/-- Art. 21(5): a labour-market test on renewal is allowed, except for a researcher continuing
    with the same host entity. -/
def labourMarketTestOnRenewal (c : Category) (sameHost : Bool) : Bool :=
  !(c == .researcher && sameHost)

/-- Arts. 7(6), 21(1)(a) and 21(4): a threat bars admission but is only an optional ground for
    withdrawal. -/
theorem threat_withdrawal_optional (c : Category) :
    mustWithdraw { threat := true } = false ∧ mayWithdraw c { threat := true } = true := by
  constructor <;> simp [mustWithdraw, mayWithdraw]

/-- Art. 21(2)(f): the work-limit and progress grounds concern students only. -/
theorem workLimit_students_only (c : Category) (hc : c ≠ .student) :
    mayWithdraw c { workLimitExceeded := true, noProgress := true } = false := by
  simp [mayWithdraw, mustWithdraw, hc]

/-- Art. 21: every mandatory ground is a lawful one. -/
theorem mayWithdraw_of_must (c : Category) (f : WithdrawalFacts) (h : mustWithdraw f = true) :
    mayWithdraw c f = true := by
  simp [mayWithdraw, h]

/-! ## Rights (Arts. 22 to 25) -/

/-- Art. 22: the extent of equal treatment. -/
inductive EqualTreatment where
  /-- Art. 22(1) and (3): Art. 12(1) and (4) of Directive 2011/98. -/
  | singlePermit
  /-- Art. 22(4): goods and services and recognition of diplomas. -/
  | goodsAndServices
  deriving DecidableEq, Repr

/-- Art. 22(1), (3) and (4): equal treatment by category and employment relationship. -/
def equalTreatment (c : Category) (employment : Bool) : EqualTreatment :=
  match c with
  | .researcher | .student => .singlePermit
  | .schoolPupil => .goodsAndServices
  | _ => if employment then .singlePermit else .goodsAndServices

/-- Art. 22(2)(b): family benefits may be refused to researchers authorised for six months or
    less. -/
def familyBenefitsRestrictable (c : Category) (authorisedMonths : Nat) : Bool :=
  c == .researcher && decide (authorisedMonths ≤ 6)

/-- Art. 23: teaching hours of a researcher within the national cap, if any. -/
def teachingOk (l : NationalLaw) (hours : Nat) : Bool := l.teachingCapHours.all (hours ≤ ·)

/-- Art. 24(1) and (3): weekly working hours of a student within the national cap. -/
def studentWorkOk (l : NationalLaw) (hours : Nat) : Bool := decide (hours ≤ l.studentWorkHoursPerWeek)

/-- Art. 24(1) and (2): a student may take up the activity: outside study time, within the cap,
    with any prior authorisation required by national law, and, for self-employment, only if
    the Member State allows it. -/
def studentActivityOk (l : NationalLaw) (hours : Nat) (outsideStudyTime authorised
    selfEmployed selfEmploymentAllowed : Bool) : Bool :=
  outsideStudyTime && studentWorkOk l hours && authorised && (!selfEmployed || selfEmploymentAllowed)

/-- Art. 24(3): in a compliant Member State a student may always work 15 hours a week. -/
theorem fifteen_hours_allowed (l : NationalLaw) (h : l.compliant = true) :
    studentWorkOk l 15 = true := by
  simp only [NationalLaw.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [studentWorkOk, decide_eq_true_eq]
  exact h.2

/-- Art. 24(3): student work allowance is monotone in hours. -/
theorem studentWork_mono (l : NationalLaw) {h₁ h₂ : Nat} (hle : h₁ ≤ h₂)
    (h : studentWorkOk l h₂ = true) : studentWorkOk l h₁ = true := by
  simp only [studentWorkOk, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 25(1) and (2): researchers and students eligible for the job-search stay. -/
def jobSearchEligible (l : NationalLaw) (c : Category) (degreeEQF : Nat) : Bool :=
  c == .researcher || (c == .student && l.minDegreeEQF.all (· ≤ degreeEQF))

/-- Art. 25(1): in a compliant Member State the job-search permit lasts at least nine months. -/
theorem jobSearch_nine_months (l : NationalLaw) (h : l.compliant = true) :
    9 ≤ l.jobSearchMonths := by
  simp only [NationalLaw.compliant, NationalLaw.jobSearchOk, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.1.1.2.1.1.1

/-- Art. 25(2): a student with an EQF level 7 degree is eligible in every compliant Member
    State. -/
theorem jobSearch_level7 (l : NationalLaw) (h : l.compliant = true) :
    jobSearchEligible l .student 7 = true := by
  simp only [NationalLaw.compliant, NationalLaw.jobSearchOk, Bool.and_eq_true] at h
  have h7 := h.1.1.2.1.1.2
  simp only [jobSearchEligible]
  cases hm : l.minDegreeEQF with
  | none => rfl
  | some k =>
    rw [hm] at h7
    simp only [Option.all_some, decide_eq_true_eq] at h7
    simp [h7]

/-- Art. 25(1): end of the job-search permit issued on `issue`. -/
def jobSearchEnd (l : NationalLaw) (issue : Date) : Date := issue.addMonths l.jobSearchMonths

/-- Art. 25(5): last day to apply for the job-search permit, given the expiry of the Art. 17
    or 26 authorisation. -/
def jobSearchApplyBy (l : NationalLaw) (expiry : Date) : Date :=
  match l.jobSearchApplyDaysBefore with
  | none => expiry
  | some k => Date.ofDays (expiry.toDays - k)

/-- Art. 25(7): first day on which a genuine chance of employment or business may be required
    (`none` if the Member State does not use the option). -/
def genuineChanceFrom (l : NationalLaw) (issue : Date) : Option Date :=
  l.genuineChanceCheckMonths.map issue.addMonths

/-- Arts. 8(2) and 13(4): end of the financial responsibility of the research organisation or
    host entity: at the latest six months after the agreement ends, or, under Art. 8(2),
    second subparagraph, the start of the job-search permit. -/
def responsibilityEnd (termination : Date) (jobSearchStart : Option Date) : Date :=
  let cap := termination.addMonths 6
  match jobSearchStart with
  | none => cap
  | some s => if s ≤ cap then s else cap

/-- Arts. 8(2) and 13(4): the responsibility never extends beyond six months. -/
theorem responsibilityEnd_le (t : Date) (s : Option Date) :
    responsibilityEnd t s ≤ t.addMonths 6 := by
  unfold responsibilityEnd
  cases s with
  | none => exact Nat.le_refl _
  | some s =>
    simp only
    split
    · assumption
    · exact Nat.le_refl _

/-! ## Arts. 9 and 10: research organisations -/

/-- Art. 9(2): an approval lasts at least five years, shorter only in exceptional cases. -/
def approvalPeriodOk (years : Nat) (exceptional : Bool) : Bool := decide (5 ≤ years) || exceptional

/-- Art. 9(3): a ban on reapplying lasts up to five years from publication of the decision. -/
def reapplyBanOk (years : Nat) : Bool := decide (years ≤ 5)

/-- Art. 10(7): last day for the confirmation that the research was carried out, two months
    after expiry of the hosting agreement. -/
def confirmationDeadline (hol : List Date) (expiry : Date) : Nat :=
  periodEnd hol expiry (.months 2)

/-! ## Art. 26: researchers' family members (Directive 2003/86) -/

/-- Art. 26(1) and (2): the researcher as sponsor under Directive 2003/86, without the
    prospects test (the waiting period of Art. 8 of that Directive does not apply either). -/
def familySponsorEligible (s : FamilyReunification.Sponsor) : Bool :=
  FamilyReunification.inScope { s with prospectsOfPermanentResidence := true }

/-- Art. 26(2): every sponsor eligible under Directive 2003/86 is eligible as a researcher. -/
theorem familySponsor_of_inScope (s : FamilyReunification.Sponsor)
    (h : FamilyReunification.inScope s = true) : familySponsorEligible s = true := by
  unfold familySponsorEligible
  unfold FamilyReunification.inScope at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨⟨⟨h.1.1.1, h.1.1.2⟩, trivial⟩, h.2⟩

/-- Art. 26(2): counterexample to the converse: a researcher without reasonable prospects of
    permanent residence may be joined by family, unlike an ordinary sponsor. -/
theorem familySponsor_without_prospects :
    familySponsorEligible { prospectsOfPermanentResidence := false } = true ∧
      FamilyReunification.inScope { prospectsOfPermanentResidence := false } = false := by
  decide

/-- Art. 26(4): last day for the decision on family members, 90 days after the complete
    application (instead of nine months under Art. 5(4) of Directive 2003/86). -/
def familyDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days 90)

/-- Art. 26(4): family members get a permit only if the researcher is authorised. -/
def familyPermitAllowed (reunificationOk researcherAuthorised : Bool) : Bool :=
  reunificationOk && researcherAuthorised

/-- Art. 26(5): the family permit ends, as a rule, with the researcher's authorisation
    (including an Art. 25 job-search permit). -/
def familyPermitEnd (researcherExpiry : Date) : Date := researcherExpiry

/-- Art. 26(3): integration measures only after the permit is granted. -/
def integrationMeasuresAllowed (permitGranted : Bool) : Bool := permitGranted

/-! ## Art. 2(2)(d): link with Directive 2003/109 -/

/-- Art. 2(2)(d) and Directive 2003/109, Art. 3(2): the ground of residence under Directive
    2003/109 of a stay under this Directive (`none` when not mapped, see the assumptions). -/
def ltrBasis : Category → Option LongTermResidents.Basis
  | .researcher => some .ordinary
  | .student | .schoolPupil => some .study
  | .auPair => some .temporaryGrounds
  | _ => none

/-- Art. 2(2)(d): of the mapped categories, only researchers may apply for long-term resident
    status on the basis of their current stay. -/
theorem ltr_scope (c : Category) :
    (ltrBasis c).any (LongTermResidents.inScope true) = (c == .researcher) := by
  cases c <;> rfl

/-- Directive 2003/109, Art. 4(2), applied to students: a study spell counts by half. -/
theorem ltr_study_half (r : LongTermResidents.IPRule) (s : LongTermResidents.Spell)
    (h : s.basis = .study) : s.credit r = s.days / 2 := by
  unfold LongTermResidents.Spell.credit
  rw [h]

/-! ## Arts. 27 to 32: intra-EU mobility -/

/-- Art. 28(1): first day of the 360-day period ending on day `n` (day `n` and the 359 days
    before it). -/
def windowStart360 (n : Nat) : Nat := n + 1 - 360

/-- Art. 28(1): days of stay in the 360-day period ending on day `n`. -/
def windowDays360 (p : Nat → Bool) (n : Nat) : Nat :=
  cnt p (windowStart360 n) (n + 1 - windowStart360 n)

/-- Art. 28(1): the rule checked on each day of stay: at most 180 days in the 360-day period
    ending that day. -/
def ShortTermOk (p : Nat → Bool) : Prop := ∀ n, p n = true → windowDays360 p n ≤ 180

/-- Art. 28(1): "up to 180 days in any 360-day period": no window of 360 days holds more than
    180 days of stay. -/
def AllWindows360 (p : Nat → Bool) : Prop := ∀ s, cnt p s 360 ≤ 180

/-- Art. 28(1): the two readings coincide. -/
theorem shortTermOk_iff (p : Nat → Bool) : ShortTermOk p ↔ AllWindows360 p := by
  constructor
  · intro H s
    suffices key : ∀ l, l ≤ 360 → cnt p s l ≤ 180 from key 360 (Nat.le_refl _)
    intro l
    induction l with
    | zero => intro _; exact Nat.zero_le _
    | succ l ih =>
      intro hl
      by_cases hp : p (s + l) = true
      · have hw := H (s + l) hp
        have hsub : cnt p s (l + 1) ≤ windowDays360 p (s + l) := by
          unfold windowDays360
          exact cnt_sub p (by unfold windowStart360; omega) (by unfold windowStart360; omega)
        omega
      · have ih' := ih (by omega)
        have hp' : p (s + l) = false := by simpa using hp
        show cnt p s l + (if p (s + l) then 1 else 0) ≤ 180
        simp only [hp', Bool.false_eq_true, ↓reduceIte]; omega
  · intro H n _
    have h1 : windowDays360 p n ≤ cnt p (windowStart360 n) 360 := by
      unfold windowDays360
      exact cnt_mono_len p _ (by unfold windowStart360; omega)
    have := H (windowStart360 n)
    omega

/-- Art. 28(1): the rule on one day of stay in a second Member State (`h` holds the stays in
    that State; `underPermit` must be `false`). -/
def dayOk360 (h : List Stay) (n : Nat) : Bool :=
  !presence h n || decide (windowDays360 (presence h) n ≤ 180)

/-- Art. 28(1): the computable check over every day of every stay in one second Member State. -/
def shortTermCompliant (h : List Stay) : Bool :=
  h.all (fun s => (List.range s.length).all (fun i => dayOk360 h (s.entryDate.toDays + i)))

/-- Art. 28(1): the computable check is exactly the rule. -/
theorem shortTermCompliant_iff (h : List Stay) :
    shortTermCompliant h = true ↔ ShortTermOk (presence h) := by
  constructor
  · intro hc n hn
    have hn' := hn
    simp only [presence, List.any_eq_true] at hn'
    obtain ⟨s, hs, hcov⟩ := hn'
    simp only [SchengenBorders.Stay.covers, Bool.and_eq_true, decide_eq_true_eq] at hcov
    obtain ⟨⟨_, h1⟩, h2⟩ := hcov
    simp only [shortTermCompliant, List.all_eq_true, List.mem_range] at hc
    have hd := hc s hs (n - s.entryDate.toDays) (by unfold SchengenBorders.Stay.length; omega)
    rw [show s.entryDate.toDays + (n - s.entryDate.toDays) = n by omega] at hd
    simp only [dayOk360, hn, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hd
    exact hd
  · intro H
    simp only [shortTermCompliant, List.all_eq_true, List.mem_range]
    intro s _ i _
    unfold dayOk360
    cases hp : presence h (s.entryDate.toDays + i)
    · rfl
    · simp only [Bool.not_true, Bool.false_or, decide_eq_true_eq]
      exact H _ hp

/-- Art. 28(1): stays adding up to at most 180 days in a second Member State always comply. -/
theorem shortTerm_of_total_le (h : List Stay) (ht : (h.map Stay.length).sum ≤ 180) :
    ShortTermOk (presence h) :=
  (shortTermOk_iff _).2 fun s => Nat.le_trans (cnt_presence_le s h 360) ht

/-- Art. 28(1): non-vacuity witness, a single stay of 180 days (1 January to 29 June 2026). -/
theorem oneStay180_ok :
    ShortTermOk (presence [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 6, 29⟩ }]) :=
  shortTerm_of_total_le _ (by decide)

/-- Art. 28(1) and 28(7)(c): days already used in the 360-day period ending on `d`. -/
def daysUsed360 (h : List Stay) (d : Date) : Nat := windowDays360 (presence h) d.toDays

/-- Art. 28(1): days still available on `d` (0 when the maximum is reached). -/
def remainingDays360 (h : List Stay) (d : Date) : Nat := 180 - daysUsed360 h d

/-- Art. 29(1): a researcher planning more than 180 days in one second Member State is in
    long-term mobility. -/
def longTermMobility (plannedDays : Nat) : Bool := decide (180 < plannedDays)

/-- Art. 29(1), second subparagraph, and 29(3)(d): the planned days within the national
    maximum, if any. -/
def longTermWithinMax (l : NationalLaw) (days : Nat) : Bool :=
  l.longTermMobilityMaxDays.all (days ≤ ·)

/-- Art. 29(1): in a compliant Member State, 360 days of long-term mobility are always
    possible. -/
theorem longTerm_360 (l : NationalLaw) (h : l.compliant = true) : longTermWithinMax l 360 = true := by
  simp only [NationalLaw.compliant, Bool.and_eq_true] at h
  exact h.1.2

/-- Arts. 28(7), 30(2) and 31(7): last day for the second Member State to object, 30 days after
    the complete notification. -/
def objectionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 30)

/-- Art. 29(2)(b): last day for the decision on long-term mobility, 90 days after the complete
    application. -/
def longTermDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.days 90)

/-- Art. 29(2)(d)(ii) and (e): an application made at least 30 days before `start` (the start
    of long-term mobility or the end of short-term mobility), where required. -/
def earlyApplicationOk (l : NationalLaw) (applied start : Date) : Bool :=
  !l.requireEarlyMobilityApplication || decide (applied.toDays + 30 ≤ start.toDays)

/-- Art. 31(1): the route for a student's mobility to a second Member State. -/
inductive StudentRoute where
  /-- Art. 31(1), first subparagraph, and (2) to (10): mobility under the first authorisation,
      with notification where required. -/
  | mobility
  /-- Art. 31(1), second subparagraph: a full application under Arts. 7 and 11. -/
  | fullApplication
  /-- Beyond 360 days: not covered by Art. 31(1). -/
  | beyondCap
  deriving DecidableEq, Repr

/-- Art. 31(1): mobility up to 360 days per second Member State for students in a programme or
    agreement; others apply under Arts. 7 and 11. -/
def studentRoute (covered : Bool) (daysInState : Nat) : StudentRoute :=
  if !covered then .fullApplication
  else if daysInState ≤ 360 then .mobility else .beyondCap

/-- Art. 32(4)(b): the first Member State readmits the person on request, even if its
    authorisation expired or was withdrawn during mobility. -/
def mustReadmit (requested : Bool) (_authorisationValid : Bool) : Bool := requested

/-! ## Art. 34: procedure -/

/-- Art. 34(1) and (2): 90 days, or 60 days where the procedure involves an approved host
    entity (Arts. 9 and 15). -/
def decisionPeriodDays (approvedHost : Bool) : Nat := if approvedHost then 60 else 90

/-- Art. 34(1) to (3): last day for the decision, counted from the complete application and
    extended by the days of suspension while information is awaited. -/
def decisionDeadline (hol : List Date) (complete : Date) (approvedHost : Bool)
    (suspendedDays : Nat := 0) : Nat :=
  periodEnd hol complete (.days (decisionPeriodDays approvedHost + suspendedDays))

/-- Helper for Art. 34: a period of `m` days ends no earlier than a period of `n ≤ m` days
    (both of two days or more). -/
theorem periodEnd_days_le (hol : List Date) (d : Date) {n m : Nat} (h2 : 2 ≤ n) (h : n ≤ m) :
    periodEnd hol d (.days n) ≤ periodEnd hol d (.days m) := by
  unfold periodEnd
  have hn : (Period.days n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hm : (Period.days m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  simp only [hn, hm, ↓reduceIte]
  have := nextWorkingDay_mono hol (show (Period.days n).lastDay d ≤ (Period.days m).lastDay d by
    simp only [Period.lastDay]; omega)
  omega

/-- Art. 34(2): an approved host entity never gets a later deadline than the ordinary one. -/
theorem approved_deadline_le (hol : List Date) (d : Date) (s : Nat) :
    decisionDeadline hol d true s ≤ decisionDeadline hol d false s := by
  unfold decisionDeadline decisionPeriodDays
  exact periodEnd_days_le hol d (by simp <;> omega) (by simp <;> omega)

/-- Art. 34(3): a suspension never brings the deadline forward. -/
theorem suspension_mono (hol : List Date) (d : Date) (b : Bool) {s t : Nat} (h : s ≤ t) :
    decisionDeadline hol d b s ≤ decisionDeadline hol d b t := by
  unfold decisionDeadline decisionPeriodDays
  apply periodEnd_days_le hol d <;> split <;> omega

/-- Art. 34(1): the deadline is at least 90 days after the complete application. -/
theorem decision_after_90 (hol : List Date) (d : Date) :
    d.toDays + 90 ≤ decisionDeadline hol d false := by
  unfold decisionDeadline decisionPeriodDays
  exact days_le_periodEnd hol d _

/-- Art. 34(4) and (5), with C-949/19, C-14/23 and C-299/23: the remedies against refusals. -/
structure Remedy where
  /-- Art. 34(4): written reasons. -/
  writtenReasons : Bool := true
  /-- Art. 34(5): a legal challenge is available (C-949/19: also against refusals of a study
      visa within the Directive). -/
  challengeAvailable : Bool := true
  /-- C-949/19: the procedure guarantees, at some stage, a judicial appeal. -/
  judicialStage : Bool := true
  /-- Art. 34(5), second sentence: the notification names the body and the time limit. -/
  notificationNamesForum : Bool := true
  /-- C-14/23 and C-299/23: a new decision can follow an annulment within a short time. -/
  quickNewDecision : Bool := true
  /-- The court may only annul (C-14/23, point 2). -/
  annulmentOnly : Bool := false
  /-- An urgent exceptional appeal exists (C-299/23). -/
  urgentAppeal : Bool := false
  /-- The court may substitute its assessment or adopt a new decision (C-299/23). -/
  substitution : Bool := false
  deriving DecidableEq, Repr

/-- Art. 34(4) and (5) as interpreted in C-949/19, C-14/23 and C-299/23. -/
def remedyOk (r : Remedy) : Bool :=
  r.writtenReasons && r.challengeAvailable && r.judicialStage && r.notificationNamesForum &&
  r.quickNewDecision

/-- C-14/23 and C-299/23: neither an urgent appeal nor a power of substitution is required, and
    an annulment-only action is enough. -/
theorem remedy_independent (r : Remedy) (a u s : Bool) :
    remedyOk { r with annulmentOnly := a, urgentAppeal := u, substitution := s } = remedyOk r := by
  rfl

/-- C-949/19: without a judicial stage the remedy system fails Art. 34(5). -/
theorem remedy_needs_court (r : Remedy) (h : r.judicialStage = false) : remedyOk r = false := by
  simp [remedyOk, h]

end EuLaw.Migration.StudentsResearchers
