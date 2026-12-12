import EuLawLean.CivilJustice.Jurisdiction

/-!
# Brussels Ia: lis pendens, related actions (Arts. 29 to 32) and refusal of recognition (Art. 45)

Source: <https://eur-lex.europa.eu/eli/reg/2012/1215/2015-02-26/eng>,
consolidated version 02012R1215-20150226. On Art. 26 and an earlier choice of court,
see C-150/80 Elefanten Schuh, paras. 10 to 11 and 14 to 16, on the Brussels Convention:
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:61980CJ0150>.
For establishment of first-seised jurisdiction under the predecessor of Art. 29, see
C-1/13 Cartier parfums, paras. 34 to 44:
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62013CJ0001>.

* Art. 29(1), (3): proceedings with the same cause of action between the same parties in
  several Member States: any court other than the court first seised stays of its own motion
  and declines once the jurisdiction of the first is established.
* Art. 31(1): where actions come within the exclusive jurisdiction of several courts, the court
  first seised among them prevails. A court with exclusive jurisdiction under Art. 24 does not
  have to stay in favour of an earlier court without it (C-438/12 Weber, on Art. 22 of
  Regulation 44/2001): the earlier court must decline of its own motion (Art. 27)
  and its judgment would be refused recognition (Art. 45(1)(e)(ii)).
* Art. 31(2), (3): without prejudice to Art. 26, the court designated by an exclusive
  agreement under Art. 25 has priority even if seised second: any other court stays until it
  declares it has no jurisdiction. This reverses C-116/02 Gasser (the "Italian torpedo").
* Art. 31(4): not where the weaker party is the claimant and the agreement is not valid under
  Sections 3 to 5. Here `exclusiveChoice` already ignores such agreements, so the rule is built
  in (see `Theorems.lean`).
* Art. 32(1): a court is seised when the document instituting the proceedings is lodged with
  the court, or received by the authority responsible for service if service comes first
  (provided the claimant then takes the required steps). The moment of seising is an input,
  as a natural number (any unit fine enough, e.g. minutes).
* Art. 30: related actions: any court other than the first seised may stay; on application of a
  party it may decline if the first court is at first instance, has jurisdiction over both
  actions and its law permits their consolidation. The definition of "related" (Art. 30(3)) is
  an input.

Art. 31(2) preserves Art. 26. Where a defendant has already submitted to the first-seised
court before the court named in the clause is seised, the clause gives the latter no
priority in these proceedings. Art. 29 then applies. The comparison uses the moment of
effective submission (including the Art. 26(2) information where required). A timely
jurisdictional objection, including one accompanied by a defence on the merits in the
alternative, is not submission. The model uses the territorial scope of Art. 26 stated in
`Jurisdiction.lean`. The proceedings compared involve the same parties and cause of action,
with one entry per Member State. The judgments above concern the predecessor instruments;
the sequencing assumption here implements the reservation in the recast's Art. 31(2). Use a sufficiently fine common time unit. If the record
does not establish which event came first, the model does not infer a prior submission.
Subsequent agreements, withdrawal of proceedings and a chosen court's decision declining
jurisdiction are outside this comparison.

Priority rule modelled: the court that proceeds is the one with the least key
(tier, moment of seising), where tier 0 is a court with exclusive jurisdiction under Art. 24,
tier 1 the court designated by an exclusive agreement that retains priority, tier 2 any other court. Assumption: two
courts with the same tier seised at the same moment are ordered by their position in the list
(the Regulation has no rule for exact ties; Art. 32(2) requires the date to be noted).

Art. 45(1): recognition is refused, on application, for (a) manifest breach of public policy;
(b) default judgment without timely service, unless the defendant failed to challenge it when
possible; (c) irreconcilability with a judgment between the same parties in the State addressed;
(d) irreconcilability with an earlier judgment of another State, recognisable there; (e) conflict
with Sections 3 to 5 where the weaker party was the defendant, or with Section 6 (Art. 24).
Art. 45(3): otherwise, the jurisdiction of the court of origin may not be reviewed, and public
policy may not be applied to jurisdiction.
-/

namespace EuLaw.CivilJustice.BrusselsIa

/-! ## Lis pendens (Arts. 29, 31, 32) -/

/-- A court seised of proceedings with the same cause of action between the same parties. -/
structure Seisure where
  state : Country
  /-- Art. 32(1): the moment of seising. -/
  moment : Nat
  deriving DecidableEq, Repr

namespace Dispute

variable (d : Dispute)

/-- Priority tier: 0 for an Art. 24 court, 1 for the court designated by an exclusive
    choice-of-court agreement (Art. 31(2)), 2 otherwise. -/
def tier (s : Seisure) : Nat :=
  if d.exclusiveStates.contains s.state then 0
  else if d.exclusiveChoice == some s.state then 1
  else 2

/-- Priority key: lower proceeds. -/
def key (s : Seisure) : Nat × Nat := (d.tier s, s.moment)

/-- `a` has priority over (or ties with) `b`. -/
def before (a b : Seisure) : Bool :=
  d.tier a < d.tier b || (d.tier a == d.tier b && a.moment ≤ b.moment)

/-- Art. 26 and Art. 31(2): a qualifying appearance in the first-seised court was effective
    before the court named in the exclusive agreement was seised. Unknown or equal timestamps
    do not establish this sequence. Art. 24 remains controlling. -/
def priorSubmission (courts : List Seisure) : Bool :=
  match d.appearanceMoment, d.exclusiveChoice with
  | some moment, some chosen =>
      d.defendantDomiciled && d.exclusiveStates.isEmpty &&
        courts.any (fun s => s.state == chosen) &&
        courts.all (fun s => s.state != chosen || moment < s.moment) &&
        courts.any (fun first =>
          first.state != chosen && d.appearanceFora.any (·.state == first.state) &&
            first.moment ≤ moment &&
            courts.all (fun s => s.state == first.state || first.moment < s.moment))
  | _, _ => false

/-- Art. 31(2): for the priority comparison alone, disregard a choice displaced by prior
    submission. The temporary context is used only to compare concurrent proceedings. -/
def priorityContext (courts : List Seisure) : Dispute :=
  if d.priorSubmission courts then { d with agreement := none } else d

/-- Arts. 29 and 31: select the court of lowest priority key after resolving the effect of
    appearance for the whole set of concurrent proceedings. -/
def selectCourt : List Seisure → Option Seisure
  | [] => none
  | s :: rest =>
      match selectCourt rest with
      | none => some s
      | some w => if d.before s w then some s else some w

/-- Arts. 26, 29 and 31: the court that proceeds in concurrent proceedings. -/
def proceeding (courts : List Seisure) : Option Seisure :=
  (d.priorityContext courts).selectCourt courts

/-- Whether the court `s` must stay its proceedings. -/
def mustStay (l : List Seisure) (s : Seisure) : Bool := d.proceeding l != some s

end Dispute

/-! ## Related actions (Art. 30) -/

/-- Facts on two related actions (Art. 30(3)) pending in different Member States. -/
structure RelatedActions where
  /-- The other action was brought first. -/
  otherFirstSeised : Bool
  /-- Art. 30(2): the action in the court first seised is pending at first instance. -/
  firstAtFirstInstance : Bool
  /-- Art. 30(2): the court first seised has jurisdiction over both actions. -/
  firstHasJurisdictionOverBoth : Bool
  /-- Art. 30(2): its law permits consolidation. -/
  consolidationPermitted : Bool
  /-- A party applied for the court to decline. -/
  applicationByParty : Bool
  deriving DecidableEq, Repr

/-- Art. 30(1): the second court may stay (discretion). -/
def RelatedActions.mayStay (r : RelatedActions) : Bool := r.otherFirstSeised

/-- Art. 30(2): the second court may decline (discretion). -/
def RelatedActions.mayDecline (r : RelatedActions) : Bool :=
  r.otherFirstSeised && r.applicationByParty && r.firstAtFirstInstance &&
    r.firstHasJurisdictionOverBoth && r.consolidationPermitted

/-! ## Refusal of recognition (Art. 45) -/

/-- Grounds of refusal. -/
inductive RefusalGround where
  | publicPolicy
  | defaultWithoutService
  | irreconcilableLocal
  | irreconcilableEarlier
  | protectiveSections
  | exclusiveJurisdiction
  deriving DecidableEq, Repr

/-- Facts found by the court addressed (other than jurisdiction). -/
structure RecognitionFacts where
  /-- Art. 45(1)(a): manifestly contrary to public policy. -/
  manifestlyContraryToPublicPolicy : Bool := false
  /-- Art. 45(1)(b): default judgment, defendant not served in time and in such a way as to
      arrange for his defence. -/
  defaultWithoutTimelyService : Bool := false
  /-- Art. 45(1)(b): the defendant failed to challenge the judgment when it was possible. -/
  failedToChallenge : Bool := false
  /-- Art. 45(1)(c). -/
  irreconcilableWithLocalJudgment : Bool := false
  /-- Art. 45(1)(d): with an earlier recognisable judgment, same cause, same parties. -/
  irreconcilableWithEarlierJudgment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 45(1): the grounds for refusing recognition of a judgment given in `origin` in the
    dispute `d`. Jurisdiction is reviewed only for (e) (Art. 45(3)), on the facts found by the
    court of origin (Art. 45(2)). -/
def refusalGrounds (d : Dispute) (origin : Country) (f : RecognitionFacts) :
    List RefusalGround :=
  (if f.manifestlyContraryToPublicPolicy then [.publicPolicy] else []) ++
  (if f.defaultWithoutTimelyService && !f.failedToChallenge then [.defaultWithoutService]
    else []) ++
  (if f.irreconcilableWithLocalJudgment then [.irreconcilableLocal] else []) ++
  (if f.irreconcilableWithEarlierJudgment then [.irreconcilableEarlier] else []) ++
  (if d.weakDefendant && d.exclusiveStates.isEmpty && !d.competent origin then
    [.protectiveSections] else []) ++
  (if !d.exclusiveStates.isEmpty && !d.exclusiveStates.contains origin then
    [.exclusiveJurisdiction] else [])

/-- Art. 45(1) and 46: recognition (and enforcement) is refused. -/
def refused (d : Dispute) (origin : Country) (f : RecognitionFacts) : Bool :=
  !(refusalGrounds d origin f).isEmpty

end EuLaw.CivilJustice.BrusselsIa
