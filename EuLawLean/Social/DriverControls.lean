import EuLawLean.Social.PostingDrivers
import EuLawLean.Social.PostingEnforcement
import EuLawLean.InternalMarket.IMI
import EuLawLean.Institutions.Comitology

/-!
# Directive (EU) 2020/1057, declarations and enforcement

Source: <https://eur-lex.europa.eu/eli/dir/2020/1057/oj/eng>, OJ L 249, 31.7.2020, p. 49.
Original CELEX 32020L1057, checked on 12 December 2026. No subsequent amendment found in
CELLAR. Art. 2(11) quotes Arts. 12 to 15 of Directive 2006/22/EC. The amending Directive
itself ends at Art. 11.

See PostingDrivers for the scope of the special regime. Administrative burdens in Art. 1(11)
are a closed menu of measures that Member States may impose. Inputs indicate which measures
have been imposed, substantive adequacy of the evidence, and which host is concerned.
The enforcement provisions below model selected amendments made by Art. 2. They are not a
consolidation of Directive 2006/22/EC. No particular national sanctions are assumed.
-/

namespace EuLaw.Social.PostingDrivers

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions EuLaw.InternalMarket

/-- Art. 1(9). Publish the applicable employment terms, including mandatory components of
remuneration under the relevant general agreements, for both audiences. -/
def termsAvailable (accessibleTransparent operators drivers terms remuneration : Bool) : Bool :=
  accessibleTransparent && operators && drivers && terms && remuneration

/-- Art. 1(10). The no-better-treatment rule also applies under market-access agreements. -/
def treatmentAllowed (establishedOutsideUnion moreFavourable : Bool) : Bool :=
  !(establishedOutsideUnion && moreFavourable)

/-- Art. 1(11)(a)(i) to (vii). Each field records inclusion of the stated information. -/
inductive Field where
  | operatorIdentity | communityLicenceNumber | homeContact
  | driverIdentity | residence | drivingLicence | contractStart | applicableLaw
  | postingStart | postingEnd | plates | serviceKinds
  deriving DecidableEq, Repr

/-- Art. 1(11)(a). Operator identification must include the Community licence number
where available. A licence number by itself identifies the operator for this test. -/
def completeDeclaration (licenceAvailable : Bool) (fields : List Field) : Bool :=
  (fields.contains .communityLicenceNumber ||
    (!licenceAvailable && fields.contains .operatorIdentity)) &&
  [Field.homeContact, .driverIdentity, .residence, .drivingLicence, .contractStart,
    .applicableLaw, .postingStart, .postingEnd, .plates, .serviceKinds].all fields.contains

/-- Art. 1(11)(a) and (12). The multilingual IMI standard form must be filed with the host
authority no later than commencement and kept current. Times are instants on a common scale,
so a submission later on the first day can be distinguished from an on-time one. -/
def declarationMet (required licenceAvailable : Bool) (fields : List Field)
    (imiFormToHost upToDate : Bool) (submitted commencement : Nat) : Bool :=
  !required || (completeDeclaration licenceAvailable fields && imiFormToHost && upToDate &&
    decide (submitted ≤ commencement))

/-- Art. 1(11)(b) and (c). Tachograph records include country symbols. The employment
contract may be replaced by an equivalent document within the meaning of point (c). -/
inductive Document where
  | declaration | carriage | tachograph | remuneration | employment | timesheets | payment
  | other
  deriving DecidableEq, Repr

/-- Art. 1(11), last subparagraph. The narrower roadside check is for establishing a
bilateral exemption under paragraphs 3 and 4. It does not import the full posted list. -/
inductive Check where
  | postedRoadside | bilateralRoadside | afterPosting
  deriving DecidableEq, Repr

/-- Art. 1(11)(b), (c) and last subparagraph. Only documents in the relevant list may
be demanded under this provision. A post-period request does not include the declaration. -/
def permitted (check : Check) (doc : Document) : Bool :=
  match check with
  | .postedRoadside => [Document.declaration, .carriage, .tachograph].contains doc
  | .bilateralRoadside => [Document.carriage, .tachograph].contains doc
  | .afterPosting =>
    [Document.carriage, .tachograph, .remuneration, .employment, .timesheets, .payment].contains doc

/-- Art. 1(11). An authority may demand a subset, never an additional kind of document. -/
def lawfulDemand (check : Check) (requested : List Document) : Bool :=
  requested.all (permitted check)

/-- Art. 1(11). Given a lawful demand, every requested document must be available.
Either paper or electronic form suffices at the roadside. After posting use the public
interface. The two roadside fields represent the union of documents available in each form. -/
def documentsAvailable (check : Check) (requested paper electronic viaInterface : List Document) :
    Option Bool :=
  if !lawfulDemand check requested then none
  else some (requested.all fun doc => if check == .afterPosting then viaInterface.contains doc
    else paper.contains doc || electronic.contains doc)

/-- Art. 1(11)(c), second subparagraph. The operator has eight weeks from the direct
request. The request date is that of the applicable request, including a request for new
documents under Implementing Regulation 2021/2179 Art. 3(2). -/
def operatorBy (hol : List Date) (requested : Date) : Date :=
  periodEndDate hol requested (.weeks 8)

/-- Art. 1(11)(c). A direct host request concerning the completed period is required.
A late reply does not erase the fact that the operator failed to meet the deadline. The
model tracks the legal trigger only, not whether assistance remains useful. -/
def assistanceTrigger (hol : List Date) (validDirectRequest : Bool)
    (requested asOf : Date) (completeReply : Option Date) : Bool :=
  let last := operatorBy hol requested
  validDirectRequest && decide (last < asOf) &&
    !completeReply.any (fun d => decide (requested ≤ d ∧ d ≤ last))

/-- Art. 1(11)(c). The assistance route cannot be opened on the operator's last day. -/
theorem timeToReply (hol : List Date) (d : Date) (reply : Option Date) :
    assistanceTrigger hol true d (operatorBy hol d) reply = false := by
  have h : ¬operatorBy hol d < operatorBy hol d := Nat.lt_irrefl _
  simp [assistanceTrigger, h]

/-- Art. 1(11)(c), third subparagraph. Count 25 working days from the assistance
request, independently of the eight-week period. The initiating day is excluded. -/
def homeAuthorityBy (hol : List Date) (assistance : Date) : Date :=
  Date.ofDays (PostingEnforcement.addWorkingDays hol assistance.toDays 25)

/-- Art. 1(11)(c). The home authorities have access to the relevant IMI submission
when assistance is requested and must supply the requested documentation through IMI. -/
def assistanceMet (hol : List Date) (requested sent : Date)
    (accessToRelevantData complete viaIMI : Bool) : Bool :=
  accessToRelevantData && complete && viaIMI &&
    decide (requested ≤ sent ∧ sent ≤ homeAuthorityBy hol requested)

/-- Art. 1(13), first subparagraph. End of the 24-month storage period for declarations.
The reference event is an input because this paragraph fixes the length only. This is
a storage anniversary, not a filing deadline subject to working-day extension. -/
def storageAnniversary (reference : Date) : Date := reference.addMonths 24

/-- Art. 1(13)(a) to (c). The host Member State may allow its authority to share relevant
information with national social partners outside IMI, subject to all listed safeguards. -/
def mayShare (stateAllows nationalPartners outsideIMI necessary nationalRules localPosting
    enforcementOnly dataProtection : Bool) : Bool :=
  stateAllows && nationalPartners && outsideIMI && necessary && nationalRules &&
    localPosting && enforcementOnly && dataProtection

/-- Art. 1(13)(a). Even otherwise authorised disclosure cannot concern an unrelated State. -/
theorem unrelatedPosting (a b c d e f g : Bool) :
    mayShare a b c d e false f g = false := by simp [mayShare]

/-- Art. 1(14). Fixed deadline for the Commission to specify interface functionalities. -/
def interfaceActBy : Date := ⟨2021, 2, 2⟩

/-- Art. 2(3)(a). Under the amended Directive 2006/22/EC, working-time checks under
Directive 2002/15/EC may be comprehensive only at premises. -/
def workingTimeCheckAllowed (atPremises comprehensive efficientViaRecorder : Bool) : Bool :=
  atPremises || (!comprehensive && efficientViaRecorder)

/-- Art. 2(3)(b). A possible increase from 3% to 4% needs statistics above 90% and
a Commission act. Statistics alone do not raise the minimum. The effective act input
includes appraisal of existing measures and the date of application. -/
def higherRateAvailable (digital total : Nat) : Bool :=
  decide (digital ≤ total ∧ 90 * total < 100 * digital)

/-- Art. 2(3)(b). Exact comparison against the percentage of driver working days.
The input for an effective increase is independent of the current year's statistics. -/
def coverageMet (worked checked : Nat) (increaseInForce : Bool) : Bool :=
  decide (checked ≤ worked ∧ (if increaseInForce then 4 else 3) * worked ≤ 100 * checked)

/-- Art. 2(3)(b). Meeting the higher rate entails meeting the ordinary minimum. -/
theorem higherImpliesOrdinary (worked checked : Nat) (h : coverageMet worked checked true = true) :
    coverageMet worked checked false = true := by
  simp [coverageMet] at h ⊢
  omega

/-- Art. 2(3)(c) and (6). A continuous or serious infringement triggers targeted
working-time checks. Serious roadside findings also trigger checks at the premises. -/
def targetedChecksMet (continuousOrSeriousByDriver seriousAtRoadside
    riskConsidered targeted premisesCheck : Bool) : Bool :=
  riskConsidered && (!(continuousOrSeriousByDriver || seriousAtRoadside) || targeted) &&
    (!seriousAtRoadside || premisesCheck)

/-- Art. 2(5). One simultaneous roadside action with each authority on its own territory.
Duplicate reports of participation by the same State do not add another Member State. -/
structure JointCheck where
  authorities : List PostingOfWorkers.MemberState
  simultaneous : Bool
  eachInOwnTerritory : Bool
  deriving Repr

/-- Art. 2(5). Supply distinct concerted actions in one year involving covered vehicles
and drivers. At least six must qualify. Joint premises checks are a separate endeavour. -/
def jointChecksMet (actions : List JointCheck) : Bool :=
  decide (6 ≤ (actions.filter fun a => a.simultaneous && a.eachInOwnTerritory &&
    decide (2 ≤ (a.authorities.filter eu).eraseDups.length)).length)

/-- Art. 2(8). Exchange under the amended Art. 8 of Directive 2006/22/EC is separate
from the driver-specific documentation request in Art. 1(11)(c). -/
inductive Exchange where
  | ordinary | urgent | simpleRegister | insufficientReasons | difficulty
  deriving DecidableEq, Repr

/-- Art. 2(8). Response or notice within 25, 3 or 10 working days of receipt.
A shorter agreed response period may further reduce the response time. It does not set
the time for a notice of insufficient reasons or difficulty. -/
def exchangeDays (kind : Exchange) (agreed : Option Nat) : Nat :=
  match kind with
  | .ordinary => min 25 (agreed.getD 25)
  | .urgent | .simpleRegister => min 3 (agreed.getD 3)
  | .insufficientReasons | .difficulty => 10

/-- Art. 2(8). The requested authority's working-day calendar applies. -/
def exchangeBy (hol : List Date) (received : Date) (kind : Exchange) (agreed : Option Nat) :
    Date :=
  Date.ofDays (PostingEnforcement.addWorkingDays hol received.toDays (exchangeDays kind agreed))

/-- Art. 2(8), third paragraph of the substituted text. Direct register consultation
under Regulation 1071/2009 Art. 16(5) is excepted from the IMI requirement. -/
def useIMI (directNationalRegister : Bool) : Bool := !directNationalRegister

/-- Art. 3. Check both new Annex entries in the existing IMI model, including the
precise reference to Art. 1(14) printed in point 14. -/
def annexEntries (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) && IMI.listed d .roadTransportSocial "Art. 8" &&
    IMI.listed d .postingDrivers "Art. 1(14)"

/-- Art. 4(1) and (2) and Art. 1(14). The committee established under Regulation 165/2014
Art. 42(1) uses the examination procedure. Contrast Art. 2(11), which expressly bars
adoption on no opinion in the amended Directive 2006/22/EC. -/
def committeeDecision (underAmended2006 : Bool) (vote : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome { noOpinionBars := underAmended2006 } vote

/-- Art. 5(1). Actors commissioning a service. -/
inductive Principal where
  | consignor | freightForwarder | contractor | subcontractor | other
  deriving DecidableEq, Repr

/-- Art. 5(1). Commissioning a service is not enough on its own. Actual knowledge or
constructive knowledge in light of all relevant circumstances is required. -/
def sanctionsRequired (actor : Principal) (commissioned infringement knew oughtToKnow : Bool) : Bool :=
  actor != .other && commissioned && infringement && (knew || oughtToKnow)

/-- Art. 5(2). Rules on penalties must be laid down and implemented. -/
def penaltyRulesMet (adopted implemented effective proportionate dissuasive
    nonDiscriminatory : Bool) : Bool :=
  adopted && implemented && effective && proportionate && dissuasive && nonDiscriminatory

/-- Art. 6. The coherent national strategy must be applied and focus on high-risk
undertakings under Directive 2006/22/EC Art. 9. -/
def enforcementMet (coherent applied highRiskFocus : Bool) : Bool :=
  coherent && applied && highRiskFocus

/-- Art. 7(1). The initial Commission evaluation is due by the end of 2025. -/
def evaluationBy : Date := ⟨2025, 12, 31⟩

/-- Art. 7(1) and (2). The first public report follows an evaluation that addresses
Art. 1 specifically. Regular evaluations thereafter have the same two institutional
recipients. An appropriate first proposal must be legislative. -/
inductive Evaluation where
  | initial (completed : Date) (article1Assessed madePublic : Bool)
  | subsequent (regular : Bool)
  deriving Repr

/-- Art. 7(1) and (2). Evaluate each round. The reporting date is not itself assigned
a separate deadline. The appropriateness of a proposal is an input. -/
def evaluationMet (round : Evaluation) (parliament council proposalAppropriate
    includesProposal legislative : Bool) : Bool :=
  parliament && council && match round with
  | .initial completed focused published =>
    decide (completed ≤ evaluationBy) && focused && published &&
      (!proposalAppropriate || (includesProposal && legislative))
  | .subsequent regular => regular && (!proposalAppropriate || includesProposal)

/-- Art. 8. Separate Member State cooperation on training of enforcement authorities
and employer responsibility for drivers' knowledge of rights and obligations. -/
def trainingMet (cooperation buildingOnExisting driverRights driverObligations : Bool) : Bool :=
  cooperation && buildingOnExisting && driverRights && driverObligations

/-- Art. 9(1) and (2). National adoption, publication, immediate notification, application
from the fixed date, reference on official publication and transmission of main provisions. -/
def transpositionMet (adoption publication : Date) (immediatelyInformed appliesFromDate
    referenceAndMethod mainTexts : Bool) : Bool :=
  decide (adoption ≤ publication ∧ publication ≤ application) &&
    immediatelyInformed && appliesFromDate && referenceAndMethod && mainTexts

/-- Art. 11. Addressed to the Member States, separately from any EEA extension. -/
def addressee (state : PostingOfWorkers.MemberState) : Bool := eu state

end EuLaw.Social.PostingDrivers
