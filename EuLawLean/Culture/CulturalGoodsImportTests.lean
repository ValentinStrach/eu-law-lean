import EuLawLean.Culture.CulturalGoodsImport

/-!
# Regulation (EU) 2019/880: tests

Worked cases for `CulturalGoodsImport.lean`. Holidays are empty unless stated; weekdays were
checked against the calendar (6 July 2026 is a Monday). The cases are invented: an amphora from
an excavation, an eighteenth-century painting, coins, stamps and a sculpture shown at an art fair.
The operational date of the electronic system is a hypothetical parameter in these tests.
-/

namespace EuLaw.Culture.CulturalGoodsImportTests

open EuLaw.Time EuLaw.Culture.CulturalGoodsImport EuLaw.Customs.Nomenclature

/-! ## Dates (Arts. 8, 9, 11, 14, 15 and 16) -/

-- Art. 15: published 7 June 2019, in force on 27 June 2019.
#guard entryIntoForce == ⟨2019, 6, 27⟩
-- Art. 16(2): prohibition from 28 December 2020, import rules at the latest from 28 June 2025.
#guard prohibitionFrom == ⟨2020, 12, 28⟩
#guard importRulesFrom none == ⟨2025, 6, 28⟩
-- A (hypothetical) earlier operational date brings them forward; a later one does not.
#guard importRulesFrom (some ⟨2025, 3, 1⟩) == ⟨2025, 3, 1⟩
#guard importRulesFrom (some ⟨2026, 1, 1⟩) == ⟨2025, 6, 28⟩
#guard importRulesApply none ⟨2025, 6, 27⟩ == false
#guard importRulesApply none ⟨2025, 6, 28⟩ == true
-- Art. 8(2) and Art. 11.
#guard implementingActsDue == ⟨2021, 6, 28⟩
#guard penaltiesArt3_1Due == prohibitionFrom
#guard penaltiesOtherDue == latestImportRulesDate
-- Art. 9: four years after a (hypothetical) first implementing act in force on 1 July 2021.
#guard systemDeadline ⟨2021, 7, 1⟩ == ⟨2025, 7, 1⟩
-- Art. 10(4): data obtained on 1 July 2025 are erased on 1 July 2045.
#guard erasureDate ⟨2025, 7, 1⟩ == ⟨2045, 7, 1⟩
#guard erasureDate ⟨2028, 2, 29⟩ == ⟨2048, 2, 29⟩
-- Art. 14(2): reports from 28 June 2028, then every five years.
#guard implementationReportDue none 0 == ⟨2028, 6, 28⟩
#guard implementationReportDue none 1 == ⟨2033, 6, 28⟩
-- Art. 14(3): yearly progress reports while the system is not established.
#guard progressReportDue 0 == ⟨2020, 6, 28⟩
#guard progressReportRequired (some ⟨2025, 6, 28⟩) 4 == true
#guard progressReportRequired (some ⟨2025, 6, 28⟩) 5 == false
#guard progressReportRequired none 7 == true
-- Art. 14(1): questionnaire received Thursday 15 January 2026, answer by Wednesday 15 July.
#guard questionnaireDeadline [] ⟨2026, 1, 15⟩ == (⟨2026, 7, 15⟩ : Date).toDays

/-! ## Items -/

def amphora : Item := { categories := [.archaeological], ageYears := 2000, customsValue := 500000 }
def painting : Item := { categories := [.pictures], ageYears := 250, customsValue := 2000000 }
def cheapPainting : Item := { painting with customsValue := 1799999 }
def edgePainting : Item := { painting with customsValue := 1800000 }
def youngPainting : Item := { painting with ageYears := 200 }
def find250 : Item := { categories := [.archaeological], ageYears := 250, customsValue := 0 }
def find251 : Item := { find250 with ageYears := 251 }
def stamps : Item := { categories := [.stamps], ageYears := 300, customsValue := 5000000 }
def youngCoins : Item := { categories := [.antiquities], ageYears := 90, customsValue := 10000 }
def unionFind : Item := { amphora with createdOrDiscoveredInUnion := true }
def mixed : Item :=
  { categories := [.pictures, .dismembered], ageYears := 300, customsValue := 2500000 }

-- Annex Parts B and C.
#guard amphora.partB && !amphora.partC
#guard painting.partC && !painting.partB
#guard !cheapPainting.partC
#guard edgePainting.partC
#guard !youngPainting.partC
#guard !find250.partB && find251.partB
#guard stamps.partA && !stamps.partB && !stamps.partC
-- Annex Part A (e): antiquities only from more than 100 years.
#guard !youngCoins.partA
#guard ({ youngCoins with ageYears := 101 } : Item).partA
-- Art. 1(2).
#guard !unionFind.partA && !unionFind.partB
-- CN headings (ex 9701, ex 9706).
#guard Category.pictures.headingFits (cn 9701 21 0)
#guard Category.archaeological.headingFits (cn 9706 10 0)
#guard !Category.pictures.headingFits (cn 9706 10 0)
#guard Category.stamps.headings.isEmpty
#guard supplementaryUnit == "p/st"

/-! ## The document required (Arts. 3 to 5) -/

def day : Date := ⟨2026, 3, 2⟩
def released (i : Item) : Entry := { item := i, procedure := .freeCirculation, date := day }

#guard requirement none (released amphora) == .importLicence
#guard requirement none (released painting) == .importerStatement
#guard requirement none (released cheapPainting) == .noDocument
#guard requirement none (released edgePainting) == .importerStatement
#guard requirement none (released stamps) == .noDocument
#guard requirement none (released unionFind) == .noDocument
-- Several categories: the strictest document (Part B (d) wins over Part C (g)(i)).
#guard requirement none (released mixed) == .importLicence
-- Customs warehousing and free zones are imports too (Art. 2(3)(b)(i)).
#guard requirement none { released amphora with procedure := .freeZone } == .importLicence
-- Transit: not an import, no document.
#guard requirement none { released amphora with procedure := .transit } == .noDocument
-- Art. 3(4)(a) and (b).
#guard requirement none { released amphora with returnedGoods := true } == .noDocument
#guard requirement none { released amphora with safekeeping := true } == .noDocument
-- Art. 3(4)(c): temporary admission for an exhibition.
def exhibited : Entry :=
  { released amphora with procedure := .temporaryAdmission, purpose := .exhibition }
#guard requirement none exhibited == .noDocument
-- Art. 3(5): the same amphora at a commercial art fair: a statement; once sold and released for
-- free circulation, a licence.
def atFair : Entry := { exhibited with purpose := .commercialArtFair }
#guard requirement none atFair == .importerStatement
#guard requirement none { atFair with procedure := .freeCirculation } == .importLicence
-- Temporary admission for another purpose is not exempt.
#guard requirement none { exhibited with purpose := .other } == .importLicence
-- Art. 16(2)(b): before 28 June 2025 no document, unless the system was operational earlier.
#guard requirement none { released amphora with date := ⟨2025, 6, 1⟩ } == .noDocument
def earlyEntry : Entry := { released amphora with date := ⟨2025, 6, 1⟩ }
#guard requirement (some ⟨2025, 3, 1⟩) earlyEntry == .importLicence

/-! ## The prohibition (Art. 3(1)) -/

-- An amphora looted from an excavation, in transit: no document, but prohibited.
def looted : Entry := { released amphora with procedure := .transit }
#guard looted.prohibited true
#guard !looted.prohibited false
-- Exempt temporary admission does not lift the prohibition.
#guard exhibited.prohibited true
-- Before 28 December 2020 the prohibition did not apply.
#guard !({ looted with date := ⟨2020, 12, 27⟩ } : Entry).prohibited true
#guard ({ looted with date := ⟨2020, 12, 28⟩ } : Entry).prohibited true
-- Stamps are covered by Part A: prohibited if removed in breach, though no document is needed.
#guard ({ released stamps with procedure := .transit } : Entry).prohibited true
#guard !(released unionFind).prohibited true

/-! ## Licence procedure (Art. 4) -/

-- Art. 4(1): the first Member State of an import procedure (transit in Belgium does not count).
def route3 : List (String × Procedure) :=
  [("BE", .transit), ("NL", .customsWarehousing), ("DE", .freeCirculation)]
#guard competentState route3 == some "NL"
#guard competentState [("BE", Procedure.transit)] == none
#guard licenceValidThroughoutUnion && !licenceProvesProvenance

-- Art. 4(4): provenance.
def unknownOrigin : Provenance :=
  { originDeterminable := false, leftOrigin := ⟨2000, 1, 1⟩, lastStayFrom := ⟨2010, 1, 1⟩,
    lastStayUntil := ⟨2016, 1, 2⟩, lastStayOrdinary := true }
#guard unknownOrigin.derogation
-- Exactly five years is not "more than five years".
#guard !({ unknownOrigin with lastStayUntil := ⟨2015, 1, 1⟩ } : Provenance).derogation
#guard ({ unknownOrigin with lastStayUntil := ⟨2015, 1, 2⟩ } : Provenance).derogation
-- A stay for transhipment does not count.
#guard !({ unknownOrigin with lastStayOrdinary := false } : Provenance).derogation
-- Known origin, left in 1970: derogation; left on 24 April 1972: none.
def oldExport : Provenance :=
  { unknownOrigin with originDeterminable := true, leftOrigin := ⟨1970, 5, 1⟩ }
#guard oldExport.derogation
#guard !({ oldExport with leftOrigin := ⟨1972, 4, 24⟩ } : Provenance).derogation
#guard ({ oldExport with leftOrigin := ⟨1972, 4, 23⟩ } : Provenance).derogation

def originCert : Evidence :=
  { route := .origin, lawfulExport := true, countryHadCertificates := true,
    certificateProvided := true }
def lastCountryEv : Evidence := { originCert with route := .lastCountry }
#guard originCert.sufficient oldExport
#guard lastCountryEv.sufficient oldExport
#guard !lastCountryEv.sufficient { oldExport with leftOrigin := ⟨1980, 1, 1⟩ }
-- Art. 4(5): no certificate although the country issued them.
#guard !({ originCert with certificateProvided := false } : Evidence).sufficient oldExport
def noCertCountry : Evidence := { originCert with countryHadCertificates := false, certificateProvided := false }
#guard noCertCountry.sufficient oldExport

-- Art. 4(7).
def app : Application := { provenance := oldExport, evidence := originCert }
#guard app.decision == .issue
#guard ({ app with pendingReturnClaim := true } : Application).decision == .reject
#guard ({ app with removalInBreachSuspected := true } : Application).decision == .reject
#guard ({ app with unlawfulAcquisitionSuspected := true } : Application).decision == .reject
def lateApp : Application :=
  { app with provenance := { oldExport with leftOrigin := ⟨1980, 1, 1⟩ }, evidence := lastCountryEv }
#guard lateApp.decision == .reject
-- Art. 4(9).
#guard app.disclosureOk
#guard !({ app with previouslyRejected := true } : Application).disclosureOk
-- Art. 4(8) and (10).
#guard rejectionContent.length == 3
#guard rejectionNotifiedOk ["FR", "IT", "Commission"] ["FR", "IT"]
#guard !rejectionNotifiedOk ["FR", "IT"] ["FR", "IT"]

-- Art. 4(6) and (7): application received on Monday 6 July 2026, complete the same day.
-- Missing information requested by Monday 27 July; 90 days end on Sunday 4 October, so the
-- decision is due on Monday 5 October 2026.
#guard completenessDeadline [] ⟨2026, 7, 6⟩ == (⟨2026, 7, 27⟩ : Date).toDays
#guard decisionDeadline [] ⟨2026, 7, 6⟩ == (⟨2026, 10, 5⟩ : Date).toDays
-- With 5 October a (hypothetical) holiday, Tuesday 6 October.
#guard decisionDeadline [⟨2026, 10, 5⟩] ⟨2026, 7, 6⟩ == (⟨2026, 10, 6⟩ : Date).toDays

/-! ## Importer statement (Art. 5) -/

def stmt : Statement :=
  { signedByHolder := true, route := .origin, declaresLawfulExport := true,
    standardisedDocument := true, viaElectronicSystem := true }
#guard stmt.valid oldExport
#guard !({ stmt with standardisedDocument := false } : Statement).valid oldExport
#guard ({ stmt with route := .lastCountry } : Statement).valid unknownOrigin
def lateExport : Provenance := { oldExport with leftOrigin := ⟨1990, 1, 1⟩ }
#guard !({ stmt with route := .lastCountry } : Statement).valid lateExport

/-! ## Art. 6 -/

#guard officeCompetent (none : Option (List String)) "Antwerp"
#guard officeCompetent (some ["Rotterdam"]) "Rotterdam"
#guard !officeCompetent (some ["Rotterdam"]) "Antwerp"

end EuLaw.Culture.CulturalGoodsImportTests
