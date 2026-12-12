import EuLawLean.Transport.TyreTread

/-! # Council Directive 89/459/EEC, Arts. 1 to 4. Category, depth and date boundaries. -/

namespace EuLaw.Transport.TyreTread.Tests

-- Art. 1. Only the two light trailer classes accompany the two motor vehicle classes.
#guard inScope (some .M1)
#guard inScope (some .N1)
#guard inScope (some .O1)
#guard inScope (some .O2)
#guard !inScope (some .M2)
#guard !inScope (some .M3)
#guard !inScope (some .N2)
#guard !inScope (some .N3)
#guard !inScope (some .O3)
#guard !inScope (some .O4)
#guard !inScope none

private def limit : Groove := ⟨true, true, 1600⟩
private def worn : Groove := ⟨true, true, 1599⟩
private def deep : Groove := ⟨true, true, 6200⟩
private def shoulder : Groove := ⟨true, false, 700⟩
private def narrow : Groove := ⟨false, true, 800⟩

-- Art. 1. One micrometre matters. The depth of a shoulder groove cannot change the result.
#guard evaluate [limit] == .meetsMinimum
#guard evaluate [worn] == .belowMinimum
#guard evaluate [deep, worn, limit] == .belowMinimum
#guard evaluate [deep, limit, shoulder, narrow] == .meetsMinimum
#guard evaluate [shoulder, narrow] == .noMainReading
#guard evaluate [] == .noMainReading
#guard evaluate [{ worn with depth := 0 }] == .belowMinimum

-- Art. 1. Even a very short service history must satisfy the rule at both times.
example : throughout (fun t : Bool => if t then [limit] else [deep]) := by
  intro t
  cases t <;> decide

example : ¬ throughout (fun t : Bool => if t then [worn] else [deep]) := by
  intro h
  have failure := h true
  exact (by decide : evaluate [worn] ≠ .meetsMinimum) failure

-- Art. 2. A declared historic vehicle still fitted with the shallow original kind
-- of tyre, used only on exceptional occasions and hardly ever on public roads.
private def historic : History := ⟨true, 1200, true, true, .hardlyEver⟩

#guard historic.eligible
#guard { historic with originalDepthWhenNew := 1599 }.eligible
#guard !{ historic with originalDepthWhenNew := 1600 }.eligible
#guard !{ historic with originalDepthWhenNew := 6300 }.eligible
#guard !{ historic with declaredHistoric := false }.eligible
#guard !{ historic with fittedWithSuchTyres := false }.eligible
#guard !{ historic with exceptionalConditions := false }.eligible
#guard { historic with publicRoadUse := .never }.eligible
#guard !{ historic with publicRoadUse := .moreOften }.eligible

private def shallow : List Groove := [⟨true, true, 1100⟩]

-- Arts. 1 and 2. Being eligible does not mean that a Member State has exercised an option.
#guard assess (some .M1) historic true .ordinary shallow == .ordinary .belowMinimum
#guard assess (some .M1) historic true .exclude shallow == .excluded
#guard assess (some .M1) historic true .specialProvisions shallow == .nationalRules
#guard assess (some .M1) historic false .exclude shallow == .unavailableDerogation
#guard assess (some .M1) historic false .specialProvisions shallow == .unavailableDerogation
#guard assess (some .O2) historic false .ordinary [limit] == .ordinary .meetsMinimum
#guard assess (some .O3) historic true .exclude shallow == .outsideScope
#guard assess (some .N1) { historic with publicRoadUse := .moreOften }
  true .specialProvisions shallow == .unavailableDerogation
#guard assess (some .N1) { historic with originalDepthWhenNew := 1600 }
  true .exclude shallow == .unavailableDerogation

-- Arts. 1 and 2. Only a permitted and exercised departure displaces the State's duty.
#guard mustEnsureMinimum .memberState (some .M1) historic true .ordinary
#guard mustEnsureMinimum .memberState (some .M1) historic false .exclude
#guard !mustEnsureMinimum .memberState (some .M1) historic true .exclude
#guard !mustEnsureMinimum .memberState (some .M1) historic true .specialProvisions
#guard !mustEnsureMinimum .memberState (some .N2) historic true .ordinary
#guard !mustEnsureMinimum .vehicleOwner (some .M1) historic true .ordinary

-- Art. 3. Last days before each cut-off. Publication may coincide with adoption.
private def transposition : Implementation :=
  ⟨true, ⟨1991, 5, 30⟩, ⟨1991, 5, 31⟩, ⟨1991, 12, 31⟩, true⟩

#guard implemented transposition
#guard implemented { transposition with adopted := ⟨1991, 5, 31⟩ }
#guard !implemented { transposition with published := ⟨1991, 6, 1⟩ }
#guard !implemented { transposition with adopted := ⟨1991, 6, 1⟩, published := ⟨1991, 6, 1⟩ }
#guard !implemented { transposition with compliantFrom := ⟨1992, 1, 1⟩ }
#guard !implemented { transposition with published := ⟨1991, 5, 29⟩ }
#guard !implemented { transposition with adopted := ⟨1991, 2, 29⟩ }
#guard !implemented { transposition with consultedBeforeAdoptionAndPublication := false }
#guard !implemented { transposition with textsSentToCommission := false }

-- Art. 4. Consultation and communication do not make the Commission an addressee.
#guard addressee .memberState
#guard !addressee .commission
#guard !addressee .vehicleOwner

end EuLaw.Transport.TyreTread.Tests
