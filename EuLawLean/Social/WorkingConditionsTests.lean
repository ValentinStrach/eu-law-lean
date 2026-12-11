import EuLawLean.Social.WorkingConditions

/-!
# Tests: Directive (EU) 2019/1152 (transparent and predictable working conditions)

Invented cases: a café barista on a zero-hours contract, a private tutor working a few hours a
week, an agency warehouse worker, an IT consultant posted to another Member State, a long-serving
bookkeeper hired in 2018, a shop assistant asking for a permanent post, a delivery rider, a
seafarer and a household worker. Member State options are set explicitly where a case uses them;
they describe no particular Member State.
-/

namespace EuLaw.Social.WorkingConditionsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.WorkingConditions

/-! ## Dates (Arts. 21 to 25) -/

#guard entryIntoForce == ⟨2019, 7, 31⟩
#guard transpositionDeadline == ⟨2022, 8, 1⟩
#guard reviewDeadline == ⟨2027, 8, 1⟩

/-! ## Scope (Art. 1) -/

/-- A private tutor: two hours a week, predetermined and actual. -/
def tutor : Worker :=
  { firstWorkingDay := ⟨2025, 9, 1⟩, predeterminedMinutesPerFourWeeks := 480,
    actualWeeklyMinutes := [120, 120, 120, 120, 120, 120] }

/- Art. 1(3): excluded only where the Member State uses the option. -/
#guard tutor.lowHours
#guard !applies { lowHoursExclusion := true } tutor .information
#guard applies {} tutor .information

/- Exactly three hours a week on average (720 minutes in four weeks) is still "three hours or
   less"; one more minute is not. -/
#guard ({ tutor with
          predeterminedMinutesPerFourWeeks := 720,
          actualWeeklyMinutes := [180, 180, 180, 180] } : Worker).lowHours
#guard !({ tutor with actualWeeklyMinutes := [180, 180, 180, 181] } : Worker).lowHours

/- A week of exam preparation at 15 hours: the threshold is crossed for good (recital 11). -/
#guard !({ tutor with actualWeeklyMinutes := [120, 900, 120, 120, 120, 120, 120] } : Worker).lowHours

/- Art. 1(3), second sentence: two hours a week with each of two companies of the same group
   make four hours a week. -/
#guard addWeekly [120, 120, 120, 120] [120, 120, 120, 120] == [240, 240, 240, 240]
#guard !({ tutor with actualWeeklyMinutes := addWeekly [120, 120, 120, 120] [120, 120, 120, 120] }
          : Worker).lowHours

/- Art. 1(4): a zero-hours worker who has worked one hour in a month is never excluded. -/
#guard !({ tutor with
          guaranteedPaidWork := false, predeterminedMinutesPerFourWeeks := 0,
          actualWeeklyMinutes := [60, 0, 0, 0] } : Worker).lowHours

/- Art. 1(6): a police officer under a Member State exclusion keeps Chapter II (information) but
   not Chapter III. -/
def officer : Worker := { firstWorkingDay := ⟨2025, 9, 1⟩, category := .publicService }
#guard applies { publicServiceExclusion := true } officer .information
#guard !applies { publicServiceExclusion := true } officer .probation
#guard applies {} officer .probation

/- Art. 1(8): a seafarer has no Arts. 7, 9, 10 or 12, but keeps Art. 8 and Art. 13. -/
def seafarer : Worker := { firstWorkingDay := ⟨2025, 9, 1⟩, category := .seafarer }
#guard !applies {} seafarer .parallelEmployment
#guard !applies {} seafarer .transition
#guard applies {} seafarer .probation
#guard applies {} seafarer .training
#guard !seafarer.requires .socialSecurity

/-! ## Information (Arts. 4 and 5) -/

/-- A café barista on a zero-hours contract, first working day Monday 3 March 2025, two-month
    probation, collective agreement for the hospitality sector. -/
def barista : Worker :=
  { firstWorkingDay := ⟨2025, 3, 3⟩, guaranteedPaidWork := false,
    predeterminedMinutesPerFourWeeks := 0, pattern := .unpredictable,
    probation := some { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 5, 2⟩ },
    collectiveAgreements := true, noticeMinutes := 1440 }

/-- All points of Art. 4(2) delivered on one day, on paper. -/
def allOn (d : Date) : List Delivery := Item.all.map fun i => { item := i, date := d }

/- Art. 5(1): the seventh calendar day is Sunday 9 March; one month runs to 3 April. -/
#guard Date.ofDays (deadline {} barista .remuneration) == ⟨2025, 3, 9⟩
#guard Date.ofDays (deadline {} barista .paidLeave) == ⟨2025, 4, 3⟩
#guard Date.ofDays (deadline {} barista .collectiveAgreements) == ⟨2025, 4, 3⟩

/- Everything on 9 March complies; everything on 10 March is a day late for the early points. -/
#guard infoCompliant {} barista (allOn ⟨2025, 3, 9⟩)
#guard !infoCompliant {} barista (allOn ⟨2025, 3, 10⟩)

/- The early points by the seventh day and the rest at the end of the month. -/
def staggered : List Delivery :=
  (Item.all.filter Item.early).map (fun i => { item := i, date := ⟨2025, 3, 7⟩ }) ++
    (Item.all.filter (! ·.early)).map (fun i => { item := i, date := ⟨2025, 4, 3⟩ })
#guard infoCompliant {} barista staggered

/- "Where not previously provided": a contract signed a fortnight before the start counts. -/
#guard infoCompliant {} barista (allOn ⟨2025, 2, 17⟩)

/- Art. 3: an e-mail without proof of transmission does not count; one with proof does. -/
#guard !infoCompliant {} barista
  ((allOn ⟨2025, 3, 5⟩).map fun d => { d with form := .electronic true true false })
#guard infoCompliant {} barista
  ((allOn ⟨2025, 3, 5⟩).map fun d => { d with form := .electronic true true true })

/- Art. 4(3): paid leave by reference to the collective agreement is allowed; the place of work
   is not. -/
#guard infoCompliant {} barista
  ((allOn ⟨2025, 3, 5⟩).map fun d =>
    if d.item == .paidLeave then { d with byReference := true } else d)
#guard !infoCompliant {} barista
  ((allOn ⟨2025, 3, 5⟩).map fun d =>
    if d.item == .place then { d with byReference := true } else d)

/- A missing point: the barista never receives the termination procedure. -/
#guard !infoCompliant {} barista ((allOn ⟨2025, 3, 5⟩).filter (·.item != .termination))

/- The month-end rule: from 31 January the month ends on 28 February (Reg 1182/71,
   Art. 3(2)(c)). -/
#guard Date.ofDays (oneMonthDeadline ⟨2025, 1, 31⟩) == ⟨2025, 2, 28⟩

/- An agency warehouse worker whose user undertaking becomes known on 20 May 2025, after the
   month that ended on 5 May. -/
def agencyWorker : Worker :=
  { firstWorkingDay := ⟨2025, 4, 5⟩, agencyWorker := true,
    userUndertakingKnown := some ⟨2025, 5, 20⟩ }
#guard Date.ofDays (deadline {} agencyWorker .userUndertakings) == ⟨2025, 5, 20⟩
#guard Date.ofDays (deadline {} agencyWorker .training) == ⟨2025, 5, 5⟩

/-! ## Workers sent abroad (Art. 7) -/

/-- An IT consultant, first working day 6 January 2025, posted for three months from
    20 January 2025. -/
def consultant : Worker :=
  { firstWorkingDay := ⟨2025, 1, 6⟩,
    abroad := some { departure := ⟨2025, 1, 20⟩, workPeriodDays := [90], posted := true } }

/- Art. 7(1): the one-month points move forward to the day of departure. -/
#guard Date.ofDays (deadline {} consultant .paidLeave) == ⟨2025, 1, 20⟩
#guard Date.ofDays (deadline {} consultant .remuneration) == ⟨2025, 1, 12⟩

/-- The posted-worker points given on 17 January 2025, the host remuneration by reference. -/
def postingDocs : List AbroadDelivery :=
  [{ item := .countriesAndDuration, date := ⟨2025, 1, 17⟩ },
   { item := .currency, date := ⟨2025, 1, 17⟩ },
   { item := .repatriation, date := ⟨2025, 1, 17⟩ },
   { item := .hostRemuneration, date := ⟨2025, 1, 17⟩, byReference := true },
   { item := .hostWebsite, date := ⟨2025, 1, 17⟩ }]
#guard abroadCompliant {} consultant postingDocs

/- Without the link to the host State's website (Art. 7(2)(c)) the employer does not comply. -/
#guard !abroadCompliant {} consultant (postingDocs.filter (·.item != .hostWebsite))

/- Art. 7(4): a two-week trip is outside Art. 7 unless the Member State provides otherwise. -/
def shortTrip : Worker :=
  { consultant with
    abroad := some { departure := ⟨2025, 1, 20⟩, workPeriodDays := [14], posted := true } }
#guard !abroadApplies {} shortTrip
#guard abroadApplies { shortPeriodsAbroadCovered := true } shortTrip
#guard abroadCompliant {} shortTrip []

/- Exactly four weeks (28 days) is still "four consecutive weeks or less". -/
#guard !abroadApplies {} { shortTrip with
  abroad := some { departure := ⟨2025, 1, 20⟩, workPeriodDays := [28, 28] } }

/-! ## Changes (Art. 6) and existing relationships (Art. 22) -/

/- A new shift pattern from 1 July 2025, notified that day or a day late. -/
#guard changeCompliant {} barista { takesEffect := ⟨2025, 7, 1⟩, notified := some (⟨2025, 7, 1⟩, .paper) }
#guard !changeCompliant {} barista { takesEffect := ⟨2025, 7, 1⟩, notified := some (⟨2025, 7, 2⟩, .paper) }
/- Art. 6(2): a rise in the statutory minimum wage cited in the documents needs no document. -/
#guard changeCompliant {} barista { takesEffect := ⟨2025, 7, 1⟩, merelyReflectsCitedRules := true }

/-- A bookkeeper employed since 2018. -/
def bookkeeper : Worker := { firstWorkingDay := ⟨2018, 4, 9⟩ }

/- Art. 22: no request, no documents; the probation rules still apply. -/
#guard bookkeeper.existing
#guard !documentsDue {} bookkeeper
#guard infoCompliant {} bookkeeper []
#guard applies {} bookkeeper .probation

/- After a request on 10 October 2022 the periods run from the request. -/
def bookkeeperAsks : Worker := { bookkeeper with documentsRequested := some ⟨2022, 10, 10⟩ }
#guard documentsDue {} bookkeeperAsks
#guard Date.ofDays (deadline {} bookkeeperAsks .parties) == ⟨2022, 10, 16⟩
#guard Date.ofDays (deadline {} bookkeeperAsks .paidLeave) == ⟨2022, 11, 10⟩
#guard !infoCompliant {} bookkeeperAsks []

/- A worker whose first working day is 1 August 2022 is not "already employed". -/
#guard !({ firstWorkingDay := ⟨2022, 8, 1⟩ } : Worker).existing

/-! ## Probation (Art. 8) -/

/-- An employee hired on 3 March 2025. -/
def clerk : Worker := { firstWorkingDay := ⟨2025, 3, 3⟩ }

/- Six months run to 2 September 2025. -/
#guard probationCompliant {} clerk { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 9, 2⟩ }
#guard !probationCompliant {} clerk { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 9, 3⟩ }

/- From 31 August, six months end on 27 February (the month-end rule). -/
#guard Date.ofDays (sixMonthsLastDay ⟨2025, 8, 31⟩) == ⟨2026, 2, 27⟩

/- Art. 8(3): a nine-month probation for a managing director, justified, in a Member State using
   the option; the same without the option fails. -/
def director : Probation := { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 12, 2⟩, justifiedLonger := true }
#guard probationCompliant { longerProbation := true } clerk director
#guard !probationCompliant {} clerk director

/- Art. 8(3): three weeks of sick leave extend the probation by 21 days, where provided. -/
def sickLeave : Probation := { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 9, 23⟩, absenceDays := 21 }
#guard probationCompliant { absenceExtension := true } clerk sickLeave
#guard !probationCompliant { absenceExtension := true } clerk { sickLeave with lastDay := ⟨2025, 9, 24⟩ }

/- Art. 8(2): renewal of a fixed-term contract for the same tasks with a new one-month
   probation. -/
#guard !probationCompliant {} { clerk with fixedTerm := true }
  { start := ⟨2025, 3, 3⟩, lastDay := ⟨2025, 4, 2⟩, renewalSameFunction := true }

/- Art. 14: a sectoral agreement allowed by the Member State displaces Art. 8. -/
#guard probationCompliant { collectiveDerogation := true } { clerk with art14Agreement := true } director

/- Art. 1(6): a police officer's twelve-month probation is outside the Directive where the
   Member State uses the option. -/
#guard probationCompliant { publicServiceExclusion := true } officer
  { start := ⟨2025, 9, 1⟩, lastDay := ⟨2026, 8, 31⟩ }

/-! ## Parallel employment (Art. 9) -/

/- A supermarket forbids a weekend job elsewhere. -/
#guard !parallelCompliant {} clerk { prohibits := true }
/- A hospital limits a nurse's second job for working-time safety, within national
   conditions. -/
#guard parallelCompliant { incompatibilityConditions := true } clerk
  { prohibits := true, ground := some .healthAndSafety, meetsNationalConditions := true }
/- The same restriction where the Member State has laid down no conditions. -/
#guard !parallelCompliant {} clerk
  { prohibits := true, ground := some .healthAndSafety, meetsNationalConditions := true }

/-! ## Minimum predictability (Art. 10) -/

/-- A delivery rider with 24 hours' notice and a 12-hour cancellation deadline. -/
def rider : Worker :=
  { barista with noticeMinutes := 1440, cancellationDeadlineMinutes := some 720 }

/-- Informed Monday 7 April 2025 at 10:00 for Tuesday 8 April at 09:00. -/
def lateCall : Assignment :=
  { informed := ⟨⟨2025, 4, 7⟩, 600⟩, start := ⟨⟨2025, 4, 8⟩, 540⟩, withinReferenceHours := true }
#guard mayRefuse {} rider lateCall
/- Informed on Monday at 09:00: exactly 24 hours, the rider may be required to work; at 09:01,
   one minute short. -/
#guard !mayRefuse {} rider { lateCall with informed := ⟨⟨2025, 4, 7⟩, 540⟩ }
#guard mayRefuse {} rider { lateCall with informed := ⟨⟨2025, 4, 7⟩, 541⟩ }
/- Outside the reference hours, refusal is always possible. -/
#guard mayRefuse {} rider { lateCall with informed := ⟨⟨2025, 4, 1⟩, 540⟩, withinReferenceHours := false }
/- A worker with a predictable pattern cannot rely on Art. 10. -/
#guard !mayRefuse {} clerk lateCall

/- Art. 10(3): cancelled at 07:00 on the day, two hours before: compensation due where the
   Member State allows cancellation without compensation; cancelled the day before at 20:00,
   13 hours before, no compensation. -/
def agreed : Assignment :=
  { informed := ⟨⟨2025, 4, 6⟩, 540⟩, start := ⟨⟨2025, 4, 8⟩, 540⟩, withinReferenceHours := true }
#guard compensationDue { cancellationWithoutCompensation := true } rider
  { agreed with cancelled := some ⟨⟨2025, 4, 8⟩, 420⟩ }
#guard !compensationDue { cancellationWithoutCompensation := true } rider
  { agreed with cancelled := some ⟨⟨2025, 4, 7⟩, 1200⟩ }

/-! ## On-demand contracts (Art. 11) -/

#guard ({ allowsOnDemand := true, presumption := true, commissionInformed := true }
          : OnDemandRegime).compliant
#guard !({ allowsOnDemand := true, commissionInformed := true } : OnDemandRegime).compliant
#guard ({ allowsOnDemand := false } : OnDemandRegime).compliant
/- Art. 11(b): 10, 15, 12 and 13 hours in four weeks give a presumed 12.5 hours a week. -/
#guard presumedWeeklyMinutes [600, 900, 720, 780] == 750

/-! ## Transition to another form of employment (Art. 12) -/

/-- A shop assistant on a fixed-term contract since 6 January 2025, no probation. -/
def shopAssistant : Worker := { firstWorkingDay := ⟨2025, 1, 6⟩, fixedTerm := true }

def askJuly7 : Request := { date := ⟨2025, 7, 7⟩, serviceStart := ⟨2025, 1, 6⟩ }

/- Six months of service are complete at the end of 5 July: a request on 6 July qualifies, one
   on 5 July does not. -/
#guard eligible {} shopAssistant { askJuly7 with date := ⟨2025, 7, 6⟩ }
#guard !eligible {} shopAssistant { askJuly7 with date := ⟨2025, 7, 5⟩ }

/- Reply within one month (7 August), or three months for a small employer where provided. -/
#guard Date.ofDays (replyDeadline {} .large askJuly7) == ⟨2025, 8, 7⟩
#guard Date.ofDays (replyDeadline { smallEmployerReplyMonths := 3 } .small askJuly7) == ⟨2025, 10, 7⟩
#guard Date.ofDays (replyDeadline { smallEmployerReplyMonths := 3 } .large askJuly7) == ⟨2025, 8, 7⟩
#guard replyCompliant {} shopAssistant askJuly7 (some { date := ⟨2025, 8, 7⟩ })
#guard !replyCompliant {} shopAssistant askJuly7 (some { date := ⟨2025, 8, 8⟩ })
#guard !replyCompliant {} shopAssistant askJuly7 (some { date := ⟨2025, 7, 20⟩, reasoned := false })
#guard !replyCompliant {} shopAssistant askJuly7 none

/- Art. 12(2): an oral reply to a repeated request, for a micro enterprise where provided. -/
def microShop : Worker := { shopAssistant with employer := .micro }
#guard replyCompliant { oralReplyToRepeatRequest := true } microShop
  { askJuly7 with repeatWithSameJustification := true } (some { date := ⟨2025, 7, 20⟩, written := false })
#guard !replyCompliant {} microShop
  { askJuly7 with repeatWithSameJustification := true } (some { date := ⟨2025, 7, 20⟩, written := false })

/- Art. 1(7): a household worker, where the Member State uses the option. -/
def nanny : Worker := { shopAssistant with category := .household }
#guard !eligible { householdExclusion := true } nanny askJuly7
#guard eligible {} nanny askJuly7

/- The options used here are valid; a four-month option and a Member State offering no
   mechanism are not. -/
#guard ({ smallEmployerReplyMonths := 3 } : Options).valid
#guard !({ smallEmployerReplyMonths := 4 } : Options).valid
#guard !({ presumptions := false, complaintRoute := false } : Options).valid

/-! ## Mandatory training (Art. 13) -/

/- A forklift licence required by national law, its fee deducted from pay. -/
#guard !trainingCompliant {} clerk { requiredByLaw := true, costToWorkerCents := 25000 }
#guard trainingCompliant {} clerk { requiredByLaw := true }
/- Training outside working hours where it could have been held during them. -/
#guard !trainingCompliant {} clerk { requiredByLaw := true, duringWorkingHours := false }
/- An optional language course the worker chose to take is not covered. -/
#guard trainingCompliant {} clerk { requiredByLaw := false, costToWorkerCents := 30000 }

/-! ## Presumptions, complaints, dismissal (Arts. 15 to 18) -/

#guard remedies {} clerk true false == [.favourablePresumption, .complaint]
#guard remedies {} clerk false false == []
/- Art. 15(2): no mechanism until the employer has been notified and failed to act. -/
#guard remedies { notificationFirst := true } clerk true false == []
#guard remedies { notificationFirst := true } clerk true true == [.favourablePresumption, .complaint]
/- Art. 1(7): a household worker keeps the complaint route. -/
#guard remedies { householdExclusion := true } nanny true false == [.complaint]

#guard redressAvailable {} clerk true
#guard !adverseTreatmentLawful {} clerk true
#guard !measureLawful {} clerk .preparation true
#guard measureLawful {} clerk .dismissal false
#guard !groundsCompliant true false
#guard burdenOnEmployer {} clerk .adversarial true
#guard burdenOnEmployer {} clerk .inquisitorial true
#guard !burdenOnEmployer { inquisitorialExempt := true } clerk .inquisitorial true
#guard !burdenOnEmployer {} clerk .criminal true
#guard burdenOnEmployer { criminalShift := true } clerk .criminal true
#guard !burdenOnEmployer {} clerk .adversarial false

end EuLaw.Social.WorkingConditionsTests
