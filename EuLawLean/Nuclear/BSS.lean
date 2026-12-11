import EuLawLean.Energy.Nuclear

/-!
# Council Directive 2013/59/Euratom: Basic Safety Standards (BSS)

Council Directive 2013/59/Euratom of 5 December 2013 laying down basic safety standards for
protection against the dangers arising from exposure to ionising radiation, and repealing
Directives 89/618/Euratom, 90/641/Euratom, 96/29/Euratom, 97/43/Euratom and 2003/122/Euratom,
OJ L 13, 17.1.2014, p. 1. ELI: <http://data.europa.eu/eli/dir/2013/59/oj>.

## Legal status on 11 December 2026

* Text used: CELLAR original act <http://publications.europa.eu/resource/celex/32013L0059> and
  the only consolidated version, 02013L0059-20140117, which carries the two corrigenda that
  exist in English: C1 (OJ L 72, 17.3.2016, p. 69: Art. 58(d)(iii) now refers to "points (i)
  and (ii)") and C2 (OJ L 152, 11.6.2019, p. 128: the heading of Annex III now refers to point
  (41) of Art. 4, the definition of high-activity sealed source, instead of point (43)). The
  other corrigenda (R(01) Finnish, R(03) Croatian, R(05) six other languages) do not concern the
  English text.
* Never amended (SPARQL query of 11 December 2026: no amending act, only the five corrigenda).
  In force; transposition deadline 6 February 2018 (Art. 106(1)); the five older directives are
  repealed with effect from the same day (Art. 107).
* Not modelled: the Commission has announced an evaluation of the BSS framework; no legislative
  proposal amending the Directive was pending on 11 December 2026.
* Note on Regulation (Euratom) No 1493/93 (`EuLawLean/Energy/Nuclear.lean`): its reference to
  the "sealed source" of the BSS now runs to Art. 4(90) of this Directive (the docstring there
  says Art. 4(83), which is the definition of "exposure to radon").

## What is modelled

* Scope and exclusions (Arts. 2, 3), exposure situations and categories of exposure (Art. 4(27),
  (35), (48), (58), (62), (69)), the three principles (Art. 5).
* Dose limits: occupational (Art. 9, with the 50 mSv / five-year option of Art. 9(2) and the
  lens option of Art. 9(3)(a)), pregnant workers (Art. 10(1)), apprentices and students
  (Art. 11), public (Art. 12), age limit (Art. 8), sum over practices (Art. 9(1), 12(1)).
* Reference levels: Annex I ranges and societal criteria, emergency workers (Art. 53), radon
  (Arts. 54, 74), building materials (Art. 75 and the Annex VIII index), air crew (Art. 35(3)).
* Exposed workers, workplace arrangements (Art. 35(1)), categories A and B (Art. 40), individual
  monitoring (Art. 41), medical surveillance and classification (Arts. 45 to 47), retention of
  dose and medical records (Arts. 43(3), 48(1)), specially authorised exposures (Art. 52),
  outside workers (Art. 51(3)).
* Graded approach: notification, exemption, registration, licensing (Arts. 24 to 28), exemption
  of apparatus (Art. 26(1)(c), (d)), clearance and the dilution ban (Art. 30).
* Annex VII exemption and clearance values for a **checked subset** of 23 nuclides (Table A
  Parts 1 and 2, Table B columns 2 and 3), the mixture rule (Annex VII 2(d)) and the dose
  criteria (Annex VII 3(e)). The full tables list some 300 nuclides; only the subset is
  modelled.
* Annex III activity values defining high-activity sealed sources (HASS): all 16 listed entries
  (unlisted nuclides refer to the IAEA D-values, not modelled), and the link to the prior
  declaration of shipments under Regulation 1493/93.
* Medical exposures: dose limits do not apply (Art. 5(c)), diagnostic reference levels and local
  review (Arts. 56(2), 58(f)), radiotherapy and interventional equipment dated 6 February 2018
  (Art. 60(3)), accidental and unintended exposures (Art. 63), dose constraints (Art. 6(1)(c)).
* Emergency preparedness duties (Arts. 69, 97, 98) and dates (Arts. 106 to 108).

## Units

Doses are natural numbers of **microsieverts** (1 mSv = 1000 µSv), annual unless stated. Radon
in Bq/m3, concentrations in Bq/kg (Annex VII gives kBq/kg; converted exactly), activities in Bq,
dose rates in nSv/h (1 µSv/h = 1000 nSv/h), voltages in kV, energies in keV.
-/

namespace EuLaw.Nuclear.BSS

open EuLaw.Time
open EuLaw.Energy.Nuclear (sumL)

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 4(62), (27), (35): the three exposure situations. -/
inductive Situation where
  | planned
  | existing
  | emergency
  deriving DecidableEq, Repr

/-- Art. 4(58), (48), (69): occupational, medical and public exposure. Public exposure is
    defined as exposure "excluding any occupational or medical exposure", so the three are
    exclusive. -/
inductive ExposureCategory where
  | occupational
  | medical
  | publicExposure
  deriving DecidableEq, Repr

/-- Sources of exposure relevant to the scope provisions. -/
inductive Source where
  /-- Art. 3(a): natural level of radiation (radionuclides in the body, cosmic rays at ground
      level). -/
  | naturalBackground
  /-- Cosmic radiation in flight or in space; `crew` is true for air or space crew. -/
  | cosmicInFlight (crew : Bool)
  /-- Art. 3(c): above-ground exposure to radionuclides in the undisturbed earth's crust. -/
  | undisturbedCrust
  /-- Art. 2(2)(b): electrical equipment emitting ionising radiation, components operating at
      `kV` kilovolts. -/
  | electricalEquipment (kV : Nat)
  /-- Art. 2(2)(a): radioactive material. -/
  | radioactiveMaterial
  /-- Art. 2(2)(d): indoor radon. -/
  | indoorRadon
  /-- Art. 2(2)(d): external exposure from building materials. -/
  | buildingMaterials
  /-- Art. 2(2)(c)(ii): processing of materials with naturally-occurring radionuclides. -/
  | norm
  deriving DecidableEq, Repr

/-- Arts. 2 and 3: is the source within the scope of the Directive? Electrical equipment is
    covered above 5 kV (Art. 2(2)(b), "more than 5 kilovolt"); cosmic radiation in flight only
    for crews (Art. 2(2)(c)(i), Art. 3(b)). -/
def inScope : Source → Bool
  | .naturalBackground => false
  | .cosmicInFlight crew => crew
  | .undisturbedCrust => false
  | .electricalEquipment kV => kV > 5
  | .radioactiveMaterial | .indoorRadon | .buildingMaterials | .norm => true

/-- Art. 3(b): passengers' cosmic exposure in flight is excluded, the crew's is not. -/
theorem cosmic_only_crew : inScope (.cosmicInFlight false) = false ∧
    inScope (.cosmicInFlight true) = true := ⟨rfl, rfl⟩

/-- Art. 2(2)(b): a 5 kV device is outside the scope, a 6 kV one inside. -/
theorem electrical_threshold : inScope (.electricalEquipment 5) = false ∧
    inScope (.electricalEquipment 6) = true := ⟨rfl, rfl⟩

/-! ## Principles (Art. 5) -/

/-- Art. 5(c): dose limits apply in planned exposure situations, to occupational and public
    exposure, never to medical exposure. -/
def doseLimitsApply : Situation → ExposureCategory → Bool
  | .planned, .occupational | .planned, .publicExposure => true
  | _, _ => false

/-- Art. 5(c): "Dose limits shall not apply to medical exposures." -/
theorem no_dose_limit_medical (s : Situation) : doseLimitsApply s .medical = false := by
  cases s <;> rfl

/-- Art. 7(1): in emergency and existing situations reference levels apply instead. -/
def referenceLevelsApply : Situation → Bool
  | .planned => false
  | .existing | .emergency => true

/-- Dose limits and reference levels never govern the same situation. -/
theorem limits_xor_reference (s : Situation) (c : ExposureCategory) :
    !(doseLimitsApply s c && referenceLevelsApply s) := by
  cases s <;> cases c <;> rfl

/-- Art. 5(a): justification. A practice is justified when the benefit outweighs the health
    detriment; existing and emergency pathways must "do more good than harm". Both are
    modelled as a strict comparison of the assessed benefit and detriment (same unit). -/
def justified (benefit detriment : Nat) : Bool := benefit > detriment

/-- Art. 5(b): optimisation compares options and keeps the one with the lowest collective
    burden among those reasonably achievable; here: an option is optimal when no other
    reasonably achievable option has a lower dose. -/
def optimal (chosen : Nat) (achievable : List Nat) : Bool := achievable.all (chosen ≤ ·)

/-! ## Dose limits (Arts. 8 to 12) -/

/-- Annual doses to a person, in µSv: effective dose and equivalent doses to the lens of the
    eye, the skin (averaged over any 1 cm2) and the extremities. -/
structure Doses where
  effective : Nat
  lens : Nat
  skin : Nat
  extremities : Nat
  deriving DecidableEq, Repr

/-- A set of annual dose limits in µSv. The public has no extremity limit (Art. 12(3)). -/
structure Limits where
  effective : Nat
  lens : Nat
  skin : Nat
  extremities : Option Nat
  deriving DecidableEq, Repr

/-- The doses respect every limit of the set. -/
def Limits.allows (l : Limits) (d : Doses) : Bool :=
  d.effective ≤ l.effective && d.lens ≤ l.lens && d.skin ≤ l.skin &&
    match l.extremities with
    | none => true
    | some e => d.extremities ≤ e

/-- The groups with their own limits. -/
inductive Group where
  /-- Exposed workers, and apprentices and students aged 18 or over obliged to work with
      radiation sources (Art. 11(1)). -/
  | worker
  /-- Apprentices and students aged 16 to 18 obliged to work with radiation sources
      (Art. 11(2), (3)). -/
  | apprentice16to18
  /-- Members of the public, and other apprentices and students (Art. 11(4)). -/
  | publicMember
  deriving DecidableEq, Repr

/-- Arts. 9(2), 9(3), 11(2), 11(3), 12(2), 12(3): the standard annual limits.
    Worker: 20 mSv effective, 20 mSv lens, 500 mSv skin, 500 mSv extremities.
    Apprentice 16 to 18: 6 mSv, 15 mSv, 150 mSv, 150 mSv.
    Public: 1 mSv, 15 mSv lens, 50 mSv skin, no extremity limit. -/
def limits : Group → Limits
  | .worker => ⟨20000, 20000, 500000, some 500000⟩
  | .apprentice16to18 => ⟨6000, 15000, 150000, some 150000⟩
  | .publicMember => ⟨1000, 15000, 50000, none⟩

/-- Roles of a person with respect to radiation work. -/
inductive Role where
  | worker
  /-- Apprentice or student obliged, in the course of studies, to work with radiation sources. -/
  | traineeObliged
  /-- Any other apprentice or student. -/
  | traineeOther
  | publicMember
  deriving DecidableEq, Repr

/-- Which limits apply, by age in completed years. `none`: the person may not be assigned to the
    work (Art. 8: persons under 18 may not be exposed workers, subject to Art. 11(2)).
    Assumption: "aged between 16 and 18 years" means 16 ≤ age < 18. Trainees under 16 fall
    under Art. 11(4) (public limits). -/
def groupOf (age : Nat) : Role → Option Group
  | .worker => if 18 ≤ age then some .worker else none
  | .traineeObliged =>
      if 18 ≤ age then some .worker else if 16 ≤ age then some .apprentice16to18 else some .publicMember
  | .traineeOther => some .publicMember
  | .publicMember => some .publicMember

/-- Art. 8: nobody under 18 may be assigned to work as an exposed worker. -/
theorem minor_not_worker (age : Nat) (h : age < 18) : groupOf age .worker = none := by
  simp [groupOf]; omega

/-- Art. 11(1): adult trainees have exactly the occupational limits. -/
theorem adult_trainee_as_worker (age : Nat) (h : 18 ≤ age) :
    groupOf age .traineeObliged = groupOf age .worker := by
  simp [groupOf, h]

/-- The limits are ordered: public ≤ apprentice 16 to 18 ≤ worker, for the effective dose,
    lens and skin. -/
theorem limits_ordered :
    (limits .publicMember).effective ≤ (limits .apprentice16to18).effective ∧
    (limits .apprentice16to18).effective ≤ (limits .worker).effective ∧
    (limits .publicMember).lens ≤ (limits .apprentice16to18).lens ∧
    (limits .apprentice16to18).lens ≤ (limits .worker).lens ∧
    (limits .publicMember).skin ≤ (limits .apprentice16to18).skin ∧
    (limits .apprentice16to18).skin ≤ (limits .worker).skin := by decide

/-- Whatever the public limits allow, the apprentice limits allow, and whatever those allow,
    the worker limits allow, provided the extremity dose respects the apprentice extremity
    limit (the public set has none). -/
theorem allows_mono (d : Doses) (h : (limits .publicMember).allows d = true)
    (he : d.extremities ≤ 150000) :
    (limits .apprentice16to18).allows d = true ∧ (limits .worker).allows d = true := by
  simp only [limits, Limits.allows, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, -⟩ := h
  have h1 := of_decide_eq_true h1
  have h2 := of_decide_eq_true h2
  have h3 := of_decide_eq_true h3
  refine ⟨⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩, ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩⟩ <;> exact decide_eq_true (by omega)

/-- Art. 10(1): the equivalent dose to the unborn child is unlikely to exceed 1 mSv during at
    least the remainder of the pregnancy, the same figure as the public effective limit
    ("comparable with that provided for members of the public"). -/
def unbornChildLimit : Nat := 1000

theorem unborn_equals_public : unbornChildLimit = (limits .publicMember).effective := rfl

/-- Art. 9(1), 12(1): limits apply to the sum of annual exposures from all authorised practices
    (and for workers also radon at notified workplaces and existing situations managed as
    planned). -/
def sumCompliant (limit : Nat) (contributions : List Nat) : Bool := sumL contributions ≤ limit

/-- Respecting the limit for the sum implies respecting it for each practice taken alone. -/
theorem sum_compliant_each (limit : Nat) (l : List Nat) (h : sumCompliant limit l = true)
    (x : Nat) (hx : x ∈ l) : x ≤ limit := by
  simp [sumCompliant] at h
  have : ∀ l : List Nat, x ∈ l → x ≤ sumL l := by
    intro l hl
    induction l with
    | nil => cases hl
    | cons a t ih =>
      simp [sumL]
      cases hl with
      | head => omega
      | tail _ h' => have := ih h'; omega
  have := this l hx; omega

/-- Counterexample: each of two practices within the public limit, the sum above it. -/
theorem each_within_sum_above :
    sumCompliant 1000 [600, 600] = false ∧ 600 ≤ (limits .publicMember).effective := by decide

/-! ### The five-year options of Art. 9(2) and 9(3)(a) -/

/-- Art. 9(2) (effective dose) and Art. 9(3)(a) (lens): standard regime (20 mSv in any single
    year) or the alternative (up to 50 mSv in a single year, and at most 100 mSv, that is an
    average of 20 mSv, over any five consecutive years). For the effective dose the alternative
    needs authorisation by the competent authority in special circumstances; for the lens it is
    a choice of national legislation. -/
inductive Regime where
  | standard
  | fiveYear
  deriving DecidableEq, Repr

/-- Every run of at most five consecutive years in the record sums to at most `cap`. Runs
    shorter than five years (at the end of the record) are checked too: doses are
    non-negative, so a short run above the cap already breaks every five-year window that
    contains it. -/
def windowsOk (cap : Nat) (l : List Nat) : Bool :=
  (List.range l.length).all fun i => sumL ((l.drop i).take 5) ≤ cap

/-- Compliance of a record of consecutive annual doses (µSv) with Art. 9(2) or 9(3)(a). The
    numbers (20, 50 and 100 mSv) are the same for the effective dose and the lens. -/
def multiYearOk : Regime → List Nat → Bool
  | .standard, l => l.all (· ≤ 20000)
  | .fiveYear, l => l.all (· ≤ 50000) && windowsOk 100000 l

theorem sumL_le_of_all_le (c : Nat) : ∀ l : List Nat, (∀ x ∈ l, x ≤ c) → sumL l ≤ l.length * c
  | [] => fun _ => by simp [sumL]
  | a :: t => fun h => by
    have ha := h a (List.mem_cons_self ..)
    have ht := sumL_le_of_all_le c t (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [sumL, List.length_cons, Nat.succ_mul]
    omega

/-- A record within the standard 20 mSv limit every year also meets the five-year option: the
    option only adds flexibility. -/
theorem standard_implies_fiveYear (l : List Nat) (h : multiYearOk .standard l = true) :
    multiYearOk .fiveYear l = true := by
  simp only [multiYearOk, List.all_eq_true, decide_eq_true_eq] at h
  simp only [multiYearOk, windowsOk, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq]
  refine ⟨fun x hx => by have := h x hx; omega, fun i _ => ?_⟩
  have hsub : ∀ x ∈ (l.drop i).take 5, x ≤ 20000 := fun x hx =>
    h x (List.mem_of_mem_drop (List.mem_of_mem_take hx))
  have h1 := sumL_le_of_all_le 20000 _ hsub
  have h2 : ((l.drop i).take 5).length ≤ 5 := by simp [List.length_take]; omega
  have h3 := Nat.mul_le_mul_right 20000 h2
  omega

/-- Counterexample: a single 50 mSv year is allowed under the five-year option, not under the
    standard regime. -/
theorem fiveYear_strictly_wider :
    multiYearOk .fiveYear [50000, 0, 0, 0, 0] = true ∧
    multiYearOk .standard [50000, 0, 0, 0, 0] = false := by decide

/-- Two 50 mSv years in a row use the whole five-year budget: the next three years must be
    dose-free. -/
theorem two_peak_years (a b c : Nat)
    (h : multiYearOk .fiveYear [50000, 50000, a, b, c] = true) : a = 0 ∧ b = 0 ∧ c = 0 := by
  simp [multiYearOk, windowsOk, List.range, List.range.loop, sumL] at h
  omega

/-! ## Exposed workers and categories (Arts. 4(36), 35, 40) -/

/-- Art. 4(36): an exposed worker is liable to receive doses exceeding one or other of the dose
    limits for public exposure (1 mSv effective, 15 mSv lens, 50 mSv skin; Art. 12). The
    arguments are the doses the worker is liable to receive in a year. -/
def isExposedWorker (d : Doses) : Bool :=
  d.effective > 1000 || d.lens > 15000 || d.skin > 50000

/-- Art. 4(36) restated: exposed means the public limits would not be respected. -/
theorem exposed_iff_public_exceeded (d : Doses) :
    isExposedWorker d = !(limits .publicMember).allows d := by
  simp only [isExposedWorker, limits, Limits.allows]
  by_cases h1 : d.effective ≤ 1000 <;> by_cases h2 : d.lens ≤ 15000 <;>
    by_cases h3 : d.skin ≤ 50000 <;> simp [h1, h2, h3] <;> omega

/-- Art. 35(1): workplace arrangements are needed where workers are liable to exceed 1 mSv
    effective, 15 mSv lens, or 50 mSv skin and extremities per year. -/
def arrangementsRequired (d : Doses) : Bool :=
  d.effective > 1000 || d.lens > 15000 || d.skin > 50000 || d.extremities > 50000

/-- Art. 40(1). -/
inductive Category where
  | A
  | B
  deriving DecidableEq, Repr

/-- Art. 40(1)(a): category A workers are liable to receive more than 6 mSv effective, or more
    than 15 mSv lens, or more than 150 mSv skin or extremities, per year. -/
def isCategoryA (d : Doses) : Bool :=
  d.effective > 6000 || d.lens > 15000 || d.skin > 150000 || d.extremities > 150000

/-- Art. 40(1)(b): category B is every exposed worker not in category A. Exclusive by
    construction. -/
def category (d : Doses) : Category := if isCategoryA d then .A else .B

/-- Category B coincides with the limits of apprentices aged 16 to 18 (6, 15, 150, 150 mSv),
    which is why Art. 33(2) treats those apprentices as category B workers. -/
theorem categoryB_iff_apprentice_limits (d : Doses) :
    category d = .B ↔ (limits .apprentice16to18).allows d = true := by
  simp only [category, isCategoryA, limits, Limits.allows]
  by_cases h1 : d.effective ≤ 6000 <;> by_cases h2 : d.lens ≤ 15000 <;>
    by_cases h3 : d.skin ≤ 150000 <;> by_cases h4 : d.extremities ≤ 150000 <;>
    simp [h1, h2, h3, h4] <;> omega

/-- Art. 33(2): an apprentice aged 16 to 18 within his limits is a category B worker. -/
theorem apprentice_is_categoryB (d : Doses) (h : (limits .apprentice16to18).allows d = true) :
    category d = .B := (categoryB_iff_apprentice_limits d).2 h

/-- Category A always calls for workplace arrangements under Art. 35(1). -/
theorem categoryA_needs_arrangements (d : Doses) (h : category d = .A) :
    arrangementsRequired d = true := by
  simp only [category] at h
  split at h
  · rename_i hA
    simp only [isCategoryA, Bool.or_eq_true, decide_eq_true_eq] at hA
    simp only [arrangementsRequired, Bool.or_eq_true, decide_eq_true_eq]
    omega
  · cases h

/-- Counterexample: the literal definitions diverge for extremities. A person liable to
    200 mSv to the hands and nothing else meets the category A criterion of Art. 40(1)(a) but
    exceeds no public limit (the public has no extremity limit), so is not an exposed worker
    under Art. 4(36). In practice an extremity dose comes with a skin dose, so the gap is
    formal. -/
theorem extremities_gap :
    isCategoryA ⟨0, 0, 0, 200000⟩ = true ∧ isExposedWorker ⟨0, 0, 0, 200000⟩ = false := by
  decide

/-- Art. 41: monitoring by category. Category A: systematic individual monitoring by a dosimetry
    service (Art. 41(1)). Category B: at least enough to show the classification is right;
    individual monitoring only if the Member State requires it (Art. 41(2)). -/
def individualMonitoringRequired (c : Category) (memberStateRequiresForB : Bool) : Bool :=
  match c with
  | .A => true
  | .B => memberStateRequiresForB

/-- Art. 43(1): a dose record is kept for category A, and for category B where monitoring is
    required by the Member State. Same rule as Art. 41. -/
def doseRecordRequired (c : Category) (memberStateRequiresForB : Bool) : Bool :=
  individualMonitoringRequired c memberStateRequiresForB

/-! ## Medical surveillance (Arts. 45 to 49) -/

/-- Art. 46: medical classification for category A work. -/
inductive Fitness where
  | fit
  | fitWithConditions
  | unfit
  deriving DecidableEq, Repr

/-- Art. 47: no worker may be employed or classified as category A in a post for which medical
    surveillance found him unfit. Art. 45(3)(a): a prior medical examination is required. -/
def mayEmployAsCategoryA : Option Fitness → Bool
  | none => false
  | some .unfit => false
  | some _ => true

/-- Art. 45(3)(b): the next periodic review of health of a category A worker is due at the
    latest one year after the last one. -/
def nextReviewDue (last : Date) : Date := last.addMonths 12

/-- Art. 49(2): special medical surveillance whenever any Art. 9 limit has been exceeded. -/
def specialSurveillance (d : Doses) : Bool := !(limits .worker).allows d

/-! ## Records (Arts. 43(3) and 48(1)) -/

/-- The later of two dates. -/
def laterOf (a b : Date) : Date := if a ≤ b then b else a

/-- Arts. 43(3) and 48(1): dose records and medical records are kept during the working life
    and afterwards until the worker has or would have attained the age of 75, and in any case
    for at least 30 years after the end of the work involving exposure. -/
def retentionEnd (birth endOfExposedWork : Date) : Date :=
  laterOf (birth.addMonths (75 * 12)) (endOfExposedWork.addMonths (30 * 12))

theorem laterOf_ge_left (a b : Date) : a ≤ laterOf a b := by
  unfold laterOf; split
  · assumption
  · exact Nat.le_refl _

theorem laterOf_ge_right (a b : Date) : b ≤ laterOf a b := by
  unfold laterOf; split
  · exact Nat.le_refl _
  · rename_i h; show b.toDays ≤ a.toDays
    have : ¬ a.toDays ≤ b.toDays := h
    omega

/-- Records are kept at least 30 years after the end of exposed work. -/
theorem retention_30_years (b e : Date) : e.addMonths 360 ≤ retentionEnd b e :=
  laterOf_ge_right _ _

/-- Records are kept at least until the 75th birthday. -/
theorem retention_age_75 (b e : Date) : b.addMonths 900 ≤ retentionEnd b e :=
  laterOf_ge_left _ _

/-! ## Specially authorised exposures (Art. 52) and outside workers (Art. 51) -/

/-- A worker considered for a specially authorised exposure. -/
structure Candidate where
  category : Category
  spacecraftCrew : Bool
  apprenticeOrStudent : Bool
  pregnant : Bool
  breastfeeding : Bool
  /-- The operation involves a risk of intake or bodily contamination. -/
  intakeRisk : Bool
  justifiedInAdvance : Bool
  informedInAdvance : Bool
  consented : Bool
  deriving DecidableEq, Repr

/-- Art. 52(1)(a) to (e): only category A workers or spacecraft crew; never apprentices,
    students, pregnant workers, or breastfeeding workers where there is an intake risk;
    justified and discussed in advance, workers informed and consenting. Emergencies are
    excluded (they fall under Art. 53). -/
def speciallyAuthorisable (c : Candidate) : Bool :=
  (c.category == .A || c.spacecraftCrew) && !c.apprenticeOrStudent && !c.pregnant &&
    !(c.breastfeeding && c.intakeRisk) && c.justifiedInAdvance && c.informedInAdvance &&
    c.consented

/-- Art. 52(1)(b): a pregnant worker can never be specially authorised. -/
theorem pregnant_never_authorised (c : Candidate) (h : c.pregnant = true) :
    speciallyAuthorisable c = false := by
  simp [speciallyAuthorisable, h]

/-- Areas (Art. 36(2)). -/
inductive Area where
  | controlled
  | supervised
  deriving DecidableEq, Repr

/-- Duties of the undertaking towards outside workers (Art. 51(3)). -/
inductive OutsideDuty where
  /-- (a) check medical fitness. -/
  | checkMedicalFitness
  /-- (b) check categorisation. -/
  | checkCategorisation
  /-- (c) specific instructions and training for the workplace. -/
  | specificTraining
  /-- (d) working instructions. -/
  | workingInstructions
  /-- (e) personal protective equipment. -/
  | protectiveEquipment
  /-- (f) individual exposure monitoring. -/
  | individualMonitoring
  /-- (g) compliance with the system of protection of Chapter III. -/
  | chapterIIICompliance
  /-- (h) record the radiological data after every activity. -/
  | recordAfterEachActivity
  deriving DecidableEq, Repr

/-- Art. 51(3): minimum duties of the undertaking. Points (a) and (h) concern category A workers
    entering controlled areas, (c) controlled areas, (d) supervised areas. -/
def outsideDuties (c : Category) (a : Area) : List OutsideDuty :=
  (if c == .A && a == .controlled then [.checkMedicalFitness] else []) ++
  [.checkCategorisation] ++
  (if a == .controlled then [.specificTraining] else [.workingInstructions]) ++
  [.protectiveEquipment, .individualMonitoring, .chapterIIICompliance] ++
  (if c == .A && a == .controlled then [.recordAfterEachActivity] else [])

/-- A category A outside worker entering a controlled area is checked for fitness and his dose
    is recorded after every activity. -/
theorem categoryA_controlled_duties :
    .checkMedicalFitness ∈ outsideDuties .A .controlled ∧
    .recordAfterEachActivity ∈ outsideDuties .A .controlled := by decide

/-! ## Reference levels (Art. 7, Annex I, Arts. 53, 54, 74, 75) -/

/-- Annex I(1): reference levels for public exposure, in µSv per year (acute or annual for
    emergencies): 1 to 20 mSv for existing exposure, 20 to 100 mSv for emergency exposure.
    `none` for planned situations (dose limits apply). -/
def annexIRange : Situation → Option (Nat × Nat)
  | .planned => none
  | .existing => some (1000, 20000)
  | .emergency => some (20000, 100000)

/-- A reference level is in the default Annex I band. -/
def inAnnexIBand (s : Situation) (level : Nat) : Bool :=
  match annexIRange s with
  | none => false
  | some (lo, hi) => lo ≤ level && level ≤ hi

/-- Annex I(1) and (2): reference levels may go below the band in specific situations (Annex
    I(2)(a), (b)), never above it. -/
def publicReferenceLevelOk (s : Situation) (level : Nat) : Bool :=
  match annexIRange s with
  | none => false
  | some (_, hi) => level ≤ hi

/-- The two bands meet at exactly 20 mSv. -/
theorem bands_meet_at_20 (x : Nat) :
    (inAnnexIBand .existing x && inAnnexIBand .emergency x) = true ↔ x = 20000 := by
  simp [inAnnexIBand, annexIRange]; omega

/-- Annex I(4): societal criteria by level. -/
inductive SocietalCriterion where
  /-- (a) up to 1 mSv: general information on the level of exposure. -/
  | generalInformation
  /-- (b) up to 20 mSv: specific information so individuals can manage their exposure. -/
  | specificInformation
  /-- (c) up to 100 mSv: assessment of individual doses and information on risks and actions. -/
  | individualAssessment
  /-- Above 100 mSv: outside Annex I. -/
  | outsideAnnexI
  deriving DecidableEq, Repr

def societalCriterion (level : Nat) : SocietalCriterion :=
  if level ≤ 1000 then .generalInformation
  else if level ≤ 20000 then .specificInformation
  else if level ≤ 100000 then .individualAssessment
  else .outsideAnnexI

/-- Art. 53(2): reference levels for emergency occupational exposure. In general not above
    100 mSv; in exceptional situations (saving life, preventing severe radiation-induced
    health effects or catastrophic conditions) above 100 mSv, but not exceeding 500 mSv, for
    the effective dose from external radiation. Assumption: "in general below ... 100 mSv" is
    read as "at most 100 mSv", since point (b) begins only "above 100 mSv". -/
def emergencyWorkerReferenceOk (exceptional : Bool) (level : Nat) : Bool :=
  if exceptional then level ≤ 500000 else level ≤ 100000

/-- Art. 53(3): emergency workers liable to exceed 100 mSv act voluntarily and are informed in
    advance. -/
def emergencyActionAllowed (liableDose : Nat) (informed voluntary : Bool) : Bool :=
  liableDose ≤ 100000 || (informed && voluntary)

/-- The exceptional ceiling is five times the general one. -/
theorem emergency_ceilings : emergencyWorkerReferenceOk true 500000 = true ∧
    emergencyWorkerReferenceOk false 100001 = false ∧
    emergencyWorkerReferenceOk true 500001 = false := by decide

/-- Places with radon reference levels. -/
inductive RadonPlace where
  | dwelling
  | workplace
  deriving DecidableEq, Repr

/-- Arts. 74(1) and 54(1): national reference levels for the annual average radon activity
    concentration in air, Bq/m3: not higher than 300; for workplaces a higher level is
    possible if "warranted by national prevailing circumstances"; no such escape for
    dwellings and buildings with public access. -/
def radonReferenceOk (p : RadonPlace) (level : Nat) (nationalCircumstances : Bool) : Bool :=
  match p with
  | .dwelling => level ≤ 300
  | .workplace => level ≤ 300 || nationalCircumstances

/-- The workplace rule is never stricter than the dwelling rule. -/
theorem radon_workplace_wider (l : Nat) (c : Bool) (h : radonReferenceOk .dwelling l c = true) :
    radonReferenceOk .workplace l c = true := by
  simp [radonReferenceOk] at *; omega

/-- Art. 54(3) with Art. 35(2): where workplace radon still exceeds the national reference
    level after optimisation, the situation is notified; it is managed as a planned exposure
    situation where workers are liable to more than 6 mSv per year, otherwise exposures are
    kept under review. -/
inductive RadonOutcome where
  | noAction
  | notifyAndReview
  | notifyAndManageAsPlanned
  deriving DecidableEq, Repr

def workplaceRadon (annualAverage nationalLevel workerDose : Nat) : RadonOutcome :=
  if annualAverage ≤ nationalLevel then .noAction
  else if workerDose > 6000 then .notifyAndManageAsPlanned
  else .notifyAndReview

/-- Art. 75(1): reference level for indoor gamma exposure from building materials, 1 mSv per
    year (in addition to outdoor exposure). -/
def buildingMaterialsReference : Nat := 1000

/-- Annex VIII: the activity concentration index I = C(Ra-226)/300 + C(Th-232)/200 +
    C(K-40)/3000 (Bq/kg). Computed exactly as 6000 · I = 20·C(Ra) + 30·C(Th) + 2·C(K). -/
def index6000 (ra th k : Nat) : Nat := 20 * ra + 30 * th + 2 * k

/-- Annex VIII: an index of at most 1 is the conservative screening value; above it the material
    may cause the 1 mSv reference level to be exceeded and needs a dose assessment. -/
def passesScreening (ra th k : Nat) : Bool := index6000 ra th k ≤ 6000

/-- The screening is monotone: a material with lower concentrations of all three radionuclides
    passes whenever a higher one does. -/
theorem screening_mono {ra th k ra' th' k' : Nat} (h1 : ra ≤ ra') (h2 : th ≤ th') (h3 : k ≤ k')
    (h : passesScreening ra' th' k' = true) : passesScreening ra th k = true := by
  have h' := of_decide_eq_true h
  unfold index6000 at h'
  exact decide_eq_true (by unfold index6000; omega)

/-- Art. 35(3): air crew. Above 6 mSv per year the Chapter VI requirements apply; above 1 mSv
    the operator assesses exposure, adapts schedules and informs the crew. -/
inductive AircrewRegime where
  | none
  | assessAndInform
  | chapterVI
  deriving DecidableEq, Repr

def aircrewRegime (liableDose : Nat) : AircrewRegime :=
  if liableDose > 6000 then .chapterVI else if liableDose > 1000 then .assessAndInform else .none

/-! ## Annex VII: exemption and clearance (checked subset) and Annex III: HASS -/

/-- The nuclides modelled: all 16 entries of Annex III, plus H-3, C-14, Tc-99m, I-131 and the
    natural K-40, U-238 and Th-232. -/
inductive Nuclide where
  | am241 | am241Be | cf252 | cm244 | co60 | cs137 | gd153 | ir192 | pm147 | pu238
  | pu239Be | ra226 | se75 | sr90 | tm170 | yb169
  | h3 | c14 | tc99m | i131
  | k40 | u238 | th232
  deriving DecidableEq, Repr

/-- Naturally-occurring radionuclides (Table A Part 2: the U-238 and Th-232 series and K-40;
    Ra-226 belongs to the U-238 series). -/
def Nuclide.natural : Nuclide → Bool
  | .ra226 | .k40 | .u238 | .th232 => true
  | _ => false

/-- Annex VII Table A (Part 1 for artificial, Part 2 for natural nuclides): activity
    concentration for exemption or clearance of any amount of solid material, Bq/kg
    (the Annex gives kBq/kg: 0,1 kBq/kg = 100 Bq/kg). Part 2: U-238 and Th-232 series 1 kBq/kg,
    K-40 10 kBq/kg. Composite Am-241/Be and Pu-239/Be and Yb-169 are not listed. -/
def tableA : Nuclide → Option Nat
  | .h3 => some 100000
  | .c14 => some 1000
  | .co60 => some 100
  | .sr90 => some 1000
  | .tc99m => some 100000
  | .i131 => some 10000
  | .cs137 => some 100
  | .ir192 => some 1000
  | .am241 => some 100
  | .cf252 => some 1000
  | .cm244 => some 1000
  | .gd153 => some 10000
  | .pm147 => some 1000000
  | .pu238 => some 100
  | .se75 => some 1000
  | .tm170 => some 100000
  | .ra226 | .u238 | .th232 => some 1000
  | .k40 => some 10000
  | .am241Be | .pu239Be | .yb169 => none

/-- Annex VII Table B column 2: activity concentration for exemption of moderate amounts of
    material, Bq/kg (Annex VII 3(d), Art. 24(2)). Th-232 and Yb-169 are not listed. -/
def tableBConc : Nuclide → Option Nat
  | .h3 => some 1000000000
  | .c14 => some 10000000
  | .co60 => some 10000
  | .sr90 => some 100000
  | .tc99m => some 100000
  | .i131 => some 100000
  | .cs137 => some 10000
  | .ir192 => some 10000
  | .am241 => some 1000
  | .cf252 => some 10000
  | .cm244 => some 10000
  | .gd153 => some 100000
  | .pm147 => some 10000000
  | .pu238 => some 1000
  | .se75 => some 100000
  | .tm170 => some 1000000
  | .ra226 => some 10000
  | .u238 => some 10000
  | .k40 => some 100000
  | .am241Be | .pu239Be | .yb169 | .th232 => none

/-- Annex VII Table B column 3: total activity for exemption, Bq (Art. 26(1)(a)). -/
def tableBActivity : Nuclide → Option Nat
  | .h3 => some 1000000000
  | .c14 => some 10000000
  | .co60 => some 100000
  | .sr90 => some 10000
  | .tc99m => some 10000000
  | .i131 => some 1000000
  | .cs137 => some 10000
  | .ir192 => some 10000
  | .am241 => some 10000
  | .cf252 => some 10000
  | .cm244 => some 10000
  | .gd153 => some 10000000
  | .pm147 => some 10000000
  | .pu238 => some 10000
  | .se75 => some 1000000
  | .tm170 => some 1000000
  | .ra226 => some 10000
  | .u238 => some 10000
  | .k40 => some 1000000
  | .am241Be | .pu239Be | .yb169 | .th232 => none

/-- Annex III: activity values defining high-activity sealed sources, Bq (the Annex gives TBq:
    6 × 10^-2 TBq = 6 × 10^10 Bq). For composite sources the activity is that of the alpha
    emitter. Nuclides not listed refer to the IAEA D-values (EPR-D-VALUES 2006), not modelled:
    `none`. -/
def hassValue : Nuclide → Option Nat
  | .am241 | .am241Be | .pu238 | .pu239Be => some 60000000000
  | .cf252 => some 20000000000
  | .cm244 => some 50000000000
  | .co60 => some 30000000000
  | .cs137 => some 100000000000
  | .gd153 => some 1000000000000
  | .ir192 => some 80000000000
  | .pm147 => some 40000000000000
  | .ra226 => some 40000000000
  | .se75 => some 200000000000
  | .sr90 => some 1000000000000
  | .tm170 => some 20000000000000
  | .yb169 => some 300000000000
  | .h3 | .c14 | .tc99m | .i131 | .k40 | .u238 | .th232 => none

/-- Art. 4(41): a sealed source is high-activity when its activity "is equal to or exceeds" the
    Annex III value. `none` when the nuclide is not in Annex III. -/
def isHASS (n : Nuclide) (activity : Nat) : Option Bool :=
  (hassValue n).map (fun v => decide (v ≤ activity))

/-- HASS status is monotone in activity. -/
theorem hass_mono (n : Nuclide) {a b : Nat} (h : a ≤ b) (ha : isHASS n a = some true) :
    isHASS n b = some true := by
  unfold isHASS at *
  cases hv : hassValue n with
  | none => simp [hv] at ha
  | some v => simp [hv] at ha ⊢; omega

/-- Every Annex III value exceeds the Table B total-activity exemption value of the same
    nuclide (by a factor of at least 100 000, reached by Gd-153), so a HASS can never be exempt
    from notification by quantity under Art. 26(1)(a). -/
theorem hass_above_exemption (n : Nuclide) (v e : Nat) (hv : hassValue n = some v)
    (he : tableBActivity n = some e) : 0 < e ∧ e * 100000 ≤ v := by
  cases n <;> simp [hassValue, tableBActivity] at hv he <;> subst hv <;> subst he <;> decide

/-- Sum of activity ratios Σ aᵢ / eᵢ as an exact fraction (numerator, denominator). -/
def ratioSum : List (Nat × Nat) → Nat × Nat
  | [] => (0, 1)
  | (a, e) :: r => let p := ratioSum r; (a * p.2 + p.1 * e, e * p.2)

/-- Annex VII 2(d): the weighted sum is "less than unity". -/
def ratioBelowOne (l : List (Nat × Nat)) : Bool := (ratioSum l).1 < (ratioSum l).2

/-- Pair each amount with its table value; `none` if some nuclide has no value. -/
def withValues (table : Nuclide → Option Nat) : List (Nuclide × Nat) → Option (List (Nat × Nat))
  | [] => some []
  | (n, a) :: r => do
      let e ← table n
      let rest ← withValues table r
      pure ((a, e) :: rest)

/-- Exemption of artificial nuclides against a table. A single nuclide is exempt when it does
    "not exceed" its value (Art. 26(1)(a), (b)); a mixture when the weighted sum is less than
    unity (Annex VII 2(d)). Unlisted nuclides are not exempt (the competent authority must
    assign a value, Table A Part 1, last sentence). -/
def artificialExempt (table : Nuclide → Option Nat) (mix : List (Nuclide × Nat)) : Bool :=
  match mix with
  | [] => true
  | [(n, a)] => match table n with
    | some e => a ≤ e
    | none => false
  | _ => match withValues table mix with
    | some l => ratioBelowOne l
    | none => false

/-- Annex VII 2(b), (d), (e) with Art. 26(1)(b) and 30(2)(a): exemption or clearance by activity
    concentration (Table A) of a solid material. Natural parents are compared individually with
    Part 2; artificial nuclides follow the mixture rule. Part 2 may not be used for residues of
    NORM industries incorporated into building materials (Annex VII 2(e): Art. 75 applies). -/
def concentrationExempt (mix : List (Nuclide × Nat)) (normResidueInBuildingMaterial : Bool) :
    Bool :=
  let nat := mix.filter (fun p => p.1.natural)
  let art := mix.filter (fun p => !p.1.natural)
  (nat.isEmpty || !normResidueInBuildingMaterial) &&
    nat.all (fun p => match tableA p.1 with
      | some e => decide (p.2 ≤ e)
      | none => false) &&
    artificialExempt tableA art

/-- Art. 26(1)(a): exemption from notification by total activity (Table B column 3). -/
def quantityExempt (mix : List (Nuclide × Nat)) : Bool := artificialExempt tableBActivity mix

/-- The single-nuclide rule and the mixture rule disagree at the boundary: a single nuclide at
    exactly its value is exempt ("do not exceed"), but the mixture formula applied to it gives
    exactly 1, which is not "less than unity". The model applies the single rule to one
    nuclide and the mixture rule from two nuclides on. -/
theorem boundary_single_vs_mixture :
    artificialExempt tableA [(.co60, 100)] = true ∧ ratioBelowOne [(100, 100)] = false := by
  decide

/-- Counterexample: Co-60 and Cs-137 each at 60 % of their Table A value are each exempt alone,
    but the mixture is not (0.6 + 0.6 > 1). -/
theorem mixture_not_exempt :
    artificialExempt tableA [(.co60, 60)] = true ∧ artificialExempt tableA [(.cs137, 60)] = true ∧
    artificialExempt tableA [(.co60, 60), (.cs137, 60)] = false := by decide

/-- Art. 30(4): deliberate dilution to obtain clearance is prohibited; mixing in normal operations
    where radioactivity is not a consideration is not. -/
def clearanceAllowed (mix : List (Nuclide × Nat)) (deliberateDilution : Bool) : Bool :=
  !deliberateDilution && concentrationExempt mix false

/-- Annex VII 3(e): dose criteria for exemption and clearance outside the tables, µSv per year:
    of the order of 10 µSv for artificial nuclides, 1 mSv (dose increment) for natural ones. -/
def exemptionDoseCriterion (natural : Bool) : Nat := if natural then 1000 else 10

/-- The artificial criterion is one hundredth of the natural one, and of the public limit. -/
theorem exemption_criteria_ratio :
    100 * exemptionDoseCriterion false = exemptionDoseCriterion true ∧
    100 * exemptionDoseCriterion false = (limits .publicMember).effective := by decide

/-- Art. 26(1)(c): apparatus containing a sealed source, exempt from notification if of an
    approved type, with a dose rate not above 1 µSv/h at 0.1 m from any accessible surface
    (here in nSv/h), and with conditions for recycling or disposal specified. -/
def sealedApparatusExempt (typeApproved : Bool) (doseRateNSvH : Nat) (disposalSpecified : Bool) :
    Bool :=
  typeApproved && doseRateNSvH ≤ 1000 && disposalSpecified

/-- Art. 26(1)(d): electrical apparatus, exempt if it is a cathode ray tube for display, or
    operates at no more than 30 kV, or is of an approved type, and its dose rate does not
    exceed 1 µSv/h at 0.1 m. -/
def electricalApparatusExempt (crt : Bool) (kV : Nat) (typeApproved : Bool) (doseRateNSvH : Nat) :
    Bool :=
  (crt || kV ≤ 30 || typeApproved) && doseRateNSvH ≤ 1000

/-- A HASS is never exempt by quantity under Art. 26(1)(a). -/
theorem hass_not_quantity_exempt (n : Nuclide) (a e : Nat) (h : isHASS n a = some true)
    (he : tableBActivity n = some e) : quantityExempt [(n, a)] = false := by
  unfold isHASS at h
  cases hv : hassValue n with
  | none => simp [hv] at h
  | some v =>
    simp [hv] at h
    have := hass_above_exemption n v e hv he
    simp [quantityExempt, artificialExempt, he]
    omega

/-- Reuse of Regulation (Euratom) No 1493/93: a HASS shipped between Member States is above the
    exemption levels of Annex VII, so it is in scope of that Regulation and needs the
    consignee's prior declaration (its Arts. 1(1) and 4(1)). -/
theorem hass_shipment_needs_declaration (n : Nuclide) (a e : Nat) (d : Date)
    (h : isHASS n a = some true) (he : tableBActivity n = some e) :
    EuLaw.Energy.Nuclear.Shipments.needsPriorDeclaration ⟨.sealedSource, true, !quantityExempt [(n, a)], d⟩ = true := by
  simp [EuLaw.Energy.Nuclear.Shipments.needsPriorDeclaration, EuLaw.Energy.Nuclear.Shipments.inScope, hass_not_quantity_exempt n a e h he]

/-! ## Graded approach (Arts. 24 to 28) -/

/-- Minimum form of regulatory control, in increasing order. Member States may always require
    more (Art. 27(2)). -/
inductive Control where
  | none
  | notification
  | registrationOrLicence
  | licence
  deriving DecidableEq, Repr

def Control.rank : Control → Nat
  | .none => 0
  | .notification => 1
  | .registrationOrLicence => 2
  | .licence => 3

/-- The features of a practice that decide its regulatory control. -/
structure Practice where
  /-- Art. 28(a): deliberate administration of radioactive substances to persons or animals. -/
  administration : Bool
  /-- Art. 28(b): operation or decommissioning of a nuclear facility, uranium mines. -/
  nuclearFacilityOrMine : Bool
  /-- Art. 28(c): deliberate addition of radioactive substances to consumer or other products,
      including medicinal products, and their import. -/
  deliberateAddition : Bool
  /-- Art. 28(d): any practice involving a high-activity sealed source. -/
  hass : Bool
  /-- Art. 28(e): facilities for long term storage or disposal of radioactive waste. -/
  wasteFacility : Bool
  /-- Art. 28(f): significant discharges of airborne or liquid effluent. -/
  significantDischarges : Bool
  /-- Art. 27(1): operation of radiation generators, accelerators (except electron microscopes
      outside medical and imaging uses) or radioactive sources. -/
  generatorOrSource : Bool
  /-- Art. 26: the criteria for exemption from notification are met. -/
  exemptFromNotification : Bool
  deriving DecidableEq, Repr

/-- Art. 28: practices that always require a licence. -/
def Practice.licenceTrigger (p : Practice) : Bool :=
  p.administration || p.nuclearFacilityOrMine || p.deliberateAddition || p.hass ||
    p.wasteFacility || p.significantDischarges

/-- Arts. 24 to 28: the minimum control. Assumption: an Art. 26 exemption from notification also
    takes the practice out of Art. 27 (otherwise the exemption of apparatus containing sealed
    sources in Art. 26(1)(c) would be void), but never out of Art. 28 (Art. 24(2): "without
    prejudice to Articles 27 and 28"; a HASS is never exempt by quantity anyway). -/
def minControl (p : Practice) : Control :=
  if p.licenceTrigger then .licence
  else if p.exemptFromNotification then .none
  else if p.generatorOrSource then .registrationOrLicence
  else .notification

/-- Art. 28(d): every practice with a HASS needs a licence, whatever else holds. -/
theorem hass_needs_licence (p : Practice) (h : p.hass = true) : minControl p = .licence := by
  simp [minControl, Practice.licenceTrigger, h]

/-- Art. 25(1): every justified practice that is neither exempt nor authorised is at least
    notified. -/
theorem not_exempt_at_least_notified (p : Practice) (h : p.exemptFromNotification = false) :
    1 ≤ (minControl p).rank := by
  unfold minControl; split
  · decide
  · simp_all
    split <;> decide

/-! ## Medical exposures (Chapter VII) -/

/-- Art. 4(20), 56(2), 58(f): diagnostic reference levels are not limits. A local review is
    required when they are "consistently exceeded". Assumption (Commission guidance RP 180):
    the typical (median) value of a representative sample of patient doses at the facility is
    compared with the DRL; here: more than half of the sampled examinations exceed it, which
    for an odd sample is the median exceeding the DRL. -/
def drlReviewRequired (sample : List Nat) (drl : Nat) : Bool :=
  2 * (sample.filter (· > drl)).length > sample.length

/-- A single patient above the DRL does not trigger a review: DRLs are not dose limits. -/
theorem drl_not_a_limit : drlReviewRequired [5, 5, 30] 10 = false := by decide

/-- Art. 60(3)(b), (c), (e): equipment installed before 6 February 2018 may be exempted from the
    requirements of a dose-verification device (external beam radiotherapy above 1 MeV), a
    dose display (interventional radiology) and dose transfer to the record. -/
def transitionDate : Date := ⟨2018, 2, 6⟩

/-- Art. 60(3)(b): external beam radiotherapy with nominal beam energy above 1 MeV (1000 keV)
    needs a device to verify key treatment parameters, unless installed before 6 February 2018
    and exempted by the Member State. -/
def verificationDeviceRequired (energyKeV : Nat) (installed : Date) (exempted : Bool) : Bool :=
  energyKeV > 1000 && !(decide (installed < transitionDate) && exempted)

/-- Equipment installed on or after 6 February 2018 cannot be exempted. -/
theorem new_equipment_no_exemption (e : Nat) (d : Date) (he : e > 1000)
    (hd : ¬ d < transitionDate) (x : Bool) : verificationDeviceRequired e d x = true := by
  simp [verificationDeviceRequired, he, hd]

/-- Art. 6(1)(c): for medical exposure, dose constraints apply only to carers and comforters and
    to research volunteers; for patients, only optimisation and DRLs. -/
inductive MedicalSubject where
  | patient
  | carerComforter
  | researchVolunteer
  deriving DecidableEq, Repr

def doseConstraintApplies : MedicalSubject → Bool
  | .patient => false
  | .carerComforter | .researchVolunteer => true

/-- An accidental or unintended medical exposure (Art. 63). -/
structure MedicalEvent where
  clinicallySignificant : Bool
  /-- "significant event as defined by the competent authority" (Art. 63(e)). -/
  significant : Bool
  deriving DecidableEq, Repr

inductive MedicalDuty where
  /-- Art. 63(c): record and analyse. -/
  | recordAndAnalyse
  /-- Art. 63(d): inform referrer, practitioner and patient. -/
  | informReferrerPractitionerPatient
  /-- Art. 63(e)(i): declare to the competent authority as soon as possible. -/
  | declareToAuthority
  /-- Art. 63(e)(ii): report investigation and corrective measures within the national time
      period. -/
  | reportInvestigation
  deriving DecidableEq, Repr

def medicalEventDuties (e : MedicalEvent) : List MedicalDuty :=
  [.recordAndAnalyse] ++
  (if e.clinicallySignificant then [.informReferrerPractitionerPatient] else []) ++
  (if e.significant then [.declareToAuthority, .reportInvestigation] else [])

/-- Every event, however minor, is recorded and analysed. -/
theorem every_event_recorded (e : MedicalEvent) : .recordAndAnalyse ∈ medicalEventDuties e := by
  simp [medicalEventDuties]

/-! ## Emergency preparedness (Arts. 69, 97, 98) -/

/-- Duties of a Member State and an undertaking in emergency matters. -/
structure EmergencyArrangements where
  /-- Art. 97(1): an emergency management system exists. -/
  managementSystem : Bool
  /-- Art. 98(1): response plans established in advance. -/
  plansInAdvance : Bool
  /-- Art. 98(3): plans provide for the transition to an existing exposure situation. -/
  transitionProvided : Bool
  /-- Art. 98(4): plans tested, reviewed and revised at regular intervals. -/
  regularlyTested : Bool
  /-- Art. 17: emergency workers informed and trained in advance. -/
  workersTrained : Bool
  deriving DecidableEq, Repr

def EmergencyArrangements.compliant (e : EmergencyArrangements) : Bool :=
  e.managementSystem && e.plansInAdvance && e.transitionProvided && e.regularlyTested &&
    e.workersTrained

/-- Art. 69(1): the undertaking notifies the competent authority "immediately" of any emergency;
    modelled as the same day (0 days allowed). -/
def emergencyNotificationDays : Nat := 0

/-! ## Dates (Arts. 106 to 108) -/

/-- Adopted at Brussels on 5 December 2013. -/
def adoption : Date := ⟨2013, 12, 5⟩

/-- OJ L 13, 17.1.2014. -/
def publication : Date := ⟨2014, 1, 17⟩

/-- Art. 108: in force on the twentieth day following publication: 6 February 2014. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 106(1): transposition by 6 February 2018. -/
def transposition : Date := ⟨2018, 2, 6⟩

/-- Art. 107: Directives 89/618, 90/641, 96/29, 97/43 and 2003/122 repealed with effect from
    6 February 2018. -/
def repealOfOldDirectives : Date := ⟨2018, 2, 6⟩

theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 2, 6⟩ := by decide

/-- The transposition period is exactly four years from entry into force. -/
theorem transposition_four_years : entryIntoForce.addMonths 48 = transposition := by
  rw [entryIntoForce_eq]; decide

/-- Repeal of the old directives coincides with the transposition deadline and with the Art. 60
    equipment cut-off date. -/
theorem repeal_at_transposition :
    repealOfOldDirectives = transposition ∧ transitionDate = transposition := ⟨rfl, rfl⟩

/-- Dates in order: adoption, publication, entry into force, transposition. -/
theorem dates_ordered : adoption < publication ∧ publication < entryIntoForce ∧
    entryIntoForce < transposition := by decide

end EuLaw.Nuclear.BSS
