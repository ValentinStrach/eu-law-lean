import EuLawLean.Migration.InteroperabilityPolice

/-!
# Regulation (EU) 2019/818 (interoperability, police and judicial cooperation, asylum and migration): tests

Invented but realistic cases around 11 December 2026, checked with `#guard`: scope and sources
compared with Regulation 2019/817, start dates and conditions, mandatory use of the ESP, logs,
retention, multiple-identity detection on SIS, ECRIS-TCN and Eurodac data, the authorities
responsible for manual verification, access to links, CIR access for identification and for
terrorist and serious criminal offences, the transitional detection of Art. 65, the Art. 48
deadlines, costs and reporting dates. Start-of-operations dates, the Eurodac recast date and
notifications below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.InteroperabilityPolice.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.InteroperabilityPolice
open EuLaw.Migration.Interoperability (InfoSystem euInformationSystems StartDates AccessRights
  Storage Comparison Colour Finding AlertKind Offence IdentificationQuery Circumstance QueryData
  EvidenceAction midRetained espTransitionLastDay startDateWithinLimit)

/-! ## Systems and sources (Arts. 3, 13, 17, 18, 39) -/

#guard euInformationSystems.filter inScope == [.eurodac, .sis, .ecrisTCN]
#guard euInformationSystems.filter sbmsSource == [.eurodac, .sis, .ecrisTCN]
#guard euInformationSystems.filter cirSource == [.eurodac, .ecrisTCN]
-- SIS is in the scope of both twins; ETIAS only in 2019/817.
#guard inScope .sis && EuLaw.Migration.Interoperability.inScope .sis
#guard !inScope .etias && !sbmsSource .etias
#guard designatedAccessSystems == [.ees, .vis, .etias, .eurodac]
-- Art. 18(1a) and (1b): the ECRIS-TCN flag for VIS and ETIAS only, in the Art. 5(7) manner.
#guard ecrisFlagAccessible .visAutomatedProcessing true
#guard !ecrisFlagAccessible .etiasAutomatedProcessing false && !ecrisFlagAccessible .other true
-- Art. 20(5): national identification purposes within Art. 2(1)(b) and (c) only.
#guard art20NationalPurposeOk .security && !art20NationalPurposeOk .seriousCrime

/-! ## Dates and start of operations (Arts. 64, 67, 68, 69, 75) -/

#guard entryIntoForce == ⟨2019, 6, 11⟩ && earlyArticles.length == 16
#guard earlyArticles.contains "58" && !earlyArticles.contains "57"

-- Hypothetical dates (not asserted as facts).
def hypo : Dates where
  start := { esp := some ⟨2026, 11, 2⟩, cir := some ⟨2026, 11, 2⟩, mid := some ⟨2027, 6, 1⟩ }
  dataQuality := some ⟨2026, 11, 2⟩
  eurodacRecast := some ⟨2026, 6, 12⟩
  visStart := some ⟨2026, 9, 1⟩

#guard hypo.appliesTo .cir ⟨2026, 12, 11⟩ && !hypo.appliesTo .mid ⟨2026, 12, 11⟩
#guard !hypo.appliesTo .crrs ⟨2026, 12, 11⟩ && !({} : Dates).appliesTo .esp ⟨2026, 12, 11⟩
#guard eurodacApplies hypo ⟨2026, 12, 11⟩ && !eurodacApplies hypo ⟨2026, 6, 11⟩
-- Art. 68(1a): the ESP runs for VIS automated processing from the VIS date, before 2 November.
#guard espOperates hypo .visAutomated ⟨2026, 10, 1⟩ && !espOperates hypo .general ⟨2026, 10, 1⟩
#guard !espOperates hypo .etiasAutomated ⟨2026, 10, 1⟩
-- Art. 68(1): Interpol only once Art. 9(5) can be complied with.
#guard espQueriesInterpol hypo ⟨2026, 12, 11⟩ true && !espQueriesInterpol hypo ⟨2026, 12, 11⟩ false
-- Art. 68: the date is set within 30 days of adoption of the implementing act.
#guard startDateWithinLimit ⟨2026, 10, 1⟩ ⟨2026, 10, 31⟩ && !startDateWithinLimit ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩
-- Art. 68(4): every condition, including the ETIAS Central Unit's notification.
def allMet : StartConditions := ⟨true, true, true, true, true, true⟩
def noEtiasNotice : StartConditions := { allMet with etiasNotified := false }
def onlyAB : StartConditions := ⟨true, true, false, false, false, false⟩
#guard startConditionsMet .mid allMet && !startConditionsMet .mid noEtiasNotice
#guard startConditionsMet .cir noEtiasNotice && startConditionsMet .dataQuality onlyAB
#guard !startConditionsMet .esp onlyAB
#guard requiredMeasures .mid == ["28(5)", "28(7)", "32(5)", "33(6)", "43(5)", "49(6)"]
-- Art. 67(1): consolidated list within three months of the start of the CIR.
#guard authorityListDeadline ⟨2026, 11, 2⟩ == ⟨2027, 2, 2⟩
-- Art. 69(6): objection period of two months, or four if extended.
#guard objectionPeriodEnd ⟨2026, 12, 11⟩ false == ⟨2027, 2, 11⟩
#guard objectionPeriodEnd ⟨2026, 12, 11⟩ true == ⟨2027, 4, 11⟩

/-! ## European search portal (Arts. 7, 9, 11, 63) -/

-- Art. 63: optional for two years from 2 November 2026.
#guard Date.ofDays (espTransitionLastDay ⟨2026, 11, 2⟩ 0) == ⟨2028, 11, 2⟩
#guard !mustUseESP hypo 0 false ⟨2026, 12, 11⟩ .memberStateAuthority .eurodac false
#guard mustUseESP hypo 0 false ⟨2028, 11, 3⟩ .memberStateAuthority .eurodac false
#guard mustUseESP hypo 0 false ⟨2028, 11, 3⟩ .memberStateAuthority .ecrisTCN false
-- Art. 63(2): a one-year extension keeps it optional on 3 November 2028.
#guard !mustUseESP hypo 12 false ⟨2028, 11, 3⟩ .memberStateAuthority .eurodac false
-- Art. 7(3) and (4): Central SIS optional for Member States, mandatory for an agency where
-- Union law so provides; Art. 7(5): Europol data optional.
#guard !mustUseESP hypo 0 false ⟨2028, 11, 3⟩ .memberStateAuthority .centralSIS true
#guard mustUseESP hypo 0 false ⟨2028, 11, 3⟩ .unionAgency .centralSIS true
#guard !mustUseESP hypo 0 false ⟨2028, 11, 3⟩ .unionAgency .centralSIS false
#guard !mustUseESP hypo 0 false ⟨2028, 11, 3⟩ .unionAgency .europolData true
-- Art. 11(3): a national infrastructure failure suspends the obligation.
#guard !mustUseESP hypo 0 true ⟨2028, 11, 3⟩ .memberStateAuthority .eurodac false

-- Art. 9(4): an asylum officer with access to Eurodac and SIS; the person is in Eurodac,
-- ECRIS-TCN and SIS.
def asylumOfficer : AccessRights := fun s => s == .eurodac || s == .sis
def personHeld : InfoSystem → Bool := fun s => s == .eurodac || s == .ecrisTCN || s == .sis
#guard espReply asylumOfficer personHeld == [.eurodac, .sis]

/-! ## Logs (Arts. 10, 16, 24, 36) -/

#guard logKept ⟨2025, 12, 10⟩ ⟨2026, 12, 10⟩ false && !logKept ⟨2025, 12, 10⟩ ⟨2026, 12, 11⟩ false
#guard logKept ⟨2025, 12, 10⟩ ⟨2026, 12, 11⟩ true
#guard art22LogVerificationOk ⟨2026, 6, 11⟩ ⟨2026, 12, 11⟩
#guard !art22LogVerificationOk ⟨2026, 6, 10⟩ ⟨2026, 12, 11⟩
#guard euLisaLogFields .screening == euLisaLogFields .identification
#guard memberStateExtraLogFields .identification == []
#guard unionAgencyLogs .lawEnforcement && !unionAgencyLogs .identification
#guard historyLogKept true && !historyLogKept false

/-! ## Retention (Arts. 15, 23, 35) -/

def eurodacOnly : Storage := fun s => s == .eurodac
def eurodacAndSIS : Storage := fun s => s == .eurodac || s == .sis

#guard cirFileRetained eurodacOnly && !cirFileRetained (fun s => s == .sis)
#guard sbmsTemplateRetained eurodacAndSIS .sis && !sbmsTemplateRetained eurodacAndSIS .ecrisTCN
#guard midRetained eurodacAndSIS [.eurodac, .sis] && !midRetained eurodacOnly [.eurodac, .sis]
-- Art. 19(2), Art. 32(3): a red link between Eurodac and ECRIS-TCN merges the files, not one
-- with SIS.
#guard EuLaw.Migration.Interoperability.mergesIndividualFiles true .eurodac .ecrisTCN
#guard !EuLaw.Migration.Interoperability.mergesIndividualFiles true .eurodac .sis

/-! ## Multiple-identity detection (Arts. 27 to 34) -/

def eurodacII : Trigger := .eurodacDataset .ii
#guard detectionRuns hypo eurodacII ⟨2027, 6, 1⟩ && !detectionRuns hypo eurodacII ⟨2027, 5, 31⟩
-- Art. 75: no Eurodac detection before the recast applies (here, no date known).
#guard !detectionRuns { hypo with eurodacRecast := none } eurodacII ⟨2027, 6, 1⟩
#guard detectionRuns { hypo with eurodacRecast := none } .ecrisRecord ⟨2027, 6, 1⟩
-- Art. 27(1)(a): only SIS alerts under Chapters VI to IX of Regulation 2018/1862.
#guard !detectionRuns hypo (.sisAlert false) ⟨2027, 6, 1⟩ && detectionRuns hypo (.sisAlert true) ⟨2027, 6, 1⟩
#guard usesSBMS .ecrisRecord true && !usesSBMS .ecrisRecord false

-- Art. 29(1) and (2): who verifies.
#guard responsibleAuthority .ecrisRecord none == .convictingCentralAuthority
#guard responsibleAuthority (.sisAlert true) (some .other) == .sireneOfTriggeringState
#guard responsibleAuthority eurodacII (some .missing) == .sireneOfAlertingState
#guard responsibleAuthority (.eurodacDataset .viii) none == .eurodacAuthority .viii

-- A Eurodac applicant (Chapter II) with the same fingerprints as a convicted person in
-- ECRIS-TCN but a different name: yellow (Art. 30(1)(a)).
def sameBioOtherName : Comparison := ⟨.same, .different, .differentOrNone⟩
def l1 : Option Link :=
  createLink sameBioOtherName .eurodac .ecrisTCN 101 (responsibleAuthority eurodacII none) ⟨2027, 7, 1⟩
#guard l1.map (·.colour) == some .yellow
#guard (l1.bind (fun l => manualVerify l .samePersonJustified ⟨2027, 7, 2⟩)).map (·.colour) == some .white
#guard (l1.bind (fun l => manualVerify l .samePersonUnjustified ⟨2027, 7, 2⟩)).map (·.colour) == some .red
-- Same fingerprints found to be two persons: no colour in the text.
#guard (l1.bind (fun l => manualVerify l .differentPersons ⟨2027, 7, 2⟩)) == none
-- Same fingerprints and a similar name: white at once (Art. 33(1)(a)); same system: no link.
#guard (createLink ⟨.same, .similar, .same⟩ .eurodac .sis 102 .sireneOfTriggeringState ⟨2027, 7, 1⟩).map (·.colour) == some .white
#guard createLink ⟨.same, .same, .same⟩ .eurodac .eurodac 103 (.eurodacAuthority .ii) ⟨2027, 7, 1⟩ == none
-- No match: no link.
#guard createLink ⟨.different, .different, .differentOrNone⟩ .eurodac .sis 104 (.eurodacAuthority .ii) ⟨2027, 7, 1⟩ == none

/-! ## Access to links and consequences (Arts. 21, 26, 31 to 33) -/

def red1 : Option Link := l1.bind (fun l => manualVerify l .samePersonUnjustified ⟨2027, 7, 2⟩)
def sisOnly : AccessRights := fun s => s == .sis
def eurodacECRIS : AccessRights := fun s => s == .eurodac || s == .ecrisTCN

-- Art. 26(2): a red link is visible to an authority with access to SIS only.
#guard red1.map (fun l => mayAccess sisOnly .sireneOfTriggeringState l false) == some true
-- Art. 26(1), Art. 21(1): the yellow link only to its verifying authority.
#guard l1.map (fun l => mayAccess eurodacECRIS (.eurodacAuthority .ii) l false) == some true
#guard l1.map (fun l => mayAccess eurodacECRIS .convictingCentralAuthority l false) == some false
-- Art. 32(4): the person is informed of the red link unless a limitation applies.
#guard red1.map (fun l => mustInformPerson l false) == some true
#guard red1.map (fun l => mustInformPerson l true) == some false
#guard red1.map notifiesResponsibleAuthorities == some true
-- Art. 32(7): evidence on a red link to a missing-person alert goes to the SIRENE Bureau.
#guard red1.map (fun l => onEvidence l (some .missing)) == some .informSirene
#guard red1.map (fun l => onEvidence l none) == some .rectifyOrErase
#guard !mayDeriveConsequence true false && mayDeriveConsequence true true

/-! ## Access to the CIR (Arts. 20, 20a, 22) -/

-- Art. 20: a police check of a person without documents, aged 30, national measures in place.
def check1 : IdentificationQuery :=
  { circumstances := [.noDocument], age := 30, nationalMeasures := true, inPresence := true,
    data := .biometricLive }
#guard art20Permitted hypo ⟨2026, 12, 11⟩ check1
#guard !art20Permitted hypo ⟨2026, 10, 1⟩ check1
#guard !art20Permitted hypo ⟨2026, 12, 11⟩ { check1 with age := 11 }
#guard art20Permitted hypo ⟨2026, 12, 11⟩ { check1 with age := 11, bestInterestsOfChild := true }
#guard !art20Permitted hypo ⟨2026, 12, 11⟩ { check1 with circumstances := [] }
#guard !art20Permitted hypo ⟨2026, 12, 11⟩ { check1 with data := .identityProvided }
#guard art20Permitted hypo ⟨2026, 12, 11⟩ { check1 with data := .identityProvided, biometricFailed := true }
#guard art20Sources .eurodac && !art20Sources .vis && art20aSources .vis

-- Art. 22: a terrorist offence investigation, specific case and reasonable grounds.
#guard art22Permitted hypo ⟨2026, 12, 11⟩ true true .terrorist
#guard !art22Permitted hypo ⟨2026, 12, 11⟩ false true .terrorist
#guard art22Permitted hypo ⟨2026, 12, 11⟩ true true (.other true 3)
#guard !art22Permitted hypo ⟨2026, 12, 11⟩ true true (.other false 10)
#guard !art22Permitted { hypo with eurodacRecast := none } ⟨2026, 12, 11⟩ true true .terrorist
#guard art22Reply true == [.eurodac] && art22Reply false == []
-- Art. 22(2): after a Eurodac match, request full access or record the justification.
#guard art22FollowUp true true false && art22FollowUp true false true
#guard !art22FollowUp true false false && art22FollowUp false false false

/-! ## Transitional detection (Art. 65) -/

#guard euInformationSystems.filter transitionalSource == [.ees, .vis, .eurodac, .sis]
#guard transitionalColour ⟨.same, .similar, .differentOrNone⟩ == some .white
#guard transitionalColour ⟨.same, .different, .differentOrNone⟩ == some .yellow
#guard transitionalColour ⟨.different, .same, .same⟩ == none
#guard transitionalVerifier (some .refusalOfEntry) == .etiasCentralUnit
#guard transitionalVerifier (some (.other .arrest)) == .sireneOfAlertingState
#guard transitionalVerifier none == .etiasCentralUnit
-- One year from a hypothetical notification on 1 March 2026, up to three extensions.
#guard Date.ofDays (transitionLastDay ⟨2026, 3, 1⟩ 0) == ⟨2027, 3, 1⟩
#guard Date.ofDays (transitionLastDay ⟨2026, 3, 1⟩ 3) == ⟨2028, 9, 1⟩
#guard transitionLastDay ⟨2026, 3, 1⟩ 4 == transitionLastDay ⟨2026, 3, 1⟩ 3
#guard Date.ofDays (EuLaw.Migration.Interoperability.assessmentDeadline ⟨2026, 3, 1⟩ 0) == ⟨2026, 12, 1⟩
#guard l1.map (fun l => mayNotifyEndOfTransition [l]) == some false
#guard red1.map (fun l => mayNotifyEndOfTransition [l]) == some true

/-! ## Data quality, controllers, liability (Arts. 37, 40, 46) -/

#guard !mayEnterData hypo ⟨2026, 12, 11⟩ false && mayEnterData hypo ⟨2026, 10, 1⟩ false
#guard qualityEvaluationDue ⟨2026, 11, 2⟩ 0 == ⟨2027, 11, 2⟩
#guard qualityEvaluationDue ⟨2026, 11, 2⟩ 1 == ⟨2028, 11, 2⟩
#guard controller .midByEtiasCentralUnit == .borderAndCoastGuardAgency
#guard controller .cirData == .memberStateAuthority
#guard compensationDue true true false && !compensationDue true true true
#guard !componentDamageLiability true true true && componentDamageLiability true true false

/-! ## Data subject rights (Art. 48) -/

-- A request received on Friday 11 December 2026, Christmas holidays 2026 as an input.
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (contactDeadline hol ⟨2026, 12, 11⟩) == ⟨2026, 12, 18⟩
#guard Date.ofDays (replyDeadline hol ⟨2026, 12, 11⟩ false) == ⟨2027, 1, 25⟩
#guard Date.ofDays (replyDeadline hol ⟨2026, 12, 11⟩ true) == ⟨2027, 2, 9⟩
#guard Date.ofDays (checkDeadline hol ⟨2026, 12, 18⟩ false) == ⟨2027, 1, 18⟩

/-! ## Supervision, governance, costs, reporting (Arts. 51 to 54, 66, 74) -/

#guard auditIntervalOk ⟨2022, 12, 11⟩ ⟨2026, 12, 11⟩ && !auditIntervalOk ⟨2022, 12, 10⟩ ⟨2026, 12, 11⟩
#guard jointReportDue 0 == ⟨2021, 6, 12⟩ && jointReportDue 3 == ⟨2027, 6, 12⟩
#guard ProgrammeBoard.valid ⟨7, true, true, true⟩ && !ProgrammeBoard.valid ⟨8, true, true, true⟩
#guard !ProgrammeBoard.valid ⟨7, true, true, false⟩
#guard boardMeetingsOk 3 && !boardMeetingsOk 2
#guard allocationCents .euLISA + allocationCents .europol + allocationCents .cepol == 3207700000
#guard developmentReportDue 0 == ⟨2019, 12, 12⟩ && developmentReportDue 1 == ⟨2020, 6, 12⟩
#guard technicalReportDue ⟨2026, 11, 2⟩ 0 == ⟨2030, 11, 2⟩
#guard overallEvaluationDue ⟨2030, 11, 2⟩ == ⟨2031, 11, 2⟩
#guard preparationReportDue 6 == ⟨2026, 6, 12⟩
#guard nonDiscriminationExamDue ⟨2027, 6, 1⟩ == ⟨2029, 6, 1⟩
#guard accessReportDue 2026 == ⟨2027, 6, 30⟩

end EuLaw.Migration.InteroperabilityPolice.Tests
