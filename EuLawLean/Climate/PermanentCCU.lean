import EuLawLean.Climate.ClimateLaw

/-!
# Permanent chemical binding of captured CO2 under the EU ETS

Delegated Regulation (EU) 2024/2620, original OJ and CELLAR 32024R2620. No later
consolidation or amendment identified on 12 December 2026.
<https://eur-lex.europa.eu/eli/reg_del/2024/2620/oj/eng>

Art. 12(3b) of Directive 2003/87/EC relieves the surrender obligation for permanently
bound emissions. The Annex recognises product classes. An operator must still determine
the amount actually bound by its process. For an Annex class, its ordinary lifetime
and disposal pathways have already been assessed (recitals 6-8). The separate test of
pathways below also serves to assess evidence for proposed additions to the Annex.
No number of years is substituted for the duration "at least several centuries".
<https://eur-lex.europa.eu/eli/dir/2003/87/2024-03-01/eng>

Stationary installation accounting under Art. 49a(1) of Implementing Regulation
2018/2066 starts on 1 January 2025 (Reg. 2024/2493 Art. 1 point 26 and Art. 2).
The earlier rule for transfers to produce precipitated calcium carbonate and the
earlier-law judgments C-460/15 and C-561/18 are outside this calculation. T-673/24
and T-674/24 challenge the positive list. No judgment changing the list was identified.
The calculation takes verified quantities, including compliance with Art. 49a(2)'s
method and tier rules, as inputs. Results are exact kilograms before annual rounding.
<https://eur-lex.europa.eu/eli/reg_impl/2024/2493/oj/eng>
<https://eur-lex.europa.eu/eli/reg_impl/2018/2066/2025-05-27/eng>
<https://climate.ec.europa.eu/document/download/d4f11230-9126-41a8-8c42-6131cd4e742e_en#page=105>
-/

namespace EuLaw.Climate.PermanentCCU

open EuLaw.Time EuLaw.Climate.ClimateLaw

/-- Art. 5. Twentieth day after publication, which was 4 October 2024. -/
def entryIntoForce : Date := (Date.mk 2024 10 4).addDays 20

/-- Art. 3(2), Annex (a)-(d). Families describe the actual carbonated material and use.
    A carbonated constituent may be an intermediate in a cement, lime or other hydraulic
    binder. The concrete family includes cast-in-place, precast and aerated concrete. -/
inductive ProductUse where
  | unboundAggregate | aggregateInMineralProduct | aggregateInNonMineralProduct
  | cementConstituent | limeConstituent | otherHydraulicBinderConstituent
  | concrete | brick | tile | otherMasonryUnit | other
  deriving DecidableEq, Repr

/-- Arts. 2(6)-(7) and 3(1)(b). A typical use by the end user, or a prevailing treatment
    after discard under current waste law and practices. Permanence concerns release into
    the atmosphere across the pathway, not the length of the initial service life. -/
structure Pathway where
  retainedForSeveralCenturies : Bool
  mayUndergoHighTemperatureCombustion : Bool
  deriving Repr

/-- Art. 3(1)(b). The possibility of high-temperature combustion in a normal pathway
    suffices, even if an estimate for a different disposal route is favourable. -/
def Pathway.permanent (p : Pathway) : Bool :=
  p.retainedForSeveralCenturies && !p.mayUndergoHighTemperatureCombustion

/-- Art. 2(4)-(5), Art. 3(2), Annex. A formed or formless item can be a construction
    product. For an intermediate or derivative, the construction facts refer to the product
    in which the constituent is actually used. -/
structure Product where
  use : ProductUse
  mineralCarbonate : Bool
  placedOnMarket : Bool
  forPermanentIncorporationInWorks : Bool
  /-- Art. 3(1)(b). Specific established normal pathways, if any, beyond the ordinary
      pathways on which the Annex classification rests. Exceptional mishaps are outside
      this list. No fresh operator study of the listed class is assumed. -/
  additionalNormalPaths : List Pathway := []
  deriving Repr

/-- Art. 3(2), Annex (a)-(d). Only mineral carbonates used in listed construction
    products have been recognised. Bound aggregates require a mineral-based host. -/
def Product.listed (p : Product) : Bool :=
  p.mineralCarbonate && p.placedOnMarket && p.forPermanentIncorporationInWorks &&
    match p.use with
    | .aggregateInNonMineralProduct | .other => false
    | _ => true

/-- Art. 2(3)-(4). The carbon may stay in a chemical compound after transformation of CO2.
    Both positive cases require strong chemical fixation preventing the warming impact. -/
inductive Binding where
  | transformedCO2 | carbonDerivedFromCO2 | physicalRetention | noCO2Intermediate
  deriving DecidableEq, Repr

/-- Arts. 1, 2(1)-(4) and 3(1)(a). Technical findings for the actual process. Capture
    includes processing or purification where needed. Utilisation uses the captured gas
    as feedstock for goods or materials, including derivatives and intermediates. -/
structure Process where
  gas : GreenhouseGas
  capturedByTechnologyFromETSActivity : Bool
  utilisedAsFeedstock : Bool
  activelyControlled : Bool
  allowsMeasurementAndDetermination : Bool
  binding : Binding
  deriving Repr

/-- Art. 3(1)(a). Physical retention and manufacture directly from other carbon sources
    do not bind captured CO2 within the meaning of this Regulation. -/
def Process.qualifies (p : Process) : Bool :=
  p.gas == .co2 && p.capturedByTechnologyFromETSActivity && p.utilisedAsFeedstock &&
    p.activelyControlled && p.allowsMeasurementAndDetermination &&
    (p.binding == .transformedCO2 || p.binding == .carbonDerivedFromCO2)

/-- Art. 3(1)(b). For an assessment of permanence, supply all normal use and end-of-life
    pathways. The two mandatory first entries prevent empty evidence from passing. -/
structure Lifecycle where
  typicalUse : Pathway
  prevailingTreatment : Pathway
  otherNormalPaths : List Pathway
  allNormalPathsIdentified : Bool
  deriving Repr

/-- Art. 3(1)(b). Every normal route matters, including each additional disposal route. -/
def Lifecycle.permanent (l : Lifecycle) : Bool :=
  l.allNormalPathsIdentified && l.typicalUse.permanent && l.prevailingTreatment.permanent &&
    l.otherNormalPaths.all Pathway.permanent

/-- Art. 3(1)(a). Quantities are kg CO2 equivalent chemically fixed in the relevant
    product lot. The gross reading includes the disjoint amounts already present, naturally
    absorbed after utilisation and otherwise unattributable to the qualifying feedstock. -/
structure CarbonBalance where
  grossKg : Nat
  presentBeforeKg : Nat
  naturallyAbsorbedAfterKg : Nat
  otherUnattributableKg : Nat := 0
  deriving Repr

/-- Art. 3(1)(a). Count only the net attributable amount. Inconsistent measurements
    have no determined amount. A measured zero is a determinate result. -/
def CarbonBalance.attributable (c : CarbonBalance) : Option Nat :=
  let excluded := c.presentBeforeKg + c.naturallyAbsorbedAfterKg + c.otherUnattributableKg
  if excluded ≤ c.grossKg then some (c.grossKg - excluded) else none

/-- Art. 3(2) and Art. 5. Recognition and measured quantity are distinct decisions. -/
inductive Assessment where
  | outsidePeriod | notEligible | amountUndetermined | recognised (kg : Nat)
  deriving DecidableEq, Repr

/-- Arts. 1-3 and 5. Assess a batch at the date the captured gas is utilised. The
    positive list supplies the ordinary class-level permanence finding. The operator
    must establish that its actual product, process and attributable quantity qualify.
    A known additional normal pathway that releases CO2 or can involve high-temperature
    combustion contradicts the express exclusion in Art. 3(1)(b). -/
def assess (utilisedOn : Date) (product : Product) (process : Process)
    (measurement : Option CarbonBalance) : Assessment :=
  if utilisedOn < entryIntoForce then .outsidePeriod
  else if !product.listed || !process.qualifies ||
      !product.additionalNormalPaths.all Pathway.permanent then .notEligible
  else match measurement.bind CarbonBalance.attributable with
    | some kg => .recognised kg
    | none => .amountUndetermined

/-- Art. 3 and Reg. 2018/2066 Art. 49a(1). Same-unit carbon masses in the relevant
    source mixture determine the non-zero-rated fraction. Kilograms of bound CO2
    are apportioned exactly. A mixture without any carbon has no defined fraction. -/
structure CarbonMix where
  nonZeroRated : Nat
  zeroRated : Nat
  deriving Repr

/-- Art. 3, giving effect to Directive Art. 12(3b) through MRR Art. 49a(1) from
    1 January 2025. At an Annex I installation subtract only the non-zero-rated share
    of CO2 that was not emitted. A missing result leaves prior law or incomplete
    measurements open. This is a deduction before rounding, not a second subtraction
    from an annual inventory that has already accounted for the bound CO2. -/
def installationDeductionKg (utilisedOn : Date) (product : Product) (process : Process)
    (measurement : Option CarbonBalance) (annexIAmountNotEmitted : Bool) (mix : CarbonMix) : Option Rat :=
  if utilisedOn < (⟨2025, 1, 1⟩ : Date) then none
  else if !annexIAmountNotEmitted || (mix.nonZeroRated == 0 && 0 < mix.zeroRated) then some 0
  else match assess utilisedOn product process measurement with
    | .outsidePeriod | .amountUndetermined => none
    | .notEligible => some 0
    | .recognised kg =>
      if kg == 0 then some 0
      else if mix.nonZeroRated + mix.zeroRated == 0 then none
      else some ((kg : Rat) * mix.nonZeroRated / (mix.nonZeroRated + mix.zeroRated : Nat))

/-- Art. 4(2). Substantiation is a finding about the quality of the submitted
    evidence. The scientific criteria in Art. 3(1) can support the addition of a
    product which does not yet appear in the Annex. -/
structure UpdateRequest where
  fromCompetentAuthority : Bool
  evidenceDulySupportsFindings : Bool
  process : Process
  lifecycle : Lifecycle
  takenIntoAccount : Bool
  deriving Repr

/-- Art. 4(2). Consideration of a substantiated authority request is obligatory. -/
def UpdateRequest.mustConsider (r : UpdateRequest) : Bool :=
  r.fromCompetentAuthority && r.evidenceDulySupportsFindings && r.process.qualifies && r.lifecycle.permanent

/-- Art. 4(1)-(3). Review of the listed products in light of each statutory source
    of evidence, attention to qualifying requests, amendment when necessary and
    publication of both the results and relevant documentation. The need to amend
    is the Commission's assessment. The act specifies no fixed review interval. -/
structure Review where
  consideredTechnologyAndInnovation : Bool
  consideredMonitoringReportingVerificationImprovements : Bool
  consideredImplementationExperience : Bool
  requests : List UpdateRequest
  updateNecessary : Bool
  annexUpdated : Bool
  resultsPublic : Bool
  relevantDocumentationPublic : Bool
  deriving Repr

/-- Art. 4. Compliance of a review once undertaken, including public availability
    of the results and documentation even when the Annex needs no change. -/
def Review.compliant (r : Review) : Bool :=
  r.consideredTechnologyAndInnovation && r.consideredMonitoringReportingVerificationImprovements &&
    r.consideredImplementationExperience && (r.requests.all fun q => !q.mustConsider || q.takenIntoAccount) &&
    (!r.updateNecessary || r.annexUpdated) && r.resultsPublic && r.relevantDocumentationPublic

/-- Art. 3(1)(a). The net amount and exclusions exactly reconcile to the measured gross. -/
theorem attributable_reconciles (c : CarbonBalance) (kg : Nat) (h : c.attributable = some kg) :
    kg + c.presentBeforeKg + c.naturallyAbsorbedAfterKg + c.otherUnattributableKg = c.grossKg := by
  simp only [CarbonBalance.attributable] at h
  split at h <;> simp_all <;> omega

/-- Art. 3(1)(b). One further normal pathway involving high-temperature combustion
    defeats the permanence finding however many acceptable pathways exist. -/
theorem normal_combustion_defeats_permanence (l : Lifecycle) (p : Pathway)
    (h : p ∈ l.otherNormalPaths) (hot : p.mayUndergoHighTemperatureCombustion = true) :
    l.permanent = false := by
  apply Bool.eq_false_iff.mpr
  intro valid
  have hp := List.all_eq_true.mp (Bool.and_eq_true_iff.mp valid).2 p h
  simp [Pathway.permanent, hot] at hp

/-- Art. 3(2). Even complete process evidence cannot confer Annex recognition on
    an unlisted product. An Art. 4 request has no effect on this decision by itself. -/
theorem unlisted_not_eligible (d : Date) (p : Product) (s : Process) (m : Option CarbonBalance)
    (after : ¬d < entryIntoForce) (unlisted : p.listed = false) :
    assess d p s m = .notEligible := by simp [assess, after, unlisted]

/-- Art. 3 and MRR Art. 49a(1). A wholly zero-rated feed has a zero deduction
    regardless of how much has been bound. Its physical product assessment is separate. -/
theorem zero_rated_feed_no_deduction (d : Date) (p : Product) (s : Process)
    (m : Option CarbonBalance) (notEmitted : Bool) (z : Nat) (hz : 0 < z)
    (after : ¬d < (⟨2025, 1, 1⟩ : Date)) :
    installationDeductionKg d p s m notEmitted ⟨0, z⟩ = some 0 := by
  simp [installationDeductionKg, after, hz]

/-- Art. 4(3). Public results alone cannot satisfy the review duty if the relevant
    documentation is not publicly available. -/
theorem missing_public_documentation (r : Review) (h : r.relevantDocumentationPublic = false) :
    r.compliant = false := by simp [Review.compliant, h]

end EuLaw.Climate.PermanentCCU
