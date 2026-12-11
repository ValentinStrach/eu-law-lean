import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Finance.PaymentServices
import EuLawLean.Finance.MiCA
import EuLawLean.Finance.AMLD

/-!
# Transfer of Funds Regulation (EU) 2023/1113 (partial)

Regulation (EU) 2023/1113 of the European Parliament and of the Council of 31 May 2023 on
information accompanying transfers of funds and certain crypto-assets and amending Directive (EU)
2015/849 (recast), OJ L 150, 9.6.2023, p. 1, ELI http://data.europa.eu/eli/reg/2023/1113/oj.
It recasts Regulation (EU) 2015/847 and extends the "travel rule" to transfers of crypto-assets.

## Version used

Original text 32023R1113 (CELLAR). CELLAR records no amending act and no corrigendum, so the
original text is the text applicable on 11 December 2026. The amendments to Directive (EU)
2015/849 made by Art. 38 (crypto-asset service providers as obliged entities, the new AMLD
Arts. 19a, 19b and 24a, applicable from 30 December 2024) are modelled in `Finance/AMLD`; here
only their date is tied to Art. 40 (`application_eq_amld_crypto`). The references to Directive
(EU) 2015/849 (Arts. 4(5), 7(5), 8(1), 14(7), 16(4), 26, 28 to 31) point to a Directive repealed
from 10 July 2027 (see `Finance/AMLD`); the effect of that repeal on this Regulation is not
modelled.

## Checked figures and rules

* Art. 1: subject matter, at least one payment service provider (PSP) or crypto-asset service
  provider (CASP) in the Union; also internal controls for restrictive measures (Art. 23).
* Art. 2(1): transfers of funds in any currency sent or received by a PSP or intermediary PSP
  established in the Union; transfers of crypto-assets (crypto-ATMs included) where the CASP or
  intermediary CASP of the originator or beneficiary has its registered office in the Union.
* Art. 2(2): the services of Directive (EU) 2015/2366 Art. 3, points (a) to (m) and (o) are
  excluded; point (n) (intra-group transactions) is not.
* Art. 2(3): card, e-money instrument, mobile phone or similar device, used exclusively for goods
  or services and with its number accompanying all transfers: excluded, for funds and e-money
  tokens; not when used between natural persons acting as consumers.
* Art. 2(4): persons only converting paper documents or providing messaging, clearing or
  settlement; funds: withdrawal of cash from the payer's own account, payment of taxes, fines or
  levies to a public authority within a Member State, PSPs acting on their own behalf, cheque
  images; crypto: CASPs acting on their own behalf, person-to-person transfers without a CASP;
  e-money tokens are treated as crypto-assets.
* Art. 2(5): Member State option for domestic transfers of at most EUR 1 000 to an account
  permitting payment only for goods or services, payee PSP subject to Directive 2015/849,
  traceable by a unique transaction identifier.
* Art. 3(13), (14), (20): person-to-person transfer, crypto-asset (MiCA definition minus the
  MiCA Art. 2 exclusions and funds), self-hosted address.
* Art. 4(1), (2): full information on the payer (name, account number, address with country,
  official document number and customer number, or date and place of birth, LEI where the field
  exists and the payer provided it) and on the payee (name, account number, LEI on the same
  terms); Art. 4(3): unique transaction identifier when not to or from a payment account;
  Art. 4(4), (5): verification of the payer information, deemed done after CDD under Arts. 13
  and 40 of Directive 2015/849 or where its Art. 14(5) applies; Art. 4(6): no execution before
  full compliance.
* Art. 5(1): where all PSPs in the payment chain are in the Union, at least the account numbers
  (or the identifier); Art. 5(2): on request, within three working days, the full Art. 4
  information above EUR 1 000 (single or linked), names and account numbers otherwise;
  Art. 5(3): no verification of the payer information at or below EUR 1 000 unless the funds were
  received in cash or anonymous electronic money or there is reasonable suspicion.
* Art. 6(1): batch file from a single payer to payee PSPs outside the Union: individual
  transfers carry only the payer's account number (or identifier) if the batch file carries the
  verified information; Art. 6(2): payee PSP outside the Union and at most EUR 1 000, not linked:
  names and account numbers (derogation from Art. 4(1) only), with the same verification
  derogation as Art. 5(3).
* Art. 7(2): what the payee PSP must detect (Art. 5 information if the payer PSP is in the Union,
  Art. 4(1)(a) to (c) and 4(2)(a), (b) otherwise, also for batch files); Art. 7(3): verification
  of the payee information above EUR 1 000 before crediting; Art. 7(4): not at or below
  EUR 1 000 unless pay-out in cash or anonymous electronic money or suspicion; Art. 7(5): deemed
  verification.
* Art. 8(1): missing, incomplete or inadmissible information: reject, or request before or after
  crediting; Art. 8(2): repeated failures: warnings and deadlines then rejection, restriction or
  termination, or direct rejection, restriction or termination, and a report to the competent
  authority; Art. 9: a factor in the suspicion assessment.
* Arts. 10 to 13: the intermediary PSP keeps the information with the transfer, detects the
  Art. 5 or Art. 4 information (Art. 11(2)), rejects or requests before or after transmission when
  information is missing or inadmissible (Art. 12; "incomplete" is not listed), and takes missing
  information into account (Art. 13).
* Art. 14(1), (2): originator (name, distributed ledger address and account where used, account
  number off DLT, address or date and place of birth, LEI) and beneficiary (name, address and
  account, account number off DLT, LEI); Art. 14(3): identifier off DLT and not to or from an
  account; Art. 14(4): in advance of, or simultaneously or concurrently with, the transfer;
  Art. 14(5): self-hosted address: obtain and hold the information whatever the amount, and above
  EUR 1 000 assess whether the address is owned or controlled by the originator;
  Art. 14(6), (7): verification of the originator information, with no threshold;
  Art. 14(8): no initiation or execution before full compliance.
* Art. 15: batch file transfers of crypto-assets.
* Art. 16(1): the beneficiary CASP detects the Art. 14(1), (2) information; Art. 16(2): from a
  self-hosted address, obtain and hold, and above EUR 1 000 assess whether the address is owned
  or controlled by the beneficiary; Art. 16(3), (4): verification of the beneficiary information
  before making the crypto-assets available, no threshold.
* Art. 17(1): missing or incomplete information: reject or return, or request before making the
  crypto-assets available, without undue delay; Art. 17(2): repeated failures; Art. 18: factor.
* Arts. 19 to 22: the intermediary CASP transmits and retains the information, detects
  Art. 14(1)(a) to (c) and 14(2)(a) to (c), including to or from self-hosted addresses, rejects or
  returns, or requests before transmission; Art. 22: missing information is a factor.
* Art. 23: internal controls for restrictive measures; EBA guidelines by 30 December 2024.
* Art. 24: answers to enquiries of the AML/CFT authorities of the Member State of establishment.
* Art. 25(2): processing only for AML/CFT purposes; processing for commercial purposes
  prohibited.
* Art. 26(1): records of Arts. 4 to 7 (PSPs of payer and payee) and Arts. 14 to 16 (CASPs of
  originator and beneficiary) kept five years; Art. 26(2): then deleted, unless national law
  provides further retention of at most five years; Art. 26(3): proceedings pending on
  25 June 2015 (spent).
* Art. 29: the minimum sanctions of Art. 59(2) and (3) of Directive 2015/849 apply to the four
  listed breaches (repeated or systematic failure to send information; repeated, systematic or
  serious failure to retain records; failure to implement risk-based procedures; serious failure
  of an intermediary).
* Art. 33(2): report on Chapter VI by 31 December 2026 and every three years.
* Art. 35: agreements with countries and territories outside the Union: three conditions,
  provisional treatment as domestic from receipt of the request, two months to ask for more
  information, one month to notify, three months to decide, 18 months at the latest.
* Art. 36: EBA guidelines on Arts. 14 to 17 and 19 to 22 by 30 June 2024.
* Art. 37(2): report on self-hosted addresses by 1 July 2026; Art. 37(3): report on application
  by 30 June 2027.
* Art. 39: Regulation (EU) 2015/847 repealed with effect from the date of application.
* Art. 40: entry into force on the twentieth day following publication (9 June 2023), so
  29 June 2023; application from 30 December 2024, the same day as MiCA (Regulation (EU)
  2023/1114).

## Assumptions

* Amounts are in euro cents. Transfers in another currency or in crypto-assets enter as their
  EUR value at the time of the transfer (the text gives no conversion rule).
* "Linked" transfers (Arts. 5(2), 6(2), 7(3), (4)) are given as the list of amounts of the
  other transfers that appear to be linked; a transfer is at or below the threshold when its
  amount plus those amounts does not exceed EUR 1 000.
* The EUR 1 000 of Arts. 14(5) and 16(2) is "a transfer of an amount exceeding EUR 1 000": no
  aggregation of linked transfers, unlike Chapter II.
* The duties of the payer's PSP are modelled for a payer's PSP established in the Union.
  Art. 5(1) needs every PSP in the chain, intermediaries included, in the Union; Art. 6(2) needs
  the payee's PSP outside the Union; a transfer between two Union PSPs through a third-country
  intermediary falls under neither, so the full Art. 4 information is due whatever the amount.
* Art. 6(2) derogates from Art. 4(1) only: the payee's LEI under Art. 4(2)(c) is still due if
  the field exists and the payer provided it.
* Art. 7(2)(a) "the information referred to in Article 5" is read as the Art. 5(1) account
  numbers or identifier, for any transfer whose payer PSP is in the Union.
* Art. 14(3) is read literally: the identifier is due when the transfer is off DLT and neither
  side uses a crypto-asset account; if only one side uses an account, only that account number
  is listed.
* Art. 15 cites Art. 14(2), points (b) and (c), for the originator's address and account number;
  read as the DLT and off-DLT cases of Art. 14(1)(b) and (c), which are worded identically.
  Art. 21(1) cites "Article 15(1)", but Art. 15 has a single paragraph; read as Art. 15.
* The follow-up options are taken literally: the payee PSP and intermediary PSP may request
  information before or after crediting or transmission (Arts. 8(1)(b), 12(1)(b)); CASPs only
  before (Arts. 17(1)(b), 21(1)(b)); only CASPs may return; the intermediary PSP reacts to
  missing or inadmissible information but Art. 12(1) does not list "incomplete"; Arts. 13 and 22
  speak of missing information only.
* Art. 26(1) gives no starting point for the five years; the start date is an input. Art. 26(1)
  does not name intermediaries (Art. 19 separately requires intermediary CASPs to retain records).
* Art. 29: Art. 12 appears in points (c) and (d); any failure to implement effective risk-based
  procedures under Arts. 8, 12 or 17 is covered, without a seriousness condition.

Pending proposals were not checked against their text; none is modelled.

Not modelled: Arts. 27, 28, 30 to 32 and 34 (cooperation, sanctioning powers, publication,
whistleblowing, committee procedure) beyond the Art. 29 floor; the guidelines of Arts. 23, 25(4)
and 36; the amendments of Art. 38 (see `Finance/AMLD`); Annexes I and II.
-/

namespace EuLaw.Finance.TransferOfFunds

open EuLaw.Time

/-! ## Dates (Arts. 23, 33, 36, 37, 39 and 40) -/

/-- Art. 40: publication in the Official Journal, OJ L 150, 9.6.2023, p. 1. -/
def published : Date := ⟨2023, 6, 9⟩

/-- Art. 40, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2023, 6, 29⟩

/-- Art. 40, first paragraph: the date follows from the general rule of Regulation (EU)
    No 216/2013 as modelled in `OfficialJournal.entryIntoForce`. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 40, second paragraph: application from 30 December 2024. -/
def application : Date := ⟨2024, 12, 30⟩

/-- Art. 40: the Regulation applies from the same day as MiCA (Regulation (EU) 2023/1114). -/
theorem application_eq_mica : application = EuLaw.Finance.MiCA.application := rfl

/-- Art. 40 and Art. 38(8): the AMLD amendments made by Art. 38 apply from the same day. -/
theorem application_eq_amld_crypto : application = EuLaw.Finance.AMLD.cryptoDate := rfl

/-- Art. 39: Regulation (EU) 2015/847 is repealed with effect from the date of application. -/
def repealOf2015_847 : Date := application

/-- Art. 23: EBA guidelines on restrictive measures controls by 30 December 2024. -/
def restrictiveMeasuresGuidelines : Date := ⟨2024, 12, 30⟩

/-- Art. 36, first paragraph: EBA guidelines on Arts. 14 to 17 and 19 to 22 by 30 June 2024. -/
def cryptoGuidelines : Date := ⟨2024, 6, 30⟩

/-- Art. 37(2): Commission report on self-hosted addresses by 1 July 2026. -/
def selfHostedReport : Date := ⟨2026, 7, 1⟩

/-- Art. 37(3): Commission report on application and enforcement by 30 June 2027. -/
def applicationReport : Date := ⟨2027, 6, 30⟩

/-- Art. 33(2): report on Chapter VI by 31 December 2026 and every three years thereafter
    (`k = 0` is the first report). -/
def chapterVIReport (k : Nat) : Date := ⟨2026 + 3 * k, 12, 31⟩

/-- Art. 40 and Art. 37: the guidelines and reports come in order: crypto guidelines (Art. 36),
    application (Art. 40), self-hosted report (Art. 37(2)), first Chapter VI report (Art. 33(2)),
    application report (Art. 37(3)). -/
theorem dates_in_order :
    entryIntoForce < cryptoGuidelines ∧ cryptoGuidelines < application ∧
    application ≤ restrictiveMeasuresGuidelines ∧ restrictiveMeasuresGuidelines < selfHostedReport ∧
    selfHostedReport < chapterVIReport 0 ∧ chapterVIReport 0 < applicationReport := by
  decide

/-- Art. 33(2): the Chapter VI reports are three years apart. -/
theorem chapterVIReport_succ (k : Nat) :
    (chapterVIReport (k + 1)).year = (chapterVIReport k).year + 3 := by
  simp [chapterVIReport]; omega

/-- Arts. 39 and 40: the regime governing a transfer on a given day. -/
inductive Regime where
  /-- Before 30 December 2024: Regulation (EU) 2015/847 (funds only). -/
  | reg2015_847
  /-- From 30 December 2024: this Regulation (funds and crypto-assets). -/
  | reg2023_1113
  deriving DecidableEq, Repr

/-- Arts. 39 and 40: Regulation (EU) 2015/847 until 29 December 2024, this Regulation after. -/
def regime (d : Date) : Regime :=
  if application ≤ d then .reg2023_1113 else .reg2015_847

/-- Art. 40: the travel rule for crypto-assets (Chapter III) applies from 30 December 2024. -/
def cryptoRulesApply (d : Date) : Bool := regime d == .reg2023_1113

/-- Art. 40: the switch happens overnight from 29 to 30 December 2024. -/
theorem regime_switch :
    regime ⟨2024, 12, 29⟩ = .reg2015_847 ∧ regime ⟨2024, 12, 30⟩ = .reg2023_1113 := by
  decide

/-- Art. 40: on 11 December 2026 this Regulation applies. -/
theorem regime_11_december_2026 : regime ⟨2026, 12, 11⟩ = .reg2023_1113 := by decide

/-- Art. 40: once applicable, the Regulation stays applicable. -/
theorem regime_mono {a b : Date} (hab : a ≤ b) (ha : regime a = .reg2023_1113) :
    regime b = .reg2023_1113 := by
  unfold regime at *
  by_cases h : application ≤ a
  · have : application ≤ b := by
      show application.toDays ≤ b.toDays
      have h1 : application.toDays ≤ a.toDays := h
      have h2 : a.toDays ≤ b.toDays := hab
      omega
    simp [this]
  · simp [h] at ha

/-! ## Amounts -/

/-- Helper for Arts. 2(5), 5 to 7, 14(5) and 16(2): euros in cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Arts. 2(5), 5(2), 5(3), 6(2), 7(3), 7(4), 14(5) and 16(2): EUR 1 000, in cents. -/
def threshold : Nat := eur 1000

/-- Art. 5(2)(a): the threshold is the one of Art. 11(b)(ii) of Directive 2015/849 (in euros
    in `Finance/AMLD`). -/
theorem threshold_eq_amld : threshold = eur EuLaw.Finance.AMLD.transferThreshold := rfl

/-! ## Roles -/

/-- Arts. 4 to 22 (Chapters II and III): the service providers on which the Regulation places
    duties. -/
inductive Role where
  /-- Chapter II, Section 1 (Arts. 4 to 6). -/
  | payerPsp
  /-- Chapter II, Section 2 (Arts. 7 to 9). -/
  | payeePsp
  /-- Chapter II, Section 3 (Arts. 10 to 13). -/
  | intermediaryPsp
  /-- Chapter III, Section 1 (Arts. 14 and 15). -/
  | originatorCasp
  /-- Chapter III, Section 2 (Arts. 16 to 18). -/
  | beneficiaryCasp
  /-- Chapter III, Section 3 (Arts. 19 to 22). -/
  | intermediaryCasp
  deriving DecidableEq, Repr

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(3): a transfer made with a payment card, an electronic money instrument, a mobile
    phone or another digital or IT prepaid or postpaid device. -/
structure DeviceUse where
  /-- Art. 2(3): the transfer is carried out with such a device. -/
  viaDevice : Bool := false
  /-- Art. 2(3)(a): the device is used exclusively to pay for goods or services. -/
  goodsOrServicesOnly : Bool := false
  /-- Art. 2(3)(b): the number of the device accompanies all transfers flowing from the
      transaction. -/
  numberAccompanies : Bool := false
  /-- Art. 2(3), second subparagraph: transfer between natural persons acting as consumers. -/
  consumerToConsumer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(3): the device exclusion applies (both conditions met, not consumer to consumer). -/
def DeviceUse.excluded (u : DeviceUse) : Bool :=
  u.viaDevice && u.goodsOrServicesOnly && u.numberAccompanies && !u.consumerToConsumer

/-- Art. 2(3), second subparagraph: a consumer-to-consumer transfer by card stays in scope. -/
theorem consumer_card_in_scope (u : DeviceUse) (h : u.consumerToConsumer = true) :
    u.excluded = false := by
  simp [DeviceUse.excluded, h]

/-- Art. 2(4), second subparagraph: the exclusions for transfers of funds. -/
inductive FundsExclusion where
  /-- Point (a): the payer withdraws cash from the payer's own payment account. -/
  | ownCashWithdrawal
  /-- Point (b): taxes, fines or other levies paid to a public authority within a Member State. -/
  | levyToPublicAuthority
  /-- Point (c): payer and payee are PSPs acting on their own behalf. -/
  | pspsOnOwnBehalf
  /-- Point (d): cheque images exchanges, including truncated cheques. -/
  | chequeImages
  deriving DecidableEq, Repr

/-- Art. 2(4), third subparagraph: the exclusions for transfers of crypto-assets. -/
inductive CryptoExclusion where
  /-- Point (a): originator and beneficiary are CASPs acting on their own behalf. -/
  | caspsOnOwnBehalf
  /-- Point (b) and Art. 3(13): person-to-person transfer without any CASP. -/
  | personToPerson
  deriving DecidableEq, Repr

/-- Art. 2(5): the Member State option for certain domestic payments for goods or services. -/
structure DomesticOption where
  /-- Art. 2(5): the Member State has used the option. -/
  memberStateUses : Bool := false
  /-- Art. 2(5): transfer within the territory of that Member State. -/
  withinTerritory : Bool := false
  /-- Art. 2(5): the payee's account permits payment exclusively for goods or services. -/
  goodsOrServicesAccount : Bool := false
  /-- Art. 2(5)(a): the payee's PSP is subject to Directive (EU) 2015/849. -/
  payeePspSubjectToAmld : Bool := false
  /-- Art. 2(5)(b): traceable back through the payee by a unique transaction identifier. -/
  traceable : Bool := false
  /-- Art. 2(5)(c): amount in cents. -/
  amount : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 2(5): the Member State has disapplied the Regulation to this transfer. -/
def DomesticOption.disapplies (o : DomesticOption) : Bool :=
  o.memberStateUses && o.withinTerritory && o.goodsOrServicesAccount && o.payeePspSubjectToAmld &&
    o.traceable && decide (o.amount ≤ threshold)

/-- Art. 2(5)(c): the option never covers a transfer above EUR 1 000. -/
theorem domesticOption_le (o : DomesticOption) (h : o.disapplies = true) :
    o.amount ≤ threshold := by
  simp [DomesticOption.disapplies] at h
  exact h.2

/-- Art. 2(2): Directive (EU) 2015/2366 Art. 3, points (a) to (m) and (o), exclude a service
    from this Regulation; point (n), intra-group transactions, does not. -/
def psd2Excludes (g : EuLaw.Finance.PaymentServices.Exclusion) : Bool := g != .intraGroup

/-- Art. 2(1) to (5): the facts relevant to the scope of a transfer of funds. -/
structure FundsScope where
  /-- Art. 2(1): sent or received by a PSP or intermediary PSP established in the Union. -/
  unionPspInvolved : Bool
  /-- Art. 2(2): the PSD2 Art. 3 grounds applying to the service. -/
  psd2Grounds : List EuLaw.Finance.PaymentServices.Exclusion := []
  /-- Art. 2(3). -/
  device : DeviceUse := {}
  /-- Art. 2(4), second subparagraph. -/
  exclusions : List FundsExclusion := []
  /-- Art. 2(5). -/
  domestic : DomesticOption := {}
  deriving Repr

/-- Art. 2: the Regulation applies to the transfer of funds. -/
def FundsScope.applies (s : FundsScope) : Bool :=
  s.unionPspInvolved && !(s.psd2Grounds.any psd2Excludes) && !s.device.excluded &&
    s.exclusions.isEmpty && !s.domestic.disapplies

/-- Art. 2(2): an intra-group transaction (PSD2 Art. 3(n)) remains a transfer of funds under
    this Regulation, although it is outside PSD2. -/
theorem intraGroup_in_scope :
    FundsScope.applies { unionPspInvolved := true, psd2Grounds := [.intraGroup] } = true := by
  decide

/-- Art. 2(2): cash payments directly from payer to payee (PSD2 Art. 3(a)) are outside. -/
theorem cash_out_of_scope :
    FundsScope.applies { unionPspInvolved := true, psd2Grounds := [.cash] } = false := by
  decide

/-- Art. 2(1): without a Union PSP the Regulation does not apply. -/
theorem funds_needs_union_psp (s : FundsScope) (h : s.unionPspInvolved = false) :
    s.applies = false := by
  simp [FundsScope.applies, h]

/-- Art. 3(14): a crypto-asset within the meaning of MiCA, except the tokens excluded by MiCA
    Art. 2(3) and (4) (unique non-fungible tokens, financial instruments, funds other than
    e-money tokens). -/
def isCryptoAsset (t : EuLaw.Finance.MiCA.Token) : Bool :=
  EuLaw.Finance.MiCA.classify t != .outOfScope

/-- Art. 2(4), last subparagraph: e-money tokens are treated as crypto-assets. -/
theorem emt_is_cryptoAsset (t : EuLaw.Finance.MiCA.Token)
    (h : EuLaw.Finance.MiCA.classify t = .emt) : isCryptoAsset t = true := by
  simp [isCryptoAsset, h]

/-- Art. 3(20): a distributed ledger address linked neither to a CASP nor to a non-Union entity
    providing similar services is self-hosted. -/
def isSelfHosted (linkedToCasp linkedToSimilarNonUnionEntity : Bool) : Bool :=
  !linkedToCasp && !linkedToSimilarNonUnionEntity

/-- Art. 2(1) to (4): the facts relevant to the scope of a transfer of crypto-assets. -/
structure CryptoScope where
  /-- Art. 2(1): the CASP or intermediary CASP of the originator or of the beneficiary has its
      registered office in the Union. -/
  unionCaspInvolved : Bool
  /-- Art. 3(14): the asset transferred. -/
  token : EuLaw.Finance.MiCA.Token
  /-- Art. 2(3): applies to e-money tokens only. -/
  device : DeviceUse := {}
  /-- Art. 2(4), third subparagraph. -/
  exclusions : List CryptoExclusion := []
  deriving Repr

/-- Art. 2: the Regulation applies to the transfer of crypto-assets. -/
def CryptoScope.applies (s : CryptoScope) : Bool :=
  s.unionCaspInvolved && isCryptoAsset s.token &&
    !(EuLaw.Finance.MiCA.classify s.token == .emt && s.device.excluded) && s.exclusions.isEmpty

/-- Art. 2(4)(b) and Art. 3(10), (13): a transfer between two self-hosted addresses without a
    CASP is outside. -/
theorem personToPerson_out (s : CryptoScope) (h : CryptoExclusion.personToPerson ∈ s.exclusions) :
    s.applies = false := by
  have : s.exclusions.isEmpty = false := by
    cases hs : s.exclusions with
    | nil => simp [hs] at h
    | cons _ _ => rfl
  simp [CryptoScope.applies, this]

/-- Art. 2(3): the card exclusion is limited to transfers of funds and e-money tokens; other
    crypto-assets stay in scope whatever the device. -/
theorem device_irrelevant_for_other_tokens (s : CryptoScope)
    (h : EuLaw.Finance.MiCA.classify s.token = .other) :
    s.applies = (s.unionCaspInvolved && s.exclusions.isEmpty) := by
  simp only [CryptoScope.applies, isCryptoAsset, h]
  have e1 : (EuLaw.Finance.MiCA.Category.other != .outOfScope) = true := by decide
  have e2 : (EuLaw.Finance.MiCA.Category.other == .emt) = false := by decide
  simp [e1, e2]

/-! ## Transfers of funds: the payer's PSP (Arts. 4 to 6) -/

/-- Arts. 4 to 6: the items of information on the payer and the payee. -/
inductive Item where
  /-- Art. 4(1)(a). -/
  | payerName
  /-- Art. 4(1)(b). -/
  | payerAccount
  /-- Art. 4(1)(c): address with country, official document number and customer number, or
      date and place of birth. -/
  | payerAddressOrIds
  /-- Art. 4(1)(d). -/
  | payerLei
  /-- Art. 4(2)(a). -/
  | payeeName
  /-- Art. 4(2)(b). -/
  | payeeAccount
  /-- Art. 4(2)(c). -/
  | payeeLei
  /-- Art. 4(3): unique transaction identifier. -/
  | uti
  deriving DecidableEq, Repr

/-- Arts. 4 to 7: a transfer of funds seen from a payer's PSP established in the Union. -/
structure FundsTransfer where
  /-- Amount in cents (EUR value). -/
  amount : Nat
  /-- Arts. 5(2), 6(2), 7(3), 7(4): amounts in cents of other transfers appearing linked. -/
  linked : List Nat := []
  /-- Arts. 5(1) and 6(2): the payee's PSP is established in the Union. -/
  payeePspInUnion : Bool
  /-- Art. 5(1): every intermediary PSP in the payment chain is established in the Union. -/
  intermediariesInUnion : Bool := true
  /-- Art. 4(3): the transfer is made to or from a payment account. -/
  viaPaymentAccount : Bool := true
  /-- Art. 4(1)(d): the field exists and the payer provided its LEI or equivalent. -/
  payerLeiProvided : Bool := false
  /-- Art. 4(2)(c): the field exists and the payer provided the payee's LEI or equivalent. -/
  payeeLeiProvided : Bool := false
  /-- Arts. 5(3)(a), 6(2)(a): funds received in cash or anonymous electronic money. -/
  cashOrAnonymous : Bool := false
  /-- Arts. 5(3)(b), 6(2)(b): reasonable grounds for suspecting ML or TF. -/
  suspicion : Bool := false
  deriving DecidableEq, Repr

namespace FundsTransfer

/-- Arts. 5(2), 6(2): the transfer together with the transfers that appear to be linked. -/
def aggregate (t : FundsTransfer) : Nat := t.amount + t.linked.sum

/-- Arts. 5(2)(b), 6(2): not exceeding EUR 1 000, alone or with linked transfers. -/
def lowValue (t : FundsTransfer) : Bool := decide (t.aggregate ≤ threshold)

/-- Art. 5(1): all PSPs involved in the payment chain are established in the Union. -/
def allInUnion (t : FundsTransfer) : Bool := t.payeePspInUnion && t.intermediariesInUnion

end FundsTransfer

/-- Arts. 4 to 6: which information regime the payer's PSP applies. -/
inductive FundsRule where
  /-- Art. 5(1): within the Union. -/
  | withinUnion
  /-- Art. 6(2): payee PSP outside the Union, at most EUR 1 000, not linked. -/
  | lowValueOutside
  /-- Art. 4(1), (2): full information. -/
  | full
  deriving DecidableEq, Repr

/-- Arts. 4 to 6: the regime of a transfer. -/
def rule (t : FundsTransfer) : FundsRule :=
  if t.allInUnion then .withinUnion
  else if !t.payeePspInUnion && t.lowValue then .lowValueOutside
  else .full

/-- Art. 4(1)(b), 4(2)(b), 4(3): the account numbers, or the unique transaction identifier
    when the transfer is not made to or from a payment account. -/
def idents (viaPaymentAccount : Bool) : List Item :=
  if viaPaymentAccount then [.payerAccount, .payeeAccount] else [.uti]

/-- Art. 4(1)(d), 4(2)(c): the LEIs, where the field exists and they were provided. -/
def leiItems (t : FundsTransfer) : List Item :=
  (if t.payerLeiProvided then [.payerLei] else []) ++
    (if t.payeeLeiProvided then [.payeeLei] else [])

/-- Art. 4(1) to (3): the full information on the payer and the payee. -/
def fullInfo (t : FundsTransfer) : List Item :=
  [.payerName, .payerAddressOrIds, .payeeName] ++ leiItems t ++ idents t.viaPaymentAccount

/-- Arts. 4 to 6: the information that must accompany the transfer. -/
def accompanying (t : FundsTransfer) : List Item :=
  match rule t with
  | .withinUnion => idents t.viaPaymentAccount
  | .lowValueOutside =>
    [.payerName, .payeeName] ++ (if t.payeeLeiProvided then [.payeeLei] else []) ++
      idents t.viaPaymentAccount
  | .full => fullInfo t

/-- Arts. 4(4), 5(3), 6(2) second subparagraph: the payer's PSP must verify the payer
    information before transferring. -/
def verificationRequired (t : FundsTransfer) : Bool :=
  match rule t with
  | .full => true
  | _ => !t.lowValue || t.cashOrAnonymous || t.suspicion

/-- Art. 4(5), 7(5), 14(7), 16(4): verification is deemed done after CDD. -/
structure PriorCdd where
  /-- Point (a): identity verified under Art. 13 of Directive 2015/849 and the information
      retained under its Art. 40. -/
  verifiedAndRetained : Bool := false
  /-- Point (b): Art. 14(5) of Directive 2015/849 (existing customers) applies. -/
  existingCustomer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(5), 7(5), 14(7), 16(4): verification deemed to have taken place. -/
def PriorCdd.deemedVerified (p : PriorCdd) : Bool := p.verifiedAndRetained || p.existingCustomer

/-- Art. 4(6): the payer's PSP may execute once the required information accompanies the
    transfer and, where required, has been verified. -/
def mayExecute (t : FundsTransfer) (provided : List Item) (verified : Bool) : Bool :=
  (accompanying t).all (fun i => provided.contains i) && (!verificationRequired t || verified)

/-- Art. 4(3), 5(1), 6(2)(b): the account numbers (or the identifier) always accompany the
    transfer. -/
theorem idents_always (t : FundsTransfer) (i : Item) (h : i ∈ idents t.viaPaymentAccount) :
    i ∈ accompanying t := by
  unfold accompanying
  cases rule t <;> simp [fullInfo, h]

/-- Art. 5(1): within the Union the payer's name need not accompany the transfer. -/
theorem withinUnion_no_name (t : FundsTransfer) (h : t.allInUnion = true) :
    Item.payerName ∉ accompanying t := by
  have hr : rule t = .withinUnion := by simp [rule, h]
  unfold accompanying
  rw [hr]
  cases t.viaPaymentAccount <;> simp [idents]

/-- Art. 4(1)(a), 6(2)(a): outside the Union the payer's name always accompanies the transfer. -/
theorem outside_name (t : FundsTransfer) (h : t.allInUnion = false) :
    Item.payerName ∈ accompanying t := by
  unfold accompanying
  cases hr : rule t with
  | withinUnion => simp [rule, h] at hr; split at hr <;> cases hr
  | lowValueOutside => simp
  | full => simp [fullInfo]

/-- Art. 6(2): the low-value regime is reached only at or below EUR 1 000. -/
theorem lowValueOutside_le (t : FundsTransfer) (h : rule t = .lowValueOutside) :
    t.aggregate ≤ threshold := by
  unfold rule at h
  by_cases h1 : t.allInUnion = true
  · simp [h1] at h
  · by_cases h2 : t.lowValue = true
    · simpa [FundsTransfer.lowValue] using h2
    · simp [h1, h2] at h

/-- Arts. 4 and 6(2): above EUR 1 000 (alone or linked), a transfer leaving the Union carries
    the full information. -/
theorem full_above_threshold (t : FundsTransfer) (h1 : t.allInUnion = false)
    (h2 : threshold < t.aggregate) : rule t = .full := by
  have : t.lowValue = false := by simp [FundsTransfer.lowValue]; omega
  simp [rule, h1, this]

/-- Art. 5(2)(b), 6(2): a larger aggregate (more or larger linked transfers) can only make a
    transfer leave the low-value regime, never enter it. -/
theorem lowValue_antitone (t t' : FundsTransfer) (h : t.aggregate ≤ t'.aggregate)
    (h' : t'.lowValue = true) : t.lowValue = true := by
  simp only [FundsTransfer.lowValue, decide_eq_true_eq] at *
  omega

/-- Arts. 5(1) and 6(2): counterexample to "small transfers always travel light". Both end
    PSPs are in the Union but an intermediary is not: neither Art. 5 nor Art. 6(2) applies, so a
    EUR 500 transfer needs the full Art. 4 information and verification. -/
theorem thirdCountryIntermediary_full :
    rule { amount := eur 500, payeePspInUnion := true, intermediariesInUnion := false } = .full ∧
    verificationRequired
      { amount := eur 500, payeePspInUnion := true, intermediariesInUnion := false } = true := by
  decide

/-- Arts. 5(3) and 6(2): suspicion always requires verification. -/
theorem verification_of_suspicion (t : FundsTransfer) (h : t.suspicion = true) :
    verificationRequired t = true := by
  unfold verificationRequired
  cases rule t <;> simp [h]

/-- Arts. 4(4), 5(3), 6(2): above EUR 1 000 verification is always required. -/
theorem verification_above_threshold (t : FundsTransfer) (h : threshold < t.aggregate) :
    verificationRequired t = true := by
  have : t.lowValue = false := by simp [FundsTransfer.lowValue]; omega
  unfold verificationRequired
  cases rule t <;> simp [this]

/-- Art. 4(6): without verification, a transfer requiring it cannot be executed. -/
theorem no_execution_without_verification (t : FundsTransfer) (p : List Item)
    (h : verificationRequired t = true) : mayExecute t p false = false := by
  simp [mayExecute, h]

/-- Art. 5(3): non-vacuity: a EUR 200 domestic transfer by account, not in cash and without
    suspicion, may be executed with the account numbers only and without verification. -/
theorem small_domestic_executes :
    mayExecute { amount := eur 200, payeePspInUnion := true } [.payerAccount, .payeeAccount]
      false = true := by
  decide

/-- Art. 5(2): the period of three working days to answer a request of the payee's PSP or of an
    intermediary PSP, as the day number of its last day. -/
def requestDeadline (hol : List Date) (received : Date) : Date :=
  EuLaw.Competition.MergerProcedure.periodEnd hol received 3

/-- Art. 5(2)(a), (b): the information to make available on request. -/
def onRequest (t : FundsTransfer) : List Item :=
  if t.lowValue then [.payerName, .payeeName] ++ idents t.viaPaymentAccount else fullInfo t

/-- Art. 6(1): what each individual transfer of a batch file carries when the payee PSPs are
    outside the Union and the batch file carries the verified Art. 4(1) to (3) information. -/
def batchIndividual (viaPaymentAccount : Bool) : List Item :=
  if viaPaymentAccount then [.payerAccount] else [.uti]

/-- Art. 6(1): the batch derogation applies (single payer, payee PSPs outside the Union, batch
    file complete and verified). -/
def batchDerogation (singlePayer payeePspsOutside fileComplete fileVerified : Bool) : Bool :=
  singlePayer && payeePspsOutside && fileComplete && fileVerified

/-! ## Transfers of funds: the payee's PSP and intermediary PSPs (Arts. 7 to 13) -/

/-- Arts. 7 and 11: a transfer of funds received by the payee's PSP or an intermediary PSP. -/
structure Incoming where
  /-- Amount in cents. -/
  amount : Nat
  /-- Art. 7(3), (4): amounts in cents of other transfers appearing linked. -/
  linked : List Nat := []
  /-- Art. 7(2)(a), (b), 11(2): the payer's PSP is established in the Union. -/
  payerPspInUnion : Bool
  /-- Art. 11(2)(a), (b): the payee's PSP is established in the Union. -/
  payeePspInUnion : Bool := true
  /-- Art. 4(3): to or from a payment account. -/
  viaPaymentAccount : Bool := true
  /-- Art. 7(4)(a): pay-out in cash or anonymous electronic money. -/
  payoutCashOrAnonymous : Bool := false
  /-- Art. 7(4)(b): reasonable grounds for suspicion. -/
  suspicion : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(3), (4): at most EUR 1 000, alone or with linked transfers. -/
def Incoming.lowValue (r : Incoming) : Bool := decide (r.amount + r.linked.sum ≤ threshold)

/-- Art. 4(1)(a) to (c) and 4(2)(a), (b): the information checked for transfers from outside
    the Union (no LEI). -/
def art4Core (viaPaymentAccount : Bool) : List Item :=
  [.payerName, .payerAddressOrIds, .payeeName] ++ idents viaPaymentAccount

/-- Art. 7(2): the information whose absence the payee's PSP must detect. -/
def payeePspDetects (r : Incoming) : List Item :=
  if r.payerPspInUnion then idents r.viaPaymentAccount else art4Core r.viaPaymentAccount

/-- Art. 11(2): the information whose absence an intermediary PSP must detect. -/
def intermediaryPspDetects (r : Incoming) : List Item :=
  if r.payerPspInUnion && r.payeePspInUnion then idents r.viaPaymentAccount
  else art4Core r.viaPaymentAccount

/-- Art. 7(3), (4): the payee's PSP must verify the payee information before crediting. -/
def payeeVerificationRequired (r : Incoming) : Bool :=
  !r.lowValue || r.payoutCashOrAnonymous || r.suspicion

/-- Art. 7(2)(b): incoming transfers from outside the Union have no de minimis: the payer's
    name and address are checked whatever the amount (Art. 6(2) is only for outgoing transfers). -/
theorem incoming_outside_full (r : Incoming) (h : r.payerPspInUnion = false) :
    Item.payerName ∈ payeePspDetects r ∧ Item.payerAddressOrIds ∈ payeePspDetects r := by
  simp [payeePspDetects, art4Core, h]

/-- Art. 7(3): above EUR 1 000 the payee information is always verified. -/
theorem payeeVerification_above (r : Incoming) (h : threshold < r.amount) :
    payeeVerificationRequired r = true := by
  have : r.lowValue = false := by simp [Incoming.lowValue]; omega
  simp [payeeVerificationRequired, this]

/-- Art. 7(4): a cash pay-out requires verification at any amount. -/
theorem payeeVerification_cash (r : Incoming) (h : r.payoutCashOrAnonymous = true) :
    payeeVerificationRequired r = true := by
  simp [payeeVerificationRequired, h]

/-- Arts. 8(1), 12(1), 17(1), 21(1): the defects in the information that trigger follow-up. -/
inductive Defect where
  /-- Information missing. -/
  | missing
  /-- Information incomplete. -/
  | incomplete
  /-- Art. 7(1), 11(1): fields not filled in with admissible characters or inputs. -/
  | inadmissibleCharacters
  deriving DecidableEq, Repr

/-- Arts. 8(1), 12(1), 17(1), 21(1): whether the defect triggers the rejection-or-request duty
    of the role. -/
def triggersFollowUp : Role → Defect → Bool
  | .payeePsp, _ => true
  | .intermediaryPsp, d => d != .incomplete
  | .beneficiaryCasp, d => d != .inadmissibleCharacters
  | .intermediaryCasp, d => d != .inadmissibleCharacters
  | _, _ => false

/-- Arts. 9, 13, 18, 22: whether the defect is a factor in the suspicion assessment of the
    role. -/
def suspicionFactor : Role → Defect → Bool
  | .payeePsp, d => d != .inadmissibleCharacters
  | .beneficiaryCasp, d => d != .inadmissibleCharacters
  | .intermediaryPsp, d => d == .missing
  | .intermediaryCasp, d => d == .missing
  | _, _ => false

/-- Arts. 8(1), 12(1), 17(1), 21(1): the follow-up actions on receiving a defective transfer. -/
inductive FollowUp where
  /-- Points (a): reject the transfer. -/
  | reject
  /-- Arts. 17(1)(a), 21(1)(a): return the crypto-assets. -/
  | returnAssets
  /-- Points (b): request the information before crediting, making available or transmitting. -/
  | requestBefore
  /-- Arts. 8(1)(b), 12(1)(b): request the information after crediting or transmitting. -/
  | requestAfter
  deriving DecidableEq, Repr

/-- Arts. 8(1), 12(1), 17(1), 21(1): the follow-up actions open to each role. -/
def followUpAllowed : Role → FollowUp → Bool
  | .payeePsp, f => f != .returnAssets
  | .intermediaryPsp, f => f != .returnAssets
  | .beneficiaryCasp, f => f != .requestAfter
  | .intermediaryCasp, f => f != .requestAfter
  | _, _ => false

/-- Arts. 8(1)(b) and 17(1)(b): a PSP may credit first and request later; a CASP may not make
    the crypto-assets available before obtaining the information. -/
theorem crypto_request_only_before :
    followUpAllowed .payeePsp .requestAfter = true ∧
    followUpAllowed .beneficiaryCasp .requestAfter = false := by decide

/-- Art. 12(1): an incomplete (but not missing) item does not trigger the intermediary PSP's
    duty, while it triggers the payee PSP's (Art. 8(1)). -/
theorem intermediary_incomplete_gap :
    triggersFollowUp .intermediaryPsp .incomplete = false ∧
    triggersFollowUp .payeePsp .incomplete = true := by decide

/-- Arts. 8(2), 12(2), 17(2), 21(2): steps against a provider that repeatedly fails to provide
    the information. -/
inductive Step where
  /-- Point (a): warnings and deadlines. -/
  | warnings
  /-- Point (b): reject future transfers. -/
  | rejectFuture
  /-- Point (b): restrict the business relationship. -/
  | restrict
  /-- Point (b): terminate the business relationship. -/
  | terminate
  deriving DecidableEq, Repr

/-- Arts. 8(2), 12(2), 17(2), 21(2), point (b): a decisive step. -/
def Step.decisive (s : Step) : Bool := s != .warnings

/-- Arts. 8(2), 12(2), 17(2), 21(2): the reaction complies: a decisive step, or warnings
    alone while the information is then provided, and in every case a report to the competent
    authority (second subparagraph). -/
def repeatedFailureCompliant (steps : List Step) (stillMissingAfterWarnings reported : Bool) :
    Bool :=
  reported && (steps.any Step.decisive || (steps.contains .warnings && !stillMissingAfterWarnings))

/-- Arts. 8(2), 12(2), 17(2), 21(2), second subparagraph: without a report, never compliant. -/
theorem repeatedFailure_needs_report (s : List Step) (m : Bool) :
    repeatedFailureCompliant s m false = false := by
  simp [repeatedFailureCompliant]

/-- Art. 10: the intermediary PSP keeps every item received with the transfer. -/
def intermediaryRetains (received forwarded : List Item) : Bool :=
  received.all (fun i => forwarded.contains i)

/-! ## Transfers of crypto-assets (Arts. 14 to 22) -/

/-- Art. 14(1) to (3): the items of information on the originator and the beneficiary. -/
inductive CItem where
  /-- Art. 14(1)(a). -/
  | originatorName
  /-- Art. 14(1)(b): distributed ledger address. -/
  | originatorAddress
  /-- Art. 14(1)(b), (c): crypto-asset account number. -/
  | originatorAccount
  /-- Art. 14(1)(d): postal address with country, document and customer number, or date and
      place of birth. -/
  | originatorAddressOrIds
  /-- Art. 14(1)(e). -/
  | originatorLei
  /-- Art. 14(2)(a). -/
  | beneficiaryName
  /-- Art. 14(2)(b): distributed ledger address. -/
  | beneficiaryAddress
  /-- Art. 14(2)(b), (c): crypto-asset account number. -/
  | beneficiaryAccount
  /-- Art. 14(2)(d). -/
  | beneficiaryLei
  /-- Art. 14(3): unique transaction identifier. -/
  | uti
  deriving DecidableEq, Repr

/-- Arts. 14 to 22: a transfer of crypto-assets. -/
structure CryptoTransfer where
  /-- EUR value in cents. -/
  amount : Nat
  /-- Art. 14(1)(b), (c): registered on a network using DLT or similar technology. -/
  onDlt : Bool := true
  /-- Art. 14(1)(b), (c): a crypto-asset account of the originator exists and is used. -/
  originatorAccountUsed : Bool := false
  /-- Art. 14(2)(b), (c): a crypto-asset account of the beneficiary exists and is used. -/
  beneficiaryAccountUsed : Bool := false
  /-- Art. 14(1)(e): field exists and LEI provided by the originator. -/
  originatorLeiProvided : Bool := false
  /-- Art. 14(2)(d): field exists and the beneficiary's LEI provided by the originator. -/
  beneficiaryLeiProvided : Bool := false
  /-- Art. 14(5): made to a self-hosted address. -/
  toSelfHosted : Bool := false
  /-- Art. 16(2): made from a self-hosted address. -/
  fromSelfHosted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(1)(b), (c), 14(2)(b), (c), 14(3): the addresses, account numbers or identifier. -/
def cryptoIdents (t : CryptoTransfer) : List CItem :=
  if t.onDlt then
    [.originatorAddress] ++ (if t.originatorAccountUsed then [.originatorAccount] else []) ++
      [.beneficiaryAddress] ++ (if t.beneficiaryAccountUsed then [.beneficiaryAccount] else [])
  else
    (if t.originatorAccountUsed then [.originatorAccount] else []) ++
      (if t.beneficiaryAccountUsed then [.beneficiaryAccount] else []) ++
      (if !t.originatorAccountUsed && !t.beneficiaryAccountUsed then [.uti] else [])

/-- Art. 14(1)(e), 14(2)(d): the LEIs, where the field exists and they were provided. -/
def cryptoLei (t : CryptoTransfer) : List CItem :=
  (if t.originatorLeiProvided then [.originatorLei] else []) ++
    (if t.beneficiaryLeiProvided then [.beneficiaryLei] else [])

/-- Art. 14(1) to (3): the information on the originator and the beneficiary. -/
def cryptoRequired (t : CryptoTransfer) : List CItem :=
  [.originatorName, .originatorAddressOrIds, .beneficiaryName] ++ cryptoLei t ++ cryptoIdents t

/-- Art. 14: no de minimis threshold: the information required does not depend on the amount. -/
theorem cryptoRequired_amount (t : CryptoTransfer) (a : Nat) :
    cryptoRequired { t with amount := a } = cryptoRequired t := rfl

/-- Arts. 5(1), 6(2) and 14: contrast with funds, where the amount changes the information
    due (EUR 500 against EUR 5 000 to a third-country PSP). -/
theorem funds_amount_matters :
    accompanying { amount := eur 500, payeePspInUnion := false } ≠
      accompanying { amount := eur 5000, payeePspInUnion := false } := by
  decide

/-- Art. 14(5), second subparagraph: above EUR 1 000 to a self-hosted address, the originator's
    CASP assesses whether the address is owned or controlled by the originator. -/
def originatorOwnershipCheck (t : CryptoTransfer) : Bool :=
  t.toSelfHosted && decide (threshold < t.amount)

/-- Art. 16(2), second subparagraph: above EUR 1 000 from a self-hosted address, the
    beneficiary's CASP assesses whether the address is owned or controlled by the beneficiary. -/
def beneficiaryOwnershipCheck (t : CryptoTransfer) : Bool :=
  t.fromSelfHosted && decide (threshold < t.amount)

/-- Art. 14(5), first subparagraph, and 16(2), first subparagraph: for a self-hosted address,
    the CASP obtains and holds the information and keeps the transfer individually
    identifiable, whatever the amount. -/
def obtainAndHold (r : Role) (t : CryptoTransfer) : Bool :=
  match r with
  | .originatorCasp => t.toSelfHosted
  | .beneficiaryCasp => t.fromSelfHosted
  | _ => false

/-- Art. 14(5): exactly EUR 1 000 does not trigger the ownership assessment; one cent more does. -/
theorem ownership_boundary :
    originatorOwnershipCheck { amount := eur 1000, toSelfHosted := true } = false ∧
    originatorOwnershipCheck { amount := eur 1000 + 1, toSelfHosted := true } = true := by
  decide

/-- Art. 14(5): the assessment duty grows with the amount. -/
theorem originatorOwnershipCheck_mono (t : CryptoTransfer) {a b : Nat} (hab : a ≤ b)
    (h : originatorOwnershipCheck { t with amount := a } = true) :
    originatorOwnershipCheck { t with amount := b } = true := by
  simp [originatorOwnershipCheck] at *
  exact ⟨h.1, by omega⟩

/-- Art. 14(5): below the threshold the information is still obtained and held. -/
theorem selfHosted_small_still_held (t : CryptoTransfer) (h : t.toSelfHosted = true) :
    obtainAndHold .originatorCasp t = true := by
  simp [obtainAndHold, h]

/-- Art. 14(4): the information is submitted in advance of, or simultaneously or concurrently
    with, the transfer (times as numbers on one clock). -/
def submissionTimely (infoTime transferTime : Nat) : Bool := decide (infoTime ≤ transferTime)

/-- Art. 14(6) to (8): the originator's CASP may initiate or execute the transfer once it holds
    the information, has verified the originator information (no threshold) and, where
    required, has assessed the self-hosted address. -/
def cryptoMayExecute (t : CryptoTransfer) (held : List CItem) (verified assessed : Bool) : Bool :=
  (cryptoRequired t).all (fun i => held.contains i) && verified &&
    (!originatorOwnershipCheck t || assessed)

/-- Art. 14(6), (8): unlike Arts. 5(3) and 6(2), no amount dispenses with verification. -/
theorem crypto_verification_always (t : CryptoTransfer) (h : List CItem) (a : Bool) :
    cryptoMayExecute t h false a = false := by
  simp [cryptoMayExecute]

/-- Art. 15: what each individual transfer of a batch file from a single originator carries. -/
def cryptoBatchIndividual (t : CryptoTransfer) : List CItem :=
  if t.onDlt then [.originatorAddress]
  else if t.originatorAccountUsed then [.originatorAccount] else [.uti]

/-- Art. 16(1): the information whose absence the beneficiary's CASP must detect. -/
def beneficiaryCaspDetects (t : CryptoTransfer) : List CItem := cryptoRequired t

/-- Art. 16(3): the beneficiary's CASP verifies the beneficiary information before making the
    crypto-assets available, and the ownership assessment where Art. 16(2) requires it. -/
def mayMakeAvailable (t : CryptoTransfer) (verified assessed : Bool) : Bool :=
  verified && (!beneficiaryOwnershipCheck t || assessed)

/-- Art. 20: the information whose absence an intermediary CASP must detect: points (a) to (c)
    of Art. 14(1) and (2), not the postal address or the LEI. -/
def intermediaryCaspDetects (t : CryptoTransfer) : List CItem :=
  [.originatorName, .beneficiaryName] ++ cryptoIdents t

/-- Art. 20: the intermediary CASP checks a subset of what the beneficiary CASP checks. -/
theorem intermediaryCasp_subset (t : CryptoTransfer) (i : CItem)
    (h : i ∈ intermediaryCaspDetects t) : i ∈ beneficiaryCaspDetects t := by
  simp [intermediaryCaspDetects, beneficiaryCaspDetects, cryptoRequired] at *
  rcases h with h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))

/-- Art. 19: the intermediary CASP transmits every item received with the transfer. -/
def intermediaryCaspTransmits (received transmitted : List CItem) : Bool :=
  received.all (fun i => transmitted.contains i)

/-! ## Common measures (Arts. 23 to 26) -/

/-- Art. 23: internal policies, procedures and controls for Union and national restrictive
    measures are required of every PSP and CASP. -/
def restrictiveMeasuresControlsRequired (_r : Role) : Bool := true

/-- Art. 24: the provider answers fully and without delay enquiries from the AML/CFT
    authorities of the Member State where it is established. -/
def mustAnswer (fromAmlAuthority sameMemberState : Bool) : Bool :=
  fromAmlAuthority && sameMemberState

/-- Art. 25(2): purposes of processing personal data obtained under this Regulation. -/
inductive Purpose where
  /-- Prevention of money laundering and terrorist financing. -/
  | amlCft
  /-- Commercial purposes. -/
  | commercial
  /-- Any other purpose incompatible with AML/CFT. -/
  | otherIncompatible
  deriving DecidableEq, Repr

/-- Art. 25(2): only AML/CFT processing is allowed; commercial processing is prohibited. -/
def processingAllowed : Purpose → Bool
  | .amlCft => true
  | _ => false

/-- Art. 26(1): the providers bound to retain records: the PSPs of payer and payee (Arts. 4
    to 7) and the CASPs of originator and beneficiary (Arts. 14 to 16). -/
def retainsRecords : Role → Bool
  | .payerPsp | .payeePsp | .originatorCasp | .beneficiaryCasp => true
  | _ => false

/-- Art. 26(1), (2): five years, plus at most five more under national law (the same rule as
    Art. 40 of Directive 2015/849). -/
def retentionYears (furtherYears : Nat) : Nat := EuLaw.Finance.AMLD.retentionYears furtherYears

/-- Art. 26(1), (2): retention ends between five and ten years after the start. -/
theorem retentionYears_bounds (n : Nat) : 5 ≤ retentionYears n ∧ retentionYears n ≤ 10 :=
  EuLaw.Finance.AMLD.retentionYears_bounds n

/-- Art. 26(1), (2): the end of retention, from a start date (see Assumptions), after which the
    personal data are deleted. -/
def retentionEnd (start : Date) (furtherYears : Nat) : Date :=
  EuLaw.Finance.AMLD.retentionEnd start furtherYears

/-- Art. 26(2): data are deleted once the retention period has ended. -/
def mustDelete (start today : Date) (furtherYears : Nat) : Bool :=
  decide (retentionEnd start furtherYears ≤ today)

/-- Art. 26(3) (spent): information on proceedings pending on 25 June 2015 could be kept until
    25 June 2020, or 25 June 2025 with a further national period. -/
def pendingProceedingsEnd (furtherPeriod : Bool) : Date :=
  EuLaw.Finance.AMLD.pendingProceedingsEnd furtherPeriod

/-- Art. 26(3): even with the further period, the transitional retention ended before the
    application of this Regulation's crypto rules was a year old. -/
theorem pendingProceedings_spent : pendingProceedingsEnd true < ⟨2026, 12, 11⟩ := by decide

/-! ## Sanctions (Art. 29) -/

/-- Art. 29: a breach of the Regulation, with its gravity. -/
structure Breach where
  /-- The article breached. -/
  article : Nat
  /-- The provider is an intermediary PSP or intermediary CASP. -/
  intermediary : Bool := false
  repeated : Bool := false
  systematic : Bool := false
  serious : Bool := false
  deriving DecidableEq, Repr

/-- Art. 29(a) to (d): the breach is one for which the sanctions of Art. 59(2) and (3) of
    Directive 2015/849 must at least be available. -/
def art29Applies (b : Breach) : Bool :=
  -- (a) repeated or systematic failure to send the information
  ((b.article == 4 || b.article == 5 || b.article == 6 || b.article == 14 || b.article == 15) &&
    (b.repeated || b.systematic)) ||
  -- (b) repeated, systematic or serious failure to retain records
  (b.article == 26 && (b.repeated || b.systematic || b.serious)) ||
  -- (c) failure to implement effective risk-based procedures
  (b.article == 8 || b.article == 12 || b.article == 17) ||
  -- (d) serious failure of an intermediary
  (b.intermediary && b.serious &&
    (b.article == 11 || b.article == 12 || b.article == 19 || b.article == 20 || b.article == 21))

/-- Art. 29(a): a one-off failure to send the information is not within the floor. -/
theorem one_off_art4_outside : art29Applies { article := 4 } = false ∧
    art29Applies { article := 4, repeated := true } = true := by decide

/-- Art. 29 with Art. 59(2)(e) and (3) of Directive 2015/849: the floor of the national maximum
    pecuniary sanction, in cents (offender's turnover and benefit in euros, as in
    `Finance/AMLD`). -/
def minimumMaximum (o : EuLaw.Finance.AMLD.Offender) (benefitEur : Option Nat) : Nat :=
  eur (EuLaw.Finance.AMLD.minimumMaximum o benefitEur)

/-- Art. 29: the floor is at least EUR 1 000 000. -/
theorem minimumMaximum_ge (o : EuLaw.Finance.AMLD.Offender) (b : Nat) :
    eur 1000000 ≤ minimumMaximum o (some b) := by
  have := (EuLaw.Finance.AMLD.minimumMaximum_ge_base o b).1
  exact Nat.mul_le_mul_right 100 this

/-! ## Agreements with third countries and territories (Art. 35) -/

/-- Art. 35(1): the conditions for authorising an agreement. -/
structure AgreementRequest where
  /-- Point (a): monetary union, currency area or monetary convention. -/
  monetaryLink : Bool
  /-- Point (b): its PSPs participate in the Member State's payment and settlement systems. -/
  pspsParticipate : Bool
  /-- Point (c): its PSPs must apply the same rules. -/
  sameRules : Bool
  deriving DecidableEq, Repr

/-- Art. 35(1): all three conditions must be met. -/
def AgreementRequest.authorisable (r : AgreementRequest) : Bool :=
  r.monetaryLink && r.pspsParticipate && r.sameRules

/-- Art. 35(3): from receipt of the request until the decision, the transfers are provisionally
    treated as transfers within the Member State. -/
def provisionallyDomestic (requestReceived decision today : Date) : Bool :=
  decide (requestReceived ≤ today) && decide (today < decision)

/-- Art. 35(4): two months from receipt to ask for additional information. -/
def infoRequestDeadline (received : Date) : Date := received.addMonths 2

/-- Art. 35(5): one month from receipt of all information to notify the Member State. -/
def notificationDeadline (complete : Date) : Date := complete.addMonths 1

/-- Art. 35(6): the decision is due three months after the notification, and in any event
    within 18 months of receipt of the request. -/
def decisionDeadline (received notified : Date) : Date :=
  if notified.addMonths 3 ≤ received.addMonths 18 then notified.addMonths 3
  else received.addMonths 18

/-- Art. 35(6), second subparagraph: the 18-month cap always holds. -/
theorem decision_within_18_months (received notified : Date) :
    decisionDeadline received notified ≤ received.addMonths 18 := by
  unfold decisionDeadline
  split
  · assumption
  · show (received.addMonths 18).toDays ≤ (received.addMonths 18).toDays
    exact Nat.le_refl _

/-- Art. 35(4) to (6): deadlines in order: the decision deadline is never before the request. -/
theorem request_le_decision {received notified : Date} (hr : received.Valid) (hn : notified.Valid)
    (h : received ≤ notified) : received ≤ decisionDeadline received notified := by
  unfold decisionDeadline
  have h1 := Date.toDays_le_addMonths hn 3
  have h2 := Date.toDays_le_addMonths hr 18
  have h0 : received.toDays ≤ notified.toDays := h
  split
  · show received.toDays ≤ (notified.addMonths 3).toDays
    omega
  · show received.toDays ≤ (received.addMonths 18).toDays
    omega

end EuLaw.Finance.TransferOfFunds
