import EuLawLean.Food.Contaminants

/-!
# Tests for Council Regulation (EEC) No 315/93 (contaminants in food)

Realistic cases for Arts. 1 to 5, 7 to 9. The maximum levels are hypothetical figures chosen
for the tests, not taken from the Commission measures adopted under Art. 2(3).
-/

namespace EuLaw.Food.ContaminantsTests

open EuLaw.Time EuLaw.Food.Contaminants

-- Art. 1(1): a mycotoxin formed during storage of grain, a process contaminant formed by
-- frying, and a dioxin from environmental pollution are contaminants.
def mycotoxin : Presence := ⟨false, some .holding, false, false⟩
def fryingByproduct : Presence := ⟨false, some .processing, false, false⟩
def dioxin : Presence := ⟨false, some .environmental, false, false⟩
#guard isContaminant mycotoxin && isContaminant fryingByproduct && isContaminant dioxin
#guard applies dioxin && adoptedUnderThisRegulation dioxin

-- Art. 1(1): an additive deliberately used, or an insect fragment, is not a contaminant.
def preservative : Presence := ⟨true, none, false, false⟩
def insectFragment : Presence := ⟨false, some .holding, true, false⟩
#guard !isContaminant preservative && !isContaminant insectFragment

-- Art. 1(2): a contaminant covered by more specific Community rules (assumed for the fixture)
-- is outside the Regulation.
def coveredElsewhere : Presence := ⟨false, some .cropHusbandry, false, true⟩
#guard isContaminant coveredElsewhere && !applies coveredElsewhere

-- Art. 2(3): a hypothetical list of two tolerances for the same contaminant in two foods.
def list : List Tolerance :=
  [⟨"contaminant X", "cereals", 4, some 1, some "method M"⟩, ⟨"contaminant X", "infant food", 1, none, none⟩]
#guard toleranceFor list "contaminant X" "cereals" == some 4
#guard toleranceFor list "contaminant X" "infant food" == some 1
#guard toleranceFor list "contaminant X" "fish" == none
#guard toleranceProcedure false == .withScrutiny && toleranceProcedure true == .urgency

-- Art. 2(1): cereals at 5 µg/kg exceed the tolerance of 4 and may not be placed on the market;
-- at 3 µg/kg they may, but ALARA fails if good practices were not followed.
def cerealsHigh : Assessment := ⟨5, some 4, false, true⟩
def cerealsLow : Assessment := ⟨3, some 4, false, true⟩
def cerealsLowSloppy : Assessment := ⟨3, some 4, false, false⟩
#guard !mayBePlaced cerealsHigh && mayBePlaced cerealsLow && compliesArt2 cerealsLow
#guard mayBePlaced cerealsLowSloppy && !compliesArt2 cerealsLowSloppy
-- At exactly the tolerance the food is not above it.
#guard mayBePlaced ⟨4, some 4, false, true⟩

-- Art. 2(1): fish with no listed tolerance but a toxicologically unacceptable amount is banned.
def fishToxic : Assessment := ⟨50, none, true, true⟩
#guard !mayBePlaced fishToxic
#guard !GeneralFoodLaw.mayBePlacedOnMarket (toSafetyAssessment fishToxic)

-- Art. 4(1): a Member State suspends compliant food on new studies, informing the same day.
def safeguardOk : Safeguard :=
  { newInformation := true, suspectedRisk := true, foodComplies := true, temporary := true,
    taken := ⟨2026, 3, 2⟩, informed := some ⟨2026, 3, 2⟩, reasonsGiven := true }
def safeguardLate : Safeguard := { safeguardOk with informed := some ⟨2026, 4, 15⟩ }
def safeguardPermanent : Safeguard := { safeguardOk with temporary := false }
#guard safeguardLawful safeguardOk
#guard !safeguardLawful safeguardLate && !safeguardLawful safeguardPermanent
-- Art. 4(2): a repealed measure falls; an amended one survives.
#guard !survivesReview .repeal && survivesReview .amend && reviewProcedure == .regulatory

-- Art. 5(1): a national ban of compliant cereals for contaminant reasons is barred, unless it
-- is an Art. 4 safeguard.
#guard !notBarredByArt5_1 ⟨true, true, false⟩ && notBarredByArt5_1 ⟨true, true, true⟩
#guard notBarredByArt5_1 ⟨false, true, false⟩

-- Art. 5(2): a national limit for fish applies as no Community tolerance exists.
#guard nationalProvisionApplies (toleranceFor list "contaminant X" "fish") true
#guard !nationalProvisionApplies (toleranceFor list "contaminant X" "cereals") true

-- Art. 5(3)(a): maintained provisions notified by 8 August 1993.
#guard maintainedProvisionsDeadline == ⟨1993, 8, 8⟩
#guard maintainedInformedInTime ⟨1993, 8, 8⟩ && !maintainedInformedInTime ⟨1993, 8, 9⟩

-- Art. 5(3)(b): envisaged legislation communicated on 15 January 2026 may be taken from
-- 15 April 2026 if the opinion is not negative.
def envisaged : Envisaged := ⟨⟨2026, 1, 15⟩, true, none, none⟩
#guard earliestAdoption envisaged == ⟨2026, 4, 15⟩
#guard !mayTakeMeasures envisaged ⟨2026, 4, 14⟩ && mayTakeMeasures envisaged ⟨2026, 4, 15⟩
def envisagedNegative : Envisaged := { envisaged with opinion := some .negative }
def envisagedAmended : Envisaged :=
  { envisaged with opinion := some .negative, procedure := some .approvedWithAmendments }
#guard !mayTakeMeasures envisagedNegative ⟨2026, 6, 1⟩ && mayTakeMeasures envisagedAmended ⟨2026, 6, 1⟩
#guard consultationOfCommittee false true && !consultationOfCommittee false false

-- Arts. 7 to 9: dates and the committee period.
#guard inForce == ⟨1993, 3, 1⟩ && councilReportDue == ⟨1997, 3, 1⟩
#guard art5_6PeriodEnd ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩

end EuLaw.Food.ContaminantsTests
