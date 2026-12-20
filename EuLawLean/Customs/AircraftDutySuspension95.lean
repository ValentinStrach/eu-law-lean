import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Suspension of customs duties on aircraft products:
Council Regulation (EC) No 3050/95

Source: Council Regulation (EC) No 3050/95 of 22 December 1995 temporarily suspending the
autonomous Common Customs Tariff duties on a number of products intended for the
construction, maintenance and repair of aircraft, OJ L 320, 30.12.1995, p. 1, ELI
<http://data.europa.eu/eli/reg/1995/3050/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the autonomous duties on the Annex products are totally suspended where they are
  intended for the construction, maintenance and repair of aircraft of an unladen weight
  exceeding 2 000 kg, with end-use control under Arts. 291 to 304 of Regulation 2454/93.
* Art. 2: amendments and technical adjustments of the combined nomenclature or Taric codes
  are adopted by the Commission under the Art. 3 procedure.
* Art. 3: the Customs Code Committee; three months of deferral when the measures are not
  in accordance with its opinion, the Council deciding by qualified majority.
* Art. 4: entry into force on the day of publication, 30 December 1995, and application
  from 1 January 1996.

Assumptions: none. Not modelled: the Annex product table, which comes back as a table
placeholder from CELLAR, so the act is partial.
-/

namespace EuLaw.Customs.AircraftDutySuspension95

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope of the suspension (Art. 1) -/

/-- Art. 1: aircraft of an unladen weight exceeding 2 000 kg. -/
def exceedsWeight (unladenKg : Nat) : Bool :=
  unladenKg > 2000

/-- At exactly 2 000 kg the aircraft is not in scope. -/
theorem at_2000 : exceedsWeight 2000 = false := by decide

/-- At 2 001 kg it is. -/
theorem at_2001 : exceedsWeight 2001 = true := by decide

/-- A heavier aircraft stays in scope. -/
theorem weight_mono {a b : Nat} (h : a ≤ b) (ha : exceedsWeight a = true) :
    exceedsWeight b = true := by
  unfold exceedsWeight at *
  simp only [decide_eq_true_eq] at ha ⊢
  omega

/-- The three covered purposes: construction, maintenance and repair. -/
def coveredPurposes : List String := ["construction", "maintenance", "repair"]

/-- Three purposes. -/
theorem purposes_count : coveredPurposes.length = 3 := rfl

/-- Whether a purpose is covered. -/
def covered (construction maintenance repair : Bool) : Bool :=
  construction || maintenance || repair

/-- Construction is covered. -/
theorem construction_covered : covered true false false = true := rfl

/-- Repair is covered. -/
theorem repair_covered : covered false false true = true := rfl

/-- None of the three, not covered. -/
theorem none_covered : covered false false false = false := rfl

/-- The duty applicable: zero when the suspension applies, the tariff otherwise. -/
def applicableDuty (suspensionApplies : Bool) (tariff : Nat) : Nat :=
  if suspensionApplies then 0 else tariff

/-- Suspended, the duty is zero. -/
theorem suspended_zero : applicableDuty true 12 = 0 := rfl

/-- Otherwise the tariff applies. -/
theorem tariff_outside : applicableDuty false 12 = 12 := rfl

/-- The suspension is total, for every tariff. -/
theorem total_suspension (t : Nat) : applicableDuty true t = 0 := rfl

/-- Art. 1: the end use is controlled under the customs code provisions. -/
def endUseControlled : Bool := true

/-- It is controlled. -/
theorem controlled : endUseControlled = true := rfl

/-! ## Implementing measures (Arts. 2 and 3) -/

/-- Art. 2: the Commission adopts the technical adaptations. -/
def adaptationActor : String := "Commission"

/-- Art. 3: the deferral is three months when the committee opinion disagrees. -/
def deferMonths (inAccordanceWithOpinion : Bool) : Nat :=
  if inAccordanceWithOpinion then 0 else 3

/-- Three months. -/
theorem defer_three : deferMonths false = 3 := rfl

/-- None when the opinion agrees. -/
theorem no_defer : deferMonths true = 0 := rfl

/-! ## Entry into force (Art. 4) -/

/-- Published on 30 December 1995 (OJ L 320). -/
def publishedOn : Date := ⟨1995, 12, 30⟩

/-- Art. 4: entry on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry date is the publication date. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 4: application from 1 January 1996. -/
def appliesFrom : Date := ⟨1996, 1, 1⟩

/-- Which is after the entry into force. -/
theorem application_after_entry : publishedOn.toDays < appliesFrom.toDays := by decide

/-- Two days after, the first day of 1996. -/
theorem application_two_days : publishedOn.addDays 2 = appliesFrom := by decide

end EuLaw.Customs.AircraftDutySuspension95
