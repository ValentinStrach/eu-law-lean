import EuLawLean.Finance.TransferOfFunds

/-!
# Tests for the Transfer of Funds Regulation module (Regulation (EU) 2023/1113)

Realistic cases: scope of card payments, tax payments and intra-group transfers; a SEPA credit
transfer, a remittance to a third country below and above EUR 1 000, split transfers, a transfer
through a third-country correspondent; incoming transfers checked by the payee's PSP; crypto
transfers between two CASPs, to and from self-hosted wallets; follow-up options, retention, the
Art. 29 floor and an Art. 35 agreement.
-/

namespace EuLaw.Finance.TransferOfFunds.Tests

open EuLaw.Time EuLaw.Finance.TransferOfFunds

/-! ## Dates (Arts. 39 and 40) -/

-- Published on 9 June 2023, in force on 29 June 2023, applicable from 30 December 2024.
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2023, 6, 29⟩
#guard regime ⟨2024, 6, 1⟩ == .reg2015_847
#guard regime ⟨2025, 1, 2⟩ == .reg2023_1113
#guard cryptoRulesApply ⟨2024, 12, 30⟩
#guard !cryptoRulesApply ⟨2024, 12, 29⟩
-- Art. 33(2): the second Chapter VI report is due on 31 December 2029.
#guard chapterVIReport 1 == ⟨2029, 12, 31⟩

/-! ## Scope (Art. 2) -/

-- A card payment in a shop, card number accompanying the transfer: excluded (Art. 2(3)).
/-- Test fixture (Art. 2(3)): card used in a shop. -/
def shopCard : DeviceUse := ⟨true, true, true, false⟩
#guard !FundsScope.applies { unionPspInvolved := true, device := shopCard }
-- The same card used to send money to a friend: in scope (Art. 2(3), second subparagraph).
/-- Test fixture (Art. 2(3)): card used between consumers. -/
def friendCard : DeviceUse := ⟨true, true, true, true⟩
#guard FundsScope.applies { unionPspInvolved := true, device := friendCard }
-- Income tax paid to the tax authority: excluded (Art. 2(4)(b)).
#guard !FundsScope.applies { unionPspInvolved := true, exclusions := [.levyToPublicAuthority] }
-- A commercial agent excluded from PSD2 (Art. 3(b)) is also outside this Regulation.
#guard !FundsScope.applies { unionPspInvolved := true, psd2Grounds := [.commercialAgent] }
-- Art. 2(5): a Member State option for a EUR 800 utility payment; EUR 1 200 not covered.
/-- Test fixture (Art. 2(5)): domestic utility payment of EUR 800. -/
def utility : DomesticOption := ⟨true, true, true, true, true, eur 800⟩
#guard !FundsScope.applies { unionPspInvolved := true, domestic := utility }
#guard FundsScope.applies { unionPspInvolved := true, domestic := { utility with amount := eur 1200 } }

-- Crypto scope: a bitcoin-like token and an e-money token are crypto-assets; an NFT is not.
/-- Test fixture (Art. 3(14)): an unbacked crypto-asset. -/
def btc : EuLaw.Finance.MiCA.Token := ⟨false, false, .none⟩
/-- Test fixture (Art. 2(4), last subparagraph): a euro e-money token. -/
def eurEmt : EuLaw.Finance.MiCA.Token := ⟨false, false, .oneOfficialCurrency⟩
/-- Test fixture (Art. 3(14)): a unique non-fungible token. -/
def nft : EuLaw.Finance.MiCA.Token := ⟨true, false, .none⟩
#guard CryptoScope.applies { unionCaspInvolved := true, token := btc }
#guard CryptoScope.applies { unionCaspInvolved := true, token := eurEmt }
#guard !CryptoScope.applies { unionCaspInvolved := true, token := nft }
-- An e-money token spent in a shop with a card: excluded; bitcoin through the same card: not.
#guard !CryptoScope.applies { unionCaspInvolved := true, token := eurEmt, device := shopCard }
#guard CryptoScope.applies { unionCaspInvolved := true, token := btc, device := shopCard }
-- Wallet to wallet without any CASP (Art. 2(4)(b)).
#guard !CryptoScope.applies { unionCaspInvolved := true, token := btc, exclusions := [.personToPerson] }
-- Art. 3(20): an address not linked to any provider is self-hosted.
#guard isSelfHosted false false
#guard !isSelfHosted false true

/-! ## Payer's PSP (Arts. 4 to 6) -/

-- SEPA credit transfer of EUR 3 000 from Lyon to Milan: account numbers only (Art. 5(1)),
-- but the payer information is verified (Art. 4(4)).
/-- Test fixture (Art. 5): an intra-Union credit transfer. -/
def sepa : FundsTransfer := { amount := eur 3000, payeePspInUnion := true }
#guard rule sepa == .withinUnion
#guard accompanying sepa == [.payerAccount, .payeeAccount]
#guard verificationRequired sepa
-- EUR 300 remittance to Morocco: names and account numbers (Art. 6(2)), no verification.
/-- Test fixture (Art. 6(2)): a small remittance to a third country. -/
def remittance : FundsTransfer := { amount := eur 300, payeePspInUnion := false }
#guard rule remittance == .lowValueOutside
#guard accompanying remittance == [.payerName, .payeeName, .payerAccount, .payeeAccount]
#guard !verificationRequired remittance
-- Paid in cash at the counter: verification required (Art. 6(2)(a)).
#guard verificationRequired { remittance with cashOrAnonymous := true }
-- Three EUR 400 transfers that appear linked: EUR 1 200, full information (Art. 4).
/-- Test fixture (Arts. 4 and 6(2)): split transfers. -/
def split : FundsTransfer := { remittance with amount := eur 400, linked := [eur 400, eur 400] }
#guard rule split == .full
#guard accompanying split == [.payerName, .payerAddressOrIds, .payeeName, .payerAccount, .payeeAccount]
-- EUR 5 000 to a US company that provided both LEIs: full information with LEIs.
/-- Test fixture (Art. 4(1)(d), 4(2)(c)): a corporate payment to the United States. -/
def corporate : FundsTransfer := { amount := eur 5000, payeePspInUnion := false, payerLeiProvided := true, payeeLeiProvided := true }
#guard accompanying corporate == [.payerName, .payerAddressOrIds, .payeeName, .payerLei, .payeeLei, .payerAccount, .payeeAccount]
-- Cash money remittance without a payment account: identifier instead (Art. 4(3)).
#guard accompanying { remittance with viaPaymentAccount := false } == [.payerName, .payeeName, .uti]
-- EUR 500 from Vienna to Vienna via a Swiss correspondent: full information (neither Art. 5 nor 6).
#guard rule { amount := eur 500, payeePspInUnion := true, intermediariesInUnion := false } == .full
-- Art. 4(6): execution of the remittance with names and accounts, unverified: allowed.
#guard mayExecute remittance [.payerName, .payeeName, .payerAccount, .payeeAccount] false
-- Without the payee's name: not allowed.
#guard !mayExecute remittance [.payerName, .payerAccount, .payeeAccount] false
-- Art. 4(5): verification deemed done for an existing customer.
#guard PriorCdd.deemedVerified { existingCustomer := true }
-- Art. 5(2): request received Thursday 18 December 2025: three working days end on
-- Tuesday 23 December 2025.
#guard requestDeadline [] ⟨2025, 12, 18⟩ == ⟨2025, 12, 23⟩
-- Request on Tuesday 23 December 2025 with Christmas holidays: Tuesday 30 December.
#guard requestDeadline EuLaw.Time.Reg1182_71.christmas2025 ⟨2025, 12, 23⟩ == ⟨2025, 12, 30⟩
-- Art. 5(2)(a), (b): what the SEPA payer's PSP hands over on request.
#guard onRequest sepa == fullInfo sepa
#guard onRequest { sepa with amount := eur 900 } == [.payerName, .payeeName, .payerAccount, .payeeAccount]
-- Art. 6(1): payroll batch to third-country PSPs.
#guard batchIndividual true == [.payerAccount]
#guard batchDerogation true true true true
#guard !batchDerogation true true true false

/-! ## Payee's PSP and intermediary PSPs (Arts. 7 to 13) -/

-- EUR 200 received from a Turkish PSP: full Art. 4 core information is checked (Art. 7(2)(b)).
/-- Test fixture (Art. 7): a small incoming transfer from a third country. -/
def fromTurkey : Incoming := { amount := eur 200, payerPspInUnion := false }
#guard payeePspDetects fromTurkey == [.payerName, .payerAddressOrIds, .payeeName, .payerAccount, .payeeAccount]
#guard !payeeVerificationRequired fromTurkey
-- Paid out in cash: verification of the payee (Art. 7(4)(a)).
#guard payeeVerificationRequired { fromTurkey with payoutCashOrAnonymous := true }
-- EUR 2 500 from Germany: only account numbers checked, payee verified (Art. 7(2)(a), 7(3)).
/-- Test fixture (Art. 7): an incoming intra-Union transfer. -/
def fromGermany : Incoming := { amount := eur 2500, payerPspInUnion := true }
#guard payeePspDetects fromGermany == [.payerAccount, .payeeAccount]
#guard payeeVerificationRequired fromGermany
-- An intermediary PSP routing a transfer from Germany to Brazil checks Art. 4 (Art. 11(2)(b)).
#guard intermediaryPspDetects { fromGermany with payeePspInUnion := false } == [.payerName, .payerAddressOrIds, .payeeName, .payerAccount, .payeeAccount]
-- Follow-up: a PSP may credit and request afterwards; nobody returns funds.
#guard followUpAllowed .payeePsp .requestAfter
#guard !followUpAllowed .payeePsp .returnAssets
#guard followUpAllowed .intermediaryPsp .requestAfter
-- Inadmissible characters trigger the PSPs' duties, not the CASPs'.
#guard triggersFollowUp .payeePsp .inadmissibleCharacters
#guard triggersFollowUp .intermediaryPsp .inadmissibleCharacters
#guard !triggersFollowUp .beneficiaryCasp .inadmissibleCharacters
-- Art. 13: an intermediary PSP weighs only missing information.
#guard suspicionFactor .intermediaryPsp .missing
#guard !suspicionFactor .intermediaryPsp .incomplete
#guard suspicionFactor .payeePsp .incomplete
-- Art. 8(2): warnings, information still missing, no further step: not compliant.
#guard !repeatedFailureCompliant [.warnings] true true
#guard repeatedFailureCompliant [.warnings, .restrict] true true
#guard repeatedFailureCompliant [.terminate] false true
-- Art. 10: the intermediary keeps everything it received.
#guard intermediaryRetains [.payerName, .payerAccount] [.payerAccount, .payerName, .payeeAccount]
#guard !intermediaryRetains [.payerName, .payerAddressOrIds] [.payerName]

/-! ## Crypto-assets (Arts. 14 to 22) -/

-- EUR 50 of stablecoin between two exchanges on-chain, accounts used on both sides:
-- full information, no threshold (Art. 14(1), (2)).
/-- Test fixture (Art. 14): a small exchange-to-exchange transfer. -/
def exchangeToExchange : CryptoTransfer := { amount := eur 50, originatorAccountUsed := true, beneficiaryAccountUsed := true }
#guard cryptoRequired exchangeToExchange == [.originatorName, .originatorAddressOrIds, .beneficiaryName, .originatorAddress, .originatorAccount, .beneficiaryAddress, .beneficiaryAccount]
-- The same transfer worth EUR 50 000: exactly the same information.
#guard cryptoRequired { exchangeToExchange with amount := eur 50000 } == cryptoRequired exchangeToExchange
-- Off-chain internal book transfer between account holders (Art. 14(1)(c), 14(2)(c)).
#guard cryptoIdents { exchangeToExchange with onDlt := false } == [.originatorAccount, .beneficiaryAccount]
-- Off-chain, no accounts: unique transaction identifier (Art. 14(3)).
#guard cryptoIdents { amount := eur 50, onDlt := false } == [.uti]
-- EUR 800 withdrawal to the client's own hardware wallet: info obtained and held, no
-- ownership assessment (Art. 14(5)).
/-- Test fixture (Art. 14(5)): a withdrawal to a self-hosted wallet. -/
def withdrawal : CryptoTransfer := { amount := eur 800, toSelfHosted := true, originatorAccountUsed := true }
#guard obtainAndHold .originatorCasp withdrawal
#guard !originatorOwnershipCheck withdrawal
-- EUR 2 500: ownership or control must be assessed before execution.
#guard originatorOwnershipCheck { withdrawal with amount := eur 2500 }
#guard !cryptoMayExecute { withdrawal with amount := eur 2500 } (cryptoRequired { withdrawal with amount := eur 2500 }) true false
#guard cryptoMayExecute { withdrawal with amount := eur 2500 } (cryptoRequired { withdrawal with amount := eur 2500 }) true true
-- Even EUR 10 needs verification of the originator (Art. 14(6)).
#guard !cryptoMayExecute { withdrawal with amount := eur 10 } (cryptoRequired { withdrawal with amount := eur 10 }) false true
-- Deposit of EUR 1 500 from a self-hosted wallet: the beneficiary CASP assesses (Art. 16(2)).
/-- Test fixture (Art. 16(2)): a deposit from a self-hosted wallet. -/
def deposit : CryptoTransfer := { amount := eur 1500, fromSelfHosted := true }
#guard beneficiaryOwnershipCheck deposit
#guard !mayMakeAvailable deposit true false
#guard mayMakeAvailable deposit true true
-- Art. 14(4): information sent one minute before the on-chain transfer: timely.
#guard submissionTimely 600 601
#guard !submissionTimely 602 601
-- Art. 15: batch of payouts on-chain: originator address on each.
#guard cryptoBatchIndividual exchangeToExchange == [.originatorAddress]
-- Art. 20: an intermediary CASP checks names and identifiers only.
#guard intermediaryCaspDetects exchangeToExchange == [.originatorName, .beneficiaryName, .originatorAddress, .originatorAccount, .beneficiaryAddress, .beneficiaryAccount]
-- Art. 17(1): a CASP may return the assets but may not release them before the information.
#guard followUpAllowed .beneficiaryCasp .returnAssets
#guard !followUpAllowed .beneficiaryCasp .requestAfter
-- Art. 19: the intermediary CASP transmits everything.
#guard intermediaryCaspTransmits [.originatorName] [.originatorName, .beneficiaryName]

/-! ## Common measures, retention and sanctions (Arts. 23 to 29) -/

#guard restrictiveMeasuresControlsRequired .intermediaryCasp
#guard mustAnswer true true
#guard !mustAnswer true false
#guard processingAllowed .amlCft
#guard !processingAllowed .commercial
-- Art. 26: a transfer of 15 March 2025: records kept until 15 March 2030, or 2035 at most.
#guard retentionEnd ⟨2025, 3, 15⟩ 0 == ⟨2030, 3, 15⟩
#guard retentionEnd ⟨2025, 3, 15⟩ 7 == ⟨2035, 3, 15⟩
#guard !mustDelete ⟨2025, 3, 15⟩ ⟨2026, 12, 11⟩ 0
#guard mustDelete ⟨2025, 3, 15⟩ ⟨2030, 3, 15⟩ 0
#guard retainsRecords .payeePsp
#guard !retainsRecords .intermediaryPsp
-- Art. 29: systematic failure to send information on crypto transfers (Art. 14).
#guard art29Applies { article := 14, systematic := true }
-- A one-off record-keeping failure that is serious (Art. 29(b)).
#guard art29Applies { article := 26, serious := true }
-- An intermediary CASP's minor breach of Art. 20: outside the floor (Art. 29(d)).
#guard !art29Applies { article := 20, intermediary := true }
#guard art29Applies { article := 20, intermediary := true, serious := true }
-- A bank with EUR 2 billion turnover: floor of EUR 200 million (10 %), in cents.
#guard minimumMaximum (.creditOrFinancialLegal 2000000000) none == eur 200000000

/-! ## Agreements with third countries and territories (Art. 35) -/

-- A territory in the currency area of a Member State, participating in its payment systems and
-- applying the same rules.
#guard AgreementRequest.authorisable ⟨true, true, true⟩
#guard !AgreementRequest.authorisable ⟨true, true, false⟩
-- Request received 15 January 2026, notified 1 April 2026: decision by 1 July 2026.
#guard infoRequestDeadline ⟨2026, 1, 15⟩ == ⟨2026, 3, 15⟩
#guard notificationDeadline ⟨2026, 3, 1⟩ == ⟨2026, 4, 1⟩
#guard decisionDeadline ⟨2026, 1, 15⟩ ⟨2026, 4, 1⟩ == ⟨2026, 7, 1⟩
-- Notification very late (1 June 2027): the 18-month cap of 15 July 2027 applies.
#guard decisionDeadline ⟨2026, 1, 15⟩ ⟨2027, 6, 1⟩ == ⟨2027, 7, 15⟩
#guard provisionallyDomestic ⟨2026, 1, 15⟩ ⟨2026, 7, 1⟩ ⟨2026, 3, 1⟩

end EuLaw.Finance.TransferOfFunds.Tests
