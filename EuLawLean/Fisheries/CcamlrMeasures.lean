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

Assumptions: Art. 3(5) is modelled by its corners and a bounding box, since two sides follow the
Australia-France delimitation line. Outside the model: the Annexes' tables (mesh sizes and
by-catch rules).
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

/-! ## Definitions (Art. 2) -/

/-- Art. 2(b): a corner of the Antarctic convergence: latitude south, longitude in degrees east
    (0 to 360, so 50° W is 310). -/
structure Corner where
  south : Nat
  east : Nat
  deriving DecidableEq, Repr

/-- Art. 2(b): the line joining the points along parallels and meridians. -/
def antarcticConvergence : List Corner :=
  [⟨50, 0⟩, ⟨50, 30⟩, ⟨45, 30⟩, ⟨45, 80⟩, ⟨55, 80⟩, ⟨55, 150⟩, ⟨60, 150⟩, ⟨60, 310⟩, ⟨50, 310⟩,
   ⟨50, 360⟩]

/-- Art. 2(b): two consecutive points share a parallel or a meridian. -/
def alongGrid : List Corner → Bool
  | a :: b :: rest => (a.south == b.south || a.east == b.east) && alongGrid (b :: rest)
  | _ => true

/-- Art. 2(b): the line follows the grid and closes around the pole. -/
theorem convergence_closes :
    alongGrid antarcticConvergence = true ∧
      antarcticConvergence.head?.map (·.south) = antarcticConvergence.getLast?.map (·.south) := by
  decide

/-- Art. 2(b): the latitude of the line at a longitude, on the sectors between meridians. -/
def convergenceLatitude (east : Nat) : Nat :=
  if east < 30 then 50 else if east < 80 then 45 else if east < 150 then 55
  else if east < 310 then 60 else 50

/-- Art. 2(b): the line reaches furthest north, 45° S, between 30° E and 80° E. -/
theorem convergence_bounds (e : Nat) :
    45 ≤ convergenceLatitude e ∧ convergenceLatitude e ≤ 60 := by
  unfold convergenceLatitude
  repeat' split
  all_goals omega

/-- Art. 2(c): a Community fishing vessel flies the flag of a Member State, is registered in the
    Community and keeps on board catches from the Convention area. -/
def communityVessel (memberStateFlag registeredInCommunity catchesOnBoard : Bool) : Bool :=
  memberStateFlag && registeredInCommunity && catchesOnBoard

/-- Art. 2(d): a fine-scale rectangle, half a degree of latitude by one degree of longitude: the
    index of the rectangle, in half degrees and degrees from the north-west angle of the area. -/
def fineScaleRectangle (minutesSouth minutesEast : Nat) : Nat × Nat :=
  (minutesSouth / 30, minutesEast / 60)

/-- Art. 2(d): two points 29 minutes of latitude apart may share a rectangle, two points 30
    minutes apart never do. -/
theorem rectangle_height (s e : Nat) :
    fineScaleRectangle s e ≠ fineScaleRectangle (s + 30) e := by
  simp [fineScaleRectangle]

/-- Art. 2(e): what has been submitted to the CCAMLR on a fishery (species, method, sub-area). -/
structure FisheryRecord where
  /-- Point (i): distribution, abundance, population, potential yield and stock identity from
      comprehensive research, surveys or exploratory fishing. -/
  researchSubmitted : Bool
  /-- Point (ii): catch and effort data. -/
  catchDataSubmitted : Bool
  /-- Point (iii): catch and effort data of the two most recent fishing seasons. -/
  lastTwoSeasonsSubmitted : Bool
  deriving DecidableEq, Repr

/-- Art. 2(e): a new fishery lacks any one of the three kinds of data. -/
def newFishery (r : FisheryRecord) : Bool :=
  !r.researchSubmitted || !r.catchDataSubmitted || !r.lastTwoSeasonsSubmitted

/-- Art. 2(e): only a complete record takes a fishery out of the definition. -/
theorem not_new_iff (r : FisheryRecord) :
    newFishery r = false ↔
      r.researchSubmitted = true ∧ r.catchDataSubmitted = true ∧
        r.lastTwoSeasonsSubmitted = true := by
  simp [newFishery, and_assoc]

/-- Art. 2(f): a former new fishery stays exploratory until the information allows (i) an
    estimate of the yield, (ii) a review of the impact on related species and (iii) advice of
    the Scientific Committee. -/
def exploratoryFishery (formerlyNew yieldKnown impactKnown adviceKnown : Bool) : Bool :=
  formerlyNew && !(yieldKnown && impactKnown && adviceKnown)

/-- Art. 2(f): two of the three pieces of information are not enough to leave the status. -/
theorem still_exploratory : exploratoryFishery true true true false = true := rfl

/-! ## Permitted gear (Art. 3) -/

/-- Art. 3: fishing gears. -/
inductive Gear where
  | longline
  | pot
  | trawl
  | bottomTrawl
  deriving DecidableEq, Repr

/-- Art. 3: the fisheries with a list of permitted gears. -/
inductive Fishery where
  /-- Art. 3(1): Dissostichus eleginoides in sub-area 48.3. -/
  | eleginoides483
  /-- Art. 3(2): Dissostichus eleginoides in division 58.5.2. -/
  | eleginoides5852
  /-- Art. 3(3): Champsocephalus gunnari in sub-area 48.3. -/
  | gunnari483
  /-- Art. 3(4): Champsocephalus gunnari in 58.5.2. -/
  | gunnari5852
  /-- Art. 3(6): crab in sub-area 48.3. -/
  | crab483
  deriving DecidableEq, Repr

/-- Art. 3(1) to (4) and (6): the gear is permitted. Bottom trawls are trawls, banned only in the
    directed fishery of Art. 3(3). -/
def gearPermitted : Fishery → Gear → Bool
  | .eleginoides483, .longline | .eleginoides483, .pot => true
  | .eleginoides5852, .trawl | .eleginoides5852, .bottomTrawl | .eleginoides5852, .longline => true
  | .gunnari483, .trawl => true
  | .gunnari5852, .trawl | .gunnari5852, .bottomTrawl => true
  | .crab483, .pot => true
  | _, _ => false

/-- Art. 3(3) and (4): bottom trawls are the difference between the two gunnari fisheries. -/
theorem bottom_trawl_difference :
    gearPermitted .gunnari483 .bottomTrawl = false ∧
      gearPermitted .gunnari5852 .bottomTrawl = true := by decide

/-- Art. 3(1), (3) and (6): in sub-area 48.3 no gear serves the three fisheries. -/
theorem no_common_gear_483 (g : Gear) :
    (gearPermitted .eleginoides483 g && gearPermitted .gunnari483 g && gearPermitted .crab483 g)
      = false := by
  cases g <;> rfl

/-- Art. 3(5): the corners of the area open in division 58.5.2, in minutes of latitude south and
    longitude east; the first and last sides follow the Australia-France delimitation line. -/
def openArea5852 : List (Nat × Nat) :=
  [(53 * 60 + 25, 72 * 60 + 15), (53 * 60 + 25, 74 * 60), (52 * 60 + 40, 76 * 60),
   (52 * 60, 76 * 60), (51 * 60, 74 * 60 + 30)]

/-- Art. 3(5): the area lies between 51° and 53° 25' S and between 72° 15' and 76° E: a
    necessary condition for a position to be in it. -/
def withinOpenBox (minutesSouth minutesEast : Nat) : Bool :=
  decide (3060 ≤ minutesSouth) && decide (minutesSouth ≤ 3205) &&
    decide (4335 ≤ minutesEast) && decide (minutesEast ≤ 4560)

/-- Art. 3(5): every corner given by the text is in that box. -/
theorem corners_in_box : openArea5852.all (fun p => withinOpenBox p.1 p.2) = true := by decide

end EuLaw.Fisheries.CcamlrMeasures
