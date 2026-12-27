import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.SystemOperation2017
import EuLawLean.Energy.GridConnectionGenerators

/-!
# Regulation (EU) 2016/1447: network code on grid connection of HVDC systems (NC HVDC)

Commission Regulation (EU) 2016/1447 of 26 August 2016 establishing a network code on
requirements for grid connection of high voltage direct current systems and direct
current-connected power park modules, OJ L 241, 8.9.2016, p. 1, ELI
<http://data.europa.eu/eli/reg/2016/1447/oj>, CELEX 32016R1447.

## Version used

The only consolidated version on EUR-Lex, `02016R1447-20160908`, which is the original text,
read on EUR-Lex on 25 December 2026. EUR-Lex shows the act as "In force"; no amending or
repealing act is recorded. The legal basis, Regulation (EC) No 714/2009, has since been
replaced by Regulation (EU) 2019/943, which keeps network codes adopted under it in force; that
is background only.

This module mirrors the sibling network code for generators, Regulation (EU) 2016/631
(`GridConnectionGenerators`, RfG), and reuses its synchronous areas, frequency withstand
vocabulary, history facts, module categorisation, notification statuses and derogation time
limits where the two texts use the same rule. Where the texts differ (for example Art. 62(5)
has no "before expiry" condition, Art. 59(7) has no counterpart for DC-connected power park
modules), the difference is modelled and proved.

## Checked figures and rules

* Art. 86: entry into force on the twentieth day after publication (8 September 2016 + 20 days
  = 28 September 2016); application three years after publication (8 September 2019), except
  Art. 4(2)(b) and Arts. 5, 75, 76 and 78.
* Art. 3: the four kinds of HVDC system in scope (point (d) only with a demonstrated
  cross-border impact); exclusion below 110 kV unless cross-border impact, and of islands not
  synchronous with the five synchronous areas (Art. 3(7)); Arts. 55 to 59, 69 to 74 and 84 do
  not apply to embedded systems linked to the TSO (Art. 3(3)); DC-connected power park modules
  (Art. 3(2)); refusal of non-compliant new connections (Art. 3(6)).
* Art. 4: Arts. 26, 31, 33 and 50 apply to existing systems; existing if connected on
  28 September 2016 or contract concluded by two years after entry into force (28 September
  2018) and notified within 30 months (28 March 2019); extension decision within six months
  (Art. 4(5)); reassessment every three years (Art. 4(7)).
* Art. 11 and Annex I, Table 1: 47.0 to 47.5 Hz 60 seconds, 49.0 to 51.0 Hz unlimited, and the
  TSO periods "longer than" the RfG times and the DC-connected PPM times of Art. 39.
* Art. 12: rate of change of frequency between -2.5 and +2.5 Hz/s; Art. 39(3): up to
  plus or minus 2 Hz/s for DC-connected PPMs.
* Annex II: FSM deadband 0 to 500 mHz, droops at least 0.1 %, insensitivity at most 30 mHz,
  t1 at most 0.5 s and t2 at most 30 s (unless the TSO specifies longer); LFSM-O threshold
  50.2 to 50.5 Hz and LFSM-U threshold 49.8 to 49.5 Hz, droop from 0.1 %.
* Art. 13(1)(b), (c): justification beyond 10 ms initial delay and beyond 2 s power reversal.
  Art. 22(3)(b), (c): voltage control deadband 0 to 5 %, t1 0.1 to 10 s, t2 1 to 60 s.
  Arts. 28 and 41(1): voltage change on synchronisation at most 5 %. Art. 39(1)(a): fast signal
  processed within 0.1 s.
* Annex III, Tables 4 and 5: voltage ranges and times per synchronous area for 110 kV to
  300 kV and 300 kV to 400 kV bases, with the floors and the Nordic ceiling of 60 minutes.
* Annex IV, Table 6, Annex VII, Table 11, Annex VIII, Table 14: U-Q/Pmax ranges.
* Annex V, Table 7: fault-ride-through parameter ranges.
* Annex VI, Table 8: DC-connected PPM frequency ranges: 20 seconds, 90 minutes, unlimited,
  90 minutes, 15 minutes. Annex VII, Tables 9 and 10, and Annex VIII, Tables 12 and 13:
  voltage ranges of DC-connected PPMs and remote-end converter stations.
* Arts. 55 to 64: EON, ION (at most 24 months), FON and LON (more than three months, at most
  12 months), with the derogation routes and the six-month referrals of Arts. 58(4), 59(7).
* Arts. 77 to 83: criteria within nine months of entry into force (28 June 2017), review at most
  once a year; request content (including point (f) for remote-end converter stations and the
  Art. 81(1) relief); two weeks, one month, two months, six months (plus one and two months),
  six months from the day after receipt (plus three months); register every six months.
* Arts. 5(4) to (8), 7(2), 8(1), 65(3), (4), 66(1), 75(1), 76(2), 84(2): the other periods.

## Assumptions

* Units: frequency in millihertz, rate of change of frequency in millihertz per second, voltage
  in volts (connection voltage) or in ten-thousandths of a per unit value (pu ratios, so
  1.0875 pu is 10875), percentages in hundredths of a percent, durations in seconds or
  milliseconds as named.
* Tables: a value on a shared boundary belongs to the band nearer the nominal value (as in
  `GridConnectionGenerators.withstand`). "To be specified" periods are inputs checked against
  their floors or ceilings. Agreed wider ranges (Arts. 11(2), 18(2), 39(2)(b), 40(1)(b)) and
  frequencies other than 50 Hz (Arts. 39(10), 47(1)) are not modelled.
* Annex I: "longer than" is strict. The comparison with the RfG times uses the national RfG
  periods of the same synchronous area; the comparison with Regulation (EU) 2016/1388 (demand)
  is not modelled. Annex VI's band 47.5 to 49.0 Hz is split at 48.5 Hz to align with Table 1;
  both halves carry the same 90 minutes.
* Annex VII, Table 10 and Annex VIII, Table 13: the "various sub-ranges" that may be specified
  between 1.05 and 1.15 pu are reduced to one period.
* Art. 4(2)(b): as in the RfG module, the notification within 30 months is read as a condition
  of existing status. Art. 4(1)(a)(iii) and (b): the authority decides which requirements
  apply; that decision is an input list of article numbers.
* Art. 4(1): the four articles that apply to existing systems still apply only from the
  application date of Art. 86.
* Art. 62(5): unlike Art. 57(5), there is no requirement to request the derogation before the
  24 months expire; the model follows the text and proves the difference.
* Art. 64(3) says the LON for a DC-connected PPM is issued "by the relevant TSO" while the rest
  of Art. 64 refers to the relevant system operator; the issuer is not modelled.
* Art. 79(8), Art. 80(7) and Art. 79(7): as in the RfG module; the three additional months run
  from receipt of the complete information. Annex II, Table 3: the TSO specifies t1 within
  0.5 s; an actual delay above 0.5 s must be justified (point A(1)(d)(ii)).
* Annex V: the ranges of Table 7 are read as bounds on each parameter separately; the model
  shows that they do not force the retained voltage below Urec1.
* Time limits use `Date.addMonths` or the periods of Regulation 1182/71 (`Period.lastDay`); the
  roll-over of a last day falling on a holiday or weekend is not applied.

Not modelled: definitions (Art. 2) beyond what the structures need; the qualitative technical
requirements of Arts. 13 to 37 and 39 to 54 (control modes, fast fault current, reactive power
modes, interaction and SSTI studies, protection, black start, information exchange, simulation
models) apart from the figures listed above; compliance testing and simulation (Arts. 67 to 74);
cost-benefit analysis principles (Art. 66(2)); Arts. 6, 9, 10, 85; the Baltic option of
Art. 18(5).
-/

namespace EuLaw.Energy.HVDCConnection

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Dates (Art. 86) -/

/-- Publication in the Official Journal, OJ L 241, 8.9.2016 (Art. 86, first paragraph). -/
def publication : Date := ⟨2016, 9, 8⟩

/-- Art. 86, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 86, second paragraph: the requirements apply from three years after publication. -/
def applicationDate : Date := publication.addMonths 36

/-- The provisions applying from entry into force rather than from the application date
    (Art. 86, second paragraph: Art. 4(2)(b) and Arts. 5, 75, 76 and 78). -/
inductive EarlyProvision where
  /-- Art. 4(2)(b): the contract rule for existing systems and modules. -/
  | art4_2b
  /-- Art. 5: regulatory aspects. -/
  | art5
  /-- Art. 75: non-binding guidance. -/
  | art75
  /-- Art. 76: monitoring. -/
  | art76
  /-- Art. 78: derogation criteria. -/
  | art78
  deriving DecidableEq, Repr

/-- Art. 86, second paragraph: date from which a provision applies; `none` stands for the
    general requirements. -/
def appliesFrom : Option EarlyProvision → Date
  | some _ => entryIntoForceDate
  | none => applicationDate

/-- Art. 86: the early provisions apply before the general requirements. -/
theorem early_before_general (p : EarlyProvision) :
    appliesFrom (some p) < appliesFrom none := by
  cases p <;> decide

/-- Art. 86 compared with Art. 72 of Regulation (EU) 2016/631: the HVDC code entered into force
    and became applicable after the generators code. -/
theorem after_rfg :
    GridConnectionGenerators.entryIntoForceDate < entryIntoForceDate
      ∧ GridConnectionGenerators.applicationDate < applicationDate := by decide

/-! ## Scope (Art. 3) -/

/-- The synchronous areas named in Art. 3(7)(b), reused from Regulation (EU) 2016/631. -/
abbrev SynchronousArea := GridConnectionGenerators.SynchronousArea

/-- The kinds of HVDC system listed in Art. 3(1). -/
inductive HvdcKind where
  /-- Art. 3(1)(a): connecting synchronous areas or control areas, back-to-back included. -/
  | interconnector
  /-- Art. 3(1)(b): connecting power park modules to a transmission or distribution network. -/
  | ppmConnection
  /-- Art. 3(1)(c): embedded in one control area and connected to the transmission network. -/
  | embeddedTransmission
  /-- Art. 3(1)(d): embedded in one control area and connected to the distribution network. -/
  | embeddedDistribution
  deriving DecidableEq, Repr

/-- Facts deciding whether an HVDC system is within the scope of Art. 3. -/
structure ScopeFacts where
  /-- Art. 3(1): the kind of system. -/
  kind : HvdcKind
  /-- Art. 3(7)(a): voltage of the connection point, in volts. -/
  connectionVoltageV : Nat
  /-- Art. 3(1)(d), Art. 3(7)(a): a cross-border impact demonstrated by the relevant TSO. -/
  crossBorderImpact : Bool
  /-- Art. 3(7)(b): the synchronous area; `none` is an island system not operated
      synchronously with any of the five areas. -/
  area : Option SynchronousArea
  /-- Art. 3(3)(a) to (c): a converter station owned by the TSO, or ownership by an entity
      controlling the TSO or controlled by an entity that also controls the TSO. -/
  tsoLinked : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1) and 3(7): the Regulation applies to the HVDC system. Point (d) and the 110 kV
    exclusion of Art. 3(7)(a) both yield to a cross-border impact demonstrated by the TSO; the
    110 kV threshold is the one of Art. 5(2)(d) of Regulation (EU) 2016/631. -/
def ScopeFacts.inScope (s : ScopeFacts) : Bool :=
  (s.kind != .embeddedDistribution || s.crossBorderImpact)
    && (decide (GridConnectionGenerators.voltageLimitV ≤ s.connectionVoltageV)
        || s.crossBorderImpact)
    && s.area.isSome

/-- Art. 3(3): the articles not applicable to TSO-linked embedded systems (Arts. 55 to 59,
    69 to 74 and 84). -/
def art3_3Articles : List Nat := [55, 56, 57, 58, 59, 69, 70, 71, 72, 73, 74, 84]

/-- Art. 3(3): an article does not apply because the system is an embedded system of
    Art. 3(1)(c) or (d) linked to the TSO. -/
def ScopeFacts.art3_3Excludes (s : ScopeFacts) (article : Nat) : Bool :=
  (s.kind == .embeddedTransmission || s.kind == .embeddedDistribution)
    && s.tsoLinked && article ∈ art3_3Articles

/-- Art. 3(1)(d): an embedded system on the distribution network without a demonstrated
    cross-border impact is never in scope, whatever its voltage. -/
theorem embeddedDistribution_needs_impact (s : ScopeFacts) (hk : s.kind = .embeddedDistribution)
    (hc : s.crossBorderImpact = false) : s.inScope = false := by
  cases s
  simp_all [ScopeFacts.inScope]

/-- Art. 3(7)(a): an interconnector below 110 kV is out of scope unless the TSO demonstrates a
    cross-border impact. -/
theorem below110_out (s : ScopeFacts) (hv : s.connectionVoltageV < 110000)
    (hc : s.crossBorderImpact = false) : s.inScope = false := by
  have h : ¬ GridConnectionGenerators.voltageLimitV ≤ s.connectionVoltageV := by
    unfold GridConnectionGenerators.voltageLimitV; omega
  simp [ScopeFacts.inScope, hc, h]

/-- Art. 3(3): the exemption never covers interconnectors or systems connecting power park
    modules (points (a) and (b)). -/
theorem art3_3_only_embedded (s : ScopeFacts) (a : Nat)
    (h : s.kind = .interconnector ∨ s.kind = .ppmConnection) : s.art3_3Excludes a = false := by
  cases s
  rcases h with h | h <;> simp_all [ScopeFacts.art3_3Excludes]

/-- How a power park module is DC-connected (Art. 3(2)). -/
inductive PpmConnection where
  /-- Art. 3(2), second sentence: AC-collected and DC-connected to a synchronous area. -/
  | toSynchronousArea
  /-- Art. 3(2), first sentence: a single connection point to a network that is not part of a
      synchronous area. -/
  | singlePointNonSynchronous
  deriving DecidableEq, Repr

/-- Art. 3(2) and 3(7)(b): a DC-connected power park module is in scope: automatically if it is
    DC-connected to one of the five synchronous areas, otherwise only after approval of a
    proposal under Art. 5. -/
def ppmInScope (c : PpmConnection) (area : Option SynchronousArea) (approved : Bool) : Bool :=
  match c with
  | .toSynchronousArea => area.isSome
  | .singlePointNonSynchronous => approved

/-- Art. 38, last sentence: the categorisation of Art. 5 of Regulation (EU) 2016/631 applies
    to DC-connected power park modules. -/
def ppmType (t : GridConnectionGenerators.Thresholds) (voltageV pmaxW : Nat) :
    Option GridConnectionGenerators.ModuleType :=
  GridConnectionGenerators.classify t voltageV pmaxW

/-- Art. 38 with Art. 5(2)(d) of Regulation (EU) 2016/631: a DC-connected power park module
    connected at 110 kV or above is type D. -/
theorem ppm_high_voltage_typeD (t : GridConnectionGenerators.Thresholds) {v : Nat} (p : Nat)
    (h : 110000 ≤ v) : ppmType t v p = some .D :=
  GridConnectionGenerators.classify_high_voltage t p h

/-! ## Existing and new systems (Art. 4) -/

/-- Art. 4(2)(b): last day to conclude the contract for the main generating plant or HVDC
    equipment, two years after entry into force. -/
def contractDeadline : Date := entryIntoForceDate.addMonths 24

/-- Art. 4(2)(b): last day to notify the conclusion of the contract, 30 months after entry into
    force. -/
def contractNotificationDeadline : Date := entryIntoForceDate.addMonths 30

/-- The facts of Art. 4(2), with the same structure as Art. 4(2) of Regulation (EU) 2016/631. -/
abbrev HistoryFacts := GridConnectionGenerators.HistoryFacts

/-- Art. 4(2): the HVDC system or DC-connected power park module is existing: decided by the
    regulatory authority where the Member State so provides (third subparagraph), otherwise
    connected on the date of entry into force (point (a)) or contracted by the two-year date and
    notified within 30 months (point (b)). -/
def isExisting (h : HistoryFacts) : Bool :=
  match h.authorityDetermination with
  | some b => b
  | none =>
    h.connected.any (fun c => decide (c ≤ entryIntoForceDate))
      || (h.contract.any (fun c => decide (c ≤ contractDeadline))
          && h.contractNotified.any (fun n => decide (n ≤ contractNotificationDeadline)))

/-- Art. 4(2)(b) of both codes: a contract concluded on 1 June 2018 and notified on
    1 December 2018 makes a facility existing under the HVDC code, but not under the generators
    code, whose two-year date was 17 May 2018. -/
theorem existing_hvdc_not_rfg :
    let h : HistoryFacts := { connected := none, contract := some ⟨2018, 6, 1⟩,
                              contractNotified := some ⟨2018, 12, 1⟩,
                              authorityDetermination := none }
    isExisting h = true ∧ h.isExisting = false := by decide

/-- Art. 4(1): the articles that apply to existing systems and modules in any case. -/
def existingAlwaysArticles : List Nat := [26, 31, 33, 50]

/-- Everything deciding whether a requirement of the Regulation applies to an HVDC system. -/
structure Installation where
  /-- Art. 3: scope facts. -/
  scope : ScopeFacts
  /-- Art. 4(2): history deciding existing or new. -/
  history : HistoryFacts
  /-- Art. 4(1)(a)(iii) and (b): the articles that the regulatory authority (or the Member
      State) decided to apply to the existing system after a substantial modification or an
      extension decision. -/
  decidedArticles : List Nat
  deriving DecidableEq, Repr

/-- Arts. 3, 4(1) and 86: the requirement in `article` applies to the installation on day `d`:
    in scope, not excluded by Art. 3(3), and either new, or existing and caught by Art. 4(1)
    (Arts. 26, 31, 33, 50, or a decision), from the application date. -/
def Installation.requirementApplies (i : Installation) (article : Nat) (d : Date) : Bool :=
  i.scope.inScope
    && !i.scope.art3_3Excludes article
    && (!isExisting i.history || article ∈ existingAlwaysArticles
        || article ∈ i.decidedArticles)
    && decide (applicationDate ≤ d)

/-- Art. 4(1): Art. 33 (robustness) applies to an existing system in scope once the
    Regulation applies, without any decision. -/
theorem art33_applies_to_existing (i : Installation) (d : Date) (hs : i.scope.inScope = true)
    (ht : i.scope.art3_3Excludes 33 = false) (hd : applicationDate ≤ d) :
    i.requirementApplies 33 d = true := by
  simp [Installation.requirementApplies, hs, ht, hd, existingAlwaysArticles]

/-- Art. 4(1): without a decision, the frequency ranges of Art. 11 do not apply to an existing
    system. -/
theorem art11_not_for_existing (i : Installation) (d : Date) (he : isExisting i.history = true)
    (hn : 11 ∉ i.decidedArticles) : i.requirementApplies 11 d = false := by
  simp [Installation.requirementApplies, he, hn, existingAlwaysArticles]

/-- Art. 3(6): the relevant system operator refuses the connection of a new system or module
    that does not comply and is not covered by a derogation (the same rule as Art. 3(1) of
    Regulation (EU) 2016/631). -/
abbrev mustRefuseConnection := GridConnectionGenerators.mustRefuseConnection

/-- Art. 4(5): the extension decision within six months of receipt of the TSO report. -/
abbrev extensionDecisionDeadline := GridConnectionGenerators.extensionDecisionDeadline

/-- Art. 4(7): the TSO may reassess application to existing systems every three years. -/
abbrev reassessmentAllowed := GridConnectionGenerators.reassessmentAllowed

/-- Art. 84(2): contract clauses of existing systems caught by Art. 4(1) are amended within
    three years following the decision. -/
abbrev contractAmendmentDeadline := GridConnectionGenerators.contractAmendmentDeadline

/-- Art. 65(3)(b): the transitional period for applying a requirement to existing systems ends
    not more than two years from the decision on its applicability. -/
def transitionalPeriodLawful (decision periodEnd : Date) : Bool :=
  decide (periodEnd ≤ decision.addMonths 24)

/-- Art. 65(3): the report within three months of concluding the cost-benefit analysis. -/
def cbaReportDeadline (concluded : Date) : Nat := (Period.months 3).lastDay concluded

/-- Art. 65(4): the report on the consultation no later than six months after its end. -/
def consultationReportDeadline (consultationEnd : Date) : Nat :=
  (Period.months 6).lastDay consultationEnd

/-- Art. 8(1): a public consultation lasts at least one month. -/
def consultationLongEnough (start finish : Date) : Bool := decide (start.addMonths 1 ≤ finish)

/-- Art. 7(2) and Art. 66(1): information for cost assessment and data for the cost-benefit
    analysis are due within three months of the request. -/
def threeMonthDataDeadline (request : Date) : Nat := (Period.months 3).lastDay request

/-! ## Frequency ranges (Art. 11, Annex I; Art. 39(2), Annex VI) -/

/-- What a frequency or voltage table requires, reused from Regulation (EU) 2016/631. -/
abbrev Withstand := GridConnectionGenerators.Withstand

/-- The minimum time `w` is respected by a capability `c` (Annex I, Annex VI): unlimited covers
    everything, a time covers a shorter time, and anything covers "not required". -/
def covers : Withstand → Withstand → Bool
  | _, .notRequired => true
  | .unlimited, _ => true
  | .forSeconds s, .forSeconds t => decide (t ≤ s)
  | .forSeconds _, .unlimited => false
  | .notRequired, _ => false

/-- Annex I: a period of `s` seconds is "longer than" the time `w` (strictly). -/
def longerThan (s : Nat) : Withstand → Bool
  | .unlimited => false
  | .forSeconds t => decide (t < s)
  | .notRequired => true

/-- A period longer than a time covers that time (Annex I). -/
theorem covers_of_longerThan {s : Nat} {w : Withstand} (h : longerThan s w = true) :
    covers (.forSeconds s) w = true := by
  cases w with
  | unlimited => simp [longerThan] at h
  | forSeconds t =>
    simp only [longerThan, decide_eq_true_eq] at h
    simp only [covers, decide_eq_true_eq]
    omega
  | notRequired => rfl

/-- The periods "to be specified by each relevant TSO" in Annex I, Table 1, in seconds. -/
structure HvdcTsoPeriods where
  /-- 47.5 Hz to 48.5 Hz. -/
  low : Nat
  /-- 48.5 Hz to 49.0 Hz. -/
  mid : Nat
  /-- 51.0 Hz to 51.5 Hz. -/
  high : Nat
  /-- 51.5 Hz to 52.0 Hz. -/
  top : Nat
  deriving DecidableEq, Repr

/-- Annex VI, Table 8: the minimum operating time of a DC-connected power park module at
    frequency `f` (mHz), 50 Hz nominal system (Art. 39(2)(a)). The band 47.5 to 49.0 Hz is
    tested in two halves to align with Table 1. -/
def ppmWithstand (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds GridConnectionGenerators.min90
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds GridConnectionGenerators.min90
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds GridConnectionGenerators.min90
  else if 51500 < f ∧ f ≤ 52000 then .forSeconds 900
  else if 47000 ≤ f ∧ f < 47500 then .forSeconds 20
  else .notRequired

/-- Art. 11(1) and Annex I, Table 1: the minimum operating time of an HVDC system at frequency
    `f` (mHz). Table 1 is the same in every synchronous area. -/
def hvdcWithstand (hv : HvdcTsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds hv.mid
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds hv.high
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds hv.low
  else if 51500 < f ∧ f ≤ 52000 then .forSeconds hv.top
  else if 47000 ≤ f ∧ f < 47500 then .forSeconds 60
  else .notRequired

/-- Annex I, Table 1: the TSO periods are longer than the times established under Regulation
    (EU) 2016/631 in the same synchronous area (with the national RfG periods `p`), and longer
    than the DC-connected PPM times of Art. 39 and Annex VI (90 minutes, 15 minutes). -/
def HvdcTsoPeriods.valid (hv : HvdcTsoPeriods) (a : SynchronousArea)
    (p : GridConnectionGenerators.TsoPeriods) : Bool :=
  longerThan hv.low (GridConnectionGenerators.lowBand p a)
    && longerThan hv.mid (.forSeconds p.mid)
    && longerThan hv.high (GridConnectionGenerators.highBand p a)
    && decide (GridConnectionGenerators.min90 < hv.low)
    && decide (GridConnectionGenerators.min90 < hv.mid)
    && decide (GridConnectionGenerators.min90 < hv.high)
    && decide (900 < hv.top)

/-- Annex I with Annex VI: with lawful TSO periods, an HVDC system withstands at every
    frequency at least what a DC-connected power park module must withstand. -/
theorem hvdc_covers_ppm (hv : HvdcTsoPeriods) (a : SynchronousArea)
    (p : GridConnectionGenerators.TsoPeriods) (h : hv.valid a p = true) (f : Nat) :
    covers (hvdcWithstand hv f) (ppmWithstand f) = true := by
  simp only [HvdcTsoPeriods.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨_, _⟩, _⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
  simp only [GridConnectionGenerators.min90] at h4 h5 h6
  unfold hvdcWithstand ppmWithstand
  by_cases c1 : 49000 ≤ f ∧ f ≤ 51000
  · simp only [ite_eq_left c1]; rfl
  by_cases c2 : 48500 ≤ f ∧ f < 49000
  · simp only [ite_eq_right c1, ite_eq_left c2, covers, GridConnectionGenerators.min90,
      decide_eq_true_eq]
    omega
  by_cases c3 : 51000 < f ∧ f ≤ 51500
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_left c3, covers,
      GridConnectionGenerators.min90,
      decide_eq_true_eq]
    omega
  by_cases c4 : 47500 ≤ f ∧ f < 48500
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_left c4, covers,
      GridConnectionGenerators.min90, decide_eq_true_eq]
    omega
  by_cases c5 : 51500 < f ∧ f ≤ 52000
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_right c4,
      ite_eq_left c5, covers,
      decide_eq_true_eq]
    omega
  by_cases c6 : 47000 ≤ f ∧ f < 47500
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_right c4,
      ite_eq_right c5, ite_eq_left c6]; rfl
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_right c4,
      ite_eq_right c5, ite_eq_right c6]; rfl

/-- Annex I with Table 2 of Regulation (EU) 2016/631: with lawful TSO periods, an HVDC system
    withstands at every frequency at least what a power-generating module of the same
    synchronous area must withstand under the generators code (including the Great Britain
    bands of 20 seconds and 15 minutes). -/
theorem hvdc_covers_rfg (hv : HvdcTsoPeriods) (a : SynchronousArea)
    (p : GridConnectionGenerators.TsoPeriods) (h : hv.valid a p = true) (f : Nat) :
    covers (hvdcWithstand hv f) (GridConnectionGenerators.withstand a p f) = true := by
  simp only [HvdcTsoPeriods.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, _⟩, _⟩, _⟩, h7⟩ := h
  unfold hvdcWithstand GridConnectionGenerators.withstand
  by_cases c1 : 49000 ≤ f ∧ f ≤ 51000
  · simp only [ite_eq_left c1]; rfl
  by_cases c2 : 48500 ≤ f ∧ f < 49000
  · simp only [ite_eq_right c1, ite_eq_left c2]
    exact covers_of_longerThan h2
  by_cases c3 : 51000 < f ∧ f ≤ 51500
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_left c3]
    exact covers_of_longerThan h3
  by_cases c4 : 47500 ≤ f ∧ f < 48500
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_left c4]
    exact covers_of_longerThan h1
  by_cases c5 : 51500 < f ∧ f ≤ 52000
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_right c4, ite_eq_left c5]
    cases a <;> simp only [GridConnectionGenerators.gbOnly, covers, decide_eq_true_eq] <;> omega
  by_cases c6 : 47000 ≤ f ∧ f < 47500
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_right c4,
      ite_eq_right c5, ite_eq_left c6]
    cases a <;> rfl
  · simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right c3, ite_eq_right c4,
      ite_eq_right c5, ite_eq_right c6]; rfl

/-- Annex I: between 49.0 and 51.0 Hz an HVDC system stays connected without time limit. -/
theorem hvdc_unlimited_band (hv : HvdcTsoPeriods) {f : Nat} (h1 : 49000 ≤ f) (h2 : f ≤ 51000) :
    hvdcWithstand hv f = .unlimited := by
  simp [hvdcWithstand, h1, h2]

/-- Link with Regulation (EU) 2017/1485 (`SystemOperation2017`): every frequency in the 200 mHz
    standard frequency range lies in the unlimited band of Annex I and of Annex VI. -/
theorem standardRange_unlimited (hv : HvdcTsoPeriods) {f : Nat}
    (h : SystemOperation2017.inStandardRange f 200 = true) :
    hvdcWithstand hv f = .unlimited ∧ ppmWithstand f = .unlimited := by
  unfold SystemOperation2017.inStandardRange SystemOperation2017.nominalFrequencyMhz at h
  simp only [decide_eq_true_eq] at h
  have c : 49000 ≤ f ∧ f ≤ 51000 := by omega
  exact ⟨by simp only [hvdcWithstand, ite_eq_left c],
    by simp only [ppmWithstand, ite_eq_left c]⟩

/-- Annex I and Annex VI: between 47.0 and 47.5 Hz an HVDC system must hold 60 seconds, three
    times the 20 seconds of a DC-connected power park module. -/
theorem lowest_band (hv : HvdcTsoPeriods) :
    hvdcWithstand hv 47200 = .forSeconds 60 ∧ ppmWithstand 47200 = .forSeconds 20 :=
  ⟨rfl, rfl⟩

/-- Art. 11(4): the TSO may specify a maximum admissible reduction of active power output only
    if the system frequency falls below 49 Hz. -/
def powerReductionMayBeLimited (f : Nat) : Bool := decide (f < 49000)

/-! ## Rate of change of frequency (Arts. 12, 39(3)) -/

/-- Art. 12: an HVDC system stays connected at a rate of change of frequency (mHz/s) between
    -2.5 and +2.5 Hz/s. -/
def hvdcRocofWithstand (r : Int) : Bool := decide (-2500 ≤ r ∧ r ≤ 2500)

/-- Art. 39(3): a DC-connected power park module stays connected at a rate of change of
    frequency up to plus or minus 2 Hz/s (50 Hz nominal system). -/
def ppmRocofWithstand (r : Int) : Bool := decide (-2000 ≤ r ∧ r ≤ 2000)

/-- Arts. 12 and 39(3): every rate a DC-connected power park module must withstand is also
    withstood by the HVDC system, but not conversely (2.2 Hz/s). -/
theorem rocof_nested (r : Int) (h : ppmRocofWithstand r = true) :
    hvdcRocofWithstand r = true ∧ ¬ (∀ x, hvdcRocofWithstand x = true →
      ppmRocofWithstand x = true) := by
  simp only [ppmRocofWithstand, hvdcRocofWithstand, decide_eq_true_eq] at h ⊢
  refine ⟨by omega, fun hall => ?_⟩
  have := hall 2200 (by decide)
  exact absurd this (by decide)

/-! ## Frequency sensitive modes (Art. 15, Annex II) -/

/-- The FSM parameters specified by the TSO (Annex II, point A, Tables 2 and 3). -/
structure FsmSettings where
  /-- Table 2: frequency response deadband, in mHz (0 to 500). -/
  deadbandMhz : Nat
  /-- Table 2: droop s1 (upward regulation), in hundredths of a percent (minimum 0.1 %). -/
  droopUp : Nat
  /-- Table 2: droop s2 (downward regulation), in hundredths of a percent (minimum 0.1 %). -/
  droopDown : Nat
  /-- Table 2: frequency response insensitivity, in mHz (maximum 30). -/
  insensitivityMhz : Nat
  /-- Table 3: initial delay t1, in milliseconds (maximum 0.5 s). -/
  t1Ms : Nat
  /-- Table 3: time for full activation t2, in seconds (maximum 30 s unless the TSO specifies
      longer activation times). -/
  t2S : Nat
  deriving DecidableEq, Repr

/-- Annex II, point A(1)(a) and (d), Tables 2 and 3: the TSO parameters are within the ranges;
    `longerT2` records that the TSO specified a longer activation time. -/
def FsmSettings.valid (s : FsmSettings) (longerT2 : Bool) : Bool :=
  decide (s.deadbandMhz ≤ 500) && decide (10 ≤ s.droopUp) && decide (10 ≤ s.droopDown)
    && decide (s.insensitivityMhz ≤ 30) && decide (s.t1Ms ≤ 500)
    && (longerT2 || decide (s.t2S ≤ 30))

/-- Annex II, point A(1)(d)(ii): an actual initial delay of activation above 0.5 s must be
    reasonably justified by the HVDC system owner. -/
def fsmDelayNeedsJustification (actualDelayMs : Nat) : Bool := decide (500 < actualDelayMs)

/-- Annex II, point B(1)(a): LFSM-O threshold f1 between and including 50.2 and 50.5 Hz, droop
    S3 from 0.1 % upwards. -/
def lfsmOValid (f1Mhz droop : Nat) : Bool :=
  decide (50200 ≤ f1Mhz ∧ f1Mhz ≤ 50500 ∧ 10 ≤ droop)

/-- Annex II, point C(1)(a): LFSM-U threshold f2 between and including 49.8 and 49.5 Hz, droop
    S4 from 0.1 % upwards. -/
def lfsmUValid (f2Mhz droop : Nat) : Bool :=
  decide (49500 ≤ f2Mhz ∧ f2Mhz ≤ 49800 ∧ 10 ≤ droop)

/-- Annex II with Annex I: every lawful LFSM-O or LFSM-U threshold, and the edges of every
    lawful FSM deadband, lie in the band in which the HVDC system stays connected without time
    limit, so the response is always given while connected. -/
theorem lfsm_thresholds_in_unlimited_band (hv : HvdcTsoPeriods) (f d : Nat)
    (h : lfsmOValid f d = true ∨ lfsmUValid f d = true) : hvdcWithstand hv f = .unlimited := by
  simp only [lfsmOValid, lfsmUValid, decide_eq_true_eq] at h
  apply hvdc_unlimited_band <;> omega

/-- Annex II,
    Table 2 with Annex I: the edges 50 Hz plus or minus deadband of a lawful FSM deadband lie in
    the unlimited band. -/
theorem fsm_deadband_in_unlimited_band (hv : HvdcTsoPeriods) (s : FsmSettings) (b : Bool)
    (h : s.valid b = true) :
    hvdcWithstand hv (50000 - s.deadbandMhz) = .unlimited
      ∧ hvdcWithstand hv (50000 + s.deadbandMhz) = .unlimited := by
  simp only [FsmSettings.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨h1, _⟩, _⟩, _⟩, _⟩, _⟩ := h
  exact ⟨hvdc_unlimited_band hv (by omega) (by omega),
    hvdc_unlimited_band hv (by omega) (by omega)⟩

/-! ## Other figures of Titles II and III -/

/-- Art. 13(1)(b): an initial delay above 10 ms after the TSO triggering signal must be
    reasonably justified by the owner. -/
def activePowerDelayNeedsJustification (delayMs : Nat) : Bool := decide (10 < delayMs)

/-- Art. 13(1)(c): a fast active power reversal taking more than 2 seconds must be reasonably
    justified by the owner. -/
def powerReversalNeedsJustification (reversalMs : Nat) : Bool := decide (2000 < reversalMs)

/-- Art. 22(3)(b), (c): the voltage control deadband (hundredths of a percent of 1 pu) lies
    between zero and 5 %, t1 (ms) between 0.1 and 10 seconds and t2 (s) between 1 and 60
    seconds. -/
def voltageControlValid (deadband t1Ms t2S : Nat) : Bool :=
  decide (deadband ≤ 500 ∧ 100 ≤ t1Ms ∧ t1Ms ≤ 10000 ∧ 1 ≤ t2S ∧ t2S ≤ 60)

/-- Arts. 28 and 41(1): the steady-state voltage change level on energisation or
    synchronisation (hundredths of a percent of the pre-synchronisation voltage) specified by
    the system operator does not exceed 5 %, for HVDC converter stations and DC-connected power
    park modules alike. -/
def synchronisationLevelValid (level : Nat) : Bool := decide (level ≤ 500)

/-- Art. 39(1)(a): a DC-connected power park module processes the fast frequency signal within
    0.1 second from sending to completion of processing. -/
def fastSignalInTime (processingMs : Nat) : Bool := decide (processingMs ≤ 100)

/-! ## Voltage ranges of HVDC converter stations (Art. 18, Annex III) -/

/-- The voltage bases of Annex III (and Annexes VII and VIII). -/
inductive VoltageBase where
  /-- Table 4 (9, 12): at or above 110 kV and up to, not including, 300 kV. -/
  | from110To300
  /-- Table 5 (10, 13): from 300 kV to 400 kV included. -/
  | from300To400
  deriving DecidableEq, Repr

/-- Art. 18(1), (4): the table for a reference 1 pu voltage in volts; `none` means that the
    system operator specifies the requirements (Art. 18(4), Art. 40(1)(d), Art. 48(1)(c)). -/
def voltageBase (v : Nat) : Option VoltageBase :=
  if 110000 ≤ v ∧ v < 300000 then some .from110To300
  else if 300000 ≤ v ∧ v ≤ 400000 then some .from300To400
  else none

/-- The periods "to be established" or "to be specified" in Annex III, in seconds. -/
structure HvdcVoltagePeriods where
  /-- Table 4, Continental Europe, 1.118 to 1.15 pu: not less than 20 minutes. -/
  ceT4High : Nat
  /-- Table 5, Continental Europe, 1.05 to 1.0875 pu: not less than 60 minutes. -/
  ceT5Mid : Nat
  /-- Table 5, Nordic, 1.05 to 1.10 pu: not more than 60 minutes. -/
  nordicT5High : Nat
  deriving DecidableEq, Repr

/-- Annex III: the floors of 20 and 60 minutes and the Nordic ceiling of 60 minutes. -/
def HvdcVoltagePeriods.valid (p : HvdcVoltagePeriods) : Bool :=
  decide (1200 ≤ p.ceT4High) && decide (3600 ≤ p.ceT5Mid) && decide (p.nordicT5High ≤ 3600)

/-- A table band: unlimited from `lo` to `hi`, then `upper` above `hi` up to `cap`
    (Annex III; values in ten-thousandths of a pu). -/
def band2 (lo hi cap : Nat) (upper : Withstand) (u : Nat) : Withstand :=
  if lo ≤ u ∧ u ≤ hi then .unlimited
  else if hi < u ∧ u ≤ cap then upper
  else .notRequired

/-- Annex III, Table 4 (110 kV to 300 kV): minimum operating time at voltage `u`. -/
def table4 (p : HvdcVoltagePeriods) : SynchronousArea → Nat → Withstand
  | .continentalEurope => band2 8500 11180 11500 (.forSeconds p.ceT4High)
  | .nordic => band2 9000 10500 11000 (.forSeconds 3600)
  | .greatBritain => band2 9000 11000 11000 .notRequired
  | .irelandNorthernIreland => band2 9000 11180 11180 .notRequired
  | .baltic => band2 8500 11180 11500 (.forSeconds 1200)

/-- Annex III, Table 5 (300 kV to 400 kV): minimum operating time at voltage `u`. Continental
    Europe has three bands: unlimited to 1.05, the TSO period to 1.0875, 60 minutes to 1.10. -/
def table5 (p : HvdcVoltagePeriods) : SynchronousArea → Nat → Withstand
  | .continentalEurope => fun u =>
    if 8500 ≤ u ∧ u ≤ 10500 then .unlimited
    else if 10500 < u ∧ u ≤ 10875 then .forSeconds p.ceT5Mid
    else if 10875 < u ∧ u ≤ 11000 then .forSeconds 3600
    else .notRequired
  | .nordic => band2 9000 10500 11000 (.forSeconds p.nordicT5High)
  | .greatBritain => band2 9000 10500 11000 (.forSeconds 900)
  | .irelandNorthernIreland => band2 9000 10500 10500 .notRequired
  | .baltic => band2 8800 10970 11500 (.forSeconds 1200)

/-- Art. 18(1) and Annex III: the minimum operating time of an HVDC converter station at
    voltage `u` for the reference voltage `base`. -/
def hvdcVoltageWithstand (p : HvdcVoltagePeriods) (a : SynchronousArea) :
    VoltageBase → Nat → Withstand
  | .from110To300 => table4 p a
  | .from300To400 => table5 p a

/-- Annex III: at the reference 1 pu voltage every HVDC converter station operates without
    time limit, in every area and for both bases. -/
theorem one_pu_unlimited (p : HvdcVoltagePeriods) (a : SynchronousArea) (b : VoltageBase) :
    hvdcVoltageWithstand p a b 10000 = .unlimited := by
  cases b <;> cases a <;> rfl

/-- Annex III, Table 5: with lawful periods, a Continental Europe station holds at least
    60 minutes anywhere between 1.05 and 1.10 pu. -/
theorem ce_table5_sixty_minutes (p : HvdcVoltagePeriods) (hp : p.valid = true) {u : Nat}
    (h1 : 10500 < u) (h2 : u ≤ 11000) :
    covers (hvdcVoltageWithstand p .continentalEurope .from300To400 u) (.forSeconds 3600)
      = true := by
  simp only [HvdcVoltagePeriods.valid, Bool.and_eq_true, decide_eq_true_eq] at hp
  simp only [hvdcVoltageWithstand, table5]
  have c1 : ¬ (8500 ≤ u ∧ u ≤ 10500) := by omega
  by_cases c2 : 10500 < u ∧ u ≤ 10875
  · simp only [ite_eq_right c1, ite_eq_left c2, covers, decide_eq_true_eq]; omega
  · have c3 : 10875 < u ∧ u ≤ 11000 := by omega
    simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_left c3, covers, decide_eq_true_eq]; omega

/-- Annex III, Table 4: at 1.12 pu a Great Britain station need not stay connected while a
    Continental Europe station must (for at least 20 minutes under lawful periods). -/
theorem gb_vs_ce_at_1_12 (p : HvdcVoltagePeriods) :
    hvdcVoltageWithstand p .greatBritain .from110To300 11200 = .notRequired
      ∧ hvdcVoltageWithstand p .continentalEurope .from110To300 11200
        = .forSeconds p.ceT4High :=
  ⟨rfl, rfl⟩

/-! ## Voltage ranges of DC-connected PPMs and remote-end stations (Arts. 40, 48) -/

/-- The periods "to be specified" in Annex VII, Tables 9 and 10 (and Annex VIII, Tables 12 and
    13), in seconds. -/
structure DcVoltageSpec where
  /-- Table 9 (12), 1.10 pu to 1.118 (1.12) pu: unlimited unless the system operator specifies
      otherwise (`some s`). -/
  upper : Option Nat
  /-- Table 9 (12), 1.118 (1.12) pu to 1.15 pu. -/
  top : Nat
  /-- Table 10 (13), 1.05 pu to 1.15 pu (one period for the possible sub-ranges). -/
  t10High : Nat
  deriving DecidableEq, Repr

/-- Annexes VII and VIII share one structure; `bound` is 1.118 pu (Table 9) or 1.12 pu
    (Table 12). -/
def dcVoltageWithstand (bound : Nat) (s : DcVoltageSpec) : VoltageBase → Nat → Withstand
  | .from110To300 => fun u =>
    if 9000 ≤ u ∧ u ≤ 11000 then .unlimited
    else if 8500 ≤ u ∧ u < 9000 then .forSeconds 3600
    else if 11000 < u ∧ u ≤ bound then
      (match s.upper with
       | none => .unlimited
       | some t => .forSeconds t)
    else if bound < u ∧ u ≤ 11500 then .forSeconds s.top
    else .notRequired
  | .from300To400 => fun u =>
    if 9000 ≤ u ∧ u ≤ 10500 then .unlimited
    else if 8500 ≤ u ∧ u < 9000 then .forSeconds 3600
    else if 10500 < u ∧ u ≤ 11500 then .forSeconds s.t10High
    else .notRequired

/-- Art. 40(1)(a) and Annex VII, Tables 9 and 10: DC-connected power park modules. -/
def ppmVoltageWithstand : DcVoltageSpec → VoltageBase → Nat → Withstand :=
  dcVoltageWithstand 11180

/-- Art. 48(1)(a) and Annex VIII, Tables 12 and 13: remote-end HVDC converter stations. -/
def remoteEndVoltageWithstand : DcVoltageSpec → VoltageBase → Nat → Withstand :=
  dcVoltageWithstand 11200

/-- Annexes VII and VIII: up to 1.118 pu the requirements of DC-connected power park modules
    and remote-end converter stations coincide. -/
theorem ppm_remoteEnd_agree (s : DcVoltageSpec) (b : VoltageBase) {u : Nat} (h : u ≤ 11180) :
    ppmVoltageWithstand s b u = remoteEndVoltageWithstand s b u := by
  cases b
  · simp only [ppmVoltageWithstand, remoteEndVoltageWithstand, dcVoltageWithstand]
    by_cases c1 : 9000 ≤ u ∧ u ≤ 11000
    · simp only [ite_eq_left c1]
    by_cases c2 : 8500 ≤ u ∧ u < 9000
    · simp only [ite_eq_right c1, ite_eq_left c2]
    by_cases c3 : 11000 < u
    · have d : 11000 < u ∧ u ≤ 11180 := ⟨c3, h⟩
      have e : 11000 < u ∧ u ≤ 11200 := ⟨c3, by omega⟩
      simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_left d, ite_eq_left e]
    · have d : ¬ (11000 < u ∧ u ≤ 11180) := by omega
      have e : ¬ (11000 < u ∧ u ≤ 11200) := by omega
      have d2 : ¬ (11180 < u ∧ u ≤ 11500) := by omega
      have e2 : ¬ (11200 < u ∧ u ≤ 11500) := by omega
      simp only [ite_eq_right c1, ite_eq_right c2, ite_eq_right d, ite_eq_right e,
          ite_eq_right d2, ite_eq_right e2]
  · rfl

/-- Annexes VII and VIII: between 1.118 and 1.12 pu (110 kV to 300 kV) a DC-connected power park
    module is in the band to be specified while a remote-end station is still unlimited unless
    specified otherwise. -/
theorem ppm_remoteEnd_differ (s : DcVoltageSpec) (h : s.upper = none) :
    ppmVoltageWithstand s .from110To300 11190 = .forSeconds s.top
      ∧ remoteEndVoltageWithstand s .from110To300 11190 = .unlimited := by
  simp [ppmVoltageWithstand, remoteEndVoltageWithstand, dcVoltageWithstand, h]

/-! ## U-Q/Pmax profiles (Arts. 20, 40(2), 48(2), Annexes IV, VII, VIII) -/

/-- Annex IV, Table 6: maximum range of Q/Pmax of the inner envelope (ten-thousandths). -/
def innerQ : SynchronousArea → Nat
  | .continentalEurope => 9500
  | .nordic => 9500
  | .greatBritain => 9500
  | .irelandNorthernIreland => 10800
  | .baltic => 10000

/-- Annex IV, Table 6: maximum range of steady-state voltage of the inner envelope
    (ten-thousandths of a pu). -/
def innerU : SynchronousArea → Nat
  | .continentalEurope => 2250
  | .nordic => 1500
  | .greatBritain => 2250
  | .irelandNorthernIreland => 2180
  | .baltic => 2200

/-- Art. 20(2)(a), (b): the U-Q/Pmax profile of an HVDC converter station respects the Table 6
    dimensions of its synchronous area. -/
def hvdcProfileValid (a : SynchronousArea) (qRange uRange : Nat) : Bool :=
  decide (qRange ≤ innerQ a ∧ uRange ≤ innerU a)

/-- Art. 40(2)(b)(i) and Annex VII, Table 11: the profile of a DC-connected power park module has
    a Q/Pmax width from 0 to 0.95 and a steady-state voltage range from 0.1 to 0.225 pu. -/
def ppmProfileValid (qRange uRange : Nat) : Bool :=
  decide (qRange ≤ 9500 ∧ 1000 ≤ uRange ∧ uRange ≤ 2250)

/-- Art. 48(2)(b) and Annex VIII, Table 14: the profile of a remote-end station has at most a
    Q/Pmax range of 0.95 and a steady-state voltage range of 0.225 pu. -/
def remoteEndProfileValid (qRange uRange : Nat) : Bool :=
  decide (qRange ≤ 9500 ∧ uRange ≤ 2250)

/-- Annex VIII, Table 14 and Annex IV, Table 6: the remote-end limits are those of Continental
    Europe. -/
theorem remoteEnd_eq_ce (q u : Nat) :
    remoteEndProfileValid q u = hvdcProfileValid .continentalEurope q u := rfl

/-- Annex VII, Table 11 and Annex VIII, Table 14: every lawful PPM profile size is also within
    the remote-end limits. -/
theorem ppm_profile_within_remoteEnd (q u : Nat) (h : ppmProfileValid q u = true) :
    remoteEndProfileValid q u = true := by
  simp only [ppmProfileValid, remoteEndProfileValid, decide_eq_true_eq] at h ⊢
  omega

/-! ## Fault ride through (Art. 25, Annex V) -/

/-- The parameters of the voltage-against-time profile of Annex V, Figure 6. -/
structure FrtProfile where
  /-- Uret, retained voltage during the fault (ten-thousandths of a pu). -/
  uRet : Nat
  /-- Urec1 (ten-thousandths of a pu). -/
  uRec1 : Nat
  /-- Urec2 (ten-thousandths of a pu). -/
  uRec2 : Nat
  /-- tclear, in milliseconds. -/
  tClear : Nat
  /-- trec1, in milliseconds. -/
  tRec1 : Nat
  /-- trec2, in milliseconds. -/
  tRec2 : Nat
  deriving DecidableEq, Repr

/-- Art. 25(1) and Annex V, Table 7: Uret 0 to 0.30 pu, tclear 0.14 to 0.25 s, Urec1 0.25 to
    0.85 pu, trec1 1.5 to 2.5 s, Urec2 0.85 to 0.90 pu, trec2 from trec1 to 10 s. -/
def FrtProfile.valid (p : FrtProfile) : Bool :=
  decide (p.uRet ≤ 3000 ∧ 140 ≤ p.tClear ∧ p.tClear ≤ 250 ∧ 2500 ≤ p.uRec1
    ∧ p.uRec1 ≤ 8500
    ∧ 1500 ≤ p.tRec1 ∧ p.tRec1 ≤ 2500 ∧ 8500 ≤ p.uRec2 ∧ p.uRec2 ≤ 9000
    ∧ p.tRec1 ≤ p.tRec2 ∧ p.tRec2 ≤ 10000)

/-- Annex V, Table 7: in a lawful profile the instants follow each other (fault cleared before
    trec1, trec1 not after trec2) and Urec1 is not above Urec2. -/
theorem frt_ordered (p : FrtProfile) (h : p.valid = true) :
    p.tClear < p.tRec1 ∧ p.tRec1 ≤ p.tRec2 ∧ p.uRec1 ≤ p.uRec2 := by
  simp only [FrtProfile.valid, decide_eq_true_eq] at h
  omega

/-- Annex V, Table 7: the ranges do not force Uret below Urec1 (0.30 pu retained voltage with a
    0.25 pu Urec1 is within the table). -/
theorem frt_uret_may_exceed_urec1 :
    ∃ p : FrtProfile, p.valid = true ∧ p.uRec1 < p.uRet :=
  ⟨⟨3000, 2500, 8500, 140, 1500, 1500⟩, by decide, by decide⟩

/-! ## Operational notification (Arts. 55 to 64) -/

/-- The notifications of Title V, reused from Regulation (EU) 2016/631. -/
abbrev Notification := GridConnectionGenerators.Notification

/-- Arts. 55(3) and 60(4): the procedure for a new HVDC system or a new DC-connected power park
    module: EON, ION, FON. -/
def procedure : List Notification := [.eon, .ion, .fon]

/-- Arts. 55(3) and 60(4) with Art. 33 of Regulation (EU) 2016/631: the procedure is the one of
    a type D power-generating module. -/
theorem procedure_eq_typeD : procedure = GridConnectionGenerators.procedure .D := rfl

/-- Arts. 3(3), 55(1) and 60(1): the operational notification procedure is required for a new
    system or module in scope, except for TSO-linked embedded systems (Art. 3(3) excludes
    Arts. 55 to 59). -/
def notificationRequired (s : ScopeFacts) (h : HistoryFacts) : Bool :=
  s.inScope && !isExisting h && !s.art3_3Excludes 55

/-- The status of a system or module in its procedure (Arts. 56 to 59, 61 to 64), reused from
    Regulation (EU) 2016/631: `mayEnergise` matches Arts. 56(1), 61(1) and `mayGenerate`
    Arts. 57(1), 58(1), 59(4), (6), 62(1), 63(1), 64(4), (6). -/
abbrev Status := GridConnectionGenerators.DStatus

/-- Arts. 56(2) and 61(2): an EON is issued once preparation is complete, including agreement on
    the protection and control settings. -/
abbrev eonIssuable := GridConnectionGenerators.eonIssuable

/-- The data and study review documents of Art. 57(3) (HVDC systems) and Art. 62(3) (DC-connected
    power park modules). -/
structure IonDocuments where
  /-- Arts. 57(3)(a), 62(3)(a): itemised statement of compliance. -/
  statement : Bool
  /-- Arts. 57(3)(b), 62(3)(b): detailed technical data. -/
  technicalData : Bool
  /-- Arts. 57(3)(c), 62(3)(c): equipment certificates relied upon. -/
  certificates : Bool
  /-- Arts. 57(3)(d), 62(3)(d): simulation models (or a replica of the control system). -/
  models : Bool
  /-- Arts. 57(3)(e), 62(3)(e): performance studies. -/
  studies : Bool
  /-- Arts. 57(3)(f), 62(3)(f): details of intended compliance tests. -/
  intendedTests : Bool
  /-- Art. 57(3)(g): practical method of completing the tests (HVDC systems only). -/
  testMethod : Bool
  deriving DecidableEq, Repr

/-- Arts. 57(3) and 62(3): the documents are complete; point (g) is required only for HVDC
    systems (`hvdc = true`). -/
def IonDocuments.complete (d : IonDocuments) (hvdc : Bool) : Bool :=
  d.statement && d.technicalData && d.certificates && d.models && d.studies && d.intendedTests
    && (!hvdc || d.testMethod)

/-- Arts. 57(4) and 62(4): an ION may be held for at most 24 months. -/
abbrev ionMaxEnd := GridConnectionGenerators.ionMaxEnd

/-- Art. 57(4), (5): the ION validity of an HVDC system stays within 24 months (extension on
    substantial progress) or goes beyond only on a derogation requested before the 24 months
    expire (the same rule as Art. 35(4), (5) of Regulation (EU) 2016/631). -/
abbrev hvdcIonPeriodLawful := GridConnectionGenerators.ionPeriodLawful

/-- Art. 62(4), (5): the ION validity of a DC-connected power park module stays within
    24 months (extension on substantial progress) or goes beyond on a derogation requested under
    Title VII; Art. 62(5) sets no "before expiry" condition. -/
def ppmIonPeriodLawful (issued newEnd : Date) (isExtension substantialProgress : Bool)
    (derogationRequested : Option Date) (derogationGranted : Bool) : Bool :=
  if newEnd ≤ ionMaxEnd issued then !isExtension || substantialProgress
  else derogationRequested.isSome && derogationGranted

/-- Arts. 57(5) and 62(5): a derogation requested on the last day of the 24 months saves the ION
    of a DC-connected power park module but not that of an HVDC system. -/
theorem ion_request_on_expiry (issued newEnd : Date) (h : ¬ newEnd ≤ ionMaxEnd issued) :
    ppmIonPeriodLawful issued newEnd true true (some (ionMaxEnd issued)) true = true
      ∧ hvdcIonPeriodLawful issued newEnd true true (some (ionMaxEnd issued)) true = false := by
  have : ¬ ionMaxEnd issued < ionMaxEnd issued := Nat.lt_irrefl _
  simp [ppmIonPeriodLawful, GridConnectionGenerators.ionPeriodLawful, h, this]

/-- Arts. 58(2), (4) and 63(2), (4): a FON is issued after removal of the incompatibilities (or
    compliance with a derogation granted for them) and completion of the data and study review. -/
abbrev fonIssuable := GridConnectionGenerators.fonIssuableD

/-- Art. 58(4), third subparagraph: after rejection of a derogation, either party may refer the
    unresolved incompatibility of an HVDC system to the regulatory authority after a reasonable
    time frame and in any case six months after the notification of the rejection (Art. 63(4)
    has no such referral for DC-connected power park modules). -/
abbrev fonReferralOpen := GridConnectionGenerators.fonReferralOpen

/-- Arts. 59(2) and 64(2): a LON is required if the circumstances are expected to persist for
    more than three months. -/
abbrev lonRequired := GridConnectionGenerators.lonRequired

/-- Arts. 59(3)(c), (5) and 64(3)(c), (5): a LON lasts at most 12 months, extended within that
    limit on substantial progress, or further on a derogation requested before expiry. -/
abbrev lonPeriodLawful := GridConnectionGenerators.lonPeriodLawful

/-- Art. 59(7): the HVDC system owner refers a refusal to the regulatory authority within six
    months of the notification of the decision (Art. 64 has no such paragraph). -/
abbrev lonReferralInTime := GridConnectionGenerators.lonReferralInTime

/-- Arts. 59(3)(c) and 64(3)(c): without a derogation no LON runs beyond 12 months. -/
theorem lon_capped (issued newEnd currentEnd : Date) (ext sp : Bool) (r : Option Date)
    (h : issued.addMonths 12 < newEnd) :
    lonPeriodLawful issued newEnd currentEnd ext sp r false = false :=
  GridConnectionGenerators.lon_capped issued newEnd currentEnd ext sp r h

/-- Art. 3(3): a TSO-linked embedded system does not go through the operational notification
    procedure. -/
theorem tsoLinked_embedded_no_notification (s : ScopeFacts) (h : HistoryFacts)
    (hk : s.kind = .embeddedTransmission) (ht : s.tsoLinked = true) :
    notificationRequired s h = false := by
  cases s
  simp_all [notificationRequired, ScopeFacts.art3_3Excludes, art3_3Articles]

/-! ## Derogations (Arts. 77 to 83) -/

/-- Art. 78(1): last day for publishing and notifying the derogation criteria, nine months after
    entry into force. -/
def criteriaDeadline : Date := entryIntoForceDate.addMonths 9

/-- Art. 78(2): the criteria are reviewed at most once every year. -/
abbrev criteriaReviewAllowed := GridConnectionGenerators.criteriaReviewAllowed

/-- Art. 78(2), second sentence: changed criteria do not apply to requests already made. -/
abbrev newCriteriaApply := GridConnectionGenerators.newCriteriaApply

/-- Art. 78(3): pending the decision, the regulatory authority may suspend compliance with the
    requirements concerned from the day of filing. -/
abbrev complianceSuspended := GridConnectionGenerators.complianceSuspended

/-- Art. 79(2): a request by an owner or prospective owner. -/
structure OwnerRequest where
  /-- Art. 79(2)(a) to (e), the same items as Art. 62(2) of Regulation (EU) 2016/631. -/
  base : GridConnectionGenerators.OwnerRequest
  /-- Art. 79(2)(f): the request concerns a DC-connected power park module connected to one or
      more remote-end HVDC converter stations. -/
  remoteEnd : Bool
  /-- Art. 79(2)(f): evidence that the converter station is not affected, or the agreement of
      its owner. -/
  remoteEndEvidence : Bool
  /-- Art. 81(1): the request concerns only Art. 40(1)(b), (c), Art. 40(2)(a), (b) or
      Arts. 41 to 45, for a module with a single connection to a single synchronous area. -/
  art81Relief : Bool
  deriving DecidableEq, Repr

/-- Arts. 79(2) and 81(1): the request is complete; points (d) and (e) are not required where
    Art. 81(1) applies, point (f) only for modules connected to remote-end stations. -/
def OwnerRequest.complete (r : OwnerRequest) : Bool :=
  r.base.identification && r.base.description && r.base.provisions
    && (r.art81Relief || (r.base.reasoningAndCba && r.base.noAdverseCrossBorderEffect))
    && (!r.remoteEnd || r.remoteEndEvidence)

/-- Art. 79(2) with Art. 62(2) of Regulation (EU) 2016/631: without point (f) and without the
    Art. 81 relief, the request is complete exactly when an RfG request would be. -/
theorem complete_as_rfg (r : OwnerRequest) (h1 : r.remoteEnd = false)
    (h2 : r.art81Relief = false) : r.complete = r.base.complete := by
  cases r with
  | mk b _ _ _ =>
    cases b
    simp_all [OwnerRequest.complete, GridConnectionGenerators.OwnerRequest.complete,
      Bool.and_assoc]

/-- Art. 81(1): a request under the relief is complete without cost-benefit analysis and
    without the cross-border demonstration. -/
theorem art81_relief_no_cba (r : OwnerRequest) (h : r.art81Relief = true)
    (hi : r.base.identification = true) (hd : r.base.description = true)
    (hp : r.base.provisions = true) (hf : r.remoteEnd = false) : r.complete = true := by
  simp [OwnerRequest.complete, h, hi, hd, hp, hf]

/-- Art. 79(3): completeness confirmed within two weeks of receipt (day number). -/
abbrev completenessDeadline := GridConnectionGenerators.completenessDeadline

/-- Art. 79(3), Art. 80(4): missing information within one month of receipt of the request for
    it, otherwise the request is deemed withdrawn. -/
abbrev deemedWithdrawnIncomplete := GridConnectionGenerators.deemedWithdrawnArt62_3

/-- Art. 79(5): the TSO assessment (system on a distribution network) within two months. -/
abbrev tsoAssessmentDeadline := GridConnectionGenerators.tsoAssessmentDeadline

/-- Art. 79(6): forwarding to the regulatory authority within six months of receipt, plus one
    month if the operator sought information and two if it asked for a TSO assessment. -/
abbrev forwardDeadline := GridConnectionGenerators.forwardDeadline

/-- Art. 79(7), Art. 80(6), (7): decision within six months from the day after receipt, with the
    three additional months running from receipt of the complete information. -/
abbrev decisionDeadline := GridConnectionGenerators.decisionDeadline

/-- Art. 79(8), Art. 80(7): information requested by the regulatory authority within two months,
    otherwise deemed withdrawn unless extended or stated complete with reasons. -/
abbrev deemedWithdrawnByAuthority := GridConnectionGenerators.deemedWithdrawnByAuthority

/-- Art. 80(3): for a DSO or CDSO request the regulatory authority asks the TSO within two
    weeks. -/
abbrev askTsoDeadline := GridConnectionGenerators.askTsoDeadline

/-- Art. 80(5): the TSO assessment within six months, plus one month if it sought information. -/
abbrev operatorRequestTsoDeadline := GridConnectionGenerators.art63TsoDeadline

/-- Art. 80(6): for a DSO or CDSO request the decision period runs from receipt of the TSO
    assessment. -/
abbrev operatorRequestDecisionStart := GridConnectionGenerators.art63DecisionStart

/-- Art. 82(1): the next consolidated register is due at the latest six months after the last
    one. -/
def registerDue (lastProvided : Date) : Date := lastProvided.addMonths 6

/-- Art. 83(2), Art. 79(11): who may recommend revocation of a derogation for lack of
    justification. -/
inductive Recommender where
  /-- Art. 83(2), first sentence: the Agency. -/
  | agency
  /-- Art. 83(2), second sentence: the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Arts. 79(11) and 80(11): the regulatory authority may revoke a derogation if its
    circumstances and reasons no longer apply or on a reasoned recommendation of the Commission
    or the Agency. -/
def mayRevoke (circumstancesGone : Bool) (recommendation : Option Recommender) : Bool :=
  circumstancesGone || recommendation.isSome

/-! ## Regulatory aspects, guidance and monitoring (Arts. 5, 75, 76) -/

/-- Art. 5(4): proposals for requirements of general application within two years of entry into
    force. -/
def generalRequirementsDeadline : Date := entryIntoForceDate.addMonths 24

/-- Art. 5(5): after six months without agreement from a first proposal, each party may ask the
    regulatory authority to decide. -/
abbrev mayAskRegulator := GridConnectionGenerators.mayAskRegulator

/-- Art. 5(6): competent entities decide on proposals within six months of receipt. -/
def proposalDecisionDeadline (receipt : Date) : Nat := (Period.months 6).lastDay receipt

/-- Art. 5(8): complaint decision within two months, plus two months where information is
    sought, plus any extension agreed by the complainant. -/
abbrev complaintDeadline := GridConnectionGenerators.complaintDeadline

/-- Art. 75(1): first non-binding guidance no later than six months after entry into force. -/
def guidanceDeadline : Date := entryIntoForceDate.addMonths 6

/-- Art. 75(1): guidance thereafter every two years. -/
def nextGuidanceDue (lastGuidance : Date) : Date := lastGuidance.addMonths 24

/-- Art. 76(2): the list of information for monitoring by 12 months after entry into force. -/
def monitoringListDeadline : Date := entryIntoForceDate.addMonths 12

/-- Arts. 4(2)(b), 5(4), 75(1), 76(2), 78(1) and 86: the early time limits fall in the order
    guidance, derogation criteria, monitoring list, contracts and general requirements, and all
    before the application date. -/
theorem early_deadlines_ordered :
    guidanceDeadline < criteriaDeadline ∧ criteriaDeadline < monitoringListDeadline
      ∧ monitoringListDeadline < contractDeadline
      ∧ contractDeadline = generalRequirementsDeadline
      ∧ contractNotificationDeadline < applicationDate := by decide

end EuLaw.Energy.HVDCConnection
