import EuLawLean.Institutions.CivilServiceTribunal

/-!
# Tests: transfer of staff cases to the General Court (Regulation 2016/1192)

Two fixtures reuse facts recorded in judgments of the Court of Justice, as illustrations only:
Case F-132/12, brought before the Civil Service Tribunal on 7 November 2012 and transferred on
2 September 2016 as T-502/16 (C-54/20, paragraphs on the procedure); Case F-37/16, brought on
22 July 2016 and transferred as T-607/16, decided by the General Court on 13 July 2017 (C-558/17).
Other cases, dates and chambers are invented.
-/

namespace EuLaw.Institutions.CivilServiceTribunal.Tests

open EuLaw.Time EuLaw.Institutions.CivilServiceTribunal

/-! ## Art. 5: dates -/

#guard published.toDays < inForce.toDays
#guard inForce = ⟨2016, 8, 1⟩
#guard OfficialJournal.firstDayOfNthMonthFollowing published 1 = inForce
#guard lastTribunalDay.toDays + 1 = applies.toDays
#guard applies.weekday == .thursday

/-! ## Art. 50a(1): forum by filing date -/

#guard forumWhenBrought ⟨2016, 8, 31⟩ == .civilServiceTribunal
#guard forumWhenBrought ⟨2016, 9, 1⟩ == .generalCourt
#guard forumWhenBrought ⟨2012, 11, 7⟩ == .civilServiceTribunal
#guard forumWhenBrought ⟨2026, 12, 11⟩ == .generalCourt
#guard withinArt50a ⟨.bodyOfficeOrAgency, false, true⟩
#guard withinArt50a ⟨.institution, true, false⟩
#guard !withinArt50a ⟨.institution, false, false⟩
#guard maySeekSettlement .applicationFiled

/-! ## Arts. 1 and 2: repeals and the Statute -/

#guard !repealedOn .decision2004_752 lastTribunalDay
#guard repealedOn .decision2004_752 applies
#guard repealedOn .reg979_2012 applies
#guard annexIInStatute lastTribunalDay
#guard !annexIInStatute applies
#guard art50aInStatute applies
#guard specialisedCourts lastTribunalDay == [.civilServiceTribunal]
#guard specialisedCourts applies == []
#guard art62cSatisfied true

/-! ## Art. 3: pending cases -/

/-- Art. 3: F-132/12, brought 7 November 2012, pending on 31 August 2016 (T-502/16). -/
def f132 : StaffCase := ⟨⟨2012, 11, 7⟩, none⟩
/-- Art. 3: F-37/16, brought 22 July 2016, decided by the General Court on 13 July 2017 (T-607/16). -/
def f37 : StaffCase := ⟨⟨2016, 7, 22⟩, some ⟨2017, 7, 13⟩⟩
/-- Art. 3: a case decided by the Tribunal on 31 August 2016: not pending that day, not transferred. -/
def closedLastDay : StaffCase := ⟨⟨2015, 3, 2⟩, some ⟨2016, 8, 31⟩⟩
/-- Art. 50a(1): an action brought before the General Court on 5 September 2016. -/
def newCase : StaffCase := ⟨⟨2016, 9, 5⟩, none⟩

#guard transferred f132
#guard courtDealing f132 ⟨2016, 8, 31⟩ == some .civilServiceTribunal
#guard courtDealing f132 ⟨2016, 9, 2⟩ == some .generalCourt
#guard transferred f37
#guard courtDealing f37 ⟨2016, 8, 1⟩ == some .civilServiceTribunal
#guard courtDealing f37 ⟨2017, 7, 12⟩ == some .generalCourt
#guard courtDealing f37 ⟨2017, 7, 13⟩ == none
#guard !transferred closedLastDay
#guard courtDealing closedLastDay ⟨2016, 8, 30⟩ == some .civilServiceTribunal
#guard courtDealing closedLastDay applies == none
#guard !transferred newCase
#guard courtDealing newCase ⟨2016, 9, 4⟩ == none
#guard courtDealing newCase ⟨2016, 9, 5⟩ == some .generalCourt

/-! ## Art. 3: the state of a transferred case -/

/-- Art. 3: a case whose oral part was closed before the transfer. -/
def afterHearing : ProcState := ⟨.oralClosed, ["application", "defence", "reply", "hearing"], false⟩
/-- Art. 3: a case still in the written part. -/
def inWriting : ProcState := ⟨.written, ["application"], false⟩

#guard (transfer afterHearing).phase == .oralOpen
#guard (transfer afterHearing).reopened
#guard (transfer afterHearing).steps == afterHearing.steps
#guard transfer inWriting == inWriting

/-! ## Art. 4: appeals -/

/-- Art. 4: appeal brought 20 June 2016, still pending on 31 August 2016. -/
def pendingAppeal : TribunalAppeal := ⟨⟨2016, 4, 14⟩, ⟨2016, 6, 20⟩, some ⟨2017, 2, 1⟩⟩
/-- Art. 4: appeal brought 10 October 2016 against a decision of 29 July 2016. -/
def laterAppeal : TribunalAppeal := ⟨⟨2016, 7, 29⟩, ⟨2016, 10, 10⟩, none⟩
/-- Art. 4: appeal decided before 31 August 2016: Annex I applied as such, Art. 4 not needed. -/
def oldAppeal : TribunalAppeal := ⟨⟨2015, 1, 12⟩, ⟨2015, 3, 1⟩, some ⟨2016, 2, 3⟩⟩

#guard pendingAppeal.wellFormed && laterAppeal.wellFormed && oldAppeal.wellFormed
#guard !(TribunalAppeal.mk ⟨2016, 9, 2⟩ ⟨2016, 9, 20⟩ none).wellFormed
#guard art4Applies pendingAppeal
#guard art4Applies laterAppeal
#guard !art4Applies oldAppeal
#guard annexIGoverns oldAppeal ⟨2015, 6, 1⟩
#guard annexIGoverns laterAppeal ⟨2016, 11, 1⟩
#guard annexIGoverns pendingAppeal ⟨2016, 12, 1⟩

#guard afterSettingAside false 3 == .setAsideReferred 3
#guard afterSettingAside true 3 == .setAsideJudgment
#guard referralValid 1 false (.setAsideReferred 3)
#guard !referralValid 1 false (.setAsideReferred 1)
#guard !referralValid 1 true (.setAsideReferred 3)
#guard !referralValid 1 false .setAsideJudgment
#guard referralValid 1 true .setAsideJudgment
#guard referralCourt (.setAsideReferred 3) == some .generalCourt

/-! ## Link with Art. 91 of the Staff Regulations -/

-- Decision notified 15 January 2016, complaint lodged 1 March 2016, express rejection notified
-- 15 June 2016; the three-month appeal period runs to 15 September 2016.
/-- Art. 90(2) of the Staff Regulations: notification of the decision. -/
def trig : StaffRegulations.ComplaintTrigger := .notification ⟨2016, 1, 15⟩
/-- Art. 91(3) of the Staff Regulations: express rejection of the complaint. -/
def rej : StaffRegulations.ComplaintOutcome := .express ⟨2016, 6, 15⟩

#guard staffActionForum [] trig ⟨2016, 3, 1⟩ rej ⟨2016, 8, 30⟩ false == some .civilServiceTribunal
#guard staffActionForum [] trig ⟨2016, 3, 1⟩ rej ⟨2016, 9, 5⟩ false == some .generalCourt
#guard staffActionForum [] trig ⟨2016, 3, 1⟩ rej ⟨2016, 10, 20⟩ false == none

end EuLaw.Institutions.CivilServiceTribunal.Tests
