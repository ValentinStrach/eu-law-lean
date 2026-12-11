import EuLawLean.Health.VeterinaryMedicines

/-!
# Tests: Veterinary Medicinal Products Regulation (EU) 2019/6

Illustrative products, dossiers and treatments; withdrawal periods in hours (SPC) and days.
-/

namespace EuLaw.Health.VeterinaryMedicines.Tests

open EuLaw.Time EuLaw.Health.VeterinaryMedicines

-- Art. 160: application date
#guard appliesFrom == ⟨2022, 1, 28⟩

-- Art. 2(1), (7): an industrial vaccine is in scope; a feed additive and an R&D product are not
#guard inScope ⟨true, true, none⟩
#guard !inScope ⟨true, true, some .feedAdditive⟩
#guard !inScope ⟨true, true, some .researchAndDevelopment⟩
#guard !inScope ⟨false, true, none⟩

-- Art. 4(29): a product for goats is for a limited market; one for dogs and cats is not
#guard limitedMarket [.other 1] false
#guard !limitedMarket [.dog, .cat] false
#guard limitedMarket [.dog] true

-- Art. 5(4), (5): food-producing product with an allowed substance, applicant in the Union
def cattleProduct : MAFacts := ⟨true, true, true, true, false⟩
#guard grantable cattleProduct
#guard !grantable { cattleProduct with substanceAllowed := false }
#guard !grantable { cattleProduct with establishedInUnion := false }
#guard grantable { cattleProduct with foodProducing := false, substanceAllowed := false }
#guard mayPlaceOnMarket cattleProduct
#guard !mayPlaceOnMarket { cattleProduct with authorised := false }
-- Art. 2(5): a registered homeopathic product needs no marketing authorisation
#guard mayPlaceOnMarket { cattleProduct with authorised := false, registeredHomeopathic := true }

-- Art. 5(6): exemption for an aquarium product sold without prescription
#guard petExemptionPossible true false true
#guard !petExemptionPossible true true true

-- Arts. 5(2), 24(1), (5): validity
#guard expiry ⟨2023, 3, 1⟩ 0 .unlimited == none
#guard expiry ⟨2023, 3, 1⟩ 0 .limitedMarket == some ⟨2028, 3, 1⟩
#guard expiry ⟨2023, 3, 1⟩ 1 .limitedMarket == some ⟨2033, 3, 1⟩
-- Art. 24(3): re-examination at least six months before expiry
#guard reexaminationInTime ⟨2027, 9, 1⟩ ⟨2028, 3, 1⟩
#guard !reexaminationInTime ⟨2027, 9, 2⟩ ⟨2028, 3, 1⟩
-- Art. 24(4): still valid after expiry while the re-examination is pending
#guard limitedValidOn ⟨2023, 3, 1⟩ 0 none ⟨2028, 2, 29⟩
#guard !limitedValidOn ⟨2023, 3, 1⟩ 0 none ⟨2028, 3, 1⟩
#guard limitedValidOn ⟨2023, 3, 1⟩ 0 (some ⟨2027, 8, 1⟩) ⟨2028, 6, 1⟩

-- Art. 39(1): base periods
#guard baseYears false [.cattle] == 10
#guard baseYears true [.pig] == 14
#guard baseYears false [.bee] == 18
#guard baseYears false [.other 7] == 14
#guard baseYears false [.cattle, .other 2] == 14

-- Art. 40(1): first authorisation for cattle, pigs and sheep for meat: 10 + 2 years
def tripleDossier : Dossier := { granted := ⟨2022, 6, 1⟩, species := [.cattle, .pig, .sheepForMeat] }
#guard tripleDossier.totalYears == 12
#guard tripleDossier.protectionEnd == ⟨2034, 6, 1⟩

-- Art. 40(1): a dog product extended to cats by a variation submitted in time (2027) and to
-- chickens too late (2031, less than three years before 2032)
def dogDossier : Dossier :=
  { granted := ⟨2022, 6, 1⟩, species := [.dog],
    variations := [(.cat, ⟨2027, 1, 10⟩), (.chicken, ⟨2031, 1, 10⟩)] }
#guard dogDossier.baseEnd == ⟨2032, 6, 1⟩
#guard dogDossier.totalYears == 11
-- the same species twice counts once
#guard ({ dogDossier with variations := [(.cat, ⟨2027, 1, 10⟩), (.cat, ⟨2028, 1, 10⟩)] }).totalYears == 11

-- Art. 40(2): goats and rabbits: 14 + 4 = 18
#guard ({ granted := ⟨2022, 6, 1⟩, species := [.other 1, .other 2] } : Dossier).totalYears == 18
-- Art. 40(3): cap at 18 years: cattle plus five variations to other species
def capped : Dossier :=
  { granted := ⟨2022, 6, 1⟩, species := [.cattle],
    variations := [(.other 1, ⟨2023, 1, 1⟩), (.other 2, ⟨2023, 2, 1⟩), (.other 3, ⟨2023, 3, 1⟩)] }
#guard capped.totalYears == 18

-- Art. 38(1)(a): reference allowed two years before expiry (end 1 June 2034)
#guard !mayRefer tripleDossier ⟨2032, 6, 1⟩ false
#guard mayRefer tripleDossier ⟨2032, 6, 2⟩ false
#guard mayRefer tripleDossier ⟨2025, 1, 1⟩ true
-- Arts. 40(4), (5)
#guard mrlDataEnd ⟨2022, 6, 1⟩ == ⟨2027, 6, 1⟩
#guard variationDataEnd ⟨2024, 2, 29⟩ == ⟨2028, 2, 29⟩

-- Art. 42(2): a monoclonal antibody for dogs must go centralised
def mab : Product := { biotech := true }
#guard mandatoryCentralised mab
#guard routeOpen mab ⟨2026, 1, 1⟩ .centralised
#guard !routeOpen mab ⟨2026, 1, 1⟩ .national
#guard !routeOpen mab ⟨2026, 1, 1⟩ .decentralised
-- Art. 42(4): a generic already authorised elsewhere in the Union: no optional centralised route
def generic : Product := { authorisedInUnion := true }
#guard !routeOpen generic ⟨2026, 1, 1⟩ .centralised
#guard routeOpen generic ⟨2026, 1, 1⟩ .decentralised
-- Art. 46(2): a national application pending in another Member State closes the national route
#guard !routeOpen { generic with nationalPendingElsewhere := true } ⟨2026, 1, 1⟩ .national
-- Art. 52(3): mutual recognition six months after a national grant of 15 March 2025
def nationalOne : Product := { authorisedInUnion := true, nationalMA := some ⟨2025, 3, 15⟩ }
#guard !routeOpen nationalOne ⟨2025, 9, 14⟩ .mutualRecognition
#guard routeOpen nationalOne ⟨2025, 9, 15⟩ .mutualRecognition
#guard !routeOpen nationalOne ⟨2025, 9, 15⟩ .national
-- Art. 53(1): subsequent recognition after a completed decentralised procedure
#guard routeOpen { dcpOrMrpCompleted := true } ⟨2026, 1, 1⟩ .subsequentRecognition

-- Arts. 44, 47, 49, 54: time limits
#guard agencyOpinionDays false 0 == 210
#guard agencyOpinionDays false 120 == 300
#guard agencyOpinionDays true 0 == 150
#guard agencyOpinionDeadline ⟨2026, 1, 5⟩ false 0 == ⟨2026, 8, 3⟩
#guard commissionDraftDeadline ⟨2026, 8, 3⟩ == ⟨2026, 8, 18⟩
#guard nationalDeadline ⟨2026, 1, 5⟩ == ⟨2026, 8, 3⟩
#guard grantDeadline ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ == ⟨2026, 4, 9⟩
#guard reviewReportDeadline ⟨2026, 5, 4⟩ == ⟨2026, 8, 2⟩

-- Art. 107: antimicrobial uses
#guard amUseAllowed { purpose := .treatment }
#guard !amUseAllowed { purpose := .growthPromotion }
#guard !amUseAllowed { purpose := .routine }
-- prophylaxis of a herd of 40 calves with an antibiotic: not allowed
#guard !amUseAllowed { purpose := .prophylaxis, animals := 40, restrictedNumber := true, riskVeryHigh := true, consequencesSevere := true }
-- the same with a non-antibiotic antimicrobial (an antiviral) for a restricted number: allowed
#guard amUseAllowed { purpose := .prophylaxis, antibiotic := false, animals := 3, restrictedNumber := true, riskVeryHigh := true, consequencesSevere := true }
-- prophylaxis of a single dog without very high risk: not allowed
#guard !amUseAllowed { purpose := .prophylaxis, consequencesSevere := true }
-- metaphylaxis with high risk of spread and no alternative
#guard amUseAllowed { purpose := .metaphylaxis, animals := 200, spreadRiskHigh := true, noAlternative := true }
#guard !amUseAllowed { purpose := .metaphylaxis, animals := 200, spreadRiskHigh := true }
-- Art. 107(5), (7)
#guard !amUseAllowed { purpose := .treatment, designated := true, cascade := true }
#guard !amUseAllowed { purpose := .treatment, nationalBan := true }

-- Arts. 112 to 114: cascade choices
def onlyHuman (s : Step) : Bool := s == .human || s == .thirdCountry
#guard cascadeChoice .terrestrial false onlyHuman == some .human
#guard cascadeChoice .terrestrial false (fun s => s == .vetNonFood || s == .human) == some .vetNonFood
#guard cascadeChoice .nonFood true (fun s => s == .thirdCountry) == none
#guard cascadeChoice .nonFood false (fun s => s == .thirdCountry) == some .thirdCountry
#guard cascadeChoice .aquatic false (fun s => s == .vetTerrestrial) == some .vetTerrestrial

-- Art. 115(1)(a): meat
#guard meatDays .notAuthorised false == 28
#guard meatDays (.authorised (24 * 14)) false == 21
#guard meatDays (.authorised (24 * 5)) false == 8
#guard meatDays (.authorised 0) true == 1
-- Art. 115(1)(b): milk, SPC 84 hours: 126 hours, 5.25 days, rounded up to 6
#guard milkDays (.authorised 84) == 6
#guard milkDays .notAuthorised == 7
#guard milkDays (.authorised 0) == 1
-- Art. 115(1)(c): eggs
#guard eggDays .notAuthorised == 10
#guard eggDays (.authorised (24 * 3)) == 5
-- Art. 115(1)(d): aquatic species
#guard aquaticDD {} == 500
#guard aquaticDD { aquaticDD := some 150 } == 225
#guard aquaticDD { terrestrialDays := some 4 } == 200
#guard aquaticDD { terrestrialDays := some 12 } == 500
#guard aquaticDD { aquaticDD := some 0, terrestrialDays := some 0 } == 25
#guard aquaticDD { aquaticDD := some 301, terrestrialDays := some 2 } == 452
-- dates: slaughter from 28 days after a last dose on 20 March 2026
#guard withdrawalEnd ⟨2026, 3, 20⟩ 28 == ⟨2026, 4, 17⟩
#guard equineEnd ⟨2026, 3, 20⟩ == ⟨2026, 9, 20⟩

end EuLaw.Health.VeterinaryMedicines.Tests
