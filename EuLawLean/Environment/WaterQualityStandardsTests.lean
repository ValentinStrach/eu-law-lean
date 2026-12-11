import EuLawLean.Environment.WaterQualityStandards

/-! Tests for Directive 2008/105/EC (environmental quality standards in water policy),
consolidated 02008L0105-20260510 (with Directives 2013/39/EU and (EU) 2026/805). -/

namespace EuLaw.Environment.WaterQualityStandards

open EuLaw.Time EuLaw.Environment.WaterFramework

-- Units: 0,08 µg/l is 80 000 000 fg/l; 1,7 × 10-7 µg/l is 170 fg/l.
#guard ug 8 2 == 80000000
#guard ug 17 8 == 170
#guard ug 1 0 == 1000000000

-- Annex I, Part A, footnote 9: hardness classes and their limits.
#guard hardnessClass 39 == .c1
#guard hardnessClass 40 == .c2
#guard hardnessClass 49 == .c2
#guard hardnessClass 50 == .c3
#guard hardnessClass 199 == .c4
#guard hardnessClass 200 == .c5

-- Sites used below.
def soft : Site := ⟨.inland, 30, false⟩
def hard : Site := ⟨.inland, 250, false⟩
def coastal : Site := ⟨.other, 250, false⟩
def drinking : Site := ⟨.inland, 120, true⟩

-- Annex I, Part A, entry 6: cadmium by hardness class.
#guard aaEQS .cadmium soft == .value (ug 8 2)
#guard aaEQS .cadmium ⟨.inland, 75, false⟩ == .value (ug 9 2)
#guard aaEQS .cadmium ⟨.inland, 150, false⟩ == .value (ug 15 2)
#guard aaEQS .cadmium hard == .value (ug 25 2)
#guard aaEQS .cadmium coastal == .value (ug 2 1)
#guard macEQS .cadmium soft == .value (ug 45 2)
#guard macEQS .cadmium coastal == .value (ug 15 1)

-- Entries 4, 20, 21, 22, 23: benzene, lead, mercury, naphthalene, nickel.
#guard aaEQS .benzene soft == .value (ug 10 0)
#guard aaEQS .benzene coastal == .value (ug 8 0)
#guard macEQS .benzene coastal == .value (ug 50 0)
#guard aaEQS .lead soft == .value (ug 12 1)
#guard aaEQS .lead coastal == .value (ug 13 1)
#guard macEQS .lead coastal == .value (ug 14 0)
#guard aaEQS .mercury soft == .blank
#guard macEQS .mercury coastal == .value (ug 7 2)
#guard matrixEQS .mercury .inland == .biota (ug 11 0) .fish
#guard aaEQS .naphthalene coastal == .value (ug 2 0)
#guard macEQS .naphthalene soft == .value (ug 130 0)
#guard aaEQS .nickel soft == .value (ug 2 0)
#guard aaEQS .nickel coastal == .value (ug 31 1)
#guard macEQS .nickel soft == .value (ug 82 1)

-- Entries 2, 5, 15, 16, 28, 30, 37, 44: biota and sediment.
#guard aaEQS .anthracene coastal == .value (ug 1 1)
#guard matrixEQS .brominatedDiphenylethers .other == .biota (ug 28 5) .fish
#guard macEQS .brominatedDiphenylethers coastal == .value (ug 14 3)
#guard aaEQS .fluoranthene soft == .value (ug 762 6)
#guard matrixEQS .fluoranthene .inland == .biota (ug 61 1) .crustaceansMolluscs
#guard matrixEQS .hexachlorobenzene .inland == .biota (ug 8 0) .fish
#guard matrixEQS .hexachlorobenzene .other == .biota (ug 1 0) .fish
#guard matrixEQS .pahs .inland == .biota (ug 6 1) .crustaceansMolluscs
#guard macEQS .benzoAPyrene coastal == .value (ug 5 2)
#guard matrixEQS .tributyltin .other == .sediment (ug 16 1)
#guard matrixEQS .dioxins .inland == .biota (ug 35 6) .fishCrustaceansMolluscs
#guard aaEQS .heptachlor soft == .value 170
#guard matrixEQS .heptachlor .other == .biota (ug 13 3) .fish

-- Entries 35, 46, 51, 56, 60, 65, 70.
#guard aaEQS .pfos soft == .coveredByGroup 65
#guard aaEQS .ethinylestradiol coastal == .value (ug 16 7)
#guard macEQS .ethinylestradiol soft == .notDerived
#guard macEQS .bisphenolA coastal == .value (ug 51 0)
#guard matrixEQS .bisphenolA .inland == .biota (ug 25 3) .crustaceansMolluscs
#guard macEQS .diclofenac soft == .value (ug 250 0)
#guard aaEQS .glyphosate drinking == .value (ug 1 1)
#guard aaEQS .glyphosate soft == .value (ug 867 1)
#guard aaEQS .glyphosate coastal == .value (ug 867 2)
#guard macEQS .glyphosate drinking == .notApplicable
#guard macEQS .glyphosate soft == .value (ug 3986 1)
#guard aaEQS .pfas coastal == .value (ug 44 4)
#guard matrixEQS .pfas .other == .biota (ug 77 3) .fish
#guard aaEQS .pesticidesSum soft == .value (ug 2 1)
#guard aaEQS .pesticidesSum coastal == .blank

-- Columns (1), (4), (11) to (13).
#guard Substance.mercury.entry == 21
#guard Substance.cadmium.cas == ["7440-43-9"]
#guard Substance.heptachlor.cas == ["76-44-8", "1024-57-3"]
#guard Substance.mercury.ubiquitousPBT
#guard Substance.cadmium.priorityHazardous && !Substance.cadmium.ubiquitousPBT
#guard !Substance.nickel.priorityHazardous && !Substance.nickel.accumulates
#guard Substance.diclofenac.accumulates && !Substance.diclofenac.priorityHazardous
#guard Substance.all.length == 22

-- Art. 3(2) and (3a): which standards apply.
#guard standards .benzene soft false == [.aa (ug 10 0), .mac (ug 50 0)]
#guard standards .mercury soft false == [.biota (ug 11 0) .fish]
#guard standards .tributyltin coastal true == [.sediment (ug 16 1), .mac (ug 15 4)]
#guard standards .pfos soft false == []
#guard standards .pahs soft true == [.biota (ug 6 1) .crustaceansMolluscs]

-- Annex I, Part B: cadmium 0,2/0,3/0,2/0,25 µg/l (mean 0,2375) passes at 250 mg CaCO3/l but
-- fails at 30 mg CaCO3/l.
def cdObs : Observation := { water := [ug 2 1, ug 3 1, ug 2 1, ug 25 2] }
#guard (standards .cadmium hard false).all (fun st => !(st.outcome 0 cdObs).fails)
#guard (standards .cadmium soft false).any (fun st => (st.outcome 0 cdObs).fails)
-- Mercury in fish: 9 µg/kg passes, a mean of 12 µg/kg fails.
#guard (Standard.biota (ug 11 0) .fish).outcome 0 { matrix := [ug 9 0] } == .complies
#guard (Standard.biota (ug 11 0) .fish).outcome 0 { matrix := [ug 10 0, ug 14 0] } == .exceeds
-- Art. 3(3b): heptachlor below a limit of quantification of 0,00001 µg/l (above the EQS) is not
-- considered; below a limit of quantification at the EQS it complies.
#guard meanOutcome (ug 17 8) (some (ug 1 5)) [] == .notConsidered
#guard meanOutcome (ug 17 8) (some (ug 17 8)) [] == .complies

-- Art. 4 and chemical status: benzene peaks of 60 µg/l inside a mixing zone.
def benzeneHigh : Observation := { water := [ug 60 0, ug 20 0] }
def benzeneLow : Observation := { water := [ug 1 0, ug 2 0] }
def pZone : MonitoringPoint := ⟨true, fun s => if s == .benzene then benzeneHigh else {}⟩
def pRest : MonitoringPoint := ⟨false, fun s => if s == .benzene then benzeneLow else {}⟩
def validZone : MixingZone := ⟨true, true, true⟩
def body (z : MixingZone) : Assessment :=
  { site := soft, substances := [.benzene, .cadmium], acuteRisk := fun _ => false,
    metalBackground := 0, zone := z, points := [pZone, pRest], rbspCompliant := true }
#guard (body validZone).chemicalStatus == .good
#guard (body noZone).chemicalStatus == .failingToAchieveGood
-- A zone that is not proportionate (Art. 4(3)(b)) gives no relief.
#guard (body ⟨true, true, false⟩).chemicalStatus == .failingToAchieveGood
-- Art. 8d(3): a failing river basin specific pollutant.
def bodyRbsp : Assessment := { body validZone with rbspCompliant := false }
#guard bodyRbsp.chemicalStatus == .failingToAchieveGood
#guard planDescribesZones true true false == false
#guard planDescribesZones false false false

-- Annex I, Part B, point 3(a): lead at 1,5 µg/l fails the 1,2 µg/l AA-EQS, unless a natural
-- background of 0,5 µg/l is taken into account.
def leadPoint : MonitoringPoint := ⟨false, fun s => if s == .lead then
  { water := [ug 15 1, ug 15 1] } else {}⟩
def leadBody (bg : Nat) : Assessment :=
  { site := soft, substances := [.lead], acuteRisk := fun _ => false, metalBackground := bg,
    zone := noZone, points := [leadPoint], rbspCompliant := true }
#guard (leadBody 0).chemicalStatus == .failingToAchieveGood
#guard (leadBody (ug 5 1)).chemicalStatus == .good

-- Art. 3(1a) and (8b): regimes and dates.
#guard regime 21 == .revised2027
#guard regime 5 == .revised2027
#guard regime 20 == .revised2015
#guard regime 6 == .original
#guard regime 35 == .new2018
#guard regime 65 == .new2027
#guard effectiveFrom (regime Substance.pfas.entry) false == ⟨2027, 12, 22⟩
#guard goodStatusBy (regime 65) false == ⟨2039, 12, 22⟩
#guard goodStatusBy (regime 20) false == ⟨2021, 12, 22⟩
#guard effectiveFrom (regime 20) true == ⟨2018, 12, 22⟩
#guard goodStatusBy (regime 20) true == ⟨2027, 12, 22⟩
#guard goodStatusBy .original false == ⟨2015, 12, 22⟩
#guard maxExtendedGoal .revised2027 true == none
#guard maxExtendedGoal .new2018 false == none

-- Art. 3(1b): following plan period.
#guard rbspEffective ⟨2026, 6, 1⟩ == some ⟨2027, 12, 22⟩
#guard rbspEffective ⟨2027, 12, 22⟩ == some ⟨2033, 12, 22⟩

-- Arts. 12 to 14.
#guard entryIntoForce == ⟨2009, 1, 13⟩
#guard transpositionDeadline == ⟨2010, 7, 13⟩
#guard repealDate == ⟨2012, 12, 22⟩

-- Art. 5: inventory.
#guard inInventory ⟨true⟩ == false
#guard inInventory ⟨false⟩
#guard inventoryReferenceYear 0 == 2012
#guard inventoryReferenceYear 2 == 2024
#guard portalReportingIntervalOk 6 && !portalReportingIntervalOk 7

-- Art. 6.
#guard transboundaryDefence true true true
#guard !transboundaryDefence true true false

-- Art. 8b: watch list.
#guard watchListSizeOk 10 && !watchListSizeOk 11
#guard echaReport 0 == ⟨2028, 2, 1⟩
#guard watchListUpdate 0 == ⟨2028, 5, 1⟩
#guard watchListUpdate 1 == ⟨2031, 5, 1⟩
-- A Member State of 357 592 km2 and 83.2 million inhabitants: 1 + 1 + 6 + 17 = 25 stations.
#guard minStations 357592 83200000 == 25
-- A Member State of 316 km2 and 520 000 inhabitants: one station.
#guard minStations 316 520000 == 1
-- 90 000 km2 is 1.5 units of 60 000, rounded up to 2.
#guard roundDiv 90000 60000 == 2
#guard minSamplesPerYear .water == 2 && minSamplesPerYear .biota == 1
-- Included on 1 May 2028: monitoring starts by Wednesday 1 November 2028 and a start on that
-- date ends on Friday 1 November 2030.
#guard monitoringStartBy [] ⟨2028, 5, 1⟩ == ⟨2028, 11, 1⟩
#guard monitoringEnd [] ⟨2028, 11, 1⟩ == ⟨2030, 11, 1⟩
#guard !mayStay .microplastics true false
#guard mayStay .antimicrobialResistance true true
#guard mayStay .substance true false

-- Art. 8a(3) to (5).
#guard estrogenSitesOk 25 357592 83200000 && !estrogenSitesOk 24 357592 83200000
#guard estrogenMinSamplesPerYear == 4
-- Data reported on 31 March 2032: 18 months end on Friday 30 September 2033.
#guard estrogenReportDeadline [] ⟨2032, 3, 31⟩ == ⟨2033, 9, 30⟩

-- Art. 9a.
#guard delegationEnd == ⟨2032, 5, 10⟩
-- Notified on 15 January 2027: two months end on Monday 15 March 2027; four months end on
-- Saturday 15 May 2027, so on Monday 17 May 2027.
#guard objectionEnd [] ⟨2027, 1, 15⟩ false == ⟨2027, 3, 15⟩
#guard objectionEnd [] ⟨2027, 1, 15⟩ true == ⟨2027, 5, 17⟩

-- Annex II, Part C.
#guard (partC.find? (·.entry == 6)).map (·.aa) == some (ug 6 1)
#guard (partC.find? (·.entry == 2)).map (·.mac) == some none
#guard rbspStandard none (some 5) == some 5

-- Art. 8a(2).
#guard reducedMonitoringAllowed .pfas true true
#guard !reducedMonitoringAllowed .mercury true false
#guard matrixIntervalOk 1 false && !matrixIntervalOk 3 false && matrixIntervalOk 3 true

end EuLaw.Environment.WaterQualityStandards
