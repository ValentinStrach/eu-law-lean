import EuLawLean.Environment.GMO

/-!
# Tests for Directive 2001/18/EC (GMO release)

Realistic cases for Arts. 2, 3, 6, 11, 14, 15, 17, 18, 21, 23 and 26b, with the NGT exclusion of
Regulation (EU) 2026/1388 dated.
-/

namespace EuLaw.Environment.GMO.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Environment.GMO

-- Art. 3(1), Annex I B(1), C-528/16: gamma-ray mutagenesis of barley (conventional, long record).
def gammaRay : Mutagenesis := { conventionalLongSafetyRecord := true }
-- C-528/16: CRISPR targeted mutagenesis, a new technique.
def crispr : Mutagenesis := { conventionalLongSafetyRecord := false }
-- C-688/21: in vitro random mutagenesis of a conventional in vivo technique, only culture effects.
def inVitroRandom : Mutagenesis := { conventionalLongSafetyRecord := false, sameProcessAsConventional := true }
-- C-688/21: the same, but its characteristics are shown to change the modifications.
def inVitroDifferent : Mutagenesis := { inVitroRandom with differentModificationsEstablished := true }

def barley : Organism := { techniques := [.mutagenesis gammaRay] }
def crisprWheat : Organism := { techniques := [.mutagenesis crispr] }
def inVitroRice : Organism := { techniques := [.mutagenesis inVitroRandom] }
def inVitroRice2 : Organism := { techniques := [.mutagenesis inVitroDifferent] }
def btMaize : Organism := { techniques := [.recombinantNucleicAcid] }
def ivfCattle : Organism := { techniques := [.inVitroFertilisation] }
def fusedPotato : Organism := { techniques := [.plantCellFusionCrossable, .polyploidyInduction] }
def mutantWithTransgene : Organism := { techniques := [.mutagenesis gammaRay], usesRecombinantOrOtherGMO := true }

-- C-528/16, point 1: mutagenesis organisms are GMOs; only conventional ones are excluded.
#guard barley.isGMO
#guard !barley.inScope
#guard crisprWheat.inScope
#guard !inVitroRice.inScope
#guard inVitroRice2.inScope
#guard btMaize.inScope
#guard !ivfCattle.isGMO
#guard !fusedPotato.inScope
#guard mutantWithTransgene.inScope
#guard !applies btMaize .carriage
#guard applies btMaize .release

-- Reg 2026/1388, Art. 5(1) and 38: no NGT exclusion on 11 December 2026, exclusion from 17 July 2028.
def ngtCat1 : NGTStatus := { category1 := true, declaredOrProgeny := true }
def ngtUndeclared : NGTStatus := { category1 := true, declaredOrProgeny := false }
#guard governedOn ⟨2026, 12, 11⟩ crisprWheat ngtCat1
#guard !governedOn ⟨2028, 7, 17⟩ crisprWheat ngtCat1
#guard governedOn ⟨2028, 7, 17⟩ crisprWheat ngtUndeclared
#guard governedOn ⟨2028, 7, 16⟩ crisprWheat ngtCat1

-- Art. 6(5) and (6): notification received Monday 2 March 2026.
def trial : PartBFile := { receipt := ⟨2026, 3, 2⟩ }
-- 90 days: Sunday 31 May 2026, extended to Monday 1 June.
#guard trial.responseDeadline [] = (⟨2026, 6, 1⟩ : Date).toDays
-- 20 days waiting for information and a 45-day consultation counted as 30.
def trialStopped : PartBFile := { trial with awaitingInfoDays := 20, consultationDays := 45 }
#guard trialStopped.stoppedDays = 50
#guard trialStopped.responseDeadline [] = (⟨2026, 7, 20⟩ : Date).toDays
-- Art. 11(1): summary within 30 days: Wednesday 1 April 2026.
#guard trial.summaryDeadline [] = (⟨2026, 4, 1⟩ : Date).toDays
-- Art. 6(8): written consent needed.
#guard mayRelease (some .releaseMayProceed) true
#guard !mayRelease none true
#guard !mayRelease (some .rejected) true

-- Art. 13(2)(d) and 14(2): proposed period and assessment report.
#guard proposedPeriodOk 120
#guard !proposedPeriodOk 121
#guard assessmentReportDeadline [] ⟨2026, 3, 2⟩ 0 = (⟨2026, 6, 1⟩ : Date).toDays
#guard unfavourableReportTimely [] ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ ⟨2026, 5, 20⟩
#guard !unfavourableReportTimely [] ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ ⟨2026, 5, 10⟩
#guard !unfavourableReportTimely [] ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ ⟨2026, 7, 1⟩

-- Art. 15(1): report circulated Monday 1 June 2026; objections to Friday 31 July; agreement to Monday 14 September.
#guard objectionDeadline [] ⟨2026, 6, 1⟩ = (⟨2026, 7, 31⟩ : Date).toDays
#guard agreementDeadline [] ⟨2026, 6, 1⟩ 0 = (⟨2026, 9, 14⟩ : Date).toDays
-- Art. 26b(2): one or three late demands give the same single 15-day extension.
#guard consentIssueDeadline [] ⟨2026, 9, 14⟩ 3 = consentIssueDeadline [] ⟨2026, 9, 14⟩ 1
#guard consentIssueDeadline [] ⟨2026, 9, 14⟩ 0 < consentIssueDeadline [] ⟨2026, 9, 14⟩ 1

-- Arts. 15 and 18: outcomes.
def noObjection : PartCCase := { reportFavourable := true }
def objected : PartCCase := { reportFavourable := true, objection := true }
def resolvedCase : PartCCase := { reportFavourable := true, objection := true, resolved := true }
def negative : PartCCase := { reportFavourable := false }
#guard noObjection.outcome = .consent
#guard objected.outcome = .committee
#guard resolvedCase.outcome = .consent
#guard negative.outcome = .rejected
-- Art. 18(1): Scientific Committee time capped at 90 days.
#guard committeeDeadline [] ⟨2026, 9, 14⟩ 0 150 0 = committeeDeadline [] ⟨2026, 9, 14⟩ 0 90 0

-- Art. 15(4): consent issued 1 June 2026 may run to 1 June 2036, not 2 June 2036.
#guard firstConsentValid ⟨2026, 6, 1⟩ .general ⟨2036, 6, 1⟩
#guard !firstConsentValid ⟨2026, 6, 1⟩ .general ⟨2036, 6, 2⟩
-- Seeds only: catalogue inclusion on 1 March 2028, so the first consent may run to 1 March 2038.
#guard firstConsentValid ⟨2026, 6, 1⟩ (.seedsOnly ⟨2028, 3, 1⟩) ⟨2038, 3, 1⟩
-- Under the cumulative reading it could not.
#guard firstConsentLatestEndCumulative ⟨2026, 6, 1⟩ (.seedsOnly ⟨2028, 3, 1⟩) = tenYears ⟨2026, 6, 1⟩

-- Art. 17(2): renewal of a consent expiring 1 June 2036 notified by 1 September 2035.
#guard renewalNotificationTimely ⟨2035, 9, 1⟩ ⟨2036, 6, 1⟩
#guard !renewalNotificationTimely ⟨2035, 9, 2⟩ ⟨2036, 6, 1⟩
-- Art. 17(6): over ten years only for specific reasons.
#guard !renewalValidityOk ⟨2036, 6, 1⟩ ⟨2048, 6, 1⟩ false
#guard renewalValidityOk ⟨2036, 6, 1⟩ ⟨2048, 6, 1⟩ true
-- Art. 17(9).
#guard mayContinueMarketing true false
#guard !mayContinueMarketing true true

-- Art. 21(3): 0.5 % adventitious traces in maize for direct processing; 1.2 % needs a label.
#guard labellingExempt true true 50 90
#guard !labellingExempt true true 120 90
#guard !labellingExempt true false 50 90
#guard !labellingExempt false true 50 90

-- Art. 23: safeguard.
def mon810Ban : SafeguardGrounds := { newInfoOrReassessment := true, detailedGrounds := true, consented := true }
#guard mon810Ban.mayInvoke
#guard !({ mon810Ban with newInfoOrReassessment := false } : SafeguardGrounds).mayInvoke
#guard restrictionAllowed .cultivation false true
#guard !restrictionAllowed .marketing false true

-- Art. 26b(1): demand within 45 days of circulation on 1 June 2026, so by Thursday 16 July.
#guard geoDemandTimely [] ⟨2026, 6, 1⟩ ⟨2026, 7, 16⟩
#guard !geoDemandTimely [] ⟨2026, 6, 1⟩ ⟨2026, 7, 17⟩
#guard scopeAdjusted true false
#guard !measuresOpen true false

-- Art. 26b(3) and (4): a national ban on agricultural and public policy grounds.
def ban : OptOutMeasure := { grounds := [.agriculturalPolicy, .publicPolicy], communicated := ⟨2026, 3, 2⟩, adopted := ⟨2026, 5, 19⟩ }
-- 75 days end on Saturday 16 May 2026, extended to Monday 18 May: adoption on 18 May is too early.
def banTooEarly : OptOutMeasure := { ban with adopted := ⟨2026, 5, 18⟩ }
def banPublicPolicyOnly : OptOutMeasure := { ban with grounds := [.publicPolicy] }
def banAfterDemand : OptOutMeasure := { ban with demanded := true }
#guard ban.valid []
#guard !banTooEarly.valid []
#guard !banPublicPolicyOnly.valid []
#guard !banAfterDemand.valid []

-- Counterexamples and witnesses: named theorems at the end of GMO.lean.

end EuLaw.Environment.GMO.Tests
