import EuLawLean.Company.SocietasEuropaea

/-!
# Regulation (EC) No 2157/2001: tests

Fictitious companies run through `EuLaw.Company.SocietasEuropaea`: the four ways of formation
under Art. 2 and the SE's own subsidiary under Art. 3(2), the capital floor, the seat rules of
Arts. 7 and 64, a transfer of the registered office under Art. 8, general meeting and organ
votes, holding and merger procedures, and conversion in both directions. National options
(Art. 2(5), Art. 8(14), Art. 59(2), sector capital minima) are assumptions of the tests, not
the law of a particular Member State. No public holidays are used (`[]`), so only weekends move
the ends of periods.
-/

namespace EuLaw.Company.SocietasEuropaeaTests

open EuLaw.Time EuLaw.Company.SocietasEuropaea

def area : List String := EuLaw.Company.EEIG.eu27

-- Dates (Arts. 69 and 70)
#guard entryIntoForce == ⟨2004, 10, 8⟩
#guard reviewReportDeadline == ⟨2009, 10, 8⟩

-- Capital (Arts. 4 and 67)
#guard capitalSufficient none 12000000 == true
#guard capitalSufficient none 11999999 == false
-- A national minimum of EUR 5 million for banks (assumed) binds an SE bank seated there.
#guard capitalSufficient (some 500000000) 300000000 == false
#guard capitalSufficient (some 500000000) 500000000 == true
-- A lower national figure cannot undercut the EUR 120 000 floor.
#guard capitalSufficient (some 2500000) 5000000 == false
#guard currencyOk true true .national == false
#guard currencyOk false true .national == true
#guard currencyOk false true .euro == true

-- Participants (Art. 2)
def deAG : Participant :=
  { name := "Rhein Maschinen AG", form := .publicLimited, lawState := "DE",
    registeredOffice := "DE", headOffice := "DE" }
def deAG2 : Participant :=
  { name := "Main Logistik AG", form := .publicLimited, lawState := "DE",
    registeredOffice := "DE", headOffice := "DE" }
def frSA : Participant :=
  { name := "Loire Industries SA", form := .publicLimited, lawState := "FR",
    registeredOffice := "FR", headOffice := "FR" }
def deGmbH : Participant :=
  { name := "Ostsee Software GmbH", form := .privateLimited, lawState := "DE",
    registeredOffice := "DE", headOffice := "DE",
    establishments := [⟨.subsidiary, "AT", ⟨2022, 5, 1⟩⟩] }
def deGmbH2 : Participant :=
  { name := "Alpen Bau GmbH", form := .privateLimited, lawState := "DE",
    registeredOffice := "DE", headOffice := "DE",
    establishments := [⟨.branch, "PL", ⟨2023, 1, 10⟩⟩] }
def deGmbHyoung : Participant :=
  { name := "Neu Start GmbH", form := .privateLimited, lawState := "DE",
    registeredOffice := "DE", headOffice := "DE",
    establishments := [⟨.subsidiary, "CZ", ⟨2025, 9, 1⟩⟩] }
def nlFoundation : Participant :=
  { name := "Stichting Delta", form := .otherLegalBody, lawState := "NL",
    registeredOffice := "NL", headOffice := "NL" }
def itSpA : Participant :=
  { name := "Tessuti Lombardi SpA", form := .publicLimited, lawState := "IT",
    registeredOffice := "IT", headOffice := "IT",
    establishments := [⟨.subsidiary, "FR", ⟨2021, 3, 15⟩⟩] }
def itSpAbranch : Participant :=
  { itSpA with establishments := [⟨.branch, "FR", ⟨2015, 1, 1⟩⟩] }
def itSpArecent : Participant :=
  { itSpA with establishments := [⟨.subsidiary, "FR", ⟨2025, 6, 30⟩⟩] }
def itSrl : Participant :=
  { itSpA with name := "Tessuti Srl", form := .privateLimited }
def ieUSHead : Participant :=
  { name := "Atlantic Holdings plc", form := .publicLimited, lawState := "IE",
    registeredOffice := "IE", headOffice := "US", realLink := true }
def ref : Date := ⟨2026, 6, 1⟩

-- Merger (Art. 2(1)): companies of two Member States, not of one.
#guard Formation.eligible area {} ⟨.merger, [deAG, frSA], ref⟩ == true
#guard Formation.eligible area {} ⟨.merger, [deAG, deAG2], ref⟩ == false
-- A GmbH is not an Annex I company.
#guard Formation.eligible area {} ⟨.merger, [deGmbH, frSA], ref⟩ == false
#guard Formation.eligible area {} ⟨.merger, [deAG], ref⟩ == false

-- Holding SE (Art. 2(2)): two German GmbHs, one with an Austrian subsidiary and one with a
-- Polish branch, both held for two years.
#guard Formation.eligible area {} ⟨.holding, [deGmbH, deGmbH2], ref⟩ == true
-- With a subsidiary held for only nine months, the second company fails limb (b).
#guard Formation.eligible area {} ⟨.holding, [deGmbH, deGmbHyoung], ref⟩ == false
-- The same pair qualifies once the two years have run.
#guard Formation.eligible area {} ⟨.holding, [deGmbH, deGmbHyoung], ⟨2027, 9, 1⟩⟩ == true
-- A German AG and a French SA qualify under limb (a).
#guard Formation.eligible area {} ⟨.holding, [deAG, frSA], ref⟩ == true
-- Two purely domestic German companies do not.
#guard Formation.eligible area {} ⟨.holding, [deAG, deAG2], ref⟩ == false

-- Subsidiary SE (Art. 2(3)): a Dutch foundation and a French SA.
#guard Formation.eligible area {} ⟨.subsidiary, [nlFoundation, frSA], ref⟩ == true
#guard Formation.eligible area {} ⟨.holding, [nlFoundation, frSA], ref⟩ == false

-- Conversion (Art. 2(4)): an SpA with a French subsidiary since March 2021.
#guard Formation.eligible area {} ⟨.conversion, [itSpA], ref⟩ == true
-- A branch does not count, however old.
#guard Formation.eligible area {} ⟨.conversion, [itSpAbranch], ref⟩ == false
-- A subsidiary held for less than two years does not count yet...
#guard Formation.eligible area {} ⟨.conversion, [itSpArecent], ref⟩ == false
-- ...but does from 30 June 2027.
#guard Formation.eligible area {} ⟨.conversion, [itSpArecent], ⟨2027, 6, 30⟩⟩ == true
-- Only a public limited-liability company may convert.
#guard Formation.eligible area {} ⟨.conversion, [itSrl], ref⟩ == false
#guard Formation.eligible area {} ⟨.conversion, [itSpA, frSA], ref⟩ == false

-- Art. 2(5): an Irish plc with its head office in the United States.
#guard Formation.eligible area {} ⟨.merger, [ieUSHead, frSA], ref⟩ == false
#guard Formation.eligible area { art2_5 := ["IE"] } ⟨.merger, [ieUSHead, frSA], ref⟩ == true
#guard Formation.eligible area { art2_5 := ["IE"] }
  ⟨.merger, [{ ieUSHead with realLink := false }, frSA], ref⟩ == false

-- Art. 3(1) and (2): an existing SE takes part as a public limited-liability company, and may
-- set up a subsidiary SE alone.
def deSE : Participant :=
  { name := "Rhein Holding SE", form := .se, lawState := "DE", registeredOffice := "DE",
    headOffice := "DE" }
#guard Formation.eligible area {} ⟨.merger, [deSE, frSA], ref⟩ == true
#guard Formation.eligible area {} ⟨.subsidiaryOfSE, [deSE], ref⟩ == true
#guard Formation.eligible area {} ⟨.subsidiaryOfSE, [deAG], ref⟩ == false
#guard minimumShareholders true 2 == 1

-- Seats (Arts. 7 and 64)
#guard seatsOk area [] ⟨"LU", "Luxembourg"⟩ ⟨"LU", "Esch-sur-Alzette"⟩ == true
#guard seatsOk area ["LU"] ⟨"LU", "Luxembourg"⟩ ⟨"LU", "Esch-sur-Alzette"⟩ == false
#guard seatsOk area [] ⟨"LU", "Luxembourg"⟩ ⟨"BE", "Arlon"⟩ == false
#guard art64Stage false false false == .regularise
#guard art64Stage false true true == .suspended
#guard art64Stage false false true == .liquidate
#guard art64Stage true false true == .compliant

-- General meeting (Arts. 54 to 60)
#guard ordinaryAdopted ⟨51, 49, 300, 2⟩ == true
#guard ordinaryAdopted ⟨50, 50, 0, 0⟩ == false
-- Exactly two thirds of the votes cast suffice for an amendment.
#guard amendmentAdopted false 3000 ⟨200, 100, 0, 0⟩ == true
#guard amendmentAdopted false 3000 ⟨199, 101, 0, 0⟩ == false
-- Art. 59(2) option: a simple majority if at least half of the capital is represented.
#guard amendmentAdopted true 6000 ⟨60, 40, 0, 0⟩ == true
#guard amendmentAdopted true 4000 ⟨60, 40, 0, 0⟩ == false
-- Art. 60: the preference shareholders' class vote fails.
#guard withClassVotes (amendmentAdopted false 0) ⟨800, 100, 0, 0⟩ [⟨10, 20, 0, 0⟩] == false
#guard withClassVotes (amendmentAdopted false 0) ⟨800, 100, 0, 0⟩ [⟨30, 10, 0, 0⟩] == true
#guard annualMeetingInTime ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ == true
#guard annualMeetingInTime ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ == false
#guard firstMeetingInTime true ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 8, 31⟩ == true
#guard firstMeetingInTime false ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 8, 31⟩ == false
#guard mayRequest 1000 1000 == true
#guard mayRequest 1000 999 == false
#guard mayRequest 500 600 == true
#guard requestThresholdValid 1500 == false
#guard authorityMayIntervene ⟨2026, 1, 10⟩ ⟨2026, 3, 11⟩ false == true
#guard authorityMayIntervene ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩ false == false

-- Transfer of the registered office from Germany to the Netherlands (Art. 8).
-- Proposal published on Monday 2 March 2026: the two months end on Saturday 2 May, moved to
-- Monday 4 May (Reg. 1182/71), so the decision may be taken from 5 May.
def move : Transfer :=
  { origin := "DE", destination := "NL", proposalPublished := ⟨2026, 3, 2⟩,
    documentsAvailable := ⟨2026, 3, 2⟩, meeting := ⟨2026, 5, 5⟩, vote := ⟨700, 300, 0, 0⟩,
    capitalRepresentedBps := 6500 }
#guard move.decisionValid [] area {} == true
#guard { move with meeting := ⟨2026, 5, 4⟩ }.decisionValid [] area {} == false
-- Documents made available on 10 April: less than a month before the 5 May meeting.
#guard { move with documentsAvailable := ⟨2026, 4, 10⟩ }.decisionValid [] area {} == false
-- Art. 8(15): insolvency proceedings bar the transfer.
#guard { move with insolvencyProceedings := true }.decisionValid [] area {} == false
#guard { move with destination := "DE" }.decisionValid [] area {} == false
#guard { move with destination := "CH" }.decisionValid [] area {} == false
-- 65 % of votes cast is short of two thirds, unless the Art. 59(2) option applies.
#guard { move with vote := ⟨65, 35, 0, 0⟩ }.decisionValid [] area {} == false
#guard { move with vote := ⟨65, 35, 0, 0⟩ }.decisionValid [] area
  { simpleMajorityStates := ["DE"] } == true
-- Art. 8(14): an opposition on 30 April is in time; one on 5 May is not.
def opts14 : TransferOptions := { oppositionStates := ["DE"] }
#guard { move with opposition := some ⟨2026, 4, 30⟩ }.certificate [] area opts14 true == false
#guard { move with opposition := some ⟨2026, 5, 5⟩ }.certificate [] area opts14 true == true
#guard { move with opposition := some ⟨2026, 4, 30⟩ }.certificate [] area {} true == true
#guard move.certificate [] area {} false == false
#guard mayRegisterNewOffice true false == false
#guard oldRegistrationMayBeDeleted true false == false
#guard mayRelyOnOldOffice false false == true
#guard mayRelyOnOldOffice false true == false
#guard officeForCause "DE" "NL" ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ == "DE"
#guard officeForCause "DE" "NL" ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ == "NL"
#guard proposalComplete transferParticulars == true
#guard proposalComplete [.newOffice, .statutes, .timetable] == false

-- Name, registration, publication (Arts. 11, 12, 14 and 16)
#guard nameLawful true ⟨2010, 1, 1⟩ "Rhein Holding SE" == true
#guard nameLawful true ⟨2010, 1, 1⟩ "SE Rhein Holding" == true
#guard nameLawful true ⟨2010, 1, 1⟩ "Rhein Holding" == false
#guard nameLawful false ⟨2010, 1, 1⟩ "SE Consulting GmbH" == false
#guard nameLawful false ⟨1999, 4, 1⟩ "SE Consulting GmbH" == true
#guard nameLawful false ⟨2010, 1, 1⟩ "SEO Consulting GmbH" == true
#guard mayRegister false .periodExpired false true == true
#guard mayRegister false .pending false false == false
-- A State using Art. 7(3) of the Directive: an expired period is not enough where a
-- participating company had participation rules.
#guard mayRegister true .periodExpired false true == false
#guard mayRegister true .agreement true true == true
#guard mayRegister true .periodExpired false false == true
-- C-706/22: no later negotiations for a holding SE formed without employees.
#guard subsequentNegotiationsRequired ⟨.holding, false, false, false⟩ == some false
#guard subsequentNegotiationsRequired ⟨.merger, false, false, false⟩ == none
#guard Date.ofDays (opoceDeadline [] ⟨2026, 1, 31⟩) == ⟨2026, 3, 2⟩
#guard promotersLiable false false == true
#guard promotersLiable true false == false
#guard hasLegalPersonality ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ == false

-- Merger procedure (Arts. 17 to 31)
#guard mergerRegime .acquisition 10000 == .whollyOwned
#guard mergerRegime .acquisition 9200 == .ninetyPercent
#guard mergerRegime .acquisition 8000 == .standard
#guard mergerRegime .newCompany 10000 == .standard
#guard (mergerParticulars .whollyOwned).length == 6
#guard (mergerParticulars .standard).length == 9
#guard expertReportRequired .whollyOwned true == false
#guard expertReportRequired .ninetyPercent false == false
#guard ceasesToExist .newCompany true == true
-- Certificate issued on Friday 27 February 2026: six months end on Thursday 27 August.
#guard certificateInTime [] ⟨2026, 2, 27⟩ ⟨2026, 8, 27⟩ == true
#guard certificateInTime [] ⟨2026, 2, 27⟩ ⟨2026, 8, 28⟩ == false
#guard mergerMayRegister [true, true] true .agreement == true
#guard mergerMayRegister [true, false] true .agreement == false
#guard mayBeDeclaredNull true == false

-- Holding SE (Arts. 32 and 33)
#guard minimumProportionValid 5000 == false
#guard minimumProportionValid 5001 == true
#guard holdingFormed 5100 [(60, 100), (51, 100)] true true == true
#guard holdingFormed 5100 [(60, 100), (50, 100)] true true == false
#guard holdingFormed 5100 [(60, 100), (51, 100)] false true == false
#guard Date.ofDays (contributionPeriodEnd [] ⟨2026, 9, 30⟩) == ⟨2026, 12, 30⟩
#guard Date.ofDays (furtherMonthEnd [] ⟨2027, 1, 8⟩) == ⟨2027, 2, 8⟩
#guard draftPublishedInTime ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ == true
#guard draftPublishedInTime ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ == false

-- Conversion (Arts. 37 and 66)
#guard conversionOk ⟨2026, 3, 1⟩ ⟨2026, 4, 15⟩ 900000000 500000000 100000000 true == true
#guard conversionOk ⟨2026, 3, 1⟩ ⟨2026, 4, 15⟩ 550000000 500000000 100000000 true == false
#guard conversionOk ⟨2026, 3, 1⟩ ⟨2026, 4, 15⟩ 900000000 500000000 100000000 false == false
#guard reconversionAllowed ⟨2024, 1, 15⟩ ⟨2026, 1, 15⟩ 2 == true
#guard reconversionAllowed ⟨2024, 1, 15⟩ ⟨2026, 1, 14⟩ 2 == false
#guard reconversionAllowed ⟨2024, 1, 15⟩ ⟨2026, 6, 1⟩ 1 == false
#guard reconversionOk ⟨2024, 1, 15⟩ ⟨2026, 4, 1⟩ ⟨2026, 5, 20⟩ 2 20000000 15000000 == true

-- Organs (Arts. 38 to 50)
#guard termValid 72 == true
#guard termValid 73 == false
#guard termValid 0 == false
#guard mayReappoint none 5 == true
#guard mayReappoint (some 2) 2 == false
#guard managementAppointer false == .supervisoryOrgan
def board : List Member :=
  [⟨"A", .generalMeeting⟩, ⟨"B", .generalMeeting⟩, ⟨"C", .statutes⟩,
   ⟨"D", .employees⟩, ⟨"E", .employees⟩, ⟨"F", .employees⟩]
-- Half of the six members are employee representatives: only A or B may chair.
#guard chairEligible board ⟨"A", .generalMeeting⟩ == true
#guard chairEligible board ⟨"C", .statutes⟩ == false
#guard chairEligible board ⟨"D", .employees⟩ == false
#guard chairEligible (board.take 5) ⟨"D", .employees⟩ == true
#guard incompatibilityOk ["X", "Y"] ["Z", "W"] [] == true
#guard incompatibilityOk ["X", "Z"] ["Z", "W"] [] == false
#guard incompatibilityOk ["X", "Z"] ["Z", "W"] ["Z"] == true
#guard administrativeSizeOk 2 true none none == false
#guard administrativeSizeOk 3 true none none == true
#guard administrativeSizeOk 9 false (some 3) (some 7) == false
#guard everyThreeMonths [⟨2026, 1, 15⟩, ⟨2026, 4, 15⟩, ⟨2026, 7, 10⟩] == true
#guard everyThreeMonths [⟨2026, 1, 15⟩, ⟨2026, 4, 16⟩] == false
#guard mayServe false true == false
#guard castingVote true true == true
#guard castingVote true false == false
-- Quorum: 4 of 9 members present is not enough.
#guard organAdopted true true 9 4 4 == false
#guard organAdopted true true 9 5 3 == true
#guard organAdopted true true 9 6 3 == true
#guard organAdopted true false 9 6 3 == false

-- Sources (Art. 9)
#guard governingSource (fun s => s == .nationalPLCLaw || s == .statutesAsPLC) ==
  some .nationalPLCLaw

end EuLaw.Company.SocietasEuropaeaTests
