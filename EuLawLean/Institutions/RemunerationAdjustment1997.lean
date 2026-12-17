import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EC, Euratom) No 2591/97: remuneration and pensions adjustment, 1997

Source: Council Regulation (ECSC, EC, Euratom) No 2591/97 of 18 December 1997 adjusting
with effect from 1 July 1997 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 351, 23.12.1997, p. 1,
ELI <http://data.europa.eu/eli/reg/1997/2591/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31997R2591>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the salary and pension tables for one reference date, so its operation is spent
  while its text remains in force.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the three Belgian franc amounts replaced, each replacement proved an increase
  (BEF 6 425 to 6 566, 14 782 to 15 107 and 7 394 to 7 557); the salary table is a
  placeholder in the text and not modelled.
* Art. 2: the table in Art. 63 of the Conditions of Employment is a placeholder; cited
  only.
* Art. 3: the Annex VII table is a placeholder; cited only.
* Art. 4: the Annex VII amounts are placeholders; cited only.
* Art. 5: the date 1 July 1996 replaced by 1 July 1997 in Art. 63 of the Staff
  Regulations, proved to be a later date.
* Art. 6(1): the weightings table is a placeholder; cited only.
* Art. 6(2): pension weightings under Art. 82(1), Arts. 3 to 10 of Regulation 2175/88 kept
  in force (eight articles as data).
* Art. 6(3): a possible further Council regulation before 31 December 1998 with effect
  from 1 July 1998, proved to have its effect date before its deadline, and the same
  retrospective adjustment duty modelled as a comparison.
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowance amounts as data, proved strictly increasing.
* Art. 9: the 4,087745 weighting factor kept in millionths and proved between 4 and 5,
  and proved lower than the 4,165412 factor of the following year's Regulation 2762/98.
* Art. 10: entry into force on 24 December 1997, the day after publication, with the
  1 July 1997 adjustment dates proved retroactive.

## Assumptions and readings

* Percentages and factors are kept in millionths, amounts in Belgian francs.
* Several articles replace tables that the CELLAR text renders as ">TABLE>"; they are
  marked partly covered and the act is marked partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1997

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Belgian franc amounts -/

/-- One amount replaced in the Staff Regulations, in Belgian francs. -/
structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): the three amounts replaced from 1 July 1997. -/
def replacements : List Replacement :=
  [⟨6425, 6566⟩, ⟨14782, 15107⟩, ⟨7394, 7557⟩]

theorem replacements_length : replacements.length = 3 := rfl

/-- Every replacement increases the amount. -/
theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-- The 1997 Annex VII amounts are the old amounts of the 1998 Regulation: the two acts
chain, the 1998 old values being 6566, 15107 and 7557. -/
def nextYearOldAmounts : List Nat := [6566, 15107, 7557]

theorem chains_with_1998 :
    replacements.map (·.newAmount) = nextYearOldAmounts := rfl

/-! ## Art. 5: the date replaced -/

/-- Art. 5: '1 July 1996' is replaced by '1 July 1997'. -/
def oldReferenceDate : Date := ⟨1996, 7, 1⟩
def newReferenceDate : Date := ⟨1997, 7, 1⟩

theorem replacement_is_later : oldReferenceDate < newReferenceDate := by decide

/-! ## Art. 6: weightings and the foreseen 1998 adjustment -/

/-- Art. 6(2): Arts. 3 to 10 of Regulation 2175/88 remain in force. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl
theorem two_not_continued : 2 ∉ continuedArticles := by decide

/-- Art. 6(3): a further Council regulation may establish new weightings with effect from
1 July 1998, adopted before 31 December 1998. -/
def foreseenEffectDate : Date := ⟨1998, 7, 1⟩
def foreseenDeadline : Date := ⟨1998, 12, 31⟩

/-- The effect date is before the deadline. -/
theorem foreseen_ordered : foreseenEffectDate < foreseenDeadline := by decide

/-- Regulation 2762/98, which realized this, was published on 22 December 1998, before the
deadline. -/
def actualNextPublication : Date := ⟨1998, 12, 22⟩

theorem realized_before_deadline : actualNextPublication < foreseenDeadline := by decide

/-- The next Regulation was published after the foreseen effect date, so it had to
adjust retroactively, as Art. 6(3) provides. -/
theorem realized_retroactively : foreseenEffectDate < actualNextPublication := by decide

/-- Art. 6(3): the institutions adjust remuneration positively or negatively depending
on whether the new weightings raise or lower it, the same exclusive comparison as in the
following year's Regulation. -/
def owedToStaff (previousW newW : Nat) : Bool := previousW < newW
def downwardAdjustment (previousW newW : Nat) : Bool := newW < previousW

theorem exclusive (p n : Nat) :
    (owedToStaff p n && downwardAdjustment p n) = false := by
  cases hp : owedToStaff p n with
  | false => exact Bool.false_and _
  | true =>
    simp only [owedToStaff, decide_eq_true_eq] at hp
    rw [Bool.true_and]
    exact decide_eq_false (Nat.lt_asymm hp)

/-! ## Art. 8: shiftwork allowances -/

/-- Art. 8: the four shiftwork allowance amounts, in Belgian francs. -/
def shiftworkAllowances : List Nat := [11423, 17241, 18852, 25701]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl

/-- The amounts are strictly increasing in the order of the text. -/
theorem shiftwork_ordered :
    11423 < 17241 ∧ 17241 < 18852 ∧ 18852 < 25701 := by decide

theorem shiftwork_last_largest : shiftworkAllowances.foldl max 0 = 25701 := by decide

/-! ## Art. 9: the weighting factor -/

/-- Art. 9: the factor 4,087745 in millionths. -/
def amountsFactor : Nat := 4087745

/-- Art. 9 of the following year's Regulation 2762/98 sets 4,165412. -/
def nextYearFactor : Nat := 4165412

/-- The factor is between 4 and 5. -/
theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide

/-- And below the following year's factor. -/
theorem below_next_year : amountsFactor < nextYearFactor := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 351 of 23 December 1997. -/
def publication : Date := ⟨1997, 12, 23⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 24 December 1997. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1997, 12, 24⟩ := by decide

/-- The 1 July 1997 adjustment precedes the entry into force: it is retroactive. -/
theorem retroactive : newReferenceDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment1997
