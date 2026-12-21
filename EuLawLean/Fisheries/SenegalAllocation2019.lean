import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Senegal Protocol: Regulation (EU) 2019/1926

Source: Council Regulation (EU) 2019/1926 of 14 November 2019 on the allocation of
fishing opportunities under the Protocol on the implementation of the Agreement on a
Sustainable Fisheries Partnership between the European Union and the Republic of Senegal,
OJ L 299, 20.11.2019, p. 43, CELEX 32019R1926, ELI
<https://eur-lex.europa.eu/eli/reg/2019/1926/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32019R1926).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  freezer tuna seiners, Spain 16, France 12, total 28; pole-and-line vessels, Spain 8,
  France 2, total 10; longliners, Spain 3, Portugal 2, total 5; trawlers, Spain 2.
  Per Member State: Spain 29, France 14, Portugal 2, 45 vessels in all, with Spain's
  share the majority.
* Art. 2: entry into force on 21 November 2019, the day after the 20 November 2019
  publication, with application from the provisional application of the Protocol (kept as
  a parameter), proved to make the application retroactive when it precedes publication
  (the Protocol was signed on 18 November 2019, recital 3).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in several categories.
* Dates are calendar days.

Not modelled: the Agreement and the Protocol themselves, the authorisation procedure,
the provisional application date of the Protocol.
-/

namespace EuLaw.Fisheries.SenegalAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The four vessel categories of Art. 1. -/
inductive Category where
  | freezerSeiners
  | poleAndLine
  | longliners
  | trawlers
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the seven allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .freezerSeiners, 16⟩, ⟨"France", .freezerSeiners, 12⟩,
    ⟨"Spain", .poleAndLine, 8⟩, ⟨"France", .poleAndLine, 2⟩,
    ⟨"Spain", .longliners, 3⟩, ⟨"Portugal", .longliners, 2⟩,
    ⟨"Spain", .trawlers, 2⟩]

/-- Art. 1: seven lines.
    -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the freezer tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .freezerSeiners = 28 := by decide

/-- Art. 1(b): the pole-and-line lines total 10 (8 + 2).
    -/
theorem poleAndLine_total : totalFor .poleAndLine = 10 := by decide

/-- Art. 1(c): the longliner lines total 5 (3 + 2).
    -/
theorem longliners_total : totalFor .longliners = 5 := by decide

/-- Art. 1(d): the trawler line is 2.
    -/
theorem trawlers_total : totalFor .trawlers = 2 := by decide

/-- Art. 1: 45 vessels in total.
    -/
theorem grand_total :
    totalFor .freezerSeiners + totalFor .poleAndLine + totalFor .longliners +
      totalFor .trawlers = 45 := by decide

/-- Art. 1(d): the trawlers are allocated to Spain only.
    -/
theorem trawlers_spain_only :
    ((allocations.filter (fun a => a.category == .trawlers)).map (·.memberState))
      = ["Spain"] := rfl

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 29 vessels (16 + 8 + 3 + 2).
    -/
theorem spain_total : stateTotal "Spain" = 29 := by decide

/-- Art. 1: France gets 14 vessels (12 + 2).
    -/
theorem france_total : stateTotal "France" = 14 := by decide

/-- Art. 1: Portugal gets 2 vessels.
    -/
theorem portugal_total : stateTotal "Portugal" = 2 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 45 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 45 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 299, 20.11.2019, p. 43).
    -/
def published : Date := ⟨2019, 11, 20⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 21 November 2019.
    -/
theorem entered : entryOn published = ⟨2019, 11, 21⟩ := by decide

/-- Art. 2: application from the provisional application of the Protocol, kept as a
    parameter. -/
def appliesFrom (provisional : Date) : Date := provisional

/-- Art. 2: the application date is the provisional application date itself.
    -/
theorem appliesFrom_eq (provisional : Date) : appliesFrom provisional = provisional := rfl

/-- Art. 2: a provisional application before publication makes the application
    retroactive. -/
theorem retroactive (provisional : Date) (h : provisional.toDays < published.toDays) :
    appliesFrom provisional < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.SenegalAllocation2019
