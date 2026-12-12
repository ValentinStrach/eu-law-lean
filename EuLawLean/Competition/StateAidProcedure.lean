import EuLawLean.Competition.MergerProcedure

/-!
# State aid: Art. 107(1) and 108 TFEU and the Procedural Regulation (EU) 2015/1589

Sources, retrieved from CELLAR on 10 December 2026:
* Council Regulation (EU) 2015/1589 of 13 July 2015 laying down detailed rules for the
  application of Article 108 TFEU (codification), OJ L 248, 24.9.2015, p. 9,
  <http://publications.europa.eu/resource/celex/32015R1589>. Unamended: the only consolidated
  version is 02015R1589-20150924. Art. 4(5) and (6) checked against that consolidation
  in French and the English OJ text: <https://eur-lex.europa.eu/eli/reg/2015/1589/oj/eng>.
* Commission Regulation (EC) No 794/2004 implementing it, consolidated version
  02004R0794-20250813, last amended by Commission Implementing Regulation (EU) 2025/905 of
  12 May 2025 (OJ L, 13.6.2025; corrigendum OJ L, 17.7.2026): Art. 4 (simplified notification),
  Art. 8 (time limits computed under Regulation 1182/71), Arts. 9 to 11 (recovery interest).
* Commission Regulation (EU) No 651/2014 (GBER), consolidated version 02014R0651-20230701
  (last amended by Regulation (EU) 2023/1315): Art. 3 (exemption), Art. 4 (notification
  thresholds), Art. 59 (applies until 31 December 2026).

## Status on 10 December 2026

* Regulation 2015/1589 has never been amended and no proposal to amend it is pending.
* The GBER (651/2014) applies until 31 December 2026 (Art. 59 as amended by 2023/1315). A new
  GBER was put to consultation on 25 February 2026 (comments until 23 April 2026); adoption is
  planned for the end of 2026, to apply from 1 January 2027 with a six-month adaptation period
  for existing schemes. It was not published in the Official Journal on 10 December 2026, so
  block exemption is a parameter here (`gberApplies` takes the successor's end date as input).
* 794/2004 Art. 4(1), as amended by 2025/905 and corrected in 2026: an increase of up to 20 %
  in the original budget of an existing scheme authorised or deemed compatible under the GBER is
  not an alteration of existing aid (`isAlteration`).

## Art. 107(1) TFEU: the notion of aid

Aid is "any aid granted by a Member State or through State resources in any form whatsoever
which distorts or threatens to distort competition by favouring certain undertakings or the
production of certain goods, in so far as it affects trade between Member States". Reg 2015/1589
Art. 1(a): aid is any measure fulfilling all the criteria of Art. 107(1). The criteria are
cumulative (Commission Notice on the notion of State aid, 2016/C 262/01, point 5):
1. State origin: State resources (C-379/98 PreussenElektra: a purchase obligation financed by
   private undertakings is not) and imputability to the State (C-482/99 Stardust Marine);
2. beneficiary an undertaking (economic activity);
3. selective advantage: an advantage that a market economy operator would not have granted
   (C-124/10 P EDF: the MEO test applies where the State acts as an economic operator), and
   selectivity (three-step test for schemes, C-106/09 P and C-107/09 P Gibraltar,
   C-20/15 P World Duty Free; for individual measures the identification of the advantage in
   principle allows selectivity to be presumed, C-15/14 P MOL);
4. effect on trade between Member States and (threatened) distortion of competition.
De minimis aid meeting Regulation 2023/2831 or 2023/2832 is deemed not to meet all the criteria
(their Art. 3(1)); here it negates criterion 4.

Tax rulings: C-465/20 P Commission v Ireland (Apple), 10 September 2024, upheld the 2016
decision: a ruling endorsing a profit allocation that departs from the arm's length outcome
under the national reference system grants a selective advantage. In C-885/19 P Fiat and
C-457/21 P Amazon the Court annulled the decisions because the Commission used a reference
system (an EU arm's length principle) not resulting from national law. The model takes the
reference-system tax as an input.

Airport and airline agreements: under the 2014 Aviation Guidelines (2014/C 99/03, points 53
to 66) an arrangement passes the MEO test if, ex ante, its incremental revenues are expected to
exceed its incremental costs over its duration (T-196/04 Ryanair v Commission (Charleroi)).

## Arts. 2 to 4, 9: notified aid

The Art. 4(5) time limit concerns duly notified aid. In cases of possible unlawful aid,
Art. 15(2) expressly releases the Commission from that time limit.

* Art. 2: new aid is notified in sufficient time; Art. 3 (standstill, Art. 108(3) last
  sentence TFEU): it shall not be put into effect before the Commission has taken, or is deemed
  to have taken, a decision authorising it.
* Art. 4(5): the preliminary examination decision (no aid, no objections, or opening) is taken
  within 2 months, beginning on the day following receipt of a complete notification, subject
  to an extension agreed by both parties or a shorter time limit fixed by the Commission.
* Art. 4(6) (Case 120/73 Lorenz): if no decision is taken within that period, the aid is deemed
  authorised; the Member State may implement it after giving prior notice, unless the
  Commission takes a decision within 15 working days following receipt of the notice. Deemed
  authorised aid is existing aid (Art. 1(b)(iii)).
* Art. 9(6): the Commission endeavours to close the formal investigation within 18 months of its
  opening (not binding); Art. 9(7): after that, at the Member State's request, it decides within
  2 months on the information available.
* 794/2004 Art. 8(1): time limits are computed under Regulation 1182/71 (so the 2-month period
  ends on a working day, Art. 3(4)); working days exclude Saturdays, Sundays and Commission
  holidays. The working-day helpers of `MergerProcedure` are reused.

## Arts. 16 and 17: recovery

* Art. 16(1): a negative decision on unlawful aid orders recovery, unless contrary to a general
  principle of Union law. Art. 16(2): with interest from the date the aid was at the
  beneficiary's disposal until recovery, at the rate set under 794/2004 Art. 9 (one-year money
  market rate + 100 basis points), compounded yearly (Art. 11(2)) and recalculated each year
  with the rate then in force (Art. 11(3)).
* Art. 17: limitation period of 10 years from the award; any action of the Commission (or of a
  Member State at its request) regarding the aid interrupts it and each interruption starts it
  afresh (C-276/03 P Scott: actions need not be known to the beneficiary); suspended while the
  decision is before the Court of Justice. Art. 17(3): aid for which it expired is existing aid.
  Unlike Art. 18(4) (fines), there is no absolute limit.
* National courts (C-199/06 CELF): a later positive decision does not regularise unlawful
  implementation; the beneficiary owes interest for the period of unlawfulness
  (`illegalityPeriod`).

Not modelled: compatibility under Art. 107(2) and (3) and the guidelines, the existing-aid
procedure (Arts. 21 to 23), complaints, information injunctions and fines (Arts. 7, 8, 12, 13).
-/

namespace EuLaw.Competition.StateAidProcedure

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Competition.MergerProcedure

/-! ## Art. 107(1): the four criteria -/

/-- How the advantage is assessed. Amounts in euros, rates in basis points. -/
inductive AdvantageTest where
  /-- A grant, loan waiver or other measure outside any market transaction: an advantage
      exactly when the beneficiary gets an economic benefit. -/
  | benefit (b : Bool)
  /-- MEO test for a capital injection or loan: expected return of the State's investment and
      the return a private investor would require; `pariPassu` if private investors take part
      on the same terms and with real economic significance (Notice on the notion of aid,
      points 86 to 88). -/
  | investor (expectedReturnBp requiredReturnBp : Nat) (pariPassu : Bool)
  /-- Aviation Guidelines 2014, points 53 to 66: ex ante incremental revenues and costs of an
      airport-airline arrangement over its duration. -/
  | airport (incrementalRevenue incrementalCost : Nat)
  /-- Tax ruling or tax measure: tax actually due and tax due under the national reference
      system (arm's length outcome, Apple, Fiat, Amazon). -/
  | tax (taxDue referenceTax : Nat)

/-- Whether the measure confers an economic advantage. -/
def AdvantageTest.advantage : AdvantageTest → Bool
  | .benefit b => b
  | .investor e r pp => !pp && decide (e < r)
  | .airport rev cost => decide (rev ≤ cost)
  | .tax due ref => decide (due < ref)

/-- Selectivity. -/
structure Selectivity where
  /-- An individual measure (ad hoc aid, an individual ruling): selectivity presumed once an
      advantage is found (MOL). -/
  individual : Bool
  /-- Step 1 and 2 of the Gibraltar test: the scheme derogates from the reference system by
      differentiating between undertakings in a comparable factual and legal situation. -/
  derogation : Bool
  /-- Step 3: the differentiation is justified by the nature or general scheme of the system. -/
  justified : Bool

/-- Selectivity: individual measure, or unjustified derogation. -/
def Selectivity.selective (s : Selectivity) : Bool :=
  s.individual || (s.derogation && !s.justified)

/-- A measure assessed under Art. 107(1). -/
structure Measure where
  /-- Granted directly or indirectly through State resources. -/
  stateResources : Bool
  /-- Imputable to the State. -/
  imputable : Bool
  /-- The beneficiary carries on an economic activity. -/
  undertaking : Bool
  advantage : AdvantageTest
  selectivity : Selectivity
  /-- Liable to affect trade between Member States. -/
  affectsTrade : Bool
  /-- Distorts or threatens to distort competition. -/
  distorts : Bool
  /-- Meets the conditions of the de minimis Regulation 2023/2831 or 2023/2832. -/
  deMinimis : Bool

/-- Criterion 1: State origin (resources and imputability). -/
def Measure.stateOrigin (m : Measure) : Bool := m.stateResources && m.imputable

/-- Criterion 3: selective advantage to an undertaking (criterion 2 folded in). -/
def Measure.selectiveAdvantage (m : Measure) : Bool :=
  m.undertaking && m.advantage.advantage && m.selectivity.selective

/-- Criterion 4: effect on trade and distortion of competition, excluded for de minimis aid. -/
def Measure.tradeEffect (m : Measure) : Bool := m.affectsTrade && m.distorts && !m.deMinimis

/-- Art. 107(1) TFEU and Art. 1(a) of Regulation 2015/1589: the measure is aid. -/
def Measure.isAid (m : Measure) : Bool := m.stateOrigin && m.selectiveAdvantage && m.tradeEffect

/-- The criteria are cumulative: a measure is aid exactly when all of them are met. -/
theorem isAid_iff (m : Measure) :
    m.isAid = true ↔ m.stateResources = true ∧ m.imputable = true ∧ m.undertaking = true ∧
      m.advantage.advantage = true ∧ m.selectivity.selective = true ∧ m.affectsTrade = true ∧
      m.distorts = true ∧ m.deMinimis = false := by
  simp [Measure.isAid, Measure.stateOrigin, Measure.selectiveAdvantage, Measure.tradeEffect,
    and_assoc]

/-- Any missing criterion excludes aid: no State resources (PreussenElektra). -/
theorem not_aid_of_private_resources (m : Measure) (h : m.stateResources = false) :
    m.isAid = false := by simp [Measure.isAid, Measure.stateOrigin, h]

/-- Not imputable to the State (Stardust Marine), no aid. -/
theorem not_aid_of_not_imputable (m : Measure) (h : m.imputable = false) : m.isAid = false := by
  simp [Measure.isAid, Measure.stateOrigin, h]

/-- No economic activity, no aid. -/
theorem not_aid_of_not_undertaking (m : Measure) (h : m.undertaking = false) :
    m.isAid = false := by simp [Measure.isAid, Measure.selectiveAdvantage, h]

/-- No advantage, no aid. -/
theorem not_aid_of_no_advantage (m : Measure) (h : m.advantage.advantage = false) :
    m.isAid = false := by simp [Measure.isAid, Measure.selectiveAdvantage, h]

/-- A general measure (not selective), no aid. -/
theorem not_aid_of_general (m : Measure) (h : m.selectivity.selective = false) :
    m.isAid = false := by simp [Measure.isAid, Measure.selectiveAdvantage, h]

/-- No effect on trade, no aid. -/
theorem not_aid_of_no_trade (m : Measure) (h : m.affectsTrade = false) : m.isAid = false := by
  simp [Measure.isAid, Measure.tradeEffect, h]

/-- No distortion of competition, no aid. -/
theorem not_aid_of_no_distortion (m : Measure) (h : m.distorts = false) : m.isAid = false := by
  simp [Measure.isAid, Measure.tradeEffect, h]

/-- De minimis aid is not aid within Art. 107(1). -/
theorem not_aid_of_deMinimis (m : Measure) (h : m.deMinimis = true) : m.isAid = false := by
  simp [Measure.isAid, Measure.tradeEffect, h]

/-- MEO test: an investment whose expected return reaches the return a private investor would
    require confers no advantage. -/
theorem meo_no_advantage (e r : Nat) (pp : Bool) (h : r ≤ e) :
    (AdvantageTest.investor e r pp).advantage = false := by
  simp [AdvantageTest.advantage]; intro _; omega

/-- Pari passu participation of private investors excludes an advantage, whatever the return. -/
theorem pariPassu_no_advantage (e r : Nat) : (AdvantageTest.investor e r true).advantage = false := by
  simp [AdvantageTest.advantage]

/-- An airport arrangement with positive expected incremental profit confers no advantage. -/
theorem airport_profitable_no_advantage (rev cost : Nat) (h : cost < rev) :
    (AdvantageTest.airport rev cost).advantage = false := by
  simp [AdvantageTest.advantage]; omega

/-- A tax ruling confers an advantage exactly when it lowers tax below the reference system. -/
theorem tax_advantage_iff (due ref : Nat) :
    (AdvantageTest.tax due ref).advantage = true ↔ due < ref := by
  simp [AdvantageTest.advantage]

/-- Selectivity: a derogation justified by the logic of the system is not selective, unless the
    measure is individual. -/
theorem justified_not_selective (s : Selectivity) (hi : s.individual = false)
    (hj : s.justified = true) : s.selective = false := by
  simp [Selectivity.selective, hi, hj]

/-! ## Status of a measure: existing, new, exempted (Art. 1(b), (c); GBER) -/

/-- Art. 1(b): grounds for existing aid. -/
inductive ExistingGround where
  /-- (i) aid existing before accession. -/
  | preAccession
  /-- (ii) authorised by the Commission or the Council. -/
  | authorised
  /-- (iii) deemed authorised under Art. 4(6) (Lorenz). -/
  | deemedAuthorised
  /-- (iv) limitation period expired (Art. 17(3)). -/
  | limitation
  /-- (v) became aid through the evolution of the internal market (not after liberalisation by
      Union law). -/
  | marketEvolution
  deriving DecidableEq, Repr

/-- GBER categories with notification thresholds modelled (Art. 4(1)). -/
inductive GberCategory where
  /-- Art. 4(1)(c): investment aid to SMEs. -/
  | smeInvestment
  /-- Art. 4(1)(d): consultancy aid to SMEs. -/
  | smeConsultancy
  /-- Art. 4(1)(i)(i): R&D project predominantly fundamental research. -/
  | fundamentalResearch
  /-- Art. 4(1)(i)(ii): predominantly industrial research. -/
  | industrialResearch
  /-- Art. 4(1)(i)(iii): predominantly experimental development. -/
  | experimentalDevelopment
  deriving DecidableEq, Repr

/-- GBER Art. 4(1) (as amended by 2023/1315): threshold in euros per undertaking per project.
    `doubled` is the Art. 4(1)(i)(iv) doubling for Eureka projects, Joint Undertakings and
    Art. 25(6)(d) projects (R&D only). -/
def gberThreshold (doubled : Bool) : GberCategory → Nat
  | .smeInvestment => 8250000
  | .smeConsultancy => 2200000
  | .fundamentalResearch => (if doubled then 2 else 1) * 55000000
  | .industrialResearch => (if doubled then 2 else 1) * 35000000
  | .experimentalDevelopment => (if doubled then 2 else 1) * 25000000

/-- Last day of application of the GBER 651/2014 (Art. 59). -/
def gberEnd : Date := ⟨2026, 12, 31⟩

/-- A block-exemption claim. `successorEnd` is the last day of application of a successor
    regulation (none while not adopted). -/
structure GberClaim where
  category : GberCategory
  doubled : Bool
  /-- Aid amount per undertaking per project, euros. -/
  amount : Nat
  /-- All conditions of Chapter I and the category conditions of Chapter III are met. -/
  conditionsMet : Bool
  /-- Date of grant. -/
  granted : Date

/-- GBER Arts. 3, 4 and 59: the aid is exempted from notification. -/
def GberClaim.exempted (c : GberClaim) (successorEnd : Option Date) : Bool :=
  c.conditionsMet && decide (c.amount ≤ gberThreshold c.doubled c.category) &&
    (decide (c.granted ≤ gberEnd) || match successorEnd with
      | some e => decide (c.granted ≤ e)
      | none => false)

/-- Aid above the Art. 4 threshold is never block-exempted: it must be notified. -/
theorem above_threshold_not_exempted (c : GberClaim) (s : Option Date)
    (h : gberThreshold c.doubled c.category < c.amount) : c.exempted s = false := by
  simp [GberClaim.exempted]; intro _ h'; omega

/-- Without a successor regulation, aid granted after 31 December 2026 cannot be exempted. -/
theorem no_exemption_after_expiry (c : GberClaim) (h : gberEnd < c.granted) :
    c.exempted none = false := by
  simp [GberClaim.exempted]; intro _ _; exact Nat.not_le.mpr h

/-- 794/2004 Art. 4(1) as amended by 2025/905: an alteration to an existing scheme, given its
    original budget and the increase (euros) and whether other (non purely formal) changes are
    made. An increase of up to 20 % is not an alteration. -/
def isAlteration (originalBudget increase : Nat) (otherChanges : Bool) : Bool :=
  otherChanges || decide (5 * increase > originalBudget)

/-- The legal status of a measure. -/
inductive Status where
  | notAid
  | existing (g : ExistingGround)
  /-- New aid exempted from notification (GBER or another block exemption). -/
  | exempted
  /-- New aid subject to notification (Art. 2). -/
  | notifiable
  deriving DecidableEq, Repr

/-- Classification of a measure. -/
def classify (m : Measure) (existing : Option ExistingGround) (exempt : Bool) : Status :=
  if !m.isAid then .notAid
  else match existing with
    | some g => .existing g
    | none => if exempt then .exempted else .notifiable

/-! ## Arts. 3, 4, 9: notification, standstill, Lorenz -/

/-- Decisions under Arts. 4 and 9. -/
inductive Decision where
  /-- Art. 4(2) or 9(2): the measure is not aid. -/
  | noAid
  /-- Art. 4(3) (no objections) or 9(3) (positive decision). -/
  | compatible
  /-- Art. 9(4): conditional decision. -/
  | conditional
  /-- Art. 4(4): opening of the formal investigation. -/
  | openFormal
  /-- Art. 9(5): negative decision. -/
  | negative
  deriving DecidableEq, Repr

/-- The decision allows the measure to be put into effect. -/
def Decision.authorises : Decision → Bool
  | .noAid | .compatible | .conditional => true
  | .openFormal | .negative => false

/-- A notified measure, with day numbers (`Date.toDays`) for decisions and notices. -/
structure Notified where
  /-- Receipt of the complete notification (Art. 4(5); or of the Art. 5(3) statement). -/
  complete : Date
  /-- Commission decisions, as (day, decision). -/
  decisions : List (Nat × Decision)
  /-- Day the Commission received the Member State's Art. 4(6) prior notice, if any. -/
  lorenzNotice : Option Nat

/-- Art. 4(5) and 794/2004 Art. 8: ordinary last day of the preliminary examination (2 months from the
    day following receipt of the complete notification, computed under Regulation 1182/71). -/
def prelimEnd (hol : List Date) (complete : Date) : Nat :=
  Reg1182_71.periodEnd hol complete (.months 2)

/-- Art. 4(5), fourth and fifth sentences: extension needs both consents; where appropriate
    the Commission can set a shorter time limit on its own. -/
inductive PreliminaryChangeBasis where
  | extension (commissionConsented memberStateConsented : Bool)
  | shorterLimitFixedByCommission
  deriving Repr

/-- Art. 4(5): day on which the agreement was reached or the shorter limit fixed, and the
    last day specified by the revised period, in day numbers. The duration in months or
    working days and compliance of any request with Regulation 794/2004 Art. 8(2), (6)
    (substantiation, written submission at least two working days before expiry) are
    upstream facts. An extension request alone does not establish both consents. -/
structure PreliminaryChange where
  onDay : Nat
  newLastDay : Nat
  basis : PreliminaryChangeBasis
  deriving Repr

/-- Art. 4(5), (6): update a still-running period. Day-level assumption: agreement or fixing
    on the last day is timely; an expired period cannot be reopened and shortening cannot
    backdate expiry. Successive changes are compared with the then-applicable end. An effective
    end must follow the complete notification. Regulation 1182/71 Art. 3(4) moves a non-working
    last day to the following working day. -/
def PreliminaryChange.apply (hol : List Date) (complete currentEnd : Nat)
    (change : PreliminaryChange) : Nat :=
  let newEnd := nextWorkingDay hol change.newLastDay
  let authorised := match change.basis with
    | .extension commission state => commission && state && decide (currentEnd < newEnd)
    | .shorterLimitFixedByCommission => decide (newEnd < currentEnd)
  if authorised && decide (change.onDay ≤ currentEnd ∧ complete < newEnd ∧ change.onDay ≤ newEnd)
  then newEnd else currentEnd

/-- Art. 4(5): take successive changes in date order, preserving input order within a day.
    With no changes this is the ordinary two-month limit. -/
def Notified.preliminaryEnd (hol : List Date) (n : Notified)
    (changes : List PreliminaryChange := []) : Nat :=
  let ordered := changes.mergeSort (fun a b => a.onDay ≤ b.onDay)
  ordered.foldl (fun lastDay change => change.apply hol n.complete.toDays lastDay)
    (prelimEnd hol n.complete)

/-- Art. 4(5): one party's consent alone cannot extend the preliminary examination. -/
theorem unilateral_extension_ineffective (hol : List Date) (complete current onDay newLastDay : Nat)
    (commission state : Bool) (missing : (commission && state) = false) :
    (PreliminaryChange.mk onDay newLastDay (.extension commission state)).apply hol complete current =
      current := by
  simp [PreliminaryChange.apply, missing]

/-- Art. 4(5), (6): a change made after expiry, of either kind, cannot undo the expiry. -/
theorem amendment_after_expiry_ineffective (hol : List Date) (complete current : Nat)
    (change : PreliminaryChange) (late : current < change.onDay) :
    change.apply hol complete current = current := by
  simp [PreliminaryChange.apply, Nat.not_le.mpr late]

/-- Art. 4(6): last day of the Commission's 15 working days after receipt of the notice. -/
def lorenzWindowEnd (hol : List Date) (notice : Nat) : Nat := addWorkingDays hol notice 15

/-- The Commission took a decision under Art. 4 on or before day `d`. -/
def Notified.decidedBy (n : Notified) (d : Nat) : Bool := n.decisions.any (fun p => decide (p.1 ≤ d))

/-- Art. 4(6): first day on which the Member State may implement deemed-authorised aid. The
    notice counts only after the applicable Art. 4(5) period has expired without a decision;
    a decision through the last of the 15 working days blocks the Lorenz route. -/
def Notified.lorenzStart (hol : List Date) (n : Notified)
    (changes : List PreliminaryChange := []) : Option Nat :=
  match n.lorenzNotice with
  | none => none
  | some k =>
    if n.preliminaryEnd hol changes < k && !n.decidedBy (lorenzWindowEnd hol k) then
      some (lorenzWindowEnd hol k + 1)
    else none

/-- Art. 3: the notified aid may be put into effect on day `t`: after an authorising decision,
    or under Art. 4(6). -/
def Notified.mayImplement (hol : List Date) (n : Notified) (t : Nat)
    (changes : List PreliminaryChange := []) : Bool :=
  n.decisions.any (fun p => decide (p.1 ≤ t) && p.2.authorises) ||
    match n.lorenzStart hol changes with
    | some s => decide (s ≤ t)
    | none => false

/-- Whether a measure with the given status may be implemented on day `t`. -/
def mayImplement (hol : List Date) (s : Status) (n : Notified) (t : Nat)
    (changes : List PreliminaryChange := []) : Bool :=
  match s with
  | .notifiable => n.mayImplement hol t changes
  | _ => true

/-- Art. 1(f): unlawful aid: new aid put into effect in breach of Art. 108(3). -/
def unlawful (hol : List Date) (s : Status) (n : Notified) (implemented : Nat)
    (changes : List PreliminaryChange := []) : Bool :=
  !mayImplement hol s n implemented changes

/-- Standstill (Art. 3): notifiable aid may be implemented only after an authorising decision or
    the Lorenz procedure. -/
theorem standstill (hol : List Date) (n : Notified) (t : Nat) {changes : List PreliminaryChange}
    (h : mayImplement hol .notifiable n t changes = true) :
    (∃ p ∈ n.decisions, p.1 ≤ t ∧ p.2.authorises = true) ∨
      ∃ s, n.lorenzStart hol changes = some s ∧ s ≤ t := by
  simp only [mayImplement, Notified.mayImplement, Bool.or_eq_true, List.any_eq_true,
    Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with ⟨p, hp, h1, h2⟩ | h
  · exact Or.inl ⟨p, hp, h1, h2⟩
  · right
    revert h; cases n.lorenzStart hol changes with
    | none => simp
    | some s => intro h; exact ⟨s, rfl, by simpa using h⟩

/-- Without any decision or Lorenz notice, notifiable aid can never be implemented. -/
theorem no_decision_no_implementation (hol : List Date) (c : Date) (t : Nat)
    (changes : List PreliminaryChange := []) :
    mayImplement hol .notifiable ⟨c, [], none⟩ t changes = false := by
  simp [mayImplement, Notified.mayImplement, Notified.lorenzStart]

/-- Non-notifiable measures (no aid, existing aid, exempted aid) are never unlawful. -/
theorem not_unlawful_unless_notifiable (hol : List Date) (s : Status) (n : Notified) (t : Nat)
    (h : s ≠ .notifiable) (changes : List PreliminaryChange := []) :
    unlawful hol s n t changes = false := by
  cases s <;> simp_all [unlawful, mayImplement]

/-- Lorenz: implementation is possible only after the 15 working days following the notice, so
    at least 16 calendar days after it. -/
theorem lorenz_after_window (hol : List Date) (n : Notified) (s : Nat)
    {changes : List PreliminaryChange} (h : n.lorenzStart hol changes = some s) :
    ∃ k, n.lorenzNotice = some k ∧ lorenzWindowEnd hol k < s ∧ k + 15 < s := by
  unfold Notified.lorenzStart at h
  cases hk : n.lorenzNotice with
  | none => rw [hk] at h; cases h
  | some k =>
    rw [hk] at h
    simp only at h
    split at h
    · cases h
      have := add_le_addWorkingDays hol k 15
      exact ⟨k, rfl, Nat.lt_succ_self _, by unfold lorenzWindowEnd; omega⟩
    · cases h

/-- Art. 4(6): notice on or before the last day of the applicable period is ineffective. -/
theorem lorenz_premature_for_period (hol : List Date) (n : Notified) (k : Nat)
    (changes : List PreliminaryChange) (hk : n.lorenzNotice = some k)
    (h : k ≤ n.preliminaryEnd hol changes) : n.lorenzStart hol changes = none := by
  simp [Notified.lorenzStart, hk, Nat.not_lt_of_ge h]

/-- Art. 4(6): in a file without a changed period the ordinary two-month limit governs. -/
theorem lorenz_premature (hol : List Date) (n : Notified) (k : Nat)
    (hk : n.lorenzNotice = some k) (h : k ≤ prelimEnd hol n.complete) :
    n.lorenzStart hol = none := by
  exact lorenz_premature_for_period hol n k [] hk (by simpa [Notified.preliminaryEnd] using h)

/-- Lorenz: a decision taken within the 15 working days after the notice blocks implementation
    under Art. 4(6). -/
theorem lorenz_blocked (hol : List Date) (n : Notified) (k d : Nat) (dec : Decision)
    (hk : n.lorenzNotice = some k) (hd : (d, dec) ∈ n.decisions)
    (h : d ≤ lorenzWindowEnd hol k) (changes : List PreliminaryChange := []) :
    n.lorenzStart hol changes = none := by
  have : n.decidedBy (lorenzWindowEnd hol k) = true := by
    simp only [Notified.decidedBy, List.any_eq_true, decide_eq_true_eq]
    exact ⟨(d, dec), hd, h⟩
  simp [Notified.lorenzStart, hk, this]

/-- The 2-month preliminary period ends on a working day (Regulation 1182/71 Art. 3(4)). -/
theorem prelimEnd_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (prelimEnd hol c) = true := periodEnd_isWorking hol c _

/-! ### Formal investigation (Art. 9(6) and (7)) -/

/-- Art. 9(6): indicative end of the formal investigation, 18 months after its opening. -/
def formalTarget (hol : List Date) (opened : Date) : Nat :=
  Reg1182_71.periodEnd hol opened (.months 18)

/-- Art. 9(7): last day of the decision on the information available, if the Member State asks
    for it after the 18 months have expired (`none` for an earlier, ineffective request). -/
def art9_7Deadline (hol : List Date) (opened request : Date) : Option Nat :=
  if formalTarget hol opened < request.toDays then
    some (Reg1182_71.periodEnd hol request (.months 2))
  else none

/-- Art. 9(7) can only bring a decision after the 18-month target. -/
theorem art9_7_after_target (hol : List Date) (opened request : Date) (hv : request.Valid)
    (d : Nat) (h : art9_7Deadline hol opened request = some d) : formalTarget hol opened < d := by
  unfold art9_7Deadline at h
  split at h
  · rename_i hlt
    cases h
    have h1 := lastDay_le_periodEnd hol request (.months 2)
    have h2 := Date.toDays_le_addMonths hv 2
    simp only [Period.lastDay] at h1
    omega
  · cases h

/-! ## Art. 16: recovery with interest (794/2004 Arts. 9 and 11) -/

/-- One year of compound interest at `rateBp` basis points, on an amount in cents, rounded down
    to the cent. -/
def compoundYear (amount rateBp : Nat) : Nat := amount + amount * rateBp / 10000

/-- 794/2004 Art. 11: amount to be recovered, in cents, for aid of `principal` cents put at the
    beneficiary's disposal: `rates` lists the rate (basis points) for each full year elapsed,
    the first being the rate applicable on the date of disposal and each later one the rate in
    force at the yearly recalculation (Art. 11(3)); interest is compounded yearly
    (Art. 11(2)); `extraDays` of a final incomplete year bear simple interest pro rata
    (days / 365) at `lastRate`, rounded down. Rates are taken as non-negative. -/
def recoveryAmount (principal : Nat) (rates : List Nat) (extraDays lastRate : Nat) : Nat :=
  let a := rates.foldl compoundYear principal
  a + a * lastRate * extraDays / (365 * 10000)

/-- Recovery covers at least the aid itself. -/
theorem foldl_compound_ge (rates : List Nat) : ∀ p, p ≤ rates.foldl compoundYear p := by
  induction rates with
  | nil => intro p; exact Nat.le_refl _
  | cons r rs ih =>
    intro p
    exact Nat.le_trans (Nat.le_add_right p _) (ih (compoundYear p r))

/-- The recovered amount is never below the principal. -/
theorem principal_le_recovery (p : Nat) (rates : List Nat) (d r : Nat) :
    p ≤ recoveryAmount p rates d r :=
  Nat.le_trans (foldl_compound_ge rates p) (Nat.le_add_right _ _)

/-- Compound interest is monotone in the principal. -/
theorem foldl_compound_mono (rates : List Nat) : ∀ p q, p ≤ q →
    rates.foldl compoundYear p ≤ rates.foldl compoundYear q := by
  induction rates with
  | nil => intro p q h; exact h
  | cons r rs ih =>
    intro p q h
    apply ih
    unfold compoundYear
    exact Nat.add_le_add h (Nat.div_le_div_right (Nat.mul_le_mul_right _ h))

/-- A further year of interest never reduces the amount due. -/
theorem recovery_more_years (p : Nat) (rates : List Nat) (r : Nat) :
    (rates.foldl compoundYear p) ≤ (rates ++ [r]).foldl compoundYear p := by
  rw [List.foldl_append]; exact Nat.le_add_right _ _

/-- CELF (C-199/06): for aid implemented on day `implemented` and later authorised on day
    `authorised`, the number of days of unlawfulness bearing interest. -/
def illegalityPeriod (implemented authorised : Nat) : Nat := authorised - implemented

/-! ## Art. 17: limitation period -/

/-- Day on which a 10-year limitation period that began on day `s` expires (same calendar date
    10 years later, Regulation 1182/71 Art. 3(2)(c); a 29 February start is clamped to
    28 February). -/
def expiry (s : Nat) : Nat := ((Date.ofDays s).addMonths 120).toDays

/-- Art. 17(2): start of the running limitation period, given the award day and the days of the
    Commission's actions (in chronological order). An action interrupts the period only if
    taken while it is running; the period then starts afresh. -/
def lastStart (s : Nat) : List Nat → Nat
  | [] => s
  | a :: as => if s ≤ a ∧ a ≤ expiry s then lastStart a as else lastStart s as

/-- Art. 17: the Commission's power to recover has lapsed on day `t`, given the award, the
    actions and the number of days during which the limitation period was suspended by
    proceedings before the Court of Justice (assumed to fall in the last running period). -/
def expired (award : Nat) (actions : List Nat) (suspended t : Nat) : Bool :=
  decide (expiry (lastStart award (actions.filter (· ≤ t))) + suspended < t)

/-- A later start, a later expiry. -/
theorem expiry_mono {a b : Nat} (h : a ≤ b) : expiry a ≤ expiry b := by
  unfold expiry
  have := Date.addMonths_mono (Date.ofDays_valid a) (Date.ofDays_valid b)
    (show (Date.ofDays a) ≤ (Date.ofDays b) by
      show (Date.ofDays a).toDays ≤ (Date.ofDays b).toDays
      simp [Date.toDays_ofDays, h]) 120
  exact this

/-- The period never ends before it began. -/
theorem le_expiry (s : Nat) : s ≤ expiry s := by
  have := Date.toDays_le_addMonths (Date.ofDays_valid s) 120
  simp only [Date.toDays_ofDays] at this
  exact this

/-- Interruptions only push the start of the running period later. -/
theorem le_lastStart : ∀ (as : List Nat) (s : Nat), s ≤ lastStart s as
  | [], _ => Nat.le_refl _
  | a :: as, s => by
    unfold lastStart
    split
    · rename_i h; exact Nat.le_trans h.1 (le_lastStart as a)
    · exact le_lastStart as s

/-- An interruption during the running period starts time afresh. -/
theorem interruption_restarts (s a : Nat) (h1 : s ≤ a) (h2 : a ≤ expiry s) :
    lastStart s [a] = a := by
  simp [lastStart, h1, h2]

/-- Interruption extends the period: the new expiry is no earlier than the old one. -/
theorem interruption_extends (s a : Nat) : expiry s ≤ expiry (lastStart s [a]) :=
  expiry_mono (le_lastStart [a] s)

/-- Monotonicity: further Commission actions never shorten the limitation period. -/
theorem lastStart_append (s : Nat) (as : List Nat) (a : Nat) :
    lastStart s as ≤ lastStart s (as ++ [a]) := by
  induction as generalizing s with
  | nil => exact le_lastStart [a] s
  | cons b bs ih =>
    simp only [List.cons_append, lastStart]
    split
    · exact ih b
    · exact ih s

/-- Within 10 years of the award (plus suspension), the power to recover has not lapsed,
    whatever the actions. -/
theorem not_expired_within_ten_years (award : Nat) (actions : List Nat) (susp t : Nat)
    (h : t ≤ expiry award + susp) : expired award actions susp t = false := by
  have := expiry_mono (le_lastStart (actions.filter (· ≤ t)) award)
  simp [expired]; omega

/-- Without any action, the power lapses after the 10 years (and any suspension). -/
theorem expired_without_action (award susp t : Nat) (h : expiry award + susp < t) :
    expired award [] susp t = true := by
  simp [expired, lastStart, h]

/-- Art. 16(1) and 17: recovery is ordered for unlawful aid after a negative decision, unless
    contrary to a general principle of Union law or time-barred. -/
def recoveryOrdered (unlawfulAid negativeDecision generalPrinciple timeBarred : Bool) : Bool :=
  unlawfulAid && negativeDecision && !generalPrinciple && !timeBarred

/-- Art. 17(3): aid for which the limitation period has expired is existing aid. -/
def statusAfterLimitation (s : Status) (timeBarred : Bool) : Status :=
  if timeBarred && s == .notifiable then .existing .limitation else s

/-- Time-barred aid cannot be recovered. -/
theorem time_barred_no_recovery (u n g : Bool) : recoveryOrdered u n g true = false := by
  simp [recoveryOrdered]

end EuLaw.Competition.StateAidProcedure
