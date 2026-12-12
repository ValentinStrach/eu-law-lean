import EuLawLean.Migration.AdvancePassengerInfo

/-!
# Regulation (EU) 2025/13 (API for law enforcement): tests

Invented but realistic flights, passengers and carriers, checked with `#guard`: dates of
application, scope of Art. 2, API data items, collection methods, the two transfers of
Art. 5(3), the 48-hour storage of Art. 6, corrections, router recipients and deletion, the
selection of intra-EU flights, failures, logs and the 2 % ceiling of Art. 38(4). Router start
dates and implementing acts below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.AdvancePassengerInfo.Tests

open EuLaw.Time EuLaw.Migration.AdvancePassengerInfo
open EuLaw.CriminalProcedure.PNR (Flight Territory)

/-! ## Dates (Arts. 4(11), 22, 28, 34, 35, 43, 44, 45) -/

#guard entryIntoForce == ⟨2025, 1, 28⟩
#guard earlyProvisions.length == 16 && routerStartProvisions.length == 13
#guard earlyProvisions.contains "43" && !earlyProvisions.contains "6"
-- No implementing act under Art. 34 or 35 is assumed: only the early provisions apply today.
#guard applies {} .early .api ⟨2026, 12, 11⟩
#guard !applies {} .routerStart .api ⟨2026, 12, 11⟩ && !applies {} .main .api ⟨2026, 12, 11⟩
-- Hypothetical router start for API data on 1 March 2028, for other PNR data on 1 March 2029.
def starts : StartDates := { routerApi := some ⟨2028, 3, 1⟩, routerPnr := some ⟨2029, 3, 1⟩ }
#guard starts.application .api == some ⟨2030, 3, 1⟩
#guard starts.application .otherPnr == some ⟨2033, 3, 1⟩
#guard applies starts .routerStart .api ⟨2028, 3, 1⟩ && !applies starts .routerStart .otherPnr ⟨2028, 3, 1⟩
#guard !applies starts .main .api ⟨2030, 2, 28⟩ && applies starts .main .api ⟨2030, 3, 1⟩
#guard !applies starts .main .otherPnr ⟨2032, 12, 31⟩ && applies starts .main .otherPnr ⟨2033, 3, 1⟩
-- Art. 34: implementing act adopted 2 February 2028, start 1 March 2028 (28 days): in time.
#guard routerStartWithinLimit ⟨2028, 2, 2⟩ ⟨2028, 3, 1⟩
#guard !routerStartWithinLimit ⟨2028, 1, 15⟩ ⟨2028, 3, 1⟩
-- Art. 4(11): the transitional period can be ended from 1 March 2032.
#guard terminationAdoptableFrom ⟨2028, 3, 1⟩ == ⟨2032, 3, 1⟩
#guard !terminationActLawful ⟨2028, 3, 1⟩ ⟨2031, 12, 1⟩ && terminationActLawful ⟨2028, 3, 1⟩ ⟨2032, 3, 1⟩
-- Art. 43(2): delegation until 28 January 2030, report by 28 April 2029.
#guard delegationEnd == ⟨2030, 1, 28⟩ && delegationReportDue == ⟨2029, 4, 28⟩
-- Art. 44: reports and evaluations.
#guard euLisaReportDue 0 == ⟨2026, 1, 29⟩ && euLisaReportDue 1 == ⟨2027, 1, 29⟩
#guard evaluationDue 0 == ⟨2029, 1, 29⟩ && evaluationDue 1 == ⟨2033, 1, 29⟩
-- Art. 22: audits.
#guard piuAuditDue ⟨2026, 6, 30⟩ == ⟨2030, 6, 30⟩ && edpsAuditDue ⟨2026, 6, 30⟩ == ⟨2027, 6, 30⟩
#guard programmeBoard.foldl (· + ·) 0 == 10

/-! ## Scope (Art. 2) and recipients (Arts. 12 and 14) -/

def fr : Territory := .member "FR"
def de : Territory := .member "DE"
def it : Territory := .member "IT"
def be : Territory := .member "BE"
-- New York to Paris: extra-EU.
def jfkCdg : Flight := { origin := .third, destination := fr }
-- Paris to Frankfurt: intra-EU.
def cdgFra : Flight := { origin := fr, destination := de }
-- Brussels to Rome: intra-EU.
def bruFco : Flight := { origin := be, destination := it }
-- Lyon to Nice: domestic.
def lysNce : Flight := { origin := fr, destination := fr }
-- Istanbul to Rome via Frankfurt: extra-EU with an EU stop-over.
def istFraFco : Flight := { origin := .third, stops := [de], destination := it }

-- Hypothetical: Germany and France apply Directive 2016/681 to intra-EU flights; Germany lists
-- Paris to Frankfurt, France lists nothing.
def notified (c : String) : Bool := c == "DE" || c == "FR"
def selectedCdgFra (c : String) : Bool := c == "DE"

#guard inScope notified jfkCdg && inScope notified cdgFra && !inScope notified bruFco
#guard !inScope notified lysNce
#guard inScope (fun _ => false) jfkCdg && !inScope (fun _ => false) cdgFra
#guard recipients selectedCdgFra jfkCdg == ["FR"]
#guard recipients selectedCdgFra istFraFco == ["DE", "IT"]
#guard recipients selectedCdgFra cdgFra == ["DE"]
-- Not selected by anyone: in scope (collected and transferred to the router) but transmitted to
-- no PIU, and deleted by the router at once (Art. 14(b)).
#guard inScope notified cdgFra && recipients (fun _ => false) cdgFra == []
#guard routerMustDelete (fun _ => false) cdgFra false
#guard !routerMustDelete selectedCdgFra cdgFra false && routerMustDelete selectedCdgFra cdgFra true
#guard !routerMustDelete selectedCdgFra jfkCdg false
#guard Purpose.permitted .terrorism && !Purpose.permitted .other
-- Code share: the operating carrier transfers.
#guard obligedCarrier "AF" ["DL", "KL"] == "AF"

/-! ## API data (Art. 4(2) and (3)) -/

#guard personalItems.length == 8 && flightItems.length == 9
#guard (personalItems.filter PersonalItem.machineReadable).length == 4
#guard Datum.isApi (.personal .seat) && !Datum.isApi (.other "meal preference")
def fullRecord : Record :=
  { items := [.names, .birthSexNationality, .document, .documentExpiry, .recordLocator, .captureMethod] }
-- No seat assigned and no checked bag: complete without them.
#guard fullRecord.complete
def withBags : Record := { fullRecord with baggageAvailable := true }
#guard !withBags.complete
def noExpiry : Record := { items := [.names, .birthSexNationality, .document, .recordLocator, .captureMethod] }
#guard !noExpiry.complete

/-! ## Collection (Art. 4(6), (7) and (9)) -/

def onlineScan : Collection := { channel := .online, method := .automated }
def onlineTyped : Collection := { channel := .online, method := .manual, verified := true }
def kioskBroken : Collection := { channel := .kiosk, method := .manual, automatedPossible := false }
#guard onlineScan.lawful false && onlineTyped.lawful true && !onlineTyped.lawful false
#guard kioskBroken.lawful false
-- Transitional period ended by a hypothetical act on 1 June 2032.
#guard transitional none ⟨2040, 1, 1⟩
#guard transitional (some ⟨2032, 6, 1⟩) ⟨2032, 5, 31⟩ && !transitional (some ⟨2032, 6, 1⟩) ⟨2032, 6, 1⟩
-- Art. 4(6): stored passport data deleted on expiry (passport valid until 14 March 2027).
#guard storedProfileMayBeKept true ⟨2027, 3, 14⟩ ⟨2027, 3, 13⟩
#guard !storedProfileMayBeKept true ⟨2027, 3, 14⟩ ⟨2027, 3, 14⟩ && !storedProfileMayBeKept false ⟨2027, 3, 14⟩ ⟨2026, 12, 11⟩

/-! ## Transfers (Art. 5(3)) and storage (Art. 6) -/

#guard moments .passenger == [.checkIn, .flightClosure] && moments .crew == [.flightClosure]
-- Departure on 20 March 2030 at 10:00.
def dep : Nat := GDPR.Breach.minuteOf ⟨2030, 3, 20⟩ 10 0
-- Online check-in on 18 March at 08:00 (50 hours before): transferred when the window opens.
#guard checkInTransferTime (GDPR.Breach.minuteOf ⟨2030, 3, 18⟩ 8 0) dep == GDPR.Breach.minuteOf ⟨2030, 3, 18⟩ 10 0
-- Check-in on 19 March at 21:15: transferred at once.
#guard checkInTransferTime (GDPR.Breach.minuteOf ⟨2030, 3, 19⟩ 21 15) dep == GDPR.Breach.minuteOf ⟨2030, 3, 19⟩ 21 15
#guard !checkInTransferTimely (GDPR.Breach.minuteOf ⟨2030, 3, 18⟩ 9 59) dep
#guard checkInTransferTimely (GDPR.Breach.minuteOf ⟨2030, 3, 18⟩ 10 0) dep
def manifest : List Person :=
  [{ role := .crew }, { role := .passenger }, { role := .passenger, boarded := false }]
#guard (closureTransfer manifest).length == 2
-- Router receipt of the closure transfer on 20 March 2030 at 09:52.
def receipt : Nat := GDPR.Breach.minuteOf ⟨2030, 3, 20⟩ 9 52
#guard storageEnd receipt == GDPR.Breach.minuteOf ⟨2030, 3, 22⟩ 10 0
#guard carrierMayStore (some receipt) (GDPR.Breach.minuteOf ⟨2030, 3, 22⟩ 9 59) false false
#guard !carrierMayStore (some receipt) (GDPR.Breach.minuteOf ⟨2030, 3, 22⟩ 10 0) false false
#guard carrierMayStore (some receipt) (GDPR.Breach.minuteOf ⟨2030, 3, 25⟩ 10 0) true false
#guard carrierMayStore none (GDPR.Breach.minuteOf ⟨2030, 3, 25⟩ 10 0) false false
#guard channelLawful starts .api ⟨2030, 3, 1⟩ .router && !channelLawful starts .api ⟨2030, 3, 1⟩ .direct
#guard channelLawful starts .otherPnr ⟨2030, 3, 1⟩ .direct

/-! ## Corrections (Art. 7) -/

def typo : Defect := { inaccurate := true }
def missingBags : Defect := { incomplete := true }
def mealPref : Defect := { unlawfulOrNotApi := true }
#guard typo.mustRetransfer .afterCheckIn && typo.mustRetransfer .afterClosure
#guard !missingBags.mustRetransfer .afterCheckIn && missingBags.mustRetransfer .afterClosure
#guard !typo.mustRetransfer .beforeTransfer && typo.mustCorrect
#guard mealPref.mustDelete && mealPref.informEuLisa .afterCheckIn && !mealPref.informEuLisa .beforeTransfer

/-! ## Selection of intra-EU flights (Art. 13) -/

def threatAll : Selection :=
  { allFlights := true, genuineThreat := true, threatDecisionSafeguards := true, lastReview := ⟨2026, 11, 13⟩ }
def noThreatAll : Selection := { allFlights := true, lastReview := ⟨2026, 11, 13⟩ }
def routes : Selection :=
  { allFlights := false, objectiveAssessment := true, indications := true, lastReview := ⟨2025, 12, 1⟩ }
#guard threatAll.lawful ⟨2026, 12, 11⟩ && !noThreatAll.lawful ⟨2026, 12, 11⟩
-- Review at least every 12 months: due by 1 December 2026, so overdue on 11 December 2026.
#guard routes.lawful ⟨2026, 12, 1⟩ && !routes.lawful ⟨2026, 12, 11⟩
#guard EuLaw.CriminalProcedure.PNR.c817IntraEUCompatible (routes.toPnr ⟨2026, 12, 1⟩)

/-! ## Failures (Art. 16) and logs (Art. 17) -/

#guard art5_1Suspended (some .router) && art5_1Suspended (some .carrier)
#guard !art5_1Suspended (some .memberState) && !art5_1Suspended none
#guard otherMeansAllowed (some .router) true true && !otherMeansAllowed none true true
#guard carrierReportRequired (some .carrier) && !carrierReportRequired (some .router)
#guard logMayBeKept ⟨2030, 3, 20⟩ ⟨2031, 3, 20⟩ false false
#guard !logMayBeKept ⟨2030, 3, 20⟩ ⟨2031, 3, 21⟩ false false && logMayBeKept ⟨2030, 3, 20⟩ ⟨2031, 9, 1⟩ true true

/-! ## Roles (Art. 18) and penalties (Art. 38) -/

#guard dpRole .airCarrier == .controller && dpRole .euLisa == .processor
#guard dpRegime .competentAuthority == .led
-- A carrier with EUR 4.2 billion global turnover in 2029: ceiling EUR 84 million.
def turnover : Nat := 420000000000
#guard fineCap turnover == 8400000000
#guard fineWithinCap .recurrentTransferFailure turnover 8400000000
#guard !fineWithinCap .recurrentTransferFailure turnover 8400000001
#guard fineWithinCap .other turnover 9000000000
#guard circumstances.length == 6

end EuLaw.Migration.AdvancePassengerInfo.Tests
