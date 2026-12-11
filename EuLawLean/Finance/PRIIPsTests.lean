import EuLawLean.Finance.PRIIPs

/-!
# Tests for the PRIIPs module (Regulation (EU) No 1286/2014, consolidated 9 January 2024)

Realistic cases: scope of a structured note, a unit-linked policy, a term life policy, a
savings account and a structured deposit; the end of the UCITS exemption; the layout of a KID
with and without the comprehension alert; provision by phone and online; product intervention
notices; fines for a bank, a small distributor and an individual adviser; ESAP metadata.
-/

namespace EuLaw.Finance.PRIIPs.Tests

open EuLaw.Time EuLaw.Finance.PRIIPs

/-! ## Scope (Arts. 2 and 4) -/

-- Test fixtures (Art. 4(1) to (3)).
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def structuredNote : Product := ⟨.other, true, false, false, false⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def unitLinked : Product := ⟨.other, false, true, true, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def termLife : Product := ⟨.deathOrIncapacityOnly, false, true, false, false⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def savingsAccount : Product := ⟨.deposit false, false, false, false, false⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def structuredDeposit : Product := ⟨.deposit true, true, false, false, false⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def personalPension : Product := ⟨.recognisedPension, false, true, true, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def plainShare : Product := ⟨.other, false, false, false, false⟩

-- A note linked to the EURO STOXX 50 is a PRIP and in scope.
#guard structuredNote.isPRIP && structuredNote.inScope
-- A unit-linked life policy with a surrender value is an IBIP and in scope.
#guard unitLinked.isIBIP && unitLinked.inScope
-- A pure term life policy: excluded by Art. 2(2)(b).
#guard !termLife.inScope
-- A savings account is excluded, a structured deposit is not (Art. 2(2)(c)).
#guard !savingsAccount.inScope
#guard structuredDeposit.inScope
-- A pension product recognised under national law is excluded even if market-exposed.
#guard !personalPension.inScope
-- A share bought directly: no exposure to assets not directly purchased, not a PRIIP.
#guard !plainShare.inScope
-- Art. 4(4): an entity changing the cost structure of an existing PRIIP is a manufacturer.
#guard isManufacturer false true
-- Art. 4(6): an insurance customer who would be a MiFID professional is not a retail investor.
#guard !isRetailInvestor false true true
-- Art. 3: an insurer manufacturing an IBIP is also under Solvency II.
#guard cumulativeRegimes false true == ["Regulation (EU) No 1286/2014", "Directive 2009/138/EC"]

/-! ## Application and the UCITS exemption (Arts. 32 and 34) -/

/-- Test fixture (Regulation (EU) No 1286/2014). -/
def ucitsFund : Business := ⟨true, false⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def bankSeller : Business := ⟨false, false⟩

-- Entry into force 29 December 2014, application from 1 January 2018.
#guard inForce == ⟨2014, 12, 29⟩
#guard !obligationsApply structuredNote bankSeller ⟨2017, 12, 31⟩
#guard obligationsApply structuredNote bankSeller ⟨2018, 1, 1⟩
-- A UCITS sold on 15 June 2022: exempt; on 2 January 2023: a PRIIPs KID is due.
#guard !obligationsApply structuredNote ucitsFund ⟨2022, 6, 15⟩
#guard obligationsApply structuredNote ucitsFund ⟨2023, 1, 2⟩
-- A non-UCITS fund under the UCITS KII rules was exempt too (Art. 32(2)).
#guard ucitsExempt ⟨false, true⟩ ⟨2022, 12, 31⟩

/-! ## The KID (Arts. 6 to 8) -/

/-- Test fixture (Regulation (EU) No 1286/2014). -/
def kidSeq (alert : Bool) : List Element := requiredSequence alert

/-- Test fixture (Regulation (EU) No 1286/2014). -/
def goodKid : Kid := ⟨3, kidSeq true, true, true, false, true, true, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def longKid : Kid := ⟨4, kidSeq true, true, true, false, true, true, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def costsFirst : Kid :=
  ⟨2, [.title, .statement, .header, .costs, .whatIsThisProduct, .risksAndReturn,
       .unableToPayOut, .holdingPeriod, .complaints, .otherInformation], true, true, false,
   true, true, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def withBrochure : Kid := ⟨3, kidSeq false, true, true, true, true, true, true⟩

-- A three-page KID for a complex autocallable, with the alert: compliant.
#guard goodKid.compliant true
-- Four pages: fails Art. 6(4).
#guard !longKid.compliant true
-- The same KID without an applicable alert fails the sequence (the alert is not required).
#guard !goodKid.compliant false
-- Costs before "What is this product?": fails Art. 8(1).
#guard !costsFirst.compliant false
-- A cross-reference to the marketing brochure: fails Art. 6(2).
#guard !withBrochure.compliant false
-- Section (e) carries the manufacturer's name.
#guard Element.unableToPayOut.text "ACME Bank AG" == some "What happens if ACME Bank AG is unable to pay out?"
#guard Element.title.text "" == some "Key Information Document"

-- Art. 8(3)(c): an insurance product with a death benefit and a 10-year term.
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def insuranceSection : WhatIsIt := ⟨true, true, false, true, true, true⟩
#guard insuranceSection.complete false true true
-- An SFDR Art. 9 fund must describe its environmental or social objectives.
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def art9Fund : EuLaw.Finance.SustainableFinance.SFDR.Product := ⟨true, false, true, true, true, true, true⟩
#guard targetsEsObjectives art9Fund
#guard !insuranceSection.complete (targetsEsObjectives art9Fund) true true
-- Art. 8(3)(d): a capital-protected note must explain its protection.
#guard !(RiskSection.mk true true false true true true).complete true false

-- Art. 7: a fund distributed in Belgium with a French KID, marketing in French and Dutch.
#guard !languageOk [.fr] [.fr, .nl, .de] [] [.fr, .nl]
#guard languageOk [.fr, .nl] [.fr, .nl, .de] [] [.fr, .nl]
-- An English KID accepted by the Luxembourg authority, no marketing documents.
#guard languageOk [.en] [.fr, .de] [.en] []

/-! ## Marketing and liability (Arts. 9 and 11) -/

#guard (Marketing.mk false false true).ok
#guard !(Marketing.mk false true true).ok
-- A KID understating costs, investor shows loss from reliance: liable even with a waiver.
#guard (Claim.mk false true false false true true).liable
#guard !(Claim.mk false true false false false false).liable

/-! ## Provision (Arts. 13 and 14) -/

/-- Test fixture (Regulation (EU) No 1286/2014). -/
def phoneSale : DistanceDerogation := ⟨true, true, true, true⟩

-- KID handed over on 2 March 2026, contract on 5 March: timely.
#guard timelyProvision (some ⟨2026, 3, 2⟩) ⟨2026, 3, 5⟩ true noDerogation false
-- KID sent the day after a phone sale with the four conditions: timely under Art. 13(3).
#guard timelyProvision (some ⟨2026, 3, 6⟩) ⟨2026, 3, 5⟩ true phoneSale true
-- Same, but the investor did not consent: late.
#guard !timelyProvision (some ⟨2026, 3, 6⟩) ⟨2026, 3, 5⟩ true ⟨true, true, true, false⟩ true
-- Monthly savings plan: fifth instalment needs no KID unless revised.
#guard !kidRequiredFor true 4 false
#guard kidRequiredFor true 4 true

/-- Test fixture (Regulation (EU) No 1286/2014). -/
def branchPaper : Delivery := ⟨.paper, true, true, false, false, false, false, false, false, false⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def onlineWebsite : Delivery := ⟨.website, true, false, false, true, false, true, true, true, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def branchEmail : Delivery := ⟨.durable, true, true, false, true, false, true, false, false, true⟩
/-- Test fixture (Regulation (EU) No 1286/2014). -/
def noAddress : Delivery := ⟨.website, true, false, false, true, false, true, false, true, true⟩

-- Paper in a branch: compliant.
#guard branchPaper.compliant
-- Website for an online client who gave an email address and chose the website: compliant.
#guard onlineWebsite.compliant
-- Email PDF in a branch without the investor asking for it: not compliant (paper default).
#guard !branchEmail.compliant
-- Website without notification of the address: not compliant (Art. 14(5)(c)).
#guard !noAddress.compliant

/-! ## Product intervention (Arts. 16 and 17) -/

-- A national ban notified on 1 March 2026 may take effect on 1 April 2026, not on 31 March.
#guard noticeOk ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩
#guard !noticeOk ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩
#guard urgentNoticeOk 24 true && !urgentNoticeOk 12 true
#guard provisionalEnd ⟨2026, 3, 1⟩ == ⟨2026, 6, 1⟩
-- An EIOPA measure last renewed on 30 November 2026 lapses on 28 February 2027 if not renewed.
#guard eiopaExpiry ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard (EiopaMeasure.mk true true true true true).lawful

/-! ## Sanctions (Arts. 24 and 29) -/

-- A bank with EUR 2 billion of group turnover: 3 % is EUR 60 million.
#guard legalEntityMax (relevantTurnover (eur 400000000) (some (eur 2000000000))) none == eur 60000000
-- A small distributor with EUR 10 million turnover: EUR 5 million.
#guard legalEntityMax (eur 10000000) none == eur 5000000
-- Profits of EUR 4 million from mis-selling: twice is EUR 8 million.
#guard legalEntityMax (eur 10000000) (some (eur 4000000)) == eur 8000000
-- An individual adviser: EUR 700 000, or twice EUR 500 000 = EUR 1 million.
#guard naturalPersonMax none == eur 700000
#guard naturalPersonMax (some (eur 500000)) == eur 1000000
-- Art. 24(2)(d) applies to a KID breach, not to a complaints breach; Art. 11 is not sanctioned.
#guard Sanction.prohibitKid.available .art8_1to3
#guard !Sanction.prohibitKid.available .art19
#guard !Sanction.fine.available .art11
-- Publication: named by default; anonymous where a named one is disproportionate for good.
#guard publication false false false false == .named
#guard publication false true false true == .anonymous
#guard retentionUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩

/-! ## ESAP (Art. 29a) -/

#guard !esapSubmissionRequired ⟨2027, 12, 31⟩
#guard esapSubmissionRequired ⟨2028, 1, 10⟩
#guard kidMetadata true == [.names, .lei, .size, .infoType, .personalData]
#guard kidMetadata false == [.names, .infoType, .personalData]

/-! ## Delegated acts, RTS and C-18/24 -/

#guard delegatedObjectionEnd ⟨2026, 1, 15⟩ true == ⟨2026, 7, 15⟩
#guard rtsObjectionEnd ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
-- Czech supervisor fining a Slovak insurer for KID breaches: directly, without Art. 155.
#guard (HostSupervision.mk true false false).mayPenaliseDirectly
-- Not if the fine in effect withdraws the insurer's right to do business.
#guard !(HostSupervision.mk true false true).mayPenaliseDirectly

end EuLaw.Finance.PRIIPs.Tests
