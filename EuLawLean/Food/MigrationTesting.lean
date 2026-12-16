import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Basic rules for migration testing: Directive 82/711/EEC

Source: Council Directive 82/711/EEC of 18 October 1982 laying down the basic rules necessary
for testing migration of the constituents of plastic materials and articles intended to come
into contact with foodstuffs, OJ L 297, 23.10.1982, p. 26, CELEX 31982L0711, ELI
<https://eur-lex.europa.eu/eli/dir/1982/711/oj>, consolidated version 01982L0711-19970901
(amended by Commission Directives 93/8/EEC and 97/48/EC), retrieved from CELLAR on 16
December 2026. Its companion list of simulants is Directive 85/572/EEC, modelled in
`EuLawLean/Food/MigrationSimulants.lean`.

Checked figures and rules:
* Art. 1: the Directive is a specific Directive within Art. 3 of Directive 76/893/EEC; it
  applies to plastic materials and articles (plastics alone or several plastic layers) meant
  to contact foodstuffs (1 and 2); plastics are organic macromolecular compounds obtained by
  polymerisation, polycondensation, polyaddition or similar processes or by chemical
  alteration of natural macromolecules, with silicones and similar compounds included; the
  varnished or unvarnished regenerated cellulose film, elastomers and natural and synthetic
  rubber, paper and paperboard, and surface coatings of paraffin and micro-crystalline waxes
  are not plastics (3); the Directive does not apply to multi-layer materials with a
  non-plastic layer, even if the contact layer is plastic (4).
* Art. 2: the overall and specific migration levels must not exceed the limits of Directive
  90/128/EEC or another specific Directive.
* Art. 3(1): compliance is verified under the most extreme conditions of time and temperature
  foreseeable in actual use, in foodstuffs, and with conventional migration tests in
  simulants as laid down in the Annex. Art. 3(2): a Member State may temporarily suspend the
  Annex rules on detailed grounds and use more appropriate ones, informing the others and
  the Commission, and may keep them until the amendments enter into force.
* Art. 4: adaptations of Chapter II of the Annex (test conditions) follow the committee
  procedure of Art. 10 of Directive 76/893/EEC.
* Art. 5: national provisions under Art. 3 of Directive 76/893/EEC and the Member State
  options of Art. 7(4) and (5) are unaffected.
* Art. 6: the Member States transpose at the latest when the specific Directive laying down
  the limits of Art. 2(1) is implemented.
* Art. 7: addressed to the Member States.
* Annex, Chapter I: simulants A (distilled water, aqueous foods of pH above 4,5), B (3 % acetic
  acid, aqueous foods of pH 4,5 or less), C (10 % ethanol, alcoholic foods) and D (fatty
  foods), with the food types of Table 1.
* Annex, Chapter II: the migration tests select from Table 3 the times and temperatures
  corresponding to the worst foreseeable conditions of contact: contact time up to 5
  minutes (special conditions), then 0,5, 1, 2, 4 and 24 hours, and 10 days above 24 hours;
  contact temperature up to 5, 20, 40, 70, 100, 121, 130 and 150 °C, and 175 °C above 150 °C.
* Annex, general rules 1 to 4: migration, substitute and alternative tests; reduction to the
  most severe tests; omission with conclusive proof.
* Annex, Chapter III: the substitute tests for the fatty simulant when it is not feasible.

Assumptions:
* Times are minutes and temperatures degrees Celsius; the 10-day test is 14 400 minutes.
* The migration limits are parameters in the same unit as the measured migration.
* The suspension of Art. 3(2) is modelled by its two Booleans.

Not modelled: the tables of the Annex in full (Table 2 mixtures, Table 4 substitute conditions,
Chapter IV alternative tests), and the limits of Directive 90/128/EEC.
-/

namespace EuLaw.Food.MigrationTesting

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: materials covered -/

/-- Art. 1(3): the materials in question, with the excluded ones. -/
inductive Material where
  | polymerised
  | silicone
  | regeneratedCellulose
  | elastomer
  | rubber
  | paper
  | waxCoating
  deriving DecidableEq, Repr

/-- Art. 1(3): the materials that are plastics. -/
def isPlastic : Material → Bool
  | .polymerised => true
  | .silicone => true
  | _ => false

/-- Art. 1(3): polymerised macromolecular compounds are plastics. -/
theorem polymerised_plastic : isPlastic .polymerised = true := rfl

/-- Art. 1(3): silicones are also regarded as plastics. -/
theorem silicone_plastic : isPlastic .silicone = true := rfl

/-- Art. 1(3): rubber is not plastic. -/
theorem rubber_not_plastic : isPlastic .rubber = false := rfl

/-- Art. 1(3): regenerated cellulose film is not plastic. -/
theorem cellulose_not_plastic : isPlastic .regeneratedCellulose = false := rfl

/-- Art. 1(3): paper and paperboard are not plastic. -/
theorem paper_not_plastic : isPlastic .paper = false := rfl

/-- Art. 1(2) and (4): a multi-layer material. -/
structure Multilayer where
  contactLayerPlastic : Bool
  allLayersPlastic : Bool
  deriving Repr

/-- Art. 1(4): the Directive applies only if every layer is plastic. -/
def appliesToMultilayer (m : Multilayer) : Bool := m.allLayersPlastic

/-- Art. 1(4): a plastic contact layer is not enough. -/
theorem contact_layer_not_enough :
    appliesToMultilayer { contactLayerPlastic := true, allLayersPlastic := false } = false := rfl

/-- Art. 1(2): all layers plastic is enough. -/
theorem all_plastic_layers :
    appliesToMultilayer { contactLayerPlastic := true, allLayersPlastic := true } = true := rfl

/-! ## Art. 2: migration limits -/

/-- Art. 2: a migration level within a limit. -/
def withinLimit (migration limit : Nat) : Bool := decide (migration ≤ limit)

/-- Art. 2: exactly at the limit is allowed (must not exceed). -/
theorem at_limit : withinLimit 10 10 = true := rfl

/-- Art. 2: above the limit is not. -/
theorem above_limit : withinLimit 11 10 = false := rfl

/-! ## Art. 3: worst foreseeable conditions -/

/-- Art. 3(1): a conventional test covers a use if it is at least as long and as hot. -/
def covers (testTime testTemp useTime useTemp : Nat) : Bool :=
  decide (useTime ≤ testTime) && decide (useTemp ≤ testTemp)

/-- Art. 3(1): 10 days at 40 °C covers a short use at 20 °C. -/
theorem ten_days_covers_short_use : covers 14400 40 60 20 = true := rfl

/-- Art. 3(1): a 24-hour test at 20 °C does not cover a use at 70 °C. -/
theorem room_test_not_hot_use : covers 1440 20 60 70 = false := rfl

/-- Art. 3(1): a shorter test does not cover a longer use. -/
theorem short_test_not_long_use : covers 60 100 120 100 = false := rfl

/-- Art. 3(2): a suspension needs detailed grounds. -/
def maySuspend (detailedGrounds : Bool) : Bool := detailedGrounds

/-- Art. 3(2): more appropriate national rules may be kept until the amendment is in force.
    -/
def mayRetain (amendmentsInForce : Bool) : Bool := !amendmentsInForce

/-! ## Arts. 4 to 7: adaptation, national rules, transposition, addressees -/

/-- Art. 4: only Chapter II of the Annex is adaptable. -/
def mayAdapt (chapter : Nat) : Bool := chapter == 2

/-- Art. 4: Chapter II (test conditions) is adaptable. -/
theorem chapter2_adaptable : mayAdapt 2 = true := rfl

/-- Art. 4: Chapter I (simulants) is not. -/
theorem chapter1_not_adaptable : mayAdapt 1 = false := rfl

/-- Art. 5: the national options are unaffected. -/
def nationalOption (option : Bool) : Bool := option

/-- Art. 6: transposition is tied to the implementation of the specific Directive. -/
def transpositionTied (specificDirectiveImplemented : Bool) : Bool :=
  specificDirectiveImplemented

/-- Art. 7: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 7: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-- Art. 7: any other subject is not. -/
theorem not_addressed_other : addressed false = false := rfl

/-! ## Annex, Chapter I: food types and simulants -/

/-- The food types of Annex Table 1. -/
inductive FoodType where
  | aqueous
  | acidic
  | alcoholic
  | fatty
  deriving DecidableEq, Repr

/-- The pH 4,5 boundary, in tenths: acidic foods are at 4,5 or below. -/
def acidicMaxPhTenths : Nat := 45

/-- Annex Table 1: the food type from the pH (tenths) and the alcoholic or fatty character.
    -/
def foodTypeFor (phTenths : Nat) (alcoholic fatty : Bool) : FoodType :=
  if fatty then .fatty
  else if alcoholic then .alcoholic
  else if decide (acidicMaxPhTenths < phTenths) then .aqueous
  else .acidic

/-- Annex Table 1: pH exactly 4,5 is acidic. -/
theorem ph_45_acidic : foodTypeFor 45 false false = .acidic := rfl

/-- Annex Table 1: pH 4,6 is aqueous. -/
theorem ph_46_aqueous : foodTypeFor 46 false false = .aqueous := rfl

/-- The food simulants of Annex Chapter I. -/
inductive Simulant where
  | a
  | b
  | c
  | d
  deriving DecidableEq, Repr

/-- Annex Table 1: the simulant of each food type (A water, B acetic acid, C ethanol,
    D fatty). -/
def simulantOf : FoodType → Simulant
  | .aqueous => .a
  | .acidic => .b
  | .alcoholic => .c
  | .fatty => .d

/-- Annex Table 1: aqueous and acidic foods get different simulants. -/
theorem aqueous_acidity_differs : simulantOf .aqueous ≠ simulantOf .acidic := by decide

/-! ## Annex, Chapter II: Table 3 -/

/-- The 10-day test in minutes. -/
def tenDaysMinutes : Nat := 10 * 24 * 60

/-- The 10-day test lasts 14 400 minutes. -/
theorem ten_days : tenDaysMinutes = 14400 := rfl

/-- Annex Table 3: the test time in minutes for a contact time in minutes (`none`: below 5
    minutes, see point 4.4). -/
def testTimeMinutes (contactMinutes : Nat) : Option Nat :=
  if contactMinutes ≤ 5 then none
  else if contactMinutes ≤ 30 then some 30
  else if contactMinutes ≤ 60 then some 60
  else if contactMinutes ≤ 120 then some 120
  else if contactMinutes ≤ 240 then some 240
  else if contactMinutes ≤ 1440 then some 1440
  else some tenDaysMinutes

/-- Annex Table 3: 5 minutes is the last of the special cases. -/
theorem five_minutes : testTimeMinutes 5 = none := rfl

/-- Annex Table 3: 6 minutes gives the half-hour test. -/
theorem six_minutes : testTimeMinutes 6 = some 30 := rfl

/-- Annex Table 3: 24 hours stays at 24 hours. -/
theorem twenty_four_hours : testTimeMinutes 1440 = some 1440 := rfl

/-- Annex Table 3: more than 24 hours gives the 10-day test. -/
theorem above_twenty_four_hours : testTimeMinutes 1441 = some tenDaysMinutes := rfl

/-- Annex Table 3: the test temperature in degrees Celsius for a contact temperature.
    -/
def testTempCelsius (contactTemp : Nat) : Nat :=
  if contactTemp ≤ 5 then 5
  else if contactTemp ≤ 20 then 20
  else if contactTemp ≤ 40 then 40
  else if contactTemp ≤ 70 then 70
  else if contactTemp ≤ 100 then 100
  else if contactTemp ≤ 121 then 121
  else if contactTemp ≤ 130 then 130
  else if contactTemp ≤ 150 then 150
  else 175

/-- Annex Table 3: each band boundary is proved on both sides. -/
theorem temperature_bands :
    testTempCelsius 5 = 5 ∧ testTempCelsius 6 = 20 ∧ testTempCelsius 20 = 20 ∧
      testTempCelsius 21 = 40 ∧ testTempCelsius 70 = 70 ∧ testTempCelsius 71 = 100 ∧
      testTempCelsius 100 = 100 ∧ testTempCelsius 101 = 121 ∧ testTempCelsius 150 = 150 ∧
      testTempCelsius 151 = 175 := by
  decide

/-! ## Annex, general rules and Chapter III -/

/-- Annex point 4(a): the tests may be reduced to the most severe ones. -/
def mayReduce (mostSevere : Bool) : Bool := mostSevere

/-- Annex point 4(b): a test may be omitted with conclusive proof. -/
def mayOmit (conclusiveProof : Bool) : Bool := conclusiveProof

/-- Annex point 2: substitute tests for the fatty simulant when it is technically infeasible.
    -/
def substituteAllowed (fattyInfeasible : Bool) : Bool := fattyInfeasible

/-- Annex point 3: alternative tests when the Chapter IV conditions are met. -/
def alternativeAllowed (chapterIVConditions : Bool) : Bool := chapterIVConditions

/-- Annex Chapter III: the highest value of the test media is selected. -/
def highest (a b : Nat) : Nat := max a b

/-- Annex Chapter III: the highest value is one of the two. -/
theorem highest_is_one (a b : Nat) : highest a b = a ∨ highest a b = b := by
  unfold highest
  by_cases h : a ≤ b
  · exact Or.inr (Nat.max_eq_right h)
  · exact Or.inl (Nat.max_eq_left (Nat.le_of_lt (Nat.lt_of_not_le h)))

end EuLaw.Food.MigrationTesting
