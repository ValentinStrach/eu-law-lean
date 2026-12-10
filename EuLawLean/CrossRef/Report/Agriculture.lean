import EuLawLean.CrossRef.Report
import EuLawLean.CrossRef.Data.Agriculture

/-!
# Cross-reference report for EU agriculture and fisheries law

Print it with `tools/crossref/report.sh agriculture`.
-/

namespace EuLaw.CrossRef.Report.Agriculture

open EuLaw.CrossRef Report Data.Agriculture

#guard wellFormed domain

#eval IO.println (report domain)

end EuLaw.CrossRef.Report.Agriculture
