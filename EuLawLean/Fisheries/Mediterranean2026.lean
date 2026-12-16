import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities in the Mediterranean and Black Sea for 2026: Regulation (EU) 2026/266

Source: Council Regulation (EU) 2026/266 fixing for 2026 the fishing opportunities for certain
fish stocks and groups of fish stocks applicable in the Mediterranean and Black Seas, OJ L,
2026/266, 30.1.2026, CELEX 32026R0266, ELI
<https://eur-lex.europa.eu/eli/reg/2026/266/oj>, consolidated version 02026R0266-20260130,
retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the stocks and areas covered (Mediterranean and Black Sea), and other fishing
  activities including recreational fisheries where referred to.
* Art. 2: the definitions of Regulation 1380/2013 and TAC, quota, autonomous quota and
  analytical quota, FAD.
* Art. 3: the GFCM geographical subareas (GSAs) of the Mediterranean (1 to 27), the western
  Mediterranean (1, 2, 5 to 11), the Adriatic (17, 18), the Strait of Sicily (12 to 16), the
  Ionian (19 to 21), the Levant (24 to 27), the Alboran (1 to 3), the Black Sea (29).
* Art. 4: the eel closure of at least six months, of which 1 January to 31 March 2026 fixed
  and three additional months between 1 April and 30 November 2026, for eels over 12 cm.
* Art. 5: red coral authorisations and quantities (Annex II).
* Art. 6: dolphinfish fleet capacity, FADs and catches (Annex III), and recreational fishing
  from 15 August to 31 December, limited to 10 kg or five fish per person per day.
* Art. 7: demersal stocks of the western Mediterranean (effort, catches, Annex IV), without
  prejudice to exchanges, deductions and flexibility.
* Art. 8: the national compensation mechanism, with fourteen eligibility conditions (a) to
  (n), percentage increases for additional fishing days, non-cumulable within a condition,
  notification by 31 July 2026 (percentages halved if later), monthly reporting and limits.
* Art. 9 and Art. 10: hake catch limits, the 25 mm minimum carapace length of Norway lobster,
  the prohibition of twin otter gear (GSAs 8 to 11) and the scientific exemption.
* Art. 11: recording and transmission of effort data, with the Annex IV codes.
* Art. 12 and Art. 13: Adriatic small pelagics and demersal stocks (Annex V).
* Art. 14: the transmission of effort data with the Annex V codes.
* Art. 15 and Art. 16: Strait of Sicily hake and deep-water rose shrimp, and deep-water
  shrimps (Annex VI).
* Art. 17: the transmission of landings data with the Annex VI stock codes.
* Art. 18: Ionian and Levant deep-water shrimps (Annex VII).
* Art. 19: Alboran blackspot seabream (Annex VIII), with a spawning closure of at least 60
  continuous days, at least two months, between January and March 2026, and recreational
  fishing prohibited.
* Art. 20 and Art. 21: Black Sea sprat and turbot (Annex IX).
* Art. 22: at most 180 fishing days per year for turbot.
* Art. 23: turbot closure from 15 April to 15 June 2026.
* Art. 24: the allocations without prejudice to exchanges, deductions and reallocations.
* Art. 25: data transmission with the Annex IX codes.
* Art. 26: entry into force on the day following publication and application from 1 January
  to 31 December 2026.

Assumptions:
* The Annexes with the quotas are not reproduced: the limits are parameters.
* The GSAs are natural numbers, and the zones lists as given by Art. 3.
* Dates are calendar days; the two-month minimum of the spawning closure is read as 60 days.

Not modelled: the quota tables of Annexes II to IX.
-/

namespace EuLaw.Fisheries.Mediterranean2026

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fishing zones -/

/-- Art. 3(b): the Mediterranean Sea, GSAs 1 to 27. -/
def mediterranean : List Nat := (List.range 27).map (· + 1)

/-- Art. 3(c): the western Mediterranean Sea. -/
def westernMediterranean : List Nat := [1, 2, 5, 6, 7, 8, 9, 10, 11]

/-- Art. 3(d): the Adriatic Sea. -/
def adriatic : List Nat := [17, 18]

/-- Art. 3(e): the Strait of Sicily. -/
def straitOfSicily : List Nat := [12, 13, 14, 15, 16]

/-- Art. 3(f): the Ionian Sea. -/
def ionian : List Nat := [19, 20, 21]

/-- Art. 3(g): the Levant Sea. -/
def levant : List Nat := [24, 25, 26, 27]

/-- Art. 3(h): the Alboran Sea. -/
def alboran : List Nat := [1, 2, 3]

/-- Art. 3(i): the Black Sea, GSA 29. -/
def blackSea : List Nat := [29]

/-- Art. 3(b): the Mediterranean has 27 subareas. -/
theorem mediterranean_count : mediterranean.length = 27 := rfl

/-- Art. 3(c): the western Mediterranean has nine subareas. -/
theorem western_count : westernMediterranean.length = 9 := rfl

/-- Art. 3(e): the Strait of Sicily has five subareas. -/
theorem sicily_count : straitOfSicily.length = 5 := rfl

/-- A list is contained in another. -/
def subset (a b : List Nat) : Bool := a.all (fun x => b.contains x)

/-- Art. 3: GSA 3 belongs to the Alboran Sea but not to the western Mediterranean
    (Art. 3(c) lists 1, 2 and 5 to 11). -/
theorem gsa3_only_alboran : 3 ∈ alboran ∧ 3 ∉ westernMediterranean := by decide

/-- Art. 3: the Alboran Sea is not contained in the western Mediterranean. -/
theorem alboran_not_within_western : subset alboran westernMediterranean = false := by decide

/-- Art. 3: the Adriatic is part of the Mediterranean. -/
theorem adriatic_within_mediterranean : subset adriatic mediterranean = true := by decide

/-- Art. 3: the Black Sea is not part of the Mediterranean. -/
theorem black_sea_outside : subset blackSea mediterranean = false := by decide

/-! ## Art. 4: European eel -/

/-- Art. 4(2): the minimum closure, in months. -/
def minimumClosureMonths : Nat := 6

/-- Art. 4(3): the fixed closure, 1 January to 31 March 2026. -/
def fixedClosureStart : Date := ⟨2026, 1, 1⟩

/-- Art. 4(3): the end of the fixed closure. -/
def fixedClosureEnd : Date := ⟨2026, 3, 31⟩

/-- Art. 4(3): the additional three months. -/
def additionalClosureMonths : Nat := 3

/-- Art. 4(2) and (3): three fixed months plus three additional ones make the six required. -/
theorem closure_months : 3 + additionalClosureMonths = minimumClosureMonths := rfl

/-- Art. 4(2): the size limit, 12 cm. -/
def eelMinLengthCm : Nat := 12

/-- Art. 4(2): eel over 12 cm is prohibited during the closure. -/
def prohibitedEel (lengthCm : Nat) : Bool := decide (eelMinLengthCm < lengthCm)

/-- Art. 4(2): 12 cm is not prohibited. -/
theorem eel_12_allowed : prohibitedEel 12 = false := rfl

/-- Art. 4(2): 13 cm is. -/
theorem eel_13_prohibited : prohibitedEel 13 = true := rfl

/-- Art. 4(3): the window of the additional closure, 1 April to 30 November 2026. -/
def additionalWindowStart : Date := ⟨2026, 4, 1⟩

/-- Art. 4(3): the end of that window. -/
def additionalWindowEnd : Date := ⟨2026, 11, 30⟩

/-- Art. 4(3): the fixed closure precedes the window. -/
theorem fixed_before_window : fixedClosureEnd.toDays < additionalWindowStart.toDays := by decide

/-! ## Art. 6: common dolphinfish -/

/-- Art. 6(5): the recreational period starts on 15 August 2026. -/
def recreationalStart : Date := ⟨2026, 8, 15⟩

/-- Art. 6(5): and ends on 31 December 2026. -/
def recreationalEnd : Date := ⟨2026, 12, 31⟩

/-- Art. 6(5): the daily limits, 10 kg or five fish per person. -/
def recreationalAllowed (kg fish : Nat) : Bool := decide (kg ≤ 10) && decide (fish ≤ 5)

/-- Art. 6(5): five fish and 10 kg are allowed. -/
theorem five_fish_ten_kg : recreationalAllowed 10 5 = true := rfl

/-- Art. 6(5): 11 kg is not. -/
theorem eleven_kg : recreationalAllowed 11 5 = false := rfl

/-- Art. 6(5): six fish are not. -/
theorem six_fish : recreationalAllowed 10 6 = false := rfl

/-! ## Art. 8: compensation mechanism -/

/-- Art. 8(1): the fourteen eligibility conditions, (a) to (n). -/
def compensationConditions : List String :=
  ["45 mm square mesh", "50 mm square mesh", "six-week closure at 100 to 500 m",
    "four-week closure in GSAs 8 to 11", "four-week closure in GSAs 1, 2, 5 to 7",
    "12-month closure on 5 % of grounds", "20 % of hake spawners", "25 % juveniles or 20 % of spawners",
    "closure below 600 m", "closure below 800 m", "low-contact doors", "highly selective gear",
    "Norway lobster closure", "permanent cessation"]

/-- Art. 8(1): fourteen conditions. -/
theorem compensation_condition_count : compensationConditions.length = 14 := rfl

/-- Art. 8(2): the percentages within one condition are not cumulative. -/
def notCumulative (a b : Bool) : Bool := !(a && b)

/-- Art. 8(2): two percentages cannot both be applied. -/
theorem percentages_not_cumulated : notCumulative true true = false := rfl

/-- Art. 8(5): a late notification halves the percentages. -/
def bonus (late : Bool) (percent : Nat) : Nat :=
  if late then percent / 2 else percent

/-- Art. 8(5): on time, the full percentage. -/
theorem on_time_full : bonus false 20 = 20 := rfl

/-- Art. 8(5): late, half of it. -/
theorem late_half : bonus true 20 = 10 := rfl

/-- Art. 8(5): halving reduces a positive percentage. -/
theorem halving_reduces (p : Nat) (h : 0 < p) : bonus true p < p := by
  show p / 2 < p
  exact Nat.div_lt_self h (by decide)

/-- Art. 8(5): the notification deadline. -/
def notificationDeadline : Date := ⟨2026, 7, 31⟩

/-! ## Arts. 9 and 10: Norway lobster and gears -/

/-- Arts. 9(3) and 10(4): the minimum carapace length of Norway lobster, in mm. -/
def norwayLobsterMinMm : Nat := 25

/-- Arts. 9(3) and 10(4): a carapace length at least 25 mm. -/
def lobsterOk (carapaceMm : Nat) : Bool := decide (norwayLobsterMinMm ≤ carapaceMm)

/-- 25 mm is enough. -/
theorem lobster_25 : lobsterOk 25 = true := rfl

/-- 24 mm is not. -/
theorem lobster_24 : lobsterOk 24 = false := rfl

/-- Art. 10(3): twin otter gear is prohibited in GSAs 8 to 11. -/
def twinOtterAllowed (prohibited : Bool) : Bool := !prohibited

/-- Twin otter gear is not allowed. -/
theorem twin_otter_prohibited : twinOtterAllowed true = false := rfl

/-- Arts. 9(4) and 10(5): the scientific investigation exemption. -/
def scientificExempt (scientificPurpose : Bool) : Bool := scientificPurpose

/-! ## Arts. 14 and 17: data transmission -/

/-- Art. 14: the effort data are transmitted with the Annex V codes. -/
def transmittedWithCodes (annexCodes : Bool) : Bool := annexCodes

/-- Art. 14: without the codes, the transmission is non-compliant. -/
theorem codes_required : transmittedWithCodes false = false := rfl

/-- Art. 17: the landings are transmitted with the Annex VI stock codes. -/
def stockCodesUsed (annexCodes : Bool) : Bool := annexCodes

/-- Art. 17: without the codes, the transmission is non-compliant. -/
theorem stock_codes_required : stockCodesUsed false = false := rfl

/-! ## Art. 19: blackspot seabream -/

/-- Art. 19(4): the spawning closure lasts at least 60 continuous days. -/
def closureDaysOk (days : Nat) : Bool := decide (60 ≤ days)

/-- At least two months (60 days) is enough. -/
theorem closure_60 : closureDaysOk 60 = true := rfl

/-- 59 days is not. -/
theorem closure_59 : closureDaysOk 59 = false := rfl

/-- Art. 19(4): the closure takes place from January to March 2026. -/
def closureWindowStart : Date := ⟨2026, 1, 1⟩

/-- Art. 19(4): the end of the window. -/
def closureWindowEnd : Date := ⟨2026, 3, 31⟩

/-- Art. 19(5): recreational fishing is prohibited. -/
def mayFish (recreational : Bool) : Bool := !recreational

/-- Art. 19(5): not for recreational fishing. -/
theorem recreational_prohibited : mayFish true = false := rfl

/-! ## Arts. 22 and 23: turbot -/

/-- Art. 22: at most 180 fishing days per year. -/
def maxFishingDays : Nat := 180

/-- Art. 22: a number of days within the limit. -/
def daysOk (days : Nat) : Bool := decide (days ≤ maxFishingDays)

/-- 180 days are allowed. -/
theorem days_180 : daysOk 180 = true := rfl

/-- 181 are not. -/
theorem days_181 : daysOk 181 = false := rfl

/-- Art. 23: the turbot closure starts on 15 April 2026. -/
def turbotClosureStart : Date := ⟨2026, 4, 15⟩

/-- Art. 23: and ends on 15 June 2026. -/
def turbotClosureEnd : Date := ⟨2026, 6, 15⟩

/-- Art. 23: the closure is ordered. -/
theorem turbot_closure_ordered : turbotClosureStart.toDays < turbotClosureEnd.toDays := by decide

/-! ## Arts. 24 and 26: allocation mechanisms and application period -/

/-- Art. 24: the allocation is without prejudice to three mechanisms. -/
def allocationMechanisms : List String :=
  ["exchanges", "deductions and reallocations", "deductions"]

/-- Art. 24: three mechanisms. -/
theorem mechanism_count : allocationMechanisms.length = 3 := rfl

/-- Art. 26: the first day of application. -/
def appliesFrom : Date := ⟨2026, 1, 1⟩

/-- Art. 26: the last day of application. -/
def appliesUntil : Date := ⟨2026, 12, 31⟩

/-- Art. 26: the turbot closure falls within the application period. -/
theorem turbot_closure_within :
    appliesFrom.toDays < turbotClosureStart.toDays ∧ turbotClosureEnd.toDays < appliesUntil.toDays :=
  by decide

/-- Art. 4 and 26: the fixed eel closure starts with the application period. -/
theorem eel_starts_with_period : appliesFrom.toDays = fixedClosureStart.toDays := rfl

/-- Art. 19 and 26: the seabream closure window falls within the application period. -/
theorem seabream_window_within :
    appliesFrom.toDays ≤ closureWindowStart.toDays ∧ closureWindowEnd.toDays ≤ appliesUntil.toDays :=
  by decide

end EuLaw.Fisheries.Mediterranean2026
