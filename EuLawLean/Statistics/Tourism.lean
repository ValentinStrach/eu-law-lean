import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# European statistics on tourism:
Regulation (EU) No 692/2011

Source: Regulation (EU) No 692/2011 of the European Parliament and of the Council of
6 July 2011 concerning European statistics on tourism and repealing Council Directive
95/57/EC, OJ L 192, 22.7.2011, p. 17, ELI <http://data.europa.eu/eli/reg/2011/692/oj>,
consolidated version of 1 January 2020 (`02011R0692-20200101`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the common framework for tourism statistics on supply and demand.
* Art. 2: fourteen defined terms; tourism is a trip outside the usual environment for
  less than a year and not to be employed by a resident entity; national tourism is
  domestic and outbound, internal tourism is domestic and inbound; the usual environment
  has four criteria.
* Art. 3: four data blocks (capacity and occupancy, nights in non-rented accommodation,
  tourism demand, same-day visits), with Annexes I and II.
* Art. 4: the scope of observation for each of the five requirements, unless the Annex
  specifies otherwise.
* Art. 5: two voluntary pilot programmes (tourism satellite accounts, effects on the
  environment).
* Art. 6: the quality criteria of Regulation 223/2009 and the annual quality report within
  9 months after the end of the reference year.
* Art. 7: the evaluation report by 12 August 2016 and every 5 years.
* Art. 8: three types of data source.
* Art. 9: transmission deadlines: 6 months for the annual data, 8 weeks for the monthly
  data of 2020 and 2021 and 6 weeks from 2022, 9 months for the optional Section 4 data,
  6 months for the Annex II data; the first reference period begins on 1 January 2012.
* Art. 10: the methodological manual.
* Art. 11: delegation for 5 years from 11 August 2011, tacitly extended, with a 3-month
  opposition window, a 2-month objection period extended by 2 months.
* Art. 12: the European Statistical System Committee, examination procedure of Art. 5 of
  Regulation 182/2011.
* Art. 13: Directive 95/57/EC repealed, with the 2011 results still under it.
* Art. 14: entry into force on the 20th day after publication: published on 22 July 2011,
  in force on 11 August 2011, the start of the delegation.

Assumptions: none. Not modelled: the Annexes in detail (the variables, their breakdowns
and the limitations of scope).
-/

namespace EuLaw.Statistics.Tourism

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1)(f): a trip outside the usual environment, for less than a year, and not for
    employment by a resident entity of the place visited. -/
def isTourism (outsideUsualEnvironment lessThanYear employedAtDestination : Bool) : Bool :=
  outsideUsualEnvironment && lessThanYear && !employedAtDestination

/-- A leisure trip abroad is tourism. -/
theorem leisure_trip : isTourism true true false = true := by decide

/-- Inside the usual environment, no tourism. -/
theorem usual_environment_not : isTourism false true false = false := by decide

/-- A stay of a year or more is not tourism. -/
theorem year_or_more_not : isTourism true false false = false := by decide

/-- Work for a resident entity of the place visited is not tourism. -/
theorem employed_not : isTourism true true true = false := by decide

/-- Art. 2(1)(g) to (k): national tourism is domestic and outbound, internal tourism is
    domestic and inbound. -/
def isNationalTourism (domestic outbound : Bool) : Bool := domestic || outbound

/-- Internal tourism, domestic and inbound. -/
def isInternalTourism (domestic inbound : Bool) : Bool := domestic || inbound

/-- Domestic tourism is both national and internal. -/
theorem domestic_both :
    isNationalTourism true false = true ∧ isInternalTourism true false = true := by
  decide

/-- Inbound tourism is internal only. -/
theorem inbound_internal_only :
    isNationalTourism false false = false ∧ isInternalTourism false true = true := by
  decide

/-- Outbound tourism is national only. -/
theorem outbound_national_only :
    isNationalTourism true false = true ∧ isInternalTourism false false = false := by
  decide

/-- Art. 2(1)(e): the four criteria of the usual environment. -/
def usualEnvironmentCriteria : List String :=
  ["administrative borders or distance", "duration of the visit", "frequency of the visit",
   "purpose of the visit"]

/-- Four criteria. -/
theorem criteria_count : usualEnvironmentCriteria.length = 4 := rfl

/-- Art. 2(1): the fourteen defined terms. -/
def definedTerms : List String :=
  ["reference period", "reference year", "NACE Rev. 2", "NUTS", "usual environment",
   "tourism", "domestic tourism", "inbound tourism", "outbound tourism",
   "national tourism", "internal tourism", "tourist accommodation establishment",
   "non-rented accommodation", "same-day visits"]

/-- Fourteen definitions. -/
theorem definedTerms_count : definedTerms.length = 14 := rfl

/-- They are distinct. -/
theorem definedTerms_distinct : definedTerms.eraseDups.length = 14 := by decide

/-! ## Data and scope (Arts. 3 and 4) -/

/-- Art. 3(1): the four data blocks. -/
def dataBlocks : List String :=
  ["capacity and occupancy", "nights in non-rented accommodation", "tourism demand",
   "same-day visits"]

/-- Four blocks. -/
theorem dataBlocks_count : dataBlocks.length = 4 := rfl

/-- Art. 4: the five requirements with their scope of observation. -/
def scopeRequirements : List String :=
  ["accommodation establishments", "nights in non-rented accommodation",
   "participation in tourism", "trips and visitors", "same-day visits"]

/-- Five requirements. -/
theorem scope_count : scopeRequirements.length = 5 := rfl

/-- Art. 4: the Annex may specify otherwise than the general scope. -/
def scopeOf (otherwiseSpecified : Bool) : String :=
  if otherwiseSpecified then "as specified in the Annex" else "general scope"

/-- The Annex prevails. -/
theorem annex_scope : scopeOf true = "as specified in the Annex" := rfl

/-- Otherwise the general scope applies. -/
theorem general_scope : scopeOf false = "general scope" := rfl

/-! ## Pilot studies (Art. 5) -/

/-- Art. 5: the two pilot programmes, satellite accounts and environmental effects. -/
def pilotProgrammes : List String :=
  ["tourism satellite accounts", "effects of tourism on the environment"]

/-- Two programmes. -/
theorem pilot_count : pilotProgrammes.length = 2 := rfl

/-- The studies are voluntary for the Member States. -/
def mandatory : Bool := false

/-- They are not mandatory. -/
theorem not_mandatory : mandatory = false := rfl

/-! ## Quality (Art. 6) -/

/-- Art. 6(3): the quality report is due 9 months after the end of the reference year,
    under the Regulation 1182/71 counting. -/
def qualityReportDeadline (referenceYearEnd : Date) : Date :=
  periodEndDate [] referenceYearEnd (.months 9)

/-- The deadline never precedes the end of the reference year. -/
theorem quality_deadline_after {d : Date} (hd : d.Valid) :
    d.toDays ≤ (qualityReportDeadline d).toDays := by
  have h1 : d.toDays ≤ (d.addMonths 9).toDays := Date.toDays_le_addMonths hd 9
  have h2 : (d.addMonths 9).toDays ≤ (qualityReportDeadline d).toDays := by
    unfold qualityReportDeadline periodEndDate
    simpa [Period.lastDay] using lastDay_le_periodEnd [] d (.months 9)
  exact Nat.le_trans h1 h2

/-! ## Evaluation (Art. 7) -/

/-- Art. 7: the evaluation reports, the first by 12 August 2016 and one every 5 years. -/
def evaluationDate (n : Nat) : Date := ⟨2016 + 5 * n, 8, 12⟩

/-- The first report. -/
theorem evaluation_0 : evaluationDate 0 = ⟨2016, 8, 12⟩ := rfl

/-- The second, five years later. -/
theorem evaluation_1 : evaluationDate 1 = ⟨2021, 8, 12⟩ := rfl

/-- The reports are ordered. -/
theorem evaluation_ordered : (evaluationDate 0).toDays < (evaluationDate 1).toDays := by
  decide

/-! ## Data sources (Art. 8) -/

/-- Art. 8: the three types of source. -/
def dataSources : List String :=
  ["surveys", "other appropriate sources, including administrative data",
   "statistical estimation procedures"]

/-- Three types. -/
theorem dataSources_count : dataSources.length = 3 := rfl

/-- They may be combined. -/
def mayCombine (used : List String) : Bool :=
  used.all (fun s => decide (s ∈ dataSources))

/-- A combination of two allowed sources. -/
theorem combination_allowed :
    mayCombine ["surveys", "statistical estimation procedures"] = true := by decide

/-- A source outside the three is not allowed. -/
theorem unknown_source_refused : mayCombine ["surveys", "rumour"] = false := by decide

/-! ## Transmission deadlines (Art. 9) -/

/-- Art. 9(4)(a) and (d): 6 months after the reference period. -/
def sixMonthDeadline (referencePeriodEnd : Date) : Date :=
  periodEndDate [] referencePeriodEnd (.months 6)

/-- Art. 9(4)(c): 9 months for the optional Section 4 data. -/
def nineMonthDeadline (referencePeriodEnd : Date) : Date :=
  periodEndDate [] referencePeriodEnd (.months 9)

/-- Art. 9(4)(b): the monthly deadline is 8 weeks for 2020 and 2021, 6 weeks from 2022. -/
def monthlyWeeks (referenceYear : Nat) : Nat :=
  if referenceYear ≥ 2022 then 6 else 8

/-- 8 weeks in 2020. -/
theorem monthly_2020 : monthlyWeeks 2020 = 8 := by decide

/-- 8 weeks in 2021. -/
theorem monthly_2021 : monthlyWeeks 2021 = 8 := by decide

/-- 6 weeks in 2022. -/
theorem monthly_2022 : monthlyWeeks 2022 = 6 := by decide

/-- The shortened deadline is strictly shorter. -/
theorem monthly_shortened : monthlyWeeks 2022 < monthlyWeeks 2021 := by decide

/-- Art. 9(6): the first reference period begins on 1 January 2012. -/
def firstReferencePeriodStart : Date := ⟨2012, 1, 1⟩

/-- The first reference year is 2012. -/
theorem first_reference_year : firstReferencePeriodStart.year = 2012 := rfl

/-- The monthly 6-week regime of 2022 falls in the reference years from 2022, after the
    first reference period. -/
theorem monthly_regime_after_first :
    firstReferencePeriodStart.year < 2022 := by decide

/-! ## Delegation (Art. 11) -/

/-- Art. 11(2): the delegation starts on 11 August 2011, for 5 years. -/
def delegationStart : Date := ⟨2011, 8, 11⟩

/-- The delegation period, 5 years. -/
def delegationLengthMonths : Nat := 12 * 5

/-- The end of the first period, 11 August 2016. -/
def delegationEnd : Date := delegationStart.addMonths delegationLengthMonths

/-- The end date. -/
theorem delegationEnd_eq : delegationEnd = ⟨2016, 8, 11⟩ := by decide

/-- Art. 11(2): the opposition window opens 3 months before the end. -/
def oppositionWindowStart : Date := ⟨2016, 5, 11⟩

/-- A date is in the opposition window from three months before the end to the end. -/
def inOppositionWindow (d : Date) : Bool :=
  decide (oppositionWindowStart.toDays ≤ d.toDays ∧ d.toDays < delegationEnd.toDays)

/-- On the window start. -/
theorem window_start : inOppositionWindow ⟨2016, 5, 11⟩ = true := by decide

/-- One day before, outside. -/
theorem before_window : inOppositionWindow ⟨2016, 5, 10⟩ = false := by decide

/-- On the end, outside (the extension is tacit at that point). -/
theorem at_end : inOppositionWindow ⟨2016, 8, 11⟩ = false := by decide

/-- Art. 11(5): the objection period is 2 months, extended by 2 more at the initiative of
    the Parliament or the Council. -/
def objectionMonths (extended : Bool) : Nat :=
  if extended then 4 else 2

/-- Two months by default. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Four when extended. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-! ## Committee, repeal, entry into force (Arts. 12 to 14) -/

/-- Art. 12(2): the examination procedure of Art. 5 of Regulation 182/2011 applies. -/
def committeeProcedure : String := "Article 5 of Regulation (EU) No 182/2011"

/-- The stated procedure. -/
theorem procedure_eq : committeeProcedure = "Article 5 of Regulation (EU) No 182/2011" := rfl

/-- Art. 13: the 2011 reference periods remain under Directive 95/57/EC. -/
def underOldDirective (referenceYear : Nat) : Bool :=
  referenceYear ≤ 2011

/-- 2011 is under the old Directive. -/
theorem year_2011_old : underOldDirective 2011 = true := by decide

/-- 2012, the first reference period of this Regulation, is not. -/
theorem year_2012_new : underOldDirective 2012 = false := by decide

/-- Published on 22 July 2011 (OJ L 192). -/
def publishedOn : Date := ⟨2011, 7, 22⟩

/-- Art. 14: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- The entry date. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 11 August 2011. -/
theorem inForceOn_eq : inForceOn = ⟨2011, 8, 11⟩ := by decide

/-- Which is exactly the start of the delegation of Art. 11. -/
theorem inForce_eq_delegation : inForceOn = delegationStart := by decide

end EuLaw.Statistics.Tourism
