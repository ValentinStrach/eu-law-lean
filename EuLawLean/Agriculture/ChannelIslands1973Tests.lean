import EuLawLean.Agriculture.ChannelIslands1973

/-!
# Regulation (EEC) No 706/73: tests

Worked cases for `ChannelIslands1973.lean`.
-/

namespace EuLaw.Agriculture.ChannelIslands1973Tests

open EuLaw.Time EuLaw.Agriculture.ChannelIslands1973

#guard appliesToIslands .agriculturalTrade
#guard !appliesToIslands .refundsOnExport
#guard !appliesToIslands .compensatoryAmounts
#guard treatedAsSingleMemberState
#guard refundGranted true false
#guard !refundGranted true true
#guard !refundGranted false false
#guard !refundGranted false true
#guard aidWithinCeiling 100 100
#guard !aidWithinCeiling 101 100
#guard aidWithinCeiling 0 100
#guard ceilingSource .thirdCountry != ceilingSource .memberState
#guard aidProvisionsApplying.length == 2
#guard aidProvisionsExtendable.length == 3
#guard ruleAreasFrom1973.length == 7
#guard "veterinary legislation" ∈ ruleAreasFrom1973
#guard cerealsCommitteeArticle == 26
#guard publication == (⟨1973, 3, 15⟩ : Date)
#guard entryOn publication == publication
#guard (entryOn publication).toDays < appliesFrom.toDays

end EuLaw.Agriculture.ChannelIslands1973Tests
