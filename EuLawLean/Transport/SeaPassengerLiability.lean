import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.PassengerShips
import EuLawLean.Transport.SeaPassengers

/-!
# Regulation (EC) No 392/2009: liability of carriers of passengers by sea in the event of accidents

Source: Regulation (EC) No 392/2009 of the European Parliament and of the Council of 23 April 2009
on the liability of carriers of passengers by sea in the event of accidents, OJ L 131, 28.5.2009,
p. 24, ELI <http://data.europa.eu/eli/reg/2009/392/oj>, CELEX 32009R0392.

Version used: the consolidated text 02009R0392-20190726, retrieved from CELLAR, which includes
Regulation (EU) 2019/1243 (M1, OJ L 198, 25.7.2019, p. 241: delegated acts in Art. 9 and the new
Art. 9a; Art. 10 is shown only as a deletion mark of M1 after Art. 9a). CELLAR records no amending act after Regulation 2019/1243. Pending proposals were not
checked against their text; none is modelled.

Annex I reproduces the Athens Convention relating to the Carriage of Passengers and their Luggage
by Sea, 1974, as amended by the Protocol of 2002; Annex II reproduces the IMO Reservation and
Guidelines of 19 October 2006, binding under Art. 3(2). Citations of the Convention are written
"Annex I, Art. N" and of the Guidelines "Annex II, point N", so that they never collide with the
Articles of the Regulation itself ("Art. N").

Reused: the ship classes of Art. 4 of Directive 2009/45/EC (`PassengerShips.ShipClass`), the
"more than twelve passengers" test (`PassengerShips.carriesPassengers`), the compensation rule for
mobility equipment of Art. 15 of Regulation (EU) No 1177/2010
(`SeaPassengers.equipmentCompensation`), the entry-into-force rules of Regulation 216/2013
(`OfficialJournal.entryIntoForce`) and the time-limit rules of Regulation 1182/71 for the advance
payment of Art. 6.

## Units

Amounts under the Convention are in hundredths of a unit of account (Special Drawing Right,
Annex I, Art. 9(1)); 250 000 units of account is `25000000`. Amounts in euro (Art. 6) and the
national currency amounts after conversion are in cents. Shares are in basis points. The two are
never compared without the conversion of Annex I, Art. 9(1), whose rate is a parameter.

## Checked figures and rules

* Art. 1(1), (2): the Union regime is the Convention (Annex I) and the IMO Guidelines (Annex II),
  extended to domestic carriage on Class A and B ships; Art. 1(3): Commission proposal on
  Classes C and D by 30 June 2013.
* Art. 2: international carriage (Annex I, Art. 1(9)) and domestic carriage on Class A and B
  ships, with the connecting factors (a) flag or registry, (b) contract made in a Member State,
  (c) departure or destination in a Member State; Member States may extend to all domestic
  sea-going voyages.
* Art. 3(1): the regime is Annex I, Arts. 1, 1bis, 2(2), 3 to 16, 18, 20 and 21, and Annex II;
  Art. 3(2): Annex II is binding.
* Annex I, Art. 1(3): ship means only a seagoing vessel, excluding air-cushion vehicles;
  Art. 1(6): luggage in or on a vehicle is cabin luggage except for Art. 1(8) and Art. 8;
  Art. 1(9): international carriage; Art. 2(2): another convention with mandatory application.
* Annex I, Art. 3(1): shipping incident, strict liability up to 250 000 units of account per
  passenger on each distinct occasion, defences (a) and (b), presumed fault above that amount;
  Art. 3(2): other incidents, fault proved by the claimant; Art. 3(3): cabin luggage, fault,
  presumed for a shipping incident; Art. 3(4): other luggage, presumed fault; Art. 3(5)(a): the
  seven shipping incidents; Art. 3(6): only incidents in the course of the carriage.
* Annex I, Art. 4(1), (4) and Art. 12: carrier and performing carrier, joint and several liability,
  aggregate not above the highest limit, none above its own limit.
* Annex I, Art. 4bis(1): compulsory insurance of at least 250 000 units of account per passenger
  on each distinct occasion, for ships registered in a State Party licensed to carry more than
  twelve passengers; Art. 4bis(2)(f): certificate not valid longer than the security;
  Art. 4bis(3)(b): delegated authority not effective before three months after notification;
  Art. 4bis(6): three months' notice of termination; Art. 4bis(10): direct action, insurer's limit
  250 000 units of account even where the carrier loses the right to limit; Art. 4bis(12), (13),
  (15): flag and port State duties, State-owned ships.
* Annex I, Art. 5: valuables only if deposited for safe-keeping, then up to the limit of Art. 8(3)
  unless a higher limit is agreed. Art. 6: contributory fault, exoneration by the court.
* Annex I, Art. 7(1): 400 000 units of account per passenger on each distinct occasion;
  Art. 7(2): a higher national limit, or none.
* Annex I, Art. 8: cabin luggage 2 250, vehicles including their contents 12 700, other luggage
  3 375 units of account; Art. 8(4): deductibles of at most 330 (damage to a vehicle) and 149 per
  passenger (other luggage).
* Annex I, Art. 9(1): conversion at the value of the Special Drawing Right on the date of the
  judgment or the agreed date. Art. 10: higher agreed limits; interest and costs outside the
  limits. Art. 11: servants and agents. Art. 13: loss of the right to limit for intent or
  recklessness with knowledge. Art. 14: exclusive basis of claims.
* Annex I, Art. 15: written notice of apparent damage at disembarkation or re-delivery, otherwise
  within 15 days; a late notice gives a rebuttable presumption of undamaged receipt; no notice
  needed after a joint survey.
* Annex I, Art. 16: two years, from disembarkation (injury), from the scheduled disembarkation
  (death during carriage), from the death but at most three years from disembarkation (death after
  disembarkation), from the later of disembarkation and scheduled disembarkation (luggage);
  long stop at the earlier of five years from that later date and three years from knowledge;
  extension in writing after the cause of action arose.
* Annex I, Art. 18: nullity of contractual clauses; Art. 20: nuclear damage; Art. 23(7) to (9):
  amendment of the limits, at most three times and at most 6 % a year compound, accepted after
  18 months and in force 18 months later.
* Annex II, points 1.2, 1.6, 1.7 and 2.2.2: for war and terrorism risks, liability and compulsory
  insurance limited to the lower of 250 000 units of account per passenger and 340 million per
  ship on each distinct occasion, distributed in proportion to the established claims; points
  1.5 and 2.2.3: Arts. 10 and 13 still operate; 30 days' notice of cancellation for war cover.
* Art. 4: mobility equipment, liability under Annex I, Art. 3(3), compensation at replacement
  value or repair cost.
* Art. 5: global limitation under national law implementing the LLMC 1976/1996 is unaffected.
* Art. 6: advance payment for death or personal injury caused by a shipping incident, within
  15 days of the identification of the person entitled, at least EUR 21 000 for a death; not a
  recognition of liability; set off; refundable only in the listed cases.
* Art. 7: information at all points of sale when the contract is made in a Member State, before
  departure when the departure is in a Member State, otherwise at the latest on departure; one of
  carrier and performing carrier suffices; at least the Commission summary.
* Art. 8: Commission report three years after the date of application.
* Art. 9: delegated acts on the limits of Annex I and the Guidelines; Class B limits by
  31 December 2016. Art. 9a: delegation for five years from 26 July 2019, report nine months and
  opposition three months before the end, tacit extension, revocation the day after publication
  or later, objection within two months extendable by two.
* Art. 11: Class A deferral until four years after the date of application, Class B until
  31 December 2018.
* Art. 12: entry into force on the day following publication (29 May 2009); application from the
  entry into force of the Convention for the Community, at the latest 31 December 2012.

Case law: C-629/24 (judgment of 4 June 2026; operative part read on CELLAR): where a cruise is a
package under Directive 90/314, actions for personal injury on board during carriage by sea are
governed by the carrier's liability regime of this Regulation (`governedByRegulation`).

Not modelled: the certificate form and particulars (Annex I, Art. 4bis(2)(a) to (e), (4), (5),
(7) to (9), (14)), the gold franc (Annex I, Art. 9(2), (3)), jurisdiction (Annex I, Arts. 17 and
17bis, not reproduced), the insurance clauses of Appendix A and the Blue Cards of Appendix B
beyond the notice periods, the LLMC amounts (Art. 5 takes them from national law).

## Assumptions

1. Art. 12: the date on which the Convention entered into force for the Community is not in the
   text; it is a parameter (`conventionInForce`). When it is on or after 31 December 2012, the
   date of application is 31 December 2012, the Class A deferral ends on 31 December 2016 and the
   Art. 8 report is due on 31 December 2015 (theorems `classADeferralEnd_late`, `report_late`).
2. Art. 11: a deferral "until" a date means the Regulation applies from that date.
3. Art. 2 and Art. 11 refer to the classes of Art. 4 of Directive 98/18/EC, recast by Directive
   2009/45/EC with the same four classes; `PassengerShips.ShipClass` is used for both.
4. Annex I, Art. 3(1): a proved defence under points (a) or (b) removes only the strict first
   tier; read literally, the excess above 250 000 units of account remains due unless the carrier
   also proves the absence of fault.
5. Annex I, Art. 6 and Art. 8(4): the court's exoneration share is applied to the loss first, then
   any deductible, then the limits.
6. Art. 4: compensation for mobility equipment is the replacement value or repair cost, not capped
   by Annex I, Art. 8 (Art. 4 governs the amount; Annex I, Art. 3(3) only the basis).
7. Annex I, Art. 8(4): "other luggage" means all luggage other than a vehicle (cabin luggage
   included), and the vehicle deductible applies to damage, not to the loss of the vehicle.
8. Annex I, Art. 5: valuables deposited for safe-keeping are luggage other than cabin luggage, so
   the presumed-fault basis of Art. 3(4) applies.
9. Annex II, points 1.5 and 2.2.3: Art. 13 lifts the war-risk limit too and an agreed higher limit
   under Art. 10(1) also applies to war risks; the 30 days' notice clause displaces the three
   months of Annex I, Art. 4bis(6) for the war cover.
10. Annex I periods (Arts. 15 and 16) are counted in calendar days and months from the starting
    date, the last day included; Regulation 1182/71 is applied only to the Regulation's own
    deadline of Art. 6. Suspension and interruption (Annex I, Art. 16(3)) are a number of days
    given by the law of the court. A written extension under Art. 16(4) only extends: it never
    shortens the period.
11. Annex II, points 1.2 and 2.2.2: each claim is first limited to 250 000 units of account and
    the 340 million are then shared in proportion to the claims so limited; sharing in proportion
    to the unlimited established claims would give a different result for unequal claims.
-/

namespace EuLaw.Transport.SeaPassengerLiability

open EuLaw.Time

/-! ## Dates (Arts. 1(3), 8, 11 and 12) -/

/-- Art. 12: the Regulation was published in OJ L 131 of 28 May 2009. -/
def published : Date := ⟨2009, 5, 28⟩

/-- Art. 12, first paragraph: entry into force on the day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 12, first paragraph: the Regulation entered into force on 29 May 2009. -/
theorem inForce_eq : inForce = ⟨2009, 5, 29⟩ := by decide

/-- Art. 12, second paragraph: the latest date of application, 31 December 2012. -/
def latestApplication : Date := ⟨2012, 12, 31⟩

/-- Art. 12, second paragraph: the date of application, the entry into force of the Athens
    Convention for the Community or, if earlier, 31 December 2012. -/
def applicationDate (conventionInForce : Date) : Date :=
  if conventionInForce < latestApplication then conventionInForce else latestApplication

/-- Art. 12, second paragraph: the Regulation applies at the latest from 31 December 2012. -/
theorem applicationDate_le (c : Date) :
    (applicationDate c).toDays ≤ latestApplication.toDays := by
  unfold applicationDate
  split
  · rename_i h
    have h' : c.toDays < latestApplication.toDays := h
    omega
  · exact Nat.le_refl _

/-- Art. 12, second paragraph: if the Convention entered into force for the Community on or
    after 31 December 2012, the Regulation applies from 31 December 2012. -/
theorem applicationDate_late {c : Date} (h : latestApplication ≤ c) :
    applicationDate c = latestApplication := by
  unfold applicationDate
  have h1 : latestApplication.toDays ≤ c.toDays := h
  have hn : ¬ (c < latestApplication) := fun h' => by
    have h2 : c.toDays < latestApplication.toDays := h'
    omega
  simp [hn]

/-- Art. 1(3): the Commission proposal on Classes C and D was due by 30 June 2013. -/
def classCDProposalDeadline : Date := ⟨2013, 6, 30⟩

/-- Art. 8: the Commission report is due three years after the date of application. -/
def reportDeadline (conventionInForce : Date) : Date :=
  (applicationDate conventionInForce).addMonths 36

/-- Art. 8 with Art. 12: with a late Convention, the report was due on 31 December 2015. -/
theorem report_late {c : Date} (h : latestApplication ≤ c) :
    reportDeadline c = ⟨2015, 12, 31⟩ := by
  unfold reportDeadline
  rw [applicationDate_late h]
  decide

/-- Art. 11(1): a Member State may defer the application to domestic carriage on Class A ships
    until four years after the date of application. -/
def classADeferralEnd (conventionInForce : Date) : Date :=
  (applicationDate conventionInForce).addMonths 48

/-- Art. 11(2): deferral for domestic carriage on Class B ships until 31 December 2018. -/
def classBDeferralEnd : Date := ⟨2018, 12, 31⟩

/-- Art. 11(1) with Art. 12: with a late Convention, the Class A deferral ends on
    31 December 2016. -/
theorem classADeferralEnd_late {c : Date} (h : latestApplication ≤ c) :
    classADeferralEnd c = ⟨2016, 12, 31⟩ := by
  unfold classADeferralEnd
  rw [applicationDate_late h]
  decide

/-! ## Scope (Art. 2 and Annex I, Arts. 1 and 2(2)) -/

/-- Art. 2: a State, identified by a number, and whether it is a Member State. -/
structure State where
  id : Nat
  member : Bool
  deriving DecidableEq, Repr

/-- Art. 2 and Annex I, Art. 1: the facts of a carriage, according to the contract of carriage
    and the scheduled itinerary. -/
structure Voyage where
  /-- Place of departure. -/
  departure : State
  /-- Place of destination. -/
  destination : State
  /-- Intermediate ports of call. -/
  intermediateCalls : List State := []
  /-- State of the flag or of registration (Art. 2(a)). -/
  flag : State
  /-- State where the contract of carriage was made (Art. 2(b)). -/
  contractMadeIn : State
  /-- Class under Art. 4 of Directive 98/18/EC (recast by Directive 2009/45/EC), if any. -/
  shipClass : Option PassengerShips.ShipClass := none
  /-- Annex I, Art. 1(3): a seagoing vessel. -/
  seagoing : Bool := true
  /-- Annex I, Art. 1(3): an air-cushion vehicle. -/
  airCushion : Bool := false
  /-- Annex I, Art. 2(2): another transport convention applies mandatorily to carriage by sea. -/
  otherConventionMandatory : Bool := false
  deriving Repr

/-- Annex I, Art. 1(9): international carriage, departure and destination in two States, or in
    one State with an intermediate port of call in another State. -/
def Voyage.international (v : Voyage) : Bool :=
  v.departure.id != v.destination.id || v.intermediateCalls.any (fun s => s.id != v.departure.id)

/-- Art. 2: carriage by sea within a single Member State. -/
def Voyage.domesticMember (v : Voyage) : Bool := !v.international && v.departure.member

/-- Annex I, Art. 1(3): only a seagoing vessel, not an air-cushion vehicle, is a ship. -/
def Voyage.isShip (v : Voyage) : Bool := v.seagoing && !v.airCushion

/-- Art. 2(a) to (c): flag or registry, place of contract, or departure or destination in a
    Member State. -/
def Voyage.connected (v : Voyage) : Bool :=
  v.flag.member || v.contractMadeIn.member || v.departure.member || v.destination.member

/-- Art. 2: ships of Class A or B. -/
def Voyage.classAB (v : Voyage) : Bool :=
  match v.shipClass with
  | some .A => true
  | some .B => true
  | _ => false

/-- Art. 2 (with Annex I, Arts. 1(3) and 2(2)): the carriage is covered; `allDomestic` is the
    option of the last sentence of Art. 2 to cover all domestic sea-going voyages. -/
def Voyage.covered (v : Voyage) (allDomestic : Bool) : Bool :=
  v.isShip && !v.otherConventionMandatory && v.connected &&
    (v.international || (v.domesticMember && (v.classAB || allDomestic)))

/-- Art. 11: the end of a deferral chosen by a Member State, by ship class. -/
def deferralEnd (conventionInForce : Date) : Option PassengerShips.ShipClass → Option Date
  | some .A => some (classADeferralEnd conventionInForce)
  | some .B => some classBDeferralEnd
  | _ => none

/-- Art. 11: on date `d` the application is still deferred for this voyage. -/
def stillDeferred (conventionInForce : Date) (v : Voyage) (d : Date) : Bool :=
  match deferralEnd conventionInForce v.shipClass with
  | some e => decide (d < e)
  | none => false

/-- Arts. 2, 11 and 12: the Regulation applies to the voyage on date `d`; `deferred` is the
    Member State's choice under Art. 11 for its domestic carriage. -/
def applies (conventionInForce : Date) (v : Voyage) (allDomestic deferred : Bool) (d : Date) :
    Bool :=
  v.covered allDomestic && decide (applicationDate conventionInForce ≤ d) &&
    !(deferred && v.domesticMember && stillDeferred conventionInForce v d)

/-- Art. 2: for domestic carriage in a Member State the connecting factor (c) always holds. -/
theorem connected_of_domestic (v : Voyage) (h : v.domesticMember = true) :
    v.connected = true := by
  simp [Voyage.domesticMember] at h
  simp [Voyage.connected, h.2]

/-- Art. 2: international and domestic carriage are exclusive. -/
theorem not_international_and_domestic (v : Voyage) :
    (v.international && v.domesticMember) = false := by
  cases h : v.international <;> simp [Voyage.domesticMember, h]

/-- Art. 2: domestic carriage on a Class C or D ship is covered only by a national extension. -/
theorem classCD_needs_extension (v : Voyage) (hc : v.classAB = false)
    (hi : v.international = false) :
    v.covered false = false := by
  simp [Voyage.covered, hc, hi]

/-- Art. 11(2): from 31 December 2018 the Class B deferral no longer applies. -/
theorem classB_not_deferred_after (c : Date) (v : Voyage) (d : Date)
    (hv : v.shipClass = some .B) (hd : classBDeferralEnd ≤ d) : stillDeferred c v d = false := by
  have h1 : classBDeferralEnd.toDays ≤ d.toDays := hd
  have h2 : ¬ (d < classBDeferralEnd) := fun h => by
    have h3 : d.toDays < classBDeferralEnd.toDays := h
    omega
  simp [stillDeferred, deferralEnd, hv, h2]

/-- Art. 11: international carriage is never deferred. -/
theorem international_not_deferred (c : Date) (v : Voyage) (d : Date) (allDomestic : Bool)
    (hi : v.international = true) :
    applies c v allDomestic true d =
      (v.covered allDomestic && decide (applicationDate c ≤ d)) := by
  simp [applies, Voyage.domesticMember, hi]

/-! ## Limits and helpers (Annex I, Arts. 3, 7, 8; Annex II) -/

/-- Annex I, Art. 3(1): the strict-liability tier, 250 000 units of account. -/
def strictLimit : Nat := 25000000

/-- Annex I, Art. 7(1): 400 000 units of account per passenger on each distinct occasion. -/
def personalLimit : Nat := 40000000

/-- Annex II, points 1.2 and 1.6: 250 000 units of account per passenger for war risks. -/
def warPassengerLimit : Nat := 25000000

/-- Annex II, points 1.2, 1.6 and 2.2.2: 340 million units of account per ship. -/
def warShipLimit : Nat := 34000000000

/-- Annex I, Art. 8(1): cabin luggage, 2 250 units of account per passenger, per carriage. -/
def cabinLimit : Nat := 225000

/-- Annex I, Art. 8(2): vehicles including their contents, 12 700 units of account. -/
def vehicleLimit : Nat := 1270000

/-- Annex I, Art. 8(3): other luggage, 3 375 units of account per passenger, per carriage. -/
def otherLimit : Nat := 337500

/-- Annex I, Art. 8(4): maximum deductible for damage to a vehicle, 330 units of account. -/
def vehicleDeductibleMax : Nat := 33000

/-- Annex I, Art. 8(4): maximum deductible for other luggage, 149 units of account. -/
def otherDeductibleMax : Nat := 14900

/-- Annex I, Arts. 7, 8 and 13: apply a limit, `none` meaning no limit. -/
def capAt : Option Nat → Nat → Nat
  | none, x => x
  | some c, x => min x c

/-- Helper for Annex I, Arts. 7 and 8: a limit never increases the amount. -/
theorem capAt_le (c : Option Nat) (x : Nat) : capAt c x ≤ x := by
  cases c <;> simp [capAt, Nat.min_le_left]

/-- Helper for Annex I, Arts. 7 and 8: limits are monotone in the loss. -/
theorem capAt_mono (c : Option Nat) {x y : Nat} (h : x ≤ y) : capAt c x ≤ capAt c y := by
  cases c <;> simp [capAt] <;> omega

/-- Annex I, Art. 6: the loss after the court's exoneration share (basis points, at most
    10 000) for the passenger's fault or neglect. -/
def reduce (loss bp : Nat) : Nat := loss * (10000 - min bp 10000) / 10000

/-- Annex I, Art. 6: exoneration never increases the loss. -/
theorem reduce_le (loss bp : Nat) : reduce loss bp ≤ loss := by
  unfold reduce
  have h1 : loss * (10000 - min bp 10000) ≤ loss * 10000 := Nat.mul_le_mul_left _ (by omega)
  have h2 : loss * (10000 - min bp 10000) / 10000 ≤ loss * 10000 / 10000 :=
    Nat.div_le_div_right h1
  rw [Nat.mul_div_cancel _ (by decide : 0 < 10000)] at h2
  exact h2

/-- Annex I, Art. 6: without contributory fault the loss is unchanged. -/
theorem reduce_zero (loss : Nat) : reduce loss 0 = loss := by
  show loss * 10000 / 10000 = loss
  exact Nat.mul_div_cancel _ (by decide)

/-- Helper for Annex I, Art. 6: exoneration is monotone in the loss. -/
theorem reduce_mono (bp : Nat) {a b : Nat} (h : a ≤ b) : reduce a bp ≤ reduce b bp :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Death and personal injury (Annex I, Arts. 3, 6, 7, 10, 13; Annex II) -/

/-- Annex I, Art. 3(5)(a): causes of an incident; all but `other` are shipping incidents. -/
inductive Cause where
  | shipwreck
  | capsizing
  | collision
  | stranding
  | explosion
  | fire
  /-- Annex I, Art. 3(5)(c): defect in the ship. -/
  | defect
  | other
  deriving DecidableEq, Repr

/-- Annex I, Art. 3(5)(a): shipwreck, capsizing, collision or stranding, explosion or fire,
    defect in the ship. -/
def Cause.isShippingIncident : Cause → Bool
  | .other => false
  | _ => true

/-- Annex I, Art. 3(5)(c): a defect in the ship is a malfunction, failure or non-compliance with
    safety regulations of a part used for one of the listed purposes (escape, evacuation,
    embarkation, propulsion, steering, navigation, mooring, berthing, damage control, life-saving
    appliances). -/
def isDefectInShip (malfunctionOrNonCompliance listedUse : Bool) : Bool :=
  malfunctionOrNonCompliance && listedUse

/-- Annex I, Art. 3(1)(a), (b): the defences against strict liability. -/
inductive StrictDefence where
  /-- Act of war, hostilities, civil war, insurrection or an exceptional, inevitable and
      irresistible natural phenomenon. -/
  | warOrNature
  /-- Wholly caused by a third party's act or omission done with intent to cause the incident. -/
  | thirdPartyIntent
  deriving DecidableEq, Repr

/-- Annex I, Art. 7(2): the limit in the State of the court. -/
inductive Art7Limit where
  /-- Annex I, Art. 7(1): 400 000 units of account. -/
  | convention
  /-- Annex I, Art. 7(2): a national limit, effective only if not lower than Art. 7(1). -/
  | national (n : Nat)
  /-- Annex I, Art. 7(2): no limit. -/
  | unlimited
  deriving DecidableEq, Repr

/-- Annex I, Art. 3: a claim for death or personal injury of one passenger on one occasion. -/
structure InjuryClaim where
  /-- Loss in hundredths of a unit of account, without punitive damages (Art. 3(5)(d)). -/
  loss : Nat
  /-- Annex I, Art. 3(6): the incident occurred in the course of the carriage (Art. 1(8)). -/
  inCourseOfCarriage : Bool := true
  /-- Annex I, Art. 3(5)(a). -/
  shippingIncident : Bool := false
  /-- Annex I, Art. 3(1)(a) or (b) proved by the carrier. -/
  strictDefence : Option StrictDefence := none
  /-- The carrier proved that the incident occurred without its fault or neglect. -/
  noFaultProved : Bool := false
  /-- The claimant proved fault or neglect of the carrier (Art. 3(2), 3(5)(b)). -/
  faultProved : Bool := false
  /-- Annex II, point 2.2: caused by a war or terrorism risk. -/
  warRisk : Bool := false
  /-- Annex I, Art. 6: exoneration share decided by the court, in basis points. -/
  contributoryBp : Nat := 0
  /-- Annex I, Art. 13(1): intent or recklessness with knowledge of the carrier. -/
  intentOrRecklessness : Bool := false
  /-- Annex I, Art. 10(1): a higher limit agreed expressly and in writing. -/
  agreedLimit : Option Nat := none
  deriving Repr

/-- Annex I, Art. 3(1): the two tiers for a shipping incident; the first tier falls with a
    defence of Art. 3(1)(a) or (b), the second with proof of no fault. -/
def tiered (loss : Nat) (defence noFault : Bool) : Nat :=
  (if defence then 0 else min loss strictLimit) + (if noFault then 0 else loss - strictLimit)

/-- Annex I, Art. 3(1): the two tiers never exceed the loss. -/
theorem tiered_le (loss : Nat) (d n : Bool) : tiered loss d n ≤ loss := by
  cases d <;> cases n <;> simp [tiered] <;> omega

/-- Annex I, Art. 3(1): the two tiers are monotone in the loss. -/
theorem tiered_mono (d n : Bool) {a b : Nat} (h : a ≤ b) : tiered a d n ≤ tiered b d n := by
  cases d <;> cases n <;> simp [tiered] <;> omega

/-- Annex I, Arts. 3(1), 3(2), 3(6) and 6: the liability before the limits. -/
def baseInjury (c : InjuryClaim) : Nat :=
  if !c.inCourseOfCarriage then 0
  else if c.shippingIncident then
    tiered (reduce c.loss c.contributoryBp) c.strictDefence.isSome c.noFaultProved
  else if c.faultProved then reduce c.loss c.contributoryBp else 0

/-- Annex I, Arts. 7, 10(1) and 13(1), Annex II, points 1.2 and 1.5: the limit for one passenger
    on one occasion. -/
def injuryCap (c : InjuryClaim) (n : Art7Limit) : Option Nat :=
  if c.intentOrRecklessness then none
  else if c.warRisk then some (max warPassengerLimit (c.agreedLimit.getD 0))
  else
    match n with
    | .convention => some (max personalLimit (c.agreedLimit.getD 0))
    | .national m => some (max (max m personalLimit) (c.agreedLimit.getD 0))
    | .unlimited => none

/-- Annex I, Arts. 3 and 7: the carrier's liability for death or personal injury, in hundredths
    of a unit of account; interest and costs come on top (Art. 10(2)). -/
def injuryLiability (c : InjuryClaim) (n : Art7Limit) : Nat :=
  capAt (injuryCap c n) (baseInjury c)

/-- Annex I, Arts. 3 and 7: the liability never exceeds the loss. -/
theorem baseInjury_le (c : InjuryClaim) : baseInjury c ≤ c.loss := by
  have h1 := reduce_le c.loss c.contributoryBp
  have h2 := tiered_le (reduce c.loss c.contributoryBp) c.strictDefence.isSome c.noFaultProved
  unfold baseInjury
  split
  · omega
  · split
    · omega
    · split <;> omega

/-- Annex I, Arts. 3 and 7: the liability never exceeds the loss. -/
theorem injuryLiability_le_loss (c : InjuryClaim) (n : Art7Limit) :
    injuryLiability c n ≤ c.loss :=
  Nat.le_trans (capAt_le _ _) (baseInjury_le c)

/-- Annex I, Art. 3(1): for a shipping incident and no defence, the carrier pays the loss up to
    250 000 units of account even if it proves that it was not at fault (strict liability). -/
theorem strict_tier (c : InjuryClaim) (h1 : c.inCourseOfCarriage = true)
    (h2 : c.shippingIncident = true) (h3 : c.strictDefence = none) (h4 : c.contributoryBp = 0)
    (h5 : c.loss ≤ strictLimit) : baseInjury c = c.loss := by
  simp only [baseInjury, h1, h2, h3, h4, reduce_zero, Option.isSome_none]
  cases c.noFaultProved <;> simp [tiered] <;> omega

/-- Annex I, Art. 3(1): above 250 000 units of account, proof of no fault limits the shipping
    incident liability to the first tier. -/
theorem presumed_tier (c : InjuryClaim) (h1 : c.inCourseOfCarriage = true)
    (h2 : c.shippingIncident = true) (h3 : c.strictDefence = none) (h4 : c.noFaultProved = true) :
    baseInjury c = min (reduce c.loss c.contributoryBp) strictLimit := by
  simp [baseInjury, h1, h2, h3, h4, tiered]

/-- Annex I, Art. 3(2): outside a shipping incident, nothing is due unless the claimant proves
    fault or neglect. -/
theorem nonShipping_needs_fault (c : InjuryClaim) (h1 : c.shippingIncident = false)
    (h2 : c.faultProved = false) : baseInjury c = 0 := by
  simp [baseInjury, h1, h2]

/-- Annex I, Art. 3(6): nothing is due for an incident outside the course of the carriage. -/
theorem outside_carriage (c : InjuryClaim) (h : c.inCourseOfCarriage = false) :
    baseInjury c = 0 := by
  simp [baseInjury, h]

/-- Annex I, Art. 7(1): without intent or recklessness, an agreed higher limit or a national
    limit, the liability never exceeds 400 000 units of account. -/
theorem injury_le_personalLimit (c : InjuryClaim) (h1 : c.intentOrRecklessness = false)
    (h2 : c.agreedLimit = none) : injuryLiability c .convention ≤ personalLimit := by
  unfold injuryLiability injuryCap
  rw [h1, h2]
  cases h : c.warRisk <;> simp [capAt, personalLimit, warPassengerLimit] <;> omega

/-- Annex II, points 1.2 and 1.5: for war risks the limit is 250 000 units of account
    notwithstanding Annex I, Art. 7, even where the State of the court has no limit. -/
theorem war_le_limit (c : InjuryClaim) (n : Art7Limit) (h1 : c.intentOrRecklessness = false)
    (h2 : c.agreedLimit = none) (h3 : c.warRisk = true) :
    injuryLiability c n ≤ warPassengerLimit := by
  unfold injuryLiability injuryCap
  rw [h1, h2, h3]
  simp [capAt, Nat.min_le_right]

/-- Annex I, Art. 13(1): with intent or recklessness the limits fall, so the 400 000 bound
    fails (counterexample). -/
theorem reckless_above_personalLimit :
    injuryLiability { loss := 100000000, shippingIncident := true, intentOrRecklessness := true }
      .convention = 100000000 := by decide

/-- Annex I, Art. 7(2): a national limit lower than 400 000 units of account has no effect. -/
theorem national_floor (c : InjuryClaim) (m : Nat) (hm : m ≤ personalLimit) :
    injuryCap c (.national m) = injuryCap c .convention := by
  have : max m personalLimit = personalLimit := Nat.max_eq_right hm
  simp [injuryCap, this]

/-- Annex I, Arts. 3 and 7: the liability is monotone in the loss. -/
theorem baseInjury_mono (c : InjuryClaim) {a b : Nat} (h : a ≤ b) :
    baseInjury { c with loss := a } ≤ baseInjury { c with loss := b } := by
  have hr := reduce_mono c.contributoryBp h
  have ht := tiered_mono c.strictDefence.isSome c.noFaultProved hr
  unfold baseInjury
  dsimp only
  cases c.inCourseOfCarriage <;> cases c.shippingIncident <;> cases c.faultProved <;>
    simp <;> omega

/-- Annex I, Arts. 3 and 7: the liability after the limits is monotone in the loss. -/
theorem injuryLiability_mono (c : InjuryClaim) (n : Art7Limit) {a b : Nat} (h : a ≤ b) :
    injuryLiability { c with loss := a } n ≤ injuryLiability { c with loss := b } n := by
  unfold injuryLiability
  have e1 : injuryCap { c with loss := a } n = injuryCap c n := rfl
  have e2 : injuryCap { c with loss := b } n = injuryCap c n := rfl
  rw [e1, e2]
  exact capAt_mono _ (baseInjury_mono c h)

/-! ## War risks: 340 million per ship (Annex II, points 1.2 and 2.2.2) -/

/-- Annex II, point 2.2.2: when the claims on one occasion exceed 340 million units of account,
    that amount is distributed in proportion to the established claims. -/
def warDistribution (claims : List Nat) : List Nat :=
  if claims.sum ≤ warShipLimit then claims
  else claims.map (fun x => x * warShipLimit / claims.sum)

/-- Annex II, points 1.2 and 2.2.2: each claim is first limited to 250 000 units of account,
    then the per-ship limit is distributed. -/
def warSettlement (claims : List Nat) : List Nat :=
  warDistribution (claims.map (fun x => min x warPassengerLimit))

/-- Helper for Annex II, point 2.2.2: rounding down each share keeps the total within the pro
    rata amount. -/
theorem sum_map_div_mul_le (l : List Nat) (L T : Nat) :
    (l.map (fun x => x * L / T)).sum * T ≤ l.sum * L := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih

/-- Annex II, point 2.2.2: the distributed amounts never exceed 340 million units of account
    when the claims exceed it, and are the claims themselves otherwise. -/
theorem warDistribution_sum_le (claims : List Nat) :
    (warDistribution claims).sum ≤ max claims.sum warShipLimit ∧
      (warShipLimit < claims.sum → (warDistribution claims).sum ≤ warShipLimit) := by
  unfold warDistribution
  split
  · rename_i h
    exact ⟨Nat.le_max_left _ _, fun h' => absurd h (Nat.not_le_of_gt h')⟩
  · rename_i h
    have hT : 0 < claims.sum := by omega
    have key := sum_map_div_mul_le claims warShipLimit claims.sum
    rw [Nat.mul_comm claims.sum warShipLimit] at key
    have hle := Nat.le_of_mul_le_mul_right key hT
    exact ⟨Nat.le_trans hle (Nat.le_max_right _ _), fun _ => hle⟩

/-! ## Luggage, vehicles and valuables (Annex I, Arts. 3(3), 3(4), 5, 8, 10, 13) -/

/-- Annex I, Art. 3: the proof of fault in a luggage claim. -/
structure Fault where
  /-- Annex I, Art. 3(5)(a). -/
  shippingIncident : Bool := false
  /-- The claimant proved fault or neglect of the carrier. -/
  faultProved : Bool := false
  /-- The carrier proved the absence of fault or neglect. -/
  noFaultProved : Bool := false
  deriving Repr

/-- Annex I, Art. 3(3): cabin luggage, liability for fault, presumed for a shipping incident. -/
def Fault.cabinBasis (f : Fault) : Bool :=
  f.faultProved || (f.shippingIncident && !f.noFaultProved)

/-- Annex I, Art. 3(4): other luggage, liability unless the carrier proves no fault. -/
def Fault.presumedBasis (f : Fault) : Bool := !f.noFaultProved

/-- Annex I, Arts. 1(6), 5 and 8: kinds of luggage other than vehicles. -/
inductive LuggageKind where
  | cabin
  | other
  /-- Annex I, Art. 5: monies, securities, gold, silverware, jewellery, ornaments, works of art
      and other valuables. -/
  | valuables
  deriving DecidableEq, Repr

/-- Annex I, Arts. 5 and 8(1), (3): the limit by kind. -/
def LuggageKind.limit : LuggageKind → Nat
  | .cabin => cabinLimit
  | .other => otherLimit
  | .valuables => otherLimit

/-- Annex I, Arts. 3, 5 and 8: a claim for loss of or damage to luggage of one passenger on one
    carriage. -/
structure LuggageClaim where
  kind : LuggageKind
  /-- Loss in hundredths of a unit of account (Art. 1(7) includes late re-delivery). -/
  loss : Nat
  fault : Fault := {}
  /-- Annex I, Arts. 1(8) and 3(6). -/
  inCourseOfCarriage : Bool := true
  /-- Annex I, Art. 5: valuables deposited with the carrier for safe-keeping. -/
  deposited : Bool := false
  /-- Annex I, Art. 8(4): the agreed deductible. -/
  agreedDeductible : Nat := 0
  /-- Annex I, Art. 10(1). -/
  agreedLimit : Option Nat := none
  /-- Annex I, Art. 13(1). -/
  intentOrRecklessness : Bool := false
  /-- Annex I, Art. 6, in basis points. -/
  contributoryBp : Nat := 0
  deriving Repr

/-- Annex I, Arts. 3(3), 3(4) and 5: the basis of liability. -/
def LuggageClaim.basis (c : LuggageClaim) : Bool :=
  match c.kind with
  | .cabin => c.fault.cabinBasis
  | .other => c.fault.presumedBasis
  | .valuables => c.deposited && c.fault.presumedBasis

/-- Annex I, Arts. 8, 10(1) and 13(1): the limit, lifted by intent or recklessness. -/
def luggageCap (agreed : Option Nat) (reckless : Bool) (limit : Nat) : Option Nat :=
  if reckless then none else some (max limit (agreed.getD 0))

/-- Annex I, Arts. 3, 5, 6 and 8: the carrier's liability for luggage, after the deductible of
    Art. 8(4) (void beyond 149 units of account, Art. 18). -/
def luggageLiability (c : LuggageClaim) : Nat :=
  if c.inCourseOfCarriage && c.basis then
    capAt (luggageCap c.agreedLimit c.intentOrRecklessness c.kind.limit)
      (reduce c.loss c.contributoryBp - min c.agreedDeductible otherDeductibleMax)
  else 0

/-- Annex I, Art. 8(1), (3): without intent or recklessness or an agreed higher limit, the
    liability stays within the limit of the kind. -/
theorem luggage_le_limit (c : LuggageClaim) (h1 : c.intentOrRecklessness = false)
    (h2 : c.agreedLimit = none) : luggageLiability c ≤ c.kind.limit := by
  unfold luggageLiability luggageCap
  rw [h1, h2]
  split <;> simp [capAt, Nat.min_le_right]

/-- Annex I, Art. 5: valuables not deposited for safe-keeping give no claim. -/
theorem valuables_not_deposited (c : LuggageClaim) (h1 : c.kind = .valuables)
    (h2 : c.deposited = false) : luggageLiability c = 0 := by
  simp [luggageLiability, LuggageClaim.basis, h1, h2]

/-- Annex I, Art. 3(4): for other luggage the carrier is liable unless it proves no fault, even
    if the claimant proves nothing. -/
theorem other_presumed (c : LuggageClaim) (h1 : c.kind = .other)
    (h2 : c.fault.noFaultProved = false) (h3 : c.inCourseOfCarriage = true) :
    c.inCourseOfCarriage && c.basis = true := by
  simp [LuggageClaim.basis, Fault.presumedBasis, h1, h2, h3]

/-- Annex I, Art. 3(3): for cabin luggage outside a shipping incident the claimant must prove
    fault. -/
theorem cabin_needs_fault (c : LuggageClaim) (h1 : c.kind = .cabin)
    (h2 : c.fault.shippingIncident = false) (h3 : c.fault.faultProved = false) :
    luggageLiability c = 0 := by
  simp [luggageLiability, LuggageClaim.basis, Fault.cabinBasis, h1, h2, h3]

/-- Annex I, Arts. 8(4) and 18: a deductible above 149 units of account has the effect of the
    maximum only. -/
theorem deductible_beyond_max (c : LuggageClaim) {d : Nat} (h : otherDeductibleMax ≤ d) :
    luggageLiability { c with agreedDeductible := d } =
      luggageLiability { c with agreedDeductible := otherDeductibleMax } := by
  have e : min d otherDeductibleMax = otherDeductibleMax := Nat.min_eq_right h
  simp only [luggageLiability, LuggageClaim.basis, e, Nat.min_self]

/-- Annex I, Arts. 1(6), 3 and 8(2): a claim for a vehicle and the luggage in or on it. -/
structure VehicleClaim where
  /-- Loss to the vehicle itself, hundredths of a unit of account. -/
  vehicleLoss : Nat
  /-- Loss to the luggage carried in or on the vehicle. -/
  contentsLoss : Nat := 0
  /-- The vehicle was lost rather than damaged (Art. 8(4) concerns damage). -/
  vehicleLost : Bool := false
  fault : Fault := {}
  inCourseOfCarriage : Bool := true
  agreedDeductible : Nat := 0
  agreedLimit : Option Nat := none
  intentOrRecklessness : Bool := false
  contributoryBp : Nat := 0
  deriving Repr

/-- Annex I, Arts. 1(6), 3(3) and 3(4): the vehicle is luggage other than cabin luggage
    (presumed fault); its contents are cabin luggage for the basis of liability. -/
def VehicleClaim.recoverable (c : VehicleClaim) : Nat :=
  (if c.fault.presumedBasis then c.vehicleLoss else 0) +
    (if c.fault.cabinBasis then c.contentsLoss else 0)

/-- Annex I, Art. 8(4): the deductible for damage to a vehicle, at most 330 units of account. -/
def VehicleClaim.deductible (c : VehicleClaim) : Nat :=
  if c.vehicleLost then 0 else min c.agreedDeductible vehicleDeductibleMax

/-- Annex I, Arts. 3, 6 and 8(2): the liability for a vehicle and its contents, limited to
    12 700 units of account per vehicle. -/
def vehicleLiability (c : VehicleClaim) : Nat :=
  if c.inCourseOfCarriage then
    capAt (luggageCap c.agreedLimit c.intentOrRecklessness vehicleLimit)
      (reduce c.recoverable c.contributoryBp - c.deductible)
  else 0

/-- Annex I, Art. 8(2): the vehicle and its contents share one limit of 12 700 units of
    account. -/
theorem vehicle_le_limit (c : VehicleClaim) (h1 : c.intentOrRecklessness = false)
    (h2 : c.agreedLimit = none) : vehicleLiability c ≤ vehicleLimit := by
  unfold vehicleLiability luggageCap
  rw [h1, h2]
  split <;> simp [capAt, Nat.min_le_right]

/-! ## Mobility equipment (Art. 4) -/

/-- Art. 4: compensation for mobility or other specific equipment of a person with reduced
    mobility: basis of Annex I, Art. 3(3), amount at replacement value or repair cost (Art. 15(2)
    of Regulation 1177/2010 uses the same rule). -/
def mobilityCompensation (f : Fault) (inCourseOfCarriage : Bool) (replacementValue : Nat)
    (repairCost : Option Nat) : Nat :=
  if inCourseOfCarriage && f.cabinBasis then
    SeaPassengers.equipmentCompensation replacementValue repairCost
  else 0

/-- Art. 4 with Art. 15(1) of Regulation 1177/2010: where this Regulation applies, the
    mobility-equipment rule of Regulation 1177/2010 gives no separate claim. -/
theorem mobility_not_under_1177 (fault shipping rebutted : Bool) :
    SeaPassengers.equipmentLiability fault shipping rebutted true = false := by
  simp [SeaPassengers.equipmentLiability]

/-- Art. 4: the compensation for an electric wheelchair can exceed the cabin luggage limit
    (assumption 6). -/
theorem mobility_above_cabin_limit :
    cabinLimit < mobilityCompensation { faultProved := true } true 800000 none := by decide

/-! ## Carrier, performing carrier and servants (Annex I, Arts. 4, 11, 12, 13(2)) -/

/-- Annex I, Arts. 4(4) and 12(2): the aggregate recoverable from the carrier and the performing
    carrier, each within its own limit, in total within the highest limit. -/
def aggregateRecoverable (fromCarrier fromPerforming limitCarrier limitPerforming : Nat) : Nat :=
  min (min fromCarrier limitCarrier + min fromPerforming limitPerforming)
    (max limitCarrier limitPerforming)

/-- Annex I, Art. 12(2): the aggregate never exceeds the highest limit. -/
theorem aggregate_le_highest (a b la lb : Nat) :
    aggregateRecoverable a b la lb ≤ max la lb :=
  Nat.min_le_right _ _

/-- Annex I, Arts. 11 and 13(2): a servant or agent may invoke the carrier's defences and limits
    if acting within the scope of employment, unless its own intent or recklessness is proved. -/
def servantMayLimit (withinEmployment ownIntentOrRecklessness : Bool) : Bool :=
  withinEmployment && !ownIntentOrRecklessness

/-! ## Compulsory insurance (Annex I, Art. 4bis; Annex II) -/

/-- Annex I, Art. 4bis(1): a ship registered in a State Party licensed to carry more than twelve
    passengers must have insurance when the Convention applies. -/
def insuranceRequired (registeredInStateParty : Bool) (licensedPassengers : Nat)
    (conventionApplies : Bool) : Bool :=
  registeredInStateParty && PassengerShips.carriesPassengers licensedPassengers &&
    conventionApplies

/-- Annex I, Art. 4bis(13): port States check insurance of any ship licensed to carry more than
    twelve passengers, wherever registered. -/
def portStateCheck (licensedPassengers : Nat) (conventionApplies : Bool) : Bool :=
  PassengerShips.carriesPassengers licensedPassengers && conventionApplies

/-- Annex I, Art. 4bis(1): at least 250 000 units of account per passenger on each occasion. -/
def minCover : Nat := 25000000

/-- Annex II, point 1.6: the war cover required, the lower of 250 000 per passenger and
    340 million per ship. -/
def warRequirement (passengers : Nat) : Nat := min (warPassengerLimit * passengers) warShipLimit

/-- Annex II, point 2: the cover in two undertakings, one for war and one for non-war risks. -/
structure Cover where
  /-- Non-war cover per passenger. -/
  nonWarPerPassenger : Nat
  /-- War cover per passenger. -/
  warPerPassenger : Nat
  /-- War cover aggregate per ship on each occasion, if capped. -/
  warPerShip : Option Nat := none
  deriving Repr

/-- Annex I, Art. 4bis(1) with Annex II, points 1.6 and 2.3. -/
def Cover.sufficient (c : Cover) (passengers : Nat) : Bool :=
  decide (minCover ≤ c.nonWarPerPassenger) && decide (minCover ≤ c.warPerPassenger) &&
    match c.warPerShip with
    | none => true
    | some s => decide (warRequirement passengers ≤ s)

/-- Annex II, point 1.6: for a ship with at least 1 360 passengers the war requirement is the
    per-ship amount of 340 million. -/
theorem warRequirement_large (n : Nat) (h : 1360 ≤ n) : warRequirement n = warShipLimit := by
  unfold warRequirement warPassengerLimit warShipLimit
  omega

/-- Annex I, Art. 4bis(10), Annex II, point 1.7: in a direct action the insurer pays at most
    250 000 units of account per passenger, even if the carrier lost the right to limit. -/
def directActionRecoverable (claim : Nat) : Nat := min claim minCover

/-- Annex I, Art. 4bis(2)(f): the certificate is not valid longer than the security. -/
def certificateValid (certificateUntil securityUntil : Date) : Bool :=
  decide (certificateUntil ≤ securityUntil)

/-- Annex I, Art. 4bis(6), Annex II, point 2.2.3: the earliest date at which the security can
    cease after notice of termination; 30 days for the war cover, three months otherwise. -/
def earliestCessation (notice : Date) (war : Bool) : Date :=
  if war then notice.addDays 30 else notice.addMonths 3

/-- Annex I, Art. 4bis(3)(b): delegated authority takes effect at the earliest three months
    after notification to the Secretary-General. -/
def delegationEffective (notification : Date) : Date := notification.addMonths 3

/-- Annex I, Art. 4bis(12), (15): the flag State lets the ship operate only with a certificate
    (or the certificate of a State-owned ship). -/
def mayOperate (certificate stateOwnedCertificate : Bool) : Bool :=
  certificate || stateOwnedCertificate

/-! ## Advance payment (Art. 6) -/

/-- Art. 6(1): an advance payment is owed for death or personal injury caused by a shipping
    incident, by the carrier who actually performed the carriage. -/
def advanceOwed (shippingIncident deathOrInjury : Bool) : Bool :=
  shippingIncident && deathOrInjury

/-- Art. 6(1): within 15 days of the identification of the person entitled to damages, computed
    under Regulation 1182/71. -/
def advanceDeadline (hol : List Date) (identified : Date) : Date :=
  Reg1182_71.periodEndDate hol identified (.days 15)

/-- Art. 6(1): at least EUR 21 000 in the event of death, in cents. -/
def deathFloor : Nat := 2100000

/-- Art. 6(1): the minimum advance, EUR 21 000 for a death, otherwise proportionate to the
    damage (no fixed minimum). -/
def advanceFloor (death : Bool) : Nat := if death then deathFloor else 0

/-- Art. 6(1): the payment is on time and meets the minimum; `proportionate` is the court's
    assessment of immediate economic needs. -/
def advanceCompliant (hol : List Date) (death proportionate : Bool) (identified paidOn : Date)
    (amountCents : Nat) : Bool :=
  decide (paidOn ≤ advanceDeadline hol identified) &&
    decide (advanceFloor death ≤ amountCents) && proportionate

/-- Art. 6(2): the grounds on which an advance is refundable. -/
inductive RefundGround where
  /-- Annex I, Art. 3(1): a defence of point (a) or (b). -/
  | strictDefence
  /-- Annex I, Art. 6: contributory fault. -/
  | contributoryFault
  /-- Appendix A to the IMO Guidelines (exclusion clauses). -/
  | appendixA
  /-- The recipient is not the person entitled to damages. -/
  | notEntitled
  deriving DecidableEq, Repr

/-- Art. 6(2): the advance is refundable only on a listed ground. -/
def advanceRefundable (grounds : List RefundGround) : Bool := !grounds.isEmpty

/-- Art. 6(2): the advance is set off against the sums later paid (all in cents). -/
def balanceAfterAdvance (awardCents advanceCents : Nat) : Nat := awardCents - advanceCents

/-- Art. 6(1): the deadline is never earlier than 15 days after the identification. -/
theorem advanceDeadline_ge (hol : List Date) (identified : Date) :
    identified.toDays + 15 ≤ (advanceDeadline hol identified).toDays := by
  unfold advanceDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.days_le_periodEnd hol identified 15

/-- Art. 6(2): the advance and the balance add up to the award (no double payment). -/
theorem advance_offset (award advance : Nat) (h : advance ≤ award) :
    advance + balanceAfterAdvance award advance = award := by
  unfold balanceAfterAdvance
  omega

/-! ## Global limitation and conversion (Art. 5; Annex I, Art. 9) -/

/-- Art. 5(1): the amount after global limitation under national law implementing the LLMC
    1976/1996 (`llmcShare`, the claimant's share of the limitation fund, if any). -/
def afterGlobalLimitation (llmcShare : Option Nat) (individual : Nat) : Nat :=
  capAt llmcShare individual

/-- Art. 5(1): global limitation never increases the individual liability. -/
theorem afterGlobalLimitation_le (s : Option Nat) (x : Nat) : afterGlobalLimitation s x ≤ x :=
  capAt_le s x

/-- Annex I, Art. 9(1): conversion into national currency cents at `rate` cents per unit of
    account on the date of the judgment or the agreed date. -/
def toNationalCents (hundredthsSdr rate : Nat) : Nat := hundredthsSdr * rate / 100

/-- Annex I, Art. 9(1): conversion is monotone in the amount. -/
theorem toNationalCents_mono (rate : Nat) {a b : Nat} (h : a ≤ b) :
    toNationalCents a rate ≤ toNationalCents b rate :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Information (Art. 7) and case law -/

/-- Art. 7, second paragraph: when the information is given. -/
inductive InfoMoment where
  | atAllPointsOfSale
  | beforeDeparture
  | atLatestOnDeparture
  deriving DecidableEq, Repr

/-- Art. 7, second paragraph: points of sale if the contract is made in a Member State, before
    departure if the departure is in a Member State, otherwise at the latest on departure. -/
def infoMoments (contractInMember departureInMember : Bool) : List InfoMoment :=
  (if contractInMember then [.atAllPointsOfSale] else []) ++
    (if departureInMember then [.beforeDeparture] else []) ++
    (if !contractInMember && !departureInMember then [.atLatestOnDeparture] else [])

/-- Art. 7, second paragraph: there is always at least one moment of information. -/
theorem infoMoments_ne_nil (a b : Bool) : infoMoments a b ≠ [] := by
  cases a <;> cases b <;> decide

/-- Art. 7: the duty is met if the carrier or the performing carrier gave appropriate and
    comprehensible information including at least the Commission summary. -/
def infoDutyMet (byCarrier byPerformingCarrier appropriate summaryIncluded : Bool) : Bool :=
  (byCarrier || byPerformingCarrier) && appropriate && summaryIncluded

/-- C-629/24, operative part: actions for personal injury on board during carriage by sea within
    Art. 2 are governed by the carrier's regime of this Regulation, also where the cruise is a
    package under Directive 90/314. -/
def governedByRegulation (inScope duringCarriageBySea _packageCruise : Bool) : Bool :=
  inScope && duringCarriageBySea

/-- C-629/24: the package-travel character of the cruise does not change the regime. -/
theorem package_irrelevant (s c : Bool) :
    governedByRegulation s c true = governedByRegulation s c false := rfl

/-! ## Notice of damage and time-bar (Annex I, Arts. 15 and 16) -/

/-- Annex I, Art. 15(1): apparent damage, damage not apparent, or loss. -/
inductive DamageKind where
  | apparent
  | notApparent
  | lost
  deriving DecidableEq, Repr

/-- Annex I, Art. 15(1): the reference date, disembarkation for cabin luggage and re-delivery
    (or when it should have taken place) for other luggage. -/
def noticeReference (cabin : Bool) (disembarkation redelivery : Date) : Date :=
  if cabin then disembarkation else redelivery

/-- Annex I, Art. 15(1): the last day for the written notice. -/
def noticeLatest (cabin : Bool) (k : DamageKind) (disembarkation redelivery : Date) : Date :=
  match k with
  | .apparent => noticeReference cabin disembarkation redelivery
  | _ => (noticeReference cabin disembarkation redelivery).addDays 15

/-- Annex I, Art. 15(2), (3): without a timely notice and without a joint survey the passenger is
    presumed, unless the contrary is proved, to have received the luggage undamaged. -/
def presumedUndamaged (cabin : Bool) (k : DamageKind) (disembarkation redelivery : Date)
    (notice : Option Date) (jointSurvey : Bool) : Bool :=
  !jointSurvey &&
    match notice with
    | none => true
    | some n => decide (noticeLatest cabin k disembarkation redelivery < n)

/-- Annex I, Art. 16(2): the heads of claim. -/
inductive Head where
  | personalInjury
  | deathDuringCarriage
  | deathAfterDisembarkation
  | luggage
  deriving DecidableEq, Repr

/-- Helper for Annex I, Art. 16: the earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- Helper for Annex I, Art. 16: the later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- Helper for Annex I, Art. 16: the day number of the earlier date. -/
theorem earlier_toDays (a b : Date) : (earlier a b).toDays = min a.toDays b.toDays := by
  unfold earlier
  split
  · rename_i h
    have h' : a.toDays ≤ b.toDays := h
    omega
  · rename_i h
    have h' : ¬ a.toDays ≤ b.toDays := h
    omega

/-- Annex I, Art. 16: the facts of a time-bar. -/
structure Limitation where
  head : Head
  /-- Date of disembarkation (actual). -/
  disembarkation : Date
  /-- Date when disembarkation should have taken place. -/
  scheduledDisembarkation : Date
  /-- Date of death (Art. 16(2)(b), death after disembarkation). -/
  death : Date := ⟨0, 0, 0⟩
  /-- Date when the claimant knew or ought to have known of the injury, loss or damage. -/
  knowledge : Date
  /-- Annex I, Art. 16(4): extension in writing after the cause of action arose. -/
  extendedTo : Option Date := none
  deriving Repr

/-- Annex I, Art. 16(1), (2): the end of the two-year period. -/
def Limitation.twoYears (l : Limitation) : Date :=
  match l.head with
  | .personalInjury => l.disembarkation.addMonths 24
  | .deathDuringCarriage => l.scheduledDisembarkation.addMonths 24
  | .deathAfterDisembarkation => earlier (l.death.addMonths 24) (l.disembarkation.addMonths 36)
  | .luggage => (later l.disembarkation l.scheduledDisembarkation).addMonths 24

/-- Annex I, Art. 16(3): the long stop, the earlier of five years from the later of
    disembarkation and scheduled disembarkation, and three years from knowledge. -/
def Limitation.longStop (l : Limitation) : Date :=
  earlier ((later l.disembarkation l.scheduledDisembarkation).addMonths 60)
    (l.knowledge.addMonths 36)

/-- Annex I, Art. 16: the last day to bring the action, with `suspensionDays` of suspension or
    interruption under the law of the court, within the long stop, unless extended in writing. -/
def Limitation.lastDay (l : Limitation) (suspensionDays : Nat) : Date :=
  match l.extendedTo with
  | some d => later d (earlier (l.twoYears.addDays suspensionDays) l.longStop)
  | none => earlier (l.twoYears.addDays suspensionDays) l.longStop

/-- Annex I, Art. 16: the action brought on `filed` is in time. -/
def Limitation.inTime (l : Limitation) (suspensionDays : Nat) (filed : Date) : Bool :=
  decide (filed ≤ l.lastDay suspensionDays)

/-- Annex I, Art. 16(3): without a written extension, suspension never carries the action past
    the long stop. -/
theorem lastDay_le_longStop (l : Limitation) (s : Nat) (h : l.extendedTo = none) :
    (l.lastDay s).toDays ≤ l.longStop.toDays := by
  simp only [Limitation.lastDay, h, earlier_toDays]
  omega

/-- Annex I, Art. 16(2)(b): for a death after disembarkation the period never runs beyond three
    years from disembarkation. -/
theorem deathAfter_within_three_years (l : Limitation) (h : l.head = .deathAfterDisembarkation) :
    l.twoYears.toDays ≤ (l.disembarkation.addMonths 36).toDays := by
  simp only [Limitation.twoYears, h, earlier_toDays]
  omega

/-- Annex I, Art. 16(3): suspension or interruption never shortens the period. -/
theorem lastDay_mono (l : Limitation) {s t : Nat} (h : s ≤ t) (he : l.extendedTo = none) :
    (l.lastDay s).toDays ≤ (l.lastDay t).toDays := by
  have hm : (l.twoYears.addDays s).toDays ≤ (l.twoYears.addDays t).toDays :=
    Date.addDays_mono _ h
  simp only [Limitation.lastDay, he, earlier_toDays]
  omega

/-! ## Contractual clauses, nuclear damage and amendment of limits (Annex I, Arts. 18, 20, 23) -/

/-- Annex I, Art. 18: a clause agreed before the incident is void if it relieves liability,
    lowers a limit (other than a deductible within Art. 8(4)), shifts the carrier's burden of
    proof or restricts the forum options of Art. 17; the contract stays valid. -/
def clauseVoid (beforeIncident relieves lowersLimit shiftsBurden restrictsForum : Bool) : Bool :=
  beforeIncident && (relieves || lowersLimit || shiftsBurden || restrictsForum)

/-- Annex I, Art. 20: no liability for nuclear damage where the operator of a nuclear
    installation is liable under the Paris or Vienna Convention or an equivalent national law. -/
def nuclearExcluded (parisOrVienna equivalentNationalLaw : Bool) : Bool :=
  parisOrVienna || equivalentNationalLaw

/-- Annex I, Art. 23(7)(b), (c): an increased limit stays within three times the original and
    within 6 % a year compound over `years` since the Protocol was opened for signature. -/
def amendmentAllowed (base proposed years : Nat) : Bool :=
  decide (proposed ≤ 3 * base) && decide (proposed * 100 ^ years ≤ base * 106 ^ years)

/-- Annex I, Art. 23(8), (9): accepted 18 months after notification, in force 18 months after
    acceptance. -/
def amendmentInForce (notification : Date) : Date := (notification.addMonths 18).addMonths 18

/-! ## Delegated acts (Arts. 9 and 9a) -/

/-- Art. 9(1), second subparagraph: delegated acts on the limits for Class B ships by
    31 December 2016. -/
def classBLimitsDeadline : Date := ⟨2016, 12, 31⟩

/-- Art. 9a(2): the delegation runs for five years from 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 9a(2): the end of the `k`-th five-year period (0 for the first), with tacit
    extension. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 9a(2): the report, nine months before the end of the first period. -/
def delegationReportDeadline : Date := ⟨2023, 10, 26⟩

/-- Art. 9a(2): the opposition, three months before the end of the first period. -/
def oppositionDeadline : Date := ⟨2024, 4, 26⟩

/-- Art. 9a(2): the first period ends on 26 July 2024. -/
theorem delegationPeriodEnd_first : delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ := by decide

/-- Art. 9a(2): the report deadline is nine months before the end. -/
theorem report_nine_months : delegationReportDeadline.addMonths 9 = delegationPeriodEnd 0 := by
  decide

/-- Art. 9a(2): the opposition deadline is three months before the end. -/
theorem opposition_three_months : oppositionDeadline.addMonths 3 = delegationPeriodEnd 0 := by
  decide

/-- Art. 9a(3): revocation takes effect the day after publication or on a later specified
    date. -/
def revocationEffective (publication : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => later (publication.addDays 1) d
  | none => publication.addDays 1

/-- Art. 9a(6): the end of the objection period, two months extendable by two. -/
def objectionEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then 4 else 2)

/-- Art. 9a(6): a delegated act enters into force if no objection was raised within the period,
    or earlier if both institutions declared they will not object. -/
def delegatedActInForce (objected bothWaived : Bool) (notification today : Date)
    (extended : Bool) : Bool :=
  !objected && (bothWaived || decide (objectionEnd notification extended < today))

end EuLaw.Transport.SeaPassengerLiability
