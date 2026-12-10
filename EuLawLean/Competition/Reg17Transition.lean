import EuLawLean.Competition.Antitrust

/-!
# Regulation No 17 (1962) and its transition into Regulation 1/2003; Regulation 812/86

## Sources

* Council Regulation No 17: First Regulation implementing Articles 85 and 86 of the Treaty,
  OJ 13, 21.2.1962, p. 204, CELEX 31962R0017. Consolidated versions in CELLAR:
  01962R0017-19950101, 01962R0017-19990618 (last version before repeal, read for the amended
  Arts. 4(2), 5(1), 7 and 25) and 01962R0017-20040501 (after repeal: only Art. 8(3) left),
  retrieved on 10 December 2026,
  <http://publications.europa.eu/resource/celex/01962R0017-20040501>. Amending acts:
  Regulations No 59 (1962), No 118/63, (EEC) No 2822/71, (EC) No 1216/1999, the Acts of
  Accession of 1972, 1979, 1985 and 1994, and Regulation (EC) No 1/2003.
* Council Regulation (EC) No 1/2003, OJ L 1, 4.1.2003, p. 1: Art. 34 (transitional
  provisions), Art. 43 (repeal of Regulations No 17 and No 141), Art. 45 (entry into force on
  the 20th day following publication, i.e. 24 January 2003; application from 1 May 2004).
* Council Regulation (EEC) No 812/86 of 14 March 1986, OJ L 78, 24.3.1986, p. 1, CELEX
  31986R0812, adopted under Art. 380 of the 1985 Act of Accession of Spain and Portugal
  (OJ L 302, 15.11.1985, CELEX 11985I380).

## Legal status on 10 December 2026

**Regulation No 17: repealed, except Art. 8(3), which is spent in practice.** CELLAR flags
31962R0017 as in force with end of validity 9999-12-31. That flag is explained by Art. 43(1)
of Regulation 1/2003: "Regulation No 17 is repealed with the exception of Article 8(3) which
continues to apply to decisions adopted pursuant to Article 81(3) of the Treaty prior to the
date of application of this Regulation until the date of expiration of those decisions". The
CELLAR consolidated text 01962R0017-20040501 accordingly contains only Art. 8(3). Every
individual exemption had to be issued "for a specified period" (Art. 8(1)), and after
1 May 2004 none could be renewed (Art. 8(2) repealed) or newly adopted. The last exemption
decisions adopted under Reg 17 ran for some years beyond 2004 (for example the UEFA Champions
League joint selling decision 2003/778/EC of 23 July 2003, exempting until July 2009); we found
no pre-2004 exemption decision whose period runs to 10 December 2026, so Art. 8(3) has, to our
knowledge, no remaining object. It is not formally repealed: it lapses decision by decision.
Art. 43(3) of Regulation 1/2003 construes references to Regulation No 17 as references to
Regulation 1/2003.

**Regulation 812/86: spent.** Its own Art. 1 limits it to "the period of application of the
transitional measures defined by the Act of Accession of Spain and Portugal", Art. 380 of
that Act allows the procedure only "before the expiry of the period of application of the
transitional measures laid down under this Act for each case", and Art. 12(2) makes every duty
and undertaking lapse on the expiry of the transitional measures for the product. The general
transitional measures of the 1985 Act ended on 31 December 1992 (industrial goods, seven
years) and 31 December 1995 (agriculture, ten years); the longest arrangement, full
integration into the common fisheries policy foreseen for 1 January 2003, was brought forward
to 1 January 1996 by Regulation (EC) No 1275/94. So no measure under Reg 812/86 can exist
after 31 December 2002 at the very latest (we use this conservative bound), and in any case
Art. 12(1) makes duties lapse after five years. CELLAR still flags it in force with no end of
validity, and no act formally repealed it.

## Modelled

Regulation No 17 (historical rules that shape the transition):
* the notification system: Art. 4(1) new agreements, Art. 4(2) dispensations as amended by
  Regs 2822/71 and 1216/1999, Art. 5(1) deadlines for existing agreements as amended by Reg 59
  (1 November 1962, or 1 February 1963 for agreements with at most two parties), Art. 7(2)
  deadline as amended by Reg 118/63 (1 January 1967), Art. 25 six-month accession deadline;
* Art. 6 effective date of an exemption (not before notification, except for dispensed and
  timely notified existing agreements);
* Art. 8 duration, renewal and revocation (the four grounds, retroactive revocation only for
  grounds (b) to (d));
* Art. 15(5), (6) immunity from fines for notified agreements, Art. 15(2) fine ceiling;
* Art. 1 of Reg 17 and Art. 9(1) monopoly of the Commission on Art. 85(3).

Transition (Regulation 1/2003):
* Art. 43(1): which provisions of Reg 17 apply on a given date; Art. 8(3) survives only for
  pre-May 2004 exemption decisions until their expiry;
* Art. 34(1): pending applications for negative clearance and notifications lapse on
  1 May 2004; Art. 34(2): procedural steps continue to have effect;
* Art. 43(3): construction of references;
* the status of an agreement on a date: exempted by an individual decision (unless revoked)
  or assessed under Art. 1 of Regulation 1/2003 (legal exception), reusing
  `EuLaw.Competition.Antitrust.Agreement`.

Regulation 812/86: dumping and margin (Art. 2), lesser duty rule (Art. 10(2)),
non-retroactivity with the 90-day exception (Art. 10(3)), five-year lapse and lapse at the end
of the transitional measures (Art. 12(1), (2)), expiry notice (Art. 12(3)), refunds (Art. 13),
time limits of Art. 5, and the theorem that every measure is spent.

## Assumptions

* Units of account are euros one for one (Reg 3308/80, then Reg 1103/97 from 1 January 1999).
* "Before 1 November 1962" is modelled as "at the latest on 31 October 1962".
* The expiry date of an exemption decision is its last day of validity.
* A notification "made" on a date counts from that date; the substantive assessment of
  Art. 85(3) (now 101(3)) is an input (`Antitrust.Exemption`).
* For Reg 812/86 the end of the transitional measures is an input per product; the module
  only fixes the conservative bound of 31 December 2002.
-/

namespace EuLaw.Competition.Reg17Transition

open EuLaw.Time
open EuLaw.Competition.Antitrust (Agreement)

/-! ## Key dates -/

/-- Regulation No 17 entered into force on 13 March 1962 (20 days after publication in
    OJ 13 of 21 February 1962). -/
def reg17EntryIntoForce : Date := ⟨1962, 3, 13⟩
/-- Art. 45 of Regulation 1/2003: entry into force on 24 January 2003. -/
def reg1EntryIntoForce : Date := ⟨2003, 1, 24⟩
/-- Art. 45 of Regulation 1/2003: application from 1 May 2004. -/
def reg1Application : Date := ⟨2004, 5, 1⟩
/-- Reference date of the model. -/
def today : Date := ⟨2026, 12, 10⟩

/-- `a` is strictly before `b`. -/
def before (a b : Date) : Bool := decide (a.toDays < b.toDays)
/-- `a` is on or before `b`. -/
def onOrBefore (a b : Date) : Bool := decide (a.toDays ≤ b.toDays)

/-! ## Art. 43(1) of Regulation 1/2003: what survives of Regulation No 17 -/

/-- A provision of Regulation No 17, as article and paragraph (`0` for the whole article). -/
structure Provision where
  article : Nat
  paragraph : Nat := 0
  deriving DecidableEq, Repr

/-- The provision kept by Art. 43(1): Art. 8(3) (revocation and amendment of exemption
    decisions). -/
def survivor : Provision := ⟨8, 3⟩

/-- Articles of Regulation No 17 as last amended (Arts. 1 to 25; Art. 25 added by the 1972
    Act of Accession). -/
def isArticle (p : Provision) : Bool := 1 ≤ p.article && p.article ≤ 25

/-- Is the provision applicable on date `d`? Before 1 May 2004 every article applies
    (once Reg 17 is in force); from that date only Art. 8(3), and only for decisions adopted
    before 1 May 2004 (`preReformDecisionInForce`). -/
def applicable (p : Provision) (d : Date) (preReformDecisionInForce : Bool) : Bool :=
  if before d reg17EntryIntoForce then false
  else if before d reg1Application then isArticle p
  else p == survivor && preReformDecisionInForce

/-- From 1 May 2004, every provision other than Art. 8(3) is repealed. -/
theorem only_art8_3_survives (p : Provision) (d : Date) (b : Bool)
    (hd : onOrBefore reg1Application d = true) (hp : p ≠ survivor) :
    applicable p d b = false := by
  unfold applicable before
  unfold onOrBefore at hd
  have h1 : ¬ d.toDays < reg17EntryIntoForce.toDays := by
    have := of_decide_eq_true hd
    have : reg17EntryIntoForce.toDays ≤ reg1Application.toDays := by decide
    omega
  have h2 : ¬ d.toDays < reg1Application.toDays := by
    have := of_decide_eq_true hd; omega
  simp [h1, h2, hp]

/-- Art. 8(3) survives only for a decision still running: with no pre-reform decision in
    force, nothing of Regulation No 17 applies after 1 May 2004. -/
theorem nothing_applies_without_decision (p : Provision) (d : Date)
    (hd : onOrBefore reg1Application d = true) : applicable p d false = false := by
  unfold applicable before
  unfold onOrBefore at hd
  have h1 : ¬ d.toDays < reg17EntryIntoForce.toDays := by
    have := of_decide_eq_true hd
    have : reg17EntryIntoForce.toDays ≤ reg1Application.toDays := by decide
    omega
  have h2 : ¬ d.toDays < reg1Application.toDays := by
    have := of_decide_eq_true hd; omega
  simp [h1, h2]

/-! ## Art. 43(3): references -/

/-- Acts that may be referred to. -/
inductive Act where
  | reg17
  | reg141
  | reg1_2003
  | other
  deriving DecidableEq, Repr

/-- Art. 43(3): references to the repealed Regulations No 17 and No 141 are construed as
    references to Regulation 1/2003. -/
def construe : Act → Act
  | .reg17 | .reg141 => .reg1_2003
  | a => a

/-- Construing a reference twice changes nothing. -/
theorem construe_idem (a : Act) : construe (construe a) = construe a := by
  cases a <;> rfl

/-- No reference to a repealed Regulation survives construction. -/
theorem construe_not_repealed (a : Act) : construe a ≠ .reg17 ∧ construe a ≠ .reg141 := by
  cases a <;> simp [construe]

/-! ## Notification under Regulation No 17 (Arts. 4, 5, 7, 25) -/

/-- Art. 4(2) as amended by Reg 2822/71 and Reg 1216/1999: agreements dispensed from
    compulsory notification. -/
inductive Dispensation where
  /-- (1) parties from one Member State only, no imports or exports between Member States. -/
  | national
  /-- (2)(a) vertical agreements (Reg 1216/1999). -/
  | vertical
  /-- (2)(b) bilateral licences of industrial property rights or know-how. -/
  | licence
  /-- (3)(a) standards or types. -/
  | standards
  /-- (3)(b) joint research and development. -/
  | jointRD
  /-- (3)(c) specialisation: at most 15 % of the market and turnover of at most
      200 million units of account. -/
  | specialisation (marketSharePermille : Nat) (turnover : Nat)
  deriving DecidableEq, Repr

/-- Whether the dispensation's conditions are met (only (3)(c) has numerical conditions). -/
def Dispensation.met : Dispensation → Bool
  | .specialisation s t => s ≤ 150 && t ≤ 200000000
  | _ => true

/-- How an agreement relates to Regulation No 17. -/
structure Notified where
  /-- In existence when Reg 17 entered into force (or at the accession concerned, Art. 25). -/
  existing : Bool
  /-- Number of undertakings party to it. -/
  parties : Nat
  /-- Dispensed under Art. 4(2) (and Art. 5(2)). -/
  dispensation : Option Dispensation := none
  /-- Date of notification, if any. -/
  notifiedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 4(2): dispensed from compulsory notification. -/
def Notified.dispensed (n : Notified) : Bool :=
  match n.dispensation with
  | some x => x.met
  | none => false

/-- Art. 5(1) as amended by Reg 59: last day for notifying existing agreements: before
    1 November 1962, or before 1 February 1963 for agreements with at most two parties. -/
def art5Deadline (parties : Nat) : Date :=
  if parties ≤ 2 then ⟨1963, 1, 31⟩ else ⟨1962, 10, 31⟩

/-- Art. 7(2) as amended by Reg 118/63: existing dispensed agreements, before
    1 January 1967. -/
def art7_2Deadline : Date := ⟨1966, 12, 31⟩

/-- Art. 25(2): agreements caught by accession must be notified within six months of the
    accession date. -/
def art25Deadline (accession : Date) : Date := accession.addMonths 6

/-- Accession dates to which Art. 25 applied (1972 Act, Greece, Spain and Portugal, Austria,
    Finland and Sweden). -/
def accessions : List Date := [⟨1973, 1, 1⟩, ⟨1981, 1, 1⟩, ⟨1986, 1, 1⟩, ⟨1995, 1, 1⟩]

/-- An existing (non-dispensed) agreement notified in time under Art. 5(1). -/
def Notified.timelyExisting (n : Notified) : Bool :=
  n.existing && !n.dispensed &&
    match n.notifiedOn with
    | some d => onOrBefore d (art5Deadline n.parties)
    | none => false

/-- Art. 4(1), second sentence: no exemption decision before notification (dispensed
    agreements may be exempted without notification, Arts. 4(2), 5(2)). -/
def Notified.exemptable (n : Notified) : Bool := n.dispensed || n.notifiedOn.isSome

/-! ## Art. 6: effective date of an exemption decision -/

/-- Art. 6: the decision may take effect before notification only for dispensed agreements
    (Arts. 4(2), 5(2)) and existing agreements notified in time (Art. 5(1)); otherwise the
    effective date may not be earlier than the date of notification. -/
def art6Lawful (n : Notified) (effectiveFrom : Date) : Bool :=
  if n.dispensed || n.timelyExisting then true
  else match n.notifiedOn with
    | some d => onOrBefore d effectiveFrom
    | none => false

/-- A new agreement subject to notification cannot be exempted from a date before its
    notification. -/
theorem art6_no_backdating (n : Notified) (e d : Date) (hn : n.notifiedOn = some d)
    (hx : n.existing = false) (hd : n.dispensed = false) (he : e.toDays < d.toDays) :
    art6Lawful n e = false := by
  have : n.timelyExisting = false := by simp [Notified.timelyExisting, hx]
  simp [art6Lawful, hd, this, hn, onOrBefore]
  omega

/-! ## Art. 8: duration, renewal and revocation of exemption decisions -/

/-- An individual exemption decision under Art. 85(3) (later 81(3)) of the Treaty. -/
structure ExemptionDecision where
  adopted : Date
  effectiveFrom : Date
  /-- Art. 8(1): issued for a specified period; last day of validity. -/
  expires : Date
  deriving DecidableEq, Repr

/-- Art. 8(1): the period is a real period (the decision ends after it starts). -/
def ExemptionDecision.wellFormed (e : ExemptionDecision) : Bool :=
  onOrBefore e.effectiveFrom e.expires

/-- Art. 43(1) scope: the decision was adopted under Reg 17 (before 1 May 2004). -/
def ExemptionDecision.preReform (e : ExemptionDecision) : Bool :=
  onOrBefore reg17EntryIntoForce e.adopted && before e.adopted reg1Application

/-- The decision is running on date `d` (ignoring revocation). -/
def ExemptionDecision.running (e : ExemptionDecision) (d : Date) : Bool :=
  onOrBefore e.effectiveFrom d && onOrBefore d e.expires

/-- Art. 8(2): renewal on application if Art. 85(3) is still met; repealed by Art. 43(1)
    from 1 May 2004, so only possible before that date. -/
def renewalPossible (requestDecidedOn : Date) (stillMet : Bool) : Bool :=
  stillMet && before requestDecidedOn reg1Application

/-- Art. 8(3): grounds for revocation or amendment. -/
inductive Ground where
  /-- (a) change in any of the facts basic to the decision. -/
  | changeOfFacts
  /-- (b) breach of an obligation attached to the decision. -/
  | breachOfObligation
  /-- (c) incorrect information or deceit. -/
  | incorrectInformation
  /-- (d) abuse of the exemption. -/
  | abuse
  deriving DecidableEq, Repr

/-- Art. 8(3), last sentence: retroactive revocation only in cases (b), (c) and (d). -/
def Ground.allowsRetroactive : Ground → Bool
  | .changeOfFacts => false
  | _ => true

/-- Measures available under Art. 8(3). -/
inductive Measure where
  | revoke
  | amend
  | prohibitActs
  deriving DecidableEq, Repr

/-- A revocation under Art. 8(3). -/
structure Revocation where
  date : Date
  ground : Ground
  retroactive : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3) as kept by Art. 43(1): the Commission may act on a decision on date `d` if the
    decision was adopted under Reg 17 and, from 1 May 2004, only until its expiry. -/
def art8_3Available (e : ExemptionDecision) (d : Date) : Bool :=
  e.preReform && onOrBefore e.adopted d &&
    (before d reg1Application || onOrBefore d e.expires)

/-- Lawfulness of a revocation. -/
def Revocation.lawful (r : Revocation) (e : ExemptionDecision) : Bool :=
  art8_3Available e r.date && (!r.retroactive || r.ground.allowsRetroactive)

/-- The exemption protects the agreement on date `d`, given an optional revocation. -/
def exemptOn (e : ExemptionDecision) (r : Option Revocation) (d : Date) : Bool :=
  e.running d &&
    match r with
    | none => true
    | some r => !r.retroactive && before d r.date

/-- A change of facts never allows retroactive revocation. -/
theorem change_of_facts_not_retroactive (r : Revocation) (e : ExemptionDecision)
    (hg : r.ground = .changeOfFacts) (hr : r.retroactive = true) : r.lawful e = false := by
  simp [Revocation.lawful, hg, hr, Ground.allowsRetroactive]

/-- After 1 May 2004, Art. 8(3) cannot be used once the decision has expired. -/
theorem art8_3_ends_with_decision (e : ExemptionDecision) (d : Date)
    (hd : onOrBefore reg1Application d = true) (hx : e.expires.toDays < d.toDays) :
    art8_3Available e d = false := by
  unfold onOrBefore at hd
  have h := of_decide_eq_true hd
  simp [art8_3Available, before, onOrBefore]
  intro _ _
  omega

/-- No decision adopted after 1 May 2004 is within Art. 43(1) (the Commission can no longer
    adopt individual exemptions; Art. 10 of Reg 1/2003 findings of inapplicability are a
    different instrument). -/
theorem post_reform_decision_outside (e : ExemptionDecision) (d : Date)
    (ha : onOrBefore reg1Application e.adopted = true) : art8_3Available e d = false := by
  unfold onOrBefore at ha
  have h := of_decide_eq_true ha
  simp [art8_3Available, ExemptionDecision.preReform, before]
  intro _
  omega

/-- A retroactive revocation removes the exemption on every date. -/
theorem retroactive_removes_all (e : ExemptionDecision) (r : Revocation) (d : Date)
    (hr : r.retroactive = true) : exemptOn e (some r) d = false := by
  simp [exemptOn, hr]

/-- Renewal under Art. 8(2) is no longer possible from 1 May 2004. -/
theorem no_renewal_after_reform (d : Date) (b : Bool)
    (hd : onOrBefore reg1Application d = true) : renewalPossible d b = false := by
  unfold onOrBefore at hd
  have h := of_decide_eq_true hd
  simp [renewalPossible, before]
  intro _
  omega

/-! ## Status of an agreement on a date -/

/-- Whether an agreement is prohibited on date `d`. While an individual exemption runs (and is
    not revoked) the agreement is protected by the decision, even if the Art. 101(3) conditions
    have ceased to be met: the Commission must first revoke under Art. 8(3)(a). Otherwise,
    from 1 May 2004, Art. 1 of Reg 1/2003 (legal exception) decides. -/
def prohibitedOn (a : Agreement) (e : Option ExemptionDecision) (r : Option Revocation)
    (d : Date) : Bool :=
  match e with
  | some e => if exemptOn e r d then false else a.prohibited
  | none => a.prohibited

/-- An unrevoked running exemption protects the agreement. -/
theorem running_exemption_protects (a : Agreement) (e : ExemptionDecision) (d : Date)
    (h : e.running d = true) : prohibitedOn a (some e) none d = false := by
  simp [prohibitedOn, exemptOn, h]

/-- Once the decision has expired, the agreement is assessed under Art. 1 of Reg 1/2003
    exactly as if no decision had been adopted (self-assessment). -/
theorem expired_exemption_legal_exception (a : Agreement) (e : ExemptionDecision)
    (r : Option Revocation) (d : Date) (hx : e.expires.toDays < d.toDays) :
    prohibitedOn a (some e) r d = prohibitedOn a none r d := by
  have : e.running d = false := by
    simp [ExemptionDecision.running, onOrBefore]
    intro _; omega
  simp [prohibitedOn, exemptOn, this]

/-! ## Art. 34 of Regulation 1/2003: pending applications and notifications -/

/-- A pending application for negative clearance (Art. 2 of Reg 17) or notification
    (Arts. 4 and 5): it has legal effect on `d` only before 1 May 2004 (Art. 34(1)). -/
def pendingEffective (lodged d : Date) : Bool := onOrBefore lodged d && before d reg1Application

/-- Art. 34(1): every pending application or notification lapses on 1 May 2004. -/
theorem pending_lapse (lodged d : Date) (hd : onOrBefore reg1Application d = true) :
    pendingEffective lodged d = false := by
  unfold onOrBefore at hd
  have h := of_decide_eq_true hd
  simp [pendingEffective, before]
  intro _
  omega

/-- Art. 34(2): procedural steps taken under Regulation No 17 (requests for information,
    inspections, statements of objections, hearings) continue to have effect for the purposes
    of Regulation 1/2003. -/
def stepEffectiveUnderReg1 (stepTakenOn : Date) : Bool := onOrBefore reg17EntryIntoForce stepTakenOn

/-- Regime governing the procedure of a decision adopted on `d`. -/
inductive Regime where
  | reg17
  | reg1_2003
  deriving DecidableEq, Repr

def procedureRegime (d : Date) : Regime := if before d reg1Application then .reg17 else .reg1_2003

/-! ## Art. 15(5), (6) of Regulation No 17: immunity for notified agreements -/

/-- Art. 15(5)(a): no fine for acts after notification and before the decision, within the
    notified activity, unless the Commission has sent an Art. 15(6) preliminary-examination
    letter before the act. Art. 34(1) of Reg 1/2003 ends this: from 1 May 2004 notifications have
    lapsed, so there is no immunity for later acts. -/
def immuneFromFine (act notified : Date) (decision : Option Date) (art15_6Letter : Option Date)
    (withinNotifiedActivity : Bool) : Bool :=
  withinNotifiedActivity && onOrBefore notified act && before act reg1Application &&
    (match decision with
     | some d => before act d
     | none => true) &&
    (match art15_6Letter with
     | some l => before act l
     | none => true)

/-- No act on or after 1 May 2004 enjoys notification immunity. -/
theorem no_immunity_after_reform (act n : Date) (dec l : Option Date) (w : Bool)
    (h : onOrBefore reg1Application act = true) : immuneFromFine act n dec l w = false := by
  unfold onOrBefore at h
  have := of_decide_eq_true h
  have hb : before act reg1Application = false := by simp [before]; omega
  simp [immuneFromFine, hb]

/-! ## Fine ceilings: Art. 15(2) of Reg 17 and Art. 23(2) of Reg 1/2003 -/

/-- Art. 15(2) of Reg 17: up to 1 000 000 units of account, or more but not exceeding 10 % of
    the preceding year's turnover. In euros. -/
def reg17Ceiling (turnover : Nat) : Nat := max 1000000 (turnover / 10)

/-- Art. 23(2) of Reg 1/2003: 10 % of the preceding year's total turnover. -/
def reg1Ceiling (turnover : Nat) : Nat := turnover / 10

/-- The ceiling under Reg 1/2003 never exceeds that under Reg 17: applying Art. 23(2) to an
    infringement committed before 1 May 2004 does not impose a heavier maximum penalty
    (Art. 49(1) of the Charter). -/
theorem reg1_ceiling_le_reg17 (t : Nat) : reg1Ceiling t ≤ reg17Ceiling t :=
  Nat.le_max_right _ _

/-- The ceilings coincide from a turnover of 10 million euros. -/
theorem ceilings_equal_large (t : Nat) (h : 10000000 ≤ t) : reg1Ceiling t = reg17Ceiling t := by
  simp [reg1Ceiling, reg17Ceiling]
  omega

/-- For small undertakings they differ: with a turnover of 2 million, Reg 17 allowed a fine of
    1 million, Reg 1/2003 only 200 000. -/
theorem ceilings_differ_small : reg1Ceiling 2000000 < reg17Ceiling 2000000 := by decide

/-! ## Procedural fines and periodic penalties of Reg 17 (Arts. 15(1) and 16(1)) -/

/-- Art. 15(1): procedural fines of 100 to 5000 units of account. -/
def art15_1Range (x : Nat) : Bool := 100 ≤ x && x ≤ 5000
/-- Art. 16(1): periodic penalty payments of 50 to 1000 units of account per day. -/
def art16Range (perDay : Nat) : Bool := 50 ≤ perDay && perDay ≤ 1000

end EuLaw.Competition.Reg17Transition

/-!
# Regulation (EEC) No 812/86: dumping between the Ten and Spain and Portugal

All amounts are in the same currency unit, as natural numbers.
-/

namespace EuLaw.Competition.Reg812_86

open EuLaw.Time
open EuLaw.Competition.Reg17Transition (before onOrBefore today)

/-- Accession of Spain and Portugal. -/
def accession : Date := ⟨1986, 1, 1⟩
/-- Art. 15: entry into force on the day following publication (OJ L 78, 24.3.1986). -/
def entryIntoForce : Date := ⟨1986, 3, 25⟩
/-- End of the general transitional period for industrial goods (seven years). -/
def industrialTransitionEnd : Date := ⟨1992, 12, 31⟩
/-- End of the ten-year transitional period for agriculture. -/
def agriculturalTransitionEnd : Date := ⟨1995, 12, 31⟩
/-- Conservative bound on every transitional measure of the 1985 Act (full integration in the
    common fisheries policy was originally foreseen for 1 January 2003, brought forward to
    1 January 1996 by Reg 1275/94). -/
def latestTransitionEnd : Date := ⟨2002, 12, 31⟩

/-- Art. 2(3): a product is dumped if its export price is less than the normal value. -/
def dumped (exportPrice normalValue : Nat) : Bool := decide (exportPrice < normalValue)

/-- Art. 2(13)(a) (dumping margin): normal value minus export price. -/
def margin (exportPrice normalValue : Nat) : Nat := normalValue - exportPrice

/-- Art. 10(2), lesser duty rule: the duty may not exceed the margin and should be lower if a
    lower duty removes the injury. -/
def duty (exportPrice normalValue injuryRemovalLevel : Nat) : Nat :=
  min (margin exportPrice normalValue) injuryRemovalLevel

theorem duty_le_margin (e n i : Nat) : duty e n i ≤ margin e n := Nat.min_le_left _ _

/-- No dumping, no duty. -/
theorem no_dumping_no_duty (e n i : Nat) (h : dumped e n = false) : duty e n i = 0 := by
  simp [dumped] at h
  simp [duty, margin]
  omega

/-- Art. 13: refund of the duty collected in excess of the actual dumping margin. -/
def refund (collected actualMargin : Nat) : Nat := collected - actualMargin

/-- Art. 10(3): no retroactive duty, except that after violation of an undertaking duties may
    be levied on goods entered up to 90 days before imposition, but not before the
    violation. -/
def levyAllowed (entry imposition : Date) (violation : Option Date) : Bool :=
  onOrBefore imposition entry ||
    match violation with
    | some v => onOrBefore v entry && decide (imposition.toDays ≤ entry.toDays + 90)
    | none => false

/-- Art. 5(1): the investigation period normally covers at least six months before
    initiation. -/
def investigationPeriodNormal (months : Nat) : Bool := 6 ≤ months

/-- Art. 5(4): information given at least 15 days before authorisation; the period for
    representations is at least 10 days. -/
def disclosureTimely (info authorisation : Date) : Bool :=
  decide (info.toDays + 15 ≤ authorisation.toDays)
def representationPeriodLawful (days : Nat) : Bool := 10 ≤ days

/-- An anti-dumping duty or undertaking under the Regulation. -/
structure Measure where
  /-- Date it took effect or was last varied or confirmed. -/
  lastConfirmed : Date
  /-- End of the transitional measures applicable to the product (Art. 12(2)). -/
  transitionEnd : Date
  /-- An expiry review is pending (Art. 12(3)). -/
  reviewPending : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1): five years after it took effect or was last varied or confirmed. -/
def Measure.fiveYearExpiry (m : Measure) : Date := m.lastConfirmed.addMonths 60

/-- Art. 12(3): the expiry notice is due at least six months before the five-year expiry. -/
def Measure.noticeLatest (m : Measure) : Date := m.lastConfirmed.addMonths 54

/-- In force on `d`: from its effect until the five-year expiry (extended while an expiry
    review is pending, Art. 12(3)), and in every case not after the end of the transitional
    measures (Art. 12(2); Art. 12(1) is "subject to paragraph 2"). -/
def Measure.inForce (m : Measure) (d : Date) : Bool :=
  onOrBefore m.lastConfirmed d && onOrBefore d m.transitionEnd &&
    (m.reviewPending || before d m.fiveYearExpiry)

/-- Art. 12(2): no measure outlives the transitional measures, even with a pending review. -/
theorem not_after_transition (m : Measure) (d : Date)
    (h : m.transitionEnd.toDays < d.toDays) : m.inForce d = false := by
  simp [Measure.inForce, onOrBefore]
  intro _ h2; omega

/-- Spent: no measure whose product's transitional measures ended by 31 December 2002 is in
    force on or after 1 January 2003, in particular on 10 December 2026. -/
theorem spent (m : Measure) (d : Date) (hm : onOrBefore m.transitionEnd latestTransitionEnd = true)
    (hd : latestTransitionEnd.toDays < d.toDays) : m.inForce d = false := by
  unfold onOrBefore at hm
  have := of_decide_eq_true hm
  exact not_after_transition m d (by omega)

theorem spent_today (m : Measure) (hm : onOrBefore m.transitionEnd latestTransitionEnd = true) :
    m.inForce today = false :=
  spent m today hm (by decide)

/-- Art. 380(1) of the Act of Accession and Art. 1: a proceeding may only be brought before the
    end of the transitional measures for the product. -/
def proceedingAdmissible (initiation transitionEnd : Date) : Bool :=
  onOrBefore accession initiation && onOrBefore initiation transitionEnd

theorem no_proceeding_today (te : Date) (h : onOrBefore te latestTransitionEnd = true) :
    proceedingAdmissible today te = false := by
  unfold onOrBefore at h
  have := of_decide_eq_true h
  have : latestTransitionEnd.toDays < today.toDays := by decide
  simp [proceedingAdmissible, onOrBefore]
  intro _; omega

end EuLaw.Competition.Reg812_86
