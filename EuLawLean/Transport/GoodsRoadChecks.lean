import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Administrative checks on the transport of dangerous goods by road

[Directive (EU) 2022/1999, OJ L 274, 24 October 2022](https://eur-lex.europa.eu/eli/dir/2022/1999/oj/eng),
[consolidation of 24 June 2026](https://eur-lex.europa.eu/eli/dir/2022/1999/2026-06-24/eng),
CELEX 02022L1999-20260624. [Decision 2024/1254, Art. 3](https://eur-lex.europa.eu/eli/dec/2024/1254/oj/eng)
changed reporting for data from 2024, while [Delegated Directive 2025/1801, Arts. 1-3](https://eur-lex.europa.eu/eli/dir_del/2025/1801/oj/eng)
replaced Annexes I and II with effect from 24 June 2026. CELLAR lists Croatian corrigenda to
the codification and to the delegated directive; neither changes the English text. COM(2023)
592 led to the adopted Decision 2024/1254.

This model concerns decisions by competent authorities, cooperation and reporting. Goods
classification under ADR, individual risk determinations, applicable sanctions, safety and
proportionality findings are evidence supplied in each case. The legal checklist is identified
by its applicable edition. The model does not reproduce inspection techniques, goods-specific
requirements or national penalty scales.
-/

namespace EuLaw.Transport.GoodsRoadChecks

open EuLaw.Time EuLaw.Institutions

/-- Art. 14: twentieth day following publication on 24 October 2022. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce ⟨2022, 10, 24⟩ (some .twentiethDay)

/-- Art. 9 and Decision 2024/1254 Art. 5: entry into force of the change to reporting. -/
def reportingAmendmentInForce : Date := OfficialJournal.entryIntoForce ⟨2024, 4, 30⟩ (some .twentiethDay)

/-- Arts. 4-6 and 2025/1801 Art. 2: publication of national measures by 23 June 2026,
application from the following day. The delegated directive entered into force on 2 November 2025. -/
def revisedAnnexesApply : Date := ⟨2026, 6, 24⟩

/-- Art. 4(1), Annexes I and II: selection by the date of the control, independently of
the year in which the resulting statistical report must be sent to the Commission. -/
inductive Edition where
  | codification | revised2026
  deriving DecidableEq, Repr

/-- Arts. 4-6: earlier checks under Directive 95/50/EC are outside this version selector. -/
def editionOn (day : Date) : Option Edition :=
  if ¬ day.Valid ∨ day < entryIntoForce then none
  else some (if day < revisedAnnexesApply then .codification else .revised2026)

/-- Art. 2(a): road motor vehicle including any trailers, irrespective of whether the
motor vehicle is complete. Use its own wheel count and maximum design speed in km/h.
The exclusions apply independently of those two numeric limits. -/
structure Vehicle where
  intendedForRoad : Bool
  motorVehicleWheels : Nat
  maxDesignKmh : Rat
  railAgriculturalForestryTractorOrMobileMachinery : Bool := false
  deriving Repr

/-- Art. 2(a): four wheels suffices, exactly 25 km/h does not. -/
def Vehicle.qualified (v : Vehicle) : Bool :=
  v.intendedForRoad && !v.railAgriculturalForestryTractorOrMobileMachinery &&
    decide (4 ≤ v.motorVehicleWheels) && decide (25 < v.maxDesignKmh)

/-- Art. 1, Art. 2(b),(c),(e): a transport operation wholly or partly on public roads in
the State includes its covered loading and unloading, without determining civil liability.
Goods within the relevant ADR/Directive 2008/68/EC definition and a safety check by the
competent authority are findings. Any nationality or third-country registration may qualify. -/
structure Operation where
  vehicle : Vehicle
  inTerritoryOrEnteringFromThirdCountry : Bool
  publicRoadInStateForSomePart : Bool
  coveredGoods : Bool
  officialCheckForTransportSafety : Bool := true
  armedForcesVehicleOrUnderTheirResponsibility : Bool := false
  deriving Repr

/-- Art. 1(1)-(2): out-of-scope vehicles can still be checked under national powers exercised
consistently with Union law. Here the question is whether *this* Directive governs the control. -/
def Operation.covered (o : Operation) : Bool :=
  o.vehicle.qualified && o.inTerritoryOrEnteringFromThirdCountry && o.publicRoadInStateForSomePart &&
    o.coveredGoods && o.officialCheckForTransportSafety && !o.armedForcesVehicleOrUnderTheirResponsibility

/-- Art. 2(d): an undertaking may carry, load, unload or cause carriage, or temporarily
store, collect, package or take delivery in a transport operation. The EU establishment and
relevant activity are material; legal personality, public ownership and profit are immaterial. -/
def undertakingInScope (locatedInUnion relevantActivity : Bool) : Bool := locatedInUnion && relevantActivity

/-- Art. 3(1), Art. 4(2): representativeness is a factual assessment. The Directive sets no
uniform minimum percentage of consignments. Random checks must cover as much of the road
network as possible; the third finding includes what is reasonably feasible. -/
def programmeComplies (representativeProportion random extensiveSoFarAsPossible : Bool) : Bool :=
  representativeProportion && random && extensiveSoFarAsPossible

/-- Art. 3(2), [Reg. 1100/2008, Art. 3](https://eur-lex.europa.eu/eli/reg/2008/1100/oj/eng)
and [Reg. 3912/92, Arts. 1-2](https://eur-lex.europa.eu/eli/reg/1992/3912/oj/eng):
internal frontiers are not a basis for a frontier control. A normal non-discriminatory
control in the territory is possible. External-entry authorisation controls are preserved
where necessary for third-country vehicles. These are distinct from an internal-frontier
control merely because the same vehicle was registered outside the Union. -/
inductive ControlBasis where
  | normalThroughoutTerritory (nonDiscriminatory : Bool)
  | internalFrontierAsSuch
  | externalEntryAuthorisation (thirdCountryVehicle enteringFromThirdCountry necessary : Bool)
  deriving Repr

/-- Art. 3(2): compatibility of the basis for the control with the referenced frontier rules. -/
def ControlBasis.permitted : ControlBasis → Bool
  | .normalThroughoutTerritory nonDiscriminatory => nonDiscriminatory
  | .internalFrontierAsSuch => false
  | .externalEntryAuthorisation thirdVehicle entering necessary => thirdVehicle && entering && necessary

/-- Art. 4(1): acceptable evidence to hand to the driver. A result certificate must come
from the authority that carried out the check. It substitutes for the driver's copy only;
the competent authority must still use the applicable Annex I checklist. -/
inductive DriverRecord where
  | copyOfChecklist | resultsCertificateByCheckingAuthority | otherOrMissing
  deriving DecidableEq, Repr

/-- Art. 4(1),(3)-(5): safe site permits rectification or immobilisation if deemed appropriate,
on site or at a designated place. Optional sampling requires appropriateness, absence of a
safety hazard and a recognised laboratory. No fixed duration replaces the reasonable-time test. -/
structure RoadsideFile where
  checklistUsed : Option Edition
  handedToDriver : DriverRecord
  suitableSafeSite : Bool
  reasonableDuration : Bool
  samplesTaken : Bool := false
  samplingAppropriateSafeAndRecognisedLaboratory : Bool := false
  deriving Repr

/-- Art. 4: a compliant file for this authority and date. None means this version or
Directive does not govern the check. Receipt is to be presented upon request and may simplify
a later check; it gives no immunity from a later or more detailed check. -/
def RoadsideFile.compliant (f : RoadsideFile) (o : Operation) (day : Date) : Option Bool := do
  guard o.covered
  let edition ← editionOn day
  return f.checklistUsed == some edition && f.handedToDriver != .otherOrMissing &&
    f.suitableSafeSite && f.reasonableDuration && (!f.samplesTaken || f.samplingAppropriateSafeAndRecognisedLaboratory)

/-- Art. 4(1): the driver's duty following receipt, assessed on a subsequent request. -/
def driverPresentationMet (recordReceived presentationRequested presented : Bool) : Bool :=
  !recordReceived || !presentationRequested || presented

/-- Arts. 5-6, Annex II: categories assigned to individual findings by the enforcing
authority. Classification accounts for the circumstances. The list is non-exhaustive;
from 24 June 2026 the Annex expressly permits upgrades and downgrades. -/
inductive Risk where
  | categoryI | categoryII | categoryIII
  deriving DecidableEq, Repr

/-- Art. 9, Annexes II-III: only the highest assigned category of a transport unit counts
for risk statistics, irrespective of the order or number of findings. The unit counts again
in its corresponding nonconforming-unit column, not once for every finding. -/
def reportingRisk (findings : List Risk) : Option Risk :=
  if findings.contains .categoryI then some .categoryI
  else if findings.contains .categoryII then some .categoryII
  else if findings.contains .categoryIII then some .categoryIII else none

/-- Arts. 5-6 and Annex II: ordinary administrative response indicated by the revised
risk categories. The enforcing authority determines the appropriate measures in the case. -/
inductive NormalResponse where
  | immediateCorrectiveMeasure | rectifyHereIfFeasibleOrByEndOfOperation | laterRectification
  | appropriatePremisesMeasure
  deriving DecidableEq, Repr

/-- Arts. 5-6, Annex II as applicable from 24 June 2026: all three categories refer
separately to appropriate measures at premises. A category I finding normally leads to
immediate action at the roadside. It does not itself make immobilisation automatic. -/
def normalResponse2026 (roadside : Bool) (risk : Risk) : NormalResponse :=
  if !roadside then .appropriatePremisesMeasure else
    match risk with
    | .categoryI => .immediateCorrectiveMeasure
    | .categoryII => .rectifyHereIfFeasibleOrByEndOfOperation
    | .categoryIII => .laterRectification

/-- Arts. 5-6, Annex II: response selected using the edition that applied when the check
took place. The former Annex gives roadside guidance without an express premises-specific
category rule. For an earlier premises check, use Art. 6(2) (premisesDispositionMet below). In the older second category,
on-site correction is contemplated where both possible and appropriate. -/
def normalResponseOn (day : Date) (roadside : Bool) (risk : Risk) : Option NormalResponse := do
  let edition ← editionOn day
  guard (roadside || edition == .revised2026)
  return normalResponse2026 roadside risk

/-- Art. 5: available roadside measures on an established infringement. Immobilisation
requires conformity before continuation. Other appropriate measures and refusal of entry to
the Union where appropriate are alternatives. Other penalties can coexist with the measure. -/
inductive RoadsideMeasure where
  | immobiliseAtSiteOrDesignatedPlace | otherwiseAppropriate | refuseUnionEntry
  deriving DecidableEq, Repr

/-- Art. 5: the choice depends on the circumstances or safety requirements. A refusal of
entry additionally presupposes that the vehicle is seeking entry to the Union. -/
def roadsideMeasureAvailable (established circumstancesOrSafetyJustify seekingUnionEntry : Bool)
    (action : RoadsideMeasure) : Bool :=
  established && circumstancesOrSafetyJustify && (action != .refuseUnionEntry || seekingUnionEntry)

/-- Art. 5: continuation under an actual immobilisation and conformity requirement. -/
def mayContinueUnderOrder (orderInForce conformityRestored : Bool) : Bool := !orderInForce || conformityRestored

/-- Art. 6(1): preventive checks at an undertaking's premises and follow-up to a roadside
infringement jeopardising safety are independent grounds. -/
def premisesCheckAvailable (coveredUndertaking preventive roadsideInfringementJeopardisingSafety : Bool) : Bool :=
  coveredUndertaking && (preventive || roadsideInfringementJeopardisingSafety)

/-- Art. 6(2): where a breach has been established at the premises, require conformity before
the goods leave or another appropriate measure. -/
def premisesDispositionMet (established rectifiedBeforeDeparture otherAppropriateMeasure : Bool) : Bool :=
  !established || rectifiedBeforeDeparture || otherAppropriateMeasure

/-- Art. 7(2): the enforcing Member State, and the home of the actual non-resident offender.
For a vehicle this is its motor registration; for an undertaking it is its establishment.
Assess the two independently if both offended, notifying each relevant authority. The model
does not assign a third country the duties that these articles impose on Member States. -/
structure CrossBorderFinding where
  recordingState : MemberState
  homeOfOffender : Option MemberState
  serious : Bool
  repeated : Bool
  jeopardisesSafety : Bool
  deriving Repr

private def CrossBorderFinding.otherMemberState (f : CrossBorderFinding) : Option MemberState :=
  f.homeOfOffender.bind fun home => if home == f.recordingState then none else some home

/-- Art. 7(2), first subparagraph: mandatory report where a serious OR repeated established
infringement jeopardises safety and the responsible vehicle/undertaking is non-resident. -/
def CrossBorderFinding.mandatoryRecipient (f : CrossBorderFinding) : Option MemberState :=
  if (f.serious || f.repeated) && f.jeopardisesSafety then f.otherMemberState else none

/-- Art. 7(2), second subparagraph: the State recording serious or repeated infringements
may request appropriate measures from the registration/establishment State. This sentence
does not repeat the express safety finding in the separate mandatory reporting rule. -/
def CrossBorderFinding.mayRequestMeasuresFrom (f : CrossBorderFinding) : Option MemberState :=
  if f.serious || f.repeated then f.otherMemberState else none

/-- Art. 7(1)-(2): general mutual assistance; the registration/establishment authority
must notify the recording authority of measures actually taken regarding the transporter or
undertaking. A formal request is not a precondition for this return notification. -/
def CrossBorderFinding.measuresNotificationTo (f : CrossBorderFinding) (measuresTaken : Bool) : Option MemberState :=
  if (f.serious || f.repeated) && measuresTaken && f.otherMemberState.isSome then some f.recordingState else none

/-- Art. 8: the roadside findings concern a vehicle registered in *another Member State*.
A reasoned suspicion of serious or repeated infringements plus missing data preventing
detection triggers mutual clarification even before an infringement has been established. -/
def clarificationRequired (checking : MemberState) (registration : Option MemberState)
    (groundsForSeriousOrRepeated missingDataPreventDetection : Bool) : Bool :=
  registration.any (· != checking) && groundsForSeriousOrRepeated && missingDataPreventDetection

/-- Art. 8: the results of a premises check carried out to clarify that case must be sent to
the other Member States concerned. -/
def sendClarificationResults (clarificationCase premisesCheckForThatPurpose : Bool) : Bool :=
  clarificationCase && premisesCheckForThatPurpose

/-- Art. 9(1),(1a), Annex III: registration classes always refer to the towing motor
vehicle. A trailer registered elsewhere does not change the reporting column. -/
inductive Origin where
  | national | otherEU | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 9 and Annex III footnote 1: classification in the report of the checking State. -/
def registrationColumn (checking : MemberState) (motorRegistration : Option MemberState) : Origin :=
  match motorRegistration with
  | none => .thirdCountry
  | some member => if member == checking then .national else .otherEU

/-- Art. 9, Annex III: each actual reportable penalty is entered in its own type. The
single-most-serious rule applies to the risk count. -/
inductive Penalty where
  | caution | fine | other
  deriving DecidableEq, Repr

/-- Art. 9, Annex III: one checked transport unit, with all findings from this encounter.
An empty list denotes conformity under ADR. Allow any number of actual reportable penalties.
The unit is recorded as immobilised only where the authority actually imposed that measure. -/
structure UnitRecord where
  motorRegistration : Option MemberState
  findings : List Risk
  immobilised : Bool
  penalties : List Penalty
  deriving Repr

/-- Art. 9(1)(b)-(e),(1a)(a)-(d): a counted check and its duly recorded unit-level outcomes.
Input records cover checks of the reporting Member State based on the load and ADR, each
official check and each unit within it recorded once with its actual, valid calendar date. This allows check and unit totals to
be distinguished. The collection is the official complete annual population, not a sample. -/
structure CheckRecord where
  day : Date
  checkingState : MemberState
  units : List UnitRecord
  deriving Repr

/-- Art. 9, Annex III: counts in one place-of-registration column, or across all columns. -/
structure Counts where
  unitsChecked : Nat
  nonconforming : Nat
  immobilised : Nat
  riskI : Nat
  riskII : Nat
  riskIII : Nat
  cautions : Nat
  fines : Nat
  otherPenalties : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1),(1a), Annexes II-III: compute independent sanction, immobilisation and
nonconformity counts. All findings for one unit contribute to only one risk cell. -/
def countUnits (units : List UnitRecord) : Counts :=
  let riskCount := fun (risk : Risk) => units.countP (fun u => reportingRisk u.findings == some risk)
  let penalties := units.flatMap UnitRecord.penalties
  { unitsChecked := units.length
    nonconforming := units.countP (fun u => !u.findings.isEmpty)
    immobilised := units.countP UnitRecord.immobilised
    riskI := riskCount .categoryI
    riskII := riskCount .categoryII
    riskIII := riskCount .categoryIII
    cautions := penalties.count .caution
    fines := penalties.count .fine
    otherPenalties := penalties.count .other }

/-- Art. 9(1a), Annex III: the country and calendar year stay attached to each year's
figures, including where two years are sent together. -/
structure AnnualReport where
  country : MemberState
  year : Nat
  checks : Nat
  national : Counts
  otherEU : Counts
  thirdCountry : Counts
  total : Counts
  deriving DecidableEq, Repr

/-- Art. 9(1),(1a), Annex III: report the activities of the reporting authority, not
checks by a foreign authority on one of its vehicles. An empty complete year's return has
zero checks and zeroes in each column. -/
def annualReport (country : MemberState) (year : Nat) (records : List CheckRecord) : AnnualReport :=
  let localChecks := records.filter (fun c => c.checkingState == country && c.day.year == year)
  let units := localChecks.flatMap CheckRecord.units
  let column := fun (origin : Origin) => countUnits (units.filter fun u => registrationColumn country u.motorRegistration == origin)
  ⟨country, year, localChecks.length, column .national, column .otherEU, column .thirdCountry, countUnits units⟩

/-- Art. 9(1),(1a): measured or estimated road volume is requested if possible through
reporting year 2023. It drops out of the mandatory items for data years 2024 onwards. -/
inductive Volume where
  | tonnes (amount : Nat) | tonneKilometres (amount : Nat)
  deriving Repr

/-- Art. 9(1)(a),(1a): presence of a determined/estimated volume when the State can supply
it. This checks that field only and does not disallow extra information. -/
def volumeFieldMet (year : Nat) (possible : Bool) (provided : Option Volume) : Bool :=
  decide (2024 ≤ year) || !possible || provided.isSome

/-- Art. 9(1)(a): actual availability of volume data, and the measured or estimated value
provided with an annual return under the earlier rule. No fixed relationship is imposed on
tonnes and tonne-kilometres. -/
structure VolumeReturn where
  possible : Bool
  provided : Option Volume
  deriving Repr

/-- Art. 9(1),(1a): filing group for one data year. The 2022 and 2023 returns continue
the annual predecessor series. Years 2024-2025 form the first pair and 2026-2027 the next.
Before 2022 the historical Directive 95/50/EC applies and this function declines assessment. -/
structure FilingPeriod where
  firstYear : Nat
  lastYear : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1),(1a): choose the statutory reporting group by the calendar year of the check. -/
def filingPeriod (year : Nat) : Option FilingPeriod :=
  if year < 2022 then none
  else if year < 2024 then some ⟨year, year⟩
  else let start := year - (year - 2024) % 2
       some ⟨start, start + 1⟩

/-- Art. 9(1),(1a): the final annual report for 2023 and the first paired report for
2024-25 have fixed deadlines. Otherwise the period is 12 months from the end of the last
data year, under Regulation 1182/71 including the applicable non-working-day rule.
Pass the holiday calendar for the place at which submission is to be made. -/
def FilingPeriod.deadline (p : FilingPeriod) (holidays : List Date) : Date :=
  if p.lastYear == 2023 then ⟨2024, 12, 31⟩
  else if p.lastYear == 2025 then ⟨2026, 12, 31⟩
  else Reg1182_71.periodEndDate holidays ⟨p.lastYear, 12, 31⟩ (.months 12)

/-- Art. 9, Annex III: the submission must preserve separate returns for the correct
country and years. One pair of pooled totals cannot discharge two calendar-year obligations.
The earlier annual return also needs its volume when available; without a finding about
its availability the assessment is indeterminate. National records are presumed complete. -/
def filingMeets (country : MemberState) (dataYear : Nat) (records : List CheckRecord)
    (reports : List AnnualReport) (submitted : Date) (holidays : List Date := [])
    (volume : Option VolumeReturn := none) : Option Bool := do
  let period ← filingPeriod dataYear
  let expected := if period.firstYear == period.lastYear then [annualReport country period.firstYear records]
    else [annualReport country period.firstYear records, annualReport country period.lastYear records]
  let datesAndReturns := decide (submitted.Valid ∧ (⟨period.lastYear, 12, 31⟩ : Date) < submitted ∧
      submitted ≤ period.deadline holidays) &&
    reports.length == expected.length && expected.all (fun r => reports.contains r)
  if !datesAndReturns then return false
  if dataYear ≥ 2024 then return true
  let field ← volume
  return volumeFieldMet dataYear field.possible field.provided

/-- Art. 9(2): maximum interval for the Commission's reporting to Parliament and Council;
the first report fell in 1999. From 2025 the frequency is at least once every four years.
This is a maximum interval, not a requirement to delay an earlier report. -/
def commissionMaximumIntervalYears (year : Nat) : Option Nat :=
  if year < 1999 then none else some (if year < 2025 then 3 else 4)

/-- Art. 10: scope of the delegation to the Commission for scientific/technical adaptation,
including changes to Directive 2008/68/EC. The correlation and repeal annexes are outside it. -/
def annexDelegation (annex : Nat) (scientificOrTechnicalAdaptation : Bool) : Bool :=
  scientificOrTechnicalAdaptation && decide (1 ≤ annex ∧ annex ≤ 3)

/-- Art. 11(2): the initial five-year delegation ran from 26 July 2019, with identical
successive periods absent timely opposition. The index is zero-based. The dates below are
anniversary boundaries of the period; its continuation also depends on any revocation. -/
def delegationBoundary (periodIndex : Nat) : Date := ⟨2019 + 5 * (periodIndex + 1), 7, 26⟩

/-- Art. 11(2): the Commission's report on the delegation is due nine months before the end
of the five-year period. The first cycle has a deadline in October 2023. -/
def delegationReportBy (periodIndex : Nat) : Date := ⟨2018 + 5 * (periodIndex + 1), 10, 26⟩

/-- Art. 11(2): opposition by either Parliament or Council no later than three months before
the boundary prevents the otherwise tacit renewal. The opposition concerns this term;
a separate revocation under Art. 11(3) can take effect even after that cut-off. -/
def delegationRenewal (periodIndex : Nat) (opposition : Option Date) : Bool :=
  let start : Date := ⟨2019 + 5 * periodIndex, 7, 26⟩
  let cutoff : Date := ⟨2019 + 5 * (periodIndex + 1), 4, 26⟩
  !opposition.any (fun d => decide (start ≤ d ∧ d ≤ cutoff))

/-- Art. 11(3): on revocation the delegation ends the day after OJ publication or a specified
later date, without disturbing valid delegated acts already in force. -/
def revocationEffective (publication : Date) (specifiedLaterDate : Option Date) : Date :=
  let next := publication.addDays 1
  match specifiedLaterDate with
  | some later => if next ≤ later then later else next
  | none => next

/-- Art. 11(4)-(6): adoption requires consultation of Member States' designated experts.
Upon adoption both legislators must be notified simultaneously. The objection period is two
months from notification, extended by two more at either institution's initiative. -/
def objectionPeriodEnd (notification : Date) (extended : Bool) (holidays : List Date) : Date :=
  Reg1182_71.periodEndDate holidays notification (.months (if extended then 4 else 2))

/-- Art. 11(6): when the scrutiny condition permits entry into force. Any timely objection
blocks it. Both legislators may expressly waive the wait, otherwise the entire period must
have expired. This is separate from the act's own publication/entry/application conditions.
The notification is simultaneous. Inputs are consistent communications actually made for
this act, excluding a purported objection after both institutions have waived the wait. -/
def scrutinyCleared (notification asOf : Date) (extended : Bool) (objection : Option Date)
    (bothNonObjectionsCommunicated : Option Date) (holidays : List Date := []) : Bool :=
  let deadline := objectionPeriodEnd notification extended holidays
  let timelyObjection := objection.any (fun d => decide (notification ≤ d ∧ d ≤ deadline ∧ d ≤ asOf))
  decide (notification ≤ asOf) && !timelyObjection &&
    (decide (deadline < asOf) || bothNonObjectionsCommunicated.any (fun d => decide (notification ≤ d ∧ d ≤ asOf)))

/-- Art. 12: adopted main national provisions in this field must be communicated. -/
def nationalCommunicationMet (mainProvisionsAdopted textCommunicatedToCommission : Bool) : Bool :=
  !mainProvisionsAdopted || textCommunicatedToCommission

/-- Art. 13: the codification replaces Directive 95/50/EC on entry into force. Prior
transposition obligations are preserved; references to the old Directive follow Annex V. -/
def predecessorReplaced (day : Date) : Bool := decide (entryIntoForce ≤ day)

/-- Art. 15: the addressees of the Directive are the Member States. -/
def addressedToMemberState (isMemberState : Bool) : Bool := isMemberState

/-- Art. 2(a): speed equal to or below 25 km/h cannot satisfy the vehicle definition. -/
theorem speed_at_or_below_threshold (v : Vehicle) (h : v.maxDesignKmh ≤ 25) : v.qualified = false := by
  simp [Vehicle.qualified, Rat.not_lt.mpr h]

/-- Art. 9 and Annex III footnote 2: one category I finding fixes that unit's reporting row
even when it also has lower-category infringements. -/
theorem highest_category_controls (xs : List Risk) (h : Risk.categoryI ∈ xs) :
    reportingRisk xs = some .categoryI := by simp [reportingRisk, h]

/-- Art. 7(2): domestic registration/establishment creates no cross-border reporting
recipient for that offender, irrespective of how serious the recorded infringement is. -/
theorem domestic_has_no_crossborder_recipient (state : MemberState) (s r j : Bool) :
    (CrossBorderFinding.mk state (some state) s r j).mandatoryRecipient = none := by
  simp [CrossBorderFinding.mandatoryRecipient, CrossBorderFinding.otherMemberState]

/-- Art. 9(1a): the initial pair shares a single deadline. -/
theorem first_pair_same_deadline (holidays : List Date) :
    filingPeriod 2024 = some ⟨2024, 2025⟩ ∧ filingPeriod 2025 = some ⟨2024, 2025⟩ ∧
    (FilingPeriod.mk 2024 2025).deadline holidays = ⟨2026, 12, 31⟩ := by
  simp +decide [FilingPeriod.deadline]

end EuLaw.Transport.GoodsRoadChecks
