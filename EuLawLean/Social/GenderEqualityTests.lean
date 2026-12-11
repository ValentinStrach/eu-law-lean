import EuLawLean.Social.GenderEquality

/-!
# Tests: Directive 2006/54/EC

Invented situations: a logistics company paying warehouse staff, an insurer's occupational
pension scheme, a theatre casting roles, a returning mother and claims before and after the pay
transparency date of 7 June 2026. Amounts in euro cents.
-/

namespace EuLaw.Social.GenderEqualityTests

open EuLaw.Time EuLaw.Social.GenderEquality

/-! ## Arts. 1 and 2 -/

#guard Field.occupationalSchemes.chapters == [2]

/-- Art. 2(1)(e): a company car for private use is pay in kind. -/
def companyCar : Consideration := { fromEmployer := true, inRespectOfEmployment := true }
#guard companyCar.isPay

/- A statutory old-age pension is not paid by the employer: not pay under Art. 2(1)(e). -/
#guard !({ fromEmployer := false, inRespectOfEmployment := true } : Consideration).isPay

#guard (Conduct.pregnancyOrMaternity true).discriminatory
#guard (Conduct.rejectionOrSubmission true).discriminatory
#guard Conduct.instruction.discriminatory
#guard !(Conduct.indirect true ⟨true, true, true⟩).discriminatory
#guard (Conduct.indirect true ⟨true, true, false⟩).discriminatory

/-! ## Art. 4: equal pay -/

/-- A female forklift driver paid EUR 2 600 basic and EUR 100 bonus, a male colleague doing
    the same work EUR 2 800 and EUR 100, explained only by sex. -/
def forklift : PayClaim :=
  { equalWork := true, claimant := [260000, 10000], comparator := [280000, 10000],
    cause := .sex }
#guard forklift.breach

/- The same gap produced by a mobility allowance that disadvantages women but is justified by
   variable shifts and sites (Danfoss, C-109/88, operative part 2). -/
#guard !({ forklift with cause := .neutralCriterion true ⟨true, true, true⟩ } : PayClaim).breach

/- A mobility allowance not necessary for the tasks: indirect discrimination. -/
#guard ({ forklift with cause := .neutralCriterion true ⟨true, true, false⟩ } : PayClaim).breach

/- Different work of different value: no Art. 4 claim. -/
#guard !({ forklift with equalWork := false } : PayClaim).breach

/- The claimant receives no bonus at all: the missing element counts as 0. -/
#guard ({ forklift with claimant := [280000] } : PayClaim).breach

/- Harassment cannot be excused by a positive action label (Art. 3). -/
#guard ({ field := .conditions, conduct := .harassment true true true, positiveAction := true } :
  Complaint).prohibited

/- Equal pay in every element: no breach. -/
#guard !({ forklift with claimant := [280000, 10000] } : PayClaim).breach

#guard JobClassification.compliant ⟨true, true⟩
#guard !JobClassification.compliant ⟨false, true⟩

/-! ## Arts. 5 to 13: occupational schemes -/

/-- An insurer's company pension scheme for old age. -/
def insurerScheme : Scheme := { coverage := .risk .oldAge }
#guard insurerScheme.chapter2Applies

/- Survivors' benefits paid by the employer by reason of employment: Art. 7(1)(b). -/
#guard ({ coverage := .otherBenefit true } : Scheme).chapter2Applies
/- A statutory scheme under Directive 79/7/EEC is outside Chapter 2. -/
#guard !({ insurerScheme with governedBy79_7 := true } : Scheme).chapter2Applies
/- A single-member scheme of a self-employed architect: Art. 8(1)(b). -/
#guard !({ insurerScheme with exclusion := some .singleMemberSelfEmployed } : Scheme).chapter2Applies

/-- Art. 9(1)(f): a normal retirement age of 60 for women and 65 for men. -/
def differentAges : SchemeRule := { point := .f, sexBased := true }
#guard chapter2Breach insurerScheme .worker differentAges
#guard chapter2Breach insurerScheme .claimingUnder differentAges
#guard !chapter2Breach insurerScheme .other differentAges

/- Art. 9(1)(h): funded defined-benefit with sex-based actuarial factors at funding. -/
#guard !({ point := .h, sexBased := true, schemeType := .fundedDefinedBenefit,
           actuarialFactors := true } : SchemeRule).contrary
/- Art. 9(1)(j)(ii): employer contributions ensuring adequacy of funds. -/
#guard !({ point := .j, sexBased := true, schemeType := .fundedDefinedBenefit,
           adequacyOfFunds := true } : SchemeRule).contrary
/- Art. 9(1)(g): suspending accrual during paid maternity leave. -/
#guard ({ point := .g, sexBased := true } : SchemeRule).contrary
/- Art. 9(1)(k), with the point (h) exception. -/
#guard !({ point := .k, sexBased := true, schemeType := .definedContribution,
           actuarialFactors := true } : SchemeRule).contrary

#guard PensionSupplement.permitted ⟨true, true, true⟩
#guard !PensionSupplement.permitted ⟨true, false, true⟩
#guard flexibleAgeCompatible true
#guard deferralAvailable .pensionableAge ⟨2026, 1, 1⟩ actuarialDeferralEnd false
#guard deferralAvailable .actuarial ⟨1998, 12, 31⟩ actuarialDeferralEnd false

/-! ## Art. 12: Barber limitation -/

/- Service in 1985, no proceedings: outside. -/
#guard !coversService .early ⟨1985, 1, 1⟩ none
/- Service from the date of the judgment: covered. -/
#guard coversService .early ⟨1990, 5, 17⟩ none
#guard !coversService .early ⟨1990, 5, 16⟩ none
/- Proceedings on 16 May 1990: covered back to 8 April 1976. -/
#guard coversService .early ⟨1976, 4, 8⟩ (some ⟨1990, 5, 16⟩)
#guard !coversService .early ⟨1976, 4, 7⟩ (some ⟨1990, 5, 16⟩)
/- Proceedings on the day of the judgment are not "before that date". -/
#guard !coversService .early ⟨1985, 1, 1⟩ (some ⟨1990, 5, 17⟩)
/- A State acceding in 1986: the floor is 1 January 1986. -/
#guard !coversService (.between1976and1990 ⟨1986, 1, 1⟩) ⟨1985, 1, 1⟩ (some ⟨1989, 1, 1⟩)
#guard coversService (.between1976and1990 ⟨1986, 1, 1⟩) ⟨1987, 1, 1⟩ (some ⟨1989, 1, 1⟩)
/- An Art. 12(3) State: service in 1994 covered. -/
#guard coversService .eea1994 ⟨1994, 1, 1⟩ none
/- An Art. 12(4) State with Art. 141 applicable from 1 May 2004. -/
#guard !coversService (.later ⟨2004, 5, 1⟩) ⟨2003, 1, 1⟩ none
#guard coversService (.later ⟨2004, 5, 1⟩) ⟨2004, 5, 1⟩ none
#guard timeLimitMayBeRelied true true

/-! ## Art. 14 to 16 -/

/-- A theatre refuses a man the role of a female character: Art. 14(2) where provided. -/
def casting : Complaint :=
  { field := .access, conduct := .direct true true,
    requirement := some { genuineAndDetermining := true, legitimateObjective := true,
                          proportionate := true } }
#guard !casting.prohibited
/- The same reason used to pay the actress less: Art. 14(2) does not apply to pay. -/
#guard ({ casting with field := .conditions } : Complaint).prohibited
/- Without the Member State's option, the requirement cannot be relied on. -/
/-- Art. 14(2): the casting requirement in a Member State that has not used the option. -/
def noOption : OccupationalRequirement :=
  { genuineAndDetermining := true, legitimateObjective := true, proportionate := true,
    providedByMemberState := false }
#guard ({ casting with requirement := some noOption } : Complaint).prohibited
/- Refusing promotion because of maternity leave: Art. 2(2)(c) with Art. 14(1)(a). -/
#guard ({ field := .access, conduct := .pregnancyOrMaternity true } : Complaint).prohibited
/- Positive action under Art. 3. -/
#guard !({ field := .access, conduct := .direct true true, positiveAction := true } :
  Complaint).prohibited

#guard ReturnTerms.compliant ⟨true, true, true⟩
#guard ParentalLeaveRight.compliant ⟨true, true, ⟨true, true, true⟩⟩
#guard !ParentalLeaveRight.compliant ⟨true, false, ⟨true, true, true⟩⟩

/-! ## Arts. 17 to 19 and 24 -/

#guard hasStanding .victim true true
#guard !hasStanding (.association true false) false true
#guard CompensationRule.compliant {} .pay false
#guard !CompensationRule.compliant { priorCap := some 1000000 } .other true
#guard limitationCompliant ⟨2027, 3, 1⟩ .pay 3
#guard limitationCompliant ⟨2027, 3, 1⟩ .other 1
#guard burdenShifts .civil false true
#guard !burdenShifts .outOfCourt true true
#guard burdenShifts .inquisitorial true true
/- Before 7 June 2026 an opaque pay system shifts the burden only under Danfoss. -/
#guard payBurdenOnEmployer ⟨2025, 1, 1⟩ .civil false false (danfossPresumption true true true)
  false false
#guard !payBurdenOnEmployer ⟨2025, 1, 1⟩ .civil false false false true false
/- From 7 June 2026, a manifestly unintentional and minor breach does not shift it. -/
#guard !payBurdenOnEmployer ⟨2026, 9, 1⟩ .civil false false false true true
#guard victimisation ⟨2020, 1, 1⟩ false true .legalProceedings
#guard !victimisation ⟨2020, 1, 1⟩ false true .other
#guard ComplianceMeasures.compliant ⟨true, true, true⟩
#guard penaltiesCompliant true true true
#guard !nonRegression 20 18

/-! ## Dates -/

#guard entryIntoForce == ⟨2006, 8, 15⟩
#guard deadline false == ⟨2008, 8, 15⟩
#guard deadline true == repealDate
#guard equalityBodyRegime ⟨2026, 6, 18⟩ == .formerArt20
#guard equalityBodyRegime ⟨2026, 6, 19⟩ == .dir2024_1500
#guard chapterIIIApplies ⟨2026, 6, 7⟩
#guard !chapterIIIApplies ⟨2026, 6, 6⟩

end EuLaw.Social.GenderEqualityTests
