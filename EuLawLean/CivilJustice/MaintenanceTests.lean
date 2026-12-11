import EuLawLean.CivilJustice.Maintenance

/-!
# Regulation 4/2009 (maintenance): tests

Typical cross-border maintenance situations. All parties are fictitious.
-/

namespace EuLaw.CivilJustice.Maintenance.Tests

open EuLaw.Time
open EuLaw.CivilJustice.Maintenance
open EuLaw.CivilJustice.BrusselsIa.Country

/-! ## Scope and dates (Arts. 1, 75, 76) -/

#guard Relationship.inScope .affinity
#guard !Relationship.inScope .nonFamily
#guard appliesToProceedings ⟨2011, 6, 18⟩
#guard !appliesToProceedings ⟨2011, 6, 17⟩
#guard ageOn ⟨2008, 3, 15⟩ ⟨2026, 3, 14⟩ = 17
#guard ageOn ⟨2008, 3, 15⟩ ⟨2026, 3, 15⟩ = 18
#guard appliesChapterIII IE
#guard !appliesChapterIII DK
#guard appliesRegulation DK

/-! ## Jurisdiction (Arts. 3 to 7) -/

-- A divorcing wife in Belgium, husband in the Netherlands; Belgian divorce court seised on the
-- basis of the spouses' last common residence.
def divorceCase : Claim :=
  { relationship := .spouses
    creditorResidence := .BE
    debtorResidence := .NL
    statusProceedings := some ⟨.BE, false⟩ }

#guard (jurisdiction divorceCase).heads = [⟨NL, .defendantResidence⟩, ⟨BE, .creditorResidence⟩, ⟨BE, .ancillaryStatus⟩]

-- The same divorce court seised only on the claimant's nationality: no ancillary head (Art. 3(c)).
def divorceNationality : Claim := { divorceCase with statusProceedings := some ⟨.FR, true⟩ }

#guard (jurisdiction divorceNationality).heads.length = 2

-- Former spouses choose Austrian courts, Austria being their last common residence for 3 years.
def exSpousesChoice : Claim :=
  { relationship := .formerSpouses
    creditorResidence := .IT
    debtorResidence := .DE
    agreement := some { chosen := .AT, inWriting := true, lastCommonResidenceMonths := 36 } }

#guard (jurisdiction exSpousesChoice).heads = [⟨AT, .choice⟩]

-- The same choice made orally is invalid (Art. 4(2)): Art. 3 heads apply.
def oralChoice : Claim :=
  { exSpousesChoice with agreement := some { chosen := .AT, inWriting := false, lastCommonResidenceMonths := 36 } }

#guard (jurisdiction oralChoice).heads = [⟨DE, .defendantResidence⟩, ⟨IT, .creditorResidence⟩]

-- A child of 16: the parents' choice of French courts is ignored (Art. 4(3)).
def childChoice : Claim :=
  { relationship := .parentToChild
    childAge := some 16
    creditorResidence := .PL
    debtorResidence := .IE
    creditorNationalities := [.FR]
    debtorNationalities := [.FR]
    agreement := some { chosen := .FR, inWriting := true } }

#guard (jurisdiction childChoice).heads = [⟨IE, .defendantResidence⟩, ⟨PL, .creditorResidence⟩]

-- An adult child of 20 may agree on the courts of the common nationality.
def adultChildChoice : Claim := { childChoice with childAge := some 20 }

#guard (jurisdiction adultChildChoice).heads = [⟨FR, .choice⟩]

-- Exclusive choice of Swiss courts between spouses: the Lugano Convention applies (Art. 4(4)).
def swissChoice : Claim :=
  { relationship := .spouses
    creditorResidence := .CH
    debtorResidence := .DE
    agreement := some { chosen := .CH, inWriting := true } }

#guard match jurisdiction swissChoice with | .luganoConvention s => s == CH | _ => false

-- Both parties live in the United States; both are Portuguese: subsidiary jurisdiction (Art. 6).
def expatriates : Claim :=
  { relationship := .spouses
    creditorResidence := .US
    debtorResidence := .US
    creditorNationalities := [.PT]
    debtorNationalities := [.PT, .US] }

#guard (jurisdiction expatriates).heads = [⟨PT, .subsidiary⟩]

-- A Lugano court has jurisdiction: Art. 6 gives nothing.
#guard (jurisdiction { expatriates with luganoCourtCompetent := true }).heads = []

-- No common nationality; proceedings impossible in the third State; sufficient link with Spain.
def necessityCase : Claim :=
  { relationship := .parentToChild
    childAge := some 5
    creditorResidence := .other
    debtorResidence := .other
    necessity := some ⟨.ES, true, true⟩ }

#guard (jurisdiction necessityCase).heads = [⟨ES, .necessitatis⟩]

-- A contractual annuity between strangers is out of scope.
#guard match jurisdiction { necessityCase with relationship := .nonFamily } with | .outOfScope => true | _ => false

-- The defendant appears in Italy to contest jurisdiction: no head (Art. 5).
#guard (jurisdiction { expatriates with appearance := some ⟨.IT, true⟩ }).heads = [⟨PT, .subsidiary⟩]

/-! ## Limit on proceedings (Art. 8) -/

def swedishDecision : ModificationBid :=
  { origin := .SE
    creditorResidentAtDecision := true
    creditorStillResident := true
    forum := .FI }

#guard swedishDecision.barred
#guard !{ swedishDecision with creditorStillResident := false }.barred
#guard !{ swedishDecision with agreedUnderArt4 := true }.barred
-- Art. 8(2)(c) only concerns a Hague Contracting State of origin.
#guard { swedishDecision with originDeclines := true }.barred
#guard !{ swedishDecision with origin := .NO, originHagueContracting := true, originDeclines := true }.barred

/-! ## Lis pendens and related actions (Arts. 12, 13) -/

def concurrent : Concurrent :=
  { first := ⟨.DE, ⟨2026, 2, 1⟩⟩
    second := ⟨.AT, ⟨2026, 3, 1⟩⟩
    sameCauseAndParties := true }

#guard secondCourtAction concurrent = .stay
#guard secondCourtAction { concurrent with firstEstablished := true } = .decline
#guard secondCourtAction { concurrent with sameCauseAndParties := false, related := true } = .mayStay
#guard secondCourtAction { concurrent with sameCauseAndParties := false, related := true, consolidationPossible := true } = .mayStayOrDecline
#guard secondCourtAction { concurrent with first := ⟨.DE, ⟨2026, 4, 1⟩⟩ } = .proceed

/-! ## Applicable law (Art. 15, 2007 Hague Protocol) -/

-- A child in Spain claims from the father in Germany before a Spanish court: Spanish law.
def childLaw : LawCase :=
  { forum := .ES
    relationship := .parentToChild
    creditorAge := 10
    creditorResidence := .ES
    debtorResidence := .DE
    obtainable := [.ES, .DE] }

#guard applicableLaw childLaw = some (ES, .creditorResidence)

-- The child seises the German court of the father's residence: German law first (Art. 4(3)).
def childInGermany : LawCase := { childLaw with forum := .DE }

#guard applicableLaw childInGermany = some (DE, .lexFori)

-- German law gives nothing: back to the creditor's residence.
#guard applicableLaw { childInGermany with obtainable := [.ES] } = some (ES, .creditorResidence)

-- Neither law gives maintenance; common Italian nationality (Art. 4(4)).
#guard applicableLaw { childInGermany with obtainable := [.IT], commonNationality := some .IT } = some (IT, .commonNationality)

-- Before a Spanish court, Spanish law gives nothing: lex fori is the same, then nationality.
#guard applicableLaw { childLaw with obtainable := [] } = some (ES, .lexFori)

-- A niece of 25 claims from her aunt: no cascade, Art. 3 law.
#guard applicableLaw { childLaw with relationship := .otherFamily, creditorAge := 25, obtainable := [] } = some (ES, .creditorResidence)

-- Spouses: the wife lives in Portugal, the marriage was centred in France; the husband objects.
def spousesLaw : LawCase :=
  { forum := .PT
    relationship := .spouses
    creditorAge := 45
    creditorResidence := .PT
    debtorResidence := .FR
    spouseObjects := true
    closerConnection := some .FR }

#guard applicableLaw spousesLaw = some (FR, .closerConnection)
#guard applicableLaw { spousesLaw with spouseObjects := false } = some (PT, .creditorResidence)

-- A designation in writing of Belgian law by adults; ignored for a creditor of 17.
def beDesignation : Designation := { law := .BE, permittedBasis := true, inWriting := true }

def designated : LawCase := { spousesLaw with designation := some beDesignation }

#guard applicableLaw designated = some (BE, .designation)
#guard applicableLaw { childLaw with creditorAge := 17, designation := some beDesignation } = some (ES, .creditorResidence)
-- Art. 8(5): manifestly unfair and the parties were not informed: not applied.
#guard applicableLaw { spousesLaw with designation := some { beDesignation with unfairUninformed := true } } = some (FR, .closerConnection)
-- Art. 7: designation of the forum's law for the proceeding prevails.
#guard applicableLaw { designated with proceedingDesignation := true } = some (PT, .proceedingDesignation)
-- Art. 3(2): the creditor moved from Spain to Italy on 1 March 2025.
#guard creditorLawOn [(⟨2020, 1, 1⟩, ES), (⟨2025, 3, 1⟩, IT)] ⟨2025, 2, 28⟩ = some ES
#guard creditorLawOn [(⟨2020, 1, 1⟩, ES), (⟨2025, 3, 1⟩, IT)] ⟨2025, 3, 1⟩ = some IT
#guard creditorLawOn [(⟨2020, 1, 1⟩, ES)] ⟨2019, 1, 1⟩ = none
-- Arts. 11 and 14.
#guard Matter.governedByApplicableLaw .limitation
#guard !Matter.governedByApplicableLaw .proceduralCapacity
#guard !AmountFactors.compliant ⟨true, false, true⟩

-- Danish courts do not apply Chapter III.
#guard applicableLaw { childLaw with forum := .DK } = none

-- Special defence of an uncle: no obligation under the debtor's law nor common nationality.
#guard LawCase.specialDefence { childLaw with relationship := .otherFamily } (fun s => s == ES)
#guard !LawCase.specialDefence childLaw (fun s => s == ES)

/-! ## Recognition and enforcement (Chapter IV) -/

#guard route FR DE = .noExequatur
#guard route IE DE = .noExequatur
#guard route DK SE = .exequatur
#guard route FR FR = .notCovered
#guard route US FR = .notCovered

def objection : Objection :=
  { elapsedYears := 6
    limitationOrigin := 5
    limitationEnforcement := 10 }

-- The longer period (10 years) has not run.
#guard art21 objection = .enforce
#guard art21 { objection with elapsedYears := 10 } = .refuse
#guard art21 { objection with suspendedInOrigin := true } = .suspend
#guard art21 { objection with irreconcilable := true } = .mayRefuse
#guard art21 { objection with irreconcilable := true, modification := true } = .enforce
#guard art21 { objection with reviewPending := true } = .maySuspend
#guard art21 { objection with debtorApplies := false, elapsedYears := 20 } = .enforce

#guard art24Refused { publicPolicy := true }
#guard art24Refused { defaultWithoutService := true }
#guard !art24Refused { defaultWithoutService := true, failedToChallenge := true }
#guard !art24Refused { irreconcilableLocal := true, modification := true }

-- Service of a Danish declaration in Copenhagen on Friday 2 October 2026.
#guard appealPeriodDays DK DK = 30
#guard appealPeriodDays DK SE = 45
#guard appealPeriodDays DK US = 30
-- 30 days end on Sunday 1 November 2026: moved to Monday 2 November.
#guard Date.ofDays (appealDeadline [] ⟨2026, 10, 2⟩ DK DK) = ⟨2026, 11, 2⟩
-- 45 days end on Monday 16 November 2026.
#guard Date.ofDays (appealDeadline [] ⟨2026, 10, 2⟩ DK SE) = ⟨2026, 11, 16⟩
#guard Date.ofDays (declarationDeadline [] ⟨2026, 10, 2⟩) = ⟨2026, 11, 2⟩
#guard Date.ofDays (appealDecisionDeadline [] ⟨2026, 10, 2⟩) = ⟨2026, 12, 31⟩

/-! ## Legal aid (Arts. 44 to 47) -/

#guard legalAid { art56 := some .establishment, relationship := .parentToChild, creditorAge := 20 } = .free
#guard legalAid { art56 := some .establishment, relationship := .parentToChild, creditorAge := 20, manifestlyUnfounded := true } = .freeButRefusable
#guard legalAid { art56 := some .enforcement, relationship := .parentToChild, creditorAge := 20, manifestlyUnfounded := true } = .free
#guard legalAid { art56 := some .establishment, relationship := .parentToChild, creditorAge := 21 } = .nationalLaw
#guard legalAid { art56 := some .establishment, relationship := .spouses, creditorAge := 40 } = .nationalLaw
#guard legalAid { relationship := .spouses, creditorAge := 40, recognitionOrEnforcement := true, aidInOrigin := true } = .mostFavourable
#guard !securityForCostsAllowed

end EuLaw.CivilJustice.Maintenance.Tests
