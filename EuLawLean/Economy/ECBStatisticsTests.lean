import EuLawLean.Economy.ECBStatistics

/-!
# Collection of statistical information by the ECB (Regulation (EC) No 2533/98): tests

Worked cases for `ECBStatistics.lean`, checked against the consolidated text
01998R2533-20260312. Amounts in euro cents. The agents, dates and amounts are hypothetical.
-/

namespace EuLaw.Economy.ECBStatisticsTests

open EuLaw.Time EuLaw.Economy.ECBStatistics

/-! ## Art. 9: application -/

#guard applies .art5 ⟨1998, 12, 1⟩
#guard !applies .other ⟨1998, 12, 1⟩
#guard applies .other ⟨1999, 1, 1⟩
#guard applies .art8_9 ⟨1998, 11, 27⟩
#guard !applies .art6_4 ⟨1998, 11, 26⟩

/-! ## Art. 2(2): reference reporting population -/

-- A German bank (S.12): point (a).
def germanBank : Agent := { residence := .participating, s12 := true }
#guard grounds germanBank == [.financialCorporation]
#guard inReference germanBank

-- A Swedish manufacturer with cross-border transactions: point (c), in a non-euro Member State.
def swedishExporter : Agent := { residence := .nonParticipating, crossBorder := true }
#guard inReference swedishExporter

-- A Danish company with intra-euro-area positions only: point (e) needs a participating
-- Member State, so it is outside the reference population.
def danishIntra : Agent := { residence := .nonParticipating, intraEuroArea := true }
#guard !inReference danishIntra

-- An Italian e-money issuer: point (d).
def italianEMoney : Agent := { residence := .participating, issuer := true }
#guard grounds italianEMoney == [.issuer]

-- A Belgian CRR financial institution outside S.12: point (f).
def belgianCrr : Agent := { residence := .participating, crrInstitution := true }
#guard grounds belgianCrr == [.crrInstitution]

-- A US company with cross-border transactions: never in the reference population.
def usCompany : Agent := { residence := .thirdCountry, crossBorder := true, s12 := true }
#guard !inReference usCompany

-- A household with no qualifying activity.
def household : Agent := { residence := .participating }
#guard !inReference household

/-! ## Art. 2(3), (4): forms, branches, controlled entities -/

#guard reporter .entityWithRights == .legalRepresentatives
#guard reporter .branch == .legalRepresentatives
#guard reporter .legalPerson == .itself

-- Three branches in France: two in sub-sector 1, one in sub-sector 2; one in Spain,
-- sub-sector 1: three reporting branches.
#guard branchUnits [(250, 1), (250, 1), (250, 2), (724, 1)] == 3

#guard mayCollectOn germanBank .controlledEntity
#guard !mayCollectOn household .branch
#guard !ownRightUnder24 .branch

/-! ## Art. 2(1): areas -/

#guard mayCollectInArea .banknote true false
#guard !mayCollectInArea .other true false
#guard mayCollectInArea .other true true
#guard !mayCollectInArea .payments false true

/-! ## Arts. 3 and 5: actual reporting population -/

-- MFI balance sheet statistics: targets S.12, exempting no one.
def mfiStats : Requirement := ⟨fun a => a.s12, fun _ => false⟩
-- The same with a full exemption of post office giro institutions (Art. 3(c)).
def mfiStatsExempt : Requirement := ⟨fun a => a.s12, fun a => a.postOfficeGiro⟩

def giroS12 : Agent := { residence := .participating, s12 := true, postOfficeGiro := true }
#guard actual mfiStats germanBank
#guard actual mfiStats giroS12
#guard !actual mfiStatsExempt giroS12
-- A Swedish S.12 corporation is in the reference population but not bound by ECB regulations.
def swedishBank : Agent := { residence := .nonParticipating, s12 := true }
#guard inReference swedishBank
#guard !actual mfiStats swedishBank

#guard !mayAdoptNewStatistics false
#guard mustConsultCommission true

/-! ## Art. 3a -/

#guard principles.length == 7

/-! ## Art. 6: verification -/

#guard verificationRight .participating true
#guard !verificationRight .nonParticipating true
#guard !verificationRight .participating false
#guard verificationRoute true == .minimumReserves
#guard verificationRoute false == .thisRegulation
#guard powers.length == 4

def goodNotice : Notice := ⟨true, some ⟨2026, 6, 30⟩, true, true⟩
def oralNotice : Notice := ⟨false, some ⟨2026, 6, 30⟩, true, true⟩
def noLimitNotice : Notice := ⟨true, none, true, true⟩
#guard goodNotice.valid
#guard !oralNotice.valid
#guard !noLimitNotice.valid

-- Verification costs of EUR 12 000 fall on the agent only if a breach is established.
#guard costsOnAgent 1200000 true == 1200000
#guard costsOnAgent 1200000 false == 0
#guard stateAssistanceDue true

/-! ## Art. 7: sanctions -/

#guard sanctionable true .participating
#guard !sanctionable true .nonParticipating

-- Monthly MFI report due 28 May 2026, received 9 June 2026: 12 days late.
def due : Date := ⟨2026, 5, 28⟩
def received : Date := ⟨2026, 6, 9⟩
#guard daysLate due received == 12
-- EUR 30 000 per day for 12 days: EUR 360 000.
#guard latePenalty maxDailyPenalty due received == 36000000
#guard lawful .noDataByDeadline (.dailyPenalty maxDailyPenalty 12)
-- Received 30 days late: capped at EUR 500 000.
#guard latePenalty maxDailyPenalty due ⟨2026, 6, 27⟩ == 50000000
#guard !lawful .noDataByDeadline (.dailyPenalty maxDailyPenalty 30)
-- A daily rate of EUR 30 001 is never lawful.
#guard !lawful .noDataByDeadline (.dailyPenalty 3000100 1)
-- Data received on time: no penalty.
#guard latePenalty maxDailyPenalty due due == 0

-- Incorrect data: a fine of EUR 500 000 is lawful, EUR 500 001 is not, and a daily penalty is
-- the wrong instrument.
#guard lawful .incorrect (.fine 50000000)
#guard !lawful .incorrect (.fine 50000100)
#guard !lawful .incorrect (.dailyPenalty 100000 3)
#guard lawful .obstruction (.fine 25000000)
#guard lawful .belowMinimumStandards (.fine 1000000)
-- Late data: a fine is the wrong instrument.
#guard !lawful .noDataByDeadline (.fine 1000000)

-- Art. 7(5): fine of EUR 200 000 plus EUR 12 000 of costs.
#guard totalBurden (.fine 20000000) 1200000 true == 21200000

/-! ## Art. 7a -/

#guard mustShareWithESS true true true true true
#guard !mustShareWithESS true true false true true

/-! ## Art. 8: confidential statistical information -/

#guard isConfidential true false
#guard !isConfidential true true
#guard !isConfidential false false

-- Sharing with the SRB for resolution tasks: obligation (Art. 8(3)(b)).
def toSRB : Request := { channel := .otherLegitimateParty, supervisionOrStability := true }
#guard status toSRB == .obliged
-- The same data requested by a tax authority for tax purposes: barred (Art. 8(4)).
def toTax : Request := { channel := .collectionEntitled, purpose := .tax, necessary := true }
#guard status toTax == .prohibited
-- A statistics office collecting the same data, to avoid double collection: permitted.
def toStatOffice : Request := { channel := .collectionEntitled, necessary := true }
#guard status toStatOffice == .permitted
-- Researchers with pseudonymised data: permitted; with names: prohibited.
def toResearcher : Request := { channel := .researcher, directlyIdentifiable := false }
#guard status toResearcher == .permitted
#guard status { toResearcher with directlyIdentifiable := true } == .prohibited
-- Commercial use with explicit consent of the bank: permitted (Art. 8(3)(g)).
def withConsent : Request := { channel := .consent, purpose := .commercial, explicitConsent := true }
#guard status withConsent == .permitted
-- ESCB sharing for proceedings on a failure to report: obligation.
def escbEnforce : Request := { channel := .escbTasks, purpose := .ecbObligationProceedings }
#guard status escbEnforce == .obliged
-- Core reference data sent back to a reporting agent: permitted when necessary.
def coreRef : Request := { channel := .agentCoreReference, coreReferenceOnly := true, necessary := true }
#guard status coreRef == .permitted
-- ESS transmission: obligation when necessary and justified, not for administrative purposes.
def toESS : Request := { channel := .essAuthority, necessary := true, justified := true }
#guard status toESS == .obliged
#guard status { toESS with justified := false } == .prohibited
#guard status { toESS with purpose := .legalProceedings } == .prohibited

-- Art. 8(8)(b): onward transmission.
def onwardOk : Onward := { necessary := true, authorised := true }
def esmParliament : Onward :=
  { necessary := true, authorised := false, esmToParliamentRequired := true, esmConsulted := true,
    protectionMeasures := true }
def esmNoConsult : Onward := { esmParliament with esmConsulted := false }
#guard onwardOk.allowed
#guard esmParliament.allowed
#guard !esmNoConsult.allowed

/-! ## Art. 8a, 8b, 8d -/

#guard regime true == .art8a
#guard regime false == .art8
#guard essTransmissionAllowed true true
#guard !essTransmissionAllowed true false
#guard !essFurtherTransmission false
#guard !essConfidentialForDissemination true
#guard confidentialityReports 2026 2030 == 5
#guard adminDataFee == 0

end EuLaw.Economy.ECBStatisticsTests
