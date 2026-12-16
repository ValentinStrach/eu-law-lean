import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safety and health on board fishing vessels: Directive 93/103/EC

Source: Council Directive 93/103/EC of 23 November 1993 concerning the minimum safety and
health requirements for work on board fishing vessels (the thirteenth individual Directive
within the meaning of Art. 16(1) of Directive 89/391/EEC), OJ L 307, 13.12.1993, p. 1,
ELI <http://data.europa.eu/eli/dir/1993/103/oj>, consolidated version
01993L0103-20070627, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the thirteenth individual directive.
* Art. 2: the definitions: a new fishing vessel has a length between perpendiculars of
  15 metres or over; an existing one, not new, of 18 metres or over.
* Art. 3: the general provisions, the owner ensuring safe use.
* Art. 4: new fishing vessels comply with Annex I by the transposition date.
* Art. 5: existing fishing vessels comply with Annex II within seven years of that
  date, so by 23 November 2002 for a transposition on 23 November 1995.
* Art. 6: extensive repairs, conversions and alterations bring compliance.
* Art. 7: equipment and maintenance.
* Art. 8 and Art. 9: information and training of workers.
* Art. 10: detailed training of persons likely to command a vessel.
* Art. 11: consultation and participation.
* Art. 12: purely technical adaptation of the Annexes.
* Art. 13: transposition by 23 November 1995.
* Art. 14: addressees.
* Annex I: a muster list is provided if the vessel exceeds 45 metres or if five or more
  workers are carried.

Assumptions: lengths in whole metres between perpendiculars. Not modelled: the detailed
Annex requirements.
-/

namespace EuLaw.Social.FishingVessels

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope thresholds (Arts. 1 and 2) -/

/-- Art. 1: the thirteenth individual directive under Art. 16(1) of 89/391. -/
def individualDirectiveNumber : Nat := 13

/-- Art. 2(b): a new fishing vessel is covered from 15 metres. -/
def newVesselThreshold : Nat := 15

/-- Art. 2(c): an existing fishing vessel from 18 metres. -/
def existingVesselThreshold : Nat := 18

/-- Art. 2: whether a length meets the new-vessel threshold. -/
def isNewVessel (length : Nat) : Bool := decide (newVesselThreshold ≤ length)

/-- Art. 2: whether a length meets the existing-vessel threshold. -/
def isExistingVessel (length : Nat) : Bool := decide (existingVesselThreshold ≤ length)

/-- Art. 2: 15 metres is enough for a new vessel. -/
theorem new_at_15 : isNewVessel 15 = true := by decide

/-- Art. 2: 14 metres is not. -/
theorem new_at_14 : isNewVessel 14 = false := by decide

/-- Art. 2: an existing vessel needs 18 metres: 17 is only covered as a new one could be, not as existing. -/
theorem existing_at_17 : isExistingVessel 17 = false := by decide

/-- Art. 2: 18 metres is enough for an existing vessel. -/
theorem existing_at_18 : isExistingVessel 18 = true := by decide

/-- Art. 2: every existing threshold implies the new one. -/
theorem existing_implies_new (l : Nat) (h : isExistingVessel l = true) : isNewVessel l = true := by
  have h18 : 18 ≤ l := of_decide_eq_true h
  exact decide_eq_true (by omega : 15 ≤ l)

/-! ## Muster list (Annex I) -/

/-- Annex I: the muster list is required if the vessel exceeds 45 metres or carries five
    or more workers. -/
def musterRequired (length workers : Nat) : Bool :=
  decide (45 < length) || decide (5 ≤ workers)

/-- The muster list with 46 metres, whatever the crew. -/
theorem muster_long : musterRequired 46 1 = true := by decide

/-- No muster list at exactly 45 metres with four workers. -/
theorem muster_short : musterRequired 45 4 = false := by decide

/-- The muster list with five workers, whatever the length. -/
theorem muster_crew : musterRequired 10 5 = true := by decide

/-- The two triggers are alternatives, not cumulative. -/
theorem muster_either : musterRequired 60 1 = true ∧ musterRequired 10 9 = true := by decide

/-! ## Deadlines (Arts. 4, 5 and 13) -/

/-- Art. 13(1): transposition by 23 November 1995. -/
def transpositionDeadline : Date := ⟨1995, 11, 23⟩

/-- Art. 5: existing vessels get seven more years. -/
def existingVesselsDeadline : Date := transpositionDeadline.addMonths 84

/-- Art. 5: the existing vessels must comply by 23 November 2002. -/
theorem existing_deadline_eq : existingVesselsDeadline = ⟨2002, 11, 23⟩ := by decide

/-- Art. 5: seven years is 2 557 days between the two dates. -/
theorem seven_years_days :
    existingVesselsDeadline.toDays - transpositionDeadline.toDays = 2557 := by decide

/-- Art. 5: whether an existing vessel was brought into compliance in time. -/
def compliantBy (d : Date) : Bool := decide (d.toDays ≤ existingVesselsDeadline.toDays)

/-- Art. 5: on the deadline, in time. -/
theorem at_deadline : compliantBy ⟨2002, 11, 23⟩ = true := by decide

/-- Art. 5: one day later, late. -/
theorem one_day_late : compliantBy ⟨2002, 11, 24⟩ = false := by decide

/-- Art. 13(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 13(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨1995, 11, 23⟩ = true := by decide

/-- Art. 13(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨1995, 11, 24⟩ = false := by decide

end EuLaw.Social.FishingVessels
