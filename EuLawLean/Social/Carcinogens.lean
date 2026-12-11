import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.OccupationalSafety
import EuLawLean.Social.ChemicalAgents

/-!
# Directive 2004/37/EC: carcinogens, mutagens and reprotoxic substances at work

Source: Directive 2004/37/EC of the European Parliament and of the Council of 29 April 2004 on
the protection of workers from the risks related to exposure to carcinogens, mutagens or
reprotoxic substances at work (Sixth individual Directive within the meaning of Article 16(1) of
Council Directive 89/391/EEC), OJ L 158, 30.4.2004, p. 50,
ELI <http://data.europa.eu/eli/dir/2004/37/oj>, CELEX 32004L0037.

Version used: the consolidated text 02004L0037-20240408, retrieved from CELLAR on 11 December
2026 (<http://publications.europa.eu/resource/celex/02004L0037-20240408>), which incorporates
Directive 2014/27/EU, Directive (EU) 2017/2398, Directive (EU) 2019/130, Directive (EU) 2019/983,
Regulation (EU) 2019/1243, Directive (EU) 2022/431 and Directive (EU) 2024/869. The Annex III
table was read from the HTML of that version, cell by cell (a plain-text extraction drops the
blank cells, for instance the 2-methoxyethanol value is in the ppm column). The rows added or
replaced by Directive 2026/2450 were read in the same way from the HTML of that Directive.

Later amendment, not yet consolidated, read on CELLAR in this run: Directive (EU) 2026/2450 of
21 October 2026 (OJ L, 2026/2450, 30.10.2026, ELI <http://data.europa.eu/eli/dir/2026/2450/oj>).
Art. 1 of it replaces Art. 2(a)(ii), (b)(ii) and (ba), adds a subparagraph to Art. 5(5)
(personal protective equipment as a last resort), Art. 10(3) (breaks) and Art. 18a(12); its
Annex adds point 9 (welding fumes) to Annex I, replaces the rows for polycyclic aromatic
hydrocarbons and for mercury in Annex III, adds rows for cobalt, isoprene and 1,4-dioxane, and
replaces Annex IIIa (lead unchanged, 1,4-dioxane added). Art. 2: transposition by 20 November
2028; Art. 3: entry into force on the twentieth day following publication.

Pending proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(2): workers exposed only to radiation covered by the Euratom Treaty are outside the
  Directive. Art. 1(3): Directive 89/391/EEC applies fully. Art. 1(4): for asbestos, the
  provisions of this Directive apply whenever they are more favourable.
* Art. 2(a), (b), (ba): carcinogen, mutagen, reprotoxic substance (category 1A or 1B under
  Annex I to Regulation 1272/2008, or Annex I to this Directive); Art. 2(bb), (bc) and Art. 16a:
  non-threshold and threshold reprotoxic substances, identified in the notation column of
  Annex III. Art. 2(c): limit value as a time-weighted average in the breathing zone.
* Art. 3(1): scope; Art. 3(2): assessment renewed regularly and on any change.
* Art. 4(1): replacement in so far as technically possible. Art. 5(2): closed system where
  replacement is not technically possible. Art. 5(3): otherwise exposure to a carcinogen,
  mutagen or non-threshold reprotoxic substance as low as technically possible; Art. 5(3a):
  threshold reprotoxic substances, risk reduced to a minimum; Art. 5(3b): other reprotoxic
  substances, Art. 5(3a) applies and the possible absence of a safe level is taken into
  account. Art. 5(4): exposure shall not exceed the Annex III limit value. Art. 5(5): the
  measures (a) to (m), all applied.
* Art. 7(2): in an unforeseen exposure only essential workers, protected, in the affected
  area. Art. 9: access to risk areas only for workers required to enter them.
* Art. 10(1): hygiene measures (a) to (f); Art. 10(2): workers may not be charged for them.
* Art. 11(2): where Annex IIIa sets a biological limit value, health surveillance is mandatory
  and workers are informed before assignment.
* Art. 14(3): an abnormality or an exceeded biological limit value allows the doctor to require
  surveillance of similarly exposed workers, and the risk is reassessed.
* Art. 15(1): for carcinogens and mutagens, the list of exposed workers (Art. 12(c)) and the
  medical record (Art. 14(4)) are kept for at least 40 years after the end of exposure;
  Art. 15(1a): five years for reprotoxic substances.
* Art. 16(2) and (4): limit values in Annex III, biological limit values in Annex IIIa.
* Art. 17a(2): delegation for five years from 26 July 2019, tacitly extended; report nine
  months and opposition three months before the end of each period. Art. 17a(6): two months
  for objections, extended by two months.
* Art. 18a: Commission deadlines, among them 18a(10): lead limit values assessed by 9 April 2029.
* Art. 20 and Annex IV, Part B: repeal of Directive 90/394/EEC, transposition deadlines
  31 December 1992, 27 June 2000 and 29 April 2003.
* Art. 21: entry into force on the twentieth day following publication (30 April 2004), that is
  20 May 2004.
* Annex III, all 41 rows of the consolidated text and the 2026/2450 changes, with EC and CAS
  numbers, 8-hour and short-term values, notations and transitional measures.
* Annex IIIa, lead: blood lead 30 ug Pb/100 ml until 31 December 2028, 15 from 1 January
  2029; above it, for exposure before 9 April 2026, regular surveillance below 70 (then 30)
  and continued work on a declining trend; medical surveillance above 0,015 mg/m3 (40-hour
  average) or 9 ug Pb/100 ml, or for women of childbearing age above 4,5 ug or the national
  reference value. Directive 2026/2450: 1,4-dioxane, 45 mg HEAA per g creatinine.

Case law: C-651/15 P VECCO v Commission (13 July 2017), read on CELLAR: the appeal was
dismissed; para. 42 holds that the General Court did not err in law in finding that Directives
98/24 and 2004/37, which contain no provisions specific to chromium trioxide, are not "specific
legislation" within the meaning of Art. 58(2) of Regulation 1907/2006 (REACH), so that they do
not exempt its uses from authorisation. It concerns REACH, not a rule of this
Directive, and is not modelled.

## Units

Concentrations in mg/m3 are stored in ng/m3 (0,00007 mg/m3 is 70), ppm in ppb (0,01 ppm is 10),
fibres per ml in fibres per litre (0,3 f/ml is 300). Blood lead in tenths of ug Pb/100 ml.

## Assumptions

* "Until X" in a transitional measure of Annex III excludes X: the final value applies from X.
  This is what the benzene row says expressly ("until 5 April 2024 ... from 5 April 2024"); the
  same reading is used for the rows that do not say (hardwood, chromium (VI), cadmium,
  beryllium, formaldehyde, cobalt, polycyclic aromatic hydrocarbons). The main theorem does
  not depend on this reading. In Annex IIIa, 31 December 2028 is the last day of the
  30 ug value (the text gives both dates).
* Where a row has a general and a sector transitional measure, the sector one prevails for
  that sector (chromium (VI) welding, diesel in underground mining). The steps are listed
  specific first and the first active one applies.
* "The limit value shall apply from X" is a transitional step with no limit before X.
* Cadmium, note (12): the transitional value is for the respirable fraction in Member States
  with the biomonitoring system described there, otherwise for the inhalable fraction. The final
  value is inhalable. The table gives no final respirable value, so the row-by-row comparison
  leaves cadmium out (`cadmium_respirable_incomparable`). The property still holds if, as in
  measurement practice, the respirable fraction is part of the inhalable fraction of the same
  air (`cadmium_respirable_within_inhalable`); that premise is not in the text.
* Hardwood dusts and beryllium: the transitional cells carry no fraction note; the fraction of
  the final value (inhalable) is used.
* The table is the wording of each version applied to any date: values that the amending acts
  replaced (for instance lead, 0,15 mg/m3 and 70 ug Pb/100 ml before 8 April 2024, see
  `ChemicalAgents`) are not reproduced, so dates before an amending act are outside the model.
* Formaldehyde: the transitional value is an 8-hour value (note (3)); the short-term value is
  unchanged.
* Diesel engine exhaust: the consolidated text points to note (10), but the note "Measured as
  elemental carbon" ((*1)) is the one that fits, and the notation cell is blank: no skin
  notation is recorded.
* The 2026/2450 wording applies from its entry into force, 19 November 2026, like the lead
  switch in `ChemicalAgents` at the entry into force of Directive 2024/869; Member States have
  until 20 November 2028 to transpose it.
* The 8-hour value is compared with the exposure over the shift divided by 480 minutes; the
  short-term value with the highest 15-minute average. Both are strict exceedances
  (Art. 5(4) "shall not exceed").
* An agent that is both a carcinogen or mutagen and a reprotoxic substance has its records kept
  for the longer period of Art. 15. The retention ends on the same calendar date 40 (or 5)
  years later, at the end of the month when that date does not exist.
* Annex IIIa point 1.2: for women of childbearing age, exceeding either 4,5 ug or the national
  reference value triggers medical surveillance.
* A worker above the binding biological limit value may continue work involving lead exposure
  only under the transitional rule of Annex IIIa points 1.1.1 and 1.1.2.
* Qualitative duties (assessment, hygiene, information, training) are Boolean inputs.
-/

namespace EuLaw.Social.Carcinogens

open EuLaw.Time

/-! ## Dates (Arts. 20 and 21; Directive 2026/2450) -/

/-- Art. 21: publication in OJ L 158 of 30 April 2004. -/
def published : Date := ⟨2004, 4, 30⟩

/-- Art. 21: entry into force on 20 May 2004. -/
def inForce : Date := ⟨2004, 5, 20⟩

/-- Art. 21: the twentieth day following 30 April 2004 is 20 May 2004. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 20 and Annex IV, Part B: the repealed Directive 90/394/EEC and its amendments, with
    their transposition deadlines, which the repeal leaves unaffected. -/
def annexIVPartB : List (String × Date) :=
  [("90/394/EEC", ⟨1992, 12, 31⟩), ("97/42/EC", ⟨2000, 6, 27⟩), ("1999/38/EC", ⟨2003, 4, 29⟩)]

/-- Art. 20: all the transposition deadlines of Annex IV, Part B, precede entry into force. -/
theorem annexIV_before_inForce : annexIVPartB.all (fun p => decide (p.2 < inForce)) = true := by
  decide

/-- Directive 2026/2450, Art. 3: publication on 30 October 2026. -/
def amend2026Published : Date := ⟨2026, 10, 30⟩

/-- Directive 2026/2450, Art. 3: entry into force on 19 November 2026. -/
def amend2026InForce : Date := ⟨2026, 11, 19⟩

/-- Directive 2026/2450, Art. 3: the twentieth day following 30 October 2026. -/
theorem amend2026InForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amend2026Published none = amend2026InForce := by
  decide

/-- Directive 2026/2450, Art. 2(1): transposition by 20 November 2028. -/
def amend2026Transposition : Date := ⟨2028, 11, 20⟩

/-- The wording of the Directive (Arts. 2, 5, 10, Annexes I, III, IIIa): the consolidated text
    of 8 April 2024 or the text as amended by Directive 2026/2450. -/
inductive Version where
  /-- Consolidated text 02004L0037-20240408. -/
  | consolidated2024
  /-- As amended by Directive 2026/2450. -/
  | amended2026
  deriving DecidableEq, Repr

/-- Directive 2026/2450, Art. 3: the wording in force on a date (see Assumptions). -/
def versionOn (d : Date) : Version :=
  if d.toDays < amend2026InForce.toDays then .consolidated2024 else .amended2026

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Annex I: substances, mixtures and processes (Art. 2(a)(ii), (b)(ii) and, after Directive
    2026/2450, (ba)(ii)). -/
inductive AnnexIProcess where
  /-- Annex I, point 1: manufacture of auramine. -/
  | auramine
  /-- Annex I, point 2: polycyclic aromatic hydrocarbons in coal soot, coal tar or coal pitch. -/
  | coalTarPAH
  /-- Annex I, point 3: roasting and electro-refining of cupro-nickel mattes. -/
  | cuproNickelMattes
  /-- Annex I, point 4: strong acid process in the manufacture of isopropyl alcohol. -/
  | isopropylStrongAcid
  /-- Annex I, point 5: hardwood dusts. -/
  | hardwoodDust
  /-- Annex I, point 6: respirable crystalline silica dust generated by a work process. -/
  | crystallineSilica
  /-- Annex I, point 7: dermal exposure to used engine mineral oils. -/
  | usedMineralOils
  /-- Annex I, point 8: diesel engine exhaust emissions. -/
  | dieselExhaust
  /-- Annex I, point 9 (Directive 2026/2450): fumes from welding processes containing a
      category 1A or 1B carcinogen, mutagen or reproductive toxicant. -/
  | weldingFumes
  deriving DecidableEq, Repr

/-- Annex I: the points listed in a version. -/
def annexI : Version → List AnnexIProcess
  | .consolidated2024 => [.auramine, .coalTarPAH, .cuproNickelMattes, .isopropylStrongAcid,
      .hardwoodDust, .crystallineSilica, .usedMineralOils, .dieselExhaust]
  | .amended2026 => [.auramine, .coalTarPAH, .cuproNickelMattes, .isopropylStrongAcid,
      .hardwoodDust, .crystallineSilica, .usedMineralOils, .dieselExhaust, .weldingFumes]

/-- Art. 2(a) to (ba): the facts about an agent that decide its category. -/
structure AgentFacts where
  /-- Art. 2(a)(i): meets the criteria for a category 1A or 1B carcinogen (Reg 1272/2008). -/
  clpCarcinogen : Bool
  /-- Art. 2(b)(i): meets the criteria for a category 1A or 1B germ cell mutagen. -/
  clpMutagen : Bool
  /-- Art. 2(ba)(i): meets the criteria for a category 1A or 1B reproductive toxicant. -/
  clpReprotoxic : Bool
  /-- Art. 2(a)(ii): referred to in Annex I, or released by a process referred to there. -/
  annexIProcess : Option AnnexIProcess
  /-- Art. 2(a)(ii) as amended by Directive 2026/2450: has carcinogenic effects. -/
  carcinogenicEffects : Bool
  /-- Art. 2(b)(ii) as amended: has mutagenic effects. -/
  mutagenicEffects : Bool
  /-- Art. 2(ba)(ii) as amended: has reprotoxic effects. -/
  reprotoxicEffects : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a), (b), (ba)(ii): the agent is in (or released by a process in) Annex I of the
    version. -/
def AgentFacts.inAnnexI (v : Version) (a : AgentFacts) : Bool :=
  match a.annexIProcess with
  | some p => (annexI v).contains p
  | none => false

/-- Art. 2(a): carcinogen. Directive 2026/2450 requires carcinogenic effects for Annex I. -/
def AgentFacts.isCarcinogen (v : Version) (a : AgentFacts) : Bool :=
  a.clpCarcinogen || (a.inAnnexI v && (v == .consolidated2024 || a.carcinogenicEffects))

/-- Art. 2(b): mutagen. Directive 2026/2450 requires mutagenic effects for Annex I. -/
def AgentFacts.isMutagen (v : Version) (a : AgentFacts) : Bool :=
  a.clpMutagen || (a.inAnnexI v && (v == .consolidated2024 || a.mutagenicEffects))

/-- Art. 2(ba): reprotoxic substance; Annex I counts only after Directive 2026/2450. -/
def AgentFacts.isReprotoxic (v : Version) (a : AgentFacts) : Bool :=
  a.clpReprotoxic || (v == .amended2026 && a.inAnnexI v && a.reprotoxicEffects)

/-- Arts. 1(1) and 3(1): the agent is a carcinogen, mutagen or reprotoxic substance. -/
def AgentFacts.covered (v : Version) (a : AgentFacts) : Bool :=
  a.isCarcinogen v || a.isMutagen v || a.isReprotoxic v

/-- Art. 2(a)(ii) and (b)(ii), consolidated text: an Annex I agent is both a carcinogen and a
    mutagen, whatever its effects. -/
theorem annexI_both_2024 (a : AgentFacts) (h : a.inAnnexI .consolidated2024 = true) :
    a.isCarcinogen .consolidated2024 = true ∧ a.isMutagen .consolidated2024 = true := by
  simp [AgentFacts.isCarcinogen, AgentFacts.isMutagen, h]

/-- Art. 2(ba), consolidated text: a reprotoxic substance must meet the CLP criteria. -/
theorem reprotoxic_2024_clp_only (a : AgentFacts) :
    a.isReprotoxic .consolidated2024 = a.clpReprotoxic := by
  simp [AgentFacts.isReprotoxic]

/-- Art. 1(2) and 3(1): the activities within the Directive. -/
def applies (v : Version) (agents : List AgentFacts) (onlyEuratomRadiation : Bool) : Bool :=
  !onlyEuratomRadiation && agents.any (AgentFacts.covered v)

/-- Art. 1(4): for asbestos, a provision of this Directive applies where it is more favourable
    to health and safety than Directive 2009/148/EC. -/
def appliesToAsbestos (moreFavourable : Bool) : Bool := moreFavourable

/-- Art. 3(2): the assessment is renewed in any event on a change of conditions. -/
def reassessmentDue (regularRenewalDue changeAffectingExposure : Bool) : Bool :=
  regularRenewalDue || changeAffectingExposure

/-! ## Annex III: units, notations and the table -/

/-- Annex III, notes (5) to (7): the unit of a limit value (see Units). -/
inductive LimitUnit where
  /-- Note (5): mg/m3, stored in ng/m3. -/
  | mgM3
  /-- Note (6): ppm, stored in ppb. -/
  | ppm
  /-- Note (7): fibres per ml, stored in fibres per litre. -/
  | fMl
  deriving DecidableEq, Repr

/-- Annex III, notes (8), (9), (11), (12), (15) to (19), (*1): the fraction or basis of a
    value. -/
inductive Basis where
  /-- No fraction note. -/
  | stated
  /-- Notes (8), (11), (16), (18): inhalable fraction. -/
  | inhalable
  /-- Notes (9), (15), (19): respirable fraction. -/
  | respirable
  /-- Note (*1): measured as elemental carbon. -/
  | elementalCarbon
  /-- Note (17) of Directive 2026/2450: measured as benzo[a]pyrene. -/
  | benzoAPyrene
  deriving DecidableEq, Repr

/-- Art. 2(c) and Annex III: one limit value. -/
structure Limit where
  /-- Annex III: unit column. -/
  unit : LimitUnit
  /-- Annex III: fraction note. -/
  basis : Basis
  /-- Annex III: value in the stored unit. -/
  value : Nat
  deriving DecidableEq, Repr

/-- Annex III: a value in mg/m3, given in ng/m3. -/
def mg (ng : Nat) (b : Basis := .stated) : Limit := ⟨.mgM3, b, ng⟩

/-- Annex III: a value in ppm, given in ppb. -/
def ppm (ppb : Nat) : Limit := ⟨.ppm, .stated, ppb⟩

/-- Annex III: a value in fibres per ml, given in fibres per litre. -/
def fibres (perLitre : Nat) : Limit := ⟨.fMl, .stated, perLitre⟩

/-- Annex III, notation column, notes (10), (13), (14); Arts. 2(bb), 2(bc) and 16a. -/
inductive Notation where
  /-- Note (10): substantial contribution to the body burden via dermal exposure. -/
  | skin
  /-- Notes (13), (14): sensitisation of the skin. -/
  | dermalSensitisation
  /-- Note (13): sensitisation of the respiratory tract. -/
  | respiratorySensitisation
  /-- Art. 2(bb): non-threshold reprotoxic substance. -/
  | nonThresholdReprotoxic
  /-- Art. 2(bc): threshold reprotoxic substance. -/
  | thresholdReprotoxic
  deriving DecidableEq, Repr

/-- Annex III: the agents with a row, in the order of the table. -/
inductive Agent where
  | hardwoodDust | chromiumVI | refractoryCeramicFibres | crystallineSilica | benzene
  | vinylChloride | ethyleneOxide | epoxypropane | trichloroethylene | acrylamide
  | nitropropane | oToluidine | methylenedianiline | epichlorohydrine | ethyleneDibromide
  | butadiene | ethyleneDichloride | hydrazine | bromoethylene | dieselExhaust | pahMixtures
  | usedMineralOils | cadmium | beryllium | arsenic | formaldehyde | moca | acrylonitrile
  | nickel | lead | dimethylacetamide | nitrobenzene | dimethylformamide | methoxyethanol
  | methoxyethylAcetate | ethoxyethanol | ethoxyethylAcetate | nmp | mercury | bisphenolA
  | carbonMonoxide | cobalt | isoprene | dioxane
  deriving DecidableEq, Repr

/-- Annex III, transitional measures: sectors named in the table. -/
inductive Sector where
  /-- Chromium (VI): welding or plasma cutting or similar processes that generate fume. -/
  | weldingFume
  /-- Diesel engine exhaust: underground mining and tunnel construction. -/
  | undergroundMiningTunnelling
  /-- Arsenic: copper smelting. -/
  | copperSmelting
  /-- Formaldehyde: health care, funeral and embalming. -/
  | healthCareFuneralEmbalming
  /-- PAH (Directive 2026/2450), (1): steel and iron foundries, ferroalloy manufacturers. -/
  | steelIronFoundries
  /-- PAH, (2): aluminium manufacturers. -/
  | aluminium
  /-- PAH, (3): carbon and graphite manufacturers. -/
  | carbonGraphite
  /-- PAH, (4): coking plants. -/
  | coking
  /-- PAH, (5): coal tar distillation. -/
  | coalTarDistillation
  /-- PAH, (6): refractory products manufacturers. -/
  | refractoryProducts
  /-- PAH, (7): train track welding. -/
  | trainTrackWelding
  /-- PAH, (8): other non-ferrous metallurgical processes. -/
  | otherNonFerrous
  /-- PAH, (9): metal casting. -/
  | metalCasting
  deriving DecidableEq, Repr

/-- Annex III, transitional measures: whom a transitional step covers. -/
inductive Scope where
  /-- Every workplace. -/
  | all
  /-- Workplaces in one of the sectors. -/
  | sectors (l : List Sector)
  /-- Cadmium, note (12): Member States with a biomonitoring system with a biological limit
      value not exceeding 0,002 mg Cd/g creatinine in urine. -/
  | cadmiumBiomonitoring
  deriving DecidableEq, Repr

/-- Annex III, transitional measures: the facts about a workplace. -/
structure Workplace where
  /-- Sectors of the workplace. -/
  sectors : List Sector
  /-- Annex III, note (12): the Member State has the cadmium biomonitoring system. -/
  cadmiumBiomonitoring : Bool
  deriving DecidableEq, Repr

/-- Annex III: a workplace in no named sector, in a Member State without note (12)
    biomonitoring. -/
def Workplace.general : Workplace := ⟨[], false⟩

/-- Annex III, transitional measures: whether a scope covers a workplace. -/
def Scope.covers : Scope → Workplace → Bool
  | .all, _ => true
  | .sectors l, w => l.any (fun s => w.sectors.contains s)
  | .cadmiumBiomonitoring, w => w.cadmiumBiomonitoring

/-- Annex III, column "Transitional measures": a step that applies before `endsOn` (exclusive,
    see Assumptions) in place of the final values. An empty list means no limit yet ("the
    limit value shall apply from"). -/
structure Step where
  /-- Annex III: whom the step covers. -/
  scope : Scope
  /-- Annex III: first day on which the step no longer applies. -/
  endsOn : Date
  /-- Annex III: 8-hour values during the step. -/
  twa : List Limit
  /-- Annex III: short-term values during the step; `none` keeps the final ones. -/
  stel : Option (List Limit) := none

/-- Annex III: one row of the table. -/
structure Row where
  /-- Annex III: the agent. -/
  agent : Agent
  /-- Annex III: name of agent, as in the text. -/
  name : String
  /-- Annex III, note (1): EC number ("" where blank). -/
  ec : String := ""
  /-- Annex III, note (2): CAS number ("" where blank). -/
  cas : String := ""
  /-- Annex III, note (3): 8-hour time-weighted average values. -/
  twa : List Limit := []
  /-- Annex III, note (4): short-term values (15 minutes). -/
  stel : List Limit := []
  /-- Annex III: notations. -/
  notations : List Notation := []
  /-- Annex III: transitional measures, specific first. -/
  steps : List Step := []

/-- Annex III: hardwood dusts; transitional 3 mg/m3 until 17 January 2023. -/
def hardwoodRow : Row :=
  { agent := .hardwoodDust, name := "Hardwood dusts", twa := [mg 2000000 .inhalable],
    steps := [⟨.all, ⟨2023, 1, 17⟩, [mg 3000000 .inhalable], none⟩] }

/-- Annex III: chromium (VI) compounds (as chromium); transitional 0,010 mg/m3, and 0,025 for
    welding or plasma cutting, until 17 January 2025. -/
def chromiumRow : Row :=
  { agent := .chromiumVI, name := "Chromium (VI) compounds which are carcinogens within the meaning of point (i) of Article 2(a) (as chromium)",
    twa := [mg 5000],
    steps := [⟨.sectors [.weldingFume], ⟨2025, 1, 17⟩, [mg 25000], none⟩,
              ⟨.all, ⟨2025, 1, 17⟩, [mg 10000], none⟩] }

/-- Annex III: benzene; transitional 1 ppm (3,25 mg/m3) until 5 April 2024, then 0,5 ppm
    (1,65 mg/m3) until 5 April 2026. -/
def benzeneRow : Row :=
  { agent := .benzene, name := "Benzene", ec := "200-753-7", cas := "71-43-2",
    twa := [mg 660000, ppm 200], notations := [.skin],
    steps := [⟨.all, ⟨2024, 4, 5⟩, [mg 3250000, ppm 1000], none⟩,
              ⟨.all, ⟨2026, 4, 5⟩, [mg 1650000, ppm 500], none⟩] }

/-- Annex III: diesel engine exhaust emissions, 0,05 mg/m3 as elemental carbon, from
    21 February 2023, and from 21 February 2026 in underground mining and tunnel construction. -/
def dieselRow : Row :=
  { agent := .dieselExhaust, name := "Diesel engine exhaust emissions",
    twa := [mg 50000 .elementalCarbon],
    steps := [⟨.sectors [.undergroundMiningTunnelling], ⟨2026, 2, 21⟩, [], none⟩,
              ⟨.all, ⟨2023, 2, 21⟩, [], none⟩] }

/-- Annex III, consolidated text: polycyclic aromatic hydrocarbons mixtures, skin notation, no
    value. -/
def pahRow2024 : Row :=
  { agent := .pahMixtures, name := "Polycyclic aromatic hydrocarbons mixtures, particularly those containing benzo[a]pyrene, which are carcinogens within the meaning of this Directive",
    notations := [.skin] }

/-- Annex III as amended by Directive 2026/2450: PAH mixtures, 0,00007 mg/m3 as
    benzo[a]pyrene; 0,00014 until 20 November 2033 in the nine listed sectors. -/
def pahRow2026 : Row :=
  { agent := .pahMixtures, name := "Polycyclic aromatic hydrocarbons mixtures, particularly those containing benzo[a]pyrene, which are carcinogens, mutagens or reprotoxic substances as defined in this Directive",
    twa := [mg 70 .benzoAPyrene], notations := [.skin],
    steps := [⟨.sectors [.steelIronFoundries, .aluminium, .carbonGraphite, .coking,
      .coalTarDistillation, .refractoryProducts, .trainTrackWelding, .otherNonFerrous,
      .metalCasting], ⟨2033, 11, 20⟩, [mg 140 .benzoAPyrene], none⟩] }

/-- Annex III: cadmium and its inorganic compounds, 0,001 mg/m3 inhalable; transitional
    0,004 mg/m3 until 11 July 2027 (note (12): respirable in biomonitoring Member States). -/
def cadmiumRow : Row :=
  { agent := .cadmium, name := "Cadmium and its inorganic compounds",
    twa := [mg 1000 .inhalable],
    steps := [⟨.cadmiumBiomonitoring, ⟨2027, 7, 11⟩, [mg 4000 .respirable], none⟩,
              ⟨.all, ⟨2027, 7, 11⟩, [mg 4000 .inhalable], none⟩] }

/-- Annex III: beryllium, 0,0002 mg/m3 inhalable; 0,0006 until 11 July 2026. -/
def berylliumRow : Row :=
  { agent := .beryllium, name := "Beryllium and inorganic beryllium compounds",
    twa := [mg 200 .inhalable], notations := [.dermalSensitisation, .respiratorySensitisation],
    steps := [⟨.all, ⟨2026, 7, 11⟩, [mg 600 .inhalable], none⟩] }

/-- Annex III: arsenic acid, its salts and inorganic arsenic compounds, 0,01 mg/m3 inhalable;
    for copper smelting from 11 July 2023. -/
def arsenicRow : Row :=
  { agent := .arsenic, name := "Arsenic acid and its salts, as well as inorganic arsenic compounds",
    twa := [mg 10000 .inhalable],
    steps := [⟨.sectors [.copperSmelting], ⟨2023, 7, 11⟩, [], none⟩] }

/-- Annex III: formaldehyde; 0,62 mg/m3 or 0,5 ppm (8 hours) for health care, funeral and
    embalming until 11 July 2024. -/
def formaldehydeRow : Row :=
  { agent := .formaldehyde, name := "Formaldehyde", ec := "200-001-8", cas := "50-00-0",
    twa := [mg 370000, ppm 300], stel := [mg 740000, ppm 600],
    notations := [.dermalSensitisation],
    steps := [⟨.sectors [.healthCareFuneralEmbalming], ⟨2024, 7, 11⟩, [mg 620000, ppm 500], none⟩] }

/-- Annex III: acrylonitrile; the limit values apply from 5 April 2026. -/
def acrylonitrileRow : Row :=
  { agent := .acrylonitrile, name := "Acrylonitrile", ec := "203-466-5", cas := "107-13-1",
    twa := [mg 1000000, ppm 450], stel := [mg 4000000, ppm 1800],
    notations := [.skin, .dermalSensitisation],
    steps := [⟨.all, ⟨2026, 4, 5⟩, [], some []⟩] }

/-- Annex III: nickel compounds, 0,01 mg/m3 respirable and 0,05 inhalable (as nickel) from
    18 January 2025; until then 0,1 mg/m3 inhalable. -/
def nickelRow : Row :=
  { agent := .nickel, name := "Nickel compounds",
    twa := [mg 10000 .respirable, mg 50000 .inhalable],
    notations := [.dermalSensitisation, .respiratorySensitisation],
    steps := [⟨.all, ⟨2025, 1, 18⟩, [mg 100000 .inhalable], none⟩] }

/-- Annex III (Directive 2024/869): lead and its inorganic compounds, 0,03 mg/m3 inhalable,
    non-threshold reprotoxic substance. -/
def leadRow : Row :=
  { agent := .lead, name := "Lead and its inorganic compounds", twa := [mg 30000 .inhalable],
    notations := [.nonThresholdReprotoxic] }

/-- Annex III, consolidated text: mercury and divalent inorganic mercury compounds, 0,02 mg/m3
    (as mercury). -/
def mercuryRow2024 : Row :=
  { agent := .mercury, name := "Mercury and divalent inorganic mercury compounds including mercuric oxide and mercuric chloride (measured as mercury)",
    twa := [mg 20000] }

/-- Annex III as amended by Directive 2026/2450: the mercury row renamed, value unchanged. -/
def mercuryRow2026 : Row :=
  { mercuryRow2024 with
    name := "Mercury and divalent inorganic mercury compounds that fall within the scope of this Directive (measured as mercury)" }

/-- Annex III as amended by Directive 2026/2450: cobalt, 0,01 mg/m3 inhalable and 0,0025
    respirable (as cobalt); 0,02 and 0,0042 until 20 November 2032. -/
def cobaltRow : Row :=
  { agent := .cobalt, name := "Cobalt and inorganic cobalt compounds",
    twa := [mg 10000 .inhalable, mg 2500 .respirable],
    notations := [.dermalSensitisation, .respiratorySensitisation],
    steps := [⟨.all, ⟨2032, 11, 20⟩, [mg 20000 .inhalable, mg 4200 .respirable], none⟩] }

/-- Annex III, the rows before PAH (consolidated text). -/
def rowsA : List Row :=
  [hardwoodRow, chromiumRow,
   { agent := .refractoryCeramicFibres, name := "Refractory ceramic fibres which are carcinogens within the meaning of point (i) of Article 2(a)",
     twa := [fibres 300] },
   { agent := .crystallineSilica, name := "Respirable crystalline silica dust",
     twa := [mg 100000 .respirable] },
   benzeneRow,
   { agent := .vinylChloride, name := "Vinyl chloride monomer", ec := "200-831-0", cas := "75-01-4",
     twa := [mg 2600000, ppm 1000] },
   { agent := .ethyleneOxide, name := "Ethylene oxide", ec := "200-849-9", cas := "75-21-8",
     twa := [mg 1800000, ppm 1000], notations := [.skin] },
   { agent := .epoxypropane, name := "1,2-Epoxypropane", ec := "200-879-2", cas := "75-56-9",
     twa := [mg 2400000, ppm 1000] },
   { agent := .trichloroethylene, name := "Trichloroethylene", ec := "201-167-4", cas := "79-01-6",
     twa := [mg 54700000, ppm 10000], stel := [mg 164100000, ppm 30000], notations := [.skin] },
   { agent := .acrylamide, name := "Acrylamide", ec := "201-173-7", cas := "79-06-1",
     twa := [mg 100000], notations := [.skin] },
   { agent := .nitropropane, name := "2-Nitropropane", ec := "201-209-1", cas := "79-46-9",
     twa := [mg 18000000, ppm 5000] },
   { agent := .oToluidine, name := "o-Toluidine", ec := "202-429-0", cas := "95-53-4",
     twa := [mg 500000, ppm 100], notations := [.skin] },
   { agent := .methylenedianiline, name := "4,4′-Methylenedianiline", ec := "202-974-4", cas := "101-77-9",
     twa := [mg 80000], notations := [.skin] },
   { agent := .epichlorohydrine, name := "Epichlorohydrine", ec := "203-439-8", cas := "106-89-8",
     twa := [mg 1900000], notations := [.skin] },
   { agent := .ethyleneDibromide, name := "Ethylene dibromide", ec := "203-444-5", cas := "106-93-4",
     twa := [mg 800000, ppm 100], notations := [.skin] },
   { agent := .butadiene, name := "1,3-Butadiene", ec := "203-450-8", cas := "106-99-0",
     twa := [mg 2200000, ppm 1000] },
   { agent := .ethyleneDichloride, name := "Ethylene dichloride", ec := "203-458-1", cas := "107-06-2",
     twa := [mg 8200000, ppm 2000], notations := [.skin] },
   { agent := .hydrazine, name := "Hydrazine", ec := "206-114-9", cas := "302-01-2",
     twa := [mg 13000, ppm 10], notations := [.skin] },
   { agent := .bromoethylene, name := "Bromoethylene", ec := "209-800-6", cas := "593-60-2",
     twa := [mg 4400000, ppm 1000] },
   dieselRow]

/-- Annex III, the rows after PAH up to mercury (consolidated text). -/
def rowsB : List Row :=
  [{ agent := .usedMineralOils, name := "Mineral oils that have been used before in internal combustion engines to lubricate and cool the moving parts within the engine",
     notations := [.skin] },
   cadmiumRow, berylliumRow, arsenicRow, formaldehydeRow,
   { agent := .moca, name := "4,4′-Methylene-bis (2-chloroaniline)", ec := "202-918-9", cas := "101-14-4",
     twa := [mg 10000], notations := [.skin] },
   acrylonitrileRow, nickelRow, leadRow,
   { agent := .dimethylacetamide, name := "N,N-Dimethylacetamide", ec := "204-826-4", cas := "127-19-5",
     twa := [mg 36000000, ppm 10000], stel := [mg 72000000, ppm 20000], notations := [.skin] },
   { agent := .nitrobenzene, name := "Nitrobenzene", ec := "202-716-0", cas := "98-95-3",
     twa := [mg 1000000, ppm 200], notations := [.skin] },
   { agent := .dimethylformamide, name := "N,N Dimethylformamide", ec := "200-679-5", cas := "68-12-2",
     twa := [mg 15000000, ppm 5000], stel := [mg 30000000, ppm 10000], notations := [.skin] },
   { agent := .methoxyethanol, name := "2-Methoxyethanol", ec := "203-713-7", cas := "109-86-4",
     twa := [ppm 1000], notations := [.skin] },
   { agent := .methoxyethylAcetate, name := "2-Methyoxyethyl acetate", ec := "203-772-9", cas := "110-49-6",
     twa := [ppm 1000], notations := [.skin] },
   { agent := .ethoxyethanol, name := "2-Ethoxy ethanol", ec := "203-804-1", cas := "110-80-5",
     twa := [mg 8000000, ppm 2000], notations := [.skin] },
   { agent := .ethoxyethylAcetate, name := "2-Ethoxyethyl acetate", ec := "203-839-2", cas := "111-15-9",
     twa := [mg 11000000, ppm 2000], notations := [.skin] },
   { agent := .nmp, name := "1-Methyl-2-pyrrolidone", ec := "212-828-1", cas := "872-50-4",
     twa := [mg 40000000, ppm 10000], stel := [mg 80000000, ppm 20000], notations := [.skin] }]

/-- Annex III, the last two rows of the consolidated text (after mercury). -/
def rowsC : List Row :=
  [{ agent := .bisphenolA, name := "Bisphenol A; 4,4′-Isopropylidenediphenol", ec := "201-245-8", cas := "80-05-7",
     twa := [mg 2000000 .inhalable] },
   { agent := .carbonMonoxide, name := "Carbon monoxide", ec := "211-128-3", cas := "630-08-0",
     twa := [mg 23000000, ppm 20000], stel := [mg 117000000, ppm 100000] }]

/-- Annex III, rows added by Directive 2026/2450 (cobalt, isoprene, 1,4-dioxane). -/
def rows2026 : List Row :=
  [cobaltRow,
   { agent := .isoprene, name := "Isoprene", ec := "201-143-3", cas := "78-79-5",
     twa := [mg 8500000, ppm 3000] },
   { agent := .dioxane, name := "1,4-dioxane", ec := "204-661-8", cas := "123-91-1",
     twa := [mg 7300000, ppm 2000], stel := [mg 73000000, ppm 20000], notations := [.skin] }]

/-- Art. 16(2) and Annex III, point A: the table in each version. -/
def annexIII : Version → List Row
  | .consolidated2024 => rowsA ++ [pahRow2024] ++ rowsB ++ [mercuryRow2024] ++ rowsC
  | .amended2026 => rowsA ++ [pahRow2026] ++ rowsB ++ [mercuryRow2026] ++ rowsC ++ rows2026

/-- Annex III: 41 rows in the consolidated text, 44 after Directive 2026/2450. -/
theorem annexIII_length :
    (annexIII .consolidated2024).length = 41 ∧ (annexIII .amended2026).length = 44 := by decide

/-- Annex III: each agent has at most one row. -/
theorem annexIII_agents_distinct (v : Version) : ((annexIII v).map Row.agent).Nodup := by
  cases v <;> decide

/-- Annex III: the row of an agent, if any. -/
def rowOf (v : Version) (a : Agent) : Option Row := (annexIII v).find? (fun r => r.agent == a)

/-- Arts. 2(bb), 2(bc), 16a: how Annex III classifies a reprotoxic substance. -/
inductive ReproClass where
  /-- Art. 2(bb): non-threshold. -/
  | nonThreshold
  /-- Art. 2(bc): threshold. -/
  | threshold
  /-- Art. 5(3b): neither identified. -/
  | unidentified
  deriving DecidableEq, Repr

/-- Arts. 2(bb), 2(bc), 16a: the class read from the notation column. -/
def reproClass (v : Version) (a : Agent) : ReproClass :=
  match rowOf v a with
  | some r => if r.notations.contains .nonThresholdReprotoxic then .nonThreshold
      else if r.notations.contains .thresholdReprotoxic then .threshold else .unidentified
  | none => .unidentified

/-- Art. 2(bb) and Annex III: lead is the only non-threshold reprotoxic substance identified;
    no threshold reprotoxic substance is identified. -/
theorem reproClass_lead (v : Version) :
    reproClass v .lead = .nonThreshold ∧
      (annexIII v).all (fun r => r.agent == .lead || !r.notations.contains .nonThresholdReprotoxic) ∧
      (annexIII v).all (fun r => !r.notations.contains .thresholdReprotoxic) := by
  cases v <;> decide

/-! ## Art. 5(4): the exposure check -/

/-- Annex III, transitional measures: a step applies to a workplace on a date. -/
def Step.active (s : Step) (w : Workplace) (d : Date) : Bool :=
  s.scope.covers w && decide (d.toDays < s.endsOn.toDays)

/-- Annex III, transitional measures: the step that applies, the first active one. -/
def Row.activeStep (r : Row) (w : Workplace) (d : Date) : Option Step :=
  r.steps.find? (fun s => s.active w d)

/-- Art. 5(4) and Annex III: the 8-hour values that apply on a date. -/
def Row.twaOn (r : Row) (w : Workplace) (d : Date) : List Limit :=
  match r.activeStep w d with
  | some s => s.twa
  | none => r.twa

/-- Art. 5(4) and Annex III: the short-term values that apply on a date. -/
def Row.stelOn (r : Row) (w : Workplace) (d : Date) : List Limit :=
  match r.activeStep w d with
  | some s => s.stel.getD r.stel
  | none => r.stel

/-- Art. 5(4): a measured quantity `x` exceeds one of the limits of its unit and fraction;
    `scale` is the reference period in minutes (480 for the 8-hour value, 1 when `x` is
    already an average). -/
def exceeds (scale : Nat) (limits : List Limit) (u : LimitUnit) (b : Basis) (x : Nat) : Bool :=
  limits.any (fun l => decide (l.unit = u ∧ l.basis = b ∧ l.value * scale < x))

/-- Art. 2(c) and Annex III, notes (3) and (4): an exposure in one unit and fraction. -/
structure Exposure where
  /-- Annex III: unit of the measurement. -/
  unit : LimitUnit
  /-- Annex III: fraction measured. -/
  basis : Basis
  /-- Note (3): concentration and minutes of each part of the shift. -/
  shift : List (Nat × Nat)
  /-- Note (4): highest 15-minute average concentration. -/
  peak15 : Nat
  deriving DecidableEq, Repr

/-- Annex III, note (3): concentration times minutes over the shift. -/
def Exposure.dose (e : Exposure) : Nat := (e.shift.map (fun p => p.1 * p.2)).sum

/-- Art. 5(4): compliance with a set of 8-hour and short-term values. -/
def compliesWith (twa stel : List Limit) (e : Exposure) : Bool :=
  !exceeds 480 twa e.unit e.basis e.dose && !exceeds 1 stel e.unit e.basis e.peak15

/-- Art. 5(4): compliance on a date, transitional measures included. -/
def Row.compliesOn (r : Row) (w : Workplace) (d : Date) (e : Exposure) : Bool :=
  compliesWith (r.twaOn w d) (r.stelOn w d) e

/-- Art. 5(4): compliance with the final values of the row. -/
def Row.compliesFinal (r : Row) (e : Exposure) : Bool := compliesWith r.twa r.stel e

/-- Annex III: every transitional value has a final value of the same unit and fraction that is
    not higher. -/
def covers (final trans : List Limit) : Bool :=
  trans.all (fun t => final.any (fun f => decide (f.unit = t.unit ∧ f.basis = t.basis ∧ f.value ≤ t.value)))

/-- Annex III: no transitional step of the row is stricter than the final values. -/
def Row.finalStrictest (r : Row) : Bool :=
  r.steps.all (fun s => covers r.twa s.twa &&
    match s.stel with
    | some l => covers r.stel l
    | none => true)

/-- Helper for Art. 5(4): exceeding a transitional value means exceeding a final one. -/
theorem exceeds_of_covers {final trans : List Limit} (h : covers final trans = true)
    (scale : Nat) (u : LimitUnit) (b : Basis) (x : Nat)
    (he : exceeds scale trans u b x = true) : exceeds scale final u b x = true := by
  simp only [covers, exceeds, List.all_eq_true, List.any_eq_true, decide_eq_true_eq] at h he ⊢
  obtain ⟨t, ht, htu, htb, hlt⟩ := he
  obtain ⟨f, hf, hfu, hfb, hle⟩ := h t ht
  exact ⟨f, hf, hfu.trans htu, hfb.trans htb,
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_right scale hle) hlt⟩

/-- Art. 5(4) and Annex III: where no step is stricter, complying with the final values means
    complying on every date, in every workplace. -/
theorem compliesOn_of_final (r : Row) (hr : r.finalStrictest = true) (w : Workplace)
    (d : Date) (e : Exposure) (h : r.compliesFinal e = true) : r.compliesOn w d e = true := by
  unfold Row.compliesOn Row.twaOn Row.stelOn
  unfold Row.compliesFinal compliesWith at h
  split
  · rename_i s hs
    unfold Row.activeStep at hs
    have hmem := List.mem_of_find?_eq_some hs
    unfold Row.finalStrictest at hr
    rw [List.all_eq_true] at hr
    have hs' := hr s hmem
    simp only [Bool.and_eq_true] at hs' h
    unfold compliesWith
    simp only [Bool.and_eq_true, Bool.not_eq_true']
    constructor
    · cases h8 : exceeds 480 s.twa e.unit e.basis e.dose
      · rfl
      · have := exceeds_of_covers hs'.1 480 e.unit e.basis e.dose h8
        rw [this] at h; simp at h
    · cases hst : s.stel with
      | none => simpa using h.2
      | some l =>
        rw [hst] at hs'
        cases h1 : exceeds 1 l e.unit e.basis e.peak15
        · exact h1
        · have := exceeds_of_covers hs'.2 1 e.unit e.basis e.peak15 h1
          rw [this] at h; simp at h
  · exact h

/-- Annex III: in every row except cadmium, no transitional value is stricter than the final
    one (each has a final value of the same unit and fraction that is not higher). -/
theorem annexIII_finalStrictest (v : Version) :
    (annexIII v).all (fun r => r.agent == .cadmium || r.finalStrictest) = true := by
  cases v <;> decide

/-- Annex III, main result: for every agent other than cadmium, an exposure that complies with
    the final values complies on every date and in every workplace. -/
theorem final_compliance_suffices (v : Version) (r : Row) (hr : r ∈ annexIII v)
    (hc : r.agent ≠ .cadmium) (w : Workplace) (d : Date) (e : Exposure)
    (h : r.compliesFinal e = true) : r.compliesOn w d e = true := by
  have hall := annexIII_finalStrictest v
  rw [List.all_eq_true] at hall
  have := hall r hr
  have hne : (r.agent == .cadmium) = false := by simpa using hc
  rw [hne, Bool.false_or] at this
  exact compliesOn_of_final r this w d e h

/-- Annex III, cadmium: the inhalable transitional value (0,004) is not stricter than the final
    one (0,001). -/
theorem cadmium_inhalable_not_stricter : covers cadmiumRow.twa [mg 4000 .inhalable] = true := by
  decide

/-- Annex III, cadmium, note (12): in a Member State with the biomonitoring system the
    transitional value is respirable, the final value inhalable. Taken as a separate measurement,
    a respirable exposure of 0,005 mg/m3 exceeds the transitional value and no final value. -/
theorem cadmium_respirable_incomparable :
    let w : Workplace := ⟨[], true⟩
    let e : Exposure := ⟨.mgM3, .respirable, [(5000, 480)], 5000⟩
    cadmiumRow.compliesOn w ⟨2026, 12, 11⟩ e = false ∧ cadmiumRow.compliesFinal e = true := by
  decide

/-- Annex III, cadmium, note (12): if the respirable dose is part of the inhalable dose of the
    same air, exceeding the respirable transitional value means exceeding the final inhalable
    value, so the transitional value is not stricter after all. -/
theorem cadmium_respirable_within_inhalable (doseR doseI : Nat) (hRI : doseR ≤ doseI)
    (h : exceeds 480 [mg 4000 .respirable] .mgM3 .respirable doseR = true) :
    exceeds 480 cadmiumRow.twa .mgM3 .inhalable doseI = true := by
  simp [exceeds, cadmiumRow, mg] at h ⊢
  omega

/-- Art. 5(4), non-vacuity: benzene at 1 mg/m3 for a full shift complied with the transitional
    value in 2025 (1,65 mg/m3) but not with the final value (0,66 mg/m3). -/
theorem benzene_transition_witness :
    let e : Exposure := ⟨.mgM3, .stated, [(1000000, 480)], 1000000⟩
    benzeneRow.compliesOn .general ⟨2025, 6, 1⟩ e = true ∧
      benzeneRow.compliesOn .general ⟨2026, 4, 5⟩ e = false := by decide

/-- Annex III: before 5 April 2026 no acrylonitrile limit applies; from then both do. -/
theorem acrylonitrile_from_2026 :
    acrylonitrileRow.twaOn .general ⟨2026, 4, 4⟩ = [] ∧
      acrylonitrileRow.stelOn .general ⟨2026, 4, 4⟩ = [] ∧
      acrylonitrileRow.twaOn .general ⟨2026, 4, 5⟩ = acrylonitrileRow.twa := by decide

/-- Art. 5(4): spreading more exposure over the shift never cures an exceedance. -/
theorem exceeds_mono (scale : Nat) (ls : List Limit) (u : LimitUnit) (b : Basis) {x y : Nat}
    (hxy : x ≤ y) (h : exceeds scale ls u b x = true) : exceeds scale ls u b y = true := by
  simp only [exceeds, List.any_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨l, hl, h1, h2, h3⟩ := h
  exact ⟨l, hl, h1, h2, Nat.lt_of_lt_of_le h3 hxy⟩

/-! ## Lead: Annex III and Annex IIIa, agreement with Directive 98/24 -/

/-- Annex III (Directive 2024/869): the lead 8-hour value, 0,03 mg/m3, in ng/m3. -/
def leadAirLimit : Nat := 30000

/-- Annex III: `leadAirLimit` is the value of the lead row. -/
theorem leadRow_twa : leadRow.twa = [mg leadAirLimit .inhalable] := rfl

/-- Annex IIIa, points 1.1.1 and 1.1.2: binding biological limit value for lead, in tenths of
    ug Pb/100 ml: 30 until 31 December 2028, 15 from 1 January 2029. -/
def leadBlv (d : Date) : Nat :=
  if d.toDays < ChemicalAgents.leadStep2029.toDays then 300 else 150

/-- Annex IIIa, points 1.1.1 and 1.1.2: the ceiling of the transitional surveillance rule,
    70 then 30 ug Pb/100 ml. -/
def leadCeiling (d : Date) : Nat :=
  if d.toDays < ChemicalAgents.leadStep2029.toDays then 700 else 300

/-- Annex IIIa, points 1.1.1 and 1.1.2: exposure before 9 April 2026 is historical. -/
def historicalExposure (exposure : Date) : Bool :=
  decide (exposure.toDays < ChemicalAgents.historicalExposureCutoff.toDays)

/-- Annex IIIa, point 1: a worker exposed to lead. -/
structure LeadWorker where
  /-- Point 1.1: blood lead level, tenths of ug Pb/100 ml. -/
  pbb : Nat
  /-- Points 1.1.1, 1.1.2: the excess is due to exposure before 9 April 2026. -/
  excessFromHistoricalExposure : Bool
  /-- Points 1.1.1, 1.1.2: a declining trend towards the limit value is established. -/
  decliningTrend : Bool
  /-- Point 1.2: a female worker of childbearing age. -/
  femaleChildbearingAge : Bool
  /-- Point 1.2: lead in air, ng/m3, time-weighted over 40 hours per week. -/
  air40h : Nat
  deriving DecidableEq, Repr

/-- Annex IIIa, points 1.1.1 and 1.1.2: the blood lead level exceeds the binding value. -/
def LeadWorker.exceedsBlv (d : Date) (w : LeadWorker) : Bool := decide (leadBlv d < w.pbb)

/-- Annex IIIa, points 1.1.1 and 1.1.2: regular medical surveillance under the transitional
    rule (above the value from historical exposure, below 70 then 30). -/
def LeadWorker.transitionalSurveillance (d : Date) (w : LeadWorker) : Bool :=
  w.exceedsBlv d && w.excessFromHistoricalExposure && decide (w.pbb < leadCeiling d)

/-- Annex IIIa, points 1.1.1 and 1.1.2: the worker may continue work involving lead exposure
    (see Assumptions). -/
def LeadWorker.mayContinue (d : Date) (w : LeadWorker) : Bool :=
  !w.exceedsBlv d || (w.transitionalSurveillance d && w.decliningTrend)

/-- Annex IIIa, point 1.2: medical surveillance is carried out (`nationalRef` in tenths of
    ug Pb/100 ml, if the Member State has one). -/
def LeadWorker.medicalSurveillance (nationalRef : Option Nat) (w : LeadWorker) : Bool :=
  decide (15000 < w.air40h) || decide (90 < w.pbb) ||
    (w.femaleChildbearingAge && (decide (45 < w.pbb) ||
      match nationalRef with
      | some r => decide (r < w.pbb)
      | none => false))

/-- Annex IIIa, point 1.1.2: the value is halved from 1 January 2029. -/
theorem leadBlv_values : leadBlv ⟨2028, 12, 31⟩ = 300 ∧ leadBlv ⟨2029, 1, 1⟩ = 150 := by decide

/-- Annex IIIa, points 1.1.1 and 1.1.2: the value never rises over time. -/
theorem leadBlv_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) : leadBlv d₂ ≤ leadBlv d₁ := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  unfold leadBlv
  by_cases h1 : d₁.toDays < ChemicalAgents.leadStep2029.toDays <;>
    by_cases h2 : d₂.toDays < ChemicalAgents.leadStep2029.toDays <;> simp [h1, h2] <;> omega

/-- Annex IIIa, points 1.1.1, 1.1.2 and 1.2: whoever exceeds the binding value is under medical
    surveillance (the 9 ug trigger is below both values). -/
theorem exceedsBlv_surveillance (d : Date) (w : LeadWorker) (r : Option Nat)
    (h : w.exceedsBlv d = true) : w.medicalSurveillance r = true := by
  simp only [LeadWorker.exceedsBlv, decide_eq_true_eq] at h
  have : 150 ≤ leadBlv d := by unfold leadBlv; split <;> omega
  simp only [LeadWorker.medicalSurveillance, Bool.or_eq_true, decide_eq_true_eq]
  left; right; omega

/-- Annex IIIa: under the transitional rule the level lies strictly between the value and the
    ceiling. -/
theorem transitional_band (d : Date) (w : LeadWorker) (h : w.transitionalSurveillance d = true) :
    leadBlv d < w.pbb ∧ w.pbb < leadCeiling d := by
  simp only [LeadWorker.transitionalSurveillance, LeadWorker.exceedsBlv, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact ⟨h.1.1, h.2⟩

/-- Annex IIIa, counterexample: above the value from exposure after 9 April 2026, a declining
    trend does not allow continued work. -/
theorem no_transition_for_new_exposure :
    LeadWorker.mayContinue ⟨2027, 1, 1⟩ ⟨350, false, true, false, 0⟩ = false ∧
      LeadWorker.mayContinue ⟨2027, 1, 1⟩ ⟨350, true, true, false, 0⟩ = true := by decide

/-- Annex III and Annex IIIa agree with Directive 98/24 (`ChemicalAgents`, which moved lead
    here on 8 April 2024): 0,03 mg/m3 and the same biological values. -/
theorem lead_agrees_chemicalAgents (d : Date) (h : ChemicalAgents.reform ≤ d) :
    ChemicalAgents.unionLimit .inorganicLead .eightHours d = some (leadAirLimit / 1000) ∧
      ChemicalAgents.unionLimit .inorganicLead .biological d = some (leadBlv d) := by
  have h' : ChemicalAgents.reform.toDays ≤ d.toDays := h
  have h0 : ChemicalAgents.inForce.toDays ≤ ChemicalAgents.reform.toDays := by decide
  have h2 : ¬ d.toDays < ChemicalAgents.reform.toDays := by omega
  have h3 : ChemicalAgents.inForce.toDays ≤ d.toDays := by omega
  simp [ChemicalAgents.unionLimit, ChemicalAgents.unionDefined, ChemicalAgents.seriesValue,
    leadBlv, leadAirLimit, h2, h3]

/-- Annex IIIa (Directive 2026/2450, point 2): 1,4-dioxane, 45 mg HEAA per g creatinine at the
    end of exposure or shift. -/
def dioxaneBlv : Nat := 45

/-- Art. 16(4) and Annex IIIa: the agents with a biological limit value. -/
def annexIIIa : Version → List Agent
  | .consolidated2024 => [.lead]
  | .amended2026 => [.lead, .dioxane]

/-- Art. 11(2): health surveillance is mandatory for work with an agent of Annex IIIa. -/
def surveillanceMandatory (v : Version) (a : Agent) : Bool := (annexIIIa v).contains a

/-- Art. 11(2) and Annex III: every Annex IIIa agent also has an air limit value. -/
theorem annexIIIa_has_air_limit (v : Version) :
    (annexIIIa v).all (fun a => match rowOf v a with
      | some r => !r.twa.isEmpty
      | none => false) = true := by
  cases v <;> decide

/-! ## Arts. 4 and 5: substitution, closed system, minimisation -/

/-- Arts. 5(3) to 5(3b): the kind of agent. -/
inductive AgentKind where
  /-- Art. 5(3): carcinogen or mutagen. -/
  | carcinogenOrMutagen
  /-- Art. 5(3): non-threshold reprotoxic substance. -/
  | nonThresholdReprotoxic
  /-- Art. 5(3a): threshold reprotoxic substance. -/
  | thresholdReprotoxic
  /-- Art. 5(3b): other reprotoxic substance. -/
  | otherReprotoxic
  deriving DecidableEq, Repr

/-- Arts. 4(1), 5(2), 5(3), 5(3a): the measure the employer must take. -/
inductive Requirement where
  /-- Art. 4(1): replace the agent. -/
  | replace
  /-- Art. 5(2): manufacture and use in a closed system. -/
  | closedSystem
  /-- Art. 5(3): exposure as low as technically possible. -/
  | exposureAsLowAsPossible
  /-- Arts. 5(3a), 5(3b): risk reduced to a minimum. -/
  | riskToMinimum
  deriving DecidableEq, Repr

/-- Arts. 4(1) and 5(2) to 5(3b): replacement if technically possible, otherwise a closed system
    if technically possible, otherwise minimisation by kind. -/
def requirement (k : AgentKind) (replaceable closedPossible : Bool) : Requirement :=
  if replaceable then .replace
  else if closedPossible then .closedSystem
  else match k with
    | .carcinogenOrMutagen | .nonThresholdReprotoxic => .exposureAsLowAsPossible
    | .thresholdReprotoxic | .otherReprotoxic => .riskToMinimum

/-- Art. 5(3b): for reprotoxic substances not identified in Annex III the employer must take
    into account that a safe level may not exist. -/
def mustConsiderNoSafeLevel (k : AgentKind) : Bool := k == .otherReprotoxic

/-- Arts. 5(3) to 5(3b): the kind of an agent from Art. 2 and the Annex III notation. -/
def agentKind (carcinogenOrMutagen : Bool) (c : ReproClass) : AgentKind :=
  if carcinogenOrMutagen then .carcinogenOrMutagen
  else match c with
    | .nonThreshold => .nonThresholdReprotoxic
    | .threshold => .thresholdReprotoxic
    | .unidentified => .otherReprotoxic

/-- Art. 5(2): a closed system is required only where replacement is impossible. -/
theorem closedSystem_only_if_irreplaceable (k : AgentKind) (r c : Bool)
    (h : requirement k r c = .closedSystem) : r = false ∧ c = true := by
  cases r <;> cases c <;> cases k <;> simp_all [requirement]

/-- Art. 5(3): a non-threshold reprotoxic substance is treated like a carcinogen. -/
theorem nonThreshold_like_carcinogen (r c : Bool) :
    requirement .nonThresholdReprotoxic r c = requirement .carcinogenOrMutagen r c := by
  cases r <;> cases c <;> rfl

/-- Arts. 5(3) and 5(3a), counterexample: the two kinds of reprotoxic substance are treated
    differently once replacement and a closed system are impossible. -/
theorem threshold_differs :
    requirement .thresholdReprotoxic false false ≠ requirement .nonThresholdReprotoxic false false := by
  decide

/-- Arts. 5(3) and 16a: lead, as a non-threshold reprotoxic substance, needs exposure as low as
    technically possible when it cannot be replaced or enclosed. -/
theorem lead_requirement (v : Version) :
    requirement (agentKind false (reproClass v .lead)) false false = .exposureAsLowAsPossible := by
  cases v <;> decide

/-- Art. 5(5): the measures (a) to (m). -/
inductive Measure where
  | limitQuantities | limitWorkers | processDesign | evacuationAtSource | measurement
  | workingProcedures | collectiveIndividual | hygiene | information | demarcation
  | emergencyPlans | safeStorage | safeWaste
  deriving DecidableEq, Repr

/-- Art. 5(5): all thirteen measures. -/
def allMeasures : List Measure :=
  [.limitQuantities, .limitWorkers, .processDesign, .evacuationAtSource, .measurement,
   .workingProcedures, .collectiveIndividual, .hygiene, .information, .demarcation,
   .emergencyPlans, .safeStorage, .safeWaste]

/-- Art. 5(5): wherever the agent is used, the employer applies all the measures. -/
def art5_5Complete (applied : List Measure) : Bool := allMeasures.all applied.contains

/-- Art. 5(5)(g), and the subparagraph added by Directive 2026/2450: individual protection only
    where exposure cannot be avoided by other means (the rule of Art. 6(2)(h) of Directive
    89/391/EEC). -/
def protectionChoiceOk (f : OccupationalSafety.Feasible) (c : OccupationalSafety.Control) : Bool :=
  OccupationalSafety.respectsPointH f c

/-- Art. 5(5)(g): personal protective equipment is not acceptable where a collective measure is
    feasible. -/
theorem ppe_not_if_collective (f : OccupationalSafety.Feasible) (h : f.collective = true) :
    protectionChoiceOk f .individual = false := by
  simp [protectionChoiceOk, OccupationalSafety.respectsPointH, h]

/-! ## Arts. 7 to 12: unforeseen exposure, access, hygiene, information -/

/-- Art. 7(2)(a) to (c): a worker may work in the affected area only if essential to the repairs
    and protected. -/
def mayWorkInAffectedArea (essential protected' : Bool) : Bool := essential && protected'

/-- Art. 9: only workers required by their work or duties may enter risk areas. -/
def mayEnterRiskArea (requiredByDuties : Bool) : Bool := requiredByDuties

/-- Art. 10(1): the hygiene measures (a) to (f). -/
structure Hygiene where
  /-- Art. 10(1)(a): no eating, drinking or smoking in contaminated areas. -/
  noEatingDrinkingSmoking : Bool
  /-- Art. 10(1)(b): protective clothing. -/
  protectiveClothing : Bool
  /-- Art. 10(1)(c): separate storage for working and street clothes. -/
  separateStorage : Bool
  /-- Art. 10(1)(d): washing and toilet facilities. -/
  washingFacilities : Bool
  /-- Art. 10(1)(e): equipment stored, checked and cleaned. -/
  equipmentChecked : Bool
  /-- Art. 10(1)(f): defective equipment repaired or replaced. -/
  defectsRepaired : Bool
  /-- Art. 10(2): cost charged to workers, in cents. -/
  costToWorkersCents : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2), the latter as Art. 6(5) of Directive 89/391/EEC
    (`OccupationalSafety.noCostToWorkers`). -/
def Hygiene.compliant (h : Hygiene) : Bool :=
  h.noEatingDrinkingSmoking && h.protectiveClothing && h.separateStorage && h.washingFacilities &&
    h.equipmentChecked && h.defectsRepaired && OccupationalSafety.noCostToWorkers h.costToWorkersCents

/-- Art. 10(2): charging workers anything breaks compliance. -/
theorem hygiene_cost (h : Hygiene) (hc : 0 < h.costToWorkersCents) : h.compliant = false := by
  have : (h.costToWorkersCents == 0) = false := by
    simp only [beq_eq_false_iff_ne]; omega
  simp [Hygiene.compliant, OccupationalSafety.noCostToWorkers, this]

/-- Art. 10(3), added by Directive 2026/2450: workers wearing personal protective equipment are
    entitled to regular breaks in an uncontaminated area. -/
def breaksEntitled (v : Version) (wearsPPE : Bool) : Bool := v == .amended2026 && wearsPPE


/-- Art. 11(2): a worker may be assigned to work with an Annex IIIa agent only after being
    informed of the mandatory health surveillance. -/
def mayAssign (v : Version) (a : Agent) (informedOfSurveillance : Bool) : Bool :=
  !surveillanceMandatory v a || informedOfSurveillance

/-- Art. 12(c) and (e): the employer keeps the list of exposed workers; each worker sees his
    own entry. -/
def listCompliant (listUpToDate ownEntryAccessible : Bool) : Bool :=
  listUpToDate && ownEntryAccessible

/-! ## Art. 14: health surveillance -/

/-- Art. 14(3): an abnormality suspected to result from exposure, or an exceeded biological limit
    value, allows the doctor to require surveillance of similarly exposed workers. -/
def othersMayBeSurveilled (abnormality blvExceeded : Bool) : Bool := abnormality || blvExceeded

/-- Art. 14(3), second subparagraph: in that event the risk is reassessed under Art. 3(2). -/
def reassessmentRequired (abnormality blvExceeded : Bool) : Bool :=
  othersMayBeSurveilled abnormality blvExceeded

/-- Arts. 11(2) and 14(3): a lead worker above the binding value triggers both. -/
theorem lead_excess_reassessment (d : Date) (w : LeadWorker) (h : w.exceedsBlv d = true) :
    reassessmentRequired false (w.exceedsBlv d) = true := by simp [reassessmentRequired, othersMayBeSurveilled, h]

/-- Art. 14(8): a case of cancer, adverse effects on sexual function and fertility, or
    developmental toxicity resulting from occupational exposure is notified. -/
def notifiable (cancer fertility developmental fromOccupationalExposure : Bool) : Bool :=
  fromOccupationalExposure && (cancer || fertility || developmental)

/-! ## Art. 15: record keeping -/

/-- Art. 15(1) and (1a): retention in months, 40 years for carcinogens and mutagens, five
    years for reprotoxic substances (the longer applies, see Assumptions). -/
def retentionMonths (carcinogenOrMutagen reprotoxic : Bool) : Nat :=
  if carcinogenOrMutagen then 480 else if reprotoxic then 60 else 0

/-- Art. 15(1) and (1a): the list of Art. 12(c) and the medical record of Art. 14(4) are kept
    at least until this date. -/
def keepUntil (endOfExposure : Date) (carcinogenOrMutagen reprotoxic : Bool) : Date :=
  endOfExposure.addMonths (retentionMonths carcinogenOrMutagen reprotoxic)

/-- Helper for Art. 15: more months never give an earlier date (as in `Organic`). -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_ge m n with hlt | hge
  · omega
  · have e : m = n := by omega
    subst e
    omega

/-- Art. 15: records are kept at least until the end of exposure. -/
theorem keepUntil_after {d : Date} (hd : d.Valid) (cm r : Bool) : d ≤ keepUntil d cm r :=
  Date.toDays_le_addMonths hd _

/-- Art. 15(1) and (1a): carcinogen and mutagen records are kept at least as long as
    reprotoxic ones. -/
theorem carcinogen_records_longer {d : Date} (hd : d.Valid) (r : Bool) :
    keepUntil d false r ≤ keepUntil d true r := by
  unfold keepUntil retentionMonths
  apply addMonths_le_addMonths hd
  cases r <;> simp

/-! ## Arts. 17a and 18a: delegation and Commission deadlines -/

/-- Art. 17a(2): start of the delegation of power, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 17a(2): end of the `k`-th five-year period (0 for the first), tacitly extended. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 17a(2): the Commission's report, nine months before the end of the period. -/
def delegationReportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 17a(2): opposition to the extension, three months before the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 17a(6): the objection period in months, two, extended by two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 17a(2): report, then opposition, then end of the period. -/
theorem delegation_order (k : Nat) :
    delegationReportDeadline k ≤ oppositionDeadline k ∧ oppositionDeadline k ≤ delegationPeriodEnd k := by
  have hv : delegationStart.Valid := by decide
  exact ⟨addMonths_le_addMonths hv (by omega), addMonths_le_addMonths hv (by omega)⟩

/-- Art. 18a(2) to (11): the dated Commission tasks (paragraph, deadline). -/
def commissionDeadlines : List (Nat × Date) :=
  [(2, ⟨2022, 7, 11⟩), (3, ⟨2022, 12, 31⟩), (4, ⟨2025, 4, 5⟩), (5, ⟨2022, 12, 31⟩),
   (7, ⟨2024, 12, 31⟩), (8, ⟨2024, 6, 30⟩), (9, ⟨2026, 4, 9⟩), (10, ⟨2029, 4, 9⟩),
   (11, ⟨2026, 4, 9⟩)]

/-- Art. 18a(10) and Annex IIIa: the lead assessment is due after the 15 ug value applies. -/
theorem lead_review_after_step :
    (commissionDeadlines.lookup 10).map (fun d => decide (ChemicalAgents.leadStep2029 < d)) =
      some true := by decide

end EuLaw.Social.Carcinogens
