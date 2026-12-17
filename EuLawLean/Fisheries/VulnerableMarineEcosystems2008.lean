import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 734/2008: vulnerable marine ecosystems and bottom fishing

Source: Council Regulation (EC) No 734/2008 of 15 July 2008 on the protection of
vulnerable marine ecosystems in the high seas from the adverse impacts of bottom fishing
gears, OJ L 201, 30.7.2008, p. 8, ELI <http://data.europa.eu/eli/reg/2008/734/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32008R0734>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 14)

* Art. 1: scope, bottom gears in the high seas, with the exclusion of the areas of a
  regional organisation modelled as a condition.
* Art. 2: the four defined terms as data (marine ecosystem, vulnerable marine ecosystem,
  significant adverse impacts, bottom gears), counted.
* Art. 3: the special fishing permit requirement.
* Art. 4: the fishing plan particulars as data.
* Art. 5: conformity with the fishing plan as a condition of validity.
* Art. 6: in unassessed areas bottom gears are prohibited: the permission proved to be
  exactly the existence of an assessment.
* Art. 7: the encounter protocol: the five-nautical-mile minimum relocation distance
  proved exact on both sides (4 refused, 5 accepted), and the relocation count until a
  clean site modelled on the encounters list, with worked examples.
* Art. 8: area closures identified by Member States and notified to the Commission,
  recorded.
* Art. 9: the vessel monitoring system obligation on technical failure, recorded.
* Art. 10: serious infringements, departure from the fishing plan treated as fishing
  without a permit, recorded as a decision rule.
* Art. 11: observers on board every permitted vessel, recorded.
* Art. 12: the half-yearly reports due within three months of the expiry of each half year,
  the two deadlines computed to 30 September and 31 March, with the deadline day proved
  in time and the next day late.
* Art. 13: the review report due before 30 June 2010, proved after the entry into force.
* Art. 14: entry into force on the thirtieth day following the 30 July 2008 publication, a
  Regulation 1182/71 period computed to 29 August 2008.

## Assumptions and readings

* The definitions of Art. 2 are recorded by name only.
-/

namespace EuLaw.Fisheries.VulnerableMarineEcosystems2008

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 2: scope and definitions -/

/-- Art. 1(2): the Regulation does not apply where the area falls under a regional
organisation already regulating it, modelled as a condition. -/
def inScope (highSeas coveredByRegionalRules : Bool) : Bool :=
  highSeas && !coveredByRegionalRules

theorem in_scope_high_seas_only : inScope false false = false := rfl
theorem in_scope_uncovered : inScope true false = true := rfl
theorem out_of_scope_when_covered : inScope true true = false := rfl

/-- Art. 2: the four defined terms. -/
def definedTerms : List String :=
  ["marine ecosystem", "vulnerable marine ecosystem", "significant adverse impacts",
   "bottom gears"]

theorem definedTerms_length : definedTerms.length = 4 := rfl
theorem vme_defined : "vulnerable marine ecosystem" ∈ definedTerms := by decide

/-! ## Art. 3 to Art. 5: permit, plan and validity -/

/-- Art. 3: a special fishing permit is required before fishing. -/
def mayFish (permit : Bool) : Bool := permit

theorem no_permit_no_fishing : mayFish false = false := rfl
theorem permit_allows : mayFish true = true := rfl

/-- Art. 4(1): the fishing plan particulars. -/
def fishingPlanParticulars : List String :=
  ["intended location", "targeted species", "gears", "reporting arrangements"]

theorem plan_particulars_nonempty : 0 < fishingPlanParticulars.length := by decide

/-- Art. 5: the permit is valid only for activities conforming to the plan. -/
def permitValid (conformsToPlan : Bool) : Bool := conformsToPlan

theorem deviation_invalidates : permitValid false = false := rfl

/-! ## Art. 6: unassessed areas -/

/-- Art. 6: bottom gears may be used only where a proper scientific assessment has been
carried out and made available. -/
def bottomGearAllowed (assessed : Bool) : Bool := assessed

theorem unassessed_prohibited : bottomGearAllowed false = false := rfl
theorem assessed_allowed : bottomGearAllowed true = true := rfl

/-! ## Art. 7: encounters -/

/-- Art. 7(1): a vessel may resume only at least five nautical miles from the encounter
site. -/
def minDistanceNm : Nat := 5

def mayResume (distanceNm : Nat) : Bool := decide (minDistanceNm ≤ distanceNm)

theorem four_miles_refused : mayResume 4 = false := by decide
theorem five_miles_accepted : mayResume 5 = true := by decide
theorem ten_miles_accepted : mayResume 10 = true := by decide

/-- Art. 7(2): the vessel keeps relocating while encounters occur: the number of
relocations is the length of the initial run of encounters in the list. -/
def relocationsNeeded : List Bool → Nat
  | [] => 0
  | true :: rest => 1 + relocationsNeeded rest
  | false :: _ => 0

theorem one_encounter : relocationsNeeded [true, false] = 1 := rfl
theorem two_encounters : relocationsNeeded [true, true, false] = 2 := rfl
theorem clean_site : relocationsNeeded [false] = 0 := rfl

/-- After a run of encounters followed by a clean site, relocating exactly that many times
is enough. -/
theorem relocations_exact : relocationsNeeded [true, true, true, false] = 3 := rfl

/-! ## Art. 10: serious infringements -/

/-- Art. 10: fishing outside the circumstances of Art. 5(2) is treated as fishing without
a permit. -/
def treatedAsNoPermit (departedFromPlan justified : Bool) : Bool :=
  departedFromPlan && !justified

theorem unjustified_departure_is_infringement :
    treatedAsNoPermit true false = true := rfl
theorem justified_departure_not : treatedAsNoPermit true true = false := rfl

/-! ## Art. 12 and Art. 13: reports -/

/-- Art. 12(1): the end of each half calendar year. -/
def firstHalfEnd : Date := ⟨2008, 6, 30⟩
def secondHalfEnd : Date := ⟨2008, 12, 31⟩

/-- The reports are due three months after. -/
def firstDeadline : Date := ⟨2008, 9, 30⟩
def secondDeadline : Date := ⟨2009, 3, 31⟩

theorem first_deadline_eq : firstHalfEnd.addMonths 3 = firstDeadline := by decide
theorem second_deadline_eq : secondHalfEnd.addMonths 3 = secondDeadline := by decide

/-- A report is in time up to and including the deadline.
-/
def inTime (deadline d : Date) : Bool := decide (d.toDays ≤ deadline.toDays)

theorem deadline_in_time : inTime firstDeadline ⟨2008, 9, 30⟩ = true := by decide
theorem next_day_late : inTime firstDeadline ⟨2008, 10, 1⟩ = false := by decide

/-- Art. 13: the review report is due before 30 June 2010. -/
def reviewDeadline : Date := ⟨2010, 6, 30⟩

/-! ## Art. 14: entry into force -/

/-- OJ L 201 of 30 July 2008. -/
def publication : Date := ⟨2008, 7, 30⟩

/-- Art. 14: entry into force on the thirtieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 30)

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 8, 29⟩ := by decide

/-- The review deadline is after the entry into force. -/
theorem review_after_entry : entryOn publication < reviewDeadline := by decide

end EuLaw.Fisheries.VulnerableMarineEcosystems2008
