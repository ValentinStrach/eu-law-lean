import EuLawLean.Digital.EUCC

/-!
# Tests for Implementing Regulation (EU) 2024/482 (EUCC)

Dates and figures are checked against the consolidated text 02024R0482-20251229. Products,
bodies and dates of certification are illustrative. Holiday lists are empty (weekends only)
unless stated.
-/

namespace EuLaw.Digital.EUCCTests

open EuLaw.Time EuLaw.Digital.EUCC
open EuLaw.Digital.CRA (Assurance)

/-! ## Timeline (Arts. 49, 50) -/

#guard inForce = ⟨2024, 2, 27⟩
#guard appliesFrom "9" = ⟨2025, 2, 27⟩
#guard appliesFrom "21" = ⟨2024, 2, 27⟩
#guard appliesFrom "Annex V" = ⟨2024, 2, 27⟩
-- Art. 50: the issuance rules did not apply on 26 February 2025, they did the next day.
#guard !applies "9" ⟨2025, 2, 26⟩
#guard applies "9" ⟨2025, 2, 27⟩
-- Art. 50: an NCCA could authorise a body for "high" already in mid-2024.
#guard applies "21" ⟨2024, 6, 1⟩
#guard m1InForce = ⟨2025, 1, 8⟩
#guard m2InForce = ⟨2025, 12, 29⟩
-- Art. 49(1): a covered national scheme still worked on 26 February 2025, not the next day.
#guard nationalSchemeEffective true ⟨2025, 2, 26⟩
#guard !nationalSchemeEffective true ⟨2025, 2, 27⟩
#guard nationalSchemeEffective false ⟨2026, 6, 1⟩
-- Art. 49(2): a national process started in January 2025 and finished in January 2026 is fine;
-- one finished in March 2026 or started in March 2025 is not.
#guard nationalProcessAllowed ⟨2025, 1, 15⟩ ⟨2026, 1, 20⟩
#guard nationalProcessAllowed ⟨2025, 1, 15⟩ ⟨2026, 2, 27⟩
#guard !nationalProcessAllowed ⟨2025, 1, 15⟩ ⟨2026, 3, 2⟩
#guard !nationalProcessAllowed ⟨2025, 3, 1⟩ ⟨2025, 12, 1⟩

/-! ## Standards (Arts. 3, 49(4)) -/

#guard standardsAllowed ⟨.cc2022, none, false, false⟩ ⟨2030, 1, 1⟩
-- Art. 3(2): CC 3.1 r5 on the last day of 2027, not on 1 January 2028.
#guard standardsAllowed ⟨.cc31r5, none, false, false⟩ ⟨2027, 12, 31⟩
#guard !standardsAllowed ⟨.cc31r5, none, false, false⟩ ⟨2028, 1, 1⟩
-- Art. 49(4): a review of a national certificate within two years may still use r5.
#guard standardsAllowed ⟨.cc31r5, none, false, true⟩ ⟨2028, 1, 1⟩
-- Art. 3(3): CC:2022 product claiming an r5 profile, until 31 December 2027.
#guard standardsAllowed ⟨.cc2022, some .cc31r5, false, false⟩ ⟨2027, 6, 1⟩
#guard !standardsAllowed ⟨.cc2022, some .cc31r5, false, false⟩ ⟨2028, 6, 1⟩
-- Art. 3(4): a tachograph card profile under CC 3.1 r4 required by Reg 2016/799.
#guard standardsAllowed ⟨.cc2022, some .cc31r1to4, true, false⟩ ⟨2029, 1, 1⟩
#guard !standardsAllowed ⟨.cc2022, some .cc31r1to4, false, false⟩ ⟨2026, 1, 1⟩
#guard !standardsAllowed ⟨.cc31r5, some .cc31r1to4, true, false⟩ ⟨2026, 1, 1⟩

/-! ## Assurance levels (Art. 4) -/

#guard AvaVan.v1.assurance = .substantial
#guard AvaVan.v2.assurance = .substantial
#guard AvaVan.v3.assurance = .high
#guard AvaVan.v5.assurance = .high
#guard levelConsistent .high .v4
#guard !levelConsistent .high .v2
#guard !levelConsistent .basic .v1
#guard levels = [.substantial, .high]
#guard eucc.adoptable

/-! ## AVA_VAN 4 or 5 (Art. 7(3), (4)) -/

-- A smart card in the Annex I technical domain at AVA_VAN 5.
#guard avaVanPermitted .v5 { domain := some .smartCards }
-- A remote QSCD under an Annex II profile at AVA_VAN 4.
#guard avaVanPermitted .v4 { annexIIProfile := true }
-- A router at AVA_VAN 4 with no domain or profile: only with the NCCA's approval.
#guard !avaVanPermitted .v4 {}
#guard !avaVanPermitted .v4 { inclusionUnlikely := true }
#guard avaVanPermitted .v4 { inclusionUnlikely := true, nccaApprovedException := true }
#guard avaVanPermitted .v3 {}

/-! ## Issuance (Arts. 5, 9, 21, 22) -/

/-- A firewall evaluated at AVA_VAN 2 under CC:2022, all conditions met. -/
def firewall : Application where
  avaVan := .v2
  withinAccreditation := true
  committed := commitments
  evaluationPassed := true
  reviewPassed := true
  reportsConsistent := true

#guard mayIssue firewall ⟨2025, 6, 2⟩
#guard firewall.level = .substantial
-- Art. 50: not before 27 February 2025.
#guard !mayIssue firewall ⟨2025, 1, 10⟩
-- Art. 9(2)(f): a missing commitment on the mark and label blocks issuance.
#guard !mayIssue { firewall with committed := commitments.erase .markRules } ⟨2025, 6, 2⟩
-- Art. 9(1)(e): reports inconsistent with the evidence.
#guard !mayIssue { firewall with reportsConsistent := false } ⟨2025, 6, 2⟩
-- Art. 5(3): a product series needs the body's permission.
#guard !mayIssue { firewall with productSeries := true } ⟨2025, 6, 2⟩
#guard mayIssue { firewall with productSeries := true, seriesAllowed := true } ⟨2025, 6, 2⟩
-- Art. 5(1)(b): a profile not covering the product's category.
#guard !mayIssue { firewall with basis := .profile true false } ⟨2025, 6, 2⟩

/-- A smart card at AVA_VAN 5 in the technical domain. -/
def smartCard : Application :=
  { firewall with avaVan := .v5, route := { domain := some .smartCards } }

-- Arts. 21, 22: "high" needs both authorisations.
#guard !mayIssue smartCard ⟨2025, 9, 1⟩
#guard !mayIssue { smartCard with bodyAuthorisedHigh := true } ⟨2025, 9, 1⟩
#guard mayIssue { smartCard with bodyAuthorisedHigh := true, itsefAuthorisedHigh := true }
  ⟨2025, 9, 1⟩
-- Art. 7(2): pending NCCA decision on not applying a state-of-the-art document.
/-- The smart card with both authorisations but a pending exception request. -/
def smartCardPending : Application :=
  { smartCard with
    bodyAuthorisedHigh := true
    itsefAuthorisedHigh := true
    route := { domain := some .smartCards, pendingNccaDecision := true } }

#guard !mayIssue smartCardPending ⟨2025, 9, 1⟩

/-! ## Validity and status (Arts. 12, 18, 30, 42) -/

#guard validityLawful 60 false
#guard !validityLawful 72 false
#guard validityLawful 72 true
#guard profileValidityLawful ⟨2032, 1, 1⟩ ⟨2035, 1, 1⟩

/-- A certificate issued on 2 June 2025 for five years, suspended on 3 March 2026 for 42 days. -/
def cert : Certificate := ⟨⟨2025, 6, 2⟩, 60, some (⟨2026, 3, 3⟩, 42), none⟩

#guard cert.expiry = ⟨2030, 6, 2⟩
#guard cert.status ⟨2025, 12, 1⟩ = .inForce
-- Art. 30(1): the suspension starts the day after the decision.
#guard cert.status ⟨2026, 3, 3⟩ = .inForce
#guard cert.status ⟨2026, 3, 4⟩ = .suspended
#guard cert.status ⟨2026, 4, 14⟩ = .suspended
#guard cert.status ⟨2026, 4, 15⟩ = .inForce
#guard !mayPromote cert ⟨2026, 3, 20⟩
#guard mayPromote cert ⟨2026, 5, 1⟩
-- Art. 12: expiry on 2 June 2030.
#guard cert.status ⟨2030, 6, 1⟩ = .inForce
#guard cert.status ⟨2030, 6, 2⟩ = .expired
-- Arts. 14, 42(1)(b): withdrawn in 2027.
#guard ({ cert with withdrawn := some ⟨2027, 1, 10⟩ } : Certificate).status ⟨2027, 2, 1⟩
  = .withdrawn
-- Art. 30(1), (6): 42 days is the cap; 90 days only with an NCCA extension; 400 days never.
#guard suspensionLawful ⟨2026, 3, 3⟩ 42 false
#guard !suspensionLawful ⟨2026, 3, 3⟩ 43 false
#guard suspensionLawful ⟨2026, 3, 3⟩ 90 true
#guard !suspensionLawful ⟨2026, 3, 3⟩ 400 true
#guard suspensionLastDay ⟨2026, 3, 3⟩ 42 = ⟨2026, 4, 14⟩

/-! ## Review and maintenance (Art. 13, Annex IV) -/

-- Annex IV.1(2)(a): a request on 1 October 2029 is within nine months of expiry.
#guard renewalReviewOpen cert ⟨2029, 10, 1⟩
#guard !renewalReviewOpen cert ⟨2029, 8, 1⟩
#guard reassessmentOutcomes true = [.confirm, .reissueExtended]
#guard ReviewOutcome.reissueExtended.withdrawsOld
#guard ReviewOutcome.reissueExtended.coverRemains
#guard !ReviewOutcome.withdraw.coverRemains
#guard !ChangeScale.minor.needsReevaluation
#guard ChangeScale.major.needsReevaluation
-- Annex IV.4(6): a patch applied on Thursday 4 June 2026 is reported by Thursday 11 June.
#guard patchStepDeadline [] ⟨2026, 6, 4⟩ = (⟨2026, 6, 11⟩ : Date).toDays
-- With Whit Monday 25 May 2026 as a holiday, a patch applied on Friday 22 May: 1 June.
#guard patchStepDeadline [⟨2026, 5, 25⟩] ⟨2026, 5, 22⟩ = (⟨2026, 6, 1⟩ : Date).toDays
#guard !PatchCase.outsideTarget.certificateChanges
#guard PatchCase.criticalVulnerability.certificateChanges

/-! ## Protection profiles and withdrawal (Arts. 14, 17, 20) -/

#guard ProfileCertifier.publicBody.may
#guard !(ProfileCertifier.body false).may
#guard withdrawer none = .issuingBody
#guard withdrawer (some (.body true)) = .approvingNcca
#guard withdrawer (some .publicBody) = .issuingBody
#guard withdrawalNotified = ["NCCA", "ENISA"]

/-! ## Mark and label (Art. 11, Annex IX) -/

/-- The label of the firewall certificate: body 1234, first issued 2025, number 17. -/
def label : Label := ⟨.substantial, .v2, "EUCC", 1234, 2025, 17, true, some 80⟩

#guard label.lawful .v2 2025
-- Wrong level for AVA_VAN 2.
#guard !({ label with level := .high } : Label).lawful .v2 2025
-- Annex IX point 3: 4 mm is too small.
#guard !({ label with heightTenthsMm := some 40 } : Label).lawful .v2 2025
-- Art. 11(4): QR code missing.
#guard !({ label with qrCode := false } : Label).lawful .v2 2025
-- Art. 11(2): software carries it in its documentation, a router on the product.
#guard placementLawful true false .softwareDocumentation
#guard !placementLawful true false .product
#guard placementLawful false true .dataPlate
#guard !placementLawful false true .packagingAndDocuments
#guard placementLawful false false .packagingAndDocuments

/-! ## Non-conformity and non-compliance (Arts. 28 to 30) -/

#guard remedyPeriodLawful 30
#guard !remedyPeriodLawful 31
#guard remedyDeadline ⟨2026, 1, 15⟩ 30 = ⟨2026, 2, 14⟩
#guard measuresAfterPeriod true false = [.review]
#guard measuresAfterPeriod false false = [.suspend, .withdraw]
#guard measuresAfterPeriod true true = [.withdraw]
#guard handledUnderChapterVI true

/-! ## Vulnerabilities (Arts. 35 to 39) -/

#guard (VulnerabilityFinding.mk false false true).path = .noReport
#guard (VulnerabilityFinding.mk true true false).path = .monitorResidual
#guard (VulnerabilityFinding.mk true false true).path = .remediate
#guard (VulnerabilityFinding.mk true false false).path = .withdraw
#guard (VulnerabilityFinding.mk true false true).reportRequired
#guard !nccaInformationLawful true
#guard mustRegister true true true
#guard !mustRegister false true true

/-! ## Retention, bodies and supervision (Arts. 8, 21, 22, 25, 40, 45, Annex VI) -/

#guard documentationUntil cert = ⟨2035, 6, 2⟩
#guard recordsUntil ⟨2027, 1, 10⟩ = ⟨2032, 1, 10⟩
#guard (AuthorisationAssessment.mk true 1 true false).grants
#guard !(AuthorisationAssessment.mk true 0 true false).grants
#guard (AuthorisationAssessment.mk false 0 true true).grants
#guard !(AuthorisationAssessment.mk true 2 false false).grants
#guard authorisationEndLawful ⟨2029, 1, 1⟩ ⟨2029, 3, 1⟩
#guard !authorisationEndLawful ⟨2030, 1, 1⟩ ⟨2029, 3, 1⟩
-- Art. 25(3): 120 certificates need at least 5 sampled (4.8 rounded up).
#guard samplingSufficient 5 120
#guard !samplingSufficient 4 120
#guard nextPeerAssessmentDue ⟨2025, 11, 3⟩ = ⟨2030, 11, 3⟩
#guard resultsReusable ⟨2021, 5, 1⟩ ⟨2026, 4, 30⟩
#guard !resultsReusable ⟨2021, 5, 1⟩ ⟨2026, 5, 2⟩
#guard teamValid [⟨"DE", 3⟩, ⟨"FR", 2⟩]
#guard !teamValid [⟨"DE", 3⟩, ⟨"DE", 4⟩]
#guard !teamValid [⟨"DE", 3⟩, ⟨"FR", 1⟩]
#guard !teamValid [⟨"DE", 5⟩]

/-! ## Mutual recognition (Art. 44) -/

/-- A third country meeting Art. 44(3) but not the extra conditions of Art. 44(4). -/
def country : ThirdCountry := ⟨true, true, true, true, true, true, false, false⟩

#guard country.mayCover .substantial
#guard !country.mayCover .high
#guard ({ country with publicHighAuthority := true, jointPeerMechanism := true } :
  ThirdCountry).mayCover .high
#guard !country.mayCover .basic

end EuLaw.Digital.EUCCTests
