import EuLawLean.MDR.Classification

/-!
# Regulation (EU) 2017/745 (MDR): conformity assessment, Arts. 52 and 54, Annexes IX to XI

Source: consolidated version 02017R0745-20261109 (9 November 2026),
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02017R0745-20261109>.
Art. 52(4), second subparagraph (class IIb implantables exempted from the assessment of the
technical documentation of every device) is in the wording of Commission Delegated Regulation
(EU) 2026/1359 of 20 March 2026 (OJ L, 29.6.2026), which extended the list (cannulas, catheters,
dental implants, nails, anchors and others added to sutures, staples, screws, plates).

* Art. 52(3), class III: Annex IX (quality management system and assessment of the technical
  documentation of every device), or Annex X (type examination) coupled with Annex XI (product
  conformity verification).
* Art. 52(4), class IIb: Annex IX Chapters I and III with assessment of the technical
  documentation of at least one representative device per generic device group; for class IIb
  implantables, of every device, except the listed well-established ones; or Annexes X and XI.
* Art. 52(6), class IIa: Annex IX Chapters I and III with assessment of the technical
  documentation of at least one representative device per category; or technical documentation
  (Annexes II, III) with Annex XI Section 10 (production quality assurance) or Section 18 (product
  verification).
* Art. 52(7), class I: EU declaration of conformity (Art. 19) after drawing up the technical
  documentation, without a notified body; for sterile (Is), measuring (Im) and reusable surgical
  (Ir) devices, Annex IX Chapters I and III or Annex XI Part A, the notified body's involvement
  being limited to sterility, metrology, or reuse respectively.
* Art. 52(8), custom-made devices: Annex XIII statement; class III custom-made implantables also
  Annex IX Chapter I or Annex XI Part A.
* Art. 52(9) to (11): additional consultations for devices incorporating a medicinal substance
  (Annex IX Section 5.2), devices utilising tissues or cells of human origin (Section 5.3) and
  substance-based devices (Section 5.4).
* Art. 54: clinical evaluation consultation procedure (expert panel, Annex IX Section 5.1) for
  class III implantable devices and class IIb active devices administering or removing a medicinal
  product under Rule 12, unless (a) renewal of an MDR certificate, (b) modification of a device
  already marketed by the same manufacturer for the same purpose without adverse effect on the
  benefit-risk ratio, or (c) the clinical evaluation complies with a common specification.

Pending proposal, not modelled: COM(2025) 1023 (not adopted on 10 December 2026) would remove
notified body involvement for class I reusable surgical instruments meeting harmonised standards
or common specifications, introduce a new Annex XI Section 10a for class Is/Im/Ir, and change the
sampling of technical documentation for classes IIa and IIb.

Assumptions:
* The class is computed by `EuLaw.MDR.classify` (Annex VIII); the manufacturer's choice between
  the alternative procedures is left open: `procedures` lists all of them.
* Art. 54 does not apply to custom-made devices (their procedure does not include Annex IX
  Chapter II, where Section 5.1 is), nor do Art. 52(9) to (11) (which add to the procedures of
  paragraphs 3, 4, 6 and 7 only).
* The consultation of Art. 52(10) is triggered by Rule 18 with tissues of human origin (Art. 1(6)
  point (g)); animal tissues (Regulation (EU) No 722/2012) are not modelled.

Not modelled: investigational devices (Arts. 62 to 81), Art. 52(12) language requirements,
Art. 55 scrutiny, Art. 59 derogations, the content of the procedures themselves (audits, sampling).
-/

namespace EuLaw.MDR.Conformity

open EuLaw.MDR

/-- Whose technical documentation the notified body assesses (Annex IX Section 4). -/
inductive TDScope where
  /-- Every device (class III; class IIb implantables not exempted). -/
  | everyDevice
  /-- At least one representative device per generic device group (class IIb, Art. 52(4)). -/
  | perGenericDeviceGroup
  /-- At least one representative device per category of devices (class IIa, Art. 52(6)). -/
  | perCategory
  deriving DecidableEq, Repr

/-- Annex XI. -/
inductive AnnexXIPart where
  /-- Part A, production quality assurance (Section 10 for class IIa). -/
  | productionQA
  /-- Part B, product verification (Section 18 for class IIa). -/
  | productVerification
  deriving DecidableEq, Repr

/-- A conformity assessment procedure (Art. 52). -/
inductive Procedure where
  /-- Art. 52(7), first sentence: technical documentation and EU declaration of conformity. -/
  | declaration
  /-- Annex IX: quality management system and assessment of technical documentation. -/
  | annexIX (td : TDScope)
  /-- Annex X type examination coupled with Annex XI product conformity verification. -/
  | annexX_XI
  /-- Art. 52(6), second subparagraph: technical documentation coupled with Annex XI. -/
  | annexXI (part : AnnexXIPart) (td : TDScope)
  /-- Art. 52(7): Annex IX Chapters I and III, limited to the special aspects. -/
  | classIAnnexIX (aspects : List SpecialAspect)
  /-- Art. 52(7): Annex XI Part A, limited to the special aspects. -/
  | classIAnnexXIA (aspects : List SpecialAspect)
  /-- Art. 52(8), first subparagraph: Annex XIII statement only. -/
  | customMade
  /-- Art. 52(8), second subparagraph: Annex XIII and Annex IX Chapter I. -/
  | customMadeAnnexIX
  /-- Art. 52(8), second subparagraph: Annex XIII and Annex XI Part A. -/
  | customMadeAnnexXIA
  deriving DecidableEq, Repr

/-- Involvement of a notified body. -/
inductive NBInvolvement where
  | none
  /-- Art. 52(7)(a) to (c): limited to these aspects. -/
  | limited (aspects : List SpecialAspect)
  | full
  deriving DecidableEq, Repr

/-- The notified body's involvement in each procedure. -/
def Procedure.notifiedBody : Procedure → NBInvolvement
  | .declaration => .none
  | .customMade => .none
  | .classIAnnexIX a => .limited a
  | .classIAnnexXIA a => .limited a
  | _ => .full

/-- An application for conformity assessment. -/
structure Application where
  device : Device
  /-- Custom-made device (Art. 2(3)). -/
  customMade : Bool := false
  /-- Art. 52(4), second subparagraph (as amended by Delegated Regulation 2026/1359): one of the
      listed class IIb implantables (sutures, staples, screws, plates, catheters, dental
      implants...). -/
  listedIIbImplant : Bool := false
  /-- Art. 54(2)(a): renewal of a certificate issued under the MDR. -/
  renewal : Bool := false
  /-- Art. 54(2)(b): modification of a device already marketed by the same manufacturer for the
      same intended purpose, without adverse effect on the benefit-risk ratio. -/
  modifiedMarketedDevice : Bool := false
  /-- Art. 54(2)(c): clinical evaluation in compliance with a common specification. -/
  clinicalEvaluationCS : Bool := false
  deriving Repr

namespace Application

/-- The device's class under Annex VIII. -/
def cls (a : Application) : DeviceClass := classify a.device

/-- The device is implantable. -/
def implantable (a : Application) : Bool := a.device.invasiveness == .implantable

end Application

/-- Art. 52(3) to (8): the procedures the manufacturer may choose from. -/
def procedures (a : Application) : List Procedure :=
  if a.customMade then
    if a.cls = .III ∧ a.implantable then [.customMadeAnnexIX, .customMadeAnnexXIA]
    else [.customMade]
  else
    match a.cls with
    | .III => [.annexIX .everyDevice, .annexX_XI]
    | .IIb =>
      [.annexIX (if a.implantable && !a.listedIIbImplant then .everyDevice
                 else .perGenericDeviceGroup), .annexX_XI]
    | .IIa => [.annexIX .perCategory, .annexXI .productionQA .perCategory,
               .annexXI .productVerification .perCategory]
    | .I =>
      match specialAspects a.device with
      | [] => [.declaration]
      | asp => [.classIAnnexIX asp, .classIAnnexXIA asp]

/-- Art. 54(1): the device is one for which the clinical evaluation consultation procedure is
    foreseen (before the exemptions of Art. 54(2)). -/
def consultationDevice (a : Application) : Bool :=
  !a.customMade &&
    ((a.cls == .III && a.implantable) ||
      (a.cls == .IIb && a.device.active && a.device.administersOrRemovesSubstances &&
        a.device.substanceIsMedicinalProduct))

/-- Art. 54: the notified body follows the clinical evaluation consultation procedure. -/
def clinicalConsultation (a : Application) : Bool :=
  consultationDevice a && !a.renewal && !a.modifiedMarketedDevice && !a.clinicalEvaluationCS

/-- Art. 52(9) and Annex IX Section 5.2: consultation of a medicines authority or the EMA on the
    ancillary medicinal substance. -/
def medicinalSubstanceConsultation (a : Application) : Bool :=
  !a.customMade && a.device.ancillaryMedicinalSubstance

/-- Art. 52(10) and Annex IX Section 5.3: consultation on tissues or cells of human origin. -/
def humanTissueConsultation (a : Application) : Bool :=
  !a.customMade && a.device.nonViableTissue == some .human

/-- Art. 52(11) and Annex IX Section 5.4: consultation on substance-based devices. -/
def substanceConsultation (a : Application) : Bool :=
  !a.customMade && a.device.substanceBased.isSome

/-! ## Theorems -/

/-- Art. 52(3), (4) and (6): above class I, every procedure involves a notified body fully. -/
theorem notifiedBody_above_classI (a : Application) (hc : a.customMade = false)
    (h : a.cls ≠ .I) : ∀ p ∈ procedures a, p.notifiedBody = .full := by
  intro p hp
  unfold procedures at hp
  simp only [hc] at hp
  cases hcl : a.cls with
  | I => exact absurd hcl h
  | IIa => simp [hcl] at hp; rcases hp with rfl | rfl | rfl <;> rfl
  | IIb => simp [hcl] at hp; rcases hp with rfl | rfl <;> rfl
  | III => simp [hcl] at hp; rcases hp with rfl | rfl <;> rfl

/-- Art. 52(7): a class I device without special aspects is self-declared, without a notified
    body. -/
theorem classI_selfDeclaration (a : Application) (hc : a.customMade = false) (h : a.cls = .I)
    (hs : specialAspects a.device = []) : procedures a = [.declaration] := by
  simp [procedures, hc, h, hs]

/-- Art. 52(7)(a) to (c): for class Is, Im and Ir devices, the notified body is involved, but only
    for those aspects. -/
theorem classI_special_limited (a : Application) (hc : a.customMade = false) (h : a.cls = .I)
    (hs : specialAspects a.device ≠ []) :
    ∀ p ∈ procedures a, p.notifiedBody = .limited (specialAspects a.device) := by
  intro p hp
  simp only [procedures, hc, h] at hp
  revert hp
  cases hsa : specialAspects a.device with
  | nil => exact absurd hsa hs
  | cons x xs =>
    intro hp
    simp at hp
    rcases hp with rfl | rfl <;> rfl

/-- Art. 52: for a device that is not custom-made, the only procedure without any notified body
    is self-declaration, and it is open exactly to class I devices without special aspects. -/
theorem notifiedBody_involved_iff (a : Application) (hc : a.customMade = false) :
    procedures a = [.declaration] ↔ (a.cls = .I ∧ specialAspects a.device = []) := by
  constructor
  · intro h
    by_cases hI : a.cls = .I
    · refine ⟨hI, ?_⟩
      cases hs : specialAspects a.device with
      | nil => rfl
      | cons x xs =>
        have := classI_special_limited a hc hI (by simp [hs]) .declaration (by simp [h])
        simp [Procedure.notifiedBody] at this
    · have := notifiedBody_above_classI a hc hI .declaration (by simp [h])
      simp [Procedure.notifiedBody] at this
  · intro ⟨h1, h2⟩
    exact classI_selfDeclaration a hc h1 h2

/-- Art. 54: when the clinical evaluation consultation applies, the notified body is fully
    involved in every procedure. -/
theorem consultation_full_notifiedBody (a : Application) (h : clinicalConsultation a = true) :
    ∀ p ∈ procedures a, p.notifiedBody = .full := by
  have hc : a.customMade = false := by
    cases hc : a.customMade <;> simp_all [clinicalConsultation, consultationDevice]
  apply notifiedBody_above_classI a hc
  intro hI
  simp [clinicalConsultation, consultationDevice, hI] at h

/-- Art. 54(1)(a): a new class III implantable device is subject to the consultation unless one of
    the exemptions of Art. 54(2) applies. -/
theorem classIII_implant_consultation (a : Application) (hc : a.customMade = false)
    (h : a.cls = .III) (hi : a.device.invasiveness = .implantable) (hr : a.renewal = false)
    (hm : a.modifiedMarketedDevice = false) (hs : a.clinicalEvaluationCS = false) :
    clinicalConsultation a = true := by
  simp [clinicalConsultation, consultationDevice, Application.implantable, hc, h, hi, hr, hm, hs]

/-- Art. 52(4): the technical documentation of every class IIb implantable device is assessed,
    unless it is one of the listed well-established devices. -/
theorem IIb_implant_everyDevice (a : Application) (hc : a.customMade = false) (h : a.cls = .IIb)
    (hi : a.device.invasiveness = .implantable) (hl : a.listedIIbImplant = false) :
    procedures a = [.annexIX .everyDevice, .annexX_XI] := by
  simp [procedures, Application.implantable, hc, h, hi, hl]

/-! ## Tests -/

-- A knee brace (class I): EU declaration of conformity, no notified body.
#guard procedures { device := kneeBrace } == [.declaration]

-- A sterile compression bandage (class Is): notified body only for sterility.
#guard procedures { device := sterileCompressionBandage } ==
  [.classIAnnexIX [.sterile], .classIAnnexXIA [.sterile]]

-- A reusable scalpel (class Ir): notified body only for the reuse aspects.
#guard (procedures { device := reusableScalpel }).map Procedure.notifiedBody ==
  [.limited [.reusableSurgical], .limited [.reusableSurgical]]

-- A deep wound dressing (class IIb, not implantable): sampling per generic device group.
#guard procedures { device := deepWoundDressing } ==
  [.annexIX .perGenericDeviceGroup, .annexX_XI]

-- A hip screw (class IIb implantable) is listed in Art. 52(4): sampling; an unlisted IIb
-- implant: every device.
#guard procedures { device := { hipImplant with ancillaryComponent := true },
                    listedIIbImplant := true } == [.annexIX .perGenericDeviceGroup, .annexX_XI]
#guard procedures { device := { hipImplant with ancillaryComponent := true } } ==
  [.annexIX .everyDevice, .annexX_XI]

-- A new hip implant (class III implantable): Annex IX or Annexes X and XI, with the Art. 54
-- expert panel consultation; not on renewal of the certificate.
#guard procedures { device := hipImplant } == [.annexIX .everyDevice, .annexX_XI]
#guard clinicalConsultation { device := hipImplant }
#guard !clinicalConsultation { device := hipImplant, renewal := true }
#guard !clinicalConsultation { device := hipImplant, clinicalEvaluationCS := true }

-- An insulin pump (class IIb, Rule 12, administers a medicinal product): Art. 54(1)(b).
#guard clinicalConsultation { device := insulinPump }
-- A feeding pump (class IIa, Rule 12, not a medicinal product): no consultation.
#guard !clinicalConsultation { device := { active := true, administersOrRemovesSubstances := true } }

-- Standalone heartbeat analysis software (class IIb, not Rule 12): no Art. 54 consultation.
#guard !clinicalConsultation { device := heartbeatApp }

-- A heparin-coated central venous catheter: class III, not implantable (short term), so no
-- Art. 54 consultation, but the medicinal substance consultation of Art. 52(9).
def heparinCatheter : Device :=
  { invasiveness := .surgical, duration := .shortTerm, heartCirculatoryNervousContact := true,
    ancillaryMedicinalSubstance := true }
#guard !clinicalConsultation { device := heparinCatheter }
#guard medicinalSubstanceConsultation { device := heparinCatheter }

-- A custom-made class III implant (cranial plate in contact with the central nervous system):
-- Annex XIII with Annex IX Chapter I or Annex XI Part A; a custom-made orthosis: statement only.
#guard procedures { device := { invasiveness := .implantable, heartCirculatoryNervousContact := true },
                    customMade := true } == [.customMadeAnnexIX, .customMadeAnnexXIA]
#guard procedures { device := kneeBrace, customMade := true } == [.customMade]

end EuLaw.MDR.Conformity
