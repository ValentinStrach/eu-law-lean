import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.OccupationalSafety

/-!
# Directive 2000/54/EC: biological agents at work

Source: Directive 2000/54/EC of the European Parliament and of the Council of 18 September 2000
on the protection of workers from risks related to exposure to biological agents at work
(seventh individual directive within the meaning of Article 16(1) of Directive 89/391/EEC),
OJ L 262, 17.10.2000, p. 21, ELI <http://data.europa.eu/eli/dir/2000/54/oj>, CELEX 32000L0054.
Version used: the consolidated text 02000L0054-20200624, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/02000L0054-20200624>), which incorporates
Commission Directive (EU) 2019/1833 of 24 October 2019 (M1, OJ L 279, 31.10.2019, p. 54: Annexes
I, III, V and VI replaced or amended) and Commission Directive (EU) 2020/739 of 3 June 2020 (M2,
OJ L 175, 4.6.2020, p. 11: SARS-CoV-2 added to Annex III, group 3, with note 10). CELLAR lists no
later amending act. The transposition dates of the two Commission Directives are in their own
texts, which were not read in this run, so they are not modelled. Pending proposals were not
checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1) and (2): minimum provisions; Directive 89/391/EEC applies fully, without prejudice
  to more stringent or specific provisions (hence the reuse of `OccupationalSafety`).
* Art. 2, second paragraph: four risk groups. Group 1: unlikely to cause human disease. Group 2:
  can cause human disease, might be a hazard to workers, unlikely to spread to the community,
  usually effective prophylaxis or treatment. Group 3: can cause severe human disease, serious
  hazard to workers, may present a risk of spreading, usually effective prophylaxis or
  treatment. Group 4: causes severe human disease, serious hazard, may present a high risk of
  spreading, usually no effective prophylaxis or treatment.
* Art. 3(2), second subparagraph: with several groups, the assessment is based on the danger
  presented by all hazardous agents present.
* Art. 4(1): exposure only to a group 1 agent with no identifiable health risk: Arts. 5 to 17 and
  19 do not apply (point 1 of Annex VI should be observed). Art. 4(2): no deliberate intention to
  work with an agent (Annex I activities): Arts. 5, 7, 8, 10, 11, 12, 13 and 14 apply unless the
  assessment shows them to be unnecessary.
* Art. 6(1): where the assessment reveals a risk, exposure must be prevented; Art. 6(2): where
  this is not technically practicable, the risk is reduced (points (a) to (i)).
* Art. 7(1)(f): emergency plan for group 3 or 4 agents; Art. 10(1)(b): written instructions for
  handling a group 4 agent.
* Art. 8(3): workers may not be charged for the cost of the Art. 8(1) and (2) measures.
* Art. 11(1): list of workers exposed to group 3 or 4 agents. Art. 11(2): kept for at least 10
  years following the end of exposure; for the exposures (a) to (e) (persistent or latent
  infections, undiagnosable until illness develops many years later, long incubation,
  recrudescence, serious long-term sequelae), for an appropriately longer time up to 40 years
  following the last known exposure.
* Art. 13(1): prior notification of the first use of group 2, 3 or 4 agents at least 30 days
  before the commencement of the work; also of each subsequent group 4 agent and of any
  subsequent new group 3 agent that the employer provisionally classifies. Art. 13(2):
  diagnostic laboratories for group 4 agents make only an initial notification. Art. 13(3):
  renotification on substantial changes. Art. 13(4): the five items (a) to (e).
* Art. 14(3): effective vaccines should be made available to workers not already immune; Annex
  VII: vaccination offered free of charge, workers informed of benefits and drawbacks.
  Art. 14(4): individual medical record kept for at least 10 years, up to 40 years in the special
  cases of Art. 11(2).
* Art. 15(3): isolation facilities with patients or animals infected with group 3 or 4 agents
  select containment measures from Annex V, column A.
* Art. 16(1)(b): handling only in working areas of at least containment level 2, 3 or 4 for a
  group 2, 3 or 4 agent. Art. 16(1)(c): laboratories handling materials of uncertain content
  should adopt at least level 2. Art. 16(3): where no conclusive assessment is possible but a
  serious health risk appears possible, at least level 3.
* Art. 18(3): an agent that cannot be classified clearly is classified in the highest risk group
  among the alternatives.
* Art. 22: entry into force on the twentieth day following publication (17 October 2000), that is
  6 November 2000.
* Annex III, introductory notes 3, 7, 8 and 10, and the entries listed in `annexIII` (each read
  in the consolidated text), including SARS-CoV-2 in group 3 and its note 10 (non-propagative
  diagnostic work at least containment level 2; propagative work at level 3 with air pressure
  negative to atmosphere).
* Annex V (laboratories, 15 measures) and Annex VI (industrial processes, 18 measures), columns
  for containment levels 2, 3 and 4.

Case law of the Court of Justice (judgment read on CELLAR in this run):
* C-219/24 (12 June 2025): Art. 14(3), read with points 1 and 2 of Annex VII, obliges the
  employer to give access to an effective vaccine, but does not preclude national legislation
  under which an employer may require workers exposed to a biological risk to be vaccinated.

## Assumptions

* Art. 2: an agent is described by three criteria (disease, spread, prophylaxis). Each criterion
  sets a lowest group it is compatible with; the group is the highest of them, which applies
  Art. 18(3) where the criteria point to different groups (for example a non-severe disease with
  no effective treatment is group 4). An agent unlikely to cause human disease is group 1.
* Art. 4(2): the articles not in its list (6, 9, 15, 16) apply in full; only the listed ones can
  be disapplied by the assessment.
* Art. 13(1): "at least 30 days before" means the day of notification plus 30 days is not after
  the day the work begins. This is a backward period; the forward extension of Reg 1182/71 to a
  working day is not applied.
* Art. 13(1): `firstUseOfGroup` means the employer has never notified an agent of that group.
* Art. 11(2) and 14(4): years are counted with `Date.addMonths` (12 months a year). In the special
  cases the period is read as more than 10 and at most 40 years; in the ordinary case 10 years
  is a floor with no ceiling.
* Annex V and VI: the entries are ranked no < where appropriate < recommended < yes with a
  qualification < yes. A measure is mandatory when the entry is a (possibly qualified) yes, or a
  prescribed result ("minimise release", "prevent release", "inactivated"). Qualified entries
  ("on extract air", "for bench and floor") are not further detailed.
* Art. 4(1), "point 1 of Annex VI": Annex VI as replaced by 2019/1833 has no numbered point 1
  for group 1; it is read as the principle of good occupational safety and hygiene for group 1.
-/

namespace EuLaw.Social.BiologicalAgents

open EuLaw.Time

/-! ## Art. 2: risk groups -/

/-- Art. 2, second paragraph: the four risk groups. -/
inductive RiskGroup where
  /-- Art. 2, second paragraph, point 1. -/
  | g1
  /-- Art. 2, second paragraph, point 2. -/
  | g2
  /-- Art. 2, second paragraph, point 3. -/
  | g3
  /-- Art. 2, second paragraph, point 4. -/
  | g4
  deriving DecidableEq, Repr

/-- Art. 2: the number of a risk group (1 to 4). -/
def RiskGroup.rank : RiskGroup → Nat
  | .g1 => 1 | .g2 => 2 | .g3 => 3 | .g4 => 4

/-- Art. 2: groups are ordered by their level of risk of infection. -/
instance : LE RiskGroup := ⟨fun a b => a.rank ≤ b.rank⟩

/-- Art. 2: the order on risk groups is decidable. -/
instance (a b : RiskGroup) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.rank ≤ b.rank))

/-- Art. 2: the group with the given number (numbers above 4 give group 4). -/
def RiskGroup.ofRank : Nat → RiskGroup
  | 0 | 1 => .g1 | 2 => .g2 | 3 => .g3 | _ => .g4

/-- Art. 2: group 4 is the most severe group. -/
theorem le_g4 (g : RiskGroup) : g ≤ .g4 := by cases g <;> decide

/-- Art. 2: group 1 is the least severe group. -/
theorem g1_le (g : RiskGroup) : .g1 ≤ g := by cases g <;> decide

/-- Art. 2: the order on groups is antisymmetric (distinct groups have distinct numbers). -/
theorem rank_injective (a b : RiskGroup) (h : a.rank = b.rank) : a = b := by
  cases a <;> cases b <;> simp_all [RiskGroup.rank]

/-- Art. 2: the four groups are strictly ordered. -/
theorem groups_strictly_ordered :
    RiskGroup.g1.rank < RiskGroup.g2.rank ∧ RiskGroup.g2.rank < RiskGroup.g3.rank ∧
      RiskGroup.g3.rank < RiskGroup.g4.rank := by decide

/-- Helper for Art. 2: `ofRank` inverts `rank`. -/
theorem ofRank_rank (g : RiskGroup) : RiskGroup.ofRank g.rank = g := by cases g <;> rfl

/-- Art. 2, first criterion: the disease an agent can cause. -/
inductive Disease where
  /-- Group 1: unlikely to cause human disease. -/
  | unlikely
  /-- Group 2: can cause human disease. -/
  | possible
  /-- Groups 3 and 4: can cause (or causes) severe human disease. -/
  | severe
  deriving DecidableEq, Repr

/-- Art. 2, second criterion: spread to the community. -/
inductive Spread where
  /-- Group 2: unlikely to spread to the community. -/
  | unlikely
  /-- Group 3: may present a risk of spreading. -/
  | possible
  /-- Group 4: may present a high risk of spreading. -/
  | high
  deriving DecidableEq, Repr

/-- Art. 2: the facts on an agent used for its classification. -/
structure Profile where
  /-- Art. 2: disease caused. -/
  disease : Disease
  /-- Art. 2: risk of spreading to the community. -/
  spread : Spread
  /-- Art. 2: effective prophylaxis or treatment is usually available. -/
  treatment : Bool
  deriving DecidableEq, Repr

/-- Art. 2: rank of the disease criterion (higher is more dangerous). -/
def Disease.rank : Disease → Nat
  | .unlikely => 0 | .possible => 1 | .severe => 2

/-- Art. 2: rank of the spread criterion (higher is more dangerous). -/
def Spread.rank : Spread → Nat
  | .unlikely => 0 | .possible => 1 | .high => 2

/-- Art. 2: the lowest group compatible with the disease criterion. -/
def Disease.floor : Disease → Nat
  | .unlikely => 1 | .possible => 2 | .severe => 3

/-- Art. 2: the lowest group compatible with the spread criterion. -/
def Spread.floor : Spread → Nat
  | .unlikely => 2 | .possible => 3 | .high => 4

/-- Art. 2: the lowest group compatible with the prophylaxis criterion. -/
def treatmentFloor (treatment : Bool) : Nat := if treatment then 2 else 4

/-- Art. 2 with Art. 18(3) (see Assumptions): the risk group of an agent. -/
def classify (p : Profile) : RiskGroup :=
  if p.disease = .unlikely then .g1
  else RiskGroup.ofRank (max p.disease.floor (max p.spread.floor (treatmentFloor p.treatment)))

/-- Art. 2: `q` is at least as dangerous as `p` on every criterion. -/
def Profile.le (p q : Profile) : Bool :=
  p.disease.rank ≤ q.disease.rank && p.spread.rank ≤ q.spread.rank &&
    (p.treatment || !q.treatment)

/-- Art. 2, point 1: an agent unlikely to cause human disease is group 1. -/
theorem classify_g1 (s : Spread) (t : Bool) : classify ⟨.unlikely, s, t⟩ = .g1 := rfl

/-- Art. 2, point 2: the textbook group 2 profile. -/
theorem classify_g2 : classify ⟨.possible, .unlikely, true⟩ = .g2 := by decide

/-- Art. 2, point 3: the textbook group 3 profile. -/
theorem classify_g3 : classify ⟨.severe, .possible, true⟩ = .g3 := by decide

/-- Art. 2, point 4: the textbook group 4 profile. -/
theorem classify_g4 : classify ⟨.severe, .high, false⟩ = .g4 := by decide

/-- Art. 2, point 4 and Art. 18(3): an agent causing disease for which there is usually no
    effective prophylaxis or treatment is group 4. -/
theorem no_treatment_g4 (d : Disease) (s : Spread) (hd : d ≠ .unlikely) :
    classify ⟨d, s, false⟩ = .g4 := by
  cases d <;> cases s <;> simp_all <;> decide

/-- Art. 2, point 4 and Art. 18(3): a high risk of spreading puts a disease-causing agent in
    group 4. -/
theorem high_spread_g4 (d : Disease) (t : Bool) (hd : d ≠ .unlikely) :
    classify ⟨d, .high, t⟩ = .g4 := by
  cases d <;> cases t <;> simp_all <;> decide

/-- Art. 2: classification is monotone; a more dangerous agent is never in a lower group. -/
theorem classify_mono (p q : Profile) (h : p.le q = true) : classify p ≤ classify q := by
  revert h
  cases p with
  | mk a b c => cases q with
    | mk d e f => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Art. 2: every disease-causing agent is in group 2 at least. -/
theorem disease_at_least_g2 (p : Profile) (h : p.disease ≠ .unlikely) : .g2 ≤ classify p := by
  cases p with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp_all <;> decide

/-! ## Art. 18(3): unclear classification -/

/-- Art. 18(3): the higher of two groups. -/
def RiskGroup.higher (a b : RiskGroup) : RiskGroup := if a.rank ≤ b.rank then b else a

/-- Art. 18(3): the highest risk group among the alternatives `first :: rest`. -/
def highestAmong (first : RiskGroup) : List RiskGroup → RiskGroup
  | [] => first
  | b :: l => RiskGroup.higher b (highestAmong first l)

/-- Helper for Art. 18(3). -/
theorem rank_higher_left (a b : RiskGroup) : a.rank ≤ (RiskGroup.higher a b).rank := by
  unfold RiskGroup.higher; split <;> omega

/-- Helper for Art. 18(3). -/
theorem rank_higher_right (a b : RiskGroup) : b.rank ≤ (RiskGroup.higher a b).rank := by
  unfold RiskGroup.higher; split <;> omega

/-- Art. 18(3): the group chosen is at least as high as every alternative. -/
theorem le_highestAmong (first : RiskGroup) (rest : List RiskGroup) (g : RiskGroup)
    (h : g ∈ first :: rest) : g ≤ highestAmong first rest := by
  induction rest with
  | nil =>
    simp only [List.mem_singleton] at h
    subst h
    exact Nat.le_refl _
  | cons b l ih =>
    simp only [List.mem_cons] at h
    show g.rank ≤ (RiskGroup.higher b (highestAmong first l)).rank
    rcases h with h | h | h
    · exact Nat.le_trans (ih (by simp [h])) (rank_higher_right _ _)
    · subst h; exact rank_higher_left _ _
    · exact Nat.le_trans (ih (by simp [h])) (rank_higher_right _ _)

/-! ## Annex III: Community classification -/

/-- Annex III, introductory note 10: the indications given in the list. -/
inductive Flag where
  /-- A: possible allergic effects. -/
  | A
  /-- D: list of exposed workers kept for more than 10 years after the last known exposure. -/
  | D
  /-- T: toxin production. -/
  | T
  /-- V: effective vaccine available and registered within the EU. -/
  | V
  deriving DecidableEq, Repr

/-- Annex III: an entry of the list of classified agents. -/
structure Entry where
  /-- Annex III: name of the agent. -/
  name : String
  /-- Annex III: classification. -/
  group : RiskGroup
  /-- Annex III, introductory note 8 (two asterisks): not normally infectious by air. -/
  notAirborne : Bool
  /-- Annex III, introductory note 10: indications. -/
  flags : List Flag
  deriving Repr

/-- Annex III: a selection of entries, as amended by Directives 2019/1833 and 2020/739. -/
def annexIII : List Entry :=
  [ ⟨"Bacillus anthracis", .g3, false, [.T]⟩,
    ⟨"Mycobacterium tuberculosis", .g3, false, [.V]⟩,
    ⟨"Salmonella Typhi", .g3, true, [.V]⟩,
    ⟨"Ebolavirus", .g4, false, []⟩,
    ⟨"Marburg marburgvirus", .g4, false, []⟩,
    ⟨"Lassa mammarenavirus", .g4, false, []⟩,
    ⟨"Variola (major and minor) virus", .g4, false, [.V]⟩,
    ⟨"Hepatitis B virus", .g3, true, [.V, .D]⟩,
    ⟨"Human immunodeficiency virus 1", .g3, true, [.D]⟩,
    ⟨"Rabies lyssavirus", .g3, true, [.V]⟩,
    ⟨"Severe acute respiratory syndrome-related coronavirus (SARS-virus)", .g3, false, []⟩,
    ⟨"Severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2)", .g3, false, []⟩,
    ⟨"Middle East respiratory syndrome coronavirus (MERS-virus)", .g3, false, []⟩,
    ⟨"Other Coronaviridae known to be pathogenic", .g2, false, []⟩,
    ⟨"Agent of Creutzfeldt-Jakob disease", .g3, true, [.D]⟩,
    ⟨"Plasmodium falciparum", .g3, true, []⟩,
    ⟨"Aspergillus fumigatus", .g2, false, [.A]⟩ ]

/-- Annex III, introductory note 3: an agent not in the list is not implicitly group 1, so the
    lookup returns nothing for it. -/
def lookup (name : String) : Option RiskGroup :=
  (annexIII.find? (fun e => e.name == name)).map Entry.group

/-- Annex III, introductory note 10, flag D: the list is kept for more than 10 years. -/
def lookupLongRetention (name : String) : Bool :=
  match annexIII.find? (fun e => e.name == name) with
  | some e => e.flags.contains .D
  | none => false

/-- Annex III, introductory note 7: a virus isolated in humans but not assessed in Annex III is
    classified in group 2 at least, unless there is proof that it is unlikely to cause disease. -/
def unlistedVirusFloor (isolatedInHumans proofUnlikely : Bool) : Option RiskGroup :=
  if isolatedInHumans && !proofUnlikely then some .g2 else none

/-- Annex III, as amended by Directive 2020/739: SARS-CoV-2 is a group 3 agent. -/
theorem sarsCoV2_group3 :
    lookup "Severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2)" = some .g3 := by decide

/-! ## Art. 4: application of the Articles -/

/-- Art. 4: the outcome of the Art. 3 assessment that matters for Art. 4. -/
structure Assessment where
  /-- Art. 4(1): exposure only to group 1 agents with no identifiable health risk. -/
  onlyGroup1NoRisk : Bool
  /-- Art. 4(2): deliberate intention to work with or use a biological agent. -/
  deliberate : Bool
  /-- Art. 4(2): articles of its list that the assessment shows to be unnecessary. -/
  unnecessary : List Nat
  deriving DecidableEq, Repr

/-- Art. 4(1): the articles that do not apply to group 1 exposure without identifiable risk. -/
def art4_1List : List Nat := [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19]

/-- Art. 4(2): the articles that apply to non-deliberate exposure unless shown unnecessary. -/
def art4_2List : List Nat := [5, 7, 8, 10, 11, 12, 13, 14]

/-- Art. 4 (see Assumptions): whether Article `n` applies. -/
def applies (a : Assessment) (n : Nat) : Bool :=
  if a.onlyGroup1NoRisk && art4_1List.contains n then false
  else if !a.deliberate && art4_2List.contains n && a.unnecessary.contains n then false
  else true

/-- Art. 4(1): with group 1 exposure and no identifiable risk, Art. 13 does not apply. -/
theorem group1_no_notification (a : Assessment) (h : a.onlyGroup1NoRisk = true) :
    applies a 13 = false := by
  simp [applies, h, art4_1List]

/-- Art. 4: the assessment (Art. 3) and classification (Art. 18) always apply. -/
theorem art3_art18_always (a : Assessment) : applies a 3 = true ∧ applies a 18 = true := by
  simp [applies, art4_1List, art4_2List]

/-- Art. 4(2) (see Assumptions): Art. 6 cannot be disapplied by the assessment in the case of
    non-deliberate exposure. -/
theorem art6_not_waivable (a : Assessment) (h : a.onlyGroup1NoRisk = false) :
    applies a 6 = true := by
  simp [applies, h, art4_2List]

/-- Art. 4(2): with a deliberate intention, nothing is disapplied unless Art. 4(1) applies. -/
theorem deliberate_all_apply (a : Assessment) (h1 : a.onlyGroup1NoRisk = false)
    (h2 : a.deliberate = true) (n : Nat) : applies a n = true := by
  simp [applies, h1, h2]

/-! ## Art. 6 and 8(3): reuse of the Framework Directive -/

/-- Art. 6(1) with Art. 6(2)(a) of Directive 89/391/EEC: where prevention of exposure is
    feasible, it is the measure to be taken. -/
theorem prevention_first (f : OccupationalSafety.Feasible) (h : f.eliminate = true) :
    OccupationalSafety.bestControl f = some .eliminate := by
  revert h
  cases f with
  | mk a b c d => cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Art. 8(3), as Art. 6(5) of Directive 89/391/EEC: the hygiene and protection measures cost
    the workers nothing (amounts in cents). -/
def art8CostCompliant (costToWorkersCents : Nat) : Bool :=
  OccupationalSafety.noCostToWorkers costToWorkersCents

/-! ## Arts. 7, 10 and 11: duties depending on the group -/

/-- Art. 7(1)(f): an emergency plan for a loss of physical containment is needed for group 3
    and 4 agents. -/
def emergencyPlanRequired (g : RiskGroup) : Bool := 3 ≤ g.rank

/-- Art. 10(1)(b): written instructions for handling a group 4 agent. -/
def group4InstructionsRequired (g : RiskGroup) : Bool := g == .g4

/-- Art. 11(1): a list of exposed workers is kept for group 3 and group 4 agents. -/
def listRequired (g : RiskGroup) : Bool := 3 ≤ g.rank

/-- Art. 11(1): the list duty is monotone in the risk group. -/
theorem listRequired_mono {g h : RiskGroup} (hle : g ≤ h) (hg : listRequired g = true) :
    listRequired h = true := by
  simp only [listRequired, decide_eq_true_eq] at *
  exact Nat.le_trans hg hle

/-- Art. 11(1): no list is required for group 1 or 2 agents. -/
theorem no_list_g2 : listRequired .g1 = false ∧ listRequired .g2 = false := by decide

/-! ## Art. 11(2) and 14(4): retention periods -/

/-- Art. 11(2)(a) to (e): exposures for which the list is kept for longer. -/
inductive LongTermReason where
  /-- Art. 11(2)(a): agents capable of establishing persistent or latent infections. -/
  | persistentOrLatent
  /-- Art. 11(2)(b): undiagnosable until illness develops many years later. -/
  | lateDiagnosis
  /-- Art. 11(2)(c): particularly long incubation periods. -/
  | longIncubation
  /-- Art. 11(2)(d): illnesses which recrudesce over a long period despite treatment. -/
  | recrudescence
  /-- Art. 11(2)(e): serious long-term sequelae. -/
  | longTermSequelae
  deriving DecidableEq, Repr

/-- Art. 11(2), second subparagraph: whether the special (longer) period applies. -/
def special (reasons : List LongTermReason) : Bool := !reasons.isEmpty

/-- Art. 11(2) (see Assumptions): a retention period in years laid down by national law or
    practice is valid. -/
def retentionYearsValid (isSpecial : Bool) (years : Nat) : Bool :=
  if isSpecial then 10 < years && years ≤ 40 else 10 ≤ years

/-- Art. 14(4): the medical record follows the same periods as the Art. 11 list. -/
def medicalRecordYearsValid (isSpecial : Bool) (years : Nat) : Bool :=
  retentionYearsValid isSpecial years

/-- Art. 11(2): the end of the retention period, counted from the end of (or last known)
    exposure. -/
def retentionEnd (exposureEnd : Date) (years : Nat) : Date := exposureEnd.addMonths (12 * years)

/-- Art. 11(2): the list may be destroyed on `day` under a valid national period. -/
def mayDestroy (isSpecial : Bool) (years : Nat) (exposureEnd day : Date) : Bool :=
  retentionYearsValid isSpecial years && decide (retentionEnd exposureEnd years ≤ day)

/-- Art. 11(2): any valid period is at least 10 years. -/
theorem valid_at_least_10 (s : Bool) (y : Nat) (h : retentionYearsValid s y = true) :
    10 ≤ y := by
  cases s <;> simp [retentionYearsValid] at h <;> omega

/-- Art. 11(2), second subparagraph: the special period never exceeds 40 years. -/
theorem special_at_most_40 (y : Nat) (h : retentionYearsValid true y = true) : y ≤ 40 := by
  simp [retentionYearsValid] at h; omega

/-- Art. 11(2): 40 years is a valid special period; 10 years is not ("longer"). -/
theorem special_bounds :
    retentionYearsValid true 40 = true ∧ retentionYearsValid true 10 = false := by decide

/-- Art. 11(2), counterexample to "the special period is always at least as long as any valid
    ordinary period": the ordinary period has no ceiling (literal reading, see Assumptions). -/
theorem ordinary_no_ceiling :
    retentionYearsValid false 50 = true ∧ retentionYearsValid true 50 = false := by decide

/-- Art. 11(2): the retention period never ends before the exposure ended. -/
theorem exposure_le_retentionEnd {d : Date} (hd : d.Valid) (y : Nat) :
    d ≤ retentionEnd d y :=
  Date.toDays_le_addMonths hd (12 * y)

/-- Art. 14(4): the medical record rule coincides with the list rule. -/
theorem medicalRecord_eq (s : Bool) (y : Nat) :
    medicalRecordYearsValid s y = retentionYearsValid s y := rfl

/-! ## Art. 13: prior notification -/

/-- Art. 13(1) and (2): a use of a biological agent by an employer. -/
structure AgentUse where
  /-- Art. 13(1): group of the agent. -/
  group : RiskGroup
  /-- Art. 13(1): first use of an agent of that group (see Assumptions). -/
  firstUseOfGroup : Bool
  /-- Art. 13(1), third subparagraph: the employer itself provisionally classifies the agent. -/
  provisionallyClassified : Bool
  /-- Art. 13(2): laboratory providing a diagnostic service for group 4 agents. -/
  diagnosticLab : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2): prior notification is required. -/
def notificationRequired (u : AgentUse) : Bool :=
  match u.group with
  | .g1 => false
  | .g2 => u.firstUseOfGroup
  | .g3 => u.firstUseOfGroup || u.provisionallyClassified
  | .g4 => u.firstUseOfGroup || !u.diagnosticLab

/-- Art. 13(3): renotification after substantial changes that make the notification out of date. -/
def renotificationRequired (notified substantialChange : Bool) : Bool :=
  notified && substantialChange

/-- Art. 13(1): group 1 agents are never notified. -/
theorem g1_never_notified (u : AgentUse) (h : u.group = .g1) :
    notificationRequired u = false := by
  simp [notificationRequired, h]

/-- Art. 13(1): the first use of a group 2, 3 or 4 agent is notified. -/
theorem first_use_notified (u : AgentUse) (hg : u.group ≠ .g1) (hf : u.firstUseOfGroup = true) :
    notificationRequired u = true := by
  cases u with
  | mk g a b c => cases g <;> simp_all [notificationRequired]

/-- Art. 13(1): a subsequent group 2 agent is not notified. -/
theorem subsequent_g2_not_notified (b c : Bool) :
    notificationRequired ⟨.g2, false, b, c⟩ = false := rfl

/-- Art. 13(1): each subsequent group 4 agent is notified, outside diagnostic laboratories. -/
theorem subsequent_g4_notified (b : Bool) :
    notificationRequired ⟨.g4, false, b, false⟩ = true := by
  cases b <;> rfl

/-- Art. 13(2): a diagnostic laboratory notifies only its initial intention for group 4. -/
theorem diagnostic_lab_initial_only (b : Bool) :
    notificationRequired ⟨.g4, false, b, true⟩ = false := by
  cases b <;> rfl

/-- Art. 13(1): the latest day (as a day number) on which notification is in time. -/
def latestNotificationDay (start : Date) : Nat := start.toDays - 30

/-- Art. 13(1): the latest notification date. -/
def latestNotificationDate (start : Date) : Date := Date.ofDays (latestNotificationDay start)

/-- Art. 13(1) (see Assumptions): notification on `notified` is at least 30 days before the
    commencement of the work on `start`. -/
def notifiedInTime (notified start : Date) : Bool := notified.toDays + 30 ≤ start.toDays

/-- Art. 13(1): notifying earlier never makes a timely notification late. -/
theorem notifiedInTime_earlier {n₁ n₂ s : Date} (h : n₁ ≤ n₂)
    (h2 : notifiedInTime n₂ s = true) : notifiedInTime n₁ s = true := by
  have h' : n₁.toDays ≤ n₂.toDays := h
  simp only [notifiedInTime, decide_eq_true_eq] at *
  omega

/-- Art. 13(1): the latest notification date is in time. -/
theorem latest_in_time (s : Date) (h : 30 ≤ s.toDays) :
    notifiedInTime (latestNotificationDate s) s = true := by
  have hd := (Date.ofDays_spec (latestNotificationDay s)).2
  apply decide_eq_true
  show (latestNotificationDate s).toDays + 30 ≤ s.toDays
  rw [show (latestNotificationDate s).toDays = latestNotificationDay s from hd]
  unfold latestNotificationDay
  omega

/-- Art. 13(1): the notification always comes strictly before the work starts. -/
theorem notified_before_start (n s : Date) (h : notifiedInTime n s = true) : n < s := by
  simp only [notifiedInTime, decide_eq_true_eq] at h
  show n.toDays < s.toDays
  omega

/-- Art. 13(4): the contents of a notification. -/
structure NotificationContent where
  /-- Art. 13(4)(a): name and address of the undertaking or establishment. -/
  nameAddress : Bool
  /-- Art. 13(4)(b): name and capabilities of the person responsible for safety and health. -/
  responsiblePerson : Bool
  /-- Art. 13(4)(c): results of the Art. 3 assessment. -/
  assessment : Bool
  /-- Art. 13(4)(d): species of the biological agent. -/
  species : Bool
  /-- Art. 13(4)(e): protection and preventive measures envisaged. -/
  measures : Bool
  deriving DecidableEq, Repr

/-- Art. 13(4): the notification includes all five items. -/
def NotificationContent.complete (c : NotificationContent) : Bool :=
  c.nameAddress && c.responsiblePerson && c.assessment && c.species && c.measures

/-! ## Art. 14(3) and Annex VII: vaccination -/

/-- Art. 14(3) and Annex VII, point 1: vaccination should be offered. -/
def vaccinationToOffer (riskRevealed effectiveVaccine alreadyImmune : Bool) : Bool :=
  riskRevealed && effectiveVaccine && !alreadyImmune

/-- Art. 14(3) and Annex VII, points 1 to 3: the offer of vaccination complies with the
    Directive. The national rule allowing the employer to require vaccination is an input that
    does not affect compliance (C-219/24). -/
def vaccinationCompliant (toOffer offered informed : Bool) (costCents : Nat)
    (_employerMayRequire : Bool) : Bool :=
  !toOffer || (offered && informed && OccupationalSafety.noCostToWorkers costCents)

/-- Art. 14(3), C-219/24: the Directive does not preclude national legislation allowing the
    employer to require vaccination; compliance does not depend on it. -/
theorem mandatory_vaccination_not_precluded (t o i : Bool) (c : Nat) :
    vaccinationCompliant t o i c true = vaccinationCompliant t o i c false := rfl

/-- Annex VII, point 3: an offer that costs the worker anything does not comply. -/
theorem vaccination_must_be_free (c : Nat) (hc : 0 < c) (b : Bool) :
    vaccinationCompliant true true true c b = false := by
  simp [vaccinationCompliant, OccupationalSafety.noCostToWorkers]
  omega

/-! ## Art. 16: containment levels -/

/-- Art. 16(1)(b): the minimum containment level of a working area for an agent of the group;
    1 stands for no containment level of Annex V (group 1 is outside Art. 16). -/
def minLevel : RiskGroup → Nat
  | .g1 => 1 | .g2 => 2 | .g3 => 3 | .g4 => 4

/-- Art. 16(1)(b): a working area of containment level `area` is adequate for the group. -/
def areaCompliant (g : RiskGroup) (area : Nat) : Bool := minLevel g ≤ area

/-- Art. 16(1)(b): a group 3 agent needs at least containment level 3. -/
theorem group3_needs_level3 (a : Nat) : areaCompliant .g3 a = true ↔ 3 ≤ a := by
  simp only [areaCompliant, decide_eq_true_eq]
  simp only [minLevel]

/-- Art. 16(1)(b): a higher group never requires a lower containment level. -/
theorem minLevel_mono {g h : RiskGroup} (hle : g ≤ h) : minLevel g ≤ minLevel h := by
  have : g.rank ≤ h.rank := hle
  cases g <;> cases h <;> simp_all [minLevel, RiskGroup.rank]

/-- Art. 16(1)(b): a containment level 4 area is adequate for every group. -/
theorem level4_suffices (g : RiskGroup) (a : Nat) (h : 4 ≤ a) : areaCompliant g a = true := by
  simp only [areaCompliant, decide_eq_true_eq]
  cases g <;> simp only [minLevel] <;> omega

/-- Art. 16(1)(b): the containment level required is exactly the group number. -/
theorem minLevel_eq_rank (g : RiskGroup) : minLevel g = g.rank := by cases g <;> rfl

/-- Art. 16(1)(b), (c) and (3): the facts on laboratory work that fix the minimum level. -/
structure LabWork where
  /-- Art. 16(1)(b): group of the agent handled, if one is classified. -/
  group : Option RiskGroup
  /-- Art. 16(3): no conclusive assessment, but a serious health risk appears possible. -/
  inconclusiveSeriousRisk : Bool
  /-- Art. 16(1)(c): materials of uncertain content, not aimed at working with agents. -/
  uncertainMaterials : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1)(b), (c) and (3): the minimum containment level of the working area. -/
def LabWork.minimum (w : LabWork) : Nat :=
  max ((w.group.map minLevel).getD 1)
    (max (if w.inconclusiveSeriousRisk then 3 else 1) (if w.uncertainMaterials then 2 else 1))

/-- Art. 16(3): inconclusive assessment with possible serious risk needs at least level 3. -/
theorem inconclusive_level3 (w : LabWork) (h : w.inconclusiveSeriousRisk = true) :
    3 ≤ w.minimum := by
  simp only [LabWork.minimum, h, ite_true]
  omega

/-- Art. 16(1)(b): the minimum level is never below that of the classified agent. -/
theorem minimum_ge_group (w : LabWork) (g : RiskGroup) (h : w.group = some g) :
    minLevel g ≤ w.minimum := by
  simp only [LabWork.minimum, h, Option.map_some, Option.getD_some]
  omega

/-- Annex III, note 10 (Directive 2020/739): the containment level for SARS-CoV-2 laboratory
    work, by whether the work is propagative. -/
def sarsCoV2Level (propagative : Bool) : Nat := if propagative then 3 else 2

/-- Annex III, note 10: propagative SARS-CoV-2 work also needs air pressure negative to
    atmosphere. -/
def sarsCoV2Compliant (propagative : Bool) (area : Nat) (negativePressure : Bool) : Bool :=
  sarsCoV2Level propagative ≤ area && (!propagative || negativePressure)

/-- Annex III, note 10, counterexample to "the Art. 16(1)(b) level always applies": SARS-CoV-2
    is group 3, but non-propagative diagnostic work at level 2 complies with note 10 (read with
    Art. 16(1)(c)). -/
theorem sarsCoV2_diagnostic_level2 :
    sarsCoV2Compliant false 2 false = true ∧ areaCompliant .g3 2 = false := by decide

/-! ## Art. 15(3): isolation facilities -/

/-- Art. 15(3): containment measures from Annex V, column A, are selected in isolation
    facilities with patients or animals infected (or suspected) with group 3 or 4 agents. -/
def isolationAnnexVRequired (g : RiskGroup) : Bool := 3 ≤ g.rank

/-! ## Annexes V and VI: containment measures -/

/-- Annex V, column B: containment levels 2, 3 and 4. -/
inductive Level where
  /-- Containment level 2. -/
  | l2
  /-- Containment level 3. -/
  | l3
  /-- Containment level 4. -/
  | l4
  deriving DecidableEq, Repr

/-- Annexes V and VI: an entry of the tables (see Assumptions for the ranking). -/
inductive Requirement where
  /-- "No". -/
  | no
  /-- "Where appropriate". -/
  | whereAppropriate
  /-- "Recommended": applied unless the Art. 3(2) assessment indicates otherwise. -/
  | recommended
  /-- "Yes" with a qualification, or "minimise release". -/
  | yesQualified
  /-- "Yes", "prevent release" or "inactivated by validated means". -/
  | yes
  deriving DecidableEq, Repr

/-- Annexes V and VI: rank of an entry (see Assumptions). -/
def Requirement.rank : Requirement → Nat
  | .no => 0 | .whereAppropriate => 1 | .recommended => 2 | .yesQualified => 3 | .yes => 4

/-- Annexes V and VI: the measure is mandatory at that level. -/
def Requirement.mandatory (r : Requirement) : Bool := 3 ≤ r.rank

/-- Annex V, column A: the 15 containment measures for laboratories and animal rooms. -/
inductive LabMeasure where
  /-- Annex V, 1: workplace separated from other activities. -/
  | separated
  /-- Annex V, 2: workplace sealable for fumigation. -/
  | sealable
  /-- Annex V, 3: safety cabinet or other suitable containment. -/
  | safetyCabinet
  /-- Annex V, 4: HEPA filtered input and extract air. -/
  | hepa
  /-- Annex V, 5: air pressure negative to atmosphere. -/
  | negativePressure
  /-- Annex V, 6: surfaces impervious to water and easy to clean. -/
  | imperviousSurfaces
  /-- Annex V, 7: surfaces resistant to acids, alkalis, solvents, disinfectants. -/
  | resistantSurfaces
  /-- Annex V, 8: access restricted to nominated workers. -/
  | restrictedAccess
  /-- Annex V, 9: efficient vector control. -/
  | vectorControl
  /-- Annex V, 10: specified disinfection procedures. -/
  | disinfection
  /-- Annex V, 11: safe storage of a biological agent. -/
  | safeStorage
  /-- Annex V, 12: shower before leaving the contained area. -/
  | shower
  /-- Annex V, 13: validated inactivation process for animal carcases. -/
  | carcassInactivation
  /-- Annex V, 14: the laboratory contains its own equipment. -/
  | ownEquipment
  /-- Annex V, 15: observation window or alternative. -/
  | observationWindow
  deriving DecidableEq, Repr

/-- Annex V: all laboratory measures. -/
def labMeasures : List LabMeasure :=
  [.separated, .sealable, .safetyCabinet, .hepa, .negativePressure, .imperviousSurfaces,
   .resistantSurfaces, .restrictedAccess, .vectorControl, .disinfection, .safeStorage, .shower,
   .carcassInactivation, .ownEquipment, .observationWindow]

/-- Annex V, column B: the entry for a measure at a containment level. -/
def annexV : LabMeasure → Level → Requirement
  | .separated, .l2 => .no | .separated, .l3 => .recommended | .separated, .l4 => .yes
  | .sealable, .l2 => .no | .sealable, .l3 => .recommended | .sealable, .l4 => .yes
  | .safetyCabinet, .l2 => .whereAppropriate | .safetyCabinet, .l3 => .yesQualified
  | .safetyCabinet, .l4 => .yes
  | .hepa, .l2 => .no | .hepa, .l3 => .yesQualified | .hepa, .l4 => .yes
  | .negativePressure, .l2 => .no | .negativePressure, .l3 => .recommended
  | .negativePressure, .l4 => .yes
  | .imperviousSurfaces, .l2 => .yesQualified | .imperviousSurfaces, .l3 => .yesQualified
  | .imperviousSurfaces, .l4 => .yes
  | .resistantSurfaces, .l2 => .recommended | .resistantSurfaces, .l3 => .yes
  | .resistantSurfaces, .l4 => .yes
  | .restrictedAccess, .l2 => .recommended | .restrictedAccess, .l3 => .yes
  | .restrictedAccess, .l4 => .yes
  | .vectorControl, .l2 => .recommended | .vectorControl, .l3 => .yes | .vectorControl, .l4 => .yes
  | .disinfection, _ => .yes
  | .safeStorage, _ => .yes
  | .shower, .l2 => .no | .shower, .l3 => .recommended | .shower, .l4 => .recommended
  | .carcassInactivation, .l2 => .recommended | .carcassInactivation, .l3 => .yesQualified
  | .carcassInactivation, .l4 => .yes
  | .ownEquipment, .l2 => .no | .ownEquipment, .l3 => .recommended | .ownEquipment, .l4 => .yes
  | .observationWindow, .l2 => .recommended | .observationWindow, .l3 => .recommended
  | .observationWindow, .l4 => .yes

/-- Annex VI, column A: the 18 containment measures for industrial processes. -/
inductive ProcessMeasure where
  /-- Annex VI, 1: closed system separating the process from the environment. -/
  | closedSystem
  /-- Annex VI, 2: treatment of exhaust gases. -/
  | exhaustGases
  /-- Annex VI, 3: sample collection, addition and transfer. -/
  | sampling
  /-- Annex VI, 4: bulk culture fluids inactivated before removal. -/
  | bulkFluids
  /-- Annex VI, 5: seals. -/
  | seals
  /-- Annex VI, 6: controlled area contains spillage of the entire contents. -/
  | spillage
  /-- Annex VI, 7: controlled area sealable for fumigation. -/
  | sealableArea
  /-- Annex VI, 8: decontamination and washing facilities for personnel. -/
  | washing
  /-- Annex VI, 9: HEPA filtered input and extract air. -/
  | hepa
  /-- Annex VI, 10: air pressure negative to atmosphere. -/
  | negativePressure
  /-- Annex VI, 11: adequate ventilation. -/
  | ventilation
  /-- Annex VI, 12: closed systems located within a controlled area. -/
  | controlledArea
  /-- Annex VI, 13: biohazard signs posted. -/
  | biohazardSigns
  /-- Annex VI, 14: access restricted to nominated personnel. -/
  | restrictedAccess
  /-- Annex VI, 15: shower before leaving the controlled area. -/
  | shower
  /-- Annex VI, 16: protective clothing. -/
  | protectiveClothing
  /-- Annex VI, 17: effluent from sinks and showers collected and inactivated. -/
  | effluentCollected
  /-- Annex VI, 18: effluent treatment before final discharge. -/
  | effluentTreatment
  deriving DecidableEq, Repr

/-- Annex VI: all process measures. -/
def processMeasures : List ProcessMeasure :=
  [.closedSystem, .exhaustGases, .sampling, .bulkFluids, .seals, .spillage, .sealableArea,
   .washing, .hepa, .negativePressure, .ventilation, .controlledArea, .biohazardSigns,
   .restrictedAccess, .shower, .protectiveClothing, .effluentCollected, .effluentTreatment]

/-- Annex VI, column B: the entry for a measure at a containment level. -/
def annexVI : ProcessMeasure → Level → Requirement
  | .closedSystem, _ => .yes
  | .exhaustGases, .l2 => .yesQualified | .exhaustGases, _ => .yes
  | .sampling, .l2 => .yesQualified | .sampling, _ => .yes
  | .bulkFluids, _ => .yes
  | .seals, .l2 => .yesQualified | .seals, _ => .yes
  | .spillage, .l2 => .no | .spillage, .l3 => .recommended | .spillage, .l4 => .yes
  | .sealableArea, .l2 => .no | .sealableArea, .l3 => .recommended | .sealableArea, .l4 => .yes
  | .washing, _ => .yes
  | .hepa, .l2 => .no | .hepa, .l3 => .recommended | .hepa, .l4 => .yes
  | .negativePressure, .l2 => .no | .negativePressure, .l3 => .recommended
  | .negativePressure, .l4 => .yes
  | .ventilation, .l4 => .yes | .ventilation, _ => .recommended
  | .controlledArea, .l4 => .yes | .controlledArea, _ => .recommended
  | .biohazardSigns, .l2 => .recommended | .biohazardSigns, _ => .yes
  | .restrictedAccess, .l2 => .recommended | .restrictedAccess, _ => .yes
  | .shower, .l2 => .no | .shower, .l3 => .recommended | .shower, .l4 => .yes
  | .protectiveClothing, .l2 => .yesQualified | .protectiveClothing, _ => .yes
  | .effluentCollected, .l2 => .no | .effluentCollected, .l3 => .recommended
  | .effluentCollected, .l4 => .yes
  | .effluentTreatment, _ => .yes

/-- Annex V: the entries never weaken from level 2 to level 3 to level 4. -/
theorem annexV_mono (m : LabMeasure) :
    (annexV m .l2).rank ≤ (annexV m .l3).rank ∧
      (annexV m .l3).rank ≤ (annexV m .l4).rank := by
  cases m <;> decide

/-- Annex VI: the entries never weaken from level 2 to level 3 to level 4. -/
theorem annexVI_mono (m : ProcessMeasure) :
    (annexVI m .l2).rank ≤ (annexVI m .l3).rank ∧
      (annexVI m .l3).rank ≤ (annexVI m .l4).rank := by
  cases m <;> decide

/-- Annex V: number of mandatory measures at levels 2, 3 and 4 (3, 9 and 14 of 15). -/
theorem annexV_mandatory_counts :
    (labMeasures.filter (fun m => (annexV m .l2).mandatory)).length = 3 ∧
    (labMeasures.filter (fun m => (annexV m .l3).mandatory)).length = 9 ∧
    (labMeasures.filter (fun m => (annexV m .l4).mandatory)).length = 14 := by decide

/-- Annex VI: number of mandatory measures at levels 2, 3 and 4 (8, 10 and all 18). -/
theorem annexVI_mandatory_counts :
    (processMeasures.filter (fun m => (annexVI m .l2).mandatory)).length = 8 ∧
    (processMeasures.filter (fun m => (annexVI m .l3).mandatory)).length = 10 ∧
    (processMeasures.filter (fun m => (annexVI m .l4).mandatory)).length = 18 := by decide

/-- Annexes V and VI, counterexample to "level 4 makes every measure mandatory": a shower is
    only recommended at level 4 in a laboratory, but mandatory in an industrial process. -/
theorem shower_lab_vs_process :
    (annexV .shower .l4).mandatory = false ∧ (annexVI .shower .l4).mandatory = true := by decide

/-! ## Art. 22: entry into force -/

/-- Art. 22: publication in OJ L 262 of 17 October 2000. -/
def published : Date := ⟨2000, 10, 17⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2000, 11, 6⟩

/-- Art. 22: the twentieth day following 17 October 2000 is 6 November 2000. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 22 (the same twentieth-day rule), checked for Directive 2020/739 (M2), published on
    4 June 2020: the date of the consolidated version, 24 June 2020, is the twentieth day
    following publication (the entry-into-force clause of
    Directive 2020/739 itself was not read in this run). -/
theorem m2_consolidation_date :
    EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2020, 6, 4⟩ none =
      ⟨2020, 6, 24⟩ := by
  decide

end EuLaw.Social.BiologicalAgents
