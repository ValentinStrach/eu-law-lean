import EuLawLean.Citizenship.EPElections

/-!
# European Parliament elections: tests

Electoral periods and constitutive sessions of 2014, 2019 and 2024 are the real ones (Council
decisions fixing the periods; the Parliament's constitutive sessions on 1 July 2014, 2 July 2019
and 16 July 2024). Persons, residence periods and electorate figures are invented for the tests;
the Préfet du Gers facts follow C-673/20.
-/

namespace EuLaw.Citizenship.EPElectionsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Citizenship.EPElections

/-! ## Regime -/

#guard regimeOn ⟨2026, 12, 10⟩ == .dir93_109
#guard regimeOn ⟨2027, 9, 29⟩ == .dir93_109
#guard regimeOn ⟨2027, 9, 30⟩ == .dir2025_1788
#guard regimeOn ⟨2029, 6, 1⟩ == .dir2025_1788

/-! ## Electoral Act, Arts. 10 and 11 -/

def ep2014 : ElectoralPeriod := ⟨⟨2014, 5, 22⟩⟩
def ep2019 : ElectoralPeriod := ⟨⟨2019, 5, 23⟩⟩
def ep2024 : ElectoralPeriod := ⟨⟨2024, 6, 6⟩⟩

-- Each period runs from a Thursday to a Sunday.
#guard ep2014.valid && ep2019.valid && ep2024.valid
#guard ep2024.endDay == ⟨2024, 6, 9⟩
#guard ep2024.endDay.weekday == .sunday
-- A period starting on a Friday is not lawful.
#guard !(ElectoralPeriod.valid ⟨⟨2024, 6, 7⟩⟩)
-- The Netherlands voted on Thursday 6 June 2024, Italy until Sunday 9 June.
#guard ep2024.contains ⟨2024, 6, 6⟩ && ep2024.contains ⟨2024, 6, 9⟩
#guard !(ep2024.contains ⟨2024, 6, 10⟩)

-- Art. 11(3): the actual constitutive sessions.
#guard constitutiveSession ep2014 == ⟨2014, 7, 1⟩
#guard constitutiveSession ep2019 == ⟨2019, 7, 2⟩
#guard constitutiveSession ep2024 == ⟨2024, 7, 16⟩
-- In 2024 the one-month interval expired on Tuesday 9 July: that Tuesday does not count.
#guard (ep2024.endDay.addMonths 1) == ⟨2024, 7, 9⟩
#guard (Date.mk 2024 7 9).weekday == .tuesday

-- Art. 11(2): an alternative to the 2024 period: 2 May 2024 (Thursday, five weeks earlier) is
-- lawful; 4 April 2024 (more than two months earlier) is not; 4 July 2024 is within one month.
#guard alternativeLawful ep2024 ⟨⟨2024, 5, 2⟩⟩
#guard !(alternativeLawful ep2024 ⟨⟨2024, 4, 4⟩⟩)
#guard alternativeLawful ep2024 ⟨⟨2024, 7, 4⟩⟩
#guard !(alternativeLawful ep2024 ⟨⟨2024, 7, 11⟩⟩)
-- The Council must decide at least a year before the term ends.
#guard alternativeDecisionTimely ⟨2023, 6, 1⟩ ⟨2024, 7, 15⟩
#guard !(alternativeDecisionTimely ⟨2023, 9, 1⟩ ⟨2024, 7, 15⟩)

-- Art. 10(2): with polls closing at 19:00 and 21:00 (minutes of the day, UTC), results may be
-- published from 21:00.
#guard !(mayPublishResults [19 * 60, 21 * 60] (20 * 60))
#guard mayPublishResults [19 * 60, 21 * 60] (21 * 60)

-- Art. 3: thresholds. France's 5 % is lawful, a 6 % threshold is not; a list with 4.9 % fails
-- the French threshold but passes a 3 % one.
#guard thresholdLawful 500 && !(thresholdLawful 600)
#guard !(passesThreshold 500 49 1000) && passesThreshold 300 49 1000
#guard passesThreshold 500 50 1000

-- Art. 7(2): a member of a national parliament cannot sit; a mayor can, unless national law
-- extends incompatibilities (Art. 7(3)).
#guard incompatible (fun _ => false) .nationalParliament
#guard !(incompatible (fun _ => false) .mayor)
#guard incompatible (fun o => o == .mayor) .mayor

/-! ## Who may vote and stand -/

def noRules : NationalRules := {}

-- A Portuguese worker in Luxembourg for three years.
def joana : Citizen := { nationalities := ["PT"], residence := "LU", monthsInHost := 36 }
#guard mayVote noRules joana && mayStand noRules joana
-- Under a (hypothetical) 5-year residence derogation she could not vote yet; after 60 months
-- she can. A 10-year candidacy derogation bars her from standing.
def luDerogation : NationalRules := { derogation := some ⟨5, 10⟩ }
#guard !(mayVote luDerogation joana)
#guard mayVote luDerogation { joana with monthsInHost := 60 }
#guard !(mayStand luDerogation { joana with monthsInHost := 60 })
#guard mayStand luDerogation { joana with monthsInHost := 120 }
-- Third subparagraph: a citizen who lost the vote at home by living abroad is exempt.
#guard mayVote luDerogation { joana with lostHomeRightsByResidence := true }

-- Préfet du Gers (C-673/20): a UK national living in France since 1984 has no right to vote after
-- 1 February 2020.
def ukNational : Citizen :=
  { nationalities := ["GB"], residence := "FR", unionCitizen := false, monthsInHost := 432 }
#guard !(mayVote noRules ukNational)

-- A French and Belgian dual national living in Belgium votes there as a Belgian, outside the
-- Directive.
#guard !(mayVote noRules { nationalities := ["FR", "BE"], residence := "BE" })

-- Art. 5: nationals must have resided 6 months in the electoral territory; an Italian who moved to
-- Ireland two months ago after four years in Germany qualifies.
def sixMonths : NationalRules := { minResidenceMonths := 6 }
def marco : Citizen :=
  { nationalities := ["IT"], residence := "IE", monthsInHost := 2, monthsInOtherMS := 48 }
#guard mayVote sixMonths marco
#guard !(mayVote sixMonths { marco with monthsInOtherMS := 0 })

-- Art. 3 second subparagraph: 5 years of nationality required of candidates; a Croatian national
-- since birth, aged 40, meets it.
def ivana : Citizen := { marco with nationalities := ["HR"], yearsAsMSNational := 40 }
#guard mayStand { minNationalityYears := 5 } ivana
#guard !(mayStand { minNationalityYears := 5 } { marco with yearsAsMSNational := 3 })

-- Arts. 6 and 7: deprivations in the home State.
#guard !(mayStand noRules { joana with standDeprivation := some .otherJudicial })
#guard !(mayStand noRules { joana with standDeprivation := some .appealableAdministrative })
#guard mayStand noRules { joana with standDeprivation := some .unappealableAdministrative }
#guard !(mayVote noRules { joana with homeVoteDeprivation := some .civilOrCriminalCourt })
#guard mayVote noRules { joana with homeVoteDeprivation := some .operationOfLaw }
-- Delvigne: a residence-State disqualification by operation of law is a condition on nationals.
#guard !(mayVote noRules { joana with meetsVoteConditions := false })

/-! ## The derogation threshold -/

-- Illustrative figures: 31 % non-national Union citizens of voting age now, 28 % in 1993.
def highShare : DerogationFacts := ⟨⟨28, 100⟩, ⟨31, 100⟩⟩
#guard mayDerogate .dir93_109 highShare && mayDerogate .dir2025_1788 highShare
#guard derogationLawful .dir2025_1788 highShare ⟨5, 10⟩
#guard !(derogationLawful .dir2025_1788 highShare ⟨6, 10⟩)
#guard !(derogationLawful .dir2025_1788 highShare ⟨5, 11⟩)
-- Exactly 20 % is not enough; 20.1 % is.
#guard !((Electorate.mk 200 1000).exceeds20) && (Electorate.mk 201 1000).exceeds20
-- A State at 15 % in 1993 and 22 % today: no derogation now, possible from 30 September 2027.
def risingShare : DerogationFacts := ⟨⟨15, 100⟩, ⟨22, 100⟩⟩
#guard !(mayDerogate (regimeOn ⟨2026, 12, 10⟩) risingShare)
#guard mayDerogate (regimeOn ⟨2029, 6, 1⟩) risingShare

/-! ## One vote and the information exchange -/

-- Belgium registers a Spanish voter (id 7) and a French voter (id 8); Spain and France strike
-- them from their own rolls for this election.
def beRoll : List Registration := [⟨7, "ES", "BE"⟩, ⟨8, "FR", "BE"⟩]
def homeRolls : List (Nat × MS) := [(7, "ES"), (8, "FR"), (9, "FR")]
#guard afterExchange beRoll homeRolls == [(9, "FR")]
#guard rollsOf beRoll homeRolls 7 == 1 && rollsOf beRoll homeRolls 9 == 1
-- The dual-national gap: id 10, French and Italian, declared France.
#guard rollsOf [⟨10, "FR", "BE"⟩] [(10, "FR"), (10, "IT")] 10 == 2

/-! ## Art. 6(3): checking candidates -/

-- France receives a notification on Tuesday 30 April 2024; 1, 8 and 9 May (Ascension) are public
-- holidays there: the five working days end on Friday 10 May.
def frHolidays2024 : List Date := [⟨2024, 5, 1⟩, ⟨2024, 5, 8⟩, ⟨2024, 5, 9⟩]
#guard Date.ofDays (answerDeadline frHolidays2024 ⟨2024, 4, 30⟩) == ⟨2024, 5, 10⟩
-- Without holidays: Tuesday 7 May. A requested three-day limit: Monday 6 May.
#guard Date.ofDays (answerDeadline [] ⟨2024, 4, 30⟩) == ⟨2024, 5, 7⟩
#guard Date.ofDays (answerDeadline frHolidays2024 ⟨2024, 4, 30⟩ (some 3)) == ⟨2024, 5, 6⟩
-- Invalidating information on time: refused. Late: admitted, then Art. 6(4) acts.
def dl : Nat := answerDeadline frHolidays2024 ⟨2024, 4, 30⟩
#guard !(admittedAtDeadline dl (some ⟨dl, true⟩))
#guard admittedAtDeadline dl (some ⟨dl + 1, true⟩)
#guard admittedAtDeadline dl none
#guard art6_4 true .afterElection == .preventMandate
#guard art6_4 true .beforeElection == .preventElection

/-! ## Declarations -/

def voterDecl2025 : List Element :=
  [.name, .nationality, .birthDateAndPlace, .residenceAddress, .lastHomeConstituency,
   .voteHereOnly, .idDocument]
#guard declarationComplete (voterMandatory .dir2025_1788) [.idDocument] voterDecl2025
#guard declarationComplete (voterMandatory .dir93_109) [.idDocument] voterDecl2025
#guard demandsLawful (voterMandatory .dir2025_1788) (voterOptional .dir2025_1788)
  [.personalIdNumber, .contactDetails]
-- Under 93/109 an identification number or contact details may not be demanded.
#guard !(demandsLawful (voterMandatory .dir93_109) (voterOptional .dir93_109) [.personalIdNumber])
#guard !(demandsLawful (voterMandatory .dir93_109) (voterOptional .dir93_109) [.contactDetails])
-- A candidate's declaration must deny standing elsewhere.
#guard !(declarationComplete (candidateMandatory .dir93_109) []
  [.nationality, .birthDateAndPlace, .lastHomeAddress, .residenceAddress,
   .lastHomeConstituency, .notDeprivedStand])

/-! ## Recast timing -/

-- Art. 13(1): for an electoral period starting on Thursday 6 June 2024, supply begins by Thursday
-- 25 April 2024.
#guard Date.ofDays (exchangeStartDeadline ep2024) == ⟨2024, 4, 25⟩
#guard exchangeTimely ep2024 ⟨2024, 4, 25⟩ && !(exchangeTimely ep2024 ⟨2024, 4, 26⟩)
-- Art. 16(3) (Art. 14(3) of 93/109): for the 2024 period the report is due by 6 December 2022;
-- a report dated 7 November 2023 falls outside that rule.
#guard derogationReportTimely ⟨2022, 12, 6⟩ ep2024
#guard !(derogationReportTimely ⟨2023, 11, 7⟩ ep2024)
-- Art. 17: from the end of the 2024 period (Sunday 9 June), Member States by Monday 9 December
-- 2024, the Commission by Monday 9 June 2025.
#guard Date.ofDays (memberStateReportDeadline [] ep2024) == ⟨2024, 12, 9⟩
#guard Date.ofDays (commissionReportDeadline [] ep2024) == ⟨2025, 6, 9⟩
-- Art. 20(6): a delegated act notified on 15 January 2028: objection period to 15 March 2028,
-- or 15 May 2028 if extended.
#guard Date.ofDays (objectionPeriodEnd [] ⟨2028, 1, 15⟩ false) == ⟨2028, 3, 15⟩
#guard Date.ofDays (objectionPeriodEnd [] ⟨2028, 1, 15⟩ true) == ⟨2028, 5, 15⟩
-- Art. 14 of the recast: postal voting for nationals must be open to Union voters.
#guard !(means_compliant [.postal, .advance] [.advance])
#guard means_compliant [.postal] [.postal, .advance]
-- Art. 8(2): compulsory voting in Belgium binds only Union citizens who registered.
#guard obligedToVote true true && !(obligedToVote true false)

end EuLaw.Citizenship.EPElectionsTests
