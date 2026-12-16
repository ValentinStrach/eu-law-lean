import EuLawLean.Time.Reg1182_71

/-!
# Directive 94/22/EC: authorizations for the prospection, exploration and production of hydrocarbons

Directive 94/22/EC of the European Parliament and of the Council of 30 May 1994 on the conditions
for granting and using authorizations for the prospection, exploration and production of
hydrocarbons (OJ L 164, 30.6.1994, p. 3), ELI `http://data.europa.eu/eli/dir/1994/22/oj`.

Version used: consolidated text 01994L0022-20181224 (CELLAR). The only amending act recorded by
CELLAR is Regulation (EU) 2018/1999 on the Governance of the Energy Union (OJ L 328, 21.12.2018,
p. 1), already included in that consolidation: it deleted Art. 8(2) and Art. 9 (reporting), which
the consolidated text shows as deleted. No later amending act is recorded. Pending proposals were
not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: an authorization confers the exclusive right to prospect, explore or produce in a
  geographical area, on the entity's own behalf and at its own risk, for one or several activities.
* Art. 2(1): Member States determine the areas made available; Art. 2(2): no discrimination
  between entities, but refusal on grounds of national security is allowed for entities
  effectively controlled by third countries or third-country nationals.
* Art. 3(2)(a): notice published in the Official Journal at least 90 days before the closing date;
  Art. 3(2)(b): after an application, other entities have at least 90 days after publication.
  Notices state the type of authorization, the areas and the proposed date or time limit for the
  grant, and any preference for single natural or legal persons.
* Art. 3(3): no procedure for areas available on a permanent basis, after an unsuccessful
  procedure, or relinquished, once a notice of the available areas has been published (first
  notice within three months of adoption); Art. 3(4): contiguous areas; Art. 3(5): acts that are
  not a grant; Art. 3(6): refusal to grant, without discrimination.
* Art. 4: size of the area (best possible exercise, objective criteria published before
  applications under Art. 3(2)), duration not exceeding the period necessary, prolongation,
  no retention of exclusive rights beyond what is necessary.
* Art. 5: criteria in all cases technical and financial capability and the proposed way of
  working; price where the authorization is put up for sale; other objective criteria to separate
  equal applications; criteria published in the Official Journal before the submission period
  starts; conditions available, changes notified, non-discrimination, reasons on request.
* Art. 6: conditions justified exclusively by proper performance, the Art. 6(2) grounds (ten
  grounds) or a financial contribution or a contribution in hydrocarbons; State participation
  limits (no information or vote on procurement sources, no majority with public entities).
* Art. 7: single-entity reservations abolished before 1 January 1997.
* Art. 8: reciprocity; the Council may, by qualified majority, authorize the refusal of an
  authorization to an entity controlled by the third country concerned or its nationals.
* Art. 10: competent authorities notified by 1 May 1995. Art. 11: applies to authorizations
  granted from the date of Art. 14 (1 July 1995). Art. 13: Danish areas relinquished on
  8 July 2012 (authorization of 8 July 1962), new authorizations before 31 December 2012 exempt
  from Arts. 3 and 5. Art. 15: in force on the day of publication (30 June 1994).

## Case law (operative parts read on CELLAR in this run)

* C-364/18 Eni and Shell Italia (7 November 2019): Art. 6(1), read with the sixth recital, does
  not preclude royalties calculated with an index based on medium and long term prices of oil and
  other fuels rather than the short-term gas market price (`royaltyCondition`).
* C-110/20 Regione Puglia (13 January 2022): the Directive does not preclude a national upper
  limit per exploration permit that does not prohibit several permits for adjacent areas to the
  same operator, provided this ensures the best possible exercise of the activity and the
  objectives of the Directive; the cumulative effect must be assessed in the EIA
  (`adjacentPermitsCompatible`).

## Corrections to the brief

* The national security refusal for entities controlled by third countries is Art. 2(2), second
  subparagraph, not Art. 8. Art. 8(3) and (4) are the reciprocity mechanism, in which the Council
  authorizes a refusal by qualified majority on a Commission proposal.

## Assumptions

* "At least 90 days before the closing date" and "at least 90 days after the date of
  publication" are read alike: the day of publication is not counted (Reg. 1182/71 Art. 3(1)),
  so the closing date must be at least the 90th day after publication. A stricter variant that
  also moves the end of the period to a working day (Reg. 1182/71 Art. 3(4)) is provided
  separately (`Notice.periodOkWorking`); the main rule does not use it.
* "Until after the publication of the relevant notice" (Art. 3(3)): an application may be
  considered from the day after the notice is published.
* "Before the start of the period for submission" (Art. 5(1)): publication on the day the period
  opens is accepted, as criteria are often published in the notice itself.
* Art. 5(1)(c) "where applicable": price is a criterion exactly when the authorization is put up
  for sale.
* "Majority voting right" (Art. 6(3)): more than half of the votes, so a combined share of
  exactly 50 % is allowed.
* Assessments of fact (the area justified by the best possible exercise, the necessary duration,
  geological justification, "sufficient time", non-discriminatory application) are inputs.
* A royalty is treated as a "financial contribution" under Art. 6(1); C-364/18 does not decide
  the choice of index.

## Not modelled

Art. 12 (amendment of Directive 90/531/EEC, spent), Art. 16 (addressees), the content of the
Art. 8(1) information and the Council negotiating mandate procedure beyond its trigger.
-/

namespace EuLaw.Energy.Hydrocarbons

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates -/

/-- Adoption of the Directive (30 May 1994); Art. 3(3), second subparagraph, counts three months
    from it. -/
def adoption : Date := ⟨1994, 5, 30⟩

/-- Art. 15: entry into force on the day of publication in the Official Journal (OJ L 164,
    30.6.1994). -/
def entryIntoForce : Date := ⟨1994, 6, 30⟩

/-- Art. 10: Member States notify the competent authorities to the Commission no later than
    1 May 1995. -/
def competentAuthoritiesDeadline : Date := ⟨1995, 5, 1⟩

/-- Art. 14: transposition by 1 July 1995; Art. 11: the Directive applies to authorizations granted
    from that date. -/
def transposition : Date := ⟨1995, 7, 1⟩

/-- Art. 7: single-entity reservations must be abolished before 1 January 1997. -/
def reservationAbolition : Date := ⟨1997, 1, 1⟩

/-- Art. 3(3), second subparagraph: last day of the three months from adoption for the first notice
    of the areas available without a procedure (Reg. 1182/71 Art. 3(2)(c), no working-day shift). -/
def openAreasNoticeDeadline : Date := adoption.addMonths 3

/-- Art. 13: day on which the Danish areas were relinquished (8 July 2012). -/
def danishRelinquishment : Date := ⟨2012, 7, 8⟩

/-- Art. 13: date of the expiring Danish authorization (8 July 1962). -/
def danishOriginalAuthorization : Date := ⟨1962, 7, 8⟩

/-- Art. 13: the new Danish authorizations must be granted before 31 December 2012. -/
def danishGrantDeadline : Date := ⟨2012, 12, 31⟩

/-! ## Art. 1: definitions -/

/-- Art. 1(3): the three activities an authorization may cover, separately or together. -/
inductive Activity where
  | prospection
  | exploration
  | production
  deriving DecidableEq, Repr

/-- Art. 1(3): an instrument by which the competent authorities entitle an entity to an exclusive
    right in a geographical area, on its own behalf and at its own risk. -/
structure Instrument where
  activities : List Activity
  exclusive : Bool
  ownBehalfAndRisk : Bool
  deriving Repr

/-- Art. 1(3): the instrument is an "authorization" if it confers an exclusive right for at least
    one activity, on the entity's own behalf and at its own risk. -/
def Instrument.isAuthorization (i : Instrument) : Bool :=
  !i.activities.isEmpty && i.exclusive && i.ownBehalfAndRisk

/-- Art. 1(2): an entity (natural or legal person or group). `controlledBy` is the third country
    whose State or nationals effectively control it (Arts. 2(2) and 8(4)); `publicEntity` marks a
    public undertaking (Art. 1(4)); `singlePerson` a single natural or legal person (Art. 3(2)). -/
structure Entity where
  name : String
  controlledBy : Option String
  publicEntity : Bool
  singlePerson : Bool
  deriving Repr

/-! ## Arts. 2, 3(6) and 8: access and refusal -/

/-- Grounds on which a Member State refuses access or an authorization to an entity:
    national security (Art. 2(2), second subparagraph), a Council authorization under the
    reciprocity mechanism (Art. 8(4)), a refusal to grant at all (Art. 3(6)), or a targeted refusal
    on any other ground. -/
inductive Refusal where
  /-- Art. 2(2), second subparagraph. -/
  | nationalSecurity
  /-- Art. 8(4); `barredByAgreement` records an international obligation (Art. 8(5)). -/
  | reciprocity (barredByAgreement : Bool)
  /-- Art. 3(6): no authorization is granted; `appliesToAll` if no entity is favoured. -/
  | noAward (appliesToAll : Bool)
  /-- Any other refusal aimed at one entity. -/
  | other
  deriving Repr

/-- Arts. 2(1), 2(2), 3(6) and 8(4), (5): whether a refusal is lawful. If the area was not made
    available, Art. 2(1) leaves the Member State free. `councilAuthorized` lists the third countries
    for which the Council authorized this Member State to refuse (Art. 8(4)). -/
def refusalLawful (areaAvailable : Bool) (councilAuthorized : List String) (e : Entity) :
    Refusal → Bool
  | .nationalSecurity => !areaAvailable || e.controlledBy.isSome
  | .reciprocity barred =>
      !areaAvailable || (!barred && match e.controlledBy with
        | some c => councilAuthorized.contains c
        | none => false)
  | .noAward all => !areaAvailable || all
  | .other => !areaAvailable

/-- Art. 2(2): an entity not controlled by third countries or their nationals cannot be refused
    on national security or reciprocity grounds once the area is available. -/
theorem eu_entity_not_refused (cs : List String) (e : Entity) (h : e.controlledBy = none)
    (b : Bool) :
    refusalLawful true cs e .nationalSecurity = false ∧
      refusalLawful true cs e (.reciprocity b) = false := by
  simp [refusalLawful, h]

/-- Art. 8(4): without a Council authorization, the reciprocity refusal is unlawful even for a
    controlled entity. -/
theorem reciprocity_needs_council (e : Entity) (c : String) (h : e.controlledBy = some c) :
    refusalLawful true [] e (.reciprocity false) = false := by
  simp [refusalLawful, h]

/-- Art. 2(1): if the Member State has not made the area available, every refusal is lawful. -/
theorem area_not_available (cs : List String) (e : Entity) (r : Refusal) :
    refusalLawful false cs e r = true := by
  cases r <;> simp [refusalLawful]

/-- Art. 2(2), first subparagraph: once an area is available, a targeted refusal on another ground
    is unlawful. -/
theorem other_refusal_unlawful (cs : List String) (e : Entity) :
    refusalLawful true cs e .other = false := rfl

/-! ## Art. 3: granting procedure -/

/-- Art. 3(2)(a) and (b): who initiates the procedure. -/
inductive Initiative where
  /-- Art. 3(2)(a): the competent authorities. -/
  | authority
  /-- Art. 3(2)(b): an application by an entity. -/
  | application
  deriving DecidableEq, Repr

/-- Art. 3(2): a notice inviting applications published in the Official Journal. -/
structure Notice where
  initiative : Initiative
  published : Date
  closing : Date
  statesType : Bool
  statesAreas : Bool
  statesGrantDate : Bool
  singlePersonPreference : Bool
  statesPreference : Bool
  deriving Repr

/-- Art. 3(2)(a) and (b): the minimum period of 90 days. -/
def minimumPeriodDays : Nat := 90

/-- Art. 3(2)(a) and (b): the notice leaves at least 90 days, not counting the day of publication
    (Reg. 1182/71 Art. 3(1)). -/
def Notice.periodOk (n : Notice) : Bool :=
  decide (Period.lastDay n.published (.days minimumPeriodDays) ≤ n.closing.toDays)

/-- Art. 3(2), second and third subparagraphs: content of the notice. -/
def Notice.contentOk (n : Notice) : Bool :=
  n.statesType && n.statesAreas && n.statesGrantDate &&
    (!n.singlePersonPreference || n.statesPreference)

/-- Art. 3(2): a notice that complies with the period and the content rules. -/
def Notice.compliant (n : Notice) : Bool := n.periodOk && n.contentOk

/-- Art. 3(2)(a): the earliest closing date for a notice published on `p`. -/
def earliestClosing (p : Date) : Date := p.addDays minimumPeriodDays

/-- Stricter reading of Art. 3(2) (see Assumptions): the 90-day period ends on a working day
    under Reg. 1182/71 Art. 3(4) before applications may close. -/
def Notice.periodOkWorking (hol : List Date) (n : Notice) : Bool :=
  decide (periodEnd hol n.published (.days minimumPeriodDays) ≤ n.closing.toDays)

/-- Art. 3(2)(a) and (b): the period rule in day numbers. -/
theorem periodOk_iff (n : Notice) :
    n.periodOk = true ↔ n.published.toDays + 90 ≤ n.closing.toDays := by
  unfold Notice.periodOk
  simp only [Period.lastDay, minimumPeriodDays]
  exact decide_eq_true_iff

/-- Helper for Art. 3(2)(a): the earliest closing date lies 90 days after publication. -/
theorem earliestClosing_toDays (p : Date) : (earliestClosing p).toDays = p.toDays + 90 := by
  unfold earliestClosing Date.addDays
  exact (Date.ofDays_spec _).2

/-- Art. 3(2)(a): the period is respected exactly when the closing date is not before
    `earliestClosing`. -/
theorem periodOk_iff_earliest (n : Notice) :
    n.periodOk = true ↔ earliestClosing n.published ≤ n.closing := by
  rw [periodOk_iff]
  show _ ↔ (earliestClosing n.published).toDays ≤ n.closing.toDays
  rw [earliestClosing_toDays]

/-- Art. 3(2)(a) and (b): both initiatives are subject to the same 90-day period. -/
theorem periodOk_initiative (n : Notice) (i : Initiative) :
    ({ n with initiative := i } : Notice).periodOk = n.periodOk := rfl

/-- Art. 3(2): a later closing date keeps a compliant period compliant. -/
theorem periodOk_mono_closing (n : Notice) (c : Date) (h : n.closing ≤ c)
    (hok : n.periodOk = true) : ({ n with closing := c } : Notice).periodOk = true := by
  have h' : n.closing.toDays ≤ c.toDays := h
  rw [periodOk_iff] at hok ⊢
  simp only
  omega

/-- Art. 3(2): an earlier publication keeps a compliant period compliant. -/
theorem periodOk_mono_published (n : Notice) (p : Date) (h : p ≤ n.published)
    (hok : n.periodOk = true) : ({ n with published := p } : Notice).periodOk = true := by
  have h' : p.toDays ≤ n.published.toDays := h
  rw [periodOk_iff] at hok ⊢
  simp only
  omega

/-- Art. 3(2) with Reg. 1182/71 Art. 3(4): the stricter working-day reading implies the main one. -/
theorem periodOkWorking_imp (hol : List Date) (n : Notice) (h : n.periodOkWorking hol = true) :
    n.periodOk = true := by
  have hl := lastDay_le_periodEnd hol n.published (.days minimumPeriodDays)
  simp only [Notice.periodOkWorking, decide_eq_true_eq] at h
  simp only [Notice.periodOk, decide_eq_true_eq]
  omega

/-- Art. 3(3)(a) to (c): grounds for granting without a procedure. -/
inductive OpenAreaGround where
  /-- Art. 3(3)(a): area available on a permanent basis. -/
  | permanent
  /-- Art. 3(3)(b): previous Art. 3(2) procedure without a grant. -/
  | previousProcedureUnsuccessful
  /-- Art. 3(3)(c): area relinquished by an entity. -/
  | relinquished
  deriving DecidableEq, Repr

/-- Art. 3(3): a grant without procedure, with the date of the notice of available areas (if any)
    and the day on which the application is considered. -/
structure OpenAreaGrant where
  ground : OpenAreaGround
  areasNotice : Option Date
  applicationConsidered : Date
  deriving Repr

/-- Art. 3(3), second subparagraph: no application can be considered until after the publication
    of the notice of available areas. -/
def OpenAreaGrant.ok (o : OpenAreaGrant) : Bool :=
  match o.areasNotice with
  | some d => decide (d < o.applicationConsidered)
  | none => false

/-- Art. 3(4): grant of a contiguous area to the holder of the neighbouring authorization. -/
structure ContiguousGrant where
  geologicalOrProductionJustification : Bool
  applicantHoldsContiguousArea : Bool
  otherContiguousHoldersMayApplyInTime : Bool
  deriving Repr

/-- Art. 3(4): the conditions for leaving Art. 3(1) aside. -/
def ContiguousGrant.ok (c : ContiguousGrant) : Bool :=
  c.geologicalOrProductionJustification && c.applicantHoldsContiguousArea &&
    c.otherContiguousHoldersMayApplyInTime

/-- Art. 3(5)(a) to (c): acts that are not the grant of an authorization. -/
inductive NotAGrant where
  /-- Art. 3(5)(a): change of name or ownership of the holder. -/
  | changeOfNameOrOwnership
  /-- Art. 3(5)(a): change in the composition of the holder. -/
  | changeOfComposition
  /-- Art. 3(5)(a): transfer of an authorization. -/
  | transfer
  /-- Art. 3(5)(b): grant implied by another authorization held. -/
  | impliedRight
  /-- Art. 3(5)(c): commencement, interruption, prolongation or cessation within an authorization. -/
  | decisionWithinAuthorization
  deriving DecidableEq, Repr

/-- A grant of an authorization with the routes that may justify it under Art. 3, the Art. 3(5)
    characterisation, the temporal scope (Art. 11) and the Danish exemption (Art. 13). -/
structure Grant where
  date : Date
  isDenmark : Bool
  notAGrant : Option NotAGrant
  notice : Option Notice
  openArea : Option OpenAreaGrant
  contiguous : Option ContiguousGrant
  danishRelinquishedArea : Bool
  objectiveNonDiscriminatory : Bool
  deriving Repr

/-- Art. 11 with Art. 14: the Directive applies to authorizations granted from 1 July 1995. -/
def inTemporalScope (d : Date) : Bool := decide (transposition ≤ d)

/-- Art. 13: new Danish authorizations granted before 31 December 2012 for the areas relinquished
    on 8 July 2012 are outside Arts. 3 and 5, but must follow objective and non-discriminatory
    principles. -/
def art13Exempt (g : Grant) : Bool :=
  g.isDenmark && g.danishRelinquishedArea && decide (g.date < danishGrantDeadline) &&
    g.objectiveNonDiscriminatory

/-- Helper for Art. 3(3): an optional open-area route that is valid. -/
def openAreaOk : Option OpenAreaGrant → Bool
  | some o => o.ok
  | none => false

/-- Helper for Art. 3(4): an optional contiguous-area route that is valid. -/
def contiguousOk : Option ContiguousGrant → Bool
  | some c => c.ok
  | none => false

/-- Arts. 3(3), 3(4), 3(5), 11 and 13: an exception to the Art. 3(2) procedure applies. -/
def exceptionApplies (g : Grant) : Bool :=
  !inTemporalScope g.date || g.notAGrant.isSome || openAreaOk g.openArea ||
    contiguousOk g.contiguous || art13Exempt g

/-- Art. 3(1) and (2): the grant follows a compliant notice procedure, or an exception applies. -/
def art3Compliant (g : Grant) : Bool :=
  exceptionApplies g ||
    match g.notice with
    | some n => n.compliant
    | none => false

/-- Art. 3(2)(a) and (b): an invitation published fewer than 90 days before the closing date makes
    the grant non-compliant unless an exception of Arts. 3(3) to 3(5), 11 or 13 applies. -/
theorem short_notice_noncompliant (g : Grant) (n : Notice) (hn : g.notice = some n)
    (hshort : n.closing.toDays < n.published.toDays + 90) (hx : exceptionApplies g = false) :
    art3Compliant g = false := by
  have hp : n.periodOk = false := by
    rw [Bool.eq_false_iff]
    intro h
    rw [periodOk_iff] at h
    omega
  simp [art3Compliant, hx, hn, Notice.compliant, hp]

/-- Art. 3(2): with no exception, compliance is exactly a compliant notice. -/
theorem art3Compliant_iff (g : Grant) (hx : exceptionApplies g = false) :
    art3Compliant g = true ↔ ∃ n, g.notice = some n ∧ n.compliant = true := by
  unfold art3Compliant
  rw [hx]
  cases h : g.notice with
  | none => simp
  | some n => simp

/-- Arts. 3(3) to 3(5), 11 and 13: when an exception applies, the notice is irrelevant. -/
theorem exception_saves (g : Grant) (hx : exceptionApplies g = true) :
    art3Compliant g = true := by
  simp [art3Compliant, hx]

/-- Art. 11: a grant before 1 July 1995 is outside the Directive. -/
theorem before_scope_exempt (g : Grant) (h : g.date.toDays < transposition.toDays) :
    exceptionApplies g = true := by
  have : inTemporalScope g.date = false := by
    simp only [inTemporalScope, decide_eq_false_iff_not]
    exact Nat.not_le.mpr h
  simp [exceptionApplies, this]

/-- Art. 3(1): with no notice and no exception, a grant is not compliant. -/
theorem no_procedure_noncompliant (g : Grant) (hn : g.notice = none)
    (hx : exceptionApplies g = false) : art3Compliant g = false := by
  simp [art3Compliant, hx, hn]

/-! ## Art. 4: size of areas and duration -/

/-- Art. 4: facts on the area and duration of an authorization (areas in km², periods in
    months). -/
structure AreaAndDuration where
  priorGeometricDivision : Bool
  areaKm2 : Nat
  justifiedAreaKm2 : Nat
  viaNotice : Bool
  objectiveCriteriaPublished : Bool
  durationMonths : Nat
  necessaryMonths : Nat
  exclusiveRetentionMonths : Nat
  deriving Repr

/-- Art. 4(a): unless the territory is divided geometrically, the area does not exceed the area
    justified by the best possible exercise; under Art. 3(2), objective criteria are published
    before applications. -/
def art4aOk (a : AreaAndDuration) : Bool :=
  a.priorGeometricDivision ||
    (decide (a.areaKm2 ≤ a.justifiedAreaKm2) && (!a.viaNotice || a.objectiveCriteriaPublished))

/-- Art. 4(b): the duration does not exceed the period necessary for the activities. -/
def art4bOk (a : AreaAndDuration) : Bool := decide (a.durationMonths ≤ a.necessaryMonths)

/-- Art. 4(c): exclusive rights are not retained longer than necessary. -/
def art4cOk (a : AreaAndDuration) : Bool := decide (a.exclusiveRetentionMonths ≤ a.necessaryMonths)

/-- Art. 4: all three conditions. -/
def art4Ok (a : AreaAndDuration) : Bool := art4aOk a && art4bOk a && art4cOk a

/-- Art. 4(b), second sentence: prolongation if the stipulated duration is insufficient and the
    activity was performed in accordance with the authorization. -/
def prolongationAllowed (stipulatedInsufficient performedInAccordance : Bool) : Bool :=
  stipulatedInsufficient && performedInAccordance

/-- Art. 4(b): shortening the duration keeps it within the necessary period. -/
theorem art4b_mono (a : AreaAndDuration) (d : Nat) (h : d ≤ a.durationMonths)
    (hok : art4bOk a = true) : art4bOk { a with durationMonths := d } = true := by
  simp only [art4bOk, decide_eq_true_eq] at hok ⊢
  omega

/-- Art. 4(a): with a prior geometric division, the size test does not apply. -/
theorem art4a_geometric (a : AreaAndDuration) (h : a.priorGeometricDivision = true) :
    art4aOk a = true := by
  simp [art4aOk, h]

/-- C-110/20, operative part: a national cap per exploration permit (`capKm2`) is compatible with
    the Directive although several permits for adjacent areas go to the same operator, provided
    this ensures the best possible exercise of the activity and the Directive's objectives. -/
def adjacentPermitsCompatible (capKm2 : Nat) (areasKm2 : List Nat)
    (bestPossibleExercise objectivesAchieved : Bool) : Bool :=
  areasKm2.all (fun x => decide (x ≤ capKm2)) && bestPossibleExercise && objectivesAchieved

/-- C-110/20, operative part: the EIA must assess the cumulative effect of the projects presented
    by the same operator in several applications likely to have significant effects. -/
def cumulativeEIARequired (areasKm2 : List Nat) (significantEffects : Bool) : Bool :=
  decide (2 ≤ areasKm2.length) && significantEffects

/-- C-110/20 (counterexample to an aggregate cap): four adjacent permits of 749 km² each comply
    with a 750 km² cap per permit while their total exceeds it. -/
theorem adjacent_total_may_exceed_cap :
    adjacentPermitsCompatible 750 [749, 749, 749, 749] true true = true ∧
      750 < [749, 749, 749, 749].foldl (· + ·) 0 := by
  decide

/-! ## Art. 5: selection criteria and procedure -/

/-- Art. 5(1): criteria used in a procedure. `discriminatory` stands for any criterion that is not
    objective and non-discriminatory (Art. 5(4)). -/
inductive Criterion where
  /-- Art. 5(1)(a). -/
  | technicalFinancialCapability
  /-- Art. 5(1)(b): how the entity proposes to prospect, explore or produce. -/
  | workProgramme
  /-- Art. 5(1)(c). -/
  | price
  /-- Art. 5(1)(d): other objective criteria between applications of equal merit. -/
  | tieBreak
  /-- Art. 5(1), second subparagraph: lack of efficiency and responsibility in previous
      authorizations. -/
  | pastPerformance
  /-- Art. 5(4): a discriminatory criterion. -/
  | discriminatory
  deriving DecidableEq, Repr

/-- Art. 5(1): the selection rules of a procedure. -/
structure SelectionRules where
  criteria : List Criterion
  putUpForSale : Bool
  criteriaPublished : Option Date
  submissionOpens : Date
  deriving Repr

/-- Art. 5(1) and (4): criteria (a) and (b) in all cases, price exactly when the authorization is
    put up for sale, no discriminatory criterion, and publication in the Official Journal no later
    than the opening of the submission period. -/
def SelectionRules.ok (r : SelectionRules) : Bool :=
  r.criteria.contains .technicalFinancialCapability && r.criteria.contains .workProgramme &&
    (r.criteria.contains .price == r.putUpForSale) && !r.criteria.contains .discriminatory &&
    match r.criteriaPublished with
    | some d => decide (d ≤ r.submissionOpens)
    | none => false

/-- Art. 5(1)(a): rules without the technical and financial capability criterion fail. -/
theorem capability_required (r : SelectionRules)
    (h : r.criteria.contains .technicalFinancialCapability = false) : r.ok = false := by
  simp only [SelectionRules.ok, h, Bool.false_and]

/-- Art. 5(1), last subparagraph: unpublished criteria fail. -/
theorem publication_required (r : SelectionRules) (h : r.criteriaPublished = none) :
    r.ok = false := by
  simp [SelectionRules.ok, h]

/-- Art. 5(1): an application evaluated under criteria (a) to (c) (`merit`) and, for equal merit,
    under criterion (d) (`tieBreak`). -/
structure Bid where
  id : Nat
  merit : Nat
  tieBreak : Nat
  deriving Repr

/-- Helper for Art. 5(1): the best merit among the applications. -/
def bestMerit : List Bid → Nat
  | [] => 0
  | b :: bs => max b.merit (bestMerit bs)

/-- Art. 5(1)(d): the applications of equal best merit. -/
def topBids (bids : List Bid) : List Bid := bids.filter (fun b => b.merit == bestMerit bids)

/-- Art. 5(1)(d): other criteria are used only if two or more applications have equal merit. -/
def tieBreakUsed (bids : List Bid) : Bool := decide (2 ≤ (topBids bids).length)

/-- Helper for Art. 5(1): no application exceeds the best merit. -/
theorem le_bestMerit : ∀ {bids : List Bid} {b : Bid}, b ∈ bids → b.merit ≤ bestMerit bids
  | x :: xs, b, h => by
    rcases List.mem_cons.mp h with h | h
    · subst h
      simp only [bestMerit]
      omega
    · have := le_bestMerit h
      simp only [bestMerit]
      omega

/-- Art. 5(1)(d): every top application has merit at least that of every application. -/
theorem topBids_maximal {bids : List Bid} {t b : Bid} (ht : t ∈ topBids bids) (hb : b ∈ bids) :
    b.merit ≤ t.merit := by
  simp only [topBids, List.mem_filter, beq_iff_eq] at ht
  rw [ht.2]
  exact le_bestMerit hb

/-- Art. 5(2) to (5): conduct of the procedure. `conditionsFrom` is the day from which the
    conditions are available, `atAllTimes` whether they were available throughout. -/
structure Conduct where
  authorityInitiative : Bool
  atAllTimes : Bool
  conditionsFrom : Date
  applicationsOpen : Date
  changesNotified : Bool
  appliedNonDiscriminatorily : Bool
  reasonsOnRequest : Bool
  deriving Repr

/-- Art. 5(2): conditions available at all times, or, under Art. 3(2)(a), from the day
    applications may be submitted. -/
def Conduct.conditionsOk (c : Conduct) : Bool :=
  c.atAllTimes || (c.authorityInitiative && decide (c.conditionsFrom ≤ c.applicationsOpen))

/-- Art. 5(2) to (5): all procedural duties. -/
def Conduct.ok (c : Conduct) : Bool :=
  c.conditionsOk && c.changesNotified && c.appliedNonDiscriminatorily && c.reasonsOnRequest

/-- Art. 5(2): the later availability is allowed only in the Art. 3(2)(a) case. -/
theorem late_conditions_only_authority (c : Conduct) (h1 : c.atAllTimes = false)
    (h2 : c.authorityInitiative = false) : c.conditionsOk = false := by
  simp [Conduct.conditionsOk, h1, h2]

/-! ## Art. 6: conditions and State participation -/

/-- Art. 6(2): the public interest grounds for conditions and requirements. -/
inductive PublicInterest where
  | nationalSecurity
  | publicSafety
  | publicHealth
  | transportSecurity
  | environment
  | biologicalResources
  | nationalTreasures
  | installationAndWorkerSafety
  | resourceManagement
  | taxRevenue
  deriving DecidableEq, Repr

/-- Art. 6(2): the list of grounds (ten). -/
def publicInterestGrounds : List PublicInterest :=
  [.nationalSecurity, .publicSafety, .publicHealth, .transportSecurity, .environment,
   .biologicalResources, .nationalTreasures, .installationAndWorkerSafety, .resourceManagement,
   .taxRevenue]

/-- Art. 6(1): what a condition or requirement is justified by. -/
inductive Justification where
  /-- Proper performance of the activities in the area. -/
  | properPerformance
  /-- Art. 6(2). -/
  | publicInterest (g : PublicInterest)
  /-- Payment of a financial contribution. -/
  | financialContribution
  /-- A contribution in hydrocarbons. -/
  | hydrocarbonContribution
  /-- Anything else. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): a condition with its justification; `withinExtent` records that an
    Art. 6(2) condition goes no further than the ground justifies. -/
structure Condition where
  justification : Justification
  withinExtent : Bool
  deriving Repr

/-- Art. 6(1): conditions are justified exclusively by the listed grounds; Art. 6(2) conditions
    only to the extent justified. -/
def Condition.ok (c : Condition) : Bool :=
  match c.justification with
  | .properPerformance | .financialContribution | .hydrocarbonContribution => true
  | .publicInterest _ => c.withinExtent
  | .unrelated => false

/-- Art. 6(1): an unrelated condition is never justified. -/
theorem unrelated_condition (b : Bool) : ({ justification := .unrelated, withinExtent := b } :
    Condition).ok = false := rfl

/-- C-364/18: indices for the royalty on natural gas extraction. -/
inductive RoyaltyIndex where
  /-- Medium and long term prices of oil and other fuels. -/
  | oilAndFuelsMediumLongTerm
  /-- Short-term market price of natural gas. -/
  | gasShortTermMarket
  deriving DecidableEq, Repr

/-- Art. 6(1), C-364/18: a royalty is a financial contribution, whatever the index. -/
def royaltyCondition (_i : RoyaltyIndex) : Condition :=
  { justification := .financialContribution, withinExtent := true }

/-- C-364/18, operative part: Art. 6(1) does not preclude an oil-indexed royalty. -/
theorem royalty_index_not_precluded (i : RoyaltyIndex) : (royaltyCondition i).ok = true := rfl

/-- Art. 6(3): State participation in the activities. `combinedVotingBp` is the voting share of
    the State or its legal person together with public entities, in basis points. -/
structure StateParticipation where
  receivesProcurementInfo : Bool
  votesOnProcurement : Bool
  combinedVotingBp : Nat
  votesTransparentObjective : Bool
  preventsCommercialManagement : Bool
  deriving Repr

/-- Art. 6(3), second subparagraph: no information or vote on procurement sources, no majority with
    public entities, transparent objective votes, commercial management preserved. -/
def StateParticipation.ok (s : StateParticipation) : Bool :=
  !s.receivesProcurementInfo && !s.votesOnProcurement && decide (s.combinedVotingBp ≤ 5000) &&
    s.votesTransparentObjective && !s.preventsCommercialManagement

/-- Art. 6(3): a majority voting right is never allowed. -/
theorem majority_forbidden (s : StateParticipation) (h : 5000 < s.combinedVotingBp) :
    s.ok = false := by
  have : decide (s.combinedVotingBp ≤ 5000) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [StateParticipation.ok, this]

/-- Art. 6(3), third subparagraph: subjects on which the State may oppose a decision. -/
inductive DecisionTopic where
  | depletionPolicy
  | stateFinancialInterests
  | investment
  | procurement
  | other
  deriving DecidableEq, Repr

/-- Art. 6(3), third and fourth subparagraphs: opposition to a decision that breaches the
    authorization's conditions on depletion policy or the State's financial interests, exercised
    without discrimination. -/
def oppositionAllowed (t : DecisionTopic) (breachesConditions nonDiscriminatory : Bool) : Bool :=
  (t == .depletionPolicy || t == .stateFinancialInterests) && breachesConditions && nonDiscriminatory

/-- Art. 6(3), fourth subparagraph: a manager of the State's participation that also holds
    authorizations keeps separate accounts and no information flows to its holding part. -/
def separationOk (managerAlsoHolds separateAccounts noInformationFlow : Bool) : Bool :=
  !managerAlsoHolds || (separateAccounts && noInformationFlow)

/-- Art. 6(4): information on procurement sources may be required only at the request of the
    competent authorities and for the objectives of Art. 36 of the Treaty. -/
def procurementInfoDemandLawful (atAuthorityRequest art36Objective : Bool) : Bool :=
  atAuthorityRequest && art36Objective

/-! ## Arts. 7 and 8 -/

/-- Art. 7: general provisions reserving to a single entity the right to obtain authorizations in
    an area are allowed only before 1 January 1997. -/
def singleEntityReservationAllowed (d : Date) : Bool := decide (d < reservationAbolition)

/-- Art. 8(3): the Commission may propose a negotiating mandate when a third country does not grant
    comparable treatment. -/
def negotiationMandatePossible (comparableTreatment : Bool) : Bool := !comparableTreatment

/-- Art. 7: from 1 January 1997 no reservation is allowed. -/
theorem reservation_after_1997 (d : Date) (h : reservationAbolition ≤ d) :
    singleEntityReservationAllowed d = false := by
  have h' : reservationAbolition.toDays ≤ d.toDays := h
  simp only [singleEntityReservationAllowed, decide_eq_false_iff_not]
  intro hl
  have hl' : d.toDays < reservationAbolition.toDays := hl
  omega

/-! ## Non-vacuity -/

/-- A compliant Art. 3(2)(a) notice: published 1 March 2027, closing 30 May 2027 (the 90th day). -/
def sampleNotice : Notice :=
  { initiative := .authority, published := ⟨2027, 3, 1⟩, closing := ⟨2027, 5, 30⟩,
    statesType := true, statesAreas := true, statesGrantDate := true,
    singlePersonPreference := false, statesPreference := false }

/-- Arts. 3(2) and 11: a grant in 2027 after `sampleNotice`, with no exception. -/
def sampleGrant : Grant :=
  { date := ⟨2027, 9, 1⟩, isDenmark := false, notAGrant := none, notice := some sampleNotice,
    openArea := none, contiguous := none, danishRelinquishedArea := false,
    objectiveNonDiscriminatory := true }

/-- Art. 3(2): non-vacuity, a grant with no exception that is compliant. -/
theorem sample_compliant : exceptionApplies sampleGrant = false ∧ art3Compliant sampleGrant = true := by
  decide

/-! ## Completion of Arts. 1, 4 to 6 and 8, and Arts. 12 and 16 -/

/-- Art. 1(2): an entity is a natural or legal person, or a group of them, that applies for, is
    likely to apply for or holds an authorization. -/
def isEntity (applies likelyToApply holds : Bool) : Bool := applies || likelyToApply || holds

/-- Art. 1(2): a prospective applicant is already an entity. -/
theorem prospective_is_entity : isEntity false true false = true := rfl

/-- Art. 1(3): an authorization grants an exclusive right for at least one activity. -/
def authorizationWellFormed (activities : List Activity) : Bool := !activities.isEmpty

/-- Art. 4(c): exclusive rights are not retained beyond the period necessary for the proper
    performance of the authorized activities. -/
def retentionOk (heldMonths necessaryMonths : Nat) : Bool := decide (heldMonths ≤ necessaryMonths)

/-- Art. 5(3) to (5): changes notified to all interested entities, non-discriminatory
    application, and reasons given on request to an unsuccessful applicant. -/
def procedureFair (changesNotifiedToAll nonDiscriminatory reasonsOnRequest : Bool) : Bool :=
  changesNotifiedToAll && nonDiscriminatory && reasonsOnRequest

/-- Art. 5(5): an unsuccessful applicant who asks is told the reasons. -/
theorem reasons_on_request : procedureFair true true false = false := rfl

/-- Art. 6(3), last subparagraph: where the State's participation is managed by a legal person
    that also holds authorizations, separate accounts and no information flow from the managing
    part to the holding part are required. -/
def stateManagerOk (alsoHolder separateAccounts noInformationFlow : Bool) : Bool :=
  !alsoHolder || (separateAccounts && noInformationFlow)

/-- Art. 6(3): a manager that is also a holder without separate accounts breaches the rule. -/
theorem no_separate_accounts : stateManagerOk true false true = false := rfl

/-- Art. 8(1): Member States inform the Commission of general difficulties of entities in third
    countries brought to their attention, respecting commercial confidentiality. -/
def difficultyReported (generalDifficulty broughtToAttention : Bool) : Bool :=
  generalDifficulty && broughtToAttention

/-- Art. 8(5): the Article is without prejudice to the Community's international obligations;
    a refusal under Art. 8(4) is possible only on a Council authorization. -/
def refusalUnderArt8_4 (councilAuthorised controlledByThirdCountry : Bool) : Bool :=
  councilAuthorised && controlledByThirdCountry

/-- Art. 12: added Art. 3(5) of Directive 90/531/EEC: from compliance with this Directive the
    exemption conditions of Art. 3(1) are deemed satisfied for oil and gas exploitation. -/
def art3_5Applies (compliedWithDirective94_22 : Bool) : Bool := compliedWithDirective94_22

/-- Art. 16: addressed to the Member States. -/
def addressees : String := "the Member States"

end EuLaw.Energy.Hydrocarbons
