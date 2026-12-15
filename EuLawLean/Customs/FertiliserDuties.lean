import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Customs duties on fertilisers and agricultural goods from Russia and Belarus:
Regulation (EU) 2025/1227

Source: Regulation (EU) 2025/1227 of the European Parliament and of the Council of 17 June
2025 on the modification of customs duties applicable to imports of certain goods originating
in or exported from the Russian Federation and the Republic of Belarus, OJ L, 20.6.2025,
2025/1227, ELI <http://data.europa.eu/eli/reg/2025/1227/oj>, version 32025R1227 (no
consolidated version), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the goods of Annex I originating in or exported, directly or indirectly, from
  Russia or Belarus pay an additional 50 % ad valorem customs duty on top of the Common
  Customs Tariff rate, and are not eligible for lower import duties under tariff rate quotas.
* Art. 1(2): the goods of Annex II pay 6,5 % ad valorem plus a specific duty per tonne that
  steps up every year: 40, 60, 80 and 315 EUR per tonne for CN 3102 and 45, 70, 95 and 430 EUR
  per tonne for the CN codes 3105 20 to 3105 90, from 1 July 2025 to 30 June 2026, then year
  by year until 30 June 2028, and from 1 July 2028 for the last step.
* Art. 1(3): cumulative import volume triggers of 2,7 million tonnes (2025-2026), 1,8 million
  tonnes (2026-2027) and 0,9 million tonnes (2027-2028) make the Commission impose, within 21
  days, the last-step duty for the remaining imports of the period.
* Art. 2: Commission price monitoring of the Annex II goods for four years from 21 June 2025,
  with a possible proposal to suspend tariffs temporarily if the 2024 price levels are
  substantially exceeded.
* Art. 3: the Customs Code Committee of Regulation (EU) No 952/2013 assists the Commission;
  Art. 4(2) applies the advisory procedure of Regulation (EU) No 182/2011.
* Art. 4: entry into force on the day following publication (OJ of 20 June 2025, so 21 June
  2025); application from 20 July 2025 for the Annex I goods.

Assumptions:
- The ad valorem rates are in permille (6,5 % is 65) and basis points (50 % is 5000); the
  specific duties are euro per tonne; export "directly or indirectly" is a single flag.
- The goods lists of Annex I and the full Annex II are not modelled; the two fertiliser groups
  of Art. 1(2) are.

Not covered: the content of the Annexes beyond the CN 3102 and CN 3105 groups.
-/

namespace EuLaw.Customs.FertiliserDuties

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Annex I goods (Art. 1(1)) -/

/-- Art. 1(1): the additional duty on the Annex I goods, 50 % ad valorem in basis points. -/
def annexIAdditionalBp : Nat := 5000

/-- Art. 1(1): the Annex I goods lose any tariff-rate-quota advantage when they originate in
    or are exported from Russia or Belarus. -/
def trqEligible (annexIListed rusBel : Bool) : Bool :=
  !(annexIListed && rusBel)

/-- Art. 1(1): a listed Russian good keeps no tariff-rate-quota advantage. -/
theorem rus_listed_no_trq : trqEligible true true = false := by decide

/-- Art. 1(1): an unlisted good is unaffected by the exclusion. -/
theorem unlisted_trq : trqEligible false true = true := by decide

/-! ## Annex II fertilisers (Art. 1(2)) -/

/-- Art. 1(2): the ad valorem element of the Annex II duties, 6,5 % in permille. -/
def adValoremPermille : Nat := 65

/-- The two fertiliser groups of Art. 1(2): CN 3102, and the CN codes 3105 20, 3105 30,
    3105 40, 3105 51, 3105 59 and 3105 90. -/
inductive FertiliserGroup where
  | cn3102
  | cn3105
  deriving DecidableEq, Repr

/-- Art. 1(2)(b): the six CN 3105 codes. -/
def cn3105Codes : List String := ["3105 20", "3105 30", "3105 40", "3105 51", "3105 59", "3105 90"]

/-- Art. 1(2)(b): six codes. -/
theorem cn3105_count : cn3105Codes.length = 6 := rfl

/-- Art. 1(2)(a): CN 3102 is a group of its own, not one of the six. -/
theorem no_overlap : "3102" ∉ cn3105Codes := by decide

/-- Art. 1(2): the duty step of a date: 0 from 1 July 2025, then 1, 2 and 3 from each 1 July;
    modelled for the application window of the Regulation. -/
def dutyStep (d : Date) : Nat :=
  if d.toDays < (⟨2026, 7, 1⟩ : Date).toDays then 0
  else if d.toDays < (⟨2027, 7, 1⟩ : Date).toDays then 1
  else if d.toDays < (⟨2028, 7, 1⟩ : Date).toDays then 2
  else 3

/-- Art. 1(2)(a): specific duty per tonne for the two groups at step 0 (2025-2026): 40 and
    45 EUR. -/
def step0Duties : Nat × Nat := (40, 45)

/-- Art. 1(2)(a) and (b): the specific duty per tonne of a group at a step of Art. 1(2),
    ramping by 20 EUR for CN 3102 and 25 EUR for CN 3105 to the 2028-2029 step, and jumping
    to 315 and 430 EUR thereafter. -/
def rampDuty (g : FertiliserGroup) (s : Nat) : Nat :=
  if s ≤ 2 then
    (match g with | .cn3102 => 40 + 20 * s | .cn3105 => 45 + 25 * s)
  else
    (match g with | .cn3102 => 315 | .cn3105 => 430)

/-- Art. 1(2)(a) and (b): the specific duty per tonne of a group on a date. -/
def specificDuty (g : FertiliserGroup) (d : Date) : Nat := rampDuty g (dutyStep d)

/-- Art. 1(2): step 0 duties in the first window. -/
theorem first_window :
    specificDuty .cn3102 ⟨2025, 8, 1⟩ = 40 ∧ specificDuty .cn3105 ⟨2025, 8, 1⟩ = 45 := by
  decide

/-- Art. 1(2): the steps up in the three following windows. -/
theorem later_windows :
    specificDuty .cn3102 ⟨2026, 8, 1⟩ = 60 ∧ specificDuty .cn3102 ⟨2027, 8, 1⟩ = 80 ∧
      specificDuty .cn3102 ⟨2028, 8, 1⟩ = 315 ∧
        specificDuty .cn3105 ⟨2026, 8, 1⟩ = 70 ∧ specificDuty .cn3105 ⟨2027, 8, 1⟩ = 95 ∧
          specificDuty .cn3105 ⟨2028, 8, 1⟩ = 430 := by
  decide

/-- Art. 1(2): the ramp of CN 3102 stays below the ramp of CN 3105. -/
theorem ramp_step_lt (s : Nat) : 40 + 20 * s < 45 + 25 * s := by omega

/-- Art. 1(2): the CN 3105 duties exceed the CN 3102 duties at every step. -/
theorem group_order (s : Nat) : rampDuty .cn3102 s < rampDuty .cn3105 s := by
  unfold rampDuty
  split
  · exact ramp_step_lt s
  · decide

/-- Art. 1(2): later dates have later steps. -/
theorem dutyStep_mono (h : d1.toDays ≤ d2.toDays) : dutyStep d1 ≤ dutyStep d2 := by
  have h26 : (⟨2026, 7, 1⟩ : Date).toDays < (⟨2027, 7, 1⟩ : Date).toDays := by decide
  have h27 : (⟨2027, 7, 1⟩ : Date).toDays < (⟨2028, 7, 1⟩ : Date).toDays := by decide
  unfold dutyStep
  repeat' split
  all_goals omega

/-- Art. 1(2): the ramp never decreases from one step to the next. -/
theorem rampDuty_mono (g : FertiliserGroup) (hmn : n ≤ m) : rampDuty g n ≤ rampDuty g m := by
  cases g
  all_goals unfold rampDuty
  all_goals repeat' split
  all_goals omega

/-- Art. 1(2): the specific duty never decreases, the steps ratcheting up year by year. -/
theorem duty_stepup (g : FertiliserGroup) (h : d1.toDays ≤ d2.toDays) :
    specificDuty g d1 ≤ specificDuty g d2 :=
  rampDuty_mono g (dutyStep_mono h)

/-- Art. 1(2)(a)(iv) and (b)(iv): the last jump is the steepest of the ratchet. -/
theorem final_jump :
    80 * 3 < 315 ∧ 95 * 4 < 430 := by decide

/-! ## The volume triggers (Art. 1(3)) -/

/-- Art. 1(3): the cumulative import volume triggers of the three yearly windows, in tonnes. -/
def triggerVolumes : List Nat := [2700000, 1800000, 900000]

/-- Art. 1(3): three triggers. -/
theorem trigger_count : triggerVolumes.length = 3 := rfl

/-- Art. 1(3)(a), (b) and (c): the trigger volumes decline each year. -/
theorem triggers_decline :
    triggerVolumes[2]? = some 900000 ∧ triggerVolumes[1]? = some 1800000 ∧
      triggerVolumes[0]? = some 2700000 ∧
        900000 < 1800000 ∧ 1800000 < 2700000 := by
  decide

/-- Art. 1(3): the Commission imposes the last-step duty within 21 days of a trigger being
    reached. -/
def triggerImposeDays : Nat := 21

/-- Art. 1(3): the imposed duty is the last-step level of the group. -/
def imposedDuty (g : FertiliserGroup) : Nat :=
  match g with
  | .cn3102 => 315
  | .cn3105 => 430

/-- Art. 1(2): from 1 July 2028 the step is the last one. -/
theorem dutyStep_last (h : d.toDays ≥ (⟨2028, 7, 1⟩ : Date).toDays) : dutyStep d = 3 := by
  have h26 : (⟨2026, 7, 1⟩ : Date).toDays < (⟨2027, 7, 1⟩ : Date).toDays := by decide
  have h27 : (⟨2027, 7, 1⟩ : Date).toDays < (⟨2028, 7, 1⟩ : Date).toDays := by decide
  unfold dutyStep
  repeat' split
  all_goals omega

/-- Art. 1(3): the imposed duty is exactly the last step of Art. 1(2). -/
theorem imposed_is_last_step (g : FertiliserGroup) (d : Date)
    (h : d.toDays ≥ (⟨2028, 7, 1⟩ : Date).toDays) :
    imposedDuty g = specificDuty g d := by
  unfold specificDuty
  rw [dutyStep_last h]
  cases g <;> rfl

/-! ## Price monitoring (Art. 2) -/

/-- Art. 2(1): the price monitoring starts on 21 June 2025, for four years. -/
def monitoringFrom : Date := ⟨2025, 6, 21⟩

/-- Art. 2(1): four years of monitoring. -/
def monitoringYears : Nat := 4

/-- Art. 2(1): four years is 48 months, and the monitoring ends on 21 June 2029. -/
theorem monitoring_end : (monitoringFrom.addMonths 48) = ⟨2029, 6, 21⟩ := by decide

/-! ## Entry into force and application (Art. 4) -/

/-- Art. 4: publication in the OJ on 20 June 2025. -/
def published : Date := ⟨2025, 6, 20⟩

/-- Art. 4: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 4: entry into force is the day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 4: entry into force on 21 June 2025, the day monitoring starts. -/
theorem entry_eq : entryDate = ⟨2025, 6, 21⟩ := by decide

/-- Art. 4: application from 20 July 2025 for the Annex I goods. -/
def applicationAnnexI : Date := ⟨2025, 7, 20⟩

/-- Art. 4: the Annex I application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < applicationAnnexI.toDays := by decide

end EuLaw.Customs.FertiliserDuties
