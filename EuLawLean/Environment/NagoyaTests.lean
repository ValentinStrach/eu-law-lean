import EuLawLean.Environment.Nagoya

/-! Tests for Regulation (EU) No 511/2014 (Nagoya Protocol compliance by users), original text
32014R0511 (no amending act recorded). -/

namespace EuLaw.Environment.Nagoya

open EuLaw.Time

-- Art. 17: dates.
#guard entryIntoForce == ⟨2014, 6, 9⟩
#guard appliesFrom 4 == ⟨2015, 10, 12⟩
#guard appliesFrom 7 == ⟨2015, 10, 12⟩
#guard appliesFrom 9 == ⟨2015, 10, 12⟩
#guard appliesFrom 5 == ⟨2014, 10, 12⟩
#guard appliesFrom 11 == npInForceUnion

-- Art. 16: report cycle.
#guard msReportDue 0 == ⟨2017, 6, 11⟩
#guard msReportDue 1 == ⟨2022, 6, 11⟩
#guard commissionReportDue 1 == ⟨2023, 6, 11⟩

-- Art. 2: scope. A Brazilian plant sample accessed in 2016 under Brazilian ABS law.
def plant2016 : Resource := ⟨.geneticResource, true, ⟨2016, 3, 1⟩, true, true, false⟩
#guard plant2016.inScope
-- The same sample accessed in 2013, before the Protocol entered into force for the Union.
def plant2013 : Resource := { plant2016 with accessed := ⟨2013, 5, 1⟩ }
#guard !plant2013.inScope
-- Boundary: accessed on 12 October 2014 is in scope, on 11 October 2014 not.
def plantDay0 : Resource := { plant2016 with accessed := ⟨2014, 10, 12⟩ }
def plantDayBefore : Resource := { plant2016 with accessed := ⟨2014, 10, 11⟩ }
#guard plantDay0.inScope
#guard !plantDayBefore.inScope
-- Wheat from the ITPGRFA multilateral system (specialised instrument).
def wheatMLS : Resource := { plant2016 with specialisedInstrument := true }
#guard !wheatMLS.inScope
-- Acquired in a Party without ABS legislation (Art. 2(4)).
def noLaw : Resource := { plant2016 with partyABSApplies := false }
#guard !noLaw.inScope
-- Acquired in a non-Party: not "access" (Art. 3(3)).
def nonParty : Resource := { plant2016 with accessedInParty := false }
#guard !nonParty.inScope
-- Traditional knowledge needs no sovereign rights flag.
def tk : Resource := ⟨.traditionalKnowledge, false, ⟨2018, 1, 1⟩, true, true, true⟩
#guard tk.inScope
-- A genetic resource not under sovereign rights (e.g. high seas) is outside.
def highSeas : Resource := { plant2016 with sovereignRights := false }
#guard !highSeas.inScope

-- Art. 3(8): illegal access.
#guard (Provider.mk true true false).illegallyAccessed
#guard !(Provider.mk true false false).illegallyAccessed
#guard !(Provider.mk false true false).illegallyAccessed

-- Art. 4(3): information sets.
def withIrcc : DDInfo := ⟨true, true, false, false, false, false, false, false, true, true, true⟩
def irccNoMatContent : DDInfo := { withIrcc with irccMatContent := false }
def noIrccFull : DDInfo := ⟨false, false, true, true, true, true, true, true, true, true, true⟩
def noIrccNoPermit : DDInfo := { noIrccFull with permit := false }
def noIrccPermitNotNeeded : DDInfo := { noIrccNoPermit with permitApplicable := false }
def noIrccNoMatText : DDInfo := { noIrccFull with mat := false }
#guard withIrcc.art4_3
#guard !irccNoMatContent.art4_3
#guard noIrccFull.art4_3
#guard !noIrccNoPermit.art4_3
#guard noIrccPermitNotNeeded.art4_3
#guard !noIrccNoMatText.art4_3
-- Art. 7(2): the certificate alone suffices; (b) needs only that terms were established.
#guard irccNoMatContent.art7_2
#guard noIrccNoMatText.art7_2
#guard !noIrccNoPermit.art7_2

-- Art. 4(4) and (7): sources.
def fromCollection : Conduct := ⟨noIrccNoPermit, .registeredCollection, true, true, true⟩
def fromCollectionNotKept : Conduct := { fromCollection with kept := false }
def pgrfa : Conduct := ⟨noIrccNoPermit, .pgrfaSMTA, false, true, false⟩
def otherIncomplete : Conduct := { fromCollection with source := .other }
def otherNoTransfer : Conduct := ⟨noIrccFull, .other, true, true, false⟩
def otherNoSubsequent : Conduct := ⟨noIrccFull, .other, true, false, false⟩
#guard fromCollection.dueDiligence
#guard !fromCollectionNotKept.dueDiligence
#guard pgrfa.dueDiligence
#guard !otherIncomplete.dueDiligence
#guard !otherNoTransfer.dueDiligence
#guard otherNoSubsequent.dueDiligence

-- Art. 4(2) and (5).
#guard art4_2 false false
#guard !art4_2 true false
#guard art4_5 true true false
#guard art4_5 true false true
#guard !art4_5 true false false

-- Arts. 4 and 17(3): infringements.
def careless : User := { witness with conduct := otherIncomplete }
#guard careless.infringesArt4 ⟨2016, 1, 1⟩
#guard !careless.infringesArt4 ⟨2015, 10, 11⟩
#guard careless.infringesArt4 ⟨2015, 10, 12⟩
def carelessOld : User := { careless with resource := plant2013 }
#guard !carelessOld.infringesArt4 ⟨2016, 1, 1⟩
#guard !witness.infringesArt4 ⟨2016, 1, 1⟩

-- Art. 4(6): utilisation ended 30 June 2020; keep until 30 June 2040 inclusive.
#guard mustKeep ⟨2020, 6, 30⟩ ⟨2040, 6, 30⟩
#guard !mustKeep ⟨2020, 6, 30⟩ ⟨2040, 7, 1⟩
#guard mustKeep ⟨2020, 6, 30⟩ ⟨2030, 1, 1⟩

-- Art. 4(8): a pathogen first utilised on 2 March 2026 (Monday).
def outbreak : PathogenCase := ⟨⟨2026, 3, 2⟩, none, none⟩
-- Three months: 2 June 2026, a Tuesday.
#guard outbreak.deadline [] == (Date.mk 2026 6 2).toDays
-- Threat ended on 10 March 2026: one month gives 10 April 2026 (a Friday), earlier.
def outbreakEnded : PathogenCase := { outbreak with threatEnded := some ⟨2026, 3, 10⟩ }
#guard outbreakEnded.deadline [] == (Date.mk 2026 4 10).toDays
-- Threat ended on 20 May 2026: one month (22 June) is later, so 2 June prevails.
def outbreakLate : PathogenCase := { outbreak with threatEnded := some ⟨2026, 5, 20⟩ }
#guard outbreakLate.deadline [] == (Date.mk 2026 6 2).toDays
-- Market approval requested on 15 April 2026: obligations apply at once.
def outbreakMarket : PathogenCase := { outbreak with marketRequest := some ⟨2026, 4, 15⟩ }
#guard outbreakMarket.deadline [] == (Date.mk 2026 4 15).toDays
#guard outbreakEnded.mustDiscontinue [] false ⟨2026, 4, 13⟩
#guard !outbreakEnded.mustDiscontinue [] false ⟨2026, 4, 10⟩
#guard !outbreakEnded.mustDiscontinue [] true ⟨2026, 4, 13⟩
#guard !mayClaimExclusiveRights false true false
#guard mayClaimExclusiveRights false false true
#guard mayClaimExclusiveRights true true false

-- Art. 5: register of collections.
def culture : Collection := ⟨true, true, true, false, false, true⟩
def cultureNoIds : Collection := { culture with identifiersPossible := true }
#guard culture.meetsCriteria
#guard !cultureNoIds.meetsCriteria
#guard includedOnRequest true culture
#guard !includedOnRequest false culture
#guard Verification.shortfallEvidence.remedialActions
#guard listedAfter true .meets
#guard !listedAfter true .noLongerComplies

-- Art. 7.
#guard declarationRequired .researchFunding true false true
#guard !declarationRequired .researchFunding true false false
#guard declarationRequired .finalDevelopment false true true
#guard !declarationRequired .finalDevelopment true false true
#guard recipients false == [.clearingHouse, .commission]
#guard recipients true == [.clearingHouse, .commission, .providerAuthority]
#guard finalDeclarationOk true noIrccNoMatText
#guard !finalDeclarationOk false withIrcc

-- Art. 8.
#guard (BestPracticeApplication.mk true true true true).recognised
#guard !(BestPracticeApplication.mk true true true false).recognised
#guard withdrawn false true
#guard !withdrawn false false

-- Arts. 9 to 11.
#guard checkGrounds true true == [.plan, .substantiatedConcern]
#guard checkGrounds false true == [.substantiatedConcern]
#guard measures true true == [.remedialNotice, .interim]
#guard measures true false == [.remedialNotice]
#guard measures false true == []
-- A check on 15 March 2021: records kept at least until 15 March 2026.
#guard recordsLastDay ⟨2021, 3, 15⟩ == (Date.mk 2026 3 15).toDays
#guard penalisable 4 && penalisable 7
#guard !penalisable 5
#guard penaltiesNotificationDeadline == ⟨2015, 6, 11⟩

end EuLaw.Environment.Nagoya
