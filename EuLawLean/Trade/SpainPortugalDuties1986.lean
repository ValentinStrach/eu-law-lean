import EuLawLean.Institutions.OfficialJournal

/-!
# Anti-dumping duties on imports into Spain and Portugal

Council Regulation (EEC) No 2336/86 of 24 July 1986 concerning the existing anti-dumping duties
applicable to imports from third countries into Spain and Portugal (OJ L 203, 26.7.1986, p. 8),
version 31986R2336, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1986/2336/oj

Checked figures and rules:
* Art. 1: an anti-dumping duty in force on 31 December 1985 is collected on imports into Spain
  or Portugal only to the extent that the national customs duty plus the anti-dumping duty does
  not exceed the Common Customs Tariff duty plus the anti-dumping duty, that is while the
  national duty is not above the tariff duty; otherwise the collection is cut by the excess.
* Art. 2: entry into force on the third day following publication, 29 July 1986 for the OJ of
  26 July 1986; duties collected since 1 January 1986 are refunded to the extent that they
  exceed the sum payable under Art. 1; the Regulation applies until the Spanish or Portuguese
  customs duty reaches the Common Customs Tariff level.

Assumptions:
* The duties are modelled as natural numbers in a common unit (no currency).

Not modelled: the individual anti-dumping duties and the customs duties, which are given as
data of the products concerned.
-/

namespace EuLaw.Trade.SpainPortugalDuties1986

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the collection cap -/

/-- Art. 1: the anti-dumping duty collected, given the Spanish or Portuguese customs duty, the
    anti-dumping duty and the Common Customs Tariff duty. -/
def collected (nationalDuty adDuty cctDuty : Nat) : Nat :=
  if nationalDuty ≤ cctDuty then adDuty else cctDuty + adDuty - nationalDuty

/-- Art. 1: while the national duty is not above the tariff duty, the whole anti-dumping duty
    is collected. -/
theorem full_collection (ad cct : Nat) (n : Nat) (h : n ≤ cct) :
    collected n ad cct = ad := by
  simp [collected, h]

/-- Art. 1: a higher national duty cuts the collection by the excess. -/
theorem reduced_collection (ad cct n : Nat) (h : cct < n) :
    collected n ad cct = cct + ad - n := by
  simp [collected, Nat.not_le.mpr h]

/-- Art. 1: never more than the anti-dumping duty itself is collected. -/
theorem collected_le_ad (n ad cct : Nat) : collected n ad cct ≤ ad := by
  unfold collected
  split
  · exact Nat.le_refl _
  · rename_i h
    omega

/-- Art. 1: with the national duty equal to the tariff duty the whole duty is collected. -/
theorem equal_duties (ad n : Nat) : collected n ad n = ad := by
  simp [collected]

/-! ## Art. 2: refund and temporal scope -/

/-- Art. 2: the amount refunded, the excess of what was collected over the sum payable. -/
def refundDue (collected payable : Nat) : Nat :=
  if payable ≤ collected then collected - payable else 0

/-- Art. 2: with an excess, the refund is the excess. -/
theorem refund_with_excess (c p : Nat) (h : p ≤ c) : refundDue c p = c - p := by
  simp [refundDue, h]

/-- Art. 2: without excess there is nothing to refund. -/
theorem no_refund_without_excess (c p : Nat) (h : c < p) : refundDue c p = 0 := by
  simp [refundDue, Nat.not_le.mpr h]

/-- Art. 2: the special rule applies until the national duty reaches the tariff duty. -/
def appliesUntil (nationalDuty cctDuty : Nat) : Bool :=
  decide (nationalDuty < cctDuty)

/-- Art. 2: with the national duty at the tariff level the rule no longer applies, which is
    also where the full collection of Art. 1 holds. -/
theorem ends_at_tariff_level (n : Nat) :
    appliesUntil n n = false ∧ collected n 10 n = 10 := by
  constructor <;> simp [appliesUntil, collected]

/-! ## Art. 2: entry into force -/

/-- Art. 2: publication on 26 July 1986 (OJ L 203). -/
def published : Date := ⟨1986, 7, 26⟩

/-- Art. 2: adoption on 24 July 1986. -/
def adopted : Date := ⟨1986, 7, 24⟩

/-- Art. 2: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 2: 29 July 1986. -/
theorem entry_eq : entryDate = ⟨1986, 7, 29⟩ := by decide

/-- Art. 2: exactly three days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 3 :=
  entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 2: adopted two days before publication. -/
theorem adopted_before_publication : adopted.toDays + 2 = published.toDays := by decide

end EuLaw.Trade.SpainPortugalDuties1986
