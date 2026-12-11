import EuLawLean.CivilJustice.BrusselsIIb

/-!
# Brussels IIb Regulation 2019/1111: tests

Cross-border divorces, custody and access cases and child abductions; one case follows the
facts of C-395/23 (simplified). Persons are fictitious.
-/

namespace EuLaw.CivilJustice.BrusselsIIb.Tests

open EuLaw.CivilJustice.BrusselsIIb
open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Seisure)
open EuLaw.CivilJustice.BrusselsIa.Country

-- Application in time (Arts. 100 and 105)

#guard entryIntoForce == ⟨2019, 7, 22⟩
#guard appliesFrom 103 == ⟨2019, 7, 22⟩
#guard appliesFrom 3 == ⟨2022, 8, 1⟩
#guard regime ⟨2022, 8, 1⟩ == .brusselsIIb
#guard regime ⟨2022, 7, 31⟩ == .reg2201_2003
#guard regime ⟨2026, 12, 11⟩ == .brusselsIIb

-- Denmark is not bound (recital 96); Ireland is (recital 95)

#guard boundStates.length == 26
#guard bound IE && bound DE && bound .LT
#guard !bound DK && !bound UK && !bound CH

-- Scope and ages (Arts. 1, 2 and 22)

#guard Matter.divorce.inScope
#guard (Matter.parentalResponsibility .placement).inScope
#guard !Matter.maintenance.inScope && !Matter.notListed.inScope
#guard isChild 17 && !isChild 18
#guard returnProcedureAge 15 && !returnProcedureAge 16
#guard wrongful true true && !wrongful true false

-- Art. 3: a French applicant who moved to Germany in January 2024, filing in August 2024

def anna : Spouse := { habitualResidence := DE, residentSince := ⟨2024, 1, 15⟩, nationalities := [FR] }
def ben : Spouse := { habitualResidence := FR, residentSince := ⟨2015, 3, 1⟩, nationalities := [FR] }
def caseAugust : DivorceCase := { applicant := anna, respondent := ben, filed := ⟨2024, 8, 1⟩ }

-- six and a half months, but not a German national: no Art. 3(a)(vi) in Germany
#guard art3Grounds caseAugust DE == []
-- France: respondent's residence (iii) and common nationality (b)
#guard art3Grounds caseAugust FR == [.respondentResident, .commonNationality]
#guard art3States caseAugust == [FR]

-- the same facts with a German applicant: Art. 3(a)(vi) applies in Germany
def greta : Spouse := { anna with nationalities := [DE] }
def caseGerman : DivorceCase := { caseAugust with applicant := greta }
#guard art3Grounds caseGerman DE == [.applicantSixMonthsNational]
-- five months only: no ground
#guard art3Grounds { caseGerman with filed := ⟨2024, 6, 14⟩ } DE == []
#guard art3Grounds { caseGerman with filed := ⟨2024, 7, 15⟩ } DE == [.applicantSixMonthsNational]

-- Art. 3(a)(v): the French applicant may file in Germany from the anniversary
#guard art3Grounds { caseAugust with filed := ⟨2025, 1, 14⟩ } DE == []
#guard art3Grounds { caseAugust with filed := ⟨2025, 1, 15⟩ } DE == [.applicantOneYear]
#guard art3Grounds { caseGerman with filed := ⟨2025, 1, 15⟩ } DE ==
  [.applicantOneYear, .applicantSixMonthsNational]

-- Art. 2(3): domicile replaces nationality for Ireland
def ciara : Spouse := { habitualResidence := IE, residentSince := ⟨2024, 1, 1⟩, nationalities := [PL], irishDomicile := true }
def dara : Spouse := { habitualResidence := IE, residentSince := ⟨2024, 1, 1⟩, nationalities := [IE] }
def caseIrish (s : Spouse) : DivorceCase := { applicant := s, respondent := ben, filed := ⟨2024, 7, 15⟩ }
#guard art3Grounds (caseIrish ciara) IE == [.applicantSixMonthsNational]
#guard art3Grounds (caseIrish dara) IE == []

-- Art. 3(a)(iv): joint application in the State of either spouse
#guard art3Grounds { caseAugust with joint := true } DE == [.jointEither]

-- Art. 3(a)(ii): last common habitual residence
#guard art3Grounds { caseAugust with lastCommonResidence := some BE, oneStillResides := true } BE ==
  [.lastCommonResidence]

-- Denmark has no Art. 3 jurisdiction even where both spouses live there
def dkSpouse : Spouse := { habitualResidence := DK, residentSince := ⟨2010, 1, 1⟩, nationalities := [DK] }
#guard art3Grounds { applicant := dkSpouse, respondent := dkSpouse, filed := ⟨2025, 1, 1⟩ } DK == []

-- Art. 6: residual jurisdiction
def usA : Spouse := { habitualResidence := US, residentSince := ⟨2010, 1, 1⟩, nationalities := [US] }
def usB : Spouse := { habitualResidence := CH, residentSince := ⟨2010, 1, 1⟩, nationalities := [US] }
def caseAbroad : DivorceCase := { applicant := usA, respondent := usB, filed := ⟨2025, 1, 1⟩ }
#guard art3States caseAbroad == []
#guard residualDivorce caseAbroad FR
-- a respondent with German nationality can be sued under national rules only in Germany
def caseGermanRespondent : DivorceCase :=
  { caseAbroad with respondent := { usB with nationalities := [US, DE] } }
#guard !residualDivorce caseGermanRespondent FR
#guard residualDivorce caseGermanRespondent DE
#guard !residualDivorce caseAugust FR
#guard !residualDivorce caseAbroad DK

-- Arts. 4 and 5
#guard counterclaimJurisdiction true .legalSeparation
#guard !counterclaimJurisdiction true .maintenance
#guard conversionJurisdiction true true && !conversionJurisdiction true false

-- Parental responsibility: C-395/23 (child in Germany, shares in Bulgarian immovable property)

def childDE : Child := { habitualResidence := some DE, present := DE, nationalities := [BG] }
def caseProperty : PRCase := { child := childDE, seised := ⟨2023, 3, 1⟩ }
#guard (Matter.parentalResponsibility .propertyProtection).inScope
#guard caseProperty.bases [] DE == [.art7]
#guard caseProperty.bases [] BG == []
#guard urgentMeasures BG childDE [BG]
#guard !caseProperty.residual []

-- Art. 8: lawful move from France to Spain on 10 March 2025; the father stays in France

def move : AccessMove :=
  { former := FR, movedOn := ⟨2025, 3, 10⟩, lawful := true, modifiesAccessDecision := true,
    holderStillResident := true }
def childES : Child := { habitualResidence := some ES, present := ES }
def caseAccess (d : Date) : PRCase := { child := childES, seised := d, accessMove := some move }
#guard (caseAccess ⟨2025, 6, 10⟩).bases [] FR == [.art8]
#guard (caseAccess ⟨2025, 6, 10⟩).bases [] ES == []
#guard (caseAccess ⟨2025, 6, 11⟩).bases [] FR == []
#guard (caseAccess ⟨2025, 6, 11⟩).bases [] ES == [.art7]
-- Art. 8(2): the father took part in Spanish proceedings without contesting jurisdiction
#guard ({ caseAccess ⟨2025, 5, 1⟩ with accessMove := some { move with holderAcceptedNewCourts := true } }).bases [] ES == [.art7]
-- an unlawful move: no Art. 8
#guard ({ caseAccess ⟨2025, 5, 1⟩ with accessMove := some { move with lawful := false } }).bases [] FR == []
-- a holiday on 10 June 2025 extends the period to 11 June (Reg 1182/71, Art. 3(4))
#guard (caseAccess ⟨2025, 6, 11⟩).bases [⟨2025, 6, 10⟩] FR == [.art8]

-- Art. 9: child taken from Italy to Austria; the mother learnt the whereabouts on 1 February 2024

def abd : Abduction := { origin := IT, knowledge := ⟨2024, 2, 1⟩, settled := true }
def childAT : Child := { habitualResidence := some AT, present := AT }
def caseAbd (d : Date) (a : Abduction) : PRCase := { child := childAT, seised := d, abduction := some a }
-- within the first year: Italy keeps jurisdiction, Austria has none
#guard (caseAbd ⟨2024, 12, 1⟩ abd).bases [] IT == [.art9]
#guard (caseAbd ⟨2024, 12, 1⟩ abd).bases [] AT == []
-- after a year, settled, no return application (Art. 9(b)(i)): jurisdiction passes to Austria
#guard (caseAbd ⟨2025, 3, 1⟩ abd).bases [] IT == []
#guard (caseAbd ⟨2025, 3, 1⟩ abd).bases [] AT == [.art7]
-- a return application lodged in time keeps Italian jurisdiction
#guard (caseAbd ⟨2025, 3, 1⟩ { abd with returnApplication := some ⟨2024, 3, 1⟩ }).bases [] IT == [.art9]
-- a return application lodged after the year does not
#guard (caseAbd ⟨2025, 3, 1⟩ { abd with returnApplication := some ⟨2025, 2, 10⟩ }).bases [] AT == [.art7]
-- Art. 9(a): acquiescence ends retention at once
#guard (caseAbd ⟨2024, 5, 1⟩ { abd with allAcquiesced := true }).bases [] AT == [.art7]
-- not settled: Italy retains
#guard (caseAbd ⟨2025, 3, 1⟩ { abd with settled := false }).bases [] IT == [.art9]

-- Art. 10: choice of the German courts for a child living in Poland

def childPL : Child := { habitualResidence := some PL, present := PL, nationalities := [PL] }
def acceptDE : Choice :=
  { state := DE, mode := .acceptance, holderResident := true, allHolders := true, informed := true,
    bestInterests := true }
def agreeDE : Choice := { acceptDE with mode := .agreement, formAndTiming := true }
#guard ({ child := childPL, seised := ⟨2025, 1, 1⟩, choice := some acceptDE } : PRCase).bases [] DE == [.art10]
#guard ({ child := childPL, seised := ⟨2025, 1, 1⟩, choice := some acceptDE } : PRCase).bases [] PL == []
#guard ({ child := childPL, seised := ⟨2025, 1, 1⟩, choice := some agreeDE } : PRCase).bases [] DE == [.art10]
#guard ({ child := childPL, seised := ⟨2025, 1, 1⟩, choice := some agreeDE } : PRCase).bases [] PL == [.art7]
-- no substantial connection with France: no Art. 10
#guard ({ child := childPL, seised := ⟨2025, 1, 1⟩, choice := some { agreeDE with state := FR, holderResident := false } } : PRCase).bases [] FR == []
-- agreement without the written form of Art. 10(2)
#guard ({ child := childPL, seised := ⟨2025, 1, 1⟩, choice := some { agreeDE with formAndTiming := false } } : PRCase).bases [] DE == []

-- Art. 11: habitual residence cannot be established; Art. 14: residual
def childNL : Child := { habitualResidence := none, present := NL }
#guard ({ child := childNL, seised := ⟨2025, 1, 1⟩ } : PRCase).bases [] NL == [.art11]
def childUS : Child := { habitualResidence := some US, present := US }
#guard ({ child := childUS, seised := ⟨2025, 1, 1⟩ } : PRCase).residual []
#guard !({ child := childNL, seised := ⟨2025, 1, 1⟩ } : PRCase).residual []

-- Art. 12: transfer
#guard Date.ofDays (art12AcceptanceEnd [] ⟨2025, 3, 3⟩) == ⟨2025, 4, 14⟩
#guard Date.ofDays (art12ContinuationEnd [] ⟨2025, 3, 3⟩) == ⟨2025, 4, 21⟩
#guard mayTransfer false true true { nationality := true }
#guard !mayTransfer true true true { nationality := true }
#guard !mayTransfer false true true {}

-- Art. 20: lis pendens

def sFR : Pending := { seisure := { state := FR, moment := 5 } }
def sDE : Pending := { seisure := { state := DE, moment := 3 } }
def sAT15 : Pending := { seisure := { state := AT, moment := 1 }, solelyArt15 := true }
#guard ({ pending := [sFR, sDE], matrimonial := true } : Parallel).proceeding == some sDE
#guard ({ pending := [sFR, sDE], matrimonial := true } : Parallel).mustStay sFR
-- Art. 20(2): a court seised only for urgent measures does not count
#guard ({ pending := [sFR, sDE, sAT15], matrimonial := false } : Parallel).proceeding == some sDE
#guard ({ pending := [sFR, sDE, sAT15], matrimonial := true } : Parallel).proceeding == some sAT15
-- Art. 20(4): the French court, with exclusive Art. 10 jurisdiction, proceeds although seised later
#guard ({ pending := [sFR, sDE], matrimonial := false, exclusiveArt10 := some FR } : Parallel).proceeding == some sFR
#guard ({ pending := [sDE], matrimonial := false, exclusiveArt10 := some FR } : Parallel).proceeding == some sDE

-- Chapter III: return proceedings

-- received Friday 7 March 2025: acknowledgement by Friday 14 March (Art. 23(2))
#guard Date.ofDays (acknowledgementEnd [] ⟨2025, 3, 7⟩) == ⟨2025, 3, 14⟩
-- seised Monday 3 March 2025: decision by Monday 14 April (Art. 24(2))
#guard Date.ofDays (firstInstanceEnd [] ⟨2025, 3, 3⟩) == ⟨2025, 4, 14⟩
#guard Date.ofDays (firstInstanceEnd [⟨2025, 4, 14⟩] ⟨2025, 3, 3⟩) == ⟨2025, 4, 15⟩
#guard Date.ofDays (appealEnd [] ⟨2025, 5, 2⟩) == ⟨2025, 6, 13⟩
#guard timely (firstInstanceEnd [] ⟨2025, 3, 3⟩) ⟨2025, 4, 14⟩ false
#guard !timely (firstInstanceEnd [] ⟨2025, 3, 3⟩) ⟨2025, 4, 15⟩ false
#guard timely (firstInstanceEnd [] ⟨2025, 3, 3⟩) ⟨2025, 6, 1⟩ true
-- Art. 28(2)
#guard reasonsMayBeRequested [] ⟨2025, 3, 3⟩ ⟨2025, 4, 15⟩ false
#guard !reasonsMayBeRequested [] ⟨2025, 3, 3⟩ ⟨2025, 4, 14⟩ false
#guard !reasonsMayBeRequested [] ⟨2025, 3, 3⟩ ⟨2025, 5, 1⟩ true
-- Art. 29
#guard Date.ofDays (art29TransmissionEnd [] ⟨2025, 1, 31⟩) == ⟨2025, 2, 28⟩
#guard art29SeisingInTime [] ⟨2025, 1, 10⟩ ⟨2025, 4, 10⟩
#guard !art29SeisingInTime [] ⟨2025, 1, 10⟩ ⟨2025, 4, 11⟩
#guard art29Applies [.graveRisk] && art29Applies [.graveRisk, .childObjects]
#guard !art29Applies [.graveRisk, .otherGround] && !art29Applies []
-- Art. 27(3)
#guard !refusalForGraveRiskAllowed [.graveRisk] true
#guard refusalForGraveRiskAllowed [.graveRisk] false
#guard refusalForGraveRiskAllowed [.graveRisk, .childObjects] true

-- Recognition in matrimonial matters (Arts. 38, 69, 70)

#guard !({} : MatrimonialRecognition).refused
#guard ({ publicPolicy := true } : MatrimonialRecognition).refused
#guard ({ defaultOfAppearance := true, servedInTime := false } : MatrimonialRecognition).refused
#guard !({ defaultOfAppearance := true, servedInTime := false, acceptedUnequivocally := true } : MatrimonialRecognition).refused
#guard !({ forumLawDisallows := true, originJurisdictionDoubted := true } : MatrimonialRecognition).refused

-- Parental responsibility (Arts. 39, 41, 43, 50)

#guard ({} : PRRecognition).recognition == .recognise
#guard ({ childNotHeard := true } : PRRecognition).recognition == .mayRefuse
#guard ({ childNotHeard := true, seriousGrounds := true } : PRRecognition).recognition == .recognise
#guard ({ childNotHeard := true, onlyPropertyNotRequired := true } : PRRecognition).recognition == .recognise
#guard ({ infringedNotHeard := true } : PRRecognition).recognition == .mustRefuse
#guard ({ art82NotComplied := true } : PRRecognition).enforcement == .mustRefuse
#guard !({ publicPolicy := true, childNotHeard := true } : PRRecognition).privilegedRefused
#guard ({ irreconcilableLaterForum := true } : PRRecognition).privilegedRefused

-- Art. 34: enforcement without a declaration of enforceability
def req : EnforcementRequest := { enforceableInOrigin := true, authenticCopy := true, certificate := true }
#guard req.enforced {} false
#guard !({ req with certificate := false } : EnforcementRequest).enforced {} false
#guard req.enforced { childNotHeard := true } false
#guard !req.enforced { childNotHeard := true } true
#guard !req.enforced { publicPolicy := true } false

-- Art. 68: authentic instruments and agreements
#guard !instrumentMatrimonialRefused false false false
#guard instrumentPROutcome false false false false true == .mayRefuse
#guard instrumentPROutcome false true false false false == .mustRefuse

end EuLaw.CivilJustice.BrusselsIIb.Tests
