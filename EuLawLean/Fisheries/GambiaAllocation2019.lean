import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Gambia Protocol: Regulation (EU) 2019/1333

Source: Council Regulation (EU) 2019/1333 of 25 June 2019 on the allocation of fishing
opportunities under the Protocol on the implementation of the Sustainable Fisheries
Partnership Agreement between the European Union and the Republic of The Gambia,
OJ L 208, 8.8.2019, p. 42, CELEX 32019R1333, ELI
<https://eur-lex.europa.eu/eli/reg/2019/1333/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32019R1333).

Checked figures and rules:
* Art. 1: the tuna seiner lines are Spain 16 vessels and France 12, total 28, and the
  pole-and-line lines Spain 8 and France 2, total 10, so 38 vessels in all, with Spain 24
  and France 14 proved to add up.
* Art. 1: the deep-water demersal trawler lines give Spain a maximum of 3 vessels active
  at any moment, 10 quarterly fishing authorisations per year and 625 tonnes of target
  species, and Greece a maximum of 2 vessels (in two different quarters) and 125 tonnes.
  The target-species tonnages are proved to total 750 tonnes, with Spain's share proved
  five sixths of it, and Greece is proved to have no quarterly authorisation figure
  stated (kept as `none`, not filled in by hand).
* Art. 2: entry into force on 9 August 2019, the day after the 8 August 2019 publication,
  with application from 31 July 2019 (the signature, recital 5), proved to precede the
  entry into force by 9 days (retroactive application).

Assumptions:
* Vessels, quarterly authorisations and tonnes are kept in separate fields so the units
  cannot be mixed.
* Dates are calendar days.

Not modelled: the Partnership Agreement and the Protocol themselves (six-year duration),
the authorisation procedure, the cooperation on quarterly authorisations (footnote 3).
-/

namespace EuLaw.Fisheries.GambiaAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the vessel allocation -/

/-- The two vessel categories with plain counts. -/
inductive Category where
  | tunaSeiners
  | poleAndLine
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the four vessel lines.
    -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 16⟩, ⟨"France", .tunaSeiners, 12⟩,
    ⟨"Spain", .poleAndLine, 8⟩, ⟨"France", .poleAndLine, 2⟩]

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .tunaSeiners = 28 := by decide

/-- Art. 1(b): the pole-and-line lines total 10 (8 + 2).
    -/
theorem poleAndLine_total : totalFor .poleAndLine = 10 := by decide

/-- Art. 1: 38 vessels in all.
    -/
theorem vessel_grand_total :
    totalFor .tunaSeiners + totalFor .poleAndLine = 38 := by decide

/-- The total vessels for one Member State.
    -/
def stateVessels (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 24 vessels (16 + 8).
    -/
theorem spain_vessels : stateVessels "Spain" = 24 := by decide

/-- Art. 1: France gets 14 vessels (12 + 2).
    -/
theorem france_vessels : stateVessels "France" = 14 := by decide

/-- Art. 1: the two Member States' shares add up to the vessel total.
    -/
theorem vessels_add_up : stateVessels "Spain" + stateVessels "France" = 38 := by decide

/-! ## Art. 1: the deep-water demersal trawler table -/

/-- One trawler line. The quarterly authorisations are optional: the text states them
    for Spain only. -/
structure TrawlerRow where
  memberState : String
  maxActive : Nat
  quarterly : Option Nat
  tonnes : Nat
  deriving Repr

/-- Art. 1(c): the two trawler lines.
    -/
def trawlerRows : List TrawlerRow :=
  [⟨"Spain", 3, some 10, 625⟩, ⟨"Greece", 2, none, 125⟩]

/-- Art. 1(c): the maximum active vessels, summed over the rows.
    -/
def maxActiveTotal : Nat := (trawlerRows.map (·.maxActive)).foldl (· + ·) 0

/-- Art. 1(c): five trawlers may be active at any moment (3 + 2).
    -/
theorem maxActive_total : maxActiveTotal = 5 := by decide

/-- Art. 1(c): Spain may keep more trawlers active than Greece.
    -/
theorem spain_more_active :
    ((trawlerRows.filter (fun r => r.memberState == "Greece")).map (·.maxActive)).foldl
        (· + ·) 0
      < ((trawlerRows.filter (fun r => r.memberState == "Spain")).map (·.maxActive)).foldl
          (· + ·) 0 := by
  decide

/-- Art. 1(c): the target-species tonnages total 750.
    -/
theorem tonnes_total : (trawlerRows.map (·.tonnes)).foldl (· + ·) 0 = 750 := by decide

/-- Art. 1(c): Spain holds five sixths of the target-species tonnage (625 of 750).
    -/
theorem spain_five_sixths : 625 * 6 = 5 * 750 := by decide

/-- Art. 1(c): the quarterly authorisations are stated for Spain only.
    -/
theorem quarterly_only_spain :
    ((trawlerRows.filter (fun r => r.memberState == "Spain")).map (·.quarterly))
        = [some 10] ∧
      ((trawlerRows.filter (fun r => r.memberState == "Greece")).map (·.quarterly))
        = [none] := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 208, 8.8.2019, p. 42).
    -/
def published : Date := ⟨2019, 8, 8⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 9 August 2019.
    -/
theorem entered : entryOn published = ⟨2019, 8, 9⟩ := by decide

/-- Art. 2: the date of application, 31 July 2019 (the signature).
    -/
def appliesFrom : Date := ⟨2019, 7, 31⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: nine days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 9 := by decide

end EuLaw.Fisheries.GambiaAllocation2019
