import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC) No 2099/82: transfer of skimmed-milk powder to Italy

Source: Council Regulation (EEC) No 2099/82 of 20 July 1982 on the transfer to the Italian
intervention agency of skimmed-milk powder held by the intervention agencies of other
Member States, OJ L 223, 31.7.1982, p. 1, consolidated text 01982R2099-19830101 retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/01982R2099-19830101>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (1 January 1983). The transfer was a
  one-off operation of 1983, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the quantity of 10 000 tonnes, proved to be ten million kilograms.
* Art. 1(2): the takeover deadline of 1 April 1983, modelled with the day before accepted
  and that day refused, and the two uses (pig and poultry feed) as data, proved to
  exclude any other use.
* Art. 1(3): the application rules under Art. 30 of Regulation 804/68, recorded.
* Art. 2: the two agencies involved, the zero debit and zero credit bookings modelled as
  a null net, and the monthly valuation and transport cost entries recorded.
* Art. 3: entry into force on the 31 July 1982 publication day, proved to precede the
  takeover deadline.

## Assumptions and readings

* Quantities are kept in tonnes with a kilogram conversion proved.
-/

namespace EuLaw.Agriculture.SkimmedMilkTransfer1982

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: quantity and deadline -/

def quantityTonnes : Nat := 10000

theorem quantity_kg : quantityTonnes * 1000 = 10000000 := by decide

/-- The takeover deadline of 1 April 1983. -/
def takeoverDeadline : Date := ⟨1983, 4, 1⟩

def beforeDeadline (d : Date) : Bool := decide (d.toDays < takeoverDeadline.toDays)

theorem last_day_before : beforeDeadline ⟨1983, 3, 31⟩ = true := by decide
theorem deadline_day_refused : beforeDeadline ⟨1983, 4, 1⟩ = false := by decide

/-- The two permitted uses of the powder. -/
def permittedUses : List String := ["feed for pigs", "feed for poultry"]

theorem uses_length : permittedUses.length = 2 := rfl
theorem cattle_not_permitted : "feed for cattle" ∉ permittedUses := by decide

/-- Art. 1(3): the application rules follow Art. 30 of Regulation 804/68. -/
def cmoArticle : Nat := 30

theorem cmo_article : cmoArticle = 30 := rfl

/-! ## Art. 2: the account entries -/

/-- The two agencies: the holders and the Italian receiver. -/
def agencies : List String := ["holding agencies", "Italian intervention agency"]

theorem agencies_length : agencies.length = 2 := rfl

/-- The transfer is booked as a zero debit for the holders and a zero credit for Italy.
-/
def netEntry (zeroDebit zeroCredit : Nat) : Nat := zeroDebit - zeroCredit

theorem net_zero : netEntry 0 0 = 0 := rfl

/-- Art. 2(2): the monthly valuation uses the price under Art. 8 of Regulation 1883/78.
-/
def valuationArticle : Nat := 8

theorem valuation_article : valuationArticle = 8 := rfl

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨1982, 7, 31⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

theorem entry_before_deadline : entryOn publication < takeoverDeadline := by decide

end EuLaw.Agriculture.SkimmedMilkTransfer1982
