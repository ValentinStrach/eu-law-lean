import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Energy.SystemOperation2017

/-!
# Regulation (EU) 2016/631: network code on requirements for grid connection of generators (RfG)

Commission Regulation (EU) 2016/631 of 14 April 2016 establishing a network code on requirements
for grid connection of generators, OJ L 112, 27.4.2016, p. 1, ELI
<http://data.europa.eu/eli/reg/2016/631/oj>, CELEX 32016R0631.

## Version used

The only consolidated version on EUR-Lex, `02016R0631-20160427`, which is the original text,
read on EUR-Lex on 25 December 2026. EUR-Lex shows the act as "In force" with no end date of
validity. The only later acts recorded are corrigenda of the Spanish, Latvian, Estonian and
Polish language versions (32016R0631R(01) to R(06)); no amending or repealing act is recorded.
The legal basis, Regulation (EC) No 714/2009, has since been replaced by Regulation (EU)
2019/943, which keeps network codes adopted under it in force; that is background only. A
revision of the network code was being prepared by ACER and ENTSO-E; no revised act had been
published on EUR-Lex on the date of reading, and none is modelled.

## Checked figures and rules

* Art. 3(2): the four exclusions, with the back-up limit of less than five minutes of parallel
  operation per calendar month in normal system state, maintenance and commissioning tests not
  counted.
* Art. 4(2): a module is existing if connected on the date of entry into force (17 May 2016) or
  if the contract for the main generating plant was concluded by two years after entry into
  force (17 May 2018), notified within 30 months (17 November 2018).
* Art. 5(2) and Table 1: 110 kV and 0.8 kW, and the per-synchronous-area limits for the type B,
  C and D thresholds: Continental Europe and Great Britain 1, 50, 75 MW; Nordic 1.5, 10, 30 MW;
  Ireland and Northern Ireland 0.1, 5, 10 MW; Baltic 0.5, 10, 15 MW. Art. 5(3): a new threshold
  proposal not sooner than three years after the previous one.
* Art. 13(1)(a) and Table 2: the frequency bands and minimum operating times of every
  synchronous area (30 minutes, 90 minutes, 20 seconds, 15 minutes, unlimited, and the "to be
  specified by each TSO, but not less than" floors).
* Arts. 29 to 37: the installation document (type A), the PGMD and FON (types B and C), the EON,
  ION and FON (type D); ION at most 24 months; LON when the circumstances are expected to last
  more than three months, at most 12 months; referral to the regulatory authority within six
  months (Arts. 36(4), 37(7)).
* Arts. 61 to 63: criteria within nine months of entry into force (17 February 2017); two weeks
  to confirm completeness, one month to complete, two months for the TSO assessment, six months
  to forward (plus one and two months), six months for the decision from the day after receipt
  (plus three months), two months to answer the regulatory authority.
* Arts. 66 to 70: emerging technologies: type A, commercially available, sales not above 25 % of
  the area cap of 0.1 % of the 2014 annual maximum load; requests within six months of entry
  into force (17 November 2016), decision by 12 months (17 May 2017).
* Art. 72: entry into force on the twentieth day after publication (27 April 2016 + 20 days =
  17 May 2016), application three years after publication (27 April 2019), except Arts. 4(2)(b),
  7, 58, 59, 61 and Title VI.

## Assumptions

* Units: maximum capacity in watts, connection voltage in volts, frequency in millihertz,
  durations in seconds. Pmax is the electrical maximum capacity (Art. 2(16), Art. 6(5)).
* Art. 5(2): the categories overlap literally (a 60 MW module also has 0.8 kW or more); a module
  is classified in the highest type whose criterion it meets. A connection point at 110 kV or
  above makes the module type D whatever its capacity (Art. 5(2)(d), first sentence).
* The TSO thresholds are taken as approved (Art. 5(3)); a threshold set is well formed if
  0.8 kW is not above the type B threshold, the thresholds do not decrease from B to D, and each
  is at most its Table 1 limit. The ordering is implied by the scheme, not stated in Art. 5.
* Art. 4(2)(b): the module is existing only if the contract was concluded by the two-year date
  and notified within the 30-month time limit (the notification is read as a condition). The
  Member State option of the third subparagraph is an optional override decided by the
  regulatory authority.
* Table 2: a frequency on a shared boundary (for example 49.0 Hz) belongs to the band nearer the
  nominal frequency. "To be specified by each TSO" periods are inputs checked against their
  floors. Agreed wider ranges (Art. 13(1)(a)(ii)) are not modelled.
* Time limits "by", "within" and "not sooner than" N months are computed with `Date.addMonths`
  or with the periods of Regulation 1182/71 (`Period.lastDay`, which starts counting on the day
  after the event, matching "from the day after it receives"); the roll-over of a last day
  falling on a holiday or weekend (Art. 3(4) of Regulation 1182/71) is not applied.
* Art. 62(7): when the decision period is extended, the three additional months run from the
  receipt of the complete information.
* Art. 36(4): the referral right arises when the incompatibility is unresolved after a
  reasonable time frame, and in any case six months after the notification of the rejection.
* Art. 67(2): the Member State share is rounded down to the watt.

Not modelled: definitions beyond Art. 2(2), (5), (16); offshore and industrial-site specifics
(Art. 6(1), (3)); Arts. 8 to 12; the technical requirements of Arts. 13(1)(b) to 28 (LFSM-O,
RoCoF, voltage, fault ride through, reactive power, offshore modules); cost-benefit analysis
(Arts. 38, 39, only referred to as inputs); compliance testing and simulation (Arts. 40 to 57);
guidance and monitoring (Arts. 58, 59); the derogation register and monitoring (Arts. 64, 65);
the change of type after a threshold change (Art. 5(4), (5)).
-/

namespace EuLaw.Energy.GridConnectionGenerators

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Dates (Art. 72) -/

/-- Publication in the Official Journal, OJ L 112, 27.4.2016 (Art. 72, first paragraph). -/
def publication : Date := ⟨2016, 4, 27⟩

/-- Art. 72, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 72, second paragraph: the requirements apply from three years after publication. -/
def applicationDate : Date := publication.addMonths 36

/-- The provisions applying from entry into force rather than from the application date
    (Art. 72, second paragraph: Arts. 4(2)(b), 7, 58, 59, 61 and Title VI). -/
inductive EarlyProvision where
  /-- Art. 4(2)(b): the contract rule for existing modules. -/
  | art4_2b
  /-- Art. 7: regulatory aspects. -/
  | art7
  /-- Art. 58: non-binding guidance. -/
  | art58
  /-- Art. 59: monitoring. -/
  | art59
  /-- Art. 61: derogation criteria. -/
  | art61
  /-- Title VI (Arts. 66 to 70): emerging technologies. -/
  | titleVI
  deriving DecidableEq, Repr

/-- Art. 72, second paragraph: date from which a provision applies; `none` stands for the
    general requirements. -/
def appliesFrom : Option EarlyProvision → Date
  | some _ => entryIntoForceDate
  | none => applicationDate

/-- Art. 72: the early provisions apply before the general requirements. -/
theorem early_before_general (p : EarlyProvision) :
    appliesFrom (some p) < appliesFrom none := by
  cases p <;> decide

/-! ## Synchronous areas (Art. 2(2)) -/

/-- The synchronous areas named in Art. 2(2), Art. 3(2)(a) and Tables 1 and 2. -/
inductive SynchronousArea where
  /-- Continental Europe. -/
  | continentalEurope
  /-- Great Britain. -/
  | greatBritain
  /-- Nordic. -/
  | nordic
  /-- Ireland and Northern Ireland. -/
  | irelandNorthernIreland
  /-- Baltic: the power systems of Lithuania, Latvia and Estonia (Art. 2(2)). -/
  | baltic
  deriving DecidableEq, Repr

/-! ## Scope (Art. 3) -/

/-- Facts relevant to the exclusions of Art. 3(2). -/
structure ScopeFacts where
  /-- Art. 3(2)(a): the module is connected to the system of an island not operated
      synchronously with any of the five synchronous areas (`none` is such an island). -/
  area : Option SynchronousArea
  /-- Art. 3(2)(b): installed to provide back-up power. -/
  backUp : Bool
  /-- Art. 3(2)(b): minutes of parallel operation in the calendar month in normal system state,
      excluding maintenance and commissioning tests (the highest monthly value). -/
  parallelMinutesPerMonth : Nat
  /-- Art. 3(2)(c): no permanent connection point and used by system operators to provide
      power temporarily when normal capacity is unavailable. -/
  temporarySystemOperatorUnit : Bool
  /-- Art. 3(2)(d): a storage device. -/
  storage : Bool
  /-- Art. 3(2)(d) and Art. 6(2): a pump-storage power-generating module. -/
  pumpStorage : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the Regulation does not apply to the four excluded categories. -/
def ScopeFacts.excluded (s : ScopeFacts) : Bool :=
  s.area.isNone
    || (s.backUp && s.parallelMinutesPerMonth < 5)
    || s.temporarySystemOperatorUnit
    || (s.storage && !s.pumpStorage)

/-- Art. 3(2)(d) with Art. 6(2): a pump-storage module is never excluded as storage. -/
theorem pumpStorage_not_excluded_as_storage (s : ScopeFacts) (h1 : s.area.isSome)
    (h2 : s.backUp = false) (h3 : s.temporarySystemOperatorUnit = false)
    (h4 : s.pumpStorage = true) : s.excluded = false := by
  cases s
  simp_all [ScopeFacts.excluded]

/-- Art. 3(2)(b): five minutes of parallel operation in a month is not "less than five
    minutes", so a back-up unit at that level is within scope. -/
theorem backup_five_minutes_in_scope :
    ({ area := some .continentalEurope, backUp := true, parallelMinutesPerMonth := 5,
       temporarySystemOperatorUnit := false, storage := false, pumpStorage := false }
       : ScopeFacts).excluded = false := by decide

/-! ## Existing and new modules (Art. 4) -/

/-- Art. 4(2)(b): last day to conclude the contract for the main generating plant, two years
    after entry into force. -/
def contractDeadline : Date := entryIntoForceDate.addMonths 24

/-- Art. 4(2)(b): last day to notify the conclusion of the contract, 30 months after entry into
    force. -/
def contractNotificationDeadline : Date := entryIntoForceDate.addMonths 30

/-- Facts deciding whether a module is existing (Art. 4(2)). -/
structure HistoryFacts where
  /-- Art. 4(2)(a): date of connection to the network, if connected. -/
  connected : Option Date
  /-- Art. 4(2)(b): date of the final and binding contract for the main generating plant. -/
  contract : Option Date
  /-- Art. 4(2)(b): date of the notification of the contract to the system operator and TSO. -/
  contractNotified : Option Date
  /-- Art. 4(2), third subparagraph: determination by the regulatory authority where the
      Member State so provides (`some true`: existing, `some false`: new). -/
  authorityDetermination : Option Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the module is existing. -/
def HistoryFacts.isExisting (h : HistoryFacts) : Bool :=
  match h.authorityDetermination with
  | some b => b
  | none =>
    h.connected.any (fun c => decide (c ≤ entryIntoForceDate))
      || (h.contract.any (fun c => decide (c ≤ contractDeadline))
          && h.contractNotified.any (fun n => decide (n ≤ contractNotificationDeadline)))

/-- Art. 4(1): how an existing module can still become subject to the requirements. -/
structure ExistingExtension where
  /-- Art. 4(1)(a): a type C or D module modified so that the regulatory authority (or Member
      State) decided that the connection agreement must be revised or replaced. -/
  substantialModificationDecided : Bool
  /-- Art. 4(1)(b): the regulatory authority (or Member State) extended the Regulation to the
      module after a TSO proposal under Art. 4(3) to (5). -/
  extensionDecided : Bool
  deriving DecidableEq, Repr

/-! ## Significance (Art. 5) -/

/-- The types of power-generating module (Art. 5(2)). -/
inductive ModuleType where
  /-- Type A (Art. 5(2)(a)). -/
  | A
  /-- Type B (Art. 5(2)(b)). -/
  | B
  /-- Type C (Art. 5(2)(c)). -/
  | C
  /-- Type D (Art. 5(2)(d)). -/
  | D
  deriving DecidableEq, Repr

/-- Rank of a type, A lowest (Art. 5(2)); used to compare types. -/
def ModuleType.rank : ModuleType → Nat
  | .A => 0
  | .B => 1
  | .C => 2
  | .D => 3

/-- Art. 5(2): the voltage limit, 110 kV, in volts. -/
def voltageLimitV : Nat := 110000

/-- Art. 5(2)(a): the type A floor, 0.8 kW, in watts. -/
def typeAFloorW : Nat := 800

/-- Art. 5(2) and Table 1: limit for the type B threshold, in watts. -/
def limitB : SynchronousArea → Nat
  | .continentalEurope => 1000000
  | .greatBritain => 1000000
  | .nordic => 1500000
  | .irelandNorthernIreland => 100000
  | .baltic => 500000

/-- Art. 5(2) and Table 1: limit for the type C threshold, in watts. -/
def limitC : SynchronousArea → Nat
  | .continentalEurope => 50000000
  | .greatBritain => 50000000
  | .nordic => 10000000
  | .irelandNorthernIreland => 5000000
  | .baltic => 10000000

/-- Art. 5(2) and Table 1: limit for the type D threshold, in watts. -/
def limitD : SynchronousArea → Nat
  | .continentalEurope => 75000000
  | .greatBritain => 75000000
  | .nordic => 30000000
  | .irelandNorthernIreland => 10000000
  | .baltic => 15000000

/-- Maximum capacity thresholds set by a TSO and approved under Art. 5(3), in watts. -/
structure Thresholds where
  /-- Art. 5(2)(b): threshold from which a module is of type B. -/
  b : Nat
  /-- Art. 5(2)(c): threshold from which a module is of type C. -/
  c : Nat
  /-- Art. 5(2)(d): threshold from which a module below 110 kV is of type D. -/
  d : Nat
  deriving DecidableEq, Repr

/-- Art. 5(2)(b) to (d): each threshold is at most its Table 1 limit; the ordering
    0.8 kW, B, C, D is an assumption (see the module docstring). -/
def Thresholds.valid (t : Thresholds) (a : SynchronousArea) : Bool :=
  typeAFloorW ≤ t.b && t.b ≤ t.c && t.c ≤ t.d
    && t.b ≤ limitB a && t.c ≤ limitC a && t.d ≤ limitD a

/-- The Table 1 limits themselves, used as thresholds (the highest lawful choice). -/
def Thresholds.atLimits (a : SynchronousArea) : Thresholds := ⟨limitB a, limitC a, limitD a⟩

/-- Table 1: in every synchronous area the limits form a valid threshold set. -/
theorem atLimits_valid (a : SynchronousArea) : (Thresholds.atLimits a).valid a = true := by
  cases a <;> decide

/-- Art. 5(2): the type of a module from its connection voltage (V) and maximum capacity (W);
    `none` if it is not significant. -/
def classify (t : Thresholds) (voltageV pmaxW : Nat) : Option ModuleType :=
  if voltageLimitV ≤ voltageV then some .D
  else if t.d ≤ pmaxW then some .D
  else if t.c ≤ pmaxW then some .C
  else if t.b ≤ pmaxW then some .B
  else if typeAFloorW ≤ pmaxW then some .A
  else none

/-- Art. 5(2)(d), first sentence: at 110 kV or above, a module is type D whatever its
    capacity. -/
theorem classify_high_voltage (t : Thresholds) {v : Nat} (p : Nat) (h : voltageLimitV ≤ v) :
    classify t v p = some .D := by
  simp [classify, h]

/-- Art. 5(2)(a): below 110 kV and below 0.8 kW, a module is not significant (for any valid
    threshold set). -/
theorem classify_not_significant (t : Thresholds) (a : SynchronousArea) {v p : Nat}
    (hv : v < voltageLimitV) (hp : p < typeAFloorW) (ht : t.valid a = true) :
    classify t v p = none := by
  unfold Thresholds.valid at ht
  simp only [Bool.and_eq_true, decide_eq_true_eq] at ht
  unfold classify
  have h1 : ¬ voltageLimitV ≤ v := by omega
  have h2 : ¬ t.d ≤ p := by omega
  have h3 : ¬ t.c ≤ p := by omega
  have h4 : ¬ t.b ≤ p := by omega
  have h5 : ¬ typeAFloorW ≤ p := by omega
  simp [h1, h2, h3, h4, h5]

/-- Art. 5(2)(d) and Table 1: whatever lawful thresholds a TSO sets, a module at or above the
    Table 1 type D limit of its area is type D. -/
theorem classify_above_limitD (t : Thresholds) (a : SynchronousArea) (v : Nat) {p : Nat}
    (ht : t.valid a = true) (hp : limitD a ≤ p) : classify t v p = some .D := by
  unfold Thresholds.valid at ht
  simp only [Bool.and_eq_true, decide_eq_true_eq] at ht
  unfold classify
  have h : t.d ≤ p := by omega
  by_cases hv : voltageLimitV ≤ v <;> simp [hv, h]

/-- Art. 5(2)(c) and Table 1: at or above the type C limit, a module is at least type C under
    any lawful threshold set. -/
theorem classify_above_limitC (t : Thresholds) (a : SynchronousArea) (v : Nat) {p : Nat}
    (ht : t.valid a = true) (hp : limitC a ≤ p) :
    ∃ k, classify t v p = some k ∧ 2 ≤ k.rank := by
  unfold Thresholds.valid at ht
  simp only [Bool.and_eq_true, decide_eq_true_eq] at ht
  have h : t.c ≤ p := by omega
  unfold classify
  by_cases hv : voltageLimitV ≤ v
  · exact ⟨.D, by simp [hv], by decide⟩
  · by_cases hd : t.d ≤ p
    · exact ⟨.D, by simp [hv, hd], by decide⟩
    · exact ⟨.C, by simp [hv, hd, h], by decide⟩

/-- Art. 5(2): below 110 kV the type does not decrease when the maximum capacity grows. -/
theorem classify_mono (t : Thresholds) {v p q : Nat}
    (hpq : p ≤ q) (k : ModuleType) (hk : classify t v p = some k) :
    ∃ k', classify t v q = some k' ∧ k.rank ≤ k'.rank := by
  unfold classify at hk ⊢
  by_cases hv : voltageLimitV ≤ v
  · simp only [hv, ite_true] at hk ⊢
    cases hk; exact ⟨.D, rfl, Nat.le_refl _⟩
  · simp only [hv, ite_false] at hk ⊢
    by_cases hq1 : t.d ≤ q
    · refine ⟨.D, by simp [hq1], ?_⟩
      cases k <;> simp [ModuleType.rank]
    · have hp1 : ¬ t.d ≤ p := by omega
      by_cases hq2 : t.c ≤ q
      · refine ⟨.C, by simp [hq1, hq2], ?_⟩
        simp only [hp1, ite_false] at hk
        split at hk
        · cases hk; exact Nat.le_refl _
        · split at hk
          · cases hk; decide
          · split at hk
            · cases hk; decide
            · cases hk
      · have hp2 : ¬ t.c ≤ p := by omega
        by_cases hq3 : t.b ≤ q
        · refine ⟨.B, by simp [hq1, hq2, hq3], ?_⟩
          simp only [hp1, hp2, ite_false] at hk
          split at hk
          · cases hk; exact Nat.le_refl _
          · split at hk
            · cases hk; decide
            · cases hk
        · have hp3 : ¬ t.b ≤ p := by omega
          simp only [hp1, hp2, hp3, ite_false] at hk
          split at hk
          · cases hk
            have hq4 : typeAFloorW ≤ q := by omega
            exact ⟨.A, by simp [hq1, hq2, hq3, hq4], Nat.le_refl _⟩
          · cases hk

/-- Art. 5(3): a TSO proposal to change the thresholds is not made sooner than three years
    after the previous proposal. -/
def thresholdChangeAllowed (previous proposal : Date) : Bool :=
  decide (previous.addMonths 36 ≤ proposal)

/-! ## Application of the requirements (Arts. 3, 4, 66, 72) -/

/-- Everything deciding whether the Title II requirements apply to a module. -/
structure Module where
  /-- Art. 3(2): facts for the exclusions. -/
  scope : ScopeFacts
  /-- Art. 4(2): history deciding existing or new. -/
  history : HistoryFacts
  /-- Art. 4(1): decisions bringing an existing module under the Regulation. -/
  extension : ExistingExtension
  /-- Art. 5(2): connection voltage, in volts. -/
  voltageV : Nat
  /-- Art. 2(16), Art. 6(5): maximum capacity, in watts. -/
  pmaxW : Nat
  /-- Art. 66(1): classified as an emerging technology (and not withdrawn). -/
  emergingTechnology : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the type of the module under the thresholds of its TSO. -/
def Module.moduleType (m : Module) (t : Thresholds) : Option ModuleType :=
  classify t m.voltageV m.pmaxW

/-- Art. 4(1): an existing module is subject to the requirements only after a substantial
    modification decision (type C or D only, point (a)) or an extension decision (point (b)). -/
def Module.existingCaughtByArt4_1 (m : Module) (t : Thresholds) : Bool :=
  (m.extension.substantialModificationDecided
      && (m.moduleType t == some .C || m.moduleType t == some .D))
    || m.extension.extensionDecided

/-- Arts. 3(1), 3(2), 4(1), 66(1) and 72: the Title II requirements apply to the module on day
    `d`: in scope, significant, new (or an existing module caught by Art. 4(1)), not an
    emerging technology, and on or after the application date. -/
def Module.requirementsApply (m : Module) (t : Thresholds) (d : Date) : Bool :=
  !m.scope.excluded
    && (m.moduleType t).isSome
    && (!m.history.isExisting || m.existingCaughtByArt4_1 t)
    && !m.emergingTechnology
    && decide (applicationDate ≤ d)

/-- Art. 3(1), second subparagraph: the relevant system operator must refuse the connection of
    a module subject to the requirements that does not comply and has no derogation. -/
def mustRefuseConnection (requirementsApply complies derogation : Bool) : Bool :=
  requirementsApply && !complies && !derogation

/-- Art. 4(1): an existing module of type A or B is never caught by a substantial modification
    decision alone (point (a) concerns types C and D). -/
theorem art4_1a_only_C_D (m : Module) (t : Thresholds)
    (h : m.moduleType t = some .A ∨ m.moduleType t = some .B)
    (hx : m.extension.extensionDecided = false) : m.existingCaughtByArt4_1 t = false := by
  unfold Module.existingCaughtByArt4_1
  rcases h with h | h <;> simp [h, hx]

/-- Art. 66(1): no Title II requirement applies to an emerging technology module. -/
theorem emerging_exempt (m : Module) (t : Thresholds) (d : Date)
    (h : m.emergingTechnology = true) : m.requirementsApply t d = false := by
  simp [Module.requirementsApply, h]

/-- Art. 72: before 27 April 2019 the requirements did not apply to any module. -/
theorem not_before_application (m : Module) (t : Thresholds) {d : Date}
    (h : d < applicationDate) : m.requirementsApply t d = false := by
  have : ¬ applicationDate ≤ d := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [Module.requirementsApply, this]

/-! ## Combined heat and power (Art. 6(4)) -/

/-- Art. 6(4): the active power output requirements (other than Art. 13(2) and (4)) do not
    apply to CHP modules embedded in industrial sites meeting criteria (a) to (c). Point (c) is
    read as: type A, B or C, or, in the Nordic area, type D with a connection point below
    110 kV (type D "in accordance with points (a) to (c)" of Art. 5(2)). -/
def chpActivePowerExempt (a : SynchronousArea) (k : ModuleType) (voltageV : Nat)
    (heatPrimary inextricablyLinked : Bool) : Bool :=
  heatPrimary && inextricablyLinked &&
    (match k with
     | .D => a == .nordic && decide (voltageV < voltageLimitV)
     | _ => true)

/-- Art. 6(4)(c): outside the Nordic area a type D CHP module is never exempt. -/
theorem chp_typeD_only_nordic (a : SynchronousArea) (v : Nat) (h1 h2 : Bool)
    (ha : a ≠ .nordic) : chpActivePowerExempt a .D v h1 h2 = false := by
  cases a <;> simp_all [chpActivePowerExempt]

/-! ## Frequency ranges (Art. 13(1)(a), Table 2) -/

/-- What Table 2 requires at a given frequency. -/
inductive Withstand where
  /-- Stay connected without time limit. -/
  | unlimited
  /-- Stay connected for at least this many seconds. -/
  | forSeconds (s : Nat)
  /-- Table 2 imposes nothing at this frequency. -/
  | notRequired
  deriving DecidableEq, Repr

/-- The periods "to be specified by each TSO" in Table 2, in seconds. -/
structure TsoPeriods where
  /-- 47.5 Hz to 48.5 Hz (Continental Europe and Baltic). -/
  low : Nat
  /-- 48.5 Hz to 49.0 Hz (all areas). -/
  mid : Nat
  /-- 51.0 Hz to 51.5 Hz (Baltic only). -/
  high : Nat
  deriving DecidableEq, Repr

/-- Thirty minutes, in seconds (Table 2). -/
def min30 : Nat := 1800

/-- Ninety minutes, in seconds (Table 2). -/
def min90 : Nat := 5400

/-- Table 2: the TSO-specified periods respect the floors "not less than 30 minutes", "not less
    than 90 minutes" and "not less than the period for 47,5 Hz-48,5 Hz". Unused fields are free. -/
def TsoPeriods.valid (p : TsoPeriods) : SynchronousArea → Bool
  | .continentalEurope => min30 ≤ p.low && p.low ≤ p.mid
  | .nordic => min30 ≤ p.mid
  | .greatBritain => min90 ≤ p.mid
  | .irelandNorthernIreland => min90 ≤ p.mid
  | .baltic => min30 ≤ p.low && p.low ≤ p.mid && min30 ≤ p.high

/-- Table 2: the minimum time at 51.0 Hz to 51.5 Hz. -/
def highBand (p : TsoPeriods) : SynchronousArea → Withstand
  | .continentalEurope => .forSeconds min30
  | .nordic => .forSeconds min30
  | .greatBritain => .forSeconds min90
  | .irelandNorthernIreland => .forSeconds min90
  | .baltic => .forSeconds p.high

/-- Table 2: the minimum time at 47.5 Hz to 48.5 Hz. -/
def lowBand (p : TsoPeriods) : SynchronousArea → Withstand
  | .continentalEurope => .forSeconds p.low
  | .nordic => .forSeconds min30
  | .greatBritain => .forSeconds min90
  | .irelandNorthernIreland => .forSeconds min90
  | .baltic => .forSeconds p.low

/-- Table 2: a band listed for Great Britain only (47.0 to 47.5 Hz, 20 seconds; 51.5 to
    52.0 Hz, 15 minutes). -/
def gbOnly (s : Nat) : SynchronousArea → Withstand
  | .greatBritain => .forSeconds s
  | .continentalEurope => .notRequired
  | .nordic => .notRequired
  | .irelandNorthernIreland => .notRequired
  | .baltic => .notRequired

/-- Art. 13(1)(a)(i) and Table 2: the minimum operating time at frequency `f` (mHz) in area `a`.
    Bands are tested from the nominal frequency outwards, so a shared boundary belongs to the
    band nearer 50 Hz. -/
def withstand (a : SynchronousArea) (p : TsoPeriods) (f : Nat) : Withstand :=
  if 49000 ≤ f ∧ f ≤ 51000 then .unlimited
  else if 48500 ≤ f ∧ f < 49000 then .forSeconds p.mid
  else if 51000 < f ∧ f ≤ 51500 then highBand p a
  else if 47500 ≤ f ∧ f < 48500 then lowBand p a
  else if 51500 < f ∧ f ≤ 52000 then gbOnly 900 a
  else if 47000 ≤ f ∧ f < 47500 then gbOnly 20 a
  else .notRequired

/-- Table 2: between 49.0 and 51.0 Hz every module stays connected without time limit, in every
    synchronous area. -/
theorem unlimited_band (a : SynchronousArea) (p : TsoPeriods) {f : Nat}
    (h1 : 49000 ≤ f) (h2 : f ≤ 51000) : withstand a p f = .unlimited := by
  simp [withstand, h1, h2]

/-- Link with Regulation (EU) 2017/1485 (`SystemOperation2017`): every frequency in the 200 mHz
    standard frequency range around 50 Hz lies in the unlimited band of Table 2. -/
theorem standardRange_unlimited (a : SynchronousArea) (p : TsoPeriods) {f : Nat}
    (h : SystemOperation2017.inStandardRange f 200 = true) : withstand a p f = .unlimited := by
  unfold SystemOperation2017.inStandardRange SystemOperation2017.nominalFrequencyMhz at h
  simp only [decide_eq_true_eq] at h
  exact unlimited_band a p (by omega) (by omega)

/-- Table 2: outside 47.0 to 52.0 Hz nothing is required in any area. -/
theorem outside_table (a : SynchronousArea) (p : TsoPeriods) {f : Nat}
    (h : f < 47000 ∨ 52000 < f) : withstand a p f = .notRequired := by
  unfold withstand
  rcases h with h | h
  · have e1 : ¬ (49000 ≤ f ∧ f ≤ 51000) := by omega
    have e2 : ¬ (48500 ≤ f ∧ f < 49000) := by omega
    have e3 : ¬ (51000 < f ∧ f ≤ 51500) := by omega
    have e4 : ¬ (47500 ≤ f ∧ f < 48500) := by omega
    have e5 : ¬ (51500 < f ∧ f ≤ 52000) := by omega
    have e6 : ¬ (47000 ≤ f ∧ f < 47500) := by omega
    simp only [e1, e2, e3, e4, e5, e6, ite_false]
  · have e1 : ¬ (49000 ≤ f ∧ f ≤ 51000) := by omega
    have e2 : ¬ (48500 ≤ f ∧ f < 49000) := by omega
    have e3 : ¬ (51000 < f ∧ f ≤ 51500) := by omega
    have e4 : ¬ (47500 ≤ f ∧ f < 48500) := by omega
    have e5 : ¬ (51500 < f ∧ f ≤ 52000) := by omega
    have e6 : ¬ (47000 ≤ f ∧ f < 47500) := by omega
    simp only [e1, e2, e3, e4, e5, e6, ite_false]

/-- Table 2: Great Britain is the only area with requirements at 47.0 to 47.5 Hz (20 seconds)
    and at 51.5 to 52.0 Hz (15 minutes). -/
theorem gb_only_extreme_bands (a : SynchronousArea) (p : TsoPeriods) (ha : a ≠ .greatBritain) :
    withstand a p 47200 = .notRequired ∧ withstand a p 51800 = .notRequired := by
  cases a <;> simp_all [withstand, gbOnly]

/-- Table 2: with valid TSO periods, the minimum time at 48.5 to 49.0 Hz is at least 30 minutes
    in every area, and at least 90 minutes in Great Britain and in Ireland and Northern
    Ireland. -/
theorem mid_band_floor (a : SynchronousArea) (p : TsoPeriods) (hp : p.valid a = true) {f : Nat}
    (h1 : 48500 ≤ f) (h2 : f < 49000) :
    ∃ s, withstand a p f = .forSeconds s ∧ min30 ≤ s
      ∧ (a = .greatBritain ∨ a = .irelandNorthernIreland → min90 ≤ s) := by
  have e1 : ¬ (49000 ≤ f ∧ f ≤ 51000) := by omega
  have e2 : 48500 ≤ f ∧ f < 49000 := ⟨h1, h2⟩
  refine ⟨p.mid, by simp [withstand, e1, e2], ?_, ?_⟩
  · cases a <;> simp only [TsoPeriods.valid] at hp <;>
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hp <;>
      simp only [min30, min90] at hp ⊢ <;>
      omega
  · intro ha
    rcases ha with ha | ha <;> subst ha <;> simp only [TsoPeriods.valid] at hp <;>
      simpa only [decide_eq_true_eq] using hp

/-! ## Operational notification (Arts. 29 to 37) -/

/-- The notifications of Title III. -/
inductive Notification where
  /-- Art. 30: installation document (type A). -/
  | installationDocument
  /-- Art. 32(1): power-generating module document (types B and C). -/
  | pgmd
  /-- Art. 33(a), Art. 34: energisation operational notification. -/
  | eon
  /-- Art. 33(b), Art. 35: interim operational notification. -/
  | ion
  /-- Art. 32(3), Art. 33(c), Art. 36: final operational notification. -/
  | fon
  /-- Art. 37: limited operational notification. -/
  | lon
  deriving DecidableEq, Repr

/-- Art. 29(1) with Arts. 30, 32 and 33: the steps of the operational notification procedure
    by which the owner demonstrates compliance for a new module of each type (the LON is not a
    step, it follows a FON under Art. 37). -/
def procedure : ModuleType → List Notification
  | .A => [.installationDocument]
  | .B | .C => [.pgmd, .fon]
  | .D => [.eon, .ion, .fon]

/-- Arts. 32 and 33: every type B, C or D module ends its procedure with a FON. -/
theorem procedure_ends_with_fon (k : ModuleType) (h : k ≠ .A) :
    (procedure k).getLast? = some .fon := by
  cases k <;> simp_all [procedure]

/-- Art. 30(2): the minimum content of the installation document. -/
structure InstallationDocument where
  /-- Art. 30(2)(a): location of the connection. -/
  location : Bool
  /-- Art. 30(2)(b): date of the connection. -/
  connectionDate : Bool
  /-- Art. 30(2)(c): maximum capacity in kW. -/
  maxCapacityKw : Bool
  /-- Art. 30(2)(d): type of primary energy source. -/
  primarySource : Bool
  /-- Art. 30(2)(e): classification as an emerging technology. -/
  emergingClassification : Bool
  /-- Art. 30(2)(f): references to equipment certificates. -/
  equipmentCertificates : Bool
  /-- Art. 30(2)(g): information on uncertified equipment as directed by the operator. -/
  uncertifiedEquipmentInfo : Bool
  /-- Art. 30(2)(h): contact details and signatures of the owner and the installer. -/
  contactsAndSignatures : Bool
  deriving DecidableEq, Repr

/-- Art. 30(2): the document carries at least the eight items. -/
def InstallationDocument.complete (d : InstallationDocument) : Bool :=
  d.location && d.connectionDate && d.maxCapacityKw && d.primarySource
    && d.emergingClassification && d.equipmentCertificates && d.uncertifiedEquipmentInfo
    && d.contactsAndSignatures

/-- Art. 32(1), (3): the operator issues the FON on acceptance of a complete and adequate PGMD
    containing a statement of compliance. -/
def fonForPgmd (statementOfCompliance completeAndAdequate : Bool) : Bool :=
  statementOfCompliance && completeAndAdequate

/-- Art. 34(2): an EON is issued once preparations are complete, including agreement on the
    protection and control settings. -/
def eonIssuable (preparationsComplete protectionSettingsAgreed : Bool) : Bool :=
  preparationsComplete && protectionSettingsAgreed

/-- The status of a type D module in its procedure (Arts. 33 to 37). -/
inductive DStatus where
  /-- No notification yet. -/
  | none
  /-- Art. 34: EON held. -/
  | eon
  /-- Art. 35: ION held, valid until the given date. -/
  | ion (validUntil : Date)
  /-- Art. 36: FON held. -/
  | fon
  /-- Art. 37: FON partly suspended by a LON valid until the given date. -/
  | lon (validUntil : Date)
  deriving DecidableEq, Repr

/-- Art. 34(1), 35(1), 36(1): may energise the internal network and auxiliaries through the
    grid connection on day `d`. -/
def DStatus.mayEnergise (s : DStatus) (d : Date) : Bool :=
  match s with
  | .none => false
  | .eon | .fon => true
  | .ion u | .lon u => decide (d ≤ u)

/-- Art. 35(1), 36(1), 37(4), (6): may operate and generate through the grid connection on day
    `d`. With a LON the FON stays in force except for the items concerned; once the LON is no
    longer valid the operator may refuse operation, and the FON then becomes invalid: the model
    assumes that the operator uses that right. -/
def DStatus.mayGenerate (s : DStatus) (d : Date) : Bool :=
  match s with
  | .none | .eon => false
  | .fon => true
  | .ion u | .lon u => decide (d ≤ u)

/-- Art. 34(1) with Art. 35(1): an EON allows energising but not generating. -/
theorem eon_energise_only (d : Date) :
    DStatus.eon.mayEnergise d = true ∧ DStatus.eon.mayGenerate d = false := ⟨rfl, rfl⟩

/-- Art. 35(1): an ION allows generating only for its limited period. -/
theorem ion_expires {u d : Date} (h : u < d) : (DStatus.ion u).mayGenerate d = false := by
  have : ¬ d ≤ u := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [DStatus.mayGenerate, this]

/-- Art. 35(4): an ION may be held for at most 24 months. -/
def ionMaxEnd (issued : Date) : Date := issued.addMonths 24

/-- Art. 35(4), (5): an ION validity period (initial or extended) ending on `newEnd` is lawful
    if it stays within 24 months of issue, an extension requiring substantial progress, or, if
    it goes beyond, if a derogation was requested before the 24 months expired (and is granted
    under Title V). -/
def ionPeriodLawful (issued newEnd : Date) (isExtension substantialProgress : Bool)
    (derogationRequested : Option Date) (derogationGranted : Bool) : Bool :=
  if newEnd ≤ ionMaxEnd issued then !isExtension || substantialProgress
  else derogationRequested.any (fun r => decide (r < ionMaxEnd issued)) && derogationGranted

/-- Art. 35(5): a derogation requested on the last day of the 24 months is too late (the
    request must come before expiry). -/
theorem ion_request_on_expiry_too_late (issued newEnd : Date) (sp : Bool)
    (h : ¬ newEnd ≤ ionMaxEnd issued) :
    ionPeriodLawful issued newEnd true sp (some (ionMaxEnd issued)) true = false := by
  have : ¬ ionMaxEnd issued < ionMaxEnd issued := Nat.lt_irrefl _
  simp [ionPeriodLawful, h, this]

/-- Art. 36(2): a FON for a type D module is issued after removal of all incompatibilities
    identified for the ION and completion of the data and study review; Art. 36(4): or if the
    module complies with a derogation granted for the incompatibility. -/
def fonIssuableD (incompatibilitiesRemoved reviewComplete compliesWithDerogation : Bool) :
    Bool :=
  (incompatibilitiesRemoved || compliesWithDerogation) && reviewComplete

/-- Art. 36(4), third subparagraph: after rejection of a derogation, either party may refer the
    unresolved incompatibility to the regulatory authority once a reasonable time frame has
    passed, and in any case six months after the notification of the rejection. -/
def fonReferralOpen (rejectionNotified today : Date) (resolved reasonableTimeElapsed : Bool) :
    Bool :=
  !resolved && (reasonableTimeElapsed || decide (rejectionNotified.addMonths 6 ≤ today))

/-- Art. 37(2): a LON must be applied for if the circumstances of Art. 37(1) are expected to
    last more than three months. -/
def lonRequired (start expectedEnd : Date) : Bool := decide (start.addMonths 3 < expectedEnd)

/-- Art. 37(3)(c): a LON validity period of at most 12 months, extended within that limit on
    evidence of substantial progress, or beyond it if a derogation was requested before expiry
    of the LON (Art. 37(5)) and granted. -/
def lonPeriodLawful (issued newEnd currentEnd : Date) (isExtension substantialProgress : Bool)
    (derogationRequested : Option Date) (derogationGranted : Bool) : Bool :=
  if newEnd ≤ issued.addMonths 12 then !isExtension || substantialProgress
  else derogationRequested.any (fun r => decide (r < currentEnd)) && derogationGranted

/-- Art. 37(7): the owner refers a refusal of extension or of operation to the regulatory
    authority within six months after the notification of the operator's decision. -/
def lonReferralInTime (decisionNotified referral : Date) : Bool :=
  decide (referral ≤ decisionNotified.addMonths 6)

/-- Art. 37(3)(c): without a derogation, no LON can run beyond 12 months. -/
theorem lon_capped (issued newEnd currentEnd : Date) (ext sp : Bool) (r : Option Date)
    (h : issued.addMonths 12 < newEnd) :
    lonPeriodLawful issued newEnd currentEnd ext sp r false = false := by
  have : ¬ newEnd ≤ issued.addMonths 12 :=
    fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [lonPeriodLawful, this]

/-! ## Derogations (Arts. 60 to 63) -/

/-- Art. 61(1): last day for publishing the derogation criteria, nine months after entry into
    force. -/
def criteriaDeadline : Date := entryIntoForceDate.addMonths 9

/-- Art. 61(2): the criteria may be reviewed at most once a year. -/
def criteriaReviewAllowed (lastReview review : Date) : Bool :=
  decide (lastReview.addMonths 12 ≤ review)

/-- Art. 61(2), second sentence: changed criteria apply to a request only if it was made after
    the change. -/
def newCriteriaApply (criteriaChanged requestMade : Date) : Bool :=
  decide (criteriaChanged < requestMade)

/-- Art. 62(2): the content of a request by a power-generating facility owner (the regulatory
    authority, or another authority, grants derogations for new and existing modules, Art. 60). -/
structure OwnerRequest where
  /-- Art. 62(2)(a): identification and contact person (for type A, possibly of the third
      party, Art. 62(12)). -/
  identification : Bool
  /-- Art. 62(2)(b): description of the modules. -/
  description : Bool
  /-- Art. 62(2)(c): provisions concerned and description of the derogation. -/
  provisions : Bool
  /-- Art. 62(2)(d): reasoning with cost-benefit analysis under Art. 39. -/
  reasoningAndCba : Bool
  /-- Art. 62(2)(e): no adverse effect on cross-border trade. -/
  noAdverseCrossBorderEffect : Bool
  deriving DecidableEq, Repr

/-- Art. 62(2): the request contains the five items. -/
def OwnerRequest.complete (r : OwnerRequest) : Bool :=
  r.identification && r.description && r.provisions && r.reasoningAndCba
    && r.noAdverseCrossBorderEffect

/-- Art. 62(3): the operator confirms completeness within two weeks of receipt (day number). -/
def completenessDeadline (receipt : Date) : Nat := (Period.weeks 2).lastDay receipt

/-- Art. 62(3): the owner supplies missing information within one month of receipt of the
    request for it; otherwise the request is deemed withdrawn. -/
def deemedWithdrawnArt62_3 (infoRequestReceived : Date) (supplied : Option Date) : Bool :=
  match supplied with
  | none => true
  | some s => decide ((Period.months 1).lastDay infoRequestReceived < s.toDays)

/-- Art. 62(5): the TSO assessment (type C or D module on a distribution system) within two
    months of the operator's request. -/
def tsoAssessmentDeadline (requested : Date) : Nat := (Period.months 2).lastDay requested

/-- Art. 62(6): the forwarding period in months: six, plus one if the operator sought
    information from the owner and two if it requested a TSO assessment. -/
def forwardMonths (soughtInfo askedTso : Bool) : Nat :=
  6 + (if soughtInfo then 1 else 0) + (if askedTso then 2 else 0)

/-- Art. 62(6): the operator forwards the request and the assessments to the regulatory
    authority within the forwarding period from receipt (day number). -/
def forwardDeadline (receipt : Date) (soughtInfo askedTso : Bool) : Nat :=
  (Period.months (forwardMonths soughtInfo askedTso)).lastDay receipt

/-- Art. 62(6): the forwarding period is between six and nine months. -/
theorem forward_six_to_nine (a b : Bool) : 6 ≤ forwardMonths a b ∧ forwardMonths a b ≤ 9 := by
  cases a <;> cases b <;> decide

/-- Art. 62(7), Art. 63(6), (7): the regulatory authority decides within six months from the day
    after receipt (`start`); if extended before expiry for further information, the three
    additional months run from receipt of the complete information. -/
def decisionDeadline (start : Date) (completeInfo : Option Date) : Nat :=
  match completeInfo with
  | none => (Period.months 6).lastDay start
  | some i => max ((Period.months 6).lastDay start) ((Period.months 3).lastDay i)

/-- Art. 62(8), Art. 63(7): information requested by the regulatory authority is due within
    two months; otherwise the request is deemed withdrawn, unless the authority extended the
    time limit or the requester stated, with reasons, that the request is complete. -/
def deemedWithdrawnByAuthority (requested : Date) (supplied : Option Date)
    (authorityExtended reasonedCompleteness : Bool) : Bool :=
  !authorityExtended && !reasonedCompleteness &&
    (match supplied with
     | none => true
     | some s => decide ((Period.months 2).lastDay requested < s.toDays))

/-- Art. 63(6): for a request by a DSO or CDSO the decision period starts on receipt of the
    TSO assessment; otherwise on receipt of the request. -/
def art63DecisionStart (requestReceived : Date) (byDso : Bool) (tsoAssessment : Option Date) :
    Date :=
  if byDso then tsoAssessment.getD requestReceived else requestReceived

/-- Art. 63(3): for a DSO request the regulatory authority asks the TSO within two weeks. -/
def askTsoDeadline (requestReceived : Date) : Nat := (Period.weeks 2).lastDay requestReceived

/-- Art. 63(5): the TSO assessment within six months, plus one month if it sought information
    from the DSO or CDSO. -/
def art63TsoDeadline (requestReceived : Date) (soughtInfo : Bool) : Nat :=
  (Period.months (if soughtInfo then 7 else 6)).lastDay requestReceived

/-- Art. 61(3): pending the decision, the regulatory authority may suspend compliance with the
    requirements concerned from the day of filing. -/
def complianceSuspended (suspensionDecided : Bool) (filed today : Date)
    (decision : Option Date) : Bool :=
  suspensionDecided && decide (filed ≤ today) && decision.all (fun d => decide (today < d))

/-! ## Emerging technologies (Arts. 66 to 70) -/

/-- Art. 67(1): the area cap, 0.1 % of the 2014 annual maximum load (both in watts). -/
def areaCap (maxLoad2014W : Nat) : Nat := maxLoad2014W / 1000

/-- Art. 67(2): the Member State share of the area cap, pro rata to 2014 generation (rounded
    down). -/
def memberStateCap (areaCapW msGeneration areaGeneration : Nat) : Nat :=
  areaCapW * msGeneration / areaGeneration

/-- Art. 66(2): eligibility for classification: type A, commercially available, and accumulated
    sales in the area not above 25 % of the area cap. -/
def eligibleEmerging (k : ModuleType) (commerciallyAvailable : Bool) (salesW capW : Nat) :
    Bool :=
  k == .A && commerciallyAvailable && decide (4 * salesW ≤ capW)

/-- Art. 68(1): requests within six months of entry into force. -/
def emergingRequestDeadline : Date := entryIntoForceDate.addMonths 6

/-- Art. 69(1): decision by 12 months after entry into force. -/
def emergingDecisionDeadline : Date := entryIntoForceDate.addMonths 12

/-- Art. 70(2): the classification is withdrawn once the connected cumulative capacity exceeds
    the Art. 67 threshold. -/
def mustWithdraw (connectedW thresholdW : Nat) : Bool := decide (thresholdW < connectedW)

/-- Art. 66(2)(a): only type A modules may be emerging technologies. -/
theorem emerging_only_typeA (k : ModuleType) (c : Bool) (s cap : Nat) (h : k ≠ .A) :
    eligibleEmerging k c s cap = false := by
  cases k <;> simp_all [eligibleEmerging]

/-- Art. 70(2): reaching the threshold exactly does not trigger withdrawal (it must be
    exceeded). -/
theorem withdraw_strict (t : Nat) : mustWithdraw t t = false := by simp [mustWithdraw]

/-- Art. 70(3), last subparagraph: a module classified as emerging and connected before the
    withdrawal is treated as existing. -/
def existingAfterWithdrawal (connected withdrawal : Date) : Bool := decide (connected < withdrawal)

/-! ## Regulatory aspects and contracts (Arts. 4(5), 4(7), 7, 71) -/

/-- Art. 7(4): proposals for requirements of general application within two years of entry into
    force. -/
def generalRequirementsDeadline : Date := entryIntoForceDate.addMonths 24

/-- Art. 7(5): after six months without agreement from a first proposal, each party may ask the
    regulatory authority to decide. -/
def mayAskRegulator (firstProposal today : Date) (agreed : Bool) : Bool :=
  !agreed && decide (firstProposal.addMonths 6 ≤ today)

/-- Art. 7(8): decision on a complaint within two months, plus two months where the authority
    seeks information (further extension with the complainant's agreement is an input). -/
def complaintDeadline (receipt : Date) (soughtInfo : Bool) (extraMonthsAgreed : Nat) : Nat :=
  (Period.months (2 + (if soughtInfo then 2 else 0) + extraMonthsAgreed)).lastDay receipt

/-- Art. 4(5): the decision on extending the Regulation to existing modules within six months
    of receipt of the TSO report. -/
def extensionDecisionDeadline (reportReceived : Date) : Nat :=
  (Period.months 6).lastDay reportReceived

/-- Art. 4(7): the TSO may reassess application to existing modules every three years. -/
def reassessmentAllowed (lastAssessment today : Date) : Bool :=
  decide (lastAssessment.addMonths 36 ≤ today)

/-- Art. 71(2): contract clauses of existing modules caught by Art. 4(1) are amended within
    three years of the decision. -/
def contractAmendmentDeadline (decision : Date) : Date := decision.addMonths 36

end EuLaw.Energy.GridConnectionGenerators
