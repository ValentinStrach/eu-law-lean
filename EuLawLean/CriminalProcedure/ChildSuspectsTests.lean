import EuLawLean.CriminalProcedure.ChildSuspects

/-!
# Directive (EU) 2016/800: tests

Worked cases for `ChildSuspects.lean`. The cases are invented and typical of the situations the
Directive addresses: a 16-year-old arrested for shoplifting, an unaccompanied migrant whose age is
uncertain, a suspect who turns 18 during the proceedings (the situation of C-603/22), and a
requested child in European arrest warrant proceedings. Time points are hours since the child
was made aware of being a suspect.
-/

namespace EuLaw.CriminalProcedure.ChildSuspectsTests

open EuLaw.Time EuLaw.CriminalProcedure.ChildSuspects
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State Trial)

/-! ## Dates and addressees (Arts. 21, 24 to 27) -/

-- Art. 26: published 21 May 2016, in force on the twentieth day, 10 June 2016.
#guard entryIntoForce == ⟨2016, 6, 10⟩
#guard transpositionDeadline == ⟨2019, 6, 11⟩
-- Art. 21: 2021, 2024, 2027.
#guard dataDue 0 == ⟨2021, 6, 11⟩
#guard dataDue 2 == ⟨2027, 6, 11⟩
#guard commissionReportDue == ⟨2022, 6, 11⟩
-- Recitals 69 and 70: Denmark and Ireland are not bound.
#guard !bound .denmark
#guard !bound .ireland
#guard bound .otherMemberState

/-! ## Art. 3: age and presumption -/

-- Born 15 March 2008: 17 the day before the eighteenth birthday, 18 on it.
#guard ageOn ⟨2008, 3, 15⟩ ⟨2026, 3, 14⟩ == 17
#guard ageOn ⟨2008, 3, 15⟩ ⟨2026, 3, 15⟩ == 18
#guard (AgeEstimate.known 17).isChild
#guard !(AgeEstimate.known 18).isChild
-- A bone-age report saying 16 to 19: uncertain, so presumed a child.
#guard (AgeEstimate.mk 16 19).uncertain
#guard (AgeEstimate.mk 16 19).isChild
#guard !(AgeEstimate.mk 16 19).certainlyChild
-- Established 18 to 20: not a child.
#guard !(AgeEstimate.mk 18 20).isChild

/-! ## Art. 2: scope and status -/

#guard status (.known 16) (.known 16) false == .child
#guard status (.known 17) (.known 19) false == .formerChild
-- Art. 2(3): the 21-year option.
#guard status (.known 17) (.known 21) true == .outside
#guard status (.known 17) (.known 21) false == .formerChild
-- An adult when the proceedings started is outside.
#guard status (.known 18) (.known 19) false == .outside

-- A 16-year-old arrested for shoplifting.
def shoplifter : Case :=
  { proceedings := .criminal, phase := .ongoing, minorOffence := .notMinor,
    forum := .otherAuthority, deprived := true, eawArrested := false,
    ageAtStart := .known 16, ageNow := .known 16, appropriate := [] }

#guard shoplifter.inScope
#guard rightsOf shoplifter false == allRights
#guard (rightsOf shoplifter false).length == 16

-- An unaccompanied migrant, age assessed at 16 to 19, questioned about a theft.
def migrant : Case :=
  { shoplifter with ageAtStart := ⟨16, 19⟩, ageNow := ⟨16, 19⟩, deprived := false }

#guard rightsOf migrant true == allRights
#guard (rightsOf migrant true).contains .parentInformed
#guard (rightsOf migrant true).contains .accompaniedCourt

-- C-603/22 situation: 17 when charged, 18 now; the court finds a lawyer and an individual
-- assessment appropriate. Art. 5 is excepted even if listed.
def turned18 : Case :=
  { shoplifter with
    ageAtStart := .known 17, ageNow := .known 18, deprived := false,
    appropriate := [.lawyer, .individualAssessment, .parentInformed] }

#guard rightsOf turned18 false == [.lawyer, .individualAssessment]
-- Nothing is found appropriate: no right left.
#guard rightsOf { turned18 with appropriate := [] } false == []
-- Art. 2(3), last sentence: at 21 the Member State may stop.
#guard rightsOf { turned18 with ageNow := .known 21 } true == []
#guard rightsOf { turned18 with ageNow := .known 21 } false == [.lawyer, .individualAssessment]

-- Art. 2(6)(a): a fine by the municipal police, not deprived of liberty: only before the court.
def fine : Case :=
  { shoplifter with minorOffence := .nonCriminalAuthority, deprived := false }

#guard !fine.inScope
#guard rightsOf fine false == []
#guard { fine with forum := .criminalCourt }.inScope
-- Art. 2(6), last subparagraph: deprivation of liberty brings back full application.
#guard { fine with deprived := true }.inScope
-- Art. 2(1): not before awareness.
#guard rightsOf { shoplifter with phase := .beforeAwareness } false == []

-- Arts. 2(2) and 17: a requested child arrested in the executing State.
def requested : Case :=
  { shoplifter with proceedings := .eaw, phase := .beforeAwareness, eawArrested := true }

#guard requested.inScope
#guard (rightsOf requested false).contains .lawyer
#guard (rightsOf requested false).contains .remedy
#guard !(rightsOf requested false).contains .individualAssessment
#guard !(rightsOf requested false).contains .audiovisualRecording
#guard !(rightsOf requested false).contains .appearInPerson

/-! ## Art. 4: information -/

def fullInfo : InfoGiven :=
  { dir2012Rights := EuLaw.CriminalProcedure.RightToInformation.art3Rights,
    generalAspects := true,
    prompt := [.parentInformed, .lawyer, .privacy, .accompaniedOtherStages, .legalAid],
    earliestStage := [.individualAssessment, .medicalExamination, .limitationOfDeprivation,
      .alternativeMeasures, .accompaniedCourt, .appearInPerson, .remedy],
    onDeprivation := [.specificTreatment],
    simpleLanguage := true, noted := true, beforeFirstQuestioning := true }

#guard infoDue allRights .promptly == [.parentInformed, .lawyer, .privacy, .accompaniedOtherStages, .legalAid]
#guard infoDue allRights .uponDeprivation == [.specificTreatment]
#guard art4Compliant allRights true fullInfo
-- Art. 12 information missing on arrest.
#guard !art4Compliant allRights true { fullInfo with onDeprivation := [] }
-- Not deprived of liberty: Art. 12 information not yet due.
#guard art4Compliant allRights false { fullInfo with onDeprivation := [] }
-- C-603/22, point 3: information only after the first questioning.
#guard !art4Compliant allRights false { fullInfo with beforeFirstQuestioning := false }
-- A person over 18 with only Art. 6: Art. 5 information is not due.
#guard art4Compliant [.lawyer] false { fullInfo with prompt := [.lawyer], earliestStage := [] }
#guard !letterOfRightsOk true false
#guard letterOfRightsOk false false

/-! ## Arts. 5 and 15 -/

#guard adultFor [] true true == .holderOfParentalResponsibility
#guard adultFor [.unreachable] true true == .nominatedAdult
#guard adultFor [.contraryToBestInterests] true false == .designatedPerson
#guard adultFor [.jeopardy] false false == .designatedPerson
#guard accompaniedOtherStage true true
#guard !accompaniedOtherStage true false

/-! ## Art. 6: lawyer -/

-- Questioned at hour 3, deprived at hour 1 (plus no undue delay), court summons at hour 200.
def triggers : EuLaw.CriminalProcedure.AccessToLawyer.Triggers :=
  { questioning := some 3, investigativeAct := none, deprivation := some 2,
    courtAppearance := some 200 }

#guard assistanceTimely triggers (some 2)
#guard !assistanceTimely triggers (some 3)
#guard !assistanceTimely triggers none
#guard lawyerAtAct .identityParade true true
#guard !lawyerAtAct .other true true

def free : LawyerFacts :=
  { detained := false, custodialSentenceSought := false, proportionalityDerogation := false,
    temporaryDerogation := false }

#guard lawyerRequired .questioning free
#guard mustPostpone .questioning free false
#guard !mustPostpone .questioning free true
-- Art. 6(6): a lawful proportionality derogation for a minor theft, child at liberty.
#guard !lawyerRequired .questioning { free with proportionalityDerogation := true }
-- But not for a detained child, nor before the detention court.
#guard lawyerRequired .questioning { free with proportionalityDerogation := true, detained := true }
#guard lawyerRequired .detentionHearing { free with proportionalityDerogation := true }
#guard lawyerRequired .trialHearing { free with proportionalityDerogation := true, custodialSentenceSought := true }
-- Art. 6(8): a lawful temporary derogation.
#guard !lawyerRequired .questioning { free with temporaryDerogation := true, detained := true }
#guard !custodialSentencePermitted true false
#guard !confidentialityRespected true

def kidnapping : TemporaryDerogation :=
  { exceptional := true, preTrial := true, reason := some .lifeLibertyIntegrity,
    seriousOffence := false, justifiedAndTemporary := true, bestInterestsConsidered := true,
    caseByCase := true, decider := .judicial }

#guard kidnapping.lawful
#guard !{ kidnapping with preTrial := false }.lawful
#guard !{ kidnapping with decider := .otherNotReviewable }.lawful
#guard { kidnapping with decider := .otherReviewable }.lawful
-- Art. 6(8)(b): jeopardy to the proceedings only for a serious offence.
#guard !{ kidnapping with reason := some .jeopardyToProceedings }.lawful
#guard { kidnapping with reason := some .jeopardyToProceedings, seriousOffence := true }.lawful
#guard !{ kidnapping with reason := none }.lawful

def proportionality : ProportionalityDerogation :=
  { fairTrial := true, notProportionate := true, bestInterestsPrimary := true }

#guard proportionality.lawful
#guard !{ proportionality with fairTrial := false }.lawful

/-! ## Art. 7: individual assessment -/

def assessment : AssessmentFacts :=
  { doneAt := some 100, indictment := 200, trialStart := 400,
    earlyIndictmentInBestInterests := false, derogation := false }

#guard art7Timely assessment
#guard !art7Timely { assessment with doneAt := some 300 }
-- Art. 7(6): indictment first, in the child's best interests, assessment before trial.
#guard art7Timely { assessment with doneAt := some 300, earlyIndictmentInBestInterests := true }
#guard !art7Timely { assessment with doneAt := some 450, earlyIndictmentInBestInterests := true }
#guard !art7Timely { assessment with doneAt := none }
-- Art. 7(9): derogation.
#guard art7Timely { assessment with doneAt := none, derogation := true }

/-! ## Art. 8: medical examination -/

#guard examinationDue true false false [.holderOfParentalResponsibility]
#guard !examinationDue true false true [.holderOfParentalResponsibility]
#guard examinationDue true false true [.lawyer]
#guard examinationDue true true false []
#guard !examinationDue false true false [.child]

/-! ## Art. 9: recording -/

#guard recordingOk true false .audiovisual
#guard !recordingOk true false .otherAppropriate
#guard recordingOk false false .otherAppropriate
#guard recordingOk true true .otherAppropriate
#guard !recordingOk false true .none

/-! ## Arts. 10 and 11: detention, reviews every 30 days (in days) -/

def remand : Detention :=
  { start := 0, stop := 75, reviews := [28, 55], lastResort := true,
    alternativePossible := false, reasonedAndReviewable := true, shortestAppropriate := true }

#guard remand.lawful 30
#guard !remand.lawful 20
#guard !{ remand with reviews := [28] }.lawful 30
#guard !{ remand with alternativePossible := true }.lawful 30
#guard reviewsTimely 30 0 [] 30
#guard !reviewsTimely 30 0 [] 31

/-! ## Art. 12: separation -/

def noReasons : PlacementFacts :=
  { togetherInBestInterests := false, exceptionalImpossible := false,
    compatibleWithBestInterests := false, contraryToBestInterests := false }

#guard !placementAllowed .detention .adults noReasons
#guard placementAllowed .detention .youngAdults noReasons
#guard !placementAllowed .detention .youngAdults { noReasons with contraryToBestInterests := true }
-- Art. 12(2)(b): a one-cell rural police station at night.
def ruralStation : PlacementFacts :=
  { noReasons with exceptionalImpossible := true, compatibleWithBestInterests := true }

#guard placementAllowed .policeCustody .adults ruralStation
#guard !placementAllowed .detention .adults ruralStation
#guard placementAllowed .detention .children noReasons
#guard measuresDue false false == [.health, .religion]
#guard (measuresDue true false).length == 5
#guard continueSeparation true true

/-! ## Arts. 14, 16, 18, 19 and 22 -/

#guard art14Compliant (some .usuallyInCamera) false
#guard !art14Compliant none false
#guard !art14Compliant (some .courtMayExclude) true

def absentTrial : Trial :=
  { present := false, nationalLawAllowsAbsentia := true, informedOfTrial := false,
    informedInDueTime := false, informedOfConsequences := false, mandatedLawyer := false,
    cannotBeLocated := false }

#guard newTrialDue absentTrial
#guard !newTrialDue { absentTrial with present := true }
#guard !legalAidOk true false
#guard legalAidOk false false
#guard art19Compliant { exclusionaryRule := false, canVerifyRespect := true, canDrawInferences := true }
#guard !art19Compliant { exclusionaryRule := true, canVerifyRespect := true, canDrawInferences := false }
#guard stateBearsCost .individualAssessment false
#guard !stateBearsCost .medicalExamination true
#guard stateBearsCost .medicalExamination false
#guard !stateBearsCost .lawyer false

end EuLaw.CriminalProcedure.ChildSuspectsTests
