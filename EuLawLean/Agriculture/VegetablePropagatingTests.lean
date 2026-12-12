import EuLawLean.Agriculture.VegetablePropagating

/-!
# Tests for the marketing of vegetable propagating and planting material, Directive 2008/72/EC

Realistic cases for scope (Arts. 1 and 2, Annex II), supplier duties and records (Arts. 3, 5,
6), the marketing verdict (Arts. 8 to 12, 24), free movement (Arts. 14, 15), third countries
(Art. 16), control (Arts. 19, 20), the committee (Art. 21) and final provisions (Arts. 25, 26).
-/

namespace EuLaw.Agriculture.VegetablePropagating.Tests

open EuLaw.Time
open EuLaw.Agriculture.VegetablePropagating

/-! ## Scope -/

-- Tomato plantlets; leek transplants; Florence fennel (Azoricum Group) and a fennel of another group.
def tomatoPlants : Material := ⟨some .solanumLycopersicum, false, false, false, false⟩
def leekPlants : Material := ⟨some .alliumPorrum, false, false, false, false⟩
def florenceFennel : Material := ⟨some .foeniculumVulgare, true, false, false, false⟩
def otherFennel : Material := ⟨some .foeniculumVulgare, false, false, false, false⟩
-- A non-listed rootstock (e.g. an interspecific Cucurbita hybrid) on which cucumber is grafted.
def graftRootstock : Material := ⟨none, false, false, true, false⟩
-- A non-listed rootstock with nothing grafted on it; tomato seed; plantlets packed for export.
def plainRootstock : Material := ⟨none, false, false, false, false⟩
def tomatoSeed : Material := ⟨some .solanumLycopersicum, false, true, false, false⟩
def exportPlants : Material := ⟨some .capsicumAnnuum, false, false, false, true⟩

#guard inScope tomatoPlants == true
#guard inScope leekPlants == true
#guard inScope florenceFennel == true
#guard inScope otherFennel == false
#guard inScope graftRootstock == true
#guard inScope plainRootstock == false
#guard inScope tomatoSeed == false
#guard inScope exportPlants == false
-- Annex II: sweet corn needs a listed group; lettuce is listed with all varieties.
#guard annexII ⟨some .zeaMays, false, false, false, false⟩ == false
#guard annexII ⟨some .lactucaSativa, false, false, false, false⟩ == true
#guard schedulePart .planting == .partA
#guard schedulePart .propagating == .partB

/-! ## Definitions, supplier duties, records -/

#guard isSupplier true [.producing, .marketing] == true
#guard isSupplier false [.marketing] == false
#guard isMarketing [.displayingOrOffering] == true
#guard isMarketing [] == false
#guard (Body.delegate true true false).qualifies == true
#guard (Body.delegate true false false).qualifies == false
#guard (Body.stateRegional false).qualifies == false
#guard checkerOk .accreditedSupplier == true
#guard checkerOk .other == false
-- A nursery producing tomato plantlets, a distributor reselling packed plants, a market stall.
#guard (art5Duties ⟨false, false⟩).length == 4
#guard art5Duties ⟨true, false⟩ == [.tradeRecords]
#guard art5Duties ⟨true, true⟩ == []
-- Records dated 10 March 2026 are kept until 10 March 2027 inclusive.
#guard mayDiscard ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ == false
#guard mayDiscard ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ == true
-- A record dated 29 February 2028 runs to 28 February 2029.
#guard mayDiscard ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ == false
#guard mayDiscard ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ == true
-- Art. 5(3): ToBRFV-type quarantine finding; schedule organism at 3 against 2 normally allowed.
#guard mustReport true 0 0 == true
#guard mustReport false 3 2 == true
#guard mustReport false 2 2 == false
-- Art. 6: a producer accredited for producing who starts preserving needs a renewal.
#guard renewalNeeded [Activity.producing] [.producing, .preservingOrTreating] == true
#guard renewalNeeded [Activity.producing, .marketing] [.marketing] == false
#guard accreditable true false == false

/-! ## Marketing verdict -/

def tomatoCase : Case := witnessCase
def unaccredited : Case :=
  ⟨tomatoPlants, .ordinary, false, true, ⟨true, true, false⟩, ⟨true, false, false, false⟩, true,
    ⟨true, true, false, false⟩, false, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩
def trialMaterial : Case :=
  ⟨tomatoPlants, .trialsOrScience, false, false, ⟨true, true, false⟩, ⟨true, false, false, false⟩,
    true, ⟨true, true, false, false⟩, false, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩
def unacceptedVariety : Case :=
  ⟨tomatoPlants, .ordinary, true, true, ⟨true, false, true⟩, ⟨true, false, false, false⟩, true,
    ⟨true, true, false, false⟩, false, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩
def mixedNoRecords : Case :=
  ⟨tomatoPlants, .ordinary, true, true, ⟨true, true, false⟩, ⟨true, true, true, false⟩, true,
    ⟨true, true, false, false⟩, false, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩
def statementMixedIn : Case :=
  ⟨tomatoPlants, .ordinary, true, true, ⟨true, true, false⟩, ⟨true, false, false, false⟩, true,
    ⟨true, true, true, false⟩, false, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩
def localGrower : Case :=
  ⟨tomatoPlants, .ordinary, true, true, ⟨true, true, false⟩, ⟨true, false, false, false⟩, false,
    ⟨false, false, false, false⟩, true, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩
def noDateFixed : Case :=
  ⟨tomatoPlants, .ordinary, false, false, ⟨false, false, false⟩, ⟨false, false, false, false⟩,
    false, ⟨false, false, false, false⟩, false, none, ⟨2027, 3, 15⟩⟩
def graftedCucumber : Case :=
  ⟨graftRootstock, .ordinary, true, true, ⟨false, false, false⟩, ⟨true, false, false, false⟩, true,
    ⟨true, true, false, false⟩, false, some ⟨1993, 1, 1⟩, ⟨2027, 3, 15⟩⟩

#guard verdict tomatoCase == .permitted
#guard verdict unaccredited == .refused .notAccredited
#guard verdict trialMaterial == .permitted
#guard verdict unacceptedVariety == .refused .varietyNotAccepted
#guard verdict mixedNoRecords == .refused .lots
#guard verdict statementMixedIn == .refused .document
#guard verdict localGrower == .permitted
#guard verdict noDateFixed == .notYetApplicable
#guard verdict graftedCucumber == .permitted
-- Art. 9(2): a species not under Directive 2002/55/EC with a variety accepted in one Member State.
#guard varietyOk true ⟨false, false, true⟩ == true
#guard varietyOk true ⟨false, true, false⟩ == false
-- Art. 11(2): retail sale of plants to a home gardener with product information only.
#guard labellingOk true false true == true
#guard labellingOk false false true == false
#guard art12Exempt true true true == true
#guard art12Exempt false true true == false
-- Art. 13: relaxed requirements only with a measure, never against plant health.
#guard scheduleMet false true true true == true
#guard scheduleMet false true false true == false
-- Art. 9(3): Common Catalogue publication on 1 June 2026.
#guard freeOfVarietalRestrictions (some ⟨2026, 6, 1⟩) ⟨2026, 7, 1⟩ == true
#guard freeOfVarietalRestrictions none ⟨2026, 7, 1⟩ == false
-- Art. 9(2), applying Art. 12(1) of Directive 2002/55/EC: accepted 2026, valid to end 2036.
#guard acceptanceExpiry ⟨2026, 5, 4⟩ == ⟨2036, 12, 31⟩

/-! ## Free movement, third countries -/

#guard restrictionLawful .growingMedium true false false == false
#guard restrictionLawful .growingMedium false false false == true
#guard restrictionLawful .variety true true false == false
#guard restrictionLawful .variety true false false == true
#guard art15ConditionAllowed false false (some ⟨1990, 6, 1⟩) == true
#guard art15ConditionAllowed false false (some ⟨1992, 4, 29⟩) == false
#guard art15ConditionAllowed true false (some ⟨1990, 6, 1⟩) == false
#guard equivalent allGuarantees == true
#guard nationalImportAllowed true none ⟨2027, 1, 1⟩ == false
#guard nationalImportAllowed false (some ⟨2031, 12, 31⟩) ⟨2031, 6, 1⟩ == true
#guard importEnd (some ⟨2025, 1, 1⟩) == ⟨2029, 12, 31⟩
#guard importConditionsOk false false true == true

/-! ## Control, committee, final provisions -/

#guard art17Ok true false == false
#guard art19Action .remediable == .ensureCompliance
#guard notifications true == [.commission, .nationalAuthorities]
#guard measureInForce true true == false
#guard performerOk .privateBody == false
#guard performerOk .legalPersonUnderState == true
-- Art. 20(5): EUR 120 000 contribution against EUR 100 000 appropriations.
#guard contributionOk 12000000 10000000 == false
#guard periodMonths (procedureFor .annexIIAmendment) == 3
#guard periodMonths (procedureFor .equivalence) == 1
-- A draft referred on 15 January 2027 under Art. 21(2): last day 15 February 2027.
#guard periodLastDay ⟨2027, 1, 15⟩ .art21_2 == (Date.mk 2027 2 15).toDays
#guard articleApplies 16 none ⟨2027, 1, 1⟩ == true
#guard articleApplies 11 (some ⟨2028, 1, 1⟩) ⟨2027, 1, 1⟩ == false
#guard correlation 23 == some 22
#guard correlation 9 == some 9
#guard correlation 30 == none

end EuLaw.Agriculture.VegetablePropagating.Tests
