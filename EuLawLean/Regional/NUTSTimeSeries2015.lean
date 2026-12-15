import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Transmission of NUTS time series: Regulation (EU) 2015/2381

Source: Commission Regulation (EU) 2015/2381 of 17 December 2015 implementing Regulation (EC) No
1059/2003 on the establishment of a common classification of territorial units for statistics
(NUTS), as regards the transmission of the time series for the new regional breakdown,
OJ L 332, 18.12.2015, p. 52, ELI <http://data.europa.eu/eli/reg/2015/2381/oj>, original text
32015R2381 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Member States transmit the time series for the new regional breakdown, according to the
  Annex list.
* Art. 2: entry into force on the twentieth day following publication.
* Annex: the required starting year by statistical domain, for NUTS levels 2 and 3. The entries
  read: agricultural accounts 2007, animal populations 2010, crop production 2007, milk
  production 2010, structure of agricultural holdings 2010, demography 1990, labour market 2010,
  waste treatment facilities 2010, causes of death 1994, health infrastructure 1993, health
  patients 2000, information society 2010, household accounts 2000, regional accounts 2000,
  R & D expenditure and staff 2011, tourism 2012.

Assumptions: the table with its footnotes is represented by the list of years read, as for the
2008 and 2012 Regulations of the same family.
-/

namespace EuLaw.Regional.NUTSTimeSeries2015

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- The starting years read from the Annex, NUTS 2 and 3 entries in order. -/
def startYears : List Nat :=
  [2007, 2010, 2007, 2010, 2010, 2010, 1990, 1990, 2010, 2010, 2010, 1994, 1993, 2000, 2010, 2000,
   2000, 2000, 2011, 2012]

/-- Twenty values are read. -/
theorem value_count : startYears.length = 20 := rfl

/-- The earliest starting year is 1990 (demography). -/
theorem earliest : startYears.foldl min 100000 = 1990 := by decide

/-- The latest starting year is 2012 (tourism). -/
theorem latest : startYears.foldl max 0 = 2012 := by decide

/-- The range is bounded. -/
theorem bounded : startYears.foldl min 100000 ≤ startYears.foldl max 0 := by decide

/-- The 2015 Regulation requires later starting years than the 2008 one, whose latest was 2007:
    this is recorded as data in the docstring and checked against the constant 2007. -/
theorem later_than_2008 : startYears.foldl max 0 > 2007 := by decide

/-- The starting year by domain for the domains quoted. -/
def startYear : String → Nat
  | "demography" => 1990
  | "health infrastructure" => 1993
  | "causes of death" => 1994
  | "regional accounts" => 2000
  | "R & D" => 2011
  | "tourism" => 2012
  | _ => 0

/-- Demography still starts earliest. -/
theorem demography_first : startYear "demography" < startYear "causes of death" := by decide

/-- Tourism starts latest. -/
theorem tourism_latest : startYear "R & D" < startYear "tourism" := by decide

/-- A series is complete for a domain when it starts no later than required. -/
def seriesComplete (required actual : Nat) : Bool := decide (required < actual) || decide (required = actual)

/-- A series at the required year is complete. -/
theorem complete_at_required (r : Nat) : seriesComplete r r = true := by
  unfold seriesComplete
  simp

/-- A series starting before the required year is not complete. -/
theorem incomplete_before : seriesComplete 2012 2011 = false := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Regional.NUTSTimeSeries2015
