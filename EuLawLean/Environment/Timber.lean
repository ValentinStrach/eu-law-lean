import EuLawLean.Time.Calendar
import EuLawLean.Customs.Nomenclature
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.WildlifeTrade

/-!
# Regulation (EU) No 995/2010 laying down the obligations of operators who place timber and
  timber products on the market (EU Timber Regulation, EUTR)

Source: consolidated version 02010R0995-20200101 (CELLAR,
<http://publications.europa.eu/resource/celex/02010R0995-20200101>), ELI
<http://data.europa.eu/eli/reg/2010/995/oj>, OJ L 295, 12.11.2010, p. 23. CELLAR records one
amending act, Regulation (EU) 2019/1010 (alignment of reporting obligations), which is included
in this consolidation (it rewrote Art. 20). No later amending act is recorded.

Repeal and transition: Art. 37 of Regulation (EU) 2023/1115 (EUDR) as replaced by Regulation
(EU) 2025/2650 (marker M2), read in the consolidated version 02023R1115-20260918 (which includes
Regulations (EU) 2024/3234 and 2025/2650 and Delegated Regulation (EU) 2026/2102). Arts. 1(2)
and 38 of 2023/1115 were read in the same version.

Checked figures and rules:
* Art. 1: obligations of operators placing on the internal market for the first time, and of
  traders.
* Art. 2(a) and the Annex: the CN codes of the Annex (headings 4401, 4403, 4406 to 4412, 4418,
  `4413 00 00`, `4414 00`, `4415` except packing material used exclusively to support, protect
  or carry another product, `4416 00 00`, pulp and paper of Chapters 47 and 48 except bamboo-based
  and recovered products, furniture `9403 30`, `9403 40`, `9403 50 00`, `9403 60`, `9403 90 30`,
  prefabricated buildings `9406 00 20`); excluded: products from timber that has completed its
  lifecycle and would otherwise be waste under Art. 3(1) of Directive 2008/98/EC.
* Art. 2(b): first supply on the internal market for distribution or use in the course of a
  commercial activity, paid or free, including distance selling; supplying products derived from
  timber already placed is not placing on the market.
* Art. 2(c) and (d): operator (places on the market) and trader (sells or buys, in the course of a
  commercial activity, timber already placed on the market).
* Art. 2(f) to (h): legally or illegally harvested by reference to the applicable legislation of
  the country of harvest, limited to its five listed matters.
* Art. 3: timber of FLEGT-licensed products (Annexes II and III to Regulation (EC) No 2173/2005,
  partner countries of its Annex I) and timber of species in Annexes A, B or C to Regulation (EC)
  No 338/97 complying with it are considered legally harvested; Annex D gives no presumption.
* Art. 4(1): prohibition of placing illegally harvested timber or products derived from it.
* Art. 4(2) and (3): due diligence through a due diligence system (DDS) under Art. 6, to be
  maintained and regularly evaluated by the operator unless it uses a DDS of a monitoring
  organisation.
* Art. 5: traders identify their suppliers and, where applicable, the traders they supplied, and
  keep that information for at least five years.
* Art. 6(1): (a) the information on the supply (description with trade name, product type, common
  species name and, where applicable, full scientific name; country of harvest and, where
  applicable, sub-national region and concession; quantity; supplier; trader supplied;
  compliance documents); (b) risk assessment with the five criteria of its second subparagraph;
  (c) risk mitigation except where the risk is negligible. Art. 6(2): implementing rules by
  3 June 2012.
* Art. 7(1): competent authorities notified to the Commission by 3 June 2011.
* Art. 8(1) to (6): the three functions of a monitoring organisation, the three recognition
  requirements, recognition by the Commission after consulting the Member States concerned,
  regular checks by competent authorities, withdrawal. Art. 8(7): delegated acts by
  3 March 2012; Art. 8(8): implementing rules by 3 June 2012.
* Art. 10: risk-based checks on operators under a periodically reviewed plan, plus checks on
  substantiated concerns; the three kinds of check of 10(3); notice of remedial actions and the
  interim measures of 10(5).
* Art. 11: records of checks kept at least five years.
* Art. 15(1): delegation for seven years from 2 December 2010, tacitly extended for identical
  periods; report three months before the end of three years after the date of application.
* Art. 17: objection period two months from notification, extendable by two months.
* Art. 18(2): the period of Art. 5(6) of Decision 1999/468/EC is three months.
* Art. 19(2): effective, proportionate and dissuasive penalties; fines depriving offenders of the
  economic benefits of serious infringements and increasing for repeated serious infringements;
  seizure; immediate suspension of authorisation to trade.
* Art. 20(1) and (3): yearly information by 30 April on the previous calendar year; review by
  3 December 2021 and every five years thereafter.
* Art. 21: entry into force on the 20th day after publication (2 December 2010); application
  from 3 March 2013, Arts. 6(2), 7(1), 8(7) and 8(8) from 2 December 2010.
* Art. 37 of Regulation (EU) 2023/1115 (as replaced by 2025/2650): repeal with effect from
  30 December 2026; continued application until 31 December 2029 to timber and timber products
  within Art. 2(a) produced before 29 June 2023 and placed on the market from 30 December 2026;
  from 31 December 2029 such products must comply with Art. 3 of 2023/1115 (derogation from its
  Art. 1(2)). Art. 38(1) of 2023/1115: entry into force on the 20th day after publication in
  OJ L 150, 9.6.2023, so 29 June 2023, the date used by its Art. 1(2). Art. 38(3): the
  postponement to 30 June 2027 for micro and small undertakings does not apply to products
  covered by the Annex to Regulation No 995/2010.

Case law (operative parts read on CELLAR in this run):
* C-370/23, Mesto Rimavská Sobota (21 November 2024): a person who authorises another to harvest
  wood in the rough or fuel wood on its direction or under its supervision is an operator placing
  timber on the market where the harvester does not become owner by felling and that person,
  still owner, transfers ownership to the harvester after harvesting (`c370Operator`).
* C-117/24, JYSK (13 November 2025): mere access by a group subsidiary to a DDS established,
  maintained and evaluated by its parent, or established by a monitoring organisation and used by
  the parent, does not satisfy Arts. 4(2), 4(3) first sentence and 6(1) (`DDSSource`).

Differences from the figures given with the task: none in substance. Art. 37(2) of 2023/1115
speaks of products "placed on the market from 30 December 2026"; products placed before that
date are governed by this Regulation anyway, since it is repealed only with effect from that date.

Assumptions:
* Annex codes are matched as written, at the precision written (heading, six or eight digits),
  against the Combined Nomenclature in force when the Annex was adopted. Later CN renumberings are
  not tracked; the consolidated text shows no amendment of the Annex under Art. 14. `4414 00`
  and `4413 00 00` are read as covering the whole heading (the CN subdivisions of that time were
  not checked).
* Chapter 47 and 48 "recovered (waste and scrap) products" include heading 4707 (recovered paper)
  and any product flagged as recovered; "bamboo-based" is a product attribute.
* Art. 3 deems timber legally harvested; the operative text does not exempt such timber from the
  due diligence duty of Art. 4(2). The module treats Art. 3 as relevant to Art. 4(1) only.
* Art. 6(1)(c): due diligence requires adequate and proportionate mitigation when the assessed
  risk is not negligible; adequacy is a Boolean input.
* Arts. 5 and 11: the text sets no starting point for the five years; the module counts from the
  date of the supply (Art. 5) or of the check (Art. 11), with `Date.addMonths 60`.
* Art. 37(2) and (3) of 2023/1115: "until 31 December 2029" and "from 31 December 2029" are both
  read as inclusive, so old timber placed on 31 December 2029 falls under both regimes; this is
  the only overlap (`overlap_only_31dec2029`).
* Art. 19(2)(a): read as "the fine for a serious infringement is at least the economic benefit"
  and "fines for repeated serious infringements do not decrease"; the article sets no amounts.

Not modelled: Commission Implementing Regulation (EU) No 607/2012 (detailed rules on the DDS and
checks of monitoring organisations) and Commission Delegated Regulation (EU) No 363/2012
(recognition of monitoring organisations), which were not read in this run; the EUDR obligations
themselves (Regulation (EU) 2023/1115 beyond Arts. 1(2), 37 and 38); Arts. 7(2), 9, 12 to 14, 16,
18(1) and 20(2) and (4) beyond their dates. Pending proposals were not checked against their
text; none is modelled.
-/

namespace EuLaw.Environment.Timber

open EuLaw.Time

/-! ## Dates (Art. 21, and Arts. 1(2), 37 and 38 of Regulation (EU) 2023/1115) -/

/-- Art. 21: publication in OJ L 295 of 12 November 2010. -/
def published : Date := ⟨2010, 11, 12⟩

/-- Art. 21, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 21: the 20th day after 12 November 2010 is 2 December 2010, the date also used by
Art. 15(1) and by the second sentence of Art. 21, second paragraph. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2010, 12, 2⟩ := by decide

/-- Art. 21, second paragraph: general date of application, 3 March 2013. -/
def applicationDate : Date := ⟨2013, 3, 3⟩

/-- Art. 21, second paragraph: provisions applying from entry into force (2 December 2010). -/
def earlyProvisions : List String := ["6(2)", "7(1)", "8(7)", "8(8)"]

/-- Art. 21, second paragraph: date from which a provision applies. -/
def appliesFrom (provision : String) : Date :=
  if provision ∈ earlyProvisions then entryIntoForce else applicationDate

/-- Art. 7(1): deadline to notify the competent authorities to the Commission. -/
def competentAuthorityDeadline : Date := ⟨2011, 6, 3⟩

/-- Arts. 6(2) and 8(8): deadline for the implementing rules. -/
def implementingRulesDeadline : Date := ⟨2012, 6, 3⟩

/-- Art. 8(7): deadline for the delegated acts on monitoring organisations. -/
def delegatedMODeadline : Date := ⟨2012, 3, 3⟩

/-- Art. 38(1) of Regulation (EU) 2023/1115: publication in OJ L 150 of 9 June 2023. -/
def eudrPublished : Date := ⟨2023, 6, 9⟩

/-- Art. 38(1) of Regulation (EU) 2023/1115: entry into force on the 20th day following
publication; this is the cut-off date of its Art. 1(2) and of its Art. 37(2) and (3). -/
def eudrEntryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce eudrPublished none

/-- Art. 38(1) of Regulation (EU) 2023/1115: 29 June 2023, the date named in its Art. 37(2). -/
theorem eudrEntryIntoForce_eq : eudrEntryIntoForce = ⟨2023, 6, 29⟩ := by decide

/-- Art. 37(1) of Regulation (EU) 2023/1115: this Regulation is repealed with effect from
30 December 2026. -/
def repealDate : Date := ⟨2026, 12, 30⟩

/-- Art. 37(2) and (3) of Regulation (EU) 2023/1115: end of the continued application to timber
produced before 29 June 2023 (31 December 2029), also the date from which such timber must
comply with Art. 3 of 2023/1115. -/
def transitionalEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 38(2) and (3) of Regulation (EU) 2023/1115: date from which its operative articles
(Arts. 3 to 13, 16 to 24, 26, 31 and 32) apply; the postponement to 30 June 2027 for natural
persons and micro or small undertakings established by 31 December 2024 does not apply to products
covered by the Annex to this Regulation. -/
def eudrAppliesFrom (eutrAnnexProduct microOrSmallEstablishedBy2024 : Bool) : Date :=
  if !eutrAnnexProduct && microOrSmallEstablishedBy2024 then ⟨2027, 6, 30⟩ else ⟨2026, 12, 30⟩

/-- Art. 38(3) of Regulation (EU) 2023/1115: for timber products of the Annex to this Regulation,
the EUDR applies from the date of repeal of this Regulation, whatever the size of the operator. -/
theorem eudrAppliesFrom_eutrAnnex (small : Bool) : eudrAppliesFrom true small = repealDate := by
  cases small <;> rfl

/-- Arts. 37 and 38 of Regulation (EU) 2023/1115: whether this Regulation applies to timber
within Art. 2(a) produced on `produced` and placed on the market on `placed` (from 3 March 2013
under Art. 21). -/
def eutrApplies (produced placed : Date) : Bool :=
  if placed < applicationDate then false
  else if placed < repealDate then true
  else if produced < eudrEntryIntoForce then decide (placed ≤ transitionalEnd)
  else false

/-- Art. 37(3) of Regulation (EU) 2023/1115 with its Arts. 1(2) and 38(2): whether Art. 3 of
2023/1115 governs the same timber, assuming it is a relevant product of Annex I to 2023/1115
(`inEudrAnnexI`, not modelled here). -/
def eudrArt3Applies (inEudrAnnexI : Bool) (produced placed : Date) : Bool :=
  inEudrAnnexI &&
    (if placed < repealDate then false
     else if produced < eudrEntryIntoForce then decide (transitionalEnd ≤ placed)
     else true)

/-- Art. 37(1) of Regulation (EU) 2023/1115 with Art. 21: before the repeal this Regulation applies
to all timber placed from 3 March 2013. -/
theorem eutr_before_repeal (produced placed : Date) (h1 : applicationDate ≤ placed)
    (h2 : placed < repealDate) : eutrApplies produced placed = true := by
  have h1' : ¬ placed < applicationDate := Nat.not_lt.mpr h1
  unfold eutrApplies
  simp only [h1', h2, ↓reduceIte]

/-- Art. 37(2) of Regulation (EU) 2023/1115: timber produced before 29 June 2023 and placed from
30 December 2026 to 31 December 2029 stays under this Regulation. -/
theorem eutr_old_timber_transition (produced placed : Date) (hp : produced < eudrEntryIntoForce)
    (h1 : repealDate ≤ placed) (h2 : placed ≤ transitionalEnd) :
    eutrApplies produced placed = true := by
  have h0 : ¬ placed < applicationDate := by
    have : applicationDate.toDays ≤ repealDate.toDays := by decide
    exact Nat.not_lt.mpr (Nat.le_trans this h1)
  have h1' : ¬ placed < repealDate := Nat.not_lt.mpr h1
  unfold eutrApplies
  simp only [h0, h1', hp, ↓reduceIte]
  exact decide_eq_true h2

/-- Art. 37(1) of Regulation (EU) 2023/1115 with its Art. 1(2): timber produced from 29 June 2023
and placed from 30 December 2026 is no longer governed by this Regulation. -/
theorem eutr_not_new_timber (produced placed : Date) (hp : eudrEntryIntoForce ≤ produced)
    (h1 : repealDate ≤ placed) : eutrApplies produced placed = false := by
  have h0 : ¬ placed < applicationDate := by
    have : applicationDate.toDays ≤ repealDate.toDays := by decide
    exact Nat.not_lt.mpr (Nat.le_trans this h1)
  have h1' : ¬ placed < repealDate := Nat.not_lt.mpr h1
  have hp' : ¬ produced < eudrEntryIntoForce := Nat.not_lt.mpr hp
  unfold eutrApplies
  simp only [h0, h1', hp', ↓reduceIte]

/-- Art. 37(2) of Regulation (EU) 2023/1115: after 31 December 2029 this Regulation governs no
placing at all. -/
theorem eutr_none_after_2029 (produced placed : Date) (h : transitionalEnd < placed) :
    eutrApplies produced placed = false := by
  have hr : repealDate.toDays ≤ transitionalEnd.toDays := by decide
  have h1' : ¬ placed < repealDate := Nat.not_lt.mpr (Nat.le_of_lt (Nat.lt_of_le_of_lt hr h))
  have h0 : ¬ placed < applicationDate := by
    have : applicationDate.toDays ≤ repealDate.toDays := by decide
    exact Nat.not_lt.mpr (Nat.le_of_lt (Nat.lt_of_le_of_lt (Nat.le_trans this hr) h))
  have h2 : ¬ placed ≤ transitionalEnd := Nat.not_le.mpr h
  unfold eutrApplies
  simp only [h0, h1', ↓reduceIte]
  split
  · exact decide_eq_false h2
  · rfl

/-- Arts. 37 and 38 of Regulation (EU) 2023/1115: no gap. From 3 March 2013 every placing of
timber within Art. 2(a) that is also a relevant product of Annex I to 2023/1115 is governed by
this Regulation or by Art. 3 of 2023/1115. -/
theorem no_gap (produced placed : Date) (h : applicationDate ≤ placed) :
    eutrApplies produced placed = true ∨ eudrArt3Applies true produced placed = true := by
  have h0 : ¬ placed < applicationDate := Nat.not_lt.mpr h
  unfold eutrApplies eudrArt3Applies
  simp only [h0, ↓reduceIte]
  by_cases h1 : placed < repealDate
  · left; simp only [h1, ↓reduceIte]
  · simp only [h1, ↓reduceIte]
    by_cases hp : produced < eudrEntryIntoForce
    · simp only [hp, ↓reduceIte]
      by_cases h2 : placed ≤ transitionalEnd
      · left; exact decide_eq_true h2
      · right
        have : transitionalEnd ≤ placed := Nat.le_of_lt (Nat.not_le.mp h2)
        simp only [Bool.true_and]
        exact decide_eq_true this
    · simp only [hp, ↓reduceIte]; right; rfl

/-- Art. 37(2) and (3) of Regulation (EU) 2023/1115 (counterexample to exclusivity): read
literally, old timber placed on 31 December 2029 is under both regimes. -/
theorem overlap_31dec2029 :
    eutrApplies ⟨2020, 1, 1⟩ transitionalEnd = true ∧
      eudrArt3Applies true ⟨2020, 1, 1⟩ transitionalEnd = true := by decide

/-- Art. 37(2) and (3) of Regulation (EU) 2023/1115: 31 December 2029 is the only day on which
both regimes govern the same placing. -/
theorem overlap_only_31dec2029 (produced placed : Date)
    (h : eutrApplies produced placed = true ∧ eudrArt3Applies true produced placed = true) :
    placed.toDays = transitionalEnd.toDays := by
  obtain ⟨h1, h2⟩ := h
  unfold eutrApplies at h1
  unfold eudrArt3Applies at h2
  by_cases a : placed < applicationDate
  · simp only [a, ↓reduceIte] at h1; simp at h1
  · simp only [a, ↓reduceIte] at h1
    by_cases r : placed < repealDate
    · simp only [r, ↓reduceIte] at h2; simp at h2
    · simp only [r, ↓reduceIte] at h1 h2
      by_cases p : produced < eudrEntryIntoForce
      · simp only [p, ↓reduceIte] at h1 h2
        simp only [Bool.true_and, decide_eq_true_eq] at h1 h2
        exact Nat.le_antisymm h1 h2
      · simp only [p, ↓reduceIte] at h1; simp at h1

/-! ## Scope: Art. 2(a) and the Annex -/

/-- The Annex: its entries, in the order of the Annex. -/
inductive AnnexEntry where
  /-- 4401 fuel wood, wood in chips or particles, sawdust and wood waste. -/
  | h4401
  /-- 4403 wood in the rough. -/
  | h4403
  /-- 4406 railway or tramway sleepers of wood. -/
  | h4406
  /-- 4407 wood sawn or chipped lengthwise, of a thickness exceeding 6 mm. -/
  | h4407
  /-- 4408 sheets for veneering, of a thickness not exceeding 6 mm. -/
  | h4408
  /-- 4409 wood continuously shaped. -/
  | h4409
  /-- 4410 particle board, OSB and similar board. -/
  | h4410
  /-- 4411 fibreboard. -/
  | h4411
  /-- 4412 plywood, veneered panels and similar laminated wood. -/
  | h4412
  /-- 4413 00 00 densified wood. -/
  | h4413
  /-- 4414 00 wooden frames. -/
  | h4414
  /-- 4415 packing cases, pallets and similar (packing material carve-out). -/
  | h4415
  /-- 4416 00 00 casks, barrels and other coopers' products. -/
  | h4416
  /-- 4418 builders' joinery and carpentry of wood. -/
  | h4418
  /-- Pulp and paper of Chapters 47 and 48 (bamboo and recovered products excepted). -/
  | pulpAndPaper
  /-- 9403 30, 9403 40, 9403 50 00, 9403 60 and 9403 90 30 wooden furniture. -/
  | furniture
  /-- 9406 00 20 prefabricated buildings. -/
  | prefabricated
  deriving DecidableEq, Repr

/-- Annex: the four-digit headings listed in full. -/
def fullHeadings : List (Nat × AnnexEntry) :=
  [(4401, .h4401), (4403, .h4403), (4406, .h4406), (4407, .h4407), (4408, .h4408),
   (4409, .h4409), (4410, .h4410), (4411, .h4411), (4412, .h4412), (4413, .h4413),
   (4414, .h4414), (4415, .h4415), (4416, .h4416), (4418, .h4418)]

/-- Annex: the six-digit furniture subheadings `9403 30`, `9403 40`, `9403 50` and `9403 60`. -/
def furnitureSubheadings : List Nat := [940330, 940340, 940350, 940360]

/-- Annex: the Annex entry, if any, of an eight-digit CN code `c` (as built by
`EuLaw.Customs.Nomenclature.cn`), before the carve-outs. -/
def annexEntryOf (c : Nat) : Option AnnexEntry :=
  let h := EuLaw.Customs.Nomenclature.heading c
  match fullHeadings.find? (fun p => p.1 == h) with
  | some p => some p.2
  | none =>
    let ch := EuLaw.Customs.Nomenclature.chapter c
    if ch == 47 || ch == 48 then some .pulpAndPaper
    else if furnitureSubheadings.contains (EuLaw.Customs.Nomenclature.hs6 c) || c == 94039030
    then some .furniture
    else if c == 94060020 then some .prefabricated
    else none

/-- Art. 2(a) and the Annex: a good, by CN code and the attributes that matter for the
carve-outs. -/
structure Product where
  /-- Eight-digit CN code. -/
  cn : Nat
  /-- Art. 2(a): made from timber that has completed its lifecycle and would otherwise be waste
  under Art. 3(1) of Directive 2008/98/EC. -/
  fromEndOfLifeWaste : Bool := false
  /-- Annex, entry 4415: packing material used exclusively to support, protect or carry another
  product placed on the market. -/
  packingOnly : Bool := false
  /-- Annex, Chapters 47 and 48: bamboo-based. -/
  bambooBased : Bool := false
  /-- Annex, Chapters 47 and 48: recovered (waste and scrap) product. -/
  recovered : Bool := false
  deriving Repr

/-- Annex, Chapters 47 and 48: recovered products; heading 4707 (recovered paper) always is. -/
def Product.isRecovered (p : Product) : Bool :=
  p.recovered || EuLaw.Customs.Nomenclature.heading p.cn == 4707

/-- Art. 2(a): the product is "timber and timber products" within the Regulation. -/
def Product.inScope (p : Product) : Bool :=
  !p.fromEndOfLifeWaste &&
    match annexEntryOf p.cn with
    | none => false
    | some .h4415 => !p.packingOnly
    | some .pulpAndPaper => !p.bambooBased && !p.isRecovered
    | some _ => true

/-- Art. 2(a): products made from end-of-life timber are never in scope. -/
theorem waste_out_of_scope (p : Product) (h : p.fromEndOfLifeWaste = true) :
    p.inScope = false := by
  simp [Product.inScope, h]

/-- Art. 2(a): only codes in the Annex can be in scope. -/
theorem inScope_annex (p : Product) (h : p.inScope = true) : (annexEntryOf p.cn).isSome := by
  unfold Product.inScope at h
  cases e : annexEntryOf p.cn <;> simp_all

/-! ## Placing on the market, operators and traders: Art. 2(b) to (d) -/

/-- Art. 2(b): a supply of timber or timber products. -/
structure Supply where
  /-- First supply on the internal market. -/
  firstOnInternalMarket : Bool
  /-- For distribution or use in the course of a commercial activity (paid or free). -/
  commercial : Bool
  /-- The products are derived from timber or timber products already placed on the market. -/
  derivedFromPlaced : Bool := false
  deriving Repr

/-- Art. 2(b): the supply is a "placing on the market" (any selling technique, including
distance selling). -/
def Supply.isPlacing (s : Supply) : Bool :=
  s.firstOnInternalMarket && s.commercial && !s.derivedFromPlaced

/-- Art. 2(b), last sentence: supplying products derived from timber already placed on the market
is not placing on the market. -/
theorem derived_not_placing (s : Supply) (h : s.derivedFromPlaced = true) :
    s.isPlacing = false := by
  simp [Supply.isPlacing, h]

/-- Art. 2(c) and (d): the role of a person in a transaction. -/
inductive Role where
  /-- Art. 2(c): places timber or timber products on the market. -/
  | operator
  /-- Art. 2(d): sells or buys, commercially, timber already placed on the market. -/
  | trader
  /-- Neither (e.g. a consumer). -/
  | neither
  deriving DecidableEq, Repr

/-- Art. 2(c) and (d): the role of a person who makes a supply `s` (or buys, if `buys`), in the
course of a commercial activity or not. -/
def roleOf (s : Supply) (commercialActivity : Bool) : Role :=
  if s.isPlacing then .operator
  else if commercialActivity && !s.firstOnInternalMarket then .trader
  else .neither

/-- C-370/23 (operative part), on Art. 2(a) to (c): a person who authorises another to harvest
wood in the rough or fuel wood on its direction or under its supervision is an operator placing
timber on the market where, under national law, the harvester does not become owner by felling
and the person, still owner, transfers ownership to the harvester after harvesting. The ruling
states a sufficient condition; other cases return `false` (not decided). -/
def c370Operator (harvesterOwnerOnFelling transfersAfterHarvest : Bool) : Bool :=
  !harvesterOwnerOnFelling && transfersAfterHarvest

/-! ## Legality of harvest: Art. 2(e) to (h) and Art. 3 -/

/-- Art. 2(h): the matters covered by the "applicable legislation" of the country of harvest,
plus `unrelated` for any other legislation. -/
inductive Matter where
  /-- Rights to harvest timber within legally gazetted boundaries. -/
  | harvestRights
  /-- Payments for harvest rights and timber, including duties on harvesting. -/
  | payments
  /-- Timber harvesting, including environmental and forest legislation directly related. -/
  | harvesting
  /-- Third parties' legal rights concerning use and tenure affected by harvesting. -/
  | thirdPartyRights
  /-- Trade and customs, in so far as the forest sector is concerned. -/
  | tradeAndCustoms
  /-- Any other legislation (not "applicable legislation"). -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 2(h): whether a matter belongs to the applicable legislation. -/
def Matter.applicable : Matter → Bool
  | .unrelated => false
  | _ => true

/-- Art. 3, first paragraph: the FLEGT conditions (product in Annexes II or III to Regulation (EC)
No 2173/2005, originating in a partner country of its Annex I, complying with it). -/
structure Flegt where
  /-- Product listed in Annex II or III to Regulation (EC) No 2173/2005. -/
  listedProduct : Bool := false
  /-- Originates in a partner country listed in Annex I to that Regulation. -/
  partnerCountry : Bool := false
  /-- Complies with that Regulation and its implementing provisions. -/
  complies : Bool := false
  deriving Repr

/-- Art. 3, first paragraph: all three FLEGT conditions are met. -/
def Flegt.deemsLegal (f : Flegt) : Bool := f.listedProduct && f.partnerCountry && f.complies

/-- Arts. 2(e) to (h) and 3: the harvest of the timber concerned. -/
structure Harvest where
  /-- Art. 2(g): the legislation of the country of harvest that the harvest contravened. -/
  breaches : List Matter := []
  /-- Art. 3, first paragraph: FLEGT status. -/
  flegt : Flegt := {}
  /-- Art. 3, second paragraph: the Annex of Regulation (EC) No 338/97 listing the species. -/
  citesAnnex : Option EuLaw.Environment.WildlifeTrade.Annex := none
  /-- Art. 3, second paragraph: the timber complies with Regulation (EC) No 338/97. -/
  citesComplies : Bool := false
  deriving Repr

/-- Art. 3, second paragraph: CITES timber of Annex A, B or C complying with Regulation (EC)
No 338/97. -/
def Harvest.citesDeemsLegal (h : Harvest) : Bool :=
  h.citesComplies &&
    match h.citesAnnex with
    | some .A | some .B | some .C => true
    | _ => false

/-- Art. 3: the timber is considered legally harvested. -/
def Harvest.deemedLegal (h : Harvest) : Bool := h.flegt.deemsLegal || h.citesDeemsLegal

/-- Art. 2(g) with Art. 3: illegally harvested, that is in contravention of applicable legislation
and not considered legally harvested under Art. 3. -/
def Harvest.illegal (h : Harvest) : Bool :=
  h.breaches.any Matter.applicable && !h.deemedLegal

/-- Art. 3, second paragraph: Annex D of Regulation (EC) No 338/97 gives no presumption. -/
theorem citesAnnexD_no_presumption (h : Harvest) (hD : h.citesAnnex = some .D) :
    h.citesDeemsLegal = false := by
  simp [Harvest.citesDeemsLegal, hD]

/-- Art. 3: deemed-legal timber is never illegally harvested. -/
theorem deemedLegal_not_illegal (h : Harvest) (hd : h.deemedLegal = true) : h.illegal = false := by
  simp [Harvest.illegal, hd]

/-- Art. 2(h) (counterexample): contravening legislation outside the five matters does not make
timber illegally harvested. -/
theorem unrelated_breach_not_illegal :
    ({ breaches := [.unrelated] } : Harvest).illegal = false := by
  decide

/-- Art. 2(g): adding a breach can only make timber illegal (monotonicity). -/
theorem illegal_mono (h : Harvest) (m : Matter) (hi : h.illegal = true) :
    ({ h with breaches := m :: h.breaches }).illegal = true := by
  simp only [Harvest.illegal, Harvest.deemedLegal, Harvest.citesDeemsLegal, Bool.and_eq_true,
    List.any_cons, Bool.or_eq_true] at hi ⊢
  exact ⟨Or.inr hi.1, hi.2⟩

/-! ## Due diligence: Arts. 4(2), 4(3) and 6 -/

/-- Art. 6(1)(a): the information to which the DDS gives access. -/
structure Information where
  /-- Description: trade name, type of product and common name of the tree species. -/
  description : Bool
  /-- Full scientific name, where applicable. -/
  scientificName : Bool := true
  /-- Country of harvest. -/
  countryOfHarvest : Bool
  /-- Sub-national region and concession of harvest, where applicable. -/
  regionAndConcession : Bool := true
  /-- Quantity (volume, weight or number of units). -/
  quantity : Bool
  /-- Name and address of the supplier to the operator. -/
  supplier : Bool
  /-- Name and address of the trader supplied. -/
  traderSupplied : Bool
  /-- Documents or other information indicating compliance with the applicable legislation. -/
  complianceDocuments : Bool
  deriving Repr

/-- Art. 6(1)(a): every item of information is accessible (items "where applicable" default to
`true` when not applicable). -/
def Information.complete (i : Information) : Bool :=
  i.description && i.scientificName && i.countryOfHarvest && i.regionAndConcession &&
    i.quantity && i.supplier && i.traderSupplied && i.complianceDocuments

/-- Art. 6(1)(b), second subparagraph: the risk assessment criteria. -/
inductive Criterion where
  /-- Assurance of compliance, which may include certification or third-party verification. -/
  | assurance
  /-- Prevalence of illegal harvesting of specific tree species. -/
  | speciesPrevalence
  /-- Prevalence of illegal harvesting or practices in the country or region, including armed
  conflict. -/
  | countryPrevalence
  /-- UN Security Council or Council sanctions on timber imports or exports. -/
  | sanctions
  /-- Complexity of the supply chain. -/
  | supplyChainComplexity
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): all five criteria. -/
def allCriteria : List Criterion :=
  [.assurance, .speciesPrevalence, .countryPrevalence, .sanctions, .supplyChainComplexity]

/-- Art. 6(1)(b) and (c): the outcome of the risk assessment. -/
inductive Risk where
  /-- Negligible risk: no mitigation needed. -/
  | negligible
  /-- Non-negligible risk: mitigation needed. -/
  | nonNegligible
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3), with C-117/24: where the DDS the operator relies on comes from. -/
inductive DDSSource where
  /-- Established by the operator itself. -/
  | own
  /-- Established by a recognised monitoring organisation that granted the operator itself the
  right to use it (Art. 8(1)(a)). -/
  | monitoringOrganisation
  /-- Established, maintained and evaluated by a third party that is not a monitoring
  organisation, such as the parent company (C-117/24). -/
  | thirdParty
  /-- Established by a monitoring organisation but used by a third party such as the parent
  company, the operator only having access (C-117/24). -/
  | monitoringOrganisationViaThirdParty
  deriving DecidableEq, Repr

/-- Arts. 4(2), 4(3) and 6(1): the due diligence of an operator for one placing. -/
structure DueDiligence where
  /-- Origin of the DDS. -/
  source : DDSSource
  /-- The operator itself applies the DDS to its own placing (active conduct, C-117/24
  paragraph 26), rather than merely having access to it. -/
  appliedByOperator : Bool
  /-- Art. 6(1)(a): information accessible. -/
  info : Information
  /-- Art. 6(1)(b): the criteria taken into account. -/
  criteria : List Criterion
  /-- Art. 6(1)(b): outcome of the risk assessment. -/
  risk : Risk
  /-- Art. 6(1)(c): adequate and proportionate risk mitigation measures were applied. -/
  mitigationAdequate : Bool := false
  /-- Art. 4(3): the operator itself maintains and regularly evaluates the DDS. -/
  maintainedByOperator : Bool := false
  deriving Repr

/-- Art. 6(1)(b): every criterion of the list was taken into account. -/
def DueDiligence.riskAssessmentComplete (d : DueDiligence) : Bool :=
  allCriteria.all (fun c => d.criteria.contains c)

/-- Art. 6(1)(c): mitigation is required except where the risk is negligible. -/
def DueDiligence.mitigationOk (d : DueDiligence) : Bool :=
  d.risk == .negligible || d.mitigationAdequate

/-- Art. 4(2) with C-117/24: the source allows the operator to "use" a DDS (own system or a
monitoring organisation system granted to it; mere access to a third party's system does not). -/
def DDSSource.usable : DDSSource → Bool
  | .own | .monitoringOrganisation => true
  | _ => false

/-- Art. 4(2) and Art. 6(1): the operator exercised due diligence for the placing. -/
def DueDiligence.art4_2 (d : DueDiligence) : Bool :=
  d.source.usable && d.appliedByOperator && d.info.complete && d.riskAssessmentComplete &&
    d.mitigationOk

/-- Art. 4(3), first sentence: the operator maintains and regularly evaluates its DDS, except
where it uses the DDS of a monitoring organisation. -/
def DueDiligence.art4_3 (d : DueDiligence) : Bool :=
  d.source == .monitoringOrganisation || d.maintainedByOperator

/-- Arts. 4(2), 4(3) and 6(1): both due diligence duties are met. -/
def DueDiligence.compliant (d : DueDiligence) : Bool := d.art4_2 && d.art4_3

/-- C-117/24 (operative part): mere access to a DDS established, maintained and evaluated by the
parent, or established by a monitoring organisation and used by the parent, does not satisfy
Arts. 4(2), 4(3) and 6(1). -/
theorem c117_mere_access (d : DueDiligence)
    (h : d.source = .thirdParty ∨ d.source = .monitoringOrganisationViaThirdParty) :
    d.compliant = false := by
  rcases h with h | h <;> simp [DueDiligence.compliant, DueDiligence.art4_2, DDSSource.usable, h]

/-- Art. 4(3): with a monitoring organisation's DDS, the operator need not maintain it itself. -/
theorem mo_relieves_maintenance (d : DueDiligence) (h : d.source = .monitoringOrganisation) :
    d.art4_3 = true := by
  simp [DueDiligence.art4_3, h]

/-- Art. 6(1)(c): a non-negligible risk without adequate mitigation breaks due diligence. -/
theorem unmitigated_risk (d : DueDiligence) (h1 : d.risk = .nonNegligible)
    (h2 : d.mitigationAdequate = false) : d.art4_2 = false := by
  simp [DueDiligence.art4_2, DueDiligence.mitigationOk, h1, h2]

/-! ## Operator obligations: Art. 4 -/

/-- Art. 4: a placing on the market by an operator. -/
structure Placing where
  /-- The product (Art. 2(a)). -/
  product : Product
  /-- The supply (Art. 2(b)). -/
  supply : Supply
  /-- The harvest (Arts. 2(f) to (h), 3). -/
  harvest : Harvest
  /-- The operator's due diligence (Arts. 4(2), 4(3), 6). -/
  dd : DueDiligence
  /-- Production date (Art. 37(2) of Regulation (EU) 2023/1115). -/
  produced : Date
  /-- Date of placing on the market. -/
  date : Date
  deriving Repr

/-- Art. 4 with Art. 21 and Art. 37 of Regulation (EU) 2023/1115: the Regulation governs the
placing. -/
def Placing.governed (p : Placing) : Bool :=
  p.product.inScope && p.supply.isPlacing && eutrApplies p.produced p.date

/-- Art. 4(1) to (3): the operator obligation infringed. -/
inductive Infringement where
  /-- Art. 4(1): placing illegally harvested timber. -/
  | art4_1
  /-- Art. 4(2) with Art. 6(1): no due diligence. -/
  | art4_2
  /-- Art. 4(3): DDS not maintained and regularly evaluated. -/
  | art4_3
  deriving DecidableEq, Repr

/-- Art. 4: the infringements committed by a placing. -/
def Placing.infringements (p : Placing) : List Infringement :=
  if p.governed then
    (if p.harvest.illegal then [.art4_1] else []) ++
    (if p.dd.art4_2 then [] else [.art4_2]) ++
    (if p.dd.art4_3 then [] else [.art4_3])
  else []

/-- Art. 4: nothing outside the scope or the time of application is an infringement. -/
theorem not_governed_no_infringement (p : Placing) (h : p.governed = false) :
    p.infringements = [] := by
  simp [Placing.infringements, h]

/-- Art. 4(1) and Art. 3: timber deemed legal never infringes the prohibition. -/
theorem deemedLegal_no_art4_1 (p : Placing) (h : p.harvest.deemedLegal = true) :
    Infringement.art4_1 ∉ p.infringements := by
  have hi := deemedLegal_not_illegal p.harvest h
  unfold Placing.infringements
  split
  · simp [hi]
  · simp

/-! ## Traders: Art. 5 -/

/-- Art. 5: what a trader can identify for a transaction. -/
structure TraderRecord where
  /-- Art. 5(a): the operator or trader who supplied it is identified. -/
  supplierIdentified : Bool
  /-- Art. 5(b): the trader sold the goods to other traders. -/
  soldToTraders : Bool
  /-- Art. 5(b): those traders are identified. -/
  buyersIdentified : Bool
  deriving Repr

/-- Art. 5, first paragraph: traceability (the buyers only "where applicable", i.e. if sold to
traders). -/
def TraderRecord.traceable (r : TraderRecord) : Bool :=
  r.supplierIdentified && (!r.soldToTraders || r.buyersIdentified)

/-- Arts. 5 and 11(1): retention period in months ("at least five years"). -/
def retentionMonths : Nat := 60

/-- Arts. 5 and 11(1): earliest date on which information kept from `start` may be discarded
(assumption: the five years run from the supply or check). -/
def retentionEnd (start : Date) : Date := start.addMonths retentionMonths

/-- Arts. 5 and 11(1): the information must still be kept on `now`. -/
def mustKeep (start now : Date) : Bool := decide (now < retentionEnd start)

/-- Arts. 5 and 11(1): the retention end is never before the start. -/
theorem start_le_retentionEnd (start : Date) (h : start.Valid) : start ≤ retentionEnd start :=
  Date.toDays_le_addMonths h retentionMonths

/-- Art. 5: a trader that sells only to consumers need identify only its supplier. -/
theorem consumer_sales_supplier_only (r : TraderRecord) (h : r.soldToTraders = false) :
    r.traceable = r.supplierIdentified := by
  simp [TraderRecord.traceable, h]

/-! ## Monitoring organisations: Arts. 8 and 9 -/

/-- Art. 8(2): an applicant for recognition as monitoring organisation. -/
structure MOApplicant where
  /-- Art. 8(2)(a): legal personality and legal establishment in the Union. -/
  legalPersonInUnion : Bool
  /-- Art. 8(2)(b): appropriate expertise and capacity for the functions of Art. 8(1). -/
  expertiseAndCapacity : Bool
  /-- Art. 8(2)(c): absence of any conflict of interest ensured. -/
  noConflictOfInterest : Bool
  deriving Repr

/-- Art. 8(2): the three requirements are met. -/
def MOApplicant.eligible (a : MOApplicant) : Bool :=
  a.legalPersonInUnion && a.expertiseAndCapacity && a.noConflictOfInterest

/-- Art. 8(1): the three functions of a monitoring organisation. -/
structure MOFunctions where
  /-- Art. 8(1)(a): maintains and regularly evaluates a DDS and grants operators the right to use
  it. -/
  maintainsDDS : Bool
  /-- Art. 8(1)(b): verifies the proper use of its DDS by operators. -/
  verifiesUse : Bool
  /-- Art. 8(1)(c): takes appropriate action on failures, notifying competent authorities of
  significant or repeated failure. -/
  actsOnFailure : Bool
  deriving Repr

/-- Art. 8(1): all three functions are fulfilled. -/
def MOFunctions.fulfilled (f : MOFunctions) : Bool :=
  f.maintainsDDS && f.verifiesUse && f.actsOnFailure

/-- Art. 8(3): the Commission recognises an eligible applicant after consulting the Member
States concerned. -/
def recognise (a : MOApplicant) (memberStatesConsulted : Bool) : Bool :=
  a.eligible && memberStatesConsulted

/-- Art. 8(6): recognition is withdrawn when the organisation no longer fulfils the functions of
8(1) or the requirements of 8(2) (after informing the Member States concerned). -/
def withdraw (a : MOApplicant) (f : MOFunctions) : Bool := !a.eligible || !f.fulfilled

/-- Art. 8(1)(c): a monitoring organisation notifies competent authorities only of significant or
repeated failures by an operator. -/
def notifyAuthorities (significant repeated : Bool) : Bool := significant || repeated

/-- Art. 8(4): a competent authority checks a monitoring organisation at regular intervals and
may also check it on relevant information (substantiated third-party concerns or shortcomings
detected at operators). -/
def moCheckGrounds (regularIntervalDue relevantInformation : Bool) : Bool :=
  regularIntervalDue || relevantInformation

/-- Arts. 8(3) and 8(6): a recognised organisation that still meets the requirements and fulfils
its functions is not withdrawn. -/
theorem recognised_not_withdrawn (a : MOApplicant) (f : MOFunctions)
    (h1 : recognise a true = true) (h2 : f.fulfilled = true) : withdraw a f = false := by
  simp only [recognise, Bool.and_true] at h1
  simp [withdraw, h1, h2]

/-! ## Checks on operators: Arts. 10 and 11 -/

/-- Art. 10(2): grounds for a check on an operator. -/
inductive CheckGround where
  /-- Under the periodically reviewed risk-based plan. -/
  | plan
  /-- On relevant information, including substantiated concerns from third parties. -/
  | substantiatedConcern
  deriving DecidableEq, Repr

/-- Art. 10(3): what checks may include. -/
inductive CheckKind where
  /-- Art. 10(3)(a): examination of the DDS, including risk assessment and mitigation. -/
  | ddsExamination
  /-- Art. 10(3)(b): examination of documentation and records. -/
  | records
  /-- Art. 10(3)(c): spot checks, including field audits. -/
  | spotCheck
  deriving DecidableEq, Repr

/-- Art. 10(5): measures following shortcomings detected in a check. -/
inductive Measure where
  /-- Notice of remedial actions. -/
  | remedialNotice
  /-- Interim measure: seizure of timber and timber products. -/
  | seizure
  /-- Interim measure: prohibition of marketing. -/
  | marketingBan
  deriving DecidableEq, Repr

/-- Art. 10(5): measures available after a check, by whether shortcomings were detected and
whether their nature justifies immediate interim measures. -/
def availableMeasures (shortcomings interimJustified : Bool) : List Measure :=
  if !shortcomings then []
  else if interimJustified then [.remedialNotice, .seizure, .marketingBan]
  else [.remedialNotice]

/-- Art. 10(5): no measures without detected shortcomings. -/
theorem no_shortcomings_no_measures (i : Bool) : availableMeasures false i = [] := rfl

/-- Art. 10(1) and (5): the infringements a check verifies are those of Arts. 4 and 6, and a
detected infringement allows at least a remedial notice. -/
theorem shortcoming_allows_notice (i : Bool) :
    Measure.remedialNotice ∈ availableMeasures true i := by
  cases i <;> simp [availableMeasures]

/-! ## Penalties: Art. 19 -/

/-- Art. 19(2): the penalties the Member States' rules may include. -/
inductive Penalty where
  /-- Art. 19(2)(a): fines. -/
  | fine (cents : Nat)
  /-- Art. 19(2)(b): seizure of the timber and timber products concerned. -/
  | seizure
  /-- Art. 19(2)(c): immediate suspension of authorisation to trade. -/
  | suspension
  deriving DecidableEq, Repr

/-- Art. 19(2)(a) (reading): a fine for a serious infringement deprives the offender of the
economic benefit derived from it (amounts in cents). -/
def deprivesBenefit (fineCents benefitCents : Nat) : Bool := benefitCents ≤ fineCents

/-- Art. 19(2)(a) (reading): fines for successive repeated serious infringements are gradually
increasing (non-decreasing list). -/
def escalating : List Nat → Bool
  | a :: b :: rest => a ≤ b && escalating (b :: rest)
  | _ => true

/-- Art. 19(2)(a): a fine that deprives the benefit still does so when raised (monotonicity). -/
theorem deprivesBenefit_mono {f g b : Nat} (h : deprivesBenefit f b = true) (hfg : f ≤ g) :
    deprivesBenefit g b = true := by
  simp only [deprivesBenefit, decide_eq_true_eq] at h ⊢
  omega

/-! ## Delegation, committee and reporting: Arts. 15, 17, 18 and 20 -/

/-- Art. 15(1): the delegation runs for periods of seven years from 2 December 2010. -/
def delegationPeriodYears : Nat := 7

/-- Art. 15(1): end of the `n`-th delegation period (n = 0 for the first), tacitly extended
unless revoked under Art. 16. -/
def delegationEnd (n : Nat) : Date :=
  entryIntoForce.addMonths (12 * delegationPeriodYears * (n + 1))

/-- Art. 15(1): report on the delegated powers due three months before the end of the three-year
period after the date of application (3 March 2016), so by 3 December 2015. -/
def delegationReportDeadline : Date := (applicationDate.addMonths 33)

/-- Art. 17(1): objection period in months, two plus two if extended. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 18(2): the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def councilPeriodMonths : Nat := 3

/-- Art. 20(1): deadline for the yearly information on calendar year `y`: 30 April of `y + 1`. -/
def annualInfoDeadline (y : Nat) : Date := ⟨y + 1, 4, 30⟩

/-- Art. 20(3): the `n`-th review (n = 0 for the first) is due by 3 December 2021 + 5n. -/
def reviewDeadline (n : Nat) : Date := ⟨2021 + 5 * n, 12, 3⟩

/-- Art. 20(3): the reviews fall every five years, the second one in 2026. -/
theorem reviewDeadline_year (n : Nat) :
    (reviewDeadline n).year + 5 = (reviewDeadline (n + 1)).year := by
  simp only [reviewDeadline]
  omega

/-- Art. 20(3): the first three reviews come in order. -/
theorem reviewDeadlines_in_order :
    reviewDeadline 0 < reviewDeadline 1 ∧ reviewDeadline 1 < reviewDeadline 2 := by decide

/-- Art. 21 with Arts. 6(2), 7(1) and 8(7): the deadlines fall between entry into force and the
date of application. -/
theorem deadlines_in_order :
    entryIntoForce < competentAuthorityDeadline ∧
      competentAuthorityDeadline < delegatedMODeadline ∧
      delegatedMODeadline < implementingRulesDeadline ∧
      implementingRulesDeadline < applicationDate := by decide

/-- Non-vacuity witness for Art. 4: a fully compliant placing of sawn oak with an own DDS. -/
def witness : Placing where
  product := { cn := 44079190 }
  supply := { firstOnInternalMarket := true, commercial := true }
  harvest := {}
  dd := { source := .own, appliedByOperator := true,
          info := { description := true, countryOfHarvest := true, quantity := true,
                    supplier := true, traderSupplied := true, complianceDocuments := true },
          criteria := allCriteria, risk := .negligible, maintainedByOperator := true }
  produced := ⟨2024, 1, 10⟩
  date := ⟨2025, 3, 1⟩

/-- Art. 4: the witness is governed by the Regulation and infringes nothing. -/
theorem witness_ok : witness.governed = true ∧ witness.infringements = [] := by decide

end EuLaw.Environment.Timber
