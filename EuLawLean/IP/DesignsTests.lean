import EuLawLean.IP.Designs

/-!
# Tests: legal protection of designs, Directive 98/71/EC and Directive (EU) 2024/2823

Realistic scenarios checked with `#guard`. Assessments left to the courts (overall impression,
technical function, originality) are inputs of each case.
-/

namespace EuLaw.IP.DesignsTests

open EuLaw.Time
open EuLaw.IP.Designs

/-! ## Dates and regime -/

-- 98/71 in force 17 November 1998; recast in force 8 December 2024; switch on 9 December 2027.
#guard inForce98 == ⟨1998, 11, 17⟩ && inForce2823 == ⟨2024, 12, 8⟩
#guard regimeOn ⟨2026, 12, 11⟩ == .dir98_71
#guard regimeOn ⟨2027, 12, 8⟩ == .dir98_71 && regimeOn ⟨2027, 12, 9⟩ == .dir2024_2823

/-! ## Scope and definitions (Arts. 1 and 2) -/

#guard Registration.inScope .benelux && Registration.inScope .international
#guard !Registration.inScope .unregistered
-- A computer program is not a product; a car (many replaceable components) is a complex product.
#guard !(Product.isProduct ⟨true, true, 0⟩)
#guard Product.isComplex ⟨true, false, 3000⟩ && !Product.isComplex ⟨true, false, 1⟩

/-! ## Art. 7: technical function and interconnections -/

-- An exhaust pipe flange: must-fit, not modular, excluded.
def flange : Feature := ⟨false, false, true, false⟩
-- A toy building brick stud: must-fit but within a modular system, protectable.
def brickStud : Feature := ⟨false, false, true, true⟩
-- A sensor pin shaped only by its function (DOCERAM), though alternatives exist: excluded.
def sensorPin : Feature := ⟨true, true, false, false⟩
#guard !flange.subsists && brickStud.subsists && !sensorPin.subsists

/-! ## Arts. 4 to 6: novelty, individual character, grace period -/

def filing : Date := ⟨2026, 9, 15⟩

-- The designer's own catalogue of 15 September 2025: exactly 12 months before, disregarded.
def ownCatalogue : Disclosure :=
  { date := ⟨2025, 9, 15⟩, identical := true, sameOverallImpression := true
    knowableToSpecialisedCircles := true, confidentialOnly := false, byDesigner := true
    abuse := false }
#guard withinGrace ⟨2025, 9, 15⟩ filing
#guard !withinGrace ⟨2025, 9, 14⟩ filing
#guard !ownCatalogue.counts filing
#guard isNew filing [ownCatalogue] && hasIndividualCharacter filing [ownCatalogue]

-- Priority claimed on 1 March 2026: the reference date moves back.
#guard referenceDate filing (some ⟨2026, 3, 1⟩) == ⟨2026, 3, 1⟩
#guard referenceDate filing none == filing

-- A competitor's similar (not identical) chair shown at a fair in 2026: new but no individual
-- character.
def rivalChair : Disclosure :=
  { date := ⟨2026, 4, 20⟩, identical := false, sameOverallImpression := true
    knowableToSpecialisedCircles := true, confidentialOnly := false, byDesigner := false
    abuse := false }
#guard isNew filing [rivalChair] && !hasIndividualCharacter filing [rivalChair]

-- The same chair disclosed only to a supplier under a confidentiality agreement does not count.
def nda : Disclosure := { rivalChair with confidentialOnly := true }
#guard hasIndividualCharacter filing [nda]

-- An obscure disclosure unknown to the specialised circles in the Union does not count.
def obscure : Disclosure := { rivalChair with knowableToSpecialisedCircles := false }
#guard hasIndividualCharacter filing [obscure]

-- Abuse: a former employee leaks the design in May 2026; the grace period covers it.
def leak : Disclosure := { ownCatalogue with date := ⟨2026, 5, 2⟩, byDesigner := false, abuse := true }
#guard !leak.counts filing

/-! ## Art. 3: component parts -/

-- A wing mirror: visible in normal use.
def mirror : Design :=
  { appearance := true, product := ⟨true, false, 4⟩, componentPart := true
    visibleInNormalUse := true, features := [⟨false, false, false, false⟩, flange]
    contraryToPublicPolicy := false }
#guard meetsRequirements mirror filing []
#guard mirror.protectedFeatures.length == 1
-- An engine air filter: visible only when servicing, not protected.
def filter : Design := { mirror with visibleInNormalUse := false }
#guard !meetsRequirements filter filing []
-- A connector consisting only of must-fit features.
def connector : Design := { mirror with componentPart := false, features := [flange] }
#guard !meetsRequirements connector filing []

/-! ## Art. 10: term -/

#guard termYears 1 == 5 && termYears 3 == 15 && termYears 5 == 25 && termYears 9 == 25
-- Filed 15 September 2026, all renewals paid: ends on 15 September 2051.
#guard termEnd filing 5 == ⟨2051, 9, 15⟩
#guard protectedOn filing ⟨2027, 2, 1⟩ 5 ⟨2051, 9, 14⟩
#guard !protectedOn filing ⟨2027, 2, 1⟩ 9 ⟨2051, 9, 15⟩
-- Only the first period paid: lapses after five years.
#guard !protectedOn filing ⟨2027, 2, 1⟩ 1 ⟨2031, 9, 15⟩
-- Not yet registered: no protection under Art. 10.
#guard !protectedOn filing ⟨2027, 2, 1⟩ 5 ⟨2027, 1, 31⟩

/-! ## Art. 11: invalidity -/

#guard Ground.mandatory .earlierDesign && !Ground.mandatory .copyrightWork
#guard Ground.available .copyrightWork true && !Ground.available .emblem false
#guard mayInvoke false .notEntitled .entitledPerson && !mayInvoke false .notEntitled .anyPerson
#guard mayInvoke true .earlierDesign .authority && !mayInvoke false .earlierDesign .authority
#guard mayInvoke false .requirementsNotMet .anyPerson
-- An earlier national design filed in 2026, published after our filing date: conflict.
#guard earlierDesignConflict filing ⟨⟨2026, 6, 1⟩, ⟨2026, 12, 1⟩, true⟩
-- Published before our filing date: prior art under Arts. 4 and 5 instead.
#guard !earlierDesignConflict filing ⟨⟨2026, 6, 1⟩, ⟨2026, 8, 1⟩, true⟩
#guard maintainableAmended .requirementsNotMet true true && !maintainableAmended .earlierDesign true true

/-! ## Arts. 12, 13 and 15: rights, limitations, exhaustion -/

def noUse : Use := ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩
def parody : Use := { noUse with commentCritiqueParody := true, fairPractice := true, noUnduePrejudice := true }
def lecture : Use := { noUse with citationOrTeaching := true, fairPractice := true, noUnduePrejudice := true, sourceMentioned := true }
def lectureNoSource : Use := { lecture with sourceMentioned := false }
#guard limited .dir98_71 lecture && !limited .dir98_71 lectureNoSource
-- Parody: not a limitation under 98/71, one under the recast.
#guard !limited .dir98_71 parody && limited .dir2024_2823 parody
-- A foreign airliner's seats while in transit at an EU airport.
#guard limited .dir98_71 { noUse with foreignCraftEquipment := true }

-- Copycat lamps imported from a third country.
def copycat : Infringement := ⟨.importing, true, false, noUse, false, false⟩
#guard infringes .dir98_71 true copycat
-- Genuine lamps resold after first sale in France by the holder: exhausted.
#guard !infringes .dir98_71 true { copycat with placedInUnion := true, placedWithConsent := true }
-- Genuine lamps first sold by the holder in the United States: not exhausted.
#guard infringes .dir98_71 true { copycat with placedWithConsent := true }
-- Sharing a 3D-printing file: expressly covered only by the recast.
#guard !infringes .dir98_71 true { copycat with act := .digitalRecording }
#guard infringes .dir2024_2823 true { copycat with act := .digitalRecording }

/-! ## Spare parts: Art. 14 of 98/71 and Art. 19 of 2024/2823 -/

def bumperRepair : RepairUse := ⟨true, true, true, true, true⟩
def protectiveState : RepairContext := ⟨true, true, ⟨2020, 5, 4⟩⟩
def liberalState : RepairContext := ⟨false, false, ⟨2020, 5, 4⟩⟩
-- 2026: protection depends on national law, frozen by Art. 14.
#guard sparePartProtected ⟨2026, 12, 11⟩ protectiveState bumperRepair
#guard !sparePartProtected ⟨2026, 12, 11⟩ liberalState bumperRepair
#guard art14ChangePermitted true false && !art14ChangePermitted false true
-- 2030: the derogation keeps a design filed in 2020 protected in a protective State...
#guard sparePartProtected ⟨2030, 1, 1⟩ protectiveState bumperRepair
-- ... but not a design filed in 2025, and nothing from 9 December 2032.
#guard !sparePartProtected ⟨2030, 1, 1⟩ { protectiveState with filing := ⟨2025, 1, 10⟩ } bumperRepair
#guard sparePartProtected ⟨2032, 12, 8⟩ protectiveState bumperRepair
#guard !sparePartProtected ⟨2032, 12, 9⟩ protectiveState bumperRepair
-- A seller who did not indicate the origin of the bumper cannot rely on the repair clause.
#guard sparePartProtected ⟨2033, 1, 1⟩ liberalState { bumperRepair with originInformed := false }
-- A bumper sold for tuning (not to restore the original appearance) is never a repair use.
#guard sparePartProtected ⟨2033, 1, 1⟩ liberalState { bumperRepair with soleRepairPurpose := false }

/-! ## Art. 17: copyright (C-683/17 Cofemel) -/

-- Clothing designs with an aesthetic effect only.
#guard !copyrightEligible true ⟨false, true, true⟩
-- A design reflecting free and creative choices, precisely identifiable.
#guard copyrightEligible true ⟨true, true, false⟩
#guard copyrightFrom ⟨2024, 2, 1⟩ ⟨2025, 6, 1⟩ == ⟨2024, 2, 1⟩

end EuLaw.IP.DesignsTests
