import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Market capitalisation methodology for the FASTER withholding relief:
Commission Delegated Regulation (EU) 2026/110

Source: Commission Delegated Regulation (EU) 2026/110 supplementing Council Directive
(EU) 2025/50 with regard to regulatory technical standards on the calculation of the
market capitalisation, OJ L 2026/110, 21.4.2026, ELI
<http://data.europa.eu/eli/reg_del/2026/110/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the market capitalisation of a Member State is the total market value of
  shares admitted to trading on a regulated market or an MTF, issued by entities
  established there, as of 31 December of the year.
* Art. 1(2): per share, the number of shares outstanding times the share price.
* Art. 1(3): the price is the average of up to the last 100 transactions in the final
  5 minutes before the last trade of the year on the most liquid Union market; with 100 or
  more transactions, the 100 latest; with fewer, all of them; converted into euro where
  applicable.
* Art. 1(4): transaction data as reported under Art. 26 of Regulation 600/2014 and
  Delegated Regulation 2017/590; executed, not cancelled, transactions only.
* Art. 1(5): shares outstanding per Delegated Regulation 2017/567.
* Art. 1(6): shares no longer admitted before 31 December are excluded.
* Art. 1(7) and (8): the entity's capitalisation sums its shares, the State's aggregates
  the entities with a legal address there.
* Art. 2(1) and (2): the ratio of a State's market capitalisation to the Union total, as a
  percentage over the N Member States.
* Art. 3: entry into force on the twentieth day following publication (OJ of
  21 April 2026, so 11 May 2026).

Assumptions: percentages in basis points, prices and amounts in euro cents. Not modelled:
the formula image of Art. 2(2), stated as the ratio instead.
-/

namespace EuLaw.Tax.FasterMarketCap

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Share price (Art. 1(3) and (4)) -/

/-- Art. 1(3): the transaction window, five minutes. -/
def windowMinutes : Nat := 5

/-- Art. 1(3): the maximum number of transactions averaged, 100. -/
def maxTransactions : Nat := 100

/-- Art. 1(3): the transactions used, the 100 latest at most. -/
def transactionsUsed (executed : Nat) : Nat := min executed maxTransactions

/-- Art. 1(3): with fewer than 100 transactions, all are used. -/
theorem used_few : transactionsUsed 40 = 40 := by decide

/-- Art. 1(3): exactly 100 are used as they are. -/
theorem used_exactly : transactionsUsed 100 = 100 := by decide

/-- Art. 1(3): with more, only the 100 latest. -/
theorem used_many : transactionsUsed 250 = 100 := by decide

/-- Art. 1(4): only executed, non-cancelled transactions count. -/
def counted (executed cancelled : Bool) : Bool := executed && !cancelled

/-- Art. 1(4): an executed transaction counts. -/
theorem executed_counts : counted true false = true := rfl

/-- Art. 1(4): a cancelled one does not, even if executed. -/
theorem cancelled_not_counted : counted true true = false := rfl

/-- Art. 1(6): shares still admitted on 31 December are included. -/
def shareIncluded (delistedBefore : Bool) : Bool := !delistedBefore

/-- Art. 1(6): a share admitted is included. -/
theorem included : shareIncluded false = true := rfl

/-- Art. 1(6): a delisted share is excluded. -/
theorem excluded : shareIncluded true = false := rfl

/-! ## Aggregation (Art. 1(2), (7) and (8)) -/

/-- Art. 1(2): the market value of one share line, in cents. -/
def shareValue (outstanding priceCents : Nat) : Nat := outstanding * priceCents

/-- Art. 1(7): an entity's capitalisation, the sum over its share lines. -/
def entityCap (lines : List Nat) : Nat := lines.sum

/-- Art. 1(8): a State's capitalisation, the aggregate over its entities. -/
def stateCap (entities : List Nat) : Nat := entities.sum

/-- Art. 1(8): the State aggregate of two entities sums all their share lines. -/
theorem state_two_entities :
    stateCap [entityCap [10, 20], entityCap [5]] = 35 := by decide

/-- Art. 1(2) and (7): a capitalisation is monotone in each share value. -/
theorem entity_mono (a b : Nat) (h : a ≤ b) : entityCap [a] ≤ entityCap [b] := by
  unfold entityCap
  simp [h]

/-! ## The ratio (Art. 2) -/

/-- Art. 2: the ratio of a State to the Union total, in basis points. -/
def ratioBp (country total : Nat) : Nat := country * 10000 / total

/-- Art. 2: the ratio never exceeds 100 % for a country within the total. -/
theorem ratio_le_full (country total : Nat) (h : country ≤ total) (ht : 0 < total) :
    ratioBp country total ≤ 10000 := by
  unfold ratioBp
  calc country * 10000 / total ≤ total * 10000 / total :=
        Nat.div_le_div_right (Nat.mul_le_mul_right 10000 h)
    _ = 10000 := Nat.mul_div_right 10000 ht

/-- Art. 2: a country equal to the total has the 100 % ratio. -/
theorem ratio_full (total : Nat) (h : 0 < total) : ratioBp total total = 10000 := by
  unfold ratioBp
  exact Nat.mul_div_right 10000 h

/-- Art. 2: the half-country example, 50 %. -/
theorem ratio_half : ratioBp 500 1000 = 5000 := by decide

/-- Art. 2: the two complementary countries add up to 100 %. -/
theorem complementary_ratios : ratioBp 600 1000 + ratioBp 400 1000 = 10000 := by decide

/-- Art. 2: the ratio is monotone in the country's capitalisation. -/
theorem ratio_mono (a b total : Nat) (h : a ≤ b) : ratioBp a total ≤ ratioBp b total := by
  unfold ratioBp
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 2: the number of Member States is a parameter, 27 at present. -/
def memberStateCount : Nat := 27

/-- Art. 2: a complementary allocation of 600/400 gives 60 % and 40 %. -/
theorem ratios_split : ratioBp 600 1000 = 6000 ∧ ratioBp 400 1000 = 4000 := by decide

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: publication in the Official Journal on 21 April 2026. -/
def published : Date := ⟨2026, 4, 21⟩

/-- Art. 3: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 3: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 3: the Regulation entered into force on 11 May 2026. -/
theorem entry_eq : entryDate = ⟨2026, 5, 11⟩ := by decide

end EuLaw.Tax.FasterMarketCap
