import EuLawLean.Agriculture.AnimalBreeding

/-!
# Tests for the Animal Breeding Regulation (EU) 2016/1012

Realistic cases for the species list (Art. 2(1)), recognition and its time limits (Arts. 4 to
6), approval of programmes (Arts. 8 to 12, C-286/23), entry in the main section and the
supplementary sections (Arts. 18 and 20, Annex II), acceptance for breeding (Art. 21), the
Annex III reliability thresholds and zootechnical certificates (Art. 30). Reliabilities in
basis points.
-/

namespace EuLaw.Agriculture.AnimalBreeding.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Agriculture.AnimalBreeding

/-! ## Art. 2(1) and Art. 69 -/

#guard isAnimal .bubalusBubalis true == true
#guard isAnimal .equusAsinus true == true
#guard isAnimal .bisonBison true == false
#guard isAnimal .susScrofa false == false
#guard inScope true false == true
#guard inScope true true == false
#guard entryIntoForceDate == ⟨2016, 7, 19⟩
#guard decide (entryIntoForceDate < applicationDate)

/-! ## Recognition (Arts. 4 and 5) -/

-- A herd-book association with head office in the Member State, Annex I shown, a draft and an
-- application for approval; it relies on undertakings of breeders of a rival society (C-286/23).
def herdBookApp : RecognitionApplication :=
  ⟨.breedSociety, .breedersAssociation, true, true, true, true, true, true⟩
-- A pig breeding company in a closed production system applying as a breeding operation.
def pigCompany : RecognitionApplication :=
  ⟨.breedingOperation, .privateClosedSystem, true, true, true, true, true, false⟩
-- The same company applying as a breed society.
def pigCompanyAsSociety : RecognitionApplication :=
  ⟨.breedSociety, .privateClosedSystem, true, true, true, true, true, false⟩
-- An association with its head office in another Member State.
def foreignOffice : RecognitionApplication :=
  ⟨.breedSociety, .breedersAssociation, true, false, true, true, true, false⟩

#guard recognised herdBookApp == true
#guard recognised pigCompany == true
#guard recognised pigCompanyAsSociety == false
#guard recognised foreignOffice == false

-- Art. 5(1): explanation received Monday 3 March 2025; 60 days end Friday 2 May 2025.
#guard reconsiderationRequestEnd [] ⟨2025, 3, 3⟩ none == (⟨2025, 5, 2⟩ : Date).toDays
-- A national limit of 30 days: Wednesday 2 April 2025.
#guard reconsiderationRequestEnd [] ⟨2025, 3, 3⟩ (some 30) == (⟨2025, 4, 2⟩ : Date).toDays
-- A national limit longer than 60 days does not extend the Union limit.
#guard reconsiderationRequestEnd [] ⟨2025, 3, 3⟩ (some 75) == (⟨2025, 5, 2⟩ : Date).toDays
-- Art. 5(2): request received Thursday 15 January 2026; 90 days end Wednesday 15 April 2026.
#guard confirmedRefusalEnd [] ⟨2026, 1, 15⟩ none == (⟨2026, 4, 15⟩ : Date).toDays

/-! ## Art. 6 -/

-- Programme refused on Tuesday 10 February 2026; 6 months end Monday 10 August 2026.
#guard modifiedProgrammeEnd [] ⟨2026, 2, 10⟩ == (⟨2026, 8, 10⟩ : Date).toDays
#guard mustWithdrawRecognition [] ⟨2026, 2, 10⟩ none false ⟨2026, 9, 1⟩ == true
def firstAugust : Date := ⟨2026, 8, 1⟩
def firstSept : Date := ⟨2026, 9, 1⟩
#guard mustWithdrawRecognition [] ⟨2026, 2, 10⟩ (some firstAugust) false firstSept == false
#guard mustWithdrawRecognition [] ⟨2026, 2, 10⟩ none true ⟨2026, 9, 1⟩ == false
-- Not before the period has run.
#guard mustWithdrawRecognition [] ⟨2026, 2, 10⟩ none false ⟨2026, 8, 10⟩ == false

/-! ## Approval (Arts. 8 to 10, C-286/23) -/

-- A Holstein improvement programme meeting Annex I.
def holsteinProg : Programme :=
  ⟨.purebred .bovine, "Holstein", [.improvement], true, true, false⟩
-- A Lipizzan preservation programme without Part 3 of Annex I.
def lipizzanNoPart3 : Programme :=
  ⟨.purebred .equine, "Lipizzan", [.preservation], true, true, false⟩
-- A hybrid pig line programme aimed at improvement and at preservation.
def hybridPreservation : Programme :=
  ⟨.hybridPigs, "Line A x B", [.improvement, .preservation], true, true, false⟩
-- A programme without stated aims.
def noAims : Programme := ⟨.purebred .ovine, "Texel", [], true, true, false⟩

#guard holsteinProg.meetsArt8_3 == true
#guard lipizzanNoPart3.meetsArt8_3 == false
#guard hybridPreservation.meetsArt8_3 == false
#guard noAims.meetsArt8_3 == false

-- C-286/23: a second Holstein society, same territory and objective, animals drawn from the
-- existing population, nothing compromised: must be approved.
def secondSocietyFine : Art10Facts := ⟨true, false, false, false, false, false, true⟩
-- The same, but the main objectives of the existing programme would be compromised.
def secondSocietyHarm : Art10Facts := ⟨true, true, false, false, false, false, true⟩
-- An endangered breed preservation programme whose implementation would be compromised.
def endangeredHarm : Art10Facts := ⟨true, false, false, true, true, true, false⟩
-- Implementation compromised, but the existing programme does not aim at preservation.
def implementationOnly : Art10Facts := ⟨true, false, false, false, true, true, false⟩

#guard approvalDecision holsteinProg secondSocietyFine == .mustApprove
#guard approvalDecision holsteinProg secondSocietyHarm == .mayRefuse
#guard approvalDecision holsteinProg endangeredHarm == .mayRefuse
#guard approvalDecision holsteinProg implementationOnly == .mustApprove
#guard approvalDecision lipizzanNoPart3 secondSocietyFine == .mustRefuse

-- Art. 9(3): changes notified Thursday 15 January 2026; deemed approved from 16 April 2026.
#guard changesDeemedApproved [] ⟨2026, 1, 15⟩ none ⟨2026, 4, 15⟩ == false
#guard changesDeemedApproved [] ⟨2026, 1, 15⟩ none ⟨2026, 4, 16⟩ == true
#guard changesDeemedApproved [] ⟨2026, 1, 15⟩ (some ⟨2026, 4, 10⟩) ⟨2026, 5, 1⟩ == false
-- An objection after the period does not prevent deemed approval.
#guard changesDeemedApproved [] ⟨2026, 1, 15⟩ (some ⟨2026, 4, 20⟩) ⟨2026, 5, 1⟩ == true

/-! ## Art. 12 -/

-- Notice on 1 March 2026 for a start on 1 June 2026 (92 days); a copy on 5 April (57 days).
#guard noticeInTime ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ == true
#guard copyInTime ⟨2026, 4, 5⟩ ⟨2026, 6, 1⟩ == false
#guard noticeInTime ⟨2026, 3, 1⟩ ⟨2026, 5, 30⟩ == true
-- Counterexample: notice sent exactly 90 days before a start on 30 May 2026 but received on
-- 10 March; the refusal window runs to Monday 8 June, after the start.
#guard art12RefusalEnd [] ⟨2026, 3, 10⟩ == (⟨2026, 6, 8⟩ : Date).toDays
#guard decide ((⟨2026, 5, 30⟩ : Date).toDays < art12RefusalEnd [] ⟨2026, 3, 10⟩)
-- Refusal in time on both grounds; refusal in time without a programme there; late refusal.
#guard art12Approved [] ⟨2026, 3, 10⟩ (some ⟨2026, 5, 20⟩) ⟨true, true⟩ == false
#guard art12Approved [] ⟨2026, 3, 10⟩ (some ⟨2026, 5, 20⟩) ⟨false, true⟩ == true
#guard art12Approved [] ⟨2026, 3, 10⟩ (some ⟨2026, 6, 9⟩) ⟨true, true⟩ == true
#guard mayWithdrawArt12 11 == false
#guard mayWithdrawArt12 12 == true
#guard removeFromList 24 == true
#guard mayRequireTerritoryAdjustment 23 == false

/-! ## Main section (Art. 18, Annex II, Part 1) -/

def hMain : Option BookEntry := some ⟨"Holstein", .main⟩
def hSupp : Option BookEntry := some ⟨"Holstein", .supplementary⟩
def jMain : Option BookEntry := some ⟨"Jersey", .main⟩

-- Full main-section pedigree; one grandmother only in a supplementary section; a Jersey sire.
def fullMain : Pedigree := ⟨hMain, hMain, hMain, hMain, hMain, hMain⟩
def suppGrandmother : Pedigree := ⟨hMain, hMain, hMain, hSupp, hMain, hMain⟩
def jerseySire : Pedigree := ⟨jMain, hMain, jMain, jMain, hMain, hMain⟩
-- Chapter III, point 1(a): mother and maternal grandmother supplementary, the males main.
def upgradePedigree : Pedigree := ⟨hMain, hSupp, hMain, none, hMain, hSupp⟩
-- Offspring of an upgraded female (now main) and a main-section bull.
def offspringPedigree : Pedigree := ⟨hMain, hMain, hMain, hMain, hMain, hSupp⟩

def heifer : Candidate :=
  { species := .bovine, breed := "Holstein", female := true, pedigree := fullMain,
    ownEntry := none, lineOrFamilyOf := none, damUpgraded := false,
    equineUpgradeConditions := false, pedigreeEstablished := true, identified := true,
    tradedOrEntered := false, certificate := false, fromMovedGerminalProduct := false,
    germinalCertificate := false }
def heiferSuppGm : Candidate := { heifer with pedigree := suppGrandmother }
def crossbred : Candidate := { heifer with pedigree := jerseySire }
def upgradeHeifer : Candidate := { heifer with pedigree := upgradePedigree }
def upgradeBull : Candidate := { upgradeHeifer with female := false }
def offspring : Candidate := { heifer with pedigree := offspringPedigree, damUpgraded := true }
-- An imported heifer without a zootechnical certificate, and with one.
def importNoCert : Candidate := { heifer with tradedOrEntered := true }
def importCert : Candidate := { importNoCert with certificate := true }

def plainRules : BookRules := ⟨false, [], [], false⟩
def suppRules : BookRules := ⟨true, [], [], false⟩
def endangeredRules : BookRules := ⟨true, [], [], true⟩

#guard eligibleMain plainRules heifer == true
#guard eligibleMain plainRules heiferSuppGm == false
#guard eligibleMain suppRules heiferSuppGm == false
-- Chapter III, point 2 derogation for an endangered breed.
#guard eligibleMain endangeredRules heiferSuppGm == true
#guard eligibleMain endangeredRules crossbred == false
-- Chapter III, point 1(a): upgrading needs supplementary sections and a female.
#guard eligibleMain suppRules upgradeHeifer == true
#guard eligibleMain plainRules upgradeHeifer == false
#guard eligibleMain suppRules upgradeBull == false
-- Second subparagraph: the offspring is purebred although Chapter I fails.
#guard chapterI offspring == false
#guard eligibleMain suppRules offspring == true
#guard eligibleMain plainRules importNoCert == false
#guard eligibleMain plainRules importCert == true

-- Equines: a Hanoverian foal with main-section parents and unrecorded grandparents.
def hanMain : Option BookEntry := some ⟨"Hanoverian", .main⟩
def foalPedigree : Pedigree := ⟨hanMain, hanMain, none, none, none, none⟩
def foal : Candidate :=
  { heifer with species := .equine, breed := "Hanoverian", pedigree := foalPedigree }
-- A Trakehner stallion entered in the Trakehner main section, for a Hanoverian programme that
-- admits Trakehners for cross-breeding.
def noPedigree : Pedigree := ⟨none, none, none, none, none, none⟩
def trakehnerEntry : Option BookEntry := some ⟨"Trakehner", .main⟩
def trakehner : Candidate := { foal with pedigree := noPedigree, ownEntry := trakehnerEntry }
def hanRules : BookRules := ⟨false, ["Trakehner", "Thoroughbred"], [], false⟩
-- The same foal treated as a bovine animal fails for lack of grandparents.
def foalAsBovine : Candidate := { foal with species := .bovine }

#guard eligibleMain plainRules foal == true
#guard eligibleMain plainRules foalAsBovine == false
#guard eligibleMain plainRules trakehner == false
#guard eligibleMain hanRules trakehner == true

-- Art. 18(2), Art. 16(2), Art. 20(1).
#guard refusalLawful .alreadyEnteredElsewhere == false
#guard classesCompliant true false == false
#guard classesCompliant false false == true
#guard recordableSupplementary suppRules true true true == true
#guard recordableSupplementary plainRules true true true == false

-- Annex II, Part 2: a hybrid gilt with all ascendants recorded; one with an unknown grandsire.
def pMain : Option BookEntry := some ⟨"Large White", .main⟩
def lMain : Option BookEntry := some ⟨"Landrace", .main⟩
def gilt : Pedigree := ⟨pMain, lMain, pMain, pMain, lMain, lMain⟩
def giltGap : Pedigree := ⟨pMain, lMain, none, pMain, lMain, lMain⟩
#guard registrableHybrid gilt true true true true == true
#guard registrableHybrid giltGap true true false false == false

/-! ## Acceptance for breeding (Art. 21) -/

-- A performance-tested but not genetically evaluated Holstein bull; a tested Texel ram; an
-- untested Haflinger stallion.
def testedBull : Donor := ⟨.bovine, true, false⟩
def evaluatedBull : Donor := ⟨.bovine, false, true⟩
def testedRam : Donor := ⟨.ovine, true, false⟩
def haflinger : Donor := ⟨.equine, false, false⟩

#guard semenAccepted true false testedBull == false
#guard semenAccepted true false evaluatedBull == true
#guard semenAccepted true false testedRam == true
#guard semenAccepted false false haflinger == true
#guard semenAccepted true false haflinger == false
-- Art. 21(7): a preservation programme not requiring tests.
#guard semenAccepted false true testedBull == true
#guard semenAccepted true true testedBull == false
#guard testingSemenAccepted .bovine true true == true
#guard testingSemenAccepted .equine true true == false

/-! ## Art. 25 and Annex III -/

#guard testingRules (.purebred .equine) == .breedingProgramme
#guard testingRules (.purebred .caprine) == .annexIII
-- A Holstein AI bull at 0,65 for milk; a Charolais bull at 0,28 for meat; a Simmental
-- dual-purpose bull at 0,55 for milk and 0,29 for meat; an unproven Charolais bull.
#guard reliabilityMet .dairy 6500 0 false false == true
#guard reliabilityMet .beef 0 2800 false false == false
#guard reliabilityMet .dualPurpose 5500 2900 false false == false
#guard reliabilityMet .dualPurpose 5500 3000 false false == true
#guard reliabilityMet .beef 0 2800 true false == true
#guard reliabilityMet .beef 0 2800 false true == true

/-! ## Zootechnical certificates (Art. 30) -/

#guard mayIssue (.competentAuthority false) == false
#guard mayIssue (.competentAuthority true) == true
#guard mayIssue .listedBreedingBody == true
#guard certificateRequired true false true == true
#guard certificateRequired true false false == false
#guard certificateRequired false true true == true
-- A purebred bull, tested and evaluated: results and genetic defects must be shown.
#guard indicationsComplete false false true true ⟨true, true, true⟩ == true
#guard indicationsComplete false false true true ⟨true, false, true⟩ == false
-- A hybrid boar whose programme does not require indications.
#guard indicationsComplete true false true true ⟨false, false, false⟩ == true
#guard indicationsComplete true true true false ⟨true, false, false⟩ == false

end EuLaw.Agriculture.AnimalBreeding.Tests
