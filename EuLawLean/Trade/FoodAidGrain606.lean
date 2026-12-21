import EuLawLean.Institutions.OfficialJournal

/-!
# Apportionment of grain under the Food Aid Convention

Council Regulation (EC) No 606/2000 of 13 March 2000 apportioning the quantities of grain
provided for under the Food Aid Convention 1995 (1.7.1998 to 30.6.1999)
(OJ L 73, 22.3.2000, p. 3), version 32000R0606, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2000/606/oj

Checked figures and rules:
* Art. 1: the minimum annual contribution of the Community and its Member States is
  1 755 000 tonnes of grain, of which the Community's share for 1 July 1998 to 30 June 1999 is
  1 040 800 tonnes.
* Art. 2: entry into force on the day following publication, 23 March 2000 for the OJ of
  22 March 2000.

Assumptions:
* The tonnes are whole tonnes, as the Regulation states them.

Not modelled: the Food Aid Convention itself, which is an international agreement outside the
Regulation.
-/

namespace EuLaw.Trade.FoodAidGrain606

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the apportionment -/

/-- Art. 1: the minimum annual contribution of the Community and the Member States, in tonnes.
    -/
def totalTonnes : Nat := 1755000

/-- Art. 1: the Community's share, in tonnes. -/
def communityTonnes : Nat := 1040800

/-- Art. 1: the Member States' remainder. -/
def memberStateTonnes : Nat := totalTonnes - communityTonnes

/-- Art. 1: the two shares add up to the total. -/
theorem shares_sum : communityTonnes + memberStateTonnes = totalTonnes := by decide

/-- Art. 1: the Community's share is more than half of the total. -/
theorem community_more_than_half : totalTonnes < 2 * communityTonnes := by decide

/-- Art. 1: the Member States' remainder is 714 200 tonnes. -/
theorem member_state_share : memberStateTonnes = 714200 := by decide

/-- Art. 1: the Community's share is the larger one. -/
theorem community_larger : memberStateTonnes < communityTonnes := by decide

/-! ## The aid period -/

/-- The aid period starts on 1 July 1998. -/
def periodStart : Date := ⟨1998, 7, 1⟩

/-- The aid period ends on 30 June 1999. -/
def periodLastDay : Date := ⟨1999, 6, 30⟩

/-- The period is exactly twelve months. -/
theorem twelve_months : periodStart.addMonths 12 = ⟨1999, 7, 1⟩ := by decide

/-- 30 June 1999 is the last day before 1 July 1999. -/
theorem last_day : periodLastDay.toDays + 1 = (⟨1999, 7, 1⟩ : Date).toDays := by decide

/-! ## Art. 2: entry into force -/

/-- Art. 2: publication on 22 March 2000 (OJ L 73). -/
def published : Date := ⟨2000, 3, 22⟩

/-- Art. 2: adoption on 13 March 2000. -/
def adopted : Date := ⟨2000, 3, 13⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: 23 March 2000. -/
theorem entry_eq : entryDate = ⟨2000, 3, 23⟩ := by decide

/-- Art. 2: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: adopted nine days before publication. -/
theorem adopted_nine_days_before : adopted.toDays + 9 = published.toDays := by decide

end EuLaw.Trade.FoodAidGrain606
