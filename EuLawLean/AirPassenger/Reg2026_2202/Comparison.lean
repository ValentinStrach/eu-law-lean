import EuLawLean.AirPassenger.Reg261.Care
import EuLawLean.AirPassenger.Reg261.Rerouting
import EuLawLean.AirPassenger.Reg261.Downgrading
import EuLawLean.AirPassenger.Reg261.Extraordinary
import EuLawLean.AirPassenger.Reg2026_2202.Care
import EuLawLean.AirPassenger.Reg2026_2202.Rerouting
import EuLawLean.AirPassenger.Reg2026_2202.Downgrading
import EuLawLean.AirPassenger.Reg2026_2202.Extraordinary
import EuLawLean.AirPassenger.Reg2026_2202.Tests

/-!
# Care, rerouting, downgrading and extraordinary circumstances: 261/2004 against 2026/2202

Theorems on what Regulation (EU) 2026/2202 changes, stated against the model of the original
Regulation (EC) No 261/2004 in `Reg261/` (`Care.lean`, `Rerouting.lean`, `Downgrading.lean`,
`Extraordinary.lean`). The compensation amounts and thresholds are compared in `Regime.lean`.

What changes (article numbers of Regulation 261/2004 as amended):

| Topic | 261/2004 | as amended by 2026/2202 |
|---|---|---|
| Care for a delay | from 2, 3 or 4 h at departure by distance (old Art. 6(1)) | refreshments every 2 h, meal after 3 h, any distance (Arts. 6(2), 9(1)) |
| Meals | "in a reasonable relation to the waiting time" (old Art. 9(1)(a)) | meal after 3 h, then every 5 h, at most 3 a day (Art. 9(1)(b)) |
| Hotel in extraordinary circumstances | no limit (C-12/11 *McDonagh*) | carrier may cap at 3 nights (Art. 9(6)), except passengers with specific needs (Art. 11(10)) |
| Ticket refund | within 7 days (old Art. 8(1)(a)) | within 7 calendar days of the choice, 30 if the airport contingency plan is active (Art. 8(1)); 7 days of the denied boarding (Art. 4(4)) |
| Self-rerouting | no right | after 3 h without a comparable offer, reimbursed up to 400 % of the ticket within 14 days (Art. 8(3)) |
| Missed connection | no specific rule | refund also owed if no rerouting within 5 h (Art. 6b(2)) |
| Downgrading | 30/50/75 % of the ticket price within 7 days (old Art. 10(2)) | same percentages of the flight price, "at least", within 14 days (Art. 10(2)-(4)) |
| Extraordinary circumstances | case law only (old Art. 5(3), recital 14) | definition (Art. 2(r)), non-exhaustive Annex, explicit direct causal link (Art. 6c) |

The other agent's model of 261/2004 expresses care for a delay with the departure delay `d` of
`Reg261.Event.delay d a nextDay`; the amended model takes the waiting time from the scheduled
departure, which for a delay is the same number. Neither model of 261/2004 counts hotel nights
(`Reg261.Care.hotel` is a Boolean with no limit, per *McDonagh*); `old261HotelNights` below
makes that explicit. The downgrading deadline of 261/2004 is only in a docstring of
`Reg261/Downgrading.lean`, so `old261DowngradeDays` restates it from old Art. 10(2).
-/

namespace EuLaw.AirPassenger.Reg2026_2202.Comparison

open EuLaw.AirPassenger

/-- Old Art. 9(1)(b) with *McDonagh*: every night the stay requires, whatever the cause. -/
def old261HotelNights (nightsNeeded : Nat) : Nat := nightsNeeded

/-- Old Art. 10(2): "within seven days". -/
def old261DowngradeDays : Nat := 7

/-- Old Art. 8 has no self-rerouting: a passenger who books their own flight has no right under
    Art. 8 to be reimbursed for it (only, possibly, under national law). -/
def old261SelfRerouteReimbursement (_expenses _ticketPrice : Euros) : Euros := 0

/-- Care case for a plain delay under the amended text. -/
def delayCase (d : Minutes) : CareCase := { trigger := .delay, waiting := d }

/-! ## Care thresholds -/

/-- Under 261/2004 care for a delay starts at 2 hours at the earliest; under 2026/2202 the first
    refreshment is due at 2 hours whatever the distance. So whenever the old text gave meals and
    refreshments for a delay, the new one gives at least one refreshment. -/
theorem new_care_no_later (f : Flight) (d a : Minutes) (n : Bool)
    (h : (Reg261.care f (.delay d a n)).meals = true) :
    1 ≤ (care (delayCase d)).refreshments := by
  have hd : Reg261.art6Threshold f ≤ d := by
    simp only [Reg261.care, Reg261.Care.of, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2
  have ht : hours 2 ≤ Reg261.art6Threshold f := by
    rcases Reg261.art6Threshold_values f with h | h | h <;> rw [h] <;> decide
  simp only [care, delayCase, refreshmentsDue, Bool.false_eq_true, ite_false, Bool.not_false,
    ite_true]
  unfold hours Minutes at *
  have : 1 ≤ d / (60 * 2) := (Nat.le_div_iff_mul_le (by decide)).2 (by omega)
  omega

/-- Frankfurt to New York (about 6 200 km), 3 hours late at departure: no care under old
    Art. 6(1)(c) (4 hours), a refreshment and a meal under amended Art. 9(1). -/
theorem longHaul_three_hours :
    (Reg261.care Tests.frankfurtNewYork (.delay 180 180 false)).meals = false ∧
      (care (delayCase 180)).refreshments = 1 ∧ (care (delayCase 180)).meals = 1 := by
  decide

/-- Paris to Athens (about 2 100 km), 2h30 late: nothing under old Art. 6(1)(b) (3 hours), a
    refreshment under the amended text. -/
theorem mediumHaul_two_and_a_half_hours :
    (Reg261.care Tests.parisAthens (.delay 150 150 false)).meals = false ∧
      (care (delayCase 150)).refreshments = 1 := by
  decide

/-- Paris to Rome (about 1 100 km), 1h59 late: nothing under either text (no refreshment before
    two hours), but internet access and two calls are now owed at once. -/
theorem shortHaul_just_under_two_hours :
    (Reg261.care Tests.parisRome (.delay 119 119 false)).communication = false ∧
      (care (delayCase 119)).refreshments = 0 ∧ (care (delayCase 119)).communication = true := by
  decide

/-! ## Hotel nights in extraordinary circumstances -/

/-- The amended text never gives more hotel nights than the old one. -/
theorem hotel_never_more (c : CareCase) :
    (care c).hotelNights ≤ old261HotelNights c.nightsNeeded := by
  unfold care hotelNightsDue old261HotelNights
  split
  · exact Nat.zero_le _
  · simp only; split <;> omega

/-- It gives fewer exactly when the carrier proves extraordinary circumstances (Art. 9(6)), the
    passenger has no specific needs (Art. 11(10)), and more than three nights are needed. -/
theorem hotel_fewer_iff (c : CareCase) (ho : c.optedOut = false) :
    (care c).hotelNights < old261HotelNights c.nightsNeeded ↔
      defenceHolds c.defence = true ∧ c.specificNeeds = false ∧ 3 < c.nightsNeeded := by
  simp only [care, ho, hotelNightsDue, hotelCapApplies, hotelCap, old261HotelNights,
    Bool.false_eq_true, ite_false, Bool.and_eq_true, Bool.not_eq_true']
  constructor
  · intro h
    split at h
    · rename_i hc; exact ⟨hc.1, hc.2, by omega⟩
    · omega
  · rintro ⟨h1, h2, h3⟩
    rw [ite_eq_left ⟨h1, h2⟩]
    omega

/-- Eyjafjallajokull again: six nights stranded by an ash cloud (the facts of *McDonagh*, which
    were a week): six nights under 261/2004, three under 2026/2202, six with an infant. -/
theorem ash_cloud_six_nights :
    old261HotelNights Tests.ashLisbon.nightsNeeded = 6 ∧
      (care Tests.ashLisbon).hotelNights = 3 ∧
      (care { Tests.ashLisbon with specificNeeds := true }).hotelNights = 6 := by
  decide

/-- Under 261/2004 the cause never changes care (*McDonagh*); under 2026/2202 it changes only the
    hotel nights, never refreshments, meals or communication. -/
theorem cause_effect_on_care (f : Flight) (ev : Reg261.Event) (c : Option Reg261.Cause) (r : Bool)
    (cc : CareCase) (d : Option Defence) :
    (Reg261.assess f ev c r).care = Reg261.care f ev ∧
      (care { cc with defence := d }).refreshments = (care cc).refreshments ∧
      (care { cc with defence := d }).meals = (care cc).meals ∧
      (care { cc with defence := d }).communication = (care cc).communication :=
  ⟨rfl, defence_keeps_basic_care cc d⟩

/-! ## Reimbursement and rerouting -/

/-- The five-hour delay threshold for a refund is unchanged (old Art. 6(1)(iii), new Art. 6(3)). -/
theorem refund_threshold_unchanged :
    Reg261.article8DelayThreshold = reimbursementThreshold := rfl

/-- For an in-scope delayed flight, the old and new texts offer a refund for the same departure
    delays. -/
theorem delay_refund_same (f : Flight) (hs : Reg261.inScope f = true) (d a : Minutes) (n : Bool) :
    (Reg261.article8Options f (.delay d a n)).contains .reimbursement =
      reimbursementOffered (.delay d) := by
  simp only [Reg261.article8Options, hs, Bool.true_and, reimbursementOffered]
  split <;> simp_all [Reg261.article8DelayThreshold, reimbursementThreshold]

/-- The refund deadline is seven days in both texts, but the amended text lets it stretch to 30
    days when the airport contingency plan is activated (Art. 8(1), second subparagraph). -/
theorem refund_days :
    Reg261.reimbursementDays = reimbursementDays .cancellation false ∧
      reimbursementDays .cancellation true = 30 ∧
      reimbursementDays .deniedBoarding true = Reg261.reimbursementDays := by
  decide

/-- Self-rerouting is new: nothing under 261/2004, up to 400 % of the ticket under 2026/2202.
    A 120 euro ticket and a 650 euro replacement: 0 before, 480 after. -/
theorem self_reroute_new :
    old261SelfRerouteReimbursement 650 120 = 0 ∧ selfRerouteReimbursement 650 120 = 480 := by
  decide

/-- The new self-rerouting right is never worth less than the (absent) old one, and never more
    than four times the ticket. -/
theorem self_reroute_bounds (e p : Euros) :
    old261SelfRerouteReimbursement e p ≤ selfRerouteReimbursement e p ∧
      selfRerouteReimbursement e p ≤ 4 * p :=
  ⟨Nat.zero_le _, selfReroute_le_cap e p⟩

/-! ## Downgrading -/

/-- The percentages of Art. 10(2) are unchanged. -/
theorem downgrade_percent_unchanged (d : Downgrade) :
    Reg261.downgradePercent d.flight d.frenchOutermost = downgradePercent d := rfl

/-- The deadline doubles, from seven days to fourteen calendar days. -/
theorem downgrade_deadline : old261DowngradeDays = 7 ∧ downgradeDays = 14 := ⟨rfl, rfl⟩

/-! ## Extraordinary circumstances -/

/-- The causes classified by the Court of Justice under 261/2004, as events under the amended
    text. The previous-rotation case is handled by `previousRotationToNew`. -/
def causeToNew : Reg261.Cause → Option Event
  | .technicalProblem => some (.other false false)
  | .hiddenManufacturingDefect => some (.annex .hiddenDefect)
  | .sabotageOrTerrorism => some (.annex .sabotageOrTerrorism)
  | .birdStrike => some (.annex (.thirdPartyDamage false))
  | .wildcatStrike => some (.other false false)
  | .ownStaffUnionStrike => some (.annex (.carrierStrike false))
  | .runwayFuelSpill fromCarrier => some (.annex (.contaminatedRunway fromCarrier))
  | .fuelSupplyFailure airport => some (.annex (.refuellingBreakdown false airport))
  | .unrulyPassenger contributed => some (.annex (.unrulyPassenger contributed))
  | .runwayDebrisTyreDamage => some (.annex (.thirdPartyDamage false))
  | .volcanicAirspaceClosure => some (.annex .naturalDisaster)
  | .previousRotation _ _ => none

/-- The Annex codifies the case law: for every cause the Court classified (other than the
    previous-rotation rule), the amended text gives the same answer when the event makes the
    flight unsafe. -/
theorem annex_codifies_case_law (c : Reg261.Cause) (e : Event) (h : causeToNew c = some e) :
    isExtraordinary ⟨e, true⟩ = c.isExtraordinary := by
  cases c <;> simp [causeToNew] at h <;> subst h <;>
    simp [isExtraordinary, AnnexEvent.provisoMet, AnnexEvent.requiresSafetyImpact,
      Reg261.Cause.isExtraordinary]

/-- New: weather that does not make the flight unsafe is not extraordinary (Annex (1)(c)
    requires incompatibility with safe operation). -/
theorem weather_needs_safety_impact :
    isExtraordinary ⟨.annex .meteorological, false⟩ = false := rfl

/-- New: a strike of the carrier's own staff is extraordinary when it originates from demands
    that only public authorities can satisfy (Annex (3)(h)), e.g. against a pension reform;
    under *Airhelp v SAS* a strike of the carrier's own staff was not. -/
theorem political_own_staff_strike :
    Reg261.Cause.isExtraordinary .ownStaffUnionStrike = false ∧
      isExtraordinary ⟨.annex (.carrierStrike true), false⟩ = true := by
  decide

/-- The direct causal link, required by the Court only for a previous rotation (*LE v TAP*), is
    now a condition of every defence (Art. 6c(2)). -/
theorem causal_link_always_required (c : Circumstance) (r : Bool) :
    Defence.holds ⟨c, false, r⟩ = false := by
  simp [Defence.holds]

end EuLaw.AirPassenger.Reg2026_2202.Comparison
