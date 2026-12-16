import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.OfficialJournal

/-!
# Plants obtained by certain new genomic techniques, Regulation (EU) 2026/1388

Regulation (EU) 2026/1388 of the European Parliament and of the Council of 17 June 2026 on plants
obtained by certain new genomic techniques and their products, and amending Regulation (EU)
2017/625, OJ L, 2026/1388, 26.6.2026, ELI <http://data.europa.eu/eli/reg/2026/1388/oj>.

Version used: the original unamended OJ text (CELEX 32026R1388). CELLAR records no amending act
and no consolidated version. Pending proposals were not checked against their text; none is
modelled.

## Provisions modelled

* Art. 1: subject matter and objectives (high level of protection of human and animal health and
  of the environment in accordance with the precautionary principle, effective functioning of
  the internal market, innovation, sustainability and competitiveness) and the two regulatory
  routes (deliberate release for purposes other than placing on the market; placing on the
  market of food, feed and other products).
* Art. 2: scope, four classes (NGT plants; food containing, consisting of or produced from NGT
  plants; feed; other products containing or consisting of NGT plants).
* Art. 3: definitions, in particular organism, GMO, deliberate release, placing on the market,
  food, feed, plant, plant reproductive material, NGT plant, targeted mutagenesis, cisgenesis,
  gene pool for conventional breeding purposes, category 1 and category 2 NGT plants, NGT plant
  for food or feed use, produced from NGT plants, NGT product, category 1 and category 2 NGT
  products, SME and chimeric protein; Annex I equivalence criteria (20-nucleotide substitution
  or insertion limit, unlimited deletions, three modifications per protein-coding sequence with
  introns and regulatory sequences excluded from that limit, cisgenesis types and conditions,
  and a ceiling of 20 modifications per monoploid genome); Annex II traits excluding category 1
  status (herbicide tolerance, production of a known insecticidal substance).
* Art. 4: conditions for deliberate release of category 1 and category 2 NGT plants and for
  placing category 1 and category 2 NGT products on the market.
* Art. 5: status of category 1 NGT plants and products (GMO rules not applicable), organic
  production rules and the adventitious or technically unavoidable presence exception,
  delegated acts amending Annex I with report, literature review and EFSA opinions.
* Art. 6: verification of category 1 status before deliberate release, request contents,
  declaration on Annex II traits, patent information and licence declarations (declaratory
  only), inadmissibility in 30 working days, verification report in 30 working days, reasoned
  objections in 20 days, national decision in 10 working days and Commission implementing
  decision in 45 working days, publication and Official Journal summary.
* Art. 7: verification of category 1 status before placing on the market, request to the
  Authority, request contents, declaration, patent information and licence declarations,
  publication of the request and statement, inadmissibility in 30 working days, Authority
  statement in 30 working days, Commission implementing decision in 30 working days and
  Official Journal summary.
* Art. 8: electronic system for verification requests, patent information, licence
  declarations and exchange of information.
* Art. 9: public database of category 1 decisions, its nine items of information and the duty
  to update on changes to patent information or licence declarations.
* Art. 10: labelling of category 1 plant reproductive material with "NGT-1" and identification
  numbers, variety catalogues, national lists for forest reproductive material and databases or
  marketing documentation.
* Art. 11: confidentiality, the three admissible categories of information, verifiable
  justification and significant harm, assessment procedure and respect for confidentiality
  after withdrawal of a request.
* Art. 12: status of category 2 NGT plants and products: GMO rules apply unless derogated by
  this Regulation.
* Art. 13: notification for deliberate release of a category 2 NGT plant, including the
  technical dossier and the environmental risk assessment.
* Art. 14: notification for placing category 2 NGT products on the market for uses other than
  food or feed, its sixteen items, the maximum proposed consent period of 10 years, the
  monitoring plan and its justified omission, adapted analytical methods, prior release data
  and examination by the competent authority.
* Art. 15: monitoring clause in the written consent, or statement that monitoring is not
  required, and disapplication of Directive 2001/18/EC Art. 17(2)(b) in that case.
* Art. 16: expert assistance from national reference laboratories for adapted analytical
  method arrangements.
* Art. 17: labelling in accordance with Art. 24 specified in the written consent in addition
  to the labelling under Directive 2001/18/EC Art. 19(3)(e).
* Art. 18: duration of a Part C consent upon first renewal: unlimited unless a limited period
  is justified; second sentences of Directive 2001/18/EC Art. 17(6) and (8) disapplied.
* Art. 19: scope of Section 3 for category 2 NGT plants for food or feed use, category 2 NGT
  food and category 2 NGT feed.
* Art. 20: application for authorisation under Regulation (EC) No 1829/2003 Arts. 5 and 17:
  studies and NGT information, safety assessment under Annex III Parts 1 and 3, analytical
  methods and adapted arrangements, environmental risk assessment under Parts 1 and 2,
  monitoring plan or justified omission, and labelling proposal.
* Art. 21: Authority opinion in six months from a valid application, extension of at most six
  months unless justified, verification of conformity with Art. 20, forwarding to the EURL,
  EURL testing and public unfeasibility assessment, opinion content and labelling proposal.
* Art. 22: duration of an authorisation upon first renewal: unlimited unless the Commission
  decides on justified grounds to renew for a limited period.
* Art. 23: incentives for category 2 NGT plants with Annex IV Part 1 traits and no Part 2
  trait: four-month Authority opinion unless complexity requires six months, SME exemption
  from EURL and ENGL contributions, pre-submission advice, verification by the Authority and
  delegated acts amending Annex IV subject to monitoring and literature review.
* Art. 24: labelling of authorised category 2 NGT products: optional mention of traits, but if
  used all conveyed traits must be mentioned, in addition to the baseline labelling rules.
* Art. 25: delegated acts on information requirements and on the preparation and presentation
  of verification requests, patent information, licence declarations, verification reports
  and decisions.
* Art. 26: exercise of the delegation, five years from 16 July 2026, report nine months
  before the end, tacit extension, opposition three months before the end, revocation the day
  after publication or a later date, consultation of experts, notification and the two-month
  objection period extendable by two months.
* Art. 27: implementing acts on the environmental and safety assessment methodology,
  application of Arts. 14 and 20, and adapted analytical method arrangements, by the
  examination procedure, after consulting the Authority for the first two.
* Art. 28: committee procedure: the committee set up by Regulation (EC) No 178/2002 Art. 58,
  advisory procedure of Regulation (EU) No 182/2011 Art. 4 for Art. 28(2), and examination
  procedure of that Regulation Art. 5 for Art. 28(3).
* Art. 29: guidance by 17 July 2028 from the Authority, the EURL with the ENGL, the Commission
  on intellectual property for operators and the Commission on funding opportunities.
* Art. 30: code of conduct on patents on plant biological material, commitments of patent
  owners and licensing platforms, annual reporting, monitoring, report by 17 July 2033 and
  every five years, and the code ready by 17 January 2028.
* Art. 31: NGT plant patent expert group, composition limits (two experts per Member State,
  one each for the EPO and the CPVO), assessment topics, first assessment one year after NGT
  products become available on the Union market, publication and the four-to-six-year repeat
  window, with legislative proposals where significant barriers are found.
* Art. 32: monitoring, reporting and evaluation: implementation report no sooner than three
  and no later than seven years after the first decision and every five years, monitoring
  programme by 17 July 2028, evaluation two to three years after the first report, and the
  four addressees.
* Art. 33: monitoring of sustainability impacts, the two considerations on traits and on the
  category 1 exclusion of Annex II traits, indicators and feeding into the reports and
  evaluation.
* Art. 34: Member State inspections and controls, the measures for non-compliance (terminate,
  remediate, inform the public, the Commission and other Member States), and Regulation (EU)
  2017/625 official controls.
* Art. 35: references to Directive 2001/18/EC Annexes II and III in other Union legislation
  read, for category 2 NGT plants, as Parts 1 and 2 of Annex III to this Regulation.
* Art. 36: administrative review by the Commission of Authority decisions or failures:
  request within two months of awareness and Commission decision within two months of the
  request.
* Art. 37: amendment of Regulation (EU) 2017/625 Art. 23(2)(a)(ii) and Art. 23(3)(b), adding
  the monitoring plans of this Regulation Art. 14(1)(h) and Art. 20(3)(b).
* Art. 38: entry into force on 16 July 2026, the twentieth day after publication on 26 June
  2026; application from 17 July 2028, with Art. 29, Art. 30 and Art. 31 applying from
  16 July 2026; binding in its entirety and directly applicable in all Member States.

## Assumptions

* Qualitative assessments (equivalence, safety, harm, justification, complexity, barriers,
  compliance) are Boolean inputs.
* Working-day periods use `EuLaw.Time.Reg1182_71.workingDaysPeriodEnd`, with the list of public
  holidays supplied by the caller and the day of the event excluded (Regulation (EEC, Euratom)
  No 1182/71 Art. 3(1) and (3)); calendar-day periods use `periodEndDate` with Art. 3(4) and
  (5); periods in months use calendar months (Art. 3(2)(c)).
* Art. 14(2) and Art. 20 data duties are modelled as Boolean completeness conditions.
* The 10-year cap of Art. 14(1)(g) is read as a maximum proposed consent period in whole years.
* Art. 18 and Art. 22: a first renewal is unlimited unless the competent decision states a
  limited period on justified grounds; the length of a limited period is an input.
* Art. 21(1): the six-month extension limit is read as six additional months from the date of
  the additional-information request; a longer extension is allowed only with the justification
  stated in that provision.
* Art. 24: "mention all the traits" is read as requiring every conveyed trait to appear in the
  label when the optional trait mention is used; additional wording is not prohibited.
* Art. 31(5), 31(11), 32(1) and 32(3) windows are computed from the stated trigger dates in
  calendar months; the first decision of Art. 32(1) is an input date.
-/

namespace EuLaw.Agriculture.NGTPlants

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal

/-! ## Dates and application (Arts. 29 to 32, 36, 38) -/

/-- Adoption of Regulation (EU) 2026/1388. -/
def adopted : Date := ⟨2026, 6, 17⟩

/-- Publication in OJ L, 2026/1388, 26.6.2026. -/
def publication : Date := ⟨2026, 6, 26⟩

/-- Art. 38, first paragraph: the twentieth day following publication, computed with the
    Official Journal entry-into-force rule (Regulation (EU) No 216/2013 model). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 38, second paragraph: general application date, 17 July 2028. -/
def applicationDate : Date := ⟨2028, 7, 17⟩

/-- Art. 38, second paragraph, second sentence: early application date of Art. 29, Art. 30 and
    Art. 31, 16 July 2026. -/
def earlyApplicationDate : Date := ⟨2026, 7, 16⟩

/-- Art. 29: guidance deadline, 17 July 2028. -/
def guidanceDeadline : Date := ⟨2028, 7, 17⟩

/-- Art. 32(2): monitoring programme deadline, 17 July 2028. -/
def monitoringProgrammeDeadline : Date := ⟨2028, 7, 17⟩

/-- Art. 30(8): code of conduct ready by 17 January 2028. -/
def codeOfConductReady : Date := ⟨2028, 1, 17⟩

/-- Art. 30(7): first evaluation report on the code of conduct, 17 July 2033. -/
def codeOfConductFirstReport : Date := ⟨2033, 7, 17⟩

/-- Art. 38: entry into force is 16 July 2026, twenty days after publication. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 7, 16⟩ := by decide

/-- Art. 38: the twentieth day is counted from the day following publication. -/
theorem entryIntoForce_twentyDays :
    entryIntoForce.toDays = publication.toDays + 20 := by decide

/-- Art. 38: the early application date equals the entry into force date. -/
theorem earlyApplication_eq_entryIntoForce : earlyApplicationDate = entryIntoForce := by decide

/-- Art. 38: publication precedes entry into force, which precedes general application. -/
theorem publication_lt_entryIntoForce : publication < entryIntoForce := by decide

/-- Art. 38: general application is after entry into force. -/
theorem entryIntoForce_lt_application : entryIntoForce < applicationDate := by decide

/-- Art. 38: early application is before general application. -/
theorem earlyApplication_lt_application : earlyApplicationDate < applicationDate := by decide

/-- Art. 29: the guidance deadline is the general application date. -/
theorem guidanceDeadline_eq_application : guidanceDeadline = applicationDate := rfl

/-- Art. 32(2): the monitoring programme deadline is the general application date. -/
theorem monitoringProgrammeDeadline_eq_application :
    monitoringProgrammeDeadline = applicationDate := rfl

/-- Art. 30(8): the code of conduct is ready before the general application date. -/
theorem codeOfConductReady_lt_application : codeOfConductReady < applicationDate := by decide

/-- Art. 30(7): the first code of conduct report is after general application. -/
theorem application_lt_codeOfConductFirstReport :
    applicationDate < codeOfConductFirstReport := by decide

/-- Art. 38: the three articles with early application. -/
def isEarlyArticle (art : Nat) : Bool := art == 29 || art == 30 || art == 31

/-- Art. 38: date from which each article applies. -/
def appliesFrom (art : Nat) : Date :=
  if isEarlyArticle art then earlyApplicationDate else applicationDate

/-- Art. 38: Art. 29 applies from 16 July 2026. -/
theorem appliesFrom_29 : appliesFrom 29 = ⟨2026, 7, 16⟩ := by decide

/-- Art. 38: Art. 30 applies from 16 July 2026. -/
theorem appliesFrom_30 : appliesFrom 30 = ⟨2026, 7, 16⟩ := by decide

/-- Art. 38: Art. 31 applies from 16 July 2026. -/
theorem appliesFrom_31 : appliesFrom 31 = ⟨2026, 7, 16⟩ := by decide

/-- Art. 38: other articles apply from 17 July 2028. -/
theorem appliesFrom_other {art : Nat} (h : isEarlyArticle art = false) :
    appliesFrom art = ⟨2028, 7, 17⟩ := by simp [appliesFrom, h, applicationDate]

/-- Art. 38: every article applies on or after entry into force. -/
theorem appliesFrom_ge_entryIntoForce (art : Nat) : entryIntoForce ≤ appliesFrom art := by
  unfold appliesFrom
  split <;> decide

/-! ## Committee procedure (Art. 28) -/

/-- The two procedures of Regulation (EU) No 182/2011 referred to in Art. 28. -/
inductive CommitteeProcedure where
  /-- Art. 28(2), referring to Regulation (EU) No 182/2011 Art. 4. -/
  | advisory
  /-- Art. 28(3), referring to Regulation (EU) No 182/2011 Art. 5. -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 28(1): the committee is the one set up by Regulation (EC) No 178/2002 Art. 58. -/
def art28CommitteeEstablishingArticle : Nat := 58

/-- Art. 28(2) and (3): procedure referred to by paragraph number. -/
def art28Procedure (para : Nat) : Option CommitteeProcedure :=
  if para = 2 then some .advisory else if para = 3 then some .examination else none

/-- Art. 28(2): the advisory procedure applies. -/
theorem art28_para2_advisory : art28Procedure 2 = some .advisory := by decide

/-- Art. 28(3): the examination procedure applies. -/
theorem art28_para3_examination : art28Procedure 3 = some .examination := by decide

/-- Art. 28: the two procedures are distinct. -/
theorem art28_advisory_ne_examination :
    CommitteeProcedure.advisory ≠ CommitteeProcedure.examination := by decide

/-! ## Objectives and scope (Arts. 1 and 2) -/

/-- Art. 1: the protection, internal market and innovation objectives. -/
inductive Art1Objective where
  | highLevelProtectionPrecautionary
  | internalMarket
  | innovationSustainabilityCompetitiveness
  deriving DecidableEq, Repr

/-- Art. 1: the three objectives. -/
def art1Objectives : List Art1Objective :=
  [.highLevelProtectionPrecautionary, .internalMarket, .innovationSustainabilityCompetitiveness]

theorem art1Objectives_length : art1Objectives.length = 3 := rfl

theorem art1Objectives_complete (o : Art1Objective) : o ∈ art1Objectives := by
  cases o <;> decide

/-- Art. 2: the four classes of products within scope. -/
inductive Art2Scope where
  | ngtPlants
  | foodContainingOrProducedFrom
  | feedContainingOrProducedFrom
  | otherProductsContainingOrConsisting
  deriving DecidableEq, Repr

/-- Art. 2: the four scope classes of points (a) to (d). -/
def art2Scopes : List Art2Scope :=
  [.ngtPlants, .foodContainingOrProducedFrom, .feedContainingOrProducedFrom,
    .otherProductsContainingOrConsisting]

theorem art2Scopes_length : art2Scopes.length = 4 := rfl

theorem art2Scopes_complete (s : Art2Scope) : s ∈ art2Scopes := by cases s <;> decide

/-! ## Definitions and equivalence criteria (Art. 3 and Annexes I and II) -/

/-- Art. 3(9) and (10): targeted mutagenesis and cisgenesis; the plant is an NGT plant only if
    it contains no genetic material from outside the gene pool for conventional breeding. -/
structure NGTCriteria where
  obtainedByTargetedMutagenesisOrCisgenesis : Bool
  noForeignGeneticMaterial : Bool
  deriving DecidableEq, Repr

/-- Art. 3(9): status as an NGT plant. -/
def NGTCriteria.isNGTPlant (c : NGTCriteria) : Bool :=
  c.obtainedByTargetedMutagenesisOrCisgenesis && c.noForeignGeneticMaterial

theorem ngtPlant_requires_no_foreign_material (c : NGTCriteria)
    (h : c.noForeignGeneticMaterial = false) : c.isNGTPlant = false := by
  simp [NGTCriteria.isNGTPlant, h]

theorem ngtPlant_requires_technique (c : NGTCriteria)
    (h : c.obtainedByTargetedMutagenesisOrCisgenesis = false) : c.isNGTPlant = false := by
  simp [NGTCriteria.isNGTPlant, h]

/-- Annex I point 1: targeted mutagenesis equivalence. -/
def substitutionInsertionEquivalent (nucleotides : Nat) : Bool := nucleotides ≤ 20

/-- Annex I point 1(b): deletion of any number of nucleotides. -/
def deletionEquivalent (_nucleotides : Nat) : Bool := true

/-- Annex I point 1: at most three modifications per protein-coding sequence, with introns and
    regulatory sequences outside that limit. -/
def perCodingSequenceEquivalent (modifications : Nat) (intronOrRegulatory : Bool) : Bool :=
  intronOrRegulatory || modifications ≤ 3

/-- Annex I point 3: at most 20 modifications per monoploid genome. -/
def perGenomeEquivalent (modifications : Nat) : Bool := modifications ≤ 20

theorem substitutionInsertion_limit :
    substitutionInsertionEquivalent 20 = true ∧ substitutionInsertionEquivalent 21 = false := by
  decide

theorem deletion_unlimited (n : Nat) : deletionEquivalent n = true := rfl

theorem perCodingSequence_bound :
    perCodingSequenceEquivalent 3 false = true ∧
      perCodingSequenceEquivalent 4 false = false := by decide

theorem intron_regulatory_exempt (n : Nat) :
    perCodingSequenceEquivalent n true = true := by simp [perCodingSequenceEquivalent]

theorem perGenome_bound :
    perGenomeEquivalent 20 = true ∧ perGenomeEquivalent 21 = false := by decide

/-- Annex I point 2: cisgenesis types and the alternative conditions (b)(i) and (b)(ii). -/
structure CisgenesisAssessment where
  typesValid : Bool
  combinationOccursInGenePool : Bool
  noEndogenousGeneInterruption : Bool
  deriving DecidableEq, Repr

/-- Annex I point 2: cisgenesis is equivalent when the types are valid and at least one of the
    two conditions of point (b) is met. -/
def cisgenesisEquivalent (c : CisgenesisAssessment) : Bool :=
  c.typesValid && (c.combinationOccursInGenePool || c.noEndogenousGeneInterruption)

theorem cisgenesis_combination_suffices (c : CisgenesisAssessment)
    (ht : c.typesValid = true) (hc : c.combinationOccursInGenePool = true) :
    cisgenesisEquivalent c = true := by simp [cisgenesisEquivalent, ht, hc]

theorem cisgenesis_no_interruption_suffices (c : CisgenesisAssessment)
    (ht : c.typesValid = true) (hn : c.noEndogenousGeneInterruption = true) :
    cisgenesisEquivalent c = true := by simp [cisgenesisEquivalent, ht, hn]

theorem cisgenesis_neither_condition_fails (c : CisgenesisAssessment)
    (hc : c.combinationOccursInGenePool = false)
    (hn : c.noEndogenousGeneInterruption = false) :
    cisgenesisEquivalent c = false := by simp [cisgenesisEquivalent, hc, hn]

/-- Annex II: the two traits that exclude category 1 status. -/
inductive AnnexIITrait where
  | herbicideTolerance
  | knownInsecticidalSubstance
  deriving DecidableEq, Repr

/-- Annex II: the two listed traits. -/
def annexIIList : List AnnexIITrait := [.herbicideTolerance, .knownInsecticidalSubstance]

theorem annexIIList_length : annexIIList.length = 2 := rfl

theorem annexIIList_complete (t : AnnexIITrait) : t ∈ annexIIList := by cases t <;> decide

/-- Art. 3(13)(a): exclusion where any intended trait is listed in Annex II. -/
def annexIIExcludes (traits : List AnnexIITrait) : Bool := !traits.isEmpty

theorem annexII_excludes_herbicide :
    annexIIExcludes [.herbicideTolerance] = true := by decide

theorem annexII_excludes_insecticidal :
    annexIIExcludes [.knownInsecticidalSubstance] = true := by decide

/-- Art. 3(13) and (14): facts relevant to category 1 status. -/
structure NGTPlantFacts where
  annexIEquivalent : Bool
  annexIITrait : Bool
  progenyOfCategory1 : Bool
  furtherModification : Bool
  deriving DecidableEq, Repr

/-- Art. 3(13)(a) and (b): category 1 status. -/
def NGTPlantFacts.isCategory1 (f : NGTPlantFacts) : Bool :=
  (f.annexIEquivalent && !f.annexIITrait) ||
    (f.progenyOfCategory1 && !f.furtherModification)

/-- Art. 3(14): category 2 status is any NGT plant other than a category 1 NGT plant. -/
def NGTPlantFacts.isCategory2 (f : NGTPlantFacts) : Bool := !f.isCategory1

/-- The two mutually exclusive categories. -/
inductive NGTClass where
  | category1
  | category2
  deriving DecidableEq, Repr

/-- Classification of an NGT plant under Art. 3(13) and (14). -/
def NGTPlantFacts.classify (f : NGTPlantFacts) : NGTClass :=
  if f.isCategory1 then .category1 else .category2

theorem classify_category1_iff (f : NGTPlantFacts) :
    f.classify = .category1 ↔ f.isCategory1 = true := by
  cases h : f.isCategory1 <;> simp [NGTPlantFacts.classify, h]

theorem classify_category2_iff (f : NGTPlantFacts) :
    f.classify = .category2 ↔ f.isCategory1 = false := by
  cases h : f.isCategory1 <;> simp [NGTPlantFacts.classify, h]

theorem classify_exclusive (f : NGTPlantFacts) :
    ¬ (f.classify = .category1 ∧ f.classify = .category2) := by
  cases f.classify <;> simp

theorem classify_exhaustive (f : NGTPlantFacts) :
    f.classify = .category1 ∨ f.classify = .category2 := by
  cases f.classify <;> simp

theorem category2_iff_not_category1 (f : NGTPlantFacts) :
    f.classify = .category2 ↔ f.classify ≠ .category1 := by
  cases h : f.classify <;> simp_all

theorem annexII_excludes_route_a (f : NGTPlantFacts) (h : f.annexIITrait = true) :
    (f.annexIEquivalent && !f.annexIITrait) = false := by simp [h]

theorem progeny_route_needs_no_further_modification (f : NGTPlantFacts)
    (h : f.furtherModification = true) :
    (f.progenyOfCategory1 && !f.furtherModification) = false := by simp [h]

theorem annexII_and_not_progeny_is_category2 (f : NGTPlantFacts)
    (h1 : f.annexIITrait = true) (h2 : f.progenyOfCategory1 = false) :
    f.classify = .category2 := by
  simp [NGTPlantFacts.classify, NGTPlantFacts.isCategory1, h1, h2]

/-- Art. 3(18) to (20): a product takes the category of the NGT plant it contains or derives
    from. -/
structure NGTProductFacts where
  plantIsCategory1 : Bool
  deriving DecidableEq, Repr

/-- Art. 3(19) and (20): category of an NGT product. -/
def NGTProductFacts.classify (p : NGTProductFacts) : NGTClass :=
  if p.plantIsCategory1 then .category1 else .category2

theorem product_classify_exhaustive (p : NGTProductFacts) :
    p.classify = .category1 ∨ p.classify = .category2 := by
  cases p.plantIsCategory1 <;> simp [NGTProductFacts.classify]

/-! ## Deliberate release and placing on the market (Art. 4) -/

/-- Art. 4: facts determining the conditions applicable to a category 1 plant or product. -/
structure Art4Facts where
  isPoint13a : Bool
  isPoint13b : Bool
  hasDecisionArt6Or7 : Bool
  ancestorHasDecision : Bool
  deriving DecidableEq, Repr

/-- Art. 4(a): a category 1 plant may be released other than for placing on the market only if
    it is an Art. 3(13)(a) plant with an Art. 6 or 7 decision, or an Art. 3(13)(b) progeny of
    such a decided plant. -/
def category1MeetsArt4a (f : Art4Facts) : Bool :=
  (f.isPoint13a && f.hasDecisionArt6Or7) ||
    (f.isPoint13b && f.ancestorHasDecision)

/-- Art. 4(b): placing a category 1 product on the market needs at least one of the Art. 4(a)
    conditions to be fulfilled. -/
def category1ProductMayBePlaced (f : Art4Facts) : Bool := category1MeetsArt4a f

/-- Art. 4(c): release of a category 2 NGT plant for purposes other than placing on the market
    needs a consent under Chapter III, Section 1. -/
def category2ReleaseAllowed (consentSection1 : Bool) : Bool := consentSection1

/-- Art. 4(d): placing a category 2 product on the market needs a consent under Section 2 or an
    authorisation under Section 3. -/
def category2ProductAllowed (consentSection2 authorisationSection3 : Bool) : Bool :=
  consentSection2 || authorisationSection3

theorem category1_product_same_conditions_as_release (f : Art4Facts) :
    category1ProductMayBePlaced f = category1MeetsArt4a f := rfl

theorem category1_release_needs_decision_or_decided_ancestor (f : Art4Facts)
    (h1 : f.hasDecisionArt6Or7 = false) (h2 : f.ancestorHasDecision = false) :
    category1MeetsArt4a f = false := by
  simp [category1MeetsArt4a, h1, h2]

theorem category2_release_requires_section1_consent (c : Bool) :
    category2ReleaseAllowed c = c := rfl

theorem category2_product_requires_one_route (a b : Bool) :
    category2ProductAllowed a b = (a || b) := rfl

theorem category2_product_refused_without_either_route (a b : Bool)
    (ha : a = false) (hb : b = false) : category2ProductAllowed a b = false := by
  simp [category2ProductAllowed, ha, hb]

/-! ## Status, organic production and Annex I amendment (Art. 5) -/

/-- Art. 5(1): GMO rules do not apply to a category 1 plant or product that fulfils the
    conditions of Art. 4; they continue to apply to category 2. -/
def gmoRulesApply (cls : NGTClass) (fulfilsArt4 : Bool) : Bool :=
  match cls with
  | .category1 => !fulfilsArt4
  | .category2 => true

theorem gmoRules_not_applicable_category1 (h : fulfilsArt4 = true) :
    gmoRulesApply .category1 fulfilsArt4 = false := by simp [gmoRulesApply, h]

theorem gmoRules_applicable_category2 (fulfilsArt4 : Bool) :
    gmoRulesApply .category2 fulfilsArt4 = true := rfl

/-- Art. 5(2): non-compliance of organic production with a category 1 NGT plant present,
    subject to the exception for adventitious or technically unavoidable presence. -/
def organicNonCompliance (isCategory1 presence adventitious technicallyUnavoidable : Bool) : Bool :=
  isCategory1 && presence && !(adventitious || technicallyUnavoidable)

theorem adventitious_presence_not_nonCompliance (cat1 presence tech : Bool) :
    organicNonCompliance cat1 presence true tech = false := by
  simp [organicNonCompliance]

theorem technically_unavoidable_presence_not_nonCompliance (cat1 presence advent : Bool) :
    organicNonCompliance cat1 presence advent true = false := by
  simp [organicNonCompliance]

theorem deliberate_category1_presence_nonCompliance (presence : Bool) (hp : presence = true) :
    organicNonCompliance true presence false false = true := by
  simp [organicNonCompliance, hp]

theorem no_presence_no_nonCompliance (cat1 advent tech : Bool) :
    organicNonCompliance cat1 false advent tech = false := by
  simp [organicNonCompliance]

/-- Art. 5(2): the relevant organic production rules, including Art. 10(1) labelling, apply to
    category 1 NGT plants and products produced from or by them. -/
def organicRulesApplyToCategory1 (isCategory1 : Bool) : Bool := isCategory1

theorem organicRules_apply_category1 : organicRulesApplyToCategory1 true = true := rfl

/-- Art. 5(3): conditions for a delegated act amending Annex I. -/
structure AnnexIAmendment where
  equivalencePreserved : Bool
  reportPublished : Bool
  literatureReview : Bool
  efsaOpinionsConsidered : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): a valid Annex I amendment preserves equivalence and is supported by the
    published report, an up-to-date scientific literature review and relevant EFSA opinions. -/
def annexIAmendmentValid (a : AnnexIAmendment) : Bool :=
  a.equivalencePreserved && a.reportPublished && a.literatureReview && a.efsaOpinionsConsidered

theorem annexI_amendment_needs_report (a : AnnexIAmendment)
    (h : a.reportPublished = false) : annexIAmendmentValid a = false := by
  simp [annexIAmendmentValid, h]

theorem annexI_amendment_needs_literature_review (a : AnnexIAmendment)
    (h : a.literatureReview = false) : annexIAmendmentValid a = false := by
  simp [annexIAmendmentValid, h]

theorem annexI_amendment_preserves_equivalence (a : AnnexIAmendment)
    (h : a.equivalencePreserved = false) : annexIAmendmentValid a = false := by
  simp [annexIAmendmentValid, h]

/-! ## Working-day deadlines (Arts. 6 and 7) -/

/-- A working-day deadline under Regulation 1182/71 Art. 3(3). -/
def workingDaysDeadline (hol : List Date) (event : Date) (n : Nat) : Date :=
  Date.ofDays (workingDaysPeriodEnd hol event n)

/-- A deadline of `n` working days is at least `n` calendar days after the event. -/
theorem workingDaysDeadline_bound (hol : List Date) (event : Date) (n : Nat) :
    event.toDays + n ≤ (workingDaysDeadline hol event n).toDays := by
  unfold workingDaysDeadline workingDaysPeriodEnd
  rw [Date.toDays_ofDays]
  exact le_nthWorkingDayAfter hol n event.toDays

/-- A positive working-day deadline falls on a working day. -/
theorem workingDaysDeadline_isWorking (hol : List Date) (event : Date) (n : Nat) (hn : 0 < n) :
    isWorkingDay hol (workingDaysDeadline hol event n).toDays = true := by
  unfold workingDaysDeadline
  rw [Date.toDays_ofDays]
  exact workingDaysPeriodEnd_isWorking hol event n hn

/-- Every working-day deadline is a valid calendar date. -/
theorem workingDaysDeadline_valid (hol : List Date) (event : Date) (n : Nat) :
    (workingDaysDeadline hol event n).Valid := Date.ofDays_valid _

/-- Adding working days is monotone in the starting day. -/
theorem nthWorkingDayAfter_mono_start (hol : List Date) (n d e : Nat) (h : d ≤ e) :
    nthWorkingDayAfter hol n d ≤ nthWorkingDayAfter hol n e := by
  induction n generalizing d e with
  | zero => exact h
  | succ n ih =>
    show nthWorkingDayAfter hol n (nextWorkingDay hol (d + 1)) ≤
      nthWorkingDayAfter hol n (nextWorkingDay hol (e + 1))
    exact ih _ _ (nextWorkingDay_mono hol (by omega))

/-- More working days never gives an earlier deadline. -/
theorem nthWorkingDayAfter_mono_n (hol : List Date) {m n d : Nat} (h : m ≤ n) :
    nthWorkingDayAfter hol m d ≤ nthWorkingDayAfter hol n d := by
  induction n generalizing m with
  | zero =>
    have hm : m = 0 := by omega
    subst hm
    exact Nat.le_refl _
  | succ k ih =>
    rcases Nat.lt_or_eq_of_le h with hlt | heq
    · have hmk : m ≤ k := by omega
      have h1 : nthWorkingDayAfter hol m d ≤ nthWorkingDayAfter hol k d := ih hmk
      have h2 : nthWorkingDayAfter hol k d ≤
          nthWorkingDayAfter hol k (nextWorkingDay hol (d + 1)) :=
        nthWorkingDayAfter_mono_start hol k d (nextWorkingDay hol (d + 1))
          (Nat.le_trans (Nat.le_succ d) (le_nextWorkingDay hol (d + 1)))
      have h3 : nthWorkingDayAfter hol (k + 1) d =
          nthWorkingDayAfter hol k (nextWorkingDay hol (d + 1)) := by
        simp [nthWorkingDayAfter]
      omega
    · subst heq
      exact Nat.le_refl _

/-! ## Verification before deliberate release (Art. 6) -/

/-- Art. 6(2): when release is planned in several Member States, one authority is chosen. -/
def singleSubmissionForMultipleMemberStates (memberStates : List Nat) : Bool :=
  !memberStates.isEmpty

/-- Art. 6(5) and (6), Art. 7(4) and (5): verification request admissible only if all necessary
    information and patent information are present, and a patent holder supplies the licence
    declaration. -/
def verificationRequestAdmissible (allNecessaryInfo patentInfo holder licenceDeclaration : Bool) :
    Bool :=
  allNecessaryInfo && patentInfo && (!holder || licenceDeclaration)

theorem verification_inadmissible_missing_info (patentInfo holder licence : Bool) :
    verificationRequestAdmissible false patentInfo holder licence = false := by
  simp [verificationRequestAdmissible]

theorem verification_inadmissible_missing_patent_info (allInfo holder licence : Bool) :
    verificationRequestAdmissible allInfo false holder licence = false := by
  simp [verificationRequestAdmissible]

theorem verification_holder_needs_licence_declaration (allInfo patentInfo : Bool) :
    verificationRequestAdmissible allInfo patentInfo true false = false := by
  simp [verificationRequestAdmissible]

theorem verification_non_holder_no_declaration_needed (allInfo patentInfo : Bool) :
    verificationRequestAdmissible allInfo patentInfo false false = (allInfo && patentInfo) := by
  simp [verificationRequestAdmissible]

theorem verification_complete_request_admissible :
    verificationRequestAdmissible true true true true = true := by decide

/-- Art. 6(7) and Art. 7(6): patent information and licence declarations have declaratory value
    only and are not verified. -/
def patentInformationVerified : Bool := false

theorem patent_information_declaratory_only : patentInformationVerified = false := rfl

/-- Art. 6(9): inadmissibility deadline, 30 working days from receipt. -/
def art6InadmissibleDeadline (hol : List Date) (receipt : Date) : Date :=
  workingDaysDeadline hol receipt 30

/-- Art. 6(10): verification report deadline, 30 working days from receipt. -/
def art6ReportDeadline (hol : List Date) (receipt : Date) : Date :=
  workingDaysDeadline hol receipt 30

/-- Art. 6(11): reasoned objections within 20 days of receipt of the verification report. -/
def art6ObjectionDeadline (hol : List Date) (reportReceipt : Date) : Date :=
  periodEndDate hol reportReceipt (.days 20)

/-- Art. 6(12): national decision within 10 working days of expiry of the objection deadline. -/
def art6NationalDecisionDeadline (hol : List Date) (objectionExpiry : Date) : Date :=
  workingDaysDeadline hol objectionExpiry 10

/-- Art. 6(14): Commission implementing decision within 45 working days of expiry of the
    objection deadline. -/
def art6CommissionDecisionDeadline (hol : List Date) (objectionExpiry : Date) : Date :=
  workingDaysDeadline hol objectionExpiry 45

/-- Art. 6(9) and (10) have the same 30-working-day deadline from receipt. -/
theorem art6_inadmissible_eq_report_deadline (hol : List Date) (receipt : Date) :
    art6InadmissibleDeadline hol receipt = art6ReportDeadline hol receipt := rfl

/-- Art. 6(15) and (16): consultation publication and Official Journal summary duties are
    modelled as required flags. -/
structure Art6PublicationDuties where
  authorityConsultationPublished : Bool
  officialJournalSummaryPublished : Bool
  deriving DecidableEq, Repr

/-- Art. 6(15) and (16): both publication duties required. -/
def art6PublicationComplete (d : Art6PublicationDuties) : Bool :=
  d.authorityConsultationPublished && d.officialJournalSummaryPublished

theorem art6_requires_officialJournal_summary (d : Art6PublicationDuties)
    (h : d.officialJournalSummaryPublished = false) : art6PublicationComplete d = false := by
  simp [art6PublicationComplete, h]

/-- Art. 6: the verification report is due at least 30 calendar days after receipt and on a
    working day. -/
theorem art6_report_deadline_bound (hol : List Date) (receipt : Date) :
    receipt.toDays + 30 ≤ (art6ReportDeadline hol receipt).toDays :=
  workingDaysDeadline_bound hol receipt 30

theorem art6_report_deadline_isWorking (hol : List Date) (receipt : Date) :
    isWorkingDay hol (art6ReportDeadline hol receipt).toDays = true :=
  workingDaysDeadline_isWorking hol receipt 30 (by decide)

/-- Art. 6(11): the objection period is at least 20 days after receipt of the report. -/
theorem art6_objection_deadline_bound (hol : List Date) (reportReceipt : Date) :
    reportReceipt.toDays + 20 ≤ (art6ObjectionDeadline hol reportReceipt).toDays := by
  unfold art6ObjectionDeadline periodEndDate
  rw [Date.toDays_ofDays]
  exact days_le_periodEnd hol reportReceipt 20

/-- Art. 6(12) and (14): absent objections the national decision (10 working days) is earlier
    than the Commission implementing decision route (45 working days) from the same expiry. -/
theorem art6_national_le_commission_deadline (hol : List Date) (objectionExpiry : Date) :
    (art6NationalDecisionDeadline hol objectionExpiry).toDays ≤
      (art6CommissionDecisionDeadline hol objectionExpiry).toDays := by
  unfold art6NationalDecisionDeadline art6CommissionDecisionDeadline workingDaysDeadline
  rw [Date.toDays_ofDays, Date.toDays_ofDays]
  exact nthWorkingDayAfter_mono_n hol (by decide : 10 ≤ 45)

/-- Art. 6(14): the Commission procedure is the advisory procedure of Art. 28(2). -/
def art6CommissionProcedure : Option CommitteeProcedure := art28Procedure 2

theorem art6_commission_advisory :
    art6CommissionProcedure = some .advisory := by decide

/-- Art. 6(12): the national decision declares category 1 status when the conditions are met. -/
def art6StatusDecision (conditionsMet : Bool) : NGTClass :=
  if conditionsMet then .category1 else .category2

theorem art6_status_category1_iff (c : Bool) :
    art6StatusDecision c = .category1 ↔ c = true := by
  cases c <;> simp [art6StatusDecision]

/-! ## Verification before placing on the market (Art. 7) -/

/-- Art. 7(8): inadmissibility deadline, 30 working days from receipt. -/
def art7InadmissibleDeadline (hol : List Date) (receipt : Date) : Date :=
  workingDaysDeadline hol receipt 30

/-- Art. 7(9): Authority statement, 30 working days from receipt of the request. -/
def art7StatementDeadline (hol : List Date) (receipt : Date) : Date :=
  workingDaysDeadline hol receipt 30

/-- Art. 7(10): Commission implementing decision, 30 working days from receipt of the
    Authority statement. -/
def art7DecisionDeadline (hol : List Date) (statementReceipt : Date) : Date :=
  workingDaysDeadline hol statementReceipt 30

/-- Art. 7(8) and (9): the inadmissibility and statement deadlines coincide at 30 working days. -/
theorem art7_inadmissible_eq_statement_deadline (hol : List Date) (receipt : Date) :
    art7InadmissibleDeadline hol receipt = art7StatementDeadline hol receipt := rfl

theorem art7_statement_deadline_bound (hol : List Date) (receipt : Date) :
    receipt.toDays + 30 ≤ (art7StatementDeadline hol receipt).toDays :=
  workingDaysDeadline_bound hol receipt 30

theorem art7_decision_deadline_bound (hol : List Date) (statementReceipt : Date) :
    statementReceipt.toDays + 30 ≤ (art7DecisionDeadline hol statementReceipt).toDays :=
  workingDaysDeadline_bound hol statementReceipt 30

/-- Art. 7(7) and (9): publication after omission of confidential information. -/
def art7PublicStatement (statementMade publicAfterOmission : Bool) : Bool :=
  !statementMade || publicAfterOmission

theorem art7_statement_when_made_is_public : art7PublicStatement true true = true := by decide

/-- Art. 7(10): the Commission decision uses the advisory procedure of Art. 28(2). -/
def art7CommissionProcedure : Option CommitteeProcedure := art28Procedure 2

theorem art7_commission_advisory :
    art7CommissionProcedure = some .advisory := by decide

/-- Art. 7(10): the Commission declares category 1 status when the statement confirms it. -/
def art7StatusDecision (statementConfirms : Bool) : NGTClass :=
  if statementConfirms then .category1 else .category2

theorem art7_status_category1_iff (c : Bool) :
    art7StatusDecision c = .category1 ↔ c = true := by
  cases c <;> simp [art7StatusDecision]

/-! ## Information exchange, database, labelling and confidentiality (Arts. 8 to 11) -/

/-- Art. 8: the electronic system covers verification requests, patent information, licence
    declarations and information exchange. -/
structure Art8ExchangeSystem where
  verificationRequests : Bool
  patentInformation : Bool
  licenceDeclarations : Bool
  informationExchange : Bool
  deriving DecidableEq, Repr

/-- Art. 8: all four functions of the electronic system are required. -/
def art8SystemComplete (s : Art8ExchangeSystem) : Bool :=
  s.verificationRequests && s.patentInformation && s.licenceDeclarations && s.informationExchange

theorem art8_requires_exchange (s : Art8ExchangeSystem) (h : s.informationExchange = false) :
    art8SystemComplete s = false := by simp [art8SystemComplete, h]

/-- Art. 9(1): the nine items of information in the public database. -/
inductive DatabaseItem where
  | requesterNameAddress
  | plantDesignationSpecification
  | techniquesSummary
  | traitsDescription
  | identificationNumber
  | authorityStatement
  | decision
  | patentInformation
  | licenceDeclarations
  deriving DecidableEq, Repr

/-- Art. 9(1): the complete list of database items. -/
def databaseItems : List DatabaseItem :=
  [.requesterNameAddress, .plantDesignationSpecification, .techniquesSummary, .traitsDescription,
    .identificationNumber, .authorityStatement, .decision, .patentInformation,
    .licenceDeclarations]

theorem databaseItems_length : databaseItems.length = 9 := rfl

theorem databaseItems_complete (i : DatabaseItem) : i ∈ databaseItems := by
  cases i <;> decide

/-- Art. 9(1): the database shall be publicly available online. -/
def databasePublicOnline (publicOnline : Bool) : Bool := publicOnline

/-- Art. 9(2): a change in patent information or licence declarations requires an update. -/
def databaseUpdateRequired (changeInPatentOrLicenceInformation : Bool) : Bool :=
  changeInPatentOrLicenceInformation

theorem database_change_requires_update :
    databaseUpdateRequired true = true := rfl

/-- Art. 10: label data for category 1 plant reproductive material. -/
def ngt1LabelPrefix : String := "NGT-1"

/-- Art. 10(1): the label carries the "NGT-1" indication and the identification numbers. -/
def ngt1LabelCompliant (hasNgt1Indication : Bool) (identificationNumbers : List Nat) : Bool :=
  hasNgt1Indication && !identificationNumbers.isEmpty

theorem label_requires_ngt1_indication (ids : List Nat) :
    ngt1LabelCompliant false ids = false := by simp [ngt1LabelCompliant]

theorem label_requires_identification_numbers (h : Bool) :
    ngt1LabelCompliant h [] = false := by simp [ngt1LabelCompliant]

theorem label_complete_example : ngt1LabelCompliant true [1, 2] = true := by decide

/-- Text of an Art. 10(1) label with its identification numbers. -/
def ngt1LabelText (ids : List Nat) : String :=
  match ids with
  | [] => ngt1LabelPrefix
  | n :: ns =>
      ngt1LabelPrefix ++ " " ++ toString n ++
        ns.foldl (fun acc m => acc ++ " " ++ toString m) ""

/-- Art. 10(2) to (4): transparency through catalogues, national lists and databases. -/
structure Art10Transparency where
  prmLabel : Bool
  varietyCatalogues : Bool
  forestNationalLists : Bool
  databasesAndMarketingDocumentation : Bool
  deriving DecidableEq, Repr

/-- Art. 10: all four transparency channels required. -/
def art10Complete (t : Art10Transparency) : Bool :=
  t.prmLabel && t.varietyCatalogues && t.forestNationalLists &&
    t.databasesAndMarketingDocumentation

theorem art10_requires_catalogues (t : Art10Transparency) (h : t.varietyCatalogues = false) :
    art10Complete t = false := by simp [art10Complete, h]

theorem art10_requires_forest_lists (t : Art10Transparency)
    (h : t.forestNationalLists = false) : art10Complete t = false := by
  simp [art10Complete, h]

theorem art10_requires_marketing_documentation (t : Art10Transparency)
    (h : t.databasesAndMarketingDocumentation = false) : art10Complete t = false := by
  simp [art10Complete, h]

/-- Art. 11(3): the categories of information that may receive confidential treatment. -/
inductive ConfidentialityItem where
  | regulation178FoodSafetyInfo
  | dnaSequenceInformation
  | breedingPatternsAndStrategies
  | otherInformation
  deriving DecidableEq, Repr

/-- Art. 11(3): only the three listed categories may be confidential. -/
def confidentialityItemAllowed : ConfidentialityItem -> Bool
  | .regulation178FoodSafetyInfo => true
  | .dnaSequenceInformation => true
  | .breedingPatternsAndStrategies => true
  | .otherInformation => false

/-- Art. 11(3): confidential treatment requires an admissible category, verifiable
    justification and a significant potential harm. -/
def confidentialityGranted (item : ConfidentialityItem) (verifiableJustification significantHarm :
    Bool) : Bool :=
  confidentialityItemAllowed item && verifiableJustification && significantHarm

theorem other_information_not_confidential :
    confidentialityGranted .otherInformation true true = false := by decide

theorem confidentiality_needs_justification (item : ConfidentialityItem) (harm : Bool) :
    confidentialityGranted item false harm = false := by simp [confidentialityGranted]

theorem confidentiality_needs_significant_harm (item : ConfidentialityItem) (just : Bool) :
    confidentialityGranted item just false = false := by simp [confidentialityGranted]

theorem dna_sequence_confidential_when_justified :
    confidentialityGranted .dnaSequenceInformation true true = true := by decide

/-- Art. 11(7): after withdrawal of a verification request, information for which
    confidentiality was granted or requested is not made public. -/
def mayMakeConfidentialInfoPublic (withdrawn : Bool) (confidentialityPending : Bool) : Bool :=
  !withdrawn && !confidentialityPending

theorem withdrawn_request_confidentiality_respected (pending : Bool) :
    mayMakeConfidentialInfoPublic true pending = false := by
  simp [mayMakeConfidentialInfoPublic]

theorem pending_confidentiality_request_not_public (withdrawn : Bool) :
    mayMakeConfidentialInfoPublic withdrawn true = false := by
  simp [mayMakeConfidentialInfoPublic]

/-! ## Category 2 NGT plants and products (Arts. 12 to 18) -/

/-- Art. 12: GMO rules apply to category 2 in so far as this Regulation does not derogate. -/
def gmoRulesApplyToCategory2 (derogatedByThisRegulation : Bool) : Bool :=
  !derogatedByThisRegulation

theorem category2_gmo_rules_apply_by_default :
    gmoRulesApplyToCategory2 false = true := rfl

theorem category2_gmo_rules_derogated :
    gmoRulesApplyToCategory2 true = false := rfl

/-- Art. 13: the components of a deliberate release notification. -/
inductive Art13Component where
  | notifierNameAddress
  | ngtStudies
  | dossierGeneralInformation
  | dossierPlantInformation
  | dossierReleaseConditions
  | dossierInteractions
  | dossierMonitoringPlan
  | dossierControlRemediation
  | dossierConfidentialityIdentification
  | dossierSummary
  | environmentalRiskAssessment
  deriving DecidableEq, Repr

/-- Art. 13: the eleven required components (a) to (d), including the seven dossier elements. -/
def art13Required : List Art13Component :=
  [.notifierNameAddress, .ngtStudies, .dossierGeneralInformation, .dossierPlantInformation,
    .dossierReleaseConditions, .dossierInteractions, .dossierMonitoringPlan,
    .dossierControlRemediation, .dossierConfidentialityIdentification, .dossierSummary,
    .environmentalRiskAssessment]

theorem art13Required_length : art13Required.length = 11 := rfl

theorem art13Required_complete (c : Art13Component) : c ∈ art13Required := by
  cases c <;> decide

/-- Membership helper: every required item is present in the provided list. -/
def includesAll {α : Type} [DecidableEq α] (required provided : List α) : Bool :=
  required.all (fun x => decide (x ∈ provided))

/-- Art. 13: notification complete when it contains all required components. -/
def art13Complete (provided : List Art13Component) : Bool :=
  includesAll art13Required provided

theorem art13_complete_when_all_present : art13Complete art13Required = true := by decide

/-- Art. 14: the sixteen components of a notification for placing on the market for uses other
    than food or feed. -/
inductive Art14Component where
  | notifierAndUnionRepresentative
  | plantDesignationSpecification
  | scopeCultivationOrOtherUses
  | ngtStudies
  | environmentalRiskAssessment
  | conditionsOfPlacingOnMarket
  | proposedConsentPeriod
  | monitoringPlan
  | labellingProposal
  | commercialNamesAndUniqueIdentifier
  | descriptionOfUse
  | detectionMethods
  | samplesAndReferenceMaterial
  | cartagenaInformation
  | confidentialityIdentification
  | dossierSummary
  deriving DecidableEq, Repr

/-- Art. 14(1): the sixteen required components (a) to (p). -/
def art14Required : List Art14Component :=
  [.notifierAndUnionRepresentative, .plantDesignationSpecification,
    .scopeCultivationOrOtherUses, .ngtStudies, .environmentalRiskAssessment,
    .conditionsOfPlacingOnMarket, .proposedConsentPeriod, .monitoringPlan, .labellingProposal,
    .commercialNamesAndUniqueIdentifier, .descriptionOfUse, .detectionMethods,
    .samplesAndReferenceMaterial, .cartagenaInformation, .confidentialityIdentification,
    .dossierSummary]

theorem art14Required_length : art14Required.length = 16 := rfl

theorem art14Required_complete (c : Art14Component) : c ∈ art14Required := by
  cases c <;> decide

/-- Art. 14(1): notification complete when it contains all sixteen components and the prior
    release data required by Art. 14(2). -/
def art14Complete (provided : List Art14Component) (priorReleaseData : Bool) : Bool :=
  includesAll art14Required provided && priorReleaseData

theorem art14_requires_prior_release_data (provided : List Art14Component) :
    art14Complete provided false = false := by simp [art14Complete]

/-- Art. 14(1)(g): the proposed period of a consent may not exceed 10 years. -/
def consentPeriodValid (years : Nat) : Bool := years ≤ 10

theorem consent_period_max :
    consentPeriodValid 10 = true ∧ consentPeriodValid 11 = false := by decide

/-- Art. 14(1)(h): a monitoring plan is not required only where its omission is duly
    justified. -/
def monitoringPlanRequired (dulyJustifiedNotNeeded : Bool) : Bool := !dulyJustifiedNotNeeded

theorem monitoringPlanRequired_iff (justified : Bool) :
    monitoringPlanRequired justified = false ↔ justified = true := by
  cases justified <;> simp [monitoringPlanRequired]

/-- Art. 14(1)(l): analytical methods, or adapted arrangements where infeasibility is duly
    justified or the EURL concludes infeasibility. -/
def analyticalMethodSufficient (hasMethod justifiedOrEurlInfeasible : Bool) : Bool :=
  hasMethod || justifiedOrEurlInfeasible

theorem analytical_method_neither_fails (h j : Bool) (hh : h = false) (hj : j = false) :
    analyticalMethodSufficient h j = false := by simp [analyticalMethodSufficient, hh, hj]

/-- Art. 14(1)(i): labelling proposal complies with Art. 24 and the baseline rules. -/
def art14LabellingProposalValid (dirLabel art24Label : Bool) : Bool := dirLabel && art24Label

theorem art14_labelling_needs_art24 (dirLabel : Bool) :
    art14LabellingProposalValid dirLabel false = false := by
  simp [art14LabellingProposalValid]

/-- Art. 14(3): competent authority examines compliance with paragraphs 1 and 2. -/
def art14ExaminationComplete (examined : Bool) : Bool := examined

/-- Art. 15: monitoring clause in the written consent. -/
inductive MonitoringClause where
  | requirementsSpecified
  | monitoringNotRequired
  deriving DecidableEq, Repr

/-- Art. 15: Directive 2001/18/EC Art. 17(2)(b) applies only where the consent requires
    monitoring. -/
def dir2001Art17_2_bApplies : MonitoringClause -> Bool
  | .requirementsSpecified => true
  | .monitoringNotRequired => false

theorem monitoring_not_required_disapplies_17_2_b :
    dir2001Art17_2_bApplies .monitoringNotRequired = false := rfl

theorem monitoring_specified_keeps_17_2_b :
    dir2001Art17_2_bApplies .requirementsSpecified = true := rfl

/-- Art. 16: national reference laboratories that may provide expert assistance. -/
inductive ReferenceLabSource where
  | reg1829Art32
  | reg2017Art100
  deriving DecidableEq, Repr

/-- Art. 16: the two possible reference laboratory sources. -/
def referenceLabSources : List ReferenceLabSource := [.reg1829Art32, .reg2017Art100]

theorem referenceLabSources_length : referenceLabSources.length = 2 := rfl

theorem referenceLabSources_complete (s : ReferenceLabSource) : s ∈ referenceLabSources := by
  cases s <;> decide

/-- Art. 17: the written consent includes both the Directive 2001/18/EC Art. 19(3)(e)
    labelling and the Art. 24 labelling. -/
def category2ConsentLabellingValid (hasDir2001Label hasArt24Label : Bool) : Bool :=
  hasDir2001Label && hasArt24Label

theorem consent_labelling_requires_art24 (h : Bool) :
    category2ConsentLabellingValid h false = false := by
  simp [category2ConsentLabellingValid]

/-- Validity duration upon first renewal. -/
inductive Validity where
  | unlimited
  | limited (years : Nat)
  deriving DecidableEq, Repr

/-- Art. 18(1): a Part C consent is valid for an unlimited period on first renewal unless the
    renewal decision provides a limited period on justified grounds. -/
def art18RenewalValidity (justifiedLimitedPeriod : Bool) (years : Nat) : Validity :=
  if justifiedLimitedPeriod then .limited years else .unlimited

/-- Art. 18(1): unlimited is the default on first renewal. -/
theorem art18_renewal_unlimited_by_default (years : Nat) :
    art18RenewalValidity false years = .unlimited := by
  simp [art18RenewalValidity]

/-- Art. 18(1): a limited renewal requires justified grounds. -/
theorem art18_limited_only_if_justified (years : Nat) :
    art18RenewalValidity true years ≠ .unlimited ∧
      art18RenewalValidity false years = .unlimited := by
  constructor
  · simp [art18RenewalValidity]
  · simp [art18RenewalValidity]

/-- Art. 18(2): the second sentences of Directive 2001/18/EC Art. 17(6) and (8) do not
    apply. -/
def art18SecondSentenceDisapplied : Bool := true

theorem art18_second_sentence_disapplied : art18SecondSentenceDisapplied = true := rfl

/-! ## Placing on the market for food or feed use (Arts. 19 to 22) -/

/-- Art. 19: the three classes covered by Section 3. -/
inductive Art19Scope where
  | category2PlantForFoodOrFeedUse
  | category2Food
  | category2Feed
  deriving DecidableEq, Repr

/-- Art. 19: the three scope classes (a) to (c). -/
def art19Scopes : List Art19Scope :=
  [.category2PlantForFoodOrFeedUse, .category2Food, .category2Feed]

theorem art19Scopes_length : art19Scopes.length = 3 := rfl

theorem art19Scopes_complete (s : Art19Scope) : s ∈ art19Scopes := by cases s <;> decide

/-- Art. 20: an authorisation application under Regulation (EC) No 1829/2003 Arts. 5 and 17. -/
structure Art20Application where
  studies : Bool
  ngtInformation : Bool
  safetyAssessmentAnnexIII : Bool
  analyticalMethodsSufficient : Bool
  environmentalRiskAssessment : Bool
  monitoringSufficient : Bool
  labellingProposal : Bool
  deriving DecidableEq, Repr

/-- Art. 20: all required elements of an application for authorisation. -/
def art20Complete (a : Art20Application) : Bool :=
  a.studies && a.ngtInformation && a.safetyAssessmentAnnexIII &&
    a.analyticalMethodsSufficient && a.environmentalRiskAssessment &&
    a.monitoringSufficient && a.labellingProposal

theorem art20_requires_era (a : Art20Application) (h : a.environmentalRiskAssessment = false) :
    art20Complete a = false := by simp [art20Complete, h]

theorem art20_requires_ngt_information (a : Art20Application) (h : a.ngtInformation = false) :
    art20Complete a = false := by simp [art20Complete, h]

theorem art20_requires_labelling_proposal (a : Art20Application)
    (h : a.labellingProposal = false) : art20Complete a = false := by
  simp [art20Complete, h]

/-- Art. 20(3): a monitoring plan may be omitted where duly justified. -/
def art20MonitoringSufficient (hasMonitoringPlan justifiedNotNeeded : Bool) : Bool :=
  hasMonitoringPlan || justifiedNotNeeded

theorem art20_monitoring_justified_omission (hasPlan : Bool) :
    art20MonitoringSufficient hasPlan true = true := by
  simp [art20MonitoringSufficient]

theorem art20_monitoring_neither_fails (justified : Bool) :
    art20MonitoringSufficient false justified = justified := by
  cases justified <;> simp [art20MonitoringSufficient]

/-- Art. 20(2): analytical methods or adapted arrangements where infeasibility is justified or
    the EURL concludes infeasibility. -/
def art20AnalyticalMethodsSufficient (hasMethods justifiedOrEurlInfeasible : Bool) : Bool :=
  hasMethods || justifiedOrEurlInfeasible

theorem art20_methods_justified_infeasible (hasMethods : Bool) :
    art20AnalyticalMethodsSufficient hasMethods true = true := by
  simp [art20AnalyticalMethodsSufficient]

/-- Art. 21(1): base period for the Authority opinion, six months from a valid application. -/
def art21BaseOpinionMonths : Nat := 6

/-- Art. 21(1): an extension of the six-month period beyond six months is allowed only when
    justified by the nature of the data requested or exceptional circumstances. -/
def art21ExtensionAllowed (extensionMonths : Nat) (justified : Bool) : Bool :=
  justified || extensionMonths ≤ 6

theorem art21_extension_six_without_justification :
    art21ExtensionAllowed 6 false = true := by decide

theorem art21_extension_seven_without_justification :
    art21ExtensionAllowed 7 false = false := by decide

theorem art21_extension_seven_with_justification :
    art21ExtensionAllowed 7 true = true := by decide

/-- Art. 21(1): date of the Authority opinion with an extension of `extensionMonths`. -/
def art21OpinionDeadline (validApplication : Date) (extensionMonths : Nat) : Date :=
  validApplication.addMonths (6 + extensionMonths)

theorem art21_opinion_after_valid_application (d : Date) (hd : d.Valid) (ext : Nat) :
    d ≤ art21OpinionDeadline d ext := by
  unfold art21OpinionDeadline
  exact Date.toDays_le_addMonths hd (6 + ext)

/-- Art. 21(2) to (6): content of the Authority opinion and EURL assessment. -/
structure Art21OpinionContent where
  conformityVerified : Bool
  methodValidatedByEURL : Bool
  referenceMaterialIndication : Bool
  labellingProposalArt24 : Bool
  deriving DecidableEq, Repr

/-- Art. 21(2) to (6): all four elements of the opinion required. -/
def art21OpinionComplete (o : Art21OpinionContent) : Bool :=
  o.conformityVerified && o.methodValidatedByEURL && o.referenceMaterialIndication &&
    o.labellingProposalArt24

theorem art21_opinion_requires_validated_method (o : Art21OpinionContent)
    (h : o.methodValidatedByEURL = false) : art21OpinionComplete o = false := by
  simp [art21OpinionComplete, h]

/-- Art. 21(4): the EURL assessment of claimed unfeasibility of analytical methods shall be
    made public. -/
def eurlUnfeasibilityAssessmentPublic (assessmentMade isPublic : Bool) : Bool :=
  !assessmentMade || isPublic

theorem eurl_assessment_public_when_made :
    eurlUnfeasibilityAssessmentPublic true true = true := by decide

/-- Art. 22: on first renewal, an authorisation is valid for an unlimited period unless the
    Commission decides on justified grounds to renew for a limited period. -/
def art22RenewalValidity (justifiedLimitedPeriod : Bool) (years : Nat) : Validity :=
  if justifiedLimitedPeriod then .limited years else .unlimited

theorem art22_renewal_unlimited_by_default (years : Nat) :
    art22RenewalValidity false years = .unlimited := by
  simp [art22RenewalValidity]

theorem art22_limited_only_if_justified (years : Nat) :
    art22RenewalValidity true years ≠ .unlimited ∧
      art22RenewalValidity false years = .unlimited := by
  constructor
  · simp [art22RenewalValidity]
  · simp [art22RenewalValidity]

/-! ## Incentives, labelling and delegated information acts (Arts. 23 to 25) -/

/-- Annex IV: traits justifying incentives (Part 1) and the excluding trait (Part 2). -/
inductive AnnexIVTrait where
  | yieldStabilityLowInput
  | bioticStressTolerance
  | abioticStressTolerance
  | resourceUseEfficiency
  | reducedExternalInputs
  | storageProcessingSustainability
  | qualityOrNutritional
  | bioremediation
  | herbicideTolerance
  deriving DecidableEq, Repr

/-- Annex IV Part 1: the eight incentive traits. -/
def annexIVPart1Traits : List AnnexIVTrait :=
  [.yieldStabilityLowInput, .bioticStressTolerance, .abioticStressTolerance,
    .resourceUseEfficiency, .reducedExternalInputs, .storageProcessingSustainability,
    .qualityOrNutritional, .bioremediation]

/-- Annex IV Part 2: the trait excluding incentives. -/
def annexIVPart2Traits : List AnnexIVTrait := [.herbicideTolerance]

theorem annexIVPart1_length : annexIVPart1Traits.length = 8 := rfl

theorem annexIVPart2_length : annexIVPart2Traits.length = 1 := rfl

/-- Whether a trait belongs to Annex IV Part 1. -/
def isAnnexIVPart1 : AnnexIVTrait -> Bool
  | .herbicideTolerance => false
  | _ => true

/-- Whether a trait belongs to Annex IV Part 2. -/
def isAnnexIVPart2 : AnnexIVTrait -> Bool
  | .herbicideTolerance => true
  | _ => false

/-- Art. 23(1): at least one Annex IV Part 1 trait and no Part 2 trait. -/
def incentiveEligible (traits : List AnnexIVTrait) : Bool :=
  traits.any isAnnexIVPart1 && !traits.any isAnnexIVPart2

theorem incentive_yield_only : incentiveEligible [.yieldStabilityLowInput] = true := by decide

theorem incentive_herbicide_only : incentiveEligible [.herbicideTolerance] = false := by decide

theorem incentive_herbicide_with_yield :
    incentiveEligible [.yieldStabilityLowInput, .herbicideTolerance] = false := by decide

theorem incentive_empty : incentiveEligible [] = false := by decide

/-- Art. 23(2)(a): four-month opinion for an eligible non-complex product, otherwise six
    months under Art. 21(1). -/
def art23OpinionMonths (eligible complex : Bool) : Nat :=
  if eligible && !complex then 4 else 6

theorem art23_incentive_four_months (h : complex = false) :
    art23OpinionMonths true complex = 4 := by simp [art23OpinionMonths, h]

theorem art23_complexity_restores_six_months (eligible : Bool) :
    art23OpinionMonths eligible true = 6 := by simp [art23OpinionMonths]

theorem art23_no_incentive_six_months (complex : Bool) :
    art23OpinionMonths false complex = 6 := by simp [art23OpinionMonths]

/-- Art. 23(2)(b): an SME applicant is exempt from EURL and ENGL financial contributions. -/
def smeExemptFromEURLENGLContributions (isSME : Bool) : Bool := isSME

theorem sme_exempt_from_contributions :
    smeExemptFromEURLENGLContributions true = true := rfl

theorem non_sme_not_exempt :
    smeExemptFromEURLENGLContributions false = false := rfl

/-- Art. 23(4): requirements for pre-submission advice. -/
structure Art23Advice where
  withoutPrejudiceNonCommittal : Bool
  staffNotInvolvedInApplicationWork : Bool
  summaryPublishedAfterValid : Bool
  msAuthorityCollaborationForSeed : Bool
  deriving DecidableEq, Repr

/-- Art. 23(4): all four advice safeguards required. -/
def art23AdviceCompliant (a : Art23Advice) : Bool :=
  a.withoutPrejudiceNonCommittal && a.staffNotInvolvedInApplicationWork &&
    a.summaryPublishedAfterValid && a.msAuthorityCollaborationForSeed

theorem art23_advice_requires_independence (a : Art23Advice)
    (h : a.staffNotInvolvedInApplicationWork = false) :
    art23AdviceCompliant a = false := by simp [art23AdviceCompliant, h]

theorem art23_advice_requires_summary_publication (a : Art23Advice)
    (h : a.summaryPublishedAfterValid = false) :
    art23AdviceCompliant a = false := by simp [art23AdviceCompliant, h]

/-- Art. 23(8): delegated acts amending Annex IV require monitoring consideration, a public
    literature review and, where applicable, monitoring results. -/
def art23AmendmentValid (monitoringConsidered literatureReview cApplies cDone : Bool) : Bool :=
  monitoringConsidered && literatureReview && (!cApplies || cDone)

theorem art23_amendment_needs_literature_review (m cApp cDone : Bool) :
    art23AmendmentValid m false cApp cDone = false := by simp [art23AmendmentValid]

theorem art23_amendment_point_c_conditional (m lit : Bool) :
    art23AmendmentValid m lit false false = (m && lit) := by simp [art23AmendmentValid]

/-- Art. 24: if the optional trait mention is used, all conveyed traits must be mentioned. -/
def art24AllTraitsMentioned (traitsConveyed mentioned : List String) : Bool :=
  traitsConveyed.all (fun t => decide (t ∈ mentioned))

/-- Art. 24: label compliant when traits are not mentioned, or all conveyed traits are. -/
def art24Compliant (mentionTraits : Bool) (traitsConveyed mentioned : List String) : Bool :=
  !mentionTraits || art24AllTraitsMentioned traitsConveyed mentioned

theorem art24_not_mentioning_traits_allowed (traits mentioned : List String) :
    art24Compliant false traits mentioned = true := by simp [art24Compliant]

theorem art24_mentioning_all_traits_ok :
    art24Compliant true ["droughtTolerance", "yield"] ["droughtTolerance", "yield"] = true := by
  decide

theorem art24_mentioning_missing_trait_refused :
    art24Compliant true ["droughtTolerance", "yield"] ["droughtTolerance"] = false := by
  decide

/-- Art. 24: category 2 labelling must also satisfy the baseline labelling rules. -/
def category2LabelValid (baseLabelOk art24Ok : Bool) : Bool := baseLabelOk && art24Ok

theorem art24_additional_requires_baseline (h : Bool) :
    category2LabelValid h false = false := by simp [category2LabelValid]

/-- Art. 25: topics of delegated information requirements. -/
structure Art25DelegationTopics where
  ngtPlantInformation : Bool
  verificationRequestPresentation : Bool
  patentInformationContent : Bool
  licenceDeclarationContent : Bool
  verificationReportContent : Bool
  decisionContent : Bool
  deriving DecidableEq, Repr

/-- Art. 25: all topics of points (a) and (b) must be covered. -/
def art25DelegationComplete (t : Art25DelegationTopics) : Bool :=
  t.ngtPlantInformation && t.verificationRequestPresentation && t.patentInformationContent &&
    t.licenceDeclarationContent && t.verificationReportContent && t.decisionContent

theorem art25_requires_ngt_information (t : Art25DelegationTopics)
    (h : t.ngtPlantInformation = false) : art25DelegationComplete t = false := by
  simp [art25DelegationComplete, h]

/-! ## Exercise of delegation (Art. 26) -/

/-- Art. 26(2): the delegation starts on entry into force, 16 July 2026. -/
def delegationStart : Date := entryIntoForce

/-- Art. 26(2): the delegation is conferred for five years. -/
def delegationYears : Nat := 5

/-- Art. 26(2): end of the initial five-year period. -/
def delegationEnd : Date := delegationStart.addMonths (12 * 5)

/-- Art. 26(2): report not later than nine months before the end of the five-year period. -/
def delegationReportDeadline : Date := subMonths delegationEnd 9

/-- Art. 26(2): opposition to tacit extension not later than three months before the end of
    the period. -/
def delegationExtensionOppositionDeadline : Date := subMonths delegationEnd 3

theorem delegationStart_eq_entryIntoForce : delegationStart = entryIntoForce := rfl

theorem delegationEnd_eq : delegationEnd = ⟨2031, 7, 16⟩ := by
  unfold delegationEnd delegationStart
  rw [entryIntoForce_eq]
  decide

theorem delegationReportDeadline_eq : delegationReportDeadline = ⟨2030, 10, 16⟩ := by
  unfold delegationReportDeadline
  rw [delegationEnd_eq]
  decide

theorem delegationExtensionOppositionDeadline_eq :
    delegationExtensionOppositionDeadline = ⟨2031, 4, 16⟩ := by
  unfold delegationExtensionOppositionDeadline
  rw [delegationEnd_eq]
  decide

theorem delegation_deadlines_ordered :
    delegationStart < delegationReportDeadline ∧
      delegationReportDeadline < delegationExtensionOppositionDeadline ∧
      delegationExtensionOppositionDeadline < delegationEnd := by
  rw [delegationStart_eq_entryIntoForce, entryIntoForce_eq, delegationReportDeadline_eq,
    delegationExtensionOppositionDeadline_eq, delegationEnd_eq]
  decide

theorem delegation_report_deadline_before_end : delegationReportDeadline < delegationEnd := by
  rw [delegationReportDeadline_eq, delegationEnd_eq]
  decide

theorem delegation_opposition_deadline_before_end :
    delegationExtensionOppositionDeadline < delegationEnd := by
  rw [delegationExtensionOppositionDeadline_eq, delegationEnd_eq]
  decide

/-- Art. 26(6): objection period of two months, extended by two months at the initiative of
    the European Parliament or the Council. -/
def art26ObjectionMonths (extendedByEPorCouncil : Bool) : Nat :=
  if extendedByEPorCouncil then 4 else 2

theorem art26_objection_base_two : art26ObjectionMonths false = 2 := rfl

theorem art26_objection_extended_four : art26ObjectionMonths true = 4 := rfl

/-- Art. 26(3): revocation takes effect on the day following publication of the revocation
    decision in the Official Journal, or on a later date specified in it. -/
def revocationEffective (publicationOfDecision : Date) (laterDate : Option Date) : Date :=
  match laterDate with
  | none => publicationOfDecision.addDays 1
  | some d => d

theorem revocation_default_day_after (d : Date) :
    revocationEffective d none = d.addDays 1 := rfl

theorem revocation_default_after_publication (pub : Date) :
    pub < revocationEffective pub none := by
  unfold revocationEffective
  show pub.toDays < (pub.addDays 1).toDays
  rw [Date.toDays_addDays]
  omega

theorem revocation_specified_later_date (pub later : Date) :
    revocationEffective pub (some later) = later := rfl

/-- Art. 26(3): revocation does not affect the validity of delegated acts already in force. -/
def revocationAffectsExistingDelegatedActs : Bool := false

theorem revocation_preserves_existing_delegated_acts :
    revocationAffectsExistingDelegatedActs = false := rfl

/-! ## Implementing acts (Art. 27) -/

/-- Art. 27, first paragraph: the three areas of implementing acts. -/
inductive Art27Area where
  | environmentalAndSafetyAssessment
  | notificationAndApplicationRules
  | adaptedAnalyticalArrangements
  deriving DecidableEq, Repr

/-- Art. 27: the three areas. -/
def art27Areas : List Art27Area :=
  [.environmentalAndSafetyAssessment, .notificationAndApplicationRules,
    .adaptedAnalyticalArrangements]

theorem art27Areas_length : art27Areas.length = 3 := rfl

theorem art27Areas_complete (a : Art27Area) : a ∈ art27Areas := by cases a <;> decide

/-- Art. 27, second paragraph: the Authority is consulted before the methodology and
    application-rule implementing acts, but not before the analytical-method arrangements. -/
def art27ConsultAuthorityBefore : Art27Area -> Bool
  | .environmentalAndSafetyAssessment => true
  | .notificationAndApplicationRules => true
  | .adaptedAnalyticalArrangements => false

theorem art27_consult_methodology :
    art27ConsultAuthorityBefore .environmentalAndSafetyAssessment = true := rfl

theorem art27_consult_application_rules :
    art27ConsultAuthorityBefore .notificationAndApplicationRules = true := rfl

theorem art27_no_consult_analytical_methods :
    art27ConsultAuthorityBefore .adaptedAnalyticalArrangements = false := rfl

/-- Art. 27: all implementing acts follow the examination procedure of Art. 28(3). -/
def art27Procedure (_a : Art27Area) : Option CommitteeProcedure := art28Procedure 3

theorem art27_uses_examination_procedure (a : Art27Area) :
    art27Procedure a = some .examination := by
  cases a <;> decide

/-! ## Guidance, code of conduct and patent expert group (Arts. 29 to 31) -/

/-- Art. 29(1) to (4): the four guidance and information duties due by 17 July 2028. -/
inductive Art29Duty where
  | authorityGuidance
  | eurlEnglGuidance
  | commissionIntellectualPropertyGuidance
  | commissionFundingInformation
  deriving DecidableEq, Repr

/-- Art. 29: the four duties. -/
def art29Duties : List Art29Duty :=
  [.authorityGuidance, .eurlEnglGuidance, .commissionIntellectualPropertyGuidance,
    .commissionFundingInformation]

theorem art29Duties_length : art29Duties.length = 4 := rfl

theorem art29Duties_complete (d : Art29Duty) : d ∈ art29Duties := by cases d <;> decide

/-- Art. 29: publication by the deadline of 17 July 2028. -/
def art29GuidancePublishedBy (publishedDate : Date) : Bool :=
  decide (publishedDate ≤ guidanceDeadline)

theorem art29_guidance_on_time (d : Date) (h : d ≤ guidanceDeadline) :
    art29GuidancePublishedBy d = true := by
  simp [art29GuidancePublishedBy, h]

theorem art29_guidance_late_refused :
    art29GuidancePublishedBy ⟨2028, 7, 18⟩ = false := by decide

/-- Art. 29(3): topics of the Commission intellectual property guidance. -/
inductive Art29IpTopic where
  | plantLicensingPlatforms
  | publicOrganisations
  | databasesOfIntellectualPropertyRights
  | basicIntellectualPropertyInformation
  | compulsoryCrossLicensing
  deriving DecidableEq, Repr

/-- Art. 29(3): the five topics drawn from points (a) to (d). -/
def art29IpTopics : List Art29IpTopic :=
  [.plantLicensingPlatforms, .publicOrganisations, .databasesOfIntellectualPropertyRights,
    .basicIntellectualPropertyInformation, .compulsoryCrossLicensing]

theorem art29IpTopics_length : art29IpTopics.length = 5 := rfl

theorem art29IpTopics_complete (t : Art29IpTopic) : t ∈ art29IpTopics := by cases t <;> decide

/-- Art. 30(3): commitments of patent owners in the code of conduct. -/
inductive PatentOwnerCommitment where
  | publicPatentInformation
  | fairAndReasonableLicensing
  | amicableDisputeSettlement
  deriving DecidableEq, Repr

/-- Art. 30(3): the three patent owner commitments. -/
def patentOwnerCommitments : List PatentOwnerCommitment :=
  [.publicPatentInformation, .fairAndReasonableLicensing, .amicableDisputeSettlement]

theorem patentOwnerCommitments_length : patentOwnerCommitments.length = 3 := rfl

theorem patentOwnerCommitments_complete (c : PatentOwnerCommitment) :
    c ∈ patentOwnerCommitments := by cases c <;> decide

/-- Art. 30(4): commitments of licensing platforms in the code of conduct. -/
inductive LicensingPlatformCommitment where
  | costAttractiveFees
  | standardLicenceAgreements
  | fairDisagreementMechanism
  deriving DecidableEq, Repr

/-- Art. 30(4): the three licensing platform commitments. -/
def licensingPlatformCommitments : List LicensingPlatformCommitment :=
  [.costAttractiveFees, .standardLicenceAgreements, .fairDisagreementMechanism]

theorem licensingPlatformCommitments_length : licensingPlatformCommitments.length = 3 := rfl

theorem licensingPlatformCommitments_complete (c : LicensingPlatformCommitment) :
    c ∈ licensingPlatformCommitments := by cases c <;> decide

/-- Art. 30(7): the code of conduct is evaluated every five years after 17 July 2033. -/
def nextCodeOfConductReport (d : Date) : Date := d.addMonths 60

theorem codeOfConduct_report_spacing :
    nextCodeOfConductReport codeOfConductFirstReport = ⟨2038, 7, 17⟩ := by decide

theorem codeOfConductFirstReport_after_ready :
    codeOfConductReady < codeOfConductFirstReport := by decide

/-- Art. 30(5): annual reporting and monitoring of the code of conduct. -/
def codeOfConductAnnualReportRequired : Bool := true

theorem codeOfConduct_annual_report_required :
    codeOfConductAnnualReportRequired = true := rfl

/-- Art. 31(3): maximum expert delegation sizes. -/
def maxExpertsPerMemberState : Nat := 2

/-- Art. 31(3): the European Patent Office may appoint one expert. -/
def maxExpertsEpo : Nat := 1

/-- Art. 31(3): the Community Plant Variety Office may appoint one expert. -/
def maxExpertsCpvo : Nat := 1

/-- Art. 31(3): delegation limits for the expert group. -/
def art31DelegationValid (msExperts epoExperts cpvoExperts : Nat) : Bool :=
  msExperts ≤ 2 && epoExperts ≤ 1 && cpvoExperts ≤ 1

theorem art31_two_experts_per_member_state_ok :
    art31DelegationValid 2 1 1 = true := by decide

theorem art31_three_experts_per_member_state_refused :
    art31DelegationValid 3 1 1 = false := by decide

theorem art31_two_epo_experts_refused :
    art31DelegationValid 2 2 1 = false := by decide

/-- Art. 31(4): the six assessment topics. -/
inductive Art31AssessmentTopic where
  | innovationInPlantBreeding
  | breedersAccessAndExperimentation
  | farmersAccessAndFarmSavedSeed
  | litigationRiskAccidentalPresence
  | competitionAndMarketConcentration
  | transparencyAndLegalCertainty
  deriving DecidableEq, Repr

/-- Art. 31(4): the six assessment topics (a) to (f). -/
def art31AssessmentTopics : List Art31AssessmentTopic :=
  [.innovationInPlantBreeding, .breedersAccessAndExperimentation,
    .farmersAccessAndFarmSavedSeed, .litigationRiskAccidentalPresence,
    .competitionAndMarketConcentration, .transparencyAndLegalCertainty]

theorem art31AssessmentTopics_length : art31AssessmentTopics.length = 6 := rfl

theorem art31AssessmentTopics_complete (t : Art31AssessmentTopic) :
    t ∈ art31AssessmentTopics := by cases t <;> decide

/-- Art. 31(5): the first assessment one year after NGT products become available on the
    Union market. -/
def firstPatentAssessmentDate (availableOnUnionMarket : Date) : Date :=
  availableOnUnionMarket.addMonths 12

theorem first_assessment_after_availability (d : Date) (hd : d.Valid) :
    d ≤ firstPatentAssessmentDate d := by
  unfold firstPatentAssessmentDate
  exact Date.toDays_le_addMonths hd 12

/-- Adding a larger number of months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_ge m n with hlt | hge
  · omega
  · have e : m = n := by omega
    subst e
    omega

/-- Art. 31(11): where no follow-up measures are necessary, the assessment is repeated no
    sooner than four years after the publication of the first assessment. -/
def repeatPatentAssessmentEarliest (firstAssessmentPublication : Date) : Date :=
  firstAssessmentPublication.addMonths 48

/-- Art. 31(11): the repeat assessment is due no later than six years after publication. -/
def repeatPatentAssessmentLatest (firstAssessmentPublication : Date) : Date :=
  firstAssessmentPublication.addMonths 72

theorem repeat_assessment_window_ordered (d : Date) (hd : d.Valid) :
    repeatPatentAssessmentEarliest d ≤ repeatPatentAssessmentLatest d := by
  unfold repeatPatentAssessmentEarliest repeatPatentAssessmentLatest
  exact addMonths_le_addMonths hd (by decide : 48 ≤ 72)

theorem repeat_assessment_after_publication (d : Date) (hd : d.Valid) :
    d ≤ repeatPatentAssessmentEarliest d := by
  unfold repeatPatentAssessmentEarliest
  exact Date.toDays_le_addMonths hd 48

/-- Art. 31(10) and (11): follow-up where barriers exist; otherwise publication and a repeat
    assessment in the four-to-six-year window. -/
inductive Art31FollowUp where
  | legislativeProposals
  | repeatAssessment
  deriving DecidableEq, Repr

/-- Art. 31(10) and (11): follow-up consequence of the assessment. -/
def art31FollowUp (significantBarriers : Bool) : Art31FollowUp :=
  if significantBarriers then .legislativeProposals else .repeatAssessment

theorem art31_barriers_give_proposals :
    art31FollowUp true = .legislativeProposals := by decide

theorem art31_no_barriers_give_repeat :
    art31FollowUp false = .repeatAssessment := by decide

/-! ## Monitoring, reporting, evaluation and sustainability (Arts. 32 and 33) -/

/-- Art. 32(1): implementation report no sooner than three years after the first decision. -/
def firstImplementationReportEarliest (firstDecision : Date) : Date :=
  firstDecision.addMonths 36

/-- Art. 32(1): implementation report no later than seven years after the first decision. -/
def firstImplementationReportLatest (firstDecision : Date) : Date :=
  firstDecision.addMonths 84

theorem implementation_report_window_ordered (d : Date) (hd : d.Valid) :
    firstImplementationReportEarliest d ≤ firstImplementationReportLatest d := by
  unfold firstImplementationReportEarliest firstImplementationReportLatest
  exact addMonths_le_addMonths hd (by decide : 36 ≤ 84)

theorem implementation_report_after_first_decision (d : Date) (hd : d.Valid) :
    d ≤ firstImplementationReportEarliest d := by
  unfold firstImplementationReportEarliest
  exact Date.toDays_le_addMonths hd 36

/-- Art. 32(1): subsequent reports every five years. -/
def nextImplementationReport (report : Date) : Date := report.addMonths 60

theorem next_report_after_previous (d : Date) (hd : d.Valid) :
    d ≤ nextImplementationReport d := by
  unfold nextImplementationReport
  exact Date.toDays_le_addMonths hd 60

/-- Art. 32(3): evaluation no sooner than two years after the first report. -/
def evaluationEarliest (firstReport : Date) : Date := firstReport.addMonths 24

/-- Art. 32(3): evaluation no later than three years after the first report. -/
def evaluationLatest (firstReport : Date) : Date := firstReport.addMonths 36

theorem evaluation_window_ordered (d : Date) (hd : d.Valid) :
    evaluationEarliest d ≤ evaluationLatest d := by
  unfold evaluationEarliest evaluationLatest
  exact addMonths_le_addMonths hd (by decide : 24 ≤ 36)

theorem evaluation_after_first_report (d : Date) (hd : d.Valid) :
    d ≤ evaluationEarliest d := by
  unfold evaluationEarliest
  exact Date.toDays_le_addMonths hd 24

/-- Art. 32(1): the addressees of the implementation report. -/
inductive Art32Addressee where
  | europeanParliament
  | council
  | economicAndSocialCommittee
  | committeeOfTheRegions
  deriving DecidableEq, Repr

/-- Art. 32(1): the four addressees. -/
def art32Addressees : List Art32Addressee :=
  [.europeanParliament, .council, .economicAndSocialCommittee, .committeeOfTheRegions]

theorem art32Addressees_length : art32Addressees.length = 4 := rfl

theorem art32Addressees_complete (a : Art32Addressee) : a ∈ art32Addressees := by
  cases a <;> decide

/-- Art. 32(3): the specific organic-sector assessments in the evaluation. -/
inductive Art32OrganicAssessment where
  | organicSectorImpactOfRegulation
  | organicSectorImpactOfArt5_2
  | burdensOnOrganicOperators
  deriving DecidableEq, Repr

/-- Art. 32(3): the three organic-sector evaluation items. -/
def art32OrganicAssessments : List Art32OrganicAssessment :=
  [.organicSectorImpactOfRegulation, .organicSectorImpactOfArt5_2, .burdensOnOrganicOperators]

theorem art32OrganicAssessments_length : art32OrganicAssessments.length = 3 := rfl

theorem art32OrganicAssessments_complete (a : Art32OrganicAssessment) :
    a ∈ art32OrganicAssessments := by cases a <;> decide

/-- Art. 33(1): the two sustainability monitoring considerations. -/
inductive Art33Consideration where
  | impactsOfTraits
  | effectsOfCategory1ExclusionForAnnexIITraits
  deriving DecidableEq, Repr

/-- Art. 33(1): the two considerations. -/
def art33Considerations : List Art33Consideration :=
  [.impactsOfTraits, .effectsOfCategory1ExclusionForAnnexIITraits]

theorem art33Considerations_length : art33Considerations.length = 2 := rfl

theorem art33Considerations_complete (c : Art33Consideration) :
    c ∈ art33Considerations := by cases c <;> decide

/-- Art. 33(1): both sustainability monitoring considerations required. -/
def art33MonitoringComplete (impactsOfTraits exclusionEffects : Bool) : Bool :=
  impactsOfTraits && exclusionEffects

theorem art33_requires_both_considerations (h : Bool) :
    art33MonitoringComplete h false = false := by simp [art33MonitoringComplete]

/-- Art. 33(2): the sustainability outcome is included in the Art. 32(1) reports and the
    Art. 32(3) evaluation. -/
def art33OutcomeIncluded (inReports inEvaluation : Bool) : Bool :=
  inReports && inEvaluation

theorem art33_requires_inclusion_in_reports_and_evaluation (h : Bool) :
    art33OutcomeIncluded h false = false := by simp [art33OutcomeIncluded]

/-! ## Controls, references and administrative review (Arts. 34 to 36) -/

/-- Art. 34: measures required in the event of non-compliance with Art. 4. -/
inductive Art34Measure where
  | terminateReleaseOrPlacing
  | initiateRemedialAction
  | informPublic
  | informCommission
  | informOtherMemberStates
  deriving DecidableEq, Repr

/-- Art. 34: all five measures. -/
def art34Measures : List Art34Measure :=
  [.terminateReleaseOrPlacing, .initiateRemedialAction, .informPublic, .informCommission,
    .informOtherMemberStates]

theorem art34Measures_length : art34Measures.length = 5 := rfl

theorem art34Measures_complete (m : Art34Measure) : m ∈ art34Measures := by cases m <;> decide

/-- Art. 34: compliance controls and all required non-compliance measures. -/
def art34Complete (controlsOrganised : Bool) (measuresTaken : List Art34Measure) : Bool :=
  controlsOrganised && includesAll art34Measures measuresTaken

theorem art34_all_measures_present : art34Complete true art34Measures = true := by decide

/-- Art. 34: where Regulation (EU) 2017/625 applies, official controls follow it. -/
def officialControlsUnderReg2017_625 (applies : Bool) (followedReg2017_625 : Bool) : Bool :=
  !applies || followedReg2017_625

theorem official_controls_follow_2017_625 : officialControlsUnderReg2017_625 true true = true := by
  decide

/-- Art. 35: Directive 2001/18/EC Annexes II and III referred to in other Union legislation. -/
inductive Dir2001AnnexRef where
  | annexII
  | annexIII
  deriving DecidableEq, Repr

/-- Part of Annex III to Regulation (EU) 2026/1388. -/
inductive NGTAnnexIIIPart where
  | part1
  | part2
  | part3
  deriving DecidableEq, Repr

/-- Art. 35: both references are read as Parts 1 and 2 of Annex III to this Regulation. -/
def reReadDir2001Reference (_a : Dir2001AnnexRef) : List NGTAnnexIIIPart :=
  [.part1, .part2]

theorem reread_annexII : reReadDir2001Reference .annexII = [.part1, .part2] := rfl

theorem reread_annexIII : reReadDir2001Reference .annexIII = [.part1, .part2] := rfl

theorem reread_excludes_part3 (a : Dir2001AnnexRef) :
    NGTAnnexIIIPart.part3 ∉ reReadDir2001Reference a := by
  cases a <;> decide

/-- Art. 35: the re-reading applies with regard to category 2 NGT plants. -/
def reReadApplies : NGTClass -> Bool
  | .category1 => false
  | .category2 => true

theorem reread_applies_only_category2 :
    reReadApplies .category2 = true ∧ reReadApplies .category1 = false := by decide

/-- Art. 36: request for administrative review within two months of awareness. -/
def art36RequestDeadline (awareness : Date) : Date := awareness.addMonths 2

/-- Art. 36: Commission decision within two months of submission of the request. -/
def art36CommissionDecisionDeadline (submission : Date) : Date := submission.addMonths 2

theorem art36_request_deadline_after_awareness (d : Date) (hd : d.Valid) :
    d ≤ art36RequestDeadline d := by
  unfold art36RequestDeadline
  exact Date.toDays_le_addMonths hd 2

theorem art36_decision_deadline_after_submission (d : Date) (hd : d.Valid) :
    d ≤ art36CommissionDecisionDeadline d := by
  unfold art36CommissionDecisionDeadline
  exact Date.toDays_le_addMonths hd 2

theorem art36_timely_request_decision_after_awareness {awareness submission : Date}
    (hs : submission.Valid) (hsub : awareness ≤ submission) :
    awareness ≤ art36CommissionDecisionDeadline submission := by
  have h2 : submission ≤ art36CommissionDecisionDeadline submission :=
    art36_decision_deadline_after_submission submission hs
  exact Nat.le_trans hsub h2

/-- Art. 36: review may also be made on the Commission's own initiative. -/
def art36OwnInitiativeReviewAllowed : Bool := true

theorem art36_own_initiative_allowed : art36OwnInitiativeReviewAllowed = true := rfl

/-! ## Amendment of Regulation (EU) 2017/625 and entry into force (Arts. 37 and 38) -/

/-- Art. 37: the monitoring plans referred to in the amended provisions of Regulation (EU)
    2017/625 Art. 23(2)(a)(ii) and Art. 23(3)(b). -/
inductive MonitoringPlanSource where
  | dir2001Art13_2_e
  | reg1829Art5_5_b
  | reg1829Art17_5_b
  | reg2026Art14_1_h
  | reg2026Art20_3_b
  deriving DecidableEq, Repr

/-- Art. 37: the five monitoring plan sources in the replacement wording. -/
def art37MonitoringSources : List MonitoringPlanSource :=
  [.dir2001Art13_2_e, .reg1829Art5_5_b, .reg1829Art17_5_b, .reg2026Art14_1_h,
    .reg2026Art20_3_b]

theorem art37MonitoringSources_length : art37MonitoringSources.length = 5 := rfl

theorem art37MonitoringSources_complete (s : MonitoringPlanSource) :
    s ∈ art37MonitoringSources := by cases s <;> decide

theorem art37_includes_new_regulation_monitoring_plans :
    MonitoringPlanSource.reg2026Art14_1_h ∈ art37MonitoringSources ∧
      MonitoringPlanSource.reg2026Art20_3_b ∈ art37MonitoringSources := by decide

/-- Art. 37: both amended provisions of Regulation (EU) 2017/625 must be amended. -/
def art37AmendedProvisions (paragraph2PointAii paragraph3PointB : Bool) : Bool :=
  paragraph2PointAii && paragraph3PointB

theorem art37_requires_both_amendments (h : Bool) :
    art37AmendedProvisions h false = false := by simp [art37AmendedProvisions]

/-- Art. 38: binding in its entirety and directly applicable in all Member States. -/
def bindingInEntiretyAndDirectlyApplicable : Bool := true

theorem art38_binding_and_directly_applicable :
    bindingInEntiretyAndDirectlyApplicable = true := rfl

/-- Art. 38: general application order: entry into force 16 July 2026, application 17 July
    2028, early application of Arts. 29 to 31 on 16 July 2026. -/
theorem art38_dates_ordered :
    publication < entryIntoForce ∧ earlyApplicationDate < applicationDate ∧
      entryIntoForce = earlyApplicationDate := by decide

end EuLaw.Agriculture.NGTPlants
