import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.Markets
import EuLawLean.Finance.MiFID
import EuLawLean.Finance.PRIIPs

/-!
# Pan-European Personal Pension Product Regulation (EU) 2019/1238 (partial)

Regulation (EU) 2019/1238 of the European Parliament and of the Council of 20 June 2019 on a
pan-European Personal Pension Product (PEPP), OJ L 198, 25.7.2019, p. 1,
ELI http://data.europa.eu/eli/reg/2019/1238/oj.

## Version used

Consolidated version 02019R1238-20240109 (CELLAR), which incorporates M1 Regulation (EU)
2023/2869 (European single access point: Art. 70a). CELLAR records no amending act later than
2023/2869, so the text as consolidated on 9 January 2024 is the text applicable on
11 December 2026. No judgment of the Court of Justice is linked to the act by CELLAR; none is
cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): a personal pension product is voluntary, complementary, aimed at retirement income
  with limited early withdrawal, and neither statutory nor occupational.
* Art. 5(1) and (2): a PEPP may be provided and distributed only once registered in EIOPA's
  central public register; the registration is valid in all Member States.
* Art. 6(1): only six kinds of financial undertaking may apply: (a) credit institutions,
  (b) insurance undertakings engaged in direct life insurance, (c) IORPs authorised under
  national law to provide personal pension products, with ring-fencing, (d) investment firms
  providing portfolio management, (e) UCITS investment or management companies, (f) EU AIFMs.
* Art. 6(2): application to the competent authorities with points (a) to (g).
* Art. 6(3): the competent authorities assess completeness within 15 working days of receipt.
* Art. 6(4): decision within three months of the complete application, registering only if the
  applicant is eligible and the documents comply.
* Art. 6(5): communication of the decision to EIOPA within five working days.
* Art. 7(1) and (2): EIOPA registers within five working days of the communication; the
  competent authorities inform the applicant within five working days; Art. 7(3): provision
  from the date of registration.
* Art. 8(1): four mandatory grounds for deregistration; Art. 8(2) to (4): three steps of five
  working days; Art. 8(5): no provision from the date of deregistration.
* Art. 9: the designation PEPP only for registered products.
* Art. 10: distribution of own and third-party PEPPs; insurance intermediaries and investment
  firms providing investment advice may distribute PEPPs they did not manufacture.
* Arts. 14(2) and 15: providers under points (c) and (f) of Art. 6(1) follow the notification
  procedure; transmission within 10 working days, reasons for refusal within one month, start
  after acknowledgment or 10 working days of silence, changes notified one month ahead.
* Art. 18(3): within three years of the date of application, each provider offers national
  sub-accounts for at least two Member States on request.
* Art. 19(1): every transaction is recorded in a sub-account; Art. 20(3) and (5): the saver may
  continue in the last sub-account, or switch without delay and free of charge, notwithstanding
  the five-year rule of Art. 52(3), if no new sub-account can be opened.
* Art. 21(3) and (5): transmission within 10 working days; sub-account may be opened after
  acknowledgment or 10 working days of silence; Art. 21(6): one month's notice of changes.
* Arts. 26 and 28: the PEPP KID, a separate KID for the Basic PEPP, title and explanatory
  statement, the statement on limited redeemability and the sequence of sections (a) to (h);
  Art. 26(9) and Art. 36(1)(j): past performance over at least 10 years or all years provided.
* Art. 27(1) and (2): languages of the KID, the same rule as Art. 7 of the PRIIPs Regulation.
* Art. 30(1): review of the KID at least annually.
* Art. 34(3): written explanation where a Basic PEPP is offered without a capital guarantee.
* Art. 35(4): PEPP Benefit Statement annually; Art. 36(1)(f): costs as a percentage of the
  contributions of the previous 12 months; Art. 36(1)(k): breakdown by sub-account.
* Art. 38(1): pre-retirement information two months before the dates of Art. 59(1)(a) and (b).
* Art. 42(1): up to six investment options (not five); Art. 42(2): the Basic PEPP is one of
  them; Art. 42(3): each based on a guarantee or a risk-mitigation technique; Art. 42(5):
  providers under points (c) to (f) offer guarantees only with a credit institution or insurer.
* Art. 44: change of investment option after five years from conclusion or from the last
  change, free of charge, more often if the provider allows.
* Art. 45(1): the Basic PEPP is the default option, with a capital guarantee or a technique
  consistent with recouping the capital; Art. 45(2): costs and fees at most 1 % of the
  accumulated capital per year; Art. 45(4): review every two years from the date of application.
* Art. 46(2): life-cycling, reserves and guarantees as risk-mitigation techniques.
* Art. 48(1): a depositary for providers under points (c), (e) and (f) of Art. 6(1).
* Art. 49(3): providers under points (a), (c), (d), (e) and (f) cover biometric risks only with
  an insurance undertaking.
* Art. 50(3): reply to complaints within 15 working days, final reply within 35 working days.
* Art. 52(2): no obligation to switch lifetime annuities in decumulation; Art. 52(3): switching
  after five years from conclusion or from the last switch; Art. 52(4): assets in kind only
  between individual portfolio managers, with the written consent of the receiving provider.
* Art. 53(2)(b): first payment date at least two weeks after the receiving provider gets the
  documents; Art. 53(3) and (4)(a), (b): steps of five working days.
* Art. 54(3): closure fees limited to the actual administrative costs and to 0,5 % of the
  amounts or assets transferred; Member States may set a lower percentage, and a different one
  where the provider allows more frequent switching; Art. 54(4): the receiving provider charges
  only actual costs.
* Art. 55(4) and (5): the saver bears the risk of redemption in kind; no capital protection at
  the moment of switching.
* Art. 58(1): annuities, lump sum, drawdown or combinations; Art. 58(3): national lump-sum
  limits only for sub-accounts of Member States that have them.
* Art. 59(1): change of the form of out-payments one year before the start of decumulation, at
  its start and at switching, free of charge.
* Art. 60: personal retirement planning for the Basic PEPP, recommendation unless one form only.
* Art. 63: national product intervention, conditions (a) to (d), one month's notice, or 24
  hours' notice in urgent cases for at most three months; Art. 63(4): measures apply to action
  after the notice.
* Art. 65(3) and (4): conditions for EIOPA; Art. 65(7): review at least every three months,
  expiry if not renewed; Art. 65(8): precedence of EIOPA action.
* Art. 67(3)(d) to (g): maximum fines of at least EUR 5 000 000 (legal persons), up to 10 % of
  turnover (option), EUR 700 000 (natural persons), or twice the benefit.
* Art. 69(5): publication kept for at least five years.
* Art. 70a(1) and (3): ESAP from 10 January 2028, collection bodies designated by 9 January 2028.
* Art. 72(2): delegation for four years from 14 August 2019, report nine months before the end.
* Art. 73(1): evaluation five years after the date of application.
* Art. 74: entry into force on the twentieth day after publication (14 August 2019, the date
  also named in Arts. 67(3)(d) and 72(2)); application 12 months after the publication of the
  delegated acts of Arts. 28(5), 30(2), 33(3), 36(2), 37(2), 45(3) and 46(3); RTS due by
  15 August 2020.

## Assumptions

* Art. 74: the date of application is not in the text; it is computed as 12 months after the
  publication of the delegated acts, taken as 22 March 2021 (Commission Delegated Regulation
  (EU) 2021/473 and the related acts, not read in this run), giving 22 March 2022. Every rule
  that depends on it takes it from `application`.
* Arts. 6(3), 6(5), 7, 8, 15, 21, 50(3), 53: working days are Monday to Friday minus the given
  holidays, counted from the day after the event (`Markets.addBusinessDays`); Art. 6(4) and
  15(2): months follow Regulation 1182/71.
* Art. 6(1)(c): ring-fencing of the PEPP business is treated as a condition of eligibility.
* Arts. 15(4) and 21(5): the home authority's information after 10 working days of silence is
  treated as given on the next day.
* Art. 18(3): the period of three years ends with the day of the third anniversary of the date
  of application, without the working-day extension of Reg 1182/71 (it is a continuing duty).
* Art. 42(2): an offer includes exactly one Basic PEPP.
* Arts. 44(1) and 52(3): "after five years" is read as from the fifth anniversary itself.
* Art. 45(2): the costs and fees of a year are compared with the accumulated capital given as
  input; the types of costs (Delegated Regulation 2021/473) are not modelled.
* Art. 53(2)(b): the documents are received the day they are sent; "two weeks" is 14 days.
* Art. 54(3): the "different percentage" for more frequent switching may be higher or lower
  than 0,5 %; the lower percentage, where set, applies otherwise; the actual administrative
  costs are always a ceiling.
* Art. 63(3): 24 hours' notice is modelled as at least one calendar day.
* Art. 67(3): the model gives the minimum level of the national maximum fine; the turnover
  ceiling of point (e) is a Member State option.

Not modelled: the content of the national conditions (Arts. 12, 47, 57), cross-border powers
(Art. 16), distribution rules and advice (Arts. 22 to 25, 34(1), (2), (4) to (6)), civil
liability (Art. 31), supervisory reporting (Arts. 39, 40), investment rules (Art. 41),
supervision and cooperation (Arts. 61, 62, 64, 66), penalties procedure (Arts. 68, 70), data
protection (Art. 71).
-/

namespace EuLaw.Finance.PEPP

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (Language)

/-- Amounts in euro cents (Art. 67(3)): `eur n` is EUR `n`. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Arts. 19 and 36: sum of a list of amounts. -/
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

/-- Helper for Art. 19: the sum of a concatenation. -/
theorem sumNat_append (a b : List Nat) : sumNat (a ++ b) = sumNat a + sumNat b := by
  induction a with
  | nil => simp [sumNat]
  | cons x xs ih => simp [sumNat, ih, Nat.add_assoc]

/-- Helper for Arts. 6 to 8, 15, 21 and 53: counting `a` working days, then `b` more, is
    counting `a + b`. -/
theorem addBusinessDays_add (hol : List Date) (n a b : Nat) :
    Markets.addBusinessDays hol (Markets.addBusinessDays hol n a) b =
      Markets.addBusinessDays hol n (a + b) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    show nextWorkingDay hol (Markets.addBusinessDays hol _ b + 1) =
      nextWorkingDay hol (Markets.addBusinessDays hol n (a + b) + 1)
    rw [ih]

/-! ## Dates (Arts. 18, 45, 70a, 72, 73, 74) -/

/-- Art. 74: publication in the Official Journal, OJ L 198, 25.7.2019. -/
def published : Date := ⟨2019, 7, 25⟩

/-- Art. 74 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 74: entry into force on 14 August 2019, the date named in Arts. 67(3)(d) and 72(2). -/
theorem inForce_eq : inForce = ⟨2019, 8, 14⟩ := by decide

/-- Arts. 28(5), 30(2), 33(3), 36(2), 37(2), 45(3), 46(3): EIOPA submits the draft RTS by
    15 August 2020. -/
def rtsSubmission : Date := ⟨2020, 8, 15⟩

/-- Art. 74 second paragraph: the Regulation applies 12 months after the publication of the
    delegated acts referred to in Arts. 28(5), 30(2), 33(3), 36(2), 37(2), 45(3) and 46(3). -/
def applicationAfter (delegatedPublished : Date) : Date := delegatedPublished.addMonths 12

/-- Art. 74: publication of the delegated acts, 22 March 2021 (Assumptions: not read in this
    run). -/
def delegatedActsPublished : Date := ⟨2021, 3, 22⟩

/-- Art. 74: the date of application. -/
def application : Date := applicationAfter delegatedActsPublished

/-- Art. 74: the Regulation applies from 22 March 2022. -/
theorem application_eq : application = ⟨2022, 3, 22⟩ := by decide

/-- Art. 18(3): last day of the three years from the date of application. -/
def subAccountDeadline : Date := application.addMonths 36

/-- Art. 18(3): the two-sub-account duty bites after 22 March 2025. -/
theorem subAccountDeadline_eq : subAccountDeadline = ⟨2025, 3, 22⟩ := by decide

/-- Art. 45(4): the `k`-th review of the 1 % cap, every two years from the date of application. -/
def costCapReview (k : Nat) : Date := application.addMonths (24 * k)

/-- Art. 45(4): the first review of the cap falls on 22 March 2024. -/
theorem costCapReview_one : costCapReview 1 = ⟨2024, 3, 22⟩ := by decide

/-- Art. 73(1): the `k`-th evaluation, every five years from the date of application. -/
def evaluation (k : Nat) : Date := application.addMonths (60 * k)

/-- Art. 73(1): the first evaluation is due on 22 March 2027. -/
theorem evaluation_one : evaluation 1 = ⟨2027, 3, 22⟩ := by decide

/-- Art. 72(2): end of the first four-year period of the delegation from 14 August 2019. -/
def delegationEnd : Date := inForce.addMonths 48

/-- Art. 72(2): report on the delegation not later than nine months before the end. -/
def delegationReportBy : Date := ⟨2022, 11, 14⟩

/-- Art. 72(2): the report date is nine months before 14 August 2023. -/
theorem delegation_dates :
    delegationEnd = ⟨2023, 8, 14⟩ ∧ delegationReportBy.addMonths 9 = delegationEnd := by
  simp only [delegationEnd, inForce_eq]
  decide

/-- Art. 70a(1): information is submitted to ESAP from 10 January 2028. -/
def esapFrom : Date := ⟨2028, 1, 10⟩

/-- Art. 70a(3): Member States designate a collection body by 9 January 2028. -/
def collectionBodyDesignation : Date := ⟨2028, 1, 9⟩

/-- Art. 70a(1): the same ESAP date as the PRIIPs Regulation. -/
theorem esapFrom_eq_priips : esapFrom = PRIIPs.esapFrom := rfl

/-- Art. 74, Art. 18(3), Art. 70a: the dates are in order. -/
theorem dates_in_order :
    published < inForce ∧ inForce < rtsSubmission ∧ rtsSubmission < delegatedActsPublished ∧
      delegatedActsPublished < application ∧ application < subAccountDeadline ∧
      subAccountDeadline < collectionBodyDesignation ∧ collectionBodyDesignation < esapFrom := by
  rw [inForce_eq, application_eq, subAccountDeadline_eq]
  decide

/-! ## Definitions and designation (Arts. 2, 5 and 9) -/

/-- Art. 2(1): features of a pension product. -/
structure ProductFeatures where
  /-- Art. 2(1)(a): contract between an individual saver and an entity, voluntary. -/
  voluntaryContract : Bool
  /-- Art. 2(1)(a): complementary to statutory or occupational pensions. -/
  complementary : Bool
  /-- Art. 2(1)(b): long-term accumulation with the explicit objective of retirement income. -/
  retirementObjective : Bool
  /-- Art. 2(1)(b): limited possibilities for early withdrawal. -/
  limitedEarlyWithdrawal : Bool
  /-- Art. 2(1)(c): a statutory or occupational pension product. -/
  statutoryOrOccupational : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): a personal pension product. -/
def ProductFeatures.isPersonalPension (p : ProductFeatures) : Bool :=
  p.voluntaryContract && p.complementary && p.retirementObjective && p.limitedEarlyWithdrawal &&
    !p.statutoryOrOccupational

/-- Arts. 2(2), 5(1) and 9: the designation "PEPP" may be used, and the product provided, only
    for a personal pension product registered under this Regulation. -/
def mayUseDesignation (p : ProductFeatures) (registered : Bool) : Bool :=
  p.isPersonalPension && registered

/-- Art. 9: an unregistered product never bears the designation. -/
theorem unregistered_no_designation (p : ProductFeatures) : mayUseDesignation p false = false := by
  simp [mayUseDesignation]

/-- Art. 2(1)(c): an occupational product is never a PEPP. -/
theorem occupational_not_pepp (p : ProductFeatures) (h : p.statutoryOrOccupational = true)
    (r : Bool) : mayUseDesignation p r = false := by
  simp [mayUseDesignation, ProductFeatures.isPersonalPension, h]

/-! ## Eligible providers and distributors (Arts. 6(1), 10, 14, 42(5), 48, 49) -/

/-- Arts. 6(1) and 10(2): kinds of undertaking. -/
inductive Kind where
  /-- Art. 6(1)(a): credit institution, Directive 2013/36/EU. -/
  | creditInstitution
  /-- Art. 6(1)(b): insurance undertaking, Directive 2009/138/EC. -/
  | insuranceUndertaking
  /-- Art. 6(1)(c): IORP, Directive (EU) 2016/2341. -/
  | iorp
  /-- Art. 6(1)(d): investment firm, Directive 2014/65/EU. -/
  | investmentFirm
  /-- Art. 6(1)(e): UCITS investment company or management company, Directive 2009/65/EC. -/
  | ucits
  /-- Art. 6(1)(f): EU AIFM, Directive 2011/61/EU. -/
  | euAifm
  /-- Art. 10(2): insurance intermediary registered under Directive (EU) 2016/97. -/
  | insuranceIntermediary
  /-- Any other undertaking. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(1): the points (a) to (f). -/
inductive Point where
  | a | b | c | d | e | f
  deriving DecidableEq, Repr

/-- Art. 6(1): the point under which a kind of undertaking falls, if any. -/
def Kind.point : Kind → Option Point
  | .creditInstitution => some .a
  | .insuranceUndertaking => some .b
  | .iorp => some .c
  | .investmentFirm => some .d
  | .ucits => some .e
  | .euAifm => some .f
  | .insuranceIntermediary => none
  | .other => none

/-- Art. 6(1): an undertaking that may apply for registration or distribute PEPPs. -/
structure Undertaking where
  /-- Its kind. -/
  kind : Kind
  /-- Authorised or registered under the Union act of its kind (Art. 6(1), Art. 10(2)). -/
  authorised : Bool
  /-- Art. 6(1)(b): engaged in direct life insurance (Annex II to Directive 2009/138/EC). -/
  directLife : Bool
  /-- Art. 6(1)(c): authorised and supervised under national law for personal pensions. -/
  personalPensionsAllowed : Bool
  /-- Art. 6(1)(c): PEPP assets and liabilities ring-fenced. -/
  ringFenced : Bool
  /-- Investment services of Annex I, Section A, MiFID II that it is authorised to provide. -/
  services : List MiFID.InvestmentService
  deriving DecidableEq, Repr

/-- Art. 6(1): the condition proper to each kind. -/
def Undertaking.kindCondition (u : Undertaking) : Bool :=
  match u.kind with
  | .creditInstitution => true
  | .insuranceUndertaking => u.directLife
  | .iorp => u.personalPensionsAllowed && u.ringFenced
  | .investmentFirm => u.services.contains .portfolioManagement
  | .ucits => true
  | .euAifm => true
  | .insuranceIntermediary => false
  | .other => false

/-- Art. 6(1): the undertaking may apply for registration of a PEPP (and is then a PEPP provider
    under Art. 2(15)). -/
def Undertaking.eligible (u : Undertaking) : Bool := u.authorised && u.kindCondition

/-- Art. 6(1): an eligible undertaking falls under one of the points (a) to (f). -/
theorem eligible_has_point (u : Undertaking) (h : u.eligible = true) : u.kind.point.isSome := by
  unfold Undertaking.eligible Undertaking.kindCondition at h
  cases hk : u.kind <;> simp_all [Kind.point]

/-- Art. 6(1): an insurance intermediary is never a PEPP provider. -/
theorem intermediary_not_eligible (u : Undertaking) (h : u.kind = .insuranceIntermediary) :
    u.eligible = false := by
  simp [Undertaking.eligible, Undertaking.kindCondition, h]

/-- Art. 10(1): an eligible undertaking may distribute the PEPPs it manufactured. -/
def mayDistributeOwn (u : Undertaking) : Bool := u.eligible

/-- Art. 10(1) and (2): distribution of PEPPs not manufactured by the distributor; `sectoralAllows`
    is the sectoral permission to distribute third-party products (Art. 10(1) second sentence). -/
def mayDistributeThirdParty (u : Undertaking) (sectoralAllows : Bool) : Bool :=
  (u.eligible && sectoralAllows) ||
    (u.authorised && u.kind == .insuranceIntermediary) ||
    (u.authorised && u.kind == .investmentFirm && u.services.contains .investmentAdvice)

/-- Arts. 6(1)(d) and 10(2): an investment firm giving advice only cannot manufacture, but can
    distribute, a PEPP (counterexample to "distributor implies provider"). -/
theorem adviser_distributes_only :
    let u : Undertaking := ⟨.investmentFirm, true, false, false, false, [.investmentAdvice]⟩
    u.eligible = false ∧ mayDistributeThirdParty u false = true := by
  decide

/-- Art. 14(2): providers under points (c) and (f) of Art. 6(1) follow the procedure of Art. 15. -/
def usesArt15Procedure : Point → Bool
  | .c | .f => true
  | _ => false

/-- Art. 42(5): providers under points (c) to (f) offer a guarantee only by cooperating with a
    credit institution or an insurance undertaking. -/
def needsGuarantor : Point → Bool
  | .a | .b => false
  | _ => true

/-- Art. 48(1): providers under points (c), (e) and (f) appoint a depositary. -/
def needsDepositary : Point → Bool
  | .c | .e | .f => true
  | _ => false

/-- Art. 49(3): providers under points (a), (c), (d), (e) and (f) cover biometric risks only by
    cooperating with an insurance undertaking. -/
def needsInsurerForBiometric : Point → Bool
  | .b => false
  | _ => true

/-- Arts. 42(5) and 49(3): only an insurance undertaking can give both a guarantee and biometric
    cover on its own. -/
theorem only_insurer_self_sufficient (p : Point) :
    (needsGuarantor p = false ∧ needsInsurerForBiometric p = false) ↔ p = .b := by
  cases p <;> decide

/-! ## Registration (Arts. 6(2) to (6), 7 and 8) -/

/-- Art. 6(2): the contents of the application. -/
structure RegistrationFile where
  /-- Art. 6(2)(a): standard contract terms (Art. 4). -/
  contractTerms : Bool
  /-- Art. 6(2)(b): identity of the applicant. -/
  identity : Bool
  /-- Art. 6(2)(c): portfolio, risk management and administration arrangements. -/
  arrangements : Bool
  /-- Art. 6(2)(d): Member States of marketing, where applicable (`true` if not applicable). -/
  marketingStates : Bool
  /-- Art. 6(2)(e): identity of the depositary, where applicable (`true` if not applicable). -/
  depositary : Bool
  /-- Art. 6(2)(f): PEPP key information (Art. 26). -/
  kid : Bool
  /-- Art. 6(2)(g): Member States for which a sub-account can be opened immediately. -/
  subAccountStates : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2) and (3): the application is complete. -/
def RegistrationFile.complete (r : RegistrationFile) : Bool :=
  r.contractTerms && r.identity && r.arrangements && r.marketingStates && r.depositary && r.kid &&
    r.subAccountStates

/-- Art. 6(4): the competent authorities register the PEPP only if the applicant is eligible and
    the documents comply with this Regulation. -/
def registrationGranted (u : Undertaking) (r : RegistrationFile) (compliant : Bool) : Bool :=
  u.eligible && r.complete && compliant

/-- Art. 6(4): an ineligible applicant is never registered. -/
theorem ineligible_refused (u : Undertaking) (h : u.eligible = false) (r : RegistrationFile)
    (c : Bool) : registrationGranted u r c = false := by
  simp [registrationGranted, h]

/-- Art. 6(1) and (4): non-vacuity witness, a complete and compliant application by a direct life
    insurer is granted. -/
theorem registration_possible :
    ∃ u r, registrationGranted u r true = true :=
  ⟨⟨.insuranceUndertaking, true, true, false, false, []⟩,
    ⟨true, true, true, true, true, true, true⟩, by decide⟩

/-- Art. 6(3): last day for the completeness assessment, 15 working days after receipt. -/
def completenessDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 15

/-- Art. 6(4): last day for the decision, three months after the complete application. -/
def decisionDeadline (hol : List Date) (complete : Date) : Nat :=
  periodEnd hol complete (.months 3)

/-- Art. 6(5): last day for communicating the decision to EIOPA, five working days after it. -/
def communicationDeadline (hol : List Date) (decision : Date) : Nat :=
  Markets.addBusinessDays hol decision.toDays 5

/-- Art. 7(1): last day for EIOPA to register the PEPP, five working days after the
    communication. -/
def eiopaRegistrationDeadline (hol : List Date) (communication : Date) : Nat :=
  Markets.addBusinessDays hol communication.toDays 5

/-- Art. 7(2): last day for informing the applicant, five working days after EIOPA's
    notification. -/
def applicantInformedDeadline (hol : List Date) (notification : Date) : Nat :=
  Markets.addBusinessDays hol notification.toDays 5

/-- Arts. 6(5) and 7(1): if both steps take their full time, the PEPP is in the register
    10 working days after the decision. -/
theorem registration_ten_working_days (hol : List Date) (decision : Date) :
    eiopaRegistrationDeadline hol (Date.ofDays (communicationDeadline hol decision)) =
      Markets.addBusinessDays hol decision.toDays 10 := by
  unfold eiopaRegistrationDeadline communicationDeadline
  rw [(Date.ofDays_spec _).2]
  exact addBusinessDays_add hol _ 5 5

/-- Art. 6(4): the decision deadline falls on a working day. -/
theorem decisionDeadline_isWorking (hol : List Date) (c : Date) :
    isWorkingDay hol (decisionDeadline hol c) = true :=
  periodEnd_isWorking hol c _

/-- Art. 6(3): the completeness assessment ends on a working day, at least 15 days later. -/
theorem completenessDeadline_props (hol : List Date) (r : Date) :
    isWorkingDay hol (completenessDeadline hol r) = true ∧
      r.toDays + 15 ≤ completenessDeadline hol r :=
  ⟨Markets.addBusinessDays_isWorking hol _ 14, Markets.le_addBusinessDays hol _ 15⟩

/-- Art. 8(1): the grounds for deregistration. -/
structure DeregistrationGrounds where
  /-- Art. 8(1)(a): the provider expressly renounces the registration. -/
  renounced : Bool
  /-- Art. 8(1)(b): registration obtained by false statements or other irregular means. -/
  irregular : Bool
  /-- Art. 8(1)(c): serious or systematic infringement of this Regulation. -/
  seriousInfringement : Bool
  /-- Art. 8(1)(d): the conditions of registration are no longer met. -/
  conditionsLapsed : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the competent authorities shall deregister on any ground. -/
def DeregistrationGrounds.mustDeregister (g : DeregistrationGrounds) : Bool :=
  g.renounced || g.irregular || g.seriousInfringement || g.conditionsLapsed

/-- Art. 8(6): EIOPA asks the competent authorities to verify grounds (b) and (c). -/
def DeregistrationGrounds.eiopaMayRequestVerification (g : DeregistrationGrounds) : Bool :=
  g.irregular || g.seriousInfringement

/-- Art. 8(2) to (4): last day for notifying the provider of the deregistration if every step
    of five working days runs in full: 15 working days after the decision. -/
def deregistrationNoticeDeadline (hol : List Date) (decision : Date) : Nat :=
  Markets.addBusinessDays hol decision.toDays 15

/-- Arts. 5(1), 7(3) and 8(5): the PEPP may be provided on day `d`. -/
def mayProvide (registered deregistered : Option Date) (d : Date) : Bool :=
  match registered with
  | none => false
  | some r =>
    decide (r ≤ d) &&
      match deregistered with
      | none => true
      | some x => decide (d < x)

/-- Art. 5(1): no provision without registration. -/
theorem no_provision_unregistered (x : Option Date) (d : Date) : mayProvide none x d = false := rfl

/-- Art. 8(5): no provision from the date of deregistration. -/
theorem no_provision_after_deregistration (r x d : Date) (h : x ≤ d) :
    mayProvide (some r) (some x) d = false := by
  have : ¬ d < x := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  simp [mayProvide, this]

/-! ## Cross-border provision and sub-accounts (Arts. 15 and 21) -/

/-- Arts. 15(2) and 21(3): last day for transmission to the host authorities, 10 working days
    after receipt of the (complete) information. -/
def transmissionDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 10

/-- Art. 15(2) second subparagraph: last day for giving reasons for a refusal, one month after
    receipt of all the information. -/
def refusalReasonsDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Arts. 15(4) and 21(5): last day of the 10 working days for the host acknowledgment. -/
def acknowledgmentWindowEnd (hol : List Date) (transmission : Date) : Nat :=
  Markets.addBusinessDays hol transmission.toDays 10

/-- Arts. 15(3), (4) and 21(5): the provider may start providing PEPPs, or open the sub-account,
    on day `d`, after an acknowledgment or after 10 working days without one. -/
def mayStart (hol : List Date) (transmission : Date) (ack : Option Date) (d : Date) : Bool :=
  (match ack with
    | some a => decide (a ≤ d)
    | none => false) ||
    decide (acknowledgmentWindowEnd hol transmission < d.toDays)

/-- Arts. 15(4) and 21(5): silence of the host authority does not block the provider. -/
theorem silence_suffices (hol : List Date) (t d : Date)
    (h : acknowledgmentWindowEnd hol t < d.toDays) : mayStart hol t none d = true := by
  simp [mayStart, h]

/-- Arts. 15(5) and 21(6): a change is notified at least one month before it is implemented. -/
def changeNoticeTimely (notice implementation : Date) : Bool :=
  decide (notice.addMonths 1 ≤ implementation)

/-! ## Portability (Arts. 17 to 20) -/

/-- Art. 19(1): a national sub-account, for the Member State numbered `memberState`. -/
structure SubAccount where
  /-- The Member State whose national conditions (Arts. 47 and 57) it meets. -/
  memberState : Nat
  /-- The amount recorded in it, in cents. -/
  balance : Nat
  deriving DecidableEq, Repr

/-- Art. 2(5): a PEPP account, made of sub-accounts (Art. 2(23)). -/
structure Account where
  /-- The sub-accounts, the last one being the last opened (Art. 20(3)). -/
  subAccounts : List SubAccount
  deriving DecidableEq, Repr

/-- Art. 36(1)(i): total amount in the PEPP account. -/
def Account.total (a : Account) : Nat := sumNat (a.subAccounts.map SubAccount.balance)

/-- Arts. 19(1) and 20(6): opening a sub-account for a new Member State of residence; an
    existing one is not duplicated. -/
def Account.openSubAccount (a : Account) (ms : Nat) : Account :=
  if a.subAccounts.any (·.memberState == ms) then a else ⟨a.subAccounts ++ [⟨ms, 0⟩]⟩

/-- Arts. 17(2) and 19(1): opening a new sub-account leaves the accumulated amount intact. -/
theorem openSubAccount_total (a : Account) (ms : Nat) :
    (a.openSubAccount ms).total = a.total := by
  unfold Account.openSubAccount
  split
  · rfl
  · simp [Account.total, List.map_append, sumNat_append, sumNat]

/-- Art. 36(1)(k): the Benefit Statement is broken down by sub-account. -/
def breakdownRequired (a : Account) : Bool := decide (1 < a.subAccounts.length)

/-- Art. 18(3): the minimum number of Member States for which sub-accounts are offered. -/
def minSubAccountStates : Nat := 2

/-- Art. 18(3): the provider's offer of sub-accounts `offered` (Member States) complies on day
    `d`. -/
def meetsArt18_3 (offered : List Nat) (d : Date) : Bool :=
  decide (d ≤ subAccountDeadline) || decide (minSubAccountStates ≤ offered.eraseDups.length)

/-- Art. 18(3): a single-country provider complies on 22 March 2025 but not the next day. -/
theorem single_country_provider :
    meetsArt18_3 [7] ⟨2025, 3, 22⟩ = true ∧ meetsArt18_3 [7, 7] ⟨2025, 3, 23⟩ = false := by
  decide

/-- Art. 20(5): the saver's options where no new sub-account can be opened. -/
inductive NoSubAccountChoice where
  /-- Art. 20(5)(a): switch provider without delay and free of charge. -/
  | switchFree
  /-- Art. 20(5)(b) and 20(3): continue contributing to the last sub-account opened. -/
  | continueLast
  deriving DecidableEq, Repr

/-- Art. 20(3): the saver may always keep contributing to the last sub-account opened. -/
def contributionTarget (a : Account) : Option Nat := (a.subAccounts.getLast?).map (·.memberState)

/-! ## The PEPP KID (Arts. 26 to 30 and 33) -/

/-- Art. 28(1): the title. -/
def kidTitle : String := "PEPP Key Information Document"

/-- Art. 28(3)(b): the statement on limited redeemability. -/
def limitedRedeemabilityStatement : String :=
  "The retirement product described in this document is a long-term product with limited " ++
    "redeemability which cannot be terminated at any time."

/-- Art. 28(1) to (3): the elements of the KID, in order. -/
inductive KidElement where
  /-- Art. 28(1): the title. -/
  | title
  /-- Art. 28(2): the explanatory statement. -/
  | explanatoryStatement
  /-- Art. 28(3)(a): name, Basic PEPP or not, provider, authorities, registration number. -/
  | identification
  /-- Art. 28(3)(b): limited redeemability statement. -/
  | limitedRedeemability
  /-- Art. 28(3)(c): "What is this product?". -/
  | whatIsThisProduct
  /-- Art. 28(3)(d): "What are the risks and what could I get in return?". -/
  | risksAndReturn
  /-- Art. 28(3)(e): "What happens if [the provider] is unable to pay out?". -/
  | unableToPayOut
  /-- Art. 28(3)(f): "What are the costs?". -/
  | costs
  /-- Art. 28(3)(g): specific requirements for the sub-account. -/
  | subAccountRequirements
  /-- Art. 28(3)(h): "How can I complain?". -/
  | complaints
  deriving DecidableEq, Repr

/-- Art. 28(1) second subparagraph: the required sequence. -/
def requiredSequence : List KidElement :=
  [.title, .explanatoryStatement, .identification, .limitedRedeemability, .whatIsThisProduct,
   .risksAndReturn, .unableToPayOut, .costs, .subAccountRequirements, .complaints]

/-- A PEPP KID (Arts. 26 and 28). -/
structure Kid where
  /-- Its elements, in the order presented. -/
  elements : List KidElement
  /-- Art. 26(3): a stand-alone document, separate from marketing materials. -/
  standAlone : Bool
  /-- Art. 26(3): it contains cross-references to marketing materials. -/
  marketingCrossRefs : Bool
  /-- Art. 26(3) second subparagraph: drawn up for the Basic PEPP. -/
  forBasic : Bool
  /-- Art. 26(1): published on the provider's website. -/
  published : Bool
  deriving DecidableEq, Repr

/-- Arts. 26(1), (3) and 28(1): the form of a KID complies. -/
def Kid.compliant (k : Kid) : Bool :=
  k.elements == requiredSequence && k.standAlone && !k.marketingCrossRefs && k.published

/-- Art. 28(1): a KID missing the limited-redeemability statement fails. -/
theorem missing_statement_fails (s m b p : Bool) :
    (Kid.mk (requiredSequence.erase .limitedRedeemability) s m b p).compliant = false := by
  cases s <;> cases m <;> cases b <;> cases p <;> decide

/-- Art. 27(1) and (2): languages of the KID, the rule of Art. 7 of the PRIIPs Regulation
    (`kid`, official languages where distributed, accepted languages, marketing languages). -/
def kidLanguageOk (kid official accepted marketing : List Language) : Bool :=
  PRIIPs.languageOk kid official accepted marketing

/-- Arts. 26(9) and 36(1)(j): years of past performance shown: 10, or all the years if the PEPP
    has been provided for less. -/
def pastPerformanceYears (yearsProvided : Nat) : Nat := min 10 yearsProvided

/-- Arts. 26(9) and 36(1)(j): never more than ten years are required. -/
theorem pastPerformanceYears_le (y : Nat) : pastPerformanceYears y ≤ 10 := Nat.min_le_left _ _

/-- Art. 30(1): the next review of the KID is timely, at least annually. -/
def kidReviewTimely (last next : Date) : Bool := decide (next ≤ last.addMonths 12)

/-- Art. 33(1): the KIDs are provided before the saver is bound (a necessary condition of "in
    good time"). -/
def kidProvidedBefore (provided bound : Date) : Bool := decide (provided < bound)

/-! ## Investment options and the Basic PEPP (Arts. 34(3), 42 to 46) -/

/-- Arts. 42(3) and 46(2): the protection of an investment option. -/
inductive Protection where
  /-- Art. 45(1): a guarantee on the capital. -/
  | capitalGuarantee
  /-- Art. 46(2)(a): life-cycling. -/
  | lifeCycling
  /-- Art. 46(2)(b): reserves from contributions or returns. -/
  | reserves
  /-- Art. 46(2)(c): guarantees against investment losses. -/
  | otherGuarantee
  /-- No guarantee or risk-mitigation technique. -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 42 and 45: an investment option. -/
structure InvestmentOption where
  /-- Art. 45(1): the Basic PEPP. -/
  basic : Bool
  /-- Art. 42(3): its guarantee or risk-mitigation technique. -/
  protection : Protection
  deriving DecidableEq, Repr

/-- Art. 42(1): at most six investment options. -/
def maxOptions : Nat := 6

/-- Arts. 42(1) to (3) and 45(1): the range of investment options complies: at most six, one
    Basic PEPP, each with a guarantee or a risk-mitigation technique. -/
def optionsOk (os : List InvestmentOption) : Bool :=
  decide (os.length ≤ maxOptions) && (os.filter (·.basic)).length == 1 &&
    os.all (·.protection != .none)

/-- Art. 42(1): seven options are too many, whatever they are. -/
theorem seven_options_fail (os : List InvestmentOption) (h : os.length = 7) :
    optionsOk os = false := by
  simp [optionsOk, h, maxOptions]

/-- Art. 42(2): a range without a Basic PEPP fails. -/
theorem no_basic_fails (os : List InvestmentOption) (h : os.all (·.basic == false) = true) :
    optionsOk os = false := by
  have : os.filter (·.basic) = [] := by
    rw [List.filter_eq_nil_iff]
    intro x hx
    have := List.all_eq_true.mp h x hx
    simpa using this
  simp [optionsOk, this]

/-- Art. 45(2): the cap on costs and fees of the Basic PEPP, 1 %, in basis points. -/
def basicCapBp : Nat := 100

/-- Art. 45(2): the annual costs and fees `costs` of a Basic PEPP comply, for the accumulated
    capital `capital` (both in cents). -/
def basicCostsOk (capital costs : Nat) : Bool := decide (costs * 10000 ≤ capital * basicCapBp)

/-- Art. 45(2): maximum annual costs and fees of the Basic PEPP, in cents (rounded down). -/
def maxBasicCosts (capital : Nat) : Nat := capital * basicCapBp / 10000

/-- Art. 45(2): the costs comply exactly when they do not exceed the maximum. -/
theorem basicCostsOk_iff (capital costs : Nat) :
    basicCostsOk capital costs = true ↔ costs ≤ maxBasicCosts capital := by
  simp only [basicCostsOk, maxBasicCosts, decide_eq_true_eq]
  exact (Nat.le_div_iff_mul_le (by decide)).symm

/-- Art. 45(2): the cap grows with the accumulated capital. -/
theorem maxBasicCosts_mono {a b : Nat} (h : a ≤ b) : maxBasicCosts a ≤ maxBasicCosts b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 45(2): the cap applies only to the Basic PEPP, not to alternative options. -/
def costCapApplies (o : InvestmentOption) : Bool := o.basic

/-- Art. 34(3): a written explanation is due when a Basic PEPP is offered without a capital
    guarantee. -/
def writtenExplanationRequired (o : InvestmentOption) : Bool :=
  o.basic && o.protection != .capitalGuarantee

/-- Helper for Arts. 44(1) and 52(3): five years have passed since `start` (the conclusion of
    the contract) or since the last change `last`. -/
def fiveYearsElapsed (start : Date) (last : Option Date) (d : Date) : Bool :=
  decide ((last.getD start).addMonths 60 ≤ d)

/-- Art. 44(1): the saver may choose a different investment option on day `d`. -/
def mayChangeOption (conclusion : Date) (lastChange : Option Date) (d : Date)
    (providerAllowsMore : Bool) : Bool :=
  providerAllowsMore || fiveYearsElapsed conclusion lastChange d

/-- Art. 44(2): the change of investment option is free of charge. -/
def optionChangeFee : Nat := 0

/-! ## Information during the contract (Arts. 35 to 38) -/

/-- Art. 35(4): a Benefit Statement `next` follows `prev` within a year. -/
def benefitStatementTimely (prev next : Date) : Bool := decide (next ≤ prev.addMonths 12)

/-- Art. 36(1)(f): costs of the previous 12 months as a percentage of the contributions of the
    same period, in basis points (0 if there were no contributions). -/
def costsBpOfContributions (costs contributions : Nat) : Nat :=
  if contributions = 0 then 0 else costs * 10000 / contributions

/-- Art. 38(1): the information on the upcoming decumulation phase is sent at least two months
    before the date `target` of Art. 59(1)(a) or (b). -/
def preRetirementInfoTimely (sent target : Date) : Bool := decide (sent.addMonths 2 ≤ target)

/-! ## Complaints (Art. 50) -/

/-- Art. 50(3): last day for the reply to a complaint, 15 working days after receipt. -/
def complaintReplyDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 15

/-- Art. 50(3): in exceptional situations, the final reply after a holding reply, at most
    35 working days after receipt. -/
def complaintFinalDeadline (hol : List Date) (receipt : Date) : Nat :=
  Markets.addBusinessDays hol receipt.toDays 35

/-- Art. 50(3): the outer limit is never earlier than the ordinary one. -/
theorem complaint_deadlines_ordered (hol : List Date) (r : Date) :
    complaintReplyDeadline hol r ≤ complaintFinalDeadline hol r :=
  Markets.addBusinessDays_mono hol _ (by decide)

/-! ## Switching (Arts. 20(5), 52 to 55) -/

/-- Art. 52(2): the provider must offer switching, except for lifetime annuities being paid in
    the decumulation phase. -/
def switchingObligatory (decumulation lifetimeAnnuity : Bool) : Bool :=
  !(decumulation && lifetimeAnnuity)

/-- Arts. 52(3) and 20(5)(a): the saver may switch provider on day `d`. -/
def maySwitch (conclusion : Date) (lastSwitch : Option Date) (d : Date)
    (providerAllowsMore noSubAccount : Bool) : Bool :=
  noSubAccount || providerAllowsMore || fiveYearsElapsed conclusion lastSwitch d

/-- Art. 52(3): once allowed, switching stays allowed later. -/
theorem maySwitch_mono (c : Date) (l : Option Date) {d d' : Date} (a n : Bool) (h : d ≤ d')
    (hs : maySwitch c l d a n = true) : maySwitch c l d' a n = true := by
  unfold maySwitch fiveYearsElapsed at *
  simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  rcases hs with (h1 | h1) | h1
  · exact Or.inl (Or.inl h1)
  · exact Or.inl (Or.inr h1)
  · exact Or.inr (Nat.le_trans h1 h)

/-- Art. 20(5)(a): without a sub-account for the new residence, switching is allowed at once. -/
theorem noSubAccount_switch (c d : Date) (l : Option Date) (a : Bool) :
    maySwitch c l d a true = true := by
  simp [maySwitch]

/-- Art. 52(4): assets in kind may be transferred only between providers engaged in individual
    portfolio management, with the written consent of the receiving provider. -/
def inKindAllowed (bothPortfolioManagers receivingConsent : Bool) : Bool :=
  bothPortfolioManagers && receivingConsent

/-- Art. 53(3): last day for the receiving provider to ask the transferring provider to act,
    five working days after the saver's request. -/
def receivingRequestDeadline (hol : List Date) (request : Date) : Nat :=
  Markets.addBusinessDays hol request.toDays 5

/-- Art. 53(4)(a) and (b): last day for the transferring provider to send the Benefit Statement
    and the list of assets, five working days after the receiving provider's request. -/
def transferringDocsDeadline (hol : List Date) (request : Date) : Nat :=
  Markets.addBusinessDays hol request.toDays 5

/-- Art. 53(2)(b): the first payment date is at least two weeks after the receiving provider gets
    the documents. -/
def paymentDateOk (docsReceived paymentDate : Date) : Bool :=
  decide (docsReceived.toDays + 14 ≤ paymentDate.toDays)

/-- Arts. 53(2)(b), (3) and (4): latest of the earliest admissible payment dates, if each step
    of five working days runs in full and the documents arrive the day they are sent. -/
def latestEarliestPaymentDay (hol : List Date) (request : Date) : Nat :=
  Markets.addBusinessDays hol request.toDays 10 + 14

/-- Art. 53(3) and (4): the two five-working-day steps add up to ten working days. -/
theorem switch_steps_add (hol : List Date) (request : Date) :
    transferringDocsDeadline hol (Date.ofDays (receivingRequestDeadline hol request)) + 14 =
      latestEarliestPaymentDay hol request := by
  unfold transferringDocsDeadline receivingRequestDeadline latestEarliestPaymentDay
  rw [(Date.ofDays_spec _).2, addBusinessDays_add]

/-- Art. 54(3): the cap on closure fees, 0,5 %, in basis points. -/
def closureCapBp : Nat := 50

/-- Art. 54(3) second subparagraph: the Member State's choices. -/
structure SwitchFeeRules where
  /-- A lower percentage, in basis points. -/
  lowerBp : Option Nat
  /-- A different percentage where the provider allows more frequent switching. -/
  frequentBp : Option Nat
  deriving DecidableEq, Repr

/-- Art. 54(3): the percentage cap applicable; `frequent` is a switch allowed by the provider
    before the five years of Art. 52(3). -/
def SwitchFeeRules.capBp (r : SwitchFeeRules) (frequent : Bool) : Nat :=
  let ordinary := min closureCapBp (r.lowerBp.getD closureCapBp)
  if frequent then r.frequentBp.getD ordinary else ordinary

/-- Arts. 54(3) and 20(5)(a): maximum fees for closing the account, for the actual
    administrative costs `actualCosts` and the amount transferred `amount` (cents); zero when
    the switch is free of charge under Art. 20(5)(a). -/
def maxClosureFee (r : SwitchFeeRules) (frequent freeOfCharge : Bool)
    (actualCosts amount : Nat) : Nat :=
  if freeOfCharge then 0 else min actualCosts (amount * r.capBp frequent / 10000)

/-- Art. 54(3): never more than the actual administrative costs. -/
theorem maxClosureFee_le_costs (r : SwitchFeeRules) (f c : Bool) (ac amt : Nat) :
    maxClosureFee r f c ac amt ≤ ac := by
  unfold maxClosureFee
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- Art. 54(3): for an ordinary switch, never more than 0,5 % of the amount transferred. -/
theorem maxClosureFee_le_half_percent (r : SwitchFeeRules) (c : Bool) (ac amt : Nat) :
    maxClosureFee r false c ac amt ≤ amt * closureCapBp / 10000 := by
  unfold maxClosureFee SwitchFeeRules.capBp
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.min_le_right _ _)
      (Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_left _ _)))

/-- Art. 54(3) second subparagraph: for a more frequent switch, a Member State's different
    percentage may exceed 0,5 % (counterexample to a universal 0,5 % cap). -/
theorem frequent_may_exceed :
    maxClosureFee ⟨none, some 100⟩ true false (eur 1000) (eur 100000) = eur 1000 := by decide

/-- Art. 20(5)(a): a switch for lack of a sub-account costs nothing. -/
theorem free_switch (r : SwitchFeeRules) (f : Bool) (ac amt : Nat) :
    maxClosureFee r f true ac amt = 0 := rfl

/-- Art. 55(5): the transferring provider need not ensure capital protection at switching;
    Art. 55(4): the saver bears the risk of redemption in kind. -/
def protectionAtSwitching : Bool := false

/-! ## Decumulation (Arts. 58 to 60) -/

/-- Art. 58(1): forms of out-payments. -/
inductive OutPaymentForm where
  /-- Art. 58(1)(a). -/
  | annuity
  /-- Art. 58(1)(b). -/
  | lumpSum
  /-- Art. 58(1)(c). -/
  | drawdown
  /-- Art. 58(1)(d). -/
  | combination
  deriving DecidableEq, Repr

/-- Art. 58(1): the provider offers at least one form of out-payments. -/
def formsOk (forms : List OutPaymentForm) : Bool := !forms.isEmpty

/-- Art. 58(3): national quantitative limits on lump sums apply only to sub-accounts linked to
    Member States whose law provides for them. -/
def lumpSumLimitApplies (s : SubAccount) (statesWithLimits : List Nat) : Bool :=
  statesWithLimits.contains s.memberState

/-- Art. 59(1): moments at which the form of out-payments may be modified. -/
inductive ModificationMoment where
  /-- Art. 59(1)(a): one year before the start of the decumulation phase. -/
  | oneYearBefore
  /-- Art. 59(1)(b): at the start of the decumulation phase. -/
  | atStart
  /-- Art. 59(1)(c): at the moment of switching. -/
  | atSwitching
  deriving DecidableEq, Repr

/-- Art. 59(1): the saver may modify the form of out-payments at that moment, if the provider
    offers more than one form; the modification is free of charge. -/
def mayModifyOutPayment (forms : List OutPaymentForm) (_m : ModificationMoment) : Bool :=
  decide (1 < forms.eraseDups.length)

/-- Art. 60(1) and (2): for the Basic PEPP, personal retirement planning is offered at the start
    of decumulation, with a recommendation on the form unless only one form is provided. -/
def recommendationOnFormRequired (basic : Bool) (forms : List OutPaymentForm) : Bool :=
  basic && decide (1 < forms.eraseDups.length)

/-! ## Product intervention (Arts. 63 to 65) -/

/-- Art. 63: a national prohibition or restriction. -/
structure NationalMeasure where
  /-- Art. 63(1)(a): reasonable grounds of significant saver-protection or market concerns. -/
  reasonableGrounds : Bool
  /-- Art. 63(1)(b): proportionate. -/
  proportionate : Bool
  /-- Art. 63(1)(c): competent authorities of other Member States consulted. -/
  consulted : Bool
  /-- Art. 63(1)(d): no discriminatory effect. -/
  nonDiscriminatory : Bool
  /-- Art. 63(2): day of notification to the other authorities and EIOPA. -/
  notified : Date
  /-- Art. 63(2): day on which the measure takes effect. -/
  effective : Date
  /-- Art. 63(3): urgent provisional action. -/
  urgent : Bool
  /-- Art. 63(3): last day of a provisional measure. -/
  provisionalEnd : Option Date
  deriving DecidableEq, Repr

/-- Art. 63(1): the four conditions. -/
def NationalMeasure.conditionsMet (m : NationalMeasure) : Bool :=
  m.reasonableGrounds && m.proportionate && m.consulted && m.nonDiscriminatory

/-- Art. 63(2) and (3): one month's notice, or for urgent provisional action at least 24 hours'
    notice and a duration of at most three months. -/
def NationalMeasure.noticeOk (m : NationalMeasure) : Bool :=
  decide (m.notified.addMonths 1 ≤ m.effective) ||
    (m.urgent && decide (m.notified.toDays + 1 ≤ m.effective.toDays) &&
      match m.provisionalEnd with
      | some e => decide (e ≤ m.effective.addMonths 3)
      | none => false)

/-- Art. 63: the measure may be imposed. -/
def NationalMeasure.lawful (m : NationalMeasure) : Bool := m.conditionsMet && m.noticeOk

/-- Art. 63(4): the measure applies only to action taken after the publication of the notice. -/
def appliesToAction (noticePublished action : Date) : Bool := decide (noticePublished < action)

/-- Art. 65(3) and (4): an EIOPA prohibition or restriction. -/
structure EiopaMeasure where
  /-- Art. 65(3)(a): significant saver-protection concern or threat to markets or stability. -/
  significantConcern : Bool
  /-- Art. 65(3)(b): Union requirements do not address the threat. -/
  unionLawInsufficient : Bool
  /-- Art. 65(3)(c): national action absent or inadequate. -/
  nationalActionInadequate : Bool
  /-- Art. 65(4)(a): no disproportionate detrimental effect. -/
  notDisproportionate : Bool
  /-- Art. 65(4)(b): no risk of regulatory arbitrage. -/
  noArbitrage : Bool
  deriving DecidableEq, Repr

/-- Art. 65(3) and (4): EIOPA may act. -/
def EiopaMeasure.lawful (m : EiopaMeasure) : Bool :=
  m.significantConcern && m.unionLawInsufficient && m.nationalActionInadequate &&
    m.notDisproportionate && m.noArbitrage

/-- Art. 65(7): an EIOPA measure last reviewed or renewed on `lastReview` is in force on `d`. -/
def eiopaMeasureInForce (lastReview d : Date) : Bool := decide (d < lastReview.addMonths 3)

/-- Art. 65(8): EIOPA's action takes precedence over earlier national action. -/
def prevailing {α : Type} (eiopa national : Option α) : Option α :=
  match eiopa with
  | some m => some m
  | none => national

/-! ## Penalties (Arts. 67 and 69) -/

/-- Art. 67(3)(d) and (g): minimum level of the maximum fine for a legal person, for a benefit
    `benefit` derived from the infringement (cents). -/
def minMaxFineLegal (benefit : Nat) : Nat := max (eur 5000000) (2 * benefit)

/-- Art. 67(3)(e): optional maximum of 10 % of total annual turnover. -/
def turnoverCeiling (turnover : Nat) : Nat := turnover / 10

/-- Art. 67(3)(f) and (g): minimum level of the maximum fine for a natural person. -/
def minMaxFineNatural (benefit : Nat) : Nat := max (eur 700000) (2 * benefit)

/-- Art. 67(3): the floor for legal persons is never below that for natural persons. -/
theorem natural_le_legal (b : Nat) : minMaxFineNatural b ≤ minMaxFineLegal b := by
  unfold minMaxFineNatural minMaxFineLegal eur
  omega

/-- Art. 67(3)(g): the floor grows with the benefit. -/
theorem minMaxFineLegal_mono {a b : Nat} (h : a ≤ b) : minMaxFineLegal a ≤ minMaxFineLegal b := by
  unfold minMaxFineLegal
  omega

/-- Art. 69(5): a published decision stays online at least until five years after publication. -/
def publicationKeptUntil (publishedOn : Date) : Date := publishedOn.addMonths 60

end EuLaw.Finance.PEPP
