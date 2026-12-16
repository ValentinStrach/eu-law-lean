import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Prevention and reduction of environmental pollution by asbestos: Directive 87/217/EEC

Source: Council Directive 87/217/EEC of 19 March 1987 on the prevention and reduction of
environmental pollution by asbestos, OJ L 85, 28.3.1987, p. 40, CELEX 31987L0217, ELI
<https://eur-lex.europa.eu/eli/dir/1987/217/oj>, consolidated version 01987L0217-20180704
(amended by Directive 91/692/EEC, Regulation 807/2003 and Decision (EU) 2018/853),
retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the objective is to prevent and reduce pollution by asbestos for the protection of
  human health and the environment, without prejudice to the workers' Directive 83/477/EEC
  (Art. 1(2)): an obligation of that Directive stays in force alongside this one.
* Art. 2: asbestos is six fibrous silicates (crocidolite, actinolite, anthophyllite,
  chrysotile, amosite, tremolite); raw asbestos is crushed ore; use of asbestos is handling
  more than 100 kg of raw asbestos a year for ore production (without the mining process) or
  the manufacture and finishing of eight product groups (cement, friction products, filters,
  textiles, paper and card, jointing, packaging and reinforcement materials, floor
  coverings, fillers); working of products is any activity other than use liable to release
  asbestos; waste as defined in Directive 75/442/EEC.
* Art. 3: emissions to air, discharges to water and solid waste reduced at source and
  prevented as far as reasonably practicable, with best available technology not entailing
  excessive cost for the use of asbestos, including recycling.
* Art. 4: air concentration at most 0,1 mg/m3 through the discharge ducts; a Member State may
  exempt plants with less than 5 000 m3/hour of total gaseous discharges and at most
  0,5 g/hour of asbestos.
* Art. 5: 30 g of total suspended matter per m3 of aqueous effluent; recycling of cement
  effluent, and 30 g/m3 authorised for paper or board effluent during routine cleaning.
* Art. 6: measurements at regular intervals, Annex methods or equivalent ones, notification
  to the Commission, and its report five years after notification of the Directive.
* Art. 7: no significant pollution from the working of asbestos products, nor from
  demolition and removal, with the plan of work of Art. 12 of Directive 83/477/EEC
  prescribing the preventive measures.
* Art. 8: no fibre release or liquid spill in the transport and deposition of waste, and
  landfill waste treated, packaged or covered so that no asbestos is released.
* Art. 9: a Member State may keep more stringent provisions.
* Art. 10: the Annex is adapted to technical progress, but the adaptation may not change
  the limit values of Arts. 4 and 5.
* Art. 11: a Committee of Member State representatives chaired by the Commission.
* Art. 12: the Commission is assisted by that Committee under Arts. 5 and 7 of Decision
  1999/468/EC, with a three-month period, and the Committee adopts its rules of procedure.
* Art. 13: further Commission proposals in the light of medical knowledge and technical
  progress.
* Art. 14: transposition by 31 December 1988 and, for Arts. 4 and 5 of plants built or
  authorised before that date, by 30 June 1991.
* Art. 15: the Directive is addressed to the Member States.

Assumptions:
* Member State competence over each plant or installation is not modelled.
* The Annex's sampling and analysis methods are not modelled beyond the equivalence rule of
  Art. 6(2); the limit values are kept in the units of the text (micrograms per m3 for air,
  grams per m3 for water).
* "As far as reasonably practicable" (Art. 3) and "significant" pollution (Art. 7) are
  Booleans.
* The lists of minerals and product groups are closed inductives, with an `other` case.

Not modelled: the Annex, and the
national reporting obligations of Art. 6(3) beyond the Commission's report.
-/

namespace EuLaw.Chemicals.AsbestosPollution

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: objective -/

/-- Art. 1(1): the Directive protects human health and the environment. -/
def protects (humanHealth environment : Bool) : Bool := humanHealth && environment

/-- Art. 1(1): both interests are necessary. -/
theorem protects_needs_both (h e : Bool) (h' : protects h e = true) :
    h = true ∧ e = true := by
  have hh := h'
  simp only [protects, Bool.and_eq_true] at hh
  exact hh

/-! ## Art. 2: definitions -/

/-- Art. 2(1): the fibrous silicates, and any other mineral. -/
inductive Mineral where
  | crocidolite
  | actinolite
  | anthophyllite
  | chrysotile
  | amosite
  | tremolite
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): asbestos is the six fibrous silicates. -/
def asbestosMinerals : List Mineral :=
  [.crocidolite, .actinolite, .anthophyllite, .chrysotile, .amosite, .tremolite]

/-- Art. 2(1): six minerals. -/
theorem mineral_count : asbestosMinerals.length = 6 := rfl

/-- Art. 2(1): chrysotile is asbestos. -/
theorem chrysotile_listed : Mineral.chrysotile ∈ asbestosMinerals := by decide

/-- Art. 2(1): any other mineral is not asbestos. -/
theorem other_not_listed : Mineral.other ∉ asbestosMinerals := by decide

/-- Art. 2(3): the product groups manufactured and finished with raw asbestos, and any
    other product. -/
inductive AsbestosProduct where
  | cement
  | friction
  | filters
  | textiles
  | paper
  | jointing
  | floorCoverings
  | fillers
  | other
  deriving DecidableEq, Repr

/-- Art. 2(3)(b): the eight product groups. -/
def manufacturedProducts : List AsbestosProduct :=
  [.cement, .friction, .filters, .textiles, .paper, .jointing, .floorCoverings, .fillers]

/-- Art. 2(3)(b): eight product groups. -/
theorem product_count : manufacturedProducts.length = 8 := rfl

/-- Art. 2(3)(b): asbestos cement is one of them. -/
theorem cement_listed : AsbestosProduct.cement ∈ manufacturedProducts := by decide

/-- Art. 2(3): the quantity threshold of the use of asbestos, in kg of raw asbestos a year.
    -/
def rawAsbestosKgPerYear : Nat := 100

/-- Art. 2(3): use of asbestos is handling more than 100 kg a year for ore production or
    for manufacturing and finishing the listed products. -/
def isUse (kgPerYear : Nat) (oreProduction manufacturing : Bool) : Bool :=
  decide (rawAsbestosKgPerYear < kgPerYear) && (oreProduction || manufacturing)

/-- Art. 2(3): exactly 100 kg is not a use (the text says more than 100). -/
theorem exactly_100_not_use : isUse 100 true false = false := rfl

/-- Art. 2(3): 101 kg is a use. -/
theorem above_100_is_use : isUse 101 true false = true := rfl

/-- Art. 2(3): a use needs one of the two activities. -/
theorem use_needs_activity : isUse 101 false false = false := rfl

/-- Art. 2(4): the working of products is an activity other than use liable to release
    asbestos. -/
def isWorking (use liableToRelease : Bool) : Bool := !use && liableToRelease

/-- Art. 2(4): a use is never a working of products. -/
theorem working_not_use (u l : Bool) (h : isWorking u l = true) : u = false := by
  cases u <;> simp [isWorking] at h ⊢

/-- Art. 2(4): without a release there is no working. -/
theorem no_release_no_working (u : Bool) : isWorking u false = false := by
  cases u <;> rfl

/-! ## Art. 3: best available technology not entailing excessive cost -/

/-- Art. 3(1): the best available technology, if it does not entail excessive cost. -/
def batNeoc (bestAvailable excessiveCost : Bool) : Bool := bestAvailable && !excessiveCost

/-- Art. 3(1): the best technology at excessive cost is not required. -/
theorem excessive_cost_excused : batNeoc true true = false := rfl

/-- Art. 3(1): a less than best technology is not enough, even if cheap. -/
theorem not_best_refused : batNeoc false false = false := rfl

/-- Art. 3(1): the best technology at acceptable cost is required. -/
theorem best_without_excessive_cost : batNeoc true false = true := rfl

/-! ## Art. 4: limit value for asbestos in air -/

/-- Art. 4(1): the limit value, in micrograms per m3 (0,1 mg). -/
def airLimitMicrograms : Nat := 100

/-- Art. 4(1): a measured concentration is within the limit. -/
def withinAirLimit (measuredMicrograms : Nat) : Bool :=
  decide (measuredMicrograms ≤ airLimitMicrograms)

/-- Art. 4(1): exactly at the limit value is allowed (the text says not exceed). -/
theorem air_at_limit : withinAirLimit 100 = true := rfl

/-- Art. 4(1): above the limit value is not allowed. -/
theorem air_above_limit : withinAirLimit 101 = false := rfl

/-- Art. 4(2): the exemption volume threshold, in m3 per hour. -/
def exemptionM3PerHour : Nat := 5000

/-- Art. 4(2): the exemption asbestos threshold, in mg per hour (0,5 g). -/
def exemptionMgPerHour : Nat := 500

/-- Art. 4(2): a plant may be exempted below 5 000 m3/hour and at most 0,5 g/hour. -/
def mayExempt (m3PerHour mgPerHour : Nat) : Bool :=
  decide (m3PerHour < exemptionM3PerHour) && decide (mgPerHour ≤ exemptionMgPerHour)

/-- Art. 4(2): both thresholds met at their boundary. -/
theorem exempt_at_boundary : mayExempt 4999 500 = true := rfl

/-- Art. 4(2): 5 000 m3/hour is too much (the text says less than). -/
theorem not_exempt_at_volume : mayExempt 5000 500 = false := rfl

/-- Art. 4(2): above 0,5 g/hour no exemption. -/
theorem not_exempt_above_mass : mayExempt 4999 501 = false := rfl

/-- Art. 4(2): both conditions are necessary. -/
theorem exemption_needs_both (m g : Nat) (h : mayExempt m g = true) :
    m < exemptionM3PerHour ∧ g ≤ exemptionMgPerHour := by
  have h' := h
  simp only [mayExempt, Bool.and_eq_true] at h'
  exact ⟨of_decide_eq_true h'.1, of_decide_eq_true h'.2⟩

/-! ## Art. 5: aqueous effluent -/

/-- Art. 5(a): the limit value of total suspended matter, in grams per m3. -/
def aqueousLimitGramsPerM3 : Nat := 30

/-- Art. 5(a): a suspended matter concentration is within the limit. -/
def withinAqueousLimit (gramsPerM3 : Nat) : Bool :=
  decide (gramsPerM3 ≤ aqueousLimitGramsPerM3)

/-- Art. 5(a): exactly 30 g/m3 is allowed. -/
theorem aqueous_at_limit : withinAqueousLimit 30 = true := rfl

/-- Art. 5(a): above 30 g/m3 is not allowed. -/
theorem aqueous_above_limit : withinAqueousLimit 31 = false := rfl

/-! ## Art. 6: measurement -/

/-- Art. 6(1): measurements at regular intervals means a positive number of intervals. -/
def regularMeasurements (intervals : Nat) : Bool := decide (0 < intervals)

/-- Art. 6(2): the Annex method or any other method giving equivalent results. -/
def methodValid (annexMethod equivalentResults : Bool) : Bool :=
  annexMethod || equivalentResults

/-- Art. 6(2): an equivalent method is accepted. -/
theorem equivalent_accepted : methodValid false true = true := rfl

/-- Art. 6(2): without any method there is no valid measurement. -/
theorem no_method_refused : methodValid false false = false := rfl

/-- Art. 6(3): the Commission reports five years after notification of the Directive. -/
def reportYears : Nat := 5

/-! ## Art. 7: working of products, demolition -/

/-- Art. 7: no significant pollution, and the plan of work prescribes the preventive
    measures. -/
def workOrDemolitionOk (significantPollution planPrescribesPrevention : Bool) : Bool :=
  !significantPollution && planPrescribesPrevention

/-- Art. 7: significant pollution is not allowed. -/
theorem pollution_forbidden : workOrDemolitionOk true true = false := rfl

/-- Art. 7: the plan of work is required. -/
theorem plan_required : workOrDemolitionOk false false = false := rfl

/-- Art. 7: both conditions met. -/
theorem work_ok : workOrDemolitionOk false true = true := rfl

/-! ## Art. 8: waste -/

/-- Art. 8: no fibre release and no liquid spill in the transport and deposition of waste.
    -/
def transportOk (fibreRelease liquidSpill : Bool) : Bool := !fibreRelease && !liquidSpill

/-- Art. 8: a fibre release is not allowed. -/
theorem fibre_release_forbidden : transportOk true false = false := rfl

/-- Art. 8: a liquid spill is not allowed. -/
theorem spill_forbidden : transportOk false true = false := rfl

/-- Art. 8: without release or spill the transport is allowed. -/
theorem transport_ok : transportOk false false = true := rfl

/-- Art. 8: landfill waste treated, packaged or covered so that no asbestos is released. -/
def landfillOk (treated packaged covered : Bool) : Bool := treated || packaged || covered

/-- Art. 8: one of the three protective measures at least. -/
theorem landfill_needs_one : landfillOk false false false = false := rfl

/-- Art. 8: packaging alone is enough. -/
theorem landfill_packaged : landfillOk false true false = true := rfl

/-! ## Art. 9: more stringent national provisions -/

/-- Art. 9: a national air limit at least as stringent as the Directive's. -/
def atLeastAsStringent (nationalMicrograms : Nat) : Bool :=
  decide (nationalMicrograms ≤ airLimitMicrograms)

/-- Art. 9: a stricter national limit is allowed. -/
theorem stricter_allowed : atLeastAsStringent 50 = true := rfl

/-- Art. 9: the Directive's own limit is allowed. -/
theorem equal_allowed : atLeastAsStringent 100 = true := rfl

/-- Art. 9: a weaker national limit is not. -/
theorem weaker_not_allowed : atLeastAsStringent 101 = false := rfl

/-! ## Art. 10: adaptation of the Annex -/

/-- Art. 10: an adaptation of the Annex keeps the two limit values. -/
def adaptationAllowed (air aqueous : Nat) : Bool :=
  (air == airLimitMicrograms) && (aqueous == aqueousLimitGramsPerM3)

/-- Art. 10: an adaptation of the methods alone is allowed. -/
theorem method_adaptation_allowed : adaptationAllowed 100 30 = true := rfl

/-- Art. 10: changing a limit value is refused. -/
theorem limit_change_refused : adaptationAllowed 200 30 = false := rfl

/-! ## Arts. 11 and 12: the committee -/

/-- Art. 11(1): the Committee for the adaptation to technical progress. -/
structure Committee where
  memberStateRepresentatives : Bool
  commissionChair : Bool
  /-- Art. 12(3): the rules of procedure are adopted. -/
  rulesAdopted : Bool
  deriving Repr

/-- Art. 11(1): the Committee is made of Member State representatives and chaired by the
    Commission. -/
def committeeSetUp (c : Committee) : Bool := c.memberStateRepresentatives && c.commissionChair

/-- Arts. 11 and 12: the Committee is set up and has adopted its rules of procedure. -/
def committeeOperative (c : Committee) : Bool := committeeSetUp c && c.rulesAdopted

/-- Art. 11(1): the Committee must be set up before it can act. -/
theorem operative_needs_setup (c : Committee) (h : committeeOperative c = true) :
    committeeSetUp c = true := by
  have h' := h
  simp only [committeeOperative, Bool.and_eq_true] at h'
  exact h'.1

/-- Art. 12(3): the rules of procedure are needed. -/
theorem rules_needed (c : Committee) (h : committeeOperative c = true) :
    c.rulesAdopted = true := by
  have h' := h
  simp only [committeeOperative, Bool.and_eq_true] at h'
  exact h'.2

/-- Art. 12(2): the period of the committee procedure, in months. -/
def committeeMonths : Nat := 3

/-! ## Art. 13: further proposals -/

/-- Art. 13(2): a proposal rests on medical knowledge or technical progress. -/
def proposalJustified (medicalProgress technicalProgress : Bool) : Bool :=
  medicalProgress || technicalProgress

/-- Art. 13(2): without either ground, no proposal is justified. -/
theorem no_proposal_without_ground : proposalJustified false false = false := rfl

/-! ## Art. 14: transposition -/

/-- Art. 14(1): the general transposition deadline. -/
def transposition : Date := ⟨1988, 12, 31⟩

/-- Art. 14(2): the deadline for Arts. 4 and 5 as regards plants built or authorised before
    the general deadline. -/
def transpositionExistingPlants : Date := ⟨1991, 6, 30⟩

/-- Art. 14(2): existing plants get the later deadline for Arts. 4 and 5. -/
def deadline (existingPlant : Bool) : Date :=
  if existingPlant then transpositionExistingPlants else transposition

/-- Art. 14(1) and (2): the existing-plant deadline is the later one. -/
theorem existing_plant_later : transposition.toDays < transpositionExistingPlants.toDays := by
  decide

/-- Art. 14(2): existing plants. -/
theorem existing_plant_deadline : deadline true = transpositionExistingPlants := rfl

/-- Art. 14(1): other plants. -/
theorem new_plant_deadline : deadline false = transposition := rfl

/-- Publication in the Official Journal (OJ L 85, 28.3.1987). -/
def published : Date := ⟨1987, 3, 28⟩

/-- Art. 14: the transposition deadline comes after publication. -/
theorem deadline_after_publication : published.toDays < transposition.toDays := by decide

/-! ## Art. 15: addressees -/

/-- Art. 15: the Directive is addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 15: a Member State is an addressee. -/
theorem addressed_to_member_state : addressed true = true := rfl

/-- Art. 15: any other subject is not. -/
theorem not_addressed_to_other : addressed false = false := rfl

/-! ## Art. 1(2): without prejudice to Directive 83/477/EEC -/

/-- Art. 1(2): a measure is required where Directive 83/477/EEC or this Directive requires
    it; this Directive never removes an obligation of the workers' Directive. -/
def requiredOverall (underWorkersDirective underThisDirective : Bool) : Bool :=
  underWorkersDirective || underThisDirective

/-- Art. 1(2): an obligation of Directive 83/477/EEC stays whatever this Directive says. -/
theorem workers_directive_preserved (t : Bool) : requiredOverall true t = true := by
  cases t <;> rfl

end EuLaw.Chemicals.AsbestosPollution
