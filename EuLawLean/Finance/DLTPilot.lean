import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.Markets

/-!
# DLT Pilot Regime Regulation (EU) 2022/858 (partial)

Regulation (EU) 2022/858 of the European Parliament and of the Council of 30 May 2022 on a pilot
regime for market infrastructures based on distributed ledger technology, and amending
Regulations (EU) No 600/2014 and (EU) No 909/2014 and Directive 2014/65/EU, OJ L 151, 2.6.2022,
p. 1, ELI http://data.europa.eu/eli/reg/2022/858/oj.

## Version used

Original text 32022R0858, retrieved from CELLAR on 11 December 2026. CELLAR records no amending
act and no corrigendum, and links no judgment of the Court of Justice to the act; none is cited.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(5) to (7), (10): the three DLT market infrastructures: DLT MTF (trading only), DLT SS
  (settlement, initial recording or safekeeping), DLT TSS (both).
* Art. 3(1): admission or recording only if, at that moment, (a) shares of an issuer with a
  (tentative) market capitalisation of less than EUR 500 million; (b) bonds, other securitised
  debt (including depositary receipts) or money market instruments with an issue size of less
  than EUR 1 billion, excluding those embedding a derivative or with a structure hard to
  understand; (c) units of collective investment undertakings covered by Art. 25(4)(a)(iv) of
  Directive 2014/65/EU with assets under management of less than EUR 500 million. Second
  subparagraph: corporate bonds of issuers whose market capitalisation did not exceed
  EUR 200 million at issuance are excluded from the calculation of the (b) threshold.
* Art. 3(2): the aggregate market value may not exceed EUR 6 billion at the admission or initial
  recording of a new instrument; an admission that would make the aggregate reach EUR 6 billion
  is refused.
* Art. 3(3): once the aggregate has reached EUR 9 billion the transition strategy of Art. 7(7)
  is activated and notified in the monthly report.
* Art. 3(4): monthly average aggregate market value: average of the daily closing prices times
  the number of instruments with the same ISIN; used for (2) and (3).
* Art. 3(6): the competent authority may set lower thresholds than (1) and (2); a lower (2)
  threshold lowers (3) commensurately. Art. 3(7): MAR applies to instruments on a DLT MTF or TSS.
* Art. 4(1) to (5): a DLT MTF is subject to MiFIR and MiFID II except exemptions from
  Art. 53(3) MiFID II (natural and legal persons dealing on own account, conditions (a) to (g))
  and Art. 26 MiFIR (transaction reporting, with records and direct access for the authorities);
  each exemption proportionate and limited to the DLT MTF; (5) mutatis mutandis to a CSD
  operating a DLT TSS.
* Art. 5(1) to (11): a CSD operating a DLT SS is subject to CSDR except exemptions under
  (2) book entry and securities accounts, (3) Arts. 6 and 7 CSDR, (4) outsourcing of a core
  service, (5) further participants, (6) Arts. 33 to 35 CSDR, (7) Art. 39 CSDR (settlement no
  later than the second business day after the trade), (8) Art. 40 CSDR (delivery versus
  payment; central bank money where practical and available; Title IV CSDR disapplied for a
  credit institution while the aggregate does not exceed EUR 6 billion), (9) Arts. 50, 51 and
  53 CSDR (with a duty to give access to other DLT SS and TSS operators); (10) proportionate and
  limited to the DLT SS; (11) mutatis mutandis to an investment firm or market operator
  operating a DLT TSS.
* Art. 6(1): an investment firm or market operator operating a DLT TSS is subject to MiFIR and
  MiFID II and, mutatis mutandis, CSDR except Arts. 9, 16, 17, 18, 20, 26, 27, 28, 31, 42, 43,
  44, 46 and 47; Art. 6(2): a CSD operating a DLT TSS is subject to CSDR and, mutatis mutandis,
  to the MTF rules except Arts. 5 to 13 MiFID II.
* Art. 7(6): liability for lost funds, collateral or instruments up to the market value of the
  asset lost, unless an external event beyond reasonable control; Art. 7(8) and (9): best
  efforts to agree a takeover with an MTF operator or a CSD; CSD answers within three months and
  may deny only for disorderly markets or systemic risk, never for loss of market share;
  Art. 7(10): arrangements in place within five years of the grant.
* Arts. 8(1), 9(1), 10(1): who may apply (investment firm or market operator for a DLT MTF, CSD
  for a DLT SS, any of them for a DLT TSS).
* Arts. 8(6), 9(6), 10(7): completeness assessed within 30 working days of receipt;
  Arts. 8(7), 9(7), 10(8): ESMA's non-binding opinion within 30 calendar days of receiving the
  copy; for a DLT SS or TSS also the CSDR Art. 12 authorities within 30 calendar days.
* Arts. 8(9), 9(9), 10(9): decision within 90 working days of receipt of a complete application,
  extendable for a simultaneous application by up to the period of Art. 7(3) MiFID II or
  Art. 17(8) CSDR.
* Arts. 8(10), 9(10), 10(10): refusal grounds (a) to (c); Arts. 8(11), 9(11), 10(11): validity
  throughout the Union for up to six years from issuance, stating exemptions, compensatory
  measures and lower thresholds; Arts. 8(12), 9(12), 10(12): withdrawal grounds (a) to (f).
* Art. 11(1): a material change to the business plan is notified at least four months before
  it is planned; Art. 11(4): a report every six months from the date of the specific permission.
* Art. 12(2): competent authority of a market operator: Member State of its registered office,
  or of its head office if it has none.
* Art. 14(1): ESMA report by 24 March 2026; Art. 14(2): Commission report within three months of
  receipt, possibly proposing an extension of up to three years. Art. 15: first ESMA interim
  report by 24 March 2024.
* Art. 18(2) (Art. 93(3a) MiFID II): transposition of the new Art. 4(1)(15) MiFID II by
  23 March 2023, extendable by at most six months for Member States whose legislative procedures
  take more than nine months and that notified the Commission by 23 March 2023.
* Art. 19: entry into force on the twentieth day following publication (OJ of 2 June 2022:
  22 June 2022); application from 23 March 2023, except Arts. 8(5), 9(5), 10(6) and 17 from
  22 June 2022 and Art. 16 from 4 July 2021.

## Assumptions

* Amounts are in euro cents. Market capitalisation, issue size and assets are taken as given at
  the moment of admission or recording (Art. 3(1)); the tentative market capitalisation is
  treated like the actual one.
* Art. 3(1), second subparagraph: a corporate bond of an issuer whose market capitalisation did
  not exceed EUR 200 million at issuance is not subject to the EUR 1 billion issue-size limit;
  the exclusion of instruments embedding a derivative or a complex structure still applies.
* Art. 3(2): the test at admission is whether the monthly average (Art. 3(4)(a)) plus the market
  value of the new instrument stays strictly below the threshold ("reaching" is barred). The
  value of the new instrument is an input.
* Art. 3(3) says "reached" (so at least EUR 9 billion triggers the activation duty), while
  Arts. 7(7)(a) and 8(12)(e), 9(12)(e), 10(12)(e) say "exceeded". The withdrawal ground (e) is
  modelled literally (strictly above), so an operator at exactly the threshold that has not
  activated breaches Art. 3(3) without falling under ground (e).
* Arts. 8(12)(d), 9(12)(d), 10(12)(d): "exceeded the threshold referred to in Article 3(2)" is
  read as having admitted or recorded a new instrument that took the aggregate strictly above
  the threshold, consistently with ground (e). An admission that makes the aggregate exactly
  reach the threshold breaches Art. 3(2) without falling under ground (d). Art. 3(2) is a
  point-in-time test, so a passive increase of the aggregate (price movements) is no ground for
  withdrawal; it only freezes new admissions and, from the Art. 3(3) threshold, triggers the
  transition strategy.
* Art. 3(6): "commensurately lowered" is read as the same ratio: the transition threshold is
  three halves of the aggregate threshold (EUR 9 billion for EUR 6 billion), rounded down.
* Art. 5(8), second subparagraph: the alternatives to central bank money (CSD account,
  commercial bank money, e-money tokens) are read as available only where central bank money is
  not practical and available. The EUR 6 billion of the third subparagraph is not lowered under
  Art. 3(6), which concerns Art. 3(1) and (2) only.
* Art. 5(7)(a): the second business day after the trade is counted on a holiday calendar given
  as a list (`Markets.addBusinessDays`). It is a condition of the Art. 39 CSDR exemption only;
  the CSDR settlement cycle of Art. 5(2) CSDR is not among the exemptable provisions.
* Working days (Arts. 8(6), 8(9) and parallels) follow Regulation 1182/71 with a holiday list
  (`addWorkingDays`), the day of receipt not counted; calendar-day and month periods use
  `periodEnd` (Art. 3(4) of 1182/71 moves an end on a non-working day).
* Arts. 8(9), 9(9), 10(9): the extension for a simultaneous application runs from the end of the
  90 working days, for at most the number of months of the other regime, given as a parameter.
  MiFID II Art. 7(3) gives six months (modelled in `EuLaw.Finance.MiFID.decisionDeadline`);
  Art. 17(8) CSDR was not read in this run.
* Arts. 8(11), 9(11), 10(11) and 7(10): the six-year validity and the five-year deadline are
  counted in calendar months from the date of issuance or grant (`Date.addMonths`), not moved
  to a working day.
* Qualitative conditions (good repute, proportionality, compensatory measures, refusal and
  withdrawal grounds (a), (b), (f)) are Boolean inputs.
* No end date for the pilot regime is modelled: the text provides only for reports and a
  possible extension (Art. 14).

Not modelled: Art. 1 (subject matter), Art. 7(1) to (5) (business plan, rules, IT and
safekeeping duties beyond Booleans), Art. 11(2), (3), (5), (6) (cooperation with ESMA),
Art. 12(1) and (3) (designation through MiFID II and CSDR), Art. 13 (notification of
authorities), Art. 16 (amendment of MiFIR open access) and Art. 17 (CSDR settlement
discipline), except their dates of application.
-/

namespace EuLaw.Finance.DLTPilot

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments
  (addWorkingDays addWorkingDays_mono addWorkingDays_mono_start le_addWorkingDays)

/-- Amounts in euro cents (Art. 3 thresholds are in euro). -/
def eur (n : Nat) : Nat := n * 100

/-- EUR million, in cents (Art. 3). -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Art. 2: the three DLT market infrastructures -/

/-- Art. 2(5): a DLT market infrastructure is a DLT MTF (point 6), a DLT SS (point 7) or a DLT TSS
    (point 10). -/
inductive Infrastructure where
  /-- Art. 2(6): an MTF that only admits DLT financial instruments to trading. -/
  | mtf
  /-- Art. 2(7): a settlement system for DLT financial instruments with initial recording or
      safekeeping. -/
  | ss
  /-- Art. 2(10): a DLT MTF or DLT SS combining the services of both. -/
  | tss
  deriving DecidableEq, Repr

/-- Art. 2(6) and (10): the infrastructure admits instruments to trading. -/
def Infrastructure.trades : Infrastructure → Bool
  | .mtf | .tss => true
  | .ss => false

/-- Art. 2(7) and (10): the infrastructure settles transactions. -/
def Infrastructure.settles : Infrastructure → Bool
  | .ss | .tss => true
  | .mtf => false

/-- Art. 2(10): only a DLT TSS both trades and settles. -/
theorem trades_and_settles_iff (i : Infrastructure) : (i.trades && i.settles) = true ↔ i = .tss := by
  cases i <;> decide

/-- Art. 3(7): Regulation (EU) No 596/2014 (MAR) applies to instruments admitted to trading on a
    DLT MTF or a DLT TSS. -/
def marApplies (i : Infrastructure) : Bool := i.trades

/-- Arts. 2(18) to (20) and 8(1), 9(1), 10(1): the kinds of operator. -/
inductive Operator where
  /-- An investment firm authorised under Directive 2014/65/EU. -/
  | investmentFirm
  /-- A market operator authorised to operate a regulated market. -/
  | marketOperator
  /-- A central securities depository authorised under Regulation (EU) No 909/2014. -/
  | csd
  deriving DecidableEq, Repr

/-- Arts. 8(1), 9(1) and 10(1): who may apply for a specific permission. -/
def mayApply : Infrastructure → Operator → Bool
  | .mtf, .csd => false
  | .mtf, _ => true
  | .ss, .csd => true
  | .ss, _ => false
  | .tss, _ => true

/-- Arts. 4(1), 5(1) and 6: the base regimes, as (MTF rules of MiFIR and MiFID II, CSDR). -/
def baseRegimes : Infrastructure → Bool × Bool
  | .mtf => (true, false)
  | .ss => (false, true)
  | .tss => (true, true)

/-- Art. 6(1)(b): the CSDR articles that do not apply to an investment firm or market operator
    operating a DLT TSS. -/
def csdrExceptedForFirmTss : List Nat := [9, 16, 17, 18, 20, 26, 27, 28, 31, 42, 43, 44, 46, 47]

/-- Art. 6(1)(b): whether CSDR article `n` applies, mutatis mutandis, to an investment firm or
    market operator operating a DLT TSS (before exemptions). -/
def csdrAppliesToFirmTss (n : Nat) : Bool := !csdrExceptedForFirmTss.contains n

/-- Art. 6(2)(b): whether MiFID II article `n` applies, mutatis mutandis, to a CSD operating a
    DLT TSS (Arts. 5 to 13 excepted). -/
def mifidAppliesToCsdTss (n : Nat) : Bool := !(decide (5 ≤ n) && decide (n ≤ 13))

/-! ## Art. 3: limitations on the instruments -/

/-- Art. 3(1) and (2): the thresholds applying to an infrastructure, in cents. -/
structure Thresholds where
  /-- Art. 3(1)(a): market capitalisation of a share issuer. -/
  share : Nat
  /-- Art. 3(1)(b): issue size of a bond or money market instrument. -/
  debt : Nat
  /-- Art. 3(1)(c): assets under management of a fund. -/
  fund : Nat
  /-- Art. 3(2): aggregate market value. -/
  aggregate : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the statutory thresholds, EUR 500 million, EUR 1 billion, EUR 500 million
    and EUR 6 billion. -/
def statutory : Thresholds := ⟨mio 500, mio 1000, mio 500, mio 6000⟩

/-- Art. 3(1), second subparagraph: EUR 200 million of market capitalisation at issuance. -/
def smallIssuerCap : Nat := mio 200

/-- Art. 3(6): a competent authority may only set lower thresholds. -/
def Thresholds.lowerOnly (t : Thresholds) : Bool :=
  decide (t.share ≤ statutory.share) && decide (t.debt ≤ statutory.debt) &&
    decide (t.fund ≤ statutory.fund) && decide (t.aggregate ≤ statutory.aggregate)

/-- Art. 3(3) with Art. 3(6): the transition threshold, commensurate with the aggregate
    threshold (three halves of it, see Assumptions). -/
def Thresholds.transition (t : Thresholds) : Nat := t.aggregate * 3 / 2

/-- Art. 3(3): the statutory transition threshold is EUR 9 billion. -/
theorem statutory_transition : statutory.transition = mio 9000 := by decide

/-- Art. 3(3): the transition threshold is never below the aggregate threshold. -/
theorem aggregate_le_transition (t : Thresholds) : t.aggregate ≤ t.transition := by
  unfold Thresholds.transition; omega

/-- Art. 3(1)(a) to (c): a DLT financial instrument, with the figures at the moment of admission
    or recording. -/
inductive Instrument where
  /-- Point (a): a share; the issuer's (tentative) market capitalisation. -/
  | share (issuerMarketCap : Nat)
  /-- Point (b): a bond, other securitised debt or money market instrument; its issue size, the
      issuer's market capitalisation at issuance if it is a corporate bond (`none` otherwise),
      and whether it embeds a derivative or a structure hard to understand. -/
  | debt (issueSize : Nat) (corporateIssuerCap : Option Nat) (complex : Bool)
  /-- Point (c): a unit of a collective investment undertaking; whether it is covered by
      Art. 25(4)(a)(iv) of Directive 2014/65/EU, and its assets under management. -/
  | fundUnit (covered : Bool) (assets : Nat)
  /-- Any other financial instrument (derivatives, for instance). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1), second subparagraph: a corporate bond of an issuer whose market capitalisation did
    not exceed EUR 200 million at issuance. -/
def smallCorporate : Option Nat → Bool
  | some cap => decide (cap ≤ smallIssuerCap)
  | none => false

/-- Art. 3(1): the instrument may be admitted to trading or recorded (strict "less than"). -/
def eligible (t : Thresholds) : Instrument → Bool
  | .share cap => decide (cap < t.share)
  | .debt size corp complex => !complex && (smallCorporate corp || decide (size < t.debt))
  | .fundUnit covered assets => covered && decide (assets < t.fund)
  | .other => false

/-- Art. 3(6): an instrument eligible under lower thresholds is eligible under the statutory
    ones. -/
theorem eligible_of_lower {t : Thresholds} (h : t.lowerOnly = true) {i : Instrument}
    (he : eligible t i = true) : eligible statutory i = true := by
  simp only [Thresholds.lowerOnly, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  cases i with
  | share c =>
    simp only [eligible, decide_eq_true_eq] at he ⊢; omega
  | debt s c x =>
    simp only [eligible, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at he ⊢
    obtain ⟨hx, hc | hs⟩ := he
    · exact ⟨hx, Or.inl hc⟩
    · exact ⟨hx, Or.inr (by omega)⟩
  | fundUnit b a =>
    simp only [eligible, Bool.and_eq_true, decide_eq_true_eq] at he ⊢
    exact ⟨he.1, by omega⟩
  | other => simp [eligible] at he

/-- Art. 3(1)(b): an instrument embedding a derivative is never eligible, whatever its size. -/
theorem complex_debt_ineligible (t : Thresholds) (s : Nat) (c : Option Nat) :
    eligible t (.debt s c true) = false := by
  simp [eligible]

/-- Art. 3(4): one ISIN in the month: daily closing prices (cents) and number of instruments. -/
structure Line where
  /-- The daily closing prices of the month. -/
  closes : List Nat
  /-- The number of instruments traded or recorded with that ISIN. -/
  quantity : Nat
  deriving Repr

/-- Art. 3(4): the average of the daily closing prices times the number of instruments, rounded
    down. -/
def Line.value (l : Line) : Nat :=
  if l.closes.length = 0 then 0 else l.closes.sum * l.quantity / l.closes.length

/-- Art. 3(4): the monthly average aggregate market value, summed over the ISINs. -/
def monthlyAverage (ls : List Line) : Nat := (ls.map Line.value).sum

/-- Art. 3(2) and 3(4)(a): a new instrument of market value `newValue` may be admitted or
    recorded only if the aggregate stays strictly below the threshold. -/
def mayAdmit (t : Thresholds) (average newValue : Nat) : Bool :=
  decide (average + newValue < t.aggregate)

/-- Art. 3(3) and 3(4)(b): the transition strategy must be activated. -/
def mustActivate (t : Thresholds) (average : Nat) : Bool := decide (t.transition ≤ average)

/-- Art. 3(2): an admission that would reach the threshold is refused. -/
theorem not_mayAdmit_of_reach (t : Thresholds) (a v : Nat) (h : t.aggregate ≤ a + v) :
    mayAdmit t a v = false := by
  simp only [mayAdmit, decide_eq_false_iff_not]; omega

/-- Art. 3(2): a lower monthly average never turns an admission away. -/
theorem mayAdmit_anti (t : Thresholds) {a b : Nat} (hab : a ≤ b) (v : Nat)
    (h : mayAdmit t b v = true) : mayAdmit t a v = true := by
  simp only [mayAdmit, decide_eq_true_eq] at h ⊢; omega

/-- Art. 3(2) and (3): the duty to activate the transition strategy only arises after new
    admissions are frozen. -/
theorem activate_implies_frozen (t : Thresholds) (a v : Nat) (h : mustActivate t a = true) :
    mayAdmit t a v = false := by
  have := aggregate_le_transition t
  simp only [mustActivate, decide_eq_true_eq] at h
  exact not_mayAdmit_of_reach t a v (by omega)

/-- Art. 3(2) and (3): the three bands of the aggregate market value. -/
inductive Band where
  /-- Below the Art. 3(2) threshold: new instruments may be admitted if the total stays below. -/
  | admitting
  /-- At or above the Art. 3(2) threshold: no new admission or recording. -/
  | frozen
  /-- At or above the Art. 3(3) threshold: transition strategy to be activated. -/
  | transition
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 3(3): the band of a monthly average. -/
def band (t : Thresholds) (average : Nat) : Band :=
  if t.transition ≤ average then .transition
  else if t.aggregate ≤ average then .frozen else .admitting

/-! ## Arts. 4 to 6: exemptions and their conditions -/

/-- Arts. 4(2), 4(3) and 5(2) to (9): the exemptions that may be requested. -/
inductive Exemption where
  /-- Art. 4(2): persons dealing on own account admitted as members (Art. 53(3) MiFID II). -/
  | membership
  /-- Art. 4(3): Art. 26 MiFIR (transaction reporting). -/
  | txReporting
  /-- Art. 5(2): Art. 2(1)(4), (9), (28), Arts. 3, 37 and 38 CSDR (book entry, accounts). -/
  | bookEntry
  /-- Art. 5(3): Arts. 6 and 7 CSDR (settlement discipline). -/
  | settlementDiscipline
  /-- Art. 5(4): Art. 19 CSDR, as regards outsourcing a core service only. -/
  | outsourcing
  /-- Art. 5(5): participants beyond Art. 2(f) of Directive 98/26/EC. -/
  | participants
  /-- Art. 5(6): Arts. 33, 34 and 35 CSDR (participation, transparency, communication). -/
  | access
  /-- Art. 5(7): Art. 39 CSDR (settlement finality). -/
  | finality
  /-- Art. 5(8): Art. 40 CSDR (cash settlement). -/
  | cashSettlement
  /-- Art. 5(9): Arts. 50, 51 and 53 CSDR (links and access). -/
  | links
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): the exemptions from the MTF rules (the others are from CSDR, Art. 5). -/
def Exemption.mtfSide : Exemption → Bool
  | .membership | .txReporting => true
  | _ => false

/-- Arts. 5(2)(b), 5(6) and 5(7): the exemptions for which the CSD must propose compensatory
    measures. -/
def Exemption.needsCompensatory : Exemption → Bool
  | .bookEntry | .access | .finality => true
  | _ => false

/-- Arts. 4(2), (3), (5), 5(2) to (9), (11) and 6: which exemptions an operator may obtain for an
    infrastructure. -/
def available (i : Infrastructure) (o : Operator) (e : Exemption) : Bool :=
  match i with
  | .mtf => mayApply .mtf o && e.mtfSide
  | .ss => mayApply .ss o && !e.mtfSide
  | .tss => mayApply .tss o

/-- Art. 4: a DLT MTF never obtains a CSDR exemption. -/
theorem mtf_no_csdr_exemption (o : Operator) (e : Exemption) (h : e.mtfSide = false) :
    available .mtf o e = false := by
  simp [available, h]

/-- Arts. 4(5), 5(11) and 6: every exemption is open to every operator of a DLT TSS. -/
theorem tss_all_exemptions (o : Operator) (e : Exemption) : available .tss o e = true := by
  cases o <;> rfl

/-- Art. 4(2)(a) to (g): a person dealing on own account to be admitted as a member. -/
structure Member where
  /-- (a) sufficient good repute. -/
  goodRepute : Bool
  /-- (b) trading ability, competence and experience, including knowledge of DLT. -/
  competent : Bool
  /-- (c) a market maker on the DLT MTF. -/
  marketMaker : Bool
  /-- (d) uses a high-frequency algorithmic trading technique there. -/
  highFrequency : Bool
  /-- (e) provides direct electronic access to others. -/
  directElectronicAccess : Bool
  /-- (f) deals on own account when executing client orders. -/
  dealsOwnWhenExecuting : Bool
  /-- (g) informed consent, informed of the risks. -/
  informedConsent : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (g): all conditions met. -/
def Member.admissible (m : Member) : Bool :=
  m.goodRepute && m.competent && !m.marketMaker && !m.highFrequency &&
    !m.directElectronicAccess && !m.dealsOwnWhenExecuting && m.informedConsent

/-- Art. 5(5)(a) to (c): a further participant in a DLT SS. -/
structure Participant where
  /-- (a) sufficient good repute. -/
  goodRepute : Bool
  /-- (b) ability, competence, experience and knowledge of settlement, DLT and risk. -/
  competent : Bool
  /-- (c) informed consent to the pilot regime. -/
  informedConsent : Bool
  deriving DecidableEq, Repr

/-- Art. 5(5): all conditions met. -/
def Participant.admissible (p : Participant) : Bool := p.goodRepute && p.competent && p.informedConsent

/-- Art. 5(2): the conditions for the book-entry exemption. -/
structure BookEntryCase where
  /-- (a) securities accounts or book-entry form incompatible with the DLT used. -/
  incompatible : Bool
  /-- (b)(i) the instruments are recorded on the distributed ledger. -/
  onLedger : Bool
  /-- (b)(ii) number of instruments of the issue recorded by the CSD. -/
  recordedByCsd : Nat
  /-- (b)(ii) number of instruments of the issue on the distributed ledger. -/
  onLedgerCount : Nat
  /-- (b)(iii) records allowing segregation without delay. -/
  segregation : Bool
  /-- (b)(iv) overdrafts, debit balances or improper creation or deletion allowed. -/
  overdrafts : Bool
  deriving DecidableEq, Repr

/-- Art. 5(7): the settlement facts for the Art. 39 CSDR exemption (day numbers). -/
structure FinalityCase where
  /-- Day of conclusion of the trade. -/
  tradeDay : Nat
  /-- Day of settlement. -/
  settleDay : Nat
  /-- (b) the rules of the settlement system are public. -/
  rulesPublic : Bool
  /-- (c) and third subparagraph: risks of non-designation under Directive 98/26/EC mitigated. -/
  nonDesignationMitigated : Bool
  deriving DecidableEq, Repr

/-- Art. 5(8), second subparagraph: the means of settlement of payments. -/
inductive CashLeg where
  /-- Central bank money, including in tokenised form. -/
  | centralBankMoney
  /-- The account of the CSD under Title IV CSDR. -/
  | csdAccount
  /-- Commercial bank money, including in tokenised form. -/
  | commercialBankMoney
  /-- E-money tokens. -/
  | eMoneyToken
  deriving DecidableEq, Repr

/-- Art. 5(8), second subparagraph: central bank money where practical and available, otherwise
    the alternatives (see Assumptions). -/
def cashLegPermitted (cbmAvailable : Bool) : CashLeg → Bool
  | .centralBankMoney => true
  | _ => !cbmAvailable

/-- Art. 5(8), third subparagraph: Title IV CSDR does not apply to a credit institution providing
    commercial bank money settlement while the aggregate does not exceed EUR 6 billion. -/
def titleIVDisapplied (aggregateAtRecording : Nat) : Bool := decide (aggregateAtRecording ≤ mio 6000)

/-- Art. 5(9), second subparagraph: an exempted CSD gives other DLT SS or TSS operators access
    unless the competent authority prohibits it. -/
def mustGiveAccess (exempted prohibited : Bool) : Bool := exempted && !prohibited

/-- Arts. 4(2), 4(3), 5(2) to (9): the facts supporting a request for one exemption. -/
inductive Evidence where
  /-- Art. 4(2): the persons to be admitted. -/
  | membership (members : List Member)
  /-- Art. 4(3): records with the Art. 26(3) MiFIR details kept, and direct and immediate access
      for the competent authorities as regulatory observer participants. -/
  | txReporting (records directAccess : Bool)
  /-- Art. 5(2). -/
  | bookEntry (c : BookEntryCase)
  /-- Art. 5(3)(a) confirmation of transaction details and (b) settlement fails prevented or
      addressed. -/
  | settlementDiscipline (confirmation failsHandled : Bool)
  /-- Art. 5(4): outsourcing of a core service only, and Art. 19 CSDR incompatible with the DLT. -/
  | outsourcing (coreServiceOnly incompatible : Bool)
  /-- Art. 5(5): the further participants. -/
  | participants (ps : List Participant)
  /-- Art. 5(6)(a) public fair criteria for participation, (b) public prices and fees. -/
  | access (publicCriteria publicPrices : Bool)
  /-- Art. 5(7). -/
  | finality (c : FinalityCase)
  /-- Art. 5(8): delivery versus payment, means of payment, whether central bank money is
      practical and available. -/
  | cashSettlement (dvp : Bool) (leg : CashLeg) (cbmAvailable : Bool)
  /-- Art. 5(9): DLT incompatible with legacy systems, or access at disproportionate cost. -/
  | links (incompatibleLegacy disproportionateCost : Bool)
  deriving Repr

/-- Arts. 4 and 5: the exemption the evidence supports. -/
def Evidence.exemption : Evidence → Exemption
  | .membership _ => .membership
  | .txReporting .. => .txReporting
  | .bookEntry _ => .bookEntry
  | .settlementDiscipline .. => .settlementDiscipline
  | .outsourcing .. => .outsourcing
  | .participants _ => .participants
  | .access .. => .access
  | .finality _ => .finality
  | .cashSettlement .. => .cashSettlement
  | .links .. => .links

/-- Art. 5(7)(a): the latest settlement day, the second business day after the trade. -/
def finalityCeiling (hol : List Date) (tradeDay : Nat) : Nat := Markets.addBusinessDays hol tradeDay 2

/-- Arts. 4(2), 4(3), 5(2) to (9): the specific conditions of the exemption are met. -/
def Evidence.conditionsMet (hol : List Date) : Evidence → Bool
  | .membership ms => ms.all Member.admissible
  | .txReporting r a => r && a
  | .bookEntry c => c.incompatible && c.onLedger && decide (c.recordedByCsd = c.onLedgerCount) &&
      c.segregation && !c.overdrafts
  | .settlementDiscipline c f => c && f
  | .outsourcing o i => o && i
  | .participants ps => ps.all Participant.admissible
  | .access c p => c && p
  | .finality c => decide (c.settleDay ≤ finalityCeiling hol c.tradeDay) && c.rulesPublic &&
      c.nonDesignationMitigated
  | .cashSettlement dvp leg cbm => dvp && cashLegPermitted cbm leg
  | .links i d => i || d

/-- Arts. 4(4) and 5(10): a request for an exemption, with its justification. -/
structure Request where
  /-- The facts for the exemption requested. -/
  evidence : Evidence
  /-- (a) proportionate to, and justified by, the use of DLT. -/
  proportionate : Bool
  /-- (b) limited to the DLT infrastructure, not extended to other MTFs or settlement systems. -/
  limited : Bool
  /-- Arts. 4(1)(c), 5(1)(c), 5(2)(b), 5(6), 5(7): compensatory measures proposed. -/
  compensatory : Bool
  deriving Repr

/-- Arts. 4 to 6: the competent authority may grant the exemption. -/
def Request.grantable (hol : List Date) (i : Infrastructure) (o : Operator) (r : Request) : Bool :=
  available i o r.evidence.exemption && r.proportionate && r.limited &&
    r.evidence.conditionsMet hol && (!r.evidence.exemption.needsCompensatory || r.compensatory)

/-- Arts. 4 to 6: a grantable exemption is one available to that operator and infrastructure. -/
theorem grantable_available {hol : List Date} {i : Infrastructure} {o : Operator} {r : Request}
    (h : r.grantable hol i o = true) : available i o r.evidence.exemption = true := by
  simp only [Request.grantable, Bool.and_eq_true] at h
  exact h.1.1.1.1

/-- Arts. 4(4)(a) and 5(10)(a): no exemption without proportionality. -/
theorem grantable_proportionate {hol : List Date} {i : Infrastructure} {o : Operator}
    {r : Request} (h : r.grantable hol i o = true) : r.proportionate = true := by
  simp only [Request.grantable, Bool.and_eq_true] at h
  exact h.1.1.1.2

/-- Art. 4(2)(c): a market maker is never admitted under the exemption. -/
theorem marketMaker_not_admissible (m : Member) (h : m.marketMaker = true) :
    m.admissible = false := by
  simp [Member.admissible, h]

/-- Art. 5(7)(a) and Art. 5(2) CSDR (`Markets.CSDR`): the CSDR intended settlement date is never
    later than the DLT ceiling of the second business day. -/
theorem csdr_isd_le_finalityCeiling (hol : List Date) (trade : Date) :
    Markets.CSDR.latestISD hol trade ≤ finalityCeiling hol trade.toDays := by
  unfold Markets.CSDR.latestISD finalityCeiling Markets.CSDR.cycle
  split
  · exact Nat.le_refl _
  · exact Markets.addBusinessDays_mono hol _ (by decide)

/-- Art. 5(8): central bank money is always a permitted means of payment. -/
theorem cbm_always_permitted (b : Bool) : cashLegPermitted b .centralBankMoney = true := rfl

/-! ## Arts. 8 to 10: specific permission -/

/-- Arts. 8(6), 9(6), 10(7): the last day to assess completeness, 30 working days after
    receipt (day number). -/
def completenessDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 30

/-- Arts. 8(7), 9(7), 10(8): ESMA's (and, for a DLT SS or TSS, the CSDR Art. 12 authorities')
    opinion within 30 calendar days of receiving the copy (day number). -/
def opinionDeadline (hol : List Date) (copyReceived : Date) : Nat :=
  periodEnd hol copyReceived (.days 30)

/-- Arts. 9(7) and 10(8), fourth subparagraph: the CSDR Art. 12 authorities give an opinion for a
    DLT SS or TSS, not for a DLT MTF. -/
def relevantAuthoritiesOpinion (i : Infrastructure) : Bool := i.settles

/-- Arts. 8(9), 9(9), 10(9): the decision within 90 working days of receipt of a complete
    application (day number). -/
def decisionDeadline (hol : List Date) (complete : Date) : Nat :=
  addWorkingDays hol complete.toDays 90

/-- Arts. 8(9), 9(9), 10(9): the latest decision day, extended for a simultaneous application by
    up to `otherMonths` (MiFID II Art. 7(3) or CSDR Art. 17(8)). -/
def latestDecision (hol : List Date) (complete : Date) (simultaneous : Bool)
    (otherMonths : Nat) : Nat :=
  if simultaneous then periodEnd hol (Date.ofDays (decisionDeadline hol complete)) (.months otherMonths)
  else decisionDeadline hol complete

/-- Art. 7(3) MiFID II, as modelled in `EuLaw.Finance.MiFID.decisionDeadline`: six months. -/
def mifidAuthorisationMonths : Nat := 6

/-- Arts. 8(6) and 8(9): the completeness check ends no later than the 90 working days would
    from the same day. -/
theorem completeness_le_decision (hol : List Date) (d : Date) :
    completenessDeadline hol d ≤ decisionDeadline hol d :=
  addWorkingDays_mono hol _ (by decide)

/-- Art. 8(9): at least 90 calendar days for the decision. -/
theorem decisionDeadline_ge (hol : List Date) (d : Date) : d.toDays + 90 ≤ decisionDeadline hol d :=
  le_addWorkingDays hol _ _

/-- Art. 8(9): a later complete application never has an earlier deadline. -/
theorem decisionDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    decisionDeadline hol a ≤ decisionDeadline hol b :=
  addWorkingDays_mono_start hol h 90

/-- Art. 8(9), second sentence: the extension never shortens the period. -/
theorem decision_le_latest (hol : List Date) (d : Date) (s : Bool) (m : Nat) :
    decisionDeadline hol d ≤ latestDecision hol d s m := by
  unfold latestDecision
  generalize decisionDeadline hol d = n
  cases s with
  | false => simp only [Bool.false_eq_true, ↓reduceIte]; exact Nat.le_refl _
  | true =>
    simp only [↓reduceIte]
    obtain ⟨hv, he⟩ := Date.ofDays_spec n
    have h1 := Date.toDays_le_addMonths hv m
    have h2 := lastDay_le_periodEnd hol (Date.ofDays n) (.months m)
    simp only [Period.lastDay] at h2
    omega

/-- Arts. 8(10), 9(10), 10(10): grounds for refusal. -/
structure RefusalGrounds where
  /-- (a) significant risks to investor protection, market integrity or financial stability not
      properly addressed. -/
  unaddressedRisks : Bool
  /-- (b) circumvention of legal or regulatory requirements. -/
  circumvention : Bool
  /-- (c) the operator will not comply, or let users comply, with applicable law. -/
  cannotComply : Bool
  deriving DecidableEq, Repr

/-- Arts. 8(10), 9(10), 10(10): the permission must be refused. -/
def RefusalGrounds.mustRefuse (g : RefusalGrounds) : Bool :=
  g.unaddressedRisks || g.circumvention || g.cannotComply

/-- Arts. 8(11), 9(11), 10(11): the maximum validity, six years, in months. -/
def maxValidityMonths : Nat := 72

/-- Arts. 8(11), 9(11), 10(11): a specific permission. -/
structure Permission where
  /-- The infrastructure. -/
  infra : Infrastructure
  /-- The operator. -/
  operator : Operator
  /-- Date of issuance. -/
  issued : Date
  /-- Validity in months. -/
  months : Nat
  /-- Exemptions granted. -/
  exemptions : List Exemption
  /-- Thresholds, possibly lowered under Art. 3(6). -/
  thresholds : Thresholds
  deriving Repr

/-- Arts. 3(6), 8(1), 8(11) and parallels: who may hold it, at most six years, only lower
    thresholds, only available exemptions. -/
def Permission.wellFormed (p : Permission) : Bool :=
  mayApply p.infra p.operator && decide (p.months ≤ maxValidityMonths) && p.thresholds.lowerOnly &&
    p.exemptions.all (available p.infra p.operator)

/-- Art. 8(11): the last day of validity. -/
def Permission.expiry (p : Permission) : Date := p.issued.addMonths p.months

/-- Art. 8(11): the permission is valid on `d`. -/
def Permission.validOn (p : Permission) (d : Date) : Bool := decide (p.issued ≤ d) && decide (d ≤ p.expiry)

/-- Arts. 8(12), 9(12), 10(12)(c) and (d): an admission or initial recording, with the monthly
    average before it and the market value of the new instrument. -/
structure Admission where
  /-- The instrument admitted or recorded. -/
  instrument : Instrument
  /-- The monthly average aggregate market value used under Art. 3(4)(a). -/
  average : Nat
  /-- The market value of the new instrument. -/
  value : Nat
  deriving Repr

/-- Arts. 3(1) and 3(2): the admission complied with Art. 3. -/
def Admission.lawful (t : Thresholds) (a : Admission) : Bool :=
  eligible t a.instrument && mayAdmit t a.average a.value

/-- Arts. 8(12), 9(12), 10(12): the facts relevant to withdrawal. -/
structure Conduct where
  /-- (a) a flaw whose risk outweighs the benefits of the experiment. -/
  flaw : Bool
  /-- (b) breach of the conditions attached to the exemptions. -/
  breachedConditions : Bool
  /-- (c) and (d): the admissions and recordings made. -/
  admissions : List Admission
  /-- (e): the current monthly average aggregate market value. -/
  average : Nat
  /-- (e): whether the transition strategy was activated. -/
  transitionActivated : Bool
  /-- (f) misleading information or material omission. -/
  misleading : Bool
  deriving Repr

/-- Arts. 8(12), 9(12), 10(12)(a) to (f): the permission or exemptions must be withdrawn. -/
def Conduct.mustWithdraw (t : Thresholds) (c : Conduct) : Bool :=
  c.flaw || c.breachedConditions ||
    c.admissions.any (fun a => !eligible t a.instrument) ||
    c.admissions.any (fun a => decide (t.aggregate < a.average + a.value)) ||
    (decide (t.transition < c.average) && !c.transitionActivated) || c.misleading

/-- Arts. 3 and 8(12): with lawful admissions, no flaw, breach or misleading information and an
    activated transition strategy, a passive rise of the aggregate is no ground for withdrawal. -/
theorem passive_growth_no_withdrawal (t : Thresholds) (c : Conduct) (hf : c.flaw = false)
    (hb : c.breachedConditions = false) (hm : c.misleading = false)
    (ha : c.admissions.all (Admission.lawful t) = true) (hact : c.transitionActivated = true) :
    c.mustWithdraw t = false := by
  simp only [List.all_eq_true, Admission.lawful, Bool.and_eq_true, mayAdmit,
    decide_eq_true_eq] at ha
  simp only [Conduct.mustWithdraw, hf, hb, hm, hact, Bool.false_or, Bool.not_true,
    Bool.and_false, Bool.or_false]
  simp only [Bool.or_eq_false_iff, List.any_eq_false, Bool.not_eq_true', Bool.not_eq_false,
    decide_eq_true_eq]
  exact ⟨fun a h => (ha a h).1, fun a h => by have := (ha a h).2; omega⟩

/-- Art. 3(2) against Art. 8(12)(d): an admission that makes the aggregate exactly reach
    EUR 6 billion breaches Art. 3(2), but ground (d) ("exceeded") does not apply. -/
theorem reach_cap_not_ground_d :
    mayAdmit statutory (mio 5900) (mio 100) = false ∧
      (Conduct.mustWithdraw statutory
        ⟨false, false, [⟨.share (mio 450), mio 5900, mio 100⟩], mio 6000, false, false⟩) = false := by
  decide

/-- Arts. 3, 5(8) and 8(12): non-vacuity witness, a lawful admission and a grantable request. -/
theorem nonvacuous :
    Admission.lawful statutory ⟨.share (mio 450), mio 5500, mio 100⟩ = true ∧
      Request.grantable [] .ss .csd ⟨.cashSettlement true .centralBankMoney true, true, true, false⟩ =
        true := by
  decide

/-- Art. 3(3) against Art. 8(12)(e): at exactly the transition threshold the duty to activate
    applies, but ground (e) ("exceeded") does not. -/
theorem reached_not_exceeded :
    mustActivate statutory (mio 9000) = true ∧
      (Conduct.mustWithdraw statutory ⟨false, false, [], mio 9000, false, false⟩) = false := by
  decide

/-- Art. 3(2) against Art. 5(8): at EUR 6 billion Title IV CSDR is still disapplied, yet no new
    instrument may be admitted. -/
theorem sixBillion_boundary :
    titleIVDisapplied (mio 6000) = true ∧ mayAdmit statutory (mio 5000) (mio 1000) = false := by
  decide

/-! ## Art. 7: liability, transition and takeover arrangements -/

/-- Art. 7(6), first subparagraph: liability for a lost asset, up to its market value, none for
    an unavoidable external event beyond reasonable control. -/
def liability (loss marketValue : Nat) (externalEvent : Bool) : Nat :=
  if externalEvent then 0 else min loss marketValue

/-- Art. 7(6): liability never exceeds the market value of the asset lost. -/
theorem liability_le_marketValue (l v : Nat) (e : Bool) : liability l v e ≤ v := by
  unfold liability; split <;> omega

/-- Art. 7(8) and (9): the counterparty of the takeover arrangements. -/
inductive Takeover where
  /-- Art. 7(8): an investment firm or market operator operating an MTF. -/
  | mtfOperator
  /-- Art. 7(9): a CSD operating a securities settlement system. -/
  | csd
  deriving DecidableEq, Repr

/-- Art. 7(8) and (9): with whom best efforts must be made; `onlySpecific`: only permitted under
    Art. 8(2) or 9(2); `intendsFull`: the transition strategy announces a full authorisation. -/
def takeoverDuties (i : Infrastructure) (o : Operator) (onlySpecific intendsFull : Bool) :
    List Takeover :=
  match i, o with
  | .mtf, .csd => []
  | .mtf, _ => if onlySpecific && !intendsFull then [.mtfOperator] else []
  | .ss, .csd => if onlySpecific && !intendsFull then [.csd] else []
  | .ss, _ => []
  | .tss, .csd => [.mtfOperator]
  | .tss, _ => [.csd]

/-- Art. 7(9), second subparagraph: the CSD answers within three months of receipt. -/
def takeoverAnswerDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 3)

/-- Art. 7(9), second subparagraph: reasons for denying a takeover request. -/
inductive DenialReason where
  /-- Effect on the smooth and orderly functioning of the financial markets. -/
  | disorderlyMarkets
  /-- Systemic risk. -/
  | systemicRisk
  /-- Loss of market share. -/
  | lossOfMarketShare
  /-- Any other reason. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(9), second subparagraph: the denial is lawful. -/
def denialLawful : DenialReason → Bool
  | .disorderlyMarkets | .systemicRisk => true
  | _ => false

/-- Art. 7(10): arrangements in place within five years of the grant, or earlier if the
    competent authority so requires. -/
def arrangementsDeadline (granted : Date) (earlier : Option Date) : Date :=
  match earlier with
  | some e => if e < granted.addMonths 60 then e else granted.addMonths 60
  | none => granted.addMonths 60

/-- Arts. 7(10) and 8(11): five years from the grant never fall after six years. -/
theorem fiveYears_le_sixYears {d : Date} (hd : d.Valid) : d.addMonths 60 ≤ d.addMonths 72 := by
  show (d.addMonths 60).toDays ≤ (d.addMonths 72).toDays
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd 60) (Date.addMonths_valid hd 72)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + 60) / 12)
    ((d.year * 12 + (d.month - 1) + 60) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  omega

/-! ## Art. 11: notifications and reports -/

/-- Art. 11(1), third subparagraph: a material change to the business plan is notified at least
    four months before it is planned. -/
def changeNoticeTimely (notified planned : Date) : Bool := decide (notified.addMonths 4 ≤ planned)

/-- Art. 11(4): the `n`-th report (from 0) is due six months times `n + 1` after the date of the
    specific permission. -/
def reportDue (issued : Date) (n : Nat) : Date := issued.addMonths (6 * (n + 1))

/-! ## Art. 12(2): competent authority of a market operator -/

/-- Art. 12(2): the Member State of the registered office or, without one, of the head office. -/
def marketOperatorState {α : Type} (registeredOffice : Option α) (headOffice : α) : α :=
  registeredOffice.getD headOffice

/-! ## Arts. 14, 15 and 18: reports and transposition -/

/-- Art. 14(1): ESMA's report to the Commission by 24 March 2026. -/
def esmaReportDue : Date := ⟨2026, 3, 24⟩

/-- Art. 14(2): the Commission reports within three months of receipt of ESMA's report. -/
def commissionReportDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 14(2)(a): an extension of the pilot regime for at most three further years. -/
def extensionWithinLimit (years : Nat) : Bool := decide (years ≤ 3)

/-- Art. 15: the first ESMA interim report by 24 March 2024. -/
def firstInterimReport : Date := ⟨2024, 3, 24⟩

/-- Art. 18(2), Art. 93(3a) MiFID II: transposition of Art. 4(1)(15) by 23 March 2023. -/
def transpositionDate : Date := ⟨2023, 3, 23⟩

/-- Art. 18(2), Art. 93(3a) second subparagraph: the extension of at most six months, for a
    Member State whose procedures take more than nine months and which notified by 23 March 2023. -/
def transpositionDeadline (procedureMonths : Nat) (notified : Option Date) : Date :=
  match notified with
  | some n => if 9 < procedureMonths && decide (n ≤ transpositionDate) then transpositionDate.addMonths 6
      else transpositionDate
  | none => transpositionDate

/-! ## Art. 19: entry into force and application -/

/-- Art. 19(1): publication in the Official Journal, OJ L 151, 2.6.2022. -/
def published : Date := ⟨2022, 6, 2⟩

/-- Art. 19(1): entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 19(1): in force on 22 June 2022. -/
theorem inForce_eq : inForce = ⟨2022, 6, 22⟩ := by decide

/-- Art. 19(2): groups of provisions with their own dates of application. -/
inductive Provision where
  /-- Art. 19(2)(b): Art. 16 (MiFIR open access). -/
  | art16
  /-- Art. 19(2)(a): Art. 17 (CSDR settlement discipline). -/
  | art17
  /-- Art. 19(2)(a): Arts. 8(5), 9(5), 10(6) (ESMA forms and templates). -/
  | esmaTemplates
  /-- Art. 19(2): all the other provisions. -/
  | general
  deriving DecidableEq, Repr

/-- Art. 19(2): the date of application. -/
def appliesFrom : Provision → Date
  | .art16 => ⟨2021, 7, 4⟩
  | .art17 | .esmaTemplates => ⟨2022, 6, 22⟩
  | .general => ⟨2023, 3, 23⟩

/-- Art. 19(2): the provision applies on `d`. -/
def applicable (p : Provision) (d : Date) : Bool := decide (appliesFrom p ≤ d)

/-- Art. 19(2)(b): counterexample to "no provision applies before entry into force": Art. 16
    applies from 4 July 2021, before 22 June 2022. -/
theorem art16_before_inForce : appliesFrom .art16 < inForce := by decide

/-- Art. 19(2)(a): Arts. 17, 8(5), 9(5) and 10(6) apply from entry into force. -/
theorem art17_from_inForce : appliesFrom .art17 = inForce := by decide

/-- Art. 19(2): the general date of application follows entry into force. -/
theorem inForce_lt_general : inForce < appliesFrom .general := by decide

end EuLaw.Finance.DLTPilot
