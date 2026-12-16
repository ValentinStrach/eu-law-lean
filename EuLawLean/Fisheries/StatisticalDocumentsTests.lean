import EuLawLean.Fisheries.StatisticalDocuments

/-!
# Tests for Regulation (EC) No 1984/2003: statistical documents

Concrete cases: the species, the length thresholds, the validation routes and the document
acceptance.
-/

namespace EuLaw.Fisheries.StatisticalDocuments

-- Arts. 1 and 2: the species and flows.
#guard species.length == 3
#guard documentAnnex .bigeye == ["VI", "VII"]
#guard flows.length == 3

-- Art. 3: the length thresholds.
#guard largeScaleFishing 20 == true
#guard largeScaleFishing 19 == false
#guard largeScaleLongline 24 == true
#guard largeScaleLongline 23 == false
#guard largeScaleFishing 22 && !largeScaleLongline 22

-- Art. 4: the document acceptance.
#guard documentAccepted true true == true
#guard documentAccepted true false == false
#guard documentAccepted false false == true

end EuLaw.Fisheries.StatisticalDocuments
