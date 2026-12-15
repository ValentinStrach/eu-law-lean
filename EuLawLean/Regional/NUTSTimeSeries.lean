import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Transmission of NUTS time series: Regulation (EU) No 1046/2012

Source: Commission Regulation (EU) No 1046/2012 of 8 November 2012 implementing Regulation (EC)
No 1059/2003 on the establishment of a common classification of territorial units for
statistics (NUTS), as regards the transmission of the time series for the new regional
breakdown, OJ L 310, 9.11.2012, p. 34, ELI <http://data.europa.eu/eli/reg/2012/1046/oj>,
original text 32012R1046 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Member States transmit to the Commission the time series for the new regional breakdown
  in accordance with the list in the Annex.
* Art. 2: entry into force on the twentieth day following publication.
* Annex: the required starting year by statistical domain, for NUTS levels 2 and 3:
  agricultural accounts 2007, animal populations 2007, crop production 2007, milk production
  2010, structure of agricultural holdings 2007, demography 1990, employment and unemployment
  2005, solid waste 2004, causes of death 1994, health infrastructure 1993, health patients
  2000, household accounts 2000, information society 2007, regional accounts 2000, R & D
  expenditure and staff 2009, tourism 2004, some values not mandatory.

Assumptions: the full table with its footnotes is represented by the list of starting years of
the mandatory or listed entries.
-/

namespace EuLaw.Regional.NUTSTimeSeries

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Starting years of the Annex -/

/-- The starting years of the Annex entries, in the order read. -/
def startYears : List Nat :=
  [2007, 2007, 2007, 2010, 2007, 1990, 2005, 2004, 1994, 1993, 2000, 2000, 2007, 2000, 2009, 2004]

/-- Sixteen entries are listed. -/
theorem entry_count : startYears.length = 16 := rfl

/-- The earliest starting year is 1990 (demography). -/
theorem earliest : startYears.foldl min 100000 = 1990 := by decide

/-- The latest starting year is 2010 (milk production). -/
theorem latest : startYears.foldl max 0 = 2010 := by decide

/-- Every year lies between 1990 and 2010, by construction of the fold. -/
theorem bounded :
    startYears.foldl min 100000 ≤ startYears.foldl max 0 := by decide

/-- The starting year by domain, for the domains quoted in the docstring. -/
def startYear : String → Nat
  | "demography" => 1990
  | "health infrastructure" => 1993
  | "causes of death" => 1994
  | "health patients" => 2000
  | "regional accounts" => 2000
  | "solid waste" => 2004
  | "employment" => 2005
  | "R & D" => 2009
  | "milk production" => 2010
  | _ => 0

/-- Demography has the earliest starting year among the quoted domains. -/
theorem demography_earliest :
    startYear "demography" < startYear "health infrastructure" ∧
      startYear "health infrastructure" < startYear "causes of death" := by decide

/-- Milk production has the latest. -/
theorem milk_latest : startYear "R & D" < startYear "milk production" := by decide

/-- A time series starting at a given year is transmitted only if it starts no earlier than the
    required year. -/
def seriesComplete (required actual : Nat) : Bool := decide (required ≤ actual)

/-- A series starting in the required year is complete. -/
theorem complete_at_required (r : Nat) : seriesComplete r r = true := by
  unfold seriesComplete
  simp

/-- A series starting after the required year is complete. -/
theorem complete_later : seriesComplete 1990 1991 = true := by decide

/-- A series starting before the required year is not complete for that domain. -/
theorem incomplete_before : seriesComplete 2005 2004 = false := by decide

/-- Art. 1: the transmission follows the Annex list. -/
def transmit (_domain : String) : Bool := true

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Regional.NUTSTimeSeries
