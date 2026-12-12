import EuLawLean.Statistics.VocationalTraining

/-!
# Tests for Regulation 1552/2005
-/

namespace EuLaw.Statistics.VocationalTraining.Tests

open EuLaw.Time

-- Art. 16, Art. 10(1)-(3) and Art. 15(1): no spurious cycle before 2005.
#guard inForceFrom == ⟨2005, 10, 20⟩
#guard !referenceYear 2000
#guard !referenceYear 2004
#guard referenceYear 2005 && firstYearContribution 2005
#guard referenceYear 2010 && !firstYearContribution 2010
#guard referenceYear 2025 && !referenceYear 2026 && referenceYear 2030

-- Art. 4: compare the full lists independently of the NACE module. R changes meaning.
#guard minimumSections 2005 == "CDEFGHIJKO".toList
#guard minimumSections 2010 == "BCDEFGHIJKLMNRS".toList
#guard minimumSections 2025 == "BCDEFGHIJKLMNRS".toList
#guard revision 2029 == some .rev2
#guard revision 2030 == some .rev2_1
#guard minimumSections 2030 == "BCDEFGHIJKLMNOST".toList
#guard NACE.revisionFor .vocationalTraining ⟨⟨2025, 1, 1⟩, ⟨2030, 1, 4⟩, none⟩ == some .rev2

/-- Art. 2(1): an autonomous manufacturing enterprise. -/
private def factory (staff : Nat) : Candidate := ⟨true, true, true, 'C', staff⟩

-- Art. 5(1): a local site or a larger group cannot qualify on headcount alone.
#guard !statisticalUnit 2025 { factory 250 with autonomousDecisions := false }
#guard !statisticalUnit 2025 { factory 250 with smallestSuchCombination := false }
#guard !statisticalUnit 2025 (factory 9)
#guard statisticalUnit 2025 (factory 10)
#guard !statisticalUnit 2025 { factory 10 with naceSection := 'O' }
#guard statisticalUnit 2030 { factory 10 with naceSection := 'O' }
#guard statisticalUnit 2025 { factory 10 with naceSection := 'R' }
#guard !statisticalUnit 2030 { factory 10 with naceSection := 'R' }

/-- Art. 5(2): a national extension covering a nine-employee factory after both assessments. -/
private def national : Extension :=
  { nationalSizeDecision := true, sizeDistributionConsidered := true, policyNeedsConsidered := true }

-- Arts. 4 and 5(2): adding a sector and extending the size range have different effects.
#guard statisticalUnit 2025 (factory 9) national
#guard !statisticalUnit 2025 (factory 9) { national with nationalSizeDecision := false }
#guard !statisticalUnit 2025 (factory 9) { national with sizeDistributionConsidered := false }
#guard !statisticalUnit 2025 (factory 9) { national with policyNeedsConsidered := false }
#guard !statisticalUnit 2025 { factory 9 with naceSection := 'A' } national
#guard !statisticalUnit 2025 { factory 9 with naceSection := 'A' } { additionalActivity := true }
#guard statisticalUnit 2025 { factory 9 with naceSection := 'A' }
  { national with additionalActivity := true }

/-- Art. 5(2): the decision covers this factory in the Member State concerned. -/
private def extended : Extension :=
  { commissionSizeDecision := true, substantialRepresentativenessGain := true,
    substantialQualityGain := true }

#guard statisticalUnit 2025 (factory 9) extended
#guard !statisticalUnit 2025 (factory 9) { extended with commissionSizeDecision := false }
#guard !statisticalUnit 2025 (factory 9) { extended with substantialQualityGain := false }
#guard !statisticalUnit 2025 (factory 9) { extended with substantialRepresentativenessGain := false }

-- Art. 3: continuing expenditure cannot substitute for initial expenditure.
#guard (requiredFields .continuing).length == 12
#guard (requiredFields .initial).length == 2
#guard !collectionComplete (.initialParticipants :: requiredFields .continuing)
#guard collectionComplete (requiredFields .initial ++ requiredFields .continuing)

-- Art. 7(1): selection and survey year are distinct from statistical unit status.
#guard !respondent 2025 (factory 10) {} false
#guard !respondent 2026 (factory 10) {} true
#guard respondent 2025 (factory 10) {} true
#guard respondent 2025 (factory 9) extended true

-- Art. 8 and Regulation 198/2006 Annex I: an IVT-only provider is asked why it offers no CVT.
#guard asked {} .ivtPresence && !asked {} .ivtReasons
#guard asked { ivtParticipants := true } .nonProvisionReasons
#guard asked { ivtParticipants := true } .ivtReasons
#guard !asked { ivtParticipants := true } .courseCosts
#guard asked { otherCVT := true } .qualityAndDifficulties
#guard !asked { otherCVT := true } .courseParticipants
#guard asked { externalCourses := true } .courseCosts
#guard !asked { internalCourses := true } .nonProvisionReasons

/-- Arts. 6 and 7: an enterprise sample, broken down by activity and size. -/
private def sample : Survey where
  enterpriseSample := true
  reducesBurden := true
  administrativeSimplification := true
  replyModalitiesSet := true
  reflectsPopulation := true
  byActivity := some .rev2
  bySize := true

#guard sample.acceptable 2025
#guard !sample.acceptable 2030
#guard Survey.acceptable { sample with byActivity := some .rev2_1 } 2030
#guard !Survey.acceptable { sample with bySize := false } 2025
#guard Survey.acceptable { sample with supplements := [⟨true, true⟩] } 2025
#guard !Survey.acceptable { sample with supplements := [⟨true, true⟩, ⟨true, false⟩] } 2025
#guard !Survey.acceptable
  { sample with enterpriseSample := false, supplements := [⟨true, true⟩] } 2025
#guard !Survey.acceptable { sample with reducesBurden := false } 2025
#guard !Survey.acceptable { sample with administrativeSimplification := false } 2025
#guard !Survey.acceptable { sample with replyModalitiesSet := false } 2025
#guard replyMeetsRequest ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ true true
#guard !replyMeetsRequest ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ true true

-- Art. 7 and Regulation 198/2006 Annex II: persons employed and the population boundary.
#guard sizeStratum 49999999 9 == none
#guard sizeStratum 49999999 10 == some 10
#guard sizeStratum 49999999 49 == some 10
#guard sizeStratum 49999999 50 == some 50
#guard sizeStratum 49999999 250 == some 250
#guard sizeStratum 50000000 19 == some 10
#guard sizeStratum 50000000 20 == some 20
#guard sizeStratum 50000000 499 == some 250
#guard sizeStratum 50000000 500 == some 500
#guard sizeStratum 50000000 999 == some 500
#guard sizeStratum 50000000 1000 == some 1000

-- Art. 11(4) and Art. 9(2): both deadlines measured from 31 December.
#guard deadline [] 2025 .data == (Date.mk 2027 6 30).toDays
#guard deadline [] 2025 .quality == (Date.mk 2027 9 30).toDays
-- Saturday and Sunday, respectively, in 2007. Add a Monday holiday to the first case.
#guard deadline [] 2005 .data == (Date.mk 2007 7 2).toDays
#guard deadline [⟨2007, 7, 2⟩] 2005 .data == (Date.mk 2007 7 3).toDays
#guard deadline [] 2005 .quality == (Date.mk 2007 10 1).toDays

/-- Art. 11(2)-(4): enterprise data with indirect identification and confidentiality assessed. -/
private def file : Microdata := ⟨{ otherMeans := true }, true, true, true, true, true, true⟩

#guard file.acceptable [] 2025 ⟨2027, 6, 30⟩
#guard !file.acceptable [] 2025 ⟨2027, 7, 1⟩
#guard !Microdata.acceptable { file with electronic := false } [] 2025 ⟨2027, 6, 30⟩
#guard !Microdata.acceptable { file with correct := false } [] 2025 ⟨2027, 6, 30⟩
#guard !Microdata.acceptable { file with confidentialityRespected := false } [] 2025 ⟨2027, 6, 30⟩
#guard !Microdata.acceptable { file with identifiers := { name := true } } [] 2025 ⟨2027, 6, 30⟩
#guard qualityReport [] 2025 ⟨2027, 9, 30⟩ true true true
#guard !qualityReport [] 2025 ⟨2027, 9, 30⟩ true true false
#guard !qualityReport [] 2025 ⟨2027, 10, 1⟩ true false false
#guard implementationReport ⟨2010, 10, 20⟩ true true true
#guard !implementationReport ⟨2010, 10, 21⟩ true true true

end EuLaw.Statistics.VocationalTraining.Tests
