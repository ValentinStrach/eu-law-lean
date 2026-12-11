import EuLawLean.Digital.TerroristContent

/-!
# Tests for Regulation (EU) 2021/784 (terrorist content online)

Dates of the Regulation are checked against the Official Journal. Providers, orders, turnovers
and times are illustrative. Holiday lists are empty (weekends only) unless stated. 2 March 2026
is a Monday; 4 December 2026 is a Friday.
-/

namespace EuLaw.Digital.TerroristContentTests

open EuLaw.Time EuLaw.Digital.TerroristContent
open EuLaw.GDPR.Breach (minuteOf)
open EuLaw.CriminalProcedure.Terrorism (Act)

/-! ## Timeline (Arts. 12, 20 to 24) -/

#guard entryIntoForce = ⟨2021, 6, 6⟩
#guard !applies ⟨2022, 6, 6⟩
#guard applies ⟨2022, 6, 7⟩
#guard designationDeadline = ⟨2022, 6, 7⟩
#guard monitoringInfoDue 2025 = ⟨2026, 3, 31⟩
#guard evaluationDue = ⟨2024, 6, 7⟩
-- Art. 20(6): delegated act notified on 15 January 2026; two months, or four if extended.
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ false = ⟨2026, 3, 15⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ true = ⟨2026, 5, 15⟩
#guard !delegatedActMayEnterIntoForce ⟨2026, 1, 15⟩ false false false ⟨2026, 3, 1⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 1, 15⟩ false false true ⟨2026, 3, 1⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 1, 15⟩ false false false ⟨2026, 3, 16⟩
#guard !delegatedActMayEnterIntoForce ⟨2026, 1, 15⟩ false true false ⟨2026, 6, 1⟩

/-! ## Scope and terrorist content (Arts. 1, 2) -/

-- A video-sharing service established outside the Union with many users in the Union.
def videoHost : Provider :=
  { infoSocietyService := true, storesAtRequest := true, disseminatesToPublic := true,
    enablesUseInUnion := true, establishedInUnion := false, significantUsers := true }

-- A cloud storage service whose files are not made available to the public.
def privateCloud : Provider := { videoHost with disseminatesToPublic := false }

-- A provider outside the Union, reachable from the Union but with no substantial connection.
def remoteForum : Provider := { videoHost with significantUsers := false }

#guard videoHost.inScope
#guard !privateCloud.inScope
#guard !remoteForum.inScope

-- Bomb-making instructions for an attack likely to endanger life (Art. 3(1)(d) of 2017/541).
def bombManual : Material := .instruction (.extensiveDestruction true) true
-- A video glorifying an attack, advocating further attacks and causing a danger.
def glorification : Material := .incitement (.attackOnLife true) true true
-- The same video, with no danger established.
def noDanger : Material := .incitement (.attackOnLife true) true false

#guard bombManual.point = some 'd'
#guard isTerroristContent bombManual none
#guard isTerroristContent glorification none
#guard !isTerroristContent noDanger none
-- Art. 1(3): the same video shown in a news report.
#guard !isTerroristContent glorification (some .journalistic)
#guard !isTerroristContent .other none
#guard isTerroristContent .solicitationToParticipate none

/-! ## Removal orders (Art. 3) -/

-- Art. 3(2): first order, information at 08:00, order issued at 20:00 the same day.
-- A moment on Monday 2 March 2026.
def mon (h m : Nat) : Nat := minuteOf ⟨2026, 3, 2⟩ h m

def firstOrder : Issue :=
  { firstToProvider := true, emergency := false, informedAt := some (minuteOf ⟨2026, 3, 2⟩ 8 0),
    issuedAt := minuteOf ⟨2026, 3, 2⟩ 20 0 }
-- Issued at 19:59: one minute short.
def tooEarly : Issue := { firstOrder with issuedAt := minuteOf ⟨2026, 3, 2⟩ 19 59 }
-- Emergency: an attack being live-streamed.
def liveStream : Issue := { firstOrder with emergency := true, informedAt := none }

#guard priorInformationOk firstOrder
#guard !priorInformationOk tooEarly
#guard priorInformationOk liveStream
-- Regulation 1182/71 reading: information at 08:30 counts from 09:00, so 21:00 at the earliest.
def halfPast : Issue :=
  { firstOrder with informedAt := some (minuteOf ⟨2026, 3, 2⟩ 8 30), issuedAt := mon 20 45 }
#guard priorInformationOk halfPast
#guard !priorInformation1182 halfPast

-- Art. 3(3): order received at 14:30 on Friday 4 December 2026.
def received : Execution := { receivedAt := minuteOf ⟨2026, 12, 4⟩ 14 30 }

#guard removedInTime received (minuteOf ⟨2026, 12, 4⟩ 15 20)
#guard removedInTime received (minuteOf ⟨2026, 12, 4⟩ 15 59)
#guard !removedInTime received (minuteOf ⟨2026, 12, 4⟩ 16 0)
#guard literalRemovalDeadline received = minuteOf ⟨2026, 12, 4⟩ 15 30
-- Art. 3(7): a server outage until 18:10; the hour runs from then.
def outage : Execution :=
  { received with impossibilityEndedAt := some (minuteOf ⟨2026, 12, 4⟩ 18 10) }
#guard removedInTime outage (minuteOf ⟨2026, 12, 4⟩ 19 30)
#guard !removedInTime outage (minuteOf ⟨2026, 12, 4⟩ 20 0)
-- Art. 3(8): the URL was wrong; clarification received on Saturday at 09:05.
def unclear : Execution :=
  { received with clarificationAt := some (minuteOf ⟨2026, 12, 5⟩ 9 5) }
#guard removedInTime unclear (minuteOf ⟨2026, 12, 5⟩ 10 50)

-- Art. 3(4): a complete order, and one lacking the type of material.
def fullOrder : OrderContents :=
  { annexITemplate := true, authorityIdentified := true, reasons := true, materialType := some 'd',
    exactUrl := true, legalBasis := true, dateTimeSignature := true, redressInfo := true }
def noType : OrderContents := { fullOrder with materialType := none }
#guard fullOrder.complete
#guard !noType.complete
#guard !({ fullOrder with materialType := some 'f' } : OrderContents).complete
#guard Addressee.legalRepresentative.valid
#guard !Addressee.other.valid
-- Art. 3(9).
#guard AppealState.expiredWithoutAppeal.final
#guard !AppealState.appealPending.final

/-! ## Cross-border orders (Art. 4) -/

inductive MS where
  | be | de | ie | fr
  deriving DecidableEq, Repr

#guard copyRequired MS.fr MS.ie
#guard !copyRequired MS.ie MS.ie

-- Art. 4(3): copy received Monday 2 March 2026 at 10:15; own-initiative decision finding an
-- infringement on Thursday at 10:30, after informing the issuing authority.
def ownInitiative : ScrutinyDecision :=
  { onRequest := false, periodStart := minuteOf ⟨2026, 3, 2⟩ 10 15,
    adoptedAt := minuteOf ⟨2026, 3, 5⟩ 10 30, infringement := true, issuingInformed := true }
#guard scrutinyWindowEnd (minuteOf ⟨2026, 3, 2⟩ 10 15) = minuteOf ⟨2026, 3, 5⟩ 11 0
#guard ownInitiative.endsOrder
#guard ownInitiative.reinstatementDue
def lateDecision : ScrutinyDecision := { ownInitiative with adoptedAt := minuteOf ⟨2026, 3, 5⟩ 11 0 }
#guard !lateDecision.endsOrder
#guard !({ ownInitiative with issuingInformed := false } : ScrutinyDecision).endsOrder

-- Art. 4(4): the content provider received the Art. 11(2) information on 2 March at 09:00 and
-- requested scrutiny on 4 March at 09:30 (in time: the 48 hours end at 10:00).
def onRequest : ScrutinyDecision :=
  { onRequest := true, triggerAt := minuteOf ⟨2026, 3, 2⟩ 9 0,
    requestAt := minuteOf ⟨2026, 3, 4⟩ 9 30, periodStart := minuteOf ⟨2026, 3, 4⟩ 9 30,
    adoptedAt := minuteOf ⟨2026, 3, 6⟩ 17 0, infringement := true, issuingInformed := true }
#guard requestWindowEnd (minuteOf ⟨2026, 3, 2⟩ 9 0) = minuteOf ⟨2026, 3, 4⟩ 10 0
#guard requestDecisionEnd (minuteOf ⟨2026, 3, 4⟩ 9 30) = minuteOf ⟨2026, 3, 7⟩ 10 0
#guard onRequest.endsOrder
-- A request lodged on 4 March at 10:05 is late.
def lateRequest : ScrutinyDecision := { onRequest with requestAt := minuteOf ⟨2026, 3, 4⟩ 10 5 }
#guard !lateRequest.endsOrder

/-! ## Specific measures (Art. 5) -/

#guard ExposureFacts.supportsFinding ⟨2, false⟩
#guard !ExposureFacts.supportsFinding ⟨1, false⟩
#guard exposed true true
#guard !exposed true false
-- Decision received Monday 2 March 2026: first report by Tuesday 2 June 2026, then 2 June 2027
-- (a Wednesday).
#guard measuresReportDue [] ⟨2026, 3, 2⟩ 0 = (⟨2026, 6, 2⟩ : Date).toDays
#guard measuresReportDue [] ⟨2026, 3, 2⟩ 1 = (⟨2027, 6, 2⟩ : Date).toDays
-- Review request received 31 May 2026: three months end on 31 August 2026, a Monday.
#guard reviewDecisionDue [] ⟨2026, 5, 31⟩ = (⟨2026, 8, 31⟩ : Date).toDays

def hashMatching : SpecificMeasures :=
  { kinds := [.technicalOrOperational, .userFlagging], effective := true, proportionate := true,
    respectsRights := true, diligent := true, technical := true, humanOversight := true,
    automatedTools := true }
def flaggingOnly : SpecificMeasures :=
  { kinds := [.userFlagging], effective := true, proportionate := true, respectsRights := true,
    diligent := true, technical := false, humanOversight := false }
#guard hashMatching.compliant
#guard flaggingOnly.compliant
#guard !({ hashMatching with humanOversight := false } : SpecificMeasures).compliant
#guard !({ flaggingOnly with kinds := [] } : SpecificMeasures).compliant

/-! ## Preservation (Art. 6) -/

-- Removed on Thursday 4 June 2026: six months end on Friday 4 December 2026.
#guard preservationEnd [] ⟨2026, 6, 4⟩ = (⟨2026, 12, 4⟩ : Date).toDays
-- Removed on 5 September 2026: 5 March 2027 is a Friday.
#guard preservationEnd [] ⟨2026, 9, 5⟩ = (⟨2027, 3, 5⟩ : Date).toDays
-- Extension for an ongoing appeal, requested by the court, to 30 June 2027.
def appealEnd : Nat := (⟨2027, 6, 30⟩ : Date).toDays
#guard preservedUntil [] ⟨2026, 6, 4⟩ .review true true appealEnd = appealEnd
-- No extension for an investigation (Art. 6(1)(b)).
def sixMonths : Nat := (⟨2026, 12, 4⟩ : Date).toDays
#guard preservedUntil [] ⟨2026, 6, 4⟩ .criminal true true appealEnd = sixMonths

/-! ## Transparency (Arts. 7, 8) -/

#guard transparencyReportDue false true
#guard !transparencyReportDue false false
#guard transparencyReportBefore 2026 = ⟨2027, 3, 1⟩
#guard transparencyOnTime 2026 ⟨2027, 2, 28⟩
#guard !transparencyOnTime 2026 ⟨2027, 3, 1⟩
#guard transparencyOnTime 2027 ⟨2028, 2, 29⟩

def fullReport : ProviderReport := ⟨true, true, true, true, true, true, true⟩
#guard fullReport.complete
#guard !({ fullReport with complaints := false } : ProviderReport).complete
#guard AuthorityReport.compliant ⟨true, true, true, true, false⟩
#guard !AuthorityReport.compliant ⟨true, true, true, true, true⟩

/-! ## Remedies, complaints, information (Arts. 9 to 11) -/

#guard remedyAvailable .hostingProvider .art5Decision
#guard remedyAvailable .contentProvider .removalOrder
#guard !remedyAvailable .contentProvider .art5Decision
#guard forum MS.fr = MS.fr
#guard complaintMechanismApplies true
#guard !complaintMechanismApplies false

-- Complaint received Saturday 7 March 2026: two weeks end Saturday 21 March, so Monday 23 March.
#guard complaintOutcomeDue [] ⟨2026, 3, 7⟩ = (⟨2026, 3, 23⟩ : Date).toDays
#guard ComplaintOutcome.compliant [] ⟨2026, 3, 7⟩ ⟨⟨2026, 3, 23⟩, true, true⟩
#guard !ComplaintOutcome.compliant [] ⟨2026, 3, 7⟩ ⟨⟨2026, 3, 23⟩, true, false⟩
#guard !ComplaintOutcome.compliant [] ⟨2026, 3, 7⟩ ⟨⟨2026, 3, 24⟩, false, false⟩

-- Art. 11(3): non-disclosure decided Monday 2 March 2026: six weeks end Monday 13 April 2026,
-- twelve weeks Monday 25 May 2026.
#guard nonDisclosureEnd [] ⟨2026, 3, 2⟩ false = (⟨2026, 4, 13⟩ : Date).toDays
#guard nonDisclosureEnd [] ⟨2026, 3, 2⟩ true = (⟨2026, 5, 25⟩ : Date).toDays
#guard !mustInformContentProvider [] (some ⟨2026, 3, 2⟩) false ⟨2026, 4, 13⟩
#guard mustInformContentProvider [] (some ⟨2026, 3, 2⟩) false ⟨2026, 4, 14⟩
#guard mustInformContentProvider [] none false ⟨2026, 3, 2⟩

/-! ## Authorities, contact points, jurisdiction (Arts. 12 to 17) -/

#guard designationComplete allTasks
#guard !designationComplete [.issueOrders, .imposePenalties]
#guard threatRecipients true = [.statesConcerned]
#guard threatRecipients false = [.contactPointAndEuropol]
-- Contact point in English and French; main establishment in Ireland (English, Irish).
#guard contactLanguagesOk [.en, .fr] [.en, .ga]
#guard !contactLanguagesOk [.de] [.en, .ga]

#guard jurisdiction (some MS.ie) (some MS.be) = .state MS.ie
#guard jurisdiction none (some MS.be) = .state MS.be
#guard jurisdiction (none : Option MS) none = .allMemberStates
#guard legalRepRequired (none : Option MS)
#guard !legalRepRequired (some MS.ie)
#guard legalRepLocationOk MS.be [MS.be, MS.de]
#guard !legalRepLocationOk MS.fr [MS.be, MS.de]

/-! ## Penalties (Art. 18) -/

#guard Provision.art3_3.penalisable
#guard Provision.art15_1.penalisable
#guard !Provision.art15_2.penalisable
-- Global turnover of EUR 2 billion (in cents): at most EUR 80 million.
#guard maxFinancialPenalty .art3_3 true 200000000000 = some 8000000000
#guard maxFinancialPenalty .art3_3 false 200000000000 = none
#guard maxFinancialPenalty .art7 true 200000000000 = none

def startUp : PenaltyCircumstances :=
  { gravity := 1, intentional := false, previousInfringements := 0, turnover := 50000000,
    cooperated := true, size := .small, faultDegree := 1 }
#guard startUp.sme
#guard !({ startUp with size := .large } : PenaltyCircumstances).sme

end EuLaw.Digital.TerroristContentTests
