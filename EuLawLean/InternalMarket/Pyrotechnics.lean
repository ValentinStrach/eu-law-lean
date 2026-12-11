import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation

/-!
# Directive 2013/29/EU: making available on the market of pyrotechnic articles (recast)

Directive 2013/29/EU of the European Parliament and of the Council of 12 June 2013 on the
harmonisation of the laws of the Member States relating to the making available on the market of
pyrotechnic articles (recast), OJ L 178, 28.6.2013, p. 27,
ELI <http://data.europa.eu/eli/dir/2013/29/oj>, CELEX 32013L0029.

Version used: the original text 32013L0029, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the original text is the text in force.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope and exclusions (Art. 2), the definition of pyrotechnic article (Art. 3(1)) and of
  person with specialist knowledge (Art. 3(6)).
* Free movement (Art. 4(1)), national restrictions on possession, use and sale (Art. 4(2)),
  trade fairs and research (Art. 4(3), (4)), with the case law of the Court below.
* Categories F1 to F4, T1, T2, P1, P2 (Art. 6(1)) and their ordering by hazard within each group.
* Age limits and other limitations (Art. 7(1) to (4)), including national increases and
  vocational lowering.
* Retention periods and supply-chain checks of economic operators (Arts. 8(3), 12(2), 12(8),
  13(2), 14, 15), traceability (Art. 9).
* Labelling (Arts. 10 and 11).
* Conformity assessment procedures (Art. 17, Annex II), EU declaration of conformity (Art. 18,
  Annex III), CE marking (Arts. 19 and 20, reusing `EuLaw.InternalMarket.Accreditation`).
* Essential safety requirements with figures (Annex I, points 4 and 5.A.1).
* The objection period for notified bodies (Art. 29(5)) and for provisional national measures
  (Art. 39(7)), computed under Regulation 1182/71.
* Formal non-compliance (Art. 42), transitional provisions (Art. 46), transposition (Art. 47),
  repeal (Art. 48), entry into force and application (Art. 49).

Not modelled: the qualitative essential safety requirements of Annex I other than points 4 and
5.A.1, the internal steps of the modules of Annex II, the requirements for notifying authorities
and notified bodies (Arts. 21 to 28, 30 to 37) except Art. 29(5), market surveillance and the
safeguard procedures (Arts. 38 to 41) except Art. 39(7), implementing powers and committee
(Arts. 43 and 44), penalties (Art. 45).

Art. 38(2) refers to Art. 15(3) and Arts. 16 to 29 of Regulation (EC) No 765/2008; those
articles were deleted by Regulation (EU) 2019/1020 with effect from 16 July 2021 (see
`Accreditation.marketSurveillanceDeleted`). The reference is not modelled.

## Case law (operative parts read on CELLAR in this run)

* C-137/17 Van Gennip and Others, judgment of 26 September 2018, point 1: the free movement of
  pyrotechnic articles (Art. 6(2) of Directive 2007/23/EC, now Art. 4(2) according to the
  correlation table of Annex V) does not preclude national legislation restricting the
  possession, use and sale to consumers of fireworks whose pyrotechnic composition exceeds 1 kg,
  to the extent it is appropriate to guarantee public order and security and does not go beyond
  what is necessary. Modelled by the `appropriate` and `necessary` inputs of
  `NationalMeasure.permitted`.
* C-220/15 Commission v Germany, judgment of 27 October 2016, point 1: subjecting pyrotechnic
  articles, notwithstanding a previous conformity assessment, to an additional national
  procedure before placing on the market, with power to modify their instructions for use,
  breaches Art. 6(1) of Directive 2007/23/EC (now Art. 4(1)). Modelled by
  `MeasureKind.additionalPrePlacingProcedure`.
* C-626/21 (17 May 2023), also linked by CELLAR, interprets Regulation 765/2008 and Directive
  2001/95/EC on RAPEX notifications; it is not relied on.

## Checked figures and rules

* Art. 2(2): seven exclusions (armed forces, police and fire departments; marine equipment;
  aerospace; toy percussion caps; explosives; ammunition; own-use fireworks).
* Art. 4(2): restrictions only for F2, F3, theatrical and other pyrotechnic articles, on grounds of
  public order, security, health and safety, or environmental protection.
* Art. 6(1): F1 very low hazard and negligible noise, F2 low hazard, F3 medium hazard, F4 high
  hazard and specialists only; T1 low hazard, T2 specialists only; P1 low hazard, P2 specialists
  only.
* Art. 7(1): F1 12 years, F2 16 years, F3 18 years, T1 and P1 18 years. Art. 7(2): increase on
  grounds of public order, security or health and safety (environmental protection is not
  listed); lowering only for persons vocationally trained or in training. Art. 7(3): F4, T2 and
  P2 only to persons with specialist knowledge. Art. 7(4): P1 for vehicles not to the general
  public unless incorporated in a vehicle or detachable vehicle part.
* Arts. 8(3), 12(8), 15, Annex II: 10 years.
* Art. 10(2): manufacturer (and importer if the manufacturer is outside the Union), name and
  type, registration number, product, batch or serial number, minimum age, category,
  instructions, year of production for F3 and F4, minimum safety distance where appropriate, net
  explosive content. Art. 10(3), (4): "for outdoor use only" for F2 and F3 (F1 and T1 where
  appropriate), "for use only by persons with specialist knowledge" for F4 and T2, safety
  distances mandatory for F3, F4 and T2.
* Art. 17: B+C2, B+D, B+E, G for every category; H only for F4.
* Art. 29(5): two weeks with accreditation, two months without.
* Art. 39(7): three months.
* Art. 46: national authorisations for F1 to F3 granted before 4 July 2010, and for F4,
  theatrical and other articles granted before 4 July 2013, valid until expiry or 4 July 2017,
  whichever is earlier; for vehicles until expiry. Products placed on the market under
  Directive 2007/23/EC before 1 July 2015 may still be made available.
* Art. 47: transposition by 30 June 2015, application from 1 July 2015; Annex I point 4 by
  3 October 2013 and applied from 4 July 2013.
* Art. 48: Directive 2007/23/EC repealed from 1 July 2015.
* Art. 49: entry into force on the day following publication, so 29 June 2013.
* Annex I point 5.A.1: safety distances at least 1 m (F1), 8 m (F2), 15 m (F3), unless less is
  appropriate; noise at most 120 dB (A, imp) at the safety distance for F1 to F3; no bangers in
  F1; throwdowns in F1 at most 2.5 mg silver fulminate.

## Assumptions

* Ordering: categories are compared only within their group (fireworks, theatrical, other). T2
  and P2 are not described by a hazard level in Art. 6(1)(b)(ii) and (c)(ii); they are placed
  above T1 and P1 because they are restricted to persons with specialist knowledge.
* A national increase under Art. 7(2) that is below the Union limit, or rests on a ground not
  listed, is disregarded and the Union limit applies (Art. 4(1)). A vocational lowering never
  raises the applicable age.
* Art. 7(1) is applied literally, including to pyrotechnic articles for vehicles incorporated in
  a vehicle.
* Art. 10(2): the label must show an age at least equal to the age applicable in the Member
  State where the article is made available; for F4, T2 and P2 no age is required.
* Art. 20(2): affixing on the day of placing on the market counts as "before".
* Arts. 8(2), 20: under this Directive only the manufacturer affixes the CE marking; there is no
  authorised representative (Art. 3(12)).
* Art. 29(5) and Art. 39(7): periods are computed under Regulation 1182/71 (Art. 3(4) extension
  to the next working day included); the notified body may act from the day after the end.
* Art. 46(2), (3): "until" means the authorisation lapses on the date given.
-/

namespace EuLaw.InternalMarket.Pyrotechnics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 46 to 49) -/

/-- Art. 49: publication in OJ L 178 of 28 June 2013, p. 27. -/
def published : Date := ⟨2013, 6, 28⟩

/-- Art. 49, first paragraph: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 49: the Directive entered into force on 29 June 2013. -/
theorem inForce_eq : inForce = ⟨2013, 6, 29⟩ := by decide

/-- Art. 47(1), first subparagraph: transposition by 30 June 2015. -/
def transpositionDeadline : Date := ⟨2015, 6, 30⟩

/-- Art. 47(1), second subparagraph, and Art. 49, second paragraph: application from
    1 July 2015. -/
def applicationDate : Date := ⟨2015, 7, 1⟩

/-- Art. 47(2): Annex I point 4 to be transposed by 3 October 2013. -/
def annexI4TranspositionDeadline : Date := ⟨2013, 10, 3⟩

/-- Art. 47(2): Annex I point 4 applies from 4 July 2013. -/
def annexI4Application : Date := ⟨2013, 7, 4⟩

/-- Art. 48, first paragraph: Directive 2007/23/EC is repealed with effect from 1 July 2015. -/
def repeal2007_23 : Date := ⟨2015, 7, 1⟩

/-- Art. 48, second paragraph: point 4 of Annex I to Directive 2007/23/EC is repealed with
    effect from 4 July 2013. -/
def repeal2007_23AnnexI4 : Date := ⟨2013, 7, 4⟩

/-- Arts. 47 to 49: entry into force, application and the repeal are in order, and the old
    Directive lapses on the day the new one applies. -/
theorem dates_in_order :
    published < inForce ∧ inForce < transpositionDeadline ∧
    transpositionDeadline < applicationDate ∧ repeal2007_23 = applicationDate := by decide

/-- Art. 47(2): Annex I point 4 applies from 4 July 2013, before the transposition deadline of
    3 October 2013 for that point (a counterintuitive but literal reading). -/
theorem annexI4_applies_before_deadline : annexI4Application < annexI4TranspositionDeadline := by
  decide

/-- Arts. 47(2) and 48: the old point 4 is repealed on the day the new one applies. -/
theorem annexI4_seamless : repeal2007_23AnnexI4 = annexI4Application := rfl

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 2(2): the excluded classes. -/
inductive Exclusion where
  /-- Art. 2(2)(a): non-commercial use by the armed forces, the police or fire departments. -/
  | armedForcesPoliceFire
  /-- Art. 2(2)(b): equipment within Directive 96/98/EC (marine equipment). -/
  | marineEquipment
  /-- Art. 2(2)(c): aerospace industry. -/
  | aerospace
  /-- Art. 2(2)(d): percussion caps for toys within Directive 2009/48/EC. -/
  | toyPercussionCaps
  /-- Art. 2(2)(e): explosives within Directive 93/15/EEC. -/
  | explosives
  /-- Art. 2(2)(f): ammunition (Art. 3(5)). -/
  | ammunition
  /-- Art. 2(2)(g): fireworks built by a manufacturer for own use, approved by and remaining in
      its Member State. -/
  | ownUseFireworks
  deriving DecidableEq, Repr

/-- Art. 3(1): the facts that make a product a pyrotechnic article, and Art. 2(2). -/
structure Product where
  /-- Art. 3(1): contains explosive substances or an explosive mixture of substances. -/
  containsExplosive : Bool := true
  /-- Art. 3(1): designed to produce heat, light, sound, gas or smoke through self-sustained
      exothermic chemical reactions. -/
  selfSustainedExothermicEffect : Bool := true
  /-- Art. 2(2): an applicable exclusion, if any. -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 3(1): definition of pyrotechnic article. -/
def Product.isPyrotechnic (p : Product) : Bool :=
  p.containsExplosive && p.selfSustainedExothermicEffect

/-- Art. 2(1), (2): the Directive applies to pyrotechnic articles not excluded. -/
def Product.inScope (p : Product) : Bool := p.isPyrotechnic && p.exclusion.isNone

/-- Art. 2(2): an excluded product is outside the Directive. -/
theorem excluded_outside (p : Product) (e : Exclusion) (h : p.exclusion = some e) :
    p.inScope = false := by
  simp [Product.inScope, h]

/-! ## Categories (Art. 6) -/

/-- Art. 6(1): the three groups of pyrotechnic articles. -/
inductive Group where
  /-- Art. 6(1)(a), Art. 3(2): fireworks. -/
  | firework
  /-- Art. 6(1)(b), Art. 3(3): theatrical pyrotechnic articles. -/
  | theatrical
  /-- Art. 6(1)(c): other pyrotechnic articles. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): the eight categories. -/
inductive Category where
  | F1 | F2 | F3 | F4 | T1 | T2 | P1 | P2
  deriving DecidableEq, Repr

/-- Art. 6(1): the group of each category. -/
def Category.group : Category → Group
  | .F1 | .F2 | .F3 | .F4 => .firework
  | .T1 | .T2 => .theatrical
  | .P1 | .P2 => .other

/-- Art. 6(1): the hazard levels named in the text. -/
inductive Hazard where
  | veryLow | low | medium | high
  deriving DecidableEq, Repr

/-- Art. 6(1): the hazard level stated for each category; T2 and P2 are defined by the
    specialist-knowledge restriction instead. -/
def Category.hazard : Category → Option Hazard
  | .F1 => some .veryLow
  | .F2 => some .low
  | .F3 => some .medium
  | .F4 => some .high
  | .T1 => some .low
  | .P1 => some .low
  | .T2 | .P2 => none

/-- Art. 6(1): rank of a hazard level. -/
def Hazard.rank : Hazard → Nat
  | .veryLow => 0 | .low => 1 | .medium => 2 | .high => 3

/-- Art. 6(1), Art. 3(6), Art. 7(3): categories for persons with specialist knowledge only. -/
def Category.specialistOnly : Category → Bool
  | .F4 | .T2 | .P2 => true
  | _ => false

/-- Art. 6(1): rank within the group; the specialist-only category is on top (assumption for
    T2 and P2). -/
def Category.rank (c : Category) : Nat :=
  match c.hazard with
  | some h => h.rank
  | none => 3

/-- Art. 6(1): `a ≤ b` when both are in the same group and `b` is at least as hazardous. -/
def Category.le (a b : Category) : Prop := a.group = b.group ∧ a.rank ≤ b.rank

instance : LE Category := ⟨Category.le⟩

instance (a b : Category) : Decidable (a ≤ b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Art. 6(1): the ordering is reflexive. -/
theorem Category.le_refl (a : Category) : a ≤ a := ⟨rfl, Nat.le_refl _⟩

/-- Art. 6(1): the ordering is transitive. -/
theorem Category.le_trans {a b c : Category} (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c :=
  ⟨h1.1.trans h2.1, Nat.le_trans h1.2 h2.2⟩

/-- Art. 6(1): the ordering is antisymmetric (no two categories share group and rank). -/
theorem Category.le_antisymm (a b : Category) : a ≤ b → b ≤ a → a = b := by
  cases a <;> cases b <;> decide

/-- Art. 6(1): within a group, any two categories are comparable. -/
theorem Category.total_in_group (a b : Category) (h : a.group = b.group) : a ≤ b ∨ b ≤ a := by
  cases a <;> cases b <;> first | decide | (simp [Category.group] at h)

/-- Art. 6(1): categories of different groups are never comparable. -/
theorem Category.incomparable_across_groups (a b : Category) (h : a.group ≠ b.group) :
    ¬ a ≤ b := fun hl => h hl.1

/-- Art. 6(1)(a): F1 < F2 < F3 < F4. -/
theorem fireworks_chain :
    Category.F1 ≤ .F2 ∧ Category.F2 ≤ .F3 ∧ Category.F3 ≤ .F4 ∧ ¬ Category.F2 ≤ .F1 ∧
    ¬ Category.F3 ≤ .F2 ∧ ¬ Category.F4 ≤ .F3 := by decide

/-- Art. 6(1): the specialist-only category is the top of its group. -/
theorem specialistOnly_top (a b : Category) (ha : a.specialistOnly = true) (h : a ≤ b) :
    b = a := by
  cases a <;> cases b <;> simp_all [Category.specialistOnly] <;> revert h <;> decide

/-- Art. 6(1): each group has exactly one specialist-only category, and it is above every
    other category of the group. -/
theorem le_specialist (a : Category) :
    a ≤ .F4 ∨ a ≤ .T2 ∨ a ≤ .P2 := by
  cases a <;> decide

/-! ## Age limits and other limitations (Art. 7) -/

/-- Art. 7(1): the Union age limits; none for the specialist-only categories (Art. 7(3)). -/
def baseAge : Category → Option Nat
  | .F1 => some 12
  | .F2 => some 16
  | .F3 => some 18
  | .T1 => some 18
  | .P1 => some 18
  | .F4 | .T2 | .P2 => none

/-- Art. 7(1), (3): there is an age limit exactly for the categories not reserved to persons
    with specialist knowledge. -/
theorem baseAge_none_iff (c : Category) : baseAge c = none ↔ c.specialistOnly = true := by
  cases c <;> decide

/-- Art. 7(1): no age limit is below 12. -/
theorem twelve_le_baseAge {c : Category} {n : Nat} (h : baseAge c = some n) : 12 ≤ n := by
  cases c <;> simp only [baseAge, Option.some.injEq, reduceCtorEq] at h <;> omega

/-- Helper for Art. 7(1), (3): comparison of access levels, where `none` (specialists only) is
    the strictest. -/
def ageLe : Option Nat → Option Nat → Bool
  | _, none => true
  | none, some _ => false
  | some a, some b => decide (a ≤ b)

/-- Art. 6(1), Art. 7(1), (3): the age limit is monotone in the hazard ordering. -/
theorem baseAge_mono (a b : Category) (h : a ≤ b) : ageLe (baseAge a) (baseAge b) = true := by
  revert h; cases a <;> cases b <;> decide

/-- Art. 7(2) and Art. 4(2): grounds a Member State may invoke. -/
inductive Ground where
  | publicOrder | security | healthAndSafety | environmentalProtection | other
  deriving DecidableEq, Repr

/-- Art. 7(2): grounds for increasing the age limits (environmental protection is not one). -/
def Ground.art7_2 : Ground → Bool
  | .publicOrder | .security | .healthAndSafety => true
  | _ => false

/-- Art. 4(2): grounds for restricting possession, use and sale. -/
def Ground.art4_2 : Ground → Bool
  | .other => false
  | _ => true

/-- Art. 7(2): a Member State's rule for one category. -/
structure NationalAgeRule where
  /-- Art. 7(2), first sentence: the increased age limit, if any. -/
  raisedTo : Option Nat := none
  /-- Art. 7(2), first sentence: the ground relied on for the increase. -/
  ground : Ground := .publicOrder
  /-- Art. 7(2), second sentence: the lowered age for vocationally trained persons, if any. -/
  vocationalTo : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 7(1), (2), first sentence: the age applicable to the general public, given the Union
    limit `base`. An increase that is not an increase or rests on an unlisted ground is
    disregarded (assumption). -/
def generalAge (r : NationalAgeRule) (base : Nat) : Nat :=
  match r.raisedTo with
  | some n => if decide (base ≤ n) && r.ground.art7_2 then n else base
  | none => base

/-- Art. 7(2): the age applicable to a buyer, `vocational` meaning vocationally trained or in
    training. -/
def applicableAge (r : NationalAgeRule) (base : Nat) (vocational : Bool) : Nat :=
  if vocational then
    match r.vocationalTo with
    | some v => min v (generalAge r base)
    | none => generalAge r base
  else generalAge r base

/-- Art. 7(2): for the general public a Member State can only raise the Union limit. -/
theorem base_le_generalAge (r : NationalAgeRule) (base : Nat) : base ≤ generalAge r base := by
  unfold generalAge
  split
  · split
    · rename_i h
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.1
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 7(2), second sentence: vocational training can only lower the applicable age. -/
theorem applicableAge_vocational_le (r : NationalAgeRule) (base : Nat) :
    applicableAge r base true ≤ applicableAge r base false := by
  simp only [applicableAge, Bool.false_eq_true, ↓reduceIte]
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-- Art. 7(2): an increase on environmental grounds is not one of the listed grounds. -/
theorem environment_no_increase (base n : Nat) :
    generalAge { raisedTo := some n, ground := .environmentalProtection } base = base := by
  simp [generalAge, Ground.art7_2]

/-- Art. 7: the person to whom the article is made available. -/
structure Buyer where
  /-- Art. 7(1): age in completed years. -/
  age : Nat
  /-- Art. 3(6): authorised by the Member State as a person with specialist knowledge. -/
  specialist : Bool := false
  /-- Art. 7(2): vocationally trained or undergoing such training. -/
  vocational : Bool := false
  /-- Art. 7(4): a member of the general public. -/
  generalPublic : Bool := true
  deriving DecidableEq, Repr

/-- Art. 7(4): the article is a pyrotechnic article for vehicles (Art. 3(4)), and whether it is
    incorporated in a vehicle or detachable vehicle part. -/
structure VehicleUse where
  /-- Art. 3(4): component of a safety device in a vehicle. -/
  forVehicle : Bool := false
  /-- Art. 7(4): incorporated in a vehicle or a detachable vehicle part. -/
  incorporated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) to (4): the article of category `c` may be made available to `b` in a Member
    State applying `r`. -/
def maySupply (r : NationalAgeRule) (c : Category) (v : VehicleUse) (b : Buyer) : Bool :=
  if c.specialistOnly then b.specialist
  else
    match baseAge c with
    | none => false
    | some base =>
      decide (applicableAge r base b.vocational ≤ b.age) &&
        !(c == .P1 && v.forVehicle && b.generalPublic && !v.incorporated)

/-- Art. 7(3): F4, T2 and P2 only reach persons with specialist knowledge. -/
theorem specialistOnly_needs_specialist (r : NationalAgeRule) (c : Category) (v : VehicleUse)
    (b : Buyer) (hc : c.specialistOnly = true) (h : maySupply r c v b = true) :
    b.specialist = true := by
  simpa [maySupply, hc] using h

/-- Art. 7(1), (2): outside vocational training, a buyer below the Union age limit is never
    supplied. -/
theorem union_age_floor (r : NationalAgeRule) (c : Category) (v : VehicleUse) (b : Buyer)
    (hc : c.specialistOnly = false) (hv : b.vocational = false) (h : maySupply r c v b = true) :
    ∃ n, baseAge c = some n ∧ n ≤ b.age := by
  unfold maySupply at h
  simp only [hc, Bool.false_eq_true, ↓reduceIte] at h
  cases hb : baseAge c with
  | none => simp [hb] at h
  | some n =>
    simp only [hb, hv, applicableAge, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true,
      decide_eq_true_eq] at h
    exact ⟨n, rfl, Nat.le_trans (base_le_generalAge r n) h.1⟩

/-- Art. 7(1): outside vocational training, no child under 12 is ever supplied, whatever the
    national rule. -/
theorem no_supply_under_twelve (r : NationalAgeRule) (c : Category) (v : VehicleUse)
    (b : Buyer) (hc : c.specialistOnly = false) (hv : b.vocational = false) (ha : b.age < 12) :
    maySupply r c v b = false := by
  cases h : maySupply r c v b with
  | false => rfl
  | true =>
    obtain ⟨n, hn, hle⟩ := union_age_floor r c v b hc hv h
    have := twelve_le_baseAge hn
    omega

/-- Art. 7(4): a loose airbag igniter (P1 for vehicles) is not sold to the general public. -/
theorem loose_vehicle_article_not_public (r : NationalAgeRule) (b : Buyer)
    (hp : b.generalPublic = true) :
    maySupply r .P1 { forVehicle := true, incorporated := false } b = false := by
  simp [maySupply, Category.specialistOnly, baseAge, hp]

/-- Non-vacuity for Art. 7(1): a 16-year-old may buy F2 fireworks under the Union limits. -/
theorem sixteen_buys_F2 : maySupply {} .F2 {} { age := 16 } = true := by decide

/-! ## Free movement and national measures (Art. 4) -/

/-- Art. 4: the kinds of national measure. -/
inductive MeasureKind where
  /-- Art. 4(2): prohibiting or restricting possession, use and/or sale to the general
      public. -/
  | restrictPossessionUseOrSale
  /-- C-220/15: an additional national procedure before placing on the market, notwithstanding
      a previous conformity assessment. -/
  | additionalPrePlacingProcedure
  /-- Art. 4(1): any other prohibition, restriction or hindrance of making available. -/
  | otherHindrance
  deriving DecidableEq, Repr

/-- Art. 4(2): a national measure concerning compliant pyrotechnic articles. -/
structure NationalMeasure where
  /-- Art. 4: the kind of measure. -/
  kind : MeasureKind
  /-- Art. 4(2): the category concerned. -/
  category : Category
  /-- Art. 4(2): the ground invoked. -/
  ground : Ground
  /-- C-137/17, point 1: the measure is appropriate to guarantee the interest invoked. -/
  appropriate : Bool := true
  /-- C-137/17, point 1: the measure does not go beyond what is necessary. -/
  necessary : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(2): the categories a Member State may restrict (F2, F3, theatrical and other). -/
def restrictableCategory : Category → Bool
  | .F1 | .F4 => false
  | _ => true

/-- Art. 4(1), (2), C-137/17 and C-220/15: the measure is compatible with the Directive. -/
def NationalMeasure.permitted (m : NationalMeasure) : Bool :=
  match m.kind with
  | .restrictPossessionUseOrSale =>
    restrictableCategory m.category && m.ground.art4_2 && m.appropriate && m.necessary
  | .additionalPrePlacingProcedure | .otherHindrance => false

/-- Art. 4(2): F1 fireworks cannot be restricted under Art. 4(2). -/
theorem F1_not_restrictable (m : NationalMeasure) (h : m.category = .F1) :
    m.permitted = false := by
  unfold NationalMeasure.permitted; split <;> simp [h, restrictableCategory]

/-- C-220/15, point 1: an additional pre-placing procedure is never permitted. -/
theorem prePlacing_breaches (m : NationalMeasure) (h : m.kind = .additionalPrePlacingProcedure) :
    m.permitted = false := by
  simp [NationalMeasure.permitted, h]

/-- C-137/17, point 1: a disproportionate restriction is not permitted. -/
theorem disproportionate_not_permitted (m : NationalMeasure) (h : m.necessary = false) :
    m.permitted = false := by
  unfold NationalMeasure.permitted; split <;> simp [h]

/-- C-137/17, point 1 (non-vacuity): a proportionate public-order restriction on F3 fireworks
    above 1 kg of composition is permitted. -/
theorem vanGennip_witness :
    NationalMeasure.permitted
      { kind := .restrictPossessionUseOrSale, category := .F3, ground := .publicOrder } = true :=
  rfl

/-- Art. 4(3), (4): the sign accompanying non-conforming articles. -/
structure NonConformitySign where
  /-- Art. 4(3), (4): the sign is visible and clear. -/
  visible : Bool := true
  /-- Art. 4(3): it names the trade fair, exhibition or demonstration and its date. -/
  namesEventAndDate : Bool := false
  /-- Art. 4(3), (4): it states the non-conformity. -/
  statesNonConformity : Bool := true
  /-- Art. 4(3): not available for sale until brought into conformity; Art. 4(4): not available
      for purposes other than research, development and testing. -/
  statesNonAvailability : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(3), (4): where non-conforming articles may be shown or used. -/
inductive NonConformingSetting where
  /-- Art. 4(3): trade fairs, exhibitions and demonstrations for marketing. -/
  | tradeFair
  /-- Art. 4(4): research, development and testing. -/
  | research
  deriving DecidableEq, Repr

/-- Art. 4(3), (4): Member States may not prevent the showing or use. -/
def nonConformingAllowed (s : NonConformingSetting) (sign : NonConformitySign) : Bool :=
  sign.visible && sign.statesNonConformity && sign.statesNonAvailability &&
    (s == .research || sign.namesEventAndDate)

/-! ## Economic operators (Arts. 8, 9, 12 to 15) -/

/-- Arts. 8(3), 12(8), 15 and Annex II: 10 years, in months. -/
def retentionMonths : Nat := 120

/-- Arts. 8(3), 12(8): end of the 10-year retention period after placing on the market;
    Art. 15: the same period after being supplied or supplying. -/
def retentionEnd (start : Date) : Date := start.addMonths retentionMonths

/-- Art. 8(3): the retention period does not end before it starts. -/
theorem start_le_retentionEnd {d : Date} (hd : d.Valid) : d ≤ retentionEnd d :=
  Date.toDays_le_addMonths hd _

/-- Art. 14: an importer or distributor is treated as a manufacturer. -/
def treatedAsManufacturer (role : Accreditation.Role) (ownNameOrTrademark modifies : Bool) :
    Bool :=
  (role == .importer || role == .distributor) && (ownNameOrTrademark || modifies)

/-- Art. 14: a distributor selling under its own brand bears the manufacturer's duties. -/
theorem ownBrand_distributor : treatedAsManufacturer .distributor true false = true := rfl

/-- Arts. 8 to 13: what an importer or distributor checks on a pyrotechnic article. -/
structure SupplyCheck where
  /-- Art. 12(2): the conformity assessment procedure of Art. 17 was carried out. -/
  conformityAssessed : Bool := true
  /-- Art. 12(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Arts. 12(2), 13(2): CE marking. -/
  ceMarking : Bool := true
  /-- Arts. 12(2), 13(2): accompanied by the required documents. -/
  requiredDocuments : Bool := true
  /-- Arts. 12(4), 13(2): instructions and safety information in a language easily understood
      by end-users in the Member State. -/
  instructionsInLanguage : Bool := true
  /-- Art. 8(5): labelled under Art. 10 or 11. -/
  labelledArt8_5 : Bool := true
  /-- Art. 8(6): manufacturer's name and postal address. -/
  manufacturerContact : Bool := true
  /-- Art. 12(3): importer's name and postal address. -/
  importerContact : Bool := true
  /-- Art. 9(1): registration number assigned by the notified body. -/
  registrationNumber : Bool := true
  /-- Arts. 12(2), 13(2), second subparagraphs: reason to believe the article does not conform
      to Annex I. -/
  suspectedNonConformity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1) to (4) and Art. 9(1): the importer may place the article on the market. -/
def SupplyCheck.importerMayPlace (s : SupplyCheck) : Bool :=
  s.conformityAssessed && s.technicalDocumentation && s.ceMarking && s.requiredDocuments &&
    s.instructionsInLanguage && s.labelledArt8_5 && s.manufacturerContact && s.importerContact &&
    s.registrationNumber && !s.suspectedNonConformity

/-- Art. 13(2): the distributor may make the article available. -/
def SupplyCheck.distributorMayMakeAvailable (s : SupplyCheck) : Bool :=
  s.ceMarking && s.requiredDocuments && s.instructionsInLanguage && s.labelledArt8_5 &&
    s.manufacturerContact && s.importerContact && !s.suspectedNonConformity

/-- Arts. 12(2), 13(2): whatever the importer may place, the distributor may pass on. -/
theorem importer_implies_distributor (s : SupplyCheck) (h : s.importerMayPlace = true) :
    s.distributorMayMakeAvailable = true := by
  simp only [SupplyCheck.importerMayPlace, Bool.and_eq_true] at h
  simp only [SupplyCheck.distributorMayMakeAvailable, Bool.and_eq_true]
  exact ⟨⟨⟨⟨⟨⟨h.1.1.1.1.1.1.1.2, h.1.1.1.1.1.1.2⟩, h.1.1.1.1.1.2⟩, h.1.1.1.1.2⟩,
    h.1.1.1.2⟩, h.1.1.2⟩, h.2⟩

/-- Art. 13(2) counterexample: the distributor does not check the technical documentation. -/
theorem distributor_not_importer :
    ({ technicalDocumentation := false } : SupplyCheck).distributorMayMakeAvailable = true ∧
    ({ technicalDocumentation := false } : SupplyCheck).importerMayPlace = false := by decide

/-! ## Labelling (Arts. 10 and 11) -/

/-- Art. 10: the contents of the label of a pyrotechnic article other than for vehicles. -/
structure Label where
  /-- Arts. 10(2), 8(6): manufacturer's name and postal address. -/
  manufacturer : Bool := true
  /-- Arts. 10(2), 12(3): importer's name and postal address. -/
  importer : Bool := true
  /-- Art. 10(2): name and type of the article. -/
  nameAndType : Bool := true
  /-- Arts. 10(2), 9(1): registration number. -/
  registrationNumber : Bool := true
  /-- Art. 10(2): product, batch or serial number. -/
  batchNumber : Bool := true
  /-- Art. 10(2): minimum age shown, if any. -/
  minAge : Option Nat := none
  /-- Art. 10(2), Annex I point 5.A.1: category shown, if any. -/
  category : Option Category := none
  /-- Art. 10(2): instructions for use. -/
  instructions : Bool := true
  /-- Art. 10(2): year of production, if shown. -/
  yearOfProduction : Option Nat := none
  /-- Arts. 10(2) to (4): minimum safety distance shown, in centimetres. -/
  safetyDistanceCm : Option Nat := none
  /-- Art. 10(2): net explosive content (NEC) shown, in milligrams. -/
  necMg : Option Nat := none
  /-- Art. 10(3), (4): "for outdoor use only". -/
  outdoorOnly : Bool := false
  /-- Art. 10(3)(d), (4)(b): "for use only by persons with specialist knowledge". -/
  specialistNotice : Bool := false
  /-- Art. 10(1): in the official language(s) of the Member State, visible, legible and
      indelible. -/
  languageAndLegibility : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10: the items that can be missing from a label. -/
inductive LabelItem where
  | manufacturer | importer | nameAndType | registrationNumber | batchNumber | minimumAge
  | category | instructions | yearOfProduction | safetyDistance | netExplosiveContent
  | outdoorOnly | specialistNotice | languageAndLegibility
  deriving DecidableEq, Repr

/-- Art. 10: the facts that determine what the label must show. -/
structure LabelContext where
  /-- Art. 10(2): the category of the article. -/
  category : Category
  /-- Art. 10(2): the manufacturer is established in the Union. -/
  manufacturerInUnion : Bool := true
  /-- Art. 10(2): the age applicable under Art. 7(1) and (2) in the Member State. -/
  requiredAge : Option Nat := none
  /-- Arts. 10(2), (3)(a), (b), (4)(a): a safety distance is appropriate. -/
  distanceAppropriate : Bool := false
  /-- Art. 10(3)(a), (4)(a): "for outdoor use only" is appropriate. -/
  outdoorAppropriate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(2), (3), (4): a minimum safety distance is mandatory (F3, F4, T2) or appropriate. -/
def distanceRequired (c : Category) (appropriate : Bool) : Bool :=
  (c == .F3 || c == .F4 || c == .T2) || appropriate

/-- Art. 10(3), (4): "for outdoor use only" is required for F2 and F3, and for F1 and T1 where
    appropriate. -/
def outdoorRequired (c : Category) (appropriate : Bool) : Bool :=
  (c == .F2 || c == .F3) || ((c == .F1 || c == .T1) && appropriate)

/-- Art. 10(3)(d), (4)(b): the specialist notice is required for F4 and T2 (not for P2). -/
def specialistNoticeRequired (c : Category) : Bool := c == .F4 || c == .T2

/-- Art. 10(2): year of production for F3 and F4. -/
def yearRequired (c : Category) : Bool := c == .F3 || c == .F4

/-- Art. 10(1) to (4): the missing items. -/
def missingItems (ctx : LabelContext) (l : Label) : List LabelItem :=
  let c := ctx.category
  (if l.manufacturer then [] else [.manufacturer]) ++
  (if ctx.manufacturerInUnion || l.importer then [] else [.importer]) ++
  (if l.nameAndType then [] else [.nameAndType]) ++
  (if l.registrationNumber then [] else [.registrationNumber]) ++
  (if l.batchNumber then [] else [.batchNumber]) ++
  (match ctx.requiredAge with
    | some a => if l.minAge.any (fun s => decide (a ≤ s)) then [] else [.minimumAge]
    | none => []) ++
  (if l.category == some c then [] else [.category]) ++
  (if l.instructions then [] else [.instructions]) ++
  (if yearRequired c && l.yearOfProduction.isNone then [.yearOfProduction] else []) ++
  (if distanceRequired c ctx.distanceAppropriate && l.safetyDistanceCm.isNone
    then [.safetyDistance] else []) ++
  (if l.necMg.isNone then [.netExplosiveContent] else []) ++
  (if outdoorRequired c ctx.outdoorAppropriate && !l.outdoorOnly then [.outdoorOnly] else []) ++
  (if specialistNoticeRequired c && !l.specialistNotice then [.specialistNotice] else []) ++
  (if l.languageAndLegibility then [] else [.languageAndLegibility])

/-- Art. 10: the label is complete. -/
def labelCompliant (ctx : LabelContext) (l : Label) : Bool := (missingItems ctx l).isEmpty

/-- Art. 10(2), last sentence: a compliant label always shows the net explosive content. -/
theorem compliant_shows_nec (ctx : LabelContext) (l : Label) (h : labelCompliant ctx l = true) :
    l.necMg.isSome = true := by
  cases hn : l.necMg with
  | some _ => rfl
  | none => simp [labelCompliant, missingItems, hn] at h

/-- Art. 10(3)(c): a compliant F3 label always shows a safety distance. -/
theorem F3_shows_distance (ctx : LabelContext) (l : Label) (hc : ctx.category = .F3)
    (h : labelCompliant ctx l = true) : l.safetyDistanceCm.isSome = true := by
  cases hn : l.safetyDistanceCm with
  | some _ => rfl
  | none => simp [labelCompliant, missingItems, hn, hc, distanceRequired] at h

/-- Art. 10(2) to (4): a complete F3 label (non-vacuity). -/
def sampleF3Label : Label :=
  { minAge := some 18, category := some .F3, yearOfProduction := some 2026,
    safetyDistanceCm := some 1500, necMg := some 180000, outdoorOnly := true }

/-- Art. 10: the sample F3 label is compliant. -/
theorem sampleF3Label_ok :
    labelCompliant { category := .F3, requiredAge := some 18 } sampleF3Label = true := by decide

/-- Art. 10(3), (4) counterexample: P2 articles need no "specialists only" notice on the label,
    although Art. 7(3) reserves them to specialists. -/
theorem P2_no_specialist_notice :
    labelCompliant { category := .P2 }
      { category := some .P2, necMg := some 500, specialistNotice := false } = true := by decide

/-- Art. 10(5), Art. 11(2): where the information goes when the article is too small. -/
inductive LabelCarrier where
  | article | smallestPackaging | packaging
  deriving DecidableEq, Repr

/-- Art. 10(5) and Art. 11(2): the carrier of the label. -/
def labelCarrier (forVehicle sufficientSpace : Bool) : LabelCarrier :=
  if sufficientSpace then .article else if forVehicle then .packaging else .smallestPackaging

/-- Art. 11: the label of pyrotechnic articles for vehicles. -/
structure VehicleLabel where
  /-- Arts. 11(1), 8(6): manufacturer's details. -/
  manufacturer : Bool := true
  /-- Art. 11(1): name and type. -/
  nameAndType : Bool := true
  /-- Art. 11(1): registration number. -/
  registrationNumber : Bool := true
  /-- Art. 11(1): product, batch or serial number. -/
  batchNumber : Bool := true
  /-- Art. 11(1): safety instructions. -/
  safetyInstructions : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1), (3): compliance of the label, with the safety data sheet (REACH Annex II) for
    professional users. -/
def vehicleLabelCompliant (l : VehicleLabel) (instructionsNecessary professionalUser
    sdsSuppliedInRequestedLanguage : Bool) : Bool :=
  l.manufacturer && l.nameAndType && l.registrationNumber && l.batchNumber &&
    (!instructionsNecessary || l.safetyInstructions) &&
    (!professionalUser || sdsSuppliedInRequestedLanguage)

/-- Arts. 10 and 11: a vehicle article needs neither an age nor a net explosive content on its
    label. -/
theorem vehicle_label_minimal : vehicleLabelCompliant {} false false false = true := rfl

/-! ## Essential safety requirements with figures (Annex I) -/

/-- Annex I point 5.A.1: minimum safety distance in centimetres for F1 to F3. -/
def minSafetyDistanceCm : Category → Option Nat
  | .F1 => some 100
  | .F2 => some 800
  | .F3 => some 1500
  | _ => none

/-- Annex I point 5.A.1: maximum noise level, dB (A, imp), at the safety distance. -/
def maxNoiseDb : Category → Option Nat
  | .F1 | .F2 | .F3 => some 120
  | _ => none

/-- Annex I point 5.A.1(a)(iv): maximum silver fulminate in an F1 throwdown, in tenths of a
    milligram (2.5 mg). -/
def maxSilverFulminateTenthMg : Nat := 25

/-- Annex I point 5.A.1: the measured facts of a firework. -/
structure Firework where
  /-- Art. 6(1): the category assigned by the manufacturer. -/
  category : Category
  /-- Annex I point 5.A.1: safety distance in centimetres. -/
  safetyDistanceCm : Nat
  /-- Annex I point 5.A.1(a)(i), (b)(i), (c)(i): a smaller distance is appropriate. -/
  smallerDistanceAppropriate : Bool := false
  /-- Annex I point 5.A.1: noise level at the safety distance, dB (A, imp). -/
  noiseDb : Nat
  /-- Annex I point 5.A.1(a)(iii): banger, banger battery, flash banger or flash banger
      battery. -/
  banger : Bool := false
  /-- Annex I point 5.A.1(a)(iv): silver fulminate in a throwdown, tenths of a mg. -/
  silverFulminateTenthMg : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I point 5.A.1: the quantified requirements are met. -/
def Firework.meetsAnnexI5A1 (f : Firework) : Bool :=
  (match minSafetyDistanceCm f.category with
    | some d => decide (d ≤ f.safetyDistanceCm) || f.smallerDistanceAppropriate
    | none => true) &&
  (match maxNoiseDb f.category with
    | some n => decide (f.noiseDb ≤ n)
    | none => true) &&
  (f.category != .F1 || (!f.banger && decide (f.silverFulminateTenthMg ≤ maxSilverFulminateTenthMg)))

/-- Annex I point 5.A.1: the minimum safety distance grows with the category. -/
theorem minSafetyDistance_mono :
    minSafetyDistanceCm .F1 = some 100 ∧ minSafetyDistanceCm .F2 = some 800 ∧
    minSafetyDistanceCm .F3 = some 1500 := ⟨rfl, rfl, rfl⟩

/-- Annex I point 5.A.1(a)(iii): no banger is an F1 firework. -/
theorem no_F1_banger (f : Firework) (hc : f.category = .F1) (hb : f.banger = true) :
    f.meetsAnnexI5A1 = false := by
  simp [Firework.meetsAnnexI5A1, hc, hb]

/-- Annex I point 4: the facts on detonative explosives. -/
structure Detonative where
  /-- Annex I point 4: contains detonative explosives other than black powder and flash
      composition. -/
  containsOther : Bool := false
  /-- Annex I point 4(a): the detonative explosive can be easily extracted. -/
  easilyExtracted : Bool := false
  /-- Annex I point 4(b): (P1) the article can function in a detonative manner;
      point 4(c): (F4, T2, P2) it is designed or intended to function in a detonative manner. -/
  detonates : Bool := false
  /-- Annex I point 4(b), (c): it can, as designed and manufactured, initiate secondary
      explosives. -/
  initiatesSecondary : Bool := false
  deriving DecidableEq, Repr

/-- Annex I point 4 (applicable from 4 July 2013, Art. 47(2)). -/
def meetsAnnexI4 (c : Category) (d : Detonative) : Bool :=
  !d.containsOther ||
    (match c with
      | .P1 | .P2 | .T2 | .F4 => !d.easilyExtracted && (!d.detonates || !d.initiatesSecondary)
      | _ => false)

/-- Annex I point 4: F1 to F3 and T1 may not contain other detonative explosives at all. -/
theorem consumer_fireworks_no_detonative (c : Category) (d : Detonative)
    (hc : c = .F1 ∨ c = .F2 ∨ c = .F3 ∨ c = .T1) (hd : d.containsOther = true) :
    meetsAnnexI4 c d = false := by
  rcases hc with h | h | h | h <;> simp [meetsAnnexI4, h, hd]

/-! ## Conformity assessment and CE marking (Arts. 17 to 20, Annexes II and III) -/

/-- Art. 17, Annex II: the procedures available. -/
inductive Procedure where
  /-- Art. 17(a)(i): Module B plus Module C2. -/
  | BC2
  /-- Art. 17(a)(ii): Module B plus Module D. -/
  | BD
  /-- Art. 17(a)(iii): Module B plus Module E. -/
  | BE
  /-- Art. 17(b): Module G, unit verification. -/
  | G
  /-- Art. 17(c): Module H, full quality assurance, only for F4. -/
  | H
  deriving DecidableEq, Repr

/-- Art. 17: the procedure is open for the category. -/
def Procedure.allowed (c : Category) : Procedure → Bool
  | .H => c == .F4
  | _ => true

/-- Art. 17: all procedures, in the order of the text. -/
def allProcedures : List Procedure := [.BC2, .BD, .BE, .G, .H]

/-- Art. 17: the procedures open for a category. -/
def allowedProcedures (c : Category) : List Procedure := allProcedures.filter (·.allowed c)

/-- Art. 17(c): Module H only for F4 fireworks. -/
theorem H_only_F4 (c : Category) (h : Procedure.H.allowed c = true) : c = .F4 := by
  cases c <;> simp_all [Procedure.allowed]

/-- Art. 17: F4 has five procedures, every other category four. -/
theorem allowed_count (c : Category) :
    (allowedProcedures c).length = if c = .F4 then 5 else 4 := by
  cases c <;> decide

/-- Annex II: every procedure involves a notified body in the production control phase
    (C2 supervised checks, D, E, H quality system audits, G unit verification). -/
def Procedure.notifiedBodyInProduction : Procedure → Bool
  | _ => true

/-- Art. 20(3): the CE marking is always followed by the notified body's number. -/
theorem nbNumber_always (p : Procedure) : p.notifiedBodyInProduction = true := by
  cases p <;> rfl

/-- Arts. 19 and 20: the facts of a CE marking on a pyrotechnic article. -/
structure CEMarking where
  /-- Art. 19, Art. 30 of Regulation 765/2008: the general rules of affixing. -/
  affixing : Accreditation.CEAffixing := {}
  /-- Art. 20(1): affixed to the article itself. -/
  onArticle : Bool := true
  /-- Art. 20(1): affixing to the article is not possible or not warranted. -/
  articleUnsuitable : Bool := false
  /-- Art. 20(1): affixed to the packaging and to the accompanying documents. -/
  onPackagingAndDocuments : Bool := false
  /-- Art. 20(2): the date of affixing. -/
  affixedOn : Date
  /-- Art. 20(3): followed by the identification number of the notified body. -/
  nbNumberFollows : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 8(2), 19, 20(1) to (3): the CE marking is correctly affixed for an article placed on
    the market on `placed` after procedure `p`. -/
def CEMarking.compliant (m : CEMarking) (p : Procedure) (placed : Date) : Bool :=
  m.affixing.lawful && m.affixing.affixedBy == .manufacturer &&
    (m.onArticle || (m.articleUnsuitable && m.onPackagingAndDocuments)) &&
    decide (m.affixedOn ≤ placed) && (!p.notifiedBodyInProduction || m.nbNumberFollows)

/-- Art. 20(3): a compliant CE marking always carries the notified body's number. -/
theorem compliant_has_nbNumber (m : CEMarking) (p : Procedure) (d : Date)
    (h : m.compliant p d = true) : m.nbNumberFollows = true := by
  cases p <;> simp_all [CEMarking.compliant, Procedure.notifiedBodyInProduction]

/-- Art. 20(2): a CE marking affixed after placing on the market is not compliant. -/
theorem late_ce_not_compliant (m : CEMarking) (p : Procedure) (d : Date) (h : d < m.affixedOn) :
    m.compliant p d = false := by
  have : ¬ m.affixedOn ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [CEMarking.compliant, this]

/-- Art. 8(2), Art. 3(12): an authorised representative cannot affix the marking under this
    Directive, although Regulation 765/2008 would allow it. -/
theorem no_authorised_representative (p : Procedure) (d : Date) :
    ({ affixing := { affixedBy := .authorisedRepresentative }, affixedOn := d } : CEMarking).compliant
      p d = false := by
  simp [CEMarking.compliant]

/-- Art. 18(2), Annex III: the elements of the EU declaration of conformity. -/
structure Declaration where
  /-- Annex III point 1: registration number under Art. 9. -/
  registrationNumber : Bool := true
  /-- Annex III point 2: product, batch or serial number. -/
  batchNumber : Bool := true
  /-- Annex III point 3: name and address of the manufacturer. -/
  manufacturer : Bool := true
  /-- Annex III point 4: sole responsibility of the manufacturer. -/
  soleResponsibility : Bool := true
  /-- Annex III point 5: object of the declaration. -/
  object : Bool := true
  /-- Annex III point 6: conformity with Union harmonisation legislation. -/
  conformityStatement : Bool := true
  /-- Annex III point 7: harmonised standards or other specifications. -/
  standards : Bool := true
  /-- Annex III point 8: notified body, its number, intervention and certificate. -/
  notifiedBody : Bool := true
  /-- Art. 18(2): translated into the language(s) required by the Member State. -/
  translated : Bool := true
  /-- Art. 18(3): number of Union acts requiring a declaration. -/
  actsRequiringDeclaration : Nat := 1
  /-- Art. 18(3): number of declarations drawn up. -/
  declarationsDrawnUp : Nat := 1
  deriving DecidableEq, Repr

/-- Art. 18(1) to (3), Annex III: the declaration is complete; a single declaration covers all
    Union acts. -/
def Declaration.complete (d : Declaration) : Bool :=
  d.registrationNumber && d.batchNumber && d.manufacturer && d.soleResponsibility && d.object &&
    d.conformityStatement && d.standards && d.notifiedBody && d.translated &&
    d.declarationsDrawnUp == 1

/-- Art. 18(3) counterexample: two separate declarations for two Union acts are not allowed. -/
theorem two_declarations_bad :
    ({ actsRequiringDeclaration := 2, declarationsDrawnUp := 2 } : Declaration).complete = false :=
  rfl

/-! ## Notified bodies and national measures: periods (Arts. 29(5), 39(7)) -/

/-- Art. 29(5): the objection period, two weeks with an accreditation certificate and two
    months without. -/
def objectionPeriod (accredited : Bool) : Reg1182_71.Period :=
  if accredited then .weeks 2 else .months 2

/-- Art. 29(5): the first day on which the body may act as a notified body, absent
    objections. -/
def mayActFrom (hol : List Date) (notified : Date) (accredited : Bool) : Date :=
  (Reg1182_71.periodEndDate hol notified (objectionPeriod accredited)).addDays 1

/-- Art. 39(7): the provisional measure is deemed justified once three months from receipt of
    the information have run without objection. -/
def deemedJustified (hol : List Date) (received : Date) (objectionRaised : Bool) (today : Date) :
    Bool :=
  !objectionRaised && decide (Reg1182_71.periodEnd hol received (.months 3) < today.toDays)

/-- Art. 39(7): an objection prevents the measure from being deemed justified. -/
theorem objection_blocks (hol : List Date) (r t : Date) : deemedJustified hol r true t = false :=
  rfl

/-! ## Formal non-compliance (Art. 42) -/

/-- Art. 42(1)(a) to (h): the findings of formal non-compliance. -/
inductive FormalDefect where
  | ceViolation | ceMissing | nbNumberDefect | noDeclaration | declarationIncorrect
  | technicalDocumentation | contactDetails | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 42: the Member State's response. -/
inductive FormalResponse where
  | none | requireEnd | restrictOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 42(1), (2): the response to the findings. -/
def formalResponse (defects : List FormalDefect) (persists : Bool) : FormalResponse :=
  if defects.isEmpty then .none else if persists then .restrictOrWithdraw else .requireEnd

/-- Art. 42(2): restriction only after the non-compliance persists. -/
theorem restrict_only_if_persists (ds : List FormalDefect) :
    formalResponse ds false ≠ .restrictOrWithdraw := by
  unfold formalResponse; split <;> simp

/-! ## Transitional provisions (Art. 46) -/

/-- Art. 46(1): articles conforming to Directive 2007/23/EC placed on the market before
    1 July 2015 may still be made available. -/
def legacyMayBeMadeAvailable (conforms2007_23 : Bool) (placed : Date) : Bool :=
  conforms2007_23 && decide (placed < applicationDate)

/-- Art. 46(2), (3): the cut-off date for grants of national authorisations. -/
def grantCutoff (c : Category) : Date :=
  match c with
  | .F1 | .F2 | .F3 => ⟨2010, 7, 4⟩
  | _ => ⟨2013, 7, 4⟩

/-- Art. 46(2), (3): the long stop of 4 July 2017. -/
def longStop : Date := ⟨2017, 7, 4⟩

/-- Art. 46(2) to (4): a national authorisation granted on `granted`, expiring on `expiry` (if
    any), is still valid on `d`. -/
def nationalAuthorisationValid (c : Category) (v : VehicleUse) (granted : Date)
    (expiry : Option Date) (d : Date) : Bool :=
  decide (granted < grantCutoff c) && expiry.all (fun e => decide (d < e)) &&
    ((v.forVehicle && (c == .P1 || c == .P2)) || decide (d < longStop))

/-- Art. 46(2), (3): apart from vehicle articles, no national authorisation survives
    4 July 2017. -/
theorem no_authorisation_after_longStop (c : Category) (v : VehicleUse) (g : Date)
    (e : Option Date) (d : Date) (hv : v.forVehicle = false) (hd : longStop ≤ d) :
    nationalAuthorisationValid c v g e d = false := by
  have : ¬ d < longStop := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  simp [nationalAuthorisationValid, hv, this]

end EuLaw.InternalMarket.Pyrotechnics
