import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.OfficialJournal

/-!
# Serious cross-border threats to health, Regulation (EU) 2022/2371

Regulation (EU) 2022/2371 of the European Parliament and of the Council of 23 November 2022 on
serious cross-border threats to health and repealing Decision No 1082/2013/EU
(OJ L 314, 6.12.2022, p. 26), ELI http://data.europa.eu/eli/reg/2022/2371/oj.

Version used: the original text 32022R2371. CELLAR records no amending act and no corrigendum,
and no judgment of the Court of Justice linked to the act. Pending proposals were not checked
against their text; none is modelled.

## Checked figures and rules
* Art. 1: subject matter (HSC, planning, joint procurement, surveillance, EWRS, risk assessment,
  coordination of response, recognition of a public health emergency at Union level).
* Art. 2(1): categories of serious cross-border threats: (a) biological origin, being (i)
  communicable diseases, (ii) antimicrobial resistance and healthcare-associated infections
  ("related special health issues"), (iii) biotoxins and other harmful biological agents;
  (b) chemical; (c) environmental, including due to the climate; (d) unknown origin; (e) events
  which may be public health emergencies of international concern under the IHR, only if they
  fall under (a) to (d). Art. 2(2): epidemiological surveillance of communicable diseases and
  related special health issues. Art. 2(4): for other threats, coordination of response in the
  HSC may be requested in exceptional emergency situations where earlier public health measures
  have proven insufficient.
* Art. 3(1): definition of a serious cross-border threat to health (life-threatening or otherwise
  serious hazard of an Art. 2(1) origin, spreading or significantly risking spreading across
  national borders, which may necessitate coordination at Union level).
* Art. 4(4), (5), (8), (9): the HSC adopts guidance and opinions by consensus as far as possible,
  otherwise by a two-thirds majority of its members; its rules of procedure by a two-thirds
  majority of its members; chaired by a Commission representative without the right to vote;
  each Member State designates one representative and not more than two alternate members.
  Art. 4(3)(e): annual work programme.
* Art. 6(3): Member States inform the Commission and the HSC without delay of any substantial
  revision of their national plan.
* Art. 7(1): Member States report by 27 December 2023 and every three years thereafter;
  content points (a) to (e). Art. 7(2): Commission report to the HSC every three years.
* Art. 8(1), (3): ECDC assessment every three years; action plan within nine months of receipt of
  the ECDC conclusions; reasons if a recommendation is not followed.
* Art. 9(1): Commission report to the European Parliament and the Council by 27 December 2023
  and every three years thereafter.
* Art. 12(1) to (3): joint procurement with the Commission as a contracting party, preceded by a
  Joint Procurement Agreement; open to all Member States, EFTA States, Union candidate countries,
  Andorra, Monaco, San Marino and the Vatican City State; a joint procurement assessment before
  launch; conditions (b), (d), (e).
* Art. 13(1), (3): the network for epidemiological surveillance covers Art. 2(1)(a)(i) and (ii).
  Art. 17(1), (2): ad hoc monitoring after an alert concerns Art. 2(1)(a)(iii), (b), (c), (d).
* Art. 19(1): alert in the EWRS where the threat (a) is unusual or unexpected, causes or may cause
  significant morbidity or mortality, grows or may grow rapidly, or exceeds or may exceed national
  response capacity, and (b) affects or may affect more than one Member State, and (c) requires or
  may require a coordinated response at Union level. Art. 19(2): simultaneous EWRS alert when the
  WHO is notified of a possible PHEIC, absent full interoperability, for Art. 2(1) threats.
  Art. 19(3): the twelve items of information (a) to (l).
* Art. 20(1): risk assessment by ECDC (Art. 2(1)(a)(i), (ii) and (d)), EMA (medicinal products
  and medical devices), EFSA, ECHA (points (b), (c)), EEA (point (c)) and EMCDDA (point (b)),
  each within its mandate; with Europol for terrorist or criminal activity and with EMA for
  medicinal products. Art. 20(3): ad hoc Commission risk assessment where outside the mandates.
  Art. 20(4): national authorities receive a risk assessment to be made public 24 hours before
  publication, unless immediate publication is required on grounds of urgency and necessity.
* Art. 21(2), (3): information, consultation and coordination before adopting or terminating
  public health measures, unless urgent; then prompt information upon adoption.
* Art. 22(2): recommendations on common temporary public health measures: conditions (a) to (c);
  point (d): 24 hours before publication unless the need is so urgent.
* Art. 23(1) to (4): recognition of a public health emergency at Union level for Art. 2(1)
  threats endangering public health at Union level, after considering expert opinions and after
  liaising with the WHO; termination as soon as the condition is no longer met; implementing acts
  under the examination procedure, recognition (only) also by immediately applicable acts.
* Art. 24(1), (2), (6): Advisory Committee advising on recognition, termination and response;
  ECDC and EMA as permanent observers; chaired by the Commission.
* Art. 25: legal effects of recognition (points (a) to (d), non-exhaustive).
* Art. 28(2), (4): selective messaging only to Member States involved; messages erased 14 days
  after posting at the latest.
* Art. 29(2): examination procedure; no opinion means the draft implementing act is not adopted.
* Art. 31(2), (6): delegation from 27 December 2022; objection period two months, extended by two
  months at the initiative of the European Parliament or of the Council.
* Art. 33: evaluation by 31 December 2024 and every five years thereafter.
* Art. 34: Decision No 1082/2013/EU is repealed. Art. 35: entry into force on the twentieth day
  following publication (6 December 2022), that is 26 December 2022.

## Assumptions
* Art. 19 sets no time limit in hours for an alert: Art. 19(2) says "simultaneously" and
  Art. 19(3) "promptly". An Art. 19(2) alert is on time if it is notified no later than the WHO
  notification. The only figures in hours are the 24 hours of Arts. 20(4) and 22(2)(d).
* Arts. 20(4) and 22(2)(d): the 24 hours run backwards from publication, so the forward
  hour-period of Regulation 1182/71 Art. 3(1) (`GDPR.Breach.hourPeriodEnd`) does not fit. The
  rule is read as: received at least 24 * 60 minutes before publication, with times from
  `GDPR.Breach.minuteOf`.
* Art. 19(1)(a): the four limbs are alternatives (joined by "or"); points (a), (b), (c) are
  cumulative.
* Art. 4(4), (8): "two-thirds majority of its members" is counted on all voting members (one
  vote per Member State), not on votes cast; the chair has no vote (Art. 4(5)).
* Art. 12(3)(a): candidate-country status is an input; no list of candidates is encoded.
* Arts. 7(1) and 9(1): the k-th report is due on 27 December of 2023 + 3k; "by" includes the day.
  Art. 33: the k-th evaluation is due on 31 December of 2024 + 5k.
* Art. 28(4): the 14 days are counted with Regulation 1182/71 Art. 3(2)(b) (the posting day does
  not count) without the Art. 3(4) extension, since it is an outer limit for keeping personal
  data, not a period for doing an act.
* Art. 8(3) and Art. 31(6): counted with `Reg1182_71.periodEndDate` (months, with Art. 3(4)).
* Art. 20(3): whether the assessment is partially outside the mandates is an input
  (`partialGap`); the Art. 20(1) list only detects the totally-outside case.
* Art. 34: the repeal takes effect on entry into force of this Regulation (Art. 35).
* Qualitative duties (plans, report contents, conditions of joint procurement, recommendations)
  are Boolean inputs.

Not modelled: Annex I (criteria for the list of diseases, case definitions, network procedures)
and Annex II (correlation table), whose text was not available in this run; the content of
Arts. 5 and 10 to 11 (plans, coordination, training); Arts. 14 to 16 (digital platform, EU
reference laboratories, network for substances of human origin); Art. 18 (operation of the EWRS);
Art. 26 (conflicts of interest); Art. 27 (data protection); Art. 30 (WHO); Art. 32 (urgency
procedure for delegated acts); Art. 34(2) (correlation table).
-/

namespace EuLaw.Health.CrossBorderThreats

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates (Arts. 31, 34, 35) -/

/-- Art. 35: publication in the Official Journal (OJ L 314, 6.12.2022). -/
def published : Date := ⟨2022, 12, 6⟩

/-- Art. 35: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2022, 12, 26⟩

/-- Art. 31(2): the power to adopt delegated acts is conferred from 27 December 2022. -/
def delegationFrom : Date := ⟨2022, 12, 27⟩

/-- Art. 35: the twentieth day following 6 December 2022 is 26 December 2022. -/
theorem inForce_eq : entryIntoForce published none = inForce := by decide

/-- Art. 31(2) with Art. 35: the delegation date stated in Art. 31(2) is one day after entry into
    force; the delegation does not start before the Regulation is in force. -/
theorem inForce_lt_delegationFrom : inForce < delegationFrom := by decide

/-- Art. 34: the act governing serious cross-border threats to health on a given date. -/
inductive GoverningAct where
  /-- Decision No 1082/2013/EU, repealed by Art. 34(1). -/
  | decision1082_2013
  /-- Regulation (EU) 2022/2371. -/
  | reg2022_2371
  deriving DecidableEq, Repr

/-- Art. 34(1) with Art. 35: Decision 1082/2013 applies until entry into force of the Regulation. -/
def governingAct (d : Date) : GoverningAct :=
  if inForce ≤ d then .reg2022_2371 else .decision1082_2013

/-- Art. 34(1): from entry into force, the repealed Decision no longer governs. -/
theorem governingAct_after (d : Date) (h : inForce ≤ d) : governingAct d = .reg2022_2371 := by
  simp [governingAct, h]

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(1)(a) to (d): categories of serious cross-border threats to health. -/
inductive Category where
  /-- Art. 2(1)(a)(i): communicable diseases, including those of zoonotic origin. -/
  | communicable
  /-- Art. 2(1)(a)(ii): antimicrobial resistance and healthcare-associated infections. -/
  | relatedSpecialIssue
  /-- Art. 2(1)(a)(iii): biotoxins or other harmful biological agents. -/
  | biotoxin
  /-- Art. 2(1)(b): chemical origin. -/
  | chemical
  /-- Art. 2(1)(c): environmental origin, including due to the climate. -/
  | environmental
  /-- Art. 2(1)(d): unknown origin. -/
  | unknownOrigin
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): threats of biological origin. -/
def Category.biological : Category → Bool
  | .communicable | .relatedSpecialIssue | .biotoxin => true
  | _ => false

/-- A threat: its category under Art. 2(1)(a) to (d) (`none` for a threat outside them) and
    whether it may constitute a PHEIC under the IHR (Art. 2(1)(e)). -/
structure Threat where
  /-- Art. 2(1)(a) to (d): the category, if any. -/
  category : Option Category
  /-- Art. 2(1)(e): the event may be a public health emergency of international concern. -/
  pheic : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the threat falls within one of the categories (a) to (d); point (e) adds nothing
    of its own since it requires one of them. -/
def Threat.inScope (t : Threat) : Bool := t.category.isSome

/-- Art. 2(1)(e): a PHEIC outside points (a) to (d) is not within Art. 2(1). -/
theorem pheic_needs_category (t : Threat) (h : t.category = none) : t.inScope = false := by
  simp [Threat.inScope, h]

/-- Art. 2(1)(e): the PHEIC flag does not change scope. -/
theorem pheic_irrelevant (c : Option Category) (p q : Bool) :
    (Threat.mk c p).inScope = (Threat.mk c q).inScope := rfl

/-- Art. 2(2) and Art. 13(1): the network for epidemiological surveillance covers
    Art. 2(1)(a)(i) and (ii). -/
def Category.surveilled : Category → Bool
  | .communicable | .relatedSpecialIssue => true
  | _ => false

/-- Art. 17(1), (2): ad hoc monitoring after an alert covers Art. 2(1)(a)(iii), (b), (c), (d). -/
def Category.adHocMonitoring : Category → Bool
  | .biotoxin | .chemical | .environmental | .unknownOrigin => true
  | _ => false

/-- Arts. 13 and 17: every category is either under the surveillance network or under ad hoc
    monitoring, never both. -/
theorem surveillance_partition (c : Category) : c.adHocMonitoring = !c.surveilled := by
  cases c <;> rfl

/-- Art. 3(1): facts for the definition of a serious cross-border threat to health. -/
structure Hazard where
  /-- Art. 3(1): Art. 2(1) category of origin, if any. -/
  threat : Threat
  /-- Art. 3(1): life-threatening or otherwise serious hazard to health. -/
  serious : Bool
  /-- Art. 3(1): spreads or entails a significant risk of spreading across national borders. -/
  crossBorder : Bool
  /-- Art. 3(1): may necessitate coordination at Union level. -/
  mayNeedUnionCoordination : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): a serious cross-border threat to health. -/
def Hazard.isSCBTH (h : Hazard) : Bool :=
  h.threat.inScope && h.serious && h.crossBorder && h.mayNeedUnionCoordination

/-- Art. 2(4): for a serious threat outside Art. 2(1), coordination of response within the HSC
    under Art. 21 may be requested only in an exceptional emergency situation where public health
    measures taken previously have proven insufficient. -/
def art2_4CoordinationAvailable (t : Threat) (exceptionalEmergency measuresInsufficient : Bool) :
    Bool :=
  t.inScope || (exceptionalEmergency && measuresInsufficient)

/-- Art. 2(4): a threat outside Art. 2(1) without an exceptional emergency gets no coordination. -/
theorem outside_scope_needs_emergency (t : Threat) (h : t.inScope = false) (m : Bool) :
    art2_4CoordinationAvailable t false m = false := by
  simp [art2_4CoordinationAvailable, h]

/-! ## Health Security Committee (Art. 4) -/

/-- Art. 4(4), (8): adoption by a vote: at least two thirds of the voting members (the Member
    States; the Commission chair has no vote, Art. 4(5)). -/
def hscAdopts (members inFavour : Nat) : Bool := decide (2 * members ≤ 3 * inFavour)

/-- Art. 4(4): guidance or opinions are adopted by consensus, or failing that by vote. -/
def hscGuidanceAdopted (consensus : Bool) (members inFavour : Nat) : Bool :=
  consensus || hscAdopts members inFavour

/-- Art. 4(4): more votes in favour never turn an adoption into a rejection. -/
theorem hscAdopts_mono {m a b : Nat} (hab : a ≤ b) (h : hscAdopts m a = true) :
    hscAdopts m b = true := by
  simp only [hscAdopts, decide_eq_true_eq] at *
  omega

/-- Art. 4(4): with 27 Member States, 18 votes suffice and 17 do not. -/
theorem hsc_eighteen_of_27 : hscAdopts 27 18 = true ∧ hscAdopts 27 17 = false := by decide

/-- Art. 4(9): designation of one representative and not more than two alternate members. -/
def designationValid (representatives alternates : Nat) : Bool :=
  representatives == 1 && alternates ≤ 2

/-! ## Reporting and assessment (Arts. 6 to 9) -/

/-- Arts. 7(1) and 9(1): the k-th report is due by 27 December of 2023 + 3k. -/
def reportDue (k : Nat) : Date := ⟨2023 + 3 * k, 12, 27⟩

/-- Helper for Arts. 7(1) and 9(1): December has 31 days in every year. -/
theorem daysInMonth_dec (y : Nat) : daysInMonth y 12 = 31 := by
  simp [daysInMonth]

/-- Arts. 7(1) and 9(1): "every three years thereafter" is 36 months after 27 December 2023. -/
theorem reportDue_eq_addMonths (k : Nat) :
    reportDue k = (reportDue 0).addMonths (36 * k) := by
  simp only [reportDue, Date.addMonths]
  have h1 : ((2023 + 3 * 0) * 12 + (12 - 1) + 36 * k) / 12 = 2023 + 3 * k := by omega
  have h2 : ((2023 + 3 * 0) * 12 + (12 - 1) + 36 * k) % 12 + 1 = 12 := by omega
  rw [h1, h2, daysInMonth_dec]
  rfl

/-- Helper for Arts. 7(1) and 9(1): every report date is a valid date. -/
theorem reportDue_valid (k : Nat) : (reportDue k).Valid := by
  rw [reportDue_eq_addMonths]
  exact Date.addMonths_valid (by decide) _

/-- Arts. 7(1) and 9(1): report dates come in strictly increasing order. -/
theorem reportDue_lt (k : Nat) : reportDue k < reportDue (k + 1) := by
  apply Date.toDays_lt_of_key_lt (reportDue_valid k) (reportDue_valid (k + 1))
  simp only [reportDue, Date.key]
  omega

/-- Art. 7(1): a Member State report for cycle `k` submitted on `d` is on time. -/
def reportOnTime (k : Nat) (d : Date) : Bool := decide (d ≤ reportDue k)

/-- Art. 7(1), points (a) to (e): the content of the national report. -/
structure NationalReport where
  /-- Art. 7(1)(a): capacity standards as provided to the WHO under the IHR. -/
  capacityStandards : Bool
  /-- Art. 7(1)(b): governance, capacities and resources. -/
  planningElements : Bool
  /-- Art. 7(1)(c): implementation of the national plans. -/
  implementation : Bool
  /-- Art. 7(1)(d): consultation with relevant partners, where applicable. -/
  consultation : Bool
  /-- Art. 7(1)(e): actions to improve gaps found. -/
  gapActions : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1): the report covers points (a) to (e). -/
def NationalReport.complete (r : NationalReport) : Bool :=
  r.capacityStandards && r.planningElements && r.implementation && r.consultation && r.gapActions

/-- Art. 8(3): the action plan is due nine months after receipt of the ECDC conclusions
    (Regulation 1182/71 Art. 3, with the working-day extension). -/
def actionPlanDue (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.months 9)

/-- Art. 8(3): a Member State that does not follow a recommendation states its reasons. -/
def recommendationHandled (followed reasonsStated : Bool) : Bool := followed || reasonsStated

/-- Art. 6(3): a substantial revision of a national plan must be notified without delay. -/
def revisionNoticeRequired (substantialRevision : Bool) : Bool := substantialRevision

/-! ## Joint procurement (Art. 12) -/

/-- Art. 12(3)(a): kinds of countries which may participate. -/
inductive Country where
  /-- A Member State. -/
  | memberState
  /-- A State of the European Free Trade Association. -/
  | efta
  /-- A Union candidate country (status taken as an input). -/
  | candidate
  /-- The Principality of Andorra. -/
  | andorra
  /-- The Principality of Monaco. -/
  | monaco
  /-- The Republic of San Marino. -/
  | sanMarino
  /-- The Vatican City State. -/
  | vatican
  /-- Any other third country. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(3)(a): participation is open to these countries (derogating from Art. 165(2) of the
    Financial Regulation). -/
def Country.mayParticipate : Country → Bool
  | .other => false
  | _ => true

/-- Art. 12: facts about a joint procurement procedure for medical countermeasures. -/
structure JointProcurement where
  /-- Art. 12(1): the Commission is a contracting party. -/
  commissionParty : Bool
  /-- Art. 12(1): the participating countries. -/
  participants : List Country
  /-- Art. 12(2): preceded by a Joint Procurement Agreement. -/
  agreementFirst : Bool
  /-- Art. 12(3)(c): joint procurement assessment prepared before launch. -/
  assessmentBeforeLaunch : Bool
  /-- Art. 12(3)(b): rights of non-participating countries respected. -/
  nonParticipantsRespected : Bool
  /-- Art. 12(3)(d): no effect on the internal market, no discrimination or distortion. -/
  marketNeutral : Bool
  /-- Art. 12(3)(e): no direct financial impact on non-participants' budgets. -/
  noBudgetImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): the procedure meets the conditions of the Regulation. -/
def JointProcurement.lawful (j : JointProcurement) : Bool :=
  j.commissionParty && j.participants.all Country.mayParticipate && j.agreementFirst &&
    j.assessmentBeforeLaunch && j.nonParticipantsRespected && j.marketNeutral && j.noBudgetImpact

/-- Art. 12(3)(a): a third country outside the list makes the procedure non-compliant. -/
theorem other_country_excluded (j : JointProcurement) (h : Country.other ∈ j.participants) :
    j.lawful = false := by
  have : j.participants.all Country.mayParticipate = false := by
    rw [List.all_eq_false]
    exact ⟨_, h, by decide⟩
  simp [JointProcurement.lawful, this]

/-! ## Alert notification (Art. 19) -/

/-- Art. 19(1): facts about the emergence or development of a threat. -/
structure AlertFacts where
  /-- Art. 19(1): the threat and its Art. 2(1) category. -/
  threat : Threat
  /-- Art. 19(1)(a): unusual or unexpected for the given place and time. -/
  unusual : Bool
  /-- Art. 19(1)(a): causes or may cause significant morbidity or mortality in humans. -/
  significantMorbidity : Bool
  /-- Art. 19(1)(a): grows or may grow rapidly in scale. -/
  rapidGrowth : Bool
  /-- Art. 19(1)(a): exceeds or may exceed national response capacity. -/
  exceedsCapacity : Bool
  /-- Art. 19(1)(b): affects or may affect more than one Member State (count). -/
  memberStatesAffected : Nat
  /-- Art. 19(1)(c): requires or may require a coordinated response at Union level. -/
  unionResponse : Bool
  /-- Art. 19(2): the WHO is notified of an event that may be a PHEIC. -/
  whoNotified : Bool
  /-- Art. 19(2): the WHO notification system and the EWRS are fully interoperable. -/
  fullInteroperability : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1)(a): one of the four alternative limbs. -/
def AlertFacts.pointA (a : AlertFacts) : Bool :=
  a.unusual || a.significantMorbidity || a.rapidGrowth || a.exceedsCapacity

/-- Art. 19(1): criteria (a), (b) and (c) are cumulative. -/
def AlertFacts.criteria (a : AlertFacts) : Bool :=
  a.threat.inScope && a.pointA && decide (2 ≤ a.memberStatesAffected) && a.unionResponse

/-- Art. 19(2): simultaneous EWRS alert for a WHO notification of a possible PHEIC, absent full
    interoperability, if the threat is within Art. 2(1). -/
def AlertFacts.whoAlert (a : AlertFacts) : Bool :=
  a.whoNotified && !a.fullInteroperability && a.threat.inScope

/-- Art. 19(1), (2): an alert must be notified in the EWRS. -/
def AlertFacts.alertRequired (a : AlertFacts) : Bool := a.criteria || a.whoAlert

/-- Art. 19(1)(b): a threat confined to one Member State does not meet the Art. 19(1) criteria. -/
theorem single_state_no_criteria (a : AlertFacts) (h : a.memberStatesAffected ≤ 1) :
    a.criteria = false := by
  have : decide (2 ≤ a.memberStatesAffected) = false := by simp; omega
  simp [AlertFacts.criteria, this]

/-- Art. 19(1), (2): a threat outside Art. 2(1) never triggers an EWRS alert. -/
theorem out_of_scope_no_alert (a : AlertFacts) (h : a.threat.inScope = false) :
    a.alertRequired = false := by
  simp [AlertFacts.alertRequired, AlertFacts.criteria, AlertFacts.whoAlert, h]

/-- Art. 19(1): meeting the criteria suffices, whatever happens with the WHO. -/
theorem criteria_alert (a : AlertFacts) (h : a.criteria = true) : a.alertRequired = true := by
  simp [AlertFacts.alertRequired, h]

/-- Art. 19(2): the EWRS alert is on time if not later than the WHO notification
    ("simultaneously"); times in minutes. -/
def whoAlertOnTime (whoAt ewrsAt : Nat) : Bool := decide (ewrsAt ≤ whoAt)

/-- Art. 19(3): items of information communicated with an alert. -/
inductive InfoItem where
  /-- Art. 19(3)(a). -/
  | agentTypeOrigin
  /-- Art. 19(3)(b). -/
  | dateAndPlace
  /-- Art. 19(3)(c). -/
  | transmission
  /-- Art. 19(3)(d). -/
  | toxicology
  /-- Art. 19(3)(e). -/
  | detectionMethods
  /-- Art. 19(3)(f). -/
  | publicHealthRisks
  /-- Art. 19(3)(g). -/
  | nationalMeasures
  /-- Art. 19(3)(h). -/
  | otherMeasures
  /-- Art. 19(3)(i). -/
  | countermeasureNeeds
  /-- Art. 19(3)(j). -/
  | assistanceRequests
  /-- Art. 19(3)(k): personal data for contact tracing, under Art. 28. -/
  | contactTracingData
  /-- Art. 19(3)(l). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19(3)(k) with Art. 28(2): contact-tracing data go through the selective messaging
    functionality. -/
def InfoItem.selectiveMessaging : InfoItem → Bool
  | .contactTracingData => true
  | _ => false

/-! ## Risk assessment (Art. 20) and publication (Arts. 20(4), 22(2)(d)) -/

/-- Art. 20(1): Union agencies and bodies which may carry out a risk assessment. -/
inductive Agency where
  /-- European Centre for Disease Prevention and Control. -/
  | ecdc
  /-- European Medicines Agency. -/
  | ema
  /-- European Food Safety Authority. -/
  | efsa
  /-- European Chemicals Agency. -/
  | echa
  /-- European Environment Agency. -/
  | eea
  /-- European Monitoring Centre for Drugs and Drug Addiction. -/
  | emcdda
  deriving DecidableEq, Repr

/-- Art. 20(1): facts for allocating the risk assessment. -/
structure RiskFacts where
  /-- Art. 20(1): the Art. 2(1) category. -/
  category : Category
  /-- Art. 20(1)(b): linked to medicinal products and medical devices. -/
  medicinalProducts : Bool
  /-- Art. 20(1)(c): within the mandate of EFSA. -/
  efsaMandate : Bool
  /-- Art. 20(1)(d): within the mandate of ECHA. -/
  echaMandate : Bool
  /-- Art. 20(1)(e): within the mandate of the EEA. -/
  eeaMandate : Bool
  /-- Art. 20(1)(f): within the mandate of the EMCDDA. -/
  emcddaMandate : Bool
  /-- Art. 20(1), second subparagraph: emanates from terrorist or criminal activity. -/
  criminal : Bool
  deriving DecidableEq, Repr

/-- Art. 20(1)(a) to (f): the agencies which may carry out the risk assessment. -/
def RiskFacts.assessors (r : RiskFacts) : List Agency :=
  (if r.category = .communicable ∨ r.category = .relatedSpecialIssue ∨
      r.category = .unknownOrigin then [.ecdc] else []) ++
  (if r.medicinalProducts then [.ema] else []) ++
  (if r.efsaMandate then [.efsa] else []) ++
  (if (r.category = .chemical ∨ r.category = .environmental) ∧ r.echaMandate
    then [.echa] else []) ++
  (if r.category = .environmental ∧ r.eeaMandate then [.eea] else []) ++
  (if r.category = .chemical ∧ r.emcddaMandate then [.emcdda] else [])

/-- Art. 20(3): the risk assessment needed is totally outside the mandates (no agency of
    Art. 20(1) is competent) or partially outside them (`partialGap`), so the Commission may
    provide an ad hoc risk assessment (if necessary for coordination, at the request of the HSC
    or on its own initiative). -/
def RiskFacts.adHocAssessment (r : RiskFacts) (partialGap : Bool) : Bool :=
  r.assessors.isEmpty || partialGap

/-- Art. 20(1), second subparagraph: the assessment is made in cooperation with Europol. -/
def RiskFacts.withEuropol (r : RiskFacts) : Bool := r.criminal

/-- Art. 20(1)(a): a communicable disease is always assessed by the ECDC. -/
theorem communicable_ecdc (r : RiskFacts) (h : r.category = .communicable) :
    Agency.ecdc ∈ r.assessors := by
  simp [RiskFacts.assessors, h]

/-- Art. 20(1)(d), (e): ECHA and the EEA never assess a communicable disease. -/
theorem communicable_not_echa (r : RiskFacts) (h : r.category = .communicable) :
    Agency.echa ∉ r.assessors ∧ Agency.eea ∉ r.assessors := by
  simp [RiskFacts.assessors, h]

/-- Arts. 20(4), 22(2)(d): a document to be made public was received on time if received at least
    24 hours before publication, or if urgency required immediate publication; times in minutes
    (`GDPR.Breach.minuteOf`). -/
def receivedBeforePublication (urgent : Bool) (receivedAt publishedAt : Nat) : Bool :=
  urgent || decide (receivedAt + 24 * 60 ≤ publishedAt)

/-- Arts. 20(4), 22(2)(d): earlier receipt never breaks the 24-hour rule. -/
theorem received_earlier {u : Bool} {r₁ r₂ p : Nat} (h : r₁ ≤ r₂)
    (h₂ : receivedBeforePublication u r₂ p = true) : receivedBeforePublication u r₁ p = true := by
  cases u <;> simp_all [receivedBeforePublication] <;> omega

/-- Arts. 20(4), 22(2)(d): the urgency exception allows immediate publication. -/
theorem urgent_immediate (r : Nat) : receivedBeforePublication true r r = true := rfl

/-- Arts. 20(4), 22(2)(d): without urgency, publication at the moment of receipt is too early. -/
theorem not_urgent_immediate (r : Nat) : receivedBeforePublication false r r = false := by
  simp [receivedBeforePublication]

/-! ## Coordination of response and recommendations (Arts. 21 and 22) -/

/-- Art. 21(2), (3): when the other Member States and the Commission must be informed. -/
inductive InformTiming where
  /-- Art. 21(2): before adopting or terminating the measures. -/
  | beforeAdoption
  /-- Art. 21(3): promptly upon adoption, in an urgency. -/
  | uponAdoption
  deriving DecidableEq, Repr

/-- Art. 21(2), (3): the timing of information on national public health measures. -/
def informTiming (urgent : Bool) : InformTiming :=
  if urgent then .uponAdoption else .beforeAdoption

/-- Art. 22(2): conditions of a recommendation on common temporary public health measures. -/
structure Recommendation where
  /-- Art. 22(2)(a): based on recommendations of the ECDC, the WHO, agencies or the Advisory
      Committee. -/
  evidenceBased : Bool
  /-- Art. 22(2)(b): respects Member States' responsibilities for health policy. -/
  respectsCompetences : Bool
  /-- Art. 22(2)(c): necessary, suitable and proportionate. -/
  proportionate : Bool
  /-- Art. 22(2)(d): urgency requiring immediate publication. -/
  urgent : Bool
  /-- Art. 22(2)(d): minute of receipt by the national competent authorities. -/
  receivedAt : Nat
  /-- Art. 22(2)(d): minute of publication. -/
  publishedAt : Nat
  deriving DecidableEq, Repr

/-- Art. 22(2)(a) to (d): the recommendation meets every condition. -/
def Recommendation.valid (r : Recommendation) : Bool :=
  r.evidenceBased && r.respectsCompetences && r.proportionate &&
    receivedBeforePublication r.urgent r.receivedAt r.publishedAt

/-! ## Public health emergency at Union level (Arts. 23 to 25) -/

/-- Art. 23(1), (3): facts for recognition by the Commission. -/
structure RecognitionFacts where
  /-- Art. 23(1): the threat and its Art. 2(1) category. -/
  threat : Threat
  /-- Art. 23(1): the threat endangers public health at Union level. -/
  endangersUnion : Bool
  /-- Art. 23(1): expert opinions issued by the ECDC, agencies or the Advisory Committee have been
      considered. -/
  opinionsConsidered : Bool
  /-- Art. 23(3): the Commission has liaised with the WHO beforehand. -/
  whoLiaised : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1), (3): the Commission may formally recognise a public health emergency at Union
    level. -/
def RecognitionFacts.mayRecognise (f : RecognitionFacts) : Bool :=
  f.threat.inScope && f.endangersUnion && f.opinionsConsidered && f.whoLiaised

/-- Art. 23(2): a recognition must be terminated as soon as the condition is no longer met. -/
def mustTerminate (recognised endangersUnion : Bool) : Bool := recognised && !endangersUnion

/-- Art. 23(1): an Art. 2(4) threat, outside Art. 2(1), cannot be recognised. -/
theorem no_recognition_outside_scope (f : RecognitionFacts) (h : f.threat.inScope = false) :
    f.mayRecognise = false := by
  simp [RecognitionFacts.mayRecognise, h]

/-- Art. 23(3): no recognition without prior liaison with the WHO. -/
theorem recognition_needs_who (f : RecognitionFacts) (h : f.whoLiaised = false) :
    f.mayRecognise = false := by
  simp [RecognitionFacts.mayRecognise, h]

/-- Art. 23(4) and Art. 29: the decision adopted by implementing act. -/
inductive Decision where
  /-- Art. 23(1): recognition. -/
  | recognition
  /-- Art. 23(2): termination. -/
  | termination
  deriving DecidableEq, Repr

/-- Art. 29(2), (3): implementing procedures. -/
inductive Procedure where
  /-- Art. 29(2): examination procedure (Art. 5 of Regulation 182/2011). -/
  | examination
  /-- Art. 29(3): immediately applicable acts (Art. 8 of Regulation 182/2011). -/
  | immediatelyApplicable
  deriving DecidableEq, Repr

/-- Art. 23(4): the procedures available; immediately applicable acts only for recognition and
    only on duly justified imperative grounds of urgency. -/
def procedures (d : Decision) (urgency : Bool) : List Procedure :=
  match d, urgency with
  | .recognition, true => [.examination, .immediatelyApplicable]
  | _, _ => [.examination]

/-- Art. 23(4): a termination is never adopted by an immediately applicable act. -/
theorem termination_examination_only (u : Bool) :
    Procedure.immediatelyApplicable ∉ procedures .termination u := by
  cases u <;> decide

/-- Art. 29(2), second subparagraph: under the examination procedure, no opinion of the committee
    means the Commission does not adopt the draft. -/
def examinationAdopts (opinion : Option Bool) : Bool := opinion == some true

/-- Art. 25(a) to (d): measures whose introduction recognition enables (non-exhaustive). -/
inductive Effect where
  /-- Art. 25(a): emergency measures under Regulation (EU) 2022/123. -/
  | reg2022_123Measures
  /-- Art. 25(b): mechanisms for shortages and medical countermeasures. -/
  | countermeasureMechanisms
  /-- Art. 25(c): ECDC support mobilising the EU Health Task Force. -/
  | healthTaskForce
  /-- Art. 25(d): activation of the IPCR arrangements. -/
  | ipcr
  deriving DecidableEq, Repr

/-- Art. 25: the measures enabled by a recognition under Art. 23. -/
def enabledEffects (recognised : Bool) : List Effect :=
  if recognised then [.reg2022_123Measures, .countermeasureMechanisms, .healthTaskForce, .ipcr]
  else []

/-- Art. 25: without recognition, none of these effects is enabled by Art. 25. -/
theorem no_effects_without_recognition : enabledEffects false = [] := rfl

/-- Art. 24(2), (6): permanent observers of the Advisory Committee; the Commission chairs it. -/
def advisoryPermanentObservers : List Agency := [.ecdc, .ema]

/-! ## Selective messaging (Art. 28) and delegated acts (Art. 31) -/

/-- Art. 28(4): day number by which a message with personal data must be erased: 14 days after
    posting (the day of posting does not count; no Art. 3(4) extension). -/
def erasureDeadline (posted : Date) : Nat := (Period.days 14).lastDay posted

/-- Art. 28(4): a message erased on `d` was erased in time. -/
def erasedInTime (posted d : Date) : Bool := decide (d.toDays ≤ erasureDeadline posted)

/-- Art. 28(4): a later posting never shortens the erasure deadline (and never by more). -/
theorem erasureDeadline_mono {a b : Date} (h : a ≤ b) : erasureDeadline a ≤ erasureDeadline b := by
  simp only [erasureDeadline, Period.lastDay]
  exact Nat.add_le_add_right h 14

/-- Art. 28(2): selective messages go only to Member States involved in the contact-tracing or
    medical evacuation measures. -/
def recipientsLawful (involved recipients : List Nat) : Bool :=
  recipients.all (fun r => involved.contains r)

/-- Art. 31(6): end of the objection period, two months after notification, or four if extended. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  periodEndDate hol notified (.months (if extended then 4 else 2))

/-! ## Evaluation (Art. 33) -/

/-- Art. 33: the k-th evaluation is due by 31 December of 2024 + 5k. -/
def evaluationDue (k : Nat) : Date := ⟨2024 + 5 * k, 12, 31⟩

/-- Art. 33: "every five years thereafter" is 60 months after 31 December 2024. -/
theorem evaluationDue_eq_addMonths (k : Nat) :
    evaluationDue k = (evaluationDue 0).addMonths (60 * k) := by
  simp only [evaluationDue, Date.addMonths]
  have h1 : ((2024 + 5 * 0) * 12 + (12 - 1) + 60 * k) / 12 = 2024 + 5 * k := by omega
  have h2 : ((2024 + 5 * 0) * 12 + (12 - 1) + 60 * k) % 12 + 1 = 12 := by omega
  rw [h1, h2, daysInMonth_dec]
  rfl

/-- Arts. 7(1), 9(1) and 33: the first reports (27 December 2023) precede the first evaluation
    (31 December 2024). -/
theorem first_report_before_evaluation : reportDue 0 < evaluationDue 0 := by decide

end EuLaw.Health.CrossBorderThreats
