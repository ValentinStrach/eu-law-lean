import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Consumer.UnfairTerms

/-!
# Directive (EU) 2020/1828 on representative actions for the protection of the collective interests of consumers

ELI: <http://data.europa.eu/eli/dir/2020/1828/oj>. Published in OJ L 409 of 4 December 2020.
Consolidated text of 2 August 2026 (02020L1828-20260802), retrieved from CELLAR on 11 December
2026. The Directive repeals Directive 2009/22/EC on injunctions.

Amendments, all to Annex I only, each read on CELLAR in this run:

* Regulation (EU) 2022/1925 (Digital Markets Act), Art. 52: adds point (67); the DMA applies from
  2 May 2023 (its final article).
* Regulation (EU) 2022/2065 (Digital Services Act), Art. 90: adds point (68); applies from
  17 February 2024.
* Regulation (EU) 2023/988 (General Product Safety Regulation), Art. 49: replaces point (8)
  (Directive 2001/95/EC, Arts. 3 and 5) by the Regulation itself; applies from 13 December 2024.
* Regulation (EU) 2023/2854 (Data Act), Art. 48: adds a point numbered "68" in the Data Act, shown
  as (69) in the consolidated text after a corrigendum; applies from 12 September 2025.
* Regulation (EU) 2024/1781 (Ecodesign for Sustainable Products), Art. 77: replaces point (27)
  (Directive 2009/125/EC, Art. 14 and Annex I); no separate application date, so from its entry
  into force on 18 July 2024 (publication on 28 June 2024, twentieth day following).
* Directive (EU) 2024/1799 (repair of goods), Art. 17: adds a point numbered "(69)" in that
  Directive, shown as (70) in the consolidated text; Member States apply it from 31 July 2026
  (its Art. 22(1)).
* Regulation (EU) 2024/1689 (Artificial Intelligence Act), Art. 110: adds a point "(68)"; it
  applies from 2 August 2026 (Art. 113). The consolidated text therefore has two points (68).
* Not yet consolidated: Regulation (EU) 2024/2847 (Cyber Resilience Act), Art. 67, adds a point
  "69" from 11 December 2027 (its Art. 71(2)); Directive (EU) 2025/2647, Art. 4, deletes point
  (44) (Regulation (EU) No 524/2013 on online dispute resolution, Art. 14), applied by Member
  States from 20 September 2028 (its Art. 5(1)). Both are modelled as dated entries.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 25: entry into force on the twentieth day following publication, so 24 December 2020.
* Art. 24(1): transposition by 25 December 2022, application from 25 June 2023.
* Art. 21: Directive 2009/22/EC is repealed with effect from 25 June 2023.
* Art. 22(1) and (2): the transposing law applies to representative actions brought on or after
  25 June 2023; the law transposing Directive 2009/22/EC to actions brought before that date.
* Art. 22(3): the suspension or interruption of limitation periods under Art. 16 applies only to
  claims for redress based on infringements that occurred on or after 25 June 2023.
* Art. 2(1) and Annex I: scope limited to infringements by traders of the listed Union acts
  (some points only for listed articles), harming or liable to harm the collective interests of
  consumers, domestic or cross-border, including infringements that ceased before the action was
  brought or concluded. Annex I has 66 points in the original text and 71 entries in the
  consolidated version of 2 August 2026.
* Art. 3(6) and (7): an action is domestic if brought in the Member State that designated the
  qualified entity, cross-border otherwise.
* Art. 4(3): six cumulative criteria for designation for cross-border actions, among them 12
  months of actual public activity in the protection of consumer interests before the request
  (point (a)); a Member State must designate a requesting entity that meets all of them.
* Art. 4(5) to (7): Member States may extend the Art. 4(3) criteria to domestic designation,
  designate an entity ad hoc for one domestic action, and designate public bodies notwithstanding
  Art. 4(3) and (4).
* Art. 5(1): lists of cross-border qualified entities communicated by 26 December 2023. Art. 5(3):
  assessment at least every five years; status lost if one or more Art. 4(3) criteria fail.
* Art. 6(3): the Commission list is proof of standing, without prejudice to the court's
  examination of the statutory purpose in the specific case.
* Art. 7(4): at least injunctive and redress measures.
* Art. 8(1): provisional and definitive injunctive measures. Art. 8(3): no expression of the
  consumers' wish to be represented, no proof of actual loss or of intent or negligence.
  Art. 8(4): optional prior consultation for the definitive measure only; after two weeks from the
  trader's receipt of the request without cessation, the action may be brought immediately.
* Art. 9(2) and (3): opt-in or opt-out is a national choice, but consumers not habitually
  resident in the forum Member State are bound only if they explicitly opt in. Art. 9(4): no
  second representation, individual action or double compensation for the same cause of action
  against the same trader.
* Art. 10: third-party funding of redress actions; no undue influence, no action against a
  competitor of the funder or a defendant on which the funder depends; financial overview on
  justified doubts; the court may require changes to funding or reject standing, without
  affecting the consumers' rights.
* Art. 11: settlements, scrutiny by the court, continuation if refused, binding effect, optional
  individual opt-out.
* Art. 12: loser pays; individual consumers do not pay costs, save in exceptional circumstances
  for costs caused by their intentional or negligent conduct.
* Art. 13(3): the trader informs consumers of final decisions and approved settlements at its own
  expense, unless they are informed otherwise; optionally only on the entity's request.
* Art. 16: a pending injunctive or redress action suspends or interrupts limitation periods.
* Art. 23: first annual Member State report by 26 June 2027; evaluation no sooner than
  26 June 2028 and a report on a European ombudsman by 26 June 2028.

## Case law

None of the three judgments CELLAR links to the Directive interprets it. Meta Platforms Ireland
(C-319/20, paras. 80 to 82) notes that the Directive applies from 25 June 2023, lists the GDPR in
point 56 of Annex I, and leaves other representative mechanisms in place (Art. 1(2)). Under
Art. 2(3), jurisdiction stays with Regulation (EU) No 1215/2012: in Apple App Store (C-34/24,
operative part) any court with substantive jurisdiction in the affected Member State has
jurisdiction under Art. 7(2) of that Regulation over a representative action for all the users
of that market (see `EuLaw.CivilJustice`).

## Assumptions

* Evaluative findings (legitimate interest, non-profit character, independence, harm to the
  collective interests, undue influence, unfair settlement) are Boolean inputs.
* An Annex I entry counts for an action if it is listed on the date the action is brought. An
  entry inserted by a Regulation dates from the application of the amending article; one
  inserted or deleted by a Directive dates from the date Member States must apply it. The
  Directive does not say which date governs; another reading would use the infringement date.
* Art. 4(3)(a): "12 months of actual public activity" is read as an activity start at least 12
  calendar months (`Date.addMonths`) before the request for designation.
* Art. 5(3): continued compliance with point (a) is measured at the original request.
* Art. 8(4): the two weeks run from the day of receipt as in Art. 3(1) and (2)(c) of Regulation
  (EEC, Euratom) No 1182/71, without the working-day rollover of its Art. 3(4); the action may be
  brought from the following day.
* Art. 9(2): in an opt-out system a resident consumer who has not opted out is bound; an explicit
  opt-in prevails over an opt-out.
* Art. 16: suspension adds the duration of the action to the period; interruption restarts the
  full period at the end of the action. National law chooses (Art. 16, "in accordance with
  national law").
-/

namespace EuLaw.Consumer.RepresentativeActions

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates: Arts. 5(1), 21 to 25 -/

/-- Art. 25: publication in OJ L 409 of 4 December 2020. -/
def published : Date := ⟨2020, 12, 4⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 25: the Directive entered into force on 24 December 2020. -/
theorem inForce_eq : inForce = ⟨2020, 12, 24⟩ := by decide

/-- Art. 24(1), first subparagraph: transposition deadline. -/
def transpositionDeadline : Date := ⟨2022, 12, 25⟩

/-- Arts. 21, 22 and 24(1), second subparagraph: application from 25 June 2023. -/
def applicationDate : Date := ⟨2023, 6, 25⟩

/-- Art. 5(1): Member States communicate their lists of cross-border qualified entities by
    26 December 2023. -/
def listDeadline : Date := ⟨2023, 12, 26⟩

/-- Art. 23(2): first annual information from the Member States, by 26 June 2027. -/
def firstReportDeadline : Date := ⟨2027, 6, 26⟩

/-- Art. 23(1) and (3): the evaluation of the Directive takes place no sooner than 26 June 2028
    and the ombudsman evaluation by that date. -/
def evaluationDate : Date := ⟨2028, 6, 26⟩

/-- Arts. 5, 23, 24 and 25: the dates are in chronological order. -/
theorem dates_in_order :
    inForce.toDays < transpositionDeadline.toDays ∧
    transpositionDeadline.toDays < applicationDate.toDays ∧
    applicationDate.toDays < listDeadline.toDays ∧
    listDeadline.toDays < firstReportDeadline.toDays ∧
    firstReportDeadline.toDays < evaluationDate.toDays := by decide

/-- Art. 22: the procedural regime of a representative action. -/
inductive Regime where
  /-- Art. 22(2): national law transposing Directive 2009/22/EC. -/
  | dir2009_22
  /-- Art. 22(1): national law transposing this Directive. -/
  | dir2020_1828
  deriving DecidableEq, Repr

/-- Art. 22(1) and (2) with Art. 21: the regime follows the date the action is brought. -/
def regime (brought : Date) : Regime :=
  if applicationDate.toDays ≤ brought.toDays then .dir2020_1828 else .dir2009_22

/-- Art. 22(1): the Directive governs exactly the actions brought on or after 25 June 2023. -/
theorem regime_new_iff (b : Date) :
    regime b = .dir2020_1828 ↔ applicationDate.toDays ≤ b.toDays := by
  unfold regime; split <;> simp_all

/-- Art. 22(1): once the Directive governs, it governs every later action. -/
theorem regime_mono {a b : Date} (h : a.toDays ≤ b.toDays) (ha : regime a = .dir2020_1828) :
    regime b = .dir2020_1828 := by
  rw [regime_new_iff] at *; omega

/-! ## Annex I: the Union acts in scope (Art. 2(1)) -/

/-- Annex I: kind of Union act listed. -/
inductive ActKind where
  /-- A directive. -/
  | directive
  /-- A regulation. -/
  | regulation
  deriving DecidableEq, Repr

/-- Annex I: a Union act, by kind, year and number. -/
structure ActId where
  /-- Directive or regulation. -/
  kind : ActKind
  /-- Year of the act. -/
  year : Nat
  /-- Number of the act. -/
  number : Nat
  deriving DecidableEq, Repr

/-- Annex I: one point, with its dates of listing. -/
structure AnnexEntry where
  /-- The point number as printed (the consolidated text has two points (68)). -/
  point : Nat
  /-- The act listed. -/
  act : ActId
  /-- Short title. -/
  title : String
  /-- The provisions listed, where the point is limited to some of them. -/
  extent : Option String
  /-- First day on which the point is listed. -/
  listedFrom : Date
  /-- First day on which the point is no longer listed, if any. -/
  listedUntil : Option Date
  deriving Repr

/-- Annex I: a point of the original text listing a whole act. -/
def whole (p : Nat) (k : ActKind) (y n : Nat) (t : String) : AnnexEntry :=
  ⟨p, ⟨k, y, n⟩, t, none, applicationDate, none⟩

/-- Annex I: a point of the original text listing only some provisions of an act. -/
def part (p : Nat) (k : ActKind) (y n : Nat) (t ext : String) : AnnexEntry :=
  ⟨p, ⟨k, y, n⟩, t, some ext, applicationDate, none⟩

/-- Annex I, point (2): Directive 93/13/EEC on unfair terms in consumer contracts. -/
def point2 : AnnexEntry := whole 2 .directive 1993 13 "Unfair contract terms"

/-- Annex I, as amended up to the Cyber Resilience Act and Directive (EU) 2025/2647. -/
def annexI : List AnnexEntry := [
  whole 1 .directive 1985 374 "Product liability",
  point2,
  whole 3 .regulation 1997 2027 "Air carrier liability",
  whole 4 .directive 1998 6 "Price indication",
  whole 5 .directive 1999 44 "Sale of consumer goods and guarantees",
  part 6 .directive 2000 31 "Electronic commerce" "Articles 5-7, 10 and 11",
  part 7 .directive 2001 83 "Medicinal products for human use" "Articles 86-90, 98 and 100",
  ⟨8, ⟨.directive, 2001, 95⟩, "General product safety (Directive)", some "Articles 3 and 5",
    applicationDate, some ⟨2024, 12, 13⟩⟩,
  ⟨8, ⟨.regulation, 2023, 988⟩, "General product safety (Regulation)", none,
    ⟨2024, 12, 13⟩, none⟩,
  part 9 .directive 2002 22 "Universal service" "Article 10 and Chapter IV",
  part 10 .directive 2002 58 "Privacy and electronic communications" "Articles 4-8 and 13",
  whole 11 .directive 2002 65 "Distance marketing of consumer financial services",
  whole 12 .regulation 2002 178 "General food law",
  whole 13 .regulation 2004 261 "Air passenger rights",
  whole 14 .directive 2005 29 "Unfair commercial practices",
  whole 15 .directive 2006 114 "Misleading and comparative advertising",
  part 16 .directive 2006 123 "Services in the internal market" "Articles 20 and 22",
  whole 17 .regulation 2006 1107 "Air passengers with reduced mobility",
  whole 18 .regulation 2007 1371 "Rail passenger rights",
  whole 19 .directive 2008 48 "Consumer credit",
  whole 20 .directive 2008 122 "Timeshare",
  part 21 .regulation 2008 1008 "Air services" "Article 23",
  part 22 .regulation 2008 1272 "Classification, labelling and packaging" "Articles 1-35",
  whole 23 .directive 2009 65 "UCITS",
  part 24 .directive 2009 72 "Internal market in electricity" "Article 3 and Annex I",
  part 25 .directive 2009 73 "Internal market in natural gas" "Article 3 and Annex I",
  whole 26 .directive 2009 110 "Electronic money",
  ⟨27, ⟨.directive, 2009, 125⟩, "Ecodesign (Directive)", some "Article 14 and Annex I",
    applicationDate, some ⟨2024, 7, 18⟩⟩,
  ⟨27, ⟨.regulation, 2024, 1781⟩, "Ecodesign for sustainable products", none,
    ⟨2024, 7, 18⟩, none⟩,
  part 28 .directive 2009 138 "Solvency II" "Articles 183-186",
  whole 29 .regulation 2009 392 "Liability of carriers of passengers by sea",
  whole 30 .regulation 2009 924 "Cross-border payments",
  part 31 .regulation 2009 1222 "Tyre labelling" "Articles 4-6",
  part 32 .regulation 2009 1223 "Cosmetic products" "Articles 3-8 and 19-21",
  part 33 .directive 2010 13 "Audiovisual media services" "Articles 9-11, 19-26 and 28b",
  part 34 .regulation 2010 66 "EU Ecolabel" "Articles 9-10",
  whole 35 .regulation 2010 1177 "Sea and inland waterway passengers",
  whole 36 .directive 2011 61 "Alternative investment fund managers",
  whole 37 .directive 2011 83 "Consumer rights",
  whole 38 .regulation 2011 181 "Bus and coach passengers",
  whole 39 .regulation 2011 1169 "Food information to consumers",
  part 40 .directive 2012 27 "Energy efficiency" "Articles 9-11a",
  whole 41 .regulation 2012 260 "Credit transfers and direct debits in euro",
  whole 42 .regulation 2012 531 "Roaming",
  part 43 .directive 2013 11 "Consumer ADR" "Article 13",
  ⟨44, ⟨.regulation, 2013, 524⟩, "Consumer ODR", some "Article 14",
    applicationDate, some ⟨2028, 9, 20⟩⟩,
  whole 45 .directive 2014 17 "Mortgage credit",
  whole 46 .directive 2014 31 "Non-automatic weighing instruments",
  whole 47 .directive 2014 35 "Low voltage electrical equipment",
  part 48 .directive 2014 65 "Markets in financial instruments" "Articles 23-29",
  whole 49 .directive 2014 92 "Payment accounts",
  whole 50 .regulation 2014 1286 "PRIIPs key information documents",
  whole 51 .regulation 2015 760 "European long-term investment funds",
  whole 52 .regulation 2015 2120 "Open internet access",
  whole 53 .directive 2015 2302 "Package travel",
  whole 54 .directive 2015 2366 "Payment services",
  part 55 .directive 2016 97 "Insurance distribution" "Articles 17-24 and 28-30",
  whole 56 .regulation 2016 679 "General Data Protection Regulation",
  part 57 .regulation 2017 745 "Medical devices" "Chapter II",
  part 58 .regulation 2017 746 "In vitro diagnostic medical devices" "Chapter II",
  whole 59 .regulation 2017 1128 "Cross-border portability of online content",
  whole 60 .regulation 2017 1129 "Prospectus",
  whole 61 .regulation 2017 1131 "Money market funds",
  part 62 .regulation 2017 1369 "Energy labelling" "Articles 3-6",
  part 63 .regulation 2018 302 "Geo-blocking" "Articles 3-5",
  part 64 .directive 2018 1972 "European Electronic Communications Code"
    "Articles 88 and 98-116 and Annexes VI and VIII",
  whole 65 .directive 2019 770 "Digital content and digital services",
  whole 66 .directive 2019 771 "Sale of goods",
  ⟨67, ⟨.regulation, 2022, 1925⟩, "Digital Markets Act", none, ⟨2023, 5, 2⟩, none⟩,
  ⟨68, ⟨.regulation, 2022, 2065⟩, "Digital Services Act", none, ⟨2024, 2, 17⟩, none⟩,
  ⟨69, ⟨.regulation, 2023, 2854⟩, "Data Act", none, ⟨2025, 9, 12⟩, none⟩,
  ⟨68, ⟨.regulation, 2024, 1689⟩, "Artificial Intelligence Act", none, ⟨2026, 8, 2⟩, none⟩,
  ⟨70, ⟨.directive, 2024, 1799⟩, "Repair of goods", none, ⟨2026, 7, 31⟩, none⟩,
  ⟨69, ⟨.regulation, 2024, 2847⟩, "Cyber Resilience Act", none, ⟨2027, 12, 11⟩, none⟩
]

/-- Annex I: the point is listed on date `d`. -/
def AnnexEntry.listedOn (e : AnnexEntry) (d : Date) : Bool :=
  decide (e.listedFrom.toDays ≤ d.toDays) &&
    match e.listedUntil with
    | none => true
    | some u => decide (d.toDays < u.toDays)

/-- Annex I as it stands on date `d`. -/
def annexAt (d : Date) : List AnnexEntry := annexI.filter (·.listedOn d)

/-- Annex I: the act is listed on date `d`. -/
def inAnnex (a : ActId) (d : Date) : Bool := (annexAt d).any (·.act == a)

/-- Helper for Art. 2(1) and Annex I: a point listed on a date makes its act listed. -/
theorem inAnnex_of_entry {e : AnnexEntry} {d : Date} (he : e ∈ annexI)
    (hl : e.listedOn d = true) : inAnnex e.act d = true := by
  unfold inAnnex annexAt
  rw [List.any_eq_true]
  exact ⟨e, List.mem_filter.2 ⟨he, hl⟩, by simp⟩

/-- Annex I, point (2): Directive 93/13/EEC is listed on every date from 25 June 2023. -/
theorem unfairTerms_listed {d : Date} (h : applicationDate.toDays ≤ d.toDays) :
    inAnnex ⟨.directive, 1993, 13⟩ d = true := by
  have hm : point2 ∈ annexI := by simp [annexI]
  have hl : point2.listedOn d = true := by
    simp only [AnnexEntry.listedOn, point2, whole, Bool.and_true]
    exact decide_eq_true h
  exact inAnnex_of_entry hm hl

/-! ## Art. 2(1): scope -/

/-- Art. 2(1): an alleged infringement. -/
structure Infringement where
  /-- Committed by a trader (Art. 3(2)). -/
  byTrader : Bool
  /-- The Union act infringed. -/
  provision : ActId
  /-- The practice infringes that act, within the provisions listed in Annex I where the point
      is limited to some of them. -/
  infringes : Bool
  /-- It harms or may harm the collective interests of consumers (Art. 3(3)). -/
  harmsCollectiveInterests : Bool
  /-- It has ceased (before the action was brought or concluded). -/
  ceased : Bool := false
  /-- It is cross-border. -/
  crossBorder : Bool := false
  deriving Repr

/-- Art. 2(1) with Art. 22(1): a representative action brought on `brought` against the
    infringement falls within the Directive. -/
def inScope (i : Infringement) (brought : Date) : Bool :=
  regime brought == .dir2020_1828 && i.byTrader && inAnnex i.provision brought &&
    i.infringes && i.harmsCollectiveInterests

/-- Art. 2(1): an infringement that has ceased is still within scope. -/
theorem inScope_ceased (i : Infringement) (b : Date) :
    inScope { i with ceased := true } b = inScope { i with ceased := false } b := rfl

/-- Art. 2(1): domestic and cross-border infringements are treated alike. -/
theorem inScope_crossBorder (i : Infringement) (b : Date) :
    inScope { i with crossBorder := true } b = inScope { i with crossBorder := false } b := rfl

/-- Art. 22(2): no action brought before 25 June 2023 is within the Directive. -/
theorem not_inScope_before (i : Infringement) (b : Date)
    (h : b.toDays < applicationDate.toDays) : inScope i b = false := by
  have : regime b = .dir2009_22 := by unfold regime; simp only [show ¬ applicationDate.toDays ≤ b.toDays by omega, ite_false]
  simp [inScope, this]

/-- Art. 2(1) and Annex I, point (2): a trader's use of a term that is unfair under Directive
    93/13/EEC (`EuLaw.Consumer.UnfairTerms.unfair`); `generalUse` records whether the term is
    used in contracts with consumers generally, so that it harms their collective interests. -/
def unfairTermInfringement (n : UnfairTerms.NationalLaw) (p : UnfairTerms.Parties)
    (t : UnfairTerms.Term) (generalUse : Bool) : Infringement :=
  { byTrader := p.traderActsForTrade, provision := ⟨.directive, 1993, 13⟩,
    infringes := UnfairTerms.unfair n p t, harmsCollectiveInterests := generalUse }

/-- Art. 2(1) and Annex I, point (2): an unfair term in general use is within the Directive for
    every action brought from 25 June 2023. -/
theorem unfairTerm_inScope (n : UnfairTerms.NationalLaw) (p : UnfairTerms.Parties)
    (t : UnfairTerms.Term) (b : Date) (hb : applicationDate.toDays ≤ b.toDays)
    (hu : UnfairTerms.unfair n p t = true) (ht : p.traderActsForTrade = true) :
    inScope (unfairTermInfringement n p t true) b = true := by
  have hr : regime b = .dir2020_1828 := (regime_new_iff b).2 hb
  simp [inScope, unfairTermInfringement, hr, unfairTerms_listed hb, hu, ht]

/-! ## Arts. 3(6), 3(7) and 4: qualified entities -/

/-- Art. 3(6) and (7): a Member State, by its code. -/
abbrev Country := String

/-- Art. 3(6) and (7): kind of representative action, or purpose of a designation (Art. 4(2)). -/
inductive ActionKind where
  /-- Art. 3(6): in the Member State of designation. -/
  | domestic
  /-- Art. 3(7): in another Member State. -/
  | crossBorder
  deriving DecidableEq, Repr

/-- Art. 3(6) and (7): domestic if brought in the Member State that designated the entity. -/
def actionKind (designatedIn forum : Country) : ActionKind :=
  if designatedIn = forum then .domestic else .crossBorder

/-- Art. 3(6) and (7): the kind depends only on the two Member States. -/
theorem actionKind_crossBorder_iff (a b : Country) :
    actionKind a b = .crossBorder ↔ a ≠ b := by
  unfold actionKind; split <;> simp_all

/-- Arts. 4(5) to (7), 8(4), 9(2), 11(2), 11(4) and 13(3): options left to the Member States. -/
structure NationalOptions where
  /-- Art. 4(5): the Art. 4(3) criteria also apply to domestic designation. -/
  domesticUsesArt4_3 : Bool := false
  /-- Art. 4(6): ad hoc designation for a particular domestic action. -/
  adHocDesignation : Bool := false
  /-- Art. 4(7): public bodies may be designated. -/
  designatePublicBodies : Bool := false
  /-- Art. 8(4): prior consultation of the trader before a definitive injunction. -/
  priorConsultation : Bool := false
  /-- Art. 9(2): consumers express their wish tacitly (opt-out). -/
  optOut : Bool := false
  /-- Art. 11(2), last sentence: a settlement may be refused as unfair. -/
  refuseUnfairSettlements : Bool := false
  /-- Art. 11(4), second subparagraph: consumers may refuse to be bound by a settlement. -/
  settlementOptOut : Bool := false
  /-- Art. 13(3), second subparagraph: the trader informs only on the entity's request. -/
  informOnlyOnRequest : Bool := false
  deriving Repr

/-- Art. 4(3): an entity requesting designation. -/
structure Entity where
  /-- Point (a): a legal person. -/
  legalPerson : Bool
  /-- Point (a): constituted under the law of the Member State of its designation. -/
  constitutedUnderNationalLaw : Bool
  /-- Point (a): start of its actual public activity in the protection of consumer interests. -/
  activityStart : Date
  /-- Point (b): its statutory purpose shows a legitimate interest in protecting consumer
      interests under the Annex I provisions. -/
  legitimateInterest : Bool
  /-- Point (c): non-profit-making character. -/
  nonProfit : Bool
  /-- Point (d): subject of insolvency proceedings. -/
  insolvencyProceedings : Bool
  /-- Point (d): declared insolvent. -/
  declaredInsolvent : Bool
  /-- Point (e): independent and not influenced by persons other than consumers with an
      economic interest in the action, including funders. -/
  independent : Bool
  /-- Point (e): procedures to prevent such influence and conflicts of interest. -/
  conflictProcedures : Bool
  /-- Point (f): publishes information showing compliance with points (a) to (e). -/
  publishesCompliance : Bool
  /-- Point (f): publishes its sources of funding, structure, statutory purpose and
      activities. -/
  publishesStructure : Bool
  /-- Art. 4(7): a public body. -/
  publicBody : Bool := false
  deriving Repr

/-- Art. 4(3): the six criteria, points (a) to (f). -/
inductive Criterion where
  /-- Point (a): legal person, national law, 12 months of activity. -/
  | a
  /-- Point (b): legitimate interest. -/
  | b
  /-- Point (c): non-profit. -/
  | c
  /-- Point (d): not insolvent. -/
  | d
  /-- Point (e): independence. -/
  | e
  /-- Point (f): transparency. -/
  | f
  deriving DecidableEq, Repr

/-- Art. 4(3): the list of criteria. -/
def allCriteria : List Criterion := [.a, .b, .c, .d, .e, .f]

/-- Art. 4(3)(a): 12 months of actual public activity before the request for designation. -/
def twelveMonthsActivity (start request : Date) : Bool :=
  decide ((start.addMonths 12).toDays ≤ request.toDays)

/-- Art. 4(3): whether the entity meets one criterion, for a request made on `request`. -/
def meets (x : Entity) (request : Date) : Criterion → Bool
  | .a => x.legalPerson && x.constitutedUnderNationalLaw &&
      twelveMonthsActivity x.activityStart request
  | .b => x.legitimateInterest
  | .c => x.nonProfit
  | .d => !x.insolvencyProceedings && !x.declaredInsolvent
  | .e => x.independent && x.conflictProcedures
  | .f => x.publishesCompliance && x.publishesStructure

/-- Art. 4(3): "all of the following criteria". -/
def meetsArt4_3 (x : Entity) (request : Date) : Bool := allCriteria.all (meets x request)

/-- Art. 4(3): the criteria are cumulative. -/
theorem meetsArt4_3_iff (x : Entity) (r : Date) :
    meetsArt4_3 x r = true ↔ ∀ k, meets x r k = true := by
  constructor
  · intro h k
    simp only [meetsArt4_3, allCriteria, List.all_cons, List.all_nil, Bool.and_true,
      Bool.and_eq_true] at h
    rcases h with ⟨ha, hb, hc, hd, he, hf⟩
    cases k <;> assumption
  · intro h
    simp [meetsArt4_3, allCriteria, h]

/-- Art. 4(3): failing any single criterion excludes designation under that paragraph. -/
theorem fails_one {x : Entity} {r : Date} (k : Criterion) (h : meets x r k = false) :
    meetsArt4_3 x r = false := by
  cases hm : meetsArt4_3 x r
  · rfl
  · have := (meetsArt4_3_iff x r).1 hm k
    rw [h] at this; cases this

/-- Art. 4(3)(a): an entity with less than 12 months of activity fails, whatever else holds. -/
theorem too_young {x : Entity} {r : Date}
    (h : r.toDays < (x.activityStart.addMonths 12).toDays) : meetsArt4_3 x r = false := by
  apply fails_one .a
  simp [meets, twelveMonthsActivity]
  omega

/-- Art. 4(3)(a): a later request never undoes the 12 months already completed. -/
theorem twelveMonths_mono {s r r' : Date} (h : r.toDays ≤ r'.toDays)
    (hq : twelveMonthsActivity s r = true) : twelveMonthsActivity s r' = true := by
  simp only [twelveMonthsActivity, decide_eq_true_eq] at *
  omega

/-- Art. 4(3)(a): an earlier start of activity also satisfies the 12 months. -/
theorem twelveMonths_earlier_start {s s' r : Date} (hs : s.Valid) (hs' : s'.Valid)
    (h : s'.toDays ≤ s.toDays) (hq : twelveMonthsActivity s r = true) :
    twelveMonthsActivity s' r = true := by
  have hm := Date.addMonths_mono hs' hs h 12
  simp only [twelveMonthsActivity, decide_eq_true_eq] at *
  exact Nat.le_trans hm hq

/-- Art. 4(3): a consumer association meeting all six criteria for a request on
    1 March 2024 (non-vacuity witness). -/
def model : Entity :=
  { legalPerson := true, constitutedUnderNationalLaw := true, activityStart := ⟨2019, 1, 1⟩,
    legitimateInterest := true, nonProfit := true, insolvencyProceedings := false,
    declaredInsolvent := false, independent := true, conflictProcedures := true,
    publishesCompliance := true, publishesStructure := true }

/-- Helper for Art. 4(3): the model entity with exactly one criterion spoilt. -/
def spoil (x : Entity) : Criterion → Entity
  | .a => { x with legalPerson := false }
  | .b => { x with legitimateInterest := false }
  | .c => { x with nonProfit := false }
  | .d => { x with declaredInsolvent := true }
  | .e => { x with conflictProcedures := false }
  | .f => { x with publishesStructure := false }

/-- Art. 4(3): the model entity qualifies. -/
theorem model_qualifies : meetsArt4_3 model ⟨2024, 3, 1⟩ = true := by decide

/-- Art. 4(3): no criterion is redundant; spoiling one criterion leaves the other five met
    and still excludes designation. -/
theorem criteria_independent (k : Criterion) :
    meetsArt4_3 (spoil model k) ⟨2024, 3, 1⟩ = false ∧
    (allCriteria.filter (· ≠ k)).all (meets (spoil model k) ⟨2024, 3, 1⟩) = true := by
  cases k <;> decide

/-- Art. 4(3), opening words: a Member State must designate a requesting entity meeting all
    the criteria for cross-border actions. -/
def mustDesignateCrossBorder (requested : Bool) (x : Entity) (request : Date) : Bool :=
  requested && meetsArt4_3 x request

/-- Arts. 4(3) to (7): the Member State may designate the entity for that purpose.
    `nationalCriteria` is the result of the national criteria for domestic designation
    (Art. 4(4)). -/
def mayDesignate (o : NationalOptions) (purpose : ActionKind) (x : Entity) (request : Date)
    (nationalCriteria : Bool) : Bool :=
  (o.designatePublicBodies && x.publicBody) ||
    match purpose with
    | .crossBorder => meetsArt4_3 x request
    | .domestic => if o.domesticUsesArt4_3 then meetsArt4_3 x request else nationalCriteria

/-- Art. 4(3): a private entity failing a criterion cannot be designated for cross-border
    actions. -/
theorem crossBorder_needs_criteria (o : NationalOptions) (x : Entity) (r : Date) (n : Bool)
    (hp : x.publicBody = false) (h : meetsArt4_3 x r = false) :
    mayDesignate o .crossBorder x r n = false := by
  simp [mayDesignate, hp, h]

/-- Art. 4(7): counterexample: a public body may be designated for cross-border actions
    without meeting Art. 4(3), where the Member State so provides. -/
theorem publicBody_exception :
    mayDesignate { designatePublicBodies := true } .crossBorder
      { spoil model .c with publicBody := true } ⟨2024, 3, 1⟩ false = true ∧
    meetsArt4_3 { spoil model .c with publicBody := true } ⟨2024, 3, 1⟩ = false := by decide

/-- Art. 4(3): whoever must be designated may be designated. -/
theorem must_implies_may (o : NationalOptions) (x : Entity) (r : Date) (n : Bool)
    (h : mustDesignateCrossBorder true x r = true) : mayDesignate o .crossBorder x r n = true := by
  simp only [mustDesignateCrossBorder, Bool.true_and] at h
  simp [mayDesignate, h]

/-- Art. 4(6): ad hoc designation exists only for a particular domestic action. -/
def adHocAvailable (o : NationalOptions) (purpose : ActionKind) : Bool :=
  o.adHocDesignation && purpose == .domestic

/-- Art. 4(6): never for cross-border actions. -/
theorem adHoc_not_crossBorder (o : NationalOptions) : adHocAvailable o .crossBorder = false := by
  simp [adHocAvailable]

/-! ## Arts. 5 and 6: monitoring and cross-border standing -/

/-- Art. 5(3): the next assessment is due at the latest five years after the last one. -/
def nextAssessmentDue (last : Date) : Date := last.addMonths 60

/-- Art. 5(3): the assessment date is never before the last one. -/
theorem nextAssessment_after {last : Date} (h : last.Valid) :
    last.toDays ≤ (nextAssessmentDue last).toDays := Date.toDays_le_addMonths h 60

/-- Art. 5(3) and (4): the entity keeps its status only while it still meets every Art. 4(3)
    criterion (point (a) measured at the original request). -/
def retainsStatus (x : Entity) (originalRequest : Date) : Bool := meetsArt4_3 x originalRequest

/-- Art. 5(3): losing one criterion means losing the status. -/
theorem loses_status (x : Entity) (r : Date) (k : Criterion) (h : meets x r k = false) :
    retainsStatus x r = false := fails_one k h

/-- Art. 6(3): the Commission list proves standing for a cross-border action, unless the court
    finds that the statutory purpose does not justify action in the specific case. -/
def crossBorderStanding (onCommissionList purposeJustifies : Bool) : Bool :=
  onCommissionList && purposeJustifies

/-! ## Arts. 7 and 8: measures and injunctions -/

/-- Art. 7(4) and Art. 8(1): the measures a qualified entity may seek. -/
inductive Measure where
  /-- Art. 8(1)(a): provisional measure to cease or prohibit a practice. -/
  | provisionalInjunction
  /-- Art. 8(1)(b): definitive measure to cease or prohibit a practice. -/
  | definitiveInjunction
  /-- Art. 9(1): redress measure. -/
  | redress
  deriving DecidableEq, Repr

/-- Art. 7(4)(a) and Art. 8: the measure is injunctive. -/
def Measure.injunctive : Measure → Bool
  | .provisionalInjunction => true
  | .definitiveInjunction => true
  | .redress => false

/-- Art. 8(3): what the entity is not required to show for an injunction. -/
structure InjunctionFacts where
  /-- Individual consumers expressed their wish to be represented. -/
  consumersMandated : Bool
  /-- Actual loss or damage of consumers is proved. -/
  lossProved : Bool
  /-- Intent or negligence of the trader is proved. -/
  faultProved : Bool
  deriving Repr

/-- Art. 8(1) and (3): an injunctive measure is available where the practice is deemed
    (provisional) or found (definitive) to infringe; the facts of Art. 8(3) play no part. -/
def injunctionAvailable (m : Measure) (_facts : InjunctionFacts) (deemed found : Bool) : Bool :=
  match m with
  | .provisionalInjunction => deemed
  | .definitiveInjunction => found
  | .redress => false

/-- Art. 8(3): no mandate, loss or fault is needed. -/
theorem injunction_no_mandate_loss_fault (m : Measure) (f g : InjunctionFacts) (dd fd : Bool) :
    injunctionAvailable m f dd fd = injunctionAvailable m g dd fd := rfl

/-- Art. 8(4): last day of the two weeks the trader has after receiving the consultation
    request (Regulation No 1182/71, Art. 3(2)(c)). -/
def consultationLastDay (received : Date) : Nat := Period.lastDay received (.weeks 2)

/-- Art. 8(4): the entity may bring the action for `m` on `filing`. Where national law requires
    consultation, it applies to the definitive injunction only, and the action may be brought
    once the trader has not ceased within two weeks of receiving the request. -/
def mayBring (o : NationalOptions) (m : Measure) (received : Option Date) (traderCeased : Bool)
    (filing : Date) : Bool :=
  match m with
  | .definitiveInjunction =>
      if o.priorConsultation then
        match received with
        | none => false
        | some r => !traderCeased && decide (consultationLastDay r < filing.toDays)
      else true
  | _ => true

/-- Art. 8(4): consultation never conditions a provisional injunction. -/
theorem mayBring_provisional (o : NationalOptions) (rc : Option Date) (tc : Bool) (f : Date) :
    mayBring o .provisionalInjunction rc tc f = true := rfl

/-- Art. 8(4): consultation never conditions a redress action. -/
theorem mayBring_redress (o : NationalOptions) (rc : Option Date) (tc : Bool) (f : Date) :
    mayBring o .redress rc tc f = true := rfl

/-- Art. 8(4): once allowed, a later filing is also allowed. -/
theorem mayBring_mono (o : NationalOptions) (m : Measure) (rc : Option Date) (tc : Bool)
    {f f' : Date} (h : f.toDays ≤ f'.toDays) (hb : mayBring o m rc tc f = true) :
    mayBring o m rc tc f' = true := by
  cases m <;> simp only [mayBring] at * <;> try rfl
  cases hc : o.priorConsultation
  · rfl
  simp only [hc, ite_true] at *
  cases rc with
  | none => simp at hb
  | some r =>
    simp only [Bool.and_eq_true, decide_eq_true_eq] at *
    exact ⟨hb.1, by omega⟩

/-- Art. 8(4): the two weeks end 14 days after receipt. -/
theorem consultationLastDay_eq (r : Date) : consultationLastDay r = r.toDays + 14 := rfl

/-! ## Art. 9: redress, opt-in and opt-out -/

/-- Art. 9(2) and (3): the position of an individual consumer in a redress action. -/
structure ConsumerPosition where
  /-- Habitually resident in the Member State of the court or authority seised. -/
  residentInForum : Bool
  /-- Explicitly expressed the wish to be represented (opt-in). -/
  explicitOptIn : Bool
  /-- Expressed the wish not to be represented (opt-out). -/
  optedOut : Bool
  deriving Repr

/-- Art. 9(2) and (3): the consumer is represented and bound by the outcome. -/
def bound (o : NationalOptions) (c : ConsumerPosition) : Bool :=
  c.explicitOptIn || (c.residentInForum && o.optOut && !c.optedOut)

/-- Art. 9(3): a non-resident consumer is bound only by an explicit opt-in, whatever the
    national mechanism. -/
theorem nonResident_bound_iff (o : NationalOptions) (c : ConsumerPosition)
    (h : c.residentInForum = false) : bound o c = true ↔ c.explicitOptIn = true := by
  simp [bound, h]

/-- Art. 9(2): counterexample to "opt-in for everyone": under an opt-out mechanism a resident
    who stays silent is bound, a non-resident who stays silent is not. -/
theorem optOut_resident_vs_nonResident :
    bound { optOut := true } ⟨true, false, false⟩ = true ∧
    bound { optOut := true } ⟨false, false, false⟩ = false := by decide

/-- Art. 9(2): in an opt-in system silence never binds. -/
theorem optIn_silence (c : ConsumerPosition) (h : c.explicitOptIn = false) :
    bound {} c = false := by
  simp [bound, h]

/-- Art. 9(4): an earlier representation or claim, by cause of action and trader. -/
structure Claim where
  /-- The cause of action. -/
  cause : String
  /-- The trader sued. -/
  trader : String
  deriving DecidableEq, Repr

/-- Art. 9(4): a consumer already represented (explicitly or tacitly) in an action may not be
    represented in another action, nor sue individually, on the same cause against the same
    trader; nor be compensated twice. -/
def barredByEarlier (earlier : List Claim) (new : Claim) : Bool := earlier.contains new

/-- Art. 9(4): a different trader is not barred. -/
theorem other_trader_not_barred (cause t t' : String) (h : t ≠ t') :
    barredByEarlier [⟨cause, t⟩] ⟨cause, t'⟩ = false := by
  simp [barredByEarlier]
  exact fun h' => h h'.symm

/-! ## Art. 10: third-party funding -/

/-- Art. 10(1) and (2): funding of a redress action by a third party. -/
structure Funding where
  /-- Funded by a third party. -/
  thirdParty : Bool
  /-- Art. 10(2)(b): the defendant is a competitor of the funder. -/
  defendantIsCompetitor : Bool := false
  /-- Art. 10(2)(b): the funder depends on the defendant. -/
  funderDependsOnDefendant : Bool := false
  /-- Art. 10(2)(a): the entity's decisions, including on settlement, are unduly influenced. -/
  undueInfluence : Bool := false
  /-- Art. 10(1): conflict of interests, or diversion from the collective interests. -/
  conflictOrDiversion : Bool := false
  deriving Repr

/-- Art. 10(1) and (2): the funding complies. -/
def fundingCompliant (f : Funding) : Bool :=
  !f.thirdParty ||
    (!f.defendantIsCompetitor && !f.funderDependsOnDefendant && !f.undueInfluence &&
      !f.conflictOrDiversion)

/-- Art. 10(4): measures the court may take. -/
inductive FundingMeasure where
  /-- No measure needed. -/
  | none
  /-- Require the entity to refuse or change the funding. -/
  | changeFunding
  /-- If necessary, reject the entity's standing in this action. -/
  | rejectStanding
  deriving DecidableEq, Repr

/-- Art. 10(3) and (4): the court's response, where it has examined the funding after a
    justified doubt; `curable` records whether a change of funding suffices. -/
def fundingResponse (f : Funding) (curable : Bool) : FundingMeasure :=
  if fundingCompliant f then .none else if curable then .changeFunding else .rejectStanding

/-- Art. 10(3): the entity must disclose a financial overview of its sources of funds when
    justified doubts arise in a redress action. -/
def mustDiscloseFunding (m : Measure) (justifiedDoubt : Bool) : Bool :=
  m == .redress && justifiedDoubt

/-- Art. 10(2)(b): an action funded by the defendant's competitor never passes unchecked. -/
theorem competitor_funding_needs_measure (f : Funding) (c : Bool) (h1 : f.thirdParty = true)
    (h2 : f.defendantIsCompetitor = true) : fundingResponse f c ≠ .none := by
  unfold fundingResponse
  simp [fundingCompliant, h1, h2]
  cases c <;> simp

/-- Art. 10(4), last sentence: rejection of standing leaves the consumers' own claims in place;
    the consumer may still sue individually unless barred under Art. 9(4) by another action. -/
def consumerMaySueAfterRejection (earlierStillPending : List Claim) (claim : Claim) : Bool :=
  !barredByEarlier earlierStillPending claim

/-! ## Arts. 11 to 13: settlements, costs and information -/

/-- Art. 11(2): the findings on a proposed settlement. -/
structure Settlement where
  /-- Contrary to mandatory provisions of national law. -/
  contraryToMandatoryLaw : Bool
  /-- Includes conditions which cannot be enforced. -/
  unenforceable : Bool
  /-- Unfair (a ground only where national law provides). -/
  unfair : Bool
  deriving Repr

/-- Art. 11(2): the court approves the settlement. -/
def settlementApproved (o : NationalOptions) (s : Settlement) : Bool :=
  !s.contraryToMandatoryLaw && !s.unenforceable && !(o.refuseUnfairSettlements && s.unfair)

/-- Art. 11(3) and (4): the result of the scrutiny. -/
inductive SettlementOutcome where
  /-- Art. 11(4): binding on the entity, the trader and the consumers concerned. -/
  | binding
  /-- Art. 11(3): the court continues to hear the action. -/
  | actionContinues
  deriving DecidableEq, Repr

/-- Art. 11(3) and (4): outcome of the scrutiny. -/
def settlementOutcome (o : NationalOptions) (s : Settlement) : SettlementOutcome :=
  if settlementApproved o s then .binding else .actionContinues

/-- Art. 11(4): an individual consumer is bound by an approved settlement, unless national law
    lets consumers refuse and this one did. -/
def consumerBoundBySettlement (o : NationalOptions) (s : Settlement) (refused : Bool) : Bool :=
  settlementApproved o s && !(o.settlementOptOut && refused)

/-- Art. 11(2): an unfair settlement is approved where national law gives no such ground
    (counterexample to "unfair settlements are always refused"). -/
theorem unfair_settlement_default : settlementApproved {} ⟨false, false, true⟩ = true := rfl

/-- Art. 12: the parties to a redress action. -/
inductive Party where
  /-- The qualified entity. -/
  | qualifiedEntity
  /-- The trader. -/
  | trader
  deriving DecidableEq, Repr

/-- Art. 12(1): the unsuccessful party pays the successful party's costs. -/
def payer (winner : Party) : Party :=
  match winner with
  | .qualifiedEntity => .trader
  | .trader => .qualifiedEntity

/-- Art. 12(1): the payer is never the winner. -/
theorem payer_ne_winner (w : Party) : payer w ≠ w := by cases w <;> decide

/-- Art. 12(2) and (3): an individual consumer pays costs only in exceptional circumstances and
    only for costs caused by his intentional or negligent conduct. -/
def consumerPaysCosts (exceptional intentionalOrNegligent : Bool) : Bool :=
  exceptional && intentionalOrNegligent

/-- Art. 12(2): in ordinary circumstances consumers pay no costs. -/
theorem consumer_no_costs (b : Bool) : consumerPaysCosts false b = false := rfl

/-- Art. 13(3): the trader must inform consumers, at its expense, of a final decision or approved
    settlement, unless they are informed otherwise; national law may require a request of the
    entity. -/
def traderMustInform (o : NationalOptions) (decisionOrSettlement informedOtherwise
    requested : Bool) : Bool :=
  decisionOrSettlement && !informedOtherwise && (!o.informOnlyOnRequest || requested)

/-! ## Arts. 16 and 22(3): limitation periods -/

/-- Art. 16: the national form of the effect on limitation periods. -/
inductive LimitationMode where
  /-- The period stops running during the action. -/
  | suspension
  /-- The period starts again after the action. -/
  | interruption
  deriving DecidableEq, Repr

/-- Art. 22(3): the Directive requires the effect of Art. 16 only for infringements that
    occurred on or after 25 June 2023; earlier infringements keep the national rules. -/
def art16Required (pending : Bool) (infringement : Date) : Bool :=
  pending && decide (applicationDate.toDays ≤ infringement.toDays)

/-- Art. 22(3): infringements before 25 June 2023 are not covered by Art. 16. -/
theorem art16_not_before (p : Bool) (i : Date) (h : i.toDays < applicationDate.toDays) :
    art16Required p i = false := by
  simp [art16Required]; omega

/-- Art. 16(1) and (2): the day (as a day number) on which the consumer's limitation period
    expires, where it started on `start`, lasts `period` days, and a representative action was
    pending from `actionStart` to `actionEnd`. -/
def expiryDay (mode : LimitationMode) (start period actionStart actionEnd : Nat) : Nat :=
  if actionStart < start + period then
    match mode with
    | .suspension => start + period + (actionEnd - actionStart)
    | .interruption => actionEnd + period
  else start + period

/-- Art. 16: a consumer whose period was running when the action started is not time-barred
    when the action ends, under either national form. -/
theorem not_barred_after_action (mode : LimitationMode) (start period aS aE : Nat)
    (h1 : aS < start + period) (h2 : aS ≤ aE) (hp : 0 < period) :
    aE < expiryDay mode start period aS aE := by
  unfold expiryDay
  simp only [h1, ite_true]
  cases mode <;> dsimp only <;> omega

/-- Art. 16: the effect never shortens the period. -/
theorem expiry_not_earlier (mode : LimitationMode) (start period aS aE : Nat) (h0 : start ≤ aS)
    (h2 : aS ≤ aE) :
    start + period ≤ expiryDay mode start period aS aE := by
  unfold expiryDay
  split
  · cases mode <;> dsimp only <;> omega
  · exact Nat.le_refl _

end EuLaw.Consumer.RepresentativeActions
