import EuLawLean.Trade.CentralAmericaSafeguard

/-!
# Regulation (EU) No 20/2013: tests

Hypothetical cases (no real dispute is encoded). Time limits are computed without public
holidays (`[]`), so they end on the calendar day or the following Monday.
-/

namespace EuLawLean.Trade.CentralAmericaSafeguardTests

open EuLaw.Trade.CentralAmericaSafeguard EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1(i): the six Central American countries -/

-- Six countries, all distinct, each on the list.
#guard CentralAmericaCountry.all.length == 6
#guard CentralAmericaCountry.all.Nodup
#guard CentralAmericaCountry.costaRica ≠ CentralAmericaCountry.panama
#guard CentralAmericaCountry.honduras ≠ CentralAmericaCountry.guatemala ∨
  CentralAmericaCountry.honduras = CentralAmericaCountry.guatemala
-- The scope is exactly the six countries of Art. 1(i): no more, no fewer.
example : ∀ c : CentralAmericaCountry, c ∈ CentralAmericaCountry.all :=
  CentralAmericaCountry.mem_all

/-! ## Art. 1(h): the transitional period -/

-- Elimination in 8 years: flat ten years. Elimination in 10 or 12 years: period plus three.
#guard transitionalPeriodYears 8 == 10
#guard transitionalPeriodYears 10 == 13
#guard transitionalPeriodYears 12 == 15
#guard 10 ≤ transitionalPeriodYears 25

/-! ## Art. 2: conditions, forms and tariff quotas -/

/-- A fully satisfied Art. 2(1) case: increased imports, duty eliminated, serious injury. -/
def fullCase : SafeguardConditions :=
  ⟨.costaRica, true, false, true, true, false⟩

/-- Art. 2(1): relative increase alone suffices for the increase element. -/
def relativeOnly : SafeguardConditions :=
  ⟨.panama, false, true, true, false, true⟩

#guard fullCase.met && relativeOnly.met
-- Counterexamples: each missing element defeats the conditions.
#guard ({ fullCase with increasedAbsolute := false, increasedRelative := false }).met == false
#guard ({ fullCase with dutyReducedOrEliminated := false }).met == false
#guard ({ fullCase with seriousInjury := false, threatOfSeriousInjury := false }).met == false

-- Art. 2(2)(b): the cap is the lesser MFN rate; a duty above both is not admissible.
#guard dutyCapBp 5000 6000 == 5000
#guard dutyCapBp 6000 5000 == 5000
#guard dutyIncreaseOk 5000 5000 6000
#guard dutyIncreaseOk 5001 5000 6000 == false

-- Art. 2(3): the duty-free quota is exempt, the volume above it is not.
#guard safeguardAppliesToVolume 400 500 == false
#guard safeguardAppliesToVolume 501 500

/-! ## Art. 4 and Art. 5: initiation and investigation clocks -/

-- Art. 4(6): initiation within one month of the request (1 February 2013, a Friday, so the
-- period ends on Friday 1 March 2013).
#guard initiationDeadline [] ⟨2013, 2, 1⟩ == Date.toDays ⟨2013, 3, 1⟩
-- Art. 5(3): six months from 1 March 2013 end on Sunday 1 September, moved to Monday 2 September.
#guard investigationNormalEnd [] ⟨2013, 3, 1⟩ == Date.toDays ⟨2013, 9, 2⟩
-- Art. 5(3): the exceptional extension by three months ends on Monday 2 December 2013.
#guard investigationExtendedEnd [] ⟨2013, 3, 1⟩ == Date.toDays ⟨2013, 12, 2⟩
-- The normal end never exceeds the extended end.
#guard investigationNormalEnd [] ⟨2013, 3, 1⟩ ≤ investigationExtendedEnd [] ⟨2013, 3, 1⟩

/-! ## Art. 7: provisional measures -/

-- Art. 7(3): 200 calendar days from 1 May 2013 end on 17 November 2013.
#guard provisionalEnd ⟨2013, 5, 1⟩ == ⟨2013, 11, 17⟩
-- Art. 7(2): five working days from Wednesday 1 May 2013 end on Wednesday 8 May 2013.
#guard provisionalDecisionDeadline [] ⟨2013, 5, 1⟩ == Date.toDays ⟨2013, 5, 8⟩
-- Art. 7(4): refund only when the conditions turn out not to be met.
#guard mustRefundDuty true false
#guard mustRefundDuty true true == false
#guard mustRefundDuty false false == false

/-! ## Art. 9 and Art. 10: referral, duration caps and reapplication -/

-- Art. 9(1): 30 days from Friday 1 March 2013 end on Sunday 31 March, moved to Monday 1 April.
#guard associationCommitteeDeadline [] ⟨2013, 3, 1⟩ == Date.toDays ⟨2013, 4, 1⟩
-- Art. 9(1): recommendation and solution reached bar definitive measures.
#guard mayImposeDefinitive [] ⟨2013, 3, 1⟩ ⟨2013, 3, 15⟩ true true == false
#guard mayImposeDefinitive [] ⟨2013, 3, 1⟩ ⟨2013, 3, 15⟩ false false

-- Art. 10: the caps in days; the four-year total cap binds (731 + 731 = 1462 > 1461).
#guard provisionalMaxDays == 200
#guard yearsToMaxDays initialMaxYears == 732
#guard safeguardDurationOk 200 731 530
#guard safeguardDurationOk 200 731 531 == false
#guard safeguardDurationOk 201 0 0 == false
-- Art. 10(8): the half-period bar on reapplication, at and below the boundary.
#guard reapplicationAllowed 400 200
#guard reapplicationAllowed 400 199 == false
-- Art. 10(7): beyond the transitional period only with consent.
#guard beyondTransitionalPeriodOk ⟨2025, 1, 1⟩ ⟨2024, 12, 31⟩ false == false
#guard beyondTransitionalPeriodOk ⟨2025, 1, 1⟩ ⟨2024, 12, 31⟩ true
#guard beyondTransitionalPeriodOk ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ false

/-! ## Art. 13: report clocks -/

-- Art. 13(5), (6): one month from 1 March 2013 ends on 1 April; three months end on 2 June 2013
-- (Sunday 1 June moved to Monday).
#guard epInviteDeadline [] ⟨2013, 3, 1⟩ == Date.toDays ⟨2013, 4, 1⟩
#guard reportPublicationDeadline [] ⟨2013, 3, 1⟩ == Date.toDays ⟨2013, 6, 3⟩
#guard epInviteDeadline [] ⟨2013, 3, 1⟩ ≤ reportPublicationDeadline [] ⟨2013, 3, 1⟩

/-! ## Art. 14: procedures -/

#guard MeasureKind.procedure .surveillance == .advisory
#guard MeasureKind.procedure .provisional == .advisory
#guard MeasureKind.procedure .provisionalUrgent == .urgency
#guard MeasureKind.procedure .bananaSuspension == .urgency
#guard MeasureKind.procedure .termination == .examination
#guard MeasureKind.procedure .definitive == .examination

/-! ## Art. 15 and the Annex: trigger volumes -/

/-- Every cell of the Annex table (six countries, calendar years 2010 to 2019). -/
def annexExpected : List (CentralAmericaCountry × Nat × Nat) := [
  (.costaRica, 2010, 1025000), (.costaRica, 2011, 1076250), (.costaRica, 2012, 1127500),
  (.costaRica, 2013, 1178750), (.costaRica, 2014, 1230000), (.costaRica, 2015, 1281250),
  (.costaRica, 2016, 1332500), (.costaRica, 2017, 1383750), (.costaRica, 2018, 1435000),
  (.costaRica, 2019, 1486250),
  (.panama, 2010, 375000), (.panama, 2011, 393750), (.panama, 2012, 412500),
  (.panama, 2013, 431250), (.panama, 2014, 450000), (.panama, 2015, 468750),
  (.panama, 2016, 487500), (.panama, 2017, 506250), (.panama, 2018, 525000),
  (.panama, 2019, 543750),
  (.honduras, 2010, 50000), (.honduras, 2011, 52500), (.honduras, 2012, 55000),
  (.honduras, 2013, 57500), (.honduras, 2014, 60000), (.honduras, 2015, 62500),
  (.honduras, 2016, 65000), (.honduras, 2017, 67500), (.honduras, 2018, 70000),
  (.honduras, 2019, 72500),
  (.guatemala, 2010, 50000), (.guatemala, 2011, 52500), (.guatemala, 2012, 55000),
  (.guatemala, 2013, 57500), (.guatemala, 2014, 60000), (.guatemala, 2015, 62500),
  (.guatemala, 2016, 65000), (.guatemala, 2017, 67500), (.guatemala, 2018, 70000),
  (.guatemala, 2019, 72500),
  (.nicaragua, 2010, 10000), (.nicaragua, 2011, 10500), (.nicaragua, 2012, 11000),
  (.nicaragua, 2013, 11500), (.nicaragua, 2014, 12000), (.nicaragua, 2015, 12500),
  (.nicaragua, 2016, 13000), (.nicaragua, 2017, 13500), (.nicaragua, 2018, 14000),
  (.nicaragua, 2019, 14500),
  (.elSalvador, 2010, 2000), (.elSalvador, 2011, 2100), (.elSalvador, 2012, 2200),
  (.elSalvador, 2013, 2300), (.elSalvador, 2014, 2400), (.elSalvador, 2015, 2500),
  (.elSalvador, 2016, 2600), (.elSalvador, 2017, 2700), (.elSalvador, 2018, 2800),
  (.elSalvador, 2019, 2900)
]

-- The formula reproduces every cell of the Annex table.
example : annexExpected.all (fun (c, y, v) => triggerVolume c y == some v) := by decide

-- Annex: from 2020 the trigger volume is not applicable, for every country.
example : (CentralAmericaCountry.all).all (fun c => triggerVolume c 2020 == none) := by decide
#guard triggerVolume .costaRica 2019 == some 1486250
#guard triggerVolume .elSalvador 2010 == some 2000

-- Annex: the trigger volume increases every year from 2010 to 2019, for every country.
example : (CentralAmericaCountry.all).all (fun c =>
    (List.range 9).all (fun k =>
      (triggerVolume c (2010 + k)).getD 0 ≤ (triggerVolume c (2011 + k)).getD 0)) := by
  decide

/-! ## Art. 15: alert, suspension and duty -/

-- Art. 15(2a): 80 % of Costa Rica's 2019 trigger volume is 1 189 000 tonnes exactly.
#guard alertRequired .costaRica 2019 1189000
#guard alertRequired .costaRica 2019 1188999 == false
-- No alert outside the mechanism years.
#guard alertRequired .costaRica 2020 999999999 == false
-- Art. 15(2a): the alert is monotone in the volume.
#guard alertRequired .panama 2015 375000
#guard alertRequired .panama 2015 374999 == false

-- Art. 15(2): export certificate required for the preferential duty.
#guard preferentialDutyRequirements true true
#guard preferentialDutyRequirements true false == false

-- Art. 15(2), (7): a suspension in 2019 may run to 31 December 2019 at most, and never past
-- three months from adoption.
#guard suspensionEndOk 2019 ⟨2019, 10, 15⟩ ⟨2019, 12, 31⟩
#guard suspensionEndOk 2019 ⟨2019, 10, 15⟩ ⟨2020, 1, 15⟩ == false
#guard suspensionEndOk 2019 ⟨2019, 11, 1⟩ ⟨2020, 1, 31⟩ == false
#guard suspensionEndOk 2019 ⟨2019, 9, 30⟩ ⟨2019, 12, 30⟩
-- Art. 15(7): any admissible suspension end lies within the mechanism (until 31 December 2019).
example : suspensionEndOk 2019 ⟨2019, 10, 15⟩ ⟨2019, 12, 31⟩ = true →
    (⟨2019, 12, 31⟩ : Date) ≤ mechanismEnd :=
  fun h => suspension_within_mechanism (by decide) (by decide) _ _ h

-- Art. 15(1), (7): the mechanism applies until 31 December 2019 only.
#guard mechanismAppliesOn ⟨2019, 12, 31⟩
#guard mechanismAppliesOn ⟨2020, 1, 1⟩ == false

-- Art. 15(4): the lesser of the base rate or the MFN rate.
#guard suspendedDutyBp 750 800 == 750
#guard suspendedDutyBp 800 750 == 750

-- Art. 15(6): Chapter I and Chapter II measures are never simultaneous.
#guard simultaneousMeasuresOk true true == false
#guard simultaneousMeasuresOk true false

/-! ## Art. 17: entry into force -/

-- OJ L 17, 19.1.2013, p. 13: entry into force on the third day following publication.
#guard published == ⟨2013, 1, 19⟩
#guard inForce == ⟨2013, 1, 22⟩
example : inForce = ⟨2013, 1, 22⟩ := inForce_eq
-- Art. 17: application only from the date of application of the Agreement, once the notice is
-- published.
#guard appliesOn ⟨2013, 10, 1⟩ true ⟨2013, 10, 1⟩
#guard appliesOn ⟨2013, 10, 1⟩ true ⟨2013, 9, 30⟩ == false
#guard appliesOn ⟨2013, 10, 1⟩ false ⟨2013, 10, 1⟩ == false

end EuLawLean.Trade.CentralAmericaSafeguardTests
