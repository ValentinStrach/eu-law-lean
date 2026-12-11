import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Protective measures against pests of plants, Regulation (EU) 2016/2031 (Plant Health Law)

Regulation (EU) 2016/2031 of the European Parliament and of the Council of 26 October 2016 on
protective measures against pests of plants (OJ L 317, 23.11.2016, p. 4),
ELI <http://data.europa.eu/eli/reg/2016/2031/oj>, consolidated version 02016R2031-20260706,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R2031-20260706>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Regulation (EU) 2017/625 (official controls:
Arts. 2(6), 10, 11 second paragraph, 25(2)(a), 41(4), 76(4) and (5), 91(1), 94(1)), with its
corrigendum C1 (OJ L 137, 24.5.2017, p. 40); M2 Regulation (EU) 2024/3115 (Arts. 18(6), 19,
22(3), 23, 24, 25, 30, 34, 37, 42, 44, 71, 81(3), 88, 94, 99, 103 to 105). CELLAR also records
Regulation (EU) 2026/1392 on forest reproductive material (20 May 2026) as an amending act; the
consolidated version used does not include it and its text was not checked here.
Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to this Regulation by CELLAR; none is cited.

Annex lists of pests and commodities are implementing acts (not part of this Regulation): list
membership is an input. Percentages are in basis points. Periods of the Regulation expressed in
days, months or years reuse `EuLaw.Time.Reg1182_71` (Regulation 1182/71 applied by analogy).

## Checked figures and rules
* Art. 2(4): plants for planting; Art. 2(12): final user (acting outside trade, business or
  profession, acquiring for personal use).
* Art. 3 and Annex I, Section 1: a quarantine pest has an established identity (point 1), is
  absent or not widely distributed (point 2(a) to (c); (b) or (c) mean "not widely distributed"),
  is capable of entry (natural spread, or association, survival and transfer: point 3(a)),
  establishment (all four conditions of point 3(b)) and spread (any of the six conditions of
  point 3(c)), has an unacceptable impact on one or more of points 4(a) to (s), and feasible and
  effective measures exist.
* Art. 4: a Union quarantine pest is a quarantine pest for the Union territory listed under
  Art. 5(2). Art. 5(3): the list is amended by adding or removing pests according to Art. 3.
* Art. 6(1) and Annex I, Section 2: priority pests are listed Union quarantine pests meeting
  point (2) of Section 1 with the most severe economic, social or environmental impact
  (Section 2(a), (b)(i) to (iii), (c)(i) to (iii)).
* Art. 9(1) to (3): imminent danger: immediate notification, also for Art. 30(1) pests and pests
  that may qualify; professional operators notify the competent authority immediately.
* Art. 11: a Member State notifies the Commission and the other Member States when its
  competent authority officially confirms (a) presence of a Union quarantine pest not known to
  be present in its territory, (b) presence in a part where it was previously not present, or
  (c) presence in a consignment; by the single authority through the Art. 103 system. The
  consolidated text sets no period for that notification (see Assumptions).
* Art. 12(1): operators informed without delay; Art. 13: the public is informed for priority pests
  in situations (a) and (b).
* Art. 14(1) and (2), Art. 15(1) and (2): professional operators and other persons notify
  immediately, unless the authority decided the notification is not required for a pest known to
  occur in the area. Art. 16: no notification (a) in the infested zone of a containment area,
  (b) in the infested zone where eradication requires eight years or more, during those first
  eight years.
* Art. 17(1): eradication in situations (a) and (b) of Art. 11 unless an Art. 28(2) act provides
  otherwise. Art. 18(1): a demarcated area (infested zone plus buffer zone); Art. 18(3): no buffer
  zone where barriers eliminate or reduce the risk to an acceptable level; Art. 18(4): no
  demarcated area where the pest can be eliminated immediately, subject to a survey.
* Art. 19(1): at least annual survey of each demarcated area; Art. 19(6): not in the infested zone
  for eradication of eight years or more or containment; Art. 19(4): abolition where the survey
  shows freedom and the pest has not been found for a sufficiently long period (no figure in the
  Regulation).
* Art. 22(1): risk-based surveys, not for pests that unequivocally cannot establish or spread;
  Art. 22(3), Art. 24(2), Art. 34(2), Art. 49(6): reports by 30 April of the following year.
  Art. 23(1): multiannual survey programmes of five to 10 years with elements (a) to (e).
  Art. 24(1): annual survey of each priority pest, with the same exemption.
* Art. 25(1): contingency plan per priority pest able to establish; Art. 25(4): within four years
  from the establishment of the list of priority pests, within one year from a later inclusion.
* Art. 29(3): result of the Member State's assessment within two years of official confirmation.
  Art. 30(1) and Annex I, Section 3, Subsection 2: provisional qualification (identity, absence or
  limited presence, establishment and spread, unacceptable impact including at least one direct
  effect of point 4(a) to (g) of Section 1).
* Art. 32(1): protected zone quarantine pest: a quarantine pest present in the Union territory,
  absent from the zone, not a Union quarantine pest; Art. 32(4): boundaries with maps, surveys
  over at least three years, Art. 3 evidence; Art. 32(6): temporary zones with one year of surveys,
  lasting no longer than three years and expiring automatically.
* Art. 35(3) and (4): revocation where surveys were not carried out, no demarcated area within
  three months of confirmation, eradication not successful within 24 months (or a longer period
  set in the implementing act), or gross negligence.
* Art. 36: Union regulated non-quarantine pest: identity, present in the Union, not a Union
  quarantine pest nor an Art. 30(1) pest, transmitted mainly through specific plants for planting,
  unacceptable economic impact on their intended use, feasible measures, listed (Art. 37(2)).
* Art. 37(1): no introduction or movement by professional operators, except within or between
  their premises and for disinfection; Art. 37(7): limitation to listed categories; Art. 37(8):
  prohibition only above a threshold higher than zero where one is set.
* Annex IV (Art. 49): plants or plant products are likely to pose pest risks if at least three
  conditions are met, including at least one of point (1)(a), (b) and (c).
* Art. 65(3): no registration for operators supplying exclusively and directly to final users
  small quantities by means other than distance contracts (Member States may disapply), small
  quantities of seeds other than Art. 72 seeds, transport for another operator, wood packaging
  transport. Art. 66(5): change of name, address or contact details within 30 days.
* Art. 72(1)(a) and second subparagraph, Art. 74(1), Art. 72(5), Art. 75(1): phytosanitary
  certificate for all plants for planting other than seeds and listed items; not where an official
  mark or attestation is required instead, nor for Arts. 46 to 48; travellers' luggage exemption
  for small listed quantities other than plants for planting, not for professional or commercial
  purposes.
* Art. 76: acceptance of certificates: Part A of Annex V, or Part A or B where the goods do not
  originate in the country of dispatch, the re-export certificate accompanied by the original or
  a certified copy; additional declaration and equivalence statement where applicable; an
  official language of the Union; addressed to a Member State NPPO; issued no more than 14 days
  before the goods left the third country; issued by the NPPO or an authorised public officer
  (IPPC parties) or by notified authorities (others); electronic only through IMSOC.
* Art. 78 and Art. 79(1)(a): plant passport for all plants for planting other than seeds and for
  listed items; Art. 79(5): not for Arts. 46, 47, 48 and 75. Art. 80(1) and (5): protected zone
  passport.
* Art. 81(1): no plant passport for direct supply to a final user, except (a) sales through
  distance contracts and (b) items needing a protected zone passport; Art. 81(2): limitation to
  small quantities by delegated act; Art. 81(3) (inserted by 2024/3115): implementing acts may
  disapply point (a) for particular items sold at a distance.
* Art. 82: no plant passport within and between premises of the same registered operator in
  close proximity; approval of the Member States where two or more are concerned.
* Art. 83(1), (2), (4) and Annex VII, Parts A and B: distinct, visible, durable label with
  'Plant Passport' (or 'Plant Passport - PZ' with the pest names or codes), EU flag, A. botanical
  name, B. Member State code and registration number, C. traceability code, D. origin where
  applicable; Art. 83(2) second subparagraph: no traceability code for plants for planting ready
  for sale to final users without risk and not of a listed type (Part A only).
* Art. 84(1) and (2), Art. 85, Art. 86, Art. 87(1): issuance by authorised operators or the
  competent authority after an examination showing compliance with Art. 85 (and Art. 86).
  Art. 89(1): authorisation needs knowledge and traceability systems.
* Arts. 69(4), 87(3)(d), 90(1), 93(5), 94(3), 95(3): records kept for at least three years.
* Art. 113(1): entry into force on the twentieth day following publication (13 December 2016);
  application from 14 December 2019.

## Assumptions
* Art. 4 is applied literally: a Union quarantine pest meets Art. 3 for the Union territory and
  is listed; Art. 5(3) gives the Commission's duty to amend the list when the two diverge.
* Art. 11: the consolidated text (second paragraph as replaced by Regulation 2017/625) fixes no
  period for the Member State's notification, so no deadline is modelled. A finding in a
  consignment is classified under point (c), even if the pest is new to the territory.
* Art. 16(b): the eight years run from the start of the eradication measures.
* Art. 76(2)(c): the 14 days are counted as calendar days between issue and departure (departure
  at most 14 days after issue); issuance after departure is not addressed by that point.
* Art. 81(1): "distance contracts" is not defined in this Regulation; it is an input (read as in
  Article 2(7) of Directive 2011/83/EU). Implementing acts restricting point (b) to particular pests
  are reflected only through the `pzListed` input.
* Art. 81(2) and Art. 75: the small quantity is an input number compared with the cap of the
  delegated or implementing act, if any.
* Qualitative criteria of Annex I and the judgements of the competent authority (immediate
  elimination, barriers, sufficiently long period, gross negligence) are Boolean inputs.

Not modelled: Arts. 1, 7, 8, 10, 19a, 20, 21, 26 to 28, 31, 33, 38 to 48, 50 to 64, 67, 68, 70,
71, 73, 77, 88, 90 to 92, 96 to 112 except the dates and retention periods cited above; the annex
lists themselves.
-/

namespace EuLaw.Agriculture.PlantHealth

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (Language entryIntoForce)

/-! ## Dates (Art. 113) -/

/-- Art. 113(1): publication in OJ L 317 of 23 November 2016. -/
def published : Date := ⟨2016, 11, 23⟩

/-- Art. 113(1), first subparagraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 113(1), second subparagraph: the Regulation applies from 14 December 2019. -/
def applicationDate : Date := ⟨2019, 12, 14⟩

/-- Art. 113(1): entry into force on 13 December 2016. -/
theorem inForce_eq : inForce = ⟨2016, 12, 13⟩ := by decide

/-- Art. 113(1): application follows entry into force. -/
theorem inForce_before_application : inForce < applicationDate := by decide

/-! ## Quarantine pests: Art. 3 and Annex I, Section 1 -/

/-- Annex I, Section 1, point (2): presence of the pest in the territory in question. -/
inductive Presence where
  /-- Point (2)(a): not known to be present. -/
  | notKnownPresent
  /-- Point (2)(b): not known to be present except in a limited part. -/
  | limitedPart
  /-- Point (2)(c): only scarce, irregular, isolated and infrequent presences. -/
  | scarceIrregular
  /-- None of points (2)(a) to (c): widely distributed. -/
  | widelyDistributed
  deriving DecidableEq, Repr

/-- Annex I, Section 1, point (2) and Art. 3(b): one or more of conditions (a) to (c) applies. -/
def Presence.meetsPoint2 : Presence → Bool
  | .widelyDistributed => false
  | _ => true

/-- Annex I, Section 1, point (2), last sentence: in cases (b) and (c) the pest is present but
    not widely distributed. -/
def Presence.presentNotWidely : Presence → Bool
  | .limitedPart | .scarceIrregular => true
  | _ => false

/-- Art. 36(b): the pest is present in the territory. -/
def Presence.present : Presence → Bool
  | .notKnownPresent => false
  | _ => true

/-- Annex I, Section 1, point (3)(a): facts on the capability of entry. -/
structure EntryFacts where
  /-- Entry by natural spread. -/
  naturalSpread : Bool := false
  /-- Point (3)(a)(i): associated with moved plants, plant products or other objects. -/
  associated : Bool := false
  /-- Point (3)(a)(ii): survives transport or storage. -/
  survivesTransport : Bool := false
  /-- Point (3)(a)(iii): may be transferred to a suitable host. -/
  transferable : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, Section 1, point (3)(a): natural spread, or all of conditions (i) to (iii). -/
def EntryFacts.capable (e : EntryFacts) : Bool :=
  e.naturalSpread || (e.associated && e.survivesTransport && e.transferable)

/-- Annex I, Section 1, point (3)(b): facts on the capability of establishment. -/
structure EstablishmentFacts where
  /-- Point (3)(b)(i): hosts and, where relevant, vectors available. -/
  hostsAvailable : Bool := false
  /-- Point (3)(b)(ii): decisive environmental factors favourable. -/
  environmentFavourable : Bool := false
  /-- Point (3)(b)(iii): cultivation practices and control measures favourable. -/
  practicesFavourable : Bool := false
  /-- Point (3)(b)(iv): biology supports establishment. -/
  biologySupports : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, Section 1, point (3)(b): all of conditions (i) to (iv). -/
def EstablishmentFacts.capable (e : EstablishmentFacts) : Bool :=
  e.hostsAvailable && e.environmentFavourable && e.practicesFavourable && e.biologySupports

/-- Annex I, Section 1, point (3)(c): facts on the capability of spread. -/
structure SpreadFacts where
  /-- Point (3)(c)(i). -/
  environmentSuitable : Bool := false
  /-- Point (3)(c)(ii). -/
  barriersInsufficient : Bool := false
  /-- Point (3)(c)(iii). -/
  commoditiesAllowMovement : Bool := false
  /-- Point (3)(c)(iv). -/
  hostsPresent : Bool := false
  /-- Point (3)(c)(v). -/
  practicesFavourable : Bool := false
  /-- Point (3)(c)(vi). -/
  enemiesInsufficient : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, Section 1, point (3)(c): one or more of conditions (i) to (vi). -/
def SpreadFacts.capable (s : SpreadFacts) : Bool :=
  s.environmentSuitable || s.barriersInsufficient || s.commoditiesAllowMovement ||
    s.hostsPresent || s.practicesFavourable || s.enemiesInsufficient

/-- Annex I, Section 1, point (4)(a) to (s): the points on which the impact is assessed. -/
inductive ImpactPoint where
  | cropLosses | controlCosts | replantingCosts | productionPractices | streetTreesParks
  | nativePlantsBiodiversity | otherPests | producerCosts | producerProfits | consumerDemand
  | markets | research | controlSideEffects | natura2000 | ecologicalProcesses
  | restorationCosts | foodSecurity | employment | waterRecreationLandscape
  deriving DecidableEq, Repr

/-- Annex I, Section 3, point (4) of Subsections 1 and 2: the direct effects of points (4)(a)
    to (g) of Section 1. -/
def ImpactPoint.direct : ImpactPoint → Bool
  | .cropLosses | .controlCosts | .replantingCosts | .productionPractices | .streetTreesParks
  | .nativePlantsBiodiversity | .otherPests => true
  | _ => false

/-- Annex I, Section 1, point (4): impact assessment. -/
structure ImpactAssessment where
  /-- Points of (4)(a) to (s) affected. -/
  points : List ImpactPoint := []
  /-- The impact is unacceptable (Art. 3(d)). -/
  unacceptable : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, Section 1, point (4): an unacceptable impact as regards one or more points. -/
def ImpactAssessment.meetsPoint4 (i : ImpactAssessment) : Bool :=
  i.unacceptable && !i.points.isEmpty

/-- Art. 3: assessment of a pest with respect to a defined territory. -/
structure QuarantineAssessment where
  /-- Art. 3(a), Annex I, Section 1, point (1). -/
  identityEstablished : Bool := false
  /-- Art. 3(b), point (2). -/
  presence : Presence := .notKnownPresent
  /-- Art. 3(c), point (3)(a). -/
  entry : EntryFacts := {}
  /-- Art. 3(c), point (3)(b). -/
  establishment : EstablishmentFacts := {}
  /-- Art. 3(c), point (3)(c). -/
  spread : SpreadFacts := {}
  /-- Art. 3(d), point (4). -/
  impact : ImpactAssessment := {}
  /-- Art. 3(e): feasible and effective measures available. -/
  feasibleMeasures : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(a) to (e): a quarantine pest with respect to the territory assessed. -/
def QuarantineAssessment.isQuarantinePest (q : QuarantineAssessment) : Bool :=
  q.identityEstablished && q.presence.meetsPoint2 && q.entry.capable &&
    q.establishment.capable && q.spread.capable && q.impact.meetsPoint4 && q.feasibleMeasures

/-! ## Union quarantine pests, priority pests and RNQPs (Arts. 4 to 6, 36) -/

/-- Annex I, Section 2: the most severe impact on the Union territory. -/
structure SevereImpact where
  /-- Section 2(a): major losses for plants of significant economic value (trees included). -/
  majorEconomicLosses : Bool := false
  /-- Section 2(b)(i): significant employment decrease. -/
  employmentDecrease : Bool := false
  /-- Section 2(b)(ii): significant risks to food security or food safety. -/
  foodSecurity : Bool := false
  /-- Section 2(b)(iii) and (c)(iii): disappearance of or large-scale damage to important trees. -/
  importantTrees : Bool := false
  /-- Section 2(c)(i): significant effects on biodiversity and ecosystem services. -/
  biodiversity : Bool := false
  /-- Section 2(c)(ii): significant long-term increase in plant protection products. -/
  pesticideIncrease : Bool := false
  deriving DecidableEq, Repr

/-- Annex I, Section 2: one or more of points (a) to (c). -/
def SevereImpact.mostSevere (s : SevereImpact) : Bool :=
  s.majorEconomicLosses || s.employmentDecrease || s.foodSecurity || s.importantTrees ||
    s.biodiversity || s.pesticideIncrease

/-- Arts. 4 to 6 and 36: the facts on a pest as regards the Union territory. -/
structure Pest where
  /-- Art. 3 assessed for the Union territory. -/
  union : QuarantineAssessment := {}
  /-- Art. 5(2): in the list of Union quarantine pests. -/
  listedUQP : Bool := false
  /-- Art. 30(1): subject to temporary Union measures. -/
  art30Measures : Bool := false
  /-- Annex I, Section 2. -/
  severe : SevereImpact := {}
  /-- Art. 6(2): in the list of priority pests. -/
  listedPriority : Bool := false
  /-- Art. 36(d), Annex I, Section 4, point (2): transmitted mainly through specific plants for
      planting. -/
  mainlyViaPlantsForPlanting : Bool := false
  /-- Art. 36(e), Annex I, Section 4, point (3). -/
  unacceptableImpactOnIntendedUse : Bool := false
  /-- Art. 36(f). -/
  rnqpMeasuresFeasible : Bool := false
  /-- Art. 37(2): in the list of Union regulated non-quarantine pests. -/
  listedRNQP : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4: a quarantine pest for the Union territory included in the Art. 5(2) list. -/
def Pest.isUnionQuarantinePest (p : Pest) : Bool :=
  p.union.isQuarantinePest && p.listedUQP

/-- Art. 6(1)(a) to (c): priority pest. -/
def Pest.isPriorityPest (p : Pest) : Bool :=
  p.isUnionQuarantinePest && p.union.presence.meetsPoint2 && p.severe.mostSevere &&
    p.listedPriority

/-- Art. 36(a) to (f) and Art. 37(2): Union regulated non-quarantine pest. -/
def Pest.isRNQP (p : Pest) : Bool :=
  p.union.identityEstablished && p.union.presence.present && !p.isUnionQuarantinePest &&
    !p.art30Measures && p.mainlyViaPlantsForPlanting && p.unacceptableImpactOnIntendedUse &&
    p.rnqpMeasuresFeasible && p.listedRNQP

/-- Art. 5(3): amendment of the list of Union quarantine pests. -/
inductive ListAction where
  | add | remove | keep
  deriving DecidableEq, Repr

/-- Art. 5(3): add a pest that fulfils Art. 3 for the Union territory, remove one that no
    longer does. -/
def Pest.art5_3Action (p : Pest) : ListAction :=
  if p.union.isQuarantinePest && !p.listedUQP then .add
  else if !p.union.isQuarantinePest && p.listedUQP then .remove
  else .keep

/-- Art. 6(1)(b): every priority pest is a Union quarantine pest. -/
theorem priority_is_uqp (p : Pest) (h : p.isPriorityPest = true) :
    p.isUnionQuarantinePest = true := by
  revert h
  unfold Pest.isPriorityPest
  cases p.isUnionQuarantinePest <;> simp

/-- Art. 36(c): a Union regulated non-quarantine pest is never a Union quarantine pest. -/
theorem rnqp_not_uqp (p : Pest) (h : p.isRNQP = true) : p.isUnionQuarantinePest = false := by
  revert h
  unfold Pest.isRNQP
  cases p.isUnionQuarantinePest <;> simp

/-- Arts. 6 and 36: the priority and RNQP categories are exclusive. -/
theorem rnqp_not_priority (p : Pest) (h : p.isRNQP = true) : p.isPriorityPest = false := by
  cases hp : p.isPriorityPest
  · rfl
  · have := priority_is_uqp p hp
    rw [rnqp_not_uqp p h] at this
    exact absurd this (by decide)

/-- Art. 3(b): a Union quarantine pest is never widely distributed in the Union territory. -/
theorem uqp_not_widely_distributed (p : Pest) (h : p.isUnionQuarantinePest = true) :
    p.union.presence ≠ .widelyDistributed := by
  intro hw
  simp [Pest.isUnionQuarantinePest, QuarantineAssessment.isQuarantinePest, hw,
    Presence.meetsPoint2] at h

/-- Art. 4: an unlisted pest is not a Union quarantine pest, whatever its risk. -/
theorem unlisted_not_uqp (p : Pest) (h : p.listedUQP = false) :
    p.isUnionQuarantinePest = false := by
  simp [Pest.isUnionQuarantinePest, h]

/-- Annex I, Section 1, point (3)(a): natural spread alone establishes capability of entry. -/
theorem natural_spread_entry (e : EntryFacts) (h : e.naturalSpread = true) : e.capable = true := by
  simp [EntryFacts.capable, h]

/-! ## Provisional qualification: Art. 30(1), Annex I, Section 3, Subsection 2 -/

/-- Art. 30(1) and Annex I, Section 3, Subsection 2: points (1) to (4), the impact including at
    least one direct effect of points (4)(a) to (g) of Section 1. -/
def provisionallyQualifiesUnion (q : QuarantineAssessment) : Bool :=
  q.identityEstablished && q.presence.meetsPoint2 && q.establishment.capable &&
    q.spread.capable && q.impact.unacceptable && q.impact.points.any ImpactPoint.direct

/-! ## Protected zones: Arts. 32 and 35 -/

/-- Art. 32(4)(b) and (6): years of surveys required before the application (three, or one for a
    temporary protected zone). -/
def requiredSurveyYears (temporary : Bool) : Nat := if temporary then 1 else 3

/-- Art. 32: an application to recognise a protected zone. -/
structure PZCandidate where
  /-- Art. 3 assessed for the proposed zone (Art. 32(4)(c)). -/
  zone : QuarantineAssessment := {}
  /-- Art. 32(1): present in the Union territory. -/
  presentInUnion : Bool := false
  /-- Art. 32(1): absent from the territory of the Member State or part concerned. -/
  absentFromZone : Bool := false
  /-- Art. 32(1): already a Union quarantine pest. -/
  isUQP : Bool := false
  /-- Art. 32(4)(a): boundaries with maps. -/
  boundariesWithMaps : Bool := false
  /-- Art. 32(4)(b): full years of surveys preceding the application showing absence. -/
  surveyYears : Nat := 0
  /-- Art. 32(6): temporary protected zone. -/
  temporary : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32(1), (4) and (6): the conditions for recognising the protected zone. -/
def PZCandidate.recognisable (c : PZCandidate) : Bool :=
  decide (requiredSurveyYears c.temporary ≤ c.surveyYears) && c.presentInUnion &&
    c.absentFromZone && !c.isUQP && c.zone.isQuarantinePest && c.boundariesWithMaps

/-- Art. 32(1): a protected zone quarantine pest is never a Union quarantine pest. -/
theorem pz_not_uqp (c : PZCandidate) (h : c.recognisable = true) : c.isUQP = false := by
  revert h
  unfold PZCandidate.recognisable
  cases c.isUQP <;> simp

/-- Art. 32(6): whatever qualifies as a protected zone also qualifies as a temporary one. -/
theorem temporary_weaker (c : PZCandidate) (h : c.recognisable = true) :
    ({ c with temporary := true }).recognisable = true := by
  cases ht : c.temporary <;>
    simp_all [PZCandidate.recognisable, requiredSurveyYears] <;> omega

/-- Art. 32(6), second subparagraph: a temporary protected zone expires automatically three years
    after recognition. -/
def temporaryPZExpiry (recognition : Date) : Date := recognition.addMonths 36

/-- Art. 35(4)(a): end of the three months from official confirmation for the demarcated area. -/
def demarcationDeadline (hol : List Date) (confirmation : Date) : Nat :=
  periodEnd hol confirmation (.months 3)

/-- Art. 35(4)(b): end of the 24 months (or the longer period set in the Art. 32(3) act) for the
    success of eradication. -/
def eradicationDeadline (hol : List Date) (confirmation : Date) (longer : Option Nat) : Nat :=
  periodEnd hol confirmation (.months (max 24 (longer.getD 0)))

/-- Art. 35(3) and (4): an outbreak of the protected zone quarantine pest in the zone. -/
structure PZOutbreak where
  /-- Art. 35(3): the Art. 34 surveys were carried out. -/
  surveysCarriedOut : Bool := true
  /-- Date of the official confirmation of the presence. -/
  confirmed : Date
  /-- Date on which the demarcated area was established, if any. -/
  demarcatedOn : Option Date := none
  /-- Date on which eradication succeeded, if any. -/
  eradicatedOn : Option Date := none
  /-- Art. 35(4)(b): longer period in months set in the implementing act. -/
  longerMonths : Option Nat := none
  /-- Art. 35(4)(c): gross negligence. -/
  grossNegligence : Bool := false
  deriving DecidableEq, Repr

/-- Helper for Art. 35(4)(a) and (b): the step `done` was not taken by day `deadline`, judged on
    `asOf`. -/
def missed (done : Option Date) (deadline : Nat) (asOf : Date) : Bool :=
  match done with
  | some d => decide (deadline < d.toDays)
  | none => decide (deadline < asOf.toDays)

/-- Art. 35(3) and (4): the Commission shall revoke the recognition of the protected zone. -/
def mustRevoke (hol : List Date) (o : PZOutbreak) (asOf : Date) : Bool :=
  !o.surveysCarriedOut ||
    missed o.demarcatedOn (demarcationDeadline hol o.confirmed) asOf ||
    missed o.eradicatedOn (eradicationDeadline hol o.confirmed o.longerMonths) asOf ||
    o.grossNegligence

/-- Art. 35(4)(a): the three months never end before the confirmation. -/
theorem demarcationDeadline_after (hol : List Date) (d : Date) (hd : d.Valid) :
    d.toDays ≤ demarcationDeadline hol d := by
  have h1 := Date.toDays_le_addMonths hd 3
  have h2 := lastDay_le_periodEnd hol d (.months 3)
  simp only [Period.lastDay] at h2
  unfold demarcationDeadline
  omega

/-- Art. 35(4): a step taken in time on any later day is not missed. -/
theorem missed_some_in_time (d : Date) (deadline : Nat) (asOf : Date)
    (h : d.toDays ≤ deadline) : missed (some d) deadline asOf = false := by
  simp [missed]
  omega

/-! ## Union regulated non-quarantine pests on plants for planting: Art. 37 -/

/-- Art. 37(1), (7) and (8): a lot of plants for planting carrying a listed RNQP. -/
structure RNQPLot where
  /-- Incidence of the pest in the lot, in basis points. -/
  incidenceBp : Nat
  /-- Art. 37(8): threshold in basis points set in the list, if any. -/
  threshold : Option Nat := none
  /-- Art. 37(7): the lot belongs to a category covered by the prohibition. -/
  categoryCovered : Bool := true
  /-- Art. 37(1)(a): movement within or between the operator's premises. -/
  withinPremises : Bool := false
  /-- Art. 37(1)(b): movement necessary for disinfection. -/
  forDisinfection : Bool := false
  deriving DecidableEq, Repr

/-- Art. 37(1), (7) and (8): the professional operator may not introduce or move the lot. -/
def art37Prohibited (l : RNQPLot) : Bool :=
  l.categoryCovered && !l.withinPremises && !l.forDisinfection &&
    decide (l.threshold.getD 0 < l.incidenceBp)

/-- Art. 37(8): the prohibition is monotone in the incidence of the pest. -/
theorem art37_mono (l : RNQPLot) (x : Nat) (hx : l.incidenceBp ≤ x)
    (h : art37Prohibited l = true) : art37Prohibited { l with incidenceBp := x } = true := by
  simp_all [art37Prohibited]
  omega

/-- Art. 37(1) and (8): without a threshold, any incidence above zero is prohibited. -/
theorem art37_zero_tolerance (l : RNQPLot) (h1 : l.threshold = none)
    (h2 : l.categoryCovered = true) (h3 : l.withinPremises = false)
    (h4 : l.forDisinfection = false) (h5 : 0 < l.incidenceBp) : art37Prohibited l = true := by
  simp [art37Prohibited, h1, h2, h3, h4, h5]

/-! ## Notification and eradication: Arts. 9, 11 to 19 -/

/-- Art. 9(1) and (2): pests for which an imminent danger must be notified immediately. -/
def imminentDangerNotifiable (isUQP art30 mayQualify : Bool) : Bool :=
  isUQP || art30 || mayQualify

/-- Art. 11, points (a) to (c): the situations notified by the Member State. -/
inductive Art11Situation where
  /-- Point (a): not known to be present in the territory. -/
  | newToTerritory
  /-- Point (b): a part of the territory where it was previously not present. -/
  | newPart
  /-- Point (c): in a consignment introduced, to be introduced or moved. -/
  | consignment
  deriving DecidableEq, Repr

/-- Art. 11: a finding by the competent authority. -/
structure Finding where
  /-- Art. 10: officially confirmed. -/
  confirmed : Bool := true
  /-- The pest is a Union quarantine pest (Art. 4). -/
  isUQP : Bool := true
  /-- Known to be present in the Member State's territory before. -/
  knownInTerritory : Bool := false
  /-- Previously present in the part of the territory concerned. -/
  presentInPartBefore : Bool := false
  /-- Found in a consignment. -/
  inConsignment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11: the situation, if any, that must be notified. -/
def Finding.situation (f : Finding) : Option Art11Situation :=
  if !(f.confirmed && f.isUQP) then none
  else if f.inConsignment then some .consignment
  else if !f.knownInTerritory then some .newToTerritory
  else if !f.presentInPartBefore then some .newPart
  else none

/-- Art. 11, first paragraph: the Member State must notify the Commission and the other Member
    States (by the single authority, through the Art. 103 system). -/
def Finding.mustNotify (f : Finding) : Bool := f.situation.isSome

/-- Art. 17(1), Art. 18(1) and Art. 13: situations (a) and (b) of Art. 11. -/
def Finding.inTerritory (f : Finding) : Bool :=
  match f.situation with
  | some .newToTerritory | some .newPart => true
  | _ => false

/-- Art. 17(1): eradication, unless an Art. 28(2) containment act provides otherwise. -/
def Finding.mustEradicate (f : Finding) (containmentAct : Bool) : Bool :=
  f.inTerritory && !containmentAct

/-- Art. 13: the public is informed where a priority pest is confirmed in situation (a) or (b). -/
def Finding.informPublic (f : Finding) (isPriority : Bool) : Bool :=
  f.inTerritory && isPriority

/-- Art. 18(1) and (4): outcome as regards the demarcated area. -/
inductive Demarcation where
  /-- Art. 18(1): a demarcated area is established immediately. -/
  | required
  /-- Art. 18(4): the authority may refrain, and decides after a survey. -/
  | surveyFirst
  /-- Not a situation of Art. 11(a) or (b). -/
  | notRequired
  deriving DecidableEq, Repr

/-- Art. 18(1) and (4). -/
def Finding.demarcation (f : Finding) (immediatelyEliminable : Bool) : Demarcation :=
  if f.inTerritory then (if immediatelyEliminable then .surveyFirst else .required)
  else .notRequired

/-- Art. 18(1) and (3): a buffer zone surrounds the infested zone unless barriers eliminate the
    risk of spread or reduce it to an acceptable level. -/
def bufferZoneRequired (barriers : Bool) : Bool := !barriers

/-- Art. 16: zone status of the place of the finding. -/
inductive ZoneStatus where
  /-- Outside any infested zone. -/
  | outside
  /-- Art. 16(a): infested zone of a demarcated area established for containment. -/
  | infestedContainment
  /-- Art. 16(b): infested zone, eradication requiring eight years or more, started on the date. -/
  | infestedLongEradication (start : Date)
  /-- Infested zone under other eradication measures. -/
  | infestedOther
  deriving DecidableEq, Repr

/-- Art. 16(a) and (b): the notification obligations of Arts. 14 and 15 do not apply. -/
def art16Derogation : ZoneStatus → Date → Bool
  | .infestedContainment, _ => true
  | .infestedLongEradication start, d => decide (d.toDays < (start.addMonths 96).toDays)
  | _, _ => false

/-- Art. 14(1) and (2), Art. 15(1) and (2), Art. 16: immediate notification by a professional
    operator (or any other person) who suspects or becomes aware of the pest. -/
def mustNotifyAuthority (awareOrSuspects waivedKnownInArea : Bool) (z : ZoneStatus)
    (asOf : Date) : Bool :=
  awareOrSuspects && !waivedKnownInArea && !art16Derogation z asOf

/-- Art. 16(b): the derogation ends after the first eight years of eradication. -/
theorem art16b_expires (start d : Date) (h : (start.addMonths 96).toDays ≤ d.toDays) :
    art16Derogation (.infestedLongEradication start) d = false := by
  simpa [art16Derogation] using h

/-- Arts. 14 and 16: outside infested zones, an aware operator must notify unless waived. -/
theorem notify_outside (d : Date) :
    mustNotifyAuthority true false .outside d = true := rfl

/-- Art. 19(1) and (6): zones of a demarcated area. -/
inductive Zone where
  | infested | buffer
  deriving DecidableEq, Repr

/-- Art. 19(1) and (6): an annual survey is required in the zone. -/
def annualSurveyRequired (z : Zone) (longEradication containment : Bool) : Bool :=
  match z with
  | .buffer => true
  | .infested => !(longEradication || containment)

/-- Art. 19(4): the demarcated area may be abolished where the survey shows freedom and the
    pest has not been found for a sufficiently long period. -/
def mayAbolish (surveyShowsFree sufficientlyLongPeriod : Bool) : Bool :=
  surveyShowsFree && sufficientlyLongPeriod

/-! ## Surveys and plans: Arts. 22 to 25, 29 -/

/-- Art. 22(3), Art. 24(2), Art. 34(2), Art. 49(6) and Art. 66(5): 30 April of the year after the
    reference year. -/
def annualReportDeadline (year : Nat) : Date := ⟨year + 1, 4, 30⟩

/-- Art. 22(1) and Art. 24(1): survey duty, not for pests that unequivocally cannot establish or
    spread in the Member State. -/
def surveyDue (regulated cannotEstablish : Bool) : Bool := regulated && !cannotEstablish

/-- Art. 23(1): the elements (a) to (e) of a multiannual survey programme. -/
structure SurveyProgramme where
  /-- Duration in years. -/
  years : Nat
  /-- Points (a) to (e) all included. -/
  elementsAtoE : Bool := true
  deriving DecidableEq, Repr

/-- Art. 23(1), third subparagraph: programmes for five to 10 years with elements (a) to (e). -/
def SurveyProgramme.valid (s : SurveyProgramme) : Bool :=
  decide (5 ≤ s.years) && decide (s.years ≤ 10) && s.elementsAtoE

/-- Art. 25(4): deadline for the contingency plan: four years from the establishment of the list
    of priority pests, or one year from the later inclusion of the pest. -/
def contingencyPlanDeadline (hol : List Date) (listEstablished : Date)
    (laterInclusion : Option Date) : Nat :=
  match laterInclusion with
  | none => periodEnd hol listEstablished (.years 4)
  | some d => periodEnd hol d (.years 1)

/-- Art. 29(3): the Member State notifies the result of its assessment within two years of the
    official confirmation. -/
def art29AssessmentDeadline (hol : List Date) (confirmation : Date) : Nat :=
  periodEnd hol confirmation (.years 2)

/-! ## Annex IV: plants likely to pose newly identified pest risks (Art. 49) -/

/-- Annex IV, points (1)(a) to (e) and (2)(a), (b). -/
structure AnnexIVFacts where
  /-- (1)(a): genus or family commonly hosting regulated quarantine pests. -/
  hostsQuarantinePests : Bool := false
  /-- (1)(b): genus or family hosting pests with major impact. -/
  hostsMajorImpactPests : Bool := false
  /-- (1)(c): latent pests (latency of at least three months). -/
  latentPests : Bool := false
  /-- (1)(d): grown outdoors. -/
  grownOutdoors : Bool := false
  /-- (1)(e): not shipped in closed containers. -/
  notClosedContainers : Bool := false
  /-- (2)(a): repetitive interception notifications. -/
  repetitiveInterceptions : Bool := false
  /-- (2)(b): third country not a contracting party to the IPPC. -/
  nonIPPC : Bool := false
  deriving DecidableEq, Repr

/-- Helper for Annex IV: number of conditions met. -/
def countTrue (bs : List Bool) : Nat := (bs.filter id).length

/-- Annex IV: at least three conditions, including at least one of point (1)(a), (b) and (c). -/
def AnnexIVFacts.likelyRisk (f : AnnexIVFacts) : Bool :=
  decide (3 ≤ countTrue [f.hostsQuarantinePests, f.hostsMajorImpactPests, f.latentPests,
    f.grownOutdoors, f.notClosedContainers, f.repetitiveInterceptions, f.nonIPPC]) &&
  (f.hostsQuarantinePests || f.hostsMajorImpactPests || f.latentPests)

/-- Annex IV: without one of points (1)(a) to (c), the other four conditions never suffice. -/
theorem annexIV_needs_characteristic (f : AnnexIVFacts) (ha : f.hostsQuarantinePests = false)
    (hb : f.hostsMajorImpactPests = false) (hc : f.latentPests = false) :
    f.likelyRisk = false := by
  simp [AnnexIVFacts.likelyRisk, ha, hb, hc]

/-! ## Registration of professional operators: Arts. 65 and 66 -/

/-- Art. 65(1) and (3): a professional operator. -/
structure Operator where
  /-- Art. 65(1): falls within one of the categories (a) to (e) or a national category. -/
  inScope : Bool := true
  /-- Art. 65(3)(a), (b): supplies exclusively and directly to final users small quantities. -/
  smallDirectToFinalUsers : Bool := false
  /-- Art. 65(3)(a): sells through distance contracts. -/
  distanceSales : Bool := false
  /-- Art. 65(3)(b): supplies only seeds other than those subject to Art. 72. -/
  seedsOnly : Bool := false
  /-- Art. 65(3)(c): only transports for another professional operator. -/
  transportOnly : Bool := false
  /-- Art. 65(3)(d): only transports objects using wood packaging material. -/
  woodPackagingTransportOnly : Bool := false
  /-- Art. 65(3), second subparagraph: the Member State disapplies point (a). -/
  pointADisapplied : Bool := false
  deriving DecidableEq, Repr

/-- Art. 65(3)(a) to (d): exemption from registration. -/
def Operator.exempt (o : Operator) : Bool :=
  (o.smallDirectToFinalUsers && !o.distanceSales && !o.pointADisapplied) ||
    (o.smallDirectToFinalUsers && o.seedsOnly) || o.transportOnly || o.woodPackagingTransportOnly

/-- Art. 65(1) and (3): the operator must be registered. -/
def Operator.mustRegister (o : Operator) : Bool := o.inScope && !o.exempt

/-- Art. 65(3)(a): a distance seller of plants is not exempted by point (a). -/
theorem distance_seller_must_register (o : Operator) (h1 : o.inScope = true)
    (h2 : o.distanceSales = true) (h3 : o.seedsOnly = false) (h4 : o.transportOnly = false)
    (h5 : o.woodPackagingTransportOnly = false) : o.mustRegister = true := by
  simp [Operator.mustRegister, Operator.exempt, h1, h2, h3, h4, h5]

/-- Art. 66(5), second subparagraph: update of the data of Art. 66(2)(a) no later than 30 days
    after the change. -/
def contactUpdateDeadline (hol : List Date) (change : Date) : Nat :=
  periodEnd hol change (.days 30)

/-! ## Phytosanitary certificates: Arts. 71 to 76 -/

/-- Arts. 72(1)(a) and 79(1)(a): kinds of plants, plant products and other objects. -/
inductive Commodity where
  /-- Art. 2(4): plants for planting, other than seeds. -/
  | plantsForPlanting
  /-- Seeds. -/
  | seeds
  /-- Other plants, plant products and other objects. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 72 to 75: a consignment introduced into the Union territory. -/
structure Introduction where
  commodity : Commodity
  /-- Art. 72(1)(b) to (f), Art. 73: listed. -/
  listedArt72 : Bool := false
  /-- Art. 74(1): listed for the protected zone of destination. -/
  listedArt74 : Bool := false
  /-- Art. 72(1), second subparagraph, Art. 74(1), last subparagraph: official mark or
      attestation required instead. -/
  markInstead : Bool := false
  /-- Art. 72(5), Art. 74(5): subject to Arts. 46 to 48 (or 56 to 58). -/
  specialRegime : Bool := false
  /-- Art. 75(1)(a): part of travellers' personal luggage. -/
  luggage : Bool := false
  /-- Art. 75(1)(b): not for professional or commercial purposes. -/
  nonCommercial : Bool := false
  /-- Art. 75(1)(c) and (2): listed, with its maximum quantity if any. -/
  listedArt75 : Bool := false
  /-- Art. 75(2): maximum quantity. -/
  maxQuantity : Option Nat := none
  /-- Quantity carried. -/
  quantity : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 75(1): travellers' luggage exemption, never for plants for planting. -/
def Introduction.luggageExempt (i : Introduction) : Bool :=
  i.commodity != .plantsForPlanting && i.luggage && i.nonCommercial && i.listedArt75 &&
    decide (i.quantity ≤ i.maxQuantity.getD i.quantity)

/-- Arts. 72(1), 72(5), 74(1), 74(5) and 75(1): a phytosanitary certificate is required. -/
def Introduction.certificateRequired (i : Introduction) : Bool :=
  (i.commodity == .plantsForPlanting || i.listedArt72 || i.listedArt74) && !i.markInstead &&
    !i.specialRegime && !i.luggageExempt

/-- Arts. 72(1)(a) and 75(1): plants for planting in a traveller's luggage still need a
    phytosanitary certificate. -/
theorem plantsForPlanting_need_certificate (i : Introduction)
    (h1 : i.commodity = .plantsForPlanting) (h2 : i.markInstead = false)
    (h3 : i.specialRegime = false) : i.certificateRequired = true := by
  simp [Introduction.certificateRequired, Introduction.luggageExempt, h1, h2, h3]

/-- Art. 76(1): forms of Annex V. -/
inductive CertForm where
  /-- Part A: phytosanitary certificate for export. -/
  | partA
  /-- Part B: phytosanitary certificate for re-export. -/
  | partB
  deriving DecidableEq, Repr

/-- Art. 76: a phytosanitary certificate presented on introduction. -/
structure Certificate where
  form : CertForm := .partA
  /-- Art. 76(1): the goods do not originate in the third country of dispatch. -/
  notOriginCountry : Bool := false
  /-- Art. 76(1), third subparagraph: original export certificate or certified copy attached. -/
  originalAttached : Bool := false
  /-- Arts. 71(2) and 76(1): additional declaration needed. -/
  additionalDeclarationNeeded : Bool := false
  /-- The additional declaration is present and correct. -/
  additionalDeclarationCorrect : Bool := false
  /-- Arts. 71(3) and 76(1): equivalence statement needed. -/
  equivalenceNeeded : Bool := false
  /-- The equivalence statement is present. -/
  equivalencePresent : Bool := false
  /-- Art. 76(2)(a): official languages of the Union in which it is issued. -/
  euLanguages : List Language := [.en]
  /-- Art. 76(2)(b): addressed to the NPPO of a Member State. -/
  addressedToNPPO : Bool := true
  /-- Art. 76(2)(c): date of issue. -/
  issued : Date
  /-- Art. 76(2)(c): date on which the goods left the third country. -/
  departure : Date
  /-- Art. 76(3) and (4): the third country is a contracting party to the IPPC. -/
  ippcParty : Bool := true
  /-- Art. 76(3): issued by the NPPO or an authorised public officer. -/
  byNPPO : Bool := true
  /-- Art. 76(4): issued by authorities notified to the Commission. -/
  byNotifiedAuthority : Bool := false
  /-- Art. 76(5): electronic certificate. -/
  electronic : Bool := false
  /-- Art. 76(5): provided through or in exchange with IMSOC. -/
  viaIMSOC : Bool := false
  deriving DecidableEq, Repr

/-- Art. 76(2)(c): issued no more than 14 days before the goods left the third country. -/
def Certificate.withinFourteenDays (c : Certificate) : Bool :=
  decide (c.departure.toDays ≤ c.issued.toDays + 14)

/-- Art. 76(1): Part A always; Part B only where the goods do not originate in the country of
    dispatch and with the original attached. -/
def Certificate.formOk (c : Certificate) : Bool :=
  match c.form with
  | .partA => true
  | .partB => c.notOriginCountry && c.originalAttached

/-- Art. 76(1) to (5): the competent authority may accept the certificate. -/
def Certificate.acceptable (c : Certificate) : Bool :=
  c.withinFourteenDays && c.formOk &&
    (!c.additionalDeclarationNeeded || c.additionalDeclarationCorrect) &&
    (!c.equivalenceNeeded || c.equivalencePresent) && !c.euLanguages.isEmpty &&
    c.addressedToNPPO && (if c.ippcParty then c.byNPPO else c.byNotifiedAuthority) &&
    (!c.electronic || c.viaIMSOC)

/-- Art. 76(2)(c): a certificate issued 15 days before departure is never accepted. -/
theorem fifteen_days_rejected (c : Certificate)
    (h : c.departure.toDays = c.issued.toDays + 15) : c.acceptable = false := by
  simp [Certificate.acceptable, Certificate.withinFourteenDays, h]

/-- Art. 76(2)(a): a certificate in no official language of the Union is never accepted. -/
theorem no_eu_language_rejected (c : Certificate) (h : c.euLanguages = []) :
    c.acceptable = false := by
  simp [Certificate.acceptable, h]

/-! ## Plant passports: Arts. 78 to 95 -/

/-- Arts. 78 to 82: a movement of plants, plant products or other objects within the Union. -/
structure Movement where
  commodity : Commodity
  /-- Art. 79(1)(b) to (e): listed in the plant passport implementing act. -/
  listedArt79 : Bool := false
  /-- Art. 80(1): listed for introduction into or movement within the protected zone concerned. -/
  pzListed : Bool := false
  /-- Art. 79(5): subject to Arts. 46, 47, 48 or 75. -/
  exemptArt79_5 : Bool := false
  /-- Art. 80(5): subject to Arts. 56, 57 or 58. -/
  exemptArt80_5 : Bool := false
  /-- Art. 81(1): supplied directly to a final user (Art. 2(12)). -/
  toFinalUser : Bool := false
  /-- Art. 81(1)(a): by means of sales through a distance contract. -/
  distanceContract : Bool := false
  /-- Art. 81(3): an implementing act disapplies point (a) for this item. -/
  art81_3Act : Bool := false
  /-- Art. 81(2): small quantity cap set by delegated act, if any. -/
  smallQuantityCap : Option Nat := none
  /-- Quantity supplied in the period of the cap. -/
  quantity : Nat := 0
  /-- Art. 82: within or between premises of the same registered operator in close proximity. -/
  samePremisesClose : Bool := false
  /-- Art. 82, third subparagraph: the premises are in two or more Member States. -/
  crossBorder : Bool := false
  /-- Art. 82, third subparagraph: approval of the Member States concerned. -/
  crossBorderApproved : Bool := false
  deriving DecidableEq, Repr

/-- Art. 79(1)(a) to (e): the item is in the plant passport list (all plants for planting other
    than seeds are). -/
def Movement.unionListed (m : Movement) : Bool :=
  m.commodity == .plantsForPlanting || m.listedArt79

/-- Art. 81(1) and (2): exception for direct supply to final users, with its two exclusions,
    the Art. 81(3) carve-out and any small quantity cap. -/
def Movement.finalUserException (m : Movement) : Bool :=
  m.toFinalUser && (!m.distanceContract || m.art81_3Act) && !m.pzListed &&
    decide (m.quantity ≤ m.smallQuantityCap.getD m.quantity)

/-- Art. 82: exception for movements within and between premises of a registered operator. -/
def Movement.premisesException (m : Movement) : Bool :=
  m.samePremisesClose && (!m.crossBorder || m.crossBorderApproved)

/-- Arts. 78, 80 and 83(2), (4): the plant passport needed for a movement. -/
inductive PassportKind where
  /-- No plant passport required. -/
  | notRequired
  /-- Plant passport for movement within the Union territory (Annex VII, Part A). -/
  | union
  /-- Plant passport for protected zones (Annex VII, Part B). -/
  | protectedZone
  deriving DecidableEq, Repr

/-- Arts. 79 to 82: the plant passport required. -/
def Movement.requiredPassport (m : Movement) : PassportKind :=
  if m.finalUserException || m.premisesException then .notRequired
  else if m.pzListed && !m.exemptArt80_5 then .protectedZone
  else if m.unionListed && !m.exemptArt79_5 then .union
  else .notRequired

/-- Art. 81(1)(a): unless an Art. 81(3) act provides otherwise, the final user exception never
    applies to sales through distance contracts. -/
theorem distance_sale_no_exception (m : Movement) (hd : m.distanceContract = true)
    (hc : m.art81_3Act = false) : m.finalUserException = false := by
  simp [Movement.finalUserException, hd, hc]

/-- Arts. 79(1) and 81(1)(a): a plant for planting sold to a final user at a distance needs a
    plant passport (outside Arts. 79(5), 81(3) and 82). -/
theorem distance_sale_requires_passport (m : Movement) (hd : m.distanceContract = true)
    (hc : m.art81_3Act = false) (hp : m.premisesException = false)
    (hl : m.unionListed = true) (hx : m.exemptArt79_5 = false) :
    m.requiredPassport ≠ .notRequired := by
  unfold Movement.requiredPassport
  rw [distance_sale_no_exception m hd hc, hp]
  cases hz : m.pzListed <;> cases he : m.exemptArt80_5 <;> simp [hl, hx]

/-- Art. 81(1)(b): the final user exception never applies where a protected zone passport is
    required. -/
theorem pz_no_final_user_exception (m : Movement) (h : m.pzListed = true) :
    m.finalUserException = false := by
  simp [Movement.finalUserException, h]

/-- Art. 81(3): counterexample to an unconditional distance-sale rule: with an implementing act
    under Art. 81(3), a distance sale to a final user can be exempted. -/
theorem art81_3_counterexample :
    ({ commodity := .plantsForPlanting, toFinalUser := true, distanceContract := true,
       art81_3Act := true } : Movement).requiredPassport = .notRequired := by decide

/-- Art. 81(1): non-vacuity: a plant for planting sold over the counter to a home gardener
    needs no plant passport, and the same plant moved to a professional does. -/
theorem over_the_counter_witness :
    ({ commodity := .plantsForPlanting, toFinalUser := true } : Movement).requiredPassport
      = .notRequired ∧
    ({ commodity := .plantsForPlanting } : Movement).requiredPassport = .union := by decide

/-- Art. 83(1), (2), (4) and Annex VII, Parts A and B: elements of a plant passport label. -/
structure PassportLabel where
  /-- Art. 83(1): distinct label. -/
  distinct : Bool := true
  /-- Art. 83(1): visible, legible, unchangeable and durable. -/
  visibleDurable : Bool := true
  /-- Parts A and B, point (1)(a): 'Plant Passport' or 'Plant Passport - PZ' in the upper right
      corner, in an official language and in English. -/
  heading : Bool := true
  /-- Part B, point (1)(b): names or codes of the protected zone quarantine pests. -/
  pzPests : Bool := false
  /-- Flag of the Union in the upper left corner. -/
  euFlag : Bool := true
  /-- 'A.': botanical name. -/
  botanicalName : Bool := true
  /-- 'B.': Member State code, hyphen, registration number. -/
  registration : Bool := true
  /-- 'C.': traceability code. -/
  traceabilityCode : Bool := true
  /-- 'D.': origin, where applicable. -/
  origin : Bool := true
  deriving DecidableEq, Repr

/-- Art. 83(2), second subparagraph: no traceability code for plants for planting ready for sale
    to final users without risk and not of a type listed under Art. 83(3). -/
def traceabilityExempt (readyForFinalUsers noRisk listedArt83_3 : Bool) : Bool :=
  readyForFinalUsers && noRisk && !listedArt83_3

/-- Art. 83(1), (2) and (4), Annex VII, Parts A and B: the label complies for the kind required. -/
def labelCompliant (k : PassportKind) (l : PassportLabel) (exempt : Bool) : Bool :=
  let common := l.distinct && l.visibleDurable && l.heading && l.euFlag && l.botanicalName &&
    l.registration && l.origin
  match k with
  | .notRequired => true
  | .union => common && (l.traceabilityCode || exempt)
  | .protectedZone => common && l.pzPests && l.traceabilityCode

/-- Art. 83(2): the traceability code exemption applies only to Part A; a protected zone
    passport without a traceability code is never compliant. -/
theorem pz_label_needs_traceability (l : PassportLabel) (e : Bool)
    (h : l.traceabilityCode = false) : labelCompliant .protectedZone l e = false := by
  simp [labelCompliant, h]

/-- Arts. 85 and 86: substantive requirements for a plant passport. -/
structure PassportConditions where
  /-- Art. 85(a): free from Union quarantine pests and Art. 30(1) pests. -/
  freeOfUQP : Bool := true
  /-- Art. 85(b): Art. 37(1) and (4). -/
  rnqpCompliant : Bool := true
  /-- Art. 85(c): Art. 41(2) and (3). -/
  specialRequirements : Bool := true
  /-- Art. 85(d) and (e): Union and eradication measures. -/
  measuresComplied : Bool := true
  /-- Art. 86(1)(a): free from the protected zone quarantine pest. -/
  freeOfPZPest : Bool := true
  /-- Art. 86(1)(b): Art. 54(2) and (3). -/
  pzRequirements : Bool := true
  /-- Art. 86(2): originates in a demarcated area in the protected zone and may host the pest. -/
  fromDemarcatedArea : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 84(1), (2), 85, 86 and 87(1): the plant passport may be issued by an authorised operator
    or the competent authority after an examination. -/
def mayIssue (k : PassportKind) (c : PassportConditions) (issuerAuthorised examined : Bool) :
    Bool :=
  let art85 := c.freeOfUQP && c.rnqpCompliant && c.specialRequirements && c.measuresComplied
  issuerAuthorised && examined &&
    match k with
    | .notRequired => true
    | .union => art85
    | .protectedZone => art85 && c.freeOfPZPest && c.pzRequirements && !c.fromDemarcatedArea

/-- Art. 86: a protected zone passport presupposes the Art. 85 requirements. -/
theorem pz_issue_implies_union (c : PassportConditions) (a e : Bool)
    (h : mayIssue .protectedZone c a e = true) : mayIssue .union c a e = true := by
  simp_all [mayIssue]

/-- Art. 89(1): authorisation to issue plant passports (knowledge for Art. 87 examinations and
    traceability systems under Arts. 69 and 70). -/
def authorisable (knowledge traceabilitySystems : Bool) : Bool := knowledge && traceabilitySystems

/-- Arts. 69(4), 87(3)(d), 90(1), 93(5), 94(3) and 95(3): records are kept at least until three
    years after the reference date. -/
def retentionEnd (d : Date) : Date := d.addMonths 36

/-- Arts. 69(4) and 87(3)(d): the retention period never ends before it starts. -/
theorem retentionEnd_after (d : Date) (hd : d.Valid) : d.toDays ≤ (retentionEnd d).toDays :=
  Date.toDays_le_addMonths hd 36

end EuLaw.Agriculture.PlantHealth
