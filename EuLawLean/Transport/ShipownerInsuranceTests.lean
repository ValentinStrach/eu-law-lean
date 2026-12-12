import EuLawLean.Transport.ShipownerInsurance

/-!
# Directive 2009/20/EC, shipowner insurance cases

A Maltese coaster calls at a French port. Cases vary one material fact at a time,
including flag, tonnage, type of service, evidence and the sequence after inspection.
-/

namespace EuLaw.Transport.ShipownerInsurance.Tests

open EuLaw.Institutions (allStates)

/-- Art. 2(1) and Art. 4(1). A seagoing ship exactly at the threshold. -/
private def coaster : Ship := { grossTonnage := 300, flag := some .malta }

/-- Art. 4(2). A third-country vessel of the same size. -/
private def visitor : Ship := { coaster with flag := none }

-- Art. 2(1)-(2). Public service alone is insufficient to exclude a private ship.
#guard !({ coaster with grossTonnage := 299 } : Ship).inScope
#guard coaster.inScope
#guard !({ coaster with kind := .warship } : Ship).inScope
#guard !({ visitor with kind := .navalAuxiliary } : Ship).inScope
#guard ({ visitor with kind := .stateShip } : Ship).inScope
#guard !({ coaster with kind := .stateShip, nonCommercialPublicService := true } : Ship).inScope
#guard ({ coaster with nonCommercialPublicService := true } : Ship).inScope

-- Art. 2(3). A hypothetical State with just the bunker and wreck regimes in force.
#guard preserved (fun _ i => i == .bunkerOil2001 || i == .wreckRemoval2007) .malta ==
  [.bunkerOil2001, .wreckRemoval2007]

-- Art. 4(1)-(2). Same flag, other EU flag, third-country flag and coastal extension.
#guard requirement coaster .malta .elsewhere == some .flag
#guard requirement coaster .malta .portEntry == some .flag
#guard requirement coaster .france .portEntry == some .port
#guard requirement visitor .france .portEntry == some .port
#guard requirement visitor .france .elsewhere == none
#guard requirement visitor .france (.territorialWaters false true) == none
#guard requirement visitor .france (.territorialWaters true false) == none
#guard requirement visitor .france (.territorialWaters true true) == some .waters
#guard requirement { coaster with grossTonnage := 299 } .malta .portEntry == none

/-- Art. 3(a). The owner has entrusted operation to a bareboat charterer. -/
private def owner : Person := ⟨true, false⟩

/-- Art. 3(a). The charterer is responsible for operation. -/
private def charterer : Person := ⟨false, true⟩

/-- Art. 3(a). A person without either capacity. -/
private def stranger : Person := ⟨false, false⟩

#guard owner.shipowner coaster && charterer.shipowner coaster
#guard !owner.shipowner { coaster with seagoing := false }
#guard !stranger.shipowner coaster

/-- Art. 3(c) and Art. 4(3). Example property limit for a ship up to 2,000 GT under
    LLMC as amended by IMO Resolution LEG.5(99), Annex, Art. 6(1)(b)(i).
    <https://www.imo.org/en/mediacentre/pressbriefings/pages/24-llmc-limits.aspx> -/
private def propertyLimit : Nat := 1510000

/-- Art. 3(b) and Art. 4(3). Evaluate the property limit of a P&I policy. -/
private def policy : Cover := {
  form := .protectionAndIndemnity, deductible := true, allLimitableClaims := true
  perShipPerIncident := true, amountSDR := propertyLimit }

#guard policy.adequate propertyLimit
#guard ({ policy with deductible := false } : Cover).adequate propertyLimit
#guard !({ policy with amountSDR := 1509999 } : Cover).adequate propertyLimit
#guard !({ policy with amountSDR := 1510001 } : Cover).adequate propertyLimit
#guard !({ policy with perShipPerIncident := false } : Cover).adequate propertyLimit
#guard !({ policy with allLimitableClaims := false } : Cover).adequate propertyLimit
#guard ({ policy with form := .selfInsurance true true } : Cover).adequate propertyLimit
#guard !({ policy with form := .selfInsurance true false } : Cover).adequate propertyLimit
#guard !({ policy with form := .otherInsurance false } : Cover).adequate propertyLimit
#guard !({ policy with form := .financialSecurity false } : Cover).adequate propertyLimit
#guard ({ policy with form := .financialSecurity true } : Cover).adequate propertyLimit

-- Arts. 4 and 7. Both shipowners qualify. Art. 7 singles out the flag requirement.
#guard insuranceBreach coaster .france .portEntry charterer none propertyLimit
#guard !insuranceBreach coaster .france .portEntry stranger none propertyLimit
#guard !insuranceBreach coaster .france .portEntry owner (some policy) propertyLimit
#guard !insuranceBreach visitor .france .elsewhere owner none propertyLimit
#guard flagBreach coaster .malta .elsewhere owner none propertyLimit
#guard !flagBreach coaster .france .portEntry owner none propertyLimit

/-- Art. 6(1)-(3). Complete provider certificate. The issuing office coincides
    with the principal place of business, so no additional address is needed. -/
private def cert : Certificate := {
  issuedByProvider := true
  shipName := true, imoNumber := true, registryPort := true
  ownerName := true, ownerPrincipalPlace := true
  insuranceType := true, duration := true
  providerName := true, providerPrincipalPlace := true
  establishmentRelevant := false, establishmentPlace := false
  original := some .en }

/-- Art. 6(3). A German original with no translation. -/
private def german : Certificate := { cert with original := some .de }

#guard !evidence []
#guard evidence [cert]
#guard !evidence [cert, german]
#guard evidence [cert, { german with translations := [.fr] }]
#guard !evidence [{ german with translations := [.it] }]
#guard evidence [{ cert with original := none, translations := [.it, .es] }]
#guard evidence [{ cert with original := some .fr }, { cert with original := some .es }]
#guard !evidence [{ cert with issuedByProvider := false }]
#guard !evidence [{ cert with imoNumber := false }]
#guard !evidence [{ cert with ownerPrincipalPlace := false }]
#guard !evidence [{ cert with duration := false }]
#guard !evidence [{ cert with providerPrincipalPlace := false }]
#guard !evidence [{ cert with establishmentRelevant := true }]
#guard evidence [{ cert with establishmentRelevant := true, establishmentPlace := true }]

-- Art. 5(1)-(2). An insured coaster can still lack proof. Under the reading in this
-- module a missing translation also leaves the vessel without compliant evidence.
#guard checkRequired coaster true
#guard !checkRequired coaster false
#guard !checkRequired { coaster with grossTonnage := 299 } true
#guard !mayExpel { coaster with kind := .warship } []
#guard mayExpel coaster []
#guard mayExpel coaster [german]
#guard !mayExpel coaster [cert]
#guard inspectionOutcome coaster [] { clearlyHazardous := true } false ==
  (true, .detentionOrStoppage)
#guard inspectionOutcome coaster [cert] { clearlyHazardous := true } false ==
  (false, .detentionOrStoppage)
#guard decideOrder coaster [] false == .noneIssued
#guard decideOrder coaster [cert] true == .noneIssued
#guard (decideOrder coaster [] false).refusingStates.isEmpty

/-- Art. 5(2). France exercises its discretion on finding the certificate absent. -/
private def order : Order := decideOrder coaster [] true

#guard order == .outstanding
#guard order.refusingStates == allStates
#guard !order.noticeDutyMet ⟨true, true, false⟩
#guard order.noticeDutyMet ⟨true, true, true⟩
#guard (order.notify coaster stranger [cert]).refusingStates == allStates
#guard (order.notify coaster owner [german]).refusingStates == allStates
-- Restoring the certificate on board leaves the order outstanding without notification.
#guard !mayExpel coaster [cert] && (order.notify coaster owner []).refusingStates == allStates
#guard (order.notify coaster charterer [cert]).refusingStates.isEmpty
#guard !(order.notify coaster owner [cert]).noticeDutyMet ⟨false, true, true⟩
#guard ((order.notify coaster owner [cert]).notify coaster stranger []).refusingStates.isEmpty

-- Art. 7. A well-designed system still requires implementation measures.
#guard (Penalties.compliant ⟨true, true, true, true, true⟩)
#guard !(Penalties.compliant ⟨true, false, true, true, true⟩)
#guard !(Penalties.compliant ⟨true, true, true, false, true⟩)

-- Art. 8. Both recipients, exclusive cut-offs and no recycling of an earlier report.
#guard reportTimely 0 ⟨2014, 12, 31⟩ ⟨2014, 12, 31⟩
#guard !reportTimely 0 ⟨2014, 12, 31⟩ ⟨2015, 1, 1⟩
#guard !reportTimely 1 ⟨2014, 12, 31⟩ ⟨2014, 12, 31⟩
#guard reportTimely 1 ⟨2015, 1, 1⟩ ⟨2017, 12, 31⟩
#guard !reportTimely 1 ⟨2018, 1, 1⟩ ⟨2017, 12, 31⟩

/-- Art. 9(1)-(2). The reference appears upon official publication. -/
private def nationalMeasures : Transposition := {
  effectiveOn := ⟨2011, 12, 31⟩, commissionInformedForthwith := true
  referenceInMeasures := false, referenceAtPublication := true
  referenceMethodLaidDown := true, mainProvisionsCommunicated := true }

#guard nationalMeasures.compliant
#guard !({ nationalMeasures with effectiveOn := ⟨2012, 1, 1⟩ } : Transposition).compliant
#guard !({ nationalMeasures with referenceAtPublication := false } : Transposition).compliant
#guard !({ nationalMeasures with mainProvisionsCommunicated := false } : Transposition).compliant
#guard !({ nationalMeasures with commissionInformedForthwith := false } : Transposition).compliant

end EuLaw.Transport.ShipownerInsurance.Tests
