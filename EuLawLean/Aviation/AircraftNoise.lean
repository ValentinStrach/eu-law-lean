import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2006/93/EC: operation of Chapter 3 aeroplanes

Source: Directive 2006/93/EC of the European Parliament and of the Council of 12 December 2006 on
the regulation of the operation of aeroplanes covered by Part II, Chapter 3, Volume 1 of Annex 16
to the Convention on International Civil Aviation, second edition (1988) (codified version), OJ
L 374, 27.12.2006, p. 1, ELI <http://data.europa.eu/eli/dir/2006/93/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32006L0093>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended since its codification: no
  `02006L0093-*` consolidated CELEX). It codifies Directive 92/14/EEC and repeals it (Art. 6).
* Art. 7: entry into force on the twentieth day following publication, so 16 January 2007 for
  the OJ of 27 December 2006.

## Provisions modelled

* Art. 1(2): scope, maximum take-off mass of 34 000 kg or more OR more than nineteen passenger
  seats, excluding seats for crew only. Both limbs proved at the boundary and each alone
  sufficient; the crew-seat subtraction checked.
* Art. 2(2): the territory excludes the overseas departments of (now) Art. 355(2) TFEU.
* Art. 3(3): every Member State recognises an exemption granted by another Member State for
  aeroplanes entered on the latter's register.
* Art. 3(4): a temporary exemption is limited to operations of an exceptional nature or to
  non-revenue flights for alterations, repair or maintenance; each ground alone suffices.
* Art. 5: penalties must be effective, proportionate and dissuasive, each proved necessary.
* Art. 6: repeal of Directive 92/14/EEC and the transposition time-limits of Annex I, Part B
  as data, proved ordered.
* Art. 7: entry into force twenty days after publication.

## Assumptions and readings

* Art. 1(2): the two limbs are alternatives ("or"), so an aeroplane is in scope when either
  holds. Seats are counted excluding crew seats, as the text says; `passengerSeats` subtracts.
* Art. 3(3): recognition is modelled as the register State of the aeroplane matching the State
  that granted the exemption; the text says "in respect of aeroplanes entered on the registers
  of the latter".
* Art. 3(4): the two indents are alternatives; further conditions of the individual case
  ("it would be unreasonable to withhold") are inputs.
* Not modelled, and named in the articles JSON: Art. 4 (communication of national texts) and
  Art. 8 (addressees). The Chapter 3 standards themselves are an external technical standard.
-/

namespace EuLaw.Aviation.AircraftNoise

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1(2): scope -/

/-- Art. 1(2): in scope when the maximum take-off mass is 34 000 kg or more, or when more than
    nineteen passenger seats are certified. -/
def inScope (maxTakeoffMassKg seats : Nat) : Bool :=
  decide (34000 ≤ maxTakeoffMassKg) || decide (19 < seats)

/-- 33 999 kg and nineteen seats: out of scope. -/
theorem below_both_limits : inScope 33999 19 = false := by decide

/-- 34 000 kg: in scope by the mass. -/
theorem at_mass_limit : inScope 34000 19 = true := by decide

/-- Twenty seats: in scope by the seats. -/
theorem at_seat_limit : inScope 33999 20 = true := by decide

/-- The mass limit alone puts any aeroplane in scope. -/
theorem mass_suffices (s : Nat) : inScope 34000 s = true := by
  unfold inScope
  simp

/-- The seat limit alone puts any aeroplane in scope. -/
theorem seats_suffice (m : Nat) : inScope m 20 = true := by
  unfold inScope
  simp

/-- Art. 1(2): seats are counted excluding seats for crew only. -/
def passengerSeats (totalSeats crewSeats : Nat) : Nat :=
  totalSeats - crewSeats

/-- 25 seats of which 6 for the crew: 19 passenger seats, out of scope. -/
theorem crew_seats_excluded : inScope 1000 (passengerSeats 25 6) = false := by decide

/-- One more passenger seat: in scope. -/
theorem one_more_passenger : inScope 1000 (passengerSeats 26 6) = true := by decide

/-! ## Art. 2(2): territory -/

/-- Art. 2(2): airports in the overseas departments are outside the territory. -/
def airportCovered (overseasDepartment : Bool) : Bool := !overseasDepartment

theorem mainland_airport_covered : airportCovered false = true := rfl

theorem overseas_airport_not_covered : airportCovered true = false := rfl

/-! ## Art. 3: exemptions -/

/-- Art. 3(3): an exemption granted by a Member State is recognised for aeroplanes entered on
    that State's register. States are compared by an opaque code. -/
def exemptionRecognised (registerState grantingState : Nat) : Bool :=
  registerState == grantingState

/-- A State always recognises its own exemption. -/
theorem own_exemption_recognised (s : Nat) : exemptionRecognised s s = true := by
  simp [exemptionRecognised]

/-- An exemption granted by another State is not recognised for an aeroplane on a different
    register. -/
theorem other_exemption_not_recognised (a b : Nat) (h : a ≠ b) :
    exemptionRecognised a b = false := by
  simp [exemptionRecognised, h]

/-- A temporary exemption case, Art. 3(4)(a), (b). -/
structure TemporaryUse where
  /-- The operations are of such an exceptional nature, Art. 3(4)(a). -/
  exceptional : Bool
  /-- A non-revenue flight for alterations, repair or maintenance, Art. 3(4)(b). -/
  nonRevenueMaintenance : Bool
  deriving DecidableEq, Repr

/-- Art. 3(4): temporary use is permitted on either ground. -/
def temporaryUseAllowed (u : TemporaryUse) : Bool :=
  u.exceptional || u.nonRevenueMaintenance

/-- An ordinary revenue flight gets no temporary exemption. -/
theorem ordinary_flight_not_allowed : temporaryUseAllowed ⟨false, false⟩ = false := rfl

/-- The exceptional nature alone suffices. -/
theorem exceptional_allowed : temporaryUseAllowed ⟨true, false⟩ = true := rfl

/-- The non-revenue maintenance flight alone suffices. -/
theorem maintenance_allowed : temporaryUseAllowed ⟨false, true⟩ = true := rfl

/-! ## Art. 5: penalties -/

/-- Art. 5: a penalty must be effective, proportionate and dissuasive. -/
def penaltyAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

theorem adequate_when_all_three : penaltyAdequate true true true = true := rfl

/-- An ineffective penalty is inadequate. -/
theorem ineffective_inadequate : penaltyAdequate false true true = false := rfl

/-- A disproportionate penalty is inadequate. -/
theorem disproportionate_inadequate : penaltyAdequate true false true = false := rfl

/-- A penalty that does not dissuade is inadequate. -/
theorem non_dissuasive_inadequate : penaltyAdequate true true false = false := rfl

/-! ## Art. 6: repeal and transposition time-limits -/

/-- Annex I, Part B (referred to by Art. 6): transposition time-limits of the repealed
    Directives 92/14/EEC, 98/20/EC and 1999/28/EC. -/
def transpositionDeadlines : List Date := [⟨1992, 7, 1⟩, ⟨1999, 3, 1⟩, ⟨1999, 9, 1⟩]

theorem transpositionDeadlines_length : transpositionDeadlines.length = 3 := rfl

theorem transpositionDeadlines_nodup : transpositionDeadlines.Nodup := by decide

/-- The three time-limits are in chronological order. -/
theorem transpositionDeadlines_ordered :
    (⟨1992, 7, 1⟩ : Date) < ⟨1999, 3, 1⟩ ∧ (⟨1999, 3, 1⟩ : Date) < ⟨1999, 9, 1⟩ :=
  ⟨by decide, by decide⟩

/-! ## Art. 7: entry into force -/

/-- OJ L 374 of 27 December 2006. -/
def publication : Date := ⟨2006, 12, 27⟩

/-- Art. 7: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- Art. 7 is a twenty-day offset from publication. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Directive entered into force on 16 January 2007. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2007, 1, 16⟩ := by decide

/-! ## Art. 4: communication of national provisions -/

/-- Art. 4: Member States communicate the texts of their national provisions to the
    Commission; compliance needs the communication. -/
def communicated (adopted sentToCommission : Bool) : Bool := adopted && sentToCommission

theorem adopted_not_sent : communicated true false = false := rfl

/-! ## Art. 8: addressees -/

/-- Art. 8: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees.length = 1 := rfl

end EuLaw.Aviation.AircraftNoise
