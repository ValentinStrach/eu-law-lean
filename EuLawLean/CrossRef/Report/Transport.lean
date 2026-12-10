import EuLawLean.CrossRef.Report
import EuLawLean.CrossRef.Data.Transport

/-!
# Cross-reference report for EU passenger rights

Print it with `tools/crossref/report.sh transport`.
-/

namespace EuLaw.CrossRef.Report.Transport

open EuLaw.CrossRef Report Data.Transport

#guard wellFormed domain

#eval IO.println (report domain)

end EuLaw.CrossRef.Report.Transport
