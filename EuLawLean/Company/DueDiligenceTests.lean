import EuLawLean.Company.DueDiligence

/-!
# Directive (EU) 2024/1760 (CSDDD): tests

Fictitious companies run through `EuLaw.Company.DueDiligence`: EU and third-country companies
around the Art. 2 thresholds as amended by Directive 2026/470, the two-year rule of Art. 2(5),
the competent Member State, information requests, prioritisation, the last-resort ladder,
complaints, the annual statement, penalties and the limitation period. Amounts are in euro
cents. National choices (limitation periods, holidays) are assumptions of the tests, not the
law of a particular Member State. No public holidays are used (`[]`), so only weekends move the
ends of periods.
-/

namespace EuLaw.Company.DueDiligenceTests

open EuLaw.Time EuLaw.Company.DueDiligence

/-- Helper for the tests: whole euros to cents (Art. 2 amounts). -/
def eur (n : Nat) : Nat := n * 100

-- Dates (Arts. 16 to 19, 24, 34, 36 to 38)
#guard entryIntoForce == ⟨2024, 7, 25⟩
#guard transpositionDeadline == ⟨2028, 7, 26⟩
#guard measuresApply ⟨2029, 7, 25⟩ == false
#guard measuresApply ⟨2029, 7, 26⟩ == true
#guard reviewReport 0 == ⟨2031, 7, 26⟩
#guard reviewReport 1 == ⟨2036, 7, 26⟩
#guard guidelinesDeadline 'a' == some ⟨2027, 7, 26⟩
#guard guidelinesDeadline 'g' == some ⟨2028, 7, 26⟩
#guard guidelinesDeadline 'b' == none
#guard objectionPeriodEnd ⟨2029, 3, 31⟩ false == ⟨2029, 5, 31⟩
#guard objectionPeriodEnd ⟨2029, 3, 31⟩ true == ⟨2029, 7, 31⟩

-- Employees (Art. 2(4)): 4 000 full time, 800 FTE part time, 300 agency workers
def workforce : Workforce := { fullTime := 4000, partTimeFTE := 800, agencyAndNonStandard := 300 }
#guard workforce.count == 5100

-- EU companies (Art. 2(1))
def maschinenAG : EUCompany :=
  { own := { employees := workforce.count, turnover := eur 2000000000, royalties := 0 },
    group := none }
def atThreshold : EUCompany :=
  { own := { employees := 5000, turnover := eur 1600000000, royalties := 0 }, group := none }
def holdingParent : EUCompany :=
  { own := { employees := 800, turnover := eur 100000000, royalties := 0 },
    group := some { employees := 7000, turnover := eur 3000000000, royalties := 0 } }
def franchisor : EUCompany :=
  { own := { employees := 300, turnover := eur 280000000, royalties := eur 80000000 },
    group := none }
def smallFranchisor : EUCompany :=
  { own := { employees := 300, turnover := eur 270000000, royalties := eur 80000000 },
    group := none }
#guard euPoint maschinenAG == some .a
-- Exactly 5 000 employees is not "more than 5 000".
#guard euPoint atThreshold == none
#guard euPoint holdingParent == some .b
#guard euPoint franchisor == some .c
#guard euPoint smallFranchisor == none

-- Third-country companies (Art. 2(2)): Union turnover only, no employee test
def usInc : TCCompany :=
  { own := { unionTurnover := eur 1600000000, unionRoyalties := 0 }, group := none }
def usSmaller : TCCompany :=
  { own := { unionTurnover := eur 1400000000, unionRoyalties := 0 }, group := none }
def usFranchise : TCCompany :=
  { own := { unionTurnover := eur 300000000, unionRoyalties := eur 76000000 }, group := none }
#guard tcPoint usInc == some .a
#guard tcPoint usSmaller == none
#guard tcPoint usFranchise == some .c

-- Two consecutive years (Art. 2(5)) and exclusions (Art. 2(8), Art. 3(1)(a))
#guard inScopeEU .annexForm false [maschinenAG, maschinenAG] == true
#guard inScopeEU .annexForm false [atThreshold, maschinenAG] == false
#guard inScopeEU .annexForm true [maschinenAG, maschinenAG] == false
#guard inScopeEU .other false [maschinenAG, maschinenAG] == false
#guard inScopeEU .annexForm false [maschinenAG, maschinenAG, atThreshold] == true
#guard inScopeEU .annexForm false [maschinenAG, maschinenAG, atThreshold, atThreshold] == false
#guard inScopeTC .comparableThirdCountry false [usInc, usInc] == true
#guard inScopeTC .regulatedFinancial false [usSmaller, usInc] == false

-- Holding exemption (Art. 2(3))
def pureHolding : HoldingExemption :=
  { mainActivityHolding := true, noManagementDecisions := true, designatedEUSubsidiary := true,
    subsidiaryEmpowered := true, granted := true }
#guard pureHolding.exempt == true
#guard { pureHolding with granted := false }.exempt == false

-- Competent Member State (Art. 2(6), (7), Art. 24(3))
#guard competentStateEU "DE" == "DE"
#guard competentStateTC ["NL"] [] == some "NL"
#guard competentStateTC ["NL", "NL"] [("BE", 9)] == some "NL"
#guard competentStateTC ["NL", "BE"] [("NL", 5), ("BE", 9)] == some "BE"
#guard competentStateTC [] [("FR", 10), ("DE", 10)] == some "FR"
#guard authorityReferenceDate ⟨2030, 6, 1⟩ == ⟨2030, 6, 1⟩
#guard authorityReferenceDate ⟨2028, 1, 1⟩ == applicationDate

-- CSRD link (Art. 16(2)): a point (a) company exceeds the CSRD thresholds
#guard EuLaw.Company.Accounting.exceedsCSRD (maschinenAG.own.turnover / 100) 5100 == true

-- Harmonisation (Art. 4)
#guard maximumHarmonised ⟨10, 2⟩ == true
#guard maximumHarmonised ⟨10, 6⟩ == false
#guard maximumHarmonised ⟨11, 7⟩ == false
#guard maximumHarmonised ⟨8, 0⟩ == true
#guard moreStringentAllowed ⟨7, 2⟩ == true
#guard moreStringentAllowed ⟨29, 3⟩ == true

-- Due diligence actions and retention (Art. 5)
#guard dueDiligenceComplete allActions == true
#guard dueDiligenceComplete (allActions.erase .monitor) == false
#guard retentionEnd ⟨2030, 3, 15⟩ none == ⟨2035, 3, 15⟩
#guard retentionEnd ⟨2030, 3, 15⟩ (some ⟨2036, 6, 1⟩) == ⟨2036, 6, 1⟩
#guard retentionEnd ⟨2030, 3, 15⟩ (some ⟨2034, 1, 1⟩) == ⟨2035, 3, 15⟩
#guard nextPolicyReview ⟨2029, 7, 26⟩ == ⟨2031, 7, 26⟩
#guard nextMonitoring ⟨2029, 7, 26⟩ == ⟨2034, 7, 26⟩

-- Group level (Art. 6)
def allConditions : GroupConditions := ⟨true, true, true, true, true⟩
#guard groupFulfilmentAllowed true true true allConditions == true
#guard groupFulfilmentAllowed true false true allConditions == false

-- Information requests (Art. 8(2a)(a))
#guard mayRequestInformation true 1200 true == false
#guard mayRequestInformation true 1200 false == true
#guard mayRequestInformation true 8000 true == true
#guard mayRequestInformation false 8000 false == false

-- Prioritisation (Art. 9)
def childLabour : Impact := ⟨"child labour at a supplier", 9, 8⟩
def emissions : Impact := ⟨"river pollution", 5, 6⟩
def noise : Impact := ⟨"noise", 2, 3⟩
def rare : Impact := ⟨"rare severe spill", 9, 2⟩
def frequent : Impact := ⟨"frequent minor overtime", 3, 9⟩
#guard respectsPriority [childLabour, emissions, noise] == true
#guard respectsPriority [noise, childLabour] == false
#guard respectsPriority [rare, frequent] == true
#guard respectsPriority [frequent, rare] == true

-- Last resort (Arts. 10(6), 11(7))
def stuck : LastResortFacts :=
  { addressedEarlier := false, entitledToSuspend := true, suspensionManifestlyWorse := false,
    enhancedPlanCanSucceed := true }
#guard lastResort stuck == ⟨true, true, true, false⟩
#guard lastResort { stuck with suspensionManifestlyWorse := true } == ⟨true, false, true, true⟩
#guard lastResort { stuck with addressedEarlier := true } == ⟨false, false, false, false⟩
#guard continuedEngagementShielded stuck == true
#guard continuedEngagementShielded { stuck with enhancedPlanCanSucceed := false } == false
#guard suspensionEntitled true true false == false
#guard suspensionEntitled true false false == true
#guard companyBearsVerificationCost true == true

-- Remediation and liability (Arts. 12, 29(5))
#guard remediationRequired .partnerOnly == false
#guard remediationRequired .jointly == true
#guard jointAndSeveral .jointly == true
#guard jointAndSeveral .companyOnly == false

-- Stakeholders and complaints (Arts. 13, 14)
#guard consultationStages.length == 3
#guard initiativeSuffices true true == false
#guard initiativeSuffices true false == true
#guard mayComplain (.civilSociety true) .environmental == true
#guard mayComplain (.civilSociety true) .humanRights == false
#guard mayComplain .representative .humanRights == true
#guard mayComplain (.workers false) .humanRights == false
#guard deemedIdentified false true == true

-- Annual statement and ESAP (Arts. 16, 17)
#guard statementDeadline ⟨2030, 12, 31⟩ == ⟨2031, 12, 31⟩
#guard statementDeadline ⟨2032, 2, 29⟩ == ⟨2033, 2, 28⟩
#guard statementRequired true ⟨2029, 1, 1⟩ false == false
#guard statementRequired true ⟨2030, 1, 1⟩ false == true
#guard statementRequired true ⟨2030, 1, 1⟩ true == false
#guard esapRequired ⟨2030, 12, 31⟩ == false
#guard esapRequired ⟨2031, 1, 1⟩ == true
#guard representativeRequired true true == true

-- Penalties (Art. 27): 3 % of EUR 2 000 000 000 is EUR 60 000 000
#guard penaltyFactors.length == 8
#guard penaltyCap (eur 2000000000) == eur 60000000
#guard penaltyWithinCap (eur 60000000) (eur 2000000000) == true
#guard penaltyWithinCap (eur 60000000 + 1) (eur 2000000000) == false
#guard penaltyBasis .b true 10 500 == 500
#guard penaltyBasis .a true 10 500 == 10
#guard penaltyBasis .c false 10 500 == 10
#guard decisionPublicUntil ⟨2031, 4, 2⟩ == ⟨2036, 4, 2⟩

-- Mutual assistance (Art. 28(4)): received Wednesday 10 March 2027; 10 April is a Saturday
#guard assistanceDeadline [] ⟨2027, 3, 10⟩ 0 == ⟨2027, 4, 12⟩
#guard assistanceDeadline [] ⟨2027, 3, 10⟩ 5 == ⟨2027, 6, 10⟩

-- Limitation (Art. 29(3)(a)); national general periods are assumptions
#guard limitationLawful 5 3 == true
#guard limitationLawful 4 3 == false
#guard limitationLawful 5 10 == false
#guard limitationLawful 10 10 == true
#guard earliestLimitationStart ⟨2030, 5, 1⟩ ⟨2031, 2, 1⟩ == ⟨2031, 2, 1⟩
#guard earliestBar ⟨2030, 5, 1⟩ ⟨2031, 2, 1⟩ 3 == ⟨2036, 2, 1⟩
#guard earliestBar ⟨2030, 5, 1⟩ ⟨2031, 2, 1⟩ 10 == ⟨2041, 2, 1⟩
#guard compensationLawful 100 100 == true
#guard compensationLawful 150 100 == false

end EuLaw.Company.DueDiligenceTests
