import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.Markets
import EuLawLean.Finance.MiFID

/-!
# MiFIR, Regulation (EU) No 600/2014 (partial)

Regulation (EU) No 600/2014 of the European Parliament and of the Council of 15 May 2014 on
markets in financial instruments and amending Regulation (EU) No 648/2012, OJ L 173, 12.6.2014,
p. 84, ELI http://data.europa.eu/eli/reg/2014/600/oj.

## Version used

Consolidated version 02014R0600-20251123 (CELLAR). Its list of amending acts: M1 2016/1033,
M2 2019/2033, M3 2019/2175, M4 2021/23, M5 2022/858, M6 2022/2554, M7 2023/2869, M8 2024/791 (the
MiFIR review: consolidated tape, single volume cap, share and derivative trading obligations, ban
on payment for order flow), M9 2024/2809 (Listing Act) and M10 Commission Delegated Regulation
(EU) 2025/1156 (OJ 3.11.2025), which no provision of the consolidated text is marked as amending
and whose content was not read. CELLAR records no amending act later than the consolidated
version, so the text consolidated on 23 November 2025 is the text applicable on 11 December 2026.

Regulation (EU) 2024/791 was read on CELLAR in this run (32024R0791). It was published in OJ L
on 8 March 2024 and enters into force on the twentieth day following publication (its Art. 2),
that is on 28 March 2024, with no deferred date of application. It replaced Art. 5(1) and (4),
deleted Art. 5(2), (3), (5) and (6), replaced Art. 5(7) to (9), added Art. 5(10), replaced
Art. 23(1), amended Art. 28 (new introductory wording of paragraph 1 and new paragraph 2a),
replaced Art. 31(1), inserted Arts. 32a and 39a and deleted Arts. 18 and 19 (hence the numbering
gap). The consolidated text marks Arts. 22a, 27da and 27h as coming from 2024/791 (M8); the
authorisation rules for data reporting services providers (Arts. 27b to 27e) come from
Regulation (EU) 2019/2175 (M3), Art. 27d being amended by 2024/791. The former Art. 5 and
Art. 23(1) were read in the original text (32014R0600) for the transition.

## Checked figures and rules

* Art. 4(1): the equity waivers: (a) reference price, (b)(i) negotiated transactions within the
  volume-weighted spread, (b)(ii) negotiated transactions in illiquid instruments, (b)(iii)
  negotiated transactions subject to conditions other than the market price, (c) large in
  scale, (d) order management facility.
* Art. 4(2): the reference price is the midpoint of the reference venue, otherwise the opening
  or closing price, which orders may reference only outside the continuous trading phase.
* Art. 4(4): notification of an intended waiver not less than four months before it is to take
  effect; ESMA non-binding opinion within two months following receipt.
* Art. 5(1) (as replaced by 2024/791): trading venues suspend their use of the reference price
  waiver where Union trading in the instrument under that waiver exceeds 7 % of total Union
  trading; decision within two working days of the ESMA publication, for three months.
* Art. 5(4): ESMA publishes within seven working days of the end of March, June, September and
  December the 12-month volumes and percentages.
* Art. 5(8): the monitoring and publication period starts on 29 September 2025.
* Art. 5(10): ESMA reports on the threshold by 29 September 2027 and every year thereafter; the
  Commission may adjust the threshold by delegated act (the cap is a parameter `capBp`).
* Former Art. 5(1) to (3) (original text): double volume cap on the waivers of Art. 4(1)(a) and
  (b)(i): 4 % per venue and 8 % Union-wide of Union trading over 12 months; suspension by the
  competent authorities within two working days, for six months. Recital 6 of 2024/791 confirms
  the 4 % and 8 % thresholds and both waivers.
* Art. 23(1) (as replaced): shares with an EEA ISIN traded on a trading venue must be traded on
  a regulated market, an MTF, a systematic internaliser or an equivalent third-country venue,
  unless (a) traded on a third-country venue in the local or a non-EEA currency, or (b) between
  eligible or professional counterparties without contributing to price discovery. Former
  Art. 23(1): shares admitted to trading on a regulated market or traded on a trading venue;
  exceptions for non-systematic, ad hoc, irregular and infrequent trades and for (b).
* Art. 23(2): an internal multilateral matching system must be authorised as an MTF.
* Art. 26(1): transaction reports no later than the close of the following working day;
  Art. 26(2): instruments in scope; Art. 26(7): responsibility of the firm, the ARM or the
  trading venue.
* Art. 28(1): counterparties subject to the EMIR clearing obligation trade derivatives of a
  class declared subject to the trading obligation (Art. 32, register of Art. 34) only on
  regulated markets, MTFs, OTFs or equivalent third-country venues (Art. 28(4)); Art. 28(2a):
  no trading obligation for transactions exempt from or not subject to the clearing
  obligation; Art. 31(1): post-trade risk reduction services; Art. 32a(3): a suspension for a
  financial counterparty also relieves its counterparty.
* Art. 22a(2) and (3): SME growth market operators and market operators with 1 % or less of
  Union share trading need not transmit data to the CTP, unless part of a group with a member
  above 1 % and accounting for 85 % or less of trading in the shares they first admitted;
  opting in: transmission within 30 working days of the notification.
* Art. 27da: one CTP per asset class (bonds; shares and ETFs; OTC derivatives) for five years;
  first bonds selection by 29 December 2024, shares and ETFs within six months of it, OTC
  derivatives within three months of the delegated act of Art. 27(5) and no earlier than six
  months after the shares selection; decision within six months of initiation; new procedure
  within six months of a failure; data to consolidate per asset class (Art. 27da(2)(c)).
* Art. 27d(2), (3) and Art. 27db(2), (3): completeness within 20 working days; decision within
  six months (APA, ARM) or three months (CTP) of a complete application; notification within
  five working days of adoption. Art. 27db(6): withdrawal of a CTP takes effect only once a new
  CTP is selected and authorised. Art. 27e(1)(a): authorisation unused for 12 months or no
  services for six months.
* Art. 27h(1)(b): free access for retail investors, academics, civil society organisations and
  competent authorities; Art. 27h(5) to (8): revenue redistribution, mandatory for shares and
  ETFs, by relevant trading volume times the weighting of each criterion, cumulatively, with
  weight (a) > weight (b) > weight (c).
* Art. 39a: ban on payment for order flow for orders of retail clients and of professional
  clients on request (Annex II, Section II, MiFID II); rebates exclusively benefiting the client
  allowed; Member State exemption until 30 June 2026, for firms established before 28 March
  2024, if notified to ESMA by 29 September 2024, for clients domiciled in that Member State.
* Arts. 40 and 41: ESMA (financial instruments) and EBA (structured deposits) temporary
  intervention, cumulative conditions, review at least every six months, annual renewal after
  at least two consecutive renewals; Art. 40(7): ESMA action prevails over previous action of a
  competent authority.
* Art. 42: national product intervention, conditions (a) to (f), notification not less than
  one month before effect; urgent provisional action with at least 24 hours' notice, for at
  most three months; revocation when the conditions no longer apply.
* Art. 55: entry into force on the twentieth day following publication (2 July 2014),
  application from 3 January 2018; the empowerments listed in the third paragraph apply from
  entry into force; Art. 37(1) to (3) from 3 January 2020.

## Assumptions

* Transition of the volume cap: the double cap is modelled from 3 January 2018 until 27 March
  2024. From 28 March 2024 the new Art. 5(1) is in force, but Art. 5(8) starts the monitoring
  period on 29 September 2025 and suspensions must rest on ESMA data published under Art. 5(4);
  the model therefore treats 28 March 2024 to 28 September 2025 as an interim phase without any
  suspension. A competing reading, which Art. 54(3) (delegated acts applicable before 28 March
  2024 continue to apply until the new ones apply) may support, is that ESMA data under the old
  methodology still fed suspensions in that phase; it is not modelled. The text does not say
  whether suspensions decided before 28 March 2024 continue; they are not modelled.
* The former Art. 5 and the former Art. 23(1) were read in the original 2014 text only.
  Amendments between 2016 and 2023 were not read for them; the 4 % and 8 % thresholds and the
  waivers covered are confirmed by recital 6 of 2024/791, and the removal of the ad hoc
  exception of Art. 23(1) by another recital of 2024/791; the six-month suspension rests on the
  original text only.
* "Exceeds" in Art. 5(1) is strict: exactly 7 % does not trigger a suspension. Percentages are
  compared by exact cross-multiplication in basis points.
* Art. 26(2): the exception for OTC derivatives other than those of Art. 8a(2) is read as
  qualifying point (a) only, as written; points (b) and (c) apply irrespective of the venue.
* Art. 26(1): "the close of the following working day" is the first working day after the day
  of execution, for a calendar of holidays given as a list.
* Art. 27da(1): "within six months of" and "within three months of" are read as windows that
  start on the reference date.
* Art. 39a(1): "professional clients as referred to in Section II of Annex II" to MiFID II are
  read as the clients treated as professionals on request; per se professionals (Section I)
  are outside the ban unless they opted down to retail. "Until 30 June 2026" in Art. 39a(2) is
  inclusive.
* Art. 40(7) settles only an ESMA measure against previous national action; for a national
  measure adopted after the ESMA measure, both are listed as applicable.
* Arts. 40(5), 41(5) and 42(5): an action on the day the measure takes effect (Arts. 40, 41) or
  the notice is published (Art. 42) is treated as taken after it.
* Qualitative conditions (significant investor protection concern, proportionality, adequate
  consultation, contribution to price discovery) are Boolean inputs.

Pending proposals were not checked against their text; none is modelled.

Not modelled: definitions (Art. 2), the rest of pre- and post-trade transparency (Arts. 3, 6 to
17a, 20 to 21a), data quality and clock synchronisation (Arts. 22b, 22c), reference data
(Art. 27), clearing access (Arts. 29, 30, 35 to 38), the details of the trading obligation
procedure (Arts. 32 to 34), ESMA supervision of data reporting services providers (Arts. 38a to
38o), position management (Arts. 43 to 45), third-country firms (Arts. 46 to 49), delegated
acts and final provisions (Arts. 50 to 54b).
-/

namespace EuLaw.Finance.MiFIR

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 55; Regulation (EU) 2024/791, Art. 2) -/

/-- Art. 55: publication of the Regulation in the Official Journal (OJ L 173, 12.6.2014). -/
def published : Date := ⟨2014, 6, 12⟩

/-- Art. 55, first paragraph: entry into force on 2 July 2014. -/
def inForce : Date := ⟨2014, 7, 2⟩

/-- Art. 55, first paragraph: the twentieth day following publication is 2 July 2014. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 55, second paragraph: the Regulation applies from 3 January 2018. -/
def applicationDate : Date := ⟨2018, 1, 3⟩

/-- Art. 55, third paragraph: the empowerments it lists apply immediately following entry into
    force. -/
def empowermentsApplyFrom : Date := inForce

/-- Art. 55, fourth paragraph: Art. 37(1), (2) and (3) apply from 3 January 2020. -/
def art37ApplicationDate : Date := ⟨2020, 1, 3⟩

/-- Art. 55: the listed empowerments apply before the general application date, and
    Art. 37(1) to (3) after it. -/
theorem application_dates_ordered :
    empowermentsApplyFrom < applicationDate ∧ applicationDate < art37ApplicationDate := by
  decide

/-- Regulation (EU) 2024/791 (amending Arts. 5, 23, 28 and others): published on 8 March 2024. -/
def review2024Published : Date := ⟨2024, 3, 8⟩

/-- Regulation (EU) 2024/791, Art. 2: entry into force on 28 March 2024 (the date also used in
    Arts. 39a(2) and 54(3)). -/
def review2024InForce : Date := ⟨2024, 3, 28⟩

/-- Regulation (EU) 2024/791, Art. 2: the twentieth day following 8 March 2024 is 28 March. -/
theorem review2024InForce_eq :
    Institutions.OfficialJournal.entryIntoForce review2024Published none = review2024InForce := by
  decide

/-- Art. 5(8): the monitoring period of the single volume cap starts on 29 September 2025. -/
def singleCapMonitoringStart : Date := ⟨2025, 9, 29⟩

/-! ## Pre-trade transparency waivers (Art. 4) -/

/-- Art. 4(1): the pre-trade transparency waivers for equity instruments. -/
inductive Waiver where
  /-- Art. 4(1)(a): reference price waiver. -/
  | referencePrice
  /-- Art. 4(1)(b)(i): negotiated transactions within the current volume-weighted spread. -/
  | negotiatedSpread
  /-- Art. 4(1)(b)(ii): negotiated transactions in an illiquid instrument. -/
  | negotiatedIlliquid
  /-- Art. 4(1)(b)(iii): negotiated transactions subject to conditions other than the market
      price. -/
  | negotiatedOtherConditions
  /-- Art. 4(1)(c): orders large in scale. -/
  | largeInScale
  /-- Art. 4(1)(d): orders held in an order management facility. -/
  | orderManagementFacility
  deriving DecidableEq, Repr

/-- Art. 4(2): the reference price for the waiver of Art. 4(1)(a): the midpoint of the
    reference venue, otherwise the opening or closing price, which may be referenced only
    outside the continuous trading phase. -/
def referencePrice (midpoint : Option Nat) (openOrClose : Nat) (continuousPhase : Bool) :
    Option Nat :=
  match midpoint with
  | some m => some m
  | none => if continuousPhase then none else some openOrClose

/-- Art. 4(2), last subparagraph: during continuous trading only the midpoint can be used. -/
theorem referencePrice_continuous (o : Nat) (mid : Option Nat) :
    referencePrice mid o true = mid := by
  cases mid <;> rfl

/-- Art. 4(4): the intended waiver is notified not less than four months before it is to take
    effect. -/
def waiverNotifiedInTime (notified effect : Date) : Bool := decide (notified.addMonths 4 ≤ effect)

/-- Art. 4(4): ESMA issues its non-binding opinion within two months following receipt of the
    notification (period computed under Regulation 1182/71). -/
def esmaOpinionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 2)

/-! ## Volume cap (Art. 5) and its transition -/

/-- Art. 5 and Art. 55: the volume cap regime applicable on a date. -/
inductive CapRegime where
  /-- Art. 55: before 3 January 2018 the Regulation did not apply. -/
  | notApplicable
  /-- Former Art. 5(1) to (3): the double volume cap (4 % per venue, 8 % Union-wide). -/
  | doubleCap
  /-- Art. 5(1) and (8): new text in force, no ESMA data yet (see Assumptions). -/
  | interim
  /-- Art. 5(1): the single volume cap of 7 % on the reference price waiver. -/
  | singleCap
  deriving DecidableEq, Repr

/-- Art. 5(1) and (8), Art. 55, Regulation (EU) 2024/791 Art. 2: the regime by date. -/
def capRegime (d : Date) : CapRegime :=
  if d < applicationDate then .notApplicable
  else if d < review2024InForce then .doubleCap
  else if d < singleCapMonitoringStart then .interim
  else .singleCap

/-- Former Art. 5(1)(a): the per-venue cap of 4 %, in basis points. -/
def venueCapBp : Nat := 400

/-- Former Art. 5(1)(b): the Union-wide cap of 8 %, in basis points. -/
def unionCapBpOld : Nat := 800

/-- Art. 5(1): the single volume cap of 7 %, in basis points (adjustable under Art. 5(10)). -/
def singleCapBp : Nat := 700

/-- Art. 5(1): `part` exceeds `bp` basis points of `total` (strictly). -/
def exceeds (part total bp : Nat) : Bool := decide (10000 * part > bp * total)

/-- Art. 5(1) and (4): trading volumes in one instrument over the previous 12 months. -/
structure CapData where
  /-- Art. 5(1): total volume of trading in the instrument in the Union. -/
  unionTotal : Nat
  /-- Art. 5(1): Union trading under the reference price waiver (Art. 4(1)(a)). -/
  unionRefPrice : Nat
  /-- Former Art. 5(1)(b): Union trading under the negotiated trade waiver (Art. 4(1)(b)(i)). -/
  unionNegotiated : Nat
  /-- Former Art. 5(1)(a): trading on the venue under the reference price waiver. -/
  venueRefPrice : Nat
  /-- Former Art. 5(1)(a): trading on the venue under the negotiated trade waiver. -/
  venueNegotiated : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1) and former Art. 5(1): the waivers subject to the volume cap under each regime. -/
def capped : CapRegime → Waiver → Bool
  | .doubleCap, .referencePrice => true
  | .doubleCap, .negotiatedSpread => true
  | .singleCap, .referencePrice => true
  | _, _ => false

/-- Art. 5(1), with the threshold `capBp` as adjusted under Art. 5(10); former Art. 5(2) and
    (3): whether the venue must stop using waiver `w` in the instrument. -/
def suspendedWith (capBp : Nat) : CapRegime → CapData → Waiver → Bool
  | .doubleCap, t, .referencePrice | .doubleCap, t, .negotiatedSpread =>
      exceeds (t.venueRefPrice + t.venueNegotiated) t.unionTotal venueCapBp ||
      exceeds (t.unionRefPrice + t.unionNegotiated) t.unionTotal unionCapBpOld
  | .singleCap, t, .referencePrice => exceeds t.unionRefPrice t.unionTotal capBp
  | _, _, _ => false

/-- Art. 5(1): suspension under the threshold of 7 %. -/
def suspended (r : CapRegime) (t : CapData) (w : Waiver) : Bool := suspendedWith singleCapBp r t w

/-- Art. 5(1): only a capped waiver can be suspended. -/
theorem capped_of_suspended (capBp : Nat) (r : CapRegime) (t : CapData) (w : Waiver)
    (h : suspendedWith capBp r t w = true) : capped r w = true := by
  cases r <;> cases w <;> simp_all [suspendedWith, capped]

/-- Art. 5(1) as replaced by 2024/791: the negotiated trade waiver is no longer capped. -/
theorem negotiated_uncapped_single (capBp : Nat) (t : CapData) :
    suspendedWith capBp .singleCap t .negotiatedSpread = false := rfl

/-- Former Art. 5(1) (witness): under the double cap the negotiated trade waiver could be
    suspended. -/
theorem negotiated_capped_double :
    ∃ t, suspended .doubleCap t .negotiatedSpread = true :=
  ⟨⟨1000, 0, 50, 0, 50⟩, by decide⟩

/-- Art. 5(1) and (8): in the interim phase no waiver is suspended. -/
theorem interim_no_suspension (capBp : Nat) (t : CapData) (w : Waiver) :
    suspendedWith capBp .interim t w = false := by
  cases w <;> rfl

/-- Art. 5(1): "exceeds" is strict; exactly 7 % does not suspend the waiver. -/
theorem exactly_seven_not_suspended :
    suspended .singleCap ⟨1000, 70, 0, 70, 0⟩ .referencePrice = false := by decide

/-- Art. 5(1): the single cap looks only at Union trading; venue figures are irrelevant. -/
theorem single_ignores_venue (capBp : Nat) (t : CapData) (v n : Nat) :
    suspendedWith capBp .singleCap { t with venueRefPrice := v, venueNegotiated := n }
      .referencePrice = suspendedWith capBp .singleCap t .referencePrice := rfl

/-- Art. 5(1) (monotonicity): more dark trading under the waiver never lifts a suspension. -/
theorem single_mono (t : CapData) (k : Nat)
    (h : suspended .singleCap t .referencePrice = true) :
    suspended .singleCap { t with unionRefPrice := t.unionRefPrice + k } .referencePrice =
      true := by
  simp [suspended, suspendedWith, exceeds, singleCapBp] at *
  omega

/-- Art. 5(1) (monotonicity in the threshold): a lower cap suspends at least as often. -/
theorem single_antitone_cap (t : CapData) {a b : Nat} (hab : a ≤ b)
    (h : suspendedWith b .singleCap t .referencePrice = true) :
    suspendedWith a .singleCap t .referencePrice = true := by
  simp only [suspendedWith, exceeds, decide_eq_true_eq] at *
  have : a * t.unionTotal ≤ b * t.unionTotal := Nat.mul_le_mul_right _ hab
  omega

/-- Art. 5(1), transition: where only the reference price waiver was used, every breach of the
    former 8 % Union cap is also a breach of the new 7 % cap. -/
theorem old_union_breach_implies_single (t : CapData) (hn : t.unionNegotiated = 0)
    (h : exceeds (t.unionRefPrice + t.unionNegotiated) t.unionTotal unionCapBpOld = true) :
    suspended .singleCap t .referencePrice = true := by
  simp [suspended, suspendedWith, exceeds, singleCapBp, unionCapBpOld, hn] at *
  omega

/-- Art. 5(1), transition (counterexample): a venue at 5 % with the Union at 5 % was suspended
    under the former per-venue cap of 4 %, but not under the single cap. -/
theorem venue_breach_old_not_new :
    suspended .doubleCap ⟨1000, 50, 0, 50, 0⟩ .referencePrice = true ∧
    suspended .singleCap ⟨1000, 50, 0, 50, 0⟩ .referencePrice = false := by decide

/-- Art. 5(1), transition (counterexample): Union reference price trading of 7,5 % breaches the
    single cap but neither former cap (3 % on the venue, 7,5 % in the Union). -/
theorem union_breach_new_not_old :
    suspended .doubleCap ⟨1000, 75, 0, 30, 0⟩ .referencePrice = false ∧
    suspended .singleCap ⟨1000, 75, 0, 30, 0⟩ .referencePrice = true := by decide

/-- Art. 5(1), transition (counterexample): negotiated trades of 6 % pushed the Union total over
    8 % under the former cap; under the single cap they no longer count. -/
theorem negotiated_no_longer_counts :
    suspended .doubleCap ⟨1000, 30, 60, 0, 0⟩ .referencePrice = true ∧
    suspended .singleCap ⟨1000, 30, 60, 0, 0⟩ .referencePrice = false := by decide

/-- Art. 5(1): the single cap applies from 29 September 2025 onwards. -/
theorem capRegime_single {d : Date} (h : singleCapMonitoringStart ≤ d) :
    capRegime d = .singleCap := by
  have h0 : singleCapMonitoringStart.toDays ≤ d.toDays := h
  have a1 : applicationDate.toDays ≤ singleCapMonitoringStart.toDays := by decide
  have a2 : review2024InForce.toDays ≤ singleCapMonitoringStart.toDays := by decide
  have n1 : ¬ d < applicationDate := fun hc => by
    have : d.toDays < applicationDate.toDays := hc
    omega
  have n2 : ¬ d < review2024InForce := fun hc => by
    have : d.toDays < review2024InForce.toDays := hc
    omega
  have n3 : ¬ d < singleCapMonitoringStart := fun hc => by
    have : d.toDays < singleCapMonitoringStart.toDays := hc
    omega
  simp [capRegime, n1, n2, n3]

/-- Former Art. 5: the double cap applies from 3 January 2018 until 27 March 2024. -/
theorem capRegime_double {d : Date} (h1 : applicationDate ≤ d) (h2 : d < review2024InForce) :
    capRegime d = .doubleCap := by
  have n1 : ¬ d < applicationDate := fun hc => by
    have a : applicationDate.toDays ≤ d.toDays := h1
    have b : d.toDays < applicationDate.toDays := hc
    omega
  simp [capRegime, n1, h2]

/-- Art. 5(1) and former Art. 5(2), (3): the length of a suspension in months. -/
def suspensionMonths : CapRegime → Nat
  | .doubleCap => 6
  | .singleCap => 3
  | _ => 0

/-- Art. 5(1): the venue decides within two working days of the ESMA publication. -/
def suspensionDecisionDeadline (hol : List Date) (publication : Date) : Nat :=
  Markets.addBusinessDays hol publication.toDays 2

/-- Art. 5(1): the suspension runs for the period of the regime from its start. -/
def suspensionEnd (r : CapRegime) (start : Date) : Date := start.addMonths (suspensionMonths r)

/-- Art. 5(1), transition: the suspension period was halved from six to three months. -/
theorem suspension_halved : suspensionMonths .singleCap * 2 = suspensionMonths .doubleCap := rfl

/-- Art. 5(4): ESMA publishes after the end of March, June, September and December. -/
def quarterEnd (y q : Nat) : Date := ⟨y, 3 * q, daysInMonth y (3 * q)⟩

/-- Art. 5(4): ESMA publishes within seven working days of the end of the quarter. -/
def esmaPublicationDeadline (hol : List Date) (endOfQuarter : Date) : Nat :=
  Markets.addBusinessDays hol endOfQuarter.toDays 7

/-- Art. 5(1) and (4): the publication deadline is a working day at least seven days after the
    end of the quarter. -/
theorem esmaPublicationDeadline_spec (hol : List Date) (e : Date) :
    e.toDays + 7 ≤ esmaPublicationDeadline hol e ∧
      isWorkingDay hol (esmaPublicationDeadline hol e) = true :=
  ⟨Markets.le_addBusinessDays hol _ 7, Markets.addBusinessDays_isWorking hol _ 6⟩

/-- Art. 5(10): the `n`-th annual ESMA report on the threshold (first by 29 September 2027). -/
def capReportDue (n : Nat) : Date := ⟨2027 + n, 9, 29⟩

/-! ## Share trading obligation (Art. 23) -/

/-- Art. 23(1): the place where a trade in shares is executed. -/
inductive ShareVenue where
  /-- Art. 23(1): a regulated market. -/
  | regulatedMarket
  /-- Art. 23(1): an MTF. -/
  | mtf
  /-- Art. 23(1): a systematic internaliser. -/
  | systematicInternaliser
  /-- Art. 23(1) and (1)(a): a third-country venue, `equivalent` under Art. 25(4)(a) MiFID II,
      trading in the local or a non-EEA currency or not. -/
  | thirdCountry (equivalent localOrNonEeaCurrency : Bool)
  /-- An OTF (not listed in Art. 23(1) for shares). -/
  | otf
  /-- Over the counter. -/
  | otc
  deriving DecidableEq, Repr

/-- Art. 23(1): the version of the share trading obligation. -/
inductive StoVersion where
  /-- Original text, until 27 March 2024. -/
  | original
  /-- As replaced by Regulation (EU) 2024/791, from 28 March 2024. -/
  | review2024
  deriving DecidableEq, Repr

/-- Art. 23(1), Regulation (EU) 2024/791 Art. 2: the version applicable on a date. -/
def stoVersion (d : Date) : StoVersion := if d < review2024InForce then .original else .review2024

/-- Art. 23(1): facts of a trade in shares by an investment firm. -/
structure ShareTrade where
  /-- Art. 23(1): the share has an EEA ISIN. -/
  eeaIsin : Bool
  /-- Art. 23(1): the share is traded on a trading venue. -/
  tradedOnVenue : Bool
  /-- Former Art. 23(1): the share is admitted to trading on a regulated market. -/
  admittedToRM : Bool
  /-- Art. 23(1): where the trade is executed. -/
  venue : ShareVenue
  /-- Art. 23(1)(b): between eligible or professional counterparties. -/
  betweenProfessionals : Bool
  /-- Art. 23(1)(b) and (3): the trade contributes to price discovery. -/
  contributesToPriceDiscovery : Bool
  /-- Former Art. 23(1)(a): non-systematic, ad hoc, irregular and infrequent. -/
  adHoc : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): the shares within the obligation. -/
def stoApplies : StoVersion → ShareTrade → Bool
  | .original, t => t.admittedToRM || t.tradedOnVenue
  | .review2024, t => t.eeaIsin && t.tradedOnVenue

/-- Art. 23(1): the venues on which the trade may take place. -/
def permittedShareVenue : ShareVenue → Bool
  | .regulatedMarket | .mtf | .systematicInternaliser => true
  | .thirdCountry eq _ => eq
  | _ => false

/-- Art. 23(1)(a): trading on a third-country venue in the local or a non-EEA currency. -/
def ShareVenue.localCurrencyThirdCountry : ShareVenue → Bool
  | .thirdCountry _ c => c
  | _ => false

/-- Art. 23(1)(a) and (b), former Art. 23(1)(a) and (b): the exceptions. -/
def stoException : StoVersion → ShareTrade → Bool
  | .original, t => t.adHoc || (t.betweenProfessionals && !t.contributesToPriceDiscovery)
  | .review2024, t => t.venue.localCurrencyThirdCountry ||
      (t.betweenProfessionals && !t.contributesToPriceDiscovery)

/-- Art. 23(1): the trade complies with the share trading obligation. -/
def stoCompliant (v : StoVersion) (t : ShareTrade) : Bool :=
  !stoApplies v t || permittedShareVenue t.venue || stoException v t

/-- Art. 23(1): shares may not be traded on an OTF to satisfy the obligation. -/
theorem otf_not_permitted (v : StoVersion) (t : ShareTrade) (h1 : stoApplies v t = true)
    (h2 : stoException v t = false) (h3 : t.venue = .otf) : stoCompliant v t = false := by
  simp [stoCompliant, h1, h2, h3, permittedShareVenue]

/-- Art. 23(1) as replaced: a share without an EEA ISIN is outside the obligation. -/
theorem non_eea_isin_outside (t : ShareTrade) (h : t.eeaIsin = false) :
    stoCompliant .review2024 t = true := by
  simp [stoCompliant, stoApplies, h]

/-- Art. 23(1), transition (counterexample): an OTC trade in a US-ISIN share listed in the Union
    breached the former obligation but is outside the new one. -/
theorem us_isin_transition :
    stoCompliant .original ⟨false, true, true, .otc, false, true, false⟩ = false ∧
    stoCompliant .review2024 ⟨false, true, true, .otc, false, true, false⟩ = true := by decide

/-- Art. 23(1), transition (counterexample): the ad hoc exception was removed. -/
theorem adHoc_exception_removed :
    stoCompliant .original ⟨true, true, true, .otc, false, true, true⟩ = true ∧
    stoCompliant .review2024 ⟨true, true, true, .otc, false, true, true⟩ = false := by decide

/-- Art. 23(2): an internal matching system executing client orders on a multilateral basis
    needs an MTF authorisation. -/
def internalMatchingLawful (multilateral authorisedAsMtf : Bool) : Bool :=
  !multilateral || authorisedAsMtf

/-! ## Transaction reporting (Art. 26) -/

/-- Art. 26(1): the report is due by the close of the following working day (T+1). -/
def reportDeadline (hol : List Date) (execution : Date) : Nat :=
  Markets.addBusinessDays hol execution.toDays 1

/-- Art. 26(1): the deadline is a working day after the day of execution. -/
theorem reportDeadline_spec (hol : List Date) (e : Date) :
    e.toDays < reportDeadline hol e ∧ isWorkingDay hol (reportDeadline hol e) = true :=
  ⟨by have := Markets.le_addBusinessDays hol e.toDays 1; simp only [reportDeadline]; omega,
   Markets.addBusinessDays_isWorking hol _ 0⟩

/-- Art. 26(1): a later execution never has an earlier deadline. -/
theorem reportDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    reportDeadline hol a ≤ reportDeadline hol b := by
  simp only [reportDeadline, Markets.addBusinessDays]
  exact nextWorkingDay_mono hol (by have : a.toDays ≤ b.toDays := h; omega)

/-- Art. 26(1): a report made on a day is timely if made no later than the deadline. -/
def reportTimely (hol : List Date) (execution : Date) (reportDay : Nat) : Bool :=
  decide (reportDay ≤ reportDeadline hol execution)

/-- Art. 26(2): facts on the instrument for the scope of the reporting obligation. -/
structure ReportScope where
  /-- Art. 26(2)(a): admitted to trading or traded on a trading venue, or request made. -/
  onVenue : Bool
  /-- Art. 26(2)(b): the underlying is a financial instrument traded on a trading venue. -/
  underlyingOnVenue : Bool
  /-- Art. 26(2)(c): the underlying is an index or basket of instruments traded on a venue. -/
  indexOfVenueInstruments : Bool
  /-- Art. 26(2)(a): the instrument is an OTC derivative. -/
  otcDerivative : Bool
  /-- Art. 26(2)(d): an OTC derivative as referred to in Art. 8a(2). -/
  art8a2 : Bool
  deriving DecidableEq, Repr

/-- Art. 26(2): the transaction must be reported (`executedOnVenue` for the exception in (a)). -/
def reportable (i : ReportScope) (executedOnVenue : Bool) : Bool :=
  (i.onVenue && (!(i.otcDerivative && !i.art8a2) || executedOnVenue)) ||
    i.underlyingOnVenue || i.indexOfVenueInstruments || (i.otcDerivative && i.art8a2)

/-- Art. 26(2)(d): OTC derivatives of Art. 8a(2) are reportable wherever executed. -/
theorem art8a2_always (i : ReportScope) (b : Bool) (h1 : i.otcDerivative = true)
    (h2 : i.art8a2 = true) : reportable i b = true := by
  simp [reportable, h1, h2]

/-- Art. 26(2)(a) (counterexample): another OTC derivative on a venue is not reportable when
    concluded off venue, unless (b) or (c) applies. -/
theorem otc_off_venue_not_reportable :
    reportable ⟨true, false, false, true, false⟩ false = false ∧
    reportable ⟨true, false, false, true, false⟩ true = true := by decide

/-- Art. 26(7): who submits the report. -/
inductive Channel where
  /-- Art. 26(7): the investment firm itself. -/
  | firm
  /-- Art. 26(7): an ARM acting on its behalf. -/
  | arm
  /-- Art. 26(7): the trading venue through whose system the transaction was completed. -/
  | tradingVenue
  deriving DecidableEq, Repr

/-- Art. 26(7), second and third subparagraphs: the investment firm answers for a failure
    unless it reported through an ARM or venue to which the failure is attributable. -/
def firmResponsible (c : Channel) (attributableToReporter : Bool) : Bool :=
  match c with
  | .firm => true
  | _ => !attributableToReporter

/-! ## Derivatives trading obligation (Arts. 28, 31(1), 32a) -/

/-- Art. 28(1): the place where a derivative transaction is concluded. -/
inductive DerivVenue where
  /-- Art. 28(1)(a). -/
  | regulatedMarket
  /-- Art. 28(1)(b). -/
  | mtf
  /-- Art. 28(1)(c). -/
  | otf
  /-- Art. 28(1)(d): a third-country venue, with a Commission decision under Art. 28(4) and an
      effective equivalent system of recognition in the third country. -/
  | thirdCountry (decision reciprocity : Bool)
  /-- Over the counter. -/
  | otc
  deriving DecidableEq, Repr

/-- Art. 28(1): facts of a derivative transaction. -/
structure DerivTrade where
  /-- Art. 28(1): the first counterparty is subject to the EMIR clearing obligation. -/
  cp1Clearing : Bool
  /-- Art. 28(1): the second counterparty is subject to the EMIR clearing obligation. -/
  cp2Clearing : Bool
  /-- Art. 28(1): the class is declared subject to the trading obligation (Arts. 32, 34). -/
  classDeclared : Bool
  /-- Art. 28(2a): the transaction is exempt from or not subject to the clearing obligation. -/
  clearingExempt : Bool
  /-- Art. 32a(1) and (3): a suspension covers either counterparty. -/
  suspended : Bool
  /-- Art. 31(1): formed as a result of post-trade risk reduction services. -/
  postTradeRiskReduction : Bool
  /-- Art. 28(1): where the transaction is concluded. -/
  venue : DerivVenue
  deriving DecidableEq, Repr

/-- Arts. 28(1), 28(2a), 31(1) and 32a(3): the trading obligation applies. -/
def dtoApplies (t : DerivTrade) : Bool :=
  t.cp1Clearing && t.cp2Clearing && t.classDeclared && !t.clearingExempt && !t.suspended &&
    !t.postTradeRiskReduction

/-- Art. 28(1)(a) to (d): the eligible venues. -/
def eligibleDerivVenue : DerivVenue → Bool
  | .regulatedMarket | .mtf | .otf => true
  | .thirdCountry dec rec => dec && rec
  | .otc => false

/-- Art. 28(1): compliance with the derivatives trading obligation. -/
def dtoCompliant (t : DerivTrade) : Bool := !dtoApplies t || eligibleDerivVenue t.venue

/-- Art. 28(2a): no trading obligation without the clearing obligation. -/
theorem dto_follows_clearing (t : DerivTrade) (h : t.clearingExempt = true) :
    dtoCompliant t = true := by
  simp [dtoCompliant, dtoApplies, h]

/-- Art. 28(1)(d): a third-country venue without reciprocity is not eligible. -/
theorem thirdCountry_needs_reciprocity (dec : Bool) :
    eligibleDerivVenue (.thirdCountry dec false) = false := by
  cases dec <;> rfl

/-- Art. 28(1) (non-vacuity): an OTC trade between two clearing counterparties in a declared
    class breaches the obligation. -/
theorem dto_breach_witness :
    dtoCompliant ⟨true, true, true, false, false, false, .otc⟩ = false := by decide

/-! ## Consolidated tape (Arts. 22a, 27b to 27h) -/

/-- Art. 27da(1): the asset classes for which a single CTP is selected. -/
inductive AssetClass where
  /-- Art. 27da(1)(a). -/
  | bonds
  /-- Art. 27da(1)(b). -/
  | sharesEtfs
  /-- Art. 27da(1)(c). -/
  | otcDerivatives
  deriving DecidableEq, Repr

/-- Art. 27da(1): a CTP is appointed for five years. -/
def ctpTermYears : Nat := 5

/-- Art. 27da(2)(c): pre-trade data are consolidated only for shares and ETFs. -/
def consolidatesPreTrade : AssetClass → Bool
  | .sharesEtfs => true
  | _ => false

/-- Art. 27da(1), second subparagraph: the first bonds selection starts by 29 December 2024. -/
def bondsSelectionBy : Date := ⟨2024, 12, 29⟩

/-- Art. 27da(1), third subparagraph: the shares and ETFs selection starts within six months of
    the bonds selection. -/
def sharesInitiationOk (bonds shares : Date) : Bool :=
  decide (bonds ≤ shares) && decide (shares ≤ bonds.addMonths 6)

/-- Art. 27da(1), fourth subparagraph: the OTC derivatives selection starts within three months
    of the date of application of the delegated act of Art. 27(5) and no earlier than six
    months after the shares and ETFs selection. -/
def otcInitiationOk (shares delegatedAct otc : Date) : Bool :=
  decide (delegatedAct ≤ otc) && decide (otc ≤ delegatedAct.addMonths 3) &&
    decide (shares.addMonths 6 ≤ otc)

/-- Art. 27da(1) (counterexample): the two conditions can leave no admissible date, here with a
    shares selection on 1 June 2025 and a delegated act applying from 1 July 2025. -/
theorem otc_window_can_be_empty (otc : Date) :
    otcInitiationOk ⟨2025, 6, 1⟩ ⟨2025, 7, 1⟩ otc = false := by
  have hx : (Date.addMonths ⟨2025, 7, 1⟩ 3).toDays < (Date.addMonths ⟨2025, 6, 1⟩ 6).toDays := by
    decide
  by_cases h1 : otc ≤ Date.addMonths ⟨2025, 7, 1⟩ 3
  · have h1' : otc.toDays ≤ (Date.addMonths ⟨2025, 7, 1⟩ 3).toDays := h1
    have h2 : ¬ (Date.addMonths ⟨2025, 6, 1⟩ 6 ≤ otc) := fun h => by
      have : (Date.addMonths ⟨2025, 6, 1⟩ 6).toDays ≤ otc.toDays := h
      omega
    simp [otcInitiationOk, h2]
  · simp [otcInitiationOk, h1]

/-- Art. 27da(4): ESMA selects within six months of the initiation of the procedure. -/
def selectionDeadline (hol : List Date) (initiation : Date) : Nat :=
  periodEnd hol initiation (.months 6)

/-- Art. 27da(5): after an unsuccessful procedure, a new one starts within six months. -/
def newSelectionDeadline (hol : List Date) (failure : Date) : Nat :=
  periodEnd hol failure (.months 6)

/-- Arts. 27d(2) and 27db(2): completeness is assessed within 20 working days of receipt. -/
def completenessDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 20

/-- Art. 27d(3) (APA, ARM: six months) and Art. 27db(3) (CTP: three months): the decision is due
    within that period from receipt of a complete application. -/
def authorisationDeadline (hol : List Date) (ctp : Bool) (complete : Date) : Nat :=
  periodEnd hol complete (.months (if ctp then 3 else 6))

/-- Arts. 27d(3) and 27db(3): notification within five working days of adoption. -/
def notificationDeadline (hol : List Date) (adoption : Date) : Nat :=
  Markets.addBusinessDays hol adoption.toDays 5

/-- Arts. 27d(2) and 27db(2): the completeness deadline is a working day at least 20 days after
    receipt. -/
theorem completenessDeadline_spec (hol : List Date) (r : Date) :
    r.toDays + 20 ≤ completenessDeadline hol r ∧
      isWorkingDay hol (completenessDeadline hol r) = true :=
  ⟨Markets.le_addBusinessDays hol _ 20, Markets.addBusinessDays_isWorking hol _ 19⟩

/-- Art. 27db(6): withdrawal of a CTP authorisation takes effect only once a new CTP is selected
    and authorised for the asset class. -/
def ctpWithdrawalEffective (withdrawn successorAuthorised : Bool) : Bool :=
  withdrawn && successorAuthorised

/-- Art. 27e(1)(a): authorisation unused for 12 months, renounced, or no services for the
    preceding six months. -/
def dormancyGround (used : Bool) (monthsSinceAuthorisation : Nat) (renounced : Bool)
    (monthsWithoutServices : Nat) : Bool :=
  (!used && 12 ≤ monthsSinceAuthorisation) || renounced || 6 ≤ monthsWithoutServices

/-- Art. 27h(1)(b): users of the consolidated tape. -/
inductive TapeUser where
  /-- Art. 27h(1)(b): retail investors. -/
  | retailInvestor
  /-- Art. 27h(1)(b): academics. -/
  | academic
  /-- Art. 27h(1)(b): civil society organisations. -/
  | civilSociety
  /-- Art. 27h(1)(b): competent authorities. -/
  | competentAuthority
  /-- Art. 27h(1)(b): any other user, who pays fees. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 27h(1)(b): access free of charge. -/
def freeAccess : TapeUser → Bool
  | .other => false
  | _ => true

/-- Art. 22a(2): facts on an SME growth market operator or a market operator. -/
structure SmallOperator where
  /-- Art. 22a(2): an investment firm operating an SME growth market, or a market operator. -/
  eligible : Bool
  /-- Art. 22a(2): its annual trading volume of shares. -/
  shareVolume : Nat
  /-- Art. 22a(2)(a): part of a group with, or closely linked to, an operator above 1 %. -/
  groupAbove1pct : Bool
  /-- Art. 22a(2)(b): trading on its market in the shares it first admitted to trading. -/
  ownAdmissionsOnVenue : Nat
  /-- Art. 22a(2)(b): total annual trading in the shares it first admitted to trading. -/
  ownAdmissionsTotal : Nat
  deriving DecidableEq, Repr

/-- Art. 22a(2): the operator need not transmit data to the CTP (`unionVolume`: annual Union
    trading volume of shares). -/
def ctpTransmissionExempt (unionVolume : Nat) (o : SmallOperator) : Bool :=
  o.eligible && decide (o.shareVolume * 100 ≤ unionVolume) &&
    (!o.groupAbove1pct || decide (o.ownAdmissionsOnVenue * 100 > 85 * o.ownAdmissionsTotal))

/-- Art. 22a(3): an exempt operator that opts in transmits within 30 working days of its
    notification to ESMA. -/
def optInStartDeadline (hol : List Date) (notification : Date) : Nat :=
  Markets.addBusinessDays hol notification.toDays 30

/-- Art. 22a(2): above 1 % of Union share trading there is no exemption. -/
theorem large_operator_transmits (u : Nat) (o : SmallOperator) (h : o.shareVolume * 100 > u) :
    ctpTransmissionExempt u o = false := by
  have : ¬ (o.shareVolume * 100 ≤ u) := by omega
  simp [ctpTransmissionExempt, this]

/-- Art. 27h(6) and (7): facts on a data contributor for the revenue redistribution scheme. -/
structure Contributor where
  /-- Art. 27h(6): the contributor is a trading venue (not an APA). -/
  tradingVenue : Bool
  /-- Art. 27h(6)(a): a regulated market or an SME growth market. -/
  rmOrSmeGm : Bool
  /-- Art. 27h(6)(a), (7)(a): its total annual trading volume of shares. -/
  volume : Nat
  /-- Art. 27h(6)(b): it provided initial admission of shares or ETFs on or after 27 March 2019. -/
  admissionsSince2019 : Bool
  /-- Art. 27h(7)(b)(ii): volume in those shares and ETFs. -/
  admissionsVolume : Nat
  /-- Art. 27h(6)(c), (7)(c): volume on pre-trade transparent systems, outside the waiver of
      Art. 4(1)(c). -/
  litVolume : Nat
  deriving DecidableEq, Repr

/-- Art. 27h(8)(a): the weightings of the criteria of Art. 27h(6)(a), (b) and (c). -/
structure Weights where
  /-- Art. 27h(6)(a). -/
  a : Nat
  /-- Art. 27h(6)(b). -/
  b : Nat
  /-- Art. 27h(6)(c). -/
  c : Nat
  deriving DecidableEq, Repr

/-- Art. 27h(8), second subparagraph: weight (a) above weight (b) above weight (c). -/
def Weights.valid (w : Weights) : Bool := decide (w.a > w.b) && decide (w.b > w.c)

/-- Art. 27h(6)(a): a small trading venue (1 % or less of Union share trading). -/
def smallVenue (unionVolume : Nat) (k : Contributor) : Bool :=
  k.rmOrSmeGm && decide (k.volume * 100 ≤ unionVolume)

/-- Art. 27h(7): the revenue redistributed to a contributor: relevant trading volume times the
    weighting of each criterion met, added cumulatively. -/
def redistribution (w : Weights) (unionVolume : Nat) (k : Contributor) : Nat :=
  (if smallVenue unionVolume k then w.a * k.volume else 0) +
  (if k.tradingVenue && k.admissionsSince2019 then
      w.b * (if smallVenue unionVolume k then k.volume else k.admissionsVolume) else 0) +
  (if k.tradingVenue then w.c * k.litVolume else 0)

/-- Art. 27h(6): an APA, which is not a trading venue, receives nothing. -/
theorem apa_receives_nothing (w : Weights) (u : Nat) (k : Contributor)
    (h1 : k.tradingVenue = false) (h2 : k.rmOrSmeGm = false) :
    redistribution w u k = 0 := by
  simp [redistribution, smallVenue, h1, h2]

/-- Art. 27h(7), third subparagraph: amounts are cumulative; meeting criterion (c) alone gives
    at least the lit volume times its weight. -/
theorem lit_component_le (w : Weights) (u : Nat) (k : Contributor) (h : k.tradingVenue = true) :
    w.c * k.litVolume ≤ redistribution w u k := by
  simp only [redistribution, h, ite_true]
  omega

/-! ## Payment for order flow (Art. 39a) -/

/-- Art. 39a(1): the clients protected: retail clients and professional clients on request
    (Annex II, Section II, MiFID II), that is not per se professionals keeping that status. -/
def pfofProtected (c : MiFID.ClientFacts) : Bool := c.retail || (!c.perSe && c.optedUp)

/-- Art. 39a(1): facts on a benefit received by the investment firm. -/
structure Benefit where
  /-- Art. 39a(1): fee, commission or non-monetary benefit from a third party. -/
  fromThirdParty : Bool
  /-- Art. 39a(1): for executing or forwarding orders to a particular execution venue. -/
  forVenueRouting : Bool
  /-- Art. 39a(1), second subparagraph: a rebate under a public tariff exclusively benefiting
      the client. -/
  clientRebate : Bool
  deriving DecidableEq, Repr

/-- Art. 39a(2): a Member State exemption. -/
structure PfofExemption where
  /-- Art. 39a(2): firms receiving such payments were established there before 28 March 2024. -/
  firmsBefore2024 : Bool
  /-- Art. 39a(2): date of the notification to ESMA, if any. -/
  notified : Option Date
  deriving DecidableEq, Repr

/-- Art. 39a(2): last day of the Member State exemption. -/
def pfofExemptionEnd : Date := ⟨2026, 6, 30⟩

/-- Art. 39a(2), second subparagraph: deadline for the notification to ESMA. -/
def pfofNotificationBy : Date := ⟨2024, 9, 29⟩

/-- Art. 39a(2): the exemption covers the firm on day `d` for a client domiciled or
    established in the exempting Member State. -/
def pfofExempt (e : Option PfofExemption) (clientInThatState : Bool) (d : Date) : Bool :=
  match e with
  | none => false
  | some x =>
    x.firmsBefore2024 && clientInThatState && decide (d ≤ pfofExemptionEnd) &&
      (match x.notified with
       | some n => decide (n ≤ pfofNotificationBy)
       | none => false)

/-- Art. 39a(1) and (2): receiving the benefit is prohibited (from 28 March 2024). -/
def pfofProhibited (c : MiFID.ClientFacts) (b : Benefit) (e : Option PfofExemption)
    (clientInThatState : Bool) (d : Date) : Bool :=
  decide (review2024InForce ≤ d) && pfofProtected c && b.fromThirdParty && b.forVenueRouting &&
    !b.clientRebate && !pfofExempt e clientInThatState d

/-- Art. 39a(2): after 30 June 2026 no exemption remains. -/
theorem pfofExempt_expired (e : Option PfofExemption) (s : Bool) {d : Date}
    (h : pfofExemptionEnd < d) : pfofExempt e s d = false := by
  have h' : ¬ (d ≤ pfofExemptionEnd) := fun hc => by
    have a : pfofExemptionEnd.toDays < d.toDays := h
    have b : d.toDays ≤ pfofExemptionEnd.toDays := hc
    omega
  cases e <;> simp [pfofExempt, h']

/-- Art. 39a(1): a retail client is always protected. -/
theorem retail_protected (c : MiFID.ClientFacts) (h : c.retail = true) : pfofProtected c = true :=
  by simp [pfofProtected, h]

/-- Art. 39a(1) (counterexample): a per se professional client is not protected. -/
theorem perSe_not_protected : pfofProtected ⟨true, false, false⟩ = false := by decide

/-! ## Product intervention (Arts. 40 to 42) -/

/-- Arts. 40 to 42: the authority taking a product intervention measure. -/
inductive Authority where
  /-- Art. 40: ESMA. -/
  | esma
  /-- Art. 41: EBA. -/
  | eba
  /-- Art. 42: a national competent authority. -/
  | nca
  deriving DecidableEq, Repr

/-- Arts. 40(1), 41(1) and 42(1): what a measure may cover. -/
inductive Target where
  /-- Arts. 40(1)(a), 42(1)(a): financial instruments. -/
  | financialInstrument
  /-- Arts. 41(1)(a), 42(1)(a): structured deposits. -/
  | structuredDeposit
  /-- Arts. 40(1)(b), 41(1)(b), 42(1)(b): a type of financial activity or practice. -/
  | activity
  deriving DecidableEq, Repr

/-- Arts. 40(1), 41(1) and 42(1): the authority is competent for the target. -/
def competentFor : Authority → Target → Bool
  | .esma, .structuredDeposit => false
  | .eba, .financialInstrument => false
  | _, _ => true

/-- Arts. 40(2), (3), (4) and 41(2), (3), (4): the conditions for an ESMA or EBA measure. -/
structure EsaConditions where
  /-- Arts. 40(2)(a), 41(2)(a): significant investor protection concern or threat. -/
  concern : Bool
  /-- Arts. 40(2)(b), 41(2)(b): Union requirements do not address the threat. -/
  unionLawInsufficient : Bool
  /-- Arts. 40(2)(c), 41(2)(c): competent authorities have not acted adequately. -/
  ncaInadequate : Bool
  /-- Arts. 40(3)(a), 41(3)(a): no disproportionate detrimental effect. -/
  proportionate : Bool
  /-- Arts. 40(3)(b), 41(3)(b): no risk of regulatory arbitrage. -/
  noArbitrage : Bool
  /-- Art. 40(3)(c): the measure relates to agricultural commodity derivatives. -/
  agricultural : Bool
  /-- Art. 40(3)(c): the agricultural bodies were consulted. -/
  agriConsulted : Bool
  /-- Arts. 40(4), 41(4): competent authorities were notified of the proposed action. -/
  ncasNotified : Bool
  deriving DecidableEq, Repr

/-- Arts. 40(2) to (4) and 41(2) to (4): ESMA or EBA may act (the agricultural consultation of
    Art. 40(3)(c) applies to ESMA only). -/
def esaMayIntervene (a : Authority) (c : EsaConditions) : Bool :=
  c.concern && c.unionLawInsufficient && c.ncaInadequate && c.proportionate && c.noArbitrage &&
    c.ncasNotified && (a != .esma || !c.agricultural || c.agriConsulted)

/-- Arts. 40(2) and 41(2): every condition is necessary (here, the concern of point (a)). -/
theorem esa_needs_concern (a : Authority) (c : EsaConditions) (h : c.concern = false) :
    esaMayIntervene a c = false := by
  simp [esaMayIntervene, h]

/-- Arts. 40(6) and 41(6): months to the next review: at least every six months; annual
    renewal only after at least two consecutive renewals. -/
def reviewIntervalMonths (consecutiveRenewals : Nat) (annualDecided : Bool) : Nat :=
  if 2 ≤ consecutiveRenewals && annualDecided then 12 else 6

/-- Arts. 40(6) and 41(6): before two renewals the review is every six months. -/
theorem review_six_before_two (k : Nat) (b : Bool) (h : k < 2) : reviewIntervalMonths k b = 6 := by
  have : ¬ (2 ≤ k) := by omega
  simp [reviewIntervalMonths, this]

/-- Art. 40(7): the measures applicable when ESMA and a competent authority act, by adoption
    day; ESMA action prevails over previous action of a competent authority. -/
def applicableMeasures (esmaDay ncaDay : Option Nat) : List Authority :=
  match esmaDay, ncaDay with
  | some _, none => [.esma]
  | none, some _ => [.nca]
  | some e, some n => if n ≤ e then [.esma] else [.esma, .nca]
  | none, none => []

/-- Art. 40(7): an earlier national measure gives way to the ESMA measure. -/
theorem esma_prevails (e n : Nat) (h : n ≤ e) : applicableMeasures (some e) (some n) = [.esma] := by
  simp [applicableMeasures, h]

/-- Art. 42(2): the conditions for a national measure. -/
structure NcaConditions where
  /-- Art. 42(2)(a)(i) or (ii): significant concern or threat, or detrimental effect of a
      derivative on price formation. -/
  concern : Bool
  /-- Art. 42(2)(b): existing requirements and supervision do not sufficiently address it. -/
  notOtherwiseAddressed : Bool
  /-- Art. 42(2)(c): proportionate. -/
  proportionate : Bool
  /-- Art. 42(2)(d): authorities of other Member States significantly affected consulted. -/
  othersConsulted : Bool
  /-- Art. 42(2)(e): no discriminatory effect on services from another Member State. -/
  nonDiscriminatory : Bool
  /-- Art. 42(2)(f): serious threat to the physical agricultural market. -/
  agriThreat : Bool
  /-- Art. 42(2)(f): agricultural bodies properly consulted. -/
  agriConsulted : Bool
  deriving DecidableEq, Repr

/-- Art. 42(2): all conditions are met. -/
def ncaConditionsMet (c : NcaConditions) : Bool :=
  c.concern && c.notOtherwiseAddressed && c.proportionate && c.othersConsulted &&
    c.nonDiscriminatory && (!c.agriThreat || c.agriConsulted)

/-- Art. 42(3): notification not less than one month before the measure takes effect. -/
def ncaNoticeInTime (notified effect : Date) : Bool := decide (notified.addMonths 1 ≤ effect)

/-- Art. 42(4): an urgent provisional measure. -/
structure UrgentMeasure where
  /-- Art. 42(4): hour (counted from any origin) of the written notice. -/
  noticeHour : Nat
  /-- Art. 42(4): hour at which the measure takes effect. -/
  effectHour : Nat
  /-- Art. 42(4): a one-month notification would not adequately address the concern. -/
  monthInadequate : Bool
  /-- Art. 42(4): first day of the provisional measure. -/
  start : Date
  /-- Art. 42(4): last day of the provisional measure. -/
  finish : Date
  deriving DecidableEq, Repr

/-- Art. 42(4): the provisional measure is lawful: conditions met, a one-month period clearly
    inadequate, at least 24 hours' notice, at most three months. -/
def urgentLawful (c : NcaConditions) (u : UrgentMeasure) : Bool :=
  ncaConditionsMet c && u.monthInadequate && decide (u.noticeHour + 24 ≤ u.effectHour) &&
    decide (u.finish ≤ u.start.addMonths 3)

/-- Art. 42(4): less than 24 hours' notice is never enough. -/
theorem urgent_needs_24h (c : NcaConditions) (u : UrgentMeasure)
    (h : u.effectHour < u.noticeHour + 24) : urgentLawful c u = false := by
  have : ¬ (u.noticeHour + 24 ≤ u.effectHour) := by omega
  simp [urgentLawful, this]

/-- Art. 42(6): the measure must be revoked once the conditions no longer apply. -/
def mustRevoke (c : NcaConditions) : Bool := !ncaConditionsMet c

/-- Arts. 40(5) and 41(5): an ESMA or EBA measure applies only to action taken after it takes
    effect (day numbers). -/
def measureApplies (effectDay actionDay : Nat) : Bool := decide (effectDay ≤ actionDay)

/-- Art. 42(5): a national measure applies only to actions taken after the publication of the
    notice (day numbers). -/
def ncaMeasureApplies (noticePublishedDay actionDay : Nat) : Bool :=
  decide (noticePublishedDay ≤ actionDay)

end EuLaw.Finance.MiFIR
