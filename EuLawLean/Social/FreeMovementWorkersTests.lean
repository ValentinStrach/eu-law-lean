import EuLawLean.Social.FreeMovementWorkers

/-!
# Tests: Regulation (EU) No 492/2011

Invented situations: a Polish welder employed in Germany, a Portuguese teacher applying for a post
in Ireland, a collective agreement with a nationality-based bonus, a residence requirement for a
funeral payment, a Spanish cook's daughter in a French school.
-/

namespace EuLaw.Social.FreeMovementWorkersTests

open EuLaw.Time EuLaw.Institutions EuLaw.Social.FreeMovementWorkers

/-- A Polish welder working in Germany. -/
def welder : Worker := ⟨.memberState .poland, .germany⟩

/-- A German national working in Germany. -/
def german : Worker := ⟨.memberState .germany, .germany⟩

/-- A third-country national working in Germany. -/
def thirdCountryWorker : Worker := ⟨.thirdCountry, .germany⟩

/-! ## Arts. 1 and 2 -/

#guard welder.isOtherMemberStateNational
#guard !german.isOtherMemberStateNational
#guard hasRightToEmployment welder .poland
#guard hasRightToEmployment welder .france
#guard !hasRightToEmployment thirdCountryWorker .poland
#guard priorityClass welder == priorityClass german
#guard priorityClass thirdCountryWorker == 1
#guard exchangeAllowed true false
#guard !exchangeAllowed true true

/-! ## Art. 3 -/

#guard ({ kind := .specialRecruitment } : Measure).doesNotApply
#guard ({ kind := .restrictedAdvertising } : Measure).doesNotApply
#guard ({ kind := .registrationForNonResidents } : Measure).doesNotApply
#guard ({ limitsForeignNationals := true } : Measure).doesNotApply
#guard ({ keepsOtherNationalsAway := true } : Measure).doesNotApply
#guard !({} : Measure).doesNotApply

/-- Irish for a lecturer: Case C-379/87 Groener. -/
def irishForLecturer : LinguisticRequirement :=
  ⟨true, true, true, true, false⟩

#guard irishForLecturer.requiredByNatureOfPost
#guard !({ keepsOtherNationalsAway := true, linguistic := some irishForLecturer } :
  Measure).doesNotApply

/-- The same requirement, but the language must have been learnt in the national territory. -/
def irishLearntAtHome : LinguisticRequirement := { irishForLecturer with acquiredInTerritoryRequired := true }

#guard !irishLearntAtHome.requiredByNatureOfPost
#guard ({ keepsOtherNationalsAway := true, linguistic := some irishLearntAtHome } :
  Measure).doesNotApply

/-- A language level out of proportion to a cleaner's job. -/
def languageForCleaner : LinguisticRequirement :=
  ⟨false, false, false, true, false⟩

#guard !languageForCleaner.requiredByNatureOfPost

/-! ## Art. 4 -/

#guard !(Quota.mk true).appliesTo welder
#guard (Quota.mk true).appliesTo german
#guard (Quota.mk true).appliesTo thirdCountryWorker
#guard (Quota.mk false).appliesTo welder
#guard (Quota.mk true).asMeasure.doesNotApply

/-- A subsidy requires 75 percent national workers; three of four count. -/
def staff : List (Worker × Bool) :=
  [(german, true), (german, true), (welder, true), (thirdCountryWorker, true)]

#guard nationalWorkerCount staff == 3
#guard meetsMinimumPercentage staff 75
#guard !meetsMinimumPercentage staff 76
-- Without the recognition of the welder's qualifications, the share falls to 50 percent.
#guard nationalWorkerCount [(german, true), (welder, false)] == 1

/-! ## Arts. 5 and 6 -/

#guard sameAssistance 3 3
#guard !sameAssistance 3 2
#guard (Criterion.mk .medical 1 1).lawful
#guard !(Criterion.mk .vocational 1 2).lawful
#guard (Criterion.mk .other 2 1).lawful
#guard vocationalTestPermitted true true
#guard !vocationalTestPermitted true false

/-! ## Art. 7 -/

/-- A bonus for German nationals only. -/
def nationalityBonus : Rule := { domain := .remuneration, ground := .nationality, disadvantagesMigrants := true }

#guard !nationalityBonus.compliesWithArt7
-- Even with a justification the nationality rule fails.
#guard !({ nationalityBonus with justification := some ⟨true, true⟩ } : Rule).compliesWithArt7

/-- A funeral payment only if the burial is in the home State (Case C-237/94 O'Flynn). -/
def burialAtHome : Rule := { domain := .socialAdvantage, ground := .residence, disadvantagesMigrants := true }

#guard burialAtHome.indirectlyDiscriminatory
#guard !burialAtHome.compliesWithArt7
#guard ({ burialAtHome with justification := some ⟨true, true⟩ } : Rule).compliesWithArt7
#guard !({ burialAtHome with justification := some ⟨true, false⟩ } : Rule).compliesWithArt7
#guard !({ burialAtHome with justification := some ⟨false, true⟩ } : Rule).compliesWithArt7

/-- A neutral rule that does not hurt migrant workers. -/
def seniorityPay : Rule := { domain := .remuneration, ground := .other, disadvantagesMigrants := false }

#guard seniorityPay.compliesWithArt7

#guard ({ subject := .remuneration, rule := nationalityBonus } : Clause).isVoid
#guard ({ subject := .dismissal, rule := nationalityBonus } : Clause).isVoid
#guard !({ subject := .remuneration, rule := seniorityPay } : Clause).isVoid
#guard !({ subject := .otherMatter, rule := nationalityBonus } : Clause).isVoid

/-! ## Arts. 8 to 10 -/

#guard migrantHasRight .membership true false
#guard migrantHasRight .workersRepresentativeBodies true false
#guard !migrantHasRight .publicLawOffice true false
#guard !migrantHasRight .publicLawBodyManagement true false
#guard migrantHasRight .publicLawOffice true true
#guard !migrantHasRight .membership false false
#guard mayPutNameOnHousingList true true
#guard !mayPutNameOnHousingList false true
#guard familyConsideredResident true true
#guard !familyConsideredResident true false

/-- A Spanish cook working in France: her daughter residing in France is admitted. -/
def cook : Worker := ⟨.memberState .spain, .france⟩

#guard mustBeAdmitted cook true true .general
#guard mustBeAdmitted cook true true .apprenticeship
#guard mustBeAdmitted cook true true .vocational
#guard !mustBeAdmitted cook true false .general
#guard !mustBeAdmitted ⟨.memberState .france, .france⟩ true true .general

/-! ## Art. 42 -/

#guard entryIntoForceDate == ⟨2011, 6, 16⟩

/-! ## Non-vacuity -/

/-- Some rule complies with Art. 7, and some does not: the test is not trivial. -/
theorem art7_nonvacuous : ∃ r r' : Rule, r.compliesWithArt7 = true ∧ r'.compliesWithArt7 = false :=
  ⟨seniorityPay, nationalityBonus, by decide, by decide⟩

/-- Some measure is set aside and some applies. -/
theorem art3_nonvacuous : ∃ m m' : Measure, m.doesNotApply = true ∧ m'.doesNotApply = false :=
  ⟨⟨.specialRecruitment, false, false, none⟩, {}, by decide, by decide⟩

end EuLaw.Social.FreeMovementWorkersTests
