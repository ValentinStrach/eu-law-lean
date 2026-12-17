import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 3916/90: crisis in the road haulage market

Source: Council Regulation (EEC) No 3916/90 of 21 December 1990 on measures to be taken in the
event of a crisis in the market in the carriage of goods by road, OJ L 375, 31.12.1990, p. 6,
ELI <http://data.europa.eu/eli/reg/1990/3916/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31990R3916>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (no consolidated CELEX exists: never amended).
* Art. 8 fixes the entry into force on 1 January 1991, a fixed date, twelve days after the
  Regulation was adopted on 21 December 1990.

## Provisions modelled

* Art. 1: scope, international carriage of goods by road on Union territory, between Member
  States and for hire or reward, as three conditions each proved necessary, with own-account
  carriage excluded.
* Art. 2: the crisis definition, a serious and potentially enduring excess of supply over
  demand threatening the financial stability and survival of a significant number of
  undertakings, unless forecasts show a substantial and lasting improvement. Each condition is
  proved necessary and an improving forecast is proved to exclude a crisis.
* Art. 3: data available or readily obtainable, the two grounds modelled as a disjunction.
* Art. 4(4): the Commission decision within 30 days of the request, as a period in days under
  Regulation 1182/71; measures of at most six months, renewable once, so at most twelve months,
  a third period proved impossible.
* Art. 4(6): the member State's 30-day referral and the Council's decision within 30 days,
  capped by the remaining validity of the measures, proved never longer than either.
* Art. 7: the report to Parliament and Council due by 31 December 1995, proved after the entry
  into force.
* Art. 8: entry into force on 1 January 1991, proved after the adoption date.

## Assumptions and readings

* Art. 4(4) "within 30 days of receipt of the request" is a period in days under Regulation
  1182/71: the day of the event does not count and the end is moved to the next working day
  (holidays are a parameter).
* Art. 4(6) gives the Council two limits at once, 30 days from the referral and the validity
  period of the measures; the model takes the tighter one, `min`.
* Art. 2 is modelled on the four facts the text names; whether a forecast is an improvement is
  an input, as are the market data of Art. 3.
* Not modelled, and named in the articles JSON: Arts. 5 and 6 (Advisory Committee and its
  procedure, whose opinion time limit the chairman sets).
-/

namespace EuLaw.Transport.RoadHaulageCrisis

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- A carriage of goods by road, with the three facts of Art. 1. -/
structure Carriage where
  /-- It takes place on Union territory. -/
  onUnionTerritory : Bool
  /-- It runs between Member States. -/
  betweenMemberStates : Bool
  /-- It is for hire or reward. -/
  forHireOrReward : Bool
  deriving DecidableEq, Repr

/-- Art. 1: all three conditions are needed. -/
def inScope (c : Carriage) : Bool :=
  c.onUnionTerritory && c.betweenMemberStates && c.forHireOrReward

/-- Own-account carriage is outside the Regulation, whatever the route. -/
theorem own_account_out_of_scope (t b : Bool) : inScope ⟨t, b, false⟩ = false := by
  cases t <;> cases b <;> rfl

/-- The three conditions are exactly equivalent to being in scope. -/
theorem inScope_iff (c : Carriage) : inScope c = true ↔
    c.onUnionTerritory = true ∧ c.betweenMemberStates = true ∧ c.forHireOrReward = true := by
  cases c with
  | mk t b h => cases t <;> cases b <;> cases h <;> simp [inScope]

/-! ## Art. 2: the crisis definition -/

/-- Art. 2: a crisis is a serious and potentially enduring excess of supply over demand
    threatening a significant number of undertakings, with no substantial and lasting
    improvement in prospect. Each argument is one fact of the text. -/
def isCrisis (excessSupply seriousAndEnduring : Bool) (threatensUndertakings : Bool)
    (improvementForecast : Bool) : Bool :=
  excessSupply && seriousAndEnduring && threatensUndertakings && !improvementForecast

/-- Without an excess of supply over demand there is no crisis. -/
theorem no_crisis_without_excess (a b c : Bool) : isCrisis false a b c = false := rfl

/-- A substantial and lasting improvement in prospect excludes a crisis. -/
theorem no_crisis_with_improvement (a b c : Bool) : isCrisis a b c true = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- A crisis needs all four facts: excess, enduring seriousness, the threat, and no
    improvement in prospect. -/
theorem isCrisis_iff (a b c d : Bool) : isCrisis a b c d = true ↔
    a = true ∧ b = true ∧ c = true ∧ d = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [isCrisis]

/-! ## Art. 3: data -/

/-- Art. 3: the data are those available or readily obtainable. -/
def dataObtainable (available readilyObtained : Bool) : Bool :=
  available || readilyObtained

/-- Neither available nor readily obtainable: nothing to communicate. -/
theorem no_data_when_neither : dataObtainable false false = false := rfl

/-- Available alone suffices. -/
theorem available_suffices : dataObtainable true false = true := rfl

/-- Readily obtainable alone suffices. -/
theorem obtainable_suffices : dataObtainable false true = true := rfl

/-! ## Art. 4(4): decision and duration of measures -/

/-- Art. 4(4): the Commission decides within 30 days of the request (a period in days under
    Regulation 1182/71, the end moved to a working day; holidays are a parameter). -/
def decisionDeadline (hol : List Date) (request : Date) : Nat :=
  Reg1182_71.periodEnd hol request (.days 30)

/-- The deadline never falls before thirty days after the request. -/
theorem thirty_days_le_decisionDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ decisionDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-- Art. 3(4) of Regulation 1182/71: the deadline is a working day. -/
theorem decisionDeadline_isWorking (hol : List Date) (d : Date) :
    Reg1182_71.isWorkingDay hol (decisionDeadline hol d) = true :=
  Reg1182_71.periodEnd_isWorking hol d (.days 30)

/-- Art. 4(4): initial duration of the measures, in months. -/
def measuresMonths : Nat := 6

/-- Art. 4(4): renewable once with the same period of validity. -/
def maxMeasuresMonths : Nat := 2 * measuresMonths

/-- Six months, renewed once: twelve months at most. -/
theorem maxMeasuresMonths_eq : maxMeasuresMonths = 12 := rfl

/-- A third period would exceed the maximum (no second renewal). -/
theorem third_period_impossible : maxMeasuresMonths < 3 * measuresMonths := by decide

/-! ## Art. 4(6): referral to the Council -/

/-- Art. 4(6): a Member State may refer a Commission decision within 30 days of its
    notification. -/
def referralDays : Nat := 30

/-- Art. 4(6): the Council decides within 30 days of the referral, and no later than the
    remaining validity of the measures. `remainingValidityDays` is that remaining period. -/
def councilDecisionDays (remainingValidityDays : Nat) : Nat :=
  min referralDays remainingValidityDays

/-- With a full month of validity left, the Council has its 30 days. -/
theorem councilDecision_full : councilDecisionDays 30 = 30 := rfl

/-- With ten days of validity left, only those ten remain. -/
theorem councilDecision_capped : councilDecisionDays 10 = 10 := rfl

/-- The Council never has more than 30 days. -/
theorem councilDecision_le_thirty (r : Nat) : councilDecisionDays r ≤ 30 :=
  Nat.min_le_left _ _

/-- The Council never has more time than the measures remain in force. -/
theorem councilDecision_le_validity (r : Nat) : councilDecisionDays r ≤ r :=
  Nat.min_le_right _ _

/-! ## Arts. 7 and 8: report and entry into force -/

/-- Art. 8: entry into force on 1 January 1991. -/
def entryDate : Date := ⟨1991, 1, 1⟩

/-- The Regulation was adopted on 21 December 1990. -/
def adoptionDate : Date := ⟨1990, 12, 21⟩

theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-- Art. 7: the report on the application is due by 31 December 1995. -/
def reportBy : Date := ⟨1995, 12, 31⟩

/-- The report falls due after the entry into force, so after the Regulation applies. -/
theorem entry_before_report : entryDate < reportBy := by decide

/-! ## Art. 5: the Advisory Committee -/

/-- Art. 5: the four tasks of the Advisory Committee. -/
inductive CommitteeTask where
  | followMarket | adviseDataCollection | adviseMemberStateRequest | adviseCrisisMeasures
  deriving DecidableEq, Repr

def committeeTasks : List CommitteeTask :=
  [.followMarket, .adviseDataCollection, .adviseMemberStateRequest, .adviseCrisisMeasures]

theorem committeeTasks_count : committeeTasks.length = 4 := rfl

/-- Art. 5: data collection and Member State requests are advised on only at the Commission's
    request; market follow-up and crisis measures always. -/
def needsCommissionRequest : CommitteeTask → Bool
  | .adviseDataCollection | .adviseMemberStateRequest => true
  | _ => false

theorem crisis_without_request : needsCommissionRequest .adviseCrisisMeasures = false := rfl

/-! ## Art. 6: the advisory procedure -/

/-- Art. 6: the Commission takes the utmost account of the opinion and informs the Committee
    how it did so; the opinion does not bind it. -/
structure AdvisoryOutcome where
  opinionRecorded : Bool
  commissionInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 6: a regular procedure records the opinion in the minutes and informs the Committee. -/
def regular (o : AdvisoryOutcome) : Bool := o.opinionRecorded && o.commissionInformed

theorem both_needed : regular ⟨true, false⟩ = false := rfl

/-- Art. 6: each Member State may have its own position recorded in addition. -/
def recordedPositions (opinion : Nat) (memberStatesAsking : Nat) : Nat := opinion + memberStatesAsking

theorem one_plus_two : recordedPositions 1 2 = 3 := rfl

end EuLaw.Transport.RoadHaulageCrisis
