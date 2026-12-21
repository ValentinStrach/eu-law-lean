import EuLawLean.Fisheries.MoroccoAllocation2019

/-!
# Regulation (EU) 2019/440: tests

Worked cases for `MoroccoAllocation2019.lean`.
-/

namespace EuLaw.Fisheries.MoroccoAllocation2019Tests

open EuLaw.Time EuLaw.Fisheries.MoroccoAllocation2019

#guard licenceRows.length == 11
#guard stateLicences "Spain" == 92
#guard stateLicences "Portugal" == 14
#guard stateLicences "Spain" + stateLicences "Portugal" + stateLicences "France" + stateLicences "Italy" == 110
#guard annualQuotaTonnes 2019 == 85000
#guard annualQuotaTonnes 2020 == 90000
#guard annualQuotaTonnes 2022 == 100000
#guard shareRows.length == 29
#guard sharesFor 2019 == 850000
#guard sharesFor 2020 == 900000
#guard sharesFor 2021 == 1000000
#guard ((shareRows.filter (fun r => r.year == 2021)).map (·.tenths) |>.foldl max 0) == 325498
#guard largeVessels + mediumVessels + smallVessels == 18
#guard entryOn published == ⟨2019, 3, 21⟩
#guard appliesFrom ⟨2019, 1, 1⟩ == ⟨2019, 1, 1⟩

end EuLaw.Fisheries.MoroccoAllocation2019Tests
