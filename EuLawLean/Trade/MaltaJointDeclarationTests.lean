import EuLawLean.Trade.MaltaJointDeclaration

/-! Concrete cases for Regulation (EEC) No 3451/91. -/

open EuLaw.Trade.MaltaJointDeclaration
open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Recital 4: the review needs a non-neutral transposition and a restoration.
#guard reviewWarranted true true == false
#guard reviewWarranted false true == true
#guard reviewWarranted false false == false

-- Art. 1: the common position follows the Article 14 procedure, adopted by the Commission.
#guard decide (commonPosition true = some .commission)
#guard decide (commonPosition false = none)

-- Joint Declaration: the three-month window.
#guard decisionDeadline ⟨1991, 1, 1⟩ == ⟨1991, 4, 1⟩
#guard decisionDeadline ⟨1991, 11, 30⟩ == ⟨1992, 2, 29⟩

-- Art. 2: published 29 November 1991, in force 2 December 1991, directly applicable.
#guard EuLaw.Trade.MaltaJointDeclaration.inForce == ⟨1991, 12, 2⟩
#guard needsTransposition "France" == false
