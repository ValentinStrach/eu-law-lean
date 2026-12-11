import EuLawLean.Fisheries.IUU

/-!
# Tests for Regulation (EC) No 1005/2008 (IUU Regulation)

Realistic cases for `EuLaw.Fisheries.IUU`.
-/

namespace EuLaw.Fisheries.IUU.Tests

open EuLaw.Time EuLaw.Fisheries.IUU

-- Calendar anchors: 14 December 2026 is a Monday, 25 December 2026 a Friday
#guard (⟨2026, 12, 14⟩ : Date).weekday == .monday
#guard (⟨2026, 12, 25⟩ : Date).weekday == .friday

def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- Art. 6(1): arrival Thursday 17 December 2026, notice by Monday 14 December
#guard noticeTimely [] 3 ⟨2026, 12, 14⟩ ⟨2026, 12, 17⟩ == true
#guard noticeTimely [] 3 ⟨2026, 12, 15⟩ ⟨2026, 12, 17⟩ == false
-- Arrival Monday 21 December: Wednesday 16 is the last day (Thu, Fri, then the weekend)
#guard noticeTimely [] 3 ⟨2026, 12, 16⟩ ⟨2026, 12, 21⟩ == true
#guard noticeTimely [] 3 ⟨2026, 12, 17⟩ ⟨2026, 12, 21⟩ == false
-- Arrival Monday 28 December with Christmas on Friday 25: notice by Tuesday 22
#guard noticeTimely christmas2026 3 ⟨2026, 12, 22⟩ ⟨2026, 12, 28⟩ == true
#guard noticeTimely christmas2026 3 ⟨2026, 12, 23⟩ ⟨2026, 12, 28⟩ == false
-- Without the holiday Wednesday 23 would do
#guard noticeTimely [] 3 ⟨2026, 12, 23⟩ ⟨2026, 12, 28⟩ == true
-- A notice after arrival is never timely
#guard noticeTimely [] 0 ⟨2026, 12, 29⟩ ⟨2026, 12, 28⟩ == false

-- Port calls (Arts. 4 to 7, 37, 38)
def reefer : PortCall :=
  { eta := ⟨2026, 12, 17⟩, noticeDate := some ⟨2026, 12, 14⟩, designatedPort := true,
    forceMajeure := false, infoComplete := true, carriesFish := true, catchCertificate := true,
    onUnionIUUList := false, confiscationEntry := false, flagNonCooperating := false }
def lateNotice : PortCall := { reefer with noticeDate := some ⟨2026, 12, 15⟩ }
def noNotice : PortCall := { reefer with noticeDate := none }
def noCertificate : PortCall := { reefer with catchCertificate := false }
def emptyHold : PortCall := { noCertificate with carriesFish := false }
def notDesignated : PortCall := { reefer with designatedPort := false }
def iuuListed : PortCall := { reefer with onUnionIUUList := true }
def iuuConfiscation : PortCall := { iuuListed with confiscationEntry := true }
def iuuDistress : PortCall := { iuuListed with forceMajeure := true }
def distress : PortCall := { notDesignated with forceMajeure := true, noticeDate := none }
def nctcFlag : PortCall := { reefer with flagNonCooperating := true }
def nctcFlag2023 : PortCall := { nctcFlag with eta := ⟨2023, 6, 15⟩, noticeDate := some ⟨2023, 6, 12⟩ }

#guard portAccess [] priorNoticeDays reefer == .authorised
#guard portAccess [] priorNoticeDays lateNotice == .refused
#guard portAccess [] priorNoticeDays noNotice == .refused
#guard portAccess [] priorNoticeDays noCertificate == .refused
#guard portAccess [] priorNoticeDays emptyHold == .authorised
#guard portAccess [] priorNoticeDays notDesignated == .refused
#guard portAccess [] priorNoticeDays iuuListed == .refused
#guard portAccess [] priorNoticeDays iuuConfiscation == .entryWithConfiscation
#guard portAccess [] priorNoticeDays iuuDistress == .entryWithConfiscation
#guard portAccess [] priorNoticeDays distress == .distressServicesOnly
#guard portAccess [] priorNoticeDays nctcFlag == .refused
-- Before 9 January 2024 Art. 38 had no port ban (point 11)
#guard portAccess [] priorNoticeDays nctcFlag2023 == .authorised
-- Art. 6(3): a shorter period set by the Commission
#guard portAccess [] 1 lateNotice == .authorised

-- Arts. 7(2) and 11(2)
#guard landingAuthorised .authorised false == true
#guard landingAuthorised .authorised true == false
#guard landingAuthorised .distressServicesOnly false == false

-- Art. 7(3): landing on 1 March 2026, unchecked
#guard mayConfiscateStored ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ false == false
#guard mayConfiscateStored ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ false == true
#guard mayConfiscateStored ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ true == false

-- Art. 5(3)
#guard designatedPortsListDue 2027 == ⟨2027, 1, 15⟩
#guard portChangeTimely ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ == true
#guard portChangeTimely ⟨2026, 6, 2⟩ ⟨2026, 6, 16⟩ == false

-- Art. 4(3) and (4)
#guard transhipmentAllowed .unionPort true true false == true
#guard transhipmentAllowed .unionWatersAtSea true true true == false
#guard transhipmentAllowed .unionWatersAtSea false true false == true
#guard transhipmentAllowed .outsideAtSea true true false == false
#guard transhipmentAllowed .outsideAtSea true true true == true

-- Art. 9(1): 5 % of 230 operations is 11.5, so 12 inspections; an RFMO at 10 % needs 23
#guard minInspections 230 0 == 12
#guard minInspections 230 1000 == 23
#guard minInspections 20 0 == 1
#guard minInspections 21 0 == 2
#guard minInspections 0 0 == 0
#guard inspectionBenchmarkMet 12 230 0 == true
#guard inspectionBenchmarkMet 11 230 0 == false
-- Art. 9(2)
#guard mustInspect { sighted := false, alert := false, presumedIUU := false, rfmoListed := true } == true
#guard mustInspect { sighted := false, alert := false, presumedIUU := false, rfmoListed := false } == false

-- Arts. 2(8) and 3
#guard isFisheryProduct true .wildCatch false == true
#guard isFisheryProduct true .aquacultureFromFryOrLarvae false == false
#guard isFisheryProduct false .wildCatch false == false
#guard presumedIUU true false (some 'a') == true
#guard presumedIUU true false (some 'k') == false
#guard presumedIUU true true none == true
#guard presumedIUU false true none == false
#guard seriousInfringement false (some 'k') == true

-- Arts. 12 and 14: documents per route
#guard requiredDocs .direct == [.catchCertificates]
#guard requiredDocs (.transit true false) == [.catchCertificates, .singleTransportDocument]
#guard requiredDocs (.transit false true) == [.catchCertificateCopies, .processingStatementCopy, .transitCountryDocument]
#guard requiredDocs (.processed false) == [.processingStatement, .catchCertificateCopies]

-- Art. 16(1) and Reg 2023/2842, Art. 8(5)
#guard channel ⟨2026, 1, 9⟩ == .anyAgreedMeans
#guard channel ⟨2026, 1, 10⟩ == .catchSystem
#guard formerFormatUsable ⟨2025, 12, 20⟩ ⟨2027, 6, 1⟩ == true
#guard formerFormatUsable ⟨2025, 12, 20⟩ ⟨2028, 1, 10⟩ == false
#guard formerFormatUsable ⟨2026, 1, 12⟩ ⟨2026, 2, 1⟩ == false
#guard certificateTimely [] ⟨2026, 12, 14⟩ ⟨2026, 12, 17⟩ == true

-- Art. 12b(1)(b): 10 000 kg validated, imported in three lots
#guard quantityOk 10000 [4000, 3500, 2500] == true
#guard quantityOk 10000 [4000, 3500, 2501] == false

-- Art. 17
#guard mustVerify { authenticityDoubt := false, complianceDoubt := false, operatorReported := false, stateReported := false, alertNotice := true } == true
#guard replyDeadline ⟨2026, 3, 2⟩ 0 == ⟨2026, 3, 17⟩
#guard replyDeadline ⟨2026, 3, 2⟩ 40 == ⟨2026, 4, 1⟩

-- Art. 18
def cleanFacts : RefusalFacts := { noCertificate := false, productsDiffer := false, notValidated := false, incomplete := false, art14Unproven := false, vesselListed := false, flagIdentified := false }
#guard refusalGround cleanFacts == false
#guard refusalGround { cleanFacts with flagIdentified := true } == true
#guard refusalAfterAssistance ⟨2026, 3, 2⟩ 0 none ⟨2026, 3, 17⟩ == false
#guard refusalAfterAssistance ⟨2026, 3, 2⟩ 0 none ⟨2026, 3, 18⟩ == true
#guard refusalAfterAssistance ⟨2026, 3, 2⟩ 0 (some (⟨2026, 3, 10⟩, .satisfactory)) ⟨2026, 4, 1⟩ == false
#guard refusalAfterAssistance ⟨2026, 3, 2⟩ 0 (some (⟨2026, 3, 10⟩, .notEntitled)) ⟨2026, 4, 1⟩ == true

-- Arts. 31 to 34
#guard NCStage.canMoveTo false .none .listed == false
#guard NCStage.canMoveTo false .identified .listed == true
#guard NCStage.canMoveTo true .listed .none == true
#guard identifiedForArt18 .identified == true
#guard identifiedForArt18 .notified == false

-- Art. 38
#guard (art38Points ⟨2023, 12, 1⟩).length == 9
#guard (art38Points ⟨2024, 1, 9⟩).length == 11
def listedEarly : Listing := { country := "XA", published := ⟨2014, 3, 24⟩, species := none }
def stockLimited : Listing := { country := "XB", published := ⟨2026, 5, 4⟩, species := some ["bluefin tuna"] }
#guard importBanned listedEarly "XA" "hake" == true
#guard importBanned listedEarly "XC" "hake" == false
#guard importBanned stockLimited "XB" "bluefin tuna" == true
#guard importBanned stockLimited "XB" "hake" == false
#guard deregistrationDeadline listedEarly == ⟨2024, 3, 10⟩
#guard deregistrationDeadline stockLimited == ⟨2026, 7, 4⟩

-- Art. 36
#guard emergencyEnd ⟨2026, 2, 1⟩ false == ⟨2026, 8, 1⟩
#guard emergencyEnd ⟨2026, 2, 1⟩ true == ⟨2027, 2, 1⟩

-- Sanctions: catch worth EUR 120 000 (cents)
#guard sanctionRegime ⟨2025, 11, 3⟩ == .art44
#guard sanctionRegime ⟨2026, 11, 3⟩ == .controlArt91a
#guard maxFloor .art44 false 12000000 == 60000000
#guard maxFloor .art44 true 12000000 == 96000000
#guard minFloor .controlArt91a false 12000000 == 12000000
#guard minFloor .controlArt91a true 12000000 == 24000000
#guard maxFloor .controlArt91a true 12000000 == 96000000
#guard isRepeated .controlArt91a ⟨2026, 2, 1⟩ ⟨2029, 2, 1⟩ == true
#guard isRepeated .controlArt91a ⟨2026, 2, 1⟩ ⟨2029, 2, 2⟩ == false
#guard isRepeated .art44 ⟨2021, 2, 1⟩ ⟨2025, 6, 1⟩ == true
#guard nationalLawCompliant .controlArt91a true 12000000 24000000 96000000 == true
#guard nationalLawCompliant .controlArt91a true 12000000 23999999 96000000 == false
#guard accompanyingConfiscationAllowed true == true

end EuLaw.Fisheries.IUU.Tests
