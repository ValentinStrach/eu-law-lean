import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2016/2284 on the reduction of national emissions of certain atmospheric
  pollutants (NEC Directive): national emission reduction commitments, the 2025 trajectory,
  flexibilities and reporting dates

Source: consolidated version 02016L2284-20240206 (CELLAR,
<http://publications.europa.eu/resource/celex/02016L2284-20240206>), ELI
<http://data.europa.eu/eli/dir/2016/2284/oj>, OJ L 344, 17.12.2016, p. 1. The only amending act
recorded by CELLAR is Commission Delegated Directive (EU) 2024/299 of 27 October 2023 (marker M1),
included in that consolidation: it replaced Table C of Annex I (gridded data, large point sources
and projections) and point 2 of Part 2 of Annex IV (projections by NFR source category).

Checked figures and rules:
* Art. 2: emissions from the territory, the exclusive economic zones and the pollution control
  zones; the Canary Islands, the French overseas departments, Madeira and the Azores are excluded.
* Art. 3(10): a national emission reduction commitment is a minimum reduction in the target
  calendar year, as a percentage of the emissions of the base year 2005.
* Art. 4(1) and Annex II, Tables A and B: the commitments for SO2, NOx, NMVOC, NH3 and PM2,5,
  "for any year from 2020 to 2029" and "for any year from 2030", transcribed for the 28 Member
  States listed (the United Kingdom included) and the EU-28 row. Every 2030 commitment is at
  least the 2020 one (`commitment_mono`); they are equal in exactly seven cells (`ties`):
  SO2 and PM2,5 for Sweden, NH3 for Denmark, Estonia, Latvia, Lithuania and Finland.
* Art. 4(2): the indicative 2025 level on the linear trajectory between the 2020 and 2030
  emission levels; a non-linear trajectory under its conditions; the duty to explain a deviation.
* Art. 4(3): aircraft emissions beyond the landing and take-off cycle, national maritime traffic
  to and from the Art. 2(2) territories, international maritime traffic, and NOx and NMVOC from
  NFR 3B and 3D are not accounted.
* Art. 5(1) and Annex IV, Part 4: adjusted inventories for improved methods, in the three
  circumstances of point 1(d); the 2020 to 2029 commitments are deemed set on 4 May 2012; the
  additional conditions (a) and (b) as from 2025.
* Art. 5(2): averaging over the year in question, the preceding and the following year after an
  exceptionally cold winter or dry summer.
* Art. 5(3): deemed compliance for at most five years, with compensation by another pollutant.
* Art. 5(4): deemed compliance for at most three years after a sudden and exceptional
  interruption or loss of capacity in power or heat supply, under conditions (a) and (b).
* Art. 5(5) and (6): information by 15 February of the reporting year; a refusal within nine
  months of receipt of the report, otherwise tacit acceptance.
* Art. 6(3) and (4): programmes updated at least every four years; measures updated within
  18 months of the latest inventory or projections when Art. 4 is not met or at risk.
* Art. 8 and Art. 10(2) with Annex I: 15 February for the inventories of Tables A and B (years up
  to X-2, from 1990, or 2000 for PM2,5, PM10, BC and TSP), 1 May every four years from 2017 for
  gridded data and large point sources, 15 March every two years from 2017 for projections
  (2020, 2025, 2030, where available 2040 and 2050), 15 March every year for the informative
  inventory report, resubmissions within four weeks.
* Art. 10(1): first programmes by 1 April 2019; an updated programme within two months.
* Art. 10(4): monitoring sites by 1 July 2018 and monitoring data by 1 July 2019, every four
  years thereafter. Art. 11(1): Commission reports by 1 April 2020 and every four years.
  Art. 13(1): review by 31 December 2025.
* Art. 20: transposition by 1 July 2018, for Art. 10(2) by 15 February 2017. Art. 21: repeal of
  Directive 2001/81/EC on 1 July 2018, its Arts. 1 and 4 and Annex I applying until 31 December
  2019, its Arts. 7 and 8 and Annex III repealed on 31 December 2016; Art. 5(1) usable for the
  old ceilings until 31 December 2019. Art. 22: entry into force on 31 December 2016.

Difference from the figures given with the task: the reporting dates are laid down in Annex I,
to which Art. 10(2) refers; Art. 8 sets the content and frequency of the inventories, not the
dates.

Case law: in Case C-128/17 Poland v Parliament and Council (13 March 2019) the Court dismissed
the action for annulment of this Directive (operative point 1). It describes Art. 4(2) as
requiring 2025 emissions at the level resulting from a linear reduction trajectory between the
2020 and 2030 commitments (paragraph 325), which is the reading modelled here.

Pending proposals were not checked against their text; none is modelled.

Not modelled: the objectives (Art. 1), the content of the national air pollution control
programmes and the measures of Annex III (Art. 6(1), (2), (5) to (10)), financial support
(Art. 7), monitoring of impacts and Annex V (Art. 9), the content of Commission reports
(Art. 11), the Clean Air Forum (Art. 12), the content of the review (Art. 13), access to
information (Art. 14), cooperation (Art. 15), delegation and committee (Arts. 16, 17), penalties
(Art. 18), the amendment of Directive 2003/35/EC (Art. 19), the correlation table (Annex VI), and
the inventory methodology of Annex IV, Parts 1 to 3.

Assumptions:
* Emissions and base-year emissions are whole numbers in one unit (for example tonnes);
  commitments are whole percentages, as printed in Annex II. A reduction of at least `c` % is
  met when `e * 100 ≤ base * (100 - c)`.
* The base-year 2005 total is computed with the same Art. 4(3) exclusions as the target year.
* The United Kingdom row is transcribed as it stands in the consolidated text. The United
  Kingdom is no longer a Member State; `currentMemberStates` leaves it out. The transitional
  application of Union law to it is not modelled.
* The footnote (*1) to Tables A and B of Annex II (the fuels-used total for Member States having
  that choice under the LRTAP Convention) lost its anchor in the consolidated text extracted; it
  is modelled as an input of every Member State, not attached to particular States or
  pollutants.
* Art. 4(2): the indicative level of year `y` from 2020 to 2030 is the linear interpolation of
  the two emission levels; only 2025 is named by the text.
* Art. 5(1): "as from 2025" is read as the year of the inventory to be adjusted. The date on
  which the 2030 commitments were set is not stated; it is left open.
* Art. 5(2): the average is compared with the level of the year in question, also when the
  following year falls under the other column of Annex II.
* Art. 5(3): "equivalent emission reduction" is read as the same mass of another pollutant,
  counted as its margin below its own commitment; the text does not define the equivalence.
* Art. 5(3) and (4): the maximum periods count years in which the flexibility is used, whether
  or not consecutive; their number is an input.
* Periods running from an event (Arts. 5(6), 6(3), 6(4), 10(1), and the resubmissions of
  Annex I) follow Regulation 1182/71 and end on the next working day. Fixed calendar dates are
  not rolled over. A resubmission period runs from the reporting date.
* Annex I applies to reporting years from 2017, the year after entry into force and the year of
  the Art. 20(1) deadline for Art. 10(2).
* Qualitative findings (improved methods, exceptional weather, cost-effective measures,
  reasonable efforts, disproportionate costs) are Boolean inputs.
-/

namespace EuLaw.Environment.EmissionCeilings

open EuLaw.Time

/-! ## Pollutants, Member States and scope (Arts. 1 to 3) -/

/-- Art. 1(1) and Art. 4(1): the five pollutants with reduction commitments (Art. 3(5) to (8)). -/
inductive Pollutant where
  | so2
  | nox
  | nmvoc
  | nh3
  | pm25
  deriving DecidableEq, Repr

/-- Art. 4(1): the list of all pollutants with commitments. -/
def Pollutant.all : List Pollutant := [.so2, .nox, .nmvoc, .nh3, .pm25]

/-- Annex II, Tables A and B: the Member States listed, in the order of the Annex. -/
inductive MemberState where
  | belgium | bulgaria | czechRepublic | denmark | germany | estonia | greece | spain | france
  | croatia | ireland | italy | cyprus | latvia | lithuania | luxembourg | hungary | malta
  | netherlands | austria | poland | portugal | romania | slovenia | slovakia | finland | sweden
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Annex II: all 28 rows of the Member States, in the order of the Annex. -/
def MemberState.all : List MemberState :=
  [.belgium, .bulgaria, .czechRepublic, .denmark, .germany, .estonia, .greece, .spain, .france,
   .croatia, .ireland, .italy, .cyprus, .latvia, .lithuania, .luxembourg, .hungary, .malta,
   .netherlands, .austria, .poland, .portugal, .romania, .slovenia, .slovakia, .finland, .sweden,
   .unitedKingdom]

/-- Annex II, read today: the rows of the 27 current Member States (the United Kingdom row is
    still printed in the consolidated text; see Assumptions). -/
def currentMemberStates : List MemberState :=
  MemberState.all.filter (· != .unitedKingdom)

/-- Art. 2: where an emission occurs. -/
inductive Location where
  | territory
  | exclusiveEconomicZone
  | pollutionControlZone
  | canaryIslands
  | frenchOverseasDepartments
  | madeira
  | azores
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): emissions covered by the Directive. -/
def inScope : Location → Bool
  | .territory | .exclusiveEconomicZone | .pollutionControlZone => true
  | _ => false

/-- Art. 3(10): the base year of every reduction commitment. -/
def baseYear : Nat := 2005

/-! ## Annex II: national emission reduction commitments -/

/-- Annex II: the two columns of commitments, "for any year from 2020 to 2029" and "for any year
    from 2030". -/
inductive Column where
  | from2020
  | from2030
  deriving DecidableEq, Repr

/-- Annex II: one row of Tables A and B, reductions in % compared with 2005. -/
structure Row where
  /-- Table A, SO2, 2020 to 2029. -/
  so2_2020 : Nat
  /-- Table A, SO2, from 2030. -/
  so2_2030 : Nat
  /-- Table A, NOx, 2020 to 2029. -/
  nox_2020 : Nat
  /-- Table A, NOx, from 2030. -/
  nox_2030 : Nat
  /-- Table A, NMVOC, 2020 to 2029. -/
  nmvoc_2020 : Nat
  /-- Table A, NMVOC, from 2030. -/
  nmvoc_2030 : Nat
  /-- Table B, NH3, 2020 to 2029. -/
  nh3_2020 : Nat
  /-- Table B, NH3, from 2030. -/
  nh3_2030 : Nat
  /-- Table B, PM2,5, 2020 to 2029. -/
  pm25_2020 : Nat
  /-- Table B, PM2,5, from 2030. -/
  pm25_2030 : Nat
  deriving DecidableEq, Repr

/-- Annex II: the cell of a row for a pollutant and a column. -/
def Row.get (r : Row) : Pollutant → Column → Nat
  | .so2, .from2020 => r.so2_2020
  | .so2, .from2030 => r.so2_2030
  | .nox, .from2020 => r.nox_2020
  | .nox, .from2030 => r.nox_2030
  | .nmvoc, .from2020 => r.nmvoc_2020
  | .nmvoc, .from2030 => r.nmvoc_2030
  | .nh3, .from2020 => r.nh3_2020
  | .nh3, .from2030 => r.nh3_2030
  | .pm25, .from2020 => r.pm25_2020
  | .pm25, .from2030 => r.pm25_2030

/-- Annex II, Tables A and B: the row of each Member State, in the order SO2, NOx, NMVOC (Table A)
    then NH3, PM2,5 (Table B), each with the 2020 to 2029 and the from-2030 figure. -/
def row : MemberState → Row
  | .belgium => ⟨43, 66, 41, 59, 21, 35, 2, 13, 20, 39⟩
  | .bulgaria => ⟨78, 88, 41, 58, 21, 42, 3, 12, 20, 41⟩
  | .czechRepublic => ⟨45, 66, 35, 64, 18, 50, 7, 22, 17, 60⟩
  | .denmark => ⟨35, 59, 56, 68, 35, 37, 24, 24, 33, 55⟩
  | .germany => ⟨21, 58, 39, 65, 13, 28, 5, 29, 26, 43⟩
  | .estonia => ⟨32, 68, 18, 30, 10, 28, 1, 1, 15, 41⟩
  | .greece => ⟨74, 88, 31, 55, 54, 62, 7, 10, 35, 50⟩
  | .spain => ⟨67, 88, 41, 62, 22, 39, 3, 16, 15, 50⟩
  | .france => ⟨55, 77, 50, 69, 43, 52, 4, 13, 27, 57⟩
  | .croatia => ⟨55, 83, 31, 57, 34, 48, 1, 25, 18, 55⟩
  | .ireland => ⟨65, 85, 49, 69, 25, 32, 1, 5, 18, 41⟩
  | .italy => ⟨35, 71, 40, 65, 35, 46, 5, 16, 10, 40⟩
  | .cyprus => ⟨83, 93, 44, 55, 45, 50, 10, 20, 46, 70⟩
  | .latvia => ⟨8, 46, 32, 34, 27, 38, 1, 1, 16, 43⟩
  | .lithuania => ⟨55, 60, 48, 51, 32, 47, 10, 10, 20, 36⟩
  | .luxembourg => ⟨34, 50, 43, 83, 29, 42, 1, 22, 15, 40⟩
  | .hungary => ⟨46, 73, 34, 66, 30, 58, 10, 32, 13, 55⟩
  | .malta => ⟨77, 95, 42, 79, 23, 27, 4, 24, 25, 50⟩
  | .netherlands => ⟨28, 53, 45, 61, 8, 15, 13, 21, 37, 45⟩
  | .austria => ⟨26, 41, 37, 69, 21, 36, 1, 12, 20, 46⟩
  | .poland => ⟨59, 70, 30, 39, 25, 26, 1, 17, 16, 58⟩
  | .portugal => ⟨63, 83, 36, 63, 18, 38, 7, 15, 15, 53⟩
  | .romania => ⟨77, 88, 45, 60, 25, 45, 13, 25, 28, 58⟩
  | .slovenia => ⟨63, 92, 39, 65, 23, 53, 1, 15, 25, 60⟩
  | .slovakia => ⟨57, 82, 36, 50, 18, 32, 15, 30, 36, 49⟩
  | .finland => ⟨30, 34, 35, 47, 35, 48, 20, 20, 30, 34⟩
  | .sweden => ⟨22, 22, 36, 66, 25, 36, 15, 17, 19, 19⟩
  | .unitedKingdom => ⟨59, 88, 55, 73, 32, 39, 8, 16, 30, 46⟩

/-- Annex II, Tables A and B: the EU-28 row. -/
def eu28 : Row := ⟨59, 79, 42, 63, 28, 40, 6, 19, 22, 49⟩

/-- Art. 4(1) and Annex II: the reduction commitment (in % of 2005 emissions) of a Member State
    for a pollutant and a column. -/
def commitment (ms : MemberState) (p : Pollutant) (c : Column) : Nat := (row ms).get p c

/-- Art. 4(1) and Annex II: the column of a year from 2020 ("from 2020 to 2029", "from 2030"). -/
def columnOf (year : Nat) : Column := if year < 2030 then .from2020 else .from2030

/-- Art. 4(1) and Art. 21(1)(a): the column applicable in a year; none before 2020, when the
    ceilings of Directive 2001/81/EC still applied. -/
def columnFor (year : Nat) : Option Column := if year < 2020 then none else some (columnOf year)

/-- Art. 4(1): the commitment of a Member State for a pollutant in a given year, if any. -/
def yearCommitment (ms : MemberState) (p : Pollutant) (year : Nat) : Option Nat :=
  (columnFor year).map (commitment ms p)

/-- Annex II: every 2030 commitment is at least the 2020 to 2029 commitment, for every Member
    State and every pollutant. -/
theorem commitment_mono (ms : MemberState) (p : Pollutant) :
    commitment ms p .from2020 ≤ commitment ms p .from2030 := by
  cases ms <;> cases p <;> decide

/-- Annex II: the same holds for the EU-28 row. -/
theorem eu28_mono (p : Pollutant) : eu28.get p .from2020 ≤ eu28.get p .from2030 := by
  cases p <;> decide

/-- Annex II: every commitment is a percentage between 1 and 100. -/
theorem commitment_bounds (ms : MemberState) (p : Pollutant) (c : Column) :
    1 ≤ commitment ms p c ∧ commitment ms p c ≤ 100 := by
  cases ms <;> cases p <;> cases c <;> decide

/-- Annex II: the cells where the 2030 commitment does not tighten the 2020 one. -/
def ties : List (MemberState × Pollutant) :=
  [(.denmark, .nh3), (.estonia, .nh3), (.latvia, .nh3), (.lithuania, .nh3), (.finland, .nh3),
   (.sweden, .so2), (.sweden, .pm25)]

/-- Annex II: the 2030 commitment equals the 2020 one exactly in the seven cells of `ties`;
    everywhere else it is strictly higher. These are the counterexamples to strict tightening. -/
theorem commitment_eq_iff (ms : MemberState) (p : Pollutant) :
    commitment ms p .from2020 = commitment ms p .from2030 ↔ (ms, p) ∈ ties := by
  cases ms <;> cases p <;> decide

/-- Annex II: outside `ties` the 2030 commitment is strictly higher. -/
theorem commitment_strict (ms : MemberState) (p : Pollutant) (h : (ms, p) ∉ ties) :
    commitment ms p .from2020 < commitment ms p .from2030 := by
  have h1 := commitment_mono ms p
  have h2 : commitment ms p .from2020 ≠ commitment ms p .from2030 :=
    fun e => h ((commitment_eq_iff ms p).mp e)
  omega

/-- Art. 4(1): the applicable commitment never loosens over time. -/
theorem commitment_columnOf_mono (ms : MemberState) (p : Pollutant) {y1 y2 : Nat}
    (h : y1 ≤ y2) : commitment ms p (columnOf y1) ≤ commitment ms p (columnOf y2) := by
  unfold columnOf
  by_cases a : y1 < 2030
  · by_cases b : y2 < 2030
    · simp only [a, b, ↓reduceIte]; exact Nat.le_refl _
    · simp only [a, b, ↓reduceIte]; exact commitment_mono ms p
  · have b : ¬ y2 < 2030 := by omega
    simp only [a, b, ↓reduceIte]; exact Nat.le_refl _

/-- Art. 4(1) and Art. 21(1)(a): no commitment of this Directive before 2020. -/
theorem yearCommitment_before_2020 (ms : MemberState) (p : Pollutant) {y : Nat} (h : y < 2020) :
    yearCommitment ms p y = none := by
  simp [yearCommitment, columnFor, h]

/-- Art. 4(1): from 2020 the commitment of the year is the one of its column. -/
theorem yearCommitment_from_2020 (ms : MemberState) (p : Pollutant) {y : Nat} (h : 2020 ≤ y) :
    yearCommitment ms p y = some (commitment ms p (columnOf y)) := by
  have h' : ¬ y < 2020 := by omega
  simp [yearCommitment, columnFor, h']

/-! ## Compliance (Art. 3(10), Art. 4(1) and (3)) -/

/-- Art. 3(10) and Art. 4(1): emissions `e` are reduced by at least `pct` % compared with the
    base-year emissions `base`. -/
def meetsReduction (base e pct : Nat) : Bool := decide (e * 100 ≤ base * (100 - pct))

/-- Helper for Art. 4(1): the arithmetic content of `meetsReduction`. -/
theorem meetsReduction_iff (base e pct : Nat) :
    meetsReduction base e pct = true ↔ e * 100 ≤ base * (100 - pct) := by
  simp [meetsReduction]

/-- Art. 4(1): meeting a stricter commitment meets every weaker one. -/
theorem meetsReduction_of_le {base e p q : Nat} (hpq : p ≤ q)
    (h : meetsReduction base e q = true) : meetsReduction base e p = true := by
  rw [meetsReduction_iff] at *
  exact Nat.le_trans h (Nat.mul_le_mul_left base (Nat.sub_le_sub_left hpq 100))

/-- Art. 4(1): lower emissions still comply. -/
theorem meetsReduction_mono {base e e' pct : Nat} (he : e' ≤ e)
    (h : meetsReduction base e pct = true) : meetsReduction base e' pct = true := by
  rw [meetsReduction_iff] at *
  exact Nat.le_trans (Nat.mul_le_mul_right 100 he) h

/-- Art. 4(1) and Annex II: meeting the 2030 commitment meets the 2020 to 2029 one. -/
theorem meets2030_meets2020 (ms : MemberState) (p : Pollutant) {base e : Nat}
    (h : meetsReduction base e (commitment ms p .from2030) = true) :
    meetsReduction base e (commitment ms p .from2020) = true :=
  meetsReduction_of_le (commitment_mono ms p) h

/-- Art. 4(1): compliance of a Member State for a pollutant in a year (none before 2020). -/
def compliesArt4 (ms : MemberState) (p : Pollutant) (year base e : Nat) : Option Bool :=
  (yearCommitment ms p year).map (meetsReduction base e)

/-- Art. 4(3): the source categories relevant to accounting. -/
inductive Source where
  /-- Aviation in the landing and take-off cycle (Art. 3(11)). -/
  | aviationLTO
  /-- Aircraft emissions beyond the landing and take-off cycle (Art. 4(3)(a)). -/
  | aviationBeyondLTO
  /-- National maritime traffic to and from the territories of Art. 2(2) (Art. 4(3)(b)). -/
  | maritimeOutermost
  /-- International maritime traffic (Art. 3(12), Art. 4(3)(c)). -/
  | internationalMaritime
  /-- NFR 3B, manure management (Art. 4(3)(d)). -/
  | manureManagement
  /-- NFR 3D, agricultural soils (Art. 4(3)(d)). -/
  | agriculturalSoils
  /-- Any other source. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(3): whether emissions of a pollutant from a source count for compliance with
    Art. 4(1) and (2). -/
def accounted : Pollutant → Source → Bool
  | _, .aviationBeyondLTO => false
  | _, .maritimeOutermost => false
  | _, .internationalMaritime => false
  | .nox, .manureManagement => false
  | .nox, .agriculturalSoils => false
  | .nmvoc, .manureManagement => false
  | .nmvoc, .agriculturalSoils => false
  | _, _ => true

/-- Art. 4(3): an inventory entry. -/
structure Emission where
  /-- The source category. -/
  source : Source
  /-- The quantity emitted. -/
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 4(3): the emissions of a pollutant accounted for compliance. -/
def accountedTotal (p : Pollutant) : List Emission → Nat
  | [] => 0
  | x :: xs => (if accounted p x.source then x.amount else 0) + accountedTotal p xs

/-- Art. 8(1): the total of an inventory, before the Art. 4(3) exclusions. -/
def total : List Emission → Nat
  | [] => 0
  | x :: xs => x.amount + total xs

/-- Art. 4(3): accounting never adds emissions. -/
theorem accountedTotal_le_total (p : Pollutant) (l : List Emission) :
    accountedTotal p l ≤ total l := by
  induction l with
  | nil => simp [accountedTotal, total]
  | cons x xs ih =>
    simp only [accountedTotal, total]
    split <;> omega

/-- Art. 4(3)(d): NH3, SO2 and PM2,5 from NFR 3B and 3D count in full; NOx and NMVOC do not. -/
theorem agriculture_accounting :
    accounted .nh3 .manureManagement = true ∧ accounted .nh3 .agriculturalSoils = true ∧
    accounted .so2 .manureManagement = true ∧ accounted .so2 .agriculturalSoils = true ∧
    accounted .pm25 .manureManagement = true ∧ accounted .pm25 .agriculturalSoils = true ∧
    accounted .nox .manureManagement = false ∧ accounted .nmvoc .agriculturalSoils = false := by
  decide

/-- Annex II, footnote (*1), and Annex IV, Part 1, point 4: the basis of the national total. -/
inductive InventoryBasis where
  | fuelsSold
  | fuelsUsed
  deriving DecidableEq, Repr

/-- Annex II, footnote (*1): the fuels-used total is a basis for compliance only for a Member
    State having that choice under the LRTAP Convention. -/
def basisAllowed (lrtapFuelsUsedChoice : Bool) : InventoryBasis → Bool
  | .fuelsSold => true
  | .fuelsUsed => lrtapFuelsUsedChoice

/-! ## The 2025 trajectory (Art. 4(2)) -/

/-- Art. 4(2): the emission level of year `y` (2020 to 2030) on the linear trajectory between the
    levels of the 2020 commitment `c20` and the 2030 commitment `c30`, multiplied by 1000. -/
def trajectoryScaled (base c20 c30 y : Nat) : Nat :=
  base * ((100 - c20) * (2030 - y) + (100 - c30) * (y - 2020))

/-- Art. 4(2): emissions `e` of year `y` are at or below the linear trajectory; false outside
    2020 to 2030, where there is no trajectory. -/
def onTrajectory (base e c20 c30 y : Nat) : Bool :=
  decide (2020 ≤ y ∧ y ≤ 2030 ∧ e * 1000 ≤ trajectoryScaled base c20 c30 y)

/-- Art. 4(2), first subparagraph: the indicative 2025 level of a Member State for a pollutant. -/
def indicative2025 (ms : MemberState) (p : Pollutant) (base e : Nat) : Bool :=
  onTrajectory base e (commitment ms p .from2020) (commitment ms p .from2030) 2025

/-- Helper for Art. 4(2): the scaled trajectory in 2020. -/
theorem trajectoryScaled_2020 (base c20 c30 : Nat) :
    trajectoryScaled base c20 c30 2020 = base * (100 - c20) * 10 := by
  unfold trajectoryScaled
  rw [show (2030 : Nat) - 2020 = 10 from rfl, show (2020 : Nat) - 2020 = 0 from rfl,
    Nat.mul_zero, Nat.add_zero, Nat.mul_assoc]

/-- Helper for Art. 4(2): the scaled trajectory in 2030. -/
theorem trajectoryScaled_2030 (base c20 c30 : Nat) :
    trajectoryScaled base c20 c30 2030 = base * (100 - c30) * 10 := by
  unfold trajectoryScaled
  rw [show (2030 : Nat) - 2030 = 0 from rfl, show (2030 : Nat) - 2020 = 10 from rfl,
    Nat.mul_zero, Nat.zero_add, Nat.mul_assoc]

/-- Helper for Art. 4(2): the scaled trajectory in 2025, halfway between the two levels. -/
theorem trajectoryScaled_2025 (base c20 c30 : Nat) :
    trajectoryScaled base c20 c30 2025 = base * (100 - c20) * 5 + base * (100 - c30) * 5 := by
  unfold trajectoryScaled
  rw [show (2030 : Nat) - 2025 = 5 from rfl,
    Nat.mul_add, Nat.mul_assoc, Nat.mul_assoc]

/-- Art. 4(2): the trajectory starts at the 2020 level. -/
theorem onTrajectory_2020 (base e c20 c30 : Nat) :
    onTrajectory base e c20 c30 2020 = meetsReduction base e c20 := by
  unfold onTrajectory meetsReduction
  rw [trajectoryScaled_2020]
  generalize base * (100 - c20) = A
  rw [Bool.eq_iff_iff]
  simp only [decide_eq_true_eq]
  constructor <;> intro h <;> omega

/-- Art. 4(2): the trajectory ends at the 2030 level. -/
theorem onTrajectory_2030 (base e c20 c30 : Nat) :
    onTrajectory base e c20 c30 2030 = meetsReduction base e c30 := by
  unfold onTrajectory meetsReduction
  rw [trajectoryScaled_2030]
  generalize base * (100 - c30) = B
  rw [Bool.eq_iff_iff]
  simp only [decide_eq_true_eq]
  constructor <;> intro h <;> omega

/-- Art. 4(2): emissions at the 2030 level are on the 2025 trajectory. -/
theorem onTrajectory2025_of_meets2030 {base e c20 c30 : Nat} (h : c20 ≤ c30)
    (hm : meetsReduction base e c30 = true) : onTrajectory base e c20 c30 2025 = true := by
  have h1 : base * (100 - c30) ≤ base * (100 - c20) :=
    Nat.mul_le_mul_left _ (Nat.sub_le_sub_left h 100)
  unfold onTrajectory
  unfold meetsReduction at hm
  rw [trajectoryScaled_2025]
  simp only [decide_eq_true_eq] at *
  generalize base * (100 - c20) = A at *
  generalize base * (100 - c30) = B at *
  omega

/-- Art. 4(2): emissions on the 2025 trajectory are at the 2020 level. -/
theorem meets2020_of_onTrajectory2025 {base e c20 c30 : Nat} (h : c20 ≤ c30)
    (ht : onTrajectory base e c20 c30 2025 = true) : meetsReduction base e c20 = true := by
  have h1 : base * (100 - c30) ≤ base * (100 - c20) :=
    Nat.mul_le_mul_left _ (Nat.sub_le_sub_left h 100)
  unfold meetsReduction
  unfold onTrajectory at ht
  rw [trajectoryScaled_2025] at ht
  simp only [decide_eq_true_eq] at *
  generalize base * (100 - c20) = A at *
  generalize base * (100 - c30) = B at *
  omega

/-- Art. 4(2) and Annex II: for every Member State and pollutant, the indicative 2025 level lies
    between the 2030 and the 2020 levels. -/
theorem indicative2025_between (ms : MemberState) (p : Pollutant) (base e : Nat) :
    (meetsReduction base e (commitment ms p .from2030) = true → indicative2025 ms p base e = true) ∧
    (indicative2025 ms p base e = true → meetsReduction base e (commitment ms p .from2020) = true) :=
  ⟨onTrajectory2025_of_meets2030 (commitment_mono ms p),
   meets2020_of_onTrajectory2025 (commitment_mono ms p)⟩

/-- Art. 4(2): counterexample: meeting the 2020 commitment does not put 2025 emissions on the
    trajectory (Germany, NOx, 2005 base 1500, 2025 emissions 800: the 2020 level is 915, the
    indicative 2025 level 720). -/
theorem meets2020_not_onTrajectory :
    meetsReduction 1500 800 (commitment .germany .nox .from2020) = true ∧
    indicative2025 .germany .nox 1500 800 = false := by
  decide

/-- Art. 4(2): there is no trajectory after 2030; emissions far above the 2030 level are not
    "on" it. -/
theorem onTrajectory_after_2030 (base e c20 c30 : Nat) :
    onTrajectory base e c20 c30 2040 = false := by
  simp [onTrajectory]

/-- Art. 4(2), second subparagraph: a non-linear trajectory is allowed if economically or
    technically more efficient, converging progressively on the linear one from 2025, without
    affecting the 2030 commitments, and set out with reasons in the programme. -/
def nonLinearAllowed (moreEfficient convergesFrom2025 keeps2030 setOutInProgramme : Bool) :
    Bool :=
  moreEfficient && convergesFrom2025 && keeps2030 && setOutInProgramme

/-- Art. 4(2), third subparagraph, and Annex IV, Part 3(g): 2025 emissions off the trajectory
    must be explained, with the measures to return to it, in the informative inventory reports. -/
def deviationExplanationRequired (ms : MemberState) (p : Pollutant) (base e2025 : Nat) : Bool :=
  !indicative2025 ms p base e2025

/-! ## Flexibilities (Art. 5) -/

/-- Art. 5(1) and Annex IV, Part 4, point 1(d): the three circumstances for an adjustment. -/
inductive AdjustmentCase where
  /-- Point 1(d)(i): a new emission source category. -/
  | newSourceCategory
  /-- Point 1(d)(ii): significantly different emission factors. -/
  | differentEmissionFactors
  /-- Point 1(d)(iii): significantly different methodologies. -/
  | differentMethodology
  deriving DecidableEq, Repr

/-- Art. 5(1), second subparagraph: the date on which the commitments are deemed set, for the
    conditions of Annex IV, Part 4 (not stated for the 2030 commitments). -/
def commitmentSetOn : Column → Option Date
  | .from2020 => some ⟨2012, 5, 4⟩
  | .from2030 => none

/-- Art. 5(1) and Annex IV, Part 4: a proposed adjustment of the inventory. -/
structure Adjustment where
  /-- Point 1(d): the circumstance invoked. -/
  case : AdjustmentCase
  /-- Art. 5(1): non-compliance would result from improved inventory methods. -/
  improvedMethods : Bool
  /-- Point 1(a) to (c): evidence of exceedance, effect of the adjustment, and expected
      attainment. -/
  documented : Bool
  /-- Point 1(d): the evidence for the circumstance invoked. -/
  circumstanceShown : Bool
  /-- Point 1(d)(i): the source category was in the inventory when the commitment was set. -/
  sourceInventoriedWhenSet : Bool
  /-- Art. 5(1), third subparagraph: the difference is with the factors or methods expected from
      a norm or standard under Union source-based legislation. -/
  normMismatch : Bool
  /-- Art. 5(1)(a): the difference does not arise from domestic implementation or enforcement. -/
  notDomestic : Bool
  /-- Art. 5(1)(b): the Commission has been informed of the difference. -/
  commissionInformed : Bool
  /-- The amount by which the inventory is adjusted downwards. -/
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1) and Annex IV, Part 4: whether an adjustment for inventory year `year` is
    admissible. -/
def adjustmentAdmissible (year : Nat) (a : Adjustment) : Bool :=
  a.improvedMethods && a.documented && a.circumstanceShown &&
  (match a.case with
   | .newSourceCategory => !a.sourceInventoriedWhenSet
   | _ => true) &&
  (if 2025 ≤ year && a.case != .newSourceCategory && a.normMismatch then
     a.notDomestic && a.commissionInformed
   else true)

/-- Art. 5(1) and Art. 8(5): the adjusted inventory figure. -/
def adjustedEmissions (e : Nat) (a : Adjustment) : Nat := e - a.amount

/-- Art. 5(1): an adjustment never raises the inventory. -/
theorem adjustedEmissions_le (e : Nat) (a : Adjustment) : adjustedEmissions e a ≤ e := by
  unfold adjustedEmissions; omega

/-- Art. 5(1), third subparagraph: before 2025 the additional conditions do not apply. -/
theorem adjustment_before_2025 (year : Nat) (h : year < 2025) (a : Adjustment) :
    adjustmentAdmissible year a = (a.improvedMethods && a.documented && a.circumstanceShown &&
      (match a.case with
       | .newSourceCategory => !a.sourceInventoriedWhenSet
       | _ => true)) := by
  have h' : decide (2025 ≤ year) = false := by simp; omega
  simp [adjustmentAdmissible, h']

/-- Art. 5(2): the three-year average (year before, year in question, year after) does not
    exceed the level of the commitment. -/
def averageMeets (base pct ePrev e eNext : Nat) : Bool :=
  decide ((ePrev + e + eNext) * 100 ≤ 3 * (base * (100 - pct)))

/-- Art. 5(2): compliance in a year, using averaging after an exceptionally cold winter or an
    exceptionally dry summer. -/
def compliesArt5_2 (exceptionalWeather : Bool) (base pct ePrev e eNext : Nat) : Bool :=
  meetsReduction base e pct || (exceptionalWeather && averageMeets base pct ePrev e eNext)

/-- Art. 5(2): three compliant years give a compliant average. -/
theorem averageMeets_of_each {base pct a b c : Nat} (ha : meetsReduction base a pct = true)
    (hb : meetsReduction base b pct = true) (hc : meetsReduction base c pct = true) :
    averageMeets base pct a b c = true := by
  simp only [averageMeets, meetsReduction, decide_eq_true_eq] at *
  generalize base * (100 - pct) = X at *
  omega

/-- Art. 5(2): averaging can save a year that fails on its own (base 100, commitment 50 %,
    emissions 40, 60 and 45). -/
theorem averaging_witness :
    meetsReduction 100 60 50 = false ∧ compliesArt5_2 true 100 50 40 60 45 = true := by
  decide

/-- Art. 5(2): without exceptional weather, averaging is not available. -/
theorem compliesArt5_2_normal (base pct ePrev e eNext : Nat) :
    compliesArt5_2 false base pct ePrev e eNext = meetsReduction base e pct := by
  simp [compliesArt5_2]

/-- Art. 5(3): a claim of deemed compliance for a commitment stricter than TSAP 16. -/
structure Tsap16Claim where
  /-- The commitment is more stringent than the cost-effective reduction in TSAP 16. -/
  stricterThanTsap16 : Bool
  /-- All cost-effective measures have been implemented. -/
  allCostEffectiveMeasures : Bool
  /-- The excess over the commitment in the year. -/
  excess : Nat
  /-- The margin of another Annex II pollutant below its own commitment in the same year. -/
  compensation : Nat
  /-- The years in which the flexibility is used, this year included. -/
  yearsUsed : Nat
  deriving DecidableEq, Repr

/-- Art. 5(3): deemed compliance for at most five years, with equivalent compensation. -/
def deemedCompliantArt5_3 (c : Tsap16Claim) : Bool :=
  c.stricterThanTsap16 && c.allCostEffectiveMeasures && c.excess ≤ c.compensation &&
    c.yearsUsed ≤ 5

/-- Art. 5(3): never for more than five years. -/
theorem art5_3_max (c : Tsap16Claim) (h : deemedCompliantArt5_3 c = true) : c.yearsUsed ≤ 5 := by
  simp only [deemedCompliantArt5_3, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 5(4): a claim of deemed compliance after an interruption of energy supply. -/
structure SupplyInterruption where
  /-- A sudden and exceptional interruption or loss of capacity in power or heat supply or
      production. -/
  suddenAndExceptional : Bool
  /-- It could not reasonably have been foreseen. -/
  unforeseeable : Bool
  /-- Art. 5(4)(a): all reasonable efforts made and continued. -/
  reasonableEfforts : Bool
  /-- Art. 5(4)(b): further measures would be disproportionate, jeopardise energy security or
      risk energy poverty. -/
  furtherMeasuresExcessive : Bool
  /-- The years in which the flexibility is used, this year included. -/
  yearsUsed : Nat
  deriving DecidableEq, Repr

/-- Art. 5(4): deemed compliance with Art. 4 for at most three years. -/
def deemedCompliantArt5_4 (s : SupplyInterruption) : Bool :=
  s.suddenAndExceptional && s.unforeseeable && s.reasonableEfforts &&
    s.furtherMeasuresExcessive && s.yearsUsed ≤ 3

/-- Art. 5(4): never for more than three years. -/
theorem art5_4_max (s : SupplyInterruption) (h : deemedCompliantArt5_4 s = true) :
    s.yearsUsed ≤ 3 := by
  simp only [deemedCompliantArt5_4, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 5(5): the Commission must be informed of an intended flexibility by 15 February of the
    reporting year. -/
def flexibilityNoticeDeadline (reportingYear : Nat) : Date := ⟨reportingYear, 2, 15⟩

/-- Art. 5(5): the notice was given in time. -/
def noticeInTime (reportingYear : Nat) (sent : Date) : Bool :=
  decide (sent ≤ flexibilityNoticeDeadline reportingYear)

/-- Art. 5(6): the last day for a Commission refusal, nine months from receipt of the report
    of Art. 8(4) (Regulation 1182/71). -/
def refusalDeadline (hol : List Date) (receipt : Date) : Date :=
  Reg1182_71.periodEndDate hol receipt (.months 9)

/-- Art. 5(6): outcome of the Commission's review of a flexibility. -/
inductive ReviewOutcome where
  | accepted
  | refused
  deriving DecidableEq, Repr

/-- Art. 5(6): a refusal adopted within nine months stands; otherwise the flexibility is valid
    and accepted for that year. -/
def reviewOutcome (hol : List Date) (receipt : Date) (refusal : Option Date) : ReviewOutcome :=
  match refusal with
  | some d => if d ≤ refusalDeadline hol receipt then .refused else .accepted
  | none => .accepted

/-- Art. 5(6): without a refusal the flexibility is accepted. -/
theorem reviewOutcome_silence (hol : List Date) (receipt : Date) :
    reviewOutcome hol receipt none = .accepted := rfl

/-- Art. 5(6): a refusal after nine months comes too late. -/
theorem reviewOutcome_late (hol : List Date) (receipt d : Date)
    (h : ¬ d ≤ refusalDeadline hol receipt) : reviewOutcome hol receipt (some d) = .accepted := by
  simp [reviewOutcome, h]

/-! ## Reporting (Art. 8, Art. 10 and Annex I) -/

/-- Art. 8 and Annex I: the reports due under Art. 10(2). -/
inductive Report where
  /-- Annex I, Table A: national emission inventories (mandatory pollutants). -/
  | inventoryA
  /-- Annex I, Table B: national emission inventories (optional pollutants). -/
  | inventoryB
  /-- Annex I, Table C: national gridded data. -/
  | gridded
  /-- Annex I, Table C: large point sources. -/
  | largePointSources
  /-- Annex I, Table C: projections. -/
  | projections
  /-- Annex I, Table D: informative inventory report. -/
  | informativeReport
  deriving DecidableEq, Repr

/-- Art. 10(2) and Annex I: the reporting date of a report in reporting year `x`, if it is due
    that year (from 2017; gridded data and large point sources every four years, projections
    every two years). -/
def reportingDate : Report → Nat → Option Date
  | .inventoryA, x => if 2017 ≤ x then some ⟨x, 2, 15⟩ else none
  | .inventoryB, x => if 2017 ≤ x then some ⟨x, 2, 15⟩ else none
  | .gridded, x => if 2017 ≤ x ∧ (x - 2017) % 4 = 0 then some ⟨x, 5, 1⟩ else none
  | .largePointSources, x => if 2017 ≤ x ∧ (x - 2017) % 4 = 0 then some ⟨x, 5, 1⟩ else none
  | .projections, x => if 2017 ≤ x ∧ (x - 2017) % 2 = 0 then some ⟨x, 3, 15⟩ else none
  | .informativeReport, x => if 2017 ≤ x then some ⟨x, 3, 15⟩ else none

/-- Annex I, Tables A to C: the last inventory year reported in reporting year `x` (X-2). -/
def lastInventoryYear (x : Nat) : Nat := x - 2

/-- Annex I, Tables A and B: the first year of the time series; 2000 for PM2,5, PM10, BC and TSP
    (`particulate`), 1990 otherwise. -/
def seriesStart (particulate : Bool) : Nat := if particulate then 2000 else 1990

/-- Annex I, Table C: the projection years, and those reported where available. -/
def projectionYears : List Nat := [2020, 2025, 2030]

/-- Annex I, Table C: projection years reported where available. -/
def projectionYearsIfAvailable : List Nat := [2040, 2050]

/-- Annex I, Table A footnote (9) and Table C footnote (1): resubmissions due to errors within
    four weeks (Regulation 1182/71), counted from the reporting date; none for Tables B and D. -/
def resubmissionDeadline (hol : List Date) (r : Report) (x : Nat) : Option Date :=
  match r with
  | .inventoryA | .gridded | .largePointSources =>
    (reportingDate r x).map (fun d => Reg1182_71.periodEndDate hol d (.weeks 4))
  | _ => none

/-- Annex I: in every reporting year the inventory of Table A comes before the informative
    inventory report of Table D. -/
theorem inventory_before_report (x : Nat) : (⟨x, 2, 15⟩ : Date) ≤ ⟨x, 3, 15⟩ := by
  show Date.toDays _ ≤ Date.toDays _
  simp only [Date.toDays, daysBeforeMonth]
  omega

/-- Annex I, Table C: the projections are due before the gridded data in the same year. -/
theorem projections_before_gridded (x : Nat) : (⟨x, 3, 15⟩ : Date) ≤ ⟨x, 5, 1⟩ := by
  show Date.toDays _ ≤ Date.toDays _
  have h3 : daysInMonth x 3 = 31 := by simp [daysInMonth]
  simp only [Date.toDays, daysBeforeMonth]
  omega

/-- Annex I, Table C: every year with gridded data is also a projection year. -/
theorem gridded_year_projection_year (x : Nat) (h : (reportingDate .gridded x).isSome = true) :
    (reportingDate .projections x).isSome = true := by
  simp only [reportingDate] at *
  by_cases hx : 2017 ≤ x ∧ (x - 2017) % 4 = 0
  · have hp : 2017 ≤ x ∧ (x - 2017) % 2 = 0 := ⟨hx.1, by omega⟩
    simp [hp]
  · simp [hx] at h

/-- Art. 10(1): first national air pollution control programmes by 1 April 2019. -/
def firstProgrammeDue : Date := ⟨2019, 4, 1⟩

/-- Art. 6(3): the next programme update is due at the latest four years after the last one. -/
def programmeUpdateDue (hol : List Date) (lastAdoption : Date) : Date :=
  Reg1182_71.periodEndDate hol lastAdoption (.years 4)

/-- Art. 6(4): where Art. 4 is not met or at risk according to the latest inventory or
    projections, measures are updated within 18 months of their submission. -/
def measuresUpdateDue (hol : List Date) (submission : Date) (nonComplianceOrRisk : Bool) :
    Option Date :=
  if nonComplianceOrRisk then some (Reg1182_71.periodEndDate hol submission (.months 18))
  else none

/-- Art. 10(1), second subparagraph: a programme updated under Art. 6(4) is sent to the
    Commission within two months. -/
def updatedProgrammeDue (hol : List Date) (update : Date) : Date :=
  Reg1182_71.periodEndDate hol update (.months 2)

/-- Art. 10(4)(a): monitoring sites and indicators, 1 July 2018 and every four years. -/
def monitoringSitesDue (k : Nat) : Date := ⟨2018 + 4 * k, 7, 1⟩

/-- Art. 10(4)(b): monitoring data, 1 July 2019 and every four years. -/
def monitoringDataDue (k : Nat) : Date := ⟨2019 + 4 * k, 7, 1⟩

/-- Art. 11(1): Commission progress reports, 1 April 2020 and every four years. -/
def commissionReportDue (k : Nat) : Date := ⟨2020 + 4 * k, 4, 1⟩

/-- Art. 13(1): the Commission reviews the Directive by 31 December 2025. -/
def reviewDeadline : Date := ⟨2025, 12, 31⟩

/-! ## Entry into force, transposition and repeal (Arts. 20 to 22) -/

/-- Art. 22: entry into force on 31 December 2016. -/
def entryIntoForce : Date := ⟨2016, 12, 31⟩

/-- Art. 20(1), first subparagraph: transposition by 1 July 2018. -/
def transpositionDeadline : Date := ⟨2018, 7, 1⟩

/-- Art. 20(1), second subparagraph: transposition of Art. 10(2) by 15 February 2017. -/
def reportingTranspositionDeadline : Date := ⟨2017, 2, 15⟩

/-- Art. 21(1), first subparagraph: Directive 2001/81/EC is repealed on 1 July 2018. -/
def repealOf2001_81 : Date := ⟨2018, 7, 1⟩

/-- Art. 21(1)(a) and (2): the last day of the ceilings of Directive 2001/81/EC and of the use of
    Art. 5(1) for them. -/
def oldCeilingsUntil : Date := ⟨2019, 12, 31⟩

/-- Art. 21(1)(b): Arts. 7 and 8 and Annex III of Directive 2001/81/EC are repealed on
    31 December 2016. -/
def oldReportingRepealed : Date := ⟨2016, 12, 31⟩

/-- Art. 21: which ceilings apply to the emissions of a year. -/
inductive CeilingRegime where
  /-- Art. 21(1)(a): Art. 4 and Annex I of Directive 2001/81/EC. -/
  | dir2001_81
  /-- Annex II, 2020 to 2029. -/
  | annexII2020
  /-- Annex II, from 2030. -/
  | annexII2030
  deriving DecidableEq, Repr

/-- Art. 4(1) and Art. 21(1)(a): the ceilings applicable to the emissions of a year. -/
def ceilingRegime (year : Nat) : CeilingRegime :=
  match columnFor year with
  | none => .dir2001_81
  | some .from2020 => .annexII2020
  | some .from2030 => .annexII2030

/-- Arts. 10, 20 and 22: the dates are in order: entry into force, transposition of Art. 10(2),
    transposition, first programmes. -/
theorem dates_in_order :
    entryIntoForce ≤ reportingTranspositionDeadline ∧
    reportingTranspositionDeadline ≤ transpositionDeadline ∧
    transpositionDeadline ≤ firstProgrammeDue ∧
    repealOf2001_81 = transpositionDeadline ∧
    firstProgrammeDue ≤ oldCeilingsUntil := by
  decide

/-- Art. 20(1) and Annex I: the first inventory under this Directive is due on the transposition
    date of Art. 10(2). -/
theorem first_inventory : reportingDate .inventoryA 2017 = some reportingTranspositionDeadline :=
  rfl

end EuLaw.Environment.EmissionCeilings
