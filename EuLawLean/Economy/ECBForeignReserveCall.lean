import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Further calls of foreign reserve assets by the ECB: Regulation (EC) No 1010/2000

Source: Council Regulation (EC) No 1010/2000 of 8 May 2000 concerning further calls of foreign
reserve assets by the European Central Bank, OJ L 115, 16.5.2000, p. 2, ELI
<http://data.europa.eu/eli/reg/2000/1010/oj>, original text 32000R1010 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: definitions of foreign reserve assets, national central bank and participating Member
  State.
* Art. 2(1): the ECB may effect further calls of foreign reserve assets beyond the limit of
  Art. 30(1) of the Statute, up to an additional EUR 50 000 million, in case of need.
* Art. 2(2): a Member State whose derogation has been abrogated transfers an amount obtained by
  multiplying the euro value of the assets already transferred by the ratio between the shares
  subscribed by its central bank and the shares already paid up by the other central banks.
* Art. 3: final provisions, entry into force on the day following publication.

Assumptions: the amounts are in million euro; the shares are numbers of shares.
-/

namespace EuLaw.Economy.ECBForeignReserveCall

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The cap (Art. 2(1)) -/

/-- Art. 2(1): the additional amount, in million euro. -/
def additionalCapMillions : Nat := 50000

/-- Art. 2(1): an amount up to the cap is allowed. -/
def allowed (millions : Nat) : Bool :=
  decide (millions ≤ additionalCapMillions)

/-- Art. 2(1): exactly the cap is allowed, the text saying "up to". -/
theorem at_cap : allowed 50000 = true := by decide

/-- Art. 2(1): above the cap, it is not. -/
theorem above_cap : allowed 50001 = false := by decide

/-- Art. 2(1): a further call is made only in case of need. -/
def callPossible (need : Bool) : Bool := need

/-- Art. 2(1): without need, no call. -/
theorem no_call_without_need : callPossible false = false := rfl

/-! ## The transfer formula (Art. 2(2)) -/

/-- Art. 2(2): the transfer amount, the euro value times the ratio of subscribed to paid-up
    shares, zero for a zero denominator. -/
def transferAmount (euroValue sharesSubscribed sharesPaidByOthers : Nat) : Nat :=
  if sharesPaidByOthers = 0 then 0 else euroValue * sharesSubscribed / sharesPaidByOthers

/-- Art. 2(2): a zero denominator gives nothing, without division by zero. -/
theorem zero_denominator (v s : Nat) : transferAmount v s 0 = 0 := by
  unfold transferAmount
  simp

/-- Art. 2(2): with one subscribed share against two paid up, half of the euro value is
    transferred. -/
theorem half_transfer : transferAmount 100 1 2 = 50 := by decide

/-- Art. 2(2): with as many subscribed as paid up, the whole euro value. -/
theorem full_transfer : transferAmount 100 2 2 = 100 := by decide

/-- Art. 2(2): the transfer never exceeds the euro value when no more shares are subscribed than
    paid up. -/
theorem bounded (v s p : Nat) (hp : 0 < p) (h : s ≤ p) : transferAmount v s p ≤ v := by
  unfold transferAmount
  simp only [if_neg (Nat.pos_iff_ne_zero.mp hp)]
  have hm : v * s ≤ v * p := Nat.mul_le_mul_left v h
  have hd : v * s / p ≤ v * p / p := Nat.div_le_div_right hm
  rwa [Nat.mul_div_cancel v hp] at hd

/-- Art. 2(2): the transfer is monotone in the euro value. -/
theorem monotone_value {v1 v2 s p : Nat} (hp : 0 < p) (h : v1 ≤ v2) :
    transferAmount v1 s p ≤ transferAmount v2 s p := by
  unfold transferAmount
  simp only [if_neg (Nat.pos_iff_ne_zero.mp hp)]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right s h)

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .dayFollowing)

/-- Art. 3: entry into force is exactly one day after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 3: for the OJ of 16 May 2000, entry into force on 17 May 2000. -/
theorem entry_2000 : entryDate ⟨2000, 5, 16⟩ = ⟨2000, 5, 17⟩ := by decide

/-! ## Definitions (Art. 1) -/

/-- Art. 1: a participating Member State is one which has adopted the single currency. -/
def participating (adoptedEuro : Bool) : Bool := adoptedEuro

/-- Art. 1: a State with the euro is participating. -/
theorem participating_state : participating true = true := rfl

/-- Art. 1: a State with a derogation is not. -/
theorem derogation_not_participating : participating false = false := rfl

end EuLaw.Economy.ECBForeignReserveCall
