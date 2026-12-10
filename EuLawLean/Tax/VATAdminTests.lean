import EuLawLean.Tax.VATAdmin

/-!
# Tests: Directive 2008/9/EC, Regulation (EU) No 904/2010, Implementing Regulation (EU)
# No 282/2011

Realistic scenarios checked with `#guard` and `decide`. Dates in 2026 and 2027; holidays are
passed explicitly where working days matter.
-/

namespace EuLaw.Tax.VATAdmin.Tests

open EuLaw.Time EuLaw.Tax.VAT EuLaw.Tax.VATAdmin

/-! ## Directive 2008/9: periods, deadlines and minimum amounts -/

def year2025 : RefundPeriod := ⟨2025, 1, 12⟩
def q1to3_2026 : RefundPeriod := ⟨2026, 1, 9⟩
def q4_2026 : RefundPeriod := ⟨2026, 10, 12⟩
def novDec2026 : RefundPeriod := ⟨2026, 11, 12⟩
def janFeb2026 : RefundPeriod := ⟨2026, 1, 2⟩
def year2009 : RefundPeriod := ⟨2009, 1, 12⟩

-- Art. 16: validity of periods.
#guard year2025.valid && q1to3_2026.valid && q4_2026.valid && novDec2026.valid
#guard !janFeb2026.valid
#guard !(RefundPeriod.valid ⟨2026, 5, 4⟩)

-- Art. 17: EUR 400 for Jan-Sep, EUR 50 for the year or its remainder.
#guard q1to3_2026.minAmount == 400 && year2025.minAmount == 50 && q4_2026.minAmount == 50
#guard !(q1to3_2026.amountSufficient 399) && q1to3_2026.amountSufficient 400
#guard novDec2026.amountSufficient 50

-- Art. 15(1): 30 September of the following year; 2009 periods by 31 March 2011.
#guard year2025.deadline == ⟨2026, 9, 30⟩
#guard year2009.deadline == ⟨2011, 3, 31⟩
#guard year2025.submittedInTime ⟨2026, 9, 30⟩ true
#guard !(year2025.submittedInTime ⟨2026, 10, 1⟩ true)   -- Elsacom: preclusive
#guard !(year2025.submittedInTime ⟨2026, 3, 1⟩ false)   -- incomplete: not "submitted"

-- Art. 28: regime by submission date.
#guard regime ⟨2009, 12, 31⟩ == .eighthDirective
#guard regime ⟨2010, 1, 1⟩ == .dir2008_9

/-! ## Directive 2008/9: scope and amount -/

-- A German consultancy buying in France, no French establishment, no French supplies.
def deConsultant : Applicant := {}
#guard deConsultant.eligible
-- Art. 3(b)(ii): reverse-charged supplies in France do not count as "other supplies".
#guard ({ otherSuppliesInRefundMS := false } : Applicant).inScope
-- Art. 18(1)(c): a small enterprise under the exemption is blocked by its own Member State.
#guard !({ smallEnterpriseExempt := true } : Applicant).eligible
-- Art. 3(a): a fixed establishment in the Member State of refund excludes the procedure.
#guard !({ establishedInRefundMS := true } : Applicant).eligible
-- Art. 4(b): VAT wrongly charged on an exempt intra-Community supply is not refunded here.
#guard !({ exemptSupply := true } : InvoiceFlags).refundable

-- Art. 6: EUR 1 000 of deductible VAT, 80 % proportion: EUR 800.
#guard refundableCents 100000 80 == 80000
#guard refundableCents 100000 150 == 100000

-- Art. 10: copies above EUR 1 000, fuel above EUR 250.
#guard copyMayBeRequired 1000 false false && !copyMayBeRequired 999 false false
#guard copyMayBeRequired 250 true false && !copyMayBeRequired 249 true false
#guard copyMayBeRequired 10 false true
#guard ExpenseCode.accommodation.number == 6 && ExpenseCode.other.needsDescription

/-! ## Directive 2008/9: decision, payment, interest -/

def received : Date := ⟨2026, 1, 15⟩

-- Art. 19(2): four months.
#guard decisionDeadline received .none == (⟨2026, 5, 15⟩ : Date).toDays
-- Art. 21: reply on 20 February: two months after it (20 April), but at least six months.
#guard decisionDeadline received (.additional ⟨2026, 2, 1⟩ (some ⟨2026, 2, 20⟩))
  == (⟨2026, 7, 15⟩ : Date).toDays
-- Request reaching the applicant on 1 May, no reply: 1 June + 2 months = 1 August.
#guard decisionDeadline received (.additional ⟨2026, 5, 1⟩ none) == (⟨2026, 8, 1⟩ : Date).toDays
-- Reply after the month allowed counts as no reply: 1 June + 2 months = 1 August.
#guard decisionDeadline received (.additional ⟨2026, 5, 1⟩ (some ⟨2026, 6, 20⟩))
  == (⟨2026, 8, 1⟩ : Date).toDays
-- Further additional information: eight months.
#guard decisionDeadline received .further == (⟨2026, 9, 15⟩ : Date).toDays

-- Art. 22(1): 10 working days after Friday 15 May 2026: Friday 29 May; with Whit Monday
-- (25 May 2026) as a holiday: Monday 1 June.
#guard paymentDeadline [] received .none == (⟨2026, 5, 29⟩ : Date).toDays
#guard paymentDeadline [⟨2026, 5, 25⟩] received .none == (⟨2026, 6, 1⟩ : Date).toDays

-- Art. 27: EUR 10 000 paid 30 days late at 6 % a year: EUR 49.31.
def late30 : LatePayment :=
  { lastPaymentDay := (⟨2026, 5, 29⟩ : Date).toDays, paidDay := (⟨2026, 6, 28⟩ : Date).toDays }
#guard late30.interestDays == 30
#guard late30.interestCents 1000000 600 == 4931
-- Art. 26: late information, no interest; documents received late, interest from then.
#guard ({ late30 with informationLate := true } : LatePayment).interestCents 1000000 600 == 0
#guard ({ late30 with documentsReceivedDay := (⟨2026, 6, 18⟩ : Date).toDays } : LatePayment).interestDays == 10

-- Arts. 22(2), 24(2), 23(2).
#guard amountPaid 80000 1500 true == 78500
#guard afterSuspension 80000 100000 == 0 && afterSuspension 80000 30000 == 50000
#guard silenceOutcome .nothing == .deemedRejected

/-! ## Regulation 904/2010 -/

-- Art. 10: three months, one month if already held.
#guard replyDeadline ⟨2026, 12, 10⟩ none false == (⟨2027, 3, 10⟩ : Date).toDays
#guard replyDeadline ⟨2026, 12, 10⟩ none true == (⟨2027, 1, 10⟩ : Date).toDays
-- Art. 6: forwarded to the central liaison office on 14 December.
#guard replyDeadline ⟨2026, 12, 10⟩ (some ⟨2026, 12, 14⟩) false == (⟨2027, 3, 14⟩ : Date).toDays

-- Art. 7(4a): two Member States' common request cannot be refused for burden or a recent enquiry.
#guard enquiryRefusable false .disproportionateBurden && !enquiryRefusable true .disproportionateBurden
#guard enquiryRefusable false (.recentEnquiry 18) && !enquiryRefusable true (.recentEnquiry 18)
#guard enquiryRefusable true .secretOrPublicPolicy
#guard !enquiryRefusable false .heldByBank

-- Art. 48(1): 15 calendar days; Art. 46: 10 days after the end of the month; Art. 51(2):
-- five working days.
#guard refundForwardingDeadline ⟨2026, 9, 20⟩ == (⟨2026, 10, 5⟩ : Date).toDays
#guard Limit904.ossReturnAndPayment.expiry [] ⟨2026, 3, 15⟩ == (⟨2026, 4, 10⟩ : Date).toDays
#guard Limit904.iossReturnAndPayment.expiry [] ⟨2026, 2, 3⟩ == (⟨2026, 3, 20⟩ : Date).toDays
#guard Limit904.acknowledgement.expiry [] ⟨2026, 12, 10⟩ == (⟨2026, 12, 17⟩ : Date).toDays

-- Art. 23(a): no returns for a year after the first missed deadline.
#guard presumedCeased ⟨2025, 11, 30⟩ ⟨2026, 12, 10⟩ false
#guard !presumedCeased ⟨2026, 1, 31⟩ ⟨2026, 12, 10⟩ false

-- CESOP: Q1 2026 data from providers by 30 April, to CESOP by 10 May; Q4 2026 by 31 January
-- and 10 February 2027.
#guard pspReportDeadline ⟨2026, 2, 15⟩ == ⟨2026, 4, 30⟩
#guard cesopTransmissionDeadline ⟨2026, 2, 15⟩ == ⟨2026, 5, 10⟩
#guard pspReportDeadline ⟨2026, 12, 10⟩ == ⟨2027, 1, 31⟩
#guard cesopTransmissionDeadline ⟨2026, 12, 10⟩ == ⟨2027, 2, 10⟩
#guard cesopRecordsUntil ⟨2026, 3, 1⟩ == ⟨2029, 12, 31⟩
#guard cesopRetentionUntil ⟨2026, 5, 10⟩ == ⟨2031, 12, 31⟩
-- 40 payments to a Chinese webshop, 10 through an EU acquirer: 30 to record.
#guard ({ crossBorderPayments := 40, payeePspInEU := 10 } : PayeeQuarter).recordedByPayerPsp == 30
#guard ({ crossBorderPayments := 25 } : PayeeQuarter).recordedByPayerPsp == 0

-- Reg 2026/1743: EPPO access from 17 August 2027; national VIES data until 30 June 2032;
-- central VIES from 1 July 2030.
#guard hasAccess .eppo .cesop ⟨2027, 8, 17⟩ true
#guard !hasAccess .eppo .cesop ⟨2027, 8, 16⟩ true
#guard !hasAccess .olaf .viesNational ⟨2032, 7, 1⟩ true
#guard !hasAccess .olaf .centralVies ⟨2030, 6, 30⟩ true && hasAccess .olaf .centralVies ⟨2030, 7, 1⟩ true
#guard hasAccess .eurofiscLiaisonOfficial .cesop ⟨2026, 12, 10⟩ true
#guard !hasAccess .otherOfficial .cesop ⟨2026, 12, 10⟩ true

/-! ## Implementing Regulation 282/2011: establishment and customer -/

-- Art. 11, Welmory: a server farm without staff is not a fixed establishment.
def serverFarm : Establishment :=
  { permanent := true, humanResources := false, technicalResources := true,
    canReceiveAndUse := true, canProvide := true, hasVatNumber := true }
#guard !serverFarm.fixedAsCustomer
def branch : Establishment :=
  { permanent := true, humanResources := true, technicalResources := true,
    canReceiveAndUse := true, canProvide := false }
#guard branch.fixedAsCustomer && !branch.fixedAsSupplier
-- Art. 53(2): a branch doing only invoicing does not intervene.
def salesBranch : Establishment := { branch with canProvide := true }
#guard !intervenes salesBranch true true false false
#guard intervenes salesBranch false false true false

-- Art. 10: decisions in Luxembourg, registered office in Ireland: Luxembourg.
#guard (BusinessSeat.place ⟨.LU, .IE, .IE⟩) == .LU

-- Arts. 18 and 19.
#guard customerStatus .otherService { validatedVatNumber := true, noVatNumberShown := false } == .taxable
#guard customerStatus .otherService { infoToContrary := true } == .undetermined
#guard customerStatus .tbeOrVirtual { infoToContrary := true } == .nonTaxable
#guard customerStatus .otherService
  { validatedVatNumber := true, noVatNumberShown := false, exclusivelyPrivate := true } == .nonTaxable

-- Arts. 21 and 24.
#guard b2bLocation .DE (some .AT) == .AT && b2bLocation .DE none == .DE
#guard (NonTaxableCustomer.natural .BE .FR false).location == .BE
#guard (NonTaxableCustomer.natural .BE .FR true).location == .FR

/-! ## Presumptions for electronically supplied services -/

def big : TbeSupplier := { currentYear := 2500000, previousYear := 2000000 }
def small : TbeSupplier := { currentYear := 40000, previousYear := 60000 }

def evFR : List Evidence := [⟨.billingAddress, .FR, false⟩, ⟨.ipAddress, .FR, false⟩]
def evSplit : List Evidence := [⟨.billingAddress, .FR, false⟩, ⟨.ipAddress, .DE, false⟩]
def evBank : List Evidence := [⟨.bankDetails, .DE, true⟩]

#guard evidencePresumption big evFR == some .FR
#guard evidencePresumption big evSplit == none
-- Two items of the same kind are one item.
#guard evidencePresumption big [⟨.ipAddress, .FR, false⟩, ⟨.ipAddress, .FR, false⟩] == none
-- Art. 24b second paragraph: one third-party item suffices for a small supplier.
#guard evidencePresumption small evBank == some .DE
#guard evidencePresumption big evBank == none
#guard !(({ currentYear := 100001 } : TbeSupplier).small)
-- Art. 24a(2): Wi-Fi on a train from Vienna: Austria.
#guard customerLocation big (.onBoard .AT) [] == some .AT
-- Art. 24d(1): an Italian SIM, but three items pointing to France: France.
def evFR3 : List Evidence :=
  [⟨.billingAddress, .FR, false⟩, ⟨.ipAddress, .FR, false⟩, ⟨.bankDetails, .FR, false⟩]
#guard customerLocation big (.mobile .IT) evFR3 == some .FR
#guard customerLocation big (.mobile .IT) evFR == some .IT

-- From the customer to the place of supply of `EuLaw.Tax.VAT`: an e-book sold by a German shop
-- above the EUR 10 000 threshold to a French consumer is taxed in France.
#guard (do
    let loc ← customerLocation big .otherChannel evFR
    let c ← toCustomer (customerStatus .tbeOrVirtual {}) loc
    pure (placeOfService { establishedIn := .DE, previousYear := 50000 } c
      .telecomBroadcastElectronic 30)) == some .FR

-- Art. 7 and Art. 9a.
#guard DigitalService.eBook.electronicallySupplied
#guard !DigitalService.professionalAdviceByEmail.electronicallySupplied
#guard ({ authorisesCharge := true, providerExplicitlyIndicated := true } : InterfaceRole).presumedSupplierEss
#guard !({ providerExplicitlyIndicated := true } : InterfaceRole).presumedSupplierEss
#guard ({ setsTerms := true } : InterfaceRole).facilitatesGoods
#guard !({ onlyListingOrRedirecting := true, setsTerms := true } : InterfaceRole).facilitatesGoods

-- Art. 45a: CMR plus carrier invoice from independent parties.
#guard transportPresumed false ⟨2026, 3, 5⟩ none
  [⟨.transportDocument, true⟩, ⟨.transportDocument, true⟩]
-- Transport by the acquirer: statement by 10 April for a March supply.
#guard transportPresumed true ⟨2026, 3, 5⟩ (some ⟨2026, 4, 10⟩)
  [⟨.transportDocument, true⟩, ⟨.otherDocument, true⟩]
#guard !transportPresumed true ⟨2026, 3, 5⟩ (some ⟨2026, 4, 11⟩)
  [⟨.transportDocument, true⟩, ⟨.otherDocument, true⟩]
#guard !twoItemsRule [⟨.transportDocument, true⟩, ⟨.transportDocument, false⟩]

/-! ## OSS and IOSS -/

-- Art. 57d(1): first supply 5 February 2026, notified 20 February (by 10 March): from 5 February.
#guard schemeStart .union ⟨2026, 2, 20⟩ (some ⟨2026, 2, 5⟩) ⟨2026, 1, 1⟩ == ⟨2026, 2, 5⟩
-- Notified on 15 March: too late, from 1 April.
#guard schemeStart .union ⟨2026, 3, 15⟩ (some ⟨2026, 2, 5⟩) ⟨2026, 1, 1⟩ == ⟨2026, 4, 1⟩
#guard schemeStart .union ⟨2026, 12, 10⟩ none ⟨2026, 1, 1⟩ == ⟨2027, 1, 1⟩
#guard schemeStart .importScheme ⟨2026, 12, 10⟩ none ⟨2026, 12, 14⟩ == ⟨2026, 12, 14⟩

-- Art. 57g: cessation.
#guard cessationEffective .union ⟨2026, 3, 10⟩ == ⟨2026, 4, 1⟩
#guard cessationEffective .union ⟨2026, 3, 20⟩ == ⟨2026, 7, 1⟩
#guard cessationEffective .importScheme ⟨2026, 3, 10⟩ == ⟨2026, 4, 1⟩
#guard cessationEffective .importScheme ⟨2026, 3, 20⟩ == ⟨2026, 5, 1⟩
#guard cessationEffective .union ⟨2026, 12, 10⟩ == ⟨2027, 1, 1⟩

-- Art. 58: exclusion.
#guard exclusionEffective .union .other ⟨2026, 2, 5⟩ == ⟨2026, 4, 1⟩
#guard exclusionEffective .importScheme .persistentFailure ⟨2026, 2, 5⟩ == ⟨2026, 2, 6⟩
#guard exclusionEffective .importScheme .other ⟨2026, 2, 5⟩ == ⟨2026, 3, 1⟩
#guard exclusionEffective .union (.changeOfEstablishment ⟨2026, 2, 17⟩) ⟨2026, 3, 1⟩ == ⟨2026, 2, 17⟩
#guard iossNumberValidUntil .other ⟨2026, 3, 1⟩ == some ⟨2026, 5, 1⟩
#guard iossNumberValidUntil .persistentFailure ⟨2026, 2, 6⟩ == none

-- Art. 58b: two-year quarantine.
#guard quarantineEnds .union ⟨2026, 2, 5⟩ false == some ⟨2028, 4, 1⟩
#guard quarantineEnds .importScheme ⟨2026, 2, 5⟩ true == none
#guard intermediaryBanUntil ⟨2026, 2, 5⟩ == ⟨2028, 3, 1⟩
#guard persistentFailure (List.replicate 3 { returnReminded := true, filedWithin10 := false })
#guard !persistentFailure (List.replicate 2 { returnReminded := true, filedWithin10 := false })
#guard persistentFailure [{ paymentReminded := true, unpaidAfter10Cents := 5000 },
  { paymentReminded := true, unpaidAfter10Cents := 50000 },
  { paymentReminded := true, unpaidAfter10Cents := 50000 }]
#guard persistentFailure [{ recordsWithheld := true }]

-- Art. 58a: two years without supplies.
#guard presumedCeasedOss ⟨2024, 12, 10⟩ ⟨2026, 12, 10⟩
#guard !presumedCeasedOss ⟨2024, 12, 11⟩ ⟨2026, 12, 10⟩

-- Arts. 60a, 63a, 61.
#guard Scheme.union.returnDue ⟨2026, 2, 15⟩ == ⟨2026, 4, 30⟩
#guard reminderDate .union ⟨2026, 2, 15⟩ == ⟨2026, 5, 10⟩
#guard reminderDate .importScheme ⟨2026, 1, 15⟩ == ⟨2026, 3, 10⟩
#guard correctionDeadline .union ⟨2026, 2, 15⟩ == ⟨2029, 4, 30⟩
#guard !correctedInLaterReturn ⟨2021, 4, 1⟩ && correctedInLaterReturn ⟨2021, 7, 1⟩

-- Art. 57c: a supplier established in Spain declares Spanish B2C services domestically.
#guard !unionSchemeCovers .ES [.ES] && unionSchemeCovers .PT [.ES]

/-! ## Universal checks -/

/-- Art. 17: the minimum for any period ending in December is EUR 50. -/
example : (List.range 12).all (fun m => (RefundPeriod.minAmount ⟨2026, m + 1, 12⟩) == 50) := by decide

/-- CESOP: for every quarter of 2024 to 2030 the provider's deadline precedes the Member State's
    transmission deadline. -/
example : ((List.range 7).flatMap (fun y => [1, 4, 7, 10].map (fun m => (⟨2024 + y, m, 1⟩ : Date)))).all
    (fun d => decide ((pspReportDeadline d).toDays < (cesopTransmissionDeadline d).toDays)) := by
  decide

end EuLaw.Tax.VATAdmin.Tests
