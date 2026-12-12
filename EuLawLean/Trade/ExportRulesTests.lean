import EuLawLean.Trade.ExportRules

/-!
# Tests for Regulation (EU) 2015/479 on common rules for exports

Realistic cases for Arts. 1, 3, 4, 5, 6, 7, 8, 10, 11 and 13 and Annex I. The dates are
hypothetical; no actual measure adopted under the Regulation is modelled.
-/

namespace EuLaw.Trade.ExportRules.Tests

open EuLaw.Time EuLaw.Trade.ExportRules

-- Annex I (Art. 8)

/-- Annex I: crude petroleum oil, CN 2709 00 10. -/
def crude : Product := { cn := 27090010 }

/-- Annex I: a medium oil, CN 2710 19 21. -/
def kerosene : Product := { cn := 27101921 }

/-- Annex I: a heavy oil that is a clock lubricant in a 100 g receptacle (excluded). -/
def clockOil : Product := { cn := 27101981, clockLubricantSmall := true }

/-- Annex I: liquefied propane of a purity of at least 99 %, CN 2711 12 11. -/
def propane : Product := { cn := 27111211 }

/-- Annex I, ex 2711 29 00: butane in gaseous state. -/
def gaseousButane : Product := { cn := 27112900, propaneOrButane := true }

/-- Annex I, ex 2711 29 00: another gaseous hydrocarbon (not listed). -/
def gaseousOther : Product := { cn := 27112900 }

/-- Not in Annex I: medicaments, CN 3004 90 00. -/
def medicaments : Product := { cn := 30049000 }

#guard annexI crude
#guard annexI kerosene
#guard !annexI clockOil
#guard annexI { clockOil with clockLubricantSmall := false }
#guard annexI propane
#guard annexI gaseousButane
#guard !annexI gaseousOther
#guard !annexI medicaments

-- Art. 8: a national emergency sharing system under a commitment of 1 January 1980

/-- Art. 8: crude oil shared under a commitment predating the Regulation. -/
def sharing : EmergencySharing :=
  { product := crude, commitment := ⟨1980, 1, 1⟩, unionMeasuresAdopted := false }

/-- Art. 8: the same under a commitment entered into after 16 April 2015. -/
def lateSharing : EmergencySharing := { sharing with commitment := ⟨2016, 1, 1⟩ }

#guard emergencySharingAllowed sharing
#guard !emergencySharingAllowed lateSharing
#guard !emergencySharingAllowed { sharing with unionMeasuresAdopted := true }
#guard !emergencySharingAllowed { sharing with product := medicaments }
#guard restrictionAllowed (.emergencySharing sharing)

-- Art. 1 and 10: free exportation and national grounds

#guard !restrictionAllowed (.national none)
#guard restrictionAllowed (.national (some .publicSecurity))
#guard restrictionAllowed (.national (some .nationalTreasures))
#guard restrictionAllowed .art5
#guard restrictionAllowed .cmoInstrument

-- Arts. 3, 4 and 11

#guard art5Procedure true == .immediatelyApplicable
#guard art5Procedure false == .examination
#guard art6Procedure == .examination
#guard art4Applies false
#guard !art4Applies true
#guard art2Notification true true
#guard !art2Notification false true

-- Art. 5(1): a shortage of protective equipment

/-- Art. 5(1): an export authorisation requirement for an essential product in short supply. -/
def shortageCase : Art5Case :=
  { criticalShortage := true, immediateUnionInterest := true, cmoQuantitativeRules := false,
    form := .exportAuthorisation }

#guard art5Available shortageCase
#guard !art5Available { shortageCase with form := .quota }
#guard !art5Available { shortageCase with immediateUnionInterest := false }
#guard !art5Available { shortageCase with cmoQuantitativeRules := true }
#guard art6Available true (some .shortage)
#guard art6Available true (some .internationalUndertakings)
#guard !art6Available false (some .shortage)
#guard !art6Available true none

-- Arts. 5(3) and 6(2): measure limited to two destinations

/-- Art. 5(3): a measure limited to exports to the United States and Switzerland. -/
def twoDestinations : Coverage := { countries := some ["US", "CH"] }

/-- Art. 5(3): a measure limited to exports from one region of the Union. -/
def oneRegion : Coverage := { regions := some ["FR1"] }

#guard affects twoDestinations ⟨"US", "FR1", false⟩
#guard !affects twoDestinations ⟨"CN", "FR1", false⟩
#guard !affects twoDestinations ⟨"US", "FR1", true⟩
#guard affects oneRegion ⟨"CN", "FR1", false⟩
#guard !affects oneRegion ⟨"CN", "DE2", false⟩
#guard affects {} ⟨"JP", "ITC", false⟩

-- Art. 5(4): request received on Thursday 5 March 2020, no holidays: Thursday 12 March

#guard Date.ofDays (requestDecisionDeadline [] ⟨2020, 3, 5⟩) == ⟨2020, 3, 12⟩
#guard decisionDeadline [] .commission ⟨2020, 3, 5⟩ == none

-- Art. 5(5): measure in force from Monday 16 March 2020, no holidays

/-- Art. 5(5): entry into force of the hypothetical Art. 5 measure. -/
def entry : Date := ⟨2020, 3, 16⟩

#guard Date.ofDays (art6DecisionDeadline [] entry) == ⟨2020, 4, 1⟩
#guard Date.ofDays (sixWeekEnd [] entry) == ⟨2020, 4, 27⟩
#guard !deemedRevoked [] entry none (Date.toDays ⟨2020, 4, 27⟩)
#guard deemedRevoked [] entry none (Date.toDays ⟨2020, 4, 28⟩)
#guard !deemedRevoked [] entry (some ⟨2020, 4, 20⟩) (Date.toDays ⟨2020, 5, 28⟩)
#guard deemedRevoked [] entry (some ⟨2020, 4, 28⟩) (Date.toDays ⟨2020, 5, 28⟩)

-- Art. 5(5) with Art. 3(4) of Reg 1182/71: six weeks from Friday 20 March 2020 end on
-- Friday 1 May, a holiday, so the period ends on Monday 4 May

#guard Date.ofDays (sixWeekEnd [⟨2020, 5, 1⟩] ⟨2020, 3, 20⟩) == ⟨2020, 5, 4⟩
#guard Date.ofDays (sixWeekEnd [] ⟨2020, 3, 20⟩) == ⟨2020, 5, 1⟩

-- Counterexample: the 12 working days normally end before the six weeks, but not when the
-- institution is closed for two months

/-- Sixty consecutive holidays after the entry into force. -/
def longClosure : List Date := (List.range 60).map (fun k => Date.ofDays (entry.toDays + 1 + k))

#guard art6DecisionDeadline [] entry < sixWeekEnd [] entry
#guard sixWeekEnd longClosure entry < art6DecisionDeadline longClosure entry

-- Art. 5 measure in force (Art. 5(2), 5(5), 3(3))

#guard art5InForce [] false entry none none entry.toDays
#guard art5InForce [] false entry none none (Date.toDays ⟨2020, 4, 1⟩)
#guard !art5InForce [] false entry none none (Date.toDays ⟨2020, 4, 28⟩)
#guard art5InForce [] true entry (some ⟨2020, 4, 20⟩) (some .positive) (Date.toDays ⟨2020, 6, 1⟩)
#guard !art5InForce [] true entry (some ⟨2020, 4, 20⟩) (some .negative) (Date.toDays ⟨2020, 4, 21⟩)
#guard !art5InForce [] true entry (some ⟨2020, 4, 20⟩) none (Date.toDays ⟨2020, 10, 1⟩)
#guard art5InForce [] false entry (some ⟨2020, 4, 20⟩) none (Date.toDays ⟨2020, 10, 1⟩)
#guard !art5InForce [] false entry none none (Date.toDays ⟨2020, 3, 15⟩)

-- Art. 6(3) and Art. 7

#guard art6_3Complied [.priorContracts, .aim]
#guard !art6_3Complied [.aim]
#guard reviewProcedure .revokeOrAmend == some .examination
#guard reviewProcedure .checkNecessity == none
#guard reviewAllowed .memberState true
#guard !reviewAllowed .commission false

-- Art. 13

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == inForceDate

end EuLaw.Trade.ExportRules.Tests
