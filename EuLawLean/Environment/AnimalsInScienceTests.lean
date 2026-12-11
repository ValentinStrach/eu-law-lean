import EuLawLean.Environment.AnimalsInScience

/-! Tests for Directive 2010/63/EU (animals used for scientific purposes), consolidated
02010L0063-20190626. -/

namespace EuLaw.Environment.AnimalsInScience

open EuLaw.Time

-- Arts. 2, 58 to 62 and 65: dates.
#guard entryIntoForce == ⟨2010, 11, 9⟩
#guard applicationDate == ⟨2013, 1, 1⟩
#guard repeal86_609 true == ⟨2013, 5, 10⟩
#guard repeal86_609 false == applicationDate
-- A national rule in force since 1995 may be kept; one adopted in 2011 may not.
#guard stricterMeasureApplies ⟨1995, 6, 1⟩ true false
#guard !stricterMeasureApplies ⟨2011, 3, 1⟩ true false
-- It cannot be used against animals bred in another Member State under the Directive.
#guard !stricterMeasureApplies ⟨1995, 6, 1⟩ true true

-- Art. 1: scope.
def mouseStudy : UseCase :=
  { taxon := .mammal, stage := .free, alive := true, scientificOrEducational := true,
    harmAtLeastNeedle := true, harmEliminatedByAnaesthesia := false,
    killingSolelyForTissues := false, bredForTissues := false, allowedToLiveBeyondStage := false,
    harmAfterReachingStage := false, excluded := none, released := false }
#guard mouseStudy.inScope
-- Full anaesthesia does not take the study out of scope (Art. 1(2), third subparagraph).
#guard { mouseStudy with harmEliminatedByAnaesthesia := true }.inScope
-- Below the needle threshold: not a procedure.
#guard !{ mouseStudy with harmAtLeastNeedle := false }.inScope
-- Killed solely for organs: not a procedure, but in scope if bred for that purpose.
#guard !{ mouseStudy with killingSolelyForTissues := true }.inScope
#guard { mouseStudy with killingSolelyForTissues := true, bredForTissues := true }.inScope
-- Rehomed: the Directive no longer applies.
#guard !{ mouseStudy with released := true }.inScope
-- Recognised husbandry practices are excluded.
#guard !{ mouseStudy with excluded := some .recognisedHusbandry }.inScope
-- An octopus is covered; a fruit fly and a human volunteer are not.
#guard { mouseStudy with taxon := .cephalopod }.inScope
#guard !{ mouseStudy with taxon := .otherInvertebrate }.inScope
#guard !{ mouseStudy with taxon := .human }.inScope
-- Zebrafish larvae: covered once independently feeding.
#guard { mouseStudy with taxon := .otherVertebrate, stage := .larval true }.inScope
#guard !{ mouseStudy with taxon := .otherVertebrate, stage := .larval false }.inScope
-- Mammalian foetus: covered in the last third of its development.
#guard { mouseStudy with stage := .foetal true }.inScope
#guard !{ mouseStudy with stage := .foetal false }.inScope
-- Art. 1(4): a chick embryo allowed to hatch and likely to suffer afterwards is covered.
#guard { mouseStudy with taxon := .otherVertebrate, stage := .embryonic, allowedToLiveBeyondStage := true, harmAfterReachingStage := true }.inScope
#guard !{ mouseStudy with taxon := .otherVertebrate, stage := .embryonic, allowedToLiveBeyondStage := true, harmAfterReachingStage := false }.inScope
-- A dead animal is not covered.
#guard !{ mouseStudy with alive := false }.inScope

-- Art. 5.
#guard Purpose.forensic.permitted
#guard !Purpose.other.permitted

-- Art. 7: an Annex A species for vaccine testing with justification; not for basic research.
#guard endangeredAllowed .productTesting true
#guard !endangeredAllowed .basicResearch true
#guard !endangeredAllowed .speciesPreservation false

-- Art. 8: primates.
def macaque : PrimateUse :=
  { purpose := .basicResearch, humanDebilitating := false, regardingHumans := false,
    annexA := false, greatApe := false, noNonPrimate := true, noNonAnnexA := false,
    measure55_1 := false, measure55_2 := false, greatApeGround := false, noNonGreatApe := false,
    noAlternativeMethod := false }
-- Basic research on a non-Annex A macaque with justification: allowed (Art. 8(1)(a)(ii)).
#guard macaque.allowed
-- The same research on an Annex A primate: not allowed (Art. 8(2)(a)).
#guard !{ macaque with annexA := true }.allowed
-- Drug testing for a debilitating human condition on an Annex A primate, double justification.
#guard { macaque with annexA := true, purpose := .productTesting, humanDebilitating := true, noNonAnnexA := true }.allowed
-- Drug testing for a non-debilitating human condition: only under an Art. 55(1) measure.
#guard !{ macaque with purpose := .productTesting, regardingHumans := true }.allowed
#guard { macaque with purpose := .productTesting, regardingHumans := true, measure55_1 := true }.allowed
-- Education on primates: never.
#guard !{ macaque with purpose := .education }.allowed
-- Great apes: only under Art. 55(2).
def chimpanzee : PrimateUse :=
  { macaque with greatApe := true, annexA := true, purpose := .diseaseResearch, humanDebilitating := true, regardingHumans := true, noNonAnnexA := true }
#guard !chimpanzee.allowed
#guard { chimpanzee with measure55_2 := true, greatApeGround := true, noNonGreatApe := true, noAlternativeMethod := true }.allowed
-- Art. 55(2): the Art. 5(b)(i) purpose does not extend to animal diseases.
#guard !{ chimpanzee with measure55_2 := true, greatApeGround := true, noNonGreatApe := true, noAlternativeMethod := true, regardingHumans := false }.allowed

-- Arts. 9 to 11.
#guard !wildAllowed true false
#guard wildAllowed true true
-- Marmosets: second-generation rule from 1 January 2013.
#guard annexIIDate .marmoset ⟨2017, 11, 10⟩ none == ⟨2013, 1, 1⟩
-- Other primates: five years after the study (here published on 10 November 2017).
#guard annexIIDate .cynomolgus ⟨2017, 11, 10⟩ none == ⟨2022, 11, 10⟩
#guard annexIIDate .rhesus ⟨2017, 11, 10⟩ (some ⟨2027, 1, 1⟩) == ⟨2027, 1, 1⟩
#guard !purposeBredAllowed true true (some .marmoset) false ⟨2014, 1, 1⟩ ⟨2017, 11, 10⟩ none false
#guard purposeBredAllowed true true (some .marmoset) true ⟨2014, 1, 1⟩ ⟨2017, 11, 10⟩ none false
#guard purposeBredAllowed true true (some .rhesus) false ⟨2020, 1, 1⟩ ⟨2017, 11, 10⟩ none false
-- A dog not bred for procedures: only with an exemption under Art. 10(3).
#guard !purposeBredAllowed true false none false ⟨2026, 1, 1⟩ ⟨2017, 11, 10⟩ none false
#guard purposeBredAllowed true false none false ⟨2026, 1, 1⟩ ⟨2017, 11, 10⟩ none true
#guard !strayAllowed true true true false
#guard strayAllowed true true true true

-- Arts. 6, 14 and 17.
#guard killingCompliant false true true true false false
#guard !killingCompliant false false true true false false
#guard killingCompliant false false false false false true
#guard !anaesthesiaRequired false true false
#guard anaesthesiaRequired true true true
#guard mustBeKilled (some .moderate)
#guard !mustBeKilled (some .mild)

-- Art. 15 and Annex VIII.
def earBiopsy : Effects :=
  { terminal := false, intensity := .mild, longLasting := false, impairment := .notSignificant,
    ameliorable := true }
#guard earBiopsy.classify == Example.earOrTailBiopsy.indicated
def laparotomy : Effects := { earBiopsy with intensity := .moderate }
#guard laparotomy.classify == Example.surgeryWithAnalgesia.indicated
-- Long-lasting mild pain is moderate; long-lasting moderate pain is severe.
#guard { earBiopsy with longLasting := true }.classify == .moderate
#guard { laparotomy with longLasting := true }.classify == .severe
-- Severe impairment of general condition alone makes it severe.
#guard { earBiopsy with impairment := .severe }.classify == .severe
#guard { earBiopsy with terminal := true }.classify == .nonRecovery
-- Art. 15(2): long-lasting severe pain that cannot be ameliorated.
def shockModel : Effects :=
  { earBiopsy with intensity := .severe, longLasting := true, ameliorable := false }
#guard shockModel.prohibited
#guard shockModel.classify == Example.inescapableShock.indicated
#guard !mayBePerformed shockModel false none
#guard mayBePerformed shockModel false (some ⟨true, true⟩)
-- Art. 55(3), second sentence: the Member State may keep primates out.
#guard !mayBePerformed shockModel true (some ⟨true, true⟩)
#guard !mayBePerformed shockModel false (some ⟨false, false⟩)
-- Severe but ameliorable: may be performed (classified severe).
#guard mayBePerformed { shockModel with ameliorable := true } false none

-- Art. 16: reuse.
def reuse : Reuse :=
  { naiveCouldBeUsed := true, previous := [.mild, .moderate], healthRestored := true,
    next := .mild, vetAdvice := true, derogation := false }
#guard reuse.allowed
#guard !{ reuse with previous := [.severe] }.allowed
#guard { reuse with previous := [.severe], derogation := true }.allowed
#guard !{ reuse with previous := [.severe, .severe], derogation := true }.allowed
#guard !{ reuse with next := .severe }.allowed
#guard { reuse with next := .nonRecovery }.allowed
#guard !{ reuse with vetAdvice := false }.allowed
-- No naive animal could be used: Art. 16 sets no condition.
#guard { reuse with naiveCouldBeUsed := false, previous := [.severe, .severe] }.allowed

-- Overall procedure check.
def check : ProcedureCheck :=
  { purpose := .diseaseResearch, userEstablishmentOrExempt := true, withinProject := true,
    alternativeRecognised := false, effects := laparotomy, primate := false, safeguard := none,
    speciesRulesMet := true }
#guard check.lawful
#guard !{ check with alternativeRecognised := true }.lawful
#guard !{ check with withinProject := false }.lawful
#guard !{ check with effects := shockModel }.lawful

-- Arts. 36 and 38 to 42.
#guard projectMayStart true false true
#guard !projectMayStart true false false
def toxProject : Project :=
  { procedures := [.mild, .moderate], usesPrimates := false, regulatoryOrEstablished := true,
    retrospectiveDetermined := false }
#guard toxProject.simplifiedEligible
#guard !{ toxProject with usesPrimates := true }.simplifiedEligible
#guard !{ toxProject with procedures := [.severe] }.simplifiedEligible
#guard !toxProject.retrospectiveRequired false
#guard { toxProject with procedures := [.mild, .severe] }.retrospectiveRequired true
#guard { toxProject with usesPrimates := true }.retrospectiveRequired true
-- Art. 39(3): a mild-only project determined for assessment, exempted by the Member State.
#guard !{ toxProject with procedures := [.mild], retrospectiveDetermined := true }.retrospectiveRequired true
#guard { toxProject with procedures := [.mild], retrospectiveDetermined := true }.retrospectiveRequired false
-- The exemption does not cover a moderate procedure.
#guard { toxProject with retrospectiveDetermined := true }.retrospectiveRequired true
-- Art. 40(3): five years at most.
#guard maxExpiry ⟨2026, 3, 2⟩ == ⟨2031, 3, 2⟩
#guard durationLawful ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩
#guard !durationLawful ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩
#guard !changeAllowed true true false
#guard changeAllowed false false false

-- Art. 41: application complete on Monday 2 March 2026.
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ false none == ⟨2026, 4, 27⟩
-- With Good Friday and Easter Monday 2026 as holidays: two working days later.
def easter2026 : List Date := [⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩]
#guard decisionDeadlineDate easter2026 ⟨2026, 3, 2⟩ false none == ⟨2026, 4, 29⟩
-- A motivated 15-working-day extension notified on 20 April 2026.
def ext15 : Extension :=
  { workingDays := 15, complexOrMultidisciplinary := true, motivated := true,
    notifiedOn := ⟨2026, 4, 20⟩ }
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ false (some ext15) == ⟨2026, 5, 18⟩
-- Notified on the last day of the period: still in time.
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ false (some { ext15 with notifiedOn := ⟨2026, 4, 27⟩ }) == ⟨2026, 5, 18⟩
-- Notified after the period, longer than 15 days, or not motivated: no extension.
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ false (some { ext15 with notifiedOn := ⟨2026, 4, 28⟩ }) == ⟨2026, 4, 27⟩
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ false (some { ext15 with workingDays := 16 }) == ⟨2026, 4, 27⟩
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ false (some { ext15 with motivated := false }) == ⟨2026, 4, 27⟩
-- Simplified procedure (Art. 42(2)(c)): no extension.
#guard decisionDeadlineDate [] ⟨2026, 3, 2⟩ true (some ext15) == ⟨2026, 4, 27⟩

-- Art. 43: summaries.
#guard summaryDeadline [] ⟨2020, 6, 1⟩ == none
#guard summaryDeadline [] ⟨2026, 3, 16⟩ == some ⟨2026, 9, 16⟩
-- Six months from 15 March 2026 end on Tuesday 15 September 2026.
#guard summaryUpdateDeadline [] true ⟨2026, 3, 15⟩ == some ⟨2026, 9, 15⟩
#guard summaryUpdateDeadline [] false ⟨2026, 3, 15⟩ == none

-- Art. 45: retention.
#guard retentionUntil ⟨2026, 3, 2⟩ none == ⟨2029, 3, 2⟩
#guard retentionUntil ⟨2026, 3, 2⟩ (some ⟨2030, 1, 15⟩) == ⟨2030, 1, 15⟩
#guard retentionUntil ⟨2026, 3, 2⟩ (some ⟨2027, 1, 15⟩) == ⟨2029, 3, 2⟩

-- Art. 64: transition.
#guard !newRulesApply ⟨2012, 6, 1⟩ ⟨2017, 6, 1⟩
#guard newRulesApply ⟨2012, 6, 1⟩ ⟨2019, 6, 1⟩
#guard authorisationNeededBy ⟨2012, 6, 1⟩ ⟨2019, 6, 1⟩ == some ⟨2018, 1, 1⟩
#guard authorisationNeededBy ⟨2013, 6, 1⟩ ⟨2019, 6, 1⟩ == none

-- Art. 54.
#guard implementationReportDeadline 0 == ⟨2023, 11, 10⟩
#guard implementationReportDeadline 1 == ⟨2028, 11, 10⟩
#guard statisticsDeadline 2025 == ⟨2026, 11, 10⟩
def stats2025 : StatisticsReturn :=
  { year := 2025, submitted := ⟨2026, 11, 10⟩, actualSeverity := true,
    primateOriginAndSpecies := true, nonSummarisedElectronic := true }
#guard stats2025.compliant
#guard !{ stats2025 with submitted := ⟨2026, 11, 11⟩ }.compliant
#guard !{ stats2025 with primateOriginAndSpecies := false }.compliant
-- Submission on Monday 16 November 2026: overview by Monday 17 May 2027.
#guard overviewDeadline [] ⟨2026, 11, 16⟩ == ⟨2027, 5, 17⟩

-- Art. 55(4).
#guard CommissionDecision.pending.effective ⟨2026, 6, 1⟩
#guard (CommissionDecision.authorised ⟨2027, 6, 1⟩).effective ⟨2026, 6, 1⟩
#guard !(CommissionDecision.authorised ⟨2026, 5, 1⟩).effective ⟨2026, 6, 1⟩
#guard !CommissionDecision.revocationRequired.effective ⟨2026, 6, 1⟩
-- Information received on Monday 1 June 2026: referral by Wednesday 1 July 2026.
#guard committeeReferralDeadline [] ⟨2026, 6, 1⟩ == ⟨2026, 7, 1⟩

end EuLaw.Environment.AnimalsInScience
