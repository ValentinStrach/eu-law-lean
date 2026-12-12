import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.UCITS

/-!
# ELTIF Regulation (EU) 2015/760 (partial)

Regulation (EU) 2015/760 of the European Parliament and of the Council of 29 April 2015 on
European long-term investment funds, OJ L 123, 19.5.2015, p. 98,
ELI http://data.europa.eu/eli/reg/2015/760/oj.

## Version used

Consolidated version 02015R0760-20240110 (CELLAR), which incorporates M1 Regulation (EU)
2023/606 ("ELTIF 2.0": eligible assets, the 55 % minimum, diversification, borrowing,
redemption and matching, retail marketing), M2 Regulation (EU) 2023/2869 (ESAP, Art. 25a) and
the corrigendum C1 to 2023/606 (OJ L 90509, 17.9.2024), which concerns Art. 19(2a). CELLAR
records no amending act later than 2023/2869. The text as consolidated on 10 January 2024 is
therefore the text applicable on 11 December 2026.

Arts. 26 and 28 do not appear in the consolidated text: Chapter V now consists of Arts. 27,
29, 30 and 31. The transitional provisions of Regulation (EU) 2023/606 itself (its own
Art. 2, for ELTIFs authorised before its date of application) are not part of the
consolidated text and were not read in this run; they are not modelled.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(20) and (21): a feeder ELTIF invests at least 85 % of its assets in units or shares
  of a master ELTIF.
* Art. 3(1): an ELTIF may only be marketed in the Union once authorised; Art. 3(2): only EU
  AIFs may be authorised.
* Art. 4(1): the designation "ELTIF" is reserved to authorised funds; Art. 4(2): no
  transformation into a collective investment undertaking outside the Regulation.
* Art. 5(2) third subparagraph: the authority of the EU AIFM answers within 10 working days;
  Art. 5(3): decision within two months of a complete application; Art. 5(5) third
  subparagraph: three months for an internally managed EU AIF.
* Art. 6(1), (2), (4) and (6): conditions of authorisation; Art. 6(3): exhaustive grounds for
  refusing the manager.
* Art. 9(1): eligible investment assets and assets of Art. 50(1) of Directive 2009/65/EC only;
  Art. 9(2): no short selling, no commodity exposure, securities lending, borrowing and repos
  affecting at most 10 % of the assets, derivatives for hedging only.
* Art. 10(1): categories (a) to (g) of eligible investment assets; loans with a maturity not
  beyond the life of the ELTIF; fund units only if the target invests in eligible investments
  and has not itself invested more than 10 % in other collective investment undertakings (not
  for feeder ELTIFs).
* Art. 11(1): qualifying portfolio undertaking: not a financial undertaking (unless not a
  holding company and authorised or registered within the last 5 years), not listed or listed
  with a market capitalisation of at most EUR 1 500 000 000, established in a Member State or a
  third country that is neither an AML high-risk country nor on the tax non-cooperative list;
  Art. 11(2): derogation for financial undertakings financing only qualifying undertakings or
  real assets.
* Art. 12(1): no investment in an asset in which the manager has an interest, other than
  through funds it manages; Art. 12(2): co-investment with conflict arrangements and disclosure.
* Art. 13(1): at least 55 % of capital in eligible investment assets; Art. 13(2): at most
  20 % per qualifying portfolio undertaking, 20 % per single real asset, 20 % per fund, 10 % per
  body for Art. 9(1)(b) assets; Art. 13(3): STS securitisations at most 20 %; Art. 13(4):
  counterparty exposure at most 10 %; Art. 13(5): 25 % for covered bonds of credit institutions;
  Art. 13(6): a group counts as one undertaking or body; Art. 13(7): paragraphs 2 to 4 do not
  apply to ELTIFs marketed solely to professional investors, nor paragraph 2(c) to feeders.
* Art. 14: rectification of positions infringing Art. 13 or Art. 16(1)(a) beyond the
  manager's control.
* Art. 15(1): at most 30 % of the units of a single fund, not for professional-only ELTIFs nor
  for a feeder in its master; Art. 15(2): Art. 56(2) of Directive 2009/65/EC applies to
  Art. 9(1)(b) assets, except for professional-only ELTIFs.
* Art. 16(1): borrowing at most 50 % of the net asset value (retail) or 100 % (professional
  only), for investment or liquidity, in the same or a hedged currency, with a maturity not
  beyond the life of the ELTIF; borrowing fully covered by capital commitments does not count;
  Art. 16(3): the limits apply from a date in the rules, at most three years after marketing
  commenced; Art. 16(4): suspension for at most 12 months on capital raising or reduction.
* Art. 17(1): Art. 13 applies from the date in the rules, at the latest five years after
  authorisation or half the life of the ELTIF, whichever is earlier, extendable once by at most
  one year; it ceases once assets are sold to redeem after the end of life and is suspended for
  at most 12 months on capital raising or reduction; Art. 17(2): an undertaking that no longer
  meets Art. 11(1)(b) still counts towards the 55 % for at most three years.
* Art. 18(1): no redemption before the end of life, redemptions possible from the following
  day; Art. 18(2): redemptions during the life only after the minimum holding period (not for
  a feeder in its master) and the Art. 17(1)(a) date, with a redemption policy limited to a
  percentage of the Art. 9(1)(b) assets and pro rata reduction; Art. 18(4): cash option;
  Art. 18(5): repayment in kind.
* Art. 19(2a): matching of transfer requests, seven elements of the matching policy, pro rata
  matching on a mismatch.
* Art. 20(2): no issue below net asset value without prior offer to existing investors.
* Art. 21(1): the authority is informed of the orderly disposal at the latest one year before
  the end of life.
* Art. 22(2): proceeds needed for future commitments are not distributed.
* Art. 23(1): prospectus before marketing, and a key information document before marketing
  to retail investors; Art. 23(3a) and Art. 30(4): feeder disclosure.
* Art. 25a: ESAP accessibility from 10 January 2030.
* Art. 27: internal assessment process for managers of retail ELTIFs.
* Art. 29(1) to (3): depositary of a retail ELTIF of the UCITS type, no discharge or exclusion
  of liability; Art. 29(5): reuse only for the ELTIF, on instructions, in the investors'
  interest and covered by collateral worth at least the assets plus a premium.
* Art. 30(1): suitability assessment and statement for every retail investor; express consent
  where the assessment is not given in the context of advice, the ELTIF is unsuitable and the
  investor proceeds; Art. 30(2): written alerts for a life above 10 years and for matching;
  Art. 30(3): exemption for staff with sufficient knowledge; Art. 30(7): cancellation during
  the subscription period and two weeks after signature.
* Art. 31(1) to (4): marketing upon notification, with the prospectus and, for retail
  investors, the key information document.
* Art. 33(3): the designation is prohibited once the manager no longer complies.
* Art. 37(2): review report by 10 April 2030; Art. 37a: sustainability report by
  11 January 2026.
* Art. 38: entry into force on the twentieth day following publication (8 June 2015);
  application from 9 December 2015.

## Assumptions

* Amounts are in euro cents, percentages in basis points. Art. 13 limits are measured against
  capital (Art. 2(1)), Art. 16(1)(a) against net asset value, Arts. 9(2)(c) and 18(2)(d)
  against assets; the caller supplies each denominator.
* Art. 10(2) look-through and Art. 13(6) group aggregation are done by the caller: the
  eligible assets are given after look-through and each list entry is one undertaking, asset,
  fund or body, a group counting as one.
* Art. 10(1) last subparagraph: "feeder ELTIFs" is read as the investing ELTIF being a feeder.
* Art. 11(1)(a)(ii): "authorised or registered more recently than 5 years before the initial
  investment" is read as: the initial investment is before the fifth anniversary (60 months)
  of the authorisation or registration.
* Art. 16(3): the starting date defers the cap of Art. 16(1)(a) as well as the prospectus
  limits; the model passes it as a switch. "Strictly necessary" in Art. 16(4) is not modelled,
  only the 12-month maximum.
* Art. 17(1) and Art. 30(2)(a): the life of the ELTIF runs from the date of authorisation to
  the end-of-life date in the rules; "half the life" is counted in days, rounded down; the
  one-year extension is added to the earlier of the two limits.
* Regulation (EU) 2023/606: its amendments are taken to apply from 10 January 2024, the date
  of the consolidated version (Art. 3 of 2023/606 was not read in this run).
* Art. 18(2)(a): redemptions require both the minimum holding period and the Art. 17(1)(a)
  date to have passed.
* Art. 18(2)(e) and Art. 19(2a)(b): pro rata means each request times the capacity divided by
  the total requests, rounded down.
* Art. 29(5): "plus a premium" is read as a strictly positive premium.
* Art. 30(1): where the assessment is made in the context of investment advice and finds the
  ELTIF unsuitable, Art. 30 provides no consent route; the model refuses the sale (the MiFID II
  rules on advice were not read in this run).
* Art. 30(7): cancellation is possible on any day up to the end of the subscription period or
  up to the end of the two-week period after signature (Reg 1182/71 applied), whichever is
  later.
* Qualitative duties (Arts. 6(1)(a), 7, 12, 14, 18(2)(b) and (c), 19(2a)(a), 27, 29, 30(5),
  (6), (8)) are Boolean inputs.

Not modelled: the register of Art. 3(3), the documents of Art. 5(1) and (2), Art. 7
(liability), Art. 8 (compartments, each treated as a separate ELTIF by the caller), the
content of the prospectus and reports (Arts. 23(2) to (6), 24, 25), the disposal schedule of
Art. 21(2), supervision and cooperation (Arts. 32 to 35), Art. 36 and the RTS empowerments.
-/

namespace EuLaw.Finance.ELTIF

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units and helpers -/

/-- Helper for Arts. 11, 13 and 16: euro amount in cents (reused from the UCITS module). -/
abbrev eur (n : Nat) : Nat := UCITS.eur n

/-- Helper for Arts. 9, 13, 15 and 16: `amount` is at most `bp` basis points of `total`
    (reused from the UCITS module). -/
abbrev withinBp (amount bp total : Nat) : Bool := UCITS.withinBp amount bp total

/-- Helper for Arts. 13 and 16: sum of a list of amounts (reused from the UCITS module). -/
abbrev sumNat (xs : List Nat) : Nat := UCITS.sumNat xs

/-- Helper for Art. 13(2) to (4): every entry is at most `bp` basis points of `total`. -/
def allWithin (bp total : Nat) (xs : List Nat) : Bool := xs.all (fun x => withinBp x bp total)

/-- Helper for Arts. 16(4) and 17(1)(c): a suspension that began on `since` is still running on
    `d`, for at most 12 months. -/
def suspensionActive (since : Option Date) (d : Date) : Bool :=
  match since with
  | some s => decide (s ≤ d) && decide (d < s.addMonths 12)
  | none => false

/-- Helper for Arts. 18(2)(e) and 19(2a)(b): pro rata share of a request `req`, when the total
    of requests is `total` and the capacity is `cap`. -/
def proRata (req total cap : Nat) : Nat :=
  if total ≤ cap then req else req * cap / total

/-- Arts. 18(2)(e) and 19(2a)(b): a pro rata share never exceeds the request. -/
theorem proRata_le_req (req total cap : Nat) : proRata req total cap ≤ req := by
  unfold proRata
  split
  · exact Nat.le_refl _
  · rename_i h
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm total req]
    exact Nat.mul_le_mul_left req (Nat.le_of_lt (Nat.lt_of_not_le h))

/-- Arts. 18(2)(e) and 19(2a)(b): a single request within the total never gets more than the
    capacity. -/
theorem proRata_le_cap {req total cap : Nat} (h : req ≤ total) (hc : cap < total) :
    proRata req total cap ≤ cap := by
  unfold proRata
  split
  · omega
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm total cap, Nat.mul_comm req cap]
  exact Nat.mul_le_mul_left cap h

/-! ## Dates (Arts. 25a, 37, 37a, 38) -/

/-- Art. 38: publication in the Official Journal, OJ L 123, 19.5.2015, p. 98. -/
def published : Date := ⟨2015, 5, 19⟩

/-- Art. 38 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 38 first paragraph: the Regulation entered into force on 8 June 2015. -/
theorem inForce_eq : inForce = ⟨2015, 6, 8⟩ := by decide

/-- Art. 38 second paragraph: application from 9 December 2015. -/
def applies : Date := ⟨2015, 12, 9⟩

/-- Regulation (EU) 2023/606 (M1): date of the consolidated version incorporating the ELTIF 2.0
    amendments, taken as their date of application (Assumptions; Art. 18(6) and Art. 19(5) set
    10 January 2024 for the ESMA drafts). -/
def eltif2Applies : Date := ⟨2024, 1, 10⟩

/-- Art. 25a: the register information is accessible on ESAP from 10 January 2030. -/
def esapFrom : Date := ⟨2030, 1, 10⟩

/-- Art. 25a: ESAP accessibility applies on day `d`. -/
def esapApplies (d : Date) : Bool := decide (esapFrom ≤ d)

/-- Art. 37(2): the Commission review report is due by 10 April 2030. -/
def reviewReportDue : Date := ⟨2030, 4, 10⟩

/-- Art. 37a: the report on sustainability aspects was due by 11 January 2026. -/
def sustainabilityReportDue : Date := ⟨2026, 1, 11⟩

/-- Art. 38: entry into force precedes application. -/
theorem inForce_before_applies : inForce < applies := by decide

/-! ## Investors and feeders (Arts. 2 and 31(3)) -/

/-- Arts. 2(2), 2(3), 13(7), 16(1)(a) and 31(3): an ELTIF that can be marketed to retail
    investors, or one marketed solely to professional investors. -/
inductive Marketing where
  /-- Can be marketed to retail investors. -/
  | retail
  /-- Marketed solely to professional investors. -/
  | professionalOnly
  deriving DecidableEq, Repr

/-- Art. 2(20): a feeder ELTIF invests at least 85 % of its assets (`masterBp` basis points) in
    units or shares of a master ELTIF. -/
def isFeeder (masterBp : Nat) : Bool := decide (8500 ≤ masterBp)

/-! ## Authorisation (Arts. 3 to 6) -/

/-- Art. 5(3): last day for informing the applicant, two months from the complete application
    (Reg 1182/71). -/
def decisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 2)

/-- Art. 5(5) third subparagraph: three months for an internally managed EU AIF. -/
def internalDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 3)

/-- Art. 5(2) third subparagraph: the competent authority of the EU AIFM answers within 10
    working days from receipt of the request. -/
def aifmAuthorityAnswer (hol : List Date) (received : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays hol received.toDays 10

/-- Art. 5(3): the decision deadline falls on a working day. -/
theorem decisionDeadline_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (decisionDeadline hol c) = true :=
  periodEnd_isWorking hol c _

/-- Art. 5(5): the internal-management deadline is no earlier than three calendar months. -/
theorem internalDecisionDeadline_after (hol : List Date) (c : Date) :
    (c.addMonths 3).toDays ≤ internalDecisionDeadline hol c :=
  lastDay_le_periodEnd hol c (.months 3)

/-- Arts. 3(2), 5(5) and 6: facts of an application for authorisation as an ELTIF. -/
structure Application where
  /-- Art. 3(2): the applicant is an EU AIF. -/
  euAif : Bool
  /-- Art. 6(1)(a): the authority is satisfied the EU AIF can meet the Regulation. -/
  ableToComply : Bool
  /-- Art. 5(5): the EU AIF is internally managed. -/
  internallyManaged : Bool
  /-- Art. 6(1)(b): approval of the external EU AIFM. -/
  managerApproved : Bool
  /-- Art. 6(2): the internally managed EU AIF meets Directive 2011/61/EU for AIFMs. -/
  aifmdMet : Bool
  /-- Art. 6(1)(b): fund rules or instruments of incorporation approved. -/
  rulesApproved : Bool
  /-- Art. 6(1)(b): choice of depositary approved. -/
  depositaryApproved : Bool
  /-- Art. 6(4): legally prevented from marketing in its home Member State. -/
  preventedAtHome : Bool
  /-- Art. 6(6): already rejected by another Member State. -/
  rejectedElsewhere : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 6: the application may be granted. -/
def Application.grantable (a : Application) : Bool :=
  a.euAif && a.ableToComply && a.rulesApproved && a.depositaryApproved &&
  (if a.internallyManaged then a.aifmdMet else a.managerApproved) &&
  !a.preventedAtHome && !a.rejectedElsewhere

/-- Art. 6(6): a rejected application cannot be granted in another Member State. -/
theorem rejected_not_resubmitted (a : Application) (h : a.rejectedElsewhere = true) :
    a.grantable = false := by
  simp [Application.grantable, h]

/-- Art. 6(3): facts about an EU AIFM applying to manage an ELTIF. -/
structure ManagerFacts where
  /-- Point (a): complies with the Regulation. -/
  compliesEltif : Bool
  /-- Point (b): complies with Directive 2011/61/EU. -/
  compliesAifmd : Bool
  /-- Point (c): authorised for strategies of the type covered. -/
  strategyAuthorised : Bool
  /-- Point (d): documentation of Art. 5(2) provided. -/
  documentsProvided : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): refusal of the manager is possible only on one of the grounds (a) to (d). -/
def mayRefuseManager (m : ManagerFacts) : Bool :=
  !m.compliesEltif || !m.compliesAifmd || !m.strategyAuthorised || !m.documentsProvided

/-- Arts. 4(1) and 33(3): the designation "ELTIF" may be used only by an authorised fund whose
    manager complies with the Regulation. -/
def mayUseDesignation (authorised managerComplies : Bool) : Bool :=
  authorised && managerComplies

/-- Art. 4(2): an ELTIF may transform only into another undertaking covered by the
    Regulation. -/
def transformationAllowed (targetCovered : Bool) : Bool := targetCovered

/-! ## Eligible investments (Arts. 9 to 12) -/

/-- Art. 9(2): activities of the ELTIF. -/
structure Activities where
  /-- Point (a): short selling. -/
  shortSelling : Bool := false
  /-- Point (b): direct or indirect exposure to commodities. -/
  commodityExposure : Bool := false
  /-- Point (c): assets affected by securities lending, borrowing, repos and equivalent, in
      cents. -/
  lendingAffected : Nat := 0
  /-- Point (d): derivatives used other than solely for hedging. -/
  speculativeDerivatives : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(2): the activities are permitted, given the assets of the ELTIF in cents. -/
def activitiesOk (assets : Nat) (a : Activities) : Bool :=
  !a.shortSelling && !a.commodityExposure && withinBp a.lendingAffected 1000 assets &&
  !a.speculativeDerivatives

/-- Art. 11(1)(b)(ii): market capitalisation cap, EUR 1 500 000 000. -/
def marketCapCap : Nat := eur 1500000000

/-- Art. 11: facts about an undertaking at the time of the initial investment. -/
structure Undertaking where
  /-- Art. 11(1)(a): a financial undertaking (Art. 2(7)). -/
  financial : Bool := false
  /-- Art. 11(1)(a)(i): a financial holding company or mixed-activity holding company. -/
  holdingCompany : Bool := false
  /-- Art. 11(1)(a)(ii): date of authorisation or registration of a financial undertaking. -/
  authorised : Date := ⟨1900, 1, 1⟩
  /-- Art. 11(2): exclusively finances qualifying undertakings or real assets. -/
  financesOnlyQualifying : Bool := false
  /-- Art. 11(1)(b): admitted to trading on a regulated market or an MTF. -/
  listed : Bool := false
  /-- Art. 11(1)(b)(ii): market capitalisation, in cents. -/
  marketCap : Nat := 0
  /-- Art. 11(1)(c): established in a third country. -/
  thirdCountry : Bool := false
  /-- Art. 11(1)(c)(i): the third country is an AML high-risk third country. -/
  amlHighRisk : Bool := false
  /-- Art. 11(1)(c)(ii): the third country is on the EU tax non-cooperative list. -/
  taxNonCooperative : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1)(a) and 11(2): the financial-undertaking condition at the initial investment. -/
def Undertaking.financialOk (u : Undertaking) (initial : Date) : Bool :=
  !u.financial || (!u.holdingCompany && decide (initial < u.authorised.addMonths 60)) ||
  u.financesOnlyQualifying

/-- Art. 11(1)(b): not listed, or listed with a capitalisation of at most EUR 1.5 billion. -/
def Undertaking.listingOk (u : Undertaking) : Bool :=
  !u.listed || decide (u.marketCap ≤ marketCapCap)

/-- Art. 11(1)(c): established in a Member State or an acceptable third country. -/
def Undertaking.establishmentOk (u : Undertaking) : Bool :=
  !u.thirdCountry || (!u.amlHighRisk && !u.taxNonCooperative)

/-- Art. 11: qualifying portfolio undertaking at the time of the initial investment. -/
def Undertaking.qualifying (u : Undertaking) (initial : Date) : Bool :=
  u.financialOk initial && u.listingOk && u.establishmentOk

/-- Art. 11(1)(b)(ii): a listed undertaking above EUR 1.5 billion never qualifies. -/
theorem large_listed_not_qualifying (u : Undertaking) (d : Date) (hl : u.listed = true)
    (hc : marketCapCap < u.marketCap) : u.qualifying d = false := by
  have : u.listingOk = false := by
    simp only [Undertaking.listingOk, hl, Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
    omega
  simp [Undertaking.qualifying, this]

/-- Art. 10(1)(f): underlying exposures of an STS securitisation, by the points of Art. 1(a) of
    Delegated Regulation (EU) 2019/1851. -/
inductive StsUnderlying where
  /-- Points (i), (ii) or (iv). -/
  | pointsI_II_IV
  /-- Points (vii) or (viii). -/
  | pointsVII_VIII
  /-- Any other underlying. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 9(1) and 10(1): an asset of the ELTIF. The Booleans record whether the issuer or
    borrower is a qualifying portfolio undertaking (Art. 11). -/
inductive Asset where
  /-- Art. 10(1)(a): equity or quasi-equity, acquired by one of the routes (i) to (iii). -/
  | equity (qualifyingIssuer : Bool)
  /-- Art. 10(1)(b): debt instruments. -/
  | debt (qualifyingIssuer : Bool)
  /-- Art. 10(1)(c): a loan granted by the ELTIF, with its maturity date. -/
  | loan (qualifyingBorrower : Bool) (maturity : Date)
  /-- Art. 10(1)(d): units of an ELTIF, EuVECA, EuSEF, UCITS or EU AIF managed by an EU AIFM;
      `investsEligible`: the target invests in eligible investments of Art. 9(1) and (2);
      `otherCiuBp`: share of its assets invested in other undertakings. -/
  | fundUnits (investsEligible : Bool) (otherCiuBp : Nat)
  /-- Art. 10(1)(e): a real asset. -/
  | realAsset
  /-- Art. 10(1)(f): an STS securitisation; `longTermUse`: proceeds finance long-term
      investments. -/
  | sts (underlying : StsUnderlying) (longTermUse : Bool)
  /-- Art. 10(1)(g): European green bonds. -/
  | greenBond (qualifyingIssuer : Bool)
  /-- Art. 9(1)(b): an asset of Art. 50(1) of Directive 2009/65/EC. -/
  | ucitsAsset
  /-- Any other asset. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(1): the asset is an eligible investment asset; `feeder` is the investing ELTIF being
    a feeder (last subparagraph), `endOfLife` the end of its life (point (c)). -/
def Asset.eligibleAsset (feeder : Bool) (endOfLife : Date) : Asset → Bool
  | .equity q => q
  | .debt q => q
  | .loan q m => q && decide (m ≤ endOfLife)
  | .fundUnits e o => e && (feeder || decide (o ≤ 1000))
  | .realAsset => true
  | .sts .pointsI_II_IV _ => true
  | .sts .pointsVII_VIII lt => lt
  | .sts .other _ => false
  | .greenBond q => q
  | .ucitsAsset => false
  | .other => false

/-- Art. 9(1): the ELTIF may invest in the asset. -/
def Asset.permitted (feeder : Bool) (endOfLife : Date) (a : Asset) : Bool :=
  a.eligibleAsset feeder endOfLife || a == .ucitsAsset

/-- Art. 10(1)(c): a loan maturing after the end of life is not eligible. -/
theorem long_loan_ineligible (f : Bool) (e m : Date) (h : e < m) :
    (Asset.loan true m).eligibleAsset f e = false := by
  simp only [Asset.eligibleAsset, Bool.true_and, decide_eq_false_iff_not]
  intro h2
  exact absurd (Nat.lt_of_lt_of_le h h2) (Nat.lt_irrefl _)

/-- Art. 12(1): no investment in an asset in which the manager has an interest, other than
    through units of funds it manages. -/
def conflictFree (managerInterest onlyViaManagedFunds : Bool) : Bool :=
  !managerInterest || onlyViaManagedFunds

/-- Art. 12(2): co-investment by the manager, its group and staff is allowed with conflict
    arrangements and adequate disclosure. -/
def coInvestmentAllowed (arrangements disclosed : Bool) : Bool := arrangements && disclosed

/-! ## Portfolio composition and diversification (Art. 13) -/

/-- Art. 13(1): minimum share of capital in eligible investment assets, 55 %. -/
def minEligibleBp : Nat := 5500

/-- Art. 13(2)(d) and (5): an Art. 9(1)(b) holding with a single body. -/
structure BodyHolding where
  /-- Value, in cents. -/
  value : Nat
  /-- Art. 13(5): covered bonds of an EU credit institution under special public
      supervision. -/
  coveredBond : Bool := false
  deriving DecidableEq, Repr

/-- Art. 13: the portfolio, measured against capital (Art. 2(1)); one entry per undertaking,
    asset, fund, body or counterparty, groups counting as one (Art. 13(6)). -/
structure Portfolio where
  /-- Art. 2(1): capital, in cents. -/
  capital : Nat
  /-- Art. 13(1) with Art. 10(2): eligible investment assets after look-through, in cents. -/
  eligible : Nat
  /-- Art. 13(2)(a): instruments of, or loans to, each qualifying portfolio undertaking. -/
  perUndertaking : List Nat := []
  /-- Art. 13(2)(b): each single real asset. -/
  perRealAsset : List Nat := []
  /-- Art. 13(2)(c): units of each single fund. -/
  perFund : List Nat := []
  /-- Art. 13(2)(d) and (5): Art. 9(1)(b) assets per issuing body. -/
  perBody : List BodyHolding := []
  /-- Art. 13(3): aggregate STS securitisations. -/
  sts : Nat := 0
  /-- Art. 13(4): risk exposure per counterparty (OTC derivatives, repos, reverse repos). -/
  perCounterparty : List Nat := []
  deriving Repr

/-- Art. 13(1): at least 55 % of capital in eligible investment assets. -/
def Portfolio.eligibleOk (p : Portfolio) : Bool :=
  decide (minEligibleBp * p.capital ≤ p.eligible * 10000)

/-- Art. 13(2)(d) and (5): limit for a body, 10 %, or 25 % for covered bonds. -/
def BodyHolding.limitBp (b : BodyHolding) : Nat := if b.coveredBond then 2500 else 1000

/-- Art. 13(2) to (4): the diversification limits; `feeder` disapplies Art. 13(2)(c)
    (Art. 13(7) second sentence). -/
def Portfolio.diversified (feeder : Bool) (p : Portfolio) : Bool :=
  allWithin 2000 p.capital p.perUndertaking &&
  allWithin 2000 p.capital p.perRealAsset &&
  (feeder || allWithin 2000 p.capital p.perFund) &&
  p.perBody.all (fun b => withinBp b.value b.limitBp p.capital) &&
  withinBp p.sts 2000 p.capital &&
  allWithin 1000 p.capital p.perCounterparty

/-- Art. 13 with Art. 13(7): paragraphs 2 to 4 do not apply to professional-only ELTIFs. -/
def Portfolio.compliant (m : Marketing) (feeder : Bool) (p : Portfolio) : Bool :=
  p.eligibleOk && (m == .professionalOnly || p.diversified feeder)

/-- Art. 13(7): a professional-only ELTIF need only meet the 55 % minimum. -/
theorem professionalOnly_compliant_iff (f : Bool) (p : Portfolio) :
    p.compliant .professionalOnly f = p.eligibleOk := by
  simp [Portfolio.compliant]

/-- Art. 13(7): the 55 % minimum of Art. 13(1) applies to every ELTIF. -/
theorem compliant_eligibleOk {m : Marketing} {f : Bool} {p : Portfolio}
    (h : p.compliant m f = true) : p.eligibleOk = true := by
  simp only [Portfolio.compliant, Bool.and_eq_true] at h
  exact h.1

/-- Art. 13(7): a portfolio compliant for retail marketing is compliant for professionals. -/
theorem retail_compliant_professional {f : Bool} {p : Portfolio}
    (h : p.compliant .retail f = true) : p.compliant .professionalOnly f = true := by
  rw [professionalOnly_compliant_iff]
  exact compliant_eligibleOk h

/-- Art. 13(1): more eligible assets for the same capital keep the minimum met. -/
theorem eligibleOk_mono {p q : Portfolio} (hc : p.capital = q.capital) (he : p.eligible ≤ q.eligible)
    (h : p.eligibleOk = true) : q.eligibleOk = true := by
  simp only [Portfolio.eligibleOk, minEligibleBp] at *
  have h1 := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Helper for Art. 13(2): entries each within `bp` sum to at most their number times the
    limit. -/
theorem sum_le_of_allWithin (bp total : Nat) :
    ∀ xs : List Nat, allWithin bp total xs = true →
      sumNat xs * 10000 ≤ xs.length * (bp * total)
  | [], _ => by simp [sumNat, UCITS.sumNat]
  | x :: xs, h => by
    simp only [allWithin, List.all_cons, Bool.and_eq_true] at h
    have ih := sum_le_of_allWithin bp total xs h.2
    have hx : x * 10000 ≤ bp * total := of_decide_eq_true h.1
    show (x + UCITS.sumNat xs) * 10000 ≤ (xs.length + 1) * (bp * total)
    rw [Nat.add_mul, Nat.succ_mul, Nat.add_comm (xs.length * _)]
    exact Nat.add_le_add hx ih

/-- Arts. 13(1) and 13(2)(a): an ELTIF whose 55 % is made only of qualifying undertakings, each
    at most 20 %, holds at least three of them. -/
theorem three_undertakings_at_least {c : Nat} {xs : List Nat} (hc : 0 < c)
    (h20 : allWithin 2000 c xs = true) (h55 : minEligibleBp * c ≤ sumNat xs * 10000) :
    3 ≤ xs.length := by
  have hs := sum_le_of_allWithin 2000 c xs h20
  apply Nat.le_of_not_lt
  intro hl
  have h2 : xs.length * (2000 * c) ≤ 2 * (2000 * c) :=
    Nat.mul_le_mul_right _ (by omega)
  simp only [minEligibleBp] at h55
  omega

/-! ## Concentration (Art. 15) and rectification (Art. 14) -/

/-- Art. 15(1): at most 30 % of the units of a single fund, unless the ELTIF is
    professional-only or a feeder investing in its master. -/
def unitsConcentrationOk (m : Marketing) (feederInMaster : Bool) (unitsHeldBp : Nat) : Bool :=
  m == .professionalOnly || feederInMaster || decide (unitsHeldBp ≤ 3000)

/-- Art. 15(2): the limits of Art. 56(2) of Directive 2009/65/EC apply to Art. 9(1)(b) assets
    of an ELTIF that is not professional-only; `ucitsLimitsMet` is supplied by the caller. -/
def liquidConcentrationOk (m : Marketing) (ucitsLimitsMet : Bool) : Bool :=
  m == .professionalOnly || ucitsLimitsMet

/-- Art. 14: the manager must rectify an infringement of Art. 13 or Art. 16(1)(a) beyond its
    control within an appropriate period. -/
def rectificationDue (infringed beyondControl : Bool) : Bool := infringed && beyondControl

/-! ## Borrowing of cash (Art. 16) -/

/-- Art. 16(1)(a): borrowing cap in basis points of net asset value, 50 % (retail) or 100 %
    (professional only). -/
def borrowingCapBp : Marketing → Nat
  | .retail => 5000
  | .professionalOnly => 10000

/-- Art. 16(1): a borrowing arrangement. -/
structure Loan where
  /-- Amount borrowed, in cents. -/
  amount : Nat
  /-- Last subparagraph: fully covered by investors' capital commitments. -/
  coveredByCommitments : Bool := false
  /-- Point (b): for investment or liquidity, cash holdings being insufficient. -/
  purposeOk : Bool := true
  /-- Point (c): same currency as the assets, or hedged. -/
  currencyOk : Bool := true
  /-- Point (d): maturity date. -/
  maturity : Date
  deriving DecidableEq, Repr

/-- Art. 16(1) last subparagraph: arrangements counted as borrowing. -/
def counted (ls : List Loan) : List Loan := ls.filter (fun l => !l.coveredByCommitments)

/-- Art. 16(1): total borrowing counted, in cents. -/
def borrowed (ls : List Loan) : Nat := sumNat ((counted ls).map (·.amount))

/-- Art. 16(1): borrowing is lawful; `capActive` is whether the cap of point (a) applies
    (Art. 16(3) and (4)), `nav` the net asset value in cents. -/
def borrowingOk (m : Marketing) (nav : Nat) (endOfLife : Date) (capActive : Bool)
    (ls : List Loan) : Bool :=
  (!capActive || withinBp (borrowed ls) (borrowingCapBp m) nav) &&
  (counted ls).all (fun l => l.purposeOk && l.currencyOk && decide (l.maturity ≤ endOfLife))

/-- Art. 16(3): the date in the rules from which borrowing limits apply is at most three years
    after marketing commenced. -/
def borrowingStartValid (rulesDate marketingStart : Date) : Bool :=
  decide (rulesDate ≤ marketingStart.addMonths 36)

/-- Art. 16(3) and (4): the borrowing cap applies on `d`, from the date in the rules and
    outside a suspension of at most 12 months. -/
def borrowingCapActive (rulesDate d : Date) (suspendedSince : Option Date) : Bool :=
  decide (rulesDate ≤ d) && !suspensionActive suspendedSince d

/-- Art. 16(1)(a): a retail ELTIF with the cap active borrows at most half its net asset
    value. -/
theorem retail_borrowing_half {nav : Nat} {e : Date} {ls : List Loan}
    (h : borrowingOk .retail nav e true ls = true) : borrowed ls * 10000 ≤ 5000 * nav := by
  simp only [borrowingOk, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

/-- Art. 16(1)(a): lawful borrowing for a retail ELTIF is lawful for a professional-only one. -/
theorem retail_borrowing_professional {nav : Nat} {e : Date} {c : Bool} {ls : List Loan}
    (h : borrowingOk .retail nav e c ls = true) : borrowingOk .professionalOnly nav e c ls = true := by
  cases c
  · simpa [borrowingOk] using h
  · simp only [borrowingOk, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h ⊢
    refine ⟨?_, h.2⟩
    have h1 : borrowed ls * 10000 ≤ 5000 * nav := of_decide_eq_true h.1
    exact decide_eq_true (show borrowed ls * 10000 ≤ 10000 * nav by omega)

/-- Art. 16(1) last subparagraph: arrangements fully covered by commitments are not borrowing. -/
theorem covered_not_counted (l : Loan) (h : l.coveredByCommitments = true) :
    borrowed [l] = 0 := by
  simp [borrowed, counted, h, sumNat, UCITS.sumNat]

/-! ## Application of Art. 13 over time (Art. 17) -/

/-- Art. 17(1) second subparagraph: latest day (as a day number) for Art. 13 to apply, the
    earlier of five years after authorisation and half the life of the ELTIF. -/
def rampUpLimit (authorised endOfLife : Date) : Nat :=
  min (authorised.addMonths 60).toDays
    (authorised.toDays + (endOfLife.toDays - authorised.toDays) / 2)

/-- Art. 17(1) second subparagraph, last sentence: the limit after an extension of one year
    approved by the competent authority. -/
def rampUpLimitExtended (authorised endOfLife : Date) (extended : Bool) : Nat :=
  if extended then ((Date.ofDays (rampUpLimit authorised endOfLife)).addMonths 12).toDays
  else rampUpLimit authorised endOfLife

/-- Art. 17(1): the date in the rules is within the limit. -/
def rampUpDateValid (authorised endOfLife rulesDate : Date) (extended : Bool) : Bool :=
  decide (rulesDate.toDays ≤ rampUpLimitExtended authorised endOfLife extended)

/-- Art. 17(1): never later than five years after authorisation, before any extension. -/
theorem rampUpLimit_le_five_years (a e : Date) : rampUpLimit a e ≤ (a.addMonths 60).toDays :=
  Nat.min_le_left _ _

/-- Art. 17(1): never later than half the life of the ELTIF, before any extension. -/
theorem rampUpLimit_le_half_life (a e : Date) :
    rampUpLimit a e ≤ a.toDays + (e.toDays - a.toDays) / 2 :=
  Nat.min_le_right _ _

/-- Art. 17(1): an extension never shortens the limit. -/
theorem rampUpLimit_le_extended (a e : Date) (x : Bool) :
    rampUpLimit a e ≤ rampUpLimitExtended a e x := by
  unfold rampUpLimitExtended
  cases x
  · exact Nat.le_refl _
  · simp only [ite_true]
    have h := Date.toDays_le_addMonths (Date.ofDays_valid (rampUpLimit a e)) 12
    rw [(Date.ofDays_spec (rampUpLimit a e)).2] at h
    exact h

/-- Art. 17(1)(a) to (c): Art. 13 applies on `d`: from the date in the rules, until disposal
    for redemption after the end of life, outside a suspension of at most 12 months. -/
def art13Applies (rulesDate d : Date) (disposalStarted : Bool) (suspendedSince : Option Date) :
    Bool :=
  decide (rulesDate ≤ d) && !disposalStarted && !suspensionActive suspendedSince d

/-- Art. 17(1)(c): a suspension never lasts beyond 12 months. -/
theorem suspension_ends (s d : Date) (h : s.addMonths 12 ≤ d) :
    suspensionActive (some s) d = false := by
  simp only [suspensionActive, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  intro h2
  exact absurd (Nat.lt_of_lt_of_le h2 h) (Nat.lt_irrefl _)

/-- Art. 17(2): an undertaking that ceased to meet Art. 11(1)(b) on `ceased` still counts
    towards Art. 13(1) on `d`, for at most three years. -/
def stillCounts (ceased d : Date) : Bool := decide (d < ceased.addMonths 36)

/-! ## Redemption (Art. 18) -/

/-- Art. 18(2): the redemption policy of an ELTIF allowing redemptions during its life. -/
structure RedemptionPolicy where
  /-- Point (a): end of the minimum holding period. -/
  minHoldingEnd : Date
  /-- Point (b): policy and liquidity tools demonstrated to the authority. -/
  demonstrated : Bool := true
  /-- Point (c): procedures and conditions clearly indicated. -/
  clear : Bool := true
  /-- Point (d): maximum redemptions, in basis points of the Art. 9(1)(b) assets. -/
  capBp : Nat
  /-- Point (e): fair treatment and pro rata reduction. -/
  fairProRata : Bool := true
  deriving DecidableEq, Repr

/-- Art. 18(1) and (2): a redemption may be granted on `d`; `rampUp` is the Art. 17(1)(a)
    date and `feederInMaster` disapplies the minimum holding period. -/
def mayRedeem (endOfLife rampUp d : Date) (feederInMaster : Bool)
    (policy : Option RedemptionPolicy) : Bool :=
  decide (endOfLife < d) ||
  match policy with
  | none => false
  | some p => (feederInMaster || decide (p.minHoldingEnd ≤ d)) && decide (rampUp ≤ d) &&
      p.demonstrated && p.clear && p.fairProRata

/-- Art. 18(1): without a redemption policy, no redemption up to the end of life. -/
theorem no_redemption_during_life (e r d : Date) (f : Bool) (h : d ≤ e) :
    mayRedeem e r d f none = false := by
  simp only [mayRedeem, Bool.or_false, decide_eq_false_iff_not]
  intro h2
  exact absurd (Nat.lt_of_lt_of_le h2 h) (Nat.lt_irrefl _)

/-- Art. 18(1): redemptions are possible from the day following the end of life. -/
theorem redemption_after_life (e r : Date) (f : Bool) (p : Option RedemptionPolicy) :
    mayRedeem e r (e.addDays 1) f p = true := by
  simp only [mayRedeem, Bool.or_eq_true, decide_eq_true_eq]
  left
  show e.toDays < (Date.ofDays (e.toDays + 1)).toDays
  rw [(Date.ofDays_spec _).2]
  omega

/-- Art. 18(2)(a): no early redemption before the Art. 17(1)(a) date. -/
theorem no_redemption_before_rampUp (e r d : Date) (f : Bool) (p : RedemptionPolicy)
    (hd : d ≤ e) (hr : d < r) : mayRedeem e r d f (some p) = false := by
  have h1 : decide (e < d) = false :=
    decide_eq_false (fun h2 => absurd (Nat.lt_of_lt_of_le h2 hd) (Nat.lt_irrefl _))
  have h2 : decide (r ≤ d) = false :=
    decide_eq_false (fun h3 => absurd (Nat.lt_of_lt_of_le hr h3) (Nat.lt_irrefl _))
  simp only [mayRedeem]
  rw [h1, h2]
  simp

/-- Art. 18(2)(d): redemption capacity, a percentage of the Art. 9(1)(b) assets (cents). -/
def redemptionCapacity (p : RedemptionPolicy) (liquidAssets : Nat) : Nat :=
  p.capBp * liquidAssets / 10000

/-- Art. 18(2)(e): amount granted on a request `req` when requests total `total`. -/
def redemptionGranted (p : RedemptionPolicy) (liquidAssets req total : Nat) : Nat :=
  proRata req total (redemptionCapacity p liquidAssets)

/-- Art. 18(5): repayment in kind is possible only if the rules offer it with fair treatment,
    the investor asks in writing and no rule restricts the transfer. -/
def inKindAllowed (offeredFairly writtenRequest noTransferRestriction : Bool) : Bool :=
  offeredFairly && writtenRequest && noTransferRestriction

/-- Art. 18(4) and (5): the means of repayment. -/
inductive Repayment where
  /-- Art. 18(4): cash. -/
  | cash
  /-- Art. 18(5): in kind, with the three conditions. -/
  | inKind (offeredFairly writtenRequest noTransferRestriction : Bool)
  deriving DecidableEq, Repr

/-- Art. 18(4) and (5): the repayment is allowed. -/
def Repayment.allowed : Repayment → Bool
  | .cash => true
  | .inKind a b c => inKindAllowed a b c

/-- Art. 18(4): investors always have the option to be repaid in cash. -/
theorem cash_always : Repayment.cash.allowed = true := rfl

/-! ## Secondary market and matching (Art. 19), issue (Art. 20), disposal (Art. 21),
distribution (Art. 22) -/

/-- Art. 19(2a)(a): the elements the matching policy sets out clearly. -/
structure MatchingPolicy where
  /-- Point (i): transfer process. -/
  process : Bool := true
  /-- Point (ii): role of the manager or administrator. -/
  role : Bool := true
  /-- Point (iii): request periods. -/
  periods : Bool := true
  /-- Point (iv): execution price rules. -/
  price : Bool := true
  /-- Point (v): pro-ration rules. -/
  proRation : Bool := true
  /-- Point (vi): disclosure. -/
  disclosure : Bool := true
  /-- Point (vii): fees, costs and charges. -/
  fees : Bool := true
  /-- Point (b): fair treatment and pro rata matching. -/
  fair : Bool := true
  /-- Point (c): liquidity monitoring and compatibility with the strategy. -/
  liquidityCompatible : Bool := true
  deriving DecidableEq, Repr

/-- Art. 19(2a): the rules may provide for matching. -/
def MatchingPolicy.ok (p : MatchingPolicy) : Bool :=
  p.process && p.role && p.periods && p.price && p.proRation && p.disclosure && p.fees &&
  p.fair && p.liquidityCompatible

/-- Art. 19(2a)(b): the amount matched for an exiting request `req`, when exits total
    `exits` and entries total `entries`. -/
def matchedFor (req exits entries : Nat) : Nat := proRata req exits entries

/-- Art. 19(2a)(b): an exiting investor never gets more than requested. -/
theorem matchedFor_le (req exits entries : Nat) : matchedFor req exits entries ≤ req :=
  proRata_le_req _ _ _

/-- Art. 20(2): new units may be issued below net asset value only after a prior offer to
    existing investors. -/
def issueAllowed (price nav : Nat) (priorOffer : Bool) : Bool :=
  decide (nav ≤ price) || priorOffer

/-- Art. 21(1): the authority is informed of the disposal at the latest one year before the end
    of life. -/
def disposalNoticeInTime (informed endOfLife : Date) : Bool :=
  decide (informed.addMonths 12 ≤ endOfLife)

/-- Art. 21(1): an earlier notice is also in time. -/
theorem disposalNotice_earlier {a b e : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hb2 : disposalNoticeInTime b e = true) : disposalNoticeInTime a e = true := by
  simp only [disposalNoticeInTime, decide_eq_true_eq] at *
  exact Nat.le_trans (Date.addMonths_mono ha hb h 12) hb2

/-- Art. 22(2): proceeds that may be distributed, net of those required for future
    commitments (cents). -/
def distributable (proceeds futureCommitments : Nat) : Nat := proceeds - futureCommitments

/-- Art. 22(2): never more than the proceeds. -/
theorem distributable_le (p f : Nat) : distributable p f ≤ p := Nat.sub_le p f

/-! ## Transparency and marketing (Arts. 23, 27, 29 to 31) -/

/-- Arts. 23(1), 23(4), 30(4) and 31(4): documents of the ELTIF. -/
structure Documents where
  /-- Art. 23(1): prospectus published. -/
  prospectus : Bool
  /-- Art. 23(1): key information document (Regulation (EU) No 1286/2014). -/
  kid : Bool
  /-- Art. 23(4): prominent information on the illiquid nature. -/
  illiquidity : Bool
  /-- Arts. 23(3a) and 30(4): feeder disclosure of the 85 % investment in the master. -/
  feederDisclosure : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(1), 23(1), 23(4), 30(4) and 31: the ELTIF may be marketed; `toRetail` is marketing
    to retail investors, `notified` the notification under Art. 31(1) or (2). -/
def mayMarket (m : Marketing) (authorised notified toRetail feeder : Bool) (d : Documents) :
    Bool :=
  authorised && notified && d.prospectus && d.illiquidity &&
  (!toRetail || (m == .retail && d.kid)) && (!feeder || d.feederDisclosure)

/-- Arts. 23(1) and 31(3): no retail marketing without a key information document. -/
theorem retail_needs_kid (m : Marketing) (a n f : Bool) (d : Documents) (h : d.kid = false) :
    mayMarket m a n true f d = false := by
  simp [mayMarket, h]

/-- Art. 31(3): a professional-only ELTIF is never marketed to retail investors. -/
theorem professionalOnly_not_retail (a n f : Bool) (d : Documents) :
    mayMarket .professionalOnly a n true f d = false := by
  simp [mayMarket]

/-- Arts. 27 and 29(1) to (3): the manager and depositary of an ELTIF marketed to retail
    investors. -/
structure RetailSetup where
  /-- Art. 27: internal assessment process (Art. 16(3) and 24(2) of Directive 2014/65/EU). -/
  internalAssessment : Bool
  /-- Art. 29(1): depositary of the type of Art. 23(2) of Directive 2009/65/EC. -/
  ucitsTypeDepositary : Bool
  /-- Art. 29(2) and (3): the depositary's liability is discharged, excluded or limited. -/
  liabilityLimited : Bool
  deriving DecidableEq, Repr

/-- Arts. 27 and 29(1) to (3): the setup complies; nothing is required of a professional-only
    ELTIF under these articles. -/
def RetailSetup.ok (m : Marketing) (s : RetailSetup) : Bool :=
  m == .professionalOnly || (s.internalAssessment && s.ucitsTypeDepositary && !s.liabilityLimited)

/-- Art. 29(5): reuse of assets held in custody. -/
structure Reuse where
  /-- Point (a): for the account of the ELTIF. -/
  forEltif : Bool
  /-- Point (b): on the manager's instructions. -/
  onInstructions : Bool
  /-- Point (c): for the benefit of the ELTIF and investors. -/
  inInterest : Bool
  /-- Point (d): market value of the title-transfer collateral, in cents. -/
  collateral : Nat
  /-- Market value of the reused assets, in cents. -/
  value : Nat
  /-- Premium over the value, in cents. -/
  premium : Nat
  deriving DecidableEq, Repr

/-- Art. 29(5): reuse is allowed. -/
def Reuse.allowed (r : Reuse) : Bool :=
  r.forEltif && r.onInstructions && r.inInterest && decide (0 < r.premium) &&
  decide (r.value + r.premium ≤ r.collateral)

/-- Art. 29(5): allowed reuse is over-collateralised. -/
theorem reuse_overcollateralised (r : Reuse) (h : r.allowed = true) : r.value < r.collateral := by
  simp only [Reuse.allowed, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 30(1) to (3): facts of a sale of units of an ELTIF to a retail investor. -/
structure RetailSale where
  /-- Art. 30(3): staff, director, officer, agent or employee of the manager or an affiliate,
      with sufficient knowledge of the ELTIF. -/
  insider : Bool := false
  /-- Art. 30(1): suitability assessed under Art. 25(2) of Directive 2014/65/EU. -/
  suitabilityAssessed : Bool
  /-- Art. 30(1): statement on suitability provided. -/
  statementProvided : Bool
  /-- Art. 30(1) third subparagraph (a): the assessment is given in the context of advice. -/
  advice : Bool
  /-- Art. 30(1): the ELTIF is suitable for the investor. -/
  suitable : Bool
  /-- Art. 30(1) third subparagraph: express consent obtained. -/
  expressConsent : Bool := false
  /-- Art. 30(1) fourth subparagraph: record established. -/
  record : Bool := true
  /-- Art. 30(2)(a): written alert on the life above 10 years given. -/
  lifeAlert : Bool := false
  /-- Art. 30(2)(b): written alert on matching given. -/
  matchingAlert : Bool := false
  deriving DecidableEq, Repr

/-- Art. 30(2)(a): the life of the ELTIF exceeds 10 years (from authorisation, Assumptions). -/
def longLife (authorised endOfLife : Date) : Bool :=
  decide (authorised.addMonths 120 < endOfLife)

/-- Art. 30(1) third subparagraph: express consent is needed where the assessment is not given
    in the context of advice and the ELTIF is unsuitable. -/
def RetailSale.consentNeeded (s : RetailSale) : Bool := !s.advice && !s.suitable

/-- Art. 30(1) to (3): the sale may proceed; `long` is a life above 10 years and `matching`
    whether the rules provide for matching (Art. 19(2a)). -/
def RetailSale.allowed (long matching : Bool) (s : RetailSale) : Bool :=
  s.insider ||
  (s.suitabilityAssessed && s.statementProvided && s.record &&
   (s.suitable || (s.consentNeeded && s.expressConsent)) &&
   (!long || s.lifeAlert) && (!matching || s.matchingAlert))

/-- Art. 30(1): outside the Art. 30(3) exemption, no retail sale without a suitability
    assessment. -/
theorem sale_needs_suitability (l m : Bool) (s : RetailSale) (hi : s.insider = false)
    (hs : s.suitabilityAssessed = false) : s.allowed l m = false := by
  simp [RetailSale.allowed, hi, hs]

/-- Art. 30(1): an unsuitable ELTIF needs express consent; without advice this is the third
    subparagraph, with advice the sale is refused altogether (Assumptions). -/
theorem unsuitable_needs_consent (l m : Bool) (s : RetailSale) (hi : s.insider = false)
    (hu : s.suitable = false) (hc : s.expressConsent = false) : s.allowed l m = false := by
  simp [RetailSale.allowed, hi, hu, hc]

/-- Art. 30(2)(a): a long-life ELTIF needs the written alert. -/
theorem long_life_needs_alert (m : Bool) (s : RetailSale) (hi : s.insider = false)
    (ha : s.lifeAlert = false) : s.allowed true m = false := by
  simp [RetailSale.allowed, hi, ha]

/-- Art. 30(7): last day of the two-week cancellation period after signature (Reg 1182/71). -/
def cancellationEnd (hol : List Date) (signature : Date) : Nat :=
  periodEnd hol signature (.weeks 2)

/-- Art. 30(7): the retail investor may cancel on `d`, during the subscription period or the
    two weeks after signature. -/
def mayCancel (hol : List Date) (subscriptionEnd signature d : Date) : Bool :=
  decide (d ≤ subscriptionEnd) || decide (d.toDays ≤ cancellationEnd hol signature)

/-- Art. 30(7): the cancellation period lasts at least 14 days after signature. -/
theorem cancellation_at_least_two_weeks (hol : List Date) (s : Date) :
    s.toDays + 14 ≤ cancellationEnd hol s :=
  lastDay_le_periodEnd hol s (.weeks 2)

/-- Art. 30(5) and (6): equal treatment within a class and no liability beyond the original
    commitment, for an ELTIF marketed to retail investors. -/
def retailTermsOk (equalTreatment noFurtherLiability : Bool) : Bool :=
  equalTreatment && noFurtherLiability

/-! ## Non-vacuity -/

/-- Art. 13: a retail infrastructure ELTIF of EUR 100 million meeting every limit (60 % eligible
    in four undertakings and two real assets). -/
def sampleRetail : Portfolio :=
  { capital := eur 100000000, eligible := eur 60000000,
    perUndertaking := [eur 15000000, eur 10000000, eur 10000000, eur 5000000],
    perRealAsset := [eur 12000000, eur 8000000],
    perBody := [⟨eur 9000000, false⟩, ⟨eur 20000000, true⟩],
    sts := eur 5000000, perCounterparty := [eur 3000000] }

/-- Art. 13: the sample retail portfolio is compliant (non-vacuity witness). -/
theorem sampleRetail_compliant : sampleRetail.compliant .retail false = true := by decide

/-- Art. 13(2)(b): a 25 % single real asset breaks the retail limit but not the
    professional-only rules (counterexample to diversification for professionals). -/
theorem real_asset_25 :
    ({ sampleRetail with perRealAsset := [eur 25000000] } : Portfolio).compliant .retail false
      = false ∧
    ({ sampleRetail with perRealAsset := [eur 25000000] } : Portfolio).compliant
      .professionalOnly false = true := by decide

end EuLaw.Finance.ELTIF
