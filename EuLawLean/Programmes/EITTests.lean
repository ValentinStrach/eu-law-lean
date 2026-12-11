import EuLawLean.Programmes.EIT

/-!
# European Institute of Innovation and Technology: tests

Worked cases for `EIT.lean` (Regulation (EU) 2021/819, OJ version, no amending act recorded by
CELLAR). Amounts are in euro cents, rates in basis points; partners and KICs are illustrative.
-/

namespace EuLaw.Programmes.EIT.Tests

open EuLaw.Time EuLaw.Programmes.EIT

/-! ## Dates (Arts. 19, 26, 27, 28) -/

#guard entryIntoForce == ⟨2021, 5, 28⟩
#guard applicationDate 9 none == ⟨2021, 1, 1⟩
#guard applicationDate 18 none == ⟨2021, 1, 1⟩
#guard applicationDate 7 (some 1) == ⟨2021, 1, 1⟩
#guard applicationDate 7 (some 2) == ⟨2021, 5, 28⟩
#guard applicationDate 11 none == ⟨2021, 5, 28⟩
#guard repealDate294 6 (some 1) == ⟨2021, 1, 1⟩
#guard repealDate294 6 (some 2) == ⟨2021, 5, 28⟩
#guard repealDate294 14 none == ⟨2021, 1, 1⟩
#guard repealDate294 10 none == ⟨2021, 5, 28⟩
#guard reportDue 0 == ⟨2022, 5, 29⟩
#guard reportDue 4 == ⟨2026, 5, 29⟩
#guard reviewDeadline == ⟨2026, 12, 31⟩

/-! ## SIA and business plans (Arts. 2(12), 4) -/

#guard SiaAdoption.valid ⟨true, true, true, true⟩
#guard !SiaAdoption.valid ⟨true, true, false, true⟩
#guard businessPlanOk 3
#guard !businessPlanOk 4

/-! ## Forming a KIC (Arts. 8, 9) -/

-- A seven-partner consortium: two universities, a research centre, two companies, a city and a
-- Norwegian (associated country) research institute.
/-- Helper for Art. 9: a university in the Netherlands. -/
def uniNl : Partner := ⟨"University NL", .hei, .memberState .netherlands, 10⟩
/-- Helper for Art. 9: a university in Poland. -/
def uniPl : Partner := ⟨"University PL", .hei, .memberState .poland, 11⟩
/-- Helper for Art. 9: a research organisation in France. -/
def labFr : Partner := ⟨"Research centre FR", .researchOrganisation, .memberState .france, 12⟩
/-- Helper for Art. 9: a private company in Germany. -/
def firmDe : Partner := ⟨"Company DE", .privateCompany, .memberState .germany, 13⟩
/-- Helper for Art. 9: a private company in the Netherlands. -/
def firmNl : Partner := ⟨"Company NL", .privateCompany, .memberState .netherlands, 14⟩
/-- Helper for Art. 9: a city in Spain. -/
def cityEs : Partner := ⟨"City ES", .other, .memberState .spain, 15⟩
/-- Helper for Art. 9: a research organisation in an associated country. -/
def labNo : Partner := ⟨"Institute NO", .researchOrganisation, .associatedCountry 1, 16⟩
/-- Helper for Art. 9: a second research organisation in an associated country. -/
def labNo2 : Partner := ⟨"Institute NO 2", .researchOrganisation, .associatedCountry 1, 17⟩
/-- Helper for Art. 9(4): a company in a non-associated third country. -/
def firmUs : Partner := ⟨"Company US", .privateCompany, .thirdCountry 2, 18⟩

/-- Arts. 9(3) and (4): a seven-partner consortium. -/
def consortium : List Partner := [uniNl, uniPl, labFr, firmDe, firmNl, cityEs, labNo]

#guard canFormKIC consortium
#guard (memberStates consortium).length == 5
#guard inMemberStates consortium == 6

-- Art. 9(3): all partners in two Member States fail, whatever their number.
#guard !art9_3 [uniNl, firmNl, { labFr with place := .memberState .netherlands }, firmDe]

-- Art. 9(3): the research organisation must be in the independent group; a Norwegian one does not
-- bring a third Member State.
#guard !art9_3 [uniNl, labNo, firmDe]
#guard !art9_3 [uniNl, labNo, firmDe, cityEs]
#guard art9_3 [uniNl, labNo, firmDe, cityEs, labFr]

-- Art. 9(3): a company of the same control group as the university is not independent.
#guard !art9_3 [uniNl, labFr, { firmDe with group := 10 }]
#guard art9_3 [uniNl, labFr, { firmDe with group := 10 }, firmNl, cityEs]

-- Art. 9(3): strict reading needs the three kinds in three different Member States.
#guard art9_3Strict [uniNl, labFr, firmDe]
#guard !art9_3Strict [uniNl, labFr, firmNl, cityEs]
#guard art9_3 [uniNl, labFr, firmNl, cityEs]

-- Art. 9(4): two thirds of partners in the Member States (4 of 6 yes, 3 of 5 no).
#guard art9_4 [uniNl, labFr, firmDe, cityEs, labNo, labNo2]
#guard !art9_4 [uniNl, labFr, firmDe, labNo, firmUs]
#guard !canFormKIC [uniNl, labFr, firmDe, labNo, firmUs]

-- Art. 9(5): criteria published the day before the launch, not on the same day.
#guard criteriaTimely ⟨2025, 6, 30⟩ ⟨2025, 7, 1⟩
#guard !criteriaTimely ⟨2025, 7, 1⟩ ⟨2025, 7, 1⟩

/-! ## Partnership agreement (Arts. 11, 12) -/

/-- Art. 11(1): a partnership agreement starting on 1 January 2021. -/
def kicAgreement : Agreement := ⟨⟨2021, 1, 1⟩, 0⟩

#guard kicAgreement.initialExpiry == ⟨2028, 1, 1⟩
#guard kicAgreement.lastDay == ⟨2027, 12, 31⟩
#guard kicAgreement.interimWindowEnd == ⟨2024, 1, 1⟩
#guard kicAgreement.extensionInterimWindowEnd == ⟨2031, 1, 1⟩
#guard kicAgreement.assessmentTimely ⟨2027, 3, 1⟩
#guard !kicAgreement.assessmentTimely ⟨2028, 1, 1⟩

/-- Art. 11(4): a timely extension case with positive reviews. -/
def extCase : ExtensionCase :=
  ⟨true, true, ⟨2027, 3, 1⟩, true, true, true, true, ⟨2027, 6, 15⟩, 7⟩

#guard extensionAllowed kicAgreement extCase
#guard (kicAgreement.extend extCase).expiry == ⟨2035, 1, 1⟩
#guard (kicAgreement.extend extCase).lastDay == ⟨2034, 12, 31⟩
#guard (kicAgreement.extend extCase).totalYears == 14

-- Art. 11(4): no extension beyond seven years, after expiry, without the MSRG or with a negative
-- comprehensive assessment.
#guard !extensionAllowed kicAgreement { extCase with years := 8 }
#guard !extensionAllowed kicAgreement { extCase with decisionDate := ⟨2028, 1, 2⟩ }
#guard !extensionAllowed kicAgreement { extCase with msrgConsulted := false }
#guard !extensionAllowed kicAgreement { extCase with assessmentPositive := false }
#guard !extensionAllowed (kicAgreement.extend extCase) extCase

-- Art. 11(6) and (7), Art. 12(3).
#guard correctiveRequired false true
#guard !correctiveRequired false false
#guard memorandumAllowed kicAgreement true ⟨2027, 10, 1⟩ true true
#guard !memorandumAllowed kicAgreement false ⟨2027, 10, 1⟩ true true
#guard mayUseBrand kicAgreement ⟨2026, 12, 11⟩ false
#guard !mayUseBrand kicAgreement ⟨2028, 1, 1⟩ false
#guard mayUseBrand kicAgreement ⟨2028, 1, 1⟩ true

/-! ## EIT label (Art. 13) -/

#guard eitLabelled true true true
#guard !eitLabelled true true false

/-! ## Funding rates (Art. 18) -/

/-- Art. 18(4): made-up yearly rates for illustration, not the rates of the SIA. -/
def schedule : List Nat := [10000, 10000, 9000, 8000, 7000, 6000, 5000]

#guard scheduleOk schedule
#guard !scheduleOk [10000, 9000, 9500]
#guard !scheduleOk [11000, 9000]
#guard rateInYear schedule 2 == 9000
#guard rateInYear schedule 9 == 0

-- EUR 1 000 000 of eligible costs at 70 %: EUR 700 000 from the EIT, EUR 300 000 from partners.
#guard eitContribution 100000000 7000 == 70000000
#guard partnerShare 100000000 7000 == 30000000
#guard eitContribution 100000000 12000 == 100000000

/-! ## Budget (Arts. 21, 22) -/

#guard unionContribution == 272600000000
#guard additional2018 == 21000000000
#guard budgetBalanced 5 5
#guard !budgetBalanced 5 6

/-! ## MSRG and tasks (Arts. 5(3), 6) -/

#guard msrgSize 2 == 29
#guard msrgMeetingsOk 2
#guard !msrgMeetingsOk 1
#guard stakeholderForumTimely ⟨2024, 10, 1⟩ ⟨2026, 10, 1⟩
#guard !stakeholderForumTimely ⟨2024, 10, 1⟩ ⟨2026, 10, 2⟩

/-! ## Governing Board (Annex I, Sections 1 and 3) -/

#guard boardTermEnd ⟨2022, 6, 1⟩ false == ⟨2026, 6, 1⟩
#guard boardTermEnd ⟨2022, 6, 1⟩ true == ⟨2028, 6, 1⟩
#guard boardExtensionAllowed ⟨2022, 6, 1⟩ false true
#guard !boardExtensionAllowed ⟨2019, 6, 1⟩ false true
#guard !boardExtensionAllowed ⟨2022, 6, 1⟩ true true
#guard substituteReappointable ⟨2024, 1, 15⟩ ⟨2025, 12, 31⟩ true
#guard !substituteReappointable ⟨2023, 1, 15⟩ ⟨2025, 12, 31⟩ true

#guard adopted .chairElection 15 10 false
#guard !adopted .chairElection 15 9 false
#guard adopted (.sec2 1 'e') 15 10 true
#guard !adopted (.sec2 1 'e') 15 15 false
#guard adopted (.sec2 1 'k') 15 8 false
#guard requiresMsrgOpinion (.sec2 1 'k') true
#guard !requiresMsrgOpinion (.sec2 1 'k') false
#guard requiresMsrgOpinion (.sec2 1 'h') false

#guard msrgOpinionDeadline ⟨2026, 3, 10⟩ == ⟨2026, 5, 10⟩
#guard msrgStepDone ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ none
#guard !msrgStepDone ⟨2026, 3, 10⟩ ⟨2026, 5, 10⟩ none
#guard msrgStepDone ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 3, 30⟩)

#guard ordinarySessionsOk 4
#guard !ordinarySessionsOk 3
#guard extraordinaryConvened false false 5 15
#guard !extraordinaryConvened false false 4 15
#guard extraordinaryConvened false true 0 15
#guard mayRenewTwoYearTerm 1
#guard !mayRenewTwoYearTerm 2

/-! ## Executive Committee and Director (Annex I, Sections 4 and 5) -/

#guard execAdopted 4 3
#guard !execAdopted 4 2
#guard directorExtensionAllowed 48 false true
#guard !directorExtensionAllowed 49 false true
#guard !directorExtensionAllowed 24 true true
#guard !directorMayReapply true
#guard !directorRemovalValid true false

end EuLaw.Programmes.EIT.Tests
