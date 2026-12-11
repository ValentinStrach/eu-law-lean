import EuLawLean.Social.SelfEmployedEquality

/-!
# Tests: Directive 2010/41/EU

Invented situations: a family bakery run by a self-employed baker with an assisting spouse, a
farm run with a life partner, a freelance architect, and national maternity schemes. Amounts in
euro cents per week.
-/

namespace EuLaw.Social.SelfEmployedEqualityTests

open EuLaw.Time EuLaw.Social.SelfEmployedEquality

/-! ## Art. 1 and Art. 2: scope -/

/-- A Member State recognising life partners, with a social protection system for the
    self-employed. -/
def recognising : NationalLaw := ⟨true, true⟩

/-- A Member State that does not recognise life partners. -/
def notRecognising : NationalLaw := ⟨false, true⟩

#guard instrumentFor .goodsAndServices == .dir2004_113
#guard instrumentFor .selfEmployedActivity == .dir2010_41

/-- A freelance architect: Art. 2(a). -/
def architect : Person := { role := .selfEmployed }
#guard architect.inScope notRecognising

/-- The baker's spouse serves in the shop every day: Art. 2(b). -/
def bakerSpouse : Person :=
  { role := .spouse, habituallyParticipates := true, sameOrAncillaryTasks := true }
#guard bakerSpouse.inScope notRecognising

/- The same spouse employed by the bakery is outside Art. 2(b). -/
#guard !({ bakerSpouse with employeeOrBusinessPartner := true } : Person).inScope recognising

/- A spouse who helps only occasionally is outside Art. 2(b). -/
#guard !({ bakerSpouse with habituallyParticipates := false } : Person).inScope recognising

/-- The farmer's life partner: in scope only where national law recognises life partners. -/
def farmPartner : Person :=
  { role := .lifePartner, habituallyParticipates := true, sameOrAncillaryTasks := true }
#guard farmPartner.inScope recognising
#guard !farmPartner.inScope notRecognising

/-! ## Arts. 3 to 5: discrimination -/

/- A bank refuses a start-up loan to a woman on terms granted to a comparable man (Art. 4(1):
    establishment of a business). -/
#guard Complaint.prohibited { conduct := .direct true true }

/- A women's entrepreneurship grant qualifying as positive action (Art. 5). -/
#guard !Complaint.prohibited { conduct := .direct true true, positiveAction := true }

/- A licensing rule requiring an uninterrupted trading history disadvantages women after
    maternity; justified (Art. 3(b)) only if the test holds. -/
#guard Complaint.prohibited { conduct := .indirect true EqualTreatment.Test.none }
#guard !Complaint.prohibited { conduct := .indirect true ⟨true, true, true⟩ }
#guard Complaint.prohibited { conduct := .indirect true ⟨true, true, false⟩ }

/- Sexual harassment by a supplier's representative (Art. 3(d), Art. 4(2)). -/
#guard Complaint.prohibited { conduct := .sexualHarassment true true }

/- A contract terminated because she rejected the conduct (Art. 4(2), second sentence). -/
#guard Complaint.prohibited { conduct := .decisionOnRejectionOrSubmission }

/- An instruction to discriminate (Art. 4(3)). -/
#guard Complaint.prohibited { conduct := .instruction }

/- A goods and services matter is left to Directive 2004/113/EC (Art. 1(2)). -/
#guard !Complaint.prohibited { matter := .goodsAndServices, conduct := .direct true true }

/- A person outside Art. 2 cannot rely on the Directive. -/
#guard !Complaint.prohibited { personInScope := false, conduct := .direct true true }

/-! ## Art. 6: company between spouses -/

/- Spouses need a notarial deed and court approval (restrictiveness 3), other persons a deed
    only (2). -/
#guard !CompanyConditions.compliant recognising ⟨3, some 2, 2⟩
#guard CompanyConditions.compliant recognising ⟨2, some 2, 2⟩
/- Stricter conditions for life partners matter only where they are recognised. -/
#guard !CompanyConditions.compliant recognising ⟨2, some 3, 2⟩
#guard CompanyConditions.compliant notRecognising ⟨2, some 3, 2⟩

/-! ## Art. 7: social protection -/

#guard SpouseProtection.compliant recognising ⟨some .voluntary⟩
#guard !SpouseProtection.compliant recognising ⟨none⟩
#guard SpouseProtection.compliant ⟨true, false⟩ ⟨none⟩

/-! ## Art. 8: maternity allowance -/

/-- A scheme using the sickness allowance as benchmark: EUR 320 a week. -/
def sicknessBenchmark : Benchmarks := { healthAllowance := some 32000 }

/-- Sixteen weeks at EUR 350, mandatory. -/
def generous : MaternityScheme :=
  { basis := .mandatory, weeks := 16, weeklyAllowance := 35000 }
#guard generous.compliant sicknessBenchmark

/- Twelve weeks: too short (Art. 8(1)). -/
#guard !({ generous with weeks := 12 } : MaternityScheme).compliant sicknessBenchmark

/- Exactly 14 weeks suffice. -/
#guard ({ generous with weeks := 14 } : MaternityScheme).compliant sicknessBenchmark

/- EUR 300 is below the sickness benchmark (Art. 8(3)(a)). -/
#guard !({ generous with weeklyAllowance := 30000 } : MaternityScheme).compliant
  sicknessBenchmark

/-- Part of the allowance in replacement services (Art. 8(4)): EUR 200 cash and EUR 150 of
    farm relief services. -/
def withServices : MaternityScheme :=
  { generous with
    weeklyAllowance := 20000, weeklyServices := 15000, servicesRole := .partOfAllowance }
#guard withServices.compliant sicknessBenchmark

/- The same services merely available besides the allowance do not count towards it. -/
#guard !({ generous with weeklyAllowance := 20000, weeklyServices := 15000 } :
  MaternityScheme).compliant sicknessBenchmark

/-- A scheme closed to assisting spouses complies for the self-employed women only. -/
def closedToSpouses : MaternityScheme := { generous with coversSpousesAndPartners := false }
#guard closedToSpouses.compliantSelfEmployed sicknessBenchmark
#guard !closedToSpouses.compliant sicknessBenchmark

/-- Art. 8(3)(b) with a ceiling of EUR 500 and an average weekly profit of EUR 800: EUR 500
    is enough, EUR 450 is not. -/
def profitBenchmark : Benchmarks := { averageLoss := some 80000, averageLossCeiling := some 50000 }
#guard profitBenchmark.sufficient 50000
#guard !profitBenchmark.sufficient 45000

/- Art. 8(3)(c): a family allowance of EUR 250 a week, no ceiling. -/
#guard ({ familyAllowance := some 25000 } : Benchmarks).sufficient 25000

/- "And/or": one benchmark met is enough, even if another is not. -/
#guard ({ healthAllowance := some 30000, averageLoss := some 90000 } : Benchmarks).sufficient
  30000

/-! ## Arts. 9 and 10 -/

#guard hasStanding .victim true true
#guard !hasStanding .victim false false
#guard hasStanding (.association true true) false true
#guard !hasStanding (.association false true) false true

#guard CompensationRule.compliant ⟨true, true, true, none⟩
/- A statutory cap of EUR 20 000 breaches Art. 10. -/
#guard !CompensationRule.compliant ⟨true, true, true, some 2000000⟩

/-! ## Art. 14 -/

#guard nonRegression 14 16
#guard !nonRegression 18 14

/-! ## Arts. 15 to 18 and the equality bodies -/

#guard entryIntoForce == ⟨2010, 8, 4⟩
#guard deadline .art7 true == ⟨2014, 8, 5⟩
#guard deadline .art7 false == ⟨2012, 8, 5⟩
#guard deadline .art8Spouses true == ⟨2014, 8, 5⟩
#guard deadline .art8SelfEmployed true == ⟨2012, 8, 5⟩
#guard equalityBodyRegime ⟨2026, 6, 18⟩ == .formerArt11
#guard equalityBodyRegime ⟨2026, 6, 19⟩ == .dir2024_1500
#guard equalityBodyRegime ⟨2026, 12, 11⟩ == .dir2024_1500

end EuLaw.Social.SelfEmployedEqualityTests
