import EuLawLean.IP.EUDesigns2026

/-!
# Tests: European Union designs, Regulation (EU) 2026/715

Worked cases checked with `#guard`. Assessments left to the Office and the courts (overall
impression, copying, good faith) are inputs of each case.
-/

namespace EuLaw.IP.EUDesigns2026Tests

open EuLaw.Time
open EuLaw.IP
open EuLaw.IP.EUDesigns2026

/-! ## Dates and correlation (Arts. 162 to 164, Annex III) -/

#guard inForce == ⟨2026, 7, 1⟩ && published == ⟨2026, 3, 30⟩
#guard governingAct ⟨2026, 6, 30⟩ == .reg6_2002
#guard governingAct ⟨2026, 12, 25⟩ == .reg2026_715
#guard evaluationDue 1 == ⟨2035, 1, 1⟩
-- A lawyer citing old Art. 25(1)(d) of Regulation No 6/2002 now cites Art. 27(1)(d).
#guard newNumber "25" == some 27
#guard newNumber "10" == some 11 && newNumber "20a" == some 22 && newNumber "96" == some 135
#guard newNumber "13" == none

/-! ## Arts. 6 to 8: novelty, individual character, grace period -/

-- A chair shown by its designer at a Milan fair on 10 April 2026, then filed on
-- 15 January 2027.
/-- Arts. 8 and 12: the designer's showing at the Milan fair. -/
def fair : Designs.Disclosure :=
  { date := ⟨2026, 4, 10⟩, identical := true, sameOverallImpression := true
    knowableToSpecialisedCircles := true, confidentialOnly := false, byDesigner := true
    abuse := false }
/-- Art. 4: the chair design, one ornamental feature. -/
def chair : Designs.Design :=
  { appearance := true, product := ⟨true, false, 1⟩, componentPart := false
    visibleInNormalUse := true, features := [⟨false, false, false, false⟩]
    contraryToPublicPolicy := false }
/-- Art. 6(1)(b): the registered claim filed on 15 January 2027. -/
def chairReg : Claim := .registered ⟨2027, 1, 15⟩ none
/-- Art. 6(1)(a): the unregistered claim from the fair. -/
def chairUnreg : Claim := .unregistered ⟨2026, 4, 10⟩
#guard meetsRequirements chair chairReg [fair]
#guard meetsRequirements chair chairUnreg [fair]
-- Filed on 11 April 2027: one day after the 12-month period, the fair destroys novelty.
#guard !meetsRequirements chair (.registered ⟨2027, 4, 11⟩ none) [fair]
#guard meetsRequirements chair (.registered ⟨2027, 4, 10⟩ none) [fair]
-- With a Paris priority of 1 March 2027 from a Swiss filing, the reference date moves back.
#guard chairReg.ref == ⟨2027, 1, 15⟩
#guard (Claim.registered ⟨2027, 4, 20⟩ (some ⟨2027, 3, 1⟩)).ref == ⟨2027, 3, 1⟩
#guard meetsRequirements chair (.registered ⟨2027, 4, 20⟩ (some ⟨2027, 3, 1⟩)) [fair]

-- An earlier showing by the designer in Paris in January 2026 cannot be disregarded for the
-- unregistered design claimed from the April fair: no grace period for unregistered designs.
/-- Art. 8: an earlier showing by the designer in Paris. -/
def parisShow : Designs.Disclosure := { fair with date := ⟨2026, 1, 20⟩ }
#guard !meetsRequirements chair chairUnreg [parisShow]
#guard meetsRequirements chair chairReg [parisShow]

-- A competitor's similar chair, shown in 2026: no individual character for either kind.
/-- Art. 7: a competitor's similar chair. -/
def rival : Designs.Disclosure :=
  { fair with date := ⟨2026, 2, 1⟩, identical := false, byDesigner := false }
#guard isNew chairReg [rival] && !hasIndividualCharacter chairReg [rival]
-- The same chair shown only to a supplier under an NDA does not count.
#guard hasIndividualCharacter chairReg [{ rival with confidentialOnly := true }]

/-! ## Arts. 12 and 13: terms -/

-- The unregistered design from the April 2026 fair lasts three years.
#guard unregisteredProtectedOn fair ⟨2029, 4, 9⟩
#guard !unregisteredProtectedOn fair ⟨2029, 4, 10⟩
-- A design first shown at a fair in Shenzhen that EU circles could not reasonably know of.
#guard !unregisteredProtectedOn { fair with knowableToSpecialisedCircles := false } ⟨2026, 5, 1⟩
-- Registered on 2 February 2027, all four renewals paid: protected until 14 January 2052.
#guard registeredProtectedOn ⟨2027, 1, 15⟩ ⟨2027, 2, 2⟩ 5 ⟨2052, 1, 14⟩
#guard !registeredProtectedOn ⟨2027, 1, 15⟩ ⟨2027, 2, 2⟩ 9 ⟨2052, 1, 15⟩
-- Not protected between filing and registration.
#guard !registeredProtectedOn ⟨2027, 1, 15⟩ ⟨2027, 2, 2⟩ 1 ⟨2027, 2, 1⟩

/-! ## Art. 66 and Annex I: renewal -/

-- First period ends with 14 January 2032.
#guard renewalTiming ⟨2027, 1, 15⟩ 1 ⟨2031, 7, 14⟩ == .tooEarly
#guard renewalTiming ⟨2027, 1, 15⟩ 1 ⟨2031, 7, 15⟩ == .onTime
#guard renewalTiming ⟨2027, 1, 15⟩ 1 ⟨2032, 1, 14⟩ == .onTime
#guard renewalTiming ⟨2027, 1, 15⟩ 1 ⟨2032, 1, 15⟩ == .late
#guard renewalTiming ⟨2027, 1, 15⟩ 1 ⟨2032, 7, 15⟩ == .tooLate
#guard renewalTiming ⟨2027, 1, 15⟩ 5 ⟨2051, 12, 1⟩ == .maximumReached
-- EUR 150 on time, EUR 187.50 late for the first renewal; EUR 875 late for the fourth.
#guard renewalDueCents ⟨2027, 1, 15⟩ 1 ⟨2031, 12, 1⟩ == some 15000
#guard renewalDueCents ⟨2027, 1, 15⟩ 1 ⟨2032, 3, 1⟩ == some 18750
#guard renewalDueCents ⟨2027, 1, 15⟩ 4 ⟨2047, 3, 1⟩ == some 87500
#guard renewalDueCents ⟨2027, 1, 15⟩ 1 ⟨2030, 3, 1⟩ == none
-- A multiple application of 10 designs: EUR 350 + 9 x 125; deferred: + EUR 40 + 9 x 20.
#guard applicationFeeCents 1 false == 35000
#guard applicationFeeCents 10 false == 147500
#guard applicationFeeCents 10 true == 169500

/-! ## Arts. 46, 49, 50, 53: filing and priority -/

#guard dateOfFiling ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ == some ⟨2027, 1, 15⟩
#guard dateOfFiling ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ == none
#guard priorityAvailable ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩
#guard !priorityAvailable ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩
-- Exhibition at an officially recognised international exhibition on 31 August 2026.
#guard exhibitionPriorityAvailable ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩
#guard priorityClaimTimely ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ ⟨2027, 7, 30⟩
#guard !priorityClaimTimely ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ ⟨2027, 6, 1⟩

/-! ## Art. 62: deferment -/

#guard deferralLimit ⟨2027, 1, 15⟩ none == ⟨2029, 7, 15⟩
#guard deferralLimit ⟨2027, 4, 20⟩ (some ⟨2027, 3, 1⟩) == ⟨2029, 9, 1⟩
#guard deferralAdmissible ⟨2027, 1, 15⟩ none ⟨2029, 7, 15⟩
#guard !deferralAdmissible ⟨2027, 1, 15⟩ none ⟨2029, 7, 16⟩
#guard surrenderTimely ⟨2029, 4, 15⟩ ⟨2029, 7, 15⟩
#guard !surrenderTimely ⟨2029, 4, 16⟩ ⟨2029, 7, 15⟩
#guard statusDuringDeferral ⟨2029, 7, 15⟩ none ⟨2028, 1, 1⟩ == .registeredDeferred
#guard statusDuringDeferral ⟨2029, 7, 15⟩ (some ⟨2027, 12, 1⟩) ⟨2028, 1, 1⟩
  == .registeredPublished

/-! ## Arts. 20 to 24: rights, limitations, repair, exhaustion -/

/-- Art. 21: a use attracting no limitation. -/
def noUse : Designs.Use :=
  ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩
-- Copycat chairs imported from a third country.
/-- Art. 20(2)(b): import of copied chairs. -/
def copycat : Infringement :=
  { act := .importing, withinScope := true, consent := false, copied := true, use := noUse
    placedInEEA := false, placedWithConsent := false }
#guard infringes .registeredPublished true copycat
#guard infringes .unregistered true copycat
-- An independent creation by a designer unaware of the chair.
#guard infringes .registeredPublished true { copycat with copied := false }
#guard !infringes .unregistered true { copycat with copied := false }
#guard !infringes .registeredDeferred true { copycat with copied := false }
-- A 3D-printing file shared online.
#guard infringes .registeredPublished true { copycat with act := .digitalRecording }
-- Chairs first sold by the holder in Norway (EEA): exhausted.
#guard !infringes .registeredPublished true
  { copycat with placedInEEA := true, placedWithConsent := true }
/-- Art. 21(1)(e), (2): a fair parody. -/
def parodyUse : Designs.Use :=
  { noUse with commentCritiqueParody := true, fairPractice := true, noUnduePrejudice := true }
-- A design magazine reviewing the chair in a parody, fairly.
#guard !infringes .registeredPublished true
  { copycat with use := parodyUse }
-- A café that began using an identical chair, not copied, before filing: prior use.
#guard !infringes .registeredPublished true { copycat with copied := false, priorUser := true }
#guard (PriorUse.exists ⟨2027, 1, 15⟩ ⟨⟨2026, 11, 1⟩, true, true, true, true⟩)
#guard !(PriorUse.exists ⟨2027, 1, 15⟩ ⟨⟨2027, 2, 1⟩, true, true, true, true⟩)
#guard PriorUseAct.allowed (.transfer true) && !PriorUseAct.allowed .licence
-- Goods in transit through Rotterdam to a country where the design is not protected.
/-- Art. 20(3): goods in transit. -/
def transitCase : Transit := ⟨true, true, false, false⟩
#guard transitBlockable .registeredPublished transitCase
#guard !transitBlockable .registeredPublished { transitCase with destinationProof := true }
#guard !transitBlockable .unregistered transitCase

-- A replacement wing mirror sold with its origin shown, to restore a car's appearance.
/-- Art. 22: a repair use of a wing mirror. -/
def mirror : Designs.RepairUse := ⟨true, true, true, true, true⟩
#guard !infringes .registeredPublished true { copycat with repair := some mirror }
#guard !sparePartProtected mirror
#guard sparePartProtected { mirror with originInformed := false }
-- A tuning bumper (not restoring the original appearance) is not a repair use.
#guard sparePartProtected { mirror with soleRepairPurpose := false }

#guard governmentUseAllowed true true && !governmentUseAllowed true false

/-! ## Entitlement (Arts. 14 to 16) -/

#guard rightVestsIn (.employee false) == .employer
#guard rightVestsIn (.employee true) == .designer
#guard !entitlementClaimBarred ⟨2027, 3, 1⟩ ⟨2030, 2, 28⟩ false
#guard entitlementClaimBarred ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false
#guard !entitlementClaimBarred ⟨2027, 3, 1⟩ ⟨2031, 3, 1⟩ true
#guard continuedExploitation ⟨2028, 1, 10⟩ ⟨2028, 4, 10⟩ true false
#guard !continuedExploitation ⟨2028, 1, 10⟩ ⟨2028, 4, 11⟩ true false

/-! ## Invalidity (Arts. 26 to 28, 56, 124) -/

/-- Art. 27(1)(b): an attack for lack of novelty at the Office. -/
def novelAttack : InvalidityRequest :=
  { kind := .registered, forum := .office, ground := .requirementsNotMet, invoker := .person
    groundMadeOut := true }
#guard declaredInvalid false novelAttack
-- A consumer association with capacity to sue may also attack.
#guard declaredInvalid false { novelAttack with invoker := .representativeBody true }
#guard !declaredInvalid false { novelAttack with invoker := .representativeBody false }
-- After surrender, only with a legitimate interest.
#guard !declaredInvalid false { novelAttack with lapsed := true }
#guard declaredInvalid false { novelAttack with lapsed := true, legitimateInterest := true }
-- An unregistered design cannot be attacked at the Office.
#guard !declaredInvalid false { novelAttack with kind := .unregistered }
#guard declaredInvalid false { novelAttack with kind := .unregistered, forum := .courtApplication }
-- An earlier national design: the holder or an authorised licensee, unless consent was given.
/-- Art. 27(1)(d), (4)(c): an attack by a licensee of an earlier design. -/
def priorAttack : InvalidityRequest :=
  { novelAttack with ground := .earlierDesign, invoker := .authorisedLicensee }
#guard declaredInvalid false priorAttack
#guard !declaredInvalid false { priorAttack with invoker := .person }
#guard !declaredInvalid false { priorAttack with consented := true }
#guard !declaredInvalid false { priorAttack with couldHaveBeenInvokedEarlier := true }
#guard !declaredInvalid false { priorAttack with invoker := .authority }
#guard declaredInvalid true { priorAttack with invoker := .authority }
-- An unregistered earlier design is not an earlier right under Art. 27(1)(d).
/-- Art. 27(1)(d): an earlier unregistered design. -/
def unregPrior : PriorDesign := ⟨.unregistered, ⟨2026, 5, 1⟩, ⟨2026, 5, 1⟩, true⟩
#guard !priorDesignConflict ⟨2027, 1, 15⟩ unregPrior
#guard priorDesignConflict ⟨2027, 1, 15⟩ { unregPrior with register := .geneva }
-- Protected only from the filing date itself: not prior.
#guard !priorDesignConflict ⟨2027, 1, 15⟩
  { unregPrior with register := .euRegistered, protectedFrom := ⟨2027, 1, 15⟩ }
#guard retroactivityReaches .other && !retroactivityReaches .enforcedFinalDecision
#guard Defect.examinedOnFiling .emblem && !Defect.examinedOnFiling .technicalOrMustFit
#guard challengeAdmissible .registered .counterclaim
#guard challengeAdmissible .registered (.plea true)
#guard challengeAdmissible .unregistered (.plea false)
#guard presumedValid .registered false false && !presumedValid .unregistered true false

/-! ## Arts. 29, 135, 161 -/

#guard symbolAllowed .registered && !symbolAllowed .unregistered
#guard copyrightEligible ⟨true, true, false⟩ && !copyrightEligible ⟨false, true, true⟩
#guard !groundCounts true && groundCounts false
#guard partialProhibitionAllowed false true && !partialProhibitionAllowed false false

end EuLaw.IP.EUDesigns2026Tests
