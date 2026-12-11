import EuLawLean.Migration.Interoperability

/-!
# Regulation (EU) 2019/817 (interoperability, borders and visa): tests

Invented but realistic cases around 11 December 2026, checked with `#guard`: dates, the ESP
reply, retention, multiple-identity detection and the colour of links before and after manual
verification, the 12-hour target at the border, access to the MID and the CIR, and the
Art. 48 deadlines. Start-of-operations dates and notifications below are hypothetical inputs,
not facts.
-/

namespace EuLaw.Migration.Interoperability.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.Interoperability

/-! ## Systems, components and dates (Arts. 1, 3, 13, 18, 67, 69, 72, 73, 79) -/

#guard euInformationSystems.length == 6
#guard euInformationSystems.filter inScope == [.ees, .vis, .etias, .sis]
#guard euInformationSystems.filter cirSource == [.ees, .vis, .etias]
#guard euInformationSystems.filter sbmsSource == [.ees, .vis, .sis]
#guard entryIntoForce == ⟨2019, 6, 11⟩ && earlyArticles.length == 16
#guard delegationEnd == ⟨2024, 6, 11⟩ && delegationReportDue == ⟨2023, 9, 11⟩

-- Hypothetical start dates (not asserted as facts).
def hypo : StartDates where
  esp := some ⟨2026, 11, 2⟩
  cir := some ⟨2026, 11, 2⟩
  mid := some ⟨2027, 6, 1⟩

#guard applies hypo .cir ⟨2026, 12, 11⟩ && !applies hypo .mid ⟨2026, 12, 11⟩
#guard !applies {} .esp ⟨2026, 12, 11⟩
-- Art. 72: start date within 30 days of adoption.
#guard startDateWithinLimit ⟨2026, 10, 1⟩ ⟨2026, 10, 31⟩
#guard !startDateWithinLimit ⟨2026, 10, 1⟩ ⟨2026, 11, 1⟩
#guard !startDateWithinLimit ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩
-- Art. 72(4): the MID cannot start without the ETIAS Central Unit's notification.
#guard !(MidStartConditions.met ⟨true, true, true, false, true⟩)
#guard MidStartConditions.met ⟨true, true, true, true, true⟩
-- Art. 67: ESP optional for two years from 2 November 2026, extension capped at one year.
#guard Date.ofDays (espTransitionLastDay ⟨2026, 11, 2⟩ 0) == ⟨2028, 11, 2⟩
#guard Date.ofDays (espTransitionLastDay ⟨2026, 11, 2⟩ 12) == ⟨2029, 11, 2⟩
#guard espTransitionLastDay ⟨2026, 11, 2⟩ 18 == espTransitionLastDay ⟨2026, 11, 2⟩ 12
#guard espExtensionValid 12 && !espExtensionValid 13
#guard !espObligatory hypo 0 false ⟨2028, 11, 2⟩ && espObligatory hypo 0 false ⟨2028, 11, 3⟩
-- Art. 11(3): a technical failure suspends the obligation.
#guard !espObligatory hypo 0 true ⟨2028, 11, 3⟩
-- Art. 69: one year from a hypothetical notification on 1 March 2026, up to three extensions.
#guard Date.ofDays (midTransitionLastDay ⟨2026, 3, 1⟩ 0) == ⟨2027, 3, 1⟩
#guard Date.ofDays (midTransitionLastDay ⟨2026, 3, 1⟩ 3) == ⟨2028, 9, 1⟩
#guard midTransitionLastDay ⟨2026, 3, 1⟩ 5 == midTransitionLastDay ⟨2026, 3, 1⟩ 3
#guard midExtensionsValid 3 && !midExtensionsValid 4
#guard Date.ofDays (assessmentDeadline ⟨2026, 3, 1⟩ 0) == ⟨2026, 12, 1⟩

/-! ## Logs (Arts. 10, 16, 24, 36) -/

#guard logMayBeKept ⟨2025, 12, 10⟩ ⟨2026, 12, 10⟩ false
#guard !logMayBeKept ⟨2025, 12, 10⟩ ⟨2026, 12, 11⟩ false
#guard logMayBeKept ⟨2025, 12, 10⟩ ⟨2026, 12, 11⟩ true
-- Art. 24(4): verification every six months at most.
#guard verificationIntervalOk ⟨2026, 6, 11⟩ ⟨2026, 12, 11⟩
#guard !verificationIntervalOk ⟨2026, 6, 10⟩ ⟨2026, 12, 11⟩

/-! ## ESP reply (Art. 9(4)) -/

-- A border guard with access to EES, VIS and SIS; the person is in VIS, ETIAS and SIS.
def borderGuard : AccessRights := fun s => s == .ees || s == .vis || s == .sis
def personHeld : InfoSystem → Bool := fun s => s == .vis || s == .etias || s == .sis

#guard espReply borderGuard personHeld == [.vis, .sis]

/-! ## Retention (Arts. 15, 19, 23, 35) -/

def onlyVIS : Storage := fun s => s == .vis
def visAndEES : Storage := fun s => s == .vis || s == .ees

#guard cirFileRetained onlyVIS && !cirFileRetained (fun s => s == .sis)
#guard midRetained visAndEES [.vis, .ees] && !midRetained onlyVIS [.vis, .ees]
#guard sbmsTemplateRetained visAndEES .ees && !sbmsTemplateRetained visAndEES .etias
#guard mergesIndividualFiles true .ees .vis && !mergesIndividualFiles true .ees .sis
#guard !mergesIndividualFiles false .ees .vis

/-! ## Detection and colours (Arts. 27 to 33) -/

#guard Trigger.eesFile.usesSBMS && !Trigger.etiasApplication.usesSBMS
#guard !detectionRuns {} .eesFile ⟨2026, 12, 11⟩
#guard detectionRuns hypo .eesFile ⟨2027, 6, 2⟩ && !detectionRuns hypo .visApplication ⟨2027, 5, 31⟩

-- A traveller enrolled in the EES whose fingerprints match a VIS file under another name.
def aliasCase : Comparison := ⟨.same, .different, .differentOrNone⟩
-- Transliteration: same fingerprints, similar names (Art. 28(3) prevails over Art. 30(1)(a)).
def transliteration : Comparison := ⟨.same, .similar, .same⟩
-- ETIAS application: same passport, different name, no biometric data in ETIAS.
def etiasCase : Comparison := ⟨.absent, .different, .same⟩
-- Namesakes: same identity data, different fingerprints, different passports.
def namesakes : Comparison := ⟨.different, .same, .differentOrNone⟩
-- Nothing in common: no match.
def strangers : Comparison := ⟨.different, .different, .differentOrNone⟩

#guard automatedColour aliasCase == some .yellow
#guard automatedColour transliteration == some .white
#guard automatedColour etiasCase == some .yellow
#guard automatedColour namesakes == some .yellow
#guard automatedColour strangers == none
#guard art30 transliteration && art33auto transliteration

-- Art. 29: responsible authorities.
#guard responsibleAuthority .eesFile none == .eesAuthority
#guard responsibleAuthority .etiasApplication none == .etiasUnits
#guard responsibleAuthority .visApplication (some .missing) == .sireneOfAlertingState
#guard responsibleAuthority .sisAlert (some .other) == .sireneOfTriggeringState

-- The alias link, created at 08:15 on 11 December 2026 at the border.
def t0 : Nat := GDPR.Breach.minuteOf ⟨2026, 12, 11⟩ 8 15
def aliasLink : Link where
  comparison := aliasCase
  sysA := .ees
  sysB := .vis
  colour := .yellow
  sin := 4711
  responsible := .eesAuthority
  createdAt := t0

#guard createLink aliasCase .ees .vis 4711 .eesAuthority t0 == some aliasLink
#guard createLink aliasCase .ees .ees 4711 .eesAuthority t0 == none
#guard createLink strangers .ees .vis 1 .eesAuthority t0 == none

-- Art. 29(4): the 12-hour target ends at 21:00 (hours counted from 09:00).
#guard borderVerificationOk t0 (GDPR.Breach.minuteOf ⟨2026, 12, 11⟩ 20 59) false
#guard !borderVerificationOk t0 (GDPR.Breach.minuteOf ⟨2026, 12, 11⟩ 21 0) false
#guard borderVerificationOk t0 (GDPR.Breach.minuteOf ⟨2026, 12, 12⟩ 9 0) true
#guard eesVerificationProper true true && !eesVerificationProper false true

-- Verification: same person, unjustified (Art. 32(1)(a)): red.
def t1 : Nat := GDPR.Breach.minuteOf ⟨2026, 12, 11⟩ 10 0
def aliasRed : Option Link := manualVerify aliasLink .samePersonUnjustified t1

#guard aliasRed.map (·.colour) == some .red
#guard aliasRed.map (·.verified) == some true
-- Same person, justified (Art. 33(1)(d)): white, and the person is informed.
#guard (manualVerify aliasLink .samePersonJustified t1).map (fun l => mustInformPerson l false) ==
  some true
-- Two different persons with the same fingerprints: the text gives no colour.
#guard manualVerify aliasLink .differentPersons t1 == none
-- A non-yellow link is not changed by verification.
#guard manualVerify { aliasLink with colour := .white } .samePersonUnjustified t1 ==
  some { aliasLink with colour := .white }

-- ETIAS: different persons (Art. 31(1)(c)) green; same person unjustified (Art. 32(1)(d)) red.
#guard verifiedColour etiasCase .differentPersons == some .green
#guard verifiedColour etiasCase .samePersonUnjustified == some .red
#guard verifiedColour etiasCase .samePersonJustified == none
-- Namesakes: green, or red if unjustified (Art. 32(1)(c)).
#guard verifiedColour namesakes .differentPersons == some .green
#guard verifiedColour namesakes .differentPersonsUnjustified == some .red

-- Arts. 31 to 33: of the 28 (yellow comparison, finding) pairs, the text gives no colour to 14.
def allComparisons : List Comparison :=
  [Bio.same, .different, .absent].flatMap fun b => [Ident.same, .similar, .different].flatMap
    fun i => [TravelDoc.same, .differentOrNone].map fun t => ⟨b, i, t⟩
def yellowComparisons : List Comparison :=
  allComparisons.filter (fun c => automatedColour c == some .yellow)
def allFindings : List Finding :=
  [.samePersonJustified, .samePersonUnjustified, .differentPersons, .differentPersonsUnjustified]
#guard yellowComparisons.length == 7
#guard (yellowComparisons.flatMap fun c => allFindings.filter fun f => verifiedColour c f == none).length == 14

-- Art. 69(6): notification only once no link is yellow.
#guard !mayNotifyEndOfTransition [aliasLink]
#guard mayNotifyEndOfTransition ([aliasLink].filterMap (manualVerify · .samePersonUnjustified t1))

/-! ## Access and consequences (Arts. 21, 26, 31 to 33) -/

def visaOffice : AccessRights := fun s => s == .vis

#guard aliasRed.map (fun l => mayAccess visaOffice .visaAuthority l false) == some true
#guard mayAccess visaOffice .eesAuthority aliasLink false
#guard !mayAccess visaOffice .visaAuthority aliasLink false
#guard whiteAccess borderGuard .ees .vis && !whiteAccess visaOffice .ees .vis
#guard !greenAccess borderGuard .ees .vis false && greenAccess borderGuard .ees .vis true
#guard !mayDeriveConsequence true false && mayDeriveConsequence true true
#guard aliasRed.map (fun l => mustInformPerson l true) == some false
#guard infoItems.length == 3
#guard aliasRed.map (fun l => onEvidence l (some .arrest)) == some .informSirene
#guard aliasRed.map (fun l => onEvidence l none) == some .rectifyOrErase

/-! ## CIR access (Arts. 20, 20a, 22) -/

def roadsideCheck : IdentificationQuery where
  circumstances := [.noDocument]
  age := 34
  nationalMeasures := true
  inPresence := true
  data := .biometricLive

#guard art20Permitted roadsideCheck
#guard !art20Permitted { roadsideCheck with circumstances := [] }
#guard !art20Permitted { roadsideCheck with age := 11 }
#guard art20Permitted { roadsideCheck with age := 11, bestInterestsOfChild := true }
#guard !art20Permitted { roadsideCheck with data := .identityProvided }
#guard art20Permitted { roadsideCheck with data := .identityProvided, biometricFailed := true }
#guard !art20Permitted { roadsideCheck with nationalMeasures := false }
#guard art20DisasterPermitted true true true && !art20DisasterPermitted true false true
#guard art20aPermitted true true true && !art20aPermitted true true false

#guard Offence.terrorist.qualifies && (Offence.other true 3).qualifies
#guard !(Offence.other true 2).qualifies && !(Offence.other false 10).qualifies
#guard art22Permitted hypo ⟨2026, 12, 11⟩ true true (.other true 5)
#guard !art22Permitted {} ⟨2026, 12, 11⟩ true true .terrorist
#guard !art22Permitted hypo ⟨2026, 12, 11⟩ true false .terrorist
#guard art22Reply personHeld == [.vis, .etias]
#guard art22FollowUpOk [.vis] [.vis] false && !art22FollowUpOk [.vis] [.ees] false
#guard art22FollowUpOk [.vis] [] true && art22FollowUpOk [] [] false

/-! ## Art. 48 deadlines -/

def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

-- Request received on Tuesday 1 December 2026.
#guard Date.ofDays (replyDeadline hol ⟨2026, 12, 1⟩ false) == ⟨2027, 1, 15⟩
-- 60 days end on Saturday 30 January 2027: moved to Monday 1 February.
#guard Date.ofDays (replyDeadline hol ⟨2026, 12, 1⟩ true) == ⟨2027, 2, 1⟩
#guard extensionNoticeOnTime hol ⟨2026, 12, 1⟩ ⟨2027, 1, 15⟩
#guard !extensionNoticeOnTime hol ⟨2026, 12, 1⟩ ⟨2027, 1, 16⟩
#guard Date.ofDays (contactDeadline hol ⟨2026, 12, 1⟩) == ⟨2026, 12, 8⟩
#guard Date.ofDays (checkDeadline hol ⟨2026, 12, 8⟩ false) == ⟨2027, 1, 7⟩
#guard Date.ofDays (checkDeadline hol ⟨2026, 12, 8⟩ true) == ⟨2027, 1, 22⟩
#guard art48Rights.length == 4
#guard rectifier .etiasCentralUnit == .requestedMemberState
#guard rectifier .memberState == .responsibleMemberState

end EuLaw.Migration.Interoperability.Tests
