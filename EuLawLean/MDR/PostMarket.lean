import EuLawLean.Time.Calendar
import EuLawLean.MDR.Classification

/-!
# Regulation (EU) 2017/745 (MDR): post-market surveillance, Arts. 83 to 86

Source: consolidated version 02017R0745-20261109 (9 November 2026), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02017R0745-20261109>). Arts. 83 to 86 have not
been amended since 2017 (Art. 84 carries corrigendum C2 only).

* Art. 83(1): for each device, whatever its class, the manufacturer plans, establishes,
  documents, implements, maintains and updates a post-market surveillance (PMS) system,
  proportionate to the risk class, as part of its quality management system (Art. 10(9)).
* Art. 84: the PMS system is based on a PMS plan (Annex III Section 1); for devices other than
  custom-made devices, the plan is part of the technical documentation (Annex II).
* Art. 85: manufacturers of class I devices prepare a PMS report, updated "when necessary" and
  made available to the competent authority on request. There is no fixed frequency.
* Art. 86(1): manufacturers of class IIa, IIb and III devices prepare a periodic safety update
  report (PSUR) for each device or, where relevant, category or group of devices. Class IIb and
  III: updated "at least annually"; class IIa: "when necessary and at least every two years".
  For custom-made devices, the PSUR is part of the Annex XIII Section 2 documentation instead of
  the technical documentation.
* Art. 86(2): for class III devices or implantable devices, the PSUR is submitted through the
  electronic system of Art. 92 (Eudamed) to the notified body involved in the conformity
  assessment, which adds its evaluation. Art. 86(3): for other devices, the PSUR is made
  available to the notified body and, on request, to competent authorities.

## Eudamed (Regulation (EU) 2024/1860)

Art. 123(3)(d), as replaced by Regulation 2024/1860, makes the obligations "that relate to" an
Eudamed electronic system, including Art. 86(2), apply 6 months after the Commission notice that
the system is functional. Commission Decision (EU) 2025/2371 (OJ 27 November 2025) declared
four modules functional (actors, UDI/devices, notified bodies and certificates, market
surveillance), mandatory from 28 May 2026; the post-market surveillance and vigilance module
was not among them, and no notice for it had been found on 10 December 2026. Until then, the
PSUR obligation itself applies but the submission goes to the notified body by other means
(MDCG 2022-21, Guidance on PSUR, December 2022, Section 5.4: the route is agreed with the
notified body). Art. 123(3)(ec): when a PSUR is submitted through that module, the device must
also be registered in Eudamed. Modelled as an optional notice date (`eudamedChannel`).

## Pending proposal, not modelled

COM(2025) 1023 of 16 December 2025 (targeted revision, procedure 2025/0404(COD), not adopted on
10 December 2026; Parliament plenary vote scheduled for 16 December 2026) would replace the
second and third subparagraphs of Art. 86(1): class IIb and III PSUR "in the first year after
the certificate is issued and every two years thereafter" or on a significant change in the
benefit-risk determination; class IIa "when necessary", with no fixed maximum; custom-made
devices outside the PSUR obligation. Art. 86(2) would cover class III and class IIb implantable
devices other than well-established technology devices, reviewed by the notified body during
its surveillance assessment. It would also delete the second sentence of Art. 84 and soften
the information duty of Art. 83(4). If adopted, `psurIntervalMonths` changes to `some 24` for
IIb and III (after the first year) and `none` for IIa, and the frequency theorem below still
holds (non-strictly).

## Assumptions

* "At least annually" and "at least every two years" are read as: the next PSUR is due no later
  than 12 (24) months after the previous one, counted with `Date.addMonths` (same day of the
  month, or the last day of a shorter month). MDCG 2022-21 counts data collection periods from
  the date of the MDR certificate; the start date is an input here.
* The class is the class under Annex VIII (see `EuLaw.MDR.classify`); "implantable" is
  Art. 2(5).
-/

namespace EuLaw.MDR.PostMarket

open EuLaw.Time EuLaw.MDR

/-! ## A device for post-market purposes -/

/-- The facts that matter for Arts. 83 to 86. -/
structure Product where
  cls : DeviceClass
  /-- Art. 2(5). -/
  implantable : Bool := false
  customMade : Bool := false
  deriving DecidableEq, Repr

/-- From a device described for classification. -/
def Product.ofDevice (d : Device) (customMade : Bool := false) : Product :=
  { cls := classify d, implantable := d.invasiveness == .implantable, customMade }

/-! ## Rules -/

/-- Art. 83(1): every device needs a PMS system and (Art. 84) a PMS plan. -/
def pmsSystemRequired (_p : Product) : Bool := true

/-- Art. 84, second sentence: the PMS plan is part of the Annex II technical documentation,
    except for custom-made devices. -/
def planInTechnicalDocumentation (p : Product) : Bool := !p.customMade

/-- The post-market report the manufacturer prepares. -/
inductive ReportKind where
  /-- Art. 85: PMS report (class I). -/
  | pmsReport
  /-- Art. 86: periodic safety update report (class IIa, IIb, III). -/
  | psur
  deriving DecidableEq, Repr

/-- Arts. 85 and 86(1). -/
def reportKind (c : DeviceClass) : ReportKind :=
  match c with
  | .I => .pmsReport
  | _ => .psur

/-- Arts. 85 and 86(1): maximum interval between updates, in months; `none` means "when
    necessary" only (class I, Art. 85). -/
def psurIntervalMonths : DeviceClass → Option Nat
  | .I => none
  | .IIa => some 24
  | .IIb => some 12
  | .III => some 12

/-- The date by which the next update is due, given the previous one; `none` for class I. -/
def nextUpdateDue (c : DeviceClass) (previous : Date) : Option Date :=
  (psurIntervalMonths c).map previous.addMonths

/-- How the PSUR reaches the notified body. -/
inductive Channel where
  /-- Art. 85: the PMS report is made available to the competent authority on request. -/
  | onRequestToAuthority
  /-- Art. 86(2): submitted through Eudamed (Art. 92) to the notified body. -/
  | eudamedToNotifiedBody
  /-- Art. 86(2) before the Eudamed module applies: submitted to the notified body by other means
      (MDCG 2022-21, Section 5.4). -/
  | directToNotifiedBody
  /-- Art. 86(3): made available to the notified body and, on request, to the authorities. -/
  | availableToNotifiedBody
  deriving DecidableEq, Repr

/-- Art. 86(2) applies to class III devices and to implantable devices. -/
def submissionRequired (p : Product) : Bool :=
  p.cls != .I && (p.cls == .III || p.implantable)

/-- Art. 123(3)(d): the Eudamed channel applies 6 months after the notice that the vigilance and
    post-market surveillance module is functional; `notice = none` while no notice exists. -/
def eudamedChannel (notice : Option Date) (day : Date) : Bool :=
  match notice with
  | some n => decide (n.addMonths 6 ≤ day)
  | none => false

/-- Arts. 85, 86(2) and 86(3). -/
def channel (p : Product) (notice : Option Date) (day : Date) : Channel :=
  if p.cls == .I then .onRequestToAuthority
  else if submissionRequired p then
    (if eudamedChannel notice day then .eudamedToNotifiedBody else .directToNotifiedBody)
  else .availableToNotifiedBody

/-! ## Theorems -/

/-- Adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  by_cases hnm : n = m
  · subst hnm; exact Nat.le_refl _
  · have hl := Date.addMonths_valid hd n
    obtain ⟨_, _, _, _, h5⟩ := hl
    have := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
    simp only [Date.addMonths, Date.key] at h5 ⊢
    have hi : d.year * 12 + (d.month - 1) + n < d.year * 12 + (d.month - 1) + m := by omega
    generalize d.year * 12 + (d.month - 1) + n = ia at *
    generalize d.year * 12 + (d.month - 1) + m = ib at *
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega

/-- Class I has a PMS report, every other class a PSUR. -/
theorem psur_iff (c : DeviceClass) : reportKind c = .psur ↔ c ≠ .I := by
  cases c <;> simp [reportKind]

/-- Every PSUR class has a fixed maximum interval; class I has none. -/
theorem interval_isSome_iff (c : DeviceClass) :
    (psurIntervalMonths c).isSome = true ↔ reportKind c = .psur := by
  cases c <;> simp [psurIntervalMonths, reportKind]

/-- The maximum interval is at most two years. -/
theorem interval_le_24 (c : DeviceClass) (m : Nat) (h : psurIntervalMonths c = some m) :
    m ≤ 24 := by
  cases c <;> simp [psurIntervalMonths] at h <;> omega

/-- PSUR frequency is monotone in the class: a higher class never has a longer interval. -/
theorem interval_antitone {c c' : DeviceClass} (h : c ≤ c') (m m' : Nat)
    (hm : psurIntervalMonths c = some m) (hm' : psurIntervalMonths c' = some m') : m' ≤ m := by
  have h' : c.rank ≤ c'.rank := h
  cases c <;> cases c' <;> simp_all [psurIntervalMonths, DeviceClass.rank] <;> omega

/-- The same in dates: from the same previous PSUR, a higher class never has a later due date. -/
theorem nextUpdateDue_antitone {c c' : DeviceClass} (h : c ≤ c') {previous : Date}
    (hv : previous.Valid) (e e' : Date) (he : nextUpdateDue c previous = some e)
    (he' : nextUpdateDue c' previous = some e') : e' ≤ e := by
  unfold nextUpdateDue at he he'
  cases hm : psurIntervalMonths c with
  | none => simp [hm] at he
  | some m =>
    cases hm' : psurIntervalMonths c' with
    | none => simp [hm'] at he'
    | some m' =>
      simp [hm] at he; simp [hm'] at he'
      subst he he'
      exact addMonths_le_of_le hv (interval_antitone h m m' hm hm')

/-- Class IIb and III: at least annually. -/
theorem IIb_III_annual (c : DeviceClass) (h : DeviceClass.IIb ≤ c) :
    psurIntervalMonths c = some 12 := by
  have h' : 2 ≤ c.rank := h
  cases c <;> simp_all [psurIntervalMonths, DeviceClass.rank]

/-- Art. 86(2): every class III device goes to the notified body (submitted, not just made
    available). -/
theorem classIII_submitted (p : Product) (h : p.cls = .III) (notice : Option Date) (day : Date) :
    channel p notice day = .eudamedToNotifiedBody ∨ channel p notice day = .directToNotifiedBody := by
  simp only [channel, submissionRequired, h]
  by_cases e : eudamedChannel notice day <;> simp [e]

/-- No Eudamed submission without a notice: until the module is declared functional, Art. 86(2)
    PSURs go directly to the notified body. -/
theorem no_notice_direct (p : Product) (day : Date) (h : submissionRequired p = true) :
    channel p none day = .directToNotifiedBody := by
  have hI : (p.cls == .I) = false := by
    cases hc : p.cls <;> simp_all [submissionRequired]
  simp [channel, hI, h, eudamedChannel]

/-- An implantable class IIa device (such as a dental filling) is submitted too. -/
theorem implantable_submitted (p : Product) (hi : p.implantable = true) (hc : p.cls ≠ .I) :
    submissionRequired p = true := by
  cases h : p.cls <;> simp_all [submissionRequired]

end EuLaw.MDR.PostMarket
