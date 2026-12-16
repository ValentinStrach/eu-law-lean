import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.EMFAF

/-!
# Regulation (EC) No 1100/2007: recovery of the stock of European eel

Council Regulation (EC) No 1100/2007 of 18 September 2007 establishing measures for the recovery
of the stock of European eel (OJ L 248, 22.9.2007, p. 17), ELI
<http://data.europa.eu/eli/reg/2007/1100/oj>.

Source: the original text 32007R1100, retrieved from CELLAR on 11 December 2026. CELLAR records
no amending act and no corrigendum, so the original text is the text in force; Arts. 1 to 13 are
all in force. No judgment of the Court of Justice is linked to the act by CELLAR, and none was read
or is relied on. Pending proposals were not checked against their text; none is modelled.

Units: percentages in basis points (40 % is `4000`); lengths of eels in millimetres (12 cm is
`120`); fishing effort and catches in any consistent unit; silver eel biomass in any consistent
unit. Percentages are compared exactly by cross multiplication.

Reuse: entry into force uses `Institutions.OfficialJournal.entryIntoForce`; dates use
`EuLaw.Time.Date`. The eel exception of Art. 21(5) of the EMFAF Regulation 2021/1139
(`Fisheries.EMFAF.TempRequest`) is linked to eel fisheries by `emfaf_eel_activity_irrelevant`.

## Checked figures and rules

* Art. 1(1): the framework covers the stock of European eel (Anguilla anguilla) in Community
  waters, coastal lagoons, estuaries, rivers and communicating inland waters of Member States
  that flow into the seas in ICES areas III, IV, VI, VII, VIII, IX or into the Mediterranean Sea.
  Art. 1(2): for the Black Sea and connected river systems, the Commission decides, after
  consulting STECF, by 31 December 2007 whether they are natural eel habitats. Art. 1(3): without
  prejudice to Directives 92/43/EEC and 2000/60/EC (not modelled).
* Art. 2(1): Member States define eel river basins, which may include maritime waters; with
  appropriate justification the whole national territory or an existing regional administrative
  unit may be one basin. Art. 2(3): one Eel Management Plan per basin. Art. 2(4): the objective is
  escapement to the sea, with high probability, of at least 40 % of the silver eel biomass
  relative to the best estimate of escapement without anthropogenic influences, in the long term.
  Art. 2(5): the target is determined by (a) data before 1980 if sufficient in quantity and
  quality, (b) habitat-based assessment, (c) similar river systems, one or more of them.
  Art. 2(6), (7), (9), (10), (11): description of the present situation, measures to attain,
  monitor and verify, time schedule with measures from the first year, measures against
  mortality outside the fishery unless not necessary, control description. Art. 2(8): the
  non-exhaustive list of eight measures. Art. 2(12): link to Regulation 1198/2006 (not modelled).
* Art. 3: exemption if justified that no river basin or maritime waters are natural eel
  habitats; request by 1 January 2008; approval by the Commission; then Art. 4 does not apply.
* Art. 4(1): plans communicated by 31 December 2008. Art. 4(2): a Member State that has not
  submitted a plan by that date reduces fishing effort by at least 50 % relative to the average
  effort of 2004 to 2006, or reduces effort to ensure a reduction of eel catches by at least 50 %
  relative to the average catch of 2004 to 2006, from 1 January 2009. Art. 4(3): the reduction in
  catches may be substituted, in whole or in part, by immediate measures on other anthropogenic
  mortality factors allowing an equivalent number of silver eels to escape.
* Art. 5(1): approval by the Commission after STECF evaluation. Art. 5(2): implementation from
  1 July 2009 or earlier. Art. 5(3): from then, fishing for eel is permitted all year round if it
  conforms to an approved plan. Art. 5(4): a plan submitted in time that cannot be approved
  triggers the same 50 % reduction within three months of the decision not to approve; Art. 5(5):
  same substitution; Art. 5(6): a revised plan may be submitted within three months, and the
  reduction does not apply if it is approved.
* Art. 6: basins over several Member States: joint plan, or national parts if coordination would
  make timely submission impossible; basins beyond the Union: endeavour to coordinate with third
  countries, national parts if they do not participate; Arts. 2, 4 and 5 apply mutatis mutandis.
* Art. 7(1): a Member State permitting fishing for eels under 12 cm (in a plan or under a
  reduction of Art. 4(2) or 5(4)) reserves at least 60 % of those caught each year for marketing
  for restocking. Art. 7(2): at least 35 % in the first year of the plan, rising by steps of at
  least 5 % per year, 60 % by 31 July 2013. Art. 7(3): reporting system. Art. 7(4): plans specify
  the quantity of eels under 20 cm needed for restocking. Art. 7(5): annual price monitoring and
  Commission report. Art. 7(6): significant decline of prices: inform the Commission, which may
  temporarily reduce the percentages. Art. 7(7): Commission evaluation by 1 July 2011.
  Art. 7(8): restocking is a conservation measure under Art. 38(2) of Regulation 1198/2006 if it
  is part of a plan, concerns eels under 20 cm and contributes to the 40 % target.
* Art. 8(1): a fishery in Community waters that catches eel reduces effort by at least 50 %
  relative to the average 2004 to 2006 effort, or so as to reduce catches by at least 50 %
  relative to the average 2004 to 2006 catch, gradually: steps of 15 % per year in the first two
  years, over a 5-year period from 1 July 2009. Art. 8(2): Community waters are those seaward of
  the boundary of the eel river basins.
* Art. 9(1): reports every third year, the first by 30 June 2012, then every sixth year after
  the first three tri-annual reports; content (a) to (d). Art. 9(2): Commission report by
  31 December 2013. Art. 9(3): follow-up proposals (not modelled).
* Art. 10: control and catch monitoring system consistent with Regulation 2847/93, describing all
  allocation of fishing rights including privately owned waters.
* Art. 11(1): by 1 January 2009, lists of authorised vessels in Community waters, of authorised
  vessels, entities or fishermen in eel river basins, and of first-sale bodies; Art. 11(2):
  regular estimate of recreational fishermen and catches; Art. 11(3): supplied on request.
* Art. 12: by 1 July 2009, traceability of live eels imported or exported, and checks of
  consistency with Community and regional fisheries organisation rules.
* Art. 13: entry into force on the third day following publication (22 September 2007), that is
  25 September 2007.

## Assumptions

* Art. 1(1): the condition on the sea areas is applied to every kind of waters listed, Community
  waters included. The Black Sea is covered only if the Commission decision of Art. 1(2) found
  natural habitats there (a parameter).
* Art. 3: an exemption is effective when the request was timely, justified and approved.
* Art. 4(2): a plan submitted after 31 December 2008 does not stop the reduction until it is
  approved (by analogy with Art. 5(6)).
* Arts. 4(3) and 5(5): the substitution applies to the catch route only, as worded ("the
  reduction in catches"), and the equivalent escapement is expressed in the unit of the catches.
* Art. 5(4): the reduction is due at the latest three months after the decision not to approve
  (calendar months), and it ends when a revised plan submitted within those three months is
  approved.
* Art. 5(2): when the approval comes after 1 July 2009, implementation is due from the approval.
* Art. 6: a national part is allowed when there is one Member State or the coordination delay
  risk exists, and, for basins beyond the Union, only if the third countries do not participate.
* Art. 7(2): the plan years are consecutive 12-month periods from the first day of application;
  the steps are required only until 60 % is reached; the 60 % applies to the plan year running
  on 31 July 2013, or from the first year for a plan starting after that date. A temporary
  reduction under Art. 7(6) caps the required percentage.
* Art. 8(1): 15 % from 1 July 2009, 30 % from 1 July 2010, no further intermediate step stated,
  and the full 50 % at the end of the 5-year period, 1 July 2014.
* Art. 9(1): the later reports are also due on 30 June.
-/

namespace EuLaw.Fisheries.Eel

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates -/

/-- Art. 13: publication in OJ L 248 of 22 September 2007. -/
def published : Date := ⟨2007, 9, 22⟩

/-- Art. 13: entry into force on the third day following that of publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 13: the Regulation entered into force on 25 September 2007. -/
theorem inForce_eq : inForce = ⟨2007, 9, 25⟩ := by decide

/-- Art. 1(2): deadline for the Commission decision on the Black Sea. -/
def blackSeaDecisionDeadline : Date := ⟨2007, 12, 31⟩

/-- Art. 3(2): deadline for requests for exemption. -/
def exemptionRequestDeadline : Date := ⟨2008, 1, 1⟩

/-- Art. 4(1): deadline for communicating Eel Management Plans. -/
def planDeadline : Date := ⟨2008, 12, 31⟩

/-- Art. 4(2): the reduction for Member States without a plan applies from this date. -/
def defaultReductionFrom : Date := ⟨2009, 1, 1⟩

/-- Art. 11(1): deadline for the lists of authorised operators and first-sale bodies. -/
def listsDeadline : Date := ⟨2009, 1, 1⟩

/-- Arts. 5(2), 5(3), 8(1) and 12: 1 July 2009 (implementation of plans, start of the Community
    waters reduction, traceability measures). -/
def implementationDate : Date := ⟨2009, 7, 1⟩

/-- Art. 8(1): start of the second yearly step of 15 % (see Assumptions). -/
def secondStepFrom : Date := ⟨2010, 7, 1⟩

/-- Art. 7(7): deadline for the Commission evaluation of the restocking measures. -/
def restockingEvaluation : Date := ⟨2011, 7, 1⟩

/-- Art. 9(1): deadline for the first report of the Member States. -/
def firstReport : Date := ⟨2012, 6, 30⟩

/-- Art. 7(2): the 60 % reservation for restocking is reached by 31 July 2013. -/
def restockingFull : Date := ⟨2013, 7, 31⟩

/-- Art. 9(2): deadline for the Commission evaluation report. -/
def commissionEvaluation : Date := ⟨2013, 12, 31⟩

/-- Art. 8(1): end of the 5-year period from 1 July 2009 (see Assumptions). -/
def communityWatersFull : Date := ⟨2014, 7, 1⟩

/-- Arts. 1 to 12: the deadlines follow each other in this order. -/
theorem timeline_ordered :
    inForce.toDays < blackSeaDecisionDeadline.toDays ∧
    blackSeaDecisionDeadline.toDays < exemptionRequestDeadline.toDays ∧
    exemptionRequestDeadline.toDays < planDeadline.toDays ∧
    planDeadline.toDays < defaultReductionFrom.toDays ∧
    defaultReductionFrom.toDays = listsDeadline.toDays ∧
    listsDeadline.toDays < implementationDate.toDays ∧
    implementationDate.toDays < secondStepFrom.toDays ∧
    secondStepFrom.toDays < restockingEvaluation.toDays ∧
    restockingEvaluation.toDays < firstReport.toDays ∧
    firstReport.toDays < restockingFull.toDays ∧
    restockingFull.toDays < commissionEvaluation.toDays ∧
    commissionEvaluation.toDays < communityWatersFull.toDays := by
  decide

/-- Art. 4(2): the default reduction starts the day after the deadline for plans. -/
theorem defaultReduction_day_after : defaultReductionFrom = planDeadline.addDays 1 := by decide

/-- Helper for Arts. 4, 5 and 9: an optional date has occurred on or before `d`. -/
def onOrBefore (o : Option Date) (d : Date) : Bool :=
  match o with
  | some x => decide (x.toDays ≤ d.toDays)
  | none => false

/-! ## Art. 1: scope -/

/-- Art. 1(1) and (2): the sea areas into which the waters flow (or in which they lie). -/
inductive SeaArea where
  /-- Art. 1(1): ICES area III. -/
  | icesIII
  /-- Art. 1(1): ICES area IV. -/
  | icesIV
  /-- Art. 1(1): ICES area VI. -/
  | icesVI
  /-- Art. 1(1): ICES area VII. -/
  | icesVII
  /-- Art. 1(1): ICES area VIII. -/
  | icesVIII
  /-- Art. 1(1): ICES area IX. -/
  | icesIX
  /-- Art. 1(1): the Mediterranean Sea. -/
  | mediterranean
  /-- Art. 1(2): the Black Sea. -/
  | blackSea
  /-- Any other area (for instance ICES area V). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): the area is covered; the Black Sea only if the Commission decision of
    Art. 1(2) found natural eel habitats there (`blackSeaHabitat`). -/
def SeaArea.covered (blackSeaHabitat : Bool) : SeaArea → Bool
  | .blackSea => blackSeaHabitat
  | .other => false
  | _ => true

/-- Art. 1(1): the kinds of waters listed. -/
inductive WaterKind where
  /-- Community waters. -/
  | communityWaters
  /-- Coastal lagoons. -/
  | coastalLagoon
  /-- Estuaries. -/
  | estuary
  /-- Rivers and communicating inland waters of Member States. -/
  | riverOrInland
  deriving DecidableEq, Repr

/-- Art. 1(1): an eel stock in given waters. -/
structure Waters where
  /-- Art. 1(1): the kind of waters. -/
  kind : WaterKind
  /-- Art. 1(1): the sea area concerned. -/
  area : SeaArea
  /-- Art. 1(1): the species is Anguilla anguilla. -/
  anguillaAnguilla : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2): the Regulation covers the stock (see Assumptions). -/
def Waters.inScope (blackSeaHabitat : Bool) (w : Waters) : Bool :=
  w.anguillaAnguilla && w.area.covered blackSeaHabitat

/-- Art. 1(1): another eel species is never covered. -/
theorem other_species_out (b : Bool) (w : Waters) (h : w.anguillaAnguilla = false) :
    w.inScope b = false := by
  simp [Waters.inScope, h]

/-! ## Art. 2: eel river basins and Eel Management Plans -/

/-- Art. 2(1): how an eel river basin is designated. -/
inductive BasinDesignation where
  /-- Art. 2(1), first sentence: an individual river basin. -/
  | riverBasin
  /-- Art. 2(1), second sentence: the whole national territory. -/
  | wholeTerritory
  /-- Art. 2(1), second sentence: an existing regional administrative unit. -/
  | regionalUnit
  deriving DecidableEq, Repr

/-- Art. 2(1): the designation is allowed; the whole territory or a regional unit needs an
    appropriate justification. -/
def BasinDesignation.allowed (justified : Bool) : BasinDesignation → Bool
  | .riverBasin => true
  | _ => justified

/-- Art. 2(4): the escapement objective, in basis points of the pristine escapement. -/
def targetBp : Nat := 4000

/-- Art. 2(4): the escapement of silver eel biomass reaches at least 40 % of the best estimate
    of escapement without anthropogenic influences. -/
def objectiveMet (escapement pristine : Nat) : Bool :=
  decide (targetBp * pristine ≤ 10000 * escapement)

/-- Art. 2(4): more escapement never loses the objective. -/
theorem objectiveMet_mono {e₁ e₂ p : Nat} (h : e₁ ≤ e₂) (h1 : objectiveMet e₁ p = true) :
    objectiveMet e₂ p = true := by
  unfold objectiveMet targetBp at *
  have h2 : 4000 * p ≤ 10000 * e₁ := of_decide_eq_true h1
  exact decide_eq_true (by omega)

/-- Art. 2(4): exactly 40 % meets the objective, 39 % does not. -/
theorem objective_boundary : objectiveMet 40 100 = true ∧ objectiveMet 39 100 = false := by
  decide

/-- Art. 2(5): the methods for determining the target level of escapement. -/
inductive TargetMethod where
  /-- Art. 2(5)(a): data from the most appropriate period before 1980. -/
  | pre1980Data
  /-- Art. 2(5)(b): habitat-based assessment of potential production. -/
  | habitatBased
  /-- Art. 2(5)(c): ecology and hydrography of similar river systems. -/
  | similarSystems
  deriving DecidableEq, Repr

/-- Art. 2(5): the basis of the target level of escapement. -/
structure TargetBasis where
  /-- Art. 2(5): the methods used (one or more). -/
  methods : List TargetMethod
  /-- Art. 2(5)(a): the pre-1980 data are sufficient in quantity and quality. -/
  pre1980Sufficient : Bool
  deriving DecidableEq, Repr

/-- Art. 2(5): at least one method is used, and pre-1980 data only if sufficient. -/
def TargetBasis.valid (b : TargetBasis) : Bool :=
  !b.methods.isEmpty && (!b.methods.contains .pre1980Data || b.pre1980Sufficient)

/-- Art. 2(8): the measures a plan may contain (the list is not exhaustive). -/
inductive Measure where
  /-- Art. 2(8), first indent: reducing commercial fishing activity. -/
  | reduceCommercialFishing
  /-- Art. 2(8), second indent: restricting recreational fishing. -/
  | restrictRecreationalFishing
  /-- Art. 2(8), third indent: restocking. -/
  | restocking
  /-- Art. 2(8), fourth indent: structural and environmental measures for rivers. -/
  | structuralRiverMeasures
  /-- Art. 2(8), fifth indent: transport of silver eel to waters with free escape. -/
  | silverEelTransport
  /-- Art. 2(8), sixth indent: combating predators. -/
  | combatPredators
  /-- Art. 2(8), seventh indent: temporary switching-off of hydro-electric turbines. -/
  | turbineSwitchOff
  /-- Art. 2(8), eighth indent: measures related to aquaculture. -/
  | aquaculture
  /-- Art. 2(8): "not limited to": any other measure. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(10): measures against mortality caused by factors outside the fishery. -/
def Measure.nonFishery : Measure → Bool
  | .structuralRiverMeasures | .silverEelTransport | .combatPredators | .turbineSwitchOff => true
  | _ => false

/-- Arts. 2(5) to (11) and 7(2), (4): the content of an Eel Management Plan. -/
structure Plan where
  /-- Art. 2(5): basis of the target level. -/
  target : TargetBasis
  /-- Art. 2(6): description and analysis of the present situation. -/
  describesSituation : Bool
  /-- Art. 2(7) and (8): measures. -/
  measures : List Measure
  /-- Art. 2(7): monitoring and verification of the objective. -/
  monitoring : Bool
  /-- Art. 2(9): time schedule with a gradual approach. -/
  timeSchedule : Bool
  /-- Art. 2(9): measures applied from the first year. -/
  firstYearMeasures : Bool
  /-- Art. 2(10): reducing mortality outside the fishery is not necessary for the objective. -/
  nonFisheryNotNecessary : Bool
  /-- Art. 2(11): description of control and enforcement under Art. 10. -/
  controlDescription : Bool
  /-- Art. 7(1): the plan permits fishing for eels under 12 cm. -/
  permitsGlassEelFishing : Bool
  /-- Art. 7(2): the plan sets out the restocking percentages. -/
  restockingPercentages : Bool
  /-- Art. 7(4): the plan specifies the quantity of eels under 20 cm needed for restocking. -/
  restockingQuantity : Bool
  deriving DecidableEq, Repr

/-- Arts. 2(5) to (11), 7(2) and 7(4): the plan has the required content. -/
def Plan.complete (p : Plan) : Bool :=
  p.target.valid && p.describesSituation && !p.measures.isEmpty && p.monitoring &&
    p.timeSchedule && p.firstYearMeasures &&
    (p.nonFisheryNotNecessary || p.measures.any Measure.nonFishery) &&
    p.controlDescription &&
    (!p.permitsGlassEelFishing || p.restockingPercentages) &&
    (!p.measures.contains .restocking || p.restockingQuantity)

/-- Art. 2(10): a complete plan addresses mortality outside the fishery unless not necessary. -/
theorem complete_nonFishery (p : Plan) (h : p.complete = true)
    (hn : p.nonFisheryNotNecessary = false) : p.measures.any Measure.nonFishery = true := by
  simp only [Plan.complete, Bool.and_eq_true, hn, Bool.false_or] at h
  exact h.1.1.1.2

/-! ## Art. 3: exemption -/

/-- Art. 3: a request for exemption. -/
structure ExemptionRequest where
  /-- Art. 3(2): date of communication to the Commission. -/
  submitted : Date
  /-- Art. 3(1): justification that no river basin or maritime waters are natural habitats. -/
  justified : Bool
  /-- Art. 3(3): approval by the Commission. -/
  approved : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the request was communicated by 1 January 2008. -/
def ExemptionRequest.timely (r : ExemptionRequest) : Bool :=
  decide (r.submitted.toDays ≤ exemptionRequestDeadline.toDays)

/-- Arts. 3(1) to (4): the exemption is effective (see Assumptions). -/
def ExemptionRequest.effective (r : ExemptionRequest) : Bool :=
  r.timely && r.justified && r.approved

/-! ## Arts. 4 and 5: communication, approval and the default reduction -/

/-- Art. 4(1): the plan was submitted by 31 December 2008. -/
def submittedInTime (d : Date) : Bool := decide (d.toDays ≤ planDeadline.toDays)

/-- Arts. 3 to 5: the history of a Member State's plan for a basin. -/
structure PlanHistory where
  /-- Art. 3(4): an approved exemption. -/
  exempt : Bool
  /-- Art. 4(1): date of submission, if any. -/
  submitted : Option Date
  /-- Art. 5(1): date of approval, if any. -/
  approvedOn : Option Date
  /-- Art. 5(4): date of the decision not to approve, if any. -/
  rejectedOn : Option Date
  /-- Art. 5(6): date of submission of a revised plan, if any. -/
  revisedSubmitted : Option Date
  /-- Art. 5(6): date of approval of the revised plan, if any. -/
  revisedApprovedOn : Option Date
  deriving DecidableEq, Repr

/-- Art. 5(4): the reduction must be implemented within three months of the decision. -/
def rejectionReductionFrom (rejected : Date) : Date := rejected.addMonths 3

/-- Art. 5(6): the revised plan was submitted within three months of the decision. -/
def PlanHistory.revisionTimely (h : PlanHistory) (rejected : Date) : Bool :=
  match h.revisedSubmitted with
  | some v => decide (v.toDays ≤ (rejectionReductionFrom rejected).toDays)
  | none => false

/-- Arts. 3(4), 4(2), 5(4) and 5(6): the Member State must apply the default reduction of at
    least 50 % on date `d` (see Assumptions). -/
def PlanHistory.reductionRequired (h : PlanHistory) (d : Date) : Bool :=
  if h.exempt then false
  else
    match h.submitted with
    | none => decide (defaultReductionFrom.toDays ≤ d.toDays)
    | some s =>
      if !submittedInTime s then
        decide (defaultReductionFrom.toDays ≤ d.toDays) && !onOrBefore h.approvedOn d
      else
        match h.rejectedOn with
        | none => false
        | some r =>
          decide ((rejectionReductionFrom r).toDays ≤ d.toDays) &&
            !(h.revisionTimely r && onOrBefore h.revisedApprovedOn d)

/-- Art. 3(4): an exempt Member State is never bound by the default reduction. -/
theorem exempt_no_reduction (h : PlanHistory) (he : h.exempt = true) (d : Date) :
    h.reductionRequired d = false := by
  simp [PlanHistory.reductionRequired, he]

/-- Art. 4(2): without a plan, the reduction applies from 1 January 2009. -/
theorem no_plan_reduction (h : PlanHistory) (he : h.exempt = false) (hs : h.submitted = none)
    (d : Date) (hd : defaultReductionFrom.toDays ≤ d.toDays) : h.reductionRequired d = true := by
  simp [PlanHistory.reductionRequired, he, hs, hd]

/-- Art. 4(2): without a plan, nothing is due before 1 January 2009. -/
theorem no_plan_before_2009 (h : PlanHistory) (hs : h.submitted = none)
    (d : Date) (hd : d.toDays < defaultReductionFrom.toDays) : h.reductionRequired d = false := by
  have : ¬ defaultReductionFrom.toDays ≤ d.toDays := by omega
  simp [PlanHistory.reductionRequired, hs, this]

/-- Arts. 4(2) and 5(4): a plan submitted in time and never rejected triggers no reduction. -/
theorem timely_not_rejected (h : PlanHistory) (s : Date) (hs : h.submitted = some s)
    (ht : submittedInTime s = true) (hr : h.rejectedOn = none) (d : Date) :
    h.reductionRequired d = false := by
  simp [PlanHistory.reductionRequired, hs, ht, hr]

/-- Arts. 4(2), 4(3), 5(4) and 5(5): how the reduction is achieved. -/
inductive Route where
  /-- Reduction of fishing effort by at least 50 %. -/
  | effort
  /-- Reduction of effort ensuring a reduction of eel catches by at least 50 %. -/
  | catches
  deriving DecidableEq, Repr

/-- Arts. 4(2), 5(4) and 8(1): the effort or catches of 2004, 2005 and 2006. -/
structure Baseline where
  /-- 2004. -/
  y2004 : Nat
  /-- 2005. -/
  y2005 : Nat
  /-- 2006. -/
  y2006 : Nat
  deriving DecidableEq, Repr

/-- Arts. 4(2), 5(4) and 8(1): the sum of the three years (three times the average). -/
def Baseline.total (b : Baseline) : Nat := b.y2004 + b.y2005 + b.y2006

/-- Arts. 4(2), 5(4) and 8(1): `current` is reduced by at least `bp` basis points relative to the
    average of 2004 to 2006, compared exactly: `current ≤ (1 - bp / 10000) * total / 3`. -/
def reducedBy (bp : Nat) (b : Baseline) (current : Nat) : Bool :=
  decide (30000 * current + bp * b.total ≤ 10000 * b.total)

/-- Arts. 4(2) and 5(4): the 50 % reduction means at most half the 2004 to 2006 average. -/
theorem reducedBy_half (b : Baseline) (c : Nat) :
    reducedBy 5000 b c = true ↔ 6 * c ≤ b.total := by
  simp only [reducedBy, decide_eq_true_eq]
  omega

/-- Arts. 4(2) and 8(1): a lower current level never breaks a reduction. -/
theorem reducedBy_anti {bp c₁ c₂ : Nat} (b : Baseline) (h : c₁ ≤ c₂)
    (h2 : reducedBy bp b c₂ = true) : reducedBy bp b c₁ = true := by
  simp only [reducedBy, decide_eq_true_eq] at *
  omega

/-- Arts. 4(2) to (3) and 5(4) to (5): a reduction plan. -/
structure Reduction where
  /-- The route chosen. -/
  route : Route
  /-- The 2004 to 2006 effort or catches, in the unit of the route. -/
  baseline : Baseline
  /-- The current yearly effort or catches, in the same unit. -/
  current : Nat
  /-- Arts. 4(3) and 5(5): silver eels allowed to escape by measures on other anthropogenic
      mortality factors, in the unit of the catches (see Assumptions). -/
  substitute : Nat
  deriving DecidableEq, Repr

/-- Arts. 4(2) to (3) and 5(4) to (5): the reduction of at least 50 % is achieved, the
    substitution counting only for the catch route. -/
def Reduction.compliant (r : Reduction) : Bool :=
  match r.route with
  | .effort => reducedBy 5000 r.baseline r.current
  | .catches => decide (6 * r.current ≤ r.baseline.total + 6 * r.substitute)

/-- Arts. 4(3) and 5(5): without substitution, the catch route is the plain 50 % reduction. -/
theorem catches_without_substitute (r : Reduction) (hr : r.route = .catches)
    (hs : r.substitute = 0) : r.compliant = reducedBy 5000 r.baseline r.current := by
  simp only [Reduction.compliant, hr, hs, reducedBy]
  apply Bool.eq_iff_iff.mpr
  simp only [decide_eq_true_eq]
  omega

/-- Arts. 4(3) and 5(5): substitution can replace the reduction in whole. -/
theorem full_substitution (b : Baseline) (c : Nat) :
    ({ route := .catches, baseline := b, current := c, substitute := c } : Reduction).compliant
      = true := by
  simp only [Reduction.compliant]
  exact decide_eq_true (by omega)

/-- Art. 5(2): implementation is due from 1 July 2009, or from the approval if later (see
    Assumptions). -/
def implementationDue (approvedOn : Date) : Date :=
  if approvedOn.toDays ≤ implementationDate.toDays then implementationDate else approvedOn

/-- Art. 5(2): implementation is never due before 1 July 2009. -/
theorem implementationDue_ge (a : Date) :
    implementationDate.toDays ≤ (implementationDue a).toDays := by
  unfold implementationDue
  split <;> omega

/-- Art. 5(3): fishing for eel is permitted all year round on date `d`. -/
def yearRoundFishing (approved conforms : Bool) (earlyImplementation : Option Date)
    (d : Date) : Bool :=
  approved && conforms &&
    (decide (implementationDate.toDays ≤ d.toDays) || onOrBefore earlyImplementation d)

/-! ## Art. 6: transboundary plans -/

/-- Art. 6: an eel river basin and its coordination. -/
structure Basin where
  /-- Art. 6(1): the number of Member States whose territory it covers. -/
  memberStates : Nat
  /-- Art. 6(1), second subparagraph: coordination risks a delay making timely submission
      impossible. -/
  coordinationDelay : Bool
  /-- Art. 6(2): the basin extends beyond the territory of the Community. -/
  beyondUnion : Bool
  /-- Art. 6(2): the relevant third countries take part in the joint preparation. -/
  thirdCountriesParticipate : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): a joint plan is required for a basin over several Member States. -/
def Basin.jointRequired (b : Basin) : Bool := decide (2 ≤ b.memberStates)

/-- Art. 6(1) and (2): a plan for the national part only is allowed (see Assumptions). -/
def Basin.nationalPartAllowed (b : Basin) : Bool :=
  (decide (b.memberStates ≤ 1) || b.coordinationDelay) &&
    (!b.beyondUnion || !b.thirdCountriesParticipate)

/-- Art. 6(1): without a delay risk, a shared basin needs a joint plan. -/
theorem shared_no_delay_joint (b : Basin) (h : 2 ≤ b.memberStates)
    (hd : b.coordinationDelay = false) : b.nationalPartAllowed = false := by
  have : ¬ b.memberStates ≤ 1 := by omega
  simp [Basin.nationalPartAllowed, this, hd]

/-! ## Art. 7: restocking -/

/-- Art. 7(1): eels less than 12 cm, in millimetres. -/
def glassEelLimitMm : Nat := 120

/-- Arts. 7(4) and 7(8): eels less than 20 cm, in millimetres. -/
def restockingLimitMm : Nat := 200

/-- Art. 7(1): an eel less than 12 cm in length. -/
def isSmallEel (lengthMm : Nat) : Bool := decide (lengthMm < glassEelLimitMm)

/-- Art. 7(1): the reservation applies when fishing for eels under 12 cm is permitted as part of
    a plan or of a reduction under Art. 4(2) or 5(4). -/
def reservationApplies (permitsSmallEelFishing underPlanOrReduction : Bool) : Bool :=
  permitsSmallEelFishing && underPlanOrReduction

/-- Art. 7(1) and (2): the final reservation, 60 %. -/
def fullShareBp : Nat := 6000

/-- Art. 7(2): the first-year minimum, 35 %. -/
def firstYearBp : Nat := 3500

/-- Art. 7(2): the minimum yearly step, 5 %. -/
def stepBp : Nat := 500

/-- Art. 7(2): the plan year running on `d` (0 for the first year), counted in 12-month periods
    from `start` (see Assumptions). -/
def planYear (start d : Date) : Nat :=
  if start.month * 100 + start.day ≤ d.month * 100 + d.day then d.year - start.year
  else d.year - start.year - 1

/-- Arts. 7(2) and 7(6): the minimum reservation in plan year `k` on date `d`, capped by a
    temporary reduction decided by the Commission under Art. 7(6), if any. -/
def requiredShareBp (k : Nat) (d : Date) (temporary : Option Nat) : Nat :=
  let base :=
    if restockingFull.toDays ≤ d.toDays then fullShareBp
    else min fullShareBp (firstYearBp + stepBp * k)
  match temporary with
  | some t => min base t
  | none => base

/-- Art. 7(2): from 31 July 2013, without an Art. 7(6) measure, 60 % is required. -/
theorem full_from_2013 (k : Nat) (d : Date) (hd : restockingFull.toDays ≤ d.toDays) :
    requiredShareBp k d none = 6000 := by
  simp [requiredShareBp, hd, fullShareBp]

/-- Art. 7(2): the required share never exceeds 60 %. -/
theorem required_le_full (k : Nat) (d : Date) (t : Option Nat) :
    requiredShareBp k d t ≤ fullShareBp := by
  unfold requiredShareBp
  cases t <;> simp only <;> split <;> simp [fullShareBp] <;> omega

/-- Art. 7(2): the required share grows with the plan year. -/
theorem required_mono_year {k₁ k₂ : Nat} (h : k₁ ≤ k₂) (d : Date) :
    requiredShareBp k₁ d none ≤ requiredShareBp k₂ d none := by
  unfold requiredShareBp
  simp only
  split <;> simp [fullShareBp, firstYearBp, stepBp] <;> omega

/-- Art. 7(1): the quantity reserved for restocking reaches `bp` of the small eels caught. -/
def reservedEnough (caught reserved bp : Nat) : Bool :=
  decide (bp * caught ≤ 10000 * reserved)

/-- Art. 7(2): a schedule of yearly percentages, from the first year of application. -/
structure Schedule where
  /-- First day of application of the plan. -/
  start : Date
  /-- Percentages for the successive plan years, in basis points (the last one continues). -/
  shares : List Nat
  deriving DecidableEq, Repr

/-- Art. 7(2): each yearly step is at least 5 % until 60 % is reached. -/
def stepsOk : List Nat → Bool
  | a :: b :: rest => decide (min fullShareBp (a + stepBp) ≤ b) && stepsOk (b :: rest)
  | _ => true

/-- Art. 7(2): the share in force on `d`. -/
def Schedule.shareOn (s : Schedule) (d : Date) : Nat :=
  if d.toDays < s.start.toDays then 0
  else s.shares.getD (planYear s.start d) (s.shares.getLastD 0)

/-- Art. 7(2): the date on which 60 % must be in force: 31 July 2013, or the first day of a plan
    starting later. -/
def Schedule.checkDate (s : Schedule) : Date :=
  if s.start.toDays ≤ restockingFull.toDays then restockingFull else s.start

/-- Art. 7(2): the schedule starts at 35 % at least, rises by at least 5 % a year and reaches
    60 % by 31 July 2013. -/
def Schedule.valid (s : Schedule) : Bool :=
  decide (firstYearBp ≤ s.shares.headD 0) && stepsOk s.shares &&
    decide (fullShareBp ≤ s.shareOn s.checkDate)

/-- Art. 7(2): the minimum steps alone (35, 40, 45, 50, 55 %) do not reach 60 % by 31 July 2013
    for a plan applied from 1 July 2009, under the plan-year assumption (the fifth plan year starts
    on 1 July 2013): faster steps are needed. -/
theorem minimum_steps_insufficient :
    (Schedule.mk ⟨2009, 7, 1⟩ [3500, 4000, 4500, 5000, 5500, 6000]).valid = false := by
  decide

/-- Art. 7(2): a non-vacuity witness, 35 %, 41 %, 47 %, 53 % and 60 % from 1 July 2009. -/
theorem faster_schedule_valid :
    (Schedule.mk ⟨2009, 7, 1⟩ [3500, 4100, 4700, 5300, 6000]).valid = true := by
  decide

/-- Art. 7(4) and (8): restocking is a conservation measure under Art. 38(2) of Regulation
    1198/2006 if part of a plan, with eels under 20 cm, contributing to the 40 % target. -/
def conservationMeasure (partOfPlan : Bool) (lengthMm : Nat) (contributes : Bool) : Bool :=
  partOfPlan && decide (lengthMm < restockingLimitMm) && contributes

/-- Art. 7(6): a significant decline of the average price of eels for restocking compared with
    other eels must be reported to the Commission. -/
def mustInformOfPriceDecline (significantDecline : Bool) : Bool := significantDecline

/-- Arts. 7(3) and 7(5): the systems a Member State reserving small eels establishes. -/
structure RestockingSystems where
  /-- Art. 7(3): a reporting system ensuring that the percentages are used for restocking. -/
  reportingSystem : Bool
  /-- Art. 7(5): a system to monitor prices of eels under 12 cm, reported annually. -/
  priceMonitoring : Bool
  deriving DecidableEq, Repr

/-- Arts. 7(3) and 7(5): both systems are in place. -/
def RestockingSystems.ok (r : RestockingSystems) : Bool := r.reportingSystem && r.priceMonitoring

/-! ## Art. 8: Community waters -/

/-- Art. 8(2): Community waters are those seaward of the boundary of the eel river basins. -/
def isCommunityWaters (maritime insideBasin : Bool) : Bool := maritime && !insideBasin

/-- Art. 8(1): the minimum reduction on date `d`, in basis points (see Assumptions). -/
def art8RequiredBp (d : Date) : Nat :=
  if d.toDays < implementationDate.toDays then 0
  else if d.toDays < secondStepFrom.toDays then 1500
  else if d.toDays < communityWatersFull.toDays then 3000
  else 5000

/-- Art. 8(1): the required reduction only grows over time. -/
theorem art8_mono {a b : Date} (h : a.toDays ≤ b.toDays) : art8RequiredBp a ≤ art8RequiredBp b := by
  have o1 : implementationDate.toDays < secondStepFrom.toDays := by decide
  have o2 : secondStepFrom.toDays < communityWatersFull.toDays := by decide
  unfold art8RequiredBp
  repeat' split
  all_goals omega

/-- Art. 8(1): the required reduction never exceeds the final 50 %. -/
theorem art8_le_half (d : Date) : art8RequiredBp d ≤ 5000 := by
  unfold art8RequiredBp
  repeat' split
  all_goals omega

/-- Art. 8(1): the Community waters fishery is compliant on `d` (either route). -/
def communityWatersCompliant (b : Baseline) (current : Nat) (d : Date) : Bool :=
  reducedBy (art8RequiredBp d) b current

/-! ## Art. 9: reporting -/

/-- Art. 9(1): year of the `n`-th report (0-based): every third year from 2012 for the first
    three, then every sixth year. -/
def reportYear (n : Nat) : Nat :=
  if n < 3 then 2012 + 3 * n else 2018 + 6 * (n - 2)

/-- Art. 9(1): deadline of the `n`-th report (see Assumptions). -/
def reportDeadline (n : Nat) : Date := ⟨reportYear n, 6, 30⟩

/-- Art. 9(1): the first report is due by 30 June 2012. -/
theorem reportDeadline_zero : reportDeadline 0 = firstReport := by decide

/-- Art. 9(1): the first six report years. -/
theorem reportYears : (List.range 6).map reportYear = [2012, 2015, 2018, 2024, 2030, 2036] := by
  decide

/-- Art. 9(1): report years strictly increase. -/
theorem reportYear_lt (n : Nat) : reportYear n < reportYear (n + 1) := by
  unfold reportYear
  repeat' split
  all_goals omega

/-- Art. 9(1): after the third report the interval is six years. -/
theorem reportYear_six (n : Nat) (h : 2 ≤ n) : reportYear (n + 1) = reportYear n + 6 := by
  unfold reportYear
  repeat' split
  all_goals omega

/-- Art. 9(1)(a) to (d): the content of a report. -/
structure Report where
  /-- Art. 9(1)(a): proportion of silver eel biomass escaping relative to the target. -/
  escapement : Bool
  /-- Art. 9(1)(b): fishing effort and the reduction under Arts. 4(2) and 5(4). -/
  effort : Bool
  /-- Art. 9(1)(c): mortality outside the fishery and the reduction under Art. 2(10). -/
  otherMortality : Bool
  /-- Art. 9(1)(d): eels under 12 cm caught and their uses. -/
  smallEels : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the report contains the estimates of points (a) to (d). -/
def Report.complete (r : Report) : Bool :=
  r.escapement && r.effort && r.otherMortality && r.smallEels

/-! ## Arts. 10 to 12: control, information and trade -/

/-- Art. 10: the control and catch monitoring system in waters other than Community waters. -/
structure ControlSystem where
  /-- Art. 10(1): adapted to inland fisheries and consistent with Regulation 2847/93. -/
  consistent : Bool
  /-- Art. 10(2): description of all allocation of fishing rights, privately owned waters
      included. -/
  describesAllocation : Bool
  deriving DecidableEq, Repr

/-- Art. 10: the system meets both requirements. -/
def ControlSystem.ok (c : ControlSystem) : Bool := c.consistent && c.describesAllocation

/-- Art. 11: information concerning fishing activities. -/
structure FishingInfo where
  /-- Art. 11(1), first indent: vessels authorised in Community waters, whatever their length. -/
  vesselList : Bool
  /-- Art. 11(1), second indent: vessels, entities or fishermen authorised in eel river basins. -/
  basinList : Bool
  /-- Art. 11(1), third indent: bodies authorised for the first marketing of eel. -/
  firstSaleList : Bool
  /-- Art. 11(2): estimate of recreational fishermen and their catches. -/
  recreationalEstimate : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): the lists are due from 1 January 2009; Art. 11(2) applies throughout. -/
def FishingInfo.compliant (i : FishingInfo) (d : Date) : Bool :=
  i.recreationalEstimate &&
    (decide (d.toDays < listsDeadline.toDays) || (i.vesselList && i.basinList && i.firstSaleList))

/-- Art. 12: control of imports and exports of eel. -/
structure TradeControls where
  /-- Art. 12, first indent: origin and traceability of all live eels imported or exported. -/
  traceability : Bool
  /-- Art. 12, second indent: Community eel exported caught consistently with Community
      conservation measures. -/
  exportsChecked : Bool
  /-- Art. 12, third indent: eel imported from regional fisheries organisation waters caught
      consistently with its rules. -/
  importsChecked : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the measures are due no later than 1 July 2009. -/
def TradeControls.compliant (t : TradeControls) (d : Date) : Bool :=
  decide (d.toDays < implementationDate.toDays) ||
    (t.traceability && t.exportsChecked && t.importsChecked)

/-- Art. 12: before 1 July 2009 nothing is yet due. -/
theorem trade_before (t : TradeControls) (d : Date) (h : d.toDays < implementationDate.toDays) :
    t.compliant d = true := by
  simp [TradeControls.compliant, h]

/-! ## Link with the EMFAF -/

/-- Helper reusing the eel exception of `Fisheries.EMFAF` (Art. 21(5) of Regulation 2021/1139):
    the 120-day activity requirement for temporary cessation support does not apply to eel
    fisheries, so the activity days are irrelevant. -/
theorem emfaf_eel_activity_irrelevant (r : EMFAF.TempRequest) (h : r.eel = true) (n : Nat) :
    ({ r with activityDays := n } : EMFAF.TempRequest).eligible = r.eligible := by
  simp [EMFAF.TempRequest.eligible, h]

/-! ## Non-vacuity -/

/-- Helper for Arts. 2 and 7: a complete plan permitting glass eel fishing with restocking. -/
def examplePlan : Plan :=
  { target := ⟨[.habitatBased, .similarSystems], false⟩, describesSituation := true,
    measures := [.reduceCommercialFishing, .restocking, .turbineSwitchOff], monitoring := true,
    timeSchedule := true, firstYearMeasures := true, nonFisheryNotNecessary := false,
    controlDescription := true, permitsGlassEelFishing := true, restockingPercentages := true,
    restockingQuantity := true }

/-- Arts. 2 and 7: the example plan is complete, so `Plan.complete` is satisfiable. -/
theorem examplePlan_complete : examplePlan.complete = true := by decide

/-- Art. 2(5)(a): relying on insufficient pre-1980 data is not a valid basis. -/
theorem pre1980_insufficient :
    (TargetBasis.mk [.pre1980Data] false).valid = false := by decide

/-! ## Wave completion: Arts. 1, 2, 6, 7, 9 to 12 -/

/-- Art. 1(3): measures are without prejudice to Directives 92/43 and 2000/60. -/
def withoutPrejudiceTo : List String := ["Directive 92/43/EEC", "Directive 2000/60/EC"]

/-- Art. 1(2): the Black Sea decision follows the Art. 30(2) procedure of Regulation 2371/2002
    after consulting STECF. -/
def blackSeaProcedure : String := "Regulation (EC) No 2371/2002, Art. 30(2), after STECF consultation"

/-- Art. 2(2): basins are defined having maximum regard to the WFD administrative arrangements. -/
def basinsFollowWfd : String := "Directive 2000/60/EC, Art. 3"

/-- Art. 2(10): non-fishery mortality measures are required as soon as possible unless not
    necessary for the objective. -/
def nonFisheryMeasuresRequired (necessaryForObjective : Bool) : Bool := necessaryForObjective

/-- Art. 2(12): a plan is a national management plan within a Community conservation measure
    under Art. 24(1)(v) of Regulation 1198/2006 (EFF). -/
def effStatus : String := "Regulation (EC) No 1198/2006, Art. 24(1)(v)"

/-- Art. 6(2): a basin extending beyond the Union, plan for the Union part only if the third
    countries do not participate. -/
def unionPartPlanAllowed (thirdCountriesParticipate : Bool) : Bool := !thirdCountriesParticipate

/-- Art. 6(3): Arts. 2, 4 and 5 apply mutatis mutandis to transboundary plans. -/
def art6_3Articles : List Nat := [2, 4, 5]

/-- Art. 7(4): plans state the quantity of eels under 20 cm needed for restocking. -/
def restockingQuantityStated (stated : Bool) : Bool := stated

/-- Art. 7(5): annual Commission report on prices of eels under 12 cm; Member States monitor and
    report prices annually. -/
def priceReportFrequencyMonths : Nat := 12

/-- Art. 7(7): after the 2011 evaluation the Council decides by qualified majority on a
    Commission proposal. -/
def art7_7Voting : String := "qualified majority, on a Commission proposal"

/-- Art. 9(1): the four best estimates every report contains. -/
inductive ReportEstimate where
  | escapementProportion | fishingEffort | nonFisheryMortality | smallEelUse
  deriving DecidableEq, Repr

/-- Art. 9(2): the 2013 evaluation is accompanied by an STECF opinion. -/
def art9_2Ok (statisticalScientific stecfOpinion : Bool) : Bool := statisticalScientific && stecfOpinion

/-- Art. 9(3): the Council decides by qualified majority on alternative measures after the
    Commission proposal. -/
def art9_3Voting : String := "qualified majority"

/-- Art. 10(1): consistency with Regulation 2847/93; Art. 10(2) all allocation systems,
    including privately owned waters. -/
def art10Ok (consistentWith2847 allocationDescribed privateWatersIncluded : Bool) : Bool :=
  consistentWith2847 && allocationDescribed && privateWatersIncluded

/-- Art. 11(3): the information is provided on a Commission request. -/
def art11MustProvide (commissionRequested : Bool) : Bool := commissionRequested

/-- Art. 11(1): the three lists. -/
inductive Art11List where
  | flagVessels | basinFishers | firstMarketing
  deriving DecidableEq, Repr

/-- Art. 12: the three trade duties. -/
inductive TradeDuty where
  | liveEelTraceability | exportConsistency | importRfmoConsistency
  deriving DecidableEq, Repr

def tradeDuties : List TradeDuty := [.liveEelTraceability, .exportConsistency, .importRfmoConsistency]

end EuLaw.Fisheries.Eel
