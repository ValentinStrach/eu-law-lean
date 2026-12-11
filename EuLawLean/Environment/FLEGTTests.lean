import EuLawLean.Environment.FLEGT

/-! Tests for Council Regulation (EC) No 2173/2005 (FLEGT licensing scheme), consolidated
02005R2173-20250708 (with Regulations (EU) No 657/2014 and 2019/1010 and Delegated Regulations
(EU) 2016/1387 and 2025/530). -/

namespace EuLaw.Environment.FLEGT

open EuLaw.Time

-- Art. 12: entry into force on publication.
#guard entryIntoForce == ⟨2005, 12, 30⟩

-- Art. 8(1): information on 2025 by 30 April 2026.
#guard reportDeadline 2025 == ⟨2026, 4, 30⟩

-- Art. 9: reviews by December 2021, 2026, 2031.
#guard reviewDeadline 0 == ⟨2021, 12, 31⟩
#guard reviewDeadline 1 == ⟨2026, 12, 31⟩
#guard isReviewYear 2026
#guard !isReviewYear 2027
#guard !isReviewYear 2016

-- Art. 11a(2): the five-year periods of the delegation.
#guard periodEnd 1 == ⟨2024, 6, 30⟩
#guard delegationReportDeadline 2 == ⟨2028, 9, 30⟩
#guard oppositionDeadline 2 == ⟨2029, 3, 30⟩

-- Art. 11a(5): two months, or six with the extension; end of month clamped.
#guard objectionEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionEnd ⟨2026, 3, 10⟩ true == ⟨2026, 9, 10⟩
#guard objectionEnd ⟨2025, 12, 31⟩ false == ⟨2026, 2, 28⟩

-- Annex I.
#guard annexI.length == 2

-- Products used below (eight-digit CN codes).
-- Sapelli sawn wood, 4407 27: Annex II, whatever the partner.
def sapelli : Product := { cn := 44072710 }
-- Other wooden furniture, 9403 60.
def furniture : Product := { cn := 94036010 }
-- Tropical wood continuously shaped, 4409 22: Ghana row only.
def shapedTropical : Product := { cn := 44092291 }
-- Chemical wood pulp, 4703: Indonesia row only.
def pulp : Product := { cn := 47032100 }
-- Tropical logs, 4403 49: Annex II; not licensable from Indonesia.
def logs : Product := { cn := 44034985 }
-- Unplaned sawn wood, 4407 29.
def unplaned : Product := { cn := 44072999, planed := false }
-- Assembled flooring panels, 4418 79, of wood or of bamboo.
def flooring : Product := { cn := 44187900 }
def bambooFlooring : Product := { cn := 44187900, bamboo := true }
-- Uncoated paper, 4802, from wood or from recycled material.
def paperWood : Product := { cn := 48025610 }
def paperRecycled : Product := { cn := 48025610, nonWoodenOrRecycled := true }
-- 4404 10: chipwood (licensable) and hoopwood (not licensable) from Indonesia.
def chipwood : Product := { cn := 44041000, kind := some .chipwood }
def hoopwood : Product := { cn := 44041000, kind := some .hoopwoodPolesSticks }
-- 4420 90: simple log carvings; 4421 90: match splints.
def carving : Product := { cn := 44209099, kind := some .simpleLogCarving }
def splints : Product := { cn := 44219091, kind := some .matchSplintsOrPavingBlocks }

-- Annex II applies irrespective of the partner country.
#guard sapelli.listedFor .ghana && sapelli.listedFor .indonesia
#guard logs.listedFor .ghana && logs.listedFor .indonesia
-- Annex III applies only to the corresponding partner country.
#guard shapedTropical.listedFor .ghana
#guard !shapedTropical.listedFor .indonesia
#guard pulp.listedFor .indonesia
#guard !pulp.listedFor .ghana
#guard furniture.listedFor .ghana && furniture.listedFor .indonesia
-- "Ex" rows: bamboo flooring and recycled paper are not covered.
#guard flooring.listedFor .ghana
#guard !bambooFlooring.listedFor .ghana
#guard paperWood.listedFor .indonesia
#guard !paperRecycled.listedFor .indonesia
-- Indonesian rows that may not be FLEGT licensed.
#guard !logs.licensableFrom .indonesia
#guard logs.licensableFrom .ghana
#guard !unplaned.licensableFrom .indonesia
#guard sapelli.licensableFrom .indonesia
#guard chipwood.licensableFrom .indonesia && chipwood.listedFor .indonesia
#guard !hoopwood.licensableFrom .indonesia && hoopwood.listedFor .indonesia
#guard !carving.licensableFrom .indonesia
#guard splints.licensableFrom .indonesia && splints.listedFor .indonesia

-- Licences.
def ghanaLicence : Licence :=
  { kind := .shipment, issuedBy := .ghana, validUntil := ⟨2026, 3, 31⟩ }
def indonesiaMP : Licence :=
  { kind := .marketParticipant, issuedBy := .indonesia, validUntil := ⟨2026, 12, 31⟩ }
def forged : Licence := { ghanaLicence with authentic := false }

-- A Ghanaian furniture shipment with a shipment licence.
def s1 : Shipment :=
  { product := furniture, exportedFrom := .partner .ghana, declared := ⟨2026, 2, 2⟩,
    licence := some ghanaLicence }
def s1NoLicence : Shipment := { s1 with licence := none }
def s1Late : Shipment := { s1 with declared := ⟨2026, 4, 1⟩ }
def s1Forged : Shipment := { s1 with licence := some forged }
def s1WrongIssuer : Shipment := { s1 with licence := some indonesiaMP }
def s1Transit : Shipment := { s1NoLicence with releaseForFreeCirculation := false }
def s1Gift : Shipment := { s1NoLicence with nonCommercial := true }
def s1CitesB : Shipment := { s1NoLicence with citesAnnex := some .B }
def s1CitesD : Shipment := { s1NoLicence with citesAnnex := some .D }
def s1Other : Shipment := { s1NoLicence with exportedFrom := .other }

-- Art. 4(1).
#guard s1.licenceRequired && s1.importAllowed
#guard !s1NoLicence.importAllowed
-- Art. 5(1): validity on the declaration date.
#guard s1Late.declared == ⟨2026, 4, 1⟩ && !s1Late.importAllowed
#guard !s1Forged.importAllowed
#guard !s1WrongIssuer.importAllowed
-- Arts. 2(9), 2(11), 3(1) and 4(3).
#guard s1Transit.importAllowed
#guard s1Gift.importAllowed
#guard s1CitesB.importAllowed
#guard !s1CitesD.importAllowed
#guard s1Other.importAllowed && !s1Other.licenceRequired

-- Indonesia: a market participant licence is accepted while valid.
def indoFurniture : Shipment :=
  { product := furniture, exportedFrom := .partner .indonesia, declared := ⟨2026, 6, 15⟩,
    licence := some indonesiaMP }
def indoFurnitureLate : Shipment := { indoFurniture with declared := ⟨2027, 1, 5⟩ }
#guard indoFurniture.importAllowed
#guard !indoFurnitureLate.importAllowed
-- Indonesian logs can never be imported, even with a document.
def indoLogs : Shipment := { indoFurniture with product := logs }
#guard indoLogs.licenceRequired && !indoLogs.licensable && !indoLogs.importAllowed
-- The same logs from Ghana with a licence are allowed.
def ghanaLogs : Shipment := { s1 with product := logs }
#guard ghanaLogs.importAllowed

-- Arts. 5(4), 5(5), 5(7) and 6(1): customs steps.
#guard customsStep s1 {} == .release
#guard customsStep s1 { riskSelected := true } == .verify
#guard customsStep s1 { doubt := true, riskSelected := true } == .askLicensingAuthority
#guard customsStep s1 { reasonToBelieveInvalid := true } == .suspendOrDetain
#guard customsStep s1NoLicence {} == .nationalAction
#guard customsStep indoLogs {} == .nationalAction
#guard customsStep s1Other { reasonToBelieveInvalid := true } == .release

-- Art. 5(7): costs; Art. 5(6): fees (cents).
#guard detentionCosts false == .importer
#guard detentionCosts true == .asMemberStateDetermines
#guard feeLawful 5000 6000
#guard !feeLawful 7000 6000

-- Art. 5(3): third-party monitors.
#guard monitorAccess ["licence", "declaration", "tax record"] (· == "tax record") == ["licence", "declaration"]

-- Art. 5(8).
#guard (Penalties.mk true true true).adequate
#guard !(Penalties.mk true false true).adequate

-- Art. 4(2).
#guard schemeMayFormBasis true true true
#guard !schemeMayFormBasis true true false

-- Art. 3 of Regulation (EU) No 995/2010.
#guard s1.toEutr.deemsLegal
#guard !s1NoLicence.toEutr.deemsLegal
#guard !indoLogs.toEutr.deemsLegal

-- Art. 10(3) of Regulation (EU) 2023/1115: legality only.
#guard eudrLegality s1 false
#guard !eudrLegality s1NoLicence false
#guard eudrLegality s1NoLicence true
#guard eudrArt3 s1 true false true
#guard !eudrArt3 s1 false false true
#guard !eudrArt3 s1 true false false

end EuLaw.Environment.FLEGT
