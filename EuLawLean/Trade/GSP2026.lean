import EuLawLean.Trade.GSP

/-!
# Regulation (EU) 2026/1395: the generalised scheme of tariff preferences (GSP) from 2027

Regulation (EU) 2026/1395 of the European Parliament and of the Council of 17 June 2026 on
applying a generalised scheme of tariff preferences and repealing Regulation (EU) No 978/2012
(OJ L, 2026/1395, 22.6.2026). ELI: http://data.europa.eu/eli/reg/2026/1395/oj. CELEX 32026R1395.

## Version used

The original text 32026R1395 as published, read on EUR-Lex on 25 December 2026. EUR-Lex marks it
"In force" and lists no consolidated version and no amending act. Annex III (the product list of
the standard GSP and GSP+) was not copied line by line; product membership is an input.

This module reuses `EuLaw.Trade.GSP` (Regulation 978/2012) wherever the new Regulation keeps a
rule, and proves where the two differ: the same arrangements, World Bank three-year rule, Art. 7
reductions, Art. 41 rounding, GSP+ conditions and reservation tests, EBA coverage and safeguard
time limits; but lower graduation thresholds, a GSP+ vulnerability test without the import-share
criterion, a shorter GSP+ observation period, an EBA transition counted from the loss of LDC
status, new grounds and an urgency procedure for temporary withdrawal, a readmission ground, a
value-based special safeguard (Art. 33) and a new rice safeguard (Art. 34).

## Checked figures and rules

* Art. 52: entry into force on the twentieth day following publication (12 July 2026);
  application from 1 January 2027, except Arts. 5(2), 8(2), 10(7), 15(12), 23(15), 26(4), 34(3)
  and 45, which apply from 12 July 2026; application until 31 December 2036, without affecting
  EBA (Chapter IV) nor provisions applied in conjunction with it.
* Art. 50: Regulation 978/2012 is repealed with effect from 1 January 2027. So on
  25 December 2026 the tariff preferences are still those of 978/2012, while only the listed
  early provisions of the new Regulation (review of Annex I, first graduation act, delegated
  powers) apply.
* Art. 4: as Art. 4(1)-(2) of 978/2012; the transition of its Art. 4(3) is gone.
* Art. 5(2): yearly review of Annex I by 1 January; removal under Art. 4(1)(a) applies from
  1 January of the second calendar year following the calendar year in which the criteria are no
  longer met; under Art. 4(1)(b) from 1 January of the third calendar year following the year of
  application of the preferential market access arrangement.
* Art. 7: as in 978/2012; under Art. 7(3) the 978/2012 rates applied to the Common Customs Tariff
  ad valorem duties applicable on 12 July 2026 continue where they reduce by more than 3,5 points.
* Art. 8(1), Annex IV: graduation when the three-year average share exceeds 47 % (point 1),
  17,5 % for S-2a, S-3 and S-5 (point 2), 37 % for S-11a and S-11b (point 3); first list applying
  from 1 January 2027 (Art. 8(2)); triennial review applying from 1 January of the year following
  entry into force (Art. 8(3)); data of Art. 8(4) as in 978/2012.
* Art. 9, Annex V point 1: vulnerability is only that the seven largest GSP sections of the
  country's Annex III imports exceed 75 % (three-year average); Annex V point 2: data available
  on 1 September of the year preceding the request. Annex VI: 32 relevant conventions (9 human
  rights, 10 ILO, 8 environment and climate, 5 good governance). Art. 9(1)(d): the undertaking is
  underpinned by a plan of action, which Art. 10(2) requires in the written request.
* Art. 12: as Art. 12 of 978/2012 on products of Annexes III and VII; Annex VII footnotes: 3,6 %
  for subheading 0306 13; the specific duty of 1704 10 90 limited to 16 % of the customs value.
* Art. 15: observations within a period not exceeding three months from publication of the
  notice (15(4)); decision within three months after its expiry (15(7)); delegated act applicable
  six months from adoption (15(10)).
* Art. 17: EBA for least-developed countries; removal after a transitional period of three years
  from the date on which the country no longer fulfils that condition (17(2)); no transitional
  period for a newly independent country not designated (17(3)). Art. 18: Chapters 1 to 97 except
  93, duty-free.
* Art. 22: readmission ground after an enhanced engagement of at least 12 months, from the
  Commission proposal (standard GSP, GSP+) or the Council implementing decision (EBA) under
  Art. 25a(5)(a) of the Visa Code; preliminary proportionality assessment (22(4)); for EBA only
  from 1 January 2029 (22(8)).
* Art. 23: grounds (a) to (e), (b) now covering child labour, forced labour, slavery and prison
  labour; (d) not for products subject to anti-dumping or countervailing measures (23(2)); six
  months of monitoring (23(5)), report within three months, comments within one month (23(7)),
  decision within six months (23(8)), delegated act applicable six months from adoption (23(12));
  urgency procedure: two months of monitoring, decision within five months, act applying one month
  from publication (23(17)-(18)).
* Art. 25(6): initial temporary withdrawal for origin reasons of at most six months.
* Arts. 26 to 32: general safeguard: five listed indicators (Art. 27), initiation within one
  month (28(3)), conclusion within 12 months or two months for Chapters 1 to 24 in the cases of
  28(5), urgent reintroduction for up to 12 months (29), act in force within one month (30),
  deemed termination and refund (31), reintroduction up to three years unless extended (32).
* Art. 33: removal for S-11a, S-11b and CN 2207 10 00 and 2207 20 00 where the value share of
  imports from beneficiary countries in a calendar year exceeds Annex IV point 3 (37 %) or point 1
  (47 %); not for EBA countries nor countries whose share of total Union imports does not exceed
  6 %; applicable two months from publication. No volume-surge test any more.
* Art. 34: rice (CN 1006 10, 1006 20, 1006 30): where cumulative imports in a calendar year exceed
  the reference volume by at least 45 %, preferences suspended for the rest of the year and a
  tariff-rate quota equal to that reference volume for the next year; not for countries whose
  share of total Union imports does not exceed 6 %; reference for 2027: mean of 2015 to 2024;
  later years: mean of the ten preceding calendar years; first implementing act from
  1 January 2027.
* Art. 37: special surveillance: assessment at most six months, extendable by at most six;
  duties reintroduced for 12 months from the day following publication.
* Art. 41: as Art. 34 of 978/2012 (1 %, EUR 2, rounding down to the first decimal place).
* Art. 45(6): objection period of two months, extended by two. Art. 14(1), 49: reports by
  1 January 2030 and every three years, application report by 1 January 2033.
* Art. 51: reinitiation of pending 978/2012 procedures, GSP+-only ones only if the country
  applies before 1 January 2029; countries that were GSP+ beneficiaries on 31 December 2026 are
  deemed GSP+ beneficiaries until 31 December 2028, and after that only on a request submitted
  before 1 January 2029, maintained during its assessment and the objection period.
* Annex I column C and Annex II as published: 46 EBA and 18 standard GSP beneficiaries, eight of
  the latter deemed GSP+ until 31 December 2028; Belarus (full) and Cambodia (partial)
  withdrawals.

## Assumptions

* Art. 5(2)(a): the date on which the criteria of Art. 4(1)(a) are no longer met is an input.
* Art. 7(3): as in `EuLaw.Trade.GSP`, the lower of the continued 978/2012 rate and the Art. 7(2)
  rate on the current duty is kept.
* Shares are compared by cross-multiplication of sums over the same years (Arts. 8, 33, 34,
  Annex V), thresholds in hundredths of a percent.
* Art. 34(1): "exceed ... by at least 45 %" means more than the reference volume and at least
  145 % of it; the arithmetic mean of Art. 34(4) is rounded down to a whole unit.
* Art. 22(3): the 12 months are counted with `Date.addMonths` up to the date of initiation of the
  withdrawal procedure. Dates on which acts become applicable are anniversary dates without
  extension; Commission deadlines use Regulation 1182/71, as in `EuLaw.Trade.GSP`.
* Art. 51(3): the end of the assessment and objection period is an input date; the status
  continues afterwards only if GSP+ is granted.
* Where a product qualifies under several arrangements, the declarant obtains the lowest duty;
  a country in Annex II loses all preferences of the claim (partial withdrawals not modelled).
* Qualitative conditions (ratification, serious failures, undertakings, reservations, serious
  difficulties, disturbance, cumulation needs) are Boolean inputs.

Not modelled: the product lists of Annexes III and VII (inputs), delegated and implementing act
procedures (Arts. 3, 6, 11, 16, 24, 35, 36, 38, 46, 48), monitoring and engagement (Arts. 13,
19 to 21, 43, 44), statistics (Art. 42), confidentiality (Art. 47), partial withdrawals, the
correlation table (Annex VIII).
-/

namespace EuLaw.Trade.GSP2026

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Customs.Duty (Duty Specific Quantity)
open EuLaw.Trade.GSP (Arrangement)

/-! ## Dates, application and transition from 978/2012 (Arts. 50, 52) -/

/-- Art. 52: publication in the Official Journal on 22 June 2026. -/
def published : Date := ⟨2026, 6, 22⟩

/-- Art. 52 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 52 first paragraph: the Regulation entered into force on 12 July 2026. -/
theorem inForce_eq : inForce = ⟨2026, 7, 12⟩ := by decide

/-- Art. 52 second paragraph: general date of application, 1 January 2027. -/
def applicationStart : Date := ⟨2027, 1, 1⟩

/-- Art. 52 third paragraph: the Regulation applies until 31 December 2036. -/
def schemeEnd : Date := ⟨2036, 12, 31⟩

/-- Art. 50: Regulation 978/2012 is repealed with effect from 1 January 2027. -/
def repeal978 : Date := ⟨2027, 1, 1⟩

/-- Art. 52 second paragraph: a provision, by article and paragraph. -/
structure Provision where
  /-- The article number. -/
  article : Nat
  /-- The paragraph, `none` for the whole article. -/
  paragraph : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 52 second paragraph: the provisions applying from 12 July 2026. -/
def earlyProvisions : List Provision :=
  [⟨5, some 2⟩, ⟨8, some 2⟩, ⟨10, some 7⟩, ⟨15, some 12⟩,
    ⟨23, some 15⟩, ⟨26, some 4⟩, ⟨34, some 3⟩, ⟨45, none⟩]

/-- Art. 52 second paragraph: a provision applies early; all of Article 45 does. -/
def isEarly (p : Provision) : Bool := p.article == 45 || earlyProvisions.contains p

/-- Art. 52 second paragraph: the date from which a provision applies. -/
def startOf (p : Provision) : Date := if isEarly p then inForce else applicationStart

/-- Art. 52 third paragraph: Chapter IV (EBA) consists of Articles 17 and 18. -/
def ebaChapter (p : Provision) : Bool := p.article == 17 || p.article == 18

/-- Art. 52: whether a provision applies on a date; after 31 December 2036 only Chapter IV and
    provisions applied in conjunction with it (`withEba`) still apply. -/
def provisionApplies (p : Provision) (withEba : Bool) (d : Date) : Bool :=
  decide (startOf p ≤ d) && (ebaChapter p || withEba || decide (d ≤ schemeEnd))

/-- Art. 52: on 25 December 2026 the annual review of Annex I (Art. 5(2)) and the delegated
    powers (Art. 45) apply, but not the tariff preferences of Art. 7. -/
theorem christmas_2026 :
    provisionApplies ⟨5, some 2⟩ false ⟨2026, 12, 25⟩ = true ∧
      provisionApplies ⟨45, some 6⟩ false ⟨2026, 12, 25⟩ = true ∧
      provisionApplies ⟨7, none⟩ false ⟨2026, 12, 25⟩ = false ∧
      provisionApplies ⟨8, some 1⟩ false ⟨2026, 12, 25⟩ = false := by
  decide

/-- Art. 52: no provision applies before entry into force. -/
theorem nothing_before_inForce (p : Provision) (b : Bool) (d : Date) (h : d < inForce) :
    provisionApplies p b d = false := by
  have h1 : inForce.toDays ≤ applicationStart.toDays := by decide
  have h2 : ¬ startOf p ≤ d := by
    unfold startOf
    split
    · exact fun h2 => absurd h (Nat.not_lt.mpr h2)
    · exact fun h2 => absurd h (Nat.not_lt.mpr (Nat.le_trans h1 h2))
  simp [provisionApplies, h2]

/-- Arts. 1(2), 52: the preferences of an arrangement (standard GSP, GSP+, EBA) apply from
    1 January 2027 until 31 December 2036, EBA without end. -/
def arrangementApplies (a : Arrangement) (d : Date) : Bool :=
  decide (applicationStart ≤ d) && (a == .eba || decide (d ≤ schemeEnd))

/-- Art. 52 third paragraph: EBA survives the end of the scheme. -/
theorem eba_survives (d : Date) (h : applicationStart ≤ d) :
    arrangementApplies .eba d = true := by
  simp [arrangementApplies, h]

/-- Art. 52 third paragraph: standard GSP and GSP+ end on 31 December 2036. -/
theorem standard_ends_2036 :
    arrangementApplies .general ⟨2036, 12, 31⟩ = true ∧
      arrangementApplies .general ⟨2037, 1, 1⟩ = false ∧
      arrangementApplies .gspPlus ⟨2037, 1, 1⟩ = false := by
  decide

/-- Arts. 50, 52: the regulation governing the tariff preferences on a date. -/
inductive Regime where
  /-- Regulation 978/2012, until its repeal. -/
  | reg978
  /-- This Regulation. -/
  | reg2026
  deriving DecidableEq, Repr

/-- Art. 50: 978/2012 governs before 1 January 2027, this Regulation from that date. -/
def governing (d : Date) : Regime := if d < repeal978 then .reg978 else .reg2026

/-- Arts. 50, 52: the repeal coincides with the general date of application, so there is no
    gap and no overlap. -/
theorem repeal_eq_application : repeal978 = applicationStart := rfl

/-- Art. 50: the repeal cuts short the 978/2012 scheme, which would otherwise have run until
    31 December 2027 (Art. 43(3) of 978/2012 as amended by 2023/2663). -/
theorem repeal_before_old_expiry :
    repeal978 < GSP.schemeEnd ∧ GSP.arrangementApplies .general repeal978 = true := by
  decide

/-- Arts. 50, 52: from 1 January 2014 to 31 December 2036 the general arrangement of the
    governing regulation always applies (continuity of the standard GSP). -/
theorem no_gap (d : Date) (h1 : GSP.preferencesStart ≤ d) (h2 : d ≤ schemeEnd) :
    (governing d = .reg978 ∧ GSP.arrangementApplies .general d = true) ∨
      (governing d = .reg2026 ∧ arrangementApplies .general d = true) := by
  have e1 : repeal978.toDays ≤ GSP.schemeEnd.toDays := by decide
  have h1' : GSP.preferencesStart.toDays ≤ d.toDays := h1
  have h2' : d.toDays ≤ schemeEnd.toDays := h2
  by_cases h : d < repeal978
  · left
    have h' : d.toDays < repeal978.toDays := h
    have h3 : d ≤ GSP.schemeEnd := show d.toDays ≤ GSP.schemeEnd.toDays by omega
    refine ⟨by simp [governing, h], ?_⟩
    simp [GSP.arrangementApplies, h1, h3]
  · right
    have h3 : applicationStart ≤ d := by
      show applicationStart.toDays ≤ d.toDays
      have : ¬ d.toDays < repeal978.toDays := h
      have e2 : applicationStart.toDays = repeal978.toDays := rfl
      omega
    refine ⟨by simp [governing, h], ?_⟩
    simp [arrangementApplies, h3, h2]

/-! ## Annex I column C and Annex II, as published -/

/-- Arts. 3(1), 2(6), Annex I column C: the EBA beneficiary countries, by code. -/
def ebaColumnC : List String :=
  ["AF", "AO", "BD", "BF", "BI", "BJ", "BT", "CD", "CF", "DJ", "ER", "ET", "GM", "GN", "GW",
    "HT", "KH", "KI", "KM", "LA", "LR", "LS", "MG", "ML", "MM", "MR", "MW", "MZ", "NE", "NP",
    "RW", "SB", "SD", "SL", "SN", "SO", "SS", "ST", "TD", "TG", "TL", "TV", "TZ", "UG", "YE",
    "ZM"]

/-- Annex I column C: the standard GSP beneficiary countries (Art. 2(4)), by code. -/
def standardColumnC : List String :=
  ["BO", "BY", "CG", "CK", "CV", "FM", "IN", "KG", "LK", "MN", "NG", "NU", "PH", "PK", "SY",
    "TJ", "UZ", "VU"]

/-- Annex I footnotes, Art. 51(3): standard GSP beneficiaries considered GSP+ beneficiaries
    until 31 December 2028 (Bolivia, Cabo Verde, Kyrgyzstan, Sri Lanka, Mongolia, the
    Philippines, Pakistan, Uzbekistan). -/
def deemedGspPlus : List String := ["BO", "CV", "KG", "LK", "MN", "PH", "PK", "UZ"]

/-- Annex II: countries whose arrangement is temporarily withdrawn, with `true` for a full
    withdrawal: Belarus (standard GSP, full), Cambodia (EBA, partial). -/
def annexII : List (String × Arrangement × Bool) :=
  [("BY", .general, true), ("KH", .eba, false)]

/-- Annex I footnote (10): Sao Tome and Principe leaves EBA for standard GSP on 1 January 2029,
    under Delegated Regulation (EU) 2025/1951. -/
def saoTomeSwitch : Date := ⟨2029, 1, 1⟩

/-! ## Standard GSP: eligibility and removal (Arts. 4, 5) -/

/-- Art. 4(1)-(2): an eligible country (Annex I) benefits from the standard GSP unless, not being
    least developed, it was high or upper-middle income in each of the three years preceding the
    update (reusing `GSP.incomeCriterion`) or has a preferential market access arrangement with
    the same preferences or better for substantially all trade. The country facts reuse
    `GSP.Country`; its field `initialledAgreement` (Art. 4(3) of 978/2012) plays no role. -/
def standardEligible (c : GSP.Country) (updateYear : Nat) : Bool :=
  c.eligible && (c.ldc || (!GSP.incomeCriterion c.worldBank updateYear && !c.betterAccess))

/-- Art. 4: the rule is that of Art. 4(1)-(2) of 978/2012 for every country that did not
    initial an agreement under its Art. 4(3), which has no counterpart. -/
theorem standardEligible_eq_978 (c : GSP.Country) (update : Date)
    (h : c.initialledAgreement = false) :
    standardEligible c update.year = GSP.generalEligible c update := by
  simp [standardEligible, GSP.generalEligible, GSP.incomeRuleApplies, h]

/-- Art. 4(2): a least-developed eligible country always qualifies. -/
theorem ldc_qualifies (c : GSP.Country) (y : Nat) (he : c.eligible = true) (hl : c.ldc = true) :
    standardEligible c y = true := by
  simp [standardEligible, he, hl]

/-- Art. 4(1)(b): a non-LDC with better market access never qualifies. -/
theorem betterAccess_excluded (c : GSP.Country) (y : Nat) (hl : c.ldc = false)
    (hb : c.betterAccess = true) : standardEligible c y = false := by
  simp [standardEligible, hl, hb]

/-- Art. 5(2) first sentence: the `k`-th annual review of Annex I is due by 1 January 2027 + k
    (each year following 12 July 2026). -/
def annexIReviewDue (k : Nat) : Date := ⟨2027 + k, 1, 1⟩

/-- Art. 5(2)(a): removal on the basis of Art. 4(1)(a) applies from 1 January of the second
    calendar year following the year in which the criteria are no longer met. -/
def removalIncomeApplies (criteriaLapse : Date) : Date := ⟨criteriaLapse.year + 2, 1, 1⟩

/-- Art. 5(2)(b): removal on the basis of Art. 4(1)(b) applies from 1 January of the third
    calendar year following the year of application of the market access arrangement. -/
def removalAccessApplies (application : Date) : Date := ⟨application.year + 3, 1, 1⟩

/-- Helper: 1 January of a year is a valid date. -/
theorem jan1_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 1, 1⟩ : Date).Valid := by
  refine ⟨hy, Nat.le_refl 1, show 1 ≤ 12 by decide, Nat.le_refl 1, ?_⟩
  exact daysInMonth_pos y 1 (by decide) (by decide)

/-- Art. 5(2)(b): the new transition is always longer than the two years of Art. 5(2)(b) of
    978/2012. -/
theorem access_removal_later_than_978 (d : Date) (hd : d.Valid) :
    GSP.removalAccessApplies d < removalAccessApplies d := by
  have hv1 := Date.addMonths_valid hd 24
  have hv2 : (removalAccessApplies d).Valid := jan1_valid _ (by omega)
  apply Date.toDays_lt_of_key_lt hv1 hv2
  obtain ⟨_, h2, h3, _, h5⟩ := hd
  have hb := daysInMonth_le d.year d.month
  simp only [removalAccessApplies, Date.addMonths, Date.key]
  generalize daysInMonth ((d.year * 12 + (d.month - 1) + 24) / 12)
    ((d.year * 12 + (d.month - 1) + 24) % 12 + 1) = k
  have := Nat.min_le_left d.day k
  omega

/-! ## Standard GSP tariff preferences (Arts. 6, 7, 41) -/

/-- Annex III: the GSP sections (Art. 2(8)); S-2d (quinoa and certain cereals) is new compared
    with Annex V of 978/2012. -/
inductive Section where
  /-- S-1a. -/
  | s1a
  /-- S-1b. -/
  | s1b
  /-- S-2a. -/
  | s2a
  /-- S-2b. -/
  | s2b
  /-- S-2c. -/
  | s2c
  /-- S-2d (new). -/
  | s2d
  /-- S-3. -/
  | s3
  /-- S-4a. -/
  | s4a
  /-- S-4b. -/
  | s4b
  /-- S-4c. -/
  | s4c
  /-- S-5. -/
  | s5
  /-- S-6a. -/
  | s6a
  /-- S-6b. -/
  | s6b
  /-- S-7a. -/
  | s7a
  /-- S-7b. -/
  | s7b
  /-- S-8a. -/
  | s8a
  /-- S-8b. -/
  | s8b
  /-- S-9a. -/
  | s9a
  /-- S-9b. -/
  | s9b
  /-- S-11a (textiles). -/
  | s11a
  /-- S-11b (clothing). -/
  | s11b
  /-- S-12a. -/
  | s12a
  /-- S-12b. -/
  | s12b
  /-- S-13. -/
  | s13
  /-- S-14. -/
  | s14
  /-- S-15a. -/
  | s15a
  /-- S-15b. -/
  | s15b
  /-- S-16. -/
  | s16
  /-- S-17a. -/
  | s17a
  /-- S-17b. -/
  | s17b
  /-- S-18. -/
  | s18
  /-- S-20. -/
  | s20
  deriving DecidableEq, Repr

/-- Art. 7(2), Annex IV point 3, Art. 33: sections S-11a and S-11b. -/
def Section.textile : Section → Bool
  | .s11a | .s11b => true
  | _ => false

/-- Annex VIII (Annex V of 978/2012 corresponds to Annex III): the 978/2012 section, none for
    the new S-2d. -/
def Section.toOld : Section → Option GSP.GSPSection
  | .s1a => some .s1a | .s1b => some .s1b | .s2a => some .s2a | .s2b => some .s2b
  | .s2c => some .s2c | .s2d => none | .s3 => some .s3 | .s4a => some .s4a
  | .s4b => some .s4b | .s4c => some .s4c | .s5 => some .s5 | .s6a => some .s6a
  | .s6b => some .s6b | .s7a => some .s7a | .s7b => some .s7b | .s8a => some .s8a
  | .s8b => some .s8b | .s9a => some .s9a | .s9b => some .s9b | .s11a => some .s11a
  | .s11b => some .s11b | .s12a => some .s12a | .s12b => some .s12b | .s13 => some .s13
  | .s14 => some .s14 | .s15a => some .s15a | .s15b => some .s15b | .s16 => some .s16
  | .s17a => some .s17a | .s17b => some .s17b | .s18 => some .s18 | .s20 => some .s20

/-- Art. 7(3): the preferential rate applied under Art. 7 of 978/2012 and the Common Customs
    Tariff ad valorem duty applicable on 12 July 2026 to which it was applied (hundredths of a
    percent). -/
structure Legacy where
  /-- Art. 7(3): the Common Customs Tariff ad valorem duty applicable on 12 July 2026. -/
  cctJuly2026 : Nat
  /-- Art. 7(3): the 978/2012 preferential rate applied to it. -/
  rate978 : Nat
  deriving DecidableEq, Repr

/-- Arts. 6(1), 2(7), Annex III: a product line with its Common Customs Tariff duty. -/
structure Line where
  /-- Annex III: the GSP section. -/
  gspSection : Section
  /-- Annex III: sensitive (S) or non-sensitive (NS), reusing `GSP.Sensitivity`. -/
  sensitivity : GSP.Sensitivity
  /-- Art. 2(7): the Common Customs Tariff duty, without agricultural components. -/
  cct : Duty
  /-- Art. 7(1): agricultural components, as specific amounts. -/
  agricultural : List Specific := []
  /-- Art. 7(3): the continued 978/2012 rate, where there is one. -/
  legacy : Option Legacy := none
  deriving Repr

/-- Art. 2(7): the full Common Customs Tariff duty, agricultural components included. -/
def Line.full (l : Line) : Duty := { l.cct with specific := l.cct.specific ++ l.agricultural }

/-- Art. 7(2): ad valorem rate of a sensitive product before Art. 41: minus 3,5 percentage
    points, or minus 20 % for S-11a and S-11b. -/
def reducedAdValorem (s : Section) (base : Nat) : Nat :=
  if s.textile then base * 4 / 5 else base - 350

/-- Art. 7(2): the reduction is that of Art. 7(2) of 978/2012 for every section it knew. -/
theorem reducedAdValorem_eq_978 (s : Section) (s' : GSP.GSPSection) (h : s.toOld = some s')
    (b : Nat) : reducedAdValorem s b = GSP.reducedAdValorem s' b := by
  cases s <;> simp [Section.toOld] at h <;> subst h <;> rfl

/-- Art. 7(2)-(3): the ad valorem rate before Art. 41; the 978/2012 rate continues where it
    reduces the 12 July 2026 duty by more than 3,5 points (the lower of the two is kept). -/
def sensitiveAdValoremRaw (l : Line) : Nat :=
  match l.legacy with
  | some g =>
      if g.rate978 + 350 < g.cctJuly2026 then
        min g.rate978 (reducedAdValorem l.gspSection l.cct.adValorem)
      else reducedAdValorem l.gspSection l.cct.adValorem
  | none => reducedAdValorem l.gspSection l.cct.adValorem

/-- Art. 7(1): non-sensitive products: duties suspended, agricultural components kept. -/
def nonSensitiveDuty (l : Line) : Duty := { specific := l.agricultural }

/-- Arts. 7(2)-(6), 41: the preferential duty of a sensitive product, reusing the Art. 34
    finishing and the 30 % reduction of `EuLaw.Trade.GSP` (Art. 41 repeats Art. 34 of
    978/2012). -/
def sensitiveDuty (l : Line) : Duty :=
  { adValorem := GSP.finishAdValorem (sensitiveAdValoremRaw l)
    specific :=
      (if GSP.isMixed l.cct then l.cct.specific else l.cct.specific.map GSP.reduceSpecific) ++
        l.agricultural
    minimum := none
    maximum := l.cct.maximum }

/-- Arts. 7, 8(1): the standard GSP duty; a graduated section pays the full duty. -/
def standardDuty (l : Line) (graduated : Bool) : Duty :=
  if graduated then l.full
  else match l.sensitivity with
    | .nonSensitive => nonSensitiveDuty l
    | .sensitive => sensitiveDuty l

/-- Art. 7(2), 41: the preferential ad valorem rate never exceeds the duty without
    preference. -/
theorem sensitive_adValorem_le (l : Line) (h : l.legacy = none) :
    (sensitiveDuty l).adValorem ≤ l.cct.adValorem := by
  have h1 := GSP.finishAdValorem_le (sensitiveAdValoremRaw l)
  have h2 : sensitiveAdValoremRaw l ≤ l.cct.adValorem := by
    simp only [sensitiveAdValoremRaw, h, reducedAdValorem]
    split <;> omega
  exact Nat.le_trans h1 h2

/-- Art. 7(6): a minimum duty does not apply to a reduced sensitive duty; a maximum is kept. -/
theorem sensitive_min_max (l : Line) :
    (sensitiveDuty l).minimum = none ∧ (sensitiveDuty l).maximum = l.cct.maximum :=
  ⟨rfl, rfl⟩

/-! ## Graduation (Art. 8, Annex IV) -/

/-- Annex IV: graduation thresholds in hundredths of a percent: 47 % (point 1), 17,5 % for
    S-2a, S-3 and S-5 (point 2), 37 % for S-11a and S-11b (point 3). -/
def graduationThreshold : Section → Nat
  | .s2a | .s3 | .s5 => 1750
  | .s11a | .s11b => 3700
  | _ => 4700

/-- Art. 8(1), Annex IV: the three-year share of the country in Union imports of the section from
    all beneficiary countries exceeds the threshold. -/
def graduated (s : Section) (country total : Nat) : Bool :=
  decide (graduationThreshold s * total < country * 10000)

/-- Annex IV: no threshold is higher than under Annex VI of 978/2012 (as replaced by
    2015/1978). -/
theorem threshold_le_978 (s : Section) (s' : GSP.GSPSection) (h : s.toOld = some s') :
    graduationThreshold s ≤ GSP.graduationThreshold s' := by
  cases s <;> simp [Section.toOld] at h <;> subst h <;> decide

/-- Art. 8(1): a section graduated under 978/2012 is graduated under this Regulation. -/
theorem graduated_of_978 (s : Section) (s' : GSP.GSPSection) (h : s.toOld = some s')
    (c t : Nat) (hg : GSP.graduated s' c t = true) : graduated s c t = true := by
  unfold GSP.graduated at hg
  unfold graduated
  have h1 : GSP.graduationThreshold s' * t < c * 10000 := of_decide_eq_true hg
  have h2 := Nat.mul_le_mul_right t (threshold_le_978 s s' h)
  exact decide_eq_true (Nat.lt_of_le_of_lt h2 h1)

/-- Annex IV point 1: a 50 % share now graduates an ordinary section, which 978/2012 (57 %) did
    not; and S-2a keeps its 17,5 % threshold. -/
theorem lower_thresholds :
    graduated .s1a 50 100 = true ∧ GSP.graduated .s1a 50 100 = false ∧
      graduated .s11b 40 100 = true ∧ GSP.graduated .s11b 40 100 = false ∧
      graduationThreshold .s2a = GSP.graduationThreshold .s2a := by
  decide

/-- Art. 8(1): graduation is monotone in the country's imports. -/
theorem graduated_mono (s : Section) {a b t : Nat} (h : a ≤ b) (hg : graduated s a t = true) :
    graduated s b t = true := by
  unfold graduated at hg ⊢
  have h1 : graduationThreshold s * t < a * 10000 := of_decide_eq_true hg
  exact decide_eq_true (Nat.lt_of_lt_of_le h1 (Nat.mul_le_mul_right 10000 h))

/-- Art. 8(2): the first list of graduated sections applies from 1 January 2027. -/
def firstGraduationList : Date := ⟨2027, 1, 1⟩

/-- Art. 8(3): later lists apply from 1 January of the year following entry into force of the
    implementing act (the rule of `GSP.graduationApplies`). -/
def graduationApplies (actInForce : Date) : Date := GSP.graduationApplies actInForce

/-! ## GSP+ (Arts. 9 to 16, Annexes V and VI) -/

/-- Annex V point 1: vulnerability is the concentration test alone: the seven largest GSP
    sections of the country's Annex III imports exceed 75 % (three-year sums per section),
    reusing `GSP.concentrated`. -/
def vulnerable (sections : List Nat) : Bool := GSP.concentrated sections

/-- Annex V: dropping the import-share criterion of Annex VII point 1(b) of 978/2012 widens
    vulnerability: a country vulnerable under 978/2012 is vulnerable now. -/
theorem vulnerable_of_978 (th : Nat) (l : List Nat) (n : Nat)
    (h : GSP.vulnerable th l n = true) : vulnerable l = true := by
  simp only [GSP.vulnerable, Bool.and_eq_true] at h
  exact h.1

/-- Annex V: even the only supplier of the products is vulnerable if it exports in at most
    seven sections, whereas 978/2012 never treated it as vulnerable
    (`GSP.sole_supplier_not_vulnerable`). -/
theorem sole_supplier_vulnerable (l : List Nat) (hl : l.length ≤ 7) (hs : 0 < l.sum) :
    vulnerable l = true ∧ GSP.vulnerable GSP.importShareThreshold l l.sum = false :=
  ⟨GSP.few_sections_concentrated l hl hs, GSP.sole_supplier_not_vulnerable l⟩

/-- Annex V point 2: the data used are those available on 1 September of the year preceding
    the year of the request. -/
def vulnerabilityDataDate (requestYear : Nat) : Date := ⟨requestYear - 1, 9, 1⟩

/-- Annex VI: the four groups of relevant conventions. -/
inductive ConventionGroup where
  /-- Part A: UN human rights conventions. -/
  | humanRights
  /-- Part B: ILO labour rights conventions. -/
  | labour
  /-- Part C: climate and environmental protection agreements and conventions. -/
  | environment
  /-- Part D: good governance conventions. -/
  | governance
  deriving DecidableEq, Repr

/-- Annex VI: the group of the convention numbered `n` (1 to 32). -/
def conventionGroup (n : Nat) : Option ConventionGroup :=
  if n = 0 then none
  else if n ≤ 9 then some .humanRights
  else if n ≤ 19 then some .labour
  else if n ≤ 27 then some .environment
  else if n ≤ 32 then some .governance
  else none

/-- Annex VI: number of conventions in a group. -/
def groupSize (g : ConventionGroup) : Nat :=
  ((List.range 40).filter (fun n => conventionGroup n == some g)).length

/-- Annex VI: 32 relevant conventions, 9 + 10 + 8 + 5 (978/2012 had 27). -/
theorem conventions_count :
    groupSize .humanRights = 9 ∧ groupSize .labour = 10 ∧ groupSize .environment = 8 ∧
      groupSize .governance = 5 := by
  decide

/-- Arts. 9, 10(1)-(2): a written GSP+ request. The facts reuse `GSP.Applicant`, read with this
    Regulation: `vulnerable` under Annex V, `ratifiedAll` for the 32 conventions of Annex VI. -/
structure Request where
  /-- Art. 9(1): the facts about the requesting beneficiary country. -/
  applicant : GSP.Applicant
  /-- Arts. 9(1)(d), 9(3), 10(2): the undertaking is underpinned by a plan of action, included
      in the request. -/
  planOfAction : Bool
  /-- Art. 10(2): the request is submitted in writing. -/
  written : Bool := true
  deriving Repr

/-- Arts. 9(1), 10(1): GSP+ is granted on a written request including a plan of action, where
    conditions (a) to (f) are met (reusing `GSP.gspPlusConditions`). -/
def gspPlusGranted (r : Option Request) : Bool :=
  match r with
  | some q => q.written && q.planOfAction && GSP.gspPlusConditions q.applicant
  | none => false

/-- Art. 10(1)(a): no GSP+ without a request. -/
theorem no_grant_without_request : gspPlusGranted none = false := rfl

/-- Art. 9(1)(d): the plan of action is an extra condition compared with 978/2012. -/
theorem grant_implies_978 (q : Request) (h : gspPlusGranted (some q) = true) :
    GSP.gspPlusGranted true q.applicant = true ∧ q.planOfAction = true := by
  simp only [gspPlusGranted, Bool.and_eq_true] at h
  exact ⟨by simp [GSP.gspPlusGranted, h.2], h.1.2⟩

/-- Art. 10(5): grounds for no longer identifying a GSP+ country: (a) or (c) no longer met or an
    undertaking (d) to (f) withdrawn; the same as Art. 10(5) of 978/2012. -/
def removalGround (a : GSP.Applicant) : Bool := GSP.removalGround a

/-- Art. 12 and Annex VII footnotes: special GSP+ lines. -/
inductive PlusLine where
  /-- No special rule. -/
  | ordinary
  /-- Annex VII footnote (1): subheading 0306 13, duty of 3,6 %. -/
  | cn030613
  /-- Art. 12(2), Annex VII footnote (2): CN 1704 10 90, specific duty capped at 16 %. -/
  | cn17041090
  deriving DecidableEq, Repr

/-- Art. 12: ad valorem duties on Annex III and VII products suspended; specific duties
    suspended unless the duty includes an ad valorem duty (as `GSP.gspPlusDuty`). -/
def gspPlusDuty (l : Line) : Duty :=
  if l.cct.adValorem != 0 then
    { l.cct with adValorem := 0, specific := l.cct.specific ++ l.agricultural }
  else {}

/-- Art. 12, Annex VII footnotes: the GSP+ amount in cents. -/
def gspPlusAmount (l : Line) (p : PlusLine) (q : Quantity) : Nat :=
  match p with
  | .ordinary => (gspPlusDuty l).amount q
  | .cn030613 => (EuLaw.Customs.Duty.adv 360).amount q
  | .cn17041090 => min ((gspPlusDuty l).amount q) (q.value * 16 / 100)

/-- Art. 12(1): no ad valorem duty under GSP+. -/
theorem gspPlus_adValorem_zero (l : Line) : (gspPlusDuty l).adValorem = 0 := by
  unfold gspPlusDuty; split <;> rfl

/-- Art. 12(2): the CN 1704 10 90 duty never exceeds 16 % of the customs value. -/
theorem gspPlus_1704_cap (l : Line) (q : Quantity) :
    gspPlusAmount l .cn17041090 q ≤ q.value * 16 / 100 :=
  Nat.min_le_right _ _

/-! ### Temporary withdrawal of GSP+ (Arts. 15, 16) -/

/-- Art. 15(1)-(2): grounds for withdrawing GSP+: an undertaking (d), (e) or (f) not respected
    or a disqualifying reservation; the burden of proving compliance is on the country, so an
    undertaking counts as respected only if the country proves it. -/
def gspPlusWithdrawalGround (a : GSP.Applicant) (provenD provenE provenF : Bool) : Bool :=
  !provenD || !provenE || !provenF || !a.noBadReservation

/-- Art. 15(1): a serious failure found by monitoring bodies (Art. 9(1)(b)) is not as such a
    ground, if the undertakings are proved and no reservation disqualifies. -/
theorem seriousFailure_not_ground (a : GSP.Applicant) (h : a.noBadReservation = true) :
    gspPlusWithdrawalGround { a with seriousFailure := true } true true true = false := by
  show (!true || !true || !true || !a.noBadReservation) = false
  simp [h]

/-- Art. 15(4) second subparagraph: the observation period may not exceed three months. -/
def observationPeriodValid (months : Nat) : Bool := months ≤ 3

/-- Art. 15(4): stricter than the six months of 978/2012. -/
theorem observation_stricter (m : Nat) (h : observationPeriodValid m = true) :
    GSP.observationPeriodValid m = true := by
  simp only [observationPeriodValid, GSP.observationPeriodValid, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 15(4): four months were allowed by 978/2012 but are not any more. -/
theorem four_months_too_long :
    GSP.observationPeriodValid 4 = true ∧ observationPeriodValid 4 = false := by decide

/-- Art. 15(7): the Commission decides within three months after expiry of the observation
    period (the rule of `GSP.gspPlusDecisionDeadline`). -/
def gspPlusDecisionDeadline (hol : List Date) (notice : Date) (months : Nat) : Nat :=
  GSP.gspPlusDecisionDeadline hol notice months

/-- Art. 15(10): the withdrawal becomes applicable six months from adoption. -/
def gspPlusWithdrawalApplicable (adoption : Date) : Date := adoption.addMonths 6

/-! ### Transition of GSP+ beneficiaries and pending procedures (Art. 51) -/

/-- Art. 51(3): end of the deemed GSP+ status, 31 December 2028. -/
def deemedEnd : Date := ⟨2028, 12, 31⟩

/-- Art. 51(1), (3): requests and applications must be made before 1 January 2029. -/
def transitionDeadline : Date := ⟨2029, 1, 1⟩

/-- Art. 51(3): a country that was a GSP+ beneficiary under 978/2012. -/
structure LegacyPlus where
  /-- Art. 51(3): listed in Annex III to 978/2012 on 31 December 2026. -/
  onDec2026 : Bool
  /-- Art. 51(3) second sentence: date of its request under Art. 10(1)-(2), if any. -/
  request : Option Date := none
  /-- Art. 51(3) third sentence: end of the assessment and of the objection period, if
      reached. -/
  assessmentEnd : Option Date := none
  /-- Art. 10(4): the request was granted. -/
  granted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 51(3): GSP+ status of a former 978/2012 beneficiary on a date: deemed until
    31 December 2028, then maintained during the assessment of a request made before
    1 January 2029, and afterwards only if granted; never beyond 31 December 2036. -/
def legacyPlusStatus (c : LegacyPlus) (d : Date) : Bool :=
  c.onDec2026 && decide (applicationStart ≤ d) && decide (d ≤ schemeEnd) &&
    (decide (d ≤ deemedEnd) ||
      match c.request with
      | some r =>
          decide (r < transitionDeadline) &&
            match c.assessmentEnd with
            | none => true
            | some e => decide (d < e) || c.granted
      | none => false)

/-- Art. 51(3): without a request, the status ends on 1 January 2029. -/
theorem no_request_lapses (c : LegacyPlus) (h : c.request = none) :
    legacyPlusStatus c ⟨2029, 1, 1⟩ = false := by
  simp [legacyPlusStatus, h, deemedEnd]
  intros
  decide

/-- Art. 51(3): a late request (on or after 1 January 2029) does not maintain the status. -/
theorem late_request_lapses (c : LegacyPlus) (r : Date) (h : c.request = some r)
    (hr : ¬ r < transitionDeadline) : legacyPlusStatus c ⟨2029, 6, 1⟩ = false := by
  have hd : ¬ (⟨2029, 6, 1⟩ : Date) ≤ deemedEnd := by decide
  simp [legacyPlusStatus, h, hr, hd]

/-- Art. 51(1): a pending 978/2012 procedure is reinitiated, except a GSP+-only procedure, which
    is reinitiated only if the country applies for GSP+ before 1 January 2029. -/
def reinitiated (gspPlusOnly : Bool) (application : Option Date) : Bool :=
  !gspPlusOnly ||
    match application with
    | some a => decide (a < transitionDeadline)
    | none => false

/-! ## EBA (Arts. 17, 18) -/

/-- Art. 17(1): an eligible country benefits from EBA if it is least developed (Art. 2(2): as
    designated by the UN). -/
def ebaEligible (eligible ldc : Bool) : Bool := eligible && ldc

/-- Art. 17(2): removal after a transitional period of three years from the date on which the
    country no longer is a least-developed country. -/
def ebaRemovalDate (lapse : Date) : Date := lapse.addMonths 36

/-- Art. 17(2): the period now runs from the loss of LDC status, not from the entry into force of
    the delegated act as under 978/2012; so the removal is never later than under 978/2012. -/
theorem eba_removal_not_later (lapse act : Date) (hl : lapse.Valid) (ha : act.Valid)
    (h : lapse ≤ act) : ebaRemovalDate lapse ≤ GSP.ebaRemovalApplies act :=
  Date.addMonths_mono hl ha h 36

/-- Art. 17(3): a newly independent country not designated as LDC at the first review is removed
    without delay, on the date of application of the delegated act (input). -/
def newlyIndependentRemoval (actApplies : Date) : Date := actApplies

/-- Art. 18: duty on a product originating in an EBA country: Chapters 1 to 97 except 93 are
    free (the coverage of `GSP.ebaCovered`). -/
def ebaDuty (l : Line) (chapter : Nat) : Duty :=
  if GSP.ebaCovered chapter then {} else l.full

/-- Art. 18: arms and ammunition (Chapter 93) pay the full duty. -/
theorem eba_chapter93 (l : Line) : ebaDuty l 93 = l.full := rfl

/-! ## Readmission (Art. 22) -/

/-- Art. 22(8): the readmission ground applies to EBA countries from 1 January 2029. -/
def ebaReadmissionStart : Date := ⟨2029, 1, 1⟩

/-- Art. 22(3)-(4), (8): the Commission may initiate a readmission withdrawal on `d` only after a
    preliminary proportionality assessment and an enhanced engagement of at least 12 months from
    `start` (the Commission proposal under Art. 25a(5)(a) of the Visa Code for standard GSP and
    GSP+, the Council implementing decision for EBA), and for EBA not before 2029. -/
def readmissionInitiationPossible (a : Arrangement) (start d : Date) (assessed : Bool) : Bool :=
  assessed && decide (start.addMonths 12 ≤ d) && (a != .eba || decide (ebaReadmissionStart ≤ d))

/-- Art. 22(8): no readmission withdrawal for EBA countries in 2028, whatever the engagement. -/
theorem no_eba_readmission_2028 (start : Date) (b : Bool) :
    readmissionInitiationPossible .eba start ⟨2028, 12, 31⟩ b = false := by
  simp [readmissionInitiationPossible]
  intro _ _
  decide

/-! ## Temporary withdrawal common to all arrangements (Arts. 23 to 25) -/

/-- Art. 23(1): grounds for temporary withdrawal. -/
inductive Ground where
  /-- (a) serious and systematic violation of principles of the relevant conventions. -/
  | conventions
  /-- (b) export of goods made by child labour, forced labour, slavery or prison labour. -/
  | childForcedLabour
  /-- (c) customs controls on drugs, anti-terrorism or anti-money laundering. -/
  | drugsTerrorism
  /-- (d) serious and systematic unfair trading practices. -/
  | unfairTrading
  /-- (e) infringement of regional fisheries management objectives. -/
  | fisheries
  deriving DecidableEq, Repr

/-- Art. 23(1)-(2): a ground may be used; (d) not for products subject to anti-dumping or
    countervailing measures, and for WTO-actionable practices only after a WTO determination. -/
def groundAvailable (g : Ground) (adCvdMeasures wtoActionable wtoDetermination : Bool) : Bool :=
  match g with
  | .unfairTrading => !adCvdMeasures && (!wtoActionable || wtoDetermination)
  | _ => true

/-- Art. 23(2): products under anti-dumping measures imposed for other reasons could ground a
    withdrawal under Art. 19(2) of 978/2012, but no longer can. -/
theorem adCvd_exclusion_wider :
    GSP.withdrawalAvailable .unfairTrading false false false = true ∧
      groundAvailable .unfairTrading true false false = false := by decide

/-- Art. 23(5), (17): months of monitoring: six, or two in the urgency procedure. -/
def monitoringMonths (urgent : Bool) : Nat := if urgent then 2 else 6

/-- Art. 23(5): end of the monitoring and evaluation period. -/
def monitoringEnd (notice : Date) (urgent : Bool) : Date :=
  notice.addMonths (monitoringMonths urgent)

/-- Art. 23(7): report within three months from the expiry of the monitoring period. -/
def reportDeadline (hol : List Date) (notice : Date) (urgent : Bool) : Nat :=
  periodEnd hol (monitoringEnd notice urgent) (.months 3)

/-- Art. 23(8), (17): decision within six months (five in the urgency procedure) from the expiry
    of the monitoring period. -/
def decisionDeadline (hol : List Date) (notice : Date) (urgent : Bool) : Nat :=
  periodEnd hol (monitoringEnd notice urgent) (.months (if urgent then 5 else 6))

/-- Art. 23(12), (18): the delegated act applies six months from adoption, or one month from
    publication in the urgency procedure. -/
def withdrawalApplicable (adoption publication : Date) (urgent : Bool) : Date :=
  if urgent then publication.addMonths 1 else adoption.addMonths 6

/-- Art. 23(5)-(8): the ordinary procedure keeps the time limits of Art. 19 of 978/2012. -/
theorem ordinary_eq_978 (hol : List Date) (n : Date) :
    reportDeadline hol n false = GSP.reportDeadline hol n ∧
      decisionDeadline hol n false = GSP.decisionDeadline hol n := ⟨rfl, rfl⟩

/-- Art. 23(17): the urgency procedure never ends later than the ordinary one. -/
theorem urgent_decision_earlier (hol : List Date) (n : Date) (hn : n.Valid) :
    decisionDeadline hol n true ≤ decisionDeadline hol n false := by
  have v2 := Date.addMonths_valid hn 2
  have v6 := Date.addMonths_valid hn 6
  have h1 : periodEnd hol (n.addMonths 2) (.months 5) ≤
      periodEnd hol (n.addMonths 6) (.months 5) :=
    periodEnd_mono v2 v6 (GSP.addMonths_le_of_le hn (by decide)) hol _
  have h2 : periodEnd hol (n.addMonths 6) (.months 5) ≤
      periodEnd hol (n.addMonths 6) (.months 6) :=
    GSP.periodEnd_months_le hol v6 (by decide) (by decide)
  exact Nat.le_trans h1 h2

/-- Art. 23(7): the period for the country's comments on the report does not exceed one
    month. -/
def commentsPeriodValid (months : Nat) : Bool := months ≤ 1

/-- Art. 25(6): the initial withdrawal for origin reasons lasts at most six months (as
    `GSP.originWithdrawalEnd`). -/
def originWithdrawalEnd (start : Date) : Date := GSP.originWithdrawalEnd start

/-! ## Safeguards (Arts. 26 to 37) -/

/-- Art. 27: indicators which may be taken into account: market share, production, stocks,
    production capacity, imports (reusing `GSP.Factor`). -/
def indicators : List GSP.Factor :=
  [.marketShare, .production, .stocks, .productionCapacity, .imports]

/-- Art. 27: the indicators are five of the ten factors of Art. 23 of 978/2012. -/
theorem indicators_sub_978 : ∀ f ∈ indicators, f ∈ GSP.factors := by decide

/-- Arts. 28(3) to (5), 29, 30, 31 and 32: the general safeguard keeps the time limits of
    Arts. 24 to 28 and 32(2) of 978/2012: initiation within one month, conclusion within
    12 months or two, provisional duties for up to 12 months, entry into force within one
    month, at most three years. -/
theorem safeguard_limits (hol : List Date) (r i s p : Date) :
    GSP.initiationDeadline hol r = periodEnd hol r (.months 1) ∧
      GSP.conclusionDeadline hol i true = periodEnd hol i (.months 2) ∧
      GSP.conclusionDeadline hol i false = periodEnd hol i (.months 12) ∧
      GSP.provisionalEnd s = s.addMonths 12 ∧ GSP.art26EntryLatest p = p.addMonths 1 ∧
      GSP.reintroductionEnd s = s.addMonths 36 := ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 33(1): the products of the special safeguard. -/
inductive Art33Product where
  /-- CN 2207 10 00 and 2207 20 00 (ethyl alcohol), Annex IV point 1. -/
  | ethanol
  /-- GSP section S-11a, Annex IV point 3. -/
  | s11a
  /-- GSP section S-11b, Annex IV point 3. -/
  | s11b
  deriving DecidableEq, Repr

/-- Art. 33(1), Annex IV: 47 % (point 1) for ethanol, 37 % (point 3) for S-11a and S-11b. -/
def art33Threshold : Art33Product → Nat
  | .ethanol => 4700
  | _ => 3700

/-- Art. 33(1)-(2): the facts for one country, product group and calendar year (values). -/
structure Art33Facts where
  /-- Art. 33(1): the product group. -/
  product : Art33Product
  /-- Art. 33(2): the country is an EBA beneficiary. -/
  eba : Bool
  /-- Art. 33(1): value of Union imports from the country in the calendar year. -/
  country : Nat
  /-- Art. 33(1): value of Union imports of the same products from all beneficiary countries. -/
  beneficiaries : Nat
  /-- Art. 33(2): value of total Union imports of the same products. -/
  world : Nat
  deriving DecidableEq, Repr

/-- Art. 33(2): not for EBA countries nor countries with at most 6 % of total Union imports. -/
def art33Exempt (f : Art33Facts) : Bool := f.eba || decide (f.country * 100 ≤ 6 * f.world)

/-- Art. 33(1)-(2): the preferences of Arts. 7 and 12 are removed. -/
def art33Removal (f : Art33Facts) : Bool :=
  !art33Exempt f && decide (art33Threshold f.product * f.beneficiaries < f.country * 10000)

/-- Art. 33(3): the removal applies two months from publication (as `GSP.art29Effect`). -/
def art33Effect (publication : Date) : Date := GSP.art29Effect publication

/-- Art. 33(2): never for EBA countries. -/
theorem art33_not_eba (f : Art33Facts) (h : f.eba = true) : art33Removal f = false := by
  simp [art33Removal, art33Exempt, h]

/-- Art. 33(1): removal is monotone in the country's imports. -/
theorem art33_mono (f : Art33Facts) (v : Nat) (hv : f.country ≤ v) (h : art33Removal f = true) :
    art33Removal { f with country := v } = true := by
  simp only [art33Removal, art33Exempt, Bool.and_eq_true, Bool.not_eq_true',
    Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨he, hx⟩, ht⟩ := h
  refine ⟨⟨he, ?_⟩, ?_⟩
  · have := Nat.mul_le_mul_right 100 hv
    omega
  · exact Nat.lt_of_lt_of_le ht (Nat.mul_le_mul_right 10000 hv)

/-- Art. 34(1): rice, CN 1006 10, 1006 20 and 1006 30. Reference volume: the arithmetic mean of
    the annual volumes given (rounded down). -/
def riceReference (annual : List Nat) : Nat := annual.sum / annual.length

/-- Art. 34(4): the years of the reference: 2015 to 2024 for 2027, the ten preceding calendar
    years for later years. -/
def riceReferenceYears (y : Nat) : List Nat :=
  if y = 2027 then (List.range 10).map (2015 + ·) else (List.range 10).map (y - 10 + ·)

/-- Art. 34(4): for 2027 the reference does not use 2025 and 2026. -/
theorem rice_2027_years :
    riceReferenceYears 2027 = [2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024] ∧
      riceReferenceYears 2028 = [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027] := by
  decide

/-- Art. 34(1)-(2): cumulative imports in the calendar year exceed the reference by at least
    45 %, and the country's share of total Union rice imports exceeds 6 %. -/
def riceTriggered (reference cumulative countryShareNum worldNum : Nat) : Bool :=
  !decide (countryShareNum * 100 ≤ 6 * worldNum) && decide (reference < cumulative) &&
    decide (reference * 145 ≤ cumulative * 100)

/-- Art. 34(1) second subparagraph: the tariff-rate quota of the following year equals the
    reference volume of the year of the suspension. -/
def riceQuota (reference : Nat) : Nat := reference

/-- Art. 34(1): the trigger is monotone in cumulative imports. -/
theorem rice_mono (r c c' s w : Nat) (h : c ≤ c') (ht : riceTriggered r c s w = true) :
    riceTriggered r c' s w = true := by
  simp only [riceTriggered, Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := ht
  refine ⟨⟨h1, by omega⟩, ?_⟩
  have := Nat.mul_le_mul_right 100 h
  omega

/-- Art. 34(3): the first implementing act applies from 1 January 2027. -/
def riceStart : Date := ⟨2027, 1, 1⟩

/-- Art. 37(4): the assessment lasts at most six months, extendable by at most six. -/
def surveillanceAssessmentValid (months extension : Nat) : Bool := months ≤ 6 && extension ≤ 6

/-- Art. 37(2), (5): the duties apply from the day following publication, for 12 months unless
    extended. -/
def surveillanceDuties (publication : Date) : Date × Date :=
  (publication.addDays 1, (publication.addDays 1).addMonths 12)

/-! ## Common provisions (Arts. 39, 41, 45, 14, 49) and the applicable duty -/

/-- Art. 39(3): cumulation is granted on request where (a) it is necessary for the country's
    needs, (b) it creates no undue trade difficulties for other eligible countries, and (c) the
    country cannot comply with the rules of origin without it. -/
def cumulationGranted (requested necessary noUndueDifficulty cannotComply : Bool) : Bool :=
  requested && necessary && noUndueDifficulty && cannotComply

/-- Art. 41: the finishing rules are those of Art. 34 of 978/2012. -/
theorem art41_eq_978 (r : Nat) : GSP.finishAdValorem r = if r ≤ 100 then 0 else r / 10 * 10 :=
  rfl

/-- Art. 45(6): end of the objection period, two months from notification, four if extended
    (as `GSP.objectionEnd`). -/
def objectionEnd (notification : Date) (extended : Bool) : Date :=
  GSP.objectionEnd notification extended

/-- Art. 14(1), 49 first paragraph: the `k`-th triennial report is due by 1 January 2030 + 3k. -/
def triennialReportDue (k : Nat) : Date := ⟨2030 + 3 * k, 1, 1⟩

/-- Art. 49 second paragraph: report on the application of the Regulation by 1 January 2033. -/
def applicationReportDue : Date := ⟨2033, 1, 1⟩

/-- Arts. 2(4)-(6), 39(1): the status of the country of origin and of the product. -/
structure Claim where
  /-- Art. 39(1): the product originates in the beneficiary country. -/
  originating : Bool
  /-- Annex I column C: standard GSP beneficiary. -/
  standard : Bool
  /-- Annex I column C or Art. 51(3): GSP+ beneficiary. -/
  gspPlus : Bool
  /-- Annex I column C: EBA beneficiary. -/
  eba : Bool
  /-- Annex III: product of the standard GSP and GSP+. -/
  annexIII : Bool
  /-- Art. 11(1), Annex VII: product of GSP+ only. -/
  annexVII : Bool
  /-- CN chapter (Art. 18). -/
  chapter : Nat
  /-- Art. 8: the section is graduated for the country. -/
  graduated : Bool := false
  /-- Annex II: the preferences are temporarily withdrawn for the product. -/
  withdrawn : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 7, 12, 18, 39, 52: the preferential duties available for a claim on a date. -/
def availableDuties (c : Claim) (l : Line) (d : Date) : List Duty :=
  if !c.originating || c.withdrawn then []
  else
    (if c.eba && arrangementApplies .eba d then [ebaDuty l c.chapter] else []) ++
    (if c.gspPlus && (c.annexIII || c.annexVII) && arrangementApplies .gspPlus d then
      [gspPlusDuty l] else []) ++
    (if c.standard && c.annexIII && arrangementApplies .general d then
      [standardDuty l c.graduated] else [])

/-- Arts. 7, 12, 18, 39 and the lowest-duty assumption: the duty payable in cents (reusing
    `GSP.minAmount`), never above the full duty. -/
def payable (c : Claim) (l : Line) (d : Date) (q : Quantity) : Nat :=
  GSP.minAmount (availableDuties c l d) q (l.full.amount q)

/-- Arts. 7, 39: a preference never increases the duty. -/
theorem payable_le_full (c : Claim) (l : Line) (d : Date) (q : Quantity) :
    payable c l d q ≤ l.full.amount q :=
  GSP.minAmount_le_init _ _ _

/-- Art. 52: before 1 January 2027 this Regulation grants no preference (978/2012 still
    governs). -/
theorem no_preference_before_2027 (c : Claim) (l : Line) (d : Date) (q : Quantity)
    (h : d < applicationStart) : payable c l d q = l.full.amount q := by
  have h' : ¬ applicationStart ≤ d := fun h2 => absurd h (Nat.not_lt.mpr h2)
  simp [payable, availableDuties, arrangementApplies, h', GSP.minAmount]

/-- Arts. 18, 52: an originating EBA product of a covered chapter is free from 2027 on, also
    after 2036. -/
theorem eba_payable_zero (c : Claim) (l : Line) (d : Date) (q : Quantity)
    (ho : c.originating = true) (hw : c.withdrawn = false) (he : c.eba = true)
    (hc : GSP.ebaCovered c.chapter = true) (hd : applicationStart ≤ d) : payable c l d q = 0 := by
  have hmem : ebaDuty l c.chapter ∈ availableDuties c l d := by
    simp [availableDuties, ho, hw, he, eba_survives d hd]
  have := GSP.minAmount_le_mem _ q (l.full.amount q) _ hmem
  have hz : (ebaDuty l c.chapter).amount q = 0 := by
    simp [ebaDuty, hc, Duty.amount, Duty.num, Duty.baseNum, EuLaw.Customs.Duty.advNum]
  unfold payable
  omega

/-- Annex II: a withdrawn product pays the full duty. -/
theorem withdrawn_full (c : Claim) (l : Line) (d : Date) (q : Quantity) (h : c.withdrawn = true) :
    payable c l d q = l.full.amount q := by
  simp [payable, availableDuties, h, GSP.minAmount]

end EuLaw.Trade.GSP2026
