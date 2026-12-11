import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1107/2009: placing of plant protection products on the market

Source: consolidated version 02009R1107-20260616 (16 June 2026, the latest on CELLAR on
11 December 2026), ELI <http://data.europa.eu/eli/reg/2009/1107/2026-06-16>, retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/02009R1107-20260616>).

Amendments checked: M1 Regulation (EU) No 518/2013 (Croatia in Annex I), M2 652/2014, M3
2017/625 (official controls), M4 Commission Regulation (EU) 2017/1432 (Annex II point 5,
low-risk criteria), M5 2018/605 (endocrine disruptor criteria, Annex II points 3.6.5 and
3.8.2), M6 2019/1009, M7 Regulation (EU) 2019/1381 (transparency: Arts. 7(1) and (3), 10, 15(1),
16 and 63; public access to dossiers and confidentiality requests), M8 2021/383, M9 2022/1438
(micro-organisms in Annex II) and M10 Commission Regulation (EU) 2026/1120 (co-formulants in
Annex III). None of them changes the periods and time limits modelled here; the transparency
rules of 2019/1381 are not modelled (only cited).

## Status of the law on 11 December 2026

* CELLAR lists no amending act after Commission Regulation (EU) 2026/1120 (checked by SPARQL on
  11 December 2026), so the consolidated version above is current.
* The Commission's food and feed safety simplification omnibus proposal (December 2025, notified
  to the WTO on 29 January 2026) would amend this Regulation, notably by making an unlimited
  approval period the default for active substances; the Council has a mandate for negotiations
  with the European Parliament. It is a pending proposal, not in force, and is not modelled:
  the approval periods below are those of the Regulation in force.

## Corrections to the brief

* Art. 5: a **first** approval is for at most **10** years, not 15. The 15-year caps are the
  renewal (Art. 14(2)) and the low-risk approval (Art. 22(1)). A candidate for substitution is
  approved and renewed for at most 7 years each time (Art. 24(1)); an Art. 4(7) substance for
  at most 5 years, first approval and renewal (Arts. 4(7) and 14(2)); a basic substance for an
  unlimited period (Art. 23(1)).
* Art. 59(1): data protection is 10 years, 13 years for low-risk products (Art. 47); each
  qualifying minor-use extension adds 3 months; the total never exceeds 13 years, or
  **15 years** for low-risk products. Studies for a renewal or review are protected for
  30 months.

## What is modelled

* Approval of active substances (Chapter II): the hazard-based ("cut-off") criteria of
  Annex II points 3.6.2 (mutagen 1A/1B), 3.6.3 (carcinogen 1A/1B), 3.6.4 (reprotoxic 1A/1B),
  3.6.5 (endocrine disruptor for humans), 3.7 (POP, PBT, vPvB) and 3.8.2 (endocrine disruptor
  for non-target organisms), with the "negligible exposure" exception of 3.6.3 to 3.6.5 and
  3.8.2; the two-stage assessment of Art. 4(1) and Art. 11(2); the Art. 4(7) derogation and
  its exclusions; candidates for substitution (Art. 24, Annex II point 4); low-risk
  substances (Art. 22, Annex II point 5.1); basic substances (Art. 23); approval periods
  (Arts. 4(7), 5, 14(2), 22, 23, 24); renewal application three years before expiry
  (Art. 15(1)); grace periods (Art. 20(2)).
* Approval procedure time limits: Arts. 9(1) and (2), 11(1) and (3), 12(1) to (3), 13(1),
  21(2), 23(4).
* Products (Chapter III): authorisation requirement and its exemptions (Art. 28), the
  requirements of Art. 29(1) as inputs (with C-616/17 Blaise), duration (Art. 32(1)), the
  zones of Annex I (Art. 3(17)), uses evaluated for all zones (Arts. 33(2)(b) and 40(1)(c)),
  zonal examination time limits (Art. 37), mutual recognition (Arts. 40 to 42), renewal time
  limits (Art. 43(2) and (5)), grace periods (Art. 46), low-risk products (Art. 47),
  comparative assessment (Art. 50), parallel trade (Art. 52), emergency authorisations
  (Art. 53).
* Data protection (Art. 59).

## Case law

C-616/17 Blaise (Grand Chamber, 1 October 2019): the examination of the questions "revealed
nothing capable of affecting the validity" of the Regulation (operative part). Grounds 63 to
75: approval (Chapter II) and authorisation (Chapter III) are closely linked, authorisation
presupposing approval of the active substances (Art. 29(1)(a)); the authorisation procedure
must include an assessment of the cumulative effects of the active substances and their
effects combined with the other constituents (Arts. 4(3), 29(1)(e) and 29(6)).

## Assumptions

* The hazard classes, the "negligible exposure" findings, the other approval criteria
  (Art. 4(1) to (3), Annex II points 2 and 3 other than the cut-offs), the Annex II point 4
  indicators and the Annex II point 5 classifications are inputs.
* A substance that meets both a criterion of Annex II point 4 and the low-risk criteria is
  treated as a candidate for substitution (the stricter period). In practice the two hardly
  overlap: a carcinogen, reprotoxic or endocrine disruptor is never low-risk (point 5.1.1).
* Annex I as consolidated still lists the United Kingdom in Zone B (Centre); since
  1 February 2020 it is not a Member State and is left out: 27 Member States, 6 + 12 + 9.
  Northern Ireland under the Windsor Framework is not modelled.
* Art. 40(1)(b): "within the same zone" is read as the zone of the Member State applied to.
* Extensions of time limits (Arts. 11(3), 37(1), 47(3): additional period of at most
  6 months ceasing on receipt; Art. 12(3): additional information) are added in days to the
  last day of the basic period; Art. 3(4) of Regulation 1182/71 then moves the end to the next
  working day. Interruptions under Art. 52(2) shift the start of the 45 working days.
* Art. 32(1): the authorisation ends at the latest one year after the earliest expiry of the
  approval of its active substances (the approval is taken as not renewed).
* Art. 20(2): for a non-renewal on health or environmental grounds that are not "immediate
  concerns", no limit on the grace period is modelled.

Not modelled: dossiers and confidentiality (Arts. 7, 8, 10, 16, 63, as amended by 2019/1381),
work programmes (Arts. 17 to 19), safeners, synergists and co-formulants (Arts. 25 to 27,
Annex III), provisional authorisations (Art. 30, applicable until 14 June 2016), the contents
of authorisations (Art. 31), equivalence (Art. 38), withdrawal (Arts. 44, 45), GMOs (Art. 48),
treated seeds (Art. 49), minor uses (Art. 51) other than their effect on data protection,
research (Art. 54), use, information and adjuvants (Arts. 55 to 58), data sharing
(Arts. 60 to 62), packaging, labelling, advertising, controls, penalties and fees (Chapters VII
to X), transitional and final provisions.
-/

namespace EuLaw.Chemicals.PlantProtection

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Hazard classes (Annex II points 3.6 to 3.8) -/

/-- Annex II points 3.6.2 to 3.6.4 and 5.1.1(a): a hazard category for carcinogenicity,
    mutagenicity or reproductive toxicity under Regulation (EC) No 1272/2008. -/
inductive CmrCategory where
  | cat1A
  | cat1B
  | cat2
  deriving DecidableEq, Repr

/-- Annex II points 3.6.2 to 3.6.4: classified in category 1A or 1B. -/
def cat1 : Option CmrCategory → Bool
  | some .cat1A | some .cat1B => true
  | _ => false

/-- Annex II points 3.6 to 3.8, point 4 and point 5.1.1, and Art. 4(7): the hazard profile of
    an active substance, safener or synergist. `negligibleHumanExposure` is the exception of
    points 3.6.3 to 3.6.5 (closed systems, residues not above the default MRL);
    `negligibleNonTargetExposure` that of point 3.8.2. -/
structure Hazards where
  mutagen : Option CmrCategory := none
  carcinogen : Option CmrCategory := none
  /-- Art. 4(7) second subparagraph: carcinogen category 1B "without a threshold". -/
  carcinogenNoThreshold : Bool := false
  reprotoxic : Option CmrCategory := none
  edHumans : Bool := false
  edNonTarget : Bool := false
  pop : Bool := false
  pbt : Bool := false
  vpvb : Bool := false
  negligibleHumanExposure : Bool := false
  negligibleNonTargetExposure : Bool := false
  deriving DecidableEq, Repr

/-- Annex II point 3.6.2: mutagen category 1A or 1B; no exception for negligible exposure. -/
def failsMutagen (h : Hazards) : Bool := cat1 h.mutagen

/-- Annex II point 3.6.3: carcinogen category 1A or 1B, unless human exposure is negligible. -/
def failsCarcinogen (h : Hazards) : Bool := cat1 h.carcinogen && !h.negligibleHumanExposure

/-- Annex II point 3.6.4: toxic for reproduction category 1A or 1B, unless human exposure is
    negligible. -/
def failsReprotoxic (h : Hazards) : Bool := cat1 h.reprotoxic && !h.negligibleHumanExposure

/-- Annex II point 3.6.5 (as amended by Regulation 2018/605): endocrine disrupting properties
    that may cause adverse effects in humans, unless human exposure is negligible. -/
def failsEdHumans (h : Hazards) : Bool := h.edHumans && !h.negligibleHumanExposure

/-- Annex II points 3.7.1 to 3.7.3: POP, PBT or vPvB; no exception for negligible exposure. -/
def failsEnvironmental (h : Hazards) : Bool := h.pop || h.pbt || h.vpvb

/-- Annex II point 3.8.2: endocrine disrupting properties that may cause adverse effects on
    non-target organisms, unless their exposure is negligible. -/
def failsEdNonTarget (h : Hazards) : Bool := h.edNonTarget && !h.negligibleNonTargetExposure

/-- Annex II points 3.6.2 to 3.6.5, 3.7 and 3.8.2: the substance meets a hazard-based
    ("cut-off") criterion, so that it cannot be approved under Art. 4(1). -/
def cutOff (h : Hazards) : Bool :=
  failsMutagen h || failsCarcinogen h || failsReprotoxic h || failsEdHumans h ||
    failsEnvironmental h || failsEdNonTarget h

/-- Art. 4(1) second subparagraph and Art. 11(2) third subparagraph: the criteria of points
    3.6.2 to 3.6.4 and 3.7 of Annex II are assessed first; if one is not satisfied, the draft
    assessment report is limited to those parts. -/
def failsFirstStage (h : Hazards) : Bool :=
  failsMutagen h || failsCarcinogen h || failsReprotoxic h || failsEnvironmental h

/-- Art. 4(7) first subparagraph: the derogation sets aside only points 3.6.3, 3.6.4, 3.6.5
    and 3.8.2 of Annex II, so a mutagen (3.6.2) or a POP, PBT or vPvB (3.7) is never covered. -/
def onlyDerogableCutOffs (h : Hazards) : Bool := !failsMutagen h && !failsEnvironmental h

/-- Art. 4(7) second subparagraph: the derogation does not apply to substances classified as
    carcinogenic 1A, carcinogenic 1B without a threshold or toxic for reproduction 1A. -/
def excludedFromDerogation (h : Hazards) : Bool :=
  h.carcinogen == some .cat1A || (h.carcinogen == some .cat1B && h.carcinogenNoThreshold) ||
    h.reprotoxic == some .cat1A

/-! ## Candidates for substitution and low-risk substances (Annex II points 4 and 5) -/

/-- Annex II point 4, first four indents: the indicators of a candidate for substitution that
    do not follow from the hazard classes. -/
structure SubstitutionIndicators where
  /-- ADI, ARfD or AOEL significantly lower than most approved substances in the group. -/
  lowReferenceValues : Bool := false
  /-- Meets two of the three PBT criteria. -/
  twoPbtCriteria : Bool := false
  /-- Concern linked to the nature of the critical effects (e.g. developmental neurotoxic). -/
  criticalEffectsConcern : Bool := false
  /-- A significant proportion of non-active isomers. -/
  nonActiveIsomers : Bool := false
  deriving DecidableEq, Repr

/-- Annex II point 4 and Art. 24(1): a candidate for substitution. The last three indents
    (carcinogen 1A/1B, reprotoxic 1A/1B, endocrine disruptor for humans "if the substance has
    not been excluded" under points 3.6.3 to 3.6.5) follow from the hazard classes. -/
def isCandidateForSubstitution (h : Hazards) (s : SubstitutionIndicators) : Bool :=
  s.lowReferenceValues || s.twoPbtCriteria || s.criticalEffectsConcern || s.nonActiveIsomers ||
    cat1 h.carcinogen || cat1 h.reprotoxic || h.edHumans

/-- Annex II point 5 (as replaced by Regulation 2017/1432) and Art. 22(1): inputs for the
    low-risk assessment. -/
structure LowRiskData where
  /-- Annex II points 5.2 and 5.3: micro-organisms and viruses follow other criteria. -/
  isMicroOrganism : Bool := false
  /-- Annex II points 5.2 and 5.3: the micro-organism criteria are met (input). -/
  microOrganismLowRisk : Bool := false
  /-- Annex II point 5.1.1(a) other classifications (sensitisers, acute toxicity 1 to 3, STOT,
      aquatic 1, explosive, skin corrosive), (b) priority substance, (d) neurotoxic or
      immunotoxic effects. -/
  otherExclusion : Bool := false
  /-- Annex II point 5.1.2: half-life in soil, in days. -/
  soilHalfLifeDays : Nat := 0
  /-- Annex II point 5.1.2: bio-concentration factor. -/
  bioconcentrationFactor : Nat := 0
  /-- Annex II point 5.1.2 second sentence: naturally occurring substance. -/
  naturallyOccurring : Bool := false
  /-- Art. 22(1): products containing it may be expected to pose only a low risk (Art. 47(1)). -/
  productsLowRisk : Bool := false
  deriving DecidableEq, Repr

/-- Annex II point 5.1.2: persistent (half-life in soil above 60 days) or bio-concentration
    factor above 100. -/
def persistentOrBioaccumulative (l : LowRiskData) : Bool :=
  decide (l.soilHalfLifeDays > 60) || decide (l.bioconcentrationFactor > 100)

/-- Annex II point 5.1.1(a) and (c): any CMR classification (categories 1A, 1B or 2) or an
    endocrine disruptor excludes the low-risk status. -/
def lowRiskExcludedByHazards (h : Hazards) : Bool :=
  h.mutagen.isSome || h.carcinogen.isSome || h.reprotoxic.isSome || h.edHumans || h.edNonTarget

/-- Art. 22(1) and Annex II point 5: the substance qualifies as a low-risk active substance. For
    a substance other than a micro-organism, none of the exclusions of point 5.1.1 applies, and
    under point 5.1.2 it is neither persistent nor bioaccumulative unless naturally occurring. -/
def qualifiesLowRisk (h : Hazards) (l : LowRiskData) : Bool :=
  l.productsLowRisk &&
    (if l.isMicroOrganism then l.microOrganismLowRisk
     else !lowRiskExcludedByHazards h && !l.otherExclusion &&
       (!persistentOrBioaccumulative l || l.naturallyOccurring))

/-! ## Approval routes and periods (Arts. 4, 5, 14, 22, 23 and 24) -/

/-- Arts. 4 and 22 to 24: an active substance with its assessment inputs. -/
structure ActiveSubstance where
  hazards : Hazards := {}
  /-- Art. 4(1) to (3) and Annex II points 2 and 3 other than the cut-off criteria. -/
  otherCriteriaMet : Bool
  substitution : SubstitutionIndicators := {}
  lowRisk : LowRiskData := {}
  /-- Art. 4(7): necessary to control a serious danger to plant health which cannot be
      contained by other available means, including non-chemical methods. -/
  seriousPlantHealthDanger : Bool := false
  /-- Art. 4(7): use subject to risk mitigation measures minimising exposure. -/
  riskMitigation : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 4(1), 4(7), 22 and 24: the route under which an active substance is approved. -/
inductive Route where
  /-- Arts. 4(1) and 5. -/
  | standard
  /-- Art. 22. -/
  | lowRisk
  /-- Art. 24. -/
  | candidateForSubstitution
  /-- Art. 4(7). -/
  | derogation
  deriving DecidableEq, Repr

/-- Art. 4(7): the conditions of the derogation are met (serious danger, risk mitigation, only
    derogable cut-offs, no excluded classification). -/
def derogationAvailable (s : ActiveSubstance) : Bool :=
  s.seriousPlantHealthDanger && s.riskMitigation && onlyDerogableCutOffs s.hazards &&
    !excludedFromDerogation s.hazards

/-- Arts. 4, 22 and 24 with Annex II points 3 to 5: the approval route, or `none` when the
    substance cannot be approved. A substance meeting a cut-off criterion can only be approved
    under Art. 4(7); otherwise it is a candidate for substitution (Art. 24), a low-risk
    substance (Art. 22) or an ordinary substance (Art. 5). -/
def route (s : ActiveSubstance) : Option Route :=
  if s.otherCriteriaMet then
    if cutOff s.hazards then
      if derogationAvailable s then some .derogation else none
    else if isCandidateForSubstitution s.hazards s.substitution then some .candidateForSubstitution
    else if qualifiesLowRisk s.hazards s.lowRisk then some .lowRisk
    else some .standard
  else none

/-- Arts. 4, 23 and 24: an approval, either of an active substance under one of the routes or
    of a basic substance (Art. 23). -/
inductive Approval where
  | active (r : Route)
  | basic
  deriving DecidableEq, Repr

/-- Arts. 4(7), 5, 14(2), 22(1), 23(1) and 24(1): the maximum approval period in years, for a
    first approval (`renewal = false`) or a renewal; `none` for the unlimited period of a basic
    substance. Low-risk substances are renewed under Art. 14(2), which Art. 22(2) applies. -/
def capYears : Approval → (renewal : Bool) → Option Nat
  | .active .standard, false => some 10
  | .active .standard, true => some 15
  | .active .lowRisk, _ => some 15
  | .active .candidateForSubstitution, _ => some 7
  | .active .derogation, _ => some 5
  | .basic, _ => none

/-- Arts. 4(7), 5, 14(2), 22(1), 23(1) and 24(1): an approval period of `years` is lawful. -/
def periodLawful (a : Approval) (renewal : Bool) (years : Nat) : Bool :=
  match capYears a renewal with
  | some n => decide (years ≤ n)
  | none => true

/-- Art. 15(1) (as amended by Regulation 2019/1381): the renewal application is submitted no
    later than three years before the expiry of the approval. -/
def renewalApplicationTimely (application expiry : Date) : Bool :=
  decide (application.addMonths 36 ≤ expiry)

/-! ## Basic substances (Art. 23) -/

/-- Art. 23(1) and (2): a candidate basic substance. -/
structure BasicSubstance where
  /-- Art. 23(1)(a). -/
  substanceOfConcern : Bool
  /-- Art. 23(1)(b): inherent capacity to cause endocrine disrupting, neurotoxic or
      immunotoxic effects. -/
  inherentEdNeuroImmuno : Bool
  /-- Art. 23(1)(c): predominantly used for plant protection purposes. -/
  predominantlyPlantProtection : Bool
  /-- Art. 23(1)(d): placed on the market as a plant protection product. -/
  placedAsProduct : Bool
  /-- Art. 23(1) third subparagraph: a foodstuff within Art. 2 of Regulation 178/2002. -/
  foodstuff : Bool
  /-- Art. 23(2): evaluations under other Union legislation show no harmful effect. -/
  otherEvaluationsShowNoHarm : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): the substance is a basic substance; a foodstuff is always one. -/
def isBasic (b : BasicSubstance) : Bool :=
  b.foodstuff ||
    (!b.substanceOfConcern && !b.inherentEdNeuroImmuno && !b.predominantlyPlantProtection &&
      !b.placedAsProduct)

/-- Art. 23(1) and (2): a basic substance is approved where the other evaluations show no
    harmful effect, by way of derogation from Art. 4, for an unlimited period. -/
def basicApprovable (b : BasicSubstance) : Bool := isBasic b && b.otherEvaluationsShowNoHarm

/-! ## Time limits of the approval procedure (Arts. 9 to 13, 21 and 23) -/

/-- Art. 9(1): the rapporteur Member State acknowledges receipt and checks admissibility
    within 45 days of receiving the application (day number, Regulation 1182/71). -/
def admissibilityDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 45)

/-- Art. 9(2): the period for submitting missing elements is at most 3 months. -/
def maxMissingElementsMonths : Nat := 3

/-- Arts. 11(3), 37(1) and 47(3): an additional period set for further information, which is at
    most 6 months and ceases when the information is received. -/
structure AdditionalPeriod where
  setOn : Date
  grantedUntil : Date
  receivedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Arts. 11(3), 37(1) and 47(3): the additional period does not exceed `maxMonths` months. -/
def AdditionalPeriod.lawful (p : AdditionalPeriod) (maxMonths : Nat) : Bool :=
  decide (p.grantedUntil ≤ p.setOn.addMonths maxMonths)

/-- Arts. 11(3), 37(1) and 47(3): the days by which the basic period is extended, from the
    setting of the additional period until receipt of the information, or until its end if
    nothing is received. -/
def AdditionalPeriod.days (p : AdditionalPeriod) : Nat :=
  let stop := match p.receivedOn with
    | some r => min r.toDays p.grantedUntil.toDays
    | none => p.grantedUntil.toDays
  stop - p.setOn.toDays

/-- Arts. 11(3), 37(1), 47(3) and 12(2) and (3): the end of a basic period `p` running from
    `start`, extended by `ext` days, moved to the next working day (Art. 3(4) of Regulation
    1182/71). -/
def extendedEnd (hol : List Date) (start : Date) (p : Period) (ext : Nat) : Nat :=
  nextWorkingDay hol (p.lastDay start + ext)

/-- Art. 11(1) and (3): the draft assessment report is due within 12 months of the
    admissibility notification of Art. 9(3), extended by the additional period (at most
    6 months). -/
def darDeadline (hol : List Date) (notification : Date) (ext : Nat) : Nat :=
  extendedEnd hol notification (.months 12) ext

/-- Art. 11(3): the additional period for the draft assessment report is at most 6 months. -/
def maxDarExtensionMonths : Nat := 6

/-- Art. 12(1): the Authority circulates the draft assessment report at the latest 30 days
    after its receipt. -/
def darCirculationDeadline (hol : List Date) (darReceipt : Date) : Nat :=
  periodEnd hol darReceipt (.days 30)

/-- Art. 12(1) third subparagraph: 60 days for written comments. -/
def commentsPeriodDays : Nat := 60

/-- Art. 12(3): at most 90 days for the applicant to supply additional information. -/
def maxApplicantInfoDays : Nat := 90

/-- Art. 12(3): the rapporteur Member State assesses it within 60 days of receipt. -/
def maxRmsAssessmentDays : Nat := 60

/-- Art. 12(2) and (3): the Authority adopts its conclusion within 120 days of the end of the
    comments period, 150 days with an expert consultation, extended by `ext` days for additional
    information (until the additional assessment is received). -/
def efsaConclusionDeadline (hol : List Date) (commentsEnd : Date) (consultation : Bool)
    (ext : Nat) : Nat :=
  extendedEnd hol commentsEnd (.days (if consultation then 150 else 120)) ext

/-- Art. 13(1): the Commission presents the review report and a draft Regulation within six
    months of receiving the conclusion of the Authority. -/
def reviewReportDeadline (hol : List Date) (conclusionReceipt : Date) : Nat :=
  periodEnd hol conclusionReceipt (.months 6)

/-- Arts. 21(2) and 23(4): the Authority gives its opinion within three months of the request. -/
def efsaOpinionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-! ## Grace periods (Arts. 20(2) and 46) -/

/-- Arts. 20(2) and 46: the reason for non-renewal, withdrawal or amendment. -/
inductive Reason where
  /-- Not concerning the protection of health or the environment. -/
  | notHealthOrEnvironment
  /-- Health or environment, but not "immediate concerns". -/
  | healthOrEnvironment
  /-- Art. 20(2) second subparagraph: immediate concerns for human or animal health or the
      environment. -/
  | immediateConcern
  deriving DecidableEq, Repr

/-- Arts. 20(2) and 46: a grace period, in months, for sale and distribution and then for
    disposal, storage and use of existing stocks. -/
structure GracePeriod where
  saleMonths : Nat
  useMonths : Nat
  deriving DecidableEq, Repr

/-- Arts. 20(2) and 46: at most 6 months for sale and distribution plus 1 year for disposal,
    storage and use where the reasons do not concern health or the environment; immediate
    withdrawal (no grace period) for immediate concerns (Art. 20(2) second subparagraph). -/
def graceLawful (r : Reason) (g : GracePeriod) : Bool :=
  match r with
  | .notHealthOrEnvironment => decide (g.saleMonths ≤ 6) && decide (g.useMonths ≤ 12)
  | .healthOrEnvironment => true
  | .immediateConcern => g.saleMonths == 0 && g.useMonths == 0

/-! ## Zones (Art. 3(17) and Annex I) -/

/-- Annex I: the Member States (Greece as `EL`; write `.LT` for Lithuania). -/
inductive MemberState where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | EL | HU | IE
  | IT | LV | LT | LU | MT | NL | PL | PT | RO | SK | SI | ES | SE
  deriving DecidableEq, Repr

/-- Annex I: the 27 Member States. -/
def allMemberStates : List MemberState :=
  [.AT, .BE, .BG, .HR, .CY, .CZ, .DK, .EE, .FI, .FR, .DE, .EL, .HU, .IE,
   .IT, .LV, .LT, .LU, .MT, .NL, .PL, .PT, .RO, .SK, .SI, .ES, .SE]

/-- Art. 3(17) and Annex I: the three zones. -/
inductive Zone where
  | north
  | centre
  | south
  deriving DecidableEq, Repr

/-- Annex I: the three zones in order. -/
def allZones : List Zone := [.north, .centre, .south]

/-- Annex I (as amended by Regulation 518/2013), in its order: Zone A (North), Zone B (Centre,
    without the United Kingdom) and Zone C (South). -/
def zoneMembers : Zone → List MemberState
  | .north => [.DK, .EE, .LV, .LT, .FI, .SE]
  | .centre => [.BE, .CZ, .DE, .IE, .LU, .HU, .NL, .AT, .PL, .RO, .SI, .SK]
  | .south => [.BG, .EL, .ES, .FR, .HR, .IT, .CY, .MT, .PT]

/-- Annex I: the zone of a Member State. -/
def zoneOf : MemberState → Zone
  | .DK | .EE | .LV | .LT | .FI | .SE => .north
  | .BE | .CZ | .DE | .IE | .LU | .HU | .NL | .AT | .PL | .RO | .SI | .SK => .centre
  | .BG | .EL | .ES | .FR | .HR | .IT | .CY | .MT | .PT => .south

/-- Arts. 33(2)(b) and 40(1)(c): kinds of use. Greenhouses, post-harvest treatment, treatment of
    empty storage rooms or containers and seed treatment are evaluated by one Member State for
    all zones. -/
inductive UseKind where
  | field
  | greenhouse
  | postHarvest
  | emptyStorage
  | seedTreatment
  deriving DecidableEq, Repr

/-- Arts. 33(2)(b) and 40(1)(c): the use is evaluated taking account of all zones. -/
def allZonesUse (u : UseKind) : Bool := u != .field

/-! ## Authorisation of products (Arts. 28, 29 and 32) -/

/-- Art. 28(2): situations in which no authorisation is required. -/
inductive Situation where
  /-- Art. 28(1): ordinary placing on the market or use. -/
  | ordinary
  /-- Art. 28(2)(b) and Art. 54: research or development with a trial permit. -/
  | research (permit : Bool)
  /-- Art. 28(2)(c): production, storage or movement for use in another Member State. -/
  | forOtherMemberState (authorisedThere inspections : Bool)
  /-- Art. 28(2)(d): production, storage or movement for use in a third country. -/
  | forThirdCountry (inspections : Bool)
  /-- Art. 28(2)(e) and Art. 52: a parallel trade permit has been granted. -/
  | parallelTrade (permit : Bool)
  deriving DecidableEq, Repr

/-- Art. 28(2)(a): a product containing exclusively basic substances. -/
def onlyBasicSubstances (subs : List (Option Approval)) : Bool :=
  !subs.isEmpty && subs.all (· == some .basic)

/-- Art. 28(2): no authorisation is required. -/
def exempt (subs : List (Option Approval)) : Situation → Bool
  | .ordinary => onlyBasicSubstances subs
  | .research p => onlyBasicSubstances subs || p
  | .forOtherMemberState a i => onlyBasicSubstances subs || (a && i)
  | .forThirdCountry i => onlyBasicSubstances subs || i
  | .parallelTrade p => onlyBasicSubstances subs || p

/-- Art. 28(1): a product is placed on the market or used only if authorised, unless exempt
    under Art. 28(2) or covered by an emergency authorisation (Art. 53(1)). -/
def mayBePlacedOnMarket (subs : List (Option Approval)) (sit : Situation)
    (authorised emergency : Bool) : Bool :=
  authorised || emergency || exempt subs sit

/-- Art. 29(1): the assessment of a product; each active substance, safener or synergist is
    given with its approval (`none` if not approved). -/
structure ProductAssessment where
  substances : List (Option Approval)
  /-- Art. 29(1)(b): equivalence of a different source (Art. 38). -/
  sourceEquivalent : Bool := true
  /-- Art. 29(1)(c): a co-formulant is listed in Annex III. -/
  coformulantInAnnexIII : Bool := false
  /-- Art. 29(1)(d). -/
  exposureMinimised : Bool := true
  /-- Art. 29(1)(e): Art. 4(3), cumulative effects included (C-616/17). -/
  meetsArt4_3 : Bool := true
  /-- Art. 29(1)(f) and (g). -/
  analyticalMethods : Bool := true
  /-- Art. 29(1)(h). -/
  physChemAcceptable : Bool := true
  /-- Art. 29(1)(i). -/
  mrlsSet : Bool := true
  deriving DecidableEq, Repr

/-- Art. 29(1)(a): all active substances, safeners and synergists are approved. -/
def allApproved (subs : List (Option Approval)) : Bool := subs.all Option.isSome

/-- Art. 29(1)(a) to (i), read with C-616/17 Blaise (paras. 64 and 71 to 75): the requirements
    for authorisation; the assessment under point (e) covers cumulative and synergistic effects
    of the constituents. -/
def meetsArt29 (p : ProductAssessment) : Bool :=
  !p.substances.isEmpty && allApproved p.substances && p.sourceEquivalent &&
    !p.coformulantInAnnexIII && p.exposureMinimised && p.meetsArt4_3 && p.analyticalMethods &&
    p.physChemAcceptable && p.mrlsSet

/-- Art. 32(1): the authorisation runs at most one year beyond the earliest expiry of the
    approval of its active substances (`none` for an empty list). -/
def maxAuthorisationEnd (approvalExpiries : List Date) : Option Date :=
  match approvalExpiries with
  | [] => none
  | d :: ds => some ((ds.foldl (fun a b => if b ≤ a then b else a) d).addMonths 12)

/-! ## Zonal procedure and mutual recognition (Arts. 37, 40 to 43) -/

/-- Art. 37(1) and (2): the zonal rapporteur decides within 12 months of receiving the
    application; `ext` is the additional period (at most 6 months, Art. 37(1)) plus the days during
    which the time limit is suspended for an equivalence assessment under Art. 38 (Art. 37(2)). -/
def zonalDecisionDeadline (hol : List Date) (receipt : Date) (ext : Nat) : Nat :=
  extendedEnd hol receipt (.months 12) ext

/-- Art. 37(3): for the same product and uses as in the Art. 8 dossier, the decision is due at
    the latest six months after the active substance is approved. -/
def newSubstanceDecisionDeadline (hol : List Date) (approval : Date) : Nat :=
  periodEnd hol approval (.months 6)

/-- Art. 37(4): the other Member States concerned decide within 120 days of receiving the
    assessment report and the copy of the authorisation. -/
def concernedStatesDeadline (hol : List Date) (reportReceipt : Date) : Nat :=
  periodEnd hol reportReceipt (.days 120)

/-- Art. 42(2): the Member State applied to under Art. 40 decides within 120 days. -/
def mutualRecognitionDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 120)

/-- Art. 43(2): the holder submits the information within 3 months of the renewal of the
    approval of the active substance. -/
def renewalInfoDeadline (hol : List Date) (approvalRenewal : Date) : Nat :=
  periodEnd hol approvalRenewal (.months 3)

/-- Art. 43(5): Member States decide on the renewal of the authorisation at the latest
    12 months after the renewal of the approval. -/
def authorisationRenewalDeadline (hol : List Date) (approvalRenewal : Date) : Nat :=
  periodEnd hol approvalRenewal (.months 12)

/-- Art. 40(1): a mutual recognition application. -/
structure MRApplication where
  reference : MemberState
  target : MemberState
  use : UseKind
  /-- Art. 40(1)(b): the reference authorisation is already used for mutual recognition in
      another Member State of the target's zone. -/
  usedInTargetZone : Bool := false
  deriving DecidableEq, Repr

/-- Art. 40(1)(a) to (c): the application is admissible under the mutual recognition procedure:
    same zone (a), a different zone not yet used in the target's zone (b), or an all-zones use
    regardless of zone (c). -/
def mrEligible (a : MRApplication) : Bool :=
  a.reference != a.target &&
    (zoneOf a.reference == zoneOf a.target || !a.usedInTargetZone || allZonesUse a.use)

/-- Art. 40(1)(b) and Art. 41(2)(a): the application relies on point (b) (a different zone, not
    an all-zones use). -/
def crossZone (a : MRApplication) : Bool :=
  zoneOf a.reference != zoneOf a.target && !allZonesUse a.use

/-- Art. 41: the outcome of a mutual recognition application. -/
inductive MROutcome where
  /-- Art. 41(1): authorise under the same conditions (save Art. 36(3)). -/
  | mustAuthorise
  /-- Art. 41(2): the Member State "may" authorise. -/
  | mayAuthorise
  /-- Art. 40(1): not eligible. -/
  | notEligible
  deriving DecidableEq, Repr

/-- Art. 41(1) and (2): the Member State must authorise under the same conditions, except where
    the application is cross-zone (a), the product contains a candidate for substitution (b),
    Art. 30 was applied (c) or it contains an Art. 4(7) substance (d). -/
def mrOutcome (a : MRApplication) (subs : List (Option Approval)) (art30 : Bool) : MROutcome :=
  if !mrEligible a then .notEligible
  else if crossZone a || subs.contains (some (.active .candidateForSubstitution)) || art30 ||
      subs.contains (some (.active .derogation)) then .mayAuthorise
  else .mustAuthorise

/-! ## Low-risk products, comparative assessment, parallel trade, emergencies -/

/-- Art. 47(1): a low-risk product check. -/
structure LowRiskProduct where
  substances : List (Option Approval)
  specificRiskMitigationNeeded : Bool := false
  /-- Art. 47(1)(b). -/
  substanceOfConcern : Bool := false
  /-- Art. 47(1)(c). -/
  effective : Bool := true
  /-- Art. 47(1)(d). -/
  noUnnecessarySuffering : Bool := true
  /-- Art. 47(1)(e): points (b), (c) and (f) to (i) of Art. 29(1). -/
  meetsArt29Points : Bool := true
  deriving DecidableEq, Repr

/-- Art. 47(1): all active substances are approved low-risk substances, no specific risk
    mitigation is needed and points (a) to (e) are met. -/
def isLowRiskProduct (p : LowRiskProduct) : Bool :=
  !p.substances.isEmpty && p.substances.all (· == some (.active .lowRisk)) &&
    !p.specificRiskMitigationNeeded && !p.substanceOfConcern && p.effective &&
    p.noUnnecessarySuffering && p.meetsArt29Points

/-- Art. 47(3): the Member State decides on a low-risk product within 120 days, extended by the
    additional period (at most 6 months). -/
def lowRiskDecisionDeadline (hol : List Date) (receipt : Date) (ext : Nat) : Nat :=
  extendedEnd hol receipt (.days 120) ext

/-- Art. 50(1)(a) to (d): the findings of the comparative assessment (Annex IV). -/
structure ComparativeAssessment where
  saferAlternative : Bool
  noSignificantDisadvantage : Bool
  diversityAdequate : Bool
  minorUsesConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 50(1) and (3): a product containing a candidate for substitution is refused or
    restricted where all four findings are made, unless experience must first be acquired. -/
def mustRefuseOrRestrict (c : ComparativeAssessment) (experienceNeeded : Bool) : Bool :=
  !experienceNeeded && c.saferAlternative && c.noSignificantDisadvantage && c.diversityAdequate &&
    c.minorUsesConsidered

/-- Art. 50(3) second subparagraph: an authorisation to acquire experience is granted once, for
    at most five years. -/
def maxExperienceYears : Nat := 5

/-- Art. 50(5): a withdrawal or amendment after a comparative assessment takes effect 3 years
    after the decision, or at the end of the approval of the candidate for substitution if
    earlier. -/
def withdrawalTakesEffect (decision approvalEnd : Date) : Date :=
  if decision.addMonths 36 ≤ approvalEnd then decision.addMonths 36 else approvalEnd

/-- Art. 52(3): the comparison with the reference product. -/
structure ParallelTradeProduct where
  /-- Art. 52(3)(a): same company, associated undertaking or licence, same process. -/
  sameManufacture : Bool
  /-- Art. 52(3)(b): identical specification and content, same type of formulation. -/
  identicalSpecification : Bool
  /-- Art. 52(3)(c): same or equivalent co-formulants and packaging. -/
  equivalentCoformulants : Bool
  /-- Art. 52(10): authorised in the Member State of origin under Art. 53 or 54. -/
  originUnder53or54 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 52(3): the product is identical to the reference product. -/
def isIdentical (p : ParallelTradeProduct) : Bool :=
  p.sameManufacture && p.identicalSpecification && p.equivalentCoformulants

/-- Art. 52(1), (9) and (10): the route open to a product from another Member State. -/
inductive ParallelRoute where
  /-- Art. 52(1) and (2): a parallel trade permit. -/
  | permit
  /-- Art. 52(9): a full authorisation under Art. 29. -/
  | fullAuthorisation
  /-- Art. 52(10): Art. 52 does not apply. -/
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 52(1), (9) and (10): the route for a product authorised in the Member State of origin. -/
def parallelRoute (p : ParallelTradeProduct) : ParallelRoute :=
  if p.originUnder53or54 then .notApplicable
  else if isIdentical p then .permit
  else .fullAuthorisation

/-- Helper for Art. 52(2): the day number `n` working days after day `start` (Art. 2(2) of
    Regulation 1182/71: working days exclude Saturdays, Sundays and public holidays). -/
def addWorkingDays (hol : List Date) (start : Nat) : Nat → Nat
  | 0 => start
  | n + 1 => nextWorkingDay hol (addWorkingDays hol start n + 1)

/-- Art. 52(2): the permit is granted within 45 working days of a complete application; the
    procedure is interrupted for `interruption` days while information is requested from the
    Member State of origin. -/
def parallelPermitDeadline (hol : List Date) (completeApplication : Date) (interruption : Nat) :
    Nat :=
  addWorkingDays hol (completeApplication.toDays + interruption) 45

/-- Art. 52(2): Member States provide each other with the information within 10 working days. -/
def infoExchangeDeadline (hol : List Date) (request : Date) : Nat :=
  addWorkingDays hol request.toDays 10

/-- Art. 52(6): the permit is valid for the duration of the reference authorisation; if the
    reference holder obtains a withdrawal (Art. 45(1)) while Art. 29 is still met, it expires on
    the date the reference authorisation would normally have expired. -/
def permitExpiry (referenceNormalEnd : Date) (referenceEnd : Option Date)
    (voluntaryStillCompliant : Bool) : Date :=
  match referenceEnd with
  | none => referenceNormalEnd
  | some w => if voluntaryStillCompliant then referenceNormalEnd else w

/-- Art. 53(1) and (4): an emergency authorisation. -/
structure EmergencyAuthorisation where
  days : Nat
  /-- Art. 53(1): a danger which cannot be contained by any other reasonable means. -/
  dangerNotContainable : Bool
  /-- Art. 53(1): limited and controlled use. -/
  limitedControlledUse : Bool
  /-- Art. 53(4): contains a GMO whose release is not accepted under Directive 2001/18. -/
  unacceptedGMO : Bool := false
  deriving DecidableEq, Repr

/-- Art. 53(1): an emergency authorisation lasts at most 120 days. -/
def maxEmergencyDays : Nat := 120

/-- Art. 53(1) and (4): the emergency authorisation is lawful. -/
def emergencyLawful (e : EmergencyAuthorisation) : Bool :=
  decide (e.days ≤ maxEmergencyDays) && e.dangerNotContainable && e.limitedControlledUse &&
    !e.unacceptedGMO

/-- Art. 53(2): the Authority gives its opinion within 1 month of the request. -/
def emergencyOpinionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 1)

/-! ## Data protection (Art. 59) -/

/-- Art. 59(1) first and second subparagraphs, (2) and (3): a test or study report is protected
    if necessary for the authorisation, certified GLP or GEP and claimed, unless the applicant has
    a letter of access or the protection has expired for another product. -/
def studyProtected (necessary certified claimed letterOfAccess expiredElsewhere : Bool) : Bool :=
  necessary && certified && claimed && !letterOfAccess && !expiredElsewhere

/-- Art. 59(1) third subparagraph: 10 years (120 months), 13 years (156 months) for low-risk
    products under Art. 47. -/
def baseMonths (lowRisk : Bool) : Nat := if lowRisk then 156 else 120

/-- Art. 59(1) fourth subparagraph: the total never exceeds 13 years (156 months), or 15 years
    (180 months) for low-risk products. -/
def capMonths (lowRisk : Bool) : Nat := if lowRisk then 180 else 156

/-- Art. 59(1) fourth subparagraph: the protection period in months with `n` qualifying minor-use
    extensions, each adding 3 months, up to the cap. -/
def protectionMonths (lowRisk : Bool) (n : Nat) : Nat :=
  min (baseMonths lowRisk + 3 * n) (capMonths lowRisk)

/-- Art. 59(1) fourth subparagraph: a minor-use extension of authorisation (Art. 51(1)). -/
structure MinorUseExtension where
  application : Date
  byHolder : Bool
  extrapolated : Bool
  deriving DecidableEq, Repr

/-- Art. 59(1) fourth subparagraph: an extension counts if not based on extrapolation and applied
    for by the authorisation holder at the latest 5 years after the first authorisation. -/
def qualifies (firstAuthorisation : Date) (e : MinorUseExtension) : Bool :=
  e.byHolder && !e.extrapolated && decide (e.application ≤ firstAuthorisation.addMonths 60)

/-- Art. 59(1) third and fourth subparagraphs: the end of data protection, starting at the date
    of first authorisation in the Member State. -/
def protectionEnd (lowRisk : Bool) (firstAuthorisation : Date)
    (exts : List MinorUseExtension) : Date :=
  firstAuthorisation.addMonths
    (protectionMonths lowRisk (exts.filter (qualifies firstAuthorisation)).length)

/-- Art. 59(1) sixth subparagraph: studies necessary for a renewal or review are protected for
    30 months. -/
def renewalStudyMonths : Nat := 30

/-! ## Theorems: approval -/

/-- Arts. 4(7), 5, 14(2), 22(1) and 24(1): no approval period, first or renewed, exceeds
    15 years. -/
theorem capYears_le_fifteen (a : Approval) (renewal : Bool) (n : Nat)
    (h : capYears a renewal = some n) : n ≤ 15 := by
  cases a with
  | basic => simp [capYears] at h
  | active r => cases r <;> cases renewal <;> simp [capYears] at h <;> omega

/-- Art. 23(1): only a basic substance has an unlimited approval period. -/
theorem capYears_none_iff (a : Approval) (renewal : Bool) :
    capYears a renewal = none ↔ a = .basic := by
  cases a with
  | basic => simp [capYears]
  | active r => cases r <;> cases renewal <;> simp [capYears]

/-- Art. 5: a first approval under the ordinary route is at most 10 years; Art. 14(2): a renewal
    at most 15. -/
theorem standard_caps :
    capYears (.active .standard) false = some 10 ∧ capYears (.active .standard) true = some 15 :=
  ⟨rfl, rfl⟩

/-- Art. 24(1): a candidate for substitution is approved and renewed for at most 7 years. -/
theorem cfs_cap (renewal : Bool) (n : Nat)
    (h : capYears (.active .candidateForSubstitution) renewal = some n) : n ≤ 7 := by
  cases renewal <;> simp [capYears] at h <;> omega

/-- Arts. 4(7) and 14(2): an Art. 4(7) substance is approved and renewed for at most 5 years. -/
theorem derogation_cap (renewal : Bool) (n : Nat)
    (h : capYears (.active .derogation) renewal = some n) : n ≤ 5 := by
  cases renewal <;> simp [capYears] at h <;> omega

/-- Arts. 5 and 22(1): a low-risk first approval may last longer than an ordinary one. -/
theorem lowRisk_first_longer :
    periodLawful (.active .lowRisk) false 15 = true ∧
      periodLawful (.active .standard) false 15 = false := by decide

/-- Arts. 4(7), 5, 14(2), 22(1) and 24(1): a lawful period of an active substance never exceeds
    15 years. -/
theorem periodLawful_le_fifteen (r : Route) (renewal : Bool) (years : Nat)
    (h : periodLawful (.active r) renewal years = true) : years ≤ 15 := by
  cases r <;> cases renewal <;> simp [periodLawful, capYears] at h <;> omega

/-- Art. 4(1) and Annex II: a substance meeting a cut-off criterion is never approved under the
    ordinary, low-risk or substitution routes; only the Art. 4(7) derogation remains. -/
theorem route_of_cutOff (s : ActiveSubstance) (h : cutOff s.hazards = true) :
    route s = none ∨ route s = some .derogation := by
  cases ho : s.otherCriteriaMet <;> cases hd : derogationAvailable s <;> simp [route, ho, hd, h]

/-- Annex II point 3.6.2 and Art. 4(7): a mutagen 1A or 1B is never approved, by any route. -/
theorem route_none_of_mutagen (s : ActiveSubstance) (h : failsMutagen s.hazards = true) :
    route s = none := by
  have hc : cutOff s.hazards = true := by simp [cutOff, h]
  have hd : derogationAvailable s = false := by
    simp [derogationAvailable, onlyDerogableCutOffs, h]
  cases ho : s.otherCriteriaMet <;> simp [route, ho, hc, hd]

/-- Annex II point 3.7 and Art. 4(7): a POP, PBT or vPvB substance is never approved. -/
theorem route_none_of_environmental (s : ActiveSubstance) (h : failsEnvironmental s.hazards = true) :
    route s = none := by
  have hc : cutOff s.hazards = true := by simp [cutOff, h]
  have hd : derogationAvailable s = false := by
    simp [derogationAvailable, onlyDerogableCutOffs, h]
  cases ho : s.otherCriteriaMet <;> simp [route, ho, hc, hd]

/-- Art. 4(7) second subparagraph: a substance meeting a cut-off and classified carcinogen 1A,
    carcinogen 1B without threshold or reprotoxic 1A is never approved. -/
theorem route_none_of_excluded (s : ActiveSubstance) (hc : cutOff s.hazards = true)
    (he : excludedFromDerogation s.hazards = true) : route s = none := by
  have hd : derogationAvailable s = false := by simp [derogationAvailable, he]
  cases ho : s.otherCriteriaMet <;> simp [route, ho, hc, hd]

/-- Arts. 4(7) and 24 with Annex II point 4: an approved carcinogen 1A or 1B (necessarily with
    negligible exposure, or under the derogation) is a candidate for substitution or an Art. 4(7)
    substance (see `carcinogen_period_le_seven` for the period). -/
theorem carcinogen_route (s : ActiveSubstance) (r : Route) (hcat : cat1 s.hazards.carcinogen = true)
    (hr : route s = some r) : r = .candidateForSubstitution ∨ r = .derogation := by
  have hcfs : isCandidateForSubstitution s.hazards s.substitution = true := by
    simp [isCandidateForSubstitution, hcat]
  cases ho : s.otherCriteriaMet <;> cases hc : cutOff s.hazards <;>
    cases hd : derogationAvailable s <;> simp [route, ho, hc, hd, hcfs] at hr <;>
    (subst hr; simp)

/-- Art. 4(7): an Art. 4(7) approval implies a cut-off that the derogation may set aside: never a
    mutagen 1A/1B or a POP, PBT or vPvB substance. -/
theorem derogation_scope (s : ActiveSubstance) (hr : route s = some .derogation) :
    cutOff s.hazards = true ∧ failsMutagen s.hazards = false ∧
      failsEnvironmental s.hazards = false := by
  have hc : cutOff s.hazards = true := by
    cases ho : s.otherCriteriaMet <;> cases hc : cutOff s.hazards <;>
      cases hd : derogationAvailable s <;>
      cases hcf : isCandidateForSubstitution s.hazards s.substitution <;>
      cases hlr : qualifiesLowRisk s.hazards s.lowRisk <;>
      simp [route, ho, hc, hd, hcf, hlr] at hr ⊢
  have hd : derogationAvailable s = true := by
    cases ho : s.otherCriteriaMet <;> cases hd : derogationAvailable s <;>
      simp [route, ho, hc, hd] at hr ⊢
  simp only [derogationAvailable, onlyDerogableCutOffs, Bool.and_eq_true, Bool.not_eq_true'] at hd
  exact ⟨hc, hd.1.2.1, hd.1.2.2⟩

/-- Art. 4(1) second subparagraph: failing the first stage is a cut-off. -/
theorem cutOff_of_firstStage (h : Hazards) (hf : failsFirstStage h = true) : cutOff h = true := by
  simp only [failsFirstStage, cutOff, Bool.or_eq_true] at hf ⊢
  rcases hf with ((h1 | h1) | h1) | h1 <;> simp [h1]

/-- Arts. 4(1) and 24(1), Annex II points 3.6.3 and 4 (non-vacuity of `carcinogen_route`): a
    carcinogen 1B with negligible exposure is approved under the ordinary criteria as a candidate
    for substitution, for at most 7 years. -/
theorem carcinogen_negligible_witness :
    route { hazards := { carcinogen := some .cat1B, negligibleHumanExposure := true },
            otherCriteriaMet := true } = some .candidateForSubstitution := by decide

/-- Art. 4(7) (non-vacuity of `derogation_scope`): an endocrine disruptor for non-target
    organisms needed against a serious danger to plant health, with risk mitigation, is approved
    under the derogation. -/
theorem derogation_witness :
    route { hazards := { edNonTarget := true }, otherCriteriaMet := true,
            seriousPlantHealthDanger := true, riskMitigation := true } = some .derogation := by
  decide

/-- Art. 4(7) second subparagraph (counterexample): the same rescue fails for a reprotoxic 1A. -/
theorem derogation_excluded_example :
    route { hazards := { reprotoxic := some .cat1A }, otherCriteriaMet := true,
            seriousPlantHealthDanger := true, riskMitigation := true } = none := by decide

/-- Arts. 4(7) and 14(2): a substance meeting a cut-off criterion, if approved at all, is
    approved or renewed for at most 5 years. -/
theorem cutOff_period_le_five (s : ActiveSubstance) (r : Route) (renewal : Bool) (years : Nat)
    (hc : cutOff s.hazards = true) (hr : route s = some r)
    (hp : periodLawful (.active r) renewal years = true) : years ≤ 5 := by
  rcases route_of_cutOff s hc with h | h <;> rw [h] at hr
  · cases hr
  · cases hr
    cases renewal <;> simp [periodLawful, capYears] at hp <;> omega

/-- Arts. 4(7) and 24(1) with Annex II point 4: an approved carcinogen 1A or 1B is approved or
    renewed for at most 7 years. -/
theorem carcinogen_period_le_seven (s : ActiveSubstance) (r : Route) (renewal : Bool)
    (years : Nat) (hcat : cat1 s.hazards.carcinogen = true) (hr : route s = some r)
    (hp : periodLawful (.active r) renewal years = true) : years ≤ 7 := by
  rcases carcinogen_route s r hcat hr with h | h <;> subst h <;> cases renewal <;>
    simp [periodLawful, capYears] at hp <;> omega

/-! ## Theorems: zones -/

/-- Annex I: every Member State is listed. -/
theorem mem_allMemberStates (m : MemberState) : m ∈ allMemberStates := by
  cases m <;> decide

/-- Annex I: the lists of the zones and `zoneOf` agree. -/
theorem mem_zoneMembers_iff (m : MemberState) (z : Zone) : m ∈ zoneMembers z ↔ zoneOf m = z := by
  cases m <;> cases z <;> decide

/-- Art. 3(17) and Annex I: each Member State appears in exactly one zone. -/
theorem exactly_one_zone (m : MemberState) :
    (allZones.filter (fun z => (zoneMembers z).contains m)).length = 1 := by
  cases m <;> decide

/-- Annex I: the zones have 6, 12 and 9 Member States, 27 in all. -/
theorem zone_sizes :
    (zoneMembers .north).length = 6 ∧ (zoneMembers .centre).length = 12 ∧
      (zoneMembers .south).length = 9 ∧ allMemberStates.length = 27 := by decide

/-- Art. 40(1)(a): an application within the same zone is always eligible. -/
theorem mrEligible_same_zone (a : MRApplication) (hne : a.reference ≠ a.target)
    (hz : zoneOf a.reference = zoneOf a.target) : mrEligible a = true := by
  simp [mrEligible, hne, hz]

/-! ## Theorems: products -/

/-- Art. 29(1)(a) and C-616/17 (para. 64): an authorisable product contains only approved
    active substances, safeners and synergists. -/
theorem meetsArt29_approved (p : ProductAssessment) (h : meetsArt29 p = true) :
    ∀ x ∈ p.substances, x.isSome = true := by
  simp only [meetsArt29, allApproved, Bool.and_eq_true, List.all_eq_true] at h
  exact h.1.1.1.1.1.1.1.2

/-- Art. 47(1): a product containing a candidate for substitution is never a low-risk product. -/
theorem not_lowRisk_with_cfs (p : LowRiskProduct)
    (h : some (Approval.active .candidateForSubstitution) ∈ p.substances) :
    isLowRiskProduct p = false := by
  cases hl : isLowRiskProduct p
  · rfl
  · simp only [isLowRiskProduct, Bool.and_eq_true, List.all_eq_true] at hl
    have := hl.1.1.1.1.1.2 _ h
    simp at this

/-- Art. 50(5): a withdrawal never takes effect after the end of the approval period. -/
theorem withdrawal_le_end (d e : Date) : withdrawalTakesEffect d e ≤ e := by
  unfold withdrawalTakesEffect
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 50(5): a withdrawal never takes effect later than 3 years after the decision. -/
theorem withdrawal_le_three_years (d e : Date) :
    withdrawalTakesEffect d e ≤ d.addMonths 36 := by
  unfold withdrawalTakesEffect
  split
  · exact Nat.le_refl _
  · rename_i h
    have h' : ¬ (d.addMonths 36).toDays ≤ e.toDays := h
    show e.toDays ≤ (d.addMonths 36).toDays
    omega

/-- Art. 20(2): where the reasons are not health or environmental, the total grace period does
    not exceed 18 months. -/
theorem grace_total_le_eighteen (g : GracePeriod) (h : graceLawful .notHealthOrEnvironment g = true) :
    g.saleMonths + g.useMonths ≤ 18 := by
  simp [graceLawful] at h
  omega

/-- Art. 53(1): a lawful emergency authorisation never exceeds 120 days. -/
theorem emergency_le_120 (e : EmergencyAuthorisation) (h : emergencyLawful e = true) :
    e.days ≤ 120 := by
  simp only [emergencyLawful, maxEmergencyDays, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1.1.1

/-! ## Theorems: time limits -/

/-- Arts. 11(3), 37(1) and 47(3): a longer extension never gives an earlier deadline. -/
theorem extendedEnd_mono (hol : List Date) (start : Date) (p : Period) {a b : Nat} (h : a ≤ b) :
    extendedEnd hol start p a ≤ extendedEnd hol start p b :=
  nextWorkingDay_mono hol (by omega)

/-- Arts. 11(3), 37(1) and 47(3): the deadline is never before the end of the basic period plus
    the extension. -/
theorem le_extendedEnd (hol : List Date) (start : Date) (p : Period) (ext : Nat) :
    p.lastDay start + ext ≤ extendedEnd hol start p ext :=
  le_nextWorkingDay hol _

/-- Art. 12(2): an expert consultation never brings the conclusion forward. -/
theorem efsa_consultation_later (hol : List Date) (c : Date) (ext : Nat) :
    efsaConclusionDeadline hol c false ext ≤ efsaConclusionDeadline hol c true ext := by
  unfold efsaConclusionDeadline extendedEnd
  exact nextWorkingDay_mono hol (by simp [Period.lastDay])

/-- Arts. 11(3), 37(1) and 47(3): the extension never exceeds the period granted. -/
theorem AdditionalPeriod.days_le (p : AdditionalPeriod) :
    p.days ≤ p.grantedUntil.toDays - p.setOn.toDays := by
  unfold AdditionalPeriod.days
  split <;> simp only [] <;> omega

/-- Helper for Art. 52(2): counting working days never goes backwards. -/
theorem le_addWorkingDays (hol : List Date) (start n : Nat) :
    start + n ≤ addWorkingDays hol start n := by
  induction n with
  | zero => simp [addWorkingDays]
  | succ k ih =>
    have := le_nextWorkingDay hol (addWorkingDays hol start k + 1)
    simp only [addWorkingDays]
    omega

/-- Art. 52(2): the 45 working days end at least 45 days after the start (no shortening). -/
theorem parallelPermit_after (hol : List Date) (d : Date) (i : Nat) :
    d.toDays + i + 45 ≤ parallelPermitDeadline hol d i :=
  le_addWorkingDays hol _ 45

/-! ## Theorems: data protection -/

/-- Art. 59(1) fourth subparagraph: the protection never exceeds 13 years, or 15 years for
    low-risk products. -/
theorem protectionMonths_le_cap (lowRisk : Bool) (n : Nat) :
    protectionMonths lowRisk n ≤ capMonths lowRisk :=
  Nat.min_le_right _ _

/-- Art. 59(1) third subparagraph: the protection is at least 10 years, or 13 years for low-risk
    products. -/
theorem base_le_protectionMonths (lowRisk : Bool) (n : Nat) :
    baseMonths lowRisk ≤ protectionMonths lowRisk n := by
  cases lowRisk <;> simp [protectionMonths, baseMonths, capMonths] <;> omega

/-- Art. 59(1): data protection never exceeds 15 years (180 months) in any case. -/
theorem protectionMonths_le_180 (lowRisk : Bool) (n : Nat) : protectionMonths lowRisk n ≤ 180 := by
  have := protectionMonths_le_cap lowRisk n
  cases lowRisk <;> simp [capMonths] at this <;> omega

/-- Art. 59(1) fourth subparagraph: more minor-use extensions never shorten the protection. -/
theorem protectionMonths_mono (lowRisk : Bool) {a b : Nat} (h : a ≤ b) :
    protectionMonths lowRisk a ≤ protectionMonths lowRisk b := by
  cases lowRisk <;> simp [protectionMonths, baseMonths, capMonths] <;> omega

/-- Art. 59(1) fourth subparagraph: for an ordinary product, 12 extensions reach the 13-year cap
    and further ones add nothing. -/
theorem protection_saturates (n : Nat) (h : 12 ≤ n) : protectionMonths false n = 156 := by
  simp [protectionMonths, baseMonths, capMonths]
  omega

/-- Art. 59(1) fourth subparagraph: for a low-risk product, 8 extensions reach the 15-year cap. -/
theorem protection_saturates_lowRisk (n : Nat) (h : 8 ≤ n) : protectionMonths true n = 180 := by
  simp [protectionMonths, baseMonths, capMonths]
  omega

end EuLaw.Chemicals.PlantProtection
