import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) 2021/1058 on the European Regional Development Fund and the Cohesion Fund

Source: Regulation (EU) 2021/1058 of the European Parliament and of the Council of 24 June 2021
on the European Regional Development Fund and on the Cohesion Fund, OJ L 231, 30.6.2021, p. 60,
consolidated version 02021R1058-20250920 retrieved from CELLAR on 10 December 2026
(<http://publications.europa.eu/resource/celex/02021R1058-20250920>), with the amending acts
32024R0795, 32024R3236 and 32025R1914 checked in CELLAR.

## Legal status on 10 December 2026

* In force (since 1 July 2021, Art. 18: day following publication on 30 June 2021) and
  applicable to the 2021-2027 programming period. Article 15 keeps Regulations (EU)
  No 1300/2013 (Cohesion Fund) and No 1301/2013 (ERDF) applicable to 2014-2020 programmes.
* Amended three times (CELLAR lists exactly these amending acts and the consolidated versions
  20240301, 20241224 and 20250920, the last one being current):
  * M1: Regulation (EU) 2024/795 (STEP), OJ L of 29.2.2024, in force 1 March 2024: specific
    objectives (a)(vi) and (b)(ix), Art. 3(1a), Art. 5(3a).
  * M2: Regulation (EU) 2024/3236 (RESTORE, natural disasters), OJ L of 23.12.2024, in force
    24 December 2024: specific objective (b)(x), Art. 3(1b).
  * M3: Regulation (EU) 2025/1914 (mid-term review), OJ L of 19.9.2025, in force 20 September
    2025: specific objectives (a)(vii), (b)(v) as replaced, (b)(xi), (b)(xii), (c)(iii),
    (d)(vii), (e)(iii), (e)(iv), Art. 3(1c), 3(5), 4(10) as replaced, 5(2)(e) to (g),
    5(10), 5(11), Art. 7a, 12(4).
* No amendment adopted in 2026 was found (CELLAR, web search). Pending, not modelled: the
  Commission proposals of July 2025 for the 2028-2034 multiannual financial framework, which
  would replace shared-management cohesion funding by National and Regional Partnership Plans
  and a separate ERDF/Interreg instrument; they were still under negotiation in 2026.
* Article 17: review by the Parliament and the Council by 31 December 2027.

## Corrections to the task brief

* Cohesion Fund eligibility (GNI per capita below 90 % of the EU-27 average, 2015-2017, in PPS)
  and the outermost regions' additional allocation are not in Regulation 2021/1058 but in the
  Common Provisions Regulation (EU) 2021/1060 (CPR): Art. 108(3) and 108(4) (list adopted by
  Commission Implementing Decision (EU) 2021/1130, Annex IV: 15 Member States), Art. 110(1)(e)
  (EUR 1 927 737 321 in the consolidated CPR 02021R1060-20260701, of which EUR 472 980 447 for
  the ESF+ under Art. 110(2)) and Annex XXVI point 9 (aid intensity EUR 40 per inhabitant per
  year). They are modelled here as the CPR rules that Regulation 2021/1058 relies on
  (Arts. 4(4), 4(7), 7(2), 14).
* Article 4 has a "85 %" rule only for group 1 (PO 1 and PO 2 together); the "25 %" figure is
  the PO 1 minimum for group 3; every group must allocate at least 30 % to PO 2.

## Provisions modelled

* Arts. 1 to 3: funds, goals, the five policy objectives and all 37 specific objectives with the
  act that introduced them; Cohesion Fund limited to PO 2 and PO 3 (Art. 3(3)); dedicated
  priorities and exceptional pre-financing (Art. 3(1a): 30 % or 20 %; 3(1b): 25 %; 3(1c):
  20 %), co-financing derogations (100 % for STEP, 95 % for disasters, +10 points capped at
  100 % for the 2025 objectives), the RESTORE rules (disaster window, 12-week recognition,
  six-month submission or 25 June 2025, 10 % ceiling).
* Art. 4: the three GNI groups and their overrides (outermost regions and island Cohesion Fund
  Member States in group 3), category of region (CPR Art. 108(2)), the minima of Art. 4(6), the
  Cohesion Fund excess of Art. 4(7), the 40 % and 50 % counting of Art. 4(8) and 4(9) with their
  caps, the flexible counting of Art. 4(10), the permitted directions of inter-category counting,
  no reassessment after decommitment or financial correction (Art. 4(11)), exclusions
  (Arts. 4(12), 14(1)).
* Art. 5: the scope list, productive investment in large enterprises (Art. 5(2)(a) to (g), with
  Art. 14(4)), working capital (5(6)), InvestEU EUR 50 million (5(10)).
* Art. 6: Cohesion Fund scope. Art. 7: exclusions with their exceptions, the fossil fuel limits
  (1,55 %, 1 %, 0,2 %), the selection deadline of 31 December 2025, housing and OCTs.
* Art. 7a: additional pre-financing 1,5 % or 9,5 % in 2026, the 10 % threshold (7 % for single
  national programmes for the extension), eligibility end 31 December 2030 instead of
  31 December 2029, final accounting year, +10 points co-financing for regions bordering Russia,
  Belarus or Ukraine, the climate contribution transfer (37 % and 30 %).
* Art. 8 and Annex II: output baselines at zero, cumulative 2024 milestones and 2029 targets,
  the core performance indicators (CCO and CCR) per specific objective.
* Art. 11: sustainable urban development, at least 8 %. Arts. 12 and 13: European Urban
  Initiative (EUR 400 million, CPR Art. 110(4)), Interregional Innovation Investments (EUR 500
  million, CPR Art. 110(1)(f), equal strands, up to 2 % for learning). Art. 14: outermost regions.
  Art. 16: delegated acts (two months plus two). Art. 18: entry into force.
* CPR context: Cohesion Fund eligibility and list, region categories, Art. 110(1) amounts
  (checked to sum to the total), Art. 112(3) co-financing ceilings.

## Arithmetic and assumptions

* Amounts are natural numbers of euros. Percentages are basis points (1 % = 100 bp); ratios to
  the EU average are also in basis points (90 % = 9000). Thresholds are checked without
  division: "at least p bp of x" is `10000 * a ≥ p * x`.
* Art. 4(8) and 4(9): counted amounts are compared after scaling every amount by 100 000, so the
  40 % and 50 % factors and the caps are exact.
* Group 1 has no separate PO 1 minimum; for the cap of Art. 4(8) ("40 % of the minimum
  thematic concentration requirements for PO 1") the implied PO 1 minimum of group 1 is taken
  as 85 % - 30 % = 55 %. This is an interpretation; the other reading (no cap) is not modelled.
* Art. 4(7): the Cohesion Fund excess counts towards PO 2 (third subparagraph) and is added to
  the numerator only, not to the ERDF total.
* Deadlines expressed "within" a period are computed with Reg. 1182/71 Art. 3(2), without the
  Art. 3(4) extension to the next working day.
* Facts such as whether a disaster was recognised, a programme covers the whole territory or a
  region borders Russia, Belarus or Ukraine are inputs.

Not modelled: Annex I output and result indicators in full (only the Annex II core set), the
content of Arts. 9 and 10 (integrated territorial development, disadvantaged areas), the
governance of the European Urban Initiative and the expert group of Art. 13(6), Art. 3(5)
security derogations beyond a flag.
-/

namespace EuLaw.Regional.ERDF

open EuLaw.Time
open EuLaw.Institutions (MemberState)
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates -/

/-- Publication of Regulation 2021/1058 in the OJ: 30 June 2021. -/
def publication : Date := ⟨2021, 6, 30⟩

/-- Art. 18: entry into force on the day following publication, 1 July 2021. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- The amending acts of Regulation 2021/1058. -/
inductive Amendment where
  /-- The original text. -/
  | base
  /-- M1: Regulation (EU) 2024/795 (STEP). -/
  | step
  /-- M2: Regulation (EU) 2024/3236 (natural disasters). -/
  | restore
  /-- M3: Regulation (EU) 2025/1914 (mid-term review). -/
  | midTerm
  deriving DecidableEq, Repr

/-- OJ publication date of each act. -/
def Amendment.published : Amendment → Date
  | .base => publication
  | .step => ⟨2024, 2, 29⟩
  | .restore => ⟨2024, 12, 23⟩
  | .midTerm => ⟨2025, 9, 19⟩

/-- Each act enters into force on the day following its publication. -/
def Amendment.inForce (a : Amendment) : Date := entryIntoForce a.published (some .dayFollowing)

/-! ## Policy objectives and specific objectives (Art. 3) -/

/-- Art. 5(1) CPR, Art. 3(1): the five policy objectives. -/
inductive PO where
  | po1 | po2 | po3 | po4 | po5
  deriving DecidableEq, Repr

/-- Art. 3(1): the specific objectives, named by point of the first subparagraph. -/
inductive SO where
  | a1 | a2 | a3 | a4 | a5 | a6 | a7
  | b1 | b2 | b3 | b4 | b5 | b6 | b7 | b8 | b9 | b10 | b11 | b12
  | c1 | c2 | c3
  | d1 | d2 | d3 | d4 | d5 | d6 | d7
  | e1 | e2 | e3 | e4
  deriving DecidableEq, Repr

/-- All specific objectives in force on 10 December 2026. -/
def SO.all : List SO :=
  [.a1, .a2, .a3, .a4, .a5, .a6, .a7, .b1, .b2, .b3, .b4, .b5, .b6, .b7, .b8, .b9, .b10, .b11,
   .b12, .c1, .c2, .c3, .d1, .d2, .d3, .d4, .d5, .d6, .d7, .e1, .e2, .e3, .e4]

/-- The policy objective of each specific objective. -/
def SO.po : SO → PO
  | .a1 | .a2 | .a3 | .a4 | .a5 | .a6 | .a7 => .po1
  | .b1 | .b2 | .b3 | .b4 | .b5 | .b6 | .b7 | .b8 | .b9 | .b10 | .b11 | .b12 => .po2
  | .c1 | .c2 | .c3 => .po3
  | .d1 | .d2 | .d3 | .d4 | .d5 | .d6 | .d7 => .po4
  | .e1 | .e2 | .e3 | .e4 => .po5

/-- The act that inserted each specific objective ((b)(v) is in the original text, with its
    wording replaced by Regulation 2025/1914). -/
def SO.origin : SO → Amendment
  | .a6 | .b9 => .step
  | .b10 => .restore
  | .a7 | .b11 | .b12 | .c3 | .d7 | .e3 | .e4 => .midTerm
  | _ => .base

/-- Whether a specific objective exists in the Regulation on a given day. -/
def SO.existsOn (s : SO) (d : Date) : Bool := decide (s.origin.inForce ≤ d)

/-- Art. 3(1a): STEP objectives, programmed under dedicated priorities. -/
def SO.isStep (s : SO) : Bool := s == .a6 || s == .b9

/-- Art. 3(1c): objectives of Regulation 2025/1914 programmed under dedicated priorities
    ((a)(vii), (b)(v), (b)(xi), (b)(xii), (c)(iii), (d)(vii), (e)(iii), (e)(iv)). -/
def SO.isMidTerm (s : SO) : Bool :=
  [SO.a7, .b5, .b11, .b12, .c3, .d7, .e3, .e4].contains s

/-- Art. 3(1b): the natural disaster reconstruction objective. -/
def SO.isDisaster (s : SO) : Bool := s == .b10

/-- Arts. 3(1a), 3(1b), 3(1c), 4(8), 4(9): objectives that must be programmed under a
    dedicated priority. -/
def SO.dedicatedPriority (s : SO) : Bool :=
  s.isStep || s.isMidTerm || s.isDisaster || s == .a5 || s == .b8

/-- Art. 7a(2): objectives whose dedicated priorities count for the 10 % threshold. -/
def SO.countsForThreshold (s : SO) : Bool := s.isStep || s.isMidTerm

/-- Art. 4(10): objectives whose amounts may be counted towards PO 1 or PO 2 or split. -/
def SO.flexibleConcentration (s : SO) : Bool := s.isStep || s.isMidTerm

/-- The two funds of the Regulation. -/
inductive Fund where
  | erdf | cohesionFund
  deriving DecidableEq, Repr

/-- Art. 3(1) and 3(3): which fund may support a specific objective. The Cohesion Fund supports
    PO 2 and PO 3, within the scope of Arts. 6 and 7 (checked separately). -/
def mayTarget : Fund → SO → Bool
  | .erdf, _ => true
  | .cohesionFund, s => s.po == .po2 || s.po == .po3

/-- Art. 3(3): the Cohesion Fund never supports PO 1, PO 4 or PO 5. -/
theorem cf_only_po2_po3 (s : SO) (h : mayTarget .cohesionFund s = true) :
    s.po = .po2 ∨ s.po = .po3 := by
  cases s <;> simp_all [mayTarget, SO.po]

/-- Art. 3(1)(e), second subparagraph: PO 5 support goes through territorial or local
    development strategies (CPR Art. 28(a) to (c)). -/
def po5DeliveryOk (throughStrategy : Bool) : Bool := throughStrategy

/-- Art. 3(2): under PO 5 a Member State may also support operations that could be funded under
    PO 1 to PO 4. -/
def po5MayCover (s : SO) : Bool := s.po != .po5

/-! ## Exceptional pre-financing and co-financing derogations (Art. 3(1a) to (1c)) -/

/-- Art. 3(1a): exceptional one-off pre-financing for STEP priorities, in basis points: 30 % if
    the amendment was submitted by 31 March 2025, 20 % if by 31 December 2025, none later. -/
def stepPreFinancingBp (submitted : Date) : Nat :=
  if submitted ≤ ⟨2025, 3, 31⟩ then 3000
  else if submitted ≤ ⟨2025, 12, 31⟩ then 2000
  else 0

/-- Art. 3(1c): 20 % for the 2025 objectives if submitted by 31 December 2025. -/
def midTermPreFinancingBp (submitted : Date) : Nat :=
  if submitted ≤ ⟨2025, 12, 31⟩ then 2000 else 0

/-- Art. 3(1b), fourth subparagraph: 25 % of the allocation, and 25 % of any later increase. -/
def disasterPreFinancingBp : Nat := 2500

/-- Amount of a pre-financing at `bp` on an allocation, rounded down. -/
def preFinancing (bp allocation : Nat) : Nat := allocation * bp / 10000

/-- Arts. 3(1a), (1b), (1c): the exceptional pre-financing is paid within 60 days of the
    decision approving the programme amendment (day number of the last day). -/
def preFinancingPaymentDue (decision : Date) : Nat :=
  (Reg1182_71.Period.days 60).lastDay decision

/-- Earlier submission never lowers the STEP pre-financing. -/
theorem stepPreFinancing_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    stepPreFinancingBp d₂ ≤ stepPreFinancingBp d₁ := by
  unfold stepPreFinancingBp
  have : ∀ e : Date, d₂ ≤ e → d₁ ≤ e := fun e he =>
    Nat.le_trans (show d₁.toDays ≤ d₂.toDays from h) he
  by_cases h1 : d₂ ≤ (⟨2025, 3, 31⟩ : Date)
  · simp [h1, this _ h1]
  · by_cases h2 : d₂ ≤ (⟨2025, 12, 31⟩ : Date)
    · simp only [h1, h2, ite_false, ite_true]
      by_cases h3 : d₁ ≤ (⟨2025, 3, 31⟩ : Date) <;> simp [h3, this _ h2]
    · simp [h1, h2]

/-- Art. 112(3) CPR: maximum co-financing rates of the Investment for jobs and growth goal, by
    category of region (outermost regions as less developed), and 85 % for the Cohesion Fund. -/
inductive RateCategory where
  | lessDeveloped
  /-- Transition region classified as less developed in 2014-2020. -/
  | transitionFormerLess
  | transition
  /-- More developed region that was a transition region or below 100 % in 2014-2020. -/
  | moreDevelopedFormerTransition
  | moreDeveloped
  | outermost
  | cohesionFund
  deriving DecidableEq, Repr

/-- Art. 112(3) CPR, in basis points. -/
def baseCoFinancingBp : RateCategory → Nat
  | .lessDeveloped | .outermost | .cohesionFund => 8500
  | .transitionFormerLess => 7000
  | .transition => 6000
  | .moreDevelopedFormerTransition => 5000
  | .moreDeveloped => 4000

/-- Art. 3(1c) last subparagraph and Art. 7a(10): ten percentage points more, not above 100 %. -/
def plusTenPoints (rate : Nat) : Nat := min (rate + 1000) 10000

/-- Maximum co-financing rate of a dedicated priority for a specific objective (Art. 3(1a): 100 %
    for STEP; 3(1b): 95 % for disasters; 3(1c): +10 points). -/
def maxCoFinancingBp (s : SO) (c : RateCategory) : Nat :=
  if s.isStep then 10000
  else if s.isDisaster then 9500
  else if s.isMidTerm then plusTenPoints (baseCoFinancingBp c)
  else baseCoFinancingBp c

/-- No co-financing rate exceeds 100 %. -/
theorem maxCoFinancing_le (s : SO) (c : RateCategory) : maxCoFinancingBp s c ≤ 10000 := by
  unfold maxCoFinancingBp plusTenPoints
  cases c <;> split <;> (try split) <;> (try split) <;> simp [baseCoFinancingBp] <;> omega

/-- The derogations never lower the CPR ceiling. -/
theorem maxCoFinancing_ge_base (s : SO) (c : RateCategory) :
    baseCoFinancingBp c ≤ maxCoFinancingBp s c := by
  unfold maxCoFinancingBp plusTenPoints
  cases c <;> split <;> (try split) <;> (try split) <;> simp [baseCoFinancingBp] <;> omega

/-! ### Natural disasters (Art. 3(1)(b)(x), 3(1b)) -/

/-- A natural disaster, as relevant for Art. 3(1b). -/
structure Disaster where
  /-- Date of the first occurrence of damage. -/
  firstDamage : Date
  /-- Above the thresholds of Art. 2(2) or (3) of Reg. 2012/2002 (major or regional disaster). -/
  aboveSolidarityFundThreshold : Bool
  /-- Recognised by a competent public authority, and on which date. -/
  recognised : Option Date
  deriving Repr

/-- Art. 3(1)(b)(x): the disaster must occur between 1 January 2024 and 31 December 2025. -/
def Disaster.inWindow (x : Disaster) : Bool :=
  decide ((⟨2024, 1, 1⟩ : Date) ≤ x.firstDamage) && decide (x.firstDamage ≤ ⟨2025, 12, 31⟩)

/-- Art. 3(1b), first and second subparagraphs: a disaster below the Solidarity Fund thresholds
    counts if recognised by a competent authority; if it occurred after 24 December 2024, the
    recognition must come within 12 weeks of the first damage. -/
def Disaster.qualifies (x : Disaster) : Bool :=
  x.inWindow &&
  (x.aboveSolidarityFundThreshold ||
    match x.recognised with
    | none => false
    | some r =>
      if (⟨2024, 12, 24⟩ : Date) < x.firstDamage then
        decide (r.toDays ≤ (Reg1182_71.Period.weeks 12).lastDay x.firstDamage)
      else true)

/-- Art. 3(1b), third subparagraph: the programme amendment must be submitted within six months
    of the first damage, or by 25 June 2025 for a disaster before 24 December 2024. Day number of
    the last day. -/
def Disaster.submissionDeadline (x : Disaster) : Nat :=
  if x.firstDamage < ⟨2024, 12, 24⟩ then (⟨2025, 6, 25⟩ : Date).toDays
  else (Reg1182_71.Period.months 6).lastDay x.firstDamage

/-- Art. 3(1b), third subparagraph: the disaster objective and the ESF+ disaster priorities
    (Art. 12b Reg. 2021/1057) together at most 10 % of the initial ESF+ and ERDF allocation. -/
def disasterCeilingOk (erdfDisaster esfDisaster initialEsfErdf : Nat) : Bool :=
  10 * (erdfDisaster + esfDisaster) ≤ initialEsfErdf

/-- Art. 3(1b), eighth subparagraph: other Union or national support and insurance are deducted
    from the expenditure declared. -/
def disasterDeclarable (expenditure otherSupport : Nat) : Nat := expenditure - otherSupport

/-- Art. 3(1b), last subparagraph: by derogation from Art. 63(6) CPR, completed operations may be
    selected if they respond to a qualifying disaster. -/
def completedOperationSelectable (respondsToQualifyingDisaster : Bool) : Bool :=
  respondsToQualifyingDisaster

/-! ## Thematic concentration (Art. 4) -/

/-- Art. 4(4): groups of Member States by GNI ratio. -/
inductive Group where
  | g1 | g2 | g3
  deriving DecidableEq, Repr

/-- Art. 4(4), first subparagraph: classification by GNI per capita in PPS (2015-2017) relative
    to the EU-27 average, in basis points (100 % = 10000). -/
def groupOfRatio (gniBp : Nat) : Group :=
  if 10000 ≤ gniBp then .g1 else if 7500 ≤ gniBp then .g2 else .g3

/-- Art. 4(4), third and fourth subparagraphs: programmes for the outermost regions and
    programmes of island Member States receiving Cohesion Fund support are in group 3. -/
def programmeGroup (gniBp : Nat) (outermostProgramme islandCfState : Bool) : Group :=
  if outermostProgramme || islandCfState then .g3 else groupOfRatio gniBp

/-- CPR Art. 108(2): categories of region by GDP per capita in PPS (2015-2017) relative to the
    EU-27 average: less than 75 %, between 75 % and 100 %, above 100 %. -/
inductive Category where
  | moreDeveloped | transition | lessDeveloped
  deriving DecidableEq, Repr

/-- CPR Art. 108(2), with the boundaries 75 % and 100 % in the transition category. -/
def categoryOfRatio (gdpBp : Nat) : Category :=
  if gdpBp < 7500 then .lessDeveloped else if gdpBp ≤ 10000 then .transition else .moreDeveloped

/-- Art. 4(6): the regimes are aligned: group 1 with more developed regions, group 2 with
    transition regions, group 3 with less developed regions. -/
def Category.group : Category → Group
  | .moreDeveloped => .g1
  | .transition => .g2
  | .lessDeveloped => .g3

/-- Art. 4(6) minima in basis points: combined PO 1 + PO 2 (group 1 only), PO 1, PO 2. -/
structure Minima where
  po12 : Nat
  po1 : Nat
  po2 : Nat
  deriving DecidableEq, Repr

/-- Art. 4(6)(a) to (c). -/
def minima : Group → Minima
  | .g1 => ⟨8500, 0, 3000⟩
  | .g2 => ⟨0, 4000, 3000⟩
  | .g3 => ⟨0, 2500, 3000⟩

/-- PO 1 minimum used for the cap of Art. 4(8): the explicit one, or for group 1 the implied
    85 % - 30 % = 55 % (assumption, see module docstring). -/
def po1CapBase (g : Group) : Nat :=
  let m := minima g
  if m.po1 = 0 then m.po12 - m.po2 else m.po1

/-- Every group must put at least 30 % into PO 2. -/
theorem po2_floor_uniform (g : Group) : (minima g).po2 = 3000 := by cases g <;> rfl

/-- ERDF resources (other than technical assistance) of a Member State or category, by
    destination, for the purposes of Art. 4. -/
structure Allocation where
  /-- Total ERDF resources other than technical assistance (Art. 4(1)). -/
  total : Nat
  /-- PO 1 resources other than (a)(v) and the flexible objectives. -/
  po1Other : Nat
  /-- Resources under (a)(v), digital connectivity (Art. 4(8)). -/
  broadband : Nat
  /-- PO 2 resources other than (b)(viii) and the flexible objectives. -/
  po2Other : Nat
  /-- Resources under (b)(viii), urban mobility (Art. 4(9)). -/
  urbanMobility : Nat
  /-- Flexible objectives (Art. 4(10)) counted towards PO 1. -/
  flexToPo1 : Nat
  /-- Flexible objectives counted towards PO 2. -/
  flexToPo2 : Nat
  /-- Cohesion Fund excess taken into account for PO 2 (Art. 4(7)). -/
  cfExcess : Nat
  deriving Repr

/-- Art. 4(7): Cohesion Fund resources for PO 2 (excluding (b)(viii)) above 50 % of the total
    Cohesion Fund resources (other than technical assistance, after the CEF transfer). -/
def cfExcess (cfTotal cfPo2 : Nat) : Nat := cfPo2 - cfTotal / 2

/-- Art. 4(7), second subparagraph: at category level, the excess is split pro rata to
    population (rounded down). -/
def cfExcessShare (excess popCategory popTotal : Nat) : Nat := excess * popCategory / popTotal

/-- PO 1 resources counted, scaled by 100 000: 40 % of (a)(v), capped at 40 % of the PO 1
    minimum (Art. 4(8)). -/
def scaledPo1 (g : Group) (a : Allocation) : Nat :=
  100000 * (a.po1Other + a.flexToPo1) + min (40000 * a.broadband) (4 * po1CapBase g * a.total)

/-- PO 2 resources counted, scaled by 100 000: 50 % of (b)(viii), capped at 50 % of the PO 2
    minimum (Art. 4(9)), plus the Cohesion Fund excess (Art. 4(7)). -/
def scaledPo2 (g : Group) (a : Allocation) : Nat :=
  100000 * (a.po2Other + a.flexToPo2 + a.cfExcess) +
    min (50000 * a.urbanMobility) (5 * (minima g).po2 * a.total)

/-- Art. 4(6): compliance with the thematic concentration minima. -/
def complies (g : Group) (a : Allocation) : Bool :=
  let m := minima g
  decide (10 * m.po12 * a.total ≤ scaledPo1 g a + scaledPo2 g a) &&
  decide (10 * m.po1 * a.total ≤ scaledPo1 g a) &&
  decide (10 * m.po2 * a.total ≤ scaledPo2 g a)

/-- Art. 4(8): broadband alone can never meet more than 40 % of the PO 1 minimum. -/
theorem broadband_cap (g : Group) (a : Allocation) :
    scaledPo1 g a ≤ 100000 * (a.po1Other + a.flexToPo1) + 4 * po1CapBase g * a.total := by
  unfold scaledPo1; omega

/-- Art. 4(9): urban mobility alone can never meet more than 50 % of the PO 2 minimum. -/
theorem urbanMobility_cap (g : Group) (a : Allocation) :
    scaledPo2 g a ≤ 100000 * (a.po2Other + a.flexToPo2 + a.cfExcess) +
      5 * (minima g).po2 * a.total := by
  unfold scaledPo2; omega

/-- Moving flexible amounts (Art. 4(10)) from PO 1 to PO 2 preserves the combined total. -/
theorem flex_split_neutral (g : Group) (a : Allocation) (k : Nat) (hk : k ≤ a.flexToPo1) :
    scaledPo1 g { a with flexToPo1 := a.flexToPo1 - k } +
      scaledPo2 g { a with flexToPo2 := a.flexToPo2 + k } =
    scaledPo1 g a + scaledPo2 g a := by
  unfold scaledPo1 scaledPo2; simp only; omega

/-- More PO 1 resources never break compliance. -/
theorem complies_mono_po1 (g : Group) (a : Allocation) (k : Nat) (h : complies g a = true) :
    complies g { a with po1Other := a.po1Other + k } = true := by
  unfold complies scaledPo1 scaledPo2 at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- The Art. 4(6) minima of group 3 are strictly lower for PO 1 than those of group 2. -/
theorem group3_lighter : (minima .g3).po1 < (minima .g2).po1 := by decide

/-- Rank of a group by prosperity: group 3 is 0, group 2 is 1, group 1 is 2. -/
def Group.rank : Group → Nat
  | .g3 => 0
  | .g2 => 1
  | .g1 => 2

/-- Art. 4(4): a higher GNI ratio never moves a Member State to a lighter group. -/
theorem groupOfRatio_mono {x y : Nat} (h : x ≤ y) :
    (groupOfRatio x).rank ≤ (groupOfRatio y).rank := by
  unfold groupOfRatio
  split <;> split <;> (try split) <;> (try split) <;> simp [Group.rank] <;> omega

/-- Art. 4(4): outermost programmes are in group 3 whatever the GNI ratio. -/
theorem outermost_group3 (gni : Nat) (i : Bool) : programmeGroup gni true i = .g3 := by
  simp [programmeGroup]

/-- Art. 4(3): level chosen in the Partnership Agreement, for the whole period. -/
inductive Level where
  | national | categoryOfRegion
  deriving DecidableEq, Repr

/-- Art. 4(10), second and third subparagraphs: at category level, surplus amounts of the
    flexible objectives may be counted in another category only from more developed or
    transition regions to less developed regions, or from more developed to transition. -/
def interCategoryCountingOk : Category → Category → Bool
  | .moreDeveloped, .transition => true
  | .moreDeveloped, .lessDeveloped => true
  | .transition, .lessDeveloped => true
  | _, _ => false

/-- Art. 4(10): surpluses never flow out of less developed regions nor into more developed. -/
theorem interCategory_direction (f t : Category) (h : interCategoryCountingOk f t = true) :
    f ≠ .lessDeveloped ∧ t ≠ .moreDeveloped := by
  cases f <;> cases t <;> simp_all [interCategoryCountingOk]

/-- Why an ERDF allocation changes. -/
inductive Change where
  | transferBetweenPriorities | transferBetweenProgrammes | midTermReview
  | decommitment | financialCorrection
  deriving DecidableEq, Repr

/-- Arts. 4(10), 4(11), 11(3), 11(4): whether compliance with thematic concentration and the
    8 % urban share is re-assessed after the change. -/
def reassessed : Change → Bool
  | .decommitment | .financialCorrection => false
  | _ => true

/-- ERDF resources that are outside thematic concentration. -/
inductive Resource where
  | ordinary
  | technicalAssistance
  /-- Art. 4(12): additional funding for northern sparsely populated regions. -/
  | nspaAdditional
  /-- Art. 14(1): specific additional allocation for outermost regions. -/
  | outermostAdditional
  deriving DecidableEq, Repr

/-- Arts. 4(1), 4(12), 14(1): resources subject to thematic concentration. -/
def subjectToConcentration (r : Resource) : Bool := r == .ordinary

/-! ## Sustainable urban development (Art. 11) -/

/-- Art. 11(2): at least 8 % of national ERDF resources (other than technical assistance) under
    the Investment for jobs and growth goal go to sustainable urban development. -/
def urbanShareOk (sud total : Nat) : Bool := 100 * total ≤ 1250 * sud

/-- The 8 % rule stated directly. -/
theorem urbanShareOk_iff (sud total : Nat) : urbanShareOk sud total = true ↔ 8 * total ≤ 100 * sud := by
  unfold urbanShareOk; simp only [decide_eq_true_eq]; omega

/-- Art. 11(2): sustainable urban development is delivered through CPR Art. 28 forms: integrated
    territorial investment, community-led local development, or another territorial tool. -/
inductive UrbanForm where
  | iti | clld | otherTerritorialTool
  deriving DecidableEq, Repr

/-! ## Scope of the ERDF (Art. 5) -/

/-- Art. 5(1): what the ERDF supports. -/
inductive Activity where
  | infrastructure | appliedResearch | accessToServices | productiveSme | equipmentSoftware
  | networking | informationStudies | technicalAssistance
  deriving DecidableEq, Repr

/-- A productive investment in an enterprise other than an SME (Art. 5(2)). -/
structure LargeInvestment where
  /-- (a) cooperation with SMEs in R&I under (a)(i). -/
  rdiCooperationWithSmes : Bool := false
  /-- (b) primarily energy efficiency or renewables under (b)(i), (b)(ii). -/
  energyEfficiencyOrRenewables : Bool := false
  /-- (c) small mid-cap or mid-cap through financial instruments. -/
  midCapThroughFinancialInstruments : Bool := false
  /-- (d) small mid-cap in R&I under (a)(i). -/
  smallMidCapRdi : Bool := false
  /-- (e) contributes to (a)(vi), (a)(vii) or (b)(ix). -/
  stepOrDefence : Bool := false
  /-- (f) part of an approved IPCEI. -/
  ipcei : Bool := false
  /-- (g) industrial adjustment linked to decarbonisation. -/
  decarbonisation : Bool := false
  /-- Category of the region where the investment is made. -/
  category : Category
  /-- Member State GDP per capita (PPS, 2015-2017) below the EU-27 average. -/
  stateBelowAverageGdp : Bool := false
  /-- Art. 14(4): in an outermost region. -/
  outermost : Bool := false
  deriving Repr

/-- Art. 5(2)(e) and (g): the regional condition (less developed or transition regions, or more
    developed regions of Member States below the EU-27 average GDP per capita). -/
def LargeInvestment.regionalCondition (x : LargeInvestment) : Bool :=
  x.category != .moreDeveloped || x.stateBelowAverageGdp

/-- Art. 5(2) and Art. 14(4): whether the ERDF may support the investment. -/
def LargeInvestment.eligible (x : LargeInvestment) : Bool :=
  x.outermost || x.rdiCooperationWithSmes || x.energyEfficiencyOrRenewables ||
  x.midCapThroughFinancialInstruments || x.smallMidCapRdi ||
  (x.stepOrDefence && x.regionalCondition) || x.ipcei ||
  (x.decarbonisation && x.regionalCondition)

/-- Art. 5(2)(e): a STEP investment in a large firm in a more developed region of a Member State
    above the average GDP is not eligible on that ground alone. -/
theorem step_rich_region_excluded :
    LargeInvestment.eligible { stepOrDefence := true, category := .moreDeveloped } = false := by
  decide

/-- Art. 5(6), 5(7): working capital grants for SMEs only during a period authorised by a
    Commission implementing decision for exceptional or unusual circumstances (Art. 20 CPR). -/
def workingCapitalOk (sme : Bool) (authorisedFrom authorisedTo : Option Date) (d : Date) : Bool :=
  sme && match authorisedFrom, authorisedTo with
    | some f, some t => decide (f ≤ d) && decide (d ≤ t)
    | _, _ => false

/-- Art. 5(10): contributions to the InvestEU Member State compartment counted cumulatively
    (outside the CPR Art. 14 ceilings) must not exceed EUR 50 million in total. -/
def investEUCumulativeOk (totalTransfers : Nat) : Bool := totalTransfers ≤ 50000000

/-! ## Scope of the Cohesion Fund (Art. 6) and exclusions (Art. 7) -/

/-- Art. 6(1): what the Cohesion Fund supports. -/
inductive CfActivity where
  | environment | tenT | technicalAssistance | informationStudies
  /-- Anything else (e.g. R&I, SME support, social infrastructure). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1). -/
def cfSupports (a : CfActivity) : Bool := a != .other

/-- Art. 7(1): the excluded categories. -/
inductive Excluded where
  /-- (a) decommissioning or construction of nuclear power stations. -/
  | nuclear
  /-- (b) reducing emissions of ETS Annex I activities. -/
  | etsEmissions
  /-- (c) tobacco. -/
  | tobacco
  /-- (d) undertakings in difficulty, unless de minimis or temporary crisis State aid. -/
  | undertakingInDifficulty (deMinimisOrTemporary : Bool)
  /-- (e) airport infrastructure. Exception: outermost regions, or existing regional airports for
      environmental mitigation or safety, security and SESAR ATM systems. -/
  | airport (outermost existingRegionalForMitigationOrSafety : Bool)
  /-- (f) landfill. Exception: outermost regions (justified), or decommissioning, reconverting or
      making safe without capacity increase. -/
  | landfill (outermostJustified closureWithoutCapacityIncrease : Bool)
  /-- (g) residual waste treatment capacity. Exception: outermost (justified), material
      recovery for circular economy. -/
  | residualWaste (outermostJustified materialRecovery : Bool)
  /-- (h) fossil fuels. Exceptions: (i) coal-to-gas heating replacements, (ii) gas networks ready
      for renewable and low carbon gases, (iii) clean vehicles for public purposes and civil
      protection and fire-service vehicles. -/
  | fossil (exception : Option Nat)
  deriving DecidableEq, Repr

/-- Art. 7(1): whether an investment in the category may be supported. -/
def notExcluded : Excluded → Bool
  | .nuclear | .etsEmissions | .tobacco => false
  | .undertakingInDifficulty e => e
  | .airport o r => o || r
  | .landfill o c => o || c
  | .residualWaste o m => o || m
  | .fossil (some n) => n == 1 || n == 2 || n == 3
  | .fossil none => false

/-- Art. 7(1)(a) to (c): no exception exists for nuclear, ETS and tobacco. -/
theorem absolute_exclusions :
    notExcluded .nuclear = false ∧ notExcluded .etsEmissions = false ∧
    notExcluded .tobacco = false := by decide

/-- Art. 7(2) and 7(3): limit on Union support for fossil fuel exceptions (h)(i) and (h)(ii), in
    basis points of the ERDF and Cohesion Fund allocation, from the GNI ratio and the 2018 share
    of solid fossil fuels in gross inland energy consumption (both in basis points). -/
def fossilLimitBp (gniBp solidShareBp : Nat) : Nat :=
  if gniBp < 6000 || (gniBp < 9000 && 2500 ≤ solidShareBp) then 155
  else if gniBp < 9000 then 100
  else 20

/-- Art. 7(2): a poorer Member State never has a lower limit (for a given solid fuel share). -/
theorem fossilLimit_antitone {x y : Nat} (s : Nat) (h : x ≤ y) :
    fossilLimitBp y s ≤ fossilLimitBp x s := by
  unfold fossilLimitBp
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  split <;> split <;> (try split) <;> (try split) <;> omega

/-- Art. 7(2): the fossil fuel cap check. -/
def fossilWithinLimit (gniBp solidShareBp fossilSupport allocation : Nat) : Bool :=
  10000 * fossilSupport ≤ fossilLimitBp gniBp solidShareBp * allocation

/-- Art. 7(4): fossil exceptions (h)(i), (h)(ii) must be selected by 31 December 2025. -/
def fossilSelectionOk (selected : Date) : Bool := decide (selected ≤ ⟨2025, 12, 31⟩)

/-- On 10 December 2026 no new fossil fuel operation can be selected. -/
theorem no_fossil_selection_now : fossilSelectionOk ⟨2026, 12, 10⟩ = false := by decide

/-- Art. 7(5): the Cohesion Fund supports housing only for energy efficiency or renewables. -/
def cfHousingOk (energyEfficiencyOrRenewables : Bool) : Bool := energyEfficiencyOrRenewables

/-- Art. 7(6): overseas countries and territories are not eligible (except via Interreg). -/
def octEligible (viaInterreg : Bool) : Bool := viaInterreg

/-! ## Mid-term review (Art. 7a) -/

/-- Programme facts relevant for Art. 7a. -/
structure Programme where
  /-- Financial resources of the programme, excluding those of Art. 7a(3). -/
  resources : Nat
  /-- Reallocations to dedicated priorities counting for the threshold (Art. 7a(2)). -/
  reallocated : Nat
  /-- Date of the request for programme amendment. -/
  submitted : Date
  /-- Covers one or more NUTS 2 regions bordering Russia, Belarus or Ukraine. -/
  bordersRuByUa : Bool
  /-- Covers the entire territory of the Member State. -/
  wholeTerritory : Bool
  /-- The bordering regions are only in whole-territory programmes. -/
  borderOnlyInNationalProgrammes : Bool
  /-- Single programme of the Member State, financed by ERDF, CF, ESF+ and JTF (Art. 7a(6)). -/
  singleFourFundProgramme : Bool
  deriving Repr

/-- Art. 7a(2): the 10 % threshold, with the request submitted by 31 December 2025. -/
def Programme.meetsThreshold (p : Programme) : Bool :=
  decide (p.resources ≤ 10 * p.reallocated) && decide (p.submitted ≤ ⟨2025, 12, 31⟩)

/-- Art. 7a(1) and 7a(10): the border uplift applies to non-national programmes covering a
    bordering region, or to national ones if the region is covered only by those. -/
def Programme.borderUplift (p : Programme) : Bool :=
  p.bordersRuByUa && (!p.wholeTerritory || p.borderOnlyInNationalProgrammes)

/-- Art. 7a(1): additional one-off pre-financing paid in 2026, in basis points: 9,5 % with the
    border uplift, 1,5 % otherwise; nothing without the threshold. -/
def Programme.additionalPreFinancingBp (p : Programme) : Nat :=
  if p.meetsThreshold then (if p.borderUplift then 950 else 150) else 0

/-- Art. 7a(5), (6): extension of eligibility of expenditure and decommitment to 31 December
    2030 where at least 10 % (7 % for a single four-fund programme) is reallocated. -/
def Programme.extended (p : Programme) : Bool :=
  if p.singleFourFundProgramme then decide (7 * p.resources ≤ 100 * p.reallocated)
  else decide (p.resources ≤ 10 * p.reallocated)

/-- Final date of eligibility of expenditure: 31 December 2029 under Art. 63(2) CPR, or
    31 December 2030 under Art. 7a(5). -/
def Programme.eligibilityEnd (p : Programme) : Date :=
  if p.extended then ⟨2030, 12, 31⟩ else ⟨2029, 12, 31⟩

/-- Art. 7a(7) and Art. 2(29) CPR: the final accounting year (start, end). -/
def Programme.finalAccountingYear (p : Programme) : Date × Date :=
  if p.extended then (⟨2030, 7, 1⟩, ⟨2031, 6, 30⟩) else (⟨2029, 7, 1⟩, ⟨2030, 6, 30⟩)

/-- Art. 7a(10): co-financing uplift of 10 points for bordering programmes meeting the 10 %
    threshold. -/
def Programme.maxCoFinancingBp (p : Programme) (base : Nat) : Nat :=
  if p.borderUplift && p.meetsThreshold then plusTenPoints base else base

/-- Unlike the pre-financing of Art. 7a(5), the extension does not depend on the submission
    date: a late request reallocating 10 % gets the extension but no pre-financing. -/
theorem extension_without_prefinancing :
    let p : Programme := ⟨100, 10, ⟨2026, 3, 1⟩, false, false, false, false⟩
    p.extended = true ∧ p.additionalPreFinancingBp = 0 := by decide

/-- The border uplift multiplies the pre-financing by more than six. -/
theorem border_prefinancing_ratio : 6 * 150 < 950 := by decide

/-- Art. 7a(12): climate contribution targets: 37 % for the Cohesion Fund, 30 % for the ERDF,
    and the excess of one may be counted for the other. -/
def climateTargetsMet (erdfTotal erdfClimate cfTotal cfClimate : Nat) : Bool :=
  let erdfNeed := 30 * erdfTotal
  let cfNeed := 37 * cfTotal
  let erdfHave := 100 * erdfClimate
  let cfHave := 100 * cfClimate
  decide (erdfNeed + cfNeed ≤ erdfHave + cfHave) &&
  -- each fund either meets its own target or is covered by the other's excess
  (decide (erdfNeed ≤ erdfHave) || decide (erdfNeed - erdfHave ≤ cfHave - cfNeed)) &&
  (decide (cfNeed ≤ cfHave) || decide (cfNeed - cfHave ≤ erdfHave - erdfNeed))

/-- Art. 7a(12): with mutual counting, the two targets are met exactly when the combined
    contribution covers both targets. -/
theorem climate_iff_combined (e ec c cc : Nat) :
    climateTargetsMet e ec c cc = true ↔ 30 * e + 37 * c ≤ 100 * ec + 100 * cc := by
  unfold climateTargetsMet
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-! ## Indicators (Art. 8, Annex II) -/

/-- Art. 8(2): a planned output indicator. -/
structure OutputPlan where
  baseline : Nat
  milestone2024 : Nat
  target2029 : Nat
  deriving Repr

/-- Art. 8(2): baseline zero, milestones 2024 and targets 2029 cumulative (so the target
    includes what the milestone counts). -/
def OutputPlan.ok (p : OutputPlan) : Bool := p.baseline == 0 && p.milestone2024 ≤ p.target2029

/-- Annex II: core output (CCO) and result (CCR) indicators, by number. STEP objectives reuse
    those of (a)(i), (a)(iii), (a)(iv); objectives without an Annex II row give empty lists. -/
def coreIndicators : SO → List Nat × List Nat
  | .a1 => ([1, 2], [1])
  | .a2 => ([3], [2])
  | .a3 => ([4], [3])
  | .a4 => ([5], [4])
  | .a5 => ([13], [12])
  | .a6 | .b9 => ([1, 2, 4, 5], [1, 3, 4])
  | .b1 => ([6], [5])
  | .b2 => ([7], [6])
  | .b3 => ([8], [7])
  | .b4 => ([9], [8])
  | .b5 => ([10], [9])
  | .b6 => ([11], [10])
  | .b7 => ([12], [11])
  | .b8 => ([16], [15])
  | .c1 => ([14, 15], [13, 14])
  | .c2 => ([22, 23], [])
  | .d1 => ([17], [16])
  | .d2 => ([18], [17])
  | .d3 => ([19, 25], [18])
  | .d4 => ([26], [20])
  | .d5 => ([20], [19])
  | .d6 => ([24], [21])
  | .e1 => ([21], [])
  | _ => ([], [])

/-- Annex II: every original objective of PO 1 to PO 4 has a core output indicator. -/
theorem original_po1to4_have_core_output :
    (SO.all.filter (fun s => s.origin == .base && s.po != .po5)).all
      (fun s => !(coreIndicators s).1.isEmpty) = true := by decide

/-- Art. 8(4) and 16: the Commission may amend Annex II by delegated act (indeterminate period
    from 1 July 2021); objection period two months from notification, four if extended. Day
    number of its last day. -/
def objectionEnd (notified : Date) (extended : Bool) : Nat :=
  (Reg1182_71.Period.months (if extended then 4 else 2)).lastDay notified

/-! ## European Urban Initiative and Interregional Innovation Investments (Arts. 12, 13) -/

/-- CPR Art. 110(4): EUR 400 million for the European Urban Initiative. -/
def euiAmount : Nat := 400000000

/-- CPR Art. 110(1)(f): EUR 500 million for interregional innovation investments. -/
def i3Amount : Nat := 500000000

/-- Art. 13(3), (4): two strands supported equally, at most 2 % for learning and evaluation. -/
def i3SplitOk (strandA strandB learning total : Nat) : Bool :=
  strandA == strandB && 50 * learning ≤ total && strandA + strandB + learning == total

/-- An admissible split of the EUR 500 million: 2 % learning, the rest halved. -/
theorem i3_example : i3SplitOk 245000000 245000000 10000000 i3Amount = true := by decide

/-- Art. 7a(8): reallocations to the EUI or I3 are not transfers under Art. 26 CPR and must be
    used for the benefit of the Member State concerned. -/
def reallocationToEuiOk (fromState beneficiary : MemberState) : Bool := fromState == beneficiary

/-! ## Outermost regions (Art. 14) -/

/-- Art. 349 TFEU: the outermost regions. -/
inductive OutermostRegion where
  | guadeloupe | frenchGuiana | martinique | mayotte | reunion | saintMartin
  | azores | madeira | canaryIslands
  deriving DecidableEq, Repr

/-- The Member State of each outermost region. -/
def OutermostRegion.state : OutermostRegion → MemberState
  | .azores | .madeira => .portugal
  | .canaryIslands => .spain
  | _ => .france

/-- Annex XXVI point 9 CPR: EUR 40 per inhabitant per year, for the outermost and northern
    sparsely populated NUTS 2 regions, over the seven years 2021-2027. -/
def additionalAllocation (population : Nat) : Nat := 40 * population * 7

/-- CPR Art. 110(1)(e) and 110(2): total additional funding, and its ESF+ part. -/
def outermostTotal : Nat := 1927737321
def outermostEsf : Nat := 472980447

/-- The ERDF part of the additional funding. -/
def outermostErdf : Nat := outermostTotal - outermostEsf

theorem outermostErdf_eq : outermostErdf = 1454756874 := by decide

/-- Art. 14(2), (3): uses of the specific additional allocation. -/
inductive OutermostUse where
  | article5Activity | operatingCosts | publicServiceCompensation
  | annexIProducts | passengerTransportAid | taxOrSocialExemption | sovereignPublicService
  deriving DecidableEq, Repr

/-- Art. 14(2), (3). -/
def outermostUseOk : OutermostUse → Bool
  | .article5Activity | .operatingCosts | .publicServiceCompensation => true
  | _ => false

/-! ## Cohesion Fund eligibility and CPR amounts (CPR Arts. 108, 110) -/

/-- CPR Art. 108(3): GNI per capita (PPS, 2015-2017) below 90 % of the EU-27 average. -/
def cfEligibleRatio (gniBp : Nat) : Bool := gniBp < 9000

/-- Implementing Decision (EU) 2021/1130, Annex IV: the Member States supported by the Cohesion
    Fund for 2021-2027. -/
def cfStates : List MemberState :=
  [.bulgaria, .czechia, .estonia, .greece, .croatia, .cyprus, .latvia, .lithuania, .hungary,
   .malta, .poland, .portugal, .romania, .slovenia, .slovakia]

/-- Whether a Member State is supported by the Cohesion Fund (valid 2021 to 2027,
    CPR Art. 108(4)). -/
def cfEligible (m : MemberState) : Bool := cfStates.contains m

theorem cfStates_length : cfStates.length = 15 := by decide

/-- Art. 4(4), fourth subparagraph: island Member States receiving Cohesion Fund support. -/
def islandCfState (m : MemberState) : Bool := m == .cyprus || m == .malta

theorem islandCf_subset (m : MemberState) (h : islandCfState m = true) : cfEligible m = true := by
  cases m <;> simp_all [islandCfState, cfEligible, cfStates]

/-- CPR Art. 110(1)(a) to (g): Investment for jobs and growth resources (EUR, 2018 prices). -/
def igjAmounts : List Nat :=
  [202226984629, 47771802082, 27202682372, 42555570217, 1927737321, 500000000, 7500000000]

/-- CPR Art. 110(1): the seven amounts sum exactly to EUR 329 684 776 621. -/
theorem igj_sum : igjAmounts.foldr (· + ·) 0 = 329684776621 := by decide

end EuLaw.Regional.ERDF
