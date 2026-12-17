import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1007/2011 on textile fibre names and fibre composition labelling

ELI: <http://data.europa.eu/eli/reg/2011/1007/oj>. Published in OJ L 272 of 18 October 2011,
p. 1. Version used: the consolidated text of 15 February 2018 (02011R1007-20180215), retrieved
from CELLAR. It includes every amendment recorded by CELLAR: the Addendum (OJ L 338 of
21 December 2011), Commission Delegated Regulation (EU) No 286/2012 (Annex I, No 49,
polypropylene/polyamide bicomponent), Council Regulation (EU) No 517/2013 (Croatian name in
Annex III) and Commission Delegated Regulation (EU) 2018/122 (Annexes I, II, VI, VIII and IX;
Annex I, No 50, polyacrylate), and the corrigendum of OJ L 243 of 18 September 2015. All three
amending acts predate the consolidated version, so it is current. Pending proposals were not
checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter (fibre names, composition labelling, non-textile parts of animal
  origin, quantitative analysis). Art. 18: market surveillance checks of the stated
  composition, modelled by `conforms`.
* Art. 2(2): products treated as textile products: at least 80 % by weight of textile fibres
  (point (a)); furniture, umbrella and sunshade coverings with at least 80 % textile components
  (point (b)); the textile components of the upper layer of multi-layer floor coverings,
  mattress coverings and coverings of camping goods, if at least 80 % of that layer or
  covering (point (c)); incorporated textiles whose composition is specified (point (d)).
  Art. 2(3) and (4): homework without transfer of property and customised products of
  self-employed tailors are excluded.
* Art. 3(1)(b)(ii): a strip or tube is a textile fibre only if its apparent width does not
  exceed 5 mm.
* Art. 4 and Art. 14(1): a general labelling duty for every textile product, pure products
  included (C-339/17, Verein für lauteren Wettbewerb, operative part, point 1).
* Art. 5: only Annex I names; Annex I is modelled for a representative subset of 39 of its 50
  entries, with the numeric criteria of Nos 19 and 24 (acetylation: at least 74 % and less than
  92 %, at least 92 %), 26 and 29 (acrylonitrile: at least 85 %, more than 50 % and less than
  85 %), 34, 43, 46, 49 (10 % to 25 % polyamide fibrils) and 50.
* Art. 7: "100 %", "pure", "all" only for products exclusively composed of the same fibre;
  extraneous fibres of no more than 2 % (5 % after carding), technically unavoidable and not
  added as a matter of routine, are tolerated. Following C-339/17 (operative part, points 2
  and 3), the terms are optional and may be used jointly, and Art. 9(1) does not apply to pure
  products.
* Art. 8: Annex III names ("fleece wool", "virgin wool" in English); the three conditions on
  the wool; mixtures with at least 25 % such wool, one other fibre only for scribbled mixtures,
  full percentage composition; extraneous fibres not exceeding 0.3 %, carded products included.
* Art. 9: all fibres in descending order by weight; "other fibres" for one fibre up to 5 % or
  several fibres up to 15 % collectively, where they cannot easily be stated at manufacture
  (Art. 9(2)), and for fibres not yet listed in Annex I without limit (Art. 9(5)); "cotton
  linen union" with at least 40 % flax (Art. 9(3)); "mixed fibres" (Art. 9(4)).
* Art. 10: visible, isolable, purely decorative fibres up to 7 % and antistatic fibres up to
  2 % of the finished product are disregarded; for Art. 9(3) products, computed on warp and weft
  separately.
* Art. 11: each component labelled, except components that are not main linings and represent
  less than 30 % of the total weight.
* Art. 12: the phrase "Contains non-textile parts of animal origin".
* Annex IV (Art. 13): corsetry components under 10 % of the weight; embroidered parts of at
  least 10 % of the surface; floor coverings by use-surface.
* Art. 14(2) and (3): commercial documents within the supply chain and for contracting
  authorities; abbreviations.
* Art. 15: manufacturer, importer if the manufacturer is not established in the Union,
  distributor deemed manufacturer.
* Art. 16(3): languages.
* Art. 17 with Annexes V (42 items, with the 500 cm2 and 160 cm2 caps of items 24 and 30) and
  VI (19 items): exemptions, lost where a trade mark contains an Annex I name (Art. 17(2)).
* Art. 19(3) and Annex IX: agreed allowances (e.g. wool combed 18.25 %, carded 17.00 %, cotton
  8.50 %, polyester 1.50 %, polyacrylate 30.00 %).
* Art. 20: extraneous fibres need not be indicated below 2 % (5 % after carding); manufacturing
  tolerance of 3 % between stated and analysed percentages, also for "other fibres" and the
  wool of Art. 8(2)(b); base net of extraneous fibres; cumulation only for extraneous fibres of
  the same chemical type (Art. 20(4)); higher tolerances authorised by the Commission
  (Art. 20(5)).
* Arts. 21 and 22: delegated acts (five years from 7 November 2011, tacitly extended; report
  nine months and opposition three months before the end; objection period of two months,
  extendable by two).
* Arts. 23 to 25: reports by 8 November 2014 and 30 September 2013.
* Arts. 26 to 28: entry into force on 7 November 2011 (twentieth day after publication),
  application and repeal of Directives 73/44/EEC, 96/73/EC and 2008/121/EC from 8 May 2012;
  products complying with Directive 2008/121/EC and placed on the market before 8 May 2012 may
  be made available until 9 November 2014.

Not modelled: the analysis methods of Annex VIII, the full list of Annex I and Annex VII
(the analysis is taken after removal of the Annex VII items), the correlation tables of
Annex X, the technical criteria of Art. 20(5).

## Assumptions

* Percentages are in basis points (10 000 = 100 %); masses in any fixed unit. Shares are
  compared by cross-multiplication, without rounding.
* The 2 % of Art. 7(2) ("no more than", inclusive) and of Art. 20(2) ("does not reach",
  strict) are kept as written: exactly 2 % is pure under Art. 7(2) but must be indicated under
  Art. 20(2).
* The base for Arts. 7(2), 8(3) and 20(2) is the fibre mass found on analysis after removal of
  the Annex VII items and of disregarded decorative and antistatic fibres (Arts. 10 and 19).
* Art. 7(2) products count as pure for C-339/17: Art. 9(1) does not apply to them.
* Art. 9(2): the singular limb (one fibre, up to 5 %) governs a single fibre; the collective
  limb (up to 15 %) needs at least two fibres and has no per-fibre cap; otherwise the 5 % limb
  would have no effect. Fibres not listed in Annex I (Art. 9(5)) count towards no limit.
* Where a label uses "other fibres", the unnamed fibres form that group and are not extraneous.
* Art. 20(3): the tolerance is 3 percentage points of the weight of the fibres shown on the
  label, applied to each fibre separately. Art. 20(4): where tolerated extraneous fibres are not
  of the same chemical type as a labelled fibre, the 3 % tolerance is not available (the stated
  percentages must then be exact). The same rule is applied to the 0.3 % of Art. 8(3).
* Art. 9(1): the stated percentages (with "other fibres") total exactly 100 %.
* Art. 10 is an option: a label conforms if it disregards decorative and antistatic fibres
  within the limits, or if it states them.
* Art. 20(3)(a) and (b): the 25 % floor of Art. 8(2)(b) is tested on the stated percentage,
  the analysis being then within 3 points of it; the 5 % and 15 % caps of Art. 9(2) are
  tested on analysis with the same 3 points added. Art. 20(5) raises only the tolerances of
  Art. 20(2) and (3), not those of Arts. 7(2) or 8(3).
* Art. 15(2): a distributor considered a manufacturer bears the duties of Art. 15(1) in
  addition to the manufacturer or importer.
* Art. 8(2): "full percentage composition" excludes "other fibres". The wool of Art. 8 is
  Annex I, No 1 wool.
* Art. 9(3): "pure cotton warp" and "pure flax weft" are read with the tolerances of Art. 7(2).
* Art. 14(3): the proviso "explained in the same commercial document" applies to both
  exceptions.
* Art. 16(3): every official language of the Member State is required, unless that Member
  State provides otherwise.
* Art. 26: "until 9 November 2014" includes that day.
* Annex IX: for wool and animal hair (Nos 1 to 3, horsehair excepted) of unknown preparation the
  17.00 % of note (1) applies; for horsehair, polyamide, polyurethane and glass fibre the
  preparation must be known; ramie takes the 8.50 % given for bleached fibre; metallised fibre
  and asbestos (2.00 %) are not separated from metal fibre.
* Annex V: item 37 (equipment components, with its exception for tarpaulin covers and textile
  motor vehicle accessories sold separately) is taken as met when listed.
* Qualitative findings (technically unavoidable, cannot easily be stated, same chemical type,
  wool conditions, main lining) are Boolean inputs.
-/

namespace EuLaw.Consumer.TextileLabelling

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (Language)

/-! ## Dates (Arts. 22 to 28) -/

/-- Art. 28: publication in OJ L 272 of 18 October 2011. -/
def published : Date := ⟨2011, 10, 18⟩

/-- Art. 28, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 28: entry into force on 7 November 2011, the start of the delegation of Art. 22(2). -/
theorem inForce_eq : inForce = ⟨2011, 11, 7⟩ := by decide

/-- Art. 28, second paragraph: the Regulation applies from 8 May 2012. -/
def applicationDate : Date := ⟨2012, 5, 8⟩

/-- Art. 27: the repealed Directives. -/
def repealedDirectives : List String := ["73/44/EEC", "96/73/EC", "2008/121/EC"]

/-- Art. 27: repeal with effect from 8 May 2012. -/
def repealDate : Date := ⟨2012, 5, 8⟩

/-- Art. 27 and Art. 28: repeal and application coincide. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Arts. 27 and 28: the labelling regime in force on a date. -/
inductive Regime where
  /-- Directive 2008/121/EC (and its predecessors), before 8 May 2012. -/
  | directive2008_121
  /-- This Regulation, from 8 May 2012. -/
  | regulation1007
  deriving DecidableEq, Repr

/-- Arts. 27 and 28: regime applicable on date `d`. -/
def regimeAt (d : Date) : Regime :=
  if applicationDate ≤ d then .regulation1007 else .directive2008_121

/-- Art. 26: end of the transitional period. -/
def transitionEnd : Date := ⟨2014, 11, 9⟩

/-- Art. 26: a product complying with Directive 2008/121/EC and placed on the market before
    8 May 2012 may continue to be made available until 9 November 2014. -/
def transitionalAvailable (compliesWithDirective : Bool) (placed madeAvailable : Date) : Bool :=
  compliesWithDirective && decide (placed < applicationDate) && decide (madeAvailable ≤ transitionEnd)

/-- Art. 26: after 9 November 2014 the transitional rule never applies. -/
theorem transitional_expired (b : Bool) (p m : Date) (h : transitionEnd < m) :
    transitionalAvailable b p m = false := by
  have h1 : transitionEnd.toDays < m.toDays := h
  have hn : ¬ (m ≤ transitionEnd) := fun h' => by
    have h2 : m.toDays ≤ transitionEnd.toDays := h'
    omega
  simp only [transitionalAvailable, decide_eq_false hn, Bool.and_false]

/-- Art. 22(2): the delegation starts on 7 November 2011. -/
def delegationStart : Date := ⟨2011, 11, 7⟩

/-- Art. 22(2): the delegation starts on the date of entry into force (Art. 28). -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 22(2): end of the `n`-th five-year period (from 0), the delegation being tacitly
    extended for periods of identical duration. -/
def delegationPeriodEnd (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1))

/-- Art. 22(2): the Commission report is due nine months before the end of the period. -/
def delegationReportDue (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 9)

/-- Art. 22(2): the European Parliament or the Council may oppose the extension not later than
    three months before the end of the period. -/
def oppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * (n + 1) - 3)

set_option maxRecDepth 100000 in
/-- Art. 22(2): the first period ends on 7 November 2016; report by 7 February 2016;
    opposition by 7 August 2016; the deadlines are in order. -/
theorem first_period :
    delegationReportDue 0 = ⟨2016, 2, 7⟩ ∧ oppositionDeadline 0 = ⟨2016, 8, 7⟩ ∧
    delegationPeriodEnd 0 = ⟨2016, 11, 7⟩ ∧
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < delegationPeriodEnd 0 := by
  decide

/-- Art. 22(5): end of the objection period, two months from notification, extended by two
    months at the initiative of the European Parliament or of the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 22(5): a delegated act enters into force only if no objection is expressed within the
    period, or earlier if both institutions declare they will not object. -/
def delegatedActMayEnterIntoForce (notified asOf : Date) (extended objection bothWaived : Bool) :
    Bool :=
  !objection && (bothWaived || decide (objectionPeriodEnd notified extended < asOf))

/-- Art. 22(5): an objection always blocks entry into force. -/
theorem objection_blocks (n a : Date) (e w : Bool) :
    delegatedActMayEnterIntoForce n a e true w = false := rfl

/-- Art. 23: report on the application of the Regulation, by 8 November 2014. -/
def applicationReportDue : Date := ⟨2014, 11, 8⟩

/-- Art. 24(1) and Art. 25: review report on new labelling requirements and study on hazardous
    substances, both by 30 September 2013. -/
def reviewReportDue : Date := ⟨2013, 9, 30⟩

/-- Art. 24(3): issues the review report must examine. -/
inductive ReviewIssue where
  /-- Art. 24(3)(a): origin labelling and traceability. -/
  | originLabelling
  /-- Art. 24(3)(b): harmonised care labelling. -/
  | careLabelling
  /-- Art. 24(3)(c): uniform size labelling. -/
  | sizeLabelling
  /-- Art. 24(3)(d): allergenic substances. -/
  | allergens
  /-- Art. 24(3)(e): electronic labelling and language-independent symbols. -/
  | electronicLabelling
  deriving DecidableEq, Repr

/-- Art. 24(3): the five issues. -/
def reviewIssues : List ReviewIssue :=
  [.originLabelling, .careLabelling, .sizeLabelling, .allergens, .electronicLabelling]

/-- Arts. 24 and 25 precede the Art. 23 report. -/
theorem review_before_report : reviewReportDue < applicationReportDue := by decide

/-! ## Shares (helpers) -/

/-- Helper for Arts. 2, 7 to 11 and 20: `part` is at most `bp` basis points of `whole`. -/
def shareAtMost (part whole bp : Nat) : Bool := decide (part * 10000 ≤ bp * whole)

/-- Helper for Arts. 11 and 20(2): `part` is less than `bp` basis points of `whole`. -/
def shareBelow (part whole bp : Nat) : Bool := decide (part * 10000 < bp * whole)

/-- Helper for Arts. 2, 8(2) and 9(3): `part` is at least `bp` basis points of `whole`. -/
def shareAtLeast (part whole bp : Nat) : Bool := decide (bp * whole ≤ part * 10000)

/-- Helper for Arts. 7(2) and 20(2): a share below a limit is also at most that limit. -/
theorem shareBelow_atMost {p w b : Nat} (h : shareBelow p w b = true) :
    shareAtMost p w b = true := by
  simp only [shareBelow, shareAtMost, decide_eq_true_eq] at *
  exact Nat.le_of_lt h

/-- Helper for Art. 2(2): the 80 % threshold is monotone in the textile part. -/
theorem shareAtLeast_mono {p q w b : Nat} (hpq : p ≤ q) (h : shareAtLeast p w b = true) :
    shareAtLeast q w b = true := by
  simp only [shareAtLeast, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_right 10000 hpq)

/-- Helper for Arts. 7, 8 and 20: a higher limit tolerates more. -/
theorem shareAtMost_mono_bp {p w a b : Nat} (hab : a ≤ b) (h : shareAtMost p w a = true) :
    shareAtMost p w b = true := by
  have hm : a * w ≤ b * w := Nat.mul_le_mul_right w hab
  simp only [shareAtMost, decide_eq_true_eq] at *
  exact Nat.le_trans h hm

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 3(1)(b)(ii) and (c): a flexible strip or tube is a textile fibre if its apparent width
    (in micrometres) does not exceed 5 mm, it is made from substances of the fibres of Table 2 of
    Annex I and it is suitable for textile applications. -/
def stripIsTextileFibre (apparentWidthUm : Nat) (table2Substance suitable : Bool) : Bool :=
  decide (apparentWidthUm ≤ 5000) && table2Substance && suitable

/-- Art. 2(1) and (2): the kinds of product. -/
inductive Category where
  /-- Art. 2(1) with Art. 3(1)(a): exclusively composed of textile fibres. -/
  | textileProduct
  /-- Art. 2(2)(a): any other product, by its textile fibre content. -/
  | otherProduct
  /-- Art. 2(2)(b): furniture coverings. -/
  | furnitureCovering
  /-- Art. 2(2)(b): umbrella coverings. -/
  | umbrellaCovering
  /-- Art. 2(2)(b): sunshade coverings. -/
  | sunshadeCovering
  /-- Art. 2(2)(c)(i): upper layer of a multi-layer floor covering. -/
  | floorCoveringUpperLayer
  /-- Art. 2(2)(c)(ii): mattress covering. -/
  | mattressCovering
  /-- Art. 2(2)(c)(iii): covering of camping goods. -/
  | campingCovering
  /-- Art. 2(2)(d): textiles incorporated in other products as an integral part. -/
  | incorporatedTextile
  deriving DecidableEq, Repr

/-- Art. 2: a product made available on the market. For Art. 2(2)(b) and (c), `totalMass` is
    the covering or upper layer and `textileMass` its textile components. -/
structure Product where
  /-- Art. 2(1) and (2). -/
  category : Category
  /-- Weight of the product, covering or upper layer. -/
  totalMass : Nat
  /-- Weight of its textile fibres or textile components. -/
  textileMass : Nat
  /-- Art. 2(2)(d): the composition of the incorporated textile is specified. -/
  compositionSpecified : Bool := false
  /-- Art. 2(3): contracted out to homeworkers or independent firms working on materials
      supplied, without transfer of property for consideration. -/
  homeworkWithoutTransfer : Bool := false
  /-- Art. 2(4): customised product made up by a self-employed tailor. -/
  customisedByTailor : Bool := false
  /-- Art. 2(1): made available on the Union market. -/
  onUnionMarket : Bool := true
  deriving Repr

/-- Art. 2(1) and (2): the product is a textile product or is treated as one. -/
def treatedAsTextile (p : Product) : Bool :=
  match p.category with
  | .textileProduct => true
  | .incorporatedTextile => p.compositionSpecified
  | _ => shareAtLeast p.textileMass p.totalMass 8000

/-- Art. 2: the Regulation applies, after the exclusions of Art. 2(3) and (4). -/
def inScope (p : Product) : Bool :=
  p.onUnionMarket && treatedAsTextile p && !p.homeworkWithoutTransfer && !p.customisedByTailor

/-- Art. 2(1) and (2): more textile fibre never stops a product being treated as textile. -/
theorem treatedAsTextile_mono (p : Product) (m : Nat) (hm : p.textileMass ≤ m)
    (h : treatedAsTextile p = true) : treatedAsTextile { p with textileMass := m } = true := by
  have hcat : ({ p with textileMass := m } : Product).category = p.category := rfl
  unfold treatedAsTextile at *
  rw [hcat]
  cases hc : p.category <;> simp only [hc] at h ⊢
  case incorporatedTextile => exact h
  all_goals exact shareAtLeast_mono hm h

/-- Art. 2(2)(a): more textile fibre never takes a product out of scope. -/
theorem inScope_mono (p : Product) (m : Nat) (hm : p.textileMass ≤ m)
    (h : inScope p = true) : inScope { p with textileMass := m } = true := by
  have ht := treatedAsTextile_mono p m hm
  unfold inScope at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨⟨⟨h1, ht h2⟩, h3⟩, h4⟩

/-- Art. 2(2)(a): below 80 % of textile fibres, an ordinary product is out of scope. -/
theorem below80_out (p : Product) (hc : p.category = .otherProduct)
    (h : p.textileMass * 10000 < 8000 * p.totalMass) : inScope p = false := by
  have : shareAtLeast p.textileMass p.totalMass 8000 = false := by
    simp only [shareAtLeast, decide_eq_false_iff_not]; exact Nat.not_le.2 h
  simp [inScope, treatedAsTextile, hc, this]

/-! ## Textile fibre names (Art. 5 and Annex I) -/

/-- Annex I: a representative subset of the textile fibre names, plus `unlisted` for fibres not
    yet listed (Art. 9(5)). -/
inductive Fibre where
  | wool | alpaca | camel | cashmere | mohair | angora | yak | animalHair | horsehair
  | silk | cotton | kapok | flax | trueHemp | jute | abaca | coir | ramie | sisal
  | acetate | alginate | cupro | modal | viscose | triacetate | lyocell
  | acrylic | chlorofibre | modacrylic | polyamide | aramid | polylactide | polyester
  | polyethylene | polypropylene | polyurethane | elastodiene | elastane | glassFibre
  | elastomultiester | elastolefin | melamine | metal | paper
  | ppPaBicomponent | polyacrylate
  | unlisted
  deriving DecidableEq, Repr

/-- Annex I: the modelled fibres. -/
def allFibres : List Fibre :=
  [.wool, .alpaca, .camel, .cashmere, .mohair, .angora, .yak, .animalHair, .horsehair,
   .silk, .cotton, .kapok, .flax, .trueHemp, .jute, .abaca, .coir, .ramie, .sisal,
   .acetate, .alginate, .cupro, .modal, .viscose, .triacetate, .lyocell,
   .acrylic, .chlorofibre, .modacrylic, .polyamide, .aramid, .polylactide, .polyester,
   .polyethylene, .polypropylene, .polyurethane, .elastodiene, .elastane, .glassFibre,
   .elastomultiester, .elastolefin, .melamine, .metal, .paper,
   .ppPaBicomponent, .polyacrylate, .unlisted]

/-- Annex I: the list of modelled fibres is exhaustive. -/
theorem mem_allFibres (f : Fibre) : f ∈ allFibres := by
  cases f <;> simp [allFibres]

/-- Annex I: the entry number (Table 1: Nos 1 to 18, natural fibres; Table 2: Nos 19 to 50). -/
def annexNumber : Fibre → Option Nat
  | .wool => some 1
  | .alpaca | .camel | .cashmere | .mohair | .angora | .yak => some 2
  | .animalHair | .horsehair => some 3
  | .silk => some 4 | .cotton => some 5 | .kapok => some 6 | .flax => some 7
  | .trueHemp => some 8 | .jute => some 9 | .abaca => some 10 | .coir => some 12
  | .ramie => some 14 | .sisal => some 15
  | .acetate => some 19 | .alginate => some 20 | .cupro => some 21 | .modal => some 22
  | .triacetate => some 24 | .viscose => some 25 | .acrylic => some 26
  | .chlorofibre => some 27 | .modacrylic => some 29 | .polyamide => some 30
  | .aramid => some 31 | .lyocell => some 33 | .polylactide => some 34
  | .polyester => some 35 | .polyethylene => some 36 | .polypropylene => some 37
  | .polyurethane => some 39 | .elastodiene => some 42 | .elastane => some 43
  | .glassFibre => some 44 | .elastomultiester => some 45 | .elastolefin => some 46
  | .melamine => some 47 | .metal | .paper => some 48
  | .ppPaBicomponent => some 49 | .polyacrylate => some 50
  | .unlisted => none

/-- Annex I: every modelled fibre except `unlisted` has a number from 1 to 50. -/
theorem annexNumber_range :
    allFibres.all (fun f => match annexNumber f with
      | some n => decide (1 ≤ n) && decide (n ≤ 50)
      | none => f == .unlisted) = true := by decide

/-- Annex I, Table 1: natural fibres (Nos 1 to 18); the others are man-made (Table 2, to which
    Art. 3(1)(b)(ii) refers). -/
def isNatural (f : Fibre) : Bool :=
  match annexNumber f with
  | some n => decide (n ≤ 18)
  | none => false

/-- Annex I: the act that inserted the entry. -/
inductive Source where
  /-- Regulation 1007/2011 as adopted. -/
  | original
  /-- Delegated Regulation (EU) No 286/2012 (No 49). -/
  | reg286_2012
  /-- Delegated Regulation (EU) 2018/122 (No 50). -/
  | reg2018_122
  deriving DecidableEq, Repr

/-- Annex I: source of each entry (consolidated markers M2 and M4). -/
def Fibre.source : Fibre → Source
  | .ppPaBicomponent => .reg286_2012
  | .polyacrylate => .reg2018_122
  | _ => .original

/-- Art. 5(1) and Annex I: the names that may describe each fibre. Annex I, No 2: the animal
    name may be followed or not by "wool" or "hair". No 7: "flax (or linen)". No 30:
    "polyamide or nylon". -/
def Fibre.names : Fibre → List String
  | .wool => ["wool"]
  | .alpaca => ["alpaca", "alpaca wool", "alpaca hair"]
  | .camel => ["camel", "camel wool", "camel hair"]
  | .cashmere => ["cashmere", "cashmere wool", "cashmere hair"]
  | .mohair => ["mohair", "mohair wool", "mohair hair"]
  | .angora => ["angora", "angora wool", "angora hair"]
  | .yak => ["yak", "yak wool", "yak hair"]
  | .animalHair => ["animal hair", "cattle hair", "common goat hair"]
  | .horsehair => ["horsehair"]
  | .silk => ["silk"] | .cotton => ["cotton"] | .kapok => ["kapok"]
  | .flax => ["flax", "linen"] | .trueHemp => ["true hemp"] | .jute => ["jute"]
  | .abaca => ["abaca"] | .coir => ["coir"] | .ramie => ["ramie"] | .sisal => ["sisal"]
  | .acetate => ["acetate"] | .alginate => ["alginate"] | .cupro => ["cupro"]
  | .modal => ["modal"] | .viscose => ["viscose"] | .triacetate => ["triacetate"]
  | .lyocell => ["lyocell"] | .acrylic => ["acrylic"] | .chlorofibre => ["chlorofibre"]
  | .modacrylic => ["modacrylic"] | .polyamide => ["polyamide", "nylon"]
  | .aramid => ["aramid"] | .polylactide => ["polylactide"] | .polyester => ["polyester"]
  | .polyethylene => ["polyethylene"] | .polypropylene => ["polypropylene"]
  | .polyurethane => ["polyurethane"] | .elastodiene => ["elastodiene"]
  | .elastane => ["elastane"] | .glassFibre => ["glass fibre"]
  | .elastomultiester => ["elastomultiester"] | .elastolefin => ["elastolefin"]
  | .melamine => ["melamine"] | .metal => ["metal", "metallic", "metallised"]
  | .paper => ["paper"]
  | .ppPaBicomponent => ["polypropylene/polyamide bicomponent"]
  | .polyacrylate => ["polyacrylate"]
  | .unlisted => []

/-- Art. 5(2): a name may be used for a fibre only if it is an Annex I name of that fibre (the
    nature of the fibre corresponds to the Annex I description). -/
def nameMayDescribe (name : String) (f : Fibre) : Bool := f.names.contains name

/-- Art. 5(2), third subparagraph: "silk" may not indicate the shape or presentation in
    continuous filament yarn of other fibres. -/
def silkTermLawful (actual : Fibre) (usedForFilamentShape : Bool) : Bool :=
  actual == .silk || !usedForFilamentShape

/-- Annex I, Nos 19 and 24: cellulose acetate with at least 92 % of the hydroxyl groups
    acetylated is triacetate; with less than 92 % but at least 74 %, acetate. -/
def celluloseAcetateName (acetylatedBp : Nat) : Option Fibre :=
  if 9200 ≤ acetylatedBp then some .triacetate
  else if 7400 ≤ acetylatedBp then some .acetate
  else none

/-- Annex I, Nos 19 and 24: the boundary of 92 % gives triacetate. -/
theorem acetate_boundary :
    celluloseAcetateName 9200 = some .triacetate ∧ celluloseAcetateName 9199 = some .acetate ∧
    celluloseAcetateName 7399 = none := by decide

/-- Annex I, Nos 26 and 29: at least 85 % of the acrylonitrilic pattern is acrylic; more than
    50 % and less than 85 %, modacrylic. -/
def acrylonitrileName (bp : Nat) : Option Fibre :=
  if 8500 ≤ bp then some .acrylic
  else if 5000 < bp then some .modacrylic
  else none

/-- Annex I, Nos 26 and 29: acrylic and modacrylic are exclusive and cover every share above
    50 %. -/
theorem acrylonitrileName_cover (bp : Nat) (h : 5000 < bp) :
    (acrylonitrileName bp = some .acrylic ↔ 8500 ≤ bp) ∧
    (acrylonitrileName bp = some .modacrylic ↔ bp < 8500) := by
  unfold acrylonitrileName
  by_cases h1 : 8500 ≤ bp
  · simp [h1] <;> omega
  · simp [h1, h] <;> omega

/-- Annex I, No 49: a polypropylene/polyamide bicomponent has between 10 % and 25 % by mass of
    polyamide fibrils. -/
def isPpPaBicomponent (polyamideBp : Nat) : Bool :=
  decide (1000 ≤ polyamideBp) && decide (polyamideBp ≤ 2500)

/-- Annex I, No 50: polyacrylate has more than 35 % acrylate groups, less than 10 %
    acrylonitrile groups and up to 15 % nitrogen in the cross-linking. -/
def isPolyacrylate (acrylateBp acrylonitrileBp nitrogenBp : Nat) : Bool :=
  decide (3500 < acrylateBp) && decide (acrylonitrileBp < 1000) && decide (nitrogenBp ≤ 1500)

/-- Annex I, No 34: polylactide has at least 85 % lactic acid ester units and a melting
    temperature of at least 135 degrees C. -/
def isPolylactide (esterBp meltingC : Nat) : Bool :=
  decide (8500 ≤ esterBp) && decide (135 ≤ meltingC)

/-- Annex I, Nos 43 and 46: elastane has at least 85 % segmented polyurethane; elastolefin at
    least 95 % partially cross-linked ethylene and olefin macromolecules; both must recover after
    stretching. -/
def elastoName (polyurethaneBp olefinBp : Nat) (recovers : Bool) : Option Fibre :=
  if !recovers then none
  else if 8500 ≤ polyurethaneBp then some .elastane
  else if 9500 ≤ olefinBp then some .elastolefin
  else none

/-! ## Analysis (Arts. 10 and 19, Annex IX) -/

/-- Helper for Arts. 7 to 10 and 20: total mass of a list of fibres. -/
def total (l : List (Fibre × Nat)) : Nat := l.foldr (fun e acc => e.2 + acc) 0

/-- Helper for Arts. 7 to 10 and 20: mass of one fibre. -/
def massOf (l : List (Fibre × Nat)) (f : Fibre) : Nat :=
  l.foldr (fun e acc => if e.1 = f then e.2 + acc else acc) 0

/-- Helper for Arts. 7 and 20: the mass of one fibre never exceeds the total. -/
theorem massOf_le_total (l : List (Fibre × Nat)) (f : Fibre) : massOf l f ≤ total l := by
  induction l with
  | nil => simp [massOf, total]
  | cons e t ih =>
    simp only [massOf, total, List.foldr_cons] at *
    split <;> omega

/-- Helper for Art. 20: mass of the fibres not named in a list. -/
def unnamedMass (l : List (Fibre × Nat)) (named : List Fibre) : Nat :=
  l.foldr (fun e acc => if named.contains e.1 then acc else e.2 + acc) 0

/-- Helper for Art. 9(2): the distinct fibres present. -/
def kinds (l : List (Fibre × Nat)) : List Fibre :=
  l.foldr (fun e acc => if e.2 == 0 || acc.contains e.1 then acc else e.1 :: acc) []

/-- Art. 19: the result of an analysis, after removal of the Annex VII items and application of
    the Annex IX agreed allowances. Art. 10: decorative and antistatic fibres are given
    separately, with the weight of the finished product. -/
structure Analysis where
  /-- Constituent fibres and their masses. -/
  fibres : List (Fibre × Nat)
  /-- Art. 10(1): visible, isolable, purely decorative fibres. -/
  decorative : List (Fibre × Nat) := []
  /-- Art. 10(2): metallic and other fibres incorporated for an antistatic effect. -/
  antistatic : List (Fibre × Nat) := []
  /-- Art. 10: weight of the finished product. -/
  productMass : Nat
  deriving Repr

/-- Art. 10(1): decorative fibres not exceeding 7 % of the finished product are disregarded. -/
def decorativeDisregarded (a : Analysis) : Bool := shareAtMost (total a.decorative) a.productMass 700

/-- Art. 10(2): antistatic fibres not exceeding 2 % of the finished product are disregarded. -/
def antistaticDisregarded (a : Analysis) : Bool := shareAtMost (total a.antistatic) a.productMass 200

/-- Art. 10: the fibres taken into account for Arts. 7 and 9. -/
def counted (a : Analysis) : List (Fibre × Nat) :=
  a.fibres ++ (if decorativeDisregarded a then [] else a.decorative) ++
    (if antistaticDisregarded a then [] else a.antistatic)

/-- Annex IX: preparation of the fibre, where the allowance depends on it. -/
inductive Form where
  /-- No distinction, or (for wool and animal hair) unknown whether combed or carded. -/
  | default
  | combed | carded | mercerised | filament | discontinuous
  /-- Glass fibre with an average diameter over 5 micrometres. -/
  | glassThick
  /-- Glass fibre with an average diameter of 5 micrometres or less. -/
  | glassFine
  deriving DecidableEq, Repr

/-- Art. 19(3) and Annex IX: agreed allowance, in basis points of the anhydrous mass. -/
def agreedAllowance (f : Fibre) (form : Form) : Option Nat :=
  match f with
  | .wool | .alpaca | .camel | .cashmere | .mohair | .angora | .yak | .animalHair =>
      some (if form == .combed then 1825 else 1700)
  | .horsehair =>
      match form with | .combed => some 1600 | .carded => some 1500 | _ => none
  | .silk => some 1100
  | .cotton => some (if form == .mercerised then 1050 else 850)
  | .kapok => some 1090 | .flax => some 1200 | .trueHemp => some 1200 | .jute => some 1700
  | .abaca => some 1400 | .coir => some 1300 | .ramie => some 850 | .sisal => some 1400
  | .acetate => some 900 | .alginate => some 2000 | .cupro => some 1300 | .modal => some 1300
  | .viscose => some 1300 | .triacetate => some 700 | .lyocell => some 1300
  | .acrylic => some 200 | .chlorofibre => some 200 | .modacrylic => some 200
  | .polyamide =>
      match form with | .filament => some 575 | .discontinuous => some 625 | _ => none
  | .aramid => some 800 | .polylactide => some 150 | .polyester => some 150
  | .polyethylene => some 150 | .polypropylene => some 200
  | .polyurethane =>
      match form with | .filament => some 300 | .discontinuous => some 350 | _ => none
  | .elastodiene => some 100 | .elastane => some 150
  | .glassFibre =>
      match form with | .glassThick => some 200 | .glassFine => some 300 | _ => none
  | .elastomultiester => some 150 | .elastolefin => some 150 | .melamine => some 700
  | .metal => some 200 | .paper => some 1375
  | .ppPaBicomponent => some 100 | .polyacrylate => some 3000
  | .unlisted => none

/-- Art. 19(4): for fibres without a Union method (here, unlisted fibres) there is no agreed
    allowance; the laboratory states its own method. -/
theorem unlisted_no_allowance (form : Form) : agreedAllowance .unlisted form = none := rfl

/-- Art. 19(3): mass with the agreed allowance applied to the anhydrous mass. -/
def conditionedMass (anhydrous allowanceBp : Nat) : Nat := anhydrous * (10000 + allowanceBp) / 10000

/-- Art. 19(3): the conditioned mass is monotone in the anhydrous mass. -/
theorem conditionedMass_mono {a b : Nat} (h : a ≤ b) (r : Nat) :
    conditionedMass a r ≤ conditionedMass b r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 19(3): the allowance never reduces the mass. -/
theorem le_conditionedMass (a r : Nat) : a ≤ conditionedMass a r := by
  unfold conditionedMass
  apply (Nat.le_div_iff_mul_le (by decide)).2
  exact Nat.mul_le_mul_left a (by omega)

/-! ## Pure products (Art. 7) and fleece wool (Art. 8) -/

/-- Art. 7(1): the terms reserved for pure products ("100 %", "pure", "all"), and similar
    terms. -/
inductive PureTerm where
  | hundredPercent | pureWord | allWord | similar
  deriving DecidableEq, Repr

/-- Arts. 7(2), 8(3) and 20(2): facts about the product and its extraneous fibres. -/
structure Facts where
  /-- Arts. 7(2) and 20(2)(b): the product has undergone a carding process. -/
  carded : Bool := false
  /-- Arts. 7(2), 8(3), 20(2): extraneous fibres technically unavoidable in good manufacturing
      practice and not added as a matter of routine. -/
  justified : Bool := false
  /-- Art. 20(4): extraneous fibres of the same chemical type as a labelled fibre. -/
  sameChemicalType : Bool := false
  /-- Art. 9(2): the fibres cannot easily be stated at the time of manufacture. -/
  cannotEasilyBeStated : Bool := false
  /-- Art. 9(4): the composition is hard to state at the time of manufacture. -/
  hardToState : Bool := false
  /-- Art. 8(1): never incorporated in a finished product. -/
  woolNotReused : Bool := false
  /-- Art. 8(1): no spinning or felting other than required for the product. -/
  woolNotProcessed : Bool := false
  /-- Art. 8(1): not damaged by treatment or use. -/
  woolNotDamaged : Bool := false
  /-- Art. 8(2)(c): scribbled mixture. -/
  scribbled : Bool := false
  /-- Art. 20(5): higher manufacturing tolerance authorised by the Commission (basis points). -/
  authorisedToleranceBp : Nat := 0
  /-- Art. 20(5): higher extraneous-fibre tolerance authorised by the Commission. -/
  authorisedExtraneousBp : Nat := 0
  deriving Repr

/-- Art. 8(1): the wool qualifies for an Annex III name. -/
def Facts.woolQualifies (x : Facts) : Bool := x.woolNotReused && x.woolNotProcessed && x.woolNotDamaged

/-- Art. 7(2): extraneous fibres tolerated in a pure product: 2 %, or 5 % after carding. -/
def art7Tolerance (carded : Bool) : Nat := if carded then 500 else 200

/-- Helper for Arts. 7(2) and 8(3): extraneous fibres `e` within `tolBp` of `whole`, inclusive. -/
def extraneousWithin (e whole tolBp : Nat) (justified : Bool) : Bool :=
  e == 0 || (justified && shareAtMost e whole tolBp)

/-- Helper for Art. 20(2): extraneous fibres `e` below `tolBp` of `whole`, strict. -/
def extraneousBelow (e whole tolBp : Nat) (justified : Bool) : Bool :=
  e == 0 || (justified && shareBelow e whole tolBp)

/-- Helper for Arts. 7 and 8: a higher tolerance accepts more. -/
theorem extraneousWithin_mono {e w a b : Nat} {j : Bool} (hab : a ≤ b)
    (h : extraneousWithin e w a j = true) : extraneousWithin e w b j = true := by
  unfold extraneousWithin at *
  simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at *
  rcases h with h0 | ⟨hj, hl⟩
  · exact Or.inl h0
  · exact Or.inr ⟨hj, shareAtMost_mono_bp hab hl⟩

/-- Helper for Arts. 7 and 8: fibre `f` is present and the rest is within the tolerance. -/
def pureWithin (l : List (Fibre × Nat)) (f : Fibre) (tolBp : Nat) (justified : Bool) : Bool :=
  decide (0 < massOf l f) && extraneousWithin (total l - massOf l f) (total l) tolBp justified

/-- Art. 7: the product is (treated as) exclusively composed of fibre `f`, after disregarding
    decorative and antistatic fibres (Art. 10). -/
def isPure (a : Analysis) (f : Fibre) (x : Facts) : Bool :=
  pureWithin (counted a) f (art7Tolerance x.carded) x.justified

/-- Art. 7(1): the terms "100 %", "pure", "all" or similar may be used only for pure products.
    Following C-339/17 (operative part, point 2) they are optional and may be used jointly. -/
def pureTermsLawful (terms : List PureTerm) (pure : Bool) : Bool := terms.isEmpty || pure

/-- C-339/17, point 2: a pure product may be labelled without any of the terms. -/
theorem no_term_needed (pure : Bool) : pureTermsLawful [] pure = true := rfl

/-- C-339/17, point 2: the terms may be used jointly on a pure product. -/
theorem joint_terms_ok : pureTermsLawful [.hundredPercent, .pureWord] true = true := rfl

/-- Art. 7(1), second subparagraph: the terms may not be used on any other product. -/
theorem terms_need_purity (t : PureTerm) (ts : List PureTerm) :
    pureTermsLawful (t :: ts) false = false := rfl

/-- Art. 7(2): carding widens the tolerance. -/
theorem carded_widens (a : Analysis) (f : Fibre) (x : Facts) (h : isPure a f x = true) :
    isPure a f { x with carded := true } = true := by
  unfold isPure pureWithin at *
  simp only [Bool.and_eq_true] at *
  have key : ∀ c : Bool, art7Tolerance c ≤ art7Tolerance true := by intro c; cases c <;> decide
  exact ⟨h.1, extraneousWithin_mono (key _) h.2⟩

/-- Art. 8 and Annex III: the English names. -/
def annexIIIEnglish : List String := ["fleece wool", "virgin wool"]

/-- Art. 8(1) and (3): a product described by an Annex III name as a whole: exclusively
    qualifying wool, extraneous fibres not exceeding 0.3 %, carded products included. -/
def virginWoolPure (a : Analysis) (x : Facts) : Bool :=
  x.woolQualifies && pureWithin (counted a) .wool 30 x.justified

/-- Art. 8(3) is stricter than Art. 7(2): a fleece wool product is a pure wool product. -/
theorem virginWoolPure_isPure (a : Analysis) (x : Facts) (h : virginWoolPure a x = true) :
    isPure a .wool x = true := by
  unfold virginWoolPure at h
  unfold isPure
  simp only [Bool.and_eq_true] at h
  unfold pureWithin at *
  simp only [Bool.and_eq_true] at *
  have key : ∀ c : Bool, 30 ≤ art7Tolerance c := by intro c; cases c <;> decide
  exact ⟨h.2.1, extraneousWithin_mono (key _) h.2.2⟩

/-! ## Labels (Arts. 7 to 9) and their check (Arts. 18 to 20) -/

/-- Arts. 7 and 9: the fibre composition stated on a label or marking. -/
inductive Composition where
  /-- Art. 7: a single fibre, with the optional terms of Art. 7(1). -/
  | single (f : Fibre) (terms : List PureTerm)
  /-- Art. 9(1), (2) and (5): fibres with percentages (basis points), and the percentage of
      "other fibres" if used. -/
  | multi (entries : List (Fibre × Nat)) (otherFibres : Option Nat)
  /-- Art. 9(4): "mixed fibres" or "unspecified textile composition". -/
  | mixedFibres
  deriving Repr

/-- Arts. 7 to 9: a label or marking. -/
structure Label where
  /-- Arts. 7 and 9. -/
  composition : Composition
  /-- Art. 8: the wool is described by an Annex III name. -/
  virginWoolName : Bool := false
  deriving Repr

/-- C-339/17, point 3: Art. 9(1) (names and percentages of all fibres) does not apply to pure
    products. -/
def art9_1Applies : Composition → Bool
  | .single _ _ => false
  | _ => true

/-- Helper for Art. 9(1): non-increasing order. -/
def descending : List Nat → Bool
  | a :: b :: t => decide (b ≤ a) && descending (b :: t)
  | _ => true

/-- Helper for Art. 9(1): each fibre named once. -/
def noDupFibres : List Fibre → Bool
  | [] => true
  | f :: fs => !fs.contains f && noDupFibres fs

/-- Helper for Art. 9(1): sum of stated percentages. -/
def sumBp (l : List (Fibre × Nat)) : Nat := l.foldr (fun e acc => e.2 + acc) 0

/-- Art. 9(1) and (5), Art. 5(1): all fibres named with Annex I names (unlisted fibres only as
    "other fibres"), each once, in descending order by weight, totalling 100 %. -/
def multiWellFormed (entries : List (Fibre × Nat)) (other : Option Nat) : Bool :=
  !entries.isEmpty && descending (entries.map (·.2)) && noDupFibres (entries.map (·.1)) &&
    entries.all (fun e => e.1 != .unlisted && decide (0 < e.2)) &&
    sumBp entries + other.getD 0 == 10000

/-- Art. 20(2): extraneous fibres need not be indicated below 2 %, or 5 % after carding. -/
def art20Tolerance (carded : Bool) : Nat := if carded then 500 else 200

/-- Art. 20(3): the stated percentage is within `tolBp` of the analysed share of `base`. -/
def withinTolerance (statedBp mass base tolBp : Nat) : Bool :=
  decide (statedBp * base ≤ mass * 10000 + tolBp * base) &&
    decide (mass * 10000 ≤ statedBp * base + tolBp * base)

/-- Art. 20(3): an exact statement is always within the tolerance. -/
theorem exact_within (s m b t : Nat) (h : m * 10000 = s * b) : withinTolerance s m b t = true := by
  simp only [withinTolerance, Bool.and_eq_true, decide_eq_true_eq]
  rw [h]
  exact ⟨Nat.le_add_right _ _, Nat.le_add_right _ _⟩

/-- Art. 20(3) and (5): a higher tolerance accepts more. -/
theorem withinTolerance_mono {s m b t u : Nat} (htu : t ≤ u)
    (h : withinTolerance s m b t = true) : withinTolerance s m b u = true := by
  have hm : t * b ≤ u * b := Nat.mul_le_mul_right b htu
  simp only [withinTolerance, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨Nat.le_trans h.1 (Nat.add_le_add_left hm _), Nat.le_trans h.2 (Nat.add_le_add_left hm _)⟩

/-- Art. 20(2) to (4), with Art. 8(3) for fleece wool: a multi-fibre statement matches the
    analysis. With "other fibres", the unnamed fibres form that group (3 % tolerance on it,
    Art. 20(3)(a)); without it, they are extraneous fibres: tolerated below 2 % or 5 %
    (Art. 20(2)), or up to 0.3 % for fleece wool (Art. 8(3)), the 3 % tolerance being then
    computed net of them (Art. 20(3)) and available only if they are of the same chemical
    type (Art. 20(4)). -/
def multiMatches (entries : List (Fibre × Nat)) (other : Option Nat) (a : Analysis) (x : Facts)
    (virginWool : Bool) : Bool :=
  let l := counted a
  let t := total l
  let u := unnamedMass l (entries.map (·.1))
  let tol := max 300 x.authorisedToleranceBp
  match other with
  | some s =>
      entries.all (fun e => withinTolerance e.2 (massOf l e.1) t tol) &&
        withinTolerance s u t tol
  | none =>
      let extraOk :=
        if virginWool then extraneousWithin u t 30 x.justified
        else extraneousBelow u t (max (art20Tolerance x.carded) x.authorisedExtraneousBp)
          x.justified
      let tol' := if u == 0 || x.sameChemicalType then tol else 0
      extraOk && entries.all (fun e => withinTolerance e.2 (massOf l e.1) (t - u) tol')

/-- Art. 9(2) and (5): "other fibres" may cover one listed fibre up to 5 %, or several listed
    fibres up to 15 % together, where they cannot easily be stated at manufacture; fibres not
    listed in Annex I without limit. On analysis the caps allow the manufacturing tolerance of
    Art. 20(3)(a). -/
def otherFibresPermitted (entries : List (Fibre × Nat)) (a : Analysis) (x : Facts) : Bool :=
  let l := counted a
  let t := total l
  let named := entries.map (·.1)
  let grp := l.filter (fun e => !named.contains e.1 && e.1 != .unlisted)
  let m := total grp
  let k := (kinds grp).length
  let tol := max 300 x.authorisedToleranceBp
  m == 0 || (x.cannotEasilyBeStated &&
    ((k == 1 && shareAtMost m t (500 + tol)) || (decide (2 ≤ k) && shareAtMost m t (1500 + tol))))

/-- Art. 8(2): an Annex III name for the wool in a mixture: all the wool qualifies, it is stated
    at not less than 25 %, a scribbled mixture has only one other fibre, and the full percentage
    composition is given (no "other fibres"). -/
def virginWoolMixtureOk (entries : List (Fibre × Nat)) (other : Option Nat) (x : Facts) : Bool :=
  x.woolQualifies && other.isNone &&
    entries.any (fun e => e.1 == .wool && decide (2500 ≤ e.2)) &&
    (!x.scribbled || (entries.filter (fun e => e.1 != .wool)).length == 1)

/-- Art. 10: the same analysis with decorative and antistatic fibres taken into account like
    any other fibre. -/
def Analysis.merged (a : Analysis) : Analysis :=
  { fibres := a.fibres ++ a.decorative ++ a.antistatic, productMass := a.productMass }

/-- Arts. 18 to 20: the label conforms under Arts. 7, 8 and 9, decorative and antistatic fibres
    within the limits of Art. 10 being disregarded. -/
def conformsDisregarding (lab : Label) (a : Analysis) (x : Facts) : Bool :=
  match lab.composition with
  | .single f _ =>
      if lab.virginWoolName then f == .wool && virginWoolPure a x
      else f != .unlisted && isPure a f x
  | .multi entries other =>
      multiWellFormed entries other && multiMatches entries other a x lab.virginWoolName &&
        (!lab.virginWoolName || virginWoolMixtureOk entries other x) &&
        (other.isNone || otherFibresPermitted entries a x)
  | .mixedFibres => x.hardToState && !lab.virginWoolName

/-- Arts. 18 to 20: the label conforms to the fibre composition found on analysis. Art. 10 is
    an option ("do not have to be taken into account"): a label that states the decorative or
    antistatic fibres also conforms. -/
def conforms (lab : Label) (a : Analysis) (x : Facts) : Bool :=
  conformsDisregarding lab a x || conformsDisregarding lab a.merged x

/-- Art. 7 and C-339/17, point 2: the terms do not affect conformity of a single-fibre label. -/
theorem single_terms_irrelevant (f : Fibre) (ts : List PureTerm) (a : Analysis) (x : Facts) :
    conforms ⟨.single f ts, false⟩ a x = conforms ⟨.single f [], false⟩ a x := rfl

/-- Art. 7(2) ("no more than 2 %") and Art. 20(2) ("does not reach 2 %") differ at exactly
    2 %: counterexample to reading them as the same threshold. -/
theorem art7_art20_boundary :
    shareAtMost 200 10000 200 = true ∧ shareBelow 200 10000 200 = false := by decide

/-- Arts. 7 and 20: non-vacuity: a 100 % cotton product labelled "cotton" conforms, and a
    65/35 polyester/cotton shirt found at 63/37 conforms to its label. -/
theorem conforms_witness :
    conforms ⟨.single .cotton [], false⟩ ⟨[(.cotton, 10000)], [], [], 10000⟩ {} = true ∧
    conforms ⟨.multi [(.polyester, 6500), (.cotton, 3500)] none, false⟩
      ⟨[(.polyester, 6300), (.cotton, 3700)], [], [], 10000⟩ {} = true := by decide

/-- Art. 9(1) and Art. 20(3): counterexample: a 4-point gap exceeds the tolerance. -/
theorem gap_too_wide :
    conforms ⟨.multi [(.polyester, 6500), (.cotton, 3500)] none, false⟩
      ⟨[(.polyester, 6100), (.cotton, 3900)], [], [], 10000⟩ {} = false := by decide

/-- Art. 9(3): a fabric with a cotton warp and a flax weft; Art. 10(3): decorative and
    antistatic fibres computed on warp and weft separately (each has its own analysis). -/
structure UnionFabric where
  /-- The warp. -/
  warp : Analysis
  /-- The weft. -/
  weft : Analysis
  /-- Mass of flax in the unsized fabric. -/
  flaxMass : Nat
  /-- Mass of the unsized fabric. -/
  unsizedMass : Nat
  deriving Repr

/-- Art. 9(3): the name "cotton linen union" (with the specification of the pure cotton warp
    and pure flax or linen weft) is available if the warp is pure cotton, the weft pure flax and
    flax at least 40 % of the unsized fabric. -/
def cottonLinenUnion (u : UnionFabric) (warpFacts weftFacts : Facts) : Bool :=
  isPure u.warp .cotton warpFacts && isPure u.weft .flax weftFacts &&
    shareAtLeast u.flaxMass u.unsizedMass 4000

/-! ## Multi-component products (Art. 11), Annex IV (Art. 13), animal parts (Art. 12) -/

/-- Art. 11: a textile component. -/
structure Component where
  /-- Art. 11(2)(a): main lining. -/
  mainLining : Bool
  /-- Weight of the component. -/
  mass : Nat
  deriving Repr

/-- Art. 11(1) and (2): the fibre content of a component must be stated unless it is not a
    main lining and is less than 30 % of the total weight. -/
def componentLabelRequired (c : Component) (productMass : Nat) : Bool :=
  c.mainLining || !shareBelow c.mass productMass 3000

/-- Art. 11(2)(a): a main lining is always labelled. -/
theorem mainLining_labelled (m p : Nat) : componentLabelRequired ⟨true, m⟩ p = true := rfl

/-- Art. 11(3): textile products with the same fibre content that normally form a single unit
    may bear one label. -/
def singleLabelForUnit (sameContent formSingleUnit : Bool) : Bool := sameContent && formSingleUnit

/-- Annex IV, point 2 (Art. 13): for other corsetry products, labelling is not compulsory for
    components of less than 10 % of the total weight. -/
def corsetryComponentRequired (componentMass productMass : Nat) : Bool :=
  !shareBelow componentMass productMass 1000

/-- Annex IV, point 5 (Art. 13): the labelling of embroidery is compulsory only for embroidered
    parts of at least 10 % of the surface area. -/
def embroideryLabelRequired (embroideredArea totalArea : Nat) : Bool :=
  shareAtLeast embroideredArea totalArea 1000

/-- Annex IV, point 8 (Art. 13): for floor coverings whose backing and use-surface differ, the
    composition may be stated for the use-surface alone. -/
def useSurfaceOnlyAllowed (backingDiffers : Bool) : Bool := backingDiffers

/-- Art. 12(1): the required phrase. -/
def animalOriginPhrase : String := "Contains non-textile parts of animal origin"

/-- Art. 12: the phrase must appear whenever the product contains non-textile parts of animal
    origin; the labelling must not mislead (Art. 12(2), an input). -/
def art12Compliant (hasAnimalParts : Bool) (phrases : List String) (notMisleading : Bool) : Bool :=
  !hasAnimalParts || (phrases.contains animalOriginPhrase && notMisleading)

/-! ## Who labels, how and when (Arts. 4, 14 to 17) -/

/-- Art. 14(2): recipient of the product. -/
inductive Recipient where
  | consumer | economicOperator | contractingAuthority
  deriving DecidableEq, Repr

/-- Art. 14(2): accompanying commercial documents may replace labels for economic operators in
    the supply chain and for contracting authorities, not for consumers. -/
def commercialDocumentsSuffice (r : Recipient) : Bool := r != .consumer

/-- Art. 14(3): abbreviations in commercial documents only for a mechanised processing code or
    if defined in international standards, explained in the same document. -/
def abbreviationAllowed (mechanisedCode internationalStandard explained : Bool) : Bool :=
  (mechanisedCode || internationalStandard) && explained

/-- Art. 15: economic operators. -/
inductive Operator where
  | manufacturer | importer | distributor
  deriving DecidableEq, Repr

/-- Art. 15: the supply situation. -/
structure Supply where
  /-- Art. 15(1): the manufacturer is established in the Union. -/
  manufacturerInUnion : Bool
  /-- Art. 15(2): the distributor places the product under its own name or trade mark. -/
  distributorOwnName : Bool := false
  /-- Art. 15(2): the distributor attaches the label itself. -/
  distributorAttaches : Bool := false
  /-- Art. 15(2): the distributor modifies the content of the label. -/
  distributorModifies : Bool := false
  deriving Repr

/-- Art. 15(2): the distributor is considered a manufacturer. -/
def Supply.distributorIsManufacturer (s : Supply) : Bool :=
  s.distributorOwnName || s.distributorAttaches || s.distributorModifies

/-- Art. 15(1) and (2): the operators who ensure the supply of the label and the accuracy of
    its information: the manufacturer, or the importer if the manufacturer is not established in
    the Union, and in addition a distributor considered a manufacturer. -/
def labelSuppliers (s : Supply) : List Operator :=
  (if s.manufacturerInUnion then [.manufacturer] else [.importer]) ++
    (if s.distributorIsManufacturer then [.distributor] else [])

/-- Art. 15(1): the importer is responsible exactly when the manufacturer is not established in
    the Union. -/
theorem importer_iff (s : Supply) :
    Operator.importer ∈ labelSuppliers s ↔ s.manufacturerInUnion = false := by
  unfold labelSuppliers
  cases s.distributorIsManufacturer <;> cases s.manufacturerInUnion <;> simp

/-- Art. 15(1): someone is always responsible for the label. -/
theorem labelSuppliers_ne_nil (s : Supply) : labelSuppliers s ≠ [] := by
  unfold labelSuppliers
  cases s.manufacturerInUnion <;> simp

/-- Art. 15(3) and (4): duties of each operator (supply and accuracy of the label; ensuring the
    product bears it; no confusion with fibre names). -/
inductive Duty where
  | supplyAndAccuracy | ensureLabelled | avoidConfusion
  deriving DecidableEq, Repr

/-- Art. 15: the duties of operator `o`. -/
def duties (s : Supply) (o : Operator) : List Duty :=
  (if (labelSuppliers s).contains o then [.supplyAndAccuracy] else []) ++
    (if o == .distributor then [.ensureLabelled] else []) ++ [.avoidConfusion]

/-- Art. 16(3): the label is in every official language of the Member State where the product
    is made available to the consumer, unless that Member State provides otherwise. -/
def languageCompliant (labelLangs stateLangs : List Language) (stateProvidesOtherwise : Bool) :
    Bool :=
  stateProvidesOtherwise || stateLangs.all (labelLangs.contains ·)

/-- Art. 16(3), second subparagraph: small sewing, mending and embroidery yarns sold
    individually may be labelled in any official language of the institutions, provided they are
    also inclusively labelled. -/
def smallYarnLanguageCompliant (labelLangs : List Language) (inclusivelyLabelled : Bool) : Bool :=
  inclusivelyLabelled && !labelLangs.isEmpty

/-- Annex V (Art. 17(2)): textile products for which labelling is not mandatory, with the
    conditions of items 8, 13, 24, 30, 31, 35 and 39. -/
inductive AnnexV where
  | sleeveSupportingArmbands | watchStraps | labelsAndBadges | stuffedPanHolders
  | coffeeCosyCovers | teaCosyCovers | sleeveProtectors
  /-- Item 8: muffs other than in pile fabric. -/
  | muffs (pileFabric : Bool)
  | artificialFlowers | pinCushions | paintedCanvas | baseFabricsAndStiffenings
  /-- Item 13: old made-up textile products, where explicitly stated to be such. -/
  | oldMadeUp (statedOld : Bool)
  | gaiters | usedPackaging | fancyGoodsAndSaddlery | travelGoods | handEmbroideredTapestries
  | slideFasteners | coveredButtonsAndBuckles | bookCovers | toys | footwearTextileParts
  /-- Item 24: table mats having several components, surface not more than 500 cm2. -/
  | tableMats (surfaceCm2 : Nat)
  | ovenGlovesAndCloths | eggCosyCovers | makeUpCases | tobaccoPouches | smallCases
  /-- Item 30: covers for mobile telephones and media players, surface not more than 160 cm2. -/
  | deviceCovers (surfaceCm2 : Nat)
  /-- Item 31: protective requisites for sports, with the exception of gloves. -/
  | sportsProtection (gloves : Bool)
  | toiletCases | shoeCleaningCases | funeralProducts
  /-- Item 35: disposable products, with the exception of wadding. -/
  | disposable (wadding : Bool)
  | pharmacopoeiaAndMedical | equipmentComponents | protectionAndSafety
  /-- Item 39: air-supported structures, provided performance and specifications are supplied. -/
  | airSupported (specsSupplied : Bool)
  | sails | animalClothing | flagsAndBanners
  deriving DecidableEq, Repr

/-- Annex V: item number. -/
def AnnexV.number : AnnexV → Nat
  | .sleeveSupportingArmbands => 1 | .watchStraps => 2 | .labelsAndBadges => 3
  | .stuffedPanHolders => 4 | .coffeeCosyCovers => 5 | .teaCosyCovers => 6
  | .sleeveProtectors => 7 | .muffs _ => 8 | .artificialFlowers => 9 | .pinCushions => 10
  | .paintedCanvas => 11 | .baseFabricsAndStiffenings => 12 | .oldMadeUp _ => 13
  | .gaiters => 14 | .usedPackaging => 15 | .fancyGoodsAndSaddlery => 16 | .travelGoods => 17
  | .handEmbroideredTapestries => 18 | .slideFasteners => 19 | .coveredButtonsAndBuckles => 20
  | .bookCovers => 21 | .toys => 22 | .footwearTextileParts => 23 | .tableMats _ => 24
  | .ovenGlovesAndCloths => 25 | .eggCosyCovers => 26 | .makeUpCases => 27
  | .tobaccoPouches => 28 | .smallCases => 29 | .deviceCovers _ => 30
  | .sportsProtection _ => 31 | .toiletCases => 32 | .shoeCleaningCases => 33
  | .funeralProducts => 34 | .disposable _ => 35 | .pharmacopoeiaAndMedical => 36
  | .equipmentComponents => 37 | .protectionAndSafety => 38 | .airSupported _ => 39
  | .sails => 40 | .animalClothing => 41 | .flagsAndBanners => 42

/-- Annex V: the item's conditions are met. -/
def AnnexV.exempt : AnnexV → Bool
  | .muffs pile => !pile
  | .oldMadeUp stated => stated
  | .tableMats a => decide (a ≤ 500)
  | .deviceCovers a => decide (a ≤ 160)
  | .sportsProtection gloves => !gloves
  | .disposable wadding => !wadding
  | .airSupported specs => specs
  | _ => true

/-- Arts. 4, 14(1) and 17(2): the fibre composition must be indicated on the label or marking of
    every product in scope, pure products included (C-339/17, point 1), unless it is listed in
    Annex V, and even then if a trade mark or business name contains an Annex I name. -/
def indicationRequired (p : Product) (item : Option AnnexV) (tradeMarkWithFibreName : Bool) :
    Bool :=
  inScope p && match item with
    | some i => !i.exempt || tradeMarkWithFibreName
    | none => true

/-- Art. 17(2), second subparagraph: the Annex V exemption is lost when the trade mark contains
    an Annex I name. -/
theorem trademark_overrides (p : Product) (i : AnnexV) (h : inScope p = true) :
    indicationRequired p (some i) true = true := by
  simp [indicationRequired, h]

/-- Annex VI (Art. 17(3)): textile products for which inclusive labelling is sufficient. -/
inductive AnnexVI where
  | floorcloths | cleaningCloths | edgingsAndTrimmings | passementerie | belts | braces
  | suspendersAndGarters | laces | ribbons | elastic | newPackaging | stringAndCordage
  | tableMats | handkerchiefs | hairNets | childrensTies | bibsAndFlannels | sewingYarns
  | curtainTape
  deriving DecidableEq, Repr

/-- Annex VI: the 19 items. -/
def annexVI : List AnnexVI :=
  [.floorcloths, .cleaningCloths, .edgingsAndTrimmings, .passementerie, .belts, .braces,
   .suspendersAndGarters, .laces, .ribbons, .elastic, .newPackaging, .stringAndCordage,
   .tableMats, .handkerchiefs, .hairNets, .childrensTies, .bibsAndFlannels, .sewingYarns,
   .curtainTape]

/-- Art. 17(3) and (5): an inclusive label is enough for Annex VI products of the same type and
    composition, if the composition is made known to each purchaser. -/
def inclusiveLabelOk (item : Option AnnexVI) (sameTypeAndComposition madeKnown : Bool) : Bool :=
  item.isSome && sameTypeAndComposition && madeKnown

/-- Art. 17(4) and (5): products sold by the metre may show the composition on the length or
    roll, if the composition is made known to each purchaser. -/
def byTheMetreOk (shownOnRoll madeKnown : Bool) : Bool := shownOnRoll && madeKnown

/-! ## New fibre names and delegated acts (Arts. 6 and 21, Annex II) -/

/-- Annex II: the technical file of an application for a new fibre name (points 1 to 8). -/
structure TechnicalFile where
  proposedName : Bool
  proposedDefinition : Bool
  identification : Bool
  agreedAllowance : Bool
  methods : Bool
  healthEffects : Bool
  productionAndRelevance : Bool
  samples : Bool
  deriving Repr

/-- Art. 6: an application by a manufacturer or a person acting on its behalf, with a technical
    file compiled in accordance with Annex II. -/
def applicationComplete (byManufacturerOrOnBehalf : Bool) (t : TechnicalFile) : Bool :=
  byManufacturerOrOnBehalf && t.proposedName && t.proposedDefinition && t.identification &&
    t.agreedAllowance && t.methods && t.healthEffects && t.productionAndRelevance && t.samples

/-- Art. 21: the annexes. -/
inductive Annex where
  | i | ii | iii | iv | v | vi | vii | viii | ix | x
  deriving DecidableEq, Repr

/-- Art. 21: purpose of a delegated amendment. -/
inductive Purpose where
  /-- To take account of technical progress. -/
  | technicalProgress
  /-- To include a new fibre name pursuant to Art. 6. -/
  | newFibreName
  deriving DecidableEq, Repr

/-- Art. 21(1): Annexes II, IV, V, VI, VII, VIII and IX may be amended for technical progress;
    Annex I only to include new fibre names; Annexes III and X are not delegated. -/
def delegatedAmendmentAllowed : Annex → Purpose → Bool
  | .i, .newFibreName => true
  | .ii, .technicalProgress | .iv, .technicalProgress | .v, .technicalProgress
  | .vi, .technicalProgress | .vii, .technicalProgress | .viii, .technicalProgress
  | .ix, .technicalProgress => true
  | _, _ => false

/-- Art. 21(1): Annex III (fleece wool names) cannot be amended by delegated act. -/
theorem annexIII_not_delegated (p : Purpose) : delegatedAmendmentAllowed .iii p = false := by
  cases p <;> rfl

/-! ## Completion: Arts. 1, 3, 5, 6, 13, 14, 16, 18 and 19 -/

/-- Art. 1: the three subjects of the Regulation. -/
inductive Subject where
  | fibreNamesAndComposition
  | nonTextileAnimalParts
  | quantitativeAnalysis
  deriving DecidableEq, Repr

/-- Art. 3(1)(b)(ii): a strip or tube is a textile fibre only if its apparent width (folded,
flattened or averaged, point (c)) is at most 5 mm, in tenths of a millimetre. -/
def stripIsFibre (apparentWidthTenthsMm : Nat) (fromTable2Substance textileUse : Bool) : Bool :=
  decide (apparentWidthTenthsMm ≤ 50) && fromTable2Substance && textileUse

theorem five_mm_boundary : stripIsFibre 50 true true = true ∧ stripIsFibre 51 true true = false := by
  decide

/-- Art. 3(1)(g), (h), (i): labelling attaches a label, marking applies it to the product,
inclusive labelling uses one label for several products or components. -/
inductive Indication where
  | label
  | marking
  | inclusiveLabel
  deriving DecidableEq, Repr

/-- Art. 3(1)(e): extraneous fibres are those not stated on the label. -/
def isExtraneous (stated : List String) (fibre : String) : Bool := !stated.contains fibre

/-- Art. 5(2): an Annex I name is reserved; "silk" never describes a continuous filament shape. -/
def nameUseAllowed (natureMatchesAnnexI : Bool) (silkForFilamentShape : Bool) : Bool :=
  natureMatchesAnnexI && !silkForFilamentShape

/-- Art. 6: an application for a new name comes from a manufacturer or its representative with
an Annex II technical file. -/
def applicationAdmissible (byManufacturerOrAgent technicalFile : Bool) : Bool :=
  byManufacturerOrAgent && technicalFile

/-- Art. 13: Annex IV products follow the Annex IV rules (input). -/
def annexIVRulesApply (listedInAnnexIV : Bool) : Bool := listedInAnnexIV

/-- Art. 14(1): durable, legible, visible, accessible and, for a label, securely attached. -/
def indicationValid (i : Indication) (durable legible visible accessible securelyAttached : Bool) :
    Bool :=
  durable && legible && visible && accessible && (i != .label || securelyAttached)

/-- Art. 14(2): commercial documents may replace labels within the supply chain or for a
contracting authority's order; Art. 14(3): abbreviations only as a processing code or defined in
international standards and explained (`abbreviationAllowed` above). -/
def documentsMayReplace (toEconomicOperator publicOrder : Bool) : Bool :=
  toEconomicOperator || publicOrder

/-- Art. 16(1): visible to the consumer before purchase, online purchases included. -/
def visibleBeforePurchase (shownBeforePurchase : Bool) : Bool := shownBeforePurchase

/-- Art. 16(2): a trade mark containing a fibre name sits immediately before or after the
composition; other information is always separate. -/
inductive Placement where
  | immediatelyAdjacent
  | separate
  | mixedIn
  deriving DecidableEq, Repr

def trademarkPlacementOk (containsFibreName : Bool) : Placement → Bool
  | .immediatelyAdjacent => true
  | .separate => !containsFibreName
  | .mixedIn => false

/-- Art. 16(3): language of the Member State where made available, unless it provides otherwise;
small yarns sold individually may use any official Union language if inclusively labelled. -/
def languageOk (inLocalLanguage stateAllowsOther smallYarnIndividually inclusivelyLabelled : Bool) :
    Bool :=
  inLocalLanguage || stateAllowsOther || (smallYarnIndividually && inclusivelyLabelled)

/-- Art. 18: market surveillance checks composition against the information supplied. -/
def checkPasses (declared measured : List (String × Nat)) : Bool := declared == measured

/-- Art. 19(1): Annex VIII methods or harmonised standards; Art. 19(4): without a uniform
method, the report states result, method and accuracy. -/
structure AnalysisReport where
  result : Bool
  method : Bool
  accuracy : Bool
  deriving Repr

def reportComplete (r : AnalysisReport) : Bool := r.result && r.method && r.accuracy

end EuLaw.Consumer.TextileLabelling
