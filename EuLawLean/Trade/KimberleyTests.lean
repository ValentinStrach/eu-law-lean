import EuLawLean.Trade.Kimberley

/-!
# Tests for Council Regulation (EC) No 2368/2002 (Kimberley Process)

Realistic cases for Arts. 2(i), 3, 4, 5, 7, 10, 11, 12, 13, 17, 18, 19, 26 and 29.
-/

namespace EuLaw.Trade.Kimberley.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Trade.Kimberley
open EuLaw.Customs.Nomenclature (cn)

-- Fixtures

/-- Art. 3: Botswana rough diamonds flown to Antwerp with a valid certificate and intact seals. -/
def botswanaToAntwerp : ImportShipment :=
  { code := cn 7102 31 0, certificate := some ⟨.listed .botswana, true⟩,
    tamperResistant := true, sealsUnbroken := true }

/-- Art. 3(a): a certificate issued by an authority of a territory not in Annex II. -/
def nonParticipantShipment : ImportShipment :=
  { botswanaToAntwerp with certificate := some ⟨.notListed "Somaliland", true⟩ }

/-- Art. 3(b): seals broken in transit. -/
def brokenSeal : ImportShipment := { botswanaToAntwerp with sealsUnbroken := false }

/-- Art. 3(c): the certificate does not identify the consignment. -/
def vagueCertificate : ImportShipment :=
  { botswanaToAntwerp with certificate := some ⟨.listed .botswana, false⟩ }

/-- Art. 2(i): polished (worked) diamonds of CN 7102 39 00 without any certificate. -/
def polished : ImportShipment :=
  { code := cn 7102 39 0, certificate := none, tamperResistant := false, sealsUnbroken := false }

/-- Art. 12(1): an Antwerp dealer re-exporting lawfully imported stones to Dubai. -/
def antwerpToDubai : ExportRequest :=
  { code := cn 7102 31 0, lawfullyImported := true, minedInGreenland := false,
    exportedBeyondUnion := false, annexVDeclarationAccepted := false, infoCorrect := true,
    destination := .listed .uae, tamperResistant := true }

/-- Art. 12(1)(c): the same parcel destined for a territory outside Annex II. -/
def toNonParticipant : ExportRequest := { antwerpToDubai with destination := .notListed "Somaliland" }

/-- Art. 13: a member of an Annex V organisation relying on its signed declaration. -/
def annexVMember : ExportRequest :=
  { antwerpToDubai with lawfullyImported := false, annexVDeclarationAccepted := true }

/-- Art. 12(1)(a)(ii): Greenland diamonds exported directly. -/
def greenlandStones : ExportRequest :=
  { antwerpToDubai with lawfullyImported := false, minedInGreenland := true }

/-- Art. 12(1)(a)(ii): Greenland diamonds that came back after export to Canada. -/
def greenlandReturned : ExportRequest := { greenlandStones with exportedBeyondUnion := true }

/-- Art. 11, 12(5): export to Dubai with a certificate issued on 15 October 2026. -/
def dubaiShipment : ExportShipment :=
  { code := cn 7102 31 0, certificateIssued := some ⟨2026, 10, 15⟩, sealedUnderArt12 := true,
    exportedOn := ⟨2026, 12, 15⟩ }

/-- Art. 12(5): the same shipment one day late. -/
def lateShipment : ExportShipment := { dubaiShipment with exportedOn := ⟨2026, 12, 16⟩ }

/-- Art. 18: Hong Kong to Switzerland through Antwerp, properly attested. -/
def hkToSwiss : TransitShipment :=
  { solelyTransit := true, finalDestination := .listed .switzerland, containerIntact := true,
    certificateIntact := true, transitAttested := true }

/-- Art. 18: the destination is the Union itself, so this is not transit. -/
def hkToUnion : TransitShipment := { hkToSwiss with finalDestination := .listed .europeanUnion }

/-- Art. 18: the container was opened at entry. -/
def tamperedTransit : TransitShipment := { hkToSwiss with containerIntact := false }

/-- Art. 17(2): an organisation meeting all listing requirements. -/
def goodOrg : Organisation :=
  { warrantyInvoices := true, sourcingUndertakings := true, staffInformed := true,
    invoicesKeptYears := 5, independentAudit := true, disciplinaryRules := true,
    memberList := true }

/-- Art. 17(2)(a)(ix): no independent auditor. -/
def unauditedOrg : Organisation := { goodOrg with independentAudit := false }

/-- Belgian public holiday of 11 November 2026 (Armistice). -/
def armistice : List Date := [⟨2026, 11, 11⟩]

-- Art. 2(i): CN codes
#guard isRough (cn 7102 10 0)
#guard isRough (cn 7102 21 0)
#guard isRough (cn 7102 31 0)
#guard !isRough (cn 7102 29 0)
#guard !isRough (cn 7102 39 0)
#guard !isRough (cn 7103 10 0)

-- Annexes
#guard annexII.length == 63
#guard annexII.contains .unitedKingdom
#guard annexII.contains .russia
#guard annexIII.length == 7
#guard hasAuthority .germany
#guard !hasAuthority .netherlands
#guard annexV.length == 4

-- Art. 3: import
#guard !importProhibited botswanaToAntwerp
#guard importProhibited nonParticipantShipment
#guard importProhibited brokenSeal
#guard importProhibited vagueCertificate
#guard !importProhibited polished

-- Art. 4(1)-(2): routing to a Community authority
-- Imported via Paris (no authority) for Idar-Oberstein: only Germany.
#guard admissibleVerifier .france (some .germany) .germany
#guard !admissibleVerifier .france (some .germany) .belgium
-- Imported via Paris for Madrid: neither has an authority, so Antwerp is fine.
#guard admissibleVerifier .france (some .spain) .belgium
-- Imported via Antwerp for Lisbon: either Belgium or Portugal, not Italy.
#guard admissibleVerifier .belgium (some .portugal) .belgium
#guard admissibleVerifier .belgium (some .portugal) .portugal
#guard !admissibleVerifier .belgium (some .portugal) .italy
-- Destined for Greenland: any Community authority.
#guard admissibleVerifier .belgium none .romania
#guard !admissibleVerifier .belgium none .denmark

-- Art. 4(5): verification methods
#guard mustCheck .eachContainer false
#guard !mustCheck .riskAnalysis false

-- Art. 5: outcomes
#guard outcome true false false == .confirmed
#guard outcome false true true == .releasedAfterRemedy
#guard outcome false false true == .detained

-- Art. 5(1)(a): submitted Monday 2 November 2026, confirmed by Monday 16 November;
-- with the Belgian holiday of 11 November, by Tuesday 17 November.
#guard confirmationDeadline [] ⟨2026, 11, 2⟩ == Date.toDays ⟨2026, 11, 16⟩
#guard confirmationDeadline armistice ⟨2026, 11, 2⟩ == Date.toDays ⟨2026, 11, 17⟩

-- Art. 5(3): failure found on 31 January 2026; the month ends on Saturday 28 February,
-- so the information is due on Monday 2 March 2026.
#guard informDeadline [] ⟨2026, 1, 31⟩ == Date.toDays ⟨2026, 3, 2⟩

-- Art. 7, 29(3): 1 February 2003 was a Saturday.
#guard isWeekend (Date.toDays ⟨2003, 2, 1⟩)
#guard art7Eligible [] ⟨2003, 1, 27⟩ true
#guard !art7Eligible [] ⟨2003, 1, 24⟩ true
#guard !art7Eligible [] ⟨2003, 1, 27⟩ false
#guard !art7Eligible [] ⟨2003, 2, 3⟩ true

-- Art. 10(2): an original received on 10 March 2023
#guard !mayDestroy .importCertificates ⟨2023, 3, 10⟩ ⟨2026, 3, 9⟩
#guard mayDestroy .importCertificates ⟨2023, 3, 10⟩ ⟨2026, 3, 10⟩

-- Arts. 12-13: issue of a Community certificate
#guard mayIssue antwerpToDubai
#guard !mayIssue toNonParticipant
#guard mayIssue annexVMember
#guard mayIssue greenlandStones
#guard !mayIssue greenlandReturned

-- Art. 12(2)-(3): validation
#guard mayValidate .riskAnalysis false false true
#guard !mayValidate .eachContainer false false true
#guard mayValidate .eachContainer false true true

-- Arts. 11, 12(5): export
#guard !exportProhibited [] dubaiShipment
#guard exportProhibited [] lateShipment
#guard exportProhibited [] { dubaiShipment with certificateIssued := none }
#guard exportProhibited [] { dubaiShipment with sealedUnderArt12 := false }

-- Art. 17: listing in Annex V
#guard eligibleForListing goodOrg
#guard !eligibleForListing unauditedOrg
#guard !eligibleForListing { goodOrg with invoicesKeptYears := 2 }
#guard supervisor .belgium == .communityAuthority .belgium
#guard memberCompliant false true true

-- Art. 18: transit
#guard transitException hkToSwiss
#guard !transitException hkToUnion
#guard !transitException tamperedTransit
#guard !provisionApplies hkToSwiss .art4
#guard provisionApplies hkToSwiss .art3
#guard provisionApplies tamperedTransit .art11

-- Art. 19(4): fees in cents
#guard feeLawful 5000 6000 0
#guard !feeLawful 7000 6000 0
#guard !feeLawful 5000 6000 100

-- Art. 26: Russian-origin stones before and after the 833/2014 ban
#guard !russianOriginBanned (.listed .russia) ⟨2023, 12, 31⟩
#guard russianOriginBanned (.listed .russia) ⟨2024, 1, 1⟩
#guard !russianOriginBanned (.listed .botswana) ⟨2025, 1, 1⟩

-- Arts. 24, 27, 28
#guard !circumvention true false true
#guard removesBenefit 100000 80000
#guard !inScope .none

end EuLaw.Trade.Kimberley.Tests
