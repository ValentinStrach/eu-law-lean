import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2024/1252: Critical Raw Materials Act

Regulation (EU) 2024/1252 of the European Parliament and of the Council of 11 April 2024
establishing a framework for ensuring a secure and sustainable supply of critical raw materials
and amending Regulations (EU) No 168/2013, (EU) 2018/858, (EU) 2018/1724 and (EU) 2019/1020,
OJ L, 2024/1252, 3.5.2024, ELI <http://data.europa.eu/eli/reg/2024/1252/oj>, CELEX 32024R1252.

Version used: the consolidated text 02024R1252-20240503, retrieved from CELLAR on 11 December
2026. It includes the corrigenda C1 (OJ L, 3.6.2024, which sets the date of Art. 49(2) to
24 May 2029) and C2 (OJ L, 1.10.2024). CELLAR records no amending act. Pending proposals were
not checked against their text; none is modelled. CELLAR links no judgment of the Court of
Justice to the Regulation; none is relied on.

## Modelled

* The lists of strategic raw materials (Art. 3(1), Annex I, Section 1: 17 entries) and critical
  raw materials (Art. 4(1), Annex II, Section 1: 34 entries), the thresholds for updating the
  critical list (Art. 4(2): supply risk 1, economic importance 2,8) and the review dates
  (Arts. 3(3) and 4(3)).
* Benchmarks for 2030 (Art. 5(1)): extraction 10 %, processing 40 %, recycling 25 % of annual
  Union consumption, and the diversification benchmark (several third countries, none above
  65 %); the date of the recycling delegated act (Art. 5(3)).
* Strategic Projects: recognition criteria (Art. 6(1)), application, objection and approval,
  decision time limits and extension, withdrawal and the three-year grace period after an
  update of Annex I (Art. 7), biennial reports (Art. 8(1)).
* Permit-granting: duration of the process (Art. 11(1), (2), (4)), periods not counted
  (Art. 11(3), (8), (9)), screening, completeness and schedule (Art. 11(5) to (7)), the
  environmental assessment time limits (Art. 12(1), (3) to (6)); deadlines run under
  Regulation (EEC, Euratom) No 1182/71.
* Monitoring: stress tests (Art. 20(3)), data requests to key market operators (Art. 21(2)),
  strategic stocks (Arts. 22(1), 23(1), (8)), the large company definition (Art. 2(29)) and
  company risk preparedness (Art. 24); exclusion of sanctioned entities from joint purchasing
  (Art. 25(6)).
* Circularity: national programmes (Art. 26(1), (2), (7)), recovery from extractive waste
  (Art. 27), labelling and data carrier for permanent magnets (Art. 28), recycled content
  disclosure (Art. 29(1), (3), (5) to (7)); recognised schemes (Art. 30(3), (4), (7)),
  environmental footprint declaration (Art. 31(2), (6)), trade fairs (Art. 32(2)), conformity
  assessment (Art. 33).
* Governance and final provisions: Board meetings and voting (Art. 36(2), (5)), delegation
  period and objection period (Art. 38(2), (6)), reports (Arts. 44(1), (2), 45(1)), penalties
  (Art. 47), evaluation (Art. 48(1)), entry into force and application (Art. 49).

Not modelled: subject matter and objectives (Art. 1), the remaining definitions (Art. 2), the
methodology formulas of Annex I, Section 2 and Annex II, Section 2, priority status (Art. 10),
the single points of contact beyond their deadline (Art. 9), planning, UNECE conventions,
enabling conditions, financing and offtake (Arts. 13 to 18), the content of the exploration
programmes (Art. 19), the content of monitoring and stock reports (Arts. 20 to 23 beyond the
points above), the operation of joint purchasing (Art. 25), certification and footprint
calculation (Arts. 30, 31 beyond the points above, Annexes IV and V), free movement (Art. 32(1)),
implementation (Art. 34), the Board's tasks (Arts. 35 to 37), committee procedure (Art. 39),
the amendments to other acts (Arts. 40 to 43, except their application date), confidentiality
(Art. 46).

## Checked figures and rules

* Art. 2(29): large company: more than 500 employees on average and net worldwide turnover of
  more than EUR 150 million (both strict, both required).
* Art. 3(3), 4(3): review by 24 May 2027 and every three years thereafter.
* Art. 4(2): updated critical list: all strategic raw materials, plus any raw material that
  reaches or exceeds 1 for supply risk and 2,8 for economic importance.
* Art. 5(1)(a): at least 10 % extraction (to the extent possible in light of Union reserves),
  40 % processing, 25 % recycling of annual Union consumption of strategic raw materials, by
  2030; Art. 5(1)(b): no third country above 65 %; Art. 5(3): delegated acts by 1 January 2027.
* Art. 6(1): criteria (a) to (c) for all projects, (d) for projects in the Union, (e) for
  projects in third countries that are emerging markets or developing economies.
* Art. 7(3): first cut-off date by 24 August 2024, at least four a year; Art. 7(4): completeness
  within 30 days of the cut-off date; Art. 7(8): objection of the Member State, explicit
  approval of the third country; Art. 7(9): decision within 90 days of acknowledging
  completeness; Art. 7(10): extension by at most 90 days, decided at least 20 days before the
  time limit expires; Art. 7(13): status kept for three years after an update of Annex I.
* Art. 8(1): report every two years after recognition.
* Art. 9(1): single points of contact by 24 February 2025.
* Art. 11(1): 27 months (extraction), 15 months (only processing or recycling); Art. 11(2):
  24 and 12 months for projects already in the permit-granting process or extensions of
  permitted Strategic Projects; Art. 11(4): extensions of at most six and three months;
  Art. 11(5): screening within 30 days; Art. 11(6): completeness within 45 days, the
  acknowledgement starts the process; Art. 11(7): schedule within one month; Art. 11(9):
  additional information due no less than 30 days after notification.
* Art. 12(1): scoping request within 30 days of recognition, opinion within 45 days;
  Art. 12(3), (4): reasoned conclusion within 90 days, extension of at most 20 days;
  Art. 12(5): public consultation at least 30 and at most 85 days, extension of up to 40 days;
  Art. 12(6): paragraph 1 does not apply to projects already in the process.
* Art. 19(1): national exploration programmes by 24 May 2025, reviewed at least every five
  years.
* Art. 20(3): stress test at least every three years, or when monitoring detects a significant
  increase in supply risks.
* Art. 21(2): key market operators may refuse to submit trade or business secrets, submit data
  only to the extent available, and give reasons for a refusal.
* Art. 22(1): no information on stocks where it could compromise defence or national security,
  with a justified notice; Art. 23(1): by 24 May 2026 and every two years; Art. 23(8): no
  obligation to hold or release stocks.
* Art. 24(1): identification by 24 May 2025 and within 12 months of each update of the list of
  strategic raw materials, in 14 manufacturing fields; Art. 24(2): risk assessment at least
  every three years; Art. 24(3): fall-back on the monitoring dashboard or public information;
  Art. 24(4): mitigation if significant vulnerabilities; Art. 24(5), (6): board report optional
  unless the Member State requires it.
* Art. 25(6): exclusion of entities subject to restrictive measures under Art. 215 TFEU, or
  owned, controlled or directed by them.
* Art. 26(1): national programmes within two years of the entry into force of the implementing
  act of Art. 26(7) (due by 24 May 2025); Art. 26(2): review within five years.
* Art. 27(1): preliminary economic assessment by operators obliged to draw up waste management
  plans, unless no technically recoverable critical raw materials; Art. 27(3): by 24 November
  2026, or with the waste management plan for new facilities; Art. 27(5) to (7): 24 November
  2025, 24 May 2026, 24 March 2027, 24 May 2027, 24 November 2027; update every three years.
* Art. 28(1): 13 product groups; label from two years after the implementing act of Art. 28(2)
  (due 24 November 2025); four magnet types; Art. 28(3): data carrier for products with those
  magnets; Art. 28(5): electric motor alternative; Art. 28(7): information kept for the typical
  lifetime plus 10 years; Art. 28(8), (9), (11): exclusions; Art. 28(10): 24 May 2029 for
  magnetic resonance imaging devices, motor vehicles and L-category light means of transport.
* Art. 29(1): disclosure of recycled content for products with NdFeB, SmCo or AlNiCo magnets
  weighing more than 0,2 kg in total, from 24 May 2027 or two years after the delegated act of
  Art. 29(2), whichever is later; eight elements; Art. 29(2): delegated act by 24 May 2026;
  Art. 29(3): minimum shares by 31 December 2031; Art. 29(6): five years after the delegated act
  for magnetic resonance imaging devices, motor vehicles and L-category vehicles.
* Art. 30(3): Annex IV point 1(a) to (d) prerequisites; Art. 30(4): verification at least every
  three years; Art. 30(7): remedial period of at most 12 months.
* Art. 31(2): report by 24 November 2025; Art. 31(6): declaration for each critical raw
  material type with adopted rules, not for those in intermediate or final products.
* Art. 33(2): Annex IV to Directive 2009/125/EC for Art. 28 products, the Art. 29(2) rules for
  products also covered by Art. 29; Art. 33(3): not for type-approved vehicles.
* Art. 36(2): one vote per Member State, none for the Commission; Art. 36(5): meetings every
  three months, every six months and once a year.
* Art. 38(2): delegation for eight years from 24 June 2024, report nine months before the end;
  Art. 38(6): objection period of two months, extendable by two months.
* Art. 44(1): report by 24 November 2025; Art. 44(2): by 24 May 2027 and every three years;
  Art. 45(1): by 24 May 2026 and annually; Art. 47: penalties by 24 November 2025;
  Art. 48(1): evaluation by 24 May 2029.
* Art. 49: entry into force on the twentieth day following publication (3 May 2024), so
  23 May 2024; Arts. 40 and 41 apply from 24 May 2029.

## Assumptions

* Annex I, point (n) (rare earth elements for permanent magnets) is mapped to both the light
  and the heavy rare earth entries of Annex II, which do not list their elements.
* Art. 5(1)(b): "several third countries" means at least two third countries with a positive
  share; shares are of annual Union consumption, in basis points.
* Art. 5(1)(a)(i): the qualifier "to the extent possible in light of the Union's reserves" is a
  Boolean input that makes the extraction benchmark inapplicable.
* Art. 6(1)(e) names third countries only; projects in OCTs need not meet it. Art. 7(8) requires
  explicit approval of a third country only, not of an OCT.
* Art. 11: periods not counted under Art. 11(3), (8) and (9) are given in days and postpone the
  start of the month count.
* Art. 28(10): for the products named, the Article applies from the later of 24 May 2029 and the
  general date of Art. 28(1); "type-approved vehicles of category L" qualifies only light means
  of transport.
* Art. 29(6) replaces the date of Art. 29(1) for the products named, without the 24 May 2027
  floor.
* Implementing and delegated acts are inputs (their entry into force date, if any); none is
  modelled.
-/

namespace EuLaw.InternalMarket.CriticalRawMaterials

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Lists of raw materials (Arts. 3 and 4, Annexes I and II) -/

/-- Annex I, Section 1 (Art. 3(1)): the 17 strategic raw materials. -/
inductive StrategicRawMaterial where
  | bauxiteAluminaAluminium
  | bismuth
  | boronMetallurgyGrade
  | cobalt
  | copper
  | gallium
  | germanium
  | lithiumBatteryGrade
  | magnesiumMetal
  | manganeseBatteryGrade
  | graphiteBatteryGrade
  | nickelBatteryGrade
  | platinumGroupMetals
  | rareEarthsForPermanentMagnets
  | siliconMetal
  | titaniumMetal
  | tungsten
  deriving DecidableEq, Repr

/-- Annex II, Section 1 (Art. 4(1)): the 34 critical raw materials. -/
inductive CriticalRawMaterial where
  | antimony
  | arsenic
  | bauxiteAluminaAluminium
  | baryte
  | beryllium
  | bismuth
  | boron
  | cobalt
  | cokingCoal
  | copper
  | feldspar
  | fluorspar
  | gallium
  | germanium
  | hafnium
  | helium
  | heavyRareEarths
  | lightRareEarths
  | lithium
  | magnesium
  | manganese
  | graphite
  | nickelBatteryGrade
  | niobium
  | phosphateRock
  | phosphorus
  | platinumGroupMetals
  | scandium
  | siliconMetal
  | strontium
  | tantalum
  | titaniumMetal
  | tungsten
  | vanadium
  deriving DecidableEq, Repr

/-- Annex I, Section 1, points (a) to (q), in the order of the Annex. -/
def strategicList : List StrategicRawMaterial :=
  [.bauxiteAluminaAluminium, .bismuth, .boronMetallurgyGrade, .cobalt, .copper, .gallium,
   .germanium, .lithiumBatteryGrade, .magnesiumMetal, .manganeseBatteryGrade,
   .graphiteBatteryGrade, .nickelBatteryGrade, .platinumGroupMetals,
   .rareEarthsForPermanentMagnets, .siliconMetal, .titaniumMetal, .tungsten]

/-- Annex II, Section 1, points (a) to (ah), in the order of the Annex. -/
def criticalList : List CriticalRawMaterial :=
  [.antimony, .arsenic, .bauxiteAluminaAluminium, .baryte, .beryllium, .bismuth, .boron,
   .cobalt, .cokingCoal, .copper, .feldspar, .fluorspar, .gallium, .germanium, .hafnium,
   .helium, .heavyRareEarths, .lightRareEarths, .lithium, .magnesium, .manganese, .graphite,
   .nickelBatteryGrade, .niobium, .phosphateRock, .phosphorus, .platinumGroupMetals, .scandium,
   .siliconMetal, .strontium, .tantalum, .titaniumMetal, .tungsten, .vanadium]

/-- Annex I, Section 1: the list has 17 entries. -/
theorem strategicList_length : strategicList.length = 17 := rfl

/-- Annex II, Section 1: the list has 34 entries. -/
theorem criticalList_length : criticalList.length = 34 := rfl

/-- Annex I, Section 1: every strategic raw material is on the list. -/
theorem mem_strategicList (m : StrategicRawMaterial) : m ∈ strategicList := by
  cases m <;> simp [strategicList]

/-- Annex II, Section 1: every critical raw material is on the list. -/
theorem mem_criticalList (m : CriticalRawMaterial) : m ∈ criticalList := by
  cases m <;> simp [criticalList]

/-- Art. 4(2) and Annexes I and II: the Annex II entries that contain a strategic raw material
    (for rare earths, both rare earth entries; see the Assumptions). -/
def StrategicRawMaterial.criticalEntries : StrategicRawMaterial → List CriticalRawMaterial
  | .bauxiteAluminaAluminium => [.bauxiteAluminaAluminium]
  | .bismuth => [.bismuth]
  | .boronMetallurgyGrade => [.boron]
  | .cobalt => [.cobalt]
  | .copper => [.copper]
  | .gallium => [.gallium]
  | .germanium => [.germanium]
  | .lithiumBatteryGrade => [.lithium]
  | .magnesiumMetal => [.magnesium]
  | .manganeseBatteryGrade => [.manganese]
  | .graphiteBatteryGrade => [.graphite]
  | .nickelBatteryGrade => [.nickelBatteryGrade]
  | .platinumGroupMetals => [.platinumGroupMetals]
  | .rareEarthsForPermanentMagnets => [.lightRareEarths, .heavyRareEarths]
  | .siliconMetal => [.siliconMetal]
  | .titaniumMetal => [.titaniumMetal]
  | .tungsten => [.tungsten]

/-- Art. 4(2): the critical list includes every strategic raw material (each strategic raw
    material falls under at least one Annex II entry). -/
theorem strategic_is_critical (m : StrategicRawMaterial) : m.criticalEntries ≠ [] := by
  cases m <;> simp [StrategicRawMaterial.criticalEntries]

/-- Art. 4(2): supply risk threshold, in hundredths (1). -/
def supplyRiskThreshold : Nat := 100

/-- Art. 4(2): economic importance threshold, in hundredths (2,8). -/
def economicImportanceThreshold : Nat := 280

/-- Art. 4(2): a raw material reaches or exceeds both thresholds (values in hundredths,
    calculated under Annex II, Section 2). -/
def meetsCriticalityThresholds (supplyRisk economicImportance : Nat) : Bool :=
  decide (supplyRiskThreshold ≤ supplyRisk) && decide (economicImportanceThreshold ≤ economicImportance)

/-- Art. 4(2): a raw material belongs on an updated critical list if it is strategic or meets
    both thresholds. -/
def belongsOnCriticalList (strategic : Bool) (supplyRisk economicImportance : Nat) : Bool :=
  strategic || meetsCriticalityThresholds supplyRisk economicImportance

/-- Art. 4(2): the thresholds are monotone in both scores. -/
theorem meetsCriticalityThresholds_mono {s s' e e' : Nat} (hs : s ≤ s') (he : e ≤ e')
    (h : meetsCriticalityThresholds s e = true) : meetsCriticalityThresholds s' e' = true := by
  simp only [meetsCriticalityThresholds, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  simp only [supplyRiskThreshold, economicImportanceThreshold] at h ⊢
  omega

/-- Art. 4(2): a high supply risk alone is not enough; economic importance below 2,8 fails. -/
theorem supplyRisk_alone_insufficient :
    meetsCriticalityThresholds 500 279 = false := by decide

/-- Art. 4(2): strategic raw materials always belong on the critical list. -/
theorem strategic_belongs (s e : Nat) : belongsOnCriticalList true s e = true := rfl

/-- Arts. 3(3) and 4(3): the `n`-th regular review date of the lists (24 May 2027, then every
    three years); Art. 44(2) uses the same dates for the progress report. -/
def listReviewDate (n : Nat) : Date := ⟨2027 + 3 * n, 5, 24⟩

/-! ## Benchmarks (Art. 5) -/

/-- Art. 5(1)(a)(i): extraction benchmark, 10 % in basis points. -/
def extractionBenchmarkBp : Nat := 1000

/-- Art. 5(1)(a)(ii): processing benchmark, 40 % in basis points. -/
def processingBenchmarkBp : Nat := 4000

/-- Art. 5(1)(a)(iii): recycling benchmark, 25 % in basis points. -/
def recyclingBenchmarkBp : Nat := 2500

/-- Art. 5(1)(b): maximum share of one third country, 65 % in basis points. -/
def maxThirdCountryShareBp : Nat := 6500

/-- Art. 5(1)(a): Union capacities for a strategic raw material, as shares of annual Union
    consumption (Art. 2(12)) in basis points; `reservesInsufficient` records that the
    Union's reserves do not allow the extraction benchmark. -/
structure Capacities where
  extractionBp : Nat
  processingBp : Nat
  recyclingBp : Nat
  reservesInsufficient : Bool := false
  deriving Repr

/-- Art. 5(1)(a)(i): extraction benchmark met (or inapplicable because of reserves). -/
def Capacities.extractionMet (c : Capacities) : Bool :=
  c.reservesInsufficient || decide (extractionBenchmarkBp ≤ c.extractionBp)

/-- Art. 5(1)(a): all three capacity benchmarks are met. -/
def Capacities.benchmarksMet (c : Capacities) : Bool :=
  c.extractionMet && decide (processingBenchmarkBp ≤ c.processingBp) &&
    decide (recyclingBenchmarkBp ≤ c.recyclingBp)

/-- Art. 5(1)(b): number of third countries with a positive share. -/
def supplierCount : List Nat → Nat
  | [] => 0
  | s :: t => (if s = 0 then 0 else 1) + supplierCount t

/-- Art. 5(1)(b): sum of the shares of third countries. -/
def totalShare : List Nat → Nat
  | [] => 0
  | s :: t => s + totalShare t

/-- Art. 5(1)(b): no third country accounts for more than 65 %. -/
def allWithinCap : List Nat → Bool
  | [] => true
  | s :: t => decide (s ≤ maxThirdCountryShareBp) && allWithinCap t

/-- Art. 5(1)(b): the diversification benchmark for one strategic raw material at one stage of
    processing: imports from several third countries, none above 65 % of consumption. -/
def diversificationMet (shares : List Nat) : Bool :=
  allWithinCap shares && decide (2 ≤ supplierCount shares)

/-- Helper for Art. 5(1)(b): with no supplier, the total share is zero. -/
theorem totalShare_eq_zero : ∀ l : List Nat, supplierCount l = 0 → totalShare l = 0
  | [], _ => rfl
  | s :: t, h => by
    simp only [supplierCount] at h
    by_cases hs : s = 0
    · simp only [hs, ↓reduceIte] at h
      have := totalShare_eq_zero t (by omega)
      simp only [totalShare]
      omega
    · simp only [hs, ↓reduceIte] at h
      omega

/-- Art. 5(1)(b): if at most one third country supplies and the 65 % cap holds, third
    countries cover at most 65 % of consumption. -/
theorem single_supplier_le_cap : ∀ l : List Nat, supplierCount l ≤ 1 →
    allWithinCap l = true → totalShare l ≤ maxThirdCountryShareBp
  | [], _, _ => by simp [totalShare, maxThirdCountryShareBp]
  | s :: t, h1, h2 => by
    simp only [supplierCount] at h1
    simp only [allWithinCap, Bool.and_eq_true, decide_eq_true_eq] at h2
    simp only [totalShare]
    by_cases hs : s = 0
    · simp only [hs, ↓reduceIte] at h1
      have := single_supplier_le_cap t (by omega) h2.2
      omega
    · simp only [hs, ↓reduceIte] at h1
      have := totalShare_eq_zero t (by omega)
      omega

/-- Art. 5(1)(b): when third countries cover more than 65 % of consumption, the cap alone
    forces at least two supplying third countries. -/
theorem cap_forces_several {l : List Nat} (hcap : allWithinCap l = true)
    (hbig : maxThirdCountryShareBp < totalShare l) : 2 ≤ supplierCount l := by
  have := single_supplier_le_cap l
  by_cases h : supplierCount l ≤ 1
  · have := this h hcap; omega
  · omega

/-- Art. 5(1)(b): a single third country never meets the diversification benchmark. -/
theorem single_country_fails (s : Nat) : diversificationMet [s] = false := by
  simp only [diversificationMet, supplierCount]
  by_cases hs : s = 0 <;> simp [hs]

/-- Art. 5(3): the recycling capacity delegated acts are due by 1 January 2027. -/
def recyclingDelegatedActDue : Date := ⟨2027, 1, 1⟩

/-! ## Strategic Projects (Arts. 6 to 8) -/

/-- Art. 6(1)(d), (e): where a project is located. -/
inductive Location where
  | union
  | thirdCountryEmergingOrDeveloping
  | thirdCountryOther
  | oct
  deriving DecidableEq, Repr

/-- Art. 6(1): the Commission's assessment of each criterion (Annex III). -/
structure Project where
  location : Location
  securityOfSupply : Bool
  feasible : Bool
  sustainable : Bool
  crossBorderBenefits : Bool := false
  mutuallyBeneficial : Bool := false
  deriving Repr

/-- Art. 6(1): the project meets the criteria for recognition: (a) to (c) always, (d) for
    projects in the Union, (e) for projects in emerging markets or developing economies. -/
def Project.meetsCriteria (p : Project) : Bool :=
  p.securityOfSupply && p.feasible && p.sustainable &&
    (p.location != .union || p.crossBorderBenefits) &&
    (p.location != .thirdCountryEmergingOrDeveloping || p.mutuallyBeneficial)

/-- Art. 7(8): the project can be recognised: it meets Art. 6(1), the Member State concerned
    has not objected (projects in the Union) and the third country has given explicit approval
    (projects in third countries). -/
def Project.recognisable (p : Project) (memberStateObjects thirdCountryApproves : Bool) : Bool :=
  p.meetsCriteria &&
    match p.location with
    | .union => !memberStateObjects
    | .thirdCountryEmergingOrDeveloping | .thirdCountryOther => thirdCountryApproves
    | .oct => true

/-- Art. 7(8): an objection of the Member State concerned excludes a project in the Union. -/
theorem objection_blocks (p : Project) (h : p.location = .union) (a : Bool) :
    p.recognisable true a = false := by
  simp [Project.recognisable, h]

/-- Art. 7(8): without explicit approval, a project in a third country is not recognised. -/
theorem thirdCountry_needs_approval (p : Project) (h : p.location = .thirdCountryOther)
    (o : Bool) : p.recognisable o false = false := by
  simp [Project.recognisable, h]

/-- Art. 6(1): recognition requires the criteria. -/
theorem recognisable_meetsCriteria (p : Project) (o a : Bool)
    (h : p.recognisable o a = true) : p.meetsCriteria = true := by
  simp only [Project.recognisable, Bool.and_eq_true] at h
  exact h.1

/-- Art. 7(3): the first cut-off date is no later than 24 August 2024. -/
def firstCutOffLatest : Date := ⟨2024, 8, 24⟩

/-- Art. 7(3): minimum number of cut-off dates a year. -/
def minCutOffsPerYear : Nat := 4

/-- Art. 7(4): the Commission informs the applicant of completeness within 30 days of the
    cut-off date. -/
def completenessDeadline (hol : List Date) (cutOff : Date) : Date :=
  periodEndDate hol cutOff (.days 30)

/-- Art. 7(10): maximum extension of the decision time limit, in days. -/
def maxDecisionExtensionDays : Nat := 90

/-- Art. 7(9), (10): length of the decision period in days: 90, plus the extension granted
    (at most 90). -/
def decisionPeriodDays (extension : Nat) : Nat := 90 + min extension maxDecisionExtensionDays

/-- Art. 7(9), (10): deadline for the recognition decision, from the acknowledgement of
    completeness. -/
def decisionDeadline (hol : List Date) (acknowledged : Date) (extension : Nat) : Date :=
  periodEndDate hol acknowledged (.days (decisionPeriodDays extension))

/-- Art. 7(10): the extension must be decided no later than 20 days before the 90-day time
    limit expires. -/
def extensionTimely (acknowledged decidedOn : Date) : Bool :=
  decide (decidedOn.toDays + 20 ≤ acknowledged.toDays + 90)

/-- Art. 7(10): the decision period never exceeds 180 days. -/
theorem decisionPeriod_le (e : Nat) : decisionPeriodDays e ≤ 180 := by
  simp only [decisionPeriodDays, maxDecisionExtensionDays]; omega

/-- Art. 7(9): the decision period is at least 90 days and grows with the extension. -/
theorem decisionPeriod_mono {e e' : Nat} (h : e ≤ e') :
    90 ≤ decisionPeriodDays e ∧ decisionPeriodDays e ≤ decisionPeriodDays e' := by
  simp only [decisionPeriodDays, maxDecisionExtensionDays]; omega

/-- Art. 7(9): the decision deadline is not earlier than 90 days after the acknowledgement. -/
theorem decisionDeadline_ge (hol : List Date) (ack : Date) (e : Nat) :
    ack.toDays + 90 ≤ (decisionDeadline hol ack e).toDays := by
  have h1 := days_le_periodEnd hol ack (decisionPeriodDays e)
  have h2 := (Date.ofDays_spec (periodEnd hol ack (.days (decisionPeriodDays e)))).2
  have h3 := (decisionPeriod_mono (Nat.le_refl e)).1
  simp only [decisionDeadline, periodEndDate]
  omega

/-- Art. 7(11), (13): a Strategic Project that fails Art. 6(1) only because of an update of
    Annex I keeps its status for three years from the update. -/
def keepsStatusAfterAnnexUpdate (update today : Date) : Bool :=
  decide (today < update.addMonths 36)

/-- Art. 8(1): due date of the `n`-th biennial report (n = 1, 2, ...). -/
def progressReportDue (recognised : Date) (n : Nat) : Date :=
  recognised.addMonths (24 * n)

/-! ## Permit-granting (Arts. 9, 11 and 12) -/

/-- Art. 9(1): single points of contact are established or designated by 24 February 2025. -/
def singlePointsOfContactDue : Date := ⟨2025, 2, 24⟩

/-- Art. 11(1): a Strategic Project involving extraction, or only processing or recycling. -/
inductive Activity where
  | extraction
  | processingOrRecyclingOnly
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): maximum duration in months; `alreadyInProcess` covers projects already in
    the permit-granting process before recognition and extensions of permitted Strategic
    Projects (Art. 11(2)). -/
def baseMonths : Activity → Bool → Nat
  | .extraction, false => 27
  | .extraction, true => 24
  | .processingOrRecyclingOnly, false => 15
  | .processingOrRecyclingOnly, true => 12

/-- Art. 11(4): maximum extension in months, six for extraction, three otherwise. -/
def maxExtensionMonths : Activity → Nat
  | .extraction => 6
  | .processingOrRecyclingOnly => 3

/-- Art. 11(1), (2), (4): maximum duration in months with the extension granted (capped). -/
def permitMonths (a : Activity) (alreadyInProcess : Bool) (extension : Nat) : Nat :=
  baseMonths a alreadyInProcess + min extension (maxExtensionMonths a)

/-- Art. 11(6): the single point of contact acknowledges completeness within 45 days of
    receipt; the acknowledgement starts the permit-granting process. -/
def completenessAcknowledgementDue (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.days 45)

/-- Art. 11(7): the detailed schedule is drawn up within one month of the acknowledgement. -/
def scheduleDue (hol : List Date) (acknowledged : Date) : Date :=
  periodEndDate hol acknowledged (.months 1)

/-- Art. 11(5): screening decision under Directive 2011/92/EU within 30 days of the complete
    information. -/
def screeningDue (hol : List Date) (informationComplete : Date) : Date :=
  periodEndDate hol informationComplete (.days 30)

/-- Art. 11(9): additional information is due no less than 30 days after the notification. -/
def additionalInformationDueLawful (notified due : Date) : Bool :=
  decide (notified.toDays + 30 ≤ due.toDays)

/-- Art. 11(1) to (4), (8), (9): deadline for the comprehensive decision. The periods not
    counted (Art. 11(3), (8), (9)) are given as `excludedDays` and postpone the start. -/
def permitDeadline (hol : List Date) (acknowledged : Date) (a : Activity)
    (alreadyInProcess : Bool) (extension excludedDays : Nat) : Date :=
  periodEndDate hol (acknowledged.addDays excludedDays)
    (.months (permitMonths a alreadyInProcess extension))

/-- Art. 11(1), (4): the permit-granting process never exceeds 33 months. -/
theorem permitMonths_le_33 (a : Activity) (b : Bool) (e : Nat) : permitMonths a b e ≤ 33 := by
  cases a <;> cases b <;> simp only [permitMonths, baseMonths, maxExtensionMonths] <;> omega

/-- Art. 11(1)(b), (4)(b): only processing or recycling: never more than 18 months. -/
theorem permitMonths_processing_le (b : Bool) (e : Nat) :
    permitMonths .processingOrRecyclingOnly b e ≤ 18 := by
  cases b <;> simp only [permitMonths, baseMonths, maxExtensionMonths] <;> omega

/-- Art. 11(2): projects already in the process get three months less. -/
theorem alreadyInProcess_shorter (a : Activity) (e : Nat) :
    permitMonths a true e + 3 = permitMonths a false e := by
  cases a <;> simp only [permitMonths, baseMonths, maxExtensionMonths] <;> omega

/-- Art. 11(1): extraction projects always get more time than processing or recycling. -/
theorem extraction_longer (b : Bool) (e e' : Nat) :
    permitMonths .processingOrRecyclingOnly b e < permitMonths .extraction b e' := by
  cases b <;> simp only [permitMonths, baseMonths, maxExtensionMonths] <;> omega

/-- Art. 11(4): the duration grows with the extension granted. -/
theorem permitMonths_mono (a : Activity) (b : Bool) {e e' : Nat} (h : e ≤ e') :
    permitMonths a b e ≤ permitMonths a b e' := by
  cases a <;> cases b <;> simp only [permitMonths, baseMonths, maxExtensionMonths] <;> omega

/-- Art. 11(6), (8), (9): the deadline is not before the start plus the periods not counted. -/
theorem permitDeadline_ge (hol : List Date) (ack : Date) (a : Activity) (b : Bool)
    (e x : Nat) : ack.toDays + x ≤ (permitDeadline hol ack a b e x).toDays := by
  have hv := Date.addDays_valid ack x
  have h0 : (ack.addDays x).toDays = ack.toDays + x := (Date.ofDays_spec _).2
  have h1 := Date.toDays_le_addMonths hv (permitMonths a b e)
  have h2 := lastDay_le_periodEnd hol (ack.addDays x) (.months (permitMonths a b e))
  have h3 := (Date.ofDays_spec (periodEnd hol (ack.addDays x)
    (.months (permitMonths a b e)))).2
  simp only [Period.lastDay] at h2
  simp only [permitDeadline, periodEndDate]
  omega

/-- Art. 12(1): the project promoter requests the scoping opinion within 30 days of the
    notification of recognition (not for projects already in the process, Art. 12(6)). -/
def scopingRequestDue (hol : List Date) (recognitionNotified : Date) (alreadyInProcess : Bool) :
    Option Date :=
  if alreadyInProcess then none else some (periodEndDate hol recognitionNotified (.days 30))

/-- Art. 12(1): the scoping opinion is issued within 45 days of the request. -/
def scopingOpinionDue (hol : List Date) (requested : Date) : Date :=
  periodEndDate hol requested (.days 45)

/-- Art. 12(4): maximum extension of the time limit for the reasoned conclusion, in days. -/
def maxConclusionExtensionDays : Nat := 20

/-- Art. 12(3), (4): days for the reasoned conclusion: 90 plus at most 20. -/
def conclusionDays (extension : Nat) : Nat := 90 + min extension maxConclusionExtensionDays

/-- Art. 12(5): the longest public consultation: 85 days, plus an extension of up to 40. -/
def maxConsultationDays (extension : Nat) : Nat := 85 + min extension 40

/-- Art. 12(5): a consultation length is lawful: at least 30 days and at most the maximum. -/
def consultationLawful (days extension : Nat) : Bool :=
  decide (30 ≤ days) && decide (days ≤ maxConsultationDays extension)

/-- Art. 12(5): no consultation may last more than 125 days. -/
theorem consultation_le_125 {d e : Nat} (h : consultationLawful d e = true) : d ≤ 125 := by
  simp only [consultationLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [maxConsultationDays] at h
  omega

/-- Art. 12(3), (4): the reasoned conclusion is due within at most 110 days. -/
theorem conclusionDays_le (e : Nat) : conclusionDays e ≤ 110 := by
  simp only [conclusionDays, maxConclusionExtensionDays]; omega

/-! ## Exploration and monitoring (Arts. 19 to 23) -/

/-- Art. 19(1): national exploration programmes are drawn up by 24 May 2025. -/
def explorationProgrammeDue : Date := ⟨2025, 5, 24⟩

/-- Art. 19(1): the programme is reviewed at least every five years. -/
def explorationReviewDue (lastReview : Date) : Date := lastReview.addMonths 60

/-- Art. 20(3): a stress test of a strategic raw material supply chain is due: three years
    after the last one, or at once if monitoring detects a significant increase in supply
    risks. -/
def stressTestDue (lastTest today : Date) (significantIncrease : Bool) : Bool :=
  significantIncrease || decide (lastTest.addMonths 36 ≤ today)

/-- Art. 20(3): a significant increase in supply risks always triggers a stress test. -/
theorem stressTest_on_increase (l t : Date) : stressTestDue l t true = true := rfl

/-- Art. 21(2): a key market operator's answer to a data request. -/
inductive DataAnswer where
  | submit
  | refuseWithReasons
  deriving DecidableEq, Repr

/-- Art. 21(2), second subparagraph: the operator submits requested data unless it would
    disclose trade or business secrets or is not available to it; a refusal must be reasoned. -/
def keyOperatorAnswer (tradeSecret available : Bool) : DataAnswer :=
  if !tradeSecret && available then .submit else .refuseWithReasons

/-- Art. 22(1): a Member State reports a strategic stock, or gives a justified notice where the
    information could compromise defence or national security. -/
def stockReported (compromisesSecurity : Bool) : Bool := !compromisesSecurity

/-- Art. 23(1): the `n`-th sharing of the draft stock benchmark with the Board (24 May 2026, then
    every two years). -/
def stockBenchmarkDue (n : Nat) : Date := ⟨2026 + 2 * n, 5, 24⟩

/-- Art. 23(8): Arts. 22 and 23 impose no obligation to hold or release strategic stocks. -/
def obligedToHoldStocks : Bool := false

/-! ## Company risk preparedness (Arts. 2(29) and 24) -/

/-- Art. 2(29): more than 500 employees on average. -/
def largeCompanyEmployees : Nat := 500

/-- Art. 2(29): net worldwide turnover of more than EUR 150 million, in cents. -/
def largeCompanyTurnoverCents : Nat := 15000000000

/-- Art. 2(29): a large company (both thresholds strictly exceeded, in the most recent financial
    year with annual financial statements). -/
def isLargeCompany (employees turnoverCents : Nat) : Bool :=
  decide (largeCompanyEmployees < employees) && decide (largeCompanyTurnoverCents < turnoverCents)

/-- Art. 2(29): being large is monotone in both figures. -/
theorem isLargeCompany_mono {e e' t t' : Nat} (he : e ≤ e') (ht : t ≤ t')
    (h : isLargeCompany e t = true) : isLargeCompany e' t' = true := by
  simp only [isLargeCompany, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  simp only [largeCompanyEmployees, largeCompanyTurnoverCents] at h ⊢
  omega

/-- Art. 2(29): exactly 500 employees is not enough. -/
theorem five_hundred_not_large (t : Nat) : isLargeCompany 500 t = false := by
  simp [isLargeCompany, largeCompanyEmployees]

/-- Art. 24(1): the manufacturing fields for which large companies are identified. -/
inductive Art24Field where
  | batteries
  | hydrogenEquipment
  | renewableGenerationEquipment
  | aircraft
  | tractionMotors
  | heatPumps
  | dataTransmissionAndStorage
  | mobileElectronicDevices
  | additiveManufacturing
  | robotics
  | drones
  | rocketLaunchers
  | satellites
  | advancedChips
  deriving DecidableEq, Repr

/-- Art. 24(1): the list of manufacturing fields. -/
def art24Fields : List Art24Field :=
  [.batteries, .hydrogenEquipment, .renewableGenerationEquipment, .aircraft, .tractionMotors,
   .heatPumps, .dataTransmissionAndStorage, .mobileElectronicDevices, .additiveManufacturing,
   .robotics, .drones, .rocketLaunchers, .satellites, .advancedChips]

/-- Art. 24(1): the list has 14 fields. -/
theorem art24Fields_length : art24Fields.length = 14 := rfl

/-- Art. 24(1): a company operating in a Member State. -/
structure Company where
  employees : Nat
  turnoverCents : Nat
  usesStrategicRawMaterials : Bool
  fields : List Art24Field
  deriving Repr

/-- Art. 24(1): the company is to be identified by the Member State. -/
def Company.identified (c : Company) : Bool :=
  isLargeCompany c.employees c.turnoverCents && c.usesStrategicRawMaterials && !c.fields.isEmpty

/-- Art. 24(1): deadline for identification: 24 May 2025, or 12 months after an update of the
    list of strategic raw materials under Art. 3(3). -/
def identificationDue : Option Date → Date
  | none => ⟨2025, 5, 24⟩
  | some update => update.addMonths 12

/-- Art. 24(2): the next risk assessment is due three years after the last one. -/
def nextRiskAssessmentDue (last : Date) : Date := last.addMonths 36

/-- Art. 24(3): source of information for the risk assessment. -/
inductive InformationSource where
  | suppliers
  | dashboardOrPublic
  deriving DecidableEq, Repr

/-- Art. 24(3): where suppliers do not provide the information on request, the company may rely
    on the Commission's dashboard (Art. 20(4)) or public information. -/
def informationSource (suppliersProvided : Bool) : InformationSource :=
  if suppliersProvided then .suppliers else .dashboardOrPublic

/-- Art. 24(4): mitigation efforts are required when significant vulnerabilities are
    detected. -/
def mustMitigate (c : Company) (significantVulnerabilities : Bool) : Bool :=
  c.identified && significantVulnerabilities

/-- Art. 24(5), (6): the report to the board of directors is optional unless the Member State
    requires it. -/
def boardReportRequired (c : Company) (memberStateRequires : Bool) : Bool :=
  c.identified && memberStateRequires

/-- Art. 24(1): a company that is not large is never identified. -/
theorem small_not_identified (c : Company) (h : isLargeCompany c.employees c.turnoverCents = false) :
    c.identified = false := by
  simp [Company.identified, h]

/-! ## Joint purchasing (Art. 25(6)) -/

/-- Art. 25(6): exclusion of entities targeted by restrictive measures under Art. 215 TFEU or
    owned, controlled or directed by targeted persons. -/
def excludedFromJointPurchasing (targeted ownedOrControlledByTargeted : Bool) : Bool :=
  targeted || ownedOrControlledByTargeted

/-! ## Circularity (Arts. 26 and 27) -/

/-- Art. 26(7): the implementing act listing products and waste streams is due by 24 May 2025. -/
def recoveryPotentialActDue : Date := ⟨2025, 5, 24⟩

/-- Art. 26(1): national circularity programmes within two years of the entry into force of the
    Art. 26(7) implementing act. -/
def circularityProgrammeDue (implementingActInForce : Date) : Date :=
  implementingActInForce.addMonths 24

/-- Art. 26(2): review within five years of adoption. -/
def circularityReviewDue (adopted : Date) : Date := adopted.addMonths 60

/-- Art. 27(1): an operator of an extractive waste facility. -/
structure ExtractiveWasteOperator where
  wasteManagementPlanRequired : Bool
  noRecoverableCRM : Bool := false
  newFacility : Bool := false
  deriving Repr

/-- Art. 27(1): a preliminary economic assessment is required, unless the operator demonstrates
    with a high degree of certainty that no critical raw materials are technically
    recoverable. -/
def ExtractiveWasteOperator.assessmentRequired (o : ExtractiveWasteOperator) : Bool :=
  o.wasteManagementPlanRequired && !o.noRecoverableCRM

/-- Art. 27(3): when the assessment is due. -/
inductive AssessmentTiming where
  | before (d : Date)
  | withWasteManagementPlan
  deriving DecidableEq, Repr

/-- Art. 27(3): by 24 November 2026, or with the waste management plan for new facilities. -/
def ExtractiveWasteOperator.assessmentTiming (o : ExtractiveWasteOperator) :
    Option AssessmentTiming :=
  if o.assessmentRequired then
    some (if o.newFacility then .withWasteManagementPlan else .before ⟨2026, 11, 24⟩)
  else none

/-- Art. 27(7)(a): review of permitting files of closed facilities by 24 November 2025. -/
def permittingFilesReviewDue : Date := ⟨2025, 11, 24⟩
/-- Art. 27(6): the database of closed facilities is put in place by 24 November 2025. -/
def databaseInPlaceDue : Date := ⟨2025, 11, 24⟩
/-- Art. 27(7)(b): representative geochemical sampling by 24 May 2026. -/
def geochemicalSamplingDue : Date := ⟨2026, 5, 24⟩
/-- Art. 27(7)(c): detailed sampling and characterisation by 24 March 2027. -/
def detailedSamplingDue : Date := ⟨2027, 3, 24⟩
/-- Art. 27(6): all information in the database by 24 May 2027. -/
def databaseCompleteDue : Date := ⟨2027, 5, 24⟩
/-- Art. 27(5): measures promoting recovery from extractive waste by 24 November 2027. -/
def recoveryMeasuresDue : Date := ⟨2027, 11, 24⟩

/-- Art. 27(5) to (7): the steps follow each other in order. -/
theorem art27_in_order :
    permittingFilesReviewDue ≤ geochemicalSamplingDue ∧
    geochemicalSamplingDue ≤ detailedSamplingDue ∧
    detailedSamplingDue ≤ databaseCompleteDue ∧
    databaseCompleteDue ≤ recoveryMeasuresDue := by decide

/-- Art. 27(6): the database is updated at least every three years. -/
def databaseUpdateDue (lastUpdate : Date) : Date := lastUpdate.addMonths 36

/-! ## Permanent magnets (Arts. 28 and 29) -/

/-- Art. 28(1): the products concerned (with the definitions of Art. 2(40) to (52)). -/
inductive MagnetProduct where
  | mriDevice
  | windEnergyGenerator
  | industrialRobot
  | motorVehicle
  | lightMeansOfTransport
  | coolingGenerator
  | heatPump
  | electricMotor
  | automaticWashingMachine
  | tumbleDrier
  | microwave
  | vacuumCleaner
  | dishwasher
  deriving DecidableEq, Repr

/-- Art. 28(1): the list of 13 product groups. -/
def magnetProducts : List MagnetProduct :=
  [.mriDevice, .windEnergyGenerator, .industrialRobot, .motorVehicle, .lightMeansOfTransport,
   .coolingGenerator, .heatPump, .electricMotor, .automaticWashingMachine, .tumbleDrier,
   .microwave, .vacuumCleaner, .dishwasher]

/-- Art. 28(1): there are 13 product groups. -/
theorem magnetProducts_length : magnetProducts.length = 13 := rfl

/-- Art. 28(1)(b): types of permanent magnet. -/
inductive MagnetType where
  | neodymiumIronBoron
  | samariumCobalt
  | aluminiumNickelCobalt
  | ferrite
  | other
  deriving DecidableEq, Repr

/-- Art. 28(1)(b), (3): the four types named in the label. -/
def MagnetType.listed : MagnetType → Bool
  | .other => false
  | _ => true

/-- Art. 29(1): the three types relevant for recycled content (not ferrite). -/
def MagnetType.recycledContentType : MagnetType → Bool
  | .neodymiumIronBoron | .samariumCobalt | .aluminiumNickelCobalt => true
  | _ => false

/-- Art. 28(1): a product placed on the market. Magnets are given with their weight in grams. -/
structure Product where
  kind : MagnetProduct
  magnets : List (MagnetType × Nat) := []
  categoryL : Bool := false
  defenceOrSpace : Bool := false
  specialPurposeVehicle : Bool := false
  multiStagePart : Bool := false
  smallSeries : Bool := false
  harmonisedRecyclingInfo : Bool := false
  harmonisedRecycledContent : Bool := false
  allMagnetsInMotors : Bool := false
  deriving Repr

/-- Art. 28(10), 29(6): products with a later date: MRI devices, motor vehicles and light
    means of transport that are type-approved vehicles of category L. -/
def Product.laterRegime (p : Product) : Bool :=
  p.kind == .mriDevice || p.kind == .motorVehicle ||
    (p.kind == .lightMeansOfTransport && p.categoryL)

/-- Art. 28(11), 29(7): special purpose vehicles, non-base parts in multi-stage approval and
    small series vehicles are excluded. -/
def Product.vehicleExcluded (p : Product) : Bool :=
  p.specialPurposeVehicle || p.multiStagePart || p.smallSeries

/-- Art. 28(8), (9), (11): Art. 28 applies to the product. -/
def Product.art28Applies (p : Product) : Bool :=
  !p.defenceOrSpace && !p.vehicleExcluded && !p.harmonisedRecyclingInfo

/-- Helper for Arts. 28(10) and 29(1): the later of two dates. -/
def laterOf (a b : Date) : Date := if a ≤ b then b else a

/-- Art. 28(1)-(3) and (10): when Art. 28 starts to apply to the product, given the entry into
    force of the implementing act of Art. 28(2) (none if not yet in force). -/
def art28Date (p : Product) : Option Date → Option Date
  | none => none
  | some ia =>
    if p.laterRegime then some (laterOf (ia.addMonths 24) ⟨2029, 5, 24⟩)
    else some (ia.addMonths 24)

/-- Helper for Arts. 28 and 29: the date has been reached. -/
def reached (d : Option Date) (today : Date) : Bool :=
  match d with
  | none => false
  | some x => decide (x ≤ today)

/-- Art. 28(1): the label (presence of permanent magnets, and their types) is required. -/
def labelRequired (p : Product) (ia : Option Date) (today : Date) : Bool :=
  p.art28Applies && reached (art28Date p ia) today

/-- Art. 28(1)(a), (b): the content of the label: whether the product has permanent magnets,
    and which of the four listed types they belong to. -/
def labelContent (p : Product) : Bool × List MagnetType :=
  (!p.magnets.isEmpty, (p.magnets.map Prod.fst).filter MagnetType.listed)

/-- Art. 28(3): a data carrier is required for products with magnets of a listed type. -/
def dataCarrierRequired (p : Product) (ia : Option Date) (today : Date) : Bool :=
  labelRequired p ia today && p.magnets.any (fun m => m.1.listed)

/-- Art. 28(5): information on the electric motors may replace the magnet information when all
    magnets are in electric motors. -/
def motorInformationSuffices (p : Product) : Bool := p.allMagnetsInMotors

/-- Art. 28(7): information remains available for the typical lifetime plus 10 years. -/
def informationAvailableUntil (placed : Date) (typicalLifetimeYears : Nat) : Date :=
  placed.addMonths (12 * (typicalLifetimeYears + 10))

/-- Art. 28(9): defence and space products are exempt. -/
theorem defence_exempt_label (p : Product) (h : p.defenceOrSpace = true) (ia : Option Date)
    (t : Date) : labelRequired p ia t = false := by
  simp [labelRequired, Product.art28Applies, h]

/-- Art. 28(3): a data carrier is never required without a label. -/
theorem dataCarrier_needs_label (p : Product) (ia : Option Date) (t : Date)
    (h : dataCarrierRequired p ia t = true) : labelRequired p ia t = true := by
  simp only [dataCarrierRequired, Bool.and_eq_true] at h
  exact h.1

/-- Art. 29(1): threshold weight of the relevant magnets, 0,2 kg in grams (strictly
    exceeded). -/
def recycledContentThresholdGrams : Nat := 200

/-- Art. 29(1): total weight of NdFeB, SmCo and AlNiCo magnets in the product, in grams. -/
def relevantMagnetWeight (p : Product) : Nat :=
  ((p.magnets.filter (fun m => m.1.recycledContentType)).map Prod.snd).foldr (· + ·) 0

/-- Art. 29(1): the eight elements whose recycled share is disclosed. -/
inductive RecycledElement where
  | neodymium | dysprosium | praseodymium | terbium | boron | samarium | nickel | cobalt
  deriving DecidableEq, Repr

/-- Art. 29(1), (3): the list of eight elements. -/
def recycledElements : List RecycledElement :=
  [.neodymium, .dysprosium, .praseodymium, .terbium, .boron, .samarium, .nickel, .cobalt]

/-- Art. 29(1), (3): there are eight elements. -/
theorem recycledElements_length : recycledElements.length = 8 := rfl

/-- Art. 29(4), (5), (7): Art. 29 applies to the product (exclusions). -/
def Product.art29Applies (p : Product) : Bool :=
  !p.defenceOrSpace && !p.vehicleExcluded && !p.harmonisedRecycledContent &&
    decide (recycledContentThresholdGrams < relevantMagnetWeight p)

/-- Art. 29(1), (6): when the disclosure starts, given the entry into force of the delegated
    act of Art. 29(2) (none if not yet in force). -/
def art29Date (p : Product) : Option Date → Option Date
  | none => none
  | some da =>
    if p.laterRegime then some (da.addMonths 60)
    else some (laterOf ⟨2027, 5, 24⟩ (da.addMonths 24))

/-- Art. 29(1), (5): the recycled content share must be published and made accessible to
    customers before the contract. -/
def recycledContentDisclosureRequired (p : Product) (da : Option Date) (today : Date) : Bool :=
  p.art29Applies && reached (art29Date p da) today

/-- Art. 29(2): the calculation rules are due by 24 May 2026. -/
def recycledContentRulesDue : Date := ⟨2026, 5, 24⟩

/-- Art. 29(3): minimum recycled shares are laid down by 31 December 2031 at the latest. -/
def minimumSharesDue : Date := ⟨2031, 12, 31⟩

/-- Art. 29(1): products whose relevant magnets weigh at most 0,2 kg are outside. -/
theorem light_magnets_outside (p : Product) (h : relevantMagnetWeight p ≤ 200) (da : Option Date)
    (t : Date) : recycledContentDisclosureRequired p da t = false := by
  have hn : ¬ (recycledContentThresholdGrams < relevantMagnetWeight p) := by
    unfold recycledContentThresholdGrams; omega
  simp [recycledContentDisclosureRequired, Product.art29Applies, hn]

/-- Art. 29(1): ferrite magnets never count towards the 0,2 kg. -/
theorem ferrite_only_outside (w : Nat) (k : MagnetProduct) :
    relevantMagnetWeight { kind := k, magnets := [(.ferrite, w)] } = 0 := rfl

/-- Art. 29(1): the general date is never before 24 May 2027. -/
theorem art29_not_before_2027 (p : Product) (da d : Date) (h1 : p.laterRegime = false)
    (h2 : art29Date p (some da) = some d) : (⟨2027, 5, 24⟩ : Date) ≤ d := by
  simp only [art29Date, h1] at h2
  simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at h2
  subst h2
  unfold laterOf
  split
  · assumption
  · exact Nat.le_refl _

/-! ## Certification, footprint, free movement and conformity (Arts. 30 to 33) -/

/-- Annex IV, point 1(a) to (d), required by Art. 30(3): openness with multi-stakeholder
    governance, independent verification, competent verifiers, site-level audit reports. -/
structure SchemePrerequisites where
  openMultiStakeholder : Bool
  independentVerification : Bool
  competentVerifiers : Bool
  siteAuditReport : Bool
  deriving Repr

/-- Art. 30(3): a scheme can only be recognised if all four prerequisites hold. -/
def SchemePrerequisites.met (s : SchemePrerequisites) : Bool :=
  s.openMultiStakeholder && s.independentVerification && s.competentVerifiers && s.siteAuditReport

/-- Art. 30(4): the `n`-th verification of a recognised scheme is due three years after the
    previous one, counted from the date of application of the recognising act. -/
def schemeVerificationDue (applied : Date) (n : Nat) : Date := applied.addMonths (36 * n)

/-- Art. 30(7): the remedial period is at most 12 months. -/
def remedialPeriodLawful (months : Nat) : Bool := decide (months ≤ 12)

/-- Art. 31(2): the prioritisation report is due by 24 November 2025. -/
def footprintReportDue : Date := ⟨2025, 11, 24⟩

/-- Art. 31(6): an environmental footprint declaration is required for a critical raw material
    type with adopted calculation rules, not for one included in an intermediate or final
    product. -/
def footprintDeclarationRequired (rulesAdopted inIntermediateOrFinalProduct : Bool) : Bool :=
  rulesAdopted && !inIntermediateOrFinalProduct

/-- Art. 32(2): a non-compliant product may be shown at a trade fair with a visible sign. -/
def mayShowAtTradeFair (compliant visibleSign : Bool) : Bool := compliant || visibleSign

/-- Art. 33(2): conformity assessment procedures. -/
inductive ConformityProcedure where
  | ecodesignAnnexIV
  | art29Rules
  deriving DecidableEq, Repr

/-- Art. 33(2), (3): the procedure for a product covered by Art. 28 (and maybe Art. 29); none
    for products type-approved under Regulation 2018/858 or 168/2013. -/
def conformityProcedure (alsoArt29 typeApproved : Bool) : Option ConformityProcedure :=
  if typeApproved then none
  else if alsoArt29 then some .art29Rules else some .ecodesignAnnexIV

/-! ## Governance (Arts. 36 and 38) -/

/-- Art. 36(2): only Member States vote, one vote each. -/
def boardVotes (memberStates : Nat) : Nat := memberStates

/-- Art. 36(5): the Board's meeting purposes. -/
inductive BoardMeeting where
  | strategicProjects
  | monitoring
  | exploration
  deriving DecidableEq, Repr

/-- Art. 36(5)(a) to (c): maximum interval between meetings, in months. -/
def BoardMeeting.maxIntervalMonths : BoardMeeting → Nat
  | .strategicProjects => 3
  | .monitoring => 6
  | .exploration => 12

/-- Art. 38(2): start of the delegation period. -/
def delegationStart : Date := ⟨2024, 6, 24⟩

/-- Art. 38(2): end of the first eight-year delegation period. -/
def delegationEnd : Date := delegationStart.addMonths 96

/-- Art. 38(2): the Commission's report is due nine months before the end. -/
def delegationReportDue : Date := delegationStart.addMonths (96 - 9)

/-- Art. 38(6): objection period in months, two plus an extension of two. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-! ## Entry into force, application and dates (Arts. 44 to 49) -/

/-- Art. 49(1): publication date in the Official Journal (OJ L, 2024/1252, 3.5.2024). -/
def published : Date := ⟨2024, 5, 3⟩

/-- Art. 49(1): entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 49(1): the Regulation entered into force on 23 May 2024. -/
theorem inForce_eq : inForce = ⟨2024, 5, 23⟩ := by decide

/-- Art. 49(2) (as corrected by C1): Arts. 40 and 41 apply from 24 May 2029. -/
def amendmentsApplyFrom : Date := ⟨2029, 5, 24⟩

/-- Art. 49: date from which article `n` applies. -/
def applicationDate (n : Nat) : Date :=
  if n = 40 ∨ n = 41 then amendmentsApplyFrom else inForce

/-- Deadlines fixed by the Regulation (Arts. 5(3), 7(2), 7(3), 9(1), 16(2), 19(1), 24(1),
    26(7), 27(3), 28(2), 29(2), 30(1), 31(2), 44(1), 44(4), 45(1), 47, 48(1)). -/
inductive Milestone where
  | firstCutOff
  | applicationTemplate
  | singlePointsOfContact
  | explorationProgrammes
  | companyIdentification
  | recoveryPotentialList
  | consistencyReport
  | magnetLabelFormat
  | footprintReport
  | consumptionReport
  | penalties
  | financeReport
  | firstMemberStateReport
  | recycledContentRules
  | extractiveWasteAssessment
  | recyclingBenchmarkAct
  | schemeTemplate
  | firstListReview
  | evaluation
  deriving DecidableEq, Repr

/-- Arts. 5(3) to 48(1): the date of each milestone, as fixed in the article cited beside it. -/
def Milestone.date : Milestone → Date
  | .firstCutOff => ⟨2024, 8, 24⟩           -- Art. 7(3)
  | .applicationTemplate => ⟨2024, 11, 24⟩  -- Art. 7(2)
  | .singlePointsOfContact => ⟨2025, 2, 24⟩ -- Art. 9(1)
  | .explorationProgrammes => ⟨2025, 5, 24⟩ -- Art. 19(1)
  | .companyIdentification => ⟨2025, 5, 24⟩ -- Art. 24(1)
  | .recoveryPotentialList => ⟨2025, 5, 24⟩ -- Art. 26(7)
  | .consistencyReport => ⟨2025, 5, 24⟩     -- Art. 44(4)
  | .magnetLabelFormat => ⟨2025, 11, 24⟩    -- Art. 28(2)
  | .footprintReport => ⟨2025, 11, 24⟩      -- Art. 31(2)
  | .consumptionReport => ⟨2025, 11, 24⟩    -- Art. 44(1)
  | .penalties => ⟨2025, 11, 24⟩            -- Art. 47
  | .financeReport => ⟨2026, 5, 24⟩         -- Art. 16(2)
  | .firstMemberStateReport => ⟨2026, 5, 24⟩ -- Art. 45(1)
  | .recycledContentRules => ⟨2026, 5, 24⟩  -- Art. 29(2)
  | .extractiveWasteAssessment => ⟨2026, 11, 24⟩ -- Art. 27(3)
  | .recyclingBenchmarkAct => ⟨2027, 1, 1⟩  -- Art. 5(3)
  | .schemeTemplate => ⟨2027, 5, 24⟩        -- Art. 30(1)
  | .firstListReview => ⟨2027, 5, 24⟩       -- Arts. 3(3), 4(3), 44(2)
  | .evaluation => ⟨2029, 5, 24⟩            -- Art. 48(1)

/-- Arts. 5(3) to 48(1): all milestones. -/
def milestones : List Milestone :=
  [.firstCutOff, .applicationTemplate, .singlePointsOfContact, .explorationProgrammes,
   .companyIdentification, .recoveryPotentialList, .consistencyReport, .magnetLabelFormat,
   .footprintReport, .consumptionReport, .penalties, .financeReport, .firstMemberStateReport,
   .recycledContentRules, .extractiveWasteAssessment, .recyclingBenchmarkAct, .schemeTemplate,
   .firstListReview, .evaluation]

/-- Art. 49: every milestone falls after the entry into force. -/
theorem milestones_after_inForce : milestones.all (fun m => decide (inForce < m.date)) = true := by
  decide

/-- Art. 45(1): the `n`-th annual Member State report (24 May 2026, then every year). -/
def memberStateReportDue (n : Nat) : Date := ⟨2026 + n, 5, 24⟩

end EuLaw.InternalMarket.CriticalRawMaterials
