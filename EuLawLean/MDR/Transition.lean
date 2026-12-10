import EuLawLean.Time.Calendar
import EuLawLean.MDR.Classification

/-!
# Regulation (EU) 2017/745 (MDR): transitional provisions for legacy devices, Art. 120

Source: consolidated version 02017R0745-20261109 (9 November 2026),
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02017R0745-20261109>. Art. 120(2)
to (4) are in the wording of Regulation (EU) 2023/607 of 15 March 2023 (OJ L 80, 20.3.2023,
p. 24, in force on 20 March 2023), which extended the transitional period and deleted the
"sell-off" date of 26 May 2025 in Art. 120(4). Art. 120(13) and Art. 10a were inserted by
Regulation (EU) 2024/1860 of 13 June 2024 (OJ L, 9.7.2024), which also replaced Art. 123(3)(d):
the obligations relating to each Eudamed electronic system apply 6 months after the notice that
the system is functional (Commission Decision (EU) 2025/2371, notice published on 27 November
2025: the first four modules became mandatory on 28 May 2026). The Eudamed roll-out is not
modelled here.

Pending proposal, not modelled: COM(2025) 1023 (targeted revision, not adopted on
10 December 2026) would amend Art. 120 again.

* Art. 120(2), second subparagraph: a certificate issued under Directive 90/385/EEC (AIMDD) or
  93/42/EEC (MDD) from 25 May 2017, still valid on 26 May 2021 and not withdrawn, remains valid
  until the date of Art. 120(3a); if it expired before 20 March 2023, only if (a) a written
  agreement with an MDR notified body was signed before expiry, or (b) a competent authority
  granted a derogation (Art. 59) or required the procedure (Art. 97).
* Art. 120(3a): such devices may be placed on the market or put into service until
  (a) 31 December 2027, for all class III devices, and for class IIb implantable devices except
      sutures, staples, dental fillings, dental braces, tooth crowns, screws, wedges, plates,
      wires, pins, clips and connectors;
  (b) 31 December 2028, for other class IIb devices, class IIa devices, and class I devices
      placed on the market sterile or with a measuring function.
* Art. 120(3b): devices self-certified under the MDD (no notified body), with a declaration of
  conformity drawn up before 26 May 2021, that need a notified body under the MDR ("upclassified"
  devices, including class Ir): until 31 December 2028.
* Art. 120(3c): only if (a) the devices continue to comply with the Directive, (b) there are no
  significant changes in design and intended purpose, (c) no unacceptable risk, (d) a quality
  management system under Art. 10(9) was in place by 26 May 2024, (e) a formal application was
  lodged with a notified body by 26 May 2024 and a written agreement signed by 26 September 2024.
* Art. 120(4): devices lawfully placed on the market may continue to be made available or put
  into service, without a time limit (no sell-off date since Regulation 2023/607).
* Art. 10a (with Art. 120(13)): a manufacturer anticipating an interruption or discontinuation of
  supply that could foreseeably result in serious harm informs the competent authority and its
  direct customers at least 6 months before, other than in exceptional circumstances.

Assumptions:
* The risk class that selects the 2027 or 2028 date is the class under Annex VIII of the MDR
  (Commission, Questions and Answers on Regulation (EU) 2023/607, question 4), computed by
  `EuLaw.MDR.classify`.
* The model describes the law from 20 March 2023 (entry into force of Regulation 2023/607); the
  conditions of Art. 120(3c)(d) and (e) are checked only for placing on the market after
  26 May 2024 (Q&A on Regulation 2023/607: "the extension of the transitional period beyond
  26 May 2024 only applies if the conditions ... are fulfilled").
* Certificates issued before 25 May 2017 are not modelled: they kept only their own validity
  period (Art. 120(2), first subparagraph) and had expired by 27 May 2022 at the latest.
* "Still valid on 26 May 2021" means an expiry date on or after 26 May 2021; "expired before
  20 March 2023" means an expiry date before 20 March 2023.
* The Art. 120(3a)(a) exception list is fixed by the Regulation; it was not changed by Delegated
  Regulation (EU) 2026/1359, which amended only the parallel list in Art. 52(4).

Not modelled: Art. 120(3d) (MDR post-market surveillance and vigilance rules apply to legacy
devices), Art. 120(3e) (transfer of surveillance), Art. 120(3f) (class III custom-made implantable
devices, until 26 May 2026, now past), Art. 120(5) to (12), the IVDR transition.
-/

namespace EuLaw.MDR.Transition

open EuLaw.Time EuLaw.MDR

/-! ## Dates -/

/-- Art. 120(3a)(a). -/
def endDate2027 : Date := ⟨2027, 12, 31⟩
/-- Art. 120(3a)(b) and (3b). -/
def endDate2028 : Date := ⟨2028, 12, 31⟩
/-- Art. 120(2): certificates issued from this date. -/
def certificatesFrom : Date := ⟨2017, 5, 25⟩
/-- Art. 123(2) (as amended by Regulation 2020/561): date of application of the MDR. -/
def mdrApplies : Date := ⟨2021, 5, 26⟩
/-- Entry into force of Regulation 2023/607. -/
def reg2023_607 : Date := ⟨2023, 3, 20⟩
/-- Art. 120(3c)(d) and (e): quality management system and formal application. -/
def applicationDeadline : Date := ⟨2024, 5, 26⟩
/-- Art. 120(3c)(e): written agreement. -/
def agreementDeadline : Date := ⟨2024, 9, 26⟩

/-! ## Facts -/

/-- A certificate issued under Directive 90/385/EEC or 93/42/EEC. -/
structure Certificate where
  issued : Date
  /-- End of the period indicated on the certificate. -/
  expiry : Date
  withdrawn : Bool := false
  /-- Art. 120(2)(a): written agreement with an MDR notified body signed before expiry. -/
  agreementBeforeExpiry : Bool := false
  /-- Art. 120(2)(b): derogation under Art. 59(1), or procedure required under Art. 97(1). -/
  derogation : Bool := false
  deriving DecidableEq, Repr

/-- Why the device is a legacy device. -/
inductive Basis where
  /-- Art. 120(3a): a Directive certificate. -/
  | certificate (c : Certificate)
  /-- Art. 120(3b): self-declared under the MDD, with the declaration of conformity drawn up on
      this date. -/
  | selfDeclared (declaration : Date)
  deriving DecidableEq, Repr

/-- A legacy device and the facts relevant to Art. 120(3) to (3c). -/
structure LegacyDevice where
  /-- The device as classified under the MDR. -/
  device : Device
  basis : Basis
  /-- Art. 120(3a)(a): a class IIb implantable suture, staple, dental filling, dental brace, tooth
      crown, screw, wedge, plate, wire, pin, clip or connector. -/
  listedImplant : Bool := false
  /-- Art. 120(3c)(a): continues to comply with the Directive. -/
  compliesWithDirective : Bool := true
  /-- Art. 120(3c)(b): significant change in design or intended purpose. -/
  significantChange : Bool := false
  /-- Art. 120(3c)(c): presents an unacceptable risk. -/
  unacceptableRisk : Bool := false
  /-- Art. 120(3c)(d): date by which an Art. 10(9) quality management system was in place. -/
  qmsInPlace : Option Date := none
  /-- Art. 120(3c)(e): date of the formal application to a notified body (Annex VII
      Section 4.3, first subparagraph). -/
  applicationLodged : Option Date := none
  /-- Art. 120(3c)(e): date of the written agreement (Annex VII Section 4.3, second
      subparagraph). -/
  writtenAgreement : Option Date := none
  deriving Repr

/-! ## Rules -/

/-- An optional date on or before a deadline. -/
def onOrBefore (d : Option Date) (deadline : Date) : Bool :=
  match d with
  | some x => decide (x ≤ deadline)
  | none => false

/-- Art. 120(2), second subparagraph: the certificate remains valid until the Art. 120(3a)
    date. -/
def Certificate.extended (c : Certificate) : Bool :=
  decide (certificatesFrom ≤ c.issued) && decide (mdrApplies ≤ c.expiry) && !c.withdrawn &&
    (decide (reg2023_607 ≤ c.expiry) || c.agreementBeforeExpiry || c.derogation)

/-- Art. 120(3a)(a): class III, or class IIb implantable not listed. -/
def LegacyDevice.early (l : LegacyDevice) : Bool :=
  classify l.device == .III ||
    (classify l.device == .IIb && l.device.invasiveness == .implantable && !l.listedImplant)

/-- Art. 120(3a)(b): other class IIb, class IIa, class I sterile or measuring. -/
def LegacyDevice.late (l : LegacyDevice) : Bool :=
  classify l.device == .IIb || classify l.device == .IIa ||
    (classify l.device == .I && (l.device.sterile || l.device.measuring))

/-- A notified body is needed under the MDR (Art. 52): class above I, or Is, Im, Ir. -/
def LegacyDevice.needsNotifiedBody (l : LegacyDevice) : Bool :=
  classify l.device != .I || !(specialAspects l.device).isEmpty

/-- Art. 120(3a) and (3b): the end of the transitional period, if the device is eligible. -/
def endDate (l : LegacyDevice) : Option Date :=
  match l.basis with
  | .certificate c =>
    if c.extended then
      if l.early then some endDate2027 else if l.late then some endDate2028 else none
    else none
  | .selfDeclared d =>
    if decide (d < mdrApplies) && l.needsNotifiedBody then some endDate2028 else none

/-- Art. 120(3c)(a) to (c): conditions that must hold at all times. -/
def LegacyDevice.continuing (l : LegacyDevice) : Bool :=
  l.compliesWithDirective && !l.significantChange && !l.unacceptableRisk

/-- Art. 120(3c)(d) and (e): steps towards MDR certification, by fixed dates. -/
def LegacyDevice.transitionSteps (l : LegacyDevice) : Bool :=
  onOrBefore l.qmsInPlace applicationDeadline && onOrBefore l.applicationLodged applicationDeadline &&
    onOrBefore l.writtenAgreement agreementDeadline

/-- Art. 120(3): the legacy device may be placed on the market or put into service on `day`. -/
def mayPlaceOnMarket (l : LegacyDevice) (day : Date) : Bool :=
  match endDate l with
  | some e =>
    decide (day ≤ e) && l.continuing && (decide (day ≤ applicationDeadline) || l.transitionSteps)
  | none => false

/-- Art. 120(4): a legacy device placed on the market on `placed` may be made available or put
    into service on `day`. Since Regulation 2023/607 there is no sell-off date: `day` plays no
    role. -/
def mayMakeAvailable (l : LegacyDevice) (placed _day : Date) : Bool := mayPlaceOnMarket l placed

/-- Art. 10a: an anticipated interruption or discontinuation of supply. -/
structure SupplyInterruption where
  /-- Date of the anticipated interruption or discontinuation. -/
  anticipated : Date
  /-- It is reasonably foreseeable that it could result in serious harm or a risk of serious harm
      to patients or public health. -/
  seriousHarmForeseeable : Bool
  customMade : Bool := false
  /-- "Other than in exceptional circumstances". -/
  exceptional : Bool := false
  deriving Repr

/-- Art. 10a(1): the manufacturer must give notice. -/
def SupplyInterruption.noticeRequired (s : SupplyInterruption) : Bool :=
  s.seriousHarmForeseeable && !s.customMade

/-- Art. 10a(1), second subparagraph: notice given on `notice` is at least 6 months before the
    anticipated interruption (or not required, or exceptional circumstances). -/
def SupplyInterruption.timely (s : SupplyInterruption) (notice : Date) : Bool :=
  !s.noticeRequired || s.exceptional || decide (notice.addMonths 6 ≤ s.anticipated)

/-! ## Theorems -/

theorem endDate2027_le_2028 : endDate2027 ≤ endDate2028 := by decide

/-- Every end date is 31 December 2027 or 31 December 2028. -/
theorem endDate_values (l : LegacyDevice) (e : Date) (h : endDate l = some e) :
    e = endDate2027 ∨ e = endDate2028 := by
  unfold endDate at h
  split at h
  · split at h
    · split at h
      · exact Or.inl (Option.some.inj h).symm
      · split at h
        · exact Or.inr (Option.some.inj h).symm
        · cases h
    · cases h
  · split at h
    · exact Or.inr (Option.some.inj h).symm
    · cases h

/-- Art. 120(3a)(a): class III devices and unlisted class IIb implantables with a certificate get
    31 December 2027. -/
theorem early_endDate (l : LegacyDevice) (c : Certificate) (hb : l.basis = .certificate c)
    (hc : c.extended = true) (he : l.early = true) : endDate l = some endDate2027 := by
  simp [endDate, hb, hc, he]

/-- Deadline monotonicity: the end date of a class III or unlisted class IIb implantable device is
    never later than that of any other legacy device. -/
theorem early_le_any (l l' : LegacyDevice) (c : Certificate) (hb : l.basis = .certificate c)
    (hc : c.extended = true) (he : l.early = true) (e' : Date) (h' : endDate l' = some e') :
    ∃ e, endDate l = some e ∧ e ≤ e' := by
  refine ⟨endDate2027, early_endDate l c hb hc he, ?_⟩
  rcases endDate_values l' e' h' with rfl | rfl
  · exact Nat.le_refl _
  · exact endDate2027_le_2028

/-- Every legacy device's transitional period ends by 31 December 2028. -/
theorem endDate_le_2028 (l : LegacyDevice) (e : Date) (h : endDate l = some e) :
    e ≤ endDate2028 := by
  rcases endDate_values l e h with rfl | rfl
  · exact endDate2027_le_2028
  · exact Nat.le_refl _

/-- Art. 120(3c)(a) to (c): if a continuing condition fails, the device may never be placed on the
    market under Art. 120. -/
theorem no_extension_if_continuing_fails (l : LegacyDevice) (h : l.continuing = false)
    (day : Date) : mayPlaceOnMarket l day = false := by
  unfold mayPlaceOnMarket
  split <;> simp [h]

/-- Art. 120(3c)(d) and (e): without the quality management system, the application and the
    written agreement in time, there is no extension beyond 26 May 2024. -/
theorem no_extension_without_steps (l : LegacyDevice) (h : l.transitionSteps = false)
    (day : Date) (hd : applicationDeadline < day) : mayPlaceOnMarket l day = false := by
  have : ¬ day ≤ applicationDeadline := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h')
  unfold mayPlaceOnMarket
  split <;> simp [h, this]

/-- Nothing after 31 December 2028. -/
theorem nothing_after_2028 (l : LegacyDevice) (day : Date) (hd : endDate2028 < day) :
    mayPlaceOnMarket l day = false := by
  unfold mayPlaceOnMarket
  split
  · rename_i e he
    have hle := endDate_le_2028 l e he
    have : ¬ day ≤ e := fun h' =>
      Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd (Nat.le_trans h' hle))
    simp [this]
  · rfl

/-- A device that may be placed on the market on some day may also be placed on the market on any
    earlier day (from the entry into force of Regulation 2023/607). -/
theorem mayPlaceOnMarket_earlier (l : LegacyDevice) {d₁ d₂ : Date} (hd : d₁ ≤ d₂)
    (h : mayPlaceOnMarket l d₂ = true) : mayPlaceOnMarket l d₁ = true := by
  unfold mayPlaceOnMarket at h ⊢
  split at h
  · rename_i e _
    simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    refine ⟨⟨Nat.le_trans hd h1, h2⟩, ?_⟩
    rcases h3 with h3 | h3
    · exact Or.inl (Nat.le_trans hd h3)
    · exact Or.inr h3
  · cases h

/-- Art. 120(4): no sell-off date. A legacy device lawfully placed on the market may be made
    available on any later day, however late. -/
theorem no_sell_off (l : LegacyDevice) (placed day₁ day₂ : Date) :
    mayMakeAvailable l placed day₁ = mayMakeAvailable l placed day₂ := rfl

/-- Art. 120(3b): a device self-declared under the MDD before 26 May 2021 that needs a notified
    body under the MDR has until 31 December 2028. -/
theorem selfDeclared_endDate (l : LegacyDevice) (d : Date) (hb : l.basis = .selfDeclared d)
    (hd : d < mdrApplies) (hn : l.needsNotifiedBody = true) : endDate l = some endDate2028 := by
  simp [endDate, hb, hd, hn]

/-- A plain class I device needs no notified body under the MDR either: Art. 120(3b) gives it no
    transitional period (it must simply comply with the MDR). -/
theorem plain_classI_no_transition (l : LegacyDevice) (d : Date) (hb : l.basis = .selfDeclared d)
    (hc : classify l.device = .I) (hs : specialAspects l.device = []) : endDate l = none := by
  simp [endDate, hb, LegacyDevice.needsNotifiedBody, hc, hs]

/-! ## Tests -/

/-- A hip implant with an MDD certificate issued 1 March 2019, expiring 1 March 2024; QMS in
    place, application lodged 15 March 2024, agreement signed 1 August 2024. -/
def legacyHip : LegacyDevice :=
  { device := hipImplant,
    basis := .certificate { issued := ⟨2019, 3, 1⟩, expiry := ⟨2024, 3, 1⟩ },
    qmsInPlace := some ⟨2024, 1, 1⟩, applicationLodged := some ⟨2024, 3, 15⟩,
    writtenAgreement := some ⟨2024, 8, 1⟩ }
#guard endDate legacyHip == some endDate2027
#guard mayPlaceOnMarket legacyHip ⟨2026, 12, 10⟩
#guard mayPlaceOnMarket legacyHip ⟨2027, 12, 31⟩
#guard !mayPlaceOnMarket legacyHip ⟨2028, 1, 1⟩
-- Placed on the market on 31 December 2027, it may still be made available in 2030.
#guard mayMakeAvailable legacyHip ⟨2027, 12, 31⟩ ⟨2030, 6, 1⟩

-- The written agreement signed on 15 October 2024 is too late: no placing on the market after
-- 26 May 2024, though it was allowed on 1 May 2024.
#guard !mayPlaceOnMarket { legacyHip with writtenAgreement := some ⟨2024, 10, 15⟩ } ⟨2026, 12, 10⟩
#guard mayPlaceOnMarket { legacyHip with writtenAgreement := some ⟨2024, 10, 15⟩ } ⟨2024, 5, 1⟩

-- A significant change in design ends the transition.
#guard !mayPlaceOnMarket { legacyHip with significantChange := true } ⟨2026, 12, 10⟩

-- A hip screw (class IIb implantable, listed in Art. 120(3a)(a)): 31 December 2028; the same
-- class IIb implant not on the list: 2027.
#guard endDate { legacyHip with device := { hipImplant with ancillaryComponent := true },
                                listedImplant := true } == some endDate2028
#guard endDate { legacyHip with device := { hipImplant with ancillaryComponent := true } } ==
  some endDate2027

-- A deep wound dressing (class IIb, not implantable): 2028.
#guard endDate { legacyHip with device := deepWoundDressing } == some endDate2028

-- A certificate that expired on 1 December 2022 (before 20 March 2023) without a written
-- agreement before expiry is not extended; with one, it is.
def expiredCertificate : Certificate := { issued := ⟨2018, 1, 10⟩, expiry := ⟨2022, 12, 1⟩ }
#guard endDate { legacyHip with basis := .certificate expiredCertificate } == none
#guard endDate { legacyHip with
  basis := .certificate { expiredCertificate with agreementBeforeExpiry := true } } ==
  some endDate2027

-- A withdrawn certificate is not extended.
#guard endDate { legacyHip with
  basis := .certificate { issued := ⟨2019, 3, 1⟩, expiry := ⟨2024, 3, 1⟩, withdrawn := true } } ==
  none

/-- A reusable scalpel self-declared under the MDD in 2019: class Ir under the MDR, so it needs a
    notified body (Art. 52(7)(c)): Art. 120(3b), 31 December 2028. -/
def legacyScalpel : LegacyDevice :=
  { legacyHip with device := reusableScalpel, basis := .selfDeclared ⟨2019, 6, 1⟩ }
#guard endDate legacyScalpel == some endDate2028
#guard mayPlaceOnMarket legacyScalpel ⟨2028, 12, 31⟩
#guard !mayPlaceOnMarket legacyScalpel ⟨2029, 1, 1⟩

-- Heartbeat analysis software, class I under the MDD, class IIb under Rule 11: Art. 120(3b).
#guard endDate { legacyScalpel with device := heartbeatApp } == some endDate2028
-- A declaration of conformity drawn up on 26 May 2021 is too late for Art. 120(3b).
#guard endDate { legacyScalpel with basis := .selfDeclared ⟨2021, 5, 26⟩ } == none

-- A knee brace stays class I without special aspects: no transitional period needed or given.
#guard endDate { legacyScalpel with device := kneeBrace } == none

/-- Art. 10a: a manufacturer anticipating a discontinuation on 1 July 2027 that could foreseeably
    cause serious harm must give notice by 1 January 2027. -/
def discontinuation : SupplyInterruption :=
  { anticipated := ⟨2027, 7, 1⟩, seriousHarmForeseeable := true }
#guard discontinuation.timely ⟨2027, 1, 1⟩
#guard !discontinuation.timely ⟨2027, 1, 2⟩
#guard { discontinuation with exceptional := true }.timely ⟨2027, 6, 1⟩
#guard { discontinuation with seriousHarmForeseeable := false }.timely ⟨2027, 6, 30⟩

end EuLaw.MDR.Transition
