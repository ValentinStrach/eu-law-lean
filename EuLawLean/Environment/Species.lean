import EuLawLean.Time.Calendar

/-!
# Directive 92/43/EEC (Habitats Directive): species protection, Arts. 12 to 17, and the wolf
  amendment, Directive (EU) 2025/1237

Sources: consolidated version 01992L0043-20250714 and the previous one 01992L0043-20130701
(CELLAR, <http://publications.europa.eu/resource/celex/01992L0043-20250714>); Directive (EU)
2025/1237 of 17 June 2025, OJ L, 2025/1237, 24.6.2025
(<http://publications.europa.eu/resource/celex/32025L1237>).

## Directive (EU) 2025/1237

Following the Bern Convention Standing Committee decision of 6 December 2024 (wolf moved from
Appendix II to Appendix III, in force 7 March 2025), Art. 1 deletes the entry Canis lupus from
Annex IV(a) and replaces the Annex V(a) entry (which listed only some populations) by
"Canis lupus" (all populations). Annex II is not amended: the wolf remains a priority species
of Annex II with the same population exceptions, so SCIs designated for it remain. Art. 3:
entry into force on the twentieth day following publication (24 June 2025), i.e. 14 July 2025.
Art. 2: transposition by 15 January 2027. Recital 6: Member States remain free to keep strict
protection (Art. 193 TFEU). Pending: action for annulment T-563/25 (lodged 15 August 2025)
before the General Court; no judgment known on 10 December 2026. Pending proposal, not
modelled: COM(2025) 984 (environmental omnibus) may redefine "deliberate" in Art. 12.

## Articles

* Art. 1(i): conservation status of a species is favourable when population dynamics indicate
  it is maintaining itself on a long-term basis as a viable component of its habitats, its
  natural range is not being reduced, and there is and will probably continue to be a
  sufficiently large habitat.
* Art. 12(1): strict protection of the animal species of Annex IV(a) in their natural range,
  prohibiting (a) deliberate capture or killing, (b) deliberate disturbance, (c) deliberate
  destruction or taking of eggs, (d) deterioration or destruction of breeding sites or resting
  places.
* Art. 14(1): if, in the light of surveillance (Art. 11), Member States deem it necessary, they
  take measures to ensure that the taking in the wild of specimens of Annex V species and their
  exploitation is compatible with their being maintained at a favourable conservation status;
  Art. 14(2) lists such measures (licences, quotas, closed periods, temporary prohibitions...).
* Art. 15: prohibited indiscriminate means for Annex V(a) species and Art. 16 derogations.
* Art. 16(1): provided that there is no satisfactory alternative and the derogation is not
  detrimental to the maintenance of the populations at a favourable conservation status in their
  natural range, Member States may derogate from Arts. 12, 13, 14 and 15(a) and (b):
  (a) protecting wild fauna and flora and natural habitats; (b) preventing serious damage, in
  particular to crops, livestock, forests, fisheries, water and other property; (c) public health
  and public safety, or other IROPI including social or economic, and beneficial consequences of
  primary importance for the environment; (d) research and education, repopulation,
  re-introduction and breeding; (e) under strictly supervised conditions, on a selective basis and
  to a limited extent, the taking or keeping of certain specimens in limited numbers specified by
  the competent national authorities.
* Art. 16(2): report on derogations every two years.
* Art. 17(1): report on implementation every six years from the expiry of the transposition
  period of Art. 23 (two years from notification, June 1994).

## Case law encoded

* C-674/17 Tapiola (10 October 2019): a derogation under Art. 16(1)(e) for "population
  management" hunting of wolves requires a clearly and precisely stated objective, shown
  appropriate by rigorous scientific data; no satisfactory alternative (poaching alone is not
  enough); no detriment to favourable conservation status, assessed at national (or
  biogeographical, where relevant) level; and the conditions of (e).
* C-601/22 WWF Osterreich (11 July 2024): the "not detrimental" condition may be assessed at the
  level of the cross-border biogeographical region only once established at local and national
  level; "serious damage" in Art. 16(1)(b) does not cover future indirect damage not
  attributable to the specimen; economic implications of alternatives count, without being
  decisive.
* C-436/22 ASCEL (29 July 2024): Art. 14 precludes allowing wolf hunting where the conservation
  status in the Member State is "unfavourable-inadequate"; account is taken of the Art. 17
  report, recent data and the precautionary principle.
* C-629/23 Eesti Suurkiskjad (12 June 2025): for Art. 14 measures, the favourable status is
  assessed first and necessarily at local and national level; exchanges with neighbouring
  populations may be taken into account; an IUCN "vulnerable" classification does not preclude
  a favourable status; socio-economic factors cannot make a status favourable if the three
  conditions of Art. 1(i) are not met.

## Assumptions

* Conservation status is an input, in the Art. 17 categories (favourable FV, unfavourable-
  inadequate U1, unfavourable-bad U2, unknown XX), assessed at national level (C-601/22,
  C-629/23). The precautionary principle is read as: only `favourable` allows taking under
  Art. 14 (unknown counts as not favourable).
* Art. 16 "not detrimental" is an input, true only if established at national level
  (`notDetrimentalNational`); Commission v Finland C-342/05 allows derogations exceptionally for
  a species in unfavourable status if they neither worsen it nor hinder its restoration, which
  the input must reflect.
* Populations are identified by Member State and, where the Annexes split a Member State, by
  zone (Spain north or south of the Duero, Greece north or south of the 39th parallel, Finland
  inside or outside the reindeer management area of Finnish Act No 848/90).
* The amendment is read at Union level from 14 July 2025; national law may stay strict until
  transposition (and afterwards, Art. 193 TFEU): `nationalStrict`.
* Only the deliberate killing or capture (Art. 12(1)(a)) is modelled.
-/

namespace EuLaw.Environment.Species

open EuLaw.Time

/-! ## Populations -/

/-- Member States named in the population exceptions of the Annexes for the modelled species
    (others grouped). -/
inductive MemberState where
  | austria | bulgaria | estonia | finland | france | germany | greece | italy | latvia
  | lithuania | poland | slovakia | spain | sweden | other
  deriving DecidableEq, Repr

/-- Zones used by the Annexes to split a national population. -/
inductive Zone where
  /-- No split. -/
  | whole
  /-- Spain: north of the Duero. -/
  | northOfDuero
  /-- Spain: south of the Duero. -/
  | southOfDuero
  /-- Greece: north of the 39th parallel. -/
  | north39
  /-- Greece: south of the 39th parallel. -/
  | south39
  /-- Finland: within the reindeer management area. -/
  | reindeerArea
  /-- Finland: outside the reindeer management area. -/
  | outsideReindeerArea
  deriving DecidableEq, Repr

/-- A population: a Member State and a zone. -/
structure Population where
  ms : MemberState
  zone : Zone := .whole
  deriving DecidableEq, Repr

/-- A small set of species of Community interest. -/
inductive Species where
  /-- Canis lupus. -/
  | wolf
  /-- Ursus arctos. -/
  | brownBear
  /-- Lynx lynx. -/
  | eurasianLynx
  /-- Lynx pardinus. -/
  | iberianLynx
  /-- Lutra lutra. -/
  | otter
  /-- Castor fiber. -/
  | beaver
  /-- Canis aureus (Annex V only). -/
  | goldenJackal
  /-- Martes martes (Annex V only). -/
  | pineMarten
  deriving DecidableEq, Repr

/-! ## Annex listings -/

/-- Directive (EU) 2025/1237 applies at Union level from its entry into force, 14 July 2025
    (Art. 3: twentieth day after publication on 24 June 2025). -/
def wolfAmendmentInForce : Date := ⟨2025, 7, 14⟩

/-- Art. 2 of Directive (EU) 2025/1237: transposition deadline. -/
def wolfTranspositionDeadline : Date := ⟨2027, 1, 15⟩

/-- Whether the Annexes as amended by Directive (EU) 2025/1237 apply on date `d`. -/
def amended (d : Date) : Bool := decide (wolfAmendmentInForce.key ≤ d.key)

/-- Annex II(a): listed (with priority flag). `none`: not listed. -/
def annexII (s : Species) (p : Population) : Option Bool :=
  match s with
  | .wolf =>
    -- "* Canis lupus (except the Estonian population; Greek populations: only south of the 39th
    -- parallel; Spanish populations: only those south of the Duero; Latvian, Lithuanian and
    -- Finnish populations)"
    match p.ms, p.zone with
    | .estonia, _ | .latvia, _ | .lithuania, _ | .finland, _ => none
    | .greece, .south39 => some true
    | .greece, _ => none
    | .spain, .southOfDuero => some true
    | .spain, _ => none
    | _, _ => some true
  | .brownBear =>
    -- "* Ursus arctos (except the Estonian, Finnish and Swedish populations)"
    match p.ms with
    | .estonia | .finland | .sweden => none
    | _ => some true
  | .eurasianLynx =>
    -- "Lynx lynx (except the Estonian, Latvian and Finnish populations)"
    match p.ms with
    | .estonia | .latvia | .finland => none
    | _ => some false
  | .iberianLynx => some true
  | .otter => some false
  | .beaver =>
    -- "Castor fiber (except the Estonian, Latvian, Lithuanian, Finnish and Swedish populations)"
    match p.ms with
    | .estonia | .latvia | .lithuania | .finland | .sweden => none
    | _ => some false
  | .goldenJackal | .pineMarten => none

/-- Annex IV(a) on date `d`. -/
def annexIV (d : Date) (s : Species) (p : Population) : Bool :=
  match s with
  | .wolf =>
    -- Before 2025/1237: "Canis lupus (except the Greek populations north of the 39th parallel;
    -- Estonian populations, Spanish populations north of the Duero; Bulgarian, Latvian,
    -- Lithuanian, Polish, Slovak populations and Finnish populations within the reindeer
    -- management area ...)". Deleted by 2025/1237.
    if amended d then false else
    match p.ms, p.zone with
    | .greece, .north39 | .spain, .northOfDuero | .finland, .reindeerArea => false
    | .estonia, _ | .bulgaria, _ | .latvia, _ | .lithuania, _ | .poland, _ | .slovakia, _ => false
    | _, _ => true
  | .brownBear | .iberianLynx | .otter => true
  | .eurasianLynx => p.ms != .estonia
  | .beaver =>
    -- "Castor fiber (except the Estonian, Latvian, Lithuanian, Polish, Finnish and Swedish
    -- populations)"
    match p.ms with
    | .estonia | .latvia | .lithuania | .poland | .finland | .sweden => false
    | _ => true
  | .goldenJackal | .pineMarten => false

/-- Annex V(a) on date `d`. -/
def annexV (d : Date) (s : Species) (p : Population) : Bool :=
  match s with
  | .wolf =>
    -- Before: "Canis lupus (Spanish populations north of the Duero, Greek populations north of
    -- the 39th parallel, Finnish populations within the reindeer management area ..., Bulgarian,
    -- Latvian, Lithuanian, Estonian, Polish and Slovak populations)"; after 2025/1237:
    -- "Canis lupus".
    if amended d then true else !annexIV d .wolf p
  | .beaver =>
    -- "Castor fiber (Finnish, Swedish, Latvian, Lithuanian, Estonian and Polish populations)"
    !annexIV d .beaver p
  | .eurasianLynx => p.ms == .estonia
  | .goldenJackal | .pineMarten => true
  | .brownBear | .iberianLynx | .otter => false

/-- The species protection regime under the Directive. -/
inductive Regime where
  /-- Art. 12: strict protection (Annex IV(a)). -/
  | strict
  /-- Art. 14: management measures (Annex V(a)). -/
  | managed
  /-- Neither Annex IV nor Annex V. -/
  | none
  deriving DecidableEq, Repr

/-- The regime under the Directive on date `d`. -/
def regime (d : Date) (s : Species) (p : Population) : Regime :=
  if annexIV d s p then .strict else if annexV d s p then .managed else .none

/-- The regime applied in a Member State that keeps (or has not yet removed) strict protection
    in national law (recital 6 of 2025/1237, Art. 193 TFEU): never weaker than the Directive. -/
def effectiveRegime (d : Date) (s : Species) (p : Population) (nationalStrict : Bool) : Regime :=
  if nationalStrict then .strict else regime d s p

/-! ## Conservation status and Art. 14 -/

/-- Art. 17 reporting categories for conservation status. -/
inductive Status where
  /-- FV. -/
  | favourable
  /-- U1. -/
  | unfavourableInadequate
  /-- U2. -/
  | unfavourableBad
  /-- XX. -/
  | unknown
  deriving DecidableEq, Repr

/-- Art. 14(1), read with ASCEL (C-436/22) and the precautionary principle: taking Annex V
    specimens in the wild (hunting, culls) is compatible with the Directive only if the national
    conservation status is favourable. -/
def art14TakingCompatible (st : Status) : Bool := st == .favourable

/-! ## Art. 16 derogations -/

/-- The reasons of Art. 16(1)(a) to (e). -/
inductive Art16Reason where
  /-- (a) protecting wild fauna and flora and conserving natural habitats. -/
  | a_protectNature
  /-- (b) preventing serious damage to crops, livestock, forests, fisheries, water, property. -/
  | b_seriousDamage
  /-- (c) public health and safety, other IROPI, primary environmental benefits. -/
  | c_publicInterest
  /-- (d) research, education, repopulation, re-introduction, breeding. -/
  | d_research
  /-- (e) strictly supervised, selective, limited taking or keeping in specified numbers. -/
  | e_limitedTaking
  deriving DecidableEq, Repr

/-- The facts of an Art. 16 derogation. -/
structure Art16Derogation where
  reason : Art16Reason
  /-- No satisfactory alternative (assessed on the best scientific knowledge, C-601/22). -/
  noSatisfactoryAlternative : Bool
  /-- Not detrimental to favourable conservation status, established at local and national
      level (C-601/22, Tapiola). -/
  notDetrimentalNational : Bool
  /-- Tapiola: the objective is stated clearly and precisely, and rigorous scientific data
      show the derogation is appropriate to it. -/
  objectiveClearAndAppropriate : Bool
  /-- For (b): the damage is serious. -/
  damageSerious : Bool := false
  /-- For (b): the damage is attributable to the specimens concerned and not merely future
      indirect damage (C-601/22). -/
  damageAttributable : Bool := false
  /-- For (e): strictly supervised conditions, selective basis, limited extent and limited
      numbers specified by the competent authority. -/
  strictlySupervisedSelectiveLimited : Bool := false
  deriving DecidableEq, Repr

/-- The reason-specific conditions of Art. 16(1). -/
def Art16Derogation.reasonMet (g : Art16Derogation) : Bool :=
  match g.reason with
  | .b_seriousDamage => g.damageSerious && g.damageAttributable
  | .e_limitedTaking => g.strictlySupervisedSelectiveLimited
  | _ => true

/-- Art. 16(1): a valid derogation. -/
def Art16Derogation.valid (g : Art16Derogation) : Bool :=
  g.noSatisfactoryAlternative && g.notDetrimentalNational && g.objectiveClearAndAppropriate &&
    g.reasonMet

/-! ## Lawfulness of deliberate killing (Art. 12(1)(a), Art. 14, Art. 16) -/

/-- Whether a deliberate killing or cull of specimens of `s` in population `p` on date `d` is
    compatible with the Directive, given the national conservation status, an optional Art. 16
    derogation, and whether national law keeps strict protection. -/
def killingLawful (d : Date) (s : Species) (p : Population) (st : Status)
    (g : Option Art16Derogation) (nationalStrict : Bool := false) : Bool :=
  match effectiveRegime d s p nationalStrict with
  | .strict => g.any Art16Derogation.valid
  | .managed => art14TakingCompatible st || g.any Art16Derogation.valid
  | .none => true

/-! ## Reporting -/

/-- Art. 16(2): the derogation report is due every two years. -/
def art16ReportIntervalYears : Nat := 2

/-- Art. 17(1): the implementation report is due every six years. -/
def art17ReportIntervalYears : Nat := 6

/-- The six-year Art. 17 reporting period containing year `y` (from 2001), as (first year,
    last year). The periods run 2001-2006, 2007-2012, 2013-2018, 2019-2024, 2025-2030; the
    report is sent in the year after the period (2007, 2013, 2019, 2025, ...), together with the
    Birds Directive Art. 12 report (as amended by Regulation (EU) 2019/1010). -/
def art17Period (y : Nat) : Nat × Nat :=
  let start := 2001 + art17ReportIntervalYears * ((y - 2001) / art17ReportIntervalYears)
  (start, start + art17ReportIntervalYears - 1)

/-- The year in which the Art. 17 report for the period containing `y` is due. -/
def art17ReportYear (y : Nat) : Nat := (art17Period y).2 + 1

/-! ## Theorems -/

/-- Before Directive 2025/1237, wolves in Finland outside the reindeer management area (the
    Tapiola wolves) were in Annex IV, hence strictly protected. -/
theorem wolf_finland_strict_before :
    regime ⟨2019, 10, 10⟩ .wolf ⟨.finland, .outsideReindeerArea⟩ = .strict := by decide

/-- After 14 July 2025 no wolf population is in Annex IV. -/
theorem wolf_not_annexIV_after (d : Date) (h : amended d = true) (p : Population) :
    annexIV d .wolf p = false := by
  simp [annexIV, h]

/-- Species moved to Annex V are no longer under Art. 12 strict protection but under Art. 14:
    after 14 July 2025 every wolf population falls under the Art. 14 regime. -/
theorem wolf_managed_after (d : Date) (h : amended d = true) (p : Population) :
    regime d .wolf p = .managed := by
  simp [regime, annexIV, annexV, h]

/-- Before 14 July 2025 the wolf populations were split: Annex IV and Annex V exactly
    complement each other. -/
theorem wolf_split_before (d : Date) (h : amended d = false) (p : Population) :
    annexV d .wolf p = !annexIV d .wolf p := by
  simp [annexV, h]

/-- Directive 2025/1237 did not amend Annex II: the wolf keeps its priority Annex II listing
    (e.g. in Germany), so Natura 2000 site protection for it continues. -/
theorem wolf_still_priority_annexII : annexII .wolf ⟨.germany, .whole⟩ = some true := rfl

/-- Under the strict regime, a deliberate killing requires a valid Art. 16 derogation. -/
theorem strict_needs_derogation (d : Date) (s : Species) (p : Population) (st : Status)
    (g : Option Art16Derogation) (ns : Bool) (hr : effectiveRegime d s p ns = .strict)
    (h : killingLawful d s p st g ns = true) : ∃ x, g = some x ∧ x.valid = true := by
  simp only [killingLawful, hr] at h
  cases g with
  | none => simp at h
  | some x => exact ⟨x, rfl, by simpa using h⟩

/-- An Art. 16 derogation needs all its conditions: no satisfactory alternative, no detriment
    to favourable conservation status, a clear and appropriate objective, and the conditions of
    its reason. -/
theorem art16_conditions (g : Art16Derogation) (h : g.valid = true) :
    g.noSatisfactoryAlternative = true ∧ g.notDetrimentalNational = true ∧
      g.objectiveClearAndAppropriate = true ∧ g.reasonMet = true := by
  simp only [Art16Derogation.valid, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

/-- Without a satisfactory-alternative finding no derogation is valid (Tapiola: poaching alone
    does not establish it). -/
theorem no_derogation_with_alternative (g : Art16Derogation)
    (h : g.noSatisfactoryAlternative = false) : g.valid = false := by
  simp [Art16Derogation.valid, h]

/-- C-601/22: future indirect damage not attributable to the specimen does not support a
    derogation under (b). -/
theorem indirect_damage_insufficient (g : Art16Derogation) (hr : g.reason = .b_seriousDamage)
    (ha : g.damageAttributable = false) : g.valid = false := by
  simp [Art16Derogation.valid, Art16Derogation.reasonMet, hr, ha]

/-- Under the Art. 14 regime and without a derogation, culling is lawful exactly when the
    national conservation status is favourable (ASCEL). -/
theorem managed_cull_iff_favourable (d : Date) (s : Species) (p : Population) (st : Status)
    (hr : regime d s p = .managed) :
    killingLawful d s p st none = true ↔ st = .favourable := by
  simp only [killingLawful, effectiveRegime, hr, Bool.false_eq_true, ite_false]
  cases st <;> decide

/-- Recital 6 of 2025/1237: a Member State keeping strict protection still requires a valid
    Art. 16-type derogation for wolf culls after the amendment. -/
theorem national_strict_wolf (d : Date) (p : Population) (st : Status) :
    killingLawful d .wolf p st none true = false := by
  simp [killingLawful, effectiveRegime]

/-- The Art. 17 reporting period containing 2026 is 2025 to 2030, reported in 2031. -/
theorem art17_current_period : art17Period 2026 = (2025, 2030) ∧ art17ReportYear 2026 = 2031 := by
  decide

end EuLaw.Environment.Species
