import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Copyright.CollectiveManagement

/-!
# Trade marks: Regulation (EU) 2017/1001, Directive (EU) 2015/2436, Regulation (EU) No 386/2012

Sources, texts retrieved from CELLAR on 10 December 2026:

* Regulation (EU) 2017/1001 of the European Parliament and of the Council of 14 June 2017 on the
  European Union trade mark (codification), OJ L 154, 16.6.2017, p. 1 (EUTMR), consolidated
  version `02017R1001-20251201`,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02017R1001-20251201>.
* Directive (EU) 2015/2436 of the European Parliament and of the Council of 16 December 2015 to
  approximate the laws of the Member States relating to trade marks (recast), OJ L 336,
  23.12.2015, p. 1 (TMD), <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32015L2436>.
* Regulation (EU) No 386/2012 of the European Parliament and of the Council of 19 April 2012 on
  entrusting the Office for Harmonization in the Internal Market (Trade Marks and Designs) with
  tasks related to the enforcement of intellectual property rights, including the assembling of
  public and private-sector representatives as a European Observatory on Infringements of
  Intellectual Property Rights, OJ L 129, 16.5.2012, p. 1,
  <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32012R0386>.

## Legal status on 10 December 2026

* EUTMR: in force (CELLAR: in force, no end of validity), applicable since 1 October 2017
  (Art. 212), repealing Regulation (EC) No 207/2009 (Art. 211). Its only amendment is
  Regulation (EU) 2023/2411 on geographical indications for craft and industrial products
  (Art. 151(1)(ba), Art. 153(1)(n), Art. 170(2): tasks of the Office, Advisory Board, Mediation
  Centre), applicable from 1 December 2025; the latest consolidated version is
  `02017R1001-20251201`. No amendment was adopted in 2024 to 2026; the Annex I fees are those
  of the 2017 text. Procedural detail (time limit computation, opposition cooling-off,
  evidence of use) is in Delegated Regulation (EU) 2018/625 and Implementing Regulation (EU)
  2018/626, not modelled. Evaluation of the Office by 24 March 2021 and every five years
  thereafter (Art. 210(1)).
* TMD: in force and never amended (only consolidated version `02015L2436-20151223`).
  Transposition by 14 January 2019, and by 14 January 2023 for the administrative revocation
  and invalidity procedure of Art. 45 (Art. 54(1)); Directive 2008/95/EC repealed from
  15 January 2019 (Art. 55).
* Regulation 386/2012: in force and never amended (CELLAR has no consolidated version). Entered
  into force on the twentieth day after publication, 5 June 2012 (Art. 9). Its references to
  Regulation 207/2009 (Title XII, Art. 124) are read as references to the EUTMR (Art. 211
  EUTMR, Chapter XII and Art. 157), whose Art. 151(1)(d) lists the Observatory tasks among the
  tasks of the Office.

Correction to the task brief: Annex I sets the electronic basic application fee at EUR 850
(EUR 1 000 on paper), then EUR 50 for the second class only and EUR 150 for each class beyond
two; the renewal fees are the same amounts, and the late renewal fee is 25 % of the belated
renewal fee, capped at EUR 1 500 (points 11 to 19).

## What is modelled

* Absolute grounds (Arts. 4, 7, 59; TMD Art. 4): the thirteen points of Art. 7(1) with the
  three shape grounds, acquired distinctiveness only for (b) to (d) (Art. 7(3), C-299/99
  Philips), unitary refusal (Art. 7(2)), bad faith as a ground of invalidity only (Art. 59(1)(b),
  C-529/07 Lindt, C-371/18 Sky v SkyKick), post-registration distinctiveness (Art. 59(2)); the
  national version with Member State options (TMD Arts. 4(2) to (5)).
* Relative grounds (Art. 8; TMD Art. 5): double identity, likelihood of confusion (cumulative
  similarity, C-39/97 Canon), reputation (no similarity of goods needed, C-292/00 Davidoff,
  C-252/07 Intel), earlier rights by filing or priority date, opposition only (no ex officio
  examination), standing and grounds of Art. 46(1).
* Filing date (Arts. 32, 41(3)), priority (Arts. 34 to 36, 38), seniority (Arts. 39, 40).
* Opposition period and third-party observations (Arts. 45, 46), continuation of proceedings and
  restitutio in integrum with their exclusions (Arts. 104, 105).
* Duration and renewal (Arts. 52, 53; TMD Arts. 48, 49): ten-year terms, renewal window, grace
  period with surcharge, restitutio limit for renewal.
* Fees (Annex I) in cents, with theorems on the class fees and the surcharge cap.
* Genuine use (Art. 18; TMD Art. 16), revocation for non-use with the cure and the three-month
  rule (Art. 58(1)(a); TMD Art. 19), partial revocation (Art. 58(2)), proof of use in opposition
  and invalidity (Arts. 47(2), 64(2); TMD Arts. 44, 46), non-use defence in infringement
  (Art. 127(3); TMD Art. 17), acquiescence (Art. 61; TMD Art. 9), effects (Art. 62; TMD Art. 47).
* Infringement (Art. 9(2)), limitations (Art. 14), exhaustion (Art. 15), intervening rights
  (Art. 16), date from which rights prevail (Art. 11).
* Appeals (Arts. 68, 69, 72), international jurisdiction of EU trade mark courts
  (Arts. 125, 126, C-172/18 AMS Neve).
* Conversion (Arts. 139, 140): time limits by cause and the Member States excluded, including
  by language.
* TMD: transposition dates, Member State options, national grace period start (Art. 16(1) to
  (3)), cooling-off of at least two months (Art. 43(3)), minimum renewal window (Art. 49(3)).
* Regulation 386/2012: tasks and activities (Art. 2), meetings (Art. 4), dates.

## Time computation

EUIPO time limits in months end on the day of the same number in the relevant later month, or on
the last day of that month (`Date.addMonths`, which is also Art. 3(2)(c) of Regulation 1182/71,
the rule used by the delegated rules on time limits); a time limit expiring on a day on which the
Office is not open for receipt of documents (Art. 101(2), weekends and the days fixed by the
Executive Director) is extended to the next day on which it is open (`officeEnd`, reusing
`Reg1182_71.nextWorkingDay` with the closing days as holidays). Results are day numbers
(`Date.toDays`). The registration term runs to the anniversary of the filing date
(`expiry`, EUIPO practice); a filing on 29 February is handled by `addMonths` (28 February).

Money is in euro cents.
-/

namespace EuLaw.IP.TradeMark

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions

/-! ## Calendar helpers -/

/-- The same day `n` months earlier; if that month is too short, its last day. -/
def monthsBefore (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  ⟨idx / 12, idx % 12 + 1, min d.day (daysInMonth (idx / 12) (idx % 12 + 1))⟩

/-- End of a time limit of `months` months running from `event` before the Office: the same day
    of the month (or the last day), extended to the next day on which the Office is open. -/
def officeEnd (closed : List Date) (event : Date) (months : Nat) : Nat :=
  nextWorkingDay closed (event.addMonths months).toDays

/-- A time limit before the Office never ends before the plain calendar date. -/
theorem le_officeEnd (closed : List Date) (event : Date) (months : Nat) :
    (event.addMonths months).toDays ≤ officeEnd closed event months :=
  le_nextWorkingDay closed _

/-- A longer time limit from the same event never ends earlier. -/
theorem officeEnd_mono (closed : List Date) {event : Date} (hv : event.Valid) {m n : Nat}
    (h : m ≤ n) : officeEnd closed event m ≤ officeEnd closed event n :=
  nextWorkingDay_mono closed (Copyright.CollectiveManagement.addMonths_le_of_le hv h)

/-! ## Signs and absolute grounds (Arts. 4, 7, 59 EUTMR; Art. 4 TMD) -/

/-- The absolute grounds of Art. 7(1) EUTMR, points (a) to (m), with the three shape grounds of
    point (e). -/
inductive AbsoluteGround where
  /-- (a) not a sign within Art. 4 (capable of distinguishing and of clear and precise
      representation, C-273/00 Sieckmann). -/
  | notASign
  /-- (b) devoid of distinctive character. -/
  | nonDistinctive
  /-- (c) exclusively descriptive. -/
  | descriptive
  /-- (d) customary in the current language or trade practice. -/
  | customary
  /-- (e)(i) shape or other characteristic resulting from the nature of the goods. -/
  | shapeNature
  /-- (e)(ii) shape or other characteristic necessary to obtain a technical result. -/
  | shapeTechnical
  /-- (e)(iii) shape or other characteristic giving substantial value to the goods. -/
  | shapeValue
  /-- (f) contrary to public policy or morality. -/
  | publicPolicy
  /-- (g) deceptive. -/
  | deceptive
  /-- (h) Art. 6ter Paris Convention emblems not authorised. -/
  | parisSixTer
  /-- (i) other badges, emblems or escutcheons of particular public interest without consent. -/
  | publicInterestEmblem
  /-- (j) designations of origin and geographical indications. -/
  | originOrGI
  /-- (k) traditional terms for wine. -/
  | wineTerm
  /-- (l) traditional specialities guaranteed. -/
  | tsg
  /-- (m) earlier plant variety denominations. -/
  | plantVariety
  deriving DecidableEq, Repr

open AbsoluteGround

/-- All absolute grounds, in the order of Art. 7(1). -/
def AbsoluteGround.all : List AbsoluteGround :=
  [notASign, nonDistinctive, descriptive, customary, shapeNature, shapeTechnical, shapeValue,
   publicPolicy, deceptive, parisSixTer, publicInterestEmblem, originOrGI, wineTerm, tsg,
   plantVariety]

/-- Art. 7(3): only points (b), (c) and (d) can be overcome by distinctiveness acquired through
    use. -/
def AbsoluteGround.curableByUse : AbsoluteGround → Bool
  | nonDistinctive | descriptive | customary => true
  | _ => false

/-- The facts of the absolute-grounds examination for a set of goods. -/
structure AbsoluteFacts where
  /-- The grounds that apply in at least part of the Union (Art. 7(2)). -/
  grounds : List AbsoluteGround
  /-- Distinctiveness acquired through use for the goods, throughout the territory where the
      ground applies (Art. 7(3); C-98/13 Freixenet on the relevant territory). -/
  acquiredDistinctiveness : Bool := false
  deriving Repr

/-- Art. 7(1) and (3), Art. 42(1): the application is refused if any ground applies that is not
    overcome by acquired distinctiveness. -/
def refusedOnAbsoluteGrounds (f : AbsoluteFacts) : Bool :=
  f.grounds.any fun g => !(g.curableByUse && f.acquiredDistinctiveness)

/-- Art. 7(3), C-299/99 Philips v Remington: a shape ground is never overcome by use. -/
theorem shape_not_curable (f : AbsoluteFacts) (h : shapeTechnical ∈ f.grounds) :
    refusedOnAbsoluteGrounds f = true := by
  unfold refusedOnAbsoluteGrounds
  exact List.any_eq_true.mpr ⟨shapeTechnical, h, by simp [AbsoluteGround.curableByUse]⟩

/-- Exactly three of the fifteen grounds can be cured by use. -/
theorem curable_count : (AbsoluteGround.all.filter AbsoluteGround.curableByUse).length = 3 := by
  decide

/-- Art. 7(3): with acquired distinctiveness, a mark refused only on (b), (c) or (d) is
    registrable. -/
theorem acquired_cures (gs : List AbsoluteGround) (h : ∀ g ∈ gs, g.curableByUse = true) :
    refusedOnAbsoluteGrounds { grounds := gs, acquiredDistinctiveness := true } = false := by
  unfold refusedOnAbsoluteGrounds
  rw [List.any_eq_false]
  intro g hg
  simp [h g hg]

/-- Art. 7(2): the unitary character means that a ground obtaining in one Member State (for
    instance a descriptive word in one language) suffices for refusal in the whole Union. -/
def refusedForUnion (statesWhereGroundApplies : List MemberState) : Bool :=
  !statesWhereGroundApplies.isEmpty

/-- Art. 59: absolute grounds for invalidity of a registered EU trade mark. -/
structure InvalidityAbsoluteFacts where
  /-- Grounds of Art. 7 that applied at the filing date. -/
  groundsAtFiling : List AbsoluteGround
  /-- Distinctiveness acquired through use before registration (Art. 7(3)). -/
  distinctiveBeforeRegistration : Bool := false
  /-- Distinctiveness acquired through use after registration (Art. 59(2)). -/
  distinctiveAfterRegistration : Bool := false
  /-- The applicant acted in bad faith when filing (Art. 59(1)(b)). -/
  badFaith : Bool := false
  deriving Repr

/-- Art. 59(1) and (2): declared invalid if registered contrary to Art. 7 (save for (b) to (d)
    cured by use before or after registration) or if filed in bad faith. -/
def invalidOnAbsoluteGrounds (f : InvalidityAbsoluteFacts) : Bool :=
  f.badFaith ||
    f.groundsAtFiling.any fun g =>
      !(g.curableByUse && (f.distinctiveBeforeRegistration || f.distinctiveAfterRegistration))

/-- Bad faith is not a ground for refusal in the examination of an EU trade mark application
    (Art. 7 does not list it) but always a ground for invalidity (Art. 59(1)(b)): an application
    with no Art. 7 ground is registered and can then be declared invalid. -/
theorem badFaith_only_invalidity :
    refusedOnAbsoluteGrounds { grounds := [] } = false ∧
      invalidOnAbsoluteGrounds { groundsAtFiling := [], badFaith := true } = true := by
  decide

/-- Every ground of refusal that was not cured is also a ground of invalidity. -/
theorem refused_then_invalid (gs : List AbsoluteGround)
    (h : refusedOnAbsoluteGrounds { grounds := gs } = true) :
    invalidOnAbsoluteGrounds { groundsAtFiling := gs } = true := by
  unfold refusedOnAbsoluteGrounds at h
  unfold invalidOnAbsoluteGrounds
  simpa using h

/-- Member State options of the TMD (national law), each named after its provision. -/
structure NationalOptions where
  /-- Art. 4(2): bad faith also a ground for refusal. -/
  badFaithRefusal : Bool := false
  /-- Art. 4(3)(a): use prohibited under other law. -/
  otherLawGround : Bool := false
  /-- Art. 4(3)(b): signs of high symbolic value. -/
  highSymbolicValue : Bool := false
  /-- Art. 4(3)(c): other badges, emblems and escutcheons of public interest. -/
  publicInterestEmblems : Bool := false
  /-- Art. 4(5): distinctiveness acquired between application and registration counts. -/
  distinctivenessUntilRegistration : Bool := false
  /-- Art. 5(4)(a): earlier non-registered marks and signs used in trade. -/
  unregisteredSigns : Bool := false
  /-- Art. 5(4)(b): other earlier rights (name, portrayal, copyright, industrial property). -/
  otherEarlierRights : Bool := false
  /-- Art. 5(4)(c): confusion with a mark protected abroad, applicant in bad faith. -/
  foreignMarkBadFaith : Bool := false
  /-- Art. 9(2): acquiescence also for the rights of Art. 5(4). -/
  acquiescenceOtherRights : Bool := false
  /-- Art. 16(2): opposition after registration. -/
  postRegistrationOpposition : Bool := false
  /-- Art. 42: class fees beyond the first class. -/
  classFees : Bool := false
  /-- Art. 49(1): payment of the renewal fee deemed a request. -/
  paymentIsRenewalRequest : Bool := false
  /-- Art. 49(3): months before expiry from which renewal is possible (at least six). -/
  renewalWindowMonths : Nat := 6
  deriving Repr

/-- Art. 49(3) TMD: the window must be at least six months. -/
def NationalOptions.compliant (o : NationalOptions) : Bool := o.renewalWindowMonths ≥ 6

/-- Dates on which national acquired distinctiveness is assessed (TMD Art. 4(4), (5)). -/
inductive DistinctivenessAt where
  | beforeApplication
  | betweenApplicationAndRegistration
  | afterRegistrationBeforeInvalidityApplication
  | afterInvalidityApplication
  deriving DecidableEq, Repr

/-- TMD Art. 4(4) and (5): whether distinctiveness acquired at the given time overcomes a
    ground (b) to (d), in refusal (`invalidity = false`) or invalidity proceedings. -/
def nationalDistinctivenessCounts (o : NationalOptions) (invalidity : Bool) :
    DistinctivenessAt → Bool
  | .beforeApplication => true
  | .betweenApplicationAndRegistration => invalidity || o.distinctivenessUntilRegistration
  | .afterRegistrationBeforeInvalidityApplication => invalidity
  | .afterInvalidityApplication => false

/-- TMD Art. 4(1) and (2): grounds that refuse or invalidate a national mark, with the options
    of Art. 4(2) and (3) as extra facts. -/
def nationalAbsoluteRefusal (o : NationalOptions) (f : AbsoluteFacts) (badFaith otherLaw
    highSymbolic emblem : Bool) : Bool :=
  refusedOnAbsoluteGrounds f || (o.badFaithRefusal && badFaith) || (o.otherLawGround && otherLaw)
    || (o.highSymbolicValue && highSymbolic) || (o.publicInterestEmblems && emblem)

/-- TMD Art. 4(2): bad faith is always a ground of invalidity, refusal only if the Member State
    opts in. -/
theorem national_badFaith_refusal_optional :
    nationalAbsoluteRefusal {} { grounds := [] } true false false false = false ∧
      nationalAbsoluteRefusal { badFaithRefusal := true } { grounds := [] } true false false false
        = true := by
  decide

/-! ## Relative grounds (Art. 8 EUTMR; Art. 5 TMD) -/

/-- Degree of identity or similarity of signs, or of goods and services. -/
inductive Similarity where
  | identical
  | similar
  | dissimilar
  deriving DecidableEq, Repr

/-- The comparison between a later mark and an earlier mark. The likelihood of confusion, the
    reputation and the unfair advantage or detriment are global assessments (C-251/95 Sabel,
    C-39/97 Canon, C-252/07 Intel) and are inputs. -/
structure Conflict where
  signs : Similarity
  goods : Similarity
  likelihoodOfConfusion : Bool := false
  /-- Reputation of the earlier mark in the Union (EU mark) or in the Member State. -/
  reputation : Bool := false
  /-- Use of the later mark would take unfair advantage of or be detrimental to the
      distinctive character or repute (Art. 8(5)), which presupposes a link (C-252/07 Intel). -/
  unfairAdvantageOrDetriment : Bool := false
  dueCause : Bool := false
  deriving Repr

/-- Art. 8(1)(a): double identity. -/
def Conflict.doubleIdentity (c : Conflict) : Bool :=
  c.signs == .identical && c.goods == .identical

/-- Art. 8(1)(b): similarity of the signs and of the goods, cumulatively, and likelihood of
    confusion (C-39/97 Canon: no confusion if the goods are not similar). -/
def Conflict.confusion (c : Conflict) : Bool :=
  c.signs != .dissimilar && c.goods != .dissimilar && c.likelihoodOfConfusion

/-- Art. 8(5): reputation, similar signs, any goods, unfair advantage or detriment without due
    cause. -/
def Conflict.reputationGround (c : Conflict) : Bool :=
  c.reputation && c.signs != .dissimilar && c.unfairAdvantageOrDetriment && !c.dueCause

/-- Art. 8(1) and (5): the later mark conflicts with the earlier mark. -/
def Conflict.conflicts (c : Conflict) : Bool :=
  c.doubleIdentity || c.confusion || c.reputationGround

/-- Art. 8(1)(a): double identity needs no assessment of confusion (C-291/00 LTJ Diffusion). -/
theorem doubleIdentity_suffices (c : Conflict) (hs : c.signs = .identical)
    (hg : c.goods = .identical) : c.conflicts = true := by
  simp [Conflict.conflicts, Conflict.doubleIdentity, hs, hg]

/-- Dissimilar goods: only a mark with a reputation can prevail (Art. 8(5), C-292/00
    Davidoff). -/
theorem dissimilar_goods_only_reputation (c : Conflict) (hg : c.goods = .dissimilar) :
    c.conflicts = c.reputationGround := by
  simp [Conflict.conflicts, Conflict.doubleIdentity, Conflict.confusion, hg]

/-- Dissimilar signs never conflict, whatever the goods. -/
theorem dissimilar_signs_no_conflict (c : Conflict) (hs : c.signs = .dissimilar) :
    c.conflicts = false := by
  simp [Conflict.conflicts, Conflict.doubleIdentity, Conflict.confusion,
    Conflict.reputationGround, hs]

/-- The date that counts for precedence (Art. 8(2)(a), Art. 36): the priority date if a valid
    priority is claimed, otherwise the filing date (day number). -/
def precedenceDate (filing : Date) (priority : Option Date) : Nat :=
  match priority with
  | some p => p.toDays
  | none => filing.toDays

/-- Art. 8(2)(a): an earlier trade mark has an earlier filing or priority date. -/
def isEarlier (earlier later : Nat) : Bool := earlier < later

/-- Precedence is a strict order: two marks are never each earlier than the other. -/
theorem isEarlier_asymm (a b : Nat) (h : isEarlier a b = true) : isEarlier b a = false := by
  simp [isEarlier] at *; omega

/-- Earlier rights that can found an opposition (Art. 46(1)) and the Art. 8 grounds each can
    invoke. -/
inductive EarlierRight where
  /-- Art. 8(2) earlier mark (proprietor or authorised licensee): Art. 8(1) and (5). -/
  | earlierMark
  /-- Art. 8(3) mark of a principal filed by an agent. -/
  | agentFiling
  /-- Art. 8(4) non-registered mark or sign of more than mere local significance. -/
  | nonRegisteredSign
  /-- Art. 8(6) designation of origin or geographical indication. -/
  | originOrGI
  deriving DecidableEq, Repr

/-- The provisions of Art. 8 that each earlier right can invoke (Art. 46(1)(a) to (d)). -/
def EarlierRight.grounds : EarlierRight → List String
  | .earlierMark => ["8(1)", "8(5)"]
  | .agentFiling => ["8(3)"]
  | .nonRegisteredSign => ["8(4)"]
  | .originOrGI => ["8(6)"]

/-- Art. 8(5) requires a registered earlier mark: an unregistered sign cannot invoke it. -/
theorem nonRegistered_no_reputation_ground : "8(5)" ∉ EarlierRight.nonRegisteredSign.grounds := by
  decide

/-- Art. 8 ("upon opposition"), Art. 42: relative grounds are not examined of the Office's own
    motion; the application is refused on them only after an admissible opposition. -/
def refusedOnRelativeGrounds (opposed : Bool) (c : Conflict) (earlier : Bool) : Bool :=
  opposed && earlier && c.conflicts

/-- Without opposition, no relative ground ever leads to refusal of an EU trade mark. -/
theorem no_opposition_no_refusal (c : Conflict) (e : Bool) :
    refusedOnRelativeGrounds false c e = false := rfl

/-! ## Filing date, priority and seniority (Arts. 32 to 41) -/

/-- Art. 32 and Art. 41(3): the filing date is the date of filing of the documents if the
    application fee is paid within one month; otherwise the date on which the default is
    remedied (the payment). -/
def filingDate (documents feePaid : Date) : Date :=
  if feePaid.toDays ≤ (documents.addMonths 1).toDays then documents else feePaid

/-- The filing date is never before the documents were filed. -/
theorem documents_le_filingDate {d : Date} (hd : d.Valid) (p : Date) :
    d.toDays ≤ (filingDate d p).toDays := by
  unfold filingDate
  split
  · exact Nat.le_refl _
  · have := Date.toDays_le_addMonths hd 1
    omega

/-- A Convention priority claim (Arts. 34, 35). -/
structure PriorityClaim where
  /-- Date of filing of the first application. -/
  firstFiling : Date
  /-- Filed in or for a Paris Convention or WTO State, or a State with published reciprocity
      (Art. 34(1), (5)). -/
  parisWTOOrReciprocity : Bool := true
  /-- Same trade mark, goods identical with or contained in those of the first filing. -/
  sameMarkAndGoods : Bool := true
  /-- First application in the sense of Art. 34(4). -/
  firstApplication : Bool := true
  /-- Date on which the supporting documents were filed (Art. 35(1)), if any. -/
  documents : Option Date := none
  deriving Repr

/-- Art. 34(1): priority period of six months from the first filing. -/
def priorityEnd (closed : List Date) (firstFiling : Date) : Nat := officeEnd closed firstFiling 6

/-- Arts. 34 and 35(1), Art. 41(6): the priority is valid if the EU application is filed after
    the first filing and within six months, with the substantive conditions, and the documents
    within three months of the EU filing date. -/
def PriorityClaim.valid (closed : List Date) (c : PriorityClaim) (eutmFiling : Date) : Bool :=
  c.parisWTOOrReciprocity && c.sameMarkAndGoods && c.firstApplication &&
    decide (c.firstFiling.toDays < eutmFiling.toDays) &&
    decide (eutmFiling.toDays ≤ priorityEnd closed c.firstFiling) &&
    match c.documents with
    | some d => decide (d.toDays ≤ officeEnd closed eutmFiling 3)
    | none => false

/-- The precedence date of an application with an optional priority claim, which counts only if
    valid (Art. 36). -/
def applicationPrecedence (closed : List Date) (filing : Date) (c : Option PriorityClaim) : Nat :=
  match c with
  | some p => if p.valid closed filing then p.firstFiling.toDays else filing.toDays
  | none => filing.toDays

/-- Priority can only move the precedence date back, never forward. -/
theorem applicationPrecedence_le (closed : List Date) (filing : Date) (c : Option PriorityClaim) :
    applicationPrecedence closed filing c ≤ filing.toDays := by
  unfold applicationPrecedence
  cases c with
  | none => exact Nat.le_refl _
  | some p =>
    simp only
    split
    · rename_i h
      simp [PriorityClaim.valid] at h
      omega
    · exact Nat.le_refl _

/-- Art. 38(1),(3): the first display must already have taken place at filing.
    At day precision the display can precede filing on the same day. The six-month
    window cannot extend an existing Art. 34 priority period. This tests time
    only, assuming a qualifying exhibition and a claim made with the application. -/
def exhibitionPriorityValid (closed : List Date) (firstDisplay eutmFiling : Date)
    (firstFilingPriorityEnd : Option Nat) : Bool :=
  decide (firstDisplay.toDays ≤ eutmFiling.toDays ∧
    eutmFiling.toDays ≤ officeEnd closed firstDisplay 6) &&
    match firstFilingPriorityEnd with
    | some e => decide (eutmFiling.toDays ≤ e)
    | none => true

/-- Art. 38(1). Office closures can move the deadline but never the first
    day from which exhibition priority is available. -/
theorem exhibition_window (closed : List Date) (display filing : Date) (limit : Option Nat)
    (h : exhibitionPriorityValid closed display filing limit = true) :
    display.toDays ≤ filing.toDays ∧ filing.toDays ≤ officeEnd closed display 6 := by
  unfold exhibitionPriorityValid at h
  rw [Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

/-- Art. 38(3). A later exhibition cannot extend a filing-priority period. -/
theorem exhibition_respects_priority (closed : List Date) (display filing : Date) (limit : Nat)
    (h : exhibitionPriorityValid closed display filing (some limit) = true) :
    filing.toDays ≤ limit := by
  unfold exhibitionPriorityValid at h
  rw [Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

/-- When a seniority claim is made (Arts. 39, 40). -/
inductive SeniorityStage where
  /-- Together with the application (Art. 39(2)). -/
  | withApplication
  /-- After filing, on the given date (Art. 39(2): within two months of the filing date). -/
  | afterFiling (claim : Date)
  /-- After registration of the EU trade mark (Art. 40), at any time. -/
  | afterRegistration
  deriving DecidableEq, Repr

/-- Arts. 39(1), 40(1): seniority of an earlier national (or Benelux, or international with
    effect in a Member State) registration, identical mark, same proprietor, goods identical
    with or contained in those of the earlier mark. Art. 39(2): a separate claim
    may follow filing later on the same day, but never on an earlier day. -/
def seniorityAdmissible (closed : List Date) (identical sameProprietor goodsContained
    earlierRegistered : Bool) (filing : Date) : SeniorityStage → Bool
  | .withApplication | .afterRegistration =>
      identical && sameProprietor && goodsContained && earlierRegistered
  | .afterFiling c =>
      identical && sameProprietor && goodsContained && earlierRegistered &&
        decide (filing.toDays ≤ c.toDays ∧ c.toDays ≤ officeEnd closed filing 2)

/-- Art. 39(2). A separate, pre-registration seniority claim must fall
    between filing and the end of the two-month period. -/
theorem seniority_window (closed : List Date) (identical owner goods registered : Bool)
    (filing claim : Date)
    (h : seniorityAdmissible closed identical owner goods registered filing (.afterFiling claim) = true) :
    filing.toDays ≤ claim.toDays ∧ claim.toDays ≤ officeEnd closed filing 2 := by
  simp only [seniorityAdmissible] at h
  rw [Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

/-- Art. 39(4): the seniority lapses if the earlier mark is declared invalid, or revoked with
    effect before the filing or priority date of the EU trade mark (`precedence`). -/
def seniorityLapses (invalidated : Bool) (revocationEffect : Option Date) (precedence : Nat) :
    Bool :=
  invalidated ||
    match revocationEffect with
    | some d => decide (d.toDays < precedence)
    | none => false

/-- Art. 39(3): surrender or lapse of the earlier national mark does not end the seniority
    (only invalidity or early revocation does). -/
theorem surrender_keeps_seniority (p : Nat) : seniorityLapses false none p = false := rfl

/-! ## Examination, opposition and time limits (Arts. 41 to 47, 101, 104, 105) -/

/-- Art. 46(1): opposition period of three months following publication of the application. -/
def oppositionEnd (closed : List Date) (publication : Date) : Nat :=
  officeEnd closed publication 3

/-- Art. 46(1), (3): notice of opposition filed after publication and by the end of the period,
    opposition fee paid within the period. -/
def oppositionAdmissible (closed : List Date) (publication filed feePaid : Date) : Bool :=
  decide (publication.toDays < filed.toDays) &&
    decide (filed.toDays ≤ oppositionEnd closed publication) &&
    decide (feePaid.toDays ≤ oppositionEnd closed publication)

/-- Art. 45(2): third-party observations before the end of the opposition period or, if an
    opposition was filed, before the final decision on it. -/
def observationsInTime (closed : List Date) (publication submitted : Date)
    (oppositionDecision : Option Date) : Bool :=
  match oppositionDecision with
  | some d => decide (submitted.toDays < d.toDays)
  | none => decide (submitted.toDays ≤ oppositionEnd closed publication)

/-- Art. 41(2): period to remedy deficiencies of filing, two months from notification. -/
def remedyEnd (closed : List Date) (notification : Date) : Nat := officeEnd closed notification 2

/-- Time limits relevant to continuation and restitutio (Arts. 104(5), 105(2)). -/
inductive TimeLimit where
  | filingFee32
  | priority34
  | exhibition38
  | remedy41
  | seniorityAfterFiling39
  | priorityDocuments35
  | opposition46
  | oppositionFee46
  | renewal53
  | appeal68
  | generalCourt72
  | restitutio104
  | continuation105
  | conversion139
  /-- A period specified by the Office (e.g. for observations, Art. 47(1)). -/
  | officeSpecified
  deriving DecidableEq, Repr

/-- Art. 105(2): time limits excluded from continuation of proceedings. -/
def TimeLimit.continuationExcluded : TimeLimit → Bool
  | .filingFee32 | .priority34 | .exhibition38 | .remedy41 | .seniorityAfterFiling39
  | .opposition46 | .oppositionFee46 | .renewal53 | .appeal68 | .generalCourt72
  | .restitutio104 | .continuation105 | .conversion139 => true
  | .priorityDocuments35 | .officeSpecified => false

/-- Art. 104(5): time limits excluded from restitutio in integrum. -/
def TimeLimit.restitutioExcluded : TimeLimit → Bool
  | .restitutio104 | .opposition46 | .oppositionFee46 | .continuation105 => true
  | _ => false

/-- Art. 104(5), 105(2): the opposition period can be neither continued nor restored: a late
    opponent has no remedy before the Office (only invalidity proceedings later). -/
theorem opposition_no_remedy :
    TimeLimit.opposition46.continuationExcluded = true ∧
      TimeLimit.opposition46.restitutioExcluded = true := ⟨rfl, rfl⟩

/-- A missed renewal can be restored (restitutio) but not continued. -/
theorem renewal_restitutio_only :
    TimeLimit.renewal53.continuationExcluded = true ∧
      TimeLimit.renewal53.restitutioExcluded = false := ⟨rfl, rfl⟩

/-- Art. 105(1): continuation requested within two months of the expiry of the unobserved time
    limit, with the omitted act. -/
def continuationEnd (closed : List Date) (limitExpiry : Date) : Nat :=
  officeEnd closed limitExpiry 2

/-- Art. 104(2): restitutio within two months of the removal of the obstacle and within the
    year following the expiry of the unobserved time limit; for renewal, that year is reduced by
    the six-month grace period. Reading adopted: for renewal the unobserved time limit is the end
    of the grace period, so the outer limit is six months after it. -/
def restitutioEnd (closed : List Date) (removal limitExpiry : Date) (renewal : Bool) : Nat :=
  min (officeEnd closed removal 2)
    (if renewal then (limitExpiry.addMonths 6).toDays else (limitExpiry.addMonths 12).toDays)

/-- Restitutio is never available beyond one year after the unobserved time limit. -/
theorem restitutioEnd_le_year {e : Date} (he : e.Valid) (closed : List Date) (r : Date)
    (renewal : Bool) : restitutioEnd closed r e renewal ≤ (e.addMonths 12).toDays := by
  unfold restitutioEnd
  have h6 := Copyright.CollectiveManagement.addMonths_le_of_le he (show 6 ≤ 12 by omega)
  cases renewal
  · exact Nat.min_le_right _ _
  · exact Nat.le_trans (Nat.min_le_right _ _) h6

/-! ## Duration and renewal (Arts. 52, 53 EUTMR; Arts. 48, 49 TMD) -/

/-- Art. 52: expiry of the `k`-th ten-year term (k = 1 for the initial registration), on the
    anniversary of the filing date. -/
def expiry (filing : Date) (k : Nat) : Date := filing.addMonths (120 * k)

/-- The direct computation from the filing date and the chained computation from the previous
    expiry can differ for a filing on 29 February: the anniversary rule is an assumption. -/
theorem expiry_chain_differs :
    expiry ⟨2016, 2, 29⟩ 2 ≠ (expiry ⟨2016, 2, 29⟩ 1).addMonths 120 := by decide

/-- Position of a renewal request with respect to the Art. 53(3) periods. -/
inductive RenewalTiming where
  /-- Before the six-month period prior to expiry. -/
  | tooEarly
  /-- In the six months prior to expiry: basic renewal fees only. -/
  | inTime
  /-- In the further six months after expiry: additional fee for late renewal. -/
  | grace
  /-- After the grace period: the registration expires (Art. 53(8)); only restitutio. -/
  | late
  deriving DecidableEq, Repr

/-- Art. 53(3): first day on which renewal may be requested. -/
def renewalStart (e : Date) : Nat := (monthsBefore e 6).toDays

/-- Art. 53(3): last day of the grace period. -/
def graceEnd (closed : List Date) (e : Date) : Nat := officeEnd closed e 6

/-- Art. 53(3): timing of a request (and payment) made on `r` for a registration expiring on
    `e`. -/
def renewalTiming (closed : List Date) (e r : Date) : RenewalTiming :=
  if r.toDays < renewalStart e then .tooEarly
  else if r.toDays ≤ nextWorkingDay closed e.toDays then .inTime
  else if r.toDays ≤ graceEnd closed e then .grace
  else .late

/-- A request between the opening of the period and the expiry date is in time. -/
theorem inTime_of_window (closed : List Date) (e r : Date) (h1 : renewalStart e ≤ r.toDays)
    (h2 : r.toDays ≤ e.toDays) : renewalTiming closed e r = .inTime := by
  unfold renewalTiming
  have := le_nextWorkingDay closed e.toDays
  have h3 : ¬ r.toDays < renewalStart e := by omega
  have h4 : r.toDays ≤ nextWorkingDay closed e.toDays := by omega
  simp [h3, h4]

/-- Nothing filed by the expiry date is ever late. -/
theorem not_late_before_expiry (closed : List Date) (e r : Date) (h : r.toDays ≤ e.toDays) :
    renewalTiming closed e r ≠ .late := by
  unfold renewalTiming
  have := le_nextWorkingDay closed e.toDays
  have h4 : r.toDays ≤ nextWorkingDay closed e.toDays := by omega
  by_cases h0 : r.toDays < renewalStart e <;> simp [h0, h4]

/-- Art. 53(6): renewal takes effect from the day following expiry. -/
def renewalEffect (e : Date) : Date := e.addDays 1

/-! ## Fees (Annex I), in euro cents -/

/-- Kinds of EU trade marks (Arts. 74, 83). -/
inductive MarkKind where
  | individual
  | collective
  | certification
  deriving DecidableEq, Repr

/-- Annex I A points 1, 2, 5, 6 (application) and 11, 12, 15, 16 (renewal): basic fee. -/
def basicFee : MarkKind → Bool → Nat
  | .individual, true => 85000
  | .individual, false => 100000
  | _, true => 150000
  | _, false => 180000

/-- Annex I A points 3, 4, 7, 8, 13, 14, 17, 18: EUR 50 for the second class, EUR 150 for each
    class beyond two. -/
def classFees (classes : Nat) : Nat :=
  (if classes ≥ 2 then 5000 else 0) + 15000 * (classes - 2)

/-- Art. 31(2): application fee for `classes` classes (at least one), filed electronically or
    not. The renewal fee (Art. 53(3)) has the same amounts. -/
def applicationFee (k : MarkKind) (electronic : Bool) (classes : Nat) : Nat :=
  basicFee k electronic + classFees classes

/-- Art. 53(3), Annex I A points 11 to 18. -/
def renewalFee (k : MarkKind) (electronic : Bool) (classes : Nat) : Nat :=
  applicationFee k electronic classes

/-- Annex I A point 19: 25 % of the belated renewal fee, at most EUR 1 500 (cents, rounded
    down; the fee amounts are multiples of EUR 50, so the quarter is exact in cents). -/
def lateRenewalSurcharge (fee : Nat) : Nat := min (fee * 25 / 100) 150000

/-- Fee due for a renewal made at the given timing (`none` when renewal is not possible). -/
def renewalPayment (t : RenewalTiming) (k : MarkKind) (electronic : Bool) (classes : Nat) :
    Option Nat :=
  match t with
  | .inTime => some (renewalFee k electronic classes)
  | .grace =>
      some (renewalFee k electronic classes + lateRenewalSurcharge (renewalFee k electronic classes))
  | _ => none

/-- Annex I B: individual fee for designating the Union in an international registration
    (amount in euro, paid in Swiss francs to WIPO), also for renewal. -/
def madridIndividualFee (k : MarkKind) (classes : Nat) : Nat :=
  (if k == .individual then 82000 else 140000) + classFees classes

/-- Annex I A point 9: search fee, EUR 12 times the number of participating national offices. -/
def searchFee (offices : Nat) : Nat := 1200 * offices

/-- Annex I A points 26, 27: EUR 200 per registration or cancellation of a licence or other
    right, at most EUR 1 000 for requests submitted together. -/
def licenceFee (requests : Nat) : Nat := min (20000 * requests) 100000

/-- Other fixed fees of Annex I A. -/
inductive FixedFee where
  | opposition | revocationOrInvalidity | appeal | restitutio | conversion | continuation
  | division | alteration | internationalApplication | reviewOfCosts
  deriving DecidableEq, Repr

/-- Amounts of the fixed fees (points 10, 20 to 25, 28, 33, 34). -/
def FixedFee.amount : FixedFee → Nat
  | .opposition => 32000
  | .revocationOrInvalidity => 63000
  | .appeal => 72000
  | .restitutio => 20000
  | .conversion => 20000
  | .continuation => 40000
  | .division => 25000
  | .alteration => 20000
  | .internationalApplication => 30000
  | .reviewOfCosts => 10000

/-- Each class beyond two adds EUR 150. -/
theorem classFees_succ (n : Nat) (h : 2 ≤ n) : classFees (n + 1) = classFees n + 15000 := by
  unfold classFees
  have h1 : n + 1 ≥ 2 := by omega
  simp only [h1, h, ↓reduceIte]
  omega

/-- Class fees grow with the number of classes. -/
theorem classFees_mono {a b : Nat} (h : a ≤ b) : classFees a ≤ classFees b := by
  unfold classFees
  split <;> split <;> omega

/-- Closed form of the electronic individual application fee for `n ≥ 2` classes. -/
theorem applicationFee_closed (n : Nat) (h : 2 ≤ n) :
    applicationFee .individual true n = 90000 + 15000 * (n - 2) := by
  simp only [applicationFee, basicFee, classFees, h, ↓reduceIte]
  omega

/-- Electronic filing saves EUR 150 (individual) or EUR 300 (collective, certification). -/
theorem electronic_saving (k : MarkKind) (n : Nat) :
    applicationFee k false n = applicationFee k true n + (if k == .individual then 15000 else 30000)
    := by
  cases k <;> simp [applicationFee, basicFee] <;> omega

/-- The surcharge never exceeds EUR 1 500. -/
theorem surcharge_le_cap (fee : Nat) : lateRenewalSurcharge fee ≤ 150000 := Nat.min_le_right _ _

/-- The cap is reached for an electronic individual renewal from 36 classes on. -/
theorem surcharge_cap_reached (n : Nat) (h : 36 ≤ n) :
    lateRenewalSurcharge (renewalFee .individual true n) = 150000 := by
  have h2 : n ≥ 2 := by omega
  simp only [lateRenewalSurcharge, renewalFee, applicationFee, basicFee, classFees, h2,
    ↓reduceIte]
  apply Nat.min_eq_right
  omega

/-- Below 36 classes the electronic individual surcharge is strictly below the cap. -/
theorem surcharge_below_cap (n : Nat) (h : n < 36) :
    lateRenewalSurcharge (renewalFee .individual true n) < 150000 := by
  simp only [lateRenewalSurcharge, renewalFee, applicationFee, basicFee, classFees]
  split <;> omega

/-- The licence fee cap is reached from five requests. -/
theorem licenceFee_cap (n : Nat) (h : 5 ≤ n) : licenceFee n = 100000 := by
  unfold licenceFee; omega

/-! ## Genuine use, revocation and proof of use (Arts. 18, 47, 58, 62, 64; TMD Arts. 16 to 19,
44, 46, 47) -/

/-- An act of use of the mark for one item of the goods or services (identified by a number). -/
structure Use where
  date : Date
  goods : Nat
  /-- Genuine use: real commercial exploitation to create or keep a market share, not token
      use (C-40/01 Ansul, C-416/04 P Sunrider). -/
  genuine : Bool := true
  /-- In the Union for an EU mark (territorial borders not decisive, C-149/11 Leno Merken), in
      the Member State for a national mark. -/
  inTerritory : Bool := true
  /-- By the proprietor or with its consent (Art. 18(2)), in the registered form or one not
      altering its distinctive character, or export affixing (Art. 18(1)(a), (b)). -/
  authorised : Bool := true
  /-- Preparations for this use began only after the proprietor became aware that an
      application for revocation may be filed (Art. 58(1)(a)). -/
  preparedAfterAwareness : Bool := false
  deriving Repr

/-- The act is relevant use for goods `g`. -/
def Use.counts (u : Use) (g : Nat) : Bool := u.goods == g && u.genuine && u.inTerritory && u.authorised

/-- Some relevant use for `g` on a day in `[a, b)`. -/
def usedBetween (uses : List Use) (g a b : Nat) : Bool :=
  uses.any fun u => u.counts g && decide (a ≤ u.date.toDays) && decide (u.date.toDays < b)

/-- The five-year grace period from `start` (registration for an EU mark, Art. 18(1); completion
    of the registration procedure or the end of opposition for a national mark, TMD Art. 16(1)
    to (3)) has ended by `d`. -/
def graceOver (start d : Date) : Bool := decide ((start.addMonths 60).toDays ≤ d.toDays)

/-- Art. 58(1)(a), TMD Art. 19(3): use commenced or resumed in the three months before the
    application, after five years of non-use, prepared only after awareness, is disregarded. -/
def Use.disregarded (uses : List Use) (g : Nat) (application : Date) (u : Use) : Bool :=
  u.preparedAfterAwareness && decide ((monthsBefore application 3).toDays ≤ u.date.toDays) &&
    !usedBetween uses g (monthsBefore u.date 60).toDays u.date.toDays

/-- Relevant use in the five years preceding the application, not disregarded. Use started or
    resumed after a five-year gap but before the application cures it (Art. 58(1)(a), TMD
    Art. 19(2)), so only this window matters. -/
def usedBeforeApplication (uses : List Use) (g : Nat) (application : Date) : Bool :=
  uses.any fun u => u.counts g && decide ((monthsBefore application 60).toDays ≤ u.date.toDays) &&
    decide (u.date.toDays < application.toDays) && !u.disregarded uses g application

/-- Art. 58(1)(a): goods `g` liable to revocation for non-use on an application (or
    counterclaim) filed on `application`. -/
def revocableForNonUse (start application : Date) (uses : List Use) (g : Nat)
    (properReasons : Bool) : Bool :=
  graceOver start application && !properReasons && !usedBeforeApplication uses g application

/-- Art. 58(2): revocation only for the goods concerned. -/
def revokedGoods (registered : List Nat) (start application : Date) (uses : List Use)
    (properReasons : Nat → Bool) : List Nat :=
  registered.filter fun g => revocableForNonUse start application uses g (properReasons g)

/-- Revocation never reaches goods that are not registered. -/
theorem revokedGoods_subset (reg : List Nat) (s a : Date) (uses : List Use) (p : Nat → Bool)
    (g : Nat) (h : g ∈ revokedGoods reg s a uses p) : g ∈ reg :=
  (List.mem_filter.mp h).1

/-- No revocation for non-use during the five-year grace period. -/
theorem not_revocable_in_grace (s a : Date) (uses : List Use) (g : Nat) (p : Bool)
    (h : graceOver s a = false) : revocableForNonUse s a uses g p = false := by
  simp [revocableForNonUse, h]

/-- Use in the five years before the application, not prepared after awareness, defeats the
    application: in particular use resumed after a period of non-use (Art. 58(1)(a)). -/
theorem use_in_window_defeats (s a : Date) (uses : List Use) (g : Nat) (p : Bool) (u : Use)
    (hu : u ∈ uses) (hc : u.counts g = true) (hpa : u.preparedAfterAwareness = false)
    (h1 : (monthsBefore a 60).toDays ≤ u.date.toDays) (h2 : u.date.toDays < a.toDays) :
    revocableForNonUse s a uses g p = false := by
  have : usedBeforeApplication uses g a = true := by
    unfold usedBeforeApplication
    exact List.any_eq_true.mpr ⟨u, hu, by simp [hc, h1, h2, Use.disregarded, hpa]⟩
  simp [revocableForNonUse, this]

/-- Art. 47(2), (3), TMD Art. 44: in opposition, on the applicant's request, the opponent must
    prove use in the five years preceding the filing or priority date of the contested mark, if
    the earlier mark was then registered for at least five years; otherwise the opposition is
    rejected (for the goods not used). -/
def oppositionUseShown (start laterPrecedence : Date) (uses : List Use) (g : Nat)
    (properReasons : Bool) : Bool :=
  !graceOver start laterPrecedence || properReasons ||
    usedBetween uses g (monthsBefore laterPrecedence 60).toDays laterPrecedence.toDays

/-- Art. 64(2), TMD Art. 46(1), (2): in invalidity proceedings, proof of use in the five years
    preceding the invalidity application and, if the earlier mark was already five years
    registered at the filing or priority date of the contested mark, also in the five years
    preceding that date. -/
def invalidityUseShown (start laterPrecedence invalidityApplication : Date) (uses : List Use)
    (g : Nat) (properReasons : Bool) : Bool :=
  (!graceOver start invalidityApplication || properReasons ||
    usedBetween uses g (monthsBefore invalidityApplication 60).toDays
      invalidityApplication.toDays) &&
  oppositionUseShown start laterPrecedence uses g properReasons

/-- An earlier mark that could not have succeeded in opposition for lack of use cannot succeed in
    invalidity later either (the second sentence of Art. 64(2)). -/
theorem invalidity_requires_opposition_use (s l i : Date) (uses : List Use) (g : Nat) (p : Bool)
    (h : invalidityUseShown s l i uses g p = true) : oppositionUseShown s l uses g p = true := by
  simp [invalidityUseShown] at h
  exact h.2

/-- Art. 127(3) EUTMR, TMD Art. 17: the infringement claimant can be met by the plea that the
    mark could be revoked for non-use at the time the action was brought. -/
def nonUseDefence (start action : Date) (uses : List Use) (g : Nat) (properReasons : Bool) :
    Bool := revocableForNonUse start action uses g properReasons

/-- TMD Art. 16(1) to (3): start of the national grace period. -/
def nationalGraceStart (registrationCompleted : Date) (postRegistrationOpposition : Bool)
    (oppositionEndOrFinal : Date) : Date :=
  if postRegistrationOpposition then oppositionEndOrFinal else registrationCompleted

/-- Art. 61 EUTMR, TMD Art. 9: acquiescence for five successive years, aware of the use of the
    later registered mark, bars invalidity unless the later mark was applied for in bad faith.
    The period runs from registration of the later mark and from awareness of its use, whichever
    is later (C-482/09 Budějovický Budvar). -/
def acquiescenceBars (laterRegistration awareSince application : Date) (badFaith : Bool) : Bool :=
  let start := if laterRegistration.toDays ≤ awareSince.toDays then awareSince else laterRegistration
  !badFaith && decide ((start.addMonths 60).toDays ≤ application.toDays)

/-- A later mark applied for in bad faith is never protected by acquiescence. -/
theorem acquiescence_badFaith (r a i : Date) : acquiescenceBars r a i true = false := by
  simp [acquiescenceBars]

/-- Outcome of revocation or invalidity proceedings. -/
inductive Cancellation where
  /-- Revocation on an application filed on the date, with an optional earlier date of
      occurrence of the ground fixed at a party's request (Art. 62(1)). -/
  | revoked (application : Date) (earlierDate : Option Date)
  /-- Declaration of invalidity (Art. 62(2)). -/
  | invalid
  deriving DecidableEq, Repr

/-- Art. 62(1), (2), TMD Art. 47: the date from which the mark is deemed not to have had effects
    (invalidity: from the outset, i.e. the filing date). -/
def effectsCeaseFrom (filing : Date) : Cancellation → Nat
  | .revoked a none => a.toDays
  | .revoked a (some d) => min d.toDays a.toDays
  | .invalid => filing.toDays

/-- Revocation never takes effect after the date of the application. -/
theorem revocation_effect_le (filing a : Date) (d : Option Date) :
    effectsCeaseFrom filing (.revoked a d) ≤ a.toDays := by
  cases d <;> simp [effectsCeaseFrom, Nat.min_le_right]

/-! ## Infringement (Arts. 9, 11, 14 to 16) -/

/-- The facts of an infringement claim. -/
structure Infringement where
  /-- Use in the course of trade, in relation to goods or services (Art. 9(2)). -/
  courseOfTrade : Bool := true
  consent : Bool := false
  conflict : Conflict
  /-- Art. 14(1), (2): own name of a natural person, descriptive indications, or referential
      use, in accordance with honest practices. -/
  honestLimitation : Bool := false
  /-- Art. 15(1): goods put on the market in the EEA by the proprietor or with consent. -/
  exhaustedInEEA : Bool := false
  /-- Art. 15(2): legitimate reasons to oppose further commercialisation. -/
  legitimateReasons : Bool := false
  /-- Art. 16: the defendant's later registered mark could not be declared invalid. -/
  interveningRight : Bool := false
  /-- Art. 127(3): the mark could be revoked for non-use when the action was brought. -/
  revocableForNonUse : Bool := false
  deriving Repr

/-- Art. 9(2): the conflict grounds for infringement mirror Art. 8(1) and (5) (reputation in the
    Union). -/
def Infringement.infringes (f : Infringement) : Bool :=
  f.courseOfTrade && !f.consent && f.conflict.conflicts && !f.honestLimitation &&
    !(f.exhaustedInEEA && !f.legitimateReasons) && !f.interveningRight && !f.revocableForNonUse

/-- Art. 15: exhaustion (without legitimate reasons) excludes infringement. -/
theorem exhaustion_defence (f : Infringement) (h : f.exhaustedInEEA = true)
    (hl : f.legitimateReasons = false) : f.infringes = false := by
  simp [Infringement.infringes, h, hl]

/-- Counterfeits (double identity) infringe with no other conditions, absent defences. -/
theorem counterfeit_infringes :
    ({ conflict := { signs := .identical, goods := .identical } } : Infringement).infringes = true :=
  rfl

/-- Art. 11(1), (2): exclusive rights from publication of the registration; reasonable
    compensation for acts after publication of the application. -/
inductive ProtectionPhase where
  | none
  | reasonableCompensation
  | fullRights
  deriving DecidableEq, Repr

/-- The protection applicable to an act on `act`. -/
def protectionPhase (applicationPublished registrationPublished act : Date) : ProtectionPhase :=
  if registrationPublished.toDays ≤ act.toDays then .fullRights
  else if applicationPublished.toDays < act.toDays then .reasonableCompensation
  else .none

/-! ## Appeals (Arts. 68, 69, 72) -/

/-- Art. 68(1): notice of appeal (with fee) within two months of notification. -/
def appealNoticeEnd (closed : List Date) (notification : Date) : Nat :=
  officeEnd closed notification 2

/-- Art. 68(1): statement of grounds within four months of notification. -/
def appealGroundsEnd (closed : List Date) (notification : Date) : Nat :=
  officeEnd closed notification 4

/-- The grounds may be filed after the notice, never before its deadline ends. -/
theorem notice_le_grounds (closed : List Date) {n : Date} (hn : n.Valid) :
    appealNoticeEnd closed n ≤ appealGroundsEnd closed n :=
  officeEnd_mono closed hn (by omega)

/-- Art. 69(2): ex parte revision within one month of receipt of the grounds. -/
def interlocutoryRevisionEnd (receipt : Date) : Nat := (receipt.addMonths 1).toDays

/-- Art. 72(5): action before the General Court within two months of notification of the Board's
    decision, plus the ten days' extension on account of distance (Art. 60 of the Rules of
    Procedure of the General Court), extended past the Court's non-working days. -/
def generalCourtEnd (courtHolidays : List Date) (notification : Date) : Nat :=
  nextWorkingDay courtHolidays ((notification.addMonths 2).toDays + 10)

/-! ## International jurisdiction of EU trade mark courts (Arts. 125, 126) -/

/-- Domicile and establishment of a party in the Member States. -/
structure Party where
  domicile : Option MemberState := none
  establishment : Option MemberState := none
  deriving Repr

/-- Art. 125(3): seat of the Office (Alicante). -/
def officeSeat : MemberState := .spain

/-- Art. 125(1) to (3): defendant's domicile, else establishment; plaintiff's domicile, else
    establishment; else the Office's seat. -/
def generalForum (defendant plaintiff : Party) : MemberState :=
  (defendant.domicile <|> defendant.establishment <|> plaintiff.domicile <|>
    plaintiff.establishment).getD officeSeat

/-- Territorial reach of a court's jurisdiction (Art. 126). -/
inductive Reach where
  | wholeUnion
  | ownTerritory
  deriving DecidableEq, Repr

/-- Arts. 125 and 126: competent Member States with their reach. A court seised under
    Art. 125(4) (choice of court, appearance) or (1) to (3) rules for the whole Union; the courts
    of the place of infringement (Art. 125(5), C-172/18 AMS Neve: where the targeted consumers
    are) only for their territory and not for a declaration of non-infringement. -/
def competentCourts (defendant plaintiff : Party) (agreed appearance : Option MemberState)
    (infringementStates : List MemberState) (nonInfringementAction : Bool) :
    List (MemberState × Reach) :=
  let general := (appearance <|> agreed).getD (generalForum defendant plaintiff)
  (general, Reach.wholeUnion) ::
    (if nonInfringementAction then [] else infringementStates.map fun s => (s, Reach.ownTerritory))

/-- There is always a court with Union-wide jurisdiction. -/
theorem wholeUnion_court_exists (d p : Party) (a e : Option MemberState) (l : List MemberState)
    (n : Bool) : ∃ s, (s, Reach.wholeUnion) ∈ competentCourts d p a e l n :=
  ⟨_, List.mem_cons_self⟩

/-- A non-EU defendant and plaintiff end up in Spain (Art. 125(3)). -/
theorem thirdCountry_parties_spain : generalForum {} {} = .spain := rfl

/-! ## Conversion (Arts. 139, 140) -/

/-- Official languages of the Member States, for Art. 140(4) (national official languages,
    including those that are not official languages of the Union; regional co-official
    languages are left out). -/
inductive Language where
  | bg | cs | da | de | el | en | es | et | fi | fr | ga | hr | hu | it | lb | lt | lv | mt | nl
  | pl | pt | ro | sk | sl | sv | tr
  deriving DecidableEq, Repr

/-- National official languages of each Member State. -/
def officialLanguages : MemberState → List Language
  | .austria => [.de]
  | .belgium => [.nl, .fr, .de]
  | .bulgaria => [.bg]
  | .croatia => [.hr]
  | .cyprus => [.el, .tr]
  | .czechia => [.cs]
  | .denmark => [.da]
  | .estonia => [.et]
  | .finland => [.fi, .sv]
  | .france => [.fr]
  | .germany => [.de]
  | .greece => [.el]
  | .hungary => [.hu]
  | .ireland => [.ga, .en]
  | .italy => [.it]
  | .latvia => [.lv]
  | .lithuania => [.lt]
  | .luxembourg => [.lb, .fr, .de]
  | .malta => [.mt, .en]
  | .netherlands => [.nl]
  | .poland => [.pl]
  | .portugal => [.pt]
  | .romania => [.ro]
  | .slovakia => [.sk]
  | .slovenia => [.sl]
  | .spain => [.es]
  | .sweden => [.sv]

/-- What the decision ending the EU mark or application says, for Art. 139(2) and 140(4). -/
structure ConversionFacts where
  /-- Revoked for non-use (Art. 139(2)(a)). -/
  revokedForNonUse : Bool := false
  /-- Member States where the mark was put to genuine use under national law. -/
  usedIn : List MemberState := []
  /-- Member States in which a ground of refusal, revocation or invalidity was found. -/
  groundsIn : List MemberState := []
  /-- Absolute ground found by reference to a language (Art. 140(4), first sentence). -/
  languageGround : Option Language := none
  /-- Absolute ground throughout the Union, or an earlier EU mark or other Union right
      (Art. 140(4), second sentence). -/
  unionWide : Bool := false
  deriving Repr

/-- Art. 139(2), 140(4): conversion is excluded for the Member State. -/
def ConversionFacts.excluded (f : ConversionFacts) (s : MemberState) : Bool :=
  (f.revokedForNonUse && !f.usedIn.contains s) || f.groundsIn.contains s || f.unionWide ||
    match f.languageGround with
    | some l => (officialLanguages s).contains l
    | none => false

/-- Member States for which conversion remains possible. -/
def ConversionFacts.states (f : ConversionFacts) : List MemberState :=
  allStates.filter fun s => !f.excluded s

/-- A Union-wide ground excludes conversion everywhere. -/
theorem unionWide_no_conversion (f : ConversionFacts) (h : f.unionWide = true) :
    f.states = [] := by
  simp [ConversionFacts.states, ConversionFacts.excluded, h]

/-- A refusal for a German-language descriptive meaning excludes conversion exactly for Germany,
    Austria, Belgium and Luxembourg. -/
theorem german_ground_excludes :
    ({ languageGround := some .de } : ConversionFacts).states.length = 23 ∧
      ({ languageGround := some .de } : ConversionFacts).excluded .austria = true ∧
      ({ languageGround := some .de } : ConversionFacts).excluded .luxembourg = true ∧
      ({ languageGround := some .de } : ConversionFacts).excluded .france = false := by
  decide

/-- Events that open the Art. 139 conversion period. -/
inductive ConversionEvent where
  /-- Application deemed withdrawn: date of the Office's communication (Art. 139(4)). -/
  | deemedWithdrawn (communication : Date)
  /-- Application withdrawn, or surrender recorded (Art. 139(5)). -/
  | withdrawnOrSurrendered (date : Date)
  /-- Registration not renewed, expiring on the date (Art. 139(5), Art. 140(1)). -/
  | notRenewed (expiry : Date)
  /-- Refusal or cancellation decision that became final on the date (Art. 139(6)). -/
  | finalDecision (date : Date)
  deriving DecidableEq, Repr

/-- Art. 139(4) to (6), Art. 140(1): three months; after non-renewal, from the last day on which
    renewal can be requested (end of the grace period). -/
def conversionEnd (closed : List Date) : ConversionEvent → Nat
  | .deemedWithdrawn c => officeEnd closed c 3
  | .withdrawnOrSurrendered d => officeEnd closed d 3
  | .notRenewed e => officeEnd closed (e.addMonths 6) 3
  | .finalDecision d => officeEnd closed d 3

/-! ## Directive (EU) 2015/2436: dates and procedures -/

/-- Art. 54(1) TMD: transposition deadlines. -/
def transpositionDeadline (article : Nat) : Date :=
  if article = 45 then ⟨2023, 1, 14⟩ else ⟨2019, 1, 14⟩

/-- Art. 45 (administrative revocation and invalidity) came four years after the rest. -/
theorem art45_four_years_later :
    (transpositionDeadline 45).toDays = ((transpositionDeadline 43).addMonths 48).toDays := by
  decide

/-- Art. 56: entry into force on the twentieth day after publication (23 December 2015). -/
def tmdInForce : Date :=
  OfficialJournal.entryIntoForce ⟨2015, 12, 23⟩ none

/-- Art. 43(3) TMD: the parties obtain at their joint request at least two months for a friendly
    settlement; `granted` is the national period. -/
def coolingOffCompliant (granted : Nat) : Bool := granted ≥ 2

/-- TMD Art. 45(4): standing for national revocation and invalidity: anyone for revocation and
    absolute grounds; the earlier-right holder for relative grounds. -/
def nationalCancellationStanding (relative isEarlierRightHolder : Bool) : Bool :=
  !relative || isEarlierRightHolder

/-! ## EUTMR dates -/

/-- Art. 212: applicable from 1 October 2017. -/
def eutmrApplication : Date := ⟨2017, 10, 1⟩

/-- Art. 210(1): evaluations by 24 March 2021 and every five years thereafter. -/
def evaluationDue (k : Nat) : Date := ⟨2021 + 5 * k, 3, 24⟩

/-- The next evaluation after 10 December 2026 is due by 24 March 2031. -/
theorem next_evaluation :
    (evaluationDue 1).toDays < (⟨2026, 12, 10⟩ : Date).toDays ∧ evaluationDue 2 = ⟨2031, 3, 24⟩ := by
  decide

/-- Regulation (EU) 2023/2411 amendments (Arts. 151(1)(ba), 153(1)(n), 170(2)) apply from
    1 December 2025. -/
def gi2023Application : Date := ⟨2025, 12, 1⟩

/-! ## Regulation (EU) No 386/2012: the Observatory -/

/-- Art. 2(1): the eight tasks of the Office. -/
inductive ObservatoryTask where
  | valueOfIP
  | scopeOfInfringements
  | bestPractices
  | awareness
  | expertise
  | technicalTools
  | onlineExchange
  | internationalCooperation
  deriving DecidableEq, Repr

/-- Art. 2(2): the fifteen activities, points (a) to (o). -/
def observatoryActivities : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o']

/-- Art. 1, second subparagraph: the Office does not take part in individual operations or
    investigations of the competent authorities. -/
def officeMayTakePartInOperations : Bool := false

/-- Art. 4(1), (3): at least one Observatory meeting a year, each Member State invited to send at
    least one public-sector representative; Art. 4(7) publication of attendance, agenda and
    minutes. -/
def meetingsCompliant (meetingsInYear : Nat) (statesInvited : List MemberState)
    (published : Bool) : Bool :=
  meetingsInYear ≥ 1 && allStates.all (fun s => statesInvited.contains s) && published

/-- Art. 9: entry into force on the twentieth day after publication on 16 May 2012. -/
def reg386InForce : Date := OfficialJournal.entryIntoForce ⟨2012, 5, 16⟩ none

/-- Art. 8(1): Commission evaluation report by 6 June 2017. -/
def reg386Evaluation : Date := ⟨2017, 6, 6⟩

/-- Regulation 386/2012 entered into force on 5 June 2012. -/
theorem reg386_in_force : reg386InForce = ⟨2012, 6, 5⟩ := by decide

/-- The TMD entered into force on 12 January 2016. -/
theorem tmd_in_force : tmdInForce = ⟨2016, 1, 12⟩ := by decide

end EuLaw.IP.TradeMark
