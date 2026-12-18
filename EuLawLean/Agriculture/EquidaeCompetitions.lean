import EuLawLean.Time.Calendar

/-!
# Council Directive 90/428/EEC: trade in equidae intended for competitions

Source: Council Directive 90/428/EEC of 26 June 1990 on trade in equidae intended for
competitions and laying down the conditions for participation therein, OJ L 224, 18.8.1990, p. 60,
<https://eur-lex.europa.eu/eli/dir/1990/428/oj>, consolidated version 01990L0428-20080903
(amended by Council Directive 2008/73/EC), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01990L0428-20080903>) on 18 December 2026.

Checked figures and rules:
* Art. 1: subject matter, the conditions for trade in equidae intended for competitions and
  for their participation (recorded; it states no rule of its own).
* Art. 2: the definitions of Directive 90/427/EEC apply, and a competition is any equestrian
  competition, six kinds being named: horse racing, show-jumping, eventing, dressage, events
  reserved for horse-drawn vehicles and showing classes.
* Art. 3(1): competition rules may not discriminate between equidae registered in the hosting
  Member State and those registered in another Member State.
* Art. 3(2): the same for equidae originating in the hosting Member State or in another one.
* Art. 4(1): the obligations apply in particular to entry requirements (including minimum or
  maximum requirements), judging and prize money or profits.
* Art. 4(2), first indent, as amended: the Art. 3 obligations do not affect competitions
  reserved for equidae registered in a specific stud book, regional competitions selecting
  equidae, or historic or traditional events; a Member State using these possibilities must make
  its intention and the justifications available to the other Member States and the public
  beforehand.
* Art. 4(2), second indent: a percentage of prize money or profits may be reserved for
  safeguarding, developing and improving breeding, not exceeding 20 % from 1993, with the
  distribution criteria made available to the other Member States and the public.
* Art. 5(1): refusal grounds must be communicated in writing to the owner or representative;
  Art. 5(2): the owner may then obtain an expert opinion under Art. 8(2) of Directive 89/662/EEC.
* Art. 6: the Standing Committee on Zootechnics, by the procedure of Art. 11 of Directive
  88/661/EEC (recorded).
* Art. 7: transposition no later than 1 July 1991, which is later than the 26 June 1990 adoption
  date.
* Art. 8: addressed to the Member States (recorded).

Assumptions and readings:
* The percentage is modelled in basis points: "may not exceed 20 %" is an inclusive cap of
  2000 basis points, so exactly 20 % is allowed.
* Art. 3 is modelled as the requirement that the treating rule ignore the Member State of
  registration and of origin: the treatment is a function of the animal's qualities only. A rule
  that reads the Member State is shown, by a counterexample, to discriminate.
* No list of stud books, no procedure for approving bodies, and no detailed competition rules
  are modelled.
-/

namespace EuLaw.Agriculture.EquidaeCompetitions

open EuLaw.Time

/-! ## Art. 2: what a competition is -/

/-- Art. 2: the kinds of competition, the six named in the definition. -/
inductive CompetitionKind where
  | horseRacing
  | showJumping
  | eventing
  | dressage
  | horseDrawnVehicles
  | showingClasses
  deriving DecidableEq, Repr

/-- Art. 2: the six named kinds. -/
def competitionKinds : List CompetitionKind :=
  [.horseRacing, .showJumping, .eventing, .dressage, .horseDrawnVehicles, .showingClasses]

theorem competitionKinds_count : competitionKinds.length = 6 := rfl

theorem competitionKinds_distinct : competitionKinds.eraseDups.length = 6 := by decide

/-! ## Art. 3 and Art. 4(1): non-discrimination by Member State -/

/-- An equine that may enter a competition, by the Member State where it is registered and
from which it originates, plus its objective qualities. -/
structure Equine where
  registeredIn : String
  origin : String
  conformation : Nat
  gait : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): the treatment the competition rules give, in its three named aspects: entry
requirements, judging and prize money. -/
structure Treatment where
  minRequirement : Nat
  judgingScore : Nat
  prizeMoney : Nat
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 4(1): a rule deriving the treatment from the animal's objective qualities,
so that neither registration nor origin is read. -/
def objectiveRule (e : Equine) : Treatment :=
  { minRequirement := e.conformation
    judgingScore := e.conformation + e.gait
    prizeMoney := e.gait * 100 }

/-- Art. 3(1): the treatment is unchanged when the equine is registered in another Member
State. -/
theorem rule_independent_of_registration (e : Equine) (ms : String) :
    objectiveRule { e with registeredIn := ms } = objectiveRule e := rfl

/-- Art. 3(2): the treatment is unchanged when the equine originates in another Member
State. -/
theorem rule_independent_of_origin (e : Equine) (ms : String) :
    objectiveRule { e with origin := ms } = objectiveRule e := rfl

/-- Art. 4(1): the entry requirements, judging and prize money of the objective rule all stay
equal under a change of registration. -/
theorem aspects_unchanged (e : Equine) (ms : String) :
    (objectiveRule { e with registeredIn := ms }).minRequirement
        = (objectiveRule e).minRequirement ∧
    (objectiveRule { e with registeredIn := ms }).judgingScore
        = (objectiveRule e).judgingScore ∧
    (objectiveRule { e with registeredIn := ms }).prizeMoney
        = (objectiveRule e).prizeMoney :=
  ⟨rfl, rfl, rfl⟩

/-- A rule that favours the hosting Member State, contrary to Art. 3. -/
def hostBiasedScore (host : String) (e : Equine) : Nat :=
  if e.registeredIn == host then e.conformation + 1 else e.conformation

/-- Art. 3(1): the host-biased rule treats two animals of equal qualities differently by
registration alone, so it discriminates. -/
theorem host_bias_discriminates :
    hostBiasedScore "BE" ⟨"BE", "BE", 10, 5⟩ ≠ hostBiasedScore "BE" ⟨"FR", "FR", 10, 5⟩ := by
  decide

/-! ## Art. 4(2): exemptions and the breeding reserve -/

/-- Art. 4(2), first indent: the competition categories. -/
inductive CompetitionType where
  | open
  | studBook
  | regional
  | historic
  deriving DecidableEq, Repr

/-- Art. 4(2), first indent: prize money may be reserved only for the three exempt categories. -/
def mayReservePrizes : CompetitionType → Bool
  | .open => false
  | .studBook => true
  | .regional => true
  | .historic => true

theorem open_cannot_reserve : mayReservePrizes .open = false := rfl

theorem stud_book_may_reserve : mayReservePrizes .studBook = true := rfl

theorem regional_may_reserve : mayReservePrizes .regional = true := rfl

theorem historic_may_reserve : mayReservePrizes .historic = true := rfl

/-- Art. 4(2), first indent: a Member State using an exemption, with the prior notification of
its intention and justifications. -/
structure ReserveUse where
  kind : CompetitionType
  notifiedBeforehand : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), first indent: reserving is lawful only for an exempt category and after prior
notification. -/
def ReserveUse.lawful (u : ReserveUse) : Bool :=
  mayReservePrizes u.kind && u.notifiedBeforehand

/-- An exempt category still requires the prior notification. -/
theorem reserve_needs_notification (u : ReserveUse) :
    u.lawful = true → u.notifiedBeforehand = true := by
  simp [ReserveUse.lawful, Bool.and_eq_true]

/-- An open competition cannot reserve prize money even when notified. -/
theorem open_reserve_unlawful :
    ReserveUse.lawful ⟨.open, true⟩ = false := rfl

/-- The 20 % cap of Art. 4(2), second indent, in basis points. -/
def maxReserveBp : Nat := 2000

/-- Art. 4(2), second indent: the reserved percentage may not exceed the cap. -/
def withinReserveCap (bp : Nat) : Bool :=
  decide (bp ≤ maxReserveBp)

theorem cap_accepted : withinReserveCap 2000 = true := by decide

theorem above_cap_refused : withinReserveCap 2001 = false := by decide

/-- The reserved amount, prize money in cents, percentage in basis points. -/
def breedingReserve (prizeMoneyCents bp : Nat) : Nat :=
  prizeMoneyCents * bp / 10000

/-- Art. 4(2), second indent: a percentage within the cap reserves at most 20 % of the prize
money. -/
theorem reserve_bounded (prizeMoneyCents bp : Nat) (h : bp ≤ maxReserveBp) :
    breedingReserve prizeMoneyCents bp
      ≤ breedingReserve prizeMoneyCents maxReserveBp :=
  Nat.div_le_div_right (Nat.mul_le_mul_left prizeMoneyCents h)

/-! ## Art. 5: refusal and expert opinion -/

/-- Art. 5(1): the refusal of entry to a competition and how it was communicated. -/
structure Refusal where
  groundsInWriting : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the owner or representative may obtain an expert opinion in the circumstances of
Art. 5(1), that is once the grounds are communicated in writing. -/
def mayRequestExpertOpinion (r : Refusal) : Bool := r.groundsInWriting

/-- Art. 5(1) and 5(2): the expert opinion is available exactly when the grounds were
communicated in writing. -/
theorem expert_opinion_iff_written (r : Refusal) :
    mayRequestExpertOpinion r = r.groundsInWriting := rfl

theorem no_opinion_without_written_grounds :
    mayRequestExpertOpinion ⟨false⟩ = false := rfl

theorem opinion_after_written_grounds :
    mayRequestExpertOpinion ⟨true⟩ = true := rfl

/-! ## Art. 7: transposition deadline -/

/-- Adoption date, from the title of the text ("26 June 1990"). -/
def adoptionDate : Date := ⟨1990, 6, 26⟩

/-- Art. 7: the deadline for bringing the transposing provisions into force. -/
def transpositionDeadline : Date := ⟨1991, 7, 1⟩

/-- The deadline is later than the adoption of the Directive. -/
theorem deadline_after_adoption : adoptionDate.toDays < transpositionDeadline.toDays := by
  decide

end EuLaw.Agriculture.EquidaeCompetitions
