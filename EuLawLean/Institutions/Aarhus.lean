import EuLawLean.Environment.EnvironmentalInformation
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1367/2006: the Aarhus Convention applied to Union institutions and bodies

Regulation (EC) No 1367/2006 of the European Parliament and of the Council of 6 September 2006
on the application of the provisions of the Aarhus Convention on Access to Information, Public
Participation in Decision-making and Access to Justice in Environmental Matters to Union
institutions and bodies, OJ L 264, 25.9.2006, p. 13,
ELI <http://data.europa.eu/eli/reg/2006/1367/oj>.

Version used: consolidated text 02006R1367-20230429, retrieved from CELLAR on 11 December 2026.
The only amending act is Regulation (EU) 2021/1767 (OJ L 356, 8.10.2021, p. 1), which widened
the internal review to all non-legislative acts with legal and external effects (Art. 2(1)(g)
and (h)), lengthened the time limits of Art. 10 to 8, 16 and 22 weeks, opened the review to
other members of the public (Art. 11(1a), applicable from 29 April 2023 under Art. 2 of
Regulation 2021/1767), added Art. 11a and replaced Art. 12(2). No later amendment is known to
CELLAR and no amending proposal is pending.

The access to environmental information (Title II) runs through Regulation (EC) No 1049/2001,
modelled in `EuLaw.Institutions.AccessToDocuments`: this module reuses its `Ground`, `Part`,
`Document`, `partWithheld`, `overridden` and `addWorkingDays`, which already carry the deemed
override of Art. 6(1) for information on emissions.

## Modelled

* Art. 2: definitions (Union institution or body and its capacities, environmental information,
  plans and programmes, environmental law, administrative act and omission, Art. 2(2)
  exclusions).
* Art. 3: everyone may request environmental information, without discrimination.
* Art. 4(4): state of the environment report at intervals not exceeding four years.
* Art. 6: deemed overriding public interest for emissions (Art. 6(1) first sentence, read as in
  Commission v Stichting Greenpeace Nederland, C-673/13 P), and the extra refusal ground for the
  protection of the environment (Art. 6(2)).
* Art. 7: prompt referral to a possible source, or transfer to a relevant body with notice
  to the applicant, within 15 working days of receipt.
* Art. 8: cooperation with a requesting public authority during an imminent threat; the
  authority needs assistance with immediate warning of the potentially affected public. The
  environmental information may be held by or for the Union bodies or the requesting authority.
  Consolidated Arts. 7 and 8: https://eur-lex.europa.eu/eli/reg/2006/1367/2023-04-29/eng.
* Art. 9(4): eight weeks for comments, four weeks' notice of hearings, and the exception.
* Art. 10: request within eight weeks, written reply within 16 weeks, at most 22 weeks.
* Art. 11: NGO criteria (Art. 11(1)) and other members of the public (Art. 11(1a)).
* Art. 12: who may bring proceedings before the Court of Justice.
* Arts. 13 and 14 (and Art. 2 of Regulation 2021/1767): dates.

## Case law (read on CELLAR on 11 December 2026)

* C-673/13 P Commission v Stichting Greenpeace Nederland and PAN Europe, 23 November 2016:
  the concept of information which "relates to emissions into the environment" must not be
  interpreted restrictively (paras. 51 to 55); it covers actual emissions and foreseeable
  emissions under normal or realistic conditions of use (paras. 74, 75 and 79), information on
  the effects of those emissions and enabling the public to check their assessment (para. 80),
  but not purely hypothetical emissions (paras. 71 and 72) nor any information with some link,
  even direct, to emissions (para. 81). Operative part: the judgment of the General Court
  (T-545/11) is set aside and the case referred back.
* C-57/16 P ClientEarth v Commission, 4 September 2018: impact assessment documents contain
  environmental information under Art. 2(1)(d)(v) (paras. 96 and 97); no general presumption of
  confidentiality covers them under Art. 4(3) of Regulation 1049/2001. Operative part: the
  Commission's refusals of 1 and 3 April 2014 are annulled. The presumption itself is recorded
  in `AccessToDocuments.presumptions`.

## Assumptions

* Facts that the institution or the Court assesses (harm to a protected interest, the
  Art. 6(2) risk to the environment, impairment of rights, sufficient public interest, whether
  an act may contravene environmental law, a manifestly unfounded request) are Boolean inputs.
* Art. 6(1) first sentence: "Article 4(2), first and third indents, ... with the exception of
  investigations" is the `commercialInterests` and `inspectionsAudits` grounds of
  `AccessToDocuments.Ground`; `investigations` keeps its ordinary public interest test.
* Art. 6(1) second sentence (restrictive interpretation of the other exceptions) is a rule of
  assessment: the harm inputs are taken to be the result of that restrictive assessment.
* Art. 6(2) is an additional exception with no public interest override in the text: it is not
  displaced by the emissions presumption (which the text ties to Art. 4(2) of 1049/2001 only).
* Time limits in weeks follow Regulation (EEC, Euratom) No 1182/71 (`periodEnd`, with Art. 3(4)
  roll-over to the next working day). The 16 and 22 weeks of Art. 10(2) and (3) run from the
  day on which the eight-week time limit for the request expires, after roll-over.
* Art. 10(1): "adopted, notified or published, whichever is the latest" is the latest of the
  dates given; the omission time limit runs from the date when the act was required.
* Art. 11(1)(c): "existed for more than two years" on the day of the request, meaning that the
  request is made after the second anniversary of the founding date.
* Art. 11(1a)(b): the 4 000 supporters are counted across all Member States, and at least five
  Member States must each reach 250. The stricter reading (4 000 counted only in the Member
  States reaching 250) is `supportStrict`; it implies the reading used (`supportStrict_support`).
* Art. 12(1) names only the NGO that made the request; after Regulation 2021/1767 only
  Art. 12(2) (failure to act) also names other members of the public. Proceedings of other
  members of the public against a reply, which would rest on Art. 263 TFEU alone, are not
  modelled.
* Art. 9(4) "time limits may be shortened" in urgent cases or after an earlier consultation:
  no minimum then applies.

Not modelled: Art. 1 (objective), Art. 4(1) to (3) and Art. 5 (dissemination and quality of
information), Art. 9(1) to (3) and (5) (qualitative
participation duties), Art. 11(2) (Commission provisions), Art. 11a (publication and online
systems), the combination of multiple requests (Art. 10(2) second sentence).
-/

namespace EuLaw.Institutions.Aarhus

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
open EuLaw.Institutions.OfficialJournal EuLaw.Environment

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(c): the capacity in which a Union institution or body acts. -/
inductive Capacity where
  | administrative
  | legislative
  | judicial
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): Titles II (access to environmental information, Arts. 3 to 8), III (public
    participation, Art. 9) and IV (internal review and access to justice, Arts. 10 to 12). -/
inductive Title where
  | accessToInformation
  | publicParticipation
  | internalReview
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): a body acting in a judicial or legislative capacity is not a "Union
    institution or body", except that Title II applies to it when acting in a legislative
    capacity. -/
def Capacity.covers : Capacity → Title → Bool
  | .administrative, _ => true
  | .legislative, .accessToInformation => true
  | _, _ => false

/-- Art. 2(1)(c): the Regulation never applies to a body acting in a judicial capacity. -/
theorem judicial_never_covered (t : Title) : Capacity.judicial.covers t = false := by
  cases t <;> rfl

/-- Art. 2(1)(d)(i) to (vi): the six categories of environmental information. -/
inductive InfoCategory where
  /-- (i) state of the elements of the environment. -/
  | stateOfElements
  /-- (ii) factors such as substances, energy, noise, radiation, waste, emissions. -/
  | factors
  /-- (iii) measures, including policies, legislation, plans and programmes. -/
  | measures
  /-- (iv) reports on the implementation of environmental legislation. -/
  | implementationReports
  /-- (v) cost-benefit and other economic analyses used for measures (C-57/16 P, para. 97:
      impact assessments). -/
  | economicAnalyses
  /-- (vi) human health and safety, conditions of life, cultural sites, in as much as they are
      or may be affected through the elements of the environment. -/
  | humanHealth (affectedThroughEnvironment : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1)(d): a category counts, point (vi) only through the environment. -/
def InfoCategory.qualifies : InfoCategory → Bool
  | .humanHealth b => b
  | _ => true

/-- Art. 2(1)(d): information on at least one qualifying category is environmental
    information. -/
def isEnvironmentalInformation (cs : List InfoCategory) : Bool := cs.any InfoCategory.qualifies

/-- Art. 2(1)(e): a plan or programme. -/
structure PlanProgramme where
  /-- (i) prepared and, as appropriate, adopted by a Union institution or body. -/
  unionPrepared : Bool
  /-- (ii) required under legislative, regulatory or administrative provisions. -/
  required : Bool
  /-- (iii) contributes to, or is likely to have significant effects on, the objectives of
      Union environmental policy. -/
  environmentalEffects : Bool
  /-- A general environmental action programme (always included). -/
  generalActionProgramme : Bool := false
  /-- Excluded: financial or budget plans, internal work programmes, civil protection
      emergency plans. -/
  excludedType : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(e): a plan or programme relating to the environment. -/
def PlanProgramme.relatesToEnvironment (p : PlanProgramme) : Bool :=
  !p.excludedType &&
    (p.generalActionProgramme || (p.unionPrepared && p.required && p.environmentalEffects))

/-- Art. 2(1)(f): the objectives of Union policy on the environment (Art. 191(1) TFEU). -/
inductive EnvObjective where
  | qualityOfEnvironment
  | humanHealth
  | naturalResources
  | internationalMeasures
  deriving DecidableEq, Repr

/-- Art. 2(1)(f): a piece of Union legislation. -/
structure UnionLegislation where
  /-- The objectives of Union environmental policy it contributes to. -/
  objectives : List EnvObjective
  /-- Whether its legal basis is Art. 192 TFEU (irrelevant under Art. 2(1)(f)). -/
  environmentalLegalBasis : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(f): environmental law, irrespective of its legal basis. -/
def UnionLegislation.isEnvironmentalLaw (l : UnionLegislation) : Bool := !l.objectives.isEmpty

/-- Art. 2(1)(f) "irrespective of its legal basis". -/
theorem environmentalLaw_legalBasis_irrelevant (l : UnionLegislation) (b : Bool) :
    { l with environmentalLegalBasis := b }.isEnvironmentalLaw = l.isEnvironmentalLaw := rfl

/-- Art. 2(2): capacities as an administrative review body, excluded from review. -/
inductive ReviewBodyCapacity where
  /-- Art. 2(2)(a): competition rules. -/
  | competition
  /-- Art. 2(2)(b): infringement proceedings. -/
  | infringement
  /-- Art. 2(2)(c): Ombudsman proceedings. -/
  | ombudsman
  /-- Art. 2(2)(d): OLAF proceedings. -/
  | olaf
  deriving DecidableEq, Repr

/-- Art. 2(1)(g) and (h): an act, or the failure to adopt one. -/
structure Measure where
  /-- The act is (would be) non-legislative. -/
  nonLegislative : Bool
  /-- It has (would have) legal and external effects. -/
  legalAndExternalEffects : Bool
  /-- It contains provisions that may contravene, or the failure may contravene,
      environmental law within the meaning of Art. 2(1)(f). -/
  mayContraveneEnvironmentalLaw : Bool
  /-- Art. 2(2): taken in a capacity as an administrative review body. -/
  reviewBody : Option ReviewBodyCapacity := none
  deriving DecidableEq, Repr

/-- Art. 2(1)(g), (h) and 2(2): an administrative act or administrative omission. -/
def Measure.reviewable (m : Measure) : Bool :=
  m.nonLegislative && m.legalAndExternalEffects && m.mayContraveneEnvironmentalLaw &&
    m.reviewBody.isNone

/-- Art. 2(2): measures of a review body are never administrative acts or omissions. -/
theorem reviewBody_not_reviewable (m : Measure) (c : ReviewBodyCapacity)
    (h : m.reviewBody = some c) : m.reviewable = false := by
  simp [Measure.reviewable, h]

/-! ## Art. 3: access for everyone -/

/-- Art. 3 (environmental information) and Reg 1049/2001 Art. 2(1) (other documents): the
    applicant has a right of access. For environmental information there is no condition of
    citizenship, nationality, residence or seat. -/
def hasRightOfAccess (environmental : Bool) (a : Applicant) : Bool :=
  environmental || a.hasRight

/-- Art. 3: every applicant has the right of access to environmental information. -/
theorem environmental_no_discrimination (a : Applicant) : hasRightOfAccess true a = true := rfl

/-! ## Art. 4(4): state of the environment report -/

/-- Art. 4(4): consecutive reports on the state of the environment published at intervals not
    exceeding four years. -/
def reportsRegular : List Date → Bool
  | a :: b :: rest => decide (b.toDays ≤ (a.addMonths 48).toDays) && reportsRegular (b :: rest)
  | _ => true

/-! ## Art. 6: exceptions for environmental information -/

/-- C-673/13 P on Art. 6(1): how information is linked to emissions into the environment. -/
inductive EmissionsLink where
  /-- Actual emissions (nature, composition, quantity, date, place, effects; para. 79). -/
  | actual
  /-- Foreseeable emissions under normal or realistic conditions of use (paras. 74, 75). -/
  | foreseeable
  /-- Purely hypothetical emissions (paras. 71, 72). -/
  | hypothetical
  /-- Some other link, even direct, to emissions (para. 81). -/
  | otherLink
  /-- No link. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 6(1) first sentence, C-673/13 P: the information "relates to emissions into the
    environment". -/
def EmissionsLink.relatesToEmissions : EmissionsLink → Bool
  | .actual | .foreseeable => true
  | _ => false

/-- A severable part of a document holding environmental information (Art. 3, Reg 1049/2001
    Art. 4(6)). -/
structure EnvPart where
  /-- The facts under Reg 1049/2001; its `emissions` field is replaced by `link`. -/
  part : Part
  /-- C-673/13 P: the link with emissions into the environment. -/
  link : EmissionsLink := .unrelated
  /-- Art. 6(2): the institution refuses because disclosure would adversely affect the
      protection of the environment to which the information relates. -/
  protectsEnvironment : Bool := false
  deriving Repr

/-- Art. 6(1): the part as seen by Reg 1049/2001, with the emissions flag derived from the
    link. -/
def EnvPart.toPart (e : EnvPart) : Part := { e.part with emissions := e.link.relatesToEmissions }

/-- Arts. 3 and 6: the part is withheld under Reg 1049/2001 as modified by Art. 6(1), or under
    the extra ground of Art. 6(2). -/
def envPartWithheld (d : Document) (e : EnvPart) : Bool :=
  partWithheld d e.toPart || e.protectsEnvironment

/-- Arts. 3 and 6, Reg 1049/2001 Art. 4(6): outcome of a request for environmental
    information (the `parts` of `d` are ignored; `ps` are its parts). -/
def envDecision (d : Document) (ps : List EnvPart) : Outcome :=
  if ps.all (fun e => !envPartWithheld d e) then .fullAccess
  else if ps.all (envPartWithheld d) then .refusal
  else .partialAccess

/-- Art. 6(1) first sentence: for information relating to emissions, an overriding public
    interest is always deemed to exist against commercial interests and inspections or audits
    (Reg 1049/2001 Art. 4(2), first and third indents). -/
theorem emissions_always_overriding (e : EnvPart) (he : e.link.relatesToEmissions = true)
    (g : Ground) (hg : g = .commercialInterests ∨ g = .inspectionsAudits) :
    overridden e.toPart g = true := by
  rcases hg with rfl | rfl <;>
    simp [overridden, EnvPart.toPart, he, Ground.isAbsolute, Ground.aarhusDeemedOverride]

/-- Art. 6(1): those grounds therefore never bar access to emissions information, whatever
    the age, origin or harm. -/
theorem emissions_never_barred (d : Document) (e : EnvPart) (he : e.link.relatesToEmissions = true)
    (g : Ground) (hg : g = .commercialInterests ∨ g = .inspectionsAudits) :
    bars d e.toPart g = false := by
  simp [bars, emissions_always_overriding e he g hg]

/-- Art. 6(1): a part on emissions, not sensitive, not refused under Art. 6(2), whose only
    grounds are commercial interests or inspections and audits, is released. -/
theorem emissions_released (d : Document) (e : EnvPart) (hs : d.sensitive = none)
    (he : e.link.relatesToEmissions = true) (h62 : e.protectsEnvironment = false)
    (hg : ∀ g ∈ effectiveGrounds d e.toPart, g = .commercialInterests ∨ g = .inspectionsAudits) :
    envPartWithheld d e = false := by
  have : (effectiveGrounds d e.toPart).any (bars d e.toPart) = false :=
    List.any_eq_false.mpr fun g hm => by simp [emissions_never_barred d e he g (hg g hm)]
  simp [envPartWithheld, partWithheld, hs, this, h62]

/-- C-673/13 P, paras. 71 and 72: purely hypothetical emissions are not covered. -/
theorem hypothetical_not_emissions : EmissionsLink.hypothetical.relatesToEmissions = false := rfl

/-- Art. 6(2): the environmental protection ground always permits refusal. -/
theorem protectsEnvironment_withheld (d : Document) (e : EnvPart)
    (h : e.protectsEnvironment = true) : envPartWithheld d e = true := by
  simp [envPartWithheld, h]

/-! ## Art. 7: information not held -/

/-- Art. 7: day by whose end the applicant must be told where to apply, or the request
    transferred: 15 working days after receipt (Reg 1182/71 Art. 3(1)). -/
def notHeldDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 15

/-- Art. 7: the time limit is at least 15 calendar days after receipt. -/
theorem notHeldDeadline_ge (hol : List Date) (received : Date) :
    received.toDays + 15 ≤ notHeldDeadline hol received :=
  le_addWorkingDays hol _ 15

/-- Art. 2(1)(d), Arts. 7 and 8: the information's material form and its subject matter. -/
structure InformationRecord where
  materialForm : Bool
  categories : List InfoCategory
  deriving Repr

/-- Art. 2(1)(d): a material record with at least one qualifying environmental category. -/
def InformationRecord.environmental (i : InformationRecord) : Bool :=
  i.materialForm && isEnvironmentalInformation i.categories

/-- Art. 7: a possible recipient of a referral or transfer. For a Union body the capacity
    is that in which it acts; for a national body use Directive 2003/4/EC, Art. 2(2). -/
inductive ReferralTarget where
  | unionBody (capacity : Capacity)
  | nationalBody (body : EnvironmentalInformation.Body)
  deriving Repr

/-- Art. 7 and Art. 2(1)(c): either kind of institution must meet its applicable definition. -/
def ReferralTarget.qualifies (nationalLaw : EnvironmentalInformation.Transposition) :
    ReferralTarget → Bool
  | .unionBody capacity => capacity.covers .accessToInformation
  | .nationalBody body => EnvironmentalInformation.isPublicAuthority nationalLaw body

/-- Art. 7: either tell the applicant where the addressee believes they can apply, or
    transfer the request to a relevant body and notify the applicant of the transfer.
    `none` on the second route means that the applicant received no transfer notice. -/
inductive NotHeldAction where
  | noAction
  | inform (target : ReferralTarget) (believedPossibleSource : Bool) (informedOn : Date)
  | transfer (target : ReferralTarget) (relevant : Bool) (transferredOn : Date) (noticeOn : Option Date)
  deriving Repr

/-- Art. 7: for an access request received by the Union addressee, check its response only
    where the information is environmental and not held by that addressee. Both routes are
    subject to promptness on the facts and the fifteen-working-day outer limit. The dates
    supplied are those of actual actions, and a transfer notice refers to the actual transfer. -/
def notHeldResponse (nationalLaw : EnvironmentalInformation.Transposition)
    (capacity : Capacity) (information : InformationRecord) (heldByAddressee : Bool)
    (hol : List Date) (received : Date) (asPromptlyAsPossible : Bool) (action : NotHeldAction) :
    Option Bool :=
  if !capacity.covers .accessToInformation || !information.environmental || heldByAddressee then none
  else
    let inTime := fun (d : Date) => decide (received.toDays ≤ d.toDays ∧ d.toDays ≤ notHeldDeadline hol received)
    some (asPromptlyAsPossible && match action with
      | .noAction => false
      | .inform target believed day => target.qualifies nationalLaw && believed && inTime day
      | .transfer target relevant day notice =>
        target.qualifies nationalLaw && relevant && inTime day &&
          notice.any (fun n => decide (day.toDays ≤ n.toDays) && inTime n))

/-- Art. 7: transferring a request without informing the applicant never satisfies the
    response duty, even if the transfer was immediate and reached the right body. -/
theorem transfer_without_notice_not_sufficient (law : EnvironmentalInformation.Transposition)
    (c : Capacity) (i : InformationRecord) (held : Bool) (hol : List Date) (received : Date)
    (prompt : Bool) (toBody : ReferralTarget) (relevant : Bool) (day : Date) :
    notHeldResponse law c i held hol received prompt (.transfer toBody relevant day none) ≠ some true := by
  simp [notHeldResponse]

/-! ## Art. 8: cooperation during an imminent threat -/

/-- Art. 8, first subparagraph: interests protected against an imminent threat. An event
    can threaten more than one. The cause (natural or human) does not change the duty. -/
inductive ThreatenedInterest where
  | humanHealth | life | environment
  deriving DecidableEq, Repr

/-- Art. 8, first subparagraph: the addressed Union body and, when there is a request,
    the requesting body assessed under Directive 2003/4/EC. The list records only threats
    that are imminent; an empty list includes a purely prospective or unrelated threat. -/
structure CooperationRequest where
  unionCapacity : Capacity
  requester : Option EnvironmentalInformation.Body
  imminentThreats : List ThreatenedInterest
  deriving Repr

/-- Art. 8 read with Art. 2(1)(c) and Directive 2003/4/EC Art. 2(2): cooperation is
    triggered by a request from a public authority and a qualifying imminent threat. -/
def CooperationRequest.triggered (law : EnvironmentalInformation.Transposition)
    (r : CooperationRequest) : Bool :=
  r.unionCapacity.covers .accessToInformation && !r.imminentThreats.isEmpty &&
    r.requester.any (EnvironmentalInformation.isPublicAuthority law)

/-- Art. 8, first subparagraph: one record assessed in relation to this threat and the
    potentially affected public. Holdings include documents held for either side by others.
    `authorityHolding` concerns the requesting public authority, not an unrelated third party. -/
structure WarningRecord where
  id : String
  information : InformationRecord
  couldEnablePreventionOrMitigation : Bool
  heldByUnion : Bool := false
  heldForUnion : Bool := false
  authorityHolding : EnvironmentalInformation.HoldingFacts := {}
  deriving Repr

/-- Art. 8: include all useful environmental information held by or on behalf of the
    Union institutions or bodies, the requesting authority, or both. Either side suffices. -/
def WarningRecord.forAffectedPublic (r : WarningRecord) : Bool :=
  r.information.environmental && r.couldEnablePreventionOrMitigation &&
    (r.heldByUnion || r.heldForUnion || r.authorityHolding.heldByOrFor)

/-- Art. 8, first subparagraph: on a qualifying request, the Union body collaborates with
    and assists the authority to enable immediate dissemination by that authority to the
    potentially affected public. The result identifies all records within the duty's scope.
    `some []` means no supplied record qualifies. `none` means the request did not trigger
    this duty. The second subparagraph preserves specific obligations under other Union laws;
    their operation and actual delivery of warnings are outside this decision. -/
def cooperationForImmediateWarning (law : EnvironmentalInformation.Transposition)
    (request : CooperationRequest) (records : List WarningRecord) : Option (List WarningRecord) :=
  if request.triggered law then some (records.filter WarningRecord.forAffectedPublic) else none

/-- Art. 8, first subparagraph: how the Union body worked with the requesting authority
    regarding a record. The findings concern what the assistance enabled the authority
    to do, independently of when the authority actually issued a warning. -/
structure WarningAssistance where
  collaboratedWithAndAssistedAuthority : Bool
  enabledImmediateDissemination : Bool
  enabledWarningOfPotentiallyAffectedPublic : Bool
  deriving Repr

/-- Art. 8: for each qualifying record, check whether the Union body's cooperation enabled
    the public authority to warn the potentially affected public without delay. Record IDs
    distinguish the items in the supplied inventory. With no qualifying item this check
    finds no missing item-specific assistance. -/
def cooperationResponse (law : EnvironmentalInformation.Transposition) (q : CooperationRequest)
    (rs : List WarningRecord) (assistance : String → WarningAssistance) : Option Bool :=
  (cooperationForImmediateWarning law q rs).map fun required => required.all fun r =>
    let a := assistance r.id
    a.collaboratedWithAndAssistedAuthority && a.enabledImmediateDissemination &&
      a.enabledWarningOfPotentiallyAffectedPublic

/-- Art. 8, first subparagraph: an eligible record held only by a contractor on the
    Union's behalf still belongs in the assistance with immediate warning. -/
theorem held_for_union_record_included (law : EnvironmentalInformation.Transposition)
    (q : CooperationRequest) (trigger : q.triggered law = true) (rs : List WarningRecord)
    (r : WarningRecord) (member : r ∈ rs) (env : r.information.environmental = true)
    (useful : r.couldEnablePreventionOrMitigation = true) (holding : r.heldForUnion = true) :
    ∃ selected, cooperationForImmediateWarning law q rs = some selected ∧ r ∈ selected := by
  exact ⟨rs.filter WarningRecord.forAffectedPublic, by simp [cooperationForImmediateWarning, trigger],
    List.mem_filter.mpr ⟨member, by simp [WarningRecord.forAffectedPublic, env, useful, holding]⟩⟩

/-- Art. 8: an imminent threat alone cannot trigger the Union cooperation duty in the
    absence of a request from a public authority. Other emergency duties are unaffected. -/
theorem no_request_no_cooperation (law : EnvironmentalInformation.Transposition)
    (c : Capacity) (threats : List ThreatenedInterest) (rs : List WarningRecord) :
    cooperationForImmediateWarning law ⟨c, none, threats⟩ rs = none := by
  simp [cooperationForImmediateWarning, CooperationRequest.triggered]

/-! ## Art. 9(4): public participation -/

/-- Art. 9(4): a consultation on a plan or programme relating to the environment. -/
structure Consultation where
  /-- Day on which the time limit for comments starts. -/
  opens : Date
  /-- Last day for comments. -/
  closes : Date
  /-- Meetings or hearings: (day notice is given, day of the meeting). -/
  hearings : List (Date × Date) := []
  /-- Urgent case, or the public already had the opportunity to comment. -/
  shortened : Bool := false
  deriving Repr

/-- Art. 9(4): at least eight weeks for comments and four weeks' notice of each meeting or
    hearing, unless the time limits may be shortened. -/
def Consultation.compliant (c : Consultation) : Bool :=
  c.shortened ||
    (decide ((Period.weeks 8).lastDay c.opens ≤ c.closes.toDays) &&
      c.hearings.all (fun h => decide ((Period.weeks 4).lastDay h.1 ≤ h.2.toDays)))

/-- Art. 9(4): without shortening, a comment period below 56 days is never compliant. -/
theorem short_consultation_noncompliant (c : Consultation) (hs : c.shortened = false)
    (h : c.closes.toDays < c.opens.toDays + 56) : c.compliant = false := by
  have : ¬ (Period.weeks 8).lastDay c.opens ≤ c.closes.toDays := by
    simp only [Period.lastDay]; omega
  simp [Consultation.compliant, hs, this]

/-! ## Art. 10: internal review time limits -/

/-- Art. 10(1): the object of a request for internal review. -/
inductive ReviewTarget where
  /-- Art. 2(1)(g): an administrative act, with its adoption, notification and publication
      dates where they exist. -/
  | act (adopted : Date) (notified published : Option Date)
  /-- Art. 2(1)(h): an administrative omission, with the date when the act was required. -/
  | omission (required : Date)
  deriving DecidableEq, Repr

/-- Art. 10(1) second subparagraph: day number from which the eight weeks run: the latest of
    adoption, notification and publication, or the date when the act was required. -/
def ReviewTarget.trigger : ReviewTarget → Nat
  | .act a n p =>
    max a.toDays (max ((n.map Date.toDays).getD 0) ((p.map Date.toDays).getD 0))
  | .omission r => r.toDays

/-- Art. 10(1) second subparagraph: last day for the request (eight weeks, Reg 1182/71). -/
def requestDeadline (hol : List Date) (t : ReviewTarget) : Nat :=
  periodEnd hol (Date.ofDays t.trigger) (.weeks 8)

/-- Art. 10(2): last day for the written reply, 16 weeks after the expiry of the eight-week
    time limit. -/
def replyDeadline (hol : List Date) (t : ReviewTarget) : Nat :=
  periodEnd hol (Date.ofDays (requestDeadline hol t)) (.weeks 16)

/-- Art. 10(3) second subparagraph: "in any event" within 22 weeks of the expiry of the
    eight-week time limit. -/
def outerDeadline (hol : List Date) (t : ReviewTarget) : Nat :=
  periodEnd hol (Date.ofDays (requestDeadline hol t)) (.weeks 22)

/-- Art. 10(3): the institution is unable to reply in time despite due diligence and so
    informs the requester. -/
structure Delay where
  dueDiligence : Bool
  /-- Day on which the requester was informed of the reasons and of the intended date. -/
  informedOn : Date
  deriving DecidableEq, Repr

/-- Art. 10(3) first subparagraph: due diligence, and information given at the latest within
    the period of Art. 10(2). -/
def Delay.effective (hol : List Date) (t : ReviewTarget) (d : Delay) : Bool :=
  d.dueDiligence && decide (d.informedOn.toDays ≤ replyDeadline hol t)

/-- Arts. 10(2) and 10(3): last day on which the institution must act. -/
def actDeadline (hol : List Date) (t : ReviewTarget) : Option Delay → Nat
  | some d => if d.effective hol t then outerDeadline hol t else replyDeadline hol t
  | none => replyDeadline hol t

/-- Helper for Art. 10: a longer period in weeks from the same event never ends earlier
    (Reg 1182/71 Art. 3). -/
theorem periodEnd_weeks_mono (hol : List Date) (e : Date) {a b : Nat} (ha : 1 ≤ a)
    (h : a ≤ b) : periodEnd hol e (.weeks a) ≤ periodEnd hol e (.weeks b) := by
  have h1 : nextWorkingDay hol ((Period.weeks a).lastDay e) ≤
      nextWorkingDay hol ((Period.weeks b).lastDay e) :=
    nextWorkingDay_mono hol (by simp only [Period.lastDay]; omega)
  have ta : (Period.weeks a).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  have tb : (Period.weeks b).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  simp only [periodEnd, ta, tb, ite_true]
  omega

/-- Art. 10(2) and (3): the 16-week reply time limit ends no later than the 22-week one. -/
theorem replyDeadline_le_outer (hol : List Date) (t : ReviewTarget) :
    replyDeadline hol t ≤ outerDeadline hol t :=
  periodEnd_weeks_mono hol _ (by decide) (by decide)

/-- Art. 10(3) second subparagraph: whatever the delay, the institution must act within
    22 weeks of the expiry of the time limit for the request. -/
theorem actDeadline_le_22_weeks (hol : List Date) (t : ReviewTarget) (d : Option Delay) :
    actDeadline hol t d ≤ outerDeadline hol t := by
  cases d with
  | none => exact replyDeadline_le_outer hol t
  | some d =>
    simp only [actDeadline]
    split
    · exact Nat.le_refl _
    · exact replyDeadline_le_outer hol t

/-- Art. 10(2): the reply time limit ends at least 16 weeks (112 days) after the time limit
    for the request. -/
theorem request_before_reply (hol : List Date) (t : ReviewTarget) :
    requestDeadline hol t + 112 ≤ replyDeadline hol t := by
  have := lastDay_le_periodEnd hol (Date.ofDays (requestDeadline hol t)) (.weeks 16)
  simp only [Period.lastDay, Date.toDays_ofDays] at this
  simp only [replyDeadline]
  omega

/-! ## Art. 11: who may request an internal review -/

/-- Art. 11(1): a non-governmental organisation. -/
structure NGO where
  /-- (a) independent non-profit-making legal person under national law or practice. -/
  independentNonProfit : Bool
  /-- (b) primary stated objective of promoting environmental protection. -/
  environmentalObjective : Bool
  /-- (c) date of establishment. -/
  founded : Date
  /-- (c) actively pursuing the objective. -/
  activelyPursuing : Bool
  /-- (d) the subject matter of the request is covered by its objective and activities. -/
  subjectMatterCovered : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1)(c): existed for more than two years on the day of the request. -/
def NGO.existedMoreThanTwoYears (n : NGO) (on : Date) : Bool :=
  decide ((n.founded.addMonths 24).toDays < on.toDays)

/-- Art. 11(1)(a) to (d): the NGO is entitled to request an internal review. -/
def NGO.entitled (n : NGO) (on : Date) : Bool :=
  n.independentNonProfit && n.environmentalObjective && n.existedMoreThanTwoYears on &&
    n.activelyPursuing && n.subjectMatterCovered

/-- Art. 11(1)(c): an NGO that has existed for two years or less never has standing. -/
theorem young_ngo_no_standing (n : NGO) (on : Date)
    (h : on.toDays ≤ (n.founded.addMonths 24).toDays) : n.entitled on = false := by
  have : ¬ (n.founded.addMonths 24).toDays < on.toDays := by omega
  simp [NGO.entitled, NGO.existedMoreThanTwoYears, this]

/-- Helper for Art. 11(1a)(b): the number of supporters in a list of Member States. -/
def total : List Nat → Nat
  | [] => 0
  | a :: l => a + total l

/-- Art. 11(1a)(b): supporters per Member State (one entry per Member State): at least
    4 000 in all, and at least five Member States with at least 250 each. -/
def support (perState : List Nat) : Bool :=
  decide (4000 ≤ total perState) && decide (5 ≤ (perState.filter (250 ≤ ·)).length)

/-- Art. 11(1a)(b), stricter reading: the 4 000 counted only in Member States reaching 250. -/
def supportStrict (perState : List Nat) : Bool :=
  decide (4000 ≤ total (perState.filter (250 ≤ ·))) &&
    decide (5 ≤ (perState.filter (250 ≤ ·)).length)

/-- Helper for Art. 11(1a)(b): filtering never increases the total. -/
theorem total_filter_le (p : Nat → Bool) : ∀ l : List Nat, total (l.filter p) ≤ total l
  | [] => by simp [total]
  | a :: l => by
    have ih := total_filter_le p l
    by_cases h : p a = true
    · simp [h, total]; omega
    · simp [h, total]; omega

/-- Art. 11(1a)(b): the stricter reading implies the reading used. -/
theorem supportStrict_support (l : List Nat) (h : supportStrict l = true) : support l = true := by
  have := total_filter_le (250 ≤ ·) l
  simp only [supportStrict, support, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨Nat.le_trans h.1 this, h.2⟩

/-- Art. 11(1a) first subparagraph: the two routes for other members of the public. -/
inductive PublicRoute where
  /-- (a) impairment of their rights, directly affected compared with the public at large. -/
  | impairment (rightsImpaired directlyAffected : Bool)
  /-- (b) sufficient public interest and support across Member States. -/
  | publicInterest (sufficientInterest : Bool) (supportersPerState : List Nat)
  deriving DecidableEq, Repr

/-- Art. 11(1a)(a) and (b): the route's conditions are met. -/
def PublicRoute.met : PublicRoute → Bool
  | .impairment r d => r && d
  | .publicInterest s l => s && support l

/-- Art. 11(1a) second subparagraph: representation of the members of the public. -/
inductive Representative where
  /-- An NGO meeting the criteria of Art. 11(1). -/
  | ngo (n : NGO)
  /-- A lawyer, with whether authorised to practise before a court of a Member State. -/
  | lawyer (authorised : Bool)
  | none
  deriving DecidableEq, Repr

/-- Art. 11(1a) second subparagraph: the representation is valid. -/
def Representative.valid (on : Date) : Representative → Bool
  | .ngo n => n.entitled on
  | .lawyer a => a
  | .none => false

/-- Arts. 10(1) and 11: the person making a request for internal review. -/
inductive Requester where
  | ngo (n : NGO)
  | publicMembers (route : PublicRoute) (rep : Representative)
  deriving DecidableEq, Repr

/-- Regulation 2021/1767 Art. 2 second paragraph: Art. 11(1a) applies from 29 April 2023. -/
def art11_1aFrom : Date := ⟨2023, 4, 29⟩

/-- Arts. 11(1) and 11(1a): the requester is entitled on the day of the request. -/
def Requester.entitled (on : Date) : Requester → Bool
  | .ngo n => n.entitled on
  | .publicMembers r rep => decide (art11_1aFrom.toDays ≤ on.toDays) && r.met && rep.valid on

/-- Art. 11(1a): members of the public are never entitled without valid representation. -/
theorem publicMembers_need_representation (on : Date) (r : PublicRoute) :
    (Requester.publicMembers r .none).entitled on = false := by
  simp [Requester.entitled, Representative.valid]

/-! ## Art. 10: the request -/

/-- Art. 10(1): a request for internal review. -/
structure ReviewRequest where
  requester : Requester
  measure : Measure
  target : ReviewTarget
  /-- Day on which the request is made. -/
  made : Date
  inWriting : Bool := true
  statesGrounds : Bool := true
  /-- Art. 10(2): manifestly unfounded or clearly unsubstantiated. -/
  manifestlyUnfounded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1) and 11: the request is validly made: entitled requester, administrative act or
    omission, in writing, stating the grounds, within eight weeks. -/
def ReviewRequest.admissible (hol : List Date) (r : ReviewRequest) : Bool :=
  r.requester.entitled r.made && r.measure.reviewable && r.inWriting && r.statesGrounds &&
    decide (r.made.toDays ≤ requestDeadline hol r.target)

/-- Art. 10(2) first sentence: the institution must consider the request. -/
def ReviewRequest.mustConsider (hol : List Date) (r : ReviewRequest) : Bool :=
  r.admissible hol && !r.manifestlyUnfounded

/-- Art. 10(1): a request made after the eight weeks is never admissible. -/
theorem late_request_inadmissible (hol : List Date) (r : ReviewRequest)
    (h : requestDeadline hol r.target < r.made.toDays) : r.admissible hol = false := by
  have : ¬ r.made.toDays ≤ requestDeadline hol r.target := by omega
  simp [ReviewRequest.admissible, this]

/-! ## Art. 12: proceedings before the Court of Justice -/

/-- Art. 12(2): the institution failed to act within the time limit of Art. 10(2) or (3)
    (`repliedOn` is the day of the written reply, if any). -/
def failedToAct (hol : List Date) (t : ReviewTarget) (d : Option Delay)
    (repliedOn : Option Date) : Bool :=
  match repliedOn with
  | none => true
  | some day => decide (actDeadline hol t d < day.toDays)

/-- Art. 12(1) and (2): the requester may institute proceedings before the Court of Justice
    under the Regulation. Art. 12(1): the NGO that made the request; Art. 12(2): the NGO or the
    other members of the public, where the institution failed to act. -/
def mayBringProceedings (hol : List Date) (r : ReviewRequest) (d : Option Delay)
    (repliedOn : Option Date) : Bool :=
  r.admissible hol &&
    match r.requester with
    | .ngo _ => true
    | .publicMembers _ _ => failedToAct hol r.target d repliedOn

/-- Art. 12(2): members of the public who receive a timely reply have no action under the
    Regulation (counterexample to "every requester may sue on the reply"). -/
theorem publicMembers_timely_reply (hol : List Date) (r : ReviewRequest) (route : PublicRoute)
    (rep : Representative) (hr : r.requester = .publicMembers route rep) (d : Option Delay)
    (day : Date) (h : day.toDays ≤ actDeadline hol r.target d) :
    mayBringProceedings hol r d (some day) = false := by
  have : ¬ actDeadline hol r.target d < day.toDays := by omega
  simp [mayBringProceedings, hr, failedToAct, this]

/-! ## Arts. 13 and 14: dates -/

/-- Art. 14 first paragraph: publication in OJ L 264 of 25 September 2006, entry into force
    on the third day following. -/
def entryIntoForceDate : Date := entryIntoForce ⟨2006, 9, 25⟩ (some (.nthDayFollowing 3))

/-- Arts. 13 and 14 second paragraph: application from 28 June 2007. -/
def applicationDate : Date := ⟨2007, 6, 28⟩

/-- Art. 2 first paragraph of Regulation 2021/1767 (OJ L 356, 8.10.2021): entry into force on
    the twentieth day following publication. -/
def amendmentEntryIntoForce : Date := entryIntoForce ⟨2021, 10, 8⟩ (some .twentiethDay)

/-- Art. 14: the Regulation entered into force on 28 September 2006. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2006, 9, 28⟩ := by decide

/-- Regulation 2021/1767 Art. 2: in force on 28 October 2021. -/
theorem amendmentEntryIntoForce_eq : amendmentEntryIntoForce = ⟨2021, 10, 28⟩ := by decide

/-! ## Objective, dissemination, quality, participation, publication (Arts. 1, 4, 5, 9, 11a) -/

/-- Art. 1(1)(a) to (d): the four means by which the Regulation applies the Aarhus Convention to
    Union institutions and bodies. -/
inductive Objective where
  | accessToInformation | activeDissemination | participationInPlans | accessToJustice
  deriving DecidableEq, Repr

/-- Art. 4(1): information collected before entry into force need not be put online unless
    already electronic; its location is indicated as far as possible. -/
def mustBeOnline (collectedBeforeEntry alreadyElectronic : Bool) : Bool :=
  !collectedBeforeEntry || alreadyElectronic

/-- Art. 4(2)(a) to (g): the categories the databases or registers include, besides the
    documents of Arts. 12(2), (3) and 13 of Regulation 1049/2001. -/
inductive DisseminatedItem where
  | treatiesAndLegislation | progressReports | infringementSteps | stateOfEnvironment
  | monitoringData | authorisationsAndAgreements | impactStudiesAndRiskAssessments
  deriving DecidableEq, Repr

/-- Art. 4(2)(c): infringement proceedings are disseminated from the reasoned opinion stage
    (Art. 258 TFEU). -/
def infringementFromStage : String := "reasoned opinion"

/-- Art. 4(3): dissemination may be by links to internet sites. -/
def linksSuffice : Bool := true

/-- Art. 5(1): information compiled is, insofar as possible, up-to-date, accurate and comparable;
    Art. 5(2): on request, the applicant is told where the measurement procedures are found. -/
def qualityOk (upToDate accurate comparable : Bool) : Bool := upToDate && accurate && comparable

/-- Art. 9(1) to (3): early and effective participation when all options are open, the affected
    public identified and informed of the draft, the relevant environmental information and the
    practical arrangements (where to obtain information, where to comment, time-frames). -/
structure ParticipationNotice where
  draftProposal : Bool
  environmentalInformation : Bool
  informationEntity : Bool
  commentsEntity : Bool
  timeFrames : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): the notice is complete (points (a) and (b) only "where available"). -/
def ParticipationNotice.complete (n : ParticipationNotice) (draftAvailable infoAvailable : Bool) :
    Bool :=
  (!draftAvailable || n.draftProposal) && (!infoAvailable || n.environmentalInformation) &&
    n.informationEntity && n.commentsEntity && n.timeFrames

/-- Art. 9(5): the decision takes due account of the participation, and the public is told of
    the text, the reasons and the participation. -/
def decisionInformed (dueAccount textPublished reasonsGiven : Bool) : Bool :=
  dueAccount && textPublished && reasonsGiven

/-- Art. 11a(1): requests for internal review are published as soon as possible after receipt,
    final decisions as soon as possible after adoption; Art. 11a(2): an institution may require
    requests to be filed through its online system. -/
def requestFormatOk (onlineRequired viaOnlineSystem : Bool) : Bool :=
  !onlineRequired || viaOnlineSystem

end EuLaw.Institutions.Aarhus
