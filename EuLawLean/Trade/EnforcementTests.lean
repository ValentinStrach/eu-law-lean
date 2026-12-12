import EuLawLean.Trade.Enforcement

/-!
# Tests for Regulation (EU) No 654/2014 (Trade Enforcement Regulation)

Realistic cases for Arts. 3 to 10 and 12, as amended by Regulation (EU) 2021/167.
-/

namespace EuLaw.Trade.Enforcement.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Trade.Enforcement MemberState

/-! ## Art. 3: scope -/

/-- Art. 3(c): a third country safeguard on steel and aluminium (the 2018 rebalancing case). -/
def steelSafeguard : Facts := { thirdCountrySafeguard := true }

/-- Art. 3(aa): a panel report upholds the Union's claims and the appeal goes into the void. -/
def appealIntoTheVoid : Facts :=
  { panelUpholdsUnionClaims := true, appealCannotBeCompleted := true }

/-- Art. 3(aa): the same, but the third country takes part in interim appeal arbitration. -/
def mpiaParty : Facts := { appealIntoTheVoid with interimAppealArbitrationAgreed := true }

/-- Art. 3(d): a WTO member modifies its goods schedule without agreed compensation. -/
def scheduleChange : Facts := { concessionsModified := true }

/-- Art. 3(d): services modification where adjustments conform to the GATS arbitration. -/
def gatsConforming : Facts :=
  { concessionsModified := true, servicesConcerned := true, servicesAdjustmentsConform := true }

#guard inScope ⟨2018, 6, 20⟩ steelSafeguard .safeguardRebalancing
#guard anyGround ⟨2018, 6, 20⟩ steelSafeguard
#guard !anyGround ⟨2018, 6, 20⟩ {}
-- The blocked-appeal ground exists only from 13 February 2021.
#guard !inScope ⟨2020, 12, 1⟩ appealIntoTheVoid .wtoAppealBlocked
#guard !inScope ⟨2021, 2, 12⟩ appealIntoTheVoid .wtoAppealBlocked
#guard inScope ⟨2021, 2, 13⟩ appealIntoTheVoid .wtoAppealBlocked
#guard !inScope ⟨2026, 1, 1⟩ mpiaParty .wtoAppealBlocked
#guard inScope ⟨2026, 1, 1⟩ scheduleChange .concessionModification
#guard !inScope ⟨2026, 1, 1⟩ gatsConforming .concessionModification
#guard Ground.safeguardRebalancing.objective == .rebalance
#guard Ground.otherAgreementBlocked.objective == .respondToBreach
#guard Ground.all.map Ground.point == ["a", "aa", "b", "ba", "c", "d"]

/-! ## Art. 4: level of the measures and criteria -/

-- DSB authorisation of 4 billion (cents): 3.9 billion complies, 4.1 billion does not.
#guard levelOk .wtoAuthorised 400000000000 390000000000 0
#guard !levelOk .wtoAuthorised 400000000000 410000000000 0
-- Safeguard rebalancing of 2.8 billion with a tolerance of 0.1 billion.
#guard levelOk .safeguardRebalancing 280000000000 285000000000 10000000000
#guard !levelOk .safeguardRebalancing 280000000000 150000000000 10000000000
#guard criteriaConsidered Criterion.all
#guard !criteriaConsidered [.effectiveness, .relief]
#guard measureLawful .otherAgreementAdjudicated 100 90 0 Criterion.all
#guard mayAdoptAct ⟨2018, 6, 20⟩ steelSafeguard .safeguardRebalancing true
#guard !mayAdoptAct ⟨2018, 6, 20⟩ steelSafeguard .safeguardRebalancing false

/-! ## Art. 5: measures -/

#guard !MeasureType.services.availableOn ⟨2020, 6, 1⟩
#guard MeasureType.services.availableOn ⟨2021, 3, 1⟩
#guard MeasureType.customsDuties.availableOn ⟨2014, 7, 17⟩
#guard MeasureType.procurementPricePenalty.isProcurement

-- An EU trade mark (EUIPO) held by a national of the third country.
#guard ipMeasureMayCover ⟨true, true, true⟩
-- A national patent is outside.
#guard !ipMeasureMayCover ⟨false, false, true⟩

-- Art. 5(1a): step (b) only where no step (a) measure is available.
#guard stepPermitted true true true .unionAuthorisation
#guard !stepPermitted true true true .extensiveUnionLegislation
#guard stepPermitted false true false .extensiveUnionLegislation
#guard stepPermitted false false true .noDisproportionateBurden
#guard !stepPermitted false false false .noDisproportionateBurden

-- Art. 5(1b)(b): application on 1 March 2022, reviews on 1 September 2022, 2023 and 2024.
#guard reviewDate ⟨2022, 3, 1⟩ 0 == ⟨2022, 9, 1⟩
#guard reviewDate ⟨2022, 3, 1⟩ 1 == ⟨2023, 9, 1⟩
#guard reviewDate ⟨2022, 3, 1⟩ 2 == ⟨2024, 9, 1⟩
-- Art. 5(1b)(c): terminated 31 August 2025, report by 28 February 2026.
#guard evaluationReportDate ⟨2025, 8, 31⟩ == ⟨2026, 2, 28⟩

-- Fixtures for public procurement, amounts in cents.

/-- Art. 5(1)(c): a Union supplier, tender of 1 million with 50 % third-country content. -/
def halfTender : Tender := ⟨false, 100000000, 50000000⟩

/-- Art. 5(1)(c): a Union supplier, tender of 1 million with 50.01 % third-country content. -/
def majorityTender : Tender := ⟨false, 100000000, 50010000⟩

/-- Art. 5(1)(c): a supplier established in and operating from the third country. -/
def thirdCountrySupplier : Tender := ⟨true, 80000000, 0⟩

/-- Art. 5(1)(c)(ii): a Union supplier with 40 % third-country content. -/
def mixedTender : Tender := ⟨false, 100000000, 40000000⟩

-- Threshold of 5 million on the estimated contract value.
#guard !excluded halfTender 900000000 500000000
#guard excluded majorityTender 900000000 500000000
#guard excluded thirdCountrySupplier 900000000 500000000
#guard !excluded thirdCountrySupplier 400000000 500000000
-- Price penalty of 20 %: 1,080,000 for the mixed tender, 960,000 for the third-country one.
#guard evaluatedPrice mixedTender 2000 == 108000000
#guard evaluatedPrice thirdCountrySupplier 2000 == 96000000
#guard contentAboveHalf 5001 10000 == AntiCoercion.tenderExcluded 5001 5000

/-! ## Art. 6: origin of services -/

#guard naturalPersonOrigin "US" none "US"
#guard naturalPersonOrigin "IN" (some "US") "US"
#guard !naturalPersonOrigin "IN" none "US"

/-- Art. 6(2)(b)(ii): a Dublin subsidiary with real operations in Ireland. -/
def dublinSub : LegalPerson :=
  { constitutedIn := "IE", substantiveOpsThere := true, commercialPresenceInUnion := true,
    establishedIn := "IE", effectiveLink := true, equity := [("US", 10000)], controller := some "US" }

/-- Art. 6(2) second subparagraph: a letterbox company in Luxembourg, owned 60 % from China and
controlled from the United States. -/
def letterbox : LegalPerson :=
  { constitutedIn := "LU", substantiveOpsThere := false, commercialPresenceInUnion := true,
    establishedIn := "LU", effectiveLink := false, equity := [("CN", 6000), ("US", 4000)],
    controller := some "US" }

/-- Art. 6(2)(b)(i): a provider supplying cross-border from its home country. -/
def crossBorder : LegalPerson :=
  { constitutedIn := "US", substantiveOpsThere := true, commercialPresenceInUnion := false,
    establishedIn := "US", effectiveLink := false, equity := [], controller := none }

#guard dublinSub.origin == ["IE"]
#guard letterbox.origin == ["CN", "US"]
#guard crossBorder.origin == ["US"]
#guard ({ letterbox with equity := [("CN", 5000), ("US", 5000)] }).origin == ["US"]

/-! ## Art. 7: suspension, modification and repeal -/

#guard maySuspend .otherAgreementAdjudicated { compensation := true }
#guard !maySuspend .safeguardRebalancing { compensation := true }
#guard mustRepeal .safeguardRebalancing { safeguardEnded := true }
#guard mustRepeal .wtoAuthorised { mutuallySatisfactorySolution := true }
#guard !mustRepeal .concessionModification { compliance := true }
#guard procedureFor true == .immediate
#guard procedureFor false == .examination
-- Urgent act adopted on Monday 2 March 2026: submission by 16 March, valid until 2 September.
#guard urgentSubmissionDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard urgentValidityEnd ⟨2026, 3, 2⟩ == (⟨2026, 9, 2⟩ : Date).toDays

/-! ## Art. 8: committee -/

#guard committeeOutcome (ballot2026 (fun _ => .abstain)) == .cannotAdopt
#guard committeeOutcome (ballot2026 (fun _ => .inFavour)) == .mustAdopt

/-! ## Art. 9: information gathering -/

#guard informationGatheringDone .intellectualProperty ⟨true, true⟩ ConsultationTopic.all
#guard !informationGatheringDone .intellectualProperty ⟨true, true⟩ [.impact]
#guard !informationGatheringDone .customsDuties ⟨true, false⟩ []
#guard !mayReveal true false
#guard mayReveal true true
#guard confidentialityRequestComplete false true
#guard mayDisregard false false
#guard !mayDisregard true false
#guard !individualRightToBeHeard true true

/-! ## Arts. 10 and 12: dates -/

-- 13 February 2022 is a Sunday: the review deadline moves to Monday 14 February 2022.
#guard isWeekend (⟨2022, 2, 13⟩ : Date).toDays
#guard reviewDeadline [] == (⟨2022, 2, 14⟩ : Date).toDays
#guard OfficialJournal.entryIntoForce published none == ⟨2014, 7, 17⟩

end EuLaw.Trade.Enforcement.Tests
