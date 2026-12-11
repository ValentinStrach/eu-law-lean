import EuLawLean.Customs.MutualAssistance

/-!
# Regulation (EC) No 515/97: tests

Realistic cases of mutual assistance, CSM reporting and storage of data in the CIS, the
directories and FIDE (Arts. 6, 9, 12, 18, 18a, 18d, 18e, 25, 28, 33, 35 and 41d).
-/

namespace EuLaw.Customs.MutualAssistance.Tests

open EuLaw.Time EuLaw.Customs.MutualAssistance

-- Art. 53 and Regulation 2015/1525
#guard entryIntoForce == ⟨1997, 3, 25⟩
#guard amend2015InForce == ⟨2015, 10, 8⟩
#guard csmDutyApplies false ⟨2016, 9, 1⟩
#guard !csmDutyApplies true ⟨2016, 9, 1⟩
#guard csmDutyApplies true ⟨2016, 10, 9⟩

-- Art. 6(2): a request to notify a decision to a Dutch addressee, without translation
def notifyNoTranslation : Request := { kind := .notification }
def notifyTranslated : Request := { kind := .notification, translated := true }
def notifyWaived : Request := { kind := .notification, translationWaived := true }
#guard !notifyNoTranslation.bound
#guard notifyTranslated.bound
#guard notifyWaived.bound

-- Art. 48: an enquiry request that would injure public policy may be refused with reasons
def enquiryPublicPolicy : Request := { kind := .enquiry, injuresPublicPolicy := true }
#guard Refusal.lawful enquiryPublicPolicy ⟨true, true⟩
#guard !Refusal.lawful enquiryPublicPolicy ⟨false, true⟩
#guard !Refusal.lawful { kind := .information } ⟨true, true⟩

-- Arts. 9(2), 10 and 11: German officials at an enquiry in Rotterdam
def visit : Presence := { agreed := true, writtenAuthority := true }
def visitNoPaper : Presence := { agreed := true, writtenAuthority := false }
#guard permitted visit .attend
#guard permitted visit .takeCopies
#guard !permitted visit .searchPremises
#guard !permitted visit .formalQuestioning
#guard !permitted visitNoPaper .accessDocuments
#guard !permitted { visit with judicialAuthorisation := false } .accessCriminalInfo

-- Arts. 12 and 16: evidence
#guard admissible .administrative true
#guard admissible .judicial false
#guard !admissible .judicial true

-- Arts. 15 and 18: cigarette smuggling via several ports
def smuggling : Facts :=
  { breach := true, otherStatesConcerned := true, ramifications := true }
#guard mustInformCommission smuggling
#guard mustSendToStates smuggling
#guard !mustSendToStates { smuggling with invokedArt18 := true }

-- Art. 18(1): summary due six months after receipt on 15 January 2026 (15 July 2026, a
-- Wednesday)
#guard summaryDeadline [] ⟨2026, 1, 15⟩ == (Date.mk 2026 7 15).toDays

-- Art. 18e: request received Friday 6 March 2026; four weeks end Friday 3 April 2026, ten
-- weeks end Friday 15 May 2026
#guard docsDeadline [] ⟨2026, 3, 6⟩ false == (Date.mk 2026 4 3).toDays
#guard docsDeadline [] ⟨2026, 3, 6⟩ true == (Date.mk 2026 5 15).toDays
#guard answerTimely [] ⟨2026, 3, 6⟩ .provided true ⟨2026, 5, 15⟩
#guard !answerTimely [] ⟨2026, 3, 6⟩ .declined true ⟨2026, 5, 15⟩
#guard answerTimely [] ⟨2026, 3, 6⟩ .impossible false ⟨2026, 4, 3⟩

-- Art. 18a(4): containers by sea
def shanghaiToHamburg : Shipment := { maritime := true, direction := .intoUnion }
def transshipOnBoard : Shipment :=
  { maritime := true, direction := .intoUnion, remainsOnBoard := true }
def whiskyToUS : Shipment := { maritime := true, direction := .outOfUnion, excise := some .alcohol }
def machinesToUS : Shipment := { maritime := true, direction := .outOfUnion }
def truckToSwitzerland : Shipment := { maritime := false, direction := .outOfUnion }
#guard csmRequired shanghaiToHamburg
#guard !csmRequired transshipOnBoard
#guard csmRequired whiskyToUS
#guard !csmRequired machinesToUS
#guard !csmRequired truckToSwitzerland

-- Art. 18a(5)(b),(c): fallback periods
#guard inboundFallbackCovers ⟨2026, 5, 20⟩ ⟨2026, 5, 21⟩ ⟨2026, 2, 20⟩
#guard !inboundFallbackCovers ⟨2026, 5, 20⟩ ⟨2026, 5, 21⟩ ⟨2026, 2, 19⟩
#guard inboundFallbackCovers ⟨2026, 5, 20⟩ ⟨2026, 5, 21⟩ ⟨2026, 6, 21⟩
#guard !inboundFallbackCovers ⟨2026, 5, 20⟩ ⟨2026, 5, 21⟩ ⟨2026, 6, 22⟩
#guard outboundFallbackCovers ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩
#guard !outboundFallbackCovers ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩
#guard CSMEvent.all.length == 9

-- Art. 18d(2): access to the import, export and transit directory
#guard directAccess { lodgedThere := true, personal := true }
#guard !directAccess { personal := true }
#guard directAccess { personal := true, linkedToOwnEntry := true }
#guard directAccess {}

-- Arts. 25 and 27: CIS entries
def personEntry : Entry :=
  { category := .persons, items := [.names, .birth, .warningCode], action := .discreetSurveillance,
    realIndication := true }
def trendWithName : Entry :=
  { category := .fraudTrends, items := [.names], action := .operationalAnalysis,
    realIndication := true }
def cashWithPapers : Entry :=
  { category := .detainedCash, items := [.names, .identityPapers], action := .sightingReporting,
    realIndication := true }
def expertEntry : Entry :=
  { category := .expertise, items := [.expertName], action := .sightingReporting,
    realIndication := true }
#guard personEntry.admissible
#guard !trendWithName.admissible
#guard !cashWithPapers.admissible
#guard expertEntry.admissible
#guard !({ personEntry with sensitive := [.religiousBeliefs] } : Entry).admissible
#guard !({ personEntry with realIndication := false } : Entry).admissible

-- Art. 28(2): specific checks not permitted in the executing State
#guard executedAction .specificChecks false true == .discreetSurveillance
#guard executedAction .specificChecks false false == .sightingReporting
#guard executedAction .specificChecks true false == .specificChecks

-- Arts. 30 and 32
#guard mayAmend (.memberState "BE") (.memberState "BE")
#guard !mayAmend .commission (.memberState "BE")
#guard Use.lawful { designated := true, forCISAim := false, supplierAuthorised := true }
#guard !Use.lawful { designated := false, forCISAim := true }
#guard mayCopy .riskManagement true
#guard !mayCopy .other true

-- Art. 33: CIS data included on 10 March 2020
#guard mayKeep cisExample ⟨2025, 3, 10⟩
#guard !mayKeep cisExample ⟨2025, 3, 11⟩
#guard mayKeep { cisExample with justified := true } ⟨2027, 3, 10⟩
#guard !mayKeep { cisExample with justified := true } ⟨2027, 3, 11⟩
#guard !mayKeep { cisExample with necessaryUntil := some ⟨2022, 6, 30⟩ } ⟨2022, 7, 1⟩

-- Art. 18a(7) and (8): transport directory
def carrierData : Record := { store := .transportCarrier, start := ⟨2021, 1, 4⟩ }
def personalTransport : Record := { store := .transportPersonal, start := ⟨2021, 1, 4⟩ }
#guard mayKeep carrierData ⟨2026, 1, 4⟩
#guard !mayKeep carrierData ⟨2026, 1, 5⟩
#guard !mayKeep { carrierData with justified := true } ⟨2026, 1, 5⟩
#guard !mayKeep personalTransport ⟨2024, 1, 5⟩

-- Art. 18d(3): import, export and transit directory
def ietData : Record := { store := .ietDirectory, start := ⟨2019, 6, 1⟩, justified := true }
#guard mayKeep ietData ⟨2026, 6, 1⟩
#guard !mayKeep ietData ⟨2026, 6, 2⟩

-- Art. 35(3): copy made on 1 February 2024, reviewed on 15 January 2025
def copyData : Record :=
  { store := .cisCopy, start := ⟨2024, 2, 1⟩, lastReview := some ⟨2025, 1, 15⟩ }
#guard mayKeep copyData ⟨2026, 1, 15⟩
#guard !mayKeep copyData ⟨2026, 1, 16⟩
#guard mayKeep { copyData with lastReview := some ⟨2033, 6, 1⟩ } ⟨2034, 2, 1⟩
#guard !mayKeep { copyData with lastReview := some ⟨2033, 6, 1⟩ } ⟨2034, 2, 2⟩

-- Art. 41d: FIDE file entered on 1 April 2022
def fideFile : Record :=
  { store := .fideCurrent, start := ⟨2022, 4, 1⟩, lastObservation := some ⟨2022, 9, 1⟩ }
#guard mayKeep fideFile ⟨2023, 9, 1⟩
#guard !mayKeep fideFile ⟨2023, 9, 2⟩
#guard !mayKeep { fideFile with lastObservation := none } ⟨2025, 4, 2⟩
#guard mayKeep { fideFile with store := .fideEstablished } ⟨2028, 4, 1⟩
#guard !mayKeep { fideFile with store := .fideEstablished } ⟨2028, 4, 2⟩
#guard mayKeep { fideFile with store := .fideDecided } ⟨2032, 4, 1⟩
#guard !mayKeep { fideFile with store := .fideDecided } ⟨2032, 4, 2⟩
#guard !mayKeep { fideFile with store := .fideDecided, cleared := true } ⟨2022, 5, 1⟩

-- Arts. 41b and 41c: FIDE entries and consultations
def fidePerson : FideEntry :=
  { business := false, ground := some .suspected, particularRelevance := true,
    items := [.name, .forename, .birthDate, .nationality] }
#guard fidePerson.admissible
#guard !({ fidePerson with linked := true } : FideEntry).admissible
#guard !({ fidePerson with items := [.name, .vatNumber] } : FideEntry).admissible
#guard !({ fidePerson with ground := none } : FideEntry).admissible
#guard fideQueryValid false [.alias]
#guard !fideQueryValid false [.nationality, .sex]
#guard fideQueryValid true [.vatNumber]
#guard !fideQueryValid true [.businessAddress]
#guard csmRequired tobaccoOnBoard

-- Purge on 1 January 2027
def stores : List Record :=
  [cisExample, carrierData, ietData, copyData, fideFile, { fideFile with store := .fideDecided }]
#guard (purge stores ⟨2027, 1, 1⟩).length == 1

end EuLaw.Customs.MutualAssistance.Tests
