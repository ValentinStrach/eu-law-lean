import EuLawLean.Health.HTA
import EuLawLean.Institutions.Population2026

/-!
# Tests: Health Technology Assessment Regulation (EU) 2021/2282

Illustrative applications, devices and procedures; dates as day numbers where the module counts
periods.
-/

namespace EuLaw.Health.HTA.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Health EuLaw.Health.HTA EuLaw.Institutions
open EuLaw.Institutions.MemberState

-- Art. 36: entry into force and application
#guard published.addDays 20 == inForce
#guard inForce == ⟨2022, 1, 11⟩
#guard appliesFrom == ⟨2025, 1, 12⟩
#guard memberStateReportDue == ⟨2027, 1, 13⟩
#guard commissionReportDue == ⟨2028, 1, 13⟩

-- Art. 7(2)(a): a new oncology substance filed in March 2025 is covered
#guard jcaRequired oncologyNAS
-- Art. 7(1)(a): the literal "after": filed on 12 January 2025 it is not; on 13 January it is
#guard !jcaRequired { oncologyNAS with submitted := ⟨2025, 1, 12⟩ }
#guard jcaRequired { oncologyNAS with submitted := ⟨2025, 1, 13⟩ }
-- Art. 7(2)(a): an oncology product without a declared new active substance falls under (c)
def oncologyKnown : MedicinalApplication :=
  { product := { indications := [.cancer] }, submitted := ⟨2026, 6, 1⟩ }
#guard phaseDate oncologyKnown == allMedicinesDate
#guard !jcaRequired oncologyKnown

-- Art. 7(2)(a): a gene therapy (ATMP) filed in 2026 is covered, also if orphan
def geneTherapy : MedicinalApplication :=
  { product := { atmp := true, orphanDesignated := true }, submitted := ⟨2026, 4, 15⟩ }
#guard phaseDate geneTherapy == cancerAtmpDate
#guard jcaRequired geneTherapy

-- Art. 7(2)(b): an orphan product for a rare metabolic disease
def rareDisease : MedicinalApplication :=
  { product := { orphanDesignated := true }, submitted := ⟨2027, 11, 2⟩ }
#guard !jcaRequired rareDisease
#guard !jcaRequired { rareDisease with submitted := ⟨2028, 1, 13⟩ }
#guard jcaRequired { rareDisease with submitted := ⟨2028, 1, 14⟩ }

-- Art. 7(2)(c): a new diabetes substance, covered only after 13 January 2030
def diabetesNAS : MedicinalApplication :=
  { product := { indications := [.diabetes] }, submitted := ⟨2029, 9, 1⟩,
    declaresNewSubstance := true }
#guard !jcaRequired diabetesNAS
#guard jcaRequired { diabetesNAS with submitted := ⟨2030, 2, 1⟩ }

-- Art. 7(3): an implementing decision brings the diabetes substance forward to 2029
#guard jcaRequired { diabetesNAS with earlierDate := some ⟨2029, 6, 30⟩ }
#guard !jcaRequired { diabetesNAS with earlierDate := some ⟨2029, 9, 30⟩ }

-- Art. 7(1)(a): a generic (no Art. 8(3) application) or a nationally authorised product is not
#guard !jcaRequired { oncologyNAS with fullDossier := false }
#guard !jcaRequired { oncologyNAS with centralised := false }
-- Art. 7(1)(a): a substance authorised in the Union since 1998, for an "other" indication, is
-- outside Art. 3(1) and 3(2)(a) of Reg 726/2004
def oldSubstance : MedicinalApplication :=
  { product := { substanceFirstAuthorised := some ⟨1998, 3, 1⟩, indications := [.other] },
    submitted := ⟨2031, 1, 1⟩ }
#guard !jcaRequired oldSubstance

-- Art. 7(1)(b): new indication of a product already assessed
#guard variationJcaRequired true true
#guard !variationJcaRequired false true

-- Art. 7(1)(c), (d), (4): devices
def aiCriteria : SelectionCriteria := { artificialIntelligence := true }
def heartValve : DeviceCase := ⟨.medical .III, true, some (⟨2026, 3, 1⟩, { unmetNeed := true })⟩
#guard deviceJcaRequired heartValve
#guard !deviceJcaRequired { heartValve with expertPanel := false }
#guard !deviceJcaRequired { heartValve with device := .medical .IIa }
#guard deviceJcaRequired ⟨.inVitro .D, true, some (⟨2026, 3, 1⟩, aiCriteria)⟩
#guard !deviceJcaRequired ⟨.inVitro .C, true, some (⟨2026, 3, 1⟩, aiCriteria)⟩
-- Art. 7(4): no selection on or before 12 January 2025, and none without a criterion
#guard !selectionValid ⟨2025, 1, 12⟩ aiCriteria
#guard !selectionValid ⟨2026, 3, 1⟩ {}
#guard nextSelectionDue ⟨2026, 3, 1⟩ == ⟨2028, 3, 1⟩

-- Art. 3(4), (5): the 2026 population figures, 14 of the smallest Member States (not Malta) in
-- favour, 13 against
def smallFourteen : List MemberState :=
  [hungary, austria, bulgaria, denmark, finland, slovakia, ireland, croatia, lithuania, slovenia,
   latvia, estonia, cyprus, luxembourg]
def smallVote (s : MemberState) : Vote := if smallFourteen.contains s then .inFavour else .against
#guard adopts .other false (ballot2026 smallVote)
#guard !adopts .annualWorkProgramme false (ballot2026 smallVote)
#guard !adopts .strategicDirection false (ballot2026 smallVote)
#guard adopts .annualReport true (ballot2026 smallVote)
-- Art. 3(5): all but Germany, France and Italy is a qualified majority
def withoutBigThree (s : MemberState) : Vote :=
  if [germany, france, italy].contains s then .against else .inFavour
#guard adopts .annualWorkProgramme false (ballot2026 withoutBigThree)

-- Art. 6: work programme for 2027 and annual report on 2026
#guard workProgrammeDue 2027 == ⟨2026, 11, 30⟩
#guard annualReportDue 2026 == ⟨2027, 2, 28⟩

-- Art. 8(4), (5): appointments
#guard Appointment.valid ⟨1, 2, 10, 20, [], false⟩
#guard !Appointment.valid ⟨1, 2, 10, 10, [], true⟩
#guard !Appointment.valid ⟨1, 2, 10, 20, [2, 3], false⟩
#guard Appointment.valid ⟨1, 2, 10, 20, [2, 3], true⟩
#guard Appointment.valid ⟨1, 2, 10, 20, [3, 4], false⟩

-- Art. 8(6): PICO scope
#guard AssessmentScope.complete ⟨["adults with NSCLC"], ["drug X"], ["docetaxel"], ["OS"]⟩
#guard !AssessmentScope.complete ⟨["adults with NSCLC"], ["drug X"], [], ["OS"]⟩

-- Art. 9(3), (4): dossier
#guard Dossier.compliant ⟨true, true, true, true, true⟩
#guard !Dossier.compliant ⟨true, true, true, false, true⟩

-- Art. 10(1): CHMP opinion envisaged on 26 March 2026; latest deadline 9 February 2026
#guard latestDeadline ⟨2026, 3, 26⟩ == ⟨2026, 2, 9⟩
#guard deadlineLawful ⟨2026, 2, 9⟩ ⟨2026, 3, 26⟩
#guard !deadlineLawful ⟨2026, 2, 10⟩ ⟨2026, 3, 26⟩

-- Art. 10(3): no national resubmission, except early access programmes
#guard !nationalSubmissionAllowed true false
#guard nationalSubmissionAllowed true true
#guard nationalSubmissionAllowed false false

-- Art. 10(4) to (6): dossier outcomes
#guard dossierOutcome ⟨true, true⟩ none == .proceeds
#guard dossierOutcome ⟨true, false⟩ none == .awaitingSecond
#guard dossierOutcome ⟨true, false⟩ (some ⟨true, true⟩) == .proceeds
#guard dossierOutcome ⟨true, false⟩ (some ⟨false, true⟩) == .discontinued

-- Art. 10(7): deadline Monday 9 February 2026, re-initiation until Monday 10 August 2026
-- (9 August 2026 is a Sunday)
#guard Date.ofDays (reinitiationEnd [] ⟨2026, 2, 9⟩) == ⟨2026, 8, 10⟩
#guard mayReinitiate [] ⟨2026, 2, 9⟩ true true ⟨2026, 8, 10⟩
#guard !mayReinitiate [] ⟨2026, 2, 9⟩ true true ⟨2026, 8, 11⟩
#guard !mayReinitiate [] ⟨2026, 2, 9⟩ true false ⟨2026, 5, 1⟩

-- Art. 11(1)(a): authorisation decision Thursday 21 May 2026; endorsement by Monday 22 June
-- (20 June is a Saturday)
#guard Date.ofDays (endorsementDeadline [] ⟨2026, 5, 21⟩) == ⟨2026, 6, 22⟩
-- Art. 11(5): developer comments
#guard DeveloperComment.admissible .factualInaccuracy
#guard !DeveloperComment.admissible .results

-- Art. 12(2): no consensus, deemed endorsed
#guard endorse false == .withDivergentOpinions
-- Art. 12(3): reports received Monday 6 July 2026; review until Monday 20 July 2026
#guard Date.ofDays (reviewDeadline [] ⟨2026, 7, 6⟩) == ⟨2026, 7, 20⟩
#guard timelyObjection [] ⟨2026, 7, 6⟩ (some ⟨2026, 7, 20⟩)
#guard !timelyObjection [] ⟨2026, 7, 6⟩ (some ⟨2026, 7, 21⟩)
#guard !timelyObjection [] ⟨2026, 7, 6⟩ none
-- Art. 12(4), (5): publication
#guard publication false none == .publicWebpage
#guard publication true none == .pendingReendorsement
#guard publication true (some false) == .publicWebpage
#guard publication true (some true) == .secureIntranet

-- Art. 13(1): national HTAs
#guard NationalHTA.compliant { status := .published }
#guard !NationalHTA.compliant { status := .published, annexedReport := false }
#guard NationalHTA.compliant { status := .initiated, annexedReport := false }
#guard !NationalHTA.compliant { status := .initiated, requestedUnionData := true }
#guard NationalHTA.compliant { status := .discontinued, requestedUnionData := true }
#guard NationalHTA.compliant { status := .notInitiated, dueConsideration := false }
#guard !NationalHTA.compliant { status := .published, dueConsideration := false }
-- Art. 13(2), Art. 24: national HTA completed Friday 2 October 2026; by Monday 2 November
-- (1 November is a Sunday)
#guard Date.ofDays (nationalInfoDeadline [] ⟨2026, 10, 2⟩) == ⟨2026, 11, 2⟩

-- Art. 14: updates
#guard updateStatus true true false false == .mandatory
#guard updateStatus true false true true == .optional
#guard updateStatus false false true false == .notProvided

-- Art. 16(2), 17: joint scientific consultations
#guard jscEligible true true
#guard !jscEligible true false
#guard parallelRequestValid ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩
#guard !parallelRequestValid ⟨2026, 4, 1⟩ ⟨2026, 4, 20⟩
#guard JscCriteria.any { researchPriority := true }
#guard !JscCriteria.any {}
#guard selectionNeeded 12 8
#guard !selectionNeeded 8 8
-- Art. 17(4): request period ends Friday 30 October 2026; answer by Friday 20 November 2026
#guard Date.ofDays (jscAnswerDeadline [] ⟨2026, 10, 30⟩) == ⟨2026, 11, 20⟩
-- Art. 18(3)
#guard !jscAppointmentValid 5 5
-- Art. 19(2): finalised Wednesday 16 December 2026; with 25 and 28 December 2026 and
-- 1 January 2027 as holidays, sent by Monday 4 January 2027
def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 28⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (outcomeSendDeadline holidays ⟨2026, 12, 16⟩) == ⟨2027, 1, 4⟩

end EuLaw.Health.HTA.Tests
