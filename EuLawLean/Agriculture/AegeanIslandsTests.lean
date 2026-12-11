import EuLawLean.Agriculture.AegeanIslands

/-!
# Tests for the smaller Aegean islands, Regulation (EU) No 229/2013

Realistic cases for the definition of the smaller islands (Art. 1), the financing exclusions
(Art. 4(2)), supply aid on certificates within the forecast supply balance (Arts. 8, 9, 11, 12),
re-export and dispatch (Art. 13), penalties (Art. 14), the ceilings (Art. 18) and the dates of
Arts. 20, 21 and 24. Amounts in euro cents.
-/

namespace EuLaw.Agriculture.AegeanIslands.Tests

open EuLaw.Time
open EuLaw.Agriculture.AegeanIslands

/-! ## Art. 1 -/

-- Lesbos, Chios, Naxos: Aegean islands other than Crete and Evia.
def lesbos : Island := ⟨.other, true⟩
-- Corfu lies in the Ionian Sea.
def corfu : Island := ⟨.other, false⟩
def crete : Island := ⟨.crete, true⟩
def evia : Island := ⟨.evia, true⟩

#guard isSmallerIsland lesbos == true
#guard isSmallerIsland corfu == false
#guard isSmallerIsland crete == false
#guard isSmallerIsland evia == false

/-! ## Arts. 2 and 4 -/

#guard implementingChapter .guaranteedSupply == 3
#guard implementingChapter .localAgriculture == 4
#guard financeable .localMeasure false == true
#guard financeable .cmoTopUp false == false
-- Art. 4(2)(a): exceptional top-up justified by objective criteria.
#guard financeable .cmoTopUp true == true
#guard financeable .ruralDevelopment true == false

def fullProgramme : Programme := ⟨true, true, true, true, true, true, true, true⟩
def noConsultation : Programme := { fullProgramme with preparedAfterConsultation := false }
#guard fullProgramme.complete == true
#guard noConsultation.complete == false

/-! ## Arts. 8, 9, 11 and 12: supply aid -/

-- Durum wheat flour from mainland Greece for human consumption.
def flour : Product := ⟨true, true, true, true, .humanConsumption⟩
-- Compound feed for sheep.
def feed : Product := ⟨true, true, true, true, .animalFeed⟩
-- A damaged lot of flour.
def damagedFlour : Product := { flour with soundFairMarketable := false }
-- Third-country wheat: not a Union product.
def importedFlour : Product := { flour with unionProduct := false }

-- Balance line: 2 000 tonnes of flour with EUR 40 aid per tonne.
def flourLine : BalanceLine := ⟨1101, 2000, 4000⟩
-- Route Piraeus to Mytilene (EUR 30 per tonne), then Mytilene to a small island (EUR 15).
def flourRoute : List Leg := [⟨true, 3000⟩, ⟨false, 1500⟩]
#guard additionalCost flourRoute == 4500
#guard aidReflectsCosts flourLine flourRoute == true
#guard aidReflectsCosts flourLine [⟨true, 3000⟩] == false

-- Certificate for 300 tonnes issued to registered operator 7.
def cert : Certificate := ⟨7, true, 1101, 300⟩
def unregisteredCert : Certificate := { cert with holderRegistered := false }

-- 250 tonnes delivered, 1 500 left in the balance: EUR 10 000.
#guard supplyAid lesbos flour flourLine cert 7 250 1500 == 1000000
-- Delivery above the certificate: capped at 300 tonnes.
#guard supplyAid lesbos flour flourLine cert 7 400 1500 == 1200000
-- Balance almost exhausted: only 100 tonnes left.
#guard supplyAid lesbos flour flourLine cert 7 250 100 == 400000
-- Art. 11(1): certificate used by another operator, or held by an unregistered one.
#guard supplyAid lesbos flour flourLine cert 8 250 1500 == 0
#guard supplyAid lesbos flour flourLine unregisteredCert 7 250 1500 == 0
-- Art. 9(2), Art. 8(1), Art. 1(2).
#guard supplyAid lesbos damagedFlour flourLine cert 7 250 1500 == 0
#guard supplyAid lesbos importedFlour flourLine cert 7 250 1500 == 0
#guard supplyAid crete flour flourLine cert 7 250 1500 == 0
-- Certificate for another product code.
#guard supplyAid lesbos flour flourLine { cert with code := 2309 } 7 250 1500 == 0

-- Art. 11(2) and 12(1).
#guard security false 1000000 == 0
#guard security true 1000000 == 1000000
#guard endUser flour.use == .consumer
#guard endUser feed.use == .farmers
#guard endUser .processing == .endProcessorOrPackager
#guard passedOn 1000000 1000000 == true
#guard passedOn 1000000 600000 == false

/-! ## Art. 13 -/

-- Unprocessed flour re-sold to Turkey: aid reimbursed, no certificate.
def flourToTurkey : Shipment := ⟨.thirdCountry, false, false, false⟩
-- Cheese made on Lesbos from aided milk powder, within traditional dispatches to Athens.
def cheeseToAthens : Shipment := ⟨.restOfUnion, true, true, false⟩
-- The same cheese beyond the traditional limits.
def cheeseBeyond : Shipment := ⟨.restOfUnion, true, false, false⟩
-- Bread baked on Naxos and sent to Paros.
def breadToParos : Shipment := ⟨.smallerIsland, true, false, false⟩
-- Processed product exported to Turkey as regional trade.
def regionalExport : Shipment := ⟨.thirdCountry, true, false, true⟩

#guard reimbursementRequired flourToTurkey == true
#guard exportWithoutCertificate flourToTurkey == true
#guard reimbursementRequired cheeseToAthens == false
#guard reimbursementRequired cheeseBeyond == true
#guard reimbursementRequired breadToParos == false
#guard reimbursementRequired regionalExport == false
#guard exportRefundAllowed regionalExport == false
#guard exportRefundAllowed cheeseToAthens == false
#guard exportRefundAllowed flourToTurkey == true

/-! ## Art. 14 -/

def lateEntry : Breach := ⟨false, false, false, 1000000⟩
def fraud : Breach := { lateEntry with serious := true }
def storm : Breach := { lateEntry with exceptionalClimate := true }

#guard recovery lateEntry == 1000000
#guard registrationMeasure lateEntry == .suspend
#guard registrationMeasure fraud == .revoke
#guard recovery storm == 0
#guard registrationMeasure storm == .none

-- Certificate expired on Friday 6 March 2026: 60 days later is Tuesday 5 May 2026.
def expiry : Date := ⟨2026, 3, 6⟩
#guard suspensionEnd [] expiry == (⟨2026, 5, 5⟩ : Date).toDays
#guard mayApply [] expiry false ⟨2026, 5, 5⟩ == false
#guard mayApply [] expiry false ⟨2026, 5, 6⟩ == true
#guard mayApply [] expiry true ⟨2026, 3, 20⟩ == true
#guard securityAfterSuspension 1000000 == 1000000

/-! ## Arts. 15 and 16 -/

-- Aid for transport of island cheese to the mainland: EUR 0.20 per kg.
def cheeseTransport : Action := ⟨true, true, some 20⟩
def vagueAction : Action := ⟨true, false, none⟩
#guard cheeseTransport.defined == true
#guard vagueAction.defined == false
#guard wrongfulPaymentReimbursement 500000 350000 == 150000
#guard wrongfulPaymentReimbursement 300000 350000 == 0

/-! ## Arts. 17 and 18 -/

#guard stateAidRulesApply true true == false
#guard stateAidRulesApply true false == true
#guard deemedNotified true == true

-- EUR 7 million supply and EUR 16,93 million local measures: exactly the overall ceiling.
#guard withinCeilings 700000000 1693000000 == true
-- EUR 7,11 million supply and EUR 17 million local: above EUR 23,93 million.
#guard withinCeilings 711000000 1700000000 == false
-- EUR 7,2 million supply alone: above the supply sub-ceiling.
#guard withinCeilings 720000000 0 == false

/-! ## Arts. 20, 21 and 24 -/

#guard inForce == ⟨2013, 3, 21⟩
#guard delegationLastDay 0 == ⟨2018, 3, 20⟩
#guard delegationReportDeadline 0 == ⟨2017, 6, 20⟩
#guard oppositionDeadline 1 == ⟨2022, 12, 20⟩
#guard delegationLastDay 2 == ⟨2028, 3, 20⟩
#guard appropriationsDeadline 2027 == ⟨2026, 2, 15⟩
#guard implementationReportDeadline 2025 == ⟨2026, 9, 30⟩
#guard commissionReportDue 0 == ⟨2016, 12, 31⟩
#guard commissionReportDue 2 == ⟨2026, 12, 31⟩

-- Revocation published on 10 June 2026, with or without a later date.
#guard revocationEffective ⟨2026, 6, 10⟩ none == ⟨2026, 6, 11⟩
#guard revocationEffective ⟨2026, 6, 10⟩ (some ⟨2026, 9, 1⟩) == ⟨2026, 9, 1⟩

-- Delegated act notified on 15 January 2026: two months end on Monday 16 March 2026 (15 March is
-- a Sunday); extended, four months end on Friday 15 May 2026.
def notified : Date := ⟨2026, 1, 15⟩
#guard objectionEnd [] notified false == (⟨2026, 3, 16⟩ : Date).toDays
#guard objectionEnd [] notified true == (⟨2026, 5, 15⟩ : Date).toDays
#guard delegatedActMayEnterIntoForce [] notified ⟨2026, 3, 17⟩ false false false == true
#guard delegatedActMayEnterIntoForce [] notified ⟨2026, 3, 17⟩ true false false == false
#guard delegatedActMayEnterIntoForce [] notified ⟨2026, 2, 1⟩ false false true == true
#guard delegatedActMayEnterIntoForce [] notified ⟨2026, 6, 1⟩ false true false == false

end EuLaw.Agriculture.AegeanIslands.Tests
