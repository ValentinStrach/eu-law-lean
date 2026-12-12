import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.RegistrationDocuments

/-!
# Council Regulation (EC) No 2411/98 on recognition of vehicle registration signs

Source: <https://eur-lex.europa.eu/eli/reg/1998/2411/oj>, OJ L 299, 10.11.1998, pp. 1-3.
CELEX 31998R2411, original in force. EUR-Lex and CELLAR checked on 12 December 2026.
No distinct consolidated version, textual amendment or pending proposal to amend this
Regulation was identified. The Annex is an image in the HTML text. See the specifications
on [page 3 of the OJ](https://eur-lex.europa.eu/eli/reg/1998/2411/oj/eng/pdf#page=3).

* Art. 1 includes domestic journeys. Art. 3 concerns a host requiring a sign for a vehicle
  from another Member State. Its effect is equal recognition for identification only.
  A negative result leaves other bases for recognition open. The Regulation does not
  require all vehicles to carry this plate or determine national display requirements.
* Art. 2(1) gives the alphabet and length but no code table. We take Latin capitals as A-Z
  and use the 27 current marks in `RegistrationDocuments.distinguishingMark` (Directive
  1999/37/EC, Annex I, II.4). The date check implements Art. 4. Membership and marks
  are a present-day snapshot, without historical accessions or the separate EEA extension.
* Art. 2(2) takes vehicle classification as an input under the two type-approval references.
  For Directive 70/156/EEC see Directive 2007/46/EC, Art. 49, then Regulation 2018/858,
  Art. 88. For Directive 92/61/EEC see Directive 2002/24/EC, Art. 19, then Regulation
  168/2013, Art. 81. No type-approval procedure is reproduced here.
* The Annex gives no fixed reduction ratio. For a reduced design we take its declared
  positive scale below one and check both background dimensions at that scale. We read
  "may be proportionately reduced" as allowing either full-size symbols or the same
  scale for the circle, every star and the lettering together. All measurements are
  in tenths of a millimetre. Cross multiplication avoids rounding. We assume the
  symbols fit on the blue field and check the specified measurements. The two
  example layouts do not prescribe particular codes or registration numbers.
-/

namespace EuLaw.Transport.RegistrationSigns

open EuLaw.Time (Date)
open EuLaw.Institutions (MemberState)
open EuLaw.Transport.RegistrationDocuments (distinguishingMark)

/-- Art. 4, OJ L 299, p. 1. -/
def publication : Date := ⟨1998, 11, 10⟩

/-- Art. 4. Direct application in all Member States starts the day after publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .dayFollowing)

/-- Art. 4. First day in force. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1998, 11, 11⟩ := by decide

/-- Art. 2(2) and the last paragraph of the Annex. The first four constructors are
    qualifying motor vehicles or their trailers. Only the first two have a special
    reduction option on a one-line plate. -/
inductive Vehicle where
  | twoWheelMotor | threeWheelMotor | otherMotor | trailer | outsideDefinition
  deriving DecidableEq, Repr

/-- Arts. 1, 2(2), 3 and 4. Supply a valid date. A missing State means no Member State
    of registration or no driving on Member State territory, respectively. The host's
    display rule is the one applicable to this vehicle on that journey. -/
structure Journey where
  date : Date
  vehicle : Vehicle
  registeredIn : Option MemberState
  drivenIn : Option MemberState
  hostRequiresSign : Bool

/-- Art. 1, Art. 2(2) and Art. 4. Territorial, vehicle and temporal scope. -/
def inScope (j : Journey) : Bool :=
  decide (entryIntoForce ≤ j.date) && j.vehicle != .outsideDefinition &&
  j.registeredIn.isSome && j.drivenIn.isSome

/-- Art. 2(1). Count characters and check every letter, without case conversion. -/
def validLetters (s : String) : Bool :=
  decide (1 ≤ s.length ∧ s.length ≤ 3) && s.toList.all (fun c => 'A' ≤ c && c ≤ 'Z')

/-- Art. 2(1). The letters must actually identify the State of registration. -/
def identifies (state : MemberState) (s : String) : Bool :=
  validLetters s && s == distinguishingMark state

/-- Art. 2(1). Every mark in the shared table passes the alphabet and length tests. -/
theorem mark_valid (state : MemberState) : validLetters (distinguishingMark state) = true := by
  cases state <;> decide

/-- Art. 2(1). Exactly one string identifies a given State under the table assumption. -/
theorem identifies_iff (state : MemberState) (s : String) :
    identifies state s = true ↔ s = distinguishingMark state := by
  simp only [identifies, Bool.and_eq_true, beq_iff_eq]
  exact ⟨And.right, fun h => ⟨h.symm ▸ mark_valid state, h⟩⟩

/-- Art. 3, Annex, Colours, point 3. -/
inductive LetterColour where
  | white | yellow | other
  deriving DecidableEq, Repr

/-- Art. 3, Annex, Colours, points 1-3. Inspection findings for the whole field, all
    stars and the sign. Blue denotes Munsell 5.9 PB 3.4/15.1. -/
structure Colours where
  munsellBlue : Bool
  backgroundReflects : Bool
  allStarsYellow : Bool
  allStarsReflect : Bool
  letters : LetterColour
  lettersReflect : Bool

/-- Art. 3, Annex, Colours, points 1-3. Each reflection flag denotes retro-reflection. -/
def coloursOK (c : Colours) : Bool :=
  c.munsellBlue && c.backgroundReflects && c.allStarsYellow && c.allStarsReflect &&
  (c.letters == .white || c.letters == .yellow) && c.lettersReflect

/-- Art. 3, Annex, Composition and dimensions, points 1-3. The list records the distance
    between opposing peaks of each star. A missing radius means the centres do not lie
    on a common circle. The stroke width and character height describe uniform lettering. -/
structure Dimensions where
  height : Nat
  width : Nat
  radius : Option Nat
  spans : List Nat
  letterHeight : Nat
  stroke : Nat

/-- Art. 3, Annex, point 1. At scale n/d the unscaled field must be at least 98 mm
    high and between 40 and 50 mm wide, inclusive. -/
def backgroundAt (m : Dimensions) (n d : Nat) : Bool :=
  decide (980 * n ≤ m.height * d ∧ 400 * n ≤ m.width * d ∧ m.width * d ≤ 500 * n)

/-- Art. 3, Annex, points 2 and 3. At full size the radius is exactly 15 mm, the
    opposing peaks of each star and the character stroke are 4 to 5 mm apart or wide
    respectively, and the letters are at least 20 mm high. -/
def symbolsAt (m : Dimensions) (n d : Nat) : Bool :=
  (m.radius.any fun r => r * d == 150 * n) &&
  m.spans.all (fun w => decide (40 * n ≤ w * d ∧ w * d ≤ 50 * n)) &&
  decide (200 * n ≤ m.letterHeight * d ∧ 40 * n ≤ m.stroke * d ∧ m.stroke * d ≤ 50 * n)

/-- Art. 3, Annex, last paragraph. Eligibility depends on the plate or its vehicle.
    A trailer does not inherit the wheel count of the towing vehicle. -/
def mayReduce (v : Vehicle) (twoLines : Bool) : Bool :=
  twoLines || v == .twoWheelMotor || v == .threeWheelMotor

/-- Art. 3, Annex, last paragraph. A proposed scale n/d is checked only when relying
    on the reduced-background exception. Zero, an unchanged scale and enlargement fail. -/
def reducedDesign (m : Dimensions) (n d : Nat) : Bool :=
  decide (0 < n ∧ n < d) && backgroundAt m n d && (symbolsAt m 1 1 || symbolsAt m n d)

/-- Art. 3 and the Annex. The two optional numbers together give the background scale
    used in the design. Normal dimensions require no scale evidence. -/
structure Plate where
  letters : String
  extremeLeft : Bool
  twoLines : Bool
  colours : Colours
  sizes : Dimensions
  reduction : Option (Nat × Nat) := none

/-- Art. 3, Annex, Composition and dimensions, points 1-3 and last paragraph. -/
def dimensionsOK (v : Vehicle) (p : Plate) : Bool :=
  (backgroundAt p.sizes 1 1 && symbolsAt p.sizes 1 1) ||
  (mayReduce v p.twoLines && p.reduction.any fun s => reducedDesign p.sizes s.1 s.2)

/-- Art. 3 and the Annex. Neither the colours nor the number of stars scale down. -/
def annexOK (v : Vehicle) (p : Plate) : Bool :=
  coloursOK p.colours && p.sizes.spans.length == 12 && dimensionsOK v p

/-- Art. 3. Duty to recognise the plate sign as equivalent for identifying the State
    of registration. Domestic traffic, although within Art. 1, does not trigger it. -/
def mustRecognise (j : Journey) (p : Plate) : Bool :=
  inScope j && j.registeredIn != j.drivenIn && j.hostRequiresSign &&
  (j.registeredIn.any fun state => identifies state p.letters) &&
  p.extremeLeft && annexOK j.vehicle p

/-- Art. 3. Check the host's response against all other distinguishing signs that it
    recognises for identification. Acceptance is required even if that list is empty.
    This checks only compliance with the duty arising under this Regulation. -/
def honoursDuty {α : Type} (j : Journey) (p : Plate) (accepted : Bool)
    (others : List α) (equivalent : α → Bool) : Bool :=
  !mustRecognise j p || (accepted && others.all equivalent)


/-- Art. 3, Annex, last paragraph. Without an eligible format the ordinary rules
    apply even when a design scale was supplied. -/
theorem ordinary_only {v : Vehicle} {p : Plate} (h : mayReduce v p.twoLines = false) :
    dimensionsOK v p = true ↔
      980 ≤ p.sizes.height ∧ 400 ≤ p.sizes.width ∧ p.sizes.width ≤ 500 ∧
      symbolsAt p.sizes 1 1 = true := by
  simp [dimensionsOK, h, backgroundAt, and_assoc]

/-- Art. 3, Annex, points 1-3 and last paragraph. A departure from standard dimensions
    needs both an eligible format and a valid proportional reduction. -/
theorem reduction_required {v : Vehicle} {p : Plate}
    (ok : dimensionsOK v p = true)
    (departure : (backgroundAt p.sizes 1 1 && symbolsAt p.sizes 1 1) = false) :
    (p.twoLines = true ∨ v = .twoWheelMotor ∨ v = .threeWheelMotor) ∧
    ∃ n d, p.reduction = some (n, d) ∧ reducedDesign p.sizes n d = true := by
  simp only [dimensionsOK, departure, Bool.false_or, Bool.and_eq_true] at ok
  constructor
  · simpa [mayReduce, or_assoc] using ok.1
  · cases h : p.reduction with
    | none => simp [h] at ok
    | some s => exact ⟨s.1, s.2, rfl, by simpa [h] using ok.2⟩

/-- Art. 3, Annex, point 1 and last paragraph. A reduced field must be strictly
    narrower than 50 mm, for every admissible scale. -/
theorem reduced_width_lt {m : Dimensions} {n d : Nat} (ok : reducedDesign m n d = true) :
    m.width < 500 := by
  simp only [reducedDesign, backgroundAt, Bool.and_eq_true, decide_eq_true_eq] at ok
  have bound : m.width * d < 500 * d :=
    Nat.lt_of_le_of_lt ok.1.2.2.2 (Nat.mul_lt_mul_of_pos_left ok.1.1.2 (by decide))
  exact Nat.lt_of_mul_lt_mul_right bound

/-- Art. 3, Annex, point 1. Neither a two-line layout nor a two- or three-wheel
    vehicle can raise the absolute maximum width. -/
theorem width_limit {v : Vehicle} {p : Plate} (ok : dimensionsOK v p = true) :
    p.sizes.width ≤ 500 := by
  by_cases standard : (backgroundAt p.sizes 1 1 && symbolsAt p.sizes 1 1) = true
  · simp only [Bool.and_eq_true, backgroundAt, decide_eq_true_eq, Nat.mul_one] at standard
    exact standard.1.2.2
  · obtain ⟨n, d, _, h⟩ := (reduction_required ok (by simpa using standard)).2
    exact Nat.le_of_lt (reduced_width_lt h)

/-- Art. 1 and Art. 3. Domestic registration defeats the recognition duty even if
    the host requires a sign and the plate meets every Annex specification. -/
theorem domestic_no_duty {j : Journey} (h : j.registeredIn = j.drivenIn) (p : Plate) :
    mustRecognise j p = false := by
  simp [mustRecognise, h]

/-- Arts. 1-4. For a known State of registration, these conditions are necessary
    and sufficient. In particular a well-formed mark of a different State cannot
    trigger the duty. -/
theorem recognition_iff {j : Journey} {state : MemberState}
    (reg : j.registeredIn = some state) (p : Plate) :
    mustRecognise j p = true ↔
      inScope j = true ∧ some state ≠ j.drivenIn ∧ j.hostRequiresSign = true ∧
      p.letters = distinguishingMark state ∧ p.extremeLeft = true ∧
      annexOK j.vehicle p = true := by
  simp [mustRecognise, reg, identifies_iff, and_assoc]

/-- Art. 3 and the Annex. The location, twelve stars and maximum width are
    invariant across the ordinary and reduced designs. -/
theorem recognition_limits {j : Journey} {p : Plate} (h : mustRecognise j p = true) :
    p.extremeLeft = true ∧ p.sizes.spans.length = 12 ∧ p.sizes.width ≤ 500 := by
  simp only [mustRecognise, annexOK, Bool.and_eq_true, beq_iff_eq] at h
  exact ⟨h.1.2, h.2.1.2, width_limit h.2.2⟩

/-- Art. 3. A host subject to the duty must accept the sign and treat it as equivalent
    to every recognised alternative. Matching just one alternative is insufficient. -/
theorem honoursDuty_iff {α : Type} {j : Journey} {p : Plate}
    (h : mustRecognise j p = true) (accepted : Bool)
    (others : List α) (equivalent : α → Bool) :
    honoursDuty j p accepted others equivalent = true ↔
      accepted = true ∧ ∀ x ∈ others, equivalent x = true := by
  simp [honoursDuty, h, List.all_eq_true]

end EuLaw.Transport.RegistrationSigns
