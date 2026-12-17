import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 80/2009: Code of Conduct for computerised reservation systems

Source: Regulation (EC) No 80/2009 of the European Parliament and of the Council of
18 December 2008 on a Code of Conduct for computerised reservation systems and repealing
Council Regulation (EEC) No 2299/89, consolidated version of 19 May 2024
(`02009R0080-20240519`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02009R0080-20240519>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).
* Art. 19: entry into force on 29 March 2009.

## Provisions modelled

* Art. 1: the scope, air-transport products in any CRS, and rail-transport products only when
  incorporated alongside air products into the principal display, both cases proved.
* Art. 5(1): the ranking criteria must not relate to carrier identity. Modelled as a ranking
  defined only on service attributes, with the theorem that two carriers of equal attributes
  rank equally whatever their identity, and the multiset of ranks proved invariant under any
  permutation of the presented carriers (`List.Perm.map`).
* Art. 19: entry into force on 29 March 2009, proved to come after the 18 December 2008
  adoption and to fall in the first quarter of 2009.

## Assumptions and readings

* Carrier identity is the name; the ranking function has no access to it by construction.
* Not modelled: the display rules of Annex I, the contract rules of Art. 3, the subscriber
  rules, data protection, fees and the committee provisions.
-/

namespace EuLaw.Transport.CRSCodeOfConduct

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- The transport products the Regulation covers. -/
inductive Product where
  | air
  | rail
  deriving DecidableEq, Repr

/-- Art. 1: air products always, rail products only alongside them in the principal display. -/
def productCovered : Product → Bool → Bool
  | .air, _ => true
  | .rail, alongsideAir => alongsideAir

/-- Air products are covered whatever the display. -/
theorem air_covered (b : Bool) : productCovered .air b = true := by cases b <;> rfl

/-- Rail products are covered when incorporated alongside air products. -/
theorem rail_with_air : productCovered .rail true = true := rfl

/-- And not otherwise. -/
theorem rail_alone_not : productCovered .rail false = false := rfl

/-! ## Art. 5(1): neutrality of the ranking -/

/-- A carrier as the display sees it: an identity and the service attributes. -/
structure Carrier where
  name : String
  serviceAttributes : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): the ranking uses only the service attributes, never the identity. -/
def rank (c : Carrier) : Nat :=
  c.serviceAttributes

/-- Two carriers with the same attributes rank the same, whatever their names. -/
theorem identity_irrelevant (a b : Carrier) (h : a.serviceAttributes = b.serviceAttributes) :
    rank a = rank b := by
  unfold rank
  rw [h]

/-- Any permutation of the presented carriers gives a permutation of the ranks: the display
    order cannot change who is ranked above whom (Art. 5(1), non-discriminatory application). -/
theorem order_irrelevant {l1 l2 : List Carrier} (p : l1.Perm l2) :
    (l1.map rank).Perm (l2.map rank) :=
  p.map rank

/-- A concrete case: reversing two carriers reverses their two ranks. -/
theorem swap_two (a b : Carrier) :
    ([a, b].map rank).Perm ([b, a].map rank) :=
  ((List.Perm.swap a b []).map rank).symm

/-! ## Art. 19: entry into force -/

/-- The Regulation was adopted on 18 December 2008. -/
def adoptionDate : Date := ⟨2008, 12, 18⟩

/-- Art. 19: it entered into force on 29 March 2009. -/
def entryDate : Date := ⟨2009, 3, 29⟩

/-- Entry after adoption. -/
theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-- The entry falls in the first quarter of 2009. -/
theorem first_quarter : entryDate < ⟨2009, 4, 1⟩ := by decide

end EuLaw.Transport.CRSCodeOfConduct
