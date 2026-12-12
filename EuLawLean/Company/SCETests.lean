import EuLawLean.Company.SCE

/-!
# Regulation (EC) No 1435/2003 (SCE): tests

Fictitious cooperatives run through `EuLaw.Company.SCE`: the five modes of formation, capital and
repayment, the transfer of the registered office with the two-month wait and Art. 61(4)
majorities, membership, mergers and conversions, the organs, general meeting thresholds, plural
voting caps and the legal reserve. National choices (options, thresholds, majorities) are
assumptions of the tests, not the law of a particular Member State.
-/

namespace EuLaw.Company.SCETests

open EuLaw.Time EuLaw.Company.SCE

-- Member States (Art. 2)
def area : List String :=
  ["AT", "BE", "BG", "CY", "CZ", "DE", "DK", "EE", "EL", "ES", "FI", "FR", "HR", "HU", "IE",
    "IT", "LT", "LU", "LV", "MT", "NL", "PL", "PT", "RO", "SE", "SI", "SK"]

-- Dates (Arts. 79 and 80)
#guard entryIntoForce == ⟨2003, 8, 21⟩
#guard applies ⟨2006, 8, 17⟩ == false
#guard applies ⟨2006, 8, 18⟩ == true
#guard reviewReportDeadline == ⟨2008, 8, 21⟩

-- Names (Arts. 1(2), 10)
#guard nameLawful true true ⟨2027, 1, 4⟩ "Agri Nord SCE limited" == true
#guard nameLawful true true ⟨2027, 1, 4⟩ "SCE Agri Nord limited" == true
#guard nameLawful true true ⟨2027, 1, 4⟩ "Agri Nord SCE" == false
#guard nameLawful true false ⟨2027, 1, 4⟩ "Agri Nord SCE" == true
#guard nameLawful true false ⟨2027, 1, 4⟩ "Agri SCE Nord" == false
#guard nameLawful false true ⟨2001, 5, 2⟩ "SCE Holding" == true
#guard nameLawful false true ⟨2010, 5, 2⟩ "SCE Holding" == false
#guard nameLawful false true ⟨2010, 5, 2⟩ "Scenic Holding" == true
#guard memberLiabilityCap false 50000 == some 50000
#guard memberLiabilityCap true 50000 == none

-- Founders (Art. 2)
def person (n s : String) : Founder := { name := n, kind := .naturalPerson, state := s }
def body (n s : String) : Founder := { name := n, kind := .legalBody, state := s }
def coop (n s : String) : Founder := { name := n, kind := .cooperative, state := s }

-- Eligibility at a date, with or without the Art. 2(2) option of Germany
def elig (r : Route) (fs : List Founder) (d : Date) : Bool := Formation.eligible area [] ⟨r, fs, d⟩
def eligDE (r : Route) (fs : List Founder) (d : Date) : Bool :=
  Formation.eligible area ["DE"] ⟨r, fs, d⟩

def fiveFarmers : List Founder :=
  [person "A" "DE", person "B" "DE", person "C" "DE", person "D" "FR", person "E" "FR"]
def fourFarmers : List Founder :=
  [person "A" "DE", person "B" "DE", person "C" "FR", person "D" "FR"]
def fiveGermans : List Founder :=
  [person "A" "DE", person "B" "DE", person "C" "DE", person "D" "DE", person "E" "DE"]
def withAmerican : List Founder :=
  [person "A" "DE", person "B" "DE", person "C" "DE", person "D" "FR", person "E" "US"]

-- First indent: five natural persons in two Member States
#guard elig .naturalPersons fiveFarmers ⟨2027, 1, 4⟩ == true
#guard elig .naturalPersons fourFarmers ⟨2027, 1, 4⟩ == false
#guard elig .naturalPersons fiveGermans ⟨2027, 1, 4⟩ == false
#guard elig .naturalPersons withAmerican ⟨2027, 1, 4⟩ == false
#guard elig .naturalPersons fiveFarmers ⟨2005, 1, 4⟩ == false

-- Second indent: persons and bodies together
def mixedFounders : List Founder :=
  [person "A" "DE", person "B" "DE", person "C" "DE", body "Agro BV" "NL", body "Zuivel BV" "NL"]
#guard elig .mixed mixedFounders ⟨2027, 1, 4⟩ == true
#guard elig .mixed (mixedFounders.take 4) ⟨2027, 1, 4⟩ == false

-- Third indent: two legal bodies suffice; Art. 2(2) option for a head office outside the Union
def gmbh : Founder := body "Muehle GmbH" "DE"
def austrianBody : Founder := body "Lager GmbH" "AT"
def offshore : Founder := { body "Trade GmbH" "DE" with headOffice := "CH", realLink := true }
#guard elig .legalBodies [gmbh, austrianBody] ⟨2027, 1, 4⟩ == true
#guard elig .legalBodies [austrianBody, offshore] ⟨2027, 1, 4⟩ == false
#guard eligDE .legalBodies [austrianBody, offshore] ⟨2027, 1, 4⟩ == true
#guard elig .legalBodies [gmbh, body "Bau GmbH" "DE"] ⟨2027, 1, 4⟩ == false
#guard elig .legalBodies [gmbh, person "A" "AT"] ⟨2027, 1, 4⟩ == false

-- Fourth indent: merger of cooperatives
#guard elig .merger [coop "Coop IT" "IT", coop "Coop ES" "ES"] ⟨2027, 1, 4⟩ == true
#guard elig .merger [coop "Coop A" "IT", coop "Coop B" "IT"] ⟨2027, 1, 4⟩ == false
#guard elig .merger [coop "Coop IT" "IT", body "Srl" "ES"] ⟨2027, 1, 4⟩ == false

-- Fifth indent: conversion with an establishment held for two years
def molkerei : Founder :=
  { coop "Molkerei eG" "DE" with presences := [⟨.establishment, "AT", ⟨2024, 1, 10⟩⟩] }
def molkereiHome : Founder :=
  { coop "Molkerei eG" "DE" with presences := [⟨.subsidiary, "DE", ⟨2020, 1, 10⟩⟩] }
#guard elig .conversion [molkerei] ⟨2026, 1, 10⟩ == true
#guard elig .conversion [molkerei] ⟨2026, 1, 9⟩ == false
#guard elig .conversion [molkereiHome] ⟨2026, 1, 10⟩ == false
#guard elig .conversion [molkerei, coop "Coop IT" "IT"] ⟨2026, 1, 10⟩ == false

-- Capital and shares (Arts. 3, 4)
#guard capitalSufficient none 3000000 == true
#guard capitalSufficient none 2999999 == false
#guard capitalSufficient (some 5000000) 4000000 == false
#guard statutoryFloorValid 2500000 == false
#guard repaymentSuspended 3500000 3600000 200000 == true
#guard repaymentSuspended 3500000 3800000 200000 == false
#guard subscriptionPaymentOk true 10000 10000 2500 == true
#guard subscriptionPaymentOk true 10000 10000 2499 == false
#guard subscriptionPaymentOk true 10000 9000 9000 == false
#guard subscriptionPaymentOk false 10000 12000 10000 == false
#guard balanceDeadline ⟨2027, 3, 15⟩ none == ⟨2032, 3, 15⟩
#guard balanceDeadline ⟨2027, 3, 15⟩ (some 24) == ⟨2029, 3, 15⟩
#guard balanceDeadline ⟨2027, 3, 15⟩ (some 84) == ⟨2032, 3, 15⟩
#guard membershipSharesOk true true 2 == false
#guard membershipSharesOk false true 2 == true
#guard ownSharesAllowed true .security == true
#guard ownSharesAllowed true .purchase == false

-- Repayment on leaving (Arts. 3(4), 16)
#guard repaymentCents 100000 10000000 2000000 == 80000
#guard repaymentCents 100000 10000000 0 == 100000
#guard repaymentCents 100000 10000000 20000000 == 0
#guard repaymentPeriodValid 36 == true
#guard repaymentPeriodValid 37 == false
#guard latestRepayment ⟨2027, 6, 30⟩ 48 == ⟨2030, 6, 30⟩
#guard repaymentExigible ⟨2028, 5, 15⟩ ⟨2028, 11, 14⟩ false == false
#guard repaymentExigible ⟨2028, 5, 15⟩ ⟨2028, 11, 15⟩ false == true
#guard repaymentExigible ⟨2028, 5, 15⟩ ⟨2028, 11, 15⟩ true == false

-- Statutes and sources (Arts. 5, 8)
#guard statutesComplete true false (statutesParticulars false) == true
#guard statutesComplete true true (statutesParticulars false) == false
#guard statutesComplete false false (statutesParticulars false) == false
def nationalMatter (s : Source) : Bool :=
  s == .nationalCooperativeLaw || s == .statutesAsCooperative
#guard governingSource nationalMatter == some .nationalCooperativeLaw

-- Seats and winding-up (Arts. 6, 73)
#guard seatsOk area [] ⟨"DE", "Kiel"⟩ ⟨"DE", "Hamburg"⟩ == true
#guard seatsOk area ["DE"] ⟨"DE", "Kiel"⟩ ⟨"DE", "Hamburg"⟩ == false
#guard seatsOk area [] ⟨"DE", "Kiel"⟩ ⟨"DK", "Aarhus"⟩ == false
#guard art73Stage false false false == .regularise
#guard art73Stage false true true == .suspended
#guard art73Stage false false true == .liquidate
#guard courtWindingUp false true false none == true
#guard courtWindingUp false true false (some true) == false
#guard courtWindingUp false false false none == false

-- Amendment of the statutes (Art. 61(4))
#guard amendmentAdopted none ⟨1000, 500, false⟩ ⟨400, 200⟩ == true
#guard amendmentAdopted none ⟨1000, 499, false⟩ ⟨400, 200⟩ == false
#guard amendmentAdopted none ⟨1000, 50, true⟩ ⟨40, 10⟩ == true
#guard amendmentAdopted none ⟨1000, 500, false⟩ ⟨399, 201⟩ == false
#guard amendmentAdopted (some 7500) ⟨100, 60, false⟩ ⟨40, 10⟩ == true
#guard amendmentAdopted (some 7500) ⟨100, 60, false⟩ ⟨40, 20⟩ == false
#guard ordinaryAdopted ⟨31, 30⟩ == true
#guard ordinaryAdopted ⟨30, 30⟩ == false

-- Transfer of the registered office from Germany to Austria (Art. 7)
def transfer : Transfer :=
  { origin := "DE", destination := "AT", proposalPublished := ⟨2027, 1, 15⟩,
    documentsAvailable := ⟨2027, 2, 1⟩, meeting := ⟨2027, 3, 16⟩,
    attendance := ⟨800, 420, false⟩, ballot := ⟨300, 100⟩ }
def tooEarly : Transfer := { transfer with meeting := ⟨2027, 3, 15⟩ }
def lateDocuments : Transfer := { transfer with documentsAvailable := ⟨2027, 2, 20⟩ }
def insolvent : Transfer := { transfer with insolvencyProceedings := true }
def opposedTransfer : Transfer := { transfer with opposition := some ⟨2027, 3, 10⟩ }
def lateOpposition : Transfer := { transfer with opposition := some ⟨2027, 3, 20⟩ }
#guard transfer.decisionValid [] area none == true
#guard tooEarly.decisionValid [] area none == false
#guard lateDocuments.decisionValid [] area none == false
#guard insolvent.decisionValid [] area none == false
def weakBallot : Transfer := { transfer with ballot := ⟨250, 150⟩ }
def toSwitzerland : Transfer := { transfer with destination := "CH" }
#guard weakBallot.decisionValid [] area none == false
#guard toSwitzerland.decisionValid [] area none == false
#guard transfer.certificate [] area ["DE"] none true == true
#guard transfer.certificate [] area ["DE"] none false == false
#guard opposedTransfer.certificate [] area ["DE"] none true == false
#guard opposedTransfer.certificate [] area [] none true == true
#guard lateOpposition.certificate [] area ["DE"] none true == true
#guard proposalComplete transferParticulars == true
#guard proposalComplete [.newOffice, .statutes, .timetable, .protectionRights] == false
#guard mayRegisterNewOffice true false == false
#guard oldRegistrationMayBeDeleted true false == false
#guard mayRelyOnOldOffice false false == true
#guard mayRelyOnOldOffice false true == false
#guard officeForCause "DE" "AT" ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ == "DE"
#guard officeForCause "DE" "AT" ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ == "AT"

-- Resignation within two months (Arts. 7(5), 15(2)); 16 May 2027 is a Sunday
#guard resignationInTime [] ⟨2027, 3, 16⟩ ⟨2027, 5, 17⟩ == true
#guard resignationInTime [] ⟨2027, 3, 16⟩ ⟨2027, 5, 18⟩ == false

-- Registration and membership (Arts. 11, 13 to 15, 18)
#guard mayRegister false .agreement false false == true
#guard mayRegister true .periodExpired false true == false
#guard mayRegister true .periodExpired false false == true
#guard publicationsOfficeDeadline [] ⟨2027, 4, 1⟩ == (⟨2027, 5, 3⟩ : Date).toDays
#guard indexEntryDeadline ⟨2027, 1, 15⟩ == ⟨2027, 2, 28⟩
#guard indexEntryDeadline ⟨2027, 12, 20⟩ == ⟨2028, 1, 31⟩
#guard indexEntryDeadline ⟨2028, 1, 5⟩ == ⟨2028, 2, 29⟩
#guard lossGroundApplies true false .transferOfShares == false
#guard lossGroundApplies false true .windingUp == true
#guard lossGroundApplies true true .windingUp == false
#guard minorityMayResign true .newObligations == true
#guard minorityMayResign false .newObligations == false
#guard minorityMayResign true (.longerNotice 72) == true
#guard minorityMayResign true .other == false
#guard minorityMembershipEnds (.longerNotice 72) ⟨2027, 12, 31⟩ ⟨2028, 3, 31⟩ == ⟨2028, 3, 31⟩
def fyEnd : Date := ⟨2027, 12, 31⟩
#guard minorityMembershipEnds .extendedObligations fyEnd ⟨2028, 3, 31⟩ == fyEnd
#guard hasLegalPersonality ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ == false
#guard promotersLiable false false == true

-- Merger and conversion (Arts. 19 to 35, 76); 10 July 2027 is a Saturday
#guard draftTermsComplete mergerParticulars == true
#guard draftTermsComplete (mergerParticulars.erase .creditorProtection) == false
#guard mergerDocumentsInTime ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ == true
#guard mergerDocumentsInTime ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩ == false
#guard certificateInTime [] ⟨2027, 1, 10⟩ ⟨2027, 7, 12⟩ == true
#guard certificateInTime [] ⟨2027, 1, 10⟩ ⟨2027, 7, 13⟩ == false
#guard mergerMayRegister [true, true] true .agreement true == true
#guard mergerMayRegister [true, false] true .agreement true == false
#guard mergerMayRegister [true, true] true .pending true == false
#guard ceasesToExist .acquisition true == false
#guard ceasesToExist .newCompany true == true
#guard mayBeDeclaredNull true == false
#guard conversionOk ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ true true false == true
#guard conversionOk ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ true true true == false
#guard reconversionAllowed ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 2 == true
#guard reconversionAllowed ⟨2026, 3, 1⟩ ⟨2028, 2, 29⟩ 2 == false
#guard reconversionAllowed ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 1 == false

-- Organs (Arts. 36 to 50)
#guard nonUserPostsOk 8 2 == true
#guard nonUserPostsOk 8 3 == false
#guard administrativeOrganOk 3 0 true none none == true
#guard administrativeOrganOk 2 0 true none none == false
#guard administrativeOrganOk 5 2 false none none == false
#guard meetingRequestValid .supervisory 9 3 false == true
#guard meetingRequestValid .supervisory 9 2 false == false
#guard meetingRequestValid .supervisory 9 0 true == true
#guard meetingRequestValid .administrative 9 2 false == false
#guard meetingRequestValid .management 4 1 false == true
#guard requestersMayCall ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ false == false
#guard requestersMayCall ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ false == true
#guard everyThreeMonths [⟨2027, 1, 15⟩, ⟨2027, 4, 15⟩, ⟨2027, 7, 16⟩] == false
#guard termValid 72 == true
#guard mayReappoint (some 2) 2 == false
#guard mayServe false true == false
#guard castingVote true true == true
#guard organAdopted true true 6 6 3 == true
#guard organAdopted true true 6 2 2 == false

-- General meeting (Arts. 54 to 63)
#guard annualMeetingInTime ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ == true
#guard annualMeetingInTime ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ == false
#guard firstMeetingInTime true ⟨2027, 1, 4⟩ ⟨2027, 12, 31⟩ ⟨2028, 7, 1⟩ == true
#guard minorityMayRequest {} 5001 0 == true
#guard minorityMayRequest {} 5000 999 == false
#guard minorityMayRequest {} 40 1000 == true
#guard minorityMayRequest { members := 1000 } 1001 0 == true
#guard ({ votesBps := 1500 } : MinorityThresholds).valid == false
#guard noticeOk false ⟨2027, 5, 1⟩ ⟨2027, 5, 31⟩ == true
#guard noticeOk false ⟨2027, 5, 1⟩ ⟨2027, 5, 30⟩ == false
#guard noticeOk true ⟨2027, 5, 1⟩ ⟨2027, 5, 16⟩ == true
#guard accountsInspectable ⟨2027, 6, 20⟩ ⟨2027, 6, 10⟩ == true
#guard accountsInspectable ⟨2027, 6, 20⟩ ⟨2027, 6, 9⟩ == false
#guard mayDiscardMinutes ⟨2027, 6, 20⟩ ⟨2032, 6, 19⟩ == false
#guard mayDiscardMinutes ⟨2027, 6, 20⟩ ⟨2032, 6, 20⟩ == true
#guard sectorialMeetingsAllowed true false false false 501 == true
#guard sectorialMeetingsAllowed true false false false 500 == false
#guard sectorialMeetingsAllowed false true true true 9000 == false
#guard delegateTermValid 48 == true

-- Voting rights (Art. 59)
def ones (n : Nat) : List Voter := List.replicate n ⟨"member", .user, 1⟩
def council (n : Nat) : Voter := ⟨"works council", .employeeRep, n⟩
def permits : VotingContext := { nationalPermits := true }
def bank : VotingContext := { nationalPermits := true, financialOrInsurance := true }
#guard votingOk {} .oneMemberOneVote (ones 3) == true
#guard votingOk {} .activity (⟨"big", .user, 5⟩ :: ones 19) == false
#guard votingOk permits .activity (⟨"big", .user, 5⟩ :: ones 19) == true
#guard votingOk permits .activity (⟨"big", .user, 2⟩ :: ones 2) == false
#guard votingOk permits .activity (⟨"big", .user, 4⟩ :: ones 9) == false
#guard votingOk permits .activity (⟨"big", .user, 6⟩ :: ones 50) == false
#guard votingOk bank .financialActivity (⟨"big", .user, 5⟩ :: ones 19) == false
#guard votingOk bank .financialActivity (⟨"big", .user, 5⟩ :: ones 29) == true
def federation : VotingContext := { nationalPermits := true, cooperativeMajority := true }
#guard votingOk federation .cooperativeMembers (⟨"federation", .user, 40⟩ :: ones 5) == true
#guard votingOk {} .oneMemberOneVote (⟨"investor", .investor, 3⟩ :: ones 9) == true
#guard votingOk {} .oneMemberOneVote (⟨"investor", .investor, 4⟩ :: ones 9) == false
#guard votingOk {} .oneMemberOneVote (council 1 :: ones 9) == false
def worksCouncil : VotingContext := { employeeRepsPermitted := true }
#guard votingOk worksCouncil .oneMemberOneVote (council 1 :: ones 9) == true
#guard votingOk worksCouncil .oneMemberOneVote (council 2 :: ones 9) == false

-- Legal reserve and allocation (Arts. 65 to 67)
#guard reserveAllocationOk 3000000 1000000 5000000 1000000 600000 == true
#guard reserveAllocationOk 3000000 1000000 5000000 1000000 599999 == false
#guard reserveAllocationOk 3000000 3000000 5000000 0 0 == true
def subscribedTarget : Nat := reserveTargetCents .subscribedCapital 10000000
def minimumTarget : Nat := reserveTargetCents .minimumCapital 10000000
#guard reserveAllocationOk subscribedTarget 3000000 5000000 0 0 == false
#guard reserveAllocationOk minimumTarget 3000000 5000000 0 0 == true
def year2027 : YearResult :=
  { surplus := 5000000, lossesCarried := 1000000, reserveAllocation := 600000, dividends := 400000 }
#guard year2027.distributable == 3000000
#guard patronageShare 1000000 250 1000 == 250000
#guard patronageShare 1000000 250 0 == 0
#guard netAssets 9000000 4000000 3000000 == 2000000

end EuLaw.Company.SCETests
