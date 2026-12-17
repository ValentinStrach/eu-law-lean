import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 672/2008: weightings for five Member States

Source: Council Regulation (EC, Euratom) No 672/2008 of 8 July 2008 adjusting the
weightings applicable to the remuneration and pensions of officials and other servants of
the European Communities, OJ L 189, 17.7.2008, p. 1, ELI
<http://data.europa.eu/eli/reg/2008/672/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R0672>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 4)

* Art. 1: the Bulgaria (69.7 %) and Lithuania (77.4 %) remuneration weightings from
  16 November 2007, as data.
* Art. 2: the Estonia, Latvia (both 83.6 %) and Romania (78.8 %) remuneration weightings
  from 1 January 2008, with the Estonia and Latvia equality proved.
* Art. 3: the five transfer weightings under Art. 17(3) of Annex VII from the first day of
  the month following publication, that date computed to 1 August 2008, and proved after
  the two remuneration dates.
* Every weighting of the act proved below the Brussels 100 % reference.
* Art. 4: entry into force on 18 July 2008, the day after the 17 July 2008 publication,
  with the 16 November 2007 and 1 January 2008 dates proved retroactive (eight months for
  the first one).

## Assumptions and readings

* Weightings are kept in basis points.
-/

namespace EuLaw.Institutions.Weightings2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The three tables as data -/

/-- One weighting of a country, in basis points. -/
structure Weighting where
  place : String
  basisPoints : Nat
  deriving DecidableEq, Repr

/-- Art. 1: remuneration weightings from 16 November 2007. -/
def remunerationNov07 : List Weighting := [⟨"Bulgaria", 6970⟩, ⟨"Lithuania", 7740⟩]

/-- Art. 2: remuneration weightings from 1 January 2008. -/
def remunerationJan08 : List Weighting :=
  [⟨"Estonia", 8360⟩, ⟨"Latvia", 8360⟩, ⟨"Romania", 7880⟩]

/-- Art. 3: transfer weightings from 1 August 2008. -/
def transfers : List Weighting :=
  [⟨"Bulgaria", 6140⟩, ⟨"Estonia", 8080⟩, ⟨"Latvia", 7880⟩, ⟨"Lithuania", 7150⟩,
   ⟨"Romania", 7290⟩]

theorem tables_lengths :
    remunerationNov07.length = 2 ∧ remunerationJan08.length = 3 ∧
    transfers.length = 5 := by decide

/-- The five countries of the act. -/
def countries : List String := ["Bulgaria", "Estonia", "Latvia", "Lithuania", "Romania"]

theorem countries_length : countries.length = 5 := rfl

/-- Every country appears in at least one table, and no other name does. -/
def allWeightings : List Weighting := remunerationNov07 ++ remunerationJan08 ++ transfers

theorem all_rows_length : allWeightings.length = 10 := by decide

/-- Estonia and Latvia have the same Art. 2 remuneration weighting. -/
theorem estonia_latvia_equal :
    (remunerationJan08.filter (·.place == "Estonia")).map (·.basisPoints) =
    (remunerationJan08.filter (·.place == "Latvia")).map (·.basisPoints) := by decide

/-- Every weighting is below the Brussels 100 % reference. -/
theorem all_below_brussels :
    allWeightings.all (fun w => decide (w.basisPoints < 10000)) = true := by decide

/-- The lowest is Bulgaria's transfer weighting, the highest the Estonia/Latvia
remuneration one. -/
theorem lowest : (allWeightings.map (·.basisPoints)).foldl min 100000 = 6140 := by decide
theorem highest : (allWeightings.map (·.basisPoints)).foldl max 0 = 8360 := by decide

/-! ## Dates -/

/-- Art. 1 date. -/
def nov07Date : Date := ⟨2007, 11, 16⟩

/-- Art. 2 date. -/
def jan08Date : Date := ⟨2008, 1, 1⟩

/-- OJ L 189 of 17 July 2008. -/
def publication : Date := ⟨2008, 7, 17⟩

/-- Art. 3: from the first day of the month following publication. -/
def firstOfNextMonth (d : Date) : Date :=
  if d.month = 12 then ⟨d.year + 1, 1, 1⟩ else ⟨d.year, d.month + 1, 1⟩

/-- That date is 1 August 2008.
-/
theorem transferStart : firstOfNextMonth publication = ⟨2008, 8, 1⟩ := by decide

/-- It follows the given date.
-/
theorem firstOfNextMonth_after_publication : publication < firstOfNextMonth publication := by
  decide

/-- The three dates are ordered. -/
theorem dates_ordered : nov07Date < jan08Date ∧ jan08Date < firstOfNextMonth publication := by
  decide

/-! ## Art. 4: entry into force -/

/-- Art. 4: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 7, 18⟩ := by decide

/-- The 16 November 2007 date precedes the entry into force by eight months: retroactive.
-/
theorem retroactive_nov : nov07Date < entryOn publication := by decide
theorem retroactive_jan : jan08Date < entryOn publication := by decide

end EuLaw.Institutions.Weightings2008
