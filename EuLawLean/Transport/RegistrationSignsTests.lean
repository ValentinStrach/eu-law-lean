import EuLawLean.Transport.RegistrationSigns

/-!
# Council Regulation (EC) No 2411/98 on vehicle registration signs, concrete cases

The journeys and host requirements are hypothetical. The two country marks in the Annex
illustrations are NL and E. Dimensions below are in tenths of a millimetre.
-/

namespace EuLaw.Transport.RegistrationSignsTests

open EuLaw.Transport.RegistrationSigns

/-- Art. 1 and Art. 3. A Dutch vehicle driven in another Member State. -/
private def trip : Journey :=
  ⟨⟨2026, 12, 12⟩, .otherMotor, some .netherlands, some .france, true⟩

/-- Art. 3, Annex, Colours, points 1-3. -/
private def colours : Colours := ⟨true, true, true, true, .white, true⟩

/-- Art. 3, Annex, points 1-3. All lower bounds attained. -/
private def minimumSizes : Dimensions := ⟨980, 400, some 150, List.replicate 12 40, 200, 40⟩

/-- Art. 3, Annex, model 1. -/
private def dutch : Plate :=
  { letters := "NL", extremeLeft := true, twoLines := false,
    colours := colours, sizes := minimumSizes }

/-! ## Art. 1, Art. 2(2), Art. 3 and Art. 4 -/

#guard inScope trip
#guard mustRecognise trip dutch
#guard mustRecognise { trip with vehicle := .trailer } dutch
#guard !inScope { trip with vehicle := .outsideDefinition }
#guard !inScope { trip with registeredIn := none }
#guard !inScope { trip with drivenIn := none }
#guard !mustRecognise { trip with registeredIn := none } dutch
#guard !mustRecognise { trip with drivenIn := none } dutch
#guard !mustRecognise { trip with hostRequiresSign := false } dutch
#guard inScope { trip with drivenIn := some .netherlands }
#guard !mustRecognise { trip with drivenIn := some .netherlands } dutch
#guard !mustRecognise { trip with date := publication } dutch
#guard mustRecognise { trip with date := ⟨1998, 11, 11⟩ } dutch

/-! ## Art. 2(1). A valid alphabet and length alone do not identify a State. -/

#guard !validLetters ""
#guard validLetters "A"
#guard validLetters "ZZZ"
#guard !validLetters "ABCD"
#guard !validLetters "Nl"
#guard !validLetters "N1"
#guard !validLetters "N L"
#guard !validLetters "É"
#guard !validLetters "Α" -- Greek capital alpha
#guard !validLetters "А" -- Cyrillic capital A
#guard validLetters "XYZ"
#guard !identifies .netherlands "XYZ"
#guard !mustRecognise trip { dutch with letters := "D" }
#guard mustRecognise { trip with registeredIn := some .ireland } { dutch with letters := "IRL" }
#guard mustRecognise { trip with registeredIn := some .spain }
  { dutch with letters := "E", twoLines := true } -- Annex, model 2

/-! ## Art. 3. Location and equivalence to every other recognised sign. -/

#guard !mustRecognise trip { dutch with extremeLeft := false }
#guard honoursDuty trip dutch true ["oval", "other"] (fun _ => true)
#guard !honoursDuty trip dutch true ["oval", "other"] (· == "oval")
#guard !honoursDuty trip dutch false ([] : List String) (fun _ => true)
#guard honoursDuty { trip with hostRequiresSign := false } dutch false ["oval"] (fun _ => false)

/-! ## Art. 3, Annex, Colours, points 1-3 -/

#guard mustRecognise trip { dutch with colours := { colours with letters := .yellow } }
#guard !coloursOK { colours with letters := .other }
#guard !coloursOK { colours with lettersReflect := false }
#guard !coloursOK { colours with allStarsYellow := false }
#guard !coloursOK { colours with allStarsReflect := false }
#guard !coloursOK { colours with munsellBlue := false }
#guard !coloursOK { colours with backgroundReflects := false }

/-- Art. 3, Annex, ordinary one-line layout. Vary only the measurements. -/
private def ordinary (sizes : Dimensions) : Bool := mustRecognise trip { dutch with sizes }

/-! ## Art. 3, Annex, Composition and dimensions, points 1-3 -/

#guard ordinary { minimumSizes with
  height := 1100, width := 500, letterHeight := 230, spans := List.replicate 12 50, stroke := 50 }
#guard !ordinary { minimumSizes with height := 979 }
#guard !ordinary { minimumSizes with width := 399 }
#guard !ordinary { minimumSizes with width := 501 }
#guard !ordinary { minimumSizes with radius := none }
#guard !ordinary { minimumSizes with radius := some 149 }
#guard !ordinary { minimumSizes with radius := some 151 }
#guard !ordinary { minimumSizes with spans := List.replicate 11 40 }
#guard !ordinary { minimumSizes with spans := List.replicate 13 40 }
#guard !ordinary { minimumSizes with spans := 39 :: List.replicate 11 40 }
#guard !ordinary { minimumSizes with spans := List.replicate 11 40 ++ [51] }
#guard !ordinary { minimumSizes with letterHeight := 199 }
#guard !ordinary { minimumSizes with stroke := 39 }
#guard !ordinary { minimumSizes with stroke := 51 }

/-! ## Art. 3, Annex, last paragraph. A reduced field with and without smaller symbols. -/

/-- Art. 3, Annex. Four fifths of a 98 by 50 mm field, retaining full-size symbols. -/
private def smallerField : Dimensions := { minimumSizes with height := 784 }

/-- Art. 3, Annex. The same field, with all internal dimensions scaled by four fifths. -/
private def smaller : Dimensions := ⟨784, 400, some 120, List.replicate 12 32, 160, 40⟩

/-- Art. 3, Annex. A two-line registration with a declared design scale. -/
private def twoLines : Plate :=
  { dutch with twoLines := true, sizes := smaller, reduction := some (4, 5) }

#guard mustRecognise trip twoLines
#guard mustRecognise trip { twoLines with sizes := smallerField }
#guard mustRecognise { trip with vehicle := .trailer } twoLines
#guard !mustRecognise trip { twoLines with twoLines := false }
#guard !mustRecognise { trip with vehicle := .trailer } { twoLines with twoLines := false }
#guard mustRecognise { trip with vehicle := .twoWheelMotor } { twoLines with twoLines := false }
#guard mustRecognise { trip with vehicle := .threeWheelMotor } { twoLines with twoLines := false }
#guard !mustRecognise trip { twoLines with reduction := none }
#guard !mustRecognise trip { twoLines with reduction := some (1, 2) }
#guard !mustRecognise trip { twoLines with colours := { colours with allStarsReflect := false } }
#guard !mustRecognise trip { twoLines with sizes := { smaller with spans := List.replicate 10 32 } }
#guard !reducedDesign smaller 0 0
#guard !reducedDesign smaller 0 1
#guard !reducedDesign minimumSizes 1 1
#guard !reducedDesign ⟨1960, 800, some 300, List.replicate 12 80, 400, 80⟩ 2 1
#guard !reducedDesign { smaller with height := 783 } 4 5
#guard !reducedDesign { smaller with width := 401 } 4 5
#guard !reducedDesign { smaller with stroke := 41 } 4 5
#guard !reducedDesign { smaller with letterHeight := 159 } 4 5
#guard !reducedDesign { smaller with radius := some 150 } 4 5

-- At two thirds, 2.6 mm is below 4 * 2/3 mm and 3.4 mm is above 5 * 2/3 mm.
#guard reducedDesign ⟨654, 333, some 100, List.replicate 12 27, 134, 33⟩ 2 3
#guard !reducedDesign ⟨654, 333, some 100, List.replicate 12 26, 134, 33⟩ 2 3
#guard !reducedDesign ⟨654, 333, some 100, List.replicate 12 27, 134, 34⟩ 2 3

end EuLaw.Transport.RegistrationSignsTests
