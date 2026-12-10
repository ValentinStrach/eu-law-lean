import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2021/1059: European territorial cooperation (Interreg) 2021-2027

Source: Regulation (EU) 2021/1059 of the European Parliament and of the Council of 24 June 2021
on specific provisions for the European territorial cooperation goal (Interreg) supported by the
European Regional Development Fund and external financing instruments, OJ L 231, 30.6.2021,
p. 94, <http://publications.europa.eu/resource/celex/32021R1059>, text retrieved from CELLAR on
10 December 2026. Read together with the Common Provisions Regulation (EU) 2021/1060 (CPR,
consolidated version 02021R1060-20260701) and the ERDF Regulation (EU) 2021/1058 as amended by
Regulation (EU) 2025/1914 (mid-term review), which apply to Interreg programmes (Art. 1, fifth
paragraph) except where this Regulation provides otherwise.

## Legal status on 10 December 2026

* In force since 1 July 2021 (Art. 65: day after publication on 30 June 2021). CELLAR lists a
  single consolidated version, 02021R1059-20210630 (the original text), and no amending act; the
  only later acts linked to it are two corrigenda (32021R1059R(01) and R(02)). The Regulation has
  never been amended.
* The 2025 mid-term review did not amend it. Regulation (EU) 2025/1914 of 18 September 2025
  amends the ERDF Regulation 2021/1058 and the JTF Regulation 2021/1056; its recital 9 states
  that amendments to Interreg programmes are submitted under Art. 19 of this Regulation, and the
  new ERDF Art. 3(1a) and 3(1c) pay exceptional one-off pre-financing "in addition to the yearly
  pre-financing ... in Article 51(2), (3) and (4) of Regulation (EU) 2021/1059"; recital 10 says
  the additional one-off pre-financing (new ERDF Art. 7a(1)) is paid for programmes under both
  goals, Interreg included. Those ERDF rules reach Interreg programmes through Art. 1 and are
  modelled in the section "Mid-term review" below.
* Programme period 1 January 2021 to 31 December 2027 (Art. 16(2)); eligibility of expenditure
  until 31 December 2029 (CPR Art. 63(2)); final performance report by 15 February 2031 (Art. 33).
* Pending, not modelled: the Commission proposal COM(2025) 552 of 16 July 2025 (procedure
  2025/0238(COD)) for a Regulation on the ERDF "including for European Territorial Cooperation
  (Interreg)" and the Cohesion Fund for 2028 to 2034, inside the National and Regional
  Partnership Plans framework, without Interreg thematic concentration. Still under negotiation
  in 2026.

## Corrections to the task brief

* "Cross-border eligibility of NUTS 3 regions within 25 km" is not a rule of this Regulation.
  Art. 4(1) makes eligible the NUTS 3 regions along all land borders and the NUTS 3 regions along
  maritime borders "separated by a maximum of 150 km of sea". The 25 km figure belongs to the
  allocation method of CPR Annex XXVI, point 8 (population living within 25 km of a border, and
  NUTS 3 regions with at least half of their population within 25 km of a border), which shares
  out the money among Member States, not the eligibility of regions. Both are modelled, and the
  difference is a theorem.
* "Co-financing max 80 %": correct for strands A, B and C (Art. 13(1)), but strand D is capped at
  85 % (Art. 13(2)), and a higher rate may be fixed in IPA III or NDICI acts where the ERDF is
  50 % or less of the Union allocation (Art. 13(3), (4)).
* "Thematic concentration 60 % on policy objectives": 60 % to policy objective 2 plus at most two
  other policy objectives (Art. 15(1)); for internal land-border programmes, policy objectives 2
  and 4 plus at most two others. It does not apply to strand C (Art. 15(4) instead).
* "Small project funds 20 %": two distinct 20 % ceilings: small project funds may take at most
  20 % of the programme allocation (Art. 25(1)), and the management costs of the beneficiary at
  most 20 % of the eligible cost of the fund (Art. 25(5)).
* The decommitment rule is not in this Regulation: CPR Art. 105 (n+3 for the commitments of 2021
  to 2026) applies through Art. 1.
* The strand percentages of Art. 9(2) are rounded to one decimal: the stated amounts sum exactly
  to EUR 8 050 000 000 but are not exactly 72,2 %, 18,2 %, 6,1 % and 3,5 % of it (theorems).

## Provisions modelled

* Art. 3: the four strands (A internal and external cross-border, B transnational, C
  interregional with its four programmes, D outermost regions).
* Arts. 4 to 7: geographical coverage: NUTS 3 along land borders and maritime borders up to
  150 km (A), non-Union territories coverable (Art. 4(2), 5(3)), NUTS 2 (B), whole Union (C), the
  nine outermost regions of Art. 349 TFEU (D). CPR Annex XXVI point 8 allocation criteria and the
  25 km test.
* Art. 9: EUR 8 050 000 000 (2018 prices) and the strand split; Art. 9(4) transfers of up to 15 %
  between strands A, B and D.
* Art. 13: maximum co-financing rates.
* Art. 15: thematic concentration (60 %, internal land borders, 20 % governance, 5 % security,
  80 % for macro-regional strategies, INTERACT and ESPON).
* Arts. 16, 18, 19: submission deadline, Commission observation and approval periods, amendment
  periods, transfers between priorities without a Commission decision (10 % and 5 %).
* Arts. 23 to 26: partnership within operations, sole partners, cooperation criteria, lead
  partner; small-scale projects and small project funds.
* Art. 27: technical assistance flat rates and the EUR 500 000 top-up.
* Arts. 28, 31 to 33, 35, 36: monitoring committee, review, data transmission dates, final
  performance report, evaluation, communication thresholds and the 2 % sanction.
* Arts. 39, 41, 52, 57: staff and travel flat rates, EUR 250 recovery waiver, large
  infrastructure projects of at least EUR 2 500 000.
* Arts. 48, 49: audit opinion dates and the 2 % error-rate thresholds of the common sample.
* Art. 51: yearly pre-financing; Art. 59: financing agreement deadlines; Art. 62: delegation.
* CPR Arts. 63(2), 105: eligibility period and decommitment; ERDF Art. 3(1a), 3(1c) and 7a as
  inserted by Regulation 2025/1914: exceptional and additional one-off pre-financing, the 10 %
  threshold and the extension of eligibility to 31 December 2030.

## Arithmetic and assumptions

* Amounts are natural numbers of euros; percentages are basis points (1 % = 100 bp). A share
  test "at most p % of x" is `100 * a ≤ p * x`, without division.
* "Between EUR 30 000 000 and EUR 50 000 000" (Art. 27(4)) is read inclusively.
* Art. 23(1), second subparagraph, "at least two of which shall be beneficiaries from Member
  States" is read as beneficiaries located in at least two distinct Member States.
* Art. 15(1): the "maximum of two other policy objectives" are those the programme selects; the
  test below takes the most favourable choice (the two largest other policy objectives), which
  is what a programme that complies can always declare.
* Periods "within n months" use Reg. 1182/71 Art. 3, including the Art. 3(4) move to the next
  working day; holidays are a parameter.
* Whether the ERDF Art. 7a(5) extension to 31 December 2030 applies to a given Interreg programme
  is an input (`MtrStatus.extended`): Art. 7a(5) speaks of "programme amendments" generally,
  while Art. 7a(1) and (10) single out Investment for jobs and growth programmes for the higher
  9,5 % pre-financing and the higher co-financing rate. The ERDF Art. 3(1c) increase of the
  co-financing rate by 10 points derogates from CPR Art. 112(3), (4), which do not govern
  Interreg rates (Art. 13 does), so it is not applied to Interreg programmes here.

Not modelled: the content of the programme template (Annex), the cross-fund strategy documents
(Art. 10), return of resources (Art. 12) beyond its dates, indicators (Art. 34), cost category
lists (Arts. 40 to 44), indirect management (Art. 61).
-/

namespace EuLaw.Regional.Interreg

open EuLaw.Time

/-! ## Strands and programme kinds (Art. 3) -/

/-- Art. 3: the four Interreg strands. -/
inductive Strand where
  /-- Art. 3(1): cross-border cooperation (Interreg A). -/
  | A
  /-- Art. 3(2): transnational cooperation (Interreg B). -/
  | B
  /-- Art. 3(3): interregional cooperation (Interreg C). -/
  | C
  /-- Art. 3(4): outermost regions' cooperation (Interreg D). -/
  | D
  deriving DecidableEq, Repr

/-- Art. 3(3)(a) to (d): the four Interreg C programmes. -/
inductive CProgramme where
  | interregEurope
  | urbact
  | interact
  | espon
  deriving DecidableEq, Repr

/-- The kind of an Interreg programme, with the facts that the rates and tests depend on. -/
inductive Kind where
  /-- Art. 3(1)(a): internal cross-border cooperation; `land` when along internal land borders
      (Art. 15(1), second subparagraph). -/
  | internalCB (land : Bool)
  /-- Art. 3(1)(b): external cross-border cooperation (IPA III CBC or Interreg NEXT). -/
  | externalCB
  /-- Art. 3(2): transnational. -/
  | transnational
  /-- Art. 3(3): interregional. -/
  | interregional (p : CProgramme)
  /-- Art. 3(4): outermost regions. -/
  | outermost
  deriving DecidableEq, Repr

/-- The strand of a programme kind. -/
def Kind.strand : Kind → Strand
  | .internalCB _ | .externalCB => .A
  | .transnational => .B
  | .interregional _ => .C
  | .outermost => .D

/-! ## Geographical coverage (Arts. 4 to 7) and allocation criteria (CPR Annex XXVI) -/

/-- Art. 4(1): maximum width of sea separating maritime border regions, in km. -/
def maxSeaKm : Nat := 150

/-- A NUTS 3 region of the Union, as far as Art. 4(1) is concerned. -/
structure Nuts3 where
  /-- Along an internal or external land border. -/
  landBorder : Bool
  /-- Width of sea to the nearest region of another country across a maritime border, if any. -/
  seaKm : Option Nat
  /-- Population (for CPR Annex XXVI). -/
  population : Nat
  /-- Population living within 25 km of a border (for CPR Annex XXVI). -/
  within25km : Nat
  deriving Repr

/-- Art. 4(1): a NUTS 3 region of the Union is supported by the ERDF for cross-border
    cooperation if it lies along a land border, or along a maritime border separated by at most
    150 km of sea (subject to adjustments for coherence, not modelled). -/
def Nuts3.crossBorderEligible (r : Nuts3) : Bool :=
  r.landBorder || match r.seaKm with
    | some d => d ≤ maxSeaKm
    | none => false

/-- CPR Annex XXVI, point 8(a): a NUTS 3 region counts for the first allocation criterion if it
    is a border region or if at least half of its population lives within 25 km of the border. -/
def Nuts3.countsForAllocation (r : Nuts3) (borderRegion : Bool) : Bool :=
  borderRegion || decide (r.population ≤ 2 * r.within25km)

/-- Art. 4(1): the 150 km limit is inclusive and monotone: a maritime region at a smaller
    distance is eligible whenever one at a larger distance is. -/
theorem sea_monotone (d e : Nat) (h : d ≤ e) (he : e ≤ maxSeaKm) (p w : Nat) :
    (Nuts3.mk false (some d) p w).crossBorderEligible = true := by
  simp [Nuts3.crossBorderEligible]; omega

/-- Art. 4(1) and the brief's "25 km": eligibility does not depend on the population within
    25 km of the border. A land-border region with nobody within 25 km of the border is
    eligible, although it does not count for criterion 8(a) of the allocation unless it is a
    border region. -/
theorem eligibility_ignores_25km (p : Nat) (hp : 0 < p) :
    (Nuts3.mk true none p 0).crossBorderEligible = true ∧
    (Nuts3.mk true none p 0).countsForAllocation false = false := by
  simp [Nuts3.crossBorderEligible, Nuts3.countsForAllocation]; omega

/-- A maritime region 151 km away is not eligible under Art. 4(1). -/
theorem sea_151_not_eligible : (Nuts3.mk false (some 151) 0 0).crossBorderEligible = false := by
  decide

/-- CPR Annex XXVI, point 8: allocation criteria for strands A, B and D. -/
inductive Criterion where
  /-- (a) population of NUTS 3 border regions and of regions with half their population within
      25 km of the border. -/
  | borderRegions
  /-- (b) population living within 25 km of the borders. -/
  | within25km
  /-- (c) total population of the Member States. -/
  | total
  /-- (d) total population of outermost regions. -/
  | outermost
  deriving DecidableEq, Repr

/-- CPR Annex XXVI, point 8: weightings in basis points (45,8 %, 30,5 %, 20 %, 3,7 %). -/
def Criterion.weight : Criterion → Nat
  | .borderRegions => 4580
  | .within25km => 3050
  | .total => 2000
  | .outermost => 370

/-- All criteria. -/
def criteria : List Criterion := [.borderRegions, .within25km, .total, .outermost]

/-- CPR Annex XXVI, point 8: the weightings sum to 100 %. -/
theorem criteria_weights_sum : (criteria.map Criterion.weight).sum = 10000 := by decide

/-- CPR Annex XXVI, point 8, last subparagraph: the share of the cross-border strand is the sum
    of criteria (a) and (b), 76,3 %; transnational 20 %; outermost 3,7 %. -/
def allocationShare : Strand → Nat
  | .A => Criterion.borderRegions.weight + Criterion.within25km.weight
  | .B => Criterion.total.weight
  | .C => 0
  | .D => Criterion.outermost.weight

/-- The three strand shares of the allocation method are 76,3 %, 20 % and 3,7 %, and sum to
    100 %; strand C is not allocated by Member State. -/
theorem allocationShare_values :
    allocationShare .A = 7630 ∧ allocationShare .B = 2000 ∧ allocationShare .D = 370 ∧
    allocationShare .A + allocationShare .B + allocationShare .D = 10000 ∧
    allocationShare .C = 0 := by decide

/-- Non-Union territories named in Arts. 4(2) and 5(3). -/
inductive Territory where
  | norway | switzerland | unitedKingdom | andorra | liechtenstein | monaco | sanMarino
  | iceland | faroeIslands
  deriving DecidableEq, Repr

/-- Art. 4(2): territories that internal cross-border programmes may cover. -/
def Territory.inCrossBorder : Territory → Bool
  | .norway | .switzerland | .unitedKingdom | .andorra | .liechtenstein | .monaco
  | .sanMarino => true
  | .iceland | .faroeIslands => false

/-- Art. 5(3)(a), (c): territories that transnational programmes may cover. -/
def Territory.inTransnational : Territory → Bool := fun _ => true

/-- Arts. 4(2) and 5(3): every territory coverable by an internal cross-border programme is
    coverable by a transnational one, but not conversely (Iceland, Faroe Islands). -/
theorem crossBorder_sub_transnational (t : Territory) :
    t.inCrossBorder = true → t.inTransnational = true := by cases t <;> decide

theorem iceland_only_transnational :
    Territory.iceland.inCrossBorder = false ∧ Territory.iceland.inTransnational = true := by
  decide

/-- Art. 7(1) and the first paragraph of Art. 349 TFEU: the outermost regions. -/
inductive OutermostRegion where
  | guadeloupe | frenchGuiana | martinique | mayotte | reunion | saintMartin
  | azores | madeira | canaryIslands
  deriving DecidableEq, Repr

/-- The nine outermost regions. -/
def outermostRegions : List OutermostRegion :=
  [.guadeloupe, .frenchGuiana, .martinique, .mayotte, .reunion, .saintMartin, .azores, .madeira,
   .canaryIslands]

/-- Art. 349 TFEU lists nine outermost regions, all supported under strand D (Art. 7(1)). -/
theorem nine_outermost : outermostRegions.length = 9 := by decide

/-- NUTS level of the regions supported by the ERDF, by strand (Arts. 4(1), 5(1)); strand C
    covers the whole Union (Art. 6(1)) and strand D the outermost regions (Art. 7(1)). -/
def nutsLevel : Strand → Option Nat
  | .A => some 3
  | .B => some 2
  | .C | .D => none

/-! ## Budget (Art. 9) -/

/-- Art. 9(1): ERDF resources for Interreg, EUR 8 050 000 000 in 2018 prices. -/
def total : Nat := 8050000000

/-- Art. 9(2): amounts per strand, in euros (2018 prices). -/
def strandAmount : Strand → Nat
  | .A => 5812790000
  | .B => 1466000000
  | .C => 490000000
  | .D => 281210000

/-- Art. 9(2): stated percentages, in tenths of a percent (72,2 %, 18,2 %, 6,1 %, 3,5 %). -/
def strandPermille : Strand → Nat
  | .A => 722
  | .B => 182
  | .C => 61
  | .D => 35

/-- All strands. -/
def strands : List Strand := [.A, .B, .C, .D]

/-- Art. 9(2): the four amounts sum exactly to the EUR 8 050 000 000 of Art. 9(1). -/
theorem strand_amounts_sum : (strands.map strandAmount).sum = total := by decide

/-- Art. 9(2): the stated percentages sum to 100 %. -/
theorem strand_permille_sum : (strands.map strandPermille).sum = 1000 := by decide

/-- Art. 9(2): each stated percentage is the amount's share of the total rounded to one decimal
    (the difference is at most half a tenth of a percent). -/
theorem strand_percent_rounded (s : Strand) :
    2 * (strandAmount s * 1000) ≤ 2 * (total * strandPermille s) + total ∧
    2 * (total * strandPermille s) ≤ 2 * (strandAmount s * 1000) + total := by
  cases s <;> decide

/-- Art. 9(2): but no amount is exactly its stated percentage: e.g. 72,2 % of the total is
    EUR 5 812 100 000, not EUR 5 812 790 000. The amounts, not the percentages, are binding
    figures here (they are what sums to the total). -/
theorem strand_percent_not_exact (s : Strand) : strandAmount s * 1000 ≠ total * strandPermille s := by
  cases s <;> decide

/-- Art. 9(2): strand A is more than seven tenths of the resources and the largest strand. -/
theorem strandA_largest (s : Strand) : strandAmount s ≤ strandAmount .A := by cases s <;> decide

/-- Art. 9(4): a Member State's transfers between strands A, B and D (strand C is excluded:
    its share is not communicated per Member State, Art. 9(3)). -/
structure StrandTransfers where
  /-- The Member State's allocation per strand, as communicated under Art. 9(3). -/
  a : Nat
  b : Nat
  d : Nat
  aToB : Nat
  aToD : Nat
  bToA : Nat
  bToD : Nat
  dToA : Nat
  dToB : Nat
  deriving Repr

/-- Art. 9(4): up to 15 % of the allocation of each strand may leave it. -/
def StrandTransfers.valid (t : StrandTransfers) : Bool :=
  decide (100 * (t.aToB + t.aToD) ≤ 15 * t.a) && decide (100 * (t.bToA + t.bToD) ≤ 15 * t.b) &&
  decide (100 * (t.dToA + t.dToB) ≤ 15 * t.d)

/-- The resulting allocations of strands A, B and D. -/
def StrandTransfers.newA (t : StrandTransfers) : Nat := t.a - (t.aToB + t.aToD) + t.bToA + t.dToA
def StrandTransfers.newB (t : StrandTransfers) : Nat := t.b - (t.bToA + t.bToD) + t.aToB + t.dToB
def StrandTransfers.newD (t : StrandTransfers) : Nat := t.d - (t.dToA + t.dToB) + t.aToD + t.bToD

/-- Art. 9(4): valid transfers keep the Member State's total for strands A, B and D. -/
theorem transfers_conserve (t : StrandTransfers) (h : t.valid = true) :
    t.newA + t.newB + t.newD = t.a + t.b + t.d := by
  simp [StrandTransfers.valid] at h
  simp only [StrandTransfers.newA, StrandTransfers.newB, StrandTransfers.newD]
  omega

/-- Art. 9(4): after valid transfers, each strand keeps at least 85 % of its allocation. -/
theorem transfers_floor (t : StrandTransfers) (h : t.valid = true) :
    85 * t.a ≤ 100 * t.newA ∧ 85 * t.b ≤ 100 * t.newB ∧ 85 * t.d ≤ 100 * t.newD := by
  simp [StrandTransfers.valid] at h
  simp only [StrandTransfers.newA, StrandTransfers.newB, StrandTransfers.newD]
  omega

/-! ## Co-financing (Art. 13) -/

/-- The Union funding of a programme: ERDF and external financing instruments (IPA III, NDICI,
    OCTP), and which instruments take part. -/
structure Funding where
  kind : Kind
  erdf : Nat
  external : Nat
  ipa : Bool
  ndici : Bool
  deriving Repr

/-- Art. 13(3), (4): the ERDF is 50 % or less of the total Union allocation and IPA III or NDICI
    support the programme. -/
def Funding.erdfMinority (f : Funding) : Bool :=
  (f.ipa || f.ndici) && decide (2 * f.erdf ≤ f.erdf + f.external)

/-- Art. 13(1), (2): the ceiling set by this Regulation, in basis points: 80 %, or 85 % for
    strand D. -/
def baseCeiling (k : Kind) : Nat := if k.strand == .D then 8500 else 8000

/-- Art. 13: maximum co-financing rate, in basis points. `other` is a higher rate fixed in the
    IPA III Regulation, Regulation 2021/947 or Decision 2013/755/EU (or acts under them), if any.
    It counts for strand D (Art. 13(2)) and, for other strands, only where the ERDF is a minority
    of the Union allocation (Art. 13(3), (4)). Never above 100 %. -/
def maxRate (f : Funding) (other : Option Nat) : Nat :=
  let base := baseCeiling f.kind
  match other with
  | some r => if f.kind.strand == .D || f.erdfMinority then max base (min r 10000) else base
  | none => base

/-- Art. 13: a programme co-financing rate complies. -/
def rateComplies (f : Funding) (other : Option Nat) (rate : Nat) : Bool := rate ≤ maxRate f other

/-- Art. 13(1), (2): without a higher rate fixed in an external instrument, the ceiling is 80 %
    or, for strand D, 85 %. -/
theorem maxRate_none (f : Funding) : maxRate f none = baseCeiling f.kind := rfl

/-- Art. 13(3), (4): a programme of strands A, B or C in which the ERDF is the majority of the
    Union allocation stays at 80 %, whatever the external instruments fix. -/
theorem erdf_majority_80 (f : Funding) (r : Option Nat) (hs : f.kind.strand ≠ .D)
    (hm : f.erdfMinority = false) : maxRate f r = 8000 := by
  cases r <;> simp [maxRate, baseCeiling, hs, hm]

/-- Art. 13: the maximum rate is never above 100 % and never below 80 %. -/
theorem maxRate_bounds (f : Funding) (r : Option Nat) :
    8000 ≤ maxRate f r ∧ maxRate f r ≤ 10000 := by
  have hb : 8000 ≤ baseCeiling f.kind ∧ baseCeiling f.kind ≤ 8500 := by
    unfold baseCeiling; split <;> omega
  cases r with
  | none => simp only [maxRate]; omega
  | some x => simp only [maxRate]; split <;> omega

/-- The Union contribution to eligible expenditure at a co-financing rate (rounded down). -/
def unionContribution (eligible rate : Nat) : Nat := eligible * rate / 10000

/-- At a complying rate without external top-up, the Union pays at most 85 % of the eligible
    expenditure, and for strands A to C at most 80 %. -/
theorem contribution_le (f : Funding) (eligible rate : Nat) (h : rateComplies f none rate = true) :
    100 * unionContribution eligible rate ≤ 85 * eligible := by
  have hb : baseCeiling f.kind ≤ 8500 := by unfold baseCeiling; split <;> omega
  simp only [rateComplies, maxRate] at h
  have h2 : rate ≤ baseCeiling f.kind := of_decide_eq_true h
  simp only [unionContribution]
  have : eligible * rate ≤ eligible * 8500 := Nat.mul_le_mul_left _ (by omega)
  have := Nat.div_mul_le_self (eligible * rate) 10000
  omega

/-! ## Thematic concentration (Art. 15) -/

/-- Policy objectives of CPR Art. 5(1) and the Interreg-specific objectives of Art. 14(4), (5). -/
inductive Objective where
  | po1 | po2 | po3 | po4 | po5
  /-- Art. 14(4): a better cooperation governance. -/
  | governance
  /-- Art. 14(5): a safer and more secure Europe. -/
  | security
  deriving DecidableEq, Repr

/-- The ERDF contribution (and external instrument allocations) of a programme by objective. -/
structure Allocation where
  po1 : Nat
  po2 : Nat
  po3 : Nat
  po4 : Nat
  po5 : Nat
  governance : Nat
  security : Nat
  deriving Repr

/-- Total allocation. -/
def Allocation.total (x : Allocation) : Nat :=
  x.po1 + x.po2 + x.po3 + x.po4 + x.po5 + x.governance + x.security

/-- Largest sum of two of three amounts. -/
def top2of3 (a b c : Nat) : Nat := max (a + b) (max (a + c) (b + c))

/-- Largest sum of two of four amounts. -/
def top2of4 (a b c d : Nat) : Nat :=
  max (max (a + b) (max (a + c) (a + d))) (max (b + c) (max (b + d) (c + d)))

/-- Art. 15(1), first subparagraph: the amount concentrated on PO 2 and the two most favourable
    other policy objectives. -/
def Allocation.concentratedGeneral (x : Allocation) : Nat := x.po2 + top2of4 x.po1 x.po3 x.po4 x.po5

/-- Art. 15(1), second subparagraph: internal land borders: PO 2 and PO 4 and two others. -/
def Allocation.concentratedLand (x : Allocation) : Nat := x.po2 + x.po4 + top2of3 x.po1 x.po3 x.po5

/-- Art. 15: the thematic concentration requirements for a programme of the given kind. For
    strand B, `mrsShare` is the part of the allocation contributing to a macro-regional or
    sea-basin strategy the programme supports, if any (Art. 15(3); technical assistance is not a
    separate priority in Interreg, Art. 27(1)). -/
def concentrationMet (k : Kind) (x : Allocation) (mrsShare : Option Nat := none) : Bool :=
  let t := x.total
  let caps := decide (100 * x.governance ≤ 20 * t) && decide (100 * x.security ≤ 5 * t)
  match k with
  | .internalCB true => decide (100 * x.concentratedLand ≥ 60 * t) && caps
  | .internalCB false | .externalCB | .outermost =>
      decide (100 * x.concentratedGeneral ≥ 60 * t) && caps
  | .transnational =>
      decide (100 * x.concentratedGeneral ≥ 60 * t) && caps &&
      (match mrsShare with
       | some m => decide (100 * m ≥ 80 * t)
       | none => true)
  | .interregional .interact | .interregional .espon => decide (x.governance = t)
  | .interregional .interregEurope | .interregional .urbact => decide (x.security = 0)

/-- Art. 15(1): the internal land-border rule is never stricter than the general one: whatever
    meets 60 % on PO 2 and two others also meets 60 % on PO 2, PO 4 and two others. -/
theorem general_le_land (x : Allocation) : x.concentratedGeneral ≤ x.concentratedLand := by
  simp only [Allocation.concentratedGeneral, Allocation.concentratedLand, top2of3, top2of4]
  omega

/-- Art. 15(1), (2): a strand A, B or D programme cannot put everything on the governance
    objective: it fails both the 60 % concentration and the 20 % governance cap. -/
theorem governance_only_fails (k : Kind) (hk : k.strand ≠ .C) (g : Nat) (hg : 0 < g) :
    concentrationMet k ⟨0, 0, 0, 0, 0, g, 0⟩ none = false := by
  cases k with
  | internalCB land =>
    cases land <;>
      simp [concentrationMet, Allocation.total, Allocation.concentratedLand,
        Allocation.concentratedGeneral, top2of3, top2of4] <;> omega
  | externalCB | outermost | transnational =>
    simp [concentrationMet, Allocation.total, Allocation.concentratedGeneral, top2of4] <;> omega
  | interregional p => exact absurd rfl hk

/-- Art. 15(4): INTERACT and ESPON put everything on governance, which no strand A, B or D
    programme can do. -/
theorem interact_all_governance (g : Nat) :
    concentrationMet (.interregional .interact) ⟨0, 0, 0, 0, 0, g, 0⟩ = true := by
  simp [concentrationMet, Allocation.total]

/-! ## Programme procedure (Arts. 16, 18, 19) -/

/-- Art. 16(2): first day of the programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩
/-- Art. 16(2): last day of the programme period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩
/-- Art. 65: entry into force on the day following publication (OJ L 231, 30.6.2021). -/
def entryIntoForce : Date := ⟨2021, 7, 1⟩

/-- Art. 16(4): submission deadline. For a programme with external financing, nine months after
    the multi-annual strategy document (if `strategyAdopted` is given); otherwise 2 April 2022. -/
def submissionDeadline (hol : List Date) (strategyAdopted : Option Date) : Nat :=
  match strategyAdopted with
  | some d => Reg1182_71.periodEnd hol d (.months 9)
  | none => (⟨2022, 4, 2⟩ : Date).toDays

/-- Art. 18(2): the Commission may make observations within three months of submission. -/
def observationsEnd (hol : List Date) (submitted : Date) : Nat :=
  Reg1182_71.periodEnd hol submitted (.months 3)

/-- Art. 18(4): approval no later than five months after the first submission. -/
def approvalDeadline (hol : List Date) (firstSubmitted : Date) : Nat :=
  Reg1182_71.periodEnd hol firstSubmitted (.months 5)

/-- Art. 19(2): observations on an amendment within two months. -/
def amendmentObservationsEnd (hol : List Date) (submitted : Date) : Nat :=
  Reg1182_71.periodEnd hol submitted (.months 2)

/-- Art. 19(4): decision on an amendment no later than four months after submission. -/
def amendmentDecisionDeadline (hol : List Date) (submitted : Date) : Nat :=
  Reg1182_71.periodEnd hol submitted (.months 4)

/-- Art. 19(5): a transfer between priorities without a Commission decision: cumulatively at
    most 10 % of the initial allocation of the priority and at most 5 % of the programme
    budget. -/
def transferWithoutDecision (transferred initialPriority programme : Nat) : Bool :=
  decide (100 * transferred ≤ 10 * initialPriority) && decide (100 * transferred ≤ 5 * programme)

/-- Art. 19(5): both limits bind: the 5 % limit binds when the priority holds more than half of
    the programme. -/
theorem transfer_five_percent_binds :
    transferWithoutDecision 6 100 100 = false ∧ transferWithoutDecision 5 100 100 = true := by
  decide

/-! ## Partnership within operations (Arts. 23, 26) -/

/-- A partner of an Interreg operation: its country (an identifier), whether that country is a
    Member State, and whether it receives support (a beneficiary) or not (Art. 23(1), third
    subparagraph). -/
structure Partner where
  country : Nat
  memberState : Bool
  beneficiary : Bool
  deriving DecidableEq, Repr

/-- Number of distinct countries among a list of partners. -/
def countries (ps : List Partner) : Nat := (ps.map (·.country)).eraseDups.length

/-- Number of distinct Member States in which a beneficiary is located. -/
def msBeneficiaryCountries (ps : List Partner) : Nat :=
  countries (ps.filter (fun p => p.memberState && p.beneficiary))

/-- A sole partner under Art. 23(6): a cross-border legal body or an EGTC whose members come from
    `memberCountries` participating countries, or a body implementing a financial instrument,
    fund of funds or small project fund (no composition requirement); `registeredInMS`: registered
    in a participating Member State (Art. 23(7)). -/
inductive SolePartner where
  | crossBorderBody (memberCountries : Nat) (registeredInMS : Bool)
  | instrumentBody (registeredInMS : Bool)
  deriving DecidableEq, Repr

/-- The partnership of an operation: several partners, or a sole partner. -/
inductive Partnership where
  | partners (ps : List Partner)
  | sole (s : SolePartner)
  deriving Repr

/-- Art. 23(1), (3), (6), (7): the partnership requirement of an operation. `peacePlus`: an
    operation of PEACE PLUS acting for peace and reconciliation (Art. 23(3)). INTERACT and ESPON
    operations have a single beneficiary or a limited list defined in the programme
    (Art. 17(9)(c)(i)) and are not subject to Art. 23(1). -/
def partnershipOk (k : Kind) (peacePlus : Bool) : Partnership → Bool
  | .partners ps =>
    peacePlus ||
    match k with
    | .interregional .interact | .interregional .espon => true
    | .interregional _ => decide (countries ps ≥ 3) && decide (msBeneficiaryCountries ps ≥ 2)
    | _ => decide (countries ps ≥ 2) && decide (msBeneficiaryCountries ps ≥ 1)
  | .sole (.instrumentBody reg) => reg
  | .sole (.crossBorderBody n reg) =>
    reg && match k with
    | .interregional .interregEurope | .interregional .urbact => decide (n ≥ 3)
    | _ => decide (n ≥ 2)

/-- Art. 23(1): a strand A, B or D operation with partners from one country only does not meet
    the requirement (outside PEACE PLUS), even if all partners are beneficiaries. -/
theorem one_country_fails (k : Kind) (hk : k.strand ≠ .C) :
    partnershipOk k false (.partners [⟨1, true, true⟩, ⟨1, true, true⟩]) = false := by
  cases k <;> first | rfl | exact absurd rfl hk

/-- Art. 23(1): two countries suffice for strand A only if at least one beneficiary is in a
    Member State: a partnership of a Member State partner without support and a third-country
    beneficiary fails. -/
theorem needs_ms_beneficiary :
    partnershipOk (.internalCB true) false (.partners [⟨1, true, false⟩, ⟨2, false, true⟩]) = false ∧
    partnershipOk (.internalCB true) false (.partners [⟨1, true, true⟩, ⟨2, false, false⟩]) = true := by
  decide

/-- Art. 23(1), second subparagraph: the Interreg Europe threshold is stricter than strand A: a
    partnership with partners in at least two Member States and three countries meets both. -/
theorem interregEurope_stricter (ps : List Partner)
    (h : partnershipOk (.interregional .interregEurope) false (.partners ps) = true) :
    partnershipOk (.internalCB false) false (.partners ps) = true := by
  simp [partnershipOk] at h ⊢
  omega

/-- Art. 23(4): cooperation in development and implementation, and in staffing or financing.
    For strand D partners from outermost regions and third countries, partner countries or OCTs,
    two of the four dimensions suffice. -/
def cooperationOk (strandD : Bool) (development implementation staffing financing : Bool) : Bool :=
  if strandD then
    decide (2 ≤ [development, implementation, staffing, financing].count true)
  else development && implementation && (staffing || financing)

/-- Art. 23(4): the strand D relaxation only widens: whatever complies elsewhere complies in D. -/
theorem cooperation_D_weaker (a b c d : Bool) (h : cooperationOk false a b c d = true) :
    cooperationOk true a b c d = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [cooperationOk]

/-- Art. 23(5): with two or more partners, a lead partner must be designated. -/
def needsLeadPartner : Partnership → Bool
  | .partners ps => decide (2 ≤ ps.length)
  | .sole _ => false

/-! ## Small-scale projects and small project funds (Arts. 24, 25) -/

/-- Art. 24(1): strands A, B and D must support projects of limited financial volume (strand B
    and D programmes may explain why they cannot, Art. 24(2)). -/
def mustSupportSmallProjects (k : Kind) : Bool := k.strand != .C

/-- Art. 25(1): the contribution to small project funds is at most 20 % of the programme's total
    allocation. -/
def spfWithinCeiling (spf programme : Nat) : Bool := decide (100 * spf ≤ 20 * programme)

/-- Art. 25(5): staff and other costs of managing the fund at most 20 % of its eligible cost. -/
def spfManagementOk (managementCosts fundEligibleCost : Nat) : Bool :=
  decide (100 * managementCosts ≤ 20 * fundEligibleCost)

/-- Art. 25(6): small project of public contribution up to EUR 100 000: simplified cost options
    (unit costs, lump sums, flat rates) are mandatory, except where the support is State aid. -/
def smallProjectSCOMandatory (publicContribution : Nat) (stateAid : Bool) : Bool :=
  decide (publicContribution ≤ 100000) && !stateAid

/-- Art. 25(6), second subparagraph: a draft budget may be used for projects of total cost up to
    EUR 100 000. -/
def draftBudgetAllowed (totalCost : Nat) : Bool := decide (totalCost ≤ 100000)

/-- Art. 25(1), (5): the two 20 % ceilings compose: the management costs of the small project
    funds stay within 4 % of the programme allocation. -/
theorem spf_management_share (spf mgmt programme : Nat) (h1 : spfWithinCeiling spf programme = true)
    (h2 : spfManagementOk mgmt spf = true) : 100 * mgmt ≤ 4 * programme := by
  simp [spfWithinCeiling, spfManagementOk] at h1 h2
  omega

/-! ## Technical assistance (Art. 27) -/

/-- Art. 27(3): flat rate for technical assistance in basis points. `erdfShareBp` is the ERDF's
    share of the Union support (relevant for strand B). -/
def taRate (k : Kind) (erdfShareBp : Nat) : Nat :=
  match k with
  | .internalCB _ => 700
  | .externalCB | .outermost => 1000
  | .transnational => if erdfShareBp ≤ 5000 then 1000 else 800
  | .interregional _ => 800

/-- Art. 27(4): EUR 500 000 more for programmes with a total ERDF allocation between EUR 30
    million and EUR 50 million (inclusive reading). -/
def taTopUp (erdfAllocation : Nat) : Nat :=
  if 30000000 ≤ erdfAllocation ∧ erdfAllocation ≤ 50000000 then 500000 else 0

/-- Art. 27(5): below EUR 30 million, technical assistance is fixed in the approval decision:
    the flat rate does not apply (`none`). Otherwise the amount reimbursed on eligible
    expenditure of a payment application (Art. 27(2)). -/
def taAmount (k : Kind) (erdfShareBp erdfAllocation expenditure : Nat) : Option Nat :=
  if erdfAllocation < 30000000 then none
  else some (expenditure * taRate k erdfShareBp / 10000)

/-- Art. 27(3): the rate is 7 %, 8 % or 10 %, never more. -/
theorem taRate_bounds (k : Kind) (s : Nat) : 700 ≤ taRate k s ∧ taRate k s ≤ 1000 := by
  cases k <;> simp only [taRate] <;> (try split) <;> omega

/-- Art. 27(4): the top-up is a single EUR 500 000 and only in the middle band. -/
theorem taTopUp_band (x : Nat) : taTopUp x = 500000 ↔ 30000000 ≤ x ∧ x ≤ 50000000 := by
  unfold taTopUp; split <;> simp_all

/-! ## Monitoring, reporting, evaluation and communication (Arts. 28 to 36) -/

/-- Art. 28(1): the monitoring committee is set up within three months of notification of the
    approval decision. -/
def monitoringCommitteeDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.months 3)

/-- Art. 36(2): programme website within six months of approval. -/
def websiteDeadline (hol : List Date) (approved : Date) : Nat :=
  Reg1182_71.periodEnd hol approved (.months 6)

/-- Art. 35(6): evaluation plan to the monitoring committee within one year of approval. -/
def evaluationPlanDeadline (hol : List Date) (approved : Date) : Nat :=
  Reg1182_71.periodEnd hol approved (.years 1)

/-- Art. 35(2): impact evaluation of each programme by 30 June 2029. -/
def impactEvaluationDeadline : Date := ⟨2029, 6, 30⟩

/-- Art. 32(1): transmission dates of cumulative data in a year (31 January, 30 April, 31 July,
    31 October); indicator values only on 31 January and 31 July. -/
def transmissionDates (y : Nat) (indicators : Bool) : List Date :=
  if indicators then [⟨y, 1, 31⟩, ⟨y, 7, 31⟩]
  else [⟨y, 1, 31⟩, ⟨y, 4, 30⟩, ⟨y, 7, 31⟩, ⟨y, 10, 31⟩]

/-- Art. 32(1), second subparagraph: first transmission 31 January 2022, last 31 January 2030. -/
def transmissionDue (d : Date) (indicators : Bool) : Bool :=
  decide ((⟨2022, 1, 31⟩ : Date) ≤ d) && decide (d ≤ (⟨2030, 1, 31⟩ : Date)) &&
  (transmissionDates d.year indicators).contains d

/-- Art. 33(1): final performance report by 15 February 2031 (by 15 February 2032 for a
    programme with the mid-term extension, ERDF Art. 7a(7) as inserted by Reg. 2025/1914,
    under the assumption stated in the module docstring). -/
def finalReportDeadline (extended : Bool) : Date :=
  if extended then ⟨2032, 2, 15⟩ else ⟨2031, 2, 15⟩

/-- Art. 33(3): the Commission's examination of the final performance report: observations
    within five months of receipt; if none, the report is deemed accepted at the end of that
    period. -/
def finalReportDeemedAccepted (hol : List Date) (received : Date) (observations : Bool)
    (d : Date) : Bool :=
  !observations && decide (Reg1182_71.periodEnd hol received (.months 5) < d.toDays)

/-- Art. 36(4)(c), (d), (e): the visibility measure required of a partner. -/
inductive Visibility where
  | plaque
  | poster
  | none
  deriving DecidableEq, Repr

/-- Art. 36(4)(c), (d): a durable plaque or billboard for operations with physical investment or
    equipment of a total cost above EUR 100 000; otherwise a poster (A3) unless the beneficiary is
    a natural person. -/
def visibility (physical : Bool) (totalCost : Nat) (naturalPerson : Bool) : Visibility :=
  if physical && decide (totalCost > 100000) then .plaque
  else if naturalPerson then .none else .poster

/-- Art. 36(4)(e): a communication event for operations of strategic importance or above EUR 5
    million. -/
def communicationEvent (strategic : Bool) (totalCost : Nat) : Bool :=
  strategic || decide (totalCost > 5000000)

/-- Art. 36(6): the cancellation for breach of communication duties is at most 2 % of the
    support. -/
def maxCommunicationCancellation (support : Nat) : Nat := support * 2 / 100

/-- Art. 36(4)(c): exactly EUR 100 000 does not yet call for a plaque. -/
theorem plaque_strict : visibility true 100000 false = .poster ∧
    visibility true 100001 false = .plaque := by decide

/-! ## Eligibility and costs (Arts. 37 to 41, CPR Art. 63) -/

/-- CPR Art. 63(2): expenditure is eligible if incurred and paid between the earlier of programme
    submission and 1 January 2021, and 31 December 2029 (31 December 2030 under ERDF Art. 7a(5)
    as inserted by Reg. 2025/1914). Art. 56(1) applies the same start to external instruments. -/
def eligibilityEnd (extended : Bool) : Date :=
  if extended then ⟨2030, 12, 31⟩ else ⟨2029, 12, 31⟩

/-- CPR Art. 63(2): the first eligible day for a programme submitted on `submitted`. -/
def eligibilityStart (submitted : Date) : Date :=
  if submitted.toDays ≤ periodStart.toDays then submitted else periodStart

/-- CPR Art. 63(2): whether expenditure paid on a day is eligible in time. -/
def eligibleInTime (submitted : Date) (extended : Bool) (paid : Date) : Bool :=
  decide (eligibilityStart submitted ≤ paid) && decide (paid ≤ eligibilityEnd extended)

/-- CPR Art. 63(2): every programme can claim expenditure from 1 January 2021, since it is the
    earlier of the two start dates or later than the submission. -/
theorem start_le_2021 (s : Date) : (eligibilityStart s).toDays ≤ periodStart.toDays := by
  unfold eligibilityStart; split <;> simp_all

/-- Art. 38(3): costs never eligible. -/
inductive IneligibleCost where
  | finesAndLitigation
  | gifts
  | exchangeRateFluctuation
  deriving DecidableEq, Repr

/-- Art. 39(3)(c): staff costs as a flat rate of up to 20 % of the direct costs other than staff
    costs. -/
def staffFlatRateOk (staff otherDirect : Nat) : Bool := decide (100 * staff ≤ 20 * otherDirect)

/-- Art. 41(5): travel and accommodation as a flat rate of up to 15 % of direct staff costs. -/
def travelFlatRateOk (travel staff : Nat) : Bool := decide (100 * travel ≤ 15 * staff)

/-- Arts. 39(3)(c) and 41(5) combined: travel claimed at flat rates on top of flat-rate staff
    costs is at most 3 % of the other direct costs. -/
theorem flat_rates_compose (t s o : Nat) (h1 : staffFlatRateOk s o = true)
    (h2 : travelFlatRateOk t s = true) : 100 * t ≤ 3 * o := by
  simp [staffFlatRateOk, travelFlatRateOk] at h1 h2
  omega

/-- Art. 57(1): a large infrastructure project allocates at least EUR 2 500 000 to the
    acquisition, construction or modernisation of infrastructure. -/
def largeInfrastructure (infrastructureBudget : Nat) : Bool := decide (2500000 ≤ infrastructureBudget)

/-! ## Financial management (Arts. 49, 51, 52, 59) -/

/-- Art. 51(2): yearly pre-financing in basis points of the total support. -/
def prefinancingBp : Nat → Nat
  | 2021 => 100
  | 2022 => 100
  | 2023 => 300
  | 2024 => 300
  | 2025 => 300
  | 2026 => 300
  | _ => 0

/-- Art. 51(2): pre-financing over 2021 to 2026 totals 14 % of the support. -/
theorem prefinancing_total :
    ([2021, 2022, 2023, 2024, 2025, 2026].map prefinancingBp).sum = 1400 := by decide

/-- Art. 51(2): no pre-financing instalment from 2027. -/
theorem no_prefinancing_after_2026 (y : Nat) (h : 2026 < y) : prefinancingBp y = 0 := by
  unfold prefinancingBp; split <;> omega

/-- Art. 51(2): yearly pre-financing amount (rounded down). -/
def prefinancing (support y : Nat) : Nat := support * prefinancingBp y / 10000

/-- Art. 51(2): payment deadline: before 1 July of the year (2022 to 2026) or, in the year of the
    approving decision, within 60 days of the decision. -/
def prefinancingDeadline (y : Nat) (decision : Date) : Date :=
  if decision.year = y then decision.addDays 60 else ⟨y, 6, 30⟩

/-- Art. 52(2): recovery of amounts unduly paid may be waived up to EUR 250 per operation and
    accounting year, interest excluded. -/
def recoveryWaivable (amount : Nat) : Bool := decide (amount ≤ 250)

/-- Art. 49(7), (8): the error-rate cascade of the common sample: above 2 % extrapolated, compute
    a residual rate; above 2 % residual, additional audit work may be requested. Rates in basis
    points of the expenditure declared. -/
inductive AuditStep where
  | none
  | residualRateComputed
  | additionalWork
  deriving DecidableEq, Repr

def auditStep (extrapolatedBp residualBp : Nat) : AuditStep :=
  if extrapolatedBp ≤ 200 then .none
  else if residualBp ≤ 200 then .residualRateComputed
  else .additionalWork

/-- Art. 49(7): an extrapolated error rate at or below 2 % ends the cascade, whatever the
    residual rate. -/
theorem audit_low_rate (e r : Nat) (h : e ≤ 200) : auditStep e r = .none := by
  simp [auditStep, h]

/-- Art. 48(5): annual audit opinion by 15 February after the accounting year, extendable to
    1 March. `y` is the year in which the accounting year ends (30 June). -/
def auditOpinionDeadline (y : Nat) (extended : Bool) : Date :=
  if extended then ⟨y + 1, 3, 1⟩ else ⟨y + 1, 2, 15⟩

/-- Art. 59(2), (3): financing agreements with third countries, partner countries or OCTs: the
    first by 31 December of the year after the first budget commitment, the others by 30 June of
    the second year after it. -/
def financingAgreementDeadline (firstCommitmentYear : Nat) (first : Bool) : Date :=
  if first then ⟨firstCommitmentYear + 1, 12, 31⟩ else ⟨firstCommitmentYear + 2, 6, 30⟩

/-- Art. 59(3): for a first commitment in 2022, the first agreement is due by 31 December 2023
    and the others by 30 June 2024, six months later. -/
theorem later_agreements_later :
    financingAgreementDeadline 2022 true = ⟨2023, 12, 31⟩ ∧
    financingAgreementDeadline 2022 false = ⟨2024, 6, 30⟩ := by decide

/-! ## Decommitment (CPR Arts. 105, 106) -/

/-- CPR Art. 105(1): the commitment of year `y` (2021 to 2026) is decommitted for the part not
    covered by pre-financing or payment applications by 31 December of year `y + 3`. -/
def decommitmentDate (y : Nat) : Date := ⟨y + 3, 12, 31⟩

/-- CPR Arts. 105(1), 106(1): amount decommitted: the commitment less what is covered by
    pre-financing and payment applications, less amounts suspended by legal proceedings or
    blocked by force majeure. -/
def decommitted (commitment covered exceptions : Nat) : Nat := commitment - covered - exceptions

/-- CPR Art. 105: more payment applications never increase the decommitment. -/
theorem decommitted_antitone (c x y e : Nat) (h : x ≤ y) :
    decommitted c y e ≤ decommitted c x e := by
  unfold decommitted; omega

/-- CPR Art. 105: a commitment fully covered is not decommitted. -/
theorem decommitted_zero (c x e : Nat) (h : c ≤ x) : decommitted c x e = 0 := by
  unfold decommitted; omega

/-- CPR Art. 105(1): the last n+3 date is 31 December 2029, for the 2026 commitment. -/
theorem last_decommitment_2029 : decommitmentDate 2026 = ⟨2029, 12, 31⟩ := rfl

/-! ## Mid-term review (ERDF Arts. 3(1a), 3(1c), 7a as inserted by Regulation 2025/1914) -/

/-- What a programme did in the mid-term review. -/
structure MtrStatus where
  /-- Day the programme amendment request was submitted, if any. -/
  submitted : Option Date
  /-- Share of the programme's resources reallocated to the dedicated priorities of ERDF
      Art. 7a(2), in basis points (reallocations counted under Art. 7a(2), second subparagraph,
      included; resources of Art. 7a(3) excluded). -/
  reallocatedBp : Nat
  deriving Repr

/-- ERDF Art. 7a(2): the 10 % threshold, with the request submitted by 31 December 2025. -/
def MtrStatus.meetsThreshold (m : MtrStatus) : Bool :=
  decide (1000 ≤ m.reallocatedBp) && match m.submitted with
    | some d => decide (d ≤ (⟨2025, 12, 31⟩ : Date))
    | none => false

/-- ERDF Art. 7a(1): additional one-off pre-financing paid in 2026, in basis points of the total
    ERDF support: 1,5 % for an Interreg programme meeting the threshold (the 9,5 % rate concerns
    only Investment for jobs and growth programmes bordering Russia, Belarus or Ukraine). -/
def additionalPrefinancingBp (m : MtrStatus) : Nat := if m.meetsThreshold then 150 else 0

/-- ERDF Art. 7a(5): with reallocations of at least 10 % approved, eligibility and decommitment
    run to 31 December 2030. -/
def eligibilityExtended (m : MtrStatus) : Bool := decide (1000 ≤ m.reallocatedBp)

/-- ERDF Art. 3(1a), (1c): exceptional one-off pre-financing on dedicated priorities, in basis
    points of their allocation: 30 % for the STEP priorities (points (a)(vi) and (b)(ix)) already
    in an amendment submitted by 31 March 2025, 20 % for those and the new mid-term priorities
    submitted by 31 December 2025, nothing later. `step`: a STEP priority. -/
def exceptionalPrefinancingBp (step : Bool) (submitted : Date) : Nat :=
  if step && decide (submitted ≤ (⟨2025, 3, 31⟩ : Date)) then 3000
  else if decide (submitted ≤ (⟨2025, 12, 31⟩ : Date)) then 2000
  else 0

/-- ERDF Art. 7a(2): a request submitted in 2026 earns no additional pre-financing, whatever
    the share reallocated. -/
theorem late_request_no_prefinancing (b : Nat) :
    additionalPrefinancingBp ⟨some ⟨2026, 1, 2⟩, b⟩ = 0 := by
  simp [additionalPrefinancingBp, MtrStatus.meetsThreshold]
  intro _; decide

/-- ERDF Art. 7a(1): the Interreg additional pre-financing never exceeds 1,5 %. -/
theorem additional_le (m : MtrStatus) : additionalPrefinancingBp m ≤ 150 := by
  unfold additionalPrefinancingBp; split <;> omega

/-- ERDF Art. 3(1a): earlier STEP reprogramming is rewarded: 30 % before 31 March 2025, 20 %
    after. -/
theorem step_early_bonus :
    exceptionalPrefinancingBp true ⟨2025, 3, 31⟩ = 3000 ∧
    exceptionalPrefinancingBp true ⟨2025, 4, 1⟩ = 2000 ∧
    exceptionalPrefinancingBp false ⟨2025, 3, 1⟩ = 2000 ∧
    exceptionalPrefinancingBp true ⟨2026, 1, 1⟩ = 0 := by decide

/-- Combined: the end of eligibility (CPR Art. 63(2), ERDF Art. 7a(5)). -/
def programmeEligibilityEnd (m : MtrStatus) : Date := eligibilityEnd (eligibilityExtended m)

/-- Monotonicity: reallocating more never shortens the eligibility period. -/
theorem eligibility_monotone (s : Option Date) (a b : Nat) (h : a ≤ b) :
    (programmeEligibilityEnd ⟨s, a⟩).toDays ≤ (programmeEligibilityEnd ⟨s, b⟩).toDays := by
  simp only [programmeEligibilityEnd, eligibilityEnd, eligibilityExtended]
  by_cases ha : 1000 ≤ a
  · have hb : 1000 ≤ b := by omega
    simp [ha, hb]
  · by_cases hb : 1000 ≤ b
    · simp [ha, hb]; decide
    · simp [ha, hb]

/-! ## Delegated acts (Art. 62) -/

/-- Art. 62(2): the power to amend the Annex (Art. 16(6)) is conferred for an indeterminate
    period from 1 July 2021. -/
def delegationStart : Date := ⟨2021, 7, 1⟩

/-- Art. 62(6): end of the objection period: two months from notification, extendable by two. -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 62(6): a delegated act enters into force if no objection was expressed and the period
    has expired, or both institutions said they would not object. -/
def delegatedInForce (hol : List Date) (notified : Date) (extended objection bothNo : Bool)
    (d : Date) : Bool :=
  !objection && (bothNo || decide (objectionEnd hol notified extended < d.toDays))

/-- Art. 62(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (d : Date) :
    delegatedInForce hol n e true b d = false := by
  simp [delegatedInForce]

/-! ## Transitional provision (Art. 64) -/

/-- Art. 64: Regulation (EU) No 1299/2013 continues to apply to 2014-2020 programmes and
    operations. The applicable Interreg regulation by programming period. -/
def applicableRegulation (periodStartYear : Nat) : String :=
  if periodStartYear < 2021 then "Regulation (EU) No 1299/2013" else "Regulation (EU) 2021/1059"

end EuLaw.Regional.Interreg
