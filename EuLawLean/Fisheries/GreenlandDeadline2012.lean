import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71Periods

/-!
# Regulation (EU) No 972/2012: deadline on underutilisation of opportunities

Source: Council Regulation (EU) No 972/2012 of 16 July 2012 establishing the deadline in
the event of underutilisation of fishing opportunities under the Protocol to the Fisheries
Partnership Agreement between the European Community and the Government of Denmark and the
Home Rule Government of Greenland, OJ L 293, 23.10.2012, p. 1 (corrected by a Corrigendum,
OJ L 294, 24.10.2012, p. 9), consolidated text 02012R0972-20121026 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02012R0972-20121026>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (26 October 2012).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): where applications by the Annex date do not cover all opportunities, the
  Commission considers other Member States' applications under Art. 10 of Regulation
  1006/2008, modelled as a complement of coverage, both branches proved.
* Art. 1(2): the deadline of Art. 10(1) of Regulation 1006/2008 set at ten working days,
  with the span from a Monday (no listed holidays) proved to be fourteen calendar days.
* Art. 1(3) and Annex: nine stock-specific annual dates and both inclusive application-receipt
  cutoffs, with validity and strict chronological order proved for every positive year.
* Art. 2: entry into force on 26 October 2012, the third day after the 23 October 2012
  publication, and application from 1 January 2013, proved later.
* The corrigendum of 24 October 2012 proved to follow the original publication.

## Assumptions and readings

* The allocation year is a parameter; the nine month/day pairs are fixed by the Annex.
* Art. 1(3)(a) is read as the inclusive receipt cutoff one calendar month earlier, using
  Art. 3(2)(c) of Reg. 1182/71 by analogy backwards and no Art. 3(4) working-day roll.
  This is not a minimum full intervening interval (which would use `retroDeadline`).
* The ten-working-day response runs from the Commission's request under Art. 10(1)
  of Reg. 1006/2008, with the appropriate holidays supplied by the caller.
* The historical text is modelled; these computations do not establish applicability today.
-/

namespace EuLaw.Fisheries.GreenlandDeadline2012

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
  EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1(1): the coverage rule -/

/-- Art. 1(1): when the allocated opportunities are not covered by the Annex cutoff,
    the Commission must consider other Member States' applications (not necessarily grant them). -/
def commissionMustConsiderOtherApplications (covered : Bool) : Bool := !covered

/-- Compatibility name from the initial model; not a general ban or a grant of authorisation. -/
def otherMemberStateMayApply (covered : Bool) : Bool :=
  commissionMustConsiderOtherApplications covered

theorem not_covered_allows : otherMemberStateMayApply false = true := rfl
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-- The rule is the one of Art. 10 of Regulation 1006/2008.
-/
def authorisationArticle : Nat := 10

theorem authorisation_basis : authorisationArticle = 10 := rfl

/-! ## Art. 1(2): the deadline -/

def deadlineWorkingDays : Nat := 10

/-- With no listed holidays, ten working days from a Monday are fourteen calendar days. -/
theorem ten_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays deadlineWorkingDays =
      (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- In every case ten working days span at least ten calendar days. -/
theorem at_least_ten (s : Nat) : s + 10 ≤ addWorkingDays [] s deadlineWorkingDays :=
  le_addWorkingDays [] s 10

/-- Day number at the end of the ten-working-day reply period (Art. 1(2)). -/
def responseDeadline (hol : List Date) (request : Date) : Nat :=
  workingDaysPeriodEnd hol request deadlineWorkingDays

theorem responseDeadline_at_least_ten (hol : List Date) (request : Date) :
    request.toDays + 10 ≤ responseDeadline hol request :=
  days_le_workingDays hol request deadlineWorkingDays

theorem responseDeadline_isWorking (hol : List Date) (request : Date) :
    isWorkingDay hol (responseDeadline hol request) = true :=
  workingDaysPeriodEnd_isWorking hol request deadlineWorkingDays (by decide)

/-! ## Art. 1(3): the information dates -/

/-- One calendar month earlier, including end-of-month clamping. This is the
    inclusive application-receipt cutoff, not `retroDeadline`, which would
    exclude the first day of a complete retroactive interval.
    Caller must supply a valid date with a representable preceding month. -/
def monthBefore (d : Date) : Date := subMonths d 1

/-- January of year 1 has no preceding month in this calendar. -/
theorem monthBefore_valid {d : Date} (hd : d.Valid)
    (hprev : 1 < d.year ∨ 1 < d.month) : (monthBefore d).Valid := by
  obtain ⟨hy, hm1, hm2, hday, _⟩ := hd
  have hp := daysInMonth_pos ((d.year * 12 + (d.month - 1) - 1) / 12)
    ((d.year * 12 + (d.month - 1) - 1) % 12 + 1) (by omega) (by omega)
  simp only [monthBefore, subMonths, Date.Valid]
  refine ⟨by omega, by omega, by omega, ?_, Nat.min_le_right _ _⟩
  rw [Nat.le_min]; omega

/-- The arithmetic agrees with chronological order, not just raw fields. -/
theorem monthBefore_earlier {d : Date} (hd : d.Valid)
    (hprev : 1 < d.year ∨ 1 < d.month) : monthBefore d < d := by
  apply Date.toDays_lt_of_key_lt (monthBefore_valid hd hprev) hd
  have hmin : (monthBefore d).day ≤ d.day := Nat.min_le_left _ _
  obtain ⟨hy, hm1, hm2, hday, hmax⟩ := hd
  have hlim := daysInMonth_le d.year d.month
  simp only [monthBefore, subMonths, Date.key] at hmin ⊢
  omega

/-- A non-January date uses the same year, the preceding month and the
    smaller of the original day and the preceding month's length. -/
theorem monthBefore_same_year {d : Date} (hm1 : 2 ≤ d.month) (hm2 : d.month ≤ 12) :
    monthBefore d =
      ⟨d.year, d.month - 1, min d.day (daysInMonth d.year (d.month - 1))⟩ := by
  have ey : (d.year * 12 + (d.month - 1) - 1) / 12 = d.year := by omega
  have em : (d.year * 12 + (d.month - 1) - 1) % 12 + 1 = d.month - 1 := by omega
  simp only [monthBefore, subMonths, ey, em]

/-- January crosses into December of the previous representable year. -/
theorem monthBefore_january (y day : Nat) (hy : 2 ≤ y) :
    monthBefore ⟨y, 1, day⟩ = ⟨y - 1, 12, min day 31⟩ := by
  have ey : (y * 12 + (1 - 1) - 1) / 12 = y - 1 := by omega
  have em : (y * 12 + (1 - 1) - 1) % 12 + 1 = 12 := by omega
  simp only [monthBefore, subMonths, ey, em] <;> rfl

/-- 31 March clamps to the actual Gregorian February length. -/
theorem monthBefore_march31 (y : Nat) :
    monthBefore ⟨y, 3, 31⟩ = ⟨y, 2, if isLeapYear y then 29 else 28⟩ := by
  rw [monthBefore_same_year (d := ⟨y, 3, 31⟩) (by show (2:Nat) ≤ 3; decide) (by show (3:Nat) ≤ 12; decide)] <;>
    cases h : isLeapYear y <;> simp [daysInMonth, h]

/-- The old round trip is only valid when the earlier month contains the
    original day. In particular it is not valid for cod on 31 October. -/
theorem monthBefore_addMonths_of_day_fits {d : Date} (hd : d.Valid)
    (hprev : 1 < d.year ∨ 1 < d.month)
    (hfit : d.day ≤ daysInMonth (monthBefore d).year (monthBefore d).month) :
    (monthBefore d).addMonths 1 = d := by
  obtain ⟨hy, hm1, hm2, hday, hmax⟩ := hd
  have hi : (monthBefore d).year * 12 + ((monthBefore d).month - 1) + 1 =
      d.year * 12 + (d.month - 1) := by
    simp only [monthBefore, subMonths]; omega
  have hday' : (monthBefore d).day = d.day := Nat.min_eq_left hfit
  have ey : (d.year * 12 + (d.month - 1)) / 12 = d.year := by omega
  have em : (d.year * 12 + (d.month - 1)) % 12 + 1 = d.month := by omega
  simp only [Date.addMonths, hi, ey, em, hday', Nat.min_eq_left hmax] <;> cases d <;> rfl

/-- The nine rows of Annex, CELEX 02012R0972-20121026.
    Species AND the geographical scope identify a row, not species alone. -/
inductive Stock where
  | northernPrawnICESXIVV
  | greenlandHalibutICESXIVV
  | atlanticHalibutICESXIVVNAFO1
  | greenlandHalibutNAFO1South68
  | northernPrawnNAFO1
  | pelagicRedfishICESXIVVNAFO1F
  | demersalRedfishICESXIVVNAFO1F
  | snowcrabNAFO1
  | codICESXIVNAFO1
  deriving DecidableEq, Repr

/-- Annex order, with one entry for each legally distinct stock. -/
def allStocks : List Stock :=
  [.northernPrawnICESXIVV, .greenlandHalibutICESXIVV,
   .atlanticHalibutICESXIVVNAFO1, .greenlandHalibutNAFO1South68,
   .northernPrawnNAFO1, .pelagicRedfishICESXIVVNAFO1F,
   .demersalRedfishICESXIVVNAFO1F, .snowcrabNAFO1, .codICESXIVNAFO1]

theorem allStocks_length : allStocks.length = 9 := rfl

theorem allStocks_complete (s : Stock) : s ∈ allStocks := by
  cases s <;> decide

theorem allStocks_nodup : allStocks.Nodup := by decide

/-- The Annex specifies recurring month/day pairs, not a particular year.
    The year is the annual allocation year (the act applies from 2013). -/
def annexDate (y : Nat) : Stock → Date
  | .northernPrawnICESXIVV => ⟨y, 8, 1⟩
  | .greenlandHalibutICESXIVV => ⟨y, 9, 15⟩
  | .atlanticHalibutICESXIVVNAFO1 => ⟨y, 9, 1⟩
  | .greenlandHalibutNAFO1South68 => ⟨y, 10, 15⟩
  | .northernPrawnNAFO1 => ⟨y, 10, 1⟩
  | .pelagicRedfishICESXIVVNAFO1F => ⟨y, 9, 1⟩
  | .demersalRedfishICESXIVVNAFO1F => ⟨y, 9, 1⟩
  | .snowcrabNAFO1 => ⟨y, 10, 1⟩
  | .codICESXIVNAFO1 => ⟨y, 10, 31⟩

/-- Two inclusive application-receipt cutoffs for the Commission's reports.
    These are not a pair of licence-approval deadlines. No working-day roll. -/
def informationDates (y : Nat) (s : Stock) : Date × Date :=
  (monthBefore (annexDate y s), annexDate y s)

theorem annexDate_valid (y : Nat) (hy : 1 ≤ y) (s : Stock) :
    (annexDate y s).Valid := by
  cases s <;> simp [annexDate, Date.Valid, daysInMonth, hy]

theorem annex_has_previous_month (y : Nat) (s : Stock) :
    1 < (annexDate y s).month := by
  cases s <;> simp [annexDate]

theorem informationDates_valid (y : Nat) (hy : 1 ≤ y) (s : Stock) :
    (informationDates y s).1.Valid ∧ (informationDates y s).2.Valid :=
  ⟨monthBefore_valid (annexDate_valid y hy s) (Or.inr (annex_has_previous_month y s)),
   annexDate_valid y hy s⟩

theorem informationDates_order (y : Nat) (hy : 1 ≤ y) (s : Stock) :
    (informationDates y s).1 < (informationDates y s).2 :=
  monthBefore_earlier (annexDate_valid y hy s) (Or.inr (annex_has_previous_month y s))

/-- Receipt on the cutoff itself is included. Supply valid civil dates. -/
abbrev receivedBy (received cutoff : Date) : Prop := received ≤ cutoff

theorem received_on_cutoff (d : Date) : receivedBy d d :=
  Nat.le_refl _

/-- All receipts included in the first report also qualify by date for the second. -/
theorem earlier_snapshot_subset (y : Nat) (hy : 1 ≤ y) (s : Stock) (r : Date)
    (h : receivedBy r (informationDates y s).1) :
    receivedBy r (informationDates y s).2 :=
  Nat.le_trans h (Nat.le_of_lt (informationDates_order y hy s))

/-- September clamping for the actual cod row, for every year. -/
theorem cod_information_dates (y : Nat) :
    informationDates y .codICESXIVNAFO1 = (⟨y, 9, 30⟩, ⟨y, 10, 31⟩) := by
  change (monthBefore ⟨y, 10, 31⟩, (⟨y, 10, 31⟩ : Date)) = _
  rw [monthBefore_same_year (d := ⟨y, 10, 31⟩) (by show (2:Nat) ≤ 10; decide) (by show (10:Nat) ≤ 12; decide)] <;> rfl

/-- Clamping is lossy: adding one month back does not recover 31 October. -/
theorem cod_not_roundtrip (y : Nat) :
    ((informationDates y .codICESXIVNAFO1).1).addMonths 1 ≠
      (informationDates y .codICESXIVNAFO1).2 := by
  rw [cod_information_dates]
  intro h
  have hd := congrArg Date.day h
  change ((⟨y, 9, 30⟩ : Date).addMonths 1).day = 31 at hd
  have hle : ((⟨y, 9, 30⟩ : Date).addMonths 1).day ≤ 30 := Nat.min_le_left _ _
  omega

/-! ## Art. 2: entry into force -/

def publication : Date := ⟨2012, 10, 23⟩

/-- Art. 2 fixes entry into force, not the end of a rollable period (Reg. 1182/71 Art. 4). -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

theorem entryIntoForce_eq : entryOn publication = ⟨2012, 10, 26⟩ := by decide

def appliesFrom : Date := ⟨2013, 1, 1⟩

theorem application_after_entry : entryOn publication < appliesFrom := by decide

/-- The corrigendum of 24 October 2012 appeared after the publication. -/
theorem corrigendum_after : publication < (⟨2012, 10, 24⟩ : Date) := by decide

end EuLaw.Fisheries.GreenlandDeadline2012
