import EuLawLean.Transport.RoadHaulage

/-!
# Regulation (EC) No 1072/2009: concrete cases

Hauliers, routes and dates are invented illustrations. Masses are in kilograms.
-/

namespace EuLaw.Transport.RoadHaulageTests

open EuLaw.Time
open EuLaw.Transport.RoadHaulage

/-! ## Art. 1: scope and exemptions -/

-- Art. 1(5)(c) and (ca): 3.5 t until 20 May 2022, 2.5 t from 21 May 2022.
#guard lightVehicleThresholdKg ⟨2022, 5, 20⟩ == 3500
#guard lightVehicleThresholdKg ⟨2022, 5, 21⟩ == 2500

/-- A 3.2 t van carrying parcels for hire or reward. -/
def van : Carriage := { purpose := .hireOrReward, massKg := 3200 }

/-- A 40 t articulated lorry for hire or reward. -/
def lorry : Carriage := { purpose := .hireOrReward, massKg := 40000 }

/-- A 2.4 t van. -/
def smallVan : Carriage := { purpose := .hireOrReward, massKg := 2400 }

#guard exempt van ⟨2021, 6, 1⟩
#guard !exempt van ⟨2026, 12, 11⟩
#guard exempt smallVan ⟨2026, 12, 11⟩
#guard !exempt lorry ⟨2026, 12, 11⟩

/-- A breakdown truck recovering a damaged lorry. -/
def recovery : Carriage := { purpose := .damagedVehicles, massKg := 18000 }

#guard exempt recovery ⟨2026, 12, 11⟩

/-- A manufacturer carrying its own products in its own lorry with its own driver. -/
def ownGoods : OwnAccount :=
  { goodsOfUndertaking := true, forOwnRequirements := true, ownPersonnel := true,
    vehicleOwnedOrHired := true, ancillary := true, replacementDuringBreakdown := false }

/-- The same, with a replacement vehicle borrowed during a short breakdown. -/
def ownGoodsReplacement : OwnAccount :=
  { ownGoods with vehicleOwnedOrHired := false, replacementDuringBreakdown := true }

/-- The same, where carriage is the main activity (not ancillary). -/
def ownGoodsMainActivity : OwnAccount := { ownGoods with ancillary := false }

#guard exempt { purpose := .ownAccount ownGoods, massKg := 26000 } ⟨2026, 12, 11⟩
#guard exempt { purpose := .ownAccount ownGoodsReplacement, massKg := 26000 } ⟨2026, 12, 11⟩
#guard !exempt { purpose := .ownAccount ownGoodsMainActivity, massKg := 26000 } ⟨2026, 12, 11⟩

-- Art. 1(2): transit part covered; loading part only once a Union agreement exists.
#guard appliesToSegment .transit false
#guard !appliesToSegment .loadingOrUnloading false

/-! ## Art. 2: international carriage -/

/-- Laden, Poznan to Lyon. -/
def polandFrance : Journey :=
  { departure := .member .poland, arrival := .member .france, laden := true,
    transitThroughMemberState := true, inConjunction := false }

/-- Laden, Munich to Hamburg. -/
def domesticGermany : Journey :=
  { departure := .member .germany, arrival := .member .germany, laden := true,
    transitThroughMemberState := true, inConjunction := false }

/-- Laden, from a third country to another third country through the Union. -/
def thirdToThird : Journey :=
  { departure := .third 1, arrival := .third 2, laden := true,
    transitThroughMemberState := true, inConjunction := false }

/-- Unladen return run after the carriage. -/
def emptyReturn : Journey :=
  { departure := .member .france, arrival := .member .poland, laden := false,
    transitThroughMemberState := true, inConjunction := true }

#guard polandFrance.isInternational
#guard !domesticGermany.isInternational
#guard domesticGermany.isNational
#guard thirdToThird.isInternational
#guard !({ thirdToThird with transitThroughMemberState := false } : Journey).isInternational
#guard emptyReturn.isInternational

/-! ## Arts. 3 to 7: licence and driver attestation -/

/-- A Ukrainian driver, not a long-term resident. -/
def ukrainianDriver : Driver := { memberStateNational := false, longTermResident := false }

/-- A Polish driver. -/
def polishDriver : Driver := { memberStateNational := true, longTermResident := false }

/-- A third-country national with long-term resident status. -/
def residentDriver : Driver := { memberStateNational := false, longTermResident := true }

#guard ukrainianDriver.needsAttestation
#guard !polishDriver.needsAttestation
#guard !residentDriver.needsAttestation
#guard mayCarryInternational ⟨true, false⟩ polishDriver
#guard !mayCarryInternational ⟨true, false⟩ ukrainianDriver
#guard mayCarryInternational ⟨true, true⟩ ukrainianDriver
#guard !mayCarryInternational ⟨false, true⟩ polishDriver

-- Art. 4(1), 7(2).
#guard licenceIssued ⟨true, true, false⟩
#guard !licenceIssued ⟨true, false, false⟩
#guard licenceWithdrawn ⟨true, true, true⟩
-- Art. 4(2): up to 10 years; Art. 5(7): up to 5 years.
#guard licencePeriodOk 10
#guard !licencePeriodOk 11
#guard attestationPeriodOk 5
#guard !attestationPeriodOk 6
#guard licenceExpiry ⟨2026, 12, 11⟩ 10 == ⟨2036, 12, 11⟩
-- Art. 4(3), (4).
#guard certifiedCopies 12 == 12
#guard lightRemark 3500 true
#guard !lightRemark 3600 true
-- Art. 5(1).
#guard attestationIssued true true ukrainianDriver
#guard !attestationIssued true true polishDriver
-- Art. 6(2): 1 000 valid attestations need 200 checks.
#guard attestationChecksSufficient 200 1000
#guard !attestationChecksSufficient 199 1000

/-! ## Art. 8: cabotage -/

-- The witness: two operations in Germany and one in Austria after an unladen entry.
#guard lawful standard [] witness
#guard cabotageDeadline standard witness == (⟨2026, 1, 12⟩ : Date).toDays
#guard !lawful standard [] fourOps

/-- Unloading on 13 January 2026, one day after the 7-day period. -/
def late : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 5⟩,
    ops := [⟨.germany, ⟨2026, 1, 12⟩, ⟨2026, 1, 13⟩, none⟩] }

#guard !lawful standard [] late
-- Unloading on the seventh day, 12 January 2026, is in time.
#guard lawful standard [] { late with ops := [⟨.germany, ⟨2026, 1, 12⟩, ⟨2026, 1, 12⟩, none⟩] }

/-- Two operations in Austria after one unladen entry: only one is allowed. -/
def twoInAustria : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 5⟩,
    ops := [⟨.austria, ⟨2026, 1, 6⟩, ⟨2026, 1, 6⟩, some ⟨2026, 1, 6⟩⟩,
      ⟨.austria, ⟨2026, 1, 7⟩, ⟨2026, 1, 7⟩, some ⟨2026, 1, 6⟩⟩] }

#guard !lawful standard [] twoInAustria

/-- One operation in Austria, unloaded four days after the unladen entry. -/
def slowAustria : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 5⟩,
    ops := [⟨.austria, ⟨2026, 1, 7⟩, ⟨2026, 1, 10⟩, some ⟨2026, 1, 6⟩⟩] }

#guard !lawful standard [] slowAustria
/-- The same operation in Austria, unloaded three days after the unladen entry. -/
def quickAustria : Episode :=
  { slowAustria with ops := [⟨.austria, ⟨2026, 1, 7⟩, ⟨2026, 1, 9⟩, some ⟨2026, 1, 6⟩⟩] }

/-- The same, with no unladen entry recorded. -/
def noEntryAustria : Episode :=
  { slowAustria with ops := [⟨.austria, ⟨2026, 1, 7⟩, ⟨2026, 1, 9⟩, none⟩] }

#guard lawful standard [] quickAustria
-- An operation outside the host Member State without an unladen entry is not cabotage under
-- Art. 8(2), second subparagraph.
#guard !lawful standard [] noEntryAustria

-- Art. 8(2), Commission Q&A 11 and 14: on Thursday 7 May 2026, the vehicle
-- completes its international delivery in Germany and enters France unladen later the
-- same day. Without a local Friday holiday the three-day window runs through Monday.
private def inFranceAfterEntry (incoming entered unload : Date) : Episode :=
  { host := .germany, incomingUnloading := incoming,
    ops := [⟨.france, unload, unload, some entered⟩] }

private def mayFrance (unload : Date) : Episode :=
  inFranceAfterEntry ⟨2026, 5, 7⟩ ⟨2026, 5, 7⟩ unload

private def frenchMayHoliday : Holidays :=
  fun state => if state == .france then [⟨2026, 5, 8⟩] else []

#guard lawful standard [] (mayFrance ⟨2026, 5, 11⟩)
#guard !lawful standard [] (mayFrance ⟨2026, 5, 12⟩)
-- Friday 8 May is a French holiday: Monday and Tuesday are the two working days.
#guard lawful standard [] (mayFrance ⟨2026, 5, 12⟩) frenchMayHoliday
#guard !lawful standard [] (mayFrance ⟨2026, 5, 13⟩) frenchMayHoliday
#guard !lawful standard [] (mayFrance ⟨2026, 5, 12⟩)
  (fun state => if state == .germany then [⟨2026, 5, 8⟩] else [])

-- The seven-day window also uses the calendar of the cabotage being tested. The last
-- international unloading is on Tuesday 7 July in Germany; the French unloading on
-- Wednesday 15 July benefits from the French holiday of Tuesday 14 July. The shorter
-- three-day limit, from an unladen entry on Monday 13 July, is also satisfied.
private def julyFrance : Episode :=
  inFranceAfterEntry ⟨2026, 7, 7⟩ ⟨2026, 7, 13⟩ ⟨2026, 7, 15⟩

private def frenchJulyHoliday : Holidays :=
  fun state => if state == .france then [⟨2026, 7, 14⟩] else []

#guard !lawful standard [] julyFrance
#guard lawful standard [] julyFrance frenchJulyHoliday
#guard !lawful standard [] julyFrance
  (fun state => if state == .germany then [⟨2026, 7, 14⟩] else [])

-- Art. 8(2a), Q&A 10 and 11: the prior French series ended on Wednesday 2 December.
-- Its fourth subsequent day is Sunday 6 December. The prohibition lasts through Monday.
private def decemberFrance (day : Date) : Episode :=
  { host := .france, incomingUnloading := ⟨2026, 12, 6⟩, ops := [⟨.france, day, day, none⟩] }

#guard !lawful standard [⟨.france, ⟨2026, 12, 2⟩⟩] (decemberFrance ⟨2026, 12, 7⟩)
#guard lawful standard [⟨.france, ⟨2026, 12, 2⟩⟩] (decemberFrance ⟨2026, 12, 8⟩)

-- Art. 8(2a): cooling-off after the witness (Germany ended 8 January 2026).
/-- A new incoming carriage unloaded in Germany on 11 January 2026, with cabotage loaded on `d`. -/
def nextSeries (d : Date) : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 11⟩, ops := [⟨.germany, d, d, none⟩] }

#guard !lawful standard witness.priors (nextSeries ⟨2026, 1, 12⟩)
#guard lawful standard witness.priors (nextSeries ⟨2026, 1, 13⟩)
-- France is not affected by the cooling-off in Germany.
#guard lawful standard witness.priors
  { host := .france, incomingUnloading := ⟨2026, 1, 11⟩,
    ops := [⟨.france, ⟨2026, 1, 11⟩, ⟨2026, 1, 11⟩, none⟩] }

-- Art. 10(7): a national combined-transport rule with 10 days and a 2-day cooling-off.
/-- A national combined-transport rule (Art. 10(7)). -/
def combined : Limits :=
  { maxOperations := 3, periodDays := 10, perStateDays := 3, coolingOffDays := 2 }

#guard combined.validCombinedTransport
#guard !({ combined with coolingOffDays := 5 } : Limits).validCombinedTransport
#guard !({ combined with periodDays := 5 } : Limits).validCombinedTransport
#guard !lawful standard witness.priors (nextSeries ⟨2026, 1, 12⟩)
-- Friday 9 and Monday 12 January are the first two working days after Thursday 8.
#guard !lawful combined witness.priors (nextSeries ⟨2026, 1, 12⟩)
#guard lawful combined witness.priors (nextSeries ⟨2026, 1, 13⟩)
-- After an earlier series ending Wednesday, the two-day option still permits Saturday
-- cabotage where the normal four-day period would last until the end of Monday.
private def saturdayGermany : Episode :=
  { host := .germany, incomingUnloading := ⟨2026, 1, 9⟩,
    ops := [⟨.germany, ⟨2026, 1, 10⟩, ⟨2026, 1, 10⟩, none⟩] }

#guard lawful combined [⟨.germany, ⟨2026, 1, 7⟩⟩] saturdayGermany
#guard !lawful standard [⟨.germany, ⟨2026, 1, 7⟩⟩] saturdayGermany
#guard lawful combined [] { late with ops := [⟨.germany, ⟨2026, 1, 12⟩, ⟨2026, 1, 15⟩, none⟩] }

-- Art. 8(2a), Commission Q10. Leaving France for Belgian cabotage triggers the
-- French wait even where all three operations follow the same incoming carriage.
private def backInFrance (d : Date) : Episode :=
  ⟨.france, ⟨2026, 12, 1⟩,
    [⟨.france, ⟨2026, 12, 2⟩, ⟨2026, 12, 2⟩, none⟩,
     ⟨.belgium, ⟨2026, 12, 3⟩, ⟨2026, 12, 3⟩, some ⟨2026, 12, 3⟩⟩,
     ⟨.france, d, d, none⟩]⟩

#guard !lawful standard [] (backInFrance ⟨2026, 12, 4⟩)
#guard !lawful standard [] (backInFrance ⟨2026, 12, 7⟩)
#guard lawful standard [] (backInFrance ⟨2026, 12, 8⟩)
#guard !lawful standard [] (backInFrance ⟨2026, 12, 9⟩)
#guard lawful combined [] (backInFrance ⟨2026, 12, 7⟩)
#guard lawful { combined with coolingOffDays := 0 } [] (backInFrance ⟨2026, 12, 4⟩)
-- A hypothetical Monday holiday affects re-entry only if it is in France.
#guard !lawful standard [] (backInFrance ⟨2026, 12, 8⟩)
  (fun s => if s == .france then [⟨2026, 12, 7⟩] else [])
#guard lawful standard [] (backInFrance ⟨2026, 12, 8⟩)
  (fun s => if s == .belgium then [⟨2026, 12, 7⟩] else [])
-- Consecutive French operations with no intervening exit are still permitted.
#guard lawful standard [] ⟨.france, ⟨2026, 12, 1⟩,
  [⟨.france, ⟨2026, 12, 2⟩, ⟨2026, 12, 2⟩, none⟩,
   ⟨.france, ⟨2026, 12, 3⟩, ⟨2026, 12, 3⟩, none⟩,
   ⟨.france, ⟨2026, 12, 4⟩, ⟨2026, 12, 4⟩, none⟩]⟩

-- Art. 8(1), (5), (6).
/-- A haulier with a Community licence whose driver holds an attestation if needed. -/
def licensed : Credentials :=
  { communityLicence := true, driverAttestationIfNeeded := true, entitledAtHome := true }

/-- A haulier with no Community licence, entitled at home for light vehicles. -/
def lightOnly : Credentials :=
  { communityLicence := false, driverAttestationIfNeeded := true, entitledAtHome := true }

#guard cabotagePermitted lorry ⟨2026, 1, 5⟩ licensed standard [] witness
#guard cabotagePermitted lorry ⟨2026, 7, 15⟩ licensed standard [] julyFrance frenchJulyHoliday
#guard !cabotagePermitted lorry ⟨2026, 7, 15⟩ licensed standard [] julyFrance
#guard !cabotagePermitted lorry ⟨2026, 1, 5⟩ lightOnly standard [] witness
#guard cabotagePermitted smallVan ⟨2026, 1, 5⟩ lightOnly standard [] witness
-- Art. 8(5): exempt carriage still respects the three-operation limit.
#guard !cabotagePermitted smallVan ⟨2026, 1, 5⟩ lightOnly standard [] fourOps
-- Art. 8(6): own-account cabotage is unrestricted.
#guard cabotagePermitted { purpose := .ownAccount ownGoods, massKg := 26000 } ⟨2026, 1, 5⟩
  lightOnly standard [] fourOps

-- Art. 8(3): evidence.
/-- A complete consignment note. -/
def cmr : Evidence := ⟨true, true, true, true, true, true, true⟩

/-- A consignment note without the number plates. -/
def cmrNoPlates : Evidence := { cmr with numberPlates := false }

#guard evidenceSufficient cmr [cmr, cmr] [] true
#guard !evidenceSufficient cmr [cmr, cmrNoPlates] [] true
#guard !evidenceSufficient cmr [cmr] [] false
#guard inPrecedingFourDays ⟨2026, 1, 5⟩ ⟨2026, 1, 1⟩
#guard !inPrecedingFourDays ⟨2026, 1, 5⟩ ⟨2025, 12, 31⟩
-- Art. 8(3), Q&A 11 and 16: Thursday's retrospective window starts on the preceding
-- Sunday. It contains three working days and the Sunday boundary is not moved.
#guard inPrecedingFourDays ⟨2026, 12, 10⟩ ⟨2026, 12, 6⟩
#guard !inPrecedingFourDays ⟨2026, 12, 10⟩ ⟨2026, 12, 5⟩
#guard !inPrecedingFourDays ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩

/-! ## Arts. 9, 10, 10a: host rules, safeguard, checks -/

#guard hostMatters.length == 5
-- 44 t host limit, 40 t technical limit.
#guard cabotageLimit 44000 40000 == 40000
-- Art. 10(3): request received Friday 2 October 2026, decision by Monday 2 November 2026.
#guard commissionDecisionDeadline [] ⟨2026, 10, 2⟩ == ⟨2026, 11, 2⟩
#guard safeguardDurationOk 6 1
#guard !safeguardDurationOk 7 0
#guard !safeguardDurationOk 6 2
-- Art. 10(5): notification Thursday 5 November 2026, referral by Monday 7 December 2026
-- (5 December is a Saturday).
#guard councilReferralDeadline [] ⟨2026, 11, 5⟩ == ⟨2026, 12, 7⟩
#guard commissionDecisionFinal false
#guard combinedTransportReviewOk 5
#guard !combinedTransportReviewOk 6
#guard concertedChecksOk 2 2
#guard !concertedChecksOk 1 3

/-! ## Arts. 12 to 14b, 17, 19: penalties, register, dates -/

-- Arts. 12(3), 13(1): final decision Monday 2 March 2026, communication by Monday 13 April 2026.
#guard communicationDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 4, 13⟩
-- Art. 14.
#guard registerRetentionEnd ⟨2026, 1, 15⟩ (.temporary ⟨2026, 7, 15⟩) == ⟨2028, 7, 15⟩
#guard registerRetentionEnd ⟨2026, 1, 15⟩ .permanent == ⟨2028, 1, 15⟩
-- Art. 14b(6).
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩
-- Art. 19.
#guard entryIntoForce == ⟨2009, 12, 4⟩
#guard applies true ⟨2010, 5, 14⟩
#guard !applies false ⟨2010, 5, 14⟩
#guard applies false ⟨2011, 12, 4⟩

end EuLaw.Transport.RoadHaulageTests
