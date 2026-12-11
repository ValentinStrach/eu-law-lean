import EuLawLean.Social.PPEUse

/-!
# Tests: Directive 89/656/EEC, use of personal protective equipment at work

Concrete cases checked at build time. The workplaces, items and dates are invented
illustrations, not the law or practice of any Member State.
-/

namespace EuLaw.Social.PPEUseTests

open EuLaw.Time
open EuLaw.Social
open EuLaw.Social.PPEUse
open EuLaw.Institutions

/-! ## Art. 2: definition -/

-- A safety helmet is PPE; a plain uniform is not; a sports helmet and a gas detector are
-- excluded by Art. 2(2)(e) and (g).
def safetyHelmet : Equipment := { wornOrHeld := true, designedToProtect := true }
def plainUniform : Equipment :=
  { wornOrHeld := true, designedToProtect := false, ordinaryClothing := true }
def sportsHelmet : Equipment :=
  { wornOrHeld := true, designedToProtect := true, excluded := some .sports }
def gasDetector : Equipment :=
  { wornOrHeld := true, designedToProtect := true, excluded := some .detectionDevice }

#guard safetyHelmet.isPPE
#guard !plainUniform.isPPE
#guard !sportsHelmet.isPPE
#guard !gasDetector.isPPE
#guard barrierCream.isPPE
#guard appliesTo policeWork && !policeVest.isPPE

/-! ## Art. 3: last resort -/

-- Construction site: falling objects cannot be fully prevented by nets (applied, insufficient).
def fallingObjects : RiskSituation := { collectiveApplied := true }
-- Noise enclosed at source by an acoustic hood: collective protection suffices.
def enclosedPress : RiskSituation := { collectiveSufficient := true }
-- Solvent exposure avoided by substituting a water-based paint.
def substitutedSolvent : RiskSituation := { avoidable := true }
-- Cold store visits limited by job rotation: work organisation suffices.
def rotatedColdStore : RiskSituation := { organisationSufficient := true }
-- No risk at all.
def officeWork : RiskSituation := { riskPresent := false }

#guard ppeMustBeUsed fallingObjects
#guard ppeMayBeReliedOn fallingObjects
#guard !ppeMustBeUsed enclosedPress && !ppeMayBeReliedOn enclosedPress
#guard !ppeMustBeUsed substitutedSolvent && !ppeMayBeReliedOn substitutedSolvent
#guard !ppeMustBeUsed rotatedColdStore && !ppeMayBeReliedOn rotatedColdStore
#guard !ppeMustBeUsed officeWork
#guard OccupationalSafety.bestControl (toFeasible fallingObjects) == some .individual
#guard OccupationalSafety.bestControl (toFeasible enclosedPress) == some .collective
#guard OccupationalSafety.bestControl (toFeasible substitutedSolvent) == some .eliminate

/-! ## Annexes II and III -/

#guard annexIIIIndicates .impact .helmet
#guard annexIIIIndicates .fallFromHeight .fallProtection
#guard annexIIIIndicates .chemSolidAerosol .respFilter
#guard annexIIIIndicates .drowning .lifejacket
#guard !annexIIIIndicates .noise .gloves
#guard Hazard.group .chemSolidAerosol == .chemical
#guard Hazard.group .staticCompression == .mechanical
#guard PPEType.region .kneepads == .footLeg
#guard PPEType.annexII .hearingProtector == []
#guard (PPEType.annexII .gloves).contains .vibration
#guard annexIII.length == 52

/-! ## Arts. 4 and 5: a welding workshop -/

def weldingRisks : List RiskEntry :=
  [⟨.nonIonizing, {}⟩, ⟨.heat, {}⟩, ⟨.chemSolidAerosol, { collectiveSufficient := true }⟩]

def weldingGloves : PPEItem := { ppe := .gloves, protects := [.heat, .mechanicalInjury] }
def weldingShield : PPEItem := { ppe := .helmet, protects := [.nonIonizing, .heat] }
def plainGoggles : PPEItem := { ppe := .eyeFace, protects := [.mechanicalInjury] }
def illFittingShield : PPEItem := { weldingShield with fitsWearer := false }

def weldingInputs : AssessmentInputs :=
  ⟨weldingRisks, [weldingGloves, weldingShield, plainGoggles]⟩

-- Fume extraction suffices, so fumes are not a PPE risk (Art. 5(1)(a)).
#guard weldingInputs.required == [.nonIonizing, .heat]
#guard weldingInputs.suitable == [weldingShield]
#guard kitValid weldingInputs [weldingShield] true
#guard !kitValid weldingInputs [illFittingShield] true
#guard choiceValid weldingInputs ⟨⟨2026, 3, 1⟩, ⟨2026, 3, 5⟩, [weldingShield], true⟩
-- Choosing before assessing, or an item that fails the comparison, is not valid.
#guard !choiceValid weldingInputs ⟨⟨2026, 3, 6⟩, ⟨2026, 3, 5⟩, [weldingShield], true⟩
#guard !choiceValid weldingInputs ⟨⟨2026, 3, 1⟩, ⟨2026, 3, 5⟩, [plainGoggles], true⟩
#guard art4_1 [.nonIonizing, .heat] weldingShield
#guard !art4_1 [.nonIonizing, .heat] illFittingShield
#guard !art4_1 [.mechanicalInjury] glovesNearMachine
#guard art4_1 [.chemLiquid] barrierCreamItem

-- Art. 5(2): if extraction fails, fumes join the assessment and a review is required.
def particleRespirator : PPEItem := { ppe := .respFilter, protects := [.chemSolidAerosol] }
def weldingInputsLater : AssessmentInputs :=
  ⟨[⟨.nonIonizing, {}⟩, ⟨.heat, {}⟩, ⟨.chemSolidAerosol, {}⟩],
    [weldingGloves, weldingShield, plainGoggles, particleRespirator]⟩
#guard reviewRequired weldingInputs weldingInputsLater
-- No single item covers all three risks, but shield plus respirator does (Art. 4(2)).
#guard weldingInputsLater.suitable == []
#guard !kitValid weldingInputsLater [weldingShield] true
#guard kitValid weldingInputsLater [weldingShield, particleRespirator] true
#guard !kitValid weldingInputsLater [weldingShield, particleRespirator] false
#guard choiceValid weldingInputsLater ⟨⟨2026, 6, 1⟩, ⟨2026, 6, 2⟩, [weldingShield, particleRespirator], true⟩
#guard !reviewRequired weldingInputs weldingInputs

def welderKit : Provision :=
  { risks := [.nonIonizing, .heat, .mechanicalInjury], items := [weldingShield, weldingGloves],
    informedOn := ⟨2026, 3, 5⟩, firstWornOn := ⟨2026, 3, 9⟩ }

#guard art4Compliant false welderKit
#guard !art4Compliant false { welderKit with compatible := false }
#guard !art4Compliant false { welderKit with risks := [.nonIonizing, .noise] }
#guard !art4Compliant false { welderKit with informedOn := ⟨2026, 3, 10⟩ }
#guard !art4Compliant false { welderKit with users := 2, sharingRequired := true }
#guard art4Compliant false { welderKit with users := 2, sharingRequired := true, hygieneMeasures := true }
#guard !art4Compliant false { welderKit with exceptional := false, specifiedPurpose := false }

-- Art. 4(6): EUR 40 towards safety footwear also worn off duty.
def footwearContribution : Provision :=
  { welderKit with contributionCents := 4000, notExclusiveToWorkplace := true }
#guard !art4Compliant false footwearContribution
#guard art4Compliant true footwearContribution
#guard !art4Compliant true { footwearContribution with notExclusiveToWorkplace := false }
#guard costCompliant false false 0

/-! ## Arts. 7 and 8 -/

#guard Participation.ok ⟨true, true⟩
#guard !Participation.ok ⟨true, false⟩

/-! ## Arts. 9a, 9b and 10: dates -/

#guard transpositionDeadline == ⟨1992, 12, 31⟩
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDue 0 == ⟨2023, 10, 26⟩
#guard oppositionDeadline 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩
#guard ordinaryEntry ⟨2026, 3, 10⟩ false false none == some ⟨2026, 5, 10⟩
#guard ordinaryEntry ⟨2026, 3, 10⟩ false false (some ⟨2026, 4, 1⟩) == some ⟨2026, 4, 1⟩
#guard ordinaryEntry ⟨2026, 3, 10⟩ true true none == none
#guard urgentApplies ⟨2026, 3, 10⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 3, 20⟩
#guard !urgentApplies ⟨2026, 3, 10⟩ (some ⟨2026, 4, 1⟩) ⟨2026, 4, 1⟩
#guard OfficialJournal.entryIntoForce annexAmendPublished none == ⟨2019, 11, 20⟩

end EuLaw.Social.PPEUseTests
