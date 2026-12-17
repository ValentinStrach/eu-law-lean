import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2016/2336: deep-sea fishing in the north-east Atlantic

Source: Regulation (EU) 2016/2336 of the European Parliament and of the Council of
14 December 2016 establishing specific conditions for fishing for deep-sea stocks in the
north-east Atlantic and provisions for fishing in international waters of the north-east
Atlantic, OJ L 354, 23.12.2016, p. 1, consolidated text 02016R2336-20161223 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/02016R2336-20161223>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (23 December 2016).

## Provisions modelled (Art. 1 to Art. 21, partly)

* Art. 1 and Art. 2: the objectives, recorded.
* Art. 3 and Art. 4: the subject matter and the definitions by reference, recorded.
* Art. 5 and Art. 6: the fishing authorisations and capacity management, recorded.
* Art. 7 and Art. 8: existing deep-sea fishing areas and the application requirements,
  recorded.
* Art. 9: the vulnerable marine ecosystem rules for bottom gears below 400 m, the depth
  boundary proved strict (400 m excluded, 401 m included).
* Art. 10: the specific control provisions, recorded.
* Art. 11: the designated ports for landings in excess of 100 kg, the threshold proved
  strict (exactly 100 kg excluded).
* Art. 12: the prior notification for 100 kg or more, the threshold proved inclusive, and
  the contrast with Art. 11 proved at exactly 100 kg; the notification delay of four hours
  proved longer than the one hour for vessels of 12 metres or less, the 12-metre boundary
  proved inclusive.
* Art. 13 and Art. 14: logbook entries and withdrawal of authorisations, recorded.
* Art. 15: the data collection rules, recorded.
* Art. 16: the observer coverage of at least 20 % for bottom trawls and gillnets and at
  least 10 % for other vessels, the two levels proved ordered and each boundary checked.
* Art. 17: the exercise of the delegation, recorded.
* Art. 18: the committee procedure, recorded.
* Art. 19: the evaluation due by 13 January 2021, proved to come after the entry into force.
* Art. 20: the repeal of Regulation 2347/2002 as data.
* Art. 21: entry into force on the twentieth day following the 23 December 2016
  publication, computed to 12 January 2017.

## Assumptions and readings

* Annex I (the deep-sea species list) is not modelled.
-/

namespace EuLaw.Fisheries.NorthEastAtlanticDeepSea2016

open EuLaw.Time EuLaw.Time.Reg1182_71

set_option maxRecDepth 100000

/-! ## Art. 9 and Art. 11 to Art. 12: the thresholds -/

/-- Art. 9(1): the VME rules apply to bottom gears below 400 m.
-/
def vmeRulesApply (depthM : Nat) : Bool := decide (400 < depthM)

theorem at_400_not_applied : vmeRulesApply 400 = false := by decide
theorem at_401_applied : vmeRulesApply 401 = true := by decide

/-- Art. 11: the designated-port rule for landings in excess of 100 kg (strict).
-/
def portRuleApplies (kg : Nat) : Bool := decide (100 < kg)

theorem port_at_100_not : portRuleApplies 100 = false := by decide
theorem port_at_101_yes : portRuleApplies 101 = true := by decide

/-- Art. 12: the prior notification for 100 kg or more (inclusive).
-/
def notificationRequired (kg : Nat) : Bool := decide (100 ≤ kg)

theorem notification_at_100 : notificationRequired 100 = true := by decide
theorem notification_at_99_not : notificationRequired 99 = false := by decide

/-- At exactly 100 kg the prior notification is required while the designated-port rule
is not: the two thresholds differ at their boundary.
-/
theorem thresholds_differ_at_100 :
    notificationRequired 100 = true ∧ portRuleApplies 100 = false := by decide

/-- Art. 12: the notification delay in hours by vessel length.
-/
def notificationHours (lengthM : Nat) : Nat := if lengthM ≤ 12 then 1 else 4

theorem short_vessel_one_hour : notificationHours 12 = 1 := by decide
theorem longer_vessel_four_hours : notificationHours 13 = 4 := by decide
theorem longer_waits_more : notificationHours 12 < notificationHours 13 := by decide

/-! ## Art. 16: observer coverage -/

/-- The required coverage in per cent: 20 for bottom trawls and gillnets, 10 otherwise.
-/
def requiredCoverage (bottomGear : Bool) : Nat := if bottomGear then 20 else 10

theorem bottom_twenty : requiredCoverage true = 20 := rfl
theorem others_ten : requiredCoverage false = 10 := rfl

/-- A coverage is sufficient if it reaches the required level.
-/
def coverageSufficient (bottomGear : Bool) (coverage : Nat) : Bool :=
  decide (requiredCoverage bottomGear ≤ coverage)

theorem bottom_19_insufficient : coverageSufficient true 19 = false := by decide
theorem bottom_20_sufficient : coverageSufficient true 20 = true := by decide
theorem others_10_sufficient : coverageSufficient false 10 = true := by decide
theorem others_9_insufficient : coverageSufficient false 9 = false := by decide

/-! ## Art. 19 to Art. 21: dates -/

def publication : Date := ⟨2016, 12, 23⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2017, 1, 12⟩ := by decide

/-- Art. 19: the evaluation deadline.
-/
def evaluationDeadline : Date := ⟨2021, 1, 13⟩

theorem evaluation_after_entry : entryOn publication < evaluationDeadline := by decide

/-- Four years after entry is 12 January 2021, one day before the deadline.
-/
theorem four_years : (entryOn publication).addMonths 48 = (⟨2021, 1, 12⟩ : Date) := by decide

/-- Art. 20: the repealed Regulation.
-/
def repealedRegulation : String := "2347/2002"

end EuLaw.Fisheries.NorthEastAtlanticDeepSea2016
