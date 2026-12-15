import EuLawLean.Fisheries.PreservedSardines

/-! Tests for Regulation (EEC) No 2136/89 on preserved sardines. -/

namespace EuLaw.Fisheries.PreservedSardines

open EuLaw.Time

-- Art. 1a: the species lists.
#guard sardineTypeSpecies.length == 21
#guard sardineTypeGenera.length == 11
#guard sardineTypeGenera[1]? == some ("Sardinella", 5)
#guard "Strangomera bentincki" ∈ sardineTypeSpecies

-- Art. 2: pilchardus only, three CN codes.
#guard fromPilchardusOnly ["Sardina pilchardus"]
#guard !(fromPilchardusOnly ["Sardinella aurita"])
#guard !(fromPilchardusOnly [])
#guard sardineCnCodes.length == 3

-- Art. 3: the retained organs.
#guard retainedOrgans.length == 3

-- Art. 4: the presentations and the trunks minimum.
#guard presentations.length == 5
#guard trunkAdmissible 3
#guard !(trunkAdmissible 2)

-- Art. 5: six covering media and the olive-oil mixing ban.
#guard coveringMedia.length == 6
#guard mixtureAllowed .oliveOil .oliveOil
#guard !(mixtureAllowed .oliveOil .otherVegetableOils)
#guard mixtureAllowed .marinade .naturalJuiceSalineWater

-- Art. 6: the 8 % exudate limit.
#guard exudateOk 800
#guard !(exudateOk 801)

-- Art. 7: the drained weight ratios.
#guard mediumRatio .oliveOil == 7000
#guard mediumRatio .tomatoSauce == 6500
#guard mediumRatio .otherMedium == 5000
#guard ratioOk .oliveOil 7000
#guard !(ratioOk .oliveOil 6999)
#guard ratioOk .tomatoSauce 6500
#guard !(ratioOk .tomatoSauce 6499)
#guard otherPresentationRatioBp == 3500
#guard homogenizedMinRatioBp == 2500

-- Art. 7a: one species per trade description.
#guard singleSpeciesDescription 1
#guard !(singleSpeciesDescription 2)
#guard !(singleSpeciesDescription 0)

-- Art. 9: entry into force and application.
#guard entryIntoForce == ⟨1989, 7, 25⟩
#guard applicationDate == ⟨1990, 1, 1⟩
#guard appliesOn ⟨1990, 1, 1⟩
#guard !(appliesOn ⟨1989, 12, 31⟩)

end EuLaw.Fisheries.PreservedSardines
