import EuLawLean.CrossRef.Report
import EuLawLean.CrossRef.Data.Consumer

/-!
# Cross-reference report for EU consumer law

Print it with `tools/crossref/report.sh consumer`.
-/

namespace EuLaw.CrossRef.Report.Consumer

open EuLaw.CrossRef Report Data.Consumer

#guard wellFormed domain

#eval IO.println (report domain)

end EuLaw.CrossRef.Report.Consumer
