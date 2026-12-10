import EuLawLean.AirPassenger.Reg261

/-!
# Regulation (EC) No 261/2004: events triggering assistance

Shared vocabulary for the assistance articles (Art. 8 reimbursement or rerouting, Art. 9 care,
Art. 10 downgrading) and for the Art. 5(3) defence.

`Disruption` (in `Basic.lean`) carries what compensation needs; assistance also needs the delay
at departure (Art. 6(1) is about departure, *Sturgeon* compensation about arrival) and whether
the passenger has to wait until a later day. `Event` carries both, and `Event.toDisruption`
recovers the compensation view, so the two cannot disagree.

Money in this part of the model is in euro cents (`Cents`), since refunds are fractions of a
ticket price.
-/

namespace EuLaw.AirPassenger.Reg261

/-- An amount in euro cents. -/
abbrev Cents := Nat

/-- What happened to the passenger, from the point of view of assistance.

`nextDay` is the condition of Art. 6(1)(ii) and Art. 5(1)(b): the reasonably expected time of
departure (of the delayed flight, or of the rerouting flight) is at least the day after the
previously announced departure. It is a calendar-day comparison, not a 24-hour one, so it is an
input rather than computed from minutes. -/
inductive Event where
  /-- Art. 6: delay beyond the scheduled time of departure (`departureDelay`, what Art. 6
      looks at) leading to `arrivalDelay` at the final destination (what *Sturgeon* looks at). -/
  | delay (departureDelay arrivalDelay : Minutes) (nextDay : Bool)
  /-- Art. 5: cancellation, notified `noticeDays` days ahead, with the rerouting offered if any
      (minutes earlier departure, minutes later arrival), as in `Disruption.cancellation`. -/
  | cancellation (noticeDays : Nat) (reroute : Option (Minutes × Minutes)) (nextDay : Bool)
  /-- Art. 4(3): boarding denied against the passenger's will. For Art. 9(1)(b) ("a stay ...
      becomes necessary") `nextDay` is used as the test (modelling assumption). -/
  | deniedBoarding (nextDay : Bool)
  /-- Art. 4(1): the passenger volunteered to surrender the reservation. Only Art. 8 assistance,
      on top of the benefits agreed with the carrier; no Art. 7 compensation, no Art. 9 care. -/
  | volunteered
  deriving Repr

/-- The compensation view of an event (`none` for a volunteer, who has no Art. 7 right). -/
def Event.toDisruption : Event → Option Disruption
  | .delay _ arrival _ => some (.delay arrival)
  | .cancellation n r _ => some (.cancellation n r)
  | .deniedBoarding _ => some .deniedBoarding
  | .volunteered => none

/-- Compensation under Art. 7 for an event (zero for a volunteer). -/
def Event.compensation (f : Flight) (ev : Event) (extraordinary : Bool := false) : Euros :=
  match ev.toDisruption with
  | none => 0
  | some dis => Reg261.compensation f dis extraordinary

end EuLaw.AirPassenger.Reg261
