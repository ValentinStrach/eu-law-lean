import EuLawLean.Transport.DangerousGoods

/-!
# Directive 2008/68/EC: concrete cases

Operations and operators are invented illustrations. Derogation identifiers and expiry dates
are those listed in the consolidated Annexes; authorisation dates marked "hypothetical" are
not taken from the Annexes, which do not print them.
-/

namespace EuLaw.Transport.DangerousGoodsTests

open EuLaw.Time EuLaw.Transport.DangerousGoods

/-! ## Art. 13 and Art. 1(3): dates -/

#guard entryIntoForce == ⟨2008, 10, 20⟩
#guard optOutDeadline == ⟨2009, 10, 20⟩

/-! ## Art. 1(1): scope -/

/-- Art. 1(1): A petrol tanker from Antwerp to Liège, national transport in Belgium. -/
def antwerpLiege : Operation := { mode := .road, memberState := "BE", carrierState := "BE" }
/-- Art. 1(1)(a): A military fuel convoy of the armed forces. -/
def militaryConvoy : Operation := { antwerpLiege with armedForces := true }
/-- Art. 1(1)(c): A Rhine car ferry only crossing the river. -/
def rhineFerry : Operation := { mode := .inlandWaterway, memberState := "DE", ferryOnlyCrossing := true }
/-- Art. 1(1)(d): Internal transfers inside a fenced chemical park. -/
def chemicalPark : Operation := { mode := .rail, memberState := "DE", whollyWithinEnclosedArea := true }
/-- Art. 4: A tank barge from Rotterdam to Basel (Switzerland). -/
def rotterdamBasel : Operation := { mode := .inlandWaterway, geography := .thirdCountry }
/-- Art. 1(1): Unloading at the Liège depot. -/
def liegeUnloading : Operation := { antwerpLiege with activity := .unloading }

#guard inScope antwerpLiege
#guard !inScope militaryConvoy
#guard !inScope rhineFerry
#guard !inScope chemicalPark
#guard !inScope rotterdamBasel
#guard inScope liegeUnloading
#guard exclusions militaryConvoy == [.armedForces]

/-! ## Art. 2(4) and (5): vehicles and wagons -/

/-- Art. 2(4): A farm tractor limited to 40 km/h when carrying fertiliser of class 5.1. -/
def slowTractor : RoadUnit := { kind := .agriculturalOrForestryTractor, wheels := 4, designSpeedKmh := 40, speedWhenCarryingKmh := 40 }
/-- Art. 2(4): A fast tractor at 60 km/h. -/
def fastTractor : RoadUnit := { slowTractor with designSpeedKmh := 60, speedWhenCarryingKmh := 60 }
/-- Art. 2(4): A three-wheeled delivery vehicle. -/
def threeWheeler : RoadUnit := { kind := .motorVehicle, wheels := 3, designSpeedKmh := 80, speedWhenCarryingKmh := 80 }
/-- Art. 2(4): A tank semi-trailer. -/
def semiTrailer : RoadUnit := { kind := .trailer, wheels := 6, designSpeedKmh := 0, speedWhenCarryingKmh := 0 }

#guard !isVehicle slowTractor
#guard isVehicle fastTractor
#guard !isVehicle threeWheeler
#guard isVehicle semiTrailer
#guard isWagon { ownPropulsion := false, runsOnOwnWheelsOnTracks := true, carriesGoods := true }
#guard !isWagon { ownPropulsion := true, runsOnOwnWheelsOnTracks := true, carriesGoods := true }

/-! ## Art. 1(3) and Art. 7(2): Annex III.1 -/

-- A Member State without inland waterways deciding on 1 September 2009 (timely).
#guard !annexIII1Applies (some (.noInlandWaterways, ⟨2009, 9, 1⟩)) false ⟨2015, 1, 1⟩
-- The same decision taken on 1 December 2009 (late): Annex III.1 applies.
#guard annexIII1Applies (some (.noInlandWaterways, ⟨2009, 12, 1⟩)) false ⟨2015, 1, 1⟩
-- Art. 7(2): transitional non-application until 30 June 2011 included.
#guard !annexIII1Applies none true ⟨2011, 6, 30⟩
#guard annexIII1Applies none true ⟨2011, 7, 1⟩
#guard annexII1Applies false == false

/-! ## Arts. 1(4), 1(5) and 5: national measures -/

#guard !art1_4Permitted .prescribedRoutes false
#guard art1_4Permitted .passengerTrains false

/-- Art. 5(1): C-120/19: heat-resistant lining required for LPG road tankers through a service-station licence. -/
def lpgLining : NationalMeasure := { linkedToTransportSafety := true, constructionRequirement := true, nationalTransportOnly := true, domesticFleetOnly := true }
/-- Art. 5(1): A national night-time driving ban for domestic tankers in national transport. -/
def nightBan : NationalMeasure := { lpgLining with constructionRequirement := false }
/-- Art. 1(5): C-120/19, paragraph 54: a ban on transit through an environmentally sensitive area. -/
def sensitiveArea : NationalMeasure := { linkedToTransportSafety := false, constructionRequirement := false, nationalTransportOnly := false, domesticFleetOnly := false }
/-- Art. 1(5): The lining requirement dressed up as environmental protection. -/
def disguisedLining : NationalMeasure := { sensitiveArea with constructionRequirement := true }

#guard !art5_1Permitted lpgLining
#guard art5_1Permitted nightBan
#guard !art5_1Permitted { nightBan with domesticFleetOnly := false }
#guard art1_5Permitted sensitiveArea
#guard !art1_5Permitted disguisedLining
#guard !art1_5Permitted nightBan

/-! ## Art. 6(2): requests -/

/-- Art. 6(2)(a): A request for small quantities of paints in retail delivery. -/
def smallQuantitiesRequest : Request := { mode := .road, ground := .smallQuantities, safetyNotCompromised := true }
#guard requestEligible smallQuantitiesRequest
#guard !requestEligible { smallQuantitiesRequest with mediumOrHighRadioactivity := true }
#guard !requestEligible { smallQuantitiesRequest with conditionsNoMoreStringent := false }
/-- Art. 6(2)(b)(ii): Art. 6(2)(b)(ii) is for rail only. -/
def designatedRoute : Request := { mode := .rail, ground := .localRailDesignatedRoute, safetyNotCompromised := true, designatedRoute := true, definedIndustrialProcess := true, closelyControlled := true }
#guard requestEligible designatedRoute
#guard !requestEligible { designatedRoute with mode := .road }

/-! ## Annexes I.3, II.3, III.3: numbering and listed expiry dates -/

/-- Art. 6(2)(a), Annex I.3: RO-a-BE-2 (uncleaned empty packaging). -/
def roABe2 : DerogationId := ⟨.road, .smallQuantities, "BE", 2⟩
/-- Art. 6(2)(b)(ii), Annex II.3: RA-bii-DE-2. -/
def raBiiDe2 : DerogationId := ⟨.rail, .localRailDesignatedRoute, "DE", 2⟩
/-- Art. 6(2)(b)(i), Annex III.3: IW-bi-DE-1 (packaged hazardous waste). -/
def iwBiDe1 : DerogationId := ⟨.inlandWaterway, .localShortDistance, "DE", 1⟩
#guard roABe2.code == "RO-a-BE-2"
#guard raBiiDe2.code == "RA-bii-DE-2"
#guard iwBiDe1.code == "IW-bi-DE-1"
#guard !DerogationId.wellFormed ⟨.road, .localRailDesignatedRoute, "DE", 9⟩
#guard sampleListed.length == 8
#guard sampleListed.all (fun e => e.validOn ⟨2027, 6, 30⟩)
#guard (sampleListed.filter (fun e => e.validOn ⟨2027, 7, 1⟩)).length == 4
#guard (sampleListed.filter (fun e => e.validOn ⟨2028, 1, 1⟩)).length == 3

/-! ## Art. 6(3) and (4): the lifecycle -/

-- Art. 6(3): the deemed authorisation of 30 June 2009 and six-year defaults.
#guard (defaultAuthorisation deemedAuthorisation).expiry == ⟨2015, 6, 30⟩
#guard (defaultAuthorisation ⟨2015, 6, 30⟩).expiry == ⟨2021, 6, 30⟩
#guard (defaultAuthorisation ⟨2021, 6, 30⟩).expiry == ⟨2027, 6, 30⟩
-- An authorisation of 5 May 2026 may fix 31 December 2028 (well within six years).
#guard Authorisation.wellFormed ⟨⟨2026, 5, 5⟩, ⟨2028, 12, 31⟩⟩
-- One fixing more than six years is not well formed.
#guard !Authorisation.wellFormed ⟨⟨2020, 1, 1⟩, ⟨2026, 1, 2⟩⟩
#guard Authorisation.wellFormed ⟨⟨2020, 1, 1⟩, ⟨2026, 1, 1⟩⟩

/-- Art. 6(3): RO-a-BE-4 (smoke detectors), with a hypothetical authorisation of 31 August 2021. -/
def beSmoke : Derogation := { id := ⟨.road, .smallQuantities, "BE", 4⟩, authorisations := [⟨⟨2021, 8, 31⟩, ⟨2027, 6, 30⟩⟩] }
#guard beSmoke.canRelyOn ⟨2027, 6, 30⟩
#guard !beSmoke.canRelyOn ⟨2027, 7, 1⟩
#guard !beSmoke.canRelyOn ⟨2021, 8, 30⟩
-- A pending extension request does not help.
#guard !{ beSmoke with extensionRequested := true }.canRelyOn ⟨2027, 7, 1⟩
-- A renewal decided on 15 June 2027 (hypothetical) cannot run to 30 June 2033 (beyond six years).
#guard !Authorisation.wellFormed ⟨⟨2027, 6, 15⟩, ⟨2033, 6, 30⟩⟩
/-- Art. 6(4): The same renewal running to 15 June 2033. -/
def beSmokeRenewed : Derogation := beSmoke.renew ⟨⟨2027, 6, 15⟩, ⟨2033, 6, 15⟩⟩
#guard beSmokeRenewed.canRelyOn ⟨2027, 7, 1⟩
#guard beSmokeRenewed.authorisations.all Authorisation.wellFormed
-- Counterexample: the renewed derogation runs beyond six years from the first authorisation.
#guard decide (sixYearBound ⟨2021, 8, 31⟩ < (⟨2032, 1, 1⟩ : Date).toDays) && beSmokeRenewed.canRelyOn ⟨2032, 1, 1⟩
/-- Art. 6(4): A renewal decided only on 1 October 2027 (hypothetical) leaves a gap. -/
def beSmokeLate : Derogation := beSmoke.renew ⟨⟨2027, 10, 1⟩, ⟨2033, 6, 30⟩⟩
#guard beSmokeLate.authorisations.all Authorisation.wellFormed
#guard !beSmokeLate.canRelyOn ⟨2027, 8, 1⟩
#guard beSmokeLate.canRelyOn ⟨2027, 10, 1⟩
-- Art. 6(4)(a): declared obsolete with effect from 1 January 2027.
#guard !(beSmokeRenewed.removeAsObsolete ⟨2027, 1, 1⟩).canRelyOn ⟨2027, 1, 1⟩
#guard (beSmokeRenewed.removeAsObsolete ⟨2027, 1, 1⟩).canRelyOn ⟨2026, 12, 31⟩
#guard permittedOutcomes false == [.renew]
#guard (permittedOutcomes true).length == 3

/-! ## Art. 3 with Art. 6: outcomes -/

/-- Art. 3: A Belgian collection run of used smoke detectors, not complying with the ADR. -/
def smokeRun : Operation := { mode := .road, memberState := "BE", carrierState := "NL" }
#guard outcome smokeRun ⟨2027, 3, 1⟩ false [beSmoke] none == .authorised .nationalDerogation
#guard outcome smokeRun ⟨2027, 7, 1⟩ false [beSmoke] none == .prohibited
#guard outcome smokeRun ⟨2027, 7, 1⟩ true [beSmoke] none == .authorised .annexCompliance
-- The derogation does not cover the same run in the Netherlands, nor a cross-border run.
#guard outcome { smokeRun with memberState := "NL" } ⟨2027, 3, 1⟩ false [beSmoke] none == .prohibited
#guard outcome { smokeRun with geography := .betweenMemberStates } ⟨2027, 3, 1⟩ false [beSmoke] none == .prohibited
#guard outcome militaryConvoy ⟨2027, 3, 1⟩ false [] none == .outsideScope
#guard outcome { rotterdamBasel with armedForces := true } ⟨2027, 3, 1⟩ false [] none == .outsideScope
#guard outcome rotterdamBasel ⟨2027, 3, 1⟩ false [] none == .thirdCountryRegime

/-- Art. 6(5): Art. 6(5): a one-off transport of a large transformer, authorised for March 2027. -/
def transformer : IndividualAuthorisation := { safetyNotCompromised := true, clearlyDefined := true, validFrom := ⟨2027, 3, 1⟩, validUntil := some ⟨2027, 3, 31⟩ }
#guard outcome smokeRun ⟨2027, 3, 15⟩ false [] (some transformer) == .authorised .individualAuthorisation
#guard outcome smokeRun ⟨2027, 4, 1⟩ false [] (some transformer) == .prohibited
#guard !({ transformer with validUntil := none }.coversOn ⟨2027, 3, 15⟩)

-- Art. 4: third-country transport.
#guard art4Authorised true none
#guard !art4Authorised false none
#guard !art4Authorised true (some false)

-- Art. 6(1): languages.
#guard languageAccepted false true antwerpLiege
#guard !languageAccepted false true { antwerpLiege with geography := .betweenMemberStates }

/-! ## Art. 5(2): urgent measures -/

/-- Art. 5(2): An urgent measure after a tunnel fire, authorised for one year (hypothetical). -/
def urgent : UrgentMeasure := { accidentOrIncidentInTerritory := true, provisionsInsufficient := true, urgentNeed := true, notifiedAtPlanningStage := true, commissionDecision := some ⟨⟨2027, 2, 1⟩, ⟨2028, 1, 31⟩⟩ }
#guard urgent.mayImplement ⟨2027, 6, 1⟩
#guard !urgent.mayImplement ⟨2028, 2, 1⟩
#guard !{ urgent with commissionDecision := none }.mayImplement ⟨2027, 6, 1⟩

/-! ## Art. 7: transitional provisions -/

#guard oldDerogationMaintainable ⟨2010, 12, 31⟩ false
#guard !oldDerogationMaintainable ⟨2011, 1, 1⟩ false
/-- Art. 7(1), Annex I.2(2): A road tank built in 1995 under national rules, maintained, authorised, national transport. -/
def tank1995 : LegacyEquipment := { constructedOn := ⟨1995, 5, 1⟩, compliesNational1996 := true, compliesPriorDirectiveAtConstruction := false, maintainedToSafetyLevels := true }
#guard legacyUsable tank1995 true true
#guard !legacyUsable tank1995 true false
#guard !legacyUsable tank1995 false true
/-- Art. 7(1), Annex I.2(2): A tank built in 2000 under Directive 94/55/EC. -/
def tank2000 : LegacyEquipment := { constructedOn := ⟨2000, 3, 1⟩, compliesNational1996 := false, compliesPriorDirectiveAtConstruction := true, maintainedToSafetyLevels := true }
#guard legacyUsable tank2000 false true
-- A 1 520 mm tank wagon built in 2004 in Lithuania under the SMGS.
#guard broadGaugeUsable 1520 ⟨2004, 6, 1⟩ true true true
#guard !broadGaugeUsable 1520 ⟨2005, 7, 1⟩ true true true
#guard !broadGaugeUsable 1435 ⟨2004, 6, 1⟩ true true true
#guard iwCertificateValid ⟨2016, 6, 30⟩ none
#guard !iwCertificateValid ⟨2016, 7, 1⟩ none
#guard !iwCertificateValid ⟨2015, 1, 1⟩ (some ⟨2014, 12, 31⟩)

/-! ## Arts. 8 and 8a: adaptation and delegation -/

#guard delDir2026_2154InForce == ⟨2026, 12, 27⟩
#guard referencedEdition ⟨2026, 12, 26⟩ == 2025
#guard referencedEdition ⟨2026, 12, 27⟩ == 2027
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard reportDeadline 1 == ⟨2028, 10, 26⟩
#guard oppositionDeadline 1 == ⟨2029, 4, 26⟩
-- No opposition: the delegation still covers 2026.
#guard delegationCovers none none ⟨2026, 12, 1⟩
-- A timely opposition to the second extension ends the delegation on 26 July 2029.
#guard !delegationCovers (some (1, ⟨2029, 4, 1⟩)) none ⟨2029, 8, 1⟩
-- A late opposition has no effect.
#guard delegationCovers (some (1, ⟨2029, 5, 1⟩)) none ⟨2029, 8, 1⟩
#guard revocationEffect ⟨2027, 3, 10⟩ none == ⟨2027, 3, 11⟩
#guard revocationEffect ⟨2027, 3, 10⟩ (some ⟨2027, 6, 1⟩) == ⟨2027, 6, 1⟩
#guard !delegationCovers none (some (revocationEffect ⟨2027, 3, 10⟩ none)) ⟨2027, 3, 11⟩
#guard objectionPeriodEnd ⟨2026, 9, 25⟩ false == ⟨2026, 11, 25⟩
#guard objectionPeriodEnd ⟨2026, 9, 25⟩ true == ⟨2027, 1, 25⟩
#guard delegatedActMayEnter ⟨2026, 9, 25⟩ false false false ⟨2026, 11, 26⟩
#guard !delegatedActMayEnter ⟨2026, 9, 25⟩ false false false ⟨2026, 11, 25⟩
#guard delegatedActMayEnter ⟨2026, 9, 25⟩ false false true ⟨2026, 10, 1⟩

/-! ## Arts. 9 to 14 -/

#guard councilPeriodEnd ⟨2027, 1, 15⟩ == ⟨2027, 4, 15⟩
#guard transpositionDeadline == ⟨2009, 6, 30⟩
#guard repealedDirectives.length == 4
#guard repealedDecisions.length == 2
#guard oldCertificateValid ⟨2012, 5, 1⟩ ⟨2012, 5, 1⟩
#guard !oldCertificateValid ⟨2012, 5, 1⟩ ⟨2012, 5, 2⟩
#guard addressees == [.memberStates]

end EuLaw.Transport.DangerousGoodsTests
