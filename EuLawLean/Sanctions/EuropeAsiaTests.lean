import EuLawLean.Sanctions.EuropeAsia

/-!
# Belarus, Moldova, Türkiye, DPRK and Myanmar/Burma regimes: tests

Stylised cases. Every company and person is fictional; listed persons are placeholders. Dates
are in 2026 unless stated; amounts are in euro cents.
-/

namespace EuLaw.Sanctions.EuropeAsiaTests

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-! ## Shared skeleton across regimes -/

/-- A Chisinau-based listed businessman asks a Dutch bank to pay a hospital bill (basic needs),
    authorised by the competent authority. -/
def medicalBill : Request :=
  { ground := .basicNeeds, listedOn := ⟨2023, 5, 30⟩, authorised := true,
    authorisedOn := some ⟨2026, 11, 2⟩ }

#guard permitted Moldova.params medicalBill
#guard permitted Turkiye.params medicalBill
-- Without an authorisation, no release.
#guard !permitted Moldova.params { medicalBill with authorised := false }

/-- Extraordinary expenses (school fees for a dependant) notified on 1 October 2026. -/
def schoolFees (authorisedOn : Date) : Request :=
  { ground := .extraordinary, listedOn := ⟨2024, 4, 26⟩, authorised := true,
    notifiedOn := some ⟨2026, 10, 1⟩, authorisedOn := some authorisedOn }

-- Nine days after notification: too early; fifteen days: lawful (Myanmar Art. 4b(1)(d)).
#guard !permitted Myanmar.params (schoolFees ⟨2026, 10, 10⟩)
#guard permitted Myanmar.params (schoolFees ⟨2026, 10, 16⟩)
-- Exactly two weeks is enough ("at least two weeks").
#guard permitted Myanmar.params (schoolFees ⟨2026, 10, 15⟩)

/-- A Minsk trading company listed on 2 December 2021 owes a Polish supplier under a 2019
    contract; Belarus Art. 4a requires two weeks' prior notice. -/
def supplierPayment (notifiedOn authorisedOn : Date) : Request :=
  { ground := .priorContract, listedOn := ⟨2021, 12, 2⟩, authorised := true,
    contractOn := some ⟨2019, 6, 1⟩, notifiedOn := some notifiedOn,
    authorisedOn := some authorisedOn }

#guard !permitted Belarus.params (supplierPayment ⟨2026, 11, 2⟩ ⟨2026, 11, 12⟩)
#guard permitted Belarus.params (supplierPayment ⟨2026, 11, 2⟩ ⟨2026, 11, 16⟩)
-- Moldova Art. 6 has no notice requirement.
#guard permitted Moldova.params { supplierPayment ⟨2026, 11, 2⟩ ⟨2026, 11, 3⟩ with
  listedOn := ⟨2023, 5, 30⟩ }
-- DPRK Art. 36(2), (3): 10 days for Annex XV, nothing for Annex XIII.
#guard permitted (DPRK.paramsFor .xv) (supplierPayment ⟨2026, 11, 2⟩ ⟨2026, 11, 12⟩)
#guard !permitted (DPRK.paramsFor .xv) (supplierPayment ⟨2026, 11, 2⟩ ⟨2026, 11, 11⟩)
#guard !permitted (DPRK.paramsFor .xiii) (supplierPayment ⟨2026, 11, 2⟩ ⟨2026, 11, 20⟩)

/-- A Union court judgment of March 2026 in favour of a Cypriot creditor against a person listed
    in 2024. -/
def judgment : Request :=
  { ground := .priorDecision, listedOn := ⟨2024, 2, 22⟩, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2026, 3, 10⟩⟩ }

#guard permitted Moldova.params judgment
-- DPRK Art. 36(1)(a): only decisions established before the designation.
#guard !permitted (DPRK.paramsFor .xv) judgment
-- An arbitral award rendered after the listing never qualifies under Moldova Art. 5(1)(a).
#guard !permitted Moldova.params { judgment with decision := some ⟨.arbitral, ⟨2026, 3, 10⟩⟩ }

-- Crediting of frozen accounts needs no authorisation.
#guard permitted Belarus.params { ground := .crediting, listedOn := ⟨2022, 3, 2⟩ }

/-- Humanitarian actors: exempt in Moldova (Art. 4(1)), Myanmar (Art. 4da(1)), DPRK
    (Art. 34(10)); not in Türkiye or Belarus. -/
def ngoDelivery : Request := { ground := .humanitarianActor, listedOn := ⟨2023, 1, 1⟩ }

#guard permitted Moldova.params ngoDelivery
#guard permitted Myanmar.params ngoDelivery
#guard permitted (DPRK.paramsFor .xvii) ngoDelivery
#guard !permitted Turkiye.params ngoDelivery
#guard !permitted Belarus.params ngoDelivery

-- Myanmar Art. 4da(1)(e): a certified partner is exempt; DPRK Art. 34(10) does not name it.
#guard Myanmar.exemptActor .certifiedPartner
#guard !DPRK.exemptActor .certifiedPartner
#guard !Moldova.humanitarianExempt false true

-- Deemed authorisation: a humanitarian request received on Friday 4 December 2026; the fifth
-- working day after receipt is Friday 11 December (no holidays).
#guard deemedGranted Moldova.params [] ⟨2026, 12, 4⟩ (some ⟨2026, 12, 14⟩)
#guard !deemedGranted Moldova.params [] ⟨2026, 12, 4⟩ (some ⟨2026, 12, 11⟩)
#guard deemedGranted Myanmar.params [] ⟨2026, 12, 4⟩ none
-- Türkiye and Belarus have no silence rule.
#guard !deemedGranted Turkiye.params [] ⟨2026, 12, 4⟩ none

-- Information of the other Member States.
#guard informDeadline Turkiye.params ⟨2026, 12, 1⟩ = some (Date.toDays ⟨2026, 12, 15⟩)
#guard informDeadline (DPRK.paramsFor .xv) ⟨2026, 12, 1⟩ = none
#guard Belarus.informDaysFor .intermediaryBank = some 7

-- Reporting duties.
#guard ReportingDuty.met .immediately 0
#guard !ReportingDuty.met .immediately 3
#guard ReportingDuty.met (.withinDays Belarus.operatorReportDays) 14

/-! ## Ownership and the empty Türkiye list -/

/-- A drilling services group: a holding (1) owns 60 % of an operator (2) which owns 70 % of a
    vessel company (3). Nobody is listed under the Türkiye regime since 26 November 2025. -/
def drillingGroup (listedHolding : Bool) : Ownership.Network where
  listed := fun x => listedHolding && x == 1
  holdings := [⟨1, 2, 6000⟩, ⟨2, 3, 7000⟩]

#guard Ownership.frozen (drillingGroup true) 3
#guard !Ownership.frozen (drillingGroup false) 3
#guard Turkiye.listedCount ⟨2025, 11, 25⟩ = 1
#guard Turkiye.listedCount ⟨2025, 11, 26⟩ = 0

/-! ## Listings, review, duration -/

def belarusListing : Reg269.Listing := { listedOn := ⟨2021, 6, 24⟩ }

#guard activeOn Belarus.params belarusListing ⟨2026, 12, 11⟩
#guard !activeOn Belarus.params belarusListing ⟨2027, 3, 1⟩
-- DPRK: no expiry date.
#guard activeOn (DPRK.paramsFor .xv) belarusListing ⟨2040, 1, 1⟩
#guard nextReviewDue Moldova.params ⟨2026, 4, 21⟩ = ⟨2027, 4, 21⟩
#guard Turkiye.previousEndDate < ⟨2027, 11, 30⟩

/-! ## No-claims clauses -/

/-- An unlisted state-owned Belarusian refinery claims damages from a German engineering firm
    for an export blocked by Art. 1gc. -/
def refineryClaim : Claimant := { targetCountryPerson := true }

#guard claimBarred Belarus.claims refineryClaim
#guard !claimBarred Moldova.claims refineryClaim
-- A Turkish supplier of prohibited goods to Belarus (not a partner country).
#guard claimBarred Belarus.claims { prohibitedSupplier := true }
#guard !claimBarred DPRK.claims { prohibitedSupplier := true }
#guard !enforced Belarus.claims {} false
#guard enforced Moldova.claims {} true

/-! ## Myanmar/Burma -/

-- Dual-use laptops for a civilian hospital: lawful; for the Tatmadaw: prohibited.
#guard Myanmar.exportLawful { item := .dualUse }
#guard !Myanmar.exportLawful { item := .dualUse, endUserMilitary := true }
-- Flak jackets for journalists: lawful.
#guard Myanmar.exportLawful { item := .dualUse, militaryUse := true, personalProtectiveUse := true }
-- Interception software with a prior authorisation and no repression risk.
#guard Myanmar.exportLawful { item := .monitoring, authorised := true }
#guard !Myanmar.exportLawful { item := .monitoring, authorised := true, repressionRisk := true }
-- De-mining equipment listed in Annex I, authorised in advance.
#guard Myanmar.exportLawful { item := .repressionEquipment, authorised := true, purpose := .demining }
#guard Myanmar.Criterion.reaches .tatmadawEntities .legal false
#guard !Myanmar.Criterion.reaches .tatmadawEntities .natural true

/-! ## DPRK -/

-- A remittance of EUR 4 000 is exempt; EUR 6 000 needs authorisation.
#guard DPRK.transferStatus .personalRemittance [400000] = .exempt
#guard DPRK.transferStatus .personalRemittance [600000] = .needsAuthorisation
-- Three linked payments of EUR 6 000 for a food contract (EUR 18 000 in total).
#guard DPRK.transferStatus .foodHealthHumanitarian [600000, 600000, 600000] = .needsAuthorisation
-- Official transfers of a Member State embassy in Pyongyang: exempt at any amount.
#guard DPRK.transferStatus .officialMission [100000000] = .exempt
#guard DPRK.transferStatus .other [100] = .prohibited

-- Trade.
#guard !DPRK.tradeLawful .refinedPetroleum .toDPRK {}
#guard DPRK.tradeLawful .refinedPetroleum .toDPRK
  { authorised := true, humanitarian := true, refinedPetroleumConditions := true }
#guard DPRK.tradeLawful .aviationFuel .toDPRK { returnFlightFuel := true }
#guard DPRK.tradeLawful .luxury .fromDPRK { personalOrDiplomatic := true }
#guard !DPRK.tradeLawful .banknotes .toDPRK {} true
#guard DPRK.catchAllBanned .other true true
#guard DPRK.art6Authorisation true ⟨2026, 11, 2⟩ ⟨2026, 11, 9⟩
#guard !DPRK.art6Authorisation true ⟨2026, 11, 2⟩ ⟨2026, 11, 8⟩
#guard DPRK.jvClosureDeadline none = ⟨2018, 1, 9⟩
#guard DPRK.jvClosureDeadline (some ⟨2018, 3, 1⟩) = ⟨2018, 6, 29⟩
#guard !DPRK.art17aHumanitarianPossible false .mining
#guard DPRK.accountAuthorisable true 0
#guard !DPRK.accountAuthorisable true 1

-- Ports and aircraft.
#guard !DPRK.portAccessLawful { dprkFlagged := true } {}
#guard DPRK.portAccessLawful { dprkFlagged := true } { emergency := true }
#guard DPRK.portAccessLawful { dprkFlagged := true } { memberStateAuthorisation := true }
#guard !DPRK.portAccessLawful { statelessRefusedInspection := true } { forInspection := true }
#guard DPRK.portAccessLawful {} {}
#guard !DPRK.aircraftLawful true false false

/-! ## Belarus sectoral measures -/

-- Dual-use goods: humanitarian exemption for a non-military NGO, declared and notified.
#guard Belarus.DualUseExport.lawful { nonMilitary := true, exemptPurpose := some .humanitarianEmergency }
-- Software updates for a Lithuanian-owned subsidiary, authorised.
#guard Belarus.DualUseExport.lawful { nonMilitary := true, authorised := true, authPurpose := some .softwareUpdates }
-- The same, with reasonable grounds of a military end-user: refused.
#guard !Belarus.DualUseExport.lawful
  { nonMilitary := true, authorised := true, authPurpose := some .softwareUpdates, militaryRisk := true }
-- Annex V end-user: only Art. 1fa(1b).
#guard !Belarus.DualUseExport.lawful
  { nonMilitary := true, endUserAnnexV := true, exemptPurpose := some .humanitarianEmergency }
#guard Belarus.DualUseExport.lawful { nonMilitary := true, endUserAnnexV := true, authorised := true, urgentPrevention := true }
#guard Belarus.ExportList.transitBanned .dualUse
#guard !Belarus.ExportList.transitBanned .luxury
-- A EUR 450 handbag is a luxury good; a EUR 250 one is not.
#guard Belarus.luxuryCovered 45000
#guard !Belarus.luxuryCovered 25000

-- Gold exported from Belarus on 1 July 2024 is not covered; on 2 July 2024 it is.
#guard !Belarus.goldCovered ⟨2024, 7, 1⟩
#guard Belarus.goldCovered ⟨2024, 7, 2⟩

-- Legacy contracts.
#guard Belarus.art1bb.covers ⟨2026, 3, 1⟩ ⟨2026, 7, 25⟩
#guard !Belarus.art1bb.covers ⟨2026, 3, 1⟩ ⟨2026, 7, 26⟩
#guard Belarus.art1aa.openOn ⟨2026, 12, 11⟩

-- Securities and deposits.
#guard Belarus.securitiesBanned .annexIXBank 365 ⟨2021, 7, 1⟩
#guard !Belarus.securitiesBanned .annexIXBank 365 ⟨2021, 6, 29⟩
#guard Belarus.securitiesBanned (.subsidiary 5100) 180 ⟨2023, 1, 1⟩
#guard !Belarus.loanBanned .state 365 ⟨2025, 1, 1⟩ true
#guard Belarus.depositBanned { belarusEstablished := true } 9500000 600000
#guard !Belarus.depositBanned { belarusOwnedShareBp := 5000 } 9500000 600000
#guard !Belarus.cryptoGovernanceBanned false ⟨2026, 8, 24⟩
#guard Belarus.cryptoGovernanceBanned true ⟨2025, 3, 26⟩

-- Services.
#guard Belarus.serviceStatus .otherService true ⟨2026, 12, 11⟩ = .needsAuthorisation
#guard Belarus.serviceStatus .otherService true ⟨2026, 12, 11⟩ true = .allowed
#guard Belarus.serviceStatus .accounting false ⟨2026, 12, 11⟩ = .allowed
#guard Belarus.serviceStatus .spaceAiComputing true ⟨2025, 11, 24⟩ = .allowed

-- Annex XV transactions: a Belarusian subsidiary owned 51 % by an Annex XV entity.
#guard Belarus.zbProhibited (some 5100) ⟨2026, 4, 24⟩ ⟨2026, 12, 1⟩ none
#guard !Belarus.zbProhibited (some 5000) ⟨2026, 4, 24⟩ ⟨2026, 12, 1⟩ none
#guard !Belarus.zbProhibited none ⟨2026, 4, 24⟩ ⟨2026, 12, 1⟩ (some .paymentsDue) (some ⟨2026, 3, 1⟩)
#guard !Belarus.zbProhibited none ⟨2026, 4, 24⟩ ⟨2026, 4, 23⟩ none

-- Road transport.
#guard !Belarus.haulageLawful { establishment := .other, belarusTrailer := true } ⟨2026, 12, 11⟩
#guard Belarus.haulageLawful { establishment := .belarus, universalMail := true } ⟨2026, 12, 11⟩
#guard Belarus.haulageLawful { establishment := .union, belarusShareBp := 4000, establishedOn := ⟨2023, 1, 1⟩ } ⟨2024, 8, 1⟩
#guard Belarus.haulageLawful { establishment := .union, belarusShareBp := 4000, establishedOn := ⟨2023, 1, 1⟩, ownersEuOrPermit := true } ⟨2026, 12, 11⟩
#guard !Belarus.admissible 2500 false
#guard Belarus.capitalChangeAllowed 3000 2400
#guard !Belarus.capitalChangeAllowed 2000 2600

-- Asset freeze specifics.
#guard Belarus.IntermediaryRelease.authorisable
  { partiesUnlisted := true, accountsUnlisted := true, noBreach := true, heldByCsd := false,
    initiatedThroughListed := false }
#guard !Belarus.IntermediaryRelease.authorisable
  { partiesUnlisted := true, accountsUnlisted := true, noBreach := true, heldByCsd := true,
    initiatedThroughListed := false }
#guard Belarus.Criterion.associationExtends .militaryIndustrial
#guard !Belarus.Criterion.associationExtends .hybridOwned

-- Other rules.
#guard Belarus.publicFinancingLawful ⟨2022, 3, 9⟩ false false false 0
#guard Belarus.publicFinancingLawful ⟨2026, 1, 1⟩ false true true 1000000000
#guard Belarus.noBelarusClauseRequired false false false ⟨2025, 1, 1⟩
#guard !Belarus.noBelarusClauseRequired false false false ⟨2024, 6, 30⟩
#guard !Belarus.noBelarusClauseRequired true false false ⟨2025, 1, 1⟩
#guard Belarus.dueDiligenceFrom true = ⟨2025, 5, 26⟩
#guard Belarus.leaseExecutionAuthorisable ⟨2023, 8, 4⟩ true true
#guard !Belarus.leaseExecutionAuthorisable ⟨2023, 8, 5⟩ true true
#guard Belarus.forumNecessitatis false true
#guard !Belarus.flightLawful true false false
#guard Belarus.commissionTransmissionDue ⟨2026, 11, 30⟩ = ⟨2026, 12, 30⟩

/-! ## Jurisdiction -/

-- A Belarusian engineer employed in Minsk by a company incorporated in Lithuania: the company
-- is caught (Art. 10, fourth indent), the engineer as such is not.
#guard Belarus.applies { memberStateIncorporated := true }
#guard !Belarus.applies {}

end EuLaw.Sanctions.EuropeAsiaTests
