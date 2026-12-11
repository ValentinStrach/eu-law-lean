import EuLawLean.Programmes.AntiFraud

/-!
# Union Anti-Fraud Programme: tests

Worked cases for `AntiFraud.lean` (Regulation (EU) 2021/785, OJ version, no amending act
recorded by CELLAR). Amounts are in euro cents; countries and entities are illustrative.
-/

namespace EuLaw.Programmes.AntiFraud.Tests

open EuLaw.Time EuLaw.Programmes.AntiFraud
open EuLaw.Programmes.CERV (CountryKind Agreement Country)

/-! ## Dates (Arts. 1, 17 and 19) -/

#guard entryIntoForce == ⟨2021, 5, 17⟩
#guard applicationDate == ⟨2021, 1, 1⟩
#guard inPeriod ⟨2021, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2028, 1, 1⟩
#guard !inPeriod ⟨2020, 12, 31⟩

/-! ## Budget (Art. 3) -/

-- EUR 181,207 million, split 114,207 / 7 / 60 million.
#guard envelope == 18120700000
#guard allocation .a == 11420700000
#guard allocation .b == 700000000
#guard allocation .c == 6000000000
#guard (objectives.map allocation).sum == envelope
-- Technical assistance: EUR 3 624 140 is the most; one more cent is too much.
#guard taCap == 362414000
#guard taWithinCap 362414000
#guard !taWithinCap 362414001

/-! ## Association (Art. 4) -/

def norway : Country := { kind := .eeaEfta, arrangementInForce := true, agreement := none }
def ukraine : Country := { kind := .candidate, arrangementInForce := true, agreement := none }
def goodAgreement : Agreement := ⟨true, true, true, true⟩
def badAgreement : Agreement := ⟨true, true, false, true⟩
def farAway : Country := { kind := .other, arrangementInForce := false, agreement := some goodAgreement }
def farAwayBad : Country := { farAway with agreement := some badAgreement }
def noDeal : Country := { kind := .other, arrangementInForce := false, agreement := none }

#guard associated norway
#guard associated ukraine
#guard associated farAway
#guard !associated farAwayBad
#guard !associated noDeal

/-! ## Implementation (Art. 5, Annex I) -/

#guard managementAllowed .direct
#guard managementAllowed .indirectArt62c
#guard !managementAllowed .shared
#guard FundingForm.namedInArt5 .travelSubsistence
#guard !FundingForm.namedInArt5 .prize
#guard FundingForm.allowed .prize
#guard annex1.contains .customsInformationSystem

/-! ## Third-country access (Art. 6) -/

#guard ThirdCountryAccess.complies ⟨true, true, true, true⟩
#guard !ThirdCountryAccess.complies ⟨true, true, false, true⟩

/-! ## Co-financing (Art. 8) -/

-- EUR 100 000 of eligible costs: EUR 80 000 is the standard maximum.
#guard maxGrant false 10000000 == 8000000
#guard maxGrant true 10000000 == 9000000
#guard withinCeiling false 10000000 8000000
#guard !withinCeiling false 10000000 8000001
-- An 85 % grant: only in an exceptional case defined in the work programme and justified.
def req85 : GrantRequest := ⟨10000000, 8500000, true, true⟩
def req85NotDefined : GrantRequest := { req85 with definedInWorkProgramme := false }
def req85NotJustified : GrantRequest := { req85 with dulyJustified := false }
def req95 : GrantRequest := { req85 with grant := 9500000 }
#guard req85.complies
#guard !req85NotDefined.complies
#guard !req85NotJustified.complies
#guard !req95.complies

/-! ## Eligible actions (Art. 9) -/

#guard Action.eligible ⟨.staffExchange, true, false⟩
#guard !Action.eligible ⟨.training, false, true⟩
#guard !Action.eligible ⟨.other, true, false⟩
#guard Action.eligible ⟨.other, true, true⟩

/-! ## Eligible entities (Art. 10) -/

-- Reference date: a call closing on 15 March 2026.
def callDate : Date := ⟨2026, 3, 15⟩

def customsAuthority : Entity :=
  { kind := .publicAuthority, place := .memberState, canContribute := true,
    established := ⟨1990, 1, 1⟩, meetsFR197 := true, necessaryForAction := false }
def octAuthority : Entity := { customsAuthority with place := .oct }
def octInstitute : Entity := { customsAuthority with kind := .researchInstitute, place := .oct }
def youngNgo : Entity :=
  { customsAuthority with kind := .nonProfit, established := ⟨2025, 6, 1⟩ }
def matureNgo : Entity := { youngNgo with established := ⟨2025, 3, 15⟩ }
def norwegianInstitute : Entity :=
  { customsAuthority with kind := .researchInstitute, place := .thirdCountry norway false }
def thirdAuthority : Entity :=
  { customsAuthority with place := .thirdCountry noDeal true }
def thirdAuthorityNeeded : Entity := { thirdAuthority with necessaryForAction := true }
def thirdUnlisted : Entity :=
  { thirdAuthorityNeeded with place := .thirdCountry noDeal false }
def interpol : Entity :=
  { kind := .internationalOrganisation, place := .thirdCountry noDeal false,
    canContribute := false, established := ⟨1956, 1, 1⟩, meetsFR197 := true,
    necessaryForAction := false }
def consultancy : Entity := { customsAuthority with kind := .other }

#guard customsAuthority.eligible callDate
#guard octAuthority.eligible callDate
#guard !octInstitute.eligible callDate
#guard !youngNgo.eligible callDate
#guard matureNgo.eligible callDate
#guard norwegianInstitute.eligible callDate
#guard !thirdAuthority.eligible callDate
#guard thirdAuthorityNeeded.eligible callDate
#guard !thirdUnlisted.eligible callDate
#guard interpol.eligible callDate
#guard !consultancy.eligible callDate
-- Art. 10(3): the non-associated authority bears its own costs unless the work programme says
-- otherwise; a Norwegian participant does not.
#guard thirdAuthorityNeeded.bearsOwnCosts false
#guard !thirdAuthorityNeeded.bearsOwnCosts true
#guard !norwegianInstitute.bearsOwnCosts false

/-! ## Monitoring and evaluation (Arts. 12 and 13, Annex II) -/

#guard Indicator.objective .imsSatisfaction == .b
#guard Indicator.objective .mutualAssistance == .c
#guard interimDeadline == ⟨2025, 1, 1⟩
#guard interimDeadline ⟨2021, 5, 17⟩ == ⟨2025, 5, 17⟩
#guard finalDeadline == ⟨2031, 12, 31⟩
#guard interimTimely ⟨2024, 12, 20⟩
#guard !interimTimely ⟨2025, 6, 1⟩
#guard finalTimely ⟨2031, 6, 30⟩
#guard !finalTimely ⟨2027, 6, 30⟩
#guard !finalTimely ⟨2032, 1, 1⟩

/-! ## Delegated acts (Art. 14) -/

#guard mayAdoptDelegated ⟨2026, 12, 11⟩
#guard mayAdoptDelegated ⟨2028, 12, 31⟩
#guard !mayAdoptDelegated ⟨2029, 1, 1⟩
#guard !mayAdoptDelegated ⟨2026, 12, 11⟩ (some ⟨2026, 7, 1⟩)
#guard revocationEffect ⟨2026, 6, 30⟩ none == ⟨2026, 7, 1⟩
#guard revocationEffect ⟨2026, 6, 30⟩ (some ⟨2026, 9, 1⟩) == ⟨2026, 9, 1⟩
-- Notified on 2 March 2026, no extension: in force after the two-month period.
#guard !delegatedInForce [] ⟨2026, 3, 2⟩ false false false ⟨2026, 4, 30⟩
#guard delegatedInForce [] ⟨2026, 3, 2⟩ false false false ⟨2026, 6, 1⟩
#guard !delegatedInForce [] ⟨2026, 3, 2⟩ true false false ⟨2026, 6, 1⟩
#guard delegatedInForce [] ⟨2026, 3, 2⟩ false false true ⟨2026, 3, 20⟩
#guard !delegatedInForce [] ⟨2026, 3, 2⟩ false true true ⟨2026, 12, 1⟩

/-! ## Visibility, repeal and transition (Arts. 15 to 18) -/

#guard visibilityRequired false
#guard !visibilityRequired true
#guard deletedParagraphs42a == [1, 2]
#guard mayInitiate .hercule3 ⟨2020, 12, 31⟩
#guard !mayInitiate .hercule3 ⟨2021, 1, 1⟩
#guard mayInitiate .antiFraud ⟨2021, 1, 1⟩
#guard governingRules .hercule3 == .hercule3
-- Application filed on 1 June 2021; costs of March 2021 only if the financing decision says so.
#guard costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ true
#guard !costEligibleInTime ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩ false
#guard !costEligibleInTime ⟨2020, 11, 1⟩ ⟨2021, 6, 1⟩ true
#guard costEligibleInTime ⟨2021, 7, 1⟩ ⟨2021, 6, 1⟩ false

end EuLaw.Programmes.AntiFraud.Tests
