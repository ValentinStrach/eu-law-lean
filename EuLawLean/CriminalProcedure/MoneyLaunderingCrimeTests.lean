import EuLawLean.CriminalProcedure.MoneyLaunderingCrime

/-!
# Directive (EU) 2018/1673: tests

Worked cases for `MoneyLaunderingCrime.lean`. The cases are invented and typical of the
Directive: a money mule wiring drug proceeds abroad, a tax evader moving the evaded tax through
shell companies, a car dealer paid in cash who suspects the origin, a bank officer laundering for
an organised group, proceeds of a foreign fraud that is not criminal where it was committed, and
a company that benefited from laundering by its director.
-/

namespace EuLaw.CriminalProcedure.MoneyLaunderingCrimeTests

open EuLaw.Time EuLaw.CriminalProcedure.MoneyLaunderingCrime
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis)

/-! ## Dates, addressees and replacement (Arts. 12 to 16) -/

-- Art. 15: published 12 November 2018, in force 2 December 2018.
#guard entryIntoForce == ⟨2018, 12, 2⟩
#guard transpositionDeadline == ⟨2020, 12, 3⟩
#guard complianceReportDue == ⟨2022, 12, 3⟩
#guard addedValueReportDue == ⟨2023, 12, 3⟩
-- Directive 2024/1226: point (w) in force 19 May 2024, to be transposed by 20 May 2025.
#guard amendmentInForce == ⟨2024, 5, 19⟩
#guard Category.obligationDate .restrictiveMeasuresViolation == ⟨2025, 5, 20⟩
#guard Category.obligationDate .taxCrime == ⟨2020, 12, 3⟩
-- Recitals 23 and 24: Denmark and Ireland not bound; Framework Decision 2001/500 binds them.
#guard !bound .denmark
#guard !bound .ireland
#guard bound .otherMemberState
#guard applicableInstrument .denmark == .frameworkDecision2001_500
#guard obligationsApply .otherMemberState ⟨2021, 1, 1⟩
#guard !obligationsApply .otherMemberState ⟨2020, 12, 2⟩

/-! ## Criminal activity (Art. 2(1)) -/

-- Art. 2(1): 23 categories today, 22 originally; tax crimes are point (q).
#guard allCategories.length == 23
#guard allCategories[16]? == some Category.taxCrime
-- A theft punishable by at most 3 years is listed anyway; an unlisted offence with 1 year is not.
#guard isCriminalActivity .maximum ⟨2026, 12, 11⟩ ⟨some .robberyOrTheft, 36, 0⟩
#guard !isCriminalActivity .maximum ⟨2026, 12, 11⟩ ⟨none, 12, 0⟩
#guard isCriminalActivity .maximum ⟨2026, 12, 11⟩ ⟨none, 18, 0⟩
-- Minimum threshold system: an unlisted offence with a minimum of 8 months counts.
#guard isCriminalActivity .minimum ⟨2026, 12, 11⟩ ⟨none, 10, 8⟩
#guard !isCriminalActivity .maximum ⟨2026, 12, 11⟩ ⟨none, 10, 8⟩

/-! ## National laws used below -/

/-- Test fixture: Base: maximum system, no option exercised. -/
def lawA : NationalLaw := ⟨.maximum, false, false, false, 0, false⟩

/-- Test fixture: Options exercised: suspicion (Art. 3(2)), double criminality (Art. 3(4)),
    considerable value from EUR 500 000 (Art. 6(2)(a)) and listed predicate (Art. 6(2)(b)). -/
def lawB : NationalLaw := ⟨.minimum, true, true, true, 50000000, true⟩

/-- Test fixture: the reference date, 11 December 2026. -/
def today : Date := ⟨2026, 12, 11⟩

/-! ## Money laundering offences (Art. 3) -/

/-- Test fixture: Drug proceeds, domestic, nobody convicted for the drug trafficking. -/
def drugOrigin : Origin :=
  ⟨⟨some .drugTrafficking, 120, 0⟩, .domestic, true, true, false, false, false⟩

/-- Test fixture: A money mule wires drug proceeds abroad, knowing their origin, to hide it
    (Art. 3(1)(a)). -/
def mule : Laundering :=
  ⟨.conversionOrTransfer .concealOrigin, true, .knew, .knew, false, drugOrigin⟩

#guard basis lawA today mule == some .art3_1
#guard required lawA today mule
-- Art. 3(3)(a) and (b): no conviction, perpetrator unknown, still an offence.
#guard !drugOrigin.predicateConviction && !drugOrigin.perpetratorIdentified

/-- Test fixture: The same transfer by the drug dealer himself is self-laundering (Art. 3(5)). -/
def dealer : Laundering := { mule with selfLaundering := true }
#guard basis lawA today dealer == some .art3_5
/-- Test fixture: The dealer merely keeping the cash (Art. 3(1)(c)) is not required by Art. 3(5). -/
def dealerKeeps : Laundering := { dealer with conduct := .acquisitionPossessionUse }
#guard !required lawA today dealerKeeps

/-- Test fixture: domestic tax evasion, perpetrator identified. -/
def taxOrigin : Origin := ⟨⟨some .taxCrime, 60, 0⟩, .domestic, true, false, false, false, true⟩
/-- Test fixture: a tax evader moves the evaded tax through shell companies (concealment,
    Art. 3(1)(b), (5)). -/
def evader : Laundering := ⟨.concealmentOrDisguise, true, .knew, .knew, true, taxOrigin⟩
#guard basis lawA today evader == some .art3_5

/-- Test fixture: A car dealer paid in cash suspects the origin (Art. 3(2)): an offence only
    where opted in. -/
def carDealer : Laundering :=
  ⟨.acquisitionPossessionUse, true, .suspected, .suspected, false, drugOrigin⟩
#guard basis lawA today carDealer == none
#guard basis lawB today carDealer == some .art3_2
#guard !required lawB today carDealer
/-- Test fixture: A buyer who learns the origin only after receipt is not caught by Art. 3(1)(c). -/
def lateBuyer : Laundering :=
  ⟨.acquisitionPossessionUse, true, .knew, .unaware, false, drugOrigin⟩
#guard basis lawA today lateBuyer == none

/-- Test fixture: A transfer for a lawful purpose is not Art. 3(1)(a). -/
def plainTransfer : Laundering := { mule with conduct := .conversionOrTransfer .other }
#guard basis lawA today plainTransfer == none

/-- Test fixture: Art. 1(2): proceeds of fraud against the Union budget fall under Directive
    2017/1371. -/
def pifOrigin : Origin := { drugOrigin with affectsUnionFinancialInterests := true }
/-- Test fixture: the money mule's transfer of proceeds of fraud against the Union budget. -/
def pifCase : Laundering := { mule with origin := pifOrigin }
#guard basis lawA today pifCase == none

/-! ## Foreign criminal activity (Art. 3(3)(c) and (4)) -/

/-- Test fixture: A fraud in a third country that is not criminal there. -/
def foreignFraud : Origin :=
  ⟨⟨some .fraud, 48, 0⟩, .thirdCountry, false, false, false, false, false⟩
/-- Test fixture: the money mule's transfer of the foreign fraud proceeds. -/
def foreignFraudCase : Laundering := { mule with origin := foreignFraud }
-- Without double criminality (lawA) it counts; with it (lawB) it does not.
#guard basis lawA today foreignFraudCase == some .art3_1
#guard basis lawB today foreignFraudCase == none
/-- Test fixture: Corruption as defined in Union law: double criminality may not be required. -/
def foreignBribe : Origin :=
  ⟨⟨some .corruption, 48, 0⟩, .thirdCountry, false, true, false, false, false⟩
#guard basis lawB today { mule with origin := foreignBribe } == some .art3_1

/-! ## Articles 4 and 5 -/

-- Art. 4: attempt of Art. 3(1) is covered, aiding the optional Art. 3(2) offence is not.
#guard Offence.inArts3And4 ⟨.art3_1, .attempt⟩
#guard !Offence.inArts3And4 ⟨.art3_2, .aidingAbetting⟩
-- Art. 5(2): a national maximum of 5 years complies, 3 years does not.
#guard art5_2Compliant ⟨.art3_1, .perpetration⟩ 60
#guard !art5_2Compliant ⟨.art3_1, .perpetration⟩ 36
#guard art5_2Compliant ⟨.art3_2, .perpetration⟩ 24
#guard art5Compliant ⟨.art3_5, .perpetration⟩ 48 true true

/-! ## Aggravating circumstances (Art. 6) -/

/-- Test fixture: A bank officer launders EUR 2 million of drug money for an organised group at
    work. -/
def bankOfficer : AggravationFacts :=
  ⟨true, some .creditInstitution, true, 200000000, some .drugTrafficking⟩
/-- Test fixture: an Art. 3(1) offence committed as perpetrator. -/
def coreOffence : Offence := ⟨.art3_1, .perpetration⟩
#guard aggravates lawA today coreOffence bankOfficer .criminalOrganisation
#guard aggravates lawA today coreOffence bankOfficer .obligedEntity
-- The optional circumstances apply only where the Member State provides them (lawB).
#guard !aggravates lawA today coreOffence bankOfficer .considerableValue
#guard aggravates lawB today coreOffence bankOfficer .considerableValue
#guard aggravates lawB today coreOffence bankOfficer .listedPredicate
/-- Test fixture: the same officer laundering EUR 100 000, below lawB's considerable value. -/
def smallerOfficer : AggravationFacts := { bankOfficer with valueCents := 10000000 }
#guard !aggravates lawB today coreOffence smallerOfficer .considerableValue
/-- Test fixture: A goods trader paid EUR 9 000 in cash is not an obliged entity. -/
def smallTrader : AggravationFacts := ⟨false, some (.goodsTrader 9000), true, 900000, none⟩
#guard !aggravates lawA today coreOffence smallTrader .obligedEntity

/-! ## Legal persons (Arts. 7 and 8) -/

/-- Test fixture: a company whose director, with decision-making authority, laundered for its
    benefit (Art. 7(1)(b)). -/
def companyCase : LegalPersonFacts :=
  ⟨.withLegalPersonality, coreOffence, true, some .decisions, false⟩
#guard legalPersonLiable companyCase
#guard legalPersonLiable { companyCase with leadingPosition := none, lackOfSupervision := true }
#guard !legalPersonLiable { companyCase with forBenefit := false }
#guard !legalPersonLiable { companyCase with entity := .publicInternationalOrganisation }
#guard naturalPersonsProsecutable true
#guard art8Compliant [.fine, .exclusionFromPublicFunding, .closure] true
#guard !art8Compliant [.windingUp] true

/-! ## Confiscation, jurisdiction and investigative tools (Arts. 9 to 11) -/

#guard confiscationRegime ⟨2021, 6, 1⟩ == .dir2014_42
#guard confiscationRegime today == .dir2024_1260
#guard art9Targets false true
/-- Test fixture: A national of the Member State launders abroad: mandatory jurisdiction. -/
def abroadNational : JurisdictionFacts := ⟨false, true, false, false⟩
#guard mustHaveJurisdiction coreOffence abroadNational
/-- Test fixture: A habitual resident abroad: optional, with information to the Commission. -/
def abroadResident : JurisdictionFacts := ⟨false, false, true, false⟩
#guard !mustHaveJurisdiction coreOffence abroadResident
#guard mayExtendInformingCommission coreOffence abroadResident
#guard coordinationFactors.length == 4
#guard mustCooperate 2
#guard !art11Compliant coreOffence false
#guard art11Compliant ⟨.art3_2, .perpetration⟩ false

end EuLaw.CriminalProcedure.MoneyLaunderingCrimeTests
