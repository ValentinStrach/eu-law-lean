import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 2321/2002: participation in the sixth framework programme

Source: Regulation (EC) No 2321/2002 of the European Parliament and of the Council of
16 December 2002 concerning the rules for the participation of undertakings, research centres
and universities in the sixth framework programme, OJ L 355, 30.12.2002, p. 23, ELI
<http://data.europa.eu/eli/reg/2002/2321/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32002R2321>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled

* Art. 5(2): the minimum consortium - at least three independent legal entities established in
  three different Member or associated States, of which at least two are Member States or
  associated candidate countries - as a predicate on a participant list, each condition proved
  necessary, with an eligible example and three counterexamples (too few, two in the same State,
  only one Member State or candidate).
* Art. 5(3): a single legal entity for specific support actions and human-resources and
  mobility actions, except research training networks, both boundaries proved.

## Assumptions and readings

* A State is identified by a natural number (its id) and classified by kind; the real list of
  States is data, not modelled.
* Not modelled: the 27 other articles (definitions, participation conditions, contracts,
  funding, intellectual property, monitoring and committee provisions).
-/

namespace EuLaw.Programmes.FP6Participation

/-- The kinds of State of Art. 5(2). -/
inductive StateKind where
  | memberState
  | associatedCandidate
  | associatedState
  deriving DecidableEq, Repr

/-- A participant: a State id and that State's kind. -/
structure Participant where
  state : Nat
  kind : StateKind
  deriving DecidableEq, Repr

/-- Member States and associated candidate countries count for the "at least two". -/
def countsAsMSOrCandidate : StateKind → Bool
  | .memberState => true
  | .associatedCandidate => true
  | .associatedState => false

/-- Art. 5(2): at least three participants, in three different States, two of them in Member
    States or associated candidate countries. -/
def consortiumEligible (ps : List Participant) : Bool :=
  decide (3 ≤ ps.length) && decide ((ps.map (·.state)).Nodup) &&
    decide (2 ≤ (ps.filter (fun p => countsAsMSOrCandidate p.kind)).length)

/-- Two Member States and one associated State, all different: eligible. -/
theorem eligible_example :
    consortiumEligible
      [⟨1, .memberState⟩, ⟨2, .memberState⟩, ⟨3, .associatedState⟩] = true := by decide

/-- Two participants are too few. -/
theorem too_few : consortiumEligible [⟨1, .memberState⟩, ⟨2, .memberState⟩] = false := by
  decide

/-- Two in the same State: not eligible, whatever their kinds. -/
theorem same_state :
    consortiumEligible [⟨1, .memberState⟩, ⟨1, .memberState⟩, ⟨2, .memberState⟩] = false := by
  decide

/-- One Member State and two associated States: only one counts, so not eligible. -/
theorem one_member_state :
    consortiumEligible
      [⟨1, .memberState⟩, ⟨2, .associatedState⟩, ⟨3, .associatedState⟩] = false := by
  decide

/-- An associated candidate country counts like a Member State: eligible. -/
theorem candidate_counts :
    consortiumEligible
      [⟨1, .memberState⟩, ⟨2, .associatedCandidate⟩, ⟨3, .associatedState⟩] = true := by
  decide

/-- Four participants from four States with two qualifying: eligible. -/
theorem four_ok :
    consortiumEligible
      [⟨1, .memberState⟩, ⟨2, .associatedCandidate⟩, ⟨3, .associatedState⟩,
       ⟨4, .associatedState⟩] = true := by decide

/-- All three conditions are necessary. -/
theorem needs_all (ps : List Participant) (h : consortiumEligible ps = true) :
    3 ≤ ps.length ∧ (ps.map (·.state)).Nodup ∧
      2 ≤ (ps.filter (fun p => countsAsMSOrCandidate p.kind)).length := by
  simp only [consortiumEligible, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 5(3): a single entity is allowed for support and mobility actions, except research
    training networks. -/
def singleEntityAllowed (supportOrMobility : Bool) (trainingNetwork : Bool) : Bool :=
  supportOrMobility && !trainingNetwork

/-- A support action by a single entity is allowed. -/
theorem support_single : singleEntityAllowed true false = true := rfl

/-- A research training network by a single entity is not. -/
theorem network_single : singleEntityAllowed true true = false := rfl

/-- Nor is a non-mobility action. -/
theorem other_single : singleEntityAllowed false false = false := rfl

end EuLaw.Programmes.FP6Participation
