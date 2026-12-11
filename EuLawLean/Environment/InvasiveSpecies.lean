import EuLawLean.Time.Reg1182_71
import EuLawLean.Environment.Species

/-!
# Regulation (EU) No 1143/2014 on the prevention and management of the introduction and spread
  of invasive alien species

Source: consolidated version 02014R1143-20191214 (CELLAR,
<http://publications.europa.eu/resource/celex/02014R1143-20191214>), ELI
<http://data.europa.eu/eli/reg/2014/1143/oj>, OJ L 317, 4.11.2014, p. 35. The only amending act
recorded by CELLAR is Regulation (EU) 2016/2031 of 26 October 2016 (plant pests); the consolidated
text marks Art. 2(2)(d), which refers to it, as amended by it (marker M1). No later amendment is
recorded.

The Union list of invasive alien species of Union concern is adopted by implementing acts
(Art. 4(1)) and updated over time. Its content and the dates of inclusion were not read in this
run: the list is a parameter (`UnionList`), each entry carrying the date on which the species is
included and, where relevant, removed.

Checked figures and rules:
* Art. 2: the Regulation applies to all invasive alien species, except the seven categories of
  Art. 2(2)(a) to (g).
* Art. 3(1) to (3), (12): alien species (introduced outside the natural range, which Art. 3(7)
  ties to human intervention), invasive alien species (found to threaten biodiversity), species
  of Union concern (on the Union list), early detection (before the species is widely spread).
* Art. 4(1): drafts of the first list to the committee by 2 January 2016; Art. 4(2): a
  comprehensive review at least every six years, additions and removals; Art. 4(3): the five
  cumulative listing criteria; Art. 4(4): a Member State request contains the name, a risk
  assessment and evidence on the criteria.
* Art. 5(1): the eight elements (a) to (h) of a risk assessment.
* Art. 6(1): Art. 7 and Arts. 13 to 20 do not apply in the outermost regions; Art. 6(2): their
  lists by 2 January 2017.
* Art. 7(1): eight intentional activities are prohibited for species of Union concern: (a)
  bringing into the Union, transit under customs supervision included, (b) keeping, (c) breeding,
  (d) transport, except to facilities in the context of eradication, (e) placing on the market,
  (f) use or exchange, (g) permitting to reproduce, growing or cultivating, (h) release.
* Art. 8(1): permits for research and ex-situ conservation derogate only from points (a), (b),
  (c), (d), (f) and (g), never from (e) or (h); a Member State may include scientific production
  and medicinal use. Art. 8(2): conditions (a) to (f) and the capacity cap; Art. 8(3): contained
  holding (a) to (c); Art. 8(5): withdrawal.
* Art. 9: permits for other activities for compelling reasons of public interest need a
  Commission authorisation, decided within 60 days of receipt (9(2)), with the application
  contents of 9(4)(a) to (i); the Art. 8(2) and (3) conditions apply; rejection if obligations
  are not complied with (9(7)).
* Art. 10: national emergency measures; notification when they include points (a), (d) or (e) of
  Art. 7(1) (10(2)); risk assessment within 24 months (10(3)); repeal when the Union acts or
  does not list the species (10(5) to (7)).
* Art. 11(3) and Art. 12(1): the articles that do not apply to native species of regional concern,
  and those a Member State may apply to species of Member State concern.
* Art. 13(1), (2) and (5): pathway analysis within 18 months and action plans within three years
  of the adoption of the Union list, review at least every six years.
* Art. 14(1): surveillance system within 18 months of the adoption of the Union list.
* Art. 15(1), (2) and (5): official controls in place by 2 January 2016; goods pass if not on the
  Union list or covered by a valid Art. 8 permit; otherwise they are detained.
* Art. 16(2): notification "without delay" of an early detection, in particular a first
  appearance or a reappearance after eradication.
* Art. 17(1): eradication measures applied within three months after the transmission of the
  Art. 16 notification.
* Art. 18: a decision not to eradicate within two months of detection, on at least one of the
  grounds (a) to (c); the Commission's draft rejection within two months of receipt; eradication
  if rejected (18(5)), management if not (18(6)), containment meanwhile (18(4)).
* Art. 19(1): management measures within 18 months of the inclusion of a widely spread species;
  Art. 19(2): temporary commercial use as part of management.
* Art. 20(1): restoration unless the costs are high and disproportionate.
* Art. 23: more stringent national rules allowed if compatible with the TFEU and notified.
* Art. 24: reports by 1 June 2019 and every six years thereafter, with the items (a) to (i);
  competent authorities by 5 November 2015; Commission review by 1 June 2021.
* Art. 25(2) and (3): data support mechanism by 2 January 2016, information exchange by
  2 January 2019.
* Art. 27(3): no opinion of the committee, no implementing act.
* Art. 29(2) and (5): delegation for five years from 1 January 2015, tacitly extended; objection
  period of two months, extendable by two.
* Art. 30(3) and (4): fines, seizure, suspension or withdrawal of a permit; penalty provisions
  communicated by 2 January 2016.
* Art. 31: non-commercial owners of companion animals kept before the listing may keep them
  until the end of their natural life (derogation from points (b) and (d) of Art. 7(1) only), in
  contained holding without reproduction or escape.
* Art. 32(1): keepers of commercial stocks acquired before the listing may, for up to two years
  after the inclusion, keep and transport live specimens to sell or transfer them to Art. 8
  establishments or medicinal activities, in contained holding, or to slaughter or cull them to
  exhaust the stock; Art. 32(2): sale or transfer of live specimens to non-commercial users for one
  year after the inclusion, in contained holding; Art. 32(3): an aquaculture permit under
  Regulation (EC) No 708/2007 running beyond the two years is withdrawn by its end.
* Art. 33: entry into force on 1 January 2015.

Differences from the figures given with the task:
* Art. 16(2) sets no 24-hour limit: the notification is due "without delay". The only 24 in the
  Regulation is the 24 months of Art. 10(3) for the risk assessment after emergency measures.
* Art. 17(1): the three months run from the transmission of the Art. 16 notification and the duty
  is to apply eradication measures, not to complete the eradication.
* Art. 32: the two years of 32(1) cover both the sale or transfer to Art. 8 establishments and
  the slaughter or cull of the stock; the one year of 32(2) is for the sale or transfer of live
  specimens to non-commercial users. There is no separate one-year period for culling.

Link with the Habitats Directive (`EuLaw.Environment.Species`): the Art. 24(1) reports fall in the
same years as the Art. 17 reports of Directive 92/43/EEC (`report_years_align_with_habitats`).
The Habitats species types (a few native protected species) do not fit alien species and are not
reused.

Not modelled: Art. 1 (subject matter), the content of the Union list and of the risk assessment
methodology (Art. 5(3), delegated acts), Art. 21 (cost recovery), Art. 22 (cooperation), Art. 26
(public participation), Art. 28 (scientific forum), the customs documents of Art. 15(3), (4),
(6) to (9), and the publication duties of Art. 8(7). No judgment of the Court of Justice was
read in this run, so none is cited. Pending proposals were not checked against their text; none is
modelled.

Assumptions:
* The date of "inclusion" of a species on the Union list (Arts. 19(1), 31 and 32) is an input:
  the day from which the implementing act listing it applies.
* Art. 31(1)(a) "kept before their inclusion" and Art. 32(1) "acquired before their inclusion":
  the acquisition date is strictly before the inclusion date.
* The periods of Arts. 9(2), 10(3), 13, 14, 17, 18 and 19 and the Art. 32 windows are computed
  with Regulation (EEC, Euratom) No 1182/71 (`Reg1182_71.periodEnd`), including the rollover to
  the next working day of Art. 3(4) of that Regulation, also for the Art. 32 windows during which
  an activity remains allowed.
* The Art. 8(2)(d) marking duty applies to animals "where appropriate": `marked` is true when
  the animal is marked or marking is not appropriate.
* Art. 9 permits cover "activities other than those set out in Article 8(1)"; the Article does not
  list the Art. 7(1) points it derogates from. They are read as covering every point except release
  (h), which is incompatible with the contained holding conditions of Art. 8(2) and (3) that
  Art. 9(1) applies.
* Art. 32(1): the contained holding proviso is attached to the branch "to sell or transfer";
  the branch "to slaughter or humanely cull" is not subject to it. Sale or transfer allowed by
  Art. 32 covers points (e) and (f) of Art. 7(1) besides keeping and transport.
* Art. 16(2): every early detection must be notified; first appearances and reappearances after
  eradication (points (a) and (b)) are notified whether or not the species is widely spread.
* Qualitative findings (scientific evidence, risk managed, proportionality) are Boolean inputs.
-/

namespace EuLaw.Environment.InvasiveSpecies

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates -/

/-- Art. 33: entry into force on 1 January 2015. -/
def entryIntoForce : Date := ⟨2015, 1, 1⟩

/-- Art. 4(1): the draft implementing acts for the first Union list are submitted to the
    committee by 2 January 2016. -/
def firstListDraftDeadline : Date := ⟨2016, 1, 2⟩

/-- Art. 6(2): lists for the outermost regions by 2 January 2017. -/
def outermostListDeadline : Date := ⟨2017, 1, 2⟩

/-- Art. 15(1): official control structures fully functioning by 2 January 2016. -/
def officialControlsDeadline : Date := ⟨2016, 1, 2⟩

/-- Art. 24(2): notification of the competent authorities by 5 November 2015. -/
def competentAuthoritiesDeadline : Date := ⟨2015, 11, 5⟩

/-- Art. 24(3): Commission review of the application of the Regulation by 1 June 2021. -/
def commissionReviewDeadline : Date := ⟨2021, 6, 1⟩

/-- Art. 25(2): the data support mechanism by 2 January 2016. -/
def dataSupportDeadline : Date := ⟨2016, 1, 2⟩

/-- Art. 25(3): the mechanism for exchanging information by 2 January 2019. -/
def informationExchangeDeadline : Date := ⟨2019, 1, 2⟩

/-- Art. 30(4): penalty provisions communicated by 2 January 2016. -/
def penaltiesDeadline : Date := ⟨2016, 1, 2⟩

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- The facts about an organism relevant to Arts. 2 and 3. -/
structure Organism where
  /-- Scientific name, used to look the species up in the Union list. -/
  name : String
  /-- Art. 3(1) and (7): a live specimen introduced outside its natural range by human
      intervention. -/
  introducedOutsideRange : Bool
  /-- Art. 3(2): its introduction or spread has been found to threaten or adversely impact
      upon biodiversity and related ecosystem services. -/
  adverseImpactFound : Bool
  /-- Art. 2(2)(a): changing its natural range without human intervention. -/
  naturalRangeShift : Bool := false
  /-- Art. 2(2)(b): a genetically modified organism (Directive 2001/18/EC). -/
  gmo : Bool := false
  /-- Art. 2(2)(c): a pathogen that causes animal diseases. -/
  animalPathogen : Bool := false
  /-- Art. 2(2)(d): a plant pest listed or regulated under Regulation (EU) 2016/2031. -/
  plantPest : Bool := false
  /-- Art. 2(2)(e): a species in Annex IV to Regulation (EC) No 708/2007 used in aquaculture. -/
  aquacultureAnnexIV : Bool := false
  /-- Art. 2(2)(f): a micro-organism for plant protection products (Regulation 1107/2009). -/
  pppMicroorganism : Bool := false
  /-- Art. 2(2)(g): a micro-organism for biocidal products (Regulation 528/2012). -/
  biocideMicroorganism : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2): the organism falls in one of the excluded categories (a) to (g). -/
def Organism.excluded (o : Organism) : Bool :=
  o.naturalRangeShift || o.gmo || o.animalPathogen || o.plantPest || o.aquacultureAnnexIV ||
    o.pppMicroorganism || o.biocideMicroorganism

/-- Art. 3(1) and (2): an invasive alien species. -/
def Organism.invasiveAlien (o : Organism) : Bool :=
  o.introducedOutsideRange && o.adverseImpactFound

/-- Art. 2(1) and (2): the Regulation applies to the organism. -/
def Organism.inScope (o : Organism) : Bool := o.invasiveAlien && !o.excluded

/-! ## The Union list (Arts. 3(3) and 4) -/

/-- Art. 4(1) and (2): an entry of the Union list, with the date on which the species is
    included and, after a removal under Art. 4(2)(b), the date from which it is no longer listed. -/
structure Listing where
  species : String
  included : Date
  removed : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 4(1): the Union list, a parameter set by implementing acts. -/
abbrev UnionList := List Listing

/-- Art. 4(1) and (2): the entry is in force on day `d`. -/
def Listing.activeOn (e : Listing) (d : Date) : Bool :=
  decide (e.included.toDays ≤ d.toDays) &&
    match e.removed with
    | none => true
    | some r => decide (d.toDays < r.toDays)

/-- Art. 3(3): the species named `s` is on the Union list on day `d`. -/
def UnionList.listed (l : UnionList) (s : String) (d : Date) : Bool :=
  l.any (fun e => e.species == s && e.activeOn d)

/-- Arts. 19(1), 31 and 32: the date of inclusion of the species named `s` (first entry). -/
def UnionList.inclusionDate (l : UnionList) (s : String) : Option Date :=
  (l.find? (fun e => e.species == s)).map (·.included)

/-- Art. 3(3): an invasive alien species of Union concern on day `d`. -/
def unionConcern (l : UnionList) (o : Organism) (d : Date) : Bool :=
  o.inScope && l.listed o.name d

/-- Art. 4(3)(a) to (e): the cumulative listing criteria. -/
structure ListingCriteria where
  /-- (a) alien to the Union, outermost regions excluded. -/
  alien : Bool
  /-- (b) capable of establishing and spreading in a biogeographical region shared by more than
      two Member States or a marine subregion. -/
  canEstablishAndSpread : Bool
  /-- (c) likely significant adverse impact on biodiversity or ecosystem services. -/
  significantImpact : Bool
  /-- (d) a risk assessment under Art. 5(1) shows concerted Union action is required. -/
  riskAssessmentShowsNeed : Bool
  /-- (e) listing is likely to prevent, minimise or mitigate the impact effectively. -/
  listingEffective : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): a species may only be included if it meets all the criteria. -/
def ListingCriteria.met (c : ListingCriteria) : Bool :=
  c.alien && c.canEstablishAndSpread && c.significantImpact && c.riskAssessmentShowsNeed &&
    c.listingEffective

/-- Art. 4(2)(b): a listed species that no longer meets one or more criteria is to be removed. -/
def mustRemove (listed : Bool) (c : ListingCriteria) : Bool := listed && !c.met

/-- Art. 4(4)(a) to (c): a Member State request for inclusion is complete. -/
def requestComplete (named riskAssessment criteriaEvidence : Bool) : Bool :=
  named && riskAssessment && criteriaEvidence

/-- Art. 4(2): the comprehensive review of the Union list is due at the latest six years after
    the previous one. -/
def nextComprehensiveReview (last : Date) : Date := last.addMonths 72

/-- Art. 5(1)(a) to (h): the elements of a risk assessment, each present or not. -/
structure RiskAssessment where
  description : Bool
  reproductionAndSpread : Bool
  pathways : Bool
  riskOfIntroduction : Bool
  distribution : Bool
  adverseImpact : Bool
  damageCosts : Bool
  usesAndBenefits : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the risk assessment covers all eight elements. -/
def RiskAssessment.complete (r : RiskAssessment) : Bool :=
  r.description && r.reproductionAndSpread && r.pathways && r.riskOfIntroduction &&
    r.distribution && r.adverseImpact && r.damageCosts && r.usesAndBenefits

/-! ## Territorial and personal exceptions (Arts. 6, 11 and 12) -/

/-- Art. 6(1): in the outermost regions, Art. 7 and Arts. 13 to 20 do not apply to species of
    Union concern. -/
def appliesInOutermostRegion (article : Nat) : Bool :=
  !(article == 7 || (13 ≤ article && article ≤ 20))

/-- Art. 11(3): Arts. 13, 14, 16, 17, 19, 20 and 24 do not apply, in a Member State, to an
    invasive alien species of regional concern native to that Member State. -/
def appliesToNativeRegional (article : Nat) : Bool :=
  !([13, 14, 16, 17, 19, 20, 24].contains article)

/-- Art. 12(1): the measures a Member State may apply to species of Member State concern, modelled
    on Arts. 7, 8, 13 to 17, 19 and 20. -/
def nationalConcernMeasure (article : Nat) : Bool :=
  [7, 8, 13, 14, 15, 16, 17, 19, 20].contains article

/-- Art. 23: more stringent national rules are allowed if compatible with the TFEU and notified to
    the Commission. -/
def strictNationalRuleAllowed (tfeuCompatible notified : Bool) : Bool :=
  tfeuCompatible && notified

/-! ## Restrictions (Art. 7) -/

/-- Art. 7(1)(a) to (h): the eight restricted activities. -/
inductive Activity where
  /-- (a) bringing into the territory of the Union, including transit under customs
      supervision. -/
  | bringInto
  /-- (b) keeping, including in contained holding. -/
  | keep
  /-- (c) breeding, including in contained holding. -/
  | breed
  /-- (d) transport to, from or within the Union. -/
  | transport
  /-- (e) placing on the market. -/
  | placeOnMarket
  /-- (f) use or exchange. -/
  | useOrExchange
  /-- (g) permitting to reproduce, growing or cultivating. -/
  | reproduce
  /-- (h) release into the environment. -/
  | release
  deriving DecidableEq, Repr

/-- Art. 7(1): a conduct concerning a specimen, at a date and place. -/
structure Conduct where
  organism : Organism
  date : Date
  activity : Activity
  /-- Art. 7(1): only intentional conduct is prohibited; Art. 7(2) leaves unintentional
      introduction to Member State prevention. -/
  intentional : Bool := true
  /-- Art. 6(1): in an outermost region. -/
  outermostRegion : Bool := false
  /-- Art. 7(1)(d): transport to facilities in the context of eradication. -/
  toEradicationFacility : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1)(d): the carve-out for transport to eradication facilities. -/
def eradicationTransport (c : Conduct) : Bool :=
  match c.activity with
  | .transport => c.toEradicationFacility
  | _ => false

/-- Art. 7(1), with Art. 6(1): the conduct falls under the prohibition. -/
def restricted (l : UnionList) (c : Conduct) : Bool :=
  unionConcern l c.organism c.date && c.intentional && !c.outermostRegion &&
    !eradicationTransport c

/-! ## Permits (Art. 8) and authorisations (Art. 9) -/

/-- Art. 8(1): the points of Art. 7(1) from which permits derogate: (a), (b), (c), (d), (f) and
    (g), not (e) or (h). -/
def art8Derogable : Activity → Bool
  | .placeOnMarket | .release => false
  | _ => true

/-- Art. 9(1) (see Assumptions): an authorised permit may cover every point of Art. 7(1) except
    release, which contained holding excludes. -/
def art9Derogable : Activity → Bool
  | .release => false
  | _ => true

/-- Arts. 8(1) and 9(1): the purpose of a permit. -/
inductive Purpose where
  /-- Art. 8(1): research. -/
  | research
  /-- Art. 8(1): ex-situ conservation. -/
  | exSituConservation
  /-- Art. 8(1), second sentence: scientific production and subsequent medicinal use, where
      unavoidable to advance human health and if the Member State includes it. -/
  | medicinal
  /-- Art. 9(1): other activities for reasons of compelling public interest. -/
  | compellingPublicInterest
  deriving DecidableEq, Repr

/-- Art. 8(3)(a) to (c): specimens are kept in contained holding. -/
structure ContainedHolding where
  /-- (a) physically isolated, no escape, spread or removal by unauthorised persons. -/
  isolated : Bool
  /-- (b) cleaning, waste and maintenance protocols prevent escape. -/
  protocols : Bool
  /-- (c) removal, disposal, destruction or cull excludes propagation outside. -/
  safeRemoval : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): all three conditions of contained holding. -/
def ContainedHolding.ok (h : ContainedHolding) : Bool := h.isolated && h.protocols && h.safeRemoval

/-- Art. 8(2)(a) to (f) and second subparagraph: the conditions of a permit. -/
structure PermitConditions where
  /-- (a) kept and handled in contained holding (Art. 8(3)). -/
  holding : ContainedHolding
  /-- (b) appropriately qualified personnel. -/
  qualifiedPersonnel : Bool
  /-- (c) transport excluding escape. -/
  safeTransport : Bool
  /-- (d) the species is an animal. -/
  isAnimal : Bool
  /-- (d) marked or otherwise identified where appropriate (see Assumptions). -/
  marked : Bool
  /-- (e) the risk of escape, spread or removal is effectively managed. -/
  riskManaged : Bool
  /-- (f) surveillance system and approved contingency plan, with an eradication plan. -/
  contingencyApproved : Bool
  /-- Second subparagraph: number of specimens permitted. -/
  specimens : Nat
  /-- Second subparagraph: capacity of the contained holding. -/
  capacity : Nat
  deriving DecidableEq, Repr

/-- Art. 8(2): all conditions met, specimens not exceeding the capacity. -/
def PermitConditions.met (p : PermitConditions) : Bool :=
  p.holding.ok && p.qualifiedPersonnel && p.safeTransport && (!p.isAnimal || p.marked) &&
    p.riskManaged && p.contingencyApproved && decide (p.specimens ≤ p.capacity)

/-- Arts. 8 and 9: a permit issued by a competent authority. -/
structure Permit where
  purpose : Purpose
  conditions : PermitConditions
  /-- Art. 9(1) and (6): the Commission has authorised the permit. -/
  commissionAuthorised : Bool := false
  /-- Art. 8(2)(f) and 8(5): the permit has been withdrawn. -/
  withdrawn : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 8(1) and 9(1): the activity is one the permit's purpose can cover; `msMedicinal` is
    whether the Member State includes medicinal use in its permit system. -/
def Purpose.allows (msMedicinal : Bool) (authorised : Bool) : Purpose → Activity → Bool
  | .research, a | .exSituConservation, a => art8Derogable a
  | .medicinal, a => msMedicinal && art8Derogable a
  | .compellingPublicInterest, a => authorised && art9Derogable a

/-- Arts. 8 and 9: the permit lawfully covers the activity. -/
def Permit.covers (msMedicinal : Bool) (p : Permit) (a : Activity) : Bool :=
  !p.withdrawn && p.conditions.met && p.purpose.allows msMedicinal p.commissionAuthorised a

/-- Art. 9(2): the Commission decides on an application within 60 days of receipt (day number,
    Regulation 1182/71). -/
def authorisationDecisionDay (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 60)

/-- Art. 9(2): the same, as a date. -/
def authorisationDecisionDeadline (hol : List Date) (received : Date) : Date :=
  Date.ofDays (authorisationDecisionDay hol received)

/-- Art. 9(4)(a) to (i): the contents of an application for authorisation. -/
structure AuthorisationApplication where
  establishment : Bool
  speciesNames : Bool
  cnCodes : Bool
  numberOfSpecimens : Bool
  reasons : Bool
  containmentMeasures : Bool
  riskAssessment : Bool
  surveillanceAndContingency : Bool
  nationalLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 9(4): the application includes all the items. -/
def AuthorisationApplication.complete (a : AuthorisationApplication) : Bool :=
  a.establishment && a.speciesNames && a.cnCodes && a.numberOfSpecimens && a.reasons &&
    a.containmentMeasures && a.riskAssessment && a.surveillanceAndContingency && a.nationalLaw

/-- Art. 9(1) and (7): the Commission may authorise: an exceptional case of compelling public
    interest, a complete application, the Art. 8(2) and (3) conditions met, and no relevant
    obligation of the Regulation breached. -/
def authorisable (exceptionalCompellingInterest : Bool) (a : AuthorisationApplication)
    (c : PermitConditions) (obligationsComplied : Bool) : Bool :=
  exceptionalCompellingInterest && a.complete && c.met && obligationsComplied

/-! ## Transitional provisions (Arts. 31 and 32) -/

/-- Art. 31(1): the activities from which the companion animal derogation applies, points (b)
    and (d) of Art. 7(1). -/
def art31Activity : Activity → Bool
  | .keep | .transport => true
  | _ => false

/-- Art. 31: a companion animal of a species later included on the Union list. -/
structure CompanionAnimal where
  /-- Date from which the animal was kept by its owner. -/
  keptSince : Date
  /-- Kept for commercial purposes. -/
  commercial : Bool
  /-- Art. 31(1)(b): contained holding, reproduction and escape not possible. -/
  containedNoReproductionOrEscape : Bool
  /-- Art. 31(1): the derogation runs until the end of the animal's natural life. -/
  alive : Bool := true
  deriving DecidableEq, Repr

/-- Art. 31(1) and (3): the owner may keep and transport the animal. -/
def art31Covers (inclusion : Date) (pet : CompanionAnimal) (a : Activity) : Bool :=
  !pet.commercial && decide (pet.keptSince.toDays < inclusion.toDays) &&
    pet.containedNoReproductionOrEscape && pet.alive && art31Activity a

/-- Art. 32: the purpose for which a commercial stock is used during the transition. -/
inductive StockUse where
  /-- Art. 32(1): sale or transfer to research or ex-situ conservation establishments, or for
      the medicinal activities of Art. 8. -/
  | toEstablishment
  /-- Art. 32(1): slaughter or humane cull to exhaust the stock. -/
  | cull
  /-- Art. 32(2): sale or transfer of live specimens to non-commercial users. -/
  | toNonCommercialUser
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): the length of the transition, in years after the inclusion. -/
def StockUse.years : StockUse → Nat
  | .toNonCommercialUser => 1
  | _ => 2

/-- Art. 32(1) and (2) (see Assumptions): the activities each use allows. -/
def art32Activity : StockUse → Activity → Bool
  | .cull, .keep | .cull, .transport => true
  | .cull, _ => false
  | _, .keep | _, .transport | _, .placeOnMarket | _, .useOrExchange => true
  | _, _ => false

/-- Art. 32(1) (see Assumptions): whether the contained holding proviso applies to the use. -/
def StockUse.needsContainment : StockUse → Bool
  | .cull => false
  | _ => true

/-- Art. 32: the last day number of the transition for a use (Regulation 1182/71). -/
def art32WindowEndDay (hol : List Date) (inclusion : Date) (u : StockUse) : Nat :=
  periodEnd hol inclusion (.years u.years)

/-- Art. 32: the same, as a date. -/
def art32WindowEnd (hol : List Date) (inclusion : Date) (u : StockUse) : Date :=
  Date.ofDays (art32WindowEndDay hol inclusion u)

/-- Art. 32: a commercial stock of specimens. -/
structure CommercialStock where
  acquired : Date
  /-- Art. 32(1) and (2): kept and transported in contained holding, reproduction and escape
      not possible. -/
  contained : Bool
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): the keeper may carry out the activity on day `d` for the use. -/
def art32Covers (hol : List Date) (inclusion : Date) (s : CommercialStock) (u : StockUse)
    (d : Date) (a : Activity) : Bool :=
  decide (s.acquired.toDays < inclusion.toDays) &&
    decide (d.toDays ≤ art32WindowEndDay hol inclusion u) &&
    (!u.needsContainment || s.contained) && art32Activity u a

/-- Art. 32(3): an aquaculture permit under Art. 6 of Regulation (EC) No 708/2007 that runs
    beyond the Art. 32(1) period must be withdrawn by the end of that period. -/
def aquaculturePermitWithdrawn (hol : List Date) (inclusion permitEnd : Date) : Bool :=
  decide (art32WindowEndDay hol inclusion .toEstablishment < permitEnd.toDays)

/-! ## Lawfulness of a conduct -/

/-- Arts. 8, 9, 31 and 32: the exemptions a person can invoke. -/
structure Exemptions where
  permit : Option Permit := none
  /-- Art. 8(1): the Member State includes medicinal use in its permit system. -/
  msMedicinal : Bool := false
  companion : Option CompanionAnimal := none
  stock : Option (CommercialStock × StockUse) := none
  deriving DecidableEq, Repr

/-- Arts. 8 and 9: the activity is covered by a permit. -/
def viaPermit (e : Exemptions) (a : Activity) : Bool :=
  match e.permit with
  | some p => p.covers e.msMedicinal a
  | none => false

/-- Art. 31: the activity is covered by the companion animal derogation. -/
def viaCompanion (l : UnionList) (c : Conduct) (e : Exemptions) : Bool :=
  match l.inclusionDate c.organism.name, e.companion with
  | some inc, some pet => art31Covers inc pet c.activity
  | _, _ => false

/-- Art. 32: the activity is covered by the commercial stock transition. -/
def viaStock (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions) : Bool :=
  match l.inclusionDate c.organism.name, e.stock with
  | some inc, some (s, u) => art32Covers hol inc s u c.date c.activity
  | _, _ => false

/-- Arts. 7 to 9, 31 and 32: the conduct is lawful under the Regulation (more stringent national
    rules under Art. 23 aside). -/
def lawful (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions) : Bool :=
  !restricted l c || viaPermit e c.activity || viaCompanion l c e || viaStock hol l c e

/-! ## Emergency measures (Art. 10) -/

/-- Art. 10(1): a Member State may immediately take emergency measures, consisting of any of the
    Art. 7(1) restrictions, for a species not on the Union list that is present in or at imminent
    risk of introduction into its territory and that the competent authorities found, on
    preliminary scientific evidence, likely to meet the Art. 4(3) criteria. -/
def emergencyMeasuresAllowed (onUnionList presentOrImminent likelyMeetsCriteria : Bool) : Bool :=
  !onUnionList && presentOrImminent && likelyMeetsCriteria

/-- Art. 10(2): a national emergency measure including points (a), (d) or (e) of Art. 7(1) must
    be notified immediately to the Commission and the other Member States. -/
def emergencyNotificationRequired (measures : List Activity) : Bool :=
  measures.any fun a => match a with
    | .bringInto | .transport | .placeOnMarket => true
    | _ => false

/-- Art. 10(3): the risk assessment is due within 24 months from the decision introducing the
    emergency measures (day number). -/
def emergencyRiskAssessmentDay (hol : List Date) (decision : Date) : Nat :=
  periodEnd hol decision (.months 24)

/-- Art. 10(5) to (7): what happens to a national emergency measure. -/
inductive EmergencyFollowUp where
  /-- Art. 10(5) and (6): Union measures or listing; repeal or amend. -/
  | repealOrAmend
  /-- Art. 10(7): not listed after the risk assessment; repeal, national listing possible. -/
  | repealMayListNationally
  /-- No Union decision yet. -/
  | maintain
  deriving DecidableEq, Repr

/-- Art. 10(5) to (7): the follow-up of a national emergency measure. -/
def emergencyFollowUp (unionMeasures listed assessedNotListed : Bool) : EmergencyFollowUp :=
  if unionMeasures || listed then .repealOrAmend
  else if assessedNotListed then .repealMayListNationally
  else .maintain

/-! ## Prevention: pathways and surveillance (Arts. 13 to 15) -/

/-- Art. 13(1): analysis of the pathways within 18 months of the adoption of the Union list. -/
def pathwayAnalysisDay (hol : List Date) (listAdopted : Date) : Nat :=
  periodEnd hol listAdopted (.months 18)

/-- Art. 13(2): action plans within three years of the adoption of the Union list. -/
def actionPlanDay (hol : List Date) (listAdopted : Date) : Nat :=
  periodEnd hol listAdopted (.years 3)

/-- Art. 13(5): action plans are reviewed and transmitted at least every six years. -/
def actionPlanReviewDay (hol : List Date) (lastTransmitted : Date) : Nat :=
  periodEnd hol lastTransmitted (.years 6)

/-- Art. 14(1): surveillance system within 18 months of the adoption of the Union list. -/
def surveillanceDay (hol : List Date) (listAdopted : Date) : Nat :=
  periodEnd hol listAdopted (.months 18)

/-- Art. 15(2): goods pass the official control if they are not on the Union list or are covered
    by a valid Art. 8 permit; otherwise Art. 15(5) requires them to be detained. -/
def controlPasses (listed validPermit : Bool) : Bool := !listed || validPermit

/-! ## Early detection and rapid eradication (Arts. 16 to 18) -/

/-- Art. 16(2): a detection of a species of Union concern. -/
structure Detection where
  /-- Art. 3(12): confirmed before the species has become widely spread. -/
  earlyDetection : Bool
  /-- Art. 16(2)(a): its presence was previously unknown in the territory or part of it. -/
  previouslyUnknown : Bool
  /-- Art. 16(2)(b): it reappears after having been reported as eradicated. -/
  reappearanceAfterEradication : Bool
  deriving DecidableEq, Repr

/-- Art. 16(2): the Member State must notify the Commission in writing without delay and inform
    the other Member States. -/
def mustNotify (d : Detection) : Bool :=
  d.earlyDetection || d.previouslyUnknown || d.reappearanceAfterEradication

/-- Art. 17(1): eradication measures applied within three months after the transmission of the
    early detection notification (day number). -/
def eradicationDay (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 3)

/-- Art. 17(1): the same, as a date. -/
def eradicationDeadline (hol : List Date) (notified : Date) : Date :=
  Date.ofDays (eradicationDay hol notified)

/-- Art. 18(1)(a) to (c): grounds for not eradicating. -/
structure Art18Grounds where
  /-- (a) technically unfeasible. -/
  technicallyUnfeasible : Bool
  /-- (b) costs exceptionally high and disproportionate (cost-benefit analysis). -/
  disproportionateCost : Bool
  /-- (c) no methods, or methods with very serious adverse impact. -/
  noAcceptableMethod : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1): at least one ground is met. -/
def Art18Grounds.any (g : Art18Grounds) : Bool :=
  g.technicallyUnfeasible || g.disproportionateCost || g.noAcceptableMethod

/-- Art. 18(1): the decision not to eradicate is taken within two months of the detection
    (day number). -/
def derogationDecisionDay (hol : List Date) (detected : Date) : Nat :=
  periodEnd hol detected (.months 2)

/-- Art. 18(3): the Commission's draft rejection goes to the committee within two months of
    receipt of the notification (day number). -/
def rejectionDraftDay (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 2)

/-- Art. 18: what the Member State must do about a detected species. -/
inductive Response where
  /-- Art. 17 (and 18(5)): eradication measures. -/
  | eradicate
  /-- Art. 18(4) and (6): containment, then management measures under Art. 19. -/
  | manage
  deriving DecidableEq, Repr

/-- Art. 18(1), (5) and (6): the response, given the grounds, whether the decision was taken in
    time on robust scientific evidence, and whether the Commission rejected it. -/
def response (g : Art18Grounds) (inTimeAndEvidenced commissionRejected : Bool) : Response :=
  if g.any && inTimeAndEvidenced && !commissionRejected then .manage else .eradicate

/-! ## Management and restoration (Arts. 19 and 20) -/

/-- Art. 19(1): management measures for a widely spread species within 18 months of its
    inclusion on the Union list (day number). -/
def managementDay (hol : List Date) (inclusion : Date) : Nat :=
  periodEnd hol inclusion (.months 18)

/-- Art. 19(2): commercial use of an already established species may be temporarily allowed as
    part of management measures, under strict justification and with all controls in place. -/
def commercialUseInManagement (partOfManagement strictlyJustified controlsInPlace : Bool) : Bool :=
  partOfManagement && strictlyJustified && controlsInPlace

/-- Art. 20(1): restoration measures are required unless a cost-benefit analysis shows that the
    costs are high and disproportionate to the benefits. -/
def restorationRequired (degraded costsDisproportionate : Bool) : Bool :=
  degraded && !costsDisproportionate

/-! ## Reporting, committee, delegation and penalties (Arts. 24 to 30) -/

/-- Art. 24(1): the `n`-th report, by 1 June 2019 and every six years thereafter. -/
def reportDue (n : Nat) : Date := ⟨2019 + 6 * n, 6, 1⟩

/-- Art. 24(1)(a) to (i): the items of the report. -/
inductive ReportItem where
  | surveillanceAndControls | distribution | memberStateConcern | actionPlans
  | eradicationAndManagement | permits | publicInformation | inspections | costs
  deriving DecidableEq, Repr

/-- Art. 24(1): all nine items. -/
def reportItems : List ReportItem :=
  [.surveillanceAndControls, .distribution, .memberStateConcern, .actionPlans,
    .eradicationAndManagement, .permits, .publicInformation, .inspections, .costs]

/-- Art. 27(2) and (3), with Art. 5 of Regulation (EU) No 182/2011: the opinion of the
    committee. -/
inductive Opinion where
  | favourable | negative | noOpinion
  deriving DecidableEq, Repr

/-- Art. 27(2) and (3): the Commission adopts the implementing act only after a favourable
    opinion; without an opinion it shall not adopt it. -/
def mayAdopt : Opinion → Bool
  | .favourable => true
  | _ => false

/-- Art. 29(2): start year of the `k`-th five-year delegation period (from 1 January 2015, tacitly
    extended). -/
def delegationStartYear (k : Nat) : Nat := 2015 + 5 * k

/-- Art. 29(5): the objection period for a delegated act, in months, two months extendable by
    two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 30(3): penalties that national law may provide. -/
inductive Penalty where
  | fine | seizure | permitSuspensionOrWithdrawal
  deriving DecidableEq, Repr

/-! ## Theorems -/

/-- Art. 8(1): no Art. 8 permit ever covers placing on the market. -/
theorem art8_no_market (m auth : Bool) (pu : Purpose) (h : pu ≠ .compellingPublicInterest) :
    pu.allows m auth .placeOnMarket = false := by
  cases pu <;> simp_all [Purpose.allows, art8Derogable]

/-- Arts. 8(1) and 9(1): no permit covers release into the environment. -/
theorem allows_release (m auth : Bool) (pu : Purpose) : pu.allows m auth .release = false := by
  cases pu <;> simp [Purpose.allows, art8Derogable, art9Derogable]

/-- Arts. 8 and 9: helper, no permit covers release. -/
theorem viaPermit_release (e : Exemptions) : viaPermit e .release = false := by
  unfold viaPermit
  split
  · simp [Permit.covers, allows_release]
  · rfl

/-- Art. 31: helper, the companion animal derogation does not cover release. -/
theorem viaCompanion_release (l : UnionList) (c : Conduct) (e : Exemptions)
    (h : c.activity = .release) : viaCompanion l c e = false := by
  unfold viaCompanion
  split
  · simp [art31Covers, art31Activity, h]
  · rfl

/-- Art. 32: helper, no transitional use covers release. -/
theorem art32Covers_release (hol : List Date) (inc : Date) (s : CommercialStock) (u : StockUse)
    (d : Date) : art32Covers hol inc s u d .release = false := by
  cases u <;> simp [art32Covers, art32Activity]

/-- Art. 32: helper, the commercial stock transition does not cover release. -/
theorem viaStock_release (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions)
    (h : c.activity = .release) : viaStock hol l c e = false := by
  unfold viaStock
  split
  · rw [h]; exact art32Covers_release _ _ _ _ _
  · rfl

/-- Art. 7(1)(h): an intentional release of a species of Union concern is never lawful under the
    Regulation; no derogation reaches point (h). -/
theorem release_never_lawful (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions)
    (hr : restricted l c = true) (ha : c.activity = .release) : lawful hol l c e = false := by
  simp [lawful, hr, ha, viaPermit_release, viaCompanion_release l c e ha,
    viaStock_release hol l c e ha]

/-- Art. 3(3) and Art. 7(1): a species not on the Union list is not restricted by Art. 7. -/
theorem unlisted_lawful (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions)
    (h : l.listed c.organism.name c.date = false) : lawful hol l c e = true := by
  simp [lawful, restricted, unionConcern, h]

/-- Art. 7(1): unintentional conduct is outside the prohibition (Art. 7(2) applies instead). -/
theorem unintentional_lawful (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions)
    (h : c.intentional = false) : lawful hol l c e = true := by
  simp [lawful, restricted, h]

/-- Art. 6(1): Art. 7 does not apply in the outermost regions. -/
theorem outermost_lawful (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions)
    (h : c.outermostRegion = true) : lawful hol l c e = true := by
  simp [lawful, restricted, h]

/-- Art. 2(2): an excluded organism is outside the Regulation, so outside Art. 7. -/
theorem excluded_lawful (hol : List Date) (l : UnionList) (c : Conduct) (e : Exemptions)
    (h : c.organism.excluded = true) : lawful hol l c e = true := by
  simp [lawful, restricted, unionConcern, Organism.inScope, h]

/-- Art. 7(1)(d): transport to an eradication facility is not restricted. -/
theorem eradication_transport_lawful (hol : List Date) (l : UnionList) (c : Conduct)
    (e : Exemptions) (ha : c.activity = .transport) (hf : c.toEradicationFacility = true) :
    lawful hol l c e = true := by
  simp [lawful, restricted, eradicationTransport, ha, hf]

/-- Art. 8(2)(a) and 8(3): a permit's conditions are met only with contained holding. -/
theorem met_requires_containment (p : PermitConditions) (h : p.met = true) :
    p.holding.ok = true := by
  cases hh : p.holding.ok
  · simp [PermitConditions.met, hh] at h
  · rfl

/-- Art. 8(2), second subparagraph: the conditions are not met above the holding's capacity. -/
theorem met_requires_capacity (p : PermitConditions) (h : p.met = true) :
    p.specimens ≤ p.capacity := by
  by_cases hc : p.specimens ≤ p.capacity
  · exact hc
  · simp [PermitConditions.met, hc] at h

/-- Art. 8(5): a withdrawn permit covers nothing. -/
theorem withdrawn_covers_nothing (m : Bool) (p : Permit) (h : p.withdrawn = true) (a : Activity) :
    p.covers m a = false := by
  simp [Permit.covers, h]

/-- Art. 31(1): the companion animal derogation never covers breeding (point (c)). -/
theorem companion_no_breeding (inc : Date) (pet : CompanionAnimal) :
    art31Covers inc pet .breed = false := by
  simp [art31Covers, art31Activity]

/-- Art. 31(1): nor the use or exchange of the animal (point (f)), so no gift or sale. -/
theorem companion_no_exchange (inc : Date) (pet : CompanionAnimal) :
    art31Covers inc pet .useOrExchange = false := by
  simp [art31Covers, art31Activity]

/-- Art. 31(1)(a): an animal acquired on or after the inclusion is not covered. -/
theorem companion_acquired_after (inc : Date) (pet : CompanionAnimal) (a : Activity)
    (h : inc.toDays ≤ pet.keptSince.toDays) : art31Covers inc pet a = false := by
  have : ¬ pet.keptSince.toDays < inc.toDays := by omega
  simp [art31Covers, this]

/-- Art. 32(1): a stock acquired on or after the inclusion is not covered. -/
theorem stock_acquired_after (hol : List Date) (inc d : Date) (s : CommercialStock) (u : StockUse)
    (a : Activity) (h : inc.toDays ≤ s.acquired.toDays) : art32Covers hol inc s u d a = false := by
  have : ¬ s.acquired.toDays < inc.toDays := by omega
  simp [art32Covers, this]

/-- Art. 32: if an activity is allowed on a day, it is allowed on every earlier day (the
    transition only ever closes). -/
theorem stock_earlier (hol : List Date) (inc d d' : Date) (s : CommercialStock) (u : StockUse)
    (a : Activity) (h : art32Covers hol inc s u d a = true) (hd : d'.toDays ≤ d.toDays) :
    art32Covers hol inc s u d' a = true := by
  unfold art32Covers at *
  by_cases hw : d.toDays ≤ art32WindowEndDay hol inc u
  · have hw' : d'.toDays ≤ art32WindowEndDay hol inc u := Nat.le_trans hd hw
    simp only [hw, hw', decide_true, Bool.and_true] at h ⊢
    exact h
  · simp [hw] at h

/-- Art. 32: after the window closes, the activity is no longer allowed. -/
theorem stock_after_window (hol : List Date) (inc d : Date) (s : CommercialStock) (u : StockUse)
    (a : Activity) (h : art32WindowEndDay hol inc u < d.toDays) :
    art32Covers hol inc s u d a = false := by
  have : ¬ d.toDays ≤ art32WindowEndDay hol inc u := by omega
  simp [art32Covers, this]

/-- Art. 32(1): without contained holding, transport for sale to an establishment is not allowed. -/
theorem sale_requires_containment (hol : List Date) (inc d : Date) (s : CommercialStock)
    (hs : s.contained = false) :
    art32Covers hol inc s .toEstablishment d .transport = false := by
  simp [art32Covers, StockUse.needsContainment, hs]

/-- Art. 17(1): the eradication deadline does not fall before the notification. -/
theorem notification_le_eradication (hol : List Date) {n : Date} (hn : n.Valid) :
    n.toDays ≤ eradicationDay hol n :=
  Nat.le_trans (Date.toDays_le_addMonths hn 3) (lastDay_le_periodEnd hol n (.months 3))

/-- Art. 17(1): a later notification never brings the eradication deadline forward. -/
theorem eradication_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : eradicationDay hol a ≤ eradicationDay hol b :=
  periodEnd_mono ha hb h hol (.months 3)

/-- Art. 18(1), (5) and (6): without any ground, the species must be eradicated. -/
theorem no_ground_eradicate (g : Art18Grounds) (h : g.any = false) (t r : Bool) :
    response g t r = .eradicate := by
  simp [response, h]

/-- Art. 18(5): a rejected decision leads to eradication. -/
theorem rejected_eradicate (g : Art18Grounds) (t : Bool) : response g t true = .eradicate := by
  simp [response]

/-- Art. 15(2) and (5): listed goods without a valid permit fail the control. -/
theorem listed_without_permit_detained : controlPasses true false = false := rfl

/-- Art. 24(1), with Art. 17 of the Habitats Directive (`EuLaw.Environment.Species`): the reports
    fall in the same years as the six-yearly Habitats Directive reports. -/
theorem report_years_align_with_habitats (n : Nat) :
    (reportDue n).year = Species.art17ReportYear (2013 + 6 * n) := by
  simp only [reportDue, Species.art17ReportYear, Species.art17Period,
    Species.art17ReportIntervalYears]
  omega

/-- Art. 6(1): Art. 7 and Art. 17 do not apply in the outermost regions; Art. 8 does. -/
theorem outermost_articles :
    appliesInOutermostRegion 7 = false ∧ appliesInOutermostRegion 17 = false ∧
      appliesInOutermostRegion 8 = true ∧ appliesInOutermostRegion 21 = true := by
  decide

/-- Art. 4(2)(b) and (3): a listed species meeting all the criteria is not removed. -/
theorem criteria_met_not_removed (c : ListingCriteria) (h : c.met = true) :
    mustRemove true c = false := by
  simp [mustRemove, h]

end EuLaw.Environment.InvasiveSpecies
