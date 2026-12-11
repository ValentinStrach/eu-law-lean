import EuLawLean.Environment.RoHS

/-! Tests for Directive 2011/65/EU (RoHS 2), consolidated 02011L0065-20260701. -/

namespace EuLaw.Environment.RoHS

open EuLaw.Time EuLaw.InternalMarket

-- Arts. 20, 24 to 27: dates.
#guard inForce == ⟨2011, 7, 21⟩
#guard delegationPeriodEnd 0 == ⟨2016, 7, 21⟩
#guard delegationReportDeadline 0 == ⟨2016, 1, 21⟩
#guard delegationPeriodEnd 2 == ⟨2026, 7, 21⟩

-- Arts. 2 and 3: scope.
#guard laptop.inScope
#guard !({ exclusions := [.space] } : Equipment).inScope
#guard !({ category := .other, exclusions := [.pipeOrgan] } : Equipment).inScope
-- A 1 200 V DC inverter is EEE; a 1 100 V AC switchgear is not.
#guard ({ category := .other, ratings := [LowVoltage.volts .dc 1200] } : Equipment).inScope
#guard !({ category := .other, ratings := [LowVoltage.volts .ac 1100] } : Equipment).inScope
-- Art. 2(4)(f): the e-bike without type-approval stays in scope, the car does not.
#guard eBike.inScope
#guard !electricCar.inScope
-- Art. 3(5): a 230 V mains cable is a cable, a 400 V cable is not.
#guard isCable 230000 true
#guard !isCable 400000 true

-- Art. 4(3): groups and dates.
#guard laptop.group == .old
#guard mriScanner.group == .medical
#guard ivdAnalyser.group == .inVitroDiagnostic
#guard thermostat.group == .monitoringControl
#guard industrialController.group == .industrialMonitoring
#guard eBike.group == .otherOutside
#guard ({ category := .consumer, outsideScope2002_95 := true } : Equipment).group == .otherOutside
#guard !restricted laptop ⟨2006, 6, 30⟩ .lead
#guard restricted laptop ⟨2006, 7, 1⟩ .lead
#guard !restricted mriScanner ⟨2014, 7, 21⟩ .lead
#guard restricted mriScanner ⟨2014, 7, 22⟩ .lead
#guard !restricted ivdAnalyser ⟨2016, 7, 21⟩ .mercury
#guard restricted ivdAnalyser ⟨2016, 7, 22⟩ .mercury
#guard !restricted industrialController ⟨2017, 7, 21⟩ .cadmium
#guard restricted industrialController ⟨2017, 7, 22⟩ .cadmium
#guard !restricted eBike ⟨2019, 7, 21⟩ .lead
#guard restricted eBike ⟨2019, 7, 22⟩ .lead

-- Annex II: phthalates from 22 July 2019, categories 8 and 9 from 22 July 2021.
#guard !restricted laptop ⟨2019, 7, 21⟩ .dehp
#guard restricted laptop ⟨2019, 7, 22⟩ .dehp
#guard !restricted mriScanner ⟨2021, 7, 21⟩ .dibp
#guard restricted mriScanner ⟨2021, 7, 22⟩ .dibp
#guard !restricted toyRobot ⟨2020, 1, 1⟩ .dbp
#guard restricted toyRobot ⟨2020, 1, 1⟩ .dibp

-- Annex II limits: 0.1 % and 0.01 % by weight (substance mass, material mass in mg).
#guard withinLimit .mercury 1 1000
#guard !withinLimit .hexavalentChromium 11 10000
#guard withinLimit .cadmium 10 100000
#guard !withinLimit .cadmium 11 100000

-- Compliance of a laptop placed in 2026: a lead-free board passes; 0.5 % lead in a connector
-- fails; a 4 % lead copper alloy passes under Annex III entry 6(c).
/-- Art. 3(20): a lead-free circuit board (0.04 % lead). -/
def board : HomogeneousMaterial := { name := "board", mass := 50000, contents := [⟨.lead, 20⟩] }
/-- Art. 4(2): a connector pin with 0.5 % lead. -/
def connector : HomogeneousMaterial := { name := "pin", mass := 1000, contents := [⟨.lead, 5⟩] }
/-- Annex III entry 6(c): a copper alloy with 4 % lead. -/
def brass : HomogeneousMaterial :=
  { name := "brass", mass := 1000, contents := [⟨.lead, 40⟩], exemptions := [exIII_6c] }
#guard eeeComplies laptop ⟨2026, 3, 1⟩ [board]
#guard !eeeComplies laptop ⟨2026, 3, 1⟩ [board, connector]
#guard eeeComplies laptop ⟨2026, 3, 1⟩ [board, brass]
#guard !eeeComplies laptop ⟨2027, 7, 1⟩ [board, brass]
-- Out of scope: no restriction at all.
#guard eeeComplies electricCar ⟨2026, 3, 1⟩ [connector]

-- Art. 4(4): spare parts follow the host.
#guard sparePartComplies mriScanner ⟨2012, 1, 1⟩ ⟨2026, 1, 1⟩ [connector]
#guard !sparePartComplies mriScanner ⟨2015, 1, 1⟩ ⟨2026, 1, 1⟩ [connector]
/-- Annex II: a gasket with 0.5 % DEHP. -/
def dehpGasket : HomogeneousMaterial := { mass := 1000, contents := [⟨.dehp, 5⟩] }
#guard sparePartComplies laptop ⟨2018, 1, 1⟩ ⟨2026, 1, 1⟩ [dehpGasket]
#guard !sparePartComplies laptop ⟨2019, 8, 1⟩ ⟨2026, 1, 1⟩ [dehpGasket]
#guard sparePartComplies mriScanner ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ [dehpGasket]
-- Art. 4(4)(f): solder exempted under entry 7(a) when the host was placed.
/-- Annex III entry 7(a): high melting temperature solder with 90 % lead. -/
def hmSolder : HomogeneousMaterial :=
  { mass := 1000, contents := [⟨.lead, 900⟩], exemptions := [exIII_7a] }
#guard sparePartComplies laptop ⟨2026, 1, 1⟩ ⟨2028, 1, 1⟩ [hmSolder]
#guard !sparePartComplies laptop ⟨2027, 8, 1⟩ ⟨2028, 1, 1⟩ [hmSolder]

-- Art. 4(5): reused spare parts.
#guard reusedSparePartExempt mriScanner ⟨2013, 1, 1⟩ ⟨2024, 7, 21⟩ true true
#guard !reusedSparePartExempt mriScanner ⟨2013, 1, 1⟩ ⟨2024, 7, 22⟩ true true
#guard !reusedSparePartExempt mriScanner ⟨2015, 1, 1⟩ ⟨2020, 1, 1⟩ true true
#guard reusedSparePartExempt laptop ⟨2005, 1, 1⟩ ⟨2016, 6, 30⟩ true true
#guard !reusedSparePartExempt laptop ⟨2005, 1, 1⟩ ⟨2016, 7, 1⟩ true true
#guard !reusedSparePartExempt laptop ⟨2005, 1, 1⟩ ⟨2010, 1, 1⟩ true false

-- Annexes III and IV: which equipment an entry covers.
#guard exIII_8b.validFor industrialController ⟨2024, 7, 21⟩
#guard !exIII_8b.validFor industrialController ⟨2024, 7, 22⟩
#guard !exIII_8b.validFor laptop ⟨2010, 1, 1⟩
#guard exIII_46.validFor eBike ⟨2028, 5, 28⟩
#guard !exIII_46.validFor laptop ⟨2027, 1, 1⟩
#guard exIV_47.validFor mriScanner ⟨2028, 7, 21⟩
#guard !exIV_47.validFor mriScanner ⟨2028, 7, 22⟩
#guard !exIV_47.validFor laptop ⟨2026, 1, 1⟩
#guard !exIV_47.validFor thermostat ⟨2026, 1, 1⟩
#guard exIV_48.validFor thermostat ⟨2027, 6, 30⟩
#guard exIII_39b.validFor laptop ⟨2027, 12, 31⟩

-- Art. 5(2): validity periods.
#guard legacyAnnexIIIMax mriScanner == ⟨2021, 7, 21⟩
#guard legacyAnnexIIIMax ivdAnalyser == ⟨2023, 7, 21⟩
#guard legacyAnnexIIIMax industrialController == ⟨2024, 7, 21⟩
#guard legacyAnnexIIIMax eBike == ⟨2024, 7, 21⟩
#guard legacyAnnexIIIMax laptop == ⟨2016, 7, 20⟩
#guard legacyAnnexIVMax thermostat == some ⟨2021, 7, 21⟩
#guard legacyAnnexIVMax laptop == none
#guard durationLawful .itTelecom ⟨2027, 7, 1⟩ ⟨2032, 6, 30⟩
#guard !durationLawful .itTelecom ⟨2027, 7, 1⟩ ⟨2032, 7, 1⟩
#guard durationLawful .medical ⟨2027, 7, 1⟩ ⟨2034, 6, 30⟩

-- Art. 5(5): renewal at least 18 months before expiry; entry 6(c) expires on 30 June 2027.
#guard timely ⟨2025, 12, 31⟩ ⟨2027, 6, 30⟩
#guard !timely ⟨2026, 1, 1⟩ ⟨2027, 6, 30⟩
-- Entry 6(a) expires on 11 December 2026.
#guard exIII_6a.validFor laptop ⟨2026, 12, 11⟩
#guard !exIII_6a.validFor laptop ⟨2026, 12, 12⟩
#guard exIII_6aI.validFor laptop ⟨2027, 6, 30⟩
/-- Art. 5(5): entry 6(a) with a timely renewal application, pending. -/
def ex6aPending : Exemption := { exIII_6a with renewal := some { applied := ⟨2025, 6, 1⟩ } }
/-- Art. 5(5): entry 6(a) with a late renewal application, pending. -/
def ex6aLate : Exemption := { exIII_6a with renewal := some { applied := ⟨2025, 7, 1⟩ } }
#guard ex6aPending.validFor laptop ⟨2027, 3, 1⟩
#guard !ex6aLate.validFor laptop ⟨2027, 3, 1⟩
-- Art. 5(6): rejected on 1 March 2027, expiry between 1 March and 1 September 2028.
/-- Art. 5(6): entry 6(a), timely renewal rejected on 1 March 2027. -/
def ex6aRejected : Exemption :=
  { exIII_6a with
    renewal := some { applied := ⟨2025, 6, 1⟩, decision := some (⟨2027, 3, 1⟩, .rejected ⟨2028, 3, 1⟩) } }
#guard ex6aRejected.validFor laptop ⟨2028, 3, 1⟩
#guard !ex6aRejected.validFor laptop ⟨2028, 3, 2⟩
#guard rejectionExpiryLawful ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩
-- A late application renewed on 1 March 2027 until 30 June 2028: gap, then valid again.
/-- Art. 5(5): entry 6(a), late renewal application granted on 1 March 2027. -/
def ex6aLateRenewed : Exemption :=
  { exIII_6a with
    renewal := some { applied := ⟨2025, 7, 1⟩, decision := some (⟨2027, 3, 1⟩, .renewed ⟨2028, 6, 30⟩) } }
#guard !ex6aLateRenewed.validFor laptop ⟨2027, 1, 15⟩
#guard ex6aLateRenewed.validFor laptop ⟨2027, 3, 1⟩
#guard ex6aLateRenewed.validFor laptop ⟨2028, 6, 30⟩
#guard !ex6aLateRenewed.validFor laptop ⟨2028, 7, 1⟩
#guard rejectionExpiryLawful ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩
#guard !rejectionExpiryLawful ⟨2027, 3, 1⟩ ⟨2028, 9, 2⟩
#guard !rejectionExpiryLawful ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩

-- Art. 5(3) and (4), Directive 2025/2456 from 13 August 2027.
#guard addressee ⟨2027, 8, 12⟩ == .commission
#guard addressee ⟨2027, 8, 13⟩ == .agency
#guard acknowledgementDeadline [] ⟨2026, 12, 1⟩ == ⟨2026, 12, 16⟩
-- One month from 1 December 2026 ends on Friday 1 January 2027, a holiday: Monday 4 January.
#guard timelineDeadline [⟨2027, 1, 1⟩] ⟨2026, 12, 1⟩ == some ⟨2027, 1, 4⟩
#guard timelineDeadline [] ⟨2027, 9, 1⟩ == none
-- 45 days from 1 September 2027 end on Saturday 16 October: Monday 18 October.
#guard completenessDeadline [] ⟨2027, 9, 1⟩ == some ⟨2027, 10, 18⟩
#guard completenessDeadline [] ⟨2026, 9, 1⟩ == none
#guard completionLimitLawful 60 false
#guard !completionLimitLawful 61 false
#guard opinionsDeadline [] ⟨2027, 11, 2⟩ == ⟨2028, 11, 2⟩
#guard renewalDecisionDeadline [] ⟨2027, 9, 1⟩ ⟨2028, 9, 1⟩ == some ⟨2029, 6, 1⟩
#guard renewalDecisionDeadline [] ⟨2027, 8, 1⟩ ⟨2028, 9, 1⟩ == none

-- Art. 22: objection to a delegated act notified on Monday 2 March 2026.
#guard objectionEnd [] ⟨2026, 3, 2⟩ false == ⟨2026, 5, 4⟩
#guard objectionEnd [] ⟨2026, 3, 2⟩ true == ⟨2026, 7, 2⟩
#guard !mayEnterIntoForce [] ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ false false false
#guard mayEnterIntoForce [] ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ false false false
#guard mayEnterIntoForce [] ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ false false true

-- Art. 6(2).
#guard ({} : ReviewProposal).complete
#guard !({ socioeconomic := false } : ReviewProposal).complete

-- Arts. 7 to 16.
#guard ({} : ManufacturerFile).mayPlace
#guard ({ internalProductionControl := false, atLeastAsStringentProcedure := true } :
  ManufacturerFile).mayPlace
#guard !({ declarationOfConformity := false } : ManufacturerFile).mayPlace
#guard !({ ce := { affixing := { affixedBy := .importer } } } : ManufacturerFile).mayPlace
#guard ({} : ImporterCheck).mayPlace
#guard !({ ownNameAndAddress := false } : ImporterCheck).mayPlace
#guard ({} : DistributorCheck).mayMakeAvailable
#guard !({ documentsInLanguage := false } : DistributorCheck).mayMakeAvailable
#guard effectiveRole .distributor false true == .manufacturer
#guard effectiveRole .distributor false false == .distributor
#guard mandatable false false
#guard !mandatable false true
#guard keeps .importer == [.declarationOfConformity]
#guard retentionEnd ⟨2026, 12, 11⟩ == ⟨2036, 12, 11⟩
#guard identificationEnd ⟨2016, 2, 29⟩ == ⟨2026, 2, 28⟩
#guard ({} : Declaration).valid
#guard !({ translated := false } : Declaration).valid
#guard presumedCompliant true false false
#guard presumedCompliant false true false
#guard !presumedCompliant false false false

end EuLaw.Environment.RoHS
