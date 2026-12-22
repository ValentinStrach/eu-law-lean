import EuLawLean.Time.Calendar
import EuLawLean.Institutions.DelegationClause
import EuLawLean.Institutions.RegulatoryProcedure1999

/-!
# Directive 2005/44/EC: harmonised river information services

Source: Directive 2005/44/EC of the European Parliament and of the Council of 7 September 2005
on harmonised river information services (RIS) on inland waterways in the Community,
consolidated version of 1 January 2026 (`02005L0044-20260101`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02005L0044-20260101>) on 17 December 2026, 17
articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled

* Art. 4(3)(a) and Annex I: the minimum data requirements, seven items (waterway axis with
  kilometre indication, restrictions for vessels or convoys, operation times of restricting
  structures, predicted waiting times, port and transhipment locations, water level gauge
  references, alternative fuels infrastructure), modelled as an inductive data list, counted
  and proved distinct.
* The restriction dimensions (length, width, draught and air draught) as a four-item list,
  proved to be all part of the restrictions item.
* The requirement that the information be kept up to date, modelled with both cases proved.

* Second part of the module, on the text replaced by Directive (EU) 2025/2482: scope and
  definitions (Arts. 1 to 3), the other obligations and the governance of Art. 4, specification
  areas, positioning and type-approval (Arts. 5 to 7), authorities, feedback and data (Arts. 8 to
  9), delegation, committee and final provisions (Arts. 10 to 14).

## Assumptions and readings

* Outside the model: the principles of Annex II and the technical specifications of Annex III.
-/

namespace EuLaw.Transport.RiverInformationServices

open EuLaw.Time

/-! ## Art. 4(3)(a) and Annex I: minimum data -/

/-- The minimum data of Annex I, one constructor per point (a) to (g). -/
inductive MinimumData where
  | waterwayAxis
  | restrictions
  | operationTimes
  | waitingTimes
  | portLocations
  | waterLevelGauges
  | alternativeFuels
  deriving DecidableEq, Repr

/-- Annex I, in the order of the text. -/
def minimumData : List MinimumData :=
  [.waterwayAxis, .restrictions, .operationTimes, .waitingTimes, .portLocations,
   .waterLevelGauges, .alternativeFuels]

/-- Seven data items. -/
theorem minimumData_length : minimumData.length = 7 := rfl

/-- All different. -/
theorem minimumData_nodup : minimumData.Nodup := by decide

/-- The waterway axis comes first. -/
theorem axis_first : minimumData.head? = some .waterwayAxis := rfl

/-- The alternative fuels item is the last. -/
theorem fuels_last : minimumData.getLast? = some .alternativeFuels := rfl

/-! ## The restriction dimensions -/

/-- The dimensions Annex I(b) restricts. -/
inductive Dimension where
  | length
  | width
  | draught
  | airDraught
  deriving DecidableEq, Repr

/-- Four dimensions, length, width, draught, air draught. -/
def dimensions : List Dimension := [.length, .width, .draught, .airDraught]

/-- Four of them. -/
theorem dimensions_length : dimensions.length = 4 := rfl

/-- All different. -/
theorem dimensions_nodup : dimensions.Nodup := by decide

/-- Each is one of the restricted dimensions. -/
theorem every_dimension_listed (d : Dimension) : d ∈ dimensions := by
  cases d <;> decide

/-! ## Keeping the information up to date -/

/-- Annex I: the information is kept up to date. -/
def upToDate (current : Bool) : Bool :=
  current

/-- Current information is up to date. -/
theorem current_ok : upToDate true = true := rfl

/-- Stale information is not. -/
theorem stale_not_ok : upToDate false = false := rfl

/-! ## Subject matter, scope and definitions (Arts. 1 to 3) -/

/-- Art. 1(1), as replaced by Directive (EU) 2025/2482: the aims of the framework. -/
inductive Aim where
  | safety
  | efficiency
  | sustainability
  | interfacesWithOtherModes
  deriving DecidableEq, Repr

/-- Art. 2(1), as replaced by Directive (EU) 2025/2482: a waterway or inland port, as listed in
    Annexes I and II to Regulation (EU) 2024/1679. -/
structure Waterway where
  inTenT : Bool
  connectedToOtherMemberStateTenT : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the Directive applies to TEN-T waterways and ports directly connected to
    those of another Member State, and to others at the option of the Member State. -/
def applies (w : Waterway) (memberStateOpts : Bool) : Bool :=
  (w.inTenT && w.connectedToOtherMemberStateTenT) || memberStateOpts

/-- Art. 2(1): a TEN-T waterway without a connection abroad is outside, unless the Member State
    opts in (Art. 2(2)). -/
theorem isolated_waterway :
    applies ⟨true, false⟩ false = false ∧ applies ⟨true, false⟩ true = true := ⟨rfl, rfl⟩

/-- Art. 3(b) to (d): kinds of information. -/
inductive InformationKind where
  | fairway
  | tacticalTraffic
  | strategicTraffic
  deriving DecidableEq, Repr

/-- Art. 3(b): fairway information is one-way, from shore. -/
def oneWay : InformationKind → Bool
  | .fairway => true
  | _ => false

/-- Art. 3(c) and (d): the information that affects immediate navigation decisions. -/
def immediateDecisions : InformationKind → Bool
  | .tacticalTraffic => true
  | _ => false

/-- Art. 3(a): RIS do not deal with the internal commercial activities of the companies. -/
def withinRIS (internalCommercialActivity : Bool) : Bool := !internalCommercialActivity

/-! ## The remaining obligations of Art. 4 -/

/-- Art. 4(3): what a Member State ensures, points (a) to (h); (f) and part of (g) are due only
    when the information is available. -/
structure Setup where
  networkData : Bool
  electronicCharts : Bool
  reportsReceivable : Bool
  noticesStandardised : Bool
  europeanEnvironmentFed : Bool
  trafficInterfaces : Bool
  trafficInformationAvailable : Bool
  portInterfaces : Bool
  smartInfrastructureInterfaces : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): the obligations taken together. -/
def Setup.complete (s : Setup) : Bool :=
  s.networkData && s.electronicCharts && s.reportsReceivable && s.noticesStandardised &&
    s.europeanEnvironmentFed && (!s.trafficInformationAvailable || s.trafficInterfaces) &&
    s.portInterfaces && s.smartInfrastructureInterfaces

/-- Art. 4(3)(f): without available traffic information, the interface is not required. -/
theorem no_traffic_information :
    (Setup.mk true true true true true false false true true).complete = true := rfl

/-- Art. 4(5): a third country contributes to the European RIS Environment if its waterways are
    connected, its data identical in quality and format, and security and data protection at
    the same level. -/
def thirdCountryMayContribute (connected willing sameData sameSecurity : Bool) : Bool :=
  connected && willing && sameData && sameSecurity

/-! ## Specifications, positioning and type-approval (Arts. 5 to 7) -/

/-- Art. 5(1), as replaced by Directive (EU) 2025/2482: the areas (a) to (j) of the technical
    specifications of Annex III. -/
inductive SpecificationArea where
  | inlandECDIS
  | shipReporting
  | noticesToSkippers
  | trackingAndTracing
  | equipmentCompatibility
  | europeanRISEnvironment
  | unionDatabases
  | otherModesInterface
  | portAndInfrastructureInterface
  | voyagePlanningData
  deriving DecidableEq, Repr

/-- Art. 5(1): the areas in the order of the text. -/
def specificationAreas : List SpecificationArea :=
  [.inlandECDIS, .shipReporting, .noticesToSkippers, .trackingAndTracing,
    .equipmentCompatibility, .europeanRISEnvironment, .unionDatabases, .otherModesInterface,
    .portAndInfrastructureInterface, .voyagePlanningData]

/-- Art. 5(1): ten distinct areas; the first five are those of the 2005 text. -/
theorem areas_ten : specificationAreas.length = 10 ∧ specificationAreas.Nodup := by decide

/-- Art. 6: satellite positioning is recommended where exact positioning is required; it is
    never an obligation. -/
def satellitePositioningRecommended (exactPositioningRequired : Bool) : Bool :=
  exactPositioningRequired

def satellitePositioningObligatory : Bool := false

/-- Art. 7(1): type-approval before putting into service, where safety needs it and the
    specifications require it. -/
def typeApprovalNeeded (necessaryForSafety requiredBySpecification : Bool) : Bool :=
  necessaryForSafety && requiredBySpecification

/-- Art. 7(1) and (3): equipment may be put into service with the approval of the notified body
    of any Member State. -/
def mayPutIntoService (necessaryForSafety requiredBySpecification approvedInSomeMemberState : Bool) :
    Bool :=
  !typeApprovalNeeded necessaryForSafety requiredBySpecification || approvedInSomeMemberState

/-- Art. 7(3): recognition is automatic. -/
theorem recognition (n r : Bool) : mayPutIntoService n r true = true := by
  cases n <;> cases r <;> rfl

/-! ## Authorities, feedback and data (Arts. 8 to 9) -/

/-- Art. 8, as replaced by Directive (EU) 2025/2482: authorities are designated for four tasks
    and notified by 17 January 2029. -/
inductive AuthorityTask where
  | risApplication
  | internationalDataExchange
  | europeanRISEnvironment
  | userFeedback
  deriving DecidableEq, Repr

def authorityNotificationLimit : Date := ⟨2029, 1, 17⟩

/-- Art. 8a: feedback goes through the European RIS Environment, is handled impartially,
    transparently and in time, and its follow-up is published there. -/
structure FeedbackHandling where
  throughEnvironment : Bool
  noConflictOfInterest : Bool
  impartialAndTransparent : Bool
  timely : Bool
  followUpProvided : Bool
  deriving DecidableEq, Repr

/-- Art. 8a: the requirements are cumulative. -/
def FeedbackHandling.compliant (f : FeedbackHandling) : Bool :=
  f.throughEnvironment && f.noConflictOfInterest && f.impartialAndTransparent && f.timely &&
    f.followUpProvided

/-- Art. 8a(1) and (4): a late answer is not compliant, whatever its other qualities. -/
theorem late_feedback (a b c e : Bool) :
    (FeedbackHandling.mk a b c false e).compliant = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Art. 9(2): personal data are processed under the Directive only so far as necessary for the
    RIS applications. -/
def personalDataProcessing (necessaryForRIS : Bool) : Bool := necessaryForRIS

/-- Art. 9(1): protection measures cover both misuse and confidentiality. -/
def securityMeasuresMet (againstMisuse confidentiality : Bool) : Bool :=
  againstMisuse && confidentiality

/-! ## Delegation, committee and final provisions (Arts. 10 to 14) -/

/-- Art. 10(1) and (2): the Annex a delegated act may amend. Annex I is updated with experience
    and technical progress, Annex III only if the CESNI specifications are missing, contrary to
    Annex II or compromise Union interests, on an analysis; Annex II is not amendable. -/
inductive Annex where
  | I | II | III
  deriving DecidableEq, Repr

def mayAmend (cesniFailure analysis : Bool) : Annex → Bool
  | .I => true
  | .II => false
  | .III => cesniFailure && analysis

/-- Art. 10: the principles of Annex II are out of reach of a delegated act. -/
theorem annexII_not_amendable (c a : Bool) : mayAmend c a .II = false := rfl

/-- Art. 10a(2), as replaced by Directive (EU) 2025/2482: five years from 1 January 2026. -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2026, 1, 1⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 10a(2): the first period ends on 1 January 2031, with a report by 1 April 2030 and
    opposition by 1 October 2030. -/
theorem delegation_dates :
    delegation.firstEnd = some ⟨2031, 1, 1⟩ ∧ delegation.reportBy = some ⟨2030, 4, 1⟩ ∧
      delegation.oppositionBy = some ⟨2030, 10, 1⟩ := by decide

/-- Art. 11(2): examination procedure, without adoption in the absence of an opinion. -/
def implementingActAdoptable (o : EuLaw.Institutions.RegulatoryProcedure1999.Opinion) : Bool :=
  EuLaw.Institutions.RegulatoryProcedure1999.adoptableSince2011 o

theorem no_opinion_no_act : implementingActAdoptable .noOpinion = false := rfl

/-- Art. 12(1): transposition of the 2005 text by 20 October 2007 (paragraphs 2 and 3 were
    deleted by Directive (EU) 2025/2482). -/
def transpositionLimit : Date := ⟨2007, 10, 20⟩

/-- Directive (EU) 2025/2482, Art. 2(1): the amended provisions are transposed by 2 January
    2029, before the authorities are notified under Art. 8. -/
def amendmentTranspositionLimit : Date := ⟨2029, 1, 2⟩

theorem notification_after_transposition :
    amendmentTranspositionLimit.toDays + 15 = authorityNotificationLimit.toDays := by decide

/-- Art. 12a: the Commission reports by 3 January 2034. -/
def monitoringReportDue : Date := ⟨2034, 1, 3⟩

/-- Art. 13: in force on the twentieth day following publication on 30 September 2005. -/
def entryDate : Date := (⟨2005, 9, 30⟩ : Date).addDays 20

/-- Arts. 12(1) and 13: 20 October 2005. -/
theorem entry_eq : entryDate = ⟨2005, 10, 20⟩ := by decide

/-- Arts. 12(1) and 13: the period between the two dates. -/
theorem transposition_two_years :
    (⟨2005, 10, 20⟩ : Date).addMonths 24 = transpositionLimit := by decide

/-- Art. 14: only Member States with waterways within the scope of Art. 2 are addressed. -/
def addressed (waterwaysInScope : Bool) : Bool := waterwaysInScope

/-! ## Governance and use of the services (Art. 4(1), (2) and (4) to (9)) -/

/-- Art. 4(1): the duty to implement RIS follows the scope of Art. 2. -/
def mustImplement (w : Waterway) (memberStateOpts : Bool) : Bool := applies w memberStateOpts

/-- Art. 4(2): the qualities of a RIS application. -/
def applicationDesignMet (efficient expandable interoperable interfaces : Bool) : Bool :=
  efficient && expandable && interoperable && interfaces

/-- Art. 4(3)(c): in cross-border transport, the reports reach the neighbouring State in full
    before the vessel arrives at the border. -/
def crossBorderReportMet (complete : Bool) (sent arrival : Date) : Bool :=
  complete && decide (sent ≤ arrival)

/-- Art. 4(4), (5) and (6): who sets up what. -/
inductive Actor where
  | competentAuthorities
  | memberStatesJointly
  | commissionByImplementingAct
  deriving DecidableEq, Repr

inductive Component where
  | risCentres
  | europeanRISEnvironment
  | environmentProcedures
  deriving DecidableEq, Repr

/-- Art. 4(4), (5) and (6): the RIS centres by the authorities according to regional needs, the
    European RIS Environment by the Member States jointly, its procedures and its operating
    entity by the Commission. -/
def responsible : Component → Actor
  | .risCentres => .competentAuthorities
  | .europeanRISEnvironment => .memberStatesJointly
  | .environmentProcedures => .commissionByImplementingAct

/-- Art. 4(7): the arrangement that governs the use of the automatic identification systems. -/
def aisArrangement : String := "RAINWAT"

/-- Art. 4(8): users are encouraged to profit from the services; using them is not made
    compulsory by the Directive. -/
def useCompulsory : Bool := false

/-- Art. 4(9): the four qualities the Commission verifies. -/
def verifiedQualities : List String :=
  ["interoperability", "reliability", "availability", "safety"]

end EuLaw.Transport.RiverInformationServices
