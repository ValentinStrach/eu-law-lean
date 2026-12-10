import EuLawLean.CrossRef.Report
import EuLawLean.CrossRef.Data.Digital

/-!
# Cross-reference report for EU digital law

Print it with `tools/crossref/report.sh digital`.
-/

namespace EuLaw.CrossRef.Report.Digital

open EuLaw.CrossRef Report Data.Digital

#guard wellFormed domain
-- the two repeals named in the pilot scope are in the data
#guard (findAct acts ⟨"31995L0046"⟩).bind (·.repealedBy) == some ⟨"32016R0679"⟩
#guard (findAct acts ⟨"32016L1148"⟩).bind (·.repealedBy) == some ⟨"32022L2555"⟩
-- GDPR Art. 94(2) and NIS2 Art. 44 were found in the text
#guard clauses.any (fun cl => cl.act == ⟨"32016R0679"⟩ && cl.article == "Art. 94(2)")
#guard clauses.any (fun cl => cl.act == ⟨"32022L2555"⟩ && cl.article == "Art. 44")
-- the overrides of tools/crossref/overrides.json were applied
#guard (findAct acts ⟨"32003H0361"⟩).any (·.inForce)
#guard (findAct acts ⟨"31998L0043"⟩).bind (·.invalidatedBy) == some "C-376/98"
#guard (findAct acts ⟨"32019R1157"⟩).bind (·.repealedBy) == some ⟨"32025R1208"⟩

#eval IO.println (report domain)

end EuLaw.CrossRef.Report.Digital
