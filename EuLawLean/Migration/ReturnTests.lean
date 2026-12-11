import EuLawLean.Migration.Return

/-!
# Tests: Return Directive 2008/115/EC

Stylised cases: a traveller refused entry at an airport, an overstayer holding a permit of
another Member State, voluntary departure periods, removal, entry bans, detention up to the
18-month limit (Kadzoev C-357/09 PPU), conditions of detention and an emergency.
-/

namespace EuLaw.Migration.Return.Tests

open EuLaw.Time EuLaw.Migration.Return

/-! ## Dates and governing act (Arts. 19 to 22; Regulation (EU) 2026/2280) -/

#guard entryIntoForce == ⟨2009, 1, 13⟩
#guard reportDue 0 == ⟨2013, 12, 24⟩ && reportDue 1 == ⟨2016, 12, 24⟩
#guard governing true ⟨2008, 12, 31⟩ == .before
#guard governing true ⟨2026, 12, 11⟩ == .directive
#guard governing true ⟨2027, 10, 16⟩ == .directive
#guard governing true ⟨2027, 10, 17⟩ == .regulation
-- A State bound by the Directive but not by the Regulation (Art. 49(1) of 2026/2280).
#guard governing false ⟨2027, 10, 17⟩ == .directive
#guard replacedSchengenArticles == [23, 24]

/-! ## Scope (Arts. 2 and 4(4)) -/

/-- A traveller refused entry at an airport. -/
def refused : Person := ⟨true, false, true, false⟩
/-- An overstayer sentenced to expulsion as a criminal penalty. -/
def convicted : Person := ⟨true, false, false, true⟩
/-- The spouse of a Union citizen exercising free movement. -/
def spouse : Person := ⟨true, true, false, false⟩

#guard inScope ⟨false, false⟩ refused
#guard !inScope ⟨true, false⟩ refused
#guard guarantees ⟨true, false⟩ refused == art4_4Guarantees
#guard !(guarantees ⟨true, false⟩ refused).contains .voluntaryDeparture
#guard (guarantees ⟨true, false⟩ refused).contains .nonRefoulement
#guard guarantees ⟨true, true⟩ convicted == []
#guard guarantees ⟨true, false⟩ convicted == allGuarantees
#guard !inScope ⟨false, false⟩ spouse

/-! ## Art. 6 -/

/-- A national of a third country holding an Italian permit, found staying illegally in Austria. -/
def italianPermit : Art6Facts := ⟨true, false, false, false, ⟨2000, 1, 1⟩, false, false⟩

#guard art6 italianPermit == .goToOtherMS
#guard art6 { italianPermit with failedToGo := true } == .mustIssue
#guard art6 { italianPermit with publicPolicy := true } == .mustIssue
#guard art6 { italianPermit with autonomousPermit := true } == .noDecision
-- A take-back agreement of 2005 (existing on 13 January 2009).
#guard art6 ⟨false, false, false, true, ⟨2005, 6, 1⟩, false, false⟩ == .mayRefrain
#guard art6 ⟨false, false, false, false, ⟨2000, 1, 1⟩, false, true⟩ == .mayRefrain
#guard art6 ⟨false, false, false, false, ⟨2000, 1, 1⟩, false, false⟩ == .mustIssue

/-! ## Art. 7 -/

def noGround : Art7_4 := ⟨false, false, false⟩
def absconding : Art7_4 := ⟨true, false, false⟩
def plain : DepartureCase := ⟨noGround, false, false, false⟩

#guard DepartureGrant.lawful plain ⟨some 30, 0⟩
#guard DepartureGrant.lawful plain ⟨some 7, 0⟩
#guard !DepartureGrant.lawful plain ⟨some 45, 0⟩
#guard !DepartureGrant.lawful plain ⟨some 5, 0⟩
#guard !DepartureGrant.lawful plain ⟨none, 0⟩
-- Risk of absconding: no period, or 0 or 3 days.
#guard DepartureGrant.lawful { plain with grounds := absconding } ⟨none, 0⟩
#guard DepartureGrant.lawful { plain with grounds := absconding } ⟨some 0, 0⟩
-- Manifestly unfounded application: 5 days.
#guard DepartureGrant.lawful { plain with grounds := ⟨false, true, false⟩ } ⟨some 5, 0⟩
-- Children at school: an extension is necessary.
#guard !DepartureGrant.lawful { plain with extensionNecessary := true } ⟨some 30, 0⟩
#guard DepartureGrant.lawful { plain with extensionNecessary := true } ⟨some 30, 60⟩
#guard DepartureGrant.totalDays ⟨some 30, 60⟩ == 90
-- Application option: no application, no period.
#guard DepartureGrant.lawful { plain with applicationRequired := true } ⟨none, 0⟩
#guard !DepartureGrant.lawful { plain with applicationRequired := true, applied := true } ⟨none, 0⟩

-- Notified on 1 December 2026, 30 days: the last day is 31 December 2026.
#guard lastDepartureDay ⟨2026, 12, 1⟩ 30 == Date.toDays ⟨2026, 12, 31⟩

/-! ## Arts. 8 to 10 -/

def removal30 : RemovalState := ⟨⟨some 30, 0⟩, ⟨2026, 12, 1⟩, false, false⟩

#guard !mayEnforce removal30 (Date.toDays ⟨2026, 12, 31⟩)
#guard mayEnforce removal30 (Date.toDays ⟨2027, 1, 1⟩)
-- A risk of absconding arises on 10 December 2026.
#guard mayEnforce { removal30 with riskArose := true } (Date.toDays ⟨2026, 12, 10⟩)
-- The person left in time.
#guard !mayEnforce { removal30 with complied := true } (Date.toDays ⟨2027, 1, 5⟩)

def noObstacle : PostponementFacts := ⟨false, false, false, false⟩

#guard postponement noObstacle == .none
#guard postponement { noObstacle with technical := true } == .optional
#guard postponement { noObstacle with suspensiveEffect := true } == .mandatory
#guard removalLawful removal30 noObstacle true (Date.toDays ⟨2027, 1, 2⟩)
#guard !removalLawful removal30 { noObstacle with refoulement := true } true
  (Date.toDays ⟨2027, 1, 2⟩)
-- Unaccompanied minor: only with a guardian, family member or reception facilities.
#guard !removalLawful removal30 noObstacle (MinorCase.removalAllowed ⟨true, false, false, false⟩)
  (Date.toDays ⟨2027, 1, 2⟩)
#guard removalLawful removal30 noObstacle (MinorCase.removalAllowed ⟨true, false, true, false⟩)
  (Date.toDays ⟨2027, 1, 2⟩)
#guard RemovalConduct.compliant ⟨true, true, true⟩
#guard !RemovalConduct.compliant ⟨true, true, false⟩

/-! ## Art. 11 -/

#guard banRule ⟨true, false, false, false, false⟩ == .mandatory
#guard banRule ⟨false, true, false, false, false⟩ == .mandatory
#guard banRule ⟨false, false, false, false, false⟩ == .optional
-- Trafficking victim: no ban if she left, a ban if she did not comply.
#guard banRule ⟨true, false, true, false, false⟩ == .prohibited
#guard banRule ⟨true, true, true, false, false⟩ == .mandatory
-- Trafficking victim who is a threat: no protection.
#guard banRule ⟨true, false, true, true, false⟩ == .mandatory
#guard banRule ⟨true, false, false, false, true⟩ == .optional
#guard banLengthLawful 60 false && !banLengthLawful 61 false && banLengthLawful 180 true
#guard banEnd ⟨2027, 1, 2⟩ 60 == ⟨2032, 1, 2⟩
#guard mustConsiderWithdrawal ⟨false, false, false, false, false⟩ true
#guard !mustConsiderWithdrawal ⟨true, false, false, false, false⟩ true
#guard consultationRequired true true && !consultationRequired false true

/-! ## Arts. 12 to 14 -/

#guard FormFacts.compliant ⟨true, true, true, true, false, false, false, 0⟩
#guard !FormFacts.compliant ⟨true, true, true, false, false, false, false, 0⟩
-- Standard form for an illegal entrant, information sheets in five languages.
#guard FormFacts.compliant ⟨true, true, true, false, true, true, true, 5⟩
#guard !FormFacts.compliant ⟨true, true, true, false, true, true, true, 4⟩
#guard RemedyFacts.compliant ⟨true, true, true, true⟩ ⟨2026, 12, 11⟩
#guard !RemedyFacts.compliant ⟨true, false, true, true⟩ ⟨2026, 12, 11⟩
#guard (safeguards .postponed).contains .basicEducation
#guard safeguards .detained == []

/-! ## Art. 15 -/

def detainable : DetentionFacts := ⟨true, false, true, false, true, true, true⟩

#guard detainable.justified
#guard !{ detainable with lessCoerciveSufficient := true }.justified
#guard !{ detainable with reasonableProspect := false }.justified
-- No risk of absconding and no hampering: still possible ("in particular").
#guard { detainable with riskOfAbsconding := false }.justified

#guard DetentionProcedure.compliant ⟨true, true, .exOfficio, true, true, true⟩ ⟨false, false⟩
#guard !DetentionProcedure.compliant ⟨true, true, .onApplication false, true, true, true⟩
  ⟨false, false⟩
#guard !DetentionProcedure.compliant ⟨true, true, .exOfficio, false, true, true⟩ ⟨false, false⟩
-- Emergency declared but the Commission not informed (Art. 18(2)).
#guard !DetentionProcedure.compliant ⟨true, true, .exOfficio, false, true, true⟩ ⟨true, false⟩
#guard DetentionProcedure.compliant ⟨true, true, .exOfficio, false, true, true⟩ ⟨true, true⟩
#guard DetentionProcedure.compliant ⟨false, true, .none, true, true, true⟩ ⟨false, false⟩

def maxRegime : Regime := ⟨6, 12⟩
def lackOfCoop : ExtensionFacts := ⟨true, false, true⟩
def noGroundExt : ExtensionFacts := ⟨false, false, true⟩

#guard maxRegime.compliant && !Regime.compliant ⟨6, 13⟩ && !Regime.compliant ⟨7, 0⟩
#guard maxMonths maxRegime lackOfCoop == 18
#guard maxMonths maxRegime noGroundExt == 6
#guard maxMonths ⟨3, 12⟩ ⟨false, true, true⟩ == 15
#guard releaseBy maxRegime lackOfCoop ⟨2026, 3, 15⟩ == ⟨2027, 9, 15⟩
#guard releaseBy maxRegime noGroundExt ⟨2026, 3, 15⟩ == ⟨2026, 9, 15⟩
#guard releaseBy maxRegime noGroundExt ⟨2026, 8, 31⟩ == ⟨2027, 2, 28⟩
#guard limitDays maxRegime lackOfCoop ⟨2026, 3, 15⟩ == 549

-- Kadzoev-like history: removal detention before the Directive applied, during the suspension
-- of the removal decision, then ordinary removal detention, plus asylum detention.
def history : List Spell :=
  [⟨.removalBeforeDirective, 300⟩, ⟨.asylum, 120⟩, ⟨.removalSuspended, 200⟩, ⟨.removal, 60⟩]

#guard countedDays history == 560
#guard physicalDays history == 680
-- The first counted spell starts on 1 February 2010, before the transposition deadline.
#guard limitDays maxRegime lackOfCoop ⟨2010, 2, 1⟩ == 546
#guard mustRelease maxRegime lackOfCoop ⟨2010, 2, 1⟩ history detainable
#guard !mustRelease maxRegime lackOfCoop ⟨2010, 2, 1⟩ (history.drop 1) detainable
#guard mustRelease maxRegime lackOfCoop ⟨2010, 2, 1⟩ (history.drop 1)
  { detainable with reasonableProspect := false }

/-! ## Arts. 16 to 18 -/

def adultSpecialised : Conditions :=
  ⟨.specialised, false, true, true, true, true, false, false, false, false⟩

#guard adultSpecialised.compliant ⟨false, false⟩
#guard !{ adultSpecialised with facility := .prisonSeparated }.compliant ⟨false, false⟩
/-- Prison accommodation, separated, no specialised facility available. -/
def prisonNoChoice : Conditions :=
  { adultSpecialised with facility := .prisonSeparated, noSpecialisedAvailable := true }

#guard prisonNoChoice.compliant ⟨false, false⟩
#guard !{ adultSpecialised with facility := .prisonMixed }.compliant ⟨true, false⟩
#guard { adultSpecialised with facility := .prisonMixed }.compliant ⟨true, true⟩
-- A family with minors without separate accommodation.
/-- A family with minors, detained as a last resort, without separate accommodation. -/
def familyShared : Conditions :=
  { adultSpecialised with minorOrFamily := true, lastResortMinor := true, minorCare := true }

#guard !familyShared.compliant ⟨false, false⟩
#guard familyShared.compliant ⟨true, true⟩

/-! ## El Dridi -/

-- An overstayer who disobeyed an administrative order to leave (El Dridi).
#guard !prisonSentenceCompatible ⟨false, false⟩ ⟨true, false, false, false⟩ true
#guard !prisonSentenceCompatible ⟨true, true⟩ ⟨true, false, false, false⟩ true

end EuLaw.Migration.Return.Tests
