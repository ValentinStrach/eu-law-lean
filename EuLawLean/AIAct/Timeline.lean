import EuLawLean.AIAct.Classification
import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2024/1689 (AI Act): application dates and transitional rules

Two regimes are modelled: the Regulation as adopted (`Regime.original`) and as amended by
Regulation (EU) 2026/1744 (Digital Omnibus on AI, OJ L, 2026/1744, 24.7.2026, in force
27 July 2026; `Regime.omnibus`), which is the law in force. Sources as in
`EuLaw.AIAct.Classification`.

Art. 113 as adopted:
* entry into force on the twentieth day after publication (OJ 12 July 2024), so 1 August 2024;
* general application from 2 August 2026;
* (a) Chapters I and II (general provisions, AI literacy, prohibitions) from 2 February 2025;
* (b) Chapter III Section 4 (notified bodies), Chapter V (general-purpose AI models), Chapter VII
  (governance), Chapter XII (penalties, except Art. 101) and Art. 78 from 2 August 2025;
* (c) Art. 6(1) and the corresponding obligations from 2 August 2027.

Art. 113 as amended by Art. 1(40) of 2026/1744:
* (a) the new prohibitions of Art. 5(1)(ba), (bb), (1a) and (1b) apply from 2 December 2026;
* (c) Chapter III Sections 1 to 3 (except Art. 6(5)) apply from 2 December 2027 for Art. 6(2) and
  Annex III systems, and from 2 August 2028 for Art. 6(1) and Annex I systems;
* (d) Arts. 102 to 110 apply from 27 July 2026.

The final text fixes these dates. The Commission proposal COM(2025) 836 linked them to a
Commission decision on the availability of standards, with these dates as long-stop dates; that
mechanism was not adopted.

Art. 111 (transitional rules):
* (1) components of the large-scale IT systems of Annex X placed on the market or put into service
  before 2 August 2027: compliance by 31 December 2030 (not amended);
* (2) other high-risk systems placed on the market or put into service before 2 August 2026
  (original) or before "the date of application of Chapter III referred to in Article 113"
  (amended): the Regulation applies only if, as from that date, they are subject to significant
  changes in their designs; systems intended for public authorities comply by 2 August 2030;
* (3) general-purpose AI models placed on the market before 2 August 2025: compliance by
  2 August 2027 (not amended);
* (4), added by 2026/1744: providers of generative systems placed on the market before
  2 August 2026 comply with Art. 50(2) by 2 December 2026.
Art. 5 applies to every system, whenever placed on the market (Art. 111(1) and (2), "without
prejudice to the application of Article 5").

Assumptions:
* "Comply by" a date means that the obligations apply from that date.
* A system with both bases (Art. 6(1) and Annex III) is bound from the earlier Annex III date, and
  its Art. 111(2) cutoff is that date: it is "classified as high-risk pursuant to Article 6(2)"
  within Art. 113(c)(i).
* Art. 111(1) (Annex X) is applied to high-risk and transparency obligations; it does not affect
  Art. 5.
* A significant change before the cutoff date does not count ("as from that date").
* Obligations are treated as applying to the system at a date even if it is placed on the market
  later; the placing date only matters for the transitional rules.
* Art. 50 applies from the general date of 2 August 2026 (Chapter IV is not in Art. 113(a)
  to (c)).

Not modelled: Art. 4 (AI literacy, from 2 February 2025, replaced by a duty to "take measures to
support" by 2026/1744) as an obligation of minimal-risk systems; notified bodies, governance and
penalties as such; Art. 101 fines on GPAI providers (from 2 August 2026); delegated acts.
-/

namespace EuLaw.AIAct

open EuLaw.Time

/-- The text of the Regulation used. -/
inductive Regime where
  /-- Regulation (EU) 2024/1689 as adopted. -/
  | original
  /-- As amended by Regulation (EU) 2026/1744 (in force since 27 July 2026). -/
  | omnibus
  deriving DecidableEq, Repr

/-! ## Dates -/

/-- Art. 113, first paragraph: entry into force. -/
def entryIntoForce : Date := ⟨2024, 8, 1⟩
/-- Art. 113, second paragraph: general date of application. -/
def generalApplication : Date := ⟨2026, 8, 2⟩
/-- Art. 113(a): Chapters I and II. -/
def chaptersIandII : Date := ⟨2025, 2, 2⟩
/-- Art. 113(b): Chapter III Section 4, Chapters V, VII and XII, Art. 78. -/
def gpaiAndGovernance : Date := ⟨2025, 8, 2⟩
/-- Art. 4 of Regulation (EU) 2026/1744: entry into force of the amendments (OJ 24 July 2026). -/
def omnibusEntryIntoForce : Date := ⟨2026, 7, 27⟩
/-- Art. 113(a) as amended: Art. 5(1)(ba), (bb), (1a), (1b). -/
def newProhibitions : Date := ⟨2026, 12, 2⟩
/-- Art. 111(1): Annex X systems placed before this date ... -/
def annexXCutoff : Date := ⟨2027, 8, 2⟩
/-- ... comply by this date. -/
def annexXDeadline : Date := ⟨2030, 12, 31⟩
/-- Art. 111(2): public-authority high-risk systems comply by this date. -/
def publicAuthorityDeadline : Date := ⟨2030, 8, 2⟩
/-- Art. 111(3): legacy general-purpose AI models comply by this date. -/
def legacyGpaiDeadline : Date := ⟨2027, 8, 2⟩
/-- Art. 111(4), added by 2026/1744: legacy generative systems comply with Art. 50(2) by this
    date. -/
def legacyMarkingDeadline : Date := ⟨2026, 12, 2⟩

/-- Art. 113(a): date from which the prohibition of practice `p` applies; `none` if the regime
    does not contain it. -/
def prohibitionDate : Regime → Practice → Option Date
  | .original, .ba | .original, .bb => none
  | .omnibus, .ba | .omnibus, .bb => some newProhibitions
  | _, _ => some chaptersIandII

/-- Art. 113(c): date from which the high-risk rules apply. -/
def highRiskDate : Regime → HighRiskBasis → Date
  | .original, .annexI => ⟨2027, 8, 2⟩
  | .original, _ => ⟨2026, 8, 2⟩
  | .omnibus, .annexI => ⟨2028, 8, 2⟩
  | .omnibus, _ => ⟨2027, 12, 2⟩

/-- Art. 111(2): high-risk systems placed on the market before this date are legacy systems. -/
def legacyCutoff : Regime → HighRiskBasis → Date
  | .original, _ => ⟨2026, 8, 2⟩
  | .omnibus, b => highRiskDate .omnibus b

/-! ## Obligations at a date -/

/-- Facts about a system or model relevant to the transitional rules. -/
structure Placement where
  /-- Date of placing on the market or putting into service. -/
  placedOn : Date
  /-- Date of a significant change in design, if any (Art. 111(2)). -/
  significantChangeOn : Option Date := none
  /-- Art. 111(2): intended to be used by public authorities. -/
  publicAuthority : Bool := false
  /-- Art. 111(1): component of a large-scale IT system listed in Annex X. -/
  annexX : Bool := false
  deriving DecidableEq, Repr

/-- Art. 111(1): a legacy Annex X component. -/
def Placement.legacyAnnexX (m : Placement) : Bool := m.annexX && decide (m.placedOn < annexXCutoff)

/-- Arts. 111(1), (2) and 113(c): the Chapter III obligations apply on day `d`. -/
def highRiskApplies (r : Regime) (b : HighRiskBasis) (d : Date) (m : Placement) : Bool :=
  decide (highRiskDate r b ≤ d) &&
    if m.legacyAnnexX then decide (annexXDeadline ≤ d)
    else if m.placedOn < legacyCutoff r b then
      m.significantChangeOn.any (fun c => decide (legacyCutoff r b ≤ c) && decide (c ≤ d)) ||
        (m.publicAuthority && decide (publicAuthorityDeadline ≤ d))
    else true

/-- Arts. 50, 111(1), 111(4) and 113: duty `u` applies on day `d`. -/
def art50Applies (r : Regime) (u : Art50Duty) (d : Date) (m : Placement) : Bool :=
  decide (generalApplication ≤ d) &&
    if m.legacyAnnexX then decide (annexXDeadline ≤ d)
    else if r = .omnibus ∧ u = .markSyntheticOutput ∧ m.placedOn < generalApplication
      then decide (legacyMarkingDeadline ≤ d)
    else true

/-- Arts. 111(3) and 113(b): the Chapter V obligations of a model's provider apply on day `d`
    (the same in both regimes). -/
def gpaiApplies (d : Date) (m : Placement) : Bool :=
  if m.placedOn < gpaiAndGovernance then decide (legacyGpaiDeadline ≤ d)
  else decide (gpaiAndGovernance ≤ d)

/-- The obligations attached to class `c` apply on day `d`: the prohibition of Art. 5, the
    Chapter III rules, or Chapter IV (Art. 50; see `art50Applies` for each duty, which also
    covers the Art. 111(4) deferral). Minimal-risk systems have none. -/
def obligationsApply (r : Regime) : RiskClass → Date → Placement → Bool
  | .minimal, _, _ => false
  | .transparency, d, m => art50Applies r .informInteraction d m
  | .highRisk b, d, m => highRiskApplies r b d m
  | .prohibited p, d, _ => (prohibitionDate r p).any (fun x => decide (x ≤ d))

/-! ## Theorems -/

private theorem le_trans' {a b c : Date} (h1 : a ≤ b) (h2 : b ≤ c) : a ≤ c :=
  Nat.le_trans h1 h2

/-- Obligations, once applicable, stay applicable. -/
theorem highRiskApplies_mono {r : Regime} {b : HighRiskBasis} {d₁ d₂ : Date} {m : Placement}
    (h : highRiskApplies r b d₁ m = true) (hd : d₁ ≤ d₂) : highRiskApplies r b d₂ m = true := by
  unfold highRiskApplies at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨le_trans' h1 hd, ?_⟩
  by_cases ha : m.legacyAnnexX = true
  · simp only [ha, ite_true, decide_eq_true_eq] at h2 ⊢; exact le_trans' h2 hd
  · simp only [ha, Bool.false_eq_true, ite_false] at h2 ⊢
    by_cases hl : m.placedOn < legacyCutoff r b
    · simp only [hl, ite_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h2 ⊢
      rcases h2 with h2 | ⟨hpa, h2⟩
      · left
        cases hc : m.significantChangeOn with
        | none => rw [hc] at h2; contradiction
        | some c =>
          rw [hc] at h2
          simp only [Option.any_some, Bool.and_eq_true, decide_eq_true_eq] at h2 ⊢
          exact ⟨h2.1, le_trans' h2.2 hd⟩
      · exact Or.inr ⟨hpa, le_trans' h2 hd⟩
    · simp [hl]

theorem art50Applies_mono {r : Regime} {u : Art50Duty} {d₁ d₂ : Date} {m : Placement}
    (h : art50Applies r u d₁ m = true) (hd : d₁ ≤ d₂) : art50Applies r u d₂ m = true := by
  unfold art50Applies at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨le_trans' h1 hd, ?_⟩
  by_cases ha : m.legacyAnnexX = true
  · simp only [ha, ite_true, decide_eq_true_eq] at h2 ⊢; exact le_trans' h2 hd
  · simp only [ha, Bool.false_eq_true, ite_false] at h2 ⊢
    by_cases hl : r = .omnibus ∧ u = .markSyntheticOutput ∧ m.placedOn < generalApplication
    · simp only [hl, and_self, ite_true, decide_eq_true_eq] at h2 ⊢; exact le_trans' h2 hd
    · simp [hl]

theorem gpaiApplies_mono {d₁ d₂ : Date} {m : Placement}
    (h : gpaiApplies d₁ m = true) (hd : d₁ ≤ d₂) : gpaiApplies d₂ m = true := by
  unfold gpaiApplies at *
  by_cases hl : m.placedOn < gpaiAndGovernance
  · simp only [hl, ite_true, decide_eq_true_eq] at h ⊢; exact le_trans' h hd
  · simp only [hl, ite_false, decide_eq_true_eq] at h ⊢; exact le_trans' h hd

/-- Obligations, once applicable, stay applicable (monotone in the date). -/
theorem obligationsApply_mono {r : Regime} {c : RiskClass} {d₁ d₂ : Date} {m : Placement}
    (h : obligationsApply r c d₁ m = true) (hd : d₁ ≤ d₂) : obligationsApply r c d₂ m = true := by
  cases c with
  | minimal => exact h
  | transparency => exact art50Applies_mono h hd
  | highRisk b => exact highRiskApplies_mono h hd
  | prohibited p =>
    simp only [obligationsApply] at *
    cases hp : prohibitionDate r p <;> simp_all
    exact le_trans' h hd

/-- Art. 113(a): the prohibitions of Art. 5(1)(a) to (h) apply from 2 February 2025, in both
    regimes, to every system whenever placed on the market. -/
theorem prohibition_from_2025 (r : Regime) (p : Practice) (hp : p.isNew = false) (d : Date)
    (m : Placement) : obligationsApply r (.prohibited p) d m = true ↔ ⟨2025, 2, 2⟩ ≤ d := by
  cases r <;> cases p <;> simp_all [obligationsApply, prohibitionDate, Practice.isNew,
    chaptersIandII]

/-- No prohibition applies before 2 February 2025. -/
theorem no_prohibition_before_2025 (r : Regime) (p : Practice) (d : Date) (m : Placement)
    (hd : d < ⟨2025, 2, 2⟩) : obligationsApply r (.prohibited p) d m = false := by
  have h1 : ¬ ((⟨2025, 2, 2⟩ : Date) ≤ d) := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h)
  have h2 : ¬ ((⟨2026, 12, 2⟩ : Date) ≤ d) := fun h => h1 (le_trans' (by decide) h)
  cases r <;> cases p <;>
    simp [obligationsApply, prohibitionDate, chaptersIandII, newProhibitions, h1, h2]

/-- The Omnibus only postpones: whenever the amended high-risk rules apply, the original ones
    applied too. -/
theorem omnibus_highRisk_postpones {b : HighRiskBasis} {d : Date} {m : Placement}
    (h : highRiskApplies .omnibus b d m = true) : highRiskApplies .original b d m = true := by
  unfold highRiskApplies at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨h1, h2⟩ := h
  have hb : highRiskDate .original b ≤ highRiskDate .omnibus b := by cases b <;> decide
  have hc : legacyCutoff .original b ≤ legacyCutoff .omnibus b := by cases b <;> decide
  refine ⟨le_trans' hb h1, ?_⟩
  by_cases ha : m.legacyAnnexX = true
  · simpa [ha] using h2
  · simp only [ha, Bool.false_eq_true, ite_false] at h2 ⊢
    by_cases hl : m.placedOn < legacyCutoff .omnibus b
    · simp only [hl, ite_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h2
      by_cases ho : m.placedOn < legacyCutoff .original b
      · simp only [ho, ite_true, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
        rcases h2 with h2 | h2
        · left
          cases hch : m.significantChangeOn with
          | none => rw [hch] at h2; contradiction
          | some c =>
            rw [hch] at h2
            simp only [Option.any_some, Bool.and_eq_true, decide_eq_true_eq] at h2 ⊢
            exact ⟨le_trans' hc h2.1, h2.2⟩
        · exact Or.inr h2
      · simp [ho]
    · have ho : ¬ m.placedOn < legacyCutoff .original b :=
        fun ho => hl (Nat.lt_of_lt_of_le ho hc)
      simp [ho]

end EuLaw.AIAct
