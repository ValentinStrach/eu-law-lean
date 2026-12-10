/-!
# Cross-reference checker: core definitions

A citation from an act that is in force to an act that is no longer in force is a
*dangling reference*. Many of them are legally harmless: the repealing act often contains a
*correspondence clause* (for instance Art. 94(2) of the GDPR: "References to the repealed
Directive shall be construed as references to this Regulation"), which redirects every
reference to the repealed act. This file defines the checker and proves it sound.
-/

namespace EuLaw.CrossRef

/-- A CELEX number, e.g. `32016R0679` for the GDPR. -/
structure Celex where
  code : String
  deriving DecidableEq, Repr, Hashable

instance : ToString Celex := ⟨Celex.code⟩

/-- An act of EU law, as described by its metadata. -/
structure Act where
  celex : Celex
  title : String
  inForce : Bool
  /-- The act that repealed this one, when known. For an act annulled or declared invalid by
  the Court of Justice, the act adopted to replace it. -/
  repealedBy : Option Celex
  /-- The Court of Justice case that annulled the act or declared it invalid, when known
  (e.g. `"C-376/98"`). -/
  invalidatedBy : Option String := none
  deriving DecidableEq, Repr

/-- How the source act refers to the target act. -/
inductive CitationKind where
  | cites
  | amends
  | repeals
  | implicitlyRepeals
  deriving DecidableEq, Repr

/-- A directed reference from `source` to `target`. -/
structure Citation where
  source : Celex
  target : Celex
  kind : CitationKind
  deriving DecidableEq, Repr

/-- A clause of `act` providing that references to the acts in `covers` are to be read as
references to `act` (e.g. GDPR Art. 94(2), NIS2 Art. 44). -/
structure CorrespondenceClause where
  act : Celex
  article : String
  covers : List Celex
  text : String
  deriving DecidableEq, Repr

/-- Look an act up by CELEX number. -/
def findAct (acts : List Act) (c : Celex) : Option Act :=
  acts.find? (·.celex == c)

/-- Repeal edges are not references to be checked: the citing act did the repealing. -/
def CitationKind.isRepeal : CitationKind → Bool
  | .repeals | .implicitlyRepeals => true
  | _ => false

/-- Whether `c` goes from an in-force act to an act that is no longer in force. -/
def isDangling (acts : List Act) (c : Citation) : Bool :=
  !c.kind.isRepeal &&
  match findAct acts c.source, findAct acts c.target with
  | some s, some t => s.inForce && !t.inForce
  | _, _ => false

/-- Citations from in-force acts to acts that are no longer in force. -/
def danglingReferences (acts : List Act) (cs : List Citation) : List Citation :=
  cs.filter (isDangling acts)

/-! ## Classification

A repealed act may have been repealed in turn: Regulation (EC) No 460/2004 was repealed by
Regulation (EU) No 526/2013, itself repealed by the Cybersecurity Act 2019/881. A reference
is redirected to the act now in force when every link of the chain carries a correspondence
clause of the repealing act.
-/

/-- The successors of `c` along `repealedBy` links, at most `fuel` of them. -/
def successors (acts : List Act) : Nat → Celex → List Celex
  | 0, _ => []
  | n + 1, c =>
    match (findAct acts c).bind (·.repealedBy) with
    | some r => r :: successors acts n r
    | none => []

/-- The successor chain of `c`, with enough fuel for any acyclic chain in `acts`. -/
def chain (acts : List Act) (c : Celex) : List Celex :=
  successors acts acts.length c

/-- A clause of `repealer` that covers references to `repealed`. -/
def stepClause (clauses : List CorrespondenceClause) (repealed repealer : Celex) :
    Option CorrespondenceClause :=
  clauses.find? (fun cl => cl.act == repealer && cl.covers.contains repealed)

/-- `some ys` when every entry is `some`. -/
def allSome {α : Type} : List (Option α) → Option (List α)
  | [] => some []
  | none :: _ => none
  | some x :: xs => (allSome xs).map (x :: ·)

/-- How a dangling reference is to be read. -/
inductive Status where
  /-- The citation amends the target: a spent amending provision, not a live reference. -/
  | spentAmendment
  /-- Correspondence clauses redirect the reference along the whole repeal chain to an act
  in force; the clauses are listed in chain order. -/
  | covered (steps : List CorrespondenceClause)
  /-- The repeal chain of the target ends at the citing act itself, which took over the
  subject matter (e.g. an ENISA mandate extension cited by the Cybersecurity Act). -/
  | supersededBySource
  /-- The target has a known successor but some link lacks a correspondence clause, or the
  chain does not reach an act in force. -/
  | replacedWithoutClause (by_ : Celex)
  /-- No successor is recorded: the target expired or was repealed without replacement. -/
  | noSuccessor
  /-- The Court of Justice annulled the target or declared it invalid in the given case. No
  correspondence clause can redirect such a reference; the replacing act, if any, is the end
  of the repeal chain. -/
  | invalidated (case : String)
  deriving DecidableEq, Repr

/-- A dangling reference with the replacement act (end of the repeal chain), when known,
and its classification. -/
structure Finding where
  citation : Citation
  replacement : Option Celex
  status : Status
  deriving DecidableEq, Repr

/-- The classification of one reference. -/
def statusOf (acts : List Act) (clauses : List CorrespondenceClause) (c : Citation) : Status :=
  if c.kind = .amends then .spentAmendment else
  match (findAct acts c.target).bind (·.invalidatedBy) with
  | some k => .invalidated k
  | none =>
  let ch := chain acts c.target
  match ch.getLast? with
  | none => .noSuccessor
  | some last =>
    if last = c.source then .supersededBySource else
    let links := (c.target :: ch).zip ch
    match allSome (links.map fun (a, r) => stepClause clauses a r) with
    | some steps =>
      if (findAct acts last).any (·.inForce) then .covered steps else .replacedWithoutClause last
    | none => .replacedWithoutClause last

/-- Classify one reference. -/
def classify (acts : List Act) (clauses : List CorrespondenceClause) (c : Citation) : Finding :=
  ⟨c, (chain acts c.target).getLast?, statusOf acts clauses c⟩

/-- All dangling references, classified. -/
def findings (acts : List Act) (clauses : List CorrespondenceClause) (cs : List Citation) :
    List Finding :=
  (danglingReferences acts cs).map (classify acts clauses)

/-- Whether a finding is legally harmless: redirected by clauses, or a spent amendment. -/
def Finding.isCovered (f : Finding) : Bool :=
  match f.status with
  | .covered .. | .spentAmendment | .supersededBySource => true
  | _ => false

/-! ## Domains

A domain is a set of pilot acts (the seeds) together with the dataset reached from them.
-/

/-- A checked domain, e.g. EU digital law or consumer law. -/
structure Domain where
  name : String
  seeds : List Celex
  acts : List Act
  citations : List Citation
  clauses : List CorrespondenceClause

/-- The classified dangling references of a domain. -/
def Domain.findings (d : Domain) : List Finding :=
  CrossRef.findings d.acts d.clauses d.citations

/-! ## Soundness -/

theorem findAct_spec {acts : List Act} {c : Celex} {a : Act} (h : findAct acts c = some a) :
    a ∈ acts ∧ a.celex = c := by
  unfold findAct at h
  exact ⟨List.mem_of_find?_eq_some h, by simpa using List.find?_some h⟩

/-- Every dangling reference has an in-force source and a no-longer-in-force target,
both present in the dataset, and is not itself a repeal. -/
theorem danglingReferences_sound {acts : List Act} {cs : List Citation} {c : Citation}
    (h : c ∈ danglingReferences acts cs) :
    c ∈ cs ∧ c.kind.isRepeal = false ∧
    (∃ s ∈ acts, s.celex = c.source ∧ s.inForce = true) ∧
    (∃ t ∈ acts, t.celex = c.target ∧ t.inForce = false) := by
  unfold danglingReferences at h
  rw [List.mem_filter] at h
  obtain ⟨hmem, hd⟩ := h
  unfold isDangling at hd
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hd
  obtain ⟨hk, hd⟩ := hd
  refine ⟨hmem, hk, ?_⟩
  split at hd
  · rename_i s t hs ht
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hd
    obtain ⟨hs', ht'⟩ := findAct_spec hs
    obtain ⟨ht'', ht'''⟩ := findAct_spec ht
    exact ⟨⟨s, hs', ht', hd.1⟩, ⟨t, ht'', ht''', hd.2⟩⟩
  · simp at hd

/-- Findings are exactly the dangling references, in the same order. -/
theorem findings_citations (acts : List Act) (clauses : List CorrespondenceClause)
    (cs : List Citation) :
    (findings acts clauses cs).map (·.citation) = danglingReferences acts cs := by
  unfold findings
  rw [List.map_map]
  conv => rhs; rw [← List.map_id (danglingReferences acts cs)]
  rfl

theorem allSome_mem {α : Type} {xs : List (Option α)} {ys : List α} (h : allSome xs = some ys)
    {y : α} (hy : y ∈ ys) : some y ∈ xs := by
  induction xs generalizing ys with
  | nil => simp [allSome] at h; subst h; simp at hy
  | cons x xs ih =>
    cases x with
    | none => simp [allSome] at h
    | some x =>
      simp only [allSome, Option.map_eq_some_iff] at h
      obtain ⟨zs, hzs, rfl⟩ := h
      simp only [List.mem_cons] at hy
      rcases hy with rfl | hy
      · simp
      · exact List.mem_cons_of_mem _ (ih hzs hy)

/-- Every clause given for a covered finding is in the dataset and redirects references
from an act of the repeal chain to an act of the chain that is its repealer. -/
theorem covered_sound {acts : List Act} {clauses : List CorrespondenceClause} {c : Citation}
    {steps : List CorrespondenceClause} (h : statusOf acts clauses c = .covered steps) :
    ∀ cl ∈ steps, cl ∈ clauses ∧ ∃ a ∈ c.target :: chain acts c.target,
      cl.act ∈ chain acts c.target ∧ a ∈ cl.covers := by
  intro cl hcl
  unfold statusOf at h
  split at h
  · simp at h
  split at h
  · simp at h
  · simp only at h
    split at h
    · simp at h
    · split at h
      · simp at h
      split at h
      · rename_i steps' hsome
        split at h
        · simp only [Status.covered.injEq] at h
          subst h
          have hm := allSome_mem hsome hcl
          simp only [List.mem_map] at hm
          obtain ⟨⟨a, r⟩, hp, hfind⟩ := hm
          unfold stepClause at hfind
          have hpred := List.find?_some hfind
          simp only [Bool.and_eq_true, beq_iff_eq, List.contains_iff_mem] at hpred
          refine ⟨List.mem_of_find?_eq_some hfind, a, (List.of_mem_zip hp).1, ?_, hpred.2⟩
          rw [hpred.1]
          exact (List.of_mem_zip hp).2
        · simp at h
      · simp at h

/-- Soundness for a whole domain: every finding is a citation of the domain's dataset, not a
repeal, whose source is flagged in force and whose target is not. -/
theorem Domain.findings_sound {d : Domain} {f : Finding} (h : f ∈ d.findings) :
    f.citation ∈ d.citations ∧ f.citation.kind.isRepeal = false ∧
    (∃ s ∈ d.acts, s.celex = f.citation.source ∧ s.inForce = true) ∧
    (∃ t ∈ d.acts, t.celex = f.citation.target ∧ t.inForce = false) := by
  apply danglingReferences_sound
  rw [← findings_citations d.acts d.clauses]
  exact List.mem_map_of_mem (f := (·.citation)) h

/-! ## Dataset consistency -/

/-- Boolean duplicate check on CELEX numbers. -/
def nodupCelex : List Celex → Bool
  | [] => true
  | x :: xs => !xs.contains x && nodupCelex xs

/-- Checks that a dataset is well formed: CELEX numbers are unique; every citation endpoint,
repealer and clause act is in the dataset; repealed and invalidated acts are not in force;
repeal chains are
acyclic (so `chain` never runs out of fuel); and each clause only covers acts repealed by
the act containing it. -/
def consistent (acts : List Act) (cs : List Citation) (clauses : List CorrespondenceClause) :
    Bool :=
  let known (c : Celex) := (findAct acts c).isSome
  nodupCelex (acts.map (·.celex)) &&
  cs.all (fun c => known c.source && known c.target) &&
  acts.all (fun a => match a.repealedBy with
    | some r => known r && !a.inForce
    | none => true) &&
  acts.all (fun a => a.invalidatedBy.isNone || !a.inForce) &&
  acts.all (fun a => (successors acts (acts.length + 1) a.celex).length ≤ acts.length) &&
  clauses.all (fun cl => known cl.act &&
    cl.covers.all (fun x => (findAct acts x).bind (·.repealedBy) == some cl.act))

end EuLaw.CrossRef
