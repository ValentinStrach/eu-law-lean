import EuLawLean.Time.Calendar
import EuLawLean.MDR.Classification

/-!
# Regulation (EU) 2017/745 (MDR): Unique Device Identification, Arts. 27 and 29, Annex VI

Source: consolidated version 02017R0745-20261109 (9 November 2026), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02017R0745-20261109>). Art. 123(3)(f) and (g)
are in their original wording (point (g) as amended by Regulation (EU) 2020/561, which postponed
the dates by one year, M1); Art. 123(3)(d), (e) and (ea) to (ec) in the wording of Regulation
(EU) 2024/1860 (M7).

* Art. 27(1): the UDI system applies to devices other than custom-made and investigational
  devices.
* Art. 27(4): UDI carriers are placed on the label of the device and on all higher levels of
  packaging (not shipping containers).
* Annex VI Part C Section 4.10: reusable devices bear the UDI carrier on the device itself
  (direct marking), unless any type of direct marking would interfere with the safety or
  performance of the device, or is not technologically feasible.
* Art. 123(3)(f): Art. 27(4) applies to implantable and class III devices from 26 May 2021, to
  class IIa and IIb devices from 26 May 2023, to class I devices from 26 May 2025.
* Art. 123(3)(g): for reusable devices that are required to bear the UDI carrier on the device
  itself, Art. 27(4) applies to implantable and class III devices from 26 May 2023, class IIa and
  IIb devices from 26 May 2025, class I devices from 26 May 2027: two years after the label date
  for each class (`directMarkingDate_eq`).
* Art. 29(1) and (4): before placing a device (other than custom-made) on the market, the
  manufacturer assigns a Basic UDI-DI and provides it, with the Annex VI Part B core data, to
  the UDI database, and registers the device in Eudamed.

## Eudamed roll-out (Regulation (EU) 2024/1860)

Art. 29 is among the obligations of Art. 123(3)(d) that apply 6 months after the notice that the
Eudamed system is functional. Commission Decision (EU) 2025/2371 (OJ 27 November 2025) declared
the actor registration, UDI/device registration, notified bodies and certificates, and market
surveillance modules functional; their use is mandatory from 28 May 2026 (the date the
Commission announced). Art. 123(3)(e): no later than 12 months from the publication of the
notice, manufacturers register in Eudamed the devices placed on the market before that date
that are still placed on the market from the 6-month date, including legacy devices under
Art. 120(3), (3a) or (3b) (unless the MDR-certified successor is already registered). The model
takes 27 November 2026 (12 months after publication, by `Date.addMonths`) as that deadline.

## Pending proposal, not modelled

COM(2025) 1023 (targeted revision, not adopted on 10 December 2026) would rewrite Art. 29
(registration of devices) and Art. 31 (registration of economic operators before applying to a
notified body), and empower the Commission to exempt devices or categories from UDI obligations
in view of their risk class or number; the label dates of Art. 123(3)(f) and (g) are past and
would not change.

## Assumptions

* The class is the class under Annex VIII; when a device is both implantable and of a lower
  class (an implantable class IIa dental filling, for example), the earlier date for implantable
  devices applies.
* "From" a date includes that date.

Not modelled: UDI assignment rules of the issuing entities (Art. 27(2), Implementing Decision
(EU) 2019/939), storage by economic operators and health institutions (Art. 27(8), (9)), systems
and procedure packs (Art. 29(2)), the content of Annex VI Part B, IVDR dates.
-/

namespace EuLaw.MDR.UDI

open EuLaw.Time EuLaw.MDR

/-! ## Dates -/

/-- Art. 123(3)(f). -/
def labelDateHigh : Date := ⟨2021, 5, 26⟩
def labelDateII : Date := ⟨2023, 5, 26⟩
def labelDateI : Date := ⟨2025, 5, 26⟩
/-- Art. 123(3)(g). -/
def directDateI : Date := ⟨2027, 5, 26⟩

/-- Publication of Commission Decision (EU) 2025/2371. -/
def eudamedNotice : Date := ⟨2025, 11, 27⟩
/-- Mandatory use of the registration modules (Art. 123(3)(d), as announced). -/
def eudamedMandatory : Date := ⟨2026, 5, 28⟩
/-- Art. 123(3)(e): 12 months from the notice. -/
def eudamedLegacyDeadline : Date := eudamedNotice.addMonths 12

/-! ## Devices -/

structure Product where
  cls : DeviceClass
  /-- Art. 2(5). -/
  implantable : Bool := false
  customMade : Bool := false
  investigational : Bool := false
  /-- Annex VI Part C Section 4.10. -/
  reusable : Bool := false
  /-- Section 4.10(a): direct marking would interfere with safety or performance. -/
  markingInterferes : Bool := false
  /-- Section 4.10(b): direct marking is not technologically feasible. -/
  markingInfeasible : Bool := false
  deriving DecidableEq, Repr

def Product.ofDevice (d : Device) : Product :=
  { cls := classify d, implantable := d.invasiveness == .implantable }

/-- Art. 27(1). -/
def Product.inScope (p : Product) : Bool := !p.customMade && !p.investigational

/-- Art. 123(3)(f): from when UDI carriers are required on the label. -/
def labelDate (p : Product) : Date :=
  if p.implantable || p.cls == .III then labelDateHigh
  else if p.cls == .I then labelDateI
  else labelDateII

/-- Art. 123(3)(g): two years later for direct marking of reusable devices. -/
def directMarkingDate (p : Product) : Date := (labelDate p).addMonths 24

/-- Art. 27(4) on a given day. -/
def labelRequired (p : Product) (day : Date) : Bool := p.inScope && decide (labelDate p ≤ day)

/-- Annex VI Part C Section 4.10 with Art. 123(3)(g). -/
def directMarkingRequired (p : Product) (day : Date) : Bool :=
  p.inScope && p.reusable && !p.markingInterferes && !p.markingInfeasible
    && decide (directMarkingDate p ≤ day)

/-- Art. 29 with Art. 123(3)(d) and (e): the last day for the Eudamed registration of a device
    first placed on the market on `firstPlaced`, if it is still placed on the market from
    28 May 2026 (`none` if there is no obligation: custom-made). Before 28 May 2026, a new
    device is registered by the end of the legacy period; from then on, before placing it on
    the market. -/
def registrationDeadline (p : Product) (firstPlaced : Date) (stillPlacedAfter : Bool) :
    Option Date :=
  if p.customMade then none
  else if eudamedMandatory ≤ firstPlaced then some firstPlaced
  else if stillPlacedAfter then some eudamedLegacyDeadline
  else none

/-! ## Theorems -/

/-- Art. 123(3)(g) is two years after (f) for every class. -/
theorem directMarkingDate_eq (p : Product) :
    directMarkingDate p = (if p.implantable || p.cls == .III then ⟨2023, 5, 26⟩
      else if p.cls == .I then directDateI else ⟨2025, 5, 26⟩) := by
  unfold directMarkingDate labelDate
  split <;> (try split) <;> decide

/-- Direct marking never applies before the label obligation. -/
theorem labelDate_le_directMarkingDate (p : Product) : labelDate p ≤ directMarkingDate p := by
  unfold directMarkingDate labelDate
  split <;> (try split) <;> decide

/-- The obligation is monotone in the date: once required, always required. -/
theorem labelRequired_mono (p : Product) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h₁ : labelRequired p d₁ = true) : labelRequired p d₂ = true := by
  simp only [labelRequired, Bool.and_eq_true, decide_eq_true_eq] at h₁ ⊢
  exact ⟨h₁.1, Nat.le_trans h₁.2 h⟩

theorem directMarkingRequired_mono (p : Product) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h₁ : directMarkingRequired p d₁ = true) : directMarkingRequired p d₂ = true := by
  simp only [directMarkingRequired, Bool.and_eq_true, decide_eq_true_eq] at h₁ ⊢
  exact ⟨h₁.1, Nat.le_trans h₁.2 h⟩

/-- Direct marking implies the label obligation. -/
theorem direct_implies_label (p : Product) (day : Date) (h : directMarkingRequired p day = true) :
    labelRequired p day = true := by
  simp only [directMarkingRequired, labelRequired, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1.1.1.1, Nat.le_trans (labelDate_le_directMarkingDate p) h.2⟩

/-- A higher class never has a later date (same implantable status). -/
theorem labelDate_antitone (p q : Product) (h : p.cls ≤ q.cls) (hi : p.implantable = q.implantable) :
    labelDate q ≤ labelDate p := by
  have h' : p.cls.rank ≤ q.cls.rank := h
  unfold labelDate
  rw [hi]
  cases hq : q.implantable <;> cases hpc : p.cls <;> cases hqc : q.cls <;>
    simp_all [DeviceClass.rank] <;> decide

theorem directMarkingDate_antitone (p q : Product) (h : p.cls ≤ q.cls)
    (hi : p.implantable = q.implantable) : directMarkingDate q ≤ directMarkingDate p := by
  have h' : p.cls.rank ≤ q.cls.rank := h
  rw [directMarkingDate_eq, directMarkingDate_eq, hi]
  cases hq : q.implantable <;> cases hpc : p.cls <;> cases hqc : q.cls <;>
    simp_all [DeviceClass.rank] <;> decide

/-- Implantable devices are never later than the same device not implantable. -/
theorem implantable_never_later (p : Product) :
    labelDate { p with implantable := true } ≤ labelDate p := by
  have : labelDate { p with implantable := true } = labelDateHigh := by simp [labelDate]
  rw [this]
  unfold labelDate
  split <;> (try split) <;> decide

/-- Every in-scope device needs a UDI carrier on its label from 26 May 2025. -/
theorem all_from_2025 (p : Product) (hs : p.inScope = true) (day : Date) (hd : labelDateI ≤ day) :
    labelRequired p day = true := by
  simp only [labelRequired, hs, Bool.true_and, decide_eq_true_eq]
  refine Nat.le_trans ?_ hd
  unfold labelDate
  split <;> (try split) <;> decide

/-- Custom-made devices have no UDI and no Art. 29 registration. -/
theorem customMade_exempt (p : Product) (h : p.customMade = true) (day firstPlaced : Date)
    (b : Bool) : labelRequired p day = false ∧ registrationDeadline p firstPlaced b = none := by
  simp [labelRequired, Product.inScope, registrationDeadline, h]

/-- The Art. 123(3)(e) deadline is 27 November 2026. -/
theorem legacyDeadline_value : eudamedLegacyDeadline = ⟨2026, 11, 27⟩ := by decide

end EuLaw.MDR.UDI
