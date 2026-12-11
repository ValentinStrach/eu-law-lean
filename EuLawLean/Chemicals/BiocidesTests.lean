import EuLawLean.Chemicals.Biocides

/-!
# Biocidal Products Regulation (EU) No 528/2012: tests

The substances, products and dates below are invented for illustration; the product-types,
the time limits and the periods are those of the consolidated text 02012R0528-20261123.
Weekdays were checked against the calendar (2027-01-17 is a Sunday, 2026-12-25 a Friday).
-/

namespace EuLaw.Chemicals.Biocides.Tests

open EuLaw.Time EuLaw.Chemicals.Biocides

/-! ## Annex V -/

-- Wood preservatives are product-type 8, in main group 2 (preservatives).
#guard ProductType.pt8.number == 8
#guard ProductType.pt8.mainGroup == .preservatives
#guard ProductType.pt8.title == "Wood preservatives"
-- Rodenticides (14) are pest control; antifouling (21) and embalming fluids (22) are "other".
#guard ProductType.pt14.mainGroup == .pestControl
#guard ProductType.pt21.mainGroup == .other
#guard ProductType.pt22.mainGroup == .other
-- Drinking water (5) is the last disinfectant type; storage preservatives (6) the first
-- preservative type.
#guard ProductType.pt5.mainGroup == .disinfectants
#guard ProductType.pt6.mainGroup == .preservatives
#guard ProductType.ofNumber 19 == some .pt19
#guard ProductType.ofNumber 23 == none
#guard ProductType.ofNumber 0 == none

/-! ## Art. 2: scope -/

-- A surface disinfectant: in scope.
#guard applies {}
-- A disinfectant that is a medical device, used only for medical device purposes: out.
def deviceOnly : ScopeFacts := { otherInstrument := some .medicalDevices }
#guard !applies deviceOnly
-- The same product also marketed for disinfecting floors (a purpose the device rules do
-- not address): the Regulation also applies (Art. 2(2) second subparagraph).
def deviceAndFloors : ScopeFacts := { deviceOnly with purposeNotAddressed := true }
#guard applies deviceAndFloors
-- A plant protection product under Regulation 1107/2009: out.
def ppp : ScopeFacts := { otherInstrument := some .plantProtection }
#guard !applies ppp
-- Garlic used as a repellent (food): out under Art. 2(5)(a).
def garlic : ScopeFacts := { foodOrFeedRepellent := true }
#guard !applies garlic
-- A military antifouling coating exempted by a Member State under Art. 2(8): out.
def navy : ScopeFacts := { defenceExemption := true }
#guard !applies navy

/-! ## Arts. 4, 5 and 10: approval -/

-- An ordinary insecticide active substance with no hazard of Art. 5 or 10.
def ordinary : Substance := { name := "substance A", isNew := true }
#guard approvable ordinary
#guard !candidateForSubstitution ordinary
#guard maxInitialYears ordinary == 10
#guard approvalLawful ordinary 10
#guard !approvalLawful ordinary 11
#guard maxRenewalYears ordinary == 15
#guard renewalLawful ordinary 15
#guard !renewalLawful ordinary 16

-- A respiratory sensitiser (Art. 10(1)(b)): candidate for substitution, seven years.
def sensitiser : Substance :=
  { name := "substance B", hazards := { respiratorySensitiser := true } }
#guard approvable sensitiser
#guard candidateForSubstitution sensitiser
#guard maxInitialYears sensitiser == 7
#guard !approvalLawful sensitiser 8
#guard maxRenewalYears sensitiser == 7

-- A wood preservative classified Carc. 1B, without any Art. 5(2) condition: not approved.
def carcNoDerogation : Substance :=
  { name := "substance C", hazards := { carcinogen1AB := true } }
#guard carcNoDerogation.hazards.meetsExclusion
#guard !approvable carcNoDerogation
#guard !approvalLawful carcNoDerogation 5

-- The same substance, essential to control a serious danger (Art. 5(2)(b)): approvable for
-- five years at most, and a candidate for substitution (Art. 10(1)(a)).
def carcEssential : Substance := { carcNoDerogation with derogation := { essential := true } }
#guard approvable carcEssential
#guard candidateForSubstitution carcEssential
#guard maxInitialYears carcEssential == 5
#guard approvalLawful carcEssential 5
#guard !approvalLawful carcEssential 6
#guard maxRenewalYears carcEssential == 7

-- A PBT substance with negligible exposure in closed systems (Art. 5(2)(a)).
def pbtClosed : Substance :=
  { name := "substance D", hazards := { pbtOrVpvb := true },
    derogation := { negligibleRisk := true } }
#guard approvable pbtClosed
#guard maxInitialYears pbtClosed == 5

-- No product with the substance can meet Art. 19(1)(b): not approved (Art. 4(1)).
def ineffective : Substance := { name := "substance E", productMeetsArt19 := false }
#guard !approvable ineffective
-- Data not submitted within the prescribed period: not approved (Art. 9(1)(b)).
def late : Substance := { name := "substance F", dataInTime := false }
#guard !approvable late

-- Expiry dates: 10 years from 1 March 2026; 5 years from 15 July 2026.
#guard approvalExpiry ⟨2026, 3, 1⟩ 10 == ⟨2036, 3, 1⟩
#guard approvalExpiry ⟨2026, 7, 15⟩ 5 == ⟨2031, 7, 15⟩

-- Renewal application at least 550 days before expiry on 1 March 2036: by 29 August 2034.
#guard renewalApplicationLatest [⟨2036, 3, 1⟩] == some ⟨2034, 8, 29⟩
-- Two product-types expiring on different dates: the earliest counts (Art. 13(1)).
#guard renewalApplicationLatest [⟨2038, 1, 1⟩, ⟨2036, 3, 1⟩] == some ⟨2034, 8, 29⟩
#guard renewalApplicationLatest [] == none

/-! ## Time limits -/

-- Validation on Saturday 17 January 2026: 365 days end on Sunday 17 January 2027, carried to
-- Monday 18 January 2027 (Reg. 1182/71 Art. 3(4)).
#guard deadlineDate [] ⟨2026, 1, 17⟩ 365 == ⟨2027, 1, 18⟩
#guard Date.ofDays (evaluationDeadline [] ⟨2026, 1, 15⟩ 0) == ⟨2027, 1, 15⟩
-- A 100-day suspension moves the evaluation of a 1 June 2026 validation to 9 September 2027.
#guard Date.ofDays (evaluationDeadline [] ⟨2026, 6, 1⟩ 100) == ⟨2027, 9, 9⟩
#guard suspensionAllowed 180 false
#guard !suspensionAllowed 181 false
#guard suspensionAllowed 240 true
-- The Agency opinion: 270 days after conclusions of 4 March 2026, on 29 November 2026,
-- a Sunday, carried to Monday 30 November 2026.
#guard Date.ofDays (agencyOpinionDeadline [] ⟨2026, 3, 4⟩) == ⟨2026, 11, 30⟩
#guard approvalNominalDays == 665
#guard renewalNominalDays == 270

/-! ## Products -/

#guard maxAuthorisationYears false == 10
#guard maxAuthorisationYears true == 5
#guard mayMakeAvailable false true
#guard !mayMakeAvailable false false

-- A household insecticide classified Acute Tox. 3 (oral): not for the general public.
def acuteTox : ProductHazards := { acuteToxic := true }
#guard !generalPublicAllowed acuteTox true
-- An antifouling paint containing a vPvB substance: general public only under Art. 19(5).
def vpvbPaint : ProductHazards := { pbtOrVpvb := true }
#guard generalPublicAllowed vpvbPaint true
#guard !generalPublicAllowed vpvbPaint false
#guard generalPublicAllowed {} false

-- Comparative assessment: a safer alternative but too little chemical diversity.
#guard !mustProhibitOrRestrict ⟨true, false⟩
#guard mustProhibitOrRestrict ⟨true, true⟩
-- Prohibition decided on 1 June 2026: effective 1 June 2030, unless the approval of the
-- candidate expires earlier (31 December 2028).
#guard substitutionEffect ⟨2026, 6, 1⟩ ⟨2032, 1, 1⟩ == ⟨2030, 6, 1⟩
#guard substitutionEffect ⟨2026, 6, 1⟩ ⟨2028, 12, 31⟩ == ⟨2028, 12, 31⟩

-- Simplified procedure: a lactic acid hand gel (actives in Annex I, no concern, no nano).
def gel : SimplifiedFacts := { allActivesInAnnexI := true }
#guard simplifiedEligible gel
def gelNano : SimplifiedFacts := { gel with nanomaterial := true }
#guard !simplifiedEligible gelNano
def gelPPE : SimplifiedFacts := { gel with needsPPE := true }
#guard !simplifiedEligible gelPPE
-- Accepted on 15 April 2026: authorised by 14 July 2026 (Art. 26(3)).
#guard Date.ofDays (simplifiedDeadline [] ⟨2026, 4, 15⟩) == ⟨2026, 7, 14⟩
-- Placing on the Belgian market on 1 October 2026: notify by 1 September 2026 (Art. 27(1)).
#guard latestNotification ⟨2026, 10, 1⟩ == ⟨2026, 9, 1⟩

-- Mutual recognition in sequence accepted on Monday 2 February 2026: validation by
-- 4 March, agreement by 2 June, authorisation by 2 July 2026.
#guard Date.ofDays (mrSequenceLatest [] ⟨2026, 2, 2⟩) == ⟨2026, 7, 2⟩
#guard Route.mutualSequence.nominalDays == 150
#guard Route.union.nominalDays == 575

-- Animal welfare refusal (Art. 37(4)): avicides yes, rodenticides no.
#guard animalWelfareRefusal .pt15
#guard !animalWelfareRefusal .pt14

/-! ## Union authorisation (Art. 42) -/

-- An insecticide (PT 18) with existing substances: eligible from 1 September 2013.
def insecticide : UnionFacts := { productType := .pt18 }
#guard unionEligible insecticide ⟨2013, 9, 1⟩
#guard !unionEligible insecticide ⟨2013, 8, 31⟩
-- A PT 2 disinfectant: only from 1 January 2017.
def pt2 : UnionFacts := { productType := .pt2 }
#guard !unionEligible pt2 ⟨2016, 12, 31⟩
#guard unionEligible pt2 ⟨2017, 1, 1⟩
-- The same PT 2 product with a new active substance: from 1 September 2013.
def pt2New : UnionFacts := { pt2 with containsNewActive := true }
#guard unionEligible pt2New ⟨2014, 1, 1⟩
-- A wood preservative (PT 8): from 1 January 2020.
def wood : UnionFacts := { productType := .pt8 }
#guard !unionEligible wood ⟨2019, 12, 31⟩
#guard unionEligible wood ⟨2026, 12, 11⟩
-- A rodenticide (PT 14) or an antifouling product (PT 21): never.
def rodenticide : UnionFacts := { productType := .pt14 }
#guard !unionEligible rodenticide ⟨2026, 12, 11⟩
def antifouling : UnionFacts := { productType := .pt21 }
#guard !unionEligible antifouling ⟨2026, 12, 11⟩
-- A wood preservative with a substance approved under Art. 5(2): never.
def woodCarc : UnionFacts := { wood with containsArt5Substance := true }
#guard !unionEligible woodCarc ⟨2026, 12, 11⟩
-- No similar conditions of use across the Union: no.
def woodLocal : UnionFacts := { wood with similarConditions := false }
#guard !unionEligible woodLocal ⟨2026, 12, 11⟩

/-! ## Parallel trade (Art. 53) -/

def sameProduct : IdentityFacts := ⟨true, true, true, true⟩
#guard identical sameProduct
def otherPerfume : IdentityFacts := { sameProduct with sameNonActives := false }
#guard !identical otherPerfume
-- Fees received on Friday 20 November 2026: permit by Tuesday 19 January 2027.
#guard Date.ofDays (parallelTradeDeadline [] ⟨2026, 11, 20⟩) == ⟨2027, 1, 19⟩
#guard permitValid ⟨2030, 5, 1⟩ ⟨2030, 5, 1⟩
#guard !permitValid ⟨2030, 5, 1⟩ ⟨2030, 5, 2⟩

/-! ## Treated articles (Art. 58) -/

def unionList : List ListEntry := [⟨"substance A", .pt9⟩, ⟨"substance B", .pt18⟩]
def annexI : List String := ["lactic acid"]

-- A sports shirt treated with substance A (approved for PT 9 fibres): allowed.
def shirt : TreatedArticle := { actives := [("substance A", .pt9)], biocidalClaim := true }
#guard treatedArticleAllowed unionList annexI shirt
-- The same shirt treated with substance B, approved only for PT 18: not allowed.
def shirtB : TreatedArticle := { actives := [("substance B", .pt9)] }
#guard !treatedArticleAllowed unionList annexI shirtB
-- A cutting board with an Annex I substance: allowed.
def board : TreatedArticle := { actives := [("lactic acid", .pt4)] }
#guard treatedArticleAllowed unionList annexI board
-- One unapproved substance among several: not allowed.
def mixed : TreatedArticle := { actives := [("substance A", .pt9), ("substance Z", .pt9)] }
#guard !treatedArticleAllowed unionList annexI mixed
-- Goods only in a fumigated container, no residues: outside Art. 58.
def fumigated : TreatedArticle := { actives := [("substance Z", .pt18)], onlyPremisesTreatment := true }
#guard treatedArticleAllowed unionList annexI fumigated

-- The shirt claims "antibacterial": label with statement, property, names, instructions.
#guard labelRequired shirt
#guard labelItems shirt true == [.incorporatesBiocides, .biocidalProperty, .activeSubstanceNames, .instructionsForUse]
-- With nanosilver the nanomaterial names are added.
def nanoShirt : TreatedArticle := { shirt with containsNano := true }
#guard (labelItems nanoShirt false).length == 4
-- No claim and no condition: no label under Art. 58(3).
#guard !labelRequired board
#guard labelItems board true == []
-- Consumer request on Friday 4 December 2026: answer by Monday 18 January 2027.
#guard Date.ofDays (consumerInfoDeadline [] ⟨2026, 12, 4⟩) == ⟨2027, 1, 18⟩
-- Request on 10 November 2026: 45 days end on Friday 25 December 2026, a holiday, so the
-- answer is due on Monday 28 December 2026.
#guard Date.ofDays (consumerInfoDeadline [⟨2026, 12, 25⟩] ⟨2026, 11, 10⟩) == ⟨2026, 12, 28⟩

/-! ## Data protection and sharing (Arts. 59 to 63) -/

-- Approval decision on 15 March 2026 for a new active substance: protection runs from
-- 1 April 2026 for 15 years, to Monday 1 April 2041.
#guard firstOfNextMonth ⟨2026, 3, 15⟩ == ⟨2026, 4, 1⟩
#guard firstOfNextMonth ⟨2026, 12, 3⟩ == ⟨2027, 1, 1⟩
#guard Date.ofDays (protectionEnd [] .newSubstance ⟨2026, 3, 15⟩) == ⟨2041, 4, 1⟩
#guard Date.ofDays (protectionEnd [] .existingSubstance ⟨2026, 3, 15⟩) == ⟨2036, 4, 1⟩
#guard Date.ofDays (protectionEnd [] .substanceRenewalOrReview ⟨2026, 3, 15⟩) == ⟨2031, 4, 1⟩
-- A subsequent applicant without a letter of access: on 1 April 2036 still protected, on
-- 2 April 2036 free to rely on existing-substance data.
#guard !mayUseData false (protectionEnd [] .existingSubstance ⟨2026, 3, 15⟩) ⟨2036, 4, 1⟩
#guard mayUseData false (protectionEnd [] .existingSubstance ⟨2026, 3, 15⟩) ⟨2036, 4, 2⟩
#guard mayUseData true (protectionEnd [] .newSubstance ⟨2026, 3, 15⟩) ⟨2027, 1, 1⟩
#guard protectedOn (protectionEnd [] .existingSubstance ⟨2026, 3, 15⟩) ⟨2036, 4, 1⟩
#guard !protectedOn (protectionEnd [] .existingSubstance ⟨2026, 3, 15⟩) ⟨2036, 4, 2⟩

def letter : LetterOfAccess := ⟨"Owner Ltd", "Newcomer SA", "substance A", ⟨2026, 5, 1⟩, ["study 1"]⟩
#guard letter.complete
def letterEmpty : LetterOfAccess := { letter with data := [] }
#guard !letterEmpty.complete

#guard requestMandatory true
#guard !requestMandatory false
-- Names received on 31 January 2026: the Agency may be informed from 28 February 2026.
#guard earliestAgencyReferral ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard agencyPermission true true true
#guard !agencyPermission false true true

/-! ## Art. 95(5) -/

-- Decision in May 2016: protection ended on 31 December 2025.
#guard reviewProtectionEnd (some ⟨2016, 5, 1⟩) == some ⟨2025, 12, 31⟩
-- Decision on 7 June 2018 itself: still 31 December 2025.
#guard reviewProtectionEnd (some ⟨2018, 6, 7⟩) == some ⟨2025, 12, 31⟩
-- Decision in 2019, or none yet: 31 December 2030.
#guard reviewProtectionEnd (some ⟨2019, 2, 1⟩) == some ⟨2030, 12, 31⟩
#guard reviewProtectionEnd none == some ⟨2030, 12, 31⟩
-- Decision before 1 September 2013: Art. 95(5) does not apply.
#guard reviewProtectionEnd (some ⟨2012, 2, 1⟩) == none
#guard compensationPeriod ⟨2026, 3, 1⟩
#guard !compensationPeriod ⟨2026, 6, 16⟩

/-! ## Non-vacuity and counterexamples -/

/-- Witness for Art. 5(2): a substance meeting an exclusion criterion can be lawfully approved,
    for five years but not six. -/
theorem exclusion_witness :
    carcEssential.hazards.meetsExclusion = true ∧ approvalLawful carcEssential 5 = true ∧
      approvalLawful carcEssential 6 = false := by decide

/-- Counterexample for Art. 10(4): being a candidate for substitution does not imply meeting
    an exclusion criterion. -/
theorem candidate_not_exclusion :
    candidateForSubstitution sensitiser = true ∧ sensitiser.hazards.meetsExclusion = false := by
  decide

end EuLaw.Chemicals.Biocides.Tests
