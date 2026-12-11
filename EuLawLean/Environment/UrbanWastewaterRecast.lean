import EuLawLean.Environment.UrbanWasteWater
import EuLawLean.Environment.WaterFramework

/-!
# Directive (EU) 2024/3019 concerning urban wastewater treatment (recast)

Source: consolidated version 02024L3019-20241212 (CELLAR,
<http://publications.europa.eu/resource/celex/02024L3019-20241212>), ELI
<http://data.europa.eu/eli/dir/2024/3019/oj>, OJ L, 2024/3019, 12.12.2024. CELLAR records no
amending act. The consolidated text already carries the corrigendum marked C1 (Annex I,
Table 2, Note 3). This file is named `UrbanWastewaterRecast` so that it does not collide, on
case-insensitive file systems, with `UrbanWasteWater.lean` (Directive 91/271/EEC). The recast
repeals that Directive from 1 August 2027 (Art. 32(1)). The switch between the two acts and the
continued provisions of Art. 32(3) to (7) are modelled there (`UrbanWasteWater.governing`,
`UrbanWasteWater.Continuation`). This module reuses from it the `Requirement` and `Measurement`
types, the conformity tests, the Table 4 counts (`maxFailing`, the same rows as Table 3 of
91/271) and `Territory` (Mayotte). From `WaterFramework` it reuses the date of the first river
basin management plan update after 1 January 2025 (Art. 5(2)).

Checked figures and rules:
* Art. 2(10): 1 p.e. = 60 g BOD5 per day, as in 91/271. Arts. 3(3) and 6(5): the load is the
  maximum average weekly load of the year.
* Art. 3(1) and (2): collecting systems and connection of every domestic source for
  agglomerations of 2 000 p.e. and above, and for 1 000 to 1 999 p.e. by 31 December 2035.
  Derogation of at most 8 years where on 1 January 2025 less than 50 % of those agglomerations
  (or of their load) are served, 10 years below 25 %; for Bulgaria, Croatia and Romania 12 and
  14 years. Only if the first national implementation programme carries the elements of the
  fourth subparagraph.
* Art. 4(1), (4) and (5): individual systems only where a collecting system brings no benefit,
  is not feasible or costs too much. The design rules do not bind systems established before
  1 January 2025. Implementing acts are due by 2 January 2028. Above 2 % of the national load of
  agglomerations of 2 000 p.e. and above, a justification goes to the Commission.
* Art. 5(1), (2), (3) and (7): integrated management plans for agglomerations of 100 000 p.e. and
  above by 31 December 2033. A list of agglomerations of 10 000 to 100 000 p.e. meeting a
  condition of 5(2)(a) to (d) (storm water overflow above 2 % of the collected load in (b)) is due
  six months after the first river basin plan update following 1 January 2025, at the latest
  22 June 2028. Their plans are due by 31 December 2039, and within six years of a later
  inclusion.
* Art. 6(1) to (4): secondary treatment (Annex I, Table 1) for 2 000 p.e. and above. Coastal
  agglomerations of 2 000 to 9 999 p.e. applying appropriate treatment under 91/271 on
  1 January 2025, and discharges into less sensitive areas, are not bound until 31 December 2037.
  For 1 000 to 1 999 p.e. the deadline is 31 December 2035, with the derogations of Art. 3(2). Less
  stringent treatment is allowed until 31 December 2045 for high mountain waters (above 1 500 m),
  deep marine waters of less-populated outermost regions (below 150 000 p.e.) and cold-climate
  agglomerations of 1 000 to 1 999 p.e. with an inlet below 6 degrees C. Detailed studies are
  needed.
* Art. 7(1): plants of 150 000 p.e. and above not applying tertiary treatment on 1 January 2025:
  30 % by 31 December 2033, 70 % by 31 December 2036. All plants of that size by 31 December 2039.
* Art. 7(2): list of areas sensitive to eutrophication by 31 December 2027, updated every six
  years from 31 December 2033.
* Art. 7(3) and (4): agglomerations of 10 000 p.e. and above discharging into sensitive areas:
  20 % by 2033, 40 % by 2036, 60 % by 2039, all by 31 December 2045 (each 31 December). Derogation
  of at most eight years if at least 50 % were not compliant on 1 January 2025. Plants of
  150 000 p.e. and above keep the Art. 7(1) deadlines.
* Art. 7(6): nitrogen up to five years later for plants under construction, under major
  refurbishment or commissioned in 2021 to 2024.
* Art. 7(8): the area-wide alternative: 75 % for phosphorus and nitrogen from 1 January 2025;
  82.5 % and 80 % by 31 December 2039; 87.5 % and 82.5 % by 31 December 2045.
* Art. 7(10), 7(11) and 8(7): seven years after a later inclusion in the list. The number of
  plants is rounded to the nearest integer, a tie rounded down.
* Art. 8(1): quaternary treatment for plants of 150 000 p.e. and above: 20 % by 31 December 2033,
  60 % by 31 December 2039, all by 31 December 2045.
* Art. 8(2): list of risk areas by 31 December 2030, reviewed in 2033 and every six years. Areas
  (a) to (c) of the second subparagraph are listed unless their exception is shown. Areas (a) to
  (g) of the third subparagraph are listed on the basis of a risk assessment (rivers: dilution
  ratio below 10, Art. 2(18)).
* Art. 8(4) and (5): agglomerations of 10 000 p.e. and above discharging into a risk area: 10 % by
  2033, 30 % by 2036, 60 % by 2039, 100 % by 31 December 2045. Later inclusion: seven years, but
  not later than those deadlines.
* Art. 9(1) and (2), Annex III: by 31 December 2028, producers of human medicinal products
  (Directive 2001/83/EC) and cosmetic products (Regulation 1223/2009) bear extended producer
  responsibility. It covers at least 80 % of the full costs of Art. 8, including the
  micropollutant monitoring of Art. 21(1)(a), plus the costs of data and of exercising the
  responsibility. A producer is exempt with less than 1 tonne a year of the substances on the
  Union market, or with substances that are rapidly biodegradable or generate no
  micropollutants. Contributions follow quantities and hazardousness (Art. 9(3)(c)).
* Art. 11(1): energy audits every four years, the first by 31 December 2028 (100 000 p.e. and
  above) or 31 December 2032 (10 000 to 99 999 p.e.).
* Art. 11(2) to (4): at national level, renewable energy generated by or for plants of
  10 000 p.e. and above, purchased renewable energy excluded, equals at least 20 % (31 December
  2030), 40 % (2035), 70 % (2040) and 100 % (2045) of their total annual energy use.
  Exceptionally, purchases of non-fossil energy count up to 35 % for the 2045 objective, and up
  to 5 percentage points for the 2040 objective.
* Art. 16: biodegradable direct discharges from plants of 4 000 p.e. and above in an Annex IV
  sector and outside Annex I to Directive 2010/75/EU.
* Art. 32(2): in Mayotte, Arts. 3(1) and 6(1) apply from 31 December 2030 and Arts. 3(2) and
  6(3) from 31 December 2040.
* Art. 33(1): transposition of Arts. 2 to 11 and 14 to 26 by 31 July 2027.
* Art. 34: in force on the twentieth day after publication (1 January 2025). Arts. 12 and 13 and
  Annexes II and IV apply from 1 August 2027.
* Annex I, Table 1: BOD5 25 mg/l or 70 to 90 % (40 % under Art. 6(4)). COD 125 mg/l or 75 %, or
  instead TOC 37 mg/l or 75 % (Note 2). Total suspended solids 35 mg/l or 90 %, optional.
* Annex I, Table 2: total phosphorus 0.7 mg/l or 87.5 % (10 000 to 149 999 p.e.), 0.5 mg/l or
  90 % (150 000 p.e. and above). Total nitrogen 10 mg/l or 8 mg/l, or 80 %, as annual means.
  Both parameters under Art. 7(1); one or both under Art. 7(3). Note 5: nitrogen samples with an
  effluent temperature below 12 degrees C (with the showings required) or below 5 degrees C may
  be left out of the annual mean.
* Annex I, Table 3 and Part C, point 4(d): at least 80 % average removal over at least six
  indicator substances, twice as many of category 1 as of category 2.
* Annex I, Part C, point 3: minimum samples per year: 12 (1 000 to 9 999 p.e.), 24 (10 000 to
  49 999), one a week (50 000 to 149 999), two a week (150 000 and above). For micropollutants:
  12, 24 and 24 from 10 000 p.e. Part C, point 4(b): deviation of failing samples at most 100 %,
  150 % for suspended solids. Part C, point 6: lagooning, unfiltered suspended solids at most
  150 mg/l.

Differences from the figures given with the task:
* Art. 3: the 31 December 2035 deadline concerns only agglomerations of 1 000 to 1 999 p.e.
  Those of 2 000 p.e. and above are bound without a new date. The derogations (8 to 14 years)
  can postpone the 2035 deadline to 31 December 2049 at most.
* Art. 7(1): the 150 000 p.e. threshold refers to the load of the treatment plant, not the
  agglomeration. The milestones there are 30 % (2033) and 70 % (2036).
* Art. 8: besides Art. 8(1), Art. 8(4) binds agglomerations of 10 000 p.e. and above
  discharging into the risk areas of Art. 8(2).
* Art. 9: the 80 % covers the full costs of complying with Art. 8, including the micropollutant
  monitoring, not only the treatment.

Not modelled: Art. 1; Art. 2 apart from points 10 and 18; the qualitative rules of Arts. 4(2)
and (3); Annex V; Art. 8(8) (reuse); Arts. 9(3)(a), (d), (e), 9(4) and 10 (producer
responsibility organisations); Arts. 12 to 15 and 17 to 31; Art. 32 beyond its point 2 (modelled
in `UrbanWasteWater`); Annex I, Parts A and B points 1 and 5 to 7; Annexes II and V to VIII.

Assumptions:
* An obligation without a date in the recast (Arts. 3(1), 6(1)) is taken as due on the
  transposition date, 31 July 2027 (Art. 33(1)), the day before the repeal of 91/271, which bound
  the same agglomerations.
* A derogation "for a maximum period of N years" from 31 December 2035 ends on 31 December
  2035 + N. It is modelled at its maximum (`Extension`); a shorter derogation lies in between.
* Mayotte (Art. 32(2)): the deadlines of Arts. 3(2) and 6(3) are 31 December 2040, or a later
  derogation date. When an exception of Art. 6(1) or (2) applies there, 31 December 2037 binds
  instead.
* A single figure `pe` is used both for the plant load (Arts. 7(1), 8(1), 11) and the
  agglomeration size (Arts. 7(3), 8(4)); this assumes one plant per agglomeration. A discharge
  into the catchment of a sensitive area (Art. 7(9)) counts as a discharge into the area.
* The percentages of Arts. 7(1), 7(3), 8(1) and 8(4) are counts of plants or agglomerations
  rounded under Arts. 7(11) and 8(7). Art. 8(7) covers only Art. 8(1)(a) and (b); the same
  rounding is assumed for Art. 8(4).
* Art. 8(5) is read literally: the seven-year period is capped at 31 December 2045.
* Art. 9(1): points (b) and (c) are covered in full; the 80 % floor applies to point (a).
  Contributions are allocated pro rata to quantity times a hazard factor (an input). The
  1 tonne threshold is measured in kilograms.
* Art. 11(3) caps purchased non-fossil energy at 35 % of the energy used; Art. 11(4) at 5 % of
  it, from 31 December 2040 until the 2045 objective binds. National totals are inputs in MWh.
* Annex I, Part C, point 3: "one sample per week" is 52 a year, "two a week" 104. Below
  10 000 p.e. no micropollutant samples are required.
* Annex I, Table 3: when the competent authority designates other substances (fewer than six
  measurable), the 2:1 ratio is not applied. Each entry is a distinct substance.
* Annex I, Table 1: the BOD5 reduction is a national choice in the range 70 to 90 %
  (`UrbanWasteWater.Table1Choice`).

No judgment of the Court of Justice is relied on: CELLAR links none to the recast, and
judgments on Directive 91/271/EEC are not cited as applying it. Pending proposals were not
checked against their text; none is modelled.
-/

namespace EuLaw.Environment.UrbanWastewaterRecast

open EuLaw.Time
open EuLaw.Environment.UrbanWasteWater (Requirement Measurement Sample Territory Nutrient
  Table1Choice atLeastAsEarly optAtLeastAsStrict maxFailing conforms annualMeanConforms)

/-! ## Dates (Arts. 33 and 34) -/

/-- Art. 34: entry into force on the twentieth day following publication in the OJ of
    12 December 2024 (computed in `UrbanWasteWater.recastEntryIntoForce`). -/
def entryIntoForce : Date := UrbanWasteWater.recastEntryIntoForce

/-- Art. 34: the Directive entered into force on 1 January 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 1, 1⟩ := by decide

/-- Arts. 3(2), 6(1) to (3), 7(1), 7(4) and 9: the reference date for the existing situation,
    1 January 2025. -/
def referenceDate : Date := ⟨2025, 1, 1⟩

/-- Art. 33(1): Arts. 2 to 11 and 14 to 26 and Annexes I, III, V and VI are transposed by
    31 July 2027. -/
def transpositionDeadline : Date := ⟨2027, 7, 31⟩

/-- Art. 34, second paragraph: Arts. 12 and 13 and Annexes II and IV apply from 1 August 2027. -/
def laterApplication : Date := ⟨2027, 8, 1⟩

/-- Arts. 32(1), 33(1) and 34: the transposition deadline is the eve of the repeal of Directive
    91/271/EEC, which is also the day from which Arts. 12 and 13 apply. -/
theorem transposition_eve_of_repeal :
    transpositionDeadline.addDays 1 = UrbanWasteWater.repealDate ∧
      laterApplication = UrbanWasteWater.repealDate := by decide

/-- Helper for Arts. 3 to 11: 31 December of year `y`. -/
def dec31 (y : Nat) : Date := ⟨y, 12, 31⟩

/-! ## Load (Arts. 2(10), 3(3) and 6(5)) -/

/-- Art. 2(10): 1 p.e. is a BOD5 load of 60 g of oxygen per day, as in Directive 91/271/EEC. -/
def gramsBodPerPe : Nat := 60

/-- Art. 2(10): the figure is unchanged from Directive 91/271/EEC, Art. 2(6). -/
theorem gramsBodPerPe_unchanged : gramsBodPerPe = UrbanWasteWater.gramsBodPerPe := rfl

/-- Arts. 3(3) and 6(5): the load in p.e. is the maximum average weekly load of the year (heavy
    rain excluded beforehand), in g BOD5 per day, divided by 60 and rounded down. -/
def loadPe (weeklyAveragesGPerDay : List Nat) : Nat :=
  UrbanWasteWater.peOfWeeklyLoads weeklyAveragesGPerDay

/-! ## Derogations of Arts. 3(2) and 6(3) -/

/-- Art. 3(2), second and third subparagraphs, and Art. 6(3): Bulgaria, Croatia and Romania have
    longer derogations. -/
inductive Group where
  | general | bgHrRo
  deriving DecidableEq, Repr

/-- Art. 3(2) and Art. 6(3): the derogation used for agglomerations of 1 000 to 1 999 p.e., at
    its maximum length (8 or 10 years, 12 or 14 for Bulgaria, Croatia and Romania). -/
inductive Extension where
  | none | eight | ten | twelve | fourteen
  deriving DecidableEq, Repr

/-- Art. 3(2) and Art. 6(3): the number of years of a derogation. -/
def Extension.years : Extension → Nat
  | .none => 0
  | .eight => 8
  | .ten => 10
  | .twelve => 12
  | .fourteen => 14

/-- Art. 3(2), second to fifth subparagraphs, and Art. 6(3), second to fifth subparagraphs: the
    longest derogation available, from the shares (basis points) on 1 January 2025 of the
    agglomerations of 1 000 to 1 999 p.e. that are served and of their load that is served. The
    first national implementation programme must contain the elements of the fourth
    subparagraph. -/
def maxExtension (g : Group) (aggShareBp loadShareBp : Nat) (programmeComplete : Bool) :
    Extension :=
  if !programmeComplete then .none
  else if aggShareBp < 2500 ∨ loadShareBp < 2500 then
    (match g with | .general => .ten | .bgHrRo => .fourteen)
  else if aggShareBp < 5000 ∨ loadShareBp < 5000 then
    (match g with | .general => .eight | .bgHrRo => .twelve)
  else .none

/-- Art. 3(2) and Art. 6(3): a derogation is permitted if it is not longer than the maximum. -/
def Extension.permitted (e : Extension) (g : Group) (aggShareBp loadShareBp : Nat)
    (programmeComplete : Bool) : Bool :=
  decide (e.years ≤ (maxExtension g aggShareBp loadShareBp programmeComplete).years)

/-- Art. 3(2), first subparagraph: 31 December 2035, extended by the derogation. -/
def Extension.deadline : Extension → Date
  | .none => dec31 2035
  | .eight => dec31 2043
  | .ten => dec31 2045
  | .twelve => dec31 2047
  | .fourteen => dec31 2049

/-- Art. 32(2): in Mayotte Arts. 3(2) and 6(3) apply from 31 December 2040, or from the later
    end of a derogation (assumption). -/
def Extension.mayotteDeadline : Extension → Date
  | .none => dec31 2040
  | .eight => dec31 2043
  | .ten => dec31 2045
  | .twelve => dec31 2047
  | .fourteen => dec31 2049

/-- Art. 3(2): without programme no derogation is available. -/
theorem maxExtension_no_programme (g : Group) (a l : Nat) :
    maxExtension g a l false = .none := by
  simp [maxExtension]

/-- Art. 3(2): the derogation never exceeds 14 years. -/
theorem maxExtension_le_14 (g : Group) (a l : Nat) (p : Bool) :
    (maxExtension g a l p).years ≤ 14 := by
  unfold maxExtension
  cases g <;> cases p <;> simp only [Bool.not_false, Bool.not_true] <;>
    (repeat' split) <;> simp [Extension.years]

/-- Art. 3(2): a worse situation on 1 January 2025 never gives a shorter maximum derogation. -/
theorem maxExtension_antitone (g : Group) (p : Bool) {a a' l l' : Nat} (ha : a' ≤ a)
    (hl : l' ≤ l) :
    (maxExtension g a l p).years ≤ (maxExtension g a' l' p).years := by
  unfold maxExtension
  cases g <;> cases p <;> simp only [Bool.not_false, Bool.not_true] <;>
    (repeat' split) <;> simp [Extension.years] <;> omega

/-! ## Collecting systems (Art. 3) -/

/-- Art. 3(1) and (2), Art. 32(2): the date by which an agglomeration must have a collecting
    system to which all its domestic sources are connected. 2 000 p.e. and above: the
    transposition date (31 December 2030 in Mayotte); 1 000 to 1 999 p.e.: 31 December 2035, or
    the derogation date (31 December 2040 in Mayotte); below 1 000 p.e.: no obligation. -/
def collectingDeadline (t : Territory) (e : Extension) (pe : Nat) : Option Date :=
  if 2000 ≤ pe then
    some (match t with | .general => transpositionDeadline | .mayotte => dec31 2030)
  else if 1000 ≤ pe then
    some (match t with | .general => e.deadline | .mayotte => e.mayotteDeadline)
  else none

/-- Art. 3: a larger agglomeration never has a later collecting-system deadline. -/
theorem collectingDeadline_mono (t : Territory) (e : Extension) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (collectingDeadline t e b) (collectingDeadline t e a) = true := by
  unfold collectingDeadline
  cases t <;> cases e <;> by_cases h1 : 2000 ≤ b <;> by_cases h2 : 1000 ≤ b <;>
    by_cases h3 : 2000 ≤ a <;> by_cases h4 : 1000 ≤ a <;>
    simp only [h1, h2, h3, h4, ↓reduceIte] <;> first | decide | omega

/-- Art. 3(2): the latest possible collecting-system deadline is 31 December 2049 (Bulgaria,
    Croatia or Romania, 14 years). -/
theorem collectingDeadline_bound (t : Territory) (e : Extension) (pe : Nat) (d : Date)
    (h : collectingDeadline t e pe = some d) : d.toDays ≤ (dec31 2049).toDays := by
  unfold collectingDeadline at h
  cases t <;> cases e <;> by_cases h1 : 2000 ≤ pe <;> by_cases h2 : 1000 ≤ pe <;>
    simp only [h1, h2, ↓reduceIte, Option.some.injEq, reduceCtorEq] at h <;>
    subst_vars <;> decide

/-! ## Individual systems (Art. 4) -/

/-- Art. 4(1): a derogation from Art. 3 for individual systems is allowed only if a collecting
    system would bring no environmental or health benefit, is not technically feasible or would
    involve excessive cost. -/
def individualSystemsAllowed (noBenefit notFeasible excessiveCost : Bool) : Bool :=
  noBenefit || notFeasible || excessiveCost

/-- Art. 4(4), second and third subparagraphs: implementing acts on design and inspections are
    adopted by 2 January 2028; the design requirements do not apply to individual systems
    established before 1 January 2025. -/
def individualDesignRulesApply (established : Date) : Bool :=
  decide (referenceDate.toDays ≤ established.toDays)

/-- Art. 4(4): deadline for the implementing acts on individual systems. -/
def individualImplementingActsDeadline : Date := ⟨2028, 1, 2⟩

/-- Art. 4(5): a Member State whose individual systems handle more than 2 % of the national
    load of agglomerations of 2 000 p.e. and above must justify their use to the Commission. -/
def individualJustificationNeeded (individualLoadPe nationalLoadPe : Nat) : Bool :=
  decide (2 * nationalLoadPe < 100 * individualLoadPe)

/-! ## Integrated urban wastewater management plans (Art. 5) -/

/-- Art. 5(2)(a) to (d): the conditions for listing an agglomeration of 10 000 to 100 000 p.e.
    Point (b): storm water overflow above 2 % of the annual collected load (dry weather flow). -/
def art5ListCondition (overflowRisk : Bool) (overflowLoad collectedLoad : Nat)
    (preventsObjectives pollutedSeparateRunoff : Bool) : Bool :=
  overflowRisk || decide (2 * collectedLoad < 100 * overflowLoad) || preventsObjectives ||
    pollutedSeparateRunoff

/-- Art. 5(2): the first update of the river basin management plan after 1 January 2025 under
    Art. 13(7) of Directive 2000/60/EC is due on 22 December 2027 (`WaterFramework`). -/
def firstRbmpUpdate : Date := WaterFramework.planDeadline .general 3

/-- Art. 5(2): the list is established six months after the first plan update (Regulation
    1182/71), at the latest on 22 June 2028. -/
def art5ListDeadline (hol : List Date) (rbmpUpdate : Date) : Date :=
  let sixMonths := Reg1182_71.periodEndDate hol rbmpUpdate (.months 6)
  if sixMonths.toDays ≤ (⟨2028, 6, 22⟩ : Date).toDays then sixMonths else ⟨2028, 6, 22⟩

/-- Art. 5(1) and (3): the integrated plan is due by 31 December 2033 for agglomerations of
    100 000 p.e. and above and by 31 December 2039 for listed agglomerations of 10 000 p.e. and
    above. -/
def iuwmpDeadline (pe : Nat) (listed : Bool) : Option Date :=
  if 100000 ≤ pe then some (dec31 2033)
  else if 10000 ≤ pe ∧ listed = true then some (dec31 2039)
  else none

/-- Art. 5: a larger agglomeration never has a later plan deadline. -/
theorem iuwmpDeadline_mono (listed : Bool) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (iuwmpDeadline b listed) (iuwmpDeadline a listed) = true := by
  unfold iuwmpDeadline
  cases listed <;> by_cases h1 : 100000 ≤ b <;> by_cases h2 : 10000 ≤ b <;>
    by_cases h3 : 100000 ≤ a <;> by_cases h4 : 10000 ≤ a <;>
    simp [h1, h2, h3, h4] <;> first | decide | omega

/-- Art. 5(7): after a later inclusion in the list, the plan is due within six years. -/
def iuwmpAfterInclusion (hol : List Date) (inclusion : Date) : Date :=
  Reg1182_71.periodEndDate hol inclusion (.years 6)

/-! ## Secondary treatment (Art. 6) -/

/-- Art. 6(1), second subparagraph, and Art. 6(2): the situation on 1 January 2025. -/
structure SecondarySituation where
  /-- Art. 6(1): coastal discharge applying appropriate treatment under Art. 7 of 91/271. -/
  coastalAppropriate2025 : Bool := false
  /-- Art. 6(2): discharge into a less sensitive area under Art. 6(1) of 91/271. -/
  lessSensitive2025 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): the exception postponing secondary treatment to 31 December 2037
    applies (coastal only from 2 000 to 9 999 p.e.). -/
def SecondarySituation.postponed (s : SecondarySituation) (pe : Nat) : Bool :=
  s.lessSensitive2025 || (s.coastalAppropriate2025 && decide (2000 ≤ pe) && decide (pe < 10000))

/-- Art. 6(1) to (3) and Art. 32(2): the secondary treatment deadline. 2 000 p.e. and above:
    the transposition date (31 December 2030 in Mayotte), or 31 December 2037 under the
    exceptions of Art. 6(1) and (2); 1 000 to 1 999 p.e.: 31 December 2035 or the derogation date
    (31 December 2040 in Mayotte); below 1 000 p.e.: none. -/
def secondaryDeadline (t : Territory) (e : Extension) (s : SecondarySituation) (pe : Nat) :
    Option Date :=
  if 2000 ≤ pe then
    if s.postponed pe then some (dec31 2037)
    else some (match t with | .general => transpositionDeadline | .mayotte => dec31 2030)
  else if 1000 ≤ pe then
    some (match t with | .general => e.deadline | .mayotte => e.mayotteDeadline)
  else none

/-- Art. 6: without the exceptions of Art. 6(1) and (2), a larger agglomeration never has a
    later secondary treatment deadline. -/
theorem secondaryDeadline_mono (t : Territory) (e : Extension) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (secondaryDeadline t e {} b) (secondaryDeadline t e {} a) = true := by
  unfold secondaryDeadline SecondarySituation.postponed
  cases t <;> cases e <;> by_cases h1 : 2000 ≤ b <;> by_cases h2 : 1000 ≤ b <;>
    by_cases h3 : 2000 ≤ a <;> by_cases h4 : 1000 ≤ a <;>
    simp [h1, h2, h3, h4] <;> first | decide | omega

/-- Art. 6(2) (counterexample): with a discharge into a less sensitive area, a 1 500 p.e.
    agglomeration is bound by 31 December 2035 but a 5 000 p.e. one only by 31 December 2037. -/
theorem secondary_lessSensitive_not_monotone :
    secondaryDeadline .general .none { lessSensitive2025 := true } 1500 = some (dec31 2035) ∧
      secondaryDeadline .general .none { lessSensitive2025 := true } 5000 =
        some (dec31 2037) := by decide

/-- Art. 6(1), second subparagraph (counterexample): a coastal 9 999 p.e. agglomeration applying
    appropriate treatment has until 31 December 2037, a 10 000 p.e. one only until the
    transposition date. -/
theorem secondary_coastal_threshold :
    secondaryDeadline .general .none { coastalAppropriate2025 := true } 9999 =
        some (dec31 2037) ∧
      secondaryDeadline .general .none { coastalAppropriate2025 := true } 10000 =
        some transpositionDeadline := by decide

/-- Art. 6(4): the grounds for less stringent treatment. -/
inductive LessStringentGround where
  /-- Art. 6(4)(a): waters above an altitude of 1 500 m. -/
  | highMountain (altitudeM : Nat)
  /-- Art. 6(4)(b): deep marine waters of a less-populated outermost region (Art. 349 TFEU). -/
  | deepMarine (lessPopulatedOutermost : Bool)
  /-- Art. 6(4)(c): cold climate, average quarterly inlet temperature in tenths of a degree C. -/
  | coldClimate (inletTenthsC : Nat)
  deriving DecidableEq, Repr

/-- Art. 6(4): less stringent treatment is allowed until 31 December 2045 on one of the grounds,
    where effective biological treatment is difficult and the Member State has given the
    Commission the detailed studies. -/
def lessStringentAllowed (d : Date) (g : LessStringentGround) (pe : Nat) (difficult studies : Bool) :
    Bool :=
  decide (d.toDays ≤ (dec31 2045).toDays) && difficult && studies &&
    match g with
    | .highMountain alt => decide (1500 < alt)
    | .deepMarine o => o && decide (pe < 150000)
    | .coldClimate temp => decide (1000 ≤ pe) && decide (pe < 2000) && decide (temp < 60)

/-! ## Annex I, Table 1 (secondary treatment) -/

/-- Annex I, Table 1: the parameters. Note 2: Member States measure either COD or TOC. -/
inductive Parameter where
  | bod5 | cod | toc | tss
  deriving DecidableEq, Repr

/-- Annex I, Table 1: BOD5 25 mg/l or 70 to 90 % (40 % under Art. 6(4)); COD 125 mg/l or 75 %;
    TOC 37 mg/l or 75 %; total suspended solids (optional, Note 3) 35 mg/l or 90 %.
    Concentrations in micrograms per litre, reductions in basis points. -/
def table1 (c : Table1Choice) (lessStringent : Bool) : Parameter → Option Requirement
  | .bod5 => some ⟨some 25000, if lessStringent then 4000 else c.bodMinReductionBp⟩
  | .cod => some ⟨some 125000, 7500⟩
  | .toc => some ⟨some 37000, 7500⟩
  | .tss => if c.tssApplied then some ⟨some 35000, 9000⟩ else none

/-- Helper for Annex I, Table 1: the parameters of Directive 91/271/EEC. -/
def Parameter.ofOld : UrbanWasteWater.Parameter → Parameter
  | .bod5 => .bod5
  | .cod => .cod
  | .tss => .tss

/-- Annex I, Table 1: outside the high mountain case, the BOD5, COD and suspended solids values
    are those of Table 1 of Directive 91/271/EEC. -/
theorem table1_unchanged (c : Table1Choice) (pe : Nat) (p : UrbanWasteWater.Parameter) :
    table1 c false (Parameter.ofOld p) = UrbanWasteWater.table1 c false pe p := by
  cases p <;> rfl

/-- Annex I, Part C, point 4(b): failing samples may deviate by at most 100 %, 150 % for total
    suspended solids. -/
def maxDeviationPct : Parameter → Nat
  | .tss => 150
  | _ => 100

/-- Annex I, Part C, point 4(a) and (b), and Table 4: a series conforms for one parameter of
    Table 1 if the failing samples are within Table 4 and the deviation limit. -/
def table1Conforms (c : Table1Choice) (lessStringent : Bool) (p : Parameter)
    (samples : List Sample) : Bool :=
  match table1 c lessStringent p with
  | some r => conforms r (maxDeviationPct p) samples
  | none => true

/-- Annex I, Part C, point 6: lagooning discharges, unfiltered suspended solids at most
    150 mg/l. -/
def lagooningTssOk (unfilteredTssUgL : Nat) : Bool := decide (unfilteredTssUgL ≤ 150000)

/-- Annex I, Table 4: the maximum number of failing samples (same rows as Table 3 of
    91/271). -/
def maxFailingSamples (n : Nat) : Nat := maxFailing n

/-! ## Tertiary treatment (Art. 7, Annex I, Table 2) -/

/-- Annex I, Table 2: total phosphorus 0.7 mg/l or 87.5 % (10 000 to 149 999 p.e.), 0.5 mg/l or
    90 % (150 000 p.e. and above); total nitrogen 10 mg/l or 8 mg/l, or 80 %. -/
def table2 (pe : Nat) : Nutrient → Requirement
  | .phosphorus => if 150000 ≤ pe then ⟨some 500, 9000⟩ else ⟨some 700, 8750⟩
  | .nitrogen => ⟨some (if 150000 ≤ pe then 8000 else 10000), 8000⟩

/-- Annex I, Table 2: under Art. 7(1) (150 000 p.e. and above) both parameters apply; under
    Art. 7(3) the parameters chosen for the local situation. -/
def table2Applies (pe : Nat) (localChoice : Nutrient → Bool) (n : Nutrient) : Bool :=
  decide (150000 ≤ pe) || localChoice n

/-- Annex I, Table 2: under Art. 7(3) at least one parameter must be applied. -/
def LocalChoiceValid (localChoice : Nutrient → Bool) : Prop :=
  localChoice .phosphorus = true ∨ localChoice .nitrogen = true

/-- Art. 7(5) and Annex I, Part C, point 4(c): the annual mean conforms to Table 2. -/
def table2Conforms (pe : Nat) (n : Nutrient) (ms : List Measurement) : Bool :=
  annualMeanConforms (table2 pe n) ms

/-- Annex I, Table 2: a larger plant is subject to requirements at least as strict. -/
theorem table2_mono {a b : Nat} (h : a ≤ b) (n : Nutrient) :
    (table2 b n).atLeastAsStrict (table2 a n) = true := by
  cases n <;> by_cases h1 : 150000 ≤ a <;> by_cases h2 : 150000 ≤ b <;>
    simp [table2, h1, h2, Requirement.atLeastAsStrict] <;> omega

/-- Annex I, Table 2: from 10 000 p.e. the recast values are at least as strict as Table 2 of
    Directive 91/271/EEC, whatever valid national choice was made under it. -/
theorem table2_stricter_than_91_271 (c : UrbanWasteWater.Table2Choice) (hc : c.Valid)
    (pe : Nat) (n : Nutrient) :
    optAtLeastAsStrict (some (table2 pe n)) (UrbanWasteWater.table2 c pe n) = true := by
  unfold UrbanWasteWater.Table2Choice.Valid at hc
  cases n <;> by_cases h1 : 150000 ≤ pe <;> by_cases h2 : 100000 < pe <;>
    by_cases hp : c.phosphorusApplied <;> by_cases hn : c.nitrogenApplied <;>
    simp [table2, UrbanWasteWater.table2, optAtLeastAsStrict, Requirement.atLeastAsStrict,
      h1, h2, hp, hn] <;> omega

/-- Annex I, Table 2, Note 5: a nitrogen sample (concentration and effluent temperature of the
    biological reactor in tenths of a degree C) may be left out below 5 degrees C, and below
    12 degrees C where no adverse effect and excessive cost or energy are shown. -/
def nitrogenSampleCounted (showings : Bool) (tempTenthsC : Nat) : Bool :=
  !(decide (tempTenthsC < 50) || (showings && decide (tempTenthsC < 120)))

/-- Art. 7(2): the list of areas sensitive to eutrophication is due by 31 December 2027 and
    updated every six years from 31 December 2033 (`k` = 0 is the first update). -/
def sensitiveListDeadline : Option Nat → Date
  | none => dec31 2027
  | some k => dec31 (2033 + 6 * k)

/-- Art. 7(4): the eight-year derogation needs at least 50 % of the agglomerations concerned not
    compliant on 1 January 2025 and a complete first national implementation programme. -/
def art7_4Available (nonCompliantShareBp : Nat) (programmeComplete : Bool) : Bool :=
  decide (5000 ≤ nonCompliantShareBp) && programmeComplete

/-- Art. 7(1), (3), (4) and (9): the final tertiary treatment deadline: 31 December 2039 for
    plants of 150 000 p.e. and above (whatever the derogation, Art. 7(4), last sentence); for
    10 000 p.e. and above discharging into a sensitive area or its catchment, 31 December 2045,
    or 31 December 2053 with the Art. 7(4) derogation; otherwise none. -/
def tertiaryDeadline (pe : Nat) (sensitive derogation : Bool) : Option Date :=
  if 150000 ≤ pe then some (dec31 2039)
  else if 10000 ≤ pe ∧ sensitive = true then
    some (if derogation then dec31 2053 else dec31 2045)
  else none

/-- Art. 7: a larger plant or agglomeration never has a later tertiary treatment deadline. -/
theorem tertiaryDeadline_mono (sensitive derogation : Bool) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (tertiaryDeadline b sensitive derogation)
      (tertiaryDeadline a sensitive derogation) = true := by
  unfold tertiaryDeadline
  cases sensitive <;> cases derogation <;> by_cases h1 : 150000 ≤ b <;>
    by_cases h2 : 10000 ≤ b <;> by_cases h3 : 150000 ≤ a <;> by_cases h4 : 10000 ≤ a <;>
    simp [h1, h2, h3, h4] <;> first | decide | omega

/-- Art. 7(4), last sentence: the derogation does not move the deadline of plants of
    150 000 p.e. and above. -/
theorem tertiary_large_ignores_derogation (pe : Nat) (s : Bool) (h : 150000 ≤ pe) :
    tertiaryDeadline pe s true = tertiaryDeadline pe s false := by
  simp [tertiaryDeadline, h]

/-- Art. 7(6): for plants under construction, under major refurbishment or commissioned after
    31 December 2020 and before 1 January 2025, the nitrogen requirements apply at the latest
    five years after the deadline. -/
def nitrogenDeadline (pe : Nat) (sensitive derogation recentPlant : Bool) : Option Date :=
  (tertiaryDeadline pe sensitive derogation).map
    (fun d => if recentPlant then ⟨d.year + 5, d.month, d.day⟩ else d)

/-- Art. 7(6): a plant commissioned in 2023 has until 31 December 2044 for nitrogen if it treats
    150 000 p.e. or more. -/
theorem nitrogenDeadline_recent : nitrogenDeadline 200000 false false true = some (dec31 2044) := by
  decide

/-- Art. 7(10): a plant in an area added to the list by a later update complies within seven
    years of the inclusion. -/
def tertiaryAfterInclusion (hol : List Date) (inclusion : Date) : Date :=
  Reg1182_71.periodEndDate hol inclusion (.years 7)

/-! ## Milestones and rounding (Arts. 7(1), 7(3), 7(11), 8(1), 8(4), 8(7), 11(2)) -/

/-- Arts. 7, 8 and 11: a milestone: from `deadline`, `shareBp` basis points are required. -/
structure Milestone where
  deadline : Date
  shareBp : Nat
  deriving DecidableEq, Repr

/-- Arts. 7, 8 and 11: the share required on date `d`: the highest share of the milestones
    already passed (0 before the first). -/
def requiredShareBp (sched : List Milestone) (d : Date) : Nat :=
  sched.foldr (fun m acc => if m.deadline.toDays ≤ d.toDays then max m.shareBp acc else acc) 0

/-- Arts. 7, 8 and 11: the required share never decreases over time. -/
theorem requiredShareBp_mono (sched : List Milestone) {d e : Date}
    (h : d.toDays ≤ e.toDays) : requiredShareBp sched d ≤ requiredShareBp sched e := by
  induction sched with
  | nil => simp [requiredShareBp]
  | cons m ms ih =>
    simp only [requiredShareBp, List.foldr_cons] at ih ⊢
    by_cases h1 : m.deadline.toDays ≤ d.toDays
    · have h2 : m.deadline.toDays ≤ e.toDays := Nat.le_trans h1 h
      simp only [h1, h2, ↓reduceIte]
      omega
    · by_cases h2 : m.deadline.toDays ≤ e.toDays <;> simp only [h1, h2, ↓reduceIte] <;> omega

/-- Arts. 7(11) and 8(7): the number of plants (or agglomerations) out of `n` that a share of
    `shareBp` basis points requires, rounded to the nearest integer, a tie rounded down. -/
def roundedCount (shareBp n : Nat) : Nat := (shareBp * n + 4999) / 10000

/-- Arts. 7(11) and 8(7): rounding is monotone in the share. -/
theorem roundedCount_mono_share {s s' : Nat} (n : Nat) (h : s ≤ s') :
    roundedCount s n ≤ roundedCount s' n := by
  unfold roundedCount
  have : s * n ≤ s' * n := Nat.mul_le_mul_right n h
  omega

/-- Arts. 7(11) and 8(7): rounding is monotone in the number of plants. -/
theorem roundedCount_mono_n (s : Nat) {n n' : Nat} (h : n ≤ n') :
    roundedCount s n ≤ roundedCount s n' := by
  unfold roundedCount
  have : s * n ≤ s * n' := Nat.mul_le_mul_left s h
  omega

/-- Arts. 7(11) and 8(7): a share of at most 100 % never requires more than all plants. -/
theorem roundedCount_le (s n : Nat) (h : s ≤ 10000) : roundedCount s n ≤ n := by
  unfold roundedCount
  have : s * n ≤ 10000 * n := Nat.mul_le_mul_right n h
  omega

/-- Arts. 7 and 8: 100 % requires every plant. -/
theorem roundedCount_full (n : Nat) : roundedCount 10000 n = n := by
  unfold roundedCount
  omega

/-- Arts. 7, 8 and 11: the number required on date `d` out of `n`. -/
def requiredCount (sched : List Milestone) (n : Nat) (d : Date) : Nat :=
  roundedCount (requiredShareBp sched d) n

/-- Arts. 7 and 8: the required number never decreases over time. -/
theorem requiredCount_mono (sched : List Milestone) (n : Nat) {d e : Date}
    (h : d.toDays ≤ e.toDays) : requiredCount sched n d ≤ requiredCount sched n e :=
  roundedCount_mono_share n (requiredShareBp_mono sched h)

/-- Art. 7(1): 30 % by 31 December 2033, 70 % by 31 December 2036, all by 31 December 2039, for
    plants of 150 000 p.e. and above. -/
def art7_1Schedule : List Milestone :=
  [⟨dec31 2033, 3000⟩, ⟨dec31 2036, 7000⟩, ⟨dec31 2039, 10000⟩]

/-- Art. 7(3) and (4): 20 % by 2033, 40 % by 2036, 60 % by 2039, all by 31 December 2045 (2053
    with the derogation). -/
def art7_3Schedule (derogation : Bool) : List Milestone :=
  [⟨dec31 2033, 2000⟩, ⟨dec31 2036, 4000⟩, ⟨dec31 2039, 6000⟩,
    ⟨if derogation then dec31 2053 else dec31 2045, 10000⟩]

/-- Art. 8(1): 20 % by 31 December 2033, 60 % by 31 December 2039, all by 31 December 2045. -/
def art8_1Schedule : List Milestone :=
  [⟨dec31 2033, 2000⟩, ⟨dec31 2039, 6000⟩, ⟨dec31 2045, 10000⟩]

/-- Art. 8(4): 10 % by 2033, 30 % by 2036, 60 % by 2039, 100 % by 31 December 2045. -/
def art8_4Schedule : List Milestone :=
  [⟨dec31 2033, 1000⟩, ⟨dec31 2036, 3000⟩, ⟨dec31 2039, 6000⟩, ⟨dec31 2045, 10000⟩]

/-- Arts. 7 and 8: every schedule reaches 100 % on its final date and requires nothing before
    1 January 2033. -/
theorem schedules_complete :
    requiredShareBp art7_1Schedule (dec31 2039) = 10000 ∧
      requiredShareBp (art7_3Schedule false) (dec31 2045) = 10000 ∧
      requiredShareBp (art7_3Schedule true) (dec31 2045) = 6000 ∧
      requiredShareBp (art7_3Schedule true) (dec31 2053) = 10000 ∧
      requiredShareBp art8_1Schedule (dec31 2045) = 10000 ∧
      requiredShareBp art8_4Schedule (dec31 2045) = 10000 ∧
      requiredShareBp art7_1Schedule (dec31 2032) = 0 ∧
      requiredShareBp art8_4Schedule (dec31 2032) = 0 := by decide

/-! ## Quaternary treatment (Art. 8, Annex I, Table 3) -/

/-- Art. 8(2), second subparagraph: areas listed unless the exception in each point is shown:
    (a) drinking water abstraction catchments, (b) bathing waters, (c) aquaculture areas. -/
inductive MandatoryArea where
  | drinkingWater | bathing | aquaculture
  deriving DecidableEq, Repr

/-- Art. 8(2), second subparagraph: a mandatory area is listed unless the risk assessment, the
    bathing water profile or the authorities show that micropollutants from urban wastewater
    pose no risk. -/
def mandatoryAreaListed (_a : MandatoryArea) (noRiskShown : Bool) : Bool := !noRiskShown

/-- Art. 2(18) and Art. 8(2), third subparagraph, point (b): the dilution ratio (five-year
    average flow of the river over five-year average discharge volume) is below 10. -/
def dilutionBelow10 (riverFlow dischargeVolume : Nat) : Bool :=
  decide (riverFlow < 10 * dischargeVolume)

/-- Art. 8(2), first subparagraph: the list of risk areas is due by 31 December 2030, reviewed
    in 2033 and every six years thereafter (taken as 31 December; `k` = 0 is the 2033 review). -/
def riskListDeadline : Option Nat → Date
  | none => dec31 2030
  | some k => dec31 (2033 + 6 * k)

/-- Art. 8(1) and (4): the final quaternary treatment deadline: 31 December 2045 for plants of
    150 000 p.e. and above and for agglomerations of 10 000 p.e. and above discharging into a
    risk area; otherwise none. -/
def quaternaryDeadline (pe : Nat) (riskArea : Bool) : Option Date :=
  if 150000 ≤ pe then some (dec31 2045)
  else if 10000 ≤ pe ∧ riskArea = true then some (dec31 2045)
  else none

/-- Art. 8: a larger plant or agglomeration never has a later quaternary treatment deadline. -/
theorem quaternaryDeadline_mono (riskArea : Bool) {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (quaternaryDeadline b riskArea) (quaternaryDeadline a riskArea) = true := by
  unfold quaternaryDeadline
  cases riskArea <;> by_cases h1 : 150000 ≤ b <;> by_cases h2 : 10000 ≤ b <;>
    by_cases h3 : 150000 ≤ a <;> by_cases h4 : 10000 ≤ a <;>
    simp [h1, h2, h3, h4] <;> first | decide | omega

/-- Art. 8(5): after a later inclusion in the list, seven years, but not later than the
    Art. 8(4) deadline of 31 December 2045. -/
def quaternaryAfterInclusion (hol : List Date) (inclusion : Date) : Date :=
  let seven := Reg1182_71.periodEndDate hol inclusion (.years 7)
  if seven.toDays ≤ (dec31 2045).toDays then seven else dec31 2045

/-- Art. 8(5): the deadline after a later inclusion never passes 31 December 2045. -/
theorem quaternaryAfterInclusion_le (hol : List Date) (inclusion : Date) :
    (quaternaryAfterInclusion hol inclusion).toDays ≤ (dec31 2045).toDays := by
  unfold quaternaryAfterInclusion
  dsimp only
  split <;> omega

/-- Annex I, Table 3, Note 1: the indicator substances; `designated` is a substance designated
    by the competent authority under Note 2. -/
inductive Indicator where
  | amisulpride | carbamazepine | citalopram | clarithromycin | diclofenac
  | hydrochlorothiazide | metoprolol | venlafaxine
  | benzotriazole | candesartan | irbesartan | methylbenzotriazoles
  | designated
  deriving DecidableEq, Repr

/-- Annex I, Table 3, Note 1: category 1 (very easily treated) or category 2 (easily
    disposed of); 0 for a designated substance. -/
def Indicator.category : Indicator → Nat
  | .amisulpride | .carbamazepine | .citalopram | .clarithromycin | .diclofenac
  | .hydrochlorothiazide | .metoprolol | .venlafaxine => 1
  | .benzotriazole | .candesartan | .irbesartan | .methylbenzotriazoles => 2
  | .designated => 0

/-- Annex I, Table 3: the removal of one substance, from inlet to outlet, in basis points. -/
structure Removal where
  indicator : Indicator
  removalBp : Nat
  deriving DecidableEq, Repr

/-- Annex I, Table 3: removal in basis points from the inlet and outlet loads. -/
def removalBp (inlet outlet : Nat) : Nat :=
  if inlet = 0 then 0 else (inlet - outlet) * 10000 / inlet

/-- Annex I, Table 3, Note 2, and Part C, point 4(d): at least six substances; twice as many of
    category 1 as of category 2 unless substances are designated (allowed only when fewer than
    six can be measured); average removal of at least 80 %. -/
def table3Conforms (fewerThanSixMeasurable : Bool) (rs : List Removal) : Bool :=
  let c1 := (rs.filter (fun r => r.indicator.category == 1)).length
  let c2 := (rs.filter (fun r => r.indicator.category == 2)).length
  let cd := (rs.filter (fun r => r.indicator.category == 0)).length
  decide (6 ≤ rs.length) &&
    (if cd = 0 then c1 == 2 * c2 else fewerThanSixMeasurable) &&
    decide (8000 * rs.length ≤ (rs.map (·.removalBp)).sum)

/-- Annex I, Table 3: fewer than six substances never conform. -/
theorem table3_needs_six (f : Bool) (rs : List Removal) (h : rs.length < 6) :
    table3Conforms f rs = false := by
  simp [table3Conforms, Nat.not_le.mpr h]

/-! ## Sampling (Annex I, Part C, point 3) -/

/-- Annex I, Part C, point 3: minimum annual samples: 12 (1 000 to 9 999 p.e.), 24 (10 000 to
    49 999), 52 (50 000 to 149 999), 104 (150 000 and above). -/
def minAnnualSamples (pe : Nat) : Nat :=
  if 150000 ≤ pe then 104
  else if 50000 ≤ pe then 52
  else if 10000 ≤ pe then 24
  else if 1000 ≤ pe then 12
  else 0

/-- Annex I, Part C, point 3: for micropollutants, 12 (10 000 to 49 999 p.e.) and 24 (50 000
    p.e. and above). -/
def minAnnualMicropollutantSamples (pe : Nat) : Nat :=
  if 50000 ≤ pe then 24
  else if 10000 ≤ pe then 12
  else 0

/-- Annex I, Part C, point 3: a larger plant never takes fewer samples. -/
theorem minAnnualSamples_mono {a b : Nat} (h : a ≤ b) :
    minAnnualSamples a ≤ minAnnualSamples b ∧
      minAnnualMicropollutantSamples a ≤ minAnnualMicropollutantSamples b := by
  unfold minAnnualSamples minAnnualMicropollutantSamples
  constructor <;> (repeat' split) <;> omega

/-! ## Extended producer responsibility (Art. 9, Annex III) -/

/-- Annex III: medicinal products for human use (Directive 2001/83/EC) and cosmetic products
    (Regulation (EC) No 1223/2009); any other product is outside. -/
inductive Product where
  | medicinalHuman | cosmetic | other
  deriving DecidableEq, Repr

/-- Annex III: the products covered. -/
def Product.inAnnexIII : Product → Bool
  | .medicinalHuman | .cosmetic => true
  | .other => false

/-- Art. 9(1): extended producer responsibility in place by 31 December 2028. -/
def eprDeadline : Date := dec31 2028

/-- Art. 9(1) and (2): a producer placing an Annex III product on the market. -/
structure Producer where
  product : Product
  /-- Art. 9(2)(a): quantity of the substances placed on the Union market, kg a year. -/
  kgPerYear : Nat
  /-- Art. 9(2)(b): rapidly biodegradable or no micropollutants at end of life. -/
  biodegradableOrHarmless : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): exemption below 1 tonne a year or for biodegradable or harmless substances. -/
def Producer.exempt (p : Producer) : Bool :=
  decide (p.kgPerYear < 1000) || p.biodegradableOrHarmless

/-- Art. 9(1) and (2): the producer bears extended producer responsibility. -/
def Producer.responsible (p : Producer) : Bool := p.product.inAnnexIII && !p.exempt

/-- Art. 9(1)(a) to (c): the minimum amount producers cover, in cents: 80 % of the Art. 8 costs
    (investment, operation and Art. 21(1)(a) monitoring), rounded up, plus the costs of data and
    of exercising the responsibility. -/
def minProducerCoverCents (art8CostCents dataCostCents otherCostCents : Nat) : Nat :=
  (8000 * art8CostCents + 9999) / 10000 + dataCostCents + otherCostCents

/-- Art. 9(1)(a): producers cover at least 80 % of the Art. 8 costs. -/
theorem minProducerCover_ge (a d o : Nat) : 8000 * a ≤ 10000 * (minProducerCoverCents a d o) := by
  unfold minProducerCoverCents
  omega

/-- Art. 9(1)(a): the floor never exceeds the full costs. -/
theorem minProducerCover_le (a d o : Nat) : minProducerCoverCents a d o ≤ a + d + o := by
  unfold minProducerCoverCents
  omega

/-- Art. 9(3)(b) and (c): a producer's contribution, pro rata to its weight (quantity times a
    hazard factor) among the total weight (assumption). -/
def contributionCents (totalCents weight totalWeight : Nat) : Nat :=
  totalCents * weight / totalWeight

/-- Art. 9(3)(c): no producer pays more than the total costs. -/
theorem contribution_le_total (t w W : Nat) (h : w ≤ W) : contributionCents t w W ≤ t := by
  unfold contributionCents
  rcases Nat.eq_zero_or_pos W with hW | hW
  · subst hW; simp
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm W t]; exact Nat.mul_le_mul_left t h)

/-! ## Energy (Art. 11) -/

/-- Art. 11(1): first energy audit by 31 December 2028 (100 000 p.e. and above) or
    31 December 2032 (10 000 to 99 999 p.e.); none below. -/
def firstAuditDeadline (pe : Nat) : Option Date :=
  if 100000 ≤ pe then some (dec31 2028)
  else if 10000 ≤ pe then some (dec31 2032)
  else none

/-- Art. 11(1): audits every four years; `k` = 0 is the first audit. -/
def auditDeadline (pe k : Nat) : Option Date :=
  (firstAuditDeadline pe).map (fun d => dec31 (d.year + 4 * k))

/-- Art. 11(1): a larger plant never has a later first audit. -/
theorem firstAuditDeadline_mono {a b : Nat} (h : a ≤ b) :
    atLeastAsEarly (firstAuditDeadline b) (firstAuditDeadline a) = true := by
  unfold firstAuditDeadline
  by_cases h1 : 100000 ≤ b <;> by_cases h2 : 10000 ≤ b <;> by_cases h3 : 100000 ≤ a <;>
    by_cases h4 : 10000 ≤ a <;> simp [h1, h2, h3, h4] <;> first | decide | omega

/-- Art. 11(2): 20 % by 31 December 2030, 40 % by 2035, 70 % by 2040, 100 % by 2045 of the
    total annual energy used by plants of 10 000 p.e. and above. -/
def energySchedule : List Milestone :=
  [⟨dec31 2030, 2000⟩, ⟨dec31 2035, 4000⟩, ⟨dec31 2040, 7000⟩, ⟨dec31 2045, 10000⟩]

/-- Art. 11(2): the national energy neutrality objective on date `d`, in basis points. -/
def energyTargetBp (d : Date) : Nat := requiredShareBp energySchedule d

/-- Art. 11(2): the objective never decreases over time. -/
theorem energyTarget_mono {d e : Date} (h : d.toDays ≤ e.toDays) :
    energyTargetBp d ≤ energyTargetBp e := requiredShareBp_mono _ h

/-- Art. 11(2): the four objectives. -/
theorem energyTarget_values :
    energyTargetBp (dec31 2030) = 2000 ∧ energyTargetBp (dec31 2035) = 4000 ∧
      energyTargetBp (dec31 2040) = 7000 ∧ energyTargetBp (dec31 2045) = 10000 ∧
      energyTargetBp ⟨2030, 12, 30⟩ = 0 := by decide

/-- Art. 11(3) and (4): the derogations used: purchased non-fossil energy for the 2045
    objective (up to 35 %) and, if 11(4) is granted, for the 2040 objective (up to 5 percentage
    points). -/
structure EnergyDerogation where
  art11_3 : Bool := false
  art11_4 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(3) and (4): the cap, in basis points of the energy used, on purchased non-fossil
    energy counted on date `d`. -/
def purchaseCapBp (der : EnergyDerogation) (d : Date) : Nat :=
  if (dec31 2045).toDays ≤ d.toDays then (if der.art11_3 then 3500 else 0)
  else if (dec31 2040).toDays ≤ d.toDays then (if der.art11_4 then 500 else 0)
  else 0

/-- Art. 11(2) to (4): the national objective is met on date `d`: renewable energy generated
    (purchased renewable energy excluded), plus purchased non-fossil energy within the cap,
    reaches the objective share of the energy used (all in MWh). -/
def energyObjectiveMet (d : Date) (der : EnergyDerogation)
    (generatedMWh usedMWh purchasedNonFossilMWh : Nat) : Bool :=
  let cap := purchaseCapBp der d * usedMWh
  let credited := min (purchasedNonFossilMWh * 10000) cap
  decide (energyTargetBp d * usedMWh ≤ generatedMWh * 10000 + credited)

/-- Art. 11(2)(d): without derogation, the 2045 objective requires generating at least the
    energy used. -/
theorem energy_2045_without_derogation (g u p : Nat)
    (h : energyObjectiveMet (dec31 2045) {} g u p = true) : u ≤ g := by
  have ht : energyTargetBp (dec31 2045) = 10000 := by decide
  have hc : purchaseCapBp {} (dec31 2045) = 0 := by decide
  simp only [energyObjectiveMet, ht, hc, Nat.zero_mul, decide_eq_true_eq] at h
  omega

/-- Art. 11(3): with the derogation, 65 % own renewable generation and 35 % purchased
    non-fossil energy meet the 2045 objective. -/
theorem energy_2045_with_derogation :
    energyObjectiveMet (dec31 2045) { art11_3 := true } 65 100 35 = true := by decide

/-! ## Biodegradable non-domestic wastewater (Art. 16, Annex IV) -/

/-- Annex IV: the industrial sectors. -/
inductive Sector where
  | milk | fruitVegetables | softDrinks | potato | meat | breweries | alcohol | animalFeed
  | gelatineGlue | maltHouses | fish
  deriving DecidableEq, Repr

/-- Art. 16(2): national requirements apply to direct discharges from plants of 4 000 p.e. and
    above in an Annex IV sector not carrying out an activity of Annex I to Directive
    2010/75/EU. -/
def art16Applies (sector : Option Sector) (pe : Nat) (iedActivity directDischarge : Bool) :
    Bool :=
  sector.isSome && decide (4000 ≤ pe) && !iedActivity && directDischarge

/-! ## Non-vacuity -/

/-- Arts. 3, 5, 6, 7, 8 and 11: a plant of 200 000 p.e. in a sensitive risk area: collecting
    system and secondary treatment by transposition, integrated plan and first audit by 2033 and
    2028, tertiary treatment by 2039, quaternary treatment by 2045. -/
theorem large_city_witness :
    collectingDeadline .general .none 200000 = some transpositionDeadline ∧
      secondaryDeadline .general .none {} 200000 = some transpositionDeadline ∧
      iuwmpDeadline 200000 false = some (dec31 2033) ∧
      tertiaryDeadline 200000 true false = some (dec31 2039) ∧
      quaternaryDeadline 200000 true = some (dec31 2045) ∧
      firstAuditDeadline 200000 = some (dec31 2028) := by decide

end EuLaw.Environment.UrbanWastewaterRecast
