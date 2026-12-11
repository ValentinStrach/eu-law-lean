import EuLawLean.Security.DefenceTransfers

/-!
# Tests for Directive 2009/43/EC (intra-EU transfers of defence-related products)

Realistic cases on Arts. 4 to 11, 13a, 17 to 19 and the amendments of Directive 2026/2383.
Member States are numeric codes (1 = France, 2 = Germany, 3 = Italy, 4 = Sweden).
-/

namespace EuLaw.Security.DefenceTransfersTests

open EuLaw.Time EuLaw.Security.DefenceTransfers

-- A national law that transposed every original ground (a) to (e).
def lawAllOriginal : NationalLaw :=
  { exempted := [.governmentOrArmedForces, .intergovernmentalOrganisation, .cooperativeProgramme,
                 .humanitarian, .repairMaintenanceExhibitionDemonstration] }

-- A national law that also transposed the 2026 grounds (aa) and (ba).
def lawWider : NationalLaw :=
  { exempted := [.governmentOrArmedForces, .unionBodyOrEDA, .certifiedSupplierAndRecipient] }

-- A national law with no exemption at all.
def lawNone : NationalLaw := { exempted := [] }

-- Commercial supplier in France sends ML4 missiles parts to a German company (no ground).
def plain : TransferFacts := { supplierState := 1, recipientState := 2 }

-- Transfer to the German armed forces.
def toArmedForces : TransferFacts := { supplierState := 1, recipientState := 2, recipientArmedForces := true }

-- Transfer to the European Defence Agency in Brussels (State code 5).
def toEDA : TransferFacts := { supplierState := 1, recipientState := 5, recipientUnionBody := true }

-- Transfer between two certified undertakings.
def certifiedPair : TransferFacts := { supplierState := 3, recipientState := 4, supplierCertified := true, recipientCertified := true }

-- Return of equipment for repair to a third-party workshop (not the originating supplier).
def repairThirdParty : TransferFacts := { supplierState := 2, recipientState := 3, purpose := .maintenanceRepair }

-- Return for repair to the originating supplier.
def repairOriginator : TransferFacts := { supplierState := 2, recipientState := 3, purpose := .maintenanceRepair, recipientIsOriginator := true }

-- Shipment for evaluation by a prospective buyer.
def evaluation : TransferFacts := { supplierState := 4, recipientState := 1, purpose := .evaluation }

-- Domestic movement (same Member State): not a transfer.
def domestic : TransferFacts := { supplierState := 2, recipientState := 2 }

-- Art. 3(2): a movement within one Member State is not a transfer.
#guard requiresPriorAuthorisation .original lawAllOriginal domestic == false
-- Art. 4(1): an ordinary commercial transfer needs prior authorisation in both versions.
#guard requiresPriorAuthorisation .original lawAllOriginal plain == true
#guard requiresPriorAuthorisation .amended2026 lawWider plain == true
-- Art. 4(2)(a): the State exempted transfers to armed forces.
#guard requiresPriorAuthorisation .original lawAllOriginal toArmedForces == false
-- Art. 4(2) "may": a State that chose no exemption still requires authorisation.
#guard requiresPriorAuthorisation .original lawNone toArmedForces == true
-- Art. 4(2)(aa): the EDA ground exists only after Directive 2026/2383.
#guard requiresPriorAuthorisation .original lawWider toEDA == true
#guard requiresPriorAuthorisation .amended2026 lawWider toEDA == false
-- Art. 4(2)(ba): certified supplier and recipient, amended version only.
#guard exempt .original lawWider certifiedPair == false
#guard exempt .amended2026 lawWider certifiedPair == true
-- Art. 4(2)(e): repair is a ground whoever the repairer is.
#guard exempt .original lawAllOriginal repairThirdParty == true
-- Art. 4(2)(e) does not cover evaluation (only demonstration and exhibition).
#guard exempt .original lawAllOriginal evaluation == false

-- Art. 5(2)(d): a general licence for repair is mandatory only towards the originating supplier.
#guard mandatoryGeneral .original repairThirdParty == []
#guard mandatoryGeneral .original repairOriginator == [.repairToOriginator]
-- Art. 5(2)(c): evaluation is covered by a mandatory general licence.
#guard mandatoryGeneral .original evaluation == [.demonstrationEvaluationExhibition]
-- Art. 5(2)(b) and (ba): certified pair, one case before and two after 2026/2383.
#guard mandatoryGeneral .original certifiedPair == [.certifiedRecipient]
#guard mandatoryGeneral .amended2026 certifiedPair == [.certifiedRecipient, .certifiedSupplierAndRecipient]
-- Art. 5(2a): a national general licence makes one available even outside Art. 5(2).
#guard generalAvailable .amended2026 { exempted := [], otherGeneralLicence := true } plain == true
#guard generalAvailable .amended2026 lawNone plain == false
#guard mustAllowOtherGeneralLicences .amended2026 == true
-- Art. 5(2), last subparagraph: the (ba) licence must cover the products of the (b) licence.
#guard baCoversB [.ml4, .ml10] [.ml4, .ml5, .ml10] == true
#guard baCoversB [.ml4, .ml10] [.ml4] == false
-- Art. 5(3): programme licence only to participating States, as necessary.
#guard programmeLicencePermitted true true == true
#guard programmeLicencePermitted false true == false
-- Art. 5a(3): no extra end-use certificate where the EDF grant agreement has a non-sharing clause.
#guard mayRequireAdditionalCommitment .amended2026 true == false
#guard mayRequireAdditionalCommitment .original true == true

-- Art. 4(8): non-sensitive components with a declaration of use: no export limitation.
#guard mayLimitComponentExport false true == false
#guard mayLimitComponentExport true true == true
-- Art. 4(9): withdrawal only on the listed grounds.
#guard mayWithdraw .nonCompliance == true
#guard mayWithdraw .other == false
-- Art. 4(4) as amended: a turnover threshold unrelated to export control capacity is barred.
#guard preconditionAllowed .amended2026 false == false
#guard preconditionAllowed .original false == true

-- Arts. 6 and 7: a multi-shipment request by a reliable supplier gets a global licence.
def multi : LicenceRequest := { singleTransfer := false }
#guard licenceGranted multi == .global
#guard licenceGranted { singleTransfer := true } == .individual
#guard licenceGranted { singleTransfer := false, supplierDoubtful := true } == .individual
#guard licenceGranted { singleTransfer := false, internationalObligations := true } == .individual
-- Art. 6(2): global licence granted on 15 March 2026 runs to 15 March 2029; renewed to 2032.
#guard globalExpiry ⟨2026, 3, 15⟩ == ⟨2029, 3, 15⟩
#guard globalRenewedExpiry (globalExpiry ⟨2026, 3, 15⟩) == ⟨2032, 3, 15⟩
-- Art. 6(2): a licence granted on 29 February 2028 expires on 28 February 2031.
#guard globalExpiry ⟨2028, 2, 29⟩ == ⟨2031, 2, 28⟩

-- Art. 8(3): complete records; end-use unknown need not be recorded.
def rec : TransferRecord := { description := true, quantityAndValue := true, dates := true, parties := true, endUseKnown := false, endUseRecorded := false, limitationProof := true }
#guard recordComplete rec == true
#guard recordComplete { rec with endUseKnown := true } == false
#guard recordComplete { rec with limitationProof := false } == false
-- Art. 8(4): transfer on 10 May 2026, national period 2 years: keep until 31 December 2029.
#guard retentionEnd ⟨2026, 5, 10⟩ 2 == ⟨2029, 12, 31⟩
-- Art. 8(4): national period 10 years prevails: 31 December 2036.
#guard retentionEnd ⟨2026, 5, 10⟩ 10 == ⟨2036, 12, 31⟩
-- Art. 8(2) and Art. 5(4): first use of a general licence must be notified.
#guard firstUseCompliant true false false false == false
#guard firstUseCompliant true true true true == true

-- Art. 9(1): suppliers certifiable only after Directive 2026/2383.
#guard certifiable .original .supplier == false
#guard certifiable .amended2026 .supplier == true
-- Art. 9(2): a firm without transaction screening is reliable only under the original text.
def crit : Criteria := { experience := true, industrialActivity := true, seniorExecutive := true, endUseCommitment := true, informationCommitment := true, complianceProgramme := true }
#guard reliable .original crit == true
#guard reliable .amended2026 crit == false
#guard reliable .amended2026 { crit with transactionScreening := true } == true
-- Art. 9(3): five-year certificate is lawful, five years and one day is not.
def cert : Certificate := { issued := ⟨2025, 1, 15⟩, validUntil := ⟨2030, 1, 15⟩ }
#guard validityLawful cert == true
#guard validityLawful { cert with validUntil := ⟨2030, 1, 16⟩ } == false
-- Art. 9(5): next check due by 15 January 2028, before the certificate expires.
#guard nextCheckDue ⟨2025, 1, 15⟩ == ⟨2028, 1, 15⟩
#guard decide (nextCheckDue cert.issued < cert.validUntil)
-- Art. 9(6): recognised in every Member State while valid; Art. 9(7) revoked: not recognised.
#guard recognised cert ⟨2027, 6, 1⟩ == true
#guard recognised cert ⟨2030, 2, 1⟩ == false
#guard recognised (afterReview .original cert { crit with seniorExecutive := false }) ⟨2027, 6, 1⟩ == false

-- Art. 10: export licence application for products with limits, consent from origin obtained.
#guard exportApplicationCompliant true true true true == true
#guard exportApplicationCompliant true false false false == false
#guard exportApplicationCompliant false false false false == true
-- Art. 11(1): no proof of export licence, no clearance.
#guard customsClearance true false == false
-- Art. 11(2): suspension from Monday 7 December 2026 (holiday on 25 December).
def susp : SuspensionFacts := { receivedUnderLicence := true, incorporated := true, informationIgnored := false, materialChange := true }
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]
-- 30 working days end on Wednesday 20 January 2027.
#guard Date.ofDays (suspensionLimit hol ⟨2026, 12, 7⟩) == ⟨2027, 1, 20⟩
#guard suspensionLawful hol susp ⟨2026, 12, 7⟩ (Date.toDays ⟨2027, 1, 20⟩) == true
#guard suspensionLawful hol susp ⟨2026, 12, 7⟩ (Date.toDays ⟨2027, 1, 21⟩) == false
#guard suspensionLawful hol { susp with incorporated := false } ⟨2026, 12, 7⟩ (Date.toDays ⟨2026, 12, 10⟩) == false
-- Art. 11(3): designated customs offices only.
#guard officeAllowed (some [10, 11]) 12 == false
#guard officeAllowed none 12 == true

-- Art. 13a(2): second period from 26 July 2024; report by 26 October 2028, opposition by 26 April 2029.
#guard delegationStart 1 == ⟨2024, 7, 26⟩
#guard delegationReportDue 1 == ⟨2028, 10, 26⟩
#guard extensionOppositionDue 1 == ⟨2029, 4, 26⟩
-- Art. 13a(6): act notified 18 November 2025, extended period: objection period ends 18 April 2026.
#guard objectionPeriodEnd ⟨2025, 11, 18⟩ true == ⟨2026, 4, 18⟩
#guard delegatedActCleared ⟨2025, 11, 18⟩ false false none == some ⟨2026, 2, 18⟩
#guard delegatedActCleared ⟨2025, 11, 18⟩ false false (some ⟨2026, 1, 9⟩) == some ⟨2026, 1, 9⟩
#guard delegatedActCleared ⟨2025, 11, 18⟩ false true none == none
-- Art. 13: the 2026 Annex keeps the 22 categories of the Common Military List.
#guard annexMatchesCML allCategories allCategories == true
#guard annexMatchesCML [.ml1] allCategories == false

-- Art. 15: suspension only after a verification request and persisting doubts.
#guard safeguardSuspensionAllowed true true == true
#guard safeguardSuspensionAllowed true false == false
-- Art. 16: penalties for false declarations under Art. 10.
#guard penaltyRequired .falseInfoArt10 == true

-- Arts. 17 to 19 and Directive 2026/2383.
#guard inForce == ⟨2009, 6, 30⟩
#guard reviewDeadlines .amended2026 == [⟨2031, 1, 1⟩]
#guard amendingInForce == ⟨2026, 11, 23⟩
-- Version in force for a State applying its measures on 24 February 2028.
#guard versionAt ⟨2028, 2, 24⟩ ⟨2026, 12, 11⟩ == .original
#guard versionAt ⟨2028, 2, 24⟩ ⟨2028, 2, 24⟩ == .amended2026

end EuLaw.Security.DefenceTransfersTests
