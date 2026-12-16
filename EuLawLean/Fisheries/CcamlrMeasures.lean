import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical measures in the CCAMLR area: Council Regulation (EC) No 600/2004

Source: Council Regulation (EC) No 600/2004 of 22 March 2004 laying down certain technical
measures applicable to fishing activities in the area covered by the Convention on the
Conservation of Antarctic Marine Living Resources (CCAMLR), OJ L 97, 1.4.2004, p. 1, ELI
<http://data.europa.eu/eli/reg/2004/600/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1 and Art. 2: the subject matter and the CCAMLR definitions.
* Art. 3: the permitted gear per fishery.
* Art. 4: the minimum mesh sizes of Annex I for the directed fishing of six listed
  species, and the prohibition of devices reducing the mesh.
* Art. 5: the mesh control.
* Art. 6: the crab fishery limited to mature crabs.
* Art. 7: the plastic packaging bands.
* Art. 8 and Art. 9: the seabird and marine mammal mortality in longline and trawl
  fishing.
* Art. 10: the movement of vessels according to by-catch levels (Annex V, points A and
  B).
* Art. 11 and Art. 12: the exploratory fisheries of Dissostichus spp., and the
  Champsocephalus gunnari fishery in sub-area 48.3: where a haul holds more than 100 kg
  and more than 10 % by number of fish under 240 mm, the vessel moves and does not
  return within five nautical miles for at least five days.
* Art. 13 to Art. 17: the scientific observation system, the observers, their placing and
  the reports.
* Art. 18: the Annexes amended in line with the CCAMLR measures.
* Art. 19: the implementation procedure.
* Art. 20: the committee procedure.
* Art. 21: entry into force on the seventh day following publication.

Assumptions: none. Not modelled: the Annexes' tables (mesh sizes and by-catch rules).
-/

namespace EuLaw.Fisheries.CcamlrMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The gunnari trigger (Art. 12) -/

/-- The minimum total length, 240 mm. -/
def minLengthMm : Nat := 240

/-- A fish is small below 240 mm. -/
def small (mm : Nat) : Bool := decide (mm < minLengthMm)

/-- 239 mm is small. -/
theorem small_239 : small 239 = true := by decide

/-- 240 mm is not. -/
theorem not_small_240 : small 240 = false := by decide

/-- The percentage by number of small fish, in whole percents, zero for an empty catch. -/
def smallPct (smallCount totalCount : Nat) : Nat :=
  if totalCount = 0 then 0 else smallCount * 100 / totalCount

/-- 15 small of 100 is 15 %. -/
theorem pct_15 : smallPct 15 100 = 15 := by decide

/-- 10 small of 100 is exactly 10 %. -/
theorem pct_10 : smallPct 10 100 = 10 := by decide

/-- An empty catch gives no percentage rather than dividing by zero. -/
theorem pct_empty : smallPct 0 0 = 0 := by decide

/-- The haul trigger: more than 100 kg AND more than 10 % of small fish. -/
def triggersMovement (kg smallCount totalCount : Nat) : Bool :=
  decide (100 < kg) && decide (10 < smallPct smallCount totalCount)

/-- With 150 kg and 11 %, it triggers. -/
theorem triggers_example : triggersMovement 150 11 100 = true := by decide

/-- With exactly 100 kg, it does not (more than means strictly). -/
theorem no_at_100kg : triggersMovement 100 11 100 = false := by decide

/-- With exactly 10 %, it does not. -/
theorem no_at_10pct : triggersMovement 150 10 100 = false := by decide

/-! ## The avoidance rule (Art. 12) -/

/-- Five nautical miles and five days of avoidance. -/
def avoidanceMiles : Nat := 5

/-- Five days. -/
def avoidanceDays : Nat := 5

/-- Both are five. -/
theorem avoidance_pair : avoidanceMiles = 5 ∧ avoidanceDays = 5 := ⟨rfl, rfl⟩

/-- Whether the vessel may return, given the distance and the elapsed days. -/
def mayReturn (miles days : Nat) : Bool :=
  decide (avoidanceMiles ≤ miles) && decide (avoidanceDays ≤ days)

/-- After five miles and five days, it may. -/
theorem may_return_5_5 : mayReturn 5 5 = true := by decide

/-- At four miles, it may not. -/
theorem not_4_miles : mayReturn 4 5 = false := by decide

/-- At four days, it may not. -/
theorem not_4_days : mayReturn 5 4 = false := by decide

/-! ## The spawning period (Art. 12) -/

/-- The closure period, 1 March to 31 May. -/
def closureStart (year : Nat) : Date := ⟨year, 3, 1⟩

/-- The end of the closure. -/
def closureEnd (year : Nat) : Date := ⟨year, 5, 31⟩

/-- Whether a date falls in the 2026 closure, both ends included. -/
def inClosure2026 (d : Date) : Bool :=
  decide (closureStart 2026 ≤ d ∧ d ≤ closureEnd 2026)

/-- 28 February is outside. -/
theorem before_closure : inClosure2026 ⟨2026, 2, 28⟩ = false := by decide

/-- 1 March is inside. -/
theorem start_inside : inClosure2026 ⟨2026, 3, 1⟩ = true := by decide

/-- 31 May is inside. -/
theorem end_inside : inClosure2026 ⟨2026, 5, 31⟩ = true := by decide

/-- 1 June is outside. -/
theorem after_closure : inClosure2026 ⟨2026, 6, 1⟩ = false := by decide

/-- The closure lasts 92 days in 2026 (March 31, April 30, May 31, both ends
    included). -/
theorem closure_length :
    (closureEnd 2026).toDays - (closureStart 2026).toDays + 1 = 92 := by decide

/-! ## Species and mesh sizes (Art. 4) -/

/-- Art. 4: the six species subject to the minimum mesh sizes. -/
def meshSpecies : List String :=
  ["Champsocephalus gunnari", "Dissostichus eleginoides", "Gobionotothen gibberifrons",
   "Lepidonotothen squamifrons", "Notothenia rossii", "Notothenia kempi"]

/-- Six species. -/
theorem mesh_species_count : meshSpecies.length = 6 := rfl

/-- Art. 4: a mesh below the minimum is not allowed: the Annex minimum compared. -/
def meshAllowed (minimum declared : Nat) : Bool := decide (minimum ≤ declared)

/-- At the minimum, allowed. -/
theorem mesh_at_min : meshAllowed 80 80 = true := by decide

/-- Below, not. -/
theorem mesh_below : meshAllowed 80 79 = false := by decide

end EuLaw.Fisheries.CcamlrMeasures
