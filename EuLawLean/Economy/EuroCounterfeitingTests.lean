import EuLawLean.Economy.EuroCounterfeiting

/-!
# Protection of the euro against counterfeiting (Regulation (EC) No 1338/2001): tests

Worked cases for `EuroCounterfeiting.lean`, checked against the consolidated text
02001R1338-20090123, Regulations 1339/2001 and 45/2009, and the operative part of C-772/21.
Shares in basis points. The persons and figures below are hypothetical.
-/

namespace EuLaw.Economy.EuroCounterfeitingTests

open EuLaw.Time EuLaw.Economy.EuroCounterfeiting

/-! ## Art. 13 and Regulations 44/2009, 45/2009 -/

-- Entry into force on publication, 4 July 2001; general application from 1 January 2002.
#guard inForce == ⟨2001, 7, 4⟩
#guard applies ⟨2001, 7, 3⟩ true == false
#guard applies ⟨2001, 7, 4⟩ true == true
#guard applies ⟨2001, 12, 31⟩ false == false
#guard applies ⟨2002, 1, 1⟩ false == true
#guard amend44InForce == ⟨2009, 1, 23⟩
#guard amend45InForce == ⟨2009, 2, 11⟩

/-! ## Art. 12 and Regulation 1339/2001 -/

-- Germany in 2002: Art. 12. A Member State not in the Annex to 974/98: Regulation 1339/2001.
#guard basis (some .germany) ⟨2002, 1, 1⟩ == .art12
#guard basis none ⟨2026, 12, 11⟩ == .reg1339
-- Croatia joined the euro on 1 January 2023.
#guard basis (some .croatia) ⟨2022, 12, 31⟩ == .reg1339
#guard basis (some .croatia) ⟨2023, 1, 1⟩ == .art12
-- Arts. 1 to 11 have effect everywhere; Art. 12 and 13 are not extended.
#guard articleHasEffect 6 && articleHasEffect 11 && !articleHasEffect 12

/-! ## Art. 1(2) -/

-- A printer fraudulently producing EUR 50 notes: point (a).
def printing : Conduct := ⟨.making, .counterfeitCash, true, false, false⟩
#guard point printing.act printing.object == some .a
#guard isCounterfeiting printing

-- A courier carrying counterfeits for a buyer, knowing they are false and meaning them to be
-- passed on: point (c).
def courier : Conduct := ⟨.transporting, .counterfeitCash, false, true, true⟩
#guard isCounterfeiting courier
-- The same courier unaware that the notes are false: not counterfeiting.
def unawareCourier : Conduct := ⟨.transporting, .counterfeitCash, false, true, false⟩
#guard !isCounterfeiting unawareCourier

-- A collector keeping a counterfeit note found in change: not listed.
def collector : Conduct := ⟨.possessing, .counterfeitCash, true, false, true⟩
#guard !isCounterfeiting collector

-- Fraudulent possession of software peculiarly adapted to make notes: point (d).
def software : Conduct := ⟨.possessing, .adaptedMeans, true, false, false⟩
#guard isCounterfeiting software
-- Fraudulent uttering of genuine notes is not counterfeiting.
#guard !isCounterfeiting ⟨.uttering, .euroCash, true, true, true⟩

/-! ## Art. 2(a) and Art. 11 -/

-- A "movie money" note with the appearance of a euro note, fraudulently altered.
def propNote : Item := ⟨.note, false, true, true, false⟩
#guard isCounterfeit propNote
-- A note printed on the official presses without authority: unauthorised, not counterfeit.
def overrun : Item := ⟨.note, true, false, false, true⟩
#guard isUnauthorisedNote overrun
#guard !isCounterfeit overrun
-- The same for a coin: Art. 11 covers notes only.
#guard !isUnauthorisedNote { overrun with medium := .coin }
#guard art11Articles.contains 4 && !art11Articles.contains 6

/-! ## Art. 2(b) and Arts. 3 to 5 -/

#guard (namedBodies .coinData).contains .nationalMint
#guard !(namedBodies .noteData).contains .nationalMint
#guard gatherer .memberState == .competentAuthority
#guard gatherer .nonMemberCountry == .ecb
#guard hasAccess .commission .note true false
#guard !hasAccess .commission .note false true
#guard hasAccess .europol .coin false true
#guard hasAccess .etsc .coin false false
#guard centreFor .coin == .cnac
#guard needsEcbAgreement .nac && !needsEcbAgreement .cnac
#guard analyst .note == .ecb && analyst .coin == .etsc
#guard mustForward true true && !mustForward true false
#guard (resultRecipients .note).contains .commission
#guard !(resultRecipients .coin).contains .commission
-- Samples requested from a batch seized for a criminal trial.
#guard sampleDuty true true == .mayTransmitPartOfBatch
#guard sampleDuty true false == .provideWithoutDelay
#guard sampleDuty false false == .noDuty
-- Transport from an NCB to the ECB without transport orders: not permitted.
#guard transportPermitted ⟨true, true, true⟩
#guard !transportPermitted ⟨true, true, false⟩
#guard listRecipients == [.ecb, .commission]

/-! ## Art. 6 -/

-- A bank receives notes for its ATMs, none suspect: must check before recirculation.
def atmFeed : Receipt := ⟨.note, true, false⟩
#guard mustCheck .creditInstitution true atmFeed
#guard !mustWithdraw .creditInstitution true atmFeed
#guard mayRecirculate .creditInstitution true atmFeed true
#guard !mayRecirculate .creditInstitution true atmFeed false
-- A casino ATM receives a suspect EUR 20 note: withdraw and hand over.
def casinoSuspect : Receipt := ⟨.note, true, true⟩
#guard mustWithdraw .secondaryAtmOperator true casinoSuspect
#guard !mayRecirculate .secondaryAtmOperator true casinoSuspect true
-- Coins taken at the casino tables are outside the ATM activity (Assumption).
#guard !mustCheck .secondaryAtmOperator true ⟨.coin, true, false⟩
-- A payment institution handling cash outside its payment activity: not covered.
#guard !mustCheck .paymentServiceProvider false atmFeed
-- A bureau de change keeps a suspect note but hands it over a week later: breach.
#guard breach .bureauDeChange true casinoSuspect true true false
#guard !breach .bureauDeChange true casinoSuspect true true true
#guard sanctionsAdequate ⟨true, true, true⟩ && !sanctionsAdequate ⟨true, false, true⟩
#guard implementedInTime ⟨2011, 12, 31⟩ && !implementedInTime ⟨2012, 1, 1⟩

-- Art. 6(1a): Bulgaria in 2025 (no euro yet): a coin sorter on the Commission list suffices;
-- from 1 January 2026, notes must follow the ECB procedures.
def sorter : CheckMethod := ⟨false, false, false, true⟩
def noteMachine : CheckMethod := ⟨false, false, true, false⟩
#guard methodCompliantIn (some .bulgaria) ⟨2025, 6, 1⟩ .coin sorter
#guard methodCompliantIn (some .bulgaria) ⟨2025, 6, 1⟩ .note noteMachine
#guard !methodCompliantIn (some .bulgaria) ⟨2026, 6, 1⟩ .note noteMachine
#guard !methodCompliantIn none ⟨2025, 6, 1⟩ .coin noteMachine
#guard derogationApplies none ⟨2009, 2, 11⟩ && !derogationApplies none ⟨2009, 2, 10⟩
#guard !derogationApplies (some .bulgaria) ⟨2026, 1, 1⟩

/-! ## C-772/21 -/

-- Inspection by a euro area NCB: 6 % of unfit notes undetected: remedy; 4 %: no duty.
#guard mustRemedy true 600
#guard !mustRemedy true 400
#guard mustRemedy true 500
#guard !mustRemedy false 900
#guard nationalRulePrecluded true

/-! ## Arts. 7 to 9 -/

#guard cooperationAreas.length == 3
#guard earlyWarningParticipant .ecb false && !earlyWarningParticipant .commission false
#guard earlyWarningParticipant .commission true
#guard infoRoute == [.nationalCentralOffice, .europolNationalUnit, .europol]
#guard agreementCompliant true && !agreementCompliant false

end EuLaw.Economy.EuroCounterfeitingTests
