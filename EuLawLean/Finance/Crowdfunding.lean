import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.MiFID
import EuLawLean.Finance.Prospectus

/-!
# European Crowdfunding Service Providers Regulation (EU) 2020/1503 (partial)

Regulation (EU) 2020/1503 of the European Parliament and of the Council of 7 October 2020 on
European crowdfunding service providers for business, and amending Regulation (EU) 2017/1129 and
Directive (EU) 2019/1937, OJ L 347, 20.10.2020, p. 1,
ELI http://data.europa.eu/eli/reg/2020/1503/oj.

## Version used

Original text 32020R1503 (CELLAR). CELLAR records one later act: Commission Delegated
Regulation (EU) 2022/1988 of 12 July 2022 (OJ L 273, 21.10.2022, p. 3), adopted under
Art. 48(3), read on CELLAR in this run. It does not change the wording of the Regulation: its
Art. 1 extends the transitional period of Art. 48(1) until 10 November 2023; its Art. 2: entry
into force on the day following publication, application from 11 November 2022. The text of
Art. 48(1) still reads "10 November 2022"; the model keeps both dates. No other amending act is
recorded by CELLAR, so this is the text applicable on 11 December 2026.

## Checked figures and rules

* Art. 1(2)(a) and (b): no application to services for project owners that are consumers
  (Directive 2008/48/EC) or to other related services provided under national law.
* Art. 1(2)(c): no application to crowdfunding offers with a consideration of more than
  EUR 5 000 000, calculated over 12 months as the sum of (i) the consideration of crowdfunding
  offers of transferable securities and admitted instruments and the loans raised through a
  platform by the project owner and (ii) its offers to the public exempt under Art. 1(3) or
  Art. 3(2) of Regulation (EU) 2017/1129.
* Art. 1(3): no national credit institution authorisation for project owners accepting, or
  investors granting, loans facilitated by a crowdfunding service provider.
* Art. 2(1)(a): crowdfunding services are the facilitation of loans and the placing without a
  firm commitment (with reception and transmission of orders) through a platform; Art. 2(1)(j)
  and (k): sophisticated investors are MiFID professional clients of Annex II, Section I,
  points (1) to (4), of Directive 2014/65/EU or investors approved under Annex II.
* Art. 3(1): only legal persons established in the Union and authorised under Art. 12; Art. 3(6):
  one illiquid or indivisible asset per special purpose vehicle.
* Art. 6(1): the portfolio mandate has at least two of four criteria; Art. 6(3): records kept at
  least three years after maturity.
* Art. 8(1) and (2): no participation in offers; no project owners among shareholders of 20 % or
  more, managers, employees or persons linked to them by control.
* Art. 10(2): funds deposited with a central bank or a credit institution.
* Art. 11(1): prudential safeguards of at least the higher of EUR 25 000 and one quarter of the
  fixed overheads of the preceding year, including three months of loan servicing costs where
  loans are facilitated; Art. 11(2): own funds (CET1), insurance, or both; Art. 11(3) and (4):
  CRR, IFR, EMD and PSD2 entities are exempt; Art. 11(5): estimates during the first 12 months;
  Art. 11(6): insurance of at least one year, 90 days' notice, authorised third-party insurer;
  Art. 11(7): six risks covered; Art. 11(8) and (9): fixed overheads computed from total
  expenses minus five items plus fixed expenses borne by third parties.
* Art. 12(2): eighteen items (a) to (r); Art. 12(4): completeness checked within 25 working
  days of receipt; Art. 12(5): refusal to review after the deadline for missing information;
  Art. 12(7): consultation of another Member State in three group cases; Art. 12(8): reasoned
  decision within three months of receipt of a complete application; Art. 12(10): notification
  within three working days of the decision; Art. 12(14): documents already submitted under
  another authorisation are not required again.
* Art. 13(2): an extension of the authorisation follows Art. 12(4) to (11).
* Art. 14(3): a withdrawal stays in the register for five years.
* Art. 16(2): competent authorities forward the annual project list to ESMA within one month.
* Art. 17(1): withdrawal if unused within 18 months, renounced, nine successive months without
  services and no administration of contracts, irregular means, conditions no longer met,
  serious infringement; second subparagraph: anti-money laundering infringements of a payment
  service provider, or loss of a payment or investment services authorisation not remedied
  within 40 calendar days.
* Art. 18(2): the single point of contact communicates within 10 working days; Art. 18(4): the
  provider may start on receipt of the communication or at the latest 15 calendar days after
  submitting the information.
* Art. 20(1): default rates over at least the preceding 36 months; outcome statement within four
  months of the end of the financial year.
* Art. 21(1) to (4): entry knowledge test, risk warning and acknowledgement; Art. 21(3): review
  every two years; Art. 21(5): simulation of the ability to bear loss, 10 % of net worth;
  Art. 21(6): yearly review, investors are not prevented from investing; Art. 21(7): above the
  higher of EUR 1 000 and 5 % of net worth: risk warning, explicit consent and proof of
  understanding, each time.
* Art. 22(1): the offer binds the project owner until the earlier of its expiry and the reaching
  of the (maximum) target; Art. 22(2) and (3): reflection period of four calendar days from the
  offer to invest or expression of interest, revocation without reason or penalty; Art. 22(7):
  only the initial mandate in portfolio management.
* Art. 23(2) and (3): language of the authorising Member State or of the Member State of the
  marketing; Art. 23(6): Annex I, disclaimer and risk warning; Art. 23(7): no footnotes other
  than legal references, stand-alone, at most six A4 sides, Part F annexed if over one side for
  admitted instruments; Art. 23(12): suspension for at most 30 calendar days, then cancellation;
  Art. 23(13): advice to refrain if no translation; Art. 23(14): ex ante notification at least
  seven working days before, no ex ante approval; Art. 23(15): the sheet replaces the PRIIPs KID.
* Art. 24(1) and (3): platform-level sheet with Parts H and I of Annex I, at most six A4 sides.
* Art. 26(a) and (c): records and agreements kept for at least five years.
* Art. 39(1)(a): the provisions whose infringement must be sanctionable; Art. 39(2)(d) to (f):
  maximum fines of at least twice the benefit and of at least EUR 500 000, or for a legal
  person up to 5 % of total annual turnover.
* Art. 41: appeal where no decision is taken within six months of a complete application.
* Art. 44(2): delegation of Art. 48(3) for 36 months from 9 November 2020.
* Art. 46: new Art. 1(4)(k) of Regulation (EU) 2017/1129 (bridge to `Prospectus`).
* Art. 48(1): national-law provision until 10 November 2022 (extended to 10 November 2023 by
  Delegated Regulation 2022/1988) or until authorisation, whichever is sooner; Art. 48(3):
  one extension by 12 months.
* Art. 49: for 24 months from 10 November 2021, a national prospectus threshold below
  EUR 5 000 000 replaces the Art. 1(2)(c) threshold.
* Art. 50(1): Art. 47 applies from 10 November 2021, postponed to the transposition date of
  Directive (EU) 2019/1937 if that is later.
* Art. 51: entry into force on the twentieth day following publication (9 November 2020),
  application from 10 November 2021.
* Annex I: Parts A to F and H for securities and admitted instruments; Part G instead of D, E
  and F for loans; Parts H and I at platform level.
* Annex II, Section I: legal persons meeting one of own funds EUR 100 000, net turnover
  EUR 2 000 000, balance sheet EUR 1 000 000; natural persons meeting two of (a) income
  EUR 60 000 or portfolio over EUR 100 000, (b) one year in the financial sector or 12 months
  as an executive of a point (1) legal person, (c) 10 significant transactions per quarter over
  four quarters; Section II: request with three items, approval unless reasonable doubts,
  valid two years; Section III: MiFID professional clients with proof of status.

No judgment of the Court of Justice is linked to the Regulation by CELLAR. Pending proposals
were not checked against their text; none is modelled.

## Assumptions

* Amounts are in euro cents. "More than" and "exceeds" are strict; "at least" and "up to" are
  inclusive.
* Art. 1(2)(c): the 12 months are those ending on the date of the new offer: an earlier raise
  counts if it is dated on or before the offer and less than 12 months before it
  (`addMonths 12`). The new offer itself is counted. Raises are classified by the input.
* Art. 11(1)(b): the three months of loan servicing costs are part of the fixed overheads and
  are therefore quartered; the input is the part not already in the total expenses. The
  quarter is compared exactly (`overheads ≤ 4 * safeguards`), without rounding. Art. 11(2)(c):
  a combination adds own funds and insurance cover.
* Art. 12(4) and (10), Art. 18(2), Art. 23(14): working days are counted with
  `AccessToDocuments.addWorkingDays` from the day of the event; "at least seven working days
  before" means the seventh working day after notification is on or before availability.
* Art. 12(8), Art. 16(2), Art. 20(1)(b): month periods end under Reg 1182/71 (`periodEnd`, moved
  to the next working day). Art. 41: the six months are counted from the submission of the
  complete application, with no move to a working day.
* Art. 22(3): the reflection period "starts at the moment" of the offer and "expires after four
  calendar days". The model applies Reg 1182/71 in full (`periodEnd hol offer (.days 4)`: the
  day of the offer is not counted and an end on a weekend or holiday moves to the next working
  day); `reflectionLastCalendarDay` gives the reading without that move. A 96-hour reading is
  not modelled.
* Art. 21(5): the Regulation lists the inputs of the net worth (income, assets excluding
  personal and investment property and pension funds, commitments) but no formula; net worth
  is an input. The ability to bear loss is rounded down to the cent.
* Art. 23(12): the 30 calendar days run from the day of suspension (not counted); the offer is
  cancelled from the day after the thirtieth day if not corrected by then.
* Art. 17(1)(a): "not used" is read as no crowdfunding service provided; Art. 17(1)(c): the nine
  months are given as a count of successive months; the 18 months end with `addMonths 18`.
* Art. 39(2)(e): the "or of up to 5 % of the total annual turnover" alternative for legal persons
  is modelled only as the amount `turnoverCap`; Art. 39(1)(a) is modelled at article level.
* Art. 48(1): "until" is inclusive. The extension applies from 11 November 2022, the day after
  the original end, so there is no gap (`extension_seamless`).
* Art. 49: the 24 months from 10 November 2021 end on 10 November 2023 inclusive.
* Annex II, Section I(2)(c): "average frequency of 10 per quarter over the previous four
  quarters" is read as at least 40 transactions of significant size over those quarters, as in
  `MiFID`; "significant size" is left to the input. Section II: the approval is valid until
  `addMonths 24` inclusive.
* Annex II, Section III and Art. 2(1)(j): the MiFID categories are taken from
  `MiFID.PerSe.qualifies`.
-/

namespace EuLaw.Finance.Crowdfunding

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays
  addWorkingDays_mono_start)

/-- Amounts in euro cents (Art. 1(2)(c), Art. 11(1)(a), Art. 21(7), Annex II): EUR `n`. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 44, 48, 49 and 51; Delegated Regulation 2022/1988) -/

/-- Art. 51: publication in OJ L 347 of 20 October 2020. -/
def published : Date := ⟨2020, 10, 20⟩

/-- Art. 51, first paragraph: entry into force on 9 November 2020. -/
def inForce : Date := ⟨2020, 11, 9⟩

/-- Art. 51, second paragraph: application from 10 November 2021. -/
def applicationDate : Date := ⟨2021, 11, 10⟩

/-- Art. 51: the twentieth day following publication is 9 November 2020. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 51: entry into force precedes application. -/
theorem inForce_before_application : inForce < applicationDate := by decide

/-- Art. 44(2): the power of Art. 48(3) is conferred for 36 months from 9 November 2020. -/
def delegationEnd : Date := inForce.addMonths 36

/-- Art. 44(2): the delegation runs until 9 November 2023. -/
theorem delegationEnd_eq : delegationEnd = ⟨2023, 11, 9⟩ := by decide

/-- Art. 48(3): adoption of Delegated Regulation (EU) 2022/1988 on 12 July 2022. -/
def extensionAdopted : Date := ⟨2022, 7, 12⟩

/-- Art. 48(3): publication of Delegated Regulation 2022/1988 in OJ L 273 of 21 October 2022. -/
def extensionPublished : Date := ⟨2022, 10, 21⟩

/-- Art. 48(3): entry into force of Delegated Regulation 2022/1988 (its Art. 2). -/
def extensionInForce : Date := ⟨2022, 10, 22⟩

/-- Art. 48(3): application of Delegated Regulation 2022/1988 from 11 November 2022. -/
def extensionApplies : Date := ⟨2022, 11, 11⟩

/-- Art. 48(3): Delegated Regulation 2022/1988 enters into force on the day following
    publication. -/
theorem extensionInForce_eq :
    Institutions.OfficialJournal.entryIntoForce extensionPublished (some .dayFollowing) =
      extensionInForce := by
  decide

/-- Arts. 44(2) and 48(3): Delegated Regulation 2022/1988 was adopted within the delegation. -/
theorem extension_within_delegation :
    inForce ≤ extensionAdopted ∧ extensionAdopted ≤ delegationEnd := by decide

/-- Art. 48(1) as published: the transitional period ends on 10 November 2022. -/
def originalTransitionalEnd : Date := ⟨2022, 11, 10⟩

/-- Art. 48(1) as extended by Art. 1 of Delegated Regulation 2022/1988: 10 November 2023. -/
def transitionalEnd : Date := ⟨2023, 11, 10⟩

/-- Art. 48(3): the extension is once by a 12-month period. -/
theorem extension_is_twelve_months : originalTransitionalEnd.addMonths 12 = transitionalEnd := by
  decide

/-! ## Transitional period (Art. 48) -/

/-- Art. 48(1): a provider may still provide crowdfunding services under national law on `d`,
    given the end of the transitional period and the date of its Art. 12 authorisation, if any:
    until the end date or until authorisation, whichever is sooner. -/
def mayContinueUnderNationalLaw (endDate : Date) (authorisedOn : Option Date) (d : Date) : Bool :=
  decide (d ≤ endDate) &&
    (match authorisedOn with
     | none => true
     | some a => decide (d < a))

/-- Art. 48(1) with Delegated Regulation 2022/1988: the rule applicable from 11 November 2022. -/
def transitionalPermitted (authorisedOn : Option Date) (d : Date) : Bool :=
  mayContinueUnderNationalLaw transitionalEnd authorisedOn d

/-- Art. 48(1) and Delegated Regulation 2022/1988, Art. 2: before the extension applied, the
    original and the extended rule give the same answer, so the extension leaves no gap. -/
theorem extension_seamless (a : Option Date) (d : Date) (hd : d < extensionApplies) :
    mayContinueUnderNationalLaw originalTransitionalEnd a d = transitionalPermitted a d := by
  have h1 : originalTransitionalEnd.toDays + 1 = extensionApplies.toDays := by decide
  have h2 : originalTransitionalEnd.toDays ≤ transitionalEnd.toDays := by decide
  have hd' : d.toDays < extensionApplies.toDays := hd
  have e1 : d ≤ originalTransitionalEnd := show d.toDays ≤ originalTransitionalEnd.toDays by omega
  have e2 : d ≤ transitionalEnd := show d.toDays ≤ transitionalEnd.toDays by omega
  simp [transitionalPermitted, mayContinueUnderNationalLaw, e1, e2]

/-- Art. 48(1): authorisation ends the national-law regime ("whichever is sooner"). -/
theorem transitional_ends_on_authorisation (a d : Date) (h : a ≤ d) :
    transitionalPermitted (some a) d = false := by
  have h' : ¬ d < a := fun hlt => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt h)
  simp [transitionalPermitted, mayContinueUnderNationalLaw, h']

/-- Art. 48(1): after 10 November 2023 no provider may rely on national law. -/
theorem transitional_over (a : Option Date) (d : Date) (h : transitionalEnd < d) :
    transitionalPermitted a d = false := by
  have h' : ¬ d ≤ transitionalEnd := fun hle => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hle)
  simp [transitionalPermitted, mayContinueUnderNationalLaw, h']

/-! ## Scope (Arts. 1, 2 and 49) -/

/-- Art. 1(2)(c): kinds of funding raised by a project owner. -/
inductive RaiseKind where
  /-- Point (i): crowdfunding offer of transferable securities or admitted instruments. -/
  | crowdfundingSecurities
  /-- Point (i): loans raised through a crowdfunding platform. -/
  | crowdfundingLoan
  /-- Point (ii): offer to the public exempt under Art. 1(3) or Art. 3(2) of Regulation (EU)
      2017/1129. -/
  | exemptPublicOffer
  /-- Anything else (for instance an offer with an approved prospectus, a bank loan). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2)(c): the kinds counted towards the EUR 5 000 000. -/
def RaiseKind.counted : RaiseKind → Bool
  | .other => false
  | _ => true

/-- Art. 1(2)(c): an earlier raise of the project owner. -/
structure Raise where
  /-- Date of the offer or loan. -/
  date : Date
  /-- Consideration (cents). -/
  consideration : Nat
  /-- Kind. -/
  kind : RaiseKind
  deriving DecidableEq, Repr

/-- Art. 1(2)(c): `d` falls in the 12 months ending on `offerDate`. -/
def inWindow (offerDate d : Date) : Bool :=
  decide (d ≤ offerDate) && decide (offerDate < d.addMonths 12)

/-- Art. 1(2)(c): the amount of an earlier raise counted for an offer on `offerDate`. -/
def countedAmount (offerDate : Date) (r : Raise) : Nat :=
  if r.kind.counted && inWindow offerDate r.date then r.consideration else 0

/-- Art. 1(2)(c): sum of points (i) and (ii) over 12 months, the new offer included. -/
def aggregate (offer : Nat) (offerDate : Date) (priors : List Raise) : Nat :=
  offer + priors.foldr (fun r acc => countedAmount offerDate r + acc) 0

/-- Art. 1(2)(c): EUR 5 000 000. -/
def threshold : Nat := eur 5000000

/-- Art. 49: end of the 24 months from 10 November 2021. -/
def art49End : Date := applicationDate.addMonths 24

/-- Art. 49: the derogation ends on 10 November 2023. -/
theorem art49End_eq : art49End = ⟨2023, 11, 10⟩ := by decide

/-- Art. 49: the derogation is in effect on `d`. -/
def art49Active (d : Date) : Bool := decide (applicationDate ≤ d) && decide (d ≤ art49End)

/-- Arts. 1(2)(c) and 49: the threshold applicable on `d` in a Member State whose prospectus
    threshold (Regulation (EU) 2017/1129) is `nationalProspectus` (cents). -/
def effectiveThreshold (d : Date) (nationalProspectus : Nat) : Nat :=
  if art49Active d && decide (nationalProspectus < threshold) then nationalProspectus
  else threshold

/-- Arts. 1(2)(c) and 49: the offer is within the threshold of the Regulation. -/
def withinThreshold (d : Date) (nationalProspectus offer : Nat) (priors : List Raise) : Bool :=
  decide (aggregate offer d priors ≤ effectiveThreshold d nationalProspectus)

/-- Art. 49: the applicable threshold never exceeds EUR 5 000 000. -/
theorem effectiveThreshold_le (d : Date) (n : Nat) : effectiveThreshold d n ≤ threshold := by
  unfold effectiveThreshold
  by_cases h : art49Active d = true
  · by_cases hn : n < threshold
    · simp [h, hn]; omega
    · simp [h, hn]
  · simp [h]

/-- Art. 49: once the derogation is over, the threshold is EUR 5 000 000 everywhere. -/
theorem effectiveThreshold_after (d : Date) (n : Nat) (h : art49End < d) :
    effectiveThreshold d n = threshold := by
  have h' : ¬ d ≤ art49End := fun hle => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hle)
  simp [effectiveThreshold, art49Active, h']

/-- Helper for Art. 1(2)(c): an additional earlier raise never lowers the aggregate. -/
theorem aggregate_cons (o : Nat) (d : Date) (r : Raise) (l : List Raise) :
    aggregate o d l ≤ aggregate o d (r :: l) := by
  simp only [aggregate, List.foldr]
  omega

/-- Art. 1(2)(c): if an offer is within the threshold, it stays within it with fewer earlier
    raises. -/
theorem within_of_within_cons (d : Date) (n o : Nat) (r : Raise) (l : List Raise)
    (h : withinThreshold d n o (r :: l) = true) : withinThreshold d n o l = true := by
  simp only [withinThreshold, decide_eq_true_eq] at *
  exact Nat.le_trans (aggregate_cons o d r l) h

/-- Art. 1(2)(c): "more than EUR 5 000 000" is strict; exactly EUR 5 000 000 is in scope. -/
theorem exactly_five_million_in_scope (d : Date) (n : Nat) (h : art49End < d) :
    withinThreshold d n threshold [] = true := by
  unfold withinThreshold
  rw [effectiveThreshold_after d n h]
  exact decide_eq_true (Nat.le_of_eq (Nat.add_zero _))

/-- Art. 1(2)(a) to (c): the facts deciding whether the Regulation applies. -/
structure ScopeFacts where
  /-- Point (a): the project owner is a consumer within Directive 2008/48/EC. -/
  projectOwnerConsumer : Bool
  /-- Point (b): another related service provided under national law. -/
  nationalLawService : Bool
  /-- Point (c), with Art. 49: the offer is within the threshold. -/
  withinThreshold : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): the Regulation applies to the offer. -/
def ScopeFacts.applies (s : ScopeFacts) : Bool :=
  !s.projectOwnerConsumer && !s.nationalLawService && s.withinThreshold

/-- Art. 2(1)(a): the activities of a crowdfunding service. -/
inductive Activity where
  /-- Point (i): facilitation of the granting of loans. -/
  | loanFacilitation
  /-- Point (ii): placing without a firm commitment of transferable securities or admitted
      instruments, with the reception and transmission of orders on them. -/
  | placingWithoutFirmCommitment
  /-- Placing on a firm commitment basis or any other activity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): a crowdfunding service matches investors and project owners through a
    crowdfunding platform and consists of an activity of point (i) or (ii). -/
def isCrowdfundingService (throughPlatform : Bool) (a : Activity) : Bool :=
  throughPlatform && a != .other

/-- Art. 1(3): unless the person is a credit institution, national law may not require a banking
    authorisation (Art. 9(1) of Directive 2013/36/EU) for project owners accepting, or investors
    granting, loans facilitated by a crowdfunding service provider. -/
def bankingAuthorisationMayBeRequired (isCreditInstitution : Bool) : Bool := isCreditInstitution

/-- Art. 46: the crowdfunding exemption of Art. 1(4)(k) of Regulation (EU) 2017/1129, as
    claimed for an offer of an authorised provider. -/
def prospectusExemption (authorised : Bool) (within : Bool) : Prospectus.OfferExemption :=
  .crowdfunding authorised within

/-- Art. 46: the Prospectus exemption of an authorised provider holds exactly when the offer is
    within the threshold of Art. 1(2)(c). -/
theorem prospectus_bridge (within : Bool) :
    (prospectusExemption true within).applies = within := by
  cases within <;> rfl

/-! ## Investors (Art. 2(1)(j) and (k), Annex II) -/

/-- Annex II, Section I(1): figures of a legal person (cents). -/
structure LegalPersonFigures where
  /-- Point (a): own funds. -/
  ownFunds : Nat
  /-- Point (b): net turnover. -/
  netTurnover : Nat
  /-- Point (c): balance sheet. -/
  balanceSheet : Nat
  deriving DecidableEq, Repr

/-- Annex II, Section I(1): a legal person meets at least one of the three criteria. -/
def LegalPersonFigures.qualifies (f : LegalPersonFigures) : Bool :=
  decide (eur 100000 ≤ f.ownFunds) || decide (eur 2000000 ≤ f.netTurnover) ||
    decide (eur 1000000 ≤ f.balanceSheet)

/-- Annex II, Section I(2): profile of a natural person. -/
structure NaturalPersonProfile where
  /-- Point (a): personal gross income per fiscal year (cents). -/
  grossIncome : Nat
  /-- Point (a): financial instrument portfolio, cash deposits included (cents). -/
  portfolio : Nat
  /-- Point (b): months in the financial sector in a professional position requiring knowledge
      of the transactions or services envisaged. -/
  monthsFinancialSector : Nat
  /-- Point (b): months in an executive position in a legal person meeting point (1). -/
  monthsExecutive : Nat
  /-- Point (c): transactions of significant size on the capital markets in each of the
      previous four quarters. -/
  quarters : Nat × Nat × Nat × Nat
  deriving DecidableEq, Repr

/-- Annex II, Section I(2)(a): income of at least EUR 60 000 or a portfolio over EUR 100 000. -/
def NaturalPersonProfile.criterionA (p : NaturalPersonProfile) : Bool :=
  decide (eur 60000 ≤ p.grossIncome) || decide (eur 100000 < p.portfolio)

/-- Annex II, Section I(2)(b): one year in the financial sector or 12 months as an executive. -/
def NaturalPersonProfile.criterionB (p : NaturalPersonProfile) : Bool :=
  decide (12 ≤ p.monthsFinancialSector) || decide (12 ≤ p.monthsExecutive)

/-- Annex II, Section I(2)(c): an average of 10 transactions per quarter over four quarters. -/
def NaturalPersonProfile.criterionC (p : NaturalPersonProfile) : Bool :=
  decide (40 ≤ p.quarters.1 + p.quarters.2.1 + p.quarters.2.2.1 + p.quarters.2.2.2)

/-- Annex II, Section I(2): number of criteria met. -/
def NaturalPersonProfile.criteriaMet (p : NaturalPersonProfile) : Nat :=
  (if p.criterionA then 1 else 0) + (if p.criterionB then 1 else 0) +
    (if p.criterionC then 1 else 0)

/-- Annex II, Section I(2): a natural person meets at least two criteria. -/
def NaturalPersonProfile.qualifies (p : NaturalPersonProfile) : Bool := decide (2 ≤ p.criteriaMet)

/-- Annex II, Section II: the content of a request to be treated as sophisticated. -/
structure Request where
  /-- Point (1): attestation of the criteria met. -/
  attestation : Bool
  /-- Point (2): statement of awareness of the protection lost. -/
  awarenessStatement : Bool
  /-- Point (3): statement of liability for the veracity of the information. -/
  liabilityStatement : Bool
  deriving DecidableEq, Repr

/-- Annex II, Section II, second paragraph: the request contains the three items. -/
def Request.complete (r : Request) : Bool :=
  r.attestation && r.awarenessStatement && r.liabilityStatement

/-- Annex II, Section II, third paragraph: the provider approves a complete request of an
    investor meeting Section I unless it has reasonable doubts. -/
def mustApprove (r : Request) (criteriaMet reasonableDoubts : Bool) : Bool :=
  r.complete && criteriaMet && !reasonableDoubts

/-- Art. 2(1)(j): the investor's status. -/
inductive InvestorStatus where
  /-- Art. 2(1)(j) and Annex II, Section III: MiFID professional client of points (1) to (4),
      with proof of that status given to the provider. -/
  | professional (p : MiFID.PerSe) (proofGiven : Bool)
  /-- Annex II, Section II: approved by the provider on the given date. -/
  | approved (on : Date)
  /-- Any other investor. -/
  | retail
  deriving DecidableEq, Repr

/-- Annex II, Section II, fourth paragraph: the approval is valid for two years. -/
def approvalExpiry (on : Date) : Date := on.addMonths 24

/-- Art. 2(1)(j) and (k): the investor is sophisticated on `d`; otherwise it is
    non-sophisticated. -/
def InvestorStatus.sophisticated (s : InvestorStatus) (d : Date) : Bool :=
  match s with
  | .professional p proof => p.qualifies && proof
  | .approved on => decide (on ≤ d) && decide (d ≤ approvalExpiry on)
  | .retail => false

/-- Annex II, Section II, fourth paragraph: after two years a new request is needed. -/
theorem approval_lapses (on d : Date) (h : approvalExpiry on < d) :
    (InvestorStatus.approved on).sophisticated d = false := by
  have h' : ¬ d ≤ approvalExpiry on := fun hle => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hle)
  simp [InvestorStatus.sophisticated, h']

/-! ## Investor protection (Arts. 21 and 22) -/

/-- Art. 21(5): the ability to bear loss is 10 % of net worth (rounded down to the cent). -/
def abilityToBearLoss (netWorth : Nat) : Nat := netWorth / 10

/-- Helper for Arts. 11(1) and 21(7): a number exceeds the higher of two numbers if and only if
    it exceeds both. -/
theorem max_lt_iff' (a b c : Nat) : max a b < c ↔ a < c ∧ b < c :=
  ⟨fun h => ⟨Nat.lt_of_le_of_lt (Nat.le_max_left a b) h,
      Nat.lt_of_le_of_lt (Nat.le_max_right a b) h⟩,
   fun ⟨h1, h2⟩ => by
     rcases Nat.le_total a b with hab | hab
     · rw [Nat.max_eq_right hab]; exact h2
     · rw [Nat.max_eq_left hab]; exact h1⟩

/-- Helper for Art. 11(1): the higher of two numbers is at most `c` if and only if both are. -/
theorem max_le_iff' (a b c : Nat) : max a b ≤ c ↔ a ≤ c ∧ b ≤ c :=
  ⟨fun h => ⟨Nat.le_trans (Nat.le_max_left a b) h, Nat.le_trans (Nat.le_max_right a b) h⟩,
   fun ⟨h1, h2⟩ => by
     rcases Nat.le_total a b with hab | hab
     · rw [Nat.max_eq_right hab]; exact h2
     · rw [Nat.max_eq_left hab]; exact h1⟩

/-- Art. 21(7): the investment exceeds the higher of EUR 1 000 and 5 % of net worth. -/
def largeInvestment (amount netWorth : Nat) : Bool :=
  decide (eur 1000 < amount) && decide (5 * netWorth < 100 * amount)

/-- Art. 21(7): the test is exactly "exceeds the higher of", with 5 % of net worth rounded down
    to the cent (rounding does not change a strict comparison of whole cents). -/
theorem largeInvestment_iff (amount netWorth : Nat) :
    largeInvestment amount netWorth = true ↔ max (eur 1000) (5 * netWorth / 100) < amount := by
  rw [max_lt_iff']
  simp only [largeInvestment, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩

/-- Art. 21(7)(a) to (c): what the provider ensures before a large investment. -/
structure LargeInvestmentSafeguards where
  /-- Point (a): risk warning received. -/
  riskWarning : Bool
  /-- Point (b): explicit consent given. -/
  explicitConsent : Bool
  /-- Point (c): proof of understanding (the Art. 21(1) assessment may serve). -/
  proofOfUnderstanding : Bool
  deriving DecidableEq, Repr

/-- Art. 21(7): the three safeguards are in place. -/
def LargeInvestmentSafeguards.ok (s : LargeInvestmentSafeguards) : Bool :=
  s.riskWarning && s.explicitConsent && s.proofOfUnderstanding

/-- Art. 21(7): the investor may accept the individual offer. Sophisticated investors are
    outside Art. 21. -/
def mayAcceptOffer (sophisticated : Bool) (amount netWorth : Nat)
    (s : LargeInvestmentSafeguards) : Bool :=
  sophisticated || !largeInvestment amount netWorth || s.ok

/-- Art. 21(7): a small investment needs no safeguard. -/
theorem small_needs_nothing (amount netWorth : Nat) (s : LargeInvestmentSafeguards)
    (h : amount ≤ eur 1000) : mayAcceptOffer false amount netWorth s = true := by
  have : ¬ eur 1000 < amount := Nat.not_lt.mpr h
  simp [mayAcceptOffer, largeInvestment, this]

/-- Art. 21(6), second subparagraph: the 10 % simulation is not a cap. An investment above the
    ability to bear loss may be accepted once the Art. 21(7) safeguards are in place
    (counterexample to the natural reading of the 10 % as a limit). -/
theorem loss_capacity_not_a_cap :
    abilityToBearLoss (eur 10000) < eur 5000 ∧
      mayAcceptOffer false (eur 5000) (eur 10000) ⟨true, true, true⟩ = true := by
  decide

/-- Art. 21(1) to (6): the entry assessment of a prospective non-sophisticated investor. -/
structure EntryAssessment where
  /-- Art. 21(2): the information was provided. -/
  infoProvided : Bool
  /-- Art. 21(4): sufficient knowledge, skills and experience. -/
  sufficientKnowledge : Bool
  /-- Art. 21(4): the risk warning was expressly acknowledged. -/
  warningAcknowledged : Bool
  /-- Art. 21(5): the simulation of the ability to bear loss was done. -/
  simulationDone : Bool
  /-- Art. 21(6): receipt of the simulation results was acknowledged. -/
  simulationAcknowledged : Bool
  deriving DecidableEq, Repr

/-- Art. 21(4): a risk warning is required. -/
def EntryAssessment.warningRequired (a : EntryAssessment) : Bool :=
  !a.infoProvided || !a.sufficientKnowledge

/-- Art. 21(1), (4) to (6): full access to invest may be given. -/
def EntryAssessment.fullAccess (a : EntryAssessment) : Bool :=
  a.simulationDone && a.simulationAcknowledged && (!a.warningRequired || a.warningAcknowledged)

/-- Art. 21(6), second subparagraph: insufficient knowledge does not prevent investing once the
    warning is acknowledged. -/
theorem insufficient_knowledge_not_blocking (info : Bool) :
    EntryAssessment.fullAccess ⟨info, false, true, true, true⟩ = true := by
  cases info <;> rfl

/-- Art. 21(3): the assessment is reviewed every two years. -/
def assessmentReviewDue (last : Date) : Date := last.addMonths 24

/-- Art. 21(6): the simulation is reviewed every year. -/
def simulationReviewDue (last : Date) : Date := last.addMonths 12

/-- Art. 22(1): the terms bind the project owner until the earlier of the announced expiry and
    the date the (maximum) target funding goal is reached. -/
def bindingUntil (expiry : Date) (targetReached : Option Date) : Date :=
  match targetReached with
  | none => expiry
  | some t => if t ≤ expiry then t else expiry

/-- Art. 22(1): the offer never binds beyond its announced expiry. -/
theorem bindingUntil_le (e : Date) (t : Option Date) : bindingUntil e t ≤ e := by
  unfold bindingUntil
  split
  · exact Nat.le_refl _
  · split
    · assumption
    · exact Nat.le_refl _

/-- Art. 22(2) and (7): what the investor may revoke. -/
inductive Commitment where
  /-- Art. 22(2): an offer to invest. -/
  | offerToInvest
  /-- Art. 22(2): an expression of interest. -/
  | expressionOfInterest
  /-- Art. 22(7): the initial mandate for individual portfolio management of loans. -/
  | initialMandate
  /-- Art. 22(7): an investment in a specific loan under such a mandate. -/
  | loanUnderMandate
  deriving DecidableEq, Repr

/-- Art. 22(3): last day of the reflection period, four calendar days after the day of the offer,
    under Reg 1182/71 (day of the event not counted, end moved to a working day). -/
def reflectionEnd (hol : List Date) (offerDay : Date) : Nat := periodEnd hol offerDay (.days 4)

/-- Art. 22(3): the alternative reading without the move to a working day. -/
def reflectionLastCalendarDay (offerDay : Date) : Nat := offerDay.toDays + 4

/-- Art. 22(3): the Reg 1182/71 reading never ends earlier than the plain calendar reading. -/
theorem reflection_readings (hol : List Date) (d : Date) :
    reflectionLastCalendarDay d ≤ reflectionEnd hol d :=
  lastDay_le_periodEnd hol d (.days 4)

/-- Art. 22(2), (3) and (7): the investor may revoke on `day` without reason or penalty. -/
def mayRevoke (sophisticated : Bool) (c : Commitment) (hol : List Date) (offerDay day : Date) :
    Bool :=
  !sophisticated && c != .loanUnderMandate && decide (offerDay ≤ day) &&
    decide (day.toDays ≤ reflectionEnd hol offerDay)

/-- Art. 22(2): no penalty is incurred on revocation. -/
def revocationPenalty (_c : Commitment) : Nat := 0

/-- Art. 22(2): sophisticated investors have no reflection period. -/
theorem sophisticated_no_reflection (c : Commitment) (hol : List Date) (o d : Date) :
    mayRevoke true c hol o d = false := by
  simp [mayRevoke]

/-- Art. 22(3): the investor may always revoke on the fourth calendar day after the offer. -/
theorem revoke_on_fourth_day (c : Commitment) (hc : c ≠ .loanUnderMandate) (hol : List Date)
    (o : Date) : mayRevoke false c hol o (Date.ofDays (o.toDays + 4)) = true := by
  have hv := (Date.ofDays_spec (o.toDays + 4)).2
  have h1 : o ≤ Date.ofDays (o.toDays + 4) := show o.toDays ≤ _ by omega
  have h2 := reflection_readings hol o
  have h3 : (Date.ofDays (o.toDays + 4)).toDays ≤ reflectionEnd hol o := by
    unfold reflectionLastCalendarDay at h2; omega
  have hc' : (c != Commitment.loanUnderMandate) = true := bne_iff_ne.mpr hc
  unfold mayRevoke
  rw [hc', decide_eq_true h1, decide_eq_true h3]
  rfl

/-! ## Key investment information sheet (Arts. 23 and 24, Annex I) -/

/-- Annex I: the parts of the key investment information sheet. -/
inductive AnnexIPart where
  /-- Part A: project owner and project. -/
  | A
  /-- Part B: main features of the crowdfunding process. -/
  | B
  /-- Part C: risk factors. -/
  | C
  /-- Part D: offer of transferable securities and admitted instruments. -/
  | D
  /-- Part E: special purpose vehicles. -/
  | E
  /-- Part F: investor rights. -/
  | F
  /-- Part G: loans. -/
  | G
  /-- Part H: fees, information and legal redress. -/
  | H
  /-- Part I: individual portfolio management of loans. -/
  | I
  deriving DecidableEq, Repr

/-- Art. 23(6)(a) and Annex I: the instrument offered. -/
inductive Instrument where
  /-- Loans (Part G instead of Parts D, E and F). -/
  | loan
  /-- Transferable securities. -/
  | securities
  /-- Admitted instruments for crowdfunding purposes. -/
  | admittedInstruments
  deriving DecidableEq, Repr

/-- Art. 23(6)(a) and Annex I: parts required for the instrument; Art. 24(1)(a): Parts H and I
    at platform level. -/
def requiredParts : Instrument → List AnnexIPart
  | .loan => [.A, .B, .C, .G, .H]
  | _ => [.A, .B, .C, .D, .E, .F, .H]

/-- Art. 23: the features of a key investment information sheet. -/
structure KIIS where
  /-- Art. 23(6)(a): the Annex I parts included. -/
  parts : List AnnexIPart
  /-- Art. 23(6)(b): the disclaimer directly underneath the title. -/
  disclaimer : Bool
  /-- Art. 23(6)(c): the risk warning. -/
  riskWarning : Bool
  /-- Art. 23(7): footnotes other than references to the applicable law. -/
  otherFootnotes : Bool
  /-- Art. 23(7): stand-alone durable medium, distinct from marketing communications. -/
  standAlone : Bool
  /-- Art. 23(7): A4 sides if printed, without the Part F annex. -/
  sides : Nat
  /-- Art. 23(7): A4 sides of Part F. -/
  partFSides : Nat
  /-- Art. 23(7): Part F beyond one side is in an annex. -/
  partFAnnexed : Bool
  /-- Art. 23(9): those responsible are identified, with their declaration. -/
  responsibleIdentified : Bool
  deriving DecidableEq, Repr

/-- Art. 23(6), (7) and (9): the sheet is in due form for the instrument. -/
def KIIS.compliant (k : KIIS) (i : Instrument) : Bool :=
  (requiredParts i).all (fun p => decide (p ∈ k.parts)) && k.disclaimer && k.riskWarning &&
    !k.otherFootnotes && k.standAlone && decide (k.sides ≤ 6) && k.responsibleIdentified &&
    (i != .admittedInstruments || decide (k.partFSides ≤ 1) || k.partFAnnexed)

/-- Art. 23(15): a compliant sheet satisfies the PRIIPs key information document obligation of
    Regulation (EU) No 1286/2014. -/
def priipsKidSatisfied (k : KIIS) (i : Instrument) : Bool := k.compliant i

/-- Art. 23(2) and (3): the sheet is in an official language of the Member State (of
    authorisation, or of the marketing communication) or in a language its authorities accept;
    languages are numbered. -/
def languageOk (kiisLanguages officialOrAccepted : List Nat) : Bool :=
  kiisLanguages.any (fun l => decide (l ∈ officialOrAccepted))

/-- Art. 23(13): without the requested translation the provider advises to refrain. -/
def mustAdviseToRefrain (translationRequested translationProvided : Bool) : Bool :=
  translationRequested && !translationProvided

/-- Art. 23(14): an ex ante notification, if required, is made at least seven working days before
    the sheet is made available (no ex ante approval). -/
def exAnteNotificationInTime (hol : List Date) (notified available : Date) : Bool :=
  decide (addWorkingDays hol notified.toDays 7 ≤ available.toDays)

/-- Art. 23(12): status of the offer after an irregularity is signalled. -/
inductive OfferStatus where
  /-- Open. -/
  | active
  /-- Suspended until correction, for at most 30 calendar days. -/
  | suspended
  /-- Cancelled after 30 calendar days without correction. -/
  | cancelled
  deriving DecidableEq, Repr

/-- Art. 23(12): the sheet was completed or corrected by `d`, within the 30 calendar days. -/
def correctedBy (suspendedOn : Date) (correctedOn : Option Date) (d : Date) : Bool :=
  match correctedOn with
  | some c => decide (c ≤ d) && decide (c.toDays ≤ suspendedOn.toDays + 30)
  | none => false

/-- Art. 23(12): status on `d` of an offer suspended on `suspendedOn`, corrected on
    `correctedOn` if at all. -/
def offerStatus (suspendedOn : Date) (correctedOn : Option Date) (d : Date) : OfferStatus :=
  if d < suspendedOn then .active
  else if correctedBy suspendedOn correctedOn d then .active
  else if d.toDays ≤ suspendedOn.toDays + 30 then .suspended
  else .cancelled

/-- Art. 23(12): a suspension never lasts longer than 30 calendar days. -/
theorem suspension_bounded (s : Date) (c : Option Date) (d : Date)
    (h : offerStatus s c d = .suspended) : d.toDays ≤ s.toDays + 30 := by
  by_cases h2 : d.toDays ≤ s.toDays + 30
  · exact h2
  · exfalso
    unfold offerStatus at h
    by_cases h1 : d < s <;> by_cases h3 : correctedBy s c d = true <;> simp [h1, h2, h3] at h

/-- Art. 24(1) and (3): the platform-level sheet of a provider of individual portfolio management
    of loans has Parts H and I, the responsibility statement, and at most six A4 sides. -/
def platformKIISCompliant (parts : List AnnexIPart) (responsibilityStatement : Bool)
    (sides : Nat) : Bool :=
  decide (AnnexIPart.H ∈ parts) && decide (AnnexIPart.I ∈ parts) && responsibilityStatement &&
    decide (sides ≤ 6)

/-! ## Organisational requirements (Arts. 3, 6, 8, 10, 20 and 26) -/

/-- Art. 3(1): only legal persons established in the Union and authorised under Art. 12 may
    provide crowdfunding services. -/
def mayProvide (legalPerson establishedInUnion authorised : Bool) : Bool :=
  legalPerson && establishedInUnion && authorised

/-- Art. 3(6): a special purpose vehicle offers only one illiquid or indivisible asset (on a
    look-through basis). -/
def spvCompliant (underlyingAssets : Nat) : Bool := underlyingAssets == 1

/-- Art. 6(1): the four criteria a portfolio management mandate may specify. -/
structure Mandate where
  /-- Point (a): minimum and maximum interest rate. -/
  interestRange : Bool
  /-- Point (b): minimum and maximum maturity. -/
  maturityRange : Bool
  /-- Point (c): range and distribution of risk categories. -/
  riskCategories : Bool
  /-- Point (d): likelihood of a target rate of return. -/
  targetReturn : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the mandate specifies at least two of the four criteria. -/
def Mandate.valid (m : Mandate) : Bool :=
  decide (2 ≤ (if m.interestRange then 1 else 0) + (if m.maturityRange then 1 else 0) +
    (if m.riskCategories then 1 else 0) + (if m.targetReturn then 1 else 0))

/-- Art. 6(3): records of the mandate and loans kept at least three years after maturity. -/
def loanRecordsUntil (maturity : Date) : Date := maturity.addMonths 36

/-- Art. 8(2): the link of a prospective project owner with the provider. -/
structure OwnerLink where
  /-- Point (a): share of capital or voting rights held in the provider (basis points). -/
  holdingBps : Nat
  /-- Point (b): manager or employee of the provider. -/
  managerOrEmployee : Bool
  /-- Point (c): linked by control to such a shareholder, manager or employee. -/
  controlLinked : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2), first subparagraph: the provider may not accept this person as project owner. -/
def OwnerLink.barred (o : OwnerLink) : Bool :=
  decide (2000 ≤ o.holdingBps) || o.managerOrEmployee || o.controlLinked

/-- Art. 10(2): the entities with which funds may be deposited. -/
inductive Depositary where
  /-- Point (a). -/
  | centralBank
  /-- Point (b): credit institution authorised under Directive 2013/36/EU. -/
  | creditInstitution
  /-- Any other entity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(2): the deposit is allowed. -/
def Depositary.allowed : Depositary → Bool
  | .other => false
  | _ => true

/-- Art. 20(1)(a): default rates are disclosed over at least the preceding 36 months. -/
def defaultRateMonths : Nat := 36

/-- Art. 20(1)(b): the outcome statement is published within four months of the end of the
    financial year. -/
def outcomeStatementDeadline (hol : List Date) (yearEnd : Date) : Nat :=
  periodEnd hol yearEnd (.months 4)

/-- Art. 26(a) and (c): records and client agreements are kept for at least five years. -/
def recordsUntil (d : Date) : Date := d.addMonths 60

/-! ## Prudential requirements (Art. 11) -/

/-- Art. 11(1)(a): EUR 25 000. -/
def prudentialFloor : Nat := eur 25000

/-- Art. 11(8) and (9): the figures for the fixed overheads of the preceding year (cents). -/
structure Overheads where
  /-- Art. 11(8): total expenses after distribution of profits to shareholders. -/
  totalExpenses : Nat
  /-- Art. 11(8)(a): profit-dependent staff bonuses and other remuneration. -/
  bonuses : Nat
  /-- Art. 11(8)(b): employees', directors' and partners' shares in profits. -/
  profitShares : Nat
  /-- Art. 11(8)(c): other discretionary appropriations of profits and variable remuneration. -/
  discretionary : Nat
  /-- Art. 11(8)(d): shared commission and fees payable contingent on receipt. -/
  sharedCommission : Nat
  /-- Art. 11(8)(e): non-recurring expenses from non-ordinary activities. -/
  nonRecurring : Nat
  /-- Art. 11(9): fixed expenses incurred on the provider's behalf by third parties, not already
      in the total expenses. -/
  thirdPartyFixed : Nat
  /-- Art. 11(1)(b): cost of servicing loans for three months, not already in the total. -/
  loanServicing : Nat
  deriving DecidableEq, Repr

/-- Art. 11(1)(b), (8) and (9): the fixed overheads of the preceding year. -/
def Overheads.fixed (o : Overheads) (facilitatesLoans : Bool) : Nat :=
  (o.totalExpenses - (o.bonuses + o.profitShares + o.discretionary + o.sharedCommission +
    o.nonRecurring)) + o.thirdPartyFixed + (if facilitatesLoans then o.loanServicing else 0)

/-- Art. 11(1): the safeguards are at least the higher of EUR 25 000 and one quarter of the fixed
    overheads. -/
def safeguardsSufficient (fixedOverheads safeguards : Nat) : Bool :=
  decide (prudentialFloor ≤ safeguards) && decide (fixedOverheads ≤ 4 * safeguards)

/-- Art. 11(1): the minimum safeguards, the quarter rounded up to the cent. -/
def requiredSafeguards (fixedOverheads : Nat) : Nat :=
  max prudentialFloor ((fixedOverheads + 3) / 4)

/-- Art. 11(1): the minimum is exact: safeguards suffice if and only if they reach it. -/
theorem safeguardsSufficient_iff (f s : Nat) :
    safeguardsSufficient f s = true ↔ requiredSafeguards f ≤ s := by
  unfold requiredSafeguards
  rw [max_le_iff']
  simp only [safeguardsSufficient, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by omega⟩

/-- Art. 11(1): the requirement is monotone in the fixed overheads. -/
theorem requiredSafeguards_mono {a b : Nat} (h : a ≤ b) :
    requiredSafeguards a ≤ requiredSafeguards b := by
  unfold requiredSafeguards
  have : (a + 3) / 4 ≤ (b + 3) / 4 := Nat.div_le_div_right (by omega)
  omega

/-- Art. 11(1): non-vacuity witness: fixed overheads of EUR 200 000 require EUR 50 000, which
    suffices while one cent less does not. -/
theorem safeguards_witness :
    safeguardsSufficient 20000000 5000000 = true ∧ safeguardsSufficient 20000000 4999999 = false := by
  decide

/-- Art. 11(1)(a): the floor of EUR 25 000 always applies. -/
theorem floor_le_required (f : Nat) : prudentialFloor ≤ requiredSafeguards f :=
  Nat.le_max_left _ _

/-- Art. 11(1)(b): facilitating loans never lowers the fixed overheads. -/
theorem loans_raise_overheads (o : Overheads) : o.fixed false ≤ o.fixed true := by
  simp [Overheads.fixed]

/-- Art. 11(2): own funds (CET1) and insurance cover, alone or combined (cents). -/
def safeguardAmount (cet1 insuranceCover : Nat) : Nat := cet1 + insuranceCover

/-- Art. 11(3) and (4): Art. 11(1) does not apply to undertakings subject to Title III of Part
    Three of Regulation (EU) No 575/2013 or to Regulation (EU) 2019/2033, nor to those subject to
    Arts. 4 and 5 of Directive 2009/110/EC or Arts. 7 to 9 of Directive (EU) 2015/2366. -/
def art11Applies (crrOrIfr emdOrPsd2 : Bool) : Bool := !crrOrIfr && !emdOrPsd2

/-- Art. 11(5): forward-looking estimates may be used while in operation less than 12 months and
    no historical data is available. -/
def mayUseEstimates (monthsInOperation : Nat) (historicalAvailable : Bool) : Bool :=
  decide (monthsInOperation < 12) && !historicalAvailable

/-- Art. 11(6) and (7): an insurance policy used as a prudential safeguard. -/
structure InsurancePolicy where
  /-- Art. 11(6)(a): initial term in months. -/
  initialTermMonths : Nat
  /-- Art. 11(6)(b): notice period for cancellation in days. -/
  noticeDays : Nat
  /-- Art. 11(6)(c): authorised insurer. -/
  authorisedInsurer : Bool
  /-- Art. 11(6)(d): third-party provider. -/
  thirdParty : Bool
  /-- Art. 11(7)(a) to (e): the five risks always to be covered. -/
  coreRisksCovered : Bool
  /-- Art. 11(7)(f): gross negligence in asset valuation or credit pricing and scoring. -/
  valuationNegligenceCovered : Bool
  deriving DecidableEq, Repr

/-- Art. 11(6) and (7): the policy qualifies (point (7)(f) where relevant to the business
    model). -/
def InsurancePolicy.qualifies (p : InsurancePolicy) (valuationRelevant : Bool) : Bool :=
  decide (12 ≤ p.initialTermMonths) && decide (90 ≤ p.noticeDays) && p.authorisedInsurer &&
    p.thirdParty && p.coreRisksCovered && (!valuationRelevant || p.valuationNegligenceCovered)

/-! ## Authorisation (Arts. 12, 13 and 41) -/

/-- Art. 12(2)(a) to (r): the items of an application for authorisation. -/
inductive AppItem where
  /-- Point (a): names, website and address. -/
  | names
  /-- Point (b): legal form. -/
  | legalForm
  /-- Point (c): articles of association. -/
  | articles
  /-- Point (d): programme of operations. -/
  | programme
  /-- Point (e): governance and internal control. -/
  | governance
  /-- Point (f): data processing systems. -/
  | dataSystems
  /-- Point (g): operational risks. -/
  | operationalRisks
  /-- Point (h): description of the prudential safeguards. -/
  | prudentialDescription
  /-- Point (i): proof of the prudential safeguards. -/
  | prudentialProof
  /-- Point (j): business continuity plan. -/
  | continuityPlan
  /-- Point (k): identity of the managers. -/
  | managers
  /-- Point (l): good repute and competence of the managers. -/
  | managersFitness
  /-- Point (m): rules keeping Art. 8(2) persons out as project owners. -/
  | conflictRules
  /-- Point (n): outsourcing. -/
  | outsourcing
  /-- Point (o): complaints handling. -/
  | complaints
  /-- Point (p): payment services. -/
  | paymentServices
  /-- Point (q): verification of key investment information sheets. -/
  | kiisVerification
  /-- Point (r): investment limits for non-sophisticated investors (Art. 21(7)). -/
  | investmentLimits
  deriving DecidableEq, Repr

/-- Art. 12(2): the eighteen required items. -/
def requiredItems : List AppItem :=
  [.names, .legalForm, .articles, .programme, .governance, .dataSystems, .operationalRisks,
   .prudentialDescription, .prudentialProof, .continuityPlan, .managers, .managersFitness,
   .conflictRules, .outsourcing, .complaints, .paymentServices, .kiisVerification,
   .investmentLimits]

/-- Art. 12(2) and (14): the application is complete, items already submitted under Directive
    2009/110/EC, 2013/36/EU, 2014/65/EU, (EU) 2015/2366 or national law counting if up to date. -/
def applicationComplete (submitted alreadyHeld : List AppItem) : Bool :=
  requiredItems.all (fun i => decide (i ∈ submitted) || decide (i ∈ alreadyHeld))

/-- Art. 12(4): the authority assesses completeness within 25 working days of receipt (day
    number). -/
def completenessDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 25

/-- Art. 12(8): reasoned decision within three months of receipt of a complete application (day
    number). -/
def decisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 3)

/-- Art. 12(10): the decision is notified within three working days (day number). -/
def notificationDeadline (hol : List Date) (decision : Date) : Nat :=
  addWorkingDays hol decision.toDays 3

/-- Art. 12(4): the completeness check takes at least 25 calendar days of time. -/
theorem completenessDeadline_ge (hol : List Date) (r : Date) :
    r.toDays + 25 ≤ completenessDeadline hol r := le_addWorkingDays hol _ 25

/-- Art. 12(8): the decision deadline is at least three months after completeness. -/
theorem decisionDeadline_ge (hol : List Date) (c : Date) :
    (c.addMonths 3).toDays ≤ decisionDeadline hol c :=
  lastDay_le_periodEnd hol c (.months 3)

/-- Art. 12(8): a later complete application never has an earlier decision deadline. -/
theorem decisionDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : decisionDeadline hol a ≤ decisionDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-- Art. 12(10): notification comes after the decision. -/
theorem notification_after_decision (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ notificationDeadline hol d := le_addWorkingDays hol _ 3

/-- Art. 12(5): after the deadline for the missing information, an incomplete application may be
    refused review. -/
def mayRefuseReview (complete : Bool) (missingInfoDeadline today : Date) : Bool :=
  !complete && decide (missingInfoDeadline < today)

/-- Art. 12(7): the group links requiring consultation of another Member State. -/
structure GroupLinks where
  /-- Point (a): subsidiary of a provider authorised there. -/
  subsidiaryOfProvider : Bool
  /-- Point (b): subsidiary of the parent of such a provider. -/
  sisterOfProvider : Bool
  /-- Point (c): controlled by the persons controlling such a provider. -/
  commonControl : Bool
  deriving DecidableEq, Repr

/-- Art. 12(7) (and Art. 17(3) for withdrawal): consultation is required. -/
def GroupLinks.consultationRequired (g : GroupLinks) : Bool :=
  g.subsidiaryOfProvider || g.sisterOfProvider || g.commonControl

/-- Art. 13(2): a request to extend the authorisation follows the decision deadline of
    Art. 12(8). -/
def extensionDecisionDeadline (hol : List Date) (complete : Date) : Nat :=
  decisionDeadline hol complete

/-- Art. 41: an appeal lies where no decision is taken within six months of the submission of an
    application providing all the required information. -/
def silenceAppealAvailable (completeSubmission today : Date) (decided : Bool) : Bool :=
  !decided && decide (completeSubmission.addMonths 6 < today)

/-! ## Register, supervision and withdrawal (Arts. 14, 16 and 17) -/

/-- Art. 14(3): a withdrawal stays published in the register for five years. -/
def withdrawalPublishedUntil (withdrawal : Date) : Date := withdrawal.addMonths 60

/-- Art. 16(2): the authority forwards the annual list to ESMA within one month (day number). -/
def esmaForwardingDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 17(1): the facts relevant to withdrawal. -/
structure ProviderFacts where
  /-- Date the authorisation was granted. -/
  grantedOn : Date
  /-- First date crowdfunding services were provided, if any. -/
  firstUsedOn : Option Date
  /-- Point (b): authorisation expressly renounced. -/
  renounced : Bool
  /-- Point (c): successive months without crowdfunding services. -/
  monthsInactive : Nat
  /-- Point (c): still administering contracts from the platform. -/
  administersContracts : Bool
  /-- Point (d): authorisation obtained by irregular means. -/
  irregularMeans : Bool
  /-- Point (e): conditions of authorisation no longer met. -/
  conditionsNotMet : Bool
  /-- Point (f): serious infringement of the Regulation. -/
  seriousInfringement : Bool
  /-- Second subparagraph, point (a): payment service provider with AML infringements. -/
  pspAmlInfringement : Bool
  /-- Second subparagraph, point (b): date of loss of a payment or investment services
      authorisation (of the provider or its third party), if not remedied. -/
  licenceLostOn : Option Date
  deriving DecidableEq, Repr

/-- Art. 17(1)(a): the authorisation was not used within 18 months of its grant. -/
def ProviderFacts.unused (p : ProviderFacts) (today : Date) : Bool :=
  match p.firstUsedOn with
  | none => decide (p.grantedOn.addMonths 18 < today)
  | some u => decide (p.grantedOn.addMonths 18 < u)

/-- Art. 17(1): the authority has the power to withdraw the authorisation on `today`. -/
def ProviderFacts.mayWithdraw (p : ProviderFacts) (today : Date) : Bool :=
  p.unused today || p.renounced ||
    (decide (9 ≤ p.monthsInactive) && !p.administersContracts) ||
    p.irregularMeans || p.conditionsNotMet || p.seriousInfringement || p.pspAmlInfringement ||
    (match p.licenceLostOn with
     | none => false
     | some l => decide (l.toDays + 40 < today.toDays))

/-! ## Cross-border services (Art. 18) -/

/-- Art. 18(2): the single point of contact communicates within 10 working days (day number). -/
def spocDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 10

/-- Art. 18(4): the provider may start on receipt of the communication or at the latest 15
    calendar days after submitting the information. -/
def mayStartFrom (submitted : Date) (communicationReceived : Option Date) : Date :=
  match communicationReceived with
  | none => submitted.addDays 15
  | some c => if c ≤ submitted.addDays 15 then c else submitted.addDays 15

/-- Art. 18(4): the start is never later than 15 calendar days after submission. -/
theorem mayStartFrom_le (s : Date) (c : Option Date) : mayStartFrom s c ≤ s.addDays 15 := by
  unfold mayStartFrom
  split
  · exact Nat.le_refl _
  · split
    · assumption
    · exact Nat.le_refl _

/-! ## Penalties (Arts. 39 and 50) -/

/-- Art. 39(1)(a): the articles whose infringement must be subject to administrative penalties
    (at article level; for Arts. 6, 7, 8, 9, 12, 13, 15, 16, 18, 19, 20, 21, 23 and 27 only the
    listed paragraphs). -/
def sanctionableArticles : List Nat :=
  [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27]

/-- Art. 39(2)(d) to (f): the lowest admissible national maximum fine: EUR 500 000, and twice the
    benefit where it can be determined. -/
def minimumMaximumFine (benefit : Option Nat) : Nat :=
  match benefit with
  | none => eur 500000
  | some b => max (eur 500000) (2 * b)

/-- Art. 39(2)(e): for a legal person, the alternative maximum of up to 5 % of total annual
    turnover (cents). -/
def turnoverCap (turnover : Nat) : Nat := turnover * 5 / 100

/-- Art. 39(2)(d): twice the benefit applies even above EUR 500 000. -/
theorem benefit_prevails (b : Nat) (h : eur 250000 < b) :
    minimumMaximumFine (some b) = 2 * b := by
  simp only [minimumMaximumFine, eur] at *
  omega

/-- Art. 50(1): the date from which Member States apply the Art. 47 amendment of Directive (EU)
    2019/1937: 10 November 2021, or the transposition date of that Directive if later. -/
def art47ApplicationDate (whistleblowerTransposition : Date) : Date :=
  if applicationDate < whistleblowerTransposition then whistleblowerTransposition
  else applicationDate

end EuLaw.Finance.Crowdfunding
