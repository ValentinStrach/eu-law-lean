import EuLawLean.Environment.EEA

/-! Tests for Regulation (EC) No 401/2009 (European Environment Agency and EIONET), consolidated
02009R0401-20260101. -/

namespace EuLaw.Environment.EEA

open EuLaw.Time

-- Art. 21: published 21 May 2009, in force on the twentieth day following, 10 June 2009.
#guard entryIntoForce == ⟨2009, 6, 10⟩
#guard publication < entryIntoForce

-- Art. 4(3) and (4): no focal-point deadline; the 1994 window is closed.
#guard focalPointDesignationDeadline == none
#guard identificationWindowOpen ⟨1994, 4, 30⟩
#guard !identificationWindowOpen ⟨1994, 5, 1⟩
#guard !identificationWindowOpen entryIntoForce

-- Art. 2: sixteen tasks, (a) to (p); only (p) comes from Regulation 2025/2457.
#guard allTasks.map Task.point == "abcdefghijklmnop".toList
#guard (allTasks.filter Task.addedBy2025_2457) == [.chemicals]
#guard allPriorityAreas.length == 8

-- Art. 2(d): advice on request, consistent with the programme; peer review on specific request.
/-- Art. 2(d): a requested advice without peer review. -/
def adviceOk : AdviceRequest := ⟨true, true, false, false, false⟩
/-- Art. 2(d): a peer review the Member State did not specifically request. -/
def peerUnasked : AdviceRequest := ⟨true, true, false, true, false⟩
/-- Art. 2(d): a peer review specifically requested. -/
def peerAsked : AdviceRequest := ⟨true, true, false, true, true⟩
/-- Art. 2(d): advice nobody requested. -/
def unrequested : AdviceRequest := ⟨false, true, false, false, false⟩
#guard mayAdvise adviceOk
#guard !mayAdvise peerUnasked
#guard mayAdvise peerAsked
#guard !mayAdvise unrequested

-- Art. 2(h): five-yearly report; after one in 2025 the next is due in 2030.
#guard nextStateReportYear 2025 == 2030

-- Art. 4(5): a five-year designation under a seven-year programme complies; eight years do not.
/-- Art. 4(5): a seven-year multiannual work programme (illustrative). -/
def programme : Span := ⟨⟨2021, 1, 1⟩, ⟨2027, 12, 31⟩⟩
/-- Art. 4(5): a five-year designation. -/
def fiveYears : Span := ⟨⟨2022, 1, 1⟩, ⟨2026, 12, 31⟩⟩
/-- Art. 4(5): an eight-year designation. -/
def eightYears : Span := ⟨⟨2021, 1, 1⟩, ⟨2028, 12, 31⟩⟩
#guard topicCentreDesignationValid programme fiveYears true
#guard !topicCentreDesignationValid programme eightYears true
#guard !topicCentreDesignationValid programme fiveYears false
#guard fiveYears.within programme

-- Art. 5: focal-point agreement only where the Member State so provides.
#guard needsFocalPointAgreement true true
#guard !needsFocalPointAgreement false true

-- Art. 8(1) and (3): 31 members, 21 needed, 11 not in favour block.
#guard eu27.members == 31
#guard minYes 31 == 21
#guard blockingMinority 31 == 11
#guard twoThirds 31 21
#guard !twoThirds 31 20
#guard !twoThirds 0 0
-- With five voting representatives of other countries: 36 members, 24 needed.
#guard (BoardComposition.mk 27 5).members == 36
#guard minYes 36 == 24
#guard (BoardComposition.mk 27 5).base .otherCountriesDoNotVote == 31

-- Ballots: 19 Member States and both Commission representatives in favour, 8 Member States
-- abstaining or absent, both Parliament scientists against.
/-- Art. 8(3): 21 of 31 members in favour. -/
def ballot21 : BoardBallot :=
  List.replicate 19 (.memberState, .inFavour) ++ List.replicate 8 (.memberState, .abstain) ++
  [(.commission, .inFavour), (.commission, .inFavour), (.parliament, .against),
   (.parliament, .against)]
/-- Art. 8(3): 20 of 31 members in favour. -/
def ballot20 : BoardBallot :=
  List.replicate 18 (.memberState, .inFavour) ++ List.replicate 9 (.memberState, .abstain) ++
  [(.commission, .inFavour), (.commission, .inFavour), (.parliament, .against),
   (.parliament, .against)]
-- The same with five representatives of other countries voting against.
/-- Art. 8(1) and (3): `ballot21` plus five other countries against. -/
def ballotOthers : BoardBallot := ballot21 ++ List.replicate 5 (.otherCountry, .against)
#guard ballotFits eu27 ballot21
#guard !ballotFits eu27 ballotOthers
#guard ballotFits ⟨27, 5⟩ ballotOthers
#guard boardAdopts .otherCountriesVote ballot21
#guard !boardAdopts .otherCountriesVote ballot20
#guard boardAdopts .otherCountriesDoNotVote ballotOthers
#guard !boardAdopts .otherCountriesVote ballotOthers

-- Art. 9(1): the Executive Director needs a Commission proposal; Art. 8(4) the committee.
/-- Arts. 8(4), 9(1), 14 and 17: every procedural step met. -/
def allSteps : Steps := ⟨true, true, true, true, true, true, true⟩
/-- Art. 9(1): no Commission proposal. -/
def noProposal : Steps := { allSteps with commissionProposal := false }
/-- Art. 8(4): scientific committee not consulted. -/
def noCommittee : Steps := { allSteps with scientificCommitteeConsulted := false }
#guard decisionValid .otherCountriesVote .executiveDirector allSteps ballot21
#guard !decisionValid .otherCountriesVote .executiveDirector noProposal ballot21
#guard !decisionValid .otherCountriesVote .executiveDirector allSteps ballot20
#guard !decisionValid .otherCountriesVote .annualProgramme noCommittee ballot21
#guard decisionValid .otherCountriesVote .budget noCommittee ballot21

-- Terms: chairman 3 years, Executive Director 5, scientific committee and Advisory Board 4.
#guard Office.executiveDirector.termEnd ⟨2023, 6, 1⟩ == ⟨2028, 6, 1⟩
#guard Office.boardChair.termEnd ⟨2025, 3, 15⟩ == ⟨2028, 3, 15⟩
#guard Office.scientificCommitteeMember.termEnd ⟨2024, 1, 1⟩ == ⟨2028, 1, 1⟩
#guard Office.scientificCommitteeMember.mayStartTerm 1
#guard !Office.scientificCommitteeMember.mayStartTerm 2
#guard !Office.advisoryBoardMember.mayStartTerm 2
#guard Office.executiveDirector.mayStartTerm 3
#guard Office.advisoryBoardMember.maxYears == some 8
#guard Office.executiveDirector.maxYears == none

-- Art. 9(1): scientific staff need the committee's opinion.
#guard !recruitmentLawful true false
#guard recruitmentLawful false false

-- Art. 10a: 15 experts, at most two per nationality (the codes are illustrative).
/-- Art. 10a(2) and (3): a Member State national meeting every criterion. -/
def expert (n : String) : Expert := ⟨n, true, true, true, true, true, true⟩
/-- Art. 10a(2): an expert of a non-member country, meeting every criterion. -/
def nonMember (n : String) : Expert := ⟨n, false, true, true, true, true, true⟩
/-- Art. 10a(2): fifteen experts, at most two per nationality. -/
def board15 : List Expert :=
  ["AT", "AT", "BE", "BE", "DE", "DE", "DK", "DK", "ES", "ES", "FR", "FR", "IT", "IT", "PL"].map
    expert
/-- Art. 10a(2): three experts of the same Member State. -/
def board15ThreeDE : List Expert :=
  ["AT", "AT", "BE", "BE", "DE", "DE", "DE", "DK", "ES", "ES", "FR", "FR", "IT", "IT", "PL"].map
    expert
/-- Art. 10a(2): only fourteen experts. -/
def board14 : List Expert := board15.drop 1
/-- Art. 10a(2): one member whose independence is in doubt. -/
def board15NotIndependent : List Expert :=
  board15.take 14 ++ [{ expert "PL" with independent := false }]
#guard advisoryBoardValid board15 true
#guard !advisoryBoardValid board15 false
#guard !advisoryBoardValid board15ThreeDE true
#guard !advisoryBoardValid board14 true
#guard !advisoryBoardValid board15NotIndependent true
#guard nationalityCount board15ThreeDE "DE" == 3
-- The cap concerns Member State nationalities: three nationals of a non-member country pass.
/-- Art. 10a(2): twelve Member State nationals and three of one non-member country. -/
def board15ThreeNonMember : List Expert := board15.take 12 ++ ["NO", "NO", "NO"].map nonMember
#guard advisoryBoardValid board15ThreeNonMember true

-- Art. 11: budget in balance, Advisory Board included (cents).
/-- Art. 11: a balanced budget in cents (illustrative amounts). -/
def budget2026 : Budget := ⟨9000000000, 500000000, 100000000, 9600000000, 150000000⟩
#guard budget2026.wellFormed
#guard !({ budget2026 with expenditure := 9700000000 } : Budget).wellFormed
#guard financialYear 2026 == ⟨⟨2026, 1, 1⟩, ⟨2026, 12, 31⟩⟩

-- Art. 12(1): estimates for 2027 due by 31 March 2026; Art. 12(5) final budget.
#guard estimatesDeadline 2027 == ⟨2026, 3, 31⟩
#guard !budgetFinal true false

-- Art. 12(6): six weeks from Thursday 15 January 2026 end on Thursday 26 February 2026.
#guard opinionDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 2, 26⟩
-- From Saturday 17 January 2026 the period ends Saturday 28 February, so Monday 2 March.
#guard opinionDeadline [] ⟨2026, 1, 17⟩ == ⟨2026, 3, 2⟩
#guard opinionInTime [] ⟨2026, 1, 17⟩ ⟨2026, 3, 2⟩
#guard !opinionInTime [] ⟨2026, 1, 15⟩ ⟨2026, 2, 27⟩

-- Art. 13: the cycle for financial year 2025.
#guard provisionalAccountsDeadline 2025 == ⟨2026, 3, 1⟩
#guard courtOfAuditorsDeadline 2025 == ⟨2026, 3, 31⟩
#guard annualReportDeadline 2025 == ⟨2026, 6, 15⟩
#guard finalAccountsDeadline 2025 == ⟨2026, 7, 1⟩
#guard replyDeadline 2025 == ⟨2026, 9, 30⟩
#guard dischargeInTime 2025 ⟨2027, 4, 29⟩
#guard !dischargeInTime 2025 ⟨2027, 4, 30⟩

-- Art. 13(10): Council recommendation by qualified majority (illustrative populations).
/-- Art. 13(10): all 27 Council members in favour (illustrative populations). -/
def councilAll : Institutions.Ballot := List.replicate 27 (16000000, .inFavour)
/-- Art. 13(10): ten in favour, seventeen against. -/
def councilTen : Institutions.Ballot :=
  List.replicate 10 (16000000, .inFavour) ++ List.replicate 17 (16000000, .against)
#guard councilRecommends false councilAll
#guard !councilRecommends false councilTen
#guard dischargeValid 2025 false councilAll ⟨2027, 4, 15⟩
#guard !dischargeValid 2025 false councilTen ⟨2027, 4, 15⟩
#guard !dischargeValid 2025 false councilAll ⟨2027, 5, 15⟩

-- Art. 14: departures need both a specific need and the Commission's prior consent.
#guard financialRulesLawful false false false
#guard !financialRulesLawful true true false
#guard financialRulesLawful true true true

-- Art. 15: duties; Art. 15(1) in the wording of Regulation 2025/2457 (chemicals cooperation).
#guard Partner.echa.mandatory
#guard !Partner.thirdCountryInstitution.mandatory
#guard Partner.ema.chemicalsCooperation
#guard !Partner.jrc.chemicalsCooperation

-- Art. 18: contractual disputes reach the Court only under an arbitration clause.
#guard !courtJurisdiction .contractual false
#guard courtJurisdiction .contractual true
#guard courtJurisdiction .nonContractual false

-- Art. 19 and Art. 8(1): 27 Member States, five countries with agreements (illustrative), one
-- country without an agreement.
/-- Art. 19: a Member State. -/
def ms : Country := ⟨true, true, false⟩
/-- Art. 19: a non-member country with an agreement. -/
def partner : Country := ⟨false, true, true⟩
/-- Art. 19: a non-member country without an agreement. -/
def outsider : Country := ⟨false, true, false⟩
/-- Arts. 8(1) and 19: 27 Member States, five partners and one outsider (illustrative). -/
def countries : List Country :=
  List.replicate 27 ms ++ List.replicate 5 partner ++ [outsider]
#guard compositionOf countries == ⟨27, 5⟩
#guard partner.boardSeats == 1
#guard outsider.boardSeats == 0

-- Art. 20: references to Regulation 1210/90.
#guard readReference .reg1210_90 == .reg401_2009
#guard readReference .other == .other

end EuLaw.Environment.EEA
