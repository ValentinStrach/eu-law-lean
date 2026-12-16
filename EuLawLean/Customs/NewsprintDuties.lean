import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous duty rates for newsprint: Council Regulation (EC) No 1644/95

Source: Council Regulation (EC) No 1644/95 of 27 June 1995 laying down the autonomous rates
of duty to be applied to newsprint, in rolls or sheets falling within CN codes 4801 00 10
and 4801 00 90, OJ L 156, 7.7.1995, p. 1, ELI
<http://data.europa.eu/eli/reg/1995/1644/oj>, retrieved from CELLAR (the CELEX text of
this act carries version 31995R1644; the consolidated id is not resolvable).

Checked figures and rules:
* Art. 1: the autonomous rates for CN 4801 00 10 and 4801 00 90 are those of the Annex.
* Art. 2: entry into force on the day following publication.
* Art. 3: the autonomous rates apply until the Council decides by qualified majority that
  the GATT 1994 Art. XXIV(6) negotiations with Canada have ended.
* Annex: for CN 4801 00 10, in tenths of a percent, the rates 4,5 in 1995 and 1996, then
  4,0 in 1997, 3,5 in 1998, 2,5 in 1999, 1,5 in 2000, 0,5 in 2001 and 0,0 in 2002. For
  CN 4801 00 90, the text read carries 6,5, 5,5 and 4,5 for 1995, 1996 and 1997, the table
  continuing beyond what the retrieved text shows.

Assumptions: rates in tenths of a percent. Not modelled: the remainder of the second
CN code's schedule, which the retrieved text truncates.
-/

namespace EuLaw.Customs.NewsprintDuties

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two CN codes (Art. 1) -/

/-- Art. 1: the two CN codes. -/
def cnCodes : List String := ["4801 00 10", "4801 00 90"]

/-- Art. 1: two codes. -/
theorem code_count : cnCodes.length = 2 := rfl

/-- Art. 1: the first code is the newsprint of additional note 1 to Chapter 48. -/
def firstCode : String := "4801 00 10"

/-- Art. 1: membership of the first code. -/
theorem first_listed : cnCodes.contains firstCode = true := by decide

/-! ## The first schedule (Annex) -/

/-- The rates of CN 4801 00 10 in tenths of a percent, 1995 to 2002. -/
def schedule1 : List Nat := [45, 45, 40, 35, 25, 15, 5, 0]

/-- Eight yearly rates. -/
theorem schedule1_length : schedule1.length = 8 := rfl

/-- The rates never increase from one year to the next. -/
theorem schedule1_nonIncreasing :
    (schedule1.zip schedule1.tail).all (fun p => decide (p.2 ≤ p.1)) = true := by decide

/-- The rate is zero in 2002. -/
theorem schedule1_zero : schedule1[7]? = some 0 := by decide

/-- The first year's rate, 4,5 %. -/
theorem schedule1_first : schedule1[0]? = some 45 := by decide

/-- The rate of 1997 is 4,0 %. -/
theorem schedule1_1997 : schedule1[2]? = some 40 := by decide

/-! ## The second schedule (Annex, as far as the text goes) -/

/-- The rates of CN 4801 00 90 read in the text, in tenths. -/
def schedule2Prefix : List Nat := [65, 55, 45]

/-- Three values read. -/
theorem schedule2_read : schedule2Prefix.length = 3 := rfl

/-- They decrease. -/
theorem schedule2_nonIncreasing :
    (schedule2Prefix.zip schedule2Prefix.tail).all (fun p => decide (p.2 ≤ p.1)) = true := by
  decide

/-- In 1995 the second type bears a higher duty than the first, 6,5 against 4,5. -/
theorem second_higher :
    schedule1[0]? = some 45 ∧ schedule2Prefix[0]? = some 65 := ⟨by decide, by decide⟩

/-! ## Duration (Art. 3) -/

/-- Art. 3: the rates apply until the Council decides that the negotiations have
    ended. -/
def ratesStillApply (councilDecided : Bool) : Bool := !councilDecided

/-- Art. 3: before the decision, they apply. -/
theorem applies_before : ratesStillApply false = true := rfl

/-- Art. 3: after it, they no longer do. -/
theorem ended_after_decision : ratesStillApply true = false := rfl

/-- Art. 3: the Council decides by qualified majority. -/
def councilMajority : String := "qualified majority"

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry on the day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 2: the rule is one day after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

end EuLaw.Customs.NewsprintDuties
