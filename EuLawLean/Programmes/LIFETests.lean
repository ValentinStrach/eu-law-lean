import EuLawLean.Programmes.LIFE

/-!
# LIFE Programme: tests

Worked cases for `LIFE.lean` (Regulation (EU) 2021/783, OJ version, no amending act recorded by
CELLAR). Amounts are in euro cents, rates in basis points; the projects and entities are
illustrative.
-/

namespace EuLaw.Programmes.LIFE.Tests

open EuLaw.Time EuLaw.Programmes.LIFE

/-! ## Dates (Arts. 1, 24, 26) -/

#guard entryIntoForce == ⟨2021, 5, 17⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard !inPeriod ⟨2020, 12, 31⟩
#guard repealDate == ⟨2021, 1, 1⟩

/-! ## Budget (Art. 5) -/

#guard envelope == 543200000000
#guard fieldAmount .environment == 348800000000
#guard fieldAmount .climateAction == 194400000000
#guard subAmount .natureBiodiversity == 214300000000
#guard subAmount .circularEconomy == 134500000000
#guard subAmount .mitigationAdaptation == 94700000000
#guard subAmount .cleanEnergy == 99700000000
#guard (subprogrammes.map subAmount).sum == envelope
#guard Subprogramme.field .cleanEnergy == .climateAction

-- Art. 5(4): EUR 400 million of Environment action grants in a year; EUR 240 million to Nature
-- and Biodiversity is exactly 60 %, EUR 239 million is short.
#guard natureShareOk 40000000000 24000000000
#guard !natureShareOk 40000000000 23900000000

-- Art. 5(5) and (6): a study serving Art. 3 objectives may be financed; one that does not may not.
#guard mayFinanceActivity .studies true
#guard !mayFinanceActivity .studies false
#guard mayFinanceActivity .assistance false

/-! ## Third countries (Art. 6) -/

def norway : EuLaw.Programmes.CERV.Country := ⟨.eeaEfta, true, none⟩
def farAway : EuLaw.Programmes.CERV.Country :=
  ⟨.other, false, some ⟨true, true, false, true⟩⟩

#guard associated norway
#guard participates norway true
#guard !participates norway false
#guard !associated farAway

/-! ## Budget use (Art. 9(1), 9(3), 11(5)) -/

#guard managementAllowed .direct
#guard managementAllowed .indirectArt62
#guard !managementAllowed .shared

-- The whole envelope: EUR 4 600 million grants, EUR 3 million conferences, EUR 40 million other
-- forms, nothing in blending, EUR 789 million other spending: 85,4 % counted.
def alloc : Allocation := ⟨460000000000, 300000000, 4000000000, 0, 78900000000⟩

#guard alloc.total == envelope
#guard floorOk alloc
#guard alloc.complies 1500000000
#guard !alloc.complies 1600000000
#guard minimumCounted == 461720000000

-- Shifting EUR 100 million from grants into other spending breaks the 85 % floor.
def alloc2 : Allocation := ⟨450000000000, 300000000, 4000000000, 0, 88900000000⟩

#guard alloc2.total == envelope
#guard !floorOk alloc2

-- Conference grants above EUR 3,5 million are not allowed.
def alloc3 : Allocation := ⟨460000000000, 400000000, 4000000000, 0, 78800000000⟩

#guard !alloc3.complies 0

/-! ## Co-financing (Art. 9(4)) -/

def napNature : Project := ⟨.standardAction, .natureBiodiversity, true, false⟩
def sapNatureNonPriority : Project := ⟨.standardAction, .natureBiodiversity, false, false⟩
def sapCircular : Project := ⟨.standardAction, .circularEconomy, false, false⟩
def sipClimate : Project := ⟨.strategicIntegrated, .mitigationAdaptation, false, false⟩
def snapNature : Project := ⟨.strategicNature, .natureBiodiversity, false, false⟩
def capacity : Project := ⟨.technicalAssistance, .cleanEnergy, false, true⟩
def taPlain : Project := ⟨.technicalAssistance, .cleanEnergy, false, false⟩
def ngo : Project := ⟨.operatingGrant, .natureBiodiversity, false, false⟩
def csa : Project := ⟨.otherAction, .cleanEnergy, false, false⟩

#guard maxRate napNature .first false == some 7500
#guard maxRate sapNatureNonPriority .first false == some 7500
#guard strictCeiling sapNatureNonPriority == 6000
#guard strictCeiling napNature == 7500
#guard maxRate sapCircular .second true == some 6000
#guard maxRate sipClimate .first false == some 6000
#guard maxRate snapNature .first false == some 7500
#guard maxRate capacity .first false == some 9500
#guard maxRate capacity .second true == some 7500
#guard maxRate capacity .second false == some 6000
#guard maxRate taPlain .first false == some 6000
#guard maxRate ngo .first false == some 7000
#guard maxRate csa .first false == none

-- A EUR 2 million standard action project under Circular Economy: at most EUR 1,2 million.
#guard maxGrant 200000000 6000 == 120000000
-- A EUR 5 million Nature project on a priority habitat: at most EUR 3,75 million.
#guard maxGrant 500000000 7500 == 375000000

/-! ## Eligible actions (Art. 11) -/

#guard eligibleAction true snapNature
#guard !eligibleAction true ⟨.strategicNature, .cleanEnergy, false, false⟩
#guard !eligibleAction true ⟨.strategicIntegrated, .natureBiodiversity, false, false⟩
#guard eligibleAction true sipClimate
#guard !eligibleAction false sipClimate
#guard outsideActivityOk true true false
#guard outsideActivityOk true false true
#guard !outsideActivityOk false true true
#guard !outsideActivityOk true false false

/-! ## Eligible entities (Art. 12) -/

def municipality : Applicant := ⟨false, .memberState, false, true⟩
def oneTrader : Applicant := ⟨true, .memberState, false, true⟩
def thirdUni : Applicant := ⟨false, .listedThirdCountry, true, true⟩
def thirdUniNotNeeded : Applicant := ⟨false, .listedThirdCountry, false, true⟩
def faraway : Applicant := ⟨false, .unlistedThirdCountry, true, true⟩
def unep : Applicant := ⟨false, .internationalOrganisation, false, true⟩

#guard eligible municipality
#guard !eligible oneTrader
#guard eligible thirdUni
#guard !eligible thirdUniNotNeeded
#guard !eligible faraway
#guard eligible unep
#guard bearsOwnCosts .listedThirdCountry
#guard !bearsOwnCosts .associatedThirdCountry

/-! ## Direct award (Art. 13, Annex I) -/

#guard withoutCallArt13 (.annexI .impel)
#guard withoutCallArt13 (.annexI .eufje)
#guard !withoutCallArt13 .other

/-! ## Award principles (Art. 14) -/

def goodProfile : AwardProfile := ⟨true, false, true, true, true, false, true⟩
def notReplicable : AwardProfile := ⟨true, false, true, false, false, false, false⟩

#guard meetsPrinciples .standardAction goodProfile
#guard bonusCount goodProfile == 2
#guard !meetsPrinciples .standardAction notReplicable
#guard meetsPrinciples .strategicIntegrated notReplicable

/-! ## Land purchase (Art. 15) and cumulative financing (Art. 16) -/

#guard landEligible ⟨true, true, true, true, true⟩
#guard !landEligible ⟨true, true, false, true, true⟩

def lifePart : EuLaw.Programmes.CERV.Contribution := ⟨"LIFE", 600000, [1, 2]⟩
def erdfPart : EuLaw.Programmes.CERV.Contribution := ⟨"ERDF", 300000, [3]⟩
def erdfOverlap : EuLaw.Programmes.CERV.Contribution := ⟨"ERDF", 300000, [2, 3]⟩

#guard cumulativeOk true false 1000000 [lifePart, erdfPart]
#guard !cumulativeOk true false 1000000 [lifePart, erdfOverlap]
#guard !cumulativeOk true false 800000 [lifePart, erdfPart]
#guard !cumulativeOk true true 1000000 [lifePart, erdfPart]
#guard sealOfExcellence ⟨true, true, true⟩
#guard !sealOfExcellence ⟨true, true, false⟩

/-! ## Work programmes (Art. 18) -/

#guard wpOf ⟨2022, 6, 1⟩ == some .first
#guard wpOf ⟨2024, 12, 31⟩ == some .first
#guard wpOf ⟨2025, 1, 1⟩ == some .second
#guard wpOf ⟨2028, 1, 1⟩ == none
#guard reallocationOk .natureBiodiversity .circularEconomy
#guard !reallocationOk .natureBiodiversity .cleanEnergy

/-! ## Mainstreaming (Art. 19(5)) -/

#guard climateExpected == 331352000000
#guard biodiversityAmbitionBp 2024 == some 750
#guard biodiversityAmbitionBp 2026 == some 1000
#guard biodiversityAmbitionBp 2025 == none

/-! ## Evaluation, committee and delegated acts (Arts. 20, 22, 23) -/

#guard midTermDeadline == ⟨2024, 7, 1⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard committeeOutcome .noOpinion == .cannotAdopt
#guard committeeOutcome .positive == .mustAdopt
#guard mayAdoptDelegated ⟨2028, 12, 31⟩ none
#guard !mayAdoptDelegated ⟨2029, 1, 1⟩ none
-- A revocation published on 10 March 2026 takes effect on 11 March 2026.
#guard revocationEffective ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard revocationEffective ⟨2026, 3, 10⟩ (some ⟨2026, 6, 1⟩) == ⟨2026, 6, 1⟩
#guard mayAdoptDelegated ⟨2026, 3, 10⟩ (some ⟨2026, 3, 11⟩)
#guard !mayAdoptDelegated ⟨2026, 3, 11⟩ (some ⟨2026, 3, 11⟩)
-- Notified on Friday 6 March 2026: the two-month period ends on Wednesday 6 May 2026.
#guard Date.ofDays (objectionEnd [] ⟨2026, 3, 6⟩ false) == ⟨2026, 5, 6⟩
#guard delegatedInForce [] ⟨2026, 3, 6⟩ false false false ⟨2026, 5, 7⟩
#guard !delegatedInForce [] ⟨2026, 3, 6⟩ false false false ⟨2026, 5, 6⟩
#guard delegatedInForce [] ⟨2026, 3, 6⟩ false false true ⟨2026, 3, 20⟩

/-! ## Transition (Art. 25) -/

#guard mayInitiate .life2013 ⟨2020, 12, 31⟩
#guard !mayInitiate .life2013 ⟨2021, 1, 1⟩
#guard mayInitiate .life2021 ⟨2021, 1, 1⟩
#guard governingRules .life2013 == .life2013
#guard post2027AppropriationOk true false
#guard !post2027AppropriationOk true true

end EuLaw.Programmes.LIFE.Tests
