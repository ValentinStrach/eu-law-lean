import EuLawLean.Food.ExtractionSolvents

/-!
# Tests: Directive 2009/32/EC on extraction solvents

Concrete cases for the definitions (Art. 1), authorisation and residue limits (Art. 2),
purity (Art. 3), the safeguard (Art. 5), the committee periods (Art. 6), labelling (Art. 7),
imports and exports (Art. 8), entry into force (Art. 10) and the Annex I data.
-/

namespace EuLaw.Food.ExtractionSolvents

open EuLaw.Time

/-! ## Arts. 1 to 3: definition, authorisation, purity -/

#guard isExtractionSolvent { usedInExtraction := true, removed := true, residueUnavoidable := true } == true
#guard isExtractionSolvent { usedInExtraction := true, removed := false, residueUnavoidable := false } == false
#guard authorised false true == false
#guard authorised true true == true
#guard withinMRL 1 1 == true
#guard withinMRL 2 1 == false
#guard withinPurity 1 1 == true
#guard withinPurity 2 0 == false

/-! ## Arts. 5 to 8: safeguard, committee, labelling, trade -/

#guard maySuspend false == false
#guard mayRetain false == true
#guard scrutinyPeriods.length == 3
#guard packageItems ++ tradeDocumentItems == labelItems
#guard saleAllowed false false == false
#guard appliesToProduct false == true
#guard appliesToProduct true == false

/-! ## Annex I: solvents and residue limits -/

#guard gmpSolvents.length == 7
#guard hexaneMRLs.length == 4
#guard combinedUseAllowed true true == false
#guard combinedUseAllowed true false == true
#guard withinMRL 50 nHexaneLimit == true
#guard withinMRL 51 nHexaneLimit == false

/-! ## Art. 10: entry into force -/

#guard inForce.toDays == (⟨2009, 6, 26⟩ : Date).toDays
#guard inForce.toDays == published.toDays + 20

end EuLaw.Food.ExtractionSolvents
