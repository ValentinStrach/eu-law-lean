import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/41/EC: contained use of genetically modified micro-organisms (recast)

Source: Directive 2009/41/EC of the European Parliament and of the Council of 6 May 2009 on the
contained use of genetically modified micro-organisms (Recast), OJ L 125, 21.5.2009, p. 75, ELI
<http://data.europa.eu/eli/dir/2009/41/oj>. Version used: the original text 32009L0041; CELLAR
records no amending act and no consolidated version (SPARQL query checked 11 December 2026).
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules
* Art. 2: definitions of micro-organism, GMM (Annex I Part A techniques give genetic
  modification "at least", Annex I Part B techniques do not), contained use (specific containment
  measures), accident, user and notification.
* Art. 3(1): without prejudice to Art. 4(1), the Directive does not apply to modifications
  obtained only by the Annex II Part A techniques (mutagenesis, cell fusion of prokaryotes that
  exchange genetic material by known physiological processes, cell fusion of eukaryotic cells,
  self-cloning where the result is unlikely to cause disease), without recombinant nucleic acid
  molecules or other GMMs, nor to contained uses involving only types of GMMs listed in Annex II
  Part C. Part C reads "to be completed": the list is empty.
* Art. 3(2): Art. 4(3) and (6) and Arts. 5 to 11 do not apply to transport by road, rail, inland
  waterway, sea or air. Art. 3(3): GMMs placed on the market under Directive 2001/18/EC or
  similar Union legislation are outside the Directive when used within the conditions of the
  marketing consent. C-281/11 (Commission v Poland, 19 December 2013), point 1 of the operative
  part: Poland failed to transpose, inter alia, Arts. 3(3), 7, 8(2) and (3) and 9(2)(a).
* Art. 4(3): four classes, class 1 no or negligible risk, class 2 low, class 3 moderate, class 4
  high, with containment levels 1 to 4. Art. 4(4): in doubt the more stringent measures apply
  unless, by agreement with the competent authority, there is sufficient evidence for less
  stringent ones. Art. 4(5) and (6): waste and effluents, record of the assessment.
* Annex III point 4: in general only GMMs meeting the three criteria (recipient, vector and
  insert, resulting GMM unlikely to cause disease) are appropriate for class 1.
* Art. 5(1) and Annex IV Table I A: the laboratory specifications by containment level, with the
  airborne exception of footnote 3; Annex IV point 2: "optional" measures apply case by case
  under the assessment, and a specification may be waived with the authority's agreement.
  Art. 5(2): review forthwith if containment is inadequate, the class incorrect or new knowledge
  makes the assessment doubtful.
* Art. 6 and Annex V Part A: notification of premises before their first use.
* Art. 7: after the Art. 6 notification, class 1 uses proceed without further notification.
  C-281/11, paragraph 110: Arts. 7 and 8(2) confer on users the possibility of proceeding
  without otherwise notifying the competent authority.
* Art. 8(2): class 2 in premises previously notified for class 2 or higher (consent requirements
  satisfied) may proceed immediately after the new notification; on request, a decision on a
  formal authorisation within at most 45 days. Art. 8(3): otherwise, absent any indication to the
  contrary, 45 days after submission, or earlier with the authority's agreement.
* Art. 9(2): class 3 or 4 never without prior written consent; decision at the latest 45 days
  after the notification where the premises were previously notified for class 3 or higher with
  consent requirements satisfied for the same or a higher class (point (a)), 90 days otherwise
  (point (b)).
* Art. 10(3): the authority may stop, suspend or terminate the use pending further information,
  or limit it in time. Art. 10(4): periods awaiting further information and of a public inquiry
  or consultation under Art. 12 are not counted in the periods of Arts. 8 and 9 (no cap).
* Art. 11: new information or significant modification: inform the authority as soon as
  possible and modify the notification; the authority may suspend or terminate.
* Art. 13(1)(a): emergency plan where failure of containment could lead to serious danger outside
  the premises or to the environment, unless drawn up under other Union legislation;
  Art. 13(1)(b) and (2): information without request, public, and to other Member States.
* Art. 2(d) and Art. 14(1): accident, and the four items the user reports immediately;
  Art. 14(2) and Art. 15(1): alert of affected Member States and information of the Commission.
* Art. 17: annual report on class 3 and 4 uses notified that year; Member States' report every
  three years from 5 June 2003; Commission summary every three years from 5 June 2004.
* Art. 18: confidentiality only for information within Art. 4(2) of Directive 2003/4/EC,
  indicated with verifiable justification and decided by the authority after consultation; never
  for the general characteristics of the GMMs, name and address of the notifier, location, class,
  containment measures and evaluation of foreseeable effects (Art. 18(2)); confidentiality kept
  after withdrawal (Art. 18(4)). C-281/11, paragraphs 136 and 137: non-disclosure cannot be
  automatic and the consultation of the notifier is vital.
* Art. 21 and Annex VI Part B: repeal of Directive 90/219/EEC; transposition dates 23 October
  1991, 30 April 1995 and 5 June 2000. Art. 22: entry into force on the twentieth day following
  publication, 10 June 2009.

Not modelled: Tables I B, I C and II of Annex IV and rows of Table I A without a plain
required/optional value (surfaces, autoclave footnote, aerosols, clothing); Annex V Parts B and C;
Art. 16 (inspections), Arts. 19 and 20 (committee), Art. 23.

## Assumptions
* Art. 2(b): the Annex II Part A techniques also alter genetic material in a way that does not
  occur naturally, so their products are GMMs (excluded by Art. 3(1)(a), not by Art. 2(b));
  further non-natural alterations beyond Annex I Part A ("inter alia") are a Boolean input.
* Art. 3(1)(a): a modification combining Annex II Part A and Annex I Part B techniques only,
  without recombinant nucleic acid molecules or other GMMs, is excluded.
* Art. 3(3) lists storage, culture, transport, destruction, disposal and use, not the genetic
  modification itself: the exclusion does not cover a new modification.
* Arts. 8(2) and 9(2)(a): "previous notification" with "associated consent requirements
  satisfied" is one input, the highest class for which both hold (`Premises.priorClass`).
* Art. 8(3): "proceed 45 days after submission" read as from the day after the 45-day period
  (with the Art. 10(4) days added) expires under Regulation 1182/71; Art. 3(4) of that Regulation
  moves its end to a working day.
* Art. 7: for class 1 the relevant date is that of the Art. 6 notification; the Directive sets no
  waiting period after it.
* Art. 10(3)(a): a request to stop or suspend is one Boolean (`Stance.suspended`), also used for
  Art. 11(2).
* Annex IV Table I A row 5: at level 3 negative pressure is not required where transmission does
  not occur via the airborne route (footnote 3); row 6 (HEPA extract air) likewise.
* Annex III point 4 ("in general"): a class 1 classification of a GMM failing a criterion is
  treated as a doubt under Art. 4(4).
-/

namespace EuLaw.Environment.ContainedUse

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Art. 2 and Annexes I and II: GMMs and scope -/

/-- Annex I Part A, Annex I Part B and Annex II Part A: the listed techniques. -/
inductive Technique where
  /-- Annex I Part A point 1: recombinant nucleic acid techniques. -/
  | recombinantNucleicAcid
  /-- Annex I Part A point 2: direct introduction of heritable material prepared outside. -/
  | directIntroduction
  /-- Annex I Part A point 3: cell fusion or hybridisation by methods not occurring naturally. -/
  | novelCellFusion
  /-- Annex I Part B point 1: in vitro fertilisation. -/
  | inVitroFertilisation
  /-- Annex I Part B point 2: natural processes (conjugation, transduction, transformation). -/
  | naturalProcess
  /-- Annex I Part B point 3: polyploidy induction. -/
  | polyploidyInduction
  /-- Annex II Part A point 1: mutagenesis. -/
  | mutagenesis
  /-- Annex II Part A point 2: cell fusion of prokaryotes exchanging genetic material by known
      physiological processes. -/
  | prokaryoteFusion
  /-- Annex II Part A point 3: cell fusion of cells of any eukaryotic species. -/
  | eukaryoteFusion
  /-- Annex II Part A point 4: self-cloning. -/
  | selfCloning
  deriving DecidableEq, Repr

/-- Art. 2(b)(i) and Annex I Part A: techniques that give genetic modification. -/
def Technique.annexIA : Technique → Bool
  | .recombinantNucleicAcid | .directIntroduction | .novelCellFusion => true
  | _ => false

/-- Art. 2(b)(ii) and Annex I Part B: techniques not considered to give genetic modification. -/
def Technique.annexIB : Technique → Bool
  | .inVitroFertilisation | .naturalProcess | .polyploidyInduction => true
  | _ => false

/-- Art. 3(1)(a) and Annex II Part A: techniques whose products are excluded. -/
def Technique.annexIIA : Technique → Bool
  | .mutagenesis | .prokaryoteFusion | .eukaryoteFusion | .selfCloning => true
  | _ => false

/-- Art. 2(b), Annex I Part B and Annex II Part A: how a micro-organism was obtained. -/
structure Modification where
  /-- The techniques used. -/
  techniques : List Technique
  /-- Annex I Part B and Annex II Part A provisos: recombinant nucleic acid molecules or GMMs
      other than those produced by the Annex II Part A techniques are involved. -/
  recombinantOrOtherGMMs : Bool := false
  /-- Art. 2(b) ("inter alia" in Annex I Part A): another alteration that does not occur
      naturally by mating or natural recombination. -/
  otherNonNaturalAlteration : Bool := false
  /-- Annex II Part A point 4: the self-cloned micro-organism is unlikely to cause disease to
      humans, animals or plants. -/
  selfCloneUnlikelyToCauseDisease : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(b): the micro-organism is a GMM (see the Assumptions on Annex II Part A). -/
def Modification.isGMM (m : Modification) : Bool :=
  m.recombinantOrOtherGMMs || m.otherNonNaturalAlteration || m.techniques.any (fun t => !t.annexIB)

/-- Art. 3(1)(a) and Annex II Part A: a technique compatible with the exclusion. -/
def Modification.techniqueExcluded (m : Modification) (t : Technique) : Bool :=
  t.annexIB || (t.annexIIA && (t != .selfCloning || m.selfCloneUnlikelyToCauseDisease))

/-- Art. 3(1)(a): the modification is obtained only through the Annex II Part A techniques. -/
def Modification.annexIIAExcluded (m : Modification) : Bool :=
  !m.recombinantOrOtherGMMs && !m.otherNonNaturalAlteration && m.techniques.all m.techniqueExcluded

/-- Annex II Part C: types of GMMs meeting the Part B criteria. The text reads "to be completed":
    no type is listed. -/
def annexIIPartC : List String := []

/-- Art. 3(1)(b): the contained use involves only types of GMMs listed in Annex II Part C. -/
def partCExcluded (types : List String) (partC : List String := annexIIPartC) : Bool :=
  !types.isEmpty && types.all (fun t => partC.contains t)

/-- Art. 2(c) and Art. 3(2) and (3): the operations of a contained use. -/
inductive Operation where
  | modification | culture | storage | transport | destruction | disposal | otherUse
  deriving DecidableEq, Repr

/-- Arts. 2(c) and 3: an activity with micro-organisms. -/
structure Activity where
  /-- Art. 2(b): how the micro-organisms were obtained. -/
  modification : Modification
  /-- Art. 2(c): the operation. -/
  operation : Operation
  /-- Art. 2(c): specific containment measures limit contact with population and environment. -/
  specificContainment : Bool := true
  /-- Art. 3(1)(b): the types of GMMs involved. -/
  gmmTypes : List String := []
  /-- Art. 3(3): the GMMs were placed on the market under Directive 2001/18/EC or Union
      legislation with a similar specific environmental risk assessment. -/
  placedOnMarket : Bool := false
  /-- Art. 3(3): the use complies with the conditions, if any, of that consent. -/
  withinConsentConditions : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(c): a contained use of GMMs. -/
def Activity.isContainedUse (a : Activity) : Bool := a.modification.isGMM && a.specificContainment

/-- Art. 3(3): exclusion of GMMs placed on the market (not covering a new modification). -/
def Activity.marketedExcluded (a : Activity) : Bool :=
  a.placedOnMarket && a.withinConsentConditions && a.operation != .modification

/-- Art. 3(1) and (3): the Directive applies. -/
def Activity.directiveApplies (a : Activity) : Bool :=
  a.isContainedUse && !a.modification.annexIIAExcluded && !partCExcluded a.gmmTypes &&
    !a.marketedExcluded

/-- Art. 3(1) ("without prejudice to Article 4(1)") and Art. 4(1): the general duty to avoid
    adverse effects applies even to the Art. 3(1) exclusions, but not under Art. 3(3). -/
def Activity.art4_1Applies (a : Activity) : Bool := a.isContainedUse && !a.marketedExcluded

/-- Art. 3(2): Art. 4(3) and (6) and Arts. 5 to 11 (classification, notification, consent)
    apply, which is not the case for transport. -/
def Activity.notificationRegimeApplies (a : Activity) : Bool :=
  a.directiveApplies && a.operation != .transport

/-- Art. 3(1): wherever the Directive applies, Art. 4(1) applies. -/
theorem art4_1_of_directive (a : Activity) (h : a.directiveApplies = true) :
    a.art4_1Applies = true := by
  simp only [Activity.directiveApplies, Activity.art4_1Applies, Bool.and_eq_true,
    Bool.not_eq_true'] at h ⊢
  exact ⟨h.1.1.1, h.2⟩

/-- Art. 3(2): transport is never subject to Arts. 5 to 11. -/
theorem transport_no_notification (a : Activity) (h : a.operation = .transport) :
    a.notificationRegimeApplies = false := by
  simp [Activity.notificationRegimeApplies, h]

/-- Annex II Part C is empty: Art. 3(1)(b) excludes nothing at present. -/
theorem partC_excludes_nothing (types : List String) : partCExcluded types = false := by
  cases types with
  | nil => rfl
  | cons t ts => simp [partCExcluded, annexIIPartC]

/-- Art. 2(b)(ii): Annex I Part B techniques alone never give a GMM. -/
theorem annexIB_only_not_gmm (m : Modification) (h1 : m.recombinantOrOtherGMMs = false)
    (h2 : m.otherNonNaturalAlteration = false) (h3 : m.techniques.all Technique.annexIB = true) :
    m.isGMM = false := by
  simp only [Modification.isGMM, h1, h2, Bool.false_or]
  rw [List.all_eq_true] at h3
  rw [List.any_eq_false]
  intro t ht
  simp [h3 t ht]

/-- Art. 3(1)(a): recombinant nucleic acid techniques are never excluded. -/
theorem recombinant_not_excluded (m : Modification) (h : .recombinantNucleicAcid ∈ m.techniques) :
    m.annexIIAExcluded = false := by
  simp only [Modification.annexIIAExcluded, Bool.and_eq_false_iff, List.all_eq_false]
  right
  exact ⟨.recombinantNucleicAcid, h, by
    simp [Modification.techniqueExcluded, Technique.annexIB, Technique.annexIIA]⟩

/-! ## Art. 4 and Annex III: classes of risk -/

/-- Art. 4(3): the four classes of contained use. -/
inductive RiskClass where
  /-- Class 1: no or negligible risk. -/
  | c1
  /-- Class 2: low risk. -/
  | c2
  /-- Class 3: moderate risk. -/
  | c3
  /-- Class 4: high risk. -/
  | c4
  deriving DecidableEq, Repr

/-- Art. 4(3): the number of the class, which is also its containment level. -/
def RiskClass.level : RiskClass → Nat
  | .c1 => 1 | .c2 => 2 | .c3 => 3 | .c4 => 4

/-- Art. 4(3) and Art. 5(1): the containment level assigned to a class. -/
def RiskClass.containmentLevel (c : RiskClass) : Nat := c.level

/-- Art. 4(4): the more stringent of two classes. -/
def RiskClass.max (a b : RiskClass) : RiskClass := if a.level ≤ b.level then b else a

/-- Art. 4(4): the less stringent of two classes. -/
def RiskClass.min (a b : RiskClass) : RiskClass := if a.level ≤ b.level then a else b

/-- Art. 4(4): where it is doubtful whether class `a` or `b` is appropriate, the more stringent
    measures apply unless the competent authority agrees, on sufficient evidence, to less
    stringent ones. -/
def resolveDoubt (a b : RiskClass) (agreedLessStringent : Bool) : RiskClass :=
  if agreedLessStringent then RiskClass.min a b else RiskClass.max a b

/-- Art. 4(3): the containment level runs from 1 to 4. -/
theorem containmentLevel_bounds (c : RiskClass) :
    1 ≤ c.containmentLevel ∧ c.containmentLevel ≤ 4 := by
  cases c <;> decide

/-- Art. 4(3): distinct classes have distinct levels. -/
theorem level_injective {a b : RiskClass} (h : a.level = b.level) : a = b := by
  revert h; cases a <;> cases b <;> decide

/-- Art. 4(4): without agreement, the class applied is at least as stringent as both. -/
theorem resolveDoubt_stringent (a b : RiskClass) :
    a.level ≤ (resolveDoubt a b false).level ∧ b.level ≤ (resolveDoubt a b false).level := by
  cases a <;> cases b <;> decide

/-- Art. 4(4): with the authority's agreement, the less stringent class may be applied. -/
theorem resolveDoubt_agreed (a b : RiskClass) :
    (resolveDoubt a b true).level ≤ a.level ∧ (resolveDoubt a b true).level ≤ b.level := by
  cases a <;> cases b <;> decide

/-- Annex III point 4: the three criteria for class 1. -/
structure Class1Criteria where
  /-- Point 4(i): recipient or parental micro-organism unlikely to cause disease. -/
  recipientUnlikelyDisease : Bool
  /-- Point 4(ii): vector and insert do not endow a disease-causing or harmful phenotype. -/
  vectorInsertHarmless : Bool
  /-- Point 4(iii): the GMM is unlikely to cause disease or deleterious environmental effects. -/
  gmmUnlikelyHarm : Bool
  deriving DecidableEq, Repr

/-- Annex III point 4: all three criteria are met. -/
def Class1Criteria.met (c : Class1Criteria) : Bool :=
  c.recipientUnlikelyDisease && c.vectorInsertHarmless && c.gmmUnlikelyHarm

/-- Annex III points 4 and 8 with Art. 4(4): the class applied when the assessment proposes
    `proposed`; a class 1 proposal for a GMM failing a criterion is a doubt with class 2. -/
def classApplied (proposed : RiskClass) (crit : Class1Criteria) (agreed : Bool) : RiskClass :=
  if proposed = .c1 && !crit.met then resolveDoubt .c1 .c2 agreed else proposed

/-- Annex III point 4 and Art. 4(4): without agreement, a GMM failing a class 1 criterion is
    never handled in class 1. -/
theorem failing_criterion_not_class1 (p : RiskClass) (c : Class1Criteria) (h : c.met = false) :
    classApplied p c false ≠ .c1 := by
  cases p <;> simp [classApplied, h, resolveDoubt, RiskClass.max, RiskClass.level]

/-- Art. 4(3): what the final classification determines. -/
structure Assessment where
  /-- Art. 4(3): the final class. -/
  finalClass : RiskClass
  /-- Art. 4(5): disposal of waste and effluents taken into account. -/
  wasteConsidered : Bool
  /-- Art. 4(6): a record kept and available to the authority. -/
  recordKept : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), (5) and (6): the assessment duties are met. -/
def Assessment.compliant (a : Assessment) : Bool := a.wasteConsidered && a.recordKept

/-! ## Art. 5 and Annex IV: containment -/

/-- Annex IV Table I A: values of a specification. -/
inductive Requirement where
  | notRequired | optional | required
  deriving DecidableEq, Repr

/-- Annex IV: ordering of the values (not required, optional, required). -/
def Requirement.rank : Requirement → Nat
  | .notRequired => 0 | .optional => 1 | .required => 2

/-- Annex IV Table I A: specifications with a plain value per level (row numbers in brackets). -/
inductive LabSpec where
  /-- Row 1: laboratory suite isolation. -/
  | isolation
  /-- Row 2: laboratory sealable for fumigation. -/
  | sealableForFumigation
  /-- Row 4: entry via airlock. -/
  | airlock
  /-- Row 5: negative pressure. -/
  | negativePressure
  /-- Row 6: HEPA-filtered extract air. -/
  | hepaExtract
  /-- Row 7: microbiological safety post. -/
  | safetyCabinet
  /-- Row 9: restricted access. -/
  | restrictedAccess
  /-- Row 10: biohazard sign on the door. -/
  | biohazardSign
  /-- Row 13: shower. -/
  | shower
  /-- Row 15: gloves. -/
  | gloves
  /-- Row 18: efficient vector control. -/
  | vectorControl
  /-- Row 19: inactivation of GMMs in effluent from sinks, drains and showers. -/
  | effluentInactivation
  /-- Row 20: inactivation of GMMs in contaminated material and waste. -/
  | wasteInactivation
  /-- Row 21: laboratory to contain its own equipment. -/
  | ownEquipment
  /-- Row 23: observation window. -/
  | observationWindow
  deriving DecidableEq, Repr

/-- Helper for Annex IV Table I A: a row by containment level. -/
def row (l1 l2 l3 l4 : Requirement) : RiskClass → Requirement
  | .c1 => l1 | .c2 => l2 | .c3 => l3 | .c4 => l4

/-- Annex IV Table I A: the requirement for a specification at a containment level; `airborne`
    is false for activities where transmission does not occur via the airborne route
    (footnote 3). -/
def labRequirement (airborne : Bool) : LabSpec → RiskClass → Requirement
  | .isolation => row .notRequired .notRequired .required .required
  | .sealableForFumigation => row .notRequired .notRequired .required .required
  | .airlock => row .notRequired .notRequired .optional .required
  | .negativePressure =>
      row .notRequired .notRequired (if airborne then .required else .notRequired) .required
  | .hepaExtract =>
      row .notRequired .notRequired (if airborne then .required else .notRequired) .required
  | .safetyCabinet => row .notRequired .optional .required .required
  | .restrictedAccess => row .notRequired .required .required .required
  | .biohazardSign => row .notRequired .required .required .required
  | .shower => row .notRequired .notRequired .optional .required
  | .gloves => row .notRequired .optional .required .required
  | .vectorControl => row .optional .required .required .required
  | .effluentInactivation => row .notRequired .notRequired .optional .required
  | .wasteInactivation => row .optional .required .required .required
  | .ownEquipment => row .notRequired .notRequired .optional .required
  | .observationWindow => row .optional .optional .optional .required

/-- Annex IV Table I A row 8: location of the autoclave. -/
inductive AutoclaveLocation where
  | onSite | inBuilding | enSuite | inLabDoubleEnded
  deriving DecidableEq, Repr

/-- Annex IV Table I A row 8: closeness of the autoclave (higher is stricter). -/
def AutoclaveLocation.rank : AutoclaveLocation → Nat
  | .onSite => 0 | .inBuilding => 1 | .enSuite => 2 | .inLabDoubleEnded => 3

/-- Annex IV Table I A row 8: on site, in the building, en suite, in lab double-ended. -/
def autoclave : RiskClass → AutoclaveLocation
  | .c1 => .onSite | .c2 => .inBuilding | .c3 => .enSuite | .c4 => .inLabDoubleEnded

/-- Art. 5(1) and Annex IV point 2: whether the user must apply a specification: "optional"
    measures apply case by case under the assessment, and with the competent authority's
    agreement a specification of a level may be left out. -/
def mustApply (r : Requirement) (assessmentRequires waiverAgreed : Bool) : Bool :=
  !waiverAgreed && (r == .required || (r == .optional && assessmentRequires))

/-- Annex IV Table I A: every specification is at least as demanding at a higher level. -/
theorem labRequirement_mono (air : Bool) (s : LabSpec) {a b : RiskClass}
    (h : a.level ≤ b.level) : (labRequirement air s a).rank ≤ (labRequirement air s b).rank := by
  revert h
  cases air <;> cases s <;> cases a <;> cases b <;> decide

/-- Annex IV Table I A row 8: the autoclave moves closer at each level. -/
theorem autoclave_mono {a b : RiskClass} (h : a.level < b.level) :
    (autoclave a).rank < (autoclave b).rank := by
  revert h
  cases a <;> cases b <;> decide

/-- Annex IV Table I A: at level 4 every listed specification is required. -/
theorem level4_all_required (air : Bool) (s : LabSpec) : labRequirement air s .c4 = .required := by
  cases air <;> cases s <;> rfl

/-- Annex IV Table I A: at level 1 no listed specification is required. -/
theorem level1_none_required (air : Bool) (s : LabSpec) :
    labRequirement air s .c1 ≠ .required := by
  cases air <;> cases s <;> decide

/-- Annex IV footnote 3: the airborne exception is a counterexample to "level 3 always requires
    negative pressure". -/
theorem negativePressure_level3_nonairborne :
    labRequirement false .negativePressure .c3 = .notRequired := rfl

/-- Art. 5(2): the triggers of an immediate review. -/
structure ReviewTriggers where
  /-- Art. 5(2)(a): containment no longer adequate. -/
  containmentInadequate : Bool := false
  /-- Art. 5(2)(a): the class assigned is no longer correct. -/
  classIncorrect : Bool := false
  /-- Art. 5(2)(b): reason to suspect the assessment is outdated by new knowledge. -/
  newKnowledge : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2): the assessment and measures must be reviewed forthwith. -/
def ReviewTriggers.forthwith (t : ReviewTriggers) : Bool :=
  t.containmentInadequate || t.classIncorrect || t.newKnowledge

/-! ## Arts. 6 to 10: notification and consent -/

/-- Annex V Part A: items of the Art. 6 notification. -/
inductive PremisesItem where
  | usersAndResponsibles | trainingAndQualifications | biologicalCommittees
  | addressAndDescription | natureOfWork | classOfUses | class1SummaryAndWaste
  deriving DecidableEq, Repr

/-- Art. 6 and Annex V Part A: the required items; the summary of the assessment and waste
    management only for class 1 uses. -/
def premisesItemsRequired (class1 : Bool) : List PremisesItem :=
  [.usersAndResponsibles, .trainingAndQualifications, .biologicalCommittees,
    .addressAndDescription, .natureOfWork, .classOfUses] ++
    (if class1 then [.class1SummaryAndWaste] else [])

/-- Art. 6: the notification contains at least the Annex V Part A information. -/
def premisesNotificationComplete (class1 : Bool) (items : List PremisesItem) : Bool :=
  (premisesItemsRequired class1).all (fun i => items.contains i)

/-- Arts. 6, 8(2) and 9(2)(a): the history of the premises. -/
structure Premises where
  /-- Art. 6: the premises have been notified before their first use. -/
  art6Notified : Bool
  /-- Arts. 8(2) and 9(2)(a): highest class for which the premises were previously notified with
      the associated consent requirements satisfied. -/
  priorClass : Option RiskClass := none
  deriving DecidableEq, Repr

/-- Arts. 8(2) and 9(2)(a): the premises were previously notified for class `c` or higher. -/
def Premises.priorAtLeast (p : Premises) (c : RiskClass) : Bool :=
  match p.priorClass with
  | none => false
  | some k => decide (c.level ≤ k.level)

/-- Arts. 7 to 9: the procedure that applies. -/
inductive Procedure where
  /-- Art. 7: no further notification. -/
  | noFurtherNotification
  /-- Art. 8(2): may proceed immediately following the notification. -/
  | immediate
  /-- Art. 8(3): may proceed after the period, absent an indication to the contrary. -/
  | tacit (days : Nat)
  /-- Art. 9(2): only with prior written consent, decision within the period. -/
  | consent (days : Nat)
  deriving DecidableEq, Repr

/-- Arts. 8(3) and 9(2): length of the period in days (none for Arts. 7 and 8(2)). -/
def Procedure.days : Procedure → Nat
  | .tacit d => d
  | .consent d => d
  | _ => 0

/-- Art. 9(2)(a) and (b): 45 days in premises previously notified for the same or a higher class
    of at least class 3, 90 days otherwise. -/
def consentDays (p : Premises) (c : RiskClass) : Nat := if p.priorAtLeast c then 45 else 90

/-- Arts. 7, 8 and 9: the procedure for a class in given premises. -/
def procedure (p : Premises) : RiskClass → Procedure
  | .c1 => .noFurtherNotification
  | .c2 => if p.priorAtLeast .c2 then .immediate else .tacit 45
  | .c3 => .consent (consentDays p .c3)
  | .c4 => .consent (consentDays p .c4)

/-- Arts. 6, 8(1), 9(1) and 10(4): a notification. -/
structure Notification where
  /-- Art. 4(3): class of the contained use. -/
  cls : RiskClass
  /-- Arts. 6, 8(2), 9(2)(a): the premises. -/
  premises : Premises
  /-- Arts. 8 and 9: submission of the notification (for class 1, of the Art. 6 notification). -/
  submitted : Date
  /-- Art. 10(4)(a): days awaiting further information requested under Art. 10(3)(a). -/
  awaitingInfoDays : Nat := 0
  /-- Art. 10(4)(b): days of a public inquiry or consultation under Art. 12. -/
  consultationDays : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 10(4): days not taken into account. -/
def Notification.stoppedDays (n : Notification) : Nat := n.awaitingInfoDays + n.consultationDays

/-- Arts. 8(3), 9(2) and 10(4): the last day of the period (Regulation 1182/71). -/
def Notification.deadline (hol : List Date) (n : Notification) : Nat :=
  periodEnd hol n.submitted (.days ((procedure n.premises n.cls).days + n.stoppedDays))

/-- Art. 8(2) second subparagraph and Art. 10(4): last day for the decision on a formal
    authorisation requested by the applicant. -/
def Notification.formalAuthorisationDeadline (hol : List Date) (n : Notification) : Nat :=
  periodEnd hol n.submitted (.days (45 + n.stoppedDays))

/-- Arts. 8(3), 9(2), 10(3) and 11(2): what the competent authority has done. -/
structure Stance where
  /-- Art. 8(3): an indication to the contrary. -/
  objection : Bool := false
  /-- Art. 8(3): agreement to an earlier start. -/
  earlyAgreement : Bool := false
  /-- Art. 9(2): prior written consent. -/
  consent : Bool := false
  /-- Arts. 10(3)(a) and 11(2): the use must not begin, or is suspended or terminated. -/
  suspended : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 7, 8(2), 8(3) and 9(2): whether the procedure allows the use on `today`. -/
def procedureAllows (hol : List Date) (n : Notification) (s : Stance) (today : Date) : Bool :=
  match procedure n.premises n.cls with
  | .noFurtherNotification => true
  | .immediate => true
  | .tacit _ => !s.objection && (s.earlyAgreement || decide (n.deadline hol < today.toDays))
  | .consent _ => s.consent

/-- Arts. 6 to 10: the contained use may proceed on `today`. -/
def mayProceed (hol : List Date) (n : Notification) (s : Stance) (today : Date) : Bool :=
  n.premises.art6Notified && !s.suspended && decide (n.submitted.toDays ≤ today.toDays) &&
    procedureAllows hol n s today

/-- Helper for Arts. 8, 9 and 10(4): a longer period in days never ends earlier. -/
theorem periodEnd_days_mono_len (hol : List Date) (e : Date) {a b : Nat} (hab : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) := by
  have hm := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  unfold periodEnd
  by_cases ha : 2 ≤ a <;> by_cases hb : 2 ≤ b <;>
    simp [Period.twoDaysOrMore, Period.lastDay, ha, hb] <;> omega

/-- Art. 7: a class 1 use never waits for the authority. -/
theorem class1_no_wait (hol : List Date) (n : Notification) (s : Stance) (d : Date)
    (hc : n.cls = .c1) :
    mayProceed hol n s d =
      (n.premises.art6Notified && !s.suspended && decide (n.submitted.toDays ≤ d.toDays)) := by
  have hk : procedure n.premises n.cls = .noFurtherNotification := by rw [hc]; rfl
  simp only [mayProceed, procedureAllows, hk, Bool.and_true]

/-- Art. 9(2): a class 3 or 4 use never proceeds without prior written consent (no tacit
    approval, unlike Art. 8(3)). -/
theorem class34_needs_consent (hol : List Date) (n : Notification) (s : Stance) (d : Date)
    (hc : n.cls = .c3 ∨ n.cls = .c4) (h : mayProceed hol n s d = true) : s.consent = true := by
  have hk : ∃ k, procedure n.premises n.cls = .consent k := by
    rcases hc with hc | hc
    · exact ⟨_, by rw [hc]; rfl⟩
    · exact ⟨_, by rw [hc]; rfl⟩
  obtain ⟨k, hk⟩ := hk
  simp only [mayProceed, procedureAllows, hk, Bool.and_eq_true] at h
  exact h.2

/-- Art. 8(2): class 2 in premises already notified for class 2 or higher may proceed on the
    day of the new notification. -/
theorem class2_immediate (hol : List Date) (n : Notification) (hc : n.cls = .c2)
    (h6 : n.premises.art6Notified = true) (hp : n.premises.priorAtLeast .c2 = true) :
    mayProceed hol n {} n.submitted = true := by
  have hk : procedure n.premises n.cls = .immediate := by rw [hc]; simp [procedure, hp]
  simp [mayProceed, procedureAllows, hk, h6]

/-- Art. 8(3): in premises not yet notified for class 2 or higher, a class 2 use proceeds
    within the 45 days only with the authority's agreement. -/
theorem class2_waits (hol : List Date) (n : Notification) (s : Stance) (d : Date)
    (hc : n.cls = .c2) (hp : n.premises.priorAtLeast .c2 = false)
    (h : mayProceed hol n s d = true) :
    s.earlyAgreement = true ∨ n.submitted.toDays + 45 < d.toDays := by
  have hk : procedure n.premises n.cls = .tacit 45 := by rw [hc]; simp [procedure, hp]
  have h45 : n.submitted.toDays + 45 ≤ n.deadline hol := by
    have := days_le_periodEnd hol n.submitted (45 + n.stoppedDays)
    unfold Notification.deadline
    rw [hk]
    simp only [Procedure.days]
    omega
  simp only [mayProceed, procedureAllows, hk, Bool.and_eq_true, Bool.or_eq_true,
    decide_eq_true_eq] at h
  rcases h.2.2 with he | he
  · exact Or.inl he
  · right; omega

/-- Art. 8(3): an indication to the contrary stops a tacit start. -/
theorem class2_objection (hol : List Date) (n : Notification) (s : Stance) (d : Date)
    (hc : n.cls = .c2) (hp : n.premises.priorAtLeast .c2 = false) (ho : s.objection = true) :
    mayProceed hol n s d = false := by
  have hk : procedure n.premises n.cls = .tacit 45 := by rw [hc]; simp [procedure, hp]
  simp [mayProceed, procedureAllows, hk, ho]

/-- Art. 9(2): the decision period never exceeds 90 days (before Art. 10(4)). -/
theorem consentDays_le_90 (p : Premises) (c : RiskClass) : consentDays p c ≤ 90 := by
  unfold consentDays; split <;> omega

/-- Arts. 8 and 9: no period is shorter than 45 days or longer than 90 days. -/
theorem procedure_days_bounds (p : Premises) (c : RiskClass) :
    (procedure p c).days = 0 ∨ (45 ≤ (procedure p c).days ∧ (procedure p c).days ≤ 90) := by
  cases c <;> simp only [procedure, consentDays] <;> (repeat' split) <;> simp [Procedure.days]

/-- Art. 9(2)(a): previous notification for the same or a higher class never lengthens the
    decision period. -/
theorem prior_never_slower (hol : List Date) (n : Notification)
    (hc : n.cls = .c3 ∨ n.cls = .c4) :
    n.deadline hol ≤
      ({ n with premises := { n.premises with priorClass := none } } : Notification).deadline hol := by
  have key : ∀ c : RiskClass, (c = .c3 ∨ c = .c4) → (procedure n.premises c).days ≤
      (procedure { n.premises with priorClass := none } c).days := by
    intro c hc'
    rcases hc' with rfl | rfl
    · exact consentDays_le_90 _ _
    · exact consentDays_le_90 _ _
  unfold Notification.deadline
  apply periodEnd_days_mono_len
  exact Nat.add_le_add_right (key n.cls hc) _

/-- Art. 10(4): waiting for information only postpones the end of the period. -/
theorem deadline_mono_awaiting (hol : List Date) (n : Notification) (k : Nat) :
    n.deadline hol ≤
      ({ n with awaitingInfoDays := n.awaitingInfoDays + k } : Notification).deadline hol := by
  unfold Notification.deadline
  apply periodEnd_days_mono_len
  simp only [Notification.stoppedDays]
  omega

/-- Art. 9(2)(a): premises notified for class 3 give no shortcut for a class 4 use
    (counterexample to "any class 3 premises shortens the procedure"). -/
theorem class3_premises_class4_90 :
    consentDays { art6Notified := true, priorClass := some .c3 } .c4 = 90 := rfl

/-- Art. 9(2)(a): class 4 premises shorten a class 3 procedure to 45 days. -/
theorem class4_premises_class3_45 :
    consentDays { art6Notified := true, priorClass := some .c4 } .c3 = 45 := rfl

/-- Arts. 6 and 8(1): no use proceeds in premises never notified under Art. 6. -/
theorem needs_art6 (hol : List Date) (n : Notification) (s : Stance) (d : Date)
    (h : n.premises.art6Notified = false) : mayProceed hol n s d = false := by
  simp [mayProceed, h]

/-- Non-vacuity of Art. 9: a class 4 use with consent may proceed. -/
theorem class4_nonvacuous : ∃ (n : Notification) (s : Stance) (d : Date),
    n.cls = .c4 ∧ mayProceed [] n s d = true :=
  ⟨{ cls := .c4, premises := { art6Notified := true }, submitted := ⟨2026, 3, 2⟩ },
    { consent := true }, ⟨2026, 6, 1⟩, rfl, by decide⟩

/-! ## Art. 11: changes -/

/-- Art. 11(1): the user informs the authority as soon as possible and modifies the
    notification where it learns relevant new information or modifies the use in a way which
    could have significant consequences for the risks. -/
def mustModifyNotification (newInformation significantModification : Bool) : Bool :=
  newInformation || significantModification

/-! ## Art. 13: emergency plans -/

/-- Art. 13(1)(a): facts on the emergency plan. -/
structure EmergencyFacts where
  /-- Failure of containment could lead to serious danger, immediate or delayed, to humans
      outside the premises or to the environment. -/
  seriousDangerIfFailure : Bool
  /-- A plan has been drawn up under other Union legislation. -/
  planUnderOtherLaw : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13(1)(a): an emergency plan must be drawn up before the use commences. -/
def EmergencyFacts.planRequired (f : EmergencyFacts) : Bool :=
  f.seriousDangerIfFailure && !f.planUnderOtherLaw

/-- Art. 13(1)(b) and (2): the information duties on a plan. -/
structure PlanInformation where
  /-- Art. 13(1)(b): supplied, without request, to bodies and authorities liable to be affected. -/
  suppliedToBodies : Bool
  /-- Art. 13(1)(b): made publicly available. -/
  publiclyAvailable : Bool
  /-- Art. 13(2): the same information to other Member States concerned. -/
  toOtherMemberStates : Bool
  deriving DecidableEq, Repr

/-- Art. 13: compliance before the use commences. -/
def emergencyCompliant (f : EmergencyFacts) (planDrawnUp : Bool) (i : PlanInformation) : Bool :=
  !f.planRequired ||
    (planDrawnUp && i.suppliedToBodies && i.publiclyAvailable && i.toOtherMemberStates)

/-! ## Arts. 2(d), 14 and 15: accidents -/

/-- Art. 2(d): facts about an incident. -/
structure Incident where
  /-- A release of GMMs in the course of their contained use. -/
  releaseDuringContainedUse : Bool
  /-- The release is significant. -/
  significant : Bool
  /-- The release is unintended. -/
  unintended : Bool
  /-- It could present an immediate or delayed hazard to human health or the environment. -/
  couldPresentHazard : Bool
  deriving DecidableEq, Repr

/-- Art. 2(d): the incident is an accident. -/
def Incident.isAccident (i : Incident) : Bool :=
  i.releaseDuringContainedUse && i.significant && i.unintended && i.couldPresentHazard

/-- Art. 14(1)(a) to (d): the information the user provides. -/
inductive AccidentInfo where
  | circumstances | identityAndQuantities | effectsInformation | measuresTaken
  deriving DecidableEq, Repr

/-- Art. 14(1): all four items. -/
def accidentInfoRequired : List AccidentInfo :=
  [.circumstances, .identityAndQuantities, .effectsInformation, .measuresTaken]

/-- Art. 14(1): the user's report is complete. -/
def accidentReportComplete (items : List AccidentInfo) : Bool :=
  accidentInfoRequired.all (fun i => items.contains i)

/-- Arts. 14(2) and 15(1)(b): what the Member State does after an accident. -/
structure StateResponse where
  /-- Art. 14(2)(a): necessary measures taken. -/
  measuresTaken : Bool
  /-- Art. 14(2)(a): Member States that could be affected alerted immediately. -/
  affectedStatesAlerted : Bool
  /-- Art. 15(1)(b): the Commission informed as soon as possible. -/
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Arts. 14(2) and 15(1)(b): the response is complete; the alert is due only if another
    Member State could be affected. -/
def StateResponse.complete (r : StateResponse) (othersCouldBeAffected : Bool) : Bool :=
  r.measuresTaken && (!othersCouldBeAffected || r.affectedStatesAlerted) && r.commissionInformed

/-- Art. 14(1): a report missing the measures taken is incomplete. -/
theorem report_needs_measures :
    accidentReportComplete [.circumstances, .identityAndQuantities, .effectsInformation] = false :=
  rfl

/-! ## Art. 17: reports -/

/-- Art. 17(1): the annual summary report covers class 3 and class 4 uses notified under
    Art. 9. -/
def inAnnualReport (c : RiskClass) : Bool := decide (3 ≤ c.level)

/-- Art. 17(2): a year in which the Member States send their report on 5 June (every three
    years from 2003). -/
def stateReportYear (y : Nat) : Prop := 2003 ≤ y ∧ (y - 2003) % 3 = 0

instance : DecidablePred stateReportYear := fun _ => inferInstanceAs (Decidable (_ ∧ _))

/-- Art. 17(3): a year in which the Commission publishes its summary (every three years from
    2004). -/
def commissionSummaryYear (y : Nat) : Prop := 2004 ≤ y ∧ (y - 2004) % 3 = 0

instance : DecidablePred commissionSummaryYear := fun _ => inferInstanceAs (Decidable (_ ∧ _))

/-- Art. 17(2) and (3): the due date in a report year. -/
def reportDate (y : Nat) : Date := ⟨y, 6, 5⟩

/-- Art. 17(2) and (3): the Commission's summary always follows a Member State report year. -/
theorem summary_follows_reports (y : Nat) :
    stateReportYear y ↔ commissionSummaryYear (y + 1) := by
  unfold stateReportYear commissionSummaryYear
  constructor <;> intro h <;> omega

/-! ## Art. 18: confidentiality -/

/-- Art. 18(2): items of a notification. -/
inductive InfoItem where
  /-- Art. 18(2)(a). -/
  | gmmGeneralCharacteristics
  /-- Art. 18(2)(a). -/
  | notifierNameAndAddress
  /-- Art. 18(2)(a). -/
  | locationOfUse
  /-- Art. 18(2)(b). -/
  | classOfUse
  /-- Art. 18(2)(b). -/
  | containmentMeasures
  /-- Art. 18(2)(c). -/
  | evaluationOfEffects
  /-- Any other item. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18(2): items that may in no case be kept confidential. -/
def InfoItem.neverConfidential : InfoItem → Bool
  | .other => false
  | _ => true

/-- Art. 18(1): a request for confidential treatment. -/
structure ConfidentialityRequest where
  /-- Art. 18(1): disclosure affects an interest of Art. 4(2) of Directive 2003/4/EC. -/
  affectsProtectedInterest : Bool
  /-- Art. 18(1): the notifier indicated the information, with verifiable justification. -/
  indicatedWithJustification : Bool
  /-- Art. 18(1) second subparagraph, C-281/11 paragraphs 136 and 137: decision of the authority
      after consultation of the notifier (never automatic). -/
  decidedAfterConsultation : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1), (2) and (4): the item is kept confidential (also after withdrawal of the
    notification, which changes nothing). -/
def keptConfidential (item : InfoItem) (r : ConfidentialityRequest) (_withdrawn : Bool) : Bool :=
  !item.neverConfidential && r.affectsProtectedInterest && r.indicatedWithJustification &&
    r.decidedAfterConsultation

/-- Art. 18(2): the listed items are never confidential, whatever the request. -/
theorem class_never_confidential (r : ConfidentialityRequest) (w : Bool) :
    keptConfidential .classOfUse r w = false := rfl

/-- Art. 18(1) and C-281/11: without a decision after consultation, nothing is confidential. -/
theorem no_automatic_confidentiality (i : InfoItem) (r : ConfidentialityRequest) (w : Bool)
    (h : r.decidedAfterConsultation = false) : keptConfidential i r w = false := by
  simp [keptConfidential, h]

/-- Art. 18(4): withdrawal of the notification does not end confidentiality. -/
theorem withdrawal_keeps_confidentiality (i : InfoItem) (r : ConfidentialityRequest) :
    keptConfidential i r true = keptConfidential i r false := rfl

/-! ## Arts. 21 and 22: repeal and entry into force -/

/-- Art. 22: publication in OJ L 125 of 21 May 2009. -/
def published : Date := ⟨2009, 5, 21⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 22: the Directive entered into force on 10 June 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 6, 10⟩ := by decide

/-- Art. 21 and Annex VI Part B: transposition deadlines of Directive 90/219/EEC and its
    amending Directives, unaffected by the repeal. -/
def transpositionDeadlines : List (String × Date) :=
  [("90/219/EEC", ⟨1991, 10, 23⟩), ("94/51/EC", ⟨1995, 4, 30⟩), ("98/81/EC", ⟨2000, 6, 5⟩)]

/-- Art. 21: the Directive governing contained use on a date. -/
inductive Regime where
  /-- Directive 90/219/EEC, as amended. -/
  | dir90_219
  /-- Directive 2009/41/EC. -/
  | dir2009_41
  deriving DecidableEq, Repr

/-- Arts. 21 and 22: Directive 90/219/EEC applies until the recast enters into force, which
    repeals it; references to it are read as references to this Directive. -/
def regimeOn (d : Date) : Regime := if d < entryIntoForce then .dir90_219 else .dir2009_41

/-- Art. 21: on 11 December 2026 the recast governs. -/
theorem regime_2026 : regimeOn ⟨2026, 12, 11⟩ = .dir2009_41 := by decide

end EuLaw.Environment.ContainedUse
