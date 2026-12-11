import EuLawLean.Agriculture.AnimalKilling

/-!
# Tests for the protection of animals at the time of killing, Regulation (EC) No 1099/2009

Realistic cases for scope (Arts. 1, 10, 11), the stunning decision procedure (Art. 4) with the
national overlay (Art. 26) and the case law (C-426/16, C-497/17, C-336/19), certificates of
competence (Arts. 7, 21, 29), the animal welfare officer (Art. 17), depopulation (Art. 18),
restraint (Art. 15) and Annex I figures. Weights in grams, currents in milliamperes.
-/

namespace EuLaw.Agriculture.AnimalKilling.Tests

open EuLaw.Time
open EuLaw.Agriculture.AnimalKilling

-- Art. 11(1): an illustrative maximum number (the Regulation leaves it to an implementing act).
def maxN : Nat := 10000

/-! ## Dates (Arts. 29 and 30) -/

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2009, 12, 8⟩
#guard decide (entryIntoForceDate < applicationDate)

/-! ## Scope and stunning (Arts. 1, 4, 10, 11) -/

-- A steer slaughtered in an approved slaughterhouse, conventional slaughter.
def steer : KillingCase := ⟨.bovine, .production, .slaughterhouse, true, false, false, false, 0⟩
-- The same steer slaughtered by a religious rite in the slaughterhouse.
def steerRitual : KillingCase := { steer with religiousRite := true }
-- A sheep slaughtered by a religious rite at a temporary site outside Regulation 853/2004
-- (the situation in C-426/16).
def sheepTemporarySite : KillingCase :=
  ⟨.ovine, .production, siteSetting false, true, false, false, true, 0⟩
-- A pig slaughtered at home by its owner for the family (Art. 10).
def homePig : KillingCase :=
  ⟨.porcine, .production, .ownerPrivateConsumption, true, false, false, false, 0⟩
-- A goat slaughtered at home by its owner by a religious rite (Art. 10, no Art. 4(4)).
def homeGoatRitual : KillingCase :=
  ⟨.caprine, .production, .ownerPrivateConsumption, true, false, false, true, 0⟩
-- Hens killed by their owner for the household (Art. 1(3)(b)).
def homeHens : KillingCase :=
  ⟨.poultry, .production, .ownerPrivateConsumption, true, false, false, false, 0⟩
-- Farmed trout (Art. 1(1), second subparagraph).
def trout : KillingCase := ⟨.fish, .production, .slaughterhouse, true, false, false, false, 0⟩
-- A cow with a broken leg killed on the farm (Art. 1(2), emergency killing).
def injuredCow : KillingCase :=
  ⟨.bovine, .production, .otherOutsideSlaughterhouse, false, true, false, false, 0⟩
-- Broilers slaughtered on the farm for direct supply, below and above the maximum (Art. 11).
def farmBroilersSmall : KillingCase :=
  ⟨.poultry, .production, .onFarmDirectSupply, true, false, false, false, 5000⟩
def farmBroilersLarge : KillingCase := { farmBroilersSmall with onFarmNumber := 20000 }
-- Deer shot during a hunt (Art. 1(3)(a)(ii)).
def huntedDeer : KillingCase :=
  ⟨.farmedGame, .huntingOrRecreationalFishing, .otherOutsideSlaughterhouse, true, false, false,
    false, 0⟩
-- Laying hens killed in a depopulation for avian influenza.
def depopulatedHens : KillingCase :=
  ⟨.poultry, .depopulation, .otherOutsideSlaughterhouse, false, false, false, false, 0⟩

#guard regime maxN steer == .full
#guard euVerdict maxN steer == .stunningRequired
#guard euVerdict maxN steerRitual == .derogation
-- C-426/16: no derogation at a temporary site outside Regulation 853/2004.
#guard euVerdict maxN sheepTemporarySite == .stunningRequired
#guard regime maxN homePig == .privateDomesticArt10
#guard euVerdict maxN homePig == .stunningRequired
-- Art. 10 with Art. 4(4): a home ritual slaughter still requires stunning.
#guard euVerdict maxN homeGoatRitual == .stunningRequired
#guard regime maxN homeHens == .outOfScope
#guard euVerdict maxN homeHens == .notApplicable
#guard regime maxN trout == .fishArt3_1
#guard euVerdict maxN trout == .notApplicable
#guard regime maxN injuredCow == .emergencyArt1_2
#guard euVerdict maxN injuredCow == .notApplicable
#guard regime maxN farmBroilersSmall == .directSupplyArt11
#guard euVerdict maxN farmBroilersSmall == .stunningRequired
-- Art. 11(2): above the maximum, Chapters II and III apply in full.
#guard regime maxN farmBroilersLarge == .full
#guard regime maxN huntedDeer == .outOfScope
#guard regime maxN depopulatedHens == .full
#guard euVerdict maxN depopulatedHens == .stunningRequired
-- Art. 10, second paragraph: extra rules for cattle, not for pigs.
#guard art10ExtraApplies .bovine
#guard !art10ExtraApplies .porcine

/-! ## National rules and case law (Art. 26; C-336/19, C-497/17) -/

-- No stricter national rule: ritual slaughter without stunning in a slaughterhouse.
#guard verdict maxN .noStricterRule steerRitual == .slaughterWithoutStunning
-- C-336/19: a Member State requiring reversible stunning for ritual slaughter.
#guard verdict maxN .reversibleStunning steerRitual == .reversibleStunningRequired
#guard verdict maxN .priorStunning steerRitual == .stunningRequired
-- The national rule does not change conventional slaughter.
#guard verdict maxN .reversibleStunning steer == .stunningRequired
#guard art26_2cPermits .reversibleStunning true
#guard !art26_2cPermits .priorStunning false
-- Art. 26(1): a rule in force on 1 January 2005 is maintained; Art. 26(2): a 2017 rule on
-- ritual slaughter is a new rule; a 2017 rule in another field has no basis.
#guard stricterRuleBasis .otherField ⟨2005, 1, 1⟩ false == some .art26_1
#guard stricterRuleBasis .ritualSlaughter ⟨2017, 7, 7⟩ false == some .art26_2
#guard stricterRuleBasis .otherField ⟨2017, 7, 7⟩ false == none
#guard stricterRuleBasis .annexIStunningMethods ⟨2020, 3, 1⟩ false == none
#guard stricterRuleBasis .annexIStunningMethods ⟨2020, 3, 1⟩ true == some .art26_3
-- Art. 26(3): notified on 31 January 2026, one month ends on Saturday 28 February 2026 and
-- is carried to Monday 2 March 2026 (Regulation 1182/71, Art. 3(4)).
#guard art26_3ReferralDeadline [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩
-- Art. 26(4): imported meat from ritual slaughter elsewhere cannot be blocked on that ground.
#guard art26_4Bars true true
#guard !art26_4Bars false true
-- C-497/17: no EU organic logo (Regulation 834/2007) without prior stunning.
#guard !organicLogo834Permitted (verdict maxN .noStricterRule steerRitual) true
#guard organicLogo834Permitted (verdict maxN .noStricterRule steer) true

/-! ## Annex I -/

#guard deathProcedureRequired .penetrativeCaptiveBolt true
#guard deathProcedureRequired .headToBodyElectrical true
#guard !deathProcedureRequired .headToBodyElectrical false
#guard !Method.forSlaughter .lethalInjection
#guard headOnlyMinMilliamps .bovine6MonthsOrOlder == 1280
#guard headOnlyMinMilliamps .chicken == 240
#guard headToBodyMinMilliamps .porcine == some 1300
-- Waterbath: chickens at 150 Hz with 110 mA for 5 s pass; at 600 Hz 150 mA is too low.
#guard waterbathCompliant .chicken 150 110 5
#guard !waterbathCompliant .chicken 600 150 5
#guard waterbathCompliant .chicken 400 200 4
#guard !waterbathCompliant .turkey 150 250 3
#guard waterbathCompliant .duckOrGoose 100 130 4
#guard !waterbathCompliant .duckOrGoose 300 500 10
-- Cervical dislocation of a 2.5 kg hen as back-up in a slaughterhouse, 20th bird of the day.
#guard point3Permitted .manualCervicalDislocation true true true 20 2500
#guard !point3Permitted .manualCervicalDislocation true true true 71 2500
#guard !point3Permitted .manualCervicalDislocation true true true 20 3500
#guard !point3Permitted .percussiveBlow true false true 20 2500
#guard !point3Permitted .percussiveBlow false false true 71 2500
-- The daily cap and the weight limit do not apply to mechanical dislocation.
#guard point3Permitted .mechanicalCervicalDislocation false false true 200 4000

/-! ## Restraint (Art. 15) -/

#guard restraintPermitted .bovineInversion .bovine true true
#guard !restraintPermitted .bovineInversion .bovine false true
#guard !restraintPermitted .bovineInversion .bovine true false
#guard restraintPermitted .poultryShackles .poultry false false
#guard !restraintPermitted .spinalCordSevering .bovine false false
#guard !restraintPermitted .individualManual .ovine true false
#guard restraintPermitted .individualManual .porcine true false

/-! ## Certificates of competence (Arts. 7, 21, 29) -/

def stunnerCert : Certificate :=
  ⟨[.bovine, .porcine], [.stunning, .stunAssessment], false, ⟨2024, 3, 1⟩, none⟩
def tempCert : Certificate :=
  ⟨[.ovine], [.ritualSlaughter], true, ⟨2026, 9, 1⟩, some ⟨2026, 11, 30⟩⟩
def tempCertTooLong : Certificate := { tempCert with expiry := some ⟨2026, 12, 15⟩ }

#guard certificateRequired .full true .stunning
#guard !certificateRequired .privateDomesticArt10 true .stunning
#guard mayPerform .stunning .bovine ⟨2026, 12, 11⟩ (some stunnerCert) false
#guard !mayPerform .bleeding .bovine ⟨2026, 12, 11⟩ (some stunnerCert) false
#guard !mayPerform .stunning .ovine ⟨2026, 12, 11⟩ (some stunnerCert) false
#guard tempCert.temporaryWellFormed
#guard !tempCertTooLong.temporaryWellFormed
#guard mayPerform .ritualSlaughter .ovine ⟨2026, 10, 1⟩ (some tempCert) true
#guard !mayPerform .ritualSlaughter .ovine ⟨2026, 10, 1⟩ (some tempCert) false
#guard !mayPerform .ritualSlaughter .ovine ⟨2026, 12, 1⟩ (some tempCert) true

def furCert : Certificate :=
  ⟨[.furAnimal], [.furAnimalKilling], false, ⟨2022, 1, 10⟩, none⟩
#guard furKillingCompliant .furAnimal ⟨2026, 11, 20⟩ (some furCert) true
#guard !furKillingCompliant .furAnimal ⟨2026, 11, 20⟩ (some furCert) false

-- Art. 21(6): an infringement of 1 March 2024 counts for an application on 1 September 2026,
-- one of 1 March 2023 no longer does.
def applicant : TemporaryApplication :=
  ⟨true, true, true, false, [⟨2023, 3, 1⟩], false, ⟨2026, 9, 1⟩⟩
#guard temporaryIssuable applicant
#guard !temporaryIssuable { applicant with infringements := [⟨2024, 3, 1⟩] }
#guard !temporaryIssuable { applicant with noEarlierTemporary := false }
#guard temporaryIssuable { applicant with noEarlierTemporary := false, unableToTakeExam := true }
#guard simplifiedProcedure ⟨2014, 6, 1⟩ 40
#guard !simplifiedProcedure ⟨2016, 1, 4⟩ 40
#guard !simplifiedProcedure ⟨2014, 6, 1⟩ 30

/-! ## Animal welfare officer (Art. 17) -/

-- A cattle and pig slaughterhouse: 600 adult cattle, 300 calves, 2 000 pigs of 110 kg:
-- 600 + 150 + 400 = 1 150 livestock units.
def mixedRed : List (MammalCategory × Nat) :=
  [(.adultBovineOrEquine, 600), (.otherBovine, 300), (pigCategory 110000, 2000)]
#guard centiLivestockUnits mixedRed == 115000
#guard welfareOfficerRequired mixedRed 0
-- A small abattoir: 5 000 sheep and 3 000 lambs of 12 kg: 500 + 150 = 650 livestock units.
def smallAbattoir : List (MammalCategory × Nat) :=
  [(smallRuminantCategory false 60000, 5000), (smallRuminantCategory true 12000, 3000)]
#guard centiLivestockUnits smallAbattoir == 65000
#guard !welfareOfficerRequired smallAbattoir 0
-- A poultry plant: 149 999 birds is below, 150 000 reaches the threshold.
#guard !welfareOfficerRequired [] 149999
#guard welfareOfficerRequired [] 150000
#guard pigCategory 100000 == .otherPig
#guard pigCategory 14999 == .youngUnder15kg
#guard officerCertificateSufficient stunnerCert [.bovine] [.stunning, .stunAssessment]
#guard !officerCertificateSufficient stunnerCert [.bovine, .ovine] [.stunning]
#guard recordRetentionEnd ⟨2026, 2, 28⟩ == ⟨2027, 2, 28⟩

/-! ## Depopulation (Art. 18) -/

#guard actionPlanInTime ⟨2026, 1, 10⟩ ⟨2026, 1, 12⟩
#guard !actionPlanInTime ⟨2026, 1, 13⟩ ⟨2026, 1, 12⟩
#guard depopulationDerogation true false true
#guard !depopulationDerogation true false false
#guard depopulationReportDeadline 2026 == ⟨2027, 6, 30⟩
#guard DepopulationReport.complete ⟨true, true, true, true, true⟩
#guard !DepopulationReport.complete ⟨true, true, true, false, true⟩

/-! ## Transitional rule (Art. 29(1)) -/

-- A slaughterhouse in operation since 2005: Art. 14(1) only from 8 December 2019.
#guard !art14_1Applies ⟨2018, 5, 1⟩ ⟨2005, 3, 1⟩
#guard art14_1Applies ⟨2019, 12, 8⟩ ⟨2005, 3, 1⟩
-- A slaughterhouse opened in 2014: Art. 14(1) applies at once.
#guard art14_1Applies ⟨2018, 5, 1⟩ ⟨2014, 2, 1⟩
#guard !art14_1Applies ⟨2012, 5, 1⟩ ⟨2012, 2, 1⟩

end EuLaw.Agriculture.AnimalKilling.Tests
