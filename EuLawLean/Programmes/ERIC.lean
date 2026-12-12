import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal

/-!
# European Research Infrastructure Consortium (ERIC), Regulation (EC) No 723/2009

ELI https://eur-lex.europa.eu/eli/reg/2009/723/oj (CELEX 32009R0723).
English consolidation https://eur-lex.europa.eu/eli/reg/2009/723/2013-12-26/eng
(02009R0723-20131226), checked 12 December 2026. Council Regulation (EU) No 1261/2013,
Art. 1 replaced Art. 9(2) and (3) with effect from 26 December 2013. The proposal
COM(2012) 682 led to that act. CELLAR lists no subsequent amendment or outstanding
proposal to amend this act. Corrigendum 32009R0723R(01) concerns only the German
heading of Art. 7.

The model is for a current application and the resulting consortium. Inputs include legal
findings (for instance whether access is effective), valid Gregorian dates and the applicable
holiday list. The Art. 2(a) character of the infrastructure is assumed. The country register
is a snapshot at the relevant time. Re-evaluate the tests when membership or status changes.
Membership, votes and the host are checked on the same roster. No national rules, actual
country association list, tax amounts or decisions for individual ERICs are inferred.
-/

namespace EuLaw.Programmes.ERIC

open EuLaw.Institutions EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Identity, eligibility and voting -/

/-- Art. 2(b), Art. 9(1). The three disjoint identity spaces are EU Member States,
non-EU States and intergovernmental organisations. Each registry uses one stable identifier
per entity. Association, representation, votes and undertakings never form part of a key. -/
inductive Member where
  | eu (state : MemberState)
  | third (countryId : Nat)
  | igo (organisationId : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(c). The financial contribution must be made under or on the basis of the
agreement with the Community, for all or part of the programmes specified there. -/
structure Association where
  partyToAgreement : Bool
  contributesUnderAgreement : Bool

/-- Art. 9(1)(a) to (d). Associated countries are a subclass of third countries
under Art. 2(b) and (c), separated here from the residual category in point (c). -/
inductive Category where
  | memberState | associated | otherThird | organisation
  deriving DecidableEq, Repr

/-- Art. 2(b) and (c), Art. 9(1). A single register classifies every occurrence of a key. -/
def category (reg : Nat → Association) : Member → Category
  | .eu _ => .memberState
  | .third id =>
    if (reg id).partyToAgreement && (reg id).contributesUnderAgreement then .associated
    else .otherThird
  | .igo _ => .organisation

/-- Art. 9(2) and (3). The Member State component is narrower than the joint group. -/
def Member.isEU : Member → Bool
  | .eu _ => true
  | _ => false

/-- Art. 4(c), Art. 8(1), Art. 9(2) and (3). Countries in the qualifying group. -/
def qualifies (reg : Nat → Association) (m : Member) : Bool :=
  match category reg m with
  | .memberState | .associated => true
  | .otherThird | .organisation => false

/-- Art. 2(c), Art. 9(2). Neither party status nor financial support alone suffices. -/
theorem third_qualifies_iff (reg : Nat → Association) (id : Nat) :
    qualifies reg (.third id) = true ↔
      (reg id).partyToAgreement = true ∧ (reg id).contributesUnderAgreement = true := by
  by_cases h : (reg id).partyToAgreement = true ∧ (reg id).contributesUnderAgreement = true <;>
    simp [qualifies, category, h]

/-- Art. 9(2), first sentence, as amended. Reject a duplicate roster outright.
There must be at least one EU Member State and at least three qualifying countries in all. -/
def Composition (reg : Nat → Association) (ms : List Member) : Prop :=
  ms.Nodup ∧ ms.any Member.isEU = true ∧ 3 ≤ (ms.filter (qualifies reg)).length

instance (reg : Nat → Association) (ms : List Member) : Decidable (Composition reg ms) := by
  unfold Composition
  infer_instance

/-- Art. 9(2). The numerical test is equivalent to exhibiting an EU Member State and
two *other* qualifying countries, pairwise distinct and all on the same roster. -/
theorem composition_iff (reg : Nat → Association) (ms : List Member) :
    Composition reg ms ↔ ms.Nodup ∧
      ∃ (s : MemberState) (a b : Member), Member.eu s ≠ a ∧ Member.eu s ≠ b ∧ a ≠ b ∧
        [Member.eu s, a, b] ⊆ ms.filter (qualifies reg) := by
  constructor
  · rintro ⟨nd, eu, size⟩
    obtain ⟨m, hm, isEU⟩ := List.any_eq_true.mp eu
    cases m with
    | third | igo => contradiction
    | eu s =>
      let xs := ms.filter (qualifies reg)
      have uniq : xs.Nodup := nd.sublist List.filter_sublist
      have hs : Member.eu s ∈ xs := List.mem_filter.mpr ⟨hm, rfl⟩
      have len : 3 ≤ xs.length := size
      have l₁ := List.length_erase_of_mem hs
      obtain ⟨a, ha⟩ := List.length_pos_iff_exists_mem.mp
        (show 0 < (xs.erase (.eu s)).length by omega)
      have l₂ := List.length_erase_of_mem ha
      obtain ⟨b, hb⟩ := List.length_pos_iff_exists_mem.mp
        (show 0 < ((xs.erase (.eu s)).erase a).length by omega)
      have hb' := List.mem_of_mem_erase hb
      refine ⟨nd, s, a, b, ?_, ?_, ?_, ?_⟩
      · exact fun h => uniq.not_mem_erase (h.symm ▸ ha : Member.eu s ∈ xs.erase (.eu s))
      · exact fun h => uniq.not_mem_erase (h.symm ▸ hb' : Member.eu s ∈ xs.erase (.eu s))
      · intro h
        subst b
        exact (uniq.erase (.eu s)).not_mem_erase hb
      · intro x hx
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl
        · exact hs
        · exact List.mem_of_mem_erase ha
        · exact List.mem_of_mem_erase hb'
  · rintro ⟨nd, s, a, b, hsa, hsb, hab, sub⟩
    have hs := sub (show Member.eu s ∈ [Member.eu s, a, b] by simp)
    have uniq : [Member.eu s, a, b].Nodup := by simp [hsa, hsb, hab]
    exact ⟨nd, List.any_eq_true.mpr ⟨.eu s, (List.mem_filter.mp hs).1, rfl⟩,
      uniq.length_le_of_subset sub⟩

/-- Art. 9(2). Admitting a fresh member preserves the minimum composition, even if it is
an organisation. The voting test of Art. 9(3) must still be repeated. -/
theorem composition_add {reg : Nat → Association} {ms : List Member} {m : Member}
    (h : Composition reg ms) (fresh : m ∉ ms) : Composition reg (m :: ms) := by
  obtain ⟨nd, eu, size⟩ := h
  refine ⟨List.nodup_cons.mpr ⟨fresh, nd⟩, by simp [eu], ?_⟩
  rw [List.filter_cons]
  split
  · exact Nat.le.step size
  · exact size

/-- Art. 9(3), first sentence. Voting rights are non-negative integer units after
common scaling. Count all allocated rights, irrespective of attendance or abstention. -/
def rights (weight : Member → Nat) (ms : List Member) : Nat := (ms.map weight).sum

/-- Art. 9(3). The strict joint majority is tested on the full distribution.
The roster is checked for uniqueness by Composition. -/
def jointMajority (reg : Nat → Association) (weight : Member → Nat) (ms : List Member) : Bool :=
  decide (rights weight ms < 2 * rights weight (ms.filter (qualifies reg)))

/-- Art. 9(3). The margin before accession is an exclusive upper bound on the rights
that can be added for a non-qualifying member without reallocating the existing rights. -/
theorem outsider_limit {reg : Nat → Association} {m : Member}
    (outside : qualifies reg m = false) (w : Member → Nat) (ms : List Member) :
    jointMajority reg w (m :: ms) = true ↔
      w m < 2 * rights w (ms.filter (qualifies reg)) - rights w ms := by
  simp only [jointMajority, rights, List.filter_cons, outside, Bool.false_eq_true,
    ite_false, List.map_cons, List.sum_cons, decide_eq_true_eq]
  omega

/-- Art. 9(3). Additional voting rights held by a qualifying country cannot lose
an existing joint majority if the other weights are unchanged. -/
theorem qualifying_preserves_majority {reg : Nat → Association} {m : Member}
    (inside : qualifies reg m = true) {w : Member → Nat} {ms : List Member}
    (h : jointMajority reg w ms = true) : jointMajority reg w (m :: ms) = true := by
  have old := of_decide_eq_true h
  apply decide_eq_true
  simp only [List.filter_cons, inside, ite_true]
  change w m + rights w ms < 2 * (w m + rights w (ms.filter (qualifies reg)))
  omega

/-- Art. 9(3). Only affirmative EU member countries can satisfy the second majority. -/
def assents (agrees : MemberState → Bool) : Member → Bool
  | .eu s => agrees s
  | _ => false

/-- Art. 9(3), second sentence. On a valid roster and seat, this is the additional
consent condition for proposals to amend the Statutes. Each EU member counts once.
An associated host does not trigger it. Other voting rules in the Statutes still apply. -/
def amendmentConsent (host : Member) (ms : List Member) (agrees : MemberState → Bool) : Bool :=
  let states := ms.filter Member.isEU
  let yes := states.filter (assents agrees)
  !host.isEU || decide (states.length < 2 * yes.length)

/-- Art. 9(3). For an EU host with just one Member State in the consortium,
that State can block a proposal irrespective of the distribution of voting rights. -/
theorem sole_state_consent (s : MemberState) (ms : List Member) (yes : MemberState → Bool)
    (only : ms.filter Member.isEU = [.eu s]) :
    amendmentConsent (.eu s) ms yes = yes s := by
  simp only [amendmentConsent, only, List.filter_cons, List.filter_nil]
  by_cases h : yes s = true <;> simp [h, Member.isEU, assents]

/-- Art. 9(3). If there are at least two EU members and the seat is in the EU,
consent requires affirmative responses from at least two distinct EU member countries.
Delegates of a single country cannot supply both witnesses. -/
theorem distinct_consents {ms : List Member} {host : MemberState} {yes : MemberState → Bool}
    (nd : ms.Nodup) (two : 2 ≤ (ms.filter Member.isEU).length)
    (ok : amendmentConsent (.eu host) ms yes = true) :
    ∃ a b : MemberState, a ≠ b ∧ .eu a ∈ ms ∧ .eu b ∈ ms ∧ yes a = true ∧ yes b = true := by
  let voters := (ms.filter Member.isEU).filter (assents yes)
  have majority : (ms.filter Member.isEU).length < 2 * voters.length := of_decide_eq_true ok
  have uniq : voters.Nodup := (nd.sublist List.filter_sublist).sublist List.filter_sublist
  have extract : ∀ m ∈ voters, ∃ s, m = Member.eu s ∧ Member.eu s ∈ ms ∧ yes s = true := by
    intro m hm
    obtain ⟨inStates, vote⟩ := List.mem_filter.mp hm
    cases m with
    | eu s => exact ⟨s, rfl, (List.mem_filter.mp inStates).1, vote⟩
    | third | igo => contradiction
  obtain ⟨x, hx⟩ := List.length_pos_iff_exists_mem.mp (show 0 < voters.length by omega)
  have len := List.length_erase_of_mem hx
  obtain ⟨y, hy⟩ := List.length_pos_iff_exists_mem.mp (show 0 < (voters.erase x).length by omega)
  obtain ⟨a, rfl, ha, va⟩ := extract x hx
  obtain ⟨b, rfl, hb, vb⟩ := extract y (List.mem_of_mem_erase hy)
  refine ⟨a, b, ?_, ha, hb, va, vb⟩
  intro eq
  subst b
  exact uniq.not_mem_erase hy

/-- Art. 9(5) and (6). The Art. 15 undertaking covers applicable law and jurisdiction.
The two equivalences concern tax treatment and procurement respectively. -/
structure Undertakings where
  personalityAndCapacity : Bool
  acceptsApplicableRules : Bool
  equivalentTax : Bool
  equivalentProcurement : Bool

/-- Art. 9(5) and (6). Applies both to founders and applicants for subsequent membership.
An intergovernmental organisation is subject to paragraph 5 alone. -/
def undertakingsMet (m : Member) (u : Undertakings) : Bool :=
  let recognition := u.personalityAndCapacity && u.acceptsApplicableRules
  match m with
  | .eu _ => true
  | .igo _ => recognition
  | .third _ => recognition && u.equivalentTax && u.equivalentProcurement

/-- Art. 9(4). A mandate specifies the rights exercised and obligations discharged.
Public entities include regions. -/
structure Representative where
  publicEntity : Bool
  publicServiceMission : Bool
  specifiedMandate : Bool

/-- Art. 9(4). No representative is required. Any number may act for a country under
this provision, without acquiring any separate membership or votes. -/
def representationOK (m : Member) (delegates : List Representative) : Bool :=
  match m with
  | .igo _ => delegates.isEmpty
  | _ => delegates.all fun d => d.specifiedMandate && (d.publicEntity || d.publicServiceMission)

/-- Art. 8 and Art. 9. Only members appear in the rights ledger. For Art. 9(4)
the delegates field records only mandates claimed under that paragraph. -/
structure Consortium where
  register : Nat → Association
  members : List Member
  weight : Member → Nat
  host : Member
  name : String
  delegates : Member → List Representative
  undertakings : Member → Undertakings

/-- Art. 8(1) and (2). The host is the country of the statutory seat. For the name,
assume normalised spelling and read the abbreviation as a separate uppercase token,
allowing e.g. a space or hyphen but excluding a substring of a longer word. -/
def Consortium.seatAndName (c : Consortium) : Bool :=
  c.members.contains c.host && qualifies c.register c.host &&
    (c.name.splitToList (fun x => !x.isAlphanum)).contains "ERIC"

/-- Art. 8, Art. 9(1) to (6). At formation all listed members are applicants.
The assembly approval in paragraph 2 is read as applying to later accessions, since
there is no assembly before creation. Paragraph 3 consent is tested on amendments. -/
def Consortium.foundersOK (c : Consortium) : Bool :=
  decide (Composition c.register c.members) && jointMajority c.register c.weight c.members &&
    c.seatAndName && c.members.all fun m =>
      representationOK m (c.delegates m) && undertakingsMet m (c.undertakings m)

/-- Art. 9(2). The three routes have different conditions. For observers this models
the access right of EU and associated countries only, without ruling on other invitations. -/
inductive Admission where
  | member (statutoryConditionsAndProcedure fairAndReasonable assemblyApproval : Bool)
  | observer (statutoryConditions : Bool) (votes : Nat)

/-- Art. 9(2), (5) and (6). Individual eligibility for a new admission. Qualifying
countries can join at any time on fair and reasonable statutory terms. Other admissions
to membership require assembly approval. Check the resulting voting allocation separately. -/
def canJoin (c : Consortium) (m : Member) (route : Admission) : Bool :=
  !c.members.contains m &&
    match route with
    | .member terms fair approval =>
      terms && undertakingsMet m (c.undertakings m) &&
        (if qualifies c.register m then fair else approval)
    | .observer terms votes => qualifies c.register m && terms && votes == 0

/-- Art. 9(2). No statutory terms turn the observer entitlement into voting rights. -/
theorem observer_no_votes {c : Consortium} {m : Member} {terms : Bool} {v : Nat}
    (h : canJoin c m (.observer terms v) = true) : v = 0 := by
  simp only [canJoin, Bool.and_eq_true, beq_iff_eq] at h
  exact h.2.2

/-- Art. 9(2). A third country outside the qualifying group or an intergovernmental
organisation cannot replace assembly approval by accepting fair statutory terms. -/
theorem approval_required {c : Consortium} {m : Member} (h : qualifies c.register m = false)
    (terms fair : Bool) : canJoin c m (.member terms fair false) = false := by
  simp [canJoin, h]

/-! ## Tasks, infrastructure and Statutes -/

/-- Art. 3(3). All amounts in cents. None means market prices cannot be ascertained.
A reasonable margin in cents is supplied as a finding, not a statutory percentage. -/
def requiredPrice (market : Option Nat) (fullCost reasonableMargin : Nat) : Nat :=
  market.getD (fullCost + reasonableMargin)

/-- Art. 3(3). Even an ascertainable price below full costs displaces the fallback. -/
theorem market_controls (p cost margin : Nat) (below : p < cost) :
    requiredPrice (some p) cost margin < requiredPrice none cost margin := by
  change p < cost + margin
  omega

/-- Art. 3(2) and (3). A priced economic service ancillary to the principal task. -/
structure Service where
  closelyRelated : Bool
  separateCostsAndRevenues : Bool
  market : Option Nat
  fullCost : Nat
  reasonableMargin : Nat
  charged : Nat

/-- Art. 3(1) to (3). Assess scale and jeopardy for all economic activities together,
and the relationship, separate recording and applicable price for each service. -/
structure Task where
  establishAndOperate : Bool
  nonEconomicPrincipalTask : Bool
  limitedInAggregate : Bool
  jeopardisesTask : Bool
  services : List Service

/-- Art. 3(1) to (3). A non-economic operator without ancillary services has no
separate pricing requirement. -/
def Task.complies (t : Task) : Bool :=
  t.establishAndOperate && t.nonEconomicPrincipalTask &&
    (t.services.isEmpty || (t.limitedInAggregate && !t.jeopardisesTask &&
      t.services.all fun s => s.closelyRelated && s.separateCostsAndRevenues &&
        s.charged == requiredPrice s.market s.fullCost s.reasonableMargin))

/-- Art. 4(a) to (e). Necessity includes efficient programme execution. Access is
effective access under the Statutes for researchers from both groups of countries. -/
structure Infrastructure where
  necessaryForProgrammes : Bool
  strengthensAndStructuresERA : Bool
  significantInternationalImprovement : Bool
  accessEU : Bool
  accessAssociated : Bool
  mobilityKnowledge : Bool
  mobilityResearchers : Bool
  increasedUseOfIntellectualPotential : Bool
  dissemination : Bool
  optimisation : Bool

/-- Art. 4(a) to (e). Requirements are cumulative. The two forms of mobility in
point (d) are alternatives, each still requiring increased use of intellectual potential. -/
def Infrastructure.meets (i : Infrastructure) : Bool :=
  i.necessaryForProgrammes && i.strengthensAndStructuresERA &&
    i.significantInternationalImprovement && i.accessEU && i.accessAssociated &&
    (i.mobilityKnowledge || i.mobilityResearchers) && i.increasedUseOfIntellectualPotential &&
    i.dissemination && i.optimisation

/-- Art. 4(c). Access for EU researchers alone is insufficient regardless of membership. -/
theorem associated_access_required (i : Infrastructure) (h : i.accessAssociated = false) :
    i.meets = false := by simp [Infrastructure.meets, h]

/-- Art. 10(a) to (k). The eight policy topics correspond in order to Art. 10(g)(i)
to (viii). Membership includes observers, representation and procedures for changes.
Rights include balanced-budget contributions and voting. Bodies include responsibilities,
constitution, decision rules and amendments. -/
inductive Topic where
  | membership | tasks | seat | name | durationAndWindingUp | liability
  | access | evaluation | dissemination | intellectualProperty | employment | procurement
  | decommissioning | dataPolicy | rightsAndDuties | bodies | languages | implementingRules
  deriving DecidableEq, Repr

open Topic

/-- Art. 6(3) and Art. 11(1) use exactly the same subset of Art. 10, namely points
(b) to (f) and (g)(i) to (vi). The data policy is mandatory but outside that subset. -/
def essentials : List Topic :=
  [tasks, seat, name, durationAndWindingUp, liability, access, evaluation, dissemination,
    intellectualProperty, employment, procurement]

/-- Art. 10(a) to (k). Only the decommissioning principle is conditional. -/
def mandatory (decommissioningRelevant : Bool) : List Topic :=
  essentials ++ [membership, dataPolicy, rightsAndDuties, bodies, languages, implementingRules] ++
    if decommissioningRelevant then [decommissioning] else []

/-- Art. 12(b) and final sentence. The executive is a director or a board. -/
inductive Executive where
  | director
  | board (representationSpecified : Bool)

/-- Art. 12(a) and (b). The assembly has full decision-making power including the budget,
and appoints the executive which also legally represents the ERIC. -/
structure Governance where
  assemblyFullPowersIncludingBudget : Bool
  assemblyAppointsExecutive : Bool
  executiveIsLegalRepresentative : Bool
  executive : Executive

/-- Art. 12. A board also needs rules on how its members represent the ERIC. -/
def Governance.valid (g : Governance) : Bool :=
  g.assemblyFullPowersIncludingBudget && g.assemblyAppointsExecutive &&
    g.executiveIsLegalRepresentative &&
    match g.executive with
    | .director => true
    | .board specified => specified

/-- Art. 10 and Art. 12. A true entry means substantively adequate provision on that topic,
including equal opportunities under (g)(v), transparency, non-discrimination and competition
under (g)(vi), and consistency with the application. Public access to the enacted Statutes
is a subsequent obligation, excluded from this test of proposed Statutes. -/
def proposedStatutes (adequate : Topic → Bool) (decommissioningRelevant : Bool)
    (g : Governance) : Bool :=
  (mandatory decommissioningRelevant).all adequate && g.valid

/-- Art. 10(g)(viii) and Art. 11(1). The data policy cannot be omitted from an
application, even though a change confined to it is outside the prior approval list. -/
theorem mandatory_data (d : Bool) :
    dataPolicy ∈ mandatory d ∧ dataPolicy ∉ essentials := by
  cases d <;> decide

/-! ## Creation and its effects -/

/-- Art. 5(1)(d), Art. 8(1), Art. 9(6). For a Member State the two recognitions
concern VAT and excise respectively. For an associated host interpret the reference to
a host Member State as requiring the corresponding declaration of equivalent treatment.
It may be included in the recognition instrument (Commission, ERIC Practical Guidelines,
2025, section 2.2.4, DOI 10.2777/8884343). The fields describe substance independently
of the format of the document. -/
structure Declaration where
  byHost : Member
  vat : Bool
  excise : Bool
  fromSettingUp : Bool

/-- Art. 5(1)(d). A declaration by another applicant cannot substitute for the host's.
Eligibility of the host itself is tested separately under Art. 8(1). -/
def declarationOK (host : Member) : Option Declaration → Bool
  | none => false
  | some d => d.byHost == host && d.vat && d.excise && d.fromSettingUp

/-- Art. 5(1)(a) to (d). The request is addressed to the Commission. Description
means a technical and scientific description addressing Art. 4. The exemption agreement
specifies limits and conditions between members and may be in the Statutes.
The remaining legal requirements outside this model are an explicit input. -/
structure Application where
  consortium : Consortium
  task : Task
  infrastructure : Infrastructure
  written : Bool
  officialLanguage : Bool
  request : Bool
  statutes : Option (Topic → Bool)
  governance : Governance
  decommissioningRelevant : Bool
  description : Bool
  declaration : Option Declaration
  exemptionAgreement : Bool
  otherRequirements : Bool

/-- Art. 5(1) and Art. 6(1). Documentary and substantive requirements for a favourable
finding, on the file as last completed or amended. -/
def Application.satisfies (a : Application) : Bool :=
  a.consortium.foundersOK && a.task.complies && a.infrastructure.meets &&
    a.written && a.officialLanguage && a.request &&
    a.statutes.any (fun st => proposedStatutes st a.decommissioningRelevant a.governance) &&
    a.description && declarationOK a.consortium.host a.declaration &&
    a.exemptionAgreement && a.otherRequirements

/-- Art. 5(2) and Art. 6(1). The necessity of inviting completion or amendment is a
finding of the Commission. Assessment covers the Regulation and includes independent
expert views, particularly in the intended field. -/
structure Assessment where
  assessed : Bool
  independentViewsObtained : Bool
  resultCommunicated : Bool
  invitationNeeded : Bool
  invitedToCompleteOrAmend : Bool
  resultTakenIntoAccount : Bool

/-- Art. 5(2). An omitted necessary invitation leaves the assessment process incomplete. -/
def Assessment.ready (r : Assessment) : Bool :=
  r.assessed && r.independentViewsObtained && r.resultCommunicated &&
    (!r.invitationNeeded || r.invitedToCompleteOrAmend) && r.resultTakenIntoAccount

/-- Art. 6(1)(a) and (b). Both outcomes require a Commission decision. -/
inductive Decision where
  | setUp | reject
  deriving DecidableEq, Repr

/-- Art. 5(2), Art. 6(1). The draft follows the final assessment. An unfinished
assessment produces no draft. Assume accurate findings on the final file. -/
def draft (a : Application) (r : Assessment) : Option Decision :=
  if r.ready then some (if a.satisfies then .setUp else .reject) else none

/-- Art. 6(1)(b). Missing host recognition on the final file requires a rejection draft
regardless of the scientific assessment. An earlier omission can still be cured. -/
theorem missing_declaration {a : Application} {r : Assessment}
    (ready : r.ready = true) (missing : a.declaration = none) :
    draft a r = some .reject := by
  simp [draft, ready, Application.satisfies, missing, declarationOK]

/-- Art. 6(1)(a), Art. 9(2). An establishment draft actually implies the three distinct
country witnesses, even if some other members are organisations. -/
theorem setting_up_requires_countries {a : Application} {r : Assessment}
    (h : draft a r = some .setUp) :
    ∃ (s : MemberState) (x y : Member), Member.eu s ≠ x ∧ Member.eu s ≠ y ∧ x ≠ y ∧
      [Member.eu s, x, y] ⊆ a.consortium.members.filter (qualifies a.consortium.register) := by
  have hc : Composition a.consortium.register a.consortium.members := by
    by_cases hc' : Composition a.consortium.register a.consortium.members
    · exact hc'
    simp [draft, Application.satisfies, Consortium.foundersOK, hc'] at h
  exact ((composition_iff _ _).mp hc).2

/-- Art. 6(1), Art. 20(1) and (2). The reference to Art. 4 of Decision 1999/468/EC now
engages the examination procedure under Art. 13(1)(b) of Regulation 182/2011. The second
and third subparagraphs of its Art. 5(4) are excluded, so even simple-majority opposition
without a negative qualified majority does not bar adoption. Model the ordinary first
committee stage, with all States participating. No appeal or exceptional procedure. -/
def committeeOutcome (population : MemberState → Nat) (vote : MemberState → Vote) :
    Comitology.Outcome :=
  match Comitology.examinationOpinion true (ballotOf population allStates vote) with
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion => .mayAdopt

/-- Art. 6(1), Art. 20(2). A committee obstacle blocks this draft, never reverses it.
Where adoption is discretionary the Commission's choice is an input. -/
def decideDraft (proposal : Option Decision) (outcome : Comitology.Outcome)
    (exerciseDiscretion : Bool) : Option Decision :=
  match outcome with
  | .mustAdopt => proposal
  | .mayAdopt => if exerciseDiscretion then proposal else none
  | .cannotAdopt | .referToAppeal => none

/-- Art. 6(1)(b), Art. 20(2). No committee outcome can cure a missing declaration. -/
theorem no_grant_without_declaration {a : Application} (r : Assessment)
    (missing : a.declaration = none) (o : Comitology.Outcome) (choice : Bool) :
    decideDraft (draft a r) o choice ≠ some .setUp := by
  cases o <;> cases choice <;> cases hr : r.ready <;>
    simp [decideDraft, draft, hr, Application.satisfies, missing, declarationOK]

/-- Art. 6(2) and (3). Applicants are notified in either case. Annex entries mean
the corresponding elements from the Statutes in the application, not just headings. -/
def formalities (decision : Decision) (notified clearPreciseReasons publishedInL : Bool)
    (annex : List Topic) : Bool :=
  notified && match decision with
  | .reject => clearPreciseReasons
  | .setUp => publishedInL && essentials.all annex.contains

/-- Art. 7(1) and Art. 16(3). The effective date of the decision setting up the ERIC
is supplied independently of the notification and publication dates. The end is the
publication of the notice of closure in the C series, not the decision to wind up.
Assume a consistent chronology. -/
def hasPersonality (decision : Decision) (effective : Date) (closureNotice : Option Date)
    (onDay : Date) : Bool :=
  decision == .setUp && decide (effective ≤ onDay) &&
    closureNotice.all (fun last => decide (onDay < last))

/-- Art. 16(3). The day of publication of the final notice is already excluded. -/
theorem no_personality_on_closure (effective last : Date) :
    hasPersonality .setUp effective (some last) last = false := by
  simp [hasPersonality, show ¬last < last from Nat.lt_irrefl _]

/-! ## Changes to the Statutes -/

/-- Art. 11(1) and (2). In a mixed package one essential change suffices to trigger
prior approval. Assume the submitted package is a single amendment. -/
def needsApproval (changed : List Topic) : Bool := changed.any essentials.contains

/-- Art. 11(1). Adding unrelated subjects cannot turn an essential amendment into
a notification-only case. -/
theorem essential_among_changes {t : Topic} {changes : List Topic}
    (essential : t ∈ essentials) (included : t ∈ changes) :
    needsApproval changes = true := by
  exact List.any_eq_true.mpr ⟨t, included, List.contains_iff_mem.mpr essential⟩

/-- Art. 11(2) and Art. 16(2) and (3). Ten days from the triggering event, with
Regulation 1182/71, Art. 3, including the end-of-period working day adjustment. -/
def tenDayLimit (hol : List Date) (event : Date) : Nat := periodEnd hol event (.days 10)

/-- Art. 11(3). Sixty days from submission, independently of adoption. -/
def objectionLimit (hol : List Date) (submitted : Date) : Nat :=
  periodEnd hol submitted (.days 60)

/-- Art. 11(2) and (3). A prompt submission still leaves the entire objection period.
The last day for objection must be later than the submission date. -/
theorem objection_window (hol : List Date) (submitted : Date) :
    submitted.toDays + 60 ≤ objectionLimit hol submitted :=
  days_le_periodEnd hol submitted 60

/-- Art. 11(1) to (4). In the approval route take the entry into force of a valid
approval decision (Arts. 5(2) and 6 applied mutatis mutandis) as an input. In the
notification route distinguish silence, waiver and a reasoned objection, possibly lifted. -/
inductive Response where
  | approval (inForce : Date)
  | silence
  | waiver (waived : Date)
  | objection (raised : Date) (reasonsGiven : Bool) (lifted : Option Date)

/-- Art. 11(3) and (4). A waiver or lifting removes the obstacle on that date.
Without either, silence only suffices after the last day. An objection must be
reasoned and timely to constitute a compliant procedure in this test. -/
def notificationCleared (hol : List Date) (submitted effect : Date) : Response → Bool
  | .approval _ => false
  | .silence => decide (objectionLimit hol submitted < effect.toDays)
  | .waiver date => decide (submitted ≤ date ∧ date ≤ effect)
  | .objection raised reasons lifted =>
    reasons && decide (submitted ≤ raised ∧ raised.toDays ≤ objectionLimit hol submitted) &&
      lifted.any (fun d => decide (raised ≤ d ∧ d ≤ effect))

/-- Art. 11(4). Mere passage of time cannot overcome an outstanding objection. -/
theorem pending_blocks (hol : List Date) (sent effect raised : Date) (reasons : Bool) :
    notificationCleared hol sent effect (.objection raised reasons none) = false := by
  simp [notificationCleared]

/-- Art. 11(3) and (4). Without a waiver, the last day of the objection period itself
is too early even when no objection has yet been made. -/
theorem silence_too_early {hol : List Date} {sent effect : Date}
    (early : effect.toDays ≤ objectionLimit hol sent) :
    notificationCleared hol sent effect .silence = false := by
  exact decide_eq_false (Nat.not_lt.mpr early)

/-- Art. 9(3), Art. 11(1) to (5). Dates denote adoption, submission to the Commission
and the intended effective date in the amendment text. The approval route also admits
submission of a proposal before adoption. -/
structure Amendment where
  changed : List Topic
  adopted : Date
  submitted : Date
  effect : Date
  textWithDate : Bool
  consolidatedStatutes : Bool
  internalProcedure : Bool
  agrees : MemberState → Bool
  response : Response

/-- Art. 9(3), Art. 11(1) to (5). Check compliance of a planned effective date on an
otherwise valid consortium. A missed notification deadline is a breach. This test makes
no inference about invalidity or sanctions for the breach. -/
def Amendment.complies (a : Amendment) (c : Consortium) (hol : List Date) : Bool :=
  !a.changed.isEmpty && a.textWithDate && a.consolidatedStatutes && a.internalProcedure &&
    amendmentConsent c.host c.members a.agrees && decide (a.adopted ≤ a.effect) &&
    if needsApproval a.changed then
      match a.response with
      | .approval d => decide (a.submitted ≤ d ∧ d ≤ a.effect)
      | _ => false
    else
      decide (a.adopted ≤ a.submitted ∧ a.submitted.toDays ≤ tenDayLimit hol a.adopted) &&
        notificationCleared hol a.submitted a.effect a.response

/-- Art. 11(1). Silence never suffices for a change concerning a prior approval matter,
however much time has passed. -/
theorem essential_no_silence (a : Amendment) (c : Consortium) (hol : List Date)
    (essential : needsApproval a.changed = true) (silent : a.response = .silence) :
    a.complies c hol = false := by simp [Amendment.complies, essential, silent]

/-! ## Finances, winding-up and reporting -/

/-- Art. 13(1). The lists are the complete annual budget estimates, in cents. -/
def balanced (revenues expenditure : List Nat) : Bool :=
  revenues.sum == expenditure.sum

/-- Art. 13(1). A new unfunded expenditure item upsets a balanced budget. -/
theorem unfunded_item {r e : List Nat} (h : balanced r e = true) {cost : Nat} (pos : 0 < cost) :
    balanced r (cost :: e) = false := by
  simp only [balanced, beq_iff_eq, List.sum_cons, beq_eq_false_iff_ne] at *
  omega

/-- Art. 14(2). Assume a common regime specified by the Statutes, with any fixed
increase expressed as cents above the individual contribution. -/
inductive Liability where
  | contributions
  | fixedExtra (cents : Nat)
  | unlimited

/-- Art. 14(2). The member's ceiling, not the ERIC's own debt. A fixed increase must
be positive. None denotes unlimited liability. -/
def ceiling (contribution : Nat) : Liability → Option Nat
  | .contributions => some contribution
  | .fixedExtra extra => some (contribution + extra)
  | .unlimited => none

/-- Art. 14(2) and (3). The insurance input covers the specific risks of construction
and operation. An unlimited regime has no insurance duty under this paragraph. -/
def liabilityComplies (regime : Liability) (insured : Bool) : Bool :=
  match regime with
  | .contributions => insured
  | .fixedExtra extra => decide (0 < extra) && insured
  | .unlimited => true

/-- Art. 14(2) and (3). No finite increase in the cap dispenses with insurance. -/
theorem only_unlimited_uninsured (regime : Liability) :
    liabilityComplies regime false = true ↔ regime = .unlimited := by
  cases regime <;> simp [liabilityComplies]

/-- Art. 16(2) and (3). Apply once to the assembly decision and again to closure.
Compliance with the outer limit alone does not establish absence of undue delay. -/
def windingNotice (hol : List Date) (event notified : Date) (withoutUndueDelay : Bool) : Bool :=
  withoutUndueDelay && decide (event ≤ notified ∧ notified.toDays ≤ tenDayLimit hol event)

/-- Art. 17(1). The annual report is approved by the assembly and transmitted to the
Commission and relevant public authorities within six months of year end. Public access
is required independently of this deadline. -/
def reportingLimit (hol : List Date) (yearEnd : Date) : Nat :=
  periodEnd hol yearEnd (.months 6)

/-- Art. 17(1). Test a completed report, with the required scientific, operational and
financial content, at day granularity. Transmission dates cover all relevant recipients. -/
def reportComplies (hol : List Date) (yearEnd approval commission authorities : Date)
    (requiredContent publicAccess : Bool) : Bool :=
  requiredContent && publicAccess &&
    decide (yearEnd ≤ approval ∧ approval ≤ commission ∧ approval ≤ authorities ∧
      commission.toDays ≤ reportingLimit hol yearEnd ∧
      authorities.toDays ≤ reportingLimit hol yearEnd)

/-- Art. 21. Publication was in OJ L 206 of 8 August 2009. -/
def inForce : Date := OfficialJournal.entryIntoForce ⟨2009, 8, 8⟩ (some .twentiethDay)

/-- Art. 9(2) and (3), Regulation 1261/2013, Art. 2. Publication was in OJ L 326
of 6 December 2013. The old three-Member-State rule is outside the model. -/
def reformInForce : Date := OfficialJournal.entryIntoForce ⟨2013, 12, 6⟩ (some .twentiethDay)

end EuLaw.Programmes.ERIC
