import EuLawLean.InternalMarket.NonRoadMachineryRoads

/-!
# Regulation (EU) 2025/14 (non-road mobile machinery on public roads): tests

Realistic cases run through `EuLaw.InternalMarket.NonRoadMachineryRoads`: the staged
application (law on 24 December 2026), scope of Art. 2, the route to the market, national
limits, economic operators, EU type-approval, amendments and validity, the certificate of
conformity, new technologies, individual approval, safeguard clauses, technical services,
penalties and the Art. 55 transition.
-/

namespace EuLaw.InternalMarket.NonRoadMachineryRoadsTests

open EuLaw.Time EuLaw.InternalMarket.NonRoadMachineryRoads

/-! ## Dates and staged application (Arts. 50, 56) -/

-- Art. 56: published on 8 January 2025, in force on 28 January 2025.
#guard inForce == ⟨2025, 1, 28⟩
-- Art. 56: on 24 December 2026 the Regulation is in force but only the voluntary regime runs.
#guard regimeAt ⟨2026, 12, 24⟩ == .voluntary
#guard regimeAt ⟨2025, 1, 27⟩ == .notInForce
#guard regimeAt ⟨2028, 1, 28⟩ == .voluntary
#guard regimeAt ⟨2028, 1, 29⟩ == .transitional
#guard regimeAt ⟨2036, 1, 29⟩ == .transitional
#guard regimeAt ⟨2036, 1, 30⟩ == .full
-- Art. 56: the manufacturer obligations (Art. 7), safeguards (Art. 34) and penalties (Art. 53)
-- are not yet applicable on 24 December 2026; Art. 50 (delegation) is.
#guard !articleApplies 7 ⟨2026, 12, 24⟩
#guard !articleApplies 34 ⟨2026, 12, 24⟩
#guard articleApplies 50 ⟨2026, 12, 24⟩
#guard articleApplies 7 ⟨2028, 1, 29⟩
-- Art. 50(2), (7): the Art. 16(2) power runs; the delegated acts are due before 29 January 2027.
#guard empowermentEffective 16 ⟨2026, 12, 24⟩
#guard !empowermentEffective 16 ⟨2030, 1, 28⟩
#guard !empowermentEffective 7 ⟨2026, 12, 24⟩
#guard ⟨2026, 12, 24⟩ < delegatedActsDeadline
-- Art. 50(6): a delegated act notified on 15 November 2026 can enter into force on
-- 15 January 2027 unless objected to; with the 2-month extension only from 15 March 2027.
#guard delegatedActMayEnterIntoForce ⟨2026, 11, 15⟩ ⟨2027, 1, 15⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2026, 11, 15⟩ ⟨2027, 1, 15⟩ true false false
#guard delegatedActMayEnterIntoForce ⟨2026, 11, 15⟩ ⟨2027, 3, 15⟩ true false false
#guard delegatedActMayEnterIntoForce ⟨2026, 11, 15⟩ ⟨2026, 12, 1⟩ false false true

/-! ## Scope (Arts. 2 to 4) -/

-- A self-propelled wheeled excavator, 25 km/h, one seat, first sold June 2028: mandatory.
#guard scope {} == .mandatory
-- Art. 2(2)(a), (b): a 50 km/h telehandler and a 6 km/h pedestrian-controlled roller are out.
#guard scope { designSpeedKmh := 50 } == .outside
#guard scope { designSpeedKmh := 6 } == .outside
#guard scope { designSpeedKmh := 7 } == .mandatory
#guard scope { designSpeedKmh := 40 } == .mandatory
-- Art. 2(2)(c): a road sweeper with four seating positions including the driver is out.
#guard scope { seats := 4 } == .outside
#guard scope { seats := 3 } == .mandatory
-- Art. 2(2)(d): a site dumper primarily carrying site materials stays in; a people mover not.
#guard scope { primarilyTransport := true } == .outside
-- Art. 2(2)(e): an agricultural tractor under Regulation 167/2013 is out.
#guard scope { otherVehicleRegulation := true } == .outside
-- Art. 2(2)(f): a mobile crane registered in December 2026 is outside the Regulation.
#guard scope { firstUse := ⟨2026, 12, 1⟩ } == .outside
#guard scope { firstUse := ⟨2028, 1, 29⟩ } == .mandatory
-- Art. 2(3): a 40-unit niche type, an airport tug and a fire-service vehicle are optional.
#guard scope { unitsPerYearInState := 40 } == .optional
#guard scope { optional := some .quarryPortAirport } == .optional
#guard scope { optional := some .civilProtection } == .optional
-- Art. 3(1): a towed implement without propulsion is not non-road mobile machinery.
#guard scope { selfPropelled := false } == .outside
-- Art. 4: category U.
#guard category {} == .U

/-! ## Route to the market (Arts. 2(3), 7(1), 17, 55, 56) -/

-- Art. 56: today a manufacturer may request EU type-approval or individual approval, and
-- national law continues to apply.
#guard routeLawful {} {} ⟨2026, 12, 24⟩ .euTypeApproval
#guard routeLawful {} {} ⟨2026, 12, 24⟩ .euIndividualApproval
#guard routeLawful {} {} ⟨2026, 12, 24⟩ .national
-- Before entry into force: national law only.
#guard !routeLawful {} {} ⟨2024, 6, 1⟩ .euTypeApproval
-- Art. 55: in 2030 a mandatory machine may still follow national law if the State applies it.
#guard routeLawful {} {} ⟨2030, 3, 1⟩ .national
#guard !routeLawful {} { appliesNationalLaw := false } ⟨2030, 3, 1⟩ .national
-- Arts. 7(1), 17: from 30 January 2036 EU approval is required.
#guard !routeLawful {} {} ⟨2036, 6, 1⟩ .national
#guard routeLawful {} {} ⟨2036, 6, 1⟩ .euTypeApproval
-- Art. 2(3): an optional airport tug may keep national law after 2036.
#guard routeLawful { optional := some .quarryPortAirport } {} ⟨2037, 1, 1⟩ .national
-- Machinery outside the Regulation (60 km/h) cannot get an EU approval under it.
#guard !routeLawful { designSpeedKmh := 60 } {} ⟨2030, 1, 1⟩ .euTypeApproval
-- Art. 56, second paragraph: early protection on request, without prejudice to Art. 5(6).
#guard earlyProtected {} ⟨2026, 12, 24⟩
#guard !earlyProtected {} ⟨2025, 1, 27⟩
#guard !earlyProtected { art5_6Limit := true } ⟨2026, 12, 24⟩
#guard !earlyProtected { isNew := false } ⟨2026, 12, 24⟩
-- Art. 56, third paragraph: after a first early approval, further complying ones are due.
#guard !mayRefuseFurtherApproval true true true
#guard mayRefuseFurtherApproval true false true

/-! ## National limits (Art. 5(5), (6)) -/

-- Art. 5(6)(b): a 60-tonne crawler crane may be refused registration for road damage.
#guard mayRestrict { excessiveMass := true } .registration
#guard mayRestrict { automatedRestricted := true } .circulation
#guard !mayRestrict { excessiveMass := true } .makingAvailable
#guard !mayRestrict {} .circulation

/-! ## Economic operators (Arts. 7 to 15) -/

-- Art. 14(a): a dealer that rebadges a loader under its own brand is the manufacturer.
#guard effectiveRole .distributor true false == .manufacturer
#guard effectiveRole .importer false false == .importer
-- Arts. 7(3), 18(1): a Japanese manufacturer needs a Union representative.
#guard !representativesOk false true {}
#guard representativesOk false true { marketSurveillance := true, typeApproval := true }
#guard representativesOk false true { samePerson := true }
#guard !representativesOk false true { marketSurveillance := true }
#guard representativesOk true true {}
-- Arts. 8(3), 11(4): placed on 1 March 2029, the CoC copy is kept until 1 March 2039.
#guard retentionEnd ⟨2029, 3, 1⟩ == ⟨2039, 3, 1⟩
#guard mustKeep .manufacturer .informationPackage ⟨2029, 3, 1⟩ ⟨2039, 3, 1⟩
#guard !mustKeep .manufacturer .informationPackage ⟨2029, 3, 1⟩ ⟨2039, 3, 2⟩
#guard !mustKeep .importer .informationPackage ⟨2029, 3, 1⟩ ⟨2030, 1, 1⟩
#guard mustKeep .importer .cocCopy ⟨2029, 3, 1⟩ ⟨2030, 1, 1⟩
#guard !mustKeep .distributor .cocCopy ⟨2029, 3, 1⟩ ⟨2030, 1, 1⟩
-- Art. 15: identification of suppliers for 10 years.
#guard mustIdentify .distributor ⟨2029, 3, 1⟩ ⟨2035, 1, 1⟩
#guard !mustIdentify .other ⟨2029, 3, 1⟩ ⟨2035, 1, 1⟩
-- Art. 12(2): a type-approved machine without its CoC may not be resold.
#guard distributorMay {}
#guard !distributorMay { coc := false }
#guard !distributorMay { plate := false }
#guard !distributorMay { userDocuments := false }
#guard !distributorMay { suspectsNonConformity := true }

/-! ## EU type-approval (Arts. 18 to 27) -/

-- Arts. 18, 20: a first application with folder, adequate production and compliance: granted.
#guard mayGrant {} {} false
#guard !mayGrant { informationFolder := false } {} false
#guard !mayGrant { otherApplications := 1 } {} false
#guard !mayGrant { typesCovered := 2 } {} false
#guard !mayGrant {} { copArrangements := false } false
#guard !mayGrant {} { alreadyApproved := true } false
-- Art. 20(4): approval ended 30 June 2040, package kept until 30 June 2050.
#guard packageRetentionEnd ⟨2040, 6, 30⟩ == ⟨2050, 6, 30⟩
-- Art. 21(3): certificate issued 31 January 2029, copy to other States by 28 February 2029.
#guard certificateCopyDeadline ⟨2029, 1, 31⟩ == ⟨2029, 2, 28⟩
-- Art. 22(3): self-testing means only a file check; in-house services may not supervise.
#guard authorityChecksOnlyFile .manufacturer
#guard !authorityChecksOnlyFile .technicalService
#guard !supervisorAllowed .supervised true
#guard supervisorAllowed .supervised false
-- Art. 23(5): inadequate arrangements require a response.
#guard copResponseAllowed false (some .withdraw)
#guard !copResponseAllowed false none
-- Art. 25: a new tyre size requiring braking tests is an extension; a new paint code a revision.
#guard amendment { particularsChanged := true, furtherTests := true } == .extension
#guard amendment { particularsChanged := true } == .revision
#guard amendment { newRequirements := true } == .extension
#guard amendment { newRequirements := true, newRequirementsIrrelevant := true } == .none
#guard amendment { certificateInfoChanged := true } == .extension
#guard nextExtensionNumber 2 == 3
-- Art. 27: validity ends on discontinuation, withdrawal, or 24 months after new requirements.
#guard validOn {} ⟨2050, 1, 1⟩
#guard !validOn { discontinued := some ⟨2031, 5, 1⟩ } ⟨2031, 5, 1⟩
#guard validOn { discontinued := some ⟨2031, 5, 1⟩ } ⟨2031, 4, 30⟩
#guard !validOn { withdrawn := some ⟨2030, 2, 1⟩ } ⟨2030, 3, 1⟩
#guard newRequirementsLapse ⟨2030, 1, 1⟩ == ⟨2032, 1, 1⟩
#guard discontinuationNoticeDeadline ⟨2031, 5, 10⟩ == ⟨2031, 6, 10⟩

/-! ## Certificate of conformity and plate (Arts. 28, 29) -/

#guard cocDeliveryOk {}
#guard !cocDeliveryOk { chargeCents := 5000 }
#guard !cocDeliveryOk { conditional := true }
#guard !cocDeliveryOk { paperRequested := true }
#guard cocDeliveryOk { paperRequested := true, paperProvided := true }
-- Art. 28(5): produced 15 May 2029, duplicate requested 1 May 2039 for EUR 80 costing EUR 90.
#guard duplicateDue ⟨2029, 5, 15⟩ ⟨2039, 5, 1⟩ 8000 9000
#guard !duplicateDue ⟨2029, 5, 15⟩ ⟨2039, 5, 16⟩ 8000 9000
#guard !duplicateDue ⟨2029, 5, 15⟩ ⟨2039, 5, 1⟩ 12000 9000
#guard plateAndCocRequired true
#guard !plateAndCocRequired false
-- Art. 29(2): the first plate implementing act is due on 29 July 2027.
#guard plateActDeadline == ⟨2027, 7, 29⟩

/-! ## New technologies (Art. 30) -/

-- Art. 30(2): a remotely driven sweeper with camera mirrors, tested by a technical service.
#guard ({} : Exemption).conditionsMet
#guard !({ testsDemonstrate := false } : Exemption).conditionsMet
-- Art. 30(3): at least 36 months of validity.
#guard validityRestrictionOk ⟨2029, 1, 1⟩ ⟨2032, 1, 1⟩
#guard !validityRestrictionOk ⟨2029, 1, 1⟩ ⟨2031, 12, 31⟩
-- Art. 30(4), (5): provisional approval of Germany accepted in writing by Austria.
#guard provisionalValidIn "DE" ["AT"] "AT"
#guard !provisionalValidIn "DE" ["AT"] "FR"
-- Art. 30(6): refusal applicable 1 April 2030, revocation 1 October 2030; sell-off in AT.
#guard provisionalRevocation ⟨2030, 4, 1⟩ == ⟨2030, 10, 1⟩
#guard sellOffAllowed "DE" ["AT"] "AT" {}
#guard !sellOffAllowed "DE" ["AT"] "AT" { provisionalCoc := false }
#guard !sellOffAllowed "DE" ["AT"] "IT" {}

/-! ## EU individual approval (Art. 32) -/

#guard mustGrantIndividual .owner true
#guard mustGrantIndividual .importer true
#guard mustGrantIndividual (.representative true true) true
#guard !mustGrantIndividual (.representative false true) true
#guard !mustGrantIndividual .other true
#guard !mustGrantIndividual .manufacturer false

/-! ## Safeguard clauses (Arts. 33 to 36) -/

#guard mustEvaluate true
-- Art. 34(3): the operator ignored the period: provisional measures.
#guard provisionalMeasureRequired true false false
#guard !provisionalMeasureRequired true true false
#guard !provisionalMeasureRequired false false true
-- Art. 35(3), (4): notified 10 March 2029.
#guard otherStatesDeadline ⟨2029, 3, 10⟩ == ⟨2029, 4, 10⟩
#guard objectionDeadline ⟨2029, 3, 10⟩ == ⟨2029, 6, 10⟩
#guard unionOutcome ⟨2029, 3, 10⟩ ⟨2029, 6, 11⟩ none false == .similarMeasures
#guard unionOutcome ⟨2029, 3, 10⟩ ⟨2029, 6, 11⟩ (some ⟨2029, 7, 1⟩) false
  == .similarMeasures
#guard unionOutcome ⟨2029, 3, 10⟩ ⟨2029, 4, 1⟩ none true == .commissionDecides
-- Art. 35(10): owner paid EUR 1 200 for a brake repair; the recall requires EUR 900.
#guard reimbursement 120000 90000 == 90000
#guard reimbursement 50000 90000 == 50000
-- Art. 36(2), (3): France refuses recognition on 2 May 2029.
#guard art36Consequence ⟨2029, 5, 2⟩ ⟨2029, 5, 30⟩ .confirms == some true
#guard art36Consequence ⟨2029, 5, 2⟩ ⟨2029, 6, 1⟩ .objects == some false
#guard art36Consequence ⟨2029, 5, 2⟩ ⟨2029, 6, 3⟩ .objects == none

/-! ## Technical services (Arts. 40 to 44) -/

#guard mayBeDesignated .inHouse .A
#guard !mayBeDesignated .inHouse .B
#guard mayBeDesignated .approvalAuthority .D
#guard reassessmentDue ⟨2028, 3, 1⟩ == ⟨2031, 3, 1⟩
#guard !mayAct .independent .A false
#guard mayAct .independent .A true
#guard mayAct .inHouse .A false

/-! ## Penalties, review and transition (Arts. 53 to 55) -/

#guard penaltyRequired false .noApproval
#guard !penaltyRequired true .noApproval
#guard penaltyRequired true .technicalServiceRequirements
#guard !penaltyRequired false .technicalServiceRequirements
#guard penaltiesNotification == ⟨2028, 1, 28⟩
#guard memberStateReview < commissionReview
-- Art. 55: a machine placed on 1 July 2030 under German national type-approval law.
#guard nationalLawAllowed ⟨2030, 7, 1⟩ ⟨2030, 7, 1⟩
#guard !nationalLawAllowed ⟨2030, 7, 1⟩ ⟨2036, 2, 1⟩
#guard !nationalLawAllowed ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩

end EuLaw.InternalMarket.NonRoadMachineryRoadsTests
