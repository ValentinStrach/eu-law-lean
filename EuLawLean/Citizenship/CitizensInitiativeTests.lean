import EuLawLean.Citizenship.CitizensInitiative

/-!
# Regulation (EU) 2019/788: tests

Initiatives, organisers and tallies are invented; dates are checked against the calendar.
Holidays are left empty unless stated (weekends still count under Art. 3(4) of 1182/71).
-/

namespace EuLaw.Citizenship.CitizensInitiativeTests

open EuLaw.Time EuLaw.Citizenship.CitizensInitiative

/-! ## Which Annex I applies (Art. 3(1)(b), "at the time of registration") -/

#guard regimeAt ⟨2014, 6, 30⟩ == none
#guard regimeAt ⟨2018, 9, 11⟩ == some .reg211
#guard regimeAt ⟨2019, 12, 31⟩ == some .reg211
#guard regimeAt ⟨2020, 1, 15⟩ == some .reg788
#guard regimeAt ⟨2020, 2, 1⟩ == some .brexit
#guard regimeAt ⟨2024, 7, 15⟩ == some .brexit
#guard regimeAt ⟨2024, 7, 16⟩ == some .term2024
#guard regimeAt ⟨2026, 12, 10⟩ == some .term2024

-- Current Annex I (Delegated Regulation 2024/1082): Germany 96 x 720, Malta 6 x 720.
#guard annexI .term2024 .de == 69120
#guard annexI .term2024 .mt == 4320
#guard annexI .term2024 .be == 22 * 720
-- 211/2011 used 750, not 751: Germany 72 000; 2019/788 as adopted, 72 096.
#guard annexI .reg211 .de == 72000
#guard annexI .reg788 .de == 72096
-- Seven Member States are needed with 28 and with 27.
#guard requiredStates .reg211 == 7
#guard requiredStates .term2024 == 7

/-! ## Validity (Art. 3) -/

/-- A broad campaign: eight large States above the minimum, 5 000 in each other State. -/
def broad : Tally
  | .de => 300000 | .fr => 200000 | .it => 150000 | .es => 100000 | .pl => 80000
  | .nl => 50000 | .be => 40000 | .at => 30000 | _ => 5000

-- 1 045 000 signatories (the UK is ignored), minimum reached in 11 States (the eight, and
-- Cyprus, Luxembourg and Malta at 4 320; Estonia at 5 040 is missed).
#guard total .term2024 broad == 1045000
#guard statesAbove .term2024 broad == 11
#guard valid .term2024 broad

/-- 1.2 million signatories, all German: no quarter of the Member States. -/
def germanOnly : Tally | .de => 1200000 | _ => 0
#guard !valid .term2024 germanOnly

/-- A million from seven States, but only six at the minimum (Belgium 15 000 < 15 840). -/
def sixPlusBelgium : Tally
  | .de => 400000 | .fr => 250000 | .it => 150000 | .es => 100000 | .pl => 50000
  | .nl => 35000 | .be => 15000 | _ => 0
#guard total .term2024 sixPlusBelgium == 1000000
#guard statesAbove .term2024 sixPlusBelgium == 6
#guard !valid .term2024 sixPlusBelgium
-- The same campaign registered on 15 July 2024 (old Annex I: Belgium 14 805) is valid: the day
-- of registration decides.
#guard valid .brexit sixPlusBelgium

/-- A campaign registered in January 2020 counting on the United Kingdom as seventh State. -/
def withUK : Tally
  | .de => 400000 | .fr => 250000 | .it => 150000 | .es => 100000 | .pl => 50000
  | .nl => 25000 | .uk => 60000 | _ => 0
#guard valid .reg788 withUK
#guard !valid .brexit withUK

/-! ## Who may sign (Art. 2(1)) -/

def austrian16 : Signatory := { nationality := .at, age := 16, residence := .fr }
def french16 : Signatory := { nationality := .fr, age := 16, residence := .at }
def finn16 : Signatory := { nationality := .fi, age := 16, residence := .fi }
def greek17 : Signatory := { nationality := .el, age := 17, residence := .el }
def estonian16 : Signatory := { nationality := .ee, age := 16, residence := .be }

#guard maySign .term2024 ⟨2026, 12, 10⟩ austrian16
-- A French 16-year-old living in Austria may not sign: nationality decides.
#guard !maySign .term2024 ⟨2026, 12, 10⟩ french16
-- Finland lowered the age to 16 on 1 July 2025.
#guard !maySign .term2024 ⟨2025, 6, 30⟩ finn16
#guard maySign .term2024 ⟨2025, 7, 1⟩ finn16
#guard maySign .term2024 ⟨2026, 12, 10⟩ greek17
#guard maySign .term2024 ⟨2026, 12, 10⟩ estonian16
-- Signing twice (Art. 9(6)).
#guard !maySign .term2024 ⟨2026, 12, 10⟩ { austrian16 with alreadySigned := true }
-- A British national after Brexit.
#guard !maySign .term2024 ⟨2026, 12, 10⟩ { nationality := .uk, age := 40, residence := .be }

-- Counting by nationality (Art. 3(2)): the Austrian living in France counts for Austria.
#guard tallyOf .term2024 ⟨2026, 12, 10⟩ [austrian16, french16, estonian16] .at == 1
#guard tallyOf .term2024 ⟨2026, 12, 10⟩ [austrian16, french16, estonian16] .fr == 0

/-! ## Group of organisers (Art. 5) -/

def org (s : State) (mep : Bool := false) : Organiser :=
  { nationality := some s, age := 30, residence := s, mep := mep }

def seven : List Organiser := [org .be, org .de, org .fr, org .it, org .pl, org .es, org .fi]

#guard groupValid seven 2
-- An MEP does not count towards the seven (Art. 5(1)).
#guard !groupValid ([org .be, org .de, org .fr, org .it, org .pl, org .es, org .fi true]) 2
#guard groupValid (seven ++ [org .se true]) 2
-- Seven persons, but two live in Germany: only six Member States of residence.
#guard !groupValid [org .be, org .de, { org .fr with residence := .de }, org .it, org .pl,
  org .es, org .fi] 2
-- A 17-year-old Austrian may organise (EP vote at 16); a 17-year-old Swede may not.
#guard groupValid (seven ++ [{ org .at with age := 17 }]) 2
#guard !groupValid (seven ++ [{ org .se with age := 17 }]) 2
-- A non-citizen cannot be a member.
#guard !groupValid (seven ++ [{ nationality := none, age := 40, residence := .be }]) 2

/-! ## Registration (Art. 6) -/

#guard decision { groupOk := true, competence := .within } .maintain == .registered
#guard decision { groupOk := true, competence := .within, valuesOk := false } .maintain
  == .refused
-- Art. 6(4): the organisers amend; the amended text is within the Commission's powers.
#guard decision { groupOk := true, competence := .outside } (.amend .within) == .registered
-- Minority SafePack type: maintained, main objectives within the powers.
#guard decision { groupOk := true, competence := .partlyOutside } .maintain
  == .partiallyRegistered
#guard decision { groupOk := true, competence := .outside } .maintain == .refused
#guard decision { groupOk := true, competence := .partlyOutside } .withdraw == .withdrawn
-- Abusive and partly outside: refused at once, no dialogue.
#guard decision { groupOk := true, competence := .partlyOutside, notAbusive := false }
  (.amend .within) == .refused

/-! ## Time limits -/

-- Request submitted on Thursday 15 January 2026: two months end on Sunday 15 March, so the
-- Commission has until Monday 16 March 2026.
#guard registrationDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 3, 16⟩
-- Registered on 16 March 2026: collection must start by 16 September 2026.
#guard latestStart ⟨2026, 3, 16⟩ == ⟨2026, 9, 16⟩
-- Collection from 1 March 2026 runs at most until 28 February 2027; from 29 February 2024,
-- until 28 February 2025.
#guard collectionLastDay ⟨2026, 3, 1⟩ == ⟨2027, 2, 28⟩
#guard collectionLastDay ⟨2024, 2, 29⟩ == ⟨2025, 2, 28⟩
#guard collectionLastDay ⟨2026, 9, 16⟩ == ⟨2027, 9, 15⟩
#guard collectionLawful ⟨2026, 3, 16⟩ ⟨2026, 9, 16⟩ ⟨2027, 9, 15⟩
#guard !collectionLawful ⟨2026, 3, 16⟩ ⟨2026, 9, 16⟩ ⟨2027, 9, 16⟩
#guard !collectionLawful ⟨2026, 3, 16⟩ ⟨2026, 9, 17⟩ ⟨2027, 3, 1⟩
-- Ten working days' notice before a start on Monday 2 March 2026: Monday 16 February is the
-- latest day; Tuesday 17 February is too late.
#guard noticeInTime [] ⟨2026, 2, 16⟩ ⟨2026, 3, 2⟩
#guard !noticeInTime [] ⟨2026, 2, 17⟩ ⟨2026, 3, 2⟩
-- Art. 11(7): individual online collection systems.
#guard individualSystemAllowed ⟨2022, 12, 31⟩
#guard !individualSystemAllowed ⟨2023, 1, 2⟩
-- Collection ended 15 September 2027: final figures, submission to the authorities and paper
-- upload.
#guard finalNumberDeadline [] ⟨2027, 9, 15⟩ == ⟨2027, 12, 15⟩
#guard paperUploadDeadline [] ⟨2027, 9, 15⟩ == ⟨2027, 11, 15⟩
#guard submissionToAuthoritiesDeadline [] ⟨2027, 9, 15⟩ == ⟨2027, 12, 15⟩
#guard closedByCommission false true
#guard closedByCommission true false
#guard !closedByCommission true true
-- Statements received by 10 December 2027: verification by 10 March 2028.
#guard verificationDeadline [] ⟨2027, 12, 10⟩ == ⟨2028, 3, 10⟩
-- Submitted on Wednesday 30 September 2026: meeting by 30 October, hearing by 30 December.
#guard meetingDeadline [] ⟨2026, 9, 30⟩ == ⟨2026, 10, 30⟩
#guard hearingDeadline [] ⟨2026, 9, 30⟩ == ⟨2026, 12, 30⟩
-- Published on 2 October 2026: communication by Friday 2 April 2027 (Good Friday is not an EU
-- holiday in this test), and after the hearing.
#guard communicationDeadline [] ⟨2026, 10, 2⟩ == ⟨2027, 4, 2⟩
#guard communicationDeadline [⟨2027, 4, 2⟩, ⟨2027, 4, 5⟩] ⟨2026, 10, 2⟩ == ⟨2027, 4, 6⟩
#guard communicationInTime [] ⟨2026, 10, 2⟩ ⟨2026, 12, 15⟩ ⟨2027, 3, 31⟩
#guard !communicationInTime [] ⟨2026, 10, 2⟩ ⟨2027, 4, 1⟩ ⟨2027, 3, 31⟩
-- Art. 17(1).
#guard !mustDisclose 500
#guard mustDisclose 501
-- Art. 19(5): collection started 1 March 2025, submitted 30 September 2026: destroy by
-- 30 October 2026 (earlier than 1 December 2026, 21 months after the start).
#guard Date.ofDays (destructionDeadline ⟨2025, 3, 1⟩ (some ⟨2026, 9, 30⟩)) == ⟨2026, 10, 30⟩
#guard Date.ofDays (destructionDeadline ⟨2025, 3, 1⟩ none) == ⟨2026, 12, 1⟩
-- Art. 19(9).
#guard !removalAllowed ⟨2024, 12, 11⟩ ⟨2026, 12, 10⟩
#guard removalAllowed ⟨2024, 12, 10⟩ ⟨2026, 12, 10⟩

/-! ## Regulation 211/2011 (transitional) -/

#guard reg211Applies ⟨2019, 12, 31⟩
#guard !reg211Applies ⟨2020, 1, 1⟩
-- Registered on the last possible day, with the full COVID-19 extension: 31 December 2021.
#guard reg211CollectionCap ⟨2019, 12, 31⟩ true == ⟨2021, 12, 31⟩
#guard reg211CollectionCap ⟨2018, 9, 11⟩ false == ⟨2019, 9, 11⟩
-- An initiative registered under 211/2011 but submitted in 2020 gets the six months of
-- Art. 15(2) of 2019/788.
#guard replyMonths ⟨2019, 10, 2⟩ == 3
#guard replyMonths ⟨2020, 10, 2⟩ == 6

/-! ## Theorems applied -/

example : valid .term2024 (annexI .term2024) = false := not_valid_at_minimums _
example : valid .brexit broad = true := valid_term2024_brexit broad (by decide)
example (t : Tally) (h : valid .term2024 t = true) :
    valid .term2024 (fun s => t s + 1) = true :=
  valid_mono _ (fun s => Nat.le_succ (t s)) h

end EuLaw.Citizenship.CitizensInitiativeTests
