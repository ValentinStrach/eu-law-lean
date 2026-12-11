import EuLawLean.Digital.CybersecurityAct

/-!
# Tests for Regulation (EU) 2019/881 (Cybersecurity Act)

Dates are checked against the Official Journal and the consolidated text 02019R0881-20250204.
Schemes, bodies and certification dates are illustrative. Holiday lists are empty (weekends
only) unless stated.
-/

namespace EuLaw.Digital.CybersecurityActTests

open EuLaw.Time EuLaw.Digital.CybersecurityAct
open EuLaw.Digital.CRA (Assurance)

/-! ## Timeline (Arts. 56(3), 68, 69) -/

#guard inForce = ⟨2019, 6, 27⟩
#guard appliesFrom "52" = ⟨2019, 6, 27⟩
#guard appliesFrom "63" = ⟨2021, 6, 28⟩
#guard appliesFrom "51a" = ⟨2025, 2, 4⟩
-- Art. 69(2): the complaint right did not yet apply on 27 June 2021, it did the next day.
#guard !applies "63" ⟨2021, 6, 27⟩
#guard applies "63" ⟨2021, 6, 28⟩
#guard applies "56" ⟨2019, 6, 27⟩
-- Managed security services: not covered in 2024, covered from 4 February 2025.
#guard Subject.managedSecurityService.coveredFrom = ⟨2025, 2, 4⟩
#guard Subject.product.coveredFrom = ⟨2019, 6, 27⟩
#guard Subject.managedSecurityService.objectivesArticle = "51a"
#guard Subject.service.minimumObjectives = 10
#guard Subject.managedSecurityService.minimumObjectives = 7

/-! ## ENISA (Arts. 3, 4) -/

#guard objectives.length = 7
#guard objectives.contains .certification
#guard (Mandate.mk true true true).respected
#guard !(Mandate.mk true false true).respected

/-! ## Evaluation activities (Art. 52) -/

-- A router evaluated at "substantial" with vulnerability review and functional tests.
def routerEval : Evaluation := ⟨[.vulnerabilityReview, .functionalTesting false], []⟩
#guard routerEval.meets .substantial
#guard !routerEval.meets .high
-- An HSM evaluated at "high" with state-of-the-art testing and penetration testing.
def hsmEval : Evaluation :=
  ⟨[.documentationReview, .vulnerabilityReview, .functionalTesting true, .penetrationTesting], []⟩
#guard hsmEval.meets .high
#guard hsmEval.meets .substantial
#guard hsmEval.meets .basic
-- Penetration testing not appropriate, replaced by an equivalent activity.
def cloudEval : Evaluation :=
  ⟨[.vulnerabilityReview, .functionalTesting true], [.penetrationTesting]⟩
#guard cloudEval.meets .high
-- Without the substitute, "high" is not reached.
#guard !(Evaluation.mk [.vulnerabilityReview, .functionalTesting true] []).meets .high
#guard threat .high = .significantSkills

/-! ## Self-assessment (Art. 53) -/

#guard selfAssessmentPermitted true .basic
#guard !selfAssessmentPermitted true .substantial
#guard !selfAssessmentPermitted false .basic
#guard statementCopyTo = [.ncca, .enisa]
#guard !mandatory false false
#guard mandatory true false

/-! ## Schemes (Art. 54) -/

-- A scheme for ICT products at "substantial" and "high", like a Common Criteria based scheme.
def productScheme : Scheme :=
  { subjects := [.product], levels := [.substantial, .high], specificCABRequirements := true,
    marks := true, peerAssessmentHigh := true, maxValidityMonths := 60,
    elements := unconditionalElements ++ [.assuranceLevels, .cabRequirements, .marksConditions,
      .peerAssessment] }
#guard productScheme.art54Complete
#guard productScheme.consistent
#guard productScheme.adoptable
#guard (requiredElements productScheme).length = 19
-- Without the marks element the scheme is incomplete.
def productSchemeNoMarks : Scheme :=
  { productScheme with elements := unconditionalElements ++ [.assuranceLevels, .cabRequirements,
      .peerAssessment] }
#guard !productSchemeNoMarks.art54Complete
-- A basic-level scheme for managed security services allowing self-assessment.
def mssScheme : Scheme :=
  { subjects := [.managedSecurityService], levels := [.basic], selfAssessment := true,
    maxValidityMonths := 36, elements := unconditionalElements ++ [.assuranceLevels] }
#guard mssScheme.adoptable
-- Self-assessment in a scheme with only "high": inconsistent with Art. 53(1).
def badScheme : Scheme := { mssScheme with levels := [.high] }
#guard !badScheme.consistent
-- A public-body-only scheme.
def publicScheme : Scheme := { productScheme with publicBodyOnly := true }
#guard presumptionUnderOtherLaw true true false
#guard presumptionUnderOtherLaw false false true
#guard !presumptionUnderOtherLaw false true true

/-! ## Who may issue (Art. 56) -/

def accreditedCab : IssuerFacts := { authorised := true }
def delegatedCab : IssuerFacts := { authorised := true, generalDelegation := true }
def approvedCab : IssuerFacts := { authorised := true, priorApproval := true }
-- A private accredited and authorised CAB issues "substantial".
#guard mayIssueCertificate productScheme .substantial (.cab false) accreditedCab
-- It issues "high" only with delegation or prior approval.
#guard !mayIssueCertificate productScheme .high (.cab false) accreditedCab
#guard mayIssueCertificate productScheme .high (.cab false) delegatedCab
#guard mayIssueCertificate productScheme .high (.cab false) approvedCab
-- Without authorisation under Art. 60(3), nothing.
#guard !mayIssueCertificate productScheme .substantial (.cab false) {}
-- Not accredited (Art. 60(1)): nothing.
#guard !mayIssueCertificate productScheme .substantial (.cab false) { authorised := true, accredited := false }
-- Level not in the scheme: "basic" cannot be certified under productScheme.
#guard !mayIssueCertificate productScheme .basic (.cab false) accreditedCab
-- The NCCA issues "high" but not "substantial" unless public-body-only.
#guard mayIssueCertificate productScheme .high .ncca {}
#guard !mayIssueCertificate productScheme .substantial .ncca {}
#guard mayIssueCertificate publicScheme .substantial .ncca {}
-- Public-body-only: a private CAB is excluded, a public accredited CAB may issue.
#guard !mayIssueCertificate publicScheme .substantial (.cab false) accreditedCab
#guard mayIssueCertificate publicScheme .substantial (.cab true) accreditedCab
-- The manufacturer issues a statement, never a certificate.
#guard !mayIssueCertificate mssScheme .basic .manufacturerOrProvider {}
#guard Attestation.statement.valid mssScheme {}
#guard !Attestation.statement.valid productScheme {}
#guard (Attestation.certificate .high .ncca).reaches .substantial
#guard !Attestation.statement.reaches .substantial
-- Cyber Resilience Act Art. 8(1): a "basic" requirement is lifted to "substantial".
#guard !Attestation.statement.reaches (EuLaw.Digital.CRA.requiredLevel .basic)

/-! ## Validity and supervision (Arts. 56(9), 57, 58) -/

#guard validityLawful productScheme 60
#guard !validityLawful productScheme 61
#guard certificateExpiry ⟨2025, 3, 1⟩ 60 = ⟨2030, 3, 1⟩
#guard certificateInForce ⟨2025, 3, 1⟩ 60 false ⟨2030, 2, 28⟩
#guard !certificateInForce ⟨2025, 3, 1⟩ 60 false ⟨2030, 3, 1⟩
#guard !certificateInForce ⟨2025, 3, 1⟩ 60 true ⟨2026, 1, 1⟩
#guard vulnerabilityChain (.cab false) = [.issuingCab, .ncca]
-- Art. 57: national scheme ceases on 1 January 2026; its certificate expiring in 2027 lives on.
#guard !nationalSchemeEffective true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩
#guard nationalSchemeEffective false ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩
#guard nationalCertificateValid ⟨2027, 3, 31⟩ ⟨2026, 6, 1⟩
#guard !mayIntroduceNationalScheme true
#guard nccaMayWithdraw (.cab false) .high
#guard !nccaMayWithdraw (.cab false) .substantial
#guard (Authority.mk true true true true).compliant
#guard !(Authority.mk true true false true).compliant
#guard (Authority.mk true false false true).compliant

/-! ## Peer review, accreditation, notification (Arts. 59 to 62) -/

#guard (PeerReview.mk 2 true).valid
#guard !(PeerReview.mk 1 true).valid
#guard nextPeerReviewDue ⟨2024, 10, 15⟩ = ⟨2029, 10, 15⟩
def accBody : EuLaw.InternalMarket.Accreditation.NationalBody := { id := 1 }
#guard accreditationLawful accBody 60
#guard !accreditationLawful accBody 72
-- A scheme in force on 27 February 2025: list published on 27 February 2026.
#guard listPublication ⟨2025, 2, 27⟩ = ⟨2026, 2, 27⟩
-- Late notification received Monday 2 March 2026: two months, ends Monday 4 May 2026
-- (2 May is a Saturday).
#guard Date.ofDays (amendmentPublicationDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 5, 4⟩
#guard Date.ofDays (removalPublicationDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 4, 2⟩
#guard eccgMemberValid 2
#guard !eccgMemberValid 3

/-! ## Preparation (Arts. 47 to 49, 56(3), 67) -/

def candidate : Candidate :=
  { requester := .commission, consulted := true, adHocGroup := true, eccgOpinion := none,
    scheme := productScheme }
#guard candidate.mayTransmit
#guard candidate.mayAdopt true
#guard !candidate.mayAdopt false
#guard !({ candidate with consulted := false } : Candidate).mayTransmit
#guard enisaMustPrepare .commission
#guard !enisaMustPrepare .eccg
#guard nextWorkProgrammeDue firstWorkProgrammeBy = ⟨2023, 6, 28⟩
#guard nextAssessmentDue firstAssessmentBy = ⟨2025, 12, 31⟩
-- Illustrative: a first scheme adopted on 31 January 2024.
#guard prioritySectorsAssessmentBy ⟨2024, 1, 31⟩ = ⟨2026, 1, 31⟩
#guard evaluationDue 0 = ⟨2024, 6, 28⟩
#guard evaluationDue 1 = ⟨2029, 6, 28⟩
#guard nextSchemeEvaluation ⟨2024, 1, 31⟩ = ⟨2029, 1, 31⟩

/-! ## Complaints, remedies, penalties (Arts. 63 to 65) -/

#guard complaintBody (.certificate .high (.cab false)) = .ncca
#guard complaintBody (.certificate .substantial (.cab false)) = .issuer
#guard complaintBody (.certificate .high .ncca) = .issuer
#guard complaintBody .statement = .ncca
#guard judicialRemedy .failureToAct true
#guard remedyCourts "DE" = "DE"
#guard (Penalties.mk true true true).compliant
#guard !(Penalties.mk true true false).compliant

end EuLaw.Digital.CybersecurityActTests
