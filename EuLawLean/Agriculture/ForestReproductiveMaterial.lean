import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.ForestReproductive

/-!
# Production and marketing of forest reproductive material, Regulation (EU) 2026/1392

Regulation (EU) 2026/1392 of the European Parliament and of the Council of 20 May 2026 on the
production and marketing of forest reproductive material, amending Regulations (EU) 2016/2031
and (EU) 2017/625 and repealing Council Directive 1999/105/EC (FRM Regulation),
OJ L, 2026/1392, 26.6.2026, ELI <http://data.europa.eu/eli/reg/2026/1392/oj>, CELEX 32026R1392.

## Version used
The original OJ text (CELEX 32026R1392), read on EUR-Lex on 24 December 2026. EUR-Lex marks the
act "In force" and lists no consolidated version and no amending act. Pending proposals were not
checked; none is modelled.

## Applicability on 24 December 2026
The Regulation entered into force on 16 July 2026 (Art. 39, first paragraph: twentieth day after
publication on 26 June 2026) but applies only from 17 July 2031 (Art. 39, second paragraph),
with no article applying earlier. On 24 December 2026 its rules are therefore not yet
applicable: Directive 1999/105/EC (module `EuLaw.Agriculture.ForestReproductive`) still governs
the marketing of forest reproductive material, and the repeal in Art. 37 takes effect only on
17 July 2031. The only provision already operative is the Commission's power to adopt delegated
acts, conferred for five years from 16 July 2026 (Art. 31(2)). The module models the rules as
they will apply from 17 July 2031 and every marketing decision returns `notYetApplicable` for a
date before then (`verdict`).

## Checked figures and rules
* Art. 2(1): Annex I species and their hybrids; a hybrid is covered if at least one parent
  species is listed. Art. 2(4)(a) to (e): exclusions (other plant reproductive material
  directives, ornamental material, identified export-only material, identified testing,
  science or selection material, service contracts under four conditions, condition (iv) not
  applying to transport services). Art. 2(5): national measures for species not listed.
* Art. 2(3): Annex I additions need significant area and economic value, marketing in at least
  two Member States, or importance for climate adaptation and genetic conservation.
* Annex I: 80 entries (a representative subset is encoded). Larix x eurolepis is no longer a
  separate entry; it is covered as a hybrid of Larix decidua and Larix kaempferi.
* Art. 3(33) to (37) and Annex VI: four categories; the Annex VI table (seed source: SI; stand:
  SI, selected, tested; seed orchard, parents of a family, clone, clonal mixture: qualified,
  tested) was checked against the Regulation and coincides with the table encoded for
  Directive 1999/105/EC, which is reused.
* Art. 4(1), (2), (4) to (6): only approved basic material; approval against Annexes II to V by
  unit of approval; national register with a unique register reference; re-inspection of
  selected, qualified and tested; withdrawal when requirements are no longer met.
* Art. 5(1)(a) to (d), 5(2)(a) to (e), 5(3) (five seed lot items, small quantities exempt from
  (b), (d) and (e)), 5(5) (first buyer before the germination result, one notification),
  5(6) (Annex VI).
* Art. 6: conservation approval by authorised professional operators. Art. 7: temporary
  authorisation of at most 12 months, still with official label and operator's document.
* Art. 10(1), 10(4): establishment, registration, contact person; records kept at least
  10 years from the end of the year in which the operator's document was created.
* Art. 11(1): eligibility for authorisation under official supervision. Art. 12(1), (2):
  corrective action within a specified period, then withdrawal or modification.
* Art. 14(1), 15(3)(e), (j), (k), 15(4): regions of provenance; register particulars by
  category; registration without procedure of basic material registered under Directive
  1999/105/EC before 17 July 2031.
* Art. 17(1), (3), (7): prior harvest notification, provisional label (four items), consignment
  records for at least 10 years.
* Art. 18(1), (4) to (7): master certificate bases, new certificate after subsequent vegetative
  propagation, mixing and subdivision, replacement of Directive certificates with the stated
  sentence.
* Art. 19(1) to (3): lots, same category after subsequent vegetative propagation, mixing rules
  (a) to (f) and the region code.
* Art. 20(1), (3), (5), (7): official label per lot (not printed for lots held and offered for
  sale), operator's document on delivery, label elements and "provisionally approved".
* Art. 21: seed units in sealed packages, except recalcitrant seeds.
* Art. 22: three conditions and Commission approval, source-identified only. Art. 23:
  provisional approval for the tested category for at most 10 years. Art. 24: at least two
  Member States. Art. 25(2), (3), (4): conditions for stricter national measures; adaptation of
  Directive measures by 17 July 2032.
* Art. 26(1), (4), 27(1) to (4): imports on equivalence or temporary derogation; IMSOC prior
  notice; OECD or equivalent certificate and label, records; replacement on import.
* Art. 31(2): delegation from 16 July 2026. Art. 33(1): first report by 17 July 2036.
  Art. 34(2): fraud penalties. Art. 37: repeal. Art. 38(1) to (3): stocks produced before
  17 July 2031 marketable until exhausted with the stated label; Directive certificates usable.
  Art. 39: entry into force and application.

## Assumptions
* Art. 39 sets one application date for the whole Regulation, so the repeal in Art. 37 and the
  transitional rules in Art. 38 operate from 17 July 2031; before that date the Directive
  regime applies.
* Art. 20(1), third subparagraph, is read as the special rule for lots held and offered for
  sale: a reference to the master certificate code and lot code replaces the printed official
  label required by Art. 5(1)(a); the operator's document is needed on delivery (Art. 20(3)).
* Art. 19(3)(a) is read as the only case allowing seed lots from different units of approval
  to be mixed; qualified and tested lots, and parts of plants lots, may be mixed only within a
  single unit of approval (points (e), (f)). The region code replaces the register reference
  whenever different units are mixed ("may" applied).
* Mixing lots of different origins other than non-indigenous with unknown origin (Art. 19(3)(d))
  is not regulated; the module treats such a mixture as having no determinable origin and
  refuses it, since the lot must state its origin (Art. 19(1)(i)).
* Category 2 NGT plants follow Art. 5(2)(c) like GMOs; category 1 NGT plants follow
  Art. 5(2)(d). Authorisations, declarations and qualitative assessments are Boolean inputs.
* Art. 7 relaxes Art. 5(2)(a), (b) and 5(3) but not Art. 5(2)(c) to (e), the official label or
  the operator's document.
* Art. 15(4) is read as a basis for registration that replaces the Annex assessment.
* The ten-year periods of Arts. 17(7) and 23(1) use Reg. 1182/71 `Period.years`, without the
  extension to a working day; the Art. 17(7) period is counted from the consignment.
* Art. 11(1)(b) requires qualification for each of inspections, sampling and testing that the
  operator asks to be authorised for, and at least one of them.

Not modelled: Annexes II to V (approval requirements), Annex VIII (correlation table), the
content of the master certificate (implementing acts under Art. 18(3)), contingency plans
(Art. 9), official supervision and controls (Arts. 13, 28 to 30), the Union list (Art. 16),
the committee procedure (Art. 32), the amendments of Regulations (EU) 2016/2031 and (EU) 2017/625
(Arts. 35, 36) and the special requirements of Art. 8 (delegated acts not yet adopted).
-/

namespace EuLaw.Agriculture.ForestReproductiveMaterial

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal
open EuLaw.Agriculture.ForestReproductive (Category BasicType annexVI needsReinspection
  needsRegionOfProvenance)

/-! ## Dates and applicability (Arts. 31, 33, 37 to 39) -/

/-- Art. 39: published in the Official Journal (OJ L, 2026/1392) on 26 June 2026. -/
def published : Date := ⟨2026, 6, 26⟩

/-- Art. 39, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 39 and Art. 31(2): entry into force on 16 July 2026. -/
theorem inForce_eq : inForce = ⟨2026, 7, 16⟩ := by decide

/-- Art. 39, second paragraph: the Regulation applies from 17 July 2031. -/
def applicationDate : Date := ⟨2031, 7, 17⟩

/-- The date at which this module states the law: 24 December 2026. -/
def referenceDate : Date := ⟨2026, 12, 24⟩

/-- Art. 39: whether the Regulation applies on a given day. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 39: on 24 December 2026 the Regulation is in force but not yet applicable. -/
theorem not_applicable_on_reference :
    inForce ≤ referenceDate ∧ applies referenceDate = false := by decide

/-- The legal regime governing forest reproductive material on a given day. -/
inductive Regime where
  /-- Directive 1999/105/EC, until its repeal takes effect (Arts. 37, 39). -/
  | directive1999
  /-- This Regulation, from 17 July 2031 (Art. 39). -/
  | regulation
  deriving DecidableEq, Repr

/-- Arts. 37 and 39: the Directive governs until 16 July 2031, the Regulation from 17 July 2031
    (assumption: the repeal takes effect on the application date). -/
def regimeOn (d : Date) : Regime := if applies d then .regulation else .directive1999

/-- Arts. 37 and 39: on 24 December 2026 Directive 1999/105/EC still governs. -/
theorem regime_on_reference : regimeOn referenceDate = .directive1999 := by decide

/-- Art. 39: the last day of the Directive regime is 16 July 2031. -/
theorem regime_switch :
    regimeOn ⟨2031, 7, 16⟩ = .directive1999 ∧ regimeOn ⟨2031, 7, 17⟩ = .regulation := by
  decide

/-- Art. 31(2): the delegation of power runs from 16 July 2026, the entry into force date. -/
def delegationStart : Date := ⟨2026, 7, 16⟩

/-- Art. 31(2): the delegation starts at entry into force, well before application, so
    delegated acts may already be adopted on 24 December 2026. -/
theorem delegation_operative :
    delegationStart = inForce ∧ delegationStart ≤ referenceDate ∧
      delegationStart < applicationDate := by decide

/-- Art. 25(4): Member States adapt their Directive Art. 7 measures by 17 July 2032. -/
def art25AdaptationDeadline : Date := ⟨2032, 7, 17⟩

/-- Art. 25(4): the adaptation deadline is one year after application. -/
theorem art25_one_year : art25AdaptationDeadline = applicationDate.addMonths 12 := by decide

/-- Art. 33(1): the first Member State report is due by 17 July 2036. -/
def firstReportDue : Date := ⟨2036, 7, 17⟩

/-- Art. 33(1): the first report falls five years after application. -/
theorem firstReport_five_years : firstReportDue = applicationDate.addMonths 60 := by decide

/-- Art. 33(1): the n-th report (n = 0 for the first) is due every five years thereafter. -/
def reportDue (n : Nat) : Date := firstReportDue.addMonths (60 * n)

/-! ## Scope (Arts. 2, 3(1)) and Annex I -/

/-- Annex I: a representative subset of the 80 entries, and `notListed` for any other tree
    species (Art. 2(5)). -/
inductive Species where
  | abiesAlba
  | ceratoniaSiliqua
  | fagusSylvatica
  | juglansSpp
  | larixDecidua
  | larixKaempferi
  | larixSibirica
  | oleaEuropaea
  | piceaAbies
  | pinusSylvestris
  | populusSpp
  | pseudotsugaMenziesii
  | quercusPetraea
  | quercusRobur
  | taxusBaccata
  | notListed
  deriving DecidableEq, Repr

/-- Annex I: number of entries of the list of tree species. -/
def annexIEntries : Nat := 80

/-- Annex I and Art. 19(1)(d): scientific names as written in Annex I. -/
def Species.scientificName : Species → String
  | .abiesAlba => "Abies alba Mill."
  | .ceratoniaSiliqua => "Ceratonia siliqua L."
  | .fagusSylvatica => "Fagus sylvatica L."
  | .juglansSpp => "Juglans spp."
  | .larixDecidua => "Larix decidua Mill."
  | .larixKaempferi => "Larix kaempferi (Lamb.) Carrière"
  | .larixSibirica => "Larix sibirica Ledeb."
  | .oleaEuropaea => "Olea europaea L."
  | .piceaAbies => "Picea abies Karst."
  | .pinusSylvestris => "Pinus sylvestris L."
  | .populusSpp => "Populus spp."
  | .pseudotsugaMenziesii => "Pseudotsuga menziesii (Mirb.) Franco"
  | .quercusPetraea => "Quercus petraea (Matt.) Liebl."
  | .quercusRobur => "Quercus robur L."
  | .taxusBaccata => "Taxus baccata L."
  | .notListed => "not listed in Annex I"

/-- Annex I: whether the species is listed. -/
def Species.listed (s : Species) : Bool := s != .notListed

/-- Art. 2(1) and 5(2)(a), (b): a species, or a natural or artificial hybrid of two species. -/
inductive Taxon where
  /-- A single species. -/
  | species (s : Species)
  /-- A hybrid of two parent species; `artificial` distinguishes artificial hybrids. -/
  | hybrid (p q : Species) (artificial : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1), second subparagraph: a hybrid is covered if at least one parent is listed. -/
def Taxon.covered : Taxon → Bool
  | .species s => s.listed
  | .hybrid p q _ => p.listed || q.listed

/-- Art. 5(2)(b): whether the taxon is an artificial hybrid. -/
def Taxon.artificialHybrid : Taxon → Bool
  | .hybrid _ _ a => a
  | .species _ => false

/-- Art. 2(1): Larix x eurolepis, the artificial hybrid of Larix decidua and Larix kaempferi. -/
def larixEurolepis : Taxon := .hybrid .larixDecidua .larixKaempferi true

/-- Art. 2(1), second subparagraph: Larix x eurolepis is covered although not listed itself. -/
theorem larixEurolepis_covered : larixEurolepis.covered = true := rfl

/-- Art. 2(1) and (5): a hybrid with one listed parent is covered whatever the other parent. -/
theorem hybrid_one_parent (p q : Species) (a : Bool) (h : p.listed = true) :
    (Taxon.hybrid p q a).covered = true := by simp [Taxon.covered, h]

/-- Art. 2(5): a hybrid with no listed parent is left to national measures. -/
theorem hybrid_no_parent_national (a : Bool) :
    (Taxon.hybrid .notListed .notListed a).covered = false := rfl

/-- Art. 2(4): the use or legal situation of the material. -/
inductive Use where
  /-- Art. 3(1): forestry and tree planting purposes; the Regulation applies. -/
  | forestry
  /-- Art. 2(4)(a): material covered by the agricultural and fruit plant directives listed. -/
  | otherSeedDirective
  /-- Art. 2(4)(b): propagating material of ornamental plants (Directive 98/56/EC). -/
  | ornamental
  /-- Art. 2(4)(c): produced solely for export to third countries. -/
  | exportOnly (identified : Bool)
  /-- Art. 2(4)(d): solely for official testing, scientific purposes or selection work. -/
  | testingScienceSelection (identified : Bool)
  /-- Art. 2(4)(e): service contract for cleaning, disinfection, treatment or transport. -/
  | serviceContract (noTitle traceable contractProvided registered transportOnly : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(4): whether the material is excluded from the Regulation. Points (c) and (d) need the
    material to be identified as such; point (e) needs conditions (i) to (iv), (iv) not applying
    to transport services. -/
def Use.excluded : Use → Bool
  | .forestry => false
  | .otherSeedDirective | .ornamental => true
  | .exportOnly i | .testingScienceSelection i => i
  | .serviceContract t tr c r tp => t && tr && c && (r || tp)

/-- Art. 2(4)(c): export material not identified as such stays within the Regulation. -/
theorem export_needs_identification : (Use.exportOnly false).excluded = false := rfl

/-- Art. 2(4)(e)(iv), second subparagraph: a transport provider need not be registered. -/
theorem transport_needs_no_registration :
    (Use.serviceContract true true true false true).excluded = true := rfl

/-- Art. 2(3), second subparagraph: criteria for adding a species to Annex I, (a) significant
    area and economic value, (b) marketed as FRM in at least two Member States, (c) importance
    for climate adaptation and conservation. -/
def annexIAdditionAllowed (significant : Bool) (memberStatesMarketing : Nat)
    (climateConservation : Bool) : Bool :=
  significant || memberStatesMarketing ≥ 2 || climateConservation

/-- Art. 2(3), third subparagraph: a species is removed when it meets none of the criteria. -/
def annexIRemovalRequired (significant : Bool) (memberStatesMarketing : Nat)
    (climateConservation : Bool) : Bool :=
  !annexIAdditionAllowed significant memberStatesMarketing climateConservation

/-! ## Categories and types of basic material (Arts. 3(33) to (37), 5(6), Annex VI) -/

/-- Art. 5(6) and Annex VI of this Regulation: the categories under which FRM from each type of
    basic material may be marketed. The table was checked against the Regulation and is the
    one encoded for Directive 1999/105/EC, which is reused. -/
def annexVITable : BasicType → Category → Bool := annexVI

/-- Annex VI: a seed source yields only source-identified FRM. -/
theorem seedSource_only_sourceIdentified (c : Category) :
    annexVITable .seedSource c = true ↔ c = .sourceIdentified := by
  cases c <;> decide

/-- Art. 3(35) and Annex VI: selected FRM comes only from stands. -/
theorem selected_only_stand (b : BasicType) (h : annexVITable b .selected = true) :
    b = .stand := by
  revert h; cases b <;> decide

/-- Art. 3(37) and Annex VI: every type of basic material except a seed source may yield
    tested FRM. -/
theorem tested_iff (b : BasicType) : annexVITable b .tested = true ↔ b ≠ .seedSource := by
  cases b <;> decide

/-! ## Approval of basic material (Arts. 4, 6, 15(4), 22, 23) -/

/-- Arts. 4(1), 6 and 22: who approves the basic material. -/
inductive Approver where
  /-- Art. 4(1): the competent authorities. -/
  | competentAuthority
  /-- Art. 6(1): a professional operator authorised to approve basic material for the
      conservation of forest genetic resources. -/
  | conservationOperator (authorised : Bool)
  /-- Art. 22(1): a professional operator authorised, upon Commission approval, to approve
      source-identified basic material where (a) the region of provenance has extreme weather
      and climatic conditions, (b) these reduce mast years, and (c) harvesting is remote and
      highly difficult to access. -/
  | art22Operator (commissionApproved extremeConditions fewerMastYears remote : Bool)
  deriving DecidableEq, Repr

/-- Arts. 4(2), 15(4) and 23(1): the basis on which the basic material counts as approved. -/
inductive Basis where
  /-- Art. 4(2): it fulfils Annex II, III, IV or V for its category. -/
  | annex
  /-- Art. 23(1): provisional approval for the tested category from the given date, where the
      provisional results support the assumption that the requirements will be met. -/
  | provisional (since : Date) (resultsSupport : Bool)
  /-- Art. 15(4): included in a Directive 1999/105/EC national register on the given date. -/
  | grandfathered (registered : Date)
  deriving DecidableEq, Repr

/-- Art. 23(1): day number of the last day of the ten-year provisional approval. -/
def provisionalLastDay (since : Date) : Nat := (Period.years 10).lastDay since

/-- Arts. 15(4) and 23(1): whether a non-Annex basis is valid on a given day. -/
def Basis.valid (c : Category) (now : Date) (annexMet : Bool) : Basis → Bool
  | .annex => annexMet
  | .provisional since ok => c == .tested && ok && decide (now.toDays ≤ provisionalLastDay since)
  | .grandfathered d => decide (d < applicationDate)

/-- Arts. 4, 6 and 22: whether the approver may approve basic material for the category. -/
def Approver.ok (c : Category) (conservationPurpose : Bool) : Approver → Bool
  | .competentAuthority => true
  | .conservationOperator a => a && conservationPurpose
  | .art22Operator cm e f r => c == .sourceIdentified && cm && e && f && r

/-- Art. 4: a unit of approval of basic material. -/
structure Approval where
  /-- Art. 3(7): type of basic material. -/
  basicType : BasicType
  /-- Art. 4(2): category of FRM it is approved for. -/
  category : Category
  /-- Arts. 4(1), 6, 22: the approver. -/
  approver : Approver
  /-- Arts. 4(2), 15(4), 23: the basis of approval. -/
  basis : Basis
  /-- Art. 4(2): the requirements of Annexes II to V are fulfilled. -/
  annexMet : Bool
  /-- Art. 4(6): the requirements of the Regulation are still met. -/
  stillMet : Bool
  /-- Art. 4(4): unique register reference of the unit of approval in the national register. -/
  registerRef : Option Nat
  /-- Arts. 3(1)(c), 6: the FRM is for the conservation of forest genetic resources. -/
  conservationPurpose : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2), (4), (6), 5(6), 6, 15(4), 22 and 23: whether the basic material is approved and
    registered on a given day. -/
def Approval.approved (a : Approval) (now : Date) : Bool :=
  annexVITable a.basicType a.category && a.stillMet && a.registerRef.isSome &&
    a.approver.ok a.category a.conservationPurpose &&
    a.basis.valid a.category now a.annexMet

/-- Art. 4(6): approval is withdrawn once the requirements are no longer met. -/
theorem withdrawn_not_approved (a : Approval) (now : Date) (h : a.stillMet = false) :
    a.approved now = false := by
  simp [Approval.approved, h]

/-- Art. 4(4): basic material without a register reference is not approved. -/
theorem unregistered_not_approved (a : Approval) (now : Date) (h : a.registerRef = none) :
    a.approved now = false := by
  simp [Approval.approved, h]

/-- Art. 22(1): an operator approval under Art. 22 is only for the source-identified category. -/
theorem art22_only_sourceIdentified {a : Approval} {now : Date} {cm e f r : Bool}
    (h : a.approved now = true) (ha : a.approver = .art22Operator cm e f r) :
    a.category = .sourceIdentified := by
  simp only [Approval.approved, Bool.and_eq_true] at h
  have h2 := h.1.2
  rw [ha] at h2
  simp only [Approver.ok, Bool.and_eq_true, beq_iff_eq] at h2
  exact h2.1.1.1.1

/-- Art. 23(1): provisional approval is only for the tested category. -/
theorem provisional_only_tested {a : Approval} {now since : Date} {ok : Bool}
    (h : a.approved now = true) (hb : a.basis = .provisional since ok) :
    a.category = .tested := by
  simp only [Approval.approved, Bool.and_eq_true] at h
  have h2 := h.2
  rw [hb] at h2
  simp only [Basis.valid, Bool.and_eq_true, beq_iff_eq] at h2
  exact h2.1.1

/-- Art. 23(1): a provisional approval lapses after ten years. -/
theorem provisional_lapses (c : Category) (now since : Date) (ok annexMet : Bool)
    (h : provisionalLastDay since < now.toDays) :
    (Basis.provisional since ok).valid c now annexMet = false := by
  simp [Basis.valid, Nat.not_le.mpr h]

/-- Arts. 4(2) and 5(6): approved basic material is always an Annex VI combination. -/
theorem approved_annexVI {a : Approval} {now : Date} (h : a.approved now = true) :
    annexVITable a.basicType a.category = true := by
  simp only [Approval.approved, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Art. 4(5): re-inspection at regular intervals for selected, qualified and tested. -/
def reinspectionRequired (c : Category) : Bool := needsReinspection c

/-- Art. 14(1): regions of provenance are demarcated for source-identified and selected. -/
def regionOfProvenanceRequired (c : Category) : Bool := needsRegionOfProvenance c

/-! ## National register (Art. 15(3)) -/

/-- Art. 15(3)(e): the location particulars given. -/
inductive Location where
  /-- Points (i), (ii): region of provenance and geographical position(s) or range. -/
  | regionAndPosition
  /-- Points (iii), (iv): exact geographical position(s) where the material is maintained. -/
  | exactPositions
  deriving DecidableEq, Repr

/-- Art. 15(3)(e)(i) to (iv): the location particulars required for each category. -/
def locationOk : Category → Location → Bool
  | .sourceIdentified, l | .selected, l => l == .regionAndPosition
  | .qualified, l | .tested, l => l == .exactPositions

/-- Art. 15(3): the particulars of a unit of approval checked by the module. -/
structure RegisterEntry where
  /-- Art. 15(3)(a): scientific name. -/
  scientificName : String
  /-- Art. 15(3)(b): category. -/
  category : Category
  /-- Art. 15(3)(c): type of basic material. -/
  basicType : BasicType
  /-- Art. 15(3)(d): register reference. -/
  registerRef : Nat
  /-- Art. 15(3)(e): location particulars. -/
  location : Location
  /-- Art. 15(3)(f): size in hectares or number of trees. -/
  size : Nat
  /-- Art. 15(3)(h): number of purposes of use stated. -/
  purposes : Nat
  /-- Art. 15(3)(j): GMO and NGT indications stated (relevant for the tested category). -/
  gmIndication : Bool
  /-- Art. 15(3)(k): place of production stated (relevant for qualified and tested). -/
  placeOfProduction : Bool
  deriving DecidableEq, Repr

/-- Art. 15(3): the entry is complete for its category. -/
def RegisterEntry.ok (e : RegisterEntry) : Bool :=
  e.scientificName != "" && annexVITable e.basicType e.category &&
    locationOk e.category e.location && e.size > 0 && e.purposes ≥ 1 &&
    (e.category != .tested || e.gmIndication) &&
    (e.category == .sourceIdentified || e.category == .selected || e.placeOfProduction)

/-- Art. 15(4): basic material in a Directive 1999/105/EC register before 17 July 2031 is
    registered without the registration procedure. -/
def grandfathered (registeredUnderDirective : Option Date) : Bool :=
  match registeredUnderDirective with
  | some d => decide (d < applicationDate)
  | none => false

/-! ## Marketing requirements (Arts. 5, 7, 10(1), 20, 21) -/

/-- Art. 5(2)(c), (d): genetic modification status of the FRM. -/
inductive GmStatus where
  /-- No GMO and no NGT plant. -/
  | conventional
  /-- Art. 5(2)(c): a GMO, authorised for cultivation and not excluded in the Member State. -/
  | gmo (authorised notExcluded : Bool)
  /-- Art. 5(2)(c): a category 2 NGT plant, authorised and not excluded. -/
  | ngt2 (authorised notExcluded : Bool)
  /-- Art. 5(2)(d): a category 1 NGT plant, with a status declaration or progeny of one. -/
  | ngt1 (declared : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(2)(c), (d): the category and authorisation rule for modified material. -/
def gmRuleOk (c : Category) : GmStatus → Bool
  | .conventional => true
  | .gmo a n | .ngt2 a n => c == .tested && a && n
  | .ngt1 d => c == .tested && d

/-- Art. 5(2)(a), (b): artificial hybrids cannot be source-identified. -/
def hybridRuleOk (t : Taxon) (c : Category) : Bool := !t.artificialHybrid || c != .sourceIdentified

/-- Art. 5(2)(c), (d): modified material is marketable only as tested. -/
theorem gm_only_tested {c : Category} {g : GmStatus} (h : gmRuleOk c g = true)
    (hg : g ≠ .conventional) : c = .tested := by
  cases g with
  | conventional => exact absurd rfl hg
  | gmo a n => simp [gmRuleOk] at h; exact h.1.1
  | ngt2 a n => simp [gmRuleOk] at h; exact h.1.1
  | ngt1 d => simp [gmRuleOk] at h; exact h.1

/-- Art. 5(3): seed lot information. Purity is (pure seed, other seed, inert matter) in basis
    points of weight. -/
structure SeedInfo where
  /-- Art. 5(3)(a): purity fractions, if stated. -/
  purity : Option (Nat × Nat × Nat)
  /-- Art. 5(3)(b): germination (or viability) percentage stated. -/
  germination : Bool
  /-- Art. 5(3)(c): weight of 1 000 pure seeds stated. -/
  thousandSeedWeight : Bool
  /-- Art. 5(3)(d): germinable (or viable) seeds per kilogram or litre stated. -/
  germinablePerUnit : Bool
  /-- Art. 5(3)(e): hybrid percentage stated. -/
  hybridPercentage : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3)(a): the three purity fractions are stated and sum to 100 %. -/
def purityOk : Option (Nat × Nat × Nat) → Bool
  | some (p, o, i) => p + o + i == 10000
  | none => false

/-- Art. 5(3) and (5): the seed information is complete. Small quantities need not fulfil (b),
    (d) and (e); the first-buyer derogation of Art. 5(5) suspends (b) and (d). -/
def seedInfoOk (artificialHybrid smallQuantity firstBuyer : Bool) (s : SeedInfo) : Bool :=
  purityOk s.purity && s.thousandSeedWeight &&
    (smallQuantity ||
      ((s.germination || firstBuyer) && (s.germinablePerUnit || firstBuyer) &&
        (!artificialHybrid || s.hybridPercentage)))

/-- Art. 5(5): the first-buyer derogation applies to the first buyer, to make the current
    season's crop rapidly available, once the operator has notified the competent authority. -/
def firstBuyerDerogation (firstBuyer currentSeason notified : Bool) : Bool :=
  firstBuyer && currentSeason && notified

/-- Art. 5(3), second subparagraph: small quantities need no germination information. -/
theorem small_quantity_no_germination (h : Bool) :
    seedInfoOk h true false ⟨some (9500, 100, 400), false, true, false, false⟩ = true := rfl

/-- Arts. 5(1)(a) and 20(1): who issued the official label. -/
inductive LabelIssuer where
  /-- Art. 5(1)(a)(i): the competent authority. -/
  | competentAuthority
  /-- Art. 5(1)(a)(ii): the professional operator, authorised under Art. 11. -/
  | operator (authorised : Bool)
  deriving DecidableEq, Repr

/-- Arts. 5(1)(a) and 11(1): the issuer may issue official labels. -/
def LabelIssuer.ok : LabelIssuer → Bool
  | .competentAuthority => true
  | .operator a => a

/-- Arts. 3(2), 5(3), 21: the form of the FRM. -/
inductive Form where
  /-- A seed lot (Art. 3(16)): Art. 5(3) and Art. 21 apply. -/
  | seedLot
  /-- Other seed units, such as cones or fruits (Art. 3(2)): Art. 21 applies. -/
  | otherSeedUnits
  /-- Parts of plants (Art. 3(4)). -/
  | partsOfPlants
  /-- Planting stock (Art. 3(3)). -/
  | plantingStock
  deriving DecidableEq, Repr

/-- Art. 21: the form consists of seed units. -/
def Form.seedUnits : Form → Bool
  | .seedLot | .otherSeedUnits => true
  | _ => false

/-- Art. 21: seed units in sealed packages, except recalcitrant seeds. -/
def packagingOk (f : Form) (sealed recalcitrant : Bool) : Bool :=
  !f.seedUnits || sealed || recalcitrant

/-- Art. 20(1), (3): the marketing stage of the lot. -/
inductive Stage where
  /-- Art. 20(1), third subparagraph: held and offered for sale. -/
  | heldForSale
  /-- Art. 20(3): delivered to another user. -/
  | delivered
  deriving DecidableEq, Repr

/-- A marketing operation by a professional operator (Art. 3(30)). -/
structure Consignment where
  /-- The day of marketing. -/
  date : Date
  /-- Art. 2(4): the use of the material. -/
  use : Use
  /-- Art. 2(1): the taxon. -/
  taxon : Taxon
  /-- Art. 3(33): category. -/
  category : Category
  /-- Art. 3(7): type of basic material. -/
  basicType : BasicType
  /-- Arts. 4, 5(2)(a), (b): derived from approved basic material. -/
  basicApproved : Bool
  /-- Art. 5(2)(c), (d): modification status. -/
  gm : GmStatus
  /-- Arts. 5(3), 21: form. -/
  form : Form
  /-- Art. 20(1), (3): stage. -/
  stage : Stage
  /-- Art. 5(1)(a): official label, if any. -/
  label : Option LabelIssuer
  /-- Art. 20(1), third subparagraph: reference to master certificate and lot codes given. -/
  codesReferenced : Bool
  /-- Art. 5(1)(c): professional operator's document. -/
  operatorDocument : Bool
  /-- Art. 5(1)(d): free from quality pests, or presence too low to affect quality. -/
  qualityPestsOk : Bool
  /-- Art. 5(2)(e): compliance with Regulation (EU) 2016/2031. -/
  plantHealthOk : Bool
  /-- Art. 5(3): seed information, for seed lots. -/
  seedInfo : Option SeedInfo
  /-- Art. 5(3), second subparagraph: small quantity. -/
  smallQuantity : Bool
  /-- Art. 5(5): first-buyer derogation applies. -/
  firstBuyer : Bool
  /-- Art. 21: sealed package. -/
  sealed : Bool
  /-- Art. 21, second subparagraph: recalcitrant seeds. -/
  recalcitrant : Bool
  /-- Art. 10(1)(a): operator established in the Union. -/
  operatorEstablished : Bool
  /-- Art. 10(1)(b): operator registered in the Member State of activity. -/
  operatorRegistered : Bool
  /-- Art. 7(1): temporary authorisation of less stringent requirements in force. -/
  temporaryAuthorisation : Bool
  deriving DecidableEq, Repr

/-- Why marketing is refused. -/
inductive Refusal where
  /-- Art. 10(1)(a), (b): operator not established or not registered. -/
  | operatorNotRegistered
  /-- Art. 5(2)(a), (b), 5(6): category not allowed for the basic material or taxon. -/
  | categoryNotAllowed
  /-- Art. 5(2)(a), (b): basic material not approved. -/
  | basicMaterialNotApproved
  /-- Art. 5(2)(c), (d): modified material not tested or not authorised. -/
  | gmNotAllowed
  /-- Arts. 5(1)(a), 20(1): no valid official label or code reference. -/
  | noOfficialLabel
  /-- Arts. 5(1)(c), 20(3): no professional operator's document. -/
  | noOperatorDocument
  /-- Art. 5(1)(d): quality pests. -/
  | qualityPests
  /-- Art. 5(2)(e): plant health rules not met. -/
  | plantHealth
  /-- Art. 5(3): seed information missing. -/
  | seedInformation
  /-- Art. 21: seed units not sealed. -/
  | notSealed
  deriving DecidableEq, Repr

/-- The outcome of the marketing check. -/
inductive Verdict where
  /-- Art. 39: before 17 July 2031 the Regulation does not apply; Directive 1999/105/EC does. -/
  | notYetApplicable
  /-- Art. 2(4): excluded material. -/
  | excluded
  /-- Art. 2(5): species not in Annex I; national measures. -/
  | nationalMeasures
  /-- Marketing permitted. -/
  | permitted
  /-- Marketing refused for the reason given. -/
  | refused (r : Refusal)
  deriving DecidableEq, Repr

/-- Arts. 5(1)(a), 20(1): the label requirement for the stage. A lot held and offered for sale
    needs a reference to the master certificate and lot codes instead of a printed label. -/
def labelRequirementMet (x : Consignment) : Bool :=
  match x.stage with
  | .heldForSale => x.codesReferenced || (x.label.map LabelIssuer.ok).getD false
  | .delivered => (x.label.map LabelIssuer.ok).getD false

/-- Arts. 5(1)(c), 20(3): the operator's document is issued on delivery to another user. -/
def documentRequirementMet (x : Consignment) : Bool :=
  x.stage == .heldForSale || x.operatorDocument

/-- Art. 5(3): seed information for seed lots, unless relaxed by Art. 7. -/
def seedRequirementMet (x : Consignment) : Bool :=
  x.form != .seedLot || x.temporaryAuthorisation ||
    (x.seedInfo.map (seedInfoOk x.taxon.artificialHybrid x.smallQuantity x.firstBuyer)).getD false

/-- The first reason for refusal, if any, of a consignment within the Regulation. Art. 7
    relaxes only Art. 5(2)(a), (b) and 5(3). -/
def refusal (x : Consignment) : Option Refusal :=
  if !(x.operatorEstablished && x.operatorRegistered) then some .operatorNotRegistered
  else if !x.temporaryAuthorisation &&
      !(annexVITable x.basicType x.category && hybridRuleOk x.taxon x.category) then
    some .categoryNotAllowed
  else if !x.temporaryAuthorisation && !x.basicApproved then some .basicMaterialNotApproved
  else if !gmRuleOk x.category x.gm then some .gmNotAllowed
  else if !labelRequirementMet x then some .noOfficialLabel
  else if !documentRequirementMet x then some .noOperatorDocument
  else if !x.qualityPestsOk then some .qualityPests
  else if !x.plantHealthOk then some .plantHealth
  else if !seedRequirementMet x then some .seedInformation
  else if !packagingOk x.form x.sealed x.recalcitrant then some .notSealed
  else none

/-- Arts. 2, 5, 7, 10, 20, 21 and 39: the marketing verdict. -/
def verdict (x : Consignment) : Verdict :=
  if !applies x.date then .notYetApplicable
  else if x.use.excluded then .excluded
  else if !x.taxon.covered then .nationalMeasures
  else match refusal x with
    | some r => .refused r
    | none => .permitted

/-- Art. 39: no consignment is governed by the Regulation before 17 July 2031. -/
theorem before_application (x : Consignment) (h : x.date < applicationDate) :
    verdict x = .notYetApplicable := by
  have : applies x.date = false := by
    simp only [applies, decide_eq_false_iff_not]
    exact fun h2 => absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)
  simp [verdict, this]

/-- Art. 39: on 24 December 2026 every consignment is outside the Regulation. -/
theorem reference_date_not_applicable (x : Consignment) (h : x.date = referenceDate) :
    verdict x = .notYetApplicable :=
  before_application x (by rw [h]; decide)

/-- A permitted consignment has no reason for refusal. -/
theorem refusal_none_of_permitted {x : Consignment} (h : verdict x = .permitted) :
    refusal x = none := by
  unfold verdict at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h
  · rename_i hr
    exact hr

/-- Art. 5(2)(a), (b), (6): without a temporary authorisation, a consignment with no reason for
    refusal respects Annex VI and the artificial hybrid rule. -/
theorem refusal_none_category {x : Consignment} (h : refusal x = none)
    (hn : x.temporaryAuthorisation = false) :
    annexVITable x.basicType x.category = true ∧ hybridRuleOk x.taxon x.category = true := by
  unfold refusal at h
  split at h
  · cases h
  split at h
  · cases h
  · rename_i _ h2
    simpa [hn] using h2

/-- Art. 5(2)(c), (d): a consignment with no reason for refusal respects the GMO and NGT rule,
    with or without a temporary authorisation. -/
theorem refusal_none_gm {x : Consignment} (h : refusal x = none) :
    gmRuleOk x.category x.gm = true := by
  unfold refusal at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h
  · rename_i _ _ _ h4
    simpa using h4

/-- Art. 5(2)(b): permitted artificial hybrids are never source-identified. -/
theorem permitted_hybrid_not_sourceIdentified {x : Consignment}
    (hv : verdict x = .permitted) (ht : x.taxon.artificialHybrid = true)
    (hn : x.temporaryAuthorisation = false) : x.category ≠ .sourceIdentified := by
  intro hc
  have h := (refusal_none_category (refusal_none_of_permitted hv) hn).2
  simp [hybridRuleOk, ht, hc] at h

/-- Art. 5(2)(c), (d): permitted modified material is always tested, even under Art. 7. -/
theorem permitted_gm_tested {x : Consignment} (hv : verdict x = .permitted)
    (hg : x.gm ≠ .conventional) : x.category = .tested :=
  gm_only_tested (refusal_none_gm (refusal_none_of_permitted hv)) hg

/-- Art. 10(1)(b): an unregistered operator cannot market FRM. -/
theorem unregistered_refused (x : Consignment) (ha : applies x.date = true)
    (he : x.use.excluded = false) (hc : x.taxon.covered = true)
    (hr : x.operatorRegistered = false) : verdict x = .refused .operatorNotRegistered := by
  simp [verdict, ha, he, hc, refusal, hr]

/-- Art. 7(1)(a): a temporary authorisation lasts at most 12 months. -/
def art7DurationOk (start finish : Date) : Bool := decide (finish ≤ start.addMonths 12)

/-! ## Professional operators (Arts. 10 to 12, 17(7)) -/

/-- Art. 10(1): establishment, registration in each Member State of activity, contact person. -/
def operatorOk (established : Bool) (activityStates registeredStates : List Nat)
    (contact : Bool) : Bool :=
  established && activityStates.all (registeredStates.contains ·) && contact

/-- Art. 10(4): records are kept for at least 10 years from the end of the year in which the
    professional operator's document was created; the last day of the period. -/
def retentionUntil (documentCreated : Date) : Date := ⟨documentCreated.year + 10, 12, 31⟩

/-- Art. 17(7): consignment records kept for at least 10 years (assumption: from the
    consignment); day number of the last day. -/
def consignmentRecordsUntil (consignment : Date) : Nat := (Period.years 10).lastDay consignment

/-- Art. 11(1): an application for authorisation under official supervision. -/
structure Art11Application where
  /-- Point (a): knowledge of the requirements of Art. 5. -/
  knowledge : Bool
  /-- Point (b)(i) to (iii): activities asked for, as (inspections, sampling, testing). -/
  asked : Bool × Bool × Bool
  /-- Point (b)(i) to (iii): qualified for, as (inspections, sampling, testing). -/
  qualified : Bool × Bool × Bool
  /-- Point (c): critical points identified, monitored and recorded. -/
  criticalPoints : Bool
  /-- Point (d): systems for lots (Art. 19) and official labels (Art. 20). -/
  systems : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), second subparagraph: eligibility for authorisation. -/
def Art11Application.eligible (a : Art11Application) : Bool :=
  let (ai, as_, at_) := a.asked
  let (qi, qs, qt) := a.qualified
  a.knowledge && (ai || as_ || at_) && (!ai || qi) && (!as_ || qs) && (!at_ || qt) &&
    a.criticalPoints && a.systems

/-- Art. 12: status of an authorisation under Art. 11. -/
inductive AuthStatus where
  /-- The requirements are fulfilled, or corrective actions were taken in time. -/
  | maintained
  /-- Art. 12(1): corrective actions requested and the period is still running. -/
  | correctiveActionPending
  /-- Art. 12(2): withdrawn or modified for failure to take corrective actions in time. -/
  | withdrawnOrModified
  deriving DecidableEq, Repr

/-- Art. 12(1), (2): the authorisation status, given whether the requirements of Arts. 10(1)(c),
    10(5) and 11(1) are fulfilled, the day of any corrective action and the deadline set. -/
def art12Status (fulfils : Bool) (corrected : Option Date) (deadline now : Date) : AuthStatus :=
  if fulfils then .maintained
  else match corrected with
    | some c => if c ≤ deadline then .maintained
                else if now ≤ deadline then .correctiveActionPending else .withdrawnOrModified
    | none => if now ≤ deadline then .correctiveActionPending else .withdrawnOrModified

/-- Art. 12(2): without corrective action, the authorisation is withdrawn or modified once the
    period has expired. -/
theorem art12_withdrawn (deadline now : Date) (h : deadline < now) :
    art12Status false none deadline now = .withdrawnOrModified := by
  have : ¬ now ≤ deadline := Nat.not_le.mpr h
  simp [art12Status, this]

/-! ## Harvest, master certificate and lots (Arts. 17 to 19) -/

/-- Art. 17(3): the provisional label during collection and processing. -/
structure ProvisionalLabel where
  /-- Unique reference to the basic material. -/
  basicMaterialRef : Option Nat
  /-- Collection date. -/
  collectionDate : Option Date
  /-- Name of the professional operator. -/
  operatorName : String
  /-- Harvested quantity. -/
  quantity : Nat
  deriving DecidableEq, Repr

/-- Art. 17(3): the provisional label contains the four required items. -/
def ProvisionalLabel.ok (l : ProvisionalLabel) : Bool :=
  l.basicMaterialRef.isSome && l.collectionDate.isSome && l.operatorName != "" && l.quantity > 0

/-- Arts. 17, 18 and 27: events in the life of a lot relevant to the master certificate. -/
inductive CertEvent where
  /-- Art. 18(1)(a), (2): harvest from a single unit of approval. -/
  | harvest
  /-- Art. 18(1)(b), (4): subsequent vegetative propagation. -/
  | vegetativePropagation
  /-- Art. 18(1)(c), (5): mixing of lots. -/
  | mixing
  /-- Art. 18(6): subdivision into lots not processed uniformly and propagated. -/
  | subdivision
  /-- Art. 18(1)(d), 27(3)(a): import. -/
  | importation
  /-- Art. 18(7): replacement of a Directive 1999/105/EC certificate. -/
  | replaceDirectiveCertificate
  deriving DecidableEq, Repr

/-- Arts. 17(1), 18(4), (5): the operator notifies the competent authority (in advance for a
    harvest and for mixing). -/
def CertEvent.notificationRequired : CertEvent → Bool
  | .harvest | .vegetativePropagation | .mixing => true
  | _ => false

/-- Arts. 18(6), (7), 27(4): the new master certificate refers to the earlier document. -/
def CertEvent.refersToEarlier : CertEvent → Bool
  | .subdivision | .importation | .replaceDirectiveCertificate => true
  | _ => false

/-- Art. 18(7): statement on a certificate replacing one issued under Directive 1999/105/EC. -/
def directiveStatement : String :=
  "The basic material complies with the requirements of Directive 1999/105/EC."

/-- Arts. 15(3)(g), 19(1)(i): the origin statement. -/
inductive Origin where
  /-- Indigenous and autochthonous. -/
  | autochthonous
  /-- Indigenous and non-autochthonous. -/
  | indigenousNonAutochthonous
  /-- Non-indigenous. -/
  | nonIndigenous
  /-- Of unknown origin. -/
  | unknown
  deriving DecidableEq, Repr

/-- Arts. 15(3)(d), 19(1)(g), 19(3): register reference of a unit of approval, or the identity
    code of a region of provenance. -/
inductive Ref where
  /-- Register reference of a unit of approval. -/
  | unit (n : Nat)
  /-- Identity code of a region of provenance. -/
  | region (code : Nat)
  deriving DecidableEq, Repr

/-- Art. 19(3): the kind of lot being mixed. -/
inductive LotKind where
  /-- A seed lot. -/
  | seed
  /-- A parts of plants lot. -/
  | partsOfPlants
  deriving DecidableEq, Repr

/-- Art. 19(1): the identity of a lot relevant to mixing. -/
structure Lot where
  /-- Point (a): lot code. -/
  code : Nat
  /-- Point (d): species, by an identifier. -/
  species : Nat
  /-- Point (e): category. -/
  category : Category
  /-- Point (f): type of basic material. -/
  basicType : BasicType
  /-- Point (g): register reference or region code. -/
  ref : Ref
  /-- Point (h): region of provenance. -/
  region : Nat
  /-- Point (i): origin. -/
  origin : Origin
  /-- Art. 19(3): seed lot or parts of plants lot. -/
  kind : LotKind
  /-- Point (j) and Art. 19(3)(e), (f): years of ripening or collection recorded. -/
  years : List Nat
  deriving DecidableEq, Repr

/-- Art. 19(3)(d): origin of a mixture; non-indigenous with unknown gives unknown; other mixed
    origins are not determined (assumption). -/
def mixOrigin : Origin → Origin → Option Origin
  | .nonIndigenous, .unknown | .unknown, .nonIndigenous => some .unknown
  | o, p => if o = p then some o else none

/-- Art. 19(3)(c): type of basic material of a mixture; seed source with stand in the
    source-identified category gives "derived from a seed source". -/
def mixBasicType (c : Category) : BasicType → BasicType → Option BasicType
  | .seedSource, .stand | .stand, .seedSource =>
      if c == .sourceIdentified then some .seedSource else none
  | b, b' => if b = b' then some b else none

/-- Art. 19(3)(a), (b), (e), (f): two lots may be mixed only if they are of the same kind,
    species, region of provenance and category, and either come from the same unit of approval
    or are source-identified or selected seed lots. -/
def mixAllowed (a b : Lot) : Bool :=
  a.kind == b.kind && a.species == b.species && a.region == b.region &&
    a.category == b.category &&
    (a.ref == b.ref || (a.kind == .seed &&
      (a.category == .sourceIdentified || a.category == .selected)))

/-- Art. 19(3): mixing two lots, with the code of the new lot. Lots from different units of
    approval carry the region code (second subparagraph). -/
def mix (a b : Lot) (code : Nat) : Option Lot :=
  if mixAllowed a b then
    match mixOrigin a.origin b.origin, mixBasicType a.category a.basicType b.basicType with
    | some o, some t =>
        some { code, species := a.species, category := a.category, basicType := t,
               ref := if a.ref == b.ref then a.ref else .region a.region, region := a.region,
               origin := o, kind := a.kind, years := a.years ++ b.years }
    | _, _ => none
  else none

/-- Art. 19(3): a mixture exists only for allowed pairs and keeps their category and region. -/
theorem mix_spec {a b c : Lot} {n : Nat} (h : mix a b n = some c) :
    mixAllowed a b = true ∧ c.category = a.category ∧ c.region = a.region := by
  unfold mix at h
  split at h
  · rename_i ha
    split at h
    · cases h; exact ⟨ha, rfl, rfl⟩
    · cases h
  · cases h

/-- Art. 19(3)(b): a mixture keeps the category of its components. -/
theorem mix_category {a b c : Lot} {n : Nat} (h : mix a b n = some c) :
    c.category = a.category ∧ c.category = b.category := by
  have ⟨ha, hc, _⟩ := mix_spec h
  simp only [mixAllowed, Bool.and_eq_true, beq_iff_eq] at ha
  exact ⟨hc, hc.trans ha.1.2⟩

/-- Art. 19(3)(b): a mixture stays within one region of provenance. -/
theorem mix_same_region {a b c : Lot} {n : Nat} (h : mix a b n = some c) :
    a.region = b.region ∧ c.region = a.region := by
  have ⟨ha, _, hr⟩ := mix_spec h
  simp only [mixAllowed, Bool.and_eq_true, beq_iff_eq] at ha
  exact ⟨ha.1.1.2, hr⟩

/-- Art. 19(3)(a), (e): qualified lots may only be mixed within one unit of approval. -/
theorem mix_qualified_same_unit {a b c : Lot} {n : Nat} (h : mix a b n = some c)
    (hq : a.category = .qualified) : a.ref = b.ref := by
  have ⟨ha, _, _⟩ := mix_spec h
  simp only [mixAllowed, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, hq] at ha
  rcases ha.2 with h1 | h1
  · exact h1
  · simp at h1

/-- Art. 19(3)(d): non-indigenous with unknown origin gives a lot of unknown origin. -/
theorem mixOrigin_unknown : mixOrigin .nonIndigenous .unknown = some .unknown := rfl

/-- Art. 19(2): subsequent vegetative propagation keeps the category of the original FRM. -/
def propagate (l : Lot) (code : Nat) : Lot := { l with code }

/-- Art. 19(2): the category is preserved by subsequent vegetative propagation. -/
theorem propagate_category (l : Lot) (n : Nat) : (propagate l n).category = l.category := rfl

/-! ## Official label and professional operator's document (Art. 20) -/

/-- Art. 3(1)(a) to (c): purposes of use. -/
inductive Purpose where
  /-- Multifunctional forestry. -/
  | multifunctional
  /-- Production of wood, biomaterials, biomass or other forest products. -/
  | production
  /-- Conservation of forest genetic resources. -/
  | conservation
  deriving DecidableEq, Repr

/-- Art. 20(5): the official label. -/
structure OfficialLabel where
  /-- Art. 19(1)(a): lot code. -/
  lotCode : Nat
  /-- Art. 19(1)(b): purposes. -/
  purposes : List Purpose
  /-- Art. 19(1)(c): master certificate code. -/
  masterCertificate : Nat
  /-- Art. 19(1)(d): scientific name. -/
  scientificName : String
  /-- Art. 19(1)(e): category. -/
  category : Category
  /-- Art. 19(1)(g): register reference. -/
  ref : Ref
  /-- Art. 19(1)(l): GMO and NGT indications (tested category). -/
  gmIndication : Bool
  /-- Art. 20(5)(a): registration code of the supplying professional operator. -/
  operatorCode : Option Nat
  /-- Art. 20(5)(b): the words "provisionally approved". -/
  provisionallyApproved : Bool
  /-- Art. 20(4)(b): in an official language of the Union institutions. -/
  officialLanguage : Bool
  deriving DecidableEq, Repr

/-- Art. 20(4), (5): the label is complete and accurate for a lot of the given category whose
    basic material is or is not provisionally approved under Art. 23. -/
def labelOk (c : Category) (provisional : Bool) (l : OfficialLabel) : Bool :=
  l.category == c && !l.purposes.isEmpty && l.scientificName != "" && l.operatorCode.isSome &&
    l.officialLanguage && (c != .tested || l.gmIndication) &&
    (l.provisionallyApproved == (c == .tested && provisional))

/-- Art. 20(5)(b): a tested lot from provisionally approved basic material must say so. -/
theorem provisional_must_be_stated {l : OfficialLabel} (h : labelOk .tested true l = true) :
    l.provisionallyApproved = true := by
  simp only [labelOk, Bool.and_eq_true, beq_iff_eq] at h
  simpa using h.2

/-- Art. 20(7): the professional operator's document, beyond the label elements. -/
structure OperatorDocument where
  /-- Point (c): name and address. -/
  nameAndAddress : Bool
  /-- Point (d): quantity supplied. -/
  quantity : Nat
  /-- Point (g): name and address of the recipient. -/
  recipient : Bool
  /-- Point (h): date of issue. -/
  issued : Option Date
  /-- Point (i): document code. -/
  code : Option Nat
  /-- Point (j): whether vegetatively propagated is indicated. -/
  propagationIndicated : Bool
  /-- Point (k): seed information. -/
  seedInfo : Option SeedInfo
  deriving DecidableEq, Repr

/-- Art. 20(7): the document is complete; for seed lots the Art. 5(3) information is included,
    small quantities without (b) and (d) (and, under Art. 5(3), (e)). -/
def documentOk (seedLot artificialHybrid smallQuantity : Bool) (d : OperatorDocument) : Bool :=
  d.nameAndAddress && d.quantity > 0 && d.recipient && d.issued.isSome && d.code.isSome &&
    d.propagationIndicated &&
    (!seedLot || (d.seedInfo.map (seedInfoOk artificialHybrid smallQuantity false)).getD false)

/-! ## Derogations (Arts. 22 to 25) -/

/-- Art. 24(1), third subparagraph: an experiment needs at least two participating Member
    States, at their request. -/
def experimentAllowed (participatingOnRequest : Nat) : Bool := participatingOnRequest ≥ 2

/-- Art. 25(2), (3): conditions for authorising stricter or additional national requirements. -/
structure Art25Request where
  /-- Art. 25(2)(a): draft provisions. -/
  draft : Bool
  /-- Art. 25(2)(b): justification of necessity and proportionality. -/
  justification : Bool
  /-- Art. 25(3)(a)(i): improvement of FRM quality. -/
  quality : Bool
  /-- Art. 25(3)(a)(ii): protection of the environment. -/
  environment : Bool
  /-- Art. 25(3)(b): necessary and proportionate. -/
  proportionate : Bool
  /-- Art. 25(3)(c): justified by specific climatic and ecological conditions. -/
  conditions : Bool
  /-- Art. 25(1)(a): no restriction on movement of compliant FRM (for point (a) requests). -/
  noMovementRestriction : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2), (3): the authorisation may be granted only if all conditions are fulfilled. -/
def Art25Request.grantable (r : Art25Request) : Bool :=
  r.draft && r.justification && (r.quality || r.environment) && r.proportionate &&
    r.conditions && r.noMovementRestriction

/-! ## Imports (Arts. 26, 27) -/

/-- Arts. 26 and 27: an import of FRM into the Union. -/
structure ImportCase where
  /-- Art. 26(1), (2): Commission equivalence decision covering the FRM. -/
  equivalence : Bool
  /-- Art. 26(4): temporary import authorised by implementing act. -/
  temporaryDerogation : Bool
  /-- Art. 27(1): competent authority informed in advance through IMSOC. -/
  priorNotice : Bool
  /-- Art. 27(2)(a): OECD or equivalent official certificate. -/
  certificate : Bool
  /-- Art. 27(2)(b): OECD or equivalent official label. -/
  label : Bool
  /-- Art. 27(2)(c): records of the third-country professional operator. -/
  records : Bool
  deriving DecidableEq, Repr

/-- Arts. 26(1), (4) and 27(1), (2): the import is allowed. -/
def importAllowed (i : ImportCase) : Bool :=
  (i.equivalence || i.temporaryDerogation) && i.priorNotice && i.certificate && i.label &&
    i.records

/-- Art. 26(4): conditions for the Commission to allow a temporary import, at the request of at
    least one Member State: a shortage not addressable within the Union or from equivalent third
    countries, and evidence of it. -/
def art26TemporaryPossible (requesting : Nat) (shortageUnaddressed evidence : Bool) : Bool :=
  requesting ≥ 1 && shortageUnaddressed && evidence

/-- Art. 26(1): without equivalence or temporary derogation, no import. -/
theorem no_basis_no_import (i : ImportCase) (he : i.equivalence = false)
    (ht : i.temporaryDerogation = false) : importAllowed i = false := by
  simp [importAllowed, he, ht]

/-! ## Penalties (Art. 34(2)) and transitional rules (Art. 38) -/

/-- Art. 34(2): a financial penalty for fraudulent or deceptive practices reflects at least the
    economic advantage, or where appropriate a percentage of turnover (in cents). -/
def art34FloorMet (penalty advantage : Nat) (turnoverBased : Bool) : Bool :=
  penalty ≥ advantage || turnoverBased

/-- Art. 38(1): the legal basis on which old stock was produced. -/
inductive OldBasis where
  /-- Directive 1999/105/EC. -/
  | directive
  /-- National rules. -/
  | national
  deriving DecidableEq, Repr

/-- Art. 38(2): the statement on the label of old stock. -/
def oldStockStatement : String :=
  "FRM not approved under Regulation (EU) 2026/1392 on the production and marketing of " ++
    "forest reproductive material"

/-- Art. 38(1), (2): FRM produced before 17 July 2031 under the Directive or national rules may
    be marketed until stocks are exhausted, with the Art. 38(2) label. -/
def oldStockMarketable (produced : Date) (labelText : String) : Bool :=
  decide (produced < applicationDate) && labelText == oldStockStatement

/-- Art. 38(3): a Directive master certificate suffices for FRM produced under the Directive
    before 17 July 2031. -/
def directiveCertificateUsable (produced : Date) (b : OldBasis) : Bool :=
  decide (produced < applicationDate) && b == .directive

/-- Art. 38(3): FRM produced under national rules cannot rely on a Directive certificate. -/
theorem national_no_directive_certificate (d : Date) :
    directiveCertificateUsable d .national = false := by
  simp [directiveCertificateUsable]

/-- Art. 38(1): no end date applies to old stock; FRM produced on 16 July 2031 stays
    marketable, FRM produced on 17 July 2031 does not fall under Art. 38. -/
theorem oldStock_cutoff :
    oldStockMarketable ⟨2031, 7, 16⟩ oldStockStatement = true ∧
      oldStockMarketable ⟨2031, 7, 17⟩ oldStockStatement = false := by decide

end EuLaw.Agriculture.ForestReproductiveMaterial
