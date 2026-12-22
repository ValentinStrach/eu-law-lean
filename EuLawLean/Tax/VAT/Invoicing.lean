import EuLawLean.Tax.VAT.Place

/-!
# VAT Directive 2006/112/EC, Title XI, Chapters 3 and 4: invoices and accounting

Arts. 217 to 249 of Directive 2006/112/EC (consolidated version 02006L0112-20250414): invoices,
storage, records of platforms and of payment service providers. Amounts in cents.

The time limit of Art. 222 for intra-Community supplies is `PlaceRules.invoiceDeadline`.
-/

namespace EuLaw.Tax.VAT.Invoicing

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Concept and issue of invoices (Arts. 217 to 225) -/

/-- Arts. 217 to 219: a document. -/
structure Document where
  /-- Contains the information required by the Directive. -/
  complete : Bool
  /-- Issued and received in an electronic format. -/
  electronic : Bool
  /-- Art. 219: amends and refers specifically and unambiguously to the initial invoice. -/
  amendsInitial : Bool := false
  deriving Repr

/-- Art. 217: electronic invoice. -/
def Document.isElectronicInvoice (d : Document) : Bool := d.complete && d.electronic

/-- Arts. 218 and 219: accepted as an invoice: paper or electronic; a State may require electronic
    invoices from established traders for domestic supplies other than those of Art. 262. -/
def Document.accepted (d : Document) (mandate establishedSupplier domestic art262 : Bool) : Bool :=
  (d.complete || d.amendsInitial)
    && (d.electronic || !(mandate && establishedSupplier && domestic && !art262))

/-- Art. 218: without a national mandate, paper and electronic invoices are equal. -/
theorem paper_equal (c a e b i : Bool) :
    (⟨c, true, a⟩ : Document).accepted false e b i = (⟨c, false, a⟩ : Document).accepted false e b i := by
  cases c <;> cases a <;> rfl

/-- Art. 219a: whose invoicing rules apply. -/
inductive InvoicingRules where
  | stateOfSupply
  | stateOfSupplier
  /-- State of identification for the one-stop schemes. -/
  | stateOfIdentification
  deriving DecidableEq, Repr

/-- Art. 219a(2): derogations: one-stop schemes; supply outside the Community; supplier not
    established (or not intervening) with the customer liable, unless self-billing. -/
def invoicingRules (oneStopScheme outsideCommunity supplierEstablished customerLiable selfBilling :
    Bool) : InvoicingRules :=
  if oneStopScheme then .stateOfIdentification
  else if outsideCommunity || (!supplierEstablished && customerLiable && !selfBilling) then
    .stateOfSupplier
  else .stateOfSupply

/-- Art. 220(1): events requiring an invoice. -/
inductive Invoiceable where
  /-- (1) supply to a taxable person or non-taxable legal person. -/
  | toBusiness
  /-- (2) intra-Community distance sale, `unionScheme` when the one-stop scheme is used. -/
  | distanceSale (unionScheme : Bool)
  /-- (3) exempt intra-Community supply. -/
  | intraCommunity
  /-- (4) payment on account before a supply of goods under (1) or (2). -/
  | advanceForGoods
  /-- (5) payment on account by a business before completion of a service. -/
  | advanceForService (byBusiness : Bool)
  /-- Any other supply (to private customers). -/
  | toPrivate
  deriving DecidableEq, Repr

/-- Arts. 220 and 221: whether an invoice is required. `financialExempt`: service exempt under
    Art. 135(1)(a) to (g); `imposed`: national obligation of Art. 221(1) or (2); `released`: release
    of Art. 221(3) for domestic exempt supplies. -/
def invoiceRequired (i : Invoiceable) (financialExempt imposed released : Bool) : Bool :=
  if financialExempt then imposed
  else match i with
    | .toPrivate => imposed
    | .toBusiness | .advanceForGoods => !released
    | .distanceSale u => !u || imposed
    | .intraCommunity => true
    | .advanceForService b => (b && !released) || imposed

/-- Art. 220a(1)(a) and Art. 238(1)(a): EUR 100 by right, up to EUR 400 by option. -/
def simplifiedByRight : Nat := 10000

/-- Art. 238(1)(a). -/
def simplifiedByOption : Nat := 40000

/-- Arts. 220a and 238: whether a simplified invoice may be used. `amending`: Art. 219 document;
    `small`: small enterprise exempt under Art. 284; `difficult`: sector or technical difficulty of
    Art. 238(1)(b); `barred`: distance sale, intra-Community supply, or foreign supplier with the
    customer liable (Arts. 220a(2) and 238(3)). -/
def simplifiedAllowed (amount : Nat) (amending small difficult option238 barred : Bool) : Bool :=
  !barred && (amount ≤ simplifiedByRight || amending || small
    || (option238 && (amount ≤ simplifiedByOption || difficult)))

/-- Art. 220a(2): never for the barred supplies. -/
theorem barred_never (n : Nat) (a s d o : Bool) : simplifiedAllowed n a s d o true = false := rfl

/-- Art. 223: a summary invoice covers supplies whose tax becomes chargeable in one calendar month,
    or a longer period by national option. -/
def summaryAllowed (chargeable : List Date) (longerPeriodOption : Bool) : Bool :=
  longerPeriodOption || match chargeable with
    | [] => true
    | d :: ds => ds.all fun e => e.year == d.year && e.month == d.month

/-- Art. 224: self-billing: prior agreement and a procedure for accepting each invoice; the State may
    require the name of the supplier. -/
def selfBillingValid (priorAgreement acceptanceProcedure inSupplierName nameRequired : Bool) : Bool :=
  priorAgreement && acceptanceProcedure && (inSupplierName || !nameRequired)

/-- Arts. 225 and 235: specific conditions are possible when the issuer, or the origin of electronic
    invoices, is a country without a mutual assistance instrument. -/
def specificConditionsAllowed (mutualAssistance : Bool) : Bool := !mutualAssistance

/-! ## Content (Arts. 226 to 230) -/

/-- Art. 226: details of an invoice. -/
inductive Detail where
  | issueDate | sequentialNumber | supplierNumber | customerNumber | namesAndAddresses
  | quantityAndNature | supplyDate | cashAccounting | taxableAmount | rate | vatAmount
  | selfBilling | exemptionReference | reverseCharge | newTransportData
  | travelAgentsMargin | secondHandMargin | representative
  deriving DecidableEq, Repr

/-- Art. 226: circumstances that decide which details are due. -/
structure InvoiceContext where
  reverseCharge : Bool := false
  intraCommunitySupply : Bool := false
  /-- The date of supply or of the advance differs from the date of issue and can be determined. -/
  distinctSupplyDate : Bool := false
  cashAccounting : Bool := false
  selfBilled : Bool := false
  exempt : Bool := false
  newTransport : Bool := false
  travelAgents : Bool := false
  secondHand : Bool := false
  representative : Bool := false
  /-- Art. 226a: supplier not established, customer liable. -/
  foreignSupplier : Bool := false
  deriving Repr

/-- Arts. 226 and 226a: whether a detail is required. The VAT amount is left out under the margin
    schemes (Arts. 325 and 310); amounts and rate may be omitted under Art. 226a. -/
def InvoiceContext.requires (c : InvoiceContext) : Detail → Bool
  | .issueDate | .sequentialNumber | .supplierNumber | .namesAndAddresses | .quantityAndNature => true
  | .customerNumber => c.reverseCharge || c.intraCommunitySupply
  | .supplyDate => c.distinctSupplyDate
  | .cashAccounting => c.cashAccounting
  | .taxableAmount | .rate => !(c.foreignSupplier && c.reverseCharge)
  | .vatAmount => !(c.foreignSupplier && c.reverseCharge) && !c.travelAgents && !c.secondHand
  | .selfBilling => c.selfBilled
  | .exemptionReference => c.exempt
  | .reverseCharge => c.reverseCharge
  | .newTransportData => c.newTransport
  | .travelAgentsMargin => c.travelAgents
  | .secondHandMargin => c.secondHand
  | .representative => c.representative

/-- Art. 226(7a), (10a), (11a), (13) and (14): fixed mentions. -/
def Detail.mention : Detail → Option String
  | .cashAccounting => some "Cash accounting"
  | .selfBilling => some "Self-billing"
  | .reverseCharge => some "Reverse charge"
  | .travelAgentsMargin => some "Margin scheme — Travel agents"
  | .secondHandMargin => some "Margin scheme — Second-hand goods"
  | _ => none

/-- Art. 226b: minimum content of a simplified invoice: date, supplier, type of supply, VAT or the
    data to calculate it, and, for an amending document, the reference to the initial invoice. -/
def simplifiedComplete (date supplier typeOfSupply vatOrData amending reference : Bool) : Bool :=
  date && supplier && typeOfSupply && vatOrData && (!amending || reference)

/-- Arts. 226b, 227, 229 and 230: whether a State may impose a further detail: the customer's number
    (Art. 227) may be required from established traders for domestic supplies; a signature never
    (Art. 229); nothing outside Arts. 226, 227 and 230. -/
inductive ExtraRequirement where
  | customerNumber (establishedTrader : Bool)
  | signature
  /-- Art. 230: VAT in the national currency, whatever the currency of the invoice. -/
  | vatInNationalCurrency
  | anythingElse
  deriving DecidableEq, Repr

/-- Arts. 226b to 230. -/
def ExtraRequirement.lawful : ExtraRequirement → Bool
  | .customerNumber e => e
  | .signature | .anythingElse => false
  | .vatInNationalCurrency => true

/-! ## Paper and electronic invoices (Arts. 232 to 240) -/

/-- Art. 232: the recipient must accept electronic invoices, unless the State has made them mandatory
    (Art. 218) and waives acceptance between parties established there. -/
def electronicUsable (recipientAccepts mandate waiver bothEstablished : Bool) : Bool :=
  recipientAccepts || (mandate && waiver && bothEstablished)

/-- Art. 233: means of ensuring authenticity, integrity and legibility, chosen by the trader. -/
inductive Assurance where
  | businessControls (reliableAuditTrail : Bool)
  /-- (2)(a) advanced electronic signature with a qualified certificate. -/
  | qualifiedSignature
  /-- (2)(b) electronic data interchange with an agreement guaranteeing both qualities. -/
  | edi (agreementGuarantees : Bool)
  deriving DecidableEq, Repr

/-- Art. 233: whether the means is enough. -/
def Assurance.sufficient : Assurance → Bool
  | .businessControls r => r
  | .qualifiedSignature => true
  | .edi a => a

/-- Art. 233(1): how long the qualities must be ensured: from issue to the end of storage. -/
def assuredOn (issued storageEnd day : Date) : Bool := decide (issued ≤ day) && decide (day ≤ storageEnd)

/-- Art. 236: common details of a batch may appear once if all the data of each invoice stay
    accessible. -/
def commonDetailsOnce (sameRecipient allAccessible : Bool) : Bool := sameRecipient && allAccessible

/-- Art. 237: assessment report on the invoicing rules applicable from 1 January 2013. -/
def invoicingReportDue : Date := ⟨2016, 12, 31⟩

/-- Arts. 239 and 240: numbers to show in a State using the option of Art. 272(1)(b). -/
inductive NumberShown where
  | vatNumber
  | taxReference
  /-- Art. 240(1): both numbers. -/
  | both
  /-- Art. 240(2): one of the two, as the State decides. -/
  | either
  deriving DecidableEq, Repr

/-- Art. 239: without a VAT number, the tax reference; Art. 240: with one, both for the services of
    Arts. 44, 47, 50, 53 to 55 and the goods of Arts. 138 and 141, either for the rest. -/
def numberShown (hasVatNumber option240 listedSupply : Bool) : NumberShown :=
  if !hasVatNumber then .taxReference
  else if !option240 then .vatNumber
  else if listedSupply then .both else .either

/-! ## Accounting (Arts. 241 to 243) -/

/-- Art. 241: electronic storage: electronic equipment for processing and storage. -/
def isElectronicStorage (processedElectronically storedElectronically : Bool) : Bool :=
  processedElectronically && storedElectronically

/-- Arts. 242 and 243: records of a taxable person. -/
inductive Record where
  /-- Art. 242. -/
  | generalAccounts
  /-- Art. 243(1): goods sent for valuation, work or temporary use (Art. 17(2)(f) to (h)). -/
  | temporaryMovements
  /-- Art. 243(2): goods received for valuation or work. -/
  | goodsReceivedForWork
  /-- Art. 243(3): call-off stock, for both the supplier and the customer. -/
  | callOffStock
  deriving DecidableEq, Repr

/-- Arts. 242 and 243: which records are due. -/
def Record.due (sendsUnder17_2fgh receivesForWork callOff : Bool) : Record → Bool
  | .generalAccounts => true
  | .temporaryMovements => sendsUnder17_2fgh
  | .goodsReceivedForWork => receivesForWork
  | .callOffStock => callOff

/-- Art. 242a: platform records: due for facilitated supplies to non-taxable persons in the
    Community; kept 10 years from the end of the year of the transaction. -/
def platformRecordDue (facilitates toNonTaxable inCommunity : Bool) : Bool :=
  facilitates && toNonTaxable && inCommunity

/-- Art. 242a(2): last day of storage. -/
def platformRecordsUntil (transaction : Date) : Date := ⟨transaction.year + 10, 12, 31⟩

/-! ## Payment service providers (Arts. 243a to 243d) -/

/-- Art. 243a: persons and services covered: providers of Art. 1(1)(a) to (d) of Directive 2015/2366
    or exempt under its Art. 32; services of points (3) to (6) of its Annex I. -/
def providerCovered (art1Point : Char) (exempt32 : Bool) : Bool :=
  ['a', 'b', 'c', 'd'].contains art1Point || exempt32

/-- Art. 243a(2). -/
def serviceCovered (annexIPoint : Nat) : Bool := 3 ≤ annexIPoint && annexIPoint ≤ 6

/-- Art. 243c: location of the payer or the payee: by the IBAN or similar identifier, or else by the
    BIC of the provider acting for that person. -/
def locate (iban bic : Option PlaceRules.Place) : Option PlaceRules.Place := iban <|> bic

/-- Art. 243b(1): cross-border payment: from a Member State to another one or outside. -/
def crossBorder (payer payee : PlaceRules.Place) : Bool := payer.inCommunity && payer != payee

/-- Art. 243b(2): more than 25 cross-border payments to one payee in a calendar quarter. -/
def paymentThreshold : Nat := 25

/-- Art. 243b(2): the count is made per State and identifier, or per payee when the provider knows
    that several identifiers belong to the same person. -/
def countForPayee (perIdentifier : List Nat) (knownSamePayee : Bool) : Nat :=
  if knownSamePayee then perIdentifier.sum else perIdentifier.foldl max 0

/-- Art. 243b(2) and (3): whether the provider must keep records: the payer's provider is relieved
    when a provider of the payee is in a Member State, though the payments still count. -/
def mustRecord (count : Nat) (actsForPayer payeeProviderInCommunity : Bool) : Bool :=
  decide (paymentThreshold < count) && !(actsForPayer && payeeProviderInCommunity)

/-- Art. 243b(4)(a): three calendar years from the end of the year of the payment. -/
def paymentRecordsUntil (payment : Date) : Date := ⟨payment.year + 3, 12, 31⟩

/-- Art. 243d(1): content of the records; (c) and (f) only if available, (e) only when the payee has
    no payment account. -/
structure PaymentRecord where
  providerBic : Bool
  payeeName : Bool
  payeeIdentifier : Bool
  payeeProviderBic : Bool
  payments : Bool
  refunds : Bool
  deriving Repr

/-- Art. 243d(1): completeness. -/
def PaymentRecord.complete (r : PaymentRecord) (payeeHasAccount anyRefund : Bool) : Bool :=
  r.providerBic && r.payeeName && r.payeeIdentifier && (payeeHasAccount || r.payeeProviderBic)
    && r.payments && (!anyRefund || r.refunds)

/-- Art. 243d(2): details of each payment: date and time, amount and currency, States of origin or
    destination, reference, and whether it was initiated at the merchant's premises. -/
structure PaymentDetail where
  dateTime : Bool
  amountCurrency : Bool
  originOrDestination : Bool
  reference : Bool
  deriving Repr

/-- Art. 243d(2). -/
def PaymentDetail.complete (d : PaymentDetail) : Bool :=
  d.dateTime && d.amountCurrency && d.originOrDestination && d.reference

/-! ## Storage of invoices and access (Arts. 244 to 249) -/

/-- Art. 244: invoices to store: those issued, by whomever, and those received. -/
def mustStore (issuedForSelf received : Bool) : Bool := issuedForSelf || received

/-- Art. 245: place of storage: free if the invoices are available without undue delay; the State may
    require notification of a place abroad, and storage at home without full online access. -/
def storageAbroadAllowed (availableWithoutDelay notified notificationRequired homeRequired
    fullOnlineAccess : Bool) : Bool :=
  availableWithoutDelay && (notified || !notificationRequired) && (fullOnlineAccess || !homeRequired)

/-- Art. 245(2): full online access defeats a home storage requirement. -/
theorem online_access_enough (h : Bool) : storageAbroadAllowed true true true h true = true := by
  cases h <;> rfl

/-- Art. 247(1): the State of supply sets the storage period for its supplies, the State of
    establishment for invoices received. -/
def storageUntil (issued : Date) (nationalYears : Nat) : Date := issued.addMonths (12 * nationalYears)

/-- Art. 247(2) and (3): restrictions a State may add. -/
inductive StorageRestriction where
  | originalForm
  | electronicProofOfIntegrity (invoiceStoredElectronically : Bool)
  | banOnCountry (mutualAssistance accessRight : Bool)
  deriving DecidableEq, Repr

/-- Art. 247(2) and (3). -/
def StorageRestriction.lawful : StorageRestriction → Bool
  | .originalForm => true
  | .electronicProofOfIntegrity e => e
  | .banOnCountry m a => !(m && a)

/-- Art. 248: non-taxable persons store received invoices only if the State so requires. -/
def nonTaxableMustStore (stateRequires : Bool) : Bool := stateRequires

/-- Art. 248a: translation: for certain persons or cases, never as a general requirement. -/
def translationRequirementLawful (general : Bool) : Bool := !general

/-- Art. 249: authorities that may access electronic invoices online: those of the State of
    establishment and those of the State where the VAT is due. -/
def mayAccess (authority establishment taxDue : MemberState) : Bool :=
  authority == establishment || authority == taxDue

/-! ## Worked examples -/

example : simplifiedAllowed 10000 false false false false false = true := by decide
example : simplifiedAllowed 40000 false false false false false = false := by decide
example : simplifiedAllowed 40000 false false false true false = true := by decide
example : ({ reverseCharge := true, foreignSupplier := true } : InvoiceContext).requires .vatAmount
    = false := by decide
example : summaryAllowed [⟨2026, 3, 2⟩, ⟨2026, 3, 30⟩, ⟨2026, 4, 1⟩] false = false := by decide
example : crossBorder (.inState .FR) .outside = true := by decide
example : crossBorder .outside (.inState .FR) = false := by decide
example : mustRecord 25 false true = false ∧ mustRecord 26 false true = true := by decide
example : paymentRecordsUntil ⟨2026, 2, 14⟩ = ⟨2029, 12, 31⟩ := rfl

end EuLaw.Tax.VAT.Invoicing
