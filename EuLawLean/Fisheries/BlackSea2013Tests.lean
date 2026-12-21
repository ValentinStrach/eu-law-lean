import EuLawLean.Fisheries.BlackSea2013

/-!
# Regulation (EU) No 1261/2012: tests

Worked cases for `BlackSea2013.lean`.
-/

namespace EuLaw.Fisheries.BlackSea2013Tests

open EuLaw.Time EuLaw.Fisheries.BlackSea2013

#guard quotaRows.length == 4
#guard quotaFor .turbot == unionTenths .turbot
#guard quotaFor .sprat == unionTenths .sprat
#guard turbotOf "Bulgaria" == turbotOf "Romania"
#guard spratOf "Romania" < spratOf "Bulgaria"
#guard 86 * tenthsOfTonne + 4 == unionTenths .turbot
#guard closureEnd.toDays - closureStart.toDays == 61
#guard allocationExemptions.length == 5
#guard mayLand true false false false == true
#guard mayLand true true false false == false
#guard mayLand false false true false == true
#guard mayLand false false true true == false
#guard stockCodes.length == 2
#guard entryOn published == ⟨2012, 12, 23⟩
#guard appliesFrom.toDays - (entryOn published).toDays == 9

end EuLaw.Fisheries.BlackSea2013Tests
