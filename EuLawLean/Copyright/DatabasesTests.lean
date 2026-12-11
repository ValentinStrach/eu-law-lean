import EuLawLean.Copyright.Databases

/-!
# Database Directive 96/9/EC: tests

Realistic scenarios (a job advertisement portal and a specialised search engine, a racing
fixtures list, a printed directory, a connected car data pool, databases made before 1998, third
country makers) run through `EuLaw.Copyright.Databases`. Names are illustrations; evaluative
findings and national options are assumptions of the tests.
-/

namespace EuLaw.Copyright.DatabasesTests

open EuLaw.Time EuLaw.Copyright.Databases

def fullDb : Collection := ⟨true, true, true⟩
def euCompany : Maker := .company true true true true true

/-! ## Art. 1: scope -/

#guard fullDb.isDatabase
-- A single novel is not a collection of independent materials.
#guard !(Collection.mk false true true).isDatabase
#guard !suiGenerisCovers .computerProgram
#guard copyrightCovers .selectionAndArrangement && !copyrightCovers .contents

/-! ## Art. 4: authorship -/

#guard (Author.naturalPersons 3).valid false
#guard !Author.legalPerson.valid false
#guard Author.legalPerson.valid true
#guard (Author.naturalPersons 2).jointOwnership
#guard !(Author.naturalPersons 1).jointOwnership

/-! ## Art. 10: term -/

-- Completed 10 June 2010, never published: protected to 31 December 2025.
def internal2010 : Making := { completion := ⟨2010, 6, 10⟩ }
#guard art10EndYear internal2010 = 2025
#guard (art10Term internal2010).lastDay = some ⟨2025, 12, 31⟩
#guard (art10Term internal2010).publicDomainFrom = some ⟨2026, 1, 1⟩
-- Completed 2010, first published 2012: protected to 31 December 2027 (Art. 10(2)).
def published2012 : Making :=
  { completion := ⟨2010, 6, 10⟩, firstAvailable := some ⟨2012, 3, 1⟩ }
#guard art10EndYear published2012 = 2027
-- Published in 2030, after expiry: no restart.
def published2030 : Making :=
  { completion := ⟨2010, 6, 10⟩, firstAvailable := some ⟨2030, 3, 1⟩ }
#guard art10EndYear published2030 = 2025
-- Published on completion day: Art. 10(1) term.
def publishedSameDay : Making :=
  { completion := ⟨2015, 2, 1⟩, firstAvailable := some ⟨2015, 2, 1⟩ }
#guard art10EndYear publishedSameDay = 2030

/-! ## Art. 14: transition -/

-- Completed 1990: transitional term to 31 December 2013 (Art. 14(5)).
#guard versionEndYear { completion := ⟨1990, 5, 1⟩ } = 2013
-- Completed 1 January 1983: just within the window.
#guard versionEndYear { completion := ⟨1983, 1, 1⟩ } = 2013
-- Completed 1980: no sui generis right (Art. 14(3)).
#guard versionEndYear { completion := ⟨1980, 5, 1⟩ } = 0
-- Completed 1998: ordinary Art. 10 term.
#guard versionEndYear { completion := ⟨1998, 7, 1⟩ } = 2013
#guard art14_2_keepsNationalTerm true false
#guard !art14_2_keepsNationalTerm true true

/-! ## Art. 11: beneficiaries -/

-- A US national with habitual residence in Germany.
#guard (Maker.person false true).beneficiary
-- A US national living in the US.
#guard !(Maker.person false false).beneficiary
-- A company formed under Irish law with only its registered office in the Union, no genuine
-- ongoing link: excluded; with the link: covered.
#guard !(Maker.company true true false false false).beneficiary
#guard (Maker.company true true false false true).beneficiary
-- A Delaware company with its principal place of business in Paris: not formed under Member
-- State law.
#guard !(Maker.company false false false true false).beneficiary

/-! ## Arts. 7 and 10(3): a job advertisement portal and a search engine -/

-- Portal launched 2015, substantially reworked in 2022 (Art. 10(3)).
def portal : Database :=
  { collection := fullDb, investmentObtaining := true, investmentVerification := true,
    maker := euCompany,
    making := { completion := ⟨2015, 1, 15⟩, firstAvailable := some ⟨2015, 1, 15⟩ },
    changes := [{ completion := ⟨2022, 9, 1⟩, firstAvailable := some ⟨2022, 9, 1⟩ }],
    madeAvailableToPublic := true }

#guard portal.endYear = 2037
#guard suiGenerisProtected portal ⟨2026, 12, 11⟩
#guard suiGenerisProtected portal ⟨2035, 6, 1⟩
-- Without the rework the term would have ended with 2030.
#guard !suiGenerisProtected { portal with changes := [] } ⟨2035, 6, 1⟩

-- A specialised search engine copies and indexes a substantial part.
def indexing : Taking :=
  { act := .reutilisation, date := ⟨2026, 12, 11⟩, quantitativelySubstantial := true }
#guard suiGenerisInfringes {} portal indexing
-- No adverse effect on the investment: not prohibited (CV-Online).
#guard !suiGenerisInfringes {} portal { indexing with adverselyAffectsInvestment := false }
-- Licensed by the maker.
#guard !suiGenerisInfringes {} portal { indexing with authorised := true }
-- One visitor copies a few advertisements once.
def visitor : Taking := { act := .extraction, date := ⟨2026, 12, 11⟩, lawfulUser := true }
#guard !suiGenerisInfringes {} portal visitor
#guard !lawfulUserBreach portal visitor
-- A bot copies a few advertisements every hour, rebuilding the portal (Art. 7(5)).
def bot : Taking :=
  { act := .extraction, date := ⟨2026, 12, 11⟩, repeatedAndSystematic := true,
    reconstitutesSubstantialPart := true, conflictsOrPrejudices := true }
#guard suiGenerisInfringes {} portal bot
-- Public lending of a CD-ROM copy.
#guard !suiGenerisInfringes {} portal { indexing with act := .publicLending }

/-! ## BHB: investment in creating the data -/

def fixtures : Database :=
  { collection := fullDb, investmentCreation := true, maker := euCompany,
    making := { completion := ⟨2025, 1, 10⟩ }, madeAvailableToPublic := true }
#guard !suiGenerisProtected fixtures ⟨2025, 6, 1⟩
#guard !suiGenerisInfringes {} fixtures { indexing with date := ⟨2025, 6, 1⟩ }

/-! ## Art. 9: exceptions -/

-- A printed trade directory (2018); Member State has taken up Art. 9(a) and 9(b).
def directory : Database :=
  { collection := fullDb, investmentObtaining := true, maker := euCompany,
    making := { completion := ⟨2018, 3, 1⟩, firstAvailable := some ⟨2018, 4, 1⟩ },
    madeAvailableToPublic := true, electronic := false }
def law : NationalLaw := { art9 := [.privateNonElectronic, .teachingOrResearch] }

def privateCopy : Taking :=
  { act := .extraction, date := ⟨2026, 5, 1⟩, quantitativelySubstantial := true,
    lawfulUser := true, purpose := some .privateNonElectronic }
#guard !suiGenerisInfringes law directory privateCopy
-- The option not taken up: infringes.
#guard suiGenerisInfringes {} directory privateCopy
-- An electronic database is outside Art. 9(a).
#guard suiGenerisInfringes law { directory with electronic := true } privateCopy
-- Teaching: extraction with source and non-commercial is free; re-utilisation is not.
def teaching : Taking :=
  { act := .extraction, date := ⟨2026, 5, 1⟩, quantitativelySubstantial := true,
    lawfulUser := true, purpose := some .teachingOrResearch, sourceIndicated := true,
    nonCommercial := true }
#guard !suiGenerisInfringes law directory teaching
#guard suiGenerisInfringes law directory { teaching with act := .reutilisation }
#guard suiGenerisInfringes law directory { teaching with sourceIndicated := false }
-- Not a lawful user: Art. 9 unavailable.
#guard suiGenerisInfringes law directory { teaching with lawfulUser := false }

/-! ## Data Act Art. 43: connected car data -/

def carData : Database :=
  { portal with connectedProductData := true, changes := [] }
#guard suiGenerisInfringes {} carData { indexing with date := ⟨2025, 9, 11⟩ }
#guard !suiGenerisInfringes {} carData { indexing with date := ⟨2025, 9, 12⟩ }
#guard !suiGenerisProtected carData ⟨2026, 12, 11⟩

/-! ## Art. 11: a third-country maker -/

def usDb : Database := { portal with maker := .person false false }
#guard !suiGenerisInfringes {} usDb indexing
#guard suiGenerisInfringes {} { usDb with thirdCountryAgreement := true } indexing

/-! ## Arts. 3, 5, 6: copyright -/

-- An anthology of poems with an original selection.
def anthology : Database :=
  { collection := fullDb, original := true, maker := .person true true,
    making := { completion := ⟨2020, 1, 1⟩ }, electronic := false }
#guard copyrightEligible anthology
-- A full telephone directory: effort but no originality.
#guard !copyrightEligible { anthology with original := false, skillAndLabour := true }

def reprint : CopyrightUse := { act := .reproduction }
#guard copyrightInfringes {} anthology reprint
-- Copying single poems (contents) is not a database copyright matter (Art. 3(2)).
#guard !copyrightInfringes {} anthology { reprint with element := .contents }
-- Lawful user, necessary for normal use (Art. 6(1)).
def lawfulUse : CopyrightUse := { reprint with lawfulUser := true, necessaryForNormalUse := true }
#guard !copyrightInfringes {} anthology lawfulUse
-- Private reproduction of a non-electronic database where the option is taken up.
def privateRepro : CopyrightUse := { reprint with exception := some .privateNonElectronic }
#guard !copyrightInfringes { art6 := [.privateNonElectronic] } anthology privateRepro
#guard copyrightInfringes {} anthology privateRepro
-- But not if it conflicts with normal exploitation (Art. 6(3)).
def abusiveRepro : CopyrightUse := { privateRepro with respectsArt6_3 := false }
#guard copyrightInfringes { art6 := [.privateNonElectronic] } anthology abusiveRepro
-- Resale of a copy first sold in the Union: exhausted (Art. 5(c)).
#guard !copyrightInfringes {} anthology { act := .distribution, resaleOfExhaustedCopy := true }
#guard copyrightInfringes {} anthology { act := .distribution }

/-! ## Art. 15 -/

#guard Clause.excludesArt6_1.void
#guard Clause.excludesArt8_1.void
#guard !Clause.other.void

end EuLaw.Copyright.DatabasesTests
