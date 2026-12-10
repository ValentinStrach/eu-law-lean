import EuLawLean.Energy.Nuclear

/-!
# Euratom and nuclear acts: tests

Worked cases for `Nuclear.lean` (Regs. 1493/93, 2021/100, 2021/101 and 2025/1304). Figures
checked against the OJ texts retrieved from CELLAR; dates against the calendar.
-/

namespace EuLaw.Energy.NuclearTests

open EuLaw.Time EuLaw.Energy.Nuclear

/-! ## Regulation 1493/93 -/

section Shipments
open Shipments

-- Art. 11(1): published 19 June 1993, in force 9 July 1993; Art. 8 date before that.
#guard entryIntoForce == ⟨1993, 7, 9⟩

/-- A sealed source above the exemption levels, from Belgium to France, 10 December 2026. -/
def sealed : Shipment := ⟨.sealedSource, true, true, ⟨2026, 12, 10⟩⟩
/-- A non-sealed radiopharmaceutical shipment. -/
def unsealed : Shipment := ⟨.otherRelevantSource, true, true, ⟨2026, 12, 10⟩⟩
/-- A waste shipment in 1993 and one in 2026. -/
def waste1993 : Shipment := ⟨.radioactiveWaste, true, true, ⟨1993, 11, 2⟩⟩
def waste2026 : Shipment := ⟨.radioactiveWaste, true, true, ⟨2026, 12, 10⟩⟩

#guard inScope sealed && needsPriorDeclaration sealed
#guard inScope unsealed && !needsPriorDeclaration unsealed && needsQuarterlyReturn unsealed
#guard needsPriorDeclaration waste1993
-- Art. 11(2): from 1 January 1994, waste shipments fall under the waste directives only.
#guard !inScope waste2026
-- Below the exemption levels, or within one Member State: outside the Regulation.
#guard !inScope { sealed with aboveExemption := false }
#guard !inScope { sealed with betweenMemberStates := false }
#guard !inScope { sealed with substance := .nuclearMaterial }

/-- A declaration stamped on 15 March 2024 by the authority of destination, for caesium-137
    sources up to 400 GBq. -/
def decl : Declaration :=
  { stage := .receivedByHolder, stampDate := ⟨2024, 3, 15⟩, substance := .sealedSource,
    maxActivity := 400000000000, holder := 1, consignee := 2, authorities := [10] }

def planned (d : Date) (act : Nat) : Planned :=
  { substance := .sealedSource, sameCharacteristics := true, activity := act, holder := 1,
    consignee := 2, authorities := [10], date := d }

-- Art. 5(2): valid three years from stamping, up to 15 March 2027.
#guard validUntil decl == ⟨2027, 3, 15⟩
#guard covers decl (planned ⟨2026, 12, 10⟩ 370000000000)
#guard covers decl (planned ⟨2027, 3, 15⟩ 370000000000)
#guard !covers decl (planned ⟨2027, 3, 16⟩ 370000000000)
-- Art. 5(1): above the declared activity, or before the stamp.
#guard !covers decl (planned ⟨2026, 12, 10⟩ 500000000000)
#guard !covers decl (planned ⟨2024, 3, 14⟩ 1)
-- Art. 4(2): still at the authority.
#guard !covers { decl with stage := .stamped } (planned ⟨2026, 12, 10⟩ 1)
-- Leap day stamp: validity ends 28 February 2027.
#guard validUntil { decl with stampDate := ⟨2024, 2, 29⟩ } == ⟨2027, 2, 28⟩

#guard mayShip sealed (planned ⟨2026, 12, 10⟩ 1) [decl]
#guard !mayShip sealed (planned ⟨2026, 12, 10⟩ 1) []
#guard mayShip unsealed (planned ⟨2026, 12, 10⟩ 1) []

#guard DeclStage.drafted.next == some .sentToAuthority
#guard DeclStage.receivedByHolder.next == none

-- Art. 6: returns within 21 days of each quarter end.
#guard returnsApply 1993 3 && !returnsApply 1993 2
#guard returnDeadline [] 1993 3 == ⟨1993, 10, 21⟩
#guard returnDeadlineFor [] ⟨2026, 12, 10⟩ == ⟨2027, 1, 21⟩
-- Third quarter 2023: 21 October 2023 is a Saturday, so Monday 23 October.
#guard returnDeadline [] 2023 3 == ⟨2023, 10, 23⟩
-- A holiday on Thursday 21 January 2027 moves it to Friday 22 January.
#guard returnDeadline [⟨2027, 1, 21⟩] 2026 4 == ⟨2027, 1, 22⟩
#guard quarterOf ⟨2026, 12, 10⟩ == 4 && quarterOf ⟨2026, 4, 1⟩ == 2

/-- Deliveries of a quarter: three of nuclide 137 and one of nuclide 60 to consignee 2. -/
def ds : List Delivery :=
  [⟨2, 137, 100, .sealedSource⟩, ⟨2, 137, 250, .sealedSource⟩, ⟨2, 60, 40, .sealedSource⟩,
   ⟨2, 137, 50, .sealedSource⟩, ⟨3, 137, 999, .otherRelevantSource⟩]

#guard totalActivity ds 2 137 == 400
#guard deliveryCount ds 2 137 == 3
#guard highestSingle ds 2 137 == 250
#guard totalActivity ds 2 60 == 40 && deliveryCount ds 3 137 == 1
#guard deliveryCount ds 4 137 == 0

end Shipments

/-! ## Regulation 2021/100 -/

section Decommissioning
open Decommissioning

#guard entryIntoForce == ⟨2021, 2, 21⟩
#guard inPeriod ⟨2026, 12, 10⟩ && !inPeriod ⟨2028, 1, 1⟩
#guard interimDeadline == ⟨2025, 1, 1⟩
#guard finalDeadline == ⟨2032, 12, 31⟩

-- Art. 8: EUR 10 million of Kozloduy costs: at most EUR 5 million from the Union.
#guard maxUnionContribution .kozloduy false 10000000 == 5000000
#guard remainder .kozloduy false 10000000 == 5000000
#guard coFinancer .kozloduy == some .BG && coFinancer .bohunice == some .SK
-- Odd amount: rounding down favours the Union budget.
#guard maxUnionContribution .bohunice false 1001 == 500
#guard remainder .bohunice true 1001 == 0
#guard maxUnionContribution .jrc false 1001 == 1001

-- Art. 4(3): moving EUR 5 million from the JRC to Kozloduy after the evaluation.
def moved : Split := ⟨68000000, 55000000, 343000000⟩
#guard redistributionAllowed true initialSplit moved
#guard !redistributionAllowed false initialSplit moved
#guard !redistributionAllowed true initialSplit ⟨70000000, 55000000, 343000000⟩

#guard eligible .jrc .deepGeologicalDisposal && !eligible .kozloduy .deepGeologicalDisposal
#guard !eligible .bohunice .liabilityTransferPreparation
#guard eligible .kozloduy .humanResources && !eligible .jrc .unrelated
#guard JrcSite.petten.host == .NL && JrcSite.ispra.host == .IT
#guard !liabilityTransferLawful false true && liabilityTransferLawful true true

#guard mayEnterBeyond2027 true 2029 && !mayEnterBeyond2027 false 2028
#guard governingRegulation true == "Regulation (Euratom) No 1368/2013"

end Decommissioning

/-! ## Regulation 2021/101 -/

section Ignalina
open Ignalina

-- Art. 8: 86 % of EUR 1 million; Lithuania and other sources bear EUR 140 000.
#guard maxUnionContribution false 1000000 == 860000
#guard maxUnionContribution true 1000000 == 1000000
#guard disseminationFundedBy == .jrc
#guard priority .P5 == 3 && keySafety .P2 && !keySafety .P3
#guard !eligible .deepGeologicalDisposal && eligible .dismantling
#guard interimDeadline == ⟨2025, 1, 1⟩ && finalDeadline == ⟨2032, 12, 31⟩
#guard decide (graphiteDesignDeadline < ⟨2027, 1, 1⟩)

end Ignalina

/-! ## Regulation 2025/1304 -/

section Research
open EuratomResearch

#guard inPeriod ⟨2026, 12, 10⟩ && !inPeriod ⟨2025, 12, 31⟩
#guard decide (entryIntoForce < repealOf2021_765)
#guard finalDeadline == ⟨2031, 12, 31⟩

-- Art. 4(2): moving EUR 10 million from fission to fusion is lawful; touching the JRC is not.
#guard lawfulDistribution ⟨262532225, 105339356, 230475223⟩
#guard !lawfulDistribution ⟨252532225, 125339356, 220475223⟩
#guard indirectTotal == 367871581

-- Art. 4(3): 6 % cap.
#guard adminWithinCap indirectTotal 22000000
#guard !adminWithinCap indirectTotal 23000000

#guard mayAssociate .candidate true ⟨false, false, false⟩ ⟨false, false, false, false⟩
#guard mayAssociate .other false ⟨true, true, true⟩ ⟨true, true, true, true⟩
#guard !mayAssociate .other true ⟨true, false, true⟩ ⟨true, true, true, true⟩
#guard !partsMayBeExcluded .candidate && partsMayBeExcluded .neighbourhood

#guard objectionPossible false .exclusiveLicence && !objectionPossible false .nonExclusiveLicence
#guard objectionPossible true .nonExclusiveLicence
#guard royaltyFreeAccess .fusionForEnergy true false && !royaltyFreeAccess .other true false

-- Art. 10(3): EUR 600 000 + 300 000 on EUR 1 million of eligible costs, different costs.
#guard cumulativeOk false [600000, 300000] 1000000
#guard !cumulativeOk false [700000, 400000] 1000000
#guard !cumulativeOk true [100, 100] 1000000
#guard sealOfExcellence true true true && !sealOfExcellence true true false

-- Art. 15(5): balance paid 30 June 2027: audits until 30 June 2029.
#guard auditAllowed ⟨2027, 6, 30⟩ ⟨2029, 6, 30⟩
#guard !auditAllowed ⟨2027, 6, 30⟩ ⟨2029, 7, 1⟩

#guard reimbursedPersons true == 2
#guard governingRegulation true == "Regulation (Euratom) 2021/765"

end Research

end EuLaw.Energy.NuclearTests
