/-!
# Directive 2014/24/EU: contracts between entities in the public sector (Art. 12)

Source: consolidated text 02014L0024-20260101 (CELLAR, 10 December 2026), unamended.

* Art. 12(1) (vertical in-house, *Teckal* C-107/98, EU:C:1999:562): (a) control similar to that
  over its own departments (decisive influence over strategic objectives and significant
  decisions, possibly through another controlled person), (b) more than 80 % of the activities
  of the controlled person carried out for the controlling authority or other persons it
  controls, (c) no direct private capital participation, except non-controlling and
  non-blocking forms required by national legislation (*Stadt Halle*, C-26/03, EU:C:2005:5).
* Art. 12(2): reverse in-house (controlled to controller) and sister in-house (between two
  persons controlled by the same authority), with no direct private capital in the awardee.
* Art. 12(3): joint control by several authorities (*Econord*, C-182/11 and C-183/11,
  EU:C:2012:758): all represented in the decision-making bodies, jointly exerting decisive
  influence, no interests contrary to theirs; 80 % test computed on tasks for all controllers.
* Art. 12(4) (horizontal cooperation, *Commission v Germany* C-480/06, EU:C:2009:357): a
  contract exclusively between contracting authorities implementing a cooperation for common
  public-service objectives, governed solely by public-interest considerations, with less than
  20 % of the activities concerned performed on the open market. *Remondis*, C-51/15
  (EU:C:2016:985): a transfer of competences is not a public contract. *Irgita*, C-285/18
  (EU:C:2019:829): Member States may restrict in-house awards.
* Art. 12(5): the percentages are computed on the average total turnover (or an alternative
  activity-based measure such as costs) of the three years preceding the award; for a new
  entity, business projections suffice.

Arithmetic: activity is given per year as (for the controllers, total); averaging over three
years has the same denominator 3 on both sides, so the tests compare sums exactly:
`100 * Σ entrusted > 80 * Σ total` ("more than 80 %": exactly 80 % fails) and
`100 * Σ market < 20 * Σ total` ("less than 20 %": exactly 20 % fails).

Assumptions: control, the joint-control conditions, private capital and the cooperation
conditions are findings, given as inputs. Note that Art. 12(1)(b) requires more than 80 %
for the controller while Art. 12(4)(c) allows less than 20 % on the market: the two are
not complementary at exactly 80 %/20 %.
-/

namespace EuLaw.Procurement.InHouse

/-- Activity of one year: turnover (or costs) for the controlling authorities, and in total. -/
structure YearActivity where
  forControllers : Nat
  total : Nat
  deriving Repr

def sumFor (ys : List YearActivity) : Nat := ys.foldr (fun y acc => y.forControllers + acc) 0
def sumTotal (ys : List YearActivity) : Nat := ys.foldr (fun y acc => y.total + acc) 0

/-- Art. 12(1)(b), 12(3)(b) with 12(5): more than 80 % of the activities, on the three-year
    average (or on projections, given as the list). -/
def activityTest (ys : List YearActivity) : Bool :=
  decide (80 * sumTotal ys < 100 * sumFor ys)

/-- The kind of control (Art. 12(1)(a), 12(3)(a)). -/
inductive Control where
  | none
  /-- Control similar to that over its own departments, by one authority (possibly
      indirectly). -/
  | sole
  /-- Joint control: the three conditions (i) to (iii) of Art. 12(3) second subparagraph. -/
  | joint (represented decisiveInfluence noContraryInterest : Bool)
  deriving Repr

/-- Private capital participation in the controlled person. -/
inductive PrivateCapital where
  | none
  /-- Non-controlling, non-blocking, required by national legislation, no decisive
      influence. -/
  | requiredByLaw
  | other
  deriving DecidableEq, Repr

def Control.effective : Control → Bool
  | .none => false
  | .sole => true
  | .joint r d n => r && d && n

/-- Art. 12(1) and (3): the award falls outside the Directive. -/
def inHouse (c : Control) (ys : List YearActivity) (pc : PrivateCapital) : Bool :=
  c.effective && activityTest ys && pc != .other

/-- Art. 12(4): horizontal cooperation, `market` being the yearly activities on the open
    market. -/
def cooperation (commonObjectives publicInterestOnly : Bool) (market total : List Nat) : Bool :=
  commonObjectives && publicInterestOnly &&
  decide (100 * market.foldr (· + ·) 0 < 20 * total.foldr (· + ·) 0)

/-! ## Theorems -/

/-- Exactly 80 % is not enough ("more than 80 %"). -/
theorem exactly_80_fails (t : Nat) :
    activityTest [⟨80 * t, 100 * t⟩] = false := by
  simp only [activityTest, sumFor, sumTotal, List.foldr]
  exact decide_eq_false (by omega)

/-- Without control there is never an in-house award, whatever the activity. -/
theorem no_control (ys : List YearActivity) (pc : PrivateCapital) :
    inHouse .none ys pc = false := by
  simp [inHouse, Control.effective]

/-- Private capital beyond the legally required non-controlling forms always excludes the
    in-house exception (*Stadt Halle*). -/
theorem private_capital_excludes (c : Control) (ys : List YearActivity) :
    inHouse c ys .other = false := by
  simp [inHouse]

/-- Joint control fails if one participating authority is not represented. -/
theorem joint_needs_representation (d n : Bool) (ys : List YearActivity) (pc : PrivateCapital) :
    inHouse (.joint false d n) ys pc = false := by
  simp [inHouse, Control.effective]

/-- More work for the controllers never breaks the 80 % test, if the total grows by the same
    amount. -/
theorem activity_mono (ys : List YearActivity) (x : Nat) (h : activityTest ys = true) :
    activityTest (⟨x, x⟩ :: ys) = true := by
  simp only [activityTest, sumFor, sumTotal, List.foldr] at *
  have := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-! ## Tests -/

-- A municipal waste company: 2023-2025 turnover for the city 9.0m, 8.5m, 8.8m out of 10.0m,
-- 10.5m, 10.4m: 26.3 / 30.9 = 85.1 %.
def wasteCo : List YearActivity := [⟨9000000, 10000000⟩, ⟨8500000, 10500000⟩, ⟨8800000, 10400000⟩]
#guard activityTest wasteCo
#guard inHouse .sole wasteCo .none
-- With a private minority shareholder (not required by law): outside the exception.
#guard !inHouse .sole wasteCo .other
-- A company working 79 % for its controllers fails.
#guard !activityTest [⟨790, 1000⟩, ⟨790, 1000⟩, ⟨790, 1000⟩]
-- Joint control by twelve municipalities, all represented in the board.
#guard inHouse (.joint true true true) wasteCo .requiredByLaw
-- Two hospitals sharing a laboratory, 15 % of its activity on the open market: cooperation.
#guard cooperation true true [150, 150, 150] [1000, 1000, 1000]
#guard !cooperation true true [200, 200, 200] [1000, 1000, 1000]

end EuLaw.Procurement.InHouse
