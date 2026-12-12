import EuLawLean.Environment.AirQuality
import EuLawLean.Environment.AirPollutants

/-!
# Directive (EU) 2024/2881 on ambient air quality and cleaner air for Europe (recast)

Source as of 12 December 2026: <https://eur-lex.europa.eu/eli/dir/2024/2881/oj/eng>,
OJ L, 2024/2881, 20.11.2024, CELEX 32024L2881. CELLAR lists no subsequent amendment.
The corrigendum 32024L2881R(01) concerns Spanish. Implementing Decisions (EU) 2026/1208,
2026/2468 and 2026/2488 concern technical methods. Their procedures are outside this model.

This file handles Arts. 7, 8, 13 to 15, 20 and 30 to 32. For ozone targets and the average
exposure indicator see AmbientExposure. AirQualityResponse treats postponements and plans.
All concentrations here are picograms per cubic metre so that every Annex II threshold is
integral. Inputs are validated readings for the period indicated, with any accepted source
adjustments already made. No rounding of an average is required for a comparison.
Annex IV siting, Annex V uncertainty and data coverage, national measures and the cost
assessment for targets are external. Passing a numeric check alone does not establish
legal compliance.
-/

namespace EuLaw.Environment.AmbientAir

open EuLaw.Time

/-- Art. 32, first paragraph. The twentieth day after publication in the Official Journal. -/
def entryIntoForce : Date := AirPollutants.recastEntryIntoForce

/-- Art. 30(1). Fixed deadline for the listed provisions, including Annexes I to X. -/
def transpositionBy : Date := AirPollutants.recastTranspositionDeadline

/-- Art. 31(1) and Art. 32, second paragraph. Repeal and application of the retained rules. -/
def handover : Date := AirPollutants.repealDate

/-- Art. 32, second paragraph. Points of Art. 4 applicable from the handover date. -/
def retainedDefinition (point : Nat) : Bool :=
  [1, 3, 4, 5, 6, 8, 10, 11, 12, 13, 17, 19, 20, 31, 32, 35, 36, 37, 38, 39, 40].contains point

/-- Art. 32, second paragraph. Use a valid citation. The second argument is a point for
Art. 4, a paragraph otherwise. Articles 2 and 14 are included in full. -/
def appliesFromHandover (article part : Nat) : Bool :=
  match article with
  | 2 | 14 => true
  | 4 => retainedDefinition part
  | 9 | 13 | 22 => part == 4
  | 16 => part == 3
  | 17 => [1, 2, 3].contains part
  | _ => false

/-- Art. 31(1) and Art. 32. The two predecessor models stop on the very same date,
after the transposition deadline. Earlier transposition obligations survive repeal. -/
theorem transition :
    entryIntoForce = ⟨2024, 12, 10⟩ ∧ transpositionBy.addDays 1 = handover ∧
    handover = AirQuality.repealedFrom ∧ AirQuality.inForce transpositionBy = true ∧
    AirPollutants.applies transpositionBy = true ∧ AirQuality.inForce handover = false ∧
    AirPollutants.applies handover = false := by decide

/-- Art. 13(1) and (2), Annex I Section 1. Ozone is treated separately in Section 2. -/
inductive Pollutant where
  | pm25 | pm10 | no2 | so2 | benzene | co | lead | arsenic | cadmium | nickel | bap
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2), Annex I Section 1. Each averaging period is a separate test. -/
inductive Window where
  | hour | day | dailyMax8h | year
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2). Targets require all necessary measures not entailing disproportionate
costs. A measured exceedance of a target is not itself a finding about those measures. -/
inductive Duty where
  | limit | target
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2), Annex I Section 1. Permitted exceedances per calendar year. -/
structure Standard where
  duty : Duty
  threshold : Nat
  allowed : Nat
  deriving DecidableEq, Repr

/-- Art. 13(1), Annex I Section 1. Convert whole nanograms to picograms per cubic metre. -/
def ng (x : Nat) := x * 1000

/-- Art. 13(1), Annex I Section 1. Convert whole micrograms to picograms per cubic metre. -/
def ug (x : Nat) := x * 1000000

/-- Art. 13(1), Annex I Section 1. Convert whole milligrams to picograms per cubic metre. -/
def mg (x : Nat) := x * 1000000000

/-- Art. 13(1) and (2), Annex I Section 1 Tables 1 to 3. Select the table to test,
including prospective testing for Art. 19(4). The tables are independent of any Art. 18
postponement. Absence of a row means no standard for this particular period. -/
def standard (table2030 : Bool) (p : Pollutant) (w : Window) : Option Standard :=
  let table3Duty := if table2030 then Duty.limit else Duty.target
  match p, w with
  | .pm25, .year => some ⟨.limit, ug (if table2030 then 10 else 25), 0⟩
  | .pm10, .day => some (if table2030 then ⟨.limit, ug 45, 18⟩ else ⟨.limit, ug 50, 35⟩)
  | .pm10, .year | .no2, .year => some ⟨.limit, ug (if table2030 then 20 else 40), 0⟩
  | .no2, .hour => some ⟨.limit, ug 200, if table2030 then 3 else 18⟩
  | .so2, .hour => some ⟨.limit, ug 350, if table2030 then 3 else 24⟩
  | .so2, .day => some (if table2030 then ⟨.limit, ug 50, 18⟩ else ⟨.limit, ug 125, 3⟩)
  | .benzene, .year => some ⟨.limit, ng (if table2030 then 3400 else 5000), 0⟩
  | .co, .dailyMax8h => some ⟨.limit, mg 10, 0⟩
  | .lead, .year => some ⟨.limit, ng 500, 0⟩
  | .arsenic, .year => some ⟨table3Duty, ng 6, 0⟩
  | .cadmium, .year => some ⟨table3Duty, ng 5, 0⟩
  | .nickel, .year => some ⟨table3Duty, ng 20, 0⟩
  | .bap, .year => some ⟨table3Duty, ng 1, 0⟩
  | .pm25, .day => if table2030 then some ⟨.limit, ug 25, 18⟩ else none
  | .no2, .day => if table2030 then some ⟨.limit, ug 50, 18⟩ else none
  | .so2, .year => if table2030 then some ⟨.limit, ug 20, 0⟩ else none
  | .co, .day => if table2030 then some ⟨.limit, mg 4, 18⟩ else none
  | _, _ => none

/-- Art. 13(1), (2) and (6), Annex I Section 1. Attainment schedule without postponement.
Tables 2 and 3 have a deadline of 11 December 2026, one day before Art. 31(1) repeal. -/
def scheduled (d : Date) (p : Pollutant) (w : Window) : Option Standard :=
  if d < transpositionBy then none else standard (decide (Date.mk 2030 1 1 ≤ d)) p w

/-- Art. 13(1), Annex I Section 1 Tables 1 and 2. No existing concentration threshold
rises. The count of permitted days can nevertheless rise, as for sulphur dioxide. -/
theorem noHigherConcentration (p : Pollutant) (w : Window) :
    match standard false p w, standard true p w with
    | some earlier, some later => later.threshold ≤ earlier.threshold
    | some _, none => False
    | none, _ => True := by
  cases p <;> cases w <;> simp [standard, ug, mg, ng]

/-- Art. 13(1) and (2), Annex I Section 1. Total and divisor for a single period mean.
A direct reading has divisor one. This also supports exact rolling eight-hour means. -/
structure Mean where
  total : Nat
  divisor : Nat := 1
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2), Annex I Sections 1 and 2. Strict exceedance with a positive divisor. -/
def Mean.above (x : Mean) (threshold : Nat) : Bool :=
  decide (x.divisor > 0 ∧ threshold * x.divisor < x.total)

/-- Art. 13(1) and (2), Annex I notes 1 to 3. The 24 rolling means ending at 01:00 to
24:00. Supply the previous day's last seven hourly readings followed by today's 24.
This function implements the complete-data case only. -/
def rollingDay (hours : List Nat) : Option (List Mean) :=
  if hours.length != 31 then none else
    some ((List.range 24).map fun i => ⟨((hours.drop i).take 8).sum, 8⟩)

/-- Art. 13(1) and (2), Annex I notes 1 to 3. All divisors are eight, so maximising the
numerator gives the daily maximum without rounding any of the hourly updates. -/
def dailyMax (hours : List Nat) : Option Mean :=
  (rollingDay hours).map fun means => ⟨means.foldl (fun x y => max x y.total) 0, 8⟩

/-- Art. 13(1), (2) and (4), Annex I Section 1. A series for one station and calendar
year, already assessed for validity under Annexes IV and V. Never pool stations. -/
structure Series where
  values : List Mean
  valid : Bool
  deriving Repr

/-- Art. 13(1) and (2), Annex I Section 1. There must be a single annual mean or a
nonempty valid series of shorter periods. No result if the series is unusable. -/
def stationExceeds (s : Standard) (w : Window) (xs : Series) : Option Bool :=
  if !xs.valid || xs.values.isEmpty || xs.values.any (·.divisor == 0) ||
      (w == .year && xs.values.length != 1) then none
  else some (decide (s.allowed < (xs.values.filter (·.above s.threshold)).length))

/-- Art. 13(1) and (4), Annex IV. An exceedance at one valid point is not diluted by other
points. Compare Craeynest, C-723/17, operative part 2, under Directive 2008/50/EC.
A negative result requires usable data for every supplied point and a complete network.
This test is limited to fixed measurements. Art. 8(5) and (6) require other results too. -/
def stationNetworkExceeds (s : Standard) (w : Window) (points : List Series)
    (networkComplete : Bool) : Option Bool :=
  let checks := points.map (stationExceeds s w)
  if checks.contains (some true) then some true
  else if networkComplete && !checks.isEmpty && checks.all (· == some false)
    then some false else none

/-- Art. 13(1), Annex IV. Even a single excess at one valid point survives adding
further stations with arbitrarily low concentrations. -/
theorem onePointSuffices (s : Standard) (w : Window) (x : Series) (xs : List Series)
    (complete : Bool) (h : stationExceeds s w x = some true) :
    stationNetworkExceeds s w (x :: xs) complete = some true := by
  simp [stationNetworkExceeds, h]

/-- Art. 8(5) and (6). A modelled exceedance with representative fixed measurements
may be omitted from reporting. For uncovered areas, the Art. 9(3) route requires an
additional measurement. Without one the exceedance is used in the assessment. -/
inductive ModelResponse where
  | reportingOptional | verifyWithAdditional | useModel | useModelAndRequireMeasurement
  deriving DecidableEq, Repr

/-- Art. 8(5) and (6). The input is an exceedance from a model used under Art. 8(3)
or (4), or Art. 9(3). A verification path is not a finding of compliance. -/
def modelResponse (coveredByFixed article9_3 additionalChosen : Bool) : ModelResponse :=
  if coveredByFixed then .reportingOptional
  else if additionalChosen then .verifyWithAdditional
  else if article9_3 then .useModelAndRequireMeasurement
  else .useModel

/-- Art. 8(6), third subparagraph. Last calendar year for establishing an additional
measurement, with at least one calendar year of data meeting Annex V B required. -/
def additionalByYear (modelledYear : Nat) (fixed : Bool) : Nat :=
  modelledYear + if fixed then 2 else 1

/-- Art. 14, Annex I Section 3. The separate annual and October to March SO2 levels
and annual NOx level apply at qualifying locations under Annex IV A.1 and B.3. -/
def criticalLevelsMet (so2Year so2Winter noxYear : Nat) : Bool :=
  decide (so2Year ≤ ug 20 ∧ so2Winter ≤ ug 20 ∧ noxYear ≤ ug 30)

/-- Art. 7(1), Annex II. The ozone and vegetation tests have their own averaging periods. -/
inductive Assessment where
  | health (p : Pollutant) | ozone | winterSO2 | annualNOx
  deriving DecidableEq, Repr

/-- Art. 7(1), Annex II Sections 1 and 2. Winter means 1 October through 31 March. -/
inductive Basis where
  | year | winter | day | dailyMax8h
  deriving DecidableEq, Repr

/-- Art. 7(1), Annex II Sections 1 and 2. Concentration in pg/m³, including the fractional
values of 2.5 ng/m³ for cadmium and 0.30 ng/m³ for benzo(a)pyrene. -/
def assessmentThreshold : Assessment → Basis × Nat
  | .health .pm25 => (.year, ug 5)
  | .health .pm10 => (.year, ug 15)
  | .health .no2 => (.year, ug 10)
  | .health .so2 => (.day, ug 40)
  | .health .benzene => (.year, ng 1700)
  | .health .co => (.day, mg 4)
  | .health .lead => (.year, ng 250)
  | .health .arsenic => (.year, ng 3)
  | .health .cadmium => (.year, 2500)
  | .health .nickel => (.year, ng 10)
  | .health .bap => (.year, 300)
  | .ozone => (.dailyMax8h, ug 100)
  | .winterSO2 => (.winter, ug 8)
  | .annualNOx => (.year, ng 19500)

/-- Art. 7(1) and (3), Annex II note 1. For SO2, CO and ozone three days are permitted.
For a winter supply one winter mean. No Art. 13 duty is inferred from this classification. -/
def aboveInYear (a : Assessment) (xs : Series) : Option Bool :=
  let (period, level) := assessmentThreshold a
  match period with
  | .year | .winter => stationExceeds ⟨.limit, level, 0⟩ .year xs
  | .day => stationExceeds ⟨.limit, level, 3⟩ .day xs
  | .dailyMax8h => stationExceeds ⟨.limit, level, 3⟩ .dailyMax8h xs

/-- Art. 7(3) and Art. 8(2). One result per separate year in the preceding five years.
Three established years suffice even if other slots are unknown, as missing data cannot
reverse those three findings. Otherwise incomplete data require further assessment, possibly
using campaigns, inventories and modelling. A negative result addresses only Art. 8(2). -/
def fixedMeasurementTrigger (history : List (Option Bool)) : Option Bool :=
  if history.length != 5 then none
  else if 3 ≤ (history.filter (· == some true)).length then some true
  else if history.any Option.isNone then none
  else some false

/-- Art. 7(2). A significant activity change affecting concentrations prompts earlier
review. A whole five years since review is in any event enough. -/
def reviewDue (yearsSince : Nat) (significantChange : Bool) : Bool :=
  significantChange || decide (5 ≤ yearsSince)

/-- Art. 15(1) and (2), Annex I Section 4. -/
inductive Signal where
  | so2 | no2 | pm25 | pm10 | ozone
  deriving DecidableEq, Repr

/-- Art. 15(1) and (2), Annex I Section 4 A and B. First information, then alert.
Concentrations refer to hourly averages for gases and daily averages for particles. -/
def signalLevels : Signal → Nat × Nat
  | .so2 => (ug 275, ug 350)
  | .no2 => (ug 150, ug 200)
  | .pm25 => (ug 50, ug 50)
  | .pm10 => (ug 90, ug 90)
  | .ozone => (ug 180, ug 240)

/-- Art. 15(1) and (2), Annex I Section 4. For pollutants other than ozone the station
must represent at least 100 km² or the entire zone if smaller. Areas here are in m². -/
def representative (p : Signal) (zoneArea represented : Nat) : Bool :=
  p == .ozone || decide (0 < zoneArea ∧ min 100000000 zoneArea ≤ represented)

/-- Art. 15(1) and (2), Annex I Section 4. A run ending now. Inputs are consecutive
validated periods, newest first. An interruption breaks the run. -/
def sustained (values : List Nat) (n level : Nat) : Bool :=
  decide (0 < n ∧ n ≤ values.length) && (values.take n).all (fun v => decide (level < v))

/-- Art. 15(1), Annex I Section 4 A. PM duration of one to three consecutive days is
supplied by the caller. Only ozone uses a distinct three-hour test for Art. 20. -/
def alertRun (p : Signal) (pmDays : Nat) (forActionPlan : Bool) : Option Nat :=
  match p with
  | .so2 | .no2 => some 3
  | .pm25 | .pm10 => if 1 ≤ pmDays ∧ pmDays ≤ 3 then some pmDays else none
  | .ozone => some (if forActionPlan then 3 else 1)

/-- Art. 15(1) to (4), Art. 20(1), Annex I Section 4. Distinguish the public information
duty, the alert threshold and the separate duration for implementing Art. 20. -/
structure Signals where
  inform : Bool
  alert : Bool
  actionDuration : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) to (4), Art. 20(1), Annex I Section 4. Use consecutive observations or
appropriate forecasts up to a known break in the run. The one-hour ozone alert already
requires information. Only the three-hour run satisfies the Art. 20 duration criterion.
Applicable emergency measures depend on the plan. Nonrepresentative data give no finding. -/
def triggers (p : Signal) (zoneArea represented pmDays : Nat)
    (values : List Nat) : Option Signals :=
  if !representative p zoneArea represented || values.isEmpty then none else do
    let n ← alertRun p pmDays false
    let m ← alertRun p pmDays true
    let (info, alert) := signalLevels p
    let exceeded := sustained values n alert
    return ⟨sustained values 1 info || exceeded, exceeded, sustained values m alert⟩

/-- Art. 15(3) and (4). Every alert also activates the information duty. -/
theorem alertImpliesInformation (p : Signal) (area covered days : Nat)
    (xs : List Nat) (result : Signals) (h : triggers p area covered days xs = some result)
    (a : result.alert = true) : result.inform = true := by
  unfold triggers at h
  split at h
  · contradiction
  · cases hn : alertRun p days false <;> cases hm : alertRun p days true <;>
      simp [hn, hm] at h
    subst result
    exact Bool.or_eq_true_iff.mpr (.inr a)

/-- Art. 20(1). The exception for ozone and the narrower option for PM are distinct. -/
inductive ShortTermPlan where
  | noRisk | required | mayRefrain | mayLimitToProtectionAndInformation
  deriving DecidableEq, Repr

/-- Art. 20(1). Supply the risk finding for the relevant alert and duration. Reduction
potential is assessed using the pollutant-specific conditions in subparagraphs 2 and 3. -/
def shortTermPlan (p : Signal) (risk noSignificantOzonePotential pmSeverelyLimited : Bool) :
    ShortTermPlan :=
  if !risk then .noRisk
  else if p == .ozone && noSignificantOzonePotential then .mayRefrain
  else if (p == .pm10 || p == .pm25) && pmSeverelyLimited then
    .mayLimitToProtectionAndInformation
  else .required

end EuLaw.Environment.AmbientAir
