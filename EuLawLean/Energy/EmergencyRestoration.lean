import EuLawLean.Energy.ElectricityBalancing
import EuLawLean.Energy.GridConnectionGenerators
import EuLawLean.Energy.SystemOperation2017

/-!
# Network code on electricity emergency and restoration (NC ER): Regulation (EU) 2017/2196

Commission Regulation (EU) 2017/2196 of 24 November 2017 establishing a network code on
electricity emergency and restoration, OJ L 312, 28.11.2017, p. 54, corrected by the
corrigendum OJ L 31, 1.2.2019, p. 108. ELI <http://data.europa.eu/eli/reg/2017/2196/oj>,
CELEX 32017R2196.

## Version used

Consolidated version 02017R2196-20171128 (ELI
<http://data.europa.eu/eli/reg/2017/2196/2017-11-28>), the only consolidated version, read on
EUR-Lex on 25 December 2026, status "In force". It integrates the 2019 corrigendum, which
corrected the date in Art. 36(8) from 18 June 2019 to 18 June 2020. 55 articles, none deleted, and one annex.

## Checked figures and rules

* Arts. 2(6) and 2(8): scope (islands not synchronous with a listed synchronous area are out,
  unless the non-synchronous operation results from a disturbance) and the exemption of the
  Baltic TSOs from Arts. 15, 29 and 33 while synchronous with third countries.
* Art. 4(2), (3), Art. 7(1): the seven proposals for approval, which of them may go to another
  entity (points (a) to (d) and (g)), which are publicly consulted (points (a), (b), (e), (f),
  (g)) for at least one month, the six-month decision period. Art. 4(8): complaints decided in
  two months, plus two months if information is sought, plus an agreed further extension.
  Art. 5(2)(f) to (h), 5(3): the real-time coordination outcome. Art. 6(3): the regional
  security coordinator report within three months. Art. 8(2): cost information within three
  months.
* Arts. 11(5), 11(6), 13(2), 23(5), 23(6), 25(1): the mandatory measures of the system defence
  plan and of the restoration plan, their principles, and the activation conditions, reusing the
  system states of Art. 18 of Regulation (EU) 2017/1485 as defined in
  `EuLaw.Energy.ElectricityBalancing.SystemState`.
* Arts. 12(6)(a), 24(6)(a): notified measures implemented within 12 months of notification;
  proved to end by 18 December 2019 for every notification made by the 18 December 2018
  deadline of Arts. 12(2), (3) and 24(2), (3).
* Arts. 14(1), 14(4), 21(1), 21(2), 21(5), 27(6): inter-TSO assistance, its limits, firmness, and
  the activation of BSP and SGU assistance only after all balancing energy bids, linked to the
  activation function of the balancing guideline (`ElectricityBalancing.activate`).
* Art. 15 and the Annex: the automatic low frequency demand disconnection scheme of each
  synchronous area (starting and final mandatory levels, implementation range, minimum number
  and maximum size of steps), the floor at the starting level, the linear interpolation, the
  storage switching thresholds of Art. 15(4), the additional steps of Art. 15(10) and (11).
  The starting frequencies are proved to lie outside every standard frequency range of less than
  1 Hz of Regulation (EU) 2017/1485 (`EuLaw.Energy.SystemOperation2017.inStandardRange`).
* Art. 18(1)(a), (b): generation decreases less than load in under-frequency, more in
  over-frequency. Art. 22(2): grounds for manual demand disconnection.
* Arts. 29(1) to (4), 33(2), (3): appointment of the frequency leader (highest K-factor unless
  agreed) and of the resynchronisation leader (four criteria, most potential resynchronisation
  points unless agreed), with the choice proved maximal.
* Arts. 35(1), (2), 37(1), (5), 39(1), (3)(d): the four grounds for suspension of market
  activities, the six suspendable activities, the restoration conditions (proved incompatible
  with any remaining suspension ground), partial market coupling, and settlement during a
  suspension, linked to bid submission (`ElectricityBalancing.bidUpdateAllowed`) and to
  imbalance settlement (`ElectricityBalancing.imbalanceSettlement`) of the balancing guideline.
* Arts. 14(4), 15(9), 18(4), 20(3), 22(4), 37(6): reports within 30 days.
* Arts. 41 and 42: voice communication with at least 24 hours of backup power (or a higher
  national minimum), data-only communication for type B SGUs and type A or B restoration
  providers if agreed (reusing `GridConnectionGenerators.ModuleType`), 24 hours for critical
  tools, backup control room and essential substations (lower in Ireland and Latvia if approved),
  transfer to the backup control room within three hours.
* Arts. 44 to 51: test and review periodicities (every year, three years, five years), event
  triggered tests (two consecutive failures, equipment changes), national periods for Arts.
  45(2) and 47.
* Art. 55: entry into force on 18 December 2017 (OJ of 28 November 2017, twentieth day), the same
  day as the balancing guideline published in the same OJ issue; Art. 15(5) to (8), Art. 41 and
  Art. 42(1), (2), (5) apply from 18 December 2022. All fixed dates of the act (18 December
  2018, 2019, 2020, 2022, 2024, 18 June 2019 and 2020) are proved to be whole numbers of months
  after entry into force, using `ElectricityBalancing.afterEntry`.

## Assumptions

* Frequencies are in millihertz (`Nat`), demand shares in basis points of the total load at
  national level (1 % is 100), durations in hours or minutes, as in
  `EuLaw.Energy.SystemOperation2017`.
* A period of n months from a date ends on the same calendar day n months later
  (`Date.addMonths`), as in `EuLaw.Energy.ElectricityBalancing`; 30 days are counted with
  `Date.addDays`.
* Annex: the "Values SA Ireland" column is applied to the synchronous area Ireland and
  Northern Ireland of Regulation (EU) 2016/631; the Annex has no column for the Baltic
  synchronous area, so no parameters are given for it. For the Nordic area the starting
  frequency is chosen by the TSO between 48.7 and 48.8 Hz.
* Art. 15(5): the cumulative netted demand disconnected at a frequency is the sum of the steps
  set at that frequency or above. The implementation range and the starting level floor are
  checked at the starting and final frequencies and at the frequency of every mandatory step
  (not at every intermediate frequency). The maximum step size applies to the mandatory steps;
  additional steps below the final level (Art. 15(10)) are not counted. A step disconnecting
  nothing is not a step.
* Art. 35(1)(c) and (d) are not tied to a system state in the text and are modelled as such.
  Art. 35(1)(b) requires the emergency state.
* Art. 42(5): "synchronous area Ireland and Latvia" is read as substations in the synchronous
  area Ireland and Northern Ireland or in Latvia.
* Art. 4(2)(c), (d): the lists have no deadline of their own in Art. 4; they follow the plans
  (Arts. 11 and 23).

Not modelled: definitions beyond those used (Art. 3), regulatory principles and approvals by
Member States beyond Art. 4(2), (3), (8) (Art. 4(1), (6), (7)), the consultation procedure
(Art. 5(1)), consistency assessment content (Art. 6(1), (2), (4), (5)), confidentiality
(Art. 9), the content lists of the plans (Arts. 11(2) to (4), 23(2) to (4)), DC interconnector
actions (Art. 14(2)), the over-frequency and voltage collapse schemes (Arts. 16, 17), voltage and
power flow set-points (Arts. 19, 20 beyond reports), the re-energisation and frequency
management content (Arts. 26, 28, 30, 31, 32, 34), the parameters and communication procedure of
the market rules (Arts. 36(3) to (6), 38), information exchange (Art. 40), test methodologies
(Art. 43), monitoring and stakeholder involvement (Arts. 52, 53) and contracts (Art. 54).
-/

namespace EuLaw.Energy.EmergencyRestoration

open EuLaw.Time EuLaw.Institutions.OfficialJournal
open EuLaw.Energy.ElectricityBalancing (SystemState)
open EuLaw.Energy.GridConnectionGenerators (SynchronousArea ModuleType)

set_option maxRecDepth 100000

/-! ## Dates (Art. 55 and the fixed deadlines) -/

/-- Art. 55: publication in the Official Journal, OJ L 312 of 28 November 2017. -/
def published : Date := ⟨2017, 11, 28⟩

/-- Art. 55, first paragraph: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 55: the act entered into force on 18 December 2017. -/
theorem entryDate_eq : entryDate = ⟨2017, 12, 18⟩ := by decide

/-- Art. 55 of this act and Art. 65(1) of Regulation (EU) 2017/2195: both network codes were
    published in the same OJ issue and entered into force on the same day. -/
theorem same_entry_as_balancing : entryDate = ElectricityBalancing.entryDate := by decide

/-- Arts. 4(4), 4(5), 6(3), 11(1), 12(2), 12(3), 23(1), 24(2), 24(3), 36(1), 39(1) and 52(2):
    the first deadline, 18 December 2018. -/
def firstDeadline : Date := ⟨2018, 12, 18⟩

/-- Art. 10: the deadline to endeavour to conclude agreements with third country TSOs,
    18 June 2019. -/
def thirdCountryDeadline : Date := ⟨2019, 6, 18⟩

/-- Arts. 12(1), 24(1) and 43(2): implementation of the measures on the transmission system
    and the test plan, 18 December 2019. -/
def implementationDeadline : Date := ⟨2019, 12, 18⟩

/-- Art. 36(8), date as corrected in 2019: each TSO submits its data to ENTSO for Electricity by
    18 June 2020. -/
def harmonisationDataDeadline : Date := ⟨2020, 6, 18⟩

/-- Art. 36(7): the ENTSO for Electricity report on the harmonisation of the market suspension
    rules, 18 December 2020. -/
def harmonisationReportDeadline : Date := ⟨2020, 12, 18⟩

/-- Art. 55, second paragraph: the date from which Art. 15(5) to (8), Art. 41 and Art. 42(1),
    (2), (5) apply, 18 December 2022. -/
def deferredApplication : Date := ⟨2022, 12, 18⟩

/-- Art. 48(3): the test plan for inter-TSO communication, 18 December 2024. -/
def interTsoTestPlanDeadline : Date := ⟨2024, 12, 18⟩

/-- Every fixed date of the act is a whole number of months after entry into force (12, 18,
    24, 30, 36, 60 and 84 months), the same grid as the balancing guideline
    (`ElectricityBalancing.afterEntry`). -/
theorem deadlines_after_entry :
    firstDeadline = ElectricityBalancing.afterEntry 12 ∧
    thirdCountryDeadline = ElectricityBalancing.afterEntry 18 ∧
    implementationDeadline = ElectricityBalancing.afterEntry 24 ∧
    harmonisationDataDeadline = ElectricityBalancing.afterEntry 30 ∧
    harmonisationReportDeadline = ElectricityBalancing.afterEntry 36 ∧
    deferredApplication = ElectricityBalancing.afterEntry 60 ∧
    interTsoTestPlanDeadline = ElectricityBalancing.afterEntry 84 := by decide

/-- Art. 36(7), (8): the TSO data are due six months before the ENTSO for Electricity report. -/
theorem data_before_report :
    harmonisationDataDeadline.addMonths 6 = harmonisationReportDeadline := by decide

/-- Art. 55, second paragraph: whether a provision (article, paragraph; paragraph 0 for an
    article without numbered paragraphs or for the whole article) has deferred application. -/
def isDeferred (article paragraph : Nat) : Bool :=
  (article == 15 && 5 ≤ paragraph && paragraph ≤ 8) || article == 41 ||
    (article == 42 && (paragraph == 1 || paragraph == 2 || paragraph == 5))

/-- Art. 55: the date from which a provision applies. -/
def appliesFrom (article paragraph : Nat) : Date :=
  if isDeferred article paragraph then deferredApplication else entryDate

/-- Art. 55: a provision applies on a date when that date is on or after its start. -/
def applies (article paragraph : Nat) (d : Date) : Bool :=
  decide (appliesFrom article paragraph ≤ d)

/-- Art. 55: the backup control room (Art. 42(3)) and the three-hour transfer (Art. 42(4)) apply
    from entry into force, unlike the 24-hour backup of critical tools (Art. 42(1)). -/
theorem backup_room_not_deferred :
    appliesFrom 42 3 = entryDate ∧ appliesFrom 42 4 = entryDate ∧
    appliesFrom 42 1 = deferredApplication := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2(6): the facts about a system that decide whether the act applies. -/
structure SystemFacts where
  /-- The system (or interconnection) is in the Union. -/
  inUnion : Bool
  /-- The system is on an island of a Member State. -/
  island : Bool
  /-- The system is operated synchronously with Continental Europe, Great Britain, Nordic,
      Ireland and Northern Ireland or the Baltic synchronous area. -/
  synchronousWithListedArea : Bool
  /-- The non-synchronous operation results from a disturbance. -/
  nonSynchronousByDisturbance : Bool
deriving DecidableEq, Repr

/-- Art. 2(6): the act applies to all systems in the Union except island systems that are not
    operated synchronously with a listed synchronous area, unless that results from a
    disturbance. -/
def SystemFacts.inScope (s : SystemFacts) : Bool :=
  s.inUnion && !(s.island && !s.synchronousWithListedArea && !s.nonSynchronousByDisturbance)

/-- Art. 2(6): an island separated by a disturbance stays within the scope. -/
theorem disturbance_keeps_scope (i s : Bool) :
    SystemFacts.inScope ⟨true, i, s, true⟩ = true := by
  cases i <;> cases s <;> rfl

/-- Art. 2(8): the Baltic TSOs are exempted from Arts. 15, 29 and 33 while, and to the extent
    that, they operate synchronously in an area where not all countries are bound by Union law,
    unless a cooperation agreement under Art. 10 provides otherwise. -/
def balticExempt (article : Nat) (balticTso synchronousWithThirdCountries
    agreementProvidesOtherwise : Bool) : Bool :=
  (article == 15 || article == 29 || article == 33) && balticTso &&
    synchronousWithThirdCountries && !agreementProvidesOtherwise

/-- Art. 2(8): the exemption never covers the market suspension rules (Art. 35). -/
theorem baltic_not_exempt_market (b s a : Bool) : balticExempt 35 b s a = false := by
  simp [balticExempt]

/-! ## Proposals, approvals and time limits (Arts. 4 to 8) -/

/-- Art. 4(2): the proposals each TSO submits for approval. -/
inductive Proposal where
  /-- Art. 4(2)(a): terms and conditions to act as defence service provider. -/
  | defenceTerms
  /-- Art. 4(2)(b): terms and conditions to act as restoration service provider. -/
  | restorationTerms
  /-- Art. 4(2)(c): the list of SGUs and of their measures. -/
  | sguList
  /-- Art. 4(2)(d): the list of high priority significant grid users. -/
  | highPriorityList
  /-- Art. 4(2)(e): the rules for suspension and restoration of market activities. -/
  | marketRules
  /-- Art. 4(2)(f): the settlement rules in case of suspension of market activities. -/
  | settlementRules
  /-- Art. 4(2)(g): the test plan. -/
  | testPlan
deriving DecidableEq, Repr

/-- Art. 4(3): proposals under points (a) to (d) and (g) may go to an entity other than the
    regulatory authority where the Member State so provides. -/
def Proposal.otherEntityPossible : Proposal → Bool
  | .marketRules | .settlementRules => false
  | _ => true

/-- Art. 7(1): proposals under points (a), (b), (e), (f) and (g) are publicly consulted. -/
def Proposal.publicConsultation : Proposal → Bool
  | .sguList | .highPriorityList => false
  | _ => true

/-- Arts. 4(4), 36(1), 39(1), 43(2): the deadline for developing the proposal. The lists of
    points (c) and (d) have none of their own (see the module docstring). -/
def Proposal.deadline : Proposal → Option Date
  | .defenceTerms | .restorationTerms | .marketRules | .settlementRules => some firstDeadline
  | .testPlan => some implementationDeadline
  | .sguList | .highPriorityList => none

/-- Arts. 4(3), 7(1): the two market proposals (suspension and settlement rules) are always
    consulted publicly and always approved by the regulatory authority itself. -/
theorem market_proposals_regulator (p : Proposal)
    (h : p = .marketRules ∨ p = .settlementRules) :
    p.publicConsultation = true ∧ p.otherEntityPossible = false := by
  rcases h with h | h <;> subst h <;> decide

/-- Art. 4(3): the approving authority decides within six months of submission. -/
def approvalDeadline (submission : Date) : Date := submission.addMonths 6

/-- Art. 4(8): the dispute settlement decision is due two months after receipt of the complaint,
    four if the regulatory authority seeks additional information, and the extended period may
    be extended further with the agreement of the complainant (`agreedExtraMonths`). -/
def complaintDeadline (receipt : Date) (informationSought : Bool) (agreedExtraMonths : Nat) :
    Date :=
  if informationSought then receipt.addMonths (4 + agreedExtraMonths) else receipt.addMonths 2

/-- Art. 4(8): without a request for information, the complainant's agreement cannot extend the
    two-month period. -/
theorem no_extension_without_information (r : Date) (k : Nat) :
    complaintDeadline r false k = r.addMonths 2 := rfl

/-- Art. 7(1): a public consultation lasts at least one month. -/
def consultationLawful (start finish : Date) : Bool := decide (start.addMonths 1 ≤ finish)

/-- Art. 6(3): the regional security coordinators report on consistency within three months of
    the submission of the measures. -/
def rscReportDeadline (submission : Date) : Date := submission.addMonths 3

/-- Art. 8(2): cost information is due within three months of the regulatory authority's
    request. -/
def costInformationDeadline (request : Date) : Date := request.addMonths 3

/-- Art. 5(2)(f) to (h): the outcome of a real-time coordination procedure. -/
inductive CoordinationOutcome where
  /-- Art. 5(2)(f): no party opposes, each party executes the proposed actions. -/
  | execute
  /-- Art. 5(2)(g): a party refused in time, the TSO refers the action to the authority. -/
  | referToAuthority
  /-- Art. 5(2)(h): real-time referral is impossible, the TSO takes an equivalent action with
      the least or no impact on the refusing parties. -/
  | equivalentAction
deriving DecidableEq, Repr

/-- Art. 5(2)(f) to (h): the outcome given whether a party refused within the deadline and
    whether real-time referral is possible. -/
def coordinationOutcome (refused referralPossible : Bool) : CoordinationOutcome :=
  if !refused then .execute else if referralPossible then .referToAuthority else .equivalentAction

/-- Art. 5(3): a party may refuse a real-time action only if it justifies a violation of a
    technical, legal, personal safety or security constraint. -/
def refusalLawful (justifiedConstraintViolation : Bool) : Bool := justifiedConstraintViolation

/-- Arts. 14(4), 15(9), 18(4), 20(3), 22(4), 37(6): the occasions for a report to the regulatory
    authority within 30 days. -/
inductive ReportCase where
  /-- Art. 14(4): uncoordinated manual disconnection of a cross-border element (report at least
      in English). -/
  | uncoordinatedDisconnection
  /-- Art. 15(9): implementation of disconnection based on frequency gradient. -/
  | gradientDisconnection
  /-- Art. 18(4): disconnection of SGUs or defence service providers for frequency. -/
  | frequencyDisconnection
  /-- Art. 20(3): disconnection of SGUs or defence service providers for power flows. -/
  | powerFlowDisconnection
  /-- Art. 22(4): manual demand disconnection. -/
  | manualDemandDisconnection
  /-- Art. 37(6): suspension and restoration of market activities, counted from the restoration
      of the market activities (report at least in English). -/
  | marketSuspension
deriving DecidableEq, Repr

/-- The report must be at least in English (Arts. 14(4) and 37(6)). -/
def ReportCase.englishRequired : ReportCase → Bool
  | .uncoordinatedDisconnection | .marketSuspension => true
  | _ => false

/-- Arts. 14(4), 15(9), 18(4), 20(3), 22(4), 37(6): the report deadline, 30 days after the
    triggering event (incident, implementation, or restoration of market activities). -/
def reportDeadline (_c : ReportCase) (trigger : Date) : Date := trigger.addDays 30

/-! ## System defence plan and restoration plan (Arts. 11 to 13, 23 to 25) -/

/-- Art. 11(5): the measures the system defence plan must at least include. -/
inductive DefenceMeasure where
  /-- Art. 11(5)(a)(i), Art. 15: automatic under-frequency control scheme. -/
  | underFrequencyScheme
  /-- Art. 11(5)(a)(ii), Art. 16: automatic over-frequency control scheme. -/
  | overFrequencyScheme
  /-- Art. 11(5)(a)(iii), Art. 17: automatic scheme against voltage collapse. -/
  | voltageCollapseScheme
  /-- Art. 11(5)(b)(i), Art. 18: frequency deviation management procedure. -/
  | frequencyDeviationProcedure
  /-- Art. 11(5)(b)(ii), Art. 19: voltage deviation management procedure. -/
  | voltageDeviationProcedure
  /-- Art. 11(5)(b)(iii), Art. 20: power flow management procedure. -/
  | powerFlowProcedure
  /-- Art. 11(5)(b)(iv), Art. 21: assistance for active power procedure. -/
  | activePowerAssistance
  /-- Art. 11(5)(b)(v), Art. 22: manual demand disconnection procedure. -/
  | manualDemandDisconnection
deriving DecidableEq, Repr

/-- Art. 11(5)(a): the system protection schemes are activated automatically; the others are
    procedures (Art. 11(5)(b)). -/
def DefenceMeasure.automatic : DefenceMeasure → Bool
  | .underFrequencyScheme | .overFrequencyScheme | .voltageCollapseScheme => true
  | _ => false

/-- Art. 11(5): the mandatory measures of the system defence plan. -/
def mandatoryDefenceMeasures : List DefenceMeasure :=
  [.underFrequencyScheme, .overFrequencyScheme, .voltageCollapseScheme,
   .frequencyDeviationProcedure, .voltageDeviationProcedure, .powerFlowProcedure,
   .activePowerAssistance, .manualDemandDisconnection]

/-- Art. 11(5): a plan containing the listed measures is complete. -/
def defencePlanComplete (plan : List DefenceMeasure) : Bool :=
  mandatoryDefenceMeasures.all (· ∈ plan)

/-- Art. 23(5): the measures the restoration plan must at least include. -/
inductive RestorationMeasure where
  /-- Art. 23(5)(a), Section 2: re-energisation procedure. -/
  | reEnergisation
  /-- Art. 23(5)(b), Section 3: frequency management procedure. -/
  | frequencyManagement
  /-- Art. 23(5)(c), Section 4: resynchronisation procedure. -/
  | resynchronisation
deriving DecidableEq, Repr

/-- Art. 23(5): a restoration plan containing the three procedures is complete. -/
def restorationPlanComplete (plan : List RestorationMeasure) : Bool :=
  [RestorationMeasure.reEnergisation, .frequencyManagement, .resynchronisation].all (· ∈ plan)

/-- Arts. 11(6) and 23(6): the principles a measure of either plan must meet. -/
structure MeasurePrinciples where
  /-- Point (a): minimal impact on system users. -/
  minimalImpact : Bool
  /-- Point (b): economic efficiency. -/
  economicallyEfficient : Bool
  /-- Point (c): only necessary measures are activated. -/
  onlyNecessary : Bool
  /-- Point (d): the measure leads no (interconnected) transmission system into emergency or
      blackout state. -/
  noEmergencyOrBlackout : Bool
deriving DecidableEq, Repr

/-- Arts. 11(6) and 23(6): all four principles hold. -/
def MeasurePrinciples.ok (p : MeasurePrinciples) : Bool :=
  p.minimalImpact && p.economicallyEfficient && p.onlyNecessary && p.noEmergencyOrBlackout

/-- Art. 13(2): beyond the automatic schemes, a procedure of the system defence plan is
    activated when the system is in emergency state with no remedial action left to restore the
    normal state, or when the operational security analysis requires it. -/
def defenceProcedureRequired (s : SystemState) (remedialActionsAvailable analysisRequires : Bool) :
    Bool :=
  (s == .emergency && !remedialActionsAvailable) || analysisRequires

/-- Art. 13(2)(a): in the normal or alert state, only the security analysis can trigger a
    procedure of the system defence plan. -/
theorem defence_outside_emergency (s : SystemState) (h : s = .normal ∨ s = .alert) (r a : Bool) :
    defenceProcedureRequired s r a = a := by
  rcases h with h | h <;> subst h <;> cases r <;> cases a <;> rfl

/-- Art. 25(1): the restoration plan is activated in the emergency state once the system is
    stabilised after the system defence plan, or in the blackout state. -/
def restorationActivation (s : SystemState) (stabilisedAfterDefencePlan : Bool) : Bool :=
  (s == .emergency && stabilisedAfterDefencePlan) || s == .blackout

/-- Art. 25(1): the restoration plan is never activated from the normal or alert state. -/
theorem no_restoration_from_normal_or_alert (s : SystemState) (h : s = .normal ∨ s = .alert)
    (b : Bool) : restorationActivation s b = false := by
  rcases h with h | h <;> subst h <;> cases b <;> rfl

/-- Art. 25(1)(b): the blackout state always activates the restoration plan. -/
theorem blackout_activates_restoration (b : Bool) : restorationActivation .blackout b = true := by
  cases b <;> rfl

/-- Arts. 12(6)(a), 24(6)(a): a notified DSO, SGU or service provider implements the measures no
    later than 12 months from the date of notification. -/
def measureImplementationDeadline (notification : Date) : Date := notification.addMonths 12

/-- Arts. 12(2), (3), 12(6)(a) and 24(2), (3), 24(6)(a): every notification made by the
    18 December 2018 deadline leads to implementation by 18 December 2019, the date by which the
    TSO implements the measures on the transmission system (Arts. 12(1), 24(1)). -/
theorem notified_measures_by_2019 {n : Date} (hn : n.Valid) (h : n ≤ firstDeadline) :
    measureImplementationDeadline n ≤ implementationDeadline := by
  have hf : firstDeadline.Valid := by decide
  have hk : n.key ≤ firstDeadline.key := Date.key_le_of_toDays_le hn hf h
  have hm := Date.addMonths_key_mono hn hf hk 12
  have e : firstDeadline.addMonths 12 = implementationDeadline := by decide
  rw [e] at hm
  exact Date.toDays_le_of_key_le (Date.addMonths_valid hn 12) (by decide) hm

/-! ## Inter-TSO assistance (Arts. 14, 21, 27) -/

/-- Art. 14(1): upon request of a TSO in emergency state, each TSO provides any possible
    assistance through interconnectors, unless this would put its own or the interconnected
    systems into emergency or blackout state. -/
def assistanceDue (requesterState : SystemState) (wouldCauseEmergencyOrBlackout : Bool) : Bool :=
  requesterState == .emergency && !wouldCauseEmergencyOrBlackout

/-- Art. 21(1)(c): assistance for active power may be requested from other TSOs in the normal or
    alert state. -/
def canAssistActivePower (s : SystemState) : Bool := s == .normal || s == .alert

/-- Art. 21(5): agreed assistance for active power is firm unless the providing TSO's system
    enters the emergency or blackout state. -/
def assistanceFirm (providerState : SystemState) : Bool :=
  !(providerState == .emergency || providerState == .blackout)

/-- Arts. 21(1)(c), 21(5): a TSO from which assistance may be requested (normal or alert) gives
    firm assistance as long as it stays in that state. -/
theorem eligible_provider_firm (s : SystemState) (h : canAssistActivePower s = true) :
    assistanceFirm s = true := by
  cases s <;> simp_all [canAssistActivePower, assistanceFirm]

/-- Arts. 2(37) and 31(2) of Regulation 2017/2195: inserting a bid in the merit order list adds
    its volume to the total. -/
theorem totalVolume_insertBid (b : ElectricityBalancing.Bid) (l : List ElectricityBalancing.Bid) :
    ElectricityBalancing.totalVolume (ElectricityBalancing.insertBid b l) =
      b.volume + ElectricityBalancing.totalVolume l := by
  induction l with
  | nil => simp [ElectricityBalancing.insertBid, ElectricityBalancing.totalVolume]
  | cons c cs ih =>
    unfold ElectricityBalancing.insertBid
    split
    · simp [ElectricityBalancing.totalVolume]
    · simp [ElectricityBalancing.totalVolume, ih]
      omega

/-- Arts. 2(37) and 31(2) of Regulation 2017/2195: the merit order list keeps the total offered
    volume. -/
theorem totalVolume_meritOrder (l : List ElectricityBalancing.Bid) :
    ElectricityBalancing.totalVolume (ElectricityBalancing.meritOrder l) =
      ElectricityBalancing.totalVolume l := by
  induction l with
  | nil => rfl
  | cons b bs ih =>
    simp only [ElectricityBalancing.meritOrder, List.foldr] at *
    rw [totalVolume_insertBid, ih]
    rfl

/-- Art. 21(2): the TSO may activate assistance for active power from balancing service
    providers or SGUs (Art. 21(1)(a), (b)) only if its need covers all available balancing
    energy bids, so that all of them are activated. -/
def bspSguAssistanceAllowed (needMw : Nat) (bids : List ElectricityBalancing.Bid) : Bool :=
  decide (ElectricityBalancing.totalVolume bids ≤ needMw)

/-- Art. 21(2), with Art. 29(1) of Regulation 2017/2195: when BSP and SGU assistance is allowed,
    the balancing activation on the common merit order list has used every available bid. -/
theorem assistance_after_all_bids (need : Nat) (bids : List ElectricityBalancing.Bid)
    (h : bspSguAssistanceAllowed need bids = true) :
    ElectricityBalancing.totalVolume
        (ElectricityBalancing.activate need (ElectricityBalancing.meritOrder bids)) =
      ElectricityBalancing.totalVolume bids := by
  simp only [bspSguAssistanceAllowed, decide_eq_true_eq] at h
  rw [ElectricityBalancing.activated_volume, totalVolume_meritOrder]
  omega

/-- Art. 27(6): the strategy of re-energisation. -/
inductive Strategy where
  /-- Art. 3(7): top-down, with the assistance of other TSOs. -/
  | topDown
  /-- Art. 3(8): bottom-up, without the assistance of other TSOs. -/
  | bottomUp
deriving DecidableEq, Repr

/-- Art. 27(6): the requested TSOs support a top-down re-energisation unless it would lead their
    systems to the emergency or blackout state; in that case the requesting TSO re-energises
    bottom-up. -/
def strategyApplied (requested : Strategy) (supportWouldEndanger : Bool) : Strategy :=
  match requested with
  | .topDown => if supportWouldEndanger then .bottomUp else .topDown
  | .bottomUp => .bottomUp

/-! ## Under-frequency and demand disconnection (Arts. 15, 18, 22 and the Annex) -/

/-- Annex: the parameters of the automatic low frequency demand disconnection scheme of a
    synchronous area. Frequencies in mHz, demand in basis points of the total load at national
    level. -/
structure LfddParameters where
  /-- Starting mandatory level, lowest admissible frequency. -/
  startFreqLow : Nat
  /-- Starting mandatory level, highest admissible frequency. -/
  startFreqHigh : Nat
  /-- Starting mandatory level, demand to be disconnected. -/
  startDemand : Nat
  /-- Final mandatory level, frequency. -/
  finalFreq : Nat
  /-- Final mandatory level, cumulative demand to be disconnected. -/
  finalDemand : Nat
  /-- Implementation range, plus or minus, for a given frequency. -/
  range : Nat
  /-- Minimum number of steps to reach the final mandatory level. -/
  minSteps : Nat
  /-- Maximum demand disconnection for each step. -/
  maxStep : Nat
deriving DecidableEq, Repr

/-- Annex: the values for each synchronous area; none for the Baltic area, which has no column
    (see the module docstring). -/
def annex : SynchronousArea → Option LfddParameters
  | .continentalEurope => some ⟨49000, 49000, 500, 48000, 4500, 700, 6, 1000⟩
  | .nordic => some ⟨48700, 48800, 500, 48000, 3000, 1000, 2, 1500⟩
  | .greatBritain => some ⟨48800, 48800, 500, 48000, 5000, 1000, 4, 1000⟩
  | .irelandNorthernIreland => some ⟨48850, 48850, 600, 48500, 6000, 700, 6, 1200⟩
  | .baltic => none

/-- Annex: in every synchronous area with values, the final level lies below the starting level
    in frequency and above it in demand, even at the lower end of the implementation range, and
    the minimum number of maximal steps can reach that lower end. -/
theorem annex_consistent (a : SynchronousArea) (p : LfddParameters) (h : annex a = some p) :
    p.finalFreq < p.startFreqLow ∧ p.startFreqLow ≤ p.startFreqHigh ∧
    p.startDemand < p.finalDemand - p.range ∧
    p.finalDemand - p.range ≤ p.minSteps * p.maxStep := by
  cases a <;> simp [annex] at h <;> subst h <;> decide

/-- Annex and Art. 127 of Regulation (EU) 2017/1485: every starting frequency of the scheme is
    outside the standard frequency range for any deviation below 1 Hz, so the scheme never
    disconnects demand while the frequency is in the standard range. -/
theorem start_outside_standard_range (a : SynchronousArea) (p : LfddParameters)
    (h : annex a = some p) (f d : Nat) (hf : f ≤ p.startFreqHigh) (hd : d < 1000) :
    SystemOperation2017.inStandardRange f d = false := by
  have hs : p.startFreqHigh ≤ 49000 := by cases a <;> simp [annex] at h <;> subst h <;> decide
  unfold SystemOperation2017.inStandardRange SystemOperation2017.nominalFrequencyMhz
  simp only [decide_eq_false_iff_not]
  omega

/-- Art. 15(5): one step of the scheme, a frequency and the netted demand disconnected there. -/
structure Step where
  /-- The frequency of the step, in mHz. -/
  freq : Nat
  /-- The netted demand disconnected at this step, in basis points of the total load. -/
  amount : Nat
deriving DecidableEq, Repr

/-- Art. 15(5): a scheme designed by a TSO: its starting frequency and its steps. -/
structure LfddScheme where
  /-- The starting frequency chosen within the Annex values, in mHz. -/
  startFreq : Nat
  /-- The steps, in any order. -/
  steps : List Step
deriving DecidableEq, Repr

/-- Art. 15(5): the cumulative netted demand disconnected once the frequency has fallen to `f`:
    every step set at `f` or above has operated. -/
def cumulativeAt (steps : List Step) (f : Nat) : Nat :=
  (steps.filter (fun s => decide (f ≤ s.freq))).foldr (fun s acc => s.amount + acc) 0

/-- Art. 15(5): the mandatory steps, between the final and the starting frequency and
    disconnecting some demand (a step disconnecting nothing is not a step). -/
def mandatorySteps (p : LfddParameters) (sc : LfddScheme) : List Step :=
  sc.steps.filter (fun s =>
    decide (p.finalFreq ≤ s.freq ∧ s.freq ≤ sc.startFreq ∧ 0 < s.amount))

/-- Art. 15(5): at frequency `f`, the cumulative disconnection is within the implementation range
    around the target obtained by linear interpolation between the starting and the final
    mandatory levels (compared after multiplying by the frequency span, so without rounding),
    and is not below the starting level. -/
def withinRange (p : LfddParameters) (startFreq cum f : Nat) : Bool :=
  let span := startFreq - p.finalFreq
  let target := p.startDemand * span + (p.finalDemand - p.startDemand) * (startFreq - f)
  decide (target ≤ cum * span + p.range * span) &&
    decide (cum * span ≤ target + p.range * span) &&
    decide (p.startDemand ≤ cum)

/-- Art. 15(5) and the Annex: the scheme complies when its starting frequency is within the
    Annex values, it has at least the minimum number of mandatory steps, no mandatory step is
    larger than the maximum, and the implementation range and starting floor hold at the
    starting frequency, at the final frequency and at each mandatory step. -/
def LfddScheme.compliant (p : LfddParameters) (sc : LfddScheme) : Bool :=
  let ms := mandatorySteps p sc
  let checkpoints := sc.startFreq :: p.finalFreq :: ms.map (·.freq)
  decide (p.startFreqLow ≤ sc.startFreq ∧ sc.startFreq ≤ p.startFreqHigh) &&
    decide (p.minSteps ≤ ms.length) && ms.all (fun s => decide (s.amount ≤ p.maxStep)) &&
    checkpoints.all (fun f => withinRange p sc.startFreq (cumulativeAt sc.steps f) f)

/-- Art. 15(5) and the Annex: a compliant scheme disconnects at least the starting level at the
    starting frequency. -/
theorem compliant_start_floor (p : LfddParameters) (sc : LfddScheme) (h : sc.compliant p = true) :
    p.startDemand ≤ cumulativeAt sc.steps sc.startFreq := by
  simp only [LfddScheme.compliant, Bool.and_eq_true, List.all_cons, withinRange,
    decide_eq_true_eq] at h
  exact h.2.1.2

/-- Art. 15(5) and the Annex: a compliant scheme has at least the minimum number of steps. -/
theorem compliant_min_steps (p : LfddParameters) (sc : LfddScheme) (h : sc.compliant p = true) :
    p.minSteps ≤ (mandatorySteps p sc).length := by
  simp only [LfddScheme.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 15(4): the frequency threshold for automatic switching or disconnection of energy
    storage units acting as load is at or below the emergency state limit of Art. 18(3) of
    Regulation (EU) 2017/1485 and above the starting mandatory level frequency of the Annex. -/
def storageThresholdLawful (threshold emergencyLimit startFreq : Nat) : Bool :=
  decide (threshold ≤ emergencyLimit ∧ startFreq < threshold)

/-- Art. 15(8)(a): disconnection based on frequency gradient is activated only while the
    deviation exceeds the maximum steady state deviation, the gradient exceeds that of the
    reference incident, and the frequency has not yet reached the starting level. -/
def gradientActivationAllowed (deviation maxSteadyDeviation gradient referenceGradient freq
    startFreq : Nat) (necessaryAndJustified : Bool) : Bool :=
  decide (maxSteadyDeviation < deviation ∧ referenceGradient < gradient ∧ startFreq < freq) &&
    necessaryAndJustified

/-- Art. 15(11): additional system protection schemes for a faster restoration may only be
    triggered at or below the frequency of the final mandatory level. -/
def additionalSchemeLawful (p : LfddParameters) (triggerFreq : Nat) (deterioratesFrequency : Bool) :
    Bool :=
  decide (triggerFreq ≤ p.finalFreq) && !deterioratesFrequency

/-- Art. 18(1)(a), (b): the frequency deviation management procedure decreases generation less
    than load in an under-frequency event and more than load in an over-frequency event. -/
def frequencyProcedureOk (underFrequency : Bool) (generationDecrease loadDecrease : Nat) : Bool :=
  if underFrequency then decide (generationDecrease < loadDecrease)
  else decide (loadDecrease < generationDecrease)

/-- Art. 18(1): a pair of decreases correct for an under-frequency event is wrong for an
    over-frequency event. -/
theorem frequency_procedure_exclusive (g l : Nat) (h : frequencyProcedureOk true g l = true) :
    frequencyProcedureOk false g l = false := by
  simp [frequencyProcedureOk] at *
  omega

/-- Art. 22(2): manual demand disconnection is activated to resolve overloads or under voltage,
    or where assistance for active power under Art. 21 was requested but is insufficient to
    maintain adequacy, with a risk of frequency deterioration. -/
def manualDisconnectionGround (overloadOrUndervoltage assistanceInsufficientWithRisk : Bool) :
    Bool :=
  overloadOrUndervoltage || assistanceInsufficientWithRisk

/-! ## Frequency leader and resynchronisation leader (Arts. 29, 33) -/

/-- The first element of a list with the largest value of `f` (earlier wins ties). -/
def argmaxBy {α : Type} (f : α → Nat) : List α → Option α
  | [] => none
  | x :: xs =>
    match argmaxBy f xs with
    | none => some x
    | some y => if f y ≤ f x then some x else some y

/-- `argmaxBy` finds nothing only in the empty list. -/
theorem argmaxBy_none {α : Type} (f : α → Nat) (l : List α) (h : argmaxBy f l = none) :
    l = [] := by
  cases l with
  | nil => rfl
  | cons a as =>
    simp only [argmaxBy] at h
    cases hr : argmaxBy f as with
    | none => rw [hr] at h; simp at h
    | some z =>
      rw [hr] at h
      simp only at h
      split at h <;> simp at h

/-- The element chosen by `argmaxBy` is in the list. -/
theorem argmaxBy_mem {α : Type} (f : α → Nat) :
    ∀ (l : List α) (y : α), argmaxBy f l = some y → y ∈ l := by
  intro l
  induction l with
  | nil => intro y h; simp [argmaxBy] at h
  | cons a as ih =>
    intro y h
    simp only [argmaxBy] at h
    cases hr : argmaxBy f as with
    | none => rw [hr] at h; simp at h; simp [h]
    | some z =>
      rw [hr] at h
      simp only at h
      split at h
      · simp at h; simp [h]
      · simp at h; subst h; exact List.mem_cons_of_mem _ (ih _ hr)

/-- The element chosen by `argmaxBy` has the largest value. -/
theorem argmaxBy_max {α : Type} (f : α → Nat) :
    ∀ (l : List α) (y : α), argmaxBy f l = some y → ∀ x ∈ l, f x ≤ f y := by
  intro l
  induction l with
  | nil => intro y h; simp [argmaxBy] at h
  | cons a as ih =>
    intro y h x hx
    simp only [argmaxBy] at h
    cases hr : argmaxBy f as with
    | none =>
      rw [hr] at h
      have := argmaxBy_none f as hr
      subst this
      simp at h hx
      subst h hx
      exact Nat.le_refl _
    | some z =>
      rw [hr] at h
      simp only at h
      have hz := ih z hr
      split at h
      · rename_i hle
        simp at h
        subst h
        simp at hx
        rcases hx with hx | hx
        · subst hx; exact Nat.le_refl _
        · exact Nat.le_trans (hz x hx) hle
      · rename_i hle
        simp at h
        subst h
        simp at hx
        rcases hx with hx | hx
        · subst hx; omega
        · exact hz x hx

/-- Art. 29(3): a TSO with its real-time estimated K-factor (MW/Hz). -/
structure KFactor where
  /-- The TSO (an identifier). -/
  tso : Nat
  /-- The real-time estimated K-factor. -/
  kFactor : Nat
deriving DecidableEq, Repr

/-- Art. 29(1), (2): a frequency leader is appointed during system restoration when the
    synchronous area is split, or when it is not split but the frequency exceeds the alert
    state limits of Art. 18(2) of Regulation (EU) 2017/1485. -/
def frequencyLeaderNeeded (s : SystemState) (split outsideAlertLimits : Bool) : Bool :=
  s == .restoration && (split || outsideAlertLimits)

/-- Art. 29(3), (4): the frequency leader is the TSO with the highest real-time estimated
    K-factor, unless the TSOs agree on another one (or on a predetermined one). -/
def frequencyLeader (agreed : Option Nat) (tsos : List KFactor) : Option Nat :=
  match agreed with
  | some t => some t
  | none => (argmaxBy (·.kFactor) tsos).map (·.tso)

/-- Art. 29(3): without agreement, no TSO of the region has a higher K-factor than the leader. -/
theorem frequencyLeader_highest (tsos : List KFactor) (k : KFactor)
    (h : argmaxBy (·.kFactor) tsos = some k) (x : KFactor) (hx : x ∈ tsos) :
    x.kFactor ≤ k.kFactor ∧ frequencyLeader none tsos = some k.tso := by
  refine ⟨argmaxBy_max (·.kFactor) tsos k h x hx, ?_⟩
  simp [frequencyLeader, h]

/-- Art. 33(2): a candidate for resynchronisation leader of two synchronised regions. -/
structure ResyncCandidate where
  /-- The TSO (an identifier). -/
  tso : Nat
  /-- Point (a): a substation with a parallel switching device on the border in operation. -/
  parallelSwitching : Bool
  /-- Point (b): access to the frequency measurements of both regions. -/
  frequencyAccess : Bool
  /-- Point (c): access to the voltage measurements at the potential resynchronisation points. -/
  voltageAccess : Bool
  /-- Point (d): able to control the voltage of the potential resynchronisation points. -/
  voltageControl : Bool
  /-- Art. 33(3): its number of potential resynchronisation points between the two regions. -/
  points : Nat
deriving DecidableEq, Repr

/-- Art. 33(2): the four cumulative criteria. -/
def ResyncCandidate.eligible (c : ResyncCandidate) : Bool :=
  c.parallelSwitching && c.frequencyAccess && c.voltageAccess && c.voltageControl

/-- Art. 33(2), (3): the resynchronisation leader is the eligible TSO with the most potential
    resynchronisation points, unless the two frequency leaders agree on another TSO. -/
def resyncLeader (agreed : Option Nat) (cands : List ResyncCandidate) : Option Nat :=
  match agreed with
  | some t => some t
  | none => (argmaxBy (·.points) (cands.filter (·.eligible))).map (·.tso)

/-- Art. 33(2), (3): without agreement, the leader meets the four criteria and no eligible
    candidate has more potential resynchronisation points. -/
theorem resyncLeader_spec (cands : List ResyncCandidate) (c : ResyncCandidate)
    (h : argmaxBy (·.points) (cands.filter (·.eligible)) = some c) :
    c.eligible = true ∧ (∀ x ∈ cands, x.eligible = true → x.points ≤ c.points) := by
  refine ⟨?_, ?_⟩
  · have := argmaxBy_mem _ _ c h
    simp only [List.mem_filter] at this
    exact this.2
  · intro x hx he
    exact argmaxBy_max (·.points) _ c h x (List.mem_filter.mpr ⟨hx, he⟩)

/-! ## Market interactions (Arts. 35 to 39) -/

/-- Art. 35(1): the facts relevant to a suspension of market activities. -/
structure SuspensionFacts where
  /-- The system state of the TSO's transmission system (Art. 18 of Regulation 2017/1485). -/
  state : SystemState
  /-- Point (b): the TSO has exhausted all options provided by the market. -/
  marketOptionsExhausted : Bool
  /-- Point (b): continuing market activities would deteriorate a condition of Art. 18(3) of
      Regulation 2017/1485. -/
  continuationDeteriorates : Bool
  /-- Point (c): continuing would significantly decrease the effectiveness of restoration to
      the normal or alert state. -/
  continuationImpairsRestoration : Bool
  /-- Point (d): the tools and communication means to facilitate market activities are
      available. -/
  marketToolsAvailable : Bool
deriving DecidableEq, Repr

/-- Art. 35(1): the four alternative grounds for a temporary suspension of market activities. -/
def SuspensionFacts.groundExists (f : SuspensionFacts) : Bool :=
  f.state == .blackout ||
    (f.state == .emergency && f.marketOptionsExhausted && f.continuationDeteriorates) ||
    f.continuationImpairsRestoration || !f.marketToolsAvailable

/-- Art. 35(1)(a): a blackout always allows the suspension. -/
theorem blackout_allows_suspension (f : SuspensionFacts) (h : f.state = .blackout) :
    f.groundExists = true := by
  simp [SuspensionFacts.groundExists, h]

/-- Art. 35(1)(b): in the emergency state with market options left, and with working tools and
    no impairment of restoration, the market activities continue. -/
theorem market_options_left_no_suspension (d : Bool) :
    SuspensionFacts.groundExists ⟨.emergency, false, d, false, true⟩ = false := by
  cases d <;> rfl

/-- Art. 35(2): the market activities that may be suspended. -/
inductive MarketActivity where
  /-- Point (a): provision of cross-zonal capacity for the affected market time units. -/
  | crossZonalCapacity
  /-- Point (b): submission of balancing capacity and balancing energy bids by BSPs. -/
  | balancingBids
  /-- Point (c): provision of a balanced day-ahead position by BRPs, where required. -/
  | balancedPosition
  /-- Point (d): modifications of the position of BRPs. -/
  | positionModifications
  /-- Point (e): schedules under Art. 111(1) and (2) of Regulation 2017/1485. -/
  | schedules
  /-- Point (f): other activities whose suspension is necessary to preserve or restore the
      system. -/
  | other
deriving DecidableEq, Repr

/-- Arts. 35(2)(b) and 24(3) of Regulation 2017/2195: a BSP may submit or update a balancing
    energy bid only before the gate closure time and only while that activity is not
    suspended. -/
def bspBidSubmissionAllowed (suspended : List MarketActivity)
    (minutesBeforeRealTime begctMinutes : Nat) : Bool :=
  !(suspended.contains .balancingBids) &&
    ElectricityBalancing.bidUpdateAllowed minutesBeforeRealTime begctMinutes

/-- Art. 35(2)(b): without a suspension of the balancing bids, the gate closure rule of the
    balancing guideline applies unchanged. -/
theorem bid_rule_unchanged (suspended : List MarketActivity)
    (h : suspended.contains .balancingBids = false) (m g : Nat) :
    bspBidSubmissionAllowed suspended m g = ElectricityBalancing.bidUpdateAllowed m g := by
  simp only [bspBidSubmissionAllowed, h, Bool.not_false, Bool.true_and]

/-- Art. 35(2)(b): once the balancing bids are suspended, no bid can be submitted at all. -/
theorem suspended_no_bid (m g : Nat) :
    bspBidSubmissionAllowed [.balancingBids] m g = false := by
  simp [bspBidSubmissionAllowed]

/-- Art. 37(1): the TSO launches the restoration of market activities when the triggering
    situation has ended and no other ground of Art. 35(1) applies, and the entities of
    Art. 38(2) have been informed in advance. -/
def restorationOfMarketLaunched (f : SuspensionFacts) (entitiesInformed : Bool) : Bool :=
  !f.groundExists && entitiesInformed

/-- Arts. 35(1) and 37(1): restoring the market and keeping it suspended are exclusive: no
    suspension ground remains when the restoration is launched. -/
theorem restoration_excludes_suspension (f : SuspensionFacts) (i : Bool)
    (h : restorationOfMarketLaunched f i = true) : f.groundExists = false := by
  simp only [restorationOfMarketLaunched, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.1

/-- Art. 37(5): the NEMOs of a part of the coupled area back in the normal or alert state may
    run a partial market coupling once the TSO has restored the capacity calculation process. -/
def partialCouplingAllowed (partState : SystemState) (capacityCalculationRestored : Bool) : Bool :=
  (partState == .normal || partState == .alert) && capacityCalculationRestored

/-- Art. 37(4): the options for updating cross-zonal capacities after a suspension, the most
    feasible and efficient being used for each market time unit. -/
inductive CapacityUpdate where
  /-- Point (a): the latest capacities from the coordinated capacity calculator. -/
  | latestCalculated
  /-- Point (b): the regional capacity calculation of Arts. 29 and 30 of Regulation 2015/1222. -/
  | regionalCalculation
  /-- Point (c): capacities based on the actual physical network conditions. -/
  | physicalConditions
deriving DecidableEq, Repr

/-- Art. 39(1): the settlement of a BRP's imbalance in an imbalance settlement period during a
    suspension, under the scheme the approved rules provide; the TSO may propose the same rules
    as for normal operation, here the single or dual pricing of Regulation 2017/2195. -/
def suspensionSettlement (rules : ElectricityBalancing.PricingScheme) (imb : Int) : Int :=
  ElectricityBalancing.imbalanceSettlement rules imb

/-- Art. 39(3)(d), with Arts. 2(8) and 49 of Regulation 2017/2195: under rules equal to the
    normal ones, a BRP whose BSP delivered exactly the energy the TSO requested on top of its
    schedule pays nothing, so it suffers no penalty for executing the TSO's request. -/
theorem no_penalty_for_requested_action (rules : ElectricityBalancing.PricingScheme)
    (position e : Int) :
    suspensionSettlement rules
      (ElectricityBalancing.imbalance (position + e) position
        (ElectricityBalancing.imbalanceAdjustment e)) = 0 := by
  rw [ElectricityBalancing.delivered_balancing_energy_neutral]
  simp [suspensionSettlement, ElectricityBalancing.imbalanceSettlement,
    ElectricityBalancing.settlementAmount]

/-! ## Communication systems, tools and facilities (Arts. 41, 42) -/

/-- Art. 41(1): the minimum backup power duration of voice communication systems, in hours. -/
def communicationBackupHours : Nat := 24

/-- Art. 41(1): the voice communication system holds for at least 24 hours without external
    supply, or the higher minimum a Member State requires. -/
def voiceBackupLawful (hours nationalMinimum : Nat) : Bool :=
  decide (max communicationBackupHours nationalMinimum ≤ hours)

/-- Art. 41(1): a national minimum may raise, never lower, the 24 hours. -/
theorem national_minimum_only_raises (h n : Nat) (hl : voiceBackupLawful h n = true) :
    24 ≤ h := by
  simp only [voiceBackupLawful, communicationBackupHours] at hl
  exact Nat.le_trans (Nat.le_max_left 24 n) (of_decide_eq_true hl)

/-- Arts. 41(1), (4): the parties that must have a voice communication system. -/
inductive CommunicationParty where
  /-- A TSO. -/
  | tso
  /-- A DSO identified under Art. 23(4)(b). -/
  | dso
  /-- An SGU identified under Art. 23(4)(c), with the type of its power generating module if it
      is one (Regulation 2016/631). -/
  | sgu (moduleType : Option ModuleType)
  /-- A restoration service provider, with the type of its power generating module if any. -/
  | restorationProvider (moduleType : Option ModuleType)
deriving DecidableEq, Repr

/-- Art. 41(4): SGUs that are type B power generating modules and restoration service providers
    that are type A or B power generating modules may have only a data communication system,
    if agreed with the TSO. -/
def dataOnlyAllowed (p : CommunicationParty) (agreedWithTso : Bool) : Bool :=
  agreedWithTso &&
    match p with
    | .sgu (some .B) => true
    | .restorationProvider (some .A) | .restorationProvider (some .B) => true
    | _ => false

/-- Art. 41(4): TSOs and DSOs always need a voice communication system. -/
theorem operators_need_voice (a : Bool) :
    dataOnlyAllowed .tso a = false ∧ dataOnlyAllowed .dso a = false := by
  cases a <;> decide

/-- Art. 42(1) to (3): critical tools and facilities and the backup control room power last at
    least 24 hours after loss of primary power supply. -/
def toolsBackupLawful (hours : Nat) : Bool := decide (24 ≤ hours)

/-- Art. 42(4): functions move to the backup control room within at most three hours. -/
def transferLawful (minutes : Nat) : Bool := decide (minutes ≤ 180)

/-- Art. 42(5): essential substations stay operational for at least 24 hours after loss of
    primary power supply; in Ireland and Northern Ireland or Latvia a lower duration approved by
    the competent authority on proposal of the TSO is enough. -/
def substationBackupLawful (hours : Nat) (irelandOrLatvia approvedLower : Bool) : Bool :=
  decide (24 ≤ hours) || (irelandOrLatvia && approvedLower)

/-- Arts. 41, 42(1) and 55: whether the 24-hour communication backup is legally required on a
    date (deferred to 18 December 2022). -/
def communicationBackupRequired (d : Date) : Bool := applies 41 1 d

/-! ## Testing and review (Arts. 43 to 51) -/

/-- Arts. 44 to 51: the compliance tests and reviews. -/
inductive Test where
  /-- Art. 44(1): black start capability test of a power generating module. -/
  | blackStartModule
  /-- Art. 44(2): tripping to houseload test. -/
  | houseload
  /-- Art. 45(1): demand modification test of a defence service provider. -/
  | demandModification
  /-- Art. 45(2): low frequency demand disconnection test of a defence service provider. -/
  | lfddDemandResponse
  /-- Art. 46: black start capability test of an HVDC system. -/
  | blackStartHvdc
  /-- Art. 47: test of low frequency demand disconnection relays. -/
  | lfddRelays
  /-- Art. 48(1): test of the communication systems. -/
  | communication
  /-- Art. 48(2): test of the backup power supply of the communication systems. -/
  | communicationBackup
  /-- Art. 49(1): test of the power sources of the main and backup control rooms. -/
  | controlRoomPower
  /-- Art. 49(2): test of the critical tools and facilities. -/
  | criticalTools
  /-- Art. 49(3): test of the backup power of essential substations. -/
  | substationBackup
  /-- Art. 49(4): test of the transfer to the backup control room. -/
  | controlRoomTransfer
  /-- Art. 50(1): yearly update of the DSO communication on demand disconnection settings. -/
  | lfddCommunicationUpdate
  /-- Art. 50(3): review of the complete system defence plan. -/
  | defencePlanReview
  /-- Art. 51(1): computer simulation tests of the restoration plan. -/
  | restorationSimulation
  /-- Art. 51(3): review of the restoration plan. -/
  | restorationPlanReview
deriving DecidableEq, Repr

/-- Arts. 44 to 51: the maximum interval between two tests, in years; `none` where the test is
    only event driven (Art. 44(2)) or the period is set at national level (Arts. 45(2), 47). -/
def Test.intervalYears : Test → Option Nat
  | .blackStartModule | .blackStartHvdc | .criticalTools => some 3
  | .demandModification | .communication | .controlRoomPower | .controlRoomTransfer
  | .lfddCommunicationUpdate => some 1
  | .communicationBackup | .substationBackup | .defencePlanReview | .restorationSimulation
  | .restorationPlanReview => some 5
  | .houseload | .lfddDemandResponse | .lfddRelays => none

/-- Arts. 44 to 51: the latest date of the next test after one carried out on `last`. -/
def Test.nextDue (t : Test) (last : Date) : Option Date :=
  t.intervalYears.map (fun y => last.addMonths (12 * y))

/-- Arts. 44 to 51: no periodic test or review may wait more than five years. -/
theorem interval_at_most_five (t : Test) (y : Nat) (h : t.intervalYears = some y) : y ≤ 5 := by
  cases t <;> simp [Test.intervalYears] at h <;> omega

/-- Art. 48(1), (2): communication systems are tested every year, their backup power every
    five years. -/
theorem communication_tested_more_often :
    Test.communication.intervalYears = some 1 ∧ Test.communicationBackup.intervalYears = some 5 :=
  ⟨rfl, rfl⟩

/-- Arts. 44(2) and 45(1): event driven tests: after a change of equipment affecting houseload
    operation or two consecutive unsuccessful trippings in real operation (houseload), or after
    two consecutive unsuccessful responses in real operation (demand modification). -/
def Test.eventTriggered (t : Test) (equipmentChanged : Bool) (consecutiveFailures : Nat) : Bool :=
  match t with
  | .houseload => equipmentChanged || decide (2 ≤ consecutiveFailures)
  | .demandModification => decide (2 ≤ consecutiveFailures)
  | _ => false

/-- Arts. 44 to 51 and 43(5): a test is due on date `d` when its periodic deadline has passed,
    when an event triggers it, or when the last test failed (it must be repeated until it
    succeeds). -/
def Test.due (t : Test) (last d : Date) (lastSucceeded equipmentChanged : Bool)
    (consecutiveFailures : Nat) : Bool :=
  !lastSucceeded || t.eventTriggered equipmentChanged consecutiveFailures ||
    match t.nextDue last with
    | some n => decide (n ≤ d)
    | none => false

/-- Art. 43(5): a failed test is always due again. -/
theorem failed_test_due (t : Test) (l d : Date) (e : Bool) (k : Nat) :
    t.due l d false e k = true := by
  simp [Test.due]

end EuLaw.Energy.EmergencyRestoration
