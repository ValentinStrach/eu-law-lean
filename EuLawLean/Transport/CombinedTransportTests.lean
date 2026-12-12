import EuLawLean.Transport.CombinedTransport

/-!
# Directive 92/106/EEC: concrete cases

Routes are realistic; distances as the crow flies are rounded approximations. Undertakings and
national rules are hypothetical. Amounts in euro cents.
-/

namespace EuLaw.Transport.CombinedTransportTests

open EuLaw.Time
open EuLaw.Transport.CombinedTransport
open EuLaw.Transport.RoadHaulage (Limits)

/-! ## Art. 1: the definition -/

/-- Art. 1, first indent: road leg to the nearest suitable rail terminal. -/
def railFeeder : RoadLeg := { nearestSuitableRailStation := true, radiusFromPortKm := 0 }

/-- Art. 1: a 40-foot container by rail from Duisburg to Verona (about 750 km). -/
def duisburgVerona : Operation :=
  { unit := .container 40, loadingState := .germany, unloadingState := .italy, mode := .rail,
    nonRoadKm := 750, initialRoad := some railFeeder, finalRoad := some railFeeder }

#guard duisburgVerona.qualifies
-- Art. 1, first indent: a road leg to a station that is not the nearest suitable one.
#guard !({ duisburgVerona with initialRoad := some { railFeeder with nearestSuitableRailStation := false } } : Operation).qualifies
-- Art. 1: no road leg at all is not combined transport.
#guard !({ duisburgVerona with initialRoad := none, finalRoad := none } : Operation).qualifies
-- Art. 1: a final road leg alone suffices.
#guard ({ duisburgVerona with initialRoad := none } : Operation).qualifies

/-- Art. 1, second indent: final road leg from Helsinki port to Lahti (about 100 km). -/
def toLahti : RoadLeg := { nearestSuitableRailStation := false, radiusFromPortKm := 100 }
/-- Art. 1, second indent: final road leg from Helsinki port to Tampere (about 160 km). -/
def toTampere : RoadLeg := { nearestSuitableRailStation := false, radiusFromPortKm := 160 }

/-- Art. 1: a semi-trailer by sea from Travemuende to Helsinki (about 1 100 km). -/
def travemuendeHelsinki : Operation :=
  { unit := .semiTrailer false, loadingState := .germany, unloadingState := .finland,
    mode := .sea, nonRoadKm := 1100, initialRoad := none, finalRoad := some toLahti }

#guard travemuendeHelsinki.qualifies
#guard !({ travemuendeHelsinki with finalRoad := some toTampere } : Operation).qualifies

/-- Art. 1, second indent: the 150 km radius is inclusive. -/
def atRadius (km : Nat) : Operation :=
  { travemuendeHelsinki with finalRoad := some { toLahti with radiusFromPortKm := km } }
#guard (atRadius 150).qualifies
#guard !(atRadius 151).qualifies

/-- Art. 1, second subparagraph: the non-road leg must exceed 100 km (strictly). -/
def seaLeg (km : Nat) : Operation := { travemuendeHelsinki with nonRoadKm := km }
#guard !(seaLeg 100).qualifies
#guard (seaLeg 101).qualifies

/-- Art. 1: a barge from Duisburg to Antwerp (about 175 km), road leg 40 km from Antwerp port. -/
def duisburgAntwerp : Operation :=
  { unit := .container 20, loadingState := .germany, unloadingState := .belgium,
    mode := .inlandWaterway, nonRoadKm := 175, initialRoad := none,
    finalRoad := some { nearestSuitableRailStation := false, radiusFromPortKm := 40 } }

#guard duisburgAntwerp.qualifies
-- Art. 1: a container under 20 feet does not qualify (Assumption 2).
#guard !({ duisburgAntwerp with unit := .container 10 } : Operation).qualifies
-- Art. 1: a swap body qualifies whatever its length.
#guard ({ duisburgAntwerp with unit := .swapBody } : Operation).qualifies

-- Art. 1: Duisburg to Munich by rail is domestic, not between Member States.
#guard !({ duisburgVerona with unloadingState := .germany } : Operation).qualifies

/-- Art. 1 (Assumption 1): a 90 km rail leg fails under the adopted reading only. -/
def shortRailLeg : Operation := { duisburgVerona with nonRoadKm := 90 }
#guard !shortRailLeg.qualifies
#guard shortRailLeg.qualifiesUnder .seaOnly
#guard !({ seaLeg 90 with mode := .sea } : Operation).qualifiesUnder .seaOnly

/-! ## C-246/22 and Art. 4: empty containers and cabotage -/

/-- C-246/22: a container loaded near Bremen and shipped from Bremerhaven to Gothenburg
    (about 550 km); initial road leg 60 km from the port. -/
def bremenGothenburg : Operation :=
  { unit := .container 40, loadingState := .germany, unloadingState := .sweden, mode := .sea,
    nonRoadKm := 550, initialRoad := some { nearestSuitableRailStation := false, radiusFromPortKm := 60 },
    finalRoad := none }

/-- Art. 4: a haulier established in Bulgaria meeting the access conditions. -/
def bgHaulier : Haulier := { establishedIn := .bulgaria, meetsAccessConditions := true }

/-- C-246/22: the empty container brought from the terminal to the loading point. -/
def emptyRun : RoadJourney := .emptyContainerPositioning true

#guard partOfCombinedTransport bremenGothenburg emptyRun
#guard art4Right bgHaulier bremenGothenburg emptyRun
-- C-246/22: lawful even where the cabotage limits would be exceeded.
#guard roadJourneyLawful bgHaulier bremenGothenburg emptyRun none (fun _ => false)
-- A journey unrelated to the operation remains cabotage.
#guard !roadJourneyLawful bgHaulier bremenGothenburg .unrelated none (fun _ => false)
-- C-246/22 (Assumption 6): an empty semi-trailer run is not covered.
#guard !partOfCombinedTransport { bremenGothenburg with unit := .semiTrailer false } emptyRun

/-- Art. 10(7) of Regulation 1072/2009: a valid national rule (10-day period, 2-day cooling-off). -/
def validRule : Limits := ⟨3, 10, 3, 2⟩
/-- An invalid national rule (five operations). -/
def invalidRule : Limits := ⟨5, 7, 3, 4⟩
#guard validRule.validCombinedTransport
#guard !invalidRule.validCombinedTransport
#guard !roadJourneyLawful bgHaulier bremenGothenburg emptyRun (some validRule) (fun _ => false)
#guard roadJourneyLawful bgHaulier bremenGothenburg emptyRun (some invalidRule) (fun _ => false)

-- Under the host State's Art. 10(7) rule applying the standard limits, the seventh day
-- after Friday 26 September 2025 is German Unity Day (Friday 3 October). The national
-- holiday and weekend extend the period through Monday 6 October, including that day.
private def germanFeeder (day : Date) : RoadHaulage.Episode :=
  ⟨.germany, ⟨2025, 9, 26⟩, [⟨.germany, day, day, none⟩]⟩

private def autumnHolidays : RoadHaulage.Holidays :=
  fun state => if state == .germany then [⟨2025, 10, 3⟩] else []

#guard roadJourneyLawfulForEpisode bgHaulier bremenGothenburg emptyRun (some RoadHaulage.standard)
  [] (germanFeeder ⟨2025, 10, 6⟩) autumnHolidays
#guard !roadJourneyLawfulForEpisode bgHaulier bremenGothenburg emptyRun (some RoadHaulage.standard)
  [] (germanFeeder ⟨2025, 10, 7⟩) autumnHolidays
#guard !roadJourneyLawfulForEpisode bgHaulier bremenGothenburg emptyRun (some RoadHaulage.standard)
  [] (germanFeeder ⟨2025, 10, 6⟩)
-- The same calendar applies to ordinary cabotage outside the qualifying combined operation.
#guard roadJourneyLawfulForEpisode bgHaulier bremenGothenburg .unrelated none
  [] (germanFeeder ⟨2025, 10, 6⟩) autumnHolidays
-- Without an Art. 10(7) rule the qualifying feeder remains covered by the Art. 4 right.
#guard roadJourneyLawfulForEpisode bgHaulier bremenGothenburg emptyRun none
  [] (germanFeeder ⟨2025, 10, 7⟩) autumnHolidays

/-! ## Art. 2 and C-444/99 -/

/-- C-444/99: general authorisations kept with a national phase-in until 1 January 2001. -/
def italianSystem : NationalSystem :=
  { quota := true, authorisation := true, transitionalPeriodEnd := some ⟨2001, 1, 1⟩ }

#guard art2Breach duisburgVerona ⟨1998, 9, 24⟩ italianSystem
#guard !art2Breach duisburgVerona ⟨1993, 6, 30⟩ italianSystem
#guard art2Breach duisburgVerona ⟨1993, 7, 1⟩ italianSystem
#guard !art2Breach duisburgVerona ⟨1998, 9, 24⟩ { italianSystem with quota := false, authorisation := false }

/-! ## Arts. 3 and 7: documents -/

/-- Art. 3: a complete consignment note, stamped at the destination terminal. -/
def note : TransportDocument :=
  { meetsReg11Art6 := true, namesTerminals := true, recordedBefore := true, stamped := true }
/-- Art. 3: the same note without the stamp. -/
def unstamped : TransportDocument := { note with stamped := false }

/-- Art. 3: a final road leg for hire or reward, after the non-road leg. -/
def hireFinal : DocumentCase := { account := .hireOrReward, art7Situation := false, nonRoadCompleted := true }
/-- Art. 3: an initial road leg for hire or reward, before the non-road leg. -/
def hireInitial : DocumentCase := { hireFinal with nonRoadCompleted := false }

#guard documentsOk hireFinal (some note) false
#guard !documentsOk hireFinal (some unstamped) false
#guard documentsOk hireInitial (some unstamped) false
#guard !documentsOk hireFinal none false
#guard !documentsOk hireFinal (some { note with namesTerminals := false }) false
-- Art. 3 (Assumption 8): own-account transport.
#guard documentsOk { hireFinal with account := .ownAccount } none false
/-- Art. 7: own-account semi-trailer hauled by a hire-or-reward tractor. -/
def art7Case : DocumentCase := { hireFinal with art7Situation := true }
#guard documentsOk art7Case none true
#guard !documentsOk art7Case none false
#guard documentsOk art7Case (some note) false
#guard !documentsOk art7Case (some unstamped) false

/-! ## Art. 5 and Art. 10 -/

#guard reportDue 0 == ⟨1995, 7, 1⟩
#guard reportDue 1 == ⟨1997, 7, 1⟩
#guard transpositionDeadline == ⟨1993, 7, 1⟩

/-! ## Art. 6: tax relief -/

-- Art. 6(1): annual tax of EUR 500, 1 500 rail km at home and 800 km abroad.
#guard railKmCounted 1500 800 false == 1500
#guard railKmCounted 1500 800 true == 2300
-- 20 cents per rail km: EUR 300 at home only, capped at EUR 500 with journeys abroad.
#guard relief 50000 (.perRailKm 20) (railKmCounted 1500 800 false) == 30000
#guard relief 50000 (.perRailKm 20) (railKmCounted 1500 800 true) == 46000
#guard relief 50000 (.perRailKm 30) (railKmCounted 1500 800 true) == 50000
-- A standard amount of EUR 120.
#guard relief 50000 (.standardAmount 12000) 0 == 12000
-- Art. 6(2) and (3).
#guard feederExemptionAllowed true true
#guard !feederExemptionAllowed true false
#guard listedTaxCount .italy == 2
#guard listedTaxCount .germany == 1

/-! ## Art. 8 and Art. 9 -/

#guard !compulsoryTariffsMayApply duisburgVerona .ladenLeg
#guard compulsoryTariffsMayApply (seaLeg 80) .ladenLeg

/-- Art. 9: the recipient's own tractor, bought on deferred terms, driven by its employees. -/
def recipientTraction : Traction := { tractorOwnedBoughtOrHired := true, drivenByOwnEmployees := true }
#guard finalLegOwnAccount true recipientTraction
#guard !finalLegOwnAccount false recipientTraction
#guard !finalLegOwnAccount true { recipientTraction with drivenByOwnEmployees := false }
#guard initialLegOwnAccount recipientTraction true
#guard !initialLegOwnAccount recipientTraction false

end EuLaw.Transport.CombinedTransportTests
