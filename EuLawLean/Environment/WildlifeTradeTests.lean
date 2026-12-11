import EuLawLean.Environment.WildlifeTrade

/-! Tests for Council Regulation (EC) No 338/97 (CITES in the EU), consolidated
01997R0338-20260629. -/

namespace EuLaw.Environment.WildlifeTrade

open EuLaw.Time

-- Art. 22: dates.
#guard entryIntoForce == ⟨1997, 3, 3⟩
#guard appliesFrom "12" == entryIntoForce
#guard appliesFrom "4" == ⟨1997, 6, 1⟩
#guard appliesFrom "21(3)" == entryIntoForce
#guard appliesFrom "16" == entryIntoForce

-- Art. 2(m) and (w).
#guard primarilyCommercial false
#guard !primarilyCommercial true
-- An ivory carving bought in 1930 qualifies; one bought in 1950 does not.
#guard workedOver50Years ⟨1930, 6, 1⟩ true true true
#guard !workedOver50Years ⟨1950, 6, 1⟩ true true true
-- 3 March 1947 itself is not "more than 50 years" before 3 March 1997.
#guard !workedOver50Years ⟨1947, 3, 3⟩ true true true
#guard workedOver50Years ⟨1947, 3, 2⟩ true true true
-- Raw tusk needing further carving is not a worked specimen.
#guard !workedOver50Years ⟨1930, 6, 1⟩ true false true

-- Art. 3 and the Annex: the example species.
#guard Species.tiger.listing.annex == some .A
#guard Species.vicunaOther.listing.annex == some .A
#guard Species.vicunaPeru.listing.annex == some .B
#guard Species.hermannsTortoise.listing.annex == some .A
#guard Species.honeyBadger.listing.annex == some .C
#guard Species.griffithsRedFox.listing.annex == some .D
-- Art. 3(2)(b): Appendix I with reservation goes to Annex B.
#guard ({ appendix := some .I, reservation := true } : Listing).annex == some .B
-- Art. 3(2)(c)(ii): a non-CITES look-alike goes to Annex B.
#guard ({ lookAlike := true } : Listing).annex == some .B
-- Art. 3(2)(c) excludes Appendix II species: a look-alike with Appendix II reservation is in C.
#guard ({ appendix := some .II, reservation := true, lookAlike := true } : Listing).annex == some .C
-- Art. 3(2)(d): an invasive species not in CITES goes to Annex B.
#guard ({ ecologicalThreat := true } : Listing).annex == some .B
-- Art. 3(4)(a): a non-CITES species imported in large numbers goes to Annex D.
#guard ({ warrantsMonitoring := true } : Listing).annex == some .D
#guard ({} : Listing).annex == none

-- Art. 2(t): hybrids.
#guard hybridAnnex (some .A) (some .C) == some .A
#guard hybridAnnex (some .D) (some .B) == some .B
#guard hybridAnnex none (some .C) == some .C
#guard !plantHybridMoreRestrictiveApplies (some .A) (some .B) false
#guard plantHybridMoreRestrictiveApplies (some .A) (some .B) true
#guard plantHybridMoreRestrictiveApplies (some .B) (some .C) false

-- Annex, note 16: Griffith's red fox (§1) skins are covered, other parts are not.
#guard annexDFaunaCovered .skin true
#guard !annexDFaunaCovered .skin false
#guard !annexDFaunaCovered .otherPart true
#guard annexDFaunaCovered .live false

-- Art. 4(1): a zoo importing a wild-caught tiger for a conservation breeding programme.
private def zooTiger : ImportFacts :=
  { annex := .A, live := true, appendixISpecies := true, noHarmfulEffect := true,
    acceptablePurpose := true, legalAcquisitionEvidence := true, accommodationApproved := true,
    notPrimarilyCommercial := true, noOtherFactors := true }
#guard zooTiger.permitIssuable
#guard !zooTiger.permitWithheld
-- A dealer importing the same tiger for sale: refused (Art. 4(1)(d)).
private def dealerTiger : ImportFacts := { zooTiger with notPrimarilyCommercial := false }
#guard !dealerTiger.permitIssuable
-- The same import with no export document yet: permit issuable but withheld (4(1)(b)(ii)).
private def tigerNoExportDoc : ImportFacts := { zooTiger with legalAcquisitionEvidence := false }
#guard tigerNoExportDoc.permitIssuable
#guard tigerNoExportDoc.permitWithheld
-- The withheld permit cannot be presented at the border (Art. 4(1)(b)(ii)).
#guard !({ facts := tigerNoExportDoc, presented := some .permit } : Introduction).lawful
-- A Commission restriction under Art. 4(6) bars the permit.
private def restrictedTiger : ImportFacts := { zooTiger with restricted := true }
#guard !restrictedTiger.permitIssuable
-- Art. 7(1)(a): a captive-bred tiger sold commercially is imported under the Annex B rules.
private def captiveTiger : ImportFacts :=
  { dealerTiger with captiveBred := true, accommodationEvidence := true }
#guard captiveTiger.permitIssuable
-- Art. 4(5): reintroduction of a tiger skin lawfully held in the Community, sold commercially.
private def returningSkin : ImportFacts :=
  { annex := .A, reintroducedOrWorked := true, legalAcquisitionEvidence := true,
    noOtherFactors := true }
#guard returningSkin.permitIssuable

-- Art. 4(2): commercial import of Peruvian vicuna cloth.
private def vicunaCloth : ImportFacts :=
  { annex := .B, noHarmfulEffect := true, legalAcquisitionEvidence := true, noOtherFactors := true }
#guard vicunaCloth.permitIssuable
#guard !({ vicunaCloth with legalAcquisitionEvidence := false }).permitIssuable

-- Arts. 4(3), 4(4), 7 and 12: border presentations.
private def badgerImport : Introduction :=
  { facts := { annex := .C }, presented := some .notification, foreignDocument := true }
#guard badgerImport.lawful
#guard !({ badgerImport with foreignDocument := false }).lawful
private def foxSkin : Introduction := { facts := { annex := .D }, presented := some .notification }
#guard foxSkin.lawful
#guard !({ foxSkin with presented := none }).lawful
-- Art. 12: an undesignated office needs an exceptional authorisation.
#guard !({ foxSkin with office := ⟨false, false⟩ }).lawful
#guard ({ foxSkin with office := ⟨false, false⟩, exceptionalAuthorisation := true }).lawful
private def tigerAtBorder : Introduction := { facts := zooTiger, presented := some .permit }
#guard tigerAtBorder.lawful
#guard !({ tigerAtBorder with presented := some .notification }).lawful
-- Art. 7(2): transit of an Appendix I specimen needs the CITES document naming the destination.
private def tigerTransit : Introduction := { facts := dealerTiger, transit := true, citesListedBasis := true }
#guard !tigerTransit.lawful
#guard ({ tigerTransit with transitDocument := true }).lawful
-- Art. 7(3): a tourist's dead personal effects; Art. 7(4): herbarium exchange.
#guard ({ facts := dealerTiger, personalEffects := true } : Introduction).lawful
#guard ({ facts := dealerTiger, scientificExchange := true } : Introduction).lawful

-- Art. 5: exports.
private def tigerExport : ExportFacts :=
  { annex := .A, appendixISpecies := true, noHarmfulEffect := true, legalAcquisition := true,
    importPermitIssued := true, noOtherFactors := true }
#guard tigerExport.documentIssuable
#guard !({ tigerExport with importPermitIssued := false }).documentIssuable
-- Art. 5(6): an antique worked specimen needs neither 5(2)(a) nor (c)(ii).
private def antiqueExport : ExportFacts :=
  { tigerExport with importPermitIssued := false, noHarmfulEffect := false, oldSpecimen := true }
#guard antiqueExport.documentIssuable
-- Art. 5(3): re-export needs evidence of lawful introduction.
private def tigerReExport : ExportFacts := { tigerExport with reExport := true }
#guard !tigerReExport.documentIssuable
#guard ({ tigerReExport with reExportEvidence := true }).documentIssuable
-- Art. 5(4): Annex B export with commercial purpose.
private def vicunaExport : ExportFacts :=
  { annex := .B, noHarmfulEffect := true, legalAcquisition := true, noOtherFactors := true }
#guard vicunaExport.documentIssuable
-- Live Annex C export not shipped carefully (5(2)(c)(i)).
private def liveBadgerExport : ExportFacts := { vicunaExport with annex := .C, live := true }
#guard !liveBadgerExport.documentIssuable
#guard !Annex.D.needsExportDocument

-- Art. 6(4): recognition of rejections.
#guard ({ basedOnRegulation := true } : PriorRejection).mustRecognise
#guard !({ basedOnRegulation := true, newEvidence := true } : PriorRejection).mustRecognise
#guard ({ basedOnRegulation := true, newEvidence := true } : PriorRejection).reportIfIssued
#guard !({ basedOnRegulation := false } : PriorRejection).mustRecognise

-- Art. 8: commercial activities.
private def tigerSale : CommercialFacts := { annex := .A, activity := .sale }
#guard !tigerSale.lawful
#guard ({ tigerSale with certificate := true }).lawful
#guard ({ tigerSale with generalDerogation := true }).lawful
-- Art. 2(p): hire is sale.
#guard !({ annex := .A, activity := .hire } : CommercialFacts).lawful
-- Art. 7(1)(a) does not lift Art. 8: a captive-bred tiger still needs a certificate.
#guard !({ tigerSale with captiveBred := true }).lawful
-- Art. 8(5): Hermann's tortoise is Annex A; a Peruvian vicuna product is Annex B.
#guard !({ annex := .B, activity := .offeringForSale } : CommercialFacts).lawful
private def provenVicuna : CommercialFacts :=
  { annex := .B, activity := .offeringForSale, lawfulAcquisitionProved := true }
#guard provenVicuna.lawful
#guard ({ annex := .C, activity := .sale } : CommercialFacts).lawful
#guard ({ annex := .A, activity := .other } : CommercialFacts).lawful
-- Art. 8(3): certificates.
#guard (⟨some .d_captiveBred, true, true⟩ : CertificateApplication).issued
#guard !(⟨none, true, true⟩ : CertificateApplication).issued
#guard !(⟨some .g_research, false, true⟩ : CertificateApplication).issued
-- Art. 8(6).
#guard confiscatedSaleAllowed .B false
#guard !confiscatedSaleAllowed .B true
#guard !confiscatedSaleAllowed .A false

-- Art. 9: movements.
#guard ({ annex := .A, live := true } : Movement).needsAuthorisation
#guard !({ annex := .A, live := true, urgentVeterinary := true } : Movement).needsAuthorisation
#guard !({ annex := .A, live := false } : Movement).needsAuthorisation
#guard !({ annex := .A, live := true, captiveBred := true } : Movement).needsAuthorisation
#guard ({ annex := .A, live := true, captiveBred := true } : Movement).recipientInformationDuty
#guard ({ annex := .B, live := true } : Movement).recipientInformationDuty

-- Art. 10.
#guard certificateMayIssue .art9_2b true true
#guard !certificateMayIssue .art8_3 false true

-- Art. 11.
#guard voidChain [false, true, false] == [false, true, true]
#guard voidChain [false, false] == [false, false]
#guard importPermitUsable false false false
#guard !importPermitUsable true false true
#guard importPermitUsable true true true
#guard validInMemberState false
-- An import permit issued on 15 January 2026 with the maximum 12 months.
#guard validUntil ⟨2026, 1, 15⟩ 12 == ⟨2027, 1, 15⟩
#guard validOn ⟨2026, 1, 15⟩ 12 ⟨2026, 12, 31⟩
#guard !validOn ⟨2026, 1, 15⟩ 6 ⟨2026, 12, 31⟩
#guard !validOn ⟨2026, 1, 15⟩ 12 ⟨2026, 1, 14⟩
-- 31 August plus six months ends on 28 February.
#guard validUntil ⟨2026, 8, 31⟩ 6 == ⟨2027, 2, 28⟩
-- Commission Regulation 865/2006, Art. 10: maximum periods.
#guard validityPeriodLawful .importPermit 12
#guard !validityPeriodLawful .exportPermit 12
#guard validityPeriodLawful .reExportCertificate 6
#guard validityPeriodLawful .personalOwnership 36

-- Art. 13.
#guard (⟨1, 1, true⟩ : Authorities).compliant
#guard !(⟨1, 1, false⟩ : Authorities).compliant
#guard !(⟨1, 0, true⟩ : Authorities).compliant

-- Art. 16.
#guard missingImportDocument .B == .a_noPermit
#guard missingImportDocument .D == .e_noNotification
#guard art8Infringement tigerSale == some .j_art8
#guard art8Infringement { tigerSale with certificate := true } == none
#guard rejectionDisclosure true false == some .m_rejectionNotDisclosed
#guard rejectionDisclosure true true == none
#guard art16_4 .B true false false false == some .seize
#guard art16_4 .C true false true true == some .refuseAndReturn
#guard art16_4 .C true false true false == some .seize
#guard art16_4 .A true false true true == none
#guard art16_4 .B true true false false == none

end EuLaw.Environment.WildlifeTrade
