import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Capital increases of the European Central Bank: Regulation (EC) No 1009/2000

Source: Council Regulation (EC) No 1009/2000 of 8 May 2000 concerning capital increases of the
European Central Bank, OJ L 115, 16.5.2000, p. 1, ELI
<http://data.europa.eu/eli/reg/2000/1009/oj>, original text 32000R1009 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Governing Council of the ECB may increase the capital of the ECB beyond the amount
  of the first sentence of Art. 28(1) of the Statute by an additional amount of up to
  EUR 5000 million.
* Art. 2: entry into force on the day following publication.

Assumptions: the amounts are in million euro, as stated in the text.
-/

namespace EuLaw.Economy.ECBCapitalIncrease

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The cap (Art. 1) -/

/-- Art. 1: the additional amount, in million euro. -/
def additionalCapMillions : Nat := 5000

/-- Art. 1: an increase of up to the cap is allowed. -/
def allowed (millions : Nat) : Bool :=
  decide (millions ≤ additionalCapMillions)

/-- Art. 1: exactly EUR 5000 million is allowed, the text saying "up to". -/
theorem at_cap : allowed 5000 = true := by decide

/-- Art. 1: EUR 5001 million is not. -/
theorem above_cap : allowed 5001 = false := by decide

/-- Art. 1: a small increase is allowed. -/
theorem small_allowed : allowed 1000 = true := by decide

/-- Art. 1: the decision belongs to the Governing Council of the ECB. -/
def decidedBy (body : String) : Bool :=
  body == "Governing Council"

/-- Art. 1: the Governing Council decides. -/
theorem governing_council : decidedBy "Governing Council" = true := rfl

/-- Art. 1: another body does not. -/
theorem other_body : decidedBy "Council" = false := rfl

/-- Art. 1: several increases are checked against the cap together. -/
def cumulativeAllowed (first second : Nat) : Bool :=
  decide (first + second ≤ additionalCapMillions)

/-- Two increases of EUR 3000 and 2000 million fit the cap. -/
theorem two_increases_fit : cumulativeAllowed 3000 2000 = true := by decide

/-- Two increases of EUR 3000 and 3000 million exceed it. -/
theorem two_increases_exceed : cumulativeAllowed 3000 3000 = false := by decide

/-- The cumulative check is the same as the per-increase check on the sum. -/
theorem cumulative_eq (a b : Nat) : cumulativeAllowed a b = allowed (a + b) := rfl

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .dayFollowing)

/-- Art. 2: entry into force is exactly one day after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: for the OJ of 16 May 2000, entry into force on 17 May 2000. -/
theorem entry_2000 : entryDate ⟨2000, 5, 16⟩ = ⟨2000, 5, 17⟩ := by decide

end EuLaw.Economy.ECBCapitalIncrease
