import EuLawLean.Trade.AntiCoercion

/-!
# Regulation (EU) 2023/2675: tests

Hypothetical cases (no real dispute is encoded). Council votes use the 2026 population figures
(Council Decision (EU, Euratom) 2025/2427). Time limits are computed without public holidays
(`[]`), so they end on the calendar day or the following Monday.
-/

namespace EuLaw.Trade.AntiCoercionTests

open EuLaw.Trade.AntiCoercion EuLaw.Institutions EuLaw.Time MemberState

/-! ## Art. 2(1): economic coercion -/

/-- A non-member State threatens an import ban to obtain the withdrawal of a Member State's act. -/
def importBanThreat : ThirdCountryMeasure :=
  ⟨.nonMemberState, .threatened, true, .memberState, some .cessation, true⟩

/-- The same pressure aimed at an act of another third country. -/
def pressureOnOther : ThirdCountryMeasure := { importBanThreat with target := .thirdCountry }

/-- A measure affecting trade with no aim concerning a particular act. -/
def ordinaryTariff : ThirdCountryMeasure := { importBanThreat with aim := none }

-- The threat is economic coercion; so is the measure once applied.
#guard isEconomicCoercion importBanThreat
#guard isEconomicCoercion { importBanThreat with mode := .applied }
-- Pressure on another third country, or a measure without aim, is not.
#guard !isEconomicCoercion pressureOnOther
#guard !isEconomicCoercion ordinaryTariff
-- A separate customs territory is a third country; a Member State is not.
#guard isEconomicCoercion { importBanThreat with author := .separateCustomsTerritory }
#guard !isEconomicCoercion { importBanThreat with author := .memberState }

/-! ## Art. 2(2), Art. 5(6): reasoning of the determination -/

/-- A determination considering all five factors, with reasons. -/
def fullDetermination : Determination := ⟨true, Factor.all, true⟩

/-- A determination ignoring point (d) (legitimate concern). -/
def partialDetermination : Determination :=
  ⟨true, [.intensity, .pattern, .sovereignty, .priorSettlement], true⟩

#guard fullDetermination.wellReasoned
#guard !partialDetermination.wellReasoned
#guard !({ fullDetermination with explained := false }).wellReasoned

/-! ## Art. 4(2): examination -/

-- Examination started on Thursday 15 January 2026: normally ends by Friday 15 May 2026.
#guard examinationNormalEnd [] ⟨2026, 1, 15⟩ == (⟨2026, 5, 15⟩ : Date).toDays
#guard examinationWithinNormal [] ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩
#guard !examinationWithinNormal [] ⟨2026, 1, 15⟩ ⟨2026, 5, 18⟩

/-! ## Art. 5: Council -/

-- Indicative period of Art. 5(1): 6 months, or longer if duly justified.
#guard indicativePeriodOk 6 false
#guard !indicativePeriodOk 9 false
#guard indicativePeriodOk 9 true

/-- Hungary and Slovakia vote against, all others in favour. -/
def twoAgainst : Ballot := ballot2026 (againstOnly [hungary, slovakia])

/-- Germany, France, Italy and Spain vote against (a blocking minority by population). -/
def bigFourAgainst : Ballot := ballot2026 (againstOnly [germany, france, italy, spain])

#guard decide (CouncilAdopts twoAgainst)
#guard !decide (CouncilAdopts bigFourAgainst)

-- Proposal submitted on Monday 2 March 2026: 8 weeks end on 27 April, 10 weeks on 11 May.
#guard councilDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 4, 27⟩ : Date).toDays
#guard councilNormalTotal [] ⟨2026, 3, 2⟩ == (⟨2026, 5, 11⟩ : Date).toDays
#guard councilTiming [] ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ false == .timely
#guard councilTiming [] ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ true == .lateInformed
#guard councilTiming [] ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ false == .lateNotInformed
#guard councilTiming [] ⟨2026, 3, 2⟩ ⟨2026, 5, 20⟩ true == .beyondNormal
-- Art. 5(9), (10): requests to the third country.
#guard (CouncilActs.mk true false).requestCessation
#guard !(CouncilActs.mk true false).requestReparation

/-! ## Art. 8(1): conditions for response measures -/

/-- Coercion continues after a reasonable period; measures necessary and in the Union interest. -/
def continuing : ResponseCase := ⟨true, false, false, false, true, true, true⟩

#guard continuing.mustAdopt
#guard !({ continuing with reasonablePeriodElapsed := false }).mustAdopt
#guard !({ continuing with necessary := false }).mustAdopt
#guard !({ continuing with ceased := true }).mustAdopt
-- Ceased, reparation requested but not made: Art. 8(1) second subparagraph.
#guard ({ continuing with ceased := true, reparationRequested := true }).mustAdopt
#guard !({ continuing with ceased := true, reparationRequested := true, repaired := true }).mustAdopt

/-! ## Annex I -/

#guard ResponseMeasure.all.length == 11
#guard ResponseMeasure.procurementScoreAdjustment.annexPoint == 4
#guard ResponseMeasure.sanitaryPhytosanitary.annexPoint == 10
-- Point 4(a): tenders with 60 % third-country content are excluded, 50 % are not.
#guard tenderExcluded 6000 5000
#guard !tenderExcluded 5000 5000
#guard exclusionThresholdOk 5000 false true
#guard exclusionThresholdOk 4000 true true
#guard !exclusionThresholdOk 4000 false true
#guard !exclusionThresholdOk 5000 false false
#guard !exclusionThresholdOk 6000 true true

/-! ## Art. 8(6) to 8(11): application -/

-- Adopted on 1 June 2026: application by 1 September 2026, later only on specific circumstances.
#guard deferredDateOk ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ false
#guard !deferredDateOk ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ false
#guard deferredDateOk ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ true
#guard !deferredDateOk ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ true
-- Art. 8(8): further deferral; Art. 8(11): a threat applies from the day it is carried out.
#guard applicationDate ⟨2026, 9, 1⟩ (some ⟨2026, 10, 15⟩) false none == some ⟨2026, 10, 15⟩
#guard applicationDate ⟨2026, 9, 1⟩ none true (some ⟨2026, 7, 3⟩) == some ⟨2026, 7, 3⟩
#guard applicationDate ⟨2026, 9, 1⟩ none true none == none
-- Art. 8(9): repeal before application.
#guard mustRepealBeforeApplication true false false
#guard !mustRepealBeforeApplication true true false

/-! ## Art. 10: persons connected to the government -/

/-- A company 51 % owned by the government, exporting to the Union. -/
def stateOwned : PersonLinks := ⟨true, 5100, 5100, false, false, false, false, false⟩

#guard stateOwned.targetable
#guard !({ stateOwned with equityBp := 5000, votingBp := 5000 }).connected
#guard ({ stateOwned with equityBp := 0, votingBp := 0, appointsOrDirects := true }).connected
-- Special rights alone are not enough; with a limited sector they are.
#guard !({ stateOwned with equityBp := 0, votingBp := 0, specialRights := true }).connected
#guard ({ stateOwned with equityBp := 0, votingBp := 0, specialRights := true, limitedSector := true }).connected
#guard !({ stateOwned with commercialPolicyActivities := false }).targetable

/-! ## Art. 11 -/

-- Measures of 90 million euros against an injury of 100 million (cents).
#guard proportionate 9000000000 10000000000
#guard !proportionate 11000000000 10000000000
#guard stagePermitted true true false .initiatedAfter
#guard !stagePermitted true true false .pending
#guard stagePermitted false true false .pending
#guard !stagePermitted false false false .other
#guard stagePermitted false false true .other

/-! ## Art. 12 -/

/-- Coercion continues; no ground for suspension or termination. -/
def ongoing : ReviewState := ⟨false, false, false, false, false, false, false, false, false, false⟩

#guard ongoing.status == .applies
#guard ({ ongoing with thirdCountrySuspends := true }).status == .suspended
#guard ({ ongoing with ceased := true }).status == .terminated
#guard ({ ongoing with ceased := true, reparationRequested := true, maintenanceNecessary := true }).status == .applies
#guard ({ ongoing with ceased := true, reparationRequested := true }).status == .terminated
#guard ({ ongoing with agreedSolution := true, thirdCountrySuspends := true }).status == .terminated
-- Art. 12(5): urgency act adopted on 10 January 2026, in force until 10 March 2026.
#guard urgencyValidityEnd ⟨2026, 1, 10⟩ == (⟨2026, 3, 10⟩ : Date).toDays

/-! ## Arts. 13, 15, Annex II -/

#guard Action.adopt.infoGatheringRequired
#guard !Action.terminate.infoGatheringRequired
#guard confidentialityRequestOk false true
#guard !confidentialityRequestOk false false
#guard !ownedOrControlled 5000 false
#guard ownedOrControlled 5001 false
#guard investmentNationality true false "BE" "XX" == "BE"
#guard investmentNationality true true "BE" "XX" == "XX"
#guard investmentNationality false false "BE" "XX" == "XX"

/-! ## Arts. 17 to 20 -/

-- Delegated act notified on Monday 2 March 2026: objection until 4 May (2 May is a Saturday).
#guard objectionDeadline [] ⟨2026, 3, 2⟩ false == (⟨2026, 5, 4⟩ : Date).toDays
#guard objectionDeadline [] ⟨2026, 3, 2⟩ true == (⟨2026, 7, 2⟩ : Date).toDays
-- Art. 18(2): all Member States abstain: no opinion, the draft cannot be adopted.
#guard committeeOutcome (ballot2026 (fun _ => .abstain)) == .cannotAdopt
#guard committeeOutcome (ballot2026 (fun _ => .inFavour)) == .mustAdopt
-- Art. 19(3): first review.
#guard firstReview none == ⟨2028, 12, 27⟩
#guard firstReview (some ⟨2025, 3, 1⟩) == ⟨2028, 3, 1⟩
#guard firstReview (some ⟨2026, 1, 15⟩) == ⟨2028, 12, 27⟩
#guard laterReview none 1 == ⟨2033, 12, 27⟩
-- Art. 19(2): evaluation within 6 months of termination on 30 June 2026 (30 December).
#guard evaluationDeadline [] ⟨2026, 6, 30⟩ == (⟨2026, 12, 30⟩ : Date).toDays
-- Art. 20: entry into force.
#guard inForce == ⟨2023, 12, 27⟩

end EuLaw.Trade.AntiCoercionTests
