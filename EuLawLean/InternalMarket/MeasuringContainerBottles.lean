import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026

/-!
# Council Directive 75/107/EEC on bottles used as measuring containers

OJ L 42, 15.2.1975, pp. 14-20, CELEX 31975L0107.
ELI <https://eur-lex.europa.eu/eli/dir/1975/107/oj>.
Version checked on 12 December 2026 against EUR-Lex and CELLAR. The original is in force.
No separate consolidation, applicable amendment or pending amending proposal was found.
For the older references in Annex I, points 5 and 8.1.1, see Directive 2009/34/EC,
Article 20 and Annex IV (71/316/EEC), and Directive 80/181/EEC, Article 6
(71/354/EEC). The exact shape of the sign and the legality of unit names are inputs.

* Art. 1 and Annex I, points 1-4 govern scope, capacity and production tolerances.
* Art. 2 and Annex I, points 5-8 distinguish a manufacturer's certification from official
  sampling. Annex II is the reference procedure. A comparable method is also possible.
* Art. 3 protects compliant bottles on specified grounds. Arts. 4 and 5 address the States.

Conventions. Volumes are in microlitres (µL), lengths in micrometres (µm), at 20 °C.
A measured value is an input on that grid. The error limit uses hundredths of a µL to
keep even 1 % exact. No tolerance, mean, variance or average range is rounded.
Physical observations, equivalent accuracy, perceptible constancy, legal suitability of
instruments, risk of confusion and findings of systematic exploitation are evidence inputs.
No inference about systematic behaviour follows from one bottle or a sample mean alone.

The second inequality in Annex II, point 3.2.3 differs between the printed editions on
OJ L 42, p. 20. French has a minus, English a plus. The default uses the French reading,
symmetric with the upper limit and with point 3.1.3. Both are executable below.
See <https://eur-lex.europa.eu/legal-content/FR/TXT/PDF/?uri=CELEX:31975L0107#page=7>
and <https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX:31975L0107#page=7>.
-/

namespace EuLaw.InternalMarket.MeasuringContainerBottles

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Art. 1 and Annex I, points 1-4. Scope and individual tolerances -/

/-- Art. 1(2). Both 0.05 L and 5 L belong to the interval. -/
def inRange (n : Nat) : Bool := 50000 ≤ n && n ≤ 5000000

/-- Art. 1, opening words. A substitute must offer the same metrological guarantees
through its rigidity and stability. -/
inductive Material where
  | glass | equivalent | other
  deriving DecidableEq

/-- Annex I, point 2. A design may allow either or both methods, as in point 8.2. -/
inductive Filling where
  | constantLevel | constantVacuum | both
  deriving DecidableEq

/-- Art. 1 and Annex I, points 1 and 2. The nominal volume is the intended marked volume.
The design brim volume and filling distance are reference values for this type. -/
structure Design where
  nominal : Nat
  brim : Nat
  distance : Nat
  filling : Filling
  material : Material
  commonlyCalledBottle : Bool
  stoppered : Bool
  designedForStopper : Bool
  forLiquidStorageTransportOrDelivery : Bool
  accurateAtSpecifiedLevel : Bool
  accurateAtSpecifiedBrimPercentage : Bool

/-- Art. 1(1)-(3). Accuracy includes both the design and uniformity of manufacture. -/
def inScope (d : Design) : Bool :=
  inRange d.nominal && d.commonlyCalledBottle && d.material != .other &&
  (d.stoppered || d.designedForStopper) && d.forLiquidStorageTransportOrDelivery &&
  (d.accurateAtSpecifiedLevel || d.accurateAtSpecifiedBrimPercentage)

/-- Art. 1(2). No other feature can bring an out-of-range design within scope. -/
theorem scope_bounds {d : Design} (h : inScope d = true) :
    50000 ≤ d.nominal ∧ d.nominal ≤ 5000000 := by
  simp only [inScope, inRange, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.1

/-- Annex I, point 3. Magnitude of either permissible error, in hundredths of a µL.
Used only within Art. 1(2). The adjacent rows give the same result at each shared end.
The last row stops at 5 L by the separate scope test, including for a larger brim. -/
def tolerance100 (n : Nat) : Nat :=
  if n ≤ 100000 then 300000
  else if n ≤ 200000 then 3 * n
  else if n ≤ 300000 then 600000
  else if n ≤ 500000 then 2 * n
  else if n ≤ 1000000 then 1000000
  else n

/-- Annex I, point 3. A larger nominal volume never decreases the absolute allowance. -/
theorem tolerance_mono {a b : Nat} (h : a ≤ b) : tolerance100 a ≤ tolerance100 b := by
  unfold tolerance100
  repeat' split
  all_goals omega

/-- Art. 1(2) and Annex I, point 3. The whole table lies between 3 and 50 ml.
The lower limit remains positive even for the smallest nominal volume. -/
theorem tolerance_bounds {n : Nat} (h : inRange n = true) :
    300000 ≤ tolerance100 n ∧ tolerance100 n ≤ 5000000 ∧ tolerance100 n < 100 * n := by
  simp only [inRange, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold tolerance100
  repeat' split
  all_goals omega

/-- Annex I, point 3. Test either an actual or a brim volume against its own target,
using the allowance based on the nominal volume in both cases. -/
def withinTolerance (nominal target measured : Nat) : Bool :=
  inRange nominal &&
  100 * measured ≤ 100 * target + tolerance100 nominal &&
  100 * target ≤ 100 * measured + tolerance100 nominal

/-- Annex I, point 3. The same displacement above and below the target has exactly
the same status, provided the lower volume exists. -/
theorem symmetric_errors (n target e : Nat) (he : e ≤ target) :
    withinTolerance n target (target + e) = withinTolerance n target (target - e) := by
  by_cases hn : inRange n = true
  · apply Bool.eq_iff_iff.mpr
    simp only [withinTolerance, hn, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
    omega
  · simp [withinTolerance, Bool.eq_false_iff.mpr hn]

/-- Annex I, points 1.2-1.3, 2 and 3. Observed volumes are distinguished from the
design values. The last three findings concern production of the same type. -/
structure Observations where
  actual : Nat
  actualBrim : Nat
  distancePerceptiblyConstant : Bool
  vacuityPerceptiblyConstant : Bool
  systematicExploitation : Bool

/-- Annex I, points 1-3. Reject physically inconsistent inputs where a fill volume
exceeds the corresponding brim volume. The two findings of perceptible constancy
are cumulative for either filling method. -/
def productionOK (d : Design) (o : Observations) : Bool :=
  d.nominal ≤ d.brim && o.actual ≤ o.actualBrim &&
  withinTolerance d.nominal d.nominal o.actual &&
  withinTolerance d.nominal d.brim o.actualBrim &&
  o.distancePerceptiblyConstant && o.vacuityPerceptiblyConstant && !o.systematicExploitation

/-- Annex I, point 4. An individual determination may instead use an equally accurate
indirect technique. This does not relax the reference protocol of Annex II, point 2. -/
inductive Determination where
  | water (temperatureC : Nat) (atTheoreticalLevel : Bool)
  | indirect (equivalentAccuracy : Bool)

/-- Annex I, point 4. Water temperature is in whole degrees for the exact 20 °C test. -/
def determinationOK : Determination → Bool
  | .water t level => t == 20 && level
  | .indirect equivalent => equivalent

/-! ## Art. 2 and Annex I, points 5 and 8. Certification and inscriptions -/

/-- Annex I, points 8.1.1 and 8.2. Minimum figure height in µm for both sets of
figures. Exactly 20 cl stays in the first band and exactly 100 cl in the second. -/
def minimumHeight (n : Nat) : Nat :=
  if n ≤ 200000 then 3000 else if n ≤ 1000000 then 4000 else 6000

/-- Annex I, point 8.1.1. The middle category is open at 20 cl and closed at 100 cl. -/
theorem middle_height_iff (n : Nat) :
    minimumHeight n = 4000 ↔ 200000 < n ∧ n ≤ 1000000 := by
  unfold minimumHeight
  repeat' split
  all_goals omega

/-- Annex I, points 8.1 and 8.2. Each item can have its own location. -/
inductive Position where
  | side | bottomRim | bottom | elsewhere
  deriving DecidableEq

/-- Annex I, point 8.2. Filling information has a narrower choice of locations. -/
def onBase (p : Position) : Bool := p == .bottom || p == .bottomRim

/-- Annex I, point 8.1.1. The unit must be a permitted symbol or, where appropriate,
a compliant name. The last constructor includes missing and non-compliant units. -/
inductive VolumeUnit where
  | litre | centilitre | millilitre | invalid
  deriving DecidableEq

/-- Annex I, points 8.1.1 and 8.2. A decimal inscription is read as digits / 10^places.
For example 52.5 cl has digits 525 and places 1. -/
structure Figures where
  position : Position
  height : Nat
  digits : Nat
  places : Nat

/-- Annex I, points 8.1.1 and 8.2. Exact equality after conversion to µL or µm. -/
def Figures.shows (f : Figures) (unitSize expected : Nat) : Bool :=
  f.digits * unitSize == expected * 10 ^ f.places

/-- Annex I, point 8.1.1. The conversion factor in µL depends on the unit actually shown. -/
def nominalOK (n : Nat) (f : Figures) (u : VolumeUnit) : Bool :=
  f.position != .elsewhere && minimumHeight n ≤ f.height &&
    match u with
    | .litre => f.shows 1000000 n
    | .centilitre => f.shows 10000 n
    | .millilitre => f.shows 1000 n
    | .invalid => false

/-- Annex I, points 8.2.1 and 8.2.2. Brim capacity is expressed in cl without the cl
symbol. Filling distance is in mm with the mm symbol. -/
inductive Suffix where
  | none | cl | mm | other
  deriving DecidableEq

/-- Annex I, point 8.2. Each supplied indication must be correct, even if optional. -/
structure FillingMark where
  figures : Figures
  suffix : Suffix

/-- Annex I, points 2 and 8.2. We read constant level as requiring the distance,
constant vacuum as requiring the brim capacity, and dual use as requiring both.
The minimum depends on the nominal capacity, not on the printed brim volume or the
actual size chosen for the nominal figures. -/
def fillingMarksOK (d : Design) (brim distance : Option FillingMark) : Bool :=
  let placed := fun f : Figures => onBase f.position && minimumHeight d.nominal ≤ f.height
  let brimOK := match brim with
    | none => d.filling == .constantLevel
    | some m => placed m.figures && m.figures.shows 10000 d.brim && m.suffix == .none
  let distanceOK := match distance with
    | none => d.filling == .constantVacuum
    | some m => placed m.figures && m.figures.shows 1000 d.distance && m.suffix == .mm
  brimOK && distanceOK

/-- Annex I, point 8.2. No method allows both filling indications to be absent. -/
theorem missing_filling_marks (d : Design) : fillingMarksOK d none none = false := by
  cases h : d.filling <;> simp [fillingMarksOK, h]

/-- Annex I, points 5 and 8. The identifying mark is the manufacturer's own approved
mark. Clarity findings cover all inscriptions, including any optional additions. -/
structure Markings where
  nominal : Figures
  unit : VolumeUnit
  makerPosition : Position
  identifyingMarkSubmitted : Bool
  approvedMarkShown : Bool
  brim : Option FillingMark
  distance : Option FillingMark
  indelible : Bool
  easilyLegible : Bool
  visible : Bool
  fillingInformationDistinct : Bool
  otherIndicationsDoNotConfuse : Bool

/-- Annex I, points 5 and 8.1.1-8.2.2. Requirements apart from the sign itself. -/
def markingsOK (d : Design) (m : Markings) : Bool :=
  nominalOK d.nominal m.nominal m.unit && m.makerPosition != .elsewhere &&
  m.identifyingMarkSubmitted && m.approvedMarkShown && fillingMarksOK d m.brim m.distance &&
  m.indelible && m.easilyLegible && m.visible && m.fillingInformationDistinct &&
  m.otherIndicationsDoNotConfuse

/-- Art. 2, first paragraph and Annex I, point 5. Eligibility is assessed before
affixing the sign. Official sampling is a separate public duty, not prior authorisation. -/
def mayAffix (d : Design) (o : Observations) (m : Markings) : Bool :=
  inScope d && productionOK d o && markingsOK d m

/-- Art. 2 and Annex I, point 3. Exploitation of tolerances defeats eligibility
even when every observed volume is within the limits. -/
theorem exploitation_bars_sign (d : Design) (o : Observations) (m : Markings)
    (h : o.systematicExploitation = true) : mayAffix d o m = false := by
  simp [mayAffix, productionOK, h]

/-- Annex I, point 5, third to fifth subparagraphs, and point 8.1.3. The manufacturer
affixes the reversed epsilon under its own responsibility. Date, origin and reference
number are dispensed with. The sign has its own uniform 3 mm minimum. -/
structure Sign where
  position : Position
  height : Nat
  reversedEpsilon : Bool
  underManufacturerResponsibility : Bool

/-- Art. 2 and Annex I, points 5 and 8. The mark must also meet the common
legibility, visibility and permanence requirements recorded in Markings. -/
def certified (d : Design) (o : Observations) (m : Markings) (s : Sign) : Bool :=
  mayAffix d o m && s.position != .elsewhere && 3000 ≤ s.height &&
  s.reversedEpsilon && s.underManufacturerResponsibility

/-- Annex I, point 5, second subparagraph. Once a mark is approved, the authority
has one month to notify both the Commission and the departments of all other States.
Use the present membership for present-day approvals and the applicable holiday list. -/
def approvalNoticesOK (hol : List Date) (authority : MemberState) (approval : Date)
    (commission : Option Date) (departments : MemberState → Option Date) : Bool :=
  let deadline := periodEnd hol approval (.months 1)
  let timely : Option Date → Bool
    | none => false
    | some day => decide (approval ≤ day) && day.toDays ≤ deadline
  timely commission && allStates.all fun state =>
    decide (state = authority) || timely (departments state)

/-! ## Art. 2 and Annex II, points 2 and 3. Exact batch statistics -/

/-- Annex II, point 2. Absolute error of the measurement in µL. Equality to one
fifth is permitted, using the nominal allowance even for a brim test. -/
def instrumentErrorOK (n error : Nat) : Bool := inRange n && 500 * error ≤ tolerance100 n

/-- Art. 1(2), Annex I, point 3 and Annex II, point 2. Above 10 ml of measurement
error no nominal capacity in scope can qualify. -/
theorem instrument_error_bound {n e : Nat} (h : inRange n = true)
    (ok : instrumentErrorOK n e = true) : e ≤ 10000 := by
  have := (tolerance_bounds h).2.1
  simp only [instrumentErrorOK, Bool.and_eq_true, decide_eq_true_eq] at ok
  omega

/-- Annex II, points 3.1.2 and 3.2.2. Limits are in hundredths of a µL. The target
is the indicated capacity being checked. For brim tests we assume brim ≥ nominal. -/
structure Limits where
  lower : Nat
  upper : Nat

/-- Annex I, point 3 and Annex II, points 3.1.2 and 3.2.2. Only the centre changes
for a brim check. -/
def limits (nominal indicated : Nat) : Limits :=
  ⟨100 * indicated - tolerance100 nominal, 100 * indicated + tolerance100 nominal⟩

/-- Annex I, point 3 and Annex II, points 3.1.2 and 3.2.2. The individual
two-sided test agrees exactly with the limits used in the statistical procedures. -/
theorem within_iff_limits {n : Nat} (h : inRange n = true) (target x : Nat) :
    withinTolerance n target x = true ↔
      (limits n target).lower ≤ 100 * x ∧ 100 * x ≤ (limits n target).upper := by
  simp only [withinTolerance, h, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq, limits]
  omega

/-- Annex I, point 3. Both nominal and brim intervals have exactly twice the
nominal allowance as their width. No lower bound is lost to natural subtraction. -/
theorem limits_width {n target : Nat} (h : inRange n = true) (ht : n ≤ target) :
    (limits n target).upper - (limits n target).lower = 2 * tolerance100 n := by
  have := (tolerance_bounds h).2.2
  dsimp only [limits]
  omega

/-- Annex II, points 3.1.1-3.1.4. The list is scaled to hundredths of a µL.
Write S for the sum and Q for the sum of squares. Then
s² = (35 Q - S²) / (35 * 34). Each slack is 35 times the gap from the mean to
one limit. Check its sign before squaring to compare with 35 * 1.57 * s.
The third inequality is s ≤ 0.266 times the interval width. -/
def standardDeviationOK (t : Limits) (xs : List Nat) : Bool :=
  let total := xs.sum
  let squares := (xs.map fun x => x * x).sum
  let numerator := 35 * squares - total * total
  let denominator := 35 * 34
  let fits := fun slack => (157 * 35)^2 * numerator ≤ (100 * slack)^2 * denominator
  xs.length == 35 && total ≤ 35 * t.upper && 35 * t.lower ≤ total &&
  decide (fits (35 * t.upper - total)) && decide (fits (total - 35 * t.lower)) &&
  1000^2 * numerator ≤ (266 * (t.upper - t.lower))^2 * denominator

/-- Annex II, point 3.1.3. An accepted sample of 35 always has its mean in the
permissible interval, including when its estimated standard deviation is zero. -/
theorem standard_mean_inside (t : Limits) (xs : List Nat)
    (h : standardDeviationOK t xs = true) :
    35 * t.lower ≤ xs.sum ∧ xs.sum ≤ 35 * t.upper := by
  simp only [standardDeviationOK, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1.2, h.1.1.1.1.2⟩

/-- Annex II, point 3.2.4.2. Take consecutive groups of five in selection order.
The caller requires 40 observations, so the final group always ends at the list end. -/
def sumRanges : List Nat → Nat
  | a :: b :: c :: d :: e :: rest =>
    let high := max a (max b (max c (max d e)))
    let low := min a (min b (min c (min d e)))
    (high - low) + sumRanges rest
  | _ => 0

/-- Annex II, point 3.2.3, OJ L 42, p. 20. The sign applied to the range term
on the left of the lower-limit inequality in the French and English editions. -/
inductive LowerReading where
  | frenchMinus | englishPlus

/-- Annex II, points 3.2.1-3.2.4. With sum S and sum of eight ranges R, multiply
the mean inequalities by 40 * 1000. Their range term is then 5 * 668 * R.
The third test compares R/8 with 0.628 times the width. Inputs use the same scale
as the limits. Moving the negative term to the right avoids truncated subtraction. -/
def averageRangeOK (reading : LowerReading) (t : Limits) (xs : List Nat) : Bool :=
  let centre := 1000 * xs.sum
  let ranges := sumRanges xs
  let margin := 5 * 668 * ranges
  let lowerOK : Bool := match reading with
    | .frenchMinus => 40000 * t.lower + margin ≤ centre
    | .englishPlus => 40000 * t.lower ≤ centre + margin
  xs.length == 40 && centre + margin ≤ 40000 * t.upper && lowerOK &&
  1000 * ranges ≤ 8 * 628 * (t.upper - t.lower)

/-- Annex II, point 3.2.3. Changing only the French minus to the printed English
plus cannot turn an accepted sample into a rejected one. The converse fails below. -/
theorem minus_implies_plus (t : Limits) (xs : List Nat)
    (h : averageRangeOK .frenchMinus t xs = true) :
    averageRangeOK .englishPlus t xs = true := by
  simp only [averageRangeOK, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨h.1.1, by omega⟩, h.2⟩

/-- Annex II, point 3.2.3. On the symmetric reading, an accepted mean lies
between both limits. This also covers zero within-group variability. -/
theorem range_mean_inside (t : Limits) (xs : List Nat)
    (h : averageRangeOK .frenchMinus t xs = true) :
    40 * t.lower ≤ xs.sum ∧ xs.sum ≤ 40 * t.upper := by
  simp only [averageRangeOK, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Annex II, points 1 and 3. Choice of statistical procedure by the Member State. -/
inductive Method where
  | standardDeviation | averageRange

/-- Annex II, points 1-3. Raw readings are in µL and in sampling order. The size
check is part of each method. The method is fixed throughout a test and retest. -/
def batchOK (method : Method) (nominal indicated : Nat) (readings : List Nat)
    (reading : LowerReading := .frenchMinus) : Bool :=
  let xs := readings.map (· * 100)
  let t := limits nominal indicated
  inRange nominal && nominal ≤ indicated &&
    match method with
    | .standardDeviation => standardDeviationOK t xs
    | .averageRange => averageRangeOK reading t xs

/-- Annex II, point 3.2.3. Forty readings near the 490 ml lower limit for 500 ml
give mean 489 ml and average range 2 ml. Only the English plus admits this lot.
This is a numerical batch decision, independent of individual non-conformities. -/
theorem readings_diverge :
    let xs := (List.replicate 8 [488000, 489000, 489000, 489000, 490000]).flatten
    batchOK .averageRange 500000 500000 xs .englishPlus = true ∧
    batchOK .averageRange 500000 500000 xs .frenchMinus = false := by
  decide

/-! ## Art. 2, second paragraph. Official control and retesting -/

/-- Annex I, point 6. The fallback premises belong to the importer or its agent. -/
inductive Site where
  | manufacture | importer | agent | elsewhere
  deriving DecidableEq

/-- Annex I, point 6. Use the fallback only when sampling at manufacture is
impracticable. We require establishment in the Community for the fallback operator. -/
def siteOK (site : Site) (factoryPracticable established : Bool) : Bool :=
  site == .manufacture ||
  (!factoryPracticable && established && (site == .importer || site == .agent))

/-- Annex I, point 6. If factory sampling is practicable, no alternative site qualifies. -/
theorem factory_priority (site : Site) (established : Bool) :
    siteOK site true established = true ↔ site = .manufacture := by
  simp [siteOK]

/-- Annex II, points 1 and 2. Capacity readings are derived externally from the
weighings and density. The error supplied bounds the error for every measurement. -/
structure Sample where
  sameDesignAndManufacture : Bool
  weighedEmptyThenFull : Bool
  waterTemperatureC : Nat
  densityKnown : Bool
  appropriateLevel : Bool
  legalSuitableInstrument : Bool
  error : Nat
  readings : List Nat

/-- Annex II, points 1-3. Distinguish invalid evidence from a valid failed test.
Only the latter can support a second test on an hourly batch. -/
inductive Result where
  | invalid | failed | passed
  deriving DecidableEq

/-- Annex II, points 1-3. Method-specific sample size is a procedural prerequisite. -/
def examine (method : Method) (nominal indicated : Nat) (s : Sample) : Result :=
  let size := match method with
    | .standardDeviation => 35
    | .averageRange => 40
  if !(inRange nominal && nominal ≤ indicated && s.sameDesignAndManufacture &&
      s.readings.length == size && s.weighedEmptyThenFull && s.waterTemperatureC == 20 &&
      s.densityKnown && s.appropriateLevel && s.legalSuitableInstrument &&
      instrumentErrorOK nominal s.error) then .invalid
  else if batchOK method nominal indicated s.readings then .passed else .failed

/-- Annex II, point 1, second paragraph. The alternative to a fresh, longer batch
is a decision from recorded results under recognised production control. The assessment
of the manufacturer's check-cards is an input because no formula for it is specified. -/
inductive Retest where
  | longerBatch (productionMinutes : Nat) (newSample : Sample)
  | checkCards (recognisedControl recordsPass : Bool)

/-- Annex II, point 1. Whether a proposed second test is admissible and succeeds. -/
def retestPasses (method : Method) (nominal indicated : Nat) : Retest → Bool
  | .longerBatch minutes sample =>
    60 < minutes && examine method nominal indicated sample == .passed
  | .checkCards recognised passed => recognised && passed

/-- Annex II, point 1. An hour is the rule in principle. A justified departure
is supplied as a finding and does not open the special hourly retest route. -/
structure ReferenceCheck where
  method : Method
  productionMinutes : Nat
  justifiedDeparture : Bool
  initial : Sample
  retest : Option Retest

/-- Art. 2 and Annex II, point 1. A satisfactory first result stands on its own.
An invalid sample cannot be salvaged by accepting a manufacturer's record. -/
def referencePasses (n target : Nat) (c : ReferenceCheck) : Bool :=
  let hourly := c.productionMinutes == 60
  let periodOK := hourly || (0 < c.productionMinutes && c.justifiedDeparture)
  periodOK && match examine c.method n target c.initial with
    | .invalid => false
    | .passed => true
    | .failed => hourly && c.retest.any (retestPasses c.method n target)

/-- Annex II, point 1. A successful second test cannot substitute for a failed
first test on a non-hourly batch. -/
theorem retest_requires_hour {n target : Nat} {c : ReferenceCheck}
    (failed : examine c.method n target c.initial = .failed)
    (passed : referencePasses n target c = true) : c.productionMinutes = 60 := by
  simp only [referencePasses, failed, Bool.and_eq_true, beq_iff_eq] at passed
  exact passed.2.1

/-- Annex I, points 4 and 6. Alternative sampling requires an accepted quality
inspection method with effectiveness comparable to Annex II. -/
inductive Procedure where
  | reference (check : ReferenceCheck)
  | alternative (determination : Determination) (acceptedMethod comparable passed : Bool)

/-- Annex I, points 3, 6 and 8.2.1 and Annex II, points 3.1.2 and 3.2.2.
The indicated target can be the nominal volume or the marked brim capacity. -/
inductive Target where
  | nominal | brim

/-- Art. 2, second paragraph and Annex I, point 6. A check by a competent department. -/
structure Control where
  site : Site
  factoryPracticable : Bool
  fallbackEstablished : Bool
  target : Target
  procedure : Procedure

/-- Art. 2 and Annex I, points 4, 6 and 8.2.1. A brim test presupposes a brim
inscription. The correctness of the inscriptions is checked separately by certified. -/
def controlPasses (d : Design) (m : Markings) (c : Control) : Bool :=
  let target := match c.target with
    | .nominal => d.nominal
    | .brim => d.brim
  siteOK c.site c.factoryPracticable c.fallbackEstablished &&
  (match c.target with | .nominal => true | .brim => m.brim.isSome) &&
  match c.procedure with
    | .reference check => referencePasses d.nominal target check
    | .alternative determination accepted comparable passed =>
      determinationOK determination && accepted && comparable && passed

/-! ## Art. 3. Free movement on the specified grounds -/

/-- Art. 3. Grounds other than the three metrological grounds remain undecided. -/
inductive Ground where
  | volume | determinationOfVolume | checkingMethod | other
  deriving DecidableEq

/-- Art. 3 and Annex I, point 7. A competent department's check in the course
of trade is distinct from refusing, prohibiting or restricting marketing or use. -/
inductive Measure where
  | refuse | prohibit | restrict | tradeCheck
  deriving DecidableEq

/-- Art. 3. Both marketing and use as a measuring container are protected. -/
inductive Activity where
  | marketing | useAsMeasure | other
  deriving DecidableEq

/-- Art. 3. Does this article bar a Member State measure on the stated ground?
A false result expresses no view on the lawfulness of the measure under other rules. -/
def barred (d : Design) (o : Observations) (m : Markings) (s : Sign) (c : Control)
    (activity : Activity) (measure : Measure) (ground : Ground) : Bool :=
  certified d o m s && controlPasses d m c &&
  activity != .other && measure != .tradeCheck && ground != .other

/-- Art. 3 and Annex I, point 7. Even a compliant bottle may be checked in trade. -/
theorem trade_check_preserved (d : Design) (o : Observations) (m : Markings)
    (s : Sign) (c : Control) (a : Activity) (g : Ground) :
    barred d o m s c a .tradeCheck g = false := by
  simp [barred]

/-- Art. 3. The same conditions protect marketing and use as a measuring container. -/
theorem equal_protection (d : Design) (o : Observations) (m : Markings)
    (s : Sign) (c : Control) (act : Measure) (g : Ground) :
    barred d o m s c .marketing act g = barred d o m s c .useAsMeasure act g := by
  rfl

/-! ## Arts. 4 and 5. Original transposition and addressees -/

/-- Art. 4(1). Notification, the starting event, from the EUR-Lex document information
for 31975L0107. Neither adoption nor publication starts the period. -/
def notification : Date := ⟨1974, 12, 20⟩

/-- Art. 4(1). The calendar anniversary recorded by EUR-Lex as the transposition date. -/
def transpositionDate : Date := notification.addMonths 18

/-- Art. 4(1). The unadjusted date is 20 June 1976, a Sunday. -/
theorem transposition_anniversary :
    transpositionDate = ⟨1976, 6, 20⟩ ∧ isWeekend transpositionDate.toDays = true := by
  decide

/-- Art. 4(1)-(2). We apply Reg. 1182/71, Art. 3 to the event-based period for
putting measures into force. The holiday list is local to the State. The promptness
of informing the Commission is a separate finding. No precise interval is specified
for communicating the texts of the main national provisions. Dates are assumed valid. -/
def transposed (hol : List Date) (inForce : Date)
    (commissionInformedForthwith mainTextsCommunicated : Bool) : Bool :=
  inForce.toDays ≤ periodEnd hol notification (.months 18) &&
  commissionInformedForthwith && mainTextsCommunicated

/-- Art. 5. Distinguish present membership, the UK at notification, and other actors.
This models the original addressees without attributing the 1976 deadline to later entrants. -/
inductive Recipient where
  | state (s : MemberState)
  | unitedKingdom
  | other

/-- Art. 5. Nine Member States at notification, as listed in the EUR-Lex notice.
Accession arrangements, withdrawal and the EEA extension are outside this model. -/
def originalAddressee : Recipient → Bool
  | .state s => [.belgium, .denmark, .germany, .ireland, .france, .italy,
      .luxembourg, .netherlands].contains s
  | .unitedKingdom => true
  | .other => false

/-- Art. 5. Every current Member State is addressed as such. -/
def currentAddressee : Recipient → Bool
  | .state _ => true
  | _ => false

end EuLaw.InternalMarket.MeasuringContainerBottles
