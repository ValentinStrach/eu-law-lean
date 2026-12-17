import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 3231/94: measures from the GATT Article XXIV:6 negotiations

Source: Council Regulation (EC) No 3231/94 of 22 December 1994 concerning certain measures
resulting from the conclusion of negotiations under Article XXIV: 6 and other measures
necessary for the establishment of the Community tariff arrangements, OJ L 338, 28.12.1994,
p. 1, ELI <http://data.europa.eu/eli/reg/1994/3231/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31994R3231>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 3: entry into force on the publication day, 28 December 1994, with application from
  1 January 1995.

## Provisions modelled

* Art. 1(1): the two reductions of half a percentage point, on 1 January 1995 and 1 January
  1997, proved to make the one-point total of the Uruguay Round reductions concerned.
* Art. 1(1): the reduction applied to a present rate, with the low-rate edge proved: a rate of
  3 tenths of a point becomes 0 by truncated subtraction (the floor is the model's assumption,
  the text not settling a rate below the reduction), and the two successive reductions proved
  to equal the one-point reduction for every rate.
* Art. 1(1): the two application dates proved two years apart.
* Art. 1(2): the agricultural measures applied until 30 June 1995, proved to end the day
  before 1 July 1995.
* Art. 3: entry into force on the publication day itself, proved, and proved to precede the
  1 January 1995 application date.

## Assumptions and readings

* Duty rates are kept in tenths of a percentage point (0.5 points is 5).
* The reduction stops at zero: `presentRateTenths - 5` truncates, so rates below 5 all give 0.
* Not modelled: Art. 2 (the chemical products of Annex B and their rates), the Annex A list.

## Assumptions

* The Annex tables are data.
-/

namespace EuLaw.Customs.GattUruguayTariffs

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the two half-point reductions -/

/-- Half a percentage point, in tenths. -/
def halfPointTenths : Nat := 5

/-- The one-point total, in tenths. -/
def totalReductionTenths : Nat := 10

/-- Two half-point reductions make the one-point total. -/
theorem two_halves_make_one : 2 * halfPointTenths = totalReductionTenths := rfl

/-- A duty rate after one half-point reduction, in tenths. -/
def reducedRate (presentRateTenths : Nat) : Nat :=
  presentRateTenths - halfPointTenths

/-- After the reductions of 1995 and 1997 the rate is one point lower (truncated subtraction
    being associative, this holds for every rate). -/
theorem twice_reduced (r : Nat) : reducedRate (reducedRate r) = r - totalReductionTenths := by
  unfold reducedRate
  rw [Nat.sub_sub]
  rfl

/-- A present rate of 6 tenths becomes 1 after one reduction. -/
theorem example_6 : reducedRate 6 = 1 := by decide

/-- A present rate of 3 tenths becomes 0: the truncation at zero, an assumption of the model. -/
theorem truncated_at_3 : reducedRate 3 = 0 := by decide

/-- A present rate of exactly 5 tenths becomes 0 too. -/
theorem five_becomes_zero : reducedRate 5 = 0 := by decide

/-- The first reduction applies on 1 January 1995. -/
def firstReduction : Date := ⟨1995, 1, 1⟩

/-- The second on 1 January 1997. -/
def secondReduction : Date := ⟨1997, 1, 1⟩

/-- Two years apart. -/
theorem two_years_apart : firstReduction.addMonths 24 = secondReduction := by decide

/-- Art. 1(2): the agricultural measures run until 30 June 1995. -/
def agriculturalEnd : Date := ⟨1995, 6, 30⟩

/-- The day after is 1 July 1995, when the tariff measures enter into force. -/
theorem agricultural_day_after : agriculturalEnd.addDays 1 = ⟨1995, 7, 1⟩ := by decide

/-! ## Art. 3: entry into force -/

/-- OJ L 338 of 28 December 1994. -/
def publication : Date := ⟨1994, 12, 28⟩

/-- Art. 3(1): entry into force on the publication day itself. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The publication-day rule returns the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Regulation entered into force on 28 December 1994. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1994, 12, 28⟩ := rfl

/-- Art. 3(2): it applies from 1 January 1995, four days later. -/
theorem application_after_entry : entryOn publication < firstReduction := by decide

/-! ## Art. 2: chemical products of Annex B -/

/-- Art. 2: for the chemical products listed in Annex B, the rate applicable on 1 January
    1995 is the one in column 6 of that Annex, not the reduced rate of Art. 1. -/
def rateOn1995 (inAnnexB : Bool) (column6Tenths presentRateTenths : Nat) : Nat :=
  if inAnnexB then column6Tenths else reducedRate presentRateTenths

theorem annexB_column6 : rateOn1995 true 40 65 = 40 := rfl

theorem other_reduced : rateOn1995 false 40 65 = 60 := by decide

/-- Art. 2: the Annex B rates apply from the first reduction date. -/
def annexBFrom : Date := firstReduction

theorem annexB_date : annexBFrom = ⟨1995, 1, 1⟩ := rfl

end EuLaw.Customs.GattUruguayTariffs
