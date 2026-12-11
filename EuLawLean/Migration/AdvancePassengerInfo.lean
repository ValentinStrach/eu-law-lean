import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.LawEnforcement
import EuLawLean.CriminalProcedure.PNR

/-!
# Regulation (EU) 2025/13: advance passenger information (API) for law enforcement

Regulation (EU) 2025/13 of the European Parliament and of the Council of 19 December 2024 on the
collection and transfer of advance passenger information for the prevention, detection,
investigation and prosecution of terrorist offences and serious crime, and amending Regulation
(EU) 2019/818, OJ L, 2025/13, 8.1.2025, ELI <http://data.europa.eu/eli/reg/2025/13/oj>,
CELEX 32025R0013.

This is the law-enforcement API Regulation: its purpose is limited to terrorist offences and
serious crime (Art. 1), and it covers extra-EU flights and intra-EU flights touching a Member
State that applies Directive (EU) 2016/681 to intra-EU flights (Art. 2). The companion
Regulation (EU) 2025/12 (API for border management, external border crossings only) is cited
by Arts. 3(4), 3(5), 3(13), 4(6), 8(1) and 10, and is not modelled here.

## Version used

Consolidated version 02025R0013-20250108 (CELLAR), which includes corrigendum C1 (OJ L 90502,
17.6.2025), marked in the third paragraph, point (a), of Art. 45 (the list of provisions that
apply from 28 January 2025). CELLAR records no amending act. The consolidated text has no
recitals, so the participation of Denmark and Ireland was not checked in this run: the module
does not exclude any Member State (unlike `EuLaw.CriminalProcedure.PNR.recipients`, which leaves
out Denmark under Directive 2016/681). No CJEU judgment is linked to the act on CELLAR; none is
cited. Pending proposals were not checked against their text; none is modelled.

Whether the Commission has adopted the implementing acts of Arts. 34 and 35 fixing the start of
operations of the router was not checked in this run: both dates are inputs
(`StartDates`), and the model asserts no date of application of the main rules.

## Reuse

* `EuLaw.CriminalProcedure.PNR` (Directive 2016/681), to which Art. 3 refers for "air carrier",
  "extra-EU flight", "intra-EU flight" and "passenger": `Flight`, `Flight.extraEU`,
  `Flight.intraEU`, `Territory.memberCode`, the data protection regimes of the PNR actors, and
  the intra-EU compatibility test that Art. 13 must satisfy.
* `EuLaw.GDPR.Breach`: `minuteOf` and `hourPeriodEnd` for the hour periods of Arts. 5(3) and 6.
* `EuLaw.GDPR.LawEnforcement.Regime` for Art. 18.
* `EuLaw.Time.Reg1182_71` and `EuLaw.Institutions.OfficialJournal.entryIntoForce` for the
  periods and the date of entry into force.

## Checked figures and rules

* Art. 1: purposes (terrorist offences and serious crime), API on extra-EU and intra-EU flights,
  transfer to the router, transmission to PIUs.
* Art. 2: scope: (a) extra-EU flights; (b) intra-EU flights departing from, arriving in or
  stopping over in at least one Member State that notified the application of Directive
  2016/681 to intra-EU flights.
* Art. 3: definitions by reference to Directive 2016/681 (points (1) to (3), (6), (9), (12)) and
  to Regulation (EU) 2025/12 (points (4), (5)); crew (point (7)); API data = Art. 4(2) and (3)
  (point (8)).
* Art. 4(1): collection for each passenger and crew member; the operating carrier of a
  code-shared flight transfers. Art. 4(2): eight personal data items, (f) seat and (g) baggage
  only where available. Art. 4(3): nine flight items, (b) border crossing point where
  applicable and (e) initial point of embarkation where available. Art. 4(6): voluntarily
  stored data deleted on withdrawal of consent or at the latest on expiry of the travel
  document. Art. 4(7): points (a) to (d) by automated means (online check-in; kiosk or counter
  at the airport); manual collection only where automated means are not technically possible.
  Art. 4(9): during the transitional period, manual input at online check-in with data
  verification techniques. Art. 4(11): the delegated act ending the transitional period may be
  adopted as of four years after the router starts operations for API data.
* Art. 5(1): transfer of encrypted API data to the router; Art. 5(2): other PNR data
  exclusively to the router; Art. 5(3)(a)(i): per passenger at check-in, not earlier than
  48 hours before the scheduled departure; (a)(ii): all boarded passengers immediately after
  flight closure; (b): all crew immediately after flight closure.
* Art. 6: carriers store the API data for 48 hours from receipt by the router of the
  flight-closure transfer, then delete them immediately and permanently, unless needed in the
  normal course of business or under Art. 16(1) and (3).
* Art. 7: unlawful or non-API data deleted (7(1)), eu-LISA informed if already transferred;
  correction (7(2)); corrected data re-transferred between check-in and closure transfers if
  inaccurate (7(3)); after the closure transfer if inaccurate, incomplete or outdated (7(4)).
* Art. 11(1) to (4): router verifications and notification of carrier and PIUs.
* Art. 12(1): transmission to the PIUs of the Member States of departure, landing and
  stop-over; for intra-EU flights, only flights on the Art. 12(4) list. Art. 12(4): lists of
  selected intra-EU flights or routes.
* Art. 13(2): all intra-EU flights only on a genuine and present or foreseeable terrorist
  threat, by a decision based on a threat assessment, limited in time and open to effective
  review. Art. 13(3) to (5): otherwise selection on an objective, reasoned, non-discriminatory
  assessment and indications. Art. 13(7): review at least every 12 months.
* Art. 14: router deletion on confirmed transmission (12(3)) or for intra-EU flights not on any
  list.
* Art. 16: technical impossibility (router, Member State, air carrier): suspension of Art. 5(1)
  for router and carrier failures only, storage, other means at the PIU's request in exceptional
  cases, carrier report to the national API supervision authority (16(3)).
* Art. 17(6): logs kept one year from creation, longer for procedures already begun.
* Art. 18: carriers are controllers under the GDPR; competent authorities joint controllers
  under Directive 2016/680; eu-LISA processor under Regulation 2018/1725.
* Art. 22: PIU audits at least every four years (22(1)); EDPS audit of eu-LISA at least every
  year (22(2)).
* Art. 28(1): Programme Management Board of 10 members (7 + 1 + 1 + 1), by 28 January 2025.
* Art. 34 and Art. 35: router start dates no later than 30 days from the implementing act.
* Art. 38(3): circumstances (a) to (f); Art. 38(4): recurrent failure to transfer API data
  under Art. 5(1): financial penalties of up to 2 % of the global turnover of the preceding
  financial year; other infringements: proportionate penalties, no Union cap.
* Art. 43(2): delegation for five years from 28 January 2025, report nine months before.
* Art. 44(2) and (4): eu-LISA reports from 29 January 2026, yearly during development;
  Commission evaluation by 29 January 2029 and every four years thereafter.
* Art. 45: entry into force on the twentieth day after publication (28 January 2025); API rules
  apply two years after the router starts operations for API data (Art. 34), other PNR data
  rules four years after it starts for other PNR data (Art. 35); the third paragraph, point (a)
  (as corrected), from 28 January 2025; point (b) from the router start.

## Figures in the brief that differ from the text

* The brief described the act as the border-management API Regulation with intra-EU flights
  under Regulation 2025/12: it is the reverse. Regulation 2025/13 is the law-enforcement one and
  covers the selected intra-EU flights (Art. 2(b)).
* Automated collection is Art. 4(7), not Art. 5; transfer at check-in and at flight closure is
  Art. 5(3), not Art. 6.
* Retention by carriers is 48 hours (Art. 6), not 72 hours in Art. 8 (Art. 8 is on fundamental
  rights).
* The 2 % cap is in Art. 38(4), not Art. 33 (Art. 33 is liability for damage to the router), and
  it concerns only recurrent failures to transfer API data.

## Assumptions

* Hours: the 48-hour periods are counted in minutes since the epoch (`GDPR.Breach.minuteOf`).
  The storage period of Art. 6 follows Reg 1182/71, Art. 3(1) and (2)(a), as in
  `GDPR.Breach.hourPeriodEnd`: the hour of receipt is not counted. The check-in window of
  Art. 5(3)(a)(i) is a plain 2 880 minutes before the scheduled departure.
* Art. 5(3)(a)(i): if a passenger checks in more than 48 hours before departure, the transfer
  is made when the window opens (`checkInTransferTime`).
* Art. 12(1): for intra-EU flights, the "relevant PIUs" are those of the Member States on the
  route whose Art. 12(4) list includes the flight.
* Art. 45, second paragraph: "two years from the date" and "four years from the date" are the
  same calendar date 24 and 48 months later (`Date.addMonths`).
* Art. 45, third paragraph, point (b): the router-start provisions apply from the Art. 34 date
  as regards API data and from the Art. 35 date as regards other PNR data.
* Art. 38(4): "up to 2 %" is read as a ceiling on the fine for a recurrent failure;
  "recurrent" is an input. Amounts in cents, rates in basis points.
* Qualitative duties (accuracy in Art. 4(4), reliability and encryption in Art. 4(8), the
  quality of the Art. 13 assessment) are Boolean inputs.

Not modelled: Arts. 8 to 10 (fundamental rights, router design, exclusive use), Art. 15
(processing by PIUs, see Directive 2016/681), Arts. 19 to 21, 23 to 27 and 29 to 33, Arts. 36,
37, 39 to 42 and the amendment of Regulation 2019/818 (Art. 41).
-/

namespace EuLaw.Migration.AdvancePassengerInfo

open EuLaw.Time
open EuLaw.CriminalProcedure.PNR (Flight Territory)

/-! ## Dates (Arts. 34, 35, 43, 44, 45) -/

/-- Art. 45: publication in the Official Journal, OJ L, 2025/13, 8.1.2025. -/
def published : Date := ⟨2025, 1, 8⟩

/-- Art. 45, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 45, first paragraph: the Regulation entered into force on 28 January 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 1, 28⟩ := by decide

/-- Art. 45, third paragraph, point (a), as corrected by C1: the date from which the preparatory
    provisions apply. -/
def earlyDate : Date := ⟨2025, 1, 28⟩

/-- Art. 45, third paragraph, point (a): the provisions applying from 28 January 2025. -/
def earlyProvisions : List String :=
  ["4(12)", "5(4)", "7(5)", "11(5)", "12(6)", "18(4)", "23(2)", "24(2)", "25", "28", "29",
   "32(1)", "34", "35", "42", "43"]

/-- Art. 45, third paragraph, point (b): the provisions applying from the router start. -/
def routerStartProvisions : List String :=
  ["6", "17(1)", "17(2)", "17(3)", "18(1)", "18(2)", "18(3)", "19", "20", "26", "27", "33",
   "36"]

/-- Art. 45: the early date coincides with entry into force. -/
theorem earlyDate_eq_entryIntoForce : earlyDate = entryIntoForce := by decide

/-- Art. 45: the kind of data a provision concerns (Arts. 34 and 35 fix separate router
    starts). -/
inductive DataKind where
  /-- Art. 45, second paragraph, point (a): API data. -/
  | api
  /-- Art. 45, second paragraph, point (b): other PNR data. -/
  | otherPnr
  deriving DecidableEq, Repr

/-- Arts. 34 and 35: the router start dates fixed by implementing acts, if adopted. -/
structure StartDates where
  /-- Art. 34: start of operations of the router in relation to API data. -/
  routerApi : Option Date := none
  /-- Art. 35: start of operations of the router in relation to other PNR data. -/
  routerPnr : Option Date := none
  deriving Repr

/-- Arts. 34 and 35: the router start date for the given kind of data. -/
def StartDates.router (s : StartDates) : DataKind → Option Date
  | .api => s.routerApi
  | .otherPnr => s.routerPnr

/-- Art. 45, second paragraph: two years (API data) or four years (other PNR data) after the
    router start. -/
def applicationMonths : DataKind → Nat
  | .api => 24
  | .otherPnr => 48

/-- Art. 45, second paragraph, points (a) and (b): the date of application of the main rules. -/
def StartDates.application (s : StartDates) (k : DataKind) : Option Date :=
  (s.router k).map (fun r => r.addMonths (applicationMonths k))

/-- Art. 45: the three groups of provisions by date of application. -/
inductive Group where
  /-- Art. 45, third paragraph, point (a): from 28 January 2025. -/
  | early
  /-- Art. 45, third paragraph, point (b): from the router start. -/
  | routerStart
  /-- Art. 45, second paragraph: the main rules. -/
  | main
  deriving DecidableEq, Repr

/-- Art. 45: the provisions of the group apply on day `d` as regards data of kind `k`. -/
def applies (s : StartDates) (g : Group) (k : DataKind) (d : Date) : Bool :=
  match g with
  | .early => decide (earlyDate ≤ d)
  | .routerStart => match s.router k with
    | some r => decide (r ≤ d)
    | none => false
  | .main => match s.application k with
    | some a => decide (a ≤ d)
    | none => false

/-- Art. 45: once a group applies, it keeps applying. -/
theorem applies_mono (s : StartDates) (g : Group) (k : DataKind) {d e : Date} (hde : d ≤ e)
    (h : applies s g k d = true) : applies s g k e = true := by
  have hde' : d.toDays ≤ e.toDays := hde
  cases g with
  | early =>
    simp only [applies, decide_eq_true_eq] at h ⊢
    exact Nat.le_trans h hde'
  | routerStart =>
    unfold applies at h ⊢
    cases hr : s.router k with
    | none => simp [hr] at h
    | some r =>
      simp only [hr, decide_eq_true_eq] at h ⊢
      exact Nat.le_trans h hde'
  | main =>
    unfold applies at h ⊢
    cases ha : s.application k with
    | none => simp [ha] at h
    | some a =>
      simp only [ha, decide_eq_true_eq] at h ⊢
      exact Nat.le_trans h hde'

/-- Art. 45: when the main rules apply, the router-start provisions already apply (for a valid
    router start date). -/
theorem main_implies_routerStart (s : StartDates) (k : DataKind) (d : Date)
    (hv : ∀ r, s.router k = some r → r.Valid) (h : applies s .main k d = true) :
    applies s .routerStart k d = true := by
  unfold applies StartDates.application at h ⊢
  cases hr : s.router k with
  | none => simp [hr] at h
  | some r =>
    simp only [hr, Option.map_some, decide_eq_true_eq] at h ⊢
    have h1 := Date.toDays_le_addMonths (hv r hr) (applicationMonths k)
    show r.toDays ≤ d.toDays
    exact Nat.le_trans h1 h

/-- Art. 45: without the Art. 34 or 35 implementing act, the main rules never apply. -/
theorem main_needs_router (k : DataKind) (d : Date) :
    applies {} .main k d = false := by
  cases k <;> rfl

/-- Arts. 34 and 35, second paragraph: the router start is no later than 30 days from the
    adoption of the implementing act. -/
def routerStartWithinLimit (adoption start : Date) : Bool :=
  decide (start.toDays ≤ (Reg1182_71.Period.days 30).lastDay adoption)

/-- Art. 4(11): the delegated act ending the transitional period of Art. 4(9) may be adopted as
    of four years after the router starts operations for API data. -/
def terminationAdoptableFrom (routerApi : Date) : Date := routerApi.addMonths 48

/-- Art. 4(11): a delegated act ending the transitional period is adopted in time. -/
def terminationActLawful (routerApi adoption : Date) : Bool :=
  decide (terminationAdoptableFrom routerApi ≤ adoption)

/-- Art. 43(2): the delegation runs five years from 28 January 2025. -/
def delegationEnd : Date := earlyDate.addMonths 60

/-- Art. 43(2): the report on the delegation is due nine months before its end. -/
def delegationReportDue : Date := earlyDate.addMonths 51

/-- Art. 44(2): eu-LISA's yearly report on the development of the router, the `k`-th one
    (from 0). -/
def euLisaReportDue (k : Nat) : Date := ⟨2026 + k, 1, 29⟩

/-- Art. 44(4): the Commission's overall evaluation, the `k`-th one (from 0), every four years
    from 29 January 2029. -/
def evaluationDue (k : Nat) : Date := ⟨2029 + 4 * k, 1, 29⟩

/-- Art. 44(4): evaluations are four years apart. -/
theorem evaluationDue_gap (k : Nat) : (evaluationDue (k + 1)).year = (evaluationDue k).year + 4 := by
  simp only [evaluationDue]
  omega

/-- Art. 22(1): the next audit of a PIU's processing is due at the latest four years after the
    previous one. -/
def piuAuditDue (last : Date) : Date := last.addMonths 48

/-- Art. 22(2): the next EDPS audit of eu-LISA is due at the latest one year after the previous
    one. -/
def edpsAuditDue (last : Date) : Date := last.addMonths 12

/-- Art. 28(1): the Programme Management Board: seven members appointed by eu-LISA's Management
    Board, the chair of the API-PNR Advisory Group, one eu-LISA staff member, one Commission
    member. -/
def programmeBoard : List Nat := [7, 1, 1, 1]

/-- Art. 28(1): the Programme Management Board has 10 members. -/
theorem programmeBoard_size : programmeBoard.foldl (· + ·) 0 = 10 := rfl

/-! ## Scope (Arts. 1 and 2) -/

/-- Helper for Art. 2 and Art. 12(1): the Member States of departure, stop-over and arrival. -/
def memberStates (f : Flight) : List String := f.route.filterMap Territory.memberCode

/-- Art. 2: the Regulation applies to the flight: (a) an extra-EU flight, or (b) an intra-EU
    flight touching at least one Member State that notified the application of Directive
    2016/681 to intra-EU flights (`notified`). -/
def inScope (notified : String → Bool) (f : Flight) : Bool :=
  f.extraEU || (f.intraEU && (memberStates f).any notified)

/-- Art. 2(a): every extra-EU flight is in scope. -/
theorem extraEU_inScope (n : String → Bool) (f : Flight) (h : f.extraEU = true) :
    inScope n f = true := by
  simp [inScope, h]

/-- Art. 2(b): an intra-EU flight touching no notifying Member State is out of scope. -/
theorem intraEU_without_notification (f : Flight) (h : f.intraEU = true) :
    inScope (fun _ => false) f = false := by
  have hx : f.extraEU = false := by
    cases hx : f.extraEU
    · rfl
    · exact absurd ⟨hx, h⟩ (EuLaw.CriminalProcedure.PNR.not_extra_and_intra f)
  simp [inScope, hx]

/-- Art. 2(b): more notifications never shrink the scope. -/
theorem inScope_mono (n m : String → Bool) (hnm : ∀ c, n c = true → m c = true) (f : Flight)
    (h : inScope n f = true) : inScope m f = true := by
  simp only [inScope, Bool.or_eq_true, Bool.and_eq_true, List.any_eq_true] at h ⊢
  rcases h with h | ⟨hi, c, hc, hn⟩
  · exact Or.inl h
  · exact Or.inr ⟨hi, c, hc, hnm c hn⟩

/-- Art. 1, first paragraph: the only purposes of the Regulation. -/
inductive Purpose where
  /-- Art. 1: terrorist offences (Art. 3(11), Directive 2017/541). -/
  | terrorism
  /-- Art. 1: serious crime (Art. 3(12), Directive 2016/681). -/
  | seriousCrime
  /-- Any other purpose, e.g. border management (Regulation 2025/12) or migration control. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 15: data are processed only for terrorist offences and serious crime. -/
def Purpose.permitted : Purpose → Bool
  | .terrorism | .seriousCrime => true
  | .other => false

/-! ## API data (Art. 4(2) and (3)) -/

/-- Art. 4(2): the personal data items, for each passenger and crew member. -/
inductive PersonalItem where
  /-- Art. 4(2)(a): surname and given names. -/
  | names
  /-- Art. 4(2)(b): date of birth, sex and nationality. -/
  | birthSexNationality
  /-- Art. 4(2)(c): type and number of the travel document and three-letter issuing country. -/
  | document
  /-- Art. 4(2)(d): date of expiry of the travel document. -/
  | documentExpiry
  /-- Art. 4(2)(e): PNR record locator. -/
  | recordLocator
  /-- Art. 4(2)(f): seating information, where available. -/
  | seat
  /-- Art. 4(2)(g): baggage tag numbers and number and weight of checked bags, where
      available. -/
  | baggage
  /-- Art. 4(2)(h): code of the method used to capture and validate points (a) to (d). -/
  | captureMethod
  deriving DecidableEq, Repr

/-- Art. 4(2): the eight items, in text order. -/
def personalItems : List PersonalItem :=
  [.names, .birthSexNationality, .document, .documentExpiry, .recordLocator, .seat, .baggage,
   .captureMethod]

/-- Art. 4(2): eight points (a) to (h). -/
theorem personalItems_length : personalItems.length = 8 := rfl

/-- Art. 4(7): points (a) to (d) are read from the machine-readable data of the travel
    document. -/
def PersonalItem.machineReadable : PersonalItem → Bool
  | .names | .birthSexNationality | .document | .documentExpiry => true
  | _ => false

/-- Art. 4(2)(f) and (g): items required only where the information is available. -/
def PersonalItem.ifAvailable : PersonalItem → Bool
  | .seat | .baggage => true
  | _ => false

/-- Art. 4(3): the flight information items. -/
inductive FlightItem where
  /-- Art. 4(3)(a): flight identification number or numbers (code share). -/
  | flightNumber
  /-- Art. 4(3)(b): border crossing point of entry, where applicable. -/
  | borderCrossingPoint
  /-- Art. 4(3)(c): code of the airport of arrival or of the airports of call. -/
  | arrivalAirports
  /-- Art. 4(3)(d): code of the airport of departure. -/
  | departureAirport
  /-- Art. 4(3)(e): code of the airport of initial embarkation, where available. -/
  | initialEmbarkation
  /-- Art. 4(3)(f): local date and time of departure. -/
  | departureTime
  /-- Art. 4(3)(g): local date and time of arrival. -/
  | arrivalTime
  /-- Art. 4(3)(h): contact details of the air carrier. -/
  | carrierContact
  /-- Art. 4(3)(i): format used for the transfer. -/
  | transferFormat
  deriving DecidableEq, Repr

/-- Art. 4(3): the nine items, in text order. -/
def flightItems : List FlightItem :=
  [.flightNumber, .borderCrossingPoint, .arrivalAirports, .departureAirport, .initialEmbarkation,
   .departureTime, .arrivalTime, .carrierContact, .transferFormat]

/-- Art. 4(3): nine points (a) to (i). -/
theorem flightItems_length : flightItems.length = 9 := rfl

/-- Art. 4(3)(b) and (e): items required only where applicable or available. -/
def FlightItem.conditional : FlightItem → Bool
  | .borderCrossingPoint | .initialEmbarkation => true
  | _ => false

/-- Art. 3(8) and Art. 4(2) and (3): a datum held by the carrier. -/
inductive Datum where
  /-- Art. 4(2): a personal item. -/
  | personal (i : PersonalItem)
  /-- Art. 4(3): a flight item. -/
  | flight (i : FlightItem)
  /-- Anything else (e.g. a telephone number, a meal preference). -/
  | other (label : String)
  deriving DecidableEq, Repr

/-- Art. 3(8) and Art. 4(2) and (3): "shall consist only of" these items. -/
def Datum.isApi : Datum → Bool
  | .personal _ | .flight _ => true
  | .other _ => false

/-- Art. 4(2): the personal record of one passenger or crew member as collected. -/
structure Record where
  /-- Art. 4(2): the items present. -/
  items : List PersonalItem
  /-- Art. 4(2)(f): seating information is available. -/
  seatAvailable : Bool := false
  /-- Art. 4(2)(g): baggage information is available. -/
  baggageAvailable : Bool := false
  deriving Repr

/-- Art. 4(2): the item must be in the record. -/
def Record.required (r : Record) : PersonalItem → Bool
  | .seat => r.seatAvailable
  | .baggage => r.baggageAvailable
  | _ => true

/-- Art. 4(2) and (4): the record is complete. -/
def Record.complete (r : Record) : Bool :=
  personalItems.all (fun i => !r.required i || r.items.contains i)

/-! ## Collection (Art. 4(6) to (11)) -/

/-- Art. 4(7): where the passenger provides the data. -/
inductive Channel where
  /-- Art. 4(7), second subparagraph: online check-in. -/
  | online
  /-- Art. 4(7), second subparagraph: self-service kiosk at the airport. -/
  | kiosk
  /-- Art. 4(7), second subparagraph: air carrier staff at the counter. -/
  | counter
  deriving DecidableEq, Repr

/-- Art. 4(7) and (9): how points (a) to (d) are captured. -/
inductive Method where
  /-- Art. 4(7), first subparagraph: automated reading of the machine-readable data. -/
  | automated
  /-- Art. 4(7), third subparagraph, and Art. 4(9): manual input. -/
  | manual
  deriving DecidableEq, Repr

/-- Art. 4(7) and (9): one collection of points (a) to (d). -/
structure Collection where
  /-- Art. 4(7): the channel. -/
  channel : Channel
  /-- Art. 4(7): the method. -/
  method : Method
  /-- Art. 4(7), third subparagraph: automated means are technically possible. -/
  automatedPossible : Bool := true
  /-- Art. 4(9): data verification techniques are used. -/
  verified : Bool := false
  deriving Repr

/-- Art. 4(7) and (9): the method of collection is lawful. Manual collection is lawful only
    where automated means are not technically possible, or, during the transitional period, as
    part of the online check-in with data verification techniques. -/
def Collection.lawful (transitional : Bool) (c : Collection) : Bool :=
  match c.method with
  | .automated => true
  | .manual => !c.automatedPossible || (transitional && c.channel == .online && c.verified)

/-- Art. 4(7): automated collection is always a lawful method. -/
theorem automated_lawful (t : Bool) (c : Collection) (h : c.method = .automated) :
    c.lawful t = true := by
  simp [Collection.lawful, h]

/-- Art. 4(9) and (11): ending the transitional period never makes an unlawful method lawful. -/
theorem lawful_mono_transitional (c : Collection) (h : c.lawful false = true) :
    c.lawful true = true := by
  unfold Collection.lawful at h ⊢
  cases hm : c.method <;> simp_all

/-- Art. 4(7) and (9): after the transitional period, manual input where automated means are
    possible is unlawful, even online and verified. -/
theorem manual_after_transition :
    Collection.lawful false { channel := .online, method := .manual, verified := true } =
      false := rfl

/-- Art. 4(9): at the airport, manual input is not covered by the transitional period. -/
theorem manual_counter_transitional :
    Collection.lawful true { channel := .counter, method := .manual, verified := true } =
      false := rfl

/-- Art. 4(9) and (11): the transitional period runs until the date fixed by the delegated act
    ending it, if any. -/
def transitional (termination : Option Date) (d : Date) : Bool :=
  match termination with
  | none => true
  | some t => decide (d < t)

/-- Art. 4(6): data voluntarily stored for future flights may be kept only with consent and
    before the expiry date of the travel document. -/
def storedProfileMayBeKept (consent : Bool) (expiry today : Date) : Bool :=
  consent && decide (today < expiry)

/-! ## Transfer to the router (Art. 5) -/

/-- Art. 3(6) and (7): a passenger or a crew member. -/
inductive Role where
  /-- Art. 3(6): passenger. -/
  | passenger
  /-- Art. 3(7): crew member. -/
  | crew
  deriving DecidableEq, Repr

/-- Art. 5(3): the moments of transfer to the router. -/
inductive Moment where
  /-- Art. 5(3)(a)(i): at check-in, per passenger. -/
  | checkIn
  /-- Art. 5(3)(a)(ii) and (b): immediately after flight closure. -/
  | flightClosure
  deriving DecidableEq, Repr

/-- Art. 5(3): passengers' data are transferred twice, crew data once. -/
def moments : Role → List Moment
  | .passenger => [.checkIn, .flightClosure]
  | .crew => [.flightClosure]

/-- Art. 5(3): every person's data are transferred at flight closure. -/
theorem closure_for_all (r : Role) : Moment.flightClosure ∈ moments r := by
  cases r <;> simp [moments]

/-- Art. 5(3)(a)(i): the check-in window, 48 hours, in minutes. -/
def checkInWindow : Nat := 48 * 60

/-- Art. 5(3)(a)(i): the earliest moment (in minutes) of the check-in transfer. -/
def earliestCheckInTransfer (scheduledDeparture : Nat) : Nat :=
  scheduledDeparture - checkInWindow

/-- Art. 5(3)(a)(i): the moment of the check-in transfer: at check-in, but not before the
    window opens. -/
def checkInTransferTime (checkIn scheduledDeparture : Nat) : Nat :=
  max checkIn (earliestCheckInTransfer scheduledDeparture)

/-- Art. 5(3)(a)(i): the check-in transfer is never earlier than 48 hours before departure. -/
theorem checkInTransfer_not_early (c dep : Nat) :
    dep ≤ checkInTransferTime c dep + checkInWindow := by
  unfold checkInTransferTime earliestCheckInTransfer
  omega

/-- Art. 5(3)(a)(i): a check-in within the window is transferred at once. -/
theorem checkInTransfer_at_checkIn (c dep : Nat) (h : dep ≤ c + checkInWindow) :
    checkInTransferTime c dep = c := by
  unfold checkInTransferTime earliestCheckInTransfer
  omega

/-- Art. 5(3)(a)(i): a transfer at minute `t` respects the 48-hour window. -/
def checkInTransferTimely (t scheduledDeparture : Nat) : Bool :=
  earliestCheckInTransfer scheduledDeparture ≤ t

/-- Art. 5(3): a person on the flight list at closure. -/
structure Person where
  /-- Art. 3(6) and (7): passenger or crew. -/
  role : Role
  /-- Art. 5(3)(a)(ii): the passenger boarded. -/
  boarded : Bool := true
  deriving Repr

/-- Art. 5(3)(a)(ii) and (b): the closure transfer covers all boarded passengers and all crew. -/
def closureTransfer (ps : List Person) : List Person :=
  ps.filter (fun p => p.role == .crew || p.boarded)

/-- Art. 5(3)(b): crew members are always in the closure transfer. -/
theorem crew_in_closure (ps : List Person) (p : Person) (hp : p ∈ ps) (hc : p.role = .crew) :
    p ∈ closureTransfer ps := by
  simp [closureTransfer, List.mem_filter, hp, hc]

/-- Art. 4(1) and Art. 5(1): the operating carrier of a code-shared flight transfers (reusing
    Directive 2016/681, Art. 8(1)). -/
def obligedCarrier (operating : String) (marketing : List String) : String :=
  EuLaw.CriminalProcedure.PNR.obligedCarrier operating marketing

/-- Art. 5(1) and (2): the channel used by the carrier for API data and for other PNR data. -/
inductive TransferChannel where
  /-- Art. 5(1) and (2): the router. -/
  | router
  /-- Directive 2004/82 or 2016/681 channels, directly to a PIU or border authority. -/
  | direct
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2), read with Art. 45: once the main rules apply to the kind of data, it goes
    exclusively to the router (save Art. 16, see `art5_1Suspended`). -/
def channelLawful (s : StartDates) (k : DataKind) (d : Date) (c : TransferChannel) : Bool :=
  !applies s .main k d || c == .router

/-! ## Storage and deletion by carriers (Arts. 6 and 7) -/

/-- Art. 6: the end (exclusive, in minutes) of the 48-hour storage period from receipt by the
    router of the flight-closure transfer (Reg 1182/71, Art. 3(1) and (2)(a)). -/
def storageEnd (routerReceipt : Nat) : Nat := GDPR.Breach.hourPeriodEnd 48 routerReceipt

/-- Art. 6: the carrier may (and must) hold the API data at minute `now`: before the closure
    transfer is received, within the 48 hours, for its normal course of business, or under
    Art. 16(1) and (3). -/
def carrierMayStore (closureReceipt : Option Nat) (now : Nat) (businessNeed art16 : Bool) :
    Bool :=
  businessNeed || art16 || match closureReceipt with
    | none => true
    | some r => decide (now < storageEnd r)

/-- Art. 6: the storage lasts more than 48 hours from receipt. -/
theorem storageEnd_gt (r : Nat) : r + 48 * 60 < storageEnd r := by
  unfold storageEnd GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 6: the storage lasts at most 49 hours from receipt. -/
theorem storageEnd_le (r : Nat) : storageEnd r ≤ r + 49 * 60 := by
  unfold storageEnd GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 6: absent a business need or Art. 16, the data must be deleted 49 hours after
    receipt at the latest. -/
theorem must_delete_after_49h (r now : Nat) (h : r + 49 * 60 ≤ now) :
    carrierMayStore (some r) now false false = false := by
  have := storageEnd_le r
  simp only [carrierMayStore, Bool.false_or, decide_eq_false_iff_not]
  omega

/-- Art. 7: what the carrier has found about data it stores. -/
structure Defect where
  /-- Art. 7(1): processed unlawfully or not API data. -/
  unlawfulOrNotApi : Bool := false
  /-- Art. 7(2) to (4): inaccurate. -/
  inaccurate : Bool := false
  /-- Art. 7(2) and (4): incomplete. -/
  incomplete : Bool := false
  /-- Art. 7(2) and (4): no longer up to date. -/
  outdated : Bool := false
  deriving Repr

/-- Art. 7(3) and (4): the stage reached in the transfers when the defect is found. -/
inductive Stage where
  /-- Art. 7(2): nothing transferred yet. -/
  | beforeTransfer
  /-- Art. 7(3): after the check-in transfer, before the closure transfer. -/
  | afterCheckIn
  /-- Art. 7(4): after the closure transfer. -/
  | afterClosure
  deriving DecidableEq, Repr

/-- Art. 7(1): the data must be deleted immediately and permanently. -/
def Defect.mustDelete (d : Defect) : Bool := d.unlawfulOrNotApi

/-- Art. 7(1): eu-LISA must be informed if the deleted data were already transferred. -/
def Defect.informEuLisa (s : Stage) (d : Defect) : Bool :=
  d.unlawfulOrNotApi && s != .beforeTransfer

/-- Art. 7(2): the data must be corrected, completed or updated. -/
def Defect.mustCorrect (d : Defect) : Bool := d.inaccurate || d.incomplete || d.outdated

/-- Art. 7(3) and (4): corrected data must be transferred again to the router at once. -/
def Defect.mustRetransfer (s : Stage) (d : Defect) : Bool :=
  match s with
  | .beforeTransfer => false
  | .afterCheckIn => d.inaccurate
  | .afterClosure => d.mustCorrect

/-- Art. 7(3) and (4): a re-transfer is only ever owed for data that must be corrected. -/
theorem retransfer_needs_correction (s : Stage) (d : Defect) (h : d.mustRetransfer s = true) :
    d.mustCorrect = true := by
  cases s <;> simp_all [Defect.mustRetransfer, Defect.mustCorrect]

/-- Art. 7(3): between the two transfers, incomplete (but accurate) data need not be sent again
    at once; they travel with the closure transfer. -/
theorem incomplete_waits_for_closure :
    Defect.mustRetransfer .afterCheckIn { incomplete := true } = false ∧
      Defect.mustRetransfer .afterClosure { incomplete := true } = true := ⟨rfl, rfl⟩

/-! ## The router (Arts. 11, 12, 13, 14, 16) -/

/-- Art. 11(4): the router notifies the carrier and the PIUs where data were not transferred or
    do not comply with the supported formats. -/
def routerNotifies (transferred formatOk : Bool) : Bool := !transferred || !formatOk

/-- Art. 12(1): the Member States whose PIUs receive the data. For an extra-EU flight, those of
    departure, landing and stop-over; for an intra-EU flight, only those whose Art. 12(4) list
    includes the flight (`selected`). -/
def recipients (selected : String → Bool) (f : Flight) : List String :=
  if f.extraEU then memberStates f
  else if f.intraEU then (memberStates f).filter selected
  else []

/-- Arts. 2 and 12(1): data are only ever transmitted for flights in scope, where only
    notifying Member States select flights (Art. 12(4)). -/
theorem recipient_inScope (notified selected : String → Bool)
    (hsel : ∀ c, selected c = true → notified c = true) (f : Flight) (c : String)
    (hc : c ∈ recipients selected f) : inScope notified f = true := by
  unfold recipients at hc
  cases he : f.extraEU
  · cases hi : f.intraEU
    · simp [he, hi] at hc
    · simp only [he, hi, Bool.false_eq_true, ite_false, ite_true, List.mem_filter] at hc
      simp only [inScope, he, hi, Bool.false_or, Bool.true_and, List.any_eq_true]
      exact ⟨c, hc.1, hsel c hc.2⟩
  · exact extraEU_inScope notified f he

/-- Art. 14: the router deletes the data immediately once receipt is confirmed (Art. 12(3)) or
    for an intra-EU flight on no list. -/
def routerMustDelete (selected : String → Bool) (f : Flight) (receiptConfirmed : Bool) : Bool :=
  receiptConfirmed || (f.intraEU && (recipients selected f).isEmpty)

/-- Art. 13: the facts of a Member State's choice of intra-EU flights. -/
structure Selection where
  /-- Art. 13(2): all intra-EU flights are selected. -/
  allFlights : Bool
  /-- Art. 13(2): genuine and present or foreseeable terrorist threat. -/
  genuineThreat : Bool := false
  /-- Art. 13(2): decision based on a threat assessment, limited in time and open to effective
      review by a court or an independent administrative body. -/
  threatDecisionSafeguards : Bool := false
  /-- Art. 13(4)(a) to (c): objective, reasoned, non-discriminatory assessment on relevant
      criteria and information. -/
  objectiveAssessment : Bool := false
  /-- Art. 13(5): indications of terrorist offences and serious crime for the routes, patterns
      or airports, limited to what is strictly necessary. -/
  indications : Bool := false
  /-- Art. 13(7): date of the last review of the assessment. -/
  lastReview : Date
  deriving Repr

/-- Art. 13(7): the next review of the assessment is due within 12 months. -/
def reviewDue (last : Date) : Nat := (Reg1182_71.Period.months 12).lastDay last

/-- Art. 13(2) to (7): the selection is lawful on day `today`. -/
def Selection.lawful (s : Selection) (today : Date) : Bool :=
  if s.allFlights then s.genuineThreat && s.threatDecisionSafeguards
  else s.objectiveAssessment && s.indications && decide (today.toDays ≤ reviewDue s.lastReview)

/-- Art. 13: the corresponding intra-EU system under Directive 2016/681. -/
def Selection.toPnr (s : Selection) (today : Date) :
    EuLaw.CriminalProcedure.PNR.IntraEUSystem where
  choice := if s.allFlights then .all else .selected
  genuineThreat := s.genuineThreat
  selectionOnIndications := s.indications
  regularlyReviewed := decide (today.toDays ≤ reviewDue s.lastReview)

/-- Art. 13: a selection lawful under this Regulation passes the intra-EU compatibility test
    of `EuLaw.CriminalProcedure.PNR` (Art. 2 of Directive 2016/681). -/
theorem lawful_compatible (s : Selection) (today : Date) (h : s.lawful today = true) :
    EuLaw.CriminalProcedure.PNR.c817IntraEUCompatible (s.toPnr today) = true := by
  unfold Selection.lawful at h
  unfold Selection.toPnr EuLaw.CriminalProcedure.PNR.c817IntraEUCompatible
  cases ha : s.allFlights
  · simp only [ha, Bool.false_eq_true, ite_false, Bool.and_eq_true] at h
    simp [h.1.2, h.2]
  · simp only [ha, ite_true, Bool.and_eq_true] at h
    simp [h.1]

/-- Art. 13(2): selecting all intra-EU flights without a genuine threat is unlawful. -/
theorem all_needs_threat (s : Selection) (today : Date) (ha : s.allFlights = true)
    (ht : s.genuineThreat = false) : s.lawful today = false := by
  simp [Selection.lawful, ha, ht]

/-- Art. 16: the origin of a technical impossibility to use the router. -/
inductive Failure where
  /-- Art. 16(1): failure of the router. -/
  | router
  /-- Art. 16(2): failure of a Member State's systems (Art. 23). -/
  | memberState
  /-- Art. 16(3): failure of an air carrier's systems (Art. 24). -/
  | carrier
  deriving DecidableEq, Repr

/-- Art. 16(1) and (3): Art. 5(1) does not apply while a router or carrier failure prevents the
    transfer; a Member State failure (16(2)) does not suspend it (the router stores the data). -/
def art5_1Suspended : Option Failure → Bool
  | some .router | some .carrier => true
  | _ => false

/-- Art. 16(2): a Member State's failure leaves the carriers' duty to transfer intact. -/
theorem memberState_failure_no_suspension : art5_1Suspended (some .memberState) = false := rfl

/-- Art. 16(1) to (3), third subparagraphs: other means of transfer directly to the PIU only
    during a failure, in exceptional cases, at the PIU's request. -/
def otherMeansAllowed (f : Option Failure) (exceptionalNeed piuRequest : Bool) : Bool :=
  f.isSome && exceptionalNeed && piuRequest

/-- Art. 16(3), last subparagraph: only a carrier failure triggers the carrier's report to the
    national API supervision authority. -/
def carrierReportRequired (f : Option Failure) : Bool := f == some .carrier

/-! ## Logs and data protection (Arts. 17, 18) -/

/-- Art. 17(6): last day of the one-year retention of logs. -/
def logLastDay (created : Date) : Nat := (Reg1182_71.Period.years 1).lastDay created

/-- Art. 17(6): a log may be kept on `today`: within the year, or longer for a procedure under
    Art. 17(3) already begun at expiry and still needing it. -/
def logMayBeKept (created today : Date) (procedureBegun stillNeeded : Bool) : Bool :=
  decide (today.toDays ≤ logLastDay created) || (procedureBegun && stillNeeded)

/-- Art. 18: the actors processing API data. -/
inductive Actor where
  /-- Art. 18(1): air carriers. -/
  | airCarrier
  /-- Art. 18(2): the competent authorities designated by the Member States. -/
  | competentAuthority
  /-- Art. 18(3): eu-LISA. -/
  | euLisa
  deriving DecidableEq, Repr

/-- Art. 18: the data protection role. -/
inductive DpRole where
  /-- Art. 18(1): controller. -/
  | controller
  /-- Art. 18(2): joint controller. -/
  | jointController
  /-- Art. 18(3): processor. -/
  | processor
  deriving DecidableEq, Repr

/-- Art. 18(1) to (3): the role of each actor. -/
def dpRole : Actor → DpRole
  | .airCarrier => .controller
  | .competentAuthority => .jointController
  | .euLisa => .processor

/-- Art. 18(1) to (3): the applicable data protection instrument: Regulation 2016/679 for
    carriers, Directive 2016/680 (Art. 21) for the joint controllers, Regulation 2018/1725 for
    eu-LISA. -/
def dpRegime : Actor → EuLaw.GDPR.LawEnforcement.Regime
  | .airCarrier => .gdpr
  | .competentAuthority => .led
  | .euLisa => .unionInstitutions

/-- Art. 18(1) and (2): consistent with the regimes of carriers and authorities under Directive
    2016/681 (`EuLaw.CriminalProcedure.PNR.dataProtectionRegime`). -/
theorem dpRegime_consistent :
    dpRegime .airCarrier = EuLaw.CriminalProcedure.PNR.dataProtectionRegime .airCarrier false ∧
      dpRegime .competentAuthority =
        EuLaw.CriminalProcedure.PNR.dataProtectionRegime .piu false := by
  decide

/-! ## Penalties (Art. 38) -/

/-- Art. 38(4): the infringement. -/
inductive Infringement where
  /-- Art. 38(4), first sentence: recurrent failure to transfer API data under Art. 5(1). -/
  | recurrentTransferFailure
  /-- Art. 38(4), second sentence: any other obligation of the Regulation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 38(4): 2 % of global turnover, in basis points. -/
def capBp : Nat := 200

/-- Art. 38(4): the ceiling of the fine, in cents, from the global turnover of the preceding
    financial year (cents). -/
def fineCap (turnover : Nat) : Nat := turnover * capBp / 10000

/-- Art. 38(4): the fine respects the Union ceiling; only recurrent transfer failures have
    one (proportionality, Art. 38(1) and (3), is not modelled). -/
def fineWithinCap (i : Infringement) (turnover fine : Nat) : Bool :=
  match i with
  | .recurrentTransferFailure => decide (fine ≤ fineCap turnover)
  | .other => true

/-- Art. 38(4): the ceiling grows with turnover. -/
theorem fineCap_mono {a b : Nat} (h : a ≤ b) : fineCap a ≤ fineCap b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 38(4): the ceiling never exceeds the turnover. -/
theorem fineCap_le (t : Nat) : fineCap t ≤ t := by
  unfold fineCap capBp
  omega

/-- Art. 38(4): the 2 % ceiling does not apply to other infringements (a counterexample to a
    general cap). -/
theorem other_no_cap : fineWithinCap .other 100 50 = true ∧
    fineWithinCap .recurrentTransferFailure 100 50 = false := ⟨rfl, rfl⟩

/-- Art. 38(3)(a) to (f): circumstances the national API supervision authority takes into
    account. -/
inductive Circumstance where
  /-- Art. 38(3)(a): nature, gravity and duration. -/
  | natureGravityDuration
  /-- Art. 38(3)(b): degree of fault. -/
  | fault
  /-- Art. 38(3)(c): previous infringements. -/
  | previousInfringements
  /-- Art. 38(3)(d): cooperation. -/
  | cooperation
  /-- Art. 38(3)(e): size of the carrier (annual passengers). -/
  | size
  /-- Art. 38(3)(f): penalties already applied elsewhere for the same infringement. -/
  | penaltiesElsewhere
  deriving DecidableEq, Repr

/-- Art. 38(3): the six listed circumstances (a non-exhaustive list: "may include"). -/
def circumstances : List Circumstance :=
  [.natureGravityDuration, .fault, .previousInfringements, .cooperation, .size,
   .penaltiesElsewhere]

/-- Art. 38(3): six points (a) to (f). -/
theorem circumstances_length : circumstances.length = 6 := rfl

end EuLaw.Migration.AdvancePassengerInfo
