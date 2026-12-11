import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.HygieneAnimalOrigin
import EuLawLean.Institutions.OfficialJournal

/-!
# Hygiene of foodstuffs, Regulation (EC) No 852/2004

Regulation (EC) No 852/2004 of the European Parliament and of the Council of 29 April 2004 on
the hygiene of foodstuffs (OJ L 139, 30.4.2004, p. 1, corrected OJ L 226, 25.6.2004, p. 3),
ELI <http://data.europa.eu/eli/reg/2004/852/oj>.

Source: consolidated version 02004R0852-20210324 (24 March 2021), retrieved from CELLAR. The
amending acts recorded by CELLAR are Commission Regulation (EC) No 1019/2008 (Annex II),
Regulation (EC) No 219/2009 (regulatory procedure with scrutiny, Arts. 4(4), 6(3)(c), 12, 13,
14(3)), the corrigendum 32004R0852R(13) of 2016 and Commission Regulation (EU) 2021/382 (Annex
II: allergen management in Chapter IX point 9, food donation in Chapter Va, food safety
culture in Chapter XIa). All of them are earlier than the version used and are included in it.
Pending: the food and feed safety simplification omnibus, COM(2025) 1030 (2025/0410(COD)),
amends this Regulation; it is not modelled.

Reuses `EuLaw.Food.GeneralFoodLaw.Stage` (the stages of production, processing and
distribution, Art. 3(16) of Regulation 178/2002, which Art. 2(2) makes applicable) and the
approval rule of Regulation 853/2004 (`EuLaw.Food.HygieneAnimalOrigin.needsApproval`, Art. 4(2)
of that Regulation), to which Art. 6(3)(b) refers.

Checked figures and rules:
* Art. 1(1): the Regulation applies to all stages of production, processing and distribution
  of food and to exports. Art. 1(2): it does not apply to (a) primary production for private
  domestic use, (b) domestic preparation, handling or storage of food for private domestic
  consumption, (c) the direct supply, by the producer, of small quantities of primary products
  to the final consumer or to local retail directly supplying the final consumer, (d) collection
  centres and tanneries that are food businesses only because they handle raw material for
  gelatine or collagen. Art. 1(3): Member States lay down national rules for activity (c).
* Art. 2(1)(m) to (o): processing substantially alters the initial product (heating, smoking,
  curing, maturing, drying, marinating, extraction, extrusion); dividing, slicing, boning,
  mincing, chilling, freezing, deep-freezing or thawing leave a product unprocessed. Art. 2(1)(g)
  to (i): potable water, clean seawater, clean water. Art. 2(2): the definitions of Regulation
  178/2002 apply.
* Art. 3: operators ensure that all stages under their control satisfy the hygiene requirements.
* Art. 4(1), (2): primary production and the associated operations of Annex I comply with
  Annex I Part A; later stages comply with Annex II; both with any specific requirements of
  Regulation 853/2004. Annex I Part A point 1: the associated operations are (a) transport,
  storage and handling at the place of production without substantially altering the nature of
  the products, (b) transport of live animals, (c) for plant products, fishery products and wild
  game, transport of unaltered primary products from the place of production to an
  establishment. Art. 4(3): the five specific hygiene measures (microbiological criteria,
  targets, temperature control, cold chain, sampling and analysis). Art. 4(6): the guides are an
  aid to compliance.
* Art. 5(1), (2): a permanent procedure based on the seven HACCP principles (a) to (g), in that
  order; each principle builds only on earlier ones ((f) verifies (a) to (e), (g) documents
  (a) to (f)); review after any modification of product, process or step. Art. 5(3): only for
  stages after primary production and the associated operations. Art. 5(2)(g), (4)(a), (5):
  flexibility: documents commensurate with the nature and size of the business, evidence in the
  manner the authority requires, procedures from HACCP guides.
* Art. 6(2): every establishment carrying out any stage of production, processing and
  distribution is notified for registration; up-to-date information, including closure.
  Art. 6(3): approval, after at least one on-site visit, where required by (a) national law,
  (b) Regulation 853/2004 or (c) a Commission decision.
* Arts. 7 to 9: guides to good practice are voluntary (Art. 7, second paragraph); a national
  guide is assessed (Art. 8(3)) and forwarded to the Commission only if it complies (Art. 8(4));
  Community guides are published in the C series of the Official Journal (Art. 9(5)).
* Arts. 10 and 11: the hygiene requirements of food law for imports (Art. 11 of 178/2002) and
  exports (Art. 12 of 178/2002) include Arts. 3 to 6.
* Art. 13(3) to (7): national adaptations of Annex II: aim of traditional methods or regions with
  special geographical constraints, otherwise only construction, layout and equipment;
  comments within three months of receipt of the notification, four months on request for the
  adaptations of Art. 13(4)(b); adoption under a Commission decision or one month after the
  expiry of that period if the Commission has signalled neither comments nor a proposed decision.
* Art. 18: entry into force on the 20th day after publication (30 April 2004, so 20 May 2004);
  application 18 months after the last of 853/2004, 854/2004 and Directive 2004/41 entered into
  force, but not before 1 January 2006.
* Annex II Chapter IX point 5: food supporting pathogens or toxins is not kept at temperatures
  that might result in a risk to health; the cold chain is not interrupted; limited periods
  outside temperature control are permitted for the practicalities of handling during
  preparation, transport, storage, display and service, if no risk to health results.
* Annex II Chapter XII: food handlers supervised and instructed or trained commensurately;
  those responsible for the HACCP procedure or for the operation of guides trained in the
  HACCP principles; national training requirements.

Assumptions:
* Whether an excursion outside temperature control is "limited" and whether it results in a
  risk to health are factual inputs (Annex II Chapter IX point 5 sets no figure).
* The stages of an establishment under Regulation 853/2004 are derived from its operations:
  primary production, transport, storage (ambient or cold), retail and handling (processing).
* Art. 13(6), second sentence: the four-month period is taken to apply when a Member State has
  asked for it and the adaptation falls under Art. 13(4)(b) (construction, layout, equipment).
* "Months" in Art. 13(6) and (7) and Art. 18 are computed with `Date.addMonths` (same day of
  the month, clamped to the month's length).
* The direct supply of Art. 1(2)(c) is outside the Regulation, so no Art. 6 registration under
  it; national rules under Art. 1(3) may provide otherwise (not modelled).

Not modelled: the detail of Annex I (Part A points 2 to 9, Part B), Annex II Chapters I to VIII,
X, XI, Va and XIa, the implementing procedures (Arts. 12, 14, 15), the report (Art. 16) and the
repeal of Directive 93/43/EEC (Art. 17).
-/

namespace EuLaw.Food.FoodHygiene

open EuLaw.Time
open EuLaw.Food

/-! ## Art. 1: scope -/

/-- Art. 1(2): activities to which the Regulation does not apply. -/
inductive Exclusion where
  /-- (a) primary production for private domestic use. -/
  | privatePrimaryProduction
  /-- (b) domestic preparation, handling or storage of food for private domestic consumption. -/
  | domesticPreparation
  /-- (c) direct supply, by the producer, of small quantities of primary products to the final
      consumer or to local retail establishments directly supplying the final consumer. -/
  | directSupplySmallPrimary
  /-- (d) collection centres and tanneries that are food businesses only because they handle
      raw material for gelatine or collagen. -/
  | gelatineRawMaterialCollector
  deriving DecidableEq, Repr

/-- Art. 1(1), (2): an activity of production, processing or distribution of food (exports
    included), with the exclusion that may apply to it. -/
structure Activity where
  /-- Art. 1(2): the exclusion that applies, if any. -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 1(1), (2): the Regulation applies to the activity. -/
def applies (a : Activity) : Bool := a.exclusion.isNone

/-- Art. 1(3): Member States must lay down national rules for the activity. -/
def nationalRulesRequired (a : Activity) : Bool := a.exclusion == some .directSupplySmallPrimary

/-- Art. 1(2): an excluded activity is outside the Regulation. -/
theorem excluded_not_applies (a : Activity) (e : Exclusion) (h : a.exclusion = some e) :
    applies a = false := by
  simp [applies, h]

/-- Art. 1(3): national rules are required only for an excluded activity (the direct supply of
    small quantities), never for one the Regulation governs. -/
theorem nationalRules_only_excluded (a : Activity) (h : nationalRulesRequired a = true) :
    applies a = false := by
  simp [nationalRulesRequired] at h
  simp [applies, h]

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(m), (n): treatments of a foodstuff. -/
inductive Treatment where
  /-- (m) heating. -/
  | heating
  /-- (m) smoking. -/
  | smoking
  /-- (m) curing. -/
  | curing
  /-- (m) maturing. -/
  | maturing
  /-- (m) drying. -/
  | drying
  /-- (m) marinating. -/
  | marinating
  /-- (m) extraction. -/
  | extraction
  /-- (m) extrusion. -/
  | extrusion
  /-- (n) dividing, parting, severing, slicing, boning, mincing, skinning, grinding, cutting. -/
  | cutting
  /-- (n) cleaning, trimming, husking, milling. -/
  | cleaning
  /-- (n) chilling. -/
  | chilling
  /-- (n) freezing or deep-freezing. -/
  | freezing
  /-- (n) thawing. -/
  | thawing
  deriving DecidableEq, Repr

/-- Art. 2(1)(m): the treatment is processing (substantially alters the initial product). -/
def Treatment.isProcessing : Treatment → Bool
  | .heating | .smoking | .curing | .maturing | .drying | .marinating | .extraction
  | .extrusion => true
  | _ => false

/-- Art. 2(1)(n), (o): a product is processed if it underwent at least one processing
    treatment; otherwise it is unprocessed. -/
def processed (ts : List Treatment) : Bool := ts.any Treatment.isProcessing

/-- Art. 2(1)(n): chilling, freezing and thawing leave a product unprocessed. -/
theorem cold_treatments_unprocessed :
    processed [.cutting, .chilling, .freezing, .thawing] = false := by decide

/-- Art. 2(1)(o): adding a processing treatment makes a product processed. -/
theorem processing_makes_processed (ts : List Treatment) (t : Treatment)
    (h : t.isProcessing = true) : processed (t :: ts) = true := by
  simp [processed, h]

/-- Art. 2(1)(g) to (i): kinds of water. -/
inductive Water where
  /-- (g) potable water (Directive 98/83/EC, now Directive (EU) 2020/2184). -/
  | potable
  /-- (h) clean seawater. -/
  | cleanSeawater
  /-- (i) fresh water of a quality similar to clean seawater. -/
  | cleanFreshwater
  /-- Any other water. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(i): clean water means clean seawater and fresh water of a similar quality. -/
def Water.isClean : Water → Bool
  | .cleanSeawater | .cleanFreshwater => true
  | _ => false

/-- Annex I Part A point 4(d) and 5(c): potable water or clean water may be used in primary
    production to prevent contamination. -/
def Water.primaryProductionOk (w : Water) : Bool := w == .potable || w.isClean

/-! ## Art. 4: Annex I or Annex II -/

/-- Annex I Part A point 1: a handling operation on primary products. -/
structure Operation where
  /-- Primary production itself. -/
  primaryProduction : Bool := false
  /-- Point 1(a): transport, storage or handling at the place of production. -/
  atPlaceOfProduction : Bool := false
  /-- Points 1(a), (c): the nature of the products is substantially altered. -/
  substantiallyAltered : Bool := false
  /-- Point 1(b): transport of live animals. -/
  liveAnimalTransport : Bool := false
  /-- Point 1(c): transport from the place of production to an establishment. -/
  deliveryToEstablishment : Bool := false
  /-- Point 1(c): plant products, fishery products or wild game. -/
  plantFisheryOrGame : Bool := false
  deriving DecidableEq, Repr

/-- Annex I Part A point 1: the operation is primary production or an associated operation. -/
def Operation.annexI (o : Operation) : Bool :=
  o.primaryProduction ||
    (o.atPlaceOfProduction && !o.substantiallyAltered) ||
    o.liveAnimalTransport ||
    (o.deliveryToEstablishment && o.plantFisheryOrGame && !o.substantiallyAltered)

/-- Art. 4(1), (2): the general hygiene annex that applies. -/
inductive HygieneAnnex where
  /-- Art. 4(1): Annex I Part A. -/
  | annexIPartA
  /-- Art. 4(2): Annex II. -/
  | annexII
  deriving DecidableEq, Repr

/-- Art. 4(1), (2): Annex I Part A for primary production and associated operations, Annex II
    for every later stage. -/
def annexFor (o : Operation) : HygieneAnnex := if o.annexI then .annexIPartA else .annexII

/-- Art. 4(1), Annex I Part A point 1(a): substantially altering the products at the farm
    (e.g. making cheese) takes the operation out of Annex I. -/
theorem altered_at_farm_annexII :
    annexFor { atPlaceOfProduction := true, substantiallyAltered := true } = .annexII := by
  decide

/-- Art. 4(3): specific hygiene measures to be adopted as appropriate. -/
inductive SpecificMeasure where
  /-- (a) compliance with microbiological criteria. -/
  | microbiologicalCriteria
  /-- (b) procedures to meet targets. -/
  | targets
  /-- (c) temperature control requirements. -/
  | temperatureControl
  /-- (d) maintenance of the cold chain. -/
  | coldChain
  /-- (e) sampling and analysis. -/
  | samplingAnalysis
  deriving DecidableEq, Repr

/-- Art. 4(3)(a) to (e): the list of specific hygiene measures. -/
def specificMeasures : List SpecificMeasure :=
  [.microbiologicalCriteria, .targets, .temperatureControl, .coldChain, .samplingAnalysis]

/-- Art. 4(3): the list is complete. -/
theorem specificMeasures_complete (m : SpecificMeasure) : m ∈ specificMeasures := by
  cases m <;> decide

/-! ## Art. 5: HACCP -/

/-- Art. 5(2): the HACCP principles. -/
inductive Principle where
  /-- (a) identify hazards to be prevented, eliminated or reduced to acceptable levels. -/
  | hazardAnalysis
  /-- (b) identify the critical control points. -/
  | criticalControlPoints
  /-- (c) establish critical limits at the critical control points. -/
  | criticalLimits
  /-- (d) establish and implement monitoring procedures at the critical control points. -/
  | monitoring
  /-- (e) establish corrective actions when a critical control point is not under control. -/
  | correctiveActions
  /-- (f) establish verification procedures, carried out regularly. -/
  | verification
  /-- (g) establish documents and records commensurate with the nature and size of the
      business. -/
  | documentation
  deriving DecidableEq, Repr

/-- Art. 5(2): the position of the principle, (a) = 0 to (g) = 6. -/
def Principle.index : Principle → Nat
  | .hazardAnalysis => 0
  | .criticalControlPoints => 1
  | .criticalLimits => 2
  | .monitoring => 3
  | .correctiveActions => 4
  | .verification => 5
  | .documentation => 6

/-- Art. 5(2): the seven principles in the order of the Regulation. -/
def principles : List Principle :=
  [.hazardAnalysis, .criticalControlPoints, .criticalLimits, .monitoring, .correctiveActions,
    .verification, .documentation]

/-- Art. 5(2): the principles each one refers to in its wording: (b) the hazards, (c) the
    control points and identified hazards, (d) the control points, (e) monitoring at a control
    point, (f) the measures in (a) to (e), (g) the measures in (a) to (f). -/
def Principle.refersTo : Principle → List Principle
  | .hazardAnalysis => []
  | .criticalControlPoints => [.hazardAnalysis]
  | .criticalLimits => [.hazardAnalysis, .criticalControlPoints]
  | .monitoring => [.criticalControlPoints]
  | .correctiveActions => [.criticalControlPoints, .monitoring]
  | .verification =>
      [.hazardAnalysis, .criticalControlPoints, .criticalLimits, .monitoring, .correctiveActions]
  | .documentation =>
      [.hazardAnalysis, .criticalControlPoints, .criticalLimits, .monitoring, .correctiveActions,
        .verification]

/-- Art. 5(2): there are exactly seven principles, all distinct. -/
theorem principles_seven : principles.length = 7 ∧ principles.Nodup := by decide

/-- Art. 5(2): every principle is in the list. -/
theorem principles_complete (p : Principle) : p ∈ principles := by
  cases p <;> decide

/-- Art. 5(2): the list follows the order (a) to (g). -/
theorem principles_ordered : principles.map Principle.index = [0, 1, 2, 3, 4, 5, 6] := by decide

/-- Art. 5(2): each principle builds only on earlier principles. -/
theorem refersTo_earlier (p q : Principle) (h : q ∈ p.refersTo) : q.index < p.index := by
  cases p <;> cases q <;> simp_all [Principle.refersTo, Principle.index]

/-- Art. 5(2)(f), (g): verification covers all earlier principles and documentation covers all
    others. -/
theorem documentation_covers_all (p : Principle) (h : p ≠ .documentation) :
    p ∈ Principle.documentation.refersTo := by
  cases p <;> simp_all [Principle.refersTo]

/-- Art. 5(3): the stage of the food chain at which the operator acts. -/
def haccpRequired (o : Operation) : Bool := !o.annexI

/-- Art. 5(3): HACCP does not bind primary production (Art. 16(2) only asked the Commission to
    consider an extension). -/
theorem primary_no_haccp (o : Operation) (h : o.primaryProduction = true) :
    haccpRequired o = false := by
  simp [haccpRequired, Operation.annexI, h]

/-- Art. 5(2)(g), (5): how the operator's HACCP procedure was built. -/
inductive ProcedureSource where
  /-- A procedure developed by the business itself. -/
  | ownStudy
  /-- Art. 5(5): procedures set out in a guide for the application of the HACCP principles. -/
  | guide
  deriving DecidableEq, Repr

/-- Art. 5(1), (2), (4): an operator's HACCP procedure. -/
structure HaccpProcedure where
  /-- Art. 5(1): the principles the procedure implements. -/
  implemented : List Principle
  /-- Art. 5(2)(g), (5): source of the procedure (both are allowed). -/
  source : ProcedureSource := .ownStudy
  /-- Art. 5(1): the procedure is permanent and maintained. -/
  permanent : Bool := true
  /-- Art. 5(2), last subparagraph: product, process or a step was modified. -/
  modifiedSinceReview : Bool := false
  /-- Art. 5(2), last subparagraph: the procedure was reviewed after the modification. -/
  reviewedAfterModification : Bool := false
  /-- Art. 5(4)(b): the documents describing the procedure are up to date. -/
  documentsUpToDate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1), (2), (4)(b): the procedure complies. Art. 5(2)(g) and (5): the size of the
    business and the use of a guide shape the documents, not which principles apply. -/
def HaccpProcedure.compliant (h : HaccpProcedure) : Bool :=
  principles.all (· ∈ h.implemented) && h.permanent &&
    (!h.modifiedSinceReview || h.reviewedAfterModification) && h.documentsUpToDate

/-- Art. 5(2): a procedure missing any principle does not comply. -/
theorem missing_principle_noncompliant (h : HaccpProcedure) (p : Principle)
    (hp : p ∉ h.implemented) : h.compliant = false := by
  have hm := principles_complete p
  simp only [HaccpProcedure.compliant, Bool.and_eq_false_iff]
  left; left; left
  simp only [List.all_eq_false]
  exact ⟨p, hm, by simpa using hp⟩

/-- Art. 5(2), last subparagraph: a modification without review breaks compliance. -/
theorem unreviewed_modification_noncompliant (h : HaccpProcedure)
    (hm : h.modifiedSinceReview = true) (hr : h.reviewedAfterModification = false) :
    h.compliant = false := by
  simp [HaccpProcedure.compliant, hm, hr]

/-- Art. 5(5): a procedure taken from a HACCP guide complies on the same terms as one the
    business developed itself (flexibility for small businesses). -/
theorem guide_same_terms (h : HaccpProcedure) :
    ({ h with source := .guide } : HaccpProcedure).compliant = h.compliant := rfl

/-! ## Art. 6: registration and approval -/

/-- Helper for Art. 6(2): the stage (Art. 3(16) of Regulation 178/2002) of an operation listed
    in Art. 4(2) of Regulation 853/2004. -/
def opStage : HygieneAnimalOrigin.Operation → GeneralFoodLaw.Stage
  | .primaryProduction => .primaryProduction
  | .transport => .transport
  | .ambientStorage | .coldStorage => .storage
  | .retailExempt | .retailCovered => .retail
  | .handling => .processing

/-- Art. 2(1)(c), Art. 6: an establishment (any unit of a food business). -/
structure Establishment where
  /-- Art. 6(2): stages of production, processing and distribution carried out. -/
  stages : List GeneralFoodLaw.Stage := []
  /-- Art. 6(3)(b): the products of animal origin and operations, for Regulation 853/2004. -/
  animalOrigin : Option HygieneAnimalOrigin.Establishment := none
  /-- Art. 1(2): exclusion from the Regulation, if any. -/
  exclusion : Option Exclusion := none
  /-- Art. 6(3)(a): national law of the Member State of location requires approval. -/
  nationalApproval : Bool := false
  /-- Art. 6(3)(c): a Commission decision requires approval. -/
  commissionApproval : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2): all stages carried out, including those of its animal-origin operations. -/
def Establishment.allStages (e : Establishment) : List GeneralFoodLaw.Stage :=
  e.stages ++ (match e.animalOrigin with
    | some a => a.operations.map opStage
    | none => [])

/-- Art. 6(3)(b): Regulation 853/2004 (Art. 4(2)) requires approval. -/
def approvalUnder853 (e : Establishment) : Bool :=
  match e.animalOrigin with
  | some a => HygieneAnimalOrigin.needsApproval a
  | none => false

/-- Art. 6(2): every establishment carrying out a stage of production, processing or
    distribution must be notified for registration. -/
def needsRegistration (e : Establishment) : Bool := e.exclusion.isNone && !e.allStages.isEmpty

/-- Art. 6(3): approval is required under national law, Regulation 853/2004 or a Commission
    decision. -/
def needsApproval (e : Establishment) : Bool :=
  e.exclusion.isNone && (e.nationalApproval || approvalUnder853 e || e.commissionApproval)

/-- Helper for Art. 6(3)(b): an establishment needing approval under 853/2004 carries out at
    least one operation. -/
theorem operations_ne_nil (a : HygieneAnimalOrigin.Establishment)
    (h : HygieneAnimalOrigin.needsApproval a = true) : a.operations ≠ [] := by
  intro hn
  simp [HygieneAnimalOrigin.needsApproval, hn] at h

/-- Art. 6(2), (3)(b): an establishment that requires approval under Regulation 853/2004 also
    requires registration. -/
theorem approval853_needsRegistration (e : Establishment) (h : approvalUnder853 e = true)
    (hx : e.exclusion = none) : needsRegistration e = true := by
  unfold needsRegistration Establishment.allStages
  cases ho : e.animalOrigin with
  | none => simp [approvalUnder853, ho] at h
  | some a =>
    have hne := operations_ne_nil a (by simpa [approvalUnder853, ho] using h)
    simp [hx, hne]

/-- Art. 6(2), (3): any establishment needing approval that carries out a stage also needs
    registration: approval adds to registration, it never replaces it. -/
theorem approval_needsRegistration (e : Establishment) (h : needsApproval e = true)
    (hs : e.allStages ≠ []) : needsRegistration e = true := by
  simp only [needsApproval, Bool.and_eq_true] at h
  simp [needsRegistration, h.1, hs]

/-- Art. 6(2), (3): the administrative position of an establishment. -/
structure AdminStatus where
  /-- Art. 6(2): notified to the competent authority for registration. -/
  notified : Bool := false
  /-- Art. 6(2), second subparagraph: information (changes, closure) up to date. -/
  infoUpToDate : Bool := true
  /-- Art. 6(3): approval granted. -/
  approved : Bool := false
  /-- Art. 6(3): on-site visits made before approval. -/
  onSiteVisits : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 6(3): an approval counts only if granted after at least one on-site visit. -/
def AdminStatus.validApproval (s : AdminStatus) : Bool := s.approved && decide (1 ≤ s.onSiteVisits)

/-- Art. 6(2), (3): the establishment meets its registration and approval duties. -/
def adminOk (e : Establishment) (s : AdminStatus) : Bool :=
  (!needsRegistration e || (s.notified && s.infoUpToDate)) &&
    (!needsApproval e || s.validApproval)

/-- Art. 6(3): an approval without an on-site visit is not valid. -/
theorem no_visit_no_approval (e : Establishment) (s : AdminStatus) (h : needsApproval e = true)
    (hv : s.onSiteVisits = 0) : adminOk e s = false := by
  simp [adminOk, AdminStatus.validApproval, h, hv]

/-- Art. 6(2), (3)(b): an approved establishment under 853/2004 that was never notified for
    registration is still in breach. -/
theorem approved_unregistered (e : Establishment) (s : AdminStatus)
    (h : approvalUnder853 e = true) (hx : e.exclusion = none) (hn : s.notified = false) :
    adminOk e s = false := by
  simp [adminOk, approval853_needsRegistration e h hx, hn]

/-- Art. 6(2), (3): counterexample to "registration implies approval": a bakery with no
    animal-origin product subject to Annex III of 853/2004 needs registration only. -/
theorem bakery_registration_only :
    needsRegistration { stages := [.processing, .retail] } = true ∧
      needsApproval { stages := [.processing, .retail] } = false := by decide

/-- Art. 1(2)(c), Art. 6(2): a farmer selling a few boxes of apples at the farm gate is outside
    the Regulation, so no registration under it. -/
theorem farmGate_no_registration :
    needsRegistration
      { stages := [.primaryProduction, .retail], exclusion := some .directSupplySmallPrimary } =
        false := by decide

/-! ## Arts. 7 to 9: guides to good practice -/

/-- Art. 7, second paragraph: the use of guides is voluntary. -/
def guidesMandatory : Bool := false

/-- Art. 8: a national guide to good practice. -/
structure NationalGuide where
  /-- Art. 8(1)(a): developed in consultation with affected parties. -/
  consulted : Bool
  /-- Art. 8(1)(b): regard to Codex Alimentarius codes of practice. -/
  codexRegard : Bool
  /-- Art. 8(1)(c): concerns primary production (then regard to Annex I Part B). -/
  primaryProduction : Bool := false
  /-- Art. 8(1)(c): regard to the recommendations of Annex I Part B. -/
  annexIPartBRegard : Bool := false
  /-- Art. 8(3)(b): practicable for the sectors concerned. -/
  practicable : Bool
  /-- Art. 8(3)(c): suitable as a guide to compliance with Arts. 3, 4 and 5. -/
  suitable : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1), (3): the guide passes the Member State's assessment, so it is forwarded to the
    Commission's register (Art. 8(4)). -/
def NationalGuide.forwardable (g : NationalGuide) : Bool :=
  g.consulted && g.codexRegard && (!g.primaryProduction || g.annexIPartBRegard) &&
    g.practicable && g.suitable

/-- Art. 8(1)(c): a primary production guide that ignores Annex I Part B is not forwarded. -/
theorem primaryGuide_needs_partB (g : NationalGuide) (hp : g.primaryProduction = true)
    (hb : g.annexIPartBRegard = false) : g.forwardable = false := by
  simp [NationalGuide.forwardable, hp, hb]

/-! ## Arts. 10 and 11: imports and exports -/

/-- Art. 10: the articles of this Regulation included in the import requirements of Art. 11
    of Regulation 178/2002. -/
def importArticles : List Nat := [3, 4, 5, 6]

/-- Art. 11: the articles included in the export requirements of Art. 12 of Regulation
    178/2002. -/
def exportArticles : List Nat := [3, 4, 5, 6]

/-- Arts. 10 and 11: imported food meets the hygiene requirements if it complies with each
    article (or an equivalent, under Art. 11 of 178/2002, outside this model). -/
def hygieneRequirementsMet (arts : List Nat) (complies : Nat → Bool) : Bool := arts.all complies

/-- Arts. 10 and 11: imports and exports are held to the same articles. -/
theorem imports_exports_same : importArticles = exportArticles := rfl

/-- Art. 10: food from a third-country plant without a HACCP procedure (Art. 5) fails. -/
theorem import_needs_haccp (c : Nat → Bool) (h : c 5 = false) :
    hygieneRequirementsMet importArticles c = false := by
  simp [hygieneRequirementsMet, importArticles, h]

/-! ## Art. 13: national adaptations of Annex II -/

/-- Art. 13(4): the aim of a national adaptation. -/
inductive AdaptationAim where
  /-- (a)(i) the continued use of traditional methods. -/
  | traditionalMethods
  /-- (a)(ii) regions subject to special geographical constraints. -/
  | geographicalConstraints
  /-- (b) other cases. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(4)(b): what an adaptation for another aim touches. -/
inductive AdaptationField where
  /-- Construction, layout and equipment of establishments. -/
  | constructionLayoutEquipment
  /-- Any other requirement of Annex II. -/
  | otherRequirement
  deriving DecidableEq, Repr

/-- Art. 13(4): the adaptation is admissible in substance. -/
def adaptationAdmissible (aim : AdaptationAim) (f : AdaptationField) : Bool :=
  aim != .other || f == .constructionLayoutEquipment

/-- Art. 13(6): months for written comments: three, or four for Art. 13(4)(b) adaptations at
    the request of a Member State. -/
def commentMonths (aim : AdaptationAim) (extensionRequested : Bool) : Nat :=
  if aim == .other && extensionRequested then 4 else 3

/-- Art. 13(7)(b): the earliest date of national adoption without a Commission decision: one
    month after the comment period, counted from receipt of the notification. -/
def earliestAdoption (receipt : Date) (aim : AdaptationAim) (ext : Bool) : Date :=
  receipt.addMonths (commentMonths aim ext + 1)

/-- Art. 13(7): the Member State may adopt the adaptation. -/
def mayAdoptAdaptation (receipt today : Date) (aim : AdaptationAim) (f : AdaptationField)
    (ext decisionAllows commissionSignalled : Bool) : Bool :=
  adaptationAdmissible aim f &&
    (decisionAllows || (!commissionSignalled && decide (earliestAdoption receipt aim ext ≤ today)))

/-- Art. 13(6): the period is three or four months. -/
theorem commentMonths_bounds (aim : AdaptationAim) (ext : Bool) :
    3 ≤ commentMonths aim ext ∧ commentMonths aim ext ≤ 4 := by
  unfold commentMonths; split <;> omega

/-- Art. 13(4)(a): an adaptation for traditional methods never gets the four-month period. -/
theorem traditional_three_months (ext : Bool) :
    commentMonths .traditionalMethods ext = 3 := by
  cases ext <;> rfl

/-- Art. 13(7): the earliest adoption date is not before receipt. -/
theorem receipt_le_earliest {r : Date} (hr : r.Valid) (aim : AdaptationAim) (ext : Bool) :
    r ≤ earliestAdoption r aim ext :=
  Date.toDays_le_addMonths hr _

/-- Art. 13(4)(b): an adaptation of hygiene rules (not construction) without a traditional or
    geographical aim is never admissible, whatever the timing. -/
theorem other_aim_other_field_never (r t : Date) (ext d c : Bool) :
    mayAdoptAdaptation r t .other .otherRequirement ext d c = false := by
  simp [mayAdoptAdaptation, adaptationAdmissible]

/-! ## Art. 18: entry into force and application -/

/-- Art. 18: publication in the Official Journal (OJ L 139, 30.4.2004). -/
def published : Date := ⟨2004, 4, 30⟩

/-- Art. 18, first paragraph: entry into force on the 20th day after publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 18, second and third paragraphs: the earliest date of application. -/
def applicationFloor : Date := ⟨2006, 1, 1⟩

/-- Art. 18, second and third paragraphs: application 18 months after the last of 853/2004,
    854/2004 and Directive 2004/41 entered into force, but not before 1 January 2006. -/
def applicationDate (lastInForce : Date) : Date :=
  let d := lastInForce.addMonths 18
  if d.toDays < applicationFloor.toDays then applicationFloor else d

/-- Art. 18, third paragraph: the Regulation never applies before 1 January 2006. -/
theorem floor_le_applicationDate (d : Date) : applicationFloor ≤ applicationDate d := by
  show applicationFloor.toDays ≤ (applicationDate d).toDays
  unfold applicationDate
  simp only
  split <;> omega

/-! ## Annex II Chapter IX point 5: cold chain -/

/-- Annex II Chapter IX point 5: the activity during a period outside temperature control. -/
inductive HandlingPurpose where
  /-- Preparation. -/
  | preparation
  /-- Transport. -/
  | transport
  /-- Storage. -/
  | storage
  /-- Display. -/
  | display
  /-- Service. -/
  | service
  /-- Anything else (e.g. a failed chiller left unattended). -/
  | other
  deriving DecidableEq, Repr

/-- Annex II Chapter IX point 5: a period outside temperature control. -/
structure Excursion where
  /-- The handling practicality it accommodates. -/
  purpose : HandlingPurpose
  /-- The period is limited. -/
  limited : Bool
  /-- It results in a risk to health. -/
  riskToHealth : Bool
  deriving DecidableEq, Repr

/-- Annex II Chapter IX point 5, third sentence: the excursion is permitted. -/
def Excursion.permitted (x : Excursion) : Bool :=
  x.purpose != .other && x.limited && !x.riskToHealth

/-- Annex II Chapter IX point 5: the cold chain is respected: for food supporting pathogens or
    toxins every excursion is a permitted one; other food is not subject to the rule. -/
def coldChainOk (temperatureSensitive : Bool) (xs : List Excursion) : Bool :=
  !temperatureSensitive || xs.all Excursion.permitted

/-- Annex II Chapter IX point 5: an excursion resulting in a risk to health breaks the cold
    chain, however short. -/
theorem risky_excursion_breaks (xs : List Excursion) (x : Excursion) (hx : x ∈ xs)
    (hr : x.riskToHealth = true) : coldChainOk true xs = false := by
  simp only [coldChainOk, Bool.not_true, Bool.false_or, List.all_eq_false]
  exact ⟨x, hx, by simp [Excursion.permitted, hr]⟩

/-- Annex II Chapter IX point 5: compliance over a chain is compliance over each segment. -/
theorem coldChain_append (xs ys : List Excursion) :
    coldChainOk true (xs ++ ys) = (coldChainOk true xs && coldChainOk true ys) := by
  simp [coldChainOk, List.all_append]

/-- Annex II Chapter IX point 5: an unbroken cold chain (no excursion) always complies. -/
theorem no_excursion_ok (t : Bool) : coldChainOk t [] = true := by
  cases t <;> rfl

/-- Annex II Chapter IX point 5: counterexample to "short periods are always allowed": a limited
    period at display that creates a risk to health is not permitted. -/
theorem limited_not_enough :
    Excursion.permitted ⟨.display, true, true⟩ = false := by decide

/-! ## Annex II Chapter XII: training -/

/-- Annex II Chapter XII: a member of staff. -/
structure Staff where
  /-- Point 1: handles food. -/
  handlesFood : Bool
  /-- Point 1: supervised and instructed or trained commensurately with the work. -/
  supervisedOrTrained : Bool
  /-- Point 2: responsible for the Art. 5(1) procedure or the operation of guides. -/
  haccpResponsible : Bool := false
  /-- Point 2: adequately trained in the HACCP principles. -/
  haccpTrained : Bool := false
  /-- Point 3: national training programme requirements met. -/
  nationalTrainingOk : Bool := true
  deriving DecidableEq, Repr

/-- Annex II Chapter XII points 1 to 3: training duties met for the staff member. -/
def Staff.trainingOk (s : Staff) : Bool :=
  (!s.handlesFood || s.supervisedOrTrained) && (!s.haccpResponsible || s.haccpTrained) &&
    s.nationalTrainingOk

/-- Annex II Chapter XII point 2: the HACCP team leader needs HACCP training, not only general
    hygiene training. -/
theorem haccpResponsible_needs_training (s : Staff) (h : s.haccpResponsible = true)
    (ht : s.haccpTrained = false) : s.trainingOk = false := by
  simp [Staff.trainingOk, h, ht]

/-! ## Overall compliance and non-vacuity -/

/-- Arts. 3 to 6 and Annex II Chapters IX and XII: an establishment after primary production
    meets the modelled duties. -/
def compliant (e : Establishment) (s : AdminStatus) (h : HaccpProcedure) (staff : List Staff)
    (temperatureSensitive : Bool) (xs : List Excursion) : Bool :=
  adminOk e s && h.compliant && staff.all Staff.trainingOk && coldChainOk temperatureSensitive xs

/-- Non-vacuity witness (Arts. 5 and 6, Annex II): a dairy plant under 853/2004, registered,
    approved after an on-site visit, with a full HACCP procedure, trained staff and a cold chain
    broken only for loading. -/
def dairy : Establishment :=
  { stages := [.processing],
    animalOrigin := some { products := [.milkAndDairy], operations := [.handling, .coldStorage] } }

/-- Art. 6(2), (3): administrative status of the `dairy` witness. -/
def dairyStatus : AdminStatus := { notified := true, approved := true, onSiteVisits := 1 }

/-- Art. 5(1), (2): HACCP procedure of the `dairy` witness. -/
def dairyHaccp : HaccpProcedure := { implemented := principles }

/-- Arts. 5 and 6, Annex II: the dairy complies, and it does need approval and registration. -/
theorem dairy_witness :
    needsApproval dairy = true ∧ needsRegistration dairy = true ∧
      compliant dairy dairyStatus dairyHaccp [⟨true, true, true, true, true⟩] true
        [⟨.transport, true, false⟩] = true := by decide

end EuLaw.Food.FoodHygiene
