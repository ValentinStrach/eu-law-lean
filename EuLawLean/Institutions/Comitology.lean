import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Comitology: Regulation (EU) No 182/2011

Regulation (EU) No 182/2011 of the European Parliament and of the Council of 16 February 2011
laying down the rules and general principles concerning mechanisms for control by Member States
of the Commission's exercise of implementing powers (OJ L 55, 28.2.2011, p. 13, CELEX
32011R0182), adopted under Art. 291(3) TFEU, in force since 1 March 2011 (Art. 16).
ELI: https://eur-lex.europa.eu/eli/reg/2011/182/oj/eng

## Legal status on 10 December 2026

* The Regulation has never been amended. CELLAR lists a single consolidated version,
  02011R0182-20110228 (the original text), and no amending act (SPARQL query on
  `cdm:resource_legal_amends_resource_legal`, 10 December 2026). Text retrieved from CELLAR on
  10 December 2026.
* Proposal COM(2017) 85 final, 2017/0035 (COD), of 14 February 2017 would have amended
  Arts. 3(7), 6 and 10 (not Art. 5): in the appeal committee only members present or represented
  and not abstaining would count as participating, the majority being that of Art. 238(3)(a)
  TFEU, with a vote valid only if a simple majority of Member States participate; a further
  appeal committee meeting at ministerial level where no opinion is delivered (opinion within
  3 months of referral); a referral to the Council for an opinion where the appeal committee
  delivers no opinion; publication of each Member State's vote in the appeal committee. It was
  never adopted: the Commission withdrew it ("Withdrawal of Commission proposals", OJ C,
  C/2025/5423, 6.10.2025, CELEX 52025XC05423; both texts retrieved from CELLAR on
  10 December 2026). It is not modelled (the tests show what it would have changed for the
  glyphosate vote).
* Decision 1999/468/EC is repealed (Art. 12); for existing basic acts Art. 13 maps the old
  procedures onto the new ones (Art. 13(1)(b): the old management procedure becomes the
  examination procedure without the second and third subparagraphs of Art. 5(4); Art. 13(1)(c):
  the old regulatory procedure becomes the examination procedure with Art. 5(4)(b) deemed to
  apply). The mapping is not modelled; a basic act is described by `Context`.

## Provisions modelled

* Art. 3(2): the committee is composed of representatives of the Member States and chaired by a
  Commission representative who does not vote. A ballot therefore lists Member States only
  (`EuLaw.Institutions.Ballot`, with the Council population figures).
* Art. 3(3): except in duly justified cases, the meeting is convened not less than 14 days from
  submission of the draft implementing act and of the draft agenda (`earliestMeeting`).
* Art. 3(5): written procedure; a member who neither opposes nor explicitly abstains before the
  time limit is regarded as having tacitly agreed (`writtenVote`).
* Art. 3(7): the appeal committee meets at the earliest 14 days (except in duly justified cases)
  and at the latest 6 weeks after the date of referral, and delivers its opinion within 2
  months of referral.
* Art. 4: advisory procedure. The committee delivers its opinion, if it votes, by a simple
  majority of its component members (one vote per Member State, no weighting); the Commission
  decides, taking the utmost account of the discussions and of the opinion.
* Art. 5(1): examination procedure. Opinion by the majority of Art. 16(4) and (5) TEU and, where
  applicable, Art. 238(3) TFEU, for acts adopted on a proposal from the Commission, the votes
  being weighted as set out there (reused from `EuLaw.Institutions.Voting`).
* Art. 5(2): positive opinion: the Commission adopts the draft.
* Art. 5(3): negative opinion: without prejudice to Art. 7, the Commission does not adopt; the
  chair may submit an amended draft to the same committee within 2 months of delivery of the
  negative opinion, or the draft to the appeal committee within 1 month.
* Art. 5(4): no opinion: the Commission may adopt, except where (a) the act concerns taxation,
  financial services, the protection of the health or safety of humans, animals or plants, or
  definitive multilateral safeguard measures, (b) the basic act so provides, or (c) a simple
  majority of the component members of the committee opposes it. In those cases the chair may
  submit an amended version within 2 months of the vote, or refer to the appeal committee
  within 1 month of the vote.
* Art. 5(5): definitive anti-dumping or countervailing measures, no opinion and a simple
  majority opposing: the Commission consults the Member States and, 14 days at the earliest and
  1 month at the latest after the committee meeting, submits a draft to the appeal committee,
  which meets 14 days at the earliest and 1 month at the latest after that submission.
  The Commission must also inform the members of the consultation results in the first
  window. The two acts need not be simultaneous on this reading. Deadlines under the
  relevant basic act remain applicable and are checked separately as an input.
* Art. 6(1), (3): the appeal committee decides by the majority of Art. 5(1); positive opinion:
  the Commission adopts; no opinion: the Commission may adopt; negative opinion: it does not.
  Art. 6(4): for definitive multilateral safeguard measures, in the absence of a positive
  opinion the Commission does not adopt. (Art. 6(5), a transitional simple majority for
  anti-dumping measures until 1 September 2012, is spent.)
* Art. 7: by way of derogation from Art. 5(3) and the second subparagraph of Art. 5(4), the
  Commission may adopt a draft where it must be adopted without delay to avoid a significant
  disruption of agricultural markets or a risk for the financial interests of the Union
  (Art. 325 TFEU); the act goes immediately to the appeal committee and is repealed if that
  committee delivers a negative opinion. (Art. 13(3): for basic acts predating the Regulation,
  Art. 7 applies only to procedures that referred to Art. 4 of Decision 1999/468/EC.)
* Art. 8: immediately applicable acts, where the basic act so provides on imperative grounds of
  urgency: adopted without prior committee submission, in force for at most 6 months unless the
  basic act provides otherwise, submitted to the committee at the latest 14 days after adoption,
  repealed immediately if, under the examination procedure, the committee delivers a negative
  opinion.
* Art. 11: right of scrutiny. Where the basic act was adopted under the ordinary legislative
  procedure, the European Parliament or the Council may at any time indicate that a draft
  exceeds the implementing powers; the Commission then reviews the draft and informs both
  whether it intends to maintain, amend or withdraw it. The indication is not binding.

## Modelling choices and assumptions

* Positive opinion: `EuLaw.Institutions.Adopted .qmv` (Art. 16(4) TEU with its blocking-minority
  clause when all Member States take part; Art. 238(3)(a) TFEU otherwise). Art. 16(5) TEU and
  Protocol No 36 (transitional weighted votes until 31 March 2017) are spent.
* Negative opinion: a qualified majority against the draft, i.e. the same thresholds applied to
  the votes against (55 % of the members, at least fifteen when all take part, 65 % of the
  population). The "deemed attained" clause on blocking minorities is not applied to a negative
  opinion: it protects adoption, not rejection, and the Regulation does not say how it would
  apply.
* No opinion: neither a positive nor a negative opinion. Abstentions and absences count neither
  for nor against, which is what makes the gap wide (see `examinationOpinion_noOpinion_iff`).
* Precedence: the positive test is applied first. With all Member States voting, the two tests
  are mutually exclusive (`not_positive_and_negative`). Under Art. 238(3)(a) the deemed-attained
  clause can make a degenerate ballot (three participants) satisfy both; the tests file shows
  it. This cannot happen with 24 or more participants.
* Art. 5(4)(c) "a simple majority of the component members": more than half of the members
  taking part in the ballot (all 27 Member States, or the participating ones under
  Art. 238(3)); one vote each, no population weighting.
* Art. 4 "opinion": positive if a simple majority of the component members is in favour,
  negative if a simple majority is against, otherwise no opinion.
* Dates use `EuLaw.Time.Reg1182_71` (that Regulation applies to time limits in acts of the
  Council and Commission). Latest dates (6 weeks, 1 and 2 months, 14 days in Art. 8(3)) are
  periods ending under Art. 3 of Reg 1182/71, with the extension of Art. 3(4). Earliest dates
  ("not less than 14 days", "at the earliest 14 days") are minimum intervals: the event may take
  place on the 14th day after the starting event, and Art. 3(4) is not applied to them. The
  6-month validity limit of Art. 8(2) is the last day of the period without the Art. 3(4)
  extension (it is a duration of validity, not a time limit for an act).
* Holidays are a parameter (Commission holidays, Art. 2(1) of Reg 1182/71).

Not modelled: the rules of procedure of committees (Art. 9) and the register (Art. 10); the
2-month opinion limit of the appeal committee when the chair sets a shorter one under Art. 3(3);
the 2011 joint statement that the Commission may exceptionally decline to adopt after a positive
opinion in new circumstances; the termination of the written procedure (Art. 3(5) second
subparagraph) beyond a flag.
-/

namespace EuLaw.Institutions.Comitology

open EuLaw.Institutions EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Opinions and outcomes -/

/-- The opinion of a committee. -/
inductive Opinion where
  | positive
  | negative
  | noOpinion
  deriving DecidableEq, Repr

/-- What the Commission may do with the draft implementing act after the vote. -/
inductive Outcome where
  /-- Art. 5(2), 6(3) first subparagraph: the Commission adopts the draft. -/
  | mustAdopt
  /-- Art. 5(4) first subparagraph, 6(3) second subparagraph, Art. 4(2): the Commission may
  adopt. -/
  | mayAdopt
  /-- Art. 5(3), 5(4) second subparagraph, 6(3) third subparagraph, 6(4): the Commission does
  not adopt; the chair may submit an amended draft or (from the committee) refer to the appeal
  committee. -/
  | cannotAdopt
  /-- Art. 5(5): definitive anti-dumping or countervailing measures, no opinion and a simple
  majority opposing: consultations, then submission to the appeal committee. -/
  | referToAppeal
  deriving DecidableEq, Repr

/-- Order of outcomes, from least to most favourable to adoption (`referToAppeal` and
`cannotAdopt` both mean the draft cannot be adopted at this stage). -/
def Outcome.rank : Outcome → Nat
  | .cannotAdopt => 0
  | .referToAppeal => 0
  | .mayAdopt => 1
  | .mustAdopt => 2

/-- Subject matter of the draft implementing act, as relevant to Art. 5(4)(a), 5(5) and 6(4). -/
inductive Subject where
  | taxation
  | financialServices
  /-- Protection of the health or safety of humans, animals or plants. -/
  | healthSafety
  | multilateralSafeguard
  /-- Definitive anti-dumping or countervailing measures (Art. 5(5)). -/
  | antiDumping
  | other
  deriving DecidableEq, Repr

/-- Art. 5(4)(a): subjects for which "no opinion" bars adoption. -/
def Subject.sensitive : Subject → Bool
  | .taxation | .financialServices | .healthSafety | .multilateralSafeguard => true
  | .antiDumping | .other => false

/-- What the basic act and the draft say about the procedure. -/
structure Context where
  /-- Subject matter of the draft. -/
  subject : Subject := .other
  /-- Art. 5(4)(b): the basic act provides that the draft may not be adopted where no opinion is
  delivered. -/
  noOpinionBars : Bool := false
  /-- Whether all Member States take part in the vote (false: Art. 238(3) TFEU, the ballot lists
  the participating Member States only). -/
  allParticipate : Bool := true
  deriving DecidableEq, Repr

/-! ## Votes -/

/-- Qualified majority against the draft (negative opinion): 55 % of the members (at least
fifteen when all Member States take part) representing 65 % of the population. -/
def QmvAgainst (all : Bool) (b : Ballot) : Prop :=
  100 * againstCount b ≥ 55 * members b ∧ (all = true → againstCount b ≥ 15) ∧
    100 * againstPop b ≥ 65 * totalPop b

instance (all : Bool) (b : Ballot) : Decidable (QmvAgainst all b) := by
  unfold QmvAgainst; cases all <;> infer_instance

/-- Art. 5(4)(c): a simple majority of the component members opposes the draft. -/
def MajorityOpposes (b : Ballot) : Prop := 2 * againstCount b > members b

instance (b : Ballot) : Decidable (MajorityOpposes b) := inferInstanceAs (Decidable (_ > _))

/-- Art. 5(1), 6(1): opinion of the committee (or of the appeal committee) in the examination
procedure. -/
def examinationOpinion (all : Bool) (b : Ballot) : Opinion :=
  if Adopted .qmv all b then .positive else if QmvAgainst all b then .negative else .noOpinion

/-- Art. 4(1): opinion in the advisory procedure, by simple majority of the component members. -/
def advisoryOpinion (b : Ballot) : Opinion :=
  if SimpleMajority b then .positive else if MajorityOpposes b then .negative else .noOpinion

/-- Art. 3(5): reply of a member in the written procedure. -/
inductive WrittenReply where
  | agree
  | oppose
  | abstain
  /-- No reply before the time limit. -/
  | silent
  deriving DecidableEq, Repr

/-- Art. 3(5) first subparagraph: a member who does not oppose and does not explicitly abstain is
regarded as having tacitly agreed. -/
def writtenVote : WrittenReply → Vote
  | .agree | .silent => .inFavour
  | .oppose => .against
  | .abstain => .abstain

/-! ## Commission's position after each vote -/

/-- Art. 5(4) second subparagraph: adoption barred in the absence of an opinion. -/
def NoOpinionBarred (ctx : Context) (b : Ballot) : Prop :=
  ctx.subject.sensitive = true ∨ ctx.noOpinionBars = true ∨ MajorityOpposes b

instance (ctx : Context) (b : Ballot) : Decidable (NoOpinionBarred ctx b) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Art. 5(2) to 5(5): outcome of the vote in the examination committee. -/
def examinationOutcome (ctx : Context) (b : Ballot) : Outcome :=
  match examinationOpinion ctx.allParticipate b with
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion =>
    if ctx.subject = .antiDumping ∧ MajorityOpposes b then .referToAppeal
    else if NoOpinionBarred ctx b then .cannotAdopt else .mayAdopt

/-- Art. 6(3) and 6(4): outcome of the vote in the appeal committee. -/
def appealOutcome (ctx : Context) (b : Ballot) : Outcome :=
  match examinationOpinion ctx.allParticipate b with
  | .positive => .mustAdopt
  | .negative => .cannotAdopt
  | .noOpinion => if ctx.subject = .multilateralSafeguard then .cannotAdopt else .mayAdopt

/-- Art. 4(2): in the advisory procedure the Commission decides whatever the opinion. -/
def advisoryOutcome (_b : Ballot) : Outcome := .mayAdopt

/-- The examination procedure: the committee vote, then, if the chair refers the draft, the
appeal committee vote (`none`: no referral). -/
def finalOutcome (ctx : Context) (committee : Ballot) (appeal : Option Ballot) : Outcome :=
  match appeal with
  | none => examinationOutcome ctx committee
  | some a =>
    match examinationOutcome ctx committee with
    | .cannotAdopt | .referToAppeal => appealOutcome ctx a
    | o => o

/-! ## Art. 7: exceptional adoption -/

/-- Art. 7 first subparagraph: grounds for adopting without delay. -/
inductive UrgencyGround where
  /-- Significant disruption of the markets in the area of agriculture. -/
  | agriculturalMarkets
  /-- Risk for the financial interests of the Union (Art. 325 TFEU). -/
  | financialInterests
  deriving DecidableEq, Repr

/-- Art. 7: the Commission may adopt despite a negative opinion or a bar under the second
subparagraph of Art. 5(4), where a ground applies. -/
def mayAdoptExceptionally (ctx : Context) (ground : Option UrgencyGround) (b : Ballot) : Bool :=
  ground.isSome && examinationOutcome ctx b == .cannotAdopt

/-- Art. 7 second subparagraph: the act adopted under Art. 7 remains in force unless the appeal
committee delivers a negative opinion. -/
def art7RemainsInForce (appealOpinion : Opinion) : Bool := appealOpinion != .negative

/-! ## Art. 8: immediately applicable acts -/

/-- Art. 8(3): last day for submitting the act to the committee (14 days after adoption). -/
def art8SubmissionDeadline (hol : List Date) (adoption : Date) : Nat :=
  periodEnd hol adoption (.days 14)

/-- Art. 8(2): last day of validity, 6 months unless the basic act provides otherwise
(`months`). -/
def art8ValidityEnd (adoption : Date) (months : Nat := 6) : Nat :=
  (Period.months months).lastDay adoption

/-- Art. 8(4): the act is repealed if, under the examination procedure, the committee delivers
a negative opinion. -/
def art8RemainsInForce (examination : Bool) (op : Opinion) : Bool :=
  !(examination && op == .negative)

/-! ## Art. 11: right of scrutiny -/

/-- Art. 11: the Commission's possible responses to an indication by Parliament or Council. -/
inductive ScrutinyResponse where
  | maintain
  | amend
  | withdraw
  deriving DecidableEq, Repr

/-- Art. 11: the Commission must review the draft and inform Parliament and Council when the
basic act was adopted under the ordinary legislative procedure and either institution indicated
that the draft exceeds the implementing powers. -/
def mustReviewAndInform (olpBasicAct indicationByEPOrCouncil : Bool) : Bool :=
  olpBasicAct && indicationByEPOrCouncil

/-- Art. 11: every response is open to the Commission (the indication is not binding). -/
def responseAllowed (_r : ScrutinyResponse) : Bool := true

/-! ## Time limits -/

/-- Art. 3(3): earliest day of the committee meeting, 14 days after submission of the draft and
of the agenda (day number). -/
def earliestMeeting (submission : Date) : Nat := submission.toDays + 14

/-- Art. 3(7): earliest day of the appeal committee meeting, 14 days after referral. -/
def appealEarliestMeeting (referral : Date) : Nat := referral.toDays + 14

/-- Art. 3(7): ordinary latest meeting, 6 weeks after referral. For the Art. 5(5)
derogation use `appealMeetingInTime`. -/
def appealLatestMeeting (hol : List Date) (referral : Date) : Nat :=
  periodEnd hol referral (.weeks 6)

/-- Art. 3(7): the appeal committee delivers its opinion within 2 months of referral. -/
def appealOpinionDeadline (hol : List Date) (referral : Date) : Nat :=
  periodEnd hol referral (.months 2)

/-- Art. 5(3) and 5(4) third subparagraph: last day to submit an amended draft to the same
committee (2 months after the vote or the negative opinion). -/
def amendedDraftDeadline (hol : List Date) (vote : Date) : Nat := periodEnd hol vote (.months 2)

/-- Art. 5(3) and 5(4) third subparagraph: last day to refer the draft to the appeal committee
(1 month after the vote or the negative opinion). -/
def appealReferralDeadline (hol : List Date) (vote : Date) : Nat := periodEnd hol vote (.months 1)

/-- Art. 5(5): window for submitting anti-dumping measures to the appeal committee (14 days at
the earliest, 1 month at the latest after the committee meeting). -/
def antiDumpingSubmissionWindow (hol : List Date) (meeting : Date) : Nat × Nat :=
  (meeting.toDays + 14, periodEnd hol meeting (.months 1))

/-- Art. 5(5), second subparagraph: both successive windows run from day 14 to the
    one-month deadline, each from its own starting event. -/
def inAntiDumpingWindow (hol : List Date) (start event : Date) : Bool :=
  let window := antiDumpingSubmissionWindow hol start
  decide (window.1 ≤ event.toDays ∧ event.toDays ≤ window.2)

/-- Arts. 3(7) and 5(3) to (5): timing of a meeting on a draft referred after
    examination. An ordinary referral may justify meeting before day 14. The special
    rule for a mandatory referral replaces both bounds, with no early-meeting proviso.
    Assumes the referral itself is valid. Exceptional adoption under Art. 7 is separate. -/
def appealMeetingInTime (hol : List Date) (outcome : Outcome) (submission meeting : Date)
    (justifiedEarly : Bool := false) : Bool :=
  match outcome with
  | .referToAppeal => inAntiDumpingWindow hol submission meeting
  | .cannotAdopt =>
    let first := if justifiedEarly then submission.toDays else appealEarliestMeeting submission
    decide (first ≤ meeting.toDays ∧ meeting.toDays ≤ appealLatestMeeting hol submission)
  | .mayAdopt | .mustAdopt => false

/-- Art. 5(5): dates of the Commission's steps and of the appeal meeting. A missing
    consultation means the Commission did not consult the Member States. The dates of
    informing the committee members and submitting the draft are recorded separately. -/
structure AntiDumpingReferral where
  committeeMeeting : Date
  consultationsCompleted : Option Date
  membersInformed : Date
  draftSubmitted : Date
  appealMeeting : Date
  basicActDeadlinesMet : Bool
  deriving Repr

/-- Art. 5(5): did the Commission consult after the first meeting and by the time it
    communicated results and submitted the draft? Dates have day precision, so steps
    on the same day are assumed to follow the required sequence. -/
def AntiDumpingReferral.consulted (r : AntiDumpingReferral) : Bool :=
  r.consultationsCompleted.any fun d =>
    decide (r.committeeMeeting ≤ d ∧ d ≤ r.membersInformed ∧ d ≤ r.draftSubmitted)

/-- Art. 5(5): check the special procedure through the appeal meeting. No assessment
    under this paragraph for any other vote, even on an anti-dumping draft. The later
    opinion and its consequences are governed by Art. 6. -/
def AntiDumpingReferral.check (r : AntiDumpingReferral) (hol : List Date)
    (ctx : Context) (b : Ballot) : Option Bool :=
  if examinationOutcome ctx b = .referToAppeal then
    some (r.consulted && r.basicActDeadlinesMet &&
      inAntiDumpingWindow hol r.committeeMeeting r.membersInformed &&
      inAntiDumpingWindow hol r.committeeMeeting r.draftSubmitted &&
      appealMeetingInTime hol .referToAppeal r.draftSubmitted r.appealMeeting)
  else none

/-- Art. 5(5): subject matter alone never triggers mandatory referral. It also
    requires no opinion and opposition by a simple majority. -/
theorem mandatory_referral_iff (ctx : Context) (b : Ballot) :
    examinationOutcome ctx b = .referToAppeal ↔
      examinationOpinion ctx.allParticipate b = .noOpinion ∧
        ctx.subject = .antiDumping ∧ MajorityOpposes b := by
  cases h : examinationOpinion ctx.allParticipate b <;> simp [examinationOutcome, h]
  split <;> simp_all

/-- Art. 5(5): the appeal meeting takes place at least 28 days after the committee
    meeting, even if the draft is submitted at the earliest opportunity. -/
theorem AntiDumpingReferral.minimum_interval (r : AntiDumpingReferral) (hol : List Date)
    (ctx : Context) (b : Ballot) (h : r.check hol ctx b = some true) :
    r.committeeMeeting.toDays + 28 ≤ r.appealMeeting.toDays := by
  unfold check at h
  split at h
  · simp only [Option.some.injEq, Bool.and_eq_true, appealMeetingInTime,
      inAntiDumpingWindow, antiDumpingSubmissionWindow] at h
    have first := (of_decide_eq_true h.1.2).1
    have second := (of_decide_eq_true h.2).1
    omega
  · contradiction

/-- Art. 5(5), last sentence: observing the two windows cannot excuse missing
    a deadline in the relevant basic act. -/
theorem AntiDumpingReferral.basic_act_required (r : AntiDumpingReferral) (hol : List Date)
    (ctx : Context) (b : Ballot) (h : r.basicActDeadlinesMet = false) :
    r.check hol ctx b ≠ some true := by
  simp [check, h]

/-! ## Monotonicity relation -/

/-- Order of votes: against, abstention, in favour. -/
def voteRank : Vote → Nat
  | .against => 0
  | .abstain => 1
  | .inFavour => 2

/-- `MoreFavourable b b'`: same members and populations, and each vote in `b'` is at least as
favourable to the draft as in `b` (against to abstention or in favour, abstention to in
favour). -/
inductive MoreFavourable : Ballot → Ballot → Prop where
  | nil : MoreFavourable [] []
  | cons {p : Nat} {v v' : Vote} {b b' : Ballot} :
      voteRank v ≤ voteRank v' → MoreFavourable b b' → MoreFavourable ((p, v) :: b) ((p, v') :: b')

theorem MoreFavourable.improves {b b' : Ballot} (h : MoreFavourable b b') : Improves b b' := by
  induction h with
  | nil => exact .nil
  | @cons p v v' _ _ hv _ ih =>
    refine .cons (fun h1 => ?_) ih
    subst h1; cases v' <;> simp_all [voteRank]

theorem MoreFavourable.againstCount_ge {b b' : Ballot} (h : MoreFavourable b b') :
    againstCount b' ≤ againstCount b := by
  induction h with
  | nil => exact Nat.le_refl _
  | @cons p v v' _ _ hv _ ih =>
    simp only [againstCount]
    cases v <;> cases v' <;> simp_all [voteRank] <;> omega

theorem MoreFavourable.againstPop_ge {b b' : Ballot} (h : MoreFavourable b b') :
    againstPop b' ≤ againstPop b := by
  induction h with
  | nil => exact Nat.le_refl _
  | @cons p v v' _ _ hv _ ih =>
    simp only [againstPop]
    cases v <;> cases v' <;> simp_all [voteRank] <;> omega

theorem yesCount_add_againstCount_le (b : Ballot) : yesCount b + againstCount b ≤ members b := by
  induction b with
  | nil => simp [yesCount, againstCount, members]
  | cons x b ih =>
    obtain ⟨p, v⟩ := x
    simp only [members, List.length_cons] at *
    cases v <;> simp [yesCount, againstCount] <;> omega

theorem qmvAgainst_anti {all : Bool} {b b' : Ballot} (h : MoreFavourable b b')
    (hq : QmvAgainst all b') : QmvAgainst all b := by
  have h1 := h.againstCount_ge; have h2 := h.againstPop_ge
  have h3 := h.improves.members_eq; have h4 := h.improves.totalPop_eq
  unfold QmvAgainst at *
  refine ⟨by omega, fun ha => ?_, by omega⟩
  have := hq.2.1 ha; omega

theorem majorityOpposes_anti {b b' : Ballot} (h : MoreFavourable b b') (hq : MajorityOpposes b') :
    MajorityOpposes b := by
  have h1 := h.againstCount_ge; have h3 := h.improves.members_eq
  unfold MajorityOpposes at *; omega

/-! ## Theorems -/

/-- Art. 5(3): after a negative opinion of the examination committee, and without referral to
the appeal committee (and outside Art. 7), the Commission can never adopt the draft. -/
theorem negative_no_adoption (ctx : Context) (b : Ballot)
    (h : examinationOpinion ctx.allParticipate b = .negative) :
    finalOutcome ctx b none = .cannotAdopt := by
  simp [finalOutcome, examinationOutcome, h]

/-- Art. 5(3): a negative opinion blocks whatever the subject matter and the basic act say. -/
theorem negative_blocks (ctx : Context) (b : Ballot)
    (h : examinationOpinion ctx.allParticipate b = .negative) :
    examinationOutcome ctx b ≠ .mustAdopt ∧ examinationOutcome ctx b ≠ .mayAdopt := by
  simp [examinationOutcome, h]

/-- Art. 5(4)(b): where the basic act so provides, "no opinion" bars adoption. -/
theorem noOpinion_blocks_of_basicAct (ctx : Context) (b : Ballot) (hb : ctx.noOpinionBars = true)
    (h : examinationOpinion ctx.allParticipate b = .noOpinion) :
    (examinationOutcome ctx b).rank = 0 := by
  unfold examinationOutcome; rw [h]
  simp only
  split
  · rfl
  · simp [NoOpinionBarred, hb, Outcome.rank]

/-- Art. 5(4)(a): for taxation, financial services, health and safety and multilateral safeguard
measures, "no opinion" bars adoption. -/
theorem noOpinion_blocks_of_sensitive (ctx : Context) (b : Ballot)
    (hs : ctx.subject.sensitive = true)
    (h : examinationOpinion ctx.allParticipate b = .noOpinion) :
    examinationOutcome ctx b = .cannotAdopt := by
  have hna : ctx.subject ≠ .antiDumping := by
    intro h'; rw [h'] at hs; simp [Subject.sensitive] at hs
  unfold examinationOutcome; rw [h]
  simp [hna, NoOpinionBarred, hs]

/-- Art. 5(4) first subparagraph: outside the three exceptions (and Art. 5(5)), "no opinion"
lets the Commission adopt. -/
theorem noOpinion_mayAdopt (ctx : Context) (b : Ballot)
    (h : examinationOpinion ctx.allParticipate b = .noOpinion)
    (hn : ¬ NoOpinionBarred ctx b) : examinationOutcome ctx b = .mayAdopt := by
  have hm : ¬ MajorityOpposes b := fun h' => hn (Or.inr (Or.inr h'))
  unfold examinationOutcome; rw [h]
  simp [hm, hn]

/-- Art. 6(3) second subparagraph: in the appeal committee "no opinion" lets the Commission
adopt, even in the Art. 5(4)(a) areas, except for multilateral safeguard measures (Art. 6(4)). -/
theorem appeal_noOpinion_mayAdopt (ctx : Context) (b : Ballot)
    (hs : ctx.subject ≠ .multilateralSafeguard)
    (h : examinationOpinion ctx.allParticipate b = .noOpinion) :
    appealOutcome ctx b = .mayAdopt := by
  simp [appealOutcome, h, hs]

/-- Art. 6(4): for definitive multilateral safeguard measures, only a positive opinion of the
appeal committee allows adoption. -/
theorem safeguard_needs_positive (ctx : Context) (b : Ballot)
    (hs : ctx.subject = .multilateralSafeguard) :
    (appealOutcome ctx b).rank ≠ 0 ↔ examinationOpinion ctx.allParticipate b = .positive := by
  unfold appealOutcome
  cases examinationOpinion ctx.allParticipate b <;> simp [hs, Outcome.rank]

/-- With all Member States voting, a ballot never gives both a qualified majority for and a
qualified majority against. -/
theorem not_positive_and_negative (b : Ballot) : ¬ (Qmv b ∧ QmvAgainst true b) := by
  intro ⟨hp, hn⟩
  have := yesCount_add_againstCount_le b
  unfold Qmv QmvConditions at hp
  unfold QmvAgainst at hn
  have h15 := hn.2.1 rfl
  omega

/-- The "no opinion" region is exactly the gap between a qualified majority for and a qualified
majority against. -/
theorem examinationOpinion_noOpinion_iff (all : Bool) (b : Ballot) :
    examinationOpinion all b = .noOpinion ↔ ¬ Adopted .qmv all b ∧ ¬ QmvAgainst all b := by
  unfold examinationOpinion
  by_cases h1 : Adopted .qmv all b <;> by_cases h2 : QmvAgainst all b <;> simp [h1, h2]

/-- With all Member States voting, a negative opinion is exactly a qualified majority against
(the positive test, applied first, can never mask it). -/
theorem examinationOpinion_negative_iff (b : Ballot) :
    examinationOpinion true b = .negative ↔ QmvAgainst true b := by
  unfold examinationOpinion
  by_cases h1 : Adopted .qmv true b <;> by_cases h2 : QmvAgainst true b <;> simp [h1, h2]
  exact not_positive_and_negative b ⟨h1, h2⟩

/-- A vote can be neither positive nor negative: if every Member State abstains, the committee
delivers no opinion. -/
theorem allAbstain_noOpinion :
    examinationOpinion true (ballot2026 fun _ => .abstain) = .noOpinion := by decide

/-- Monotonicity: making votes more favourable to the draft never makes the outcome of the
examination committee less favourable to adoption. -/
theorem examinationOutcome_mono (ctx : Context) {b b' : Ballot} (h : MoreFavourable b b') :
    (examinationOutcome ctx b).rank ≤ (examinationOutcome ctx b').rank := by
  have hq := @adopted_mono .qmv (by decide) ctx.allParticipate _ _ h.improves
  have hn := @qmvAgainst_anti ctx.allParticipate _ _ h
  have hm := majorityOpposes_anti h
  unfold examinationOutcome examinationOpinion
  by_cases p : Adopted .qmv ctx.allParticipate b
  · simp [p, hq p, Outcome.rank]
  by_cases n : QmvAgainst ctx.allParticipate b
  · simp only [p, n, ↓reduceIte, Outcome.rank]; exact Nat.zero_le _
  by_cases p' : Adopted .qmv ctx.allParticipate b'
  · simp only [p, n, p', ↓reduceIte]; split <;> (try split) <;> simp [Outcome.rank]
  have n' : ¬ QmvAgainst ctx.allParticipate b' := fun h' => n (hn h')
  simp only [p, n, p', n', ↓reduceIte]
  by_cases a : ctx.subject = .antiDumping ∧ MajorityOpposes b
  · simp only [a, and_self, ↓reduceIte, Outcome.rank]; exact Nat.zero_le _
  have a' : ¬ (ctx.subject = .antiDumping ∧ MajorityOpposes b') := fun h' => a ⟨h'.1, hm h'.2⟩
  simp only [a, a', ↓reduceIte]
  by_cases r : NoOpinionBarred ctx b
  · simp only [r, ↓reduceIte, Outcome.rank]; exact Nat.zero_le _
  have r' : ¬ NoOpinionBarred ctx b' := by
    intro h'; apply r; unfold NoOpinionBarred at *
    rcases h' with h' | h' | h'
    · exact Or.inl h'
    · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr (hm h'))
  simp only [r, r', ↓reduceIte]; exact Nat.le_refl _

/-- Monotonicity in the appeal committee. -/
theorem appealOutcome_mono (ctx : Context) {b b' : Ballot} (h : MoreFavourable b b') :
    (appealOutcome ctx b).rank ≤ (appealOutcome ctx b').rank := by
  have hq := @adopted_mono .qmv (by decide) ctx.allParticipate _ _ h.improves
  have hn := @qmvAgainst_anti ctx.allParticipate _ _ h
  unfold appealOutcome examinationOpinion
  by_cases p : Adopted .qmv ctx.allParticipate b
  · simp [p, hq p, Outcome.rank]
  by_cases n : QmvAgainst ctx.allParticipate b
  · simp only [p, n, ↓reduceIte, Outcome.rank]; exact Nat.zero_le _
  by_cases p' : Adopted .qmv ctx.allParticipate b'
  · simp only [p, n, p', ↓reduceIte]; split <;> simp [Outcome.rank]
  have n' : ¬ QmvAgainst ctx.allParticipate b' := fun h' => n (hn h')
  simp only [p, n, p', n', ↓reduceIte]; exact Nat.le_refl _

/-- Art. 4(2): in the advisory procedure the opinion never binds the Commission. -/
theorem advisory_never_binds (b : Ballot) : advisoryOutcome b = .mayAdopt := rfl

/-- Art. 7: exceptional adoption is only ever needed (and available) where the examination
committee's vote bars adoption; it never applies after a positive opinion or a free no
opinion. -/
theorem exceptional_only_when_barred (ctx : Context) (g : Option UrgencyGround) (b : Ballot)
    (h : mayAdoptExceptionally ctx g b = true) : examinationOutcome ctx b = .cannotAdopt := by
  simp only [mayAdoptExceptionally, Bool.and_eq_true, beq_iff_eq] at h
  exact h.2

/-- Art. 8(4): under the examination procedure, an immediately applicable act survives the
committee's opinion unless that opinion is negative; under the advisory procedure it always
survives. -/
theorem art8_survives (examination : Bool) (op : Opinion) :
    art8RemainsInForce examination op = false ↔ examination = true ∧ op = .negative := by
  cases examination <;> cases op <;> simp [art8RemainsInForce]

/-- Art. 3(7): the window for the appeal committee meeting is never empty (14 days at the
earliest, 6 weeks at the latest). -/
theorem appealWindow_nonempty (hol : List Date) (referral : Date) :
    appealEarliestMeeting referral ≤ appealLatestMeeting hol referral := by
  have := lastDay_le_periodEnd hol referral (.weeks 6)
  simp only [Period.lastDay] at this
  unfold appealEarliestMeeting appealLatestMeeting; omega

/-- Art. 8(3): the time limit for submitting an immediately applicable act to the committee
never ends before the 14th day after its adoption. -/
theorem art8_submission_after_adoption (hol : List Date) (adoption : Date) :
    adoption.toDays + 14 ≤ art8SubmissionDeadline hol adoption :=
  days_le_periodEnd hol adoption 14

end EuLaw.Institutions.Comitology
