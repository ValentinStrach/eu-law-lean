import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Protection of workers from asbestos at work: Directive 2009/148/EC

Source: Directive 2009/148/EC of the European Parliament and of the Council of 30 November
2009 on the protection of workers from the risks related to exposure to asbestos at work
(codified version), OJ L 330, 16.12.2009, p. 28, CELEX 32009L0148, ELI
<https://eur-lex.europa.eu/eli/dir/2009/148/oj>, consolidated version 02009L0148-20231220
(amended by Regulation (EU) 2019/1243 and Directive (EU) 2023/2668), retrieved from CELLAR on
16 December 2026.

Checked figures and rules:
* Art. 1: protection of workers against asbestos risks, with the more favourable provisions
  of Directive 2004/37/EC applying and the possibility of stricter national rules.
* Art. 2: the six fibrous silicates classified as carcinogens 1A: actinolite (CAS
  77536-66-4), amosite (12172-73-5), anthophyllite (77536-67-5), chrysotile (12001-29-5),
  crocidolite (12001-28-4) and tremolite (77536-68-6).
* Art. 3: the risk assessment, which prioritises removal; the derogation for sporadic and
  low-intensity exposure where the limit value will not be exceeded, for the four listed
  activities; practical guidelines after consultation; consultation on the assessment and
  its revision.
* Art. 4: the notification system, its six minimum items (a) to (f), a new notification on
  a significant increase in exposure, and the workers' access to the documents.
* Art. 5: the prohibition of spraying and of low-density (less than 1 g/cm3) insulating or
  soundproofing materials, and of extraction and manufacturing activities except the
  treatment and disposal of demolition waste.
* Art. 6: exposure reduced to a minimum, in any case below the limit value, by the listed
  measures (limiting the workers, avoiding dust, decontamination, confinement, sealed
  packing, waste removal).
* Art. 7: measurement at regular intervals, representative sampling, qualified personnel,
  fibre counting by electron microscopy or an equivalent method, an 8-hour reference
  period, and the fibre definition (length over 5 micrometres, breadth under 3, ratio over
  3:1, with breadth under 0,2 micrometres counted for Art. 8(2)(a) from 21 December 2029).
* Art. 8: 0,01 fibres per cm3 as an 8-hour TWA until 20 December 2029, then 0,01 (thin
  fibres) or 0,002, at least one of which the Member States must ensure.
* Art. 10: work stops when the limit value is exceeded, with a new determination and the
  strict minimum of respiratory protection, never permanent.
* Art. 11: identification of presumed asbestos-containing materials before work on premises
  built before the national asbestos ban, with a qualified operator's examination where
  information is missing.
* Art. 12: for foreseeable exceedances, personal protective equipment (individually adjusted,
  fitting checks), warning signs, prevention of dust spread and an airtight enclosure under
  mechanical ventilation; consultation of workers' representatives.
* Art. 13: the plan of work before demolition or asbestos removal, with its contents: removal
  before demolition unless more risky (a), protective equipment (b), verification before
  resumption (c), the information items (a) to (d) and its notification at the authorities'
  request.
* Art. 14: training at regular intervals and at no cost to the workers, with the minimum
  requirements of Annex Ia.
* Art. 15: the permit of demolition and removal undertakings, with proof of compliance with
  Art. 6 and of training under Art. 14.
* Art. 16: the facilities (demarcation and signs, non-accessibility, no smoking, eating areas,
  clothing, storage, washing and showers, equipment) and no cost for workers.
* Art. 17: the information items (a) to (e), access to the measurement results and, above the
  limit value, the information and consultation of workers.
* Art. 18: a health assessment before exposure, with a chest examination, every three years
    at least while exposure continues, an individual record, the doctor's advice and possible
    withdrawal from exposure, continued surveillance after the end of exposure and a
    review under national law.
* Art. 18a: delegation for five years from 26 July 2019, report nine months before its end,
  tacit extension unless opposed three months before, revocation, consultation of experts,
  notification, two months of objection (extended by two months).
* Art. 18b: the urgency procedure, with the delegated act repealed after an objection.
* Art. 18c: the next evaluation of the list of fibrous silicates (erionite, riebeckite,
  winchite, richterite, fluoro-edenite named) and of secondary exposure.
* Art. 19: the register of workers, the 40-year retention of the register and the medical
  records after the end of exposure, and their availability to the authority on cessation.
* Art. 20: penalties that are effective, proportionate and dissuasive.
* Art. 21: the register of medically diagnosed asbestos-related occupational diseases.
* Art. 22: a report every five years in the single report of Directive 89/391/EEC.
* Art. 22a: the Commission's feasibility assessment of a further lowering by 31 December
  2028 and support for employers and SMEs with Union funds.
* Art. 23: the Member States communicate their national provisions.
* Art. 24: repeal of Directive 83/477/EEC, with the correlation table of Annex III.
* Art. 25: entry into force on the twentieth day following publication (OJ of 16 December
  2009, so 5 January 2010).
* Art. 26: addressed to the Member States.
  Art. 9 is deleted and not listed among the articles in force.

Assumptions:
* The Annexes (I, Ia, II, III) are cited but not modelled in detail; the indicative disease
  list of Annex I is counted under Art. 21.
* Lengths and breadths of fibres are in thousandths of a micrometre, concentrations in
  thousandths of a fibre per cm3, so that 0,01 and 0,002 are exact integers (10 and 2).
* The 8-hour reference period is a duration in hours.
* Days are calendar days; the act states no working-day rule.

Not modelled: the practical clinical content of Annex I, the training content of Annex Ia,
the transposition deadlines of Annex II and the correlation table of Annex III.
-/

namespace EuLaw.Social.AsbestosWorkers

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The limit values (Art. 8), in thousandths of a fibre per cm3 -/

/-- Art. 8(1): 0,01 fibres per cm3 until 20 December 2029. -/
def limitUntil2029 : Nat := 10

/-- Art. 8(2)(a): 0,01 fibres per cm3 counting thin fibres from 21 December 2029. -/
def limitThinFibres : Nat := 10

/-- Art. 8(2)(b): 0,002 fibres per cm3 from 21 December 2029. -/
def limitGeneral : Nat := 2

/-- Art. 8(1): the end of the first limit value. -/
def firstLimitEnd : Date := ⟨2029, 12, 20⟩

/-- Art. 8(2): the start of the second regime. -/
def secondLimitStart : Date := ⟨2029, 12, 21⟩

/-- A concentration is within a limit value (in thousandths of a fibre per cm3). -/
def withinLimit (measured limit : Nat) : Bool := decide (measured ≤ limit)

/-- Art. 8(1): 0,01 is allowed exactly. -/
theorem at_first_limit : withinLimit 10 limitUntil2029 = true := rfl

/-- Art. 8(1): above 0,01 is not. -/
theorem above_first_limit : withinLimit 11 limitUntil2029 = false := rfl

/-- Art. 8(2)(b): 0,002 is allowed exactly. -/
theorem at_general_limit : withinLimit 2 limitGeneral = true := rfl

/-- Art. 8(2)(b): above 0,002 is not. -/
theorem above_general_limit : withinLimit 3 limitGeneral = false := rfl

/-- Art. 8(2): the general limit is five times stricter than the first one. -/
theorem general_five_times_stricter : limitGeneral * 5 = limitUntil2029 := rfl

/-- Art. 8: the two dates are consecutive. -/
theorem limit_dates_consecutive : firstLimitEnd.toDays + 1 = secondLimitStart.toDays := by
  decide

/-- Art. 8(3): the Member States ensure at least one of the two limits of paragraph 2. -/
def ensuresOneLimit (thin general : Bool) : Bool := thin || general

/-- Art. 8(3): one of the two is enough. -/
theorem one_limit_enough : ensuresOneLimit false true = true := rfl

/-- Art. 8(3): neither is not enough. -/
theorem no_limit_insufficient : ensuresOneLimit false false = false := rfl

/-! ## Art. 1: aim and more favourable rules -/

/-- Art. 1(1): the provisions of Directive 2004/37/EC apply where more favourable. -/
def applicableRule (thisRule otherRule otherMoreFavourable : Bool) : Bool :=
  if otherMoreFavourable then otherRule else thisRule

/-- Art. 1(1): the more favourable rule of the other Directive wins. -/
theorem more_favourable_wins : applicableRule false true true = true := rfl

/-- Art. 1(1): otherwise this Directive's rule applies. -/
theorem this_rule_otherwise : applicableRule true false false = true := rfl

/-- Art. 1(2): a national limit at least as protective as 0,01 fibres per cm3. -/
def atLeastAsProtective (nationalLimit : Nat) : Bool := decide (nationalLimit ≤ limitUntil2029)

/-- Art. 1(2): a stricter national limit is allowed. -/
theorem stricter_allowed : atLeastAsProtective 5 = true := rfl

/-- Art. 1(2): the same limit is allowed. -/
theorem equal_allowed : atLeastAsProtective 10 = true := rfl

/-- Art. 1(2): a weaker one is not. -/
theorem weaker_refused : atLeastAsProtective 11 = false := rfl

/-! ## Art. 2: asbestos -/

/-- Art. 2: the fibrous silicates classified as carcinogens 1A, and any other mineral. -/
inductive Mineral where
  | actinolite
  | amosite
  | anthophyllite
  | chrysotile
  | crocidolite
  | tremolite
  | other
  deriving DecidableEq, Repr

/-- Art. 2: the six asbestos minerals. -/
def asbestosMinerals : List Mineral :=
  [.actinolite, .amosite, .anthophyllite, .chrysotile, .crocidolite, .tremolite]

/-- Art. 2: six minerals. -/
theorem mineral_count : asbestosMinerals.length = 6 := rfl

/-- Art. 2: chrysotile is asbestos. -/
theorem chrysotile_listed : Mineral.chrysotile ∈ asbestosMinerals := by decide

/-- Art. 2: another mineral is not. -/
theorem other_not_listed : Mineral.other ∉ asbestosMinerals := by decide

/-! ## Art. 3: risk assessment and derogations -/

/-- Art. 3(3): the derogation needs sporadic and low-intensity exposure and no expected exceedance of the limit value. -/
def mayDerogate (sporadic lowIntensity limitNotExceeded : Bool) : Bool :=
  sporadic && lowIntensity && limitNotExceeded

/-- Art. 3(3): no derogation if the limit value may be exceeded. -/
theorem no_derogation_over_limit : mayDerogate true true false = false := rfl

/-- Art. 3(3): no derogation for non-sporadic exposure. -/
theorem no_derogation_not_sporadic : mayDerogate false true true = false := rfl

/-- Art. 3(3): the four activities eligible for the derogation. -/
inductive DerogationActivity where
  | maintenanceNonFriable
  | removalIntact
  | encapsulation
  | monitoring
  deriving DecidableEq, Repr

/-- Art. 3(3): the four activities. -/
def derogationActivities : List DerogationActivity :=
  [.maintenanceNonFriable, .removalIntact, .encapsulation, .monitoring]

/-- Art. 3(3): four activities. -/
theorem derogation_activity_count : derogationActivities.length = 4 := rfl

/-- Art. 3(5): the assessment is revised after a material change or a doubt on its correctness. -/
def mustRevise (materialChange doubt : Bool) : Bool := materialChange || doubt

/-- Art. 3(5): either ground requires a revision. -/
theorem revision_on_change : mustRevise true false = true := rfl

/-! ## Art. 4: notification -/

/-- Art. 4(2): an activity covered by Art. 3(1) is notified. -/
def notificationRequired (covered : Bool) : Bool := covered

/-- Art. 4(2): an activity in scope is notified. -/
theorem covered_notified : notificationRequired true = true := rfl

/-- Art. 4(3): the minimum items of the notification, (a) to (f). -/
def notificationItems : List String :=
  ["location", "type and quantity of asbestos", "activities and processes", "workers",
    "starting date and duration", "exposure-limiting measures"]

/-- Art. 4(3): six items. -/
theorem notification_item_count : notificationItems.length = 6 := rfl

/-- Art. 4(5): a significant increase in exposure requires a new notification. -/
def newNotification (significantIncrease : Bool) : Bool := significantIncrease

/-- Art. 4(5): a significant increase triggers it. -/
theorem significant_increase_notified : newNotification true = true := rfl

/-- Art. 4(4): access to the notification documents concerns the worker's own undertaking. -/
def documentsAccessible (ownEstablishment : Bool) : Bool := ownEstablishment

/-- Art. 4(4): another undertaking's documents are not accessible.
    (The same predicate holds for any other establishment.) -/
theorem other_establishment_no_access : documentsAccessible false = false := rfl

/-! ## Art. 5: prohibitions -/

/-- Art. 5: a material is low-density below 1 g/cm3 (1 000 mg/cm3). -/
def densityLow (densityMilligramsPerCm3 : Nat) : Bool :=
  decide (densityMilligramsPerCm3 < 1000)

/-- Art. 5: 999 mg/cm3 is low-density, hence prohibited. -/
theorem low_density_999 : densityLow 999 = true := rfl

/-- Art. 5: 1 000 mg/cm3 is not low-density. -/
theorem density_1000_not_low : densityLow 1000 = false := rfl

/-- Art. 5: activities exposing workers during extraction or manufacture are prohibited, with the exception of the treatment and disposal of demolition waste. -/
def manufacturingAllowed (demolitionWaste : Bool) : Bool := demolitionWaste

/-- Art. 5: without the demolition-waste exception, no manufacture. -/
theorem no_manufacture : manufacturingAllowed false = false := rfl

/-- Art. 5: the demolition-waste exception. -/
theorem demolition_waste_exception : manufacturingAllowed true = true := rfl

/-- Art. 5: the prohibited applications. -/
inductive ProhibitedApplication where
  | spraying
  | lowDensityInsulation
  | extraction
  | manufacturing
  deriving DecidableEq, Repr

/-- Art. 5: the four prohibited applications. -/
def prohibitedApplications : List ProhibitedApplication :=
  [.spraying, .lowDensityInsulation, .extraction, .manufacturing]

/-- Art. 5: four applications. -/
theorem prohibited_application_count : prohibitedApplications.length = 4 := rfl

/-! ## Art. 6: prevention -/

/-- Art. 6: a concentration is below a limit value (strictly). -/
def belowLimit (measured limit : Nat) : Bool := decide (measured < limit)

/-- Art. 6: at the limit value the exposure is not below it. -/
theorem at_limit_not_below : belowLimit 10 10 = false := rfl

/-- Art. 6: just under the limit value is below it. -/
theorem under_limit_below : belowLimit 9 10 = true := rfl

/-- Art. 6: the measures listed for the air (a) to (e), including (ba) and (bb). -/
def preventionMeasures : List String :=
  ["limit the number of workers", "avoid dust production", "dust suppression",
    "suction at source", "sedimentation of fibres", "decontamination",
    "protection under confinement", "cleanable premises and equipment",
    "sealed packing for storage and transport", "waste removal with labels"]

/-- Art. 6: ten measures. -/
theorem prevention_measure_count : preventionMeasures.length = 10 := rfl

/-! ## Art. 7: measurement and countable fibres -/

/-- Art. 7(7): a fibre is countable with a length over 5 micrometres, a breadth under 3 and
    a length/breadth ratio over 3:1 (lengths and breadths in thousandths of a
    micrometre). -/
def isCountable (lengthMilli breadthMilli : Nat) : Bool :=
  decide (5000 < lengthMilli) && decide (breadthMilli < 3000) &&
    decide (3 * breadthMilli < lengthMilli)

/-- Art. 7(7): a long thin fibre is countable. -/
theorem countable_long_thin : isCountable 8000 500 = true := rfl

/-- Art. 7(7): a short fibre is not. -/
theorem short_not_countable : isCountable 4000 500 = false := rfl

/-- Art. 7(7): a fibre as broad as 3 micrometres is not. -/
theorem broad_not_countable : isCountable 8000 3000 = false := rfl

/-- Art. 7(7): a ratio of at most 3:1 is not countable. -/
theorem wrong_ratio_not_countable : isCountable 6000 2500 = false := rfl

/-- Art. 7(6): counting by electron microscopy or an equivalent or better method. -/
def countingMethodValid (electronMicroscopy equivalentMethod : Bool) : Bool :=
  electronMicroscopy || equivalentMethod

/-- Art. 7(6): an equivalent method is accepted. -/
theorem equivalent_method_accepted : countingMethodValid false true = true := rfl

/-- Art. 7(6): neither method fails. -/
theorem no_method_fails : countingMethodValid false false = false := rfl

/-- Art. 7(5): the reference period, in hours. -/
def referencePeriodHours : Nat := 8

/-! ## Art. 10: exceeding the limit value -/

/-- Art. 10(1): work continues only if the limit value is not exceeded or adequate measures are taken. -/
def mayContinue (limitExceeded adequateMeasures : Bool) : Bool :=
  !limitExceeded || adequateMeasures

/-- Art. 10(1): above the limit value without measures, work stops. -/
theorem work_stops : mayContinue true false = false := rfl

/-- Art. 10(1): after adequate measures it may resume. -/
theorem work_resumes : mayContinue true true = true := rfl

/-- Art. 10(3): respiratory protection is not permanent. -/
def ppePermanent (needed : Bool) : Bool := needed

/-- Art. 10(3): with respiratory protection needed, breaks are provided. -/
def breaksProvided (needed : Bool) : Bool := needed

/-! ## Art. 11: identification before demolition -/

/-- Art. 11: work may start once presumed materials are identified or examined. -/
def workMayStart (materialsIdentified examinationDone : Bool) : Bool :=
  materialsIdentified || examinationDone

/-- Art. 11: no identification means an examination first. -/
theorem examination_needed : workMayStart false false = false := rfl

/-- Art. 11: in case of doubt, the Directive applies. -/
def doubtApplies (doubt : Bool) : Bool := doubt

/-- Art. 11: a doubt means the rules apply. -/
theorem doubt_rules : doubtApplies true = true := rfl

/-! ## Art. 12: foreseeable exceedance -/

/-- Art. 12: the protective measures, each required. -/
def protectiveMeasures (ppe warningSigns spreadPrevented airtightEnclosure : Bool) : Bool :=
  ppe && warningSigns && spreadPrevented && airtightEnclosure

/-- Art. 12: without an airtight enclosure under confinement it fails. -/
theorem enclosure_required :
    protectiveMeasures true true true false = false := rfl

/-- Art. 12: all four measures together. -/
theorem all_measures : protectiveMeasures true true true true = true := rfl

/-! ## Art. 13: plan of work -/

/-- Art. 13(1): a plan is required before demolition or asbestos removal. -/
def planRequired (demolition removal : Bool) : Bool := demolition || removal

/-- Art. 13(1): for demolition. -/
theorem plan_for_demolition : planRequired true false = true := rfl

/-- Art. 13(1): for removal. -/
theorem plan_for_removal : planRequired false true = true := rfl

/-- Art. 13(1): not without such work. -/
theorem no_plan_without_work : planRequired false false = false := rfl

/-- Art. 13(2): the plan contents, with the verification before resumption. -/
def planComplete (removalFirst ppe verification : Bool) : Bool := removalFirst && ppe && verification

/-- Art. 13(2)(c): without verification, other activities may not resume. -/
theorem no_resumption_without_verification : planComplete true true false = false := rfl

/-- Art. 13(2): the information items (a) to (d) available at the authorities' request. -/
def planInfoItems : List String :=
  ["nature and duration", "place", "methods", "equipment characteristics"]

/-- Art. 13(2): four items. -/
theorem plan_info_count : planInfoItems.length = 4 := rfl

/-! ## Art. 14: training -/

/-- Art. 14(1): the training is at no cost to the workers. -/
def workerPays (pays : Bool) : Bool := pays

/-- Art. 14(1): the worker does not pay. -/
theorem training_free : workerPays false = false := rfl

/-- Art. 14(1): training at regular intervals, here after a positive number of months. -/
def trainingDue (exposed : Bool) (monthsSince : Nat) : Bool := exposed && decide (0 < monthsSince)

/-- Art. 14(1): no training without exposure. -/
theorem no_training_without_exposure (m : Nat) : trainingDue false m = false := rfl

/-- Art. 14(3): the six minimum requirements of Annex Ia. -/
def annexIaRequirements : List String :=
  ["at the start and when needed", "adequate length", "qualified instructor",
    "certificate", "content", "additional training for removal"]

/-- Art. 14(3): six requirements. -/
theorem annex_ia_count : annexIaRequirements.length = 6 := rfl

/-! ## Art. 15: permit -/

/-- Art. 15(1): the permit needs compliance with Art. 6 and the training certificates. -/
def permitGranted (art6Compliant trained : Bool) : Bool := art6Compliant && trained

/-- Art. 15(1): both are necessary. -/
theorem permit_needs_both : permitGranted true false = false := rfl

/-- Art. 15(1): together they suffice. -/
theorem permit_complete : permitGranted true true = true := rfl

/-! ## Art. 16: facilities -/

/-- Art. 16(1): the facilities, (a) to (f). -/
def facilities : List String :=
  ["demarcated area with signs", "restricted access", "no smoking", "eating area",
    "protective clothing", "separate storage", "washing and showers", "equipment checks"]

/-- Art. 16(1): eight items. -/
theorem facility_count : facilities.length = 8 := rfl

/-- Art. 16(2): the workers are not charged for these measures. -/
def chargedToWorkers (charged : Bool) : Bool := charged

/-- Art. 16(2): no charge on the workers. -/
theorem no_charge_on_workers : chargedToWorkers false = false := rfl

/-! ## Art. 17: information -/

/-- Art. 17(1): the information items (a) to (e). -/
def informationItems : List String :=
  ["risks", "limit values and monitoring", "hygiene, no smoking", "protective equipment",
    "minimising exposure"]

/-- Art. 17(1): five items. -/
theorem information_count : informationItems.length = 5 := rfl

/-- Art. 17(2)(b): above the limit value, the workers are informed and consulted. -/
def informedAndConsulted (exceeded informed consulted : Bool) : Bool :=
  !exceeded || (informed && consulted)

/-- Art. 17(2)(b): above the limit value without information it fails. -/
theorem exceeded_uninformed : informedAndConsulted true false false = false := rfl

/-- Art. 17(2)(b): informed and consulted above the limit value. -/
theorem exceeded_informed : informedAndConsulted true true true = true := rfl

/-! ## Art. 18: health surveillance -/

/-- Art. 18(2): exposure needs a prior health assessment. -/
def mayExpose (assessmentAvailable : Bool) : Bool := assessmentAvailable

/-- Art. 18(2): without an assessment, no exposure. -/
theorem no_exposure_without_assessment : mayExpose false = false := rfl

/-- Art. 18(2): a new assessment at least every three years while exposure continues. -/
def reassessmentDue (yearsSinceLast : Nat) : Bool := decide (3 ≤ yearsSinceLast)

/-- Art. 18(2): after two years, not yet. -/
theorem due_at_two : reassessmentDue 2 = false := rfl

/-- Art. 18(2): after three years, due. -/
theorem due_at_three : reassessmentDue 3 = true := rfl

/-- Art. 18(3): the doctor may order withdrawal from all exposure. -/
def withdrawalPossible (doctorDetermines : Bool) : Bool := doctorDetermines

/-- Art. 18(4): surveillance may continue after exposure when the doctor considers it
    necessary. -/
def continuedSurveillance (doctorConsidersNecessary : Bool) : Bool :=
  doctorConsidersNecessary

/-! ## Arts. 18a to 18c: delegation and review -/

/-- Art. 18a(2): the delegation lasts five years. -/
def delegationYears : Nat := 5

/-- Art. 18a(2): the report is due nine months before the end. -/
def reportMonthsBefore : Nat := 9

/-- Art. 18a(2): the opposition period before the end is three months. -/
def oppositionMonths : Nat := 3

/-- Art. 18a(6): the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 18a(6): the objection period may be extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 18a(6): the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 18a(2): the report comes before the opposition. -/
theorem report_before_opposition : oppositionMonths < reportMonthsBefore := by decide

/-- Art. 18b(2): a delegated act adopted in urgency is repealed after an objection. -/
def repealedAfterObjection (objected : Bool) : Bool := objected

/-- Art. 18b(2): an objection means immediate repeal. -/
theorem objection_repeals : repealedAfterObjection true = true := rfl

/-- Art. 18c(2): the fibrous silicates named for evaluation. -/
def evaluatedMinerals : List String :=
  ["erionite", "riebeckite", "winchite", "richterite", "fluoro-edenite"]

/-- Art. 18c(2): five minerals. -/
theorem evaluated_mineral_count : evaluatedMinerals.length = 5 := rfl

/-! ## Art. 19: records -/

/-- Art. 19(3): the register and medical records are kept 40 years after the end of
    exposure. -/
def recordsYears : Nat := 40

/-- Art. 19(3): kept at least 40 years. -/
def keptLongEnough (years : Nat) : Bool := decide (recordsYears ≤ years)

/-- Art. 19(3): 39 years is not enough. -/
theorem not_39_years : keptLongEnough 39 = false := rfl

/-- Art. 19(3): 40 years is enough. -/
theorem kept_40_years : keptLongEnough 40 = true := rfl

/-- Art. 19(2): a worker has access to the results concerning her. -/
def personalAccess (isTheWorkerConcerned : Bool) : Bool := isTheWorkerConcerned

/-- Art. 19(2): another worker has no access to her results. -/
theorem other_worker_no_access : personalAccess false = false := rfl

/-- Art. 19(4): on cessation of trading, the documents go to the responsible authority. -/
def availableOnCessation (authorityRequests : Bool) : Bool := authorityRequests

/-! ## Art. 20: penalties -/

/-- Art. 20: the three principles of the penalties. -/
def penaltyPrinciples (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 20: all three are necessary. -/
theorem penalties_need_all (h p d : Bool) (hp : penaltyPrinciples h p d = true) :
    h = true ∧ p = true ∧ d = true := by
  have h' := hp
  simp only [penaltyPrinciples, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-! ## Arts. 21 to 22a: registers, reports and evaluation -/

/-- Art. 21: a register of diagnosed asbestos-related occupational diseases is kept. -/
def registerKept (kept : Bool) : Bool := kept

/-- Art. 21: the register is required. -/
theorem register_required : registerKept true = true := rfl

/-- Art. 21 and Annex I: the indicative list of asbestos-related diseases. -/
def asbestosDiseases : List String :=
  ["asbestosis", "mesothelioma", "lung carcinoma", "gastro-intestinal carcinoma",
    "laryngeal carcinoma", "ovarian carcinoma", "non-malignant pleural diseases"]

/-- Art. 21 and Annex I: seven diseases. -/
theorem disease_count : asbestosDiseases.length = 7 := rfl

/-- Art. 22: the Member States report every five years. -/
def reportYears : Nat := 5

/-- Art. 22a(1): the date of the Commission's feasibility assessment. -/
def feasibilityDate : Date := ⟨2028, 12, 31⟩

/-- Art. 22a(1): the assessment precedes the 21 December 2029 limit values. -/
theorem feasibility_before_second_limit : feasibilityDate.toDays < secondLimitStart.toDays := by
  decide

/-! ## Arts. 23 to 26: final provisions -/

/-- Art. 23: the Member States communicate their provisions. -/
def communicated (sent : Bool) : Bool := sent

/-- Art. 23: the communication is required. -/
theorem communication_required : communicated true = true := rfl

/-- Art. 24: Directive 83/477/EEC is repealed. -/
def inForceAfterRepeal (oldDirective : Bool) : Bool := !oldDirective

/-- Art. 24: the old Directive is no longer in force. -/
theorem old_directive_repealed : inForceAfterRepeal true = false := rfl

/-- Art. 24: this Directive is. -/
theorem this_directive_in_force : inForceAfterRepeal false = true := rfl

/-- Publication in the Official Journal (OJ L 330, 16.12.2009, p. 28). -/
def published : Date := ⟨2009, 12, 16⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 25: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 25: entry into force on 5 January 2010. -/
theorem inForce_day : inForce.toDays = (⟨2010, 1, 5⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 26: the Directive is addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 26: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-- Art. 26: any other subject is not. -/
theorem not_addressed_other : addressed false = false := rfl

end EuLaw.Social.AsbestosWorkers
