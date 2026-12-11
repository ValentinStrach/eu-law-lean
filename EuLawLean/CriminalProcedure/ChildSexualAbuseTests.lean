import EuLawLean.CriminalProcedure.ChildSexualAbuse

/-!
# Directive 2011/93/EU: tests

Worked cases for `ChildSexualAbuse.lean`. The cases are invented and typical of the situations
the Directive addresses (a teacher abusing a pupil, grooming online, a website hosted abroad).
National ages of consent are examples: 15 and 16.
-/

namespace EuLaw.CriminalProcedure.ChildSexualAbuseTests

open EuLaw.Time EuLaw.CriminalProcedure.ChildSexualAbuse
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 26 to 30) -/

#guard entryIntoForce == ⟨2011, 12, 17⟩
#guard transpositionDeadline == ⟨2013, 12, 18⟩
#guard reportsDue == ⟨2015, 12, 18⟩
-- Recitals 51 and 52: Ireland bound, Denmark not.
#guard bound .ireland
#guard !bound .denmark
#guard frameworkDecisionReplaced .otherMemberState

/-! ## Art. 2: definitions and age bands -/

#guard isChild 17
#guard !isChild 18
-- Age of consent 15: a 14-year-old is below, a 15-year-old has reached it ("over that age").
#guard Band.ofAge 14 15 == .below
#guard Band.ofAge 15 15 == .reached
#guard Band.ofAge 15 16 == .below
-- Art. 2(a): an 18-year-old is not a child, so no band applies.
#guard bandOf 18 15 == none
#guard bandOf 17 15 == some .reached

/-! ## Arts. 3 to 6: the penalty table -/

#guard minMaxYears .a3p2 .below == some 1
#guard minMaxYears .a3p2 .reached == none
#guard minMaxYears .a3p3 .below == some 2
#guard minMaxYears .a3p4 .below == some 5
#guard minMaxYears .a3p4 .reached == none
#guard minMaxYears .a3p5i .below == some 8
#guard minMaxYears .a3p5i .reached == some 3
#guard minMaxYears .a3p5ii .reached == some 3
#guard minMaxYears .a3p5iii .below == some 10
#guard minMaxYears .a3p5iii .reached == some 5
#guard minMaxYears .a3p6 .below == some 10
#guard minMaxYears .a4p2 .below == some 5
#guard minMaxYears .a4p2 .reached == some 2
#guard minMaxYears .a4p3 .below == some 8
#guard minMaxYears .a4p4 .reached == some 1
#guard minMaxYears .a4p5 .below == some 8
#guard minMaxYears .a4p6 .below == some 10
#guard minMaxYears .a4p7 .reached == some 2
#guard minMaxYears .a5p2 .reached == some 1
#guard minMaxYears .a5p3 .below == some 1
#guard minMaxYears .a5p4 .below == some 2
#guard minMaxYears .a5p5 .reached == some 2
#guard minMaxYears .a5p6 .below == some 3
#guard minMaxYears .a6p1 .below == some 1
#guard minMaxYears .a6p1 .reached == none
-- Art. 6(2): punishable below the age of consent but with no figure.
#guard minMaxYears .a6p2 .below == none
#guard inScope .a6p2 .below
#guard !inScope .a6p2 .reached

-- A teacher (position of trust) with a 13-year-old pupil, age of consent 15.
def pupilBand : Band := Band.ofAge 13 15
#guard minMaxYears .a3p5i pupilBand == some 8
-- A national maximum of 6 years is too low; 8 or 12 years comply.
#guard !nationalMaxCompliant .a3p5i pupilBand 6
#guard nationalMaxCompliant .a3p5i pupilBand 8
#guard nationalMaxCompliant .a3p5i pupilBand 12
-- The same teacher with a 16-year-old pupil: 3 years suffice.
#guard nationalMaxCompliant .a3p5i (Band.ofAge 16 15) 3

/-! ## Aggravated variants -/

#guard dominates .a3p4 .a3p5iii .below
#guard dominates .a4p5 .a4p6 .reached
-- Distribution does not dominate production the other way round.
#guard !dominates .a5p6 .a5p4 .below
-- Cross-band: abuse of trust over the age of consent (3) is below the basic offence (5).
#guard (minMaxYears .a3p5i .reached).getD 0 < (minMaxYears .a3p4 .below).getD 0

/-! ## Arts. 5(7), 5(8) and 7 -/

#guard art5_7Discretion .appearingChild 19
#guard !art5_7Discretion .appearingChild 16
#guard !art5_7Discretion .explicitConduct 19
#guard art5_8Discretion .a5p2 .realisticImages true true true
#guard !art5_8Discretion .a5p4 .realisticImages true true true
#guard !art5_8Discretion .a5p6 .realisticImages true true false
-- Art. 7(2): attempt for distribution, not for attending a performance or possession.
#guard punishable .attempt .a5p4 .below
#guard !punishable .attempt .a4p4 .below
#guard !punishable .attempt .a5p2 .reached
#guard punishable .incitementOrAiding .a4p4 .reached
#guard !punishable .principal .a3p4 .reached

/-! ## Art. 8: consensual activities -/

def teenCouple : ConsensualFacts :=
  { peers := true, consensual := true, reachedConsent := true, consensualRelationship := true,
    childrenConsented := true, privateUse := true, noAbuse := true, noExploitation := true,
    noRemuneration := true }
def paidShow : ConsensualFacts := { teenCouple with noRemuneration := false }
#guard art8Discretion .a3p4 teenCouple
-- Peers but not consensual: no discretion.
#guard !art8Discretion .a3p4 { teenCouple with consensual := false }
#guard art8Discretion .a5p6 teenCouple
#guard art8Discretion .a4p4 teenCouple
#guard !art8Discretion .a4p4 paidShow
#guard !art8Discretion .a5p4 teenCouple

/-! ## Art. 9: aggravating circumstances -/

def allRelevant : Circumstance → Bool := fun _ => true
def allButTrust : Circumstance → Bool := fun c => c != .abuseOfTrust
-- Abuse of trust is constituent in 3(5)(i), so national law need not list it there.
#guard art9Compliant .a3p5i allRelevant allButTrust
#guard !art9Compliant .a3p4 allRelevant allButTrust
#guard art9Required .a3p4 allRelevant .familyMember

/-! ## Arts. 11 to 14 -/

#guard confiscationAvailable .a5p4
#guard !confiscationAvailable .a6p1
#guard finesMandatory .leadingPosition
#guard !finesMandatory .lackOfSupervision
#guard leadingPosition false true false
#guard victimNonPunishment .a4p6 true
#guard !victimNonPunishment .a4p4 true
#guard !victimNonPunishment .a5p4 true

/-! ## Art. 15(2): prosecution after majority -/

#guard afterMajorityRequired .a3p2 false .explicitConduct
#guard afterMajorityRequired .a4p7 false .explicitConduct
#guard !afterMajorityRequired .a4p4 true .explicitConduct
#guard afterMajorityRequired .a5p6 true .sexualOrgans
#guard !afterMajorityRequired .a5p6 true .realisticImages
#guard !afterMajorityRequired .a5p6 false .explicitConduct
#guard !afterMajorityRequired .a5p4 true .explicitConduct

-- Victim born 1 March 2010, abused on 1 June 2018 (aged 8); majority at 18 on 1 March 2028.
def birth : Date := ⟨2010, 3, 1⟩
def abuse : Date := ⟨2018, 6, 1⟩
#guard majorityDate birth 18 == ⟨2028, 3, 1⟩
-- Five years from the offence: expires 1 June 2023, before majority.
#guard (Limitation.mk .offence 5).expiry birth abuse 18 == ⟨2023, 6, 1⟩
#guard !art15_2Compliant ⟨.offence, 5⟩ birth abuse 18 true
-- Twenty years from the offence: expires 2038, ten years after majority.
#guard art15_2Compliant ⟨.offence, 20⟩ birth abuse 18 true
-- Ten years from majority: expires 1 March 2038.
#guard (Limitation.mk .majority 10).expiry birth abuse 18 == ⟨2038, 3, 1⟩
#guard art15_2Compliant ⟨.majority, 10⟩ birth abuse 18 true
-- A period that runs after majority but is not sufficient for the gravity fails.
#guard !art15_2Compliant ⟨.majority, 1⟩ birth abuse 18 false
-- Zero years from majority leaves no time after majority.
#guard !art15_2Compliant ⟨.majority, 0⟩ birth abuse 18 true

/-! ## Art. 17: jurisdiction -/

-- A national abusing a child abroad (3(4)).
def abroad : JurisdictionFacts :=
  { offence := .a3p4, form := .principal, inTerritory := false, offenderNational := true,
    ictAccessedFromTerritory := false, ictRelevant := false }
#guard mandatoryJurisdiction abroad
#guard !conditionAllowed .doubleCriminality abroad
#guard !conditionAllowed .victimReportOrDenunciation abroad
-- Distribution (5(4)) abroad by a national: double criminality may be required (not in 17(4)).
def distributionAbroad : JurisdictionFacts := { abroad with offence := .a5p4 }
#guard conditionAllowed .doubleCriminality distributionAbroad
#guard !conditionAllowed .victimReportOrDenunciation distributionAbroad
-- Inciting 3(4) abroad: Art. 7 is not listed in 17(4).
def incitementAbroad : JurisdictionFacts := { abroad with form := .incitementOrAiding }
#guard conditionAllowed .doubleCriminality incitementAbroad
-- A foreigner abroad running a website accessed from the territory (5(5)): covered.
def foreignSite : JurisdictionFacts :=
  { offence := .a5p5, form := .principal, inTerritory := false, offenderNational := false,
    ictAccessedFromTerritory := true, ictRelevant := false }
#guard mandatoryJurisdiction foreignSite
-- The same for a pornographic performance (Art. 4): Art. 17(3) does not list Art. 4.
def foreignShow : JurisdictionFacts := { foreignSite with offence := .a4p2 }
#guard !mandatoryJurisdiction foreignShow
-- Grooming by ICT (6(1)) from abroad: covered.
#guard mandatoryJurisdiction { foreignSite with offence := .a6p1 }
#guard mustInformCommission .offenderHabitualResident false
#guard !mustInformCommission .offenderHabitualResident true

/-! ## Art. 18(3): presumption of childhood -/

#guard treatedAsChild none true
#guard !treatedAsChild none false
#guard !treatedAsChild (some 19) true

/-! ## Art. 25: websites -/

#guard removalDuty true == .ensurePromptRemoval
#guard removalDuty false == .endeavourRemoval
def goodBlock : BlockingMeasure :=
  { transparentProcedure := true, necessaryAndProportionate := true, usersInformed := true,
    judicialRedress := true }
#guard blockingLawful goodBlock
#guard !blockingLawful { goodBlock with usersInformed := false }
#guard !blockingRequired

end EuLaw.CriminalProcedure.ChildSexualAbuseTests
