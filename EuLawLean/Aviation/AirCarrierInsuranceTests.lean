import EuLawLean.Aviation.AirCarrierInsurance

/-!
# Regulation (EC) No 785/2004: concrete cases

Carriers, aircraft and policies are hypothetical but realistic. Amounts in hundredths of an SDR.
-/

namespace EuLaw.Aviation.AirCarrierInsurance.Tests

open EuLaw.Time
open EuLaw.Aviation.CarrierLiability (sdr Licence Operator)
open EuLaw.Aviation.AirCarrierInsurance

-- Fixtures.
def euCarrier : Operator := ⟨true, .memberState⟩
def thirdCountryCarrier : Operator := ⟨true, .thirdCountry⟩
def privateOwner : Operator := ⟨false, .none⟩
def commercial : Operation := ⟨true, false⟩
def leisure : Operation := ⟨false, false⟩
def schoolLocal : Operation := ⟨true, true⟩
def b777 : Aircraft := ⟨.other, false, 351500, false⟩
def a380 : Aircraft := ⟨.other, false, 575000, true⟩
def atr72 : Aircraft := ⟨.other, false, 23000, true⟩
def cessna172 : Aircraft := ⟨.other, false, 1157, true⟩
def pc12 : Aircraft := ⟨.other, false, 4740, true⟩
def ka8 : Aircraft := ⟨.glider, false, 310, true⟩
def duoDiscus : Aircraft := ⟨.glider, false, 750, true⟩
def microlight : Aircraft := ⟨.microlight, false, 600, true⟩
def drone : Aircraft := ⟨.model, false, 12, true⟩
def bigModel : Aircraft := ⟨.model, false, 25, true⟩
def hangGlider : Aircraft := ⟨.footLaunched, false, 120, true⟩
def airForce : Aircraft := ⟨.other, true, 70000, true⟩
def allRisks : List Risk :=
  [.ordinary, .war, .terrorism, .hijacking, .sabotage, .unlawfulSeizure, .civilCommotion]

-- Art. 11: entry into force on 30 April 2005; Art. 10(1): report by 30 April 2008.
#guard entryIntoForce == ⟨2005, 4, 30⟩
#guard decide (entryIntoForce < reportDue)

-- Art. 8a(2): the second period runs from 26 July 2024 to 26 July 2029.
#guard periodStart 1 == ⟨2024, 7, 26⟩
#guard periodEnd 1 == ⟨2029, 7, 26⟩
#guard delegationReportDue 1 == ⟨2028, 10, 26⟩
#guard oppositionDeadline 1 == ⟨2029, 4, 26⟩

-- Art. 8a(2) and (3): the delegation exists on 11 December 2026 without opposition or
-- revocation; a revocation published on 1 March 2026 ends it from 2 March 2026.
#guard delegationActive ⟨none, none⟩ ⟨2026, 12, 11⟩
#guard !delegationActive ⟨some 0, none⟩ ⟨2026, 12, 11⟩
#guard delegationActive ⟨none, some (⟨2026, 3, 1⟩, none)⟩ ⟨2026, 3, 1⟩
#guard !delegationActive ⟨none, some (⟨2026, 3, 1⟩, none)⟩ ⟨2026, 3, 2⟩
#guard !delegationActive ⟨none, none⟩ ⟨2019, 7, 25⟩

-- Art. 8a(6): a delegated act notified on 28 April 2020, extended period ends 28 August 2020;
-- both institutions' early non-objection on 20 May 2020 allows entry into force earlier.
def scrutiny : Scrutiny := ⟨⟨2020, 4, 28⟩, false, false, none⟩
#guard scrutiny.periodEnd == ⟨2020, 6, 28⟩
#guard !scrutiny.mayEnterIntoForce ⟨2020, 6, 28⟩
#guard scrutiny.mayEnterIntoForce ⟨2020, 6, 29⟩
#guard ({ scrutiny with extended := true } : Scrutiny).periodEnd == ⟨2020, 8, 28⟩
#guard ({ scrutiny with bothNoObjection := some ⟨2020, 5, 20⟩ } : Scrutiny).mayEnterIntoForce ⟨2020, 5, 21⟩
#guard !({ scrutiny with objection := true } : Scrutiny).mayEnterIntoForce ⟨2021, 1, 1⟩

-- Art. 2(2)(a) to (f): complete exclusions.
#guard !inScope drone .within false
#guard inScope bigModel .within false
#guard !inScope hangGlider .within false
#guard !inScope airForce .within false
#guard !inScope b777 .outside false
#guard !inScope atr72 .within true
#guard inScope b777 .overflight false

-- Art. 2(2)(g): gliders under 500 kg and microlights, non-commercial or local instruction:
-- exempt from war and terrorism only; a 750 kg two-seat glider is not.
#guard warTerrorExempt ka8 leisure
#guard warTerrorExempt microlight leisure
#guard warTerrorExempt microlight schoolLocal
#guard !warTerrorExempt microlight commercial
#guard !warTerrorExempt duoDiscus leisure
#guard inScope ka8 .within false
#guard !(requiredRisks (warTerrorExempt ka8 leisure)).contains .war
#guard (requiredRisks (warTerrorExempt ka8 leisure)).contains .hijacking

-- Art. 3(g), C-6/14: a technician carried by a helicopter operator under a contract with the
-- employer is a passenger; the pilot on duty is neither passenger nor third party; a person on
-- the ground is a third party.
def technician : Person := ⟨true, true, .other, true⟩
def pilot : Person := ⟨true, true, .flightCrewOnDuty, false⟩
def bystander : Person := ⟨false, false, .other, false⟩
#guard technician.isPassenger
#guard !pilot.isPassenger && !pilot.isThirdParty
#guard bystander.isThirdParty && !bystander.isPassenger

-- Art. 3(c): the registered owner is presumed to be the operator unless another is proved.
#guard presumedOperator "Owner Ltd" none == "Owner Ltd"
#guard presumedOperator "Owner Ltd" (some "Flight School GmbH") == "Flight School GmbH"

-- Art. 6(1): 250 000 SDR; a Member State's 100 000 SDR level for a private Cessna 172;
-- a level below the floor is disregarded; a commercial flight or a 4 740 kg PC-12 needs the full
-- amount.
#guard passengerMinimum current cessna172 leisure none == sdr 250000
#guard passengerMinimum current cessna172 leisure (some (sdr 100000)) == sdr 100000
#guard passengerMinimum current cessna172 leisure (some (sdr 50000)) == sdr 250000
#guard passengerMinimum current cessna172 commercial (some (sdr 100000)) == sdr 250000
#guard passengerMinimum current pc12 leisure (some (sdr 100000)) == sdr 250000

-- Art. 6(1) and Art. 7(1): at exactly 2 700 kg the lower passenger level is available but the
-- aircraft is in category 4.
def mtom2700 : Aircraft := ⟨.other, false, 2700, true⟩
#guard passengerMinimum current mtom2700 leisure (some (sdr 100000)) == sdr 100000
#guard thirdPartyMinimum 2700 == sdr 7000000
#guard thirdPartyMinimum 2699 == sdr 3000000

-- Art. 6(2) and (3): 1 288 SDR per passenger, 22 SDR per kg; a 12 tonne consignment needs
-- 264 000 SDR; nothing for a private flight.
#guard baggageMinimum current commercial == sdr 1288
#guard cargoCover current commercial 12000 == sdr 264000
#guard baggageMinimum current leisure == 0
#guard cargoMinimum current leisure == 0

-- Art. 7(1): the table, row by row.
#guard thirdPartyMinimum 310 == sdr 750000
#guard thirdPartyMinimum 750 == sdr 1500000
#guard thirdPartyMinimum 1157 == sdr 3000000
#guard thirdPartyMinimum 4740 == sdr 7000000
#guard thirdPartyMinimum 8600 == sdr 18000000
#guard thirdPartyMinimum 23000 == sdr 80000000
#guard thirdPartyMinimum 43000 == sdr 150000000
#guard thirdPartyMinimum 78000 == sdr 300000000
#guard thirdPartyMinimum 351500 == sdr 500000000
#guard thirdPartyMinimum 575000 == sdr 700000000

-- Art. 7(1), second subparagraph: aggregate war cover only when per-accident cover is
-- unavailable.
#guard warTerrorBasisOk true .perAccident
#guard !warTerrorBasisOk true .aggregate
#guard warTerrorBasisOk false .aggregate

-- Arts. 4, 6 and 7: an A380 of a Union carrier with 500 million SDR third-party cover falls
-- short of the 700 million required.
def a380Flight : Flight := ⟨euCarrier, a380, commercial, .into, false, .ownership⟩
def a380Policy : Policy := ⟨sdr 250000, sdr 1288, sdr 22, sdr 500000000, .perAccident, allRisks⟩
#guard !compliant current a380Flight none true a380Policy
#guard compliant current a380Flight none true { a380Policy with thirdParty := sdr 700000000 }

-- Art. 4(1): a policy excluding war risks fails, even with sufficient amounts.
def noWar : Policy := { a380Policy with thirdParty := sdr 700000000, risks := allRisks.erase .war }
#guard !compliant current a380Flight none true noWar

-- Art. 2(2)(g): the same exclusion is fine for a private Ka 8 glider flight.
def gliderFlight : Flight := ⟨privateOwner, ka8, leisure, .within, false, .ownership⟩
def gliderPolicy : Policy :=
  ⟨sdr 250000, 0, 0, sdr 750000, .perAccident, allRisks.erase .war |>.erase .terrorism⟩
#guard compliant current gliderFlight none true gliderPolicy

-- Art. 6(4): a third-country carrier's B777 overflight needs no passenger cover under this
-- Regulation, but the 500 million SDR third-party minimum applies.
def overflight : Flight := ⟨thirdCountryCarrier, b777, commercial, .overflight, false, .lease⟩
def thinPolicy : Policy := ⟨0, 0, 0, sdr 500000000, .perAccident, allRisks⟩
#guard compliant current overflight none true thinPolicy
#guard !compliant current overflight none true { thinPolicy with thirdParty := sdr 300000000 }
#guard !compliant current { overflight with route := .into } none true thinPolicy

-- Art. 5(2) and (4): State concerned and single deposit.
#guard memberStateConcerned euCarrier atr72 == .licensingState
#guard memberStateConcerned thirdCountryCarrier b777 == .stateOfFlights
#guard memberStateConcerned privateOwner cessna172 == .stateOfRegistration
#guard depositSufficesEverywhere euCarrier atr72
#guard !depositSufficesEverywhere thirdCountryCarrier b777

-- Art. 8(2), (5), (6), (7).
#guard mayRequestOverflightEvidence thirdCountryCarrier b777 .overflight false
#guard !mayRequestOverflightEvidence euCarrier atr72 .overflight false
#guard sanctionAvailable euCarrier atr72 .withdrawLicence
#guard !sanctionAvailable euCarrier atr72 .refuseLanding
#guard sanctionAvailable thirdCountryCarrier b777 .refuseLanding
#guard !mayTakeOff false false && mayTakeOff false true

end EuLaw.Aviation.AirCarrierInsurance.Tests
