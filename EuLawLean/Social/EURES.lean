import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.Comitology
import EuLawLean.GDPR.LawfulBasis

/-!
# Regulation (EU) 2016/589: the EURES network

Source: Regulation (EU) 2016/589 of the European Parliament and of the Council of 13 April 2016
on a European network of employment services (EURES), workers' access to mobility services and
the further integration of labour markets, and amending Regulations (EU) No 492/2011 and (EU)
No 1296/2013, OJ L 107, 22.4.2016, p. 1, ELI <http://data.europa.eu/eli/reg/2016/589/oj>,
CELEX 32016R0589. Version used: the consolidated text 02016R0589-20190731, retrieved from CELLAR
on 11 December 2026 (<http://publications.europa.eu/resource/celex/02016R0589-20190731>). It
incorporates the only amending act recorded by CELLAR, Regulation (EU) 2019/1149 establishing a
European Labour Authority (M1), which rewrote Art. 1(a), (b) and (f), added Art. 3(8), replaced
Art. 4(2), Art. 7(1)(a) and (e), Art. 8(1) introductory words and (1)(a)(i), Art. 8(2) and (3),
Art. 9(2)(b), Art. 14(1), Art. 16(6), Art. 19(1) and Art. 29: the European Coordination Office
is now established within, and managed by, the European Labour Authority. The earlier wording
is not modelled.

Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 3: (3) a job vacancy is an offer of employment that would make the successful applicant a
  worker for the purposes of Art. 45 TFEU; (6) a frontier worker is employed in one Member State
  and resides in another, to which the worker returns as a rule daily or at least once a week.
* Art. 7(1): the network comprises (a) the European Coordination Office, established within the
  European Labour Authority, (b) the national coordination offices (NCOs), which may be the PES,
  (c) the EURES Members: (i) the PES appointed under Art. 10 and (ii) organisations admitted under
  Art. 11 (or, transitionally, under Art. 40), (d) the EURES Partners admitted under Art. 11 (or
  Art. 40), (e) the Commission. Art. 7(2): social partners may become Members or Partners.
* Art. 8(2): the Coordination Office is managed by the Authority; Art. 8(3): it draws up
  multiannual work programmes after consulting the Coordination Group and the Commission.
* Art. 9(1): Member States designate the NCOs and notify the Coordination Office.
* Art. 10: the PES appointed as EURES Members meet at least the minimum common criteria of
  Annex I (Art. 10(2)) and may act through organisations under their responsibility (Art. 10(3)).
* Art. 11(1): an admission system in place by 13 May 2018 at the latest, transparent,
  proportionate, respecting equal treatment and due process, with remedies. Art. 11(2): national
  criteria contain at least Annex I and may add criteria. Art. 11(3): a Member applicant
  undertakes all tasks (a), (b) and (c) of Art. 12(2). Art. 11(4): a Partner applicant duly
  justifies that it can fulfil no more than two of those tasks on grounds of scale, financial
  resources and nature of its services, and undertakes at least one. Art. 11(5): Member States
  shall admit applicants that fulfil the criteria. Art. 11(6): refusals for non-compliance with
  point 1 of Section 1 of Annex I are reported to the Coordination Office. Art. 11(7): admission
  is revoked when the criteria cease to be fulfilled.
* Art. 12(2): Members fulfil all of tasks (a) contributing vacancies, (b) contributing job
  applications and CVs, (c) support services; Partners at least one. Art. 12(3): all vacancies
  made publicly available with them, and the job applications and CVs consented to, go to the
  EURES portal.
* Art. 14(1) and (4): the Coordination Group is composed of the Commission, the Coordination
  Office and the NCOs; the Office chairs it; the social partners at Union level may attend.
* Art. 17(1): each Member State makes available to the EURES portal (a) all vacancies made
  publicly available through PES and those of the Members and, where relevant, Partners, and
  (b) all job applications and CVs, if the workers consented; second subparagraph: an optional
  mechanism for employers to opt out on a duly justified request based on skills and competence
  requirements. Art. 17(2): Member States may exclude (a) vacancies open only to citizens of a
  specific country, (b) apprenticeships and traineeships mainly of a learning character that are
  part of national education systems or publicly funded under active labour market policies,
  (c) other vacancies under active labour market policies. Art. 17(3): consent explicit,
  unambiguous, freely given, specific and informed, withdrawable at any time. Art. 17(4): minors'
  consent is given together with that of their parents or legal guardians.
* Art. 19(3): inventory of national classifications within three years of the adoption of the
  European list (date of adoption a parameter).
* Art. 20(1): assistance with registration on the EURES portal, upon request, free of charge.
* Art. 21(3): support services under Arts. 22, 25(1), 26 and, where relevant, 27 are free, those
  for workers under Art. 23 are free, those for employers under Art. 24 may carry a fee.
  Art. 21(4): any fee is no higher than for comparable services. Art. 21(6): Members under
  Art. 7(1)(c)(ii) and Partners may offer their services only online.
* Art. 22(1): basic information on the portal and the network.
* Art. 23(2) and (3): services to workers on request: (a) living and working conditions, (b)
  Art. 9(4) information, (c) job applications and CVs, (d) placement or mobility plan, (e)
  referral, the last three "where appropriate"; further assistance on a reasonable request.
* Art. 24(2) and (3): services to employers on request: (a) rules on recruitment from another
  Member State, (b) job requirements "where appropriate"; further assistance where requested and
  there is a reasonable likelihood of recruitment within the Union; individual guidance on
  vacancy requirements where requested.
* Art. 25(1): general post-recruitment information on request; Art. 25(2): direct
  post-recruitment assistance may be provided for a fee.
* Art. 26(1): requests for specific information on social security, taxation and the like are
  referred to the national competent authorities.
* Art. 27(1): Members or Partners in cross-border structures inform frontier workers and
  employers.
* Art. 28: access to active labour market measures is not limited solely because the worker
  seeks a job in another Member State.
* Art. 30(3) and Art. 31: annual national work programmes drawn up by the NCOs, stating (a) the
  main activities, (b) the resources, (c) monitoring and evaluation; joint review with the
  Coordination Office before adoption by the NCO; social partners at Union level may comment.
* Art. 35: ex post evaluation by 13 May 2021.
* Art. 36(2): delegation for five years from 12 May 2016, tacitly extended; report nine months
  and opposition three months before the end of each period. Art. 36(3): revocation takes
  effect the day after publication or at a later date specified. Art. 36(5): two months for
  objections, extended by two months.
* Art. 37: implementing acts under Arts. 11(8) and 31(5) follow the advisory procedure; those
  under Arts. 17(8), 19(2), 19(6) and 32(3) the examination procedure; Art. 19(2): where the
  committee delivers no opinion, the draft is not adopted (third subparagraph of Art. 5(4) of
  Regulation (EU) No 182/2011).
* Art. 39(1)(b): Art. 13(1) of Regulation (EU) No 492/2011 deleted with effect from 13 May 2018.
* Art. 40: organisations designated as EURES Partners or Associated EURES Partners under
  Implementing Decision 2012/733/EU on 12 May 2016 may participate without admission until
  13 May 2019, if they undertake the relevant obligations.
* Art. 41: entry into force on the twentieth day following publication (12 May 2016);
  Art. 12(3) and Art. 17(1) to (7) apply from 13 May 2018.
* Annex I: five criteria on service delivery (Section 1) and six on participation in the network
  (Section 2).
* Art. 34 still refers to Directive 95/46/EC and Regulation (EC) No 45/2001; the consent of
  Art. 17(3) reuses `EuLaw.GDPR.LawfulBasis.Consent` (see Assumptions).

No judgment of the Court of Justice is relied on.

## Assumptions

* Art. 11(4): a Partner applicant undertakes between one and two tasks; an organisation able
  and willing to undertake all three applies as a Member (Art. 11(3)).
* Art. 11(5) and (7): admission and revocation are bound decisions on the criteria; the
  qualitative criteria of Annex I and the national additional criteria are findings (inputs).
* Art. 11(6): only refusals in which point 1 of Section 1 of Annex I is not met are notified,
  whatever the other grounds.
* Art. 21(6): PES, by contrast, may not offer their EURES services only online (the provision
  names the other Members and the Partners only).
* Art. 12(2) and Arts. 22 to 26: "where relevant" for Partners is read as: the Partner was
  admitted for the task concerned (vacancies, job applications and CVs, or support services).
  Art. 27(1) applies to every Member or Partner taking part in a cross-border structure.
* Art. 17(1)(a): the duty concerns publicly available vacancies; an exclusion of Art. 17(2) or
  the employer opt-out applies only if the Member State has exercised that option.
* Art. 17(3) and (4): consent and its withdrawal are recorded with
  `EuLaw.GDPR.LawfulBasis.Consent` (day numbers); the flag `explicit` of that structure is the
  explicit consent, and `parental` the parents' or guardians' consent, required in addition for
  minors. Minority follows national law and is an input. The references in Art. 34 to
  Directive 95/46/EC and Regulation (EC) No 45/2001 are read as references to their successors,
  Regulation (EU) 2016/679 and Regulation (EU) 2018/1725; this reading is not modelled further.
* Art. 3(6): "at least once a week" means at most seven days between returns.
* Art. 28: a limitation is unlawful when the cross-border search is its only ground.
* Art. 40: "until 13 May 2019" includes that day.
* Arts. 19(3), 35 and 36: periods in years and months are computed with `Date.addMonths`.

## Not modelled

Arts. 1, 2, 4 to 6 (subject matter, scope, accessibility, objectives), Art. 8(1), most of
Art. 9, Arts. 13, 15, 16 (joint duties, trade mark, cooperation), Art. 18 (access to the
portal), Art. 19 except paragraphs (2) and (3), Art. 29, Art. 30(1), (2) and (4), Arts. 32 to 34,
Art. 38 (amendments to Regulation (EU) No 1296/2013), Annex II.
-/

namespace EuLaw.Social.EURES

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 11, 35, 40 and 41) -/

/-- Art. 41(1): publication in OJ L 107 of 22 April 2016. -/
def published : Date := ⟨2016, 4, 22⟩

/-- Art. 41(1): entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 41(1): the Regulation entered into force on 12 May 2016. -/
theorem inForce_eq : inForce = ⟨2016, 5, 12⟩ := by decide

/-- Art. 11(1): latest date for the national admission systems. -/
def admissionSystemDeadline : Date := ⟨2018, 5, 13⟩

/-- Art. 41(2): Art. 12(3) and Art. 17(1) to (7) apply from 13 May 2018; Art. 39(1)(b): Art. 13(1)
    of Regulation (EU) No 492/2011 is deleted with effect from the same day. -/
def clearanceApplies : Date := ⟨2018, 5, 13⟩

/-- Art. 40: end of the transitional period for organisations under Implementing Decision
    2012/733/EU. -/
def transitionEnd : Date := ⟨2019, 5, 13⟩

/-- Art. 35: the ex post evaluation report is due by 13 May 2021. -/
def evaluationDue : Date := ⟨2021, 5, 13⟩

/-- Arts. 11(1), 35, 40 and 41: the dates of the Regulation are in order. -/
theorem dates_ordered :
    inForce < admissionSystemDeadline ∧ admissionSystemDeadline ≤ clearanceApplies ∧
    clearanceApplies < transitionEnd ∧ transitionEnd < evaluationDue := by decide

/-! ## Delegated and implementing acts (Arts. 36 and 37) -/

/-- Art. 36(2): the delegation runs from 12 May 2016. -/
def delegationStart : Date := ⟨2016, 5, 12⟩

/-- Art. 36(2): the delegation starts on the day of entry into force (Art. 41(1)). -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 36(2): end of the `k`-th five-year period (from 0), tacit extensions assumed. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 36(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 36(2): last day for the Parliament or the Council to oppose the tacit extension. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 36(2): the first period ends on 12 May 2021; the report was due by 12 August 2020 and
    any opposition by 12 February 2021. -/
theorem first_delegation_period :
    delegationPeriodEnd 0 = ⟨2021, 5, 12⟩ ∧ delegationReportDue 0 = ⟨2020, 8, 12⟩ ∧
    oppositionDeadline 0 = ⟨2021, 2, 12⟩ := by decide

/-- Art. 36(2): report, opposition deadline and end of the first period are in order. -/
theorem first_delegation_ordered :
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 := by
  decide

/-- Art. 36(3): a revocation takes effect on the day following its publication in the Official
    Journal, or at a later date specified in the decision. -/
def revocationEffect (pub : Date) (later : Option Date) : Date :=
  match later with
  | none => pub.addDays 1
  | some d => if pub.addDays 1 ≤ d then d else pub.addDays 1

/-- Art. 36(3): a revocation never takes effect before the day following publication. -/
theorem revocationEffect_after (pub : Date) (later : Option Date) :
    pub.addDays 1 ≤ revocationEffect pub later := by
  unfold revocationEffect
  cases later with
  | none => exact Nat.le_refl _
  | some d =>
    show pub.addDays 1 ≤ (if pub.addDays 1 ≤ d then d else pub.addDays 1)
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 36(5): end of the objection period after notification of a delegated act, two months,
    extended by two months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 37: the implementing powers of the Regulation. -/
inductive ImplementingPower where
  /-- Art. 11(8): template for the description of national admission systems. -/
  | admissionTemplate
  /-- Art. 17(8): technical standards and formats for the uniform system. -/
  | clearanceStandards
  /-- Art. 19(2): list of skills, competences and occupations of the European classification. -/
  | classificationList
  /-- Art. 19(6): technical standards for automated matching. -/
  | matchingStandards
  /-- Art. 31(5): templates for the exchange of information on work programmes. -/
  | programmeTemplates
  /-- Art. 32(3): uniform specifications for data collection and analysis. -/
  | dataSpecifications
  deriving DecidableEq, Repr

/-- Art. 37(2) and (3): the comitology procedure (Regulation (EU) No 182/2011). -/
inductive Procedure where
  /-- Art. 37(2): Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 37(3): Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 11(8), 17(8), 19(2), 19(6), 31(5), 32(3) and 37: procedure for each power. -/
def procedure : ImplementingPower → Procedure
  | .admissionTemplate | .programmeTemplates => .advisory
  | .clearanceStandards | .classificationList | .matchingStandards | .dataSpecifications =>
    .examination

/-- Art. 19(2) with Art. 37(3): the comitology context; for the classification list, the
    draft may not be adopted where the committee delivers no opinion. -/
def committeeContext (p : ImplementingPower) : EuLaw.Institutions.Comitology.Context :=
  { noOpinionBars := decide (p = .classificationList) }

/-- Art. 19(2): a "no opinion" vote on the classification list blocks its adoption. -/
theorem classification_noOpinion_blocks (b)
    (h : EuLaw.Institutions.Comitology.examinationOpinion
      (committeeContext .classificationList).allParticipate b = .noOpinion) :
    EuLaw.Institutions.Comitology.examinationOutcome (committeeContext .classificationList) b =
      .cannotAdopt := by
  have h' : EuLaw.Institutions.Comitology.examinationOpinion true b = .noOpinion := h
  simp [EuLaw.Institutions.Comitology.examinationOutcome, committeeContext, h',
    EuLaw.Institutions.Comitology.NoOpinionBarred]

/-- Art. 19(2): only that power carries the no-opinion bar, and it uses the examination
    procedure. -/
theorem noOpinionBar_examination (p : ImplementingPower)
    (h : (committeeContext p).noOpinionBars = true) : procedure p = .examination := by
  cases p <;> simp_all [committeeContext, procedure]

/-- Art. 19(3): deadline for the initial inventory of national classifications, three years
    after the adoption of the list of Art. 19(2) (a parameter). -/
def inventoryDeadline (listAdopted : Date) : Date := listAdopted.addMonths 36

/-- Art. 19(3): the inventory deadline is not before the adoption of the list. -/
theorem inventoryDeadline_after {d : Date} (hd : d.Valid) : d ≤ inventoryDeadline d :=
  Date.toDays_le_addMonths hd 36

/-! ## Network composition (Arts. 7 to 10 and 14) -/

/-- Art. 7(1): the categories of organisation in the EURES network. -/
inductive Category where
  /-- Art. 7(1)(a): the European Coordination Office. -/
  | coordinationOffice
  /-- Art. 7(1)(b): a national coordination office. -/
  | nco
  /-- Art. 7(1)(c): a EURES Member. -/
  | member
  /-- Art. 7(1)(d): a EURES Partner. -/
  | partner
  /-- Art. 7(1)(e): the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 7(1): all five categories. -/
def Category.all : List Category := [.coordinationOffice, .nco, .member, .partner, .commission]

/-- Art. 7(1) and Art. 8(2), as amended by Regulation 2019/1149: the Union bodies concerned. -/
inductive UnionBody where
  /-- The Commission. -/
  | commission
  /-- The European Labour Authority (Art. 3(8)). -/
  | ela
  deriving DecidableEq, Repr

/-- Art. 7(1)(a): the body within which the Coordination Office is established. -/
def coordinationOfficeWithin : UnionBody := .ela

/-- Art. 8(2): the body managing the Coordination Office. -/
def coordinationOfficeManagedBy : UnionBody := .ela

/-- Arts. 7(1)(a) and 8(2): the Office is established within, and managed by, the Authority. -/
theorem coordinationOffice_in_ela :
    coordinationOfficeWithin = .ela ∧ coordinationOfficeManagedBy = .ela := ⟨rfl, rfl⟩

/-- Art. 8(3): the Coordination Office draws up multiannual work programmes; Art. 31(1): the
    NCOs draw up annual ones. -/
inductive ProgrammeKind where
  /-- Art. 8(3). -/
  | multiannual
  /-- Art. 31(1). -/
  | annual
  deriving DecidableEq, Repr

/-- Arts. 8(3) and 31(1): the kind of work programme drawn up by each category. -/
def programmeKind : Category → Option ProgrammeKind
  | .coordinationOffice => some .multiannual
  | .nco => some .annual
  | _ => none

/-- Art. 14(1): members of the Coordination Group. -/
inductive GroupSeat where
  /-- Representative of the Commission. -/
  | commission
  /-- Representative of the Coordination Office, which chairs (Art. 14(4)). -/
  | coordinationOffice
  /-- Representative of the NCO of a Member State. -/
  | nco (s : MemberState)
  deriving DecidableEq, Repr

/-- Art. 14(4): the Coordination Office chairs the Coordination Group. -/
def groupChair : GroupSeat := .coordinationOffice

/-- Art. 14(1) and (4): who may attend the Coordination Group meetings: its members, and the
    representatives of the social partners at Union level (who are not members). -/
def mayAttendGroup (seat : Option GroupSeat) (unionSocialPartner : Bool) : Bool :=
  seat.isSome || unionSocialPartner

/-- Art. 3(1) and Art. 7(2): kinds of organisation. -/
inductive OrgKind where
  /-- Art. 3(1): a public employment service. -/
  | pes
  /-- Art. 7(2): a social partner organisation. -/
  | socialPartner
  /-- Art. 3(2): another employment service (for example a private agency). -/
  | employmentService
  /-- Any other organisation lawfully operating in a Member State (Art. 11(3), (4)). -/
  | other
  deriving DecidableEq, Repr

/-! ## Tasks (Arts. 11(3), 11(4) and 12(2)) -/

/-- Art. 12(2): the tasks a Member or Partner undertakes. -/
structure Tasks where
  /-- Art. 12(2)(a): contributing to the pool of job vacancies. -/
  vacancies : Bool
  /-- Art. 12(2)(b): contributing to the pool of job applications and CVs. -/
  applications : Bool
  /-- Art. 12(2)(c): providing support services under Arts. 23, 24, 25(1), 26 and 27. -/
  support : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2): how many of the tasks (a) to (c) are undertaken. -/
def Tasks.count (t : Tasks) : Nat := t.vacancies.toNat + t.applications.toNat + t.support.toNat

/-- Arts. 11(3) and 12(2): a Member fulfils all of tasks (a), (b) and (c). -/
def Tasks.member (t : Tasks) : Bool := t.vacancies && t.applications && t.support

/-- Arts. 11(4) and 12(2): a Partner fulfils at least one, and no more than two, of the tasks. -/
def Tasks.partner (t : Tasks) : Bool := decide (1 ≤ t.count) && decide (t.count ≤ 2)

/-- Art. 12(2): the Member task profile is exactly all three tasks. -/
theorem Tasks.member_iff_count (t : Tasks) : t.member = true ↔ t.count = 3 := by
  cases t with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

/-- Arts. 11(3) and 11(4): the Member and Partner task profiles are mutually exclusive. -/
theorem Tasks.member_partner_exclusive (t : Tasks) :
    ¬ (t.member = true ∧ t.partner = true) := by
  cases t with
  | mk a b c => cases a <;> cases b <;> cases c <;> decide

/-- Arts. 11(3), 11(4) and 12(2): an organisation undertaking no task can be neither. -/
theorem Tasks.none_neither : (Tasks.mk false false false).member = false ∧
    (Tasks.mk false false false).partner = false := by decide

/-- Arts. 11(3), 11(4) and 12(2): every non-empty task profile fits exactly one role. -/
theorem Tasks.member_or_partner (t : Tasks) (h : 1 ≤ t.count) :
    t.member = true ∨ t.partner = true := by
  cases t with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp_all [Tasks.count, Tasks.member,
      Tasks.partner] <;> decide

/-! ## Annex I: minimum common criteria -/

/-- Annex I: the minimum common criteria (Arts. 10(2) and 11(2)). -/
inductive Criterion where
  /-- Section 1, point 1: mechanisms to ensure compliance with labour standards and legal
      requirements, including data protection and vacancy data quality. -/
  | compliance
  /-- Section 1, point 2: capacity to offer clearance or support services. -/
  | serviceCapacity
  /-- Section 1, point 3: easily accessible channels, at least a website. -/
  | channels
  /-- Section 1, point 4: capacity to refer workers and employers. -/
  | referral
  /-- Section 1, point 5: free support services for workers (Art. 21(3) second subparagraph). -/
  | freeWorkerServices
  /-- Section 2, point 1: timely and reliable delivery of the data of Art. 12(6). -/
  | dataDelivery
  /-- Section 2, point 2: compliance with technical standards and formats. -/
  | standards
  /-- Section 2, point 3: contribution to programming and reporting to the NCO. -/
  | programming
  /-- Section 2, point 4: appropriate human resources. -/
  | resources
  /-- Section 2, point 5: staff quality and common training programme (Art. 8(1)(a)(iii)). -/
  | training
  /-- Section 2, point 6: use of the EURES trade mark only for EURES activities. -/
  | trademark
  deriving DecidableEq, Repr

/-- Annex I: all eleven criteria. -/
def Criterion.all : List Criterion :=
  [.compliance, .serviceCapacity, .channels, .referral, .freeWorkerServices,
   .dataDelivery, .standards, .programming, .resources, .training, .trademark]

/-- Annex I: the section (1, service delivery; 2, participation in the network). -/
def Criterion.section : Criterion → Nat
  | .compliance | .serviceCapacity | .channels | .referral | .freeWorkerServices => 1
  | _ => 2

/-- Annex I: five criteria in Section 1 and six in Section 2. -/
theorem annexI_counts :
    Criterion.all.length = 11 ∧ (Criterion.all.filter (·.section == 1)).length = 5 ∧
    (Criterion.all.filter (·.section == 2)).length = 6 := by decide

/-- Annex I: every criterion is listed. -/
theorem Criterion.mem_all (c : Criterion) : c ∈ Criterion.all := by
  cases c <;> decide

/-- Arts. 10(2) and 11(2): all minimum common criteria of Annex I are met. -/
def meetsAnnexI (met : List Criterion) : Bool := Criterion.all.all (fun c => decide (c ∈ met))

/-! ## PES (Art. 10) -/

/-- Art. 10: a PES appointed by its Member State as a EURES Member. -/
structure PESAppointment where
  /-- Art. 10(1): appointed by the Member State. -/
  appointed : Bool
  /-- Art. 10(1): the Coordination Office has been informed. -/
  officeInformed : Bool
  /-- Art. 10(2): the Annex I criteria met. -/
  met : List Criterion
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the appointment is in order: made, notified, and the PES meets at least
    the Annex I criteria. -/
def PESAppointment.compliant (p : PESAppointment) : Bool :=
  p.appointed && p.officeInformed && meetsAnnexI p.met

/-- Art. 10(3): a PES may fulfil its obligations through organisations acting under its
    responsibility (delegation, outsourcing or specific agreements). -/
def mayActThrough (underPESResponsibility : Bool) : Bool := underPESResponsibility

/-! ## Admission (Art. 11) -/

/-- Art. 11(1) and (2): a Member State's admission system. -/
structure AdmissionSystem where
  /-- Art. 11(1): date from which the system is in place. -/
  inPlaceFrom : Date
  /-- Art. 11(2): identifiers of the additional national criteria. -/
  additional : List Nat := []
  /-- Art. 11(1): transparent and proportionate. -/
  transparentProportionate : Bool := true
  /-- Art. 11(1): respects equal treatment of applicants and due process of law. -/
  equalTreatmentDueProcess : Bool := true
  /-- Art. 11(1): provides remedies ensuring effective legal protection. -/
  remedies : Bool := true
  deriving DecidableEq, Repr

/-- Art. 11(1): the system meets the requirements of the Regulation and is in place by
    13 May 2018. -/
def AdmissionSystem.compliant (s : AdmissionSystem) : Bool :=
  decide (s.inPlaceFrom ≤ admissionSystemDeadline) && s.transparentProportionate &&
    s.equalTreatmentDueProcess && s.remedies

/-- Art. 11(3) and (4): the role applied for. -/
inductive Role where
  /-- Art. 11(3): a EURES Member (other than PES). -/
  | member
  /-- Art. 11(4): a EURES Partner. -/
  | partner
  deriving DecidableEq, Repr

/-- Art. 7(1)(c) and (d): the category of a role. -/
def Role.category : Role → Category
  | .member => .member
  | .partner => .partner

/-- Art. 11(3) and (4): an application for admission. -/
structure Applicant where
  /-- Art. 3(1) and 7(2): the kind of organisation. -/
  kind : OrgKind
  /-- Art. 11(3) and (4): lawfully operating in the Member State. -/
  lawfullyOperating : Bool := true
  /-- Annex I criteria met (findings of the national authority). -/
  met : List Criterion := Criterion.all
  /-- Art. 11(2): additional national criteria met. -/
  metAdditional : List Nat := []
  /-- Art. 11(3) and (4): tasks of Art. 12(2) undertaken. -/
  tasks : Tasks
  /-- Art. 11(3) and (4): undertakes all obligations or requirements under the Regulation. -/
  undertakesObligations : Bool := true
  /-- Art. 11(4): duly justifies that it can fulfil no more than two tasks, on grounds of scale,
      financial resources and nature of its services. -/
  justifiesLimitedScope : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(3) and (4): conditions common to both roles; PES are appointed under Art. 10, not
    admitted under Art. 11. -/
def Applicant.baseOk (a : Applicant) : Bool :=
  a.lawfullyOperating && a.kind != .pes && a.undertakesObligations

/-- Art. 11(2): Annex I and the additional national criteria are met. -/
def nationalOk (s : AdmissionSystem) (a : Applicant) : Bool :=
  meetsAnnexI a.met && s.additional.all (fun n => decide (n ∈ a.metAdditional))

/-- Art. 11(3) and (4): the role-specific condition. -/
def roleOk (r : Role) (a : Applicant) : Bool :=
  match r with
  | .member => a.tasks.member
  | .partner => a.justifiesLimitedScope && a.tasks.partner

/-- Art. 11(5): the applicant fulfils the applicable criteria and requirements, so the Member
    State shall admit it. -/
def mustAdmit (s : AdmissionSystem) (r : Role) (a : Applicant) : Bool :=
  a.baseOk && nationalOk s a && roleOk r a

/-- Art. 11(7): an admitted organisation that ceases to fulfil the criteria is revoked. -/
def mustRevoke (s : AdmissionSystem) (r : Role) (a : Applicant) : Bool := !mustAdmit s r a

/-- Art. 11(6): a refusal is notified to the Coordination Office where point 1 of Section 1 of
    Annex I is not met. -/
def refusalNotified (s : AdmissionSystem) (r : Role) (a : Applicant) : Bool :=
  !mustAdmit s r a && !decide (Criterion.compliance ∈ a.met)

/-- Art. 11(2) and (5): additional national criteria can only narrow admission (antitone). -/
theorem mustAdmit_antitone {s s' : AdmissionSystem}
    (h : ∀ n, n ∈ s.additional → n ∈ s'.additional) (r : Role) (a : Applicant)
    (ha : mustAdmit s' r a = true) : mustAdmit s r a = true := by
  simp only [mustAdmit, Bool.and_eq_true] at ha ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := ha
  refine ⟨⟨h1, ?_⟩, h3⟩
  simp only [nationalOk, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h2 ⊢
  exact ⟨h2.1, fun n hn => h2.2 n (h n hn)⟩

/-- Art. 11(2): Annex I is a floor: an applicant missing a criterion is never admitted. -/
theorem not_admitted_without_annexI (s : AdmissionSystem) (r : Role) (a : Applicant)
    (c : Criterion) (hc : c ∉ a.met) : mustAdmit s r a = false := by
  have : meetsAnnexI a.met = false := by
    simp only [meetsAnnexI, List.all_eq_false]
    exact ⟨c, Criterion.mem_all c, by simp [hc]⟩
  simp [mustAdmit, nationalOk, this]

/-- Arts. 10 and 11: a PES is never admitted under Art. 11. -/
theorem pes_not_admitted (s : AdmissionSystem) (r : Role) (a : Applicant)
    (h : a.kind = .pes) : mustAdmit s r a = false := by
  simp [mustAdmit, Applicant.baseOk, h]

/-- Arts. 11(3) and 11(4): an applicant is never admissible in both roles. -/
theorem roles_exclusive (s : AdmissionSystem) (a : Applicant) :
    ¬ (mustAdmit s .member a = true ∧ mustAdmit s .partner a = true) := by
  intro ⟨hm, hp⟩
  simp only [mustAdmit, roleOk, Bool.and_eq_true] at hm hp
  exact Tasks.member_partner_exclusive a.tasks ⟨hm.2, hp.2.2⟩

/-- Art. 11(4): a Partner applicant without the justification is not admitted as Partner. -/
theorem partner_needs_justification (s : AdmissionSystem) (a : Applicant)
    (h : a.justifiesLimitedScope = false) : mustAdmit s .partner a = false := by
  simp [mustAdmit, roleOk, h]

/-- Art. 11(6): a notified refusal is a refusal. -/
theorem refusalNotified_refused (s : AdmissionSystem) (r : Role) (a : Applicant)
    (h : refusalNotified s r a = true) : mustAdmit s r a = false := by
  simp only [refusalNotified, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.1

/-! ## Participation in the network (Arts. 7, 10, 11 and 40) -/

/-- Arts. 7(1)(c), 7(1)(d), 10, 11 and 40: an organisation's standing. -/
structure Organisation where
  /-- Art. 10(1): a PES appointed as EURES Member. -/
  appointedPES : Bool := false
  /-- Art. 11(5): the role for which it was admitted, if any (and not revoked, Art. 11(7)). -/
  admittedAs : Option Role := none
  /-- Art. 40: designated EURES Partner or Associated EURES Partner under Art. 3(c) or (d) of
      Implementing Decision 2012/733/EU on 12 May 2016. -/
  legacy2012 : Bool := false
  /-- Art. 40: the role in which the legacy organisation participates. -/
  legacyRole : Role := .partner
  /-- Art. 40: it undertook to fulfil the relevant obligations. -/
  legacyUndertaking : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 7(1)(c), 7(1)(d), 10, 11 and 40: the category of the organisation on date `d`, if it
    is part of the network. -/
def Organisation.category (o : Organisation) (d : Date) : Option Category :=
  if o.appointedPES then some .member
  else match o.admittedAs with
    | some r => some r.category
    | none =>
      if o.legacy2012 && o.legacyUndertaking && decide (d ≤ transitionEnd) then
        some o.legacyRole.category
      else none

/-- Art. 40: after 13 May 2019 a legacy organisation not admitted under Art. 11 is out of the
    network. -/
theorem legacy_out_after_transition (o : Organisation) (d : Date)
    (hp : o.appointedPES = false) (ha : o.admittedAs = none) (hd : transitionEnd < d) :
    o.category d = none := by
  have h1 : transitionEnd.toDays < d.toDays := hd
  have hn : decide (d ≤ transitionEnd) = false := by
    apply decide_eq_false
    show ¬ d.toDays ≤ transitionEnd.toDays
    omega
  simp [Organisation.category, hp, ha, hn]

/-- Art. 40: on 13 May 2019 a legacy organisation with an undertaking still participates. -/
theorem legacy_in_on_last_day (o : Organisation) (hp : o.appointedPES = false)
    (ha : o.admittedAs = none) (hl : o.legacy2012 = true) (hu : o.legacyUndertaking = true) :
    o.category transitionEnd = some o.legacyRole.category := by
  simp [Organisation.category, hp, ha, hl, hu]
  exact Nat.le_refl _

/-! ## Job vacancies (Arts. 3(3), 12(3) and 17(1), (2)) -/

/-- Arts. 12(3) and 17(1): the channel through which a vacancy, job application or CV is
    available. -/
inductive Channel where
  /-- A PES. -/
  | pes
  /-- A EURES Member other than PES (Art. 7(1)(c)(ii)). -/
  | member
  /-- A EURES Partner. -/
  | partner
  deriving DecidableEq, Repr

/-- Art. 17(2) and the second subparagraph of Art. 17(1): the grounds on which a vacancy may be
    kept off the EURES portal. -/
inductive Exclusion where
  /-- Art. 17(2)(a): open only to citizens of a specific country. -/
  | nationalsOnly
  /-- Art. 17(2)(b): apprenticeships and traineeships mainly of a learning character, part of
      national education systems or publicly funded under active labour market policies. -/
  | learningApprenticeship
  /-- Art. 17(2)(c): other vacancies under active labour market policies. -/
  | activeLabourMarketPolicy
  /-- Art. 17(1) second subparagraph: the employer's duly justified opt-out on the basis of the
      skills and competence requirements of the job. -/
  | employerOptOut
  deriving DecidableEq, Repr

/-- Arts. 3(3), 12(3) and 17(1)(a): a vacancy. -/
structure Vacancy where
  /-- Art. 17(1)(a): the channel. -/
  channel : Channel := .pes
  /-- Art. 12(2)(a): for a Partner, whether it contributes vacancies ("where relevant"). -/
  partnerContributes : Bool := false
  /-- Art. 17(1)(a): made publicly available. -/
  publiclyAvailable : Bool := true
  /-- Art. 3(3): the successful applicant would be a worker under Art. 45 TFEU. -/
  workerUnderArt45 : Bool := true
  /-- The grounds of Art. 17(2) and the opt-out that the facts meet. -/
  grounds : List Exclusion := []
  deriving DecidableEq, Repr

/-- Arts. 17(1) and 17(2): the options the Member State has exercised ("may"). -/
abbrev Options := List Exclusion

/-- Art. 3(3): an offer of employment is a job vacancy within the Regulation. -/
def Vacancy.isJobVacancy (v : Vacancy) : Bool := v.workerUnderArt45

/-- Art. 17(1)(a) and Art. 12(3): the channel is one whose vacancies go to the portal. -/
def Vacancy.channelCovered (v : Vacancy) : Bool :=
  match v.channel with
  | .pes | .member => true
  | .partner => v.partnerContributes

/-- Arts. 17(1) and 17(2): the vacancy falls under an option the Member State exercised. -/
def Vacancy.excluded (opts : Options) (v : Vacancy) : Bool :=
  v.grounds.any (fun g => decide (g ∈ opts))

/-- Arts. 12(3), 17(1)(a), 17(2) and 41(2): the vacancy must be made available to the EURES
    portal on date `d`. -/
def vacancyMustBePublished (opts : Options) (v : Vacancy) (d : Date) : Bool :=
  decide (clearanceApplies ≤ d) && v.isJobVacancy && v.publiclyAvailable && v.channelCovered &&
    !v.excluded opts

/-- Art. 41(2): no duty before 13 May 2018. -/
theorem no_vacancy_duty_before (opts : Options) (v : Vacancy) (d : Date)
    (h : d < clearanceApplies) : vacancyMustBePublished opts v d = false := by
  have h1 : d.toDays < clearanceApplies.toDays := h
  have hn : decide (clearanceApplies ≤ d) = false := by
    apply decide_eq_false
    show ¬ clearanceApplies.toDays ≤ d.toDays
    omega
  simp [vacancyMustBePublished, hn]

/-- Art. 17(2): the exclusions are options: a ground the Member State has not exercised does not
    exclude. -/
theorem not_excluded_without_options (v : Vacancy) : v.excluded [] = false := by
  simp [Vacancy.excluded]

/-- Art. 17(2): exercising more options can only exclude more vacancies (monotone). -/
theorem excluded_mono {o o' : Options} (h : ∀ g, g ∈ o → g ∈ o') (v : Vacancy)
    (hx : v.excluded o = true) : v.excluded o' = true := by
  simp only [Vacancy.excluded, List.any_eq_true, decide_eq_true_eq] at hx ⊢
  obtain ⟨g, hg, ho⟩ := hx
  exact ⟨g, hg, h g ho⟩

/-- Art. 17(2): exercising more options can only reduce the vacancies to publish (antitone). -/
theorem vacancy_duty_antitone {o o' : Options} (h : ∀ g, g ∈ o → g ∈ o') (v : Vacancy)
    (d : Date) (hp : vacancyMustBePublished o' v d = true) :
    vacancyMustBePublished o v d = true := by
  simp only [vacancyMustBePublished, Bool.and_eq_true, Bool.not_eq_true'] at hp ⊢
  refine ⟨hp.1, ?_⟩
  cases hx : v.excluded o with
  | false => rfl
  | true => rw [excluded_mono h v hx] at hp; exact absurd hp.2 (by simp)

/-- Arts. 17(1)(a) and 41(2): from 13 May 2018 a public PES vacancy with no ground is
    published, whatever options the Member State exercised. -/
theorem pes_vacancy_published (opts : Options) (v : Vacancy) (d : Date)
    (hd : clearanceApplies ≤ d) (hc : v.channel = .pes) (hw : v.workerUnderArt45 = true)
    (hpub : v.publiclyAvailable = true) (hg : v.grounds = []) :
    vacancyMustBePublished opts v d = true := by
  have hd' : decide (clearanceApplies ≤ d) = true := decide_eq_true hd
  simp [vacancyMustBePublished, Vacancy.isJobVacancy, Vacancy.channelCovered,
    Vacancy.excluded, hd', hc, hw, hpub, hg]

/-! ## Job applications and CVs (Arts. 12(3), 17(1)(b), 17(3) and 17(4)) -/

/-- Art. 17(1)(b), (3) and (4): a job application or CV. Consent times are day numbers
    (`Date.toDays`). -/
structure CV where
  /-- Art. 17(1)(b): the channel. -/
  channel : Channel := .pes
  /-- Art. 12(2)(b): for a Partner, whether it contributes applications and CVs. -/
  partnerContributes : Bool := false
  /-- Art. 17(3): the worker's consent, if any, with withdrawal (Art. 17(3) second sentence),
      explicitness (`explicit`) and the parents' or guardians' consent (`parental`). -/
  consent : Option EuLaw.GDPR.LawfulBasis.Consent := none
  /-- Art. 17(3): unambiguous. -/
  unambiguous : Bool := true
  /-- Art. 17(3): freely given. -/
  freelyGiven : Bool := true
  /-- Art. 17(3): specific. -/
  specific : Bool := true
  /-- Art. 17(3): informed. -/
  informed : Bool := true
  /-- Art. 17(4): the worker is a minor under national law. -/
  minor : Bool := false
  deriving Repr

/-- Art. 17(3) and (4): the worker's consent is valid on day `t`. -/
def CV.consentValid (cv : CV) (t : Nat) : Bool :=
  match cv.consent with
  | none => false
  | some c => c.inEffect t && c.explicit && cv.unambiguous && cv.freelyGiven && cv.specific &&
      cv.informed && (!cv.minor || c.parental)

/-- Art. 17(1)(b) and Art. 12(3): the channel is one whose CVs go to the portal. -/
def CV.channelCovered (cv : CV) : Bool :=
  match cv.channel with
  | .pes | .member => true
  | .partner => cv.partnerContributes

/-- Arts. 12(3), 17(1)(b), 17(3), 17(4) and 41(2): the job application or CV must be made
    available to the EURES portal on date `d`. -/
def cvMustBePublished (cv : CV) (d : Date) : Bool :=
  decide (clearanceApplies ≤ d) && cv.channelCovered && cv.consentValid d.toDays

/-- Art. 17(1)(b): no CV without consent. -/
theorem no_cv_without_consent (cv : CV) (d : Date) (h : cv.consent = none) :
    cvMustBePublished cv d = false := by
  simp [cvMustBePublished, CV.consentValid, h]

/-- Art. 17(3): after withdrawal the CV is no longer made available. -/
theorem no_cv_after_withdrawal (cv : CV) (c : EuLaw.GDPR.LawfulBasis.Consent) (w : Nat)
    (d : Date) (hc : cv.consent = some c) (hw : c.withdrawnAt = some w) (hd : w ≤ d.toDays) :
    cvMustBePublished cv d = false := by
  have hn : decide (d.toDays < w) = false := decide_eq_false (by omega)
  simp [cvMustBePublished, CV.consentValid, EuLaw.GDPR.LawfulBasis.Consent.inEffect, hc, hw, hn]

/-- Art. 17(4): a minor's CV is not made available without the parents' or guardians'
    consent. -/
theorem no_minor_cv_without_parents (cv : CV) (c : EuLaw.GDPR.LawfulBasis.Consent) (d : Date)
    (hc : cv.consent = some c) (hm : cv.minor = true) (hp : c.parental = false) :
    cvMustBePublished cv d = false := by
  simp [cvMustBePublished, CV.consentValid, hc, hm, hp]

/-- Art. 17(3): consent that is not explicit is not enough. -/
theorem no_cv_without_explicit (cv : CV) (c : EuLaw.GDPR.LawfulBasis.Consent) (d : Date)
    (hc : cv.consent = some c) (he : c.explicit = false) :
    cvMustBePublished cv d = false := by
  simp [cvMustBePublished, CV.consentValid, hc, he]

/-! ## Frontier workers (Art. 3(6)) -/

/-- Art. 3(6): a frontier worker: employed in one Member State, resident in another, returning
    at least once a week (`maxDaysBetweenReturns` at most 7). -/
def isFrontierWorker (employment residence : MemberState) (employed : Bool)
    (maxDaysBetweenReturns : Nat) : Bool :=
  employed && decide (employment ≠ residence) && decide (maxDaysBetweenReturns ≤ 7)

/-! ## Support services (Arts. 20 to 28) -/

/-- Arts. 20 and 22 to 27: the services. -/
inductive Service where
  /-- Art. 20(1): assistance with registration on the EURES portal. -/
  | registration
  /-- Art. 22(1): basic information on the portal and the network. -/
  | basicInfo
  /-- Art. 23(2)(a): living and working conditions in the country of destination. -/
  | livingWorkingConditions
  /-- Art. 23(2)(b): assistance with the information of Art. 9(4). -/
  | nationalInformation
  /-- Art. 23(2)(c): assistance with job applications and CVs. -/
  | cvAssistance
  /-- Art. 23(2)(d): placement in an individual action plan or mobility plan. -/
  | mobilityPlan
  /-- Art. 23(2)(e): referral of the worker to another Member or Partner. -/
  | workerReferral
  /-- Art. 23(3): further job-search assistance. -/
  | workerFurther
  /-- Art. 24(2)(a): rules on recruitment from another Member State. -/
  | recruitmentRules
  /-- Art. 24(2)(b): job requirements in a vacancy and conformity with the standards. -/
  | vacancyRequirements
  /-- Art. 24(3) first subparagraph: further assistance to employers. -/
  | employerFurther
  /-- Art. 24(3) second subparagraph: individual guidance on vacancy requirements. -/
  | employerGuidance
  /-- Art. 25(1): general post-recruitment information. -/
  | postRecruitmentInfo
  /-- Art. 25(2): post-recruitment assistance provided directly. -/
  | postRecruitmentDirect
  /-- Art. 26(1): referral of requests for specific information to competent authorities. -/
  | specificInformation
  /-- Art. 27(1): information for frontier workers and employers in cross-border regions. -/
  | crossBorder
  deriving DecidableEq, Repr

/-- Arts. 23 and 24: the services addressed to workers only (Art. 23) or employers only
    (Art. 24). -/
def Service.forWorkers : Service → Bool
  | .livingWorkingConditions | .nationalInformation | .cvAssistance | .mobilityPlan
  | .workerReferral | .workerFurther => true
  | _ => false

/-- Arts. 20(1), 21(3) and 25(2): the services for which a fee may be charged: the employer
    services of Art. 24 and direct post-recruitment assistance. -/
def Service.mayCharge : Service → Bool
  | .recruitmentRules | .vacancyRequirements | .employerFurther | .employerGuidance
  | .postRecruitmentDirect => true
  | _ => false

/-- Art. 21(3) and (4): a fee (in cents) is lawful: zero, or a chargeable service at no more
    than the fee for comparable services. -/
def feeLawful (s : Service) (fee comparable : Nat) : Bool :=
  fee == 0 || (s.mayCharge && decide (fee ≤ comparable))

/-- Art. 21(3) second subparagraph and Annex I, Section 1, point 5: worker services are free. -/
theorem worker_services_free (s : Service) (h : s.forWorkers = true) (fee comparable : Nat)
    (hf : feeLawful s fee comparable = true) : fee = 0 := by
  have hm : s.mayCharge = false := by cases s <;> simp_all [Service.forWorkers, Service.mayCharge]
  simp [feeLawful, hm] at hf
  exact hf

/-- Art. 21(4): a lawful fee never exceeds that for comparable services. -/
theorem fee_capped (s : Service) (fee comparable : Nat)
    (hf : feeLawful s fee comparable = true) : fee ≤ comparable := by
  simp only [feeLawful, Bool.or_eq_true, beq_iff_eq, Bool.and_eq_true, decide_eq_true_eq] at hf
  rcases hf with h | h
  · omega
  · exact h.2

/-- Art. 21(3): a service that may not be charged for is lawful only when free. -/
theorem free_service_fee_zero (s : Service) (h : s.mayCharge = false) (fee comparable : Nat)
    (hf : feeLawful s fee comparable = true) : fee = 0 := by
  simp [feeLawful, h] at hf
  exact hf

/-- Arts. 12, 21(6) and 27(1): a provider of support services. -/
structure Provider where
  /-- Art. 7(1)(c)(i): a PES. -/
  isPES : Bool := false
  /-- Art. 7(1)(c) or (d): Member or Partner. -/
  role : Role := .member
  /-- Art. 12(2)(c): for a Partner, admitted for support services ("where relevant"). -/
  partnerSupport : Bool := false
  /-- Art. 27(1): takes part in a cross-border structure such as a cross-border partnership. -/
  crossBorderStructure : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 12(2)(c) and 22 to 26: the provider offers support services (Members always,
    Partners where relevant). -/
def Provider.offersSupport (p : Provider) : Bool :=
  p.role == .member || p.partnerSupport

/-- Art. 21(6): the provider may offer its services only online (Members other than PES, and
    Partners). -/
def Provider.mayBeOnlineOnly (p : Provider) : Bool := !p.isPES

/-- Arts. 20 and 22 to 27: the facts of a request. -/
structure Request where
  /-- The service. -/
  service : Service
  /-- The worker or employer has asked for it. -/
  requested : Bool := true
  /-- Art. 23(3): the worker's request is reasonable. -/
  reasonable : Bool := false
  /-- Art. 24(3): there is a reasonable likelihood of recruitment within the Union. -/
  likelyRecruitment : Bool := false
  /-- Arts. 23(2)(c) to (e) and 24(2)(b): "where appropriate". -/
  appropriate : Bool := true
  /-- Art. 27(1): addressed to a frontier worker or an employer in the cross-border region. -/
  frontier : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 20 and 22 to 26: the trigger of each duty, before the provider conditions. -/
def Request.triggers (r : Request) : Bool :=
  match r.service with
  | .basicInfo => true
  | .registration | .livingWorkingConditions | .nationalInformation | .recruitmentRules
  | .employerGuidance | .postRecruitmentInfo | .specificInformation => r.requested
  | .cvAssistance | .mobilityPlan | .workerReferral | .vacancyRequirements =>
    r.requested && r.appropriate
  | .workerFurther => r.requested && r.reasonable
  | .employerFurther => r.requested && r.likelyRecruitment
  | .postRecruitmentDirect => false
  | .crossBorder => r.frontier

/-- Arts. 20 and 22 to 27: the provider must provide the service. Art. 25(2) is a power, never a
    duty; Art. 27(1) binds whoever takes part in a cross-border structure. -/
def mustProvide (p : Provider) (r : Request) : Bool :=
  match r.service with
  | .crossBorder => p.crossBorderStructure && r.frontier
  | .registration => r.requested
  | _ => p.offersSupport && r.triggers

/-- Art. 24(3): further assistance is owed to an employer only with a reasonable likelihood of
    recruitment within the Union. -/
theorem employerFurther_needs_likelihood (p : Provider) (r : Request)
    (hs : r.service = .employerFurther) (hl : r.likelyRecruitment = false) :
    mustProvide p r = false := by
  simp [mustProvide, Request.triggers, hs, hl]

/-- Art. 25(2): direct post-recruitment assistance is never a duty. -/
theorem postRecruitmentDirect_optional (p : Provider) (r : Request)
    (hs : r.service = .postRecruitmentDirect) : mustProvide p r = false := by
  simp [mustProvide, Request.triggers, hs]

/-- Arts. 12(2) and 23: a Partner not admitted for support services owes no worker service. -/
theorem partner_without_support (p : Provider) (r : Request) (hr : p.role = .partner)
    (hs : p.partnerSupport = false) (hw : r.service.forWorkers = true) :
    mustProvide p r = false := by
  cases h : r.service <;> simp_all [mustProvide, Provider.offersSupport, Service.forWorkers]

/-- Art. 21(6): a PES may not offer its services only online (Assumption). -/
theorem pes_not_online_only (p : Provider) (h : p.isPES = true) : p.mayBeOnlineOnly = false := by
  simp [Provider.mayBeOnlineOnly, h]

/-- Art. 28: a limitation of access to job-search assistance under active labour market
    measures is lawful only if it rests on a ground other than the search for employment in
    another Member State. -/
def almpLimitationLawful (seeksJobInOtherState : Bool) (otherGround : Bool) : Bool :=
  otherGround || !seeksJobInOtherState

/-- Art. 28: the cross-border search alone never justifies a limitation. -/
theorem almp_solely_crossBorder_unlawful : almpLimitationLawful true false = false := rfl

/-! ## Programming cycle (Arts. 30(3) and 31) -/

/-- Art. 31: an annual national work programme. -/
structure WorkProgramme where
  /-- Art. 31(1): the year covered. -/
  year : Nat
  /-- Art. 31(2)(a): the main activities. -/
  mainActivities : Bool := true
  /-- Art. 31(2)(b): the human and financial resources. -/
  resources : Bool := true
  /-- Art. 31(2)(c): monitoring and evaluation arrangements. -/
  monitoring : Bool := true
  /-- Art. 30(3): takes account of the exchange of information and the joint analysis. -/
  takesAccountOfAnalysis : Bool := true
  /-- Art. 31(3): the NCOs and the Coordination Office had the opportunity to review the draft
      together. -/
  jointReview : Bool := true
  /-- Art. 31(4): the social partners at Union level had the opportunity to comment. -/
  socialPartnersHeard : Bool := true
  /-- Art. 31(3): adopted by the NCO after the review. -/
  adoptedByNCO : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 30(3) and 31(2) to (4): the programme is validly adopted. -/
def WorkProgramme.valid (p : WorkProgramme) : Bool :=
  p.mainActivities && p.resources && p.monitoring && p.takesAccountOfAnalysis && p.jointReview &&
    p.socialPartnersHeard && p.adoptedByNCO

/-- Art. 31(1): every year from `first` to `last` has a valid national work programme. -/
def cycleCovered (ps : List WorkProgramme) (first last : Nat) : Bool :=
  (List.range (last + 1 - first)).all (fun i => ps.any (fun p => p.year == first + i && p.valid))

/-- Art. 31(3): without the joint review the programme is not validly adopted. -/
theorem no_valid_programme_without_review (p : WorkProgramme) (h : p.jointReview = false) :
    p.valid = false := by
  simp [WorkProgramme.valid, h]

/-- Art. 31(1): a year without any programme breaks the cycle. -/
theorem cycle_broken (ps : List WorkProgramme) (first last y : Nat) (h1 : first ≤ y)
    (h2 : y ≤ last) (hy : ∀ p, p ∈ ps → p.year ≠ y) : cycleCovered ps first last = false := by
  simp only [cycleCovered, List.all_eq_false, List.mem_range, List.any_eq_true,
    Bool.and_eq_true, beq_iff_eq, not_exists, not_and]
  refine ⟨y - first, by omega, fun p hp hy' => ?_⟩
  exact absurd (by omega : p.year = y) (hy p hp)

end EuLaw.Social.EURES
