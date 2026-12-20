import EuLawLean.Economy.EcuReplacement

/-! Concrete cases for Regulation 3308/80. -/

open EuLaw.Economy.EcuReplacement
open EuLaw.Time

-- Art. 1: the renaming.
#guard renamed true == true
#guard nameIn true == .ecu
#guard nameIn false == .europeanUnitOfAccount

-- Art. 2: the exception.
#guard keepsOldDefinition true true == true
#guard keepsOldDefinition false true == false
#guard effectiveName true true true == .europeanUnitOfAccount
#guard effectiveName true false true == .ecu

-- Art. 3: the dates.
#guard inForceOn == ⟨1981, 1, 1⟩
#guard adoptedOn.toDays < publishedOn.toDays
#guard publishedOn.toDays < inForceOn.toDays
