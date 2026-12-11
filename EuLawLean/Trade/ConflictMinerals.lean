import EuLawLean.Customs.Nomenclature
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2017/821: supply chain due diligence for tin, tantalum, tungsten and gold

Regulation (EU) 2017/821 of the European Parliament and of the Council of 17 May 2017 laying
down supply chain due diligence obligations for Union importers of tin, tantalum and tungsten,
their ores, and gold originating from conflict-affected and high-risk areas (OJ L 130,
19.5.2017, p. 1), <https://eur-lex.europa.eu/eli/reg/2017/821/oj>.

Version used: consolidated text `02017R0821-20201119`, which includes the only amending act
recorded by CELLAR, Commission Delegated Regulation (EU) 2020/1588 of 25 June 2020 (M1, OJ L 360,
30.10.2020, p. 1), which inserted the thresholds of five Annex I lines. No later amending act is
recorded. No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(2) and Annex I: the scope is the list of minerals (Part A, 5 lines) and metals (Part B,
  18 lines) by CN code, with a TARIC subdivision for the five lines inserted by 2020/1588.
* Art. 1(3): the Regulation does not apply to Union importers whose annual import volume of each
  mineral or metal concerned is below the Annex I threshold; the thresholds ensure that no less
  than 95 % of the Union imports per CN code are covered.
* Annex I thresholds (kg), checked against the text: tin ores 5 000, tungsten ores 250 000,
  tantalum or niobium ores 100 000 (M1), gold ores 4 000 000 (M1), unrefined gold 100; tungsten
  oxides 100 000, tin oxides 3 600 (M1), tin chlorides 10 000, tungstates 100 000, tantalates 30
  (M1), tungsten carbides 10 000, tantalum carbides 770 (M1), refined gold 100, ferrotungsten
  25 000, unwrought tin 100 000, tin bars 1 400, other tin articles 2 100, tungsten powders 2 500,
  unwrought tungsten 500, tungsten wire 250, other tungsten 350, unwrought tantalum 2 500, other
  tantalum 150. The brief's "100 kg for gold" and "5 000 kg tin ores" are confirmed.
* Art. 1(4): delegated act on the missing thresholds if feasible by 1 April 2020, no later than
  1 July 2020; 2020/1588 is dated 25 June 2020. Art. 1(5): thresholds may be amended every three
  years after 1 January 2021.
* Art. 1(6): the Regulation does not apply to recycled metals, except Art. 7(4). Art. 1(7):
  stocks created in the current form on a verifiable date before 1 February 2013 are excluded.
  Art. 1(8): by-products (Art. 2(t)) are covered.
* Art. 2(a), (b), (l), (s), (t), (u): minerals, metals, Union importer, recycled metals,
  by-product, verifiable date.
* Art. 3(1): importers comply with the due diligence obligations and keep documentation,
  including audit results.
* Art. 4: management system: (a) supply chain policy, (b) OECD Annex II standards, (c) senior
  management responsibility (not for natural persons) and records kept at least five years,
  (d) policy in supplier contracts, (e) grievance mechanism (own, collaborative or external),
  (f) traceability for minerals, (g) for metals, the country-of-origin data being needed only
  when smelter audit records are not available, (h) by-products from the point of separation.
* Art. 5(1) to (3): risk management for minerals; the three responses of Art. 5(1)(b)(ii)
  (continue with mitigation, suspend temporarily, disengage after failed mitigation) and the
  consultation duty of Art. 5(2) when trade continues or is suspended. Art. 5(4) and (5): metals,
  on the basis of smelter audit reports, otherwise own risk management and own audit.
* Art. 6(1): independent third-party audit, with scope, objective, recommendations and the
  principles of independence, competence and accountability. Art. 6(2): importers of metals are
  exempt if they give substantive evidence that all smelters and refiners comply, deemed
  fulfilled when sourcing exclusively from smelters and refiners listed under Art. 9.
* Art. 7(1) to (3): disclosure to competent authorities, to immediate downstream purchasers and
  an annual public report. Art. 7(4): disclosure of the recycled-sources conclusion.
* Art. 8: recognition of due diligence schemes by implementing act; withdrawal under Art. 8(7).
* Art. 9 and Annex II: list of global responsible smelters and refiners, with the indicator of
  sourcing from conflict-affected and high-risk areas; removal under Art. 9(4).
* Art. 10(1): competent authorities notified by 9 December 2017.
* Art. 11: ex-post checks, risk-based or on relevant information (substantiated concerns), with
  the content of Art. 11(3); on-the-spot inspections "should" be included (not mandatory).
* Art. 12: records of checks and notices of remedial action kept at least five years.
* Art. 16(3): an infringement leads to a notice of remedial action; the Regulation provides no
  penalty itself (Art. 17(3) asks the Commission to assess one).
* Art. 17(1): Member State reports by 30 June each year; Art. 17(2): review by 1 January 2023
  and every three years thereafter.
* Art. 18: the threshold is the highest annual import volume per importer and CN code that
  still covers no less than 95 % of the total imports for that code.
* Art. 19(2): delegation for five years from 8 June 2017, report nine months before the end,
  tacit extension only for Art. 1(5) and Art. 8(2); Art. 19(6): objection period of two months,
  extendable by two.
* Art. 20: entry into force on the twentieth day after publication (19 May 2017), so 8 June
  2017; application from 9 July 2017, except the provisions listed in Art. 20(3) (Art. 1(5),
  3(1) and (2), 4 to 7, 8(6) and (7), 10(3), 11(1) to (4), 12, 13, 16(3), 17), which apply from
  1 January 2021. Correction to the brief: only those provisions apply from 1 January 2021; the
  rest of the Regulation (scope, Arts. 8 and 9 on schemes and the list) applies from 9 July 2017.

## Assumptions

* Annex I lines are matched on the declared ten-digit TARIC code with the `Nomenclature`
  encoding; codes are taken as written in the Annex (CN as in 2017 and 2020); later CN editions
  are not checked against them.
* Gold (ex 7108): the Part A line requires a concentration below 99,5 % and no refining, the
  Part B line 99,5 % or more and refining. Gold below 99,5 % that has passed the refining stage,
  or 99,5 % or more that has not, matches neither line (the conditions are read cumulatively, as
  written).
* "Annual import volume of each of the minerals or metals concerned" is read per Annex I line
  and per calendar year of the release for free circulation; the two gold lines are not added
  together (footnote (*1) concerns the amendment of the threshold only). A volume equal to the
  threshold is not "below" it, so the importer is covered. Volumes are in grams.
* The Union importer (Art. 2(l)) is the person on whose behalf the declaration is made where
  there is one (data elements 3/15 and 3/16), otherwise the declarant. Only declarations for
  release for free circulation count.
* Recycled metals and excluded stocks do not count towards the annual volume.
* Qualitative duties (policy, OECD consistency, risk assessment, audit quality) are Boolean
  inputs. Where no risk is identified, no Art. 5(1)(b) response is required. For Art. 5(5),
  "in cases where they are not natural persons" is read as governing only the report to senior
  management; every importer of metals implements a response strategy (as for minerals under
  Art. 5(1)(b)).
* Art. 6(2): "sourcing exclusively from listed smelters" requires at least one smelter in the
  supply chain (an empty chain proves nothing). Substantive evidence other than the listing
  ("including third-party audit reports") exempts only where smelter audit reports are
  available; without them Art. 5(4) last sentence requires the importer's own audit.
* Art. 18: the per-importer volumes are taken as given; how the Member State data "for the
  previous two years" are combined into one volume per importer is not modelled.
* Arts. 4 to 7 bind an importer for an Annex I line and calendar year only from 2021 and when it
  is not below the threshold; an importer concluding that its metals derive only from recycled or
  scrap sources is checked under Art. 7(4) only.
* Art. 19(6): the objection period is computed with Regulation 1182/71 (Art. 3(2)(c) and 3(4)),
  given a list of holidays.
* Art. 8(7): withdrawal requires that the scheme owner failed or refused remedial action and
  that the failure compromises compliance or explains repeated non-compliance.
* "Every three years after 1 January 2021" (Art. 1(5)) is read as windows opening on 1 January
  2024, 2027, ...; five years and "at least five years" are counted with `addMonths 60`.
-/

namespace EuLaw.Trade.ConflictMinerals

open EuLaw.Time
open EuLaw.Customs
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Helpers -/

/-- Helper for Art. 1(3) and Art. 18: sum of a list of volumes. -/
def sumNat : List Nat → Nat
  | [] => 0
  | a :: l => a + sumNat l

/-- Helper for Art. 1(3): the sum of a concatenation. -/
theorem sumNat_append (a b : List Nat) : sumNat (a ++ b) = sumNat a + sumNat b := by
  induction a with
  | nil => simp [sumNat]
  | cons x l ih => simp [sumNat, ih]; omega

/-- Helper for Art. 18: the maximum of a list, 0 for the empty list. -/
def maxNat (l : List Nat) : Nat := l.foldr max 0

/-- Helper for Art. 18: the maximum is 0 or an element. -/
theorem maxNat_zero_or_mem (l : List Nat) : maxNat l = 0 ∨ maxNat l ∈ l := by
  induction l with
  | nil => simp [maxNat]
  | cons a l ih =>
    simp only [maxNat, List.foldr_cons, List.mem_cons] at *
    rcases Nat.le_total a (List.foldr max 0 l) with h | h
    · rw [Nat.max_eq_right h]
      rcases ih with h0 | hm
      · exact Or.inl h0
      · exact Or.inr (Or.inr hm)
    · rw [Nat.max_eq_left h]
      exact Or.inr (Or.inl rfl)

/-- Helper for Art. 18: every element is at most the maximum. -/
theorem le_maxNat {l : List Nat} {a : Nat} (h : a ∈ l) : a ≤ maxNat l := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    simp only [maxNat, List.foldr_cons, List.mem_cons] at *
    rcases h with rfl | hm
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hm) (Nat.le_max_right _ _)

/-! ## Annex I: minerals and metals in scope (Art. 1(2), Art. 2(a) and (b)) -/

/-- Art. 2(a) and (b): Part A of Annex I lists minerals, Part B lists metals. -/
inductive Part where
  | minerals
  | metals
  deriving DecidableEq, Repr

/-- Art. 1(1): the four elements covered. -/
inductive Element where
  | tin
  | tantalum
  | tungsten
  | gold
  deriving DecidableEq, Repr

/-- Annex I: how a line identifies goods by their code: a whole heading (`8001`, `ex 71 08`),
    an HS subheading (`8007 00`), a CN code, or a CN code with a TARIC subdivision (M1). -/
inductive CodeMatch where
  | heading (h : Nat)
  | hs6 (s : Nat)
  | cn8 (c : Nat)
  | taric (c t : Nat)
  deriving DecidableEq, Repr

/-- Annex I: whether a ten-digit TARIC code falls under a line's code. -/
def CodeMatch.matches : CodeMatch → Nat → Bool
  | .heading h, t => Nomenclature.heading (Nomenclature.taricCN t) == h
  | .hs6 s, t => Nomenclature.hs6 (Nomenclature.taricCN t) == s
  | .cn8 c, t => Nomenclature.taricCN t == c
  | .taric c s, t => t == Nomenclature.taric c s

/-- Annex I, the two `ex 71 08` gold lines: the extra condition on the goods. -/
inductive GoldCondition where
  | none
  /-- Part A: concentration lower than 99,5 %, not passed the refining stage. -/
  | unrefinedBelow995
  /-- Part B: concentration of 99,5 % or higher, passed the refining stage. -/
  | refined995OrMore
  deriving DecidableEq, Repr

/-- Annex I: the goods declared, with the attributes the gold lines use. Concentration is in
    basis points of a percent (9950 = 99,5 %). -/
structure Goods where
  taricCode : Nat
  goldConcentrationBp : Nat := 0
  refined : Bool := false
  deriving DecidableEq, Repr

/-- Annex I: whether the goods meet the gold condition of a line. -/
def GoldCondition.holds : GoldCondition → Goods → Bool
  | .none, _ => true
  | .unrefinedBelow995, g => decide (g.goldConcentrationBp < 9950) && !g.refined
  | .refined995OrMore, g => decide (9950 ≤ g.goldConcentrationBp) && g.refined

/-- Annex I: one line of the list, with its volume threshold in kilograms. -/
structure Line where
  description : String
  part : Part
  element : Element
  code : CodeMatch
  gold : GoldCondition := .none
  thresholdKg : Nat
  deriving DecidableEq, Repr

/-- Annex I: whether goods fall under a line. -/
def Line.matches (l : Line) (g : Goods) : Bool := l.code.matches g.taricCode && l.gold.holds g

/-- Annex I, Part A: minerals (thresholds of the tantalum and gold ore lines inserted by
    Delegated Regulation 2020/1588). -/
def partA : List Line :=
  [ ⟨"Tin ores and concentrates", .minerals, .tin, .cn8 (Nomenclature.cn 2609 0 0), .none, 5000⟩,
    ⟨"Tungsten ores and concentrates", .minerals, .tungsten, .cn8 (Nomenclature.cn 2611 0 0), .none,
      250000⟩,
    ⟨"Tantalum or niobium ores and concentrates", .minerals, .tantalum,
      .taric (Nomenclature.cn 2615 90 0) 10, .none, 100000⟩,
    ⟨"Gold ores and concentrates", .minerals, .gold, .taric (Nomenclature.cn 2616 90 0) 10, .none,
      4000000⟩,
    ⟨"Gold, below 99,5 %, not refined", .minerals, .gold, .heading 7108, .unrefinedBelow995,
      100⟩ ]

/-- Annex I, Part B: metals (thresholds of tin oxides, tantalates and tantalum carbides inserted
    by Delegated Regulation 2020/1588). -/
def partB : List Line :=
  [ ⟨"Tungsten oxides and hydroxides", .metals, .tungsten, .cn8 (Nomenclature.cn 2825 90 40), .none,
      100000⟩,
    ⟨"Tin oxides and hydroxides", .metals, .tin, .taric (Nomenclature.cn 2825 90 85) 10, .none,
      3600⟩,
    ⟨"Tin chlorides", .metals, .tin, .cn8 (Nomenclature.cn 2827 39 10), .none, 10000⟩,
    ⟨"Tungstates", .metals, .tungsten, .cn8 (Nomenclature.cn 2841 80 0), .none, 100000⟩,
    ⟨"Tantalates", .metals, .tantalum, .taric (Nomenclature.cn 2841 90 85) 30, .none, 30⟩,
    ⟨"Carbides of tungsten", .metals, .tungsten, .cn8 (Nomenclature.cn 2849 90 30), .none, 10000⟩,
    ⟨"Carbides of tantalum", .metals, .tantalum, .taric (Nomenclature.cn 2849 90 50) 10, .none,
      770⟩,
    ⟨"Gold, 99,5 % or higher, refined", .metals, .gold, .heading 7108, .refined995OrMore, 100⟩,
    ⟨"Ferrotungsten and ferro-silico-tungsten", .metals, .tungsten,
      .cn8 (Nomenclature.cn 7202 80 0), .none, 25000⟩,
    ⟨"Tin, unwrought", .metals, .tin, .heading 8001, .none, 100000⟩,
    ⟨"Tin bars, rods, profiles and wires", .metals, .tin, .cn8 (Nomenclature.cn 8003 0 0), .none,
      1400⟩,
    ⟨"Tin, other articles", .metals, .tin, .hs6 800700, .none, 2100⟩,
    ⟨"Tungsten, powders", .metals, .tungsten, .cn8 (Nomenclature.cn 8101 10 0), .none, 2500⟩,
    ⟨"Tungsten, unwrought", .metals, .tungsten, .cn8 (Nomenclature.cn 8101 94 0), .none, 500⟩,
    ⟨"Tungsten wire", .metals, .tungsten, .cn8 (Nomenclature.cn 8101 96 0), .none, 250⟩,
    ⟨"Tungsten bars, rods, profiles, plates, sheets, strip, foil, other", .metals, .tungsten,
      .hs6 810199, .none, 350⟩,
    ⟨"Tantalum, unwrought; powders", .metals, .tantalum, .cn8 (Nomenclature.cn 8103 20 0), .none,
      2500⟩,
    ⟨"Tantalum bars, rods, profiles, wire, plates, sheets, strip, foil, other", .metals,
      .tantalum, .hs6 810390, .none, 150⟩ ]

/-- Art. 1(2) and Annex I: the whole list. -/
def annexI : List Line := partA ++ partB

/-- Art. 1(2): the Annex I line under which goods fall, if any. -/
def lineOf (g : Goods) : Option Line := annexI.find? (·.matches g)

/-- Art. 1(2): goods are within the material scope when an Annex I line covers them. -/
def inMaterialScope (g : Goods) : Bool := (lineOf g).isSome

/-- Annex I: every Part A line is a mineral line and every Part B line a metal line. -/
theorem parts_consistent :
    partA.all (·.part == .minerals) = true ∧ partB.all (·.part == .metals) = true := by decide

/-- Annex I (ex 71 08): gold at 99 % that has passed the refining stage matches neither gold
    line (counterexample to full coverage of heading 7108, see Assumptions). -/
theorem refined_gold_below_995_unlisted :
    lineOf ⟨Nomenclature.taric (Nomenclature.cn 7108 12 0) 0, 9900, true⟩ = none := by decide

/-- Annex I (ex 71 08): the gold boundary at 99,5 % separates the two lines. -/
theorem gold_boundary :
    ((lineOf ⟨Nomenclature.taric (Nomenclature.cn 7108 12 0) 0, 9949, false⟩).map (·.part) =
        some .minerals) ∧
    ((lineOf ⟨Nomenclature.taric (Nomenclature.cn 7108 12 0) 0, 9950, true⟩).map (·.part) =
        some .metals) := by decide

/-! ## Union importer, recycled metals, stocks and by-products (Art. 1(6) to (8), Art. 2) -/

/-- Art. 2(l): customs procedures; only release for free circulation (Art. 201 UCC) makes a
    Union importer. -/
inductive Procedure where
  | releaseForFreeCirculation
  | customsWarehousing
  | inwardProcessing
  | transit
  | temporaryAdmission
  deriving DecidableEq, Repr

/-- Art. 2(s) and (t): origin of the material. -/
inductive Origin where
  | primary
  /-- Art. 2(t): obtained from processing a mineral or metal outside the scope. -/
  | byProduct
  /-- Art. 2(s): reclaimed end-user or post-consumer products. -/
  | postConsumer
  /-- Art. 2(s): scrap processed metals created during product manufacturing. -/
  | manufacturingScrap
  | partiallyProcessed
  | unprocessed
  deriving DecidableEq, Repr

/-- Art. 2(s): recycled metals; partially processed, unprocessed minerals and by-products are
    not recycled metals. -/
def Origin.recycled : Origin → Bool
  | .postConsumer | .manufacturingScrap => true
  | _ => false

/-- Art. 2(s) last sentence and Art. 1(8): by-products are never recycled metals. -/
theorem byProduct_not_recycled : Origin.byProduct.recycled = false ∧
    Origin.partiallyProcessed.recycled = false ∧ Origin.unprocessed.recycled = false :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 2(u): how a date can be verified. -/
inductive DateEvidence where
  | physicalDateStamp
  | inventoryList
  | otherEvidence
  deriving DecidableEq, Repr

/-- Art. 1(7): the cut-off date for excluded stocks. -/
def stockCutOff : Date := ⟨2013, 2, 1⟩

/-- Art. 1(7) with Art. 2(u): a stock is excluded where it was created in its current form on a
    verifiable date prior to 1 February 2013. -/
def stockExcluded (created : Date) (ev : DateEvidence) : Bool :=
  ev != .otherEvidence && decide (created < stockCutOff)

/-- Art. 2(l): one customs declaration of goods. -/
structure Entry where
  declarant : Nat
  onBehalfOf : Option Nat := none
  procedure : Procedure := .releaseForFreeCirculation
  date : Date
  goods : Goods
  grams : Nat
  origin : Origin := .primary
  /-- Art. 1(7): creation date of a stock and its evidence, if claimed. -/
  stock : Option (Date × DateEvidence) := none
  deriving DecidableEq, Repr

/-- Art. 2(l): the Union importer of an entry (person on whose behalf, otherwise the declarant). -/
def Entry.importer (e : Entry) : Nat := e.onBehalfOf.getD e.declarant

/-- Art. 1(6) to (8), Art. 2(l): the entry counts for the Regulation: release for free
    circulation, not recycled metals, not an excluded stock. -/
def Entry.counts (e : Entry) : Bool :=
  e.procedure == .releaseForFreeCirculation && !e.origin.recycled &&
    (match e.stock with
     | some (d, ev) => !stockExcluded d ev
     | none => true)

/-- Art. 1(6): a recycled-metal entry never counts. -/
theorem recycled_not_counted (e : Entry) (h : e.origin.recycled = true) : e.counts = false := by
  simp [Entry.counts, h]

/-- Art. 1(8): by-products count like primary material. -/
theorem byProduct_counts (e : Entry) (h1 : e.procedure = .releaseForFreeCirculation)
    (h2 : e.origin = .byProduct) (h3 : e.stock = none) : e.counts = true := by
  simp [Entry.counts, h1, h2, h3, Origin.recycled]

/-! ## Volume thresholds (Art. 1(3), Annex I) -/

/-- Art. 1(3): whether an entry adds to the importer's volume of a line in a calendar year. -/
def counted (imp : Nat) (l : Line) (year : Nat) (e : Entry) : Bool :=
  e.importer == imp && e.date.year == year && e.counts && l.matches e.goods

/-- Art. 1(3): annual import volume (grams) of an importer for an Annex I line. -/
def annualVolume (entries : List Entry) (imp : Nat) (l : Line) (year : Nat) : Nat :=
  sumNat ((entries.filter (counted imp l year)).map (·.grams))

/-- Art. 1(3): the importer is subject to the obligations for that line when its annual volume
    is not below the threshold. -/
def subject (entries : List Entry) (imp : Nat) (l : Line) (year : Nat) : Bool :=
  decide (l.thresholdKg * 1000 ≤ annualVolume entries imp l year)

/-- Art. 1(3): exempt exactly when the volume is below the threshold. -/
theorem exempt_iff_below (entries : List Entry) (imp : Nat) (l : Line) (year : Nat) :
    subject entries imp l year = false ↔ annualVolume entries imp l year < l.thresholdKg * 1000 := by
  simp [subject]

/-- Art. 1(3): further imports never take an importer out of scope. -/
theorem volume_mono (a b : List Entry) (imp : Nat) (l : Line) (year : Nat) :
    annualVolume a imp l year ≤ annualVolume (a ++ b) imp l year := by
  simp only [annualVolume, List.filter_append, List.map_append, sumNat_append]
  omega

/-- Art. 1(3): monotonicity of being subject to the obligations. -/
theorem subject_mono (a b : List Entry) (imp : Nat) (l : Line) (year : Nat)
    (h : subject a imp l year = true) : subject (a ++ b) imp l year = true := by
  simp only [subject, decide_eq_true_eq] at *
  exact Nat.le_trans h (volume_mono a b imp l year)

/-! ## Application dates (Art. 20) and delegated acts (Arts. 1(4), 1(5), 19) -/

/-- Art. 20(1): publication in the Official Journal (OJ L 130, 19.5.2017). -/
def published : Date := ⟨2017, 5, 19⟩

/-- Art. 20(1): entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 20(1) and Art. 19(2): the Regulation entered into force on 8 June 2017. -/
theorem inForce_eq : inForce = ⟨2017, 6, 8⟩ := by decide

/-- Art. 20(2): general date of application. -/
def generalApplication : Date := ⟨2017, 7, 9⟩

/-- Art. 20(3): date of application of the importer obligations and checks. -/
def obligationsApplication : Date := ⟨2021, 1, 1⟩

/-- Art. 20: the provisions, grouped by date of application. -/
inductive Provision where
  | art1_5 | art3_1 | art3_2 | art4 | art5 | art6 | art7 | art8_6 | art8_7 | art10_3
  | art11_1to4 | art12 | art13 | art16_3 | art17
  /-- Art. 1(1) to (4), (6) to (8), 2, 3(3), 8(1) to (5) and (8), 9, 10(1) and (2), 11(5), 14,
      15, 16(1) and (2), 18, 19, 20. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 20(2) and (3): date from which a provision applies. -/
def appliesFrom : Provision → Date
  | .other => generalApplication
  | _ => obligationsApplication

/-- Art. 20(3): no importer obligation under Arts. 4 to 7 applied before 1 January 2021. -/
theorem obligations_not_before_2021 (d : Date) (h : d < obligationsApplication) :
    ¬ appliesFrom .art4 ≤ d ∧ ¬ appliesFrom .art7 ≤ d := by
  simp only [appliesFrom]
  constructor <;> intro h' <;> exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

/-- Art. 20: every provision applies after entry into force. -/
theorem inForce_le_appliesFrom (p : Provision) : inForce ≤ appliesFrom p := by
  cases p <;> decide

/-- Art. 1(4): latest date for the delegated act on the missing thresholds. -/
def art1_4Deadline : Date := ⟨2020, 7, 1⟩

/-- Art. 1(4): date "if feasible" for that delegated act. -/
def art1_4Feasible : Date := ⟨2020, 4, 1⟩

/-- Art. 1(4): adoption date of Delegated Regulation 2020/1588 (M1). -/
def m1Adopted : Date := ⟨2020, 6, 25⟩

/-- Art. 1(4): 2020/1588 met the 1 July 2020 deadline but not the 1 April 2020 target. -/
theorem m1_timely : m1Adopted ≤ art1_4Deadline ∧ art1_4Feasible < m1Adopted := by decide

/-- Art. 1(5): the n-th window (n ≥ 1) for amending the thresholds, every three years after
    1 January 2021. -/
def thresholdReview (n : Nat) : Date := ⟨2021 + 3 * n, 1, 1⟩

/-- Art. 19: the empowerments to adopt delegated acts. -/
inductive Empowerment where
  | art1_4
  | art1_5
  | art8_2
  deriving DecidableEq, Repr

/-- Art. 19(2): start of the delegation period. -/
def delegationStart : Date := ⟨2017, 6, 8⟩

/-- Art. 19(2): end of the first five-year period. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 19(2): the report is due nine months before the end of the five-year period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 19(2): only the delegations under Art. 1(5) and Art. 8(2) are tacitly extended. -/
def tacitlyExtended : Empowerment → Bool
  | .art1_4 => false
  | _ => true

/-- Art. 19(2): the dates of the first period. -/
theorem delegation_dates :
    delegationEnd = ⟨2022, 6, 8⟩ ∧ delegationReportDue = ⟨2021, 9, 8⟩ := by decide

/-- Art. 19(2): the delegation starts on the day of entry into force. -/
theorem delegation_starts_inForce : delegationStart = inForce := by decide

/-- Art. 19(6): last day of the objection period after notification (two months, extended by
    two at the initiative of Parliament or Council). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 19(6): the objection period ends on a working day (Reg. 1182/71 Art. 3(4)). -/
theorem objectionEnd_working (hol : List Date) (notified : Date) (extended : Bool) :
    Reg1182_71.isWorkingDay hol (objectionEnd hol notified extended) = true :=
  Reg1182_71.periodEnd_isWorking hol notified _

/-! ## Management system (Art. 4) -/

/-- Art. 4(e): how the grievance mechanism is provided. -/
inductive Grievance where
  | none
  | own
  | collaborative
  | externalExpert
  deriving DecidableEq, Repr

/-- Art. 4(f): chain of custody information for minerals. -/
structure MineralTrace where
  description : Bool
  supplier : Bool
  countryOfOrigin : Bool
  extractionDataAvailable : Bool
  extractionData : Bool
  /-- Art. 4(f)(v): origin in conflict-affected and high-risk areas or other risks found. -/
  riskFlag : Bool
  upstreamInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 4(f): the traceability system for minerals provides the required information. -/
def MineralTrace.ok (t : MineralTrace) : Bool :=
  t.description && t.supplier && t.countryOfOrigin &&
    (!t.extractionDataAvailable || t.extractionData) && (!t.riskFlag || t.upstreamInformation)

/-- Art. 4(g): chain of custody information for metals. -/
structure MetalTrace where
  description : Bool
  supplier : Bool
  smelters : Bool
  /-- Art. 4(g)(iv): smelter audit reports or recognised scheme evidence available. -/
  auditRecordsAvailable : Bool
  auditRecordsKept : Bool
  countriesOfOrigin : Bool
  riskFlag : Bool
  downstreamInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 4(g): the traceability system for metals; points (v) apply only where the records of
    point (iv) are not available. -/
def MetalTrace.ok (t : MetalTrace) : Bool :=
  t.description && t.supplier && t.smelters &&
    (if t.auditRecordsAvailable then t.auditRecordsKept
     else t.countriesOfOrigin && (!t.riskFlag || t.downstreamInformation))

/-- Art. 4: the management system of a Union importer. -/
structure Management where
  policyCommunicated : Bool
  policyOECDStandards : Bool
  seniorManagement : Bool
  /-- Art. 4(c): records of the systems kept from this date ... -/
  recordsFrom : Date
  /-- ... until this date. -/
  recordsUntil : Date
  policyInContracts : Bool
  grievance : Grievance
  deriving DecidableEq, Repr

/-- Art. 4(c) and Art. 12: records kept for at least five years. -/
def keptFiveYears (start stop : Date) : Bool := decide (start.addMonths 60 ≤ stop)

/-- Art. 4(a) to (e): the general management system duties (senior management only where the
    importer is not a natural person). -/
def Management.ok (naturalPerson : Bool) (m : Management) : Bool :=
  m.policyCommunicated && m.policyOECDStandards && (naturalPerson || m.seniorManagement) &&
    keptFiveYears m.recordsFrom m.recordsUntil && m.policyInContracts && m.grievance != .none

/-! ## Risk management (Art. 5) -/

/-- Art. 5(1)(b)(ii): the three risk management responses. -/
inductive Response where
  | continueWithMitigation
  | suspendWithMitigation
  | disengage
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3): risk management of an importer of minerals. -/
structure MineralRisk where
  assessed : Bool
  risksIdentified : Bool
  reportedToSeniorManagement : Bool
  response : Option Response
  mitigationFailed : Bool
  planImplementedAndMonitored : Bool
  changeOfCircumstances : Bool
  additionalAssessments : Bool
  stakeholdersConsulted : Bool
  strategyInPlan : Bool
  annexIIIIndicators : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1)(b)(ii) and Art. 5(2): a response is lawful: disengagement only after failed
    mitigation; continued or suspended trade only with consultation and an agreed strategy. -/
def Response.valid (r : Response) (mitigationFailed consulted agreed : Bool) : Bool :=
  match r with
  | .disengage => mitigationFailed
  | _ => consulted && agreed

/-- Art. 5(1)(b)(ii): disengagement requires failed attempts at mitigation. -/
theorem disengage_needs_failure (c a : Bool) : Response.disengage.valid false c a = false := rfl

/-- Art. 5(2): continued trade requires consulting stakeholders. -/
theorem continue_needs_consultation (f a : Bool) :
    Response.continueWithMitigation.valid f false a = false := rfl

/-- Art. 5(1) to (3): the risk management duties of an importer of minerals. -/
def MineralRisk.ok (naturalPerson : Bool) (r : MineralRisk) : Bool :=
  r.assessed && (!r.changeOfCircumstances || r.additionalAssessments) &&
    (!r.risksIdentified ||
      ((naturalPerson || r.reportedToSeniorManagement) &&
        (match r.response with
         | some x => x.valid r.mitigationFailed r.stakeholdersConsulted r.strategyInPlan
         | none => false) &&
        r.planImplementedAndMonitored && r.additionalAssessments && r.annexIIIIndicators))

/-- Art. 5(4) and (5): risk management of an importer of metals. -/
structure MetalRisk where
  smelterAuditReports : Bool
  assessedOnReports : Bool
  ownRiskManagement : Bool
  reportedToSeniorManagement : Bool
  responseStrategy : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4) and (5): assessment on the smelters' audit reports or, failing them, own risk
    management; report to senior management where the importer is not a natural person, and a
    response strategy. -/
def MetalRisk.ok (naturalPerson : Bool) (r : MetalRisk) : Bool :=
  (if r.smelterAuditReports then r.assessedOnReports else r.ownRiskManagement) &&
    (naturalPerson || r.reportedToSeniorManagement) && r.responseStrategy

/-! ## Third-party audit (Art. 6) and the list of smelters and refiners (Art. 9) -/

/-- Art. 6(1)(a) to (d): an independent third-party audit. -/
structure Audit where
  auditor : String
  coversArts4to7 : Bool
  determinesConformity : Bool
  recommendations : Bool
  independent : Bool
  competent : Bool
  accountable : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the audit has the required scope, objective, recommendations and principles. -/
def Audit.valid (a : Audit) : Bool :=
  a.coversArts4to7 && a.determinesConformity && a.recommendations && a.independent &&
    a.competent && a.accountable

/-- Art. 2(h) and Annex II: a smelter or refiner, by name and address. -/
structure Smelter where
  name : String
  address : String
  deriving DecidableEq, Repr

/-- Art. 9(1) and Annex II: one entry of the list, with the column C indicator of sourcing from
    conflict-affected and high-risk areas (Art. 9(2)). -/
structure ListEntry where
  smelter : Smelter
  sourcesFromCAHRA : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): whether a smelter or refiner is on the list of global responsible smelters and
    refiners. -/
def listed (list : List ListEntry) (s : Smelter) : Bool := list.any (·.smelter == s)

/-- Art. 9(4): removal of a smelter or refiner no longer recognised as responsible. -/
def removeFromList (list : List ListEntry) (s : Smelter) : List ListEntry :=
  list.filter (·.smelter != s)

/-- Art. 9(4): after removal, the smelter is no longer listed. -/
theorem removed_not_listed (list : List ListEntry) (s : Smelter) :
    listed (removeFromList list s) s = false := by
  simp [listed, removeFromList]

/-- Art. 6(2) second subparagraph: sourcing exclusively from listed smelters and refiners. -/
def sourcesOnlyListed (list : List ListEntry) (chain : List Smelter) : Bool :=
  !chain.isEmpty && chain.all (listed list)

/-- Art. 6(1) and (2): is an audit required? Always for minerals; for metals unless substantive
    evidence that all smelters comply, deemed given by sourcing only from listed ones. -/
def auditRequired (part : Part) (list : List ListEntry) (chain : List Smelter)
    (substantiveEvidence : Bool) : Bool :=
  match part with
  | .minerals => true
  | .metals => !(substantiveEvidence || sourcesOnlyListed list chain)

/-- Art. 6(2): the exemption is for importers of metals only. -/
theorem minerals_always_audited (list : List ListEntry) (chain : List Smelter) (e : Bool) :
    auditRequired .minerals list chain e = true := rfl

/-- Art. 6(2) second subparagraph: sourcing only from listed smelters exempts from the audit. -/
theorem listed_exempts (list : List ListEntry) (chain : List Smelter) (e : Bool)
    (h : sourcesOnlyListed list chain = true) : auditRequired .metals list chain e = false := by
  simp [auditRequired, h]

/-- Art. 6(2): one unlisted smelter defeats the deemed evidence. -/
theorem unlisted_defeats (list : List ListEntry) (chain : List Smelter) (s : Smelter)
    (hs : s ∈ chain) (hu : listed list s = false) : sourcesOnlyListed list chain = false := by
  simp only [sourcesOnlyListed, Bool.and_eq_false_iff, Bool.not_eq_false', List.all_eq_false]
  exact Or.inr ⟨s, hs, by simp [hu]⟩

/-! ## Disclosure (Art. 7) -/

/-- Art. 7(3): the annual public report. -/
structure AnnualReport where
  year : Nat
  managementSteps : Bool
  riskSteps : Bool
  auditSummary : Bool
  auditorNamed : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1) to (3): the disclosures of an importer. -/
structure Disclosure where
  auditReportsToAuthority : Bool
  schemeEvidenceToAuthority : Bool
  infoToDownstream : Bool
  reports : List AnnualReport
  deriving DecidableEq, Repr

/-- Art. 7(3): a report for the year with the Art. 4 and Art. 5 steps and, where an audit was
    carried out, its summary with the auditor's name. -/
def AnnualReport.ok (audited : Bool) (y : Nat) (r : AnnualReport) : Bool :=
  r.year == y && r.managementSteps && r.riskSteps && (!audited || (r.auditSummary && r.auditorNamed))

/-- Art. 7(1) to (3): disclosure duties for the year `y`. -/
def Disclosure.ok (audited : Bool) (y : Nat) (d : Disclosure) : Bool :=
  (!audited || d.auditReportsToAuthority || d.schemeEvidenceToAuthority) && d.infoToDownstream &&
    d.reports.any (AnnualReport.ok audited y)

/-- Art. 7(4): disclosure where metals derive only from recycled or scrap sources. -/
structure RecycledDisclosure where
  conclusionPublished : Bool
  measuresDescribed : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4)(a) and (b). -/
def RecycledDisclosure.ok (r : RecycledDisclosure) : Bool :=
  r.conclusionPublished && r.measuresDescribed

/-- Art. 1(6): of the importer obligations, only Art. 7(4) applies to recycled metals. -/
def appliesToRecycled : Provision → Bool
  | .art7 => true
  | _ => false

/-- Art. 1(6): Arts. 4, 5 and 6 do not apply to recycled metals; Art. 7 (paragraph 4) does. -/
theorem recycled_only_art7 : appliesToRecycled .art4 = false ∧ appliesToRecycled .art5 = false ∧
    appliesToRecycled .art6 = false ∧ appliesToRecycled .art7 = true := by decide

/-! ## Compliance of an importer (Art. 3(1), Arts. 4 to 7) -/

/-- Arts. 3 to 7: the due diligence file of a Union importer for one Annex I line and year. -/
structure DueDiligence where
  naturalPerson : Bool
  part : Part
  byProduct : Bool := false
  /-- Art. 4(h): by-product information from the point of separation. -/
  byProductTrace : Bool := false
  management : Management
  mineralTrace : MineralTrace
  metalTrace : MetalTrace
  mineralRisk : MineralRisk
  metalRisk : MetalRisk
  chain : List Smelter
  substantiveEvidence : Bool
  audit : Option Audit
  disclosure : Disclosure
  /-- Art. 3(1): documentation of compliance kept, including the audit results. -/
  documentation : Bool
  deriving DecidableEq, Repr

/-- Art. 4: management system duties. -/
def DueDiligence.art4 (d : DueDiligence) : Bool :=
  d.management.ok d.naturalPerson &&
    (match d.part with
     | .minerals => d.mineralTrace.ok
     | .metals => d.metalTrace.ok) &&
    (!d.byProduct || d.byProductTrace)

/-- Art. 5: risk management duties. -/
def DueDiligence.art5 (d : DueDiligence) : Bool :=
  match d.part with
  | .minerals => d.mineralRisk.ok d.naturalPerson
  | .metals => d.metalRisk.ok d.naturalPerson

/-- Art. 6 with Art. 5(4) last sentence: a valid audit where one is required; substantive
    evidence other than the Art. 9 listing exempts only where smelter audit reports exist. -/
def DueDiligence.art6 (list : List ListEntry) (d : DueDiligence) : Bool :=
  !auditRequired d.part list d.chain (d.substantiveEvidence && d.metalRisk.smelterAuditReports) ||
    (match d.audit with
     | some a => a.valid
     | none => false)

/-- Art. 7(1) to (3): disclosure duties. -/
def DueDiligence.art7 (y : Nat) (d : DueDiligence) : Bool :=
  d.disclosure.ok d.audit.isSome y

/-- Art. 3(1): the importer complies with Arts. 4 to 7 and keeps the documentation. -/
def DueDiligence.compliant (list : List ListEntry) (y : Nat) (d : DueDiligence) : Bool :=
  d.documentation && d.art4 && d.art5 && d.art6 list && d.art7 y

/-- Arts. 3 to 7: the articles not complied with. -/
def DueDiligence.failures (list : List ListEntry) (y : Nat) (d : DueDiligence) : List Nat :=
  (if d.documentation then [] else [3]) ++ (if d.art4 then [] else [4]) ++
    (if d.art5 then [] else [5]) ++ (if d.art6 list then [] else [6]) ++
    (if d.art7 y then [] else [7])

/-- Art. 3(1): compliance holds exactly when no article fails. -/
theorem compliant_iff_no_failures (list : List ListEntry) (y : Nat) (d : DueDiligence) :
    d.compliant list y = true ↔ d.failures list y = [] := by
  simp only [DueDiligence.compliant, DueDiligence.failures]
  cases d.documentation <;> cases d.art4 <;> cases d.art5 <;> cases d.art6 list <;>
    cases d.art7 y <;> simp

/-! ## Ex-post checks, records and remedial action (Arts. 11, 12, 16) -/

/-- Art. 11(2): ex-post checks follow a risk-based approach and are also carried out on relevant
    information, including substantiated concerns from third parties. -/
def checkWarranted (riskBasedSelection substantiatedConcern : Bool) : Bool :=
  riskBasedSelection || substantiatedConcern

/-- Art. 11(3): items examined in an ex-post check. -/
inductive CheckItem where
  | implementation
  | documentation
  | auditObligations
  /-- Art. 11(3) second subparagraph: recommended ("should"), not mandatory. -/
  | onTheSpot
  deriving DecidableEq, Repr

/-- Art. 11(3) first subparagraph: the items a check must include. -/
def mandatoryItems : List CheckItem := [.implementation, .documentation, .auditObligations]

/-- Art. 11(3): a check examines at least the mandatory items. -/
def checkComplete (items : List CheckItem) : Bool := mandatoryItems.all (items.contains ·)

/-- Art. 11(3): on-the-spot inspections are not a condition of a complete check. -/
theorem onTheSpot_not_required :
    checkComplete [.implementation, .documentation, .auditObligations] = true := by decide

/-- Art. 16(3) and Art. 17(3): the only outcomes the Regulation provides; no penalty. -/
inductive Outcome where
  | compliant
  | noticeOfRemedialAction (articles : List Nat)
  deriving DecidableEq, Repr

/-- Art. 11(1) and Art. 16(3): outcome of an ex-post check of the importer's file. -/
def exPostCheck (list : List ListEntry) (y : Nat) (d : DueDiligence) : Outcome :=
  match d.failures list y with
  | [] => .compliant
  | fs => .noticeOfRemedialAction fs

/-- Art. 16(3): a notice of remedial action is issued exactly on infringement. -/
theorem notice_iff_infringement (list : List ListEntry) (y : Nat) (d : DueDiligence) :
    exPostCheck list y d = .compliant ↔ d.compliant list y = true := by
  rw [compliant_iff_no_failures]
  simp only [exPostCheck]
  split <;> simp_all

/-- Art. 1(3) and Art. 20(3): the Arts. 4 to 7 duties bind an importer for an Annex I line in a
    calendar year from 2021 and when its volume is not below the threshold. -/
def dutiesApply (entries : List Entry) (imp : Nat) (l : Line) (year : Nat) : Bool :=
  decide (obligationsApplication.year ≤ year) && subject entries imp l year

/-- Art. 1(6) and Art. 7(4): outcome for an importer concluding that its metals derive only from
    recycled or scrap sources (from 2021, Art. 20(3)). -/
def recycledCheck (year : Nat) (r : RecycledDisclosure) : Outcome :=
  if obligationsApplication.year ≤ year && !r.ok then .noticeOfRemedialAction [7] else .compliant

/-- Arts. 1(3), 11(1), 16(3) and 20(3): an ex-post check that first asks whether the duties
    bind the importer. -/
def scopedCheck (entries : List Entry) (imp : Nat) (l : Line) (year : Nat)
    (list : List ListEntry) (d : DueDiligence) : Outcome :=
  if dutiesApply entries imp l year then exPostCheck list year d else .compliant

/-- Art. 1(3): an importer below the threshold never receives a notice. -/
theorem no_notice_below (entries : List Entry) (imp : Nat) (l : Line) (year : Nat)
    (list : List ListEntry) (d : DueDiligence) (h : subject entries imp l year = false) :
    scopedCheck entries imp l year list d = .compliant := by
  simp [scopedCheck, dutiesApply, h]

/-- Art. 20(3): no notice for a year before 2021. -/
theorem no_notice_before_2021 (entries : List Entry) (imp : Nat) (l : Line) (year : Nat)
    (list : List ListEntry) (d : DueDiligence) (h : year < 2021) :
    scopedCheck entries imp l year list d = .compliant := by
  have : ¬ (obligationsApplication.year ≤ year) := by
    simp only [obligationsApplication]; omega
  simp [scopedCheck, dutiesApply, this]

/-- Art. 7(4): a recycled-sources importer that publishes its conclusion and the measures
    taken is compliant. -/
theorem recycled_compliant (year : Nat) (r : RecycledDisclosure) (h : r.ok = true) :
    recycledCheck year r = .compliant := by
  simp [recycledCheck, h]

/-- Art. 12: records of an ex-post check. -/
structure CheckRecord where
  checked : Date
  natureAndResults : Bool
  notice : Option Outcome
  keptUntil : Date
  deriving DecidableEq, Repr

/-- Art. 12: the record states nature and results and is kept at least five years. -/
def CheckRecord.ok (r : CheckRecord) : Bool := r.natureAndResults && keptFiveYears r.checked r.keptUntil

/-- Art. 12 and Art. 4(c): keeping records longer never breaches the five-year minimum. -/
theorem keptFiveYears_mono (s : Date) {a b : Date} (hab : a ≤ b)
    (h : keptFiveYears s a = true) : keptFiveYears s b = true := by
  simp only [keptFiveYears, decide_eq_true_eq] at *
  exact Nat.le_trans h hab

/-! ## Recognised schemes (Art. 8) -/

/-- Art. 8(3) first subparagraph: recognition of equivalence by implementing act where the
    evidence is adequate and the scheme, effectively implemented, enables compliance under the
    Art. 8(2) methodology. -/
def recognised (adequateEvidence enablesCompliance : Bool) : Bool :=
  adequateEvidence && enablesCompliance

/-- Art. 8(7) second subparagraph: withdrawal where the owner fails or refuses remedial action
    and the deficiency compromises compliance or causes repeated non-compliance. -/
def withdrawalRequired (deficiency ownerFailed compromises repeatedDueToScheme : Bool) : Bool :=
  deficiency && ownerFailed && (compromises || repeatedDueToScheme)

/-- Art. 8(7): no withdrawal while the owner takes the remedial action. -/
theorem no_withdrawal_if_remedied (d c r : Bool) : withdrawalRequired d false c r = false := by
  cases d <;> rfl

/-! ## Threshold methodology (Art. 18, Art. 1(3) second subparagraph) -/

/-- Art. 18: imports covered by a threshold `t` (importers at or above it). -/
def coveredVolume (vs : List Nat) (t : Nat) : Nat := sumNat (vs.filter (fun v => decide (t ≤ v)))

/-- Art. 18: no less than 95 % of the total imports are covered. -/
def covers95 (vs : List Nat) (t : Nat) : Bool := decide (19 * sumNat vs ≤ 20 * coveredVolume vs t)

/-- Art. 18: the highest per-importer volume that still covers 95 % (0 if none). -/
def art18Threshold (vs : List Nat) : Nat := maxNat (vs.filter (covers95 vs))

/-- Helper for Art. 18: a zero threshold covers everything. -/
theorem coveredVolume_zero (vs : List Nat) : coveredVolume vs 0 = sumNat vs := by
  induction vs with
  | nil => rfl
  | cons a l ih =>
    simp only [coveredVolume, List.filter_cons, Nat.zero_le, decide_true, ite_true, sumNat] at *
    rw [ih]

/-- Art. 18: a higher threshold covers less. -/
theorem coveredVolume_antitone (vs : List Nat) {s t : Nat} (h : s ≤ t) :
    coveredVolume vs t ≤ coveredVolume vs s := by
  induction vs with
  | nil => exact Nat.le_refl _
  | cons a l ih =>
    simp only [coveredVolume, List.filter_cons] at *
    by_cases ht : t ≤ a
    · have hs : s ≤ a := Nat.le_trans h ht
      simp [ht, hs, sumNat]; omega
    · by_cases hs : s ≤ a
      · simp [ht, hs, sumNat]; omega
      · simp [ht, hs]; omega

/-- Art. 1(3) second subparagraph and Art. 18: the computed threshold covers at least 95 %. -/
theorem art18Threshold_covers (vs : List Nat) : covers95 vs (art18Threshold vs) = true := by
  rcases maxNat_zero_or_mem (vs.filter (covers95 vs)) with h | h
  · simp only [art18Threshold, h, covers95, coveredVolume_zero, decide_eq_true_eq]
    omega
  · simp only [art18Threshold]
    exact (List.mem_filter.mp h).2

/-- Art. 18: the computed threshold is the highest qualifying importer volume. -/
theorem art18Threshold_highest (vs : List Nat) (v : Nat) (hv : v ∈ vs)
    (hc : covers95 vs v = true) : v ≤ art18Threshold vs :=
  le_maxNat (List.mem_filter.mpr ⟨hv, hc⟩)

/-! ## Competent authorities and reporting (Arts. 10, 17) -/

/-- Art. 10(1): deadline for notifying the competent authorities. -/
def authoritiesNotifiedBy : Date := ⟨2017, 12, 9⟩

/-- Art. 17(1): Member State report due by 30 June of each year. -/
def memberStateReportDue (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 17(2): the n-th Commission review (n = 0 for the first, 1 January 2023). -/
def reviewDue (n : Nat) : Date := ⟨2023 + 3 * n, 1, 1⟩

/-- Art. 17(2): reviews come in order. -/
theorem reviewDue_mono {m n : Nat} (h : m ≤ n) : (reviewDue m).key ≤ (reviewDue n).key := by
  simp only [reviewDue, Date.key]
  omega

/-- Art. 17(2): the first three reviews are due in 2023, 2026 and 2029. -/
theorem reviews_first :
    reviewDue 0 = ⟨2023, 1, 1⟩ ∧ reviewDue 1 = ⟨2026, 1, 1⟩ ∧ reviewDue 2 = ⟨2029, 1, 1⟩ := by
  decide

/-! ## Non-vacuity -/

/-- Art. 1(3): a Union importer with 150 kg of refined gold in 2021 is subject to the
    obligations (non-vacuity witness). -/
theorem gold_importer_subject :
    subject [⟨1, none, .releaseForFreeCirculation, ⟨2021, 3, 1⟩,
      ⟨Nomenclature.taric (Nomenclature.cn 7108 12 0) 0, 9999, true⟩, 150000, .primary, none⟩]
      1 ⟨"Gold, 99,5 % or higher, refined", .metals, .gold, .heading 7108, .refined995OrMore, 100⟩
      2021 = true := by decide

end EuLaw.Trade.ConflictMinerals
