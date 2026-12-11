import EuLawLean.Competition.Reg2988_74
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 2988/95: protection of the financial interests

## Sources

* Council Regulation (EC, Euratom) No 2988/95 of 18 December 1995 on the protection of the
  European Communities financial interests, OJ L 312, 23.12.1995, p. 1, CELEX 31995R2988, ELI
  <http://data.europa.eu/eli/reg/1995/2988/oj>.
* Consolidated version 01995R2988-19951223, retrieved from CELLAR on 11 December 2026,
  <http://publications.europa.eu/resource/celex/01995R2988-19951223>. The Regulation has never
  been amended. The consolidated version differs from the text of 1995 only by the corrigendum
  in OJ L 36, 10.2.1998, p. 16, which adds to Art. 7 the "persons who have taken part in the
  irregularity".
* Time limits are computed with Regulation (EEC, Euratom) No 1182/71
  (`EuLaw.Time.Reg1182_71`). The suspension intervals are those of
  `EuLaw.Competition.Reg2988_74`.

## Case law of the Court of Justice

Each ruling was read in the text of the judgment on CELLAR on 11 December 2026.

* C-295/02 Gerken (1 July 2004): Art. 2(2), a less severe penalty provision adopted after the
  irregularity must be applied retroactively.
* C-279/05 Vonk Dairy Products (11 January 2007): Art. 3(1), an irregularity is continuous or
  repeated where the operator derives economic advantages from a body of similar transactions
  which infringe the same provision.
* C-278/07 to C-280/07 Josef Vosding Schlacht-, Kühl- und Zerlegebetrieb and Others
  (29 January 2009): the limitation period of Art. 3(1) applies to administrative measures as
  well as penalties, and to irregularities committed before the Regulation entered into force;
  longer national periods under Art. 3(3) may come from general provisions predating the
  Regulation.
* C-367/09 SGS Belgium and Others (28 October 2010): Arts. 5 and 7 alone are no basis for a
  penalty; the basis is a sectoral rule or, failing that, national law, adopted before the
  irregularity; a penalty on a person within Art. 7 needs a clear and unambiguous basis.
* C-201/10 and C-202/10 Ze Fu Fleischhandel and Vion Trading (5 May 2011): a 30-year national
  period under Art. 3(3) is disproportionate, and the four-year period then applies.
* C-465/10 Chambre de commerce et d'industrie de l'Indre (21 December 2011): there is an
  irregularity even where the authority could not have been unaware of it; same ruling on the
  30-year period.
* C-52/14 Pfeifer & Langen (11 June 2015): competent authority, notification, precision of
  the interrupting act; repeated irregularities must be less than four years apart; the
  absolute limit of twice the period runs from the day the irregularity ceases and is not
  interrupted.
* C-59/14 Firma Ernst Kollmer Fleischimport und -export (6 October 2015): the period starts
  when both the act or omission and the prejudice have occurred.
* C-584/15 Glencore Céréales France (2 March 2017): the period starts on the later of the act
  or omission and the prejudice; the absolute limit applies to administrative measures; a
  longer national period applies to claims not yet time-barred when it entered into force.
* C-436/15 Alytaus regiono atliekų tvarkymo centras (15 June 2017): for a multiannual
  programme the period cannot expire before the programme is definitively terminated; the rule
  only extends the period.

## Modelled

* Art. 1: definition of an irregularity.
* Art. 2(2): legal basis prior to the irregularity, and retroactive application of the less
  severe penalty. Art. 2(1), (3) and (4) are modelled at the end of the module.
* Art. 3: limitation in proceedings (period, start, interruption, absolute limit, multiannual
  programmes), period for implementing a penalty decision, longer national periods.
* Art. 4: administrative measures, limited to the advantage plus interest; artificially
  created conditions; measures are not penalties.
* Art. 5: administrative penalties and the role of intent and negligence.
* Art. 6: suspension during criminal proceedings, resumption, account taken of the criminal
  penalty.
* Art. 7: persons to whom measures and penalties may apply.
* Art. 9: checks by the Commission, and the conditions for checks on the spot.
* Art. 10: later adoption of the general rules on checks on the spot (Regulation 2185/96).
* Art. 11: entry into force on 26 December 1995.

Art. 8 (checks by the Member States) is modelled at the end of the module.

## Assumptions

* Periods are in whole years and end, under Art. 3(1) and (2)(c) of Reg 1182/71, on the same
  date of the year of expiry (`yearsEnd`). The Art. 3(4) roll-over to the next working day is
  not applied, as in `EuLaw.Competition.Reg2988_74`.
* A sectoral period under Art. 3(1) outside the range of three to four years is brought back
  into that range.
* The start of the period for a continuous or repeated irregularity is the day it ceases or,
  if later, the day of the prejudice: before the prejudice there is no completed irregularity
  (C-59/14).
* Interrupting acts are given in chronological order. An act counts only if it is notified
  while the period is still running. For a multiannual programme the period is taken to run
  until the programme ends, so an act notified before that day counts.
* Suspension under Art. 6(1) is counted in days, from the first day of an interval to its last
  day, exclusive. Intervals do not overlap and lie after the start of the period. Days of
  suspension that fall before an interrupting act are spent, since the act starts a full
  period afresh.
* Art. 3(1), fourth subparagraph, "except where the administrative procedure has been
  suspended": the absolute limit is extended by the days of suspension (`limitWith`). The
  other reading, under which the absolute limit falls away once the procedure has been
  suspended, is `limitAlt`; it never gives an earlier day (`limitWith_le_limitAlt`).
* The multiannual programme rule ("in any case") prevails over the absolute limit.
* A longer national period under Art. 3(3) replaces the length of the period only; the start,
  interruption and absolute limit of Art. 3(1) keep applying, with twice the national period
  as the absolute limit. The Court has ruled out 30 years; longer periods are ruled out here
  for the same reason, and for shorter ones proportionality is an input.
* Art. 3(2): national law decides which events interrupt or suspend the implementation
  period; an interruption is taken to start the period afresh and a suspension to stop the
  clock. The case law on proportionality concerns Art. 3(1) and is not applied to Art. 3(2).
* Art. 2(2): a provision is "prior to the irregularity" if adopted before the day of the
  irregularity; a provision of the same day is not counted.
* Art. 4(2) is read as capping the loss of a security at the advantage plus interest.
* Art. 6(4): "at least equivalent" is read as applying to the criminal and administrative
  penalties taken together.
* Amounts are in cents. Flat-rate interest and surcharges are in basis points of the amount,
  rounded down to the cent.
-/

namespace EuLaw.Budget.FinancialInterests

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Competition.Reg2988_74 (Interval yearsEnd suspendedBetween suspendedFrom)

/-! ## Arts. 10 and 11: dates -/

/-- Publication in OJ L 312 of 23 December 1995. -/
def published : Date := ⟨1995, 12, 23⟩

/-- Art. 11: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 11: the Regulation entered into force on 26 December 1995. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1995, 12, 26⟩ := by decide

/-- Art. 10: the additional general provisions on checks and inspections on the spot were
    adopted on 11 November 1996, as Council Regulation (Euratom, EC) No 2185/96 (OJ L 292,
    15.11.1996, p. 2), whose Art. 1 refers to Art. 10. -/
def onTheSpotRulesAdopted : Date := ⟨1996, 11, 11⟩

/-- Art. 10 of Regulation 2185/96: it applies from 1 January 1997. -/
def onTheSpotRulesApply : Date := ⟨1997, 1, 1⟩

/-- Art. 10: the general provisions were adopted "later", after entry into force. -/
theorem art10_adopted_later :
    entryIntoForce < onTheSpotRulesAdopted ∧ onTheSpotRulesAdopted < onTheSpotRulesApply := by
  decide

/-! ## Art. 1: irregularity -/

/-- Art. 1(2): the two ways in which the budget is prejudiced. -/
inductive Prejudice where
  /-- Reducing or losing revenue accruing from own resources collected directly on behalf of
      the Communities. -/
  | ownResources
  /-- An unjustified item of expenditure. -/
  | unjustifiedExpenditure
  deriving DecidableEq, Repr

/-- The facts tested against the definition of Art. 1(2). -/
structure Conduct where
  /-- The act or omission infringes a provision of Community law. -/
  infringesEULaw : Bool
  /-- It is the act or omission of an economic operator. -/
  byEconomicOperator : Bool
  /-- The prejudice to the general budget or to budgets managed by the Communities which the
      act or omission "has, or would have" as its effect. -/
  prejudice : Option Prejudice
  /-- Whether the prejudice has occurred (`false`: it would have occurred). -/
  occurred : Bool := true
  /-- Whether the competent authority knew of the infringement when granting the advantage. -/
  authorityAware : Bool := false
  deriving Repr

/-- Art. 1(2): an irregularity is an infringement of Community law by an economic operator
    which has, or would have, the effect of prejudicing the budget. -/
def Conduct.isIrregularity (c : Conduct) : Bool :=
  c.infringesEULaw && c.byEconomicOperator && c.prejudice.isSome

/-- Art. 1(2), "or would have": a prejudice that has not occurred is enough. -/
theorem potential_prejudice_suffices (c : Conduct) :
    ({ c with occurred := false } : Conduct).isIrregularity = c.isIrregularity := rfl

/-- Art. 1(2) as read in C-465/10, point 2: the authority's knowledge is irrelevant. -/
theorem awareness_irrelevant (c : Conduct) (b : Bool) :
    ({ c with authorityAware := b } : Conduct).isIrregularity = c.isIrregularity := rfl

/-- Art. 1(2): without prejudice to the budget, actual or potential, there is no
    irregularity. -/
theorem no_prejudice_no_irregularity (c : Conduct) (h : c.prejudice = none) :
    c.isIrregularity = false := by
  simp [Conduct.isIrregularity, h]

/-! ## Art. 2(2): legality of penalties -/

/-- Is a provision adopted on that day prior to the irregularity? -/
def prior : Option Date → Date → Bool
  | none, _ => false
  | some d, i => decide (d < i)

/-- The source of the provision that lays down a penalty. -/
inductive BasisKind where
  /-- Sectoral rules of the Union. -/
  | sectoral
  /-- The law of the Member State where the irregularity was committed. -/
  | national
  deriving DecidableEq, Repr

/-- Art. 2(2), first sentence, as read in C-367/09, point 1: a penalty needs a provision
    adopted before the irregularity, in the sectoral rules or, where these do not yet lay it
    down, in national law. The arguments are the days of adoption, if any. -/
def penaltyBasis (sectoral national : Option Date) (irregularity : Date) : Option BasisKind :=
  if prior sectoral irregularity then some .sectoral
  else if prior national irregularity then some .national
  else none

/-- C-367/09, point 1: Arts. 5 and 7 of the Regulation are not a basis by themselves. -/
theorem no_basis_no_penalty (i : Date) : penaltyBasis none none i = none := rfl

/-- Art. 2(2), second sentence (C-295/02): the penalty under the provision in force at the
    time of the irregularity, and under a later amendment if there is one (`some 0` for a
    repeal). The less severe applies. Amounts in cents. -/
def applicablePenalty (atIrregularity : Nat) (amended : Option Nat) : Nat :=
  match amended with
  | none => atIrregularity
  | some a => min atIrregularity a

/-- Art. 2(2): an amendment never raises the penalty for an earlier irregularity. -/
theorem applicablePenalty_le (x : Nat) (a : Option Nat) : applicablePenalty x a ≤ x := by
  cases a with
  | none => exact Nat.le_refl _
  | some a => exact Nat.min_le_left ..

/-- Art. 2(2): a less severe amendment applies retroactively. -/
theorem less_severe_retroactive (x a : Nat) (h : a ≤ x) :
    applicablePenalty x (some a) = a := Nat.min_eq_right h

/-- Art. 2(2): a more severe amendment does not. -/
theorem more_severe_not_retroactive (x a : Nat) (h : x ≤ a) :
    applicablePenalty x (some a) = x := Nat.min_eq_left h

/-! ## Art. 3(1): start of the limitation period -/

/-- The later of two days. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- The dates of an irregularity. -/
structure Irregularity where
  /-- The day of the act or omission. -/
  conduct : Date
  /-- The day the prejudice occurred, where it matters (C-59/14: for an export refund, the day
      of the decision to grant it). -/
  prejudice : Option Date := none
  /-- For a continuous or repeated irregularity, the day on which it ceases. -/
  ceased : Option Date := none
  deriving Repr

/-- Art. 3(1), first subparagraph, as read in C-59/14 and C-584/15, point 3: the irregularity
    is committed on the later of the act or omission and the prejudice. -/
def Irregularity.committed (i : Irregularity) : Date :=
  match i.prejudice with
  | none => i.conduct
  | some p => later i.conduct p

/-- Art. 3(1), first and second subparagraphs: the day the period starts to run. -/
def Irregularity.start (i : Irregularity) : Date :=
  match i.ceased with
  | none => i.committed
  | some c => later c i.committed

/-- Art. 3(1), second subparagraph, as read in C-52/14, point 4: two similar transactions form
    one repeated irregularity only if the second follows the first by less than the four-year
    period. -/
def linked (a b : Date) : Bool := decide (a ≤ b ∧ b.toDays < yearsEnd 4 a)

/-- C-52/14, paragraph 66: the day a repeated irregularity ceases is the day of the last
    transaction that forms part of it. The transactions that follow `a` are given in
    chronological order; the chain stops at the first gap of four years or more. -/
def chainEnd : Date → List Date → Date
  | a, [] => a
  | a, b :: bs => if linked a b then chainEnd b bs else a

/-- A repeated irregularity never ceases before its first transaction. -/
theorem chainEnd_ge (ds : List Date) : ∀ a : Date, a.toDays ≤ (chainEnd a ds).toDays := by
  induction ds with
  | nil => intro a; exact Nat.le_refl _
  | cons b bs ih =>
    intro a
    simp only [chainEnd]
    split
    · next h =>
      have h1 : a.toDays ≤ b.toDays := by
        simp only [linked, decide_eq_true_eq] at h
        exact h.1
      exact Nat.le_trans h1 (ih b)
    · exact Nat.le_refl _

/-! ## Art. 3(1) and (3): length of the period -/

/-- Art. 3(1), first subparagraph: four years. -/
def generalYears : Nat := 4

/-- Art. 3(1), first subparagraph: sectoral rules may not go below three years. -/
def sectoralFloor : Nat := 3

/-- Art. 3(1), first subparagraph: the period under the Regulation, given the period of the
    sectoral rules, if any. -/
def regulationYears : Option Nat → Nat
  | none => generalYears
  | some n => max sectoralFloor (min n generalYears)

/-- Art. 3(1): the period under the Regulation is between three and four years. -/
theorem regulationYears_bounds (s : Option Nat) :
    3 ≤ regulationYears s ∧ regulationYears s ≤ 4 := by
  cases s with
  | none => decide
  | some n =>
    simp only [regulationYears, sectoralFloor, generalYears]
    omega

/-- A national limitation period relied on under Art. 3(3). -/
structure NationalPeriod where
  /-- Its length in years. -/
  years : Nat
  /-- The day it entered into force, where that is after the irregularity (C-584/15,
      point 5). -/
  inForce : Option Date := none
  /-- The national court's assessment of proportionality, for periods under 30 years. -/
  proportionate : Bool := true
  deriving Repr

/-- C-201/10 and C-202/10, point 2, and C-465/10, point 4: a 30-year period is
    disproportionate. -/
def disproportionateFrom : Nat := 30

/-- Art. 3(3): the national period must be longer than that of the Regulation, and
    proportionate. -/
def NationalPeriod.permitted (np : NationalPeriod) (base : Nat) : Bool :=
  decide (base < np.years) && np.proportionate && decide (np.years < disproportionateFrom)

/-- C-584/15, point 5: a national period that entered into force after the irregularity
    applies only if proceedings were not yet time-barred under Art. 3(1) on that day. `limit`
    is the day number of the last day under Art. 3(1). -/
def NationalPeriod.inTime (np : NationalPeriod) (limit : Nat) : Bool :=
  match np.inForce with
  | none => true
  | some d => decide (d.toDays ≤ limit)

/-! ## Art. 3(1): interruption, absolute limit, multiannual programmes -/

/-- An act put forward as interrupting the period (Art. 3(1), third subparagraph). -/
structure Act where
  /-- The day on which the person in question was effectively made aware of the act
      (C-52/14, point 2); `none` if never. -/
  notified : Option Date
  /-- Adopted by the authority responsible under national law for acts of investigation or
      legal proceedings, which need not be the authority that pays or recovers the sums
      (C-52/14, point 1). -/
  byCompetentAuthority : Bool := true
  /-- Relating to investigation or legal proceedings concerning the irregularity. -/
  investigationOrProceedings : Bool := true
  /-- Setting out with sufficient precision the transactions under suspicion (C-52/14,
      point 3). It need not mention a possible penalty or measure. -/
  precise : Bool := true
  deriving Repr

/-- Art. 3(1), third subparagraph: the day on which the act interrupts the period, if it
    does. -/
def Act.effective (a : Act) : Option Date :=
  if a.byCompetentAuthority && a.investigationOrProceedings && a.precise then a.notified
  else none

/-- The facts of a limitation question in proceedings. -/
structure Proceedings where
  irregularity : Irregularity
  /-- Art. 3(1), first subparagraph: the shorter period of the sectoral rules, in years. -/
  sectoralYears : Option Nat := none
  /-- Art. 3(3): the longer national period. -/
  national : Option NationalPeriod := none
  /-- Art. 3(1), third subparagraph: acts of the authorities, in chronological order. -/
  acts : List Act := []
  /-- Art. 6(1): periods during which the administrative proceedings are suspended because of
      criminal proceedings. -/
  suspensions : List Interval := []
  /-- Art. 3(1), second subparagraph: for a multiannual programme, the day on which it is
      definitively terminated, that is its end date under the rules which govern it (C-436/15,
      point 2). -/
  programmeEnd : Option Date := none
  deriving Repr

/-- The day the period starts to run. -/
def Proceedings.start (p : Proceedings) : Date := p.irregularity.start

/-- Art. 3(1), third subparagraph: the days of the acts that interrupt the period. -/
def Proceedings.interruptionDates (p : Proceedings) : List Date :=
  p.acts.filterMap Act.effective

/-- Day number of the end of the multiannual programme (0 if there is none). -/
def Proceedings.programmeDay (p : Proceedings) : Nat :=
  match p.programmeEnd with
  | none => 0
  | some e => e.toDays

/-- Art. 3(1), third subparagraph: the day from which the running period counts. Each act
    starts the period of `n` years afresh, provided it falls while the period, extended by the
    days suspended under `s` and running in any case until day `prog`, is still running. -/
def anchor (n : Nat) (s : List Interval) (prog : Nat) : Date → List Date → Date
  | a, [] => a
  | a, i :: is =>
      if a ≤ i ∧
          i.toDays ≤ max (yearsEnd n a + suspendedBetween s a.toDays i.toDays) prog then
        anchor n s prog i is
      else anchor n s prog a is

/-- The day from which the running period counts, for a period of `n` years. -/
def Proceedings.anchorWith (p : Proceedings) (n : Nat) : Date :=
  anchor n p.suspensions p.programmeDay p.start p.interruptionDates

/-- Art. 3(1), first and third subparagraphs, and Art. 6(1): last day of the period of `n`
    years, counted from the last interrupting act and extended by the later suspension. -/
def Proceedings.ordinaryEnd (p : Proceedings) (n : Nat) : Nat :=
  yearsEnd n (p.anchorWith n) + suspendedFrom p.suspensions (p.anchorWith n).toDays

/-- Art. 3(1), fourth subparagraph: last day of the absolute period of twice `n` years, which
    runs from the same day as the period itself (C-52/14, point 6), extended by the
    suspension. -/
def Proceedings.absoluteEnd (p : Proceedings) (n : Nat) : Nat :=
  yearsEnd (2 * n) p.start + suspendedFrom p.suspensions p.start.toDays

/-- Art. 3(1): day number of the last day on which a penalty or measure may be adopted, for a
    period of `n` years. For a multiannual programme, never before the programme ends
    (C-436/15, paragraphs 68 and 69). -/
def Proceedings.limitWith (p : Proceedings) (n : Nat) : Nat :=
  max (min (p.ordinaryEnd n) (p.absoluteEnd n)) p.programmeDay

/-- The other reading of the fourth subparagraph: once the procedure has been suspended under
    Art. 6(1), no absolute limit applies. -/
def Proceedings.limitAlt (p : Proceedings) (n : Nat) : Nat :=
  if p.suspensions.isEmpty then p.limitWith n else max (p.ordinaryEnd n) p.programmeDay

/-- Art. 3(1), first subparagraph: the period under the Regulation and the sectoral rules. -/
def Proceedings.baseYears (p : Proceedings) : Nat := regulationYears p.sectoralYears

/-- Art. 3(1) and (3): the period that applies, in years. A national period that is not
    permitted leaves the period of the Regulation in place (C-201/10 and C-202/10,
    point 3). -/
def Proceedings.years (p : Proceedings) : Nat :=
  match p.national with
  | none => p.baseYears
  | some np =>
      if np.permitted p.baseYears && np.inTime (p.limitWith p.baseYears) then np.years
      else p.baseYears

/-- Art. 3(1) and (3): day number of the last day on which a penalty or measure may be
    adopted. -/
def Proceedings.expiry (p : Proceedings) : Nat := p.limitWith p.years

/-- A penalty or measure adopted on day `d` comes too late. -/
def Proceedings.timeBarred (p : Proceedings) (d : Date) : Bool := decide (p.expiry < d.toDays)

/-! ## Art. 3(2) and (3): implementing the penalty decision -/

/-- Art. 3(2): three years. -/
def enforcementYears : Nat := 3

/-- The facts of a limitation question on the implementation of a penalty decision. -/
structure Enforcement where
  /-- Art. 3(2), first subparagraph: the day on which the decision becomes final. -/
  final : Date
  /-- Art. 3(3): a longer national period, in years. -/
  nationalYears : Option Nat := none
  /-- Art. 3(2), second subparagraph: the days of the events which interrupt the period under
      national law, in chronological order. -/
  interruptions : List Date := []
  /-- Art. 3(2), second subparagraph: the periods of suspension under national law. -/
  suspensions : List Interval := []
  deriving Repr

/-- Art. 3(2) and (3): the period that applies, in years. A national period that is not longer
    is disregarded. -/
def Enforcement.years (e : Enforcement) : Nat :=
  match e.nationalYears with
  | none => enforcementYears
  | some n => max enforcementYears n

/-- The day from which the running period counts. -/
def Enforcement.anchor (e : Enforcement) : Date :=
  Competition.Reg2988_74.anchor e.years e.suspensions e.final e.interruptions

/-- Art. 3(2): day number of the last day on which the decision may still be implemented. -/
def Enforcement.expiry (e : Enforcement) : Nat :=
  yearsEnd e.years e.anchor + suspendedFrom e.suspensions e.anchor.toDays

/-- Implementation on day `d` comes too late. -/
def Enforcement.timeBarred (e : Enforcement) (d : Date) : Bool := decide (e.expiry < d.toDays)

/-! ## Art. 4: administrative measures -/

/-- Art. 4(2): interest on the advantage. -/
inductive Interest where
  /-- The rules provide for no interest. -/
  | notProvided
  /-- Interest calculated under the rules, in cents. -/
  | calculated (amount : Nat)
  /-- Interest determined on a flat-rate basis, in basis points of the advantage. -/
  | flatRate (bps : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(2): the interest on an advantage, in cents, rounded down. -/
def Interest.amount (advantage : Nat) : Interest → Nat
  | .notProvided => 0
  | .calculated a => a
  | .flatRate b => advantage * b / 10000

/-- Art. 4(1): withdrawal of a wrongly obtained advantage. -/
structure Withdrawal where
  /-- The advantage wrongly obtained, in cents. -/
  advantage : Nat
  /-- Art. 4(2): interest, where so provided for. -/
  interest : Interest := .notProvided
  deriving Repr

/-- Art. 4(1), first indent, and 4(2): the amount to pay or repay. -/
def Withdrawal.amount (w : Withdrawal) : Nat := w.advantage + w.interest.amount w.advantage

/-- Art. 4(1), second indent, and 4(2): the part of a security that is lost. -/
def Withdrawal.securityLost (w : Withdrawal) (security : Nat) : Nat := min security w.amount

/-- Art. 4(3): an arrangement tested for abuse. -/
structure Arrangement where
  /-- The conditions required for the advantage were created artificially. -/
  artificialConditions : Bool
  /-- The purpose is an advantage contrary to the objectives of the Community law
      applicable. -/
  contraryToObjectives : Bool
  deriving Repr

/-- Art. 4(3): what happens to the advantage. -/
inductive AdvantageOutcome where
  /-- The advantage stands. -/
  | kept
  /-- The advantage, not yet granted, is not obtained. -/
  | notObtained
  /-- The advantage, already granted, is withdrawn. -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 4(3): artificially created conditions lead to failure to obtain the advantage or to
    its withdrawal, as the case may be. -/
def Arrangement.outcome (a : Arrangement) (granted : Bool) : AdvantageOutcome :=
  if a.artificialConditions && a.contraryToObjectives then
    if granted then .withdrawn else .notObtained
  else .kept

/-- The two kinds of response to an irregularity. -/
inductive Response where
  /-- Art. 4: an administrative measure. -/
  | measure
  /-- Art. 5: an administrative penalty. -/
  | penalty
  deriving DecidableEq, Repr

/-- Art. 4(4): measures are not penalties, so Art. 2(2) does not govern them. -/
def Response.subjectToArt2 : Response → Bool
  | .measure => false
  | .penalty => true

/-- C-278/07 to C-280/07, point 1: the limitation period of Art. 3(1) governs both. -/
def Response.subjectToLimitation : Response → Bool
  | _ => true

/-! ## Art. 5: administrative penalties -/

/-- Art. 5(1): the penalties. -/
inductive Penalty where
  /-- (a) an administrative fine. -/
  | fine
  /-- (b) an amount greater than the amounts wrongly received or evaded. -/
  | surcharge
  /-- (c) total or partial removal of an advantage granted by Community rules. -/
  | removalOfAdvantage
  /-- (d) exclusion from, or withdrawal of, the advantage for a later period. -/
  | exclusion
  /-- (e) temporary withdrawal of an approval or recognition. -/
  | withdrawalOfApproval
  /-- (f) loss of a security or deposit, or replenishment of a security wrongly released. -/
  | lossOfSecurity
  /-- (g) other penalties of a purely economic type, equivalent in nature and scope. -/
  | otherEconomic
  deriving DecidableEq, Repr

/-- The operator's degree of fault. -/
inductive Fault where
  | intentional
  | negligent
  /-- Neither intent nor negligence: an "other irregularity" under Art. 5(2). -/
  | noFault
  deriving DecidableEq, Repr

/-- A penalty considered for an irregularity. -/
structure PenaltyCase where
  fault : Fault
  penalty : Penalty
  /-- Art. 5(1)(g): the penalty is laid down in sectoral rules adopted by the Council. -/
  inCouncilSectoralRules : Bool := false
  /-- Art. 5(2): the penalty is equivalent to a criminal penalty. -/
  equivalentToCriminal : Bool := false
  /-- Art. 5(2): the penalty is essential to ensure correct application of the rules. -/
  essential : Bool := true
  /-- Art. 5(2): the penalty comes from sectoral rules existing on 26 December 1995. -/
  preexistingSectoralRule : Bool := false
  deriving Repr

/-- Art. 5: may the penalty be imposed, as far as fault and the kind of penalty go? A legal
    basis under Art. 2(2) is needed as well (`penaltyBasis`). -/
def PenaltyCase.permitted (c : PenaltyCase) : Bool :=
  (c.penalty != .otherEconomic || c.inCouncilSectoralRules) &&
    match c.fault with
    | .noFault => c.preexistingSectoralRule || (!c.equivalentToCriminal && c.essential)
    | _ => true

/-- Art. 5(1)(b): the amount wrongly received or evaded, an additional sum set as a
    percentage (in basis points, rounded down), and interest where appropriate. In cents. -/
def surcharge (wrongly bps interest : Nat) : Nat := wrongly + wrongly * bps / 10000 + interest

/-! ## Art. 6: criminal proceedings -/

/-- Art. 6(1): criminal proceedings and their link with the administrative case. -/
structure CriminalProceedings where
  initiated : Bool
  /-- Against the person concerned. -/
  samePerson : Bool
  /-- In connection with the same facts. -/
  sameFacts : Bool
  deriving Repr

/-- A financial penalty whose imposition might be suspended. -/
structure FinancialPenalty where
  /-- Art. 6(5): it forms an integral part of a financial support system and may be applied
      independently of any criminal penalty. -/
  integralToSupportSystem : Bool := false
  /-- Art. 6(5): it is equivalent to a criminal penalty. -/
  equivalentToCriminal : Bool := false
  /-- Art. 6(1): it is adopted on the basis of sectoral rules existing on 26 December 1995,
      which Art. 6 leaves untouched. -/
  preexistingSectoralRule : Bool := false
  deriving Repr

/-- Art. 6(5): paragraphs 1 to 4 do not apply to these penalties. -/
def FinancialPenalty.outsideArt6 (f : FinancialPenalty) : Bool :=
  f.integralToSupportSystem && !f.equivalentToCriminal

/-- Art. 6(1) and (5): may the competent authority suspend the imposition of the penalty? -/
def maySuspend (f : FinancialPenalty) (c : CriminalProceedings) : Bool :=
  c.initiated && c.samePerson && c.sameFacts && !f.outsideArt6 && !f.preexistingSectoralRule

/-- The state of the criminal proceedings. -/
inductive CriminalStatus where
  | pending
  /-- Art. 6(2): not continued. -/
  | notContinued
  /-- Art. 6(3): concluded. -/
  | concluded
  /-- Eleventh recital: an arrangement between the national authority and the person concerned
      may be regarded as completing the proceedings. -/
  | arrangement
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): are the suspended administrative proceedings resumed? After the
    criminal proceedings are concluded, not if general legal principles preclude it. -/
def resumes (s : CriminalStatus) (precludedByGeneralPrinciples : Bool) : Bool :=
  match s with
  | .pending => false
  | .notContinued => true
  | .concluded | .arrangement => !precludedByGeneralPrinciples

/-- Art. 6(4): the administrative penalty on resumption, in cents, given the penalty
    prescribed by Community rules and the penalty imposed by the judicial authority on the
    same person for the same facts, which may be taken into account. -/
def resumedPenalty (prescribed criminal : Nat) (takeIntoAccount : Bool) : Nat :=
  if takeIntoAccount then prescribed - criminal else prescribed

/-! ## Art. 7: persons concerned -/

/-- Art. 7, as corrected (OJ L 36, 10.2.1998, p. 16): the link between a person and the
    irregularity. -/
inductive Role where
  /-- Committed the irregularity. -/
  | committed
  /-- Took part in the irregularity. -/
  | tookPart
  /-- Under a duty to take responsibility for the irregularity. -/
  | responsible
  /-- Under a duty to ensure that it is not committed. -/
  | dutyToPrevent
  /-- None of these. -/
  | unconnected
  deriving DecidableEq, Repr

/-- A person against whom a measure or penalty is considered. -/
structure Operator where
  /-- A natural or legal person, or another entity on which national law confers legal
      capacity. -/
  legalCapacity : Bool
  role : Role
  deriving Repr

/-- Art. 7: measures and penalties may be applied to this person. -/
def Operator.withinArt7 (o : Operator) : Bool := o.legalCapacity && o.role != .unconnected

/-- Art. 7 as read in C-367/09, point 2: a penalty on such a person must rest on a clear and
    unambiguous legal basis. -/
def Operator.penalisable (o : Operator) (clearBasis : Bool) : Bool := o.withinArt7 && clearBasis

/-! ## Art. 9: checks by the Commission -/

/-- Art. 9(1): what the Commission has checked. -/
inductive CommissionCheck where
  /-- (a) the conformity of administrative practices with Community rules. -/
  | conformityOfPractices
  /-- (b) the existence of the substantiating documents and their concordance with revenue
      and expenditure. -/
  | substantiatingDocuments
  /-- (c) the circumstances in which the financial transactions are carried out and
      checked. -/
  | circumstancesOfTransactions
  deriving DecidableEq, Repr

/-- Art. 9(2): a check or inspection on the spot by the Commission. -/
structure OnTheSpot where
  /-- The day of the check. -/
  day : Date
  /-- The sectoral rules lay down conditions for the check. -/
  sectoralBasis : Bool
  /-- The day the Commission informed the Member State concerned, if it did. -/
  informed : Option Date
  deriving Repr

/-- Art. 9(2) and Art. 10: a basis in the sectoral rules or, from 1 January 1997, in
    Regulation 2185/96, whose own conditions are modelled in `Budget.OnTheSpotChecks`. -/
def OnTheSpot.hasBasis (c : OnTheSpot) : Bool :=
  c.sectoralBasis || decide (onTheSpotRulesApply ≤ c.day)

/-- Art. 9(2), second subparagraph: the Member State is informed before the check. -/
def OnTheSpot.memberStateInformed (c : OnTheSpot) : Bool :=
  match c.informed with
  | none => false
  | some d => decide (d ≤ c.day)

/-- Art. 9(2): the conditions for a check on the spot. -/
def OnTheSpot.lawful (c : OnTheSpot) : Bool := c.hasBasis && c.memberStateInformed

/-! ## Theorems: Art. 3(1) and (3), length of the period -/

/-- Art. 3(3): a national period can only lengthen the period. -/
theorem baseYears_le_years (p : Proceedings) : p.baseYears ≤ p.years := by
  unfold Proceedings.years
  split
  · exact Nat.le_refl _
  · next np _ =>
    split
    · next hc =>
      have h : p.baseYears < np.years := by
        simp only [NationalPeriod.permitted, Bool.and_eq_true, decide_eq_true_eq] at hc
        exact hc.1.1.1
      exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-- Art. 3(1) and (3): the period is never shorter than three years. -/
theorem three_le_years (p : Proceedings) : 3 ≤ p.years :=
  Nat.le_trans (regulationYears_bounds p.sectoralYears).1 (baseYears_le_years p)

/-- C-201/10 and C-202/10, points 2 and 3, and C-465/10, point 4: a national period of 30
    years or more is disregarded, and the period of the Regulation applies. -/
theorem thirty_years_precluded (p : Proceedings) (np : NationalPeriod)
    (h : p.national = some np) (h30 : 30 ≤ np.years) : p.years = p.baseYears := by
  have hp : np.permitted p.baseYears = false := by
    have : ¬ np.years < disproportionateFrom := by
      simp only [disproportionateFrom]
      omega
    simp [NationalPeriod.permitted, this]
  simp [Proceedings.years, h, hp]

/-- Art. 3(3): a national period that is not longer than that of the Regulation changes
    nothing. -/
theorem shorter_national_ignored (p : Proceedings) (np : NationalPeriod)
    (h : p.national = some np) (hs : np.years ≤ p.baseYears) : p.years = p.baseYears := by
  have hp : np.permitted p.baseYears = false := by
    have : ¬ p.baseYears < np.years := by omega
    simp [NationalPeriod.permitted, this]
  simp [Proceedings.years, h, hp]

/-! ## Theorems: Art. 3(1), limits -/

/-- The anchor is one of the dates, valid, and never before the start. -/
theorem anchor_spec (n : Nat) (s : List Interval) (prog : Nat) (is : List Date) :
    ∀ a : Date, a.Valid → (∀ i ∈ is, i.Valid) →
      (anchor n s prog a is).Valid ∧ a.toDays ≤ (anchor n s prog a is).toDays := by
  induction is with
  | nil => intro a ha _; exact ⟨ha, Nat.le_refl _⟩
  | cons i is ih =>
    intro a ha hall
    have hi : i.Valid := hall i (List.mem_cons_self ..)
    have hrest : ∀ x ∈ is, x.Valid := fun x hx => hall x (List.mem_cons_of_mem _ hx)
    simp only [anchor]
    split
    · next hc =>
      have ⟨h1, h2⟩ := ih i hi hrest
      exact ⟨h1, Nat.le_trans hc.1 h2⟩
    · exact ih a ha hrest

/-- Art. 3(1), fourth subparagraph: outside multiannual programmes, limitation takes effect
    at the latest at twice the period, extended by the suspension of Art. 6(1). -/
theorem limit_le_absolute (p : Proceedings) (n : Nat) (h : p.programmeEnd = none) :
    p.limitWith n ≤ p.absoluteEnd n := by
  have hp : p.programmeDay = 0 := by simp [Proceedings.programmeDay, h]
  unfold Proceedings.limitWith
  rw [hp]
  omega

/-- Art. 3(1): under the general four-year period, with no suspension and no multiannual
    programme, nothing can be adopted more than eight years after the start, whatever the
    interrupting acts. -/
theorem eight_year_limit (p : Proceedings) (hs : p.sectoralYears = none)
    (hn : p.national = none) (hprog : p.programmeEnd = none) (hsus : p.suspensions = []) :
    p.expiry ≤ yearsEnd 8 p.start := by
  have hy : p.years = 4 := by
    simp [Proceedings.years, hn, Proceedings.baseYears, hs, regulationYears, generalYears]
  have h := limit_le_absolute p 4 hprog
  have ha : p.absoluteEnd 4 = yearsEnd 8 p.start := by
    simp [Proceedings.absoluteEnd, hsus, suspendedFrom]
  unfold Proceedings.expiry
  rw [hy]
  omega

/-- C-52/14, point 7: interrupting acts do not move the absolute limit. -/
theorem absolute_not_interrupted (p : Proceedings) (acts : List Act) (n : Nat) :
    ({ p with acts := acts } : Proceedings).absoluteEnd n = p.absoluteEnd n := rfl

/-- The two readings of "except where the administrative procedure has been suspended": the
    reading adopted here never allows a later decision than the other one. -/
theorem limitWith_le_limitAlt (p : Proceedings) (n : Nat) : p.limitWith n ≤ p.limitAlt n := by
  unfold Proceedings.limitAlt
  split
  · exact Nat.le_refl _
  · unfold Proceedings.limitWith
    omega

/-- The two readings agree when the procedure was never suspended. -/
theorem limitAlt_eq (p : Proceedings) (n : Nat) (h : p.suspensions = []) :
    p.limitAlt n = p.limitWith n := by
  simp [Proceedings.limitAlt, h]

/-- Art. 3(1), second subparagraph (C-436/15, paragraph 68): for a multiannual programme, the
    period never expires before the programme is definitively terminated. -/
theorem programme_floor (p : Proceedings) (n : Nat) (e : Date) (h : p.programmeEnd = some e) :
    e.toDays ≤ p.limitWith n := by
  have hp : p.programmeDay = e.toDays := by simp [Proceedings.programmeDay, h]
  unfold Proceedings.limitWith
  rw [hp]
  omega

/-- C-436/15, paragraph 69: the multiannual programme rule extends the period and never
    shortens it (stated for proceedings without interrupting acts). -/
theorem programme_only_extends (p : Proceedings) (n : Nat) (h : p.acts = []) :
    ({ p with programmeEnd := none } : Proceedings).limitWith n ≤ p.limitWith n := by
  simp only [Proceedings.limitWith, Proceedings.ordinaryEnd, Proceedings.anchorWith,
    Proceedings.interruptionDates, h, List.filterMap_nil, anchor, Proceedings.absoluteEnd,
    Proceedings.start, Proceedings.programmeDay]
  omega

/-- Art. 3(1), third subparagraph: interrupting acts never shorten the period (stated for
    proceedings that were never suspended). -/
theorem interruptions_extend (p : Proceedings) (n : Nat) (hsus : p.suspensions = [])
    (hs : p.start.Valid) (hi : ∀ i ∈ p.interruptionDates, i.Valid) :
    ({ p with acts := [] } : Proceedings).limitWith n ≤ p.limitWith n := by
  have ⟨hv, hle⟩ := anchor_spec n p.suspensions p.programmeDay p.interruptionDates p.start hs hi
  have hm := lastDay_mono hs hv hle (Period.years n)
  have h0 : ∀ k, suspendedFrom p.suspensions k = 0 := by
    intro k
    rw [hsus]
    rfl
  simp only [Proceedings.limitWith, Proceedings.ordinaryEnd, Proceedings.anchorWith,
    Proceedings.interruptionDates, List.filterMap_nil, anchor, Proceedings.absoluteEnd,
    Proceedings.start, Proceedings.programmeDay, yearsEnd, h0] at hm ⊢
  omega

/-- Art. 6(1): a suspension never shortens the period (stated for proceedings without
    interrupting acts). -/
theorem suspension_extends (p : Proceedings) (n : Nat) (i : Interval) (h : p.acts = []) :
    p.limitWith n ≤
      ({ p with suspensions := i :: p.suspensions } : Proceedings).limitWith n := by
  simp only [Proceedings.limitWith, Proceedings.ordinaryEnd, Proceedings.anchorWith,
    Proceedings.interruptionDates, h, List.filterMap_nil, anchor, Proceedings.absoluteEnd,
    Proceedings.start, Proceedings.programmeDay, suspendedFrom]
  omega

/-- Art. 3(1), third subparagraph: an act never notified to the person in question does not
    interrupt the period. -/
theorem unnotified_no_effect (p : Proceedings) :
    ({ p with acts := p.acts ++ [{ notified := none }] } : Proceedings).interruptionDates =
      p.interruptionDates := by
  have h : List.filterMap Act.effective [{ notified := none }] = [] := rfl
  simp [Proceedings.interruptionDates, h]

/-- C-52/14, point 3: an act that does not identify the transactions under suspicion does not
    interrupt the period. -/
theorem imprecise_no_effect (a : Act) (h : a.precise = false) : a.effective = none := by
  simp [Act.effective, h]

/-- C-52/14, point 1: nor does an act of an authority that is not competent for acts of
    investigation or proceedings. -/
theorem incompetent_no_effect (a : Act) (h : a.byCompetentAuthority = false) :
    a.effective = none := by
  simp [Act.effective, h]

/-- Once time-barred, proceedings stay time-barred. -/
theorem timeBarred_mono (p : Proceedings) {d e : Date} (h : d ≤ e)
    (hd : p.timeBarred d = true) : p.timeBarred e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [Proceedings.timeBarred, decide_eq_true_eq] at *
  omega

/-- An irregularity of 1 March 2012 in a programme that ends on 31 December 2023. -/
def programmeCase : Proceedings :=
  { irregularity := { conduct := ⟨2012, 3, 1⟩ }, programmeEnd := some ⟨2023, 12, 31⟩ }

/-- Counterexample: the eight-year limit of the fourth subparagraph does not hold for
    multiannual programmes, where the period runs in any case until the programme ends. -/
theorem programme_beyond_absolute :
    programmeCase.absoluteEnd programmeCase.years < programmeCase.expiry := by
  decide

/-! ## Theorems: Art. 3(2) -/

/-- Art. 3(2) and (3): the implementation period is never shorter than three years. -/
theorem three_le_enforcement_years (e : Enforcement) : 3 ≤ e.years := by
  unfold Enforcement.years
  split
  · decide
  · simp only [enforcementYears]
    omega

/-- Art. 3(2): the decision can always be implemented until the end of the period counted
    from the day it became final. -/
theorem enforcement_at_least (e : Enforcement) (hf : e.final.Valid)
    (hs : ∀ i ∈ e.interruptions, i.Valid) : yearsEnd e.years e.final ≤ e.expiry := by
  have ⟨hv, hle⟩ :=
    Competition.Reg2988_74.anchor_spec e.years e.suspensions e.interruptions e.final hf hs
  have hm := lastDay_mono hf hv hle (Period.years e.years)
  unfold Enforcement.expiry Enforcement.anchor yearsEnd
  omega

/-- Once implementation is time-barred, it stays so. -/
theorem enforcement_timeBarred_mono (e : Enforcement) {d f : Date} (h : d ≤ f)
    (hd : e.timeBarred d = true) : e.timeBarred f = true := by
  have h' : d.toDays ≤ f.toDays := h
  simp only [Enforcement.timeBarred, decide_eq_true_eq] at *
  omega

/-- A penalty decision final on 1 June 2015, with an interruption under national law every
    two and a half years. -/
def chainedEnforcement : Enforcement :=
  { final := ⟨2015, 6, 1⟩,
    interruptions := [⟨2017, 12, 1⟩, ⟨2020, 6, 1⟩, ⟨2022, 12, 1⟩] }

/-- Counterexample: Art. 3(2) has no absolute limit of twice the period, unlike the fourth
    subparagraph of Art. 3(1). Whether national law sets one is for that law. -/
theorem enforcement_no_absolute_limit :
    yearsEnd (2 * chainedEnforcement.years) chainedEnforcement.final <
      chainedEnforcement.expiry := by
  decide

/-! ## Theorems: Arts. 4 to 7 and 9 -/

/-- Art. 4(2): the measure is limited to the advantage plus interest. -/
theorem withdrawal_limited (w : Withdrawal) :
    w.amount = w.advantage + w.interest.amount w.advantage := rfl

/-- Art. 4(2): no interest unless it is provided for. -/
theorem no_interest_unless_provided (w : Withdrawal) (h : w.interest = .notProvided) :
    w.amount = w.advantage := by
  simp [Withdrawal.amount, h, Interest.amount]

/-- Art. 4(2): the security lost never exceeds the advantage plus interest, nor the
    security. -/
theorem securityLost_le (w : Withdrawal) (security : Nat) :
    w.securityLost security ≤ w.amount ∧ w.securityLost security ≤ security := by
  unfold Withdrawal.securityLost
  omega

/-- Art. 4(3): without artificially created conditions, the advantage is kept. -/
theorem genuine_arrangement_kept (a : Arrangement) (granted : Bool)
    (h : a.artificialConditions = false) : a.outcome granted = .kept := by
  simp [Arrangement.outcome, h]

/-- Art. 4(4) with C-278/07 to C-280/07, point 1: a measure escapes Art. 2(2) but not the
    limitation period. -/
theorem measure_not_penalty :
    Response.measure.subjectToArt2 = false ∧ Response.measure.subjectToLimitation = true :=
  ⟨rfl, rfl⟩

/-- Art. 5(1): with intent or negligence, every penalty of points (a) to (f) is open. -/
theorem fault_opens_listed_penalties (c : PenaltyCase) (hf : c.fault ≠ .noFault)
    (hp : c.penalty ≠ .otherEconomic) : c.permitted = true := by
  cases hfault : c.fault <;> simp_all [PenaltyCase.permitted]

/-- Art. 5(2): without fault, a penalty equivalent to a criminal penalty is excluded, save
    under the sectoral rules existing when the Regulation entered into force. -/
theorem no_fault_no_criminal_equivalent (c : PenaltyCase) (hf : c.fault = .noFault)
    (hc : c.equivalentToCriminal = true) (hpre : c.preexistingSectoralRule = false) :
    c.permitted = false := by
  simp [PenaltyCase.permitted, hf, hc, hpre]

/-- Art. 5(1)(b): the surcharge is never less than the amount wrongly received. -/
theorem le_surcharge (wrongly bps interest : Nat) : wrongly ≤ surcharge wrongly bps interest := by
  unfold surcharge
  omega

/-- Art. 6(1): no suspension without criminal proceedings against the same person on the same
    facts. -/
theorem no_suspension_without_link (f : FinancialPenalty) (c : CriminalProceedings)
    (h : c.initiated = false ∨ c.samePerson = false ∨ c.sameFacts = false) :
    maySuspend f c = false := by
  rcases h with h | h | h <;> simp [maySuspend, h]

/-- Art. 6(5): penalties that are an integral part of a support system, and not equivalent to
    criminal penalties, are never suspended under Art. 6. -/
theorem support_system_penalty_not_suspended (f : FinancialPenalty) (c : CriminalProceedings)
    (h1 : f.integralToSupportSystem = true) (h2 : f.equivalentToCriminal = false) :
    maySuspend f c = false := by
  simp [maySuspend, FinancialPenalty.outsideArt6, h1, h2]

/-- Art. 6(2): proceedings that are not continued always lead to resumption. -/
theorem not_continued_resumes (b : Bool) : resumes .notContinued b = true := rfl

/-- Art. 6(4): the two penalties together are at least the penalty prescribed by Community
    rules. -/
theorem resumed_total_ge (prescribed criminal : Nat) (t : Bool) :
    prescribed ≤ resumedPenalty prescribed criminal t + criminal := by
  unfold resumedPenalty
  split <;> omega

/-- Art. 6(4): taking the criminal penalty into account never raises the administrative
    one. -/
theorem resumedPenalty_le (prescribed criminal : Nat) (t : Bool) :
    resumedPenalty prescribed criminal t ≤ prescribed := by
  unfold resumedPenalty
  split <;> omega

/-- Art. 7: a person with no link to the irregularity is outside the Regulation. -/
theorem unconnected_outside (o : Operator) (h : o.role = .unconnected) :
    o.withinArt7 = false := by
  simp [Operator.withinArt7, h]

/-- C-367/09, points 1 and 2: without a clear legal basis, no penalty on anyone. -/
theorem no_clear_basis_no_penalty (o : Operator) : o.penalisable false = false := by
  simp [Operator.penalisable]

/-- Art. 9(2): no check on the spot without informing the Member State beforehand. -/
theorem uninformed_check_unlawful (c : OnTheSpot) (h : c.informed = none) :
    c.lawful = false := by
  simp [OnTheSpot.lawful, OnTheSpot.memberStateInformed, h]

/-! ## Art. 2(1), (3), (4) and Art. 8: necessity, sources and checks -/

/-- Art. 2(1): administrative checks, measures and penalties are introduced only in so far as
    necessary for the proper application of Union law, and must be effective, proportionate
    and dissuasive. -/
structure Instrument where
  necessary : Bool
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving DecidableEq, Repr

def Instrument.art2_1Ok (i : Instrument) : Bool :=
  i.necessary && i.effective && i.proportionate && i.dissuasive

/-- Art. 2(3): the factors Union law weighs in fixing the nature and scope of measures and
    penalties. -/
inductive Factor where
  | natureAndSeriousness
  | advantageGrantedOrReceived
  | degreeOfResponsibility
  deriving DecidableEq, Repr

def art2_3Factors : List Factor :=
  [.natureAndSeriousness, .advantageGrantedOrReceived, .degreeOfResponsibility]

/-- Art. 2(3): a scale that ignores one of the three factors is not one Art. 2(3) allows. -/
def scaleOk (considered : List Factor) : Bool := art2_3Factors.all (· ∈ considered)

/-- Art. 2(3) and (4): who decides what. Union law fixes the nature and scope; national law
    governs the procedures, subject to Union law. -/
inductive Question where
  | natureAndScope
  | procedure
  deriving DecidableEq, Repr

inductive Source where
  | unionLaw
  | nationalLawSubjectToUnionLaw
  deriving DecidableEq, Repr

def Question.governedBy : Question → Source
  | .natureAndScope => .unionLaw
  | .procedure => .nationalLawSubjectToUnionLaw

theorem scale_needs_responsibility :
    scaleOk [.natureAndSeriousness, .advantageGrantedOrReceived] = false := by decide

/-- Art. 8(1): Member States ensure the regularity and reality of transactions involving the
    Union's financial interests. Art. 8(2): checks are appropriate to each sector and
    proportionate, take account of national practice and avoid excessive economic constraints
    or costs; nature, frequency and procedure of on-the-spot checks come from sectoral rules.
    Art. 8(3): sectoral rules ensure equivalent checks. -/
structure Checks where
  regularityAndReality : Bool
  appropriateToSector : Bool
  proportionate : Bool
  noExcessiveCosts : Bool
  frequencyFromSectoralRules : Bool
  equivalentAcrossMemberStates : Bool
  deriving DecidableEq, Repr

def Checks.ok (c : Checks) : Bool :=
  c.regularityAndReality && c.appropriateToSector && c.proportionate && c.noExcessiveCosts &&
    c.frequencyFromSectoralRules && c.equivalentAcrossMemberStates

theorem checks_need_proportionality (c : Checks) (h : c.proportionate = false) :
    c.ok = false := by
  simp [Checks.ok, h]

end EuLaw.Budget.FinancialInterests
