import EuLawLean.CrossRef.Data

/-!
# Cross-reference report for EU digital law

Runs the checker of `EuLawLean.CrossRef.Basic` on the generated dataset and prints the
dangling references, split into those redirected by a correspondence clause and the rest.
Print it with `lake env lean EuLawLean/CrossRef/Report.lean` or `tools/crossref/report.sh`.
-/

namespace EuLaw.CrossRef.Report

open EuLaw.CrossRef Data

/-! ## Dataset consistency checks -/

#guard consistent acts citations clauses
#guard seeds.all (fun c => (findAct acts c).isSome)
-- the two repeals named in the pilot scope are in the data
#guard (findAct acts ⟨"31995L0046"⟩).bind (·.repealedBy) == some ⟨"32016R0679"⟩
#guard (findAct acts ⟨"32016L1148"⟩).bind (·.repealedBy) == some ⟨"32022L2555"⟩
-- GDPR Art. 94(2) and NIS2 Art. 44 were found in the text
#guard clauses.any (fun cl => cl.act == ⟨"32016R0679"⟩ && cl.article == "Art. 94(2)")
#guard clauses.any (fun cl => cl.act == ⟨"32022L2555"⟩ && cl.article == "Art. 44")

/-! ## Report -/

def allFindings : List Finding := findings acts clauses citations

def name (c : Celex) : String :=
  match findAct acts c with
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

def line (f : Finding) : String :=
  let c := f.citation
  let tail := match f.status with
    | .spentAmendment => "spent amending provision"
    | .supersededBySource => "its repeal chain ends at the citing act itself"
    | .covered steps =>
      "covered by " ++ ", then ".intercalate (steps.map fun (cl : CorrespondenceClause) => s!"{cl.article} of {cl.act}")
    | .replacedWithoutClause r => s!"now {name r}, no correspondence clause on the repeal chain"
    | .noSuccessor => "no successor recorded"
  s!"  {name c.source} {kindStr c.kind} {name c.target}\n      -> {tail}"

def report : String := Id.run do
  let covered := allFindings.filter (·.isCovered)
  let rest := allFindings.filter (!·.isCovered)
  let mut out := s!"EU digital law cross-reference check\n"
  out := out ++ s!"{acts.length} acts, {citations.length} citation edges, " ++
    s!"{clauses.length} correspondence clauses\n"
  out := out ++ s!"{allFindings.length} references from in-force acts to acts no longer in force\n\n"
  out := out ++ s!"Not covered by a correspondence clause ({rest.length}):\n"
  for f in rest do out := out ++ line f ++ "\n"
  out := out ++ s!"\nCovered by correspondence clauses, or spent amendments ({covered.length}):\n"
  for f in covered do out := out ++ line f ++ "\n"
  return out

#eval IO.println report

end EuLaw.CrossRef.Report
