import EuLawLean.CriminalProcedure.SISPolice

/-!
# Regulation (EU) 2018/1862: tests

Worked cases for `SISPolice.lean`. The cases are invented and typical of SIS practice: a European
Arrest Warrant alert, a child at risk of parental abduction, a stolen car, an information alert
proposed by Europol, and the review and deletion of alerts.
-/

namespace EuLaw.CriminalProcedure.SISPoliceTests

open EuLaw.Time EuLaw.CriminalProcedure.SISPolice

/-! ## Dates (Art. 79) -/

-- Art. 79(1): published 7 December 2018, in force 27 December 2018.
#guard entryIntoForce == ⟨2018, 12, 27⟩
-- Art. 79(5): early provisions from entry into force, the rest from 7 March 2023.
#guard applies .fromEntryIntoForce ⟨2019, 1, 1⟩
#guard !applies .rest ⟨2023, 3, 6⟩
#guard applies .rest ⟨2023, 3, 7⟩
#guard applies .art77Points7And8 ⟨2019, 12, 28⟩
#guard !applies .art77Point6 ⟨2020, 12, 27⟩
-- Art. 79(7): no information alert before the Commission decision.
#guard !informationAlertsAvailable none ⟨2026, 12, 11⟩
#guard informationAlertsAvailable (some ⟨2025, 1, 1⟩) ⟨2026, 12, 11⟩
#guard !informationAlertsAvailable (some ⟨2025, 1, 1⟩) ⟨2024, 12, 31⟩

/-! ## Arrest: a European Arrest Warrant for fraud (Arts. 24 to 31) -/

-- Art. 24(2): every Member State is notified of the new alert; it can be flagged.
#guard autoNotified .arrest
#guard flaggable .arrest
#guard !flaggable .judicialProcedure
#guard !flaggable .seizure
-- Art. 25(1): after a refusal on a ground for non-execution, a flag must be requested.
#guard mustRequestFlag .refused true
#guard !mustRequestFlag .released true
#guard mayRequestFlag .obviousRefusal
-- Art. 30: once flagged, the alert leads to communication of whereabouts.
#guard arrestAction .surrender true true == .communicateWhereabouts
#guard arrestAction .surrender false false == .arrest
#guard arrestAction .extradition false false == .communicateWhereabouts
#guard arrestAction .extradition false true == .arrest
-- Art. 31: European Arrest Warrant effect where the Framework Decision applies.
#guard legalEffect true true == .europeanArrestWarrant
#guard legalEffect false true == .provisionalArrestRequest
-- Art. 23(4): the unflagged arrest alert is executed first.
#guard priorityAlert [.checks, .arrest] false == some .arrest
#guard priorityAlert [.checks, .arrest] true == none

-- Art. 26(4): 48 hours plus one extension of 48 hours (5760 minutes).
def operation : Unavailability := ⟨true, true, true, 1, true, 5000⟩
#guard operation.lawful
#guard !({ operation with operationallyNecessary := false }).lawful
#guard !({ operation with minutes := 5761 }).lawful
#guard !({ operation with judicialAuthorisation := false }).lawful

/-! ## Data and biometrics (Arts. 20, 22, 42) -/

def arrestEntry : PersonEntry :=
  ⟨.arrest, [.surname, .forename, .dateOfBirth, .reason, .action, .photograph], false, false, false⟩
#guard arrestEntry.valid
-- Art. 22(1): the surname is part of the minimum set.
#guard !({ arrestEntry with data := [.dateOfBirth, .reason, .action] }).valid
-- Art. 42(3): no DNA profile in an arrest alert.
#guard !({ arrestEntry with data := arrestEntry.data ++ [DataItem.dnaProfile] }).valid
-- Art. 42(3): DNA for a missing person needing protection, with no usable photograph.
def missingDna : PersonEntry :=
  ⟨.missing .protectionOwn, [.surname, .dateOfBirth, .reason, .action, .dnaProfile, .caseType],
   false, true, true⟩
#guard missingDna.valid
#guard !({ missingDna with otherBiometricsUnsuitable := false }).valid
#guard !({ missingDna with alert := .missing .noProtection }).valid
-- Art. 20(3)(r): case type only for Art. 32 alerts.
#guard !({ arrestEntry with data := arrestEntry.data ++ [DataItem.caseType] }).valid
-- Art. 40: only dactyloscopic data.
def latentPrint : PersonEntry := ⟨.unknownWanted, [.dactyloscopic], false, false, false⟩
#guard latentPrint.valid
#guard !({ latentPrint with data := [.dactyloscopic, .surname] }).valid
-- Art. 42(2).
#guard fingerprintSetValid 10 10 2
#guard !fingerprintSetValid 11 0 0
#guard !fingerprintSetValid 0 0 3
#guard !fingerprintSetValid 0 0 0

/-! ## A child at risk of parental abduction (Arts. 32, 33, 53, 55) -/

-- Art. 32(7): child born 15 June 2010, majority at 18, notice on 15 February 2028.
#guard majorityNotice ⟨2010, 6, 15⟩ 18 == ⟨2028, 2, 15⟩
-- Art. 33(3): located at 10:00 (minute 600), decision by 22:00 (minute 1320).
#guard childDecisionDeadline 600 == 1320
#guard consultationRequired .childAbduction
#guard !consultationRequired .noProtection
-- Art. 33(4): an adult's new address is not given to the relative without consent.
#guard !mayCommunicate true false false
#guard mayCommunicate true true false
#guard mayCommunicate false false false
-- Art. 53(4): one-year review period.
#guard (PersonAlert.missing .childAbduction).reviewYears == 1
#guard (PersonAlert.missing .protectionOwn).reviewYears == 5
#guard expiry ⟨2025, 4, 1⟩ (.missing .childAbduction) none == ⟨2026, 4, 1⟩
-- Art. 55(2)(a): deleted when the child is located.
#guard deletionGround .missing .childAbduction true .caseResolved
#guard deletionGround .missing .childTravel true .placedUnderProtection
#guard deletionGround .missing .noProtection false .whereaboutsAscertained
#guard !deletionGround .missing .noProtection true .whereaboutsAscertained

/-! ## Judicial procedure (Art. 34) -/

#guard judicialCategories.length == 4
#guard (PersonAlert.judicialProcedure).reviewYears == 3
#guard !flaggable .judicialProcedure

/-! ## Checks (Arts. 36 and 37) -/

def drugCourier : ChecksGrounds := ⟨true, false, false, false⟩
#guard drugCourier.allowed
#guard !(ChecksGrounds.allowed ⟨false, false, false, false⟩)
#guard mustInformOthers ⟨false, false, false, true⟩
-- Art. 37(6): a specific check falls back to an inquiry check, then to a discreet check.
#guard performedCheck .specific false true == .inquiry
#guard performedCheck .specific false false == .discreet
#guard performedCheck .inquiry true false == .discreet
#guard performedCheck .specific true false == .specific
#guard informationAlertItems.length == 6

/-! ## Information alert proposed by Europol (Arts. 37a, 37b, 48) -/

def proposal : EuropolProposal := ⟨true, true, false, true, true, true⟩
#guard proposal.mayPropose
#guard informationAlertEntered proposal true
-- Art. 37a(6): the Member State keeps its discretion.
#guard !informationAlertEntered proposal false
-- Art. 37a(1) and (4)(b): no EU citizen, no duplicate alert.
#guard !({ proposal with thirdCountryNational := false }).mayPropose
#guard !({ proposal with noExistingAlert := false }).mayPropose
-- Art. 37a(9): proposal 10 March 2025, outcome by 10 March 2026 (a Tuesday).
#guard Date.ofDays (outcomeReportDeadline [] ⟨2025, 3, 10⟩) == ⟨2026, 3, 10⟩
-- Art. 37a(11): evidence on Friday 11 December 2026, inform by Tuesday 15 December.
#guard Date.ofDays (europolCorrectionDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 15⟩
-- With Christmas Day a holiday: Wednesday 23 December 2026 gives Monday 28 December.
#guard Date.ofDays (europolCorrectionDeadline [⟨2026, 12, 25⟩] ⟨2026, 12, 23⟩) == ⟨2026, 12, 28⟩
-- Art. 48(8).
#guard reportHitToEuropol .information false false
#guard reportHitToEuropol .checks true false
#guard !reportHitToEuropol .checks true true
#guard !reportHitToEuropol .seizure false false
-- Art. 53(4) and (7): one year, Europol also notified.
#guard PersonAlert.information.reviewYears == 1
#guard noticeToEuropol .information

/-! ## A stolen car (Arts. 38, 39, 45, 54, 55) -/

#guard art38Kinds.length == 18
#guard trailerEligible 751
#guard !trailerEligible 750
#guard linkable .arrest .motorVehicle
#guard !linkable .arrest .identityDocument
#guard linkable .checks .identityDocument
#guard linkable .information .nonCashPayment
#guard !linkable (.missing .protectionOwn) .firearm
#guard objectActions == [.seize, .contactIssuer]
#guard !repatriationGovernedByRegulation
-- Art. 54(2): ten years; Art. 54(3): a linked object follows the person.
#guard objectExpiry ⟨2024, 1, 31⟩ none == ⟨2034, 1, 31⟩
#guard objectExpiry ⟨2024, 1, 31⟩ (some ⟨2029, 1, 31⟩) == ⟨2029, 1, 31⟩
-- Art. 55(5): deleted on seizure.
#guard deletionGround .seizure .noProtection false .seized
#guard linkedObjectDeleted true true false

/-! ## Access (Arts. 44 to 49) -/

#guard mayAccess .vehicleRegistration (.object .seizure .registrationCertificate)
#guard !mayAccess .vehicleRegistration (.object .seizure .boat)
#guard !mayAccess .vehicleRegistration (.object .checks .motorVehicle)
#guard mayAccess .boatAircraftRegistration (.object .seizure .aircraftEngine)
#guard mayAccess .firearmsRegistration (.person .checks)
#guard !mayAccess .firearmsRegistration (.person .missing)
#guard mayAccess .eurojust (.object .seizure .motorVehicle)
#guard !mayAccess .eurojust (.object .checks .motorVehicle)
#guard mayAccess .eurojust (.person .unknownWanted)
#guard mayAccess .europol (.person .information)
#guard !directAccess .vehicleRegistration false
#guard directAccess .vehicleRegistration true

/-! ## Review and deletion (Arts. 53 to 55) -/

-- Art. 53(2): arrest alert of 7 March 2023, five years; notice four months before.
#guard expiry ⟨2023, 3, 7⟩ .arrest none == ⟨2028, 3, 7⟩
#guard deletionNotice ⟨2023, 3, 7⟩ .arrest none == ⟨2027, 11, 7⟩
-- Art. 53(5): a national period of 24 months.
#guard expiry ⟨2023, 3, 7⟩ .arrest (some 24) == ⟨2025, 3, 7⟩
#guard reviewMonths .checks (some 24) == 12
-- Art. 53(3): three years for judicial procedure; end of February in a leap year.
#guard expiry ⟨2024, 2, 29⟩ .judicialProcedure none == ⟨2027, 2, 28⟩
-- Art. 53(6) and (7).
def ext : Extension := ⟨⟨2028, 1, 10⟩, true, true, true⟩
#guard ext.valid ⟨2028, 3, 7⟩
#guard !({ ext with decidedOn := ⟨2028, 3, 8⟩ }).valid ⟨2028, 3, 7⟩
#guard !({ ext with assessmentRecorded := false }).valid ⟨2028, 3, 7⟩
#guard extendedExpiry ext .arrest none == ⟨2033, 1, 10⟩
#guard deletedAutomatically ⟨2028, 3, 7⟩ ⟨2028, 3, 8⟩ false
#guard !deletedAutomatically ⟨2028, 3, 7⟩ ⟨2028, 3, 7⟩ false
#guard !deletedAutomatically ⟨2028, 3, 7⟩ ⟨2028, 3, 8⟩ true
-- Art. 53(9): notice received 1 March 2026, reply by 16 March.
#guard !sireneMustDelete ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ false
#guard sireneMustDelete ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ false
#guard !sireneMustDelete ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ true
-- Art. 55(1): surrender ends an arrest alert, a mere issuing decision does not.
#guard deletionGround .arrest .noProtection false .surrendered
#guard !deletionGround .arrest .noProtection false .issuingDecision
#guard deletionGround .unknownWanted .noProtection false .identified
#guard deletionGround .judicialProcedure .noProtection false .whereaboutsCommunicated
-- Arts. 48(5)(b), 64(2), 12(4): one year and three years.
#guard Date.ofDays (supplementaryDeletionLastDay ⟨2026, 5, 4⟩) == ⟨2027, 5, 4⟩
#guard Date.ofDays (logLastDay ⟨2026, 5, 4⟩) == ⟨2029, 5, 4⟩
-- Art. 21(2): terrorism alerts are proportionate by law.
#guard proportionate true false
#guard !proportionate false false
-- Art. 23(2): one alert per person per Member State.
#guard mayEnterNew 0 false false
#guard !mayEnterNew 1 false false
#guard !mayEnterNew 0 true false

end EuLaw.CriminalProcedure.SISPoliceTests
