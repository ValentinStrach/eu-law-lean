import EuLawLean.Food.VetResidues

/-!
# Tests for Regulation (EC) No 470/2009 (residues of pharmacologically active substances)

Realistic cases for Arts. 1, 2, 3, 5, 8 to 11, 14 to 19 and 22 to 32. Concentrations are
illustrative values in ng/kg, not figures read from the classification or RPA regulations.
-/

namespace EuLaw.Food.VetResiduesTests

open EuLaw.Time EuLaw.Food.VetResidues

-- Art. 32, Art. 10(1)(a)(ii), Art. 27(1), Art. 28(1): the dates of the Regulation.
#guard inForce == ⟨2009, 7, 6⟩
#guard incorporationDeadline == ⟨2009, 9, 4⟩ && reportDue == ⟨2014, 7, 6⟩
#guard decide (inForce < incorporationDeadline) && decide (incorporationDeadline < reportDue)

-- Art. 29: the old annexes applied until the Art. 27(1) regulation entered into force (here an
-- illustrative date of entry into force).
def art27RegInForce : Date := ⟨2010, 2, 1⟩
#guard annexes2377Apply ⟨2010, 1, 15⟩ art27RegInForce && !annexes2377Apply ⟨2010, 3, 1⟩ art27RegInForce

-- Art. 31 with Regulation 2026/2648: the Agency's task rests on Regulation 726/2004 until
-- 23 December 2028, then on Art. 144(1)(b) of Regulation 2026/2648.
#guard agencyTaskBasis ⟨2026, 12, 11⟩ == .reg726Art57
#guard agencyTaskBasis ⟨2028, 12, 23⟩ == .reg726Art57
#guard agencyTaskBasis ⟨2028, 12, 24⟩ == .reg2648Art144

-- Art. 1(2): vaccine antigens and environmental contaminants are outside the Regulation.
#guard inScope .pharmacologicallyActive && !inScope .immunologicalPrinciple && !inScope .contaminant

-- Art. 2(a): units.
#guard mgPerKg 1 == ugPerKg 1000 && ugPerKg 100 == 100000

-- Art. 2(b): a dairy herd kept for milk is food-producing; a pet rabbit is not.
#guard foodProducing [.kept] true && !foodProducing [.kept] false

-- Art. 3: an opinion is needed unless the Codex route applies; only the (intending)
-- applicant or the holder applies.
#guard opinionRequired true false && !opinionRequired true true && !opinionRequired false false
#guard Applicant.mayApply .intendingApplicant && Applicant.mayApply .maHolder && !Applicant.mayApply .other

-- Arts. 7 and 14: four opinions on four substances.
def fullDossier : OpinionFacts :=
  { anyPresenceHazard := false, finalConclusion := true, mrlNecessary := true,
    safeLimitIdentifiable := true, hazardAtProposedLevel := false, proposedLimit := ugPerKg 100 }
def genotoxic : OpinionFacts := { fullDossier with anyPresenceHazard := true }
def noConclusion : OpinionFacts := { fullDossier with finalConclusion := false }
def lowToxicity : OpinionFacts := { fullDossier with mrlNecessary := false }
def incomplete : OpinionFacts := { fullDossier with safeLimitIdentifiable := false }
def incompleteHazard : OpinionFacts :=
  { fullDossier with safeLimitIdentifiable := false, hazardAtProposedLevel := true }
def provEnd : Date := ⟨2031, 3, 1⟩
#guard recommend fullDossier provEnd == some (.mrl 100000)
#guard recommend genotoxic provEnd == some .prohibited
#guard recommend noConclusion provEnd == some .prohibited
#guard recommend lowToxicity provEnd == some .noMrlRequired
#guard recommend incomplete provEnd == some (.provisional 100000 provEnd)
#guard recommend incompleteHazard provEnd == none

-- Art. 14(3)(b): a Codex MRL needs the decision, no Union objection and the data beforehand.
#guard codexMrl true true true && !codexMrl true true false && !codexMrl true false true

-- Art. 14(4): five years, then one extension of at most two years for studies in progress.
def prov : ProvisionalPeriod :=
  { start := ⟨2026, 3, 1⟩, firstEnd := ⟨2031, 3, 1⟩, extendedEnd := none, studiesInProgress := true }
def provExt : ProvisionalPeriod := { prov with extendedEnd := some ⟨2033, 3, 1⟩ }
def provTooLong : ProvisionalPeriod := { prov with firstEnd := ⟨2031, 3, 2⟩ }
def provExtTooLong : ProvisionalPeriod := { prov with extendedEnd := some ⟨2033, 3, 2⟩ }
def provExtNoStudies : ProvisionalPeriod := { provExt with studiesInProgress := false }
#guard prov.valid && provExt.valid && provExt.ends == ⟨2033, 3, 1⟩
#guard !provTooLong.valid && !provExtTooLong.valid && !provExtNoStudies.valid

-- Art. 8(2): a valid application received on 2 March 2026: opinion by 28 September 2026, or by
-- 27 December 2026 after a 90-day clock-stop. Art. 15(3): 120 days if accelerated.
#guard opinionDue ⟨2026, 3, 2⟩ false 0 == ⟨2026, 9, 28⟩
#guard opinionDue ⟨2026, 3, 2⟩ false 90 == ⟨2026, 12, 27⟩
#guard opinionDue ⟨2026, 3, 2⟩ true 0 == ⟨2026, 6, 30⟩

-- Art. 8(3): opinion received on 1 October 2026: notice by 16 October, grounds by
-- 30 November; a late notice is inadmissible. Art. 8(4): forwarded within 15 days.
def reexOk : Reexamination := ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 16⟩, ⟨2026, 11, 30⟩⟩
def reexLate : Reexamination := ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 17⟩, ⟨2026, 11, 20⟩⟩
#guard reexOk.admissible && !reexLate.admissible
#guard finalOpinionDue ⟨2026, 11, 30⟩ == ⟨2027, 1, 29⟩ && forwardDue ⟨2027, 1, 29⟩ == ⟨2027, 2, 13⟩

-- Art. 9(1): a breeders' association may ask for a cascade substance for goats (minor
-- species), not for a substance authorised in a third country; nobody may once an Art. 3
-- application exists.
#guard mayRequestArt9 .interestedParty .cascade true false
#guard !mayRequestArt9 .interestedParty .thirdCountry true false
#guard mayRequestArt9 .memberState .thirdCountry false false && !mayRequestArt9 .commission .cascade false true

-- Art. 11 and Art. 15(1): review and accelerated procedure.
#guard mayRequestReview .art3Applicant true && !mayRequestReview .art3Applicant false
#guard !mayRequestReview .interestedParty true
#guard mayAskAccelerated .memberState true && !mayAskAccelerated .commission false

-- Art. 10(1): biocide dossiers accepted before 6 July 2009 follow Art. 9; later ones Art. 8.
#guard biocideRoute (.dossierAccepted ⟨2009, 7, 5⟩) == .art9
#guard biocideRoute (.dossierAccepted ⟨2009, 7, 6⟩) == .art8
#guard biocideRoute .tenYearProgramme == .art9 && biocideRoute .other == .art8

-- Art. 17: draft within 30 days of the opinion; adoption 30 (accelerated 15) days after the
-- committee procedure; a divergent draft needs reasons.
#guard draftDue ⟨2027, 2, 13⟩ == ⟨2027, 3, 15⟩
#guard adoptionDue ⟨2027, 5, 10⟩ false == ⟨2027, 6, 9⟩ && adoptionDue ⟨2027, 5, 10⟩ true == ⟨2027, 5, 25⟩
#guard draftCompliant false false && !draftCompliant true false && draftCompliant true true

-- Art. 5: an MRL set for bovine muscle and milk and for porcine muscle; candidates for bovine
-- liver.
def existingMrls : List (Species × Foodstuff × Nat) :=
  [(.cattle, .muscle, ugPerKg 100), (.cattle, .milk, ugPerKg 50), (.pig, .muscle, ugPerKg 100)]
#guard extrapolationCandidates existingMrls (.cattle, .liver) ==
  [(.sameSpeciesOtherFoodstuff, 100000), (.sameSpeciesOtherFoodstuff, 50000), (.otherSpecies, 100000)]
#guard extrapolationCandidates existingMrls (.cattle, .muscle) ==
  [(.sameSpeciesOtherFoodstuff, 50000), (.otherSpecies, 100000)]

-- Art. 27(2): extrapolation request for an old Regulation 2377/90 substance.
#guard mayRequestExtrapolation .memberState true && !mayRequestExtrapolation .interestedParty true

-- Art. 16: an allowed substance used under the veterinary medicines rules; a prohibited
-- substance outside a trial; an accepted trial with safe residues; a hormone ban (Art. 1(3)).
def treat : Administration :=
  { classification := some (.mrl 100000), inAccordanceWithVmpLaw := true,
    acceptedClinicalTrial := false, trialResiduesHazard := false }
#guard mayAdminister treat
#guard !mayAdminister { treat with classification := some .prohibited }
#guard !mayAdminister { treat with classification := none }
#guard mayAdminister { treat with classification := none, acceptedClinicalTrial := true }
#guard !mayAdminister { treat with classification := none, acceptedClinicalTrial := true, trialResiduesHazard := true }
#guard !mayAdminister { treat with hormoneBan := true }

-- Art. 16 with Art. 5(5) of Regulation 2019/6: grantable only with an allowed substance.
#guard EuLaw.Health.VeterinaryMedicines.grantable (maFacts false true (some .noMrlRequired))
#guard !EuLaw.Health.VeterinaryMedicines.grantable (maFacts false true none)

-- Arts. 18 and 19: an RPA only for unallowed substances, not below the quantifiable level.
#guard rpaPermitted (some .prohibited) && rpaPermitted none && !rpaPermitted (some (.mrl 1000))
#guard (⟨150, true, 100⟩ : RpaBasis).wellFounded && !(⟨50, true, 100⟩ : RpaBasis).wellFounded
#guard !(⟨150, false, 100⟩ : RpaBasis).wellFounded
#guard efsaRpaOpinionDue ⟨2026, 3, 2⟩ == ⟨2026, 9, 28⟩

-- Art. 23: an antibiotic classified for bovine muscle and milk only.
def antibiotic : List Entry :=
  [⟨some .cattle, some .muscle, .mrl (ugPerKg 100)⟩, ⟨some .cattle, some .milk, .mrl (ugPerKg 50)⟩]
def sampled : Date := ⟨2026, 11, 2⟩
def milkSample (l : Nat) : Finding := ⟨classificationFor antibiotic .cattle .milk sampled, none, l⟩
def pigSample (l : Nat) : Finding := ⟨classificationFor antibiotic .pig .muscle sampled, none, l⟩
#guard !nonCompliant (milkSample 40000) && !nonCompliant (milkSample 50000)
#guard nonCompliant (milkSample 50001)
-- Not classified for pig muscle: any residue is non-compliant (Art. 23(b)).
#guard nonCompliant (pigSample 1) && !nonCompliant (pigSample 0)

-- Art. 23(b) and Art. 24(1): a prohibited substance with an RPA of 0.15 µg/kg.
def prohibitedFinding (l : Nat) : Finding := ⟨some .prohibited, some 150, l⟩
#guard !nonCompliant (prohibitedFinding 100) && investigationRequired (prohibitedFinding 100)
#guard nonCompliant (prohibitedFinding 150) && !investigationRequired (prohibitedFinding 150)
#guard nonCompliant (prohibitedFinding 300)
#guard !nonCompliant (prohibitedFinding 0) && !investigationRequired (prohibitedFinding 0)

-- Art. 14(4) with Art. 23: a provisional MRL that lapsed on 31 December 2025.
def provisionalEntry : List Entry := [⟨none, none, .provisional (ugPerKg 10) ⟨2025, 12, 31⟩⟩]
#guard !nonCompliant ⟨classificationFor provisionalEntry .chicken .eggs ⟨2025, 12, 31⟩, none, 5000⟩
#guard nonCompliant ⟨classificationFor provisionalEntry .chicken .eggs ⟨2026, 1, 1⟩, none, 5000⟩

-- Counterexample: the same residue of 50 µg/kg is non-compliant under an MRL of 40 µg/kg but
-- compliant for a substance with no MRL required (Art. 14(2)(c)).
#guard nonCompliant ⟨some (.mrl (ugPerKg 40)), none, ugPerKg 50⟩
#guard !nonCompliant ⟨some .noMrlRequired, none, ugPerKg 50⟩

-- Art. 22: a Member State may refuse a lot only if one finding is non-compliant.
#guard !nationalRestrictionAllowed [milkSample 40000, prohibitedFinding 100]
#guard nationalRestrictionAllowed [milkSample 40000, prohibitedFinding 150]

-- Art. 24(2): a recurrent pattern of findings from the same origin is reported.
#guard mustRecordAndInform true true && !mustRecordAndInform false true && !mustRecordAndInform true false

-- Non-vacuity of the proved properties: the full dossier gives an allowed classification.
#guard isAllowed (recommend fullDossier provEnd)

end EuLaw.Food.VetResiduesTests
