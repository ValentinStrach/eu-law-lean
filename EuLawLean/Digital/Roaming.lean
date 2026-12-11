import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Digital.OpenInternet

/-!
# Regulation (EU) 2022/612 on roaming on public mobile communications networks within the Union

Source: Regulation (EU) 2022/612 of the European Parliament and of the Council of 6 April 2022
(recast of Regulation (EU) No 531/2012), OJ L 115, 13.4.2022, p. 1,
ELI <http://data.europa.eu/eli/reg/2022/612/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022R0612>, text retrieved from
CELLAR on 11 December 2026.

## Version used and amendments checked

Version used: the original text `32022R0612`. CELLAR records no amending act and no corrigendum,
so Arts. 1 to 24 are in force as adopted. The Gigabit Infrastructure Act, Regulation (EU)
2024/1309, was read on CELLAR in this run: its amending article amends Regulation (EU) 2015/2120
only (intra-EU communications, modelled in `EuLaw.Digital.OpenInternet`); it cites Regulation
2022/612 only in a recital, to align the expiry of the intra-EU measures with the expiry of this
Regulation. It does not amend this Regulation. CELLAR links no judgment of the Court of Justice
to this Regulation; none is cited. Pending proposals were not checked against their text; none
is modelled.

Implementing acts: Art. 7(5) keeps Commission Implementing Regulation (EU) 2016/2286 in force
until a new implementing act applies. Its original text `32016R2286` was read on CELLAR in this
run (Arts. 1 to 5 and 12, 13); CELLAR records one amending act, Implementing Regulation (EU)
2019/296, which only corrects the Dutch, Greek and Portuguese versions of its Art. 4(2) and
leaves the English text unchanged. No later implementing act under Art. 7(1) was read. Its
references to Regulation No 531/2012 are read under Art. 23 through the correlation table of
Annex II (Art. 6b becomes Art. 5, 6c becomes 6, 6e becomes 8, 12 becomes 11).

## Corrections to the brief

* Expiry on 30 June 2032 is in Art. 24, third paragraph, not Art. 21 (Art. 21 is the review).
* Confirmed: voice and SMS wholesale caps fall in a single step on 1 January 2025 (EUR 0.022 to
  0.019 per minute, EUR 0.004 to 0.003 per SMS); the data cap falls every year: EUR 2.00 per GB,
  then 1.80 (2023), 1.55 (2024), 1.30 (2025), 1.10 (2026) and 1.00 (2027).
* The open data bundle rule is in Implementing Regulation 2016/2286, Art. 4(2): the customer may
  consume at least twice the volume obtained by dividing the domestic price of the bundle
  (excluding VAT, whole billing period) by the regulated maximum wholesale data charge (now
  Art. 11(1)); it is not "twice the domestic price per GB".
* The Gigabit Infrastructure Act does not amend this Regulation (see above).

## Units

Money is in mills (thousandths of a euro), because the voice and SMS caps are fractions of a
cent: EUR 0.022 = 22 mills, EUR 2.00 = 2000 mills, EUR 50 = 50000 mills. Wholesale voice
traffic is in billed seconds, SMS traffic in messages, wholesale data traffic in kilobytes,
retail data allowances in megabytes.

## Checked figures and rules

* Art. 1(1) and (2): scope (Union-wide roaming; transparency also for third countries and
  non-terrestrial networks on vessels and aircraft). Art. 1(4): caps in other currencies use the
  average of the ECB reference rates of 15 January, 15 February and 15 March, revised annually
  from 2023 and applicable from 15 May (`rateYear` reused from `OpenInternet`).
* Art. 2(2)(d), (e), (f): visited network in another Member State, Union-wide roaming; point (n):
  domestic retail price.
* Art. 3(1), (2): reasonable requests for wholesale access, refusal only on objective criteria,
  never on commercial considerations. Art. 3(4): the caps apply unless both parties explicitly
  agree otherwise. Art. 3(5): draft agreement at the latest one month after receipt of the
  request; access within three months of the conclusion of the agreement. Art. 3(6): unilateral
  termination only as a last resort and only upon prior authorisation of the NRA of the visited
  operator, decided within three months of the request; BEREC opinion within one month.
  Art. 3(7): response on components outside the reference offer within two months.
* Art. 4(1): no surcharge on the domestic retail price and no general charge for use abroad,
  subject to Arts. 5 and 6. Art. 4(2): no less advantageous quality where the same network
  generation is available. Art. 4(3): BEREC guidelines by 1 January 2023.
* Art. 5(1): fair use policy under the implementing acts; Art. 5(2): Art. 8 applies beyond it.
  Implementing Regulation 2016/2286, Art. 2(2)(c): open data bundle (unlimited, or domestic unit
  price below the wholesale data cap); Art. 4(2): at least twice the bundle price divided by the
  cap, without prejudice to the domestic volume; Art. 4(3): pre-paid plans, at least the remaining
  credit divided by the cap; Art. 4(4): indicators observed cumulatively over at least 4 months,
  prevailing domestic consumption or presence is proof of non-abusive use, other indicators only
  long inactivity and sequential use of several SIM cards; Art. 5(3), (4): alert first, then a
  period of at least 2 weeks before a surcharge.
* Art. 6(1): sustainability surcharge only where costs cannot be recovered from revenues, and
  only to the extent necessary. Art. 6(2): update every 12 months. Art. 6(4): authorisation
  within one month unless manifestly unfounded or insufficient information; then a final decision
  within a further two months.
* Art. 7(5): Implementing Regulation 2016/2286 continues to apply.
* Art. 8(1): beyond fair use, surcharges excluding VAT not above the wholesale caps (calls made,
  SMS sent, data) and the Union-wide mobile termination rate (calls received); no surcharge on
  SMS or voicemail received; per-second charging with an initial minimum of at most 30 seconds
  for calls made. Art. 8(2): alternative tariffs chosen deliberately; regulated tariff applied
  automatically; switch within one working day of receipt, free of charge; a switch may be delayed
  until the previous tariff has applied for a minimum period of at most two months. Art. 8(6):
  BEREC guidelines by 1 January 2023.
* Art. 9(1): EUR 0.022 per minute, EUR 0.019 from 1 January 2025 until 30 June 2032. Art. 9(3):
  revenue divided by minutes aggregated per second (initial minimum up to 30 seconds).
* Art. 10(1): EUR 0.004 per SMS, EUR 0.003 from 1 January 2025. Art. 10(4): no separate
  termination charge.
* Art. 11(1): EUR 2.00 per GB; 1.80 from 1 January 2023, 1.55 from 2024, 1.30 from 2025, 1.10
  from 2026 and 1.00 "by" 1 January 2027 until 30 June 2032. Art. 11(3): aggregated per kilobyte.
* Arts. 9(2), 10(2), 11(2): averages over 12 months or the shorter period left before the cap
  changes or before 30 June 2032.
* Art. 12: no wholesale charge for emergency communications or caller location.
* Art. 13(1): automatic pricing message on entering another Member State, unless opted out,
  including fair use and Art. 6 surcharges; value-added services message; extension (without the
  fair use and Art. 6 parts) to non-terrestrial networks and travel outside the Union.
  Art. 13(2): not for devices without SMS functionality. Art. 13(3) (notification when the fair
  use volume is consumed) was read but is not modelled.
* Art. 14(2): data pricing message, extended outside the Union by Art. 14(8). Art. 14(4): default
  limit close to but not above EUR 50 per monthly billing period excluding VAT, alert at 80 %,
  stop unless the customer responds, extra notification above EUR 100 for default-limit
  customers, removal or reinstatement within one working day. Art. 14(5): not for
  machine-to-machine devices. Art. 14(8): outside the Union, not where the visited operator does
  not allow real-time monitoring (an SMS says so instead).
* Art. 15: emergency message ('112', webpage on alternative means) every time the customer enters
  another Member State, with no opt-out; public warning application if reported in the Art. 16
  database.
* Art. 16: BEREC databases by 31 December 2022. Art. 21(1): reports by 30 June 2025 and
  30 June 2029; Art. 21(2): interim report by 30 June 2027. Art. 23: Regulation No 531/2012
  repealed, correlation table in Annex II.
* Art. 24: entry into force on 1 July 2022; value-added services and database information from
  1 June 2023; expiry on 30 June 2032.

## Assumptions

* Art. 8(1)(a) refers to "Articles 9(2), 10(1) and 11(1)"; the voice cap is in Art. 9(1), so
  the surcharge cap for calls made is read as the Art. 9(1) cap.
* Art. 11(1) "by 1 January 2027" is read as "from 1 January 2027".
* A gigabyte is 1000 megabytes and a megabyte 1000 kilobytes (the text gives no conversion).
* The surcharge for calls received is bounded by the Union-wide mobile termination rate set
  under Art. 75(1) of Directive 2018/1972; that delegated act was not read, so the rate is a
  parameter (`mtr`), in mills per minute.
* The prohibition of surcharges on SMS and voicemail received (Art. 8(1), third subparagraph) is
  read as general, so it also excludes an Art. 6 surcharge on them.
* Within the fair use volume, the only permitted surcharge is the one authorised under Art. 6
  (modelled as an amount per unit set by the NRA decision).
* For tariff plans that are not open data bundles, Implementing Regulation 2016/2286, Art. 3(2)
  (same conditions as domestically) is read as requiring the whole domestic data volume in
  roaming; Art. 4(2) applies only to open data bundles.
* Prevailing domestic consumption or presence (Implementing Regulation 2016/2286, Art. 4(4)) is
  conclusive: no alert may then be sent, even on the other indicators. "Prevailing" means
  strictly more domestic than roaming days (or consumption).
* Implementing Regulation 2016/2286, Art. 5(4): absent a change in the usage pattern within a
  period of at least 2 weeks, a surcharge may be applied "for any further use ... after the date
  of such alert". The two weeks are read as delaying only the day from which the provider may
  begin to apply the surcharge (`surchargeMayStart`); the use that may then be surcharged is any
  use after the date of the alert (`chargeableAfterAlert`). The two weeks and the periods in
  months of Arts. 3 and 6 are computed under Regulation 1182/71 (`periodEnd`).
* `optedOutPricing` stands for both the Art. 13(1) and the Art. 14(2) opt-outs, which are
  separate in the text; the customer is assumed to have exercised both or neither.
* The further two months of Art. 6(4), second sentence, run from the end of the first month.
* The automatic messages are required only when the customer is outside the home Member State;
  the value-added services message (Art. 13(1), third subparagraph) is not extended outside the
  Union, since the last subparagraph of Art. 13(1) does not list it.

Not modelled: Arts. 17 to 20 and 22 (supervision, disputes, penalties, committee,
notification), the content of the reference offer and BEREC guidelines, the sustainability
methodology of Implementing Regulation 2016/2286 (Arts. 6 to 11), Art. 13(3) to (6) and
Art. 14(1), (3), (6), (7).
-/

namespace EuLaw.Digital.Roaming

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 3(8), 4(3), 8(6), 16, 21, 24) -/

/-- Publication in the Official Journal (OJ L 115, 13.4.2022); Art. 24 fixes entry into force. -/
def published : Date := ⟨2022, 4, 13⟩

/-- Art. 24, first paragraph: entry into force on 1 July 2022. -/
def entryIntoForce : Date := ⟨2022, 7, 1⟩

/-- Art. 24, third paragraph: the Regulation expires on 30 June 2032 (last day it applies). -/
def expiry : Date := ⟨2032, 6, 30⟩

/-- Art. 24: the Regulation applies on day `d`. -/
def inForce (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d ≤ expiry)

/-- Art. 24, second paragraph: information on value-added services (Art. 13(1), third
subparagraph) and on alternative means of access to emergency services from the Art. 16
databases (Art. 15, second paragraph) from 1 June 2023. -/
def databaseInfoFrom : Date := ⟨2023, 6, 1⟩

/-- Art. 3(8): BEREC updates the wholesale access guidelines by 5 October 2022. -/
def berecWholesaleGuidelinesDue : Date := ⟨2022, 10, 5⟩

/-- Art. 16, first paragraph: BEREC establishes the two databases by 31 December 2022. -/
def berecDatabasesDue : Date := ⟨2022, 12, 31⟩

/-- Arts. 4(3) and 8(6): BEREC updates the retail guidelines by 1 January 2023. -/
def berecRetailGuidelinesDue : Date := ⟨2023, 1, 1⟩

/-- Art. 21(1), second subparagraph: first review report by 30 June 2025. -/
def firstReportDue : Date := ⟨2025, 6, 30⟩

/-- Art. 21(2), fifth subparagraph: interim report on BEREC data by 30 June 2027. -/
def interimReportDue : Date := ⟨2027, 6, 30⟩

/-- Art. 21(1), second subparagraph: second review report by 30 June 2029. -/
def secondReportDue : Date := ⟨2029, 6, 30⟩

/-- Arts. 3(8), 16, 21 and 24: the dates of the Regulation are in order. -/
theorem timeline_ordered :
    published < entryIntoForce ∧ entryIntoForce < berecWholesaleGuidelinesDue ∧
      berecWholesaleGuidelinesDue < berecDatabasesDue ∧
      berecDatabasesDue < berecRetailGuidelinesDue ∧ berecRetailGuidelinesDue < databaseInfoFrom ∧
      databaseInfoFrom < firstReportDue ∧ firstReportDue < interimReportDue ∧
      interimReportDue < secondReportDue ∧ secondReportDue < expiry := by decide

/-- Art. 1(4): the year whose ECB rates of 15 January, 15 February and 15 March set the caps in
other currencies on day `d` (revised annually from 2023, applicable from 15 May). The rule is the
same as in Regulation 2015/2120, Art. 5a(5), and is reused. -/
def rateYear (d : Date) : Nat := OpenInternet.rateYear d

/-- Art. 1(4): a cap given in mills, converted into thousandths of a non-euro currency unit,
from the average of the three ECB reference rates (1/10000 currency units per euro). -/
def capInCurrency (capMills r1 r2 r3 : Nat) : Nat :=
  OpenInternet.capInCurrency capMills (OpenInternet.averageRate r1 r2 r3)

/-! ## Arts. 1 and 2: scope -/

/-- Arts. 1(1), 1(2) and 2(2)(d) to (f): where the customer's device is used. -/
inductive Location where
  /-- In the Member State of the domestic provider (no roaming). -/
  | home
  /-- On a terrestrial network in another Member State: Union-wide roaming (Art. 2(2)(e)). -/
  | otherMemberState
  /-- Outside the Union: transparency only (Art. 1(2)). -/
  | thirdCountry
  /-- On a non-terrestrial network, e.g. on board vessels or aircraft (Art. 1(2)). -/
  | nonTerrestrial
  deriving DecidableEq, Repr

/-- Art. 2(2)(d) and (e): Union-wide roaming, the only regulated roaming situation. -/
def Location.isUnionWideRoaming : Location → Bool
  | .otherMemberState => true
  | _ => false

/-- Art. 1(2): roaming situations covered at least by the transparency rules. -/
def Location.isRoaming : Location → Bool
  | .home => false
  | _ => true

/-- Art. 2(2)(e) and Art. 1(2): Union-wide roaming is a roaming situation. -/
theorem isRoaming_of_unionWide {l : Location} (h : l.isUnionWideRoaming = true) :
    l.isRoaming = true := by
  cases l <;> simp_all [Location.isUnionWideRoaming, Location.isRoaming]

/-! ## Arts. 9 to 11: maximum wholesale charges -/

/-- Arts. 9 to 11: the three regulated wholesale services. -/
inductive WholesaleService where
  /-- Regulated roaming calls made (Art. 9). -/
  | voice
  /-- Regulated roaming SMS messages (Art. 10). -/
  | sms
  /-- Regulated data roaming services (Art. 11). -/
  | data
  deriving DecidableEq, Repr

/-- Art. 9(1): maximum average wholesale charge for calls in calendar year `y`, in mills per
minute (EUR 0.022, then EUR 0.019 from 1 January 2025). -/
def voiceCapYear (y : Nat) : Nat := if y ≤ 2024 then 22 else 19

/-- Art. 10(1): maximum average wholesale charge per SMS in calendar year `y`, in mills
(EUR 0.004, then EUR 0.003 from 1 January 2025). -/
def smsCapYear (y : Nat) : Nat := if y ≤ 2024 then 4 else 3

/-- Art. 11(1): maximum average wholesale charge for data in calendar year `y`, in mills per
gigabyte (EUR 2.00, 1.80, 1.55, 1.30, 1.10, then 1.00 from 2027). -/
def dataCapYear (y : Nat) : Nat :=
  if y ≤ 2022 then 2000
  else if y = 2023 then 1800
  else if y = 2024 then 1550
  else if y = 2025 then 1300
  else if y = 2026 then 1100
  else 1000

/-- Arts. 9(1), 10(1) and 11(1): the cap of a service in calendar year `y` (all changes take
effect on 1 January). -/
def capYear : WholesaleService → Nat → Nat
  | .voice => voiceCapYear
  | .sms => smsCapYear
  | .data => dataCapYear

/-- Arts. 9(1), 10(1), 11(1) and 24: the cap applicable on day `d`, or `none` outside the period
of application (1 July 2022 to 30 June 2032). -/
def wholesaleCap (s : WholesaleService) (d : Date) : Option Nat :=
  if inForce d then some (capYear s d.year) else none

/-- Arts. 9(1), 10(1), 11(1): the caps never rise from one year to a later one. -/
theorem capYear_antitone (s : WholesaleService) {a b : Nat} (h : a ≤ b) :
    capYear s b ≤ capYear s a := by
  cases s <;> simp only [capYear, voiceCapYear, smsCapYear, dataCapYear] <;>
    (repeat' split) <;> omega

/-- Arts. 9(1), 10(1), 11(1): the caps stay at their 2027 level until expiry. -/
theorem capYear_stable (s : WholesaleService) {y : Nat} (h : 2027 ≤ y) :
    capYear s y = capYear s 2027 := by
  cases s <;> simp only [capYear, voiceCapYear, smsCapYear, dataCapYear] <;>
    (repeat' split) <;> omega

/-- Art. 11(1): the data cap of 2027 is half that of 2022. -/
theorem dataCap_halved : 2 * capYear .data 2027 = capYear .data 2022 := by decide

/-- Arts. 9(1), 10(1), 11(1): every cap is positive. -/
theorem capYear_pos (s : WholesaleService) (y : Nat) : 0 < capYear s y := by
  cases s <;> simp only [capYear, voiceCapYear, smsCapYear, dataCapYear] <;>
    (repeat' split) <;> omega

/-- Helper for Arts. 9 to 11: on valid dates, a later day is in the same or a later year. -/
theorem year_le_of_le {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    a.year ≤ b.year := by
  have hk := Date.key_le_of_toDays_le ha hb h
  have h1 := daysInMonth_le a.year a.month
  have h2 := daysInMonth_le b.year b.month
  unfold Date.Valid at ha hb
  unfold Date.key at hk
  omega

/-- Arts. 9(1), 10(1), 11(1): on valid dates, the cap of a later day is not higher. -/
theorem capYear_date_antitone (s : WholesaleService) {a b : Date} (ha : a.Valid)
    (hb : b.Valid) (h : a ≤ b) : capYear s b.year ≤ capYear s a.year :=
  capYear_antitone s (year_le_of_le ha hb h)

/-- Arts. 9(3), 10(3), 11(3): number of traffic units per unit of the cap (seconds per minute,
one SMS, kilobytes per gigabyte). -/
def unitsPerCapUnit : WholesaleService → Nat
  | .voice => 60
  | .sms => 1
  | .data => 1000000

/-- Arts. 9(3), 10(3), 11(3): wholesale traffic between a pair of operators over an averaging
period. -/
structure WholesaleTraffic where
  /-- Total wholesale revenue received, in mills. -/
  revenue : Nat
  /-- Units: billed seconds (voice), messages (SMS), kilobytes (data). -/
  units : Nat
  deriving DecidableEq, Repr

/-- Arts. 9(3), 10(3), 11(3): the average charge (revenue divided by units) does not exceed the
cap, compared without division. -/
def averageWithinCap (s : WholesaleService) (cap : Nat) (t : WholesaleTraffic) : Bool :=
  decide (t.revenue * unitsPerCapUnit s ≤ cap * t.units)

/-- Arts. 3(4) and 9 to 11: compliance of an averaging period starting on `start`. The caps do
not bind outside the period of application or where both parties explicitly agreed that the
average charge is not subject to them (`explicitOptOut`). -/
def wholesaleCompliant (s : WholesaleService) (start : Date) (explicitOptOut : Bool)
    (t : WholesaleTraffic) : Bool :=
  match wholesaleCap s start with
  | none => true
  | some c => explicitOptOut || averageWithinCap s c t

/-- Art. 3(4): without an explicit agreement of both parties, a compliant average is within the
cap. -/
theorem compliant_within_cap {s : WholesaleService} {start : Date} {t : WholesaleTraffic}
    (hf : inForce start = true) (h : wholesaleCompliant s start false t = true) :
    averageWithinCap s (capYear s start.year) t = true := by
  simpa [wholesaleCompliant, wholesaleCap, hf] using h

/-- Art. 9(3): billed seconds of a call, aggregated per second with an initial minimum charging
period `minPeriod` (seconds). -/
def billedSeconds (minPeriod secs : Nat) : Nat := max secs minPeriod

/-- Arts. 8(1), fourth subparagraph, and 9(3): the initial minimum charging period does not
exceed 30 seconds. -/
def minimumPeriodAllowed (minPeriod : Nat) : Bool := decide (minPeriod ≤ 30)

/-- Arts. 8(1) and 9(3): with a permitted minimum, a call is billed at most 30 seconds above
its actual duration. -/
theorem billedSeconds_le {minPeriod : Nat} (h : minimumPeriodAllowed minPeriod = true)
    (secs : Nat) : billedSeconds minPeriod secs ≤ secs + 30 := by
  simp only [minimumPeriodAllowed, decide_eq_true_eq] at h
  simp only [billedSeconds]
  omega

/-- Arts. 9(2), 10(2), 11(2): the first day on which the cap applicable on `d` no longer applies
(the next 1 January on which it falls, or 1 July 2032 after expiry). -/
def capPeriodEnd (s : WholesaleService) (d : Date) : Date :=
  match s with
  | .data => if d.year < 2027 then ⟨d.year + 1, 1, 1⟩ else ⟨2032, 7, 1⟩
  | _ => if d.year < 2025 then ⟨2025, 1, 1⟩ else ⟨2032, 7, 1⟩

/-- Arts. 9(2), 10(2), 11(2): first day after an averaging period starting on `start`: twelve
months, or the shorter period left before the cap changes or the Regulation expires. -/
def averagingPeriodEnd (s : WholesaleService) (start : Date) : Date :=
  if start.addMonths 12 ≤ capPeriodEnd s start then start.addMonths 12 else capPeriodEnd s start

/-- Arts. 9(2), 10(2), 11(2): an averaging period never exceeds twelve months. -/
theorem averagingPeriodEnd_le (s : WholesaleService) (start : Date) :
    averagingPeriodEnd s start ≤ start.addMonths 12 := by
  unfold averagingPeriodEnd
  split
  · exact Nat.le_refl _
  · rename_i h
    show (capPeriodEnd s start).toDays ≤ (start.addMonths 12).toDays
    have h' : ¬ ((start.addMonths 12).toDays ≤ (capPeriodEnd s start).toDays) := h
    omega

/-- Arts. 9(2), 10(2), 11(2): an averaging period never runs past a change of cap. -/
theorem averagingPeriodEnd_le_capChange (s : WholesaleService) (start : Date) :
    averagingPeriodEnd s start ≤ capPeriodEnd s start := by
  unfold averagingPeriodEnd
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 10(4): no charge for terminating an SMS separate from the Art. 10(1) charge. -/
def smsTerminationChargeAllowed (charge : Nat) : Bool := charge == 0

/-- Art. 12: no wholesale charge for emergency communications or caller location. -/
def emergencyWholesaleChargeAllowed (charge : Nat) : Bool := charge == 0

/-! ## Art. 3: wholesale roaming access -/

/-- Art. 3(2): grounds on which a request for wholesale roaming access is refused. -/
inductive RefusalGround where
  /-- Technical feasibility (an objective criterion). -/
  | technicalFeasibility
  /-- Network integrity (an objective criterion). -/
  | networkIntegrity
  /-- Another objective criterion ("such as"). -/
  | otherObjective
  /-- Commercial considerations limiting competing roaming services. -/
  | commercial
  deriving DecidableEq, Repr

/-- Art. 3(2): refusal only on objective criteria, never on commercial considerations. -/
def RefusalGround.lawful : RefusalGround → Bool
  | .commercial => false
  | _ => true

/-- Art. 3(5): day number by which the draft wholesale roaming agreement is due (one month after
initial receipt of the request). -/
def draftAgreementDue (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 3(5): day number by which access must be granted (three months from the conclusion of
the agreement). -/
def accessDue (hol : List Date) (conclusion : Date) : Nat :=
  periodEnd hol conclusion (.months 3)

/-- Art. 3(7): day number by which a request on components outside the reference offer is
answered (two months from initial receipt). -/
def componentsResponseDue (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 2)

/-- Art. 3(6), sixth subparagraph: day number by which the NRA of the visited operator decides on
a request to authorise termination (three months of receipt). -/
def terminationDecisionDue (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 3(6), seventh subparagraph: day number by which BEREC adopts a requested opinion (one
month of receipt). -/
def berecOpinionDue (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 3(6), fourth and fifth subparagraphs: conditions for unilateral termination of a
wholesale roaming agreement for permanent roaming or anomalous or abusive use. -/
structure Termination where
  /-- Permanent roaming by a significant share of customers, or anomalous or abusive use,
  established on objective criteria. -/
  abuseEstablished : Bool
  /-- Less stringent measures have failed (last resort). -/
  lessStringentFailed : Bool
  /-- The home network operator has been informed. -/
  homeOperatorInformed : Bool
  /-- Prior authorisation of the visited operator's NRA. -/
  nraAuthorised : Bool
  deriving DecidableEq, Repr

/-- Art. 3(6), fourth and fifth subparagraphs: the termination is lawful. -/
def Termination.lawful (t : Termination) : Bool :=
  t.abuseEstablished && t.lessStringentFailed && t.homeOperatorInformed && t.nraAuthorised

/-- Art. 3(6), fifth subparagraph: no unilateral termination without prior NRA authorisation. -/
theorem termination_needs_nra (t : Termination) (h : t.nraAuthorised = false) :
    t.lawful = false := by
  simp [Termination.lawful, h]

/-! ## Arts. 4, 5 and 8: retail roaming charges -/

/-- Arts. 4(1) and 8(1): regulated retail roaming services. -/
inductive RetailService where
  /-- Regulated roaming call made. -/
  | callMade
  /-- Regulated roaming call received. -/
  | callReceived
  /-- Regulated roaming SMS message sent. -/
  | smsSent
  /-- Regulated roaming SMS message received. -/
  | smsReceived
  /-- Roaming voicemail message received. -/
  | voicemailReceived
  /-- Regulated data roaming service (charges per gigabyte here). -/
  | data
  deriving DecidableEq, Repr

/-- Art. 8(1), first to third subparagraphs: maximum surcharge excluding VAT beyond the fair use
limits on day `d` (per minute, SMS or gigabyte, in mills); `mtr` is the Union-wide mobile
termination rate set under Art. 75(1) of Directive 2018/1972. -/
def surchargeCap (mtr : Nat) (d : Date) : RetailService → Nat
  | .callMade => capYear .voice d.year
  | .smsSent => capYear .sms d.year
  | .data => capYear .data d.year
  | .callReceived => mtr
  | .smsReceived => 0
  | .voicemailReceived => 0

/-- Arts. 4, 5, 6 and 8: a retail charge for one unit of a regulated roaming service. -/
structure RetailCharge where
  /-- The service. -/
  service : RetailService
  /-- Day of consumption. -/
  date : Date
  /-- Domestic retail price per unit (Art. 2(2)(n)), mills excluding VAT. -/
  domesticPrice : Nat
  /-- Price charged per unit while roaming, mills excluding VAT. -/
  roamingPrice : Nat
  /-- Consumption beyond the limits of the fair use policy (Art. 5(2)). -/
  beyondFairUse : Bool
  /-- Surcharge per unit authorised by the NRA under Art. 6, if any. -/
  sustainabilitySurcharge : Option Nat
  /-- An alternative roaming tariff deliberately chosen by the customer (Art. 8(2)). -/
  alternativeTariff : Bool
  /-- General charge to enable the terminal equipment or service to be used abroad. -/
  generalCharge : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): the surcharge is the excess of the roaming price over the domestic price. -/
def RetailCharge.surcharge (c : RetailCharge) : Nat := c.roamingPrice - c.domesticPrice

/-- Art. 8(1), third subparagraph: services on which no surcharge may ever be applied. -/
def RetailService.neverSurcharged : RetailService → Bool
  | .smsReceived | .voicemailReceived => true
  | _ => false

/-- Arts. 4(1), 5(2), 6, 8(1) and 8(2): the charge complies with the Regulation. -/
def retailCompliant (mtr : Nat) (c : RetailCharge) : Bool :=
  if !inForce c.date || c.alternativeTariff then true
  else
    c.generalCharge == 0 &&
      (if c.service.neverSurcharged then c.surcharge == 0
       else if c.beyondFairUse then decide (c.surcharge ≤ surchargeCap mtr c.date c.service)
       else decide (c.surcharge ≤ c.sustainabilitySurcharge.getD 0))

/-- Art. 4(1) (roam like at home): within fair use and without an Art. 6 authorisation, a
compliant roaming price never exceeds the domestic price. -/
theorem roam_like_at_home {mtr : Nat} {c : RetailCharge} (hf : inForce c.date = true)
    (ha : c.alternativeTariff = false) (hb : c.beyondFairUse = false)
    (hs : c.sustainabilitySurcharge = none) (h : retailCompliant mtr c = true) :
    c.roamingPrice ≤ c.domesticPrice := by
  unfold retailCompliant at h
  simp only [hf, ha, hb, hs, Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte,
    Option.getD_none, Bool.and_eq_true, beq_iff_eq] at h
  unfold RetailCharge.surcharge at h
  split at h
  · simp only [beq_iff_eq] at h
    omega
  · simp only [decide_eq_true_eq] at h
    omega

/-- Art. 4(1): no compliant charge includes a general charge for use abroad. -/
theorem no_general_charge {mtr : Nat} {c : RetailCharge} (hf : inForce c.date = true)
    (ha : c.alternativeTariff = false) (h : retailCompliant mtr c = true) :
    c.generalCharge = 0 := by
  unfold retailCompliant at h
  simp only [hf, ha, Bool.not_true, Bool.or_false, Bool.false_eq_true, ↓reduceIte,
    Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 8(1)(a): beyond fair use, the surcharge on calls made, SMS sent and data does not
exceed the maximum wholesale charge. -/
theorem surcharge_le_wholesaleCap {mtr : Nat} {c : RetailCharge} (hf : inForce c.date = true)
    (ha : c.alternativeTariff = false) (hb : c.beyondFairUse = true)
    (s : WholesaleService)
    (hs : c.service = match s with | .voice => .callMade | .sms => .smsSent | .data => .data)
    (h : retailCompliant mtr c = true) :
    c.surcharge ≤ capYear s c.date.year := by
  unfold retailCompliant at h
  cases s <;> simp_all [RetailService.neverSurcharged, surchargeCap]

/-- Art. 8(1), third subparagraph: SMS and voicemail messages received are never surcharged. -/
theorem received_not_surcharged {mtr : Nat} {c : RetailCharge} (hf : inForce c.date = true)
    (ha : c.alternativeTariff = false) (hn : c.service.neverSurcharged = true)
    (h : retailCompliant mtr c = true) : c.surcharge = 0 := by
  unfold retailCompliant at h
  simp_all

/-- Art. 4(2): no less advantageous quality of service where the same network generation is
available on the visited network. -/
def qualityCompliant (sameGenerationAvailable roamingQualityLower : Bool) : Bool :=
  !(sameGenerationAvailable && roamingQualityLower)

/-! ## Art. 5: fair use (Implementing Regulation 2016/2286, Arts. 2 to 5) -/

/-- Implementing Regulation 2016/2286, Art. 2(2)(c): a domestic tariff plan. -/
structure TariffPlan where
  /-- Overall domestic retail price of the mobile services for the billing period, mills
  excluding VAT (Art. 4(2), second subparagraph, for bundles with other services). -/
  priceExVat : Nat
  /-- Domestic data volume in megabytes; `none` if unlimited. -/
  domesticDataMb : Option Nat
  deriving DecidableEq, Repr

/-- Implementing Regulation 2016/2286, Art. 2(2)(c), with Art. 11(1) of this Regulation:
an open data bundle is unlimited, or its domestic unit price (price divided by volume) is below
the wholesale data cap `cap` (mills per gigabyte). -/
def TariffPlan.isOpenDataBundle (cap : Nat) (p : TariffPlan) : Bool :=
  match p.domesticDataMb with
  | none => true
  | some v => decide (p.priceExVat * 1000 < cap * v)

/-- Implementing Regulation 2016/2286, Art. 4(2): the volume floor of an open data bundle is met
by `allowanceMb` (at least twice the price divided by the cap, compared without division). -/
def openBundleFloorMet (cap price allowanceMb : Nat) : Bool :=
  decide (2 * price * 1000 ≤ cap * allowanceMb)

/-- Implementing Regulation 2016/2286, Art. 4(2): the floor in megabytes, rounded up. -/
def openBundleFloorMb (cap price : Nat) : Nat := (2 * price * 1000 + cap - 1) / cap

/-- Art. 5(1) and Implementing Regulation 2016/2286, Arts. 3(2) and 4(2): the roaming data
allowance at domestic price of a plan complies (open data bundles: the floor, capped by the
domestic volume; other plans: the domestic volume). -/
def fairUseDataCompliant (cap : Nat) (p : TariffPlan) (allowanceMb : Nat) : Bool :=
  match p.domesticDataMb with
  | none => openBundleFloorMet cap p.priceExVat allowanceMb
  | some v =>
    if p.isOpenDataBundle cap then
      decide (v ≤ allowanceMb) || openBundleFloorMet cap p.priceExVat allowanceMb
    else decide (v ≤ allowanceMb)

/-- Implementing Regulation 2016/2286, Art. 4(2): an allowance meeting the floor under a lower
cap meets it under any higher cap, so the floor rises as the Art. 11(1) cap falls. -/
theorem floor_met_of_lower_cap {c₁ c₂ price allowance : Nat} (hc : c₁ ≤ c₂)
    (h : openBundleFloorMet c₁ price allowance = true) :
    openBundleFloorMet c₂ price allowance = true := by
  simp only [openBundleFloorMet, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_right _ hc)

/-- Implementing Regulation 2016/2286, Art. 4(2): a dearer bundle needs no less roaming data. -/
theorem floor_met_of_higher_price {cap p₁ p₂ allowance : Nat} (hp : p₁ ≤ p₂)
    (h : openBundleFloorMet cap p₂ allowance = true) :
    openBundleFloorMet cap p₁ allowance = true := by
  simp only [openBundleFloorMet, decide_eq_true_eq] at h ⊢
  have : 2 * p₁ * 1000 ≤ 2 * p₂ * 1000 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hp)
  exact Nat.le_trans this h

/-- Implementing Regulation 2016/2286, Art. 4(2): the rounded-up floor meets the floor. -/
theorem openBundleFloorMb_met (cap price : Nat) (hc : 0 < cap) :
    openBundleFloorMet cap price (openBundleFloorMb cap price) = true := by
  unfold openBundleFloorMet openBundleFloorMb
  apply decide_eq_true
  have h := Nat.div_add_mod (2 * price * 1000 + cap - 1) cap
  have h2 := Nat.mod_lt (2 * price * 1000 + cap - 1) hc
  omega

/-- Implementing Regulation 2016/2286, Art. 4(3): pre-paid plans may limit roaming data to at
least the remaining credit (mills excluding VAT) divided by the cap. -/
def prepaidFloorMet (cap credit allowanceMb : Nat) : Bool :=
  decide (credit * 1000 ≤ cap * allowanceMb)

/-- Implementing Regulation 2016/2286, Art. 4(4): indicators observed for one customer. -/
structure Observation where
  /-- Length of the observation period, in months. -/
  months : Nat
  /-- Days of domestic presence (any day logged on to the domestic network counts). -/
  domesticDays : Nat
  /-- Days of presence in other Member States. -/
  roamingDays : Nat
  /-- Domestic consumption of the service named in the contract. -/
  domesticUse : Nat
  /-- Roaming consumption of that service in the Union. -/
  roamingUse : Nat
  deriving DecidableEq, Repr

/-- Implementing Regulation 2016/2286, Art. 4(4), fifth subparagraph: prevailing domestic
presence or consumption is proof of non-abusive use. -/
def Observation.prevailingDomestic (o : Observation) : Bool :=
  decide (o.roamingDays < o.domesticDays) || decide (o.roamingUse < o.domesticUse)

/-- Implementing Regulation 2016/2286, Arts. 4(4) and 5(3): the provider may alert the customer
of a risk of abusive use: presence and consumption observed over at least 4 months, or one of
the other indicators (`otherIndicator`: long inactivity of the SIM card with use mostly while
roaming, or sequential use of several SIM cards), and no prevailing domestic presence or
consumption. -/
def mayAlert (o : Observation) (otherIndicator : Bool) : Bool :=
  !o.prevailingDomestic && (decide (4 ≤ o.months) || otherIndicator)

/-- Implementing Regulation 2016/2286, Art. 4(4): prevailing domestic presence excludes any
alert. -/
theorem no_alert_if_domestic (o : Observation) (b : Bool) (h : o.prevailingDomestic = true) :
    mayAlert o b = false := by
  simp [mayAlert, h]

/-- Implementing Regulation 2016/2286, Art. 5(4): first day (day number) from which the provider
may begin to apply a surcharge after an alert, if the usage pattern has not changed: the day
after a period of two weeks, computed under Regulation 1182/71 (see the Assumptions). -/
def surchargeMayStart (hol : List Date) (alert : Date) : Nat :=
  periodEnd hol alert (.weeks 2) + 1

/-- Implementing Regulation 2016/2286, Art. 5(4): the surcharge may then cover use "after the
date of such alert". -/
def chargeableAfterAlert (alert use : Date) : Bool := decide (alert < use)

/-- Implementing Regulation 2016/2286, Art. 5(4): on our reading, the provider cannot begin to
apply the surcharge within 14 days of the alert. -/
theorem surchargeMayStart_after (hol : List Date) (alert : Date) :
    alert.toDays + 15 ≤ surchargeMayStart hol alert := by
  have := lastDay_le_periodEnd hol alert (.weeks 2)
  simp only [Period.lastDay] at this
  unfold surchargeMayStart
  omega

/-! ## Art. 6: sustainability mechanism -/

/-- Art. 6(1): the figures of an application for a sustainability surcharge (mills). -/
structure SustainabilityCase where
  /-- Overall actual and projected costs of providing regulated roaming services. -/
  costs : Nat
  /-- Overall actual and projected revenues from those services. -/
  revenues : Nat
  /-- Revenue the requested surcharge would raise. -/
  surchargeRevenue : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1) and (3): the provider cannot recover its costs, and the surcharge raises no more
than is necessary to recover them. -/
def SustainabilityCase.authorisable (c : SustainabilityCase) : Bool :=
  decide (c.revenues < c.costs) && decide (c.surchargeRevenue ≤ c.costs - c.revenues)

/-- Art. 6(1): no surcharge where revenues cover costs. -/
theorem not_authorisable_if_recovered (c : SustainabilityCase) (h : c.costs ≤ c.revenues) :
    c.authorisable = false := by
  simp only [SustainabilityCase.authorisable, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  omega

/-- Art. 6(4), first sentence: day number by which the NRA must authorise the surcharge (one
month of receipt of the application). -/
def authorisationDue (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 6(4), second sentence: day number of the final decision where the application is
manifestly unfounded or incomplete (a further two months). -/
def finalDecisionDue (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol (Date.ofDays (authorisationDue hol receipt)) (.months 2)

/-- Art. 6(4): the NRA's decision on day `decision` (day number) is within time. -/
def decisionInTime (hol : List Date) (receipt : Date) (manifestlyUnfoundedOrIncomplete : Bool)
    (decision : Nat) : Bool :=
  if manifestlyUnfoundedOrIncomplete then decide (decision ≤ finalDecisionDue hol receipt)
  else decide (decision ≤ authorisationDue hol receipt)

/-- Art. 6(4): the final decision comes no earlier than the one-month deadline. -/
theorem authorisationDue_le_final (hol : List Date) (receipt : Date) :
    authorisationDue hol receipt ≤ finalDecisionDue hol receipt := by
  unfold finalDecisionDue
  have hv := Date.ofDays_spec (authorisationDue hol receipt)
  have h1 := Date.toDays_le_addMonths hv.1 2
  have h2 := lastDay_le_periodEnd hol (Date.ofDays (authorisationDue hol receipt)) (.months 2)
  simp only [Period.lastDay] at h2
  omega

/-- Art. 6(4): a decision in time for an ordinary application is in time in any case. -/
theorem decisionInTime_mono (hol : List Date) (receipt : Date) (n : Nat)
    (h : decisionInTime hol receipt false n = true) (b : Bool) :
    decisionInTime hol receipt b n = true := by
  have := authorisationDue_le_final hol receipt
  cases b <;> simp_all [decisionInTime] <;> omega

/-- Art. 6(2): the next annual update of the information is due 12 months after the last. -/
def nextUpdateDue (lastSubmission : Date) : Date := lastSubmission.addMonths 12

/-! ## Art. 8(2): alternative tariffs and switching -/

/-- Art. 8(2), third subparagraph: day number by which a switch to or from the regulated tariff
is made (within one working day of receipt). -/
def switchDue (hol : List Date) (receipt : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol receipt.toDays 1

/-- Art. 8(2), third subparagraph: a provider may delay the switch until the previous tariff has
applied for a minimum period of at most two months. -/
def minimumPeriodOk (months : Nat) : Bool := decide (months ≤ 2)

/-- Art. 8(2), third subparagraph: the latest day for the switch, taking a permitted minimum
period (`minMonths`, from `previousStart`) into account. -/
def switchDueWithMinimum (hol : List Date) (receipt previousStart : Date) (minMonths : Nat) :
    Nat :=
  max (switchDue hol receipt) (previousStart.addMonths minMonths).toDays

/-- Art. 8(2), third subparagraph: the switch is due after the day of receipt. -/
theorem receipt_lt_switchDue (hol : List Date) (receipt : Date) :
    receipt.toDays < switchDue hol receipt := by
  show receipt.toDays < nextWorkingDay hol (receipt.toDays + 1)
  have := le_nextWorkingDay hol (receipt.toDays + 1)
  omega

/-- Art. 8(2): a switch made on `done` complies (in time, free of charge, no conditions on
elements other than roaming). -/
def switchCompliant (hol : List Date) (receipt done : Date) (fee : Nat)
    (otherConditions : Bool) : Bool :=
  decide (done.toDays ≤ switchDue hol receipt) && fee == 0 && !otherConditions

/-! ## Arts. 13 to 15: transparency, bill shock and emergency information -/

/-- Arts. 13(1), 14(2) and 15: the customer enters a country or connects to a network. -/
structure Entry where
  /-- Where the customer is. -/
  location : Location
  /-- Day of entry. -/
  date : Date
  /-- The customer opted out of the automatic pricing message (Art. 13(1), fifth subparagraph,
  and Art. 14(2)). -/
  optedOutPricing : Bool
  /-- The customer opted out of the value-added services message (Art. 13(1), third
  subparagraph). -/
  optedOutVas : Bool
  /-- The device supports SMS (Art. 13(2), last sentence). -/
  smsCapable : Bool
  /-- A machine-to-machine device (Art. 14(5)). -/
  m2m : Bool
  /-- The visited Member State reported a public warning application in the Art. 16(b)
  database. -/
  publicWarningApp : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1), first subparagraph, and last subparagraph: automatic pricing message for calls
and SMS, also outside the Union and on non-terrestrial networks; not for devices without SMS
(Art. 13(2)). -/
def pricingMessageRequired (e : Entry) : Bool :=
  e.location.isRoaming && !e.optedOutPricing && e.smsCapable

/-- Art. 13(1), second subparagraph, points (a) and (b), and last subparagraph: the message
covers the fair use policy and Art. 6 surcharges only within the Union. -/
def pricingMessageCoversFairUse (e : Entry) : Bool :=
  pricingMessageRequired e && e.location.isUnionWideRoaming

/-- Art. 13(1), third subparagraph: message on value-added services in another Member State. -/
def vasMessageRequired (e : Entry) : Bool :=
  e.location.isUnionWideRoaming && !e.optedOutVas && e.smsCapable

/-- Arts. 13(1), third subparagraph, and 24, second paragraph: the message includes the
database information on numbering ranges only from 1 June 2023. -/
def vasDatabaseInfoRequired (e : Entry) : Bool :=
  vasMessageRequired e && decide (databaseInfoFrom ≤ e.date)

/-- Art. 14(2) and (8): automatic data pricing message when the customer first initiates data
roaming, unless opted out; not for machine-to-machine devices (Art. 14(5)). -/
def dataMessageRequired (e : Entry) : Bool :=
  e.location.isRoaming && !e.optedOutPricing && !e.m2m

/-- Art. 15, second paragraph: the emergency message ('112') each time the customer enters
another Member State; there is no opt-out. -/
def emergencyMessageRequired (e : Entry) : Bool := e.location.isUnionWideRoaming

/-- Arts. 15, second paragraph, and 24, second paragraph: the webpage on alternative means of
access drawn from the Art. 16 database is required from 1 June 2023. -/
def alternativeMeansInfoRequired (e : Entry) : Bool :=
  emergencyMessageRequired e && decide (databaseInfoFrom ≤ e.date)

/-- Art. 15, third paragraph: the message mentions public warnings where the visited Member
State reported a public warning application in the database. -/
def publicWarningInfoRequired (e : Entry) : Bool :=
  emergencyMessageRequired e && e.publicWarningApp

/-- Art. 15: opting out of pricing messages does not remove the emergency message. -/
theorem emergency_despite_optout (e : Entry) (h : e.location = .otherMemberState) :
    emergencyMessageRequired e = true := by
  simp [emergencyMessageRequired, h, Location.isUnionWideRoaming]

/-- Art. 13(1), last subparagraph: outside the Union the message omits fair use information. -/
theorem no_fairUse_outside_union (e : Entry) (h : e.location = .thirdCountry) :
    pricingMessageCoversFairUse e = false := by
  simp [pricingMessageCoversFairUse, h, Location.isUnionWideRoaming]

/-- Art. 14(4), second subparagraph: the default financial limit (mills, excluding VAT, per
monthly billing period) does not exceed EUR 50. -/
def defaultLimitMax : Nat := 50000

/-- Art. 14(4), seventh subparagraph: threshold of EUR 100 for the additional notification. -/
def additionalNotificationThreshold : Nat := 100000

/-- Art. 14(4), second and third subparagraphs: a default limit is admissible. -/
def defaultLimitOk (limit : Nat) : Bool := decide (limit ≤ defaultLimitMax)

/-- Art. 14(4), sixth subparagraph: notification when 80 % of the limit is reached. -/
def eightyPercentAlert (limit spent : Nat) : Bool := decide (limit * 80 ≤ spent * 100)

/-- Art. 14(4), seventh subparagraph: the next unit (`nextUnit`, mills) would exceed the limit;
without the customer's response the provider must stop providing and charging data roaming. -/
def mustStop (limit spent nextUnit : Nat) (customerResponded : Bool) : Bool :=
  decide (limit < spent + nextUnit) && !customerResponded

/-- Art. 14(4), seventh subparagraph: additional notification for a default-limit customer who
consumes more than EUR 100 in a monthly billing period. -/
def additionalNotification (onDefaultLimit : Bool) (spent : Nat) : Bool :=
  onDefaultLimit && decide (additionalNotificationThreshold < spent)

/-- Art. 14(4), (5) and (8): the cut-off facility applies (not opted out, not a
machine-to-machine device; outside the Union only with real-time monitoring). -/
def facilityApplies (loc : Location) (optedOut m2m realTimeMonitoring : Bool) : Bool :=
  !optedOut && !m2m &&
    match loc with
    | .home => false
    | .otherMemberState | .nonTerrestrial => true
    | .thirdCountry => realTimeMonitoring

/-- Art. 14(8), third subparagraph: SMS informing the customer that the facility is unavailable
in a third country without real-time monitoring. -/
def unavailabilitySmsRequired (loc : Location) (realTimeMonitoring : Bool) : Bool :=
  loc == .thirdCountry && !realTimeMonitoring

/-- Art. 14(4): when the service must be stopped, the 80 % alert was due (for a positive
limit and a unit of cost at most the limit). -/
theorem alert_before_stop {limit spent nextUnit : Nat} {r : Bool}
    (h : mustStop limit spent nextUnit r = true) (hu : nextUnit * 5 ≤ limit) :
    eightyPercentAlert limit spent = true := by
  simp only [mustStop, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [eightyPercentAlert, decide_eq_true_eq]
  omega

/-- Art. 14(4), last subparagraph: day number by which a limit is removed or reinstated (within
one working day of receipt). -/
def limitChangeDue (hol : List Date) (receipt : Date) : Nat := switchDue hol receipt

/-! ## Art. 23: repeal and correlation -/

/-- Art. 23 and Annex II: a selection of the correlation table (provisions of Regulation
No 531/2012 on fair use, sustainability, surcharges and wholesale caps, and their counterparts in
this Regulation). -/
def correlation531 : String → Option String
  | "6b" => some "5"
  | "6c" => some "6"
  | "6d" => some "7"
  | "6e" => some "8"
  | "7" => some "9"
  | "9" => some "10"
  | "12" => some "11"
  | _ => none

end EuLaw.Digital.Roaming
