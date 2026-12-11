import EuLawLean.Agriculture.VarietiesCatalogue

/-!
# Tests for the common catalogue of varieties, Directive 2002/53/EC

Realistic cases for acceptance (Arts. 4, 5, 7), the period of validity and renewal (Art. 12),
revocation and sell-off periods (Arts. 14, 15) and marketing restrictions (Arts. 16 to 18).
-/

namespace EuLaw.Agriculture.VarietiesCatalogue.Tests

open EuLaw.Time
open EuLaw.Agriculture.VarietiesCatalogue

-- Comparators: a listed variety from which the candidate is clearly distinguishable, a submitted
-- one from which it is not, and an application withdrawn everywhere before the decision.
def listedDistinct : Comparison := ⟨true, false, false, false, false, true⟩
def submittedClose : Comparison := ⟨false, false, true, false, false, false⟩
def lapsedClose : Comparison := ⟨false, false, true, true, false, false⟩
def replacedClose : Comparison := ⟨true, false, false, false, true, false⟩

#guard distinctFrom true [listedDistinct] == true
#guard distinctFrom true [listedDistinct, submittedClose] == false
-- Art. 5(1): a variety whose conditions lapsed everywhere before the decision is not known.
#guard distinctFrom true [listedDistinct, lapsedClose] == true
-- Art. 13(2): a variety replaced for lack of distinctness is no longer known.
#guard distinctFrom true [replacedClose] == true
-- Art. 5(1): characteristics must be capable of precise recognition.
#guard distinctFrom false [listedDistinct] == false
-- Art. 7(1): only known varieties are required comparators.
#guard (requiredComparators [listedDistinct, lapsedClose, submittedClose]).length == 2

-- A new winter wheat variety, distinct, stable, uniform and with a clear yield improvement.
def wheat : Application :=
  { species := .cereal, exportOnly := false, domestic := true, precise := true,
    comparisons := [listedDistinct], stable := true, uniform := true, vcuSatisfactory := true,
    grass := false, notForFodder := false, acceptedElsewhereWithVCU := false,
    componentOnly := false, suitabilityExamRequired := false, suitable := false,
    conservation := false, conservationConditionsMet := false,
    unofficialResultsSufficient := false, gm := .notGM, healthEnvMeasures := false,
    envRiskAssessment := false, marketingConsent := false, gmFoodFeedUse := false,
    approved1829 := false, foodFeedUse := true, foodFeedAuthorised := true }

def before : Setting := ⟨false⟩

#guard acceptable before wheat == true
-- Art. 4(1): no satisfactory value for cultivation and use.
def wheatNoVcu : Application := { wheat with vcuSatisfactory := false }
#guard acceptable before wheatNoVcu == false
-- Art. 4(2)(b): already accepted elsewhere having regard to that value.
def wheatElsewhere : Application := { wheatNoVcu with acceptedElsewhereWithVCU := true }
#guard acceptable before wheatElsewhere == true
-- Art. 4(2) never waives DUS.
def wheatUnstable : Application := { wheatElsewhere with stable := false }
#guard acceptable before wheatUnstable == false
-- Art. 1(3): export-only varieties are outside the Directive.
def wheatExport : Application := { wheat with exportOnly := true }
#guard acceptable before wheatExport == false
-- Art. 6: same answer for a variety from another Member State.
def wheatForeign : Application := { wheat with domestic := false }
#guard acceptable before wheatForeign == acceptable before wheat

-- Art. 4(2)(a) and 4(3): an amenity grass, not for fodder, with a suitability examination.
def lawnGrass : Application := { wheat with species := .fodderPlant, grass := true, notForFodder := true, vcuSatisfactory := false, suitabilityExamRequired := true, suitable := false, foodFeedUse := false }
#guard acceptable before lawnGrass == false
def lawnGrassSuitable : Application := { lawnGrass with suitable := true }
#guard acceptable before lawnGrassSuitable == true

-- Art. 4(4) and 7(4)(b): a GM maize variety before the Council Regulation of Art. 7(4)(b).
def gmMaize : Application := { wheat with gm := .gm, healthEnvMeasures := true, envRiskAssessment := true, marketingConsent := false, gmFoodFeedUse := true, approved1829 := true }
#guard acceptable before gmMaize == false
def gmMaizeConsent : Application := { gmMaize with marketingConsent := true }
#guard acceptable before gmMaizeConsent == true
-- Art. 4(5): GM food and feed use needs approval under Regulation 1829/2003.
def gmMaizeNoApproval : Application := { gmMaizeConsent with approved1829 := false }
#guard acceptable before gmMaizeNoApproval == false
-- C-528/16: conventional mutagenesis (herbicide tolerance by old techniques) is exempt.
def mutantSunflower : Application := { wheat with species := .oilAndFibre, gm := .conventionalMutagenesis }
#guard acceptable before mutantSunflower == true
#guard indications gmMaizeConsent == [.geneticallyModified]
#guard indications mutantSunflower == []

-- Art. 4(6) and 20: a landrace that is not uniform, accepted as a conservation variety.
def landrace : Application := { wheat with uniform := false, conservation := true, conservationConditionsMet := true, unofficialResultsSufficient := true }
#guard acceptable before landrace == true
#guard officialExaminationRequired false landrace == false
#guard officialExaminationRequired false wheat == true
#guard officialExaminationRequired true wheat == false
#guard indications landrace == [.conservationVariety]
def landraceNoConditions : Application := { landrace with conservationConditionsMet := false }
#guard acceptable before landraceNoConditions == false

-- Art. 2: official measures.
#guard isOfficialMeasure .legalPersonUnderState false == true
#guard isOfficialMeasure .legalPersonUnderState true == false
#guard isOfficialMeasure .stateAuthority true == true

-- Art. 12(1): accepted on 15 March 2026, valid until 31 December 2036.
def acc : Date := ⟨2026, 3, 15⟩
#guard expiry acc == ⟨2036, 12, 31⟩
-- Accepted on 2 January 2026: nearly eleven years.
#guard expiry ⟨2026, 1, 2⟩ == ⟨2036, 12, 31⟩
#guard (expiry acc).toDays - acc.toDays == 3944
-- Counterexample: not "ten years from acceptance" (which would be 15 March 2036).
#guard expiry acc != acc.addMonths 120
-- Art. 12(2): renewal application by 31 December 2034.
#guard renewalDeadline (expiry acc) == ⟨2034, 12, 31⟩
#guard renewalTimely (expiry acc) false ⟨2034, 12, 31⟩ == true
#guard renewalTimely (expiry acc) false ⟨2035, 1, 5⟩ == false
-- Art. 20 genetic resources: no two-year limit, but before expiry.
#guard renewalTimely (expiry acc) true ⟨2036, 6, 1⟩ == true
#guard renewalTimely (expiry acc) true ⟨2037, 1, 1⟩ == false
-- Renewal for ten more years.
#guard renewedExpiry acc [10] == ⟨2046, 12, 31⟩
#guard renewable true false true false == true
#guard renewable false false true false == false

-- Art. 12(3): validity states.
#guard validity acc (expiry acc) none false none ⟨2026, 3, 14⟩ == .notYetAccepted
#guard validity acc (expiry acc) none false none ⟨2036, 12, 31⟩ == .valid
#guard validity acc (expiry acc) none false none ⟨2037, 1, 1⟩ == .expired
#guard validity acc (expiry acc) (some ⟨2034, 6, 1⟩) false none ⟨2037, 5, 1⟩ == .provisionallyExtended
#guard validity acc (expiry acc) (some ⟨2034, 6, 1⟩) false (some (.refused ⟨2037, 3, 1⟩)) ⟨2037, 5, 1⟩ == .expired
#guard validity acc (expiry acc) (some ⟨2034, 6, 1⟩) false (some (.refused ⟨2037, 3, 1⟩)) ⟨2037, 2, 28⟩ == .provisionallyExtended
-- Renewal granted for ten years on 1 March 2037: valid until 31 December 2046.
#guard validity acc (expiry acc) (some ⟨2034, 6, 1⟩) false (some (.granted ⟨2037, 3, 1⟩ 10)) ⟨2040, 5, 1⟩ == .valid
#guard validity acc (expiry acc) (some ⟨2034, 6, 1⟩) false (some (.granted ⟨2037, 3, 1⟩ 10)) ⟨2047, 1, 1⟩ == .expired
-- A late application does not extend validity.
#guard validity acc (expiry acc) (some ⟨2035, 6, 1⟩) false none ⟨2037, 5, 1⟩ == .expired

-- Art. 14: revocation.
#guard revocation ⟨false, true, false, false, false, false, false, false⟩ == .mandatory
#guard revocation ⟨false, false, false, true, false, false, false, false⟩ == .mandatory
#guard revocation ⟨false, false, false, true, true, false, false, false⟩ == .noGround
#guard revocation ⟨false, false, false, false, false, false, true, false⟩ == .optional
#guard mustDelete false true == true

-- Art. 15(2): sell-off until 30 June 2039 at the most.
#guard graceCap (expiry acc) == ⟨2039, 6, 30⟩
#guard graceEnd (expiry acc) ⟨2040, 6, 30⟩ == ⟨2039, 6, 30⟩
#guard graceEnd (expiry acc) ⟨2038, 6, 30⟩ == ⟨2038, 6, 30⟩
#guard marketingAllowed (expiry acc) false (some ⟨2038, 6, 30⟩) ⟨2038, 1, 10⟩ == true
#guard marketingAllowed (expiry acc) false (some ⟨2038, 6, 30⟩) ⟨2038, 7, 1⟩ == false
#guard marketingAllowed (expiry acc) true (some ⟨2038, 6, 30⟩) ⟨2030, 1, 10⟩ == false
-- Second subparagraph: the latest national period applies everywhere, unless restricted.
def national : List (Date × Date) := [(expiry acc, ⟨2037, 6, 30⟩), (expiry acc, ⟨2041, 6, 30⟩), (⟨2035, 12, 31⟩, ⟨2038, 6, 30⟩)]
-- The 2041 period is capped at 30 June 2039, the latest of the three.
#guard commonGraceEnd national false == some ⟨2039, 6, 30⟩
#guard commonGraceEnd national true == none

-- Art. 16(2)(b): trial-results application by 31 December 2029.
#guard trialResultsDeadline acc == ⟨2029, 12, 31⟩
#guard restrictionAdmissible acc (.trialResults ⟨2029, 12, 31⟩) == true
#guard restrictionAdmissible acc (.trialResults ⟨2030, 1, 2⟩) == false
#guard restrictionAdmissible acc .healthOrEnvironment == true
#guard restrictionProcedure true == .art23_3
#guard restrictionProcedure false == .art23_2
-- Art. 16(1), C-36/11: no national authorisation procedure for a listed variety.
#guard nationalRestrictionLawful ⟨true, false⟩ == false
#guard nationalRestrictionLawful ⟨true, true⟩ == true

-- Art. 18: application lodged on 14 September 2026, decision by 14 December 2026 (a Monday).
#guard art18DecisionDeadline [] ⟨2026, 9, 14⟩ == ⟨2026, 12, 14⟩
-- Lodged on 30 November 2026: 28 February 2027 is a Sunday, so 1 March 2027.
#guard art18DecisionDeadline [] ⟨2026, 11, 30⟩ == ⟨2027, 3, 1⟩
#guard interimProhibition true ⟨2026, 9, 14⟩ none ⟨2026, 10, 1⟩ == true
#guard interimProhibition true ⟨2026, 9, 14⟩ (some ⟨2026, 9, 30⟩) ⟨2026, 10, 1⟩ == false
#guard interimProhibition false ⟨2026, 9, 14⟩ none ⟨2026, 10, 1⟩ == false

end EuLaw.Agriculture.VarietiesCatalogue.Tests
