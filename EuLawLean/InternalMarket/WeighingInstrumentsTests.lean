import EuLawLean.InternalMarket.WeighingInstruments

/-!
# Directive 2014/31/EU (non-automatic weighing instruments): tests

Realistic cases run through `EuLaw.InternalMarket.WeighingInstruments`: scope by category of
use (including the police weighbridge of C-283/23), Table 1 for typical shop, jewellery,
laboratory and platform scales, the maximum permissible errors of Table 3, influence
quantities, economic operators, conformity routes, markings and inscriptions, notified bodies
and the safeguard procedure.
-/

namespace EuLaw.InternalMarket.WeighingInstrumentsTests

open EuLaw.Time EuLaw.InternalMarket.WeighingInstruments

/-! ## Scope (Arts. 1 to 5) -/

-- Art. 1(2)(a): a market stall scale is a regulated use.
#guard scope {} == .regulatedUse
-- Art. 1(2)(b): a postal scale computing postage.
#guard scope { use := .paymentCalculation } == .regulatedUse
-- Art. 1(2)(d): a hospital patient scale.
#guard scope { use := .medicalWeighing } == .regulatedUse
-- Art. 1(2)(e): a pharmacy balance for prescriptions.
#guard scope { use := .pharmacyOrLaboratory } == .regulatedUse
-- Art. 1(2)(f): a prepackaging line check scale.
#guard scope { use := .retailPriceOrPrepackage } == .regulatedUse
-- Art. 1(2)(g): a bathroom scale at home.
#guard scope { use := .other } == .otherUse
-- Art. 2(2): an automatic checkweigher is outside.
#guard scope { operatorIntervention := false } == .outside
-- C-283/23: police weighing a lorry for criminal road haulage rules.
#guard scope { use := .lawsOrCourt, publicAuthorityUser := true, commercialUser := false } == .regulatedUse
-- Art. 3(2): a non-compliant scale may not be put into service at a shop counter.
#guard mayPutIntoService .regulatedUse false == false
#guard mayPutIntoService .otherUse false == true
-- Art. 4: the label printer connected to a price-computing scale but used for stock only.
#guard subjectToEssentialRequirements true false == false
#guard subjectToEssentialRequirements true true == true

/-! ## Annex I: Table 1 -/

-- Shop scale class III, Max 15 kg, e = 5 g, Min 100 g.
#guard shopScale.ok
#guard shopScale.n == 3000
-- Jewellery balance class II, Max 600 g, e = 0.01 g (n = 60 000), Min 0.2 g.
def jewellery : Design := { cls := .high, e := 10000, d := 10000, max := 600000000, min := 200000 }
#guard jewellery.ok
-- Same balance with Min 0.1 g is below 20 e.
#guard !({ jewellery with min := 100000 } : Design).ok
-- Analytical balance class I, Max 220 g, d = 0.1 mg, e = 1 mg (auxiliary device), Min 10 mg.
def analytical : Design :=
  { cls := .special, e := 1000, d := 100, max := 220000000, min := 10000, auxiliary := true }
#guard analytical.ok
-- With an auxiliary device Min uses d: 100 d = 10 mg; 9 mg is too low.
#guard !({ analytical with min := 9000 } : Design).ok
-- Microbalance class I, d = 0.001 mg (below 10^-4 g), e = 1 mg, Max 6 g (n = 6 000 < 50 000).
def micro : Design :=
  { cls := .special, e := 1000, d := 1, max := 6000000, min := 100, auxiliary := true }
#guard micro.ok
-- The same with d = 0.2 mg loses the point 3.1 exception and needs n >= 50 000: fails.
#guard !({ micro with d := 200 } : Design).ok
-- An auxiliary indicating device on a class III scale is not allowed.
#guard !({ shopScale with auxiliary := true, d := 1000000 } : Design).ok
-- e = 3 g is not of the form 1, 2 or 5 x 10^k.
#guard !({ shopScale with e := 3000000, d := 3000000 } : Design).ok
-- Platform scale class III, Max 300 kg, e = 100 g (n = 3 000), Min 2 kg.
def platform : Design :=
  { cls := .medium, e := 100000000, d := 100000000, max := 300000000000, min := 2000000000 }
#guard platform.ok
-- Weighbridge class IIII, Max 60 t, e = 50 kg would be n = 1 200 > 1 000: fails; class III passes.
def bridge : Design :=
  { cls := .ordinary, e := 50000000000, d := 50000000000, max := 60000000000000, min := 500000000000 }
#guard !bridge.ok
#guard ({ bridge with cls := .medium, min := 1000000000000 } : Design).ok
-- Class III with e = 1 g needs at least 100 intervals: Max 50 g fails.
#guard !({ cls := .medium, e := 1000000, d := 1000000, max := 50000000, min := 20000000 } : Design).ok

/-! ## Annex I: maximum permissible errors (Table 3) -/

-- Class III, e = 5 g: 2 kg load (400 e) MPE 2.5 g; 5 kg (1 000 e) 5 g; 12 kg (2 400 e) 7.5 g.
#guard mpe .medium 5000000 2000000000 == 2500000
#guard mpe .medium 5000000 5000000000 == 5000000
#guard mpe .medium 5000000 12000000000 == 7500000
-- In service the MPE doubles: 15 g at 12 kg.
#guard mpeInService .medium 5000000 12000000000 == 15000000
-- Boundaries: exactly 500 e is still 0.5 e, 505 e is 1 e.
#guard mpeHalfE .medium 5000000 2500000000 == 1
#guard mpeHalfE .medium 5000000 2525000000 == 2
-- Class II, e = 0.01 g: 40 g load (4 000 e) 0.005 g; 100 g (10 000 e) 0.01 g.
#guard mpe .high 10000 40000000 == 5000
#guard mpe .high 10000 100000000 == 10000
-- Class I, e = 1 mg: 220 g (220 000 e) 1.5 mg.
#guard mpe .special 1000 220000000 == 1500
-- Class IIII, e = 50 kg weighbridge: 20 t (400 e) is 75 kg.
#guard mpe .ordinary 50000000000 20000000000000 == 75000000000
-- A 2 kg load shown as 2.002 kg on the shop scale: within 2.5 g on verification.
#guard withinMPE .medium 5000000 2000000000 2002000000 false
-- Shown as 1.997 kg: 3 g off, outside on verification, inside in service.
#guard !withinMPE .medium 5000000 2000000000 1997000000 false
#guard withinMPE .medium 5000000 2000000000 1997000000 true

/-! ## Annex I: influence quantities, indication, direct sales, units -/

#guard temperatureRangeOk .medium (some (-10, 40))
#guard !temperatureRangeOk .medium (some (5, 30))
#guard temperatureRangeOk .high (some (15, 30))
#guard temperatureRangeOk .special (some (18, 23))
#guard humidityRequired true .medium 5000000
#guard !humidityRequired true .special 1000
#guard !humidityRequired false .medium 5000000
#guard indicationAllowed 15000000000 5000000 15045000000
#guard !indicationAllowed 15000000000 5000000 15050000000
#guard ({} : DirectSale).ok
#guard !({ auxiliaryOrExtended := true } : DirectSale).ok
#guard ({ forDirectSale := false, auxiliaryOrExtended := true } : DirectSale).ok
#guard unitPermitted .metricCarat false true
#guard !unitPermitted .metricCarat true false
#guard unitPermitted .gram false false

/-! ## Economic operators (Arts. 6 to 11) -/

#guard (manufacturerDuties .regulatedUse true).contains .restrictiveUseSymbol
#guard !(manufacturerDuties .regulatedUse false).contains .restrictiveUseSymbol
#guard !(manufacturerDuties .otherUse false).contains .keepDocuments
#guard manufacturerDuties .outside false == []
#guard effectiveRole .importer false true == .manufacturer
#guard mandateValid true LowVoltage.mandateMinimum
-- Art. 6(3): placed 1 May 2020, documents kept until 1 May 2030.
#guard mustKeep .regulatedUse .manufacturer .technicalDocumentation ⟨2020, 5, 1⟩ ⟨2030, 5, 1⟩
#guard !mustKeep .regulatedUse .manufacturer .technicalDocumentation ⟨2020, 5, 1⟩ ⟨2030, 5, 2⟩
#guard !mustKeep .regulatedUse .distributor .declarationOfConformity ⟨2020, 5, 1⟩ ⟨2021, 5, 1⟩
#guard mustKeep .regulatedUse .importer .declarationOfConformity ⟨2020, 5, 1⟩ ⟨2025, 5, 1⟩
-- Art. 11: supplied 10 June 2024, identify until 10 June 2034; not for bathroom scales.
#guard mustIdentify .regulatedUse ⟨2024, 6, 10⟩ ⟨2034, 6, 10⟩
#guard !mustIdentify .otherUse ⟨2024, 6, 10⟩ ⟨2025, 6, 10⟩
#guard ImporterChecks.mayPlace .regulatedUse {}
#guard !ImporterChecks.mayPlace .regulatedUse { reasonToBelieveNonConforming := true }
#guard ImporterChecks.mayPlace .otherUse { ceMarking := false, metrologyMarking := false }
#guard !DistributorChecks.mayMakeAvailable .regulatedUse { instructionsInLanguage := false }
#guard DistributorChecks.mayMakeAvailable .otherUse { instructionsInLanguage := false }
#guard !DistributorChecks.mayMakeAvailable .otherUse { importerArt8_3 := false }

/-! ## Conformity assessment (Art. 13, Annex II) -/

-- Electronic retail scale: B + D, B + F or G, not D1 or F1.
#guard routeAllowed true false .bThenD
#guard !routeAllowed true false .f1
-- Mechanical spring scale: Module B compulsory.
#guard !routeAllowed false true .d1
-- Mechanical beam balance without spring: D1 and F1 open.
#guard routeAllowed false false .d1 && routeAllowed false false .f1
#guard certificateExpiry ⟨2016, 4, 20⟩ false == ⟨2026, 4, 20⟩
#guard renewedExpiry ⟨2026, 4, 20⟩ false == ⟨2036, 4, 20⟩
#guard secondStageAllowed .d .f
#guard !secondStageAllowed .f .d
#guard secondStageAllowed .g .g

/-! ## Declaration and markings (Arts. 14 to 18, Annexes III and IV) -/

#guard declarationOk { unionActs := ["2014/31/EU"] } true ["2014/31/EU"] ["en"]
#guard !declarationOk { unionActs := ["2014/31/EU"] } false ["2014/31/EU"] ["en"]
#guard metrologyText 2016 == "M16"
#guard markingOk .regulatedUse { notifiedBodyNumbers := [122] } [122]
-- Wrong year digits: marking affixed in 2026 showing M25.
#guard !markingOk .regulatedUse { metrologyDigits := 25, notifiedBodyNumbers := [122] } [122]
-- Metrology marking not immediately after the CE marking.
#guard !markingOk .regulatedUse { immediatelyFollowsCE := false, notifiedBodyNumbers := [122] } [122]
-- CE affixed by a distributor (Art. 30(1) of Regulation 765/2008).
#guard !markingOk .regulatedUse { ceAffixing := { affixedBy := .distributor }, notifiedBodyNumbers := [122] } [122]
#guard Inscriptions.ok .regulatedUse true false {}
#guard !Inscriptions.ok .regulatedUse true true { d := false }
#guard Inscriptions.ok .otherUse false false { accuracyClass := false, min := false, e := false }
#guard ({ sideMm := 30 } : RestrictiveSymbol).ok
#guard !({ blackMOnRed := false } : RestrictiveSymbol).ok

/-! ## Notified bodies (Arts. 23 to 33) -/

#guard meetsArt23 {}
#guard !meetsArt23 { insured := false }
#guard applicationComplete true false true
#guard !applicationComplete true false false
-- Art. 27(5): not accredited, notified 2 March 2026: two months end on Saturday 2 May 2026,
-- extended to Monday 4 May under Reg 1182/71, so the body may act from 5 May 2026.
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ false false
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ false false
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ true true
#guard notificationActionRequired true false
#guard certificateDecision true false true == .keep
#guard certificateDecision true false false == .restrictSuspendOrWithdraw
#guard mustInform false .certificateRefusal && !mustInform false .activitiesPerformed

/-! ## Safeguard procedure (Arts. 37 to 41) and transition (Art. 43) -/

#guard nationalSteps {} == [.evaluate, .requireCorrection, .provisionalMeasures, .informMeasures]
#guard nationalSteps { nonCompliant := false, compliantButRisk := true } == [.evaluate, .requireRiskMeasures, .informImmediately]
#guard informNotifiedBody {}
#guard art38Outcome true true == .allWithdrawAndStandardObjection
#guard formalResponse { markingsAffixed := false } false == .requireEnd
#guard formalResponse { bodyNumber := false } true == .restrict
#guard findings { declarationDrawnUp := false, declarationCorrect := false } == [.noDeclaration]
#guard committeeProcedure .art39 == some .examination
#guard committeeProcedure .art30 == some .advisory
#guard mayBeMadeAvailable ⟨2015, 12, 1⟩ false true
#guard !mayBeMadeAvailable ⟨2017, 1, 1⟩ false true

end EuLaw.InternalMarket.WeighingInstrumentsTests
