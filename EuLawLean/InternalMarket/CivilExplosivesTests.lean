import EuLawLean.InternalMarket.CivilExplosives

/-!
# Directive 2014/28/EU (explosives for civil uses): tests

Realistic cases run through `EuLaw.InternalMarket.CivilExplosives`: scope, economic operators,
transfers of blasting explosives and of ammunition, security derogations, traceability data,
licences, CE marking, formal non-compliance, the notified body and safeguard periods and the
transitional rules.
-/

namespace EuLaw.InternalMarket.CivilExplosivesTests

open EuLaw.Time EuLaw.Institutions EuLaw.InternalMarket.CivilExplosives

/-! ## Dates (Arts. 47, 52 to 54) -/

-- Art. 54: published 29 March 2014, in force 18 April 2014.
#guard inForce == ⟨2014, 4, 18⟩
-- Art. 52(1): applied from 20 April 2016, the day after the transposition deadline.
#guard transpositionDeadline.addDays 1 == applicationDate
-- Art. 47(2): the second five-year period of the delegation ended on 18 April 2024.
#guard delegationPeriodEnd 1 == ⟨2024, 4, 18⟩
-- Art. 47(5): two months, four if extended.
#guard delegatedObjectionMonths false == 2 && delegatedObjectionMonths true == 4

/-! ## Scope (Arts. 1 and 2, Annex I) -/

-- Art. 1(1): an emulsion blasting explosive for a quarry is in scope.
#guard ({} : Product).inScope
-- Art. 1(2)(a): demolition charges for the army are out.
#guard !({ armedForcesOrPolice := true } : Product).inScope
-- Art. 1(2)(c): hunting cartridges: Art. 12 applies, Art. 5 does not.
#guard ({ kind := .ammunition } : Product).articleApplies 12
#guard !({ kind := .ammunition } : Product).articleApplies 5
-- Art. 1(2)(b): consumer fireworks are under Directive 2013/29/EU.
#guard !({ kind := .pyrotechnicArticle } : Product).inScope
-- Annex I: UN 0336 (fireworks 1.4G) is listed; UN 0081 (blasting explosive type A) is not.
#guard annexI.contains 336 && !annexI.contains 81
-- Art. 2(6): moving detonators between two magazines on one quarry site is not a transfer.
#guard !isTransfer true true
-- Art. 2(13): a demolition contractor that stores and uses explosives is an economic operator.
#guard isEconomicOperator .other [.storage, .use]
#guard !isEconomicOperator .other []

/-! ## Economic operators (Arts. 5 to 10) -/

-- Art. 5(3): placed on 15 May 2020, documents kept until 15 May 2030.
#guard retentionEnd ⟨2020, 5, 15⟩ == ⟨2030, 5, 15⟩
-- Art. 9: an importer modifying the packaging so that compliance may be affected.
#guard effectiveRole .importer false true == .manufacturer
-- Art. 5(5)(a), (b): a bulk explosive outside the system with batch number and address.
#guard ({ inSystem := false, uniqueIdentification := false, batchNumber := true,
          manufacturerContact := true } : Identification).ok
-- Art. 7(3): an importer that has not put its own address on the cartridges may not place them.
#guard !({ importerContact := false } : ImporterChecks).mayPlace
#guard ({} : ImporterChecks).mayPlace
-- Art. 8(2): a distributor with no instructions in the local language must hold back.
#guard !({ instructions := false } : DistributorChecks).mayMakeAvailable
-- Art. 10: supplier of a low-hazard explosive outside the system, supplied 1 June 2018: still
-- to be identified on 1 June 2028, no longer on 2 June 2028.
#guard mustIdentify false ⟨2018, 6, 1⟩ ⟨2028, 6, 1⟩
#guard !mustIdentify false ⟨2018, 6, 1⟩ ⟨2028, 6, 2⟩

/-! ## Transfers of explosives (Art. 11) -/

/-- Art. 11(5): a transfer of detonators from Germany to France through Belgium under special
    supervision, with full information and every approval. -/
def detonatorsDeToFr : Transfer :=
  { consigneeState := .france, transit := [.belgium],
    approval := some (.perTransfer true true),
    transitNotified := [.belgium], transitApproved := [.belgium], day := ⟨2026, 3, 10⟩ }

-- Art. 11(2), (4), (5): lawful.
#guard detonatorsDeToFr.lawful
-- Art. 11(2), (5): Belgium notified but has not approved.
#guard !({ detonatorsDeToFr with transitApproved := [] } : Transfer).lawful
-- Art. 11(4): the approval document does not travel with the load.
#guard !({ detonatorsDeToFr with documentAccompanies := false } : Transfer).lawful
-- Art. 11(2): the consignee's licence has lapsed.
#guard !({ detonatorsDeToFr with consigneeLicensed := false } : Transfer).lawful
-- Art. 11(5): the authority found the special security requirements not satisfied.
#guard !({ detonatorsDeToFr with approval := some (.perTransfer true false) } : Transfer).lawful
-- Art. 11(8): no approval at all.
#guard !({ detonatorsDeToFr with approval := none } : Transfer).lawful

/-- Art. 11(6): regular deliveries of emulsion explosive from Austria to a Slovenian quarry
    under a fixed-period approval for 2026 (no special supervision). -/
def emulsionAtSi (d : Date) : Transfer :=
  { consigneeState := .slovenia, specialSupervision := false,
    approval := some (.fixedPeriod ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ false), day := d }

-- Art. 11(6): covered on 24 December 2026, not on 4 January 2027.
#guard (emulsionAtSi ⟨2026, 12, 24⟩).lawful
#guard !(emulsionAtSi ⟨2027, 1, 4⟩).lawful
-- Art. 11(6): the approval was suspended on reasoned justification.
/-- Art. 11(6): the 2026 approval, suspended. -/
def suspended2026 : Approval := .fixedPeriod ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ true
#guard !({ emulsionAtSi ⟨2026, 6, 1⟩ with approval := some suspended2026 } : Transfer).lawful
-- Art. 11(5), (6): the same fixed-period approval in a Member State requiring supervision.
#guard !({ emulsionAtSi ⟨2026, 6, 1⟩ with specialSupervision := true } : Transfer).lawful
-- Art. 11(5): information for a consignment to be placed on the market, with no entry and exit
-- points needed; missing the itinerary makes it incomplete.
#guard ({} : TransferInfo).complete true false
#guard !({ meansAndItinerary := false } : TransferInfo).complete true false
-- Art. 11(5)(d): the compliance information is not needed for own use by the consignee.
#guard ({ placingConditions := false } : TransferInfo).complete false false
-- Art. 11(6): the document of a fixed-period approval refers only to that approval.
#guard !documentRefersToDetails (.fixedPeriod ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ false)

/-! ## Transfers of ammunition (Art. 12) -/

-- Art. 12(2): a hunter's sale of cartridges to a buyer in another Member State, under licence,
-- with all particulars.
#guard ({ route := .licence true, day := ⟨2026, 9, 1⟩ } : AmmoTransfer).lawful
-- Art. 12(2): the same without points (e) and (f) is not allowed between non-dealers.
#guard !({ particulars := { means := false, dates := false }, route := .licence true,
           day := ⟨2026, 9, 1⟩ } : AmmoTransfer).lawful
-- Art. 12(3): dealer to dealer under a three-year authorisation granted 10 May 2025.
#guard ({ betweenDealers := true, route := .dealerAuthorisation ⟨2025, 5, 10⟩ false,
          day := ⟨2026, 11, 2⟩ } : AmmoTransfer).lawful
-- Art. 12(3): expired on 11 May 2028.
#guard !({ betweenDealers := true, route := .dealerAuthorisation ⟨2025, 5, 10⟩ false,
           day := ⟨2028, 5, 11⟩ } : AmmoTransfer).lawful
#guard dealerAuthorisationEnd ⟨2025, 5, 10⟩ == ⟨2028, 5, 10⟩
-- Art. 12(4): ammunition not on the destination's list needs the individual licence.
#guard !({ betweenDealers := true, onDestinationList := false,
           route := .dealerAuthorisation ⟨2025, 5, 10⟩ false,
           day := ⟨2026, 11, 2⟩ } : AmmoTransfer).lawful
-- Art. 12(5): information forwarded the day after the transfer is late.
#guard forwardedInTime ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩
#guard !forwardedInTime ⟨2026, 11, 3⟩ ⟨2026, 11, 2⟩

/-! ## Security derogations (Art. 13) -/

-- Art. 13: after a series of attacks with stolen explosives, a proportionate suspension of
-- fixed-period approvals.
#guard ({} : SecurityMeasure).permitted
-- Art. 13, second paragraph: a measure aimed only at foreign suppliers.
#guard !({ nonDiscriminatory := false } : SecurityMeasure).permitted
#guard derogable 5 && !derogable 8

/-! ## Traceability and licences (Arts. 15 to 18) -/

-- Art. 15(1): MEMU deliveries into the blast-hole and in situ production are outside.
#guard !inTraceabilitySystem (some .unpackagedOrPumpTruck)
#guard inTraceabilitySystem none
-- Art. 15(3): sold 3 March 2020, used 10 August 2021: data kept to 10 August 2031.
#guard traceDataEnd ⟨2020, 3, 3⟩ (some ⟨2021, 8, 10⟩) false == ⟨2031, 8, 10⟩
#guard traceDataEnd ⟨2020, 3, 3⟩ none true == ⟨2030, 3, 3⟩
-- Art. 15(3): data not immediately available on request in 2026 breach the system.
#guard !({ immediatelyAvailable := false } : TraceData).compliant none ⟨2020, 3, 3⟩ none
          ⟨2026, 5, 1⟩
-- Art. 15(3): after the ten years, no more duty.
#guard ({ immediatelyAvailable := false } : TraceData).compliant none ⟨2010, 3, 3⟩ none
          ⟨2026, 5, 1⟩
-- Art. 16: a shot-firer employed by a licensed quarry needs no own licence.
#guard licenceOk [.use] [] true
#guard licenceOk [.storage, .trade] [.storage, .trade, .transfer] false
-- Art. 18: seizure on sufficient evidence of intended illicit use.
#guard maySeize true && !maySeize false

/-! ## CE marking and declaration (Arts. 20 to 23) -/

/-- Art. 23: a CE marking on a box of detonators, affixed on 1 February 2026. -/
def boxMarking : CEMarking := { affixedOn := ⟨2026, 2, 1⟩ }

-- Art. 23(1) to (3): compliant for detonators placed on 2 February 2026 after B + D.
#guard boxMarking.compliant none true .BD ⟨2026, 2, 2⟩
-- Art. 23(3): without the notified body number.
#guard !({ boxMarking with nbNumberFollows := false } : CEMarking).compliant none true .BD
          ⟨2026, 2, 2⟩
-- Art. 23(5): MEMU delivery: the marking goes on the accompanying documents.
#guard requiredPlace (some .unpackagedOrMEMU) true == .documents
#guard ({ boxMarking with place := .documents } : CEMarking).compliant (some .unpackagedOrMEMU)
          true .G ⟨2026, 2, 2⟩
-- Art. 23(1): bulk where affixing on the explosive is not possible.
#guard requiredPlace none false == .packagingAndDocuments
-- Art. 20: Module G does not use EU-type examination.
#guard !Procedure.G.usesTypeExamination && Procedure.BF.usesTypeExamination
-- Art. 21(3): one declaration for all Union acts.
#guard ({} : Declaration).complete
#guard !({ declarationsDrawnUp := 2 } : Declaration).complete

/-! ## Notified bodies and market surveillance (Arts. 32, 42, 45) -/

-- Art. 32(5): notified 2 March 2026 with accreditation: the period ends on 16 March 2026.
#guard objectionPeriod true == .weeks 2 && objectionPeriod false == .months 2
#guard mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true true false
#guard !mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ true true false
-- Art. 42(7): information received 1 June 2026; no objection; deemed justified from
-- 2 September 2026.
#guard deemedJustified [] ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ false
#guard !deemedJustified [] ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ false
-- Art. 43(3): justified measure due to a flawed harmonised standard.
#guard safeguardOutcome true .standardShortcoming == .allWithdrawAndStandardProcedure
-- Art. 45(1)(g): importer's address missing; first finding: require an end.
#guard findings { identificationInformation := false } == [.identificationInformation]
#guard formalResponse { identificationInformation := false } false == .requireEnd
#guard formalResponse { identificationInformation := false } true == .restrictOrWithdraw
-- Art. 45(1)(d), (e): no declaration at all is one finding, not two.
#guard findings { declarationDrawnUp := false, declarationCorrect := false } ==
  [.declarationMissing]

/-! ## Annex II, penalties and transitional provisions (Arts. 50, 51) -/

-- Annex II point II.3.4(a): a propellant that detonates in use fails.
#guard !intendedBehaviourOk .propellants true
#guard testSetting false == .conditionsOfUse
-- Art. 50: criminal penalties for a minor paperwork lapse are not allowed.
#guard penaltiesOk true true true true true && !penaltiesOk true true true true false
-- Art. 51(1): placed under Directive 93/15/EEC on 19 April 2016: may still be sold.
#guard legacyMayBeMadeAvailable true ⟨2016, 4, 19⟩
-- Art. 51(2): an EC-type examination certificate under 93/15/EEC stays valid.
#guard certificateValid false true
-- Art. 51(3): Directive 2008/43/EC applies until replaced.
#guard directive2008_43Applies false

end EuLaw.InternalMarket.CivilExplosivesTests
