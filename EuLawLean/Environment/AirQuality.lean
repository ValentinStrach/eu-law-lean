import EuLawLean.Time.Reg1182_71

/-!
# Directive 2008/50/EC on ambient air quality and cleaner air for Europe

Source: consolidated version 02008L0050-20150918 (CELLAR,
<http://publications.europa.eu/resource/celex/02008L0050-20150918>), ELI
<http://data.europa.eu/eli/dir/2008/50/oj>, OJ L 152, 11.6.2008, p. 1. The only amending act
recorded by CELLAR is Commission Directive (EU) 2015/1480 of 28 August 2015, included in that
consolidation; its markers are in Annexes I, III, VI and IX (Section A, ozone sampling points, not
modelled), and it changes none of the figures modelled here.

Repeal: Directive (EU) 2024/2881 (OJ L, 2024/2881, 20.11.2024), Art. 31(1), read on CELLAR in
this run, repeals Directives 2004/107/EC and 2008/50/EC "with effect from 12 December 2026".
This module therefore models the law applicable until 11 December 2026 (`inForce`). The successor
Directive is not modelled here.

Concentrations are natural numbers in ng/m3 (so 0,5 µg/m3 of lead is 500 and 10 mg/m3 of carbon
monoxide is 10 000 000); AOT40 values are in (ng/m3)·h.

Checked figures and rules:
* Art. 3: the six tasks of the competent authorities.
* Art. 5 and Annex II Section A: the upper and lower assessment thresholds (SO2 75/50 µg/m3 daily
  with 3 exceedances, vegetation 12/8; NO2 140/100 hourly with 18 exceedances, 32/26 annual; NOx
  24/19,5; PM10 35/25 daily with 35 exceedances, 28/20 annual; PM2,5 17/12; lead 0,35/0,25;
  benzene 3,5/2; CO 7/5 mg/m3). Annex II Section B: a threshold is exceeded if exceeded in at
  least three separate years out of the previous five. Art. 5(2): review at least every five
  years, earlier on significant changes.
* Art. 6(2) to (4): fixed measurements above the upper threshold, a combination below it,
  modelling or objective estimation alone below the lower threshold; Art. 6(5)(a) and (b): one
  rural background PM2,5 point every 100 000 km2, at least one station.
* Art. 7(2) and (3), Annex V Section A: the minimum number of sampling points for diffuse sources
  by population band and regime, reducible by up to 50 %; Annex V Section B: one PM2,5 point per
  million inhabitants of agglomerations and urban areas above 100 000; Annex V Section C and
  Art. 14(2): one vegetation station every 20 000 km2 (above the upper threshold) or 40 000 km2
  (between the thresholds), reducible by up to 50 %.
* Art. 9(1): fixed ozone measurements if the long-term objectives were exceeded in any of the
  previous five years. Art. 10(3)(c): at least one ozone point per two million inhabitants or per
  50 000 km2, whichever is greater, and at least one.
* Art. 13(1) and Annex XI Section B: SO2 350 µg/m3 hourly (24 exceedances) and 125 daily (3);
  NO2 200 hourly (18) and 40 annual, from 1 January 2010; benzene 5 annual, from 1 January 2010;
  CO 10 mg/m3 maximum daily eight-hour mean; lead 0,5 annual (1,0 until 1 January 2010 within
  1 000 m of specific industrial sources, footnote 3); PM10 50 daily (35) and 40 annual; the
  others in force since 1 January 2005. Margins of tolerance: the maxima of Annex XI (SO2
  150 µg/m3, NO2 50 %, benzene 100 %, CO 60 %, lead 100 %, PM10 50 % and 20 %) and the decreasing
  schedules for NO2 (5 points a year from 2001), benzene (1 µg/m3 a year from 2006) and PM2,5
  (Annex XIV Section E: 20 % in 2008, falling in seven equal steps to 0 % on 1 January 2015).
* Art. 13(2) and Annex XII Section A: alert thresholds SO2 500 and NO2 400 µg/m3 measured over
  three consecutive hours. Annex XII Section B: ozone information threshold 180 and alert
  threshold 240 µg/m3 (one hour; three consecutive hours for Art. 24).
* Art. 14 and Annex XIII: critical levels SO2 20 µg/m3 (calendar year and winter) and NOx 30.
* Art. 15 and Annex XIV Sections A to C: the average exposure indicator (three-year running
  mean), the national exposure reduction target for 2020 by AEI band (0 %, 10 %, 15 %, 20 %, or
  all appropriate measures to achieve 18 µg/m3), the zero target when the AEI reaches 8,5 and stays
  there, the exposure concentration obligation of 20 µg/m3 for 2015.
* Art. 16 and Annex XIV Sections D and E: PM2,5 target value 25 µg/m3 from 1 January 2010, limit
  value 25 µg/m3 from 1 January 2015 (stage 1); stage 2 (20 µg/m3, 1 January 2020) is an
  indicative limit value to be reviewed (footnote 1, Art. 32(2)).
* Art. 17 and 18, Annex VII: ozone target values (120 µg/m3 maximum daily eight-hour mean on no
  more than 25 days per calendar year averaged over three years, one valid year minimum;
  AOT40 18 000 µg/m3·h averaged over five years, three valid years minimum; assessed from 2010)
  and long-term objectives (120 µg/m3; AOT40 6 000 µg/m3·h); AOT40 definition (hourly excess over
  80 µg/m3) and the estimate for missing data.
* Art. 19: public information when an information or alert threshold is exceeded.
* Art. 20(2): exceedances attributable to natural sources and notified are not exceedances.
  Art. 21(4): in winter-sanding zones a PM10 plan is needed only for the other sources.
* Art. 22: postponement of the NO2 and benzene deadlines by at most five years (so to
  1 January 2015 at the latest) and the PM10 exemption until 11 June 2011, their conditions, the
  maximum margin of tolerance during them (22(3)) and the deemed satisfaction when the Commission
  raises no objection within nine months of receipt of the notification (22(4)).
* Art. 23(1): an air quality plan where a limit or target value plus any relevant margin of
  tolerance is exceeded, communicated no later than two years after the end of the year of the
  first exceedance; for expired deadlines the exceedance period must be as short as possible.
* Art. 24(1): short-term action plans are required where there is a risk of exceeding an alert
  threshold, optional for limit and target values, and for the ozone alert threshold only where
  there is a significant potential to reduce the risk.
* Art. 25(4): information to neighbouring Member States when thresholds are exceeded near a border.
* Art. 27(2): reporting no later than nine months after the end of each year.
* Art. 31(1): Directives 96/62/EC, 1999/30/EC, 2000/69/EC and 2002/3/EC repealed from
  11 June 2010. Art. 33(1) and (2): transposition before 11 June 2010; PM2,5 urban background
  stations by 1 January 2009. Art. 34: entry into force on the day of publication, 11 June 2008.

Case law (operative parts read on CELLAR in this run):
* C-336/16 Commission v Poland, paragraphs 109 to 115 and operative part, third indent:
  the temporary PM10 daily tolerance applied up to and including 10 June 2011. See also
  [COM(2008) 403, paragraphs 19-20](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52008DC0403)
  for the transition-year daily count and annual mean.
* C-404/13 ClientEarth (19 November 2014), points 1 and 2: a Member State must apply for
  postponement under Art. 22(1) when it is objectively apparent that conformity with the NO2
  limit values cannot be achieved by the deadline, without exception; a plan complying with the
  second subparagraph of Art. 23(1) does not in itself show compliance with Art. 13
  (`failsArt22_1`, `art13Breach_plan_irrelevant`).
* C-723/17 Craeynest (26 June 2019), point 2: for a limit value with an averaging period of one
  calendar year, a level above the value at a single sampling point is an exceedance
  (`zoneExceeds_of_mem`).
* C-488/15 Commission v Bulgaria (5 April 2017), point 1: systematic and continuous PM10
  exceedances breach Art. 13(1) with Annex XI; the continued exceedances breach the obligation of
  the second subparagraph of Art. 23(1) to keep the exceedance period as short as possible, for
  the period from 11 June 2010 (grounds, paragraphs 91 and 92: that obligation could be breached
  only from the transposition deadline; paragraph 112: the two-year communication deadline gives
  no additional period) (`shortestPeriodDutyFrom`).

Not modelled: the data quality objectives and siting criteria (Annexes I, III, IV, VIII), the
reference methods (Art. 8, 11, Annex VI), ozone precursors (Art. 10(6), Annex X), the content of
plans (Annex XV), public information content (Art. 26, Annex XVI), the committee and implementing
measures (Arts. 28, 29), penalties (Art. 30), review (Art. 32), Annex IX Section A, the
transboundary cooperation of Art. 25(1) to (3) and (5), the Commission guidelines (Arts. 20(3),
21(5), 24(4)). Pending proposals were not checked against their text; none is modelled.

Assumptions:
* "Exceed" is strict: a level equal to a limit value or threshold does not exceed it.
* Annex XIII sets no date for the critical levels; they are taken to apply from entry into force.
* The lead limit value of 1,0 µg/m3 near specific industrial sources (Annex XI footnote 3) is
  given by `leadLimitAt`; `ZoneYear.art13Breach` uses the general 0,5 µg/m3.
* A margin of tolerance is a fraction of the limit value; the SO2 hourly margin is taken as the
  absolute 150 µg/m3 that Annex XI states (rounded there to 43 %). Margins change on 1 January,
  so they are a function of the calendar year; for the pollutants whose limit values were already
  in force since 1 January 2005 no margin is "relevant" under Art. 23(1).
* An annual limit value applies to a calendar year when its deadline (or postponed deadline) is
  no later than 1 January of that year. An effective PM10 annual exemption to 11 June 2011 uses
  the maximum margin for the whole 2011 annual mean (COM(2008) 403, paragraph 20). For the daily
  objective the threshold changes on the actual deadline. The 35-day allowance runs once per
  station for the entire calendar year. Data quality and completeness are inputs as above.
* C-723/17 rules on calendar-year averaging periods; the module applies the same "any sampling
  point" test to the shorter averaging periods.
* Annex II Section B: a list of yearly findings, most recent first, of which the first five
  count; with fewer than five years the findings may come from the combination of campaigns and
  modelling that Section B allows. The regime of a pollutant is the strictest over its objectives.
* Below the lower assessment threshold Annex V Section A requires no fixed sampling point.
* Counts of sampling points "per" an area or population are rounded up.
* Art. 20 and Art. 21: contributions are subtracted reading by reading.
* In a mixed PM10 year, the ordinary test attributes a breach to the ordinary period where
  the station exceeds the single allowance and at least one countable day falls on or after
  expiry. COM(2008) 403, paragraph 20, specifies the shared count. It does not allocate
  legal bases between periods. The combined assessment needs no attribution assumption.
* The Commission's nine-month period under Art. 22(4) runs from receipt and is counted under
  Regulation 1182/71; an objection on the last day is in time. The postponement takes effect once
  the conditions are deemed satisfied; the five-year maximum and the 11 June 2011 end are limits
  of the power, not conditions that can be deemed satisfied.
* Ozone target values (footnote 3 of Annex VII): the average is taken over the valid years
  available, up to three (health) or five (vegetation).
* Where the AEI is 22 µg/m3 or more, the 2020 target is taken as met if the AEI is 18 µg/m3 or less.
-/

namespace EuLaw.Environment.AirQuality

open EuLaw.Time

/-! ## Dates (Arts. 31, 33, 34; Art. 31 of Directive 2024/2881) -/

/-- Art. 34: entry into force on the day of publication, OJ L 152, 11.6.2008. -/
def entryIntoForce : Date := ⟨2008, 6, 11⟩

/-- Art. 33(1): transposition "before 11 June 2010"; national measures apply from this date
    (C-488/15, paragraph 92). Art. 31(1): the old Directives are repealed from the same date. -/
def obligationsApplyFrom : Date := ⟨2010, 6, 11⟩

/-- Art. 33(2): urban background PM2,5 stations established at the latest by 1 January 2009. -/
def pm25StationsBy : Date := ⟨2009, 1, 1⟩

/-- Art. 31(1) of Directive (EU) 2024/2881: this Directive is repealed with effect from
    12 December 2026. -/
def repealedFrom : Date := ⟨2026, 12, 12⟩

/-- Arts. 34 and 31(1) of Directive 2024/2881: the Directive is in force on `d`. -/
def inForce (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d < repealedFrom)

/-- Annex XI Section B footnote 1: date from which the earlier limit values were in force. -/
def jan2005 : Date := ⟨2005, 1, 1⟩

/-- Annex XI Section B: attainment date for NO2 and benzene; Annex VII and Annex XIV Section D:
    the ozone and PM2,5 target values. -/
def jan2010 : Date := ⟨2010, 1, 1⟩

/-- Annex XIV Section E: attainment date of the PM2,5 limit value (stage 1); also the latest
    postponed NO2 and benzene deadline under Art. 22(1). -/
def jan2015 : Date := ⟨2015, 1, 1⟩

/-- Art. 22(2): end of the PM10 exemption. -/
def pm10ExemptionEnd : Date := ⟨2011, 6, 11⟩

/-- Helper for Arts. 22 and 23: the later of two dates. -/
def laterOf (a b : Date) : Date := if a ≤ b then b else a

/-! ## Pollutants and objectives (Art. 2, Annexes XI, XIII, XIV) -/

/-- Art. 5(1) and Section 2 of Chapter II: the pollutants regulated by this Directive. -/
inductive Pollutant where
  | so2 | no2 | nox | pm10 | pm25 | lead | benzene | co | ozone
  deriving DecidableEq, Repr

/-- Annexes II, XI, XIII and XIV: the objectives assessed for the pollutants of Art. 5, each
    with its averaging period. -/
inductive Objective where
  /-- SO2, one hour (Annex XI). -/
  | so2Hour
  /-- SO2, one day (Annex XI). -/
  | so2Day
  /-- NO2, one hour (Annex XI). -/
  | no2Hour
  /-- NO2, calendar year (Annex XI). -/
  | no2Year
  /-- Benzene, calendar year (Annex XI). -/
  | benzeneYear
  /-- CO, maximum daily eight-hour mean (Annex XI). -/
  | coEightHour
  /-- Lead, calendar year (Annex XI). -/
  | leadYear
  /-- PM10, one day (Annex XI). -/
  | pm10Day
  /-- PM10, calendar year (Annex XI). -/
  | pm10Year
  /-- PM2,5, calendar year (Annex XIV Section E). -/
  | pm25Year
  /-- SO2 critical level for vegetation, calendar year and winter (Annex XIII). -/
  | so2Vegetation
  /-- NOx critical level for vegetation, calendar year (Annex XIII). -/
  | noxVegetation
  deriving DecidableEq, Repr

/-- Art. 5(1): the pollutant an objective concerns. -/
def Objective.pollutant : Objective → Pollutant
  | .so2Hour => .so2
  | .so2Day => .so2
  | .no2Hour => .no2
  | .no2Year => .no2
  | .benzeneYear => .benzene
  | .coEightHour => .co
  | .leadYear => .lead
  | .pm10Day => .pm10
  | .pm10Year => .pm10
  | .pm25Year => .pm25
  | .so2Vegetation => .so2
  | .noxVegetation => .nox

/-- Art. 2(5) and (6): limit values (Annexes XI and XIV) as opposed to critical levels
    (Annex XIII). -/
def Objective.isLimitValue : Objective → Bool
  | .so2Vegetation => false
  | .noxVegetation => false
  | _ => true

/-- All objectives, for Art. 5(1). -/
def allObjectives : List Objective :=
  [.so2Hour, .so2Day, .no2Hour, .no2Year, .benzeneYear, .coEightHour, .leadYear, .pm10Day,
   .pm10Year, .pm25Year, .so2Vegetation, .noxVegetation]

/-- Annexes II, XI, XIII: a level in ng/m3 not to be exceeded more than `allowed` times in a
    calendar year (zero for annual values). -/
structure Standard where
  /-- The level, ng/m3. -/
  value : Nat
  /-- Permitted exceedances per calendar year. -/
  allowed : Nat
  deriving DecidableEq, Repr

/-- Art. 2(7): a margin of tolerance as the fraction `num / den` of the limit value. -/
structure Margin where
  /-- Numerator. -/
  num : Nat
  /-- Denominator (positive). -/
  den : Nat
  deriving DecidableEq, Repr

/-- Art. 2(7): no margin of tolerance. -/
def Margin.zero : Margin := ⟨0, 1⟩

/-- Helper for Art. 13: number of values satisfying `p`. -/
def countIf (p : Nat → Bool) : List Nat → Nat
  | [] => 0
  | v :: vs => (if p v then 1 else 0) + countIf p vs

/-- Helper for Annexes V and XIV: sum of a list. -/
def sumList : List Nat → Nat
  | [] => 0
  | v :: vs => v + sumList vs

/-- Helper for Arts. 6(5), 10(3)(c), Annex V: division rounded up. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Arts. 13(1), 22(3) and Annex XI: compare one concentration with the limit plus the
    applicable margin without rounding. -/
def Standard.aboveWith (s : Standard) (m : Margin) (v : Nat) : Bool :=
  decide (s.value * (m.den + m.num) < v * m.den)

/-- Arts. 13(1) and 23(1): the values of a year (hourly, daily, daily eight-hour maxima, or the
    annual mean, according to the averaging period) exceed the standard plus the margin `m` more
    often than allowed. -/
def Standard.exceededWith (s : Standard) (m : Margin) (vals : List Nat) : Bool :=
  decide (s.allowed < countIf (s.aboveWith m) vals)

/-- Art. 13(1): the standard is exceeded, without margin. -/
def Standard.exceededBy (s : Standard) (vals : List Nat) : Bool := s.exceededWith Margin.zero vals

/-- Annex XI Section B, Annex XIV Section E (stage 1) and Annex XIII: the limit value or critical
    level of each objective. -/
def standard : Objective → Standard
  | .so2Hour => ⟨350000, 24⟩
  | .so2Day => ⟨125000, 3⟩
  | .no2Hour => ⟨200000, 18⟩
  | .no2Year => ⟨40000, 0⟩
  | .benzeneYear => ⟨5000, 0⟩
  | .coEightHour => ⟨10000000, 0⟩
  | .leadYear => ⟨500, 0⟩
  | .pm10Day => ⟨50000, 35⟩
  | .pm10Year => ⟨40000, 0⟩
  | .pm25Year => ⟨25000, 0⟩
  | .so2Vegetation => ⟨20000, 0⟩
  | .noxVegetation => ⟨30000, 0⟩

/-- Annex XI Section B ("date by which limit value is to be met"), Annex XIV Section E. Annex XIII
    sets no date: the critical levels are taken to apply from entry into force (assumption). -/
def attainmentDate : Objective → Date
  | .so2Hour => jan2005
  | .so2Day => jan2005
  | .no2Hour => jan2010
  | .no2Year => jan2010
  | .benzeneYear => jan2010
  | .coEightHour => jan2005
  | .leadYear => jan2005
  | .pm10Day => jan2005
  | .pm10Year => jan2005
  | .pm25Year => jan2015
  | .so2Vegetation => entryIntoForce
  | .noxVegetation => entryIntoForce

/-- Annex XI Section B footnote 3: near specific industrial sources on sites contaminated by
    decades of industrial activity, within 1 000 m, the lead limit value is 1,0 µg/m3 until
    1 January 2010. -/
def leadLimitAt (contaminatedIndustrialSite : Bool) (distanceM : Nat) (d : Date) : Nat :=
  if contaminatedIndustrialSite && decide (distanceM ≤ 1000) && decide (d < jan2010) then 1000
  else 500

/-- Annex XI Section B: the maximum margin of tolerance (used by Art. 22(3)). -/
def maxMargin : Objective → Margin
  | .so2Hour => ⟨150, 350⟩
  | .so2Day => Margin.zero
  | .no2Hour => ⟨50, 100⟩
  | .no2Year => ⟨50, 100⟩
  | .benzeneYear => ⟨100, 100⟩
  | .coEightHour => ⟨60, 100⟩
  | .leadYear => ⟨100, 100⟩
  | .pm10Day => ⟨50, 100⟩
  | .pm10Year => ⟨20, 100⟩
  | .pm25Year => ⟨20, 100⟩
  | .so2Vegetation => Margin.zero
  | .noxVegetation => Margin.zero

/-- Annex XI Section B and Annex XIV Section E: the margin of tolerance in calendar year `y`
    (relevant margin for Art. 23(1)). NO2: 50 % until 2000, minus 5 points each 1 January from
    2001, 0 % from 2010. Benzene: 5 µg/m3 (100 %) until 2005, minus 1 µg/m3 each year from 2006,
    0 from 2010. PM2,5: 20 % in 2008, then seven equal annual steps (1/35 of the limit value each)
    to 0 % on 1 January 2015. -/
def marginAt : Objective → Nat → Margin
  | .no2Hour, y => if y ≤ 2000 then ⟨50, 100⟩ else if y ≤ 2009 then ⟨50 - 5 * (y - 2000), 100⟩
      else Margin.zero
  | .no2Year, y => if y ≤ 2000 then ⟨50, 100⟩ else if y ≤ 2009 then ⟨50 - 5 * (y - 2000), 100⟩
      else Margin.zero
  | .benzeneYear, y => if y ≤ 2005 then ⟨5, 5⟩ else if y ≤ 2009 then ⟨5 - (y - 2005), 5⟩
      else Margin.zero
  | .pm25Year, y => if y ≤ 2008 then ⟨20, 100⟩ else if y ≤ 2014 then ⟨2015 - y, 35⟩
      else Margin.zero
  | .so2Hour, _ => Margin.zero
  | .so2Day, _ => Margin.zero
  | .coEightHour, _ => Margin.zero
  | .leadYear, _ => Margin.zero
  | .pm10Day, _ => Margin.zero
  | .pm10Year, _ => Margin.zero
  | .so2Vegetation, _ => Margin.zero
  | .noxVegetation, _ => Margin.zero

/-! ## Assessment (Arts. 5 to 7, 14(2), Annexes II and V) -/

/-- Annex II Section A: the upper assessment threshold of each objective (none for SO2 hourly:
    the SO2 health thresholds refer to the 24-hour limit value). -/
def uat : Objective → Option Standard
  | .so2Hour => none
  | .so2Day => some ⟨75000, 3⟩
  | .no2Hour => some ⟨140000, 18⟩
  | .no2Year => some ⟨32000, 0⟩
  | .benzeneYear => some ⟨3500, 0⟩
  | .coEightHour => some ⟨7000000, 0⟩
  | .leadYear => some ⟨350, 0⟩
  | .pm10Day => some ⟨35000, 35⟩
  | .pm10Year => some ⟨28000, 0⟩
  | .pm25Year => some ⟨17000, 0⟩
  | .so2Vegetation => some ⟨12000, 0⟩
  | .noxVegetation => some ⟨24000, 0⟩

/-- Annex II Section A: the lower assessment threshold of each objective. -/
def lat : Objective → Option Standard
  | .so2Hour => none
  | .so2Day => some ⟨50000, 3⟩
  | .no2Hour => some ⟨100000, 18⟩
  | .no2Year => some ⟨26000, 0⟩
  | .benzeneYear => some ⟨2000, 0⟩
  | .coEightHour => some ⟨5000000, 0⟩
  | .leadYear => some ⟨250, 0⟩
  | .pm10Day => some ⟨25000, 35⟩
  | .pm10Year => some ⟨20000, 0⟩
  | .pm25Year => some ⟨12000, 0⟩
  | .so2Vegetation => some ⟨8000, 0⟩
  | .noxVegetation => some ⟨19500, 0⟩

/-- Annex II Section A: the thresholds are ordered (LAT ≤ UAT ≤ limit value or critical level,
    with the same number of permitted exceedances). -/
def thresholdsOrdered (o : Objective) : Bool :=
  match uat o, lat o with
  | some u, some l => decide (l.value ≤ u.value) && decide (u.value ≤ (standard o).value) &&
      decide (l.allowed = u.allowed) && decide (u.allowed = (standard o).allowed)
  | none, none => true
  | _, _ => false

/-- Annex II Section A is internally consistent for every objective. -/
theorem thresholdsOrdered_all (o : Objective) : thresholdsOrdered o = true := by
  cases o <;> decide

/-- Annex II Section A: the PM2,5 upper threshold printed as 17 µg/m3 is below 70 % of the
    25 µg/m3 limit value (17,5): the printed figure is used. -/
theorem pm25_uat_below_seventy_percent :
    (uat .pm25Year).map Standard.value = some 17000 ∧ 17000 * 100 < 70 * (standard .pm25Year).value := by
  decide

/-- Art. 6(2) to (4): the assessment regime of a zone for a pollutant. -/
inductive Regime where
  /-- Above the upper assessment threshold: fixed measurements (Art. 6(2)). -/
  | aboveUpper
  /-- Between the thresholds: fixed measurements combined with modelling or indicative
      measurements (Art. 6(3)). -/
  | betweenThresholds
  /-- Below the lower assessment threshold: modelling or objective estimation suffice (Art. 6(4)). -/
  | belowLower
  deriving DecidableEq, Repr

/-- Annex II Section B: a threshold counts as exceeded if exceeded in at least three separate
    years out of the previous five (`years`, most recent first). -/
def thresholdExceeded (years : List Bool) : Bool :=
  decide (3 ≤ countIf (fun b => decide (b = 1)) ((years.take 5).map (fun b => if b then 1 else 0)))

/-- Art. 5(1) and Annex II Section B: classification of a zone for one objective from the yearly
    findings on the upper and lower thresholds. -/
def classify (uatYears latYears : List Bool) : Regime :=
  if thresholdExceeded uatYears then .aboveUpper
  else if thresholdExceeded latYears then .betweenThresholds
  else .belowLower

/-- Helper for Art. 6: strictness rank of a regime. -/
def Regime.rank : Regime → Nat
  | .aboveUpper => 2
  | .betweenThresholds => 1
  | .belowLower => 0

/-- Art. 6(1): the regime for a pollutant is the strictest over its objectives (assumption). -/
def strictest : List Regime → Regime
  | [] => .belowLower
  | r :: rs => let s := strictest rs; if s.rank ≤ r.rank then r else s

/-- Art. 6(2): fixed measurements are mandatory. -/
def fixedMeasurementsMandatory (r : Regime) : Bool := r == .aboveUpper

/-- Art. 6(4): modelling or objective-estimation techniques alone suffice. -/
def modellingAloneSuffices (r : Regime) : Bool := r == .belowLower

/-- Art. 5(2): the classification must be reviewed: five years have passed since the last
    review, or significant changes in relevant activities occurred. -/
def reviewDue (lastReview now : Date) (significantChange : Bool) : Bool :=
  significantChange || decide (lastReview.addMonths 60 ≤ now)

/-- Art. 6(5)(a) and (b): rural background PM2,5 points, one every 100 000 km2, at least one. -/
def ruralPm25Points (areaKm2 : Nat) : Nat := max 1 (ceilDiv areaKm2 100000)

/-- Annex V Section A.1: population band limits (inhabitants). -/
def popBands : List Nat :=
  [250000, 500000, 750000, 1000000, 1500000, 2000000, 2750000, 3750000, 4750000, 6000000]

/-- Annex V Section A.1: index (0 to 10) of the population band of a zone or agglomeration. -/
def popBand (pop : Nat) : Nat := countIf (fun t => decide (t ≤ pop)) popBands

/-- Annex V Section A.1: the column of the table for a regime and for particulate matter (sum of
    PM10 and PM2,5) or the other pollutants; below the lower threshold no fixed point is required
    (assumption). -/
def annexVATable : Regime → Bool → List Nat
  | .aboveUpper, false => [1, 2, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  | .aboveUpper, true => [2, 3, 3, 4, 6, 7, 8, 10, 11, 13, 15]
  | .betweenThresholds, false => [1, 1, 1, 1, 2, 2, 3, 3, 3, 4, 4]
  | .betweenThresholds, true => [1, 2, 2, 2, 3, 3, 4, 4, 6, 6, 7]
  | .belowLower, _ => []

/-- Art. 7(2) and Annex V Section A.1: minimum number of sampling points for diffuse sources
    where fixed measurement is the sole source of information. -/
def minPointsDiffuse (pop : Nat) (r : Regime) (pm : Bool) : Nat :=
  (annexVATable r pm).getD (popBand pop) 0

/-- Arts. 7(3) and 14(2): the number may be reduced by up to 50 % when supplemented by modelling
    or indicative measurement, so at least half (rounded up) remains. -/
def reducedMinimum (n : Nat) : Nat := n - n / 2

/-- Art. 15(4) and Annex V Section B: one PM2,5 point per million inhabitants of agglomerations
    and of other urban areas above 100 000 inhabitants (rounded up). -/
def pm25ExposurePoints (agglomerations urbanAreas : List Nat) : Nat :=
  ceilDiv (sumList agglomerations + sumList (urbanAreas.filter (fun p => decide (100000 < p))))
    1000000

/-- Art. 14(2) and Annex V Section C: vegetation stations, one every 20 000 km2 above the upper
    threshold, one every 40 000 km2 between the thresholds. -/
def vegetationPoints (areaKm2 : Nat) : Regime → Nat
  | .aboveUpper => ceilDiv areaKm2 20000
  | .betweenThresholds => ceilDiv areaKm2 40000
  | .belowLower => 0

/-- Art. 3: the tasks of the competent authorities and bodies. -/
inductive Task where
  | assessment | approvalOfMeasurementSystems | accuracy | analysisOfMethods
  | coordinationOfQAProgrammes | cooperation
  deriving DecidableEq, Repr

/-- Art. 3(a) to (f): the six tasks to be assigned. -/
def art3Tasks : List Task :=
  [.assessment, .approvalOfMeasurementSystems, .accuracy, .analysisOfMethods,
   .coordinationOfQAProgrammes, .cooperation]

/-! ## Compliance (Arts. 12, 13, 14, 20, 21) -/

/-- Art. 13(1) with C-723/17, point 2: a zone exceeds an objective if the values at any one
    sampling point exceed it (`points` holds one list of values per sampling point). -/
def zoneExceeds (o : Objective) (points : List (List Nat)) : Bool :=
  points.any (fun vals => (standard o).exceededBy vals)

/-- Art. 13(1): the limit value with deadline `deadline` applies to calendar year `y`
    (assumption: the deadline is no later than 1 January of that year). -/
def appliesToYear (deadline : Date) (y : Nat) : Bool := decide (deadline ≤ (⟨y, 1, 1⟩ : Date))

/-- Arts. 13 and 22: the deadline that applies, the postponed one if any. -/
def applicableDeadline (o : Objective) (postponedTo : Option Date) : Date :=
  match postponedTo with
  | some d => d
  | none => attainmentDate o

/-- Arts. 13(1) and 14(1): the data of one zone, one objective and one calendar year. -/
structure ZoneYear where
  /-- The objective. -/
  objective : Objective
  /-- The calendar year. -/
  year : Nat
  /-- Values per sampling point, after the Art. 20 subtraction. -/
  points : List (List Nat)
  /-- An effective Art. 22 postponement or exemption, with its new deadline. -/
  postponedTo : Option Date := none
  /-- Whether an Art. 23 air quality plan exists. -/
  planUnder23 : Bool := false
  /-- Arts. 13(1), 22(2)-(3): dates corresponding to `points` in the same station and reading
      order, needed for daily PM10 when an exemption ends within the assessment year. -/
  dailyDates : List (List Date) := []
  deriving Repr

/-- Arts. 13(1), 22(2)-(3), Annex XI: breach under the ordinary standard or under either
    the ordinary or temporary standard. Daily assessment uses one annual allowance. -/
inductive PM10Test where
  | ordinaryLimit
  | includingTemporaryMargin
  deriving DecidableEq

/-- Art. 22(2)-(3), Annex XI and COM(2008) 403 para. 20: for a station in the split year
    count each day once against the standard for that day. Both periods share 35 permitted
    days. The Court confirms the last day of the temporary margin in C-336/16, paras. 109-115.
    Missing, duplicate, invalid or wrongly assigned dates cannot establish compliance. -/
private def splitYearStation (test : PM10Test) (deadline : Date) (values : List Nat)
    (dates : List Date) : Option Bool := do
  if values.isEmpty || dates.length != values.length || !decide dates.Nodup ||
      !dates.all (fun d => d.year == deadline.year && decide d.Valid) then none else
    let s := standard .pm10Day
    let (before, fromDeadline) := (dates.zip values).partition (fun (d, _) => decide (d < deadline))
    let priorCount := before.countP (fun (_, v) => s.aboveWith (maxMargin .pm10Day) v)
    let ordinaryCount := fromDeadline.countP (fun (_, v) => s.aboveWith Margin.zero v)
    -- The ordinary period inherits the used allowance. An excess confined to the
    -- exemption period concerns only the combined assessment under Art. 22(3).
    return decide (s.allowed < priorCount + ordinaryCount) &&
      (test == .includingTemporaryMargin || decide (0 < ordinaryCount))

/-- Arts. 13(1), 22(2)-(3), Annex XI: the PM10 result for a daily or annual objective.
    `postponedTo` records an exemption actually applicable to that objective and zone.
    For daily means the ordinary test asks whether the shared allowance is exhausted and
    a countable day occurs under the ordinary standard; the combined test also catches
    excesses confined to the exemption period. In 2011 the annual mean uses 48 µg/m³ for the whole calendar year where the annual
    derogation applied. Daily means instead change from 75 to 50 at the deadline. No result
    for other pollutants, unusable station histories, or unresolved split-year dates.
    The caller supplies validated station-year data after any applicable reporting precision
    adjustment. Siting and data coverage remain external. -/
def ZoneYear.pm10Breach (z : ZoneYear) (test : PM10Test) : Option Bool :=
  if z.objective.pollutant != .pm10 then none else
  let deadline := applicableDeadline z.objective z.postponedTo
  if !appliesToYear (attainmentDate z.objective) z.year then some false
  else if z.objective == .pm10Day && z.year == deadline.year &&
      !appliesToYear deadline z.year then
    let findings := z.points.zipIdx.map fun (vs, i) =>
      splitYearStation test deadline vs (z.dailyDates[i]?.getD [])
    if findings.contains (some true) then some true
    else if !findings.isEmpty && z.dailyDates.length == z.points.length &&
        findings.all (· == some false) then some false
    else none
  else
    let ordinary := appliesToYear deadline z.year
    let margin := if ordinary then Margin.zero else maxMargin z.objective
    if !ordinary && test == .ordinaryLimit then some false
    else if z.points.any (fun vs => (z.objective != .pm10Year || vs.length == 1) &&
        (standard z.objective).exceededWith margin vs) then some true
    else if z.points.isEmpty || z.points.any (fun vs =>
        vs.isEmpty || (z.objective == .pm10Year && vs.length != 1)) then none
    else some false

/-- Arts. 13(1) and 22(2)-(3): the same one-station history with no dating evidence
    cannot be treated as compliance in the 2011 daily transition. -/
theorem undatedTransition (v : Nat) (vs : List Nat) (test : PM10Test) :
    ({ objective := .pm10Day, year := 2011, points := [v :: vs],
       postponedTo := some pm10ExemptionEnd } : ZoneYear).pm10Breach test = none := by
  have h₁ : appliesToYear (attainmentDate .pm10Day) 2011 = true := by decide
  have h₂ : appliesToYear pm10ExemptionEnd 2011 = false := by decide
  simp [ZoneYear.pm10Breach, applicableDeadline, h₁, h₂, Objective.pollutant,
    splitYearStation, List.zipIdx, show pm10ExemptionEnd.year = 2011 from rfl]

/-- Art. 13(1) (Art. 14(1) for critical levels): ordinary-limit breach in the zone and
    year. A PM10 daily series without dates in a mixed year cannot establish a negative.
    For the combined ordinary and Art. 22(3) PM10 assessment use
    `pm10Breach .includingTemporaryMargin`. -/
def ZoneYear.art13Breach (z : ZoneYear) : Option Bool :=
  if z.objective.pollutant == .pm10 then z.pm10Breach .ordinaryLimit
  else some (appliesToYear (applicableDeadline z.objective z.postponedTo) z.year &&
    zoneExceeds z.objective z.points)

/-- C-404/13, point 2: an Art. 23 plan does not in itself establish compliance with Art. 13. -/
theorem art13Breach_plan_irrelevant (z : ZoneYear) (b : Bool) :
    ({ z with planUnder23 := b }).art13Breach = z.art13Breach := rfl

/-- Art. 12: levels below the limit values everywhere in the zone; they must be maintained. -/
def maintainDuty (o : Objective) (points : List (List Nat)) : Bool :=
  o.isLimitValue && !zoneExceeds o points

/-- Arts. 20 and 21: one measured value with the contributions from notified natural sources and
    from winter-sanding or -salting. -/
structure Reading where
  /-- The measured level. -/
  measured : Nat
  /-- Contribution from natural sources notified under Art. 20(1). -/
  natural : Nat := 0
  /-- Contribution from re-suspension after winter-sanding or -salting (Art. 21). -/
  sanding : Nat := 0
  deriving Repr

/-- Art. 20(2): the level counted for compliance, without notified natural contributions. -/
def Reading.forCompliance (r : Reading) : Nat := r.measured - r.natural

/-- Art. 21(4): the level counted for the PM10 plan, also without sanding contributions. -/
def Reading.forPlan (r : Reading) : Nat := r.measured - r.natural - r.sanding

/-- Art. 21(4): the level counted for the plan never exceeds the level counted for compliance. -/
theorem forPlan_le_forCompliance (r : Reading) : r.forPlan ≤ r.forCompliance := by
  unfold Reading.forPlan Reading.forCompliance; omega

/-! ## Postponement and exemption (Art. 22) -/

/-- Art. 22(1) and (2): the latest deadline a postponement or exemption may reach. NO2 and
    benzene: five years after 1 January 2010; PM10: 11 June 2011; others: none. -/
def maxPostponement : Objective → Option Date
  | .no2Hour => some jan2015
  | .no2Year => some jan2015
  | .benzeneYear => some jan2015
  | .pm10Day => some pm10ExemptionEnd
  | .pm10Year => some pm10ExemptionEnd
  | _ => none

/-- Art. 22(2): the grounds for the PM10 exemption. -/
inductive PM10Ground where
  | siteSpecificDispersion | adverseClimaticConditions | transboundaryContributions
  deriving DecidableEq, Repr

/-- Art. 22(1), (2) and (4): a notified postponement or exemption for a zone. -/
structure Postponement where
  /-- The objective concerned. -/
  objective : Objective
  /-- The new deadline sought. -/
  newDeadline : Date
  /-- Art. 22(1): an Art. 23 air quality plan is established for the zone. -/
  planEstablished : Bool
  /-- Art. 22(1): the plan is supplemented by the information of Annex XV Section B. -/
  annexXVBInfo : Bool
  /-- Art. 22(1): the plan demonstrates conformity before the new deadline. -/
  showsConformity : Bool
  /-- Art. 22(2): the ground for the PM10 exemption. -/
  pm10Ground : Option PM10Ground := none
  /-- Art. 22(2): all appropriate measures were taken at national, regional and local level. -/
  allAppropriateMeasures : Bool := false
  /-- Art. 22(4), COM(2008) 403 para. 12: registration of the complete notification by
      the Commission. The input assumes no pending request for supplementary information. -/
  received : Date
  /-- Art. 22(4): date of the Commission's objection, if any. -/
  objectionOn : Option Date := none
  deriving Repr

/-- Art. 22(1) and (2): the new deadline is within the power (eligible pollutant, at most five
    years, or 11 June 2011 for PM10) and later than the original deadline. -/
def Postponement.withinPower (p : Postponement) : Bool :=
  match maxPostponement p.objective with
  | none => false
  | some m => decide (p.newDeadline ≤ m) && decide (attainmentDate p.objective < p.newDeadline)

/-- Art. 22(1) and (2): the substantive conditions assessed by the Commission. -/
def Postponement.conditionsMet (p : Postponement) : Bool :=
  p.withinPower && p.planEstablished && p.annexXVBInfo && p.showsConformity &&
    (if p.objective.pollutant == .pm10 then p.pm10Ground.isSome && p.allAppropriateMeasures
     else true)

/-- Art. 22(4): end of the Commission's nine-month period, counted under Regulation 1182/71. -/
def objectionPeriodEnd (hol : List Date) (p : Postponement) : Date :=
  Reg1182_71.periodEndDate hol p.received (.months 9)

/-- Art. 22(4), second subparagraph: no objection within nine months of receipt, so the
    conditions are deemed satisfied, at date `asOf`. -/
def deemedSatisfied (hol : List Date) (p : Postponement) (asOf : Date) : Bool :=
  let e := objectionPeriodEnd hol p
  decide (e < asOf) &&
    (match p.objectionOn with
     | none => true
     | some o => decide (e < o))

/-- Art. 22(1)-(4): whether the postponement or exemption is currently effective on the
    modelled non-objection-by-silence route. Express Commission decisions under COM(2008) 403
    para. 12 may establish non-objection earlier and are outside this procedural test. -/
def postponementEffective (hol : List Date) (p : Postponement) (asOf : Date) : Bool :=
  p.withinPower && (deemedSatisfied hol p asOf && decide (asOf < p.newDeadline))

/-- Art. 22(1)-(3): the temporary regime ends when the postponed attainment date arrives.
    Non-objection by the Commission does not extend its lifespan. -/
theorem expiredPostponement (hol : List Date) (p : Postponement) (d : Date) (h : p.newDeadline ≤ d) :
    postponementEffective hol p d = false := by
  have hd : ¬d < p.newDeadline := Nat.not_lt.mpr h
  simp [postponementEffective, hd]

/-- Art. 22(3): during the postponement the limit value plus the maximum margin of tolerance of
    Annex XI must not be exceeded at any sampling point. -/
def art22_3Respected (o : Objective) (points : List (List Nat)) : Bool :=
  !points.any (fun vals => (standard o).exceededWith (maxMargin o) vals)

/-- C-404/13, point 1: where it is objectively apparent that conformity cannot be achieved by the
    deadline, the Member State must apply for postponement (and establish a plan); the Directive
    contains no exception. -/
def failsArt22_1 (objectivelyCannotConform applied : Bool) : Bool :=
  objectivelyCannotConform && !applied

/-- Art. 22: an effective postponement never runs beyond 1 January 2015. -/
theorem postponement_le_2015 (hol : List Date) (p : Postponement) (asOf : Date)
    (h : postponementEffective hol p asOf = true) : p.newDeadline ≤ jan2015 := by
  have hm : ∀ m, maxPostponement p.objective = some m → m ≤ jan2015 := by
    intro m hm
    cases ho : p.objective <;> rw [ho] at hm <;>
      simp only [maxPostponement, Option.some.injEq, reduceCtorEq] at hm <;> subst hm <;> decide
  revert h
  unfold postponementEffective Postponement.withinPower
  cases hmp : maxPostponement p.objective with
  | none => simp
  | some m =>
    intro h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    show p.newDeadline.toDays ≤ jan2015.toDays
    exact Nat.le_trans (m := m.toDays) h.1.1 (hm m hmp)

/-! ## Plans (Arts. 23, 24, 25) -/

/-- Art. 23(1), first subparagraph: a limit value plus the margin of tolerance of year `y`, or
    (for PM2,5 from 2010) the target value of Annex XIV Section D, is exceeded in the zone. -/
def planRequired (o : Objective) (y : Nat) (points : List (List Nat)) : Bool :=
  o.isLimitValue &&
    (points.any (fun vals => (standard o).exceededWith (marginAt o y) vals) ||
      (o == .pm25Year && decide (2010 ≤ y) && zoneExceeds o points))

/-- Art. 23(1), third subparagraph: communication of the plan no later than two years after the
    end of the year in which the first exceedance was observed. -/
def planCommunicationDeadline (firstExceedanceYear : Nat) : Date := ⟨firstExceedanceYear + 2, 12, 31⟩

/-- Art. 23(1), second subparagraph, with C-488/15 (paragraphs 91, 92 and 114 and point 1): the
    obligation to keep the exceedance period as short as possible runs from the expiry of the
    attainment deadline, and not before 11 June 2010. -/
def shortestPeriodDutyFrom (o : Objective) (postponedTo : Option Date) : Date :=
  laterOf (applicableDeadline o postponedTo) obligationsApplyFrom

/-- Art. 24(1): requirement for a short-term action plan. -/
inductive PlanRequirement where
  | required | optional | notRequired
  deriving DecidableEq, Repr

/-- Art. 24(1): risks of exceeding an alert threshold (SO2, NO2), the ozone alert threshold, a
    limit or target value; and the Member State's view of a significant potential for ozone. -/
def shortTermPlan (riskAlert riskOzoneAlert significantOzonePotential riskLimitOrTarget : Bool) :
    PlanRequirement :=
  if riskAlert || (riskOzoneAlert && significantOzonePotential) then .required
  else if riskLimitOrTarget then .optional
  else .notRequired

/-- Art. 24(1), second subparagraph: without a significant potential the ozone alert risk alone
    does not require a plan. -/
theorem ozone_alert_needs_potential :
    shortTermPlan false true false false = .notRequired := by decide

/-! ## Thresholds and information (Arts. 13(2), 19, 25(4), Annex XII) -/

/-- Annex XII Section A: the alert thresholds of SO2 and NO2; Section B: the ozone alert
    threshold. -/
def alertThreshold : Pollutant → Option Nat
  | .so2 => some 500000
  | .no2 => some 400000
  | .ozone => some 240000
  | _ => none

/-- Annex XII Section B: the ozone information threshold. -/
def ozoneInformationThreshold : Nat := 180000

/-- Annex XII Section A (and footnote 1 of Section B): the threshold is exceeded in three
    consecutive hourly values. -/
def threeConsecutiveAbove (thr : Nat) : List Nat → Bool
  | a :: b :: c :: rest =>
      (decide (thr < a) && decide (thr < b) && decide (thr < c)) || threeConsecutiveAbove thr (b :: c :: rest)
  | _ => false

/-- Annex XII: alert threshold exceeded (three consecutive hours for SO2 and NO2, one hour for
    ozone under Art. 19). -/
def alertExceeded (p : Pollutant) (hourly : List Nat) : Bool :=
  match p, alertThreshold p with
  | .ozone, some t => hourly.any (fun v => decide (t < v))
  | _, some t => threeConsecutiveAbove t hourly
  | _, none => false

/-- Annex XII Section B: ozone information threshold exceeded in an hour. -/
def ozoneInformationExceeded (hourly : List Nat) : Bool :=
  hourly.any (fun v => decide (ozoneInformationThreshold < v))

/-- Art. 19: the public must be informed (radio, television, newspapers or the Internet). -/
def mustInformPublic (so2 no2 ozone : List Nat) : Bool :=
  alertExceeded .so2 so2 || alertExceeded .no2 no2 || alertExceeded .ozone ozone ||
    ozoneInformationExceeded ozone

/-- Annex XII Section B: an ozone alert exceedance is also an information threshold exceedance. -/
theorem ozone_alert_implies_information (hourly : List Nat)
    (h : alertExceeded .ozone hourly = true) : ozoneInformationExceeded hourly = true := by
  simp only [alertExceeded, alertThreshold, List.any_eq_true, decide_eq_true_eq] at h
  obtain ⟨v, hv, hlt⟩ := h
  simp only [ozoneInformationExceeded, List.any_eq_true]
  exact ⟨v, hv, decide_eq_true (by unfold ozoneInformationThreshold; omega)⟩

/-- Art. 25(4): information to the neighbouring Member State when an information or alert
    threshold is exceeded close to a border. -/
def borderInformationRequired (thresholdExceeded closeToBorder : Bool) : Bool :=
  thresholdExceeded && closeToBorder

/-! ## PM2,5 exposure (Arts. 15, 16, Annex XIV) -/

/-- Annex XIV Section A: the average exposure indicator, the mean of the (up to three) annual
    means averaged over the sampling points of Annex V Section B. -/
def aei (annualMeans : List Nat) : Nat :=
  if annualMeans.length = 0 then 0 else sumList annualMeans / annualMeans.length

/-- Annex XIV Section B: national exposure reduction target. -/
inductive ReductionTarget where
  /-- A reduction in percent of the 2010 AEI. -/
  | percent (p : Nat)
  /-- AEI of 22 µg/m3 or more: all appropriate measures to achieve 18 µg/m3. -/
  | allMeasuresTo18
  deriving DecidableEq, Repr

/-- Annex XIV Section B: the target by band of the 2010 AEI (ng/m3). -/
def reductionTarget (aei2010 : Nat) : ReductionTarget :=
  if aei2010 ≤ 8500 then .percent 0
  else if aei2010 < 13000 then .percent 10
  else if aei2010 < 18000 then .percent 15
  else if aei2010 < 22000 then .percent 20
  else .allMeasuresTo18

/-- Helper for Annex XIV Section B: severity of a target. -/
def ReductionTarget.rank : ReductionTarget → Nat
  | .percent p => p
  | .allMeasuresTo18 => 100

/-- Annex XIV Section B: a higher 2010 AEI never lowers the target. -/
theorem reductionTarget_mono {a b : Nat} (h : a ≤ b) :
    (reductionTarget a).rank ≤ (reductionTarget b).rank := by
  unfold reductionTarget
  repeat' split
  all_goals (simp only [ReductionTarget.rank]; omega)

/-- Art. 15(1) and Annex XIV Section B: target met in 2020; the target is zero if the AEI reached
    8,5 µg/m3 between 2010 and 2020 and stayed at or below it. -/
def reductionTargetMet (aei2010 aei2020 : Nat) (reached85AndMaintained : Bool) : Bool :=
  reached85AndMaintained ||
    match reductionTarget aei2010 with
    | .percent p => decide (aei2020 * 100 ≤ aei2010 * (100 - p))
    | .allMeasuresTo18 => decide (aei2020 ≤ 18000)

/-- Art. 15(2) and Annex XIV Section C: exposure concentration obligation of 20 µg/m3 for 2015. -/
def exposureObligationMet (aei2015 : Nat) : Bool := decide (aei2015 ≤ 20000)

/-- Art. 16(1) and Annex XIV Section D: PM2,5 target value 25 µg/m3 from 1 January 2010. -/
def pm25TargetValue : Nat := 25000

/-- Annex XIV Section E, stage 2: indicative limit value of 20 µg/m3 for 1 January 2020, to be
    reviewed (footnote 1, Art. 32(2)); not modelled as binding. -/
def pm25Stage2Indicative : Nat := 20000

/-! ## Ozone (Arts. 9, 10(3)(c), 17, 18, Annex VII) -/

/-- Annex VII Section A.1: AOT40 of the hourly values (8.00 to 20.00 CET in the period). -/
def aot40 (hourly : List Nat) : Nat := sumList (hourly.map (fun c => c - 80000))

/-- Annex VII Section A.2, footnote 1: AOT40 estimate when data are missing. -/
def aot40Estimate (measured possibleHours measuredHours : Nat) : Nat :=
  measured * possibleHours / measuredHours

/-- Annex VII Section B: days per year on which the maximum daily eight-hour mean exceeds
    120 µg/m3. -/
def daysAbove120 (dailyMax : List Nat) : Nat := countIf (fun v => decide (120000 < v)) dailyMax

/-- Annex VII Section B: health target value: no more than 25 days per calendar year averaged
    over three years (`daysPerYear` most recent first), with one valid year as minimum. -/
def ozoneHealthTargetMet (daysPerYear : List Nat) : Bool :=
  let ys := daysPerYear.take 3
  decide (1 ≤ ys.length) && decide (sumList ys ≤ 25 * ys.length)

/-- Annex VII Section B: vegetation target value: AOT40 18 000 µg/m3·h averaged over five years,
    with three valid years as minimum. -/
def ozoneVegetationTargetMet (aotPerYear : List Nat) : Bool :=
  let ys := aotPerYear.take 5
  decide (3 ≤ ys.length) && decide (sumList ys ≤ 18000000 * ys.length)

/-- Annex VII Section C: health long-term objective, 120 µg/m3 maximum daily eight-hour mean
    within the calendar year. -/
def ozoneHealthLtoMet (dailyMax : List Nat) : Bool := daysAbove120 dailyMax == 0

/-- Annex VII Section C: vegetation long-term objective, AOT40 6 000 µg/m3·h. -/
def ozoneVegetationLtoMet (aot : Nat) : Bool := decide (aot ≤ 6000000)

/-- Art. 9(1): fixed ozone measurements where the long-term objectives were exceeded in any of the
    previous five years (`ltoExceeded`, most recent first). -/
def ozoneFixedMeasurements (ltoExceeded : List Bool) : Bool := (ltoExceeded.take 5).any id

/-- Art. 10(3)(c): minimum number of ozone sampling points when supplemented by modelling. -/
def ozoneMinPointsSupplemented (pop areaKm2 : Nat) : Nat :=
  max 1 (max (ceilDiv pop 2000000) (ceilDiv areaKm2 50000))

/-- Arts. 17 and 18: the ozone situation of a zone. -/
inductive OzoneRegime where
  /-- A target value is exceeded: programme and, if appropriate, plan (Art. 17(2)). -/
  | aboveTarget
  /-- Above the long-term objectives, at or below the target values: cost-effective measures
      (Art. 17(3)). -/
  | aboveLtoBelowTarget
  /-- Long-term objectives met: maintain the levels (Art. 18). -/
  | ltoMet
  deriving DecidableEq, Repr

/-- Arts. 17 and 18: classification from the target and long-term objective findings. -/
def ozoneRegime (targetMet ltoMet : Bool) : OzoneRegime :=
  if !targetMet then .aboveTarget else if !ltoMet then .aboveLtoBelowTarget else .ltoMet

/-! ## Reporting (Art. 27(2)) -/

/-- Art. 27(2): information for year `y` no later than nine months after its end. -/
def reportDeadline (y : Nat) : Date := ⟨y + 1, 9, 30⟩

/-! ## Theorems -/

/-- Helper for Art. 13: adding a value never removes an exceedance. -/
theorem exceededWith_cons (s : Standard) (m : Margin) (v : Nat) (vals : List Nat)
    (h : s.exceededWith m vals = true) : s.exceededWith m (v :: vals) = true := by
  simp only [Standard.exceededWith, decide_eq_true_eq] at *
  exact Nat.lt_of_lt_of_le h (Nat.le_add_left _ _)

/-- Art. 13(1) with C-723/17, point 2: one exceeding sampling point makes the zone exceed. -/
theorem zoneExceeds_of_mem (o : Objective) (points : List (List Nat)) (vals : List Nat)
    (hp : vals ∈ points) (h : (standard o).exceededBy vals = true) :
    zoneExceeds o points = true := by
  unfold zoneExceeds
  rw [List.any_eq_true]
  exact ⟨vals, hp, h⟩

/-- Art. 13(1): adding sampling points never removes an exceedance. -/
theorem zoneExceeds_cons (o : Objective) (vals : List Nat) (points : List (List Nat))
    (h : zoneExceeds o points = true) : zoneExceeds o (vals :: points) = true := by
  unfold zoneExceeds at *
  rw [List.any_cons, h, Bool.or_true]

/-- Annex XI and XIV: from 2015 no decreasing margin of tolerance remains. -/
theorem marginAt_zero_from_2015 (o : Objective) (y : Nat) (h : 2015 ≤ y) :
    marginAt o y = Margin.zero := by
  have h1 : ¬ y ≤ 2000 := by omega
  have h2 : ¬ y ≤ 2009 := by omega
  have h3 : ¬ y ≤ 2005 := by omega
  have h4 : ¬ y ≤ 2008 := by omega
  have h5 : ¬ y ≤ 2014 := by omega
  cases o
  · rfl
  · rfl
  · simp [marginAt, h1, h2]
  · simp [marginAt, h1, h2]
  · simp [marginAt, h3, h2]
  · rfl
  · rfl
  · rfl
  · rfl
  · simp [marginAt, h4, h5]
  · rfl
  · rfl

/-- Helper for Annex V: counting band limits at or below a population is monotone. -/
theorem countIf_le_mono (l : List Nat) {a b : Nat} (h : a ≤ b) :
    countIf (fun t => decide (t ≤ a)) l ≤ countIf (fun t => decide (t ≤ b)) l := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    simp only [countIf]
    by_cases h1 : x ≤ a <;> by_cases h2 : x ≤ b <;> simp [h1, h2] <;> omega

/-- Helper for Annex V: a count never exceeds the length. -/
theorem countIf_le_length (p : Nat → Bool) (l : List Nat) : countIf p l ≤ l.length := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    simp only [countIf, List.length_cons]
    split <;> omega

/-- Helper for Annex V Section A: the band index is at most 10. -/
theorem popBand_le (pop : Nat) : popBand pop ≤ 10 :=
  Nat.le_trans (countIf_le_length _ _) (by decide)

/-- Helper for Annex V Section A: each column of the table is non-decreasing. -/
theorem annexVATable_mono (r : Regime) (pm : Bool) :
    ∀ i, i < 11 → ∀ j, j < 11 → i ≤ j → (annexVATable r pm).getD i 0 ≤ (annexVATable r pm).getD j 0 := by
  cases r <;> cases pm <;> decide

/-- Art. 7(2) and Annex V Section A: a larger population never needs fewer sampling points. -/
theorem minPointsDiffuse_mono (r : Regime) (pm : Bool) {a b : Nat} (h : a ≤ b) :
    minPointsDiffuse a r pm ≤ minPointsDiffuse b r pm := by
  unfold minPointsDiffuse
  have ha := popBand_le a
  have hb := popBand_le b
  exact annexVATable_mono r pm _ (by omega) _ (by omega) (countIf_le_mono popBands h)

/-- Art. 7(3): the reduced number is at least half of the original. -/
theorem reducedMinimum_bounds (n : Nat) : n ≤ 2 * reducedMinimum n ∧ reducedMinimum n ≤ n := by
  unfold reducedMinimum; omega

/-- Annex VII Section C: where the health long-term objective is met there are no exceedance
    days for the target value. -/
theorem lto_no_target_days (dailyMax : List Nat) (h : ozoneHealthLtoMet dailyMax = true) :
    daysAbove120 dailyMax = 0 := by
  simp only [ozoneHealthLtoMet, beq_iff_eq] at h
  exact h

/-- Arts. 17 and 18: the three ozone situations are exclusive and only `ltoMet` has both met. -/
theorem ozoneRegime_ltoMet_iff (t l : Bool) :
    ozoneRegime t l = .ltoMet ↔ t = true ∧ l = true := by
  cases t <;> cases l <;> decide

/-- Art. 6: the fixed-measurement and modelling-only regimes are exclusive. -/
theorem regimes_exclusive (r : Regime) :
    !(fixedMeasurementsMandatory r && modellingAloneSuffices r) = true := by
  cases r <;> decide

/-- Annex II Section B: three exceedance years out of five classify the zone above the upper
    threshold whatever the lower-threshold findings. -/
theorem classify_above (latYears : List Bool) :
    classify [true, false, true, false, true] latYears = .aboveUpper := by
  simp [classify, thresholdExceeded, countIf]

/-- Arts. 34 and 31 of Directive 2024/2881: in force on 11 December 2026, not on 12 December. -/
theorem inForce_last_day : inForce ⟨2026, 12, 11⟩ = true ∧ inForce ⟨2026, 12, 12⟩ = false := by
  decide

end EuLaw.Environment.AirQuality
