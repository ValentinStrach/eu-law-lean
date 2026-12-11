import EuLawLean.Trade.ImportRegime

/-!
# Tests for Regulation (EU) 2015/755 on common rules for imports from certain third countries

Realistic cases for Annex I, Arts. 1, 3, 4, 6 to 9, 13 to 16, 19, 21 and 24, as amended by
Delegated Regulation (EU) 2017/749.
-/

namespace EuLaw.Trade.ImportRegime.Tests

open EuLaw.Time EuLaw.Trade.ImportRegime

-- Fixtures

/-- Art. 3(1): Commission holidays around Easter 2026 (Good Friday and Easter Monday). -/
def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]

/-- Art. 6(1): steel imports from Belarus rising in volume and share, undercutting by 20 %. -/
def steelData : ImportData :=
  { volumeBefore := 100000, volumeNow := 180000, consumptionBefore := 2000000,
    consumptionNow := 2100000, productionBefore := 1500000, productionNow := 1400000,
    importPrice := 40000, unionPrice := 50000 }

/-- Art. 6(1)(a): imports stable in volume while Union consumption falls (relative increase only). -/
def shrinkingMarket : ImportData :=
  { steelData with volumeNow := 100000, consumptionNow := 1500000, productionNow := 1500000 }

/-- Art. 6 and Art. 13(1): an assessment finding serious injury. -/
def steelAssessment : Assessment :=
  { data := steelData, deteriorated := [.sales, .marketShare, .profits, .employment],
    economicSystemConsidered := true, greatlyIncreased := true, adverseTerms := true,
    seriousInjury := true, threatAlleged := false, clearlyForeseeable := false }

/-- Art. 6(3): only a threat is alleged, and it is not clearly foreseeable. -/
def speculativeThreat : Assessment :=
  { steelAssessment with seriousInjury := false, threatAlleged := true }

/-- Art. 13(1): Union-wide import authorisation after the investigation, until revoked. -/
def steelMeasure : Safeguard :=
  { assessment := steelAssessment, investigationConcluded := true, criticalSituation := false,
    scope := .union, alternativesExamined := false, regionalMoreAppropriate := false,
    lastDay := none }

/-- Art. 15: a regional measure for two Member States without a fixed end. -/
def openEndedRegional : Safeguard :=
  { steelMeasure with
    scope := Scope.regional ["LT", "PL"]
    alternativesExamined := true
    regionalMoreAppropriate := true }

/-- Art. 15: the same regional measure with a fixed last day. -/
def temporaryRegional : Safeguard :=
  { openEndedRegional with lastDay := some (Date.toDays ⟨2027, 12, 31⟩) }

/-- Art. 4(4): a safeguard taken before the end of the investigation without a critical situation. -/
def prematureMeasure : Safeguard := { steelMeasure with investigationConcluded := false }

/-- Art. 19 of 2015/478 for comparison: a ten-year measure. -/
def tenYear478 : ImportRules.Measure :=
  { start := ⟨2026, 1, 1⟩, provisionalDays := 0, initialLast := Date.toDays ⟨2035, 12, 31⟩,
    extendedLast := none, disproportionateAllocation := false, stillNecessary := true,
    producersAdjusting := true }

/-- Art. 19(2): a cereal product for which the CMO rules require an import licence. -/
def licensedCereal : ImportRules.AgriProduct :=
  { cmoCovered := true, licenceRequired := true, cmoQuantitativeRestrictions := false }

/-- Art. 8(9): a form meeting the specifications. -/
def goodForm : FormSpec :=
  { gramsPerSqm := 60, widthMm := 210, heightMm := 297, lineSpacingHundredthsMm := 424,
    mechanicalPulpFree := true, guilloche := true }

-- Annex I and scope (Art. 1, Art. 23, Delegated Regulation 2017/749)
#guard annexI ⟨2016, 6, 1⟩ .kazakhstan
#guard annexI ⟨2017, 5, 18⟩ .kazakhstan
#guard !annexI ⟨2017, 5, 19⟩ .kazakhstan
#guard annexICurrent.length == 5
#guard inScope ⟨2026, 12, 11⟩ .belarus false
#guard inScope ⟨2026, 12, 11⟩ .northKorea false
#guard !inScope ⟨2026, 12, 11⟩ .belarus true
#guard !inScope ⟨2026, 12, 11⟩ .other false
-- Kazakh goods now fall under Regulation 2015/478.
#guard ImportRules.inScope (origin478 ⟨2026, 12, 11⟩ .kazakhstan false)
#guard !ImportRules.inScope (origin478 ⟨2026, 12, 11⟩ .uzbekistan false)
#guard delegatedActAllowed (.removal .kazakhstan) true
#guard !delegatedActAllowed (.removal .belarus) false

-- Free importation (Art. 1(2), Art. 17)
#guard !quantitativeRestrictionAllowed ⟨2026, 12, 11⟩ .azerbaijan false false false none
#guard quantitativeRestrictionAllowed ⟨2026, 12, 11⟩ .azerbaijan false true false none
#guard quantitativeRestrictionAllowed ⟨2026, 12, 11⟩ .azerbaijan false false false (some .lifeAndHealth)

-- Investigation time limits (Arts. 3 and 4)
-- Information received on 3 March 2026: one month ends on Good Friday 3 April; next working day
-- after Easter Monday is 7 April.
#guard initiationDeadline easter2026 ⟨2026, 3, 3⟩ == Date.toDays ⟨2026, 4, 7⟩
#guard analysisDeadline [] ⟨2026, 3, 3⟩ == Date.toDays ⟨2026, 3, 24⟩
#guard respond false == .informInsufficient
#guard decisionDeadline [] ⟨2026, 1, 15⟩ none == Date.toDays ⟨2026, 10, 15⟩
#guard decisionDeadline [] ⟨2026, 1, 15⟩ (some ⟨2, true, true⟩) == Date.toDays ⟨2026, 12, 15⟩
-- Three months requested: invalid, so the nine-month limit stands.
#guard decisionDeadline [] ⟨2026, 1, 15⟩ (some ⟨3, true, true⟩) == Date.toDays ⟨2026, 10, 15⟩
#guard terminationRouteOpen ⟨2026, 1, 15⟩ ⟨2026, 10, 15⟩
#guard !terminationRouteOpen ⟨2026, 1, 15⟩ ⟨2026, 10, 16⟩
-- One month from 31 August ends on 30 September.
#guard terminationDeadline [] ⟨2026, 8, 31⟩ == Date.toDays ⟨2026, 9, 30⟩
#guard (Notice.complete ⟨true, some 37, some 37⟩)
#guard !(Notice.complete ⟨true, some 37, none⟩)
#guard mustHear true true true
#guard !mustHear true true false
#guard mayActBeforeEnd .surveillance false
#guard !mayActBeforeEnd .safeguard false

-- Injury test (Art. 6)
#guard steelData.absoluteIncrease
#guard steelData.increaseVsConsumption
#guard steelData.undercuttingBp == 2000
#guard !shrinkingMarket.absoluteIncrease
#guard shrinkingMarket.increaseVsConsumption
#guard steelAssessment.injuryTest
#guard mayAct steelAssessment
#guard !mayAct speculativeThreat
#guard mayAct { speculativeThreat with clearlyForeseeable := true }
#guard !mayAct { steelAssessment with economicSystemConsidered := false }

-- Surveillance (Arts. 7 to 12)
#guard surveillanceExpiry ⟨2026, 3, 15⟩ none == ⟨2027, 6, 30⟩
#guard surveillanceExpiry ⟨2026, 9, 1⟩ none == ⟨2027, 12, 31⟩
-- Application submitted Monday 2 November 2026: deemed received Thursday 5 November, document due
-- Thursday 12 November.
#guard deemedReceipt [] (Date.toDays ⟨2026, 11, 2⟩) none == Date.toDays ⟨2026, 11, 5⟩
#guard issueDeadline [] (Date.toDays ⟨2026, 11, 2⟩) none == Date.toDays ⟨2026, 11, 12⟩
#guard issueTermsOk 0 500 500
#guard !issueTermsOk 2500 500 500
#guard requiredItems none == applicationItems
#guard applicationItems.length == 6
#guard documentNeeded .prior "DE"
#guard !documentNeeded (.regional ["LT"]) "DE"
#guard withinTolerance defaultTolerance 10000 10400
#guard !withinTolerance defaultTolerance 10000 10500
#guard !toleranceNormal 1500
#guard documentRequirementMet false true true
#guard goodForm.ok .holder
#guard !(({ goodForm with gramsPerSqm := 80 } : FormSpec).ok .holder)
-- Copy No 2 needs no guilloche background; copy No 1 does.
#guard ({ goodForm with guilloche := false } : FormSpec).ok .authority
#guard !(({ goodForm with guilloche := false } : FormSpec).ok .holder)
#guard Copy.holder.number == 1
#guard limitedValidity 400 (some 300) == 300
#guard !revocationClauseAllowed true true false
#guard !regionalSurveillanceAllowed true
#guard communicationDeadline 2027 2 == ⟨2027, 2, 10⟩

-- Safeguard measures (Arts. 13 to 16)
#guard steelMeasure.lawful
#guard !prematureMeasure.lawful
#guard ({ prematureMeasure with criticalSituation := true } : Safeguard).lawful
#guard !openEndedRegional.lawful
#guard temporaryRegional.lawful
-- No duration cap: the same ten-year span is unlawful under Art. 19 of 2015/478.
#guard ({ steelMeasure with lastDay := some (Date.toDays ⟨2035, 12, 31⟩) } : Safeguard).lawful
#guard !tenYear478.lawful
#guard covers 100 105 true true true == false
#guard covers 100 105 false true true
#guard !covers 100 99 false false false
-- Request received Tuesday 23 December 2025: decision due Friday 2 January 2026.
#guard requestDecisionDeadline EuLaw.Time.Reg1182_71.christmas2025 (Date.toDays ⟨2025, 12, 23⟩) == Date.toDays ⟨2026, 1, 2⟩
#guard review false == .revokeOrAmend
#guard regionalRevocationApplies ⟨2026, 12, 28⟩ == ⟨2027, 1, 3⟩
#guard procedureFor (.art13Request true) == .immediatelyApplicable
#guard procedureFor .regionalSurveillance == .advisory

-- Agricultural products (Art. 19)
#guard !articleApplies licensedCereal 8
#guard !articleApplies licensedCereal 16
#guard articleApplies licensedCereal 13

-- Delegation and entry into force (Arts. 21, 24)
#guard delegationEnd 1 == ⟨2019, 2, 20⟩
#guard reportDeadline 1 == ⟨2018, 5, 20⟩
#guard oppositionDeadline 1 == ⟨2018, 11, 20⟩
#guard delegationEnd 2 == ⟨2024, 2, 20⟩
#guard objectionEnd ⟨2017, 2, 24⟩ false == ⟨2017, 4, 24⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2015, 6, 8⟩

end EuLaw.Trade.ImportRegime.Tests
