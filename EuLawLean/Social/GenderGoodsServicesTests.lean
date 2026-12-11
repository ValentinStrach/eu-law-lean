import EuLawLean.Social.GenderGoodsServices

/-!
# Tests: Directive 2004/113/EC, equal treatment of men and women in goods and services

Concrete cases checked at build time. The providers, contracts and national choices are invented
illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.GenderGoodsServicesTests

open EuLaw.Time
open EuLaw.Social.GenderGoodsServices
open EuLaw.Social.EqualTreatment (Ground Test Proceedings)

/-! ## Scope (Art. 3) -/

-- A hairdresser charges women more for the same short haircut: direct discrimination.
def haircut : Case := { conduct := .direct .sex true true }
#guard haircut.discrimination

-- The same difference in a magazine's advertising content is excluded (Art. 3(3)).
def advert : Case := { supply := { kind := .mediaAdvertisingContent }, conduct := .direct .sex true true }
#guard !advert.discrimination

-- A single-sex school: education is excluded (Art. 3(3)).
def school : Case := { supply := { kind := .education }, conduct := .direct .sex true true }
#guard !school.discrimination

-- Recruitment is a matter of employment (Art. 3(4)).
def hiring : Case := { supply := { kind := .employment }, conduct := .direct .sex true true }
#guard !hiring.discrimination

-- Self-employment covered by other acts is excluded, otherwise covered (Art. 3(4)).
def selfEmpCovered : Case := { supply := { kind := .selfEmployment true }, conduct := .direct .sex true true }
def selfEmpNotCovered : Case := { supply := { kind := .selfEmployment false }, conduct := .direct .sex true true }
#guard !selfEmpCovered.discrimination
#guard selfEmpNotCovered.discrimination

-- A room let in the landlord's own flat to friends only: private and family life (Art. 3(1)).
def privateRoom : Case := { supply := { outsidePrivateFamilyLife := false }, conduct := .direct .sex true true }
#guard !privateRoom.discrimination

-- An occupational pension scheme is not separate from employment (recital 15).
def occupationalScheme : Case := { supply := { kind := .insurance false }, conduct := .direct .sex true true }
def privateInsurance : Case := { supply := { kind := .insurance true }, conduct := .direct .sex true true }
#guard !occupationalScheme.discrimination
#guard privateInsurance.discrimination

-- A landlord refuses a tenant for bad references, not sex (Art. 3(2)).
def references : Case := { conduct := .direct .nationality true true }
#guard !references.discrimination

/-! ## Conduct (Arts. 2 and 4) -/

-- A car rental firm refuses a pregnant woman: discrimination even if positive action is pleaded.
def pregnantRenter : Case := { conduct := .pregnancyMaternity true, defences := { positiveAction := true } }
#guard pregnantRenter.discrimination

-- A minimum height for a gym membership disadvantages women, not justified.
def heightRule : Case := { conduct := .indirect true }
#guard heightRule.discrimination

-- The same rule, objectively justified (Art. 2(b)).
def heightRuleJustified : Case := { conduct := .indirect true, defences := { objective := ⟨true, true, true⟩ } }
#guard !heightRuleJustified.discrimination

-- Harassment: all four elements needed (Art. 2(c)).
def harass : Case := { conduct := .harassment true true true true }
def harassNoEnv : Case := { conduct := .harassment true true true false }
#guard harass.discrimination
#guard !harassNoEnv.discrimination

-- Sexual harassment without a hostile environment (Art. 2(d)).
def sexHarass : Case := { conduct := .sexualHarassment true true true }
#guard sexHarass.discrimination

-- Wanted conduct is not harassment.
def wanted : Case := { conduct := .sexualHarassment false true true }
#guard !wanted.discrimination

-- A decision based on rejection of advances (Art. 4(3)) and an instruction (Art. 4(4)).
def retaliation : Case := { conduct := .decisionOnRejectionOrSubmission true }
def instructed : Case := { conduct := .instruction true }
#guard retaliation.discrimination
#guard instructed.discrimination

/-! ## Single-sex provision (Art. 4(5)) and positive action (Art. 6) -/

-- A women-only shelter for victims of violence.
def shelter : Case := { conduct := .direct .sex true true, defences := { singleSex := some ⟨.victimProtection, true, true⟩ } }
#guard !shelter.discrimination

-- A single-sex sports event, appropriate and necessary.
def race : Case := { conduct := .direct .sex true true, defences := { singleSex := some ⟨.sport, true, true⟩ } }
#guard !race.discrimination

-- A men-only discount night: aim found not legitimate.
def ladiesNight : Case := { conduct := .direct .sex true true, defences := { singleSex := some ⟨.other false, true, true⟩ } }
#guard ladiesNight.discrimination

-- A private club for one sex whose exclusion is not necessary.
def club : Case := { conduct := .direct .sex true true, defences := { singleSex := some ⟨.freedomOfAssociation, true, false⟩ } }
#guard club.discrimination

-- A positive action measure (Art. 6).
def positive : Case := { conduct := .direct .sex true true, defences := { positiveAction := true } }
#guard !positive.discrimination

-- A single-sex justification does not excuse harassment.
def harassShelter : Case := { conduct := .harassment true true true true, defences := { singleSex := some ⟨.victimProtection, true, true⟩ } }
#guard harassShelter.discrimination

/-! ## Actuarial factors (Art. 5, C-236/09) -/

def derogating : NationalLaw := { derogation := some ⟨⟨2007, 6, 1⟩, true⟩ }
def lateDerogation : NationalLaw := { derogation := some ⟨⟨2008, 1, 15⟩, true⟩ }
def unisexState : NationalLaw := {}
def deferring : NationalLaw := { pregnancyDeferral := some ⟨2009, 12, 21⟩ }
def overDeferring : NationalLaw := { pregnancyDeferral := some ⟨2011, 1, 1⟩ }

-- A life assurance contract priced on sex with accurate data.
def lifeAt (d : Date) : Contract :=
  { concluded := d, sexUsed := true, sexDifference := true,
    determiningFactor := true, accurateData := true, proportionate := true }

-- Concluded in 2006: the Directive imposes nothing yet.
#guard (lifeAt ⟨2006, 5, 1⟩).compliant unisexState
-- On 21 December 2007 itself: not yet "after" that date.
#guard (lifeAt ⟨2007, 12, 21⟩).compliant unisexState
-- On 22 December 2007 without a derogation: non-compliant.
#guard !(lifeAt ⟨2007, 12, 22⟩).compliant unisexState
-- In 2010 with a timely derogation: compliant.
#guard (lifeAt ⟨2010, 6, 1⟩).compliant derogating
-- On 20 December 2012: still covered by the derogation.
#guard (lifeAt ⟨2012, 12, 20⟩).compliant derogating
-- On 21 December 2012: Art. 5(2) is invalid.
#guard !(lifeAt ⟨2012, 12, 21⟩).compliant derogating
-- In 2026: invalid.
#guard !(lifeAt ⟨2026, 3, 1⟩).compliant derogating
-- A derogation decided after 21 December 2007 never covers a contract.
#guard !(lifeAt ⟨2010, 6, 1⟩).compliant lateDerogation
-- Inaccurate data: no derogation (Art. 5(2)).
def lifeBadData : Contract := { lifeAt ⟨2010, 6, 1⟩ with accurateData := false }
#guard !lifeBadData.compliant derogating
-- Sex used but no resulting difference: compliant (Art. 5(1)).
def lifeNeutral : Contract := { concluded := ⟨2026, 3, 1⟩, sexUsed := true, sexDifference := false }
#guard lifeNeutral.compliant unisexState

-- Pregnancy costs (Art. 5(3)).
def maternityAt (d : Date) : Contract :=
  { concluded := d, sexUsed := false, sexDifference := false, pregnancyCostsDifference := true }
#guard !(maternityAt ⟨2008, 6, 1⟩).compliant unisexState
#guard (maternityAt ⟨2008, 6, 1⟩).compliant deferring
#guard !(maternityAt ⟨2009, 12, 22⟩).compliant deferring
-- A deferral beyond 21 December 2009 is capped.
#guard pregnancyRuleStart overDeferring = ⟨2009, 12, 21⟩
#guard !(maternityAt ⟨2010, 6, 1⟩).compliant overDeferring
-- Even a valid derogation does not cover pregnancy costs.
def lifeMaternity2010 : Contract := { lifeAt ⟨2010, 6, 1⟩ with pregnancyCostsDifference := true }
#guard !lifeMaternity2010.compliant derogating

/-! ## Remedies (Arts. 8 to 10) -/

#guard procedureAvailable true true
#guard compensationCompliant 500000 none
#guard compensationCompliant 500000 (some 1000000)
#guard !compensationCompliant 500000 (some 100000)

-- Burden of proof.
#guard burdenShifts .person .civil false true
#guard !burdenShifts .person .civil false false
#guard !burdenShifts .person .criminal true true
#guard !burdenShifts .person .inquisitorial false true
#guard burdenShifts .person .inquisitorial true true
#guard burdenShifts (.association true true) .administrative false true
#guard !burdenShifts (.association true false) .civil false true
#guard respondentLiable .person .civil false true false false
#guard !respondentLiable .person .civil false true true false
#guard !respondentLiable .person .criminal false true false false
#guard respondentLiable .person .criminal false true false true

#guard victimisation true true
#guard !victimisation true false

/-! ## Equality bodies (Art. 12, Directive 2024/1499) and dates -/

#guard (Art12Competencies.mk true true true).compliant
#guard !(Art12Competencies.mk true false true).compliant
#guard equalityBodyRegime ⟨2026, 6, 18⟩ = .art12
#guard equalityBodyRegime ⟨2026, 6, 19⟩ = .dir2024_1499
#guard equalityBodyRegime ⟨2026, 12, 11⟩ = .dir2024_1499

#guard (Penalties.mk true true true).adequate
#guard !(Penalties.mk true true false).adequate
#guard memberStateReport 0 = ⟨2009, 12, 21⟩
#guard memberStateReport 3 = ⟨2024, 12, 21⟩
#guard transpositionDeadline = art5Date

end EuLaw.Social.GenderGoodsServicesTests
