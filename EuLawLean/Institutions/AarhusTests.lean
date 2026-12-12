import EuLawLean.Institutions.Aarhus

/-!
# Tests: Aarhus Regulation (EC) No 1367/2006

Realistic requests for environmental information and for internal review. The facts (harm,
link with emissions, impairment) are inputs. Holidays: an illustrative list of Commission
holidays for 2026 (Easter, Labour Day, Ascension, Whit Monday, Schuman Day, Christmas).
-/

namespace EuLaw.Institutions.Aarhus.Tests

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.Aarhus

-- Illustrative Commission holidays 2026.
def hol26 : List Date :=
  [⟨2026, 4, 2⟩, ⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 14⟩, ⟨2026, 5, 15⟩,
   ⟨2026, 5, 25⟩, ⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 28⟩, ⟨2026, 12, 29⟩,
   ⟨2026, 12, 30⟩, ⟨2026, 12, 31⟩]

/-! ## Art. 2: definitions -/

#guard Capacity.legislative.covers .accessToInformation
#guard !Capacity.legislative.covers .internalReview
#guard !Capacity.judicial.covers .accessToInformation
-- An impact assessment report (C-57/16 P, para. 97) and a noise-related health study.
#guard isEnvironmentalInformation [.economicAnalyses]
#guard !isEnvironmentalInformation [.humanHealth false]
#guard isEnvironmentalInformation [.humanHealth true]
-- A general environment action programme; the annual budget is excluded.
#guard ({ unionPrepared := true, required := true, environmentalEffects := true,
          generalActionProgramme := true } : PlanProgramme).relatesToEnvironment
#guard !({ unionPrepared := true, required := true, environmentalEffects := true,
           excludedType := true } : PlanProgramme).relatesToEnvironment
-- A regulation on the common agricultural policy pursuing environmental objectives.
#guard ({ objectives := [.naturalResources], environmentalLegalBasis := false } :
          UnionLegislation).isEnvironmentalLaw

-- A Commission implementing regulation renewing the approval of an active substance.
def renewal : Measure :=
  { nonLegislative := true, legalAndExternalEffects := true,
    mayContraveneEnvironmentalLaw := true }
#guard renewal.reviewable
-- A Commission decision in a State aid or competition case (Art. 2(2)(a)).
def competitionDecision : Measure := { renewal with reviewBody := some .competition }
#guard !competitionDecision.reviewable
-- A Commission recommendation without legal effects.
def recommendation : Measure := { renewal with legalAndExternalEffects := false }
#guard !recommendation.reviewable

/-! ## Art. 3: everyone may request -/

-- A US NGO with no office in the Union.
def usNgo : Applicant := { unionCitizen := false, residentOrRegistered := false }
#guard hasRightOfAccess true usNgo
#guard !hasRightOfAccess false usNgo

/-! ## Art. 6: emissions and the protection of the environment -/

-- Glyphosate-type file (C-673/13 P): data on residues released under normal conditions of use,
-- covered by commercial interests of the applicant for approval.
def residueStudy : EnvPart :=
  { part := { harms := [.commercialInterests] }, link := .foreseeable }
-- The same commercial data with no link to emissions.
def formulationRecipe : EnvPart := { part := { harms := [.commercialInterests] } }
-- Emission data in a pending infringement investigation: no deemed override.
def infringementFile : EnvPart := { part := { harms := [.investigations] }, link := .actual }
-- Locations of nesting sites of a rare raptor (Art. 6(2)).
def nestingSites : EnvPart := { part := {}, protectsEnvironment := true }
-- An audit report on a plant, with actual emissions.
def plantAudit : EnvPart := { part := { harms := [.inspectionsAudits] }, link := .actual }
-- A model of hypothetical emissions.
def scenarioStudy : EnvPart :=
  { part := { harms := [.commercialInterests] }, link := .hypothetical }

def dossier : Document := { parts := [], ageYears := 3 }

#guard !envPartWithheld dossier residueStudy
#guard envPartWithheld dossier formulationRecipe
#guard envPartWithheld dossier infringementFile
#guard envPartWithheld dossier nestingSites
#guard !envPartWithheld dossier plantAudit
#guard envPartWithheld dossier scenarioStudy
#guard envDecision dossier [residueStudy, plantAudit] == .fullAccess
#guard envDecision dossier [residueStudy, formulationRecipe] == .partialAccess
#guard envDecision dossier [nestingSites, infringementFile] == .refusal

-- Counterexample: emissions do not override the investigations ground.
example : envPartWithheld dossier infringementFile = true := by decide

-- Non-vacuity witness for `emissions_released`.
example : envPartWithheld dossier residueStudy = false :=
  emissions_released dossier residueStudy rfl rfl rfl (by decide)

/-! ## Art. 7: information not held -/

-- Received on Thursday 7 May 2026; Ascension (14 May) and the day after are holidays.
#guard Date.ofDays (notHeldDeadline hol26 ⟨2026, 5, 7⟩) == ⟨2026, 6, 2⟩

open EuLaw.Environment

private def waterLevel : InformationRecord := ⟨true, [.stateOfElements]⟩
private def municipality : EnvironmentalInformation.Body := ⟨.a_publicAdministration, false⟩
private def riverAuthority : ReferralTarget := .nationalBody municipality
private def riverReferral := notHeldResponse {} .administrative waterLevel false hol26 ⟨2026, 5, 7⟩

-- Art. 7: the Union agency does not have the requested river levels. Either it tells the
-- applicant where it believes they can apply, or it transfers to a relevant body and notifies.
-- June 2 is the outer limit with these holidays. Speed on the facts is an independent duty.
#guard riverReferral true (.inform riverAuthority true ⟨2026, 6, 2⟩) == some true
#guard riverReferral false (.inform riverAuthority true ⟨2026, 6, 2⟩) == some false
#guard riverReferral true (.inform riverAuthority false ⟨2026, 5, 7⟩) == some false
#guard riverReferral true (.inform riverAuthority true ⟨2026, 6, 3⟩) == some false
#guard riverReferral true (.inform riverAuthority true ⟨2026, 5, 6⟩) == some false
#guard riverReferral true (.transfer (.unionBody .legislative) true ⟨2026, 5, 8⟩ (some ⟨2026, 5, 8⟩)) == some true
#guard riverReferral true (.transfer (.unionBody .judicial) true ⟨2026, 5, 8⟩ (some ⟨2026, 5, 8⟩)) == some false
#guard riverReferral true (.transfer riverAuthority true ⟨2026, 5, 8⟩ (some ⟨2026, 5, 8⟩)) == some true
#guard riverReferral true (.inform (.nationalBody ⟨.other, false⟩) true ⟨2026, 5, 7⟩) == some false
#guard riverReferral true (.transfer riverAuthority true ⟨2026, 5, 8⟩ none) == some false
#guard riverReferral true (.transfer riverAuthority false ⟨2026, 5, 8⟩ (some ⟨2026, 5, 8⟩)) == some false
#guard riverReferral true (.transfer riverAuthority true ⟨2026, 6, 2⟩ (some ⟨2026, 6, 3⟩)) == some false
-- An earlier promise to transfer is not notice that the transfer has taken place.
#guard riverReferral true (.transfer riverAuthority true ⟨2026, 5, 11⟩ (some ⟨2026, 5, 8⟩)) == some false
#guard riverReferral true .noAction == some false
#guard notHeldResponse {} .administrative waterLevel true hol26 ⟨2026, 5, 7⟩ true .noAction == none
#guard notHeldResponse {} .judicial waterLevel false hol26 ⟨2026, 5, 7⟩ true .noAction == none

/-! ## Art. 8: cooperation to enable immediate warnings -/

-- A municipality asks a Union agency for help with a flash flood. The agency's contractor
-- holds the river-level map. The municipality's contractor holds the neighbourhood flood model.
private def flood : CooperationRequest := ⟨.administrative, some municipality, [.life, .environment]⟩
private def map : WarningRecord := {
  id := "river levels", information := waterLevel, couldEnablePreventionOrMitigation := true,
  heldForUnion := true }
private def neighbourhood : WarningRecord := {
  map with id := "neighbourhood forecast", heldForUnion := false,
           authorityHolding := { heldOnBehalf := true } }
private def warningIDs (law : EnvironmentalInformation.Transposition) (q : CooperationRequest)
    (rs : List WarningRecord) : Option (List String) :=
  (cooperationForImmediateWarning law q rs).map (List.map WarningRecord.id)

#guard warningIDs {} flood [map, neighbourhood] == some ["river levels", "neighbourhood forecast"]
-- Records actually held on either side also count. No public-side holding excludes an item,
-- as do an unrelated health record and environmental information of no use against this threat.
#guard warningIDs {} flood [{ map with heldForUnion := false, heldByUnion := true }] == some ["river levels"]
#guard warningIDs {} flood [{ neighbourhood with authorityHolding := { inPossession := true, producedOrReceived := true } }] ==
  some ["neighbourhood forecast"]
#guard warningIDs {} flood [{ map with heldForUnion := false },
  { map with information := ⟨true, [.humanHealth false]⟩ },
  { map with information := ⟨false, [.stateOfElements]⟩ },
  { map with couldEnablePreventionOrMitigation := false }] == some []
-- Human-caused river pollution presents an imminent health threat. In Title II a Union body
-- is covered in its legislative capacity. Judicial capacity, an ordinary resident's request,
-- and a long-range flood projection without an imminent threat do not trigger this provision.
#guard warningIDs {} { flood with imminentThreats := [.humanHealth], unionCapacity := .legislative } [map] ==
  some ["river levels"]
#guard warningIDs {} { flood with unionCapacity := .judicial } [map] == none
#guard warningIDs {} { flood with requester := some ⟨.other, false⟩ } [map] == none
#guard warningIDs {} { flood with requester := none } [map] == none
#guard warningIDs {} { flood with imminentThreats := [] } [map] == none
private def legislativeRequester : CooperationRequest :=
  { flood with requester := some ⟨.a_publicAdministration, true⟩ }
#guard warningIDs { excludeJudicialLegislative := true } legislativeRequester [map] == none
#guard warningIDs {} legislativeRequester [map] == some ["river levels"]

-- A promptly usable warning for one map cannot compensate for missing, delayed or
-- misdirected assistance on the other. The agency's duty concerns what its collaboration
-- enables the municipality to do; it is not assessed by the time the municipality publishes.
private def ready : WarningAssistance := ⟨true, true, true⟩
#guard cooperationResponse {} flood [map, neighbourhood] (fun _ => ready) == some true
#guard cooperationResponse {} flood [map, neighbourhood] (fun id =>
  { ready with enabledImmediateDissemination := id == "river levels" }) == some false
#guard cooperationResponse {} flood [map] (fun _ => { ready with collaboratedWithAndAssistedAuthority := false }) == some false
#guard cooperationResponse {} flood [map] (fun _ => { ready with enabledWarningOfPotentiallyAffectedPublic := false }) == some false
#guard cooperationResponse {} { flood with requester := none } [map] (fun _ => ready) == none

/-! ## Art. 4(4): state of the environment reports -/

#guard reportsRegular [⟨2015, 3, 3⟩, ⟨2019, 3, 3⟩, ⟨2023, 2, 1⟩]
#guard !reportsRegular [⟨2015, 3, 3⟩, ⟨2020, 12, 4⟩]

/-! ## Art. 9(4): consultation -/

def actionProgrammeConsultation : Consultation :=
  { opens := ⟨2027, 1, 11⟩, closes := ⟨2027, 3, 8⟩, hearings := [(⟨2027, 1, 11⟩, ⟨2027, 2, 8⟩)] }
#guard actionProgrammeConsultation.compliant
def shortConsultation : Consultation := { actionProgrammeConsultation with closes := ⟨2027, 3, 5⟩ }
#guard !shortConsultation.compliant
def lateNotice : Consultation :=
  { actionProgrammeConsultation with hearings := [(⟨2027, 1, 20⟩, ⟨2027, 2, 8⟩)] }
#guard !lateNotice.compliant
def urgentConsultation : Consultation := { shortConsultation with shortened := true }
#guard urgentConsultation.compliant

/-! ## Art. 10: time limits -/

-- Implementing regulation adopted Monday 2 March 2026, published Tuesday 10 March 2026.
def renewalAct : ReviewTarget := .act ⟨2026, 3, 2⟩ none (some ⟨2026, 3, 10⟩)
#guard Date.ofDays (requestDeadline hol26 renewalAct) == ⟨2026, 5, 5⟩
#guard Date.ofDays (replyDeadline hol26 renewalAct) == ⟨2026, 8, 25⟩
#guard Date.ofDays (outerDeadline hol26 renewalAct) == ⟨2026, 10, 6⟩
-- Published on Thursday 19 March 2026: eight weeks end on Ascension (14 May), rolled to Monday
-- 18 May (Friday 15 May is also a holiday).
def ascensionAct : ReviewTarget := .act ⟨2026, 3, 16⟩ none (some ⟨2026, 3, 19⟩)
#guard Date.ofDays (requestDeadline hol26 ascensionAct) == ⟨2026, 5, 18⟩
-- An omission: the act was required by 30 June 2026.
#guard Date.ofDays (requestDeadline hol26 (.omission ⟨2026, 6, 30⟩)) == ⟨2026, 8, 25⟩

-- Delay notified in time with due diligence: 22 weeks; notified late: 16 weeks.
def timelyDelay : Delay := { dueDiligence := true, informedOn := ⟨2026, 8, 20⟩ }
def lateDelay : Delay := { dueDiligence := true, informedOn := ⟨2026, 8, 31⟩ }
#guard Date.ofDays (actDeadline hol26 renewalAct (some timelyDelay)) == ⟨2026, 10, 6⟩
#guard Date.ofDays (actDeadline hol26 renewalAct (some lateDelay)) == ⟨2026, 8, 25⟩

/-! ## Art. 11: standing -/

def pan : NGO :=
  { independentNonProfit := true, environmentalObjective := true, founded := ⟨2024, 12, 1⟩,
    activelyPursuing := true, subjectMatterCovered := true }
#guard !pan.entitled ⟨2026, 11, 30⟩
#guard !pan.entitled ⟨2026, 12, 1⟩
#guard pan.entitled ⟨2026, 12, 2⟩
def oldNgo : NGO := { pan with founded := ⟨1995, 6, 1⟩ }
#guard oldNgo.entitled ⟨2026, 4, 1⟩
#guard !({ oldNgo with subjectMatterCovered := false } : NGO).entitled ⟨2026, 4, 1⟩

-- Art. 11(1a)(b): 4 050 supporters, five Member States at 250 and 14 at 200.
def spread : List Nat := List.replicate 5 250 ++ List.replicate 14 200
#guard support spread
#guard !supportStrict spread
-- Only four Member States reach 250.
#guard !support ([3000, 400, 300, 250, 249] : List Nat)
#guard supportStrict ([2000, 800, 500, 400, 300] : List Nat)

-- Farmers directly affected by a pesticide approval, represented by a lawyer.
def farmers : Requester := .publicMembers (.impairment true true) (.lawyer true)
#guard farmers.entitled ⟨2026, 4, 1⟩
#guard !farmers.entitled ⟨2023, 4, 28⟩
#guard !(Requester.publicMembers (.impairment true false) (.lawyer true)).entitled ⟨2026, 4, 1⟩
#guard (Requester.publicMembers (.publicInterest true spread) (.ngo oldNgo)).entitled ⟨2026, 4, 1⟩

/-! ## Arts. 10 and 12: request and proceedings -/

def ngoRequest : ReviewRequest :=
  { requester := .ngo oldNgo, measure := renewal, target := renewalAct, made := ⟨2026, 4, 1⟩ }
#guard ngoRequest.admissible hol26
#guard ngoRequest.mustConsider hol26
def lateRequest : ReviewRequest := { ngoRequest with made := ⟨2026, 5, 6⟩ }
#guard !lateRequest.admissible hol26
def unfounded : ReviewRequest := { ngoRequest with manifestlyUnfounded := true }
#guard !unfounded.mustConsider hol26

def farmersRequest : ReviewRequest := { ngoRequest with requester := farmers }
-- Art. 12(1): the NGO may sue on a timely reply; Art. 12(2): the farmers only on silence.
#guard mayBringProceedings hol26 ngoRequest none (some ⟨2026, 8, 1⟩)
#guard !mayBringProceedings hol26 farmersRequest none (some ⟨2026, 8, 1⟩)
#guard mayBringProceedings hol26 farmersRequest none none
#guard mayBringProceedings hol26 farmersRequest none (some ⟨2026, 9, 1⟩)
#guard !mayBringProceedings hol26 farmersRequest (some timelyDelay) (some ⟨2026, 9, 1⟩)

/-! ## Arts. 13 and 14 -/

#guard entryIntoForceDate == ⟨2006, 9, 28⟩
#guard amendmentEntryIntoForce == ⟨2021, 10, 28⟩
#guard applicationDate == ⟨2007, 6, 28⟩

end EuLaw.Institutions.Aarhus.Tests
