/-!
# Regulation (EU) 2017/745 (MDR): classification of medical devices, Art. 51 and Annex VIII

Source: OJ L 117, 5.5.2017, p. 1, consolidated version 02017R0745-20261109 (9 November 2026),
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/02017R0745-20261109>),
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02017R0745-20261109>. Annex VIII has
not been amended since 2017: none of the amending acts (Regulations 2020/561, 2023/607, 2024/1860,
2025/2457, Delegated Regulations 2023/502, 2023/2197, 2025/1920, 2026/1359, 2026/1451) touches it.

Pending proposal, not modelled: the Commission's targeted revision COM(2025) 1023 of
16 December 2025 (procedure 2025/0404(COD)) would amend Annex VIII: reusable surgical
instruments in class I "regardless of the body part" (Rules 6 and 7), well-established
components excepted from the class III indents for joint and spinal implants (Rule 8), accessories
of active implantables no longer class III under Rule 8, blood bags IIb "by derogation from any
other rule" (Rule 2), and a new Rule 11 (software in class I by default, III/IIb/IIa by the
severity of the situation and whether it drives or informs clinical management). On
10 December 2026 the proposal is not adopted: the Parliament's committee voted on 3 December 2026
(report A10-0326/2026), the plenary vote is scheduled for 16 December 2026, and no Council general
approach has been reported (the Cyprus Presidency progress report of 5 June 2026 said more work
was needed). Source: Legislative Observatory, procedure 2025/0404(COD).

Guidance used for the tests: MDCG 2021-24 Rev.1, Guidance on classification of medical devices
(April 2026), <https://health.ec.europa.eu/document/download/cbb19821-a517-4e13-bf87-fdc6ddd1782e_en>
(not legally binding).

## Structure

* Chapter I definitions: duration of use (Section 1, `Duration.ofMinutes`), invasiveness
  (Section 2 and Art. 2(5) and (6), `Invasiveness`), reusable surgical instrument (Section 2.3),
  central circulatory and nervous systems (Sections 2.6, 2.7) are inputs, as Boolean facts.
* Chapter II, Section 3.5: if several rules, or several sub-rules within a rule, apply, the
  strictest one resulting in the higher class applies. Each rule returns `none` when it does not
  apply and `some c` otherwise; `classify` is the maximum (`classify_ge`, `classify_le`,
  `classify_attained`).
* Chapter III, Rules 1 to 22: one function each.

## Assumptions

* Every condition of a rule that is a matter of intended purpose or of fact ("potentially
  hazardous", "biological effect", "vital physiological parameters") is an input: the model only
  combines the facts, as the manufacturer's (or notified body's) qualification of them.
* Within a rule whose first sentence gives a default class "unless" one of several indents
  applies (Rules 6, 7, 8), the default applies only if no indent applies, and among the indents
  the strictest applies (Section 3.5). So an indent can lower the class below the default: a
  reusable surgical instrument is class I under Rule 6 instead of IIa
  (`reusable_lowers_rule6`). This is why `classify` is not monotone in every fact; it is monotone
  in the facts of the special rules 14 to 22 (`ancillaryMedicinal_never_lowers` and others).
* Rule 1 ("unless one of the rules set out hereinafter applies") and Rule 13 ("all other active
  devices") give class I; since class I is the lowest class, applying them together with another
  rule changes nothing under Section 3.5, so they are applied unconditionally to non-invasive and
  active devices respectively.
* Rule 4 applies when `woundContact` is set: for an invasive device, set it only for contact with
  injured mucous membrane (last sentence of Rule 4).
* Section 3.3: software driving a device takes the class of that device; this model classifies
  the software in its own right (Rule 11), which is the case of independent software.
* Implantable devices are classified under Rule 8 whatever the duration field says (by
  Art. 2(5), they are intended to remain in the body for at least 30 days or to be totally
  introduced).
* Rule 15 "long term invasive" is read as: invasive (through an orifice or surgically) and long
  term.

Not modelled: Section 3.4 (most critical specified use), Section 3.6 continuous use (the input is
the duration after applying it), Section 3.7 (direct diagnosis), Art. 51(2) to (6) (disputes,
reclassification by implementing act), products without a medical purpose (Annex XVI), in vitro
diagnostic devices (Regulation (EU) 2017/746).
-/

namespace EuLaw.MDR

/-! ## Classes -/

/-- Art. 51(1): classes I, IIa, IIb and III, in increasing order of risk. -/
inductive DeviceClass where
  | I | IIa | IIb | III
  deriving DecidableEq, Repr

namespace DeviceClass

/-- Rank: 0, 1, 2, 3. -/
def rank : DeviceClass → Nat
  | I => 0
  | IIa => 1
  | IIb => 2
  | III => 3

instance : LE DeviceClass := ⟨fun a b => a.rank ≤ b.rank⟩
instance : LT DeviceClass := ⟨fun a b => a.rank < b.rank⟩
instance (a b : DeviceClass) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))
instance (a b : DeviceClass) : Decidable (a < b) := inferInstanceAs (Decidable (a.rank < b.rank))

/-- The higher of two classes (Annex VIII, Section 3.5). -/
def max (a b : DeviceClass) : DeviceClass := if a.rank ≤ b.rank then b else a

theorem rank_le_three (c : DeviceClass) : c.rank ≤ 3 := by cases c <;> decide

theorem rank_inj {a b : DeviceClass} (h : a.rank = b.rank) : a = b := by
  cases a <;> cases b <;> simp_all [rank]

theorem le_refl (a : DeviceClass) : a ≤ a := Nat.le_refl a.rank

theorem le_trans {a b c : DeviceClass} (h₁ : a ≤ b) (h₂ : b ≤ c) : a ≤ c := Nat.le_trans h₁ h₂

theorem le_antisymm {a b : DeviceClass} (h₁ : a ≤ b) (h₂ : b ≤ a) : a = b :=
  rank_inj (Nat.le_antisymm h₁ h₂)

theorem I_le (a : DeviceClass) : I ≤ a := Nat.zero_le _

theorem le_III (a : DeviceClass) : a ≤ III := rank_le_three a

theorem eq_III_of_le {a : DeviceClass} (h : III ≤ a) : a = III := le_antisymm (le_III a) h

theorem le_max_left (a b : DeviceClass) : a ≤ max a b := by
  unfold max; split
  · assumption
  · exact Nat.le_refl _

theorem le_max_right (a b : DeviceClass) : b ≤ max a b := by
  unfold max; split
  · exact Nat.le_refl _
  · show b.rank ≤ a.rank; omega

theorem max_le {a b c : DeviceClass} (h₁ : a ≤ c) (h₂ : b ≤ c) : max a b ≤ c := by
  unfold max; split <;> assumption

theorem max_eq_or (a b : DeviceClass) : max a b = a ∨ max a b = b := by
  unfold max; split <;> simp

end DeviceClass

open DeviceClass

/-! ## Chapter I: definitions -/

/-- Section 1: duration of continuous use (Section 3.6). -/
inductive Duration where
  /-- Section 1.1: normally intended for continuous use for less than 60 minutes. -/
  | transient
  /-- Section 1.2: between 60 minutes and 30 days. -/
  | shortTerm
  /-- Section 1.3: more than 30 days. -/
  | longTerm
  deriving DecidableEq, Repr

/-- Section 1, from the intended continuous use in minutes. Exactly 60 minutes and exactly
    30 days are short term ("between", and "less than" / "more than" at the ends). -/
def Duration.ofMinutes (m : Nat) : Duration :=
  if m < 60 then .transient else if m ≤ 30 * 1440 then .shortTerm else .longTerm

/-- Invasiveness (Art. 2(5), (6) and Annex VIII Section 2). -/
inductive Invasiveness where
  /-- Not invasive: does not penetrate inside the body. -/
  | nonInvasive
  /-- Invasive with respect to a body orifice (Section 2.1, including a stoma), other than
      surgically invasive. -/
  | bodyOrifice
  /-- Surgically invasive (Section 2.2), not implantable. -/
  | surgical
  /-- Implantable (Art. 2(5)). -/
  | implantable
  deriving DecidableEq, Repr

/-- Rule 4: principal intended purpose of a device in contact with injured skin or mucous
    membrane. -/
inductive WoundPurpose where
  /-- Mechanical barrier, compression or absorption of exudates: class I. -/
  | barrierCompressionAbsorption
  /-- Principally for injuries that have breached the dermis or mucous membrane and can only
      heal by secondary intent: class IIb. -/
  | breachedDermisSecondaryIntent
  /-- Principally to manage the micro-environment of injured skin or mucous membrane: IIa. -/
  | microEnvironment
  /-- All other cases: IIa. -/
  | other
  deriving DecidableEq, Repr

/-- Rule 11: impact of the decisions taken with the information provided by the software. -/
inductive DecisionImpact where
  /-- Neither of the two indents: class IIa. -/
  | other
  /-- May cause a serious deterioration of a person's state of health or a surgical
      intervention: class IIb. -/
  | seriousDeterioration
  /-- May cause death or an irreversible deterioration of a person's state of health: III. -/
  | deathOrIrreversible
  deriving DecidableEq, Repr

/-- Rule 11: what the software is intended to do. -/
inductive SoftwareFunction where
  /-- Provides information used to take decisions with diagnosis or therapeutic purposes. -/
  | decisions (impact : DecisionImpact)
  /-- Monitors physiological processes; `vitalImmediateDanger`: monitoring of vital
      physiological parameters whose variations could result in immediate danger. -/
  | monitoring (vitalImmediateDanger : Bool)
  /-- All other software. -/
  | other
  deriving DecidableEq, Repr

/-- Rule 18: origin of the non-viable tissues or cells. -/
inductive TissueOrigin where
  | human | animal
  deriving DecidableEq, Repr

/-- Rule 19: potential for internal exposure to the nanomaterial. -/
inductive NanoExposure where
  | highOrMedium | low | negligible
  deriving DecidableEq, Repr

/-- Rule 21: substance-based devices introduced via a body orifice or applied to the skin. -/
inductive SubstanceAction where
  /-- They or their metabolites are systemically absorbed to achieve the intended purpose: III. -/
  | systemic
  /-- Achieve their purpose in the stomach or lower gastrointestinal tract and they or their
      metabolites are systemically absorbed: III. -/
  | gastrointestinalSystemic
  /-- Applied to the skin, or in the nasal or oral cavity as far as the pharynx, and achieve their
      purpose there: IIa. -/
  | skinOrNasalOralCavity
  /-- All other cases: IIb. -/
  | other
  deriving DecidableEq, Repr

/-- A device, described by its intended purpose. Every field is a fact; the defaults describe a
    non-invasive, non-active device with none of the special characteristics. -/
structure Device where
  invasiveness : Invasiveness := .nonInvasive
  duration : Duration := .transient
  /-- Active device (Art. 2(4)), including software. -/
  active : Bool := false
  /-- Rule 2: non-invasive, for channelling or storing blood, body liquids, cells or tissues,
      liquids or gases for eventual infusion, administration or introduction into the body. -/
  channelsForAdministration : Bool := false
  /-- Rule 2, first indent: may be connected to a class IIa, IIb or III active device. -/
  connectableToActiveIIaOrHigher : Bool := false
  /-- Rule 2, second indent: channelling or storing blood or other body liquids, or storing
      organs, parts of organs or body cells and tissues. -/
  bloodOrTissueStorage : Bool := false
  /-- Rule 2: a blood bag (class IIb). -/
  bloodBag : Bool := false
  /-- Rule 3: modifies the biological or chemical composition of tissues, cells, blood, body
      liquids or other liquids for implantation or administration. -/
  modifiesComposition : Bool := false
  /-- Rule 3: the treatment is filtration, centrifugation or exchange of gas or heat. -/
  filtrationOrExchange : Bool := false
  /-- Rule 3, second paragraph: a substance used in vitro in direct contact with human cells,
      tissues or organs taken from the body, or with embryos before implantation. -/
  inVitroContactCellsOrEmbryos : Bool := false
  /-- Rule 4: in contact with injured skin or mucous membrane, with this principal purpose. -/
  woundContact : Option WoundPurpose := none
  /-- Rule 5: used in the oral cavity as far as the pharynx, an ear canal up to the ear drum or
      the nasal cavity. -/
  oralNasalOrEarCanal : Bool := false
  /-- Rule 5: liable to be absorbed by the mucous membrane. -/
  absorbedByMucosa : Bool := false
  /-- Rule 5: class of the active device the device is intended to be connected to, if any. -/
  connectedActiveClass : Option DeviceClass := none
  /-- Rules 6, 7: intended specifically to control, diagnose, monitor or correct a defect of the
      heart or of the central circulatory system through direct contact. -/
  heartDefectDirectContact : Bool := false
  /-- Rules 6, 7, 8: direct contact with the heart, the central circulatory system (Section 2.6)
      or the central nervous system (Section 2.7). -/
  heartCirculatoryNervousContact : Bool := false
  /-- Rule 6: a reusable surgical instrument (Section 2.3). -/
  reusableSurgicalInstrument : Bool := false
  /-- Rules 6, 7: supplies energy in the form of ionising radiation. -/
  ionisingRadiation : Bool := false
  /-- Rules 6, 7, 8: has a biological effect or is wholly or mainly absorbed. -/
  biologicalEffectOrAbsorbed : Bool := false
  /-- Rules 6, 7, 8: intended to administer medicinal products. -/
  administersMedicinal : Bool := false
  /-- Rule 6: the administration by a delivery system is potentially hazardous. -/
  hazardousAdministration : Bool := false
  /-- Rules 7, 8: intended to undergo chemical change in the body. -/
  chemicalChange : Bool := false
  /-- Rules 7, 8: placed in the teeth. -/
  placedInTeeth : Bool := false
  /-- Rule 8: an active implantable device or its accessory. -/
  activeImplantableOrAccessory : Bool := false
  /-- Rule 8: a breast implant or surgical mesh. -/
  breastImplantOrMesh : Bool := false
  /-- Rule 8: a total or partial joint replacement. -/
  jointReplacement : Bool := false
  /-- Rule 8: a spinal disc replacement or implantable device in contact with the spinal
      column. -/
  spinal : Bool := false
  /-- Rule 8: an (ancillary) component such as a screw, wedge, plate or instrument. -/
  ancillaryComponent : Bool := false
  /-- Rule 9: active therapeutic device intended to administer or exchange energy. -/
  administersEnergy : Bool := false
  /-- Rule 9: may do so in a potentially hazardous way. -/
  hazardousEnergy : Bool := false
  /-- Rule 9: controls, monitors or directly influences an active therapeutic class IIb
      device. -/
  controlsTherapeuticIIb : Bool := false
  /-- Rule 9: emits ionising radiation for therapeutic purposes (or controls such devices). -/
  therapeuticIonising : Bool := false
  /-- Rule 9: controls, monitors or directly influences an active implantable device. -/
  controlsActiveImplantable : Bool := false
  /-- Rule 10: active diagnostic device supplying energy absorbed by the body. -/
  diagnosticEnergy : Bool := false
  /-- Rule 10: the energy only illuminates the patient's body in the visible spectrum. -/
  visibleIllumination : Bool := false
  /-- Rule 10: images in vivo distribution of radiopharmaceuticals. -/
  radiopharmaceuticalImaging : Bool := false
  /-- Rule 10: allows direct diagnosis or monitoring of vital physiological processes. -/
  vitalDiagnosisOrMonitoring : Bool := false
  /-- Rule 10: vital parameters whose variations could result in immediate danger, or diagnosis
      where the patient is in immediate danger. -/
  immediateDanger : Bool := false
  /-- Rule 10, second paragraph: emits ionising radiation for diagnostic or therapeutic
      radiology (or controls such devices). -/
  radiologyIonising : Bool := false
  /-- Rule 11: the device is software with this function. -/
  software : Option SoftwareFunction := none
  /-- Rule 12: active device to administer and/or remove medicinal products, body liquids or
      other substances. -/
  administersOrRemovesSubstances : Bool := false
  /-- Rule 12: in a potentially hazardous manner. -/
  hazardousSubstanceDelivery : Bool := false
  /-- Rule 12 (and Art. 54(1)(b)): the substance is a medicinal product. -/
  substanceIsMedicinalProduct : Bool := false
  /-- Rule 14: incorporates as an integral part a medicinal substance with ancillary action. -/
  ancillaryMedicinalSubstance : Bool := false
  /-- Rule 15: used for contraception or prevention of sexually transmitted diseases. -/
  contraceptionOrSTI : Bool := false
  /-- Rule 16: for disinfecting, cleaning, rinsing or hydrating contact lenses. -/
  contactLensCare : Bool := false
  /-- Rule 16: for disinfecting or sterilising medical devices. -/
  disinfectsDevices : Bool := false
  /-- Rule 16: a disinfecting solution or washer-disinfector for invasive devices, as the end
      point of processing. -/
  invasiveEndPointDisinfection : Bool := false
  /-- Rule 17: specifically for recording diagnostic X-ray images. -/
  xRayImageRecording : Bool := false
  /-- Rule 18: manufactured utilising non-viable tissues or cells, or their derivatives. -/
  nonViableTissue : Option TissueOrigin := none
  /-- Rule 18: intended to come into contact with intact skin only. -/
  intactSkinOnly : Bool := false
  /-- Rule 19: incorporates or consists of nanomaterial. -/
  nanomaterial : Option NanoExposure := none
  /-- Rule 20: administers medicinal products by inhalation (orifice-invasive). -/
  inhalation : Bool := false
  /-- Rule 20: essential impact on efficacy and safety of the medicinal product, or treats
      life-threatening conditions. -/
  inhalationCritical : Bool := false
  /-- Rule 21: composed of substances absorbed by or locally dispersed in the body. -/
  substanceBased : Option SubstanceAction := none
  /-- Rule 22: active therapeutic device with an integrated diagnostic function that
      significantly determines patient management (closed loop systems, AEDs). -/
  closedLoop : Bool := false
  /-- Art. 52(7): placed on the market in sterile condition. -/
  sterile : Bool := false
  /-- Art. 52(7): has a measuring function. -/
  measuring : Bool := false
  deriving DecidableEq, Repr

/-! ## Rules -/

/-- Maximum of a list of classes, class I if empty (Section 3.5). -/
def maxList : List DeviceClass → DeviceClass
  | [] => .I
  | c :: cs => DeviceClass.max c (maxList cs)

/-- A rule whose first sentence gives `base` "unless" one of the `indents` applies: the strictest
    applicable indent (Section 3.5), or `base` if none applies. -/
def unlessIndents (base : DeviceClass) (indents : List (Bool × DeviceClass)) : DeviceClass :=
  match indents.filter (·.1) with
  | [] => base
  | l => maxList (l.map (·.2))

/-- The strictest of the applicable sub-rules, `none` if none applies. -/
def subRules (l : List (Bool × DeviceClass)) : Option DeviceClass :=
  match l.filter (·.1) with
  | [] => none
  | l => some (maxList (l.map (·.2)))

/-- Rule 1: all non-invasive devices are class I (unless another rule applies: Section 3.5). -/
def rule1 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .nonInvasive then some .I else none

/-- Rule 2: non-invasive devices for channelling or storing for eventual administration. -/
def rule2 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .nonInvasive ∧ d.channelsForAdministration then
    some (if d.bloodBag then .IIb
      else if d.connectableToActiveIIaOrHigher || d.bloodOrTissueStorage then .IIa else .I)
  else none

/-- Rule 3: non-invasive devices modifying the composition of tissues, blood or liquids; in vitro
    substances for cells, tissues, organs or embryos. -/
def rule3 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .nonInvasive then
    subRules [(d.modifiesComposition && !d.filtrationOrExchange, .IIb),
              (d.modifiesComposition && d.filtrationOrExchange, .IIa),
              (d.inVitroContactCellsOrEmbryos, .III)]
  else none

/-- Rule 4: devices in contact with injured skin or mucous membrane. -/
def rule4 (d : Device) : Option DeviceClass :=
  d.woundContact.map fun
    | .barrierCompressionAbsorption => .I
    | .breachedDermisSecondaryIntent => .IIb
    | .microEnvironment => .IIa
    | .other => .IIa

/-- Rule 5: invasive devices with respect to body orifices, other than surgically invasive. -/
def rule5 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .bodyOrifice then
    match d.connectedActiveClass with
    | some c => if DeviceClass.IIa ≤ c then some .IIa else none
    | none => none
    |>.orElse fun _ => some <|
      match d.duration with
      | .transient => .I
      | .shortTerm => if d.oralNasalOrEarCanal then .I else .IIa
      | .longTerm => if d.oralNasalOrEarCanal && !d.absorbedByMucosa then .IIa else .IIb
  else none

/-- Rule 6: surgically invasive devices for transient use. -/
def rule6 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .surgical ∧ d.duration = .transient then
    some <| unlessIndents .IIa
      [(d.heartDefectDirectContact, .III),
       (d.reusableSurgicalInstrument, .I),
       (d.heartCirculatoryNervousContact, .III),
       (d.ionisingRadiation, .IIb),
       (d.biologicalEffectOrAbsorbed, .IIb),
       (d.administersMedicinal && d.hazardousAdministration, .IIb)]
  else none

/-- Rule 7: surgically invasive devices for short-term use. -/
def rule7 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .surgical ∧ d.duration = .shortTerm then
    some <| unlessIndents .IIa
      [(d.heartDefectDirectContact, .III),
       (d.heartCirculatoryNervousContact, .III),
       (d.ionisingRadiation, .IIb),
       (d.biologicalEffectOrAbsorbed, .III),
       (d.chemicalChange && !d.placedInTeeth, .IIb),
       (d.administersMedicinal, .IIb)]
  else none

/-- Rule 8: implantable devices and long-term surgically invasive devices. -/
def rule8 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .implantable ∨ (d.invasiveness = .surgical ∧ d.duration = .longTerm) then
    some <| unlessIndents .IIb
      [(d.placedInTeeth, .IIa),
       (d.heartCirculatoryNervousContact, .III),
       (d.biologicalEffectOrAbsorbed, .III),
       (d.chemicalChange && !d.placedInTeeth, .III),
       (d.administersMedicinal, .III),
       (d.activeImplantableOrAccessory, .III),
       (d.breastImplantOrMesh, .III),
       (d.jointReplacement && !d.ancillaryComponent, .III),
       (d.spinal && !d.ancillaryComponent, .III)]
  else none

/-- Rule 9: active therapeutic devices administering or exchanging energy, and devices
    controlling them. -/
def rule9 (d : Device) : Option DeviceClass :=
  if d.active then
    subRules [(d.administersEnergy && !d.hazardousEnergy, .IIa),
              (d.administersEnergy && d.hazardousEnergy, .IIb),
              (d.controlsTherapeuticIIb, .IIb),
              (d.therapeuticIonising, .IIb),
              (d.controlsActiveImplantable, .III)]
  else none

/-- Rule 10: active devices for diagnosis and monitoring. -/
def rule10 (d : Device) : Option DeviceClass :=
  if d.active then
    subRules [(d.diagnosticEnergy && d.visibleIllumination, .I),
              (d.diagnosticEnergy && !d.visibleIllumination, .IIa),
              (d.radiopharmaceuticalImaging, .IIa),
              (d.vitalDiagnosisOrMonitoring && !d.immediateDanger, .IIa),
              (d.vitalDiagnosisOrMonitoring && d.immediateDanger, .IIb),
              (d.radiologyIonising, .IIb)]
  else none

/-- Rule 11: class of software by function. -/
def softwareClass : SoftwareFunction → DeviceClass
  | .decisions .other => .IIa
  | .decisions .seriousDeterioration => .IIb
  | .decisions .deathOrIrreversible => .III
  | .monitoring false => .IIa
  | .monitoring true => .IIb
  | .other => .I

/-- Rule 11: software. -/
def rule11 (d : Device) : Option DeviceClass := d.software.map softwareClass

/-- Rule 12: active devices administering and/or removing substances. -/
def rule12 (d : Device) : Option DeviceClass :=
  if d.active ∧ d.administersOrRemovesSubstances then
    some (if d.hazardousSubstanceDelivery then .IIb else .IIa)
  else none

/-- Rule 13: all other active devices are class I. -/
def rule13 (d : Device) : Option DeviceClass := if d.active then some .I else none

/-- Rule 14: devices incorporating a medicinal substance with ancillary action: class III. -/
def rule14 (d : Device) : Option DeviceClass :=
  if d.ancillaryMedicinalSubstance then some .III else none

/-- Rule 15 "long term invasive": invasive and long term. -/
def Device.longTermInvasive (d : Device) : Bool :=
  d.invasiveness != .nonInvasive && d.duration == .longTerm

/-- Rule 15: contraception or prevention of sexually transmitted diseases: IIb, or III if
    implantable or long term invasive. -/
def rule15 (d : Device) : Option DeviceClass :=
  if d.contraceptionOrSTI then
    some (if d.invasiveness = .implantable ∨ d.longTermInvasive then .III else .IIb)
  else none

/-- Rule 16: contact lens care (IIb); disinfecting or sterilising devices (IIa, or IIb for
    end-point disinfection of invasive devices). -/
def rule16 (d : Device) : Option DeviceClass :=
  subRules [(d.contactLensCare, .IIb),
            (d.disinfectsDevices && !d.invasiveEndPointDisinfection, .IIa),
            (d.disinfectsDevices && d.invasiveEndPointDisinfection, .IIb)]

/-- Rule 17: recording of diagnostic X-ray images: IIa. -/
def rule17 (d : Device) : Option DeviceClass := if d.xRayImageRecording then some .IIa else none

/-- Rule 18: non-viable tissues or cells: III, except animal tissue for intact skin only. -/
def rule18 (d : Device) : Option DeviceClass :=
  match d.nonViableTissue with
  | some .human => some .III
  | some .animal => if d.intactSkinOnly then none else some .III
  | none => none

/-- Rule 19: nanomaterial, by potential for internal exposure. -/
def rule19 (d : Device) : Option DeviceClass :=
  d.nanomaterial.map fun
    | .highOrMedium => .III
    | .low => .IIb
    | .negligible => .IIa

/-- Rule 20: orifice-invasive devices administering medicinal products by inhalation. -/
def rule20 (d : Device) : Option DeviceClass :=
  if d.invasiveness = .bodyOrifice ∧ d.inhalation then
    some (if d.inhalationCritical then .IIb else .IIa)
  else none

/-- Rule 21: substance-based devices. -/
def rule21 (d : Device) : Option DeviceClass :=
  d.substanceBased.map fun
    | .systemic => .III
    | .gastrointestinalSystemic => .III
    | .skinOrNasalOralCavity => .IIa
    | .other => .IIb

/-- Rule 22: active therapeutic devices with an integrated diagnostic function significantly
    determining patient management: III. -/
def rule22 (d : Device) : Option DeviceClass :=
  if d.active ∧ d.closedLoop then some .III else none

/-- The results of Rules 1 to 22, in order (`none`: the rule does not apply). -/
def ruleResults (d : Device) : List (Option DeviceClass) :=
  [rule1 d, rule2 d, rule3 d, rule4 d, rule5 d, rule6 d, rule7 d, rule8 d, rule9 d, rule10 d,
   rule11 d, rule12 d, rule13 d, rule14 d, rule15 d, rule16 d, rule17 d, rule18 d, rule19 d,
   rule20 d, rule21 d, rule22 d]

/-- Maximum of the results of the rules that apply, class I if none applies. -/
def maxOpt : List (Option DeviceClass) → DeviceClass
  | [] => .I
  | none :: l => maxOpt l
  | some c :: l => DeviceClass.max c (maxOpt l)

/-- Art. 51(1) and Annex VIII Section 3.5: the class of a device is the highest class given by
    the applicable rules. -/
def classify (d : Device) : DeviceClass := maxOpt (ruleResults d)

/-- Art. 52(7): the special aspects of a class I device that call for a notified body. -/
inductive SpecialAspect where
  /-- Class Is: placed on the market in sterile condition. -/
  | sterile
  /-- Class Im: measuring function. -/
  | measuring
  /-- Class Ir: reusable surgical instrument. -/
  | reusableSurgical
  deriving DecidableEq, Repr

/-- The class I subtypes (Is, Im, Ir) of a device; empty unless the device is class I. -/
def specialAspects (d : Device) : List SpecialAspect :=
  if classify d = .I then
    (if d.sterile then [.sterile] else []) ++ (if d.measuring then [.measuring] else []) ++
      (if d.reusableSurgicalInstrument then [.reusableSurgical] else [])
  else []

/-! ## Theorems: the class is the maximum over the applicable rules -/

theorem maxOpt_ge {l : List (Option DeviceClass)} {c : DeviceClass} (h : some c ∈ l) :
    c ≤ maxOpt l := by
  induction l with
  | nil => cases h
  | cons o l ih =>
    cases o with
    | none =>
      simp only [maxOpt]
      exact ih (by simpa using h)
    | some a =>
      simp only [maxOpt]
      rcases List.mem_cons.mp h with h | h
      · cases h; exact le_max_left _ _
      · exact DeviceClass.le_trans (ih h) (le_max_right _ _)

theorem maxOpt_le {l : List (Option DeviceClass)} {b : DeviceClass}
    (h : ∀ c, some c ∈ l → c ≤ b) : maxOpt l ≤ b := by
  induction l with
  | nil => exact I_le b
  | cons o l ih =>
    cases o with
    | none => exact ih (fun c hc => h c (List.mem_cons_of_mem _ hc))
    | some a =>
      exact max_le (h a (List.mem_cons_self ..)) (ih (fun c hc => h c (List.mem_cons_of_mem _ hc)))

theorem maxOpt_attained (l : List (Option DeviceClass)) : maxOpt l = .I ∨ some (maxOpt l) ∈ l := by
  induction l with
  | nil => exact Or.inl rfl
  | cons o l ih =>
    cases o with
    | none =>
      rcases ih with h | h
      · exact Or.inl h
      · exact Or.inr (List.mem_cons_of_mem _ h)
    | some a =>
      simp only [maxOpt]
      rcases max_eq_or a (maxOpt l) with h | h
      · rw [h]; exact Or.inr (List.mem_cons_self ..)
      · rw [h]
        rcases ih with h' | h'
        · exact Or.inl h'
        · exact Or.inr (List.mem_cons_of_mem _ h')

/-- Every applicable rule gives a class at most the device's class... -/
theorem classify_ge {d : Device} {c : DeviceClass} (h : some c ∈ ruleResults d) :
    c ≤ classify d := maxOpt_ge h

/-- ...the device's class is the least such bound... -/
theorem classify_le {d : Device} {b : DeviceClass} (h : ∀ c, some c ∈ ruleResults d → c ≤ b) :
    classify d ≤ b := maxOpt_le h

/-- ...and it is the class given by one of the applicable rules (or class I). -/
theorem classify_attained (d : Device) :
    classify d = .I ∨ some (classify d) ∈ ruleResults d := maxOpt_attained _

/-- If every rule result for `d` is matched by an equal or higher rule result for `d'`, then `d'`
    is in an equal or higher class. -/
theorem classify_mono {d d' : Device}
    (h : ∀ c, some c ∈ ruleResults d → ∃ c', some c' ∈ ruleResults d' ∧ c ≤ c') :
    classify d ≤ classify d' :=
  classify_le fun c hc =>
    let ⟨_, hm, hle⟩ := h c hc
    DeviceClass.le_trans hle (classify_ge hm)

/-- A rule that gives class III makes the device class III. -/
theorem classify_eq_III {d : Device} (h : some .III ∈ ruleResults d) : classify d = .III :=
  eq_III_of_le (classify_ge h)

/-- Comparison of rule results: `none` (rule not applicable) is below everything. -/
def OptLe : Option DeviceClass → Option DeviceClass → Prop
  | none, _ => True
  | some _, none => False
  | some a, some b => a ≤ b

theorem OptLe.refl (o : Option DeviceClass) : OptLe o o := by
  cases o
  · trivial
  · exact DeviceClass.le_refl _

/-- Pointwise comparison of two lists of rule results. -/
inductive Pointwise : List (Option DeviceClass) → List (Option DeviceClass) → Prop
  | nil : Pointwise [] []
  | cons {a b l l'} : OptLe a b → Pointwise l l' → Pointwise (a :: l) (b :: l')

theorem Pointwise.refl : ∀ l, Pointwise l l
  | [] => .nil
  | a :: l => .cons (OptLe.refl a) (Pointwise.refl l)

theorem maxOpt_mono {l l' : List (Option DeviceClass)} (h : Pointwise l l') :
    maxOpt l ≤ maxOpt l' := by
  induction h with
  | nil => exact DeviceClass.le_refl _
  | @cons a b l l' hab _ ih =>
    cases a with
    | none =>
      cases b with
      | none => exact ih
      | some b => exact DeviceClass.le_trans ih (le_max_right _ _)
    | some a =>
      cases b with
      | none => exact absurd hab id
      | some b =>
        exact max_le (DeviceClass.le_trans hab (le_max_left _ _))
          (DeviceClass.le_trans ih (le_max_right _ _))

/-- Rule by rule, a higher (or newly applicable) result never gives a lower class. -/
theorem classify_mono_pointwise {d d' : Device}
    (h : Pointwise (ruleResults d) (ruleResults d')) : classify d ≤ classify d' :=
  maxOpt_mono h

/-! ## Theorems: adding a characteristic of a special rule never lowers the class -/

/-- Rule results that differ only in the `k`-th rule. -/
private theorem pointwise_set :
    ∀ (l : List (Option DeviceClass)) (k : Nat) (a b : Option DeviceClass), OptLe a b →
      Pointwise (l.set k a) (l.set k b)
  | [], _, _, _, _ => .nil
  | _ :: l, 0, _, _, h => .cons h (Pointwise.refl l)
  | x :: l, k + 1, a, b, h => .cons (OptLe.refl x) (pointwise_set l k a b h)

/-- Rule 14: incorporating a medicinal substance with ancillary action never lowers the class. -/
theorem ancillaryMedicinal_never_lowers (d : Device) :
    classify d ≤ classify { d with ancillaryMedicinalSubstance := true } := by
  apply classify_mono_pointwise
  have h := pointwise_set (ruleResults d) 13 (rule14 d) (some .III)
    (by cases (rule14 d) <;> first | trivial | exact le_III _)
  have e1 : (ruleResults d).set 13 (rule14 d) = ruleResults d := rfl
  have e2 : (ruleResults d).set 13 (some .III) =
      ruleResults { d with ancillaryMedicinalSubstance := true } := by
    rfl
  rwa [e1, e2] at h

/-- Rule 15: being used for contraception or STI prevention never lowers the class. -/
theorem contraception_never_lowers (d : Device) :
    classify d ≤ classify { d with contraceptionOrSTI := true } := by
  apply classify_mono_pointwise
  have h := pointwise_set (ruleResults d) 14 (rule15 d)
    (rule15 { d with contraceptionOrSTI := true }) (by
      unfold rule15
      cases d.contraceptionOrSTI
      · trivial
      · exact OptLe.refl _)
  have e1 : (ruleResults d).set 14 (rule15 d) = ruleResults d := rfl
  have e2 : (ruleResults d).set 14 (rule15 { d with contraceptionOrSTI := true }) =
      ruleResults { d with contraceptionOrSTI := true } := by
    rfl
  rwa [e1, e2] at h

/-- Rule 22: a closed loop function never lowers the class. -/
theorem closedLoop_never_lowers (d : Device) :
    classify d ≤ classify { d with closedLoop := true } := by
  apply classify_mono_pointwise
  have h := pointwise_set (ruleResults d) 21 (rule22 d)
    (rule22 { d with closedLoop := true }) (by
      unfold rule22
      cases d.active <;> cases d.closedLoop <;> first | trivial | exact OptLe.refl _ | decide)
  have e1 : (ruleResults d).set 21 (rule22 d) = ruleResults d := rfl
  have e2 : (ruleResults d).set 21 (rule22 { d with closedLoop := true }) =
      ruleResults { d with closedLoop := true } := by
    rfl
  rwa [e1, e2] at h

/-- Rule 19: incorporating nanomaterial (when none was) never lowers the class. -/
theorem nanomaterial_never_lowers (d : Device) (hn : d.nanomaterial = none) (e : NanoExposure) :
    classify d ≤ classify { d with nanomaterial := some e } := by
  apply classify_mono_pointwise
  have h := pointwise_set (ruleResults d) 18 (rule19 d)
    (rule19 { d with nanomaterial := some e }) (by simp [rule19, hn, OptLe])
  have e1 : (ruleResults d).set 18 (rule19 d) = ruleResults d := rfl
  have e2 : (ruleResults d).set 18 (rule19 { d with nanomaterial := some e }) =
      ruleResults { d with nanomaterial := some e } := by
    rfl
  rwa [e1, e2] at h

/-! ## Theorems: classes fixed by a single rule -/

/-- Rule 14: any device incorporating a medicinal substance with ancillary action is class III. -/
theorem ancillaryMedicinal_classIII (d : Device) (h : d.ancillaryMedicinalSubstance = true) :
    classify d = .III :=
  classify_eq_III (by simp [ruleResults, rule14, h])

theorem maxList_ge {l : List DeviceClass} {c : DeviceClass} (h : c ∈ l) : c ≤ maxList l := by
  induction l with
  | nil => cases h
  | cons a l ih =>
    rcases List.mem_cons.mp h with h | h
    · cases h; exact le_max_left _ _
    · exact DeviceClass.le_trans (ih h) (le_max_right _ _)

/-- An applicable indent gives at least its class (Section 3.5). -/
theorem unlessIndents_ge {base c : DeviceClass} {indents : List (Bool × DeviceClass)}
    (h : (true, c) ∈ indents) : c ≤ unlessIndents base indents := by
  have hf : (true, c) ∈ indents.filter (·.1) := List.mem_filter.mpr ⟨h, rfl⟩
  unfold unlessIndents
  generalize indents.filter (·.1) = l at hf ⊢
  cases l with
  | nil => cases hf
  | cons x xs => exact maxList_ge (List.mem_map.mpr ⟨_, hf, rfl⟩)

/-- Rule 8: active implantable devices (and their accessories) are class III. -/
theorem activeImplantable_classIII (d : Device) (hi : d.invasiveness = .implantable)
    (h : d.activeImplantableOrAccessory = true) : classify d = .III := by
  apply eq_III_of_le
  have hm : rule8 d ∈ ruleResults d := by simp [ruleResults]
  simp only [rule8, hi, true_or, ite_true] at hm
  exact DeviceClass.le_trans (unlessIndents_ge (by simp [h])) (classify_ge hm)

/-- Rules 6, 7 and 8: every surgically invasive or implantable device intended for direct contact
    with the heart, the central circulatory system or the central nervous system is class III,
    whatever its duration of use. -/
theorem heartContact_classIII (d : Device)
    (hi : d.invasiveness = .surgical ∨ d.invasiveness = .implantable)
    (h : d.heartCirculatoryNervousContact = true) : classify d = .III := by
  apply eq_III_of_le
  rcases hi with hi | hi
  · cases hd : d.duration
    · have hm : rule6 d ∈ ruleResults d := by simp [ruleResults]
      simp only [rule6, hi, hd, and_self, ite_true] at hm
      exact DeviceClass.le_trans (unlessIndents_ge (by simp [h])) (classify_ge hm)
    · have hm : rule7 d ∈ ruleResults d := by simp [ruleResults]
      simp only [rule7, hi, hd, and_self, ite_true] at hm
      exact DeviceClass.le_trans (unlessIndents_ge (by simp [h])) (classify_ge hm)
    · have hm : rule8 d ∈ ruleResults d := by simp [ruleResults]
      simp only [rule8, hi, hd, and_self, or_true, ite_true] at hm
      exact DeviceClass.le_trans (unlessIndents_ge (by simp [h])) (classify_ge hm)
  · have hm : rule8 d ∈ ruleResults d := by simp [ruleResults]
    simp only [rule8, hi, true_or, ite_true] at hm
    exact DeviceClass.le_trans (unlessIndents_ge (by simp [h])) (classify_ge hm)

/-- Rule 22: closed loop systems and automated external defibrillators are class III. -/
theorem closedLoop_classIII (d : Device) (ha : d.active = true) (h : d.closedLoop = true) :
    classify d = .III :=
  classify_eq_III (by simp [ruleResults, rule22, ha, h])

/-- Rule 15: implantable or long term invasive contraceptives are class III, all others at least
    IIb. -/
theorem contraception_class (d : Device) (h : d.contraceptionOrSTI = true) :
    DeviceClass.IIb ≤ classify d ∧
      (d.invasiveness = .implantable ∨ d.longTermInvasive = true → classify d = .III) := by
  constructor
  · by_cases hc : d.invasiveness = .implantable ∨ d.longTermInvasive = true
    · exact DeviceClass.le_trans (by decide : DeviceClass.IIb ≤ .III)
        (classify_ge (by simp [ruleResults, rule15, h, hc]))
    · exact classify_ge (by simp [ruleResults, rule15, h, hc])
  · intro hc
    exact classify_eq_III (by simp [ruleResults, rule15, h, hc])

/-- Rule 11: software is at least in the class its function gives... -/
theorem software_ge (d : Device) (f : SoftwareFunction) (h : d.software = some f) :
    softwareClass f ≤ classify d :=
  classify_ge (by simp [ruleResults, rule11, h])

/-- Rule 11: software whose decisions may cause death or irreversible deterioration is class III. -/
theorem software_deathOrIrreversible_classIII (d : Device)
    (h : d.software = some (.decisions .deathOrIrreversible)) : classify d = .III :=
  eq_III_of_le (software_ge d _ h)

/-- Independent software (Section 3.3, second sentence) with no other characteristic. -/
def standaloneSoftware (f : SoftwareFunction) : Device := { active := true, software := some f }

/-- ...and independent software is exactly in that class: the Rule 11 table. -/
theorem standaloneSoftware_class (f : SoftwareFunction) :
    classify (standaloneSoftware f) = softwareClass f := by
  rcases f with (_ | _ | _) | (_ | _) | _ <;> rfl

/-- Every device is in one of the four classes, and a device with no rule beyond Rules 1 and 13
    is class I. -/
theorem plain_nonInvasive_classI : classify {} = .I := rfl

/-- Section 3.5 within Rule 6: the reusable surgical instrument indent replaces the default
    class IIa, so this characteristic lowers the class (I instead of IIa). -/
theorem reusable_lowers_rule6 :
    classify { invasiveness := .surgical, duration := .transient } = .IIa ∧
      classify { invasiveness := .surgical, duration := .transient,
                 reusableSurgicalInstrument := true } = .I := ⟨rfl, rfl⟩

/-! ## Tests

Each example cites the table of MDCG 2021-24 Rev.1 (April 2026) for the rule concerned. -/

-- Section 1: 59 minutes is transient, 60 minutes and 30 days are short term, 30 days and one
-- minute is long term.
#guard Duration.ofMinutes 59 == .transient
#guard Duration.ofMinutes 60 == .shortTerm
#guard Duration.ofMinutes (30 * 1440) == .shortTerm
#guard Duration.ofMinutes (30 * 1440 + 1) == .longTerm

/-- A knee brace (orthosis): non-invasive, immobilises a body part and applies force. Rule 1,
    class I (MDCG 2021-24, Rule 1: "devices used to immobilise body parts and/or to apply force
    or compression on them"). -/
def kneeBrace : Device := {}
#guard classify kneeBrace == .I
#guard specialAspects kneeBrace == []

/-- A compression bandage placed on the market sterile, used on injured skin for compression:
    Rule 4 first indent, class I; sterile, so class Is (Art. 52(7)(a)). -/
def sterileCompressionBandage : Device :=
  { woundContact := some .barrierCompressionAbsorption, sterile := true }
#guard classify sterileCompressionBandage == .I
#guard specialAspects sterileCompressionBandage == [.sterile]

/-- A dressing for ulcerated wounds that have breached the dermis and heal by secondary intent:
    Rule 4, class IIb (MDCG 2021-24, Rule 4: "dressings intended for ulcerated wounds having
    breached the dermis"). -/
def deepWoundDressing : Device := { woundContact := some .breachedDermisSecondaryIntent }
#guard classify deepWoundDressing == .IIb

/- A hydrogel dressing managing the micro-environment of a wound: Rule 4, class IIa. -/
#guard classify { woundContact := some .microEnvironment } == .IIa

/- The same dressing with an antimicrobial medicinal substance with ancillary action: Rule 14,
    class III (MDCG 2021-24, Rule 4 general explanation). -/
#guard classify { deepWoundDressing with ancillaryMedicinalSubstance := true } == .III

/-- A reusable scalpel handle: surgically invasive, transient, reusable surgical instrument.
    Rule 6, class I, subtype Ir (MDCG 2021-24, Rule 6: "scalpels and scalpel handles"). -/
def reusableScalpel : Device :=
  { invasiveness := .surgical, duration := .transient, reusableSurgicalInstrument := true }
#guard classify reusableScalpel == .I
#guard specialAspects reusableScalpel == [.reusableSurgical]

/- A single use scalpel: Rule 6, class IIa (MDCG 2021-24, Rule 6). -/
#guard classify { invasiveness := .surgical, duration := .transient } == .IIa

/-- A total hip replacement: implantable joint replacement, Rule 8, class III (MDCG 2021-24,
    Rule 8: "hip, knee, shoulder, ankle"). -/
def hipImplant : Device := { invasiveness := .implantable, jointReplacement := true }
#guard classify hipImplant == .III

/- A bone screw used with it is an ancillary component: Rule 8 default, class IIb. -/
#guard classify { hipImplant with ancillaryComponent := true } == .IIb

/- A dental filling: implantable, placed in the teeth, Rule 8, class IIa (MDCG 2021-24, Rule 8:
    "dental filling materials"). -/
#guard classify { invasiveness := .implantable, placedInTeeth := true } == .IIa

/- An implantable pacemaker: active implantable, Rule 8, class III. -/
#guard classify { invasiveness := .implantable, active := true,
                  activeImplantableOrAccessory := true } == .III

/- A central venous catheter (short term, direct contact with the central circulatory system):
    Rule 7, class III (MDCG 2021-24, Rule 7: "central venous/vascular catheters"). -/
#guard classify { invasiveness := .surgical, duration := .shortTerm,
                  heartCirculatoryNervousContact := true } == .III

/- The same catheter coated with heparin: still III (Rule 14 as well; MDCG 2021-24, Rule 14:
    "catheters coated with anticoagulants (e.g. heparin)"). -/
#guard classify { invasiveness := .surgical, duration := .shortTerm,
                  heartCirculatoryNervousContact := true, ancillaryMedicinalSubstance := true } == .III

/- Urinary catheters: transient, Rule 5, class I; long term, class IIb (MDCG 2021-24, Rule 5). -/
#guard classify { invasiveness := .bodyOrifice, duration := .transient } == .I
#guard classify { invasiveness := .bodyOrifice, duration := .longTerm } == .IIb

/-- An insulin pump: active, administers a medicinal product in a potentially hazardous manner.
    Rule 12, class IIb (MDCG 2021-24, Rule 12: "infusion pumps"). -/
def insulinPump : Device :=
  { active := true, administersOrRemovesSubstances := true, hazardousSubstanceDelivery := true,
    substanceIsMedicinalProduct := true }
#guard classify insulinPump == .IIb

/- The same pump in an automated closed loop with a glucose sensor: Rule 22, class III
    (MDCG 2021-24, Rule 22: "automated closed loop insulin delivery system"). -/
#guard classify { insulinPump with closedLoop := true } == .III

/- A feeding pump: Rule 12, class IIa (MDCG 2021-24, Rule 12). -/
#guard classify { active := true, administersOrRemovesSubstances := true } == .IIa

/-- Standalone software analysing a user's heartbeat to detect abnormalities and inform a
    physician: decisions that may cause a serious deterioration, Rule 11, class IIb (MDCG 2021-24,
    Rule 11). -/
def heartbeatApp : Device := standaloneSoftware (.decisions .seriousDeterioration)
#guard classify heartbeatApp == .IIb

/- Image analysis for treatment decisions in acute stroke: Rule 11, class III (MDCG 2021-24). -/
#guard classify (standaloneSoftware (.decisions .deathOrIrreversible)) == .III

/- Continuous surveillance of vital processes in intensive care: Rule 11, class IIb. -/
#guard classify (standaloneSoftware (.monitoring true)) == .IIb

/- An app supporting conception by computing fertility status: Rule 11, class I (MDCG 2021-24,
    Rule 11); the same app intended for contraception: Rule 15, class IIb (MDCG 2021-24,
    Rule 15: "medical device software intended to be used in contraception"). -/
#guard classify (standaloneSoftware .other) == .I
#guard classify { standaloneSoftware .other with contraceptionOrSTI := true } == .IIb

/-- A condom: invasive via a body orifice, transient, Rule 5 gives class I, but Rule 15 gives IIb
    (MDCG 2021-24, Rule 15: "condoms"); the strictest applies (Section 3.5). -/
def condom : Device :=
  { invasiveness := .bodyOrifice, duration := .transient, contraceptionOrSTI := true }
#guard classify condom == .IIb
#guard rule5 condom == some .I

/- A condom with spermicide: Rule 14, class III (MDCG 2021-24, Rule 14: "condoms with
    spermicide"). -/
#guard classify { condom with ancillaryMedicinalSubstance := true } == .III

/- A copper intrauterine device: long term invasive contraceptive, Rule 15, class III
    (MDCG 2021-24, Rule 15: "non-hormonal intrauterine contraceptive devices"). -/
#guard classify { invasiveness := .bodyOrifice, duration := .longTerm, contraceptionOrSTI := true }
  == .III

/- A blood bag: Rule 2, class IIb. -/
#guard classify { channelsForAdministration := true, bloodOrTissueStorage := true,
                  bloodBag := true } == .IIb

/- An automated external defibrillator: Rule 22, class III (MDCG 2021-24, Rule 22). -/
#guard classify { active := true, administersEnergy := true, hazardousEnergy := true,
                  closedLoop := true } == .III

/- An electronic thermometer: active, direct diagnosis or monitoring of a vital physiological
    process, Rule 10, class IIa (MDCG 2021-24, Rule 10: "electronic thermometers"). -/
#guard classify { active := true, vitalDiagnosisOrMonitoring := true } == .IIa

/- An electronic thermometer: a measuring function, but class IIa, so no class I subtype. -/
#guard specialAspects { active := true, vitalDiagnosisOrMonitoring := true, measuring := true } == []

/- Contact lens solution: Rule 16, class IIb. -/
#guard classify { contactLensCare := true } == .IIb

/- A washer-disinfector for endoscopes (end point of processing of invasive devices):
    Rule 16, class IIb. -/
#guard classify { active := true, disinfectsDevices := true, invasiveEndPointDisinfection := true }
  == .IIb

/- A leather (animal-derived) product in contact with intact skin only: Rule 18 does not apply;
    a bovine collagen implant: Rule 18 (and Rule 8), class III. -/
#guard classify { nonViableTissue := some .animal, intactSkinOnly := true } == .I
#guard classify { invasiveness := .implantable, nonViableTissue := some .animal } == .III

/- A nasal spray of substances acting locally in the nasal cavity: Rule 21, class IIa; one whose
    substances are systemically absorbed to achieve its purpose: class III. -/
#guard classify { invasiveness := .bodyOrifice, substanceBased := some .skinOrNasalOralCavity } == .IIa
#guard classify { invasiveness := .bodyOrifice, substanceBased := some .systemic } == .III

end EuLaw.MDR
