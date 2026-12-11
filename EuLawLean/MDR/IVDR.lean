import EuLawLean.MDR.Vigilance
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2017/746 (IVDR): in vitro diagnostic medical devices

## Sources

* Regulation (EU) 2017/746 of the European Parliament and of the Council of 5 April 2017 on
  in vitro diagnostic medical devices and repealing Directive 98/79/EC and Commission Decision
  2010/227/EU, OJ L 117, 5.5.2017, p. 176, CELEX 32017R0746, ELI
  <http://data.europa.eu/eli/reg/2017/746/oj>.
* Consolidated version 02017R0746-20250110, retrieved from CELLAR on 11 December 2026,
  <http://publications.europa.eu/resource/celex/02017R0746-20250110>. Amending acts:
  Regulation (EU) 2022/112 (M1), Commission Delegated Regulation (EU) 2023/503 (M2),
  Regulation (EU) 2023/607 (M3) and Regulation (EU) 2024/1860 (M4); corrigenda of OJ L 117,
  3.5.2019, p. 11 (C1) and OJ L 334, 27.12.2019, p. 167 (C2). CELLAR records no later amending
  act on 11 December 2026.
* Time limits use Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71`); the vigilance
  deadlines reuse the MDR module (`EuLaw.MDR.Vigilance`), whose Art. 87(3) to (5) are worded as
  Art. 82(3) to (5) of this Regulation.

Pending proposal, not modelled: the Commission's targeted revision of the MDR and the IVDR,
COM(2025) 1023 of 16 December 2025 (procedure 2025/0404(COD)), not adopted on
11 December 2026 (see `EuLaw.MDR` for its state).

## Modelled

* Annex VIII: the implementing rules (Sections 1.1 to 1.10) and the seven classification rules;
  Art. 47(1): classes A to D.
* Art. 48: conformity assessment routes by class, with self-testing and near-patient devices,
  companion diagnostics, EU reference laboratories, expert panels and sterile class A devices.
* Art. 50(1): notification of class D certificates.
* Art. 5(5): in-house devices of health institutions, with the dates of application of its
  points under Art. 113(3)(i) and (j).
* Art. 10a: notice of an interruption or discontinuation of supply.
* Art. 82: reporting deadlines for serious incidents; Art. 83: trend reporting; the switch from
  national reporting to Eudamed under Art. 113(3)(f).
* Art. 110: Directive 98/79/EC certificates and legacy devices, as replaced by Regulations
  2022/112, 2023/607 and 2024/1860.
* Art. 112: repeal of Directive 98/79/EC and Decision 2010/227/EU.
* Art. 113: entry into force and dates of application.

Not modelled: definitions (Art. 2), economic operators other than Art. 10a, UDI and Eudamed
beyond dates, notified bodies (Arts. 31 to 46), performance evaluation and performance studies
(Arts. 56 to 77), post-market surveillance (Arts. 78 to 81), market surveillance, the Annex I
requirements, Art. 47(2) to (6) (disputes and reclassification) and Art. 49 (choice of notified
body).

## Assumptions

* Annex VIII: each purpose of Rules 1 to 5 and 7 is an input, as the manufacturer qualifies its
  intended purpose (Section 1.1). For a device used in combination with another (Section 1.2),
  each is classified separately: the analyte purposes of an assay are not inputs of the
  instrument that runs it.
* Annex VIII, Rule 6 ("not covered by the above-mentioned classification rules") applies when
  none of Rules 1 to 5 applies. Rule 4(b) ("near-patient testing ... classified in their own
  right") sets no class, so a near-patient device is classified by the other rules.
* Art. 48: the EU reference laboratory testing of Art. 48(5) is attached to class D devices,
  for which Art. 100 provides those laboratories; the expert panel consultation of Art. 48(6)
  applies to class D devices without common specifications at their first certification.
* Art. 110(2): a Directive certificate valid on 26 May 2022 is extended to the later of its
  own end and 31 December 2027. A withdrawn certificate is not extended and its last day of
  validity is the day before the withdrawal. An Annex VI certificate that "shall become void at
  the latest on 27 May 2025" is valid until 26 May 2025 at the latest.
* Art. 10a applies from 10 January 2025 (Art. 3 of Regulation 2024/1860). For an interruption
  anticipated less than six months after that day, a notice given by 10 January 2025 is taken
  as timely.
* Art. 110(3c)(d) to (f): a step due by a date is only checked on days after that date; before
  it, the device may be placed on the market if the other conditions hold.
* Art. 113(3)(f) is open to two readings. It defers "the obligations and requirements that
  relate to any of the electronic systems", and the list of provisions concerned names
  "Articles 82 and 83" and "Article 50(1)" as a whole; until then "the corresponding provisions
  of Directive 98/79/EC regarding information on vigilance reporting ... and certificate
  notifications shall continue to apply". Read literally, Arts. 82 and 83 would not apply at
  all before the Eudamed date. This module follows the other reading, also taken by the MDR
  module for the same rule (Art. 123(3)(d) MDR) and by the Medical Device Coordination Group's
  guidance on vigilance: the reporting duties and the Art. 82 deadlines apply from
  26 May 2022, and only the electronic channel is deferred. Both readings are defined
  (`deadlinesBind`, `deadlinesBindLiteral`), with proofs that they agree once the Eudamed date
  has passed and differ before it. The notice is that of Art. 34(3) of
  Regulation 2017/745 for the vigilance system of Art. 30(2)(f); since Regulation 2024/1860 each
  electronic system has its own date, so the notice is an input per system.
-/

namespace EuLaw.MDR.IVDR

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 113: dates -/

/-- Publication in OJ L 117 of 5 May 2017. -/
def published : Date := ⟨2017, 5, 5⟩

/-- Art. 113(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 113(1): the Regulation entered into force on 25 May 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 5, 25⟩ := by decide

/-- Art. 113(2): date of application. -/
def applies : Date := ⟨2022, 5, 26⟩

/-- Art. 113(3)(b): Arts. 31 to 46 (notified bodies) and Art. 96. -/
def notifiedBodiesFrom : Date := ⟨2017, 11, 26⟩

/-- Art. 113(3)(c): Art. 97. -/
def art97From : Date := ⟨2018, 5, 26⟩

/-- Art. 113(3)(h): Art. 110(10) (UDI issuing entities). -/
def art110_10From : Date := ⟨2019, 5, 26⟩

/-- Art. 113(3)(d): Art. 100 (EU reference laboratories). -/
def referenceLaboratoriesFrom : Date := ⟨2020, 11, 25⟩

/-- Art. 113(3)(i), inserted by Regulation 2022/112: Art. 5(5), points (b), (c) and (e) to (i). -/
def inHouseMostFrom : Date := ⟨2024, 5, 26⟩

/-- Art. 113(3)(j), as amended by Regulation 2024/1860: Art. 5(5), point (d). -/
def inHousePointDFrom : Date := ⟨2030, 12, 31⟩

/-- Art. 113(3): the dates of application are in order. -/
theorem dates_ordered :
    entryIntoForce < notifiedBodiesFrom ∧ notifiedBodiesFrom < art97From ∧
      art97From < art110_10From ∧ art110_10From < referenceLaboratoriesFrom ∧
      referenceLaboratoriesFrom < applies ∧ applies < inHouseMostFrom ∧
      inHouseMostFrom < inHousePointDFrom := by
  decide

/-! ## Art. 47(1): classes -/

/-- Art. 47(1): classes A, B, C and D, in increasing order of risk. -/
inductive IVDClass where
  | A | B | C | D
  deriving DecidableEq, Repr

namespace IVDClass

/-- Rank: 0, 1, 2, 3. -/
def rank : IVDClass → Nat
  | A => 0
  | B => 1
  | C => 2
  | D => 3

/-- Art. 47(1): classes ordered by risk, A lowest and D highest. -/
instance : LE IVDClass := ⟨fun a b => a.rank ≤ b.rank⟩
/-- Art. 47(1): strictly lower risk class. -/
instance : LT IVDClass := ⟨fun a b => a.rank < b.rank⟩
/-- The order of Art. 47(1) is decidable. -/
instance (a b : IVDClass) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))
/-- The strict order of Art. 47(1) is decidable. -/
instance (a b : IVDClass) : Decidable (a < b) := inferInstanceAs (Decidable (a.rank < b.rank))

/-- The higher of two classes (Annex VIII, Sections 1.8 and 1.9). -/
def max (a b : IVDClass) : IVDClass := if a.rank ≤ b.rank then b else a

/-- Art. 47(1): the risk order is transitive. -/
theorem le_trans {a b c : IVDClass} (h₁ : a ≤ b) (h₂ : b ≤ c) : a ≤ c := Nat.le_trans h₁ h₂

/-- Art. 47(1): class D is the highest class. -/
theorem le_D (a : IVDClass) : a ≤ D := by cases a <;> decide

/-- Art. 47(1): class A is the lowest class. -/
theorem A_le (a : IVDClass) : A ≤ a := Nat.zero_le _

/-- Annex VIII, Section 1.9: the higher class is at least the first. -/
theorem le_max_left (a b : IVDClass) : a ≤ max a b := by
  unfold max; split
  · assumption
  · exact Nat.le_refl _

/-- Annex VIII, Section 1.9: the higher class is at least the second. -/
theorem le_max_right (a b : IVDClass) : b ≤ max a b := by
  unfold max; split
  · exact Nat.le_refl _
  · show b.rank ≤ a.rank; omega

/-- Annex VIII, Section 1.9: the higher of two classes is the least class above both. -/
theorem max_le {a b c : IVDClass} (h₁ : a ≤ c) (h₂ : b ≤ c) : max a b ≤ c := by
  unfold max; split <;> assumption

/-- Art. 47(1): nothing is above class D. -/
theorem eq_D_of_le {a : IVDClass} (h : D ≤ a) : a = D := by
  cases a <;> first | rfl | (exact absurd h (by decide))

end IVDClass

open IVDClass

/-- The highest class of a list, `A` for the empty list. -/
def maxList : List IVDClass → IVDClass
  | [] => .A
  | c :: cs => IVDClass.max c (maxList cs)

/-- Annex VIII, Sections 1.8 and 1.9: the highest class is at least every class in the list. -/
theorem le_maxList {c : IVDClass} : ∀ {cs : List IVDClass}, c ∈ cs → c ≤ maxList cs
  | [], h => absurd h (List.not_mem_nil)
  | d :: ds, h => by
    simp only [maxList]
    rcases List.mem_cons.mp h with rfl | h'
    · exact le_max_left _ _
    · exact IVDClass.le_trans (le_maxList h') (le_max_right _ _)

/-- Annex VIII, Sections 1.8 and 1.9: the highest class is the least class above all of them. -/
theorem maxList_le {c : IVDClass} : ∀ {cs : List IVDClass}, (∀ x ∈ cs, x ≤ c) → maxList cs ≤ c
  | [], _ => A_le c
  | d :: ds, h => by
    simp only [maxList]
    exact max_le (h d (List.mem_cons_self ..)) (maxList_le fun x hx => h x (List.mem_cons_of_mem _ hx))

/-! ## Art. 113(3)(e): UDI carrier -/

/-- Art. 113(3)(e): Art. 24(4) (the UDI carrier on the label) applies from these days. -/
def udiCarrierFrom : IVDClass → Date
  | .D => ⟨2023, 5, 26⟩
  | .C | .B => ⟨2025, 5, 26⟩
  | .A => ⟨2027, 5, 26⟩

/-- Art. 113(3)(e): the higher the class, the earlier the UDI carrier is required. -/
theorem udiCarrier_ordered :
    udiCarrierFrom .D < udiCarrierFrom .C ∧ udiCarrierFrom .C = udiCarrierFrom .B ∧
      udiCarrierFrom .B < udiCarrierFrom .A := by
  decide

/-! ## Annex VIII: classification rules -/

/-- Rule 1: purposes that make a device class D. -/
inductive Rule1 where
  /-- Transmissible agent in blood, blood components, cells, tissues or organs, to assess their
      suitability for transfusion, transplantation or cell administration. -/
  | donationSafety
  /-- Transmissible agent causing a life-threatening disease with a high or suspected high risk
      of propagation. -/
  | highPropagation
  /-- Infectious load of a life-threatening disease where monitoring is critical in patient
      management. -/
  | infectiousLoad
  deriving DecidableEq, Repr

/-- Rule 3, points (a) to (m): purposes that make a device class C. -/
inductive Rule3 where
  /-- (a) sexually transmitted agent. -/
  | sexuallyTransmitted
  /-- (b) infectious agent in cerebrospinal fluid or blood without a high risk of
      propagation. -/
  | csfOrBlood
  /-- (c) infectious agent, where an erroneous result risks death or severe disability. -/
  | severeInfectious
  /-- (d) pre-natal screening of immune status towards transmissible agents. -/
  | prenatalImmune
  /-- (e) infective disease or immune status, with a life-threatening management risk. -/
  | infectiveStatus
  /-- (f) companion diagnostics. -/
  | companion
  /-- (g) disease staging, with a life-threatening management risk. -/
  | staging
  /-- (h) screening, diagnosis or staging of cancer. -/
  | cancer
  /-- (i) human genetic testing. -/
  | genetic
  /-- (j) monitoring of levels of medicinal products, substances or biological components, with
      a life-threatening management risk. -/
  | monitoring
  /-- (k) management of patients with a life-threatening disease or condition. -/
  | lifeThreateningManagement
  /-- (l) screening for congenital disorders in the embryo or foetus. -/
  | congenitalFoetal
  /-- (m) screening for congenital disorders in new-born babies, where failure to detect and
      treat them could be life-threatening or severely disabling. -/
  | congenitalNewborn
  deriving DecidableEq, Repr

/-- Rule 4(a): self-tests that are class B. -/
inductive SelfTestException where
  | pregnancy
  | fertility
  | cholesterol
  /-- Glucose, erythrocytes, leucocytes or bacteria in urine. -/
  | urineAnalytes
  deriving DecidableEq, Repr

/-- Rule 5: products that are class A. -/
inductive Rule5 where
  /-- (a) products for general laboratory use, accessories with no critical characteristics,
      buffer and washing solutions, general culture media and histological stains made
      suitable for in vitro diagnostic procedures. -/
  | generalLaboratory
  /-- (b) instruments intended specifically for in vitro diagnostic procedures. -/
  | instrument
  /-- (c) specimen receptacles. -/
  | specimenReceptacle
  deriving DecidableEq, Repr

/-- One intended purpose of a device (Section 1.1). -/
structure Purpose where
  rule1 : List Rule1 := []
  /-- Rule 2: blood grouping, foeto-maternal blood group incompatibility, or tissue typing for
      transfusion, transplantation or cell administration. -/
  bloodGrouping : Bool := false
  /-- Rule 2: a marker of the ABO, Rhesus, Kell, Kidd or Duffy systems listed in the rule. -/
  listedMarker : Bool := false
  rule3 : List Rule3 := []
  /-- Rule 4(a): intended for self-testing. -/
  selfTesting : Bool := false
  /-- Rule 4(a): one of the self-tests that are class B. -/
  selfTestException : Option SelfTestException := none
  /-- Rule 4(b): intended for near-patient testing (classified in its own right). -/
  nearPatient : Bool := false
  rule5 : Option Rule5 := none
  /-- Rule 7: a control without a quantitative or qualitative assigned value. -/
  controlWithoutValue : Bool := false
  deriving Repr

/-- Rule 1. -/
def rule1 (p : Purpose) : Option IVDClass := if p.rule1.isEmpty then none else some .D

/-- Rule 2: class C, or class D for the listed markers. -/
def rule2 (p : Purpose) : Option IVDClass :=
  if p.bloodGrouping then some (if p.listedMarker then .D else .C) else none

/-- Rule 3. -/
def rule3 (p : Purpose) : Option IVDClass := if p.rule3.isEmpty then none else some .C

/-- Rule 4(a): class C, or class B for the listed self-tests. -/
def rule4 (p : Purpose) : Option IVDClass :=
  if p.selfTesting then some (if p.selfTestException.isSome then .B else .C) else none

/-- Rule 5. -/
def rule5 (p : Purpose) : Option IVDClass := p.rule5.map fun _ => .A

/-- Rule 6: class B for devices not covered by Rules 1 to 5. -/
def rule6 (p : Purpose) : Option IVDClass :=
  if [rule1 p, rule2 p, rule3 p, rule4 p, rule5 p].all Option.isNone then some .B else none

/-- Rule 7. -/
def rule7 (p : Purpose) : Option IVDClass := if p.controlWithoutValue then some .B else none

/-- The classes given by the rules that apply. -/
def applied (p : Purpose) : List IVDClass :=
  [rule1 p, rule2 p, rule3 p, rule4 p, rule5 p, rule6 p, rule7 p].filterMap id

/-- Section 1.9: if several rules apply, the rule giving the higher class applies. -/
def classify (p : Purpose) : IVDClass := maxList (applied p)

/-- Section 1.8: a device with several intended purposes falls in the highest class. -/
def classifyAll (p : Purpose) (ps : List Purpose) : IVDClass :=
  maxList ((p :: ps).map classify)

/-- What a product is, for Sections 1.3 to 1.6. -/
inductive Role where
  /-- A device, an accessory (Section 1.3) or independent software (Section 1.4), classified in
      its own right. -/
  | ownRight
  /-- Software driving or influencing a device (1.4), a calibrator (1.5) or a control material
      with assigned values (1.6): same class as the device it is used with. -/
  | follows (device : IVDClass)
  deriving DecidableEq, Repr

/-- Sections 1.3 to 1.8: the class of a product with its intended purposes. -/
def productClass (r : Role) (p : Purpose) (ps : List Purpose) : IVDClass :=
  match r with
  | .ownRight => classifyAll p ps
  | .follows c => c

/-! ## Theorems: classification -/

/-- Section 1.9: the class is never below a rule that applies. -/
theorem le_classify (p : Purpose) {c : IVDClass} (h : c ∈ applied p) : c ≤ classify p :=
  le_maxList h

/-- Some rule always applies: either one of Rules 1 to 5, or Rule 6. -/
theorem applied_ne_nil (p : Purpose) : applied p ≠ [] := by
  unfold applied rule6
  cases h1 : rule1 p <;> cases h2 : rule2 p <;> cases h3 : rule3 p <;> cases h4 : rule4 p <;>
    cases h5 : rule5 p <;> cases h7 : rule7 p <;> simp

/-- Rule 1: whatever else applies, the device is class D. -/
theorem rule1_D (p : Purpose) (h : p.rule1 ≠ []) : classify p = .D := by
  have hm : IVDClass.D ∈ applied p := by
    have : rule1 p = some .D := by
      simp only [rule1]
      cases hr : p.rule1 with
      | nil => exact absurd hr h
      | cons _ _ => rfl
    simp [applied, this]
  exact eq_D_of_le (le_classify p hm)

/-- Rule 6: a device for which no rule sets a purpose is class B. -/
theorem default_B : classify {} = .B := by decide

/-- Rule 3(f) with Section 1.9: a companion diagnostic is at least class C. -/
theorem companion_at_least_C (p : Purpose) (h : Rule3.companion ∈ p.rule3) :
    IVDClass.C ≤ classify p := by
  have hr : rule3 p = some .C := by
    simp only [rule3]
    cases hr : p.rule3 with
    | nil => rw [hr] at h; exact absurd h List.not_mem_nil
    | cons _ _ => rfl
  apply le_classify p
  simp [applied, hr]

/-- Rule 4(a): a self-test is never below class B. -/
theorem selfTest_at_least_B (p : Purpose) (h : p.selfTesting = true) :
    IVDClass.B ≤ classify p := by
  have hr : ∃ c, rule4 p = some c ∧ IVDClass.B ≤ c := by
    simp only [rule4, h, ite_true]
    refine ⟨_, rfl, ?_⟩
    cases p.selfTestException <;> simp <;> decide
  obtain ⟨c, hc, hb⟩ := hr
  exact IVDClass.le_trans hb (le_classify p (by simp [applied, hc]))

/-- Rule 2: the listed markers raise blood grouping from class C to class D. -/
theorem listed_marker_D (p : Purpose) (hb : p.bloodGrouping = true) (hm : p.listedMarker = true) :
    classify p = .D := by
  have hr : rule2 p = some .D := by simp [rule2, hb, hm]
  exact eq_D_of_le (le_classify p (by simp [applied, hr]))

/-- Section 1.8: an added intended purpose never lowers the class. -/
theorem classifyAll_mono (p : Purpose) (ps : List Purpose) (q : Purpose) :
    classifyAll p ps ≤ classifyAll p (ps ++ [q]) := by
  apply maxList_le
  intro x hx
  apply le_maxList
  simp only [List.map_cons, List.mem_cons, List.map_append, List.mem_append] at hx ⊢
  rcases hx with h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)

/-- Section 1.8: each purpose gives a lower bound. -/
theorem classify_le_classifyAll (p : Purpose) (ps : List Purpose) {q : Purpose}
    (h : q ∈ p :: ps) : classify q ≤ classifyAll p ps :=
  le_maxList (List.mem_map.mpr ⟨q, h, rfl⟩)

/-! ## Art. 48: conformity assessment -/

/-- The facts that select the procedure. -/
structure ConformityFacts where
  cls : IVDClass
  /-- Art. 48(10): a class A device placed on the market in sterile condition. -/
  sterile : Bool := false
  /-- Art. 48(11): a device for performance study. -/
  performanceStudy : Bool := false
  /-- Art. 48(3), (7) and (9): a device for self-testing or near-patient testing. -/
  selfOrNearPatient : Bool := false
  /-- Art. 48(3), (4), (7) and (8): a companion diagnostic. -/
  companion : Bool := false
  /-- Art. 48(5): one or more EU reference laboratories designated for the device. -/
  referenceLaboratory : Bool := false
  /-- Art. 48(6): common specifications are available. -/
  commonSpecifications : Bool := true
  /-- Art. 48(6): first certification for that type of device. -/
  firstCertification : Bool := false
  /-- Art. 48(4) and (8): for class C or D, the manufacturer chooses Annex X with Annex XI;
      Art. 48(10): for sterile class A, Annex XI instead of Annex IX. -/
  alternativeRoute : Bool := false
  deriving Repr

/-- How much of the technical documentation the notified body assesses. -/
inductive TechDocReview where
  /-- No notified body. -/
  | none
  /-- Art. 48(10): only the aspects of sterile conditions. -/
  | sterileAspects
  /-- Art. 48(9): at least one representative device per category of devices. -/
  | perCategory
  /-- Art. 48(7): at least one representative device per generic device group. -/
  | perGenericGroup
  /-- Art. 48(3), and Art. 48(7) for companion diagnostics: every device. -/
  | everyDevice
  /-- Arts. 48(4) and (8): EU type-examination under Annex X. -/
  | typeExamination
  deriving DecidableEq, Repr

/-- The procedure that applies. -/
structure Route where
  /-- Annexes IX, X, XI; empty for the declaration of conformity alone (Art. 48(10)). -/
  annexes : List Nat
  notifiedBody : Bool
  review : TechDocReview
  /-- Annex IX, Section 5.1: technical documentation of self-testing and near-patient
      devices. -/
  section5_1 : Bool := false
  /-- Consultation of a medicines authority or the EMA for companion diagnostics. -/
  medicinesAuthority : Bool := false
  /-- Art. 48(5): verification by an EU reference laboratory. -/
  referenceLaboratoryTesting : Bool := false
  /-- Art. 48(6): views of the expert panel on the performance evaluation report. -/
  expertPanel : Bool := false
  deriving DecidableEq, Repr

/-- Art. 48(3) to (11): the conformity assessment route; `none` for devices for performance
    study, which follow Arts. 57 to 77. -/
def route (f : ConformityFacts) : Option Route :=
  if f.performanceStudy then none else
  match f.cls with
  | .D => some
      { annexes := if f.alternativeRoute then [10, 11] else [9]
        notifiedBody := true
        review := if f.alternativeRoute then .typeExamination else .everyDevice
        section5_1 := f.selfOrNearPatient && !f.alternativeRoute
        medicinesAuthority := f.companion
        referenceLaboratoryTesting := f.referenceLaboratory
        expertPanel := !f.commonSpecifications && f.firstCertification }
  | .C => some
      { annexes := if f.alternativeRoute then [10, 11] else [9]
        notifiedBody := true
        review := if f.alternativeRoute then .typeExamination
                  else if f.companion then .everyDevice else .perGenericGroup
        section5_1 := f.selfOrNearPatient && !f.alternativeRoute
        medicinesAuthority := f.companion }
  | .B => some
      { annexes := [9], notifiedBody := true, review := .perCategory,
        section5_1 := f.selfOrNearPatient }
  | .A =>
      if f.sterile then
        some { annexes := if f.alternativeRoute then [11] else [9], notifiedBody := true,
               review := .sterileAspects }
      else some { annexes := [], notifiedBody := false, review := .none }

/-- Art. 48: a notified body is involved exactly for classes B, C and D and for sterile
    class A devices. -/
theorem notifiedBody_iff (f : ConformityFacts) (h : f.performanceStudy = false) :
    (route f).map Route.notifiedBody = some (f.cls != .A || f.sterile) := by
  unfold route
  simp only [h]
  cases hc : f.cls <;> cases hs : f.sterile <;> simp

/-- Art. 48(10): a non-sterile class A device needs only the declaration of conformity. -/
theorem classA_self_declared (f : ConformityFacts) (hp : f.performanceStudy = false)
    (hc : f.cls = .A) (hs : f.sterile = false) :
    route f = some { annexes := [], notifiedBody := false, review := .none } := by
  simp [route, hp, hc, hs]

/-- Art. 48(3) and (7): companion diagnostics in class C or D involve a medicines authority. -/
theorem companion_consults (f : ConformityFacts) (hp : f.performanceStudy = false)
    (hco : f.companion = true) (hc : f.cls = .C ∨ f.cls = .D) :
    (route f).map Route.medicinesAuthority = some true := by
  rcases hc with hc | hc <;> simp [route, hp, hc, hco]

/-- Art. 48(11): devices for performance study follow Arts. 57 to 77 instead. -/
theorem performance_study_excluded (f : ConformityFacts) (h : f.performanceStudy = true) :
    route f = none := by
  simp [route, h]

/-! ## Art. 50(1): scrutiny of class D certificates -/

/-- The kind of certificate decision. -/
inductive CertificateKind where
  | initial
  | supplement
  | renewal
  deriving DecidableEq, Repr

/-- Art. 50(1): the notified body notifies the competent authority of class D certificates,
    except supplements and renewals. -/
def scrutinyNotification (cls : IVDClass) (k : CertificateKind) : Bool :=
  cls == .D && k == .initial

/-! ## Art. 5(5): in-house devices -/

/-- Art. 5(5): the conditions for devices manufactured and used only within a health
    institution established in the Union. -/
structure InHouse where
  /-- (a) not transferred to another legal entity. -/
  notTransferred : Bool
  /-- (b) appropriate quality management systems. -/
  qualityManagement : Bool
  /-- (c) laboratory compliant with EN ISO 15189 or national provisions. -/
  iso15189 : Bool
  /-- (d) the target group's needs cannot be met by an equivalent device on the market. -/
  noEquivalent : Bool
  /-- (e) information to the competent authority on request. -/
  informsAuthority : Bool
  /-- (f) public declaration. -/
  publicDeclaration : Bool
  /-- (g) documentation for class D devices (and others where the Member State so provides). -/
  documentation : Bool
  /-- (h) manufacture in accordance with that documentation. -/
  manufacturedPerDocumentation : Bool
  /-- (i) review of clinical experience and corrective actions. -/
  reviewsExperience : Bool
  /-- Last sentence of Art. 5(5): the paragraph does not apply to devices manufactured on an
      industrial scale. -/
  industrialScale : Bool := false
  deriving Repr

/-- Art. 5(5) with Art. 113(2) and (3)(i), (j): on `day`, the Regulation (save the Annex I
    requirements) does not apply to the in-house device. Before 26 May 2022 the question does
    not arise under this Regulation. `memberStateExtendsG`: the Member State applies point (g)
    to classes A to C. -/
def InHouse.exempt (h : InHouse) (cls : IVDClass) (memberStateExtendsG : Bool) (day : Date) :
    Bool :=
  let from2024 := decide (inHouseMostFrom ≤ day)
  let gApplies := cls == .D || memberStateExtendsG
  !h.industrialScale && h.notTransferred &&
    (!from2024 || (h.qualityManagement && h.iso15189 && h.informsAuthority &&
      h.publicDeclaration && (!gApplies || (h.documentation && h.manufacturedPerDocumentation)) &&
      h.reviewsExperience)) &&
    (!decide (inHousePointDFrom ≤ day) || h.noEquivalent)

/-- Art. 5(5), last sentence: a device manufactured on an industrial scale is never exempt. -/
theorem industrial_not_exempt (h : InHouse) (c : IVDClass) (m : Bool) (d : Date)
    (hi : h.industrialScale = true) : h.exempt c m d = false := by
  simp [InHouse.exempt, hi]

/-- Art. 5(5)(a): a device transferred to another legal entity is never exempt. -/
theorem transferred_not_exempt (h : InHouse) (c : IVDClass) (m : Bool) (d : Date)
    (ht : h.notTransferred = false) : h.exempt c m d = false := by
  simp [InHouse.exempt, ht]

/-- Art. 5(5)(h): manufacture in accordance with the point (g) documentation is required only
    where point (g) applies. -/
theorem pointH_follows_G (h : InHouse) (d : Date) :
    h.exempt .C false d = ({ h with manufacturedPerDocumentation := false } : InHouse).exempt .C false d := by
  have hc : (IVDClass.C == IVDClass.D) = false := by decide
  simp [InHouse.exempt, hc]

/-- Art. 113(3)(j): until 30 December 2030 point (d) is not required. -/
theorem pointD_not_yet (h : InHouse) (c : IVDClass) (m : Bool) (d : Date)
    (hd : d < inHousePointDFrom) :
    h.exempt c m d = ({ h with noEquivalent := false } : InHouse).exempt c m d := by
  have : ¬ inHousePointDFrom ≤ d := fun hle => by
    have a : inHousePointDFrom.toDays ≤ d.toDays := hle
    have b : d.toDays < inHousePointDFrom.toDays := hd
    omega
  simp [InHouse.exempt, this]

/-! ## Art. 10a: interruption or discontinuation of supply -/

/-- Art. 10a(1): an anticipated interruption or discontinuation of supply. -/
structure SupplyInterruption where
  anticipated : Date
  /-- It is reasonably foreseeable that it could result in serious harm or a risk of serious
      harm to patients or public health in one or more Member States. -/
  seriousHarmForeseeable : Bool
  /-- "Other than in exceptional circumstances". -/
  exceptional : Bool := false
  deriving Repr

/-- Art. 3 of Regulation 2024/1860: Art. 10a applies from 10 January 2025. -/
def art10aFrom : Date := ⟨2025, 1, 10⟩

/-- Art. 10a(1), second subparagraph: the information is given at least 6 months before the
    anticipated interruption, save in exceptional circumstances. Unlike Art. 10a of the MDR,
    there is no exception for custom-made devices. The duty applies from 10 January 2025; a
    notice given by that day is taken as timely (see the assumptions). By Art. 110(11) the
    article applies to legacy devices too, so the model does not distinguish them. -/
def SupplyInterruption.timely (s : SupplyInterruption) (notice : Date) : Bool :=
  !s.seriousHarmForeseeable || s.exceptional || decide (s.anticipated < art10aFrom) ||
    decide (notice.addMonths 6 ≤ s.anticipated) || decide (notice ≤ art10aFrom)

/-! ## Arts. 82, 83 and 113(3)(f): vigilance -/

/-- Art. 82(3) to (5): the periods are those of Art. 87(3) to (5) of the MDR. Art. 82(1)(a)
    excepts expected erroneous results documented, quantified and subject to trend reporting:
    use the field `documentedSideEffect`. -/
abbrev Incident := EuLaw.MDR.Vigilance.Incident

/-- Art. 82(3) to (5): day number of the last day to report, with the holidays `hol`. -/
def reportDeadline (hol : List Date) (i : Incident) : Nat := EuLaw.MDR.Vigilance.deadline hol i

/-- Art. 82(3) to (5) say 15, 10 and 2 days: check that the reused MDR constants are those. -/
theorem same_periods :
    EuLaw.MDR.Vigilance.generalDays = 15 ∧ EuLaw.MDR.Vigilance.deathDays = 10 ∧
      EuLaw.MDR.Vigilance.threatDays = 2 := ⟨rfl, rfl, rfl⟩

/-- Where reports go. -/
inductive Channel where
  /-- The national competent authorities, by the means kept by Art. 113(3)(f) from Directive
      98/79/EC (the deadlines of Art. 82 still apply, on the reading adopted here). -/
  | nationalAuthority
  /-- The electronic system of Art. 30(2)(f) (Eudamed). -/
  | eudamed
  deriving DecidableEq, Repr

/-- Art. 113(3)(f): the day from which the obligations relating to an electronic system apply:
    six months after the notice that it is functional, if published. -/
def eudamedFrom (notice : Option Date) : Option Date := notice.map (·.addMonths 6)

/-- Art. 113(3)(f): the channel for a report made on `day`. -/
def channel (notice : Option Date) (day : Date) : Channel :=
  match eudamedFrom notice with
  | some e => if e ≤ day then .eudamed else .nationalAuthority
  | none => .nationalAuthority

/-- Once reports go to Eudamed they never go back. -/
theorem channel_switches_once (n : Option Date) {d e : Date} (h : d ≤ e)
    (hd : channel n d = .eudamed) : channel n e = .eudamed := by
  unfold channel at *
  cases hn : eudamedFrom n with
  | none => simp [hn] at hd
  | some f =>
    simp only [hn] at hd ⊢
    split at hd
    · next hf =>
      have a : f.toDays ≤ d.toDays := hf
      have b : d.toDays ≤ e.toDays := h
      have : f ≤ e := show f.toDays ≤ e.toDays by omega
      simp [this]
    · simp at hd

/-- Art. 113(3)(f), reading adopted here: the Art. 82 deadlines bind from 26 May 2022. -/
def deadlinesBind (_notice : Option Date) (day : Date) : Bool := decide (applies ≤ day)

/-- Art. 113(3)(f), literal reading: Arts. 82 and 83 apply only from the Eudamed date. -/
def deadlinesBindLiteral (notice : Option Date) (day : Date) : Bool :=
  match eudamedFrom notice with
  | some e => decide (e ≤ day)
  | none => false

/-- The two readings of Art. 113(3)(f) differ only before the Eudamed date: from then on, both
    bind the manufacturer to the Art. 82 deadlines. -/
theorem readings_agree_after_eudamed (n : Option Date) (e day : Date) (he : eudamedFrom n = some e)
    (happ : applies ≤ e) (hd : e ≤ day) :
    deadlinesBind n day = true ∧ deadlinesBindLiteral n day = true := by
  have a : applies.toDays ≤ e.toDays := happ
  have b : e.toDays ≤ day.toDays := hd
  have h1 : applies ≤ day := show applies.toDays ≤ day.toDays by omega
  simp [deadlinesBind, deadlinesBindLiteral, he, h1, hd]

/-- Counterexample: with no notice published yet, the literal reading leaves serious incidents
    with no IVDR deadline at all, while the reading adopted here applies them. -/
theorem readings_differ_without_notice :
    deadlinesBind none ⟨2026, 12, 11⟩ = true ∧ deadlinesBindLiteral none ⟨2026, 12, 11⟩ = false := by
  decide

/-- Art. 83(1): the facts for trend reporting. -/
structure TrendFacts where
  /-- A statistically significant increase in the frequency or severity of incidents that are
      not serious, with a significant impact on the benefit-risk analysis, which have led or may
      lead to unacceptable risks. -/
  nonSeriousIncidents : Bool := false
  /-- A significant increase in expected erroneous results compared with the stated
      performance. -/
  erroneousResults : Bool := false
  deriving DecidableEq, Repr

/-- Art. 83(1): a trend report is due. The Regulation sets no deadline for it. -/
def TrendFacts.reportRequired (t : TrendFacts) : Bool := t.nonSeriousIncidents || t.erroneousResults

/-! ## Art. 110: transitional provisions -/

/-- Art. 110(1): publications of notified bodies under Directive 98/79/EC void from this day. -/
def notificationsVoid : Date := ⟨2022, 5, 26⟩

/-- Art. 110(2): certificates issued from this day may be extended. -/
def certificatesFrom : Date := ⟨2017, 5, 25⟩

/-- Art. 110(2), as amended by Regulation 2022/112: Annex VI certificates "become void at the
    latest on" this day. -/
def annexVIVoid : Date := ⟨2025, 5, 27⟩

/-- The last day of validity of an Annex VI certificate at the latest: the day before it
    becomes void. -/
def annexVILastDay : Date := ⟨2025, 5, 26⟩

/-- Art. 110(2): Regulation 2024/1860 applies from 9 July 2024. -/
def reg2024_1860 : Date := ⟨2024, 7, 9⟩

/-- Art. 110(2) and (3a), (3b)(a). -/
def end2027 : Date := ⟨2027, 12, 31⟩
/-- Art. 110(3b)(b). -/
def end2028 : Date := ⟨2028, 12, 31⟩
/-- Art. 110(3b)(c). -/
def end2029 : Date := ⟨2029, 12, 31⟩

/-- Art. 110(3c)(d): quality management system in place. -/
def qmsDeadline : Date := ⟨2025, 5, 26⟩

/-- The later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- The earlier of two dates. -/
def earlier (a b : Date) : Date := if a ≤ b then a else b

/-- A certificate issued under Directive 98/79/EC. -/
structure Certificate where
  issued : Date
  /-- End of the period indicated on the certificate. -/
  expiry : Date
  /-- Issued under Annex VI to the Directive. -/
  annexVI : Bool := false
  /-- The day the certificate was withdrawn, if it was. -/
  withdrawn : Option Date := none
  /-- Art. 110(2)(a): written agreement with a notified body signed before expiry. -/
  agreementBeforeExpiry : Bool := false
  /-- Art. 110(2)(b): derogation under Art. 54(1), or procedure required under Art. 92(1). -/
  derogation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 110(2): the last day of validity of the certificate, before any withdrawal. -/
def Certificate.unwithdrawnUntil (c : Certificate) : Date :=
  if c.issued < certificatesFrom then
    if c.annexVI then earlier c.expiry annexVILastDay else c.expiry
  else if c.expiry < applies then c.expiry
  else if reg2024_1860 ≤ c.expiry || c.agreementBeforeExpiry || c.derogation then
    later c.expiry end2027
  else c.expiry

/-- Art. 110(2): the last day of validity. A withdrawn certificate "has been withdrawn" and is
    not extended; it ends the day before the withdrawal, or at its own end if earlier. -/
def Certificate.validUntil (c : Certificate) : Date :=
  match c.withdrawn with
  | none => c.unwithdrawnUntil
  | some w => earlier c.expiry (Date.ofDays (w.toDays - 1))

/-- Why the device is a legacy device. -/
inductive Basis where
  /-- Art. 110(3a): a Directive certificate. -/
  | certificate (c : Certificate)
  /-- Art. 110(3b): no notified body under the Directive, with the declaration of conformity
      drawn up on this date. -/
  | selfDeclared (declaration : Date)
  deriving DecidableEq, Repr

/-- A legacy device and the facts relevant to Art. 110(3) to (3c). -/
structure LegacyDevice where
  /-- The class under this Regulation. -/
  cls : IVDClass
  /-- Placed on the market in sterile condition. -/
  sterile : Bool := false
  basis : Basis
  /-- Art. 110(3c)(a). -/
  compliesWithDirective : Bool := true
  /-- Art. 110(3c)(b). -/
  significantChange : Bool := false
  /-- Art. 110(3c)(c). -/
  unacceptableRisk : Bool := false
  /-- Art. 110(3c)(d): date by which an Art. 10(8) quality management system was in place. -/
  qmsInPlace : Option Date := none
  /-- Art. 110(3c)(e): date of the formal application to a notified body. -/
  applicationLodged : Option Date := none
  /-- Art. 110(3c)(f): date of the written agreement with the notified body. -/
  writtenAgreement : Option Date := none
  deriving Repr

/-- Under this Regulation a notified body is involved (Art. 48): classes B to D and sterile
    class A. -/
def LegacyDevice.needsNotifiedBody (l : LegacyDevice) : Bool := l.cls != .A || l.sterile

/-- Art. 110(3b): the end date for a self-declared device, by class. -/
def selfDeclaredEnd : IVDClass → Date
  | .D => end2027
  | .C => end2028
  | _ => end2029

/-- Art. 110(3a) and (3b): the last day on which the device may be placed on the market, if it
    is a legacy device at all. -/
def LegacyDevice.endDate (l : LegacyDevice) : Option Date :=
  match l.basis with
  | .certificate c =>
      if applies ≤ c.validUntil then some (earlier c.validUntil end2027) else none
  | .selfDeclared d =>
      if d < applies && l.needsNotifiedBody then some (selfDeclaredEnd l.cls) else none

/-- Art. 110(3c)(e)(i) to (iii): deadline for the application to a notified body. -/
def LegacyDevice.applicationDeadline (l : LegacyDevice) : Date :=
  match l.basis, l.cls with
  | .certificate _, _ => ⟨2025, 5, 26⟩
  | .selfDeclared _, .D => ⟨2025, 5, 26⟩
  | .selfDeclared _, .C => ⟨2026, 5, 26⟩
  | .selfDeclared _, _ => ⟨2027, 5, 26⟩

/-- Art. 110(3c)(f)(i) to (iii): deadline for the written agreement. -/
def LegacyDevice.agreementDeadline (l : LegacyDevice) : Date :=
  match l.basis, l.cls with
  | .certificate _, _ => ⟨2025, 9, 26⟩
  | .selfDeclared _, .D => ⟨2025, 9, 26⟩
  | .selfDeclared _, .C => ⟨2026, 9, 26⟩
  | .selfDeclared _, _ => ⟨2027, 9, 26⟩

/-- An optional date on or before a deadline. -/
def onOrBefore (d : Option Date) (deadline : Date) : Bool :=
  match d with
  | some x => decide (x ≤ deadline)
  | none => false

/-- A step due by `deadline` holds on `day`: the deadline has not passed, or the step was taken
    in time. -/
def stepOk (done : Option Date) (deadline day : Date) : Bool :=
  decide (day ≤ deadline) || onOrBefore done deadline

/-- Art. 110(3c)(a) to (c): conditions that must hold at all times. -/
def LegacyDevice.continuing (l : LegacyDevice) : Bool :=
  l.compliesWithDirective && !l.significantChange && !l.unacceptableRisk

/-- Art. 110(3) to (3c): the legacy device may be placed on the market or put into service on
    `day`. -/
def LegacyDevice.mayPlaceOnMarket (l : LegacyDevice) (day : Date) : Bool :=
  match l.endDate with
  | some e =>
      decide (day ≤ e) && l.continuing && stepOk l.qmsInPlace qmsDeadline day &&
        stepOk l.applicationLodged l.applicationDeadline day &&
        stepOk l.writtenAgreement l.agreementDeadline day
  | none => false

/-- Art. 110(4), as replaced by Regulation 2023/607: a device lawfully placed on the market
    under the Directive before 26 May 2022, or under Art. 110(3) after, may continue to be made
    available or put into service. The day it is made available (`_day`) plays no role: there
    is no sell-off date. Lawful placing under the Directive is read from
    `compliesWithDirective`. -/
def LegacyDevice.mayMakeAvailable (l : LegacyDevice) (placed _day : Date) : Bool :=
  (decide (placed < applies) && l.compliesWithDirective) || l.mayPlaceOnMarket placed

/-! ## Art. 112: repeal -/

/-- Art. 112: Directive 98/79/EC is repealed from 26 May 2022, save the provisions kept until
    the Eudamed date of Art. 113(3)(f). -/
def directiveRepealed : Date := applies

/-- Art. 112: Decision 2010/227/EU is repealed from the later of 26 May 2022 and the date of
    Art. 113(3)(f), once that date is known. Since each electronic system now has its own date,
    which one counts is not settled by the text; `notice` is the one the user takes. -/
def decision2010_227Repealed (notice : Option Date) : Option Date :=
  (eudamedFrom notice).map (later applies)

/-! ## Theorems: Art. 110 -/

/-- Art. 110(3a) and (3b): no legacy device may be placed on the market after 2029. -/
theorem endDate_le_2029 (l : LegacyDevice) (e : Date) (h : l.endDate = some e) : e ≤ end2029 := by
  unfold LegacyDevice.endDate at h
  split at h
  · next c =>
    split at h
    · simp only [Option.some.injEq] at h
      subst h
      unfold earlier
      split
      · next hle => exact Nat.le_trans hle (by decide)
      · decide
    · simp at h
  · next d =>
    split at h
    · simp only [Option.some.injEq] at h
      subst h
      cases l.cls <;> decide
    · simp at h

/-- Art. 110(3b): higher classes leave the market earlier. -/
theorem selfDeclaredEnd_antitone :
    selfDeclaredEnd .D ≤ selfDeclaredEnd .C ∧ selfDeclaredEnd .C ≤ selfDeclaredEnd .B ∧
      selfDeclaredEnd .B = selfDeclaredEnd .A := by
  decide

/-- Art. 110(3b): a non-sterile class A device needs no notified body and is never a
    self-declared legacy device: it had to comply from 26 May 2022. -/
theorem classA_not_legacy (l : LegacyDevice) (d : Date) (hb : l.basis = .selfDeclared d)
    (hc : l.cls = .A) (hs : l.sterile = false) : l.endDate = none := by
  simp [LegacyDevice.endDate, hb, LegacyDevice.needsNotifiedBody, hc, hs]

/-- Nothing may be placed on the market after the end date. -/
theorem not_after_end (l : LegacyDevice) (e d : Date) (he : l.endDate = some e) (hd : e < d) :
    l.mayPlaceOnMarket d = false := by
  have : ¬ d ≤ e := fun h => by
    have a : d.toDays ≤ e.toDays := h
    have b : e.toDays < d.toDays := hd
    omega
  simp [LegacyDevice.mayPlaceOnMarket, he, this]

/-- Art. 110(3c)(e) and (f): the deadlines for the written agreement fall four months after
    those for the application. -/
theorem agreement_after_application (l : LegacyDevice) :
    l.agreementDeadline = l.applicationDeadline.addMonths 4 := by
  unfold LegacyDevice.applicationDeadline LegacyDevice.agreementDeadline
  split <;> decide

/-- Art. 110(2): an Annex VI certificate issued before 25 May 2017 is valid until
    26 May 2025 at the latest. -/
theorem annexVI_void (c : Certificate) (hi : c.issued < certificatesFrom) (ha : c.annexVI = true)
    (hw : c.withdrawn = none) : c.validUntil ≤ annexVILastDay := by
  simp only [Certificate.validUntil, hw, Certificate.unwithdrawnUntil, hi, ite_true, ha, earlier]
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 110(2): the extension never shortens a certificate. -/
theorem expiry_le_validUntil (c : Certificate) (h : c.annexVI = false) (hw : c.withdrawn = none) :
    c.expiry ≤ c.validUntil := by
  unfold Certificate.validUntil Certificate.unwithdrawnUntil later
  simp only [h, hw]
  repeat' split
  all_goals first
    | exact Nat.le_refl _
    | assumption
    | (show c.expiry.toDays ≤ end2027.toDays; omega)
    | simp_all

end EuLaw.MDR.IVDR
