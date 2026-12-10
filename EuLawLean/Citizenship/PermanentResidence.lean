import EuLawLean.Citizenship.Continuity
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2004/38/EC: right of permanent residence, Arts. 16, 17 and 20

Source: consolidated version 02004L0038-20110616 (see `FamilyMembers.lean` for the legal
status; these provisions are unchanged since 2004).

* Art. 16(1): Union citizens who have resided legally for a continuous period of five years in
  the host Member State have the right of permanent residence there, not subject to the
  conditions of Chapter III. Art. 16(2): the same for third-country family members who have
  legally resided with the citizen for five years.
* Art. 16(3), 16(4), 21: continuity and loss, see `Continuity.lean`.
* Art. 17(1): permanent residence before five years for (a) workers or self-employed persons
  who stop working at the pension age (or take early retirement), having worked in the host
  State for at least the preceding twelve months and resided there continuously for more than
  three years; (b) those who stop working as a result of permanent incapacity after more than
  two years of continuous residence (no residence condition if the incapacity results from an
  accident at work or an occupational disease giving a benefit from a host State institution);
  (c) frontier workers who, after three years of continuous employment and residence in the
  host State, work in another Member State while returning to the host State as a rule each day
  or at least once a week.
* Art. 17(2): the conditions of length of residence and employment in (a), and of length of
  residence in (b), do not apply if the spouse or registered partner is a national of the host
  State or lost that nationality by marriage to the worker.
* Art. 17(4): if the worker dies while working before acquiring permanent residence, the family
  members residing with him acquire it if (a) he had resided continuously for two years, or
  (b) the death resulted from an accident at work or an occupational disease, or (c) the
  surviving spouse lost the host State nationality by the marriage.
* Art. 20(1): a third-country family member entitled to permanent residence receives a
  permanent residence card within six months of the application, renewable automatically every
  10 years.

## Case law

* Lassal, C-162/09 and Dias, C-325/09: residence completed before 30 April 2006 (the
  transposition date) counts. Dates before 2006 are therefore accepted as is.
* Ziolkowski, C-424/10; Onuekwere, C-378/12: see `Continuity.lean` (interruptions).

## Model

A `History` records the arrival date, the absences and the interruptions. A 5-year period may
start on the arrival date, or again after an absence or interruption that broke continuity (on
the day of return or release). Permanent residence is held on date `d` if some such period of
five years (60 months) from a start `s` is continuous and free of interruptions, ends on or
before `d`, and no absence exceeding two consecutive years started after its acquisition and
reached its two-year mark by `d` (Art. 16(4)). A right lost under Art. 16(4) can be acquired
again by a new 5-year period.

Assumptions: an absence of more than two years that started before the acquisition date is
dealt with by Art. 16(3) (it breaks continuity) not by Art. 16(4); interruptions after the
acquisition (imprisonment) do not end the right, as Art. 16(4) says "only" (their effect on
expulsion is modelled in `Expulsion.lean`).
-/

namespace EuLaw.Citizenship.PermanentResidence

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Citizenship.Continuity

/-- Residence of five years (Art. 16(1)), in months. -/
def fiveYearsMonths : Nat := 60

/-- A person's residence history in the host Member State. -/
structure History where
  arrival : Date
  absences : List Absence := []
  interruptions : List Interruption := []
  deriving DecidableEq, Repr

namespace History

/-- Possible starts of a 5-year period: the arrival, or the day after an absence or an
    interruption ends, if not before the arrival. -/
def starts (h : History) : List Date :=
  (h.arrival :: (h.absences.map (fun a => Date.ofDays (a.lastDay.toDays + 1)) ++
    h.interruptions.map (fun i => Date.ofDays (i.lastDay.toDays + 1)))).filter
    (fun s => decide (h.arrival ≤ s))

/-- Day number at which the 5-year period from `s` is completed (permanent residence from that
    day). -/
def completion (s : Date) : Date := s.addMonths fiveYearsMonths

/-- Art. 16(1), (3) and Art. 21: five continuous years of legal residence from `s`. -/
def fiveYearsFrom (h : History) (s : Date) : Bool :=
  continuous h.absences s 5 &&
    !h.interruptions.any (fun i => i.hits s.toDays (completion s).toDays)

/-- Art. 16(4): the right acquired on `p` is lost by date `d`: an absence exceeding two
    consecutive years started on or after `p` and its two-year mark is on or before `d`. -/
def lostBy (h : History) (p d : Date) : Bool :=
  h.absences.any fun a =>
    decide (p ≤ a.firstDay) && a.exceedsTwoYears && decide (a.firstDay.addMonths 24 ≤ d)

/-- Art. 16: the person has the right of permanent residence on date `d`. -/
def hasPR (h : History) (d : Date) : Bool :=
  h.starts.any fun s => h.fiveYearsFrom s && decide (completion s ≤ d) && !h.lostBy (completion s) d

end History

/-! ## Art. 17: early permanent residence -/

/-- Art. 17(1)(a): retirement. `stop` is the date the person stops working; `workedSince` the
    start of the current period of work; `residedSince` the start of continuous residence. -/
def art17Retirement (pensionAgeOrEarlyRetirement : Bool) (workedSince residedSince stop : Date)
    (spouseHostNational : Bool) : Bool :=
  pensionAgeOrEarlyRetirement &&
    (spouseHostNational ||
      (decide (workedSince.addMonths 12 ≤ stop) && decide (residedSince.addMonths 36 < stop)))

/-- Art. 17(1)(b): permanent incapacity to work. -/
def art17Incapacity (residedSince stop : Date) (workAccidentBenefit spouseHostNational : Bool) :
    Bool :=
  workAccidentBenefit || spouseHostNational || decide (residedSince.addMonths 24 < stop)

/-- Art. 17(1)(c): frontier worker, after three years of continuous employment and residence,
    returning to the host State at least once a week. -/
def art17Frontier (employedAndResidentSince startAbroad : Date) (weeklyReturn : Bool) : Bool :=
  weeklyReturn && decide (employedAndResidentSince.addMonths 36 ≤ startAbroad)

/-- Art. 17(4): family members of a worker who dies while working. -/
def art17Death (residedSince death : Date) (workAccident spouseLostNationality : Bool) : Bool :=
  workAccident || spouseLostNationality || decide (residedSince.addMonths 24 ≤ death)

/-! ## Art. 20: permanent residence card -/

/-- Art. 20(1): the last day for issuing the permanent residence card. -/
def permanentCardDeadline (hol : List Date) (application : Date) : Date :=
  periodEndDate hol application (.months 6)

/-- Art. 20(1): renewal every 10 years. -/
def permanentCardRenewal (issue : Date) : Date := issue.addMonths 120

/-! ## Theorems -/

open History

private theorem mem_starts {h : History} {s : Date} (hs : s ∈ h.starts) :
    h.arrival ≤ s ∧ (s = h.arrival ∨ ∃ n, s = Date.ofDays n) := by
  simp only [starts, List.mem_filter, List.mem_cons, List.mem_append, List.mem_map,
    decide_eq_true_eq] at hs
  obtain ⟨hm, hle⟩ := hs
  refine ⟨hle, ?_⟩
  rcases hm with h1 | ⟨a, _, rfl⟩ | ⟨i, _, rfl⟩
  · exact Or.inl h1
  · exact Or.inr ⟨_, rfl⟩
  · exact Or.inr ⟨_, rfl⟩

/-- Art. 16(1): permanent residence requires five years: nobody has it before the fifth
    anniversary of arrival. -/
theorem hasPR_five_years {h : History} (ha : h.arrival.Valid) {d : Date}
    (hpr : h.hasPR d = true) : h.arrival.addMonths 60 ≤ d := by
  simp only [hasPR, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq] at hpr
  obtain ⟨s, hs, ⟨_, hc⟩, _⟩ := hpr
  obtain ⟨hle, hv⟩ := mem_starts hs
  have hsv : s.Valid := by
    rcases hv with rfl | ⟨n, rfl⟩
    · exact ha
    · exact Date.ofDays_valid n
  exact Nat.le_trans (Date.addMonths_mono ha hsv hle 60) hc

/-- Art. 16(4): once acquired, the right is lost only through an absence exceeding two
    consecutive years. -/
theorem hasPR_lost_only_by_long_absence {h : History} {d d' : Date} (hd : d ≤ d')
    (hpr : h.hasPR d = true) (hlost : h.hasPR d' = false) :
    ∃ a ∈ h.absences, a.exceedsTwoYears = true := by
  simp only [hasPR, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at hpr
  obtain ⟨s, hs, ⟨hf, hc⟩, _⟩ := hpr
  have : h.lostBy (completion s) d' = true := by
    cases hl : h.lostBy (completion s) d'
    · have : h.hasPR d' = true := by
        simp only [hasPR, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨s, hs, ⟨hf, Nat.le_trans hc hd⟩, by simp [hl]⟩
      rw [this] at hlost; cases hlost
    · rfl
  simp only [lostBy, List.any_eq_true, Bool.and_eq_true] at this
  obtain ⟨a, ha, ⟨_, h2⟩, _⟩ := this
  exact ⟨a, ha, h2⟩

/-- Without any absence, permanent residence is never lost: it persists at every later date. -/
theorem hasPR_mono_of_no_absences {h : History} (hn : h.absences = []) {d d' : Date}
    (hd : d ≤ d') (hpr : h.hasPR d = true) : h.hasPR d' = true := by
  cases hl : h.hasPR d' with
  | true => rfl
  | false =>
    obtain ⟨a, ha, _⟩ := hasPR_lost_only_by_long_absence hd hpr hl
    rw [hn] at ha; cases ha

/-- Art. 16(1): five years of residence without any absence or interruption give permanent
    residence on the fifth anniversary of arrival. -/
theorem hasPR_of_clean_history (arrival : Date) :
    (History.mk arrival [] []).hasPR (arrival.addMonths 60) = true := by
  have hs : (History.mk arrival [] []).starts = [arrival] := by
    simp only [starts, List.map_nil, List.append_nil, List.filter_cons, List.filter_nil]
    have hd : decide (arrival ≤ arrival) = true := decide_eq_true (Nat.le_refl arrival.toDays)
    rw [hd]; rfl
  have hf : (History.mk arrival [] []).fiveYearsFrom arrival = true := by
    simp [fiveYearsFrom, continuous_nil]
  have hc : decide (completion arrival ≤ arrival.addMonths 60) = true :=
    decide_eq_true (Nat.le_refl _)
  have hl : (History.mk arrival [] []).lostBy (completion arrival) (arrival.addMonths 60)
      = false := rfl
  simp only [hasPR, hs, List.any_cons, List.any_nil, hf, hc, hl]
  rfl

/-- Art. 17(2): a worker whose spouse is a national of the host State, retiring at the pension
    age, acquires permanent residence whatever the length of residence and employment. -/
theorem art17Retirement_spouse (w r s : Date) :
    art17Retirement true w r s true = true := by
  simp [art17Retirement]

/-- Art. 17(1)(b): an accident at work removes every residence condition. -/
theorem art17Incapacity_accident (r s : Date) (b : Bool) :
    art17Incapacity r s true b = true := by
  simp [art17Incapacity]

end EuLaw.Citizenship.PermanentResidence
