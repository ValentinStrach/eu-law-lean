import EuLawLean.Programmes.EU4Health

/-!
# EU4Health Programme: tests

Worked cases for `EU4Health.lean` (Regulation (EU) 2021/522, OJ version, no amending act
recorded by CELLAR). Amounts are in euro cents; the actions, countries and bodies are
illustrative.
-/

namespace EuLaw.Programmes.EU4Health.Tests

open EuLaw.Time EuLaw.Programmes.EU4Health

/-! ## Dates (Arts. 1, 20, 25, 27, 29) -/

#guard entryIntoForce == ⟨2021, 3, 26⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard interimDeadline == ⟨2024, 12, 31⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard delegationEnd == ⟨2028, 3, 26⟩
#guard mayAdoptDelegated ⟨2026, 12, 11⟩
#guard mayAdoptDelegated ⟨2028, 3, 26⟩
#guard !mayAdoptDelegated ⟨2028, 3, 27⟩

-- Art. 27: a new action on 15 March 2021 can only be initiated under EU4Health.
#guard !mayInitiate .reg282_2014 ⟨2021, 3, 15⟩
#guard mayInitiate .eu4Health ⟨2021, 3, 15⟩
#guard mayInitiate .reg282_2014 ⟨2020, 12, 31⟩

/-! ## Budget (Art. 5) -/

#guard envelope == 244600000000
#guard additionalStated == 290000000000
#guard additionalAnnexII == 205500000000

-- Art. 5(4) on a total of EUR 5 000 million: EUR 1 000 million for prevention (20 %),
-- EUR 625 million for stockpiling (12,5 %), EUR 500 million for global health (10 %) and
-- EUR 400 million for administration (8 %) comply.
def plan : Distribution :=
  ⟨500000000000, 100000000000, 62500000000, 50000000000, 40000000000⟩
#guard plan.complies

-- Administration at 8,5 % breaks the cap of Art. 5(4)(d).
def heavyAdmin : Distribution :=
  ⟨500000000000, 100000000000, 62500000000, 50000000000, 42500000000⟩
#guard !heavyAdmin.complies

-- Prevention at 19 % misses the floor of Art. 5(4)(a).
def lowPrevention : Distribution :=
  ⟨500000000000, 95000000000, 0, 0, 0⟩
#guard !lowPrevention.complies

-- Art. 5(8): after 2027 only assistance expenses for unfinished actions.
#guard appropriationAfter2027Ok true false
#guard !appropriationAfter2027Ok false false

/-! ## Association (Art. 6, reusing the CERV model) -/

-- Norway (EEA-EFTA) with the EEA arrangement in force is associated.
def norway : CERV.Country := ⟨.eeaEfta, true, none⟩
#guard associated norway

-- An "other" third country whose agreement gives it decision-making power is not.
def badAgreement : CERV.Agreement := ⟨true, true, false, true⟩
def countryX : CERV.Country := ⟨.other, false, some badAgreement⟩
#guard !associated countryX

/-! ## Co-financing (Art. 8) -/

-- An action of EUR 1 million of eligible costs: 60 % ordinarily, 80 % if exceptional.
#guard maxGrant .action false 100000000 == 60000000
#guard maxGrant .action true 100000000 == 80000000
#guard grantOk .action false 100000000 60000000
#guard !grantOk .action false 100000000 60000001
-- Operating grant to a public-health NGO: same ceilings.
#guard maxGrant .operatingNgo true 50000000 == 40000000
-- Direct grants to an ERN or the WHO: up to 100 %.
#guard maxGrant .networkDirect false 100000000 == 100000000
#guard maxGrant .whoDirect false 100000000 == 100000000

-- Exceptional utility under point (a): 35 % of a EUR 2 million budget to lower-GNI states.
def spreadAction : UtilityFacts := ⟨200000000, 70000000, 6, 2, false⟩
#guard spreadAction.exceptional
-- Under point (b): 15 participating states, 4 of them lower-GNI.
def broadAction : UtilityFacts := ⟨200000000, 0, 15, 4, false⟩
#guard broadAction.exceptional
-- 15 states but only 3 lower-GNI and 20 % of the budget: not exceptional.
def narrowAction : UtilityFacts := ⟨200000000, 40000000, 15, 3, false⟩
#guard !narrowAction.exceptional

-- GNI per inhabitant: 89 % of the average is lower, 90 % is not.
#guard lowerGni 26700 30000
#guard !lowerGni 27000 30000

/-! ## Emergency procurement (Arts. 5(5) and 9) -/

def covid : EmergencyTrigger := ⟨true, true⟩
#guard formAvailable covid .wholesaler
#guard !formAvailable ⟨false, false⟩ .joint
#guard contractor false == .commission
#guard contractor true == .memberStates
#guard assignedRevenue .wholesaler
#guard !assignedRevenue .joint
#guard commissionOwnProcurement .onBehalf

/-! ## Cumulative funding (Art. 11) -/

def fromEU4Health : CERV.Contribution := ⟨"EU4Health", 60000000, [1, 2]⟩
def fromHorizon : CERV.Contribution := ⟨"Horizon Europe", 30000000, [3]⟩
def overlapping : CERV.Contribution := ⟨"Digital Europe", 10000000, [2]⟩
#guard cumulativeOk 100000000 [fromEU4Health, fromHorizon]
#guard !cumulativeOk 100000000 [fromEU4Health, overlapping]
#guard !cumulativeOk 80000000 [fromEU4Health, fromHorizon]

/-! ## Eligible entities and direct grants (Art. 13) -/

#guard eligibleForGrant .memberState false false
#guard eligibleForGrant .associatedThirdCountry false false
#guard !eligibleForGrant .memberState true false
#guard eligibleForGrant .listedThirdCountry false true
#guard !eligibleForGrant .listedThirdCountry false false
#guard !eligibleForGrant .otherThirdCountry false true
#guard eligibleForGrant .internationalOrganisation false false
-- A listed third-country entity bears its own costs, except in a health crisis (Art. 14(3)).
#guard !costsCoverable .listedThirdCountry false true
#guard costsCoverable .listedThirdCountry true true
#guard costsCoverable .memberState false false

-- NGO active in 16 Member States with all criteria met: operating grant without a call.
def ngo16 : NgoCriteria := ⟨true, true, true, 16, true⟩
#guard withoutCall .ngo true (some ngo16) == .permitted
-- The same NGO funded by industry fails Art. 13(8)(a).
def ngoIndustry : NgoCriteria := ⟨false, true, true, 16, true⟩
#guard withoutCall .ngo true (some ngoIndustry) == .callNeeded
#guard withoutCall .ern false == .mandatory
#guard withoutCall .who true == .permitted
#guard withoutCall .who false == .callNeeded

/-! ## Eligible costs in time (Arts. 5(7) and 14) -/

-- A preparedness action (Art. 3(b)) applying on 1 June 2021: costs from 1 February 2021 count.
#guard costEligibleInTime ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ true false
-- The same costs for a non-crisis action without an exceptional justification do not.
#guard !costEligibleInTime ⟨2021, 2, 1⟩ ⟨2021, 6, 1⟩ false false
-- Costs of December 2020 never count before the application.
#guard !costEligibleInTime ⟨2020, 12, 15⟩ ⟨2021, 6, 1⟩ true true
-- Art. 14(2): suspected occurrence notified on 10 March 2022 and confirmed.
#guard suspectedOccurrenceCostEligible ⟨2022, 3, 12⟩ ⟨2022, 3, 10⟩ true
#guard !suspectedOccurrenceCostEligible ⟨2022, 3, 9⟩ ⟨2022, 3, 10⟩ true
#guard !suspectedOccurrenceCostEligible ⟨2022, 3, 12⟩ ⟨2022, 3, 10⟩ false

/-! ## Governance (Arts. 15 to 17) -/

-- Draft work programme presented to the committee on 15 October 2026.
#guard steeringConsultationTimely ⟨2026, 4, 1⟩ ⟨2026, 10, 15⟩
#guard !steeringConsultationTimely ⟨2026, 5, 1⟩ ⟨2026, 10, 15⟩
#guard stakeholderConsultationTimely ⟨2026, 6, 1⟩ ⟨2026, 10, 15⟩
#guard !stakeholderConsultationTimely ⟨2026, 3, 1⟩ ⟨2026, 10, 15⟩
#guard meetingsOk 3
#guard !meetingsOk 2
#guard needsImplementingAct 2000000000
#guard !needsImplementingAct 1999999999

/-! ## Delegated acts (Art. 25(6)) -/

-- Notified on 15 January 2026, no objection, not extended: the period ends on Monday
-- 16 March 2026 (15 March is a Sunday), so the act is in force on 17 March.
#guard !delegatedInForce [] ⟨2026, 1, 15⟩ false false false ⟨2026, 3, 1⟩
#guard delegatedInForce [] ⟨2026, 1, 15⟩ false false false ⟨2026, 3, 17⟩
#guard objectionEnd [] ⟨2026, 1, 15⟩ false == (⟨2026, 3, 16⟩ : Date).toDays
#guard !delegatedInForce [] ⟨2026, 1, 15⟩ false false false ⟨2026, 3, 16⟩
#guard delegatedInForce [] ⟨2026, 1, 15⟩ false false true ⟨2026, 2, 1⟩

end EuLaw.Programmes.EU4Health.Tests
