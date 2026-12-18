import EuLawLean.Time.Calendar

/-!
# Fishing opportunities in the Black Sea for 2008:
Council Regulation (EC) No 1579/2007

Source: Council Regulation (EC) No 1579/2007 of 18 December 2007 fixing the fishing
opportunities and the conditions relating thereto for certain fish stocks and groups of
fish stocks applicable in the Black Sea for 2008, OJ L 344, 28.12.2007, p. 1, ELI
<http://data.europa.eu/eli/reg/2007/1579/oj>, consolidated version of 17 December 2008
(`02007R1579-20081217`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the opportunities for 2008 in the Black Sea.
* Art. 2: applies to Community vessels in the Black Sea, except purely scientific
  investigations authorised and notified in advance.
* Art. 3: the definitions (GFCM, Black Sea, TAC, quota).
* Art. 4: the catch limits, their allocation among Member States and the additional
  conditions of Article 2 of Regulation 847/96 are those of Annex I.
* Art. 5: the allocation is without prejudice to four listed possibilities.
* Art. 6: retention and landing only with a non-exhausted quota, all landings counting.
* Annex I: Turbot (Psetta maxima) with 50 t for Bulgaria and 50 t for Romania, EC 100, and
  Sprat (Sprattus sprattus) with EC 15 000.
* Annex II: no turbot fishing from 15 April to 15 June; a minimum mesh of 200 mm, with
  180 mm transitional where the previous mesh was below 200 mm; a minimum landing size of
  45 cm.
* Art. 7: the transitional technical measures are those of Annex II.
* Art. 8: the data sent on landings use the stock codes of Annex I.

Assumptions: quotas in tonnes live weight. Not modelled: the Table 2 data requirements of the
Annex, which keep the act partial.
-/

namespace EuLaw.Fisheries.BlackSeaOpportunities2008

open EuLaw.Time

/-!
## Scope (Art. 2)
-/

/-- The Regulation does not apply to purely scientific fishing operations. -/
def inScope (scientificOnly : Bool) : Bool :=
  !scientificOnly

/-- Ordinary fishing is in scope. -/
theorem ordinary_in : inScope false = true := rfl

/-- Purely scientific operations are out. -/
theorem scientific_out : inScope true = false := rfl

/-!
## Allocations (Annex I)
-/

/-- The Bulgarian turbot allocation, 50 tonnes. -/
def bulgariaTurbotT : Nat := 50

/-- The Romanian one, 50 tonnes. -/
def romaniaTurbotT : Nat := 50

/-- The EC turbot figure, 100 tonnes.
    -/
def ecTurbotT : Nat := 100

/-- The EC catch limit is the sum of the two national allocations (Art. 4). -/
def ecLimit (bulgaria romania : Nat) : Nat :=
  bulgaria + romania

/-- For turbot, 50 and 50 give 100. -/
theorem limit_100 : ecLimit 50 50 = 100 := rfl

/-- The two national allocations make the EC figure.
    -/
theorem turbot_sum : bulgariaTurbotT + romaniaTurbotT = ecTurbotT := by decide

/-- The sprat allocation, 15 000 tonnes.
    -/
def spratT : Nat := 15000

/-- Sprat is far larger than turbot.
    -/
theorem sprat_larger : ecTurbotT < spratT := by decide

/-- The sprat may be fished only by Bulgarian or Romanian vessels.
    -/
def spratVesselAllowed (bulgarianOrRomanian : Bool) : Bool :=
  bulgarianOrRomanian

/-- A Bulgarian or Romanian vessel may. -/
theorem sprat_allowed : spratVesselAllowed true = true := rfl

/-- Another vessel may not. -/
theorem sprat_not_allowed : spratVesselAllowed false = false := rfl

/-- The four allocation exceptions of Art. 5.
    -/
def allocationExceptions : List String :=
  ["exchanges", "reallocations", "additional landings", "deductions"]

/-- Four of them. -/
theorem exceptions_count : allocationExceptions.length = 4 := rfl

/-- They are distinct. -/
theorem exceptions_distinct : allocationExceptions.eraseDups.length = 4 := by decide

/-!
## Retention and landing (Art. 6)
-/

/-- The two conditions for retaining or landing: a quota exists for the Member State and it
    is not exhausted.
    -/
def mayRetain (hasQuota notExhausted : Bool) : Bool :=
  hasQuota && notExhausted

/-- With both.
    -/
theorem may_retain : mayRetain true true = true := rfl

/-- Without a quota, no. -/
theorem no_quota (b : Bool) : mayRetain false b = false := rfl

/-- With an exhausted quota, no. -/
theorem exhausted (a : Bool) : mayRetain a false = false := by
  cases a <;> rfl

/-!
## Technical measures (Annex II)
-/

/-- The turbot closure starts on 15 April.
    -/
def closureStart : Date := ⟨2008, 4, 15⟩

/-- And ends on 15 June.
    -/
def closureEnd : Date := ⟨2008, 6, 15⟩

/-- The window is ordered. -/
theorem closure_ordered : closureStart.toDays < closureEnd.toDays := by decide

/-- It lasts 62 days in 2008 (inclusive).
    -/
theorem closure_days : closureEnd.toDays - closureStart.toDays + 1 = 62 := by decide

/-- The standard minimum mesh, 200 mm.
    -/
def standardMeshMm : Nat := 200

/-- The transitional one, 180 mm.
    -/
def transitionalMeshMm : Nat := 180

/-- The transitional mesh is smaller.
    -/
theorem transitional_smaller : transitionalMeshMm < standardMeshMm := by decide

/-- The transitional mesh applies only where the previous mesh was below 200 mm.
    -/
def transitionalAllowed (previousMeshMm : Nat) : Bool :=
  previousMeshMm < standardMeshMm

/-- At 199 mm, yes. -/
theorem allowed_199 : transitionalAllowed 199 = true := by decide

/-- At 200 mm, no.
    -/
theorem not_allowed_200 : transitionalAllowed 200 = false := by decide

/-- The minimum landing size of turbot, 45 cm.
    -/
def minLandingCm : Nat := 45

/-- The 200 mm mesh is 20 cm.
    -/
theorem mesh_cm : standardMeshMm / 10 = 20 := by decide

/-- The landing size is above that mesh figure.
    -/
theorem landing_above_mesh : 20 < minLandingCm := by decide

/-- The three transitional technical measures of Annex II (Art. 7): closure, mesh,
    landing size. -/
def transitionalMeasures : List String :=
  ["turbot closure", "mesh size", "landing size"]

/-- Three measures. -/
theorem measures_count : transitionalMeasures.length = 3 := rfl

/-- The data transmission uses the stock codes of Annex I (Art. 8). -/
def usesStockCodes (codesProvided : Bool) : Bool :=
  codesProvided

/-- With codes. -/
theorem codes_yes : usesStockCodes true = true := rfl

/-- Without, no transmission.
    -/
theorem codes_no : usesStockCodes false = false := rfl

/-!
## Entry into force (Art. 9)
-/

/-- The application date, 1 January 2008.
    -/
def appliesFrom : Date := ⟨2008, 1, 1⟩

/-- The closure window falls within the year of application.
    -/
theorem closure_within_year :
    appliesFrom.toDays < closureStart.toDays ∧
      closureEnd.toDays < (⟨2009, 1, 1⟩ : Date).toDays := by decide

end EuLaw.Fisheries.BlackSeaOpportunities2008
