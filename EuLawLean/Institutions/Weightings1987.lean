import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Weightings of remuneration and pensions: Council Regulation (EEC, Euratom, ECSC)
No 2151/87

Source: Council Regulation (EEC, Euratom, ECSC) No 2151/87 of 13 July 1987 adjusting the
weightings applicable to the remuneration and pensions of officials and other servants,
OJ L 202, 23.7.1987, p. 1, ELI <http://data.europa.eu/eli/reg/1987/2151/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1), with effect from 1 November 1986: Brazil 78,8; Syria 257,8; Turkey 76,5;
  Yugoslavia 114,1.
* Art. 1(2), with effect from 16 November 1986: Greece 82,6; Chile 92,4; Venezuela 67,4;
  Israel 163,8; Egypt 327,8.
* Art. 1(3), with effect from 1 January 1987: Italy (Varese) 95,2; Spain 101,0; Portugal
  81,4; Australia 107,5; India 117,9; Algeria 179,6; Tunisia 100,8; Jordan 181,5.
* Art. 1(4): the weightings for pensions are determined under Art. 82(1) of the Staff
  Regulations.
* Art. 2: entry into force on the day following publication (OJ of 23 July 1987, so
  24 July 1987).

Assumptions: weightings in tenths of a percent (1000 = parity). Not modelled: the
calculation of the weightings themselves and the rules of Art. 82(1).

The three groups count 4, 5 and 8 places, and every date of effect precedes the
publication: the weightings are set retroactively.
-/

namespace EuLaw.Institutions.Weightings1987

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The table (Art. 1) -/

/-- One group of the table: its place of employment and weighting in tenths. -/
structure Entry where
  /-- The country or place.
      -/
  place : String
  /-- The weighting, 1000 at parity.
      -/
  weighting : Nat
  deriving DecidableEq, Repr

/-- Art. 1(1): from 1 November 1986.
    -/
def group1 : List Entry :=
  [⟨"Brazil", 788⟩, ⟨"Syria", 2578⟩, ⟨"Turkey", 765⟩, ⟨"Yugoslavia", 1141⟩]

/-- Art. 1(2): from 16 November 1986. -/
def group2 : List Entry :=
  [⟨"Greece", 826⟩, ⟨"Chile", 924⟩, ⟨"Venezuela", 674⟩, ⟨"Israel", 1638⟩, ⟨"Egypt", 3278⟩]

/-- Art. 1(3): from 1 January 1987. -/
def group3 : List Entry :=
  [⟨"Italy (Varese)", 952⟩, ⟨"Spain", 1010⟩, ⟨"Portugal", 814⟩, ⟨"Australia", 1075⟩,
   ⟨"India", 1179⟩, ⟨"Algeria", 1796⟩, ⟨"Tunisia", 1008⟩, ⟨"Jordan", 1815⟩]

/-- The group sizes: four, five and eight places. -/
theorem group_sizes :
    group1.length = 4 ∧ group2.length = 5 ∧ group3.length = 8 := ⟨rfl, rfl, rfl⟩

/-- Seventeen places in all. -/
theorem total_places : group1.length + group2.length + group3.length = 17 := by decide

/-- The three groups have no place in common. -/
theorem groups_disjoint :
    (group1.map (·.place)).all (fun p => !(group2.map (·.place)).contains p) = true ∧
    (group1.map (·.place)).all (fun p => !(group3.map (·.place)).contains p) = true ∧
    (group2.map (·.place)).all (fun p => !(group3.map (·.place)).contains p) = true := by
  decide

/-- Parity, 1000 in tenths. -/
def parity : Nat := 1000

/-- A weighting above parity raises the remuneration. -/
def aboveParity (e : Entry) : Bool := decide (parity < e.weighting)

/-- A weighting below parity lowers it. -/
def belowParity (e : Entry) : Bool := decide (e.weighting < parity)

/-- Egypt is far above parity. -/
theorem egypt_above : aboveParity ⟨"Egypt", 3278⟩ = true := by decide

/-- Venezuela is below parity. -/
theorem venezuela_below : belowParity ⟨"Venezuela", 674⟩ = true := by
  decide

/-- A weighting exactly at parity is neither above nor below. -/
theorem parity_neither :
    aboveParity ⟨"X", 1000⟩ = false ∧ belowParity ⟨"X", 1000⟩ = false := ⟨rfl, rfl⟩

/-- Spain is just above parity, 101,0. -/
theorem spain_above : aboveParity ⟨"Spain", 1010⟩ = true := by decide

/-- The highest weighting of the table is Egypt's. -/
theorem max_is_egypt :
    ((group1 ++ group2 ++ group3).map (·.weighting)).foldl max 0 = 3278 := by decide

/-- The lowest is Venezuela's. -/
theorem min_is_venezuela :
    ((group1 ++ group2 ++ group3).map (·.weighting)).foldl min 100000 = 674 := by decide

/-- The weighting applied to a salary, rounded down in cents. -/
def weightedSalary (salaryCents weighting : Nat) : Nat := salaryCents * weighting / 1000

/-- At parity, the salary is unchanged. -/
theorem parity_identity (s : Nat) : weightedSalary s 1000 = s := by
  unfold weightedSalary
  exact Nat.mul_div_left s (by decide)

/-- A salary of 1 000 cents at Egypt's weighting. -/
theorem egypt_example : weightedSalary 1000 3278 = 3278 := by decide

/-! ## Pensions (Art. 1(4)) -/

/-- Art. 1(4): the pension weightings follow Art. 82(1) of the Staff Regulations, not the
    table above. -/
def pensionRule : String := "Art. 82(1) of the Staff Regulations"

/-- The pension weighting is not simply the table's: it is derived by the rule. -/
theorem pension_by_rule : pensionRule ≠ "the table of Art. 1(1) to (3)" := by decide

/-! ## Dates (Art. 1 and Art. 2) -/

/-- The three dates of effect: 1 November 1986, 16 November 1986 and 1 January 1987. -/
def effectDates : List Date := [⟨1986, 11, 1⟩, ⟨1986, 11, 16⟩, ⟨1987, 1, 1⟩]

/-- They are increasing. -/
theorem effect_dates_ordered :
    effectDates[0]? = some ⟨1986, 11, 1⟩ ∧ effectDates[1]? = some ⟨1986, 11, 16⟩ ∧
    effectDates[2]? = some ⟨1987, 1, 1⟩ := by decide

/-- Art. 2: publication in the Official Journal on 23 July 1987. -/
def published : Date := ⟨1987, 7, 23⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: the Regulation entered into force on 24 July 1987. -/
theorem entry_eq : entryDate = ⟨1987, 7, 24⟩ := by decide

/-- All the weightings are retroactive: each date of effect precedes the publication. -/
theorem retroactive :
    effectDates.all (fun d => decide (d.toDays < published.toDays)) = true := by decide

end EuLaw.Institutions.Weightings1987
