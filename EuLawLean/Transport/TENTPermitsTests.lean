import EuLawLean.Transport.TENTPermits

/-!
# Directive (EU) 2021/1187: TEN-T permit and procurement examples

The files, costs, maturity findings, holiday calendars and dates below are hypothetical.
Link names and permitted modes come from the Directive's Annex. The two map classifications
in the recast example illustrate a change of coverage, without asserting a realignment at
any named site.
-/

namespace EuLaw.Transport.TENTPermits.Tests

open EuLaw.Time

-- Art. 12: OJ L 258 was published on 20 July 2021.
#guard inForce == ⟨2021, 8, 9⟩

/-- Art. 1(1)(a), Annex (Mediterranean): an adaptation on the French and Italian access
    routes to the Lyon to Torino base tunnel, well below EUR 300 million. -/
def accessWorks : Project where
  work := .adaptation
  definedSection := true
  aimsAtCapacitySafetyEfficiency := true
  needsAuthorisingDecision := true
  mode := .rail
  link := some .lyonTorinoBaseTunnelAndAccess
  costCents := 85000000 * 100
  former := ⟨.core true, false⟩
  current := ⟨.core true, false⟩
  nationalOptIn := false
  states := [.france, .italy]
  coversIntraEUSection := true

#guard basis accessWorks ⟨2023, 8, 9⟩ == .excluded
#guard basis accessWorks ⟨2023, 8, 10⟩ == .annex
#guard basis { accessWorks with work := .other } recast == .excluded
#guard basis { accessWorks with needsAuthorisingDecision := false } recast == .excluded
#guard basis { accessWorks with mode := .road } recast == .excluded

-- Art. 1(1)(a), Annex: distinct entries for the fixed link and access routes.
#guard Link.fehmarnFixedLink.includesMode .rail
#guard Link.fehmarnFixedLink.includesMode .road
#guard !(Link.fehmarnAccess.includesMode .road)
#guard Link.katowiceZilina.includesMode .road
#guard Link.katowiceZilina.includesMode .rail
#guard Link.swinoujscieSzczecinBerlin.includesMode .inlandWaterway
#guard Link.swinoujscieSzczecinBerlin.includesMode .rail
#guard !(Link.douro.includesMode .rail)
#guard Link.douro.includesMode .inlandWaterway

/-- Art. 1(1)(b): an unlisted corridor upgrade at the exact statutory threshold. -/
def upgrade : Project := { accessWorks with link := none, costCents := 30000000000 }

#guard basis upgrade recast == .excluded
#guard basis { upgrade with costCents := 29999999999 } recast == .excluded
#guard basis { upgrade with costCents := 30000000001 } recast == .corridor
#guard basis { upgrade with costCents := 40000000000, current := ⟨.core false, false⟩ }
  recast == .excluded

/-- Art. 1(1)(b), Regulation 2024/1679, Arts. 7, 11 and 68: a section newly included
    on a European Transport Corridor, in the extended core layer. -/
def newAlignment : Project :=
  { upgrade with
    costCents := 34000000000
    former := ⟨.comprehensiveOnly, false⟩
    current := ⟨.extendedCore true, false⟩ }

#guard basis newAlignment ⟨2024, 7, 17⟩ == .excluded
#guard basis newAlignment ⟨2024, 7, 18⟩ == .corridor
#guard basis { newAlignment with current := ⟨.extendedCore false, false⟩ } recast == .excluded
#guard basis { newAlignment with nationalOptIn := true } ⟨2024, 7, 17⟩ == .national
#guard basis { newAlignment with nationalOptIn := true, current := ⟨.outside, false⟩ }
  recast == .excluded

/-- Art. 1(1)-(2), recitals 5-6: pure ICT works on a listed, costly section. -/
def pureICT : Project :=
  { accessWorks with current := ⟨.core true, true⟩, costCents := 41000000000 }

#guard basis pureICT recast == .excluded
#guard basis { pureICT with nationalOptIn := true } recast == .national
#guard commissionNoticeDue { pureICT with nationalOptIn := true } recast
#guard !commissionNoticeDue accessWorks recast
#guard basis { pureICT with current := ⟨.core true, false⟩ } recast == .annex

-- Art. 2(1)-(2): a required project EIA belongs to the permit procedure.
#guard permitStep accessWorks recast .requiredForDecision
#guard !permitStep accessWorks recast .nonProjectStrategy
#guard !permitStep accessWorks recast .landOrUrbanPlanning
#guard !permitStep accessWorks recast .procurementAward
#guard !permitStep accessWorks recast .administrativeAppeal
#guard !permitStep accessWorks recast .judicialReview

-- Art. 3: a limited pilot and an established priority procedure have distinct effects.
#guard priority true false true true == ⟨true, false⟩
#guard priority true false true false == ⟨true, true⟩
#guard priority true true false false == ⟨false, false⟩

/-- Art. 4(1)-(3), (6)-(7): one authority for the file, with guidance requested and provided. -/
def authority : Designation where
  appointed := transposition
  appropriateLevel := true
  authoritiesForFile := 1
  identityAccessible := true
  contactForPromoterAndAuthorities := true
  overseesTimetable := true
  setsMilestones := false
  empoweredAndWithinLimit := false
  guidanceRequested := true
  submissionGuidanceGiven := true

#guard authority.complies
#guard !({ authority with authoritiesForFile := 2 } : Designation).complies
#guard !({ authority with setsMilestones := true } : Designation).complies
#guard !({ authority with submissionGuidanceGiven := false } : Designation).complies

-- Art. 4(4)-(5) and Art. 6(8): notification by another body works only in the second case.
#guard !decisionNotices true true false true true
#guard decisionNotices false false false true true
#guard !decisionNotices true false true false true
#guard !decisionNotices true true true false false

/-- Art. 6(3)-(5): no fixed limits for these instruments, so the guide gives indicative ones. -/
def guide : Guidance := ⟨true, false, false, true, true, true⟩

#guard guide.complete
#guard !({ guide with bindingLimitsExist := true } : Guidance).complete
#guard guidanceComplies guide true false true none false false false false
#guard !guidanceComplies guide true true true none false false false false
#guard !guidanceComplies guide true true true (some guide) true true true false
#guard guidanceComplies guide true true true (some guide) true true true true

/-- Art. 6(1)-(2): notice by the promoter on 30 January, received on 31 January. -/
def notice : Notice := ⟨⟨2025, 1, 30⟩, ⟨2025, 1, 31⟩, true, .designated, true⟩

#guard intake [] accessWorks notice == .running ⟨2025, 1, 30⟩
#guard intake [] accessWorks { notice with byPromoter := false } == .defective
#guard intake [] accessWorks { notice with recipient := .joint true true false } == .defective
#guard intake [] accessWorks { notice with recipient := .joint true true true } ==
  .running ⟨2025, 1, 30⟩
#guard intake [] accessWorks { notice with recipient := .joint true false false } ==
  .running ⟨2025, 1, 30⟩

/-- Art. 6(2): an immature submission. The fourth month ends on Saturday 31 May 2025,
    so the last day for reasoned rejection is Monday 2 June, absent local holidays. -/
def immature : Notice := { notice with mature := false }

#guard intake [] accessWorks immature == .rejectBy (Date.toDays ⟨2025, 6, 2⟩)
#guard rejectionComplies [] accessWorks immature ⟨2025, 6, 2⟩ true
#guard !rejectionComplies [] accessWorks immature ⟨2025, 6, 3⟩ true
#guard !rejectionComplies [] accessWorks immature ⟨2025, 5, 30⟩ false
#guard rejectionComplies [⟨2025, 6, 2⟩] accessWorks immature ⟨2025, 6, 3⟩ true

/-- Art. 5(1), (3), (5) and Art. 6(7): the complete file arrives almost a year after
    notification. Its arrival cannot restart the four-year period. -/
def completed (finish : Completion) (promoterDelay : Bool) : Timing :=
  assess [] accessWorks notice ⟨2026, 1, 12⟩ [] [] finish promoterDelay

#guard completed (.decision ⟨2029, 1, 30⟩) false == .timely (Date.toDays ⟨2029, 1, 30⟩)
#guard completed (.decision ⟨2029, 1, 31⟩) false == .late (Date.toDays ⟨2029, 1, 30⟩) false
#guard completed (.decision ⟨2029, 1, 31⟩) true == .late (Date.toDays ⟨2029, 1, 30⟩) true
#guard completed (.specificLegislation ⟨2029, 1, 30⟩ ⟨2029, 9, 17⟩) false ==
  .timely (Date.toDays ⟨2029, 1, 30⟩)
#guard completed (.specificLegislation ⟨2029, 1, 31⟩ ⟨2029, 9, 17⟩) false ==
  .late (Date.toDays ⟨2029, 1, 30⟩) false
#guard completed (.specificLegislation ⟨2029, 1, 30⟩ ⟨2028, 9, 17⟩) false == .defective
#guard lastDay [] ⟨2024, 2, 29⟩ 0 [] == Date.toDays ⟨2028, 2, 29⟩

/-- Art. 5(2): the same day is necessary for two proceedings. An implementation day
    now falls inside the shifted period. A later appeal cannot revive an expired period. -/
def remedies : List Pause :=
  [⟨.judicialRemedy, [⟨2029, 1, 30⟩]⟩,
   ⟨.judicialAppeal, [⟨2029, 2, 12⟩]⟩,
   ⟨.administrativeAppeal, [⟨2029, 1, 29⟩, ⟨2029, 1, 30⟩]⟩,
   ⟨.implementation, [⟨2029, 2, 1⟩]⟩,
   ⟨.other, [⟨2028, 12, 4⟩]⟩]

#guard lastDay [] notice.notified 0 remedies == Date.toDays ⟨2029, 2, 2⟩
#guard lastDay [⟨2029, 2, 2⟩] notice.notified 0 remedies == Date.toDays ⟨2029, 2, 5⟩

/-- Art. 5(4): individually justified fifteen-day grant to complete an environmental review. -/
def grant : Extension := ⟨15, true, true, true, true, true, true⟩

#guard extensionDays [grant, { grant with days := 30 }] == some 45
#guard extensionDays [grant, { grant with appropriate := false }] == none
#guard extensionDays [grant, { grant with individualDurationJustified := false }] == none
#guard extensionDays [{ grant with onlyForCompletionAndDecision := false }] == none
#guard extensionDays [grant, grant, grant] == none
#guard extensionDays [{ grant with promoterInformedOfReasons := false }] == some 15
#guard !extensionDuties [{ grant with promoterInformedOfReasons := false }]
#guard !extensionDuties [grant, { grant with recorded := false }]
#guard assess [] accessWorks notice ⟨2025, 5, 1⟩ [grant, { grant with days := 30 }]
  [] (.decision ⟨2029, 3, 16⟩) false == .timely (Date.toDays ⟨2029, 3, 16⟩)
#guard assess [] accessWorks notice ⟨2025, 5, 1⟩ [grant, grant, grant]
  [] (.decision ⟨2029, 3, 16⟩) false == .irregularGrants
-- The February appeal now lies inside the extension. Four distinct days move 16 to 20 March.
#guard lastDay [] notice.notified 45 remedies == Date.toDays ⟨2029, 3, 20⟩

-- Arts. 1, 5 and 6: a former corridor removed in the recast. The July 2024 procedure
-- keeps its original date even though the complete file arrives under the new maps.
#guard assess [] { upgrade with costCents := 34000000000, current := ⟨.core false, false⟩ }
  { notice with notified := ⟨2024, 7, 17⟩, received := ⟨2024, 7, 18⟩ }
  ⟨2024, 9, 2⟩ [] [] (.decision ⟨2028, 7, 18⟩) false == .late (Date.toDays ⟨2028, 7, 17⟩) false
#guard assess [] newAlignment
  { notice with notified := ⟨2024, 7, 17⟩, received := ⟨2024, 7, 18⟩ }
  ⟨2024, 9, 2⟩ [] [] (.decision ⟨2028, 7, 18⟩) false == .outside
#guard assess [] accessWorks immature ⟨2026, 1, 12⟩ [] [] (.decision ⟨2029, 1, 30⟩) false ==
  .rejectionDue (Date.toDays ⟨2025, 6, 2⟩)
#guard assess [] accessWorks notice ⟨2025, 1, 29⟩ [] [] (.decision ⟨2029, 1, 30⟩) false ==
  .defective
-- Art. 5(2): time before notification and the event day itself do not earn extra days.
#guard lastDay [] notice.notified 0 [⟨.judicialRemedy, [⟨2025, 1, 29⟩, ⟨2025, 1, 30⟩]⟩] ==
  Date.toDays ⟨2029, 1, 30⟩
-- Art. 5(4): Saturday and Sunday give the same effective deadline after working-day adjustment.
#guard lastDay [] notice.notified 4 [] == lastDay [] notice.notified 5 []

-- Art. 7(1)-(4): two States can be concerned without an intra-EU crossing.
#guard coordination accessWorks recast true true == ⟨true, true, true, true, true⟩
#guard coordination { accessWorks with coversIntraEUSection := false } recast true false ==
  ⟨true, false, true, true, false⟩
#guard coordination { accessWorks with states := [.france, .france] } recast false true ==
  ⟨false, false, true, false, false⟩
#guard coordination accessWorks ⟨2023, 8, 9⟩ true true == ⟨false, false, false, false, false⟩

/-- Art. 8(1), Art. 9(3): the joint entity has its registered office in France.
    It was formed exactly on the date of entry into force, too late for the exception. -/
def entity : JointEntity := ⟨⟨2021, 8, 9⟩, true, .france, none⟩

/-- Art. 9(2): call dispatched on the first eligible day. -/
def call : ProcurementStart := .callSent ⟨2023, 8, 11⟩

#guard procurement accessWorks transposition call (.joint entity) == .required .france
#guard procurement accessWorks transposition (.callSent transposition) (.joint entity) == .outside
#guard procurement accessWorks transposition (.noCallForeseen transposition) (.joint entity) ==
  .outside
#guard procurement accessWorks transposition (.noCallForeseen ⟨2023, 8, 11⟩) (.joint entity) ==
  .required .france
#guard procurement accessWorks transposition .callNotYetSent (.joint entity) == .outside
#guard procurement accessWorks ⟨2023, 8, 9⟩ call (.joint entity) == .outside
#guard procurement { accessWorks with coversIntraEUSection := false } transposition call
  (.joint entity) == .outside
#guard procurement accessWorks transposition call
  (.joint { entity with agreement := some [.italy] }) == .required .italy
#guard jointRule { entity with agreement := some [.france, .italy] } == .invalidAgreement
#guard jointRule { entity with formed := ⟨2021, 8, 8⟩ } == .outside
#guard jointRule { entity with formed := ⟨2021, 8, 8⟩, stillUnderLawOf9August2021 := false } ==
  .required .france

-- Art. 8(2): single-law duty and optional direction to use the parent's law.
#guard procurement accessWorks transposition call (.subsidiary none) == .anySingle
#guard procurement accessWorks transposition call (.subsidiary (some .italy)) == .required .italy
#guard LawRule.complies [] .anySingle == some false
#guard LawRule.complies [.france, .france] .anySingle == some true
#guard LawRule.complies [.france, .italy] .anySingle == some false
#guard LawRule.complies [.italy] .anySingle == some true
#guard LawRule.complies [.france] (.required .italy) == some false
#guard LawRule.complies [.italy] .outside == none

-- Arts. 10-11: reporting frequency, empty cohort and inclusive compliance dates.
#guard nationalReturnDue 0 == ⟨2026, 8, 10⟩
#guard nationalReturnDue 1 == ⟨2028, 8, 10⟩
#guard nationalReturn [] false == ⟨0, none, 0, false⟩
#guard nationalReturn [(730, false), (1501, true)] true == ⟨2, some (2231, 2), 1, true⟩
#guard reportingComplies ⟨2027, 2, 10⟩ true true true true true
#guard !reportingComplies ⟨2027, 2, 11⟩ true true true true true
#guard transpositionComplies transposition true false true true
#guard !transpositionComplies transposition true false false true
#guard !transpositionComplies ⟨2023, 8, 11⟩ true true true true

end EuLaw.Transport.TENTPermits.Tests
