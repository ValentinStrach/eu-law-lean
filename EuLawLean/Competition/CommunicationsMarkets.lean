import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Directive 2002/77/EC on competition in electronic communications networks and services

Source: original English OJ L 249, 17 September 2002, pp. 21 to 26, including the Annex I
deadlines and the Annex II table in the OJ PDF. EUR-Lex lists the Directive in force.
CELLAR records no later amendment or consolidation as at 12 December 2026.
<https://eur-lex.europa.eu/eli/dir/2002/77/oj/eng>.

The framework, authorisation, access and universal-service directives named in Arts. 2, 3 and
6 were repealed on 21 December 2020 by Art. 125 of Directive (EU) 2018/1972 (EECC). Its Annex
XIII maps 2002/20 Art. 3(1) to Art. 12(1), 2002/21 Art. 14 to Art. 63 and 2002/22 Arts. 12
and 13 to Arts. 89 and 90. The reference in Art. 1(3) to 98/34/EC is read with 2015/1535
Art. 10 and Annex IV. This Directive retains its own signal-conveyance definition, distinct
from the EECC definition including interpersonal communications. See
`EuLawLean.Digital.ElectronicCommunications` for the Code's authorisation regime.
<https://eur-lex.europa.eu/eli/dir/2018/1972/oj/eng>
<https://eur-lex.europa.eu/eli/dir/2015/1535/oj/eng>.

For Art. 1(3) the parallel former Framework Directive definition was interpreted in C-193/18
Google (webmail without internet access) and C-142/18 Skype Communications (paid calling
via contracted carriers). Assess the particular service supplied, including who assumes
responsibility for conveyance; ownership of the transmission infrastructure is unnecessary.
For Art. 4 see C-380/05 Centro Europa 7, paras. 122 to 127, and C-92/23 Commission v Hungary,
paras. 90 to 94 and operative part, on access to broadcast frequencies and proportionate
allocation or renewal. <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62018CJ0193>
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62018CJ0142>
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62005CJ0380>
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62023CJ0092>.

The obligations concern a Member State under EU law. Market definition, dominance, the
assessment of individual award conditions and reasonable periods, legitimate confidentiality
and an effective Commission decision for the State concerned are case inputs. Separate EEA
arrangements, national remedies and the regulation of terminal equipment are outside scope.
-/

namespace EuLaw.Competition.CommunicationsMarkets

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-- Art. 11: the twentieth day following publication in OJ L 249 of 17 September 2002. -/
def inForce : Date := entryIntoForce ⟨2002, 9, 17⟩ (some .twentiethDay)

/-- Arts. 11 and 12: whether the EU directive addresses the State on the given date.
    Membership at that time is a fact supplied by the caller. -/
def addresses (day : Date) (memberStateOnDay : Bool) : Bool :=
  memberStateOnDay && decide (inForce ≤ day)

/-- Art. 1(1), (2): a system, including any switching, routing or other resources, that
    permits conveyance of signals by wire, radio, optical or other electromagnetic means.
    Electricity cables qualify to the extent used for signal transmission. -/
structure Network where
  permitsSignalConveyance : Bool
  whollyOrMainlyForPublicServices : Bool
  /-- Art. 1(1): for electricity cables, whether the portion under assessment is actually
      used for transmitting signals. Other transmission systems use `none`. -/
  electricityCableSignalUse : Option Bool := none
  deriving Repr

/-- Art. 1(1): ordinary transmission systems need to permit carriage; the power-cable
    inclusion is confined to the portion used for signal transmission. -/
def Network.inScope (n : Network) : Bool :=
  n.permitsSignalConveyance && n.electricityCableSignalUse.getD true

/-- Art. 1(2): only a communications network wholly or mainly used to provide public
    electronic communications services qualifies as a public communications network. -/
def Network.isPublic (n : Network) : Bool := n.inScope && n.whollyOrMainlyForPublicServices

/-- Art. 1(3), (4): assess each service separately. The carriage fact includes contractual
    responsibility for carrying signals over another provider's network. Information society
    services lacking the required carriage are excluded by the same test. -/
structure Service where
  normallyRemunerated : Bool
  whollyOrMainlySignalConveyance : Bool
  providesOrEditoriallyControlsContent : Bool
  availableToPublic : Bool
  deriving Repr

/-- Art. 1(3): the particular offering is an electronic communications service. -/
def Service.inScope (s : Service) : Bool :=
  s.normallyRemunerated && s.whollyOrMainlySignalConveyance && !s.providesOrEditoriallyControlsContent

/-- Art. 1(4): a service must both qualify and be available to the public. -/
def Service.isPublic (s : Service) : Bool := s.inScope && s.availableToPublic

/-- Arts. 1(6), 2(4), 4(2) and 6(1): criteria governing the State's measure. -/
structure Criteria where
  objective : Bool
  nonDiscriminatory : Bool
  proportionate : Bool
  transparent : Bool
  deriving DecidableEq, Repr

/-- Art. 1(6): the three selection criteria for identifying special rights. -/
def Criteria.fairSelection (c : Criteria) : Bool := c.objective && c.proportionate && c.nonDiscriminatory

/-- Arts. 2(4), 4(2) and 6(1): apply transparency in addition to the three selection criteria. -/
def Criteria.allMet (c : Criteria) : Bool := c.fairSelection && c.transparent

/-- Art. 1(5), (6): a grant is assessed for the same service or activity in one geographic
    area. A cap or designation refers to the number legally entitled in the market. A
    single licence for a particular frequency alone does not reserve the service in the area.
    A material advantage is a legal or regulatory advantage substantially affecting another
    firm's ability to operate under substantially equivalent conditions in that area. -/
structure Grant where
  byMemberStateInstrument : Bool
  soleMarketReservation : Bool := false
  limitedBeneficiaries : Bool := false
  designatesOrCapsAtLeastTwo : Option Criteria := none
  materialAdvantage : Option Criteria := none
  deriving Repr

/-- Art. 1(5): the activity or service is reserved for one undertaking by the State. -/
def Grant.exclusive (g : Grant) : Bool := g.byMemberStateInstrument && g.soleMarketReservation

/-- Art. 1(6)(a), (b): a limited group is designated or capped, or receives a substantial
    advantage, other than according to the statutory selection criteria. -/
def Grant.special (g : Grant) : Bool :=
  g.byMemberStateInstrument && g.limitedBeneficiaries &&
    (g.designatesOrCapsAtLeastTwo.any (fun c => !c.fairSelection) ||
      g.materialAdvantage.any (fun c => !c.fairSelection))

/-- Art. 2: the undertaking's proposed activity. -/
inductive Activity where
  | establishNetwork (n : Network) | extendNetwork (n : Network) (alsoEstablishesOrProvides : Bool := false)
  | provideNetwork (n : Network)
  | provideService (s : Service)
  deriving Repr

/-- Art. 2(1): prohibition on granting or maintaining an exclusive or special right.
    Paragraph 1 names establishment or provision of a network, or provision of a publicly
    available service. Extension is expressly protected in paragraph 2. -/
def prohibitedByArt2Para1 (a : Activity) (g : Grant) : Bool :=
  (g.exclusive || g.special) && match a with
    | .establishNetwork n | .provideNetwork n => n.inScope
    | .extendNetwork n alsoEstablishesOrProvides => n.inScope && alsoEstablishesOrProvides
    | .provideService s => s.isPublic

/-- Art. 2(2): all necessary measures must secure entry for any undertaking. The right to
    provide services also reaches qualifying services that are not publicly offered. -/
def entryEntitlement : Activity → Bool
  | .establishNetwork n | .extendNetwork n _ | .provideNetwork n => n.inScope
  | .provideService s => s.inScope

/-- Arts. 1(4) and 2(1), (2): private provision can have an entry entitlement without
    falling within the public-service limb of the market-rights prohibition. -/
theorem private_service_entry (s : Service) (g : Grant) (hs : s.inScope = true)
    (hp : s.availableToPublic = false) :
    entryEntitlement (.provideService s) = true ∧ prohibitedByArt2Para1 (.provideService s) g = false := by
  simp [entryEntitlement, prohibitedByArt2Para1, Service.isPublic, hs, hp]

/-- Art. 2(3): network and infrastructure arrangements protected for service provision. -/
inductive SupplyPath where | ownNetwork | thirdPartyInfrastructure | sharedNetwork | sharedFacility | sharedSite
  deriving DecidableEq, Repr

/-- Art. 2(3): the State must remove prohibitions on any of the listed ways of providing
    services, subject to the applicable rules of the communications framework. The last
    input means those rules independently authorise this particular restriction. -/
def restrictionProhibited (s : Service) (_path : SupplyPath) (authorisedUnderFramework : Bool) : Bool :=
  s.inScope && !authorisedUnderFramework

/-- Art. 2(4): the general authorisation and each attached condition must pass the test. -/
def authorisationComplies (grant : Criteria) (conditions : List Criteria) : Bool :=
  grant.allMet && conditions.all Criteria.allMet

/-- Art. 2(5): route open to an aggrieved party. Judicial review before an independent
    court can be direct or follow an independent initial review. -/
inductive Appeal where
  | unavailable
  | directCourt (independent : Bool)
  | initialBody (independent ultimateJudicialReview : Bool)
  deriving Repr

/-- Art. 2(5): reasons and a challenge before an independent body and ultimately a court
    or tribunal for a decision preventing provision on the specified Treaty grounds.
    Examine the procedure for such a decision, not its substantive justification. -/
def preventionProcedureComplies (reasonsGiven : Bool) (route : Appeal) : Bool :=
  reasonsGiven && match route with
    | .unavailable => false
    | .directCourt independent => independent
    | .initialBody independent judicial => independent && judicial

/-- Art. 3: a vertically integrated, dominant public undertaking providing a communications
    network must not discriminate in favour of its own activities. -/
def ownActivityDiscriminationProhibited (n : Network) (publicUndertaking verticallyIntegrated dominant : Bool) : Bool :=
  n.inScope && publicUndertaking && verticallyIntegrated && dominant

/-- Art. 4, introductory sentence: special criteria or procedures may pursue general interest
    objectives in conformity with Union law when allocating frequencies to broadcast content
    providers. Even then the assignment must meet the Art. 4(2) criteria (C-92/23). -/
structure BroadcastProcedure where
  forRadioOrTVContentProvider : Bool
  generalInterestObjective : Bool
  consistentWithUnionLaw : Bool
  deriving Repr

/-- Art. 4(2), C-92/23 Commission v Hungary, operative part, point 1, first indent:
    circumstances of an automatic FM renewal exclusion for repeated breaches of the obligation
    to supply broadcasting-quota data. -/
structure QuotaReportingRefusal where
  automaticExclusionForRepeatedQuotaDataBreaches : Bool
  breachesMinorAndPurelyFormal : Bool
  finesAlreadyProducedFullCompliance : Bool
  deriving Repr

/-- Art. 4(2): the specific automatic exclusion held disproportionate in C-92/23.
    Other cases still require the ordinary proportionality assessment. -/
def QuotaReportingRefusal.disproportionate (r : QuotaReportingRefusal) : Bool :=
  r.automaticExclusionForRepeatedQuotaDataBreaches && r.breachesMinorAndPurelyFormal &&
    r.finesAlreadyProducedFullCompliance

/-- Art. 4(1), (2): for frequency use for electronic communications services, distinguish
    ordinary individual frequency assignments from rights reserving the geographic market.
    Any specific broadcasting procedure is checked in addition to the assignment criteria. -/
def frequencyAwardComplies (marketRight : Grant) (criteria : Criteria)
    (specialBroadcastProcedure : Option BroadcastProcedure := none)
    (renewalRefusal : Option QuotaReportingRefusal := none) : Bool :=
  !(marketRight.exclusive || marketRight.special) && criteria.allMet &&
    !renewalRefusal.any QuotaReportingRefusal.disproportionate &&
    specialBroadcastProcedure.all (fun p =>
      p.forRadioOrTVContentProvider && p.generalInterestObjective && p.consistentWithUnionLaw)

/-- Art. 4(2): even a specific broadcasting procedure cannot cure a disproportionate award. -/
theorem disproportionate_frequency_award (g : Grant) (c : Criteria) (p : Option BroadcastProcedure)
    (r : Option QuotaReportingRefusal) (h : c.proportionate = false) : frequencyAwardComplies g c p r = false := by
  simp [frequencyAwardComplies, Criteria.allMet, Criteria.fairSelection, h]

/-- Art. 4(2), C-92/23: criteria otherwise assessed as fair cannot save a refusal with
    the specific disproportionality established by the Court. -/
theorem quota_refusal_blocks_renewal (g : Grant) (c : Criteria) (p : Option BroadcastProcedure)
    (r : QuotaReportingRefusal) (h : r.disproportionate = true) :
    frequencyAwardComplies g c p (some r) = false := by simp [frequencyAwardComplies, h]

/-- Art. 5: covered directory activities (establishment or provision in the State). -/
inductive DirectoryActivity where | directoryPublication | directoryEnquiries
  deriving DecidableEq, Repr

/-- Art. 5: exclusive and special rights in either directory activity must be abolished.
    A directory need not itself be a signal-carriage service to come under this article. -/
def directoryRightMustEnd (_activity : DirectoryActivity) (g : Grant) : Bool := g.exclusive || g.special

/-- Art. 6: a national scheme to share the net cost of universal service. `dutyOnPublicOperator`
    includes partial imposition on public undertakings providing communications services.
    Consideration in contribution calculation is required where contributions are calculated. -/
structure NetCostScheme where
  criteria : Criteria
  leastMarketDistortion : Bool
  dutyOnPublicOperator : Bool
  contributionsCalculated : Bool
  publicObligationTakenIntoAccount : Bool
  communicatedToCommission : Bool
  deriving Repr

/-- Art. 6(1), (2): substantive cost-sharing safeguards and communication to the Commission. -/
def NetCostScheme.complies (s : NetCostScheme) : Bool :=
  s.criteria.allMet && s.leastMarketDistortion &&
    (!(s.dutyOnPublicOperator && s.contributionsCalculated) || s.publicObligationTakenIntoAccount) &&
    s.communicatedToCommission

/-- Art. 1(7): at least two earth stations interworking by means of a satellite. -/
def earthStationNetwork (stations : Nat) (interworkViaSatellite : Bool) : Bool :=
  decide (2 ≤ stations) && interworkViaSatellite

/-- Art. 7(1): abolition of regulatory obstacles to offering space-segment capacity to
    any authorised earth-station network operator. Supplier verification in the State
    concerns a network for use with that supplier's capacity and its published conditions. -/
structure SpaceSegment where
  networkStations : Nat
  interworkViaSatellite : Bool
  operatorAuthorised : Bool
  regulatoryObstacleToOffer : Bool
  forUseWithSupplierSegment : Bool
  checkingPublishedAccessConditions : Bool
  verificationAllowed : Bool
  deriving Repr

/-- Art. 7(1): the entitlement of a supplier to verify conformity is separate from the
    requirement to abolish regulatory obstacles to offering capacity to authorised operators. -/
def SpaceSegment.complies (s : SpaceSegment) : Bool :=
  !earthStationNetwork s.networkStations s.interworkViaSatellite ||
    ((!s.operatorAuthorised || !s.regulatoryObstacleToOffer) &&
      (!(s.forUseWithSupplierSegment && s.checkingPublishedAccessConditions) || s.verificationAllowed))

/-- Art. 7(2): party States must take all appropriate steps to eliminate incompatibilities
    between Treaty competition rules and conventions setting up international satellite organisations. -/
def conventionStepsRequired (statePartyToSuchConvention incompatible : Bool) : Bool :=
  statePartyToSuchConvention && incompatible

/-- Art. 1(8): a mainly wire-based infrastructure established primarily for delivery or
    distribution of radio or television broadcasting to the public. -/
structure CableNetwork where
  mainlyWireBased : Bool
  establishedPrimarilyForPublicBroadcastDistribution : Bool
  deriving Repr

/-- Art. 1(8): both the medium and the original primary purpose matter. -/
def CableNetwork.qualifies (n : CableNetwork) : Bool :=
  n.mainlyWireBased && n.establishedPrimarilyForPublicBroadcastDistribution

/-- Art. 8(2): both labels identify the same telephone-service market. -/
inductive VoiceMarket where | publiclyAvailableTelephone | publicVoiceTelephony | otherService
  deriving DecidableEq, Repr

/-- Art. 8(1), (2): a public-network provider operating the indicated cable infrastructure
    and another communications network. Dominance on the two required markets is assessed
    in the same substantial part of the internal market. The original cable privilege must
    concern the same geographical area. -/
structure CableOperator where
  otherNetwork : Network
  cable : CableNetwork
  controlledByThatMemberState : Bool
  benefitsFromSpecialRights : Bool
  substantialPartOfInternalMarket : Bool
  dominantInPublicNetworks : Bool
  dominantServiceMarket : Option VoiceMarket
  cableEstablishedUnderSpecialOrExclusiveRightInSameArea : Bool
  deriving Repr

/-- Art. 8(1), (2), (4): each statutory condition must be met. An effective Commission
    decision ending the obligation for this Member State removes it; a request or a
    national competition finding alone has no such effect. -/
def CableOperator.separationRequired (o : CableOperator) (endedByCommission : Bool) : Bool :=
  !endedByCommission && o.otherNetwork.isPublic && o.cable.qualifies &&
    (o.controlledByThatMemberState || o.benefitsFromSpecialRights) &&
    o.substantialPartOfInternalMarket && o.dominantInPublicNetworks &&
    o.dominantServiceMarket.any (· != .otherService) &&
    o.cableEstablishedUnderSpecialOrExclusiveRightInSameArea

/-- Art. 8(1): separate legal personalities are required when the obligation applies.
    Accounting separation or separate divisions of a single corporation do not suffice. -/
def CableOperator.operationComplies (o : CableOperator) (endedByCommission distinctLegalEntities : Bool) : Bool :=
  !o.separationRequired endedByCommission || distinctLegalEntities

/-- Art. 8(1)(b), (2): legacy and current terminology give precisely the same result. -/
theorem voice_market_synonyms (o : CableOperator) (ended : Bool) :
    { o with dominantServiceMarket := some .publiclyAvailableTelephone }.separationRequired ended =
    { o with dominantServiceMarket := some .publicVoiceTelephony }.separationRequired ended := rfl

/-- Art. 8(1), (4): where separation is required, operation by the same legal entity
    fails, and an effective Commission decision ending the duty changes that result. -/
theorem same_entity_until_release (o : CableOperator) (h : o.separationRequired false = true) :
    o.operationComplies false false = false ∧ o.operationComplies true false = true := by
  constructor
  · simp [CableOperator.operationComplies, h]
  · simp [CableOperator.operationComplies, CableOperator.separationRequired]

/-- Art. 8(3): the State's view concerns competition in both local-loop infrastructure and
    services on its territory. Disclosure upon demand must respect legitimate business secrets. -/
structure LocalLoopNotice where
  considersInfrastructureCompetitive : Bool
  considersServicesCompetitive : Bool
  notifiedCommission : Bool
  detailedMarketDescription : Bool
  interestedPartyRequestedInformation : Bool
  informationMadeAvailableWithDueRegardToBusinessSecrets : Bool
  deriving Repr

/-- Art. 8(3): a sufficient-competition finding triggers notification; information sent must
    describe market structure in detail and be made available to interested parties on demand. -/
def LocalLoopNotice.complies (n : LocalLoopNotice) : Bool :=
  (!(n.considersInfrastructureCompetitive && n.considersServicesCompetitive) || n.notifiedCommission) &&
    (!n.notifiedCommission || (n.detailedMarketDescription &&
      (!n.interestedPartyRequestedInformation || n.informationMadeAvailableWithDueRegardToBusinessSecrets)))

/-- Art. 8(4): the Commission must decide within a reasonable period after hearing the
    interested parties' comments. The opportunity to comment where no submissions were made
    is assessed by the caller. Procedural compliance is distinct from the legal effect of
    a decision ending separation. -/
inductive SeparationReview where
  | pending (reasonablePeriodStillRunning : Bool)
  | decided (withinReasonablePeriod interestedPartiesHeard : Bool)
  deriving Repr

/-- Art. 8(4): a decision retaining separation is subject to the same procedure as one
    ending it. Leaving a request unanswered beyond a reasonable period breaches the duty. -/
def SeparationReview.complies : SeparationReview → Bool
  | .pending inTime => inTime
  | .decided inTime heard => inTime && heard

/-- Art. 8(5): one-off deadline for Commission review of the application of Art. 8. -/
def reviewDeadline : Date := ⟨2004, 12, 31⟩

/-- Art. 9: one-off deadline for supplying information sufficient for the Commission to
    confirm compliance. Sending insufficient data by that date does not discharge the duty. -/
def complianceInformationTimely (supplied : Date) (sufficient : Bool) : Bool :=
  sufficient && decide (supplied ≤ (⟨2003, 7, 24⟩ : Date))

/-- Art. 10: 90/388/EEC, as amended by the instruments in Annex I, Part A, is repealed
    from 25 July 2003. Only Arts. 2 and 3 of 94/46/EC are listed in that annex. -/
def predecessorRepeal : Date := ⟨2003, 7, 25⟩

/-- Art. 10, Annex I: earlier instruments whose transposition deadlines remain unaffected. -/
inductive Predecessor where | dir90_388 | dir94_46 | dir95_51 | dir96_2 | dir96_19 | dir1999_64
  deriving DecidableEq, Repr

/-- Art. 10, Annex I Part B: preserved transposition deadlines from the OJ table. -/
def Predecessor.preservedDeadline : Predecessor → Date
  | .dir90_388 => ⟨1990, 12, 31⟩
  | .dir94_46 => ⟨1995, 8, 8⟩
  | .dir95_51 => ⟨1996, 10, 1⟩
  | .dir96_2 => ⟨1996, 11, 15⟩
  | .dir96_19 => ⟨1997, 1, 11⟩
  | .dir1999_64 => ⟨2000, 4, 30⟩

/-- Art. 10, Annex II: references listed in the OJ correlation table. The satellite row
    refers directly to Art. 3 of 94/46/EC; all other rows refer to provisions of 90/388/EEC. -/
inductive PreviousReference where
  | definitions | marketRights | verticalIntegration | frequencies | directories | universalService
  | satellites94_46 | cableNetworks
  deriving DecidableEq, Repr

/-- Art. 10, Annex II: read a listed old reference as referring to the corresponding article
    of this Directive once the repeal has taken effect. -/
def correspondingArticle (day : Date) (r : PreviousReference) : Option Nat :=
  if day < predecessorRepeal then none else
    some (match r with
      | .definitions => 1             -- 90/388, Art. 1
      | .marketRights => 2            -- Art. 2
      | .verticalIntegration => 3     -- Art. 3(a)(ii), as printed in the table
      | .frequencies => 4             -- Art. 3(b)
      | .directories => 5             -- Art. 4(b)
      | .universalService => 6        -- Art. 4(c)
      | .satellites94_46 => 7          -- 94/46, Art. 3
      | .cableNetworks => 8)          -- 90/388, Art. 9

end EuLaw.Competition.CommunicationsMarkets
