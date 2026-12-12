import EuLawLean.Finance.PaymentAccounts
import EuLawLean.Institutions.Population2026

/-!
# Union standardised terminology for payment accounts (Delegated Regulation (EU) 2018/32)

[OJ L 6, 11 January 2018, pp. 3 to 25](https://eur-lex.europa.eu/eli/reg_del/2018/32/oj/eng).
CELLAR basic act 32018R0032, retrieved 12 December 2026, is in force. CELLAR records no
amending act, corrigendum or consolidated version. Art. 1 and the Annex specify eight common
services separately for each State. The 36 country/language tables in the English OJ contain
288 nonempty terms, in the same service order. Their terms are reproduced in the languages
actually printed. French overdraft terminology differs between Belgium and France. Slovenia
has Italian and Hungarian tables as well as Slovenian. Cyprus has only a Greek table.
The language applicable to an individual communication is a separate national-law question.

The activity classification uses the common features of the services as expressed in the
Irish English definitions. Local definitions can describe those features differently (for
example, the Polish card definitions expressly distinguish drawing on credit, and its direct
debit definition describes the creditor’s instruction to the bank). A provider can look up
the label directly for a service identified under the applicable local definition. The common
classifier assumes a customer and its account provider. It does
not assess whether the customer owes a fee. The complete wording of the definitions, other
national services and subsequent domestic regulation of UK accounts are outside the model.

[Directive 2014/92/EU, Art. 3(1), (4) and (5)](https://eur-lex.europa.eu/eli/dir/2014/92/oj/eng)
requires Member States to integrate the common terminology into their national lists. The
services selected in the relevant national list are inputs. Art. 6 of the Directive governs
consumer communications. The lookup below supplies the standard term for a selected service.

The UK table remains part of the published Annex. The EU law lookup covers the UK through
the end of transition under [Withdrawal Agreement, Arts. 126 and 127](https://eur-lex.europa.eu/eli/treaty/withd_2020/sign/eng).
[EEA Joint Committee Decision 171/2021, Art. 1, point 16fa](https://eur-lex.europa.eu/eli/dec/2024/185/oj/eng)
adds a further eight terms each for Iceland, Liechtenstein and Norway for EEA purposes.
The [EEA incorporation record](https://www.efta.int/eea-lex/32018r0032) gives the effective
date after completion of the Art. 103 notifications as 1 February 2024, also confirmed in
[Liechtenstein LGBl 2024 No 22, p. 1](https://www.gesetze.li/konso/pdf/2024022000?version=1).
-/

namespace EuLaw.Finance.PaymentAccountTerms

open EuLaw.Time (Date)
open EuLaw.Institutions (MemberState)

/-- Art. 2: the twentieth day following publication on 11 January 2018. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2018, 1, 11⟩ none

/-- Art. 2, also the trigger for the national list deadline under Directive 2014/92/EU, Art. 3(5). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 1, 31⟩ := by decide

/-- Art. 1, Annex: the eight common services in the order used in the published tables. -/
inductive Service where
  | maintainAccount | provideDebitCard | provideCreditCard | overdraft
  | creditTransfer | standingOrder | directDebit | cashWithdrawal
  deriving DecidableEq, Repr

/-- Art. 1, Annex: repayment of the transactions in an agreed period on an agreed date. -/
inductive Repayment where
  | inFull | inPart
  deriving DecidableEq, Repr

/-- Art. 1, Annex, card definitions: distinguish direct individual debits from period-end
    settlement. For the latter, the credit agreement determines whether interest is charged. -/
inductive CardSettlement where
  | eachTransactionDirectAndInFull
  | periodTotalOnAgreedDate (repayment : Repayment) (interestUnderAgreement : Option Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 1, Annex: the customer and provider agree in advance on the maximum available
    beyond the balance and whether fees or interest are payable. -/
structure OverdraftAgreement where
  maximumCents : Nat
  feesCharged : Bool
  interestCharged : Bool
  deriving DecidableEq, Repr

/-- Art. 1, Annex: who orders the transfer. A standing instruction is given by the customer.
    A direct debit is initiated by the recipient with the customer's permission, on the dates
    agreed between them. The amount may be fixed or variable. -/
inductive TransferInstruction where
  | individualCustomerOrder
  | continuingCustomerOrder (regular fixedAmount : Bool)
  | recipientOrder (customerAuthorised datesAgreed : Bool)
  deriving DecidableEq, Repr

/-- Art. 1, Annex: the provider's arrangement or the operation on the customer's account. -/
inductive Activity where
  | operateCustomersAccount
  | provideCard (linkedToCustomersAccount : Bool) (settlement : CardSettlement)
  | permitBorrowingBeyondBalance (advanceAgreement : Option OverdraftAgreement)
  | transferFromCustomersAccountToAnother (instruction : TransferInstruction)
  | takeCashFromOwnAccount
  | other
  deriving DecidableEq, Repr

/-- Art. 1, Annex: the most specific common service matching the stated facts. Individual
    transfers made on separate instructions remain credit transfers even when the customer
    manually repeats them. A standing order uses a continuing instruction for a regular fixed
    amount. A reported activity outside these descriptions gets no common term. -/
def Activity.service? : Activity → Option Service
  | .operateCustomersAccount => some .maintainAccount
  | .provideCard true .eachTransactionDirectAndInFull => some .provideDebitCard
  | .provideCard true (.periodTotalOnAgreedDate _ (some _)) => some .provideCreditCard
  | .permitBorrowingBeyondBalance (some _) => some .overdraft
  | .transferFromCustomersAccountToAnother (.continuingCustomerOrder true true) => some .standingOrder
  | .transferFromCustomersAccountToAnother (.continuingCustomerOrder _ _) |
    .transferFromCustomersAccountToAnother .individualCustomerOrder => some .creditTransfer
  | .transferFromCustomersAccountToAnother (.recipientOrder true true) => some .directDebit
  | .takeCashFromOwnAccount => some .cashWithdrawal
  | _ => none

/-- Art. 1, Annex: agreed periodic credit-card settlement can be full or partial, and the
    credit agreement may provide for interest or interest-free credit. -/
theorem credit_card_with_either_repayment (r : Repayment) (interest : Bool) :
    (Activity.provideCard true (.periodTotalOnAgreedDate r (some interest))).service? =
      some .provideCreditCard := rfl

/-- Art. 1, Annex: a recipient's order qualifies as a direct debit exactly when the customer
    has authorised it and the collection date or dates were agreed. -/
theorem direct_debit_requires_mandate (authorised agreed : Bool) :
    (Activity.transferFromCustomersAccountToAnother (.recipientOrder authorised agreed)).service? =
      some .directDebit ↔ authorised = true ∧ agreed = true := by
  cases authorised <;> cases agreed <;> decide

/-- Art. 1, Annex and EEA adaptation at point 16fa of Annex IX: territories with published terms. -/
inductive Territory where
  | member (state : MemberState)
  | unitedKingdom | iceland | liechtenstein | norway
  deriving DecidableEq, Repr

/-- Art. 1, Annex and EEA adaptation: languages of the tables. The language alone need not
    identify the terminology, including for English, French, German and Swedish. -/
inductive TableLanguage where
  | eu (language : EuLaw.Institutions.OfficialJournal.Language)
  | icelandic | norwegian
  deriving DecidableEq, Repr

/-- Art. 1, Annex: one published label per service in a country/language table. -/
structure Terms where
  maintainAccount : String
  provideDebitCard : String
  provideCreditCard : String
  overdraft : String
  creditTransfer : String
  standingOrder : String
  directDebit : String
  cashWithdrawal : String
  deriving DecidableEq, Repr

/-- Art. 1, Annex: select the term by the substance of the service. -/
def Terms.label (t : Terms) : Service → String
  | .maintainAccount => t.maintainAccount
  | .provideDebitCard => t.provideDebitCard
  | .provideCreditCard => t.provideCreditCard
  | .overdraft => t.overdraft
  | .creditTransfer => t.creditTransfer
  | .standingOrder => t.standingOrder
  | .directDebit => t.directDebit
  | .cashWithdrawal => t.cashWithdrawal

/-- Art. 1, Annex and EEA adaptation: every published country/language pair, including the
    historical UK row. A missing pair has no table. Equal rows are grouped only when all eight
    terms coincide. -/
def publishedTable : Territory → TableLanguage → Option Terms
  | .member .belgium, .eu .fr =>
    some ⟨"Tenue de compte", "Fourniture d'une carte de débit", "Fourniture d'une carte de crédit",
      "Facilité de découvert", "Virement", "Ordre permanent",
      "Domiciliation", "Retrait d'espèces"⟩
  | .member .belgium, .eu .de
  | .member .germany, .eu .de
  | .member .luxembourg, .eu .de =>
    some ⟨"Kontoführung", "Ausgabe einer Debitkarte", "Ausgabe einer Kreditkarte",
      "Eingeräumte Kontoüberziehung", "Überweisung", "Dauerauftrag",
      "Lastschrift", "Bargeldauszahlung"⟩
  | .member .belgium, .eu .nl =>
    some ⟨"Beheren van de rekening", "Aanbieden van een debetkaart", "Aanbieden van een kredietkaart",
      "Geoorloofde debetstand", "Overschrijving", "Doorlopende betalingsopdracht",
      "Domiciliëring", "Geldopneming"⟩
  | .member .bulgaria, .eu .bg =>
    some ⟨"Поддържане на сметка", "Предоставяне на дебитна карта", "Предоставяне на кредитна карта",
      "Овърдрафт", "Кредитен превод", "Нареждане за периодични преводи",
      "Директен дебит", "Теглене в брой"⟩
  | .member .czechia, .eu .cs =>
    some ⟨"Vedení účtu", "Poskytnutí debetní karty", "Poskytnutí kreditní karty",
      "Přečerpání", "Úhrada", "Trvalý příkaz",
      "Inkaso", "Výběr hotovosti"⟩
  | .member .denmark, .eu .da =>
    some ⟨"Drift af en konto (kontogebyr)", "Udstedelse af debetkort", "Udstedelse af kreditkort",
      "Bevilliget overtræk", "Pengeoverførsler", "Faste overførsler",
      "Direkte debitering", "Hævning af kontanter"⟩
  | .member .estonia, .eu .et =>
    some ⟨"Konto haldamine", "Deebetkaardiga varustamine", "Krediitkaardiga varustamine",
      "Arvelduskrediit", "Maksekorraldus", "Püsikorraldus",
      "Otsekorraldus", "Sularaha väljavõtmine"⟩
  | .member .ireland, .eu .en =>
    some ⟨"Maintaining the account", "Providing a debit card", "Providing a credit card",
      "Overdraft", "Credit transfer", "Standing order",
      "Direct debit", "Cash withdrawal"⟩
  | .member .ireland, .eu .ga =>
    some ⟨"An cuntas a chothabháil", "Cárta dochair a sholáthar", "Cárta creidmheasa a sholáthar",
      "Rótharraingt", "Aistriú creidmheasa", "Buanordú",
      "Dochar díreach", "Aistarraingt airgid"⟩
  | .member .greece, .eu .el
  | .member .cyprus, .eu .el =>
    some ⟨"Τήρηση του λογαριασμού", "Παροχή χρεωστικής κάρτας", "Παροχή πιστωτικής κάρτας",
      "Υπερανάληψη", "Μεταφορά πίστωσης", "Πάγια εντολή",
      "Άμεση χρέωση", "Ανάληψη μετρητών"⟩
  | .member .spain, .eu .es =>
    some ⟨"Mantenimiento de la cuenta", "Emisión y mantenimiento de una tarjeta de débito", "Emisión y mantenimiento de una tarjeta de crédito",
      "Descubierto expreso", "Transferencia", "Orden permanente",
      "Domiciliación bancaria", "Retirada de efectivo"⟩
  | .member .france, .eu .fr =>
    some ⟨"Tenue de compte", "Fourniture d'une carte de débit", "Fourniture d'une carte de crédit",
      "Découvert", "Virement", "Virement permanent",
      "Prélèvement", "Retrait d'espèces"⟩
  | .member .croatia, .eu .hr =>
    some ⟨"Vođenje računa", "Izdavanje debitne kartice", "Izdavanje kreditne kartice",
      "Prekoračenje", "Kreditni transfer", "Trajni nalog",
      "Izravno terećenje", "Podizanje gotovog novca"⟩
  | .member .italy, .eu .it
  | .member .slovenia, .eu .it =>
    some ⟨"Tenuta del conto", "Rilascio di una carta di debito", "Rilascio di una carta di credito",
      "Fido", "Bonifico", "Ordine permanente di bonifico",
      "Addebito diretto", "Prelievo di contante"⟩
  | .member .latvia, .eu .lv =>
    some ⟨"Konta uzturēšana", "Debetkartes nodrošināšana", "Kredītkartes nodrošināšana",
      "Pārsnieguma kredīts", "Pārskaitījums", "Regulārais maksājums",
      "Tiešais debets", "Skaidrās naudas izņemšana"⟩
  | .member .lithuania, .eu .lt =>
    some ⟨"Sąskaitos tvarkymas", "Debeto kortelės išdavimas", "Kredito kortelės išdavimas",
      "Sąskaitos kreditavimas", "Kredito pervedimas", "Periodinis nurodymas",
      "Tiesioginis debetas", "Grynųjų pinigų išėmimas"⟩
  | .member .luxembourg, .eu .fr =>
    some ⟨"Tenue de compte", "Fourniture d'une carte de débit", "Fourniture d'une carte de crédit",
      "Découvert", "Virement", "Ordre permanent",
      "Domiciliation", "Retrait d'espèces"⟩
  | .member .hungary, .eu .hu
  | .member .slovenia, .eu .hu =>
    some ⟨"Számlavezetés", "Betéti kártya szolgáltatás", "Hitelkártya szolgáltatás",
      "Folyószámlahitel", "Átutalás", "Rendszeres átutalás",
      "Beszedés", "Készpénzfelvétel"⟩
  | .member .malta, .eu .en
  | .unitedKingdom, .eu .en =>
    some ⟨"Maintaining the account", "Providing a debit card", "Providing a credit card",
      "Arranged overdraft", "Sending money", "Standing order",
      "Direct debit", "Cash withdrawal"⟩
  | .member .malta, .eu .mt =>
    some ⟨"Iżżomm il-kont", "Il-forniment ta' karta ta' debitu", "Il-forniment ta' karta ta' kreditu",
      "Overdraft", "Trasferiment ta' kreditu", "Ordnijiet permanenti",
      "Debit dirett", "Ġbid ta' flus"⟩
  | .member .netherlands, .eu .nl =>
    some ⟨"Aanhouden van de betaalrekening", "Aanbieden van een betaalpas", "Aanbieden van een credit card",
      "Rood staan", "Overboeking", "Periodieke overboeking",
      "Incasso", "Opname van contant geld"⟩
  | .member .austria, .eu .de =>
    some ⟨"Kontoführung", "Bereitstellung einer Debitkarte", "Bereitstellung einer Kreditkarte",
      "Eingeräumte Kontoüberziehung", "Überweisung", "Dauerauftrag",
      "Lastschrift", "Bargeldbehebung"⟩
  | .member .poland, .eu .pl =>
    some ⟨"Prowadzenie rachunku", "Użytkowanie karty debetowej", "Użytkowanie karty kredytowej",
      "Kredyt w rachunku bieżącym", "Polecenie przelewu", "Zlecenie stałe",
      "Polecenie zapłaty", "Wypłata gotówki"⟩
  | .member .portugal, .eu .pt =>
    some ⟨"Manutenção de conta", "Disponibilização de um cartão de débito", "Disponibilização de um cartão de crédito",
      "Descoberto", "Transferência a crédito", "Ordem permanente",
      "Débito direto", "Levantamento de numerário"⟩
  | .member .romania, .eu .ro =>
    some ⟨"Administrarea contului", "Furnizarea unui card de debit", "Furnizarea unui card de credit",
      "Descoperitul de cont", "Transfer credit", "Ordine de plată programată",
      "Debitare directă", "Retrageri de numerar"⟩
  | .member .slovenia, .eu .sl =>
    some ⟨"Vodenje računa", "Izdaja debetne kartice", "Izdaja kreditne kartice",
      "Prekoračitev", "Kreditno plačilo", "Trajni nalog",
      "Direktna obremenitev", "Dvig gotovine"⟩
  | .member .slovakia, .eu .sk =>
    some ⟨"Vedenie účtu", "Poskytnutie debetnej karty", "Poskytnutie kreditnej karty",
      "Prečerpanie", "Úhrady", "Trvalý príkaz",
      "Inkaso", "Výbery hotovosti"⟩
  | .member .finland, .eu .fi =>
    some ⟨"Tilin ylläpito", "Debit-kortin tarjoaminen", "Luottokortin tarjoaminen",
      "Tilinylitys", "Tilisiirto", "Toistuva maksu",
      "Suoraveloitus", "Käteisnosto"⟩
  | .member .finland, .eu .sv =>
    some ⟨"Tillhandahållande av konto", "Tillhandahållande av debetkort", "Tillhandahållande av kreditkort",
      "Övertrasseringsrätt", "Girering", "Stående överföring",
      "Direktdebitering", "Kontantuttag"⟩
  | .member .sweden, .eu .sv =>
    some ⟨"Tillhandahållande av konto", "Tillhandahållande av debetkort", "Tillhandahållande av kreditkort",
      "Kontokredit", "Betalning", "Stående överföring",
      "Autogiro", "Kontantuttag"⟩
  | .iceland, .icelandic =>
    some ⟨"Rekstur reiknings", "Útvegun debetkorts", "Útvegun kreditkorts",
      "Yfirdráttur", "Millifærsla", "Reglulegar millifærslur",
      "Beingreiðsla", "Úttekt reiðufjár"⟩
  | .liechtenstein, .eu .de =>
    some ⟨"Kontoführung", "Bereitstellung einer Debitkarte", "Bereitstellung einer Kreditkarte",
      "Eingeräumte Kreditlimite", "Überweisung", "Dauerauftrag",
      "Lastschrift", "Bargeldauszahlung"⟩
  | .norway, .norwegian =>
    some ⟨"Forvaltning av konto", "Utstedelse av debetkort", "Utstedelse av kredittkort",
      "Kredittmulighet", "Kontobetalinger", "Faste betalingsoppdrag",
      "Direktebelastning", "Uttak av kontanter"⟩
  | _, _ => none

/-- Art. 2, Withdrawal Agreement Arts. 126 and 127 and EEA Joint Committee Decision 171/2021:
    when the EU terminology or its EEA extension applies to this territory. -/
def terminologyInForce (t : Territory) (onDate : Date) : Bool :=
  match t with
  | .member _ => decide (entryIntoForce ≤ onDate)
  | .unitedKingdom => decide (entryIntoForce ≤ onDate ∧ onDate ≤ (⟨2020, 12, 31⟩ : Date))
  | .iceland | .liechtenstein | .norway => decide ((⟨2024, 2, 1⟩ : Date) ≤ onDate)

/-- Art. 1 with Directive 2014/92/EU, Arts. 3(5) and 6: the standard label for a common service
    actually included in the applicable national list. Supply the common-service portion of the
    list in force on that date. A national list can include further services with local terminology. -/
def selectedTerm? (t : Territory) (lang : TableLanguage) (onDate : Date)
    (nationalList : List Service) (service : Service) : Option String :=
  if terminologyInForce t onDate && nationalList.contains service then
    (publishedTable t lang).map (fun terms => terms.label service)
  else none

/-- Art. 1 and Directive 2014/92/EU, Art. 3(5): publication of an Annex label cannot add
    that service to the national list. -/
theorem unlisted_service_has_no_selected_term (t : Territory) (l : TableLanguage) (d : Date)
    (services : List Service) (s : Service) (h : s ∉ services) :
    selectedTerm? t l d services s = none := by
  simp [selectedTerm?, h]

/-- Art. 1 and Annex: every present EU Member State has a table in at least one of the
    official EU languages. -/
theorem every_member_has_a_table (s : MemberState) :
    EuLaw.Institutions.OfficialJournal.officialLanguages.any
      (fun l => (publishedTable (.member s) (.eu l)).isSome) = true := by
  cases s <;> decide

end EuLaw.Finance.PaymentAccountTerms
