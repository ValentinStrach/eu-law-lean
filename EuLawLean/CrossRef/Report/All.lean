import EuLawLean.CrossRef.Report
import EuLawLean.CrossRef.Data.All

/-!
# Cross-reference check of all EU legislation in force (preliminary)

The bulk check of the ~35 000 regulations, directives and decisions flagged in force by CELLAR
is computed by `tools/crossref/all.py`, in Python, with the semantics of
`EuLaw.CrossRef.statusOf`: the whole citation graph is too large to hand to the Lean kernel.
`Data/All.lean` keeps the operative candidates left after the automatic triage and a random
sample of the other dangling references. This file checks at build time that

* the dataset is well formed (`wellFormed`);
* every citation of the dataset is a dangling reference, and the status computed by the Lean
  checker is, citation by citation, the status computed by the Python implementation
  (`expected`);
* no operative candidate is covered by a correspondence clause.

The soundness theorems of `EuLawLean.CrossRef.Basic` (`Domain.findings_sound`, `covered_sound`)
apply to this dataset as to every other; `candidates_sound` below is the instance. See
`reports/2026-12-all-eu-law-dangling-references-preliminary.md`.
-/

namespace EuLaw.CrossRef.Report.All

open EuLaw.CrossRef Report Data.All

#guard wellFormed domain

-- Every citation of the dataset is dangling: none is dropped by the checker.
#guard domain.findings.length == citations.length

-- The Lean checker and `tools/crossref/all.py` agree on every citation of the dataset.
#guard domain.findings.map (·.status) == expected

-- The operative candidates are not covered.
#guard (domain.findings.take candidateCount).all (!·.isCovered)

/-- Every finding of the dataset, in particular every operative candidate, is a citation of the
dataset that is not a repeal, from an act flagged in force to an act flagged not in force. -/
theorem candidates_sound {f : Finding} (h : f ∈ domain.findings) :
    f.citation ∈ domain.citations ∧ f.citation.kind.isRepeal = false ∧
    (∃ s ∈ domain.acts, s.celex = f.citation.source ∧ s.inForce = true) ∧
    (∃ t ∈ domain.acts, t.celex = f.citation.target ∧ t.inForce = false) :=
  Domain.findings_sound h

/-- The operative candidates, as reported by the Lean checker. -/
def candidateReport : String :=
  "\n".intercalate ((domain.findings.take candidateCount).map (line domain))

#eval IO.println candidateReport

end EuLaw.CrossRef.Report.All
