import EuLawLean.InternalMarket.Standardisation

/-!
# Regulation (EU) No 1025/2012 on European standardisation: tests

Realistic cases run through `EuLaw.InternalMarket.Standardisation`: classification of CEN,
Cenelec, ETSI, ISO and consortium documents, the ETSI governance reform of Regulation 2022/2480,
the one-month acceptance deadline of Art. 10(3) counted with Regulation 1182/71, formal
objections and their committee procedures, the facts of Public.Resource.Org (C-588/21 P), ICT
specification identification, Annex III stakeholder organisations and lump-sum payment.
-/

namespace EuLaw.InternalMarket.StandardisationTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.InternalMarket.Standardisation
open EuLaw.Institutions (Ballot Vote)

/-! ## Definitions (Art. 2, Annex I) -/

-- Annex I: CEN, Cenelec and ETSI, and nothing else.
#guard ESO.all.length = 3
#guard ESO.fullName .cenelec = "European Committee for Electrotechnical Standardisation"

-- Art. 2(1)(c): a CEN standard on toy safety adopted on a Commission request under the Toy
-- Safety Directive is a harmonised standard (the standards in Public.Resource.Org).
def toySafetyEN : Document :=
  { content := { productCharacteristics := true }, adoptedBy := .eso .cen, commissionRequest := true, forHarmonisationLegislation := true }
#guard toySafetyEN.kind = .harmonisedStandard
#guard toySafetyEN.kind.isEuropeanStandard

-- Art. 2(1)(b): the same EN without a Commission request is a European standard only.
def voluntaryEN : Document := { toySafetyEN with commissionRequest := false }
#guard voluntaryEN.kind = .europeanStandard

-- Art. 2(1)(c): a Commission request for a policy outside harmonisation legislation does not
-- make the standard harmonised.
def policyEN : Document := { toySafetyEN with forHarmonisationLegislation := false }
#guard policyEN.kind = .europeanStandard

-- Art. 2(2): an ETSI Technical Specification (not adopted as a European standard) is a
-- European standardisation deliverable, not a standard.
def etsiTS : Document :=
  { content := { productCharacteristics := true }, ict := true, adoptedBy := .eso .etsi, asEuropeanStandard := false }
#guard etsiTS.kind = .europeanDeliverable
#guard !etsiTS.kind.isStandard
#guard etsiTS.isICTTechnicalSpecification

-- Art. 2(1)(a), (9): an ISO standard is an international standard.
def isoStandard : Document := { content := { productionMethods := true }, adoptedBy := .international .iso }
#guard isoStandard.kind = .internationalStandard

-- Art. 2(1)(d), (10), Art. 27: a standard of a notified national body (DIN, AFNOR) is a
-- national standard; a national body not notified is not a national standardisation body.
def dinStandard : Document := { content := { serviceCharacteristics := true }, adoptedBy := .national true }
#guard dinStandard.kind = .nationalStandard
#guard ({ dinStandard with adoptedBy := .national false } : Document).kind = .otherSpecification

-- Art. 2(1): a specification made compulsory is not a standard.
#guard ({ toySafetyEN with compulsory := true } : Document).kind = .otherSpecification

-- Art. 2(4): a document laying down none of the matters of points (a) to (d) is not a
-- technical specification.
#guard ({ content := {}, adoptedBy := .eso .cen } : Document).kind = .notASpecification

-- Art. 2(4)(d): methods for assessing construction products (the aggregates standard in James
-- Elliott, C-613/14).
def aggregatesEN : Document :=
  { content := { constructionAssessment := true }, adoptedBy := .eso .cen, commissionRequest := true, forHarmonisationLegislation := true }
#guard aggregatesEN.kind = .harmonisedStandard

/-! ## Transparency (Arts. 3 and 4) -/

-- Art. 3(1): an identical transposition of an EN is left out of the work programme.
#guard !inWorkProgramme true
-- Art. 3(4): notification on the day of publication is in time, the day after is late.
#guard workProgrammeNotifiedInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩
#guard !workProgrammeNotifiedInTime ⟨2026, 1, 16⟩ ⟨2026, 1, 15⟩

-- Art. 3(6): while CEN prepares a harmonised standard, a national body may not publish a
-- divergent national standard; one completely in line may be published.
#guard !({ harmonisationUnderway := true, existingHarmonised := true, completelyInLine := false } : NationalStandardProject).mayPublish
#guard ({ harmonisationUnderway := true, existingHarmonised := true } : NationalStandardProject).mayPublish
#guard !({ harmonisationUnderway := true, prejudicesHarmonisation := true } : NationalStandardProject).mayPublish
#guard ({ harmonisationUnderway := false, prejudicesHarmonisation := true } : NationalStandardProject).mayPublish
-- Art. 3(6): conflicting national standards are withdrawn once the reasonable deadline passes.
#guard mustBeWithdrawn true true true
#guard !mustBeWithdrawn true true false

-- Art. 4(2): comments received on 15 September 2026 must be answered by 15 December 2026.
#guard Date.ofDays (commentReplyDeadline [] ⟨2026, 9, 15⟩) = ⟨2026, 12, 15⟩

/-! ## Annex III stakeholder organisations -/

-- Annex III point 2: a consumer organisation mandated in 20 Member States (as ANEC).
def consumerOrg : StakeholderOrg := { category := .consumers, mandatingMemberStates := 20 }
#guard consumerOrg.eligible
-- Annex III point 2(c): 17 of 27 Member States is short of two thirds; 18 is enough.
#guard !({ consumerOrg with mandatingMemberStates := 17 } : StakeholderOrg).eligible
#guard ({ consumerOrg with mandatingMemberStates := 18 } : StakeholderOrg).eligible
-- Annex III point 2(a): a consumer organisation funded by industry is not independent.
#guard !({ consumerOrg with independent := false } : StakeholderOrg).eligible
-- Annex III point 1: an SME organisation backed by business associations is eligible.
#guard ({ category := .sme, independent := false, mandatingMemberStates := 22 } : StakeholderOrg).eligible
-- Annex III point 3(a): a governmental body is never eligible.
#guard !({ category := .environment, nonGovernmental := false, mandatingMemberStates := 27 } : StakeholderOrg).eligible

/-! ## Standardisation requests (Arts. 8 and 10) -/

-- Art. 8(2): an urgent request may be issued without prior indication.
#guard requestProgrammed false true
#guard !requestProgrammed false false

-- Art. 10(2a): an ESO in which industry members vote on the adoption of standards (the
-- situation at ETSI before its 2023 reform).
def directMembership : Governance := { adoptionByNSBs := false }
-- Art. 10(1), Regulation 2022/2480 Art. 2: before 9 July 2023 the proviso did not apply.
#guard mayRequest ⟨2023, 7, 8⟩ directMembership
#guard !mayRequest ⟨2023, 7, 9⟩ directMembership
#guard mayRequest ⟨2026, 12, 11⟩ {}

-- Art. 10(3): a request received on Thursday 30 April 2026 must be answered by Monday 1 June
-- 2026 (30 May is a Saturday, Regulation 1182/71 Art. 3(4)).
#guard Date.ofDays (acceptanceDeadline [] ⟨2026, 4, 30⟩) = ⟨2026, 6, 1⟩
-- Art. 10(3), 1182/71 Art. 3(2)(c): received 31 March 2026, the month ends on 30 April 2026.
#guard Date.ofDays (acceptanceDeadline [] ⟨2026, 3, 31⟩) = ⟨2026, 4, 30⟩
-- Art. 10(3): received 9 January 2026, deadline Monday 9 February 2026.
#guard Date.ofDays (acceptanceDeadline [] ⟨2026, 1, 9⟩) = ⟨2026, 2, 9⟩
#guard acceptedInTime [] ⟨2026, 1, 9⟩ ⟨2026, 2, 9⟩
#guard !acceptedInTime [] ⟨2026, 1, 9⟩ ⟨2026, 2, 10⟩

-- Art. 10(4): acceptance received on 6 February 2026; with Easter Monday 6 April 2026 as a
-- holiday, the Commission must inform on the grant by 7 April 2026.
#guard Date.ofDays (grantInformationDeadline [] ⟨2026, 2, 6⟩) = ⟨2026, 4, 6⟩
#guard Date.ofDays (grantInformationDeadline [⟨2026, 4, 6⟩] ⟨2026, 2, 6⟩) = ⟨2026, 4, 7⟩

-- Art. 10(6): a harmonised standard that satisfies the requirements is published.
#guard mustPublishReference .harmonised ⟨2020, 1, 1⟩ true
-- Art. 10(7): a GPSR standard only from 13 December 2024.
#guard !mustPublishReference .gpsr ⟨2024, 12, 12⟩ true
#guard mustPublishReference .gpsr ⟨2024, 12, 13⟩ true

/-! ## Formal objections (Art. 11) and committee procedures (Art. 22) -/

-- Art. 11(1): a Member State objects to a published harmonised standard.
#guard objectionAdmissible .memberState .harmonised ⟨2026, 3, 1⟩ false
-- Art. 11(1): a manufacturer cannot raise a formal objection.
#guard !objectionAdmissible .other .harmonised ⟨2026, 3, 1⟩ false
-- Art. 28 second paragraph: not where the Union act has its own objection procedure.
#guard !objectionAdmissible .memberState .harmonised ⟨2026, 3, 1⟩ true
-- Art. 11(1) as amended by the GPSR: objections to GPSR standards from 13 December 2024.
#guard !objectionAdmissible .europeanParliament .gpsr ⟨2024, 6, 1⟩ false
#guard objectionAdmissible .europeanParliament .gpsr ⟨2025, 6, 1⟩ false

-- Art. 11(1)(a), (b): outcomes.
#guard art11Decision .notPublished .partlyDeficient = .publishWithRestriction
#guard art11Decision .published .deficient = .withdraw
#guard art11Decision .publishedWithRestriction .satisfies = .maintain
#guard (art11Decision .published .deficient).procedure = .examination
#guard (art11Decision .notPublished .deficient).procedure = .advisory

-- Art. 22(2), (3): 27 members all voting against.
def allAgainst : Ballot := List.replicate 27 (100, Vote.against)
def allInFavour : Ballot := List.replicate 27 (100, Vote.inFavour)
-- Art. 11(4): in the advisory procedure the Commission may still decide not to publish.
#guard CommitteeProcedure.outcome .advisory {} allAgainst none = .mayAdopt
-- Art. 11(5): a withdrawal rejected by a qualified majority in the examination committee
-- cannot be adopted.
#guard CommitteeProcedure.outcome .examination {} allAgainst none = .cannotAdopt
#guard CommitteeProcedure.outcome .examination {} allInFavour none = .mustAdopt
-- Art. 10(2): standardisation requests by the examination procedure.
#guard requestProcedure = .examination

/-! ## Access to harmonised standards (Public.Resource.Org, C-588/21 P) -/

#guard EuLaw.Institutions.AccessToDocuments.decision (standardAccessRequest .published) = .fullAccess
#guard EuLaw.Institutions.AccessToDocuments.decision (standardAccessRequest .publishedWithRestriction) = .fullAccess
#guard EuLaw.Institutions.AccessToDocuments.decision (standardAccessRequest .notPublished) = .refusal

/-! ## ICT technical specifications (Art. 13, Annex II) -/

-- Art. 13(1): a specification of a non-profit consortium (as W3C or OASIS) meeting Annex II.
def consortiumSpec : Document :=
  { content := { productCharacteristics := true }, ict := true, adoptedBy := .other true }
#guard mayIdentify consortiumSpec {}
-- Annex II point 4(c): without (F)RAND licensing of essential IPR it cannot be identified.
#guard !mayIdentify consortiumSpec { frand := false }
-- Annex II point 3: a for-profit developer is excluded.
#guard !mayIdentify { consortiumSpec with adoptedBy := .other false } {}
-- Annex II point 3: an ETSI deliverable cannot be identified under Art. 13.
#guard !mayIdentify etsiTS {}
-- Art. 2(5): a non-ICT specification cannot be identified.
#guard !mayIdentify { consortiumSpec with ict := false } {}
-- Art. 13(2): a withdrawn specification can only lose its identification.
#guard !art13Permitted .withdrawn .identifyModified
#guard art13Permitted .modified .identifyModified
-- Art. 14: identified specifications are common technical specifications.
#guard commonTechnicalSpecification true

/-! ## Financing (Arts. 15 to 17) -/

-- Art. 15(2)(a): a national body is financed only for activities undertaken jointly with ESOs.
#guard !(Recipient.nsb false).eligibleFor .translation
#guard (Recipient.nsb true).eligibleFor .translation
-- Art. 15(2)(b): a university entrusted with contributing to development, with CEN.
#guard (Recipient.otherBody true true).eligibleFor .developRevise
#guard !(Recipient.otherBody false true).eligibleFor .developRevise
#guard (Recipient.otherBody false true).eligibleFor .preliminaryWork
-- Art. 16: an Annex III organisation is financed for participation in the technical work.
#guard (Recipient.stakeholderOrg true).eligibleForStakeholder .technicalWork
#guard !(Recipient.eso).eligibleForStakeholder .technicalWork
-- Art. 17(1): ESOs get grants without a call; other bodies after a call or by contract.
#guard Recipient.eso.formAllowed .grantWithoutCall
#guard !(Recipient.otherBody true true).formAllowed .grantWithoutCall
#guard (Recipient.otherBody true true).formAllowed .grantAfterCall
-- Art. 17(4): lump sums for development, unless duly justified.
#guard lumpSumRequired .developRevise false
#guard !lumpSumRequired .developRevise true
#guard !lumpSumRequired .translation false
-- Art. 17(4)(a): requested deadline 30 June 2026; adoption on 29 June is paid, on 1 July not.
#guard lumpSumPayable .developRevise (some ⟨2026, 6, 29⟩) ⟨2026, 6, 30⟩ true
#guard !lumpSumPayable .developRevise (some ⟨2026, 7, 1⟩) ⟨2026, 6, 30⟩ true
#guard !lumpSumPayable .developRevise none ⟨2026, 6, 30⟩ true
-- Art. 17(4)(b): no payment without representation of SMEs and societal stakeholders.
#guard !lumpSumPayable .developRevise (some ⟨2026, 6, 29⟩) ⟨2026, 6, 30⟩ false

/-! ## Delegation, reports and dates (Arts. 21, 24, 30) -/

-- Art. 21(2): on 11 December 2026 the delegation is in its third period, ending in 2027.
#guard delegationPeriod ⟨2026, 12, 11⟩ = 2
#guard delegationPeriodLastYear ⟨2026, 12, 11⟩ = 2027
#guard delegationPeriodLastYear ⟨2013, 1, 1⟩ = 2017
-- Art. 21(5): a delegated act notified on 2 March 2026; two months end on Monday 4 May 2026
-- (2 May is a Saturday), four months on 2 July 2026.
#guard Date.ofDays (objectionPeriodEnd [] ⟨2026, 3, 2⟩ false) = ⟨2026, 5, 4⟩
#guard Date.ofDays (objectionPeriodEnd [] ⟨2026, 3, 2⟩ true) = ⟨2026, 7, 2⟩
-- Art. 24(3): reports due by 31 December 2015, 2020 and 2025.
#guard commissionReportDue 2 = ⟨2025, 12, 31⟩
-- Art. 30: in force on 4 December 2012.
#guard inForce = ⟨2012, 12, 4⟩

end EuLaw.InternalMarket.StandardisationTests
