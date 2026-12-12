import EuLawLean.Competition.AgriculturalDeMinimis

/-! # Agricultural de minimis aid: holdings, rolling grants and the corrected Annex -/

namespace EuLaw.Competition.AgriculturalDeMinimis.Tests

open EuLaw.Time

private def orchard : Measure := { activity := .primaryAgriculture }
private def france : GrantingJurisdiction := .memberState .FR
private def malta : GrantingJurisdiction := .memberState .MT
private def july : Date := ⟨2026, 7, 10⟩
private def award (state : GrantingJurisdiction) (farm : Nat) (date : Date) (cents : Nat) : Award :=
  { jurisdiction := state, beneficiary := farm, grantDate := date, grossCents := cents }

-- A holding company (11) controls two farms through a subsidiary (21) on one branch.
-- A neighbour (33) has only a minority interest, and a duplicate link does not duplicate aid.
private def orchardGroup : List Link :=
  [⟨21, 22, .majorityBoardAppointmentOrRemoval⟩, ⟨11, 12, .contractualOrStatutoryDominance⟩,
   ⟨11, 21, .majorityVotingRights⟩, ⟨11, 12, .contractualOrStatutoryDominance⟩,
   ⟨12, 33, .otherTie⟩, ⟨22, 23, .soleMajorityByShareholderAgreement⟩]

private def groupHistory : List Award :=
  [award france 12 ⟨2024, 6, 1⟩ 1_800_000, -- pre-reform award still within three years
   award france 23 july 1_200_000,         -- already granted earlier on the same day
   award france 33 july 4_000_000,         -- national only
   award (.memberState .BE) 12 july 1_800_000, -- different granting jurisdiction
   award france 22 ⟨2026, 7, 11⟩ 1_000_000] -- no legal right yet on 10 July
private def proposed := award france 22 july 2_000_000

#guard (singleUndertaking orchardGroup 23).contains 12
#guard !(singleUndertaking orchardGroup 23).contains 33
#guard totalsWithProposed groupHistory orchardGroup proposed == ⟨5_000_000, 9_000_000⟩
#guard passesAgriculturalCeilingCheck orchard groupHistory orchardGroup proposed
#guard !passesAgriculturalCeilingCheck orchard groupHistory orchardGroup
  { proposed with grossCents := 2_000_001 }

-- A EUR 15,000 legal entitlement on 10 July 2023 ceases to count on its third anniversary
-- under the civil-day window convention. The day before, adding EUR 40,000 exceeds EUR 50,000.
private def previous := award france 22 ⟨2023, 7, 10⟩ 1_500_000
#guard !passesAgriculturalCeilingCheck orchard [previous] []
  (award france 22 ⟨2026, 7, 9⟩ 4_000_000)
#guard passesAgriculturalCeilingCheck orchard [previous] [] (award france 22 july 4_000_000)

-- The lower endpoint is anchored to the new right, including across a leap February.
#guard inRollingPeriod ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩
#guard !inRollingPeriod ⟨2024, 2, 28⟩ ⟨2027, 2, 28⟩
#guard !inRollingPeriod ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩
#guard !inRollingPeriod ⟨2025, 2, 28⟩ ⟨2028, 2, 29⟩

-- Transitional variable-aid scheme. A EUR 30,000 grant was notified at the fixed scheme
-- maximum of EUR 40,000. Only the individual ceiling uses EUR 40,000.
private def fixedMaximum : Award :=
  { award france 22 ⟨2025, 5, 7⟩ 3_000_000 with extraToNotifiedSchemeMaximumCents := 1_000_000 }
#guard totalsWithProposed [fixedMaximum] [] (award france 22 july 1_000_000) ==
  ⟨5_000_000, 4_000_000⟩
#guard !passesAgriculturalCeilingCheck orchard [fixedMaximum] [] (award france 22 july 1_000_001)

-- Malta has EUR 2.70 million for all farms together. 53 unrelated farms used EUR 50,000
-- each; a 54th used EUR 49,000. A fresh farm can receive EUR 1,000 exactly.
private def malteseHistory :=
  (award malta 80 ⟨2026, 3, 2⟩ 4_900_000) ::
    (List.range 53).map (fun farm => award malta farm ⟨2025, 10, 4⟩ 5_000_000)
#guard totalsWithProposed malteseHistory [] (award malta 99 july 100_000) ==
  ⟨100_000, nationalCapCents malta⟩
#guard passesAgriculturalCeilingCheck orchard malteseHistory [] (award malta 99 july 100_000)
#guard !passesAgriculturalCeilingCheck orchard malteseHistory [] (award malta 99 july 100_001)
#guard nationalCapCents france == 182_007_000_000
#guard nationalCapCents (.memberState .IE) == 22_786_000_000
#guard nationalCapCents .ukInRespectOfNorthernIreland == 6_537_000_000

-- An exporter can receive an unrelated orchard grant. An amount based on kilos marketed,
-- aid for the export distribution network, and a buy-domestic condition each bar this route.
#guard !passesAgriculturalCeilingCheck { orchard with fixedByMarketedPriceOrQuantity := true }
  [] [] proposed
#guard !passesAgriculturalCeilingCheck { orchard with directlyExportLinked := true } [] [] proposed
#guard !passesAgriculturalCeilingCheck { orchard with contingentOnDomesticOverImportedGoods := true }
  [] [] proposed
#guard sectorRoute .activityUnderGeneralRegulation true == .referToGeneral
#guard sectorRoute .activityUnderGeneralRegulation false == .outsideModelledRoutes
#guard sectorRoute .primaryFisheryOrAquaculture true == .referToFisheries
#guard sectorRoute .primaryFisheryOrAquaculture false == .outsideModelledRoutes
#guard !passesAgriculturalCeilingCheck
  { activity := .primaryFisheryOrAquaculture, agricultureExcludedFromOtherAid := true } [] [] proposed

-- The amended limits do not decide whether earlier grants satisfied the earlier rules.
-- After expiry, the six-month extension is limited to a qualifying existing scheme.
#guard !currentCeilingsApply ⟨2024, 12, 15⟩ true
#guard currentCeilingsApply ⟨2024, 12, 16⟩ false
#guard currentCeilingsApply ⟨2032, 12, 31⟩ false
#guard !currentCeilingsApply ⟨2033, 1, 1⟩ false
#guard currentCeilingsApply ⟨2033, 6, 30⟩ true
#guard !currentCeilingsApply ⟨2033, 7, 1⟩ true

end EuLaw.Competition.AgriculturalDeMinimis.Tests
