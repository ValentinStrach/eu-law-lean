import EuLawLean.Citizenship.IdentityCards

/-!
# Regulation (EU) 2025/1208 (security of identity cards and residence documents): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 12, 13, 16), scope (Art. 2),
format and fingerprints (Art. 3), validity (Art. 4), phase-out of identity cards (Art. 5),
residence documents (Art. 6), residence cards (Arts. 7, 8), biometrics (Arts. 10, 11),
contact points and printing bodies (Arts. 9, 14).
-/

namespace EuLaw.Citizenship.IdentityCards.Tests

open EuLaw.Time EuLaw.Citizenship.IdentityCards
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 12, 13 and 16) -/

#guard entryIntoForce == ⟨2025, 7, 10⟩ && application == entryIntoForce
#guard monitoringProgrammeDue == ⟨2026, 7, 11⟩ && evaluationDue == ⟨2031, 7, 11⟩

/-! ## Scope (Art. 2) -/

-- An emergency identity document valid three months is outside; one valid seven months and an
-- ordinary card valid three months are inside.
#guard !inScope true 6 && !inScope true 3
#guard inScope true 7 && inScope false 3
#guard DocumentKind.identityCard.chapter == 2 && DocumentKind.registrationCertificate.chapter == 3
#guard DocumentKind.permanentResidenceCard.forThirdCountryFamilyMember
#guard !DocumentKind.permanentResidenceDocument.forThirdCountryFamilyMember
#guard DocumentKind.permanentResidenceDocument.directiveArticle == 19

/-! ## Format and fingerprints (Art. 3) -/

-- A five-year-old never gives fingerprints; an eight-year-old only where the Member State does
-- not use the option for children under 12; a fifteen-year-old always, save impossibility.
#guard !fingerprintsRequired 5 false false
#guard fingerprintsRequired 8 false false && !fingerprintsRequired 8 true false
#guard fingerprintsRequired 15 true false && !fingerprintsRequired 15 true true

-- A card of the current design with chip, facial image and two fingerprints.
def modernCard : CardFeatures :=
  { id1Format := true, mrz := true, icao9303 := true, annexPoints := true, title := true,
    countryCodeFlag := true, storageMedium := true, facialImage := true, fingerprints := 2 }

#guard modernCard.meetsArt3 true
-- The same card for a four-year-old, without fingerprints.
#guard ({ modernCard with fingerprints := 0 } : CardFeatures).meetsArt3 false
-- An adult's card without fingerprints does not comply.
#guard !({ modernCard with fingerprints := 0 } : CardFeatures).meetsArt3 true
-- An e-government certificate mixed with the biometric data.
#guard !({ modernCard with eServicesData := true, eServicesSeparated := false } :
  CardFeatures).meetsArt3 true
#guard ({ modernCard with eServicesData := true } : CardFeatures).meetsArt3 true
-- A card in ID-1 format without the flag and country code.
#guard !({ modernCard with countryCodeFlag := false } : CardFeatures).meetsArt3 true

/-! ## Validity (Art. 4) -/

-- A 30-year-old: 10 years lawful, 11 years and 4 years not.
#guard ({ age := 30, months := 120 } : Issue).validityLawful
#guard !({ age := 30, months := 132 } : Issue).validityLawful
#guard !({ age := 30, months := 48 } : Issue).validityLawful
-- A 16-year-old may get a three-year card, a 72-year-old a 15-year card but not a three-year
-- one.
#guard ({ age := 16, months := 36 } : Issue).validityLawful
#guard ({ age := 72, months := 180 } : Issue).validityLawful
#guard !({ age := 72, months := 36 } : Issue).validityLawful
-- Special and limited circumstances: two years.
#guard ({ age := 40, special := true, months := 24 } : Issue).validityLawful
-- Bandaged hands after an accident: 12 months at most.
#guard ({ age := 45, temporarilyNoFingerprints := true, months := 12 } : Issue).validityLawful
#guard !({ age := 45, temporarilyNoFingerprints := true, months := 13 } : Issue).validityLawful
-- Expiry dates, including a card issued on 29 February 2024.
#guard ({ age := 30, months := 120 } : Issue).expiry ⟨2025, 9, 15⟩ == ⟨2035, 9, 15⟩
#guard ({ age := 30, months := 60 } : Issue).expiry ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩

/-! ## Phase-out of identity cards (Art. 5) -/

-- A paper card without MRZ, expiring on 1 December 2026: last valid day 2 August 2026.
def paperCard : ExistingCard :=
  { meetsArt3 := false, icaoPart2 := false, mrz := .absent, holderBirth := ⟨1985, 4, 12⟩,
    expiry := some ⟨2026, 12, 1⟩ }

#guard paperCard.cutoff == .ceasesOn phaseOut2026
#guard paperCard.validOn ⟨2026, 8, 2⟩ && !paperCard.validOn ⟨2026, 8, 3⟩

-- A card meeting ICAO part 2 with an ICAO MRZ but no chip, expiring on 10 May 2033.
def noChipCard : ExistingCard :=
  { meetsArt3 := false, icaoPart2 := true, mrz := .icao, holderBirth := ⟨1980, 1, 20⟩,
    expiry := some ⟨2033, 5, 10⟩ }

#guard noChipCard.validOn ⟨2031, 8, 2⟩ && !noChipCard.validOn ⟨2031, 8, 3⟩
-- A national MRZ whose reading rules were notified counts as functional.
#guard ({ noChipCard with mrz := .notified } : ExistingCard).cutoff == .ceasesOn phaseOut2031
#guard ({ noChipCard with mrz := .otherUnnotified } : ExistingCard).cutoff ==
  .ceasesOn phaseOut2026
-- The holder turned 70 on 2 August 2021: the card runs to its expiry.
def seventyCard : ExistingCard := { noChipCard with holderBirth := ⟨1951, 8, 2⟩ }
#guard seventyCard.validOn ⟨2033, 5, 10⟩ && !seventyCard.validOn ⟨2033, 5, 11⟩
-- One day younger: the 2031 deadline applies.
def sixtyNineCard : ExistingCard := { noChipCard with holderBirth := ⟨1951, 8, 3⟩ }
#guard !sixtyNineCard.validOn ⟨2031, 8, 3⟩
-- An older person's card without expiry date stays valid in 2040.
#guard ({ noChipCard with holderBirth := ⟨1940, 3, 1⟩, expiry := none } :
  ExistingCard).validOn ⟨2040, 1, 1⟩
-- But not if it has no functional MRZ.
#guard !({ noChipCard with holderBirth := ⟨1940, 3, 1⟩, expiry := none, mrz := .absent } :
  ExistingCard).validOn ⟨2026, 8, 3⟩
-- A compliant card runs to its expiry.
#guard ({ noChipCard with meetsArt3 := true } : ExistingCard).validOn ⟨2033, 5, 10⟩

/-! ## Residence documents of Union citizens (Art. 6) -/

def registrationCertificate : ResidenceDocument :=
  { title := true, directiveReference := true, number := true, name := true,
    dateOfBirth := true, directiveInformation := true, issuingAuthority := true,
    countryCodeFlag := true }

#guard registrationCertificate.complete
#guard !({ registrationCertificate with directiveReference := false } :
  ResidenceDocument).complete
-- Fingerprints only where the host Member State takes them, with the exemptions of Art. 3(7).
#guard !residenceFingerprintsRequired false 40 false false
#guard residenceFingerprintsRequired true 40 false false
#guard !residenceFingerprintsRequired true 4 false false

/-! ## Residence cards of family members (Arts. 7 and 8) -/

#guard meetsArt7 .residenceCard true "Residence card" "Family Member EU Art 10 DIR 2004/38/EC"
#guard meetsArt7 .permanentResidenceCard true "Permanent residence card"
  "Family Member EU Art 20 DIR 2004/38/EC"
-- A permanent residence card with the Art. 10 code.
#guard !meetsArt7 .permanentResidenceCard true "Permanent residence card"
  "Family Member EU Art 10 DIR 2004/38/EC"
-- A national-format card.
#guard !meetsArt7 .residenceCard false "Residence card" "Family Member EU Art 10 DIR 2004/38/EC"

-- A card issued on 1 March 2022 for five years under Art. 11(1) of Directive 2004/38/EC.
#guard directiveExpiry ⟨2022, 3, 1⟩ none == some ⟨2027, 3, 1⟩

def oldResidenceCard : ExistingResidenceCard :=
  { meetsArt7 := false, icaoPart2 := true, icaoMrz := true, annexCG := false,
    expiry := directiveExpiry ⟨2022, 3, 1⟩ none }

-- Not meeting points (c) and (g): it ceases on 3 August 2026.
#guard oldResidenceCard.validOn ⟨2026, 8, 2⟩ && !oldResidenceCard.validOn ⟨2026, 8, 3⟩
-- Meeting them: it runs to its expiry on 1 March 2027, before 3 August 2031.
#guard ({ oldResidenceCard with annexCG := true } : ExistingResidenceCard).validOn
  ⟨2027, 3, 1⟩
#guard !({ oldResidenceCard with annexCG := true } : ExistingResidenceCard).validOn
  ⟨2027, 3, 2⟩
-- Without an ICAO MRZ the card is invalid, even on entry into force.
#guard !({ oldResidenceCard with icaoMrz := false } : ExistingResidenceCard).validOn
  entryIntoForce

/-! ## Collection, storage and access (Arts. 10 and 11) -/

-- A photographer designated by the authority may take the facial image, not fingerprints,
-- except at a consulate.
#guard collectionLawful .facialImage .designatedStaff false true
#guard !collectionLawful .fingerprints .designatedStaff false true
#guard collectionLawful .fingerprints .designatedStaff true true
-- An online application with no appearance in person.
#guard !collectionLawful .facialImage .authorityStaff false false

-- A card issued on 1 October 2025: storage until 30 December 2025.
#guard storageLimit ⟨2025, 10, 1⟩ == ⟨2025, 12, 30⟩
#guard storageLawful ⟨2025, 10, 1⟩ ⟨2025, 12, 30⟩ false
#guard !storageLawful ⟨2025, 10, 1⟩ ⟨2025, 12, 31⟩ false
#guard storageLawful ⟨2025, 10, 1⟩ ⟨2026, 6, 1⟩ true

-- A border guard checks authenticity and reads the fingerprints at a border check.
def borderCheck : Access :=
  { accessor := .nationalAuthority, purpose := .authenticity, authorisedStaff := true,
    dataProtection := true, productionRequiredByLaw := true }

#guard borderCheck.fingerprintsLawful && borderCheck.facialLawful

-- A bank verifying a customer's identity under anti-money-laundering law.
def bankCheck : Access :=
  { accessor := .privateEntity, purpose := .identity, authorisedStaff := true,
    dataProtection := true, productionRequiredByLaw := true, consent := true }

#guard bankCheck.facialLawful && !bankCheck.fingerprintsLawful
#guard !({ bankCheck with consent := false } : Access).facialLawful
#guard ({ bankCheck with consent := false, necessaryWithoutConsent := true } :
  Access).facialLawful
-- Marketing is not a permitted purpose.
#guard !({ bankCheck with purpose := .other } : Access).facialLawful
-- Fingerprints are never retained.
#guard !retentionAllowed .fingerprints true && retentionAllowed .facialImage true

/-! ## Contact points and printing bodies (Arts. 9 and 14) -/

#guard ({ authorities := 1, contactPoint := none } : ContactDesignation).compliant
#guard !({ authorities := 3, contactPoint := none } : ContactDesignation).compliant
#guard ({ authorities := 3, contactPoint := some 1 } : ContactDesignation).compliant
#guard !({ authorities := 0, contactPoint := none } : ContactDesignation).compliant

-- One national printer for both kinds in one Member State; a body shared by two others for
-- identity cards, each with its own residence card printer.
def printers : List PrintingBody :=
  [ { name := "National printer A", idCards := [.germany], residenceCards := [.germany] },
    { name := "Shared printer B", idCards := [.belgium, .luxembourg], residenceCards := [] },
    { name := "Printer C", idCards := [], residenceCards := [.belgium] },
    { name := "Printer D", idCards := [], residenceCards := [.luxembourg] } ]

#guard printingDesignated printers .germany && printingDesignated printers .belgium
#guard printingDesignated printers .luxembourg && !printingDesignated printers .france
-- Two identity card printers for Germany.
#guard !printingDesignated
  (printers ++ [{ name := "Printer E", idCards := [.germany], residenceCards := [] }]) .germany

end EuLaw.Citizenship.IdentityCards.Tests
