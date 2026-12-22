import EuLawLean.Time.Calendar

/-!
# The regulatory procedure of Decision 1999/468/EC, Art. 5, and its reading since 2011

Many acts of 1999 to 2009 refer to "Articles 5 and 7 of Decision 1999/468/EC" and only fix the
length of the period of Art. 5(6). This module models that clause once.

* Art. 5(3): measures in accordance with the opinion of the committee are adopted by the
  Commission.
* Art. 5(4): when they are not in accordance with it, or without an opinion, the Commission
  submits a proposal to the Council without delay.
* Art. 5(6): within the period laid down in the basic act, at most three months from the
  referral, the Council may act on the proposal; if it opposes it, the Commission re-examines
  it; if it has neither adopted the act nor opposed it when the period expires, the Commission
  adopts it.
* Regulation (EU) No 182/2011, Art. 13(1)(c): since 1 March 2011 a reference to Art. 5 of the
  Decision is read as a reference to the examination procedure, and the basic act is deemed to
  bar adoption without an opinion (Art. 5(4)(b) of that Regulation).

The majorities are not computed here: see `EuLaw.Institutions.Comitology`.
-/

namespace EuLaw.Institutions.RegulatoryProcedure1999

open EuLaw.Time

/-- The opinion of the committee on the draft measures. -/
inductive Opinion where
  | inAccordance
  | notInAccordance
  | noOpinion
  deriving DecidableEq, Repr

/-- What the Council has done with the proposal so far. -/
inductive CouncilStep where
  | adopted
  | opposed
  | silent
  deriving DecidableEq, Repr

/-- The state of the draft measures. -/
inductive Outcome where
  | commissionAdopts
  | councilAct
  | reexamination
  | beforeCouncil
  deriving DecidableEq, Repr

/-- Decision 1999/468/EC, Art. 5(4): a proposal goes to the Council unless the opinion
    supports the measures. -/
def referred (o : Opinion) : Bool := o != .inAccordance

/-- Decision 1999/468/EC, Art. 5(6): the period laid down is at most three months. -/
def periodAllowed (months : Nat) : Bool := decide (months ≤ 3)

/-- Decision 1999/468/EC, Art. 5(3), (4) and (6): the outcome on `today`, for a referral on
    `referral` and a period of `months` months. -/
def outcome (months : Nat) (o : Opinion) (referral today : Date) (c : CouncilStep) : Outcome :=
  if referred o then
    match c with
    | .adopted => .councilAct
    | .opposed => .reexamination
    | .silent => if referral.addMonths months < today then .commissionAdopts else .beforeCouncil
  else .commissionAdopts

/-- A supporting opinion never reaches the Council. -/
theorem supporting_opinion (m : Nat) (r t : Date) (c : CouncilStep) :
    outcome m .inAccordance r t c = .commissionAdopts := rfl

/-- An opposing Council always sends the proposal back, whatever the date. -/
theorem opposition_sends_back (m : Nat) (r t : Date) :
    outcome m .noOpinion r t .opposed = .reexamination := rfl

/-- With a silent Council, the Commission adopts exactly when the period has expired. -/
theorem silent_council (m : Nat) (r t : Date) :
    outcome m .noOpinion r t .silent = .commissionAdopts ↔ r.addMonths m < t := by
  unfold outcome
  simp only [referred]
  constructor
  · intro h
    by_cases hp : r.addMonths m < t
    · exact hp
    · simp [hp] at h
  · intro h
    simp [h]

/-- Regulation 182/2011, Arts. 5(2) to (4) and 13(1)(c): under the examination procedure with
    adoption barred for want of an opinion, only a supporting opinion opens adoption at
    committee stage. -/
def adoptableSince2011 (o : Opinion) : Bool := o == .inAccordance

/-- Want of an opinion no longer leads to adoption by lapse of time at committee stage. -/
theorem no_opinion_since_2011 : adoptableSince2011 .noOpinion = false := rfl

/-- Adoption without the Council under the old procedure and adoption at committee stage under
    the new one coincide. -/
theorem same_direct_adoption (o : Opinion) : adoptableSince2011 o = !referred o := by
  cases o <;> rfl

end EuLaw.Institutions.RegulatoryProcedure1999
