import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 98/41/EC: registration of persons on board passenger ships

Source: Council Directive 98/41/EC of 18 June 1998 on the registration of persons sailing on
board passenger ships operating to or from ports of the Member States of the Community, OJ L 188,
2.7.1998, p. 35, <https://eur-lex.europa.eu/eli/dir/1998/41/oj>, consolidated version
01998L0041-20191221, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01998L0041-20191221>) on 18 December 2026.

Checked figures and rules:
* Art. 1: purpose, the safety and rescue of passengers and crew (recorded).
* Art. 2: definitions, a passenger ship carrying more than 12 passengers, and persons being all
  people on board irrespective of age.
* Art. 3: scope, with exclusions (ships of war, pleasure craft, port and inland vessels).
* Art. 4 and Art. 5: the counting before departure and the reporting; the twenty-mile threshold,
  and a transitional period of six years from 20 December 2017.
* Art. 6 and Art. 7: ships from outside the Community, and the capacity check before departure.
* Art. 8 and Art. 9: passenger registrar, and the possibility to lower the twenty-mile
  threshold.
* Art. 10 and Art. 11: data procedures and access by the designated authority, and the
  avoidance of undue delay or multiple collection.
* Art. 11a: data protection under Regulation 2016/679 (recorded).
* Art. 12 and Art. 13: delegated acts and the COSS committee procedure (recorded).
* Art. 12a: exercise of the delegation (recorded).
* Art. 14 and Art. 14a: penalties, and the Commission evaluation (recorded).
* Art. 15: compliance by 1 January 1999, Art. 5 applied no later than 1 January 2000.
* Art. 16: entry into force on the twentieth day after publication.
* Art. 17: addressed to the Member States (recorded).

Assumptions and readings:
- The passenger threshold is strict ("more than 12").
- Distances are in miles as natural numbers.
- The entry into force is a Regulation (EEC, Euratom) No 1182/71 period; the OJ of 2 July 1998
  being a Thursday, the twentieth day is Wednesday 22 July 1998.
-/

namespace EuLaw.Transport.PassengerShipRegistration1998

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the passenger threshold and the persons -/

/-- Art. 2: a passenger ship carries more than 12 passengers.
-/
def isPassengerShip (passengers : Nat) : Bool :=
  decide (12 < passengers)

theorem exactly_twelve_not_passenger_ship : isPassengerShip 12 = false := by decide

theorem thirteen_passengers_passenger_ship : isPassengerShip 13 = true := by decide

/-- Art. 2: the number of persons on board counts everyone, regardless of age.
-/
def headcount (ages : List Nat) : Nat :=
  ages.length

theorem a_minor_counts : headcount [5] = 1 := rfl

theorem count_ignores_age (ages : List Nat) : headcount ages = ages.length := rfl

/-! ## Art. 7: the capacity check -/

/-- Art. 7: a ship may not depart with more persons than its permitted capacity.
-/
def mayDepart (persons capacity : Nat) : Bool :=
  decide (persons ≤ capacity)

theorem at_capacity_ok : mayDepart 100 100 = true := by decide

theorem above_capacity_refused : mayDepart 101 100 = false := by decide

/-! ## Art. 5 and Art. 9: the twenty-mile threshold -/

/-- Art. 5: the reporting obligation applies beyond twenty miles.
-/
def needsReporting (miles : Nat) : Bool :=
  decide (20 < miles)

theorem at_twenty_not_needed : needsReporting 20 = false := by decide

theorem twentyone_needed : needsReporting 21 = true := by decide

/-- Art. 9(1): a Member State may lower the threshold.
-/
def loweredThreshold (new old : Nat) : Bool :=
  decide (new ≤ old)

theorem may_lower : loweredThreshold 10 20 = true := by decide

theorem may_not_raise : loweredThreshold 25 20 = false := by decide

/-! ## Art. 5: the six-year transitional period -/

/-- Art. 5: the start of the transitional period, 20 December 2017.
-/
def transitionalStart : Date := ⟨2017, 12, 20⟩

/-- Art. 5: the transitional period, six years.
-/
def transitionalYears : Nat := 6

/-- Art. 5: the end of the transitional period.
-/
def transitionalEnd : Date := transitionalStart.addMonths (12 * transitionalYears)

/-- Art. 5: the transitional period ends on 20 December 2023.
-/
theorem transitional_date : transitionalEnd.toDays = (⟨2023, 12, 20⟩ : Date).toDays := by
  decide

/-! ## Art. 15 and Art. 16: the 1999 dates and entry into force -/

/-- Art. 15(1): general compliance date.
-/
def complianceDate : Date := ⟨1999, 1, 1⟩

/-- Art. 15(1): the Art. 5 application date.
-/
def art5ApplicationDate : Date := ⟨2000, 1, 1⟩

/-- Art. 15(1): Art. 5 is applied later than the general compliance.
-/
theorem art5_later : complianceDate.toDays < art5ApplicationDate.toDays := by
  decide

/-- Publication date, from the OJ reference ("2.7.1998").
-/
def publicationDate : Date := ⟨1998, 7, 2⟩

/-- Art. 16: the twentieth-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 20)

/-- Art. 16: the period never ends before the twentieth day.
-/
theorem entry_not_before_twentieth_day : publicationDate.toDays + 20 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 20

end EuLaw.Transport.PassengerShipRegistration1998
