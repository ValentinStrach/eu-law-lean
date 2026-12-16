import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Guinea-Bissau Protocol: Regulation (EU) 2024/2591

Source: Council Regulation (EU) 2024/2591 of 10 September 2024 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership Agreement
between the European Community and the Republic of Guinea-Bissau (2024-2029), OJ L,
2024/2591, 3.10.2024, CELEX 32024R2591, ELI
<https://eur-lex.europa.eu/eli/reg/2024/2591/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32024R2591).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States for the
  whole period of application.
* Art. 2: demersal species: (a) shrimp freezer trawlers, Spain 2 500 GRT, Greece 140 GRT,
  Portugal 1 060 GRT; (b) fin-fish and cephalopod freezer trawlers, Spain 2 900 GRT,
  Greece 225 GRT, Italy 375 GRT.
* Art. 3: highly migratory species (Art. 4(1)(b) of the Protocol): (a) tuna freezer seiners
  and surface longliners, Spain 14 vessels, France 12, Portugal 2; (b) pole-and-line tuna
  vessels, Spain 10, France 3.
* Art. 4: entry into force on the day following publication (OJ of 3 October 2024, so
  4 October 2024) and application from 18 September 2024, the signature of the Protocol,
  which applies provisionally from then.

Assumptions:
* The GRT and the vessel numbers are integers, the Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 2 and 3: the allocation -/

/-- One allocation of a category, with its unit (`grt` or `vessels`). -/
structure Allocation where
  memberState : String
  amount : Nat
  deriving Repr

/-- Art. 2(a): shrimp freezer trawlers, in GRT. -/
def shrimpTrawlers : List Allocation := [⟨"Spain", 2500⟩, ⟨"Greece", 140⟩, ⟨"Portugal", 1060⟩]

/-- Art. 2(b): fin-fish and cephalopod freezer trawlers, in GRT. -/
def finfishTrawlers : List Allocation := [⟨"Spain", 2900⟩, ⟨"Greece", 225⟩, ⟨"Italy", 375⟩]

/-- Art. 3(a): tuna freezer seiners and surface longliners, in vessels. -/
def tunaVessels : List Allocation := [⟨"Spain", 14⟩, ⟨"France", 12⟩, ⟨"Portugal", 2⟩]

/-- Art. 3(b): pole-and-line tuna vessels, in vessels. -/
def poleAndLine : List Allocation := [⟨"Spain", 10⟩, ⟨"France", 3⟩]

/-- The total of an allocation list. -/
def total (l : List Allocation) : Nat := (l.map (·.amount)).foldl (· + ·) 0

/-- Art. 2(a): 3 700 GRT of shrimp trawlers. -/
theorem shrimp_total : total shrimpTrawlers = 3700 := rfl

/-- Art. 2(b): 3 500 GRT of fin-fish and cephalopod trawlers. -/
theorem finfish_total : total finfishTrawlers = 3500 := rfl

/-- Art. 3(a): 28 tuna seiners and longliners. -/
theorem tuna_total : total tunaVessels = 28 := rfl

/-- Art. 3(b): 13 pole-and-line vessels. -/
theorem pole_total : total poleAndLine = 13 := rfl

/-- Art. 2: Greece is allocated in both demersal categories. -/
theorem greece_in_both_demersal :
    (shrimpTrawlers.map (·.memberState)).contains "Greece" ∧
      (finfishTrawlers.map (·.memberState)).contains "Greece" := by decide

/-- Art. 3: France is allocated in both migratory categories. -/
theorem france_in_both_migratory :
    (tunaVessels.map (·.memberState)).contains "France" ∧
      (poleAndLine.map (·.memberState)).contains "France" := by decide

/-- Art. 2 and 3: Spain is allocated in all four categories. -/
theorem spain_in_all_four :
    (shrimpTrawlers.map (·.memberState)).contains "Spain" ∧
      (finfishTrawlers.map (·.memberState)).contains "Spain" ∧
      (tunaVessels.map (·.memberState)).contains "Spain" ∧
      (poleAndLine.map (·.memberState)).contains "Spain" := by decide

/-- Art. 2: Italy only in the fin-fish category. -/
theorem italy_not_shrimp :
    (shrimpTrawlers.map (·.memberState)).contains "Italy" = false := by decide

/-! ## Art. 4: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2024/2591, 3.10.2024). -/
def published : Date := ⟨2024, 10, 3⟩

/-- Art. 4: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 4: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 4: entry into force on 4 October 2024. -/
theorem inForce_day : inForce.toDays = (⟨2024, 10, 4⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 4: the date of application, 18 September 2024. -/
def appliesFrom : Date := ⟨2024, 9, 18⟩

/-- Art. 4: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 4: application also precedes publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.GuineaBissauAllocation
