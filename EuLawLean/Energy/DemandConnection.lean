import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.SystemOperation2017
import EuLawLean.Energy.GridConnectionGenerators

/-!
# Regulation (EU) 2016/1388: network code on demand connection (DCC)

Commission Regulation (EU) 2016/1388 of 17 August 2016 establishing a Network Code on Demand
Connection, OJ L 223, 18.8.2016, p. 10, ELI <http://data.europa.eu/eli/reg/2016/1388/oj>,
CELEX 32016R1388.

## Version used

The only consolidated version on EUR-Lex, `02016R1388-20160818`, which is the original text,
read on EUR-Lex on 25 December 2026. EUR-Lex shows the act as "In force"; no amending or
repealing act is listed. The legal basis, Regulation (EC) No 714/2009, has since been replaced
by Regulation (EU) 2019/943, which keeps network codes adopted under it in force; that is
background only. A revision of the connection network codes was being prepared by ACER and
ENTSO-E; no revised act had been published on EUR-Lex on the date of reading, and none is
modelled.

## Checked figures and rules

* Art. 59: entry into force on the twentieth day after publication (18 August 2016 + 20 days =
  7 September 2016); the requirements apply from three years after publication (18 August
  2019), except Art. 4(2)(b), Art. 6, Art. 51, Art. 56 and Art. 57.
* Art. 3(2), Art. 5(1), (2): islands not synchronous with any of the five areas, storage
  devices, and pump-storage modules with both modes are outside the scope; a pumping-only module
  is treated as a demand facility.
* Art. 4(2): existing if connected on 7 September 2016, or if the contract for the main demand
  equipment or the demand unit was concluded by 7 September 2018 and notified within 30 months
  of entry into force (7 March 2019). Art. 4(1)(a): the substantial modification route for
  existing demand units only above 1 000 V.
* Annex I (Art. 12(1)): the frequency bands and minimum operating times of the five synchronous
  areas, proved identical to Table 2 of Regulation 2016/631.
* Annex II (Art. 13(1)): the two voltage tables (110 kV to below 300 kV; 300 kV to 400 kV),
  with 0,90, 1,05, 1,097, 1,10, 1,118 and 1,15 pu, the "20 to 60 minutes" and "not more than
  60 minutes" TSO periods; Art. 13(4) (Spain, 1,05 to 1,0875 pu unlimited) and Art. 13(5)
  (Baltic, Continental Europe ranges at 400 kV).
* Art. 15(1), (2): reactive power range not wider than 48 % of the larger of maximum import and
  export capability (0,9 power factor, checked), and the 25 % active power floor.
* Art. 19(1)(c): low frequency demand disconnection from at least 47 to 50 Hz in steps of
  0,05 Hz, at most 150 ms, voltage lock-out within 30 to 90 % of 1 pu.
* Arts. 22 to 26: EON, ION (at most 24 months), FON, LON (applied for when the circumstances are
  expected to last more than three months, at most 12 months), incidents reported within 24
  hours, referrals within six months; proved to coincide with Arts. 34 to 37 of Regulation
  2016/631.
* Arts. 27 to 30: the five demand response services, remote and autonomous; the voltage rule
  of Arts. 28(2)(b), (c) and 29(2)(b), (c) (110 kV); the 500 ms RoCoF window; the dead band
  around 50,00 Hz with the direction of response, 5-minute random delay, 0,2 s update, 0,01 Hz
  detection, 0,05 Hz offset; very fast active power control within 2 seconds.
* Arts. 31 to 33: installation document at or below 1 000 V (five items, before the market
  offer), DRUD and FON above 1 000 V.
* Arts. 50 to 54: derogation criteria within nine months (7 June 2017), yearly review; request
  content; two weeks, one month, six months (plus one and two), six months from the day after
  receipt (plus three), two months; third party requests at or below 1 000 V; register every six
  months.
* Arts. 4(5), 4(7), 6(4), 6(5), 6(6), 6(8), 9(1), 14, 48(3), (4), 56(1), 57(2), 58(2): the other
  time limits.

## Assumptions

* Units: frequency in millihertz, voltage in volts, per unit voltages in ten-thousandths of
  1 pu (0,90 pu is 9000), durations in seconds (milliseconds where stated), powers in kW or
  kvar.
* Annexes I and II: a value on a shared boundary belongs to the band nearer the nominal value
  (50 Hz, 1 pu), as in `GridConnectionGenerators`. "To be specified by each TSO" periods are
  inputs checked against their limits. Agreed wider ranges (Art. 12(2)) are not modelled.
* Annex II: the voltage base classes are 110 kV up to (not including) 300 kV, and 300 kV to
  400 kV inclusive; below 110 kV the TSO specifies the range (Art. 13(7)); bases above 400 kV
  are outside the tables.
* Art. 13(4) and (5) are options of a TSO: they are modelled as flags, and they take effect only
  in their own area and voltage class.
* Art. 4(2)(b): the contract notification within 30 months is read as a condition of existing
  status, as in `GridConnectionGenerators`. The Member State option of the third subparagraph is
  an override decided by the regulatory authority.
* Art. 29(2)(d), (e): the dead band is symmetric around 50,00 Hz with a TSO-specified half
  width; a frequency on its edge is inside the dead band.
* Art. 19(1)(c)(i): "adjustable in steps of 0,05 Hz" is read as: the step divides 50 mHz, so
  every multiple of 0,05 Hz in the range can be set.
* Time limits "by", "within" and "not sooner than" N months are computed with `Date.addMonths`
  or the periods of Regulation 1182/71 (`Period.lastDay`); the roll-over of a last day falling
  on a holiday or weekend is not applied.
* Art. 25(4), third subparagraph: the referral right arises when the incompatibility is
  unresolved after a reasonable time frame, and in any case six months after the notification
  of the rejection.

Not modelled: definitions beyond Art. 2(1), (2), (4), (6), (22); Art. 5(3) (industrial sites);
Arts. 7, 8, 10, 11; the content of Arts. 16, 18, 20 and 21; low voltage disconnection and tap
changer blocking (Art. 19(2), (3)) beyond their being TSO options; Art. 28(2)(d) to (j), (l)
and Art. 28(3) beyond flags; compliance testing, simulation and monitoring (Arts. 36 to 47);
the content of the cost-benefit analysis (Art. 49); monitoring of derogations (Art. 55) and
implementation (Art. 57) beyond the dates.
-/

namespace EuLaw.Energy.DemandConnection

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
open EuLaw.Energy.GridConnectionGenerators (SynchronousArea Withstand TsoPeriods min30 min90)

/-! ## Dates (Art. 59) -/

/-- Publication in the Official Journal, OJ L 223, 18.8.2016 (Art. 59, first paragraph). -/
def publication : Date := ⟨2016, 8, 18⟩

/-- Art. 59, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 59, second paragraph: the requirements apply from three years after publication. -/
def applicationDate : Date := publication.addMonths 36

/-- The provisions applying without waiting for the application date (Art. 59, second
    paragraph: "without prejudice to Article 4(2)(b), Article 6, Article 51, Article 56 and
    Article 57"). -/
inductive EarlyProvision where
  /-- Art. 4(2)(b): the contract rule for existing facilities and units. -/
  | art4_2b
  /-- Art. 6: regulatory aspects. -/
  | art6
  /-- Art. 51: derogation criteria. -/
  | art51
  /-- Art. 56: non-binding guidance. -/
  | art56
  /-- Art. 57: monitoring. -/
  | art57
  deriving DecidableEq, Repr

/-- Art. 59, second paragraph: date from which a provision applies; `none` stands for the
    requirements in general. The early provisions are read as applying from entry into force. -/
def appliesFrom : Option EarlyProvision → Date
  | some _ => entryIntoForceDate
  | none => applicationDate

/-- Art. 59: the early provisions apply before the general requirements. -/
theorem early_before_general (p : EarlyProvision) :
    appliesFrom (some p) < appliesFrom none := by
  cases p <;> decide

/-- Art. 59 and Art. 72 of Regulation 2016/631: the demand connection code was published later
    and applies later than the generators code. -/
theorem applies_after_rfg : GridConnectionGenerators.applicationDate < applicationDate := by
  decide

/-! ## Subjects and scope (Arts. 1, 3, 5) -/

/-- The four kinds of subject of the code (Art. 1(1), Art. 3(1)). -/
inductive Subject where
  /-- Art. 1(1)(a), Art. 2(2): a transmission-connected demand facility. -/
  | tcDemandFacility
  /-- Art. 1(1)(b), Art. 2(3): a transmission-connected distribution facility. -/
  | tcDistributionFacility
  /-- Art. 1(1)(c): a distribution system, closed (Art. 2(5)) or not. -/
  | distributionSystem (closed : Bool)
  /-- Art. 1(1)(d), Art. 2(4): a demand unit used by a demand facility or a closed distribution
      system to provide demand response services to relevant system operators and TSOs. -/
  | demandUnit
  deriving DecidableEq, Repr

/-- How a pump-storage installation operates (Art. 5(1), (2)). -/
inductive PumpStorage where
  /-- Art. 5(1): a pump-storage power generating module with both generating and pumping
      operation mode. -/
  | generatingAndPumping
  /-- Art. 5(2): a pumping module within a pump-storage station that only provides pumping
      mode. -/
  | pumpingOnly
  deriving DecidableEq, Repr

/-- Facts relevant to the exclusions of Art. 3(2) and Art. 5(1). -/
structure ScopeFacts where
  /-- Art. 3(2)(a): the synchronous area of the system; `none` is the system of an island not
      operated synchronously with any of the five areas. -/
  area : Option SynchronousArea
  /-- Art. 3(2)(b): a storage device. -/
  storage : Bool
  /-- Art. 5(1), (2): the pump-storage mode, if the installation is a pump-storage one. -/
  pumpStorage : Option PumpStorage
  deriving DecidableEq, Repr

/-- Art. 3(2) and Art. 5(1): the Regulation does not apply to non-synchronous islands, to storage
    devices other than pumping-only modules, and to pump-storage modules with both modes. -/
def ScopeFacts.excluded (s : ScopeFacts) : Bool :=
  s.area.isNone
    || s.pumpStorage == some .generatingAndPumping
    || (s.storage && s.pumpStorage != some .pumpingOnly)

/-- Art. 5(2) with Art. 3(2)(b): a pumping-only module in a synchronous area is within scope,
    although it is a storage device. -/
theorem pumpingOnly_in_scope (a : SynchronousArea) (st : Bool) :
    ({ area := some a, storage := st, pumpStorage := some .pumpingOnly } : ScopeFacts).excluded
      = false := by
  cases st <;> rfl

/-- Art. 5(1): a pump-storage module with both modes is excluded even in a synchronous area. -/
theorem generatingAndPumping_excluded (a : SynchronousArea) (st : Bool) :
    ({ area := some a, storage := st, pumpStorage := some .generatingAndPumping }
      : ScopeFacts).excluded = true := by
  cases st <;> rfl

/-- Art. 3(3): several demand units of a demand facility or closed distribution system count as
    one if they cannot be operated independently or can reasonably be considered combined. -/
def treatedAsOneUnit (independentlyOperable reasonablyCombined : Bool) : Bool :=
  !independentlyOperable || reasonablyCombined

/-! ## Existing and new (Art. 4) -/

/-- Art. 4(2)(b): last day to conclude the contract for the main demand equipment or the demand
    unit, two years after entry into force. -/
def contractDeadline : Date := entryIntoForceDate.addMonths 24

/-- Art. 4(2)(b): last day to notify the conclusion of the contract to the relevant system
    operator and TSO, 30 months after entry into force. -/
def contractNotificationDeadline : Date := entryIntoForceDate.addMonths 30

/-- Facts deciding whether a subject is existing (Art. 4(2)). -/
structure HistoryFacts where
  /-- Art. 4(2)(a): date of connection to the network, if connected. -/
  connected : Option Date
  /-- Art. 4(2)(b): date of the final and binding contract for the purchase of the main demand
      equipment (Art. 2(6)) or of the demand unit. -/
  contract : Option Date
  /-- Art. 4(2)(b): date of the notification of the contract. -/
  contractNotified : Option Date
  /-- Art. 4(2), third subparagraph: determination by the regulatory authority where the Member
      State so provides (`some true`: existing, `some false`: new). -/
  authorityDetermination : Option Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the subject is existing. -/
def HistoryFacts.isExisting (h : HistoryFacts) : Bool :=
  match h.authorityDetermination with
  | some b => b
  | none =>
    h.connected.any (fun c => decide (c ≤ entryIntoForceDate))
      || (h.contract.any (fun c => decide (c ≤ contractDeadline))
          && h.contractNotified.any (fun n => decide (n ≤ contractNotificationDeadline)))

/-- Art. 4(1)(a): the substantial modification route is open to existing transmission-connected
    demand facilities, distribution facilities and distribution systems, but to existing demand
    units only within a demand facility or closed distribution system above 1 000 V. -/
def modificationRouteOpen (s : Subject) (voltageV : Nat) : Bool :=
  match s with
  | .demandUnit => decide (1000 < voltageV)
  | _ => true

/-- Art. 4(1): the requirements reach an existing subject only by a decision after substantial
    modification (point (a), steps (i) to (iii)) or by an extension decision (point (b)). -/
def existingCaught (s : Subject) (voltageV : Nat)
    (modificationDecided extensionDecided : Bool) : Bool :=
  (modificationRouteOpen s voltageV && modificationDecided) || extensionDecided

/-- Art. 4(1)(a): a modified existing demand unit at 400 V is not caught by the modification
    route; only an extension decision under Art. 4(1)(b) can reach it. -/
theorem lowVoltageUnit_only_by_extension (m : Bool) :
    existingCaught .demandUnit 400 m false = false := by
  cases m <;> rfl

/-- Art. 3(1), Art. 4(1) and Art. 59: the requirements apply on day `d` to a subject within
    scope that is new, or existing and caught by Art. 4(1), from the application date. -/
def requirementsApply (scope : ScopeFacts) (existing caught : Bool) (d : Date) : Bool :=
  !scope.excluded && (!existing || caught) && decide (applicationDate ≤ d)

/-- Art. 59: before 18 August 2019 the requirements apply to nothing. -/
theorem not_before_application (scope : ScopeFacts) (e c : Bool) {d : Date}
    (h : d < applicationDate) : requirementsApply scope e c d = false := by
  have : ¬ applicationDate ≤ d := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [requirementsApply, this]

/-- Art. 3(1), second subparagraph: the relevant system operator refuses the connection of a new
    transmission-connected demand facility, distribution facility or distribution system that
    does not comply and has no derogation under Art. 50. -/
def mustRefuseConnection (s : Subject) (isNew complies derogation : Bool) : Bool :=
  match s with
  | .demandUnit => false
  | _ => isNew && !complies && !derogation

/-- Art. 3(1), third subparagraph: the relevant TSO refuses demand response services under
    Arts. 27 to 30 from a new demand unit that does not fulfil the requirements, based on
    compliance monitoring. -/
def mustRefuseDrService (isNew fulfils : Bool) : Bool := isNew && !fulfils

/-- Art. 3(1): a demand unit is never refused a connection under the second subparagraph; the
    sanction for a non-compliant new unit is refusal of its demand response services. -/
theorem demandUnit_refused_service_not_connection (c d : Bool) :
    mustRefuseConnection .demandUnit true false d = false
      ∧ mustRefuseDrService true false = true := by
  cases c <;> cases d <;> exact ⟨rfl, rfl⟩

/-! ## Frequency ranges (Art. 12(1), Annex I) -/

/-- Annex I for Continental Europe: 47,5 to 48,5 Hz TSO period (at least 30 minutes), 48,5 to
    49,0 Hz TSO period (at least the previous one), 49,0 to 51,0 Hz unlimited, 51,0 to 51,5 Hz
    30 minutes. -/
def annexICE (p : TsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds p.mid
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds min30
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds p.low
  else .notRequired

/-- Annex I for the Nordic area: 47,5 to 48,5 Hz 30 minutes, 48,5 to 49,0 Hz TSO period (at
    least 30 minutes), 49,0 to 51,0 Hz unlimited, 51,0 to 51,5 Hz 30 minutes. -/
def annexINordic (p : TsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds p.mid
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds min30
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds min30
  else .notRequired

/-- Annex I for Great Britain: 47,0 to 47,5 Hz 20 seconds, 47,5 to 48,5 Hz 90 minutes, 48,5 to
    49,0 Hz TSO period (at least 90 minutes), 49,0 to 51,0 Hz unlimited, 51,0 to 51,5 Hz
    90 minutes, 51,5 to 52,0 Hz 15 minutes. -/
def annexIGB (p : TsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds p.mid
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds min90
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds min90
  else if 51500 < f ∧ f ≤ 52000 then .forSeconds 900
  else if 47000 ≤ f ∧ f < 47500 then .forSeconds 20
  else .notRequired

/-- Annex I for Ireland and Northern Ireland: 47,5 to 48,5 Hz 90 minutes, 48,5 to 49,0 Hz TSO
    period (at least 90 minutes), 49,0 to 51,0 Hz unlimited, 51,0 to 51,5 Hz 90 minutes. -/
def annexIIreland (p : TsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds p.mid
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds min90
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds min90
  else .notRequired

/-- Annex I for the Baltic area: 47,5 to 48,5 Hz TSO period (at least 30 minutes), 48,5 to
    49,0 Hz TSO period (at least the previous one), 49,0 to 51,0 Hz unlimited, 51,0 to 51,5 Hz
    TSO period (at least 30 minutes). -/
def annexIBaltic (p : TsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds p.mid
  else if 51000 < f ∧ f ≤ 51500 then .forSeconds p.high
  else if 47500 ≤ f ∧ f < 48500 then .forSeconds p.low
  else .notRequired

/-- Art. 12(1) and Annex I: the minimum operating time at frequency `f` (mHz) in area `a`, for
    transmission-connected demand facilities, distribution facilities and distribution
    systems. -/
def annexI : SynchronousArea → TsoPeriods → Nat → Withstand
  | .continentalEurope => annexICE
  | .nordic => annexINordic
  | .greatBritain => annexIGB
  | .irelandNorthernIreland => annexIIreland
  | .baltic => annexIBaltic

/-- Annex I: the TSO-specified periods respect the floors "not less than 30 minutes", "not less
    than 90 minutes" and "not less than the period for 47,5 Hz-48,5 Hz"; these are the floors of
    Table 2 of Regulation 2016/631, so `TsoPeriods.valid` is reused. -/
def periodsValid (p : TsoPeriods) (a : SynchronousArea) : Bool := p.valid a

/-- Link with Regulation 2016/631: Annex I of this Regulation and Table 2 of the generators code
    (Art. 13(1)(a) RfG) give the same minimum operating time at every frequency, in every area
    and for every choice of TSO periods. Demand and generation must ride through the same
    frequency excursions. -/
theorem annexI_eq_rfg_table2 (a : SynchronousArea) (p : TsoPeriods) (f : Nat) :
    annexI a p f = GridConnectionGenerators.withstand a p f := by
  cases a <;>
    simp only [annexI, annexICE, annexINordic, annexIGB, annexIIreland, annexIBaltic,
      GridConnectionGenerators.withstand, GridConnectionGenerators.highBand,
      GridConnectionGenerators.lowBand, GridConnectionGenerators.gbOnly, ite_self]

/-- Annex I: between 49,0 and 51,0 Hz every subject stays connected without time limit. -/
theorem annexI_unlimited (a : SynchronousArea) (p : TsoPeriods) {f : Nat}
    (h1 : 49000 ≤ f) (h2 : f ≤ 51000) : annexI a p f = .unlimited := by
  rw [annexI_eq_rfg_table2]
  exact GridConnectionGenerators.unlimited_band a p h1 h2

/-- Link with Regulation 2017/1485 (`SystemOperation2017`): every frequency in the 200 mHz
    standard frequency range is in the unlimited band of Annex I. -/
theorem standardRange_unlimited (a : SynchronousArea) (p : TsoPeriods) {f : Nat}
    (h : SystemOperation2017.inStandardRange f 200 = true) : annexI a p f = .unlimited := by
  rw [annexI_eq_rfg_table2]
  exact GridConnectionGenerators.standardRange_unlimited a p h

/-! ## Voltage ranges (Art. 13, Annex II) -/

/-- The voltage base classes of Annex II (Art. 13(1), (7)). -/
inductive VoltageClass where
  /-- Below 110 kV: the relevant TSO specifies the range (Art. 13(7)). -/
  | below110
  /-- First table of Annex II: at or above 110 kV and up to (not including) 300 kV. -/
  | from110to300
  /-- Second table of Annex II: from 300 kV to 400 kV (including). -/
  | from300to400
  /-- Above 400 kV: not covered by Annex II (the 400 kV level is the 1 pu reference of
      Art. 13(3)). -/
  | above400
  deriving DecidableEq, Repr

/-- Annex II: the class of a voltage base given in volts. -/
def voltageClass (baseV : Nat) : VoltageClass :=
  if baseV < 110000 then .below110
  else if baseV < 300000 then .from110to300
  else if baseV ≤ 400000 then .from300to400
  else .above400

/-- The periods "to be specified by each TSO" in Annex II, in seconds. -/
structure VoltagePeriods where
  /-- First table, Continental Europe, 1,118 to 1,15 pu. -/
  ce110 : Nat
  /-- Second table, Continental Europe, 1,05 to 1,10 pu. -/
  ce300 : Nat
  /-- Second table, Nordic, 1,05 to 1,10 pu. -/
  nordic300 : Nat
  deriving DecidableEq, Repr

/-- Sixty minutes, in seconds (Annex II). -/
def min60 : Nat := 3600

/-- Twenty minutes, in seconds (Annex II). -/
def min20 : Nat := 1200

/-- Annex II: the Continental Europe periods are "not less than 20 minutes and not more than 60
    minutes"; the Nordic period of the second table is "not more than 60 minutes" (no floor). -/
def VoltagePeriods.valid (q : VoltagePeriods) : Bool :=
  min20 ≤ q.ce110 && q.ce110 ≤ min60 && min20 ≤ q.ce300 && q.ce300 ≤ min60
    && q.nordic300 ≤ min60

/-- Options a TSO may use under Art. 13(4) and (5). -/
structure VoltageOptions where
  /-- Art. 13(4): the Spanish TSO requires 1,05 to 1,0875 pu for an unlimited period (second
      table). -/
  spainUnlimited : Bool
  /-- Art. 13(5): the Baltic TSOs require, on the 400 kV network, the Continental Europe ranges
      and periods. -/
  balticAsContinental : Bool
  deriving DecidableEq, Repr

/-- No option used. -/
def VoltageOptions.none : VoltageOptions := ⟨false, false⟩

/-- Annex II, first table (110 kV to below 300 kV): minimum operating time at `u` (ten
    thousandths of 1 pu). Below 0,90 pu nothing is required. -/
def table110 (q : VoltagePeriods) (a : SynchronousArea) (u : Nat) : Withstand :=
  if u < 9000 then .notRequired
  else match a with
    | .continentalEurope =>
      if u ≤ 11180 then .unlimited else if u ≤ 11500 then .forSeconds q.ce110
      else .notRequired
    | .nordic =>
      if u ≤ 10500 then .unlimited else if u ≤ 11000 then .forSeconds min60
      else .notRequired
    | .greatBritain => if u ≤ 11000 then .unlimited else .notRequired
    | .irelandNorthernIreland => if u ≤ 11180 then .unlimited else .notRequired
    | .baltic =>
      if u ≤ 11180 then .unlimited else if u ≤ 11500 then .forSeconds min20
      else .notRequired

/-- Annex II, second table (300 kV to 400 kV): minimum operating time at `u` (ten thousandths of
    1 pu), without the options of Art. 13(4), (5). -/
def table300 (q : VoltagePeriods) (a : SynchronousArea) (u : Nat) : Withstand :=
  if u < 9000 then .notRequired
  else match a with
    | .continentalEurope =>
      if u ≤ 10500 then .unlimited else if u ≤ 11000 then .forSeconds q.ce300
      else .notRequired
    | .nordic =>
      if u ≤ 10500 then .unlimited else if u ≤ 11000 then .forSeconds q.nordic300
      else .notRequired
    | .greatBritain =>
      if u ≤ 10500 then .unlimited else if u ≤ 11000 then .forSeconds 900
      else .notRequired
    | .irelandNorthernIreland => if u ≤ 10500 then .unlimited else .notRequired
    | .baltic =>
      if u ≤ 10970 then .unlimited else if u ≤ 11500 then .forSeconds min20
      else .notRequired

/-- Art. 13(1), (4), (5) and Annex II: the minimum operating time of a transmission-connected
    demand facility, distribution facility or distribution system at voltage `u` (ten
    thousandths of 1 pu) for a voltage base `baseV` in area `a`. The Spanish option applies in
    Continental Europe in the second table; the Baltic option at a 400 kV base. -/
def annexII (o : VoltageOptions) (q : VoltagePeriods) (a : SynchronousArea) (baseV u : Nat) :
    Withstand :=
  match voltageClass baseV with
  | .below110 | .above400 => .notRequired
  | .from110to300 => table110 q a u
  | .from300to400 =>
    if a = .continentalEurope ∧ o.spainUnlimited ∧ 9000 ≤ u ∧ u ≤ 10875 then .unlimited
    else if a = .baltic ∧ o.balticAsContinental ∧ baseV = 400000 then
      table300 q .continentalEurope u
    else table300 q a u

/-- Annex II: from 0,90 to 1,05 pu every subject stays connected without time limit, in every
    area, at every voltage base from 110 kV to 400 kV, whatever the options. -/
theorem annexII_core_unlimited (o : VoltageOptions) (q : VoltagePeriods) (a : SynchronousArea)
    {baseV u : Nat} (hb1 : 110000 ≤ baseV) (hb2 : baseV ≤ 400000) (h1 : 9000 ≤ u)
    (h2 : u ≤ 10500) : annexII o q a baseV u = .unlimited := by
  have hu : ¬ u < 9000 := by omega
  unfold annexII voltageClass
  have n1 : ¬ baseV < 110000 := by omega
  by_cases h3 : baseV < 300000
  · simp only [n1, h3, ite_false, ite_true, table110, hu]
    cases a <;> simp <;> omega
  · have h4 : baseV ≤ 400000 := hb2
    simp only [n1, h3, h4, ite_false, ite_true, table300, hu]
    cases a <;> simp
    all_goals (try split) <;> (try simp) <;> omega

/-- Annex II: below 0,90 pu nothing is required in any area or class. -/
theorem annexII_below_090 (o : VoltageOptions) (q : VoltagePeriods) (a : SynchronousArea)
    (baseV : Nat) {u : Nat} (h : u < 9000) : annexII o q a baseV u = .notRequired := by
  have h' : ¬ (9000 ≤ u ∧ u ≤ 10875) := by omega
  unfold annexII
  split
  · rfl
  · rfl
  · simp [table110, h]
  · cases a <;> simp [table300, h, h']

/-- Art. 13(4): the Spanish option makes 1,08 pu unlimited on a 400 kV base, where without it
    the Continental Europe TSO period applies. -/
theorem spain_option (q : VoltagePeriods) :
    annexII ⟨true, false⟩ q .continentalEurope 400000 10800 = .unlimited
      ∧ annexII .none q .continentalEurope 400000 10800 = .forSeconds q.ce300 := by
  constructor <;> rfl

/-- Art. 13(5): the Baltic option applies only to the 400 kV network: at 330 kV the Baltic table
    stays (1,08 pu unlimited), at 400 kV the Continental Europe period applies. -/
theorem baltic_option_only_400kV (q : VoltagePeriods) :
    annexII ⟨false, true⟩ q .baltic 330000 10800 = .unlimited
      ∧ annexII ⟨false, true⟩ q .baltic 400000 10800 = .forSeconds q.ce300 := by
  constructor <;> rfl

/-- Annex II: Ireland and Northern Ireland have no time-limited band; above 1,05 pu on a 400 kV
    base (and above 1,118 pu on a 220 kV base) nothing is required. -/
theorem ireland_no_upper_band (o : VoltageOptions) (q : VoltagePeriods) :
    annexII o q .irelandNorthernIreland 400000 10600 = .notRequired
      ∧ annexII o q .irelandNorthernIreland 220000 11200 = .notRequired := by
  constructor <;> rfl

/-! ## Reactive power (Art. 15) -/

/-- Art. 15(1)(a), (b): the cap on the reactive power range specified by the TSO, 48 % of the
    larger of the maximum import and maximum export capability (kvar from kW, rounded down). -/
def reactiveCap (maxImportKw maxExportKw : Nat) : Nat := 48 * max maxImportKw maxExportKw / 100

/-- Art. 15(1)(a), (b): the reactive range specified by the TSO (for import, and for export) is
    lawful if within the cap, unless system benefits were demonstrated and accepted (demand
    facility) or proved through joint analysis (distribution system). -/
def reactiveRangeLawful (rangeKvar maxImportKw maxExportKw : Nat) (benefitsShown : Bool) :
    Bool :=
  benefitsShown || decide (rangeKvar ≤ reactiveCap maxImportKw maxExportKw)

/-- Art. 15(1)(a): 48 % corresponds to a power factor of at least 0,9: if Q is at most 48 % of
    P, then P / sqrt(P^2 + Q^2) is at least 0,9, that is 81 (P^2 + Q^2) is at most 100 P^2. -/
theorem cap_power_factor {p q : Nat} (h : 100 * q ≤ 48 * p) :
    81 * (p * p + q * q) ≤ 100 * (p * p) := by
  have h2 : (100 * q) * (100 * q) ≤ (48 * p) * (48 * p) := Nat.mul_le_mul h h
  have e1 : (100 * q) * (100 * q) = 10000 * (q * q) := by
    rw [Nat.mul_mul_mul_comm]
  have e2 : (48 * p) * (48 * p) = 2304 * (p * p) := by
    rw [Nat.mul_mul_mul_comm]
  rw [e1, e2] at h2
  omega

/-- Art. 15(2): the TSO may require no export of reactive power at an active power flow below
    25 % of the maximum import capability. -/
def noReactiveExportBand (activeFlowKw maxImportKw : Nat) : Bool :=
  decide (4 * activeFlowKw < maxImportKw)

/-! ## Protection, control and short-circuit information (Arts. 14, 17) -/

/-- Art. 17(4): the priority ranking of protection and control, in decreasing order. -/
inductive Priority where
  /-- Art. 17(4)(a): transmission network protection. -/
  | transmissionProtection
  /-- Art. 17(4)(b): protection of the facility or distribution system. -/
  | facilityProtection
  /-- Art. 17(4)(c): frequency control (active power adjustment). -/
  | frequencyControl
  /-- Art. 17(4)(d): power restriction. -/
  | powerRestriction
  deriving DecidableEq, Repr

/-- Art. 17(4): rank of a function (0 is the most important). -/
def Priority.rank : Priority → Nat
  | .transmissionProtection => 0
  | .facilityProtection => 1
  | .frequencyControl => 2
  | .powerRestriction => 3

/-- Art. 17(4) with Art. 16(2): protection, of the network then of the facility, ranks above
    every control function. -/
theorem protection_first (p : Priority) (h : p ≠ .transmissionProtection) :
    Priority.transmissionProtection.rank < p.rank := by
  cases p <;> simp_all [Priority.rank]

/-- Art. 14(3), (5), (8), (9): a change of the maximum short-circuit current (or of the
    short-circuit contribution) must be reported only above the threshold. -/
def shortCircuitReportDue (changeA thresholdA : Nat) : Bool := decide (thresholdA < changeA)

/-- Art. 14(3), (8): after an unplanned event, the information is due no later than one week
    after it. -/
def unplannedReportInTime (event informed : Date) : Bool := decide (informed ≤ event.addDays 7)

/-- Art. 14(5), (9): before a planned event, the information is due no later than one week
    before it. -/
def plannedReportInTime (event informed : Date) : Bool := decide (informed.addDays 7 ≤ event)

/-! ## Low frequency demand disconnection (Art. 19(1)) -/

/-- Art. 19(1)(c): the characteristics of a low frequency demand disconnection capability. -/
structure LfddRelay where
  /-- Lowest frequency setting, mHz. -/
  minSettingMhz : Nat
  /-- Highest frequency setting, mHz. -/
  maxSettingMhz : Nat
  /-- Setting step, mHz. -/
  stepMhz : Nat
  /-- Operating time after triggering the frequency setpoint, ms. -/
  operatingTimeMs : Nat
  /-- Lowest voltage at which blocking is possible, % of 1 pu. -/
  lockoutLowPct : Nat
  /-- Highest voltage at which blocking is possible, % of 1 pu. -/
  lockoutHighPct : Nat
  /-- Art. 19(1)(c)(iv): gives the direction of active power flow at the point of
      disconnection. -/
  powerFlowDirection : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1)(c)(i) to (iv): settings at least from 47 to 50 Hz, adjustable in steps of
    0,05 Hz, operation within 150 ms, voltage lock-out possible within 30 to 90 % of 1 pu, and
    the direction of active power flow. -/
def LfddRelay.compliant (r : LfddRelay) : Bool :=
  decide (r.minSettingMhz ≤ 47000) && decide (50000 ≤ r.maxSettingMhz)
    && decide (0 < r.stepMhz) && decide (50 % r.stepMhz = 0)
    && decide (r.operatingTimeMs ≤ 150)
    && decide (r.lockoutLowPct ≤ 30) && decide (90 ≤ r.lockoutHighPct)
    && r.powerFlowDirection

/-- Art. 19(1)(c)(i) with Annex I: a compliant relay can be set anywhere in the 47,5 to 49,0 Hz
    bands, where Annex I requires the facility to remain connected for a time. -/
theorem lfdd_covers_low_bands (r : LfddRelay) (h : r.compliant = true) {f : Nat}
    (h1 : 47500 ≤ f) (h2 : f < 49000) : r.minSettingMhz ≤ f ∧ f ≤ r.maxSettingMhz := by
  simp only [LfddRelay.compliant, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## Operational notification of transmission-connected subjects (Arts. 22 to 26) -/

/-- The notifications of Title II, Chapter 2, and of Title III, Chapter 2. -/
inductive Notification where
  /-- Art. 22(1)(a), Art. 23: energisation operational notification (EON). -/
  | eon
  /-- Art. 22(1)(b), Art. 24: interim operational notification (ION). -/
  | ion
  /-- Art. 22(1)(c), Art. 25, Art. 33(2): final operational notification (FON). -/
  | fon
  /-- Art. 26: limited operational notification (LON). -/
  | lon
  /-- Art. 32: installation document (demand units at or below 1 000 V). -/
  | installationDocument
  /-- Art. 2(22), Art. 33: demand response unit document (DRUD, above 1 000 V). -/
  | drud
  deriving DecidableEq, Repr

/-- Art. 22(1), Art. 32(1), Art. 33: the steps of the operational notification procedure of a
    new subject (`voltageV` matters for demand units only; the LON is not a step, it follows a
    FON under Art. 26). -/
def procedure (s : Subject) (voltageV : Nat) : List Notification :=
  match s with
  | .demandUnit => if voltageV ≤ 1000 then [.installationDocument] else [.drud, .fon]
  | _ => [.eon, .ion, .fon]

/-- Arts. 22(1) and 33(2): every procedure except the installation document of a low voltage
    demand unit ends with a FON. -/
theorem procedure_ends_with_fon (s : Subject) (v : Nat) (h : s ≠ .demandUnit ∨ 1000 < v) :
    (procedure s v).getLast? = some .fon := by
  cases s
  case demandUnit =>
    have hv : ¬ v ≤ 1000 := by simp at h; omega
    simp [procedure, hv]
  all_goals rfl

/-- Arts. 22(1) and 32 to 33 of this Regulation and Arts. 30 to 33 of Regulation 2016/631: a
    transmission-connected subject follows the procedure of a type D power generating module
    (EON, ION, FON). -/
theorem transmission_procedure_like_typeD (v : Nat) :
    procedure .tcDemandFacility v = [.eon, .ion, .fon]
      ∧ GridConnectionGenerators.procedure .D = [.eon, .ion, .fon] := ⟨rfl, rfl⟩

/-- Art. 23(2): an EON is issued once preparations are complete, including agreement on the
    protection and control settings relevant to the connection point. -/
def eonIssuable (preparationsComplete protectionSettingsAgreed : Bool) : Bool :=
  preparationsComplete && protectionSettingsAgreed

/-- The status of a transmission-connected subject in its procedure (Arts. 23 to 26). -/
inductive Status where
  /-- No notification yet. -/
  | none
  /-- Art. 23: EON held. -/
  | eon
  /-- Art. 24: ION held, valid until the given date. -/
  | ion (validUntil : Date)
  /-- Art. 25: FON held. -/
  | fon
  /-- Art. 26(4): FON suspended for some items by a LON valid until the given date. -/
  | lon (validUntil : Date)
  deriving DecidableEq, Repr

/-- Art. 23(1), 24(1), 25(1): may energise the internal network and auxiliaries through the
    grid connection on day `d`. -/
def Status.mayEnergise (s : Status) (d : Date) : Bool :=
  match s with
  | .none => false
  | .eon | .fon => true
  | .ion u | .lon u => decide (d ≤ u)

/-- Art. 24(1), 25(1), 26(4), (6): may operate the facility or system through the grid
    connection on day `d`. With a LON the FON stays in force except for the items concerned;
    once the LON is no longer valid the TSO may refuse operation and the FON becomes invalid
    (the model assumes the TSO uses that right). -/
def Status.mayOperate (s : Status) (d : Date) : Bool :=
  match s with
  | .none | .eon => false
  | .fon => true
  | .ion u | .lon u => decide (d ≤ u)

/-- The corresponding status of a type D module under Regulation 2016/631. -/
def Status.toRfg : Status → GridConnectionGenerators.DStatus
  | .none => .none
  | .eon => .eon
  | .ion u => .ion u
  | .fon => .fon
  | .lon u => .lon u

/-- Arts. 23 to 26 of this Regulation and Arts. 34 to 37 of Regulation 2016/631: the
    entitlements of each status coincide (operating a demand facility corresponds to generating
    for a module). -/
theorem status_like_rfg (s : Status) (d : Date) :
    s.mayEnergise d = s.toRfg.mayEnergise d ∧ s.mayOperate d = s.toRfg.mayGenerate d := by
  cases s <;> exact ⟨rfl, rfl⟩

/-- Art. 23(1) with Art. 24(1): an EON allows energising but not operating. -/
theorem eon_energise_only (d : Date) :
    Status.eon.mayEnergise d = true ∧ Status.eon.mayOperate d = false := ⟨rfl, rfl⟩

/-- Art. 24(4): an ION may be held for at most 24 months. -/
def ionMaxEnd (issued : Date) : Date := issued.addMonths 24

/-- Art. 24(4), (5): an ION validity period ending on `newEnd` is lawful if it stays within 24
    months of issue (an extension requiring substantial progress), or, beyond, if a derogation
    was requested before the 24 months expired and is granted. -/
def ionPeriodLawful (issued newEnd : Date) (isExtension substantialProgress : Bool)
    (derogationRequested : Option Date) (derogationGranted : Bool) : Bool :=
  if newEnd ≤ ionMaxEnd issued then !isExtension || substantialProgress
  else derogationRequested.any (fun r => decide (r < ionMaxEnd issued)) && derogationGranted

/-- Art. 24(4), (5) of this Regulation and Art. 35(4), (5) of Regulation 2016/631: the same ION
    rule. -/
theorem ion_like_rfg : ionPeriodLawful = GridConnectionGenerators.ionPeriodLawful := rfl

/-- Art. 25(2), (4): a FON is issued after removal of all incompatibilities identified for the
    ION and completion of the data and study review, or if the subject complies with a
    derogation granted for the incompatibility. -/
def fonIssuable (incompatibilitiesRemoved reviewComplete compliesWithDerogation : Bool) : Bool :=
  (incompatibilitiesRemoved || compliesWithDerogation) && reviewComplete

/-- Art. 25(4), third subparagraph: after rejection of a derogation, either party may refer the
    unresolved incompatibility to the regulatory authority once a reasonable time frame has
    passed, and in any case six months after the notification of the rejection. -/
def fonReferralOpen (rejectionNotified today : Date) (resolved reasonableTimeElapsed : Bool) :
    Bool :=
  !resolved && (reasonableTimeElapsed || decide (rejectionNotified.addMonths 6 ≤ today))

/-- Art. 26(1): an incident is reported in time if reported within 24 hours (or a longer agreed
    period); hours counted from the incident. -/
def incidentReportedInTime (hoursAfter agreedHours : Nat) : Bool :=
  decide (hoursAfter ≤ max 24 agreedHours)

/-- Art. 26(2): a LON must be applied for if the circumstances of Art. 26(1) are expected to
    last more than three months. -/
def lonRequired (start expectedEnd : Date) : Bool := decide (start.addMonths 3 < expectedEnd)

/-- Art. 26(3)(c), (5): a LON validity period of at most 12 months, extended within that limit
    on evidence of substantial progress, or beyond it if a derogation was requested before
    expiry of the LON and granted. -/
def lonPeriodLawful (issued newEnd currentEnd : Date) (isExtension substantialProgress : Bool)
    (derogationRequested : Option Date) (derogationGranted : Bool) : Bool :=
  if newEnd ≤ issued.addMonths 12 then !isExtension || substantialProgress
  else derogationRequested.any (fun r => decide (r < currentEnd)) && derogationGranted

/-- Art. 26(3)(c), (5) of this Regulation and Art. 37(3)(c), (5) of Regulation 2016/631: the
    same LON rule. -/
theorem lon_like_rfg : lonPeriodLawful = GridConnectionGenerators.lonPeriodLawful := rfl

/-- Art. 26(3)(c): without a derogation, no LON can run beyond 12 months. -/
theorem lon_capped (issued newEnd currentEnd : Date) (ext sp : Bool) (r : Option Date)
    (h : issued.addMonths 12 < newEnd) :
    lonPeriodLawful issued newEnd currentEnd ext sp r false = false :=
  GridConnectionGenerators.lon_capped issued newEnd currentEnd ext sp r h

/-- Art. 26(7): referral of a refusal of extension or of operation to the regulatory authority
    within six months after the notification of the TSO's decision. -/
def lonReferralInTime (decisionNotified referral : Date) : Bool :=
  decide (referral ≤ decisionNotified.addMonths 6)

/-! ## Demand response services (Arts. 27 to 30) -/

/-- Art. 27(1): the categories of demand response services. -/
inductive DrService where
  /-- Art. 27(1)(a)(i), Art. 2(16): demand response active power control. -/
  | activePower
  /-- Art. 27(1)(a)(ii), Art. 2(17): demand response reactive power control. -/
  | reactivePower
  /-- Art. 27(1)(a)(iii), Art. 2(18): demand response transmission constraint management. -/
  | transmissionConstraint
  /-- Art. 27(1)(b)(i), Art. 2(20): demand response system frequency control. -/
  | systemFrequency
  /-- Art. 27(1)(b)(ii), Art. 2(21): demand response very fast active power control. -/
  | veryFastActivePower
  deriving DecidableEq, Repr

/-- Art. 27(1)(a): the remotely controlled services (the others are autonomously controlled,
    Art. 27(1)(b)). -/
def DrService.remote : DrService → Bool
  | .activePower | .reactivePower | .transmissionConstraint => true
  | .systemFrequency | .veryFastActivePower => false

/-- The article setting the specific requirements of a service (Arts. 28 to 30). -/
def DrService.article : DrService → Nat
  | .activePower | .reactivePower | .transmissionConstraint => 28
  | .systemFrequency => 29
  | .veryFastActivePower => 30

/-- Arts. 27(1) and 28 to 30: Art. 28 covers exactly the remotely controlled services. -/
theorem art28_iff_remote (s : DrService) : s.article = 28 ↔ s.remote = true := by
  cases s <;> simp [DrService.article, DrService.remote]

/-- Art. 27(3), second sentence: the Regulation governs only services provided to relevant
    system operators or relevant TSOs. -/
def drServiceCovered (toSystemOperatorOrTso : Bool) : Bool := toSystemOperatorOrTso

/-- Arts. 28(2) and 29(2), introductory words: a demand unit may comply collectively, through
    demand aggregation by a third party, only where it is not part of a transmission-connected
    demand facility. -/
def mayComplyCollectively (partOfTcDemandFacility : Bool) : Bool := !partOfTcDemandFacility

/-- The voltage requirement of a demand unit with demand response. -/
inductive UnitVoltageRule where
  /-- Arts. 28(2)(b), 29(2)(b): the voltage ranges of Art. 13 (Annex II). -/
  | annexII
  /-- Arts. 28(2)(c), 29(2)(c): the normal operational voltage range specified by the relevant
      system operator, after consultation under Art. 9(1). -/
  | operatorNormalRange
  deriving DecidableEq, Repr

/-- Arts. 28(2)(b), (c), 29(2)(b), (c): Annex II at or above 110 kV, the operator's normal
    range below. -/
def unitVoltageRule (voltageV : Nat) : UnitVoltageRule :=
  if 110000 ≤ voltageV then .annexII else .operatorNormalRange

/-- Arts. 28(2)(a), 29(2)(a): a demand unit with demand response operates across the frequency
    ranges of Art. 12(1) (and the agreed range of Art. 12(2)); the minimum time is that of
    Annex I. -/
def unitFrequencyWithstand (a : SynchronousArea) (p : TsoPeriods) (f : Nat) : Withstand :=
  annexI a p f

/-- Art. 28(2)(k): the rate of change of frequency, in mHz per second, measured over a 500 ms
    window from frequency `f0` to frequency `f1` (mHz). -/
def rocofOver500ms (f0 f1 : Nat) : Nat := (max f0 f1 - min f0 f1) * 2

/-- Art. 28(2)(k): the unit must not disconnect at a RoCoF up to the value specified by the
    TSO (mHz/s). -/
def mustWithstandRocof (f0 f1 tsoValueMhzPerS : Nat) : Bool :=
  decide (rocofOver500ms f0 f1 ≤ tsoValueMhzPerS)

/-- The reaction of a demand unit with system frequency control (Art. 29(2)(e), third
    subparagraph). -/
inductive SfcResponse where
  /-- Within the dead band: no response. -/
  | none
  /-- Frequency above the dead band: demand increased. -/
  | increase
  /-- Frequency below the dead band: demand decreased. -/
  | decrease
  deriving DecidableEq, Repr

/-- Nominal system frequency 50,00 Hz in mHz (Art. 29(2)(d), (e)). -/
def nominalMhz : Nat := 50000

/-- Art. 29(2)(d), (e): response at frequency `f` for a dead band of half width `hw` around
    50,00 Hz specified by the TSO (both mHz). The maximum deviation to respond to, also set by
    the TSO, bounds the size of the response, not its direction, and is not modelled. -/
def sfcResponse (hw f : Nat) : SfcResponse :=
  if nominalMhz + hw < f then .increase
  else if f + hw < nominalMhz then .decrease
  else .none

/-- Art. 29(2)(d) and Regulation 2017/1485: a unit does not respond exactly when the frequency is
    within a standard range of the same half width around 50 Hz. -/
theorem sfc_none_iff_standardRange (hw f : Nat) :
    sfcResponse hw f = .none ↔ SystemOperation2017.inStandardRange f hw = true := by
  unfold sfcResponse SystemOperation2017.inStandardRange SystemOperation2017.nominalFrequencyMhz
    nominalMhz
  by_cases h1 : 50000 + hw < f
  · simp only [h1, ite_true, decide_eq_true_eq]
    constructor
    · intro h; cases h
    · intro h; omega
  · by_cases h2 : f + hw < 50000
    · simp only [h1, h2, ite_true, ite_false, decide_eq_true_eq]
      constructor
      · intro h; cases h
      · intro h; omega
    · simp only [h1, h2, ite_false, decide_eq_true_eq]
      constructor
      · intro _; omega
      · intro _; trivial

/-- Art. 29(2)(e): demand is increased above the dead band and decreased below it, never the
    other way round. -/
theorem sfc_direction (hw f : Nat) :
    (sfcResponse hw f = .increase → nominalMhz < f)
      ∧ (sfcResponse hw f = .decrease → f < nominalMhz) := by
  unfold sfcResponse nominalMhz
  constructor
  · intro h
    by_cases h1 : 50000 + hw < f
    · omega
    · by_cases h2 : f + hw < 50000 <;> simp [h1, h2] at h
  · intro h
    by_cases h1 : 50000 + hw < f
    · simp [h1] at h
    · by_cases h2 : f + hw < 50000
      · omega
      · simp [h1, h2] at h

/-- The controller characteristics of Art. 29(2)(e) to (g). -/
structure SfcController where
  /-- Art. 29(2)(e): maximum random delay before resuming normal operation, seconds. -/
  maxRandomDelayS : Nat
  /-- Art. 29(2)(f): interval between frequency measurement updates, ms. -/
  updateIntervalMs : Nat
  /-- Art. 29(2)(g): smallest detectable change in frequency, mHz. -/
  detectionMhz : Nat
  /-- Art. 29(2)(g): offset in the steady-state frequency measurement, mHz. -/
  offsetMhz : Nat
  deriving DecidableEq, Repr

/-- Art. 29(2)(e) to (g): random delay of up to 5 minutes, measurement updated at least every
    0,2 seconds, detection of 0,01 Hz, steady-state offset up to 0,05 Hz. -/
def SfcController.compliant (c : SfcController) : Bool :=
  decide (c.maxRandomDelayS ≤ 300) && decide (c.updateIntervalMs ≤ 200)
    && decide (c.detectionMhz ≤ 10) && decide (c.offsetMhz ≤ 50)

/-- Art. 30(2)(c): the contracted response time for very fast active power control (ms) is not
    longer than 2 seconds. -/
def vfapcResponseLawful (responseMs : Nat) : Bool := decide (responseMs ≤ 2000)

/-! ## Operational notification of demand units (Arts. 31 to 33) -/

/-- Art. 32(6): the content of the installation document. -/
structure InstallationDocument where
  /-- Art. 32(6)(a): location of the connection to the network. -/
  location : Bool
  /-- Art. 32(6)(b): maximum capacity of the demand response installation, kW. -/
  maxCapacityKw : Bool
  /-- Art. 32(6)(c): type of demand response services. -/
  serviceType : Bool
  /-- Art. 32(6)(d): demand unit and equipment certificates, or equivalent information. -/
  certificates : Bool
  /-- Art. 32(6)(e): contact details of the owner, the CDSO or the aggregating third party. -/
  contacts : Bool
  deriving DecidableEq, Repr

/-- Art. 32(6): the document contains the five items. -/
def InstallationDocument.complete (d : InstallationDocument) : Bool :=
  d.location && d.maxCapacityKw && d.serviceType && d.certificates && d.contacts

/-- Art. 32(3): the information is submitted before the demand response capacity of the unit is
    offered in the market. -/
def installationSubmittedInTime (submitted marketOffer : Date) : Bool :=
  decide (submitted < marketOffer)

/-- Art. 33(2): above 1 000 V the relevant system operator issues a FON based on the DRUD, which
    contains a statement of compliance (Art. 33(1)). -/
def fonForDrud (voltageV : Nat) (drudWithStatement : Bool) : Bool :=
  decide (1000 < voltageV) && drudWithStatement

/-! ## Derogations (Arts. 50 to 54) -/

/-- Art. 51(1): last day for publishing and notifying the derogation criteria, nine months after
    entry into force. -/
def criteriaDeadline : Date := entryIntoForceDate.addMonths 9

/-- Art. 51(2): the criteria may be reviewed at most once every year. -/
def criteriaReviewAllowed (lastReview review : Date) : Bool :=
  decide (lastReview.addMonths 12 ≤ review)

/-- Art. 51(2), second sentence: changed criteria do not apply to a request already made. -/
def newCriteriaApply (criteriaChanged requestMade : Date) : Bool :=
  decide (criteriaChanged < requestMade)

/-- Art. 52(2): the content of a request by a demand facility owner, DSO or CDSO (or prospective
    owner or operator), filed with the relevant system operator. -/
structure OwnerRequest where
  /-- Art. 52(2)(a): identification and contact person (of the third party in the case of
      Art. 52(11)). -/
  identification : Bool
  /-- Art. 52(2)(b): description of the facility, system or unit. -/
  description : Bool
  /-- Art. 52(2)(c): provisions concerned and description of the derogation. -/
  provisions : Bool
  /-- Art. 52(2)(d): reasoning with cost-benefit analysis under Art. 49. -/
  reasoningAndCba : Bool
  /-- Art. 52(2)(e): no adverse effect on cross-border trade. -/
  noAdverseCrossBorderEffect : Bool
  deriving DecidableEq, Repr

/-- Art. 52(2): the request contains the five items. -/
def OwnerRequest.complete (r : OwnerRequest) : Bool :=
  r.identification && r.description && r.provisions && r.reasoningAndCba
    && r.noAdverseCrossBorderEffect

/-- Art. 52(11): a third party may request a derogation on behalf of the owner or CDSO only for
    demand units at or below 1 000 V; for several units of the same facility it may give its own
    identification if the cumulative maximum capacity is specified. -/
def thirdPartyMayRequest (voltageV : Nat) : Bool := decide (voltageV ≤ 1000)

/-- Art. 52(11): the third party substitutes its own details for those of point (a) of
    Art. 52(2). -/
def thirdPartyMaySubstituteDetails (voltageV units : Nat) (cumulativeCapacityGiven : Bool) :
    Bool :=
  thirdPartyMayRequest voltageV && decide (2 ≤ units) && cumulativeCapacityGiven

/-- Art. 52(3), Art. 53(4): completeness confirmed within two weeks of receipt (day number). -/
def completenessDeadline (receipt : Date) : Nat := (Period.weeks 2).lastDay receipt

/-- Art. 52(3): missing information is due within one month of receipt of the request for it;
    otherwise the request is deemed withdrawn. -/
def deemedWithdrawnIncomplete (infoRequestReceived : Date) (supplied : Option Date) : Bool :=
  match supplied with
  | none => true
  | some s => decide ((Period.months 1).lastDay infoRequestReceived < s.toDays)

/-- Art. 52(5): the forwarding period in months: six, plus one if the operator sought further
    information and two if it asked the TSO for an assessment. -/
def forwardMonths (soughtInfo askedTso : Bool) : Nat :=
  6 + (if soughtInfo then 1 else 0) + (if askedTso then 2 else 0)

/-- Art. 52(5): the system operator forwards the request and the assessments to the regulatory
    authority within the forwarding period from receipt (day number). -/
def forwardDeadline (receipt : Date) (soughtInfo askedTso : Bool) : Nat :=
  (Period.months (forwardMonths soughtInfo askedTso)).lastDay receipt

/-- Art. 52(5) of this Regulation and Art. 62(6) of Regulation 2016/631: the same forwarding
    periods. -/
theorem forward_like_rfg : forwardMonths = GridConnectionGenerators.forwardMonths := rfl

/-- Art. 52(6), Art. 53(6), (7): the regulatory authority decides within six months from the day
    after receipt (`start`); if extended before expiry for further information, the three
    additional months run from receipt of the complete information. -/
def decisionDeadline (start : Date) (completeInfo : Option Date) : Nat :=
  match completeInfo with
  | none => (Period.months 6).lastDay start
  | some i => max ((Period.months 6).lastDay start) ((Period.months 3).lastDay i)

/-- Art. 52(7), Art. 53(7), second subparagraph: information requested by the regulatory
    authority is due within two months; otherwise the request is deemed withdrawn, unless the
    authority extended the time limit or the requester stated, with reasons, that the request is
    complete. -/
def deemedWithdrawnByAuthority (requested : Date) (supplied : Option Date)
    (authorityExtended reasonedCompleteness : Bool) : Bool :=
  !authorityExtended && !reasonedCompleteness &&
    (match supplied with
     | none => true
     | some s => decide ((Period.months 2).lastDay requested < s.toDays))

/-- Art. 53(3): for a request by a DSO the regulatory authority asks the TSO for an assessment
    within two weeks from the day after receipt. -/
def askTsoDeadline (requestReceived : Date) : Nat := (Period.weeks 2).lastDay requestReceived

/-- Art. 53(5): the TSO assessment within six months, plus one month if it sought information
    from the DSO. -/
def tsoAssessmentDeadline (requestReceived : Date) (soughtInfo : Bool) : Nat :=
  (Period.months (if soughtInfo then 7 else 6)).lastDay requestReceived

/-- Art. 53(6): for a request by a DSO the decision period runs from receipt of the TSO
    assessment; otherwise from receipt of the request. -/
def art53DecisionStart (requestReceived : Date) (byDso : Bool) (tsoAssessment : Option Date) :
    Date :=
  if byDso then tsoAssessment.getD requestReceived else requestReceived

/-- Art. 51(3): pending the decision, the regulatory authority may suspend compliance with the
    requirements concerned from the day of filing until the decision. -/
def complianceSuspended (suspensionDecided : Bool) (filed today : Date)
    (decision : Option Date) : Bool :=
  suspensionDecided && decide (filed ≤ today) && decision.all (fun d => decide (today < d))

/-- Art. 52(8), Art. 53(8): a granted derogation specifies its duration; it is in force on day
    `d` within that duration unless revoked under Art. 52(10) or Art. 53(11). -/
def derogationInForce (granted untilDate d : Date) (revoked : Bool) : Bool :=
  !revoked && decide (granted ≤ d) && decide (d ≤ untilDate)

/-- Art. 54(1): the consolidated register goes to the Agency at least once every six months. -/
def registerUpdateInTime (lastSent next : Date) : Bool := decide (next ≤ lastSent.addMonths 6)

/-! ## Regulatory aspects, existing subjects and contracts (Arts. 4, 6, 9, 48, 56 to 58) -/

/-- Art. 6(4): proposals for requirements of general application within two years of entry into
    force. -/
def generalRequirementsDeadline : Date := entryIntoForceDate.addMonths 24

/-- Art. 6(5): after six months without agreement from a first proposal, each party may ask the
    regulatory authority to decide. -/
def mayAskRegulator (firstProposal today : Date) (agreed : Bool) : Bool :=
  !agreed && decide (firstProposal.addMonths 6 ≤ today)

/-- Art. 6(6): competent entities decide on proposals within six months of receipt. -/
def proposalDecisionDeadline (received : Date) : Date := received.addMonths 6

/-- Art. 6(8): decision on a complaint within two months, plus two months where the authority
    seeks information, plus any further period agreed with the complainant (months). -/
def complaintDeadline (receipt : Date) (soughtInfo : Bool) (extraMonthsAgreed : Nat) : Nat :=
  (Period.months (2 + (if soughtInfo then 2 else 0) + extraMonthsAgreed)).lastDay receipt

/-- Art. 9(1): a consultation lasts at least one month. -/
def consultationLongEnough (start finish : Date) : Bool := decide (start.addMonths 1 ≤ finish)

/-- Art. 4(4)(a), Art. 48(1): the quantitative cost-benefit analysis may follow only if the
    qualitative comparison indicates that the likely benefits exceed the likely costs. -/
def quantitativeCbaAllowed (likelyBenefits likelyCosts : Nat) (approved : Bool) : Bool :=
  decide (likelyCosts < likelyBenefits) && approved

/-- Art. 48(3): the TSO report within three months of concluding the cost-benefit analysis. -/
def cbaReportDeadline (concluded : Date) : Date := concluded.addMonths 3

/-- Art. 48(3)(b): the proposed transitional period ends not more than two years from the
    decision on applicability. -/
def transitionalPeriodLawful (decision periodEnd : Date) : Bool :=
  decide (periodEnd ≤ decision.addMonths 24)

/-- Art. 48(4): the report on the consultation no later than six months after its end. -/
def consultationReportDeadline (consultationEnd : Date) : Date := consultationEnd.addMonths 6

/-- Art. 4(5): the decision on extending the Regulation to existing subjects within six months
    of receipt of the TSO report and recommendation. -/
def extensionDecisionDeadline (reportReceived : Date) : Nat :=
  (Period.months 6).lastDay reportReceived

/-- Art. 4(7): the TSO may reassess application to existing subjects every three years. -/
def reassessmentAllowed (lastAssessment today : Date) : Bool :=
  decide (lastAssessment.addMonths 36 ≤ today)

/-- Art. 56(1): first non-binding guidance of ENTSO for Electricity no later than six months
    after entry into force. -/
def guidanceDeadline : Date := entryIntoForceDate.addMonths 6

/-- Art. 57(2): list of information for monitoring by 12 months after entry into force. -/
def monitoringListDeadline : Date := entryIntoForceDate.addMonths 12

/-- Art. 58(2): contract clauses of existing subjects caught by Art. 4(1) are amended within
    three years of the decision. -/
def contractAmendmentDeadline (decision : Date) : Date := decision.addMonths 36

end EuLaw.Energy.DemandConnection
