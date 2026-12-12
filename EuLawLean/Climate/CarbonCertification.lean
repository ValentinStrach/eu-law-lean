import EuLawLean.Climate.CarbonRemovals
import EuLawLean.Time.FixedDates

/-!
# Certification and issuance under the carbon removals framework

Regulation (EU) 2024/3012, OJ L of 6 December 2024, CELEX 32024R3012.
<https://eur-lex.europa.eu/eli/reg/2024/3012/oj/eng>
English text checked on 12 December 2026. Corrigenda (01) to (04) concern other languages.

Separate a positive calculation, independent verification, and issuance of one-tonne
units. The framework is voluntary. The model tests eligibility under a supplied method,
not whether a certification scheme is currently accepting a particular project.
As of 12 December 2026, the permanent removal methodologies in Regulation 2026/285
are in force. Regulation 2026/2617 on carbon farming was published on 27 November 2026
and its Art. 4 provides for entry into force on 17 December 2026.
<https://eur-lex.europa.eu/eli/reg_del/2026/285/oj/eng>
<https://eur-lex.europa.eu/eli/reg_del/2026/2617/oj/eng>
The scheme and audit rules are further specified in Regulation 2025/2358.
<https://eur-lex.europa.eu/eli/reg_impl/2025/2358/oj/eng>
Use valid civil dates and the applicable findings of the competent bodies.
-/

namespace EuLaw.Climate.CarbonRemovals

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Art. 19. The twentieth day after publication is a fixed date. -/
def entryIntoForce : Date := (FixedDay.following ⟨2024, 12, 6⟩ 20 (by decide)).date

/-- Art. 1(2). Only contribution to the Union NDC and climate objectives is
permitted, excluding third-party NDCs and international compliance schemes. -/
inductive Use where
  | unionObjectives | thirdPartyNdc | internationalCompliance
  deriving DecidableEq, Repr

/-- Art. 1(1), (3). For ETS emissions the only exception is capture and storage
of CO2 from qualifying biofuels, bioliquids or biomass fuels. The finding covers
the adjusted Art. 29 sustainability and emissions-saving criteria. -/
inductive Source where
  | outsideEts
  | etsOther
  | etsBiofuelCapture (sustainable savingsMet : Bool)
  deriving Repr

/-- Art. 1(1), (3). The exception does not dispense with the Union location. -/
def Source.inScope (s : Source) (inUnion : Bool) : Bool :=
  inUnion && match s with
    | .outsideEts => true
    | .etsOther => false
    | .etsBiofuelCapture sustainable savings => sustainable && savings

/-- Art. 2(5)-(6) and Art. 9(1). The represented persons are qualifying operators
for the relevant activity. The group must specify its advisory arrangements. -/
inductive Applicant where
  | operator
  | group (operators : Nat) (legalEntity responsible adviceSpecified : Bool)
  deriving Repr

/-- Art. 2(6) and Art. 9(1). A single operator cannot qualify as a group. -/
def Applicant.ready : Applicant → Bool
  | .operator => true
  | .group n legal liable advice => 2 ≤ n && legal && liable && advice

/-- Art. 2(7)-(12) and Art. 6. Findings at the source, storage and monitoring
boundaries. Durations are completed years. Several centuries is a finding, without
an invented numerical cut-off. The chemical route includes normal end-of-life use. -/
inductive Activity where
  | permanent (atmosphericOrBiogenic severalCenturies enhancedRecovery chemical : Bool)
  | farming (terrestrialOrCoastal : Bool) (years : Nat) (eligibleBiogenicStorage : Bool)
  | product (atmosphericOrBiogenic : Bool) (years : Nat) (onSite certifiedThroughout : Bool)
  deriving Repr

/-- Art. 2(9)-(12), (19)-(23). A qualifying soil reduction can occur without
temporary sequestration. Its carbon pool condition is assessed by Claim.net. -/
def Activity.supports : Activity → Kind → Bool
  | .permanent carbon duration recovery _, .permanent => carbon && duration && !recovery
  | .farming environment years stores, .sequestration => environment && 5 ≤ years && stores
  | .farming environment years _, .soil => environment && 5 ≤ years
  | .product carbon years onsite certified, .product =>
    carbon && 35 ≤ years && onsite && certified
  | _, _ => false

/-- Art. 2(11). Even fully monitored product storage must last at least 35 years. -/
theorem product_minimum {carbon site certification : Bool} {years : Nat}
    (h : (Activity.product carbon years site certification).supports .product = true) :
    35 ≤ years := by
  simp only [Activity.supports, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 4(7), (12)-(13). Scientific and statistical adequacy are professional
findings, including the combination of field measurement and modelling or sensing. -/
structure Quantification where
  evidenceMeetsQualityCriteria : Bool
  monitoringCombinationAppropriate : Bool
  conservativeStatisticalUncertainty : Bool
  uncertaintyReported : Bool
  tierThreeFeasible : Bool
  tierThreeInventoryCompatible : Bool
  deriving Repr

/-- Art. 4(7), (12)-(13). The feasible tier 3 duty is specific to farming. -/
def Quantification.valid (q : Quantification) (k : Kind) : Bool :=
  q.evidenceMeetsQualityCriteria && q.monitoringCombinationAppropriate &&
    q.conservativeStatisticalUncertainty && q.uncertaintyReported &&
    (!k.isFarming || !q.tierThreeFeasible || q.tierThreeInventoryCompatible)

/-- Art. 6(1)-(4), (6). Evidence of applicable monitoring and liability rules.
The chemical route uses Art. 12(3b) of Directive 2003/87/EC. The other permanent
route refers to Arts. 13-16 and 17-18 of Directive 2009/31/EC respectively. -/
structure Safeguards where
  monitoringCoversActivity : Bool
  storageDemonstrated : Bool
  reversalRiskMitigated : Bool
  permanentMonitoring : Bool
  permanentLiability : Bool
  chemicalMonitoring : Bool
  chemicalLiability : Bool
  methodMonitoring : Bool
  methodLiability : Bool
  deriving Repr

/-- Art. 6(1)-(4), (6). Point (b) in paragraphs 3 and 4 is treated as the
specific rule for permanent chemical binding. Soil reductions have their own
methodology safeguards, independent of the demonstration of carbon storage. -/
def Safeguards.valid (s : Safeguards) (a : Activity) (k : Kind) : Bool :=
  s.monitoringCoversActivity &&
  if k = .soil then s.methodMonitoring && s.methodLiability
  else s.storageDemonstrated && s.reversalRiskMitigated &&
    match a with
    | .permanent _ _ _ true => s.chemicalMonitoring && s.chemicalLiability
    | .permanent _ _ _ false => s.permanentMonitoring && s.permanentLiability
    | _ => s.methodMonitoring && s.methodLiability

/-- Art. 7(1)-(4). The minimum requirements are those of the applicable
methodology. Beyond-minimum claims must comply even if made voluntarily. -/
structure Sustainability where
  noSignificantHarm : Bool
  meetsMinimum : Bool
  biodiversityAndEcosystemsBenefit : Bool
  claimsBeyondMinimum : Bool
  extraClaimsComply : Bool
  deriving Repr

/-- Art. 7(2). Farming needs a co-benefit for biodiversity and ecosystems,
including soil health and avoidance of land degradation. -/
def Sustainability.valid (s : Sustainability) (k : Kind) : Bool :=
  s.noSignificantHarm && s.meetsMinimum &&
    (!k.isFarming || s.biodiversityAndEcosystemsBenefit) &&
    (!s.claimsBeyondMinimum || s.extraClaimsComply)

/-- Art. 2(14) and Art. 10(1)-(3). Independence checks include every part
of the certification body and relations capable of impairing impartiality. -/
structure Body where
  schemeAgreement : Bool
  accreditedForScope : Bool
  recognisedForScope : Bool
  competent : Bool
  legallyAndFinanciallyIndependent : Bool
  operatorOrOwnershipLink : Bool
  compromisingRelations : Bool
  publicInterest : Bool
  deriving Repr

/-- Art. 10(1)-(3). Accreditation and recognition are alternative qualifications,
neither of which cures an ownership conflict. -/
def Body.qualified (b : Body) : Bool :=
  b.schemeAgreement && (b.accreditedForScope || b.recognisedForScope) && b.competent &&
    b.legallyAndFinanciallyIndependent && !b.operatorOrOwnershipLink &&
    !b.compromisingRelations && b.publicInterest

/-- Art. 10(3)(a). A body linked to the operator by ownership cannot qualify. -/
theorem ownership_disqualifies (b : Body) (h : b.operatorOrOwnershipLink = true) :
    b.qualified = false := by simp [Body.qualified, h]

/-- Arts. 1-9. A claim and the findings needed to evaluate it. Applicability
includes the date, activity and period and any required lifecycle allocation. -/
structure Project where
  inUnion : Bool
  source : Source
  applicant : Applicant
  activity : Activity
  claim : Claim
  methodApplicableAndUsed : Bool
  quantification : Quantification
  baseline : Baseline
  beyondStatutory : Bool
  incentiveNecessary : Bool
  safeguards : Safeguards
  sustainability : Sustainability
  deriving Repr

/-- Art. 2(10) and Art. 4(4). A joint soil account requires the same
underlying temporary storage as the sequestration route. -/
def Activity.supportsClaim (a : Activity) (c : Claim) : Bool :=
  a.supports c.kind && match c with
    | .jointSoil _ => a.supports .sequestration
    | _ => true

/-- Art. 3(a), Arts. 4-7 and Art. 8(1). Assess each claimed benefit separately. -/
def Project.quality (p : Project) : Bool :=
  let k := p.claim.kind
  p.activity.supportsClaim p.claim && p.methodApplicableAndUsed && p.claim.positive &&
    p.quantification.valid k && p.baseline.additional p.beyondStatutory p.incentiveNecessary &&
    p.safeguards.valid p.activity k && p.sustainability.valid k

/-- Art. 9(1)-(4), Art. 11(1), (3) and Art. 13(1). Independent verification
under the recognised scheme. The plans include the expected benefit and evidence
of quality. The audit includes the relevant data and access to premises. -/
structure Verification where
  body : Body
  participatesInRecognisedScheme : Bool
  applicationAccepted : Bool
  plansSubmitted : Bool
  appointedByScheme : Bool
  accessAndDataProvided : Bool
  verifiedAccurateAndReliable : Bool
  qualityConfirmed : Bool
  deriving Repr

/-- Art. 3(b), Art. 9 and Art. 10. Independent verification is a separate
condition, even where additionality is deemed satisfied. -/
def Verification.valid (v : Verification) : Bool :=
  v.body.qualified && v.participatesInRecognisedScheme && v.applicationAccepted &&
    v.plansSubmitted && v.appointedByScheme && v.accessAndDataProvided &&
    v.verifiedAccurateAndReliable && v.qualityConfirmed

/-- Art. 1, Art. 3 and Art. 19. Eligibility for voluntary certification under
the framework. Issuance additionally requires an actual benefit and re-certification. -/
def Project.eligible (p : Project) (v : Verification) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) && p.source.inScope p.inUnion && p.applicant.ready &&
    p.quality && v.valid

/-- Art. 3(b). Neither a large benefit nor other quality criteria can substitute
for independent verification. -/
theorem verification_necessary (p : Project) (v : Verification) (d : Date)
    (h : p.eligible v d = true) : v.valid = true := (Bool.and_eq_true_iff.mp h).2

/-- Art. 7(2) and Art. 3(a). All carbon farming routes require the biodiversity
co-benefit, even if a methodology has found no significant harm. -/
theorem farming_requires_biodiversity (p : Project) (v : Verification) (d : Date)
    (farm : p.claim.kind.isFarming = true) (h : p.eligible v d = true) :
    p.sustainability.biodiversityAndEcosystemsBenefit = true := by
  simp only [Project.eligible, Project.quality, Sustainability.valid, farm, Bool.not_true,
    Bool.false_or, Bool.and_eq_true] at h
  exact h.1.2.2.1.2

end EuLaw.Climate.CarbonRemovals
