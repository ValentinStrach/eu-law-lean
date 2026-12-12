import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2019/1024 on open data and the re-use of public sector information

Source: OJ L 172, 26.6.2019, p. 56, ELI <http://data.europa.eu/eli/dir/2019/1024/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32019L1024>, text retrieved from
CELLAR on 11 December 2026.

## Legal status at 11 December 2026

* In force, never amended: CELLAR records no amending act and no corrigendum; the version used is
  the original text `32019L1024`.
* Art. 20: entry into force on the twentieth day following publication (26 June 2019), i.e.
  16 July 2019, the date also named in Arts. 12(2), 12(5) and 15(2). Art. 17(1): transposition by
  17 July 2021. Art. 19: Directive 2003/98/EC repealed with effect from 17 July 2021.
* The list of specific high-value datasets under Art. 14(1) is laid down by a Commission
  implementing act (Implementing Regulation (EU) 2023/138, not read in this run): its entry into
  force is a parameter (`hvdActInForce`) of the Art. 14(5) exemption, not a constant.
* Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1): existing documents held by public sector bodies; by public undertakings in the four
  sectors of point (b) (Directive 2014/25/EU, public service operators under Reg 1370/2007, air
  carriers with public service obligations under Reg 1008/2008, Community shipowners under
  Reg 3577/92); research data under the conditions of Art. 10.
* Art. 1(2): twelve exclusions (a) to (l); third-party intellectual property rights (c) exclude
  a document even when it is research data (Art. 10(2): "without prejudice to point (c)").
  Libraries (including university libraries), museums and archives are within scope; other
  cultural establishments are not (point (j)). Points (k) and (l) keep research data of
  universities and research organisations in scope, but not documents of schools of secondary
  level and below.
* Art. 1(3) and C-336/23 (judgment of 21 November 2024, operative part read): a request for access
  to documents held by a public sector body does not fall within the scope of the Directive.
* Art. 2(3) and C-575/24 (judgment of 18 June 2026, operative part read): "public undertaking"
  covers an undertaking over which several public sector bodies may jointly exercise a dominant
  influence; the presumptions of points (a) to (c) apply to their joint holdings without
  examining whether they act in concert or have common interests.
* Art. 2(16): reasonable return on investment is a percentage of the overall charge, in addition
  to that needed to recover eligible costs, not exceeding 5 percentage points above the fixed
  interest rate of the ECB. Confirmed.
* Art. 3(2): documents in which libraries, museums or archives hold intellectual property rights,
  and documents held by public undertakings, are re-usable only where re-use is allowed.
* Art. 4(2): absent national time limits, 20 working days of receipt, extendable by a further
  20 working days for extensive or complex requests; the applicant must be notified of the
  extension within three weeks of the initial request. Confirmed. Art. 4(3): refusal on the
  ground of third-party IP names the rightsholder or licensor, except for libraries, museums and
  archives. Art. 4(4): reference to the means of redress. Art. 4(6): public undertakings,
  educational establishments, research performing and research funding organisations are exempt.
* Art. 5(5) and 5(6): dynamic data immediately after collection via suitable APIs and, where
  relevant, as a bulk download; if that is a disproportionate effort, within a time frame or with
  temporary technical restrictions not unduly impairing their potential. Art. 5(8): high-value
  datasets machine-readable, via APIs and, where relevant, as bulk download.
* Art. 6(1): free of charge, recovery of marginal costs allowed. Art. 6(2): exceptions for
  (a) bodies required to generate revenue, (b) libraries, museums and archives, (c) public
  undertakings. Art. 6(4): for (a) and (c), total income capped at the cost of collection,
  production, reproduction, dissemination and data storage, plus a reasonable return on
  investment, and anonymisation and confidentiality measures. Art. 6(5): for (b), also
  preservation and rights clearance. Art. 6(6): high-value datasets and research data free of
  charge for the user. Confirmed.
* Art. 11(2): a public sector body re-using its documents for commercial activities outside its
  public task pays the same charges as other users.
* Art. 12(1) and (2): no exclusive rights, unless necessary for a service in the public interest;
  the reason is reviewed at least every three years; arrangements established on or after
  16 July 2019 are published online at least two months before they take effect, with the
  transparent final terms also made public online.
* Art. 12(3): digitisation of cultural resources: exclusivity in general not exceeding 10 years;
  if longer, review "during the 11th year" and, if applicable, every seven years thereafter
  (the brief said "after 11 years": the text says during the 11th year); free copy for the body,
  re-usable at the end of exclusivity.
* Art. 12(4): arrangements restricting availability without an express exclusive right: published
  two months before effect, with separate publication of the final terms and three-year reviews.
* Art. 12(5): non-qualifying exclusive arrangements existing on 17 July 2013 (public sector
  bodies) end at the end of the contract and at the latest on 18 July 2043; those existing on
  16 July 2019 (public undertakings) at the latest on 17 July 2049.
* Art. 13 and Annex I: six thematic categories of high-value datasets.
* Art. 14(1): specific high-value datasets free of charge (subject to 14(3) to (5)), machine
  readable, via APIs, as bulk download where relevant. Art. 14(3): not free for public
  undertakings where it would distort competition; 14(4): not for libraries, museums and
  archives; 14(5): Member States may exempt revenue-generating bodies for no more than two years
  following entry into force of the implementing act. Confirmed.
* Art. 15(2): delegation for five years from 16 July 2019, tacitly extended; Art. 15(6):
  objection period of three months, extendable by three months.
* Art. 18(1): evaluation no sooner than 17 July 2025.

## Arithmetic

Amounts in euro cents, rates in basis points, dates with `EuLaw.Time.Date`. Working days use
`AccessToDocuments.addWorkingDays` (the day of receipt does not count, Reg 1182/71 Art. 3(1));
the three-week notice uses `Reg1182_71.periodEnd`.

## Assumptions

* Facts behind each legal qualification (public task, general interest, exposure to competition,
  disproportionate effort, distortion of competition, substantial budget impact) are Boolean
  inputs.
* Art. 2(16) is read literally: the return is a share of the overall charge, so income `I` and
  eligible costs `C` must satisfy `I - C <= r * I`, i.e. `I <= C / (1 - r)`, with `r` the ECB
  fixed rate plus 500 basis points; the cap is rounded down to the cent.
* Art. 6(4) and 6(5) cap the total income over the accounting period; the model compares one
  aggregate income figure with one aggregate cost figure.
* Art. 6(1): marginal-cost recovery is one input figure (reproduction, provision, dissemination,
  anonymisation and confidentiality at marginal cost); no return on investment is allowed on it.
* Art. 4(1): a national time limit for access requests, if any, is expressed in working days and
  replaces the Art. 4(2) default; the extension is valid only for an extensive or complex request
  notified within the three-week period.
* "At least two months before they come into effect" (Art. 12(2), 12(4)): publication date plus two
  calendar months (with end-of-month clipping) must not be after the date of effect.
* Art. 12(2) and 12(4): "reviewed every three years" means a review at the latest three calendar
  years after the grant or the previous review.
* Art. 12: the lawfulness test assesses an arrangement in operation on the given day. It checks
  final publication separately from notice given before the arrangement takes effect. In Art. 12(2)
  "such arrangements" refers to those established on or after 16 July 2019. For cultural resources,
  the review years are fixed to the term (11th, 18th, 25th, and so on). The window closes
  at the next anniversary or at the earlier end of the term. The interval between two actual
  review dates can therefore differ from seven years.
* Art. 14(5): the exemption runs up to and including the day two years after the day of entry into
  force of the implementing act (Reg 1182/71 Art. 3(2)(c)), without the Art. 3(4) extension.
* Holders of the kinds broadcaster, educational establishment and research organisation are
  treated as public sector bodies for point (a) of Art. 1(2); a private holder is within scope only
  for research data (Art. 1(1)(c)).
-/

namespace EuLaw.Digital.OpenData

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono
  addWorkingDays_isWorking addWorkingDays_mono_start)

/-! ## Timeline (Arts. 15, 17, 18, 19, 20) -/

/-- Art. 20: publication in OJ L 172 of 26 June 2019. -/
def publication : Date := ⟨2019, 6, 26⟩

/-- Art. 20: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 20: that is 16 July 2019, the date named in Arts. 12(2), 12(5) and 15(2). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 7, 16⟩ := by decide

/-- Art. 17(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2021, 7, 17⟩

/-- Art. 19: Directive 2003/98/EC is repealed with effect from 17 July 2021. -/
def repealOfDirective2003_98 : Date := ⟨2021, 7, 17⟩

/-- Art. 18(1): the Commission evaluation takes place no sooner than 17 July 2025. -/
def evaluationEarliest : Date := ⟨2025, 7, 17⟩

/-- Art. 18(1): whether an evaluation on date `d` is not premature. -/
def evaluationAllowed (d : Date) : Bool := decide (evaluationEarliest ≤ d)

/-- Art. 15(2): end of the `n`-th five-year period of the delegation of power (`n` from 1),
    counted from 16 July 2019; tacit extension for identical periods. -/
def delegationPeriodEnd (n : Nat) : Date := entryIntoForce.addMonths (60 * n)

/-- Art. 15(6): last day of the objection period, three months from notification, extended by
    three months at the initiative of the Parliament or the Council. -/
def objectionPeriodLastDay (notified : Date) (extended : Bool) : Nat :=
  Period.lastDay notified (.months (if extended then 6 else 3))

/-! ## Art. 2: public sector bodies and public undertakings -/

/-- Art. 2(2): the characteristics of a body governed by public law. -/
structure PublicLawBodyTest where
  /-- Art. 2(2)(a): established for needs in the general interest, not industrial or commercial. -/
  generalInterestNonCommercial : Bool
  /-- Art. 2(2)(b): legal personality. -/
  legalPersonality : Bool
  /-- Art. 2(2)(c), first case: financed for the most part by public authorities. -/
  mostlyPubliclyFinanced : Bool
  /-- Art. 2(2)(c), second case: management supervision by public authorities. -/
  managementSupervision : Bool
  /-- Art. 2(2)(c), third case: more than half of the board appointed by public authorities. -/
  boardMajorityAppointed : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): (a) and (b) and one of the three cases of (c). -/
def PublicLawBodyTest.qualifies (t : PublicLawBodyTest) : Bool :=
  t.generalInterestNonCommercial && t.legalPersonality &&
    (t.mostlyPubliclyFinanced || t.managementSupervision || t.boardMajorityAppointed)

/-- Art. 1(1)(b): the four kinds of activity that bring a public undertaking within scope. -/
inductive PUSector where
  /-- Art. 1(1)(b)(i): areas of Directive 2014/25/EU (water, energy, transport, postal). -/
  | utilities
  /-- Art. 1(1)(b)(ii): public service operator under Art. 2 of Reg 1370/2007. -/
  | publicTransportPSO
  /-- Art. 1(1)(b)(iii): air carrier with public service obligations, Art. 16 Reg 1008/2008. -/
  | airPSO
  /-- Art. 1(1)(b)(iv): Community shipowner with public service obligations, Art. 4
      Reg 3577/92. -/
  | maritimePSO
  deriving DecidableEq, Repr

/-- Art. 2(3): facts about an undertaking. Shares are those of every public sector body, held
    directly or indirectly, in basis points (C-575/24: joint holdings count). -/
structure UndertakingFacts where
  /-- Art. 1(1)(b): sector of activity, if one of the four. -/
  sector : Option PUSector
  /-- Art. 2(3)(a): subscribed capital held by each public sector body, basis points. -/
  capitalSharesBp : List Nat
  /-- Art. 2(3)(b): votes attaching to shares controlled by each public sector body. -/
  voteSharesBp : List Nat
  /-- Art. 2(3)(c): the public sector bodies, together, can appoint more than half of the
      administrative, management or supervisory body. -/
  appointBoardMajority : Bool
  /-- Art. 2(3), first sentence: dominant influence shown otherwise (ownership, financial
      participation, governing rules). -/
  otherDominantInfluence : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3)(a) to (c): presumption of dominant influence; "majority" means more than half.
    Following C-575/24 the holdings of all public sector bodies are added together, with no
    requirement that they act in concert. -/
def presumedDominantInfluence (u : UndertakingFacts) : Bool :=
  decide (u.capitalSharesBp.sum > 5000) || decide (u.voteSharesBp.sum > 5000) ||
    u.appointBoardMajority

/-- Art. 2(3): a public undertaking is active in an area of Art. 1(1)(b) and under the dominant
    influence of public sector bodies. -/
def isPublicUndertaking (u : UndertakingFacts) : Bool :=
  u.sector.isSome && (presumedDominantInfluence u || u.otherDominantInfluence)

/-- Art. 2(3) and C-575/24: two municipalities holding 30 % each jointly hold the majority, so
    dominant influence is presumed although neither has a majority on its own. -/
theorem joint_holding_presumed :
    presumedDominantInfluence ⟨some .publicTransportPSO, [3000, 3000], [3000, 3000], false, false⟩
      = true := by decide

/-- Art. 2(3)(a): exactly half of the capital and of the votes is not a majority. -/
theorem half_not_majority :
    presumedDominantInfluence ⟨some .utilities, [5000], [5000], false, false⟩ = false := by
  decide

/-- Art. 2(3): an additional public shareholder never removes the presumption. -/
theorem presumed_mono_capital (u : UndertakingFacts) (s : Nat)
    (h : presumedDominantInfluence u = true) :
    presumedDominantInfluence { u with capitalSharesBp := s :: u.capitalSharesBp } = true := by
  unfold presumedDominantInfluence at *
  simp only [Bool.or_eq_true, decide_eq_true_eq, List.sum_cons] at *
  rcases h with (h | h) | h
  · left; left
    exact decide_eq_true (by omega)
  · left; right; exact h
  · right; exact h

/-! ## Art. 1: scope -/

/-- Art. 1 and 6(2): kinds of holder of a document. -/
inductive HolderKind where
  /-- Art. 2(1): a public sector body not in another category below. -/
  | publicSectorBody
  /-- Art. 6(2)(a): a public sector body required to generate revenue to cover a substantial part
      of the costs of its public tasks. -/
  | revenueGeneratingBody
  /-- Art. 1(2)(j), 3(2), 6(2)(b): libraries (including university libraries), museums,
      archives. -/
  | libraryMuseumArchive
  /-- Art. 1(2)(j): other cultural establishments. -/
  | otherCulturalEstablishment
  /-- Art. 1(2)(i): public service broadcasters, their subsidiaries and bodies fulfilling a
      public service broadcasting remit. -/
  | publicServiceBroadcaster
  /-- Art. 1(2)(k): educational establishments of secondary level and below. -/
  | schoolSecondaryOrBelow
  /-- Art. 1(2)(k): other educational establishments (universities, Art. 2(4)). -/
  | otherEducational
  /-- Art. 1(2)(l): research performing and research funding organisations. -/
  | researchOrganisation
  /-- Art. 1(1)(b), 2(3): a public undertaking in one of the four sectors. -/
  | publicUndertaking (s : PUSector)
  /-- A holder that is neither a public sector body nor a public undertaking. -/
  | privateEntity
  deriving DecidableEq, Repr

/-- Art. 1(1)(b): whether the holder is a public undertaking. -/
def HolderKind.isPublicUndertaking : HolderKind → Bool
  | .publicUndertaking _ => true
  | _ => false

/-- Art. 1(1)(a), 2(1): whether the holder is a public sector body. -/
def HolderKind.isPublicSectorBody : HolderKind → Bool
  | .publicUndertaking _ | .privateEntity => false
  | _ => true

/-- Art. 1(2)(d) to (f) and (h): grounds of the national access regime. -/
inductive AccessGround where
  /-- Art. 1(2)(d)(i): national security, defence, public security. -/
  | security
  /-- Art. 1(2)(d)(ii): statistical confidentiality. -/
  | statisticalConfidentiality
  /-- Art. 1(2)(d)(iii): commercial confidentiality. -/
  | commercialConfidentiality
  /-- Art. 1(2)(e): sensitive critical infrastructure protection related information. -/
  | criticalInfrastructure
  /-- Art. 1(2)(h): protection of personal data. -/
  | personalData
  /-- Art. 1(2)(f): a particular interest must be proved. -/
  | particularInterest
  /-- Any other ground of the access regime. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2)(d) to (f) and (h), 1(3): access to the document under the national access regime. -/
inductive Access where
  /-- Accessible to everyone. -/
  | full
  /-- Excluded from access on a ground. -/
  | excluded (g : AccessGround)
  /-- Restricted on a ground. -/
  | restricted (g : AccessGround)
  deriving DecidableEq, Repr

/-- Art. 1: facts about a document (Art. 2(6)) relevant to scope. -/
structure Document where
  /-- Who holds it. -/
  holder : HolderKind
  /-- Art. 1(1), 1(7): an existing document (no duty to create one, Art. 5(3)). -/
  existing : Bool := true
  /-- Art. 2(9): research data. -/
  researchData : Bool := false
  /-- Art. 10(2): publicly funded. -/
  publiclyFunded : Bool := false
  /-- Art. 10(2): already made publicly available through an institutional or subject-based
      repository. -/
  inRepository : Bool := false
  /-- Art. 1(2)(a): supply outside the public task; for a public undertaking, Art. 1(2)(b)(i):
      produced outside the services in the general interest. -/
  outsideTask : Bool := false
  /-- Art. 1(2)(b)(ii): activity directly exposed to competition (Art. 34 Directive
      2014/25/EU). -/
  exposedToCompetition : Bool := false
  /-- Art. 1(2)(c): third parties hold intellectual property rights. -/
  thirdPartyIP : Bool := false
  /-- Art. 3(2): the library, museum or archive itself holds intellectual property rights. -/
  holderOwnsIP : Bool := false
  /-- Art. 1(2)(d) to (f), (h): status under the access regime. -/
  access : Access := .full
  /-- Art. 1(2)(h), second limb: parts with personal data whose re-use is by law incompatible
      with data protection law. -/
  personalDataReuseIncompatible : Bool := false
  /-- Art. 1(2)(g): a logo, crest or insignia. -/
  logoCrestInsignia : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1)(c) and 10(2): research data that are publicly funded and already publicly
    available through a repository. -/
def Document.isArt10ResearchData (d : Document) : Bool :=
  d.researchData && d.publiclyFunded && d.inRepository

/-- Art. 1(1): the document is of a kind the Directive covers. -/
def Document.inArt1_1 (d : Document) : Bool :=
  d.existing && (d.holder.isPublicSectorBody || d.holder.isPublicUndertaking ||
    d.isArt10ResearchData)

/-- Art. 1(2): the exclusions, one constructor per point. -/
inductive Exclusion where
  /-- Art. 1(2)(a): outside the public task. -/
  | outsidePublicTask
  /-- Art. 1(2)(b)(i): public undertaking, outside the services in the general interest. -/
  | outsideGeneralInterest
  /-- Art. 1(2)(b)(ii): public undertaking, activity directly exposed to competition. -/
  | exposedToCompetition
  /-- Art. 1(2)(c): third-party intellectual property rights. -/
  | thirdPartyIP
  /-- Art. 1(2)(d): excluded from access by the access regime. -/
  | accessExcluded
  /-- Art. 1(2)(e): critical infrastructure protection. -/
  | criticalInfrastructure
  /-- Art. 1(2)(f): access restricted by the access regime. -/
  | accessRestricted
  /-- Art. 1(2)(g): logos, crests and insignia. -/
  | logo
  /-- Art. 1(2)(h): personal data. -/
  | personalData
  /-- Art. 1(2)(i): public service broadcasting. -/
  | broadcaster
  /-- Art. 1(2)(j): cultural establishments other than libraries, museums and archives. -/
  | otherCultural
  /-- Art. 1(2)(k): educational establishments. -/
  | education
  /-- Art. 1(2)(l): research performing and research funding organisations. -/
  | researchOrganisation
  deriving DecidableEq, Repr

/-- Art. 1(2)(d), (e), (f) and (h): the exclusion triggered by the access status. -/
def accessExclusion : Access → List Exclusion
  | .full => []
  | .excluded .criticalInfrastructure | .restricted .criticalInfrastructure =>
      [.criticalInfrastructure]
  | .excluded .personalData | .restricted .personalData => [.personalData]
  | .excluded _ => [.accessExcluded]
  | .restricted _ => [.accessRestricted]

/-- Helper for Art. 1(2): one exclusion if the condition holds. -/
def ifEx (b : Bool) (e : Exclusion) : List Exclusion := if b then [e] else []

/-- Art. 1(2): every exclusion that applies to the document. -/
def exclusions (d : Document) : List Exclusion :=
  let rd := d.isArt10ResearchData
  ifEx (d.holder.isPublicSectorBody && d.outsideTask) .outsidePublicTask ++
  ifEx (d.holder.isPublicUndertaking && d.outsideTask) .outsideGeneralInterest ++
  ifEx (d.holder.isPublicUndertaking && d.exposedToCompetition) .exposedToCompetition ++
  ifEx d.thirdPartyIP .thirdPartyIP ++
  accessExclusion d.access ++
  ifEx d.logoCrestInsignia .logo ++
  ifEx d.personalDataReuseIncompatible .personalData ++
  ifEx (d.holder == .publicServiceBroadcaster) .broadcaster ++
  ifEx (d.holder == .otherCulturalEstablishment) .otherCultural ++
  ifEx (d.holder == .schoolSecondaryOrBelow || (d.holder == .otherEducational && !rd)) .education ++
  ifEx (d.holder == .researchOrganisation && !rd) .researchOrganisation

/-- Art. 1(1) and 1(2): the Directive applies to the document. -/
def inScope (d : Document) : Bool := d.inArt1_1 && (exclusions d).isEmpty

/-- Art. 1(3) and C-336/23: kinds of request addressed to a public sector body. -/
inductive Request where
  /-- A request for access to documents (national or Union access regime). -/
  | access
  /-- A request for re-use (Art. 2(11)). -/
  | reuse
  deriving DecidableEq, Repr

/-- Art. 1(3) and C-336/23: the Directive governs requests for re-use, not requests for access,
    which remain governed by the access regimes it builds on. -/
def governedByDirective : Request → Bool
  | .access => false
  | .reuse => true

/-- C-336/23 (operative part): a request for access to documents held by a public sector body
    does not fall within the scope of the Directive. -/
theorem access_request_outside_scope : governedByDirective .access = false := rfl

/-- Art. 1(2)(c) and 10(2): third-party intellectual property rights exclude a document, even
    research data meeting the Art. 10 conditions. -/
theorem thirdPartyIP_excluded (d : Document) (h : d.thirdPartyIP = true) : inScope d = false := by
  simp [inScope, exclusions, ifEx, h]

/-- Art. 1(2)(l): publicly funded research data already in a repository are not excluded by the
    research-organisation exclusion. -/
theorem art10_research_data_not_l (d : Document) (h : d.isArt10ResearchData = true) :
    Exclusion.researchOrganisation ∉ exclusions d := by
  simp [exclusions, ifEx, h, accessExclusion]
  cases d.access with
  | full => simp
  | excluded g => cases g <;> simp
  | restricted g => cases g <;> simp

/-- Art. 1(2)(k): documents of a school of secondary level or below are excluded, even research
    data (counterexample to "research data are always in scope"). -/
theorem school_excluded (d : Document) (h : d.holder = .schoolSecondaryOrBelow) :
    inScope d = false := by
  simp [inScope, exclusions, ifEx, h]

/-- Art. 1(1)(c): a private holder's research data that are publicly funded and in a repository
    are within scope (non-vacuity witness). -/
theorem private_research_data_in_scope :
    inScope { holder := .privateEntity, researchData := true, publiclyFunded := true,
              inRepository := true } = true := by decide

/-- Art. 1(1): a private holder's other documents are outside scope. -/
theorem private_document_outside :
    inScope { holder := .privateEntity } = false := by decide

/-! ## Art. 3: general principle -/

/-- Art. 3(1), 3(2) and 10(2): re-use must be allowed (and not merely follow Chapters III and IV
    where it is allowed). Documents of public undertakings and documents in which libraries,
    museums or archives hold IP rights are re-usable only where re-use is allowed. -/
def reuseMandatory (d : Document) : Bool :=
  inScope d && (d.isArt10ResearchData ||
    (!d.holder.isPublicUndertaking && !(d.holder == .libraryMuseumArchive && d.holderOwnsIP)))

/-- Art. 3(2): re-use of a public undertaking's document (other than research data) is
    optional. -/
theorem publicUndertaking_optional (d : Document) (s : PUSector) (h : d.holder = .publicUndertaking s)
    (hr : d.isArt10ResearchData = false) : reuseMandatory d = false := by
  simp [reuseMandatory, h, hr, HolderKind.isPublicUndertaking]

/-- Art. 3(1): re-use is mandatory only for documents within scope. -/
theorem mandatory_inScope (d : Document) (h : reuseMandatory d = true) : inScope d = true := by
  simp only [reuseMandatory, Bool.and_eq_true] at h
  exact h.1

/-! ## Art. 4: processing of requests -/

/-- Art. 4(6): Art. 4 does not bind public undertakings, educational establishments, research
    performing and research funding organisations (nor private holders, which Art. 4 does not
    address). -/
def art4Applies : HolderKind → Bool
  | .publicUndertaking _ | .schoolSecondaryOrBelow | .otherEducational | .researchOrganisation
  | .privateEntity => false
  | _ => true

/-- Art. 4(2): the decision deadline (day number): 20 working days of receipt, or 40 if
    validly extended. Art. 4(1): a national time limit in working days replaces it. -/
def decisionDeadline (hol : List Date) (received : Date) (nationalLimit : Option Nat)
    (extended : Bool) : Nat :=
  match nationalLimit with
  | some n => addWorkingDays hol received.toDays n
  | none => addWorkingDays hol received.toDays (if extended then 40 else 20)

/-- Art. 4(2), third sentence: last day for notifying the extension, three weeks from the
    initial request (Reg 1182/71). -/
def extensionNoticeDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 3)

/-- Art. 4: how a request was handled. -/
structure Handling where
  /-- Art. 4(2): date of receipt. -/
  received : Date
  /-- Art. 4(2): extensive or complex request. -/
  extensiveOrComplex : Bool
  /-- Art. 4(2): date the extension and its reasons were notified, if they were. -/
  extensionNotified : Option Date
  /-- Art. 4(1), 4(2): date the documents were delivered or the licence offer finalised, or the
      refusal communicated. -/
  decided : Date
  deriving DecidableEq, Repr

/-- Art. 4(2): the extension is valid for an extensive or complex request notified in time. -/
def extensionValid (hol : List Date) (h : Handling) : Bool :=
  h.extensiveOrComplex &&
    match h.extensionNotified with
    | some n => decide (n.toDays ≤ extensionNoticeDeadline hol h.received)
    | none => false

/-- Art. 4(1), 4(2): the request was processed in time. -/
def timely (hol : List Date) (nationalLimit : Option Nat) (h : Handling) : Bool :=
  decide (h.decided.toDays ≤
    decisionDeadline hol h.received nationalLimit (extensionValid hol h))

/-- Art. 4(2): an extension never shortens the period. -/
theorem extension_later (hol : List Date) (r : Date) :
    decisionDeadline hol r none false ≤ decisionDeadline hol r none true := by
  simp only [decisionDeadline, Bool.false_eq_true, ↓reduceIte]
  exact addWorkingDays_mono hol _ (by decide)

/-- Art. 4(2): 20 working days take at least 20 calendar days after receipt. -/
theorem base_after_twenty_days (hol : List Date) (r : Date) :
    r.toDays + 20 ≤ decisionDeadline hol r none false := by
  simp only [decisionDeadline, Bool.false_eq_true, ↓reduceIte]
  exact le_addWorkingDays hol _ 20

/-- Helper for Art. 4(2): the next working day from `n` is no later than any working day `x`
    from `n` on. -/
theorem nextWorkingDay_le_of_working (hol : List Date) {n x : Nat} (h1 : n ≤ x)
    (h2 : isWorkingDay hol x = true) : nextWorkingDay hol n ≤ x := by
  apply Nat.le_of_not_lt
  intro hlt
  have := nextWorkingDay_min hol h1 hlt
  rw [h2] at this
  exact Bool.noConfusion this

/-- Art. 4(2): the three-week notice deadline falls before the extended 40-working-day
    deadline, so a timely notice is always possible. -/
theorem notice_before_extended (hol : List Date) (r : Date) :
    extensionNoticeDeadline hol r ≤ decisionDeadline hol r none true := by
  simp only [extensionNoticeDeadline, decisionDeadline, ↓reduceIte, periodEnd,
    Period.twoDaysOrMore, Period.lastDay]
  have hw : isWorkingDay hol (addWorkingDays hol r.toDays 40) = true :=
    addWorkingDays_isWorking hol r.toDays 39
  have hl := le_addWorkingDays hol r.toDays 40
  have h1 : nextWorkingDay hol (r.toDays + 7 * 3) ≤ addWorkingDays hol r.toDays 40 :=
    nextWorkingDay_le_of_working hol (by omega) hw
  have h2 : secondWorkingDay hol r ≤ addWorkingDays hol r.toDays 40 :=
    addWorkingDays_mono hol r.toDays (k₁ := 2) (by decide)
  simp only [show (3 ≥ 1) = True from by decide, decide_true, ↓reduceIte]
  exact Nat.max_le.2 ⟨h1, h2⟩

/-- Art. 4(2): a decision delivered earlier remains timely. -/
theorem timely_earlier (hol : List Date) (nl : Option Nat) (h : Handling) (d : Date)
    (hd : d.toDays ≤ h.decided.toDays) (ht : timely hol nl h = true) :
    timely hol nl { h with decided := d } = true := by
  unfold timely at *
  have he : extensionValid hol { h with decided := d } = extensionValid hol h := rfl
  rw [he]
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans hd ht

/-- Art. 4(3), 4(4): content of a decision. -/
structure Decision where
  /-- Art. 4(3): the exclusion relied on for a refusal, if the decision is negative. -/
  refusalGround : Option Exclusion
  /-- Art. 4(3): grounds for refusal communicated. -/
  statesGrounds : Bool
  /-- Art. 4(3): reference to the rightsholder or licensor. -/
  namesRightsholder : Bool
  /-- Art. 4(4): reference to the means of redress. -/
  mentionsRedress : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3), second and third sentences: a refusal for third-party IP must name the
    rightsholder or licensor, except for libraries, museums and archives. -/
def mustNameRightsholder (holder : HolderKind) (g : Exclusion) : Bool :=
  g == .thirdPartyIP && holder != .libraryMuseumArchive

/-- Art. 4(3) and 4(4): the decision has the required content. -/
def decisionCompliant (holder : HolderKind) (dec : Decision) : Bool :=
  dec.mentionsRedress &&
    match dec.refusalGround with
    | none => true
    | some g => dec.statesGrounds && (!mustNameRightsholder holder g || dec.namesRightsholder)

/-- Art. 4(3): a museum may refuse on third-party IP without naming the rightsholder. -/
theorem museum_need_not_name :
    decisionCompliant .libraryMuseumArchive ⟨some .thirdPartyIP, true, false, true⟩ = true := by
  decide

/-! ## Art. 5: formats and dynamic data -/

/-- Art. 5(5), 5(6): how dynamic data (Art. 2(8)) are made available. -/
structure DynamicRelease where
  /-- Art. 5(5): via suitable APIs. -/
  viaAPI : Bool
  /-- Art. 5(5): bulk download where relevant. -/
  bulkDownload : Bool
  /-- Art. 5(5): whether a bulk download is relevant. -/
  bulkRelevant : Bool
  /-- Delay after collection, in minutes (0 = immediately). -/
  delayMinutes : Nat
  /-- Art. 5(6): immediate release would exceed financial and technical capacities. -/
  disproportionate : Bool
  /-- Art. 5(6): the delay or temporary technical restriction unduly impairs the exploitation
      of their economic and social potential. -/
  undulyImpairs : Bool
  deriving DecidableEq, Repr

/-- Art. 5(5) and 5(6): dynamic data release is compliant. -/
def dynamicCompliant (r : DynamicRelease) : Bool :=
  (r.viaAPI && (r.bulkDownload || !r.bulkRelevant) && r.delayMinutes == 0) ||
    (r.disproportionate && !r.undulyImpairs)

/-- Art. 5(6): a delay is never compliant without disproportionate effort. -/
theorem delay_needs_disproportion (r : DynamicRelease) (h : r.delayMinutes ≠ 0)
    (hd : r.disproportionate = false) : dynamicCompliant r = false := by
  simp [dynamicCompliant, hd, h]

/-- Art. 5(8) and 14(1)(b) to (d): release format of a high-value dataset. -/
def hvdFormatCompliant (machineReadable viaAPI bulkDownload bulkRelevant : Bool) : Bool :=
  machineReadable && viaAPI && (bulkDownload || !bulkRelevant)

/-! ## Art. 6: charging -/

/-- Art. 6(6), 14: kind of document for charging. -/
inductive DatasetKind where
  /-- Any other document. -/
  | ordinary
  /-- Art. 14(1): a specific high-value dataset. -/
  | highValue
  /-- Art. 1(1)(c), 10(2): research data. -/
  | research
  deriving DecidableEq, Repr

/-- Art. 6: the charging ceiling that applies. -/
inductive ChargeCeiling where
  /-- Art. 6(1) first subparagraph, 6(6): free of charge. -/
  | free
  /-- Art. 6(1) second subparagraph: marginal costs. -/
  | marginal
  /-- Art. 6(4): cost recovery plus reasonable return on investment. -/
  | costRecovery
  /-- Art. 6(5): cost recovery including preservation and rights clearance, plus return. -/
  | costRecoveryCultural
  deriving DecidableEq, Repr

/-- Art. 6 and 14(3) to (5): facts for the charging regime. -/
structure ChargeContext where
  /-- Holder of the document. -/
  holder : HolderKind
  /-- Kind of document. -/
  kind : DatasetKind
  /-- Art. 14(3): free availability would distort competition (public undertakings). -/
  distortsCompetition : Bool := false
  /-- Art. 14(5): the Member State exempted the body and the exemption is still running
      (see `budgetExemptionAvailable`). -/
  budgetExemption : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1), 6(2), 6(6) and 14(1)(a), 14(3) to (5): the ceiling that applies. -/
def ceiling (c : ChargeContext) : ChargeCeiling :=
  match c.kind with
  | .research => .free
  | .highValue =>
    match c.holder with
    | .libraryMuseumArchive => .costRecoveryCultural
    | .publicUndertaking _ => if c.distortsCompetition then .costRecovery else .free
    | .revenueGeneratingBody => if c.budgetExemption then .costRecovery else .free
    | _ => .free
  | .ordinary =>
    match c.holder with
    | .libraryMuseumArchive => .costRecoveryCultural
    | .publicUndertaking _ => .costRecovery
    | .revenueGeneratingBody => .costRecovery
    | _ => .marginal

/-- Art. 6(6)(b): research data are free of charge for the user, whoever holds them. -/
theorem research_free (h : HolderKind) (d e : Bool) : ceiling ⟨h, .research, d, e⟩ = .free := rfl

/-- Art. 6(6)(a) and 14(1)(a): a high-value dataset of an ordinary public sector body is free. -/
theorem hvd_free (d e : Bool) : ceiling ⟨.publicSectorBody, .highValue, d, e⟩ = .free := rfl

/-- Art. 14(4): counterexample to "high-value datasets are always free": a museum may charge. -/
theorem hvd_museum_not_free : ceiling ⟨.libraryMuseumArchive, .highValue, false, false⟩ ≠ .free := by
  decide

/-- Art. 6 and 14: high-value datasets are never charged above the ordinary ceiling of the same
    holder (they are either free or under the same regime). -/
theorem hvd_ceiling_free_or_same (h : HolderKind) (d e : Bool) :
    ceiling ⟨h, .highValue, d, e⟩ = .free ∨
      ceiling ⟨h, .highValue, d, e⟩ = ceiling ⟨h, .ordinary, d, e⟩ := by
  cases h <;> cases d <;> cases e <;> first | (left; rfl) | (right; rfl)

/-- Art. 6(4), 6(5): eligible costs over the accounting period, in cents. -/
structure Costs where
  /-- Art. 6(1): marginal costs of reproduction, provision, dissemination, anonymisation and
      protection of commercially confidential information. -/
  marginal : Nat
  /-- Art. 6(4): collection. -/
  collection : Nat
  /-- Art. 6(4): production. -/
  production : Nat
  /-- Art. 6(4): reproduction. -/
  reproduction : Nat
  /-- Art. 6(4): dissemination. -/
  dissemination : Nat
  /-- Art. 6(4): data storage. -/
  storage : Nat
  /-- Art. 6(4): anonymisation of personal data. -/
  anonymisation : Nat
  /-- Art. 6(4): measures to protect commercially confidential information. -/
  confidentiality : Nat
  /-- Art. 6(5): preservation (libraries, museums, archives only). -/
  preservation : Nat
  /-- Art. 6(5): rights clearance (libraries, museums, archives only). -/
  rightsClearance : Nat
  deriving DecidableEq, Repr

/-- Art. 6(4): eligible cost base for revenue-generating bodies and public undertakings. -/
def Costs.base (c : Costs) : Nat :=
  c.collection + c.production + c.reproduction + c.dissemination + c.storage +
    c.anonymisation + c.confidentiality

/-- Art. 6(5): eligible cost base for libraries, museums and archives. -/
def Costs.culturalBase (c : Costs) : Nat := c.base + c.preservation + c.rightsClearance

/-- Art. 2(16): maximum rate of return, the ECB fixed interest rate plus 5 percentage points,
    in basis points. -/
def roiCapBp (ecbBp : Nat) : Nat := ecbBp + 500

/-- Art. 2(16), 6(4), 6(5): highest total income for a cost base when the return is at most
    `rateBp` of the overall charge, rounded down: `base / (1 - rate)`. -/
def incomeCap (base rateBp : Nat) : Nat := base * 10000 / (10000 - rateBp)

/-- Art. 2(16): the cap is exactly the condition "income minus costs is at most the rate times
    the income". -/
theorem incomeCap_iff {base r i : Nat} (h : r < 10000) :
    i ≤ incomeCap base r ↔ i * (10000 - r) ≤ base * 10000 :=
  Nat.le_div_iff_mul_le (by omega)

/-- Art. 6(4): the cap always lets the body recover its eligible costs. -/
theorem base_le_incomeCap (base r : Nat) (h : r < 10000) : base ≤ incomeCap base r :=
  (incomeCap_iff h).2 (Nat.mul_le_mul_left base (Nat.sub_le 10000 r))

/-- Art. 2(16): with no return, the cap is the cost base. -/
theorem incomeCap_zero (base : Nat) : incomeCap base 0 = base := by
  unfold incomeCap
  exact Nat.mul_div_cancel base (by decide)

/-- Art. 2(16): a higher ECB rate never lowers the cap. -/
theorem incomeCap_mono_rate (base : Nat) {r₁ r₂ : Nat} (h₁ : r₁ ≤ r₂) (h₂ : r₂ < 10000) :
    incomeCap base r₁ ≤ incomeCap base r₂ := by
  rw [incomeCap_iff h₂]
  have hm : incomeCap base r₁ * (10000 - r₂) ≤ incomeCap base r₁ * (10000 - r₁) :=
    Nat.mul_le_mul_left _ (by omega)
  exact Nat.le_trans hm (Nat.div_mul_le_self (base * 10000) (10000 - r₁))

/-- Art. 6(4), 6(5): higher eligible costs never lower the cap. -/
theorem incomeCap_mono_base {b₁ b₂ : Nat} (r : Nat) (h : b₁ ≤ b₂) :
    incomeCap b₁ r ≤ incomeCap b₂ r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 10000 h)

/-- Art. 6: the highest lawful total income over the accounting period, in cents, given the ECB
    fixed rate in basis points. -/
def maxIncome (ceil : ChargeCeiling) (c : Costs) (ecbBp : Nat) : Nat :=
  match ceil with
  | .free => 0
  | .marginal => c.marginal
  | .costRecovery => incomeCap c.base (roiCapBp ecbBp)
  | .costRecoveryCultural => incomeCap c.culturalBase (roiCapBp ecbBp)

/-- Art. 6: the total income respects the ceiling. -/
def incomeLawful (ctx : ChargeContext) (c : Costs) (ecbBp income : Nat) : Bool :=
  decide (income ≤ maxIncome (ceiling ctx) c ecbBp)

/-- Art. 6(5): libraries, museums and archives may recover at least what Art. 6(4) allows. -/
theorem cultural_ge_costRecovery (c : Costs) (ecbBp : Nat) :
    maxIncome .costRecovery c ecbBp ≤ maxIncome .costRecoveryCultural c ecbBp := by
  simp only [maxIncome, Costs.culturalBase]
  exact incomeCap_mono_base _ (by omega)

/-- Art. 6(4): cost recovery covers at least the eligible costs (for any ECB rate below
    95 %). -/
theorem costRecovery_covers (c : Costs) (ecbBp : Nat) (h : ecbBp < 9500) :
    c.base ≤ maxIncome .costRecovery c ecbBp :=
  base_le_incomeCap _ _ (by unfold roiCapBp; omega)

/-- Art. 6(6): nothing may be charged for research data. -/
theorem research_income_zero (h : HolderKind) (c : Costs) (ecbBp income : Nat)
    (hl : incomeLawful ⟨h, .research, false, false⟩ c ecbBp income = true) : income = 0 := by
  simp [incomeLawful, ceiling, maxIncome] at hl
  exact hl

/-! ## Art. 11: non-discrimination -/

/-- Art. 11(2): a public sector body re-using its own documents for commercial activities outside
    its public task is charged as other users are. Art. 11(1): conditions are non-discriminatory
    for comparable categories of re-use (an input). -/
def nonDiscriminatory (comparableConditionsEqual : Bool) (ownCharge othersCharge : Nat) : Bool :=
  comparableConditionsEqual && ownCharge == othersCharge

/-! ## Art. 12: exclusive arrangements -/

/-- Art. 12: the basis of an arrangement. -/
inductive ArrangementKind where
  /-- Art. 12(1): an exclusive right with no justification. -/
  | plainExclusive
  /-- Art. 12(2): an exclusive right necessary for a service in the public interest. -/
  | publicInterestService
  /-- Art. 12(3): an exclusive right for the digitisation of cultural resources. -/
  | digitisation
  /-- Art. 12(4): no express exclusive right, but restricted availability is aimed at or
      reasonably expected. -/
  | restrictive
  deriving DecidableEq, Repr

/-- Art. 12: an arrangement between a holder and a third party. -/
structure Arrangement where
  /-- Kind of arrangement. -/
  kind : ArrangementKind
  /-- Art. 12(2): date established. -/
  established : Date
  /-- Art. 12(2), (4): public online notice before effect. For Art. 12(3), this is the
      date the digitisation arrangement itself was made public online. -/
  publishedOnline : Option Date
  /-- Art. 12(2), 12(4): date it takes effect. -/
  takesEffect : Date
  /-- Art. 12(2), 12(4): date of grant or of the last review. -/
  lastReview : Date
  /-- Art. 12(3): duration of exclusivity in years. -/
  durationYears : Nat := 0
  /-- Art. 12(3): finding that all reviews already due were held in time, when no dated
      review history is supplied. -/
  digitisationReviewsHeld : Bool := true
  /-- Art. 12(3): free copy of the digitised resources for the body, re-usable at the end. -/
  freeCopy : Bool := true
  /-- Art. 12(2), (4): when the final terms were made publicly available online. -/
  finalTermsOnlineOn : Option Date := none
  /-- Art. 12(3): when the cultural digitisation arrangement was made public offline. -/
  madePublicOfflineOn : Option Date := none
  /-- Art. 12(2) to (4): the final terms or the cultural arrangement are transparent. -/
  transparent : Bool := true
  /-- Art. 12(3): actual dates of reviews, when known. A supplied history takes precedence
      over the aggregate finding in `digitisationReviewsHeld`. -/
  digitisationReviewDates : Option (List Date) := none
  /-- Art. 12(3), recital 49: the circumstances justify departing from the general ten-year
      limit. This finding concerns the length of exclusivity (for example the time needed
      to recover the investment), independently of the dates of the reviews. -/
  longerDigitisationPeriodJustified : Bool := false
  /-- Art. 12(3): first date outside exclusivity. Supply for a term with a fractional year;
      absent an exact date, use the whole-year duration from the date of effect. -/
  digitisationEndExclusive : Option Date := none
  /-- Art. 12(4), recital 50: the essential aspects of the final restrictive arrangement
      were published online with undue delay after conclusion. The appropriate interval
      depends on the circumstances. -/
  finalPublicationUndulyDelayed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(2), 12(4): published online at least two months before taking effect. -/
def publishedInTime (a : Arrangement) : Bool :=
  match a.publishedOnline with
  | some p => decide (p.addMonths 2 ≤ a.takesEffect)
  | none => false

/-- Art. 12(2), 12(4): the review is due at the latest three years after the grant or the last
    review. -/
def reviewDue (a : Arrangement) : Date := a.lastReview.addMonths 36

/-- Art. 12(3): year `n` of exclusivity (from 1) is a review year: the 11th and every seventh
    year thereafter, if the exclusivity lasts longer than 10 years. -/
def isDigitisationReviewYear (durationYears n : Nat) : Bool :=
  decide (10 < durationYears ∧ 11 ≤ n ∧ n ≤ durationYears ∧ (n - 11) % 7 = 0)

/-- Art. 12(3): the window of the `k`-th review (from 0): during year `11 + 7k` of exclusivity,
    from the start of that year to its end. -/
def digitisationReviewWindow (start : Date) (k : Nat) : Date × Date :=
  (start.addMonths (12 * (10 + 7 * k)), start.addMonths (12 * (11 + 7 * k)))

/-- Art. 12(3): first day outside cultural exclusivity, using the contract's end date
    when supplied. -/
def Arrangement.digitisationEnd (a : Arrangement) : Date :=
  a.digitisationEndExclusive.getD (a.takesEffect.addMonths (12 * a.durationYears))

/-- Art. 12(3): a missing review is a breach once its review window has elapsed.
    With a dated history, each elapsed window must contain its own review. The right may
    end during a review year, in which case only the part before expiry is available. -/
def digitisationReviewsCurrent (a : Arrangement) (asOf : Date) : Bool :=
  let expiry := a.digitisationEnd
  if expiry ≤ a.takesEffect.addMonths 120 then true
  else
    let calendarYears := expiry.year - a.takesEffect.year
    -- Include a final review year even if only its first day is within the term.
    let reviewCount := 1 + (calendarYears - 10) / 7
    (List.range reviewCount).all fun k =>
      let (startDay, endDay) := digitisationReviewWindow a.takesEffect k
      let close := min endDay.toDays expiry.toDays
      decide (expiry ≤ startDay ∨ asOf.toDays < close) || match a.digitisationReviewDates with
        | none => a.digitisationReviewsHeld
        | some dates => dates.any fun d => decide (startDay ≤ d ∧ d.toDays < close)

/-- Art. 12(1) to (4): compliance of an arrangement in operation on `asOf`. The transitional
    end dates for otherwise non-qualifying arrangements are treated separately under Art. 12(5). -/
def arrangementLawful (a : Arrangement) (asOf : Date) : Bool :=
  let publicBy := fun (published : Option Date) => published.any (fun d => decide (d ≤ asOf))
  let onlineTerms := a.transparent && publicBy a.finalTermsOnlineOn
  match a.kind with
  | .plainExclusive => false
  | .publicInterestService =>
      (decide (a.established < entryIntoForce) || (publishedInTime a && onlineTerms)) &&
        decide (asOf ≤ reviewDue a)
  | .digitisation =>
      (publicBy a.publishedOnline || publicBy a.madePublicOfflineOn) && a.transparent &&
        a.freeCopy && (decide (a.digitisationEnd ≤ a.takesEffect.addMonths 120) ||
          a.longerDigitisationPeriodJustified) && digitisationReviewsCurrent a asOf
  | .restrictive => publishedInTime a && onlineTerms && !a.finalPublicationUndulyDelayed &&
      decide (asOf ≤ reviewDue a)

/-- Art. 12(4): advance online notice alone cannot meet the duty to publish the final terms. -/
theorem restrictive_requires_final_publication (a : Arrangement) (asOf : Date)
    (h : a.kind = .restrictive) (missing : a.finalTermsOnlineOn = none) :
    arrangementLawful a asOf = false := by
  simp [arrangementLawful, h, missing]

/-- Art. 12(1): a plain exclusive right is never lawful. -/
theorem plainExclusive_unlawful (a : Arrangement) (asOf : Date) (h : a.kind = .plainExclusive) :
    arrangementLawful a asOf = false := by
  simp [arrangementLawful, h]

/-- Art. 12(3): no review is required for exclusivity of 10 years or less. -/
theorem no_review_within_ten (d n : Nat) (h : d ≤ 10) : isDigitisationReviewYear d n = false := by
  simp [isDigitisationReviewYear]; omega

/-- Art. 12(3): the first review year is the 11th. -/
theorem first_review_eleventh (d n : Nat) (h : isDigitisationReviewYear d n = true) : 11 ≤ n := by
  simp [isDigitisationReviewYear] at h; omega

/-- Art. 12(3): review years recur every seven years while the exclusivity lasts. -/
theorem review_every_seven (d n : Nat) (h : isDigitisationReviewYear d n = true)
    (hd : n + 7 ≤ d) : isDigitisationReviewYear d (n + 7) = true := by
  simp [isDigitisationReviewYear] at *; omega

/-- Art. 12(2), 12(4): a review held later than the due date makes the arrangement unlawful
    afterwards. -/
theorem overdue_unlawful (a : Arrangement) (asOf : Date) (h : a.kind = .publicInterestService)
    (ho : reviewDue a < asOf) : arrangementLawful a asOf = false := by
  have : ¬ (asOf ≤ reviewDue a) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le ho h')
  simp [arrangementLawful, h, this]

/-- Art. 12(5): holders of legacy exclusive arrangements. -/
inductive LegacyHolder where
  /-- Art. 12(5), first subparagraph. -/
  | publicSectorBody
  /-- Art. 12(5), second subparagraph. -/
  | publicUndertaking
  deriving DecidableEq, Repr

/-- Art. 12(5): date on which the arrangement must have existed. -/
def legacyExistedOn : LegacyHolder → Date
  | .publicSectorBody => ⟨2013, 7, 17⟩
  | .publicUndertaking => ⟨2019, 7, 16⟩

/-- Art. 12(5): latest termination date. -/
def legacyLongStop : LegacyHolder → Date
  | .publicSectorBody => ⟨2043, 7, 18⟩
  | .publicUndertaking => ⟨2049, 7, 17⟩

/-- Art. 12(5): termination at the end of the contract and at the latest on the long-stop date. -/
def legacyTermination (h : LegacyHolder) (contractEnd : Date) : Date :=
  if contractEnd ≤ legacyLongStop h then contractEnd else legacyLongStop h

/-- Art. 12(5): a legacy arrangement never runs beyond the long-stop date. -/
theorem legacyTermination_le (h : LegacyHolder) (e : Date) :
    legacyTermination h e ≤ legacyLongStop h := by
  unfold legacyTermination
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 12(5): a legacy arrangement never runs beyond the end of its contract. -/
theorem legacyTermination_le_contract (h : LegacyHolder) (e : Date) :
    legacyTermination h e ≤ e := by
  unfold legacyTermination
  split
  · exact Nat.le_refl _
  · rename_i hn
    exact Nat.le_of_lt (Nat.lt_of_not_le hn)

/-! ## Arts. 13 and 14: high-value datasets -/

/-- Art. 13(1) and Annex I: thematic categories of high-value datasets. -/
inductive HVDCategory where
  /-- Annex I, point 1. -/
  | geospatial
  /-- Annex I, point 2. -/
  | earthObservationEnvironment
  /-- Annex I, point 3. -/
  | meteorological
  /-- Annex I, point 4. -/
  | statistics
  /-- Annex I, point 5. -/
  | companies
  /-- Annex I, point 6. -/
  | mobility
  deriving DecidableEq, Repr

/-- Art. 13(1), Annex I: the list (extendable by delegated act, Art. 13(2)). -/
def annexI : List HVDCategory :=
  [.geospatial, .earthObservationEnvironment, .meteorological, .statistics, .companies, .mobility]

/-- Annex I: six categories, each listed once. -/
theorem annexI_complete (c : HVDCategory) : c ∈ annexI ∧ annexI.length = 6 := by
  cases c <;> decide

/-- Art. 14(5): last day of the exemption, two years following entry into force of the
    implementing act. -/
def budgetExemptionLastDay (hvdActInForce : Date) : Nat :=
  Period.lastDay hvdActInForce (.years 2)

/-- Art. 14(5): a revenue-generating body may still be exempted on date `asOf`. -/
def budgetExemptionAvailable (holder : HolderKind) (substantialImpact : Bool)
    (hvdActInForce asOf : Date) : Bool :=
  holder == .revenueGeneratingBody && substantialImpact &&
    decide (asOf.toDays ≤ budgetExemptionLastDay hvdActInForce)

/-- Art. 14(5): the exemption is never available to other holders. -/
theorem budgetExemption_only_revenue (h : HolderKind) (s : Bool) (a b : Date)
    (hh : h ≠ .revenueGeneratingBody) : budgetExemptionAvailable h s a b = false := by
  simp [budgetExemptionAvailable, hh]

/-- Art. 14(5): once expired, the exemption stays expired. -/
theorem budgetExemption_expires (h : HolderKind) (s : Bool) (act a b : Date)
    (hab : a.toDays ≤ b.toDays) (ha : budgetExemptionAvailable h s act a = false)
    (hs : h = .revenueGeneratingBody ∧ s = true) : budgetExemptionAvailable h s act b = false := by
  obtain ⟨rfl, rfl⟩ := hs
  simp [budgetExemptionAvailable] at *
  omega

end EuLaw.Digital.OpenData
