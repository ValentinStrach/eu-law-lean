import EuLawLean.Transport.WaterwayChartering

/-! # Cases for Council Directive 96/75/EC on inland waterway chartering -/

namespace EuLaw.Transport.WaterwayChartering.Tests

open EuLaw.Time EuLaw.Institutions

-- A Dutch broker operating no vessel may conclude a carriage contract under the
-- applicable national law. The vessel operator separately qualifies under the Directive.
#guard !(Participant.mk 0 0).directiveCarrier
#guard (Participant.mk 0 0).nationalCarrierContractPermitted true
#guard (Participant.mk 0 2).directiveCarrier
#guard (Participant.mk 1 0).directiveCarrier
#guard !(Participant.mk 1 0).nationalCarrierContractPermitted false
#guard allocateOnRota (fun id => id == 12) [10, 11, 12, 13] == (some 12, [10, 11, 13])
#guard allocateOnRota (fun _ => false) [10, 11] == (none, [10, 11])
#guard allocateOnRota (fun _ => true) [10, 11] == (some 10, [11])

private def legacy : NationalSystem := {
  maintainsRotation := true, maintainsMinimumTariff := true, allMemberStateCarriersHaveEqualAccess := true,
  stateAppointedRotaAuthority := true, rotationRespectsArticle4 := true, multipleTripsOffered := true,
  twoUnansweredOffersReleased := true, otherwiseMaximisesFlexibility := true, shippersHaveThreeWayChoice := true }
private def ordinary : Shipment := {}
private def both : Restrictions := ⟨true, true⟩
private def priceOnly : Restrictions := ⟨false, true⟩
private def free : Restrictions := {}
private def early : Date := ⟨1997, 2, 1⟩
private def late : Date := ⟨1999, 12, 31⟩

-- The third day after the 27 November publication was 30 November (Saturday).
#guard entryIntoForce == OfficialJournal.entryIntoForce ⟨1996, 11, 27⟩ (some (.nthDayFollowing 3))
#guard restrictionsOn ⟨1996, 11, 29⟩ true legacy ordinary .singleTrip 0 true == none
#guard restrictionsOn entryIntoForce true legacy ordinary .singleTrip 0 == none
#guard restrictionsOn entryIntoForce true legacy ordinary .singleTrip 0 true == some both
#guard restrictionsOn ⟨1996, 12, 31⟩ true legacy ordinary .singleTrip 0 == none
#guard restrictionsOn ⟨1997, 1, 1⟩ true legacy ordinary .singleTrip 0 == some both
#guard restrictionsOn late false legacy ordinary .singleTrip 0 == none
#guard restrictionsOn ⟨1999, 11, 31⟩ true legacy ordinary .singleTrip 0 == none
#guard restrictionsOn late true legacy ordinary .singleTrip 0 == some both
#guard restrictionsOn ⟨2000, 1, 1⟩ true legacy ordinary .singleTrip 0 == some free
#guard restrictionsOn ⟨2026, 12, 12⟩ true legacy ordinary .singleTrip 0 == some free
#guard restrictionsOn late true { legacy with allMemberStateCarriersHaveEqualAccess := false }
  ordinary .singleTrip 0 == some free
#guard restrictionsOn late true { legacy with stateAppointedRotaAuthority := false }
  ordinary .singleTrip 0 == some free
#guard restrictionsOn late true { legacy with otherwiseMaximisesFlexibility := false }
  ordinary .singleTrip 0 == some free
#guard restrictionsOn late true { legacy with multipleTripsOffered := false }
  ordinary .singleTrip 0 == some free
#guard restrictionsOn late true { legacy with rotationRespectsArticle4 := false }
  ordinary .singleTrip 0 == some free
#guard restrictionsOn late true { legacy with twoUnansweredOffersReleased := false }
  ordinary .singleTrip 0 == some free
-- A tariff-only regime can comply without operating a charter exchange.
#guard restrictionsOn early true { maintainsMinimumTariff := true, allMemberStateCarriersHaveEqualAccess := true }
  ordinary .singleTrip 0 == some priceOnly

-- Art. 4(a) excluded cargoes, own-account and port transport. Under (b), an intermodal
-- route mainly by water still needs suitably short road/rail end legs for this exclusion.
#guard [Freight.oilOrGas, .liquidCargo, .dryBulk, .specialCargo, .container].all
  (fun f => restrictionsOn late true legacy { freight := f } .singleTrip 0 == some priceOnly)
#guard restrictionsOn late true legacy { withinPort := true } .singleTrip 0 == some priceOnly
#guard restrictionsOn late true legacy { ownAccount := true } .singleTrip 0 == some priceOnly
#guard restrictionsOn late true legacy { alreadyOutsideRota := true } .singleTrip 0 == some priceOnly
#guard restrictionsOn late true legacy { requiresHandlingEquipment := true } .singleTrip 0 == some priceOnly
#guard restrictionsOn late true legacy { otherwiseCannotBeDealtWithEffectively := true }
  .singleTrip 0 == some priceOnly
#guard restrictionsOn late true legacy { intermodalMainlyWater := true }
  .singleTrip 0 == some both
#guard restrictionsOn late true legacy { intermodalMainlyWater := true, initialOrTerminalRoadRailAsShortAsPossible := true }
  .singleTrip 0 == some priceOnly

-- Two consecutive unanswered rota offers release a single trip or successive trips with
-- the same vessel for free negotiation. The first refusal by itself leaves the system intact.
#guard restrictionsOn early true legacy ordinary .singleTrip 1 == some both
#guard restrictionsOn early true legacy ordinary .singleTrip 2 == some free
#guard restrictionsOn early true legacy ordinary (.multipleTrips true) 2 == some free
#guard restrictionsOn early true legacy ordinary (.multipleTrips false) 2 == some both
#guard restrictionsOn early true legacy ordinary .other 3 == some both

-- Free choice of charter forms by the end of 30 November 1998. A time charter without a
-- crew and a small consignment charged by the tonne do not qualify under Art. 6.
private def noChoice : NationalSystem := { legacy with shippersHaveThreeWayChoice := false }
#guard contractChoiceDeadline == ⟨1998, 11, 30⟩
#guard restrictionsOn ⟨1998, 11, 30⟩ true noChoice ordinary .singleTrip 0 == some both
#guard restrictionsOn ⟨1998, 12, 1⟩ true noChoice ordinary .singleTrip 0 == some free
#guard restrictionsOn early true legacy ordinary (.timeBasis true true) 0 == some priceOnly
#guard restrictionsOn early true noChoice ordinary (.timeBasis true true) 0 == some both
#guard !((Contract.timeBasis false true).directUnderChoice)
#guard restrictionsOn late true legacy ordinary (.tonnage true true) 0 == some priceOnly
#guard restrictionsOn late true legacy ordinary (.tonnage true false) 0 == some both

-- An apparent glut in supply, even with a complete dossier, is not enough if forecasts
-- already show lasting substantial improvement, or carriers' finances and survival are safe.
private def crisis : Market := ⟨true, true, true, false⟩
private def dossier : RequestEvidence := ⟨true, true, true, true⟩
#guard mayTakeMeasure crisis true dossier true true
#guard !mayTakeMeasure crisis false dossier true true
#guard !mayTakeMeasure crisis true dossier false true
#guard !mayTakeMeasure crisis true dossier true false
#guard !mayTakeMeasure { crisis with forecastsSubstantialLastingImprovement := true } true dossier true true
#guard !mayTakeMeasure { crisis with consequentSeriousThreatToFinancesAndSurvivalOfMany := false } true dossier true true
#guard !mayTakeMeasure { crisis with sectorSpecificProblems := false } true dossier true true
#guard !mayTakeMeasure crisis true { dossier with holdUtilisation := false } true true
#guard !mayTakeMeasure crisis true { dossier with allOtherNecessaryInformation := false } true true
#guard requestDataUsePermitted true false false
#guard !requestDataUsePermitted true true false
#guard !requestDataUsePermitted true false true
#guard !requestDataUsePermitted false false false

-- Receipt on 31 January: there is no 31 April, so the three-month period ends on 30 April.
-- A public holiday at the Commission can move a nominal deadline to the next working day.
private def january : Date := ⟨2026, 1, 31⟩
#guard decisionDeadline january true == some ⟨2026, 4, 30⟩
#guard decisionDeadline january false == none
#guard decisionDeadline ⟨2026, 2, 30⟩ true == none
#guard decisionInTime january ⟨2026, 4, 30⟩ true
#guard !decisionInTime january ⟨2026, 5, 1⟩ true
#guard !decisionInTime january ⟨2026, 1, 30⟩ true
#guard decisionDeadline ⟨2026, 1, 1⟩ true [⟨2026, 4, 1⟩] == some ⟨2026, 4, 2⟩
#guard measureDurationComplies ⟨2026, 4, 30⟩ ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩
#guard !measureDurationComplies ⟨2026, 4, 30⟩ ⟨2026, 7, 31⟩ ⟨2026, 6, 30⟩
#guard measureAppliesOn ⟨2026, 4, 30⟩ ⟨2026, 7, 31⟩ ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩
#guard !measureAppliesOn ⟨2026, 4, 30⟩ ⟨2026, 7, 31⟩ ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩
#guard !decisionNotificationMet true false
#guard !decisionNotificationMet false true
#guard decisionNotificationMet true true

-- The committee is advisory, including after the 2011 change of procedure, and a negative
-- vote is not a veto. The successor committee is the reference upon repeal of 91/672.
private def consulted : CommitteeFile := ⟨true, true, true, true⟩
private def votesAgainst : Ballot := [(100, .against), (120, .against), (30, .inFavour)]
#guard scrutinyOn ⟨2003, 11, 19⟩ == some .original
#guard scrutinyOn ⟨2003, 11, 20⟩ == some .decision1999
#guard scrutinyOn ⟨2011, 2, 28⟩ == some .decision1999
#guard scrutinyOn ⟨2011, 3, 1⟩ == some .regulation2011
#guard scrutinyOn ⟨2011, 3, 1⟩ true == some .decision1999
#guard !successorCommitteeApplies ⟨2022, 1, 17⟩
#guard successorCommitteeApplies ⟨2022, 1, 18⟩
#guard Comitology.advisoryOpinion votesAgainst == .negative
#guard consulted.procedureMet ⟨2026, 4, 30⟩ votesAgainst
#guard !({ consulted with utmostAccountTaken := false }).procedureMet ⟨2026, 4, 30⟩ votesAgainst
#guard !({ consulted with minutesAndExplanationMet := false }).procedureMet ⟨2003, 11, 20⟩ []
#guard !({ consulted with competentCommitteeConsulted := false }).procedureMet ⟨2003, 11, 19⟩ []
#guard transpositionDutiesMet ⟨1996, 12, 31⟩ true false true true true
#guard !transpositionDutiesMet ⟨1997, 1, 1⟩ true true false true true
#guard !transpositionDutiesMet ⟨1996, 12, 31⟩ true false false true true
#guard !subsequentCommunicationMet true false
#guard subsequentCommunicationMet false false
#guard addressedToMemberState true

end EuLaw.Transport.WaterwayChartering.Tests
