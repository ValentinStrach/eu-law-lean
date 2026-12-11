import EuLawLean.Migration.AsylumMigrationManagement

/-!
# Regulation (EU) 2024/1351 (asylum and migration management): tests

Invented but realistic applicants registered after 12 June 2026, checked with `#guard`: dates of
application, the hierarchy of criteria, take charge and take back time limits under Regulation
1182/71, transfer time limits, cessation, and the solidarity figures. GDP figures and pledges
below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.AsylumMigrationManagement.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Migration.AsylumMigrationManagement

/-! ## Dates (Arts. 83 to 85) -/

#guard entryIntoForce == ⟨2024, 6, 11⟩
#guard appliesFrom { art := 12 } == ⟨2024, 6, 11⟩ && appliesFrom { art := 57 } == ⟨2024, 6, 11⟩
#guard appliesFrom { art := 33, para := some 1 } == ⟨2026, 6, 12⟩
#guard appliesFrom ⟨46, some 1, some 5⟩ == ⟨2024, 6, 11⟩ && appliesFrom ⟨46, some 1, some 1⟩ == ⟨2026, 6, 12⟩
#guard appliesFrom { art := 25, para := some 6 } == ⟨2024, 6, 11⟩ && appliesFrom { art := 25, para := some 2 } == ⟨2026, 6, 12⟩
#guard appliesFrom { art := 84, para := some 3 } == ⟨2024, 6, 11⟩
-- Art. 84(2): an application registered on 11 June 2026 still follows Dublin III.
#guard regime ⟨2026, 6, 11⟩ == .dublinIII && regime ⟨2026, 6, 12⟩ == .ammr

/-! ## Hierarchy of criteria (Arts. 16, 24 to 33) -/

-- A Syrian applicant registered in Germany on 1 September 2026 after crossing into Greece.
def entrant : Facts :=
  { registeredIn := .germany, registered := ⟨2026, 9, 1⟩,
    irregularEntry := some (.greece, ⟨2025, 3, 10⟩) }

#guard determine entrant == ⟨.greece, .entry⟩
-- Art. 33(1): a crossing on 15 December 2024 is more than 20 months before: Art. 16(2).
#guard determine { entrant with irregularEntry := some (.greece, ⟨2024, 12, 15⟩) } == ⟨.germany, .firstRegistration⟩
-- Exactly 20 months (1 January 2025 to 1 September 2026) still counts.
#guard determine { entrant with irregularEntry := some (.greece, ⟨2025, 1, 1⟩) } == ⟨.greece, .entry⟩

-- An expired French short-stay visa (less than 18 months) prevails over entry (Art. 29(4)).
def frenchVisa : Document :=
  { issuer := .france, kind := .visa .shortStay, validFrom := ⟨2026, 6, 1⟩, validUntil := ⟨2026, 7, 15⟩ }

def visaHolder : Facts := { entrant with documents := [frenchVisa] }

#guard determine visaHolder == ⟨.france, .document⟩
-- Art. 26: a spouse recognised as a refugee in Sweden, with written desire, prevails.
#guard determine { visaHolder with familyResident := some .sweden, writtenDesire := true } == ⟨.sweden, .familyResident⟩
-- Without the written desire, Art. 26 does not apply.
#guard determine { visaHolder with familyResident := some .sweden } == ⟨.france, .document⟩
-- Art. 27: a spouse awaiting a first decision in Belgium.
#guard determine { visaHolder with familyApplicant := some .belgium, writtenDesire := true } == ⟨.belgium, .familyApplicant⟩
-- Art. 29(2): a visa issued by Italy on behalf of Austria.
#guard determine { entrant with documents := [{ frenchVisa with issuer := .italy, representedState := some .austria }] } == ⟨.austria, .document⟩
-- Art. 29(5): fraud established after issue: the visa is disregarded.
#guard determine { entrant with documents := [{ frenchVisa with fraudAfterIssue := true }] } == ⟨.greece, .entry⟩
-- Art. 29(4): a visa that expired exactly 18 months before no longer counts.
#guard determine { entrant with documents := [{ frenchVisa with validFrom := ⟨2025, 1, 1⟩, validUntil := ⟨2025, 3, 1⟩ }] } == ⟨.greece, .entry⟩
-- A visa revoked on 1 March 2025 although valid until 2027 does not count either.
#guard determine { entrant with documents := [{ frenchVisa with validFrom := ⟨2025, 1, 1⟩, validUntil := ⟨2027, 1, 1⟩, endedOn := some ⟨2025, 3, 1⟩ }] } == ⟨.greece, .entry⟩

-- Art. 29(3)(a): a Spanish residence document that expired on 2 September 2023 (less than three
-- years) prevails over the French visa.
def spanishPermit : Document :=
  { issuer := .spain, kind := .residence, validFrom := ⟨2022, 9, 2⟩, validUntil := ⟨2023, 9, 2⟩ }

#guard determine { visaHolder with documents := [frenchVisa, spanishPermit] } == ⟨.spain, .document⟩
#guard determine { visaHolder with documents := [frenchVisa, { spanishPermit with validUntil := ⟨2023, 8, 31⟩ }] } == ⟨.france, .document⟩
-- Art. 29(3)(b): two short-stay visas: the latest expiry wins.
def italianVisa : Document :=
  { issuer := .italy, kind := .visa .shortStay, validFrom := ⟨2026, 5, 1⟩, validUntil := ⟨2026, 8, 1⟩ }

#guard determine { entrant with documents := [italianVisa, frenchVisa] } == ⟨.italy, .document⟩
#guard determine { entrant with documents := [{ italianVisa with validUntil := ⟨2026, 7, 1⟩ }, frenchVisa] } == ⟨.france, .document⟩
-- Art. 29(3)(c): a one-year Polish long-stay visa beats the short-stay visas.
def polishVisa : Document :=
  { issuer := .poland, kind := .visa .longStay, validFrom := ⟨2025, 1, 1⟩, validUntil := ⟨2025, 12, 31⟩ }

#guard determine { entrant with documents := [italianVisa, frenchVisa, polishVisa] } == ⟨.poland, .document⟩

-- Art. 30: a Dutch master's degree issued in 2021 (less than six years before).
def dutchDegree : Diploma := { state := .netherlands, issued := ⟨2021, 7, 1⟩, studyMonths := 24 }

#guard determine { entrant with diplomas := [dutchDegree] } == ⟨.netherlands, .diploma⟩
#guard determine { entrant with diplomas := [{ dutchDegree with distanceLearning := true }] } == ⟨.greece, .entry⟩
-- Exactly six years after issue: no longer "less than six years".
#guard determine { entrant with diplomas := [{ dutchDegree with issued := ⟨2020, 9, 1⟩ }] } == ⟨.greece, .entry⟩
-- Art. 30(2): the longer study prevails.
#guard determine { entrant with diplomas := [dutchDegree, { state := .ireland, issued := ⟨2024, 6, 1⟩, studyMonths := 12 }] } == ⟨.netherlands, .diploma⟩

-- Art. 31: a Colombian national entering visa-free through Spain and applying in Germany.
def colombian : Facts := { registeredIn := .germany, registered := ⟨2026, 9, 1⟩, visaWaivedEntry := some .spain }

#guard determine colombian == ⟨.spain, .visaWaived⟩
#guard determine { colombian with registrationStateWaivesVisa := true } == ⟨.germany, .visaWaived⟩
-- Art. 32: application in the transit area of Schiphol.
#guard determine { registeredIn := .netherlands, registered := ⟨2026, 9, 1⟩, airportTransitArea := true } == ⟨.netherlands, .transitArea⟩

-- Art. 33(2): disembarkation in Italy on 20 January 2026 (12 months).
def rescued : Facts :=
  { registeredIn := .germany, registered := ⟨2026, 9, 1⟩, disembarkation := some (.italy, ⟨2026, 1, 20⟩) }

#guard determine rescued == ⟨.italy, .entry⟩
#guard determine { rescued with disembarkation := some (.italy, ⟨2025, 8, 1⟩) } == ⟨.germany, .firstRegistration⟩
-- Art. 33(3): relocated from Greece to Portugal after the crossing.
#guard determine { entrant with relocatedTo := some .portugal } == ⟨.portugal, .entry⟩
-- Art. 16(4): a security threat makes Germany responsible, whatever the family links.
#guard determine { visaHolder with securityThreat := true, familyResident := some .sweden, writtenDesire := true } == ⟨.germany, .securityThreat⟩

/-! ## Unaccompanied minors (Art. 25) -/

def minor : Facts := { entrant with unaccompaniedMinor := true }

#guard determine { minor with minor := { family := [.sweden] } } == ⟨.sweden, .unaccompaniedMinor⟩
-- Art. 25(1): only Art. 25 applies, so the Greek entry is irrelevant (Art. 25(5)).
#guard determine minor == ⟨.germany, .unaccompaniedMinor⟩
#guard determine { minor with minor := { relatives := [.belgium] } } == ⟨.belgium, .unaccompaniedMinor⟩
#guard determine { minor with minor := { family := [.austria], relatives := [.belgium] } } == ⟨.austria, .unaccompaniedMinor⟩
#guard determine { minor with minor := { family := [.sweden, .finland], bestInterestsChoice := some .finland } } == ⟨.finland, .unaccompaniedMinor⟩
#guard determine { minor with minor := { firstRegistrationInBestInterests := false } } == ⟨.germany, .firstRegistration⟩

/-! ## Family procedure, dependent persons, place of application (Arts. 17, 28, 34) -/

def father : FamilyMember := { birth := ⟨1980, 4, 2⟩, indicated := .italy }
def mother : FamilyMember := { birth := ⟨1985, 6, 9⟩, indicated := .italy }
def son : FamilyMember := { birth := ⟨2008, 1, 15⟩, indicated := .france }

#guard art28 [son, father, mother] == some .italy
-- Art. 28(b): one each: the oldest (the father) decides.
#guard art28 [{ mother with indicated := .france }, father] == some .italy
#guard art28 [son, { father with indicated := .spain }] == some .spain

def dependency : Dependency :=
  { ground := true, relativeState := .austria, tiesBeforeArrival := true, ableToCare := true, writtenDesire := true }

#guard art34 .germany dependency == some .austria
#guard art34 .germany { dependency with cannotTravel := true } == some .germany
#guard art34 .germany { dependency with writtenDesire := false } == none

#guard applicationPlace .greece .germany none false == .greece
#guard applicationPlace .greece .germany (some .france) false == .france
#guard applicationPlace .greece .germany none true == .germany
#guard isMinor 17 && !isMinor 18

/-! ## Take charge (Arts. 35, 39, 40, 45) -/

-- Registered Tuesday 1 September 2026: two months end on Sunday 1 November, so Monday 2 November.
#guard Date.ofDays (takeChargeRequestDeadline [] ⟨2026, 9, 1⟩ none none) == ⟨2026, 11, 2⟩
-- Eurodac hit on Thursday 10 September: one month ends Saturday 10 October, so Monday 12 October.
#guard Date.ofDays (takeChargeRequestDeadline [] ⟨2026, 9, 1⟩ (some ⟨2026, 9, 10⟩) none) == ⟨2026, 10, 12⟩
-- Art. 45(1): detained at registration: two weeks; detained on 1 October: one week from then.
#guard Date.ofDays (takeChargeRequestDeadline [] ⟨2026, 9, 1⟩ none (some ⟨2026, 9, 1⟩)) == ⟨2026, 9, 15⟩
#guard Date.ofDays (takeChargeRequestDeadline [] ⟨2026, 9, 1⟩ none (some ⟨2026, 10, 1⟩)) == ⟨2026, 10, 8⟩

def request : TakeCharge := { registered := ⟨2026, 9, 1⟩, requestSent := ⟨2026, 10, 15⟩ }

-- Art. 40(8): silence: accepted at the end of the month (Sunday 15 November, so Monday 16).
#guard takeChargeOutcome [] request == .accepted (Date.toDays ⟨2026, 11, 16⟩)
#guard takeChargeOutcome [] { request with reply := some (⟨2026, 11, 10⟩, true) } == .refused
#guard takeChargeOutcome [] { request with reply := some (⟨2026, 11, 20⟩, true) } == .accepted (Date.toDays ⟨2026, 11, 16⟩)
#guard takeChargeOutcome [] { request with reply := some (⟨2026, 10, 20⟩, false) } == .accepted (Date.toDays ⟨2026, 10, 20⟩)
-- Art. 39(1): a request on 3 November is late; not for an unaccompanied minor.
#guard takeChargeOutcome [] { request with requestSent := ⟨2026, 11, 3⟩ } == .lapsed
#guard takeChargeOutcome [] { request with requestSent := ⟨2026, 11, 3⟩, unaccompaniedMinor := true } != .lapsed
-- Arts. 40(2), 40(7) and 45(2): two weeks after a hit or for an urgent request, one week if detained.
#guard Date.ofDays (replyDeadline [] ⟨2026, 10, 15⟩ .hit) == ⟨2026, 10, 29⟩
#guard Date.ofDays (replyDeadline [] ⟨2026, 10, 15⟩ .urgent) == ⟨2026, 10, 29⟩
#guard Date.ofDays (replyDeadline [] ⟨2026, 10, 15⟩ .detained) == ⟨2026, 10, 22⟩
#guard urgentPeriodValid 7 && !urgentPeriodValid 5
-- Public holidays: a request received on 25 November 2025 runs to Monday 29 December 2025.
#guard Date.ofDays (replyDeadline [] ⟨2025, 11, 25⟩ .ordinary) == ⟨2025, 12, 25⟩
#guard Date.ofDays (replyDeadline christmas2025 ⟨2025, 11, 25⟩ .ordinary) == ⟨2025, 12, 29⟩
-- Art. 35(2): humanitarian request received on 15 October 2026: two months.
#guard Date.ofDays (humanitarianReplyDeadline [] ⟨2026, 10, 15⟩) == ⟨2026, 12, 15⟩

/-! ## Take back (Art. 41) -/

def takeBack : TakeBack := { hit := ⟨2026, 9, 1⟩, notified := ⟨2026, 10, 30⟩ }

-- Notified six weeks after the hit, still binding (Art. 41(1)); silence is confirmation (41(4)).
#guard Date.ofDays (takeBackNotificationDeadline [] ⟨2026, 9, 1⟩) == ⟨2026, 9, 15⟩
#guard takeBackConfirmed [] takeBack
#guard !takeBackConfirmed [] { takeBack with rebuttal := some ⟨2026, 11, 5⟩ }
#guard takeBackConfirmed [] { takeBack with rebuttal := some ⟨2026, 11, 20⟩ }

/-! ## Transfer decision, remedies, detention, transfers (Arts. 42 to 46) -/

#guard Date.ofDays (transferDecisionDeadline [] ⟨2026, 11, 16⟩) == ⟨2026, 11, 30⟩
#guard remedyPeriodValid 14 && !remedyPeriodValid 5 && !remedyPeriodValid 30
#guard Date.ofDays (suspensionDecisionDeadline [] ⟨2026, 12, 1⟩) == ⟨2027, 1, 1⟩
#guard Date.ofDays (suspensionDecisionDeadline christmas2025 ⟨2025, 12, 1⟩) == ⟨2026, 1, 2⟩
#guard detentionPermitted true false true true true && !detentionPermitted false false true true true
-- Art. 45(3) and (4): five weeks from acceptance on 16 November 2026.
#guard Date.ofDays (detainedTransferDeadline [] ⟨2026, 11, 16⟩) == ⟨2026, 12, 21⟩
#guard mustRelease [] ⟨2026, 11, 16⟩ ⟨2026, 12, 22⟩ false && !mustRelease [] ⟨2026, 11, 16⟩ ⟨2026, 12, 21⟩ false

def transfer : Transfer := { start := ⟨2026, 11, 16⟩ }

-- Six months end on Sunday 16 May 2027, so Monday 17 May.
#guard Date.ofDays (transferEnd [] transfer) == ⟨2027, 5, 17⟩
#guard Date.ofDays (transferEnd [] { transfer with imprisoned := true }) == ⟨2027, 11, 16⟩
-- Absconding notified on 1 February 2027: three years from then.
#guard Date.ofDays (transferEnd [] { transfer with abscondingInformed := some ⟨2027, 2, 1⟩ }) == ⟨2030, 2, 1⟩
-- Art. 46(2), second subparagraph: found again on 1 April 2027, six weeks left: three months.
#guard Date.ofDays (transferEnd [] { transfer with availableAgain := some ⟨2027, 4, 1⟩ }) == ⟨2027, 7, 1⟩
#guard Date.ofDays (transferEnd [] { transfer with availableAgain := some ⟨2027, 1, 10⟩ }) == ⟨2027, 5, 17⟩
#guard Date.ofDays (transferEnd [] { transfer with abscondingInformed := some ⟨2027, 2, 1⟩, availableAgain := some ⟨2027, 4, 1⟩ }) == ⟨2030, 2, 1⟩
-- Arts. 37(1) and 46(2): responsibility shifts to the transferring State.
#guard responsibilityShifts [] transfer none ⟨2027, 5, 18⟩ && !responsibilityShifts [] transfer none ⟨2027, 5, 17⟩
#guard !responsibilityShifts [] transfer (some ⟨2027, 5, 17⟩) ⟨2027, 12, 1⟩

/-! ## Cessation (Art. 37) -/

#guard art37NewResponsible .germany .residenceDocument == .germany
#guard borderObligationsCeased ⟨2026, 7, 1⟩ ⟨2027, 10, 2⟩ false && !borderObligationsCeased ⟨2026, 7, 1⟩ ⟨2027, 10, 1⟩ false
#guard !borderObligationsCeased ⟨2026, 7, 1⟩ ⟨2027, 10, 2⟩ true
#guard absenceCessation ⟨2026, 7, 1⟩ ⟨2027, 4, 1⟩ false && !absenceCessation ⟨2026, 7, 1⟩ ⟨2027, 3, 31⟩ false
#guard !absenceCessation ⟨2026, 7, 1⟩ ⟨2027, 4, 1⟩ true

/-! ## Solidarity (Arts. 12, 56, 57, 63, 66, Annex I) -/

#guard meetsMinimum 30000 60000000000 && !meetsMinimum 29999 60000000000
#guard ratioMaintained 45000 90000000000 && !ratioMaintained 30000 70000000000
#guard proposalDeadline 2026 == ⟨2026, 10, 15⟩ && councilActDeadline 2026 == ⟨2026, 12, 31⟩
#guard convertedMeasure .alternative false == .financial && convertedMeasure .alternative true == .alternative

-- A toy Union of two States: population 80 and 20, GDP 90 and 10.
def toyPop : MemberState → Nat
  | .germany => 80
  | .malta => 20
  | _ => 0

def toyGdp : MemberState → Nat
  | .germany => 90
  | .malta => 10
  | _ => 0

#guard referenceKeyBp toyPop toyGdp [.germany, .malta] .germany == 8500
#guard fairShare toyPop toyGdp [.germany, .malta] 30000 .germany == 25500
#guard fairShare toyPop toyGdp [.germany, .malta] 30000 .malta == 4500
-- With the 2026 Council population figures and a hypothetical GDP proportional to population.
#guard fairShare population2026 population2026 allStates 30000 .germany == 5540
#guard fairShare population2026 population2026 allStates 30000 .malta == 38

-- Art. 63: offsets.
#guard offsetsAvailable 15000 30000 && !offsetsAvailable 14999 30000
#guard offsetsOffered 300 600 && !offsetsOffered 299 600
#guard mandatoryOffsets 25000 30000 && mandatoryOffsets 35000 70000 && !mandatoryOffsets 45000 70000
#guard offsetCeiling 70000 == 42000 && offsetCeiling 40000 == 30000
#guard offsetObligation 900 600 == 600
#guard offsetEligible .entry false false false false false
#guard !offsetEligible .entry true false false false false && !offsetEligible .familyApplicant false false false false false

/-! ## Relocation (Art. 67) -/

#guard Date.ofDays (relocationConfirmationDeadline [] ⟨2026, 10, 15⟩ false) == ⟨2026, 10, 22⟩
#guard Date.ofDays (relocationConfirmationDeadline [] ⟨2026, 10, 15⟩ true) == ⟨2026, 10, 29⟩
#guard Date.ofDays (relocationDecisionDeadline [] ⟨2026, 10, 22⟩) == ⟨2026, 10, 29⟩
#guard Date.ofDays (relocationNoticeLatest ⟨2026, 11, 20⟩ true) == ⟨2026, 11, 13⟩
#guard Date.ofDays (relocationNoticeLatest ⟨2026, 11, 20⟩ false) == ⟨2026, 11, 18⟩
#guard Date.ofDays (relocationTransferDeadline [] ⟨2026, 10, 22⟩) == ⟨2026, 11, 19⟩

end EuLaw.Migration.AsylumMigrationManagement.Tests
