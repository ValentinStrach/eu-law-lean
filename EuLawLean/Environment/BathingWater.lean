import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2006/7/EC concerning the management of bathing water quality (Bathing Water
  Directive): scope, monitoring, assessment, classification and measures for poor waters

Source: consolidated version 02006L0007-20140101 (CELLAR,
<http://publications.europa.eu/resource/celex/02006L0007-20140101>), ELI
<http://data.europa.eu/eli/dir/2006/7/oj>, OJ L 64, 4.3.2006, p. 37. The consolidation includes
the two amending acts recorded by CELLAR: Regulation (EC) No 596/2009 (M1, regulatory procedure
with scrutiny in Arts. 15 and 16) and Council Directive 2013/64/EU (M2, the Mayotte time limits
in Arts. 5(2), 5(3), 6(1) and 13(2)). No later amending act is recorded. Pending proposals were
not checked against their text; none is modelled.

Case law read in this run: in C-481/09 Commission v Czech Republic (judgment of 30 September 2010,
operative point 1) the Court held that the Czech Republic had failed to fulfil its obligations by
not adopting within the prescribed period the measures necessary to comply with this Directive.
The operative part does not name the date; that the prescribed period is the Art. 18(1) deadline
of 24 March 2008 is this module's reading. In C-132/14 to C-136/14 Parliament and Commission v
Council (judgment of 15 December 2015, operative point 1) the Court dismissed the actions for
annulment of, among others, Directive 2013/64/EU, which inserted the Mayotte time limits modelled
here.

Checked figures and rules:
* Art. 1(3): bathing water is surface water where the competent authority expects a large number
  of bathers and has imposed no permanent prohibition or advice against bathing; swimming and spa
  pools, confined treated or therapeutic waters and artificial confined waters are excluded.
* Art. 2(3): "permanent" means lasting for at least one whole bathing season. Art. 2(8):
  short-term pollution is not normally expected to last more than approximately 72 hours.
  Art. 2(9): an abnormal situation is not expected to occur on average more than once every four
  years.
* Art. 3(1) and Art. 13(2): bathing waters identified and notified before the start of the first
  bathing season after 24 March 2008 (Mayotte: notification by 30 June 2014). Art. 3(3): the
  monitoring point. Art. 3(4): monitoring calendar first before the third full bathing season
  after entry into force; sampling no later than four days after the calendar date. Art. 3(6)
  and Annex IV point 4: samples taken during short-term pollution may be disregarded and are
  replaced; the replacement sample is taken seven days after the end of the pollution.
  Art. 3(7): suspension of the calendar during abnormal situations.
* Annex IV: one sample shortly before the start of the season; at least four samples per season,
  that sample included, or three for a season not exceeding eight weeks or a region subject to
  special geographical constraints; interval between sampling dates never exceeding one month.
* Art. 4(2): assessment after each season on the data of that season and the three preceding
  ones, or of three seasons if the Member State so decides and notifies; the assessment period
  may not change more than once every five years. Art. 4(3): at least 16 samples, or 12 in the
  circumstances of Annex IV point 2. Art. 4(4): fewer than four seasons for new waters, changes
  or waters assessed under Directive 76/160/EEC, if the 4(3) minimum is met or, for a season not
  exceeding eight weeks, at least eight samples. Art. 4(5): grouping of bathing waters.
* Annex I (figures in cfu/100 ml; columns B and C on the 95-percentile, column D on the
  90-percentile): inland waters, intestinal enterococci 200 / 400 / 330, E. coli
  500 / 1 000 / 900; coastal and transitional waters, intestinal enterococci 100 / 200 / 185,
  E. coli 250 / 500 / 500. Reference methods ISO 7899-1 or 7899-2 and ISO 9308-3 or 9308-1.
* Annex II: poor when a percentile value is worse than column D; sufficient, good and excellent
  when the percentile values are equal to or better than columns D, C and B and, for waters
  subject to short-term pollution, management measures are taken and the samples disregarded
  are no more than 15 % of the samples planned or one per season, whichever is greater.
  Footnote 15: upper 90-percentile = antilog(mu + 1.282 sigma), upper 95-percentile =
  antilog(mu + 1.65 sigma) of the log10 values.
* Art. 5(2) and (3): first classification and all waters at least sufficient by the end of the
  2015 bathing season (Mayotte: 31 December 2019 and 31 December 2031). Art. 5(4)(a): the four
  measures for a poor water from the following season; Art. 5(4)(b): permanent prohibition or
  advice after five consecutive poor years, or earlier if sufficient quality is infeasible or
  disproportionately expensive.
* Art. 6(1): profiles first by 24 March 2011 (Mayotte: 30 June 2015); Annex III point 2: reviews
  at least every four (good), three (sufficient) or two (poor) years, excellent waters only when
  the class drops; Annex III point 3: update before the next season after significant works.
* Arts. 7, 8 and 9: the triggers for management measures. Art. 12(1): the information displayed
  near each bathing water; Art. 12(3): from the start of the fifth bathing season after
  24 March 2008. Art. 13(1) and (4): annual report by 31 December and Commission summary by
  30 April. Art. 14: report by 2008, observations by the end of 2014, review no later than 2020.
* Art. 17(1): Directive 76/160/EEC repealed with effect from 31 December 2014. Art. 18(1):
  transposition by 24 March 2008. Art. 19: entry into force on the 20th day following
  publication (OJ of 4 March 2006), so 24 March 2006.

Differences from the figures given with the task: none in Annex I. But the classes are not
nested in Annex I as figures alone. "Excellent" implies "good" and, since a 90-percentile never
exceeds the 95-percentile, "sufficient". "Good" does not imply "sufficient" for inland waters
(both parameters: 400 > 330 and 1 000 > 900) nor for intestinal enterococci in coastal and
transitional waters (200 > 185): a water with a 95-percentile of 400 and a 90-percentile of 350
intestinal enterococci meets column C but fails column D. Taken literally, Annex II points 1 and 3
then classify that water both "poor" and "good" (`literal_conflict_inland`). The module resolves
this as stated in the Assumptions.

Not modelled: optional early monitoring (Art. 3(5)), reporting of suspensions (Art. 3(8)), methods
of analysis and their equivalence (Art. 3(9), Annex V), the content of profiles (Annex III
point 1), transboundary cooperation (Art. 10), public participation (Art. 11), the online
information of Art. 12(2) and (4), the Art. 13(3) transitional reporting, implementing powers and
committee (Arts. 15 and 16), Art. 17(2) and (3) and Art. 20.

Assumptions:
* Percentile values are inputs, in cfu/100 ml rounded up to the next whole number. Computing them
  needs log10 and its inverse, which have no clean exact form in Nat or rational arithmetic. For
  an integer limit L, a real value x satisfies x <= L exactly when its ceiling does, so rounding up
  is exact for the Annex I comparisons. A set of values of at least 1 is realisable by the
  footnote 15 formula when each 90-percentile is at most the corresponding 95-percentile
  (`Percentiles.Consistent`): mu and sigma >= 0 can be solved from the two values.
* Annex II point 1 applies when at least one parameter is worse than column D.
* Classification is cumulative: a class requires the percentile conditions of that class and of
  every lower class, and the short-term pollution conditions. This resolves the overlap of
  Annex II points 1 and 3 in favour of "poor" (Art. 5(4)(a)(ii) treats "poor" as the failure to
  achieve sufficient quality). A water whose percentile values meet column D but which fails the
  short-term pollution conditions satisfies neither point 1 nor points 2 to 4; it is classified
  "poor".
* "Approximately 72 hours" (Art. 2(8)) is taken as at most 72 hours. "Shortly before the start"
  (Annex IV point 1) is an input; the sample must fall before the first day of the season.
* The one-month interval (Annex IV point 3) runs between consecutive sampling dates, the
  pre-season sample included, using the calendar month (`Date.addMonths`). The distribution
  "throughout the bathing season" is not checked beyond that interval.
* The four days of Art. 3(4) are counted under Regulation 1182/71 (the day of the calendar date
  does not count; a period ending on a Saturday, Sunday or public holiday ends on the next
  working day).
* A season "after" a date (Arts. 3(1), 12(3)) starts after that date; a "full" season after entry
  into force (Art. 3(4)) starts on or after it. The season starts on the same day every year.
* Art. 4(2): a new change of assessment period is allowed five or more years after the previous
  one. Art. 4(4) relaxes the number of seasons below the period chosen under Art. 4(2). "The
  preceding three bathing seasons" (Art. 4(2), second subparagraph) is read as the season just
  ended and the two before it, as in the period of four seasons.
* Annex IV point 2(a) and Art. 4(4): eight weeks are 56 days, both the first and the last day of
  the season counted.
* Art. 3(4) sets only a latest date; a sample taken before the calendar date is not treated as
  late.
* Art. 5(4)(b), second sentence: the early permanent measure is available while the water is
  classified "poor".
* Art. 13(1): the report "by 31 December in relation to the preceding bathing season" is due on
  31 December of the year of that season.
* Art. 5(4)(b): the history holds one classification per consecutive year, oldest first.
* Qualitative findings (large number of bathers, adequacy of measures, infeasibility, similar
  assessments, common risk factors) are Boolean inputs.
-/

namespace EuLaw.Environment.BathingWater

open EuLaw.Time

/-! ## Dates (Arts. 5, 6, 13, 14, 17, 18 and 19) -/

/-- Art. 19: publication in OJ L 64 of 4 March 2006. -/
def published : Date := ⟨2006, 3, 4⟩

/-- Art. 19: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 19: the Directive entered into force on 24 March 2006. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2006, 3, 24⟩ := by decide

/-- Art. 18(1): transposition deadline (see C-481/09, operative point 1). -/
def transpositionDeadline : Date := ⟨2008, 3, 24⟩

/-- Art. 17(1): Directive 76/160/EEC is repealed with effect from 31 December 2014. -/
def repealOf76_160 : Date := ⟨2014, 12, 31⟩

/-- Arts. 5(2), 5(3), 6(1) and 13(2) as amended by Directive 2013/64/EU: territories with their
    own time limits. -/
inductive Territory where
  | general
  | mayotte
  deriving DecidableEq, Repr

/-- Art. 5(2): first classification by the end of the 2015 bathing season (an input, as the
    season is set by each Member State), Mayotte by 31 December 2019. -/
def firstClassificationDeadline (t : Territory) (endOf2015Season : Date) : Date :=
  match t with
  | .general => endOf2015Season
  | .mayotte => ⟨2019, 12, 31⟩

/-- Art. 5(3): all bathing waters at least "sufficient" by the end of the 2015 bathing season,
    Mayotte by 31 December 2031. -/
def sufficientDeadline (t : Territory) (endOf2015Season : Date) : Date :=
  match t with
  | .general => endOf2015Season
  | .mayotte => ⟨2031, 12, 31⟩

/-- Art. 6(1): bathing water profiles first established by 24 March 2011, Mayotte by
    30 June 2015. -/
def profileDeadline : Territory → Date
  | .general => ⟨2011, 3, 24⟩
  | .mayotte => ⟨2015, 6, 30⟩

/-- Art. 13(1): the annual report on a bathing season is due by 31 December of that year. -/
def annualReportDeadline (seasonYear : Nat) : Date := ⟨seasonYear, 12, 31⟩

/-- Art. 13(4): the Commission summary report is due by 30 April every year. -/
def summaryReportDeadline (year : Nat) : Date := ⟨year, 4, 30⟩

/-- Art. 13(2), second subparagraph: first notification of bathing waters in Mayotte by
    30 June 2014. -/
def mayotteFirstNotification : Date := ⟨2014, 6, 30⟩

/-- Art. 14(1): Commission report "by 2008"; Art. 14(3): review "no later than 2020" (years only,
    the text names no day). -/
def commissionReportYear : Nat := 2008

/-- Art. 14(3): review of the Directive no later than 2020. -/
def reviewYear : Nat := 2020

/-- Art. 14(2): Member States' written observations by the end of 2014. -/
def observationsDeadline : Date := ⟨2014, 12, 31⟩

/-- Arts. 6(1), 17(1), 18(1) and 19: the fixed dates are in order (entry into force, transposition,
    first profiles, repeal of Directive 76/160/EEC), and the Mayotte profile deadline is later than
    the general one. -/
theorem dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < profileDeadline .general ∧
      profileDeadline .general < repealOf76_160 ∧
      profileDeadline .general < profileDeadline .mayotte := by decide

/-- Art. 5(2) and (3) as amended by Directive 2013/64/EU: in Mayotte the first classification
    (31 December 2019) precedes the time limit for sufficient quality (31 December 2031). -/
theorem mayotte_deadlines_ordered (e : Date) :
    firstClassificationDeadline .mayotte e < sufficientDeadline .mayotte e := by
  simp only [firstClassificationDeadline, sufficientDeadline]
  decide

/-! ## Bathing seasons counted from a date (Arts. 3(1), 3(4), 12(3), 13(2)) -/

/-- Helper for Arts. 3(1), 3(4) and 12(3): the year of the first bathing season starting after
    `ref` (or on `ref` when `inclusive`), the season starting each year on day `d` of month
    `m`. -/
def firstSeasonYear (m d : Nat) (ref : Date) (inclusive : Bool) : Nat :=
  let s : Date := ⟨ref.year, m, d⟩
  if ref.toDays < s.toDays || (inclusive && ref.toDays == s.toDays) then ref.year
  else ref.year + 1

/-- Helper for Arts. 3(1), 3(4) and 12(3): the start of the `n`th such season (`n` from 1). -/
def nthSeasonStart (m d : Nat) (ref : Date) (inclusive : Bool) (n : Nat) : Date :=
  ⟨firstSeasonYear m d ref inclusive + (n - 1), m, d⟩

/-- Arts. 3(1) and 13(2): bathing waters are identified and notified for the first time before
    the start of the first bathing season after 24 March 2008. -/
def firstIdentificationBefore (m d : Nat) : Date :=
  nthSeasonStart m d transpositionDeadline false 1

/-- Art. 3(4): the first monitoring calendar is due before the start of the third full bathing
    season after entry into force. -/
def firstCalendarBefore (m d : Nat) : Date :=
  nthSeasonStart m d entryIntoForce true 3

/-- Art. 12(3): information to the public from the start of the fifth bathing season after
    24 March 2008. -/
def informationFrom (m d : Nat) : Date :=
  nthSeasonStart m d transpositionDeadline false 5

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(3)(a) to (c): waters to which the Directive does not apply. -/
inductive Exclusion where
  | poolOrSpa
  | confinedTreatedOrTherapeutic
  | artificialConfinedSeparated
  deriving DecidableEq, Repr

/-- Art. 1(3): the facts that make a water a bathing water. -/
structure Site where
  surfaceWater : Bool
  /-- Art. 2(4): as considered by the competent authority. -/
  largeNumberExpected : Bool
  permanentProhibition : Bool
  permanentAdvice : Bool
  exclusion : Option Exclusion
  deriving DecidableEq, Repr

/-- Art. 1(3): whether a site is a bathing water. -/
def Site.isBathingWater (s : Site) : Bool :=
  s.surfaceWater && s.largeNumberExpected && !s.permanentProhibition && !s.permanentAdvice &&
    s.exclusion.isNone

/-- Art. 2(6): a bathing season, from its first to its last day. -/
structure Season where
  start : Date
  finish : Date
  deriving DecidableEq, Repr

/-- Art. 2(3): a prohibition or advice against bathing in force from `fromD` to `toD` is
    permanent when it lasts for at least one whole bathing season. -/
def isPermanent (fromD toD : Date) (s : Season) : Bool :=
  decide (fromD.toDays ≤ s.start.toDays) && decide (s.finish.toDays ≤ toD.toDays)

/-- Art. 2(8): the features of a microbiological contamination event. -/
structure PollutionEvent where
  identifiableCauses : Bool
  expectedHours : Nat
  proceduresEstablished : Bool
  deriving DecidableEq, Repr

/-- Art. 2(8): short-term pollution (approximately 72 hours read as at most 72 hours). -/
def PollutionEvent.isShortTerm (e : PollutionEvent) : Bool :=
  e.identifiableCauses && decide (e.expectedHours ≤ 72) && e.proceduresEstablished

/-- Art. 2(9): an abnormal situation is not expected to occur on average more than once every
    four years (`returnPeriodYears` is the average number of years between occurrences). -/
def isAbnormal (returnPeriodYears : Nat) : Bool := decide (4 ≤ returnPeriodYears)

/-! ## Monitoring (Art. 3 and Annex IV) -/

/-- Art. 3(3): the monitoring point is where most bathers are expected or where the profile
    expects the greatest risk of pollution. -/
def monitoringPointOk (mostBathers greatestRisk : Bool) : Bool := mostBathers || greatestRisk

/-- Annex IV point 2(a): length of a season in days, both ends included. -/
def Season.lengthDays (s : Season) : Nat := s.finish.toDays + 1 - s.start.toDays

/-- Annex IV point 2(a): a season not exceeding eight weeks (56 days). -/
def Season.short (s : Season) : Bool := decide (s.lengthDays ≤ 56)

/-- Annex IV point 2: reduced frequency for a season not exceeding eight weeks or a region
    subject to special geographical constraints. -/
def reducedFrequency (s : Season) (specialGeography : Bool) : Bool := s.short || specialGeography

/-- Annex IV points 1 and 2: minimum number of samples per season, the pre-season sample
    included. -/
def minSamplesPerSeason (s : Season) (specialGeography : Bool) : Nat :=
  if reducedFrequency s specialGeography then 3 else 4

/-- Annex IV point 3: consecutive sampling dates are in order and never more than one month
    apart. -/
def gapsOk : List Date → Bool
  | a :: b :: rest =>
      decide (a.toDays ≤ b.toDays) && decide (b.toDays ≤ (a.addMonths 1).toDays) &&
        gapsOk (b :: rest)
  | _ => true

/-- Art. 3(4) and Annex IV: a monitoring calendar for one season. -/
structure Calendar where
  /-- Annex IV point 1: the sample taken shortly before the start. -/
  preSeason : Date
  /-- Annex IV point 1: whether that sample is "shortly" before the start (qualitative). -/
  shortlyBefore : Bool
  /-- Annex IV point 3: the sampling dates during the season. -/
  inSeason : List Date
  deriving DecidableEq, Repr

/-- Annex IV: all sampling dates of a calendar, the pre-season sample first. -/
def Calendar.dates (c : Calendar) : List Date := c.preSeason :: c.inSeason

/-- Annex IV points 1 to 3: the calendar meets the minimum frequency and the one-month
    interval, with the pre-season sample before the first day of the season. -/
def calendarOk (s : Season) (specialGeography : Bool) (c : Calendar) : Bool :=
  decide (c.preSeason.toDays < s.start.toDays) && c.shortlyBefore &&
    c.inSeason.all (fun d => decide (s.start.toDays ≤ d.toDays) &&
      decide (d.toDays ≤ s.finish.toDays)) &&
    decide (minSamplesPerSeason s specialGeography ≤ c.dates.length) &&
    gapsOk c.dates

/-- Art. 3(4): sampling must take place no later than four days after the calendar date
    (counted under Regulation 1182/71). -/
def samplingDeadline (hol : List Date) (planned : Date) : Date :=
  Reg1182_71.periodEndDate hol planned (.days 4)

/-- Art. 3(4): whether a sample taken on `actual` respects the calendar date `planned`. -/
def sampledInTime (hol : List Date) (planned actual : Date) : Bool :=
  decide (actual.toDays ≤ Reg1182_71.periodEnd hol planned (.days 4))

/-- Art. 3(6) and Annex IV point 4: a disregarded sample is replaced by a sample taken seven
    days after the end of the short-term pollution. -/
def replacementSampleDate (endOfPollution : Date) : Date := endOfPollution.addDays 7

/-- Art. 3(7): the calendar may be suspended only during an abnormal situation. -/
def maySuspendCalendar (returnPeriodYears : Nat) (ongoing : Bool) : Bool :=
  ongoing && isAbnormal returnPeriodYears

/-! ## Assessment (Art. 4) -/

/-- Art. 4(2): the assessment period chosen by the Member State. -/
inductive AssessmentPeriod where
  | fourSeasons
  | threeSeasons
  deriving DecidableEq, Repr

/-- Art. 4(2): number of seasons in the assessment period. -/
def AssessmentPeriod.seasons : AssessmentPeriod → Nat
  | .fourSeasons => 4
  | .threeSeasons => 3

/-- Art. 4(2)(b) and (c): the seasons whose data are used in the assessment carried out after
    the season of year `y`. -/
def assessmentYears (a : AssessmentPeriod) (y : Nat) : List Nat :=
  List.range' (y + 1 - a.seasons) a.seasons

/-- Art. 4(2), second subparagraph: a change of assessment period in `year` is allowed if
    notified beforehand and no change took place in the previous five years. -/
def periodChangeAllowed (lastChange : Option Nat) (year : Nat) (notified : Bool) : Bool :=
  notified && match lastChange with
    | none => true
    | some y => decide (y + 5 ≤ year)

/-- Art. 4(3): minimum number of samples in the data set: 16, or 12 in the circumstances of
    Annex IV point 2. -/
def minDataSetSamples (reduced : Bool) : Nat := if reduced then 12 else 16

/-- Art. 4(4)(a) to (c): grounds for an assessment on fewer seasons. -/
inductive ShortRecordGround where
  | newlyIdentified
  | changesAffectingClassification
  | assessedUnder76_160
  deriving DecidableEq, Repr

/-- Art. 4(2) to (4): a set of bathing water quality data. -/
structure DataSet where
  samples : Nat
  seasons : Nat
  /-- Annex IV point 2 circumstances. -/
  reduced : Bool
  /-- Art. 4(4), second indent: a season not exceeding eight weeks. -/
  seasonAtMostEightWeeks : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): the data set reaches the minimum number of samples. -/
def DataSet.meetsMinimum (d : DataSet) : Bool := decide (minDataSetSamples d.reduced ≤ d.samples)

/-- Art. 4(2) to (4): whether the data set may be used for an assessment. With the full period,
    Art. 4(3) applies; with fewer seasons, a ground of Art. 4(4) and either the Art. 4(3) minimum
    or, for seasons not exceeding eight weeks, eight samples. -/
def dataSetAdequate (a : AssessmentPeriod) (ground : Option ShortRecordGround) (d : DataSet) :
    Bool :=
  if a.seasons ≤ d.seasons then d.meetsMinimum
  else ground.isSome && (d.meetsMinimum || (d.seasonAtMostEightWeeks && decide (8 ≤ d.samples)))

/-- Art. 4(5): bathing waters may be grouped only if contiguous, similarly assessed for the
    preceding four years and with profiles identifying common risk factors or their absence. -/
def mayGroup (contiguous similarAssessments commonRiskFactors : Bool) : Bool :=
  contiguous && similarAssessments && commonRiskFactors

/-! ## Classification (Art. 5, Annexes I and II) -/

/-- Art. 2(1) and Annex I: the two tables of Annex I. -/
inductive WaterType where
  | inland
  | coastalOrTransitional
  deriving DecidableEq, Repr

/-- Annex I, column A: the two microbiological parameters. -/
inductive Parameter where
  | intestinalEnterococci
  | eColi
  deriving DecidableEq, Repr

/-- Art. 5(1): the four classes. -/
inductive Quality where
  | poor
  | sufficient
  | good
  | excellent
  deriving DecidableEq, Repr

/-- Art. 5(1): order of the classes, poor lowest. -/
def Quality.rank : Quality → Nat
  | .poor => 0
  | .sufficient => 1
  | .good => 2
  | .excellent => 3

/-- Annex I, columns B, C and D. -/
inductive Standard where
  | excellent
  | good
  | sufficient
  deriving DecidableEq, Repr

/-- Annex I, columns B to D: the class each column stands for. -/
def Standard.quality : Standard → Quality
  | .excellent => .excellent
  | .good => .good
  | .sufficient => .sufficient

/-- Annex I, footnotes (*1) and (*2): the percentile on which a column is based. -/
inductive Percentile where
  | p90
  | p95
  deriving DecidableEq, Repr

/-- Annex I, footnotes (*1) and (*2): columns B and C use the 95-percentile, column D the
    90-percentile. -/
def Standard.percentile : Standard → Percentile
  | .excellent => .p95
  | .good => .p95
  | .sufficient => .p90

/-- Annex I: the values in cfu/100 ml. -/
def limit : WaterType → Standard → Parameter → Nat
  | .inland, .excellent, .intestinalEnterococci => 200
  | .inland, .excellent, .eColi => 500
  | .inland, .good, .intestinalEnterococci => 400
  | .inland, .good, .eColi => 1000
  | .inland, .sufficient, .intestinalEnterococci => 330
  | .inland, .sufficient, .eColi => 900
  | .coastalOrTransitional, .excellent, .intestinalEnterococci => 100
  | .coastalOrTransitional, .excellent, .eColi => 250
  | .coastalOrTransitional, .good, .intestinalEnterococci => 200
  | .coastalOrTransitional, .good, .eColi => 500
  | .coastalOrTransitional, .sufficient, .intestinalEnterococci => 185
  | .coastalOrTransitional, .sufficient, .eColi => 500

/-- Annex I, column E: reference methods of analysis. -/
def referenceMethods : Parameter → List String
  | .intestinalEnterococci => ["ISO 7899-1", "ISO 7899-2"]
  | .eColi => ["ISO 9308-3", "ISO 9308-1"]

/-- Annex II, footnote 15: the percentile values of the data set for the last assessment
    period, in cfu/100 ml rounded up (inputs). -/
structure Percentiles where
  enterococci90 : Nat
  enterococci95 : Nat
  eColi90 : Nat
  eColi95 : Nat
  deriving DecidableEq, Repr

/-- Annex II, footnote 15: the value of a percentile for a parameter. -/
def Percentiles.value (p : Percentiles) : Percentile → Parameter → Nat
  | .p90, .intestinalEnterococci => p.enterococci90
  | .p95, .intestinalEnterococci => p.enterococci95
  | .p90, .eColi => p.eColi90
  | .p95, .eColi => p.eColi95

/-- Annex II, footnote 15: antilog(mu + 1.282 sigma) never exceeds antilog(mu + 1.65 sigma), as
    sigma is non-negative. -/
def Percentiles.Consistent (p : Percentiles) : Prop :=
  p.enterococci90 ≤ p.enterococci95 ∧ p.eColi90 ≤ p.eColi95

/-- Annex II, footnote 17: `q` is equal to or better than `p` for every value. -/
def Percentiles.Better (q p : Percentiles) : Prop :=
  q.enterococci90 ≤ p.enterococci90 ∧ q.enterococci95 ≤ p.enterococci95 ∧
    q.eColi90 ≤ p.eColi90 ∧ q.eColi95 ≤ p.eColi95

/-- Annex II points 2.1, 3.1 and 4.1: the percentile values are equal to or better than the
    values of the column, for both parameters. -/
def meets (w : WaterType) (p : Percentiles) (s : Standard) : Bool :=
  decide (p.value s.percentile .intestinalEnterococci ≤ limit w s .intestinalEnterococci) &&
    decide (p.value s.percentile .eColi ≤ limit w s .eColi)

/-- Annex II points 2.2, 3.2 and 4.2: short-term pollution during the last assessment
    period. -/
structure ShortTermPollution where
  subject : Bool
  /-- Point (i): surveillance, early warning and monitoring to prevent exposure. -/
  exposureMeasures : Bool
  /-- Point (ii): measures to prevent, reduce or eliminate the causes. -/
  causeMeasures : Bool
  /-- Point (iii): samples disregarded under Art. 3(6). -/
  disregarded : Nat
  /-- Point (iii): samples provided for in the monitoring calendars for the period. -/
  plannedSamples : Nat
  /-- Point (iii): bathing seasons in the period. -/
  seasons : Nat
  deriving DecidableEq, Repr

/-- Annex II point 2.2(iii): no more than 15 % of the planned samples or one sample per season,
    whichever is greater. -/
def ShortTermPollution.withinLimit (s : ShortTermPollution) : Bool :=
  decide (100 * s.disregarded ≤ 15 * s.plannedSamples) || decide (s.disregarded ≤ s.seasons)

/-- Annex II points 2.2, 3.2 and 4.2: the conditions are met (trivially when the water is not
    subject to short-term pollution). -/
def ShortTermPollution.ok (s : ShortTermPollution) : Bool :=
  !s.subject || (s.exposureMeasures && s.causeMeasures && s.withinLimit)

/-- Annex II: a water not subject to short-term pollution. -/
def ShortTermPollution.none : ShortTermPollution := ⟨false, false, false, 0, 0, 0⟩

/-- Annex II point 1, read literally: some percentile value is worse than column D. -/
def literalPoor (w : WaterType) (p : Percentiles) : Bool := !meets w p .sufficient

/-- Annex II points 2, 3 and 4, read literally: the conditions of one class only. -/
def literalQualifies (w : WaterType) (p : Percentiles) (s : ShortTermPollution)
    (st : Standard) : Bool :=
  meets w p st && s.ok

/-- Art. 5(1) and Annex II: classification, read cumulatively (see Assumptions). -/
def classify (w : WaterType) (p : Percentiles) (s : ShortTermPollution) : Quality :=
  if meets w p .sufficient && s.ok then
    if meets w p .good then
      if meets w p .excellent then .excellent else .good
    else .sufficient
  else .poor

/-! ### Theorems on Annex I and II -/

/-- Annex I: each column B value is at most the column C value (excellent implies good). -/
theorem excellent_le_good (w : WaterType) (q : Parameter) :
    limit w .excellent q ≤ limit w .good q := by
  cases w <;> cases q <;> decide

/-- Annex I: each column B value is at most the column D value. -/
theorem excellent_le_sufficient (w : WaterType) (q : Parameter) :
    limit w .excellent q ≤ limit w .sufficient q := by
  cases w <;> cases q <;> decide

/-- Annex I: a column C value is at most the column D value only for E. coli in coastal and
    transitional waters. -/
theorem good_le_sufficient_iff (w : WaterType) (q : Parameter) :
    limit w .good q ≤ limit w .sufficient q ↔
      (w = .coastalOrTransitional ∧ q = .eColi) := by
  cases w <;> cases q <;> decide

/-- Annex II points 3 and 4: meeting the excellent values implies meeting the good values, for
    each water type. -/
theorem meets_excellent_good (w : WaterType) (p : Percentiles)
    (h : meets w p .excellent = true) : meets w p .good = true := by
  simp only [meets, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  cases w <;> simp only [limit, Standard.percentile, Percentiles.value] at h ⊢ <;> omega

/-- Annex II points 2 and 4 with footnote 15: meeting the excellent values implies meeting the
    sufficient values, for each water type. -/
theorem meets_excellent_sufficient (w : WaterType) (p : Percentiles) (hc : p.Consistent)
    (h : meets w p .excellent = true) : meets w p .sufficient = true := by
  obtain ⟨h1, h2⟩ := hc
  simp only [meets, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  cases w <;> simp only [limit, Standard.percentile, Percentiles.value] at h ⊢ <;> omega

/-- Annex II, counterexample for inland waters: a realisable set of percentile values meets the
    good values but not the sufficient values. -/
theorem good_not_sufficient_inland :
    ∃ p : Percentiles, p.Consistent ∧ meets .inland p .good = true ∧
      meets .inland p .sufficient = false :=
  ⟨⟨350, 400, 100, 100⟩, ⟨by decide, by decide⟩, by decide, by decide⟩

/-- Annex II, counterexample for coastal and transitional waters (intestinal enterococci
    200 against 185). -/
theorem good_not_sufficient_coastal :
    ∃ p : Percentiles, p.Consistent ∧ meets .coastalOrTransitional p .good = true ∧
      meets .coastalOrTransitional p .sufficient = false :=
  ⟨⟨190, 200, 100, 100⟩, ⟨by decide, by decide⟩, by decide, by decide⟩

/-- Annex II points 1 and 3 read literally overlap for inland waters: the same water is "poor"
    and qualifies as "good". -/
theorem literal_conflict_inland :
    ∃ p : Percentiles, p.Consistent ∧ literalPoor .inland p = true ∧
      literalQualifies .inland p ShortTermPollution.none .good = true :=
  ⟨⟨350, 400, 100, 100⟩, ⟨by decide, by decide⟩, by decide, by decide⟩

/-- Annex II: a water meeting column D but failing the short-term pollution conditions falls
    under neither point 1 nor points 2 to 4. -/
theorem literal_gap :
    ∃ (p : Percentiles) (s : ShortTermPollution), literalPoor .inland p = false ∧
      literalQualifies .inland p s .sufficient = false ∧
      literalQualifies .inland p s .good = false ∧
      literalQualifies .inland p s .excellent = false :=
  ⟨⟨10, 10, 10, 10⟩, ⟨true, true, true, 5, 16, 4⟩, by decide, by decide, by decide, by decide⟩

/-- Art. 5(1) and Annex II, non-vacuity: every class is attained, for each water type, by
    realisable percentile values without short-term pollution. -/
theorem every_class_attained (w : WaterType) (q : Quality) :
    ∃ p : Percentiles, p.Consistent ∧ classify w p ShortTermPollution.none = q := by
  cases w <;> cases q
  · exact ⟨⟨400, 500, 800, 1100⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨300, 450, 800, 1100⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨250, 350, 600, 800⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨100, 150, 200, 300⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨80, 101, 501, 501⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨180, 210, 300, 450⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨80, 101, 200, 250⟩, ⟨by decide, by decide⟩, by decide⟩
  · exact ⟨⟨80, 100, 200, 250⟩, ⟨by decide, by decide⟩, by decide⟩

/-- Art. 5(1) and Annex II: the classes are nested; a water classified in a class meets the
    conditions of that class and of every lower class. -/
theorem qualifies_of_le_rank (w : WaterType) (p : Percentiles) (s : ShortTermPollution)
    (st : Standard) (h : st.quality.rank ≤ (classify w p s).rank) :
    literalQualifies w p s st = true := by
  unfold classify at h
  unfold literalQualifies
  cases hs : meets w p .sufficient <;> cases hg : meets w p .good <;>
    cases he : meets w p .excellent <;> cases ho : s.ok <;> cases st <;>
    simp_all [Quality.rank, Standard.quality]

/-- Art. 5(1) and Annex II: "excellent" implies the conditions of "good", and "good" those of
    "sufficient". -/
theorem classes_nested (w : WaterType) (p : Percentiles) (s : ShortTermPollution) :
    (classify w p s = .excellent → literalQualifies w p s .good = true) ∧
    (classify w p s = .good → literalQualifies w p s .sufficient = true) ∧
    (classify w p s = .excellent → literalQualifies w p s .sufficient = true) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;>
    exact qualifies_of_le_rank w p s _ (by simp [h, Quality.rank, Standard.quality])

/-- Art. 5(4) and Annex II point 1: a water whose values are literally "poor" is classified
    "poor". -/
theorem classify_poor_of_literalPoor (w : WaterType) (p : Percentiles) (s : ShortTermPollution)
    (h : literalPoor w p = true) : classify w p s = .poor := by
  unfold literalPoor at h
  unfold classify
  simp_all

/-- Helper for Annex II: meeting a column is preserved when the values get better. -/
theorem meets_anti {w : WaterType} {p q : Percentiles} (h : q.Better p) (st : Standard)
    (hp : meets w p st = true) : meets w q st = true := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  simp only [meets, Bool.and_eq_true, decide_eq_true_eq] at hp ⊢
  cases w <;> cases st <;> simp only [limit, Standard.percentile, Percentiles.value] at hp ⊢ <;>
    omega

/-- Annex II, footnotes 16 and 17: better percentile values never give a worse class. -/
theorem classify_mono (w : WaterType) (s : ShortTermPollution) {p q : Percentiles}
    (h : q.Better p) : (classify w p s).rank ≤ (classify w q s).rank := by
  have hs := meets_anti (w := w) h .sufficient
  have hg := meets_anti (w := w) h .good
  have he := meets_anti (w := w) h .excellent
  unfold classify
  cases a1 : meets w p .sufficient <;> cases a2 : meets w p .good <;>
    cases a3 : meets w p .excellent <;> cases b1 : meets w q .sufficient <;>
    cases b2 : meets w q .good <;> cases b3 : meets w q .excellent <;> cases s.ok <;>
    simp_all [Quality.rank]

/-- Annex II point 2.2(iii): one disregarded sample per season is always tolerated. -/
theorem withinLimit_one_per_season (s : ShortTermPollution) (h : s.disregarded ≤ s.seasons) :
    s.withinLimit = true := by
  simp [ShortTermPollution.withinLimit, h]

/-! ## Measures for poor waters (Art. 5(4)) -/

/-- Art. 5(4)(a)(i) to (iv): the measures for a water classified "poor", from the following
    season. -/
structure PoorMeasures where
  /-- Point (i): management measures, including a prohibition or advice against bathing. -/
  exposurePrevention : Bool
  /-- Point (ii): identification of the causes of failure. -/
  causesIdentified : Bool
  /-- Point (iii): measures against the causes of pollution. -/
  pollutionMeasures : Bool
  /-- Point (iv): warning sign and information under Art. 12. -/
  publicWarning : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4)(a): all four measures are taken. -/
def PoorMeasures.complete (m : PoorMeasures) : Bool :=
  m.exposurePrevention && m.causesIdentified && m.pollutionMeasures && m.publicWarning

/-- Helper for Art. 5(4)(b): number of "poor" classifications at the head of a list. -/
def leadingPoor : List Quality → Nat
  | .poor :: rest => leadingPoor rest + 1
  | _ => 0

/-- Art. 5(4)(b): consecutive years classified "poor" up to the latest classification (history
    oldest first). -/
def consecutivePoor (history : List Quality) : Nat := leadingPoor history.reverse

/-- Art. 5(4)(b): after five consecutive "poor" years a permanent bathing prohibition or
    permanent advice against bathing must be introduced. -/
def permanentMeasureRequired (history : List Quality) : Bool := decide (5 ≤ consecutivePoor history)

/-- Art. 5(4)(b), second sentence: a permanent measure may be introduced earlier when sufficient
    quality would be infeasible or disproportionately expensive. -/
def permanentMeasureAllowed (history : List Quality) (infeasibleOrDisproportionate : Bool) :
    Bool :=
  permanentMeasureRequired history || (decide (1 ≤ consecutivePoor history) &&
    infeasibleOrDisproportionate)

/-- Art. 5(3) and (4): a water's state of compliance with Art. 5 after its latest
    classification. -/
structure WaterStatus where
  history : List Quality
  measures : PoorMeasures
  permanentMeasure : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3) and (4): a water classified at least "sufficient" complies; a "poor" water complies
    only with the Art. 5(4)(a) measures and, after five consecutive poor years, a permanent
    measure. -/
def art5Compliant (st : WaterStatus) : Bool :=
  match st.history.getLast? with
  | some .poor => st.measures.complete &&
      (!permanentMeasureRequired st.history || st.permanentMeasure)
  | _ => true

/-- Arts. 1(3) and 12(1)(f): once a permanent measure is introduced the area is no longer a
    bathing water. -/
theorem permanent_not_bathing (s : Site) (h : s.permanentProhibition = true ∨
    s.permanentAdvice = true) : s.isBathingWater = false := by
  rcases h with h | h <;> simp [Site.isBathingWater, h]

/-- Art. 5(4)(b): one more "poor" year extends the run by one. -/
theorem consecutivePoor_append_poor (h : List Quality) :
    consecutivePoor (h ++ [.poor]) = consecutivePoor h + 1 := by
  simp [consecutivePoor, leadingPoor]

/-- Art. 5(4)(b): a year in a better class ends the run. -/
theorem consecutivePoor_append_other (h : List Quality) (q : Quality) (hq : q ≠ .poor) :
    consecutivePoor (h ++ [q]) = 0 := by
  cases q <;> simp_all [consecutivePoor, leadingPoor]

/-- Art. 5(4)(b): five consecutive "poor" years at the end of any history require a permanent
    measure. -/
theorem permanent_after_five (h : List Quality) :
    permanentMeasureRequired (h ++ [.poor, .poor, .poor, .poor, .poor]) = true := by
  simp [permanentMeasureRequired, consecutivePoor, leadingPoor]

/-- Art. 5(4)(b): four "poor" years do not yet require a permanent measure. -/
theorem not_permanent_after_four :
    permanentMeasureRequired [.poor, .poor, .poor, .poor] = false := by decide

/-- Art. 5(4)(b): the years must be consecutive; a "sufficient" year resets the count. -/
theorem not_permanent_interrupted :
    permanentMeasureRequired [.poor, .poor, .poor, .sufficient, .poor, .poor] = false := by decide

/-- Art. 5(3): a water whose latest class is at least "sufficient" complies with Art. 5. -/
theorem compliant_of_not_poor (st : WaterStatus) (q : Quality) (hq : q ≠ .poor)
    (h : st.history.getLast? = some q) : art5Compliant st = true := by
  unfold art5Compliant
  rw [h]
  cases q <;> simp_all

/-! ## Profiles (Art. 6 and Annex III) -/

/-- Annex III point 2: maximum years between profile reviews; none for excellent waters, which
    are reviewed only when their class drops. -/
def profileReviewInterval : Quality → Option Nat
  | .excellent => none
  | .good => some 4
  | .sufficient => some 3
  | .poor => some 2

/-- Annex III points 2 and 3: a profile review is due in `year`. -/
def profileReviewDue (q : Quality) (lastReview year : Nat) (droppedFromExcellent
    significantWorks : Bool) : Bool :=
  significantWorks || droppedFromExcellent ||
    match profileReviewInterval q with
    | none => false
    | some n => decide (lastReview + n ≤ year)

/-- Annex III point 2: the worse the class, the more frequent the reviews (two, three and four
    years); excellent waters have no fixed interval. -/
theorem profileReviewInterval_anti :
    profileReviewInterval .poor = some 2 ∧ profileReviewInterval .sufficient = some 3 ∧
    profileReviewInterval .good = some 4 ∧ profileReviewInterval .excellent = none := by decide

/-! ## Management measures and information (Arts. 7, 8, 9 and 12) -/

/-- Art. 7: timely and adequate measures, including information to the public, are required
    when the authorities are aware of an unexpected situation with (expected) adverse impact. -/
def art7MeasuresRequired (aware unexpected adverseImpact : Bool) : Bool :=
  aware && unexpected && adverseImpact

/-- Art. 8(1): monitoring when the profile indicates a potential for cyanobacterial
    proliferation; Art. 8(2): immediate measures when proliferation occurs and a health risk is
    identified or presumed. -/
def art8Duties (potential proliferation healthRisk : Bool) : Bool × Bool :=
  (potential, proliferation && healthRisk)

/-- Art. 9(1): investigations when the profile indicates a tendency for macro-algae or marine
    phytoplankton; Art. 9(2): measures when visual inspection finds waste. -/
def art9Duties (algaeTendency wasteFound : Bool) : Bool × Bool :=
  (algaeTendency, wasteFound)

/-- Art. 12(1)(a) to (g): items displayed near a bathing water during the season. -/
inductive OnSiteItem where
  | classificationAndSign
  | description
  | shortTermPollutionNotice
  | abnormalSituationInfo
  | prohibitionNotice
  | declassificationNotice
  | sourcesOfInformation
  deriving DecidableEq, Repr

/-- Art. 12(1): the facts that trigger the conditional items. -/
structure InfoFacts where
  shortTermPollution : Bool
  abnormalSituation : Bool
  prohibitedOrAdvisedAgainst : Bool
  permanentMeasure : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): the items required for a bathing water. -/
def onSiteItems (f : InfoFacts) : List OnSiteItem :=
  [.classificationAndSign, .description] ++
  (if f.shortTermPollution then [.shortTermPollutionNotice] else []) ++
  (if f.abnormalSituation then [.abnormalSituationInfo] else []) ++
  (if f.prohibitedOrAdvisedAgainst then [.prohibitionNotice] else []) ++
  (if f.permanentMeasure then [.declassificationNotice] else []) ++
  [.sourcesOfInformation]

/-- Art. 12(1)(a), (b) and (g): the classification, description and sources are always
    displayed. -/
theorem onSiteItems_always (f : InfoFacts) :
    OnSiteItem.classificationAndSign ∈ onSiteItems f ∧ OnSiteItem.description ∈ onSiteItems f ∧
    OnSiteItem.sourcesOfInformation ∈ onSiteItems f := by
  simp [onSiteItems]

/-! ## Further theorems on monitoring and assessment -/

/-- Annex IV and Art. 4(3): four seasons sampled at the Annex IV minimum give exactly the
    Art. 4(3) minimum. -/
theorem four_seasons_minimum (s : Season) (sp : Bool) :
    4 * minSamplesPerSeason s sp = minDataSetSamples (reducedFrequency s sp) := by
  unfold minSamplesPerSeason minDataSetSamples
  cases reducedFrequency s sp <;> rfl

/-- Arts. 4(2) and 4(3), counterexample: three seasons at the minimum of four samples give 12,
    short of the 16 samples Art. 4(3) requires "always". -/
theorem three_seasons_short :
    dataSetAdequate .threeSeasons none ⟨12, 3, false, false⟩ = false := by decide

/-- Arts. 4(3) and 4(4): more samples never make an adequate data set inadequate. -/
theorem dataSetAdequate_mono (a : AssessmentPeriod) (g : Option ShortRecordGround)
    (d : DataSet) (n : Nat) (h : dataSetAdequate a g d = true) :
    dataSetAdequate a g { d with samples := d.samples + n } = true := by
  unfold dataSetAdequate DataSet.meetsMinimum at *
  by_cases hs : a.seasons ≤ d.seasons
  · simp only [hs, ite_true, decide_eq_true_eq] at h ⊢
    omega
  · simp only [hs, ite_false, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    rcases h with ⟨hg, h | ⟨he, h⟩⟩
    · exact ⟨hg, Or.inl (by omega)⟩
    · exact ⟨hg, Or.inr ⟨he, by omega⟩⟩

/-- Annex IV: the minimum is three or four samples per season. -/
theorem minSamplesPerSeason_bounds (s : Season) (sp : Bool) :
    3 ≤ minSamplesPerSeason s sp ∧ minSamplesPerSeason s sp ≤ 4 := by
  unfold minSamplesPerSeason
  split <;> omega

/-- Annex IV: a calendar that complies has at least three sampling dates. -/
theorem calendarOk_three (s : Season) (sp : Bool) (c : Calendar) (h : calendarOk s sp c = true) :
    3 ≤ c.dates.length := by
  unfold calendarOk at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have := (minSamplesPerSeason_bounds s sp).1
  omega

/-- Art. 3(4): the sampling deadline is never earlier than four days after the calendar
    date. -/
theorem samplingDeadline_ge (hol : List Date) (planned : Date) :
    planned.toDays + 4 ≤ Reg1182_71.periodEnd hol planned (.days 4) :=
  Reg1182_71.days_le_periodEnd hol planned 4

/-- Art. 3(4): a sample on the fourth day after the calendar date is always in time. -/
theorem sampledInTime_fourth_day (hol : List Date) (planned : Date) :
    sampledInTime hol planned (planned.addDays 4) = true := by
  unfold sampledInTime Date.addDays
  have h1 := (Date.ofDays_spec (planned.toDays + 4)).2
  have h2 := samplingDeadline_ge hol planned
  simp only [decide_eq_true_eq]
  omega

end EuLaw.Environment.BathingWater
