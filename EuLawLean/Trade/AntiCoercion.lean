import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2023/2675: the Anti-Coercion Instrument

Regulation (EU) 2023/2675 of the European Parliament and of the Council of 22 November 2023 on
the protection of the Union and its Member States from economic coercion by third countries,
OJ L, 2023/2675, 7.12.2023, ELI: http://data.europa.eu/eli/reg/2023/2675/oj.

Version used: consolidated text 02023R2675-20231207, checked on 11 December 2026. CELLAR records
no amending act. The consolidated text incorporates a corrigendum (OJ L, 10.7.2024), which only
adds "(Text with EEA relevance)" to the title. No judgment of the Court of Justice is linked to
the act. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter (deterrence, cessation, response measures as a last resort, reparation).
* Art. 2(1): economic coercion exists where a third country applies or threatens to apply a
  third-country measure affecting trade or investment in order to prevent or obtain the
  cessation, modification or adoption of a particular act by the Union or a Member State,
  thereby interfering in their legitimate sovereign choices.
* Art. 2(2): the Commission and the Council take into account five factors, points (a) to (e).
* Art. 3: definitions of third-country measure, particular act, injury to the Union and third
  country (any State, separate customs territory or other subject of international law, other
  than the Union or a Member State).
* Art. 4: examination on the Commission's own initiative or on a duly substantiated request; it
  "shall normally not exceed 4 months" (Art. 4(2)); the third country is notified if a notice
  inviting information is published (Art. 4(4)). The four months are in Art. 4, not Art. 3
  (Art. 3 holds the definitions).
* Art. 5: proposal for a Council implementing act; indicative period for the Art. 8(1)
  assessment of at most 6 months unless a duly justified longer period is necessary
  (Art. 5(1)); request for reparation (Art. 5(2), 5(10)); qualified majority (Art. 5(5)); the
  Council acts within 8 weeks, may act later if it informs the Commission of the delay and its
  reasons, and the total period normally does not exceed 10 weeks (Art. 5(6)).
* Art. 6: consultations, with direct negotiations, international adjudication, mediation,
  conciliation or good offices as options.
* Art. 7: international cooperation with other affected third countries.
* Art. 8(1): the Commission adopts response measures where (a) Arts. 5 and 6 have not led within
  a reasonable period to cessation and, where requested, reparation, (b) measures are necessary
  and (c) they are in the Union interest (Art. 9); examination procedure (Art. 18(2)).
* Art. 8(2) and Annex I: the ten points of the list of response measures (point 4 has two
  options). Annex I point 4(a): exclusion of tenders made up of more than 50 % of goods or
  services of the third country, unless a lower percentage is necessary.
* Art. 8(3): measures of general application or measures on persons connected to the
  government; Art. 8(4): non-performance of international obligations only insofar as the
  third-country measure is an internationally wrongful act.
* Art. 8(6): deferred date of application not later than 3 months from adoption, unless
  specific circumstances justify a later date; Art. 8(8) further deferral; Art. 8(9) repeal if
  coercion ceases before application; Art. 8(11) a threat: application from the day the measure
  is applied.
* Art. 9: Union interest, primarily the ability to make sovereign choices free from coercion.
* Art. 10(1): persons connected or linked to the government: more than 50 % of the equity or of
  the voting rights, power to appoint a majority of directors or legally direct, exclusive or
  special rights, acting on behalf of the government; Art. 10(2), (3): information and notice.
* Art. 11: proportionality (not exceeding the level of injury), criteria (a) to (h) with
  preference for (a) and (b), the hierarchy for authorisation procedures (Art. 11(3)), and
  measures on Union-established services and investment (Art. 11(4)).
* Art. 12: suspension (Art. 12(2)), amendment, termination on five grounds (Art. 12(4)),
  urgency acts in force for at most 2 months (Art. 12(5), procedure of Art. 18(3)).
* Art. 13: information gathering mandatory before adoption or amendment, optional before
  suspension or termination.
* Art. 15: confidentiality requests with a non-confidential summary or reasons.
* Art. 16 and Annex II: origin and nationality; "owned" means more than 50 % of the equity.
* Art. 17: delegation for 5 years from 27 December 2023, report 9 months before the end,
  opposition to tacit extension 3 months before, objection period 2 months extendable by 2.
* Art. 18: examination procedure in which "no opinion" bars adoption (Art. 18(2) second
  subparagraph), and Art. 8 of Regulation 182/2011 for urgency (Art. 18(3)).
* Art. 19: evaluation within 6 months of termination; review no later than 3 years after the
  first Art. 5 implementing act or by 27 December 2028, whichever is earlier, then every 5
  years.
* Art. 20: entry into force on the twentieth day following publication (7 December 2023), i.e.
  27 December 2023, the date used in Art. 17(2).

## Assumptions

* Art. 2(2): the factors are recorded inputs; whether each was taken into account is checked,
  not how they are weighed. Points (a) to (c) are read as pointing towards coercion and points
  (d) and (e) against it; this direction is informative only and decides nothing.
* Art. 2(1): the "interference in legitimate sovereign choices" is an input, as are the aim and
  the effect on trade or investment.
* Art. 5(5): the Council acts on a Commission proposal, so the ordinary qualified majority of
  Art. 16(4) TEU applies, also to amendments of the proposal (not Art. 238(2) TFEU); all Member
  States take part.
* Time limits for action (Arts. 4(2), 5(6), 17(6), 19(2)) are counted with Regulation 1182/71
  and end on a working day. The deferred date of application (Art. 8(6)), the urgency validity
  (Art. 12(5)) and the dates of Art. 17(2) and 19(3) are calendar anniversaries (`addMonths`).
* "9 months before the end of the five-year period" and "3 months before" are counted as 51 and
  57 months from 27 December 2023.
* Art. 10(1)(b) is read as: exclusive or special rights granted by the government, together
  with either a sector where the government limits the number of suppliers or buyers or
  permission to engage in anticompetitive practices.
* Annex I point 4(a): the proviso on Union commitments under the GPA is read as a condition of
  any tender-based exclusion, and a lower percentage needs exceptional circumstances.
* Necessity, Union interest, reasonable period and similar qualitative findings are Boolean
  inputs (those articles are therefore only partly covered).
-/

namespace EuLaw.Trade.AntiCoercion

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Definitions (Art. 3) and economic coercion (Art. 2) -/

/-- Art. 3(4): the subjects relevant to the definition of a third country. -/
inductive Actor where
  /-- The Union. -/
  | union
  /-- A Member State. -/
  | memberState
  /-- A State that is not a Member State. -/
  | nonMemberState
  /-- A separate customs territory. -/
  | separateCustomsTerritory
  /-- Another subject of international law. -/
  | otherSubject
  deriving DecidableEq, Repr

/-- Art. 3(4): a third country is any State, separate customs territory or other subject of
international law, other than the Union or a Member State. -/
def Actor.isThirdCountry : Actor → Bool
  | .union | .memberState => false
  | .nonMemberState | .separateCustomsTerritory | .otherSubject => true

/-- Art. 3(2): the author of a particular act (an institution, body, office or agency of the
Union, of a Member State or of a third country). -/
inductive ActAuthor where
  | union
  | memberState
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2(1): what the third country seeks with regard to the particular act. -/
inductive Aim where
  | prevent
  | cessation
  | modification
  | adoption
  deriving DecidableEq, Repr

/-- Art. 2(1): the measure is applied or only threatened. -/
inductive Mode where
  | applied
  | threatened
  deriving DecidableEq, Repr

/-- Art. 2(1), Art. 3(1): a third-country measure (an action or omission attributable to `author`
under international law) and the facts relevant to Art. 2(1). -/
structure ThirdCountryMeasure where
  /-- Art. 3(1): the subject to which the action or omission is attributable. -/
  author : Actor
  /-- Art. 2(1): applied or threatened. -/
  mode : Mode
  /-- Art. 2(1): the measure affects trade or investment. -/
  affectsTradeOrInvestment : Bool
  /-- Art. 3(2): author of the particular act sought. -/
  target : ActAuthor
  /-- Art. 2(1): the aim, if the measure pursues one regarding a particular act. -/
  aim : Option Aim
  /-- Art. 2(1): the measure interferes in the legitimate sovereign choices of the Union or a
  Member State. -/
  interferes : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the particular act sought is one of the Union or of a Member State. -/
def ActAuthor.isUnionOrMemberState : ActAuthor → Bool
  | .union | .memberState => true
  | .thirdCountry => false

/-- Art. 2(1): the conditions for the existence of economic coercion. -/
def isEconomicCoercion (m : ThirdCountryMeasure) : Bool :=
  m.author.isThirdCountry && m.affectsTradeOrInvestment && m.aim.isSome &&
    m.target.isUnionOrMemberState && m.interferes

/-- Art. 2(1): a threat suffices; whether the measure is applied or threatened does not matter. -/
theorem threat_suffices (m : ThirdCountryMeasure) :
    isEconomicCoercion { m with mode := .threatened } = isEconomicCoercion m := rfl

/-- Art. 2(1), Art. 3(4): conduct of the Union or a Member State is never economic coercion
under this Regulation. -/
theorem not_coercion_of_not_thirdCountry (m : ThirdCountryMeasure)
    (h : m.author.isThirdCountry = false) : isEconomicCoercion m = false := by
  simp [isEconomicCoercion, h]

/-- Art. 2(1): pressure aimed at an act of another third country is not coercion of the Union
(although it may show a pattern under Art. 2(2)(b)). -/
theorem not_coercion_of_thirdCountry_target (m : ThirdCountryMeasure)
    (h : m.target = .thirdCountry) : isEconomicCoercion m = false := by
  simp [isEconomicCoercion, h, ActAuthor.isUnionOrMemberState]

/-- Art. 2(1): without any aim concerning a particular act there is no economic coercion. -/
theorem not_coercion_without_aim (m : ThirdCountryMeasure) (h : m.aim = none) :
    isEconomicCoercion m = false := by
  simp [isEconomicCoercion, h]

/-- Art. 2(2): the factors taken into account in the determination. -/
inductive Factor where
  /-- Point (a): intensity, severity, frequency, duration, breadth, magnitude, impact and
  pressure. -/
  | intensity
  /-- Point (b): a pattern of interference. -/
  | pattern
  /-- Point (c): encroachment upon an area of sovereignty. -/
  | sovereignty
  /-- Point (d): a legitimate concern that is internationally recognised. -/
  | legitimateConcern
  /-- Point (e): prior serious attempts, in good faith, at international settlement. -/
  | priorSettlement
  deriving DecidableEq, Repr

/-- Art. 2(2): the five factors, points (a) to (e). -/
def Factor.all : List Factor :=
  [.intensity, .pattern, .sovereignty, .legitimateConcern, .priorSettlement]

/-- Art. 2(2): the list of factors is complete. -/
theorem Factor.mem_all (f : Factor) : f ∈ Factor.all := by
  cases f <;> simp [Factor.all]

/-- Art. 2(2): whether a factor, when present, points towards coercion (points (a) to (c)) or
against it (points (d), (e)). Informative only (see Assumptions). -/
def Factor.pointsTowardsCoercion : Factor → Bool
  | .intensity | .pattern | .sovereignty => true
  | .legitimateConcern | .priorSettlement => false

/-- Art. 5(1) second subparagraph, Art. 5(6) last subparagraph: a determination states whether
Art. 2(1) is met, lists the Art. 2(2) factors considered and explains how they were applied. -/
structure Determination where
  /-- The finding that the conditions of Art. 2(1) are met. -/
  meetsArt2_1 : Bool
  /-- Art. 2(2): the factors taken into account. -/
  considered : List Factor
  /-- Art. 5(6) last subparagraph: explanation of how the conditions are met. -/
  explained : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2), Art. 5(6) last subparagraph: every factor has been taken into account and the
reasoning is explained. -/
def Determination.wellReasoned (d : Determination) : Bool :=
  Factor.all.all (fun f => d.considered.contains f) && d.explained

/-! ## Examination (Art. 4) -/

/-- Art. 4(1): how an examination starts. -/
inductive Trigger where
  | ownInitiative
  | substantiatedRequest
  deriving DecidableEq, Repr

/-- Art. 4(2) first subparagraph: the day by which the examination normally ends (4 months). -/
def examinationNormalEnd (hol : List Date) (start : Date) : Nat := periodEnd hol start (.months 4)

/-- Art. 4(2): the examination concluded on `concl` stayed within the normal 4 months. -/
def examinationWithinNormal (hol : List Date) (start concl : Date) : Bool :=
  concl.toDays ≤ examinationNormalEnd hol start

/-- Art. 4(4) fourth subparagraph: the third country is notified of the start of the
examination if the Commission publishes a notice inviting information. -/
def mustNotifyThirdCountry (noticePublished : Bool) : Bool := noticePublished

/-! ## Council determination (Art. 5) -/

/-- Art. 5(1) third subparagraph: the indicative period for the Art. 8(1) assessment does not
exceed 6 months, unless a duly justified longer period is necessary. -/
def indicativePeriodOk (months : Nat) (justified : Bool) : Bool := months ≤ 6 || justified

/-- Art. 5(5): the Council adopts the implementing act (and amends the proposal) by qualified
majority, on a proposal from the Commission (Art. 16(4) TEU, all Member States taking part). -/
def CouncilAdopts (b : Ballot) : Prop := Adopted .qmv true b

instance (b : Ballot) : Decidable (CouncilAdopts b) :=
  inferInstanceAs (Decidable (Adopted .qmv true b))

/-- Art. 5(6) second subparagraph: the Council acts within 8 weeks of the submission. -/
def councilDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.weeks 8)

/-- Art. 5(6) fourth subparagraph: the total period normally does not exceed 10 weeks. -/
def councilNormalTotal (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.weeks 10)

/-- Art. 5(6): how the timing of the Council's act stands. -/
inductive CouncilTiming where
  /-- Within the 8 weeks. -/
  | timely
  /-- After the 8 weeks, the Commission informed of the delay and its reasons, within 10
  weeks. -/
  | lateInformed
  /-- After the 8 weeks without informing the Commission (third subparagraph not met). -/
  | lateNotInformed
  /-- Informed, but beyond the normal total of 10 weeks. -/
  | beyondNormal
  deriving DecidableEq, Repr

/-- Art. 5(6) second to fourth subparagraphs: classification of the Council's act. -/
def councilTiming (hol : List Date) (submission decision : Date) (informed : Bool) :
    CouncilTiming :=
  if decision.toDays ≤ councilDeadline hol submission then .timely
  else if !informed then .lateNotInformed
  else if decision.toDays ≤ councilNormalTotal hol submission then .lateInformed
  else .beyondNormal

/-- Helper for Art. 5(6): a period of weeks ends no earlier than a shorter one. -/
theorem periodEnd_weeks_mono (hol : List Date) (s : Date) {m n : Nat} (hm : 1 ≤ m)
    (h : m ≤ n) : periodEnd hol s (.weeks m) ≤ periodEnd hol s (.weeks n) := by
  have h1 : (Period.weeks m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have h2 : (Period.weeks n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hw := nextWorkingDay_mono hol (show s.toDays + 7 * m ≤ s.toDays + 7 * n by omega)
  unfold periodEnd
  simp only [h1, h2, ↓reduceIte, Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans hw (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 5(6): the 8-week deadline falls no later than the end of the normal 10 weeks. -/
theorem councilDeadline_le_normalTotal (hol : List Date) (s : Date) :
    councilDeadline hol s ≤ councilNormalTotal hol s :=
  periodEnd_weeks_mono hol s (by decide) (by decide)

/-- Art. 5(6): an act within the 8 weeks is timely whether or not the Council informed the
Commission. -/
theorem councilTiming_timely (hol : List Date) (s d : Date) (i : Bool)
    (h : d.toDays ≤ councilDeadline hol s) : councilTiming hol s d i = .timely := by
  simp [councilTiming, h]

/-- Art. 5(6) third subparagraph: acting after 8 weeks without informing the Commission is never
classified as a permitted delay. -/
theorem councilTiming_late_uninformed (hol : List Date) (s d : Date)
    (h : councilDeadline hol s < d.toDays) : councilTiming hol s d false = .lateNotInformed := by
  have : ¬ d.toDays ≤ councilDeadline hol s := by omega
  simp [councilTiming, this]

/-- Art. 5(9) and 5(10): what the Commission requests of the third country after the Council's
act. -/
structure CouncilActs where
  /-- Art. 5(1): the determination that Art. 2(1) is met. -/
  coercionDetermined : Bool
  /-- Art. 5(2): the determination that reparation be requested. -/
  reparationDetermined : Bool
  deriving DecidableEq, Repr

/-- Art. 5(9): request to cease the coercion immediately. -/
def CouncilActs.requestCessation (c : CouncilActs) : Bool := c.coercionDetermined

/-- Art. 5(10): request to repair the injury within a reasonable period. -/
def CouncilActs.requestReparation (c : CouncilActs) : Bool := c.reparationDetermined

/-! ## Engagement (Art. 6) and international cooperation (Art. 7) -/

/-- Art. 6(1) third subparagraph: options the Commission may explore in consultations. -/
inductive ConsultationOption where
  /-- Point (a). -/
  | directNegotiations
  /-- Point (b). -/
  | adjudication
  /-- Point (c): mediation, conciliation or good offices by a third party. -/
  | thirdPartyAssistance
  deriving DecidableEq, Repr

/-- Art. 7 second subparagraph: forms of cooperation with other third countries. -/
inductive Cooperation where
  /-- Point (a). -/
  | informationSharing
  /-- Point (b). -/
  | forumCoordination
  /-- Point (c). -/
  | responseCoordination
  deriving DecidableEq, Repr

/-! ## Union response measures (Art. 8, Annex I) -/

/-- Art. 8(1): the situation when the Commission considers response measures. -/
structure ResponseCase where
  /-- Art. 5(1): the Council has determined that Art. 2(1) is met. -/
  determination : Bool
  /-- Art. 5(10): reparation has been requested. -/
  reparationRequested : Bool
  /-- The economic coercion has ceased. -/
  ceased : Bool
  /-- The injury to the Union has been repaired in full. -/
  repaired : Bool
  /-- Art. 8(1)(a): a reasonable period has elapsed since the action under Arts. 5 and 6. -/
  reasonablePeriodElapsed : Bool
  /-- Art. 8(1)(b): response measures are necessary. -/
  necessary : Bool
  /-- Art. 8(1)(c), Art. 9: response measures are in the Union interest. -/
  unionInterest : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1)(a): action under Arts. 5 and 6 has not resulted, within a reasonable period, in
the cessation of the coercion and, where requested, in reparation. -/
def ResponseCase.conditionA (c : ResponseCase) : Bool :=
  c.determination && c.reasonablePeriodElapsed &&
    (!c.ceased || (c.reparationRequested && !c.repaired))

/-- Art. 8(1): the Commission adopts response measures where conditions (a), (b) and (c) are all
met. -/
def ResponseCase.mustAdopt (c : ResponseCase) : Bool :=
  c.conditionA && c.necessary && c.unionInterest

/-- Art. 5, Art. 8(1)(a): no response measures without a Council determination. -/
theorem no_response_without_determination (c : ResponseCase) (h : c.determination = false) :
    c.mustAdopt = false := by
  simp [ResponseCase.mustAdopt, ResponseCase.conditionA, h]

/-- Art. 8(1)(a): once the coercion has ceased and no reparation was requested, no response
measures are adopted. -/
theorem no_response_after_cessation (c : ResponseCase) (hc : c.ceased = true)
    (hr : c.reparationRequested = false) : c.mustAdopt = false := by
  simp [ResponseCase.mustAdopt, ResponseCase.conditionA, hc, hr]

/-- Art. 8(1)(c): no response measures against the Union interest. -/
theorem no_response_against_interest (c : ResponseCase) (h : c.unionInterest = false) :
    c.mustAdopt = false := by
  simp [ResponseCase.mustAdopt, h]

/-- Art. 8(1) second subparagraph (non-vacuity): measures may still be adopted after cessation
where requested reparation has not been made. -/
theorem response_after_cessation_unrepaired :
    ResponseCase.mustAdopt ⟨true, true, true, false, true, true, true⟩ = true := by decide

/-- Art. 8(2), Annex I: the Union response measures. -/
inductive ResponseMeasure where
  /-- Point 1: new or increased customs duties or charges on importation or exportation. -/
  | customsDuties
  /-- Point 2: restrictions on importation or exportation of goods or on payment for goods. -/
  | goodsRestrictions
  /-- Point 3: measures on transiting goods or internal measures applying to goods. -/
  | transitOrInternal
  /-- Point 4(a): exclusion from public procurement. -/
  | procurementExclusion
  /-- Point 4(b): a score adjustment on tenders. -/
  | procurementScoreAdjustment
  /-- Point 5: measures affecting trade in services. -/
  | services
  /-- Point 6: measures affecting the access of foreign direct investment. -/
  | foreignDirectInvestment
  /-- Point 7: restrictions on the protection or exploitation of intellectual property rights. -/
  | intellectualProperty
  /-- Point 8: restrictions on banking, insurance, capital markets and financial services. -/
  | financialServices
  /-- Point 9: restrictions on placing on the market goods under the chemicals acts. -/
  | chemicals
  /-- Point 10: restrictions on placing on the market goods under the sanitary and phytosanitary
  acts. -/
  | sanitaryPhytosanitary
  deriving DecidableEq, Repr

/-- Annex I: the point of the Annex where the measure is listed. -/
def ResponseMeasure.annexPoint : ResponseMeasure → Nat
  | .customsDuties => 1
  | .goodsRestrictions => 2
  | .transitOrInternal => 3
  | .procurementExclusion | .procurementScoreAdjustment => 4
  | .services => 5
  | .foreignDirectInvestment => 6
  | .intellectualProperty => 7
  | .financialServices => 8
  | .chemicals => 9
  | .sanitaryPhytosanitary => 10

/-- Annex I: all measures, in the order of the Annex. -/
def ResponseMeasure.all : List ResponseMeasure :=
  [.customsDuties, .goodsRestrictions, .transitOrInternal, .procurementExclusion,
   .procurementScoreAdjustment, .services, .foreignDirectInvestment, .intellectualProperty,
   .financialServices, .chemicals, .sanitaryPhytosanitary]

/-- Annex I: the list is complete. -/
theorem ResponseMeasure.mem_all (m : ResponseMeasure) : m ∈ ResponseMeasure.all := by
  cases m <;> simp [ResponseMeasure.all]

/-- Annex I: every measure sits in one of the ten points. -/
theorem ResponseMeasure.annexPoint_range (m : ResponseMeasure) :
    1 ≤ m.annexPoint ∧ m.annexPoint ≤ 10 := by
  cases m <;> decide

/-- Annex I point 4(a): the threshold of third-country content (basis points of the total value
of a tender) is 50 %, or lower where necessary in exceptional circumstances; the remaining
content must not be covered by Union commitments under the GPA or another procurement
agreement with a different third country. -/
def exclusionThresholdOk (thresholdBp : Nat) (exceptional remainderUncovered : Bool) : Bool :=
  remainderUncovered && (thresholdBp == 5000 || (decide (thresholdBp < 5000) && exceptional))

/-- Annex I point 4(a): a tender is excluded where its third-country content is more than the
threshold. -/
def tenderExcluded (contentBp thresholdBp : Nat) : Bool := decide (contentBp > thresholdBp)

/-- Annex I point 4(a): a tender of exactly 50 % third-country content is not excluded under the
normal threshold. -/
theorem tender_exactly_half_not_excluded : tenderExcluded 5000 5000 = false := by decide

/-- Annex I point 4(a): exclusion is monotone in the third-country content. -/
theorem tenderExcluded_mono {a b t : Nat} (h : a ≤ b) (ha : tenderExcluded a t = true) :
    tenderExcluded b t = true := by
  simp only [tenderExcluded, decide_eq_true_eq] at *; omega

/-- Art. 8(3): addressees of response measures. -/
inductive Addressees where
  /-- Point (a): measures of general application. -/
  | general
  /-- Point (b): natural or legal persons connected or linked to the government (Art. 10). -/
  | connectedPersons
  deriving DecidableEq, Repr

/-- Art. 8(4): measures may amount to non-performance of international obligations only insofar
as the third-country measure is an internationally wrongful act. -/
def mayDepartFromObligations (internationallyWrongful : Bool) : Bool := internationallyWrongful

/-- Art. 8(6): the last date of application without specific circumstances, 3 months from the
adoption of the implementing act. -/
def deferredLatest (adoption : Date) : Date := adoption.addMonths 3

/-- Art. 8(6): the date of application is deferred (after adoption) and not later than 3 months
from adoption, unless specific circumstances justify a later date. -/
def deferredDateOk (adoption application : Date) (specific : Bool) : Bool :=
  decide (adoption.toDays < application.toDays) &&
    (decide (application.toDays ≤ (deferredLatest adoption).toDays) || specific)

/-- Art. 8(6), 8(8), 8(11): the date from which the measures apply. Where the coercion is a
threat, from the day the threatened measure is applied (`none` while it is not applied);
otherwise the date set, or the further deferred date under Art. 8(8). -/
def applicationDate (set : Date) (furtherDeferral : Option Date) (threat : Bool)
    (threatAppliedOn : Option Date) : Option Date :=
  if threat then threatAppliedOn else some (furtherDeferral.getD set)

/-- Art. 8(11): a threat that is never carried out never triggers the measures. -/
theorem threat_not_applied (set : Date) (f : Option Date) :
    applicationDate set f true none = none := rfl

/-- Art. 8(9): the implementing act is repealed if the third country ceases the coercion and,
where appropriate, repairs the injury before the date of application. -/
def mustRepealBeforeApplication (ceasedBefore repairNeeded repairedBefore : Bool) : Bool :=
  ceasedBefore && (!repairNeeded || repairedBefore)

/-! ## Union interest (Art. 9) -/

/-- Art. 9: the interests appreciated as a whole. -/
inductive Interest where
  /-- The ability to make legitimate sovereign choices free from economic coercion. -/
  | sovereignChoices
  /-- Other interests of the Union or the Member States specific to the case. -/
  | caseSpecific
  /-- Union economic operators, including upstream and downstream industries. -/
  | operators
  /-- Union final consumers. -/
  | consumers
  deriving DecidableEq, Repr

/-- Art. 9: the interest considered "primarily". -/
def Interest.primary : Interest → Bool
  | .sovereignChoices => true
  | _ => false

/-! ## Persons connected to the government (Art. 10) -/

/-- Art. 10(1): the links of a natural or legal person to the government of the third country.
Shares in basis points. -/
structure PersonLinks where
  /-- Art. 8(3)(b): the person engages or might engage in activities under Art. 207 TFEU. -/
  commercialPolicyActivities : Bool
  /-- Art. 10(1)(a): equity beneficially owned by the government. -/
  equityBp : Nat
  /-- Art. 10(1)(a): voting rights exercised by the government, directly or indirectly. -/
  votingBp : Nat
  /-- Art. 10(1)(a): power to appoint a majority of directors or otherwise legally direct. -/
  appointsOrDirects : Bool
  /-- Art. 10(1)(b): exclusive or special rights or privileges granted by the government. -/
  specialRights : Bool
  /-- Art. 10(1)(b): the government limits the number of suppliers or buyers in the sector. -/
  limitedSector : Bool
  /-- Art. 10(1)(b): the person is allowed to engage in anticompetitive practices. -/
  anticompetitiveAllowed : Bool
  /-- Art. 10(1)(c): the person acts on behalf of or under the direction of the government. -/
  actsOnBehalf : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): the person may be considered connected or linked to the government. -/
def PersonLinks.connected (p : PersonLinks) : Bool :=
  (decide (p.equityBp > 5000) || decide (p.votingBp > 5000) || p.appointsOrDirects) ||
    (p.specialRights && (p.limitedSector || p.anticompetitiveAllowed)) || p.actsOnBehalf

/-- Art. 8(3)(b) with Art. 10(1): measures may target the person. -/
def PersonLinks.targetable (p : PersonLinks) : Bool :=
  p.commercialPolicyActivities && p.connected

/-- Art. 10(1)(a): more equity owned by the government never removes the link. -/
theorem connected_mono_equity (p : PersonLinks) (e : Nat) (he : p.equityBp ≤ e)
    (h : p.connected = true) : ({ p with equityBp := e }).connected = true := by
  have key : decide (p.equityBp > 5000) = true → decide (e > 5000) = true := by
    simp only [decide_eq_true_eq]; omega
  simp only [PersonLinks.connected] at *
  revert h key
  cases decide (p.equityBp > 5000) <;> cases decide (e > 5000) <;> simp

/-- Art. 10(2), (3): before targeting a person, the Commission informs it (reasons, measures,
opportunity to submit observations) and publishes a notice. -/
def targetingProcedureOk (informed noticePublished : Bool) : Bool := informed && noticePublished

/-! ## Selection and design of measures (Art. 11) -/

/-- Art. 11(1): measures are proportionate and do not exceed the level of injury (cents). -/
def proportionate (impact injury : Nat) : Bool := decide (impact ≤ injury)

/-- Art. 11(1): a measure proportionate to a smaller injury remains so for a larger one. -/
theorem proportionate_mono {i j k : Nat} (h : j ≤ k) (hp : proportionate i j = true) :
    proportionate i k = true := by
  simp only [proportionate, decide_eq_true_eq] at *; omega

/-- Art. 11(2) first subparagraph: the selection criteria, points (a) to (h). -/
inductive Criterion where
  /-- Point (a): effectiveness. -/
  | effectiveness
  /-- Point (b): minimising negative impact on Union actors and the investment environment. -/
  | unionActors
  /-- Point (c): protection of intellectual property rights. -/
  | intellectualProperty
  /-- Point (d): relief to affected Union operators. -/
  | relief
  /-- Point (e): Union policies or objectives. -/
  | unionPolicies
  /-- Point (f): administrative burden and costs. -/
  | administrativeBurden
  /-- Point (g): response measures by other affected third countries. -/
  | otherCountries
  /-- Point (h): international law. -/
  | internationalLaw
  deriving DecidableEq, Repr

/-- Art. 11(2) second subparagraph: preference for measures complying with points (a) and (b). -/
def Criterion.preferred : Criterion → Bool
  | .effectiveness | .unionActors => true
  | _ => false

/-- Art. 11(3): the stage of an authorisation, registration or licensing procedure affected. -/
inductive ProcedureStage where
  /-- Point (a): procedures initiated after the entry into force of the implementing act. -/
  | initiatedAfter
  /-- Point (b): procedures not yet completed upon its entry into force. -/
  | pending
  /-- Second subparagraph: other measures, in exceptional circumstances. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(3): the hierarchy: point (a) first; point (b) only where (a) is not available; other
measures only where neither is possible, in exceptional circumstances, effectiveness having
been demonstrated without disproportionate effects. -/
def stagePermitted (aAvailable bAvailable exceptional : Bool) : ProcedureStage → Bool
  | .initiatedAfter => aAvailable
  | .pending => !aAvailable && bAvailable
  | .other => !aAvailable && !bAvailable && exceptional

/-- Art. 11(3): at most one stage of the hierarchy is permitted at a time. -/
theorem stagePermitted_exclusive (a b e : Bool) (s t : ProcedureStage)
    (hs : stagePermitted a b e s = true) (ht : stagePermitted a b e t = true) : s = t := by
  cases s <;> cases t <;> cases a <;> cases b <;> simp_all [stagePermitted]

/-- Art. 11(4): measures may extend to services supplied or investments made within the Union
by Union-established persons owned or controlled from the third country only where necessary
and where not extending them would be insufficient (e.g. circumvention). -/
def mayCoverUnionEstablished (necessary insufficientOtherwise : Bool) : Bool :=
  necessary && insufficientOtherwise

/-! ## Review, suspension and termination (Art. 12) -/

/-- Art. 12(2), 12(4): the state of affairs after response measures were adopted. -/
structure ReviewState where
  /-- The economic coercion has ceased. -/
  ceased : Bool
  /-- Art. 5(10): the Council decided to request reparation. -/
  reparationRequested : Bool
  /-- The injury to the Union has been repaired. -/
  repaired : Bool
  /-- Art. 12(4)(b): maintaining the measures is necessary to achieve the objective. -/
  maintenanceNecessary : Bool
  /-- Art. 12(4)(c): a mutually agreed solution has been reached. -/
  agreedSolution : Bool
  /-- Art. 12(4)(d): a binding adjudication decision requires termination. -/
  adjudicationRequiresTermination : Bool
  /-- Art. 12(4)(e): termination is appropriate in light of the Union interest. -/
  terminationInInterest : Bool
  /-- Art. 12(2) first and second subparagraphs: the third country suspends the coercion. -/
  thirdCountrySuspends : Bool
  /-- Art. 12(2) third subparagraph: the third country is engaged in implementing an
  adjudication decision or settlement. -/
  implementing : Bool
  /-- Art. 12(2) fourth subparagraph: suspension is necessary in light of the Union interest or
  to facilitate engagement under Art. 6(3). -/
  suspensionNecessary : Bool
  deriving DecidableEq, Repr

/-- Art. 12(4): the Commission terminates the measures on any of the grounds (a) to (e). -/
def ReviewState.mustTerminate (s : ReviewState) : Bool :=
  (s.ceased && (!s.reparationRequested || s.repaired)) ||
    (s.ceased && s.reparationRequested && !s.repaired && !s.maintenanceNecessary) ||
    s.agreedSolution || s.adjudicationRequiresTermination || s.terminationInInterest

/-- Art. 12(2): a ground for suspending the application of the measures. -/
def ReviewState.suspensionGround (s : ReviewState) : Bool :=
  s.thirdCountrySuspends || s.implementing || s.suspensionNecessary

/-- Art. 12: status of the measures. -/
inductive Status where
  | applies
  | suspended
  | terminated
  deriving DecidableEq, Repr

/-- Art. 12(2), 12(4): termination prevails over suspension. -/
def ReviewState.status (s : ReviewState) : Status :=
  if s.mustTerminate then .terminated else if s.suspensionGround then .suspended else .applies

/-- Art. 12(4)(a) and (b): once the coercion has ceased, the measures are terminated unless
reparation was requested, has not been made, and maintaining them is necessary. -/
theorem ceased_terminates (s : ReviewState) (hc : s.ceased = true)
    (h : !(s.reparationRequested && !s.repaired && s.maintenanceNecessary) = true) :
    s.mustTerminate = true := by
  cases hr : s.reparationRequested <;> cases hp : s.repaired <;>
    cases hm : s.maintenanceNecessary <;> simp_all [ReviewState.mustTerminate]

/-- Art. 12(4)(a): cessation without a reparation request always terminates the measures. -/
theorem ceased_unrequested_terminates (s : ReviewState) (hc : s.ceased = true)
    (hr : s.reparationRequested = false) : s.status = .terminated := by
  simp [ReviewState.status, ReviewState.mustTerminate, hc, hr]

/-- Art. 12(4)(b) (counterexample to "cessation always ends the measures"): measures may be
maintained after cessation where requested reparation is outstanding and necessary. -/
theorem ceased_but_maintained :
    ReviewState.status ⟨true, true, false, true, false, false, false, false, false, false⟩ =
      .applies := by decide

/-- Art. 12(2) first subparagraph: suspension by the third country suspends the measures unless
a termination ground applies. -/
theorem suspends_with_third_country (s : ReviewState) (h1 : s.mustTerminate = false)
    (h2 : s.thirdCountrySuspends = true) : s.status = .suspended := by
  simp [ReviewState.status, ReviewState.suspensionGround, h1, h2]

/-- Art. 12(5): last day of validity of an immediately applicable act (2 months, instead of the
6 months of Art. 8(2) of Regulation 182/2011). -/
def urgencyValidityEnd (adoption : Date) : Nat := Comitology.art8ValidityEnd adoption 2

/-- Art. 12(5): an urgency act is valid at least until its day of adoption. -/
theorem urgencyValidityEnd_ge (adoption : Date) (h : adoption.Valid) :
    adoption.toDays ≤ urgencyValidityEnd adoption := by
  simp only [urgencyValidityEnd, Comitology.art8ValidityEnd, Period.lastDay]
  exact Date.toDays_le_addMonths h 2

/-! ## Information gathering (Art. 13) -/

/-- Art. 13(1): the Commission's actions on response measures. -/
inductive Action where
  | adopt
  | amend
  | suspend
  | terminate
  deriving DecidableEq, Repr

/-- Art. 13(1) first subparagraph: information and views must be sought before adoption or
amendment; before suspension or termination they may be. -/
def Action.infoGatheringRequired : Action → Bool
  | .adopt | .amend => true
  | .suspend | .terminate => false

/-! ## Confidentiality (Art. 15) and origin (Art. 16, Annex II) -/

/-- Art. 15(2): a confidentiality request is accompanied by a non-confidential summary or a
statement of reasons why the information cannot be summarised. -/
def confidentialityRequestOk (summary reasons : Bool) : Bool := summary || reasons

/-- Art. 15(4): general information may be disclosed in a summary that does not reveal the
identity of the supplier. -/
def mayDiscloseSummary (revealsIdentity : Bool) : Bool := !revealsIdentity

/-- Annex II points 2 and 3, last subparagraphs: a legal person or investment is "owned" by
persons of a country holding more than 50 % of the equity (basis points), and "controlled" if
they can name a majority of directors or otherwise legally direct it. -/
def ownedOrControlled (equityBp : Nat) (control : Bool) : Bool :=
  decide (equityBp > 5000) || control

/-- Annex II point 3: the nationality of an investment (point (a): substantive business
operations in the Member State of establishment; point (b) otherwise). -/
def investmentNationality {C : Type} (substantive measuresApplyToOwner : Bool)
    (establishment owner : C) : C :=
  if substantive then (if measuresApplyToOwner then owner else establishment) else owner

/-- Annex II point 3(b): without substantive business operations the investment takes the
nationality of its owner or controller. -/
theorem investmentNationality_shell {C : Type} (m : Bool) (e o : C) :
    investmentNationality false m e o = o := rfl

/-! ## Delegation (Art. 17) and committee (Art. 18) -/

/-- Art. 17(2): start of the delegation, 27 December 2023. -/
def delegationStart : Date := ⟨2023, 12, 27⟩

/-- Art. 17(2): end of the first five-year period. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 17(2): report on the delegation, 9 months before the end of the period. -/
def delegationReportDeadline : Date := delegationStart.addMonths 51

/-- Art. 17(2): opposition to the tacit extension, 3 months before the end of the period. -/
def extensionOppositionDeadline : Date := delegationStart.addMonths 57

/-- Art. 17(2): the first period ends on 27 December 2028. -/
theorem delegationEnd_eq : delegationEnd = ⟨2028, 12, 27⟩ := by decide

/-- Art. 17(2): the report and opposition deadlines (27 March and 27 September 2028). -/
theorem delegation_deadlines :
    delegationReportDeadline = ⟨2028, 3, 27⟩ ∧ extensionOppositionDeadline = ⟨2028, 9, 27⟩ := by
  decide

/-- Art. 17(6): last day for an objection to a delegated act, 2 months from notification,
extended by 2 months at the initiative of the Parliament or the Council. -/
def objectionDeadline (hol : List Date) (notification : Date) (extended : Bool) : Nat :=
  periodEnd hol notification (.months (if extended then 4 else 2))

/-- Art. 18(2) second subparagraph: the examination procedure in which "no opinion" bars
adoption (Art. 5(4)(b) of Regulation 182/2011). -/
def committeeContext : Comitology.Context := { noOpinionBars := true }

/-- Art. 18(2): outcome of the committee vote on a draft implementing act (Arts. 8(1), 8(9),
12(2), 12(3), 12(4)). -/
def committeeOutcome (b : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome committeeContext b

/-- Art. 18(2) second subparagraph: where the committee delivers no opinion, the Commission does
not adopt the draft. -/
theorem noOpinion_blocks (b : Ballot) (h : Comitology.examinationOpinion true b = .noOpinion) :
    (committeeOutcome b).rank = 0 :=
  Comitology.noOpinion_blocks_of_basicAct committeeContext b rfl h

/-! ## Reporting and review (Art. 19) and entry into force (Art. 20) -/

/-- Art. 19(2): evaluation report within 6 months after termination of the measures. -/
def evaluationDeadline (hol : List Date) (termination : Date) : Nat :=
  periodEnd hol termination (.months 6)

/-- Art. 19(3): the fixed review date, 27 December 2028. -/
def reviewLongStop : Date := ⟨2028, 12, 27⟩

/-- Art. 19(3): the first review, 3 years after the first Art. 5 implementing act or by 27
December 2028, whichever is earlier. -/
def firstReview (firstArt5Act : Option Date) : Date :=
  match firstArt5Act with
  | none => reviewLongStop
  | some d =>
    if (d.addMonths 36).toDays ≤ reviewLongStop.toDays then d.addMonths 36 else reviewLongStop

/-- Art. 19(3): the `k`-th later review, every 5 years after the first. -/
def laterReview (firstArt5Act : Option Date) (k : Nat) : Date :=
  (firstReview firstArt5Act).addMonths (60 * k)

/-- Art. 19(3): the first review never falls after 27 December 2028. -/
theorem firstReview_le (o : Option Date) : (firstReview o).toDays ≤ reviewLongStop.toDays := by
  unfold firstReview
  split
  · exact Nat.le_refl _
  · split <;> omega

/-- Art. 20: publication in the Official Journal, 7 December 2023. -/
def published : Date := ⟨2023, 12, 7⟩

/-- Art. 20: entry into force on the twentieth day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published none

/-- Art. 20 with Art. 17(2): the Regulation entered into force on 27 December 2023, the start of
the delegation. -/
theorem inForce_eq : inForce = ⟨2023, 12, 27⟩ ∧ inForce = delegationStart := by decide

/-- Art. 17(2), Art. 19(3): the end of the first delegation period is the review long-stop date,
five years after entry into force. -/
theorem delegationEnd_eq_review : delegationEnd = reviewLongStop ∧
    inForce.addMonths 60 = reviewLongStop := by
  have h : inForce = delegationStart := inForce_eq.2
  refine ⟨by decide, ?_⟩
  rw [h]
  exact (by decide : delegationEnd = reviewLongStop)

end EuLaw.Trade.AntiCoercion
