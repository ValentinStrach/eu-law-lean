import EuLawLean.AirPassenger.Basic

/-!
# Regulation (EC) No 261/2004

Compensation for denied boarding, cancellation and long delay of flights.

* Art. 3: scope.
* Art. 5(1)(c): no compensation for a cancellation notified early enough.
* Art. 5(3): no compensation for extraordinary circumstances.
* Art. 7(1): fixed amounts of 250, 400 or 600 euros by distance band.
* Delay compensation is not written in the Regulation: it comes from the Court of Justice,
  Joined Cases C-402/07 and C-432/07 *Sturgeon* (2009), confirmed in C-581/10 *Nelson* (2012):
  an arrival delay of three hours or more gives the same right as a cancellation.
-/

namespace EuLaw.AirPassenger.Reg261

/-- Art. 3(1): the Regulation applies to passengers departing from an airport in a Member State,
    or departing from a third country to a Member State on a Community carrier.
    (The exception for passengers who received benefits in the third country is not modelled.) -/
def inScope (f : Flight) : Bool :=
  f.departure == .memberState || (f.arrival == .memberState && f.euCarrier)

/-- Art. 7(1): the amount by distance band. -/
def bandAmount (f : Flight) : Euros :=
  if f.distance ≤ 1500 then 250
  else if f.intraEU || f.distance ≤ 3500 then 400
  else 600

/-- *Sturgeon*: the arrival delay that opens the right to compensation. -/
def delayThreshold : Minutes := hours 3

/-- Art. 5(1)(c): a cancellation gives no compensation if the passenger was told
    (i) at least two weeks before departure, or
    (ii) between two weeks and seven days before, with a rerouting departing at most two hours
         earlier and arriving less than four hours later, or
    (iii) less than seven days before, with a rerouting departing at most one hour earlier and
         arriving less than two hours later. -/
def cancellationExempt (noticeDays : Nat) (reroute : Option (Minutes × Minutes)) : Bool :=
  noticeDays ≥ 14 ||
  match reroute with
  | none => false
  | some (earlier, later) =>
      (noticeDays ≥ 7 && earlier ≤ hours 2 && later < hours 4) ||
      (earlier ≤ hours 1 && later < hours 2)

/-- Whether the disruption, on its own terms, triggers compensation. -/
def triggers : Disruption → Bool
  | .delay d => d ≥ delayThreshold
  | .cancellation n r => !cancellationExempt n r
  | .deniedBoarding => true

/-- Compensation owed under Art. 7(1), with the *Sturgeon* delay rule.
    `extraordinary` is the Art. 5(3) defence; it does not apply to denied boarding.
    The 50 % reduction of Art. 7(2) for a close rerouting is not modelled here. -/
def compensation (f : Flight) (dis : Disruption) (extraordinary : Bool := false) : Euros :=
  let defence := match dis with
    | .deniedBoarding => false
    | _ => extraordinary
  if inScope f && triggers dis && !defence then bandAmount f else 0

end EuLaw.AirPassenger.Reg261
