import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach
import EuLawLean.CriminalProcedure.Terrorism
import EuLawLean.Digital.DSA

/-!
# Regulation (EU) 2021/784 on addressing the dissemination of terrorist content online (TCO)

Source: Regulation (EU) 2021/784 of the European Parliament and of the Council of 29 April 2021,
OJ L 172, 17.5.2021, p. 79, ELI <http://data.europa.eu/eli/reg/2021/784/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32021R0784>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32021R0784`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 24 are all in force as adopted. CELLAR links no judgment of the Court of Justice
to the Regulation; none is cited. Pending proposals were not checked against their text; none is
modelled. No delegated act under Art. 19 was read; Annexes I to III (templates) are not modelled
beyond the duty to use them.

## Relation to other modules

* `EuLaw.CriminalProcedure.Terrorism` (Directive (EU) 2017/541): Art. 2(6) and (7) refer to its
  Art. 3 and to points (a) to (i) of its Art. 3(1); `Terrorism.Act` is exactly the list of those
  points (point (j), threats, is `Terrorism.Conduct.threaten`), so `Material` takes a
  `Terrorism.Act` and cannot name a point (j) offence. Art. 2(7)(c) refers to Art. 4(b) of the
  Directive (participation in a terrorist group).
* `EuLaw.GDPR.Breach.hourPeriodEnd` (Regulation 1182/71 Art. 3(1) and 3(2)(a)) computes the
  periods in hours of Arts. 3(3), 4(3) and 4(4); `GDPR.Breach.minuteOf` builds the moments.
* `EuLaw.Time.Reg1182_71.periodEnd` computes the periods in weeks and months of Arts. 5(5), 5(7),
  6(2), 10(2) and 11(3).
* `EuLaw.Digital.DSA.Size` (Recommendation 2003/361/EC) is reused for Art. 18(2)(f). Nothing here
  depends on a provider being an online platform or a very large online platform under the DSA.
* `Institutions.OfficialJournal.entryIntoForce` gives the date of entry into force (Art. 24) and
  `OfficialJournal.Language` the official languages of Art. 15(2).

## Checked figures and rules

* Art. 1(2): applies to hosting service providers offering services in the Union, irrespective of
  their place of main establishment, insofar as they disseminate information to the public.
  Art. 1(3): material disseminated for educational, journalistic, artistic or research purposes
  or for preventing or countering terrorism, including polemic or controversial views in public
  debate, is not terrorist content; the true purpose is assessed. Art. 1(5): the AVMS Directive
  prevails for audiovisual media services.
* Art. 2(1), (3), (4), (5): hosting service provider (information society service storing
  information at the request of a content provider); dissemination to the public (a potentially
  unlimited number of persons); offering services in the Union requires a substantial connection:
  establishment in the Union or specific factual criteria "such as" a significant number of users
  or targeting (non-exhaustive).
* Art. 2(7): five types of material, points (a) to (e); (a) requires advocacy causing a danger,
  (d) requires the purpose of committing or contributing to an offence.
* Art. 3(2): information on procedures and deadlines at least 12 hours before the first removal
  order to a provider, except in duly justified emergencies (confirmed).
* Art. 3(3): removal or disabling in all Member States as soon as possible and in any event within
  one hour of receipt (confirmed).
* Art. 3(4): seven elements (a) to (g) of a removal order, template of Annex I; (g) only where
  necessary and proportionate.
* Art. 3(5): addressed to the main establishment or the legal representative (Art. 17).
* Art. 3(7), (8): force majeure or de facto impossibility (including objectively justifiable
  technical or operational reasons), and manifest errors or insufficient information; the hour
  starts to run when the grounds cease or when the clarification is received (confirmed).
* Art. 3(9): a removal order becomes final when the appeal deadline expires without appeal, or
  on confirmation after an appeal.
* Art. 4(1): when the provider's main establishment or legal representative is not in the issuing
  Member State, a copy goes simultaneously to the authority of the host Member State.
* Art. 4(3): that authority may scrutinise on its own initiative within 72 hours of receiving the
  copy and adopt a reasoned decision within the same period (confirmed).
* Art. 4(4): the provider and the content provider may request scrutiny within 48 hours of
  receiving the order or the Art. 11(2) information; decision within 72 hours of receiving the
  request (confirmed; the 72 hours run from the request, not from the order).
* Art. 4(5) to (7): prior information of the issuing authority; an infringement decision ends
  the legal effects of the order; immediate reinstatement.
* Art. 5(4): exposure requires a decision on objective factors, "such as" two or more final
  removal orders in the previous 12 months, and its notification (the two orders are an example,
  not a threshold). Art. 5(5): report within three months of receipt of the decision and annually
  thereafter. Art. 5(7): decision on a review request within three months. Art. 5(8): no general
  monitoring obligation and no obligation to use automated tools.
* Art. 6(2): preservation for six months from the removal or disabling; extension on request of
  the competent authority or court only for ongoing review proceedings under Art. 6(1)(a), not for
  the prevention or prosecution purposes of Art. 6(1)(b).
* Art. 7(2): a transparency report for a calendar year in which the provider took action or was
  required to, published before 1 March of the following year (confirmed). Art. 7(3)(a) to (g).
* Art. 8(1)(a) to (d), 8(2): annual reports of competent authorities.
* Art. 9: remedies before the courts of the Member State of the issuing or deciding authority;
  content providers only against removal orders and Art. 4(4) decisions.
* Art. 10: complaints only for removal under specific measures (Art. 5); outcome within two weeks
  of receipt, reasons when rejected.
* Art. 11(3): non-disclosure for at most six weeks from the decision, extendable by a further six
  weeks.
* Arts. 12(3), 12(4) and 18(1): notifications and online register by 7 June 2022.
* Art. 14(5): imminent threat to life: inform the authorities of the Member States concerned or,
  if they cannot be identified, the contact point of the Member State of jurisdiction and Europol.
* Art. 15(2): the contact point languages include at least one official language of the Member
  State of the main establishment or legal representative.
* Art. 16: jurisdiction of the Member State of the main establishment, otherwise of the legal
  representative; without either, all Member States.
* Art. 17: legal representative for providers without a main establishment in the Union, residing
  or established in a Member State where the provider offers its services.
* Art. 18(1): penalties limited to Arts. 3(3), 3(6), 4(2), 4(7), 5(1), (2), (3), (5), (6), 6, 7,
  10, 11, 14(5), 15(1) and 17. Art. 18(3): systematic or persistent failure under Art. 3(3):
  financial penalties of up to 4 % of global turnover of the preceding business year (confirmed).
* Art. 20(2): delegation from 7 June 2022 for an indeterminate period; Art. 20(6): two months for
  objections, extended by two months.
* Art. 21: Member State information by 31 March every year; monitoring programme by 7 June 2023.
  Art. 22: implementation report by 7 June 2023. Art. 23: evaluation by 7 June 2024.
* Art. 24: entry into force on the twentieth day following publication (17 May 2021), so 6 June
  2021; application from 7 June 2022 (confirmed).

## Corrections to the brief

* Art. 4: the host authority's scrutiny "within 72 hours" runs from the receipt of the copy
  (Art. 4(3)); the decision "within 72 hours" in Art. 4(4) runs from the receipt of a request,
  which the provider or content provider must lodge within 48 hours. These are two procedures.
* Art. 6(2): the extension is not open-ended: only for ongoing review proceedings (Art. 6(1)(a)),
  on request of the competent authority or court.
* Art. 7(2): the deadline is "before 1 March", so 28 or 29 February is the last day.
* Art. 18(3): the 4 % concerns "systematic or persistent" failures under Art. 3(3) only; other
  infringements have no figure in the Regulation.

## Assumptions

* Regulation 1182/71 (an act of the Council) applies to this act of the Parliament and the
  Council, as `GDPR.Breach` also assumes.
* Periods in hours (Arts. 3(3), 4(3), 4(4)) follow Regulation 1182/71 Art. 3(1) and 3(2)(a), as
  `GDPR.Breach.hourPeriodEnd` does: the hour of receipt does not count, so the one hour of
  Art. 3(3) is in clock time between 60 and 120 minutes. A stricter literal reading (60 minutes
  from receipt, `literalRemovalDeadline`) is also given; complying with it complies with both.
* Art. 3(2): "at least 12 hours before" is read in clock time (720 minutes); the stricter reading
  under Regulation 1182/71 is `priorInformation1182` and implies the clock reading.
* Arts. 3(7) and 3(8): the hour runs from the latest of receipt, the end of the impossibility and
  the receipt of the clarification.
* Art. 4: a decision adopted after the 72 hours, or without the prior information of Art. 4(5),
  is not treated as ending the legal effects of the order.
* Art. 5(5): "annually thereafter" means every twelve months after the first three-month report.
* Periods in weeks and months (Arts. 5(5), 5(7), 6(2), 10(2), 11(3)) follow Regulation 1182/71
  Art. 3, including the extension to the next working day of Art. 3(4); for Art. 11(3) the
  extended non-disclosure is twelve weeks from the decision.
* Art. 18(3) is read as fixing the maximum of the financial penalty for systematic or persistent
  failures; whether Member States may provide a higher maximum is not modelled.
* Qualitative standards ("as soon as possible", "without undue delay", diligence, proportionality,
  effectiveness of specific measures, whether material advocates or causes a danger, the true
  purpose under Art. 1(3)) are Boolean inputs.

Not modelled: Annexes I to III, Art. 13 (independence of authorities), Art. 19 (empowerments),
the internal cooperation duties of Art. 14(1) to (4) and (6).
-/

namespace EuLaw.Digital.TerroristContent

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 12, 18, 20 to 24) -/

/-- Art. 24: publication in the Official Journal, OJ L 172, 17.5.2021. -/
def publication : Date := ⟨2021, 5, 17⟩

/-- Art. 24, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 24, second paragraph: application from 7 June 2022. -/
def applicationDate : Date := ⟨2022, 6, 7⟩

/-- Art. 24: the Regulation applies on date `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Arts. 12(3), 12(4) and 18(1): notifications of the competent authorities and of the rules on
    penalties, and the Commission's online register, by 7 June 2022. -/
def designationDeadline : Date := ⟨2022, 6, 7⟩

/-- Art. 20(2): the delegation of power runs from 7 June 2022. -/
def delegationStart : Date := ⟨2022, 6, 7⟩

/-- Art. 21(2): the monitoring programme by 7 June 2023. -/
def monitoringProgrammeDue : Date := ⟨2023, 6, 7⟩

/-- Art. 22: the implementation report by 7 June 2023. -/
def implementationReportDue : Date := ⟨2023, 6, 7⟩

/-- Art. 23: the evaluation by 7 June 2024. -/
def evaluationDue : Date := ⟨2024, 6, 7⟩

/-- Art. 21(1): the information on the calendar year `year` is due by 31 March of the next year. -/
def monitoringInfoDue (year : Nat) : Date := ⟨year + 1, 3, 31⟩

/-- Art. 20(6): end of the period for objections to a delegated act notified on `notified`,
    two months, extended by two months on the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 20(6): a delegated act may enter into force on `d` if no objection was expressed and
    either the period has expired or both institutions said they would not object. -/
def delegatedActMayEnterIntoForce (notified : Date) (extended objection bothWaived : Bool)
    (d : Date) : Bool :=
  !objection && (bothWaived || decide ((objectionPeriodEnd notified extended).toDays < d.toDays))

/-- Art. 24: the entry into force is 6 June 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 6, 6⟩ := by decide

/-- Arts. 12, 21 to 24: the dates are in chronological order. -/
theorem dates_in_order :
    entryIntoForce < applicationDate ∧ applicationDate ≤ designationDeadline ∧
      designationDeadline < implementationReportDue ∧
      implementationReportDue < evaluationDue := by
  decide

/-! ## Scope and definitions (Arts. 1, 2) -/

/-- Arts. 1(2) and 2(1) to (5): the facts about a provider. -/
structure Provider where
  /-- Art. 2(1): an information society service (point (b) of Art. 1 of Directive 2015/1535). -/
  infoSocietyService : Bool
  /-- Art. 2(1): consisting of the storage of information provided by and at the request of a
      content provider. -/
  storesAtRequest : Bool
  /-- Arts. 1(2) and 2(3): makes information available, at the request of a content provider, to
      a potentially unlimited number of persons. -/
  disseminatesToPublic : Bool
  /-- Art. 2(4): enables natural or legal persons in one or more Member States to use its
      services. -/
  enablesUseInUnion : Bool
  /-- Art. 2(5): establishment in the Union. -/
  establishedInUnion : Bool
  /-- Art. 2(5)(a): a significant number of users in one or more Member States. -/
  significantUsers : Bool := false
  /-- Art. 2(5)(b): targeting of its activities to one or more Member States. -/
  targetsMemberStates : Bool := false
  /-- Art. 2(5): other specific factual criteria ("such as": the list is open). -/
  otherFactualCriteria : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1): a hosting service provider. -/
def Provider.isHosting (p : Provider) : Bool := p.infoSocietyService && p.storesAtRequest

/-- Art. 2(5): a substantial connection with one or more Member States. -/
def Provider.substantialConnection (p : Provider) : Bool :=
  p.establishedInUnion || p.significantUsers || p.targetsMemberStates || p.otherFactualCriteria

/-- Art. 2(4): offering services in the Union. -/
def Provider.offersInUnion (p : Provider) : Bool := p.enablesUseInUnion && p.substantialConnection

/-- Art. 1(2): the Regulation applies to the provider, irrespective of its place of main
    establishment. -/
def Provider.inScope (p : Provider) : Bool :=
  p.isHosting && p.offersInUnion && p.disseminatesToPublic

/-- Art. 1(2): a provider that does not disseminate to the public is outside the scope. -/
theorem private_storage_out (p : Provider) (h : p.disseminatesToPublic = false) :
    p.inScope = false := by
  simp [Provider.inScope, h]

/-- Arts. 1(2) and 2(5): establishment in the Union is not needed; targeting suffices. -/
theorem nonUnion_targeting_in :
    ({ infoSocietyService := true, storesAtRequest := true, disseminatesToPublic := true,
       enablesUseInUnion := true, establishedInUnion := false,
       targetsMemberStates := true } : Provider).inScope = true := by decide

/-- Art. 2(7): the types of material, each tied to an offence of points (a) to (i) of
    Art. 3(1) of Directive 2017/541 (`Terrorism.Act`) where the text refers to them. -/
inductive Material where
  /-- Art. 2(7)(a): incitement; the flags record that the material, directly or indirectly (such
      as by glorification), advocates the commission of terrorist offences and that it thereby
      causes a danger that one or more such offences may be committed. -/
  | incitement (offence : CriminalProcedure.Terrorism.Act) (advocates causesDanger : Bool)
  /-- Art. 2(7)(b): solicits a person or group to commit or contribute to the offence. -/
  | solicitationToCommit (offence : CriminalProcedure.Terrorism.Act)
  /-- Art. 2(7)(c): solicits a person or group to participate in the activities of a terrorist
      group (Art. 4(b) of Directive 2017/541). -/
  | solicitationToParticipate
  /-- Art. 2(7)(d): instruction on explosives, firearms, other weapons, noxious or hazardous
      substances or other specific methods; the flag records the purpose of committing or
      contributing to the offence. -/
  | instruction (offence : CriminalProcedure.Terrorism.Act) (forThatPurpose : Bool)
  /-- Art. 2(7)(e): a threat to commit the offence. -/
  | threat (offence : CriminalProcedure.Terrorism.Act)
  /-- Material of none of these types. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(7): the letter of the point the material falls under, if any. -/
def Material.point : Material → Option Char
  | .incitement _ a d => if a && d then some 'a' else none
  | .solicitationToCommit _ => some 'b'
  | .solicitationToParticipate => some 'c'
  | .instruction _ p => if p then some 'd' else none
  | .threat _ => some 'e'
  | .other => none

/-- Art. 2(7): the offence referred to must meet the qualifiers of its point of Art. 3(1) of
    Directive 2017/541 (`Terrorism.Act.qualifies`); point (c) refers to a terrorist group, not
    to such an offence. -/
def Material.offenceQualifies : Material → Bool
  | .incitement o _ _ | .solicitationToCommit o | .instruction o _ | .threat o => o.qualifies
  | .solicitationToParticipate => true
  | .other => false

/-- Art. 2(7): the material is of one of the five types. -/
def Material.isListedType (m : Material) : Bool := m.point.isSome && m.offenceQualifies

/-- Art. 1(3): the purposes that exclude material from being terrorist content. -/
inductive ProtectedPurpose where
  | educational | journalistic | artistic | research
  /-- Preventing or countering terrorism. -/
  | preventingOrCountering
  /-- Expression of polemic or controversial views in the course of public debate. -/
  | publicDebate
  deriving DecidableEq, Repr

/-- Arts. 1(3) and 2(7): terrorist content, given the true purpose of the dissemination as
    assessed under Art. 1(3) (`none` if it is not a protected purpose). -/
def isTerroristContent (m : Material) (truePurpose : Option ProtectedPurpose) : Bool :=
  m.isListedType && truePurpose.isNone

/-- Art. 1(3): material disseminated for a protected purpose is never terrorist content. -/
theorem protected_purpose_excluded (m : Material) (p : ProtectedPurpose) :
    isTerroristContent m (some p) = false := by
  simp [isTerroristContent]

/-- Art. 2(7)(a): incitement that causes no danger is not terrorist content. -/
theorem incitement_needs_danger (o : CriminalProcedure.Terrorism.Act) (a : Bool)
    (tp : Option ProtectedPurpose) :
    isTerroristContent (.incitement o a false) tp = false := by
  cases a <;> simp [isTerroristContent, Material.isListedType, Material.point]

/-- Art. 2(7)(e): a threat to commit a qualifying offence of Art. 3(1)(a) to (i) of Directive
    2017/541 is terrorist content (non-vacuity). -/
theorem threat_is_content (o : CriminalProcedure.Terrorism.Act) (h : o.qualifies = true) :
    isTerroristContent (.threat o) none = true := by
  simp [isTerroristContent, Material.isListedType, Material.point, Material.offenceQualifies, h]

/-- Art. 1(5): for audiovisual media services as defined in Art. 1(1)(a) of Directive
    2010/13/EU, that Directive prevails. -/
def avmsdPrevails (audiovisualMediaService : Bool) : Bool := audiovisualMediaService

/-! ## Removal orders (Art. 3) -/

/-- Art. 3(2): the facts on the issue of a removal order, minutes on one clock
    (`GDPR.Breach.minuteOf`). -/
structure Issue where
  /-- Art. 3(2): the authority has not previously issued a removal order to that provider. -/
  firstToProvider : Bool
  /-- Art. 3(2), second subparagraph: a duly justified case of emergency. -/
  emergency : Bool
  /-- Art. 3(2): when the information on procedures and deadlines was provided, if it was. -/
  informedAt : Option Nat
  /-- When the removal order is issued. -/
  issuedAt : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): prior information at least 12 hours (720 minutes) before the first removal order,
    unless in a duly justified emergency. -/
def priorInformationOk (i : Issue) : Bool :=
  !i.firstToProvider || i.emergency ||
    match i.informedAt with
    | some t => decide (t + 12 * 60 ≤ i.issuedAt)
    | none => false

/-- Art. 3(2) with Regulation 1182/71 Art. 3(1): the stricter reading, 12 whole hours counted
    from the hour after the information. -/
def priorInformation1182 (i : Issue) : Bool :=
  !i.firstToProvider || i.emergency ||
    match i.informedAt with
    | some t => decide (GDPR.Breach.hourPeriodEnd 12 t ≤ i.issuedAt)
    | none => false

/-- Art. 3(2): the stricter reading implies the clock reading. -/
theorem priorInformation1182_ok (i : Issue) (h : priorInformation1182 i = true) :
    priorInformationOk i = true := by
  unfold priorInformation1182 at h
  unfold priorInformationOk
  cases hi : i.informedAt with
  | none => simp only [hi] at h ⊢; exact h
  | some t =>
    simp only [hi] at h ⊢
    have key : t + 12 * 60 ≤ GDPR.Breach.hourPeriodEnd 12 t := by
      unfold GDPR.Breach.hourPeriodEnd; omega
    cases hf : i.firstToProvider <;> cases he : i.emergency <;> simp_all <;> omega

/-- Art. 3(2): no prior information is needed for an order that is not the first. -/
theorem later_order_no_information (i : Issue) (h : i.firstToProvider = false) :
    priorInformationOk i = true := by
  simp [priorInformationOk, h]

/-- Art. 3(2), second subparagraph: no prior information in a duly justified emergency. -/
theorem emergency_no_information (i : Issue) (h : i.emergency = true) :
    priorInformationOk i = true := by
  simp [priorInformationOk, h]

/-- Art. 3(4): the elements of a removal order. -/
structure OrderContents where
  /-- Art. 3(4): the template of Annex I is used. -/
  annexITemplate : Bool
  /-- Art. 3(4)(a): identification of the issuing authority and authentication. -/
  authorityIdentified : Bool
  /-- Art. 3(4)(b): a sufficiently detailed statement of reasons and the type of material of
      Art. 2(7). -/
  reasons : Bool
  /-- Art. 3(4)(b): the point of Art. 2(7) referred to. -/
  materialType : Option Char
  /-- Art. 3(4)(c): an exact URL and, where necessary, additional information. -/
  exactUrl : Bool
  /-- Art. 3(4)(d): a reference to this Regulation as the legal basis. -/
  legalBasis : Bool
  /-- Art. 3(4)(e): date, time stamp and electronic signature. -/
  dateTimeSignature : Bool
  /-- Art. 3(4)(f): information on redress and appeal deadlines. -/
  redressInfo : Bool
  /-- Art. 3(4)(g): a decision not to disclose under Art. 11(3), where necessary. -/
  nonDisclosure : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(4)(b): the points of Art. 2(7). -/
def materialPoints : List Char := ['a', 'b', 'c', 'd', 'e']

/-- Art. 3(4): the order contains every mandatory element (point (g) is optional). -/
def OrderContents.complete (c : OrderContents) : Bool :=
  c.annexITemplate && c.authorityIdentified && c.reasons &&
    (match c.materialType with | some p => materialPoints.contains p | none => false) &&
    c.exactUrl && c.legalBasis && c.dateTimeSignature && c.redressInfo

/-- Art. 3(5): the addressee of a removal order. -/
inductive Addressee where
  | mainEstablishment | legalRepresentative | other
  deriving DecidableEq, Repr

/-- Art. 3(5): the order is addressed to the main establishment or the legal representative. -/
def Addressee.valid : Addressee → Bool
  | .mainEstablishment | .legalRepresentative => true
  | .other => false

/-- Arts. 3(3), 3(7) and 3(8): the facts on the execution of a removal order. -/
structure Execution where
  /-- Art. 3(3): receipt of the removal order. -/
  receivedAt : Nat
  /-- Art. 3(7): when the grounds of force majeure or de facto impossibility ceased, if invoked. -/
  impossibilityEndedAt : Option Nat := none
  /-- Art. 3(8): when the clarification was received, if requested. -/
  clarificationAt : Option Nat := none
  deriving DecidableEq, Repr

/-- Arts. 3(3), 3(7) second subparagraph and 3(8) second subparagraph: the moment from which the
    hour runs. -/
def Execution.start (e : Execution) : Nat :=
  max e.receivedAt (max (e.impossibilityEndedAt.getD 0) (e.clarificationAt.getD 0))

/-- Art. 3(3) with Regulation 1182/71 Art. 3(1) and (2)(a): first minute after the hour. -/
def removalDeadline (e : Execution) : Nat := GDPR.Breach.hourPeriodEnd 1 e.start

/-- Art. 3(3), literal reading: 60 minutes from receipt (or from the moment of Art. 3(7), (8)). -/
def literalRemovalDeadline (e : Execution) : Nat := e.start + 60

/-- Art. 3(3): removal or disabling at minute `t` is within the hour. -/
def removedInTime (e : Execution) (t : Nat) : Bool := decide (t < removalDeadline e)

/-- Art. 3(3): the literal deadline never ends after the Regulation 1182/71 one. -/
theorem literal_le_deadline (e : Execution) : literalRemovalDeadline e ≤ removalDeadline e := by
  unfold literalRemovalDeadline removalDeadline GDPR.Breach.hourPeriodEnd; omega

/-- Art. 3(3): the hour never lasts more than two hours of clock time. -/
theorem deadline_le_two_hours (e : Execution) : removalDeadline e ≤ e.start + 120 := by
  unfold removalDeadline GDPR.Breach.hourPeriodEnd; omega

/-- Art. 3(3): a removal within 60 minutes of receipt is always in time. -/
theorem within_sixty_in_time (e : Execution) (t : Nat) (h : t < e.start + 60) :
    removedInTime e t = true := by
  have := literal_le_deadline e
  unfold literalRemovalDeadline at this
  simp [removedInTime]; omega

/-- Art. 3(3): a removal two hours or more after receipt is always late. -/
theorem after_two_hours_late (e : Execution) (t : Nat) (h : e.start + 120 ≤ t) :
    removedInTime e t = false := by
  have := deadline_le_two_hours e
  simp [removedInTime]; omega

/-- Art. 3(3): counterexample to the literal reading: received at 14:30, removed at 15:45, late
    on a 60-minute count but within the hour under Regulation 1182/71. -/
theorem literal_differs :
    removedInTime ⟨14 * 60 + 30, none, none⟩ (15 * 60 + 45) = true ∧
      ¬ (15 * 60 + 45 < literalRemovalDeadline ⟨14 * 60 + 30, none, none⟩) := by decide

/-- Arts. 3(7) and 3(8): impossibility or a request for clarification only ever postpones the
    deadline. -/
theorem grounds_postpone (e : Execution) :
    removalDeadline { receivedAt := e.receivedAt } ≤ removalDeadline e := by
  unfold removalDeadline GDPR.Breach.hourPeriodEnd Execution.start
  simp only [Option.getD]
  have : e.receivedAt / 60 ≤
      (max e.receivedAt (max (e.impossibilityEndedAt.getD 0) (e.clarificationAt.getD 0))) / 60 :=
    Nat.div_le_div_right (Nat.le_max_left _ _)
  simp only [Option.getD] at this
  omega

/-- Art. 3(9): the state of a removal order with respect to appeal. -/
inductive AppealState where
  /-- The appeal period is running and no appeal has been lodged. -/
  | appealPeriodRunning
  /-- The appeal period expired with no appeal lodged. -/
  | expiredWithoutAppeal
  /-- An appeal is pending. -/
  | appealPending
  /-- The order was confirmed following an appeal. -/
  | confirmedOnAppeal
  /-- The order was annulled following an appeal. -/
  | annulled
  deriving DecidableEq, Repr

/-- Art. 3(9): the removal order is final. -/
def AppealState.final : AppealState → Bool
  | .expiredWithoutAppeal | .confirmedOnAppeal => true
  | _ => false

/-! ## Cross-border removal orders (Art. 4) -/

/-- Art. 4(1): a copy goes to the host Member State when the provider has neither its main
    establishment nor its legal representative in the issuing Member State. -/
def copyRequired {MS : Type} [DecidableEq MS] (issuing host : MS) : Bool :=
  decide (issuing ≠ host)

/-- Art. 4(3): end of the own-initiative scrutiny window, 72 hours from receipt of the copy. -/
def scrutinyWindowEnd (copyReceivedAt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 72 copyReceivedAt

/-- Art. 4(4), first subparagraph: end of the 48 hours to request scrutiny, from receipt of the
    order or of the Art. 11(2) information. -/
def requestWindowEnd (orderOrInfoReceivedAt : Nat) : Nat :=
  GDPR.Breach.hourPeriodEnd 48 orderOrInfoReceivedAt

/-- Art. 4(4), second subparagraph: end of the 72 hours to decide, from receipt of the request. -/
def requestDecisionEnd (requestReceivedAt : Nat) : Nat :=
  GDPR.Breach.hourPeriodEnd 72 requestReceivedAt

/-- Art. 4: a decision of the host authority on a removal order. -/
structure ScrutinyDecision where
  /-- Art. 4(3) (own initiative) or 4(4) (on request). -/
  onRequest : Bool
  /-- The moment that starts the decision period: receipt of the copy (Art. 4(3)) or of the
      request (Art. 4(4)). -/
  periodStart : Nat
  /-- Art. 4(4): when the requester received the order or the Art. 11(2) information (ignored
      for Art. 4(3)). -/
  triggerAt : Nat := 0
  /-- Art. 4(4): when the request was submitted (ignored for Art. 4(3)). -/
  requestAt : Nat := 0
  /-- When the decision was adopted. -/
  adoptedAt : Nat
  /-- The decision finds a serious or manifest infringement of the Regulation or the Charter. -/
  infringement : Bool
  /-- Art. 4(5): the issuing authority was informed beforehand of the intention and reasons. -/
  issuingInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): the request was submitted within the 48 hours. -/
def ScrutinyDecision.requestInTime (s : ScrutinyDecision) : Bool :=
  !s.onRequest || decide (s.requestAt < requestWindowEnd s.triggerAt)

/-- Arts. 4(3) and 4(4): the decision was adopted within its 72 hours. -/
def ScrutinyDecision.inTime (s : ScrutinyDecision) : Bool :=
  decide (s.adoptedAt < GDPR.Breach.hourPeriodEnd 72 s.periodStart)

/-- Art. 4(6): the removal order ceases to have legal effects (Assumption: only a decision in
    time, on an admissible request where relevant, preceded by the Art. 4(5) information). -/
def ScrutinyDecision.endsOrder (s : ScrutinyDecision) : Bool :=
  s.infringement && s.inTime && s.requestInTime && s.issuingInformed

/-- Art. 4(7): the provider must immediately reinstate the content. -/
def ScrutinyDecision.reinstatementDue (s : ScrutinyDecision) : Bool := s.endsOrder

/-- Art. 4(5): without prior information of the issuing authority, no infringement decision ends
    the order. -/
theorem uninformed_no_effect (s : ScrutinyDecision) (h : s.issuingInformed = false) :
    s.endsOrder = false := by
  simp [ScrutinyDecision.endsOrder, h]

/-- Art. 4(6): a decision finding no infringement leaves the order in effect. -/
theorem no_infringement_no_effect (s : ScrutinyDecision) (h : s.infringement = false) :
    s.endsOrder = false := by
  simp [ScrutinyDecision.endsOrder, h]

/-- Art. 4(4): the 48 hours to request end before the 72 hours to decide, for the same start. -/
theorem request_before_decision (t : Nat) : requestWindowEnd t < requestDecisionEnd t := by
  unfold requestWindowEnd requestDecisionEnd GDPR.Breach.hourPeriodEnd; omega

/-! ## Specific measures (Art. 5) -/

/-- Art. 5(4)(a): the objective factors before the competent authority. -/
structure ExposureFacts where
  /-- Final removal orders received in the previous 12 months (Art. 3(9)). -/
  finalOrdersLast12Months : Nat
  /-- Other objective factors. -/
  otherFactors : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(4)(a): the example given in the text ("such as ... two or more final removal orders in
    the previous 12 months") or other objective factors support a finding of exposure. This is
    not a threshold: exposure needs the authority's decision. -/
def ExposureFacts.supportsFinding (f : ExposureFacts) : Bool :=
  decide (2 ≤ f.finalOrdersLast12Months) || f.otherFactors

/-- Art. 5(4): a provider is exposed only once the authority has taken a decision and notified
    it. -/
def exposed (decisionTaken notified : Bool) : Bool := decisionTaken && notified

/-- Art. 5(4): two final orders do not by themselves make a provider exposed. -/
theorem orders_alone_not_exposed :
    ExposureFacts.supportsFinding ⟨2, false⟩ = true ∧ exposed false false = false := by decide

/-- Art. 5(5): the `k`-th report on specific measures (k = 0: the first, within three months of
    receipt of the decision; then annually), as a day number under Regulation 1182/71. -/
def measuresReportDue (hol : List Date) (decisionReceived : Date) (k : Nat) : Nat :=
  periodEnd hol decisionReceived (.months (3 + 12 * k))

/-- Art. 5(7): the decision on a review request is due within three months of its receipt. -/
def reviewDecisionDue (hol : List Date) (requestReceived : Date) : Nat :=
  periodEnd hol requestReceived (.months 3)

/-- Art. 5(2)(a) to (d): the kinds of specific measures; the choice is the provider's. -/
inductive MeasureKind where
  /-- Art. 5(2)(a): technical and operational measures or capacities. -/
  | technicalOrOperational
  /-- Art. 5(2)(b): user reporting or flagging mechanisms. -/
  | userFlagging
  /-- Art. 5(2)(c): other awareness mechanisms, such as user moderation. -/
  | awareness
  /-- Art. 5(2)(d): any other measure the provider considers appropriate. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): the specific measures taken by an exposed provider. -/
structure SpecificMeasures where
  /-- Art. 5(2): the measures chosen. -/
  kinds : List MeasureKind
  /-- Art. 5(3)(a): effective in mitigating the exposure. -/
  effective : Bool
  /-- Art. 5(3)(b): targeted and proportionate. -/
  proportionate : Bool
  /-- Art. 5(3)(c): full account of users' rights. -/
  respectsRights : Bool
  /-- Art. 5(3)(d): diligent and non-discriminatory. -/
  diligent : Bool
  /-- Art. 5(3), second subparagraph: technical measures are used. -/
  technical : Bool
  /-- Art. 5(3), second subparagraph: safeguards, in particular human oversight and
      verification. -/
  humanOversight : Bool
  /-- Art. 5(8): automated tools are used (never required). -/
  automatedTools : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): the specific measures comply. -/
def SpecificMeasures.compliant (s : SpecificMeasures) : Bool :=
  !s.kinds.isEmpty && s.effective && s.proportionate && s.respectsRights && s.diligent &&
    (!s.technical || s.humanOversight)

/-- Art. 5(8), second subparagraph: compliance never requires automated tools. -/
theorem automated_tools_not_required (s : SpecificMeasures) :
    ({ s with automatedTools := false }).compliant = s.compliant := rfl

/-- Art. 5(3), second subparagraph: technical measures without human oversight do not comply. -/
theorem technical_needs_oversight (s : SpecificMeasures) (h1 : s.technical = true)
    (h2 : s.humanOversight = false) : s.compliant = false := by
  simp [SpecificMeasures.compliant, h1, h2]

/-- Art. 5(5): no report is due before the decision is received. -/
theorem report_after_decision (hol : List Date) (d : Date) (hd : d.Valid) (k : Nat) :
    d.toDays ≤ measuresReportDue hol d k := by
  unfold measuresReportDue
  have h1 := lastDay_le_periodEnd hol d (.months (3 + 12 * k))
  have h2 := Date.toDays_le_addMonths hd (3 + 12 * k)
  simp only [Period.lastDay] at h1
  omega

/-! ## Preservation (Art. 6) -/

/-- Art. 6(1): the purposes of preservation. -/
inductive PreservationPurpose where
  /-- Art. 6(1)(a): administrative or judicial review or complaint handling (Art. 10). -/
  | review
  /-- Art. 6(1)(b): prevention, detection, investigation and prosecution of terrorist offences. -/
  | criminal
  deriving DecidableEq, Repr

/-- Art. 6(2): end of the six months of preservation from the removal or disabling, as a day
    number under Regulation 1182/71. -/
def preservationEnd (hol : List Date) (removedOn : Date) : Nat :=
  periodEnd hol removedOn (.months 6)

/-- Art. 6(2), second sentence: an extension is possible only on request of the competent
    authority or court and for ongoing review proceedings. -/
def extensionAllowed (purpose : PreservationPurpose) (requested ongoing : Bool) : Bool :=
  purpose == .review && requested && ongoing

/-- Art. 6(2): the last day of preservation, with an extension to `extendedTo` where allowed. -/
def preservedUntil (hol : List Date) (removedOn : Date) (purpose : PreservationPurpose)
    (requested ongoing : Bool) (extendedTo : Nat) : Nat :=
  if extensionAllowed purpose requested ongoing then max (preservationEnd hol removedOn) extendedTo
  else preservationEnd hol removedOn

/-- Art. 6(2): preservation never ends before six months. -/
theorem six_months_minimum (hol : List Date) (d : Date) (p : PreservationPurpose)
    (r o : Bool) (x : Nat) : preservationEnd hol d ≤ preservedUntil hol d p r o x := by
  unfold preservedUntil
  split <;> omega

/-- Art. 6(2): no extension for the criminal purposes of Art. 6(1)(b). -/
theorem no_extension_for_prosecution (hol : List Date) (d : Date) (r o : Bool) (x : Nat) :
    preservedUntil hol d .criminal r o x = preservationEnd hol d := by
  simp [preservedUntil, extensionAllowed]

/-! ## Transparency (Arts. 7, 8) -/

/-- Art. 7(2): a transparency report is due for a year in which the provider took action or was
    required to take action. -/
def transparencyReportDue (tookAction requiredToAct : Bool) : Bool := tookAction || requiredToAct

/-- Art. 7(2): the report for `year` must be published before this date (1 March of the next
    year). -/
def transparencyReportBefore (year : Nat) : Date := ⟨year + 1, 3, 1⟩

/-- Art. 7(2): a report published on `d` is in time. -/
def transparencyOnTime (year : Nat) (d : Date) : Bool := decide (d < transparencyReportBefore year)

/-- Art. 7(3)(a) to (g): the minimum content of a provider's transparency report. -/
structure ProviderReport where
  /-- Art. 7(3)(a). -/ identificationMeasures : Bool
  /-- Art. 7(3)(b). -/ reappearanceMeasures : Bool
  /-- Art. 7(3)(c). -/ itemsRemovedAndNotRemoved : Bool
  /-- Art. 7(3)(d). -/ complaints : Bool
  /-- Art. 7(3)(e). -/ reviewProceedings : Bool
  /-- Art. 7(3)(f). -/ reinstatedAfterReview : Bool
  /-- Art. 7(3)(g). -/ reinstatedAfterComplaint : Bool
  deriving DecidableEq, Repr

/-- Art. 7(3): every minimum element is present. -/
def ProviderReport.complete (r : ProviderReport) : Bool :=
  r.identificationMeasures && r.reappearanceMeasures && r.itemsRemovedAndNotRemoved &&
    r.complaints && r.reviewProceedings && r.reinstatedAfterReview && r.reinstatedAfterComplaint

/-- Art. 8(1)(a) to (d) and 8(2): the minimum content of an authority's annual report. -/
structure AuthorityReport where
  /-- Art. 8(1)(a). -/ removalOrders : Bool
  /-- Art. 8(1)(b). -/ art5Decisions : Bool
  /-- Art. 8(1)(c). -/ reviewOutcomes : Bool
  /-- Art. 8(1)(d). -/ penalties : Bool
  /-- Art. 8(2): includes information that may prejudice ongoing activities or national
      security. -/
  prejudicialInfo : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the authority report complies. -/
def AuthorityReport.compliant (r : AuthorityReport) : Bool :=
  r.removalOrders && r.art5Decisions && r.reviewOutcomes && r.penalties && !r.prejudicialInfo

/-! ## Remedies, complaints, information (Arts. 9 to 11) -/

/-- Art. 9: the measures that may be challenged. -/
inductive Challenged where
  /-- A removal order (Art. 3(1)). -/
  | removalOrder
  /-- A decision on a scrutiny request (Art. 4(4)). -/
  | art4_4Decision
  /-- A decision under Art. 5(4), (6) or (7). -/
  | art5Decision
  deriving DecidableEq, Repr

/-- Art. 9: who seeks a remedy. -/
inductive Claimant where
  | hostingProvider | contentProvider
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): the claimant has a right to an effective remedy against the measure. -/
def remedyAvailable : Claimant → Challenged → Bool
  | .hostingProvider, _ => true
  | .contentProvider, .art5Decision => false
  | .contentProvider, _ => true

/-- Art. 9(1) and (2): the courts are those of the Member State of the authority that issued the
    order or took the decision. -/
def forum {MS : Type} (authorityState : MS) : MS := authorityState

/-- Art. 9(2): content providers have no remedy under this Regulation against Art. 5
    decisions. -/
theorem contentProvider_not_art5 : remedyAvailable .contentProvider .art5Decision = false := rfl

/-- Art. 10(1): the complaint mechanism covers removal by specific measures (Art. 5), not removal
    following a removal order. -/
def complaintMechanismApplies (removedUnderSpecificMeasures : Bool) : Bool :=
  removedUnderSpecificMeasures

/-- Art. 10(2): the complainant is informed of the outcome within two weeks of receipt (day
    number under Regulation 1182/71). -/
def complaintOutcomeDue (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 2)

/-- Art. 10(2): a complaint outcome. -/
structure ComplaintOutcome where
  /-- Day on which the complainant was informed. -/
  informedOn : Date
  /-- The complaint was rejected. -/
  rejected : Bool
  /-- Reasons were given. -/
  reasonsGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2): the outcome is in time and, if rejected, reasoned. -/
def ComplaintOutcome.compliant (hol : List Date) (received : Date) (o : ComplaintOutcome) : Bool :=
  decide (o.informedOn.toDays ≤ complaintOutcomeDue hol received) &&
    (!o.rejected || o.reasonsGiven)

/-- Art. 10(2): two weeks never end before 14 days. -/
theorem complaint_at_least_14 (hol : List Date) (d : Date) :
    d.toDays + 14 ≤ complaintOutcomeDue hol d := by
  have := lastDay_le_periodEnd hol d (.weeks 2)
  simp only [Period.lastDay] at this
  unfold complaintOutcomeDue; omega

/-- Art. 11(3): last day of non-disclosure, six weeks from the decision, twelve if extended. -/
def nonDisclosureEnd (hol : List Date) (decision : Date) (extended : Bool) : Nat :=
  periodEnd hol decision (.weeks (if extended then 12 else 6))

/-- Arts. 11(1) to (3): the provider must inform the content provider on `d`. -/
def mustInformContentProvider (hol : List Date) (nonDisclosureDecision : Option Date)
    (extended : Bool) (d : Date) : Bool :=
  match nonDisclosureDecision with
  | none => true
  | some dec => decide (nonDisclosureEnd hol dec extended < d.toDays)

/-! ## Competent authorities, cooperation, contact points (Arts. 12, 14, 15) -/

/-- Art. 12(1)(a) to (d): the tasks of the competent authorities. -/
inductive Task where
  | issueOrders | scrutiniseOrders | overseeSpecificMeasures | imposePenalties
  deriving DecidableEq, Repr

/-- Art. 12(1): every task must be assigned. -/
def allTasks : List Task := [.issueOrders, .scrutiniseOrders, .overseeSpecificMeasures,
  .imposePenalties]

/-- Art. 12(1): the designation covers every task. -/
def designationComplete (assigned : List Task) : Bool := allTasks.all assigned.contains

/-- Art. 14(5): whom the provider informs of terrorist content involving an imminent threat to
    life. -/
inductive ThreatRecipient where
  /-- The authorities competent for criminal investigation in the Member States concerned. -/
  | statesConcerned
  /-- The contact point (Art. 12(2)) of the Member State of jurisdiction, and Europol. -/
  | contactPointAndEuropol
  deriving DecidableEq, Repr

/-- Art. 14(5): the recipients, depending on whether the Member States concerned can be
    identified. -/
def threatRecipients (statesIdentifiable : Bool) : List ThreatRecipient :=
  if statesIdentifiable then [.statesConcerned] else [.contactPointAndEuropol]

/-- Art. 15(2): the languages of the contact point include at least one official language of the
    Member State of main establishment or legal representative. -/
def contactLanguagesOk (contact hostOfficial : List Institutions.OfficialJournal.Language) :
    Bool :=
  contact.any hostOfficial.contains

/-- Art. 15(1): a contact point for electronic receipt and expeditious processing of removal
    orders, with its details made public. -/
def contactPointOk (designated electronicReceipt publiclyAvailable : Bool) : Bool :=
  designated && electronicReceipt && publiclyAvailable

/-! ## Competent authorities and cooperation (Arts. 13, 14), delegated acts (Art. 19) -/

/-- Art. 13(1): necessary powers and sufficient resources; Art. 13(2): objective,
    non-discriminatory, respecting fundamental rights, and no instructions from any other body
    for the Art. 12(1) tasks (national constitutional supervision is not excluded). -/
def authorityIndependent (powers resources objective seeksInstructions : Bool) : Bool :=
  powers && resources && objective && !seeksInstructions

/-- Art. 14(1) to (4): the cooperation channels: authorities among themselves and with Europol
    on removal orders (14(1)); with the Art. 12(1)(c) and (d) authorities on specific measures
    and penalties (14(2)); secure channels (14(3)); dedicated tools for removal-order feedback
    and specific measures (14(4)). -/
inductive CooperationTopic where
  | removalOrders | specificMeasuresAndPenalties | secureChannels | dedicatedTools
  deriving DecidableEq, Repr

/-- Art. 14(6): copies of removal orders to Europol are encouraged, not required. -/
def copyToEuropolRequired : Bool := false

/-- Art. 19(1): delegated acts on technical requirements for electronic transmission of removal
    orders; Art. 19(2): delegated acts amending the annexes (templates). -/
inductive DelegatedPurpose where
  | electronicTransmission | annexTemplates
  deriving DecidableEq, Repr

/-! ## Jurisdiction and legal representative (Arts. 16, 17) -/

/-- Art. 16: the Member State or States with jurisdiction for Arts. 5, 18 and 21. -/
inductive Jurisdiction (MS : Type) where
  | state (ms : MS)
  | allMemberStates
  deriving DecidableEq, Repr

/-- Art. 16(1), (2): the main establishment in the Union, otherwise the legal representative,
    otherwise all Member States. -/
def jurisdiction {MS : Type} (mainEstablishment legalRep : Option MS) : Jurisdiction MS :=
  match mainEstablishment, legalRep with
  | some m, _ => .state m
  | none, some r => .state r
  | none, none => .allMemberStates

/-- Art. 17(1): a legal representative is required when there is no main establishment in the
    Union. -/
def legalRepRequired {MS : Type} (mainEstablishment : Option MS) : Bool := mainEstablishment.isNone

/-- Art. 17(2): the legal representative resides or is established in a Member State where the
    provider offers its services. -/
def legalRepLocationOk {MS : Type} [DecidableEq MS] (rep : MS) (offeredIn : List MS) : Bool :=
  offeredIn.contains rep

/-- Art. 16(1): with a main establishment, a legal representative elsewhere does not change the
    jurisdiction. -/
theorem mainEstablishment_prevails {MS : Type} (m : MS) (r : Option MS) :
    jurisdiction (some m) r = .state m := rfl

/-- Art. 16(2): a provider outside the Union without a legal representative is under the
    jurisdiction of all Member States. -/
theorem no_rep_all_states {MS : Type} : jurisdiction (none : Option MS) none = .allMemberStates :=
  rfl

/-! ## Penalties (Art. 18) -/

/-- Art. 18(1): the provisions of the Regulation whose infringement a provider may commit. -/
inductive Provision where
  | art3_3 | art3_6 | art3_7 | art3_8 | art4_2 | art4_7
  | art5_1 | art5_2 | art5_3 | art5_5 | art5_6
  | art6 | art7 | art10 | art11 | art14_5 | art15_1 | art15_2 | art17
  deriving DecidableEq, Repr

/-- Art. 18(1), first subparagraph: penalties are limited to these provisions. -/
def Provision.penalisable : Provision → Bool
  | .art3_7 | .art3_8 | .art15_2 => false
  | _ => true

/-- Art. 18(3): a systematic or persistent failure under Art. 3(3). -/
def heightenedCapApplies (p : Provision) (systematicOrPersistent : Bool) : Bool :=
  p == .art3_3 && systematicOrPersistent

/-- Art. 18(3): 4 % of global turnover of the preceding business year, in basis points. -/
def capBasisPoints : Nat := 400

/-- Art. 18(3): the maximum financial penalty in cents for a systematic or persistent failure
    under Art. 3(3), given the global turnover of the preceding business year in cents; `none`
    where the Regulation fixes no figure. -/
def maxFinancialPenalty (p : Provision) (systematicOrPersistent : Bool) (turnover : Nat) :
    Option Nat :=
  if heightenedCapApplies p systematicOrPersistent then some (turnover * capBasisPoints / 10000)
  else none

/-- Art. 18(3): the maximum is monotone in turnover. -/
theorem cap_mono (a b : Nat) (h : a ≤ b) :
    a * capBasisPoints / 10000 ≤ b * capBasisPoints / 10000 :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 18(3): the maximum never exceeds one twenty-fifth of turnover. -/
theorem cap_le_turnover (t : Nat) : t * capBasisPoints / 10000 ≤ t / 25 := by
  unfold capBasisPoints; omega

/-- Art. 18(3): an isolated failure under Art. 3(3) does not trigger the 4 % provision. -/
theorem isolated_no_cap (t : Nat) : maxFinancialPenalty .art3_3 false t = none := rfl

/-- Art. 18(2): the circumstances taken into account; (f) reuses the size classes of
    Recommendation 2003/361/EC (`DSA.Size`). -/
structure PenaltyCircumstances where
  /-- Art. 18(2)(a). -/ gravity : Nat
  /-- Art. 18(2)(b). -/ intentional : Bool
  /-- Art. 18(2)(c). -/ previousInfringements : Nat
  /-- Art. 18(2)(d): financial strength, here the turnover in cents. -/ turnover : Nat
  /-- Art. 18(2)(e). -/ cooperated : Bool
  /-- Art. 18(2)(f). -/ size : DSA.Size
  /-- Art. 18(2)(g): degree of fault, given the technical and organisational measures taken. -/
  faultDegree : Nat
  deriving DecidableEq, Repr

/-- Art. 18(2)(f): the provider is a micro, small or medium-sized enterprise. -/
def PenaltyCircumstances.sme (c : PenaltyCircumstances) : Bool := decide (c.size.rank ≤ 2)

end EuLaw.Digital.TerroristContent
