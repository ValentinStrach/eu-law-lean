import EuLawLean.Finance.PaymentAccountTerms

/-! # Payment account terminology in fee disclosures -/

namespace EuLaw.Finance.PaymentAccountTerms.Tests

open EuLaw.Time (Date)

private def today : Date := ⟨2026, 12, 12⟩

-- Art. 2 and Payment Accounts Directive Art. 3(5): the three-month list publication deadline.
#guard entryIntoForce == ⟨2018, 1, 31⟩
#guard PaymentAccounts.finalListDeadline entryIntoForce == ⟨2018, 4, 30⟩

-- Art. 1, Annex: these account providers settle the full amount, but on different terms.
#guard (Activity.provideCard true .eachTransactionDirectAndInFull).service? == some .provideDebitCard
#guard (Activity.provideCard true (.periodTotalOnAgreedDate .inFull (some false))).service? ==
  some .provideCreditCard
#guard (Activity.provideCard true (.periodTotalOnAgreedDate .inPart (some true))).service? ==
  some .provideCreditCard
#guard (Activity.provideCard false .eachTransactionDirectAndInFull).service? == none
-- Drawing on a pre-agreed EUR 500 facility can be free. A tolerated excess alone is insufficient.
#guard (Activity.permitBorrowingBeyondBalance (some ⟨50_000, false, false⟩)).service? == some .overdraft
#guard (Activity.permitBorrowingBeyondBalance none).service? == none
#guard Activity.operateCustomersAccount.service? == some .maintainAccount
#guard Activity.takeCashFromOwnAccount.service? == some .cashWithdrawal

-- Art. 1, Annex: monthly rent paid manually, rent on a standing instruction, and the utility
-- provider collecting a bill on agreed dates under its mandate.
private def transfer := Activity.transferFromCustomersAccountToAnother
#guard (transfer .individualCustomerOrder).service? == some .creditTransfer
#guard (transfer (.continuingCustomerOrder true true)).service? == some .standingOrder
#guard (transfer (.continuingCustomerOrder true false)).service? == some .creditTransfer
#guard (transfer (.recipientOrder true true)).service? == some .directDebit
#guard (transfer (.recipientOrder false true)).service? == none
#guard (transfer (.recipientOrder true false)).service? == none

-- National selection is an input. An Irish and a Maltese provider using English can need
-- different standard terms for the same payment service.
private def selectedTransfer (s : EuLaw.Institutions.MemberState) (l : TableLanguage) :=
  selectedTerm? (.member s) l today [.creditTransfer] .creditTransfer
#guard selectedTransfer .ireland (.eu .en) == some "Credit transfer"
#guard selectedTransfer .malta (.eu .en) == some "Sending money"
#guard selectedTransfer .ireland (.eu .ga) == some "Aistriú creidmheasa"
#guard selectedTerm? (.member .ireland) (.eu .en) today [.standingOrder] .creditTransfer == none
-- French Belgium and Luxembourg use 'Domiciliation', France uses 'Prélèvement'.
private def frenchDebit (state : EuLaw.Institutions.MemberState) :=
  (transfer (.recipientOrder true true)).service?.bind
    (selectedTerm? (.member state) (.eu .fr) today [.directDebit])
#guard frenchDebit .belgium == some "Domiciliation"
#guard frenchDebit .luxembourg == some "Domiciliation"
#guard frenchDebit .france == some "Prélèvement"
-- Slovenia has three tables, but the German language has no Slovenian Annex entry.
#guard selectedTransfer .slovenia (.eu .it) == some "Bonifico"
#guard selectedTransfer .slovenia (.eu .hu) == some "Átutalás"
#guard selectedTransfer .slovenia (.eu .sl) == some "Kreditno plačilo"
#guard selectedTransfer .slovenia (.eu .de) == none
#guard selectedTransfer .cyprus (.eu .en) == none
#guard selectedTransfer .finland (.eu .sv) == some "Girering"
#guard selectedTransfer .sweden (.eu .sv) == some "Betalning"
#guard selectedTerm? (.member .france) (.eu .fr) ⟨2018, 1, 30⟩ [.creditTransfer] .creditTransfer == none

-- EU law during the UK transition and the separate EEA adaptation.
#guard selectedTerm? .unitedKingdom (.eu .en) ⟨2020, 12, 31⟩ [.overdraft] .overdraft == some "Arranged overdraft"
#guard selectedTerm? .unitedKingdom (.eu .en) ⟨2021, 1, 1⟩ [.overdraft] .overdraft == none
#guard (publishedTable .unitedKingdom (.eu .en)).isSome
#guard selectedTerm? .norway .norwegian ⟨2024, 1, 31⟩ [.standingOrder] .standingOrder == none
#guard selectedTerm? .norway .norwegian ⟨2024, 2, 1⟩ [.standingOrder] .standingOrder == some "Faste betalingsoppdrag"
#guard selectedTerm? .liechtenstein (.eu .de) today [.overdraft] .overdraft == some "Eingeräumte Kreditlimite"
#guard selectedTerm? .iceland .icelandic today [.cashWithdrawal] .cashWithdrawal == some "Úttekt reiðufjár"

end EuLaw.Finance.PaymentAccountTerms.Tests
