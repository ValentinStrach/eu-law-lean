import EuLawLean.Procurement.Thresholds
import EuLawLean.Procurement.TimeLimits

/-!
# Directive 89/665/EEC: review procedures in public procurement (Remedies Directive)

Council Directive 89/665/EEC of 21 December 1989 on the coordination of the laws, regulations and
administrative provisions relating to the application of review procedures to the award of
public supply and public works contracts, as amended by Directive 92/50/EEC, Directive 2007/66/EC
and Directive 2014/23/EU (corrigendum OJ L 63, 10.3.2016). Source: consolidated text
01989L0665-20140417 (CELLAR, 11 December 2026), the latest consolidated version;
ELI <http://data.europa.eu/eli/dir/1989/665/2014-04-17>. CELLAR has no later consolidated version.

Pending reform (not modelled): the Commission's proposal for a Public Procurement Act,
COM(2026) 590, is described in `Thresholds.lean`; its effect on this Directive is not modelled.

Not modelled beyond the docstring: Art. 1(2) (non-discrimination), Art. 1(4) (prior
notification), Art. 2(2) (separate bodies), Art. 2(4) (no general suspensive effect), Art. 2(6)
(set-aside before damages), Art. 2(8) (enforcement), Art. 4(1) (information requests).

* Art. 1(1): the Directive applies to contracts referred to in Directive 2014/24/EU (unless
  excluded under its Arts. 7 to 12, 15 to 17 and 37) and to concessions referred to in Directive
  2014/23/EU (unless excluded under its Arts. 10 to 12, 17 and 25); decisions of contracting
  authorities must be reviewable effectively and as rapidly as possible.
* Art. 1(3): review is available at least to any person having or having had an interest in
  obtaining a particular contract who has been or risks being harmed by an alleged infringement.
* Art. 1(4): a Member State may require prior notification of the authority, without affecting
  the standstill period of Art. 2a(2) or the time limits of Art. 2c.
* Art. 1(5): where review must first be sought with the authority, the application suspends the
  possibility of concluding the contract for at least 10 calendar days from the day after the
  reply is sent by fax or electronic means, or otherwise 15 days from sending or 10 days from
  receipt.
* Art. 2(1): powers to take interim measures, to set aside unlawful decisions and to award
  damages; Art. 2(3): where an independent first-instance body reviews the award decision, the
  contract cannot be concluded before the body has decided on interim measures or on the review,
  and the suspension ends no earlier than the standstill period (Arts. 2a(2), 2d(4) and (5));
  Art. 2(4): otherwise no automatic suspensive effect; Art. 2(5): interim measures may be refused
  where their negative consequences could exceed their benefits; Art. 2(6): set-aside may be
  required before damages; Art. 2(7): after conclusion, a Member State may limit the review body
  to damages; Art. 2(9): non-judicial review bodies give written reasons and are subject to
  judicial review.
* Art. 2a(2): the standstill period, with the same 10 / 15 / 10-from-receipt pattern; tenderers
  are concerned unless definitively excluded, candidates are concerned unless informed of their
  rejection before the award decision was notified; the notification states the reasons and the
  exact standstill period.
* Art. 2b: Member States may disapply the standstill where (a) no prior publication of a contract
  notice is required, (b) the only tenderer concerned is the awardee and there are no candidates
  concerned, (c) the contract is a call-off under a framework agreement (Art. 33 of Directive
  2014/24/EU) or a specific contract under a dynamic purchasing system (Art. 34). In case (c)
  the contract is ineffective where Art. 33(4)(c) or 34(6) is infringed and the value is at or
  above the Art. 4 threshold.
* Art. 2c: time limits for applying for review, at least the same 10 / 15 / 10-from-receipt
  pattern; at least 10 days from publication for decisions not notified individually.
* Art. 2d(1): ineffectiveness (a) for an unlawful direct award without prior publication, (b) for
  a breach of Art. 1(5), 2(3) or 2a(2) that deprived the applicant of pre-contractual remedies,
  combined with a breach of Directive 2014/24/EU or 2014/23/EU that affected its chances, (c) for
  call-offs under Art. 2b(c). Art. 2d(2): consequences fixed by national law; a cancellation
  limited to future obligations requires other penalties. Art. 2d(3): overriding reasons of
  general interest may maintain the contract, with alternative penalties; economic interests
  directly linked to the contract never count, other economic interests only exceptionally.
  Art. 2d(4): voluntary ex ante transparency (VEAT); Art. 2d(5): the call-off exception.
* Art. 2e: other breaches of Arts. 1(5), 2(3) and 2a(2) lead to ineffectiveness or alternative
  penalties (fines or shortening of the contract; damages are not a penalty).
* Art. 2f(1): the time limit for seeking ineffectiveness may be at least 30 days from a contract
  award notice with a justification or from information of the tenderers with reasons, and in any
  case at least 6 months from the conclusion. Art. 2f(2): otherwise national law, subject to
  Art. 2c.
* Art. 3: corrective mechanism of the Commission before conclusion, reply within 21 calendar days.
* Art. 3a: content of the VEAT notice; Art. 3b: the Advisory Committee for Public Contracts;
  Art. 4: information and annual communication of the Art. 2d(3) decisions; Art. 4a: review by
  20 December 2012; Art. 5: transposition before 21 December 1991 (Directive 2007/66/EC: by
  20 December 2009); Art. 6: addressees.

Case law (judgments read on CELLAR):
* C-81/98 *Alcatel Austria*, judgment of 28 October 1999: the decision on the bidder with whom
  the contract will be concluded must in all cases be open to review, with set-aside, before the
  contract is concluded. The judgment cites Art. 2(6) second subparagraph in its pre-2007
  numbering, now Art. 2(7). `alcatel_window` shows that the standstill period gives that window.
* C-406/08 *Uniplex (UK)*, judgment of 28 January 2010: the period for bringing proceedings runs
  from the date on which the claimant knew, or ought to have known, of the infringement. The case
  concerns Art. 1(1) as amended by Directive 92/50/EEC, before Directive 2007/66/EC added Art. 2c;
  it is modelled as `uniplexEnd`.

Assumptions:
* Counting. The Directive counts in "calendar days" "with effect from the day following" the
  event; neither the Directive nor Directive 2007/66/EC refers to Regulation 1182/71. Day `n`
  after the event is the last day of the period (as Art. 3(1) and 3(2)(b) of 1182/71). Whether
  Art. 3(4) of 1182/71 (extension to the next working day) applies is left to the Member State's
  transposition: `Counting.calendar` (no extension) or `Counting.reg1182` (extension). Both are
  minima; `calendarEnd_le_reg1182End` shows the second is never shorter.
* "Before the expiry" of the standstill: the contract may be concluded only on a day after the
  last day of the period. An application for review or for ineffectiveness is in time if made on
  or before the last day of the time limit.
* For non-electronic means, the Directive lets the Member State choose 15 days from sending or
  10 days from receipt; the choice is a parameter (`OtherMeansRule`).
* Art. 2f(1)(b) "and in any case": the six-month long-stop applies even where a 30-day period
  under Art. 2f(1)(a) has started, so the minimum end is the earlier of the two. Six months from
  the day following the conclusion is read as a period of six months from the conclusion under
  Art. 3(2)(c) of 1182/71 (same date six months later).
* Facts that need a legal assessment (prior publication required, infringement of Directive
  2014/24/EU, effect on the applicant's chances, overriding reasons) are inputs.
-/

namespace EuLaw.Procurement.Remedies

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Procurement

/-! ## Scope and standing (Art. 1) -/

/-- Art. 1(1): the instruments covered: public contracts (Directive 2014/24/EU), including
    framework agreements and dynamic purchasing systems, and concessions (Directive
    2014/23/EU). -/
inductive Instrument where
  | publicContract
  | concession
  deriving DecidableEq, Repr

/-- Art. 1(1): whether a contract is within the Directive. For a public contract the value must
    reach the Art. 4 threshold of Directive 2014/24/EU (`Thresholds.covered`); for a concession
    `concessionCovered` says whether Directive 2014/23/EU applies (Art. 8 of that Directive);
    `excluded` stands for the exclusions listed in Art. 1(1). -/
def inScope (t : Thresholds) (p : Procurement) (i : Instrument) (value : Nat)
    (concessionCovered excluded : Bool) : Bool :=
  !excluded &&
    match i with
    | .publicContract => t.covered p value
    | .concession => concessionCovered

/-- Art. 1(3): the harm required for standing. -/
inductive Harm where
  | harmed
  | risksHarm
  | noHarm
  deriving DecidableEq, Repr

/-- Art. 1(3): standing to seek review: an interest (present or past) in obtaining the contract
    and harm, actual or threatened. -/
def hasStanding (interest : Bool) (h : Harm) : Bool :=
  interest && h != .noHarm

/-! ## Counting (Arts. 1(5), 2a(2), 2c, 2d(4), 2d(5), 2f, 3(3)) -/

/-- How a Member State counts the calendar-day periods of the Directive (see the Assumptions):
    without extension, or with Art. 3(4) and 3(5) of Regulation 1182/71. -/
inductive Counting where
  | calendar
  | reg1182
  deriving DecidableEq, Repr

/-- Art. 2a(2): the means used to send the decision. -/
inductive Means where
  /-- Fax or electronic means. -/
  | electronic
  /-- Other means (post, hand delivery). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2a(2), Art. 1(5), Art. 2c, Art. 2d(5): for other means the Member State chooses between
    15 days from sending and 10 days from receipt. -/
inductive OtherMeansRule where
  | fifteenFromSending
  | tenFromReceipt
  deriving DecidableEq, Repr

/-- The choices a Member State makes in transposing the Directive (Arts. 1(5), 2a(2), 2b, 2d(3),
    2e(1)), with its public holidays. -/
structure Transposition where
  otherRule : OtherMeansRule := .fifteenFromSending
  counting : Counting := .reg1182
  holidays : List Date := []
  /-- Art. 2b(a) adopted. -/
  derogationNoNotice : Bool := true
  /-- Art. 2b(b) adopted. -/
  derogationSoleTenderer : Bool := true
  /-- Art. 2b(c) adopted. -/
  derogationCallOff : Bool := true
  /-- Art. 2d(3) adopted (overriding reasons of general interest). -/
  generalInterest : Bool := true
  deriving Repr

/-- Arts. 1(5), 2a(2), 2c, 2d, 2f, 3(3): the day number of the last day of a period running from
    the day after `event`, under the Member State's counting. -/
def endOf (m : Transposition) (event : Date) (p : Period) : Nat :=
  match m.counting with
  | .calendar => p.lastDay event
  | .reg1182 => periodEnd m.holidays event p

/-- Art. 2a(2): a communication of a decision (award decision, reply, other decision). -/
structure Communication where
  sent : Date
  received : Date
  means : Means
  deriving Repr

/-- Art. 2a(2) (also Arts. 1(5), 2c, 2d(5)): the event from which the period runs and its length
    in calendar days. -/
def minPeriod (r : OtherMeansRule) (c : Communication) : Date × Nat :=
  match c.means, r with
  | .electronic, _ => (c.sent, 10)
  | .other, .fifteenFromSending => (c.sent, 15)
  | .other, .tenFromReceipt => (c.received, 10)

/-- Art. 2a(2): the last day of the standstill period after a communication (the same pattern
    governs the suspension of Art. 1(5), the time limit of Art. 2c and Art. 2d(5)). -/
def standstillEnd (m : Transposition) (c : Communication) : Nat :=
  endOf m (minPeriod m.otherRule c).1 (.days (minPeriod m.otherRule c).2)

/-- Art. 2a(2): the contract is concluded after the expiry of the standstill period. -/
def afterStandstill (m : Transposition) (c : Communication) (concluded : Date) : Bool :=
  decide (standstillEnd m c < concluded.toDays)

/-! ## Concerned tenderers and candidates, notification (Art. 2a(2)) -/

/-- Art. 2a(2) second subparagraph: a tenderer other than the awardee. -/
structure Tenderer where
  excluded : Bool := false
  exclusionNotified : Bool := false
  exclusionHeldLawful : Bool := false
  exclusionNoLongerReviewable : Bool := false
  deriving Repr

/-- Art. 2a(2) second subparagraph: a tenderer is concerned unless definitively excluded, that
    is, excluded by a notified exclusion held lawful or no longer open to review. -/
def Tenderer.concerned (t : Tenderer) : Bool :=
  !(t.excluded && t.exclusionNotified && (t.exclusionHeldLawful || t.exclusionNoLongerReviewable))

/-- Art. 2a(2) third subparagraph: a candidate is concerned unless informed of the rejection of
    its application before the award decision was notified to the tenderers. -/
structure Candidate where
  rejectionInformedBefore : Bool := false
  deriving Repr

/-- Art. 2a(2) third subparagraph. -/
def Candidate.concerned (c : Candidate) : Bool := !c.rejectionInformedBefore

/-- Art. 2a(2) fourth subparagraph: the notification carries a summary of the relevant reasons
    (Art. 55(2) of Directive 2014/24/EU) and the exact standstill period. -/
def properNotification (summaryOfReasons statesStandstillPeriod : Bool) : Bool :=
  summaryOfReasons && statesStandstillPeriod

/-! ## Award facts and derogations (Arts. 2b, 2d) -/

/-- Art. 3a: the content of a voluntary ex ante transparency notice. Point (e) (other useful
    information) is optional. -/
structure VeatNotice where
  published : Date
  authorityDetails : Bool := true
  objectDescription : Bool := true
  justification : Bool := true
  operatorDetails : Bool := true
  deriving Repr

/-- Art. 3a(a) to (d): the mandatory content is present. -/
def VeatNotice.complete (v : VeatNotice) : Bool :=
  v.authorityDetails && v.objectDescription && v.justification && v.operatorDetails

/-- Art. 2d(3): the reason invoked for maintaining the contract. -/
inductive Reason where
  | noReason
  /-- A non-economic reason relating to a general interest. -/
  | nonEconomic
  /-- Economic interests not directly linked to the contract; they count only if ineffectiveness
      would exceptionally lead to disproportionate consequences. -/
  | economicIndirect (disproportionate : Bool)
  /-- Economic interests directly linked to the contract (delay costs, a new procedure, change
      of operator, legal obligations from ineffectiveness). -/
  | economicDirect
  deriving DecidableEq, Repr

/-- Art. 2d(3) second and third subparagraphs: whether a reason can be an overriding reason
    relating to a general interest. -/
def Reason.overriding : Reason → Bool
  | .noReason => false
  | .nonEconomic => true
  | .economicIndirect d => d
  | .economicDirect => false

/-- The facts of an award (Arts. 1(5), 2(3), 2a to 2e). -/
structure Award where
  /-- Directive 2014/24/EU or 2014/23/EU requires prior publication of a contract notice
      (Arts. 2b(a), 2d(1)(a)). -/
  noticeRequired : Bool := true
  noticePublished : Bool := true
  /-- The award decision sent to the tenderers and candidates concerned (Art. 2a(2)), if any. -/
  decision : Option Communication := none
  /-- The decision carried the summary of reasons (Art. 2a(2), Art. 2d(5)). -/
  summaryOfReasons : Bool := true
  concluded : Date
  otherTenderers : List Tenderer := []
  candidates : List Candidate := []
  /-- A call-off under a framework agreement (Art. 33) or a specific contract under a dynamic
      purchasing system (Art. 34) (Art. 2b(c)). -/
  callOff : Bool := false
  /-- Infringement of Art. 33(4)(c) or 34(6) of Directive 2014/24/EU (Art. 2b(c)). -/
  callOffInfringement : Bool := false
  /-- The value is at or above the Art. 4 threshold of Directive 2014/24/EU (Art. 2b(c)); see
      `aboveThreshold`. -/
  aboveThreshold : Bool := true
  /-- Art. 2d(4) first indent / Art. 2d(5) first indent: the authority considers the direct award
      (or the call-off) lawful. -/
  authorityConsidersLawful : Bool := false
  veat : Option VeatNotice := none
  /-- Art. 1(5): reply of the authority to an application for review made to it, if any. -/
  authorityReply : Option Communication := none
  /-- Art. 2(3): date of the decision of an independent first-instance body on interim measures
      or on the review of the award decision, where an application was made before
      conclusion. -/
  reviewDecision : Option Date := none
  /-- Art. 2d(1)(b): the breach deprived the applicant of pre-contractual remedies. -/
  deprivedOfRemedies : Bool := false
  /-- Art. 2d(1)(b): an infringement of Directive 2014/24/EU or 2014/23/EU. -/
  substantiveInfringement : Bool := false
  /-- Art. 2d(1)(b): that infringement affected the applicant's chances. -/
  affectedChances : Bool := false
  /-- Art. 2d(3): the reason invoked for maintaining the contract. -/
  reason : Reason := .noReason
  deriving Repr

/-- Art. 2b second subparagraph: the value reaches the Art. 4 threshold of Directive
    2014/24/EU. -/
def aboveThreshold (t : Thresholds) (p : Procurement) (value : Nat) : Bool := t.covered p value

/-- Art. 2b(b): the only tenderer concerned is the awardee and there are no candidates
    concerned. -/
def soleTenderer (a : Award) : Bool :=
  a.otherTenderers.all (fun t => !t.concerned) && a.candidates.all (fun c => !c.concerned)

/-- Art. 2b(a) to (c): a derogation from the standstill period adopted by the Member State
    applies. -/
def derogation (m : Transposition) (a : Award) : Bool :=
  (m.derogationNoNotice && !a.noticeRequired) ||
  (m.derogationSoleTenderer && soleTenderer a) ||
  (m.derogationCallOff && a.callOff)

/-- Art. 2a(2): the standstill period was respected. Without an award decision sent, it is
    respected only if nobody is concerned. -/
def standstillRespected (m : Transposition) (a : Award) : Bool :=
  match a.decision with
  | none => soleTenderer a
  | some c => afterStandstill m c a.concluded

/-- Art. 2a(2) with Art. 2b: the standstill obligation was breached. -/
def standstillBreach (m : Transposition) (a : Award) : Bool :=
  !derogation m a && !standstillRespected m a

/-- Art. 1(5): the contract was concluded during the suspension following an application for
    review to the authority. -/
def breach15 (m : Transposition) (a : Award) : Bool :=
  match a.authorityReply with
  | none => false
  | some r => !afterStandstill m r a.concluded

/-- Art. 2(3): conclusion is lawful only after the review body's decision and after the
    standstill period. -/
def mayConcludeDuringReview (m : Transposition) (a : Award) (decided : Date) : Bool :=
  decide (decided.toDays ≤ a.concluded.toDays) &&
    match a.decision with
    | none => true
    | some c => afterStandstill m c a.concluded

/-- Art. 2(3): the automatic suspension was breached. -/
def breach23 (m : Transposition) (a : Award) : Bool :=
  match a.reviewDecision with
  | none => false
  | some d => !mayConcludeDuringReview m a d

/-! ## Ineffectiveness (Arts. 2d, 2e) -/

/-- Art. 2d(4): the three cumulative conditions of voluntary ex ante transparency: the authority
    considers the direct award lawful, it published a notice as described in Art. 3a, and the
    contract was concluded after at least 10 calendar days from the day after publication. -/
def veatSaves (m : Transposition) (a : Award) : Bool :=
  a.authorityConsidersLawful &&
    match a.veat with
    | none => false
    | some v => v.complete && decide (endOf m v.published (.days 10) < a.concluded.toDays)

/-- Art. 2d(1)(a) with Art. 2d(4): an unlawful direct award not saved by a VEAT notice. -/
def groundA (m : Transposition) (a : Award) : Bool :=
  a.noticeRequired && !a.noticePublished && !veatSaves m a

/-- Art. 2d(1)(b): a breach of Art. 1(5), 2(3) or 2a(2) that deprived the applicant of
    pre-contractual remedies, combined with an infringement of Directive 2014/24/EU or 2014/23/EU
    that affected its chances. -/
def groundB (m : Transposition) (a : Award) : Bool :=
  (breach15 m a || breach23 m a || standstillBreach m a) &&
    a.deprivedOfRemedies && a.substantiveInfringement && a.affectedChances

/-- Art. 2d(5): the call-off exception: the authority considers the call-off lawful, sent the
    award decision with a summary of reasons, and waited for the standstill period. -/
def callOffSaved (m : Transposition) (a : Award) : Bool :=
  a.authorityConsidersLawful && a.summaryOfReasons &&
    match a.decision with
    | none => false
    | some c => afterStandstill m c a.concluded

/-- Art. 2d(1)(c) with Art. 2b second subparagraph and Art. 2d(5). -/
def groundC (m : Transposition) (a : Award) : Bool :=
  m.derogationCallOff && a.callOff && a.callOffInfringement && a.aboveThreshold &&
    !callOffSaved m a

/-- Art. 2d(1): a ground of ineffectiveness. -/
def ineffectivenessGround (m : Transposition) (a : Award) : Bool :=
  groundA m a || groundB m a || groundC m a

/-- Arts. 2d and 2e: the consequence for the contract. -/
inductive Outcome where
  /-- Art. 2d(1). -/
  | ineffective
  /-- Art. 2d(3): effects maintained, alternative penalties under Art. 2e(2). -/
  | alternativePenalties
  /-- Art. 2e(1): ineffectiveness or alternative penalties, as national law provides. -/
  | ineffectiveOrPenalties
  /-- No ineffectiveness; set-aside before conclusion and damages remain (Art. 2(1)). -/
  | effective
  deriving DecidableEq, Repr

/-- Arts. 2d(1), 2d(3), 2e(1): the outcome. -/
def outcome (m : Transposition) (a : Award) : Outcome :=
  if ineffectivenessGround m a then
    if m.generalInterest && a.reason.overriding then .alternativePenalties else .ineffective
  else if breach15 m a || breach23 m a || standstillBreach m a then .ineffectiveOrPenalties
  else .effective

/-- Art. 2d(2): retroactive cancellation of all obligations, or only of obligations still to be
    performed. -/
inductive Consequence where
  | retroactive
  | prospective
  deriving DecidableEq, Repr

/-- Art. 2d(2) second subparagraph: a prospective cancellation requires other penalties. -/
def Consequence.requiresPenalties : Consequence → Bool
  | .retroactive => false
  | .prospective => true

/-- Art. 2e(2): measures a review body may consider. -/
inductive Measure where
  | fine
  | shortening
  | damages
  deriving DecidableEq, Repr

/-- Art. 2e(2): alternative penalties are fines on the authority or shortening of the contract;
    damages are not an appropriate penalty. -/
def Measure.isAlternativePenalty : Measure → Bool
  | .fine => true
  | .shortening => true
  | .damages => false

/-! ## Time limits for review (Arts. 2c, 2f) -/

/-- Art. 2c: the last day of the minimum time limit for applying for review of a decision
    communicated to the applicant. -/
def reviewLimitEnd (m : Transposition) (c : Communication) : Nat := standstillEnd m c

/-- Art. 2c last sentence: decisions under Art. 2(1)(b) not individually notified: at least
    10 calendar days from publication. -/
def publishedDecisionLimitEnd (m : Transposition) (published : Date) : Nat :=
  endOf m published (.days 10)

/-- C-406/08 Uniplex: a national period of `days` days runs from the date on which the claimant
    knew or ought to have known of the infringement (Art. 1(1)). -/
def uniplexEnd (m : Transposition) (knew : Date) (days : Nat) : Nat :=
  endOf m knew (.days days)

/-- Art. 2c: an application is in time under any lawful transposition if made on or before the
    last day of the minimum time limit. -/
def reviewInTime (m : Transposition) (c : Communication) (filed : Date) : Bool :=
  decide (filed.toDays ≤ reviewLimitEnd m c)

/-- Art. 2f(1)(a): the event that may start the 30-day limit: a contract award notice with the
    justification of the direct award, or information of the tenderers and candidates concerned
    with a summary of reasons. -/
structure Trigger where
  date : Date
  /-- The notice includes the justification, or the information includes the summary of
      reasons (Art. 2f(1)(a) provisos). -/
  adequate : Bool
  deriving Repr

/-- Art. 2f(1)(b): the six-month long-stop from the conclusion of the contract. -/
def longStopEnd (m : Transposition) (concluded : Date) : Nat :=
  endOf m concluded (.months 6)

/-- Art. 2f(1): the last day of the shortest time limit a Member State may set for applying for
    ineffectiveness: 30 days from an adequate trigger, and in any case 6 months from
    conclusion. -/
def ineffectivenessLimitEnd (m : Transposition) (trigger : Option Trigger) (concluded : Date) :
    Nat :=
  match trigger with
  | some t => if t.adequate then min (endOf m t.date (.days 30)) (longStopEnd m concluded)
              else longStopEnd m concluded
  | none => longStopEnd m concluded

/-- Art. 2f(1): an application for ineffectiveness made on or before this day is in time under
    any lawful transposition. -/
def ineffectivenessInTime (m : Transposition) (trigger : Option Trigger) (concluded filed : Date) :
    Bool :=
  decide (filed.toDays ≤ ineffectivenessLimitEnd m trigger concluded)

/-! ## Review bodies (Art. 2) -/

/-- Art. 2(1): the powers that review bodies must have. -/
inductive Power where
  | interimMeasures
  | setAside
  | damages
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) to (c). -/
def requiredPowers : List Power := [.interimMeasures, .setAside, .damages]

/-- Art. 2(5): where the Member State so provides, interim measures may be refused when their
    probable negative consequences (`cost`) could exceed their benefits (`benefit`). -/
def mayRefuseInterim (option : Bool) (cost benefit : Nat) : Bool :=
  option && decide (benefit < cost)

/-- Art. 2(7) second subparagraph: after a lawful conclusion the Member State may limit the
    review body to damages; before conclusion, set-aside must be available (C-81/98
    Alcatel). -/
def availablePowers (limitAfterConclusion concluded : Bool) : List Power :=
  if limitAfterConclusion && concluded then [.damages] else requiredPowers

/-- Art. 2(9): a review body that is not judicial in character must give written reasons, and
    its decisions must be open to review by an independent court or tribunal. -/
def nonJudicialBodyCompliant (judicial writtenReasons judicialReview : Bool) : Bool :=
  judicial || (writtenReasons && judicialReview)

/-! ## Corrective mechanism (Art. 3) and final provisions (Arts. 3b to 6) -/

/-- Art. 3(1): the Commission may invoke the mechanism before conclusion, for a serious
    infringement in a procedure within Directive 2014/24/EU or 2014/23/EU. -/
def commissionMayInvoke (concluded serious inScope : Bool) : Bool :=
  !concluded && serious && inScope

/-- Art. 3(3): the possible replies of the Member State. -/
inductive Reply where
  | corrected
  | reasonedNoCorrection
  | suspended
  deriving DecidableEq, Repr

/-- Art. 3(3): the last day for the reply: 21 calendar days from receipt of the notification. -/
def replyDeadline (m : Transposition) (receipt : Date) : Nat :=
  endOf m receipt (.days 21)

/-- Art. 3(4) and 3(5): a further communication is due after a reasoned submission relying on
    pending review proceedings (their result) or after a suspension (when lifted). -/
def followUpDue (r : Reply) (reliesOnPendingReview : Bool) : Bool :=
  match r with
  | .corrected => false
  | .reasonedNoCorrection => reliesOnPendingReview
  | .suspended => true

/-- Art. 3b(1): the committee assisting the Commission, set up by Decision 71/306/EEC; Art. 3b(2):
    advisory procedure (Arts. 3 and 7 of Decision 1999/468/EC). -/
def committee : String := "Advisory Committee for Public Contracts"

/-- Art. 4(2): Member States communicate annually the decisions taken under Art. 2d(3). -/
def annualCommunicationOf2d3 : Bool := true

/-- Art. 4a: the Commission's review report was due no later than 20 December 2012. -/
def reviewReportDue : Date := ⟨2012, 12, 20⟩

/-- Art. 5: transposition before 21 December 1991, so the last day was 20 December 1991;
    Art. 3(1) of Directive 2007/66/EC: its amendments by 20 December 2009. -/
def transpositionDeadline : Date := ⟨1991, 12, 20⟩

/-- Art. 3(1) of Directive 2007/66/EC: transposition of the 2007 amendments. -/
def transposition2007 : Date := ⟨2009, 12, 20⟩

/-- Art. 6: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

/-! ## Theorems -/

/-- Helper (Art. 2a(2)): a period of `n` days never ends before `n` days after its event,
    whatever the counting. -/
theorem endOf_days_ge (m : Transposition) (e : Date) (n : Nat) :
    e.toDays + n ≤ endOf m e (.days n) := by
  unfold endOf
  cases m.counting with
  | calendar => simp [Period.lastDay]
  | reg1182 => exact days_le_periodEnd _ _ _

/-- Assumptions (Art. 2a(2)): counting under Regulation 1182/71 never gives a shorter period
    than plain calendar counting. -/
theorem calendarEnd_le_reg1182End (m : Transposition) (e : Date) (p : Period) :
    endOf { m with counting := .calendar } e p ≤ endOf { m with counting := .reg1182 } e p :=
  lastDay_le_periodEnd _ _ _

/-- Art. 2a(2): the standstill period never ends before 10 calendar days after the award decision
    was sent (receipt being no earlier than sending), whatever the means and the national
    choices. -/
theorem standstill_ge_10 (m : Transposition) (c : Communication)
    (hr : c.sent.toDays ≤ c.received.toDays) : c.sent.toDays + 10 ≤ standstillEnd m c := by
  unfold standstillEnd minPeriod
  cases hm : c.means <;> cases hrule : m.otherRule <;> simp only
  · exact endOf_days_ge m _ 10
  · exact endOf_days_ge m _ 10
  · have := endOf_days_ge m c.sent 15; omega
  · have := endOf_days_ge m c.received 10; omega

/-- Art. 2a(2): a contract concluded after the standstill period is concluded more than 10 days
    after the award decision was sent. -/
theorem afterStandstill_gt_10 (m : Transposition) (c : Communication) (d : Date)
    (hr : c.sent.toDays ≤ c.received.toDays) (h : afterStandstill m c d = true) :
    c.sent.toDays + 10 < d.toDays := by
  have := standstill_ge_10 m c hr
  simp only [afterStandstill, decide_eq_true_eq] at h
  omega

/-- C-81/98 Alcatel: where the standstill is respected, the award decision can be challenged
    (and set aside, Art. 2(1)(b)) on each of the 10 days after it was sent before the contract
    is concluded. -/
theorem alcatel_window (m : Transposition) (c : Communication) (d : Date)
    (hr : c.sent.toDays ≤ c.received.toDays) (h : afterStandstill m c d = true) (k : Nat)
    (hk : 1 ≤ k ∧ k ≤ 10) : c.sent.toDays + k < d.toDays ∧ availablePowers true false =
      requiredPowers := by
  have := afterStandstill_gt_10 m c d hr h
  exact ⟨by omega, rfl⟩

/-- Art. 2a(2): with the 15-day rule, non-electronic communication never ends the standstill
    earlier than electronic communication sent the same day. -/
theorem electronic_le_other (m : Transposition) (c : Communication)
    (h : m.otherRule = .fifteenFromSending) :
    standstillEnd m { c with means := .electronic } ≤
      standstillEnd m { c with means := .other } := by
  unfold standstillEnd minPeriod endOf
  simp only [h]
  cases m.counting with
  | calendar => simp [Period.lastDay]
  | reg1182 =>
    exact TimeLimits.earliestDeadline_mono m.holidays c.sent (by decide : 10 ≤ 15)

/-- Art. 2d(1)(b): a contract concluded within the standstill period, without an Art. 2b
    derogation, is ineffective where the breach deprived the applicant of pre-contractual
    remedies and was combined with an infringement of Directive 2014/24/EU that affected its
    chances, unless overriding reasons are accepted under Art. 2d(3). -/
theorem ineffective_of_standstill_breach (m : Transposition) (a : Award) (c : Communication)
    (hdec : a.decision = some c) (hin : a.concluded.toDays ≤ standstillEnd m c)
    (hder : derogation m a = false) (h1 : a.deprivedOfRemedies = true)
    (h2 : a.substantiveInfringement = true) (h3 : a.affectedChances = true)
    (hr : (m.generalInterest && a.reason.overriding) = false) :
    groundB m a = true ∧ outcome m a = .ineffective := by
  have hs : standstillBreach m a = true := by
    simp only [standstillBreach, standstillRespected, hdec, afterStandstill, hder]
    simp only [Bool.not_false, Bool.true_and, Bool.not_eq_true', decide_eq_false_iff_not]
    omega
  have hb : groundB m a = true := by simp [groundB, hs, h1, h2, h3]
  have hg : ineffectivenessGround m a = true := by simp [ineffectivenessGround, hb]
  exact ⟨hb, by simp [outcome, hg, hr]⟩

/-- Art. 2d(3): where overriding reasons are accepted, a contract with a ground of
    ineffectiveness is maintained with alternative penalties instead. -/
theorem overriding_gives_penalties (m : Transposition) (a : Award)
    (hg : ineffectivenessGround m a = true) (hm : m.generalInterest = true)
    (hr : a.reason.overriding = true) : outcome m a = .alternativePenalties := by
  simp [outcome, hg, hm, hr]

/-- Art. 2d(3) third subparagraph: economic interests directly linked to the contract never save
    it. -/
theorem economicDirect_not_overriding : Reason.overriding .economicDirect = false := rfl

/-- Art. 2e(2): damages are never an alternative penalty. -/
theorem damages_not_penalty : Measure.isAlternativePenalty .damages = false := rfl

/-- Art. 2d(4): a VEAT notice that meets its three conditions removes ground (a). -/
theorem veat_removes_groundA (m : Transposition) (a : Award) (h : veatSaves m a = true) :
    groundA m a = false := by
  simp [groundA, h]

/-- Art. 2d(4) third indent: a VEAT notice is no help if the contract is concluded within
    10 days of its publication. -/
theorem veat_too_early (m : Transposition) (a : Award) (v : VeatNotice) (hv : a.veat = some v)
    (h : a.concluded.toDays ≤ v.published.toDays + 10) : veatSaves m a = false := by
  have := endOf_days_ge m v.published 10
  simp only [veatSaves, hv, Bool.and_eq_false_iff]
  right; right
  simp only [decide_eq_false_iff_not]
  omega

/-- Art. 2f(1)(b): the minimum time limit for ineffectiveness never exceeds the six-month
    long-stop. -/
theorem ineffectivenessLimit_le_longStop (m : Transposition) (t : Option Trigger) (d : Date) :
    ineffectivenessLimitEnd m t d ≤ longStopEnd m d := by
  unfold ineffectivenessLimitEnd
  cases t with
  | none => exact Nat.le_refl _
  | some t => by_cases h : t.adequate = true <;> simp [h, Nat.min_le_right]

/-- Art. 2f(1)(a): an inadequate award notice (without the justification or reasons) does not
    start the 30-day limit. -/
theorem inadequate_trigger_ignored (m : Transposition) (t : Trigger) (d : Date)
    (h : t.adequate = false) :
    ineffectivenessLimitEnd m (some t) d = ineffectivenessLimitEnd m none d := by
  simp [ineffectivenessLimitEnd, h]

/-- C-406/08 Uniplex: later knowledge of the infringement never shortens the time to apply. -/
theorem uniplex_mono (m : Transposition) {a b : Date} (h : a ≤ b) (n : Nat) :
    uniplexEnd m a n ≤ uniplexEnd m b n := by
  unfold uniplexEnd endOf
  cases m.counting with
  | calendar =>
    have : a.toDays ≤ b.toDays := h
    simp [Period.lastDay]; omega
  | reg1182 => exact periodEnd_days_mono h m.holidays n

/-- Art. 2c: the time limit for review never ends before the standstill period (they follow the
    same pattern), so a tenderer can always apply up to the last day of the standstill. -/
theorem reviewLimit_eq_standstill (m : Transposition) (c : Communication) :
    reviewLimitEnd m c = standstillEnd m c := rfl

end EuLaw.Procurement.Remedies
