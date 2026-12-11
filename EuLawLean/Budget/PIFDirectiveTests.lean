import EuLawLean.Budget.PIFDirective

/-!
# Directive (EU) 2017/1371 (PIF Directive): tests with stylised cases

Every case is invented: persons, projects and amounts are not those of any real proceedings.
Amounts are in cents.
-/

namespace EuLaw.Budget.PIFDirectiveTests

open EuLaw.Time EuLaw.Budget.PIFDirective
open EuLaw.Budget.EPPO (PifOffence)

/-! ## Arts. 16 to 19: dates -/

#guard entryIntoForce == ⟨2017, 8, 17⟩
#guard transpositionDeadline == ⟨2019, 7, 6⟩
-- Art. 16: the 1995 Convention governed a bound Member State on 5 July 2019, not on 6 July.
#guard conventionApplies true ⟨2019, 7, 5⟩
#guard !conventionApplies true ⟨2019, 7, 6⟩
-- A Member State not bound by the Directive keeps the Convention.
#guard conventionApplies false ⟨2026, 12, 11⟩

/-! ## Art. 2: scope -/

#guard Source.unionBudget.financialInterest
#guard Source.managedBudget.financialInterest
#guard !Source.other.financialInterest
#guard Entity.privateEntity.isLegalPerson
#guard !Entity.state.isLegalPerson
#guard !Entity.internationalOrganisation.isLegalPerson

/-- Art. 2(2): a missing-trader carousel through three Member States, EUR 14 million lost. -/
def carousel : VatFacts := ⟨true, 3, 1_400_000_000⟩
#guard inScope .vatFraud carousel
/-- Art. 2(2): the same carousel at EUR 9 million: out of scope. -/
def smallCarousel : VatFacts := ⟨true, 3, 900_000_000⟩
#guard !inScope .vatFraud smallCarousel
-- Exactly EUR 10 million is enough ("at least").
#guard inScope .vatFraud ⟨true, 2, 1_000_000_000⟩
-- A domestic VAT fraud of EUR 40 million: out of scope.
#guard !inScope .vatFraud ⟨true, 1, 4_000_000_000⟩
-- Negligent errors are never in scope.
#guard !inScope .vatFraud ⟨false, 4, 4_000_000_000⟩
-- A small subsidy fraud is in scope whatever the VAT facts.
#guard inScope .expenditureFraud smallCarousel

/-! ## Art. 3: fraud -/

/-- Art. 3(2)(a)(i): forged invoices to obtain an agricultural subsidy. -/
def subsidyForgery : FraudConduct :=
  { falseDocuments := true, effect := true, intentional := true }
#guard subsidyForgery.mustCriminalise .expenditureFraud smallCarousel
-- Art. 3(2)(b): the same forgery in a tender, without the aim of an unlawful gain.
#guard !subsidyForgery.mustCriminalise .procurementFraud smallCarousel
/-- Art. 3(2)(b): with the aim of an unlawful gain. -/
def tenderForgery : FraudConduct := { subsidyForgery with unlawfulGain := true }
#guard tenderForgery.mustCriminalise .procurementFraud smallCarousel
-- Art. 3(2)(a)(iii): a research grant spent on a holiday home.
#guard ({ misapplication := true, intentional := true } : FraudConduct).mustCriminalise .expenditureFraud smallCarousel
-- Art. 3(2)(c): customs duties evaded by false origin certificates.
#guard subsidyForgery.mustCriminalise .revenueFraud smallCarousel
/-- Art. 3(2)(d): false VAT returns in a cross-border scheme of EUR 14 million. -/
def vatReturns : FraudConduct := { subsidyForgery with crossBorderScheme := true }
#guard vatReturns.mustCriminalise .vatFraud carousel
#guard !vatReturns.mustCriminalise .vatFraud smallCarousel
-- Art. 3(2)(d)(iii): correct returns disguising non-payment.
#guard ({ disguisingCorrectStatements := true, crossBorderScheme := true, intentional := true } : FraudConduct).mustCriminalise .vatFraud carousel

/-! ## Art. 4: other offences -/

/-- Art. 4(2)(a): a national managing authority official accepts EUR 50 000 to approve a
    project. -/
def bribedOfficial : OfficialConduct :=
  { official := .nationalOfficial, requestsOrReceives := true, breachOfDuty := true,
    damagesInterests := true, intentional := true }
#guard bribedOfficial.passiveBribery
#guard !bribedOfficial.activeBribery
-- Art. 4(2)(b): the briber.
#guard ({ bribedOfficial with promisesOrGives := true } : OfficialConduct).activeBribery
/-- Art. 4(3): a Commission official disburses funds to a fictitious beneficiary. -/
def diversion : OfficialConduct :=
  { official := .unionOfficial, entrusted := true, contraryToPurpose := true,
    damagesInterests := true, intentional := true }
#guard diversion.misappropriation
-- A private consultant cannot commit misappropriation.
#guard !({ diversion with official := .privatePerson } : OfficialConduct).misappropriation
#guard moneyLaunderingCovered true true
#guard !moneyLaunderingCovered true false

/-! ## Art. 5: participation -/

#guard punishable .procurementFraud .attempt
#guard punishable .misappropriation .attempt
#guard !punishable .moneyLaundering .attempt
#guard punishable .activeCorruption .aiding

/-! ## Arts. 6 and 9: legal persons -/

/-- Art. 6(1): the managing director signs the false grant claim for the company. -/
def company : LegalPersonCase :=
  { entity := .privateEntity, forBenefit := true, perpetratorPosition := { representation := true } }
#guard company.liable
-- Art. 6(2): an employee forges, the board failed to supervise.
#guard ({ entity := .privateEntity, forBenefit := true, byPersonUnderAuthority := true, lackOfSupervision := true } : LegalPersonCase).liable
-- Not for its benefit.
#guard !({ company with forBenefit := false } : LegalPersonCase).liable
-- A ministry exercising State authority.
#guard !({ company with entity := .publicBodyExercisingAuthority } : LegalPersonCase).liable
#guard (LegalPersonPenalties.mk true true).compliant
#guard !(LegalPersonPenalties.mk false true).compliant

/-! ## Arts. 7 and 8: penalties -/

-- Art. 7(3): EUR 250 000 subsidy fraud: at least four years.
#guard minimumMaximumMonths .amended2026 .expenditureFraud .principal false (considerable .expenditureFraud 25_000_000 false) == 48
-- Bribery in breach of duty, EUR 150 000 advantage: at least five years.
#guard minimumMaximumMonths .amended2026 .passiveCorruption .principal true (considerable .passiveCorruption 15_000_000 false) == 60
-- Bribery without breach of duty: four years.
#guard minimumMaximumMonths .amended2026 .activeCorruption .principal false (considerable .activeCorruption 15_000_000 false) == 48
-- EUR 60 000 fraud, not found considerable: no floor.
#guard minimumMaximumMonths .amended2026 .revenueFraud .principal false (considerable .revenueFraud 6_000_000 false) == 0
-- The same, found considerable by national law.
#guard minimumMaximumMonths .amended2026 .revenueFraud .principal false (considerable .revenueFraud 6_000_000 true) == 48
-- In-scope VAT fraud is always considerable.
#guard presumedConsiderable .vatFraud 0
-- Aiding: no floor under Art. 7(3).
#guard minimumMaximumMonths .amended2026 .expenditureFraud .aiding false true == 0
-- Art. 7(4): EUR 8 000 grant fraud may be punished administratively.
#guard nonCriminalAllowed .amended2026 .expenditureFraud 800_000 800_000
-- Not a EUR 8 000 bribe.
#guard !nonCriminalAllowed .amended2026 .passiveCorruption 800_000 800_000
-- Not if the advantage reaches EUR 10 000.
#guard !nonCriminalAllowed .amended2026 .expenditureFraud 800_000 1_000_000
#guard aggravating true

/-! ## Art. 11: jurisdiction -/

/-- Art. 11(1)(b) and (4): a national of the forum State commits fraud abroad: mandatory, no report condition. -/
def abroad : JurisdictionFacts := { national := true }
#guard abroad.mandatory
#guard !abroad.reportConditionAllowed
-- A Union official abroad, with the Member State's opt-out.
#guard !({ staffRegulations := true, staffOptOut := true } : JurisdictionFacts).mandatory
#guard ({ staffRegulations := true } : JurisdictionFacts).mandatory
-- A habitual resident abroad: optional extension only.
#guard ({ habitualResident := true } : JurisdictionFacts).optionalExtension
#guard !({ habitualResident := true } : JurisdictionFacts).mandatory

/-! ## Art. 12: limitation periods -/

#guard limitationGroup .expenditureFraud .principal == .general
#guard limitationGroup .misappropriation .principal == .corruption
#guard limitationGroup .misappropriation .attempt == .general
-- Fraud punishable by five years: a five-year period complies; four years only if interruptible.
#guard prosecutionCompliant .amended2026 .general 60 5 false
#guard !prosecutionCompliant .amended2026 .general 60 4 false
#guard prosecutionCompliant .amended2026 .general 60 4 true
-- Bribery punishable by six years: eight years, or five if interruptible.
#guard !prosecutionCompliant .amended2026 .corruption 72 7 false
#guard prosecutionCompliant .amended2026 .corruption 72 8 false
#guard prosecutionCompliant .amended2026 .corruption 72 5 true
-- Enforcement: an 18-month sentence for fraud, 5-year period.
#guard enforcementCompliant .amended2026 .general .imposedOverOneYear 18 60 5 false
-- A 10-month sentence does not trigger the floor under the first trigger.
#guard enforcementCompliant .amended2026 .general .imposedOverOneYear 10 60 1 false
-- But it does under the second trigger (offence punishable by five years).
#guard !enforcementCompliant .amended2026 .general .offenceFourYears 10 60 1 false
-- Bribery: ten years, or five if interruptible.
#guard !enforcementCompliant .amended2026 .corruption .imposedOverOneYear 24 72 9 false
#guard enforcementCompliant .amended2026 .corruption .imposedOverOneYear 24 72 5 true
-- A fraud committed on 15 March 2020: a five-year period ends on 15 March 2025.
#guard periodEnd ⟨2020, 3, 15⟩ 5 == ⟨2025, 3, 15⟩
-- 29 February 2024 plus eight years: 29 February 2032 (a leap year).
#guard periodEnd ⟨2024, 2, 29⟩ 8 == ⟨2032, 2, 29⟩

/-! ## Directive 2026/1021: original and amended Arts. 7 and 12 -/

#guard amendmentInForce == ⟨2026, 5, 31⟩
#guard versionAt ⟨2026, 12, 11⟩ == .original
#guard versionAt ⟨2028, 6, 1⟩ == .amended2026
-- Art. 7(3) original: bribery in breach of duty, EUR 150 000: four years only.
#guard minimumMaximumMonths .original .passiveCorruption .principal true true == 48
#guard minimumMaximumMonths (versionAt ⟨2029, 1, 1⟩) .passiveCorruption .principal true true == 60
-- Art. 7(4) original: a EUR 8 000 bribe could be punished administratively.
#guard nonCriminalAllowed .original .activeCorruption 800_000 800_000
-- Art. 12(2) original: five years suffice for bribery punishable by six years.
#guard prosecutionCompliant .original .corruption 72 5 false
#guard !prosecutionCompliant (versionAt ⟨2028, 6, 1⟩) .corruption 72 5 false
#guard prosecutionFloorAt ⟨2026, 12, 11⟩ .corruption false == 5
#guard prosecutionFloorAt ⟨2028, 6, 1⟩ .corruption false == 8
-- Art. 12(4) original: five years to enforce, even if interruptible.
#guard !enforcementCompliant .original .general .imposedOverOneYear 18 60 4 true
#guard enforcementCompliant .amended2026 .general .imposedOverOneYear 18 60 4 true

end EuLaw.Budget.PIFDirectiveTests
