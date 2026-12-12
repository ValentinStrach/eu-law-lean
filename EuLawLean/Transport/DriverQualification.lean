import EuLawLean.Transport.DrivingLicences

/-!
# Professional qualification of road drivers

[Directive (EU) 2022/2561](https://eur-lex.europa.eu/eli/dir/2022/2561/oj/eng),
OJ L 330, 23.12.2022, p. 46, codifying Directive 2003/59/EC. The original applies on
12 December 2026. CELLAR also supplies 02022L2561-20291126. Article 27 of
[Directive (EU) 2025/2205](https://eur-lex.europa.eu/eli/dir/2025/2205/oj/eng)
adds a conditional age-17 goods route and replaces the passenger rules. Its Art. 29(1)
makes these amendments applicable on 26 November 2029. Art. 29(3) separately dates the
implementation of accompanied driving under Art. 17 of that instrument to 26 November 2028.
From then on, a potential accompanied-driving case requires a separate licence assessment. The age evaluator
below ends at the change of law. The article cache uses the applicable original (1 to 16).

The model tests EU qualification requirements. Licences and valid national decisions,
recognised equivalence, approved providers, training content and actual use of the vehicle
are facts. Dates are valid civil dates. Annex I syllabus-by-objective checks, training
centre approval proceedings, card layout and the enforcement network remain outside scope.
-/

namespace EuLaw.Transport.DriverQualification

open EuLaw.Time
open EuLaw.Transport.DrivingLicences (Category)

/-- Art. 15: twentieth day after publication on 23 December 2022. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2022, 12, 23⟩ (some .twentiethDay)

/-- Art. 5, as amended by Arts. 27 and 29 of Directive 2025/2205: first day of amended ages. -/
def revisedAgesFrom : Date := EuLaw.Transport.DrivingLicences.repealDate

/-- Art. 5 and Art. 17(2)-(3), Art. 29(3) of Directive 2025/2205: from 26 November 2028
    participating States can issue the special accompanied C1, C1E or C licence at 17.
    This separate scheme precedes the amendment to this Directive by a year. -/
def separateAccompaniedCase (day : Date) (age : Nat) (c : Category) : Bool :=
  decide ((⟨2028, 11, 26⟩ : Date) ≤ day) && age == 17 && (c == .C1 || c == .C1E || c == .C)

/-- Art. 1(a)-(b), Art. 9: a third-country national must be employed or used by an EU
    undertaking. The establishment State and the State(s) issuing work permits are facts. -/
inductive Driver where
  | euNational
  | thirdCountry (euEstablishment : Option Nat) (workPermitStates : List Nat)
  deriving Repr

/-- Art. 1: the Union transport and public road tests are additional conditions. -/
def Driver.inScope : Driver → Bool
  | .euNational => true
  | .thirdCountry establishment _ => establishment.isSome

/-- Art. 1 and Annex III: use the licence categories of Directive 2006/126/EC;
    a recognised equivalent is entered under the category to which it corresponds. -/
inductive Sector where | goods | passengers deriving DecidableEq, Repr

/-- Art. 1: category required for the vehicle, independently of the driver's actual licence. -/
def sector : Category → Option Sector
  | .C1 | .C1E | .C | .CE => some .goods
  | .D1 | .D1E | .D | .DE => some .passengers
  | _ => none

/-- Art. 2(1)(d),(h), (3), recital 10: indicative strictly-below-30% test for the rolling
    month's working time. Equality produces no presumption; principal activity remains a finding. -/
def belowUsualDrivingShare (drivingMinutes workingMinutes : Nat) : Bool :=
  decide (0 < workingMinutes ∧ 100 * drivingMinutes < 30 * workingMinutes)

/-- Art. 2(1)-(3): qualifications of the use, not the identity of the owner alone.
    Distances and the maximum authorised speed are exact metres and metres per hour. -/
structure Journey where
  category : Category
  unionPublicRoad : Bool
  maxAuthorisedMetresPerHour : Nat
  principalDriving : Bool := true
  assignedPublicServiceTask : Bool := false
  qualifyingRoadTestOrNewUncommissioned : Bool := false
  emptyMaintenanceTransferByPersonnelNearBase : Bool := false
  emergencyRescueOrNonCommercialHumanitarian : Bool := false
  nonCommercialInstructionOrExamination : Bool := false
  additionalWorkBasedTrainingWithQualifiedCompanion : Bool := false
  nonCommercialCarriage : Bool := false
  carriesItemsDriverUsesAtWork : Bool := false
  ruralOwnBusinessSupply : Bool := false
  offersTransportServices : Bool := false
  stateFindsOccasionalAndSafe : Bool := false
  ownGoodsQualifyingPrimaryUndertakingAndVehicle : Bool := false
  distanceFromBaseMetres : Nat := 0
  deriving Repr

/-- Art. 2(1)-(3): status of the identified operation. Public service use must be by or
    under control of a listed service in performance of its tasks. The maintenance transfer
    is to/from a centre in the vicinity of the nearest base used by the operator. Additional
    workplace driving instruction requires a candidate and the accompanying instructor or CPC
    holder for this category. For (3), the qualifying undertaking uses or hires without a
    driver the vehicle for carriage of goods in its own business. The national distance is a
    fact, including whether the condition is satisfied when a national limit is unavailable. -/
def Journey.exempt (j : Journey) (withinNationalFarmDistance : Bool) : Bool :=
  decide (j.maxAuthorisedMetresPerHour ≤ 45000) || j.assignedPublicServiceTask ||
  j.qualifyingRoadTestOrNewUncommissioned ||
  ((j.category == .D || j.category == .D1) && j.emptyMaintenanceTransferByPersonnelNearBase &&
    !j.principalDriving) || j.emergencyRescueOrNonCommercialHumanitarian ||
  j.nonCommercialInstructionOrExamination || j.additionalWorkBasedTrainingWithQualifiedCompanion ||
  j.nonCommercialCarriage || (j.carriesItemsDriverUsesAtWork && !j.principalDriving) ||
  (j.ruralOwnBusinessSupply && !j.offersTransportServices && j.stateFindsOccasionalAndSafe) ||
  (j.ownGoodsQualifyingPrimaryUndertakingAndVehicle && !j.principalDriving && withinNationalFarmDistance)

/-- Art. 1 and Art. 2: over the national distance by even one metre loses the Art. 2(3)
    exemption. An unknown national maximum leaves the decision open only when it matters. -/
def qualificationRequired (d : Driver) (j : Journey) (nationalFarmDistanceMetres : Option Nat) : Option Bool :=
  if !d.inScope || !j.unionPublicRoad || (sector j.category).isNone || j.exempt false then some false
  else if j.exempt true then nationalFarmDistanceMetres.map (fun cap => decide (cap < j.distanceFromBaseMetres))
  else some true

/-- Art. 4: acquired rights use inclusive licence issue dates and excuse the initial
    qualification only. [Case C-447/15, Muladi](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62015CJ0447), allows compatible additional
    national periodic training for holders of acquired rights. -/
def acquiredInitialRight (heldCategory : Category) (issued : Date) (assignment : Category) : Bool :=
  decide issued.Valid && match sector heldCategory, sector assignment with
  | some .goods, some .goods => decide (issued ≤ (⟨2009, 9, 9⟩ : Date))
  | some .passengers, some .passengers => decide (issued ≤ (⟨2008, 9, 9⟩ : Date))
  | _, _ => false

/-- Art. 3(1)-(2), Art. 6: a full qualification follows either of the two ordinary routes. -/
inductive Qualification where | full | accelerated deriving DecidableEq, Repr

/-- Art. 5(3)(a): each domestic reduction needs an actual national authorisation effective
    on the journey. No national option reduces the ordinary cross-border threshold. -/
structure PassengerOptions where
  shortServiceOrD1At18 : Bool := false
  unrestrictedAt20 : Bool := false
  emptyAt18 : Bool := false
  deriving Repr

/-- Art. 5(2)-(4): the Union minima and authorised domestic reductions. Route distance is
    the length of the regular passenger service this trip operates; a depot transfer has no
    such route even if the driver will subsequently operate a regular service. For C1 and D1,
    a full CPC also suffices under the same-sector rule in (4). Empty running only qualifies
    for the dedicated reduction when the State has authorised it. -/
def minimumAge (c : Category) (q : Qualification) (regularRouteMetres : Option Nat)
    (withoutPassengers domestic : Bool) (options : PassengerOptions) : Option Nat :=
  match c with
  | .C1 | .C1E => some 18
  | .C | .CE => some (if q == .full then 18 else 21)
  | .D1 | .D1E => some (if q == .full && domestic && options.shortServiceOrD1At18 then 18 else 21)
  | .D | .DE =>
    let short := regularRouteMetres.any (fun m => decide (m ≤ 50000))
    if q == .accelerated then some (if short then 21 else 23)
    else if domestic && ((short && options.shortServiceOrD1At18) || (withoutPassengers && options.emptyAt18))
      then some 18
    else if domestic && options.unrestrictedAt20 then some 20 else some 21
  | _ => none

/-- Art. 5(2)-(5): authorisation on the CPC/age limb up to the change of law. Potential age-17 accompanied cases from November 2028 return none. A CPC within
    the same group transfers between its categories; crossing groups requires the additional
    sector-specific qualification. Holding a licence and current periodic training are separate. -/
def qualifiesForAssignment (day : Date) (age : Nat) (cpcCategory assignment : Category)
    (q : Qualification) (regularRouteMetres : Option Nat) (empty domestic : Bool)
    (options : PassengerOptions) : Option Bool :=
  if day.Valid ∧ entryIntoForce ≤ day ∧ day < revisedAgesFrom ∧ !separateAccompaniedCase day age assignment then
    (minimumAge assignment q regularRouteMetres empty domestic options).map
      (fun a => sector cpcCategory == sector assignment && decide (a ≤ age))
  else none

/-- Art. 3(1)(a): extraordinary national training before the CPC, on that State's
    territory, for at most three years during a national course lasting at least six months.
    The actual grant and attendance on the assessment day are inputs. Start is the first
    authorised day; the three-year anniversary is the first day outside this maximum. -/
def vocationalDriving (inState authorised attending : Bool) (courseMonths : Nat)
    (start asOf : Date) : Bool :=
  inState && authorised && attending &&
    decide (start.Valid ∧ asOf.Valid ∧ 6 ≤ courseMonths ∧ start ≤ asOf ∧ asOf < start.addMonths 36)

/-- Art. 3, Art. 5(5), Art. 6 and Annex I sections 2.1, 3: minima for the course route, in
    minutes. A change of sector only waives common subjects. Approved and accurately logged
    teaching and instructor-accompanied driving are inputs. -/
def courseMinimum (q : Qualification) (changeOfSector : Bool) : Nat × Nat :=
  match q, changeOfSector with
  | .full, false => (16800, 1200)
  | .full, true => (4200, 300)
  | .accelerated, false => (8400, 600)
  | .accelerated, true => (2100, 150)

/-- Art. 6 and Annex I sections 2.1, 3: overall and individual-driving duration. For a full
    first-sector course up to eight of the twenty driving hours may be credited on special
    terrain or a top-class simulator; four of ten for accelerated. The short change-of-sector
    rules do not specify a separate simulator allocation. On that route supply the driving
    minutes already accepted as qualifying by the competent authority. -/
def courseHoursSufficient (q : Qualification) (changeOfSector : Bool)
    (totalMinutes individualRoadOrAcceptedMinutes simulatorMinutes : Nat) : Bool :=
  let (total, driving) := courseMinimum q changeOfSector
  let credited := if changeOfSector then individualRoadOrAcceptedMinutes else
    individualRoadOrAcceptedMinutes + min simulatorMinutes (if q == .full then 480 else 240)
  decide (total ≤ totalMinutes ∧ driving ≤ credited ∧ individualRoadOrAcceptedMinutes + simulatorMinutes ≤ totalMinutes)

/-- Art. 6(1)(b), Annex I section 2.2: tests-only option, including the complete practical
    test for a change of sector. The optional special terrain/simulator component offsets at
    most 30 of the 90 driving minutes and never replaces the separate 30-minute practical test. -/
def testsOnlyDurations (theory road practical optionalSpecial : Nat) : Bool :=
  decide (240 ≤ theory ∧ 90 ≤ road + min optionalSpecial 30 ∧ 30 ≤ practical)

/-- Art. 3(1)-(2), Art. 5(1),(5), Art. 6 and Annex I sections 2 and 3. The authority
    chooses one ordinary system and may additionally provide the accelerated course.
    The initial qualification is accessible before obtaining the corresponding licence. -/
inductive InitialRoute where | course | testsOnly | acceleratedCourse deriving DecidableEq, Repr

/-- Art. 6 and Annex I sections 2-3: evidence of the ordinary test-only or course-and-test
    route. The syllabus finding covers the required objectives (specific parts on a change
    of sector). Course tests check them through written or oral questions. The test-only
    finding includes a question component and case studies and the applicable practical tasks.
    The tests are overseen by the authority or its designated entity. -/
structure InitialAssessment where
  route : InitialRoute
  changingSector : Bool
  approvedCentre : Bool
  requiredSubjectsAssessed : Bool
  passedSupervisedTests : Bool
  totalCourseMinutes : Nat := 0
  individualRoadOrAcceptedMinutes : Nat := 0
  optionalSpecialMinutes : Nat := 0
  theoryTestMinutes : Nat := 0
  drivingTestMinutes : Nat := 0
  otherPracticalMinutes : Nat := 0
  deriving Repr

/-- Art. 3(1)-(3), Art. 6: CPC awarded on the selected national route. Cases where the
    Member State grants subject-specific credit for a Regulation 1071/2009 certificate
    require a separate assessment; this uncredited route covers ordinary candidates. -/
def InitialAssessment.award (a : InitialAssessment) (stateUsesOrdinaryCourse offersAccelerated : Bool) :
    Option Qualification := do
  guard (a.requiredSubjectsAssessed && a.passedSupervisedTests)
  match a.route with
  | .testsOnly =>
    guard (!stateUsesOrdinaryCourse && testsOnlyDurations a.theoryTestMinutes a.drivingTestMinutes
      a.otherPracticalMinutes a.optionalSpecialMinutes)
    return .full
  | .course | .acceleratedCourse =>
    let q := if a.route == .course then Qualification.full else .accelerated
    guard ((if q == .full then stateUsesOrdinaryCourse else offersAccelerated) && a.approvedCentre &&
      courseHoursSufficient q a.changingSector a.totalCourseMinutes a.individualRoadOrAcceptedMinutes
        a.optionalSpecialMinutes)
    return q

/-- Art. 7, Art. 8(1), Annex I section 4: an ordinary CPC training period or credit for
    specific training required under other Union legislation. The last category identifies
    training under Directive 2008/68/EC. -/
inductive PeriodKind where | ordinary | otherUnion | dangerousGoods deriving DecidableEq, Repr

/-- Art. 7, Art. 8(1), Annex I section 4: one ordinary period or one external course.
    Use the same ID for the same training across employers and certificates. For external
    training, first/last date the entire course, minutes is the CPC credit actually granted,
    and electronicMinutes is its credited e-learning component. Completion, national
    recognition and the qualifying subject are findings, not inferred from hours attended.
    The input records attended/completed training by default. -/
structure TrainingPeriod where
  id : Nat
  kind : PeriodKind := .ordinary
  first : Date
  last : Date
  minutes : Nat
  electronicMinutes : Nat := 0
  roadSafetySubject : Bool := false
  approvedDeliveryOrCredit : Bool := true
  completed : Bool := true
  deriving Repr

/-- Art. 7 and Annex I section 4: an ordinary period of at least seven hours may be split
    over two consecutive days. External recognition is assessed here in whole seven-hour
    periods. The external course may have taken longer than two days under its own rules.
    Only completed training under Directive 2008/68/EC can be presented for double credit;
    national permission and the sole-external-training condition are checked by periodicCourse. -/
def TrainingPeriod.admissible (p : TrainingPeriod) : Bool :=
  p.approvedDeliveryOrCredit && p.completed &&
    decide (p.first.Valid ∧ p.last.Valid ∧ p.first ≤ p.last ∧ p.electronicMinutes ≤ p.minutes) &&
    match p.kind with
    | .ordinary => decide (420 ≤ p.minutes ∧ p.last ≤ p.first.addDays 1)
    | .otherUnion => p.minutes == 420
    | .dangerousGoods => p.minutes == 420 || p.minutes == 840

/-- Art. 7, Art. 8(1), Annex I section 4, final paragraph: one completed external course can
    count as a seven-hour period. If the Member State grants the special credit, a single
    completed dangerous-goods course may instead count as two periods. It must be the only
    external course taken into account. Two records cannot be used to count one course twice.
    Ordinary periods and other completed training that is not credited do not bar this option.
    Supply only training counted, with distinct identities and non-overlapping attendance;
    the twelve-hour e-learning ceiling and road-safety content apply across the programme. -/
def periodicCourse (periods : List TrainingPeriod) (courseContentMeetsArticle7
    stateAllowsDoubleDangerous : Bool) : Bool :=
  let external := periods.filter (fun p => p.kind != .ordinary)
  let externalCreditMet := match external with
    | [] => true
    | [course] => course.minutes == 420 || (stateAllowsDoubleDangerous &&
        course.kind == .dangerousGoods && course.minutes == 840)
    | _ => false
  courseContentMeetsArticle7 && decide (periods.map (·.id)).Nodup &&
    periods.all TrainingPeriod.admissible && periods.any (·.roadSafetySubject) &&
    decide (2100 ≤ (periods.map (·.minutes)).sum ∧ (periods.map (·.electronicMinutes)).sum ≤ 720) &&
    externalCreditMet

/-- Art. 7, Annex I section 4: even the exceptional double-credit decision cannot make
    duplicate attendance or duplicate claims for one external course count twice. -/
theorem duplicate_training_refused (periods : List TrainingPeriod) (content doubleCredit : Bool)
    (duplicate : ¬ (periods.map (·.id)).Nodup) : periodicCourse periods content doubleCredit = false := by
  simp [periodicCourse, duplicate]

/-- Art. 8(2): first periodic training normally within five years of the initial CPC.
    A national adjustment may fix a non-integer number of years, including alignment with
    a licence expiry. These are nominal calendar dates; separately applicable time-limit
    computation or an earlier actual licence or CPC expiry is not a prolongation of the card. -/
def firstPeriodicBy (issued : Date) (nationalAdjustedDate : Option Date) : Option Date :=
  if !decide issued.Valid then none
  else match nationalAdjustedDate with
    | none => some (issued.addMonths 60)
    | some d => if d.Valid ∧ issued.addMonths 36 ≤ d ∧ d ≤ issued.addMonths 84 then some d else none

/-- Art. 8(3): once first periodic training is completed (including under 2003/59/EC),
    repeat every five years and before the existing certificate stops being valid.
    `validThrough` is the actual last valid day, inclusive; `finished` is the later
    course's completion date. Dates are compared at calendar-day precision. -/
def subsequentCourseTimely (previous finished validThrough : Date) : Bool :=
  decide (previous.Valid ∧ finished.Valid ∧ validThrough.Valid ∧ previous < finished ∧
    finished ≤ previous.addMonths 60 ∧ finished ≤ validThrough)

/-- Art. 8(4): before resuming the occupation, a former driver covered by (4) and behind
    on the applicable periodic obligations must undergo a course. An acquired initial right
    and a previously issued CPC are alternative grounds for the resumption rule. -/
def needsCourseBeforeReturn (ceased initialOrPeriodicCPC acquiredRight periodicUpToDate : Bool) : Bool :=
  ceased && (initialOrPeriodicCPC || acquiredRight) && !periodicUpToDate

/-- Art. 8(5): one completed periodic course serves any other listed goods or passenger
    category, including across sectors. It does not award an initial CPC in the other sector. -/
def periodicTransfers (completedFor assignment : Category) : Bool :=
  (sector completedFor).isSome && (sector assignment).isSome

/-- Art. 9: use resolved EU State identifiers compatible with DrivingLicences.normalResidence.
    Initial training for a third-country driver may be in the establishment State or a
    work-permit State. An EU national uses normal residence, irrespective of workplace. -/
def initialTrainingPlace (driver : Driver) (normalResidence : Option Nat) (place : Nat) : Bool :=
  match driver with
  | .euNational => normalResidence == some place
  | .thirdCountry (some establishment) permits => place == establishment || permits.contains place
  | .thirdCountry none _ => false

/-- Art. 9: periodic training may be taken in the State of normal residence or a State
    where the person works. These need not be the State of initial qualification. -/
def periodicTrainingPlace (driver : Driver) (normalResidence : Option Nat) (worksIn : List Nat)
    (place : Nat) : Bool :=
  driver.inScope && (normalResidence == some place || worksIn.contains place)

/-- Art. 10(1): evidence of code 95 for the corresponding categories. If the CPC State
    cannot mark the licence, a qualification card becomes mandatory. Validity of the licence
    must be checked for the category concerned before issuing the mutually recognised card. -/
inductive Code95 where | markLicence | issueCard | checkLicenceFirst | requirementsOutstanding
  deriving DecidableEq, Repr

/-- Art. 10(1): a State may elect the card even when it could mark the licence. The
    qualification finding includes the applicable age and periodic requirements. -/
def code95Route (qualificationEstablished canMarkLicence choosesCard validCategoryLicenceChecked : Bool) : Code95 :=
  if !qualificationEstablished then .requirementsOutstanding
  else if canMarkLicence && !choosesCard then .markLicence
  else if validCategoryLicenceChecked then .issueCard else .checkLicenceFirst

/-- Art. 10(2)-(3): the EU road-haulage driver attestation can prove qualification for a
    third-country driver carrying goods. A training-compliance attestation under Art. 5 of
    Regulation 1072/2009 issued before 23 May 2020 remains proof without code 95 until its
    expiry. The last valid day is inclusive. Code and legacy purpose are alternative evidence. -/
def attestationProves (driver : Driver) (assignment : Category) (issued validThrough asOf : Date)
    (code95 attestsTrainingUnderPreviousRules : Bool) : Bool :=
  match driver with
  | .thirdCountry (some _) _ =>
    sector assignment == some .goods && decide (issued.Valid ∧ validThrough.Valid ∧ asOf.Valid ∧
      issued ≤ asOf ∧ asOf ≤ validThrough) &&
      (code95 || (attestsTrainingUnderPreviousRules && decide (issued < (⟨2020, 5, 23⟩ : Date))))
  | _ => false

/-- Art. 5(3)(a)-(b): territorial reductions can never lower the accelerated age for D
    on a regular 50,001-metre service, even with national authorisation. -/
theorem acceleratedBeyond50km (domestic empty : Bool) (options : PassengerOptions) (metres : Nat)
    (longer : 50000 < metres) :
    minimumAge .D .accelerated (some metres) empty domestic options = some 23 := by
  simp [minimumAge, Nat.not_le.mpr longer]

/-- Art. 8(2): any expressly adjusted first deadline accepted by the model is within
    the statutory three-to-seven-year range. -/
theorem adjustmentWithinBounds (issued adjusted : Date)
    (h : firstPeriodicBy issued (some adjusted) = some adjusted) :
    issued.addMonths 36 ≤ adjusted ∧ adjusted ≤ issued.addMonths 84 := by
  by_cases bounds : issued.addMonths 36 ≤ adjusted ∧ adjusted ≤ issued.addMonths 84
  · exact bounds
  · by_cases validIssue : issued.Valid <;> simp [firstPeriodicBy, validIssue, bounds] at h

/-- Art. 8(4): no periodic waiver on return solely by virtue of the acquired initial right. -/
theorem acquiredReturnNeedsPeriodic : needsCourseBeforeReturn true false true false = true := rfl

/-- Art. 5(5), Art. 8(5): a goods-to-passenger switch carries periodic training across
    without transferring the initial goods CPC as a passenger qualification. -/
theorem sectorSwitch (day : Date) (age : Nat) (q : Qualification) (regular : Option Nat)
    (empty domestic : Bool) (o : PassengerOptions) :
    periodicTransfers .CE .D = true ∧ qualifiesForAssignment day age .CE .D q regular empty domestic o != some true := by
  constructor
  · rfl
  · unfold qualifiesForAssignment
    split
    · cases q <;> simp [minimumAge, sector]
    · decide

end EuLaw.Transport.DriverQualification
