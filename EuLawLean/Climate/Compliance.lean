import EuLawLean.Time.Calendar

/-!
# Directive 2003/87/EC (EU ETS): surrender, excess emissions penalty, maritime transport

Source: consolidated version 02003L0087-20240301, retrieved from CELLAR on 10 December 2026
(no later amendment of these provisions; see `EuLaw.Climate.Cap`).

## Surrender, Art. 12(3) as amended by Directive (EU) 2023/959

"by 30 September each year" the operator of each installation, each aircraft operator and each
shipping company surrenders allowances equal to its total (verified) emissions during the
preceding calendar year. The deadline was 30 April until the 2023/959 amendment; the first
30 September deadline was in 2024 (for 2023 emissions).
* Art. 12(3a): no surrender for emissions verified as captured and transported for permanent
  storage (Directive 2009/31/EC).
* Art. 12(3b): no surrender for greenhouse gases permanently chemically bound in a product.

## Penalty, Art. 16(3) and (4)

"The excess emissions penalty shall be EUR 100 for each tonne of carbon dioxide equivalent
emitted for which the operator ... has not surrendered allowances. Payment of the excess
emissions penalty shall not release the operator ... from the obligation to surrender an amount
of allowances equal to those excess emissions when surrendering allowances in relation to the
following calendar year." Art. 16(3a): the same applies to shipping companies. Art. 16(4): for
allowances issued from 1 January 2013 the penalty "shall increase in accordance with the
European index of consumer prices". Art. 16(2): names of those in breach are published.

Case law:
* C-203/12 *Billerud Karlsborg*, ECLI:EU:C:2013:664: the penalty applies to an operator that has
  not surrendered by the deadline even if it held enough allowances on that date, and a national
  court may not vary its amount on grounds of proportionality.
* C-148/14 *Nordzucker*, ECLI:EU:C:2015:287: Art. 16(3) does not apply to an operator that
  surrendered allowances equal to its emissions as reported and verified under Art. 15, where a
  later check by the authority after the deadline finds them understated; penalties for that case
  are for the Member States under Art. 16(1).

## Maritime transport, Arts. 3ga and 3gb, 12(3-b) and 12(3-e)

* Art. 3ga(1): 50 % of emissions from voyages between a Member State port and a third-country
  port (either direction), 100 % of intra-EU voyages and 100 % of emissions within an EU port of call,
  including emissions at berth.
* Art. 3gb: shipping companies surrender 40 % of verified emissions reported for 2024, 70 % for
  2025, 100 % for 2026 and each year thereafter (the brief's figures are confirmed).
* Art. 12(3-e): until 31 December 2030, 5 % fewer allowances for emissions of ice-class ships
  (IA or IA Super or equivalent).
* Art. 12(3-b): until 31 December 2030, no surrender for voyages between a port in an outermost
  region and a port of the same Member State, or for related activities in either port.
  The Commission illustrates this for Lisbon, Funchal and Porto in
  [Maritime guidance 1, section 2.3.3](https://climate.ec.europa.eu/document/download/31875b4f-39b9-4cde-a4e2-fbb8f65ee703_en?filename=policy_transport_shipping_gd1_maritime_en.pdf#page=20).
* Art. 12(3-d) and (3-c) (small islands, transnational public service contracts) depend on a
  Commission implementing act on request of a Member State; not modelled.

## Arithmetic and assumptions

Emissions and allowances are whole tonnes of CO2 equivalent. Money is in euro cents.
* The indexed penalty rate is `10000 * index / baseIndex` cents per tonne, rounded down; the
  index values (HICP) are inputs: the Commission does not publish an indexed amount in the
  Official Journal, and the Directive does not name the base year (we take the HICP ratio as
  given by the caller).
* Maritime obligations are computed with one division at company level: the sum over ships of
  emissions x voyage share (%) x phase-in (%) x ice-class factor (%), divided by 10^6 and
  rounded down. The Directive does not say how fractions of an allowance are rounded; rounding
  down is an assumption.
* The 5 % ice-class reduction is applied to the phased-in obligation for the ship's emissions.
* Verified emissions are an input; the penalty is computed on the verified figure at the deadline
  (*Nordzucker*).
-/

namespace EuLaw.Climate.Compliance

open EuLaw.Time

/-! ## Deadline -/

/-- Art. 12(3): the surrender deadline for emissions of year `y`: 30 September of the following
    year (from 2024, i.e. for 2023 emissions on), 30 April before. -/
def surrenderDeadline (y : Nat) : Date :=
  if 2023 ≤ y then ⟨y + 1, 9, 30⟩ else ⟨y + 1, 4, 30⟩

/-- Surrender on `d` is in time for emissions of year `y`. -/
def inTime (y : Nat) (d : Date) : Bool := decide (d ≤ surrenderDeadline y)

/-! ## Obligation -/

/-- Annual data of an installation or aircraft operator. -/
structure Report where
  /-- Verified emissions of the year (t CO2e), Art. 15. -/
  verified : Nat
  /-- Art. 12(3a): verified as captured and transported for permanent storage. -/
  stored : Nat := 0
  /-- Art. 12(3b): permanently chemically bound in a product. -/
  bound : Nat := 0
  deriving Repr

/-- Art. 12(3), (3a), (3b): allowances to surrender. -/
def Report.obligation (r : Report) : Nat := r.verified - r.stored - r.bound

/-! ## Penalty -/

/-- Art. 16(3), (4): the excess emissions penalty per tonne, in euro cents, indexed by the ratio
    `index / baseIndex` of the European index of consumer prices. -/
def penaltyRate (index baseIndex : Nat) : Nat := 10000 * index / baseIndex

/-- The tonnes not covered by allowances surrendered in time. Under *Billerud Karlsborg*,
    allowances held but not surrendered count for nothing; allowances surrendered late count for
    nothing either. -/
def shortfall (obligation surrenderedInTime : Nat) : Nat := obligation - surrenderedInTime

/-- Art. 16(3): the excess emissions penalty in euro cents. -/
def penalty (rate obligation surrenderedInTime : Nat) : Nat :=
  shortfall obligation surrenderedInTime * rate

/-- Art. 16(3), last sentence: the next year's surrender includes the excess emissions; the
    penalty does not release from it. -/
def nextYearObligation (nextObligation shortfallNow : Nat) : Nat := nextObligation + shortfallNow

/-- Art. 16(2): the name is published when the operator fails to surrender enough in time. -/
def publishName (obligation surrenderedInTime : Nat) : Bool :=
  decide (surrenderedInTime < obligation)

/-! ## Maritime transport -/

/-- Art. 3gb: phase-in, in percent of verified emissions. -/
def phaseIn (y : Nat) : Nat :=
  if y < 2024 then 0 else if y = 2024 then 40 else if y = 2025 then 70 else 100

/-- Emissions of one ship in a year, by type of voyage (t CO2e). -/
structure Ship where
  /-- Voyages between two ports of Member States (other than `outermost`). -/
  intraEU : Nat := 0
  /-- Voyages between a Member State port and a third-country port, either direction. -/
  extraEU : Nat := 0
  /-- All emissions within Member State ports of call, including at berth and movements
      within port. The historical field name is retained for existing callers. -/
  atBerth : Nat := 0
  /-- Voyages between an outermost-region port and a port of the same Member State (Art. 12(3-b)). -/
  outermost : Nat := 0
  /-- Ice class IA or IA Super or equivalent (Art. 12(3-e)). -/
  iceClass : Bool := false
  /-- Art. 12(3-b): part of the in-port total above attributable to activities related
      to qualifying same-State outermost voyages. Each activity is counted once. -/
  outermostRelatedInPort : Nat := 0
  deriving Repr

/-- Art. 3ga(1) and 12(3-b): emissions in scope, in hundredths of a tonne. -/
def Ship.scope (s : Ship) (y : Nat) : Nat :=
  let portAndOutermost := if y ≤ 2030 then s.atBerth - s.outermostRelatedInPort
    else s.atBerth + s.outermost
  100 * s.intraEU + 50 * s.extraEU + 100 * portAndOutermost

/-- Art. 12(3-b): the in-port exemption is capped by in-port emissions. Even an
    overstated attribution cannot reduce unrelated intra-EU or third-country voyage emissions. -/
theorem Ship.voyage_scope_floor (s : Ship) (y : Nat) :
    100 * s.intraEU + 50 * s.extraEU ≤ s.scope y := by
  simp [Ship.scope]

/-- Art. 12(3-b): all the in-port and associated voyage emissions enter the scope for
    reporting years after the end of 2030, independently of their earlier eligibility. -/
theorem Ship.scope_after_outermost_derogation (s : Ship) (y : Nat) (after : 2030 < y) :
    s.scope y = 100 * s.intraEU + 50 * s.extraEU + 100 * (s.atBerth + s.outermost) := by
  simp [Ship.scope, Nat.not_le_of_lt after]

/-- Art. 12(3-e): ice-class factor in percent. -/
def Ship.iceFactor (s : Ship) (y : Nat) : Nat := if s.iceClass && y ≤ 2030 then 95 else 100

/-- The ship's obligation scaled by 10^6 (share x phase-in x ice factor). -/
def Ship.scaled (s : Ship) (y : Nat) : Nat := s.scope y * phaseIn y * s.iceFactor y

/-- Arts. 3ga, 3gb, 12(3)(c): allowances a shipping company surrenders for emissions of year
    `y`, rounded down. -/
def shippingObligation (ships : List Ship) (y : Nat) : Nat :=
  (ships.map (fun s => s.scaled y)).sum / 1000000

/-! ## Theorems -/

/-- From 2023 emissions on, the deadline is 30 September of the following year. -/
theorem deadline_september (y : Nat) (h : 2023 ≤ y) : surrenderDeadline y = ⟨y + 1, 9, 30⟩ := by
  simp [surrenderDeadline, h]

/-- Art. 16(3): no penalty when all allowances are surrendered in time. -/
theorem penalty_zero_of_full (rate o s : Nat) (h : o ≤ s) : penalty rate o s = 0 := by
  simp [penalty, shortfall, Nat.sub_eq_zero_of_le h]

/-- Art. 16(3): any shortfall is penalised (with a positive rate); with *Billerud Karlsborg*,
    holding allowances does not help, only surrender in time counts. -/
theorem penalty_pos (rate o s : Nat) (hr : 0 < rate) (h : s < o) : 0 < penalty rate o s := by
  simp only [penalty, shortfall]
  exact Nat.mul_pos (by omega) hr

/-- The penalty is EUR 100 per tonne short before indexation. -/
theorem penalty_unindexed (o s : Nat) : penalty (penaltyRate 1 1) o s = (o - s) * 10000 := by
  simp [penalty, shortfall, penaltyRate]

/-- The penalty never decreases with the shortfall. -/
theorem penalty_mono_obligation (rate : Nat) {o o' : Nat} (s : Nat) (h : o ≤ o') :
    penalty rate o s ≤ penalty rate o' s := by
  simp only [penalty, shortfall]
  exact Nat.mul_le_mul_right _ (by omega)

/-- Surrendering more in time never increases the penalty. -/
theorem penalty_antitone_surrender (rate o : Nat) {s s' : Nat} (h : s ≤ s') :
    penalty rate o s' ≤ penalty rate o s := by
  simp only [penalty, shortfall]
  exact Nat.mul_le_mul_right _ (by omega)

/-- Art. 16(4): a higher consumer price index never lowers the penalty rate. -/
theorem penaltyRate_mono {i i' : Nat} (b : Nat) (h : i ≤ i') :
    penaltyRate i b ≤ penaltyRate i' b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 16(3), (4): the penalty never decreases with the index. -/
theorem penalty_mono_index {i i' : Nat} (b o s : Nat) (h : i ≤ i') :
    penalty (penaltyRate i b) o s ≤ penalty (penaltyRate i' b) o s :=
  Nat.mul_le_mul_left _ (penaltyRate_mono b h)

/-- Art. 16(3): paying the penalty does not release: over two years the allowances due equal the
    emissions of both years, whatever was surrendered in the first. -/
theorem penalty_does_not_release (o1 o2 s1 : Nat) (h : s1 ≤ o1) :
    s1 + nextYearObligation o2 (shortfall o1 s1) = o1 + o2 := by
  simp only [nextYearObligation, shortfall]; omega

/-- Names are published exactly when a penalty is due (positive rate). -/
theorem publish_iff_penalty (rate o s : Nat) (hr : 0 < rate) :
    publishName o s = true ↔ 0 < penalty rate o s := by
  simp only [publishName, decide_eq_true_eq, penalty, shortfall]
  constructor
  · intro h; exact Nat.mul_pos (by omega) hr
  · intro h
    rcases Nat.lt_or_ge s o with h' | h'
    · exact h'
    · rw [Nat.sub_eq_zero_of_le h', Nat.zero_mul] at h; exact absurd h (Nat.lt_irrefl 0)

/-- Art. 12(3a), (3b): captured or bound emissions never increase the obligation. -/
theorem obligation_le_verified (r : Report) : r.obligation ≤ r.verified := by
  simp only [Report.obligation]; omega

/-- Art. 3gb: the maritime phase-in never decreases. -/
theorem phaseIn_mono {a b : Nat} (h : a ≤ b) : phaseIn a ≤ phaseIn b := by
  simp only [phaseIn]; split <;> split <;> (try split) <;> (try split) <;>
    (try split) <;> (try split) <;> omega

/-- Art. 3gb: full surrender from 2026. -/
theorem phaseIn_full (y : Nat) (h : 2026 ≤ y) : phaseIn y = 100 := by
  simp only [phaseIn]; split <;> (try split) <;> (try split) <;> omega

theorem Ship.scope_mono (s : Ship) {a b : Nat} (h : a ≤ b) : s.scope a ≤ s.scope b := by
  simp only [Ship.scope]; split <;> split <;> omega

theorem Ship.iceFactor_mono (s : Ship) {a b : Nat} (h : a ≤ b) :
    s.iceFactor a ≤ s.iceFactor b := by
  simp only [Ship.iceFactor]
  cases s.iceClass <;> simp <;> split <;> split <;> omega

theorem Ship.scaled_mono (s : Ship) {a b : Nat} (h : a ≤ b) : s.scaled a ≤ s.scaled b :=
  Nat.mul_le_mul (Nat.mul_le_mul (s.scope_mono h) (phaseIn_mono h)) (s.iceFactor_mono h)

theorem sum_map_le {f g : Ship → Nat} (l : List Ship) (h : ∀ s, f s ≤ g s) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons x xs ih => simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add (h x) ih

/-- Arts. 3gb, 12(3-b), 12(3-e): for the same emissions, a shipping company never surrenders
    less in a later year (the phase-in rises, and the ice-class and outermost-region derogations
    end after 2030). -/
theorem shippingObligation_mono (ships : List Ship) {a b : Nat} (h : a ≤ b) :
    shippingObligation ships a ≤ shippingObligation ships b :=
  Nat.div_le_div_right (sum_map_le ships fun s => s.scaled_mono h)

/-- Art. 3ga(1): a tonne on an intra-EU voyage is never covered less than one on a voyage to or
    from a third country. -/
theorem intra_ge_extra (t y : Nat) :
    ({ extraEU := t } : Ship).scope y ≤ ({ intraEU := t } : Ship).scope y := by
  simp only [Ship.scope]; split <;> omega

/-- Before 2024, shipping companies surrender nothing. -/
theorem shipping_before_2024 (ships : List Ship) (y : Nat) (h : y < 2024) :
    shippingObligation ships y = 0 := by
  have : ∀ s : Ship, s.scaled y = 0 := fun s => by simp [Ship.scaled, phaseIn, h]
  have h0 : (ships.map (fun s => s.scaled y)).sum = 0 := by
    induction ships with
    | nil => rfl
    | cons x xs ih => simp only [List.map_cons, List.sum_cons, this x, ih]
  simp [shippingObligation, h0]

end EuLaw.Climate.Compliance
