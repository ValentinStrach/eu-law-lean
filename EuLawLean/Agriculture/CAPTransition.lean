import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Agriculture.RuralDevelopment
import EuLawLean.Agriculture.CAP.DirectPayments

/-!
# CAP transitional Regulation (EU) 2020/2220 (years 2021 and 2022)

Regulation (EU) 2020/2220 of the European Parliament and of the Council of 23 December 2020
laying down certain transitional provisions for support from the EAFRD and from the EAGF in the
years 2021 and 2022 and amending Regulations (EU) No 1305/2013, (EU) No 1306/2013 and (EU)
No 1307/2013 as regards resources and application in the years 2021 and 2022 and Regulation (EU)
No 1308/2013 as regards resources and the distribution of such support in respect of the years
2021 and 2022 (OJ L 437, 28.12.2020, p. 1), ELI <http://data.europa.eu/eli/reg/2020/2220/oj>,
consolidated version 02020R2220-20241223,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02020R2220-20241223>, retrieved from
CELLAR in December 2026. Amendment checked: M1 Regulation (EU) 2024/3242 of 19 December 2024
(OJ L, 2024/3242, 23.12.2024), which inserted the second subparagraph of Art. 1(2), Art. 2(5) and
Arts. 6a to 6e (support after natural disasters from 1 January 2024). It is included in the
consolidated version; CELLAR records no later amending act. CELLAR links no judgment of the Court
of Justice to this Regulation, and none is cited. Pending proposals were not checked against their
text; none is modelled.

Amounts are in euro cents (`RuralDevelopment.eur`, EUR 1 = 100) and shares in basis points
(`RuralDevelopment.pct`, 1 % = 100) unless a definition says otherwise. Member States are
`EuLaw.Institutions.MemberState`; the annex tables are kept as lists in the protocol order of the
Annexes (Belgium to Sweden).

Reuse: Arts. 7 and 8 amend Regulations 1305/2013 and 1306/2013. The amended rules of Regulation
1305/2013 (commitment periods of Arts. 28(5), 29(3), 33(2), the phasing-out of Art. 31(5), the
thresholds of Arts. 38(3) and 39(1), the Art. 39b lump sums, the Art. 58a allocation and the
EURI rates of Annex II) are already modelled in `EuLaw.Agriculture.RuralDevelopment` from the
consolidated text of that Regulation; this module links to them and adds the figures that only
this Regulation sets out (Annex I Part Two, Annex Ia, Arts. 51(2), 75 and 78). The direct payments
of Regulation 1307/2013 as amended by Art. 9 are the regime for claim years 2021 and 2022; from
2023 the CAP Strategic Plans Regulation 2021/2115 applies (`EuLaw.Agriculture.CAP.DirectPayments`),
whose `keptPart` is reused for the Art. 14 transfers between pillars. The CMO modules
(`EuLaw.Agriculture.CMO.*`) model intervention, marketing standards, contracts and exceptional
measures, none of which Art. 10 touches; the wine, fruit and vegetables, olive oil, hops and
apiculture rules of Art. 10 are modelled here.

## Checked figures and rules
* Art. 1(1): the 2014-2020 period of Art. 26(1) of Regulation 1303/2013 is extended until
  31 December 2022 for EAFRD programmes. Art. 1(2): at least the same overall share of the EAFRD
  contribution for Art. 59(6) measures; by derogation (M1) a decrease is allowed when funds are
  reallocated to Art. 6a and Art. 18(1)(b) measures, not beyond the amounts reallocated, at most
  15 percentage points of the share planned at the time of the extension, and not below the
  Art. 59(6) minimum; the same decrease in points may apply to the Art. 58a(2) resources without
  reallocation.
* Art. 2(2): deadlines of Arts. 50(1), 51(1), 57(2), 65(2) and (4) and 76 of Regulation
  1303/2013 extended by two years (eligibility end 31 December 2023 becomes 31 December 2025).
  Art. 2(3): 2023 targets read as 2025 targets. Art. 2(4): synthesis report by 31 December 2027.
  Art. 2(5) (M1): operations completed before the application may be selected under Art. 6a,
  Art. 18(1)(b) or Art. 24(1)(d) for a natural disaster on or after 1 January 2024.
* Art. 3: transitional expenditure of Regulation 1310/2013 and Delegated Regulation 807/2014,
  conditions (a) to (d).
* Art. 4: capacity building and preparatory actions for future CLLD strategies.
* Art. 5: payment entitlements allocated before 1 January 2020 are legal and regular from
  1 January 2021 at their 2020 value on 31 December 2020; under Art. 24(6) of Regulation 1307/2013
  a Member State may choose 1 January 2020 and the 2019 value; not for factually incorrect
  applications unless the error could not reasonably have been detected.
* Art. 6: expenditure eligible for the 2023-2027 EAFRD from 1 January 2023.
* Art. 6a (M1): lump sum for natural disasters recognised on or after 1 January 2024 destroying
  at least 30 % of production or potential (also through plant health measures under Regulation
  2016/2031); farmers, forest holders (not State forest managed by the State), SMEs in Annex I or
  cotton processing and marketing (not fishery products) and forest SMEs; approved by 30 June
  2025, paid by 31 December 2025, at most EUR 42 000 per beneficiary. Art. 6b: an Art. 13 measure,
  EAFRD contribution up to 100 %, at most 10 % of the 2021-2022 EAFRD contribution. Art. 6c: a
  whole area gravely affected by a severe natural disaster may be considered affected. Arts. 6d
  and 6e: implementing acts under the examination procedure, Rural Development Committee for
  points (a) to (c), Committee on the Agricultural Funds for point (d).
* Art. 7 (amending Regulation 1305/2013): Art. 51(2), 5 % technical assistance for Member States
  with less than EUR 1 800 million of 2014-2020 support; Art. 58(1), EUR 26 896 831 880 for
  2021-2022; Art. 58a, EURI resources EUR 8 070 486 840 (2021: EUR 2 387 718 000; 2022:
  EUR 5 682 768 840), at least 37 % for Art. 33 and Art. 59(5) and (6) measures, at least 55 %
  for Arts. 17, 19, 20 and 35 measures (with the two-way derogation of Art. 58a(5), second
  subparagraph), technical assistance up to 4 % (5 %) and 0.25 % at the Commission's initiative;
  Art. 59(4)(ea), 100 %; Art. 75(1), annual implementation reports by 30 June until 2026; Art. 78,
  ex post evaluation by 31 December 2026; Annex I Part Two and Annex Ia, per Member State.
* Art. 8 (amending Regulation 1306/2013): Art. 25, agricultural reserve EUR 400 million (2011
  prices) for each of 2021 and 2022; Art. 35(5), no pre-financing for the 2021-2022 allocation or
  the EURI resources; Arts. 37(1) and 38(2), accounts and automatic de-commitment six months after
  the final eligibility date.
* Art. 9 (amending Regulation 1307/2013): notification dates 19 February 2021 and 1 August 2021
  (Arts. 11(6), 14(1) and (2), 22(2), 23(6), 29, 36(4), 41(1), 42(1), 49(1), 51(1), 53(1) and
  (6)); Art. 14(1), up to 15 % of the 2021 and 2022 ceilings to the EAFRD; Art. 14(2), up to 15 %
  (25 % for BG, EE, ES, LV, LT, PL, PT, RO, SK, FI, SE) of the EAFRD amounts to direct payments;
  Arts. 22(2) and 36(4), increase up to 3 %; Art. 25(11) and (12), internal convergence towards the
  2020 unit value; Art. 36(1), SAPS continues; Art. 37, transitional national aid in 2021 and 2022,
  50 % in 2020 to 2022; Art. 51(1), young farmer payment at most 2 %; Art. 58(3), cotton reference
  amounts; Annex III, the 2021 and 2022 columns of Annexes II and III of Regulation 1307/2013.
* Art. 10 (amending Regulation 1308/2013): Art. 29, olive oil work programmes from 1 April 2021
  end on 31 December 2022, Union financing; Art. 33(1), fruit and vegetables operational
  programmes; Art. 55(1), apiculture programmes extended to 31 December 2022; Art. 58(2), hops,
  Germany; Art. 62(3), wine authorisations expiring in 2020 valid until 31 December 2021 and no
  penalty if the producer renounces by 28 February 2021; Art. 68, conversion of planting rights
  until 31 December 2022 and expiry by 31 December 2025; Art. 167a, olive oil marketing rules;
  Art. 211(3), income tax averaging; Art. 214a, Finland; Annex IV, the wine budget limits of
  Annex VI.
* Art. 11: in force on the day following publication (29 December 2020); Art. 9(5) and
  Art. 10(5) apply from 1 January 2020; the EURI points of Art. 7 enter into force with the EURI
  Regulation 2020/2094 and apply from 1 January 2021.

## Assumptions
* Annex III: the amending Annex adds unlabelled columns to Annexes II (thousand EUR) and III
  (million EUR) of Regulation 1307/2013. The rows are read in protocol order (Belgium to Sweden,
  27 rows), the order of those Annexes. Corroboration: `cotton_rows` proves that the net ceiling
  exceeds the national ceiling by more than EUR 100 000 exactly in rows 2, 8, 9 and 22, the cotton
  states of Art. 58(3) (Bulgaria, Greece, Spain, Portugal) in that order.
* Art. 1(2): shares and the reallocated amounts are compared in basis points of the EAFRD
  contribution; the Art. 59(6) minimum is 30 %.
* Art. 58a(5): whether meeting both the 55 % threshold and non-regression is impossible ("to the
  extent necessary") is an input.
* Art. 6b(3): the 2021-2022 EAFRD contribution used as the base is an input (whether it includes
  the EURI resources is not settled by the text).
* Art. 6a(4) and (7) (targeting the most affected and taking other support into account) and
  Art. 3 conditions are Boolean inputs.
* Art. 8 (Arts. 37(1) and 38(2) of Regulation 1306/2013): "six months after" 31 December 2025 is
  computed with `Date.addMonths` (30 June 2026).
* Art. 9(6): the Art. 25(11) decision is notified for 2020 and 2021 by 19 February 2021; the
  Art. 25(12) decision exists only for 2021 and 2022.
* Art. 9(17): cotton yields are inputs in kilograms per hectare, the reference amounts are per
  tonne.
* Annex IV: a dash is encoded as 0 (no support programme); the United Kingdom row (2014 only) is
  not kept since the United Kingdom is not in `MemberState`.
* Art. 11: the entry into force of the EURI Regulation 2020/2094 is an input.
-/

namespace EuLaw.Agriculture.CAPTransition

open EuLaw.Time
open EuLaw.Institutions (MemberState)
open EuLaw.Agriculture.RuralDevelopment (eur pct)

/-- Helper for the Annexes: sum of a list of amounts. -/
def listSum (l : List Nat) : Nat := l.foldr (· + ·) 0

/-- Helper for the Annexes: the Member States in protocol order, the order of Annexes I, Ia,
Regulation 1307/2013 Annexes II and III, and Annex VI of Regulation 1308/2013. -/
def protocolOrder : List MemberState :=
  [.belgium, .bulgaria, .czechia, .denmark, .germany, .estonia, .ireland, .greece, .spain,
   .france, .croatia, .italy, .cyprus, .latvia, .lithuania, .luxembourg, .hungary, .malta,
   .netherlands, .austria, .poland, .portugal, .romania, .slovenia, .slovakia, .finland, .sweden]

/-- Helper for the Annexes: row of a Member State in protocol order (0-based). -/
def protocolIndex : MemberState → Nat
  | .belgium => 0 | .bulgaria => 1 | .czechia => 2 | .denmark => 3 | .germany => 4
  | .estonia => 5 | .ireland => 6 | .greece => 7 | .spain => 8 | .france => 9 | .croatia => 10
  | .italy => 11 | .cyprus => 12 | .latvia => 13 | .lithuania => 14 | .luxembourg => 15
  | .hungary => 16 | .malta => 17 | .netherlands => 18 | .austria => 19 | .poland => 20
  | .portugal => 21 | .romania => 22 | .slovenia => 23 | .slovakia => 24 | .finland => 25
  | .sweden => 26

/-- Helper for the Annexes: `protocolIndex` is the position in `protocolOrder`. -/
theorem protocolIndex_spec :
    protocolOrder.all (fun s => protocolOrder.idxOf s == protocolIndex s) = true := by decide

/-- Helper for the Annexes: the entry of a Member State in a table in protocol order. -/
def row (table : List Nat) (s : MemberState) : Nat := table.getD (protocolIndex s) 0

/-! ## Art. 11: entry into force and application -/

/-- Art. 11: publication in OJ L 437 of 28 December 2020. -/
def published : Date := ⟨2020, 12, 28⟩

/-- Art. 11, first paragraph: entry into force on the day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 11, first paragraph: the Regulation entered into force on 29 December 2020. -/
theorem inForce_eq : inForce = ⟨2020, 12, 29⟩ := by decide

/-- Art. 11: groups of provisions with their own dates. -/
inductive Provision where
  /-- Art. 9(5) (Art. 25(11) of Regulation 1307/2013) and Art. 10(5) (Art. 62(3) of Regulation
  1308/2013). -/
  | retroactive
  /-- Art. 7, points 12, 13(a), 17 and 18 (the EURI provisions of Regulation 1305/2013). -/
  | euri
  /-- Every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11, first and third paragraphs: entry into force; the date of entry into force of the
EURI Regulation 2020/2094 is an input. -/
def entryIntoForceOf (euriInForce : Date) : Provision → Date
  | .euri => euriInForce
  | _ => inForce

/-- Art. 11, second and third paragraphs: date of application. -/
def applicationOf : Provision → Date
  | .retroactive => ⟨2020, 1, 1⟩
  | .euri => ⟨2021, 1, 1⟩
  | .other => inForce

/-- Art. 11, second paragraph: Art. 9(5) and Art. 10(5) apply before the Regulation entered into
force. -/
theorem retroactive_before_inForce : applicationOf .retroactive < inForce := by decide

/-! ## Art. 1: extension of the programmes -/

/-- Art. 1(1): end of the period of Art. 26(1) of Regulation 1303/2013 before the extension. -/
def originalEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 1(1): the period of EAFRD programmes is extended until 31 December 2022. -/
def extendedEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 1(1): a day falls within the extended duration of an EAFRD programme. -/
def inProgrammePeriod (d : Date) : Bool :=
  decide ((⟨2014, 1, 1⟩ : Date) ≤ d) && decide (d ≤ extendedEnd)

/-- Art. 1(1): the extension adds exactly two years. -/
theorem extension_two_years : extendedEnd = originalEnd.addMonths 24 := by decide

/-- Art. 59(6) of Regulation 1305/2013, referred to in Art. 1(2): the minimum share for
environment and climate measures, 30 %. -/
def environmentMinimum : Nat := pct 30

/-- Art. 1(2): shares of the EAFRD contribution reserved for Art. 59(6) measures, in basis
points. -/
structure RingFence where
  /-- Share planned when the programme was extended (Art. 1(2), second subparagraph). -/
  planned : Nat
  /-- Share after the transitional amendment of the programme. -/
  amended : Nat
  /-- EAFRD amounts reallocated to Art. 6a and Art. 18(1)(b) measures, as a share. -/
  reallocated : Nat
  deriving DecidableEq, Repr

/-- Art. 1(2): at least the same share, or a decrease bounded by the reallocation, by 15
percentage points and by the Art. 59(6) minimum. -/
def RingFence.lawful (r : RingFence) : Bool :=
  decide (r.planned ≤ r.amended) ||
    (decide (r.planned - r.amended ≤ r.reallocated) && decide (r.planned - r.amended ≤ pct 15) &&
      decide (environmentMinimum ≤ r.amended))

/-- Art. 1(2): a lawful amendment never cuts more than 15 percentage points. -/
theorem ringFence_floor (r : RingFence) (h : r.lawful = true) : r.planned ≤ r.amended + 1500 := by
  simp only [RingFence.lawful, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [environmentMinimum, RuralDevelopment.pct] at h
  rcases h with h | ⟨⟨h1, h2⟩, h3⟩ <;> omega

/-- Art. 1(2): without reallocation to Art. 6a or Art. 18(1)(b) measures, no decrease. -/
theorem ringFence_noReallocation (r : RingFence) (h0 : r.reallocated = 0) (h : r.lawful = true) :
    r.planned ≤ r.amended := by
  simp only [RingFence.lawful, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [environmentMinimum, RuralDevelopment.pct] at h
  rcases h with h | ⟨⟨h1, h2⟩, h3⟩ <;> omega

/-- Art. 1(2): a lawful amendment never goes below the Art. 59(6) minimum when the planned share
was above it. -/
theorem ringFence_minimum (r : RingFence) (hp : 3000 ≤ r.planned) (h : r.lawful = true) :
    3000 ≤ r.amended := by
  simp only [RingFence.lawful, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [environmentMinimum, RuralDevelopment.pct] at h
  rcases h with h | ⟨⟨h1, h2⟩, h3⟩ <;> omega

/-- Art. 1(2): non-vacuity: from 45 % to 33 % with 12 points reallocated is lawful; to 25 % is
not (below the minimum and beyond 15 points). -/
theorem ringFence_witness :
    RingFence.lawful ⟨4500, 3300, 1200⟩ = true ∧ RingFence.lawful ⟨4500, 2500, 2500⟩ = false ∧
    RingFence.lawful ⟨4500, 3300, 1000⟩ = false := by decide

/-- Art. 1(2), second subparagraph, last sentence: within the Art. 58a(2) resources, the share
for Art. 59(6) measures may fall by the same number of points as the programme share, without
any reallocation of those resources. -/
def euriShareLawful (r : RingFence) (plannedEuri amendedEuri : Nat) : Bool :=
  decide (plannedEuri ≤ amendedEuri) ||
    (r.lawful && decide (plannedEuri - amendedEuri ≤ r.planned - r.amended))

/-- Art. 1(2): the EURI share never falls by more than 15 points either. -/
theorem euriShare_floor (r : RingFence) (p a : Nat) (h : euriShareLawful r p a = true) :
    p ≤ a + 1500 := by
  simp only [euriShareLawful, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with h | ⟨h1, h2⟩
  · omega
  · have := ringFence_floor r h1
    omega

/-- Art. 1(2): non-vacuity: a programme cut by 10 points lets the EURI share fall by 10 points,
not 11. -/
theorem euriShare_witness :
    euriShareLawful ⟨4000, 3000, 1000⟩ 5000 4000 = true ∧
    euriShareLawful ⟨4000, 3000, 1000⟩ 5000 3900 = false := by decide

/-! ## Art. 2: Regulation 1303/2013 for extended programmes -/

/-- Art. 2(2): the CPR periods and deadlines listed are extended by two years. -/
def extendDeadline (d : Date) : Date := d.addMonths 24

/-- Art. 2(2) with Art. 65(2) of Regulation 1303/2013: last eligibility date of an extended
programme. -/
def eligibilityEnd : Date := extendDeadline Regional.CPR2014.eligibilityEnd

/-- Art. 2(2): eligibility ends on 31 December 2025. -/
theorem eligibilityEnd_eq : eligibilityEnd = ⟨2025, 12, 31⟩ := by decide

/-- Art. 2(3): year of the performance framework targets. -/
def targetYear (extended : Bool) : Nat := if extended then 2025 else 2023

/-- Art. 2(4): the Commission's synthesis report of the ex post evaluations. -/
def synthesisReportDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 2(5): measures under which completed operations may be selected. -/
inductive DisasterMeasure where
  /-- Art. 6a of this Regulation. -/
  | art6a
  /-- Art. 18(1)(b) of Regulation 1305/2013. -/
  | art18_1b
  /-- Art. 24(1)(d) of Regulation 1305/2013. -/
  | art24_1d
  /-- Any other measure: Art. 65(6) of Regulation 1303/2013 applies. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(5): a natural disaster must have occurred on or after 1 January 2024. -/
def disasterStart : Date := ⟨2024, 1, 1⟩

/-- Art. 2(5): an operation completed before the application may be selected. -/
def completedOperationSelectable (m : DisasterMeasure) (disaster : Date) : Bool :=
  m != .other && decide (disasterStart ≤ disaster)

/-! ## Art. 3: transitional expenditure -/

/-- Art. 3: expenditure under Art. 3(1) of Regulation 1310/2013 and Art. 16 of Delegated
Regulation 807/2014. -/
structure TransitionalExpenditure where
  /-- Art. 3(a): provided for in the programme for the transitional years. -/
  inProgramme : Bool
  /-- Art. 3(b): the contribution rate of the corresponding measure is applied. -/
  measureRateApplied : Bool
  /-- Art. 3(c): a commitment under Art. 21(1)(a) and (b), Arts. 28 to 31, 33, 34 or 40. -/
  areaRelated : Bool
  /-- Art. 3(c): the IACS of Art. 67(2) of Regulation 1306/2013 applies and the operations are
  identified. -/
  iacsIdentified : Bool
  /-- Art. 3(d): payments made within the Art. 75 period of Regulation 1306/2013. -/
  paidInPeriod : Bool
  deriving DecidableEq, Repr

/-- Art. 3: eligible for an EAFRD contribution from the 2021 and 2022 allocation. -/
def TransitionalExpenditure.eligible (e : TransitionalExpenditure) (extended : Bool) : Bool :=
  extended && e.inProgramme && e.measureRateApplied &&
    (!e.areaRelated || (e.iacsIdentified && e.paidInPeriod))

/-! ## Art. 4 and Art. 6 -/

/-- Art. 4: the EAFRD may support CLLD capacity building and preparatory actions for the new
framework in extended programmes. -/
def clldPreparationEligible (extended capacityOrPreparatory : Bool) : Bool :=
  extended && capacityOrPreparatory

/-- Art. 6: commitments of the 2014-2022 programmes may be financed by the 2023-2027 EAFRD from
1 January 2023, under conditions of the new framework (an input). -/
def eligibleUnderNewFramework (paid : Date) (conditionsMet : Bool) : Bool :=
  decide ((⟨2023, 1, 1⟩ : Date) ≤ paid) && conditionsMet

/-! ## Art. 5: definitive payment entitlements -/

/-- Art. 5: from when entitlements are legal and regular, and the year whose value counts. -/
structure Definitive where
  /-- First day from which the entitlements are legal and regular. -/
  start : Date
  /-- Calendar year whose value, valid on 31 December of that year, counts. -/
  valueYear : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1), (2) and (4): consolidation of entitlements allocated before 1 January 2020. -/
def definitive (allocated : Date) (usedArt24_6 msDecides factuallyIncorrect undetectable : Bool) :
    Option Definitive :=
  if factuallyIncorrect && !undetectable then none
  else if decide (allocated < (⟨2020, 1, 1⟩ : Date)) then
    if usedArt24_6 && msDecides then some ⟨⟨2020, 1, 1⟩, 2019⟩ else some ⟨⟨2021, 1, 1⟩, 2020⟩
  else none

/-- Art. 5(2): the derogation brings the date forward by one year. -/
theorem definitive_derogation_earlier (a : Date) (ha : a < (⟨2020, 1, 1⟩ : Date)) (u : Bool) :
    definitive a true true false u = some ⟨⟨2020, 1, 1⟩, 2019⟩ ∧
    definitive a false true false u = some ⟨⟨2021, 1, 1⟩, 2020⟩ := by
  have : decide (a < (⟨2020, 1, 1⟩ : Date)) = true := decide_eq_true ha
  simp [definitive, this]

/-! ## Arts. 6a to 6e: natural disasters from 2024 -/

/-- Art. 6a(2): cause of the destruction. -/
inductive Cause where
  /-- A natural disaster within Art. 2(1)(k) of Regulation 1305/2013. -/
  | naturalDisaster
  /-- Measures under Regulation 2016/2031 to eradicate or contain a plant disease or pest. -/
  | plantHealthMeasures
  deriving DecidableEq, Repr

/-- Art. 6a(3): beneficiaries. -/
inductive Applicant where
  | farmer
  /-- Art. 6a(3)(b): forest holders and bodies; State-owned forest managed by the State is
  excluded. -/
  | forestHolder (stateForestManagedByState : Bool)
  /-- Art. 6a(3)(c): SME processing, marketing or developing Annex I TFEU products or cotton. -/
  | agriSME (fisheryProducts : Bool)
  /-- Art. 6a(3)(d): SME processing, mobilising and marketing forest products. -/
  | forestSME
  /-- Anyone else (large enterprises). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6a(3): eligible beneficiary. -/
def Applicant.eligible : Applicant → Bool
  | .farmer => true
  | .forestHolder s => !s
  | .agriSME f => !f
  | .forestSME => true
  | .other => false

/-- Art. 6a(2): at least 30 % of the relevant production or potential destroyed. -/
def destructionThresholdMet (destroyedBps : Nat) : Bool := decide (pct 30 ≤ destroyedBps)

/-- Art. 6a(2): the 30 % threshold is the one of Art. 18(3) of Regulation 1305/2013 for
restoration (`RuralDevelopment.restorationEligible`). -/
theorem threshold_as_restoration (d : Nat) :
    destructionThresholdMet d = RuralDevelopment.restorationEligible true d := by
  simp [destructionThresholdMet, RuralDevelopment.restorationEligible]

/-- Art. 6a(6): at most EUR 42 000 per beneficiary. -/
def maxLumpSum : Nat := eur 42000

/-- Art. 6a(5): applications approved by 30 June 2025. -/
def approvalDeadline : Date := ⟨2025, 6, 30⟩

/-- Art. 6a(5): lump sums paid by 31 December 2025. -/
def paymentDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 6a(5): the approval deadline precedes the payment deadline. -/
theorem approval_before_payment : approvalDeadline < paymentDeadline := by decide

/-- Art. 6a: an application for the exceptional temporary support. -/
structure DisasterClaim where
  /-- Art. 6a(2): formal recognition by the competent public authority. -/
  recognised : Bool
  disaster : Date
  cause : Cause
  /-- Art. 6a(2): share of production or potential destroyed, basis points. -/
  destroyedBps : Nat
  applicant : Applicant
  /-- Art. 6a(4): among the most affected under the national eligibility conditions. -/
  targeted : Bool
  /-- Art. 6a(5): lump sum, cents. -/
  amount : Nat
  approved : Date
  paid : Date
  deriving DecidableEq, Repr

/-- Art. 6a: the lump sum is lawful. -/
def DisasterClaim.lawful (c : DisasterClaim) : Bool :=
  c.recognised && decide (disasterStart ≤ c.disaster) && destructionThresholdMet c.destroyedBps &&
    c.applicant.eligible && c.targeted && decide (c.amount ≤ maxLumpSum) &&
    decide (c.approved ≤ approvalDeadline) && decide (c.paid ≤ paymentDeadline)

/-- Art. 6a(6): a lawful lump sum is at most EUR 42 000. -/
theorem lawful_le_max (c : DisasterClaim) (h : c.lawful = true) : c.amount ≤ eur 42000 := by
  simp only [DisasterClaim.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 6a(2): the 2023 floods are outside the measure, whatever the damage. -/
theorem disaster_2023_excluded (c : DisasterClaim) (h : c.disaster = ⟨2023, 12, 31⟩) :
    c.lawful = false := by
  have : decide (disasterStart ≤ c.disaster) = false := by rw [h]; decide
  simp [DisasterClaim.lawful, this]

/-- Art. 6b(2): EAFRD contribution rate up to 100 %. -/
def maxContributionRate6b : Nat := pct 100

/-- Art. 6b(3): Art. 6a support at most 10 % of the 2021-2022 EAFRD contribution (an input). -/
def withinProgrammeCap (support contribution2122 : Nat) : Bool :=
  decide (10 * support ≤ contribution2122)

/-- Art. 6b(3): the cap scales with the contribution. -/
theorem withinProgrammeCap_mono {s c c' : Nat} (hc : c ≤ c') (h : withinProgrammeCap s c = true) :
    withinProgrammeCap s c' = true := by
  simp only [withinProgrammeCap, decide_eq_true_eq] at *
  omega

/-- Art. 6c: a holding counts as gravely affected (force majeure) if it is, or if it lies in a
well-determined area that the Member State considers wholly affected by a severe disaster. -/
def gravelyAffected (individually inArea msConsidersWholeArea : Bool) : Bool :=
  individually || (inArea && msConsidersWholeArea)

/-- Art. 6d(1): subjects of implementing acts for the Art. 6a measure. -/
inductive Subject where
  | monitoringEvaluation | programmePresentation | annualReports | checksPenalties
  deriving DecidableEq, Repr

/-- Art. 6e: committees assisting the Commission. -/
inductive Committee where
  /-- Art. 84 of Regulation 1305/2013. -/
  | ruralDevelopment
  /-- Art. 103(1) of Regulation 2021/2116. -/
  | agriculturalFunds
  deriving DecidableEq, Repr

/-- Art. 6e(1) and (2): the committee for each subject of Art. 6d(1); all under the examination
procedure of Art. 5 of Regulation 182/2011 (Art. 6d(2)). -/
def committeeFor : Subject → Committee
  | .checksPenalties => .agriculturalFunds
  | _ => .ruralDevelopment

/-! ## Art. 7: Regulation 1305/2013 as amended -/

/-- Annex I, Part Two (Art. 7(16)): breakdown of Union support for 2021, EUR, protocol order. -/
def partTwo2021 : List Nat :=
  [101120350, 344590304, 316532230, 92734249, 1334041136, 107490074, 380590206, 680177956,
   1319414366, 1782336917, 363085794, 1648587531, 29029670, 143490636, 238747895, 15034338,
   509100229, 24406009, 89478781, 635078708, 1612048020, 660145863, 1181006852, 134545025,
   316398138, 432993097, 258769726]

/-- Annex I, Part Two (Art. 7(16)): breakdown of Union support for 2022, EUR, protocol order. -/
def partTwo2022 : List Nat :=
  [82800894, 282162644, 259187708, 75934060, 1092359738, 88016648, 311640628, 556953600,
   1080382825, 1459440070, 297307401, 1349921375, 23770514, 117495173, 195495162, 12310644,
   416869149, 19984497, 73268369, 520024752, 1320001539, 540550620, 967049892, 110170192,
   259077909, 354549956, 211889741]

/-- Annex I, Part Two: technical assistance, EUR, 2021 and 2022. -/
def partTwoTA : Nat × Nat := (36969860, 30272220)

/-- Annex I, Part Two: Union support for a Member State and year, cents. -/
def unionSupport (s : MemberState) (year : Nat) : Nat :=
  if year = 2021 then eur (row partTwo2021 s) else if year = 2022 then eur (row partTwo2022 s)
  else 0

/-- Annex I, Part Two: the EU-27 totals are EUR 14 750 974 100 and EUR 12 078 615 700. -/
theorem partTwo_totals :
    listSum partTwo2021 = 14750974100 ∧ listSum partTwo2022 = 12078615700 := by decide

/-- Art. 58(1), second subparagraph: the Part Two totals with technical assistance equal the
maximum of EUR 26 896 831 880 (`RuralDevelopment.total2021_2022`). -/
theorem partTwo_eq_art58 :
    eur (listSum partTwo2021 + partTwoTA.1 + listSum partTwo2022 + partTwoTA.2) =
      RuralDevelopment.total2021_2022 := by decide

/-- Annex Ia (Art. 7(17)): EURI resources for 2021 by Member State, EUR, protocol order. -/
def annexIa2021 : List Nat :=
  [14246948, 59744633, 54879960, 16078147, 209940765, 18636494, 56130739, 108072886, 212332550,
   256456603, 59666188, 269404179, 3390542, 24878226, 41393810, 2606635, 88267157, 2588898,
   15513719, 101896221, 279494858, 104599747, 204761482, 21684662, 48286370, 61931116, 44865170]

/-- Annex Ia (Art. 7(17)): EURI resources for 2022 by Member State, EUR, protocol order. -/
def annexIa2022 : List Nat :=
  [33907737, 142192228, 130614305, 38265991, 499659020, 44354855, 133591159, 257213470,
   505351469, 610366714, 142005526, 641181947, 8069491, 59210178, 98517267, 6203790, 210075834,
   6161577, 36922650, 242513006, 665197761, 248947399, 487332328, 51609495, 114921561,
   147396056, 106779104]

/-- Annex Ia: technical assistance (0.25 %), EUR, 2021 and 2022. -/
def annexIaTA : Nat × Nat := (5969295, 14206922)

/-- Annex Ia: EURI resources of a Member State for a year, cents. -/
def euriResources (s : MemberState) (year : Nat) : Nat :=
  if year = 2021 then eur (row annexIa2021 s) else if year = 2022 then eur (row annexIa2022 s)
  else 0

/-- Art. 58a(1) and Annex Ia: the Member State amounts plus technical assistance equal the
yearly EURI tranches (`RuralDevelopment.euri2021`, `RuralDevelopment.euri2022`). -/
theorem annexIa_totals :
    eur (listSum annexIa2021 + annexIaTA.1) = RuralDevelopment.euri2021 ∧
    eur (listSum annexIa2022 + annexIaTA.2) = RuralDevelopment.euri2022 := by decide

/-- Art. 58a(7): the Annex Ia technical assistance stays within 0.25 % of the yearly tranche. -/
theorem annexIa_ta_within :
    400 * annexIaTA.1 ≤ 2387718000 ∧ 400 * annexIaTA.2 ≤ 5682768840 := by decide

/-- Helper for Annex I Part Two and Annex Ia: `ta` is 0.25 % of `total` rounded to the nearest
euro. -/
def roundedQuarterPercent (total ta : Nat) : Bool :=
  decide (400 * ta ≤ total + 200) && decide (total ≤ 400 * ta + 200)

/-- Annex I Part Two and Annex Ia: each technical assistance row is 0.25 % of the yearly total,
rounded to the nearest euro (Part Two 2021 is rounded up, so it is not a floor). -/
theorem ta_rounded :
    roundedQuarterPercent 14787943960 partTwoTA.1 = true ∧
    roundedQuarterPercent 12108887920 partTwoTA.2 = true ∧
    roundedQuarterPercent 2387718000 annexIaTA.1 = true ∧
    roundedQuarterPercent 5682768840 annexIaTA.2 = true ∧
    400 * partTwoTA.1 > 14787943960 := by decide

/-- Art. 58a(1): the EURI resources of Annex Ia are about 16 % of the Part Two allocation for
2021 and 47 % for 2022 (shares in basis points, rounded down). -/
theorem euri_share :
    listSum annexIa2021 * 10000 / listSum partTwo2021 = 1614 ∧
    listSum annexIa2022 * 10000 / listSum partTwo2022 = 4693 := by decide

/-- Art. 58a(4) and (5): the allocation of a programme's EURI resources (cents). -/
structure EuriPlan where
  total : Nat
  /-- Art. 58a(4): Art. 33 and Art. 59(5) and (6) measures. -/
  environment : Nat
  /-- Art. 58a(5): Arts. 17, 19, 20 and 35 measures. -/
  economic : Nat
  /-- Art. 58a(6): technical assistance. -/
  technicalAssistance : Nat
  /-- The Art. 51(2) fourth subparagraph applies (5 % instead of 4 %). -/
  smallAllocation : Bool
  /-- Art. 1(2): non-regression of the Art. 59(6) share is respected. -/
  nonRegression : Bool
  /-- Art. 58a(5), second subparagraph: the 55 % threshold and non-regression cannot both be
  met. -/
  conflict : Bool
  deriving DecidableEq, Repr

/-- Art. 58a(4) to (6): at least 37 %, at least 55 % and non-regression (one of the two may
yield when they conflict), technical assistance up to 4 % or 5 %. -/
def EuriPlan.lawful (p : EuriPlan) : Bool :=
  let fiftyFive := decide (55 * p.total ≤ 100 * p.economic)
  decide (37 * p.total ≤ 100 * p.environment) &&
    ((fiftyFive && p.nonRegression) || (p.conflict && (fiftyFive || p.nonRegression))) &&
    decide (100 * p.technicalAssistance ≤ (if p.smallAllocation then 5 else 4) * p.total)

/-- Art. 58a(5): the plan of this module agrees with `RuralDevelopment.EuriAllocation.lawful`
when both duties are met. -/
theorem euriPlan_agrees (t env eco ta : Nat) (small : Bool) :
    EuriPlan.lawful ⟨t, env, eco, ta, small, true, false⟩ =
      RuralDevelopment.EuriAllocation.lawful ⟨t, env, eco, ta, false, small⟩ := by
  simp [EuriPlan.lawful, RuralDevelopment.EuriAllocation.lawful]

/-- Art. 58a(5), second subparagraph: the derogation runs both ways: when they conflict, a plan
meeting 55 % but not non-regression is lawful, which `RuralDevelopment.EuriAllocation` cannot
express. -/
theorem euriPlan_twoWay :
    EuriPlan.lawful ⟨eur 100, eur 40, eur 56, eur 4, false, false, true⟩ = true ∧
    EuriPlan.lawful ⟨eur 100, eur 40, eur 56, eur 4, false, false, false⟩ = false := by decide

/-- Art. 51(2), fourth subparagraph (Art. 7(10)): maximum technical assistance share in percent;
5 % for Member States with less than EUR 1 800 million of 2014-2020 support, after extension. -/
def technicalAssistanceMax (support1420 : Nat) (extended : Bool) : Nat :=
  if extended && decide (support1420 < eur 1800000000) then 5 else 4

/-- Art. 59(4)(ea) (Art. 7(13)(a)): operations funded by EURI resources, 100 %. -/
def euriContributionRate : Nat := pct 100

/-- Art. 75(1) (Art. 7(14)): annual implementation report due by 30 June, 2016 to 2026. -/
def annualReportDeadline (year : Nat) : Option Date :=
  if 2016 ≤ year ∧ year ≤ 2026 then some ⟨year, 6, 30⟩ else none

/-- Art. 75(1): calendar years covered by the report submitted in `year`. -/
def annualReportCovers (year : Nat) : List Nat :=
  if year = 2016 then [2014, 2015] else [year - 1]

/-- Art. 78 (Art. 7(15)): ex post evaluation report submitted by 31 December 2026. -/
def expostDeadline : Date := ⟨2026, 12, 31⟩

/-- Arts. 75 and 78: the last annual report and the ex post evaluation both fall in 2026, before
the Commission's synthesis (Art. 2(4)). -/
theorem reports_in_order :
    annualReportDeadline 2026 = some ⟨2026, 6, 30⟩ ∧ annualReportDeadline 2027 = none ∧
    expostDeadline < synthesisReportDeadline := by decide

/-- Arts. 28(5), 29(3) and 33(2) (Art. 7(2), (3) and (5)): a three-year agri-environment
commitment from 2021 is lawful; a five-year one only under the 2021-2022 derogation
(`RuralDevelopment.commitmentLawful`). -/
theorem commitments_2021 :
    RuralDevelopment.commitmentLawful ⟨.agriEnvClimate, 2021, 3, false, false, false⟩ = true ∧
    RuralDevelopment.commitmentLawful ⟨.agriEnvClimate, 2021, 5, false, false, false⟩ = false ∧
    RuralDevelopment.commitmentLawful ⟨.agriEnvClimate, 2022, 5, false, false, true⟩ = true := by
  decide

/-- Art. 31(5) (Art. 7(4)): phasing-out payments in 2021 and 2022 at most EUR 25 per hectare
(`RuralDevelopment.PhaseOut.lawful`). -/
theorem phaseOut_euro25 :
    RuralDevelopment.PhaseOut.lawful ⟨2019, eur 100, [eur 80, eur 40, eur 25]⟩ true = true ∧
    RuralDevelopment.PhaseOut.lawful ⟨2019, eur 100, [eur 80, eur 40, eur 26]⟩ true = false := by
  decide

/-! ## Art. 8: Regulation 1306/2013 as amended -/

/-- Art. 25 of Regulation 1306/2013 (Art. 8(1)): the amount of the reserve, EUR 400 million in
2011 prices for each of 2021 and 2022. -/
def agriculturalReserve (year : Nat) : Option Nat :=
  if year = 2021 ∨ year = 2022 then some (eur 400000000) else none

/-- Art. 35(5) of Regulation 1306/2013 (Art. 8(3)): no pre-financing for the 2021 and 2022
allocation or the Art. 58a resources of an extended programme. -/
def preFinancingAllowed (extended transitionalOrEuri : Bool) : Bool :=
  !(extended && transitionalOrEuri)

/-- Art. 37(1) of Regulation 1306/2013 (Art. 8(5)): last accounts presented no later than six
months after the final eligibility date. -/
def lastAccountsDeadline : Date := eligibilityEnd.addMonths 6

/-- Art. 38(2) of Regulation 1306/2013 (Art. 8(6)): open commitments without a declaration of
expenditure within six months of the last eligibility date are de-committed. -/
def decommitted (declared : Option Date) : Bool :=
  match declared with
  | none => true
  | some d => decide (eligibilityEnd.addMonths 6 < d)

/-- Arts. 37(1) and 38(2) of Regulation 1306/2013: 30 June 2026. -/
theorem lastAccounts_eq : lastAccountsDeadline = ⟨2026, 6, 30⟩ := by decide

/-! ## Art. 9: Regulation 1307/2013 as amended -/

/-- Art. 9: decisions on direct payments with transitional notification dates. -/
inductive DPDecision where
  /-- Art. 11(6): reduction of payments. -/
  | art11
  /-- Art. 14(1): transfer from direct payments to the EAFRD (calendar years). -/
  | art14_1
  /-- Art. 14(2): transfer from the EAFRD to direct payments (financial years). -/
  | art14_2
  /-- Art. 22(2): increase of the basic payment ceiling. -/
  | art22_2
  /-- Art. 23(6): regional application. -/
  | art23_6
  /-- Art. 25(11) via Art. 29: convergence decision. -/
  | art25_11
  /-- Art. 25(12) via Art. 29: further convergence. -/
  | art25_12
  /-- Art. 36(4): increase of the SAPS ceiling. -/
  | art36_4
  /-- Art. 41(1): redistributive payment. -/
  | art41
  /-- Art. 42(1): greening percentage. -/
  | art42
  /-- Art. 49(1): areas with natural constraints. -/
  | art49
  /-- Art. 51(1): young farmer payment percentage. -/
  | art51
  /-- Art. 53(1): new voluntary coupled support. -/
  | art53_1
  /-- Art. 53(6), third subparagraph: continue or cease voluntary coupled support. -/
  | art53_6
  deriving DecidableEq, Repr

/-- Art. 9: 19 February 2021. -/
def feb19 : Date := ⟨2021, 2, 19⟩

/-- Art. 9: 1 August 2021. -/
def aug1 : Date := ⟨2021, 8, 1⟩

/-- Art. 9: notification date of a decision for a year (financial year for Art. 14(2),
calendar or claim year otherwise). -/
def notificationDeadline : DPDecision → Nat → Option Date
  | .art22_2, y | .art36_4, y | .art51, y =>
    if y = 2021 ∨ y = 2022 then some feb19 else none
  | .art14_2, y => if y = 2022 then some feb19 else if y = 2023 then some aug1 else none
  | .art25_11, y => if y = 2020 ∨ y = 2021 then some feb19 else none
  | .art53_1, y => if y = 2021 then some feb19 else none
  | _, y => if y = 2021 then some feb19 else if y = 2022 then some aug1 else none

/-- Helper for Art. 9: all decisions. -/
def allDecisions : List DPDecision :=
  [.art11, .art14_1, .art14_2, .art22_2, .art23_6, .art25_11, .art25_12, .art36_4, .art41,
   .art42, .art49, .art51, .art53_1, .art53_6]

/-- Art. 9: every transitional notification date is 19 February 2021 or 1 August 2021, and
nothing is set for 2024. -/
theorem deadlines_two_dates :
    allDecisions.all (fun d => [2019, 2020, 2021, 2022, 2023, 2024].all (fun y =>
      match notificationDeadline d y with
      | none => true
      | some x => x == feb19 || x == aug1)) = true ∧
    allDecisions.all (fun d => notificationDeadline d 2024 == none) = true := by decide

/-- Art. 9: for every decision, the date for the later year is never earlier. -/
theorem deadlines_ordered :
    allDecisions.all (fun d => match notificationDeadline d 2021, notificationDeadline d 2022 with
      | some a, some b => decide (a ≤ b)
      | _, _ => true) = true := by decide

/-- Art. 14(1), seventh subparagraph: at most 15 % of the 2021 and 2022 ceilings to the EAFRD. -/
def toEafrdLawful (percent : Nat) : Bool := decide (percent ≤ 15)

/-- Art. 14(1): what remains for direct payments after the transfer, by
`CAP.DirectPayments.keptPart`. -/
def directPaymentsLeft (percent ceiling : Nat) : Nat := CAP.DirectPayments.keptPart percent ceiling

/-- Art. 14(1): a lawful transfer leaves at least 85 % of the ceiling for direct payments. -/
theorem directPaymentsLeft_ge (p c : Nat) (h : toEafrdLawful p = true) :
    c * 85 / 100 ≤ directPaymentsLeft p c := by
  simp only [toEafrdLawful, decide_eq_true_eq] at h
  simp only [directPaymentsLeft, CAP.DirectPayments.keptPart]
  have hm : min p 100 = p := Nat.min_eq_left (by omega)
  rw [hm]
  have hd : c * p / 100 ≤ c * 15 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_left c h)
  omega

/-- Art. 14(2): Member States allowed to transfer up to 25 % to direct payments. -/
def flex25States : List MemberState :=
  [.bulgaria, .estonia, .spain, .latvia, .lithuania, .poland, .portugal, .romania, .slovakia,
   .finland, .sweden]

/-- Art. 14(2): maximum percentage of the EAFRD amounts transferred to direct payments. -/
def toDirectMax (s : MemberState) : Nat := if s ∈ flex25States then 25 else 15

/-- Art. 14(2): lawful only if no Art. 14(1) transfer was decided for those financial years. -/
def toDirectLawful (s : MemberState) (percent : Nat) (art14_1Decided : Bool) : Bool :=
  !art14_1Decided && decide (percent ≤ toDirectMax s)

/-- Art. 14: the two transfers exclude each other. -/
theorem transfers_exclusive (s : MemberState) (p : Nat) : toDirectLawful s p true = false := by
  simp [toDirectLawful]

/-- Arts. 22(2) and 36(4): increase of at most 3 % of the national ceiling after deduction of the
Art. 47(1) amount (greening). -/
def ceilingIncreaseLawful (increase ceiling greening : Nat) : Bool :=
  decide (100 * increase ≤ 3 * (ceiling - greening))

/-- Art. 25(11): national or regional unit value in 2020: the 2020 ceiling minus the reserves,
divided by the entitlements held on 31 December 2019. -/
def unitValue2020 (ceiling reserves entitlements : Nat) : Nat := (ceiling - reserves) / entitlements

/-- Art. 25(11)(a) and (b): a new entitlement value moves towards the unit value without passing
it: low values rise at most to it, high values fall at most to it. -/
def convergenceStepLawful (old new unit : Nat) : Bool :=
  if old < unit then decide (old ≤ new) && decide (new ≤ unit)
  else if unit < old then decide (unit ≤ new) && decide (new ≤ old)
  else decide (new = old)

/-- Art. 25(11): convergence never takes an entitlement beyond the unit value. -/
theorem convergence_between (o n u : Nat) (h : convergenceStepLawful o n u = true) :
    min o u ≤ n ∧ n ≤ max o u := by
  unfold convergenceStepLawful at h
  split at h
  · simp only [Bool.and_eq_true, decide_eq_true_eq] at h; omega
  · split at h
    · simp only [Bool.and_eq_true, decide_eq_true_eq] at h; omega
    · simp only [decide_eq_true_eq] at h; omega

/-- Art. 36(1): a Member State applying SAPS in 2020 continues to do so after 2020. -/
def sapsApplies (appliedIn2020 : Bool) (year : Nat) : Bool := appliedIn2020 && decide (2020 ≤ year)

/-- Art. 37(1) and (4): transitional national aid in 2021 and 2022 only for Member States that
granted it in 2015-2020, at most 50 % in 2020, 2021 and 2022 (in percent). -/
def transitionalAidMax (year : Nat) (grantedIn1520 : Bool) : Option Nat :=
  if (year = 2020 ∨ year = 2021 ∨ year = 2022) && grantedIn1520 then some 50 else none

/-- Art. 51(1): the young farmer payment uses at most 2 % of the national ceiling. -/
def youngFarmerShareLawful (amount ceiling : Nat) : Bool := decide (100 * amount ≤ 2 * ceiling)

/-- Art. 58(3): cotton states. -/
def cottonStates : List MemberState := [.bulgaria, .greece, .spain, .portugal]

/-- Art. 58(3): reference amount per tonne for cotton in cents, 2020 and 2021-2022. -/
def cottonReference (s : MemberState) (year : Nat) : Option Nat :=
  match s with
  | .bulgaria => pick 64945 63613
  | .greece => pick 23418 22937
  | .spain => pick 36215 35473
  | .portugal => pick 22800 22332
  | _ => none
where
  /-- Helper for Art. 58(3): the 2020 amount, the 2021-2022 amount, nothing for other years. -/
  pick (a2020 a2122 : Nat) : Option Nat :=
    if year = 2020 then some a2020 else if year = 2021 ∨ year = 2022 then some a2122 else none

/-- Art. 58(3): payment per hectare (cents) from the Art. 58(2) yield (an input, kg per ha). -/
def cottonPerHectare (s : MemberState) (year yieldKg : Nat) : Nat :=
  match cottonReference s year with
  | some r => r * yieldKg / 1000
  | none => 0

/-- Art. 58(3): the 2021 and 2022 reference amounts are lower than the 2020 ones. -/
theorem cotton_lower :
    cottonStates.all (fun s => match cottonReference s 2021, cottonReference s 2020 with
      | some a, some b => decide (a < b)
      | _, _ => false) = true := by decide

/-- Annex III, point 1 (Annex II of Regulation 1307/2013): national ceilings 2021, thousand EUR,
read in protocol order. -/
def ceilings2021 : List Nat :=
  [494926, 788626, 854947, 862367, 4915695, 190715, 1186282, 1891660, 4800590, 7285001, 344340,
   3628529, 47648, 339055, 569965, 32748, 1243185, 4594, 717382, 677582, 3030049, 595873,
   1891805, 131530, 391174, 515713, 685676]

/-- Annex III, point 1 (Annex II of Regulation 1307/2013): national ceilings 2022, thousand EUR,
read in protocol order. -/
def ceilings2022 : List Nat :=
  [494926, 797255, 854947, 862367, 4915695, 193576, 1186282, 1890730, 4797439, 7274171, 374770,
   3628529, 47648, 344140, 578515, 32748, 1243185, 4594, 717382, 677582, 3061233, 600528,
   1919363, 131530, 396034, 517532, 685904]

/-- Annex III, point 2 (Annex III of Regulation 1307/2013): net ceilings 2021, in units of
EUR 100 000 (one decimal of a million), read in protocol order. -/
def netCeilings2021 : List Nat :=
  [4949, 7912, 8549, 8624, 49157, 1907, 11863, 20757, 48603, 72850, 3443, 36285, 476, 3391,
   5700, 327, 12432, 46, 7174, 6776, 30300, 5961, 18918, 1315, 3912, 5157, 6857]

/-- Annex III, point 2 (Annex III of Regulation 1307/2013): net ceilings 2022, in units of
EUR 100 000, read in protocol order. -/
def netCeilings2022 : List Nat :=
  [4949, 7998, 8549, 8624, 49157, 1936, 11863, 20747, 48571, 72742, 3748, 36285, 476, 3441,
   5785, 327, 12432, 46, 7174, 6776, 30612, 6007, 19194, 1315, 3960, 5175, 6859]

/-- Annex III: national ceiling of a Member State for 2021 or 2022, cents. -/
def nationalCeiling (s : MemberState) (year : Nat) : Nat :=
  if year = 2021 then eur (1000 * row ceilings2021 s)
  else if year = 2022 then eur (1000 * row ceilings2022 s) else 0

/-- Annex III: net ceiling of a Member State for 2021 or 2022, cents. -/
def netCeiling (s : MemberState) (year : Nat) : Nat :=
  if year = 2021 then eur (100000 * row netCeilings2021 s)
  else if year = 2022 then eur (100000 * row netCeilings2022 s) else 0

/-- Annex III and Art. 58(3): the net ceiling exceeds the national ceiling by more than
EUR 100 000 exactly for the four cotton states, in both years (corroborates the protocol order
reading). -/
theorem cotton_rows :
    protocolOrder.all (fun s =>
      (decide (nationalCeiling s 2021 + eur 100000 < netCeiling s 2021) == decide (s ∈ cottonStates)) &&
      (decide (nationalCeiling s 2022 + eur 100000 < netCeiling s 2022) == decide (s ∈ cottonStates)))
      = true := by decide

/-- Annex III: the national ceilings add up to EUR 38 117 657 thousand in 2021 and
EUR 38 228 605 thousand in 2022. -/
theorem ceilings_totals :
    listSum ceilings2021 = 38117657 ∧ listSum ceilings2022 = 38228605 := by decide

/-! ## Art. 10: Regulation 1308/2013 as amended -/

/-- Art. 29(1) (Art. 10(1)(a)): olive oil work programmes from 1 April 2021 end on
31 December 2022. -/
def oliveWorkProgrammeEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 29(2) (Art. 10(1)(b)): Union financing of olive oil work programmes, cents. -/
def oliveFinancing (s : MemberState) (year : Nat) : Option Nat :=
  if year = 2020 then
    match s with
    | .greece => some (eur 11098000) | .france => some (eur 576000) | .italy => some (eur 35991000)
    | _ => none
  else if year = 2021 ∨ year = 2022 then
    match s with
    | .greece => some (eur 10666000) | .france => some (eur 554000) | .italy => some (eur 34590000)
    | _ => none
  else none

/-- Art. 33(1) (Art. 10(2)): fruit and vegetables operational programmes: cut-off date. -/
def opCutOff : Date := ⟨2020, 12, 29⟩

/-- Art. 33(1): maximum duration in years of a new operational programme approved on `approved`:
five, three if approved after 29 December 2020. -/
def opMaxYears (approved : Date) : Nat := if opCutOff < approved then 3 else 5

/-- Art. 33(1): an extension approved after 29 December 2020 may run only until
31 December 2022. -/
def opExtensionLawful (approved newEnd : Date) (withinFiveYears : Bool) : Bool :=
  withinFiveYears && (!decide (opCutOff < approved) || decide (newEnd ≤ (⟨2022, 12, 31⟩ : Date)))

/-- Art. 33(1): the cut-off is the day of entry into force of this Regulation. -/
theorem opCutOff_inForce : opCutOff = inForce := by decide

/-- Art. 55(1) (Art. 10(3)): end of national apiculture programmes for 2019-2022. -/
def apicultureEnd (start : Date) : Option Date :=
  if start = ⟨2019, 8, 1⟩ then some ⟨2022, 12, 31⟩ else none

/-- Art. 58(2) (Art. 10(4)): hops, Union financing for producer organisations in Germany, cents. -/
def hopsFinancing (year : Nat) : Option Nat :=
  if year = 2020 then some (eur 2277000)
  else if year = 2021 ∨ year = 2022 then some (eur 2188000) else none

/-- Art. 62(3) (Art. 10(5)): expiry of a planting authorisation: those expiring in 2020 are
extended until 31 December 2021, unless the producer renounced the extension. -/
def authorisationExpiry (original : Date) (renounced : Bool) : Date :=
  if original.year = 2020 && !renounced then ⟨2021, 12, 31⟩ else original

/-- Art. 62(3): no penalty under Art. 89(4) of Regulation 1306/2013 for an unused authorisation
expiring in 2020 if the producer informed the authority by 28 February 2021. -/
def unusedPenaltyApplies (original : Date) (informed : Option Date) (used : Bool) : Bool :=
  !used &&
    !(original.year = 2020 &&
      match informed with
      | some d => decide (d ≤ (⟨2021, 2, 28⟩ : Date))
      | none => false)

/-- Art. 68(1) (Art. 10(6)(a)): conversion requests are due before 31 December 2015, or until
31 December 2022 where the Member State so decides; the date returned is the end of the window
(for 2015 the request must come before that day). -/
def conversionDeadline (msExtends : Bool) : Date :=
  if msExtends then ⟨2022, 12, 31⟩ else ⟨2015, 12, 31⟩

/-- Art. 68(2) (Art. 10(6)(b)): latest expiry of unused converted authorisations. -/
def convertedExpiry (msExtends : Bool) : Date :=
  if msExtends then ⟨2025, 12, 31⟩ else ⟨2018, 12, 31⟩

/-- Art. 68: the extension moves both dates later, by seven years. -/
theorem art68_extension :
    conversionDeadline false < conversionDeadline true ∧ convertedExpiry false < convertedExpiry true ∧
    convertedExpiry true = (convertedExpiry false).addMonths 84 := by decide

/-- Art. 167a (Art. 10(7)): national marketing rules for olive oil. -/
structure OliveRules where
  proportionate : Bool
  /-- Art. 167a(1)(a). -/
  afterFirstMarketing : Bool
  /-- Art. 167a(1)(b), including guidance or recommended prices. -/
  priceFixing : Bool
  /-- Art. 167a(1)(c). -/
  excessiveWithdrawal : Bool
  /-- Art. 167a(2): published in full in an official publication. -/
  published : Bool
  deriving DecidableEq, Repr

/-- Art. 167a(1) and (2): the rules are lawful. -/
def OliveRules.lawful (r : OliveRules) : Bool :=
  r.proportionate && !r.afterFirstMarketing && !r.priceFixing && !r.excessiveWithdrawal &&
    r.published

/-- Art. 211(3) (Art. 10(8)): Arts. 107 to 109 TFEU do not apply to income tax averaging over a
multiannual period for farmers. -/
def stateAidRulesApply (isMultiannualTaxAveraging : Bool) : Bool := !isMultiannualTaxAveraging

/-- Art. 214a (Art. 10(9)): Finland may continue its national aids in 2021 and 2022 under the
2020 conditions. -/
def finlandAidContinues (year : Nat) (same2020Conditions : Bool) : Bool :=
  (year = 2021 || year = 2022) && same2020Conditions

/-- Annex IV (Annex VI of Regulation 1308/2013): wine budget limits, thousand EUR; a dash is 0. -/
structure WineRow where
  y2014 : Nat
  y2015 : Nat
  y2016 : Nat
  y2017to2020 : Nat
  from2021 : Nat
  deriving DecidableEq, Repr

/-- Annex IV: the rows of Annex VI. -/
def wineRow : MemberState → Option WineRow
  | .bulgaria => some ⟨26762, 26762, 26762, 26762, 25721⟩
  | .czechia => some ⟨5155, 5155, 5155, 5155, 4954⟩
  | .germany => some ⟨38895, 38895, 38895, 38895, 37381⟩
  | .greece => some ⟨23963, 23963, 23963, 23963, 23030⟩
  | .spain => some ⟨353081, 210332, 210332, 210332, 202147⟩
  | .france => some ⟨280545, 280545, 280545, 280545, 269628⟩
  | .croatia => some ⟨11885, 11885, 11885, 10832, 10410⟩
  | .italy => some ⟨336997, 336997, 336997, 336997, 323883⟩
  | .cyprus => some ⟨4646, 4646, 4646, 4646, 4465⟩
  | .lithuania => some ⟨45, 45, 45, 45, 43⟩
  | .luxembourg => some ⟨588, 0, 0, 0, 0⟩
  | .hungary => some ⟨29103, 29103, 29103, 29103, 27970⟩
  | .malta => some ⟨402, 0, 0, 0, 0⟩
  | .austria => some ⟨13688, 13688, 13688, 13688, 13155⟩
  | .portugal => some ⟨65208, 65208, 65208, 65208, 62670⟩
  | .romania => some ⟨47700, 47700, 47700, 47700, 45844⟩
  | .slovenia => some ⟨5045, 5045, 5045, 5045, 4849⟩
  | .slovakia => some ⟨5085, 5085, 5085, 5085, 4887⟩
  | _ => none

/-- Annex IV: the wine budget limit of a Member State for a budget year, cents; `none` when the
Annex has no row or a dash. -/
def wineLimit (s : MemberState) (year : Nat) : Option Nat :=
  match wineRow s with
  | none => none
  | some r =>
    let v := if year < 2014 then 0 else if year = 2014 then r.y2014 else if year = 2015 then r.y2015
      else if year = 2016 then r.y2016 else if year ≤ 2020 then r.y2017to2020 else r.from2021
    if v = 0 then none else some (eur (1000 * v))

/-- Annex IV: every limit from 2021 is lower than the 2017-2020 limit, and Luxembourg and Malta
have none. -/
theorem wine_cut :
    protocolOrder.all (fun s => match wineRow s with
      | some r => decide (r.from2021 < r.y2017to2020) || decide (r.y2017to2020 = 0)
      | none => true) = true ∧
    wineLimit .luxembourg 2021 = none ∧ wineLimit .malta 2021 = none := by decide

/-- Annex IV: the 2021 limits add up to EUR 1 061 037 thousand. -/
theorem wine_total_2021 :
    listSum (protocolOrder.map (fun s => match wineRow s with
      | some r => r.from2021
      | none => 0)) = 1061037 := by decide

end EuLaw.Agriculture.CAPTransition
