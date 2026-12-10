import EuLawLean.AirPassenger.Basic

/-!
# Regulation (EU) 2026/2202

Regulation (EU) 2026/2202 of the European Parliament and of the Council of 16 September 2026
amending Regulation (EC) No 261/2004 and Council Regulation (EC) No 2027/97.
OJ L, 2026/2202, 2.10.2026, ELI: http://data.europa.eu/eli/reg/2026/2202/oj
(text read on EUR-Lex: https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026R2202).

Formally this is an amending act, not a recast: its Article 1 rewrites most of Regulation
(EC) No 261/2004 and adds an Annex to it. Below, "Art. n" means Article n of Regulation (EC)
No 261/2004 *as amended*; the point of Article 1 of Regulation (EU) 2026/2202 that inserts it is
given in brackets.

* Art. 3 (Art. 1, point 3): scope, unchanged in substance for this model.
* Art. 5(4)-(5) (Art. 1, point 6): compensation for cancellation, unless notified at least
  14 calendar days before departure, or later with a rerouting departing no more than one hour
  earlier and arriving less than two hours later. The 7-to-14-day tier of the old Art. 5(1)(c)(ii)
  is gone.
* Art. 6(4) (Art. 1, point 7): compensation for a delay at arrival *exceeding* three hours.
  (Under 261/2004 the *Sturgeon* rule was "three hours or more".)
* Art. 6c and Annex (Art. 1, points 8 and 24, and Annex I): extraordinary circumstances, with a
  non-exhaustive list in the Annex; the carrier must also prove a direct causal link and that all
  reasonable measures were taken. Applies to cancellation, delay and missed connection, not to
  denied boarding.
* Art. 7(1) (Art. 1, point 9): 250, 400 or 600 euros by distance band, same bands as before.
* Art. 7(2): the carrier may halve the 600 euro amount if arrival is no more than four hours late,
  after a rerouting or a delay.
* Art. 3 of Regulation (EU) 2026/2202: entry into force on the twentieth day after publication
  (22 October 2026); application from 23 October 2027. No transitional provision.

Not modelled: the early-departure reductions of Art. 7(3), the Greenland exception of Art. 3(7),
diverted flights (Art. 5(6)), missed connections as such (Art. 6b; their delay is measured at the
final destination, which `Disruption.delay` already captures), and the third-country benefits
exception of Art. 3(1)(b).
-/

namespace EuLaw.AirPassenger.Reg2026_2202

/-- Art. 3(1): passengers departing from a Member State, or departing from a third country to a
    Member State on a Union air carrier. -/
def inScope (f : Flight) : Bool :=
  f.departure == .memberState || (f.arrival == .memberState && f.euCarrier)

/-- Art. 7(1): (a) 250 euros up to 1 500 km; (b) 400 euros for intra-Union journeys over
    1 500 km and other journeys between 1 500 and 3 500 km; (c) 600 euros otherwise. -/
def bandAmount (f : Flight) : Euros :=
  if f.distance ≤ 1500 then 250
  else if f.intraEU || f.distance ≤ 3500 then 400
  else 600

/-- Art. 6(4): compensation when the delay at arrival *exceeds* this. -/
def delayThreshold : Minutes := hours 3

/-- Art. 5(5): no compensation if the passenger was informed at least 14 calendar days before
    departure, or later and offered a rerouting departing no more than one hour earlier and
    arriving less than two hours later. -/
def cancellationExempt (noticeDays : Nat) (reroute : Option (Minutes × Minutes)) : Bool :=
  noticeDays ≥ 14 ||
  match reroute with
  | none => false
  | some (earlier, later) => earlier ≤ hours 1 && later < hours 2

/-- Whether the disruption, on its own terms, triggers compensation
    (Art. 4(4), Art. 5(4)-(5), Art. 6(4)). -/
def triggers : Disruption → Bool
  | .delay d => d > delayThreshold
  | .cancellation n r => !cancellationExempt n r
  | .deniedBoarding => true

/-- Art. 7(2): the arrival is at most four hours late, after a delay or a rerouting. -/
def arrivesWithinFourHours : Disruption → Bool
  | .delay d => d ≤ hours 4
  | .cancellation _ (some (_, later)) => later ≤ hours 4
  | _ => false

/-- Compensation owed under Art. 7.
    `extraordinary` is the Art. 6c defence (cancellation and delay only).
    `reduced` says whether the carrier uses its option under Art. 7(2) to halve the 600 euro
    amount when arrival is no more than four hours late. -/
def compensation (f : Flight) (dis : Disruption) (extraordinary : Bool := false)
    (reduced : Bool := false) : Euros :=
  let defence := match dis with
    | .deniedBoarding => false
    | _ => extraordinary
  if inScope f && triggers dis && !defence then
    if reduced && bandAmount f == 600 && arrivesWithinFourHours dis then 300
    else bandAmount f
  else 0

end EuLaw.AirPassenger.Reg2026_2202
