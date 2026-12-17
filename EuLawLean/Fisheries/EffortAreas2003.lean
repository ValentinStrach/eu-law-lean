import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Management of the fishing effort in certain Community fishing areas: Council
Regulation (EC) No 1954/2003

Source: Council Regulation (EC) No 1954/2003 of 4 November 2003 on the management of the
fishing effort relating to certain Community fishing areas and resources, OJ L 289,
7.11.2003, p. 1, ELI <http://data.europa.eu/eli/reg/2003/1954/oj>, consolidated version
02003R1954-20140101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the areas, the ICES areas V, VI, VII, VIII, IX and X and the CECAF divisions
  34.1.1, 34.1.2 and 34.2.0, so 6 plus 3.
* Art. 2(b): fishing effort is the product of the capacity and the activity.
* Art. 3(1): the vessels of 15 metres or more, the reference period 1998 to 2002, the
  effort in kW, excluding deep-sea stocks (Regulation 2347/2002) and scallop, edible crab
  and spider crab fisheries.
* Art. 3(4): the Commission's report by 31 December 2006.
* Art. 4: the vessels of 15 metres or less, and of 10 metres or less for the area of
  Art. 6.
* Art. 6(1): the biologically sensitive area west and south-west of Ireland, with a
  specific regime for vessels of 10 metres or more.
* Art. 9: Member States may limit activities by gear, season or part of an area.
* Art. 10(1): Member States notify by 30 November 2003.
* Art. 11(1): the Commission proposes by 29 February 2004.
* Art. 11(2): the Council decides by 31 May 2004.
* Art. 11(3): if the Council fails, the Commission adopts by 31 July 2004.
* Art. 12(1): the Commission decides on an adjustment request within one month.

Assumptions: effort in kW-days. Not modelled: the Annex and the detailed area definitions.
-/

namespace EuLaw.Fisheries.EffortAreas2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Areas and effort (Arts. 1 and 2) -/

/-- Art. 1: the six ICES areas. -/
def icesAreas : List String := ["V", "VI", "VII", "VIII", "IX", "X"]

/-- Art. 1: the three CECAF divisions. -/
def cecafDivisions : List String := ["34.1.1", "34.1.2", "34.2.0"]

/-- Six ICES areas. -/
theorem ices_count : icesAreas.length = 6 := rfl

/-- Three CECAF divisions. -/
theorem cecaf_count : cecafDivisions.length = 3 := rfl

/-- Nine areas in all. -/
theorem total_areas : icesAreas.length + cecafDivisions.length = 9 := by decide

/-- Art. 2(b): effort is capacity times activity. -/
def effort (kilowatts days : Nat) : Nat := kilowatts * days

/-- One more day adds the capacity. -/
theorem one_more_day (kw d : Nat) : effort kw (d + 1) = effort kw d + kw := by
  unfold effort
  rw [Nat.mul_succ]

/-- The effort of a group is the sum of the members' efforts. -/
theorem group_sum : effort 100 10 + effort 50 10 = effort 150 10 := by decide

/-! ## Reference period and thresholds (Arts. 3, 4 and 6) -/

/-- The reference period 1998 to 2002 spans five years. -/
theorem reference_years : 2002 - 1998 + 1 = 5 := by decide

/-- Art. 3(1): the 15-metre threshold. -/
def atLeast15 (metres : Nat) : Bool := decide (15 ≤ metres)

/-- Exactly 15 metres is covered. -/
theorem at_15 : atLeast15 15 = true := by decide

/-- 14 are not. -/
theorem at_14 : atLeast15 14 = false := by decide

/-- Art. 6: the sensitive area's 10-metre threshold is lower. -/
def atLeast10 (metres : Nat) : Bool := decide (10 ≤ metres)

/-- The Art. 6 threshold admits vessels the Art. 3 one excludes: a 12-metre vessel is in the first, not in the second. -/
theorem sensitive_wider :
    atLeast10 12 = true ∧ atLeast15 12 = false := by decide

/-- The two thresholds differ by five metres. -/
theorem thresholds_gap : 15 - 10 = 5 := by decide

/-! ## The three excluded fisheries (Art. 3(1)) -/

/-- The three excluded shellfish fisheries. -/
def excludedShellfish : List String := ["scallops", "edible crab", "spider crab"]

/-- Three. -/
theorem shellfish_count : excludedShellfish.length = 3 := rfl

/-- Whether a fishery is excluded. -/
def excluded (fishery : String) : Bool := excludedShellfish.contains fishery

/-- The scallop fishery is excluded. -/
theorem scallop_excluded : excluded "scallops" = true := by decide

/-- The herring fishery is not. -/
theorem herring_not : excluded "herring" = false := by decide

/-! ## The deadline chain (Arts. 10 and 11) -/

/-- The four dates in order: notification, proposal, Council decision, Commission
    fallback. -/
def deadlineChain : List Date :=
  [⟨2003, 11, 30⟩, ⟨2004, 2, 29⟩, ⟨2004, 5, 31⟩, ⟨2004, 7, 31⟩]

/-- Each date precedes the next. -/
theorem chain_ordered :
    ((deadlineChain.zip deadlineChain.tail).all (fun p => decide (p.1.toDays < p.2.toDays))) =
      true := by decide

/-- The proposal date, 29 February 2004, exists because 2004 is a leap year. -/
theorem leap_day : (⟨2004, 2, 29⟩ : Date).toDays + 1 = (⟨2004, 3, 1⟩ : Date).toDays := by
  decide

/-- The same day does not exist in 2003: 28 February is followed by 1 March. -/
theorem not_leap_2003 : (⟨2003, 2, 28⟩ : Date).toDays + 1 = (⟨2003, 3, 1⟩ : Date).toDays := by
  decide

/-- The Council's deadline is three months after the proposal. -/
theorem council_three_months : (⟨2004, 2, 29⟩ : Date).addMonths 3 = ⟨2004, 5, 29⟩ := by decide

/-- The Council's actual deadline, 31 May, is two days later than three months. -/
theorem council_later :
    ((⟨2004, 2, 29⟩ : Date).addMonths 3).toDays < (⟨2004, 5, 31⟩ : Date).toDays := by
  decide

/-- The Commission's fallback is two months after the Council's deadline. -/
theorem fallback_two_months : (⟨2004, 5, 31⟩ : Date).addMonths 2 = ⟨2004, 7, 31⟩ := by decide

/-! ## The adjustment request and the report (Arts. 3 and 12) -/

/-- Art. 12: the Commission decides within one month of an adjustment request. -/
def adjustmentDeadline (request : Date) : Date := request.addMonths 1

/-- A request of 15 January 2005 is decided by 15 February 2005. -/
theorem adjustment_example : adjustmentDeadline ⟨2005, 1, 15⟩ = ⟨2005, 2, 15⟩ := by decide

/-- Art. 3(4): the report by 31 December 2006, after the whole decision chain. -/
theorem report_after_chain :
    (⟨2004, 7, 31⟩ : Date).toDays < (⟨2006, 12, 31⟩ : Date).toDays := by decide

/-! ## Art. 7: lists of vessels -/

/-- Art. 7(2): a vessel may replace another on the list only if total effort in the area and
    fishery does not increase. -/
def replacementAllowed (effortBefore effortAfter : Nat) : Bool := decide (effortAfter ≤ effortBefore)

theorem same_effort_replacement : replacementAllowed (effort 500 100) (effort 400 125) = true := by
  decide

theorem bigger_replacement : replacementAllowed (effort 500 100) (effort 600 100) = false := by decide

/-! ## Art. 8: regulation of fishing effort -/

/-- Art. 8(1): regulation is needed when free access for listed vessels would exceed the
    allocated effort. -/
def regulationNeeded (freeAccessEffort allocated : Nat) : Bool := decide (allocated < freeAccessEffort)

theorem within_allocation : regulationNeeded 900 1000 = false := by decide

theorem over_allocation : regulationNeeded 1001 1000 = true := by decide

/-- Art. 8(3): a special fishing permit under Regulation 1627/94 is required. -/
def mayFish (listed specialPermit : Bool) : Bool := listed && specialPermit

/-! ## Art. 13: control provisions -/

/-- Art. 13: Title IIA of Regulation 2847/93 applies in full in the Art. 6(1) area; elsewhere,
    Arts. 19a(3), 19b, 19c, 19d and 19e(3) are exempted. -/
def exemptedElsewhere : List String := ["19a(3)", "19b", "19c", "19d", "19e(3)"]

def titleIIAApplies (inArt61Area : Bool) (article : String) : Bool :=
  inArt61Area || !exemptedElsewhere.contains article

theorem full_in_art61_area : titleIIAApplies true "19b" = true := by decide

theorem exempt_elsewhere : titleIIAApplies false "19b" = false := by decide

theorem recording_elsewhere : titleIIAApplies false "19g" = true := by decide

/-! ## Art. 14: amendments to Regulation 2847/93 -/

/-- Art. 14: Art. 19a(2) as replaced: no fishing in an area concerned without the flag State's
    authorisation. -/
def mayFishArea (flagAuthorised : Bool) : Bool := flagAuthorised

/-! ## Art. 15: repeal -/

/-- Art. 15(1): Regulations 685/95 and 2027/95 are repealed at the earlier of the entry into force
    of the Art. 11 Regulation and 1 August 2004. -/
def repealDate (art11Entry : Date) : Date :=
  if art11Entry < ⟨2004, 8, 1⟩ then art11Entry else ⟨2004, 8, 1⟩

theorem early_art11 : repealDate ⟨2004, 5, 1⟩ = ⟨2004, 5, 1⟩ := by decide

theorem late_art11 : repealDate ⟨2004, 10, 1⟩ = ⟨2004, 8, 1⟩ := by decide

/-! ## Art. 16: entry into force -/

/-- OJ L 289 of 7 November 2003. -/
def publication : Date := ⟨2003, 11, 7⟩

/-- Art. 16: the seventh day following publication. -/
def entryDate : Date := publication.addDays 7

theorem entry_eq : entryDate = ⟨2003, 11, 14⟩ := by decide

end EuLaw.Fisheries.EffortAreas2003
