import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.DPIA
import EuLawLean.GDPR.Fines
import EuLawLean.GDPR.Rights

/-!
# Directive (EU) 2024/2831: improving working conditions in platform work

Source: Directive (EU) 2024/2831 of the European Parliament and of the Council of 23 October 2024
on improving working conditions in platform work, OJ L, 2024/2831, 11.11.2024, ELI
<http://data.europa.eu/eli/dir/2024/2831/oj>, CELEX 32024L2831.
Version used: the consolidated text 02024L2831-20241111, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/02024L2831-20241111>). CELLAR records no amending
act. The consolidated text incorporates the corrigendum C1 (OJ L 90196, 28.2.2025, p. 1), which
concerns the definition in Art. 2(1)(g). The recitals are not in the consolidated text and were
not relied on. Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1) to (3): purposes; minimum rights for persons who have or are deemed to have an
  employment relationship, and data-protection rules on algorithmic management for all persons
  performing platform work; the Directive applies to platforms organising platform work
  performed in the Union, irrespective of their place of establishment or the applicable law.
* Art. 2(1)(a): a digital labour platform provides a service (i) at a distance by electronic
  means, (ii) at the request of a recipient, (iii) involving, as a necessary and essential
  component, the organisation of work by individuals for payment, (iv) using automated
  monitoring or decision-making systems. Art. 2(2): asset-sharing services and resale of goods by
  non-professionals are excluded. Art. 2(1)(b) to (e), (h), (i): platform work, person
  performing platform work (irrespective of the designation of the relationship), platform
  worker, intermediary, automated monitoring and decision-making systems.
* Art. 3: persons contracting through an intermediary enjoy the same level of protection.
* Art. 4(1), (2): procedures to determine the correct employment status, guided primarily by the
  facts of the actual performance of work, irrespective of how the relationship is designated.
* Art. 5(1): the relationship is presumed to be an employment relationship where facts
  indicating direction and control are found; to rebut it, the platform must prove that it is not
  one. Art. 5(2): procedural facilitation that may not increase the burden on the person.
  Art. 5(3): applies in all administrative or judicial proceedings where the employment status is
  at issue, but not in tax, criminal or social security proceedings unless national law so
  provides. Art. 5(4): the person and, under national law, the representatives may initiate the
  proceedings. Art. 5(5): the competent authority acts where it considers a person might be
  wrongly classified. Art. 5(6): for relationships entered into before and ongoing on
  2 December 2026, the presumption applies only from that date.
* Art. 7(1): no processing, by automated monitoring or decision-making systems, of (a) data on
  the emotional or psychological state, (b) data on private conversations, (c) no collection of
  data while the person is not offering or performing platform work, (d) processing to predict
  the exercise of fundamental rights, (e) processing to infer the listed characteristics,
  (f) biometric data to establish identity by comparison with a database. Art. 7(2): from the
  start of the recruitment or selection procedure. Art. 7(3): also other automated systems taking
  or supporting decisions that affect the persons in any manner.
* Art. 8(1): processing by such systems is likely to result in a high risk within Art. 35(1)
  GDPR; the views of the persons and their representatives are sought. Art. 8(2): the assessment
  is provided to workers' representatives.
* Art. 9(1): the information items (a)(i) to (iv), (b)(i) to (iv) and (c). Art. 9(2): written
  document. Art. 9(3): concise information to the persons at the latest on the first working day,
  prior to changes, and at any time on request; comprehensive information on request.
  Art. 9(4): comprehensive information to workers' representatives prior to use, prior to
  changes and on request, and to authorities on request. Art. 9(5): concise information to
  candidates before the start of recruitment. Art. 9(6): portability of data generated through
  the performance of work, including ratings and reviews, with free tools.
* Art. 10(1): evaluation of the impact of individual decisions regularly and in any event every
  two years. Art. 10(3): steps where a high risk of discrimination or an infringement of rights is
  found. Art. 10(5): any decision to restrict, suspend or terminate the contractual relationship
  or the account, or of equivalent detriment, is taken by a human being.
* Art. 11(1): explanation and contact person; written statement of reasons for decisions to
  restrict, suspend or terminate the account, refuse payment, on contractual status, with similar
  effects or affecting essential aspects, at the latest on the date it takes effect.
  Art. 11(2): reply to a request for review within two weeks of receipt. Art. 11(3): rectification
  within two weeks of the adoption of the decision, otherwise adequate compensation; steps to
  avoid such decisions in future. Art. 11(5): not for business users within Art. 2(1) of
  Regulation (EU) 2019/1150.
* Art. 12(1) to (3): safety and health duties for platform workers only (Boolean inputs).
* Art. 13(3): the expert's expenses are borne by the platform where it has more than 250 workers
  in the Member State and the expenses are proportionate.
* Art. 14: where there are no representatives, platform workers are informed directly.
* Art. 15: representatives of persons who are not platform workers exercise the rights under
  Arts. 8(2), 9(1) and (4), 10(4) and 11(2) only on behalf of such persons and for the protection
  of their personal data.
* Art. 16: declaration of work performed by platform workers in the Member State where it is
  performed.
* Art. 17(1): items (a) to (d); Art. 17(3): per Member State, (c) only on request; Art. 17(4):
  update at least every six months, (b) on each substantive modification, yearly for SMEs if the
  Member State so provides.
* Art. 23(1) to (5): protection from dismissal; written grounds on request; shift of the burden
  of proof once facts are established; optional for inquisitorial proceedings; not in criminal
  proceedings unless the Member State provides otherwise.
* Art. 24(1): the upper limit of Art. 83(5) GDPR applies to infringements of Arts. 7 to 11.
* Art. 28: collective agreements may derogate from Arts. 12 and 13, and from Art. 17 where the
  social partners implement the Directive under Art. 29(4).
* Art. 29(1): transposition by 2 December 2026. Art. 30: Commission review by 2 December 2029.
  Art. 31: entry into force on the twentieth day following publication (1 December 2024).

No judgment of the Court of Justice is relied on.

## Assumptions

* Art. 2(1)(b): work is platform work only if there is a contractual relationship with the
  platform or an intermediary; Art. 2(1)(c) and 4(2): the parties' designation is an input that
  no rule reads.
* Art. 5: whether the platform proves the absence of an employment relationship, and whether the
  person proves one without the presumption, are inputs from national law and case law. The
  presumption is evaluated per day of the relationship; Art. 5(6) is read as covering every day
  from 2 December 2026, so a relationship that ended before that date is never covered.
* Art. 5(3): tax, criminal and social security proceedings are those in which the employment
  status is at issue; the national opt-in is an input.
* Art. 7(1)(f): only identification against a database is caught; one-to-one verification is left
  to Art. 9 GDPR. Art. 7(1)(c) concerns collection only.
* Art. 8: the duty to assess is read directly from Art. 8(1) for automated monitoring and
  decision-making systems; the Art. 35(10) GDPR exemption is not applied to it.
* Art. 9: at day granularity, "prior to" means on an earlier day, and "at the latest on" means on
  or before that day. No time limit is set for information given on request; it is not modelled.
* Art. 9(6): the right covers data generated through work in the context of the systems,
  whatever the legal basis of the processing.
* Arts. 10(1), 11(2), 11(3), 17(4): periods are computed with Regulation 1182/71 (the end moves
  to the next working day). The two-year period of Art. 10(1) runs from the previous evaluation
  (or from the start of use for the first one).
* Art. 10(5): refusing payment is caught only if of equivalent detriment (`equivalentDetriment`).
* Art. 11(3): "the adoption of the decision" is the adoption of the decision infringing the
  rights, not of the reply to the review request.
* Art. 11(1) second subparagraph: every listed decision is one taken or supported by an
  automated decision-making system.
* Art. 24(1): fines are in euros, as in `EuLaw.GDPR.Fines`.
-/

namespace EuLaw.Social.PlatformWork

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 5(6), 29, 30, 31) -/

/-- Art. 31 and the heading: adopted on 23 October 2024. -/
def adopted : Date := ⟨2024, 10, 23⟩

/-- Art. 31: published in the Official Journal on 11 November 2024. -/
def published : Date := ⟨2024, 11, 11⟩

/-- Art. 31: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 31: the Directive entered into force on 1 December 2024. -/
theorem inForce_eq : inForce = ⟨2024, 12, 1⟩ := by decide

/-- Art. 29(1): transposition by 2 December 2026. -/
def transpositionDeadline : Date := ⟨2026, 12, 2⟩

/-- Art. 5(6): the presumption applies to ongoing relationships from 2 December 2026. -/
def presumptionStart : Date := ⟨2026, 12, 2⟩

/-- Art. 30: Commission review by 2 December 2029. -/
def reviewDate : Date := ⟨2029, 12, 2⟩

/-- Arts. 5(6), 29, 30, 31: the dates are in order, and the presumption starts on the
    transposition deadline. -/
theorem dates_ordered :
    adopted < published ∧ published < inForce ∧ inForce < transpositionDeadline ∧
      transpositionDeadline < reviewDate ∧ presumptionStart = transpositionDeadline := by
  decide

/-! ## Definitions and scope (Arts. 1 to 3) -/

/-- Art. 2(1)(a) and 2(2): the features of a service. -/
structure Service where
  /-- Art. 2(1)(a)(i): provided, at least in part, at a distance by electronic means. -/
  atDistanceElectronic : Bool
  /-- Art. 2(1)(a)(ii): provided at the request of a recipient. -/
  atRecipientRequest : Bool
  /-- Art. 2(1)(a)(iii): organisation of work by individuals for payment, as a necessary and
      essential component. -/
  organisesPaidWork : Bool
  /-- Art. 2(1)(a)(iv): use of automated monitoring or decision-making systems. -/
  usesAutomatedSystems : Bool
  /-- Art. 2(2): primary purpose to exploit or share assets. -/
  assetSharing : Bool := false
  /-- Art. 2(2): a service by which non-professionals resell goods. -/
  nonProfessionalResale : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) and 2(2): the service is a digital labour platform. -/
def Service.isDigitalLabourPlatform (s : Service) : Bool :=
  s.atDistanceElectronic && s.atRecipientRequest && s.organisesPaidWork &&
    s.usesAutomatedSystems && !s.assetSharing && !s.nonProfessionalResale

/-- Art. 2(1)(b) and (e): the individual's contractual counterparty. -/
inductive Counterparty where
  /-- A direct contractual relationship with the platform. -/
  | platform
  /-- A contractual relationship with an intermediary (Art. 2(1)(e)). -/
  | intermediary
  /-- No contractual relationship with either. -/
  | noContract
  deriving DecidableEq, Repr

/-- Arts. 1 and 2(1)(b) to (d): an individual working through a service. -/
structure Engagement where
  /-- The service used. -/
  service : Service
  /-- Art. 2(1)(b): the work is organised through the service. -/
  organisedThroughService : Bool := true
  /-- Arts. 1(3) and 2(1)(b): the work is performed in the Union. -/
  performedInUnion : Bool := true
  /-- Art. 2(1)(b): the counterparty. -/
  counterparty : Counterparty := .platform
  /-- Art. 1(3): the platform is established in the Union (irrelevant to scope). -/
  platformEstablishedInUnion : Bool := true
  /-- Art. 2(1)(d): has or is deemed to have an employment contract or relationship. -/
  employment : Bool
  /-- Art. 2(1)(c): the parties designate the relationship as self-employment (irrelevant). -/
  designatedSelfEmployed : Bool := false
  /-- Art. 11(5): also a business user within Art. 2(1) of Regulation (EU) 2019/1150. -/
  businessUserP2B : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(b), (c): the individual performs platform work. -/
def Engagement.isPlatformWork (e : Engagement) : Bool :=
  e.service.isDigitalLabourPlatform && e.organisedThroughService && e.performedInUnion &&
    e.counterparty != .noContract

/-- Art. 2(1)(d): the individual is a platform worker. -/
def Engagement.isPlatformWorker (e : Engagement) : Bool := e.isPlatformWork && e.employment

/-- The provisions whose personal scope differs (Arts. 1(2), 7 to 16 and 23). -/
inductive Provision where
  /-- Art. 7. -/
  | art7
  /-- Art. 8. -/
  | art8
  /-- Art. 9. -/
  | art9
  /-- Art. 10. -/
  | art10
  /-- Art. 11. -/
  | art11
  /-- Art. 12: platform workers only. -/
  | art12
  /-- Art. 13: platform workers' representatives. -/
  | art13
  /-- Art. 14: platform workers only. -/
  | art14
  /-- Art. 16: work performed by platform workers. -/
  | art16
  /-- Art. 23. -/
  | art23
  deriving DecidableEq, Repr

/-- Arts. 12, 13, 14 and 16 concern platform workers only; the others every person performing
    platform work. -/
def Provision.workersOnly : Provision → Bool
  | .art12 | .art13 | .art14 | .art16 => true
  | _ => false

/-- Arts. 1(2), 2 and 11(5): the provision protects the individual. -/
def protects (p : Provision) (e : Engagement) : Bool :=
  e.isPlatformWork && (!p.workersOnly || e.employment) && !(p == .art11 && e.businessUserP2B)

/-- Art. 1(3): scope does not depend on where the platform is established. -/
theorem scope_irrespective_of_establishment (p : Provision) (e : Engagement) (b : Bool) :
    protects p { e with platformEstablishedInUnion := b } = protects p e := rfl

/-- Arts. 2(1)(c) and 4(2): scope does not depend on the designation of the relationship. -/
theorem scope_irrespective_of_designation (p : Provision) (e : Engagement) (b : Bool) :
    protects p { e with designatedSelfEmployed := b } = protects p e := rfl

/-- Art. 3: a person contracting through an intermediary has the same protection as one
    contracting directly with the platform. -/
theorem intermediary_same_protection (p : Provision) (e : Engagement) :
    protects p { e with counterparty := .intermediary } =
      protects p { e with counterparty := .platform } := rfl

/-- Arts. 1(2), 7 to 16: a person who is not a platform worker has the algorithmic-management
    rights of Arts. 7 to 11 but not Arts. 12, 14 or 16. -/
theorem selfEmployed_scope (e : Engagement) (h1 : e.isPlatformWork = true)
    (h2 : e.employment = false) (h3 : e.businessUserP2B = false) :
    protects .art7 e = true ∧ protects .art9 e = true ∧ protects .art11 e = true ∧
      protects .art12 e = false ∧ protects .art14 e = false ∧ protects .art16 e = false := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [protects, h1, h2, h3, Provision.workersOnly]

/-- Art. 11(5): a business user under Regulation (EU) 2019/1150 is outside Art. 11 only. -/
theorem businessUser_outside_art11 (e : Engagement) (h1 : e.isPlatformWork = true)
    (h3 : e.businessUserP2B = true) :
    protects .art11 e = false ∧ protects .art7 e = true := by
  refine ⟨?_, ?_⟩ <;> simp [protects, h1, h3, Provision.workersOnly]

/-- Art. 2(2): an asset-sharing service is never a digital labour platform. -/
theorem assetSharing_excluded (s : Service) (h : s.assetSharing = true) :
    s.isDigitalLabourPlatform = false := by
  simp [Service.isDigitalLabourPlatform, h]

/-! ## Employment status and the legal presumption (Arts. 4 and 5) -/

/-- Art. 5(3): the kind of proceedings in which the employment status is at issue. -/
inductive Proceedings where
  /-- Art. 5(3) first subparagraph: administrative or judicial proceedings to determine the
      correct employment status. -/
  | employmentStatus
  /-- Art. 5(3) second subparagraph: tax proceedings. -/
  | tax
  /-- Art. 5(3) second subparagraph: criminal proceedings. -/
  | criminal
  /-- Art. 5(3) second subparagraph: social security proceedings. -/
  | socialSecurity
  deriving DecidableEq, Repr

/-- Art. 5(3): the presumption applies in the proceedings (tax, criminal and social security
    proceedings only if national law so provides). -/
def presumptionApplies (k : Proceedings) (nationalOptIn : Bool) : Bool :=
  match k with
  | .employmentStatus => true
  | _ => nationalOptIn

/-- Art. 5(6): the presumption covers the given day of the relationship. -/
def presumptionCoversDay (d : Date) : Bool := decide (presumptionStart.toDays ≤ d.toDays)

/-- Arts. 4 and 5: a determination of the employment status for a day of the relationship. -/
structure StatusCase where
  /-- Art. 5(3): the proceedings. -/
  proceedings : Proceedings := .employmentStatus
  /-- Art. 5(3) second subparagraph: national law applies the presumption anyway. -/
  nationalOptIn : Bool := false
  /-- Art. 5(1): facts indicating direction and control are found. -/
  controlFacts : Bool
  /-- Art. 5(1): the platform proves that the relationship is not an employment relationship. -/
  platformProvesNoEmployment : Bool
  /-- Art. 4(1): without the presumption, the person proves an employment relationship. -/
  personProvesEmployment : Bool
  /-- Art. 4(2): the parties designate the relationship as self-employment (irrelevant). -/
  designatedSelfEmployed : Bool := false
  /-- Art. 5(6): the day of the relationship at issue. -/
  day : Date
  deriving DecidableEq, Repr

/-- Art. 5(1), (3), (6): the relationship is presumed to be an employment relationship. -/
def presumed (c : StatusCase) : Bool :=
  presumptionApplies c.proceedings c.nationalOptIn && c.controlFacts && presumptionCoversDay c.day

/-- Arts. 4 and 5(1): an employment relationship is found. Under the presumption, it is for the
    platform to prove the contrary; otherwise the ordinary rules apply. -/
def employmentFound (c : StatusCase) : Bool :=
  if presumed c then !c.platformProvesNoEmployment else c.personProvesEmployment

/-- Art. 5(1): once presumed, the outcome turns only on the platform's rebuttal. -/
theorem rebuttal_burden (c : StatusCase) (h : presumed c = true) :
    employmentFound c = !c.platformProvesNoEmployment := by
  simp [employmentFound, h]

/-- Art. 5(2): with coherent evidence (the platform cannot disprove an employment relationship
    the person has proved), the presumption never makes the outcome worse for the person. -/
theorem presumption_never_worse (c : StatusCase)
    (hc : ¬(c.personProvesEmployment = true ∧ c.platformProvesNoEmployment = true))
    (hp : c.personProvesEmployment = true) : employmentFound c = true := by
  unfold employmentFound
  split
  · cases h : c.platformProvesNoEmployment
    · rfl
    · exact absurd ⟨hp, h⟩ hc
  · exact hp

/-- Art. 5(2): the coherence hypothesis is needed; with contradictory evidence findings the
    presumption case yields no employment relationship. -/
def incoherentCase : StatusCase :=
  { controlFacts := true, platformProvesNoEmployment := true, personProvesEmployment := true,
    day := ⟨2027, 1, 4⟩ }

/-- Art. 5(2): counterexample to `presumption_never_worse` without the coherence hypothesis. -/
theorem incoherent_counterexample :
    incoherentCase.personProvesEmployment = true ∧ employmentFound incoherentCase = false := by
  decide

/-- Art. 5(1): control facts found, no rebuttal, and no proof by the person. -/
def helpsCase : StatusCase :=
  { controlFacts := true, platformProvesNoEmployment := false, personProvesEmployment := false,
    day := ⟨2027, 1, 4⟩ }

/-- Art. 5(1): with control facts and no rebuttal, an employment relationship is found even if
    the person could not prove it (non-vacuity of the presumption). -/
theorem presumption_helps : employmentFound helpsCase = true := by decide

/-- Art. 5(3): no presumption in tax proceedings unless national law provides for it. -/
theorem tax_needs_optIn : presumptionApplies .tax false = false := rfl

/-- Art. 5(6): no presumption for a day before 2 December 2026. -/
theorem no_presumption_before_start (c : StatusCase)
    (h : c.day.toDays < presumptionStart.toDays) : presumed c = false := by
  have h1 : presumptionCoversDay c.day = false := by
    unfold presumptionCoversDay
    exact decide_eq_false (by omega)
  simp [presumed, h1]

/-- Art. 4(2): the designation of the relationship has no effect on the outcome. -/
theorem designation_irrelevant (c : StatusCase) (b : Bool) :
    employmentFound { c with designatedSelfEmployed := b } = employmentFound c := rfl

/-- Art. 5(4), (5): who may or must initiate proceedings. -/
inductive Initiator where
  /-- Art. 5(4): the person performing platform work. -/
  | person
  /-- Art. 5(4): the representatives, in accordance with national law and practice. -/
  | representatives
  /-- Art. 5(5): the national competent authority. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 5(4), (5): the initiator may initiate proceedings (for the authority: must, where it
    considers the person might be wrongly classified). -/
def mayInitiate (i : Initiator) (nationalStanding suspectsMisclassification : Bool) : Bool :=
  match i with
  | .person => true
  | .representatives => nationalStanding
  | .authority => suspectsMisclassification

/-! ## Limits on processing (Art. 7) -/

/-- Arts. 2(1)(h), (i) and 7(3): the system processing the data. -/
inductive SystemKind where
  /-- Art. 2(1)(h): an automated monitoring system. -/
  | monitoring
  /-- Art. 2(1)(i): an automated decision-making system. -/
  | decisionMaking
  /-- Art. 7(3): another automated system taking or supporting decisions that affect the
      persons in any manner. -/
  | otherAutomated
  /-- Processing without automated systems. -/
  | nonAutomated
  deriving DecidableEq, Repr

/-- Art. 7(1), (3): systems caught by Art. 7. -/
def SystemKind.caughtBy7 : SystemKind → Bool
  | .nonAutomated => false
  | _ => true

/-- Arts. 8 to 11: automated monitoring or decision-making systems in the strict sense. -/
def SystemKind.amsOrAdms : SystemKind → Bool
  | .monitoring | .decisionMaking => true
  | _ => false

/-- Art. 7(1)(e): characteristics that may not be inferred. -/
inductive Sensitive where
  /-- Racial or ethnic origin. -/
  | racialOrEthnicOrigin
  /-- Migration status. -/
  | migrationStatus
  /-- Political opinions. -/
  | politicalOpinions
  /-- Religious or philosophical beliefs. -/
  | religiousOrPhilosophicalBeliefs
  /-- Disability. -/
  | disability
  /-- State of health, including chronic disease or HIV status. -/
  | health
  /-- Emotional or psychological state. -/
  | emotionalOrPsychologicalState
  /-- Trade union membership. -/
  | tradeUnionMembership
  /-- Sex life or sexual orientation. -/
  | sexLifeOrOrientation
  deriving DecidableEq, Repr

/-- Art. 7(2): the stage of the relationship. -/
inductive Stage where
  /-- A recruitment or selection procedure. -/
  | recruitment
  /-- Offering or performing platform work, or between tasks. -/
  | engaged
  deriving DecidableEq, Repr

/-- Art. 7(1): an operation on personal data of a person performing platform work. -/
structure Operation where
  /-- Art. 7(1), (3): the system. -/
  system : SystemKind
  /-- Art. 7(2): the stage. -/
  stage : Stage := .engaged
  /-- Art. 7(1)(a): data on the emotional or psychological state. -/
  emotionalData : Bool := false
  /-- Art. 7(1)(b): data in relation to private conversations. -/
  privateConversation : Bool := false
  /-- Art. 7(1)(c): the operation collects data. -/
  isCollection : Bool := false
  /-- Art. 7(1)(c): the person is offering or performing platform work at the time. -/
  personOnDuty : Bool := true
  /-- Art. 7(1)(d): the aim is to predict the exercise of fundamental rights. -/
  predictsFundamentalRights : Bool := false
  /-- Art. 7(1)(e): the characteristics inferred. -/
  infers : List Sensitive := []
  /-- Art. 7(1)(f): biometric data compared with stored biometric data of natural persons in a
      database to establish identity. -/
  biometricIdentification : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) to (f): the operation falls under one of the prohibited grounds. -/
def Operation.prohibitedGround (o : Operation) : Bool :=
  o.emotionalData || o.privateConversation || (o.isCollection && !o.personOnDuty) ||
    o.predictsFundamentalRights || !o.infers.isEmpty || o.biometricIdentification

/-- Art. 7: the operation is prohibited. -/
def prohibited7 (o : Operation) : Bool := o.system.caughtBy7 && o.prohibitedGround

/-- Art. 7(1), (3): Art. 7 does not catch processing without automated systems. -/
theorem nonAutomated_outside_art7 (o : Operation) (h : o.system = .nonAutomated) :
    prohibited7 o = false := by
  simp [prohibited7, h, SystemKind.caughtBy7]

/-- Art. 7(2): candidates in a recruitment procedure have the same protection. -/
theorem recruitment_same (o : Operation) :
    prohibited7 { o with stage := .recruitment } = prohibited7 o := rfl

/-- Art. 7(1)(e): adding an inference never makes an automated operation lawful. -/
theorem more_inferences_prohibited (o : Operation) (s : Sensitive)
    (h : o.system.caughtBy7 = true) : prohibited7 { o with infers := s :: o.infers } = true := by
  simp [prohibited7, Operation.prohibitedGround, h]

/-- Art. 7(1)(c): location collected off duty is prohibited; on duty it is not caught. -/
theorem offDuty_collection :
    prohibited7 { system := .monitoring, isCollection := true, personOnDuty := false } = true ∧
      prohibited7 { system := .monitoring, isCollection := true } = false := by decide

/-! ## Data-protection impact assessment (Art. 8) -/

/-- Art. 8(1): processing by automated monitoring or decision-making systems requires a DPIA
    under Art. 35(1) GDPR. -/
def dpiaRequired8 (s : SystemKind) : Bool := s.amsOrAdms

/-- Art. 8: how the platform carried out the assessment. -/
structure DPIAConduct where
  /-- Art. 8(1): the assessment was carried out. -/
  carriedOut : Bool
  /-- Art. 8(1): the views of the persons and their representatives were sought. -/
  viewsSought : Bool
  /-- Art. 8(2): the assessment was provided to workers' representatives. -/
  providedToWorkersReps : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the platform complies. -/
def art8Compliant (s : SystemKind) (c : DPIAConduct) : Bool :=
  !dpiaRequired8 s || (c.carriedOut && c.viewsSought && c.providedToWorkersReps)

/-- Art. 8(1): the Directive adds to the GDPR: a processing with no Art. 35(3) case and no
    criteria needs no DPIA under the general GDPR test, but does under Art. 8 when done by an
    automated decision-making system. -/
theorem art8_adds_to_gdpr :
    GDPR.DPIA.dpiaRequired {} {} = false ∧ dpiaRequired8 .decisionMaking = true := by decide

/-- Art. 8(1): for profiling with significant effects (Art. 35(3)(a) GDPR) the GDPR already
    requires a DPIA, whatever the authority's lists. -/
theorem art8_agrees_profiling (l : GDPR.DPIA.Lists) :
    GDPR.DPIA.dpiaRequired l { art35_3 := [.a_profilingDecisions] } = true := by
  simp [GDPR.DPIA.dpiaRequired, GDPR.DPIA.exempt35_10, GDPR.DPIA.likelyHighRisk,
    GDPR.DPIA.mandatoryCase]

/-! ## Transparency (Art. 9) -/

/-- Art. 9(1): the information items. -/
inductive InfoItem where
  /-- (a)(i): monitoring systems in use or being introduced. -/
  | m_inUse
  /-- (a)(ii): categories of data and action monitored, including evaluation by recipients. -/
  | m_dataCategories
  /-- (a)(iii): aim of the monitoring and how the system carries it out. -/
  | m_aim
  /-- (a)(iv): recipients of the data and any transmission or transfer. -/
  | m_recipients
  /-- (b)(i): decision-making systems in use or being introduced. -/
  | d_inUse
  /-- (b)(ii): categories of decision taken or supported. -/
  | d_decisionCategories
  /-- (b)(iii): categories of data, main parameters and their relative importance. -/
  | d_parameters
  /-- (b)(iv): grounds for restricting, suspending or terminating the account, refusing payment,
      contractual status and equivalent decisions. -/
  | d_grounds
  /-- (c): all categories of decision taken or supported by automated systems. -/
  | c_allDecisionCategories
  deriving DecidableEq, Repr

/-- Art. 9(1): the items owed, given the systems in use. -/
def requiredItems (monitoring decisionMaking otherAutomated : Bool) : List InfoItem :=
  (if monitoring then [.m_inUse, .m_dataCategories, .m_aim, .m_recipients] else []) ++
  (if decisionMaking then [.d_inUse, .d_decisionCategories, .d_parameters, .d_grounds]
    else []) ++
  (if monitoring || decisionMaking || otherAutomated then [.c_allDecisionCategories] else [])

/-- Art. 9(1): the information given contains every item owed. -/
def infoComplete (info : List InfoItem) (monitoring decisionMaking otherAutomated : Bool) :
    Bool :=
  (requiredItems monitoring decisionMaking otherAutomated).all (fun i => decide (i ∈ info))

/-- Art. 9(1): giving more information never makes it incomplete. -/
theorem infoComplete_mono (g extra : List InfoItem) (m d o : Bool)
    (h : infoComplete g m d o = true) : infoComplete (g ++ extra) m d o = true := by
  simp only [infoComplete, List.all_eq_true, decide_eq_true_eq] at *
  intro x hx
  exact List.mem_append_left extra (h x hx)

/-- Art. 9(3) to (5): who receives the information. -/
inductive Recipient where
  /-- Art. 9(3): persons performing platform work. -/
  | person
  /-- Art. 9(4) first subparagraph: workers' representatives. -/
  | workersRepresentatives
  /-- Art. 9(4) second subparagraph: national competent authorities. -/
  | authority
  /-- Art. 9(5): persons in a recruitment or selection procedure. -/
  | candidate
  deriving DecidableEq, Repr

/-- Art. 9(3) to (5): the events on which information is due. -/
inductive Trigger where
  /-- Art. 9(3)(a): at the latest on the first working day. -/
  | firstWorkingDay
  /-- Art. 9(4)(a): prior to the use of the systems. -/
  | beforeUse
  /-- Art. 9(3)(b), 9(4)(b): prior to changes affecting working conditions, the organisation of
      work or monitoring of work performance. -/
  | beforeChange
  /-- Art. 9(3)(c), 9(4)(c) and second subparagraph: at any time upon request. -/
  | onRequest
  /-- Art. 9(5): before the start of the recruitment or selection procedure. -/
  | beforeRecruitment
  deriving DecidableEq, Repr

/-- Art. 9(3) to (5): the triggers for each recipient. -/
def triggers : Recipient → List Trigger
  | .person => [.firstWorkingDay, .beforeChange, .onRequest]
  | .workersRepresentatives => [.beforeUse, .beforeChange, .onRequest]
  | .authority => [.onRequest]
  | .candidate => [.beforeRecruitment]

/-- Art. 9(3) to (5): the information is comprehensive and detailed (otherwise concise). For
    persons, comprehensive information is also due on request (Art. 9(3) second subparagraph). -/
def comprehensive : Recipient → Bool
  | .workersRepresentatives | .authority => true
  | .person | .candidate => false

/-- Art. 9(3) to (5): information given on `provided` is timely for the trigger dated
    `reference`. No time limit applies to information on request. -/
def timely (t : Trigger) (reference provided : Date) : Bool :=
  match t with
  | .firstWorkingDay => decide (provided.toDays ≤ reference.toDays)
  | .beforeUse | .beforeChange | .beforeRecruitment => decide (provided.toDays < reference.toDays)
  | .onRequest => true

/-- Art. 9(3): information given before a change would also be timely by the first working day
    if dated the same. -/
theorem before_implies_by (r p : Date) (h : timely .beforeChange r p = true) :
    timely .firstWorkingDay r p = true := by
  simp only [timely, decide_eq_true_eq] at *
  omega

/-- Art. 9(6): the right to portability of data generated through work, in addition to
    Art. 20 GDPR. -/
def portability9_6 (c : GDPR.Rights.PortabilityCase) (generatedThroughWork : Bool) : Bool :=
  GDPR.Rights.portabilityApplies c || generatedThroughWork

/-- Art. 9(6): ratings generated through work, not provided by the person. -/
def ratingsCase : GDPR.Rights.PortabilityCase :=
  { basis := .b_contract, automated := true, providedBySubject := false }

/-- Art. 9(6): ratings are portable under the Directive though not under Art. 20 GDPR. -/
theorem ratings_portable :
    GDPR.Rights.portabilityApplies ratingsCase = false ∧ portability9_6 ratingsCase true = true := by
  decide

/-- Art. 9(6): the Directive never narrows Art. 20 GDPR. -/
theorem portability_extends_gdpr (c : GDPR.Rights.PortabilityCase) (g : Bool)
    (h : GDPR.Rights.portabilityApplies c = true) : portability9_6 c g = true := by
  simp [portability9_6, h]

/-! ## Human oversight (Art. 10) and human review (Art. 11) -/

/-- Art. 10(1): the latest day for the next evaluation, two years after the previous one. -/
def evaluationDue (hol : List Date) (last : Date) : Nat := periodEnd hol last (.years 2)

/-- Art. 10(1): the next evaluation is on time. -/
def evaluationTimely (hol : List Date) (last next : Date) : Bool :=
  decide (next.toDays ≤ evaluationDue hol last)

/-- Art. 10(1): the next evaluation is never due before the previous one. -/
theorem evaluationDue_ge (hol : List Date) {last : Date} (hd : last.Valid) :
    last.toDays ≤ evaluationDue hol last :=
  Nat.le_trans (Date.toDays_le_addMonths hd 24) (lastDay_le_periodEnd hol last (.years 2))

/-- Art. 10(3): steps (modification or discontinuation) are required. -/
def stepsRequired10_3 (highDiscriminationRisk infringementFound : Bool) : Bool :=
  highDiscriminationRisk || infringementFound

/-- Arts. 10(5) and 11(1): the kinds of decision. -/
inductive DecisionKind where
  /-- Restriction of the account. -/
  | restrictAccount
  /-- Suspension of the account. -/
  | suspendAccount
  /-- Termination of the account. -/
  | terminateAccount
  /-- Restriction, suspension or termination of the contractual relationship. -/
  | endContract
  /-- Refusal of payment for work performed (Art. 11(1)). -/
  | refusePayment
  /-- A decision on contractual status (Art. 11(1)). -/
  | contractualStatus
  /-- Any other decision of equivalent detriment or similar effect, or affecting essential
      aspects of the relationship. -/
  | equivalentDetriment
  /-- Any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(5): the decision must be taken by a human being. -/
def mustBeHuman : DecisionKind → Bool
  | .restrictAccount | .suspendAccount | .terminateAccount | .endContract
  | .equivalentDetriment => true
  | _ => false

/-- Art. 10(5): the decision is lawfully taken. -/
def lawful10_5 (k : DecisionKind) (takenByHuman : Bool) : Bool := !mustBeHuman k || takenByHuman

/-- Art. 10(5): an automated termination of an account is unlawful. -/
theorem automated_termination_unlawful : lawful10_5 .terminateAccount false = false := rfl

/-- Art. 11(1) second subparagraph: a written statement of reasons is due for a decision of the
    listed kinds taken or supported by an automated decision-making system. -/
def writtenStatementDue (k : DecisionKind) (byADMS : Bool) : Bool :=
  byADMS && k != .other

/-- Art. 10(5) and 11(1): a decision that must be taken by a human, if supported by an automated
    decision-making system, also needs a written statement. -/
theorem human_implies_statement (k : DecisionKind) (h : mustBeHuman k = true) :
    writtenStatementDue k true = true := by
  cases k <;> simp_all [mustBeHuman, writtenStatementDue]

/-- Art. 11(1): the statement is given at the latest on the day the decision takes effect. -/
def statementTimely (effective issued : Date) : Bool := decide (issued.toDays ≤ effective.toDays)

/-- Arts. 11(2), (3): two weeks, in Regulation 1182/71 terms, end as fourteen days do. -/
theorem twoWeeks_eq_days (hol : List Date) (d : Date) :
    periodEnd hol d (.weeks 2) = periodEnd hol d (.days 14) := by
  simp [periodEnd, Period.lastDay, Period.twoDaysOrMore]

/-- Art. 11(2): the latest day for the reply to a request for review. -/
def reviewReplyDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 2)

/-- Art. 11(2): the reply period is at least fourteen days. -/
theorem reviewReply_ge (hol : List Date) (received : Date) :
    received.toDays + 14 ≤ reviewReplyDeadline hol received := by
  unfold reviewReplyDeadline
  rw [twoWeeks_eq_days]
  exact days_le_periodEnd hol received 14

/-- Art. 11(2): a later request never has an earlier deadline. -/
theorem reviewReply_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    reviewReplyDeadline hol a ≤ reviewReplyDeadline hol b := by
  unfold reviewReplyDeadline
  rw [twoWeeks_eq_days, twoWeeks_eq_days]
  exact periodEnd_days_mono h hol 14

/-- Art. 11(3): the latest day to rectify an infringing decision. -/
def rectificationDeadline (hol : List Date) (adoptedOn : Date) : Nat :=
  periodEnd hol adoptedOn (.weeks 2)

/-- Art. 11(3): the remedy owed for an infringing decision. -/
inductive Remedy where
  /-- Rectification within two weeks. -/
  | rectify
  /-- Adequate compensation, where rectification is not possible. -/
  | compensate
  deriving DecidableEq, Repr

/-- Art. 11(3): rectification if possible, otherwise compensation. -/
def remedy (rectificationPossible : Bool) : Remedy :=
  if rectificationPossible then .rectify else .compensate

/-! ## Safety, information and representatives (Arts. 12 to 15) -/

/-- Art. 12(1) to (3): the platform's safety and health duties towards platform workers. -/
structure SafetyConduct where
  /-- Art. 12(1)(a): risks evaluated. -/
  risksEvaluated : Bool
  /-- Art. 12(1)(b): safeguards assessed. -/
  safeguardsAssessed : Bool
  /-- Art. 12(1)(c): preventive and protective measures introduced. -/
  measuresIntroduced : Bool
  /-- Art. 12(3): the systems put undue pressure on workers or risk their health. -/
  unduePressure : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the platform complies with Art. 12(1) and (3). -/
def art12Compliant (c : SafetyConduct) : Bool :=
  c.risksEvaluated && c.safeguardsAssessed && c.measuresIntroduced && !c.unduePressure

/-- Art. 13(3): the expert's expenses are borne by the platform. -/
def expertPaidByPlatform (workersInMemberState : Nat) (proportionate : Bool) : Bool :=
  decide (workersInMemberState > 250) && proportionate

/-- Art. 13(3): 250 workers is not enough; 251 is. -/
theorem expert_threshold :
    expertPaidByPlatform 250 true = false ∧ expertPaidByPlatform 251 true = true := by decide

/-- Art. 13(3): the cost rule is monotone in the number of workers. -/
theorem expert_mono {a b : Nat} (h : a ≤ b) (p : Bool) (ha : expertPaidByPlatform a p = true) :
    expertPaidByPlatform b p = true := by
  simp only [expertPaidByPlatform, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, ha.2⟩

/-- Art. 14: platform workers are informed directly where there are no representatives. -/
def directInformationDue (hasRepresentatives : Bool) : Bool := !hasRepresentatives

/-- Art. 15: the rights open to representatives of persons who are not platform workers. -/
inductive RepRight where
  /-- Art. 8(2). -/
  | art8_2
  /-- Art. 9(1). -/
  | art9_1
  /-- Art. 9(4). -/
  | art9_4
  /-- Art. 10(4). -/
  | art10_4
  /-- Art. 11(2). -/
  | art11_2
  /-- Any other right of workers' representatives, such as Art. 13. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15: a representative of non-workers may exercise the right. -/
def nonWorkerRepMay (r : RepRight) (actingForNonWorkers onDataProtection : Bool) : Bool :=
  r != .other && actingForNonWorkers && onDataProtection

/-! ## Declaration and information on platform work (Arts. 16 and 17) -/

/-- Art. 16: the work must be declared to the Member State where it is performed. -/
def declarationRequired (e : Engagement) : Bool := e.isPlatformWorker

/-- Art. 16: work of a person who is not a platform worker is not declared under Art. 16. -/
theorem no_declaration_selfEmployed (e : Engagement) (h : e.employment = false) :
    declarationRequired e = false := by
  simp [declarationRequired, Engagement.isPlatformWorker, h]

/-- Art. 17(1): the information items. -/
inductive Art17Item where
  /-- (a): number of persons by level of activity and status. -/
  | a_numbers
  /-- (b): general terms and conditions. -/
  | b_terms
  /-- (c): average duration, weekly hours and income. -/
  | c_averages
  /-- (d): intermediaries. -/
  | d_intermediaries
  deriving DecidableEq, Repr

/-- Art. 17(3): point (c) is provided only on request. -/
def Art17Item.onlyOnRequest : Art17Item → Bool
  | .c_averages => true
  | _ => false

/-- Art. 17(4): point (b) is also updated on each substantive modification. -/
def Art17Item.updateOnModification : Art17Item → Bool
  | .b_terms => true
  | _ => false

/-- Art. 17(4): the update interval in months (yearly for SMEs if the Member State so
    provides). -/
def updateMonths (sme yearlyOption : Bool) : Nat := if sme && yearlyOption then 12 else 6

/-- Art. 17(4): the latest day for the next update. -/
def nextUpdateDue (hol : List Date) (last : Date) (sme yearlyOption : Bool) : Nat :=
  periodEnd hol last (.months (updateMonths sme yearlyOption))

/-- Art. 17(4): the interval is six or twelve months, and six for platforms that are not SMEs. -/
theorem updateMonths_bounds (s o : Bool) :
    6 ≤ updateMonths s o ∧ updateMonths s o ≤ 12 ∧ updateMonths false o = 6 := by
  cases s <;> cases o <;> decide

/-! ## Protection from dismissal (Art. 23) and fines (Art. 24) -/

/-- Art. 23: a claim of dismissal for exercising rights under the Directive. -/
structure DismissalCase where
  /-- Art. 23(3): the person establishes facts from which a prohibited dismissal may be
      presumed. -/
  personEstablishesFacts : Bool
  /-- Art. 23(3): the platform proves other grounds. -/
  platformProvesOtherGrounds : Bool
  /-- Without the shift: the person proves the prohibited ground. -/
  personProvesGround : Bool
  /-- Art. 23(4): the court or body investigates the facts. -/
  inquisitorial : Bool := false
  /-- Art. 23(4): the Member State applies Art. 23(3) in such proceedings anyway. -/
  inquisitorialShift : Bool := false
  /-- Art. 23(5): criminal proceedings. -/
  criminal : Bool := false
  /-- Art. 23(5): the Member State provides otherwise. -/
  criminalShift : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(3) to (5): the burden of proof shifts to the platform. -/
def burdenShifted (c : DismissalCase) : Bool :=
  c.personEstablishesFacts && (!c.inquisitorial || c.inquisitorialShift) &&
    (!c.criminal || c.criminalShift)

/-- Art. 23(1), (3): a prohibited dismissal is found. -/
def prohibitedDismissal (c : DismissalCase) : Bool :=
  if burdenShifted c then !c.platformProvesOtherGrounds else c.personProvesGround

/-- Art. 23(5): no shift in criminal proceedings unless the Member State provides otherwise. -/
theorem criminal_no_shift (c : DismissalCase) (h1 : c.criminal = true)
    (h2 : c.criminalShift = false) : burdenShifted c = false := by
  simp [burdenShifted, h1, h2]

/-- Art. 24(1): the maximum fine in euros for infringements of Arts. 7 to 11 (Art. 83(5) GDPR). -/
def maxFine (o : GDPR.Fines.Offender) : Nat := GDPR.Fines.cap .upper o

/-- Art. 24(1): an undertaking can always be fined up to EUR 20 million. -/
theorem maxFine_ge (turnover : Nat) : 20000000 ≤ maxFine (.undertaking turnover) :=
  GDPR.Fines.fixed_le_cap_undertaking .upper turnover

/-! ## Collective agreements (Art. 28) -/

/-- Art. 28: collective agreements may derogate from the article (Arts. 12 and 13, and Art. 17
    where the social partners implement the Directive under Art. 29(4)). -/
def collectiveDerogation (art : Nat) (socialPartnersImplement : Bool) : Bool :=
  art == 12 || art == 13 || (art == 17 && socialPartnersImplement)

/-- Art. 28: the limits of Art. 7 and the presumption of Art. 5 are never derogable. -/
theorem core_not_derogable (b : Bool) :
    collectiveDerogation 5 b = false ∧ collectiveDerogation 7 b = false ∧
      collectiveDerogation 11 b = false := by
  cases b <;> decide

end EuLaw.Social.PlatformWork
