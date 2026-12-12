import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2001/51/EC: carrier liability (Article 26 of the Schengen Convention)

Council Directive 2001/51/EC of 28 June 2001 supplementing the provisions of Article 26 of the
Convention implementing the Schengen Agreement of 14 June 1985, OJ L 187, 10.7.2001, p. 45,
ELI <http://data.europa.eu/eli/dir/2001/51/oj>, CELEX 32001L0051.

## Version used

The original text: the Directive has never been amended or consolidated. No pending proposal is
modelled.

## Checked figures and rules

* Art. 2: the carrier's duty to return a third-country national refused entry (Art. 26(1)(a) of
  the Schengen Convention) also applies to a person in transit when the onward carrier refuses
  to take him on board, or when the State of destination refuses him entry and sends him back.
* Art. 3: a carrier unable to return the person must find onward transport immediately and bear
  its cost; if that is not possible, it bears the costs of the stay and of the return.
* Art. 4(1): penalties are dissuasive, effective and proportionate, and either the maximum per
  person carried is at least EUR 5 000, or the minimum per person is at least EUR 3 000, or the
  maximum lump sum per infringement is at least EUR 500 000.
* Art. 4(2): paragraph 1 is without prejudice to obligations towards persons seeking
  international protection.
* Art. 5: other penalties (immobilisation, seizure, confiscation, suspension or withdrawal of the
  operating licence) remain allowed.
* Art. 6: carriers facing penalty proceedings have effective rights of defence and appeal.
* Art. 7(1): transposition by 11 February 2003; Art. 8: entry into force 30 days after
  publication (9 August 2001).

## Assumptions

* Amounts are whole euros; national currencies are taken at their euro equivalent on
  10 August 2001, which is outside the model.
* A national penalty scheme is described by the three figures of Art. 4(1); a missing figure is
  `none`. Whether penalties are dissuasive, effective and proportionate is a Boolean input.
* Whether protection obligations bar a penalty in a given case (Art. 4(2)) is a Boolean input.

Not modelled: the aim (Art. 1), the references to the Directive and the communication of
national provisions (Art. 7(2), (3)) and the addressees (Art. 9).
-/

namespace EuLaw.Migration.CarrierLiability

open EuLaw.Time

/-! ## Dates (Arts. 7 and 8) -/

/-- Publication in OJ L 187 of 10 July 2001. -/
def published : Date := ⟨2001, 7, 10⟩

/-- Art. 8: entry into force 30 days after publication (9 August 2001). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 30))

/-- Art. 7(1): the transposition deadline, 11 February 2003. -/
def transpositionDeadline : Date := ⟨2003, 2, 11⟩

/-- Art. 7(1): national measures adopted on `d` comply with the deadline. -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-! ## Duty to return (Arts. 2 and 3) -/

/-- Art. 2 and Art. 26(1)(a) of the Schengen Convention: why entry was refused. -/
inductive Refusal where
  /-- Entry refused at the external border of the Member State of arrival. -/
  | atArrival
  /-- Art. 2(a): in transit, the carrier to the destination refused to take the person on
  board. -/
  | onwardCarrierRefused
  /-- Art. 2(b): the State of destination refused entry and sent the person back to the Member
  State of transit. -/
  | sentBackByDestination
  /-- In transit, for a reason other than those of Art. 2. -/
  | otherTransit
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 26(1)(a) of the Schengen Convention: the carrier must return the person. -/
def mustReturn : Refusal → Bool
  | .atArrival => true
  | .onwardCarrierRefused => true
  | .sentBackByDestination => true
  | .otherTransit => false

/-- Art. 2: both transit cases trigger the duty to return. -/
theorem transit_cases_return :
    mustReturn .onwardCarrierRefused = true ∧ mustReturn .sentBackByDestination = true :=
  ⟨rfl, rfl⟩

/-- Art. 3: what the carrier owes when the duty to return applies. -/
inductive Duty where
  /-- Return the person itself. -/
  | returnPerson
  /-- Art. 3: find onward transport immediately and bear its cost. -/
  | onwardTransportAtOwnCost
  /-- Art. 3: bear the costs of the stay and of the return. -/
  | stayAndReturnCosts
  deriving DecidableEq, Repr

/-- Art. 3: the carrier's duty, given whether it can return the person and whether immediate
onward transport is possible. -/
def duty (ableToReturn onwardPossible : Bool) : Duty :=
  if ableToReturn then .returnPerson
  else if onwardPossible then .onwardTransportAtOwnCost
  else .stayAndReturnCosts

/-- Art. 3: a carrier unable to return and without onward transport bears the stay and return
costs. -/
theorem stuck_carrier_pays (p : Bool) (h : p = false) : duty false p = .stayAndReturnCosts := by
  simp [duty, h]

/-! ## Penalties (Arts. 4 to 6) -/

/-- Art. 4(1): a national scheme of financial penalties on carriers, in whole euros. -/
structure PenaltyScheme where
  /-- Art. 4(1)(a): the maximum penalty for each person carried, if the scheme sets one. -/
  maxPerPerson : Option Nat := none
  /-- Art. 4(1)(b): the minimum penalty for each person carried, if the scheme sets one. -/
  minPerPerson : Option Nat := none
  /-- Art. 4(1)(c): the maximum lump sum for each infringement, if the scheme sets one. -/
  maxLumpSum : Option Nat := none
  /-- Art. 4(1): the penalties are dissuasive, effective and proportionate. -/
  dissuasive : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): the floor for the maximum penalty per person, EUR 5 000. -/
def maxPerPersonFloor : Nat := 5000

/-- Art. 4(1)(b): the floor for the minimum penalty per person, EUR 3 000. -/
def minPerPersonFloor : Nat := 3000

/-- Art. 4(1)(c): the floor for the maximum lump sum per infringement, EUR 500 000. -/
def lumpSumFloor : Nat := 500000

/-- Whether an optional figure reaches a floor. -/
def reaches (x : Option Nat) (floor : Nat) : Bool :=
  match x with
  | some v => decide (floor ≤ v)
  | none => false

/-- Art. 4(1): the scheme meets one of the three alternative floors and is dissuasive. -/
def PenaltyScheme.compliant (s : PenaltyScheme) : Bool :=
  s.dissuasive &&
    (reaches s.maxPerPerson maxPerPersonFloor || reaches s.minPerPerson minPerPersonFloor ||
      reaches s.maxLumpSum lumpSumFloor)

/-- Art. 4(1)(c): a lump sum of EUR 500 000 suffices on its own. -/
theorem lump_sum_suffices :
    ({ maxLumpSum := some 500000 } : PenaltyScheme).compliant = true := by decide

/-- Art. 4(1): a scheme with no figure at all is never compliant. -/
theorem no_figure_not_compliant (b : Bool) :
    ({ dissuasive := b } : PenaltyScheme).compliant = false := by
  cases b <;> rfl

/-- Art. 4(2): a penalty may be imposed in a case unless the Member State's obligations
towards a person seeking international protection bar it. -/
def penaltyMayApply (seeksProtection protectionBars : Bool) : Bool :=
  !(seeksProtection && protectionBars)

/-- Art. 5: penalties of another kind that Member States may adopt or retain. -/
inductive OtherMeasure where
  /-- Immobilisation of the means of transport. -/
  | immobilisation
  /-- Seizure of the means of transport. -/
  | seizure
  /-- Confiscation of the means of transport. -/
  | confiscation
  /-- Temporary suspension of the operating licence. -/
  | licenceSuspension
  /-- Withdrawal of the operating licence. -/
  | licenceWithdrawal
  deriving DecidableEq, Repr

/-- Art. 5: every measure listed is allowed in addition to financial penalties. -/
def otherMeasureAllowed (_ : OtherMeasure) : Bool := true

/-- Art. 6: penalty proceedings against a carrier respect its rights. -/
def proceedingsCompliant (defence appeal : Bool) : Bool := defence && appeal

/-- Art. 6: proceedings without a right of appeal are not compliant. -/
theorem no_appeal_not_compliant (d : Bool) : proceedingsCompliant d false = false := by
  cases d <;> rfl

/-! ## Arts. 1, 7(2), 7(3) and 9 -/

/-- Art. 1: the Directive supplements Art. 26 of the Schengen Convention and defines conditions
    for its implementation; it does not replace it. -/
def art1Supplements : String := "Art. 26 of the Convention implementing the Schengen Agreement"

/-- Art. 7(2) and (3): the form of the national measures. -/
structure Art7Form where
  /-- Art. 7(2): reference to the Directive in the measures or on their official publication. -/
  referenceMade : Bool
  /-- Art. 7(3): the main provisions communicated to the Commission. -/
  mainProvisionsCommunicated : Bool
  deriving Repr

/-- Art. 7(2) and (3): both formal requirements are met. -/
def Art7Form.ok (f : Art7Form) : Bool := f.referenceMade && f.mainProvisionsCommunicated

/-- Art. 9: addressed to the Member States in accordance with the EC Treaty. -/
def art9Addressees : List String := ["Member States"]

end EuLaw.Migration.CarrierLiability
