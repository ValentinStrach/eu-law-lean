import EuLawLean.Time.Calendar

/-!
# Directive 79/115/EEC: deep-sea pilots in the North Sea and English Channel

Source: Council Directive 79/115/EEC of 21 December 1978 concerning pilotage of vessels by
deep-sea pilots in the North Sea and English Channel, OJ L 33, 8.2.1979, p. 32, ELI
<http://data.europa.eu/eli/dir/1979/115/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31979L0115>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2 gave the Member States until 1 January 1980 to transpose it.

## Provisions modelled

* Art. 1(1): a vessel using a deep-sea pilot is to be given a pilot holding a certificate of a
  competent authority of one of the coastal Member States, so a certificate from a State that
  is not a Member State is not accepted.
* Art. 1(2): vessels flying a national flag are encouraged to use pilots holding such a
  certificate or an equivalent certificate of another North Sea coastal State, so Norway's
  equivalent certificate is accepted while its certificate is not: the two rules are proved to
  differ.
* Art. 2: transposition not later than 1 January 1980, proved after the adoption of
  21 December 1978 and more than a year later.
* Art. 3: addressed to the Member States, the non-member coastal State proved not to be an
  addressee.

## Assumptions and readings

* The coastal States are the six coastal Member States and Norway, a North Sea coastal State
  that is not a Member State; the type `CoastalState` is this list and membership of the Union
  is modelled by `isMemberState`. Current membership is assumed, as elsewhere in this
  repository.
* "Adequately qualified" is what the certificate certifies (Art. 1(1)); the qualification
  itself is not modelled.
* "Another North Sea coastal State" in Art. 1(2) is read as any coastal State other than the
  certificate holder's own, which the type does not distinguish: only the State delivering the
  certificate is modelled.
-/

namespace EuLaw.Transport.DeepSeaPilots

open EuLaw.Time

/-! ## The States concerned -/

/-- The States of the North Sea and the English Channel the Directive distinguishes: the six
    coastal Member States and Norway. -/
inductive CoastalState where
  | belgium
  | denmark
  | france
  | germany
  | netherlands
  | unitedKingdom
  | norway
  deriving DecidableEq, Repr

/-- Membership of the European Union, as Art. 1 and Art. 3 use it. -/
def CoastalState.isMemberState : CoastalState → Bool
  | .norway => false
  | _ => true

/-- The seven coastal States of the model. -/
def coastalStates : List CoastalState :=
  [.belgium, .denmark, .france, .germany, .netherlands, .unitedKingdom, .norway]

theorem coastalStates_length : coastalStates.length = 7 := rfl

theorem coastalStates_nodup : coastalStates.Nodup := by decide

/-- Exactly one of them is not a Member State. -/
theorem one_non_member : (coastalStates.filter fun s => !s.isMemberState).length = 1 := by
  decide

/-! ## Art. 1: certificates -/

/-- Art. 1(1): a certificate is accepted only when delivered by a competent authority of a
    coastal Member State. -/
def certificateAccepted (certified : Bool) (deliveredBy : CoastalState) : Bool :=
  certified && deliveredBy.isMemberState

/-- Art. 1(2): an equivalent certificate is accepted from another North Sea coastal State,
    whether or not it is a Member State. -/
def equivalentAccepted (equivalent : Bool) (deliveredBy : CoastalState) : Bool :=
  equivalent && coastalStates.contains deliveredBy

/-- A certificate from the Netherlands is accepted. -/
theorem certificate_from_member : certificateAccepted true .netherlands = true := rfl

/-- Norway's certificate is not, since Norway is not a Member State. -/
theorem norway_certificate_refused : certificateAccepted true .norway = false := rfl

/-- Norway's EQUIVALENT certificate is accepted, as another North Sea coastal State. -/
theorem norway_equivalent_accepted : equivalentAccepted true .norway = true := by decide

/-- The two rules differ exactly for the non-member coastal State. -/
theorem norway_equivalent_only :
    certificateAccepted true .norway = false ∧ equivalentAccepted true .norway = true :=
  ⟨rfl, by decide⟩

/-- For a coastal Member State both routes accept. -/
theorem member_both_accepted :
    certificateAccepted true .denmark = true ∧ equivalentAccepted true .denmark = true :=
  ⟨rfl, by decide⟩

/-! ## Art. 2: transposition -/

/-- The Directive is of 21 December 1978 (OJ of 8 February 1979). -/
def adoptionDate : Date := ⟨1978, 12, 21⟩

/-- Art. 2: transposition not later than 1 January 1980. -/
def transpositionDeadline : Date := ⟨1980, 1, 1⟩

theorem adoption_before_deadline : adoptionDate < transpositionDeadline := by decide

/-- The Member States had more than a year to transpose it. -/
theorem more_than_a_year : 365 < transpositionDeadline.toDays - adoptionDate.toDays := by
  decide

/-! ## Art. 3: addressees -/

/-- Art. 3: the Directive is addressed to the Member States. -/
def isAddressee (s : CoastalState) : Bool := s.isMemberState

theorem member_is_addressee : isAddressee .denmark = true := rfl

/-- Norway, not a Member State, is not an addressee. -/
theorem norway_not_addressee : isAddressee .norway = false := rfl

end EuLaw.Transport.DeepSeaPilots