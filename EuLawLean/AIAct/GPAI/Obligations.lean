import EuLawLean.AIAct.GPAI.SystemicRisk

/-!
# AI Act: obligations of providers of general-purpose AI models (Arts. 53 to 56, 101, 111(3))

Sources as in `EuLaw.AIAct.GPAI` (`Compute.lean`). In the consolidated text 02024R1689-20260727,
Arts. 53, 54, 55 and 101 are those of the Regulation as adopted; Regulation (EU) 2026/1744 amended
Art. 56(6) only (the Commission assesses the adequacy of codes of practice and publishes its
assessment; the power to approve a code by implementing act is removed).

Modelled:
* Art. 53(1)(a) to (d): technical documentation (Annex XI), information for downstream
  providers (Annex XII), copyright policy, public summary of training content.
* Art. 53(2): points (a) and (b) do not apply to models released under a free and open-source
  licence allowing access, usage, modification and distribution, with public parameters
  (including weights), architecture and usage information; not for models with systemic risk.
  Guidelines section 4.2.2: the exception also requires the absence of monetisation.
* Art. 54(1): providers established in third countries appoint an authorised representative in
  the Union before placing the model on the Union market; Art. 54(6): same open-source exception,
  "unless the general-purpose AI models present systemic risks".
* Art. 55(1)(a) to (d): model evaluation and adversarial testing, assessment and mitigation of
  systemic risks, serious incident reporting, cybersecurity; "in addition to" Arts. 53 and 54.
* Arts. 53(4), 55(2) and 56: providers may rely on codes of practice to demonstrate compliance
  until a harmonised standard is published; only harmonised standards give a presumption of
  conformity. Recital (to Art. 56(6)) of Regulation 2026/1744: codes of practice "do not grant a
  presumption of conformity"; providers rely on codes assessed as adequate under Art. 56(6).
  Without either, providers demonstrate alternative adequate means, assessed by the Commission.
* Guidelines paras 65 and 66: a downstream modifier who becomes a provider has the Art. 53(1)
  obligations limited to the modification, and must comply with Art. 54.
* Art. 113(b) and 111(3): Chapter V applies from 2 August 2025; models placed on the market
  before that date comply by 2 August 2027 (`EuLaw.AIAct.gpaiApplies`).
* Art. 101(1): fines up to 3 % of the annual total worldwide turnover in the preceding financial
  year or EUR 15 000 000, whichever is higher. Art. 113(b) excludes Art. 101 from the 2 August 2025
  date, so it applies from 2 August 2026. Not amended by Regulation 2026/1744, and there is no
  rule for SMEs: Art. 99(6) (SMEs, "whichever thereof is lower") and the new Art. 99(6a) (SMCs)
  apply only to the fines of Art. 99, imposed by Member States.

Assumptions:
* Systemic risk is an input here (computed in `SystemicRisk.lean`).
* The obligations are listed per model; whether a model is placed on the Union market and who is
  its provider (guidelines section 3.1) are not modelled.
* Turnover and fines are whole euros; 3 % is rounded down.

Not modelled: Art. 53(3) (cooperation), the content of Annexes XI and XII, Art. 54(2) to (5) (the
mandate), Art. 56(7) (partial adherence to a code), the fining factors of Art. 101(1), second
subparagraph (codes of practice as a mitigating factor), Arts. 91 to 93.
-/

namespace EuLaw.AIAct.GPAI

open EuLaw.Time EuLaw.AIAct

/-! ## Obligations -/

/-- Obligations of the provider of a general-purpose AI model. -/
inductive Obligation where
  /-- Art. 53(1)(a): technical documentation (Annex XI). -/
  | technicalDocumentation
  /-- Art. 53(1)(b): information for downstream providers (Annex XII). -/
  | downstreamInformation
  /-- Art. 53(1)(c): copyright policy. -/
  | copyrightPolicy
  /-- Art. 53(1)(d): public summary of training content. -/
  | trainingSummary
  /-- Art. 54(1): authorised representative in the Union. -/
  | authorisedRepresentative
  /-- Art. 55(1)(a): model evaluation, including adversarial testing. -/
  | modelEvaluation
  /-- Art. 55(1)(b): assessment and mitigation of systemic risks at Union level. -/
  | systemicRiskMitigation
  /-- Art. 55(1)(c): serious incident reporting. -/
  | incidentReporting
  /-- Art. 55(1)(d): cybersecurity protection of the model and its physical infrastructure. -/
  | cybersecurity
  deriving DecidableEq, Repr

/-- Art. 55(1)(a) to (d). -/
def systemicRiskObligations : List Obligation :=
  [.modelEvaluation, .systemicRiskMitigation, .incidentReporting, .cybersecurity]

/-- Arts. 53(2) and 54(6), with guidelines section 4.2: the conditions of the open-source
    exceptions. -/
structure OpenSourceRelease where
  /-- A free and open-source licence allowing access, usage, modification and distribution. -/
  freeOpenSourceLicence : Bool := true
  /-- Parameters, including the weights, are publicly available. -/
  weightsPublic : Bool := true
  /-- Information on the model architecture is publicly available. -/
  architecturePublic : Bool := true
  /-- Information on model usage is publicly available. -/
  usagePublic : Bool := true
  /-- Guidelines section 4.2.2: the model is not monetised. -/
  notMonetised : Bool := true
  deriving DecidableEq, Repr

def OpenSourceRelease.qualifies (o : OpenSourceRelease) : Bool :=
  o.freeOpenSourceLicence && o.weightsPublic && o.architecturePublic && o.usagePublic &&
    o.notMonetised

/-- The provider of a general-purpose AI model. -/
structure Provider where
  /-- How the model is released, if under an open-source licence. -/
  openSource : Option OpenSourceRelease := none
  /-- Art. 54(1): established in a third country. -/
  thirdCountry : Bool := false
  /-- Guidelines paras 60 and 65: a downstream modifier who became the provider. -/
  modifier : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 53(2) and 54(6): the exceptions apply. -/
def Provider.openSourceExempt (p : Provider) (systemicRisk : Bool) : Bool :=
  p.openSource.any (·.qualifies) && !systemicRisk

/-- Arts. 53 to 55: the obligations for a model with or without systemic risk. -/
def obligations (p : Provider) (systemicRisk : Bool) : List Obligation :=
  (if p.openSourceExempt systemicRisk then [] else [.technicalDocumentation, .downstreamInformation])
    ++ [.copyrightPolicy, .trainingSummary]
    ++ (if p.thirdCountry && !p.openSourceExempt systemicRisk then [.authorisedRepresentative]
        else [])
    ++ (if systemicRisk then systemicRiskObligations else [])

/-- Guidelines para 65: what an Art. 53(1) obligation covers. -/
inductive Scope where
  | wholeModel
  /-- Documentation on the modification; copyright policy and summary for its data only. -/
  | modificationOnly
  deriving DecidableEq, Repr

def Obligation.isArt53 : Obligation → Bool
  | .technicalDocumentation | .downstreamInformation | .copyrightPolicy | .trainingSummary => true
  | _ => false

/-- Guidelines paras 65, 66 and 68. -/
def Obligation.scope (p : Provider) (o : Obligation) : Scope :=
  if p.modifier && o.isArt53 then .modificationOnly else .wholeModel

/-! ## Codes of practice and harmonised standards (Arts. 53(4), 55(2), 56) -/

inductive ComplianceMeans where
  /-- A harmonised standard published in the Official Journal. -/
  | harmonisedStandard
  /-- Adherence to a code of practice assessed as adequate under Art. 56(6). -/
  | adequateCode
  /-- Other means, to be assessed by the Commission. -/
  | alternativeMeans
  deriving DecidableEq, Repr

/-- Arts. 53(4) and 55(2), second sentence: only harmonised standards give a presumption of
    conformity. -/
def ComplianceMeans.presumption : ComplianceMeans → Bool
  | .harmonisedStandard => true
  | _ => false

/-- Arts. 53(4) and 55(2), first sentence: a code can be relied on "until a harmonised standard
    is published". -/
def ComplianceMeans.mayRely (standardPublished : Bool) : ComplianceMeans → Bool
  | .harmonisedStandard => standardPublished
  | .adequateCode => !standardPublished
  | .alternativeMeans => true

/-- Arts. 53(4) and 55(2), third sentence: the Commission assesses the means. -/
def ComplianceMeans.commissionAssesses : ComplianceMeans → Bool
  | .alternativeMeans => true
  | _ => false

/-! ## Dates and fines -/

/-- Arts. 111(3) and 113(b): the obligations that apply on day `d`. -/
def obligationsOn (d : Date) (pl : Placement) (p : Provider) (systemicRisk : Bool) :
    List Obligation :=
  if gpaiApplies d pl then obligations p systemicRisk else []

/-- Art. 101(1): EUR 15 000 000. -/
def fixedFineCap : Nat := 15000000

/-- Art. 101(1): the maximum fine for a worldwide annual turnover (preceding financial year). -/
def fineCap (turnover : Nat) : Nat := max (turnover * 3 / 100) fixedFineCap

/-- Art. 113(b): Art. 101 applies from 2 August 2026. -/
def finesApplicable (d : Date) : Bool := decide (generalApplication ≤ d)

/-! ## Theorems -/

theorem mem_systemicRiskObligations (o : Obligation) :
    o ∈ systemicRiskObligations ↔ o.isArt53 = false ∧ o ≠ .authorisedRepresentative := by
  cases o <;> simp [systemicRiskObligations, Obligation.isArt53]

/-- Art. 55(1), "in addition to": every obligation of a model without systemic risk is also an
    obligation of the same provider's model with systemic risk. -/
theorem baseline_subset_systemicRisk (p : Provider) {o : Obligation}
    (h : o ∈ obligations p false) : o ∈ obligations p true := by
  simp only [obligations, Provider.openSourceExempt, Bool.not_true, Bool.and_false, Bool.not_false,
    Bool.and_true, Bool.false_eq_true, ite_false, ite_true, List.mem_append] at *
  cases ho : p.openSource.any (·.qualifies) <;> cases ht : p.thirdCountry <;>
    simp_all [systemicRiskObligations] <;> cases o <;> simp_all

/-- Every Art. 55(1) obligation applies to a model with systemic risk. -/
theorem systemicRiskObligations_subset (p : Provider) {o : Obligation}
    (h : o ∈ systemicRiskObligations) : o ∈ obligations p true := by
  simp [obligations, h]

/-- Arts. 53(2) and 54(6): an open-source release never removes an obligation of a model with
    systemic risk. -/
theorem openSource_never_exempts_systemicRisk (p : Provider) (o : Option OpenSourceRelease) :
    obligations { p with openSource := o } true = obligations { p with openSource := none } true := by
  simp [obligations, Provider.openSourceExempt]

/-- Without systemic risk, a qualifying open-source release leaves only Art. 53(1)(c) and (d). -/
theorem openSource_exempt_obligations (p : Provider) (r : OpenSourceRelease)
    (h : r.qualifies = true) :
    obligations { p with openSource := some r } false = [.copyrightPolicy, .trainingSummary] := by
  simp [obligations, Provider.openSourceExempt, h]

/-- The copyright policy and the training summary are never exempted (Art. 53(2) covers only
    points (a) and (b)). -/
theorem copyright_always (p : Provider) (sr : Bool) : Obligation.copyrightPolicy ∈ obligations p sr ∧
    Obligation.trainingSummary ∈ obligations p sr := by
  simp [obligations]

/-- Codes of practice never give a presumption of conformity. -/
theorem code_no_presumption : ComplianceMeans.adequateCode.presumption = false := rfl

/-- Art. 111(3): a model placed on the market before 2 August 2025 has no obligation before
    2 August 2027... -/
theorem legacy_none_before (d : Date) (pl : Placement) (p : Provider) (sr : Bool)
    (hp : pl.placedOn < gpaiAndGovernance) (hd : d < legacyGpaiDeadline) :
    obligationsOn d pl p sr = [] := by
  have : ¬ legacyGpaiDeadline ≤ d := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h)
  simp [obligationsOn, gpaiApplies, hp, this]

/-- ... and all of them from that date. -/
theorem legacy_all_from (d : Date) (pl : Placement) (p : Provider) (sr : Bool)
    (hd : legacyGpaiDeadline ≤ d) : obligationsOn d pl p sr = obligations p sr := by
  have h2 : gpaiAndGovernance ≤ d := Nat.le_trans (by decide) hd
  unfold obligationsOn gpaiApplies
  split <;> simp_all

/-- Art. 101(1): the cap is the higher of the two amounts. -/
theorem fineCap_eq_max (t : Nat) : fineCap t = max (t * 3 / 100) 15000000 := rfl

theorem fixed_le_fineCap (t : Nat) : 15000000 ≤ fineCap t := Nat.le_max_right _ _

theorem percent_le_fineCap (t : Nat) : t * 3 / 100 ≤ fineCap t := Nat.le_max_left _ _

/-- A higher turnover never lowers the cap. -/
theorem fineCap_mono {t₁ t₂ : Nat} (h : t₁ ≤ t₂) : fineCap t₁ ≤ fineCap t₂ := by
  have : t₁ * 3 / 100 ≤ t₂ * 3 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right 3 h)
  unfold fineCap
  simp only [Nat.max_def]
  split <;> split <;> omega

/-- The 3 % limb exceeds EUR 15 million only above a turnover of EUR 500 million. -/
theorem fineCap_fixed_of_le {t : Nat} (h : t ≤ 500000000) : fineCap t = 15000000 := by
  unfold fineCap fixedFineCap
  have : t * 3 / 100 ≤ 15000000 := by omega
  simp only [Nat.max_def]; split <;> omega

end EuLaw.AIAct.GPAI
