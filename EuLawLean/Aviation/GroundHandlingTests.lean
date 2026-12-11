import EuLawLean.Aviation.GroundHandling
import EuLawLean.Aviation.AirServices

/-!
# Directive 96/67/EC: concrete cases

Airports, carriers and figures are hypothetical but realistic. Amounts in euro cents, shares in
basis points.
-/

namespace EuLaw.Aviation.GroundHandling.Tests

open EuLaw.Time
open EuLaw.Aviation.GroundHandling

def ramp : Service := ⟨.rampHandling, true⟩
def baggage : Service := ⟨.baggageHandling, true⟩
def passenger : Service := ⟨.passengerHandling, true⟩
def catering : Service := ⟨.catering, true⟩
def freightTerminal : Service := ⟨.freightAndMail, false⟩
def freightApron : Service := ⟨.freightAndMail, true⟩

-- Annex: eleven categories; the four Art. 6(2) categories.
#guard Category.all.length == 11
#guard (Category.all.map (fun c => (Service.mk c true).restrictable)).count true == 4
#guard !freightTerminal.restrictable

-- Art. 1(1)(a): self-handling in catering at a small regional airport from 1998.
def regional : Airport := { name := "Regional", traffic := ⟨400000, 2000, 0, 0⟩ }
#guard regional.covered ⟨2026, 12, 11⟩ .selfHandlingOther catering
#guard !regional.covered ⟨1997, 6, 1⟩ .selfHandlingOther catering
#guard !regional.covered ⟨2026, 12, 11⟩ .selfHandlingRestrictable ramp
#guard !regional.covered ⟨2026, 12, 11⟩ .thirdParty ramp

-- Art. 1(1)(b): 1.4 million passengers: Art. 7(2) categories covered, Art. 6 not.
def midsize : Airport := { name := "Midsize", traffic := ⟨1400000, 8000, 600000, 3000⟩ }
#guard midsize.covered ⟨2026, 12, 11⟩ .selfHandlingRestrictable ramp
#guard !midsize.covered ⟨2026, 12, 11⟩ .thirdParty ramp

-- Art. 1(2): 2 million exactly is enough from 2001 ("not less than").
def twoMillion : Airport := { name := "Two million", traffic := ⟨2000000, 0, 900000, 0⟩ }
#guard twoMillion.covered ⟨2001, 1, 1⟩ .thirdParty ramp
#guard !twoMillion.covered ⟨2000, 12, 31⟩ .thirdParty ramp
#guard fullyApplies ⟨2026, 12, 11⟩ twoMillion.traffic

-- Art. 1(1)(c), second indent: 2.1 million passengers in the reference half-year in 1999.
def seasonal : Airport := { name := "Seasonal", traffic := ⟨2800000, 0, 2100000, 0⟩ }
#guard seasonal.covered ⟨1999, 6, 1⟩ .thirdParty ramp

-- Art. 1(3): a cargo hub with 60 000 tonnes and 300 000 passengers.
def cargoHub : Airport := { name := "Cargo hub", traffic := ⟨300000, 60000, 100000, 30000⟩ }
#guard cargoHub.covered ⟨2026, 12, 11⟩ .thirdParty freightApron
#guard cargoHub.covered ⟨2026, 12, 11⟩ .thirdParty ramp
#guard !cargoHub.covered ⟨2026, 12, 11⟩ .thirdParty passenger
#guard !cargoHub.covered ⟨2026, 12, 11⟩ .thirdParty baggage

-- Art. 1(6): Gibraltar suspended.
def gib : Airport := { name := "Gibraltar", gibraltar := true, traffic := ⟨500000, 0, 0, 0⟩ }
#guard !gib.covered ⟨2026, 12, 11⟩ .selfHandlingOther catering

-- Art. 2(f): a regional subsidiary held at 60 % handles for its parent: still self-handling.
#guard notThirdParties true false false
#guard isSelfHandling true false

-- Arts. 5, 23 and 24: dates.
#guard inForce == ⟨1996, 11, 14⟩
#guard transpositionDeadline == ⟨1997, 10, 25⟩
#guard committeeDeadline == ⟨1997, 11, 14⟩

-- Art. 6(3): the home carrier with 42 % of passengers is dominant; 25 % exactly is not.
def homeCarrier : AirportUser := { name := "Home carrier", passengerShareBp := 4200, freightShareBp := 1800 }
def cargoCarrier : AirportUser := { name := "Cargo carrier", passengerShareBp := 0, freightShareBp := 2501 }
def smallCarrier : AirportUser := { name := "Small carrier", passengerShareBp := 2500, freightShareBp := 100 }
#guard homeCarrier.dominant
#guard cargoCarrier.dominant
#guard !smallCarrier.dominant

def airportHandler : Supplier := { name := "Airport handling", controlledByManagingBody := true }
def carrierHandler : Supplier := { name := "Carrier handling", controllers := [homeCarrier] }
def smallCarrierHandler : Supplier := { name := "Small carrier handling", controllers := [smallCarrier] }
def independentHandler : Supplier := { name := "Independent handling" }
#guard !airportHandler.independent
#guard !carrierHandler.independent
#guard smallCarrierHandler.independent

-- Art. 6(2) and (3): two suppliers, one independent: lawful in 2026.
#guard limitationLawful ⟨2026, 12, 11⟩ false ramp false [airportHandler, independentHandler]
-- Art. 6(3): airport and home carrier only: unlawful from 2001, lawful in 2000.
#guard !limitationLawful ⟨2026, 12, 11⟩ false ramp false [airportHandler, carrierHandler]
#guard limitationLawful ⟨2000, 6, 1⟩ false ramp false [airportHandler, carrierHandler]
-- Art. 6(3), second subparagraph: with a deferral, still lawful on 30 December 2002.
#guard limitationLawful ⟨2002, 12, 30⟩ true ramp false [airportHandler, carrierHandler]
#guard !limitationLawful ⟨2002, 12, 31⟩ true ramp false [airportHandler, carrierHandler]
-- Art. 6(2): one supplier only is never lawful without an exemption.
#guard !limitationLawful ⟨2026, 12, 11⟩ false ramp false [independentHandler]
-- Art. 9(1)(b): a single fuel supplier under an exemption, even airport-controlled.
#guard limitationLawful ⟨2026, 12, 11⟩ false ⟨.fuelAndOil, true⟩ true [airportHandler]
-- Art. 6(2): catering cannot be limited without an exemption; Art. 9(1)(a) needs two.
#guard !mayLimitSuppliers catering false 3
#guard mayLimitSuppliers catering true 2
#guard !mayLimitSuppliers catering true 1
-- Art. 6(4): effective choice.
#guard effectiveChoice 2
#guard !effectiveChoice 1

-- Art. 7(2): self-handling reserved to three carriers chosen on objective criteria.
#guard mayLimitSelfHandlers baggage false true 3
#guard !mayLimitSelfHandlers baggage false false 3
#guard !mayLimitSelfHandlers baggage false true 1
-- Art. 9(1)(d): restricted to the home carrier under an exemption.
#guard mayLimitSelfHandlers baggage true false 1
-- Art. 9(1)(c): catering self-handling limited to one user under an exemption.
#guard mayLimitSelfHandlers catering true true 1
#guard !mayLimitSelfHandlers catering false true 1

-- Art. 9: a three-year exemption for ramp handling self-handling at a congested airport.
def congestion : Exemption :=
  { kind := .banSelfHandling, constraintProved := true, specifies := true, planOfMeasures := true,
    notified := ⟨2026, 3, 1⟩, entry := ⟨2026, 6, 1⟩, months := 36 }
#guard congestion.lawful
#guard commissionDecisionDeadline congestion.notified == ⟨2026, 6, 1⟩
#guard congestion.endDate == ⟨2029, 6, 1⟩
#guard congestion.renewalTimely ⟨2029, 3, 1⟩
#guard !congestion.renewalTimely ⟨2029, 3, 2⟩
-- Art. 9(3): notified only two months ahead.
def lateNotice : Exemption := { congestion with notified := ⟨2026, 4, 1⟩ }
#guard !lateNotice.lawful
-- Art. 9(6): a 48-month single-supplier exemption needs the Commission's extension.
def single48 : Exemption := { congestion with kind := .singleSupplier, months := 48 }
#guard !single48.lawful
def single48Extended : Exemption := { single48 with extended := true }
#guard single48Extended.lawful
-- Art. 9(6): the extension is only for Art. 9(1)(b); 48 months of a ban is never lawful.
def ban48 : Exemption := { congestion with months := 48, extended := true }
#guard !ban48.lawful
-- Art. 9(2): no plan of measures.
def noPlan : Exemption := { congestion with planOfMeasures := false }
#guard !noPlan.lawful

-- Art. 11(1)(c): an airport that handles itself cannot select; the authority must.
#guard requiredSelector true false false == .independentAuthority
#guard requiredSelector false false false == .managingBody
#guard witnessSelection.lawful
def eightYears : Selection := { witnessSelection with months := 96 }
#guard !eightYears.lawful
def wrongSelector : Selection := { witnessSelection with selector := .managingBody }
#guard !wrongSelector.lawful
#guard selectionEnd ⟨2019, 7, 1⟩ 84 == ⟨2026, 7, 1⟩
-- Art. 11(2): the airport's own subsidiary needs no selection.
#guard !needsSelection false true false
#guard needsSelection false false false

-- Reg 1008/2008 Art. 24a: a seven-year selection from 30 June 2014, ending 30 June 2021, could
-- be prolonged to 31 December 2022, i.e. 102 months in total, beyond Art. 11(1)(d).
#guard selectionEnd ⟨2014, 6, 30⟩ 84 == ⟨2021, 6, 30⟩
#guard EuLaw.Aviation.AirServices.groundhandlingProlongationAllowed ⟨2021, 6, 30⟩ ⟨2022, 12, 31⟩
#guard selectionEnd ⟨2014, 6, 30⟩ 102 == ⟨2022, 12, 30⟩

-- Art. 12: two island airports with 150 000 and 120 000 passengers; a third with 80 000.
#guard mayExtendPSO [⟨true, 150000⟩, ⟨true, 120000⟩] true
#guard !mayExtendPSO [⟨true, 150000⟩, ⟨true, 80000⟩] true
#guard !mayExtendPSO [⟨true, 150000⟩] false

-- Art. 14(2): approval withheld only for the applicant's own failure.
#guard mayWithholdApproval false true
#guard !mayWithholdApproval false false

-- Art. 16(3): C-363/01 and C-386/03.
def installationFee : Fee := { installationCost := 2500000, profit := 300000 }
def accessFee : Fee := { installationFee with marketAccessCharge := 1000000 }
def workerFee : Fee := { installationFee with workerTransferOffset := 400000 }
#guard installationFee.lawful
#guard !accessFee.lawful
#guard !workerFee.lawful
#guard installationFee.total == 2800000

-- Art. 20 and Art. 21.
#guard maySuspendForReciprocity false true false
#guard !maySuspendForReciprocity false false false
#guard appealable 7 2
#guard !appealable 7 1
#guard appealable 11 1
#guard !appealable 9 1

end EuLaw.Aviation.GroundHandling.Tests
