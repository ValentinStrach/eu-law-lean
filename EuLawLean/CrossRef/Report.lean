import EuLawLean.CrossRef.Basic

/-!
# Cross-reference report

Formats the findings of the checker of `EuLawLean.CrossRef.Basic` for one domain: the
dangling references, split into those redirected by a correspondence clause and the rest.
The domain reports are in `EuLawLean/CrossRef/Report/`; print one with
`tools/crossref/report.sh <domain>`.
-/

namespace EuLaw.CrossRef.Report

open EuLaw.CrossRef

def name (d : Domain) (c : Celex) : String :=
  match findAct d.acts c with
  | some a =>
    let t := a.title
    -- "Regulation (EU) 2016/679 of the European Parliament ..." -> "Regulation (EU) 2016/679"
    let short := (t.splitOn " of the ").head!
    s!"{c} ({if short.length ≤ 70 then short else (short.take 67).toString ++ "..."})"
  | none => toString c

def kindStr : CitationKind → String
  | .cites => "cites"
  | .amends => "amends"
  | .repeals => "repeals"
  | .implicitlyRepeals => "implicitly repeals"

def line (d : Domain) (f : Finding) : String :=
  let c := f.citation
  let tail := match f.status with
    | .spentAmendment => "spent amending provision"
    | .supersededBySource => "its repeal chain ends at the citing act itself"
    | .covered steps =>
      "covered by " ++ ", then ".intercalate (steps.map fun (cl : CorrespondenceClause) => s!"{cl.article} of {cl.act}")
    | .replacedWithoutClause r => s!"now {name d r}, no correspondence clause on the repeal chain"
    | .noSuccessor => "no successor recorded"
    | .invalidated k =>
      s!"annulled or declared invalid by the Court of Justice in {k}" ++
        match f.replacement with
        | some r => s!"; replaced by {name d r}"
        | none => "; no replacing act"
  s!"  {name d c.source} {kindStr c.kind} {name d c.target}\n      -> {tail}"

def report (d : Domain) : String := Id.run do
  let all := d.findings
  let covered := all.filter (·.isCovered)
  let rest := all.filter (!·.isCovered)
  let mut out := s!"{d.name} cross-reference check\n"
  out := out ++ s!"{d.seeds.length} source acts, {d.acts.length} acts, " ++
    s!"{d.citations.length} citation edges, {d.clauses.length} correspondence clauses\n"
  out := out ++ s!"{all.length} references from in-force acts to acts no longer in force\n\n"
  out := out ++ s!"Not covered by a correspondence clause ({rest.length}):\n"
  for f in rest do out := out ++ line d f ++ "\n"
  out := out ++ s!"\nCovered by correspondence clauses, or spent amendments ({covered.length}):\n"
  for f in covered do out := out ++ line d f ++ "\n"
  return out

/-- The basic checks every domain must pass: the dataset is consistent and contains its
source acts. -/
def wellFormed (d : Domain) : Bool :=
  consistent d.acts d.citations d.clauses && d.seeds.all (fun c => (findAct d.acts c).isSome)

end EuLaw.CrossRef.Report
