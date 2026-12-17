import EuLawLean.Statistics.Geonom2000

/-!
# Regulation (EC) No 2032/2000: tests

Worked cases for `Geonom2000.lean`.
-/

namespace EuLaw.Statistics.Geonom2000Tests

open EuLaw.Time EuLaw.Statistics.Geonom2000

#guard entryDate == versionDate
#guard publication.addMonths 3 < entryDate
#guard permittedDuringTransition .numeric3
#guard !permittedDuringTransition .alpha2

end EuLaw.Statistics.Geonom2000Tests
