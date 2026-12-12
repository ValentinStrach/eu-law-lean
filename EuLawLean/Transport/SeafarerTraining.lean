import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.SeafarersWorkingTime

/-!
# Seafarers' professional qualifications under Directive (EU) 2022/993

[Directive (EU) 2022/993, OJ L 169, 27 June 2022](https://eur-lex.europa.eu/eli/dir/2022/993/oj/eng).
At 12 December 2026 CELLAR lists the original English text, no amending Union act and two
corrigenda in Finnish and Swedish. The codification replaced Directive 2008/106/EC, preserving
earlier transposition obligations (Art. 34). Art. 2(21),(24) refers to the current STCW
Convention and Code. Competence evidence must use the applicable standards, including the
[2026 amendment to STCW Table A-VI/1-4](https://www.imo.org/en/mediacentre/pressbriefings/pages/raft-of-shipping-rules-in-force-from-1-january-2026.aspx)
where relevant. The [2026 EU submission on the STCW review](https://data.consilium.europa.eu/doc/document/ST-15202-2026-INIT/en/pdf)
proposes simulator guidance. It does not amend the certificate thresholds. The ordinary rules
below are Union minima, subject to higher national standards (recital 6). Individual assessments of training, fitness, competence and documentary
authenticity are supplied by the relevant authority. A caller supplies a case governed by the codification or its national implementation,
valid civil dates, actual documented ship particulars and internally consistent service records.

The principal assessment pairs an actual ship and post with the ordinary certificate route
under Annex I Chapters II and III. It returns a separate outcome for matters left to national
rules or modified by a specific decision. It assesses eligibility to be issued the ordinary
credential. A candidate still needs the actual certificate, endorsement and appropriate
capacity before serving. Alternative certificates under Chapter VII, STCW table-by-table
competence assessment, recognition of third countries and port State control are outside scope.
-/

namespace EuLaw.Transport.SeafarerTraining

open EuLaw.Time

/-- Art. 35: 20 days following publication on 27 June 2022. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2022, 6, 27⟩ (some .twentiethDay)

/-- Art. 1(1)(a)-(d): the exclusions include non-trading pleasure yachts. Public ownership
alone does not exempt a merchant ship. -/
inductive VesselUse where
  | ordinary | warshipOrNavalAuxiliary | memberStateNonCommercialGovernmentService
  | fishing | nonTradingPleasureYacht | woodenPrimitiveBuild
  deriving DecidableEq, Repr

/-- Art. 1(1), Art. 2(11)-(14): seagoing excludes exclusive operation in inland, sheltered
or adjacent waters or port-regulated areas as defined in point (11). The flag finding includes
registration under Member State law. Near-coastal limits are determined by the relevant State.
Power is the documented total maximum continuous rated kW of the main propulsion machinery. -/
structure Ship where
  memberStateFlag : Bool
  seagoing : Bool
  use : VesselUse
  grossTonnage : Nat
  propulsionKW : Rat
  nearCoastalVoyage : Bool
  deriving Repr

/-- Art. 1(1): personal service aboard a qualifying flag State ship. -/
def Ship.covered (s : Ship) : Bool := s.memberStateFlag && s.seagoing && s.use == .ordinary

/-- Art. 1(2), Art. 6: the mutual-recognition pathway covers holders of Member State
certificates irrespective of nationality. The receiving State acts as host for its own flag. -/
def withinMemberStateRecognition (certificateIssuedByMemberState : Bool) : Bool :=
  certificateIssuedByMemberState

/-- Art. 2(27),(28),(30): count completed calendar months of qualifying service as months
of their own length. Pool days only from separate periods shorter than a calendar month;
every 30 such days yields one further month. The two inputs contain no overlapping periods. -/
def completedServiceMonths (wholeCalendarMonths residualDays : Nat) : Nat :=
  wholeCalendarMonths + residualDays / 30

/-- Art. 7: required training must suit the Annex I theoretical knowledge and practical skills
(including required life-saving and fire-fighting skills) and have competent-authority approval. -/
def trainingMeetsArticle7 (appropriateToTheoreticalAndPracticalRequirements approved : Bool) : Bool :=
  appropriateToTheoreticalAndPracticalRequirements && approved

/-- Art. 3(1), Annex I Regulations II/1-5 and III/1-7: for watch ratings, the duty and
trainee exceptions apply separately to the particular watch. -/
inductive Post where
  | navigationWatchOfficer | master | chiefMate | navigationWatchRating | ableDeck
  | engineeringWatchOfficer | chiefEngineer | secondEngineer | engineWatchRating | ableEngine
  | electroTechnicalOfficer | electroTechnicalRating
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex I Chapters II and III: ordinary certificate routes in scope. -/
inductive Ticket where
  | deckWatch | nearDeckWatch | masterNear | chiefMateMedium | chiefMateLarge | masterMedium | masterLarge
  | deckRating | ableDeck | engineeringWatch | secondEngineerMedium | secondEngineerLarge
  | chiefEngineerMedium | chiefEngineerLarge | engineRating | ableEngine | electroOfficer | electroRating
  deriving DecidableEq, Repr

/-- Arts. 1, 3 and Annex I: an absent ordinary requirement from these chapters can leave
other national or international requirements in place. A partial waiver needs its own terms. -/
inductive Requirement where
  | outsideDirective | outsideListedRequirements | individualTerms | ordinary (ticket : Ticket)
  deriving DecidableEq, Repr

/-- Art. 3(1), Annex I Regs II/1-5 and III/1-7: select the certificate for the assignment.
The 3,000 GT and 3,000 kW boundary belongs to the higher band. A sub-500 GT ship going beyond
near-coastal waters requires the large-ship watch or the 500-to-below-3,000 GT master's
certificate. II/3(7) concerns an actual partial exemption for a particular ship or class.
III/6(4) and III/7(4) cover an actual national finding for the particular functions assigned.
For III/4 and III/5, the assignment is on watch in a manned or periodically unmanned engine-room. -/
def Ship.requirement (s : Ship) (post : Post) (watchTraineeOrUnskilled : Bool := false)
    (specificNationalDecision : Bool := false) : Requirement := Id.run do
  if !s.covered then return .outsideDirective
  match post with
  | .navigationWatchOfficer | .master =>
    if s.grossTonnage < 500 && specificNationalDecision then return .individualTerms
    if post == .navigationWatchOfficer then
      return .ordinary (if s.grossTonnage < 500 && s.nearCoastalVoyage then .nearDeckWatch else .deckWatch)
    if s.grossTonnage < 500 && s.nearCoastalVoyage then return .ordinary .masterNear
    return .ordinary (if s.grossTonnage < 3000 then .masterMedium else .masterLarge)
  | .chiefMate | .navigationWatchRating | .ableDeck =>
    if s.grossTonnage < 500 then return .outsideListedRequirements
    if post == .chiefMate then return .ordinary (if s.grossTonnage < 3000 then .chiefMateMedium else .chiefMateLarge)
    if post == .ableDeck then return .ordinary .ableDeck
    return if watchTraineeOrUnskilled then .outsideListedRequirements else .ordinary .deckRating
  | _ =>
    if s.propulsionKW < 750 then return .outsideListedRequirements
    match post with
    | .engineeringWatchOfficer => return .ordinary .engineeringWatch
    | .chiefEngineer => return .ordinary (if s.propulsionKW < 3000 then .chiefEngineerMedium else .chiefEngineerLarge)
    | .secondEngineer => return .ordinary (if s.propulsionKW < 3000 then .secondEngineerMedium else .secondEngineerLarge)
    | .engineWatchRating => return if watchTraineeOrUnskilled then .outsideListedRequirements else .ordinary .engineRating
    | .ableEngine => return .ordinary .ableEngine
    | .electroTechnicalOfficer => return if specificNationalDecision then .individualTerms else .ordinary .electroOfficer
    | .electroTechnicalRating => return if specificNationalDecision then .individualTerms else .ordinary .electroRating
    | _ => return .outsideListedRequirements

/-- Art. 4(4),(12), Annex I Chapters II-III: evidence for *the particular route selected*.
All month counts are approved relevant service. For II/3 the 36-month route counts only deck
department service. Officer service counts only in the specified
watch or department. Senior capacity service counted in a reduction is a subset of it.
The two approved-programme routes for officers require compliant onboard training documented
in an approved record book. Required radio duties, where applicable, include the Chapter IV
requirements. The training/competence finding includes the precise relevant STCW sections,
including Chapter VI where prescribed. Each finding means satisfactory proof, not an assertion
by the candidate. A prior qualification may be demonstrated by meeting its requirements when
the regulation does not require possession of an already issued certificate. -/
structure Evidence where
  age : Nat
  identityAndMedicalFitness : Bool
  requiredEducationAndCompetence : Bool
  documentaryEvidenceVerified : Bool
  radioRequirementsMet : Bool := false
  approvedRecordedProgramme : Bool := false
  approvedSeaMonths : Nat := 0
  supervisedWatchMonths : Nat := 0
  combinedWorkshopAndSeaMonths : Nat := 0
  engineDepartmentSeaMonths : Nat := 0
  appropriateCoastalTrainingAndService : Bool := false
  priorWatchQualification : Bool := false
  officerServiceMonths : Nat := 0
  monthsAsSeniorDeputy : Nat := 0
  monthsWhileQualifiedAsSecondEngineer : Nat := 0
  assistantOrEngineerMonths : Nat := 0
  shorterRoutePermitted : Bool := false
  ratingTrainingAndExperienceMonths : Nat := 0
  specialRatingTraining : Bool := false
  ratingWatchDutiesSupervised : Bool := false
  monthsAsQualifiedWatchRating : Nat := 0
  additionalApprovedTraining : Bool := false
  technicalTableQualifications : Bool := false
  deriving Repr

/-- Annex I Regs II/2(2.1.2),(4.2) and III/2(2.1.2): only approved service in the
specified officer capacity counts. A competent authority may allow the 24-month route when
at least 12 of those months were actually served as chief mate or second engineer. -/
def seniorService (e : Evidence) : Bool :=
  decide (36 ≤ e.officerServiceMonths) ||
    (e.shorterRoutePermitted && decide (24 ≤ e.officerServiceMonths) && decide (12 ≤ e.monthsAsSeniorDeputy))

/-- Annex I Regs II/4(2)-(3), III/4(2)-(3): supervised duties in the relevant watch,
six months' training/experience during service or special training with two approved months. -/
private def watchRating (e : Evidence) : Bool :=
  decide (16 ≤ e.age) && e.ratingWatchDutiesSupervised &&
    (decide (6 ≤ e.ratingTrainingAndExperienceMonths) || (e.specialRatingTraining && decide (2 ≤ e.approvedSeaMonths)))

/-- Annex I Regs II/5(2) and III/5(2): only relevant departmental service accumulated
while qualified as a watch rating counts. The optional training accompanies the shorter route. -/
private def ableRating (e : Evidence) (standard shorter : Nat) : Bool :=
  decide (18 ≤ e.age) && e.priorWatchQualification &&
    (decide (standard ≤ e.monthsAsQualifiedWatchRating) ||
      (e.additionalApprovedTraining && decide (shorter ≤ e.monthsAsQualifiedWatchRating)))

/-- Annex I Regs III/1(2.2), III/6(2.2): joint workshop and approved sea service.
The short electro-technical programme expressly requires six sea months. The ordinary
36-month route in each case requires 30 months at sea in the engine department. -/
private def workshopRoute (e : Evidence) (electro : Bool) : Bool :=
  (e.approvedRecordedProgramme && decide (12 ≤ e.combinedWorkshopAndSeaMonths) &&
      (!electro || decide (6 ≤ e.approvedSeaMonths))) ||
    (decide (36 ≤ e.combinedWorkshopAndSeaMonths) && decide (30 ≤ e.engineDepartmentSeaMonths))

/-- Art. 2(35)-(36), Art. 4(4) and Annex I Chapters II-III: the verification of authenticity
and validity in Art. 4(4) is specific to certificates of competency, issued to officers here.
Each applicant still has to furnish satisfactory proof under Art. 4(12). -/
def Ticket.officerCertificate : Ticket → Bool
  | .deckRating | .engineRating | .ableDeck | .ableEngine | .electroRating => false
  | _ => true

/-- Art. 3(1), Art. 4(4),(12), Annex I Regs II/1-5, III/1-7: ordinary initial certification.
The findings on education and competence include different STCW targets for medium and large
ships and for the particular capacity. For III/3(2.1.2), approvedSeaMonths records the
qualifying seagoing service (not necessarily service *as* second officer).
Recognition and special assignments under III/3(3) are separate from initial certification. -/
def Ticket.eligible (t : Ticket) (e : Evidence) : Bool :=
  e.identityAndMedicalFitness && e.requiredEducationAndCompetence &&
    (!t.officerCertificate || (decide (18 ≤ e.age) && e.documentaryEvidenceVerified)) &&
  match t with
  | .deckWatch =>
    decide (18 ≤ e.age) && e.radioRequirementsMet && decide (6 ≤ e.supervisedWatchMonths) &&
      ((e.approvedRecordedProgramme && decide (12 ≤ e.approvedSeaMonths)) || decide (36 ≤ e.approvedSeaMonths))
  | .nearDeckWatch =>
    decide (18 ≤ e.age) && e.radioRequirementsMet &&
      (e.appropriateCoastalTrainingAndService || decide (36 ≤ e.approvedSeaMonths))
  | .masterNear => decide (20 ≤ e.age) && decide (12 ≤ e.officerServiceMonths)
  | .chiefMateMedium => e.priorWatchQualification
  | .chiefMateLarge => e.priorWatchQualification && decide (12 ≤ e.officerServiceMonths)
  | .masterMedium | .masterLarge | .chiefEngineerLarge => e.priorWatchQualification && seniorService e
  | .deckRating | .engineRating => watchRating e
  | .ableDeck => ableRating e 18 12
  | .ableEngine => ableRating e 12 6
  | .engineeringWatch =>
    decide (18 ≤ e.age) && workshopRoute e false && decide (6 ≤ e.supervisedWatchMonths)
  | .secondEngineerMedium => e.priorWatchQualification && decide (12 ≤ e.assistantOrEngineerMonths)
  | .secondEngineerLarge => e.priorWatchQualification && decide (12 ≤ e.officerServiceMonths)
  | .chiefEngineerMedium =>
    e.priorWatchQualification && decide (24 ≤ e.approvedSeaMonths) && decide (12 ≤ e.monthsWhileQualifiedAsSecondEngineer)
  | .electroOfficer => decide (18 ≤ e.age) && workshopRoute e true
  | .electroRating =>
    decide (18 ≤ e.age) && (decide (12 ≤ e.ratingTrainingAndExperienceMonths) ||
      (e.additionalApprovedTraining && decide (6 ≤ e.approvedSeaMonths)) ||
      (e.technicalTableQualifications && decide (3 ≤ e.approvedSeaMonths)))

/-- Art. 3(1), Annex I Chapters II and III: first select the necessary ticket for the ship
and post. An absent ordinary route or a specific partial waiver gives no ordinary decision. -/
def Ship.ordinaryCandidate (s : Ship) (post : Post) (e : Evidence)
    (watchTraineeOrUnskilled specificNationalDecision : Bool := false) : Option Bool :=
  match s.requirement post watchTraineeOrUnskilled specificNationalDecision with
  | .ordinary t => some (t.eligible e)
  | _ => none

/-- Annex I Reg. III/3(3): the holder qualified as second engineer on 3,000 kW and above
may serve as chief engineer below 3,000 kW when that certificate is so endorsed. This is a
separate service entitlement, including for a ship below 750 kW, within the Directive's scope. -/
def Ship.canServeAsChiefOnSecondEngineerTicket (s : Ship) (qualifiedForLargeShip endorsedForChief : Bool) : Bool :=
  s.covered && decide (s.propulsionKW < 3000) && qualifiedForLargeShip && endorsedForChief

private def earlierDate (a b : Date) : Date := if a ≤ b then a else b

/-- Art. 4(8)(d): the endorsement expires with its underlying certificate (including its
withdrawal, suspension or cancellation), in any event within five years of endorsement.
Inputs are the effective expiry boundaries supplied by the issuing authorities; the result
is the earliest of these dates and the five-year anniversary. It is an upper bound and
does not extend an endorsement issued for a shorter period. -/
def endorsementEndBy (issued underlyingEnds : Date) (withdrawnSuspendedOrCancelled : Option Date) : Date :=
  let bound := earlierDate (issued.addMonths 60) underlyingEnds
  match withdrawnSuspendedOrCancelled with | some day => earlierDate bound day | none => bound

/-- Art. 6(1)-(3): classify a valid certificate issued by, or where the paragraph permits,
under the authority of, another Member State. Tanker proficiency certificates in points
V/1-1 and V/1-2 issued to masters and officers require a recognition endorsement. Acceptance
of ordinary proficiency and documentary evidence is independent of paper or digital format. -/
inductive MemberStateDocument where
  | competency | masterOfficerTankerProficiency | otherProficiency | documentaryEvidence | validArticle12Medical
  deriving DecidableEq, Repr

/-- Art. 6(1)-(3),(5),(7): for qualifying documents, the host accepts or endorses within
the certified capacities, functions and levels. STCW conditions, any permitted near-coastal
or alternative-certificate restrictions and management-level legal knowledge remain applicable. -/
def MemberStateDocument.requiresRecognitionEndorsement : MemberStateDocument → Bool
  | .competency | .masterOfficerTankerProficiency => true
  | _ => false

/-- Art. 6(1)-(3),(5),(7): disposition of another Member State's valid document. A pending
condition does not amount to a definitive refusal. The authorised scope of an endorsement
is limited to the document, subject to permitted restrictions under paragraph 5. -/
inductive Recognition where
  | outsideMemberStateProcedure | documentNotValid | accept | endorseWithinScope | requirementsOutstanding
  deriving DecidableEq, Repr

/-- Art. 6(1)-(3),(5),(7): host flag State decision; the documentary evidence and proficiency
categories include documents validly issued under the other State's authority as appropriate.
Where recognition is sought at management level the relevant domestic maritime law knowledge
is additionally required. Certificate format and nationality do not enter these conditions. -/
def MemberStateDocument.hostDecision (doc : MemberStateDocument)
    (qualifyingOtherState valid managementRecognition knowsRelevantHostLaw stcwRequirements : Bool) : Recognition :=
  if !withinMemberStateRecognition qualifyingOtherState then .outsideMemberStateProcedure
  else if !valid then .documentNotValid
  else if !doc.requiresRecognitionEndorsement then .accept
  else if stcwRequirements && (!managementRecognition || knowsRelevantHostLaw) then .endorseWithinScope
  else .requirementsOutstanding

/-- Art. 6(4): refusing acceptance/endorsement of a valid document and giving no response
independently trigger the right to appeal, according to domestic procedures. Host States
also owe a decision within a reasonable time and adequate advice and assistance with appeals. -/
def hostAppealRight (refusedValidDocument noResponse : Bool) : Bool := refusedValidDocument || noResponse

/-- Art. 6(6): pending the host endorsement, the host can permit a *necessary* period on its
own flag ship. Use the actual grant, the valid appropriate certificate issued and endorsed by
another Member State, and readily available proof of the application. The end of authorised
service is a boundary date and the grant must not exceed three calendar months. -/
def pendingRecognitionService (start finish : Date)
    (necessaryAndHostPermitted validOtherStateCertificate applicationProofAvailable : Bool) : Bool :=
  necessaryAndHostPermitted && validOtherStateCertificate && applicationProofAvailable &&
    decide (start < finish) && decide (finish ≤ start.addMonths 3)

/-- Art. 12(3): the holder of a STCW competency or proficiency certificate serving at sea
must hold a valid medical certificate, subject to the specific rules in (6) and (7). -/
def medicalCertificateRequired (servingAtSea holdsSTCWCompetencyOrProficiency : Bool) : Bool :=
  servingAtSea && holdsSTCWCompetencyOrProficiency

/-- Art. 12(1)-(5): upper boundary for an ordinary medical certificate on issue, given a
recognised practitioner, satisfactory identity and conformity with the applicable standards.
Age is completed years on issue. Turning 18 later does not extend the issued certificate. -/
def ordinaryMedicalEndBy (issued : Date) (ageAtIssue : Nat)
    (recognisedPractitioner identityProved meetsMedicalStandards : Bool) : Option Date := do
  guard (16 ≤ ageAtIssue && recognisedPractitioner && identityProved && meetsMedicalStandards)
  return EuLaw.Social.SeafarersWorkingTime.certificateExpiry issued (decide (ageAtIssue < 18)) none

/-- Art. 12(6)-(7), STCW Reg. I/9(6)-(7), reproduced in the
[ILO/IMO medical guidelines, Annex A](https://www.ilo.org/media/152626/download):
in-voyage expiry and actual urgent permission are separate grounds. The latter requires
possession of a recently expired medical certificate. -/
inductive MedicalContinuation where
  | expiredDuringVoyage
  | urgentCase (memberStatePermission holdsRecentlyExpired : Bool)
  deriving DecidableEq, Repr

/-- Art. 12(6)-(7), STCW Reg. I/9: latest possible end of an exceptional continuation.
For an expiry at sea, start at expiry; for urgent permission, start at its effective date.
The next qualifying port is the first with an available practitioner recognised by the
State. The permission can be shorter. This does not issue a replacement certificate. -/
def MedicalContinuation.endBy (basis : MedicalContinuation) (start nextQualifyingPort : Date) : Option Date := do
  guard (start ≤ nextQualifyingPort)
  match basis with
  | .expiredDuringVoyage => pure ()
  | .urgentCase permission recent => guard (permission && recent)
  return earlierDate (start.addMonths EuLaw.Social.SeafarersWorkingTime.graceMonths) nextQualifyingPort

/-- Art. 13(1), STCW Code A-I/11(1): approved duty appropriate to the certificate for
12 months in the preceding five years or three in the immediately preceding six months;
equivalent functions accepted, approved test, approved training, or approved service in a
supernumerary/lower officer rank immediately before taking up the rank. Record only service
meeting the applicable role, recency and approval conditions. See the [IMO Manila amendments, Section A-I/11](https://wwwcdn.imo.org/localresources/en/OurWork/HumanElement/Documents/34.pdf). -/
structure ProfessionalCompetence where
  monthsInFiveYears : Nat := 0
  monthsInLastSix : Nat := 0
  equivalentFunctions : Bool := false
  passedApprovedTest : Bool := false
  completedApprovedCourse : Bool := false
  monthsInImmediateQualifyingRole : Nat := 0
  deriving Repr

/-- Art. 13(1)(b), STCW Code Section A-I/11(1): alternative evidentiary routes. -/
def ProfessionalCompetence.established (e : ProfessionalCompetence) : Bool :=
  decide (12 ≤ e.monthsInFiveYears) || decide (3 ≤ e.monthsInLastSix) || e.equivalentFunctions ||
    e.passedApprovedTest || e.completedApprovedCourse || decide (3 ≤ e.monthsInImmediateQualifyingRole)

/-- Art. 13(1)-(4): the five-year requirement is for the prescribed masters, officers and
radio operators serving at sea or seeking to return, except Reg. V/3 and Chapter VI as such.
For continuing tanker or polar service, masters and officers additionally need the specific
competence for that service. The polar and tanker categories can coincide on the same ship. -/
inductive Holder where
  | masterOrOfficer | radioOperator | rating
  deriving DecidableEq, Repr

/-- Art. 13(1): status of the particular certificate whose revalidation is being assessed. -/
inductive Basis where
  | ordinary | regV3 | chapterVI
  deriving DecidableEq, Repr

/-- Art. 13(3)-(4), STCW Code A-I/11(3)-(4): evidence at a specialist assessment.
The months are approved, in the preceding five years, in duties appropriate to the tanker
certificate/endorsement or functions appropriate to the polar certificate, respectively. -/
structure SpecialAssessment where
  onDate : Date
  appropriateMonthsInFiveYears : Nat := 0
  passedRelevantApprovedCourse : Bool := false
  performedEquivalentFunctions : Bool := false
  passedApprovedTest : Bool := false
  deriving Repr

/-- Art. 13(3), STCW Code A-I/11(3): three months of qualifying tanker duties in five
years or completion of approved relevant training. -/
def SpecialAssessment.meetsTanker (a : SpecialAssessment) : Bool :=
  decide (3 ≤ a.appropriateMonthsInFiveYears) || a.passedRelevantApprovedCourse

/-- Art. 13(4), STCW Code A-I/11(4): two months of qualifying polar service in five years,
accepted equivalent functions, approved test, or successfully completed approved course. See
[IMO Resolution MSC.417(97)](https://wwwcdn.imo.org/localresources/en/OurWork/HumanElement/Documents/MSC.417%2897%29.pdf). -/
def SpecialAssessment.meetsPolar (a : SpecialAssessment) : Bool :=
  decide (2 ≤ a.appropriateMonthsInFiveYears) || a.performedEquivalentFunctions ||
    a.passedApprovedTest || a.passedRelevantApprovedCourse

/-- Art. 13(1)-(4): documentation for an on-time continuing-service assessment. The validity
of medical fitness is assessed for the service date. The professional evidence is that used
at the last general assessment. Special competence means the finding under
A-I/11(3) or (4) within its own five-year interval. The test concerns continuity at the
assessment date, not the right to apply for revalidation after a lapse. -/
structure ContinuingService where
  holder : Holder
  certificate : Basis
  servingOrReturning : Bool
  lastGeneralAssessment : Date
  medicallyFitNow : Bool
  professional : ProfessionalCompetence
  tanker : Bool := false
  polar : Bool := false
  tankerAssessment : Option SpecialAssessment := none
  polarAssessment : Option SpecialAssessment := none
  specialTrainingRequired : Bool := false
  completedApprovedSpecialTraining : Bool := false
  deriving Repr

/-- Art. 13(1),(3),(4): no more than five calendar years between assessment dates.
An assessment cannot qualify service before it took place. -/
def withinFiveYears (previous current : Date) : Bool :=
  decide (previous ≤ current) && decide (current ≤ previous.addMonths 60)

/-- Art. 13(1)-(4): check the applicable continuing-service duties, including the independent
special training obligation in paragraph 2. None means no such duty under these paragraphs for
this combination. V/3 and Chapter VI personnel can have separate training duties elsewhere. -/
def ContinuingService.meetsArticle13 (c : ContinuingService) (asOf : Date) : Option Bool := do
  guard (c.servingOrReturning && c.holder != .rating)
  let tankerDuty := c.holder == .masterOrOfficer && c.tanker
  let polarDuty := c.holder == .masterOrOfficer && c.polar
  let generalDuty := c.certificate == .ordinary || tankerDuty || polarDuty
  guard (generalDuty || c.specialTrainingRequired)
  return (!generalDuty || (c.medicallyFitNow && c.professional.established && withinFiveYears c.lastGeneralAssessment asOf)) &&
    (!tankerDuty || c.tankerAssessment.any (fun a => a.meetsTanker && withinFiveYears a.onDate asOf)) &&
    (!polarDuty || c.polarAssessment.any (fun a => a.meetsPolar && withinFiveYears a.onDate asOf)) &&
    (!c.specialTrainingRequired || c.completedApprovedSpecialTraining)

/-- Art. 17(1)-(2): the lower post normally needs its appropriate certificate. If the post
requires no certification, equivalent qualification and experience must be established and
a person lacking an appropriate certificate must also pass the accepted test. -/
inductive LowerPost where
  | certificationRequired (properlyCertified : Bool)
  | noCertificationRequired (equivalent qualificationCertificate acceptedTestPassed : Bool)
  deriving Repr

/-- Art. 17(1)-(2): candidate and proposed duration for a particular vacant post aboard a
specified ship. An acceptable proposal still requires an affirmative authority decision.
The authority must also secure a properly certified replacement as soon as possible. -/
structure Dispensation where
  exceptionalNecessity : Bool
  authoritySatisfiedSafeAndQualified : Bool
  masterOrChiefEngineer : Bool
  radioOperator : Bool
  radioRegulationsAllow : Bool := false
  forceMajeure : Bool := false
  shortestPossible : Bool := false
  lowerPost : LowerPost
  deriving Repr

/-- Art. 17: ordinary upper bound of six months also caps the special force-majeure route.
Dates are start and end boundaries of the proposed period for this ship and person. -/
def Dispensation.mayGrant (d : Dispensation) (start finish : Date) : Bool :=
  d.exceptionalNecessity && d.authoritySatisfiedSafeAndQualified && decide (start < finish) &&
    decide (finish ≤ start.addMonths 6) && (!d.radioOperator || d.radioRegulationsAllow) &&
    (!d.masterOrChiefEngineer || (d.forceMajeure && d.shortestPossible)) &&
    match d.lowerPost with
    | .certificationRequired certified => certified
    | .noCertificationRequired equivalent cert tested => equivalent && (cert || tested)

/-- Annex I Regs II/2 and III/2: even an authorised reduction with 12 months in the senior
deputy capacity cannot reduce total officer service below 24 months. -/
theorem seniorService_atLeast24 (e : Evidence) (h : seniorService e = true) : 24 ≤ e.officerServiceMonths := by
  simp only [seniorService, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(8)(d): an endorsement never outlives the underlying certificate. -/
theorem endorsement_bounded_by_certificate (issued ends : Date) (event : Option Date) :
    endorsementEndBy issued ends event ≤ ends := by
  have h : earlierDate (issued.addMonths 60) ends ≤ ends := by
    unfold earlierDate
    split <;> first | assumption | exact Nat.le_refl _
  cases event with
  | none => exact h
  | some day =>
    let bound := earlierDate (issued.addMonths 60) ends
    change earlierDate bound day ≤ ends
    unfold earlierDate
    split
    · exact h
    · rename_i hn
      exact Nat.le_trans (Nat.le_of_lt (Nat.lt_of_not_ge hn)) h

/-- Art. 12(4): no medical certificate can be issued before the sixteenth birthday. -/
theorem medical_minimum_age (issued : Date) (age : Nat) (a i f : Bool) (h : age < 16) :
    ordinaryMedicalEndBy issued age a i f = none := by
  simp [ordinaryMedicalEndBy, Nat.not_le.mpr h, guard]

/-- Art. 17(1): a master or chief engineer cannot receive a dispensation in the absence
of force majeure, even if the ordinary exceptional-necessity test would be satisfied. -/
theorem seniorDispensation_requires_forceMajeure (d : Dispensation) (s f : Date)
    (h : d.masterOrChiefEngineer = true) (hn : d.forceMajeure = false) : d.mayGrant s f = false := by
  simp [Dispensation.mayGrant, h, hn]

end EuLaw.Transport.SeafarerTraining
