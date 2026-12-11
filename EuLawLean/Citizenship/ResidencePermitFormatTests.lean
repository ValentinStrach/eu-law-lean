import EuLawLean.Citizenship.ResidencePermitFormat

/-!
# Tests for Regulation (EC) No 1030/2002 (uniform format for residence permits)

Realistic cases for Arts. 1, 4, 4a, 4b, 5, 9 and the Annex as replaced by Regulation
2017/1954.
-/

namespace EuLaw.Citizenship.ResidencePermitFormatTests

open EuLaw.Time EuLaw.Citizenship.ResidencePermitFormat
open EuLaw.Citizenship.FamilyMembers (Person)

-- Art. 10 and the amending acts: entry into force
#guard inForce == ⟨2002, 6, 15⟩
#guard reg380InForce == ⟨2008, 5, 19⟩
#guard reg2017InForce == ⟨2017, 11, 21⟩

-- Art. 1(2)(a): fixtures
def workPermit : Authorisation :=
  { kind := .ordinary, validFrom := ⟨2026, 3, 1⟩, validUntil := some ⟨2028, 2, 29⟩ }
def asylumPending : Authorisation :=
  { kind := .pendingAsylum, validFrom := ⟨2026, 3, 1⟩, validUntil := some ⟨2026, 9, 1⟩ }
def schengenVisa : Authorisation :=
  { kind := .visa, validFrom := ⟨2026, 3, 1⟩, validUntil := some ⟨2026, 3, 31⟩ }
def extensionMonth : Authorisation :=
  { kind := .exceptionalExtension, validFrom := ⟨2026, 3, 1⟩,
    validUntil := some ⟨2026, 3, 31⟩ }
def extensionTwoMonths : Authorisation :=
  { kind := .exceptionalExtension, validFrom := ⟨2026, 3, 1⟩,
    validUntil := some ⟨2026, 4, 30⟩ }
def irishSixMonths : Authorisation :=
  { kind := .ordinary, validFrom := ⟨2026, 1, 1⟩, validUntil := some ⟨2026, 6, 30⟩,
    issuerAppliesArt21CISA := false }
def irishSixMonthsOneDay : Authorisation :=
  { irishSixMonths with validUntil := some ⟨2026, 7, 1⟩ }
def schengenSixMonths : Authorisation := { irishSixMonths with issuerAppliesArt21CISA := true }
def unlimitedPermit : Authorisation :=
  { kind := .ordinary, validFrom := ⟨2020, 1, 1⟩, issuerAppliesArt21CISA := false }

-- Art. 1(2)(a): an ordinary two-year permit is a residence permit
#guard isResidencePermit workPermit
-- Art. 1(2)(a)(ii): a permit pending the asylum examination is not (ANAFE, C-606/10)
#guard !isResidencePermit asylumPending
-- Art. 1(2)(a)(i): a visa is not
#guard !isResidencePermit schengenVisa
-- Art. 1(2)(a)(iia): one month exactly is excluded, two months is not
#guard !isResidencePermit extensionMonth
#guard isResidencePermit extensionTwoMonths
-- Art. 1(2)(a)(iii): six months by a State not applying Art. 21 CISA is excluded
#guard !isResidencePermit irishSixMonths
-- one day more than six months is a residence permit
#guard isResidencePermit irishSixMonthsOneDay
-- the same six months by a Schengen State is a residence permit
#guard isResidencePermit schengenSixMonths
-- an unlimited authorisation is never a short stay
#guard isResidencePermit unlimitedPermit
-- C-540/22: valid only on the issuing State's territory
#guard authorisesStayIn "NL" "NL" && !authorisesStayIn "NL" "BE"

-- Art. 1(2)(b) and Art. 5: holders
def indianWorker : Holder := {}
def frenchCitizen : Holder := { unionCitizen := true }
def norwegian : Holder := { eeaEftaNational := true }
def spouseOfMobileGerman : Holder :=
  { relativeOfMobileUnionCitizen := some { relation := .spouse } }
def cousinOfMobileGerman : Holder :=
  { relativeOfMobileUnionCitizen := some { relation := .otherRelative, dependent := true } }
def spouseOfStaticDutch : Holder :=
  { relativeOfStaticUnionCitizen := some { relation := .spouse } }
def japaneseVisitor : Holder := { visaExempt := true }
def twoMonthStay : Authorisation :=
  { kind := .ordinary, validFrom := ⟨2026, 5, 1⟩, validUntil := some ⟨2026, 6, 30⟩ }
def threeMonthStay : Authorisation :=
  { kind := .ordinary, validFrom := ⟨2026, 5, 1⟩, validUntil := some ⟨2026, 7, 31⟩ }

#guard uniformFormatRequired indianWorker workPermit
#guard !uniformFormatRequired frenchCitizen workPermit
#guard !uniformFormatRequired norwegian workPermit
-- Art. 5, first indent: the spouse of a Union citizen exercising free movement is excluded
#guard !uniformFormatRequired spouseOfMobileGerman workPermit
-- an Art. 3(2) beneficiary is not excluded (field 10 lets the State mention it)
#guard uniformFormatRequired cousinOfMobileGerman workPermit
-- a spouse of a static Union citizen gets a uniform-format permit
#guard uniformFormatRequired spouseOfStaticDutch workPermit
-- Art. 5, third indent: visa-exempt, two months: excluded; exactly three months: in scope
#guard !uniformFormatRequired japaneseVisitor twoMonthStay
#guard uniformFormatRequired japaneseVisitor threeMonthStay
-- the visa-exemption alone does not exclude a long stay
#guard uniformFormatRequired japaneseVisitor workPermit

-- Annex field 10
#guard field10Ok spouseOfStaticDutch [.familyMember]
#guard !field10Ok spouseOfStaticDutch []
#guard field10Ok cousinOfMobileGerman [.art3_2Beneficiary]
#guard field10Ok cousinOfMobileGerman []
#guard !field10Ok indianWorker [.art3_2Beneficiary]

-- Annex: a compliant 2017 card
def goodCard : Card :=
  { format := .id1, fields := mandatoryFields, titleOtherLanguages := 1 }
def card2Langs : Card := { goodCard with titleOtherLanguages := 2 }
def card3Langs : Card := { goodCard with titleOtherLanguages := 3 }
def cardId2 : Card := { goodCard with format := .id2 }
def cardUnlimited : Card := { goodCard with expiryAsDate := false }
def cardFrontChip : Card := { goodCard with contactChip := some .front }
def cardBackChip : Card := { goodCard with contactChip := some .reverse }
def cardNoCAN : Card := { goodCard with fields := mandatoryFields.erase .cardAccessNumber }
def cardWindow : Card := { goodCard with fields := mandatoryFields ++ [.transparentWindow] }
def cardBelgian : Card := { goodCard with headingOwnLanguages := 3 }
def cardBelgianPlusEnglish : Card :=
  { goodCard with headingOwnLanguages := 3, headingExtraLanguages := 1 }
def cardGermanPlusEnglish : Card := { goodCard with headingExtraLanguages := 1 }
def cardNationalFeature : Card := { goodCard with nationalFeatures := ["microtext-X"] }

#guard annex2017Compliant [] goodCard
#guard annex2017Compliant [] card2Langs
#guard !annex2017Compliant [] card3Langs
#guard !annex2017Compliant [] cardId2
#guard annexFormat .v2008 .id2
#guard !annex2017Compliant [] cardUnlimited
#guard !annex2017Compliant [] cardFrontChip
#guard annex2017Compliant [] cardBackChip
#guard !annex2017Compliant [] cardNoCAN
#guard annex2017Compliant [] cardWindow
#guard annex2017Compliant [] cardBelgian
#guard !annex2017Compliant [] cardBelgianPlusEnglish
#guard annex2017Compliant [] cardGermanPlusEnglish
#guard !annex2017Compliant [] cardNationalFeature
#guard annex2017Compliant ["microtext-X"] cardNationalFeature

-- Art. 4b: age and fingerprints
#guard ageOn ⟨2020, 6, 15⟩ ⟨2026, 6, 14⟩ == 5
#guard ageOn ⟨2020, 6, 15⟩ ⟨2026, 6, 15⟩ == 6
-- born on 29 February: six on 1 March in a common year
#guard ageOn ⟨2020, 2, 29⟩ ⟨2026, 2, 28⟩ == 5
#guard ageOn ⟨2020, 2, 29⟩ ⟨2026, 3, 1⟩ == 6
#guard !fingerprintsCompulsory (Capture.ofDates ⟨2020, 6, 15⟩ ⟨2026, 6, 14⟩)
#guard fingerprintsCompulsory (Capture.ofDates ⟨2020, 6, 15⟩ ⟨2026, 6, 15⟩)
#guard requiredFingerprints ⟨5, false⟩ == 0
#guard requiredFingerprints ⟨40, false⟩ == 2
#guard requiredFingerprints ⟨40, true⟩ == 0

-- Arts. 4 and 4a: chip
def adultChip : Chip := { facialImage := true, fingerprints := 2 }
def childChip : Chip := { facialImage := true, fingerprints := 0 }
def noPhotoChip : Chip := { facialImage := false, fingerprints := 2 }
def mixedChip : Chip := { adultChip with nationalDataSeparated := false }
#guard chipCompliant ⟨40, false⟩ adultChip
#guard !chipCompliant ⟨40, false⟩ childChip
#guard chipCompliant ⟨4, false⟩ childChip
#guard chipCompliant ⟨4, false⟩ adultChip
#guard chipCompliant ⟨40, true⟩ childChip
#guard !chipCompliant ⟨40, true⟩ adultChip
#guard !chipCompliant ⟨40, false⟩ noPhotoChip
#guard !chipCompliant ⟨40, false⟩ mixedChip
#guard biometricUseAllowed .authenticity false false
#guard biometricUseAllowed .identity true true
#guard !biometricUseAllowed .identity false true
#guard !biometricUseAllowed .other true true
#guard mrDataAllowed true .eServices && !mrDataAllowed false .eServices
#guard !mrDataAllowed true .other

-- Art. 3
#guard specsAccessible true .designatedPrintingBody
#guard specsAccessible false .other
#guard designationOk [("AT", "OeSD"), ("LU", "OeSD")] "LU"
#guard !designationOk [("AT", "OeSD"), ("AT", "Other")] "AT"

-- Art. 9 (adoption dates are illustrative inputs)
def specs : SpecDates :=
  { securityFeatures := ⟨2009, 6, 1⟩, facialImage := ⟨2009, 6, 1⟩,
    fingerprints := ⟨2009, 6, 1⟩ }
#guard uniformFormatDeadline specs == (⟨2010, 6, 1⟩ : Date).toDays
#guard facialStorageDeadline specs == (⟨2011, 6, 1⟩ : Date).toDays
#guard fingerprintStorageDeadline specs == (⟨2012, 6, 1⟩ : Date).toDays
#guard stickerAllowed specs ⟨2011, 6, 1⟩
#guard !stickerAllowed specs ⟨2011, 6, 2⟩
#guard councilPeriodLastDay ⟨2026, 1, 31⟩ == (⟨2026, 3, 31⟩ : Date).toDays

-- Regulation 2017/1954, Arts. 2 and 3 (adoption date of the specifications: an input)
def specs2017 : Date := ⟨2018, 11, 30⟩
#guard newDesignDeadline specs2017 == ⟨2020, 2, 29⟩
#guard oldDesignLastIssue specs2017 == ⟨2020, 8, 29⟩
#guard designAllowed specs2017 ⟨2020, 8, 29⟩ .v2008
#guard !designAllowed specs2017 ⟨2020, 8, 30⟩ .v2008
#guard designAllowed specs2017 ⟨2019, 1, 15⟩ .v2017
#guard !designAllowed specs2017 ⟨2018, 11, 29⟩ .v2017
#guard designAllowed specs2017 ⟨2018, 11, 29⟩ .v2008

end EuLaw.Citizenship.ResidencePermitFormatTests
