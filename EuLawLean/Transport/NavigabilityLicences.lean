import EuLawLean.Transport.InlandWaterwayVessels
import EuLawLean.Institutions.Languages

/-!
# Reciprocal recognition of inland-waterway navigability licences

[Directive 2009/100/EC](https://eur-lex.europa.eu/eli/dir/2009/100/oj/eng),
OJ L 259, 2.10.2009, p. 8. The [consolidation of 6 October 2016](https://eur-lex.europa.eu/eli/dir/2009/100/2016-10-06/eng)
includes Art. 36 of [Directive (EU) 2016/1629](https://eur-lex.europa.eu/eli/dir/2016/1629/oj/eng):
both dimensional conditions must hold, and the dangerous-goods references are now to ADN.
Art. 37 of the amending directive provides for national measures applicable from 7 October
2018. The [2019 corrigendum](https://eur-lex.europa.eu/eli/dir/2016/1629/corrigendum/2019-07-05/oj/eng)
concerns its Art. 28, not Art. 36. We assess present-day EU waterways with the existing
MemberState and craft types. Historical decisions under the original reference to Art. 21
of Directive 2006/87/EC and arrangements outside the current EU are outside the evaluator.

National technical findings, actual inspections, national exemptions, valid documentary
evidence and the content of national remedies are inputs. Recognising a licence and admitting
a voyage are separate decisions. The rules do not calculate technical compliance with the
Rhine or ADN instruments or the geography in [Decision 77/527/EEC](https://eur-lex.europa.eu/eli/dec/1977/527/2007-01-01/eng).
-/

namespace EuLaw.Transport.NavigabilityLicences

open EuLaw.Time
open EuLaw.Institutions (MemberState allStates)
open EuLaw.Institutions.Languages (Lang officialOn)
open EuLaw.Transport.InlandWaterwayVessels (Craft dir2009_100Scope)

/-- Art. 6: twentieth day after OJ publication on 2 October 2009. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2009, 10, 2⟩ (some .twentiethDay)

/-- Art. 1 as amended and Art. 2(1): operation and national option. A State can exempt only
    a vessel confined to its own inland waterways. Dimensions come from the craft record;
    the cargo threshold is dead weight, not actual cargo on the assessment day. -/
structure Operation where
  craft : Craft
  inlandGoodsService : Bool
  deadweightKg : Nat
  confinedTo : Option MemberState := none
  deriving Repr

/-- Art. 1 and Art. 2(1): both size limits, the minimum dead weight and inland goods service
    are cumulative. The national exemption is a decision by the State considering the case. -/
def Operation.covered (o : Operation) (state : MemberState) (exemptsDomestic : Bool) : Bool :=
  dir2009_100Scope o.craft o.inlandGoodsService o.deadweightKg &&
    !(exemptsDomestic && o.confinedTo == some state)

/-- Art. 2(1): authority must establish any procedures necessary for issuing licences. -/
def nationalProceduresMeetDuty (furtherProceduresNeeded proceduresLaidDown : Bool) : Bool :=
  !furtherProceduresNeeded || proceduresLaidDown

/-- Art. 2(2): Member States having the relevant links. Registration, home port and domicile
    are EU links; none means no such Member State. Operator nationality concerns a different
    person from the owner when a vessel is operated on another owner's account. -/
structure Links where
  registration : Option MemberState
  homePort : Option MemberState
  ownerDomicile : Option MemberState
  operatorNationalities : List MemberState
  deriving Repr

/-- Art. 2(2): registration and home port are alternatives. Domicile is available only in
    the absence of both. An explicit request by a State of the operator's nationality can
    empower a different State, whether or not a primary link otherwise exists. -/
def Links.competent (l : Links) (issuer : MemberState) (requestedBy : Option MemberState) : Bool :=
  l.registration == some issuer || l.homePort == some issuer ||
    (l.registration.isNone && l.homePort.isNone && l.ownerDomicile == some issuer) ||
    requestedBy.any (fun requester => requester != issuer && l.operatorNationalities.contains requester)

/-- Art. 2(2): approved bodies act under delegated national powers. -/
inductive Signatory where
  | nationalAuthority | otherBody (approved delegated : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(2): approval and delegation are each necessary for a non-authority. -/
def Signatory.authorised : Signatory → Bool
  | .nationalAuthority => true
  | .otherBody approved delegated => approved && delegated

/-- Art. 2(3), Annex I: the entire numbered contents of a licence. -/
inductive Field where
  | issuer | title | documentNumber | issuingState | ownerNameAndDomicile | vesselName
  | registrationPlaceAndNumber | homePort | constructionType | utilisation | lengthM | breadthM
  | depthAtMaximumDraughtM | deadweightTonnesOrDisplacementM3 | draughtMark | authorisedPassengers
  | enginePowerHPOrKW | minimumFreeboardCm | suitabilityDeclaration | conditions | restrictions
  | expiryDate | issueDate | stampAndSignature
  deriving DecidableEq, Repr

/-- Art. 2(3), Annex I: heading number and subheading (0 = no letter, 1 = a, etc.). -/
def Field.number : Field → Nat × Nat
  | .issuer => (1, 0) | .title => (2, 1) | .documentNumber => (2, 2) | .issuingState => (3, 0)
  | .ownerNameAndDomicile => (4, 0) | .vesselName => (5, 0) | .registrationPlaceAndNumber => (6, 0)
  | .homePort => (7, 0) | .constructionType => (8, 0) | .utilisation => (9, 0)
  | .lengthM => (10, 1) | .breadthM => (10, 2) | .depthAtMaximumDraughtM => (10, 3)
  | .deadweightTonnesOrDisplacementM3 => (11, 0) | .draughtMark => (12, 0)
  | .authorisedPassengers => (13, 0) | .enginePowerHPOrKW => (14, 0) | .minimumFreeboardCm => (15, 0)
  | .suitabilityDeclaration => (16, 1) | .conditions => (16, 2) | .restrictions => (16, 3)
  | .expiryDate => (17, 1) | .issueDate => (17, 2) | .stampAndSignature => (18, 0)

/-- Art. 2(3), Annex I: fields required on every licence. -/
def compulsory : List Field :=
  [.issuer, .title, .issuingState, .ownerNameAndDomicile, .vesselName, .lengthM, .breadthM,
   .depthAtMaximumDraughtM, .minimumFreeboardCm, .suitabilityDeclaration, .expiryDate,
   .issueDate, .stampAndSignature]

/-- Art. 2(3), Annex I: fields marked (x), as applicable to the individual vessel. Annex I
    lists the document number, construction type and utilisation as optional items. -/
def conditional : List Field :=
  [.registrationPlaceAndNumber, .homePort, .deadweightTonnesOrDisplacementM3, .draughtMark,
   .authorisedPassengers, .enginePowerHPOrKW, .conditions, .restrictions]

/-- Art. 2(3), Annex I: the assessed value and actual heading on one entry. A correct value
    includes all components and the units specified by the field. -/
structure Entry where
  field : Field
  printedNumber : Nat × Nat
  correctValue : Bool
  deriving Repr

/-- Art. 2(3), Annex I: a licence is in an official EU language. Conditional items depend on
    facts, optional items can be absent, and all Annex I items actually supplied must use
    their prescribed numbering. Additional information is outside the numbered checklist. -/
def formValid (issued : Date) (language : Option Lang) (entries : List Entry)
    (applicable : Field → Bool) : Bool :=
  decide issued.Valid && language.any (fun l => decide (officialOn l issued)) &&
    entries.all (fun e => e.printedNumber == e.field.number && e.correctValue) &&
    (compulsory ++ conditional.filter applicable).all (fun f => entries.any (fun e => e.field == f))

/-- Art. 2(2)-(3): issuing State, power of the signatory and actual Annex I requirements.
    Registration or home port necessarily makes the respective field applicable. -/
def issueCompliant (links : Links) (issuer : MemberState) (request : Option MemberState)
    (signer : Signatory) (issued : Date) (language : Option Lang) (entries : List Entry)
    (otherApplicable : Field → Bool) : Bool :=
  links.competent issuer request && signer.authorised && formValid issued language entries
    (fun f => (f == .registrationPlaceAndNumber && links.registration.isSome) ||
      (f == .homePort && links.homePort.isSome) || otherApplicable f)

/-- Art. 3(2)-(5): a Rhine certificate is evidence throughout its actual validity, with
    no independent five-year age ceiling. National certificate/authorisation requirements
    below concern documents for this vessel, presented and accepted as genuine. -/
structure DocumentPeriod where
  fromDate : Date
  validThrough : Date
  deriving Repr

/-- Art. 3(2),(4),(5): the evidence covers the day of passage, inclusive of its last
    valid day, even where an authority issued it more than five years previously. -/
def DocumentPeriod.covers (p : DocumentPeriod) (day : Date) : Bool :=
  decide (p.fromDate.Valid ∧ p.validThrough.Valid ∧ day.Valid ∧ p.fromDate ≤ day ∧ day ≤ p.validThrough)

/-- Art. 3(1)-(2), Art. 4(1): the individual navigability licence as in effect at the date
    of travel. `validThrough` is the original last valid civil day. Each lawfully granted
    extension records its date and new last valid day. Withdrawal is by its issuing State. -/
structure Licence where
  issuer : MemberState
  issued : Date
  validThrough : Date
  extensions : List DocumentPeriod := []
  withdrawnFrom : Option Date := none
  issuedInAccordanceWithArticle2 : Bool
  deriving Repr

/-- Art. 2(2)-(3), Art. 3(1)-(2): create a new licence from checked issuing powers and
    the annex entries for this vessel, authority and dates. The original issue and expiry
    dates are inclusive. A later extension or withdrawal is a separate national decision. -/
def issueLicence (links : Links) (issuer : MemberState) (request : Option MemberState)
    (signer : Signatory) (issued validThrough : Date) (language : Option Lang) (entries : List Entry)
    (otherApplicable : Field → Bool) : Option Licence := do
  guard (validThrough.Valid && issued ≤ validThrough &&
    issueCompliant links issuer request signer issued language entries otherApplicable)
  return { issuer, issued, validThrough, issuedInAccordanceWithArticle2 := true }

/-- Art. 3(2): select the issue or most recent effective extension on the passage date.
    A future grant does not change the original expiry retrospectively. For two national
    decisions dated the same day the later effective decision appears later in the input. -/
def Licence.effectivePeriod (l : Licence) (day : Date) : DocumentPeriod :=
  l.extensions.foldl (fun active ext =>
    if ext.fromDate.Valid ∧ ext.validThrough.Valid ∧ active.fromDate ≤ ext.fromDate ∧
        ext.fromDate ≤ day ∧ ext.fromDate ≤ ext.validThrough then ext else active)
    ⟨l.issued, l.validThrough⟩

/-- Art. 3(2): the unexpired licence is no older than five years since issue or last
    extension. The fifth anniversary itself qualifies. No weekend extension of the document's
    age or validity is assumed. The issuing State's withdrawal defeats this document. -/
def Licence.withinTerm (l : Licence) (day : Date) : Bool :=
  let latest := l.effectivePeriod day
  decide (l.issued.Valid ∧ l.validThrough.Valid ∧ l.issued ≤ l.validThrough) &&
    latest.covers day && decide (day ≤ latest.fromDate.addMonths 60) &&
    !l.withdrawnFrom.any (fun w => decide (w ≤ day))

/-- Art. 3(1)-(2): a State recognises another State's duly issued licence on the same
    basis as its own. This is the ordinary mutual-recognition limb; Rhine evidence has
    independent legal effect and the conditions in (3)-(6) still apply to the voyage. -/
def mustRecognise (receiving : MemberState) (l : Licence) (day : Date) : Bool :=
  l.issuer != receiving && l.issuedInAccordanceWithArticle2 && l.withinTerm day

/-- Art. 3(3)-(6): technical conditions and documentary proof a host State has elected to
    require. Additional maritime-lane conditions are enforceable here only on equivalent
    terms to its own vessels. -/
structure HostRules where
  requireRhineCompliance : Bool := false
  requireRhineCertificate : Bool := false
  requireADNCompliance : Bool := false
  requireADNAuthorisation : Bool := false
  maritimeLane : Bool := false
  requiresEquivalentAdditionalConditions : Bool := false
  deriving Repr

/-- Art. 3(3)-(6): the alternative findings mean that compliance was established by
    other accepted evidence. Only a genuine in-force document demonstrating compliance
    can stand for those findings. Maritime-lane and ADN conditions are independent. -/
structure VoyageEvidence where
  rhineEstablished : Bool := false
  rhineCertificate : Option DocumentPeriod := none
  carriesADNGoods : Bool := false
  adnEstablished : Bool := false
  adnAuthorisation : Option DocumentPeriod := none
  meetsAdditionalConditions : Bool := false
  deriving Repr

/-- Art. 3(1)-(6): check the ordinary foreign-licence or affirmative Rhine route, then
    the optional conditions. An adverse outcome is confined to the entitlement under this
    article. Independent legal regimes (including dangerous goods) continue to apply. -/
inductive Admission where
  | outsideCurrentPeriod | outsideScope | entitlementNotEstablished | technicalRequirementsOutstanding | admit
  deriving DecidableEq, Repr

/-- Art. 1, Art. 2(1) and Art. 3: admission under this Directive's current provisions.
    A valid Rhine certificate proves technical compliance even past five years. A host may
    insist on that certificate under (3). ADN compliance fulfils the special dangerous-goods
    conditions throughout the Union, subject to any valid proof requirement. -/
def admission (op : Operation) (host : MemberState) (exemptsDomestic : Bool) (day : Date)
    (licence : Option Licence) (rules : HostRules) (e : VoyageEvidence) : Admission := Id.run do
  if !day.Valid || day < EuLaw.Transport.InlandWaterwayVessels.transpositionDeadline then return .outsideCurrentPeriod
  if !op.covered host exemptsDomestic then return .outsideScope
  let cert := e.rhineCertificate.any (fun p => p.covers day)
  let rhine := cert || e.rhineEstablished
  let permit := e.adnAuthorisation.any (fun p => p.covers day)
  if !rhine && !licence.any (fun l => mustRecognise host l day) then return .entitlementNotEstablished
  if (rules.requireRhineCompliance && !rhine) || (rules.requireRhineCertificate && !cert) ||
      (e.carriesADNGoods && ((rules.requireADNCompliance && !(permit || e.adnEstablished)) ||
        (rules.requireADNAuthorisation && !permit))) ||
      (rules.maritimeLane && rules.requiresEquivalentAdditionalConditions && !e.meetsAdditionalConditions)
    then return .technicalRequirementsOutstanding
  return .admit

/-- Art. 3(6): each State informs the Commission of its maritime shipping lanes. An
    identifier denotes a specified lane in the reporting State. Use both inclusions to
    prevent an omitted or extraneous lane in a purported complete notification. -/
def completeLaneNotice (nationalLanes notified : List Nat) : Bool :=
  nationalLanes.all notified.contains && notified.all nationalLanes.contains

/-- Art. 3(6): the Commission's list must be based on the States' information. Identical
    local identifiers belonging to different States refer to different lanes. -/
def commissionLaneList (notified : MemberState → List Nat) : List (MemberState × Nat) :=
  allStates.flatMap fun s => (notified s).map (fun lane => (s, lane))

/-- Art. 4(1): only the Member State which issued the licence may withdraw it. The choice
    to exercise the power is separate from the host State's remedies after inspection. -/
def mayWithdraw (state : MemberState) (l : Licence) : Bool := state == l.issuer

/-- Art. 4(2): findings at inspection which still subsist when passage is assessed.
    Documentary non-conformity may concern the vessel or its equipment under its licence
    or the applicable Art. 3 documents. A continuing, separate ground suffices after a
    different defect has been corrected. -/
structure Inspection where
  conducted : Bool
  dangerToSurroundings : Bool
  vesselFailsApplicableDocument : Bool
  equipmentFailsApplicableDocument : Bool
  deriving Repr

/-- Art. 4(2): any Member State may interrupt passage following the requisite finding. -/
def Inspection.mayInterrupt (i : Inspection) : Bool :=
  i.conducted && (i.dangerToSurroundings || i.vesselFailsApplicableDocument || i.equipmentFailsApplicableDocument)

/-- Art. 3 and Art. 4(2): result for a voyage after an inspection decision. Even valid
    Rhine evidence does not defeat a power to interrupt passage for an outstanding defect. -/
inductive Passage where
  | article3 (result : Admission) | interrupted
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 4(2): combine the documentary entitlement with an actual decision
    to exercise the inspection power. Outside this regime, other inspection powers remain
    governed by the relevant instrument. -/
def afterInspection (assessment : Admission) (inspection : Inspection) (stateStops : Bool) : Passage :=
  if assessment != .outsideScope && assessment != .outsideCurrentPeriod && stateStops && inspection.mayInterrupt
    then .interrupted else .article3 assessment

/-- Art. 4(3)-(4): warning of an intention to stop passage if defects persist differs from
    an actual decision to stop. Both require reasons to the relevant issuing authorities. -/
inductive Action where | none | conditionalWarning | interruption deriving DecidableEq, Repr

/-- Art. 4(3)-(4): relevant issuers are the Member States of the licence and the other
    applicable documents. The recipient list consists of competent issuing authorities
    to which reasons were communicated. An interruption additionally requires a detailed
    statement of reasons and simultaneous advice on remedies and time limits to the party. -/
structure Notices where
  issuersGivenReasons : List MemberState
  decisionStatesDetailedReasons : Bool := false
  partyNotified : Bool := false
  remediesAdvisedAtNotification : Bool := false
  timeLimitsAdvisedAtNotification : Bool := false
  deriving Repr

/-- Art. 4(3)-(4): verify the two distinct sets of notification duties. -/
def noticesComplete (action : Action) (relevantIssuers : List MemberState) (n : Notices) : Bool :=
  (action == .none || relevantIssuers.all n.issuersGivenReasons.contains) &&
    (action != .interruption || (n.decisionStatesDetailedReasons && n.partyNotified &&
       n.remediesAdvisedAtNotification && n.timeLimitsAdvisedAtNotification))

/-- Art. 5, Annex II A-B: repeal of 76/135/EEC as amended by 78/1016/EEC at entry into
    force. The predecessor's original transposition deadline of 19 January 1977 survives.
    Annex II B specifies no additional time limit for the amending directive. -/
def predecessorRepealed (asOf : Date) : Bool := decide (asOf.Valid ∧ entryIntoForce ≤ asOf)

/-- Art. 5, Annex II B: the preserved transposition date. -/
def predecessorTransposition : Date := ⟨1977, 1, 19⟩

/-- Art. 5, Annex III: precise old provision referenced, including deleted provisions. -/
inductive OldReference where
  | art1IntroAndA | art1b | art1LastSentence | art2 | art3 | art4 | art5 | art6 | art7 | art8 | annex
  deriving DecidableEq, Repr

/-- Art. 5, Annex III: an old citation can correspond to a specific paragraph, article or
    annex, or have no successor. The new Art. 1(1)(a)-(b), Art. 5, Art. 6 and Annexes II
    and III have no direct counterpart in the old column. -/
inductive NewReference where
  | art1Intro | art1SecondParagraph | art2 | art3 | art4 | art7 | annexI
  deriving DecidableEq, Repr

/-- Art. 5, Annex III: read citations of the predecessor according to the correlation table. -/
def correlate : OldReference → Option NewReference
  | .art1IntroAndA => some .art1Intro
  | .art1LastSentence => some .art1SecondParagraph
  | .art2 => some .art2 | .art3 => some .art3 | .art4 => some .art4
  | .art8 => some .art7 | .annex => some .annexI
  | .art1b | .art5 | .art6 | .art7 => none

/-- Art. 7: all Member States are addressees. This act does not inherit the narrower list
    of addressees in Art. 40 of Directive 2016/1629. -/
def addresseeStates : List MemberState := allStates

/-- Art. 1: a covered operation necessarily falls strictly below both dimensional limits.
    Use of the 2016/1629 definition preserves the same units and threshold boundaries. -/
theorem coveredSize (o : Operation) (host : MemberState) (ex : Bool) (h : o.covered host ex = true) :
    ¬ (2000 ≤ o.craft.lengthCm) ∧ ¬ (100000000 ≤ o.craft.lengthCm * o.craft.breadthCm * o.craft.draughtCm) := by
  simp only [Operation.covered, Bool.and_eq_true] at h
  exact EuLaw.Transport.InlandWaterwayVessels.dir2009_100_disjoint _ _ _ h.1

/-- Art. 2(1): a State's domestic exemption cannot remove a cross-border operation. -/
theorem noDomesticExemptionAbroad (o : Operation) (state : MemberState) (h : o.confinedTo = none) :
    o.covered state true = o.covered state false := by simp [Operation.covered, h]

/-- Art. 3(1), Art. 4(1): the foreign State required to recognise a licence cannot withdraw it. -/
theorem recognitionExcludesWithdrawal (s : MemberState) (l : Licence) (day : Date)
    (h : mustRecognise s l day = true) : mayWithdraw s l = false := by
  simp [mustRecognise] at h
  simpa [mayWithdraw] using Ne.symm h.1.1

/-- Art. 4(2): corrected defects give no continuing power to interrupt under this provision. -/
theorem correctedMayProceed (inspected : Bool) :
    (Inspection.mk inspected false false false).mayInterrupt = false := by
  simp [Inspection.mayInterrupt]

/-- Art. 4(4): notice of an interruption never satisfies the provision if the time limits
    for appeal were not supplied at the time of notification. -/
theorem deadlinesCannotBeOmitted (issuers : List MemberState) (n : Notices)
    (h : n.timeLimitsAdvisedAtNotification = false) : noticesComplete .interruption issuers n = false := by
  simp [noticesComplete, h]

end EuLaw.Transport.NavigabilityLicences
