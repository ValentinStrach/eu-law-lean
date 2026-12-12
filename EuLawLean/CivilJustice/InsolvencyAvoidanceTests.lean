import EuLawLean.CivilJustice.InsolvencyAvoidance

/-! # Directive 2026/799: avoidance actions against transfers made before insolvency -/

namespace EuLaw.CivilJustice.InsolvencyAvoidance.Tests

open EuLaw.Time

/-- Art. 7(1) and Art. 55(2): assume the national implementing law has applied since 2028.
    A request on 31 May 2030 leads to opening on 4 June. -/
private def filing : Event := ⟨⟨2030, 5, 31⟩, 2⟩
private def opening : Event := ⟨⟨2030, 6, 4⟩, 4⟩
private def caseFile : Proceeding := {
  kind := .collectiveInsolvency, debtor := .ordinary, trigger := .request filing,
  opening := opening, nationalStart := some ⟨2028, 1, 1⟩ }

/-- Art. 7: an insolvent business gives a supplier collateral it did not owe. -/
private def security (e : Event) : Act := {
  perfection := .ordinary e, deliberateBehaviourWithLegalEffects := true,
  harmsGeneralBodyOfCreditors := true, benefit := .otherSatisfactionOrSecurity,
  debtorUnableToPayAsDue := true }

#guard entryIntoForce == ⟨2026, 4, 21⟩ && transpositionDeadline == ⟨2029, 1, 22⟩

-- Art. 7(1)(a): three calendar months back from 31 May reaches the last day of February.
private def februarySecurity := security ⟨⟨2030, 2, 28⟩, 0⟩
#guard requiredGround caseFile februarySecurity .preference
#guard !requiredGround caseFile (security ⟨⟨2030, 2, 27⟩, 0⟩) .preference
#guard !requiredGround caseFile { februarySecurity with debtorUnableToPayAsDue := false } .preference

-- Art. 7(1)(b): the post-request period does not require inability to pay. Distinguish a
-- transfer on the same day before filing, one after filing, and a transfer at opening.
private def otherwiseSolvent (e : Event) := { security e with debtorUnableToPayAsDue := false }
#guard !requiredGround caseFile (otherwiseSolvent { filing with orderOnDay := 1 }) .preference
#guard requiredGround caseFile (otherwiseSolvent { filing with orderOnDay := 3 }) .preference
#guard requiredGround caseFile (otherwiseSolvent { opening with orderOnDay := 3 }) .preference
#guard !requiredGround caseFile (otherwiseSolvent opening) .preference
-- Without a request, Arts. 7 and 8 refer to the date of the resolution on both sides.
private def resolutionCase := { caseFile with trigger := .resolutionWithoutRequest filing }
#guard !requiredGround resolutionCase (security { filing with orderOnDay := 1 }) .preference
#guard !requiredGround resolutionCase (otherwiseSolvent { filing with orderOnDay := 3 }) .preference
#guard requiredGround resolutionCase (security ⟨⟨2030, 5, 30⟩, 0⟩) .preference
#guard requiredGround resolutionCase (otherwiseSolvent ⟨⟨2030, 6, 1⟩, 0⟩) .preference

-- Arts. 3(3)(a) and 7(2): a due supplier debt paid as owed requires knowledge. The latest
-- qualifying relationship date supplied here is exactly three months before perfection.
private def ordinaryPayment : Act := { februarySecurity with benefit := .dueClaimAsOwed }
private def insiderPayment : Act := { ordinaryPayment with relatedOn := [⟨2029, 11, 28⟩] }
#guard !requiredGround caseFile ordinaryPayment .preference
#guard requiredGround caseFile insiderPayment .preference
#guard !requiredGround caseFile { ordinaryPayment with relatedOn := [⟨2029, 11, 27⟩] } .preference
#guard !requiredGround caseFile { insiderPayment with preferencePresumptionRebutted := true } .preference
#guard requiredGround caseFile { ordinaryPayment with creditorKnewInability := true } .preference
#guard !requiredGround caseFile { ordinaryPayment with creditorKnewFilingOrResolution := true } .preference
-- The operative filing on 31 May is still in the future. A separate application already
-- pending and known to the creditor at payment on 5 May can supply actual knowledge even
-- if later withdrawn. The same application learned of only after payment supplies none.
private def mayPayment := { ordinaryPayment with perfection := .ordinary ⟨⟨2030, 5, 5⟩, 2⟩ }
#guard !requiredGround caseFile mayPayment .preference
#guard requiredGround caseFile { mayPayment with
    otherFilingKnownAtPerfection := some (.request ⟨⟨2030, 5, 4⟩, 0⟩) } .preference
-- A future petition cannot establish earlier knowledge, even if supplied by mistake.
#guard !requiredGround caseFile { mayPayment with
    otherFilingKnownAtPerfection := some (.request ⟨⟨2030, 5, 5⟩, 3⟩) } .preference
#guard requiredGround caseFile { ordinaryPayment with
    perfection := .ordinary { filing with orderOnDay := 3 },
    debtorUnableToPayAsDue := false, creditorKnewFilingOrResolution := true } .preference

-- Art. 7(3): five exclusions, including the national option for social security claims.
#guard !requiredGround caseFile { februarySecurity with exclusions := {
    directFairExchangeBenefitingEstate := true } } .preference
#guard !requiredGround caseFile { februarySecurity with exclusions := {
    billOrChequeWithLossOfRecourse := true } } .preference
#guard !requiredGround caseFile { februarySecurity with exclusions := {
    protectedBySettlementOrCollateralDirectives := true } } .preference
#guard !requiredGround caseFile { februarySecurity with exclusions := {
    coveredMarketNettingOrSupportingAct := true } } .preference
private def socialSecurity : Act := { februarySecurity with
  exclusions := { satisfiesOrSecuresSocialSecurityClaim := true } }
#guard requiredGround caseFile socialSecurity .preference
#guard !requiredGround { caseFile with protectsSocialSecurityClaims := true } socialSecurity .preference

-- Art. 8: the debtor gives away valuable stock. The twelve-month boundary is included;
-- knowledge and inability to pay are unnecessary. A symbolic gift is excluded from Art. 8.
private def gift (d : Date) : Act := {
  perfection := .ordinary ⟨d, 0⟩, deliberateBehaviourWithLegalEffects := true, harmsGeneralBodyOfCreditors := true,
  debtorActForNoOrManifestlyInadequateConsideration := true }
#guard requiredGround caseFile (gift ⟨2029, 5, 31⟩) .inadequateConsideration
#guard !requiredGround caseFile (gift ⟨2029, 5, 30⟩) .inadequateConsideration
#guard requiredGround caseFile (gift ⟨2030, 6, 1⟩) .inadequateConsideration
#guard !requiredGround caseFile { gift ⟨2030, 5, 1⟩ with symbolicGiftOrDonation := true } .inadequateConsideration

-- Art. 8 counts a gift before or after *submission* of a request on the filing day;
-- neither time counts on the date of a resolution without a request.
private def filingDayGift (position : Nat) : Act :=
  { gift filing.date with perfection := .ordinary { filing with orderOnDay := position } }
#guard requiredGround caseFile (filingDayGift 1) .inadequateConsideration
#guard requiredGround caseFile (filingDayGift 3) .inadequateConsideration
#guard !requiredGround resolutionCase (filingDayGift 1) .inadequateConsideration
#guard !requiredGround resolutionCase (filingDayGift 3) .inadequateConsideration

-- Art. 9: two-year boundary. The debtor's intent and the other party's knowledge must
-- both be established. Proved knowledge survives rebuttal of the relationship presumption.
private def intentional (d : Date) : Act := { gift d with
  debtorIntentionallyCausedDetriment := true, counterpartyKnewIntent := true }
-- Art. 9(a) distinguishes "prior to the submission" from "after the date of submission".
private def filingDayFraud (position : Nat) : Act :=
  { intentional filing.date with perfection := .ordinary { filing with orderOnDay := position } }
#guard requiredGround caseFile (filingDayFraud 1) .intentionalDetriment
#guard !requiredGround caseFile (filingDayFraud 3) .intentionalDetriment
#guard !requiredGround resolutionCase (filingDayFraud 1) .intentionalDetriment
#guard !requiredGround resolutionCase (filingDayFraud 3) .intentionalDetriment
#guard requiredGround resolutionCase (intentional ⟨2030, 6, 1⟩) .intentionalDetriment
#guard requiredGround caseFile (intentional ⟨2030, 6, 1⟩) .intentionalDetriment
#guard requiredGround caseFile (intentional ⟨2028, 5, 31⟩) .intentionalDetriment
#guard !requiredGround caseFile (intentional ⟨2028, 5, 30⟩) .intentionalDetriment
#guard !requiredGround caseFile { intentional ⟨2029, 5, 31⟩ with debtorIntentionallyCausedDetriment := false } .intentionalDetriment
private def insiderTransfer : Act := { intentional ⟨2029, 5, 31⟩ with
  counterpartyKnewIntent := false, relatedOn := [⟨2029, 5, 31⟩] }
#guard requiredGround caseFile insiderTransfer .intentionalDetriment
#guard !requiredGround caseFile { insiderTransfer with intentPresumptionRebutted := true } .intentionalDetriment
#guard requiredGround caseFile { insiderTransfer with intentPresumptionRebutted := true, counterpartyKnewIntent := true } .intentionalDetriment
#guard requiredGround caseFile insiderTransfer .inadequateConsideration
#guard !requiredGround caseFile insiderTransfer .preference

-- Arts. 7(3)(d) and 9: exercising the social-security preference exception does not
-- itself answer a separately proved allegation of intentional detriment.
private def fraudulentSecurity := { socialSecurity with
  debtorIntentionallyCausedDetriment := true, counterpartyKnewIntent := true }
#guard !requiredGround { caseFile with protectsSocialSecurityClaims := true } fraudulentSecurity .preference
#guard requiredGround { caseFile with protectsSocialSecurityClaims := true } fraudulentSecurity .intentionalDetriment

-- Art. 6 and Art. 55(2): the choice to use the earlier pre-registration date can put an act
-- outside the national implementing period. The start of that period is inclusive.
private def registeredAct : Act := { gift ⟨2030, 5, 2⟩ with
  perfection := .conditionalOnEntry ⟨⟨2030, 5, 2⟩, 2⟩ ⟨⟨2030, 4, 30⟩, 1⟩ }
private def nationalStartCase := { caseFile with nationalStart := some ⟨2030, 5, 2⟩ }
#guard requiredGround nationalStartCase registeredAct .inadequateConsideration
#guard !requiredGround { nationalStartCase with usesPreRegistrationPerfection := true } registeredAct .inadequateConsideration
#guard !requiredGround { caseFile with nationalStart := none } registeredAct .inadequateConsideration
#guard !requiredGround caseFile { registeredAct with harmsGeneralBodyOfCreditors := false } .inadequateConsideration

-- Art. 1(2)-(4): no Title II minimum in preventive or interim proceedings or where the
-- debtor is a consumer, public body or excluded financial institution.
#guard !requiredGround { caseFile with kind := .preventiveRestructuring } februarySecurity .preference
#guard !requiredGround { caseFile with kind := .interim } februarySecurity .preference
#guard !requiredGround { caseFile with debtor := .nonEntrepreneurNaturalPerson } februarySecurity .preference
#guard !requiredGround { caseFile with debtor := .publicBody } februarySecurity .preference
#guard !requiredGround { caseFile with debtor := .excludedFinancialInstitution } februarySecurity .preference
private def comparable := { caseFile with debtor := .financialEntityUnderComparableArrangements }
#guard requiredGround comparable februarySecurity .preference
#guard !requiredGround { comparable with excludesComparableFinancialEntities := true } februarySecurity .preference

end EuLaw.CivilJustice.InsolvencyAvoidance.Tests
