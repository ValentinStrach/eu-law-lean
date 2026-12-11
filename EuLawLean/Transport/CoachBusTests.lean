import EuLawLean.Transport.CoachBus

/-!
# Regulation (EC) No 1073/2009: concrete cases

Carriers, routes and dates are invented illustrations. Times in minutes.
-/

namespace EuLaw.Transport.CoachBusTests

open EuLaw.Time EuLaw.Transport.CoachBus
open EuLaw.Institutions (MemberState)

/-! ## Art. 31, Art. 27 and Art. 30: dates and repeals -/

#guard entryIntoForce == ⟨2009, 12, 4⟩
#guard applies false ⟨2011, 12, 3⟩ == false
#guard applies false ⟨2011, 12, 4⟩
#guard applies true ⟨2010, 6, 4⟩
#guard applies true ⟨2010, 6, 3⟩ == false
#guard penaltiesNotificationDue == ⟨2011, 12, 4⟩
#guard repealed.length == 2

/-! ## Art. 1 and Art. 2(1): scope and international carriage -/

-- Art. 1(1): a 49-seat coach registered in Poland, operator established there.
def polishCoach : Carriage :=
  { carrierEstablished := true, vehicleRegisteredThere := true, personsInclDriver := 50,
    international := true }
#guard polishCoach.inScope
-- Art. 1(1): a nine-seat minibus (driver included) is out of scope.
def minibus : Carriage := { polishCoach with personsInclDriver := 9 }
#guard minibus.inScope == false
-- Art. 1(1): a ten-seat minibus is in scope.
def tenSeater : Carriage := { polishCoach with personsInclDriver := 10 }
#guard tenSeater.inScope

-- Art. 2(1)(a): Warsaw to Berlin.
def warsawBerlin : Journey := { departure := .member .poland, arrival := .member .germany }
#guard warsawBerlin.isInternational
-- Art. 2(1)(b): Vienna round trip with passengers picked up in Bratislava.
def viennaRound : Journey :=
  { departure := .member .austria, arrival := .member .austria, pickUpOrSetDownElsewhere := true }
#guard viennaRound.isInternational
-- A purely domestic run Lyon to Paris is not international carriage.
def lyonParis : Journey := { departure := .member .france, arrival := .member .france }
#guard lyonParis.isInternational == false
-- Art. 2(1)(c): Vilnius to a third country.
def vilniusOut : Journey := { departure := .member .lithuania, arrival := .third 1 }
#guard vilniusOut.isInternational
-- Art. 2(1)(d): between third countries, with and without transit through a Member State.
def thirdTransit : Journey := { departure := .third 1, arrival := .third 2, transitThroughMemberState := true }
def thirdNoTransit : Journey := { departure := .third 1, arrival := .third 2 }
#guard thirdTransit.isInternational
#guard thirdNoTransit.isInternational == false
-- Art. 1(2): the part in the State of picking up is covered only once the agreement exists.
#guard appliesToSegment .loadingOrUnloading false == false
#guard appliesToSegment .transit false

/-! ## Art. 2(2) to (5): types of service -/

-- Art. 2(2): an hourly Munich to Salzburg line open to all.
def lineFacts : ServiceFacts :=
  { specifiedIntervals := true, specifiedRoutes := true, predeterminedStops := true,
    specifiedCategoriesOnly := false, groupsOnInitiative := false }
#guard classify lineFacts == some .regular
-- Art. 2(3), Art. 5(2)(a): a factory shuttle for workers across the Franco-German border.
def shuttleFacts : ServiceFacts := { lineFacts with specifiedCategoriesOnly := true }
#guard classify shuttleFacts == some .specialRegular
-- Art. 2(4): a school trip from Ghent to Amsterdam booked by the school.
def tripFacts : ServiceFacts :=
  { specifiedIntervals := false, specifiedRoutes := false, predeterminedStops := false,
    specifiedCategoriesOnly := false, groupsOnInitiative := true }
#guard classify tripFacts == some .occasional
-- Assumption 2: neither pattern nor group.
def oddFacts : ServiceFacts := { tripFacts with groupsOnInitiative := false }
#guard classify oddFacts == none
-- Art. 2(5): a choir association carrying its members in its own coach, driven by a member.
def choir : OwnAccount := { nonCommercial := true, ancillary := true, ownVehicles := true, ownDrivers := true }
#guard choir.qualifies
#guard ({ choir with ancillary := false } : OwnAccount).qualifies == false

/-! ## Arts. 3, 4 and 21: Community licence -/

def admitted : RoadOperators.Requirements :=
  { establishment := true, goodRepute := true, financialStanding := true, professionalCompetence := true }
def operatorPL : HireCarrier := { authorisedAtHome := true, admission := admitted, driverVehicleStandards := true }
#guard licenceIssued operatorPL
#guard licenceWithdrawn operatorPL false == false
-- Art. 21(1)(b): inaccurate information.
#guard licenceWithdrawn operatorPL true
-- Art. 3(1)(b): loss of good repute under Regulation 1071/2009.
def lostRepute : HireCarrier := { operatorPL with admission := { admitted with goodRepute := false } }
#guard licenceIssued lostRepute == false
#guard licenceWithdrawn lostRepute false
-- Art. 3(2): own-account carrier.
#guard ownAccountCarrierOk true true
-- Art. 4(4): up to 10 years.
#guard licencePeriodOk 10
#guard licencePeriodOk 11 == false
-- Art. 4(2): 14 coaches, 14 certified true copies.
#guard certifiedCopies 14 == 14
-- Annex I.
#guard securityFeaturesOk [.microprint, .doubleNumbering, .guilloche]
#guard securityFeaturesOk [.tactile] == false

/-! ## Art. 5: access to the market -/

def line : Service := { type := .regular }
def lineToThird : Service := { type := .regular, thirdCountryNoAgreement := true }
def shuttleContract : Service := { type := .specialRegular, contract := true }
def shuttleNoContract : Service := { type := .specialRegular }
def schoolTrip : Service := { type := .occasional }
def parallelTrips : Service := { type := .occasional, parallelOrTemporary := true }
def choirTrip : Service := { type := .occasional, ownAccount := true }
#guard regime line == .chapterIII
#guard regime lineToThird == .bilateral
#guard regime shuttleContract == .free
#guard regime shuttleNoContract == .chapterIII
#guard regime schoolTrip == .free
#guard regime parallelTrips == .chapterIII
#guard regime choirTrip == .certificate
-- Art. 5(4): empty journeys.
#guard emptyJourneyFree schoolTrip
#guard emptyJourneyFree line == false
-- C-245/15: an own-account regular service open to all is not well formed.
#guard ({ type := .regular, ownAccount := true } : Service).wellFormed == false
#guard choirTrip.wellFormed
-- C-245/15, ruling: employer shuttle of 35 km, and of 60 km.
#guard art3aDerogation561 .specialRegular 35
#guard art3aDerogation561 .specialRegular 60 == false
#guard art3aDerogation561 .occasional 35 == false

/-! ## Art. 12 and Art. 19(1): control documents -/

#guard controlDocument line == .authorisation
#guard controlDocument shuttleContract == .contract
#guard controlDocument schoolTrip == .journeyForm
#guard controlDocument parallelTrips == .authorisation
#guard controlDocument choirTrip == .certificate

def form : JourneyForm := { serviceType := true, mainItinerary := true, carriers := ["Coach PL"] }
#guard form.art12Complete
#guard form.art17Complete == false
def cabotageForm : JourneyForm := { form with departureArrival := true, dates := true }
#guard cabotageForm.art17Complete
def noCarrier : JourneyForm := { form with carriers := [] }
#guard noCarrier.art12Complete == false

/-! ## Art. 6: authorisations -/

#guard authorisationPeriodOk 5
#guard authorisationPeriodOk 6 == false
#guard authorisationExpiry ⟨2026, 3, 1⟩ 5 == ⟨2031, 3, 1⟩
#guard authorisationComplete [.route, .stopsAndTimetable, .validity, .serviceType]
#guard authorisationComplete [.route, .validity] == false
#guard ({ authorisationCopy := true, contractCopy := true, licenceCopy := false } : AdditionalVehicleDocs).ok == false

/-! ## Art. 8: authorising procedure -/

-- Application submitted on Monday 2 March 2026: decision due within 4 months.
#guard decisionDeadline [] ⟨2026, 3, 2⟩ == ⟨2026, 7, 2⟩
-- Request for agreement received Wednesday 15 April 2026: reply due 15 June 2026.
#guard replyDeadline [] ⟨2026, 4, 15⟩ == ⟨2026, 6, 15⟩
-- Counterexample: a request received late (3 June 2026) has a reply deadline (3 August 2026)
-- after the decision deadline of the application (2 July 2026): the two periods are not ordered.
#guard replyDeadline [] ⟨2026, 6, 3⟩ == ⟨2026, 8, 3⟩
#guard decide ((decisionDeadline [] ⟨2026, 3, 2⟩) < replyDeadline [] ⟨2026, 6, 3⟩)
-- A refusal received in time blocks; a late refusal does not.
def inTimeNo : Reply := { receivedOn := ⟨2026, 6, 1⟩, agrees := false }
def lateNo : Reply := { receivedOn := ⟨2026, 6, 20⟩, agrees := false }
#guard position [] .pickUpOrSetDown ⟨2026, 4, 15⟩ (some inTimeNo) == false
#guard position [] .pickUpOrSetDown ⟨2026, 4, 15⟩ (some lateNo)
#guard position [] .transitOnly ⟨2026, 4, 15⟩ (some inTimeNo)
-- Outcomes.
#guard outcome {} false [true, true] == .grant
#guard outcome {} false [true, false] == .referable
#guard outcome { seriousEffectOnPSC := true } false [true, true] == .refuse
#guard outcome { lowerPrices := true, linkAlreadyOperated := true } false [true] == .grant
#guard outcome { renewalConditionsBreached := true } true [true] == .refuse
-- Art. 8(4), second subparagraph: notice given on 1 September 2026.
#guard suspensionEarliest [] ⟨2026, 9, 1⟩ == ⟨2027, 3, 1⟩
#guard suspensionAllowed true true false == false
-- Art. 8(7), (8): referral and Commission decision.
#guard referralDeadline [] ⟨2026, 7, 10⟩ == ⟨2026, 9, 10⟩
#guard commissionDecisionDeadline [] ⟨2026, 9, 10⟩ == ⟨2027, 1, 11⟩
#guard commissionDecisionEffect ⟨2027, 1, 11⟩ == ⟨2027, 2, 10⟩

/-! ## Arts. 9 to 11 -/

#guard alterationProcedure true false false == .fullArt8
#guard alterationProcedure false true false == .informOnly
#guard alterationProcedure false false true == .authorisingAlone
#guard alterationProcedure false false false == .fullArt8
-- Art. 10: authorisation valid until 31 December 2027, notice received 2 March 2026.
#guard lapseDate [] ⟨2027, 12, 31⟩ (some ⟨2026, 3, 2⟩) false == ⟨2026, 6, 2⟩
#guard lapseDate [] ⟨2027, 12, 31⟩ (some ⟨2026, 3, 2⟩) true == ⟨2026, 4, 2⟩
#guard lapseDate [] ⟨2027, 12, 31⟩ none false == ⟨2027, 12, 31⟩
-- Notice received after the validity would end otherwise: the validity end prevails.
#guard lapseDate [] ⟨2026, 4, 30⟩ (some ⟨2026, 3, 2⟩) false == ⟨2026, 4, 30⟩
#guard usersInformedInTime ⟨2026, 5, 2⟩ ⟨2026, 6, 2⟩
#guard usersInformedInTime ⟨2026, 5, 10⟩ ⟨2026, 6, 2⟩ == false
#guard userInfo.length == 5
#guard continuityDue true true == false

/-! ## Art. 13: local excursions -/

def excursion : LocalExcursion :=
  { withinInternationalOccasional := true, otherMemberState := true,
    sameNonResidentPassengers := true, sameCarrierOrGroupVehicle := true }
#guard excursion.ok
#guard ({ excursion with sameNonResidentPassengers := false } : LocalExcursion).ok == false

/-! ## Arts. 14 to 17: cabotage -/

-- Art. 15(b): a Polish carrier's sightseeing tour in Denmark.
def tourDK : CabotageOp := { type := .occasional }
#guard cabotageAuthorised tourDK
-- Art. 14: without a Community licence.
#guard cabotageAuthorised { tourDK with communityLicence := false } == false
-- Art. 15(a): special regular cabotage with and without a contract.
#guard cabotageAuthorised { type := .specialRegular, contract := true }
#guard cabotageAuthorised { type := .specialRegular } == false
-- Art. 15(c): Prague to Munich line serving Nuremberg to Munich passengers.
def legDE : CabotageOp := { type := .regular, inCourseOfInternational := true }
#guard cabotageAuthorised legDE
#guard cabotageAuthorised { legDE with urbanOrConurbation := true } == false
#guard cabotageAuthorised { legDE with inCourseOfInternational := false } == false
#guard cabotageAuthorised { legDE with principalPurpose := true } == false
-- C-482/23: under the Danish practice, operations on days 3 to 9 fit, days 3 and 10 do not.
#guard withinNationalLimit (some danishPracticeDays) [3, 5, 9]
#guard withinNationalLimit (some danishPracticeDays) [3, 10] == false
#guard withinNationalLimit none [1, 15, 30]
-- Art. 16.
#guard (hostMatters .occasional).length == 5
#guard (hostMatters .regular).length == 10
#guard cabotageWeightLimit 18000 19500 == 18000
-- Art. 17.
#guard cabotageDocument tourDK == some .journeyForm
#guard cabotageDocument { type := .specialRegular, contract := true } == some .contract
#guard monthlyStatementNeeded { type := .specialRegular, contract := true }

/-! ## Arts. 18 to 24 -/

#guard ticketRequired .regular
#guard ticketRequired .occasional == false
#guard ({ points := true, validity := true, fare := true } : Ticket).ok
#guard inspectionPowers.length == 4
#guard authorisationWithdrawn false
#guard establishmentPenaltyAllowed true false .warning == false
#guard establishmentPenaltyAllowed true false (.withdrawLicence true)
#guard establishmentPenaltyAllowed false true (.withdrawCopies false) == false
-- Final decision on Friday 6 November 2026: communication by Friday 18 December 2026.
#guard communicationDeadline [] ⟨2026, 11, 6⟩ == ⟨2026, 12, 18⟩
#guard hostPenaltyAllowed true true .temporaryCabotageBan
#guard hostPenaltyAllowed true false .warning
#guard hostPenaltyAllowed false true .warning == false
-- Art. 24: temporary withdrawal until 30 June 2026, permanent withdrawal on 1 March 2026.
#guard registerRetentionEnd ⟨2026, 1, 15⟩ (.temporary ⟨2026, 6, 30⟩) == ⟨2028, 6, 30⟩
#guard registerRetentionEnd ⟨2026, 3, 1⟩ .permanent == ⟨2028, 3, 1⟩

/-! ## Art. 28 -/

#guard licenceReportDue 2027 == ⟨2027, 1, 31⟩
#guard licenceReportReference 2027 == ⟨2026, 12, 31⟩
#guard reportingIntervalYears == 2

/-! ## Art. 29: the 12-day derogation -/

-- A 10-day coach tour from Vienna through Italy, 2026, with a digital tachograph and two drivers.
def tourIT : TwelveDayCase :=
  { date := ⟨2026, 5, 10⟩, singleOccasionalInternational := true, minutesAbroad := 8 * 1440,
    postponedPeriods := 10, after := .twoRegular, annexIBTachograph := true, nightDriving := true,
    multiManned := true, drivingPeriodMinutes := 270 }
#guard tourIT.ok
-- 13 periods exceed the derogation.
#guard ({ tourIT with postponedPeriods := 13 } : TwelveDayCase).ok == false
-- Night driving single-manned: driving periods of at most 3 hours.
def soloNight : TwelveDayCase := { tourIT with multiManned := false, drivingPeriodMinutes := 180 }
#guard soloNight.ok
def soloNightLong : TwelveDayCase := { tourIT with multiManned := false, drivingPeriodMinutes := 200 }
#guard soloNightLong.ok == false
-- Point (b)(ii): reduced rest of 30 hours compensated in time; of 20 hours, not allowed.
#guard ({ tourIT with after := .regularAndReduced 1800 true } : TwelveDayCase).ok
#guard ({ tourIT with after := .regularAndReduced 1200 true } : TwelveDayCase).ok == false
#guard ({ tourIT with after := .regularAndReduced 1800 false } : TwelveDayCase).ok == false
-- Point (a): less than 24 hours abroad.
#guard ({ tourIT with minutesAbroad := 1000 } : TwelveDayCase).ok == false
-- Art. 31: before 4 June 2010 the derogation did not apply.
#guard ({ tourIT with date := ⟨2010, 5, 1⟩ } : TwelveDayCase).ok == false
-- Assumption 8: on 1 January 2014 the technical conditions did not yet apply.
#guard ({ tourIT with date := ⟨2014, 1, 1⟩, annexIBTachograph := false } : TwelveDayCase).ok
#guard ({ tourIT with date := ⟨2014, 1, 2⟩, annexIBTachograph := false } : TwelveDayCase).ok == false

end EuLaw.Transport.CoachBusTests
