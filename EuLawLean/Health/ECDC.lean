import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Comitology
import EuLawLean.Health.CrossBorderThreats

/-!
# European Centre for Disease Prevention and Control, Regulation (EC) No 851/2004

Regulation (EC) No 851/2004 of the European Parliament and of the Council of 21 April 2004
establishing a European centre for disease prevention and control (OJ L 142, 30.4.2004, p. 1),
ELI http://data.europa.eu/eli/reg/2004/851/oj.

Version used: consolidated text 02004R0851-20221226, which includes the only amending act
recorded by CELLAR, Regulation (EU) 2022/2370 of 23 November 2022 (OJ L 314, 6.12.2022, p. 1),
which extended the mandate of the Centre (Arts. 5a, 5b, 8a, 8b, 11a, 20a, 30a inserted). No later
amending act is recorded. Pending proposals were not checked against their text; none is
modelled.

The categories of serious cross-border threats to health are those of Regulation (EU) 2022/2371
(`EuLaw.Health.CrossBorderThreats.Category`); access to documents reuses
`EuLaw.Institutions.AccessToDocuments` (Regulation (EC) No 1049/2001), the committee procedure
reuses `EuLaw.Institutions.Comitology` (Regulation (EU) No 182/2011) and periods reuse
Regulation (EEC, Euratom) No 1182/71.

## Checked figures and rules
* Art. 3(1) second subparagraph: outbreaks of diseases of unknown origin: the Centre acts on its
  own initiative until the source is known; an outbreak clearly not of a communicable disease:
  only in cooperation with the coordinating competent bodies and upon their request, providing a
  risk assessment. Art. 3(2): thirteen tasks, points (a) to (m); points (j) and (m) at the
  request of the Commission or the HSC, or on the Centre's own initiative.
* Art. 4(a) to (f): obligations of the Member States, including (f) informing the Centre of any
  delay in meeting the timelines of point (a).
* Art. 5(3)(b), Art. 8a(1), Art. 8b(1): threats referred to in Art. 2(1)(a)(i), (a)(ii) and (d)
  of Regulation (EU) 2022/2371. Art. 5(4): each Member State designates a coordinating
  competent body and a national coordinator (focal points and operational contact points "as
  relevant") and notifies the Centre and the other Member States.
* Art. 6(1a): recommendations on the Centre's own initiative or at the request of the
  Commission or of the Member States through the HSC.
* Art. 7(1): scientific opinions (a) where Union law provides for consultation, (b) at the
  request of the European Parliament or a Member State, (c) of the Commission, the HSC or EMA,
  (d) on the Centre's own initiative. Art. 7(2): the request explains the issue and the Union
  interest, with sufficient background. Art. 7(3): opinions within a mutually agreed time frame
  (no default period). Art. 7(4): refusal or proposed amendments for duplicate or non-compliant
  requests, with reasons for a refusal. Art. 7(5): no re-examination without new scientific
  elements, with supporting information.
* Art. 8a(4): outside its mandate, and at the request of the agency or body carrying out the
  risk assessment, the Centre provides information and data without undue delay. Art. 8b(2):
  support for a Union coordinated response at the request of a Member State, the Council, the
  Commission, the HSC or Union bodies or agencies.
* Art. 9(2): scientific or technical assistance at the request of the Commission, the Member
  States, the HSC, third countries with an Art. 30 agreement and international organisations.
  Art. 9(3): requests carry a set deadline mutually agreed with the Centre. Art. 9(4): where
  the financial capacity is not adequate, the Centre assesses the request and explores other
  responses. Art. 9(5): the Management Board, Member States' authorities and the Commission are
  informed.
* Art. 11(4): in situations of urgency, epidemiological forecasts at the request of the
  Commission, the HSC, EMA, the Member States or on the Centre's own initiative.
* Art. 11a(1), (2), (6), (7): EU Health Task Force with a permanent capacity and an enhanced
  emergency capacity; the latter mobilised at the joint request of the Commission and Member
  States; missions to Member States at the joint request of the Commission and the Member States
  concerned; long-term capacity building in non-European third countries at the request of the
  Commission and Member States; composition (Centre staff, Member State experts, fellowship
  programmes, international and non-profit organisations); implementing acts under the
  examination procedure of Art. 30a(2).
* Art. 13: Management Board, director and staff, Advisory Forum.
* Art. 14(1): one member per Member State, two designated by the European Parliament, three
  appointed by the Commission (32 with 27 Member States). Art. 14(2): term three years,
  extendable. Art. 14(3): Chair for two years, extendable; at least two meetings a year, or at
  the request of at least a third of the members. Art. 14(5)(b): independent external
  evaluations every five years; (d) work programme before 31 January; (g) general report before
  31 March; (i) language rules by unanimity of the members. Art. 14(6): the director does not
  vote.
* Art. 15(1): simple majority of all members; two-thirds of all members for the Rules of
  Procedure, the internal rules of operation, the budget, the annual work programme and the
  appointment and removal of the director. Art. 15(2), (3): one vote each; an alternate votes in
  the member's absence.
* Art. 16(4): annual report forwarded by 15 June.
* Art. 17(1): appointment on a list of at least three candidates proposed by the Commission
  after an open competition, following a call published in the Official Journal and validated
  by the Board; five years, extendable once for up to five years. Art. 17(2): statement before
  the European Parliament before appointment.
* Art. 18(1), (2), (5): Advisory Forum of one representative per Member State plus three
  non-voting members nominated by the Commission; not members of the Board; term three years;
  at least four meetings a year, or at the request of at least a third of the members.
* Art. 19(2), (3): annual declarations of commitment and interests by Board members, the
  director, Forum members and external panel experts; declaration at each meeting and
  disqualification for the director, Forum members and panel experts.
* Art. 20(1): Regulation (EC) No 1049/2001 applies to documents held by the Centre. Art. 20(2):
  practical arrangements within six months of entry into force. Art. 20(3): complaint to the
  Ombudsman or action before the Court of Justice against decisions under Art. 8 of Regulation
  1049/2001.
* Art. 21(1), (3): confidential information for which confidential treatment was requested and
  justified is not divulged, except where it must be made public to protect public health;
  information submitted by a Member State needs its prior consent; conclusions of opinions on
  foreseeable health effects are never confidential.
* Art. 22(2): budget in balance. Art. 22(5): draft single programming document by 31 January.
  Art. 22(10): opinion of a branch of the budgetary authority within six weeks of notification.
* Art. 23(2), (3), (6), (8), (10): provisional accounts by 1 March; to the Court of Auditors by
  31 March; final accounts by 1 July; reply to the Court of Auditors by 30 September; discharge
  before 30 April of year N + 2.
* Art. 28(1) to (4): administrative appeal to the Commission by Member States, Board members and
  third parties directly and individually concerned, within 15 days of awareness; Commission
  decision within one month, silence being an implied dismissal; action for annulment under
  Art. 263 TFEU.
* Art. 30(1): participation of countries with agreements under which they apply legislation of
  equivalent effect.
* Art. 30a(2): examination procedure; where the committee delivers no opinion the Commission does
  not adopt the draft.
* Art. 31(1), (2): Commission report by 2025; independent external evaluation by 2025 and every
  five years thereafter, the first examining an extension to non-communicable diseases.
* Art. 32: operational by 20 May 2005. Art. 33: entry into force on the twentieth day after
  publication (20 May 2004).

## Assumptions
* Art. 7: Art. 7(5) (issue already covered, no new scientific elements) is checked before
  Art. 7(4); an own-initiative opinion involves no request, so Art. 7(2) and (4) do not apply.
* Art. 7(2) applies to all requests of Art. 7(1), including consultations required by Union law.
* Art. 6(1a): "the Member States through the HSC" is modelled as a request by the HSC.
* Art. 9(4) names the Commission, a Member State, a third country or an international
  organisation; it is applied to every request admissible under Art. 9(2), including the HSC.
* Art. 11a: the permanent capacity is treated as available under the Art. 11a(2) framework
  without a joint request; only the enhanced emergency capacity and missions to Member States
  need the joint request.
* Arts. 14(3) and 18(5): "at least a third" is `3 * requesting ≥ members`.
* Art. 14(5)(d), (g), Art. 23(10): "before" a date is strict; "by" a date includes the date.
  Art. 23(8): 30 September of the year following the financial year.
* Art. 15(1): "of all members" counts every seat, present or not; an absent member without an
  alternate present counts as not in favour.
* Art. 17(1): extensions are counted in months; the list of extensions has at most one element.
* Art. 19(3) does not name Board members; they are bound only by the annual declaration of
  Art. 19(2).
* Art. 20(3): only decisions on confirmatory applications (Art. 8 of Regulation 1049/2001) open
  the remedies; the reference to Art. 230 TFEU is read as the action for annulment (Art. 263
  TFEU, formerly Art. 230 EC).
* Art. 21(1): a Member State's consent is required in addition to the public-health ground,
  unless the information is not confidential or is a conclusion under Art. 21(3), which
  prevails.
* Arts. 22(10) and 28: periods are counted under Regulation 1182/71 (day of the event excluded,
  end moved to the next working day); "by 2025" in Art. 31 is read as within the year 2025.
* Art. 31(2) and Art. 14(5)(b): evaluation years are 2025 + 5k.
* Art. 33: Regulation 2022/2370 applies from the date of the consolidated version, 26 December
  2022, the twentieth day after its publication.
-/

namespace EuLaw.Health.ECDC

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Health.CrossBorderThreats (Category)

/-! ## Dates (Arts. 20(2), 32, 33) -/

/-- Art. 33: publication in the Official Journal (OJ L 142, 30.4.2004). -/
def published : Date := ⟨2004, 4, 30⟩

/-- Art. 33: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2004, 5, 20⟩

/-- Art. 33: the date of entry into force follows the default rule of the Official Journal
    module. -/
theorem inForce_eq : EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 32: the Centre is operational by 20 May 2005. -/
def operationalBy : Date := ⟨2005, 5, 20⟩

/-- Art. 32: one year after entry into force. -/
theorem operationalBy_eq : inForce.addMonths 12 = operationalBy := by decide

/-- Art. 20(2): practical arrangements for Regulation 1049/2001 within six months of entry into
    force. -/
def accessArrangementsDue : Date := inForce.addMonths 6

/-- Art. 20(2): that is 20 November 2004. -/
theorem accessArrangementsDue_eq : accessArrangementsDue = ⟨2004, 11, 20⟩ := by decide

/-- Arts. 5a, 5b, 8a, 8b, 11a, 20a and 30a (inserted by Regulation (EU) 2022/2370): publication
    of the amending Regulation (OJ L 314, 6.12.2022). -/
def amendmentPublished : Date := ⟨2022, 12, 6⟩

/-- Arts. 5a to 30a as amended: date of the consolidated version including Regulation (EU)
    2022/2370. -/
def amendmentInForce : Date := ⟨2022, 12, 26⟩

/-- Arts. 5a to 30a as amended: the consolidated date is the twentieth day after publication of
    Regulation (EU) 2022/2370. -/
theorem amendmentInForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amendmentPublished none = amendmentInForce := by
  decide

/-! ## Mission (Art. 3(1)) and tasks (Art. 3(2)) -/

/-- Art. 3(1) second subparagraph: kinds of outbreak. -/
inductive Outbreak where
  /-- Art. 3(1): a communicable disease. -/
  | communicable
  /-- Art. 3(1): a related special health issue. -/
  | relatedSpecialIssue
  /-- Art. 3(1) second subparagraph: a disease of unknown origin, source not yet known. -/
  | unknownOrigin
  /-- Art. 3(1) second subparagraph: clearly not of a communicable disease. -/
  | clearlyNotCommunicable
  deriving DecidableEq, Repr

/-- Art. 3(1): the Centre may act on its own initiative (for an outbreak of unknown origin it
    shall do so until the source is known). -/
def Outbreak.ownInitiative : Outbreak → Bool
  | .clearlyNotCommunicable => false
  | _ => true

/-- Art. 3(1) second subparagraph: the Centre may act, given whether the coordinating competent
    bodies have requested it. -/
def Outbreak.mayAct (o : Outbreak) (requestedByCoordinatingBodies : Bool) : Bool :=
  o.ownInitiative || requestedByCoordinatingBodies

/-- Art. 3(1) second subparagraph: for an outbreak clearly not of a communicable disease, the
    Centre acts only upon request, and then provides a risk assessment. -/
theorem nonCommunicable_needs_request (r : Bool) :
    Outbreak.clearlyNotCommunicable.mayAct r = r := by
  cases r <;> rfl

/-- Art. 3(1): any other outbreak may be addressed without a request. -/
theorem others_own_initiative (o : Outbreak) (h : o ≠ .clearlyNotCommunicable) (r : Bool) :
    o.mayAct r = true := by
  cases o <;> simp_all [Outbreak.mayAct, Outbreak.ownInitiative]

/-- Art. 3(2), points (a) to (m): the tasks of the Centre. -/
inductive Task where
  /-- Art. 3(2)(a): collect, evaluate and disseminate scientific and technical data. -/
  | dataCollection
  /-- Art. 3(2)(b): common indicators. -/
  | commonIndicators
  /-- Art. 3(2)(c): analyses, advice, opinions, recommendations, modelling. -/
  | scientificAdvice
  /-- Art. 3(2)(d): networking and dedicated surveillance networks. -/
  | networking
  /-- Art. 3(2)(e): exchange of information and training. -/
  | exchange
  /-- Art. 3(2)(f): monitoring health system capacity. -/
  | healthSystemCapacity
  /-- Art. 3(2)(g): on-site visits. -/
  | onSiteVisits
  /-- Art. 3(2)(h): support to national monitoring of response. -/
  | responseMonitoring
  /-- Art. 3(2)(i): research priorities and Union funding. -/
  | research
  /-- Art. 3(2)(j): guidelines for surveillance, diagnosis and case management. -/
  | guidelines
  /-- Art. 3(2)(k): epidemic and outbreak response, including through the EU Health Task Force. -/
  | outbreakResponse
  /-- Art. 3(2)(l): IHR preparedness capacities. -/
  | ihrPreparedness
  /-- Art. 3(2)(m): communication to the public in all official languages. -/
  | publicCommunication
  deriving DecidableEq, Repr

/-- Art. 3(2): the list of tasks. -/
def tasks : List Task :=
  [.dataCollection, .commonIndicators, .scientificAdvice, .networking, .exchange,
   .healthSystemCapacity, .onSiteVisits, .responseMonitoring, .research, .guidelines,
   .outbreakResponse, .ihrPreparedness, .publicCommunication]

/-- Art. 3(2): thirteen tasks, points (a) to (m), each listed once. -/
theorem tasks_complete (t : Task) : t ∈ tasks := by cases t <;> decide

/-- Art. 3(2): thirteen points. -/
theorem tasks_length : tasks.length = 13 := rfl

/-! ## Who may ask the Centre (Arts. 3(2), 6(1a), 7(1), 8b(2), 9(2), 11(4)) -/

/-- Arts. 3(2)(j), 6(1a), 7(1), 8b(2), 9(2) and 11(4): the persons and bodies from which a
    request may come, or the Centre itself. -/
inductive Requester where
  /-- The European Parliament. -/
  | europeanParliament
  /-- The Council. -/
  | council
  /-- The Commission. -/
  | commission
  /-- A Member State. -/
  | memberState
  /-- The Health Security Committee (Art. 4 of Regulation 2022/2371). -/
  | hsc
  /-- The European Medicines Agency. -/
  | ema
  /-- Another Union body or agency. -/
  | otherUnionBody
  /-- A third country with an agreement under Art. 30. -/
  | thirdCountryWithAgreement
  /-- Any other third country. -/
  | otherThirdCountry
  /-- An international organisation, in particular the WHO. -/
  | internationalOrganisation
  /-- The Centre on its own initiative. -/
  | ownInitiative
  deriving DecidableEq, Repr

/-- Art. 7(1)(b) to (d): who may request a scientific opinion (point (a), consultation required
    by Union law, is a separate input). -/
def Requester.mayRequestOpinion : Requester → Bool
  | .europeanParliament | .memberState | .commission | .hsc | .ema | .ownInitiative => true
  | _ => false

/-- Art. 9(2): who may request scientific or technical assistance. -/
def Requester.mayRequestAssistance : Requester → Bool
  | .commission | .memberState | .hsc | .thirdCountryWithAgreement | .internationalOrganisation =>
    true
  | _ => false

/-- Art. 8b(2): who may request support for a Union coordinated response. -/
def Requester.mayRequestResponseSupport : Requester → Bool
  | .memberState | .council | .commission | .hsc | .ema | .otherUnionBody => true
  | _ => false

/-- Art. 3(2)(j) and (m): guidelines and public communication at the request of the Commission
    or the HSC, or on the Centre's own initiative. -/
def Requester.mayRequestGuidelines : Requester → Bool
  | .commission | .hsc | .ownInitiative => true
  | _ => false

/-- Art. 6(1a): recommendations on the Centre's own initiative or at the request of the
    Commission or of the Member States through the HSC. -/
def Requester.mayRequestRecommendations : Requester → Bool
  | .commission | .hsc | .ownInitiative => true
  | _ => false

/-- Art. 11(4): epidemiological forecasts at the request of the Commission, the HSC, EMA, the
    Member States or on the Centre's own initiative. -/
def Requester.mayRequestForecast : Requester → Bool
  | .commission | .hsc | .ema | .memberState | .ownInitiative => true
  | _ => false

/-- Art. 11(4): forecasts are made available in situations of urgency related to the severity,
    novelty or speed of spread of a serious cross-border threat to health. -/
def forecastDue (urgency : Bool) (r : Requester) : Bool := urgency && r.mayRequestForecast

/-- Arts. 7(1) and 8b(2): the Council is not listed among those who may request a scientific
    opinion, but may request support for a coordinated response. -/
theorem council_opinion_vs_response :
    Requester.council.mayRequestOpinion = false ∧
      Requester.council.mayRequestResponseSupport = true := ⟨rfl, rfl⟩

/-- Arts. 7(1)(b) and 9(2): the European Parliament may request an opinion but not technical
    assistance. -/
theorem parliament_opinion_not_assistance :
    Requester.europeanParliament.mayRequestOpinion = true ∧
      Requester.europeanParliament.mayRequestAssistance = false := ⟨rfl, rfl⟩

/-- Art. 9(2): a third country without an Art. 30 agreement may not request assistance. -/
theorem thirdCountry_needs_agreement :
    Requester.otherThirdCountry.mayRequestAssistance = false ∧
      Requester.thirdCountryWithAgreement.mayRequestAssistance = true := ⟨rfl, rfl⟩

/-! ## Scientific opinions (Art. 7) -/

/-- Art. 7(1), (2), (4), (5): facts about a request for a scientific opinion. -/
structure OpinionRequest where
  /-- Art. 7(1): who asks. -/
  requester : Requester
  /-- Art. 7(1)(a): Union legislation provides that the Centre is to be consulted. -/
  legallyRequired : Bool
  /-- Art. 7(2): the scientific issue is clearly explained. -/
  explainsIssue : Bool
  /-- Art. 7(2): the Union interest concerned is explained. -/
  statesUnionInterest : Bool
  /-- Art. 7(2): sufficient background information. -/
  sufficientBackground : Bool
  /-- Art. 7(4): different requests are made on the same issue. -/
  duplicate : Bool
  /-- Art. 7(5): the Centre has already delivered an opinion on the specific issue. -/
  alreadyDelivered : Bool
  /-- Art. 7(5): scientific elements justify re-examination. -/
  newScientificElements : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the request meets the formal requirements. -/
def OpinionRequest.wellFormed (r : OpinionRequest) : Bool :=
  r.explainsIssue && r.statesUnionInterest && r.sufficientBackground

/-- Art. 7(1): the opinion falls under one of points (a) to (d). -/
def OpinionRequest.entitled (r : OpinionRequest) : Bool :=
  r.legallyRequired || r.requester.mayRequestOpinion

/-- Arts. 7(1), (4), (5): how the Centre handles the request. -/
inductive OpinionResponse where
  /-- Art. 7(1): no basis for an opinion. -/
  | notEntitled
  /-- Art. 7(1)(d): own initiative, no request to answer. -/
  | atDiscretion
  /-- Art. 7(5): information supporting the conclusion that no re-examination is justified. -/
  | noReexamination
  /-- Art. 7(4): the Centre may refuse (with reasons) or propose amendments. -/
  | mayRefuseOrAmend
  /-- Art. 7(1): the Centre issues the opinion. -/
  | mustIssue
  deriving DecidableEq, Repr

/-- Arts. 7(1), (4), (5): the response to a request. -/
def opinionResponse (r : OpinionRequest) : OpinionResponse :=
  if !r.entitled then .notEntitled
  else if r.requester = .ownInitiative && !r.legallyRequired then .atDiscretion
  else if r.alreadyDelivered && !r.newScientificElements then .noReexamination
  else if r.duplicate || !r.wellFormed then .mayRefuseOrAmend
  else .mustIssue

/-- Art. 7(4) second sentence: a refusal is lawful only where Art. 7(4) allows it and reasons are
    given to the requester. -/
def refusalLawful (r : OpinionRequest) (reasonsGiven : Bool) : Bool :=
  opinionResponse r == .mayRefuseOrAmend && reasonsGiven

/-- Art. 7(3): an opinion is on time if issued within the mutually agreed time frame. -/
def opinionOnTime (agreedDeadline issued : Date) : Bool := decide (issued ≤ agreedDeadline)

/-- Art. 7(1)(a): a consultation required by Union law is always within Art. 7(1), whoever
    transmits it. -/
theorem legallyRequired_entitled (r : OpinionRequest) (h : r.legallyRequired = true) :
    r.entitled = true := by
  simp [OpinionRequest.entitled, h]

/-- Art. 7(1), (2), (4), (5): an entitled, well-formed, new and single request from another body
    must be answered with an opinion. -/
theorem mustIssue_of (r : OpinionRequest) (he : r.entitled = true)
    (ho : r.requester ≠ .ownInitiative) (hn : r.alreadyDelivered = false)
    (hd : r.duplicate = false) (hw : r.wellFormed = true) : opinionResponse r = .mustIssue := by
  simp [opinionResponse, he, ho, hn, hd, hw]

/-- Art. 7(4): a refusal without reasons is never lawful. -/
theorem refusal_needs_reasons (r : OpinionRequest) : refusalLawful r false = false := by
  simp [refusalLawful]

/-- Art. 7(4): a request that must be answered cannot be refused. -/
theorem no_refusal_of_mustIssue (r : OpinionRequest) (h : opinionResponse r = .mustIssue)
    (b : Bool) : refusalLawful r b = false := by
  simp [refusalLawful, h]

/-- Art. 7(3): a later deadline never turns a timely opinion into a late one. -/
theorem opinionOnTime_mono {d₁ d₂ i : Date} (h : d₁ ≤ d₂) (ht : opinionOnTime d₁ i = true) :
    opinionOnTime d₂ i = true := by
  simp only [opinionOnTime, decide_eq_true_eq] at *
  show i.toDays ≤ d₂.toDays
  have h1 : i.toDays ≤ d₁.toDays := ht
  have h2 : d₁.toDays ≤ d₂.toDays := h
  omega

/-! ## Scientific and technical assistance (Art. 9) -/

/-- Art. 9(2) to (4): a request for assistance. -/
structure AssistanceRequest where
  /-- Art. 9(2): who asks. -/
  requester : Requester
  /-- Art. 9(3): the set deadline, if any. -/
  deadline : Option Date
  /-- Art. 9(3): the deadline is mutually agreed with the Centre. -/
  deadlineAgreed : Bool
  /-- Art. 9(4): the financial capacity of the Centre is adequate. -/
  financialCapacity : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2) to (4): handling of a request for assistance. -/
inductive AssistanceHandling where
  /-- Art. 9(2): the requester is not listed. -/
  | notEntitled
  /-- Art. 9(3): no mutually agreed deadline yet. -/
  | deadlineMissing
  /-- Art. 9(2): the Centre provides assistance. -/
  | provide
  /-- Art. 9(4): the Centre assesses the request and explores other responses. -/
  | assessAndExplore
  deriving DecidableEq, Repr

/-- Art. 9(2) to (4): how the Centre handles the request. -/
def AssistanceRequest.handling (a : AssistanceRequest) : AssistanceHandling :=
  if !a.requester.mayRequestAssistance then .notEntitled
  else if a.deadline.isNone || !a.deadlineAgreed then .deadlineMissing
  else if a.financialCapacity then .provide
  else .assessAndExplore

/-- Art. 9(5): bodies informed of each request and its outcome. -/
inductive Informed where
  /-- The Management Board (Art. 14). -/
  | managementBoard
  /-- Member States' authorities. -/
  | memberStateAuthorities
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 9(5): the list of bodies informed. -/
def informedOfAssistance : List Informed := [.managementBoard, .memberStateAuthorities, .commission]

/-- Art. 9(3): without an agreed deadline the Centre never provides assistance. -/
theorem no_deadline_no_provision (a : AssistanceRequest) (h : a.deadline = none) :
    a.handling ≠ .provide := by
  unfold AssistanceRequest.handling
  simp [h]
  split <;> simp

/-! ## Risk assessment and response coordination (Arts. 5(3)(b), 8a, 8b) -/

/-- Arts. 5(3)(b), 8a(1) and 8b(1): the threats of Art. 2(1)(a)(i), (a)(ii) and (d) of
    Regulation 2022/2371 for which the Centre detects, assesses and supports response. -/
def ecdcThreat : Category → Bool
  | .communicable | .relatedSpecialIssue | .unknownOrigin => true
  | _ => false

/-- Arts. 8a(1) and 13 of Regulation 2022/2371: every threat under the epidemiological
    surveillance network is within the Centre's risk-assessment mandate. -/
theorem surveilled_ecdcThreat (c : Category) (h : c.surveilled = true) : ecdcThreat c = true := by
  cases c <;> simp_all [Category.surveilled, ecdcThreat]

/-- Art. 8a(1): chemical, environmental and biotoxin threats are outside the Centre's mandate,
    while threats of unknown origin are inside it although not under surveillance. -/
theorem ecdcThreat_examples :
    ecdcThreat .chemical = false ∧ ecdcThreat .environmental = false ∧
      ecdcThreat .biotoxin = false ∧ ecdcThreat .unknownOrigin = true ∧
      Category.unknownOrigin.surveilled = false := by decide

/-- Art. 8a(4): outside its mandate, the Centre provides its information and data to the agency
    or body carrying out the risk assessment, at its request, without undue delay. -/
def mustShareData (c : Category) (requestedByAssessor : Bool) : Bool :=
  !ecdcThreat c && requestedByAssessor

/-! ## Member States (Arts. 4 and 5(4)) -/

/-- Art. 4(a) to (f): the obligations of a Member State towards the Centre. -/
structure MemberStateConduct where
  /-- Art. 4(a): regular communication of surveillance and capacity data. -/
  communicatesData : Bool
  /-- Art. 4(b): notification through the EWRS as soon as detected. -/
  notifiesThroughEWRS : Bool
  /-- Art. 4(c): identification of experts available for the Union response. -/
  identifiesExperts : Bool
  /-- Art. 4(d): national plans and reporting under Arts. 6 and 7 of Regulation 2022/2371. -/
  plansAndReports : Bool
  /-- Art. 4(e): facilitating the digitalisation of data collection. -/
  digitalises : Bool
  /-- Art. 4(f): whether the Member State is late with point (a). -/
  late : Bool
  /-- Art. 4(f): whether it informed the Centre about the delay. -/
  delayReported : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the Member State meets all obligations; a delay is acceptable under point (f) only
    if reported (the delay itself remains a breach of point (a) where `communicatesData` is
    false). -/
def MemberStateConduct.compliant (m : MemberStateConduct) : Bool :=
  m.communicatesData && m.notifiesThroughEWRS && m.identifiesExperts && m.plansAndReports &&
    m.digitalises && (!m.late || m.delayReported)

/-- Art. 4(f): an unreported delay is a breach whatever else the Member State does. -/
theorem unreported_delay (m : MemberStateConduct) (h1 : m.late = true)
    (h2 : m.delayReported = false) : m.compliant = false := by
  simp [MemberStateConduct.compliant, h1, h2]

/-- Art. 5(4): designations by a Member State. -/
structure Designations where
  /-- Art. 5(4): a coordinating competent body. -/
  coordinatingBody : Bool
  /-- Art. 5(4): a national coordinator. -/
  nationalCoordinator : Bool
  /-- Art. 5(4): national focal points and operational contact points ("as relevant"). -/
  focalPoints : Bool
  /-- Art. 5(4) fourth subparagraph: the Centre and other Member States are notified. -/
  notified : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4): the mandatory designations are made and notified; focal points are required only
    "as relevant" and are not checked. -/
def Designations.valid (d : Designations) : Bool :=
  d.coordinatingBody && d.nationalCoordinator && d.notified

/-! ## EU Health Task Force (Art. 11a) -/

/-- Art. 11a(1): the two capacities of the EU Health Task Force. -/
inductive Capacity where
  /-- Art. 11a(1), (2) first subparagraph, (6): the permanent capacity. -/
  | permanent
  /-- Art. 11a(1), (2) second subparagraph: the enhanced emergency capacity. -/
  | enhancedEmergency
  deriving DecidableEq, Repr

/-- Art. 11a(2) second subparagraph: the enhanced emergency capacity is mobilised at the joint
    request of the Commission and Member States. -/
def mobilised (c : Capacity) (commissionRequests memberStatesRequest : Bool) : Bool :=
  match c with
  | .permanent => true
  | .enhancedEmergency => commissionRequests && memberStatesRequest

/-- Art. 11a(6): a mission to a Member State needs the joint request of the Commission and the
    Member State concerned. -/
def missionToMemberState (commissionRequests memberStateRequests : Bool) : Bool :=
  commissionRequests && memberStateRequests

/-- Art. 11a(7): long-term capacity building in non-European third countries at the request of
    the Commission and Member States. -/
def capacityBuilding (commissionRequests memberStatesRequest nonEuropean : Bool) : Bool :=
  commissionRequests && memberStatesRequest && nonEuropean

/-- Art. 11a(2): neither the Commission nor the Member States alone can mobilise the enhanced
    emergency capacity. -/
theorem enhanced_needs_both :
    mobilised .enhancedEmergency true false = false ∧
      mobilised .enhancedEmergency false true = false ∧
      mobilised .enhancedEmergency true true = true := ⟨rfl, rfl, rfl⟩

/-- Art. 11a(1) third sentence: contributors to the EU Health Task Force. -/
inductive Contributor where
  /-- The Centre's staff. -/
  | centreStaff
  /-- Experts from Member States. -/
  | memberStateExperts
  /-- Fellowship programmes. -/
  | fellowshipProgrammes
  /-- International organisations. -/
  | internationalOrganisations
  /-- Non-profit organisations. -/
  | nonProfitOrganisations
  deriving DecidableEq, Repr

/-- Art. 11a(1): the composition of the EU Health Task Force. -/
def taskForceComposition : List Contributor :=
  [.centreStaff, .memberStateExperts, .fellowshipProgrammes, .internationalOrganisations,
   .nonProfitOrganisations]

/-! ## Committee procedure (Arts. 11a(2) and 30a) -/

/-- Art. 30a(1), (2): the committee on serious cross-border threats to health in the examination
    procedure; the basic act bars adoption where no opinion is delivered (Art. 5(4) second
    subparagraph, point (b), of Regulation 182/2011). -/
def committeeContext : EuLaw.Institutions.Comitology.Context :=
  { subject := .healthSafety, noOpinionBars := true }

/-- Art. 30a(2) second subparagraph: the Commission is never merely free to adopt: either the
    committee's positive opinion obliges it, or it may not adopt. -/
theorem art30a_never_discretionary (b : EuLaw.Institutions.Ballot) :
    EuLaw.Institutions.Comitology.examinationOutcome committeeContext b ≠ .mayAdopt := by
  unfold EuLaw.Institutions.Comitology.examinationOutcome
  split <;> simp [committeeContext, EuLaw.Institutions.Comitology.NoOpinionBarred,
    EuLaw.Institutions.Comitology.Subject.sensitive]

/-! ## Bodies and Management Board (Arts. 13 and 14) -/

/-- Art. 13: the bodies of the Centre. -/
inductive Body where
  /-- Art. 13(a): the Management Board. -/
  | managementBoard
  /-- Art. 13(b): the director and staff. -/
  | director
  /-- Art. 13(c): the Advisory Forum. -/
  | advisoryForum
  deriving DecidableEq, Repr

/-- Art. 14(1): number of Board members with `n` Member States (one each, two from the European
    Parliament, three from the Commission). -/
def boardMembers (memberStates : Nat) : Nat := memberStates + 2 + 3

/-- Art. 14(1): 32 members with 27 Member States. -/
theorem boardMembers_27 : boardMembers 27 = 32 := rfl

/-- Art. 14(2): members' term of office, in years (extendable). -/
def boardTermYears : Nat := 3

/-- Art. 14(3): term of the Chair, in years (extendable). -/
def chairTermYears : Nat := 2

/-- Arts. 14(3) and 18(5): a meeting is called at the request of at least a third of the
    members. -/
def mayConvene (members requesting : Nat) : Bool := decide (members ≤ 3 * requesting)

/-- Art. 14(3): at least two Board meetings a year. -/
def boardMeetingsSufficient (held : Nat) : Bool := decide (2 ≤ held)

/-- Art. 14(5)(d): the work programme for the coming year is adopted before 31 January. -/
def workProgrammeOnTime (year : Nat) (adopted : Date) : Bool := decide (adopted < ⟨year, 1, 31⟩)

/-- Art. 14(5)(g): the general report on the previous year is adopted before 31 March. -/
def generalReportOnTime (year : Nat) (adopted : Date) : Bool := decide (adopted < ⟨year, 3, 31⟩)

/-- Arts. 14(3) and 18(5): more requesting members never prevent a meeting. -/
theorem mayConvene_mono (m : Nat) {a b : Nat} (h : a ≤ b) (ha : mayConvene m a = true) :
    mayConvene m b = true := by
  simp only [mayConvene, decide_eq_true_eq] at *
  omega

/-! ## Voting (Art. 15, Art. 14(5)(i)) -/

/-- Arts. 14(5)(i) and 15(1): matters decided by the Management Board. -/
inductive Matter where
  /-- Art. 15(1): Rules of Procedure. -/
  | rulesOfProcedure
  /-- Art. 15(1): internal rules of operation. -/
  | internalRules
  /-- Art. 15(1): the budget. -/
  | budget
  /-- Art. 15(1): the annual work programme. -/
  | annualWorkProgramme
  /-- Art. 15(1): appointment of the director. -/
  | appointDirector
  /-- Art. 15(1): removal of the director. -/
  | removeDirector
  /-- Art. 14(5)(i): language rules. -/
  | languageRules
  /-- Art. 15(1): any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 14(5)(i) and 15(1): majorities, always of all members. -/
inductive Majority where
  /-- Art. 15(1): simple majority of all members. -/
  | simple
  /-- Art. 15(1): two-thirds majority of all members. -/
  | twoThirds
  /-- Art. 14(5)(i): unanimity of the members. -/
  | unanimity
  deriving DecidableEq, Repr

/-- Arts. 14(5)(i) and 15(1): the majority required for each matter. -/
def Matter.majority : Matter → Majority
  | .rulesOfProcedure | .internalRules | .budget | .annualWorkProgramme | .appointDirector
  | .removeDirector => .twoThirds
  | .languageRules => .unanimity
  | .other => .simple

/-- Arts. 14(5)(i) and 15(1): the majority is reached with `inFavour` votes out of `members`. -/
def Majority.met : Majority → Nat → Nat → Bool
  | .simple, members, inFavour => decide (members < 2 * inFavour)
  | .twoThirds, members, inFavour => decide (2 * members ≤ 3 * inFavour)
  | .unanimity, members, inFavour => decide (members ≤ inFavour)

/-- Art. 15(1): the Board adopts the decision. -/
def boardAdopts (m : Matter) (members inFavour : Nat) : Bool := m.majority.met members inFavour

/-- Art. 15(1): minimum number of votes in favour. -/
def minVotes : Majority → Nat → Nat
  | .simple, members => members / 2 + 1
  | .twoThirds, members => (2 * members + 2) / 3
  | .unanimity, members => members

/-- Art. 15(1): `minVotes` is exactly the threshold. -/
theorem met_iff (k : Majority) (m f : Nat) : k.met m f = true ↔ minVotes k m ≤ f := by
  cases k <;> simp [Majority.met, minVotes] <;> omega

/-- Art. 15(1): more votes in favour never lose a decision. -/
theorem met_mono (k : Majority) (m : Nat) {f g : Nat} (h : f ≤ g) (hf : k.met m f = true) :
    k.met m g = true := by
  rw [met_iff] at *
  omega

/-- Arts. 14(5)(i) and 15(1): unanimity implies two-thirds, which implies a simple majority
    (for a non-empty Board). -/
theorem majority_chain (m f : Nat) (hm : 0 < m) :
    (Majority.unanimity.met m f = true → Majority.twoThirds.met m f = true) ∧
      (Majority.twoThirds.met m f = true → Majority.simple.met m f = true) := by
  simp [Majority.met]
  omega

/-- Art. 15(1): with 32 members, 17 votes for a simple majority and 22 for two thirds. -/
theorem minVotes_32 : minVotes .simple 32 = 17 ∧ minVotes .twoThirds 32 = 22 ∧
    minVotes .unanimity 32 = 32 := ⟨rfl, rfl, rfl⟩

/-- Arts. 14(1) and 15(1): the 27 Member State members alone reach two thirds; the five members
    from the Parliament and the Commission alone cannot pass any decision. -/
theorem memberStates_alone :
    boardAdopts .budget (boardMembers 27) 27 = true ∧
      boardAdopts .other (boardMembers 27) 5 = false := by decide

/-- Art. 15(1): eleven members against (or absent) block the appointment of the director. -/
theorem blocking_eleven : boardAdopts .appointDirector (boardMembers 27) 21 = false := by decide

/-- Art. 15(2), (3): a seat on the Board at a vote. -/
structure Seat where
  /-- The member is present. -/
  memberPresent : Bool
  /-- Art. 15(3): the alternate is present. -/
  alternatePresent : Bool
  /-- The vote cast for the seat is in favour. -/
  inFavour : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2), (3): the seat counts in favour if the member, or in the member's absence the
    alternate, votes in favour. -/
def Seat.countsInFavour (s : Seat) : Bool := (s.memberPresent || s.alternatePresent) && s.inFavour

/-- Art. 15(1): number of seats in favour. -/
def countInFavour (seats : List Seat) : Nat := (seats.filter Seat.countsInFavour).length

/-- Art. 15(1): decision on a matter, the denominator being all members. -/
def boardDecision (m : Matter) (seats : List Seat) : Bool :=
  boardAdopts m seats.length (countInFavour seats)

/-- Helper for Art. 15(1): votes in favour never exceed the number of members. -/
theorem countInFavour_le (seats : List Seat) : countInFavour seats ≤ seats.length :=
  List.length_filter_le _ _

/-- Art. 15(3): a seat with neither the member nor the alternate present never counts in
    favour. -/
theorem absent_not_counted (b : Bool) : (Seat.mk false false b).countsInFavour = false := rfl

/-! ## Director (Arts. 16 and 17) -/

/-- Art. 16(4): the annual report is forwarded by 15 June. -/
def annualReportDue (year : Nat) : Date := ⟨year, 6, 15⟩

/-- Art. 17(1), (2): facts of an appointment of the director. -/
structure DirectorAppointment where
  /-- Art. 17(1): candidates on the Commission's list. -/
  candidates : Nat
  /-- Art. 17(1): after an open competition. -/
  openCompetition : Bool
  /-- Art. 17(1): the call was published in the Official Journal. -/
  callPublishedInOJ : Bool
  /-- Art. 17(1): the call was validated by the Management Board. -/
  callValidated : Bool
  /-- Art. 17(2): the candidate made a statement before the European Parliament. -/
  parliamentStatement : Bool
  /-- Art. 15(1): number of Board members. -/
  boardSize : Nat
  /-- Art. 15(1): votes in favour. -/
  votesInFavour : Nat
  deriving DecidableEq, Repr

/-- Arts. 15(1) and 17(1), (2): the appointment is lawful. -/
def DirectorAppointment.lawful (a : DirectorAppointment) : Bool :=
  decide (3 ≤ a.candidates) && a.openCompetition && a.callPublishedInOJ && a.callValidated &&
    a.parliamentStatement && boardAdopts .appointDirector a.boardSize a.votesInFavour

/-- Art. 17(1): initial term, in months. -/
def initialTermMonths : Nat := 60

/-- Art. 17(1): extensions, in months: at most one, of at most five years. -/
def extensionsLawful (exts : List Nat) : Bool := decide (exts.length ≤ 1) && exts.all (· ≤ 60)

/-- Art. 17(1): total term of office, in months. -/
def tenureMonths (exts : List Nat) : Nat := initialTermMonths + exts.sum

/-- Art. 17(1): end of the term of a director appointed on `start`. -/
def termEnd (start : Date) (exts : List Nat) : Date := start.addMonths (tenureMonths exts)

/-- Art. 17(1): a lawful term never exceeds ten years. -/
theorem tenure_le_ten_years (exts : List Nat) (h : extensionsLawful exts = true) :
    tenureMonths exts ≤ 120 := by
  match exts, h with
  | [], _ => simp [tenureMonths, initialTermMonths]
  | [m], h =>
    simp [extensionsLawful] at h
    simp [tenureMonths, initialTermMonths]
    omega
  | _ :: _ :: _, h => simp [extensionsLawful] at h

/-- Art. 17(1): the term is at least five years. -/
theorem five_years_le_tenure (exts : List Nat) : 60 ≤ tenureMonths exts := by
  simp [tenureMonths, initialTermMonths]

/-- Art. 17(1): two extensions are unlawful even if their total stays within five years. -/
theorem two_extensions_unlawful : extensionsLawful [24, 24] = false := by decide

/-- Art. 17(1): a single extension longer than five years is unlawful. -/
theorem long_extension_unlawful : extensionsLawful [61] = false := by decide

/-! ## Advisory Forum (Art. 18) and declarations of interest (Art. 19) -/

/-- Art. 18(1): Advisory Forum members: one per Member State and three non-voting members
    nominated by the Commission. -/
def forumMembers (memberStates : Nat) : Nat := memberStates + 3

/-- Art. 18(1): only the Member State representatives vote. -/
def forumVotingMembers (memberStates : Nat) : Nat := memberStates

/-- Art. 18(2): a Board member cannot sit on the Advisory Forum. -/
def forumSeatCompatible (onBoard : Bool) : Bool := !onBoard

/-- Art. 18(5): at least four Forum meetings a year. -/
def forumMeetingsSufficient (held : Nat) : Bool := decide (4 ≤ held)

/-- Art. 19: persons bound by the rules on interests. -/
inductive Role where
  /-- A member of the Management Board. -/
  | boardMember
  /-- The director. -/
  | director
  /-- A member of the Advisory Forum. -/
  | forumMember
  /-- An external expert on a scientific panel. -/
  | panelExpert
  deriving DecidableEq, Repr

/-- Art. 19(2): annual written public declaration of commitment and interests. -/
def annualDeclaration (_r : Role) : Bool := true

/-- Art. 19(3): declaration at each meeting of interests on agenda items. -/
def meetingDeclaration : Role → Bool
  | .boardMember => false
  | _ => true

/-- Art. 19(3): the person must withdraw from the discussion and decision. -/
def mustDisqualify (r : Role) (interestOnItem : Bool) : Bool := meetingDeclaration r && interestOnItem

/-- Art. 19(3): Board members are not named in the meeting-by-meeting rule. -/
theorem board_member_not_disqualified (i : Bool) : mustDisqualify .boardMember i = false := rfl

/-! ## Access to documents (Art. 20) and confidentiality (Art. 21) -/

/-- Art. 20(1) with Art. 7(1), (3) of Regulation 1049/2001: day on which the time limit for
    the Centre's reply to an initial application expires. -/
def documentReplyDeadline (hol : List Date) (registered : Date)
    (ext : Option EuLaw.Institutions.AccessToDocuments.Extension) : Nat :=
  EuLaw.Institutions.AccessToDocuments.replyDeadline hol registered ext

/-- Art. 20(1) with Art. 7(2) of Regulation 1049/2001: confirmatory application deadline. -/
def confirmatoryDeadline (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.confirmatoryApplicationDeadline hol received

/-- Art. 20(1): without an extension, the reply time limit is at least fifteen days. -/
theorem documentReplyDeadline_ge (hol : List Date) (registered : Date) :
    registered.toDays + 15 ≤ documentReplyDeadline hol registered none :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol registered.toDays 15

/-- Art. 20(3): remedies. -/
inductive Remedy where
  /-- Complaint to the Ombudsman (Art. 228 TFEU). -/
  | ombudsmanComplaint
  /-- Action before the Court of Justice of the European Union. -/
  | courtAction
  deriving DecidableEq, Repr

/-- Art. 20(3): remedies against a decision of the Centre under Art. 8 of Regulation 1049/2001
    (a confirmatory decision); none against an initial reply, which is followed by a
    confirmatory application. -/
def documentRemedies (confirmatoryDecision : Bool) : List Remedy :=
  if confirmatoryDecision then [.ombudsmanComplaint, .courtAction] else []

/-- Art. 21(1), (3): facts about information held by the Centre. -/
structure Information where
  /-- Art. 21(1): confidential treatment was requested. -/
  confidentialityRequested : Bool
  /-- Art. 21(1): and justified. -/
  justified : Bool
  /-- Art. 21(1): submitted by a Member State. -/
  fromMemberState : Bool
  /-- Art. 21(1): prior consent of that Member State. -/
  memberStateConsent : Bool
  /-- Art. 21(1): circumstances require publication to protect public health. -/
  publicHealthRequires : Bool
  /-- Art. 21(3): a conclusion of a scientific opinion on foreseeable health effects. -/
  opinionConclusion : Bool
  deriving DecidableEq, Repr

/-- Art. 21(1), (3): Art. 21 does not prevent the Centre from divulging the information. -/
def mayDivulge (i : Information) : Bool :=
  i.opinionConclusion || !(i.confidentialityRequested && i.justified) ||
    (i.publicHealthRequires && (!i.fromMemberState || i.memberStateConsent))

/-- Art. 21(3): conclusions on foreseeable health effects are never kept confidential. -/
theorem conclusions_public (i : Information) (h : i.opinionConclusion = true) :
    mayDivulge i = true := by
  simp [mayDivulge, h]

/-- Art. 21(1): justified confidential information from a Member State that has not consented is
    not divulged, even on public-health grounds, unless Art. 21(3) applies. -/
theorem memberState_veto (i : Information) (h1 : i.confidentialityRequested = true)
    (h2 : i.justified = true) (h3 : i.fromMemberState = true) (h4 : i.memberStateConsent = false)
    (h5 : i.opinionConclusion = false) : mayDivulge i = false := by
  simp [mayDivulge, h1, h2, h3, h4, h5]

/-! ## Budget and accounts (Arts. 22 and 23) -/

/-- Art. 22(2): revenue and expenditure are in balance (amounts in cents). -/
def budgetBalanced (revenue expenditure : Nat) : Bool := revenue == expenditure

/-- Art. 22(5): the draft single programming document is sent by 31 January. -/
def programmingDocumentDue (year : Nat) : Date := ⟨year, 1, 31⟩

/-- Art. 22(10) second subparagraph: last day for the opinion of a branch of the budgetary
    authority, six weeks from notification. -/
def budgetaryOpinionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.weeks 6)

/-- Art. 22(10): the opinion period is at least 42 days. -/
theorem budgetaryOpinionDeadline_ge (hol : List Date) (notified : Date) :
    notified.toDays + 42 ≤ budgetaryOpinionDeadline hol notified :=
  lastDay_le_periodEnd hol notified (.weeks 6)

/-- Art. 23(2): provisional accounts to the Commission's accounting officer by 1 March. -/
def provisionalAccountsDue (n : Nat) : Date := ⟨n + 1, 3, 1⟩

/-- Art. 23(3): provisional accounts to the Court of Auditors by 31 March. -/
def auditorsTransmissionDue (n : Nat) : Date := ⟨n + 1, 3, 31⟩

/-- Art. 23(6): final accounts forwarded by 1 July. -/
def finalAccountsDue (n : Nat) : Date := ⟨n + 1, 7, 1⟩

/-- Art. 23(8): reply to the Court of Auditors' observations by 30 September. -/
def replyToAuditorsDue (n : Nat) : Date := ⟨n + 1, 9, 30⟩

/-- Art. 23(10): discharge before 30 April of year N + 2. -/
def dischargeBefore (n : Nat) : Date := ⟨n + 2, 4, 30⟩

/-- Helper for Art. 23: the dates of the financial calendar are valid. -/
theorem calendar_valid (n : Nat) :
    (provisionalAccountsDue n).Valid ∧ (auditorsTransmissionDue n).Valid ∧
      (finalAccountsDue n).Valid ∧ (replyToAuditorsDue n).Valid ∧ (dischargeBefore n).Valid := by
  simp [Date.Valid, provisionalAccountsDue, auditorsTransmissionDue, finalAccountsDue,
    replyToAuditorsDue, dischargeBefore, daysInMonth]

/-- Arts. 16(4) and 23: the deadlines for financial year N are in order: provisional accounts,
    Court of Auditors, final accounts, reply to the Court, discharge. -/
theorem calendar_in_order (n : Nat) :
    provisionalAccountsDue n < auditorsTransmissionDue n ∧
      auditorsTransmissionDue n < finalAccountsDue n ∧
      finalAccountsDue n < replyToAuditorsDue n ∧
      replyToAuditorsDue n < dischargeBefore n := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := calendar_valid n
  refine ⟨Date.toDays_lt_of_key_lt h1 h2 ?_, Date.toDays_lt_of_key_lt h2 h3 ?_,
    Date.toDays_lt_of_key_lt h3 h4 ?_, Date.toDays_lt_of_key_lt h4 h5 ?_⟩ <;>
  simp [Date.key, provisionalAccountsDue, auditorsTransmissionDue, finalAccountsDue,
    replyToAuditorsDue, dischargeBefore] <;> omega

/-! ## Administrative appeal (Art. 28) -/

/-- Art. 28(1): who brings the appeal. -/
inductive Appellant where
  /-- A Member State. -/
  | memberState
  /-- A member of the Management Board. -/
  | boardMember
  /-- A third party directly and individually concerned. -/
  | concernedThirdParty
  /-- Any other third party. -/
  | otherThirdParty
  deriving DecidableEq, Repr

/-- Art. 28(1): standing to bring an administrative appeal. -/
def Appellant.standing : Appellant → Bool
  | .otherThirdParty => false
  | _ => true

/-- Art. 28(2): last day for the appeal, 15 days from awareness of the act. -/
def appealDeadline (hol : List Date) (aware : Date) : Nat := periodEnd hol aware (.days 15)

/-- Art. 28(1), (2): the appeal is admissible. -/
def appealAdmissible (hol : List Date) (a : Appellant) (aware lodged : Date) : Bool :=
  a.standing && decide (lodged.toDays ≤ appealDeadline hol aware)

/-- Art. 28(3): last day for the Commission's decision, one month from the appeal. -/
def decisionDeadline (hol : List Date) (lodged : Date) : Nat := periodEnd hol lodged (.months 1)

/-- Art. 28(3): status of an appeal. -/
inductive AppealStatus where
  /-- No decision yet and the month has not expired. -/
  | pending
  /-- An express decision, dismissing the appeal or not. -/
  | decided (dismissed : Bool)
  /-- Art. 28(3) second sentence: deemed dismissed. -/
  | deemedDismissed
  deriving DecidableEq, Repr

/-- Art. 28(3): status on `asOf`, given the Commission's decision (day, dismissal) if any; a
    decision taken after the month has expired does not undo the implied dismissal. -/
def appealStatus (hol : List Date) (lodged : Date) (decision : Option (Date × Bool))
    (asOf : Date) : AppealStatus :=
  let dl := decisionDeadline hol lodged
  match decision with
  | some (d, dismissed) =>
    if d.toDays ≤ dl ∧ d.toDays ≤ asOf.toDays then .decided dismissed
    else if dl < asOf.toDays then .deemedDismissed else .pending
  | none => if dl < asOf.toDays then .deemedDismissed else .pending

/-- Art. 28(4): an action for annulment lies against an express or implied dismissal. -/
def annulmentAvailable : AppealStatus → Bool
  | .pending => false
  | .decided dismissed => dismissed
  | .deemedDismissed => true

/-- Art. 28(2): the appeal period is at least 15 days. -/
theorem appealDeadline_ge (hol : List Date) (aware : Date) :
    aware.toDays + 15 ≤ appealDeadline hol aware :=
  lastDay_le_periodEnd hol aware (.days 15)

/-- Art. 28(3): silence beyond the month is an implied dismissal, open to annulment. -/
theorem silence_dismissal (hol : List Date) (lodged asOf : Date)
    (h : decisionDeadline hol lodged < asOf.toDays) :
    appealStatus hol lodged none asOf = .deemedDismissed ∧
      annulmentAvailable (appealStatus hol lodged none asOf) = true := by
  simp [appealStatus, h, annulmentAvailable]

/-- Art. 28(1): a third party not directly and individually concerned has no standing. -/
theorem otherThirdParty_inadmissible (hol : List Date) (aware lodged : Date) :
    appealAdmissible hol .otherThirdParty aware lodged = false := rfl

/-! ## Third countries (Art. 30) and review (Art. 31) -/

/-- Art. 30(1): a country may participate if it has an agreement with the Union under which it
    applies legislation of equivalent effect. -/
def thirdCountryMayParticipate (agreement equivalentLegislation : Bool) : Bool :=
  agreement && equivalentLegislation

/-- Art. 31(1): year of the Commission's report. -/
def reportYear : Nat := 2025

/-- Art. 31(2): year of the `k`-th independent external evaluation (k = 0 is the first). -/
def evaluationYear (k : Nat) : Nat := 2025 + 5 * k

/-- Art. 31(2): `y` is an evaluation year. -/
def isEvaluationYear (y : Nat) : Bool := decide (2025 ≤ y) && (y - 2025) % 5 == 0

/-- Art. 31(2) second subparagraph: only the first evaluation must examine an extension of the
    mandate to non-communicable diseases. -/
def examinesNonCommunicable (k : Nat) : Bool := k == 0

/-- Art. 31(2): every `evaluationYear k` is an evaluation year. -/
theorem evaluationYear_is (k : Nat) : isEvaluationYear (evaluationYear k) = true := by
  simp [isEvaluationYear, evaluationYear]

/-- Art. 31(2): evaluations are five years apart. -/
theorem evaluationYear_succ (k : Nat) : evaluationYear (k + 1) = evaluationYear k + 5 := by
  unfold evaluationYear
  omega

/-- Art. 31(1), (2): the first evaluation falls in the year of the report. -/
theorem first_evaluation_with_report : evaluationYear 0 = reportYear := rfl

end EuLaw.Health.ECDC
