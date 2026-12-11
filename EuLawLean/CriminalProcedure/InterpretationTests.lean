import EuLawLean.CriminalProcedure.Interpretation

/-!
# Directive 2010/64/EU: tests

Worked cases for `Interpretation.lean`. The cases are invented and typical of the situations
the Directive addresses (a tourist arrested abroad, a deaf defendant, a person surrendered under
a European arrest warrant, a penalty order for a minor offence).
-/

namespace EuLaw.CriminalProcedure.InterpretationTests

open EuLaw.Time EuLaw.CriminalProcedure.Interpretation
open EuLaw.CriminalProcedure.RightToInformation (Phase Step)

-- Fixtures.
private def tourist : Person := { speaks := false, understands := false }
private def fluent : Person := { speaks := true, understands := true }
private def deaf : Person := { speaks := true, understands := true, impediment := true }
private def mute : Person := { speaks := false, understands := true }
private def surrendered : Person := { speaks := true, understands := true, understandsWarrant := false }
private def good : Quality := ⟨true, true⟩
private def poor : Quality := ⟨false, true⟩
private def counselOk : CounselContext := ⟨true, true⟩
private def counselLoose : CounselContext := ⟨true, false⟩
private def onlyReport : Document → Bool := fun d => d == .other 7
private def oralFair : TranslationGiven :=
  { provided := true, form := .oralSummary, reasonableTime := true, quality := good }
private def oralUnfair : TranslationGiven :=
  { provided := true, form := .oralSummary, prejudicesFairness := true, reasonableTime := true,
    quality := good }
private def late : TranslationGiven := { provided := true, reasonableTime := false, quality := good }
private def informedWaiver : Waiver := ⟨true, false, true, true⟩
private def pressuredWaiver : Waiver := ⟨true, false, true, false⟩
private def blindWaiver : Waiver := ⟨false, false, true, true⟩
private def waived (w : Waiver) : TranslationGiven :=
  { provided := false, reasonableTime := false, quality := poor, waiver := some w }
private def bill : List CostItem := [⟨.art2Interpretation, 45000⟩, ⟨.art3Translation, 120000⟩]
private def billWithFees : List CostItem := bill ++ [⟨.national, 30000⟩]
private def recoverOnConviction : Outcome → Bool := fun o => o == .convicted

/-! ## Dates and addressees (Arts. 9 to 12) -/

#guard entryIntoForce == ⟨2010, 11, 15⟩
#guard transpositionDeadline == ⟨2013, 10, 27⟩
#guard reportDeadline == ⟨2014, 10, 27⟩
#guard transposedInTime ⟨2013, 10, 27⟩
#guard !transposedInTime ⟨2013, 10, 28⟩
#guard !boundBy .denmark
#guard boundBy .ireland
#guard boundBy .otherMemberState

/-! ## Scope (Art. 1) -/

#guard inScope .criminal .ongoing .ordinary
#guard !inScope .criminal .beforeAwareness .ordinary
#guard !inScope .criminal .concluded .ordinary
-- Art. 1(3): a parking fine by a municipality is outside, the appeal court inside.
#guard !inScope .criminal .ongoing .authoritySanction
#guard inScope .criminal .ongoing .courtOnAppeal
#guard inScope .eaw .ongoing .ordinary

/-! ## Interpretation (Art. 2) -/

#guard interpretationDue .criminal .ongoing .ordinary tourist .policeQuestioning {}
#guard !interpretationDue .criminal .ongoing .ordinary fluent .courtHearing {}
-- Art. 2(3): a deaf defendant who knows the language.
#guard interpretationDue .criminal .ongoing .ordinary deaf .courtHearing {}
-- Art. 2(2): counsel interpretation needs both conditions.
#guard interpretationRequired tourist .counselCommunication counselOk
#guard !interpretationRequired tourist .counselCommunication counselLoose
#guard !interpretationRequired tourist .counselCommunication {}
-- Art. 2(7): EAW proceedings.
#guard interpretationDue .eaw .ongoing .ordinary tourist .courtHearing {}
-- Art. 2(1) and 2(8): compliance.
#guard interpretationCompliant true ⟨true, true, good⟩
#guard !interpretationCompliant true ⟨true, false, good⟩
#guard !interpretationCompliant true ⟨true, true, poor⟩
#guard interpretationCompliant false ⟨false, false, poor⟩
-- Art. 2(6): video interpretation.
#guard remoteAllowed true false
#guard !remoteAllowed true true
-- Arts. 2(5) and 3(5).
#guard remedyAvailable false == .challengeNoNeed
#guard remedyAvailable true == .complainQuality
#guard (Framework.complete ⟨true, true, true⟩)
#guard !(Framework.complete ⟨false, true, true⟩)

/-! ## Translation (Art. 3) -/

#guard translationRequired .criminal tourist (fun _ => false) .decisionDepriving
#guard translationRequired .criminal tourist (fun _ => false) .chargeOrIndictment
#guard translationRequired .criminal tourist (fun _ => false) .judgment
#guard !translationRequired .criminal tourist (fun _ => false) (.other 7)
#guard translationRequired .criminal tourist onlyReport (.other 7)
-- Art. 3(1): a person who understands but cannot speak gets no translation.
#guard !translationRequired .criminal mute (fun _ => false) .judgment
#guard needsInterpretation mute
-- Art. 3(6): the warrant.
#guard translationRequired .eaw surrendered (fun _ => false) .arrestWarrant
#guard !translationRequired .eaw fluent (fun _ => false) .arrestWarrant
#guard !translationRequired .eaw surrendered (fun _ => false) .judgment
-- Art. 1: translation only in scope.
#guard translationDue .criminal .ongoing .ordinary tourist (fun _ => false) .judgment
#guard !translationDue .criminal .concluded .ordinary tourist (fun _ => false) .judgment
#guard !translationDue .criminal .ongoing .authoritySanction tourist (fun _ => false) .judgment
-- Art. 3(3): reasoned requests.
#guard validRequest .counsel true
#guard !validRequest .counsel false
#guard !validRequest .thirdParty true
-- Art. 3(4).
#guard !passageRequired false
-- Art. 3(7).
#guard translationCompliant true oralFair
#guard !translationCompliant true oralUnfair
#guard !translationCompliant true late
-- Art. 3(8).
#guard translationCompliant true (waived informedWaiver)
#guard !translationCompliant true (waived pressuredWaiver)
#guard !translationCompliant true (waived blindWaiver)

/-! ## Costs (Art. 4) -/

#guard personCharge recoverOnConviction .acquitted bill == 0
#guard personCharge recoverOnConviction .convicted bill == 0
#guard personCharge recoverOnConviction .convicted billWithFees == 30000
#guard personCharge recoverOnConviction .acquitted billWithFees == 0

/-! ## Arts. 5 to 8 -/

#guard measuresCompliant { qualityMeasures := true, confidentiality := true, trainingRequest := true }
#guard !measuresCompliant { qualityMeasures := true, confidentiality := false, trainingRequest := true }
#guard recordComplete [.interpretedHearing, .waiver, .other] [.interpretedHearing, .waiver]
#guard !recordComplete [.oralTranslationBeforeAuthority] []
#guard protectionLevel 3 5 == 5

end EuLaw.CriminalProcedure.InterpretationTests
