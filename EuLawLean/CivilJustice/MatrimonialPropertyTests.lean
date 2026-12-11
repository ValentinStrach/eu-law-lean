import EuLawLean.CivilJustice.MatrimonialProperty

/-!
# Matrimonial Property Regulation 2016/1103: tests

International couples in typical situations (facts invented, persons fictitious).
-/

namespace EuLaw.CivilJustice.MatrimonialProperty.Tests

open EuLaw.CivilJustice.MatrimonialProperty
open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa.Country

-- Entry into force and application (Arts. 69 and 70)

#guard entryIntoForce == ⟨2016, 7, 28⟩
#guard appliesFrom 26 == ⟨2019, 1, 29⟩
#guard appliesFrom 64 == ⟨2018, 4, 29⟩
#guard appliesFrom 66 == ⟨2016, 7, 29⟩
#guard appliesToProceedings ⟨2019, 1, 29⟩
#guard !appliesToProceedings ⟨2019, 1, 28⟩
#guard chapterIVApplies ⟨2018, 11, 5⟩ ⟨2019, 6, 3⟩ true
#guard !chapterIVApplies ⟨2018, 11, 5⟩ ⟨2019, 6, 3⟩ false
#guard !chapterIVApplies ⟨2018, 11, 5⟩ ⟨2018, 12, 20⟩ true
#guard chapterIIIApplies ⟨2019, 1, 29⟩ none
#guard !chapterIIIApplies ⟨2019, 1, 28⟩ none
#guard chapterIIIApplies ⟨2005, 9, 10⟩ (some ⟨2021, 2, 1⟩)

-- Participating Member States (Art. 70(2), Decision 2016/954)

#guard participating DE && participating FR && participating CY && participating SE
#guard participating EL && participating HR && participating MT && participating CZ
#guard !participating PL && !participating DK && !participating IE && !participating EE
#guard !participating .LT && !participating RO && !participating HU && !participating US

-- Scope (Art. 1)

#guard Question.regime.inScope
#guard !Question.succession.inScope
#guard !Question.maintenance.inScope
#guard !Question.pensionAdjustment.inScope

-- Applicable law without choice (Art. 26)

-- A German and a French national marry in Paris in 2020 and settle in Brussels.
def anneKlaus : Couple :=
  { marriage := ⟨2020, 6, 13⟩, firstCommonResidence := some BE, nationalities1 := [FR],
    nationalities2 := [DE], closestConnection := FR }
#guard objectiveLaw anneKlaus == (BE, .firstResidence)
#guard applicableLaw anneKlaus none none == (BE, .firstResidence)

-- Two Italians marry in 2021 but keep living apart, in Milan and in London.
def italians : Couple :=
  { marriage := ⟨2021, 4, 24⟩, firstCommonResidence := none, nationalities1 := [IT],
    nationalities2 := [IT, UK], closestConnection := UK }
#guard objectiveLaw italians == (IT, .commonNationality)

-- Both are German and French and never live together: Art. 26(2), closest connection.
def dualNationals : Couple :=
  { marriage := ⟨2022, 9, 3⟩, firstCommonResidence := none, nationalities1 := [DE, FR],
    nationalities2 := [FR, DE], closestConnection := LU }
#guard dualNationals.commonNationalities.length == 2
#guard objectiveLaw dualNationals == (LU, .closestConnection)

-- A nationality listed twice is still one nationality.
def repeated : Couple :=
  { marriage := ⟨2022, 9, 3⟩, firstCommonResidence := none, nationalities1 := [DE, DE],
    nationalities2 := [DE], closestConnection := AT }
#guard objectiveLaw repeated == (DE, .commonNationality)

-- Art. 20: the law of a third State applies.
def newYorkers : Couple :=
  { marriage := ⟨2019, 5, 18⟩, firstCommonResidence := some US, nationalities1 := [ES],
    nationalities2 := [PT], closestConnection := US }
#guard objectiveLaw newYorkers == (US, .firstResidence)

-- Art. 26(3): two years in New York, then five years in Lyon, both relying on French law.
def toLyon : ExceptionApplication :=
  { otherState := FR, lastCommonResidence := FR, lastResidenceEstablished := ⟨2021, 6, 1⟩,
    monthsInOther := 60, monthsInFirst := 24, significantlyLonger := true, bothRelied := true,
    oneSpouseDisagrees := false, courtGrants := true }
#guard exceptionApplies newYorkers toLyon
#guard lawWithoutChoice newYorkers (some toLyon) == (FR, .exception)
#guard exceptionEffectiveFrom newYorkers toLyon == ⟨2019, 5, 18⟩
#guard exceptionEffectiveFrom newYorkers { toLyon with oneSpouseDisagrees := true } == ⟨2021, 6, 1⟩
#guard !exceptionApplies newYorkers { toLyon with bothRelied := false }
#guard !exceptionApplies newYorkers { toLyon with courtGrants := false }
#guard !exceptionApplies newYorkers { toLyon with monthsInOther := 20 }

-- A matrimonial property agreement before moving to Lyon excludes the exception.
def newYorkersWithAgreement : Couple := { newYorkers with agreementDate := some ⟨2019, 5, 10⟩ }
#guard !exceptionApplies newYorkersWithAgreement toLyon
#guard lawWithoutChoice newYorkersWithAgreement (some toLyon) == (US, .firstResidence)

-- The exception never displaces a law of common nationality.
#guard !exceptionApplies italians { toLyon with otherState := FR }

-- Choice of law (Arts. 22 and 23)

def signed : Form := ⟨true, true, true⟩

-- Spouses living in Vienna and Munich choose German law.
def chooseGerman : ChoiceOfLaw :=
  { law := DE, concluded := ⟨2023, 2, 14⟩, residence1 := AT, residence2 := DE,
    nationalities1 := [AT], nationalities2 := [IT], form := signed }
#guard chooseGerman.valid
#guard applicableLaw anneKlaus (some chooseGerman) none == (DE, .choice)

-- Swiss law has no connection with them.
#guard !({ chooseGerman with law := CH } : ChoiceOfLaw).valid
-- Italian law: a nationality of one spouse.
#guard ({ chooseGerman with law := IT } : ChoiceOfLaw).valid
-- An unsigned agreement is invalid; the cascade applies instead.
#guard !({ chooseGerman with form := ⟨true, true, false⟩ } : ChoiceOfLaw).valid
#guard applicableLaw anneKlaus (some { chooseGerman with form := ⟨true, true, false⟩ }) none == (BE, .firstResidence)

-- Art. 23(3): different Member States, the formalities of either suffice.
def onlyGermanForm : Country → Bool := fun x => x == DE
#guard ({ chooseGerman with meetsFormalities := onlyGermanForm } : ChoiceOfLaw).valid
-- Art. 23(2): both in Austria, Austrian formalities must be met.
#guard !({ chooseGerman with residence2 := AT, meetsFormalities := onlyGermanForm } : ChoiceOfLaw).formallyValid
#guard ({ chooseGerman with residence2 := AT, meetsFormalities := fun x => x == AT } : ChoiceOfLaw).formallyValid
-- Art. 23(4): only one spouse in a Member State (Poland does not participate).
#guard !({ chooseGerman with residence2 := PL, meetsFormalities := onlyGermanForm } : ChoiceOfLaw).formallyValid
#guard ({ chooseGerman with residence2 := PL, meetsFormalities := fun x => x == AT } : ChoiceOfLaw).formallyValid

-- Art. 25: a marriage contract must also meet the formalities of the regime law.
#guard agreementFormallyValid signed AT DE onlyGermanForm DE
#guard !agreementFormallyValid signed AT DE onlyGermanForm BE

-- Art. 69(3): married in 2010, no choice: national conflict rules; a 2023 choice brings it in.
def married2010 : Couple :=
  { marriage := ⟨2010, 7, 3⟩, firstCommonResidence := some AT, nationalities1 := [AT],
    nationalities2 := [IT], closestConnection := AT }
#guard applicableLawInTime married2010 none none == none
#guard applicableLawInTime married2010 (some chooseGerman) none == some (DE, .choice)

-- Art. 22(2) and (3): a change of law on 14 February 2023.
#guard lawAt BE DE ⟨2023, 2, 14⟩ false false ⟨2022, 5, 1⟩ == BE
#guard lawAt BE DE ⟨2023, 2, 14⟩ true false ⟨2022, 5, 1⟩ == DE
#guard lawAt BE DE ⟨2023, 2, 14⟩ true true ⟨2022, 5, 1⟩ == BE
#guard lawAt BE DE ⟨2023, 2, 14⟩ false true ⟨2023, 3, 1⟩ == DE

-- Third parties (Art. 28)

def bankLoan : ThirdPartyCase := { regimeLaw := NL, transactionLaw := FR }
#guard !bankLoan.invocable
#guard bankLoan.governingLaw == FR
#guard ({ bankLoan with knewOrShouldHave := true } : ThirdPartyCase).governingLaw == NL
#guard ({ bankLoan with commonResidence := some NL } : ThirdPartyCase).invocable
#guard ({ bankLoan with immoveableSitus := some ES } : ThirdPartyCase).governingLaw == ES
#guard ({ bankLoan with disclosedUnder := fun x => x == FR } : ThirdPartyCase).invocable

-- Jurisdiction (Arts. 4 to 11)

-- A Croatian-Slovene couple, both living in Zagreb; the wife sues in Zagreb.
def zagreb : Proceedings :=
  { seised := ⟨2025, 10, 6⟩, forum := HR, applicantResidence := HR, respondentResidence := HR,
    marriagePlace := SI }
#guard art6States zagreb == [HR]
#guard ground zagreb (HR, .firstResidence) == some .general
#guard ground { zagreb with forum := SI } (HR, .firstResidence) == none

-- Art. 6(b): the husband moved to Canada, the wife stayed in Lisbon.
def lisbon : Proceedings :=
  { seised := ⟨2025, 3, 3⟩, forum := PT, applicantResidence := PT, respondentResidence := other,
    lastCommonResidence := some PT, oneStillResides := true, marriagePlace := PT }
#guard art6States lisbon == [PT]

-- Art. 6(c): the respondent lives in Rome, the applicant in Warsaw (Poland does not participate).
def rome : Proceedings :=
  { seised := ⟨2025, 3, 3⟩, forum := IT, applicantResidence := PL, respondentResidence := IT,
    marriagePlace := PL }
#guard art6States rome == [IT]
#guard ground { rome with forum := PL } (PL, .firstResidence) == none

-- Art. 6(d): both living in the United States, both Greek.
def greeks : Proceedings :=
  { seised := ⟨2025, 3, 3⟩, forum := EL, applicantResidence := US, respondentResidence := US,
    applicantNationalities := [EL], respondentNationalities := [EL, US], marriagePlace := US }
#guard art6States greeks == [EL]
#guard ground greeks (US, .firstResidence) == some .general

-- Art. 4: the husband died; his succession is before an Austrian court.
def vienna : Proceedings := { zagreb with successionForum := some AT, forum := AT }
#guard ground vienna (HR, .firstResidence) == some .succession
#guard ground { vienna with forum := HR } (HR, .firstResidence) == none
-- A succession court in a non-participating State (Poland) does not trigger Art. 4.
#guard ground { zagreb with successionForum := some PL } (HR, .firstResidence) == some .general

-- Art. 5: divorce in Paris on both spouses' residence; the property claim follows it.
def parisDivorce : DivorceSeisin := { forum := FR, bases := [.art3 .bothResident] }
def paris : Proceedings :=
  { seised := ⟨2025, 1, 8⟩, forum := FR, divorce := some parisDivorce, applicantResidence := FR,
    respondentResidence := FR, marriagePlace := DE }
#guard ground paris (DE, .choice) == some .divorce
-- Seised on one year of the applicant's residence: agreement needed (Art. 5(2)(a)).
def parisOneYear : DivorceSeisin := { forum := FR, bases := [.art3 .applicantOneYear] }
#guard !parisOneYear.confers
#guard ({ parisOneYear with spousesAgree := true } : DivorceSeisin).confers
-- An agreement concluded before seisin must be in writing, dated and signed (Art. 5(3)).
#guard !({ parisOneYear with spousesAgree := true, agreementBeforeSeisin := true } : DivorceSeisin).confers
#guard ({ parisOneYear with spousesAgree := true, agreementBeforeSeisin := true, agreementForm := signed } : DivorceSeisin).confers
-- Without agreement, Art. 6 applies: the respondent lives in Belgium.
def parisWeak : Proceedings :=
  { paris with divorce := some parisOneYear, applicantResidence := FR, respondentResidence := BE }
#guard ground parisWeak (DE, .choice) == none
#guard ground { parisWeak with forum := BE } (DE, .choice) == some .general

-- Art. 7: choice of the courts of the place of marriage (Germany), exclusive.
def chosenGermany : Proceedings := { zagreb with courtChoice := some ⟨DE, signed⟩, marriagePlace := DE }
#guard ground chosenGermany (HR, .firstResidence) == none
#guard ground { chosenGermany with forum := DE } (HR, .firstResidence) == some .choiceOfCourt
-- An unsigned choice is ineffective.
#guard ground { chosenGermany with courtChoice := some ⟨DE, ⟨true, true, false⟩⟩ } (HR, .firstResidence) == some .general
-- The courts of the law of closest connection cannot be chosen.
#guard ground { zagreb with courtChoice := some ⟨LU, signed⟩, forum := LU } (LU, .closestConnection) == none

-- Art. 8: appearance in Luxembourg, whose law the spouses chose.
#guard ground { zagreb with forum := LU, appearanceWithoutContest := true } (LU, .choice) == some .appearance
#guard ground { zagreb with forum := LU, appearanceWithoutContest := true, defendantInformed := false } (LU, .choice) == none

-- Art. 10: spouses in Switzerland, both Swiss, owning a chalet in France.
def swiss : Proceedings :=
  { seised := ⟨2025, 3, 3⟩, forum := FR, applicantResidence := CH, respondentResidence := CH,
    applicantNationalities := [CH], respondentNationalities := [CH], marriagePlace := CH,
    immoveables := [FR] }
#guard art6States swiss == []
#guard ground swiss (CH, .firstResidence) == some .subsidiary
#guard Ground.subsidiary.limitedToImmoveables
#guard ground { swiss with forum := DE } (CH, .firstResidence) == none

-- Art. 11: no property in a Member State, proceedings impossible in the third State.
def necessityCase : Proceedings :=
  { swiss with forum := ES, immoveables := [], thirdStateImpossible := true, sufficientConnection := true }
#guard ground necessityCase (CH, .firstResidence) == some .necessity
#guard ground { necessityCase with sufficientConnection := false } (CH, .firstResidence) == none

-- Art. 9: declining when the marriage is not recognised.
#guard mayDecline .general true false
#guard !mayDecline .general true true
#guard !mayDecline .divorce true false
#guard alternativeForums zagreb (HR, .firstResidence) .general none == [SI]
#guard alternativeForums zagreb (HR, .firstResidence) .general (some ⟨SI, signed⟩) == [SI]

-- Art. 12 and Art. 17
#guard counterclaim (some .general) .regime
#guard !counterclaim none .regime
#guard mustStay ⟨2025, 3, 5⟩ ⟨2025, 3, 3⟩ true
#guard !mustStay ⟨2025, 3, 3⟩ ⟨2025, 3, 5⟩ true

-- Recognition and enforcement (Arts. 36 to 60)

def noGround : Succession.NonRecognition := {}
#guard recognised FR DE noGround
#guard recognised FR DE { noGround with wrongOnSubstance := true }
#guard !recognised FR DE { noGround with publicPolicy := true }
#guard !recognised FR PL noGround
-- Art. 49(5): service on Monday 2 March 2026.
#guard appealDeadline [] ⟨2026, 3, 2⟩ false == ⟨2026, 4, 1⟩
#guard appealDeadline [] ⟨2026, 3, 2⟩ true == ⟨2026, 5, 1⟩
#guard !enforcementMeasuresAllowed [] ⟨2026, 3, 2⟩ false false ⟨2026, 4, 1⟩
#guard enforcementMeasuresAllowed [] ⟨2026, 3, 2⟩ false false ⟨2026, 4, 2⟩
#guard !enforcementMeasuresAllowed [] ⟨2026, 3, 2⟩ false true ⟨2026, 4, 2⟩
#guard instrumentEffective false && !instrumentEffective true

end EuLaw.CivilJustice.MatrimonialProperty.Tests
