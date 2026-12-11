import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive (EU) 2016/343: tests

Worked cases for `PresumptionOfInnocence.lean`. The cases are invented and typical of the
situations the Directive addresses (a minister calling a suspect a criminal, defendants shown in
handcuffs or in a glass box, trials held in absence).
-/

namespace EuLaw.CriminalProcedure.PresumptionOfInnocenceTests

open EuLaw.Time EuLaw.CriminalProcedure.PresumptionOfInnocence

/-! ## Key dates and addressees -/

-- Art. 15: published 11 March 2016, in force on 31 March 2016.
#guard entryIntoForce == ⟨2016, 3, 31⟩
#guard transpositionDeadline == ⟨2018, 4, 1⟩
-- Art. 11: 1 April 2020, 2023, 2026, 2029.
#guard dataCollectionDue 0 == ⟨2020, 4, 1⟩
#guard dataCollectionDue 2 == ⟨2026, 4, 1⟩
#guard commissionReportDue == ⟨2021, 4, 1⟩
-- Denmark and Ireland are not bound.
#guard State.denmark.bound == false
#guard State.ireland.bound == false
#guard State.otherMemberState.bound == true

/-! ## Scope and presumption (Arts. 2 and 3) -/

def suspect : Person := ⟨true, true, .suspectedOrAccused⟩

#guard inScope suspect
#guard !inScope { suspect with natural := false }
#guard !inScope { suspect with stage := .notYetSuspected }
#guard !inScope { suspect with stage := .decisionDefinitive }
#guard !inScope { suspect with criminalProceedings := false }
#guard presumedInnocent suspect false
#guard !presumedInnocent suspect true

/-! ## Public references to guilt (Art. 4) -/

-- A minister announces that the suspect is "the thief": breach.
#guard breachesArt4 ⟨.publicAuthorityStatement, true, false⟩ false
-- A neutral press release on the investigation, strictly necessary: no reference to guilt.
#guard !breachesArt4 ⟨.publicAuthorityStatement, false, true⟩ false
#guard disseminationPermitted true true false
#guard !disseminationPermitted false true true
-- The indictment (act of the prosecution) aims to prove guilt: outside Art. 4(1).
#guard !breachesArt4 ⟨.prosecutionActToProveGuilt, true, false⟩ false
-- A pre-trial detention order is a preliminary decision of a procedural nature.
#guard !breachesArt4 ⟨.preliminaryProceduralDecision, true, false⟩ false
-- A judicial decision other than on guilt (e.g. on bail) may not call the person guilty.
#guard breachesArt4 ⟨.otherJudicialDecision, true, false⟩ false
-- The judgment on guilt itself is outside Art. 4(1).
#guard !breachesArt4 ⟨.judicialDecisionOnGuilt, true, false⟩ false
-- A private person or newspaper is not bound by the Directive.
#guard !breachesArt4 ⟨.otherPerson, true, false⟩ false
-- After proof of guilt according to law, no breach.
#guard !breachesArt4 ⟨.publicAuthorityStatement, true, false⟩ true

/-! ## Presentation (Art. 5) -/

#guard breachesArt5 ⟨true, true, none⟩
#guard breachesArt5 ⟨true, true, some .routinePractice⟩
#guard !breachesArt5 ⟨true, true, some .security⟩
#guard !breachesArt5 ⟨true, true, some .absconding⟩
#guard !breachesArt5 ⟨true, true, some .contactWithThirdPersons⟩
#guard !breachesArt5 ⟨true, false, none⟩
#guard !breachesArt5 ⟨false, true, none⟩

/-! ## Burden of proof (Art. 6) -/

#guard burdenOfProof == Party.prosecution
#guard mayConvict true false
#guard !mayConvict true true
#guard !mayConvict false false

/-! ## Silence and cooperation (Art. 7) -/

#guard usableItems [.silence, .voluntaryStatement, .refusalToIncriminate, .independentMaterial]
  == [.voluntaryStatement, .independentMaterial]
#guard compulsoryGatheringPermitted true true
-- Compelling the person to speak is not "independent of the will".
#guard !compulsoryGatheringPermitted true false
#guard writtenProceedingsPermitted true true
#guard !writtenProceedingsPermitted false true
#guard !writtenProceedingsPermitted true false
-- Cooperation rewarded where national law allows it.
#guard art7Compliant ⟨false, false, 6, true⟩
-- Reduction without a national rule: not provided for.
#guard !art7Compliant ⟨false, false, 6, false⟩
-- Silence used as evidence, or aggravating: breach.
#guard !art7Compliant ⟨true, false, 0, false⟩
#guard !art7Compliant ⟨false, true, 0, true⟩
-- Silence with no consequence: compliant.
#guard art7Compliant ⟨false, false, 0, false⟩

/-! ## Trial in absence (Arts. 8 and 9) -/

-- Informed of the trial, in due time, with the consequences, does not appear.
def informedAbsent : Trial := ⟨false, true, true, true, true, false, false⟩
#guard informedAbsent.conditionsMet
#guard informedAbsent.mayProceedInAbsence
#guard informedAbsent.decisionEnforceable
#guard !informedAbsent.entitledToNewTrial
-- Informed of the date, but not of the consequences, and no lawyer: Art. 8(2)(a) fails.
def notWarned : Trial := ⟨false, true, true, true, false, false, false⟩
#guard !notWarned.conditionsMet
#guard !notWarned.mayProceedInAbsence
#guard !notWarned.decisionEnforceable
#guard notWarned.entitledToNewTrial
-- Informed of the trial but too late, with no lawyer.
#guard !({ notWarned with informedInDueTime := false, informedOfConsequences := true } : Trial).conditionsMet
-- A mandated lawyer (state-appointed) represents the absent, informed person: Art. 8(2)(b).
def represented : Trial := ⟨false, true, true, false, false, true, false⟩
#guard represented.conditionsMet
#guard represented.mayProceedInAbsence
#guard !represented.entitledToNewTrial
-- A lawyer without the person having been informed of the trial: (b) fails.
#guard !({ represented with informedOfTrial := false } : Trial).conditionsMet
-- Person who cannot be located: trial and enforcement allowed, but a new trial must be offered.
def fugitive : Trial := ⟨false, true, false, false, false, false, true⟩
#guard !fugitive.conditionsMet
#guard fugitive.mayProceedInAbsence
#guard fugitive.decisionEnforceable
#guard fugitive.entitledToNewTrial
#guard fugitive.mustBeInformedOfRemedy
-- National law does not provide for trials in absence: not allowed even if informed.
#guard !({ informedAbsent with nationalLawAllowsAbsentia := false } : Trial).mayProceedInAbsence
-- Person present: no Art. 9 right.
#guard !({ notWarned with present := true } : Trial).entitledToNewTrial
-- Art. 8(5).
#guard temporaryExclusionPermitted true true
#guard !temporaryExclusionPermitted true false

/-! ## Remedies (Art. 10) -/

def goodCase : Proceedings :=
  ⟨suspect, false, [⟨.publicAuthorityStatement, false, true⟩], [⟨true, true, some .security⟩],
    ⟨false, false, 0, false⟩, informedAbsent, false⟩

#guard breaches goodCase == []
#guard !remedyDue goodCase

def badCase : Proceedings :=
  { goodCase with
    statements := [⟨.publicAuthorityStatement, true, false⟩]
    presentations := [⟨true, true, none⟩]
    sentencing := ⟨true, false, 0, false⟩
    trial := notWarned }

#guard breaches badCase ==
  [.noGuiltReference, .noRestraintPresentation, .silence, .newTrial]
#guard remedyDue badCase
-- Granting the new trial removes the Art. 9 breach.
#guard breaches { badCase with newTrialGranted := true } ==
  [.noGuiltReference, .noRestraintPresentation, .silence]

#guard fairAssessment false false false
#guard fairAssessment true true true
#guard !fairAssessment true true false
#guard !fairAssessment true false true

end EuLaw.CriminalProcedure.PresumptionOfInnocenceTests
