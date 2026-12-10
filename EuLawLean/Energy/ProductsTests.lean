import EuLawLean.Energy.Products

/-!
# Ecodesign, energy labelling, ESPR and tyre labelling: tests

Operators, products and figures are invented. Holidays are empty unless stated (weekends still
count as non-working days under Art. 3(4) of Regulation 1182/71).
-/

namespace EuLaw.Energy.ProductsTests

open EuLaw.Time EuLaw.Energy.Products

/-! ## Directive 2009/125/EC after Art. 79 ESPR -/

def heater : LegacyProduct := ⟨.legacy .spaceAndCombinationHeaters, true, false⟩
def sofa : LegacyProduct := ⟨.other, false, false⟩
def oldMotor : LegacyProduct := ⟨.other, true, false⟩
def repealedMeasure : LegacyProduct := ⟨.other, true, true⟩

-- Before 18 July 2024 the whole Directive applied, to anything.
#guard directiveApplies sofa .newMeasure ⟨2024, 7, 17⟩
-- On 10 December 2026 heaters can still get new Directive measures (Art. 79(1)(a)(i)).
#guard directiveApplies heater .newMeasure ⟨2026, 12, 10⟩
#guard directiveApplies heater .newMeasure ⟨2026, 12, 31⟩
#guard !directiveApplies heater .newMeasure ⟨2027, 1, 1⟩
-- Other groups go to the ESPR from 18 July 2024.
#guard !directiveApplies sofa .newMeasure ⟨2024, 7, 18⟩
-- Technical amendments to existing Art. 15 measures until 31 December 2030 (Art. 79(1)(a)(ii)).
#guard directiveApplies oldMotor .technicalAmendment ⟨2030, 12, 31⟩
#guard !directiveApplies oldMotor .technicalAmendment ⟨2031, 1, 1⟩
#guard !directiveApplies sofa .technicalAmendment ⟨2026, 1, 1⟩
-- Market surveillance under the Directive until the measure goes (Art. 79(1)(b)).
#guard directiveApplies oldMotor .marketSurveillance ⟨2040, 1, 1⟩
#guard !directiveApplies repealedMeasure .marketSurveillance ⟨2040, 1, 1⟩

-- Art. 15(2): more than 200 000 units a year (indicatively).
#guard qualifiesForMeasure 250000 true true
#guard !qualifiesForMeasure 200000 true true
#guard !qualifiesForMeasure 5000000 true false

-- Art. 79(4) ESPR: last legacy unit made on 30 June 2027, documentation until 30 June 2037.
#guard legacyDocumentationEnd ⟨2027, 6, 30⟩ = ⟨2037, 6, 30⟩
-- Request on Friday 4 June 2027: 10 days end Monday 14 June 2027.
#guard legacyDocumentationDue [] ⟨2027, 6, 4⟩ = ⟨2027, 6, 14⟩

/-! ## Energy labelling, Regulation 2017/1369 -/

-- 35 % of the units in class A: review (a).
def fridges : Distribution := ⟨35, 20, 20, 15, 10, 0, 0⟩
#guard fridges.triggerA
#guard reviewDue fridges true
-- No review without expected technological development.
#guard !reviewDue fridges false
-- 10 % in A and 45 % in B: review (b) only.
def dryers : Distribution := ⟨10, 45, 30, 15, 0, 0, 0⟩
#guard !dryers.triggerA
#guard dryers.triggerAB
-- 29 % in A and 20 % in B: no review.
def ovens : Distribution := ⟨29, 20, 30, 21, 0, 0, 0⟩
#guard !reviewDue ovens true

-- Art. 11(8): rescaled label with empty class A, majority in A after 12 years.
#guard validIntroduction ⟨0, 5, 20, 30, 25, 15, 5⟩ false 2027 2039
-- Only 8 years: invalid.
#guard !validIntroduction ⟨0, 5, 20, 30, 25, 15, 5⟩ false 2027 2035
-- Art. 11(9): rapidly developing technology, class B must be empty too.
#guard !validIntroduction ⟨0, 5, 20, 30, 25, 15, 5⟩ true 2027 2039
#guard validIntroduction ⟨0, 0, 25, 30, 25, 15, 5⟩ true 2027 2031

-- Art. 11(7): estimate on 15 March 2027, study due 15 March 2030.
#guard reviewStudyDeadline ⟨2027, 3, 15⟩ = ⟨2030, 3, 15⟩
-- Art. 11(10): ecodesign forbids classes below D: E, F, G are grey.
#guard isGrey .D .E && isGrey .D .G && !isGrey .D .D

-- The first rescaled labels (washing machines, fridges, ...) were displayed from
-- Monday 1 March 2021.
def display2021 : Date := ⟨2021, 3, 1⟩
#guard dualLabelStart display2021 = ⟨2020, 11, 1⟩
-- Dealers had 14 working days: until Friday 19 March 2021 (no holidays).
#guard Date.ofDays (replacementDeadline [] display2021) = ⟨2021, 3, 19⟩
-- With a holiday on Friday 19 March 2021 (Saint Joseph, in some regions): Monday 22 March.
#guard Date.ofDays (replacementDeadline [⟨2021, 3, 19⟩] display2021) = ⟨2021, 3, 22⟩
#guard !mayShowRescaled display2021 ⟨2021, 2, 28⟩
#guard mayShowRescaled display2021 display2021
#guard mayShowOld [] display2021 false (Date.toDays ⟨2021, 3, 19⟩)
#guard !mayShowOld [] display2021 false (Date.toDays ⟨2021, 3, 22⟩)
-- Stock of a supplier that ceased activity: sell-off until 1 December 2021.
#guard sellOffEnd display2021 = ⟨2021, 12, 1⟩
#guard mayShowOld [] display2021 true (Date.toDays ⟨2021, 11, 30⟩)
-- Art. 11(4): display 18 months after a delegated act in force on 1 July 2026: 1 January 2028.
#guard rescaledDisplayStart ⟨2026, 7, 1⟩ false = ⟨2028, 1, 1⟩

-- Art. 3(2): request on Thursday 10 December 2026, labels due Thursday 17 December 2026.
#guard Date.ofDays (labelDeliveryDeadline [] ⟨2026, 12, 10⟩) = ⟨2026, 12, 17⟩

-- Art. 4: EPREL.
#guard eprelDuty ⟨2026, 12, 10⟩ = .beforePlacing
#guard eprelDuty ⟨2018, 5, 1⟩ = .by30June2019
#guard eprelDuty ⟨2016, 5, 1⟩ = .optional
#guard eprelComplianceRetentionEnd ⟨2026, 12, 10⟩ = ⟨2041, 12, 10⟩
#guard dir2010_30DocumentationEnd ⟨2017, 7, 31⟩ = ⟨2022, 7, 31⟩

/-! ## ESPR -/

-- Recommendation 2003/361 sizes (thousands of euros).
#guard classify 8 1500 900 = .micro
#guard classify 40 9000 12000 = .small
#guard classify 200 45000 60000 = .medium
#guard classify 200 60000 44000 = .large
#guard classify 300 10000 10000 = .large

-- A large fashion retailer incinerates unsold T-shirts (CN 6109) on 3 August 2026.
def tshirts : DestructionCase :=
  { size := .large, date := ⟨2026, 8, 3⟩, heading := 6109, disposal := .energyRecovery }
#guard prohibited tshirts
-- The same before the ban.
#guard !prohibited { tshirts with date := ⟨2026, 7, 18⟩ }
#guard prohibited { tshirts with date := ⟨2026, 7, 19⟩ }
-- Recycling is destruction too.
#guard prohibited { tshirts with disposal := .recycling }
-- Delivery for preparing for reuse is not destruction.
#guard !prohibited { tshirts with disposal := .preparingForReuse }
-- Trainers (6404) and leather jackets (4203), hats (6505): covered.
#guard prohibited { tshirts with heading := 6404 }
#guard prohibited { tshirts with heading := 4203 }
#guard prohibited { tshirts with heading := 6505 }
-- Laptops (8471) and bed linen (6302) are not in Annex VII.
#guard !prohibited { tshirts with heading := 8471 }
#guard !prohibited { tshirts with heading := 6302 }
-- A medium-sized retailer: from 19 July 2030.
#guard !prohibited { tshirts with size := .medium, date := ⟨2029, 1, 1⟩ }
#guard prohibited { tshirts with size := .medium, date := ⟨2030, 7, 19⟩ }
-- A small enterprise: never, unless the goods were passed to it to circumvent (Art. 25(2)).
#guard !prohibited { tshirts with size := .small }
#guard prohibited { tshirts with size := .small, suppliedToCircumvent := true }
-- Not unsold (sold and later discarded by the buyer): outside.
#guard !prohibited { tshirts with unsold := false }

-- Derogations, Delegated Regulation 2026/296.
-- (a) dangerous (e.g. restricted chemicals above limits), documented: allowed.
#guard !prohibited { tshirts with facts := { dangerous := true } }
-- The same without documentation (Art. 3): prohibited.
#guard prohibited { tshirts with facts := { dangerous := true, documented := false } }
-- (f) stained items, repair cost 4, replacement 10: repair is cost-effective, so prohibited.
#guard prohibited { tshirts with facts := { damaged := true, repairCost := 4, replacementCost := 10 } }
-- Repair cost 12 against replacement 10: allowed.
#guard !prohibited { tshirts with facts := { damaged := true, repairCost := 12, replacementCost := 10 } }
-- (g) design defect and repair impossible: allowed.
#guard !prohibited { tshirts with facts := { defective := true, repairFeasible := false } }
-- (h) donation offered to two entities for 30 days: not enough.
#guard prohibited { tshirts with facts := { entitiesOffered := 2, websiteOfferDays := 30 } }
-- Three entities: allowed; eight weeks on the website: allowed.
#guard !prohibited { tshirts with facts := { entitiesOffered := 3 } }
#guard !prohibited { tshirts with facts := { websiteOfferDays := 56 } }
#guard prohibited { tshirts with facts := { websiteOfferDays := 55 } }
-- Accepted donation: the route fails (the products should go to the donee).
#guard prohibited { tshirts with facts := { entitiesOffered := 5, donationAccepted := true } }
-- (i) received by a social economy entity, no recipient.
#guard !prohibited { tshirts with facts := { donatedNoRecipient := true } }

-- Art. 24 disclosure for calendar-year operators: the first large-company year is 2025.
#guard !disclosureApplies .large ⟨2024, 1, 1⟩
#guard disclosureApplies .large ⟨2025, 1, 1⟩
-- A July-June financial year starting 1 August 2024 is already covered.
#guard disclosureApplies .large ⟨2024, 8, 1⟩
#guard !disclosureApplies .medium ⟨2030, 1, 1⟩
#guard disclosureApplies .medium ⟨2031, 1, 1⟩
#guard !disclosureApplies .micro ⟨2031, 1, 1⟩
-- Implementing Regulation 2026/2: FY 2025 disclosed by 31 December 2026; format from FY 2028.
#guard disclosureDeadline ⟨2025, 12, 31⟩ = ⟨2026, 12, 31⟩
#guard !formatApplies ⟨2027, 1, 1⟩
#guard formatApplies ⟨2028, 1, 1⟩
-- Request on Monday 7 September 2026: documents due within 30 days, Wednesday 7 October 2026.
#guard documentsDue [] ⟨2026, 9, 7⟩ = ⟨2026, 10, 7⟩
#guard derogationRecordsEnd ⟨2026, 8, 3⟩ = ⟨2031, 8, 3⟩

-- Key dates.
#guard registryDeadline = banStart
#guard consolidatedInfoDue 0 = ⟨2027, 7, 19⟩
#guard consolidatedInfoDue 1 = ⟨2030, 7, 19⟩
#guard cementWindowOk ⟨2029, 6, 1⟩
#guard !cementWindowOk ⟨2028, 6, 1⟩
-- Art. 4(4): a delegated act in force 1 March 2026 applies at the earliest 1 September 2027.
#guard applicationDateOk ⟨2026, 3, 1⟩ ⟨2027, 9, 1⟩ false
#guard !applicationDateOk ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ false
#guard applicationDateOk ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true

-- Scope (Art. 1(2)).
#guard inEsprScope true true none
#guard !inEsprScope true true (some .medicinalProduct)

-- Digital product passport.
def dpp : Passport := ⟨true, true, true, true, true, true, true, true⟩
#guard mayPlaceOnMarket true (some dpp)
#guard !mayPlaceOnMarket true (some { dpp with registered := false })
#guard !mayPlaceOnMarket true none
#guard mayPlaceOnMarket false none
-- Art. 10(3)(b): request on Friday 11 December 2026, copy by Friday 18 December 2026.
#guard Date.ofDays (passportCopyDeadline [] ⟨2026, 12, 11⟩) = ⟨2026, 12, 18⟩

-- Art. 21: two operators with 85 % of the market: admissible; one operator: not.
#guard selfRegulationAdmissible 2 850 1000 true
#guard !selfRegulationAdmissible 1 950 1000 true
#guard !selfRegulationAdmissible 5 790 1000 true
-- Art. 65.
#guard awardWeightingOk 20 && !awardWeightingOk 10 && !awardWeightingOk 35
#guard targetOk 50 && !targetOk 49
#guard gppEligibleClass .B && !gppEligibleClass .C
#guard documentationEnd ⟨2028, 2, 29⟩ = ⟨2038, 2, 28⟩

/-! ## Tyre labelling, Regulation 2020/740 -/

-- A C1 summer tyre: RRC 6,4 N/kN, G(T) 1,58, 69 dB against a 72 dB limit.
def summer : TyreData := ⟨[.C1], 64, 158, 69, 72, false, false⟩
#guard label summer = ⟨.A, .A, 69, .A, false, false⟩
-- A C1 winter tyre with the snow and ice pictograms: RRC 8,5, G(T) 1,40 (G = 1,37), 71 dB.
def winter : TyreData := ⟨[.C1], 85, 140, 71, 72, true, true⟩
#guard label winter = ⟨.C, .C, 71, .B, true, true⟩
-- A C3 truck tyre: RRC 4,5 is B; G(T) 1,23 gives G = 1,20, class B; 74 dB over a 73 dB limit.
def truck : TyreData := ⟨[.C3], 45, 123, 74, 73, false, false⟩
#guard label truck = ⟨.B, .B, 74, .C, false, false⟩
-- A tyre that is both C1 and C2 is graded on the C2 scale: RRC 6,0 is B, not A.
#guard gradingClass [.C1, .C2] = .C2
#guard (label ⟨[.C1, .C2], 60, 150, 70, 72, false, false⟩).fuel = .B
#guard fuelClass .C1 60 = .A
-- Band edges: 6,5 is A and 6,6 is B for C1; 10,6 is E.
#guard fuelClass .C1 65 = .A && fuelClass .C1 66 = .B && fuelClass .C1 106 = .E
#guard wetGripClass .C1 155 = .A && wetGripClass .C1 154 = .B && wetGripClass .C1 109 = .E

-- Scope (Art. 2(2)).
def carTyre : TyreScope := { speedRatingKmh := 210, rimDiameterMm := 406 }
#guard carTyre.inScope
#guard !{ carTyre with studded := true }.inScope
#guard !{ carTyre with speedRatingKmh := 70 }.inScope
#guard !{ carTyre with rimDiameterMm := 254 }.inScope
#guard !{ carTyre with secondHand := true }.inScope
#guard { carTyre with secondHand := true, importedFromThirdCountry := true }.inScope

-- Art. 5: EPREL for tyres.
#guard tyreEprelDuty ⟨2021, 5, 1⟩ = .beforePlacing
#guard tyreEprelDuty ⟨2020, 9, 1⟩ = .by30June2019
#guard tyreEprelDuty ⟨2020, 6, 24⟩ = .optional
#guard tyreRetentionEnd ⟨2026, 12, 10⟩ = ⟨2031, 12, 10⟩
-- Request on Thursday 10 December 2026: 10 working days, Thursday 24 December 2026.
#guard Date.ofDays (tyreDocumentationDeadline [] ⟨2026, 12, 10⟩) = ⟨2026, 12, 24⟩
#guard labelSizeOk 75 110 && !labelSizeOk 70 110

end EuLaw.Energy.ProductsTests
