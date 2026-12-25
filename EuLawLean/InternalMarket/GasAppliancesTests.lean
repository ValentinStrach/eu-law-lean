import EuLawLean.InternalMarket.GasAppliances

/-!
# Regulation (EU) 2016/426 (appliances burning gaseous fuels): tests

Realistic cases run through `EuLaw.InternalMarket.GasAppliances`: scope and exclusions, the gas
supply communication, the duties of economic operators, the conformity assessment procedures,
the EU type-examination certificate, the CE marking and inscriptions, notified bodies, market
surveillance, the emergency procedures and the transition from Directive 2009/142/EC.
-/

namespace EuLaw.InternalMarket.GasAppliancesTests

open EuLaw.Time EuLaw.InternalMarket.GasAppliances

/-! ## Dates (Art. 46) -/

-- Art. 46(1): in force on 20 April 2016, applicable from 21 April 2018.
#guard inForce == ⟨2016, 4, 20⟩
#guard appliesFrom 7 == ⟨2018, 4, 21⟩
-- Art. 46(2)(a): Art. 4 (gas supply conditions) and Art. 27 (notification) from 21 October 2016.
#guard appliesFrom 4 == ⟨2016, 10, 21⟩
#guard appliesFrom 27 == ⟨2016, 10, 21⟩
#guard appliesFrom 42 == ⟨2016, 10, 21⟩
-- Art. 46(2)(a): Art. 36 (market surveillance) only from 21 April 2018.
#guard appliesFrom 36 == ⟨2018, 4, 21⟩
-- Art. 46(2)(b): Art. 43(1) from 21 March 2018.
#guard appliesFrom 43 == ⟨2018, 3, 21⟩

/-! ## Scope (Arts. 1 and 2) -/

-- Art. 2(1): a natural gas condensing boiler (space heating and hot water) is in scope.
#guard ({ kind := .appliance [.spaceHeating, .hotWater] false false } : Product).inScope
-- Art. 2(1), (6): a butane camping stove (butane boils at -0.5 °C) is in scope.
#guard ({ kind := .appliance [.cooking] false false, fuelBoilingPointDeciC := -5 } :
  Product).inScope
-- Art. 2(1), (6): a propane patio heater (-42.1 °C) is in scope.
#guard ({ kind := .appliance [.spaceHeating] false false, fuelBoilingPointDeciC := -421 } :
  Product).inScope
-- Art. 2(6): a lamp burning pentane (boiling at 36.1 °C) does not burn a gaseous fuel.
#guard !({ kind := .appliance [.lighting] false false, fuelBoilingPointDeciC := 361 } :
  Product).inScope
-- Art. 2(1): a forced draught burner and a boiler body to be equipped with one are appliances.
#guard ({ kind := .appliance [] true false } : Product).inScope
#guard ({ kind := .appliance [] false true } : Product).inScope
-- Art. 2(1), (4): a gas tumble dryer (washing includes drying) is in scope.
#guard ({ kind := .appliance [.washing] false false } : Product).inScope
-- Art. 2(1): a gas-fired combined heat and power unit for electricity only is not.
#guard !({ kind := .appliance [.other] false false } : Product).inScope
-- Art. 2(1): a gas absorption refrigerator for a caravan is in scope.
#guard ({ kind := .appliance [.refrigeration] false false, fuelBoilingPointDeciC := -421 } :
  Product).inScope
-- Art. 2(2): a flame supervision device and a gas valve are fittings.
#guard ({ kind := .fitting .safetyDevice true } : Product).inScope
#guard ({ kind := .fitting .regulatingDevice true } : Product).inScope
-- Art. 2(2): a valve not designed for incorporation into an appliance is not a fitting.
#guard !({ kind := .fitting .controllingDevice false } : Product).inScope
-- Art. 1(3)(a): a glass melting furnace designed for a glassworks is excluded.
#guard !({ exclusion := some (.industrialProcess true), specificallyDesigned := true } :
  Product).inScope
-- Art. 1(3)(b): a gas cooker designed for a railway dining car is excluded.
#guard !({ kind := .appliance [.cooking] false false, exclusion := some .aircraftOrRailway,
           specificallyDesigned := true } : Product).inScope
-- Art. 1(3)(c): a prototype burner designed for temporary laboratory research is excluded.
#guard !({ exclusion := some .laboratoryResearch, specificallyDesigned := true } :
  Product).inScope
-- Art. 1(3), last subparagraph: a standard cooker installed in a train is not excluded.
#guard ({ kind := .appliance [.cooking] false false, exclusion := some .aircraftOrRailway } :
  Product).inScope
-- Art. 1(4): aspects covered more specifically by other Union legislation.
#guard !({ moreSpecificUnionAct := true } : Product).inScope
-- Art. 1(2): an appliance installed against the instructions is not normally used.
#guard ({} : NormalUse).holds
#guard !({ installedAndServiced := false } : NormalUse).holds
-- Art. 1(5): point 3.5 of Annex I does not apply to a boiler under an ecodesign measure.
#guard !point3_5Applies true

/-! ## Gas supply conditions (Art. 4, Annex II) -/

-- Art. 4(1): a change announced on 15 January 2026 is communicated on 15 July 2026: in time;
-- on 16 July 2026: late.
#guard changeCommunicationTimely ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩
#guard !changeCommunicationTimely ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩
-- Art. 4(1): an announcement on 31 August gives until 28 February (end-of-month clamping).
#guard changeCommunicationTimely ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩
#guard !changeCommunicationTimely ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩
-- Annex II: a communication with inlet pressures is complete; one omitting the toxic
-- components is not; delivery pressure with pressure loss is enough.
#guard ({} : Communication).complete
#guard !({ toxicComponents := false } : Communication).complete
#guard ({ pressure := some (.atDelivery true) } : Communication).complete
#guard !({ pressure := none } : Communication).complete

/-! ## Making available and free movement (Arts. 3 and 6) -/

-- Art. 3(3): a national rule on flue installation is allowed; one requiring a different burner
-- is not.
#guard nationalRequirementAllowed false
#guard !nationalRequirementAllowed true
-- Art. 6(3): a prototype boiler at a trade fair with a visible sign may be shown, and
-- demonstrated with safety measures.
#guard mayShow false true false false
#guard mayShow false true true true
#guard !mayShow false false false false

/-! ## Essential requirements (Annex I) -/

-- Annex I point 1.3: residual risk information comes after design and protection.
#guard !mayRelyOn .protect []
#guard mayRelyOn .protect [.eliminate]
#guard mayRelyOn .eliminate []
-- Annex I point 1.6.3: a notice omitting the appliance category is incomplete.
#guard ({} : WarningNotice).ok
#guard !({ category := false } : WarningNotice).ok
#guard !({ onPackaging := false } : WarningNotice).ok

/-! ## Economic operators (Arts. 7 to 12) -/

-- Art. 7(7): appliances carry instructions for end-users; fittings a copy of the declaration
-- for appliance manufacturers.
#guard accompanying false == (.instructions, .endUsers)
#guard accompanying true == (.declarationCopy, .applianceManufacturers)
-- Art. 7(7) third subparagraph: 500 gas valves shipped to one boiler maker: one copy will do;
-- 500 valves shipped to wholesalers: 500 copies.
#guard declarationCopies 500 true == 1
#guard declarationCopies 500 false == 500
-- Arts. 7(3), 9(8): an appliance placed on 1 March 2019: documents until 1 March 2029.
#guard mustKeep .manufacturer [.B, .D] .technicalDocumentation ⟨2019, 3, 1⟩ ⟨2029, 3, 1⟩
#guard !mustKeep .manufacturer [.B, .D] .technicalDocumentation ⟨2019, 3, 1⟩ ⟨2029, 3, 2⟩
#guard mustKeep .manufacturer [.B, .D] .typeExaminationCertificate ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩
#guard mustKeep .manufacturer [.B, .F] .certificatesOfConformity ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .manufacturer [.B, .D] .certificatesOfConformity ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩
#guard mustKeep .importer [.B, .D] .declarationOfConformity ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .importer [.B, .D] .technicalDocumentation ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .distributor [.B, .D] .declarationOfConformity ⟨2019, 3, 1⟩ ⟨2025, 1, 1⟩
-- Art. 11: a retailer modifying a heater's burner so that compliance may be affected becomes
-- a manufacturer; a plain reseller stays a distributor.
#guard effectiveRole .distributor false true == .manufacturer
#guard effectiveRole .distributor false false == .distributor
-- Art. 12: a supplier who delivered on 10 May 2020 must be identifiable until 10 May 2030.
#guard identificationEnd ⟨2020, 5, 10⟩ == ⟨2030, 5, 10⟩
-- Art. 8: a mandate to keep documents, inform and cooperate is valid.
#guard mandateValid true [.keepDocuments, .provideInformation, .cooperate]
#guard !mandateValid false [.keepDocuments, .provideInformation, .cooperate]
-- Arts. 9(2), 10(2): checks before placing or making available.
#guard importerMayPlace {}
#guard !importerMayPlace { ceMarking := false }
#guard !importerMayPlace { reasonToBelieveNonConforming := true }
#guard distributorMayMakeAvailable {}
#guard !distributorMayMakeAvailable { instructionsInLanguage := false }

/-! ## Conformity assessment (Art. 14, Annex III) -/

-- Art. 14(2): a boiler made in series: B + C2, B + D, B + E or B + F.
#guard follows false [.B, .C2]
#guard follows false [.B, .D]
#guard follows false [.B, .E]
#guard follows false [.B, .F]
#guard !follows false [.G]
-- Art. 14(3): a one-off burner for a single installation may use unit verification.
#guard follows true [.G]
#guard follows true [.B, .D]
-- Art. 13: presumption from a published harmonised standard (for example EN 15502).
#guard presumedConforming true true true
#guard !presumedConforming true false true
-- Annex III point 1.6: a certificate issued on 1 June 2020 may run to 1 June 2030, not beyond.
#guard expiryOk ⟨2020, 6, 1⟩ ⟨2030, 6, 1⟩
#guard !expiryOk ⟨2020, 6, 1⟩ ⟨2030, 6, 2⟩
#guard latestExpiry ⟨2020, 2, 29⟩ == ⟨2030, 2, 28⟩
-- Annex III point 1.6 (assumption): placing on 2 June 2030 under that certificate is not
-- covered.
#guard certificateValidOn ⟨2020, 6, 1⟩ ⟨2030, 6, 1⟩ ⟨2030, 6, 1⟩
#guard !certificateValidOn ⟨2020, 6, 1⟩ ⟨2030, 6, 1⟩ ⟨2030, 6, 2⟩
-- Annex III point 1.7: a new burner design affecting conformity needs an addition.
#guard additionRequired true true
#guard !additionRequired true false
-- Annex III point 2.3: product checks on 10 March 2025 then 10 March 2026: in time; then on
-- 11 March 2026: late.
#guard productCheckIntervalOk ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩
#guard !productCheckIntervalOk ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩
-- Annex III points 3.4.3, 4.4.3: audits at least once every two years.
#guard auditIntervalOk ⟨2024, 9, 1⟩ ⟨2026, 9, 1⟩
#guard !auditIntervalOk ⟨2024, 9, 1⟩ ⟨2026, 9, 2⟩

/-! ## Declaration, CE marking, inscriptions (Arts. 15 to 18, Annex IV) -/

-- Art. 15(3): a fitting's declaration must carry the incorporation instructions.
#guard ({} : Declaration).complete false
#guard !({} : Declaration).complete true
#guard ({ fittingCharacteristicsAndInstructions := true } : Declaration).complete true
-- Art. 15(4): a boiler also under the Low Voltage and EMC Directives: one declaration.
#guard declarationsRequired 3 == 1
-- Art. 17(3): CE 0085 25 on a boiler marked in 2025 under notified body 0085.
#guard ({ nbNumber := some 85, year := some 25 } : Marking).lawful 85 ⟨2025, 11, 3⟩
-- Wrong year digits or another body's number are unlawful.
#guard !({ nbNumber := some 85, year := some 24 } : Marking).lawful 85 ⟨2025, 11, 3⟩
#guard !({ nbNumber := some 63, year := some 25 } : Marking).lawful 85 ⟨2025, 11, 3⟩
-- Art. 17(1): on the packaging only where the product is unsuitable.
#guard !({ onProductOrDataPlate := false, onPackagingAndDocuments := true, nbNumber := some 85,
           year := some 25 } : Marking).lawful 85 ⟨2025, 11, 3⟩
#guard ({ onProductOrDataPlate := false, productUnsuitable := true,
          onPackagingAndDocuments := true, nbNumber := some 85, year := some 25 } :
  Marking).lawful 85 ⟨2025, 11, 3⟩
-- Art. 16: a marking affixed by the importer is unlawful (Art. 30(1) of Regulation 765/2008).
#guard !({ affixing := { affixedBy := .importer }, nbNumber := some 85, year := some 25 } :
  Marking).lawful 85 ⟨2025, 11, 3⟩
-- Annex IV: a fan-assisted boiler data plate without the electrical supply is incomplete.
#guard inscriptionsOk (requiredInscriptions true)
  [.manufacturerName, .identification, .electricalSupply, .categoryMarking, .nominalPressure,
    .installationInfo] true true
#guard !inscriptionsOk (requiredInscriptions true)
  [.manufacturerName, .identification, .categoryMarking, .nominalPressure, .installationInfo]
  true true
#guard inscriptionsOk (requiredInscriptions false)
  [.manufacturerName, .identification, .categoryMarking, .nominalPressure, .installationInfo]
  true true
-- Art. 18(1): a paper sticker that comes off is not indelible.
#guard !inscriptionsOk (requiredInscriptions false)
  [.manufacturerName, .identification, .categoryMarking, .nominalPressure, .installationInfo]
  false true

/-! ## Notified bodies (Arts. 23, 25, 27, 31) -/

-- Art. 23(9): a private body needs insurance; a State laboratory does not.
#guard insuranceRequired false false
#guard !insuranceRequired false true
-- Art. 25(3): no subcontracting without the client's agreement.
#guard !subcontractingAllowed false true
-- Art. 27(5): an accredited body notified on Monday 2 March 2026 may act on 17 March 2026
-- (two weeks under Regulation 1182/71 end on 16 March); a non-accredited body not before
-- 3 May 2026.
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true false ⟨2026, 3, 17⟩
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true false ⟨2026, 3, 16⟩
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ false false ⟨2026, 4, 20⟩
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 5⟩
-- Art. 31: a failing type is refused; after issue, ineffective correction leads to
-- suspension or withdrawal.
#guard bodyResponse false false false == [.requireCorrective, .refuse]
#guard bodyResponse false true true == [.requireCorrective]
#guard bodyResponse false true false == [.requireCorrective, .suspendOrWithdraw]
#guard bodyResponse true true false == []

/-! ## Market surveillance (Arts. 37 to 40) -/

-- Art. 37(1): a report of carbon monoxide poisoning triggers an evaluation.
#guard evaluationRequired true [.persons]
#guard !evaluationRequired true []
-- Art. 37(7): information received on 1 April 2026; with no objection the measure is deemed
-- justified after three months (from 2 July 2026, as 1 July 2026 is a Wednesday).
#guard !deemedJustified [] ⟨2026, 4, 1⟩ ⟨2026, 7, 1⟩ false
#guard deemedJustified [] ⟨2026, 4, 1⟩ ⟨2026, 7, 2⟩ false
#guard !deemedJustified [] ⟨2026, 4, 1⟩ ⟨2026, 9, 1⟩ true
-- Art. 38: justified measure caused by a shortcoming in a harmonised standard.
#guard art38Outcome true .standards == .allWithdrawAndStandardObjection
#guard art38Outcome true .requirements == .allWithdraw
#guard unionProcedure false true
-- Art. 39(4): urgency gives immediately applicable acts.
#guard art39Procedure true == .immediatelyApplicable
#guard art39Measures true [.property]
-- Art. 40: a valve sold without the copy of its declaration, then a persisting failure.
#guard findings { isFitting := true, declarationCopy := false } == [.fittingDeclarationCopy]
#guard art40Response { isFitting := true, declarationCopy := false } true == .restrict
#guard art40Response { isFitting := true, declarationCopy := false } false == .requireEnd
-- Art. 40(1)(b), (d): no CE marking at all, so no body number either.
#guard findings { ceMarking := none } == [.ceMissing, .nbNumber]
-- Art. 40(1)(c): missing inscriptions.
#guard findings { inscriptions := false } == [.inscriptions]
#guard art40Response {} true == .nothing

/-! ## Emergency procedures (Arts. 40a to 40d) -/

-- Art. 40a: all three conditions met; without designation as crisis-relevant goods, none.
#guard emergencyApplies {}
#guard !emergencyApplies { crisisRelevant := false }
-- Art. 40a(3): after deactivation, only Art. 40c(7) still applies.
#guard !emergencyApplies { modeActive := false }
#guard art40c7Applies { modeActive := false } true
-- Art. 40b: a listed boiler under B + D is prioritised.
#guard art40bApplies {} true true
-- Art. 40c(4), (6)(c), (7): a German authorisation valid in Germany and Austria (which
-- recognised it), not in France; end date within the mode; no CE marking.
#guard validIn { grantedBy := "DE", recognisedBy := ["AT"], endDate := ⟨2027, 3, 31⟩ } "AT"
#guard !validIn { grantedBy := "DE", recognisedBy := ["AT"], endDate := ⟨2027, 3, 31⟩ } "FR"
#guard validIn { grantedBy := "DE", unionWide := true, endDate := ⟨2027, 3, 31⟩ } "FR"
#guard endOk { grantedBy := "DE", endDate := ⟨2027, 3, 31⟩ } ⟨2027, 3, 31⟩
#guard !endOk { grantedBy := "DE", endDate := ⟨2027, 4, 30⟩ } ⟨2027, 3, 31⟩
#guard !mayBearCE true
-- Art. 40d(5), (6): mode ends on 31 March 2027.
#guard emergencyPresumption true ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩
#guard !emergencyPresumption true ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩
#guard deemedConformingAfter true ⟨2027, 2, 1⟩ ⟨2027, 3, 31⟩ false
#guard !deemedConformingAfter true ⟨2027, 2, 1⟩ ⟨2027, 3, 31⟩ true

/-! ## Delegated acts (Art. 41) -/

-- Art. 41(2): the second period ends on 21 April 2028; a report on 1 July 2027 is timely,
-- one on 1 September 2027 is late.
#guard delegationPeriodEnd 1 == ⟨2028, 4, 21⟩
#guard reportTimely ⟨2027, 7, 1⟩ (delegationPeriodEnd 1)
#guard !reportTimely ⟨2027, 9, 1⟩ (delegationPeriodEnd 1)
-- Art. 41(5): two months, four when extended.
#guard delegatedObjectionMonths false == 2
#guard delegatedObjectionMonths true == 4

/-! ## Transition from Directive 2009/142/EC (Art. 44) -/

-- Art. 44(1): a boiler placed on the market on 20 April 2018 under the Directive may still be
-- sold and installed today.
#guard mayBeMadeAvailable false ⟨2018, 4, 20⟩ true
-- Placed on 21 April 2018, it must comply with the Regulation.
#guard !mayBeMadeAvailable false ⟨2018, 4, 21⟩ true
#guard mayBeMadeAvailable true ⟨2018, 4, 21⟩ false

end EuLaw.InternalMarket.GasAppliancesTests
