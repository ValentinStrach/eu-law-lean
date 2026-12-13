import EuLawLean.CriminalProcedure.AssetRecovery

/-! Tests for Directive (EU) 2024/1260 on asset recovery and confiscation. -/

namespace EuLaw.CriminalProcedure.AssetRecovery

open EuLaw.Time

-- Arts. 1 and 2: measures and tracing threshold.
#guard measures.length == 4
#guard tracingApplies 12 == true
#guard tracingApplies 11 == false
#guard tracingApplies 60 == true

-- Art. 12: confiscation after a final conviction.
#guard confiscationPossible true false true == true
#guard confiscationPossible false true true == true
#guard confiscationPossible true false false == false
#guard confiscationPossible false false true == false

-- Art. 14: extended confiscation.
#guard extendedConfiscation ⟨true, true, 48⟩ == true
#guard extendedConfiscation ⟨true, true, 47⟩ == false
#guard extendedConfiscation ⟨false, true, 60⟩ == false
#guard extendedConfiscation ⟨true, false, 60⟩ == false
#guard disproportionate 100 10 == true
#guard disproportionate 10 100 == false

-- Art. 15: non-conviction-based confiscation.
#guard nonConvictionGrounds.length == 4
#guard nonConvictionConfiscation (some .death) true true == true
#guard nonConvictionConfiscation none true true == false
#guard nonConvictionConfiscation (some .illness) false true == false

-- Art. 16: unexplained wealth.
#guard unexplainedWealthConfiscation ⟨true, true, true, true, true⟩ == true
#guard unexplainedWealthConfiscation ⟨false, true, true, true, true⟩ == false
#guard unexplainedWealthConfiscation ⟨true, false, true, true, true⟩ == false
#guard wealthFactors.length == 3
#guard thirdPartyProtected true == true
#guard thirdPartyProtected false == false

-- Arts. 33 and 37: dates.
#guard transpositionDate == (⟨2026, 11, 23⟩ : Date)
#guard reportDate == (⟨2028, 11, 24⟩ : Date)
#guard published == (⟨2024, 5, 2⟩ : Date)
#guard entryIntoForce == (⟨2024, 5, 22⟩ : Date)

end EuLaw.CriminalProcedure.AssetRecovery
