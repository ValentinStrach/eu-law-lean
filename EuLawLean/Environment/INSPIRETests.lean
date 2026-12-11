import EuLawLean.Environment.INSPIRE

/-! Tests for Directive 2007/2/EC (INSPIRE), consolidated 02007L0002-20241126. -/

namespace EuLaw.Environment.INSPIRE

open EuLaw.Time

-- Arts. 24 and 25: dates.
#guard entryIntoForce == ⟨2007, 5, 15⟩
#guard transpositionDeadline == ⟨2009, 5, 15⟩

-- Annexes I to III.
#guard allThemes.length == 34
#guard Theme.hydrography.annex == .I && Theme.hydrography.number == 8
#guard Theme.protectedSites.annex == .I && Theme.protectedSites.number == 9
#guard Theme.geology.annex == .II && Theme.geology.number == 4
#guard Theme.speciesDistribution.annex == .III && Theme.speciesDistribution.number == 19
#guard Theme.mineralResources.number == 21
#guard Theme.cadastralParcels.title == "Cadastral parcels"

-- Fixtures: bodies (Art. 3(9)).
private def ministry : EnvironmentalInformation.Body := { kind := .a_publicAdministration }
private def utility : EnvironmentalInformation.Body := { kind := .c_underControl }
private def privateFirm : EnvironmentalInformation.Body := { kind := .other }
private def court : EnvironmentalInformation.Body :=
  { kind := .a_publicAdministration, actingJudicialOrLegislative := true }
private def excluding : Transposition := { excludeJudicialLegislative := true }

#guard isPublicAuthority {} court
#guard !isPublicAuthority excluding court
#guard isPublicAuthority {} utility
#guard !isAuthorityAOrB {} utility
#guard isAuthorityAOrB {} ministry

-- Art. 4: a national cadastre in electronic format.
private def cadastre : DataSet :=
  { jurisdiction := true, electronic := true, holder := .body ministry,
    producedOrReceived := true, withinPublicTasks := true, themes := [.cadastralParcels] }
#guard inScope {} cadastre
#guard firstExclusion {} cadastre == none
-- The same map on paper only.
private def paperCadastre : DataSet := { cadastre with electronic := false }
#guard firstExclusion {} paperCadastre == some .notElectronic
-- A data set outside the Annex themes (e.g. a staff list with office addresses).
private def noTheme : DataSet := { cadastre with themes := [] }
#guard firstExclusion {} noTheme == some .noAnnexTheme
-- An identical copy kept by a regional office: only the reference version is covered.
private def regionalCopy : DataSet := { cadastre with nonReferenceCopy := true }
#guard firstExclusion {} regionalCopy == some .nonReferenceCopy
-- A municipal noise map: lowest level of government, covered only if national law requires it.
private def municipalNoise : DataSet :=
  { cadastre with themes := [.areaManagementZones], lowestLevelOfGovernment := true }
#guard firstExclusion {} municipalNoise == some .lowestLevelWithoutLaw
#guard inScope {} { municipalNoise with lawRequiresCollectionOrDissemination := true }
-- A private surveyor's elevation model, not linked to the network.
private def surveyor : DataSet :=
  { cadastre with holder := .body privateFirm, themes := [.elevation] }
#guard firstExclusion {} surveyor == some .notHeldByOrForAuthority
-- The same surveyor after linking to the network under Art. 12.
#guard inScope {} { surveyor with holder := .linkedThirdParty }
-- Managed and updated but outside public tasks.
private def sideProject0 : DataSet := { cadastre with producedOrReceived := false }
private def sideProject : DataSet :=
  { sideProject0 with managedOrUpdated := true, withinPublicTasks := false }
#guard !inScope {} sideProject
#guard inScope {} { sideProject with withinPublicTasks := true }
-- Data on an area outside any Member State's jurisdiction.
#guard firstExclusion {} { cadastre with jurisdiction := false } == some .notInJurisdiction
-- A court's land registry where the Member State excludes judicial bodies.
#guard !inScope excluding { cadastre with holder := .body court }
#guard serviceCovered {} cadastre
#guard mayTakeAction true false == false
#guard mayTakeAction true true

-- Arts. 5, 6, 7(3) and 9.
#guard metadataComplete allMetadataElements
#guard !metadataComplete [.a_conformity, .b_conditionsAndFees]
-- Rules adopted on 3 December 2008 (illustrative date).
#guard metadataDeadline ⟨2008, 12, 3⟩ .I == ⟨2010, 12, 3⟩
#guard metadataDeadline ⟨2008, 12, 3⟩ .II == ⟨2010, 12, 3⟩
#guard metadataDeadline ⟨2008, 12, 3⟩ .III == ⟨2013, 12, 3⟩
#guard interoperabilityRulesDeadline .I == ⟨2009, 5, 15⟩
#guard interoperabilityRulesDeadline .III == ⟨2012, 5, 15⟩
-- Rules adopted on 23 November 2010 (illustrative date).
#guard conformityDeadline ⟨2010, 11, 23⟩ true == ⟨2012, 11, 23⟩
#guard conformityDeadline ⟨2010, 11, 23⟩ false == ⟨2017, 11, 23⟩
-- Adoption on 29 February: the anniversary falls on 28 February.
#guard conformityDeadline ⟨2012, 2, 29⟩ true == ⟨2014, 2, 28⟩
#guard article8Applies .geology
#guard !article8Applies .soil
#guard article8Satisfied .soil []
#guard !article8Satisfied .hydrography [.a_identifiers]
#guard article8Satisfied .hydrography allArticle8Aspects

-- Arts. 11, 12 and 15.
private def fullNetwork : Network :=
  { services := allServices, searchCriteria := allSearchCriteria }
#guard fullNetwork.compliant
#guard !({ fullNetwork with services := [.discovery, .view, .download] } : Network).compliant
#guard !({ fullNetwork with searchCriteria := [.a_keywords, .e_location] } : Network).compliant
#guard !({ fullNetwork with viaGeoportal := false } : Network).compliant
#guard linkingAvailable .publicAuthority
#guard linkingAvailable (.thirdParty true true)
#guard !linkingAvailable (.thirdParty true false)

-- Art. 13: limitations on public access.
private def nestingSites : Claim := ⟨.h_environment, true, 8, 3, true⟩
private def militaryBase : Claim := ⟨.b_relationsSecurityDefence, true, 9, 2, true⟩
private def tradeSecret : Claim := ⟨.d_commercial, true, 7, 4, true⟩
-- Locations of rare species may be withheld from a view service.
#guard limitationLawful {} (.service .view) false nestingSites
#guard !publicAccess {} (.service .view) false [nestingSites]
-- But not from a discovery service (Art. 13(1) first subparagraph).
#guard !limitationLawful {} (.service .discovery) false nestingSites
#guard publicAccess {} (.service .discovery) false [nestingSites]
-- A military site may be hidden even from discovery.
#guard limitationLawful {} (.service .discovery) false militaryBase
-- Emission data of a plant: commercial confidentiality cannot be invoked (Art. 13(2)).
#guard limitationLawful {} (.service .download) false tradeSecret
#guard !limitationLawful {} (.service .download) true tradeSecret
#guard limitationLawful {} (.service .download) true militaryBase
-- The weighing: equal weights favour access.
#guard !limitationLawful {} (.service .view) false ⟨.e_intellectualProperty, true, 5, 5, true⟩
-- Ground (f) needs data protection compliance (Art. 13(3)).
#guard !limitationLawful {} (.service .view) false ⟨.f_personalData, true, 9, 1, false⟩
#guard limitationLawful {} (.service .view) false ⟨.f_personalData, true, 9, 1, true⟩
-- A Member State that did not provide for ground (h).
private def securityOnly : Transposition := { limitationGrounds := [.b_relationsSecurityDefence] }
#guard !limitationLawful securityOnly (.service .view) false nestingSites
-- E-commerce services may be limited on all grounds.
#guard limitationLawful {} .eCommerce false tradeSecret
#guard limitationMetadataOk true false == false

-- Art. 14: charges.
#guard !mayCharge { viewChargesAllowed := true } true .discovery
#guard !mayCharge {} true .view
#guard mayCharge { viewChargesAllowed := true } true .view
#guard !mayCharge { viewChargesAllowed := true } false .view
#guard mayCharge {} false .download
#guard eCommerceRequired .download true
#guard !eCommerceRequired .download false
#guard !eCommerceRequired .transformation true
#guard mayPreventCommercialReuse .view
#guard !mayPreventCommercialReuse .download

-- Art. 17: data sharing.
private def ownMinistry : SharingRequest :=
  { requester := .ownBody ministry, environmentalTask := true }
#guard sharingRequired {} ownMinistry
#guard !sharingRequired {} { ownMinistry with environmentalTask := false }
#guard !sharingRequired {} { ownMinistry with requester := .ownBody utility }
#guard sharingRequired {} { ownMinistry with requester := .otherMemberStateBody ministry }
#guard sharingRequired {} { ownMinistry with requester := .unionInstitution }
#guard sharingRequired {} { ownMinistry with requester := .internationalBody true }
#guard !sharingRequired {} { ownMinistry with requester := .internationalBody false }
#guard !sharingRequired {} { ownMinistry with requester := .thirdParty }
-- Limitation for national defence (Art. 17(7)).
private def defenceRequest : SharingRequest :=
  { ownMinistry with limitation := some .nationalDefence, limitationEstablished := true }
#guard !sharingRequired {} defenceRequest
#guard sharingRequired { sharingLimitationAllowed := false } defenceRequest
-- Charges: 1,200.00 euro against 1,000.00 cost plus 300.00 return.
private def fee : SharingCharge := ⟨120000, 100000, 30000⟩
private def charging : Transposition := { sharingChargesAllowed := true }
#guard chargeLawful charging ownMinistry fee
#guard !chargeLawful {} ownMinistry fee
#guard !chargeLawful charging ownMinistry ⟨140000, 100000, 30000⟩
#guard chargeLawful charging ownMinistry ⟨130000, 100000, 30000⟩
-- Reporting to the Commission under Union environmental law: free.
private def reporting : SharingRequest :=
  { requester := .unionInstitution, environmentalTask := true,
    unionEnvironmentalReporting := true }
#guard !chargeLawful charging reporting fee
#guard chargeLawful charging reporting ⟨0, 100000, 30000⟩

-- Art. 21(2): reports by 31 March 2025, 2027, 2029.
#guard reportDeadline 0 == ⟨2025, 3, 31⟩
#guard reportDeadline 1 == ⟨2027, 3, 31⟩
#guard reportDeadline 2 == ⟨2029, 3, 31⟩

-- Art. 23: evaluations.
#guard evaluationsCompliant ⟨2026, 12, 11⟩ [⟨2021, 12, 1⟩, ⟨2026, 11, 30⟩]
-- First evaluation late.
#guard !evaluationsCompliant ⟨2026, 12, 11⟩ [⟨2022, 3, 1⟩, ⟨2026, 11, 30⟩]
-- Gap of more than five years, or a stale last evaluation.
#guard !evaluationsCompliant ⟨2027, 12, 11⟩ [⟨2021, 12, 1⟩, ⟨2027, 1, 15⟩]
#guard !evaluationsCompliant ⟨2027, 12, 11⟩ [⟨2021, 12, 1⟩]
#guard evaluationsCompliant ⟨2021, 6, 1⟩ []
#guard !evaluationsCompliant ⟨2022, 6, 1⟩ []

end EuLaw.Environment.INSPIRE
