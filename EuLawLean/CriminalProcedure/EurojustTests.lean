import EuLawLean.CriminalProcedure.Eurojust

/-!
# Regulation (EU) 2018/1727 (Eurojust): tests

Worked cases for `Eurojust.lean`. The cases are invented and typical: a drug network across
three Member States, a VAT carousel handled by the EPPO, a fraud also involving Denmark or
Ireland, a single-State case with a third country, a College vote, a terrorism file and the
storage limits of the data. Holidays are left empty unless stated.
-/

namespace EuLaw.CriminalProcedure.EurojustTests

open EuLaw.Time EuLaw.CriminalProcedure.Eurojust

/-! ## Arts. 2 and 3: competence -/

-- Art. 2(1), 3(1): drug trafficking between the Netherlands, Belgium and France.
def drugs : Case :=
  { offence := .annexI .drugTrafficking, states := [.NL, .BE, .FR],
    date := ⟨2026, 3, 2⟩ }
#guard drugs.competent
#guard drugs.mayExercise
#guard drugs.mayAct

-- Art. 3(1): a VAT carousel among Italy and Germany handled by the EPPO in 2026: barred.
def carousel : Case :=
  { offence := .annexI .financialInterests, states := [.IT, .DE],
    date := ⟨2026, 5, 4⟩, eppoCompetent := true, eppoExercises := true, requestByEPPO := true }
#guard carousel.competent
#guard carousel.eppoBar
#guard !carousel.mayExercise
#guard !carousel.mayAct

-- Art. 3(1): the same fraud in 2020, before the EPPO assumed its tasks: not barred.
def carousel2020 : Case := { carousel with date := ⟨2020, 10, 1⟩ }
#guard !carousel2020.eppoBar
#guard carousel2020.mayAct

-- Art. 3(1), exception: Ireland (not participating) is also involved and the EPPO asks Eurojust.
def withIreland : Case := { carousel with states := [.IT, .DE, .IE] }
#guard withIreland.nonParticipantInvolved
#guard withIreland.art3_1Exception
#guard withIreland.mayAct
-- Without any request from Ireland or the EPPO, the bar applies.
def withIrelandNoRequest : Case := { withIreland with requestByEPPO := false }
#guard !withIrelandNoRequest.mayAct

-- Art. 3(2): the EPPO decides not to exercise its competence: Eurojust exercises its own.
def declined : Case := { carousel with eppoExercises := false }
#guard declined.mayExercise
#guard declined.mayAct

-- Art. 3(4)(c): money laundering to hide the proceeds of a corruption scheme is a related offence.
def related : Case :=
  { offence := .related .corruption .ensureImpunity, states := [.AT, .SI],
    date := ⟨2026, 1, 15⟩ }
#guard related.competent
#guard related.mayAct

-- Art. 3(3): a crime outside Annex I, only on request of a competent authority.
def otherNoRequest : Case := { offence := .other, states := [.PL, .LT], date := ⟨2026, 2, 2⟩ }
#guard !otherNoRequest.competent
#guard !otherNoRequest.mayAct
#guard ({ otherNoRequest with requestByAuthority := true } : Case).mayAct

-- Art. 3(5): Spain and Morocco, essential interest, no agreement.
def thirdCountry : Case :=
  { offence := .annexI .immigrantSmuggling, states := [.ES],
    date := ⟨2026, 6, 1⟩, thirdPartyAffected := true, essentialInterest := true }
#guard thirdCountry.mayAct
#guard !({ thirdCountry with essentialInterest := false } : Case).mayAct

-- Art. 3(6): one Member State, Union repercussions, at the Commission's request; Portugal
-- opposes.
def single : Case :=
  { offence := .annexI .environmentalCrime, states := [.PT],
    date := ⟨2026, 7, 1⟩, unionRepercussions := true, requestByCommission := true }
#guard single.mayAct
#guard !({ single with memberStateOpposes := true } : Case).mayAct
-- A single-State case without Union repercussions is outside Eurojust's tasks.
#guard !({ single with unionRepercussions := false } : Case).mayAct

-- Annex I: genocide, crimes against humanity and war crimes are listed (Art. 4(1)(j)).
#guard CrimeForm.all.contains .coreInternationalCrimes
#guard CrimeForm.all.length == 30

/-! ## Art. 4 -/

#guard opinionDue 2 true
#guard !opinionDue 2 false
#guard ({ investigation := true } : RefusalGrounds).mayRefuse
#guard !({ } : RefusalGrounds).mayRefuse

/-! ## Arts. 7 and 8: national members -/

-- Art. 7(5): appointed 1 September 2022, term ends 1 September 2027; with one renewal, 2032.
#guard termEnd ⟨2022, 9, 1⟩ 0 == ⟨2027, 9, 1⟩
#guard termEnd ⟨2022, 9, 1⟩ 1 == ⟨2032, 9, 1⟩
#guard mayRenew 0
#guard !mayRenew 1
-- Art. 7(5): holdover after expiry, deputy unable to act, Member State consents.
def holdover : Holdover := { deputyUnable := true, memberStateConsents := true }
#guard inOffice ⟨2022, 9, 1⟩ 0 holdover ⟨2027, 10, 1⟩
#guard !inOffice ⟨2022, 9, 1⟩ 0 { holdover with memberStateConsents := false } ⟨2027, 10, 1⟩
#guard !inOffice ⟨2022, 9, 1⟩ 0 { holdover with renewedOrReplaced := true } ⟨2027, 10, 1⟩

-- Art. 14(2), 7(7): the member absent, the deputy votes; both absent, an Assistant who is a
-- prosecutor votes, one who is not does not.
#guard voter false true true true == some .deputy
#guard voter false false true true == some .assistant
#guard voter false false true false == none

-- Art. 8: agreement given; urgent without contact (inform afterwards); constitutional conflict.
#guard art8Route false true false == .withAgreement
#guard art8Route false false true == .urgent
#guard (art8Route false false true).mustInform
#guard art8Route true true true == .proposalOnly
#guard art8Route false false false == .none

/-! ## Arts. 5, 10, 11, 13, 14, 17: College -/

-- Art. 10(1): 27 national members, plus the Commission in management matters.
#guard collegeSize 27 false == 27
#guard collegeSize 27 true == 28
-- Art. 14(1): 14 of 27 is a majority, 13 is not.
#guard adopted .ordinary 14 27
#guard !adopted .ordinary 13 27
-- Art. 5(2)(d): budget, management meeting of 28 members: 19 needed.
#guard adopted .budget 19 (collegeSize 27 true)
#guard !adopted .budget 18 (collegeSize 27 true)
-- Art. 5(5): rules of procedure, 15 votes: only in the simple-majority fallback.
#guard !adopted (.rulesOfProcedure false) 15 27
#guard adopted (.rulesOfProcedure true) 15 27
-- Art. 11(1): Vice-President in round 2 needs 18; in round 3 14 suffice.
#guard !adopted (.electVicePresident 2) 14 27
#guard adopted (.electVicePresident 3) 14 27
#guard !adopted (.electPresident 5) 17 27
-- Art. 11(6): dismissal proposed by 9 of 27; 26 voting members, 18 votes suffice, 17 do not.
#guard dismissed 9 18 27
#guard !dismissed 9 17 27
#guard !dismissed 8 27 27
-- Art. 13(2): 9 of 27 members can call a meeting.
#guard meetingOnRequest 9 27
#guard !meetingOnRequest 8 27
-- Art. 11(4), 17: four-year terms, renewed once.
#guard presidentTermYears == 4 && mayBeReelected 0 && !mayBeReelected 1
#guard validDirectorExtension 0 4 && !validDirectorExtension 0 5 && !validDirectorExtension 1 2
-- Art. 12(3): half of a 9 000 EUR monthly salary.
#guard compensationCents 900000 == 450000
#guard compensationAvailable true true true && !compensationAvailable true true false

/-! ## Art. 21: information exchange -/

-- Art. 21(5)(a): human trafficking, four Member States, requests sent to two, 8 years maximum.
def thb : Art21Case :=
  { statesAffected := 4, statesRequested := 2,
    offence := some .traffickingInHumanBeings, maxPenaltyYears := 8 }
#guard thb.triggers
-- Five years punishable: reported where the Member State chose five, not where it chose six.
def thb5 : Art21Case := { thb with maxPenaltyYears := 5 }
#guard thb5.triggers
#guard !({ thb5 with threshold := .six } : Art21Case).triggers
-- Requests sent to one Member State only: no duty under 21(5).
#guard !({ thb with statesRequested := 1 } : Art21Case).triggers
-- Art. 21(5)(b): unlisted crime but a criminal organisation.
def orgCrime : Art21Case :=
  { statesAffected := 3, statesRequested := 2, criminalOrganisation := true }
#guard orgCrime.triggers
-- Art. 21(6)(b): controlled delivery through Austria, Germany and Switzerland.
#guard ({ deliveryCountries := 3, deliveryMemberStates := 2 } : Art21_6).triggers
#guard !({ deliveryCountries := 3, deliveryMemberStates := 1 } : Art21_6).triggers
-- Art. 21(7), (10).
#guard mustInform true false false
#guard !mustInform true true false
#guard !mustInform true false true
#guard !isRequestForAssistance false

/-! ## Art. 21a: terrorism -/

def plot : TerrorismCase := { judicialStage := true }
#guard plot.mustInform
#guard !({ plot with clearlyOneMemberState := true } : TerrorismCase).mustInform
#guard !({ plot with jeopardy := true } : TerrorismCase).mustInform
#guard !({ judicialStage := false } : TerrorismCase).mustInform
#guard mayTransmit .identification false false
#guard !mayTransmit .biometric true false
#guard mayTransmit .biometric true true
-- Art. 21a(5): a change on Monday 7 December 2026; ten working days later is Monday 21 December.
#guard Date.ofDays (updateTarget [] (Date.toDays ⟨2026, 12, 7⟩)) == ⟨2026, 12, 21⟩

/-! ## Art. 29: storage limits -/

-- Art. 29(1)(c): last final decision 10 March 2026, limitation in 2035: limit 10 March 2029.
def file1 : Storage :=
  { limitationAll := some ⟨2035, 1, 1⟩, lastFinalDecision := some ⟨2026, 3, 10⟩ }
#guard file1.limit == some (Date.toDays ⟨2029, 3, 10⟩)
-- Art. 29(1)(d): coordination ended earlier, 1 June 2026: that date applies.
def file2 : Storage := { file1 with coordinationEnded := some ⟨2026, 6, 1⟩ }
#guard file2.limit == some (Date.toDays ⟨2026, 6, 1⟩)
-- Unless an Art. 21(5) or (6) duty exists.
def file3 : Storage := { file2 with art21Duty := true }
#guard file3.limit == some (Date.toDays ⟨2029, 3, 10⟩)
-- No date known: no limit computed yet.
#guard ({ } : Storage).limit == none

-- Art. 29(1a)(b): Art. 21a data, conviction final 1 February 2026: limit 1 February 2031;
-- after an acquittal: 1 February 2028.
def terr : TerrorismStorage := { lastFinalDecision := some ⟨2026, 2, 1⟩ }
#guard terr.limit == some (Date.toDays ⟨2031, 2, 1⟩)
def terrAcq : TerrorismStorage := { terr with acquittalOrNoProsecution := true }
#guard terrAcq.limit == some (Date.toDays ⟨2028, 2, 1⟩)
def terr27 : TerrorismStorage := { terr with art27_5Decision := some ⟨2027, 1, 1⟩ }
#guard terr27.limit == some (Date.toDays ⟨2027, 1, 1⟩)

-- Art. 29(2): entered 15 January 2025: reviews 2028 and 2031; EDPS informed after five years.
#guard reviewDate ⟨2025, 1, 15⟩ 1 == ⟨2028, 1, 15⟩
#guard reviewDate ⟨2025, 1, 15⟩ 2 == ⟨2031, 1, 15⟩
#guard edpsInformed true ⟨2025, 1, 15⟩ ⟨2030, 1, 16⟩
#guard !edpsInformed true ⟨2025, 1, 15⟩ ⟨2030, 1, 15⟩
#guard !edpsInformed false ⟨2025, 1, 15⟩ ⟨2031, 1, 1⟩
-- Art. 29(3), (5), (7).
#guard keptAfterReview true true && !keptAfterReview true false
#guard destroyFile true { }
#guard !destroyFile true { proofOrClaims := true }

/-! ## Art. 31: right of access -/

-- Request received by Eurojust on Friday 13 March 2026: answer by Monday 15 June 2026
-- (13 June is a Saturday).
#guard Date.ofDays (answerDeadline [] ⟨2026, 3, 13⟩) == ⟨2026, 6, 15⟩
#guard Date.ofDays (referralDeadline [] ⟨2026, 3, 13⟩) == ⟨2026, 4, 13⟩
#guard !grantAccess true true
#guard grantAccess true false

/-! ## Arts. 80 and 82 -/

#guard oldCmsUsable ⟨2027, 12, 1⟩ false
#guard !oldCmsUsable ⟨2027, 12, 2⟩ false
#guard !oldCmsUsable ⟨2027, 6, 1⟩ true
-- Art. 80(10): implementing act in force 20 May 2026: other channels until 1 June 2028.
#guard channelTransitionEnd ⟨2026, 5, 20⟩ == ⟨2028, 6, 1⟩
#guard otherChannelsAllowed ⟨2026, 5, 20⟩ ⟨2028, 6, 1⟩ false
#guard !otherChannelsAllowed ⟨2026, 5, 20⟩ ⟨2028, 6, 2⟩ false
#guard entryIntoForce == ⟨2018, 12, 11⟩

end EuLaw.CriminalProcedure.EurojustTests
