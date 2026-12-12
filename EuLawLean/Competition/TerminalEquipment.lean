import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.TechnicalRegulations

/-!
# Commission Directive 2008/63/EC on competition in telecommunications terminal equipment

English consolidated text on CELLAR, 26 March 2026, 02008L0063-20260326:
<https://eur-lex.europa.eu/eli/dir/2008/63/2026-03-26/eng>. The codification was published
on 21 June 2008. CELLAR records a Czech-language corrigendum, 32008L0063R(01).
Directive (EU) 2026/500 removed Art. 7 and Annex I from 26 March 2026.
The old annual report is distinct from the surviving Art. 2 and Art. 5 communications.
The amendment leaves States free to repeal national reporting rules (recital 6).
<https://eur-lex.europa.eu/eli/dir/2026/500/oj/eng>.

Art. 3 still cites Directive 1999/5/EC. Its repeal from 13 June 2016 and the construction of
references are governed by Directive 2014/53/EU, Art. 50 and Annex VIII. The successor covers
radio equipment. Its recital 4 explains the role of the low-voltage and electromagnetic
compatibility directives for fixed-line terminals. The model accepts conformity with the
applicable rules as a finding for this product and date; it does not apply radio requirements to
every wired terminal. See also Art. 48 on products already placed on the market.
<https://eur-lex.europa.eu/eli/dir/2014/53/oj/eng>.

Directive (EU) 2015/1535, Art. 10 and Annex IV, replaces the notification procedure of Directive
98/34/EC cited by Arts. 3 and 5. For a satellite fallback rule in the absence of common technical
rules or harmonised regulatory conditions, we reuse the TRIS notification test. The French
text of Art. 3(a) clarifies the conjunction between those two conditions. The scope of
equipment rules is distinct from that of rules on telecommunications services. Where Art. 5
requires draft-stage communication, the input includes a reference to the standard when that
is the communication required under the successor's Art. 5(1).
<https://eur-lex.europa.eu/eli/dir/2015/1535/oj/eng>.

The operative tests below assume the EU directive applies to the Member State and date.
Separate application under the EEA Agreement is outside this module. They do not decide independent Treaty or
product-law restrictions, the factual existence of a technical defect, or national enforcement.
The Article 4 publisher differs between official language versions; see `PublisherReading`.
-/

namespace EuLaw.Competition.TerminalEquipment

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.InternalMarket.TechnicalRegulations (Measure)

/-- Art. 9: twentieth day after OJ publication on 21 June 2008. -/
def inForce : Date := entryIntoForce ⟨2008, 6, 21⟩ (some .twentiethDay)

/-- Art. 7 and Annex I of the original text were deleted by Arts. 1 and 2 of Directive
    (EU) 2026/500, published on 6 March 2026. -/
def reportRepeal : Date := entryIntoForce ⟨2026, 3, 6⟩ (some .twentiethDay)

/-- Arts. 9 and 10: applies to a Member State from entry into force. Membership on the
    date in question is an input. -/
def appliesTo (day : Date) (memberStateOnDay : Bool) : Bool :=
  memberStateOnDay && decide (inForce ≤ day)

/-- Former Art. 7: whether this Directive still required the Member State's report to the
    Commission at the end of the given year (covering Arts. 2, 3, 4 and 6). -/
def yearEndReportDue (year : Nat) (memberStateAtYearEnd : Bool) : Bool :=
  let yearEnd : Date := ⟨year, 12, 31⟩
  appliesTo yearEnd memberStateAtYearEnd && decide (yearEnd < reportRepeal)

/-- Art. 1(1)(a): medium of the direct or indirect link to a public network interface. -/
inductive Medium where | wire | opticalFibre | electromagnetic
  deriving DecidableEq, Repr

/-- Art. 1(1)(a): an indirect connection passes through intervening equipment.
    A private network with no link to the public network is represented by `none`. -/
inductive PublicLink where | direct (via : Medium) | indirect (via : Medium)
  deriving DecidableEq, Repr

/-- Art. 1(2): capability for satellite or other space-based radiocommunication. -/
inductive SatelliteCapability where | transmitOnly | transmitReceive | receiveOnly
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): public-network function and independent satellite qualification. -/
structure Equipment where
  publicLink : Option PublicLink := none
  sendsProcessesOrReceivesInformation : Bool := false
  satellite : Option SatelliteCapability := none
  deriving DecidableEq, Repr

/-- Art. 1(1): either limb suffices; an earth station need not be connected to the public
    network to fall within the Directive. -/
def Equipment.isTerminal (e : Equipment) : Bool :=
  e.satellite.isSome || (e.publicLink.isSome && e.sendsProcessesOrReceivesInformation)

/-- Arts. 1(3), 2 and 3: activities on the terminal-equipment market. -/
inductive Activity where | importation | marketing | connection | commissioning | maintenance
  deriving DecidableEq, Repr

/-- Art. 1(4): three cumulative conditions for selection in a particular geographical area. -/
structure SelectionCriteria where
  objective : Bool
  proportionate : Bool
  nonDiscriminatory : Bool
  deriving DecidableEq, Repr

/-- Art. 1(4)(a) to (c): all three criteria must be met. -/
def SelectionCriteria.justified (c : SelectionCriteria) : Bool :=
  c.objective && c.proportionate && c.nonDiscriminatory

/-- Art. 1(4)(a) and (b): the number of firms capped or designated under the given criteria.
    In the designation case these are competing undertakings. -/
structure Selection where
  number : Nat
  criteria : SelectionCriteria
  deriving DecidableEq, Repr

/-- Art. 1(4)(a) and (b), Art. 2(a) and (b): selection of two or more undertakings
    without all the safeguards. -/
def Selection.restrictive (s : Selection) : Bool :=
  decide (2 ≤ s.number) && !s.criteria.justified

/-- Arts. 1(3), 1(4) and 2: rights for a public or private body, in respect of one
    of the five activities in a given area. Count the bodies legally authorised in that market,
    rather than the number of suppliers on a procurement contract. For special rights, `limitedByInstrument` means
    a grant to a limited number by legislative, regulatory or administrative instrument.
    An advantage is present only for a legal or regulatory advantage substantially affecting
    another firm's ability to operate in the area under substantially equivalent conditions.
    The mechanisms can coexist and each is assessed under its own criteria. -/
structure Grant where
  byMemberState : Bool
  exclusive : Bool := false
  limitedByInstrument : Bool := false
  cap : Option Selection := none
  designation : Option Selection := none
  substantialAdvantage : Option SelectionCriteria := none
  deriving DecidableEq, Repr

/-- Art. 1(4)(c): a discriminatory, non-objective or disproportionate material advantage
    counts as a special right even if no cap or designation is involved. -/
def Grant.specialRight (g : Grant) : Bool :=
  g.byMemberState && g.limitedByInstrument &&
    (g.cap.any Selection.restrictive || g.designation.any Selection.restrictive ||
      g.substantialAdvantage.any fun c => !c.justified)

/-- Art. 2: a State grant that reserves the activity to one body is exclusive. A binding
    cap of one with a grantee therefore suffices, whatever selection criteria were used.
    Merely having one market participant or naming one beneficiary does not establish a
    legal reservation. -/
def Grant.exclusiveRight (g : Grant) : Bool :=
  g.byMemberState &&
    (g.exclusive || (g.limitedByInstrument && g.cap.any (fun selection => selection.number == 1)))

/-- Art. 1(3): both public and private grantees of special or exclusive rights over a
    terminal activity are undertakings within this Directive's definition. -/
def granteeIsUndertaking (e : Equipment) (g : Grant) : Bool :=
  e.isTerminal && (g.exclusiveRight || g.specialRight)

/-- Art. 2: withdraw every State-granted exclusive right; among special rights only the cap
    and designation limbs trigger this particular obligation. -/
def mustWithdraw (e : Equipment) (g : Grant) : Bool :=
  e.isTerminal && (g.exclusiveRight || (g.byMemberState && g.limitedByInstrument &&
    (g.cap.any Selection.restrictive || g.designation.any Selection.restrictive)))

/-- Art. 2: a withdrawal measure already taken or draft legislation introduced to effect
    withdrawal is to be reported to the Commission. Notice of a bill does not itself withdraw
    a right. These factual alternatives concern the same measure. -/
structure WithdrawalResponse where
  rightWithdrawn : Bool
  measureTakenOrBillIntroduced : Bool
  commissionInformedOfMeasureOrBill : Bool
  deriving Repr

/-- Art. 2: effectiveness of withdrawal and communication are separate requirements. -/
def WithdrawalResponse.complies (r : WithdrawalResponse) (e : Equipment) (g : Grant) : Bool :=
  (!mustWithdraw e g || r.rightWithdrawn) &&
    (!(mustWithdraw e g && r.measureTakenOrBillIntroduced) || r.commissionInformedOfMeasureOrBill)

/-- Art. 2: the Art. 1(4)(c) advantage alone does not trigger mandatory withdrawal. -/
theorem advantage_alone_no_withdrawal (e : Equipment) (g : Grant)
    (hx : g.exclusive = false) (hc : g.cap = none) (hd : g.designation = none) :
    mustWithdraw e g = false := by simp [mustWithdraw, Grant.exclusiveRight, hx, hc, hd]

/-- Art. 3(a) and (b): `some` records the result under the relevant common technical
    regulations; only in their absence do the applicable essential requirements determine
    whether the equipment fails the technical condition. -/
structure Conformity where
  commonRegulationsMet : Option Bool := none
  essentialRequirementsMet : Bool
  deriving Repr

/-- Art. 3(a) and (b): applicable technical condition for refusal. -/
def Conformity.meetsRules (c : Conformity) : Bool :=
  c.commonRegulationsMet.getD c.essentialRequirementsMet

/-- Art. 3(c): qualifications needed for this activity, with objective, non-discriminatory
    and publicly available criteria. -/
structure Qualification where
  technicallyNeeded : Bool
  objective : Bool
  nonDiscriminatory : Bool
  publiclyAvailable : Bool
  deriving Repr

/-- Art. 3: economic operators have the right to all five activities. When the equipment
    falls in scope, report the State's separate options under (a)/(b) and (c). Refusal for
    technical non-conformity is limited to the public connection, and for satellite earth
    stations also to bringing into service. A qualification condition concerns the operator. -/
structure Access where
  mayRefuseForNonConformity : Bool
  mayRequireQualification : Bool
  deriving DecidableEq, Repr

/-- Art. 3: `none` means the equipment is outside this Directive. A false option gives
    no restriction on that ground under this article. -/
def marketAccess (e : Equipment) (a : Activity) (c : Conformity) (q : Qualification) : Option Access :=
  if !e.isTerminal then none else
    some {
      mayRefuseForNonConformity := !c.meetsRules &&
        (a == .connection || (a == .commissioning && e.satellite.isSome))
      mayRequireQualification := (a == .connection || a == .commissioning || a == .maintenance) &&
        q.technicallyNeeded && q.objective && q.nonDiscriminatory && q.publiclyAvailable }

/-- Art. 3: marketing cannot be made subject to either of these two sectoral exceptions. -/
theorem marketing_freedom (e : Equipment) (he : e.isTerminal = true) (c : Conformity) (q : Qualification) :
    marketAccess e .marketing c q = some ⟨false, false⟩ := by simp [marketAccess, he]

/-- Art. 3(b): for ordinary non-satellite terminals the technical ground does not allow
    refusal of commissioning, even when conformity has failed. -/
theorem ordinary_commissioning_no_technical_refusal (e : Equipment) (c : Conformity)
    (q : Qualification) (he : e.isTerminal = true) (hs : e.satellite = none) :
    (marketAccess e .commissioning c q).map Access.mayRefuseForNonConformity = some false := by
  simp [marketAccess, he, hs]

/-- Art. 3(a): for a national satellite rule in the absence of common technical rules or
    harmonised regulatory conditions, proportionality to the applicable essential requirements
    is mandatory. TRIS notification is additionally required when the rule is notifiable.
    Evaluate a proposed fallback rule separately from the product conformity finding. -/
def satelliteFallbackComplies (rule : Measure) (proportionateToEssentials draftNotified : Bool) : Bool :=
  proportionateToEssentials && (!rule.mustNotify || draftNotified)

/-- Art. 4: the English OJ says network users publish the characteristics, whereas the
    French and German OJ attribute publication to public network operators. Both readings
    give users access. The default follows the French and German identification of the
    publisher. <https://eur-lex.europa.eu/eli/dir/2008/63/oj/fra>
    <https://eur-lex.europa.eu/eli/dir/2008/63/oj/deu>. -/
inductive PublisherReading where | publicNetworkOperator | publicNetworkUser
  deriving DecidableEq, Repr

/-- Art. 4: assess a new public interface point. Flags refer specifically to publication of
    its physical characteristics. A publisher can be both an operator and a network user. -/
structure InterfacePoint where
  newPublicPoint : Bool
  accessibleToUsers : Bool
  publishedByOperator : Bool
  publishedByUser : Bool
  deriving Repr

/-- Art. 4: new public network interface points must be accessible and their characteristics
    published by the relevant actor under the selected language reading. -/
def InterfacePoint.complies (p : InterfacePoint) (reading := PublisherReading.publicNetworkOperator) : Bool :=
  !p.newPublicPoint || (p.accessibleToUsers && match reading with
    | .publicNetworkOperator => p.publishedByOperator
    | .publicNetworkUser => p.publishedByUser)

/-- Art. 4: when the same physical particulars have the same publication status under both
    descriptions of the publisher, the two readings give the same result. -/
theorem publisher_readings_agree (p : InterfacePoint) (hp : p.publishedByOperator = p.publishedByUser) :
    p.complies .publicNetworkOperator = p.complies .publicNetworkUser := by
  simp [InterfacePoint.complies, hp]

/-- Art. 5: formalisation and publication of each terminal specification, as well as proper
    draft-stage communication to the Commission under the notification procedure. -/
structure Specification where
  formalised : Bool
  published : Bool
  communicatedAtDraftStage : Bool
  deriving Repr

/-- Art. 5: publication of the final measure cannot substitute for draft notification. -/
def Specification.complies (s : Specification) : Bool :=
  s.formalised && s.published && s.communicatedAtDraftStage

/-- Art. 6: the monitor must be independent of public and private undertakings offering
    telecom goods or services. For a single authority that both performs the commercial
    operations and supervises the specifications, separate directorates do not suffice
    (C-92/91 Taillandier, operative part, on predecessor Art. 6).
    <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:61991CJ0092>. -/
inductive Monitoring where
  | unassigned
  | sameCommercialAuthority
  | otherBody (independentOfPublicAndPrivateSuppliers : Bool)
  deriving DecidableEq, Repr

/-- Art. 6: an independent body must actually be entrusted with monitoring application
    of the specifications. -/
def Monitoring.complies : Monitoring → Bool
  | .otherBody independent => independent
  | _ => false

/-- Art. 8 and Annex II, Part B: the codification preserves the predecessor instruments'
    time limits. The table gives no transposition date for 88/301/EEC and lists 8 August
    1995 for its amendment 94/46/EC. -/
inductive Predecessor where | directive88_301 | directive94_46
  deriving DecidableEq, Repr

/-- Art. 8 and Annex II, Part B: the date preserved by the table, if specified. -/
def preservedDeadline : Predecessor → Option Date
  | .directive88_301 => none
  | .directive94_46 => some ⟨1995, 8, 8⟩

/-- Art. 8 and Annex III: old references listed in the correlation table. Each constructor
    identifies a row on the 88/301/EEC side; an old provision can lack a successor. -/
inductive OldReference where
  | definitionsIntro | terminalConnection | satelliteInTerminalDefinition | undertaking
  | specialRightsIntro | cap | designation | advantage | satelliteDefinition
  | withdrawal | marketFreedom | exceptionsIntro | satelliteException | otherException | qualifications
  | interfacePara1 | interfacePara2 | specificationPara1 | specificationFormalisation
  | specificationNotice | monitor | article8 | yearEndReport | article10 | addressees
  | annexI | annexII
  deriving DecidableEq, Repr

/-- Art. 8 and Annex III: a reference in the codification or its absence. -/
inductive Correlation where
  | beforeCodification
  | noCurrentCounterpart
  | article (number : Nat) (part : String := "")
  | annex (number : Nat)
  deriving DecidableEq, Repr

/-- Art. 8, Annex III and Directive (EU) 2026/500 Art. 1: the repealed 88/301/EEC
    as amended is read through the correlation table. The two entries mapping to the old
    reporting duty cease to identify an operative provision after its deletion. -/
def readOldReference (day : Date) (r : OldReference) : Correlation :=
  if day < inForce then .beforeCodification else
    match r with
    | .definitionsIntro => .article 1 "intro"
    | .terminalConnection => .article 1 "(1)(a)"
    | .satelliteInTerminalDefinition => .article 1 "(1)(b)"
    | .undertaking => .article 1 "(3)"
    | .specialRightsIntro => .article 1 "(4) intro"
    | .cap => .article 1 "(4)(a)"
    | .designation => .article 1 "(4)(b)"
    | .advantage => .article 1 "(4)(c)"
    | .satelliteDefinition => .article 1 "(2)"
    | .withdrawal => .article 2
    | .marketFreedom => .article 3 "first paragraph"
    | .exceptionsIntro => .article 3 "second paragraph intro"
    | .satelliteException => .article 3 "(a)"
    | .otherException => .article 3 "(b)"
    | .qualifications => .article 3 "(c)"
    | .interfacePara1 => .article 4
    | .specificationFormalisation => .article 5 "first paragraph"
    | .specificationNotice => .article 5 "second paragraph"
    | .monitor => .article 6
    | .yearEndReport => if day < reportRepeal then .article 7 else .noCurrentCounterpart
    | .annexII => if day < reportRepeal then .annex 1 else .noCurrentCounterpart
    | .addressees => .article 10
    | .interfacePara2 | .specificationPara1 | .article8 | .article10 | .annexI =>
        .noCurrentCounterpart

/-- Art. 8 and Directive (EU) 2026/500: an old cross-reference cannot revive the annual
    report after its repeal. -/
theorem report_reference_after_repeal (day : Date) (hstart : ¬ day < inForce)
    (hrepeal : ¬ day < reportRepeal) :
    readOldReference day .yearEndReport = .noCurrentCounterpart ∧
    readOldReference day .annexII = .noCurrentCounterpart := by
  simp [readOldReference, hstart, hrepeal]

end EuLaw.Competition.TerminalEquipment
