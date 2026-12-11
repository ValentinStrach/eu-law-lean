import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2005/65/EC: enhancing port security

Source: Directive 2005/65/EC of the European Parliament and of the Council of 26 October 2005 on
enhancing port security, OJ L 310, 25.11.2005, p. 28, ELI <http://data.europa.eu/eli/dir/2005/65/oj>,
CELEX 32005L0065.

Version used: the consolidated text 02005L0065-20190726, retrieved from CELLAR, which includes
Regulation (EC) No 219/2009 (OJ L 87, 31.3.2009, p. 109) and Regulation (EU) 2019/1243
(OJ L 198, 25.7.2019, p. 241). The consolidated text marks Art. 14 (now delegated acts amending
Annexes I to IV) as replaced by Regulation 2019/1243, Arts. 14a and 14b as inserted by it, and
Art. 15 as deleted by it. CELLAR records no amending act later than the
consolidated version. Pending proposals were not checked against their text; none is modelled.

There is no module in `EuLawLean/Transport/` for Regulation (EC) No 725/2004 (ship and port
facility security). This module therefore takes the existence of an approved port facility
security plan under that Regulation as an input.

## Checked figures and rules

* Art. 2(1): measures observed in ports; Member States may extend them to port-related areas.
  Art. 2(2): every port in the territory of a Member State in which one or more port facilities
  covered by an approved port facility security plan under Regulation 725/2004 are situated;
  military installations in ports are excluded. Art. 2(3): boundaries defined by the Member State.
  Art. 2(4): where port facility boundaries effectively cover the port, the relevant provisions
  of Regulation 725/2004 take precedence.
* Art. 3: definitions (port, ship/port interface, port facility, focal point, port security
  authority).
* Art. 5: a port security authority for each covered port; one authority may serve several ports.
* Art. 6: port security assessment, minimum content of Annex I, may be carried out by a recognised
  security organisation, approved by the Member State (Art. 6(4)).
* Art. 7: port security plan, integrating the port facility plans (Art. 7(1)), identifying for each
  of the three security levels the procedures, measures and actions (Art. 7(2)), Annex II
  (Art. 7(3)), approved before implementation (Art. 7(5)), monitoring (Art. 7(6)) and exercises
  with Annex III (Art. 7(7)).
* Art. 8: three security levels as defined in Regulation 725/2004 (level 1 at all times, level 2
  for a period of time on heightened risk, level 3 for a limited period when an incident is
  probable or imminent); levels per port or part of a port (Art. 8(3)); communication of the
  level in force and of any change (Art. 8(4)).
* Art. 9: a port security officer approved by the Member State for each port; sharing allowed if
  appropriate; close cooperation with port facility security officers where they differ.
* Art. 10(1): assessments and plans reviewed as appropriate and at least once every five years.
  Art. 10(2): the scope of the review is that of Art. 6 or Art. 7.
* Art. 11 and Annex IV: thirteen conditions for a recognised security organisation; one that made
  or reviewed the assessment of a port may not establish or review the plan of the same port.
* Art. 12: focal point, which communicates the list of ports concerned to the Commission.
* Art. 13(1): supervision of the plans and their implementation.
* Art. 14a(2): delegation for five years from 26 July 2019, report nine months before the end,
  tacit extension unless opposed three months before the end. Art. 14a(6): objection within two
  months, extendable by two months.
* Art. 16(2): security vetting by the Member State of which the person is a national.
* Annex III: exercises at least once each calendar year, with no more than 18 months between them.
* Art. 18: transposition by 15 June 2007. Art. 19: evaluation report by 15 December 2008 and every
  five years thereafter. Art. 20: entry into force on the 20th day following publication
  (25 November 2005), i.e. 15 December 2005. Art. 21: addressed to the Member States which have
  ports as referred to in Art. 2(2).

## Case law (operative part read on CELLAR in this run)

* C-527/08 Commission v United Kingdom (judgment of 3 September 2009): by failing to adopt within
  the prescribed period the measures necessary to comply with the Directive, the United Kingdom
  failed to fulfil its obligations under Art. 18.

## Not modelled

Art. 1 (subject matter), the duty to define port boundaries (Art. 2(3)), Art. 4 (coordination with Regulation 725/2004), Art. 14 and Art. 14b
(content of delegated acts, urgency procedure), Art. 17 (penalties, no figure), the detailed
qualitative content of Annexes I and II (held as Boolean inputs), Art. 14a(3) to (5).

## Assumptions

1. Art. 10(1) imposes a review duty; it sets no expiry of a plan. "Current" below means that the
   five-year review is not overdue. The five years run from the approval or the last review and
   end on the same calendar date five years later (`Date.addMonths 60`; 29 February goes to
   28 February), the review being in time on that day.
2. Art. 10(1) "as appropriate": a review that is appropriate earlier (for instance after a change
   in threat) is an input `appropriateReviewPending`; the five-year ceiling is not a safe harbour.
3. Art. 2(2): a port is covered as soon as one facility in it has an approved plan under
   Regulation 725/2004; the exclusion of military installations applies to areas within the port,
   not to the whole port.
4. Art. 2(4): "take precedence" is read as a flag `reg725Precedes`; the Directive still applies
   to the port, but the relevant provisions of Regulation 725/2004 prevail.
5. Art. 8(2): the level matching a threat is the level whose definition describes it (normal:
   level 1, heightened risk: level 2, probable or imminent incident: level 3). The Member State
   determines the level (Art. 8(3)); `levelForThreat` is the reading of the definitions only.
6. Annex IV, last sentence: the organisations involved in an assessment or plan are recorded as
   lists of identifiers (made or reviewed); any common organisation is a conflict.
7. Annex III: the 18 months run from one exercise to the next and are computed with
   `Date.addMonths 18`; the calendar-year rule is checked for every year of a given span.
8. Art. 14a(2): the five-year periods are counted with `Date.addMonths 60` from 26 July 2019; the
   end of a period is taken as its anniversary date, and the nine-month and three-month limits
   are counted back from that date.
9. Arts. 6(2), 7(3) and 7(7) require the Annexes to be "taken into account as a minimum"; the
   Annex III frequencies (once each calendar year, at most 18 months apart) are nonetheless
   checked as binding in `exercisesCompliant`, since Annex III states them as "will be carried
   out".
10. Annex IV bars the organisation from establishing or reviewing the plan; `mayImplement` treats
   a plan so established as not implementable, a reading of the effect of the bar.
-/

namespace EuLaw.Transport.PortSecurity

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Arts. 2, 3 and 21: scope -/

/-- Art. 2(2) and Art. 3(3): a port facility within a port, and whether it is covered by an
    approved port facility security plan under Regulation (EC) No 725/2004. -/
structure PortFacility where
  /-- Art. 2(2): approved port facility security plan under Regulation 725/2004. -/
  approvedFacilityPlan : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): a port, with the facts relevant to Art. 2. -/
structure Port where
  /-- Art. 2(2): located in the territory of a Member State. -/
  inMemberState : Bool := true
  /-- Art. 2(2): the port facilities situated in the port. -/
  facilities : List PortFacility := []
  /-- Art. 2(4): the boundaries of a port facility have been defined as effectively covering
      the port. -/
  facilityCoversPort : Bool := false
  deriving Repr

/-- Art. 2(2): the Directive applies to the port. -/
def Port.covered (p : Port) : Bool :=
  p.inMemberState && p.facilities.any (fun f => f.approvedFacilityPlan)

/-- Art. 2(2): characterisation of a covered port. -/
theorem covered_iff (p : Port) :
    p.covered = true ↔
      p.inMemberState = true ∧ ∃ f ∈ p.facilities, f.approvedFacilityPlan = true := by
  simp [Port.covered, List.any_eq_true]

/-- Art. 2(2): a port without any facility with an approved plan is not covered. -/
theorem not_covered_of_no_plan (p : Port)
    (h : ∀ f ∈ p.facilities, f.approvedFacilityPlan = false) : p.covered = false := by
  cases hc : p.covered with
  | false => rfl
  | true =>
    obtain ⟨_, f, hf, ha⟩ := (covered_iff p).1 hc
    rw [h f hf] at ha
    exact absurd ha (by decide)

/-- Art. 2(2): a port outside the territory of the Member States is not covered. -/
theorem not_covered_outside (p : Port) (h : p.inMemberState = false) : p.covered = false := by
  simp [Port.covered, h]

/-- Art. 2(2): adding a port facility never takes a port out of the scope (monotonicity). -/
theorem covered_cons (p : Port) (f : PortFacility) (h : p.covered = true) :
    ({ p with facilities := f :: p.facilities } : Port).covered = true := by
  obtain ⟨h1, g, hg, ha⟩ := (covered_iff p).1 h
  exact (covered_iff _).2 ⟨h1, g, List.mem_cons_of_mem f hg, ha⟩

/-- Art. 2(1) and (2): the kinds of area of or around a port. -/
inductive AreaKind where
  /-- Art. 2(1): an area within the port boundaries. -/
  | port
  /-- Art. 2(1): a port-related area, to which a Member State may extend the measures. -/
  | portRelated
  /-- Art. 2(2): a military installation in the port. -/
  | militaryInstallation
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the measures apply to an area of a port; `extendToRelated` is the
    Member State's option for port-related areas. -/
def measuresApply (p : Port) (k : AreaKind) (extendToRelated : Bool) : Bool :=
  p.covered &&
    match k with
    | .port => true
    | .portRelated => extendToRelated
    | .militaryInstallation => false

/-- Art. 2(2): the Directive never applies to military installations in ports. -/
theorem military_excluded (p : Port) (e : Bool) :
    measuresApply p .militaryInstallation e = false := by
  simp [measuresApply]

/-- Art. 2(1): port-related areas are covered only if the Member State so chooses. -/
theorem portRelated_optional (p : Port) : measuresApply p .portRelated false = false := by
  simp [measuresApply]

/-- Art. 2(4): the relevant provisions of Regulation 725/2004 take precedence. -/
def reg725Precedes (p : Port) : Bool := p.covered && p.facilityCoversPort

/-- Art. 21: a Member State is an addressee if it has at least one port covered by Art. 2(2). -/
def addressee (ports : List Port) : Bool := ports.any Port.covered

/-- Art. 12: the list of ports concerned, as communicated by the focal point (ports are given
    with an identifier). -/
def portsConcerned (ports : List (Nat × Port)) : List Nat :=
  (ports.filter (fun x => x.2.covered)).map (·.1)

/-- Art. 12 with Art. 2(2): a port is on the list only if it is covered. -/
theorem mem_portsConcerned {ports : List (Nat × Port)} {i : Nat}
    (h : i ∈ portsConcerned ports) : ∃ p, (i, p) ∈ ports ∧ p.covered = true := by
  simp only [portsConcerned, List.mem_map, List.mem_filter] at h
  obtain ⟨⟨j, p⟩, ⟨hm, hc⟩, rfl⟩ := h
  exact ⟨p, hm, hc⟩

/-! ## Art. 8: security levels -/

/-- Art. 8(2): the three security levels, as defined in Regulation 725/2004. -/
inductive SecurityLevel where
  /-- Art. 8(2): minimum appropriate protective measures maintained at all times. -/
  | level1
  /-- Art. 8(2): additional measures for a period of time, heightened risk. -/
  | level2
  /-- Art. 8(2): further specific measures for a limited period, incident probable or
      imminent. -/
  | level3
  deriving DecidableEq, Repr

/-- Art. 8(2): the number of the level. -/
def SecurityLevel.rank : SecurityLevel → Nat
  | .level1 => 1
  | .level2 => 2
  | .level3 => 3

/-- Art. 8(2): the three levels. -/
def allLevels : List SecurityLevel := [.level1, .level2, .level3]

/-- Art. 8(2): there are exactly three levels. -/
theorem allLevels_complete (l : SecurityLevel) : l ∈ allLevels := by
  cases l <;> decide

/-- Art. 8(2): the rank lies between 1 and 3. -/
theorem rank_bounds (l : SecurityLevel) : 1 ≤ l.rank ∧ l.rank ≤ 3 := by
  cases l <;> decide

/-- Art. 8(2): the rank identifies the level. -/
theorem rank_injective {a b : SecurityLevel} (h : a.rank = b.rank) : a = b := by
  cases a <;> cases b <;> simp_all [SecurityLevel.rank]

/-- Art. 8(2): how long the measures of a level are maintained. -/
inductive Duration where
  /-- Art. 8(2), level 1: "at all times". -/
  | atAllTimes
  /-- Art. 8(2), level 2: "for a period of time". -/
  | periodOfTime
  /-- Art. 8(2), level 3: "for a limited period of time". -/
  | limitedPeriod
  deriving DecidableEq, Repr

/-- Art. 8(2): the duration attached to each level. -/
def SecurityLevel.duration : SecurityLevel → Duration
  | .level1 => .atAllTimes
  | .level2 => .periodOfTime
  | .level3 => .limitedPeriod

/-- Art. 8(2): the threat situations named in the definitions of the levels. -/
inductive Threat where
  /-- Art. 8(2), level 1: no heightened risk. -/
  | normal
  /-- Art. 8(2), level 2: heightened risk of a security incident. -/
  | heightened
  /-- Art. 8(2), level 3: a security incident is probable or imminent. -/
  | probableOrImminent
  deriving DecidableEq, Repr

/-- Art. 8(2): the severity of a threat situation. -/
def Threat.rank : Threat → Nat
  | .normal => 1
  | .heightened => 2
  | .probableOrImminent => 3

/-- Art. 8(2) (Assumption 5): the level whose definition matches the threat. -/
def levelForThreat : Threat → SecurityLevel
  | .normal => .level1
  | .heightened => .level2
  | .probableOrImminent => .level3

/-- Art. 8(2): a more severe threat never matches a lower level. -/
theorem levelForThreat_mono {a b : Threat} (h : a.rank ≤ b.rank) :
    (levelForThreat a).rank ≤ (levelForThreat b).rank := by
  cases a <;> cases b <;> simp_all [Threat.rank, levelForThreat, SecurityLevel.rank]

/-- Art. 8(2): level 3 applies only for a limited period of time. -/
theorem level3_limited : SecurityLevel.level3.duration = .limitedPeriod := rfl

/-- Art. 8(3): the level in force for a part of a port, before and after a decision. -/
structure LevelChange where
  /-- Art. 8(3): identifier of the port or part of a port. -/
  part : Nat
  /-- Art. 8(3): level in force before. -/
  before : SecurityLevel
  /-- Art. 8(3): level determined by the Member State. -/
  after : SecurityLevel
  deriving DecidableEq, Repr

/-- Art. 8(4): the parts for which a change must be communicated to the appropriate persons. -/
def changesToCommunicate (cs : List LevelChange) : List Nat :=
  (cs.filter (fun c => c.before != c.after)).map (·.part)

/-- Art. 8(4): when no level changes, no change is to be communicated. -/
theorem no_change_nothing_due (cs : List LevelChange) (h : ∀ c ∈ cs, c.before = c.after) :
    changesToCommunicate cs = [] := by
  simp only [changesToCommunicate, List.map_eq_nil_iff, List.filter_eq_nil_iff]
  intro c hc
  simp [h c hc]

/-! ## Arts. 6 and 7, Annex IV: assessment and plan -/

/-- Art. 7(2): what a port security plan identifies for one security level. -/
structure LevelProvisions where
  /-- Art. 7(2)(a): the procedures to be followed. -/
  procedures : Bool
  /-- Art. 7(2)(b): the measures to be put in place. -/
  measures : Bool
  /-- Art. 7(2)(c): the actions to be undertaken. -/
  actions : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the three items are identified. -/
def LevelProvisions.complete (lp : LevelProvisions) : Bool :=
  lp.procedures && lp.measures && lp.actions

/-- Art. 6: a port security assessment. -/
structure Assessment where
  /-- Art. 6(1): takes into account the assessments of the port facilities. -/
  includesFacilityAssessments : Bool
  /-- Art. 6(2): Annex I minimum requirements taken into account. -/
  annexI : Bool
  /-- Art. 6(4): approved by the Member State. -/
  approved : Bool
  /-- Art. 6(3) and Annex IV: recognised security organisations that made or reviewed it. -/
  rsos : List Nat := []

/-- Art. 7: a port security plan. -/
structure Plan where
  /-- Art. 7(1): integrates the security plans for port facilities. -/
  integratesFacilityPlans : Bool
  /-- Art. 7(2): what the plan identifies for each level. -/
  provisions : SecurityLevel → LevelProvisions
  /-- Art. 7(3): Annex II minimum requirements taken into account. -/
  annexII : Bool
  /-- Art. 7(5): approved by the Member State. -/
  approved : Bool
  /-- Art. 7(4) and Annex IV: recognised security organisations that established or
      reviewed it. -/
  rsos : List Nat := []

/-- Art. 7(2): the plan covers each of the three levels. -/
def Plan.coversAllLevels (p : Plan) : Bool := allLevels.all (fun l => (p.provisions l).complete)

/-- Art. 6: the assessment meets the modelled requirements. -/
def Assessment.ok (a : Assessment) : Bool :=
  a.includesFacilityAssessments && a.annexI && a.approved

/-- Annex IV, last sentence: the same recognised security organisation worked on both the
    assessment and the plan of the port. -/
def rsoConflict (a : Assessment) (p : Plan) : Bool := a.rsos.any (fun r => p.rsos.contains r)

/-- Arts. 6, 7(1) to (5) and Annex IV: the plan may be implemented. -/
def mayImplement (a : Assessment) (p : Plan) : Bool :=
  a.ok && p.integratesFacilityPlans && p.coversAllLevels && p.annexII && p.approved &&
    !rsoConflict a p

/-- Art. 7(5): no implementation before approval. -/
theorem approved_of_mayImplement {a : Assessment} {p : Plan} (h : mayImplement a p = true) :
    p.approved = true := by
  simp only [mayImplement, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 7(1) with Art. 6(4): the plan rests on an approved assessment. -/
theorem assessment_approved_of_mayImplement {a : Assessment} {p : Plan}
    (h : mayImplement a p = true) : a.approved = true := by
  simp only [mayImplement, Assessment.ok, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.2

/-- Annex IV: an implementable plan has no organisation in common with the assessment. -/
theorem no_conflict_of_mayImplement {a : Assessment} {p : Plan} (h : mayImplement a p = true) :
    rsoConflict a p = false := by
  simp only [mayImplement, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-- Art. 7(2): a plan that covers all levels covers level 3 in particular. -/
theorem covers_level {p : Plan} (h : p.coversAllLevels = true) (l : SecurityLevel) :
    (p.provisions l).complete = true := by
  simp only [Plan.coversAllLevels, List.all_eq_true] at h
  exact h l (allLevels_complete l)

/-! ## Art. 5, Art. 9 and Art. 16(2): authorities, officers, vetting -/

/-- Arts. 5 and 9: the arrangements of one port. -/
structure PortArrangements where
  /-- Art. 5(1): identifier of the designated port security authority. -/
  authority : Option Nat
  /-- Art. 9(1): identifier of the approved port security officer. -/
  officer : Option Nat
  /-- Art. 9(1): where the officer is shared, the sharing is appropriate. -/
  sharingAppropriate : Bool := true
  /-- Art. 9(3): the officer is also the port facility security officer. -/
  sameAsFacilityOfficer : Bool := false
  /-- Art. 9(3): close cooperation with the port facility security officers. -/
  cooperation : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1): a port security authority for each covered port. -/
def art5Ok (ports : List (Port × PortArrangements)) : Bool :=
  ports.all (fun x => !x.1.covered || x.2.authority.isSome)

/-- Art. 9: an approved officer for each covered port, sharing only if appropriate, and
    cooperation with the facility officers where they differ. -/
def art9Ok (ports : List (Port × PortArrangements)) : Bool :=
  ports.all (fun x => !x.1.covered ||
    (x.2.officer.isSome &&
      (x.2.sharingAppropriate ||
        (ports.filter (fun y => y.2.officer == x.2.officer)).length ≤ 1) &&
      (x.2.sameAsFacilityOfficer || x.2.cooperation)))

/-- Art. 16(2): the vetting of a person is done by the Member State of nationality
    (Member States as identifiers). -/
def vettingOk (nationality vettedBy : Nat) : Bool := nationality == vettedBy

/-! ## Art. 11 and Annex IV: recognised security organisations -/

/-- Annex IV: the number of conditions a recognised security organisation must demonstrate. -/
def annexIVConditions : Nat := 13

/-- Art. 11 and Annex IV: all thirteen conditions, numbered 1 to 13, are demonstrated. -/
def rsoQualified (met : List Nat) : Bool :=
  (List.range annexIVConditions).all (fun i => met.contains (i + 1))

/-! ## Art. 10: reviews every five years -/

/-- Art. 10(1): at least once every five years, in months. -/
def reviewPeriodMonths : Nat := 60

/-- Art. 10(1) (Assumption 1): the last day for the next review after approval or review on
    `last`. -/
def nextReviewDue (last : Date) : Date := last.addMonths reviewPeriodMonths

/-- Art. 10(1): on `asOf`, the five-year review is not overdue. -/
def reviewCurrent (last asOf : Date) : Bool := decide (asOf ≤ nextReviewDue last)

/-- Art. 10(1) (Assumption 2): the review duty is met, the five-year ceiling and any review
    appropriate earlier. -/
def reviewCompliant (last asOf : Date) (appropriateReviewPending : Bool) : Bool :=
  reviewCurrent last asOf && !appropriateReviewPending

/-- Art. 10(1): a chain of reviews, each within five years of the previous one. -/
def chainOk : Date → List Date → Bool
  | _, [] => true
  | prev, r :: rs => decide (prev ≤ r) && decide (r ≤ nextReviewDue prev) && chainOk r rs

/-- Art. 10(1): the date of the last approval or review. -/
def lastReview : Date → List Date → Date
  | d, [] => d
  | _, r :: rs => lastReview r rs

/-- Art. 10(1): the history from approval through the reviews is compliant on `asOf`. -/
def historyCompliant (approval : Date) (reviews : List Date) (asOf : Date) : Bool :=
  chainOk approval reviews && reviewCurrent (lastReview approval reviews) asOf

/-- Helper for Art. 10(1): the last review of an extended history is the new review. -/
theorem lastReview_append (a r : Date) (l : List Date) : lastReview a (l ++ [r]) = r := by
  induction l generalizing a with
  | nil => rfl
  | cons x xs ih => exact ih x

/-- Helper for Art. 10(1): extending a chain by one review. -/
theorem chainOk_append (a r : Date) (l : List Date) :
    chainOk a (l ++ [r]) =
      (chainOk a l && (decide (lastReview a l ≤ r) &&
        decide (r ≤ nextReviewDue (lastReview a l)))) := by
  induction l generalizing a with
  | nil =>
    simp only [List.nil_append, chainOk, lastReview, Bool.and_true, Bool.true_and]
    rfl
  | cons x xs ih =>
    simp only [List.cons_append, chainOk, lastReview, ih, Bool.and_assoc]
    rfl

/-- Art. 10(1): a plan (or assessment) reviewed within five years of its last review remains
    current, with a fresh five-year period running from the new review. -/
theorem review_within_five_years (approval r asOf : Date) (reviews : List Date)
    (hc : chainOk approval reviews = true)
    (h1 : lastReview approval reviews ≤ r)
    (h2 : r ≤ nextReviewDue (lastReview approval reviews))
    (h3 : asOf ≤ nextReviewDue r) :
    historyCompliant approval (reviews ++ [r]) asOf = true := by
  simp only [historyCompliant, chainOk_append, lastReview_append, reviewCurrent, hc,
    decide_eq_true h1, decide_eq_true h2, decide_eq_true h3, Bool.and_true]

/-- Art. 10(1): on the day of approval or review, the review is not overdue. -/
theorem reviewCurrent_self {d : Date} (hd : d.Valid) : reviewCurrent d d = true := by
  simp only [reviewCurrent]
  exact decide_eq_true (Date.toDays_le_addMonths hd reviewPeriodMonths)

/-- Art. 10(1): if the review is not overdue on a date, it is not overdue earlier. -/
theorem reviewCurrent_antitone {last a b : Date} (hab : a ≤ b)
    (hb : reviewCurrent last b = true) : reviewCurrent last a = true := by
  simp only [reviewCurrent, decide_eq_true_eq] at hb ⊢
  have h1 : a.toDays ≤ b.toDays := hab
  have h2 : b.toDays ≤ (nextReviewDue last).toDays := hb
  show a.toDays ≤ (nextReviewDue last).toDays
  omega

/-- Art. 10(1): a later review gives a later deadline for the next one. -/
theorem nextReviewDue_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    nextReviewDue a ≤ nextReviewDue b :=
  Date.addMonths_mono ha hb h reviewPeriodMonths

/-- Art. 10(1): a plan approved on 1 January 2020 and never reviewed is overdue on
    2 January 2025 (counterexample to indefinite validity). -/
theorem overdue_example : reviewCurrent ⟨2020, 1, 1⟩ ⟨2025, 1, 2⟩ = false := by decide

/-- Art. 10(1) (Assumption 2): within five years, a pending appropriate review still breaches
    the duty (the five years are a ceiling, not a safe harbour). -/
theorem ceiling_not_safe_harbour :
    reviewCurrent ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ = true ∧
      reviewCompliant ⟨2024, 1, 1⟩ ⟨2025, 6, 1⟩ true = false := by decide

/-- Art. 10(1): non-vacuity, a plan approved on 1 March 2018 and reviewed on 15 February 2023
    is current on 1 January 2028. -/
theorem review_example : historyCompliant ⟨2018, 3, 1⟩ [⟨2023, 2, 15⟩] ⟨2028, 1, 1⟩ = true := by
  decide

/-! ## Annex III: training exercises -/

/-- Annex III: from one exercise to the next, no more than 18 months. -/
def exerciseGapMonths : Nat := 18

/-- Annex III: consecutive exercises, in order, at most 18 months apart. -/
def gapsOk : Date → List Date → Bool
  | _, [] => true
  | prev, d :: ds => decide (prev ≤ d) && decide (d ≤ prev.addMonths exerciseGapMonths) && gapsOk d ds

/-- Annex III: the gap rule over a list of exercises. -/
def exerciseGapsOk : List Date → Bool
  | [] => true
  | d :: ds => gapsOk d ds

/-- Annex III: an exercise in calendar year `y`. -/
def yearHasExercise (ex : List Date) (y : Nat) : Bool := ex.any (fun d => d.year == y)

/-- Annex III with Art. 7(7): at least one exercise in each calendar year from `y0` to `y1`, and no
    more than 18 months between exercises. -/
def exercisesCompliant (ex : List Date) (y0 y1 : Nat) : Bool :=
  exerciseGapsOk ex && (List.range (y1 + 1 - y0)).all (fun i => yearHasExercise ex (y0 + i))

/-- Annex III: one exercise per calendar year is not enough; 1 January 2025 and
    31 December 2026 are 24 months apart. -/
theorem yearly_not_enough :
    yearHasExercise [⟨2025, 1, 1⟩, ⟨2026, 12, 31⟩] 2025 = true ∧
      yearHasExercise [⟨2025, 1, 1⟩, ⟨2026, 12, 31⟩] 2026 = true ∧
      exercisesCompliant [⟨2025, 1, 1⟩, ⟨2026, 12, 31⟩] 2025 2026 = false := by decide

/-- Annex III: the 18-month rule alone is not enough; 1 December 2025 and 1 February 2027 are
    14 months apart but no exercise is held in 2026. -/
theorem gap_not_enough :
    exerciseGapsOk [⟨2025, 12, 1⟩, ⟨2027, 2, 1⟩] = true ∧
      exercisesCompliant [⟨2025, 12, 1⟩, ⟨2027, 2, 1⟩] 2025 2027 = false := by decide

/-! ## Arts. 14a, 18, 19 and 20: dates -/

/-- Art. 20: publication in OJ L 310 of 25 November 2005. -/
def publication : Date := ⟨2005, 11, 25⟩

/-- Art. 20: entry into force on the 20th day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication none

/-- Art. 20: 15 December 2005. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2005, 12, 15⟩ := by decide

/-- Art. 18(1): transposition by 15 June 2007. -/
def transposition : Date := ⟨2007, 6, 15⟩

/-- Art. 19: the `n`-th evaluation report (from 0), by 15 December 2008 and every five years
    thereafter. -/
def evaluationReport (n : Nat) : Date := ⟨2008 + 5 * n, 12, 15⟩

/-- Art. 19: the reports fall due in 2008, 2013, 2018, 2023 and 2028. -/
theorem evaluationReports :
    (List.range 5).map evaluationReport =
      [⟨2008, 12, 15⟩, ⟨2013, 12, 15⟩, ⟨2018, 12, 15⟩, ⟨2023, 12, 15⟩, ⟨2028, 12, 15⟩] := by
  decide

/-- Art. 19: consecutive reports are five years apart. -/
theorem evaluationReport_step (n : Nat) :
    evaluationReport (n + 1) = (evaluationReport n).addMonths 60 := by
  simp only [evaluationReport, Date.addMonths]
  have e1 : ((2008 + 5 * n) * 12 + (12 - 1) + 60) / 12 = 2008 + 5 * (n + 1) := by omega
  have e2 : ((2008 + 5 * n) * 12 + (12 - 1) + 60) % 12 + 1 = 12 := by omega
  rw [e1, e2]
  simp [daysInMonth]

/-- Art. 14a(2): start of the delegation of power, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 14a(2) (Assumption 8): end of the `k`-th five-year period (from 0), the delegation
    being tacitly extended for periods of identical duration. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 14a(2): the Commission's report, not later than nine months before the end of the
    first period: 26 October 2023. -/
def delegationReportBy : Date := ⟨2023, 10, 26⟩

/-- Art. 14a(2): opposition to the tacit extension, not later than three months before the end
    of the first period: 26 April 2024. -/
def oppositionBy : Date := ⟨2024, 4, 26⟩

/-- Art. 14a(2): the first period ends on 26 July 2024, nine months after the report date and
    three months after the opposition date. -/
theorem delegation_dates :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportBy.addMonths 9 = delegationPeriodEnd 0 ∧
      oppositionBy.addMonths 3 = delegationPeriodEnd 0 := by decide

/-- Art. 14a(6): end of the objection period, two months after notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Arts. 18 to 20 and 14a: the dates are in order. -/
theorem dates_in_order :
    publication < entryIntoForceDate ∧ entryIntoForceDate < transposition ∧
      transposition < evaluationReport 0 ∧ evaluationReport 2 < delegationStart := by decide

end EuLaw.Transport.PortSecurity
