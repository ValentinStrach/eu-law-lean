import EuLawLean.Food.ZoonosesMonitoring

/-!
# Tests for the Zoonoses Monitoring Directive 2003/99/EC

Realistic cases for Arts. 1 to 10, 12 to 15 and 17 and Annexes I to IV.
-/

namespace EuLaw.Food.ZoonosesMonitoringTests

open EuLaw.Time EuLaw.Institutions EuLaw.Food EuLaw.Food.ZoonosesMonitoring

-- Art. 17, Art. 14(1), Art. 15: in force 12 December 2003, transposition 12 April 2004,
-- application and repeal of Directive 92/117 on 12 June 2004.
#guard entryIntoForce == ⟨2003, 12, 12⟩
#guard decide (entryIntoForce < transposition) && decide (transposition < application)
#guard repeal92_117 == application

-- Art. 2(2)(d): a wedding dinner with 14 guests ill after a tiramisu with raw eggs.
def weddingDinner : CaseFacts := ⟨14, 0, .linked⟩
#guard isOutbreak weddingDinner
-- Two listeriosis cases with no food source in common are not a food-borne outbreak.
def unrelatedCases : CaseFacts := ⟨2, 0, .notLinked⟩
#guard !isOutbreak unrelatedCases
-- One botulism case where none was expected, probably linked to home-canned food: outbreak.
#guard isOutbreak ⟨1, 0, .probablyLinked⟩
-- One case among the five expected for the season: no outbreak.
#guard !isOutbreak ⟨1, 5, .probablyLinked⟩

-- Art. 3(2): one authority, notified; three authorities without a contact point.
def singleAuthority : Designation := ⟨1, true, false, false⟩
def threeAuthorities : Designation := ⟨3, true, false, true⟩
def threeWithContact : Designation := ⟨3, true, true, true⟩
#guard singleAuthority.compliant
#guard !threeAuthorities.compliant
#guard threeWithContact.compliant
#guard !(Designation.compliant ⟨0, true, false, false⟩)

-- Art. 3(3), (4): cooperation with all five partners and training.
def fullOrganisation : Organisation := ⟨threeWithContact, partners, true⟩
def noFeedCooperation : Organisation :=
  ⟨threeWithContact, [.animalHealth, .foodHygiene, .communicableDiseaseNetwork, .otherConcerned], true⟩
#guard fullOrganisation.compliant
#guard !noFeedCooperation.compliant

-- Art. 4(3) and Annex I: Listeria and VTEC are always monitored; rabies, hepatitis A and an
-- emerging agent only where the situation warrants it.
#guard mustMonitor .listeriosis false && mustMonitor .verotoxigenicEColi false
#guard !mustMonitor .rabies false && mustMonitor .rabies true
#guard !mustMonitor .hepatitisA false
#guard !mustMonitor (.other "Q fever") false && mustMonitor (.other "Q fever") true
#guard Agent.tuberculosisBovis.inPartA && !Agent.tuberculosisOther.inPartA
#guard partA.length == 8 && partBNamed.length == 16
-- Art. 4(6): Part A takes priority over Part B.
#guard priorityOver .salmonellosis .yersiniosis && !priorityOver .yersiniosis .salmonellosis
-- Art. 4(2): monitoring at slaughter-level food and at the farm.
#guard stagesValid [.primaryProduction, .foodAndFeed] && !stagesValid []

-- Arts. 4(4), 5(1), 11, 12: procedures.
#guard Measure.amendAnnexI.procedure == .urgency
#guard Measure.amendAnnexIIIorIV.procedure == .withScrutiny
#guard Measure.resistanceRules.procedure == .regulatory && Measure.resistanceRules.mandatory
#guard !Measure.designateCommunityLab.mandatory && Measure.communityLabTasks.mandatory
#guard councilPeriodMonths == 3
-- Art. 13: EFSA before an Annex II change; for report formats only if the impact is significant.
#guard efsaConsultationRequired .amendAnnexII false
#guard !efsaConsultationRequired .reportAssessmentRules false
#guard efsaConsultationRequired .reportAssessmentRules true

-- Art. 5 and Annex III: a baseline survey of Salmonella in slaughter pigs.
def pigBaseline : Programme :=
  ⟨true, true, .withScrutiny, characteristics, [.slaughterPigs, .breedingPigs]⟩
#guard pigBaseline.lawful
#guard !(Programme.lawful { pigBaseline with routineInsufficient := false })
#guard !(Programme.lawful { pigBaseline with procedure := .regulatory })
def noCosts : Programme := { pigBaseline with defined := characteristics.filter (· != .costsAndCoverage) }
#guard !noCosts.lawful

-- Art. 6: a slaughterhouse keeps its Salmonella isolates 60 days, the authority asked for 90.
def slaughterhouseShort : OperatorExamination := ⟨true, 60, 90, false, false⟩
def slaughterhouseOk : OperatorExamination := ⟨true, 120, 90, true, true⟩
def slaughterhouseSilent : OperatorExamination := ⟨true, 120, 90, true, false⟩
#guard !slaughterhouseShort.compliant
#guard slaughterhouseOk.compliant
#guard !slaughterhouseSilent.compliant

-- Art. 7 and Annex II: Campylobacter coli from broiler meat is required; MRSA from pigs is in
-- scope (public health threat) but not required by Annex II, Part B.
#guard representativeIsolatesRequired .campylobacterColi (.foodOfAnimalOrigin .poultry)
#guard !representativeIsolatesRequired .salmonella (.animal .otherSpecies)
#guard !representativeIsolatesRequired (.other false true) (.animal .pigs)
#guard Bacterium.inScope (.other false true) && !Bacterium.inScope (.other false false)
#guard resistanceSystemComplete resistanceInfo
#guard !resistanceSystemComplete [.animalSpecies, .bacterialSpecies, .antimicrobials]

-- Art. 8(1): an operator that believes its cheese may be injurious informs the authority and
-- must preserve the cheese.
def cheeseFacts : GeneralFoodLaw.RecallFacts :=
  { role := .initial, nonCompliant := true, leftControl := true, mayHaveReachedConsumer := true,
    otherMeasuresSufficient := false, mayBeInjurious := true }
#guard preservationRequired cheeseFacts && (GeneralFoodLaw.duties cheeseFacts).informAuthority

-- Art. 8(2): investigation contents.
#guard Investigation.adequate ⟨true, true, true, true⟩
#guard !Investigation.adequate ⟨true, true, true, false⟩

-- Annex IV, Part E: three outbreaks, one with an unidentified agent.
def yearData : OutbreakData :=
  ⟨3, 0, 41, [.identified .salmonellosis, .identified .campylobacteriosis, .unidentified true],
   true, true, true⟩
#guard yearData.complete
#guard !(OutbreakData.complete { yearData with agents := [.identified .salmonellosis,
  .identified .campylobacteriosis, .unidentified false] })
#guard !(OutbreakData.complete { yearData with outbreaks := 4 })

-- Art. 9(1): the 2025 report is due on 31 May 2026; EFSA's summary by 30 November 2026.
#guard annualReportDue 2025 == ⟨2026, 5, 31⟩
#guard efsaSummaryDue 2026 == ⟨2026, 11, 30⟩
#guard decide (annualReportDue 2025 < efsaSummaryDue 2026)
-- First reports: Bulgaria and Romania 2008, Croatia 2014.
#guard annualReportDue (firstDataYear .romania) == ⟨2008, 5, 31⟩
#guard annualReportDue (firstDataYear .croatia) == ⟨2014, 5, 31⟩
#guard !reportOwed .croatia 2012 && reportOwed .croatia 2013
#guard !reportOwed .bulgaria 2006 && reportOwed .germany 2006

-- Annex IV, Part A: initial description, later only changes.
#guard partARequired true false && !partARequired false false && partARequired false true
-- Annex IV, Part D: 37 positive flocks out of 1 250 investigated, 2.96 %.
def flockLine : ResultLine := ⟨1250, 37⟩
#guard flockLine.wellFormed && flockLine.prevalenceBps == 296
#guard ResultLine.prevalenceBps ⟨0, 0⟩ == 0
#guard !ResultLine.wellFormed ⟨10, 11⟩

-- Art. 10(3): Community laboratories for Salmonella and antimicrobial resistance.
def communityFields : List LabField := [.agent .salmonellosis, .resistance]
#guard NationalLabs.compliant communityFields ⟨[.agent .salmonellosis, .resistance, .agent .listeriosis], true⟩
#guard !NationalLabs.compliant communityFields ⟨[.agent .salmonellosis], true⟩
#guard !NationalLabs.compliant communityFields ⟨[.agent .salmonellosis, .resistance], false⟩

-- Art. 15: a 92/117 plan lapses when the Art. 5 Regulation 2160/2003 programme is approved.
def approval : Date := ⟨2007, 1, 1⟩
#guard oldMeasureInForce (some approval) ⟨2006, 12, 31⟩
#guard !oldMeasureInForce (some approval) ⟨2007, 1, 1⟩
#guard oldMeasureInForce none ⟨2010, 1, 1⟩

end EuLaw.Food.ZoonosesMonitoringTests
