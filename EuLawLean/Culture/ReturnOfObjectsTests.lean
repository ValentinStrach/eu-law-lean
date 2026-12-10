import EuLawLean.Culture.ReturnOfObjects

/-!
# Directive 2014/60/EU: tests

Worked cases for `ReturnOfObjects.lean`. Holidays are empty unless stated; weekdays were checked
against the calendar. The cases are invented, modelled on typical situations reported in the
Commission's application report COM(2021) 705 (archaeological finds exported without licence,
altarpieces taken from churches, objects lent for exhibitions and not returned).
-/

namespace EuLaw.Culture.ReturnOfObjectsTests

open EuLaw.Time EuLaw.Culture.ReturnOfObjects

/-! ## Key dates -/

-- Art. 21: published 28 May 2014, in force on the twentieth day following, 17 June 2014.
#guard entryIntoForce == ⟨2014, 6, 17⟩
#guard transpositionDeadline.addDays 1 == applicationDate

-- Art. 17(1) as corrected: reports due 18 December 2020, 2025, 2030.
#guard memberStateReportDue 0 == ⟨2020, 12, 18⟩
#guard memberStateReportDue 1 == ⟨2025, 12, 18⟩
-- On 10 December 2026 the next Member State report is the 2030 one.
#guard nextReportDue ⟨2026, 12, 10⟩ == ⟨2030, 12, 18⟩
#guard nextReportDue ⟨2025, 12, 18⟩ == ⟨2025, 12, 18⟩
#guard nextReportDue ⟨2025, 12, 19⟩ == ⟨2030, 12, 18⟩
#guard nextReportDue ⟨2016, 1, 1⟩ == ⟨2020, 12, 18⟩

/-! ## Scope -/

-- A Roman bronze exported without the licence required by Reg. 116/2009 in 2010, classified
-- as a national treasure in 2012, after the removal: in scope (Art. 2(1) "before or after").
def bronze : ObjectFacts :=
  { classifiedOn := some ⟨2012, 4, 2⟩, removal := .breachReg116_2009,
    removalDate := ⟨2010, 9, 20⟩ }
#guard bronze.isCulturalObject
#guard inScope {} bronze

-- An unclassified painting: out of scope unless the requested State applies Art. 15(1).
def painting : ObjectFacts :=
  { classifiedOn := none, removal := .breachNationalRules, removalDate := ⟨2015, 1, 5⟩ }
#guard !inScope {} painting
#guard inScope { extendsToOtherObjects := true } painting

-- Removal in 1991: out of scope (Art. 14) unless the requested State applies Art. 15(2).
def oldRemoval : ObjectFacts :=
  { classifiedOn := some ⟨1980, 1, 1⟩, removal := .breachNationalRules,
    removalDate := ⟨1991, 6, 1⟩ }
#guard !inScope {} oldRemoval
#guard inScope { extendsToPre1993 := true } oldRemoval
-- 1 January 1993 itself is covered.
#guard inScope {} { oldRemoval with removalDate := ⟨1993, 1, 1⟩ }

-- A loan for an exhibition, not returned at the end of the loan: Art. 2(2)(b).
#guard Removal.unlawful .notReturnedAfterTemporary
#guard !Removal.unlawful .lawful

/-! ## Art. 5(3): six-month check -/

-- Notification on Friday 14 March 2025; six months end on Sunday 14 September 2025, so the
-- check may be made until Monday 15 September 2025 (Reg. 1182/71 Art. 3(4)).
def notif : Date := ⟨2025, 3, 14⟩
#guard Date.ofDays (checkDeadline [] notif) == ⟨2025, 9, 15⟩
#guard measuresApply [] notif none ⟨2025, 9, 15⟩
#guard !measuresApply [] notif none ⟨2025, 9, 16⟩
#guard measuresApply [] notif (some ⟨2025, 9, 15⟩) ⟨2026, 1, 1⟩
#guard !measuresApply [] notif (some ⟨2025, 9, 16⟩) ⟨2026, 1, 1⟩
-- With Monday 15 September 2025 a public holiday, Tuesday 16 September is the last day.
#guard measuresApply [⟨2025, 9, 15⟩] notif none ⟨2025, 9, 16⟩

#guard arbitrationAvailable true true
#guard !arbitrationAvailable true false
#guard channelsCompliant [.imi, .other]
#guard !channelsCompliant [.other]
#guard defendant (some "possessor") (some "holder") == some "possessor"
#guard defendant none (some "holder") == some "holder"

/-! ## Art. 8(1): time limits -/

def docs (d : Date) : Filing := ⟨true, true, d⟩

-- The central authority learnt of the location on 3 May 2023 and of the possessor's identity on
-- 11 September 2023: three years run from 11 September 2023, to 11 September 2026.
def aware : Awareness := ⟨some ⟨2023, 5, 3⟩, some ⟨2023, 9, 11⟩⟩
#guard aware.start == some ⟨2023, 9, 11⟩
#guard (relativeDeadline aware).map Date.ofDays == some ⟨2026, 9, 11⟩

def bronzeCase (f : Date) : Case := { object := bronze, awareness := aware, filing := docs f }
#guard (bronzeCase ⟨2026, 9, 11⟩).returnOrdered
#guard !(bronzeCase ⟨2026, 9, 12⟩).returnOrdered
-- Only the location known: the three years have not started.
#guard relativeDeadline ⟨some ⟨2023, 5, 3⟩, none⟩ == none

-- 30-year absolute limit: an object removed on 29 February 2000 can be claimed until
-- 28 February 2030 (Art. 3(2)(c) of Reg. 1182/71: last day of the month).
def leapRemoval : ObjectFacts :=
  { classifiedOn := some ⟨1999, 1, 1⟩, removal := .breachNationalRules,
    removalDate := ⟨2000, 2, 29⟩ }
#guard (absoluteDeadline {} leapRemoval none).map Date.ofDays == some ⟨2030, 2, 28⟩

-- An altarpiece taken from a protected church inventory in 1994, located in 2025: barred if
-- ordinary (30 years ran out in 1994 + 30 = 2024), not barred under the 75-year limit.
def altarpiece : ObjectFacts :=
  { classifiedOn := some ⟨1990, 1, 1⟩, removal := .breachNationalRules,
    removalDate := ⟨1994, 11, 2⟩, specialProtection := true }
def found2025 : Awareness := ⟨some ⟨2025, 2, 1⟩, some ⟨2025, 2, 1⟩⟩
#guard timely {} altarpiece none found2025 ⟨2025, 10, 1⟩
#guard !timely {} { altarpiece with specialProtection := false } none found2025 ⟨2025, 10, 1⟩
#guard (absoluteDeadline {} altarpiece none).map Date.ofDays == some ⟨2069, 11, 2⟩
-- A bilateral agreement of 100 years extends it; one of 50 years does not shorten it.
#guard (absoluteDeadline {} altarpiece (some 100)).map Date.ofDays == some ⟨2094, 11, 2⟩
#guard absoluteDeadline {} altarpiece (some 50) == absoluteDeadline {} altarpiece none
-- A requested State without limit for such objects.
#guard absoluteDeadline { noLimitForSpecialObjects := true } altarpiece none == none
-- The three-year limit still applies to it.
#guard !timely {} altarpiece none found2025 ⟨2028, 2, 2⟩

/-! ## Arts. 6, 8(2), 9 and 10 -/

-- Missing the declaration of unlawful removal (Art. 6(b)): inadmissible.
#guard !({ bronzeCase ⟨2026, 1, 5⟩ with filing := ⟨true, false, ⟨2026, 1, 5⟩⟩ }).returnOrdered
-- Export licence granted retroactively before filing (Art. 8(2)): no return.
#guard !({ bronzeCase ⟨2026, 1, 5⟩ with stillUnlawfulAtFiling := false }).returnOrdered

def evidence : DueCareEvidence :=
  { provenanceDocumented := true, exportAuthorisationsChecked := false,
    characterOfParties := "private collector buying from an auction house",
    pricePaid := 18000, stolenRegisterConsulted := true, otherReasonableSteps := true }

def buyer : Possessor := { acquisition := .forValue, dueCareProved := true, evidence := evidence }
def careless : Possessor := { acquisition := .forValue, dueCareProved := false }
def heir : Possessor :=
  { acquisition := .donationOrSuccession false, dueCareProved := true }
def heirOfDiligent : Possessor :=
  { acquisition := .donationOrSuccession true, dueCareProved := false }

#guard compensation (bronzeCase ⟨2026, 1, 5⟩) buyer 15000 == 15000
#guard compensation (bronzeCase ⟨2026, 1, 5⟩) careless 15000 == 0
#guard compensation (bronzeCase ⟨2026, 1, 5⟩) heir 15000 == 0
#guard compensation (bronzeCase ⟨2026, 1, 5⟩) heirOfDiligent 15000 == 15000
-- No compensation when the claim is time-barred and return is not ordered.
#guard compensation (bronzeCase ⟨2027, 1, 5⟩) buyer 15000 == 0

-- Arts. 10 to 12: the requesting State pays 15000 compensation, 2400 transport and insurance
-- for the return and 600 storage under Art. 5(4); it may recover 18000 from those responsible.
#guard requestingStateOutlay 15000 2400 600 == 18000

end EuLaw.Culture.ReturnOfObjectsTests
