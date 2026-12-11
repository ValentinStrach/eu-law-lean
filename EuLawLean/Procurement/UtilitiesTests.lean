import EuLawLean.Procurement.Utilities

/-!
# Directive 2014/25/EU: realistic cases

Each scenario follows a utility through the Directive: contracting entity status (Art. 4), relevant
activity (Arts. 8 to 14, 19), threshold (Art. 15, Delegated Regulation 2025/2150), exclusions
(Arts. 23, 28 to 30), exposure to competition (Arts. 34, 35, Annex IV), procedures and time limits
(Arts. 44 to 47, 67) and modifications (Art. 89). Holidays are illustrative.
-/

namespace EuLaw.Procurement.Utilities.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.Utilities

/-! ## 1. A municipal water and heat company (public undertaking, Art. 4(2)) -/

-- The city holds 100 % of the shares: dominant influence is presumed.
def cityWorks : Entity := { majorityCapital := true, activities := [.water, .gasHeat] }
#guard cityWorks.publicUndertaking
#guard cityWorks.isContractingEntity
-- If the presumption were rebutted and no other influence shown, not a contracting entity.
#guard !({ cityWorks with presumptionRebutted := true } : Entity).isContractingEntity
-- Pipes for the drinking water network: EUR 6 000 000 of works, above EUR 5 404 000.
def pipes : Contract :=
  { purpose := some .water, procurement := ⟨.works, .subCentral, false, true⟩, value := 6000000 }
#guard appliesTo utilThresholds2026 cityWorks pipes
-- Water meters for EUR 430 000: below the EUR 432 000 supplies threshold (a sub-central
-- authority under Directive 2014/24 would be above its EUR 216 000 threshold).
def meters : Contract :=
  { purpose := some .water, procurement := ⟨.supplies, .subCentral, false, true⟩, value := 430000 }
#guard !appliesTo utilThresholds2026 cityWorks meters
#guard thresholds2026.covered meters.procurement 430000
-- The same meters bought in 2025 at EUR 440 000: below EUR 443 000; in 2026 above EUR 432 000.
#guard !utilThresholds2024.covered meters.procurement 440000
#guard utilThresholds2026.covered meters.procurement 440000
#guard utilThresholdsAt ⟨2026, 12, 11⟩ == some utilThresholds2026
#guard utilThresholdsAt ⟨2028, 1, 1⟩ == none
-- Art. 16(1): a EUR 380 000 maintenance contract with a EUR 60 000 renewal option is covered.
#guard Value.Estimate.covered utilThresholds2026 ⟨.services, .subCentral, false, true⟩
  { base := 380000, renewals := [60000] }
-- Art. 16(8), (10): a EUR 6.2m treatment plant in lots; the EUR 900 000 landscaping lot (14.5 %)
-- may be awarded outside the Directive, the EUR 2.1m civil engineering lots may not.
def plantLots : List Value.Lot :=
  [⟨2100000, false⟩, ⟨2100000, false⟩, ⟨1100000, false⟩, ⟨900000, true⟩]
#guard Value.aggregate plantLots = 6200000
#guard Value.smallLotsOk .works plantLots
#guard !Value.lotCovered utilThresholds2026 pipes.procurement plantLots ⟨900000, true⟩
#guard Value.lotCovered utilThresholds2026 pipes.procurement plantLots ⟨2100000, false⟩
-- Art. 16(2): a regional unit buying independently counts its own EUR 300 000 only.
#guard operationalUnitsValue true 300000 [300000, 250000] = 300000
#guard operationalUnitsValue false 300000 [300000, 250000] = 550000
-- Social services (Annex XVII): EUR 1 000 000 in both bienniums.
#guard utilThresholds2026.threshold ⟨.socialServices, .subCentral, false, true⟩ = 1000000
-- Art. 23(a): buying bulk water from a neighbouring utility is excluded.
#guard !appliesTo utilThresholds2026 cityWorks { pipes with exclusions := [.waterPurchase] }
-- Art. 23(b): buying gas for the heating plant is excluded (Art. 8(1) activity).
#guard !appliesTo utilThresholds2026 cityWorks
  { pipes with purpose := some .gasHeat, exclusions := [.energySupply] }
-- The office cleaning contract of the company is not for a relevant activity (Art. 19(1)); the
-- company is not a contracting authority, so neither Directive applies.
#guard contractRegime cityWorks none false == .outside
#guard !appliesTo utilThresholds2026 cityWorks { pipes with purpose := none }

/-! ## 2. Aigner: a district heating company that is a body governed by public law -/

-- C-393/06: Fernwärme Wien, wholly owned by the city and meeting needs in the general interest.
def districtHeat : Entity := { contractingAuthority := true, activities := [.gasHeat] }
#guard contractRegime districtHeat (some .gasHeat) false == .utilities
-- Its contracts for other activities (in the case, refrigeration plants for an office complex,
-- planned in competition with other undertakings) fall under 2014/24.
#guard contractRegime districtHeat none false == .publicSector
-- A water contract of an entity not active in water is not a utilities contract either.
#guard contractRegime districtHeat (some .water) false == .publicSector

/-! ## 3. Private entities and special or exclusive rights (Art. 4(1)(b), (3)) -/

-- A private bus company operating a city network under an exclusive right granted by law.
def busCo : Entity := { rightsLimitingActivity := true, activities := [.transport] }
#guard busCo.isContractingEntity
-- The same right awarded as a public service contract after competitive tendering under
-- Art. 5(3) of Regulation 1370/2007 (Annex II(e)): not a special or exclusive right.
#guard !({ busCo with rightsGrantedOpenly := true } : Entity).isContractingEntity
-- A private company without rights and without public influence: never a contracting entity.
#guard !({ activities := [.postal] } : Entity).isContractingEntity
-- No relevant activity, no contracting entity, even for a contracting authority.
#guard !({ contractingAuthority := true } : Entity).isContractingEntity

/-! ## 4. Supply to public networks by industrial producers (Arts. 8(2), 9(2), 10(3)) -/

-- A paper mill producing electricity for its own consumption feeds 25 %, 28 %, 27 % and 26 % of
-- its production into the grid (preceding three years and the current year): not more than 30 %.
def millPower : OwnProduction :=
  { linkedToOtherActivity := true, onlyOwnExploitation := true,
    years := [(25, 100), (28, 100), (27, 100), (26, 100)] }
#guard supplyNotRelevant .electricity false millPower
-- A municipal (contracting authority) plant cannot use the carve-out.
#guard !supplyNotRelevant .electricity true millPower
-- Heat: the ceiling is 20 % of turnover, so 26.5 % on average is too much.
#guard !supplyNotRelevant .gasHeat false millPower
-- No data: the carve-out is not established.
#guard !supplyNotRelevant .electricity false { millPower with years := [] }
-- 35 % of production fed in on average: over 30 %.
#guard !supplyNotRelevant .electricity false
  { millPower with years := [(35, 100), (35, 100), (35, 100)] }
-- Art. 10(2): an irrigation dam whose water is 25 % for drinking water is covered; 20 % is not.
#guard waterConnectedCovered true (.hydraulic 25 100)
#guard !waterConnectedCovered true (.hydraulic 20 100)
#guard waterConnectedCovered true .sewage
-- Art. 13(1)(b): mailroom management by the postal operator, postal services not exempted.
#guard otherPostalServicesCovered true false

/-! ## 5. Mixed contracts and several activities (Arts. 5, 6) -/

-- Meters (supplies, EUR 300 000) with reading services (EUR 200 000): a supply contract.
#guard mainSubject (.supplies, 300000) (.services, 200000) == .supplies
#guard mainSubject (.supplies, 150000) (.services, 200000) == .services
-- A single contract with a concession part: governed by this Directive only if the procurement
-- part (EUR 400 000) reaches the threshold; at EUR 450 000 it does.
#guard !mixedSingleContract utilThresholds2026 ⟨.services, .subCentral, false, true⟩ 400000
  .concession
#guard mixedSingleContract utilThresholds2026 ⟨.services, .subCentral, false, true⟩ 450000
  .concession
-- With a part covered by no Directive (say, EUR 50 000 of office furniture beside EUR 450 000 of
-- network services), this Directive governs the whole contract whatever that part is worth.
#guard mixedSingleContract utilThresholds2026 ⟨.services, .subCentral, false, true⟩ 450000
  .notCovered
-- A billing system serving the water network (utility) and the city's tax office (2014/24),
-- principal purpose undeterminable: Directive 2014/24 (Art. 6(3)(a)).
#guard severalActivities none .publicSector == .publicSector
#guard severalActivities (some .utilities) .publicSector == .utilities

/-! ## 6. Affiliated undertakings and joint ventures (Arts. 28 to 30) -/

-- An energy group's IT subsidiary: services turnover from the group 8.2m, 8.0m, 8.4m out of
-- 10m each year (82 % on average): excluded.
def itSub : List YearTurnover := [⟨8200000, 10000000⟩, ⟨8000000, 10000000⟩, ⟨8400000, 10000000⟩]
#guard eightyPercent itSub
def gridCo : Entity := { majorityVotes := true, activities := [.electricity] }
def itContract : Contract :=
  { purpose := some .electricity, procurement := ⟨.services, .subCentral, false, true⟩,
    value := 2500000 }
#guard appliesTo utilThresholds2026 gridCo itContract
#guard !appliesTo utilThresholds2026 gridCo
  { itContract with exclusions := [.affiliated .consolidated itSub false] }
-- 78 % on average: the contract must be tendered.
#guard !eightyPercent [⟨7800, 10000⟩, ⟨7800, 10000⟩, ⟨7800, 10000⟩]
-- Exactly 80 %: enough for Art. 29, not for Art. 28 ("more than 80 %").
#guard eightyPercent [⟨800, 1000⟩, ⟨800, 1000⟩, ⟨800, 1000⟩]
#guard !InHouse.activityTest [⟨800, 1000⟩, ⟨800, 1000⟩, ⟨800, 1000⟩]
-- Only two years of data and not a new undertaking: the test cannot be run.
#guard !(Exclusion.affiliated .consolidated [⟨900, 1000⟩, ⟨900, 1000⟩] false).applies gridCo
-- A subsidiary created last year shows the turnover by business projections (Art. 29(5)).
#guard (Exclusion.affiliated .consolidated [⟨900, 1000⟩, ⟨900, 1000⟩] true).applies gridCo
-- A new undertaking without any turnover or projection: no exclusion.
#guard !(Exclusion.affiliated .consolidated [] true).applies gridCo
-- Not affiliated: no exclusion, whatever the turnover.
#guard !(Exclusion.affiliated .none itSub false).applies gridCo
-- Art. 28 is open only to contracting authorities: the grid company (public undertaking) cannot
-- use it; a municipality can.
#guard !(Exclusion.inHouse .sole [⟨900, 1000⟩] .none).applies gridCo
#guard (Exclusion.inHouse .sole [⟨900, 1000⟩] .none).applies districtHeat
-- Art. 30: a joint venture of three utilities set up for five years, members bound for five
-- years: excluded; members bound for two years only: not.
#guard jointVentureOk true true 60 60
#guard !jointVentureOk true true 60 24
#guard !jointVentureOk true true 24 24
-- Art. 32: R&D co-financed and shared with a university falls outside the Directive.
#guard (Exclusion.research false true).applies gridCo
#guard !(Exclusion.research true true).applies gridCo

/-! ## 7. Exposure to competition (Arts. 34, 35, Annex IV) -/

/-- Illustrative Commission holidays in 2027 (Easter, 1 May, Ascension, Whit Monday, 15 August,
    1 and 2 November). -/
def commissionHol : List Date :=
  [⟨2027, 3, 25⟩, ⟨2027, 3, 26⟩, ⟨2027, 3, 29⟩, ⟨2027, 5, 1⟩, ⟨2027, 5, 6⟩, ⟨2027, 5, 7⟩,
   ⟨2027, 5, 9⟩, ⟨2027, 5, 17⟩, ⟨2027, 8, 15⟩, ⟨2027, 11, 1⟩, ⟨2027, 11, 2⟩]

-- A Member State asks on Monday 1 March 2027 for electricity retail in its territory, Annex III
-- legislation implemented, with the regulator's reasoned position: 90 working days, from
-- Tuesday 2 March: Tuesday 13 July 2027.
def retail : ExposureRequest :=
  { received := ⟨2027, 3, 1⟩, freeAccessPresumed := true, nraPosition := true }
#guard retail.period = 90
#guard Date.ofDays (retail.deadline commissionHol) == ⟨2027, 7, 13⟩
-- Without the regulator's position: 105 working days, Tuesday 3 August 2027.
#guard Date.ofDays ({ retail with nraPosition := false }.deadline commissionHol) == ⟨2027, 8, 3⟩
-- Free access not presumed: 130 working days, Tuesday 7 September 2027; both: 145, 28 September.
#guard Date.ofDays ({ retail with freeAccessPresumed := false }.deadline commissionHol) ==
  ⟨2027, 9, 7⟩
#guard Date.ofDays
  ({ retail with freeAccessPresumed := false, nraPosition := false }.deadline commissionHol) ==
  ⟨2027, 9, 28⟩
-- Complete information only on 15 April 2027: the period runs from then, 24 August 2027.
#guard Date.ofDays ({ retail with completeOn := some ⟨2027, 4, 15⟩ }.deadline commissionHol) ==
  ⟨2027, 8, 24⟩
-- No implementing act: still subject on 13 July, exempt from 14 July 2027 (Art. 35(3)(b)).
#guard !exemptOn commissionHol retail none ⟨2027, 7, 13⟩
#guard exemptOn commissionHol retail none ⟨2027, 7, 14⟩
-- A positive act adopted on 30 June 2027 exempts from that day.
#guard exemptOn commissionHol retail (some (⟨2027, 6, 30⟩, true)) ⟨2027, 7, 1⟩
#guard !exemptOn commissionHol retail (some (⟨2027, 6, 30⟩, true)) ⟨2027, 6, 29⟩
-- A negative act adopted on 30 June 2027 keeps the activity subject to the Directive.
#guard !exemptOn commissionHol retail (some (⟨2027, 6, 30⟩, false)) ⟨2027, 12, 1⟩
-- A negative act adopted too late (20 July) cannot undo the tacit exemption.
#guard exemptOn commissionHol retail (some (⟨2027, 7, 20⟩, false)) ⟨2027, 12, 1⟩
-- Once exempt, the contracts for the activity leave the Directive.
#guard !appliesTo utilThresholds2026 gridCo { itContract with exposed := true }

/-! ## 8. Procedures and periodic indicative notices (Arts. 44, 67) -/

#guard available none .negotiatedWithCall
#guard available none .competitiveDialogue
#guard !available none .negotiatedWithoutCall
#guard available (some .commodityMarket) .negotiatedWithoutCall
#guard callAllowed .pin .restricted
#guard !callAllowed .pin .openProcedure
#guard callAllowed .qualificationNotice .competitiveDialogue
#guard !callAllowed .qualificationNotice .openProcedure
-- A PIN sent on 1 March 2026 can be the call for an invitation to confirm interest sent on
-- 5 April 2026 (35 days later), or up to 1 March 2027, not on 20 March 2026 or 2 March 2027.
def railPin : Pin := { sent := ⟨2026, 3, 1⟩ }
#guard railPin.validCall ⟨2026, 4, 5⟩
#guard railPin.validCall ⟨2027, 3, 1⟩
#guard !railPin.validCall ⟨2026, 3, 20⟩
#guard !railPin.validCall ⟨2027, 3, 2⟩
-- Published on the buyer profile: not a valid call (Art. 67(2) second subparagraph).
#guard !({ railPin with onBuyerProfile := true } : Pin).validCall ⟨2026, 4, 5⟩
-- It covers 12 months, longer only for social services.
#guard !railPin.covers false ⟨2027, 4, 1⟩
#guard railPin.covers true ⟨2027, 4, 1⟩
#guard railPin.allowsOpenReduction ⟨2026, 6, 1⟩

/-! ## 9. Time limits (Arts. 45 to 47, 73) -/

-- Open procedure: 35 days; 30 with electronic submission; 15 with a PIN or in urgency; 40 if
-- the documents are not available electronically.
#guard openMinDays {} = 35
#guard openMinDays { electronic := true } = 30
#guard openMinDays { pin := true, electronic := true } = 15
#guard openMinDays { urgency := true, documentsNotElectronic := true } = 15
#guard openMinDays { documentsNotElectronic := true } = 40
-- Contract notice sent Thursday 4 February 2027: 35 days end Thursday 11 March 2027; with
-- electronic submission, 30 days end Saturday 6 March, so Monday 8 March 2027.
#guard compliant [] ⟨2027, 2, 4⟩ ⟨2027, 3, 11⟩ 35
#guard !compliant [] ⟨2027, 2, 4⟩ ⟨2027, 3, 10⟩ 35
#guard compliant [] ⟨2027, 2, 4⟩ ⟨2027, 3, 8⟩ (openMinDays { electronic := true })
-- Restricted procedure: requests 30 days as a rule, at least 15.
#guard requestsMinDays false = 30
#guard requestsMinDays true = 15
-- Tenders: invitation sent Monday 7 June 2027, no agreement: 10 days, Thursday 17 June 2027.
#guard tenderMinDays none false = 10
#guard compliant [] ⟨2027, 6, 7⟩ ⟨2027, 6, 17⟩ (tenderMinDays none false)
#guard !compliant [] ⟨2027, 6, 7⟩ ⟨2027, 6, 16⟩ (tenderMinDays none false)
-- Documents sent by other means: 15 days, Tuesday 22 June 2027.
#guard tenderMinDays none true = 15
#guard compliant [] ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ (tenderMinDays none true)
-- Seven days agreed with all candidates: allowed, and no Art. 73(1) prolongation.
#guard tenderMinDays (some 7) true = 7
#guard compliant [] ⟨2027, 6, 7⟩ ⟨2027, 6, 14⟩ (tenderMinDays (some 7) true)

/-! ## 10. Modification of a tram contract (Art. 89) -/

-- Rolling stock maintenance, EUR 8 000 000, of a public transport company.
def tramCare : Modification.Contract :=
  { procurement := ⟨.services, .subCentral, false, true⟩, initialValue := 8000000 }
-- De minimis (Art. 89(2)): below EUR 432 000 and below 10 % (800 000): EUR 400 000 is fine;
-- EUR 500 000 is above the threshold.
#guard allowed utilThresholds2026 tramCare (.deMinimis [400000] false)
#guard !allowed utilThresholds2026 tramCare (.deMinimis [500000] false)
-- Under Directive 2014/24 (sub-central threshold EUR 216 000) EUR 400 000 would not be de minimis.
#guard !Modification.allowed thresholds2026 tramCare (.deMinimis [400000] false)
-- New safety rules require extra work worth EUR 4 800 000 (60 %): allowed under Art. 89(1)(c)
-- with a notice; not allowed under Art. 72(1)(c) of Directive 2014/24.
#guard allowed utilThresholds2026 tramCare (.unforeseen true false 4800000)
#guard Modification.needsNotice (.unforeseen true false 4800000)
#guard !Modification.allowed utilThresholds2026 tramCare (.unforeseen true false 4800000)
-- Additional trams interoperable with the fleet, any value (Art. 89(1)(b)).
#guard allowed utilThresholds2026 tramCare (.additional true true 9000000)
-- A price increase in favour of the contractor not provided for: substantial (Art. 89(4)(b)).
#guard !allowed utilThresholds2026 tramCare (.notSubstantial false false true false false)

end EuLaw.Procurement.Utilities.Tests
