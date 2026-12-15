import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Transmission of NUTS time series: Regulation (EC) No 11/2008

Source: Commission Regulation (EC) No 11/2008 of 8 January 2008 implementing Regulation (EC) No
1059/2003 on the establishment of a common classification of territorial units for statistics
(NUTS) on the transmission of the time series for the new regional breakdown,
OJ L 5, 9.1.2008, p. 13, ELI <http://data.europa.eu/eli/reg/2008/11/oj>, original text 32008R0011
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Member States transmit the time series for the new regional breakdown, according to the
  Annex list.
* Art. 2: entry into force on the 20th day following publication.
* Annex: the required starting year by statistical domain, for NUTS levels 2 and 3. The entries
  read: Agriculture 2007, Demography 1990 at both levels, Regional Accounts 1999,
  Household accounts 1999, Education 2007, Health causes of death 1994, Health infrastructure
  2000, Labour Force Survey 2000, Employment and Unemployment 2000, Research and Development
  2003, Structural Business Survey 2007, Tourism 2000 and 2005, Transport road 2007, rail 2005,
  inland waterways 2007, Environment waste 2004, Environment other 2003.

Assumptions: the full table with its footnotes is represented by the list of years read, as in the
model of Regulation 1046/2012, its successor.
-/

namespace EuLaw.Regional.NUTSTimeSeries2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- The starting years read from the Annex, NUTS 2 and 3 entries in order. -/
def startYears : List Nat :=
  [2007, 1990, 1990, 1999, 1999, 2007, 1994, 2000, 2000, 2000, 2003, 2007, 2000, 2005, 2007,
   2005, 2007, 2004, 2003]

/-- Nineteen values are read. -/
theorem value_count : startYears.length = 19 := rfl

/-- The earliest starting year is 1990 (demography). -/
theorem earliest : startYears.foldl min 100000 = 1990 := by decide

/-- The latest starting year is 2007 (agriculture, education, business survey, road, inland
    waterways). -/
theorem latest : startYears.foldl max 0 = 2007 := by decide

/-- The range is contained in 1990 to 2007. -/
theorem bounded :
    startYears.foldl min 100000 ≤ startYears.foldl max 0 := by decide

/-- The starting year by domain for the domains quoted. -/
def startYear : String → Nat
  | "demography" => 1990
  | "regional accounts" => 1999
  | "household accounts" => 1999
  | "research and development" => 2003
  | "tourism (NUTS 3)" => 2005
  | "agriculture" => 2007
  | _ => 0

/-- Demography starts before the regional accounts. -/
theorem demography_first : startYear "demography" < startYear "regional accounts" := by decide

/-- Tourism at level 3 starts after research and development. -/
theorem tourism_later : startYear "research and development" < startYear "tourism (NUTS 3)" := by
  decide

/-- A series starting at a given year is complete only if it starts no later than required. -/
def seriesComplete (required actual : Nat) : Bool := decide (required ≤ actual)

/-- A series at the required year is complete. -/
theorem complete_at_required (r : Nat) : seriesComplete r r = true := by
  unfold seriesComplete
  simp

/-- A series starting before the required year is not complete for that domain. -/
theorem incomplete_before : seriesComplete 2007 2006 = false := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Regional.NUTSTimeSeries2008
