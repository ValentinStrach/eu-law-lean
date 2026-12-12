import EuLawLean.Statistics.RailTransport

/-! # Examples for Regulation (EU) 2018/643 on rail transport statistics -/

namespace EuLaw.Statistics.RailTransport.Tests

open EuLaw.Time

/-- Art. 2. A reporting country exercising neither exclusion. -/
private def fr : ReportingState := { country := .france }

/-- Art. 2, second paragraph. Exercise both options, subject to eligibility. -/
private def restricted : ReportingState :=
  { fr with excludeIndustrial := true, excludeTourist := true }

/-- Art. 4(2)(a). A freight operator one unit below both thresholds. -/
private def small : Activity :=
  { country := .france, service := .rail .freight, volumes := ⟨499_999, 199_999_999, 180_000⟩ }

/-- Art. 4(2)(a). Packaging and tare take the load exactly to the weight threshold. -/
private def byWeight : Activity :=
  { small with volumes := ⟨freightWeight 490_000 2_000 8_000, 199_999_999, 180_000⟩ }

/-- Art. 4(2)(a). The tonne-km threshold alone is reached. -/
private def byDistance : Activity :=
  { small with volumes := ⟨499_999, 200_000_000, 180_000⟩ }

/-- Art. 4(2)(b). A passenger service one passenger-km short. -/
private def localService : Activity :=
  { country := .france, service := .rail .passengers, volumes := ⟨2_000_000, 99_999_999, 900_000⟩ }

-- Art. 2. A cross-border undertaking has separate national rows. Neither country's
-- performance is inflated by activity on the other side of the border.
#guard annualReturn fr .freight { byDistance with country := .belgium } == none
#guard annualReturn { country := .belgium } .freight small == none
#guard annualReturn fr .freight { small with mainlyIndustrial := true } == some .aggregate
#guard annualReturn restricted .freight { byWeight with mainlyIndustrial := true } == none
#guard annualReturn restricted .passengers { localService with mainlyLocalTourist := true } == none
#guard annualReturn { fr with excludeIndustrial := true } .passengers
    { localService with mainlyLocalTourist := true } == some .aggregate
#guard annualReturn restricted .freight byWeight == some .detailed

-- Art. 3(1), points 5, 7, 19 and 20. Metro, tram, light rail and light engines.
#guard [Service.metro, .tram, .lightRail].all fun mode =>
  (annualReturn fr .passengers { localService with service := mode }).isNone
#guard trainDistance false (some 287) 300 == 287
#guard trainDistance false none 300 == 300
#guard trainDistance true (some 287) 300 == 0

-- Art. 4(2)-(3). Either alternative suffices, equality included.
#guard annualReturn fr .freight byWeight == some .detailed
#guard annualReturn fr .freight byDistance == some .detailed
#guard annualReturn fr .freight small == some .aggregate
#guard annualReturn fr .freight { small with electDetail := true } == some .detailed
#guard annualReturn fr .passengers localService == some .aggregate
#guard annualReturn fr .passengers
    { localService with volumes := ⟨2_000_000, 100_000_000, 900_000⟩ } == some .detailed
#guard annualReturn fr .passengers { localService with electDetail := true } == some .detailed
#guard annualReturn fr .freight localService == none

/-- Art. 4(3), Annex VIII. The combined small freight volume exceeds both thresholds.
Apply them to each undertaking before summing, separately for each traffic type. -/
private def operators : List Activity :=
  [small, { small with volumes := ⟨12_000, 1_800_000, 4_000⟩ }, byWeight, byDistance,
   { small with electDetail := true }, { small with country := .belgium }, localService,
   { localService with electDetail := true }, { localService with service := .tram }]

#guard aggregateTotals fr .freight operators == ⟨511_999, 201_799_999, 184_000⟩
#guard aggregateTotals fr .passengers operators == ⟨2_000_000, 99_999_999, 900_000⟩
#guard aggregateTotals fr .freight [byWeight, byDistance] == ⟨0, 0, 0⟩

-- Art. 4(1), Annex III note 2 and Annex IV note 4. Detail at either threshold and
-- optional detail feed the corresponding series. Annex V has independent coverage.
#guard (Table.iii .freight .q1).requiredFor 2025 fr byDistance
#guard !(Table.iii .freight .q1).requiredFor 2025 fr small
#guard (Table.iv .passengers).requiredFor 2025 fr { localService with electDetail := true }
#guard !(Table.iv .passengers).requiredFor 2025 fr localService
#guard (Table.v .passengers).requiredFor 2025 fr localService
#guard !(Table.v .passengers).requiredFor 2026 fr localService
#guard !(Table.viii .freight).requiredFor 2025 fr byWeight
#guard (Table.viii .freight).requiredFor 2025 fr small
#guard !Table.i5.requiredFor 2025 fr byWeight && Table.i4.requiredFor 2025 fr byWeight

-- Art. 4(4), Annexes VI and VII. An additional category never replaces NST 2007.
#guard classificationValid 1 false none && classificationValid 20 false none
#guard !classificationValid 0 false none && !classificationValid 21 true (some "3")
#guard classificationValid 8 true (some "4.1") && !classificationValid 8 true (some "4")
#guard !classificationValid 8 true none

-- Art. 4(1),(3), Annexes I to V and VIII. First reference periods and optional tables.
#guard Table.i1to3.scheduled 2003 && !Table.i4.scheduled 2003 && Table.i6to9.scheduled 2004
#guard Table.i5.optional && !Table.i4.optional && Table.v3.optional && !(Table.v .freight).optional
#guard !Table.ii.scheduled 2015 && Table.ii.scheduled 2016
#guard !(Table.viii .passengers).scheduled 2016 && (Table.viii .passengers).scheduled 2017
#guard !(Table.iii .freight .q4).scheduled 2003 && (Table.iii .freight .q1).scheduled 2004
#guard (Table.iv .passengers).deadline 2024 [] == none
#guard (Table.v .freight).deadline 2026 [] == none
#guard (Table.iv .passengers).deadline 2025 [] == some ⟨2026, 12, 31⟩
#guard (Table.v .freight).deadline 2025 [] == some ⟨2027, 6, 30⟩

-- Art. 6(1), Annexes I, II and VIII. Sunday 31 May 2026, then a local holiday.
#guard Table.i1to3.deadline 2025 [] == some ⟨2026, 6, 1⟩
#guard (Table.viii .freight).deadline 2025 [⟨2026, 6, 1⟩] == some ⟨2026, 6, 2⟩
#guard Table.ii.deadline 2025 [] == some ⟨2026, 8, 31⟩
#guard Table.ii.onTime 2025 [] ⟨2026, 8, 31⟩
#guard !Table.ii.onTime 2025 [] ⟨2026, 9, 1⟩
#guard (Table.viii .passengers).deadline 2025 [] == some ⟨2026, 8, 31⟩

-- Art. 6(1), Annex III. The corresponding date clamps to 30 June in Q1.
#guard (Table.iii .freight .q1).deadline 2025 [] == some ⟨2025, 6, 30⟩
#guard (Table.iii .freight .q2).deadline 2025 [] == some ⟨2025, 9, 30⟩
#guard (Table.iii .passengers .q4).deadline 2025 [] == some ⟨2026, 3, 31⟩
-- Q3 distinguishes the corresponding date from the alternative last day of the target month.
#guard (Table.iii .passengers .q3).deadline 2025 [] == some ⟨2025, 12, 30⟩
#guard Date.ofDays (Reg1182_71.nextWorkingDay [] (Date.toDays ⟨2025, 12, daysInMonth 2025 12⟩))
    == ⟨2025, 12, 31⟩

/-- Art. 5 and Art. 8(2)-(4). The designated body combines two sources. -/
private def collection : Collection :=
  { designated := some .privateBody, sources := [.administrative, .estimation],
    coordinated := true, qualityMeasures := true, methodsRequested := false,
    methodsSupplied := false, criteriaApplied := EuropeanStatistics.QualityCriterion.all }

#guard collection.compliant
#guard !({ collection with methodsRequested := true } : Collection).compliant
#guard ({ collection with methodsRequested := true, methodsSupplied := true } : Collection).compliant
#guard !({ collection with designated := none } : Collection).compliant
#guard !({ collection with criteriaApplied := [.accuracy] } : Collection).compliant

/-- Art. 9. The third implementation report falls due at the end of 2028. -/
private def report : ImplementationReport :=
  ⟨true, true, true, ⟨2028, 12, 31⟩, true, true, true, true⟩

#guard report.compliant 2
#guard !({ report with submitted := ⟨2028, 2, 30⟩ } : ImplementationReport).compliant 2
#guard !({ report with submitted := ⟨2029, 1, 1⟩ } : ImplementationReport).compliant 2
#guard !({ report with committeeConsulted := false } : ImplementationReport).compliant 2

-- Art. 3(2), Art. 10(2),(6). The technical mandate and the two objection periods.
#guard amendableDefinition 23 && !amendableDefinition 18
#guard delegationEnd 1 == ⟨2026, 12, 13⟩
#guard delegationReportDue 1 == ⟨2026, 3, 13⟩ && oppositionDue 1 == ⟨2026, 9, 13⟩
#guard objectionDeadline ⟨2026, 1, 15⟩ false [] == ⟨2026, 3, 16⟩
#guard objectionDeadline ⟨2026, 1, 15⟩ true [] == ⟨2026, 5, 15⟩

-- Arts. 12 and 13. Repeal and redirection of references start on the twentieth day.
#guard entryDate == ⟨2018, 5, 22⟩
#guard !oldReferenceRedirected ⟨2018, 5, 21⟩ && oldReferenceRedirected ⟨2018, 5, 22⟩

end EuLaw.Statistics.RailTransport.Tests
