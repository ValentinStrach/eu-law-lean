import EuLawLean.Environment.AmbientExposure

/-!
# Directive (EU) 2024/2881, pollution sources, postponement and plans

Source: <https://eur-lex.europa.eu/eli/dir/2024/2881/oj/eng>, CELEX 32024L2881,
OJ L, 20.11.2024, English text as of 12 December 2026. No subsequent amendment found.
For Arts. 16 and 17 the source evidence, technical apportionment under Implementing
Decisions (EU) 2026/2488 and 2026/2468 and any rejection of that evidence are inputs.

Dates for the substantive attainment caps and named calendar years are unshifted.
For communication and objection periods the calendar is that of Regulation 1182/71.
A finding on the scope of the postponement power, documentary conditions, Commission
silence and continuing performance are separate tests. None alone grants a postponement.
This model does not resolve overlapping measures, impose national sanctions or make
predictions about the efficacy or proportionality of abatement measures.
-/

namespace EuLaw.Environment.AmbientAir

open EuLaw.Time

/-- Art. 16(1) to (3). The Commission must be informed with the evidence in paragraph 2.
A finding of insufficient evidence suspends the exception pending adequate supplementation.
Applies to limits and average exposure reduction obligations, not target values. -/
def naturalException (notifiedWithEvidence insufficient furtherEvidenceAdequate : Bool) : Bool :=
  notifiedWithEvidence && (!insufficient || furtherEvidenceAdequate)

/-- Art. 16(3), Art. 17(1) to (3). Input is a Section 1 exceedance. Winter re-suspension
affects only the Art. 19 plan to the extent attributable to that source. The second flag
requires evidence of attribution and reasonable measures and no residual excess from
other sources. Return the excess for general purposes and for the plan respectively. -/
def section1Excess (p : Pollutant) (duty : Duty)
    (acceptedNatural winterOnlyDocumented : Bool) : Bool × Bool :=
  let counts := !(duty == .limit && acceptedNatural)
  (counts, counts && !(p == .pm10 && duty == .limit && winterOnlyDocumented))

/-- Art. 17(3). A winter-salting or sanding claim can never remove the underlying
exceedance from the limit-value assessment. -/
theorem winterLeavesLimit (p : Pollutant) (accepted : Bool) :
    (section1Excess p .limit accepted true).1 =
      (section1Excess p .limit accepted false).1 := rfl

/-- Art. 18(1). The list is exhaustive. In particular, not every new limit is eligible. -/
def eligible : Pollutant → Bool
  | .pm25 | .pm10 | .no2 | .benzene | .bap => true
  | _ => false

/-- Art. 18(1)(a). Any one of the specified causes must justify the longer period.
Heating refers to necessary replacement of a considerable fraction of the existing
domestic systems causing the excess. -/
inductive LocalGround where
  | dispersion | orography | climate | transboundary | heating
  deriving DecidableEq, Repr

/-- Art. 18(1). The last route presupposes a valid first postponement under point (b)
for this pollutant and zone. It carries the actual end date of that first period. -/
inductive Route where
  | localConditions (reason : LocalGround)
  | projections
  | lastExtension (firstEnd : Date)
  deriving Repr

/-- Art. 18(1). The second and last postponement is capped relative to the actual first
deadline. The two-year maximum describes duration, not a filing period. -/
def withinPower (p : Pollutant) (route : Route) (requested : Date) : Bool :=
  eligible p && match route with
  | .localConditions _ => decide (Date.mk 2030 1 1 < requested ∧ requested ≤ Date.mk 2040 1 1)
  | .projections => decide (Date.mk 2030 1 1 < requested ∧ requested ≤ Date.mk 2035 1 1)
  | .lastExtension first =>
    decide (Date.mk 2030 1 1 < first ∧ first ≤ Date.mk 2035 1 1 ∧
      first < requested ∧ requested ≤ first.addMonths 24)

/-- Art. 18(1). No route permits postponement for an unlisted pollutant. -/
theorem ineligibleNever (p : Pollutant) (r : Route) (d : Date) (h : eligible p = false) :
    withinPower p r d = false := by simp [withinPower, h]

/-- Art. 18(1), second subparagraph. The additional period cannot be calculated from
2035 if the previous postponement ended earlier. -/
theorem actualFirstEndBinds (p : Pollutant) (first d : Date)
    (h : withinPower p (.lastExtension first) d = true) :
    first < d ∧ d ≤ first.addMonths 24 := by
  simp [withinPower] at h
  exact h.2.2.2

/-- Art. 18(1), (2)(a) to (e) and (g). Evidence for one zone and pollutant.
The justification includes inability to attain on time, the invoked ground and the
period sought. For point (b) the projections must already account for effective measures. -/
structure RoadmapEvidence where
  firstAdopted : Date
  periodAndGroundJustified : Bool
  meetsArticle19_6to8 : Bool
  measuresAndShortestPeriod : Bool
  projectedTimelyAttainment : Bool
  publicAndVulnerableGroups : Bool
  additionalFunding : Bool
  implementationOrSteps : Bool := false
  failedProjectionAnalysis : Bool := false
  deriving Repr

/-- Art. 18(2). The continuing condition in point (f) is tested separately. For a second
request use the updated roadmap and the date of the original roadmap. -/
def documented (route : Route) (e : RoadmapEvidence) : Bool :=
  decide (e.firstAdopted ≤ Date.mk 2028 12 31) && e.periodAndGroundJustified &&
    e.meetsArticle19_6to8 && e.measuresAndShortestPeriod && e.projectedTimelyAttainment &&
    e.publicAndVulnerableGroups && e.additionalFunding &&
      match route with
      | .lastExtension _ => e.implementationOrSteps && e.failedProjectionAnalysis
      | _ => true

/-- Art. 18(2)(f) and (3)(a) to (d). The general downward trend must be in line with
the updated roadmap trajectory from 1 January 2035. Test only during postponement. -/
def continuing (onDay : Date) (implementationReports updates inLineWithTrajectory
    communicationsInTime : Bool) : Bool :=
  implementationReports && updates && communicationsInTime &&
    (decide (onDay < Date.mk 2035 1 1) || inLineWithTrajectory)

/-- Art. 18(3)(a). First report by 30 June 2031, then a 30-month cadence. Returns the
unadjusted anniversary of the first due date for a period still in progress. -/
def reportAnniversary (index : Nat) : Date :=
  (Date.mk 2031 6 30).addMonths (30 * index)

/-- Art. 18(4). The later date is for the second and last request only. -/
def notificationBy : Route → Date
  | .lastExtension _ => ⟨2034, 1, 31⟩
  | _ => ⟨2029, 1, 31⟩

/-- Art. 18(4). Nine months following receipt of a complete notification, with the
working-day rule of Regulation 1182/71 Art. 3(4). -/
def objectionBy (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.months 9)

/-- Art. 18(4). Silence takes effect after the last objection day. An objection on
that day is timely. Receipt of a complete notification and its timeliness are separate. -/
def deemedSatisfied (hol : List Date) (received asOf : Date) (objection : Option Date) : Bool :=
  let last := objectionBy hol received
  decide (last < asOf) && objection.all (fun d => decide (last < d))

/-- Art. 18(4). On the last day for objections the Member State cannot yet rely on silence. -/
theorem noEarlyDeeming (hol : List Date) (received : Date) (objection : Option Date) :
    deemedSatisfied hol received (objectionBy hol received) objection = false := by
  simp [deemedSatisfied, show ¬ objectionBy hol received < objectionBy hol received from
    Nat.lt_irrefl _]

/-- Art. 19(1) to (4). A plan for a current exceedance and a roadmap for a prospective
2030 exceedance have distinct triggers. -/
inductive Instrument where
  | section1Plan | ozonePlan | exposurePlan | section1Roadmap | ozoneRoadmap
  deriving DecidableEq, Repr

/-- Art. 19(1) to (4). Permission to refrain still requires public and Commission
justification if exercised. The final case covers dates outside the roadmap window. -/
inductive Response where
  | establish | mayRefrainWithReasons | outsideWindow | checkAndStrengthenRoadmap
  deriving DecidableEq, Repr

/-- Art. 19(1) to (4). Supply a recorded, countable exceedance and its calendar year.
For roadmaps use the values due in 2030. The baseline must show attainment with measures
already in force. Temporary activity by itself does not suffice. The ozone exception
requires both lack of significant reduction potential and disproportionate cost. When a roadmap already covers an
excess of a limit or ozone target, check its adequacy and strengthen or update it where
relevant. This result includes the plan duty in the first subparagraph. For a Section 1 target use the default, since Art. 19(1) specifies a limit. -/
def response (kind : Instrument) (year : Nat)
    (baselineShowsAttainment noOzonePotential disproportionate : Bool)
    (coveredLimitOrOzone : Bool := false) : Response :=
  let roadmap := kind == .section1Roadmap || kind == .ozoneRoadmap
  let ozone := kind == .ozonePlan || kind == .ozoneRoadmap
  if roadmap && !(decide (2026 ≤ year ∧ year ≤ 2029)) then .outsideWindow
  else if (roadmap && baselineShowsAttainment) ||
      (ozone && noOzonePotential && disproportionate) then .mayRefrainWithReasons
  else if coveredLimitOrOzone && (kind == .section1Plan || kind == .ozonePlan) then
    .checkAndStrengthenRoadmap
  else .establish

/-- Art. 19(1) to (4). Calendar-year outer bound. The duty to act as soon as possible
remains, as does the attainment deadline even for a late roadmap trigger. -/
def establishBy (year : Nat) : Date := ⟨year + 2, 12, 31⟩

/-- Art. 19(1). Only Section 1 plans have the four-year outer bound. The period is
measured from the end of the first exceedance year, not from adoption of a plan. -/
def endExcessBy (firstYear : Nat) : Date := ⟨firstYear + 4, 12, 31⟩

/-- Art. 19(5). Where exceedances persist in the third calendar year after the previous
establishment deadline, update by five years after that deadline. The ozone exception
remains available under Art. 19(2). Input years are years of persistence. -/
def updateBy (previousDeadline : Date) (yearsOfExcess : List Nat) : Option Date :=
  if yearsOfExcess.contains (previousDeadline.year + 3) then
    some (previousDeadline.addMonths 60)
  else none

/-- Art. 18(3)(d) and Art. 19(8). Communicate implementation reports, plans and roadmaps
to the Commission within two months after adoption. -/
def communicateBy (hol : List Date) (adopted : Date) : Date :=
  Reg1182_71.periodEndDate hol adopted (.months 2)

/-- Art. 13(7) and Art. 15(5). Notification of more stringent national measures must
reach the Commission within three months of adoption. -/
def stricterMeasureBy (hol : List Date) (adopted : Date) : Date :=
  Reg1182_71.periodEndDate hol adopted (.months 3)

/-- Art. 20(5). Communicate short-term plans within one year through annual reporting.
This is a different period from the two months in Art. 19(8). -/
def shortTermCommunicationBy (hol : List Date) (adopted : Date) : Date :=
  Reg1182_71.periodEndDate hol adopted (.months 12)

end EuLaw.Environment.AmbientAir
