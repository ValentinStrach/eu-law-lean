import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Finance.AMLD

/-!
# Anti-Money Laundering Regulation (EU) 2024/1624 (AMLR) (partial)

Regulation (EU) 2024/1624 of the European Parliament and of the Council of 31 May 2024 on the
prevention of the use of the financial system for the purposes of money laundering or terrorist
financing, OJ L, 2024/1624, 19.6.2024, ELI http://data.europa.eu/eli/reg/2024/1624/oj.

## Version used

Original text 32024R1624 (CELLAR). CELLAR records no amending act and no corrigendum, so the
original text is the text applicable on 11 December 2026. The Regulation is in force (Art. 90,
first paragraph) but applies only from 10 July 2027, and from 10 July 2029 to football agents
and professional football clubs (Art. 90, second paragraph). Until then Directive (EU) 2015/849
applies (module `EuLaw.Finance.AMLD`, which records its repeal by Directive (EU) 2024/1640 with
effect from 10 July 2027); this module checks that its dates and its CDD and cash thresholds
agree with the comparison already made there.

Pending proposals were not checked against their text; none is modelled.

Amounts are in euro cents (`eur n` is EUR `n`), shares in basis points (10 000 = 100 %).

## Checked figures and rules

* Art. 1: subject matter (CDD, beneficial ownership transparency, anonymous instruments).
* Art. 3: obliged entities: credit and financial institutions (Art. 2(1)(6), point (i): crypto-asset
  service providers are financial institutions); auditors, accountants, tax advisors; notaries and
  lawyers for the listed transactions; trust or company service providers; estate agents,
  including letting where the monthly rent is at least EUR 10 000; traders in precious metals
  and stones and in high-value goods as a regular or principal activity; gambling; crowdfunding;
  cultural goods and free zones where the transaction is at least EUR 10 000; credit
  intermediaries not acting under the responsibility of a creditor; investment migration
  operators; non-financial mixed activity holding companies; football agents; professional
  football clubs for transactions with investors, sponsors, agents or intermediaries and for
  player transfers.
* Art. 4(1): gambling exemption on proven low risk, never for casinos nor for providers mainly
  of online gambling or sport betting, except State-operated or State-regulated online gambling.
* Art. 5(1): football club exemption: top division with turnover below EUR 5 000 000 in each of
  the previous 2 calendar years, or a lower division, in both cases on proven low risk.
* Art. 6(1), (3), (4): occasional financial activity exemption: never money remittance;
  at most EUR 1 000 per customer and transaction; at most 5 % of total turnover.
* Art. 19(1): CDD on a business relationship, an occasional transaction of at least EUR 10 000
  (single or linked), creation of a legal entity, suspicion, doubts; Art. 19(2): transfers of funds
  of at least EUR 1 000 by credit and financial institutions other than CASPs; Art. 19(3): CASPs
  at least EUR 1 000, and identification (Art. 20(1)(a)) below that; Art. 19(4): identification
  for occasional cash transactions of at least EUR 3 000, unless a national cash limit of
  EUR 3 000 or less applies (except at the premises of credit institutions and payment
  providers, Art. 80(4)(b)); Art. 19(5): gambling at least EUR 2 000; Art. 19(7): electronic
  money exemption, not reloadable and at most EUR 150; Art. 19(9): lower values set by RTS.
* Art. 20(1): the nine CDD measures, (a) to (i); Art. 20(1)(d): control or more than 50 % of the
  proprietary rights by sanctioned persons.
* Art. 21(1) and (2): inability to apply CDD: refrain and terminate; legal professionals
  ascertaining the legal position or in proceedings excepted, unless involved in money
  laundering.
* Art. 26(2): customer information updated at least every year (higher risk customers) or every
  5 years (others).
* Art. 29(4) and Art. 34(1): enhanced due diligence for high-risk third countries and the cases
  of Arts. 30, 31 and 36 to 46; Art. 34(8): not automatically for branches and subsidiaries
  complying with group-wide policies; Art. 34(2): complex, unusually large, unusual pattern, no
  apparent purpose.
* Art. 33(1)(a): simplified due diligence: verification postponed by at most 60 days.
* Art. 34(5): business relationship of higher risk handling at least EUR 5 000 000 for a customer
  with total assets of at least EUR 50 000 000 (excluding the private residence): additional
  measures for credit and financial institutions and trust or company service providers.
* Art. 39(1): no correspondent relationship with a shell institution.
* Art. 42(1): PEP measures (senior management approval, source of wealth and funds, enhanced
  ongoing monitoring); Art. 45(2): for at least 12 months after the function ends; Art. 46:
  also family members and close associates.
* Arts. 51 and 52(1): beneficial owner through ownership interest of 25 % or more, indirect
  ownership by multiplying along each chain and adding the chains; Art. 52(2): lower threshold
  set by delegated act at most 15 %, or in any case below 25 %; Art. 53(2)(c): control through
  ownership interest is 50 % plus one; Art. 53(3): control via other means.
* Art. 63(2): changes of beneficial ownership reported within 28 calendar days.
* Art. 69(1): replies to FIU requests within 5 working days, unless the FIU shortens or extends.
* Art. 71(1): a suspicious transaction may be carried out after the report if no instructions
  to the contrary arrive within 3 working days.
* Art. 74(1): reports of sales for non-commercial purposes of motor vehicles of at least
  EUR 250 000, watercraft and aircraft of at least EUR 7 500 000.
* Art. 77(3): retention for 5 years from the end of the relationship, the occasional
  transaction or the refusal; further retention required by authorities at most 5 years;
  Art. 77(4): pending proceedings on 10 July 2027: 5 years from that date, plus 5 more.
* Art. 79(1): anonymous accounts, passbooks, safe-deposit boxes, crypto-asset accounts and
  anonymity-enhancing coins prohibited; Art. 79(3): bearer shares converted, immobilised or
  deposited by 10 July 2029, rights suspended after that, cancelled if not done by
  10 July 2030; listed and intermediated companies excepted.
* Art. 80(1) to (4), (7): cash payments for goods or services at most EUR 10 000 (single or
  linked), lower national limits; not between private persons, nor at the premises of credit
  institutions, e-money issuers and payment service providers (reported to the FIU above the
  limit); temporary suspension in force majeure.
* Art. 90: entry into force on the twentieth day after publication (19 June 2024), that is
  9 July 2024; application from 10 July 2027, and from 10 July 2029 to football agents and
  clubs.

## Assumptions

* Art. 19(4): "at least" the identification measure is modelled as the level `identification`;
  where Art. 19(1)(b) or (3) also applies, the full level prevails.
* Art. 19(9): a lower value set by the RTS is a parameter (`rts`); it does not apply to CASPs,
  which have their own Art. 19(3) threshold.
* Art. 4(1)(b): the exception for State-operated or State-regulated online gambling is a single
  Boolean input; sport betting not covered by it stays excluded from the exemption.
* Art. 6(1)(c) ("not the main activity") is checked through the 5 % cap of Art. 6(4).
* Arts. 26(2), 45(2) and 77(3): the year periods end as under Art. 3(2)(c) of Regulation
  1182/71 (`Period.lastDay`), without moving to the next working day, because they are maximum
  intervals, not time limits for an act. Art. 63(2) (28 calendar days) is a time limit for an
  act and uses `periodEnd`, moving to the next working day.
* Art. 53(2)(c): "50 % plus one" is read as a strict majority of the shares, voting rights or
  other ownership interests (`total < 2 * held`).
* Art. 52(1): shares along a chain are in basis points and the product is computed exactly
  (no rounding); every chain starts from the natural person.
* Art. 71(1): the transaction may be carried out from the day after the third working day
  following the report.
* Art. 79(3): "by 10 July 2029" and "by 10 July 2030" include that day; suspension starts on
  11 July 2029 and cancellation on 11 July 2030.
* Art. 34(5): the private residence is given separately and deducted from real estate assets.

Not modelled: internal policies and group requirements (Arts. 7 to 18), RTS mandates, details
of identification (Arts. 22, 24, 25, 27, 28), third-country lists and countermeasures (Arts. 30
to 32, 35), correspondent relationships (Arts. 36 to 38), self-hosted addresses (Art. 40),
residence by investment (Art. 41), PEP functions (Arts. 43, 44), insurance (Art. 47), reliance
(Arts. 48 to 50), trusts and other arrangements (Arts. 54 to 62, 64 to 67), penalties
(Art. 68), reporting by professionals and disclosure (Arts. 70, 72, 73), information sharing
and data protection (Arts. 75, 76, 78), EPPO and OLAF cooperation (Arts. 81 to 84), delegation,
committee, review (Arts. 85 to 89) and the Annexes.
-/

namespace EuLaw.Finance.AMLR

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- Amounts in euro cents: `eur n` is EUR `n` (Arts. 3, 19, 34, 74 and 80). -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Arts. 19 and 80: comparing euro amounts in cents is comparing euros. -/
theorem eur_le_eur (a b : Nat) : eur a ≤ eur b ↔ a ≤ b := by
  unfold eur; omega

/-! ## Art. 90: entry into force and application -/

/-- Art. 90: publication in the Official Journal, OJ L, 2024/1624, 19.6.2024. -/
def published : Date := ⟨2024, 6, 19⟩

/-- Art. 90, first paragraph: entry into force on 9 July 2024. -/
def entryIntoForce : Date := ⟨2024, 7, 9⟩

/-- Art. 90, first paragraph: the twentieth day following publication is 9 July 2024. -/
theorem entryIntoForce_eq :
    Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 90, second paragraph: general date of application, 10 July 2027. -/
def applicationDate : Date := ⟨2027, 7, 10⟩

/-- Art. 90, second paragraph: application to football agents and clubs (Art. 3(3)(n), (o)),
    10 July 2029. -/
def footballApplicationDate : Date := ⟨2029, 7, 10⟩

/-- Art. 90: the dates agree with those recorded in the AMLD module. -/
theorem dates_agree_with_AMLD :
    applicationDate = AMLD.amlrApplication ∧
    footballApplicationDate = AMLD.amlrFootballApplication ∧
    applicationDate = AMLD.repealDate := ⟨rfl, rfl, rfl⟩

/-! ## Art. 3: obliged entities -/

/-- Art. 2(1)(6): kinds of financial institutions. -/
inductive FinancialKind where
  /-- Art. 2(1)(6)(a): undertakings carrying out listed activities, bureaux de change, holdings. -/
  | general
  /-- Art. 2(1)(6)(b): life and investment-related insurance undertakings. -/
  | lifeInsurer
  /-- Art. 2(1)(6)(c): insurance intermediaries for life and investment-related insurance. -/
  | insuranceIntermediary
  /-- Art. 2(1)(6)(d): investment firms. -/
  | investmentFirm
  /-- Art. 2(1)(6)(e): UCITS, AIFs and their managers. -/
  | collectiveInvestment
  /-- Art. 2(1)(6)(f): central securities depositories. -/
  | csd
  /-- Art. 2(1)(6)(g): creditors under Directives 2014/17 and 2008/48. -/
  | creditor
  /-- Art. 2(1)(6)(h): credit intermediaries holding funds. -/
  | creditIntermediaryHoldingFunds
  /-- Art. 2(1)(6)(i): crypto-asset service providers. -/
  | casp
  /-- Art. 2(1)(6)(j): Union branches of financial institutions. -/
  | branch
  deriving DecidableEq, Repr

/-- Art. 3(3)(o): transactions of professional football clubs. -/
inductive FootballTx where
  /-- Art. 3(3)(o)(i). -/
  | investor
  /-- Art. 3(3)(o)(ii). -/
  | sponsor
  /-- Art. 3(3)(o)(iii). -/
  | agentOrIntermediary
  /-- Art. 3(3)(o)(iv). -/
  | playerTransfer
  /-- Any other transaction of the club. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3: the activity of a person. Amounts in cents. -/
inductive Activity where
  /-- Art. 3(1). -/
  | creditInstitution
  /-- Art. 3(2) with Art. 2(1)(6). -/
  | financialInstitution (k : FinancialKind)
  /-- Art. 3(3)(a): auditors, external accountants, tax advisors. -/
  | taxAdviser
  /-- Art. 3(3)(b): notaries, lawyers; `listedTransaction` if they act in or assist with a
      transaction of points (i) to (v). -/
  | legalProfessional (listedTransaction : Bool)
  /-- Art. 3(3)(c). -/
  | trustOrCompanyServiceProvider
  /-- Art. 3(3)(d): estate agents intermediating a sale. -/
  | estateAgentSale
  /-- Art. 3(3)(d): estate agents intermediating a letting at the given monthly rent. -/
  | estateAgentLetting (monthlyRent : Nat)
  /-- Art. 3(3)(e): trading in precious metals and stones, `regular` if as a regular or
      principal professional activity. -/
  | preciousMetalsTrader (regular : Bool)
  /-- Art. 3(3)(f): trading in high-value goods (Annex IV). -/
  | highValueGoodsTrader (regular : Bool)
  /-- Art. 3(3)(g). -/
  | gamblingProvider
  /-- Art. 3(3)(h). -/
  | crowdfunding
  /-- Art. 3(3)(i): cultural goods, value of the transaction or linked transactions. -/
  | culturalGoodsTrader (value : Nat)
  /-- Art. 3(3)(j): cultural and high-value goods in free zones and customs warehouses. -/
  | freeZoneStorage (value : Nat)
  /-- Art. 3(3)(k): credit intermediaries, excluded when acting under the responsibility of a
      creditor or credit intermediary. -/
  | creditIntermediary (underResponsibility : Bool)
  /-- Art. 3(3)(l). -/
  | investmentMigrationOperator
  /-- Art. 3(3)(m). -/
  | nonFinancialMixedHolding
  /-- Art. 3(3)(n). -/
  | footballAgent
  /-- Art. 3(3)(o). -/
  | footballClub (tx : FootballTx)
  /-- Any other activity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3: is the person an obliged entity for this activity? -/
def isObliged : Activity → Bool
  | .creditInstitution => true
  | .financialInstitution _ => true
  | .taxAdviser => true
  | .legalProfessional t => t
  | .trustOrCompanyServiceProvider => true
  | .estateAgentSale => true
  | .estateAgentLetting r => decide (eur 10000 ≤ r)
  | .preciousMetalsTrader r => r
  | .highValueGoodsTrader r => r
  | .gamblingProvider => true
  | .crowdfunding => true
  | .culturalGoodsTrader v => decide (eur 10000 ≤ v)
  | .freeZoneStorage v => decide (eur 10000 ≤ v)
  | .creditIntermediary u => !u
  | .investmentMigrationOperator => true
  | .nonFinancialMixedHolding => true
  | .footballAgent => true
  | .footballClub tx => tx != .other
  | .other => false

/-- Art. 90: football agents and clubs (Art. 3(3)(n), (o)). -/
def isFootball : Activity → Bool
  | .footballAgent | .footballClub _ => true
  | _ => false

/-- Art. 90: date from which the Regulation applies to the activity. -/
def applicationDateOf (a : Activity) : Date :=
  if isFootball a then footballApplicationDate else applicationDate

/-- Arts. 3 and 90: the Regulation applies to the person on day `d`. -/
def appliesTo (d : Date) (a : Activity) : Bool :=
  isObliged a && decide (applicationDateOf a ≤ d)

/-- Art. 2(1)(6)(i) and Art. 3(2): crypto-asset service providers are obliged entities. -/
theorem casp_obliged : isObliged (.financialInstitution .casp) = true := rfl

/-- Art. 3(3)(d): lettings are caught from a monthly rent of EUR 10 000. -/
theorem letting_boundary :
    isObliged (.estateAgentLetting (eur 10000)) = true ∧
    isObliged (.estateAgentLetting (eur 9999)) = false := by decide

/-- Art. 3(3)(d), (i), (j): a higher rent or value never takes the person out of scope. -/
theorem letting_mono {r r' : Nat} (h : r ≤ r') (hr : isObliged (.estateAgentLetting r) = true) :
    isObliged (.estateAgentLetting r') = true := by
  simp only [isObliged, decide_eq_true_eq] at hr ⊢; omega

/-- Art. 3(3)(o): a football club is an obliged entity only for the listed transactions. -/
theorem footballClub_other : isObliged (.footballClub .other) = false ∧
    isObliged (.footballClub .playerTransfer) = true := by decide

/-- Art. 90: once the Regulation applies to a person it keeps applying. -/
theorem appliesTo_mono {d d' : Date} (h : d ≤ d') (a : Activity)
    (ha : appliesTo d a = true) : appliesTo d' a = true := by
  simp only [appliesTo, Bool.and_eq_true, decide_eq_true_eq] at ha ⊢
  refine ⟨ha.1, ?_⟩
  have h1 : (applicationDateOf a).toDays ≤ d.toDays := ha.2
  have h2 : d.toDays ≤ d'.toDays := h
  show (applicationDateOf a).toDays ≤ d'.toDays
  omega

/-- Art. 90: football agents only from 10 July 2029; a CASP from 10 July 2027. -/
theorem football_later :
    appliesTo ⟨2028, 1, 1⟩ .footballAgent = false ∧
    appliesTo ⟨2029, 7, 10⟩ .footballAgent = true ∧
    appliesTo ⟨2027, 7, 9⟩ (.financialInstitution .casp) = false ∧
    appliesTo ⟨2027, 7, 10⟩ (.financialInstitution .casp) = true := by decide

/-- Art. 90: after the repeal of Directive 2015/849, the Regulation applies to an obliged entity
    exactly when the regime function of the AMLD module says so. -/
theorem appliesTo_eq_regime (d : Date) (a : Activity) (ho : isObliged a = true)
    (hd : AMLD.repealDate ≤ d) :
    appliesTo d a = (AMLD.regime d (isFootball a) == .amlr) := by
  have hd' : AMLD.repealDate.toDays ≤ d.toDays := hd
  have e1 : AMLD.entryIntoForce.toDays ≤ AMLD.repealDate.toDays := by decide
  have n1 : ¬ d < AMLD.entryIntoForce := by
    intro h; have h' : d.toDays < AMLD.entryIntoForce.toDays := h; omega
  have n2 : ¬ d < AMLD.repealDate := by
    intro h; have h' : d.toDays < AMLD.repealDate.toDays := h; omega
  have fa : footballApplicationDate.toDays = AMLD.amlrFootballApplication.toDays := rfl
  have ga : applicationDate.toDays = AMLD.repealDate.toDays := rfl
  unfold appliesTo applicationDateOf AMLD.regime
  rw [ho]; simp only [n1, n2, ↓reduceIte]
  cases hf : isFootball a
  · have : applicationDate ≤ d := by
      show applicationDate.toDays ≤ d.toDays; omega
    simp [this]
  · by_cases hf2 : d < AMLD.amlrFootballApplication
    · have h2 : d.toDays < AMLD.amlrFootballApplication.toDays := hf2
      have : ¬ footballApplicationDate ≤ d := by
        intro h; have h1 : footballApplicationDate.toDays ≤ d.toDays := h; omega
      simp [this, hf2]
    · have h2 : ¬ d.toDays < AMLD.amlrFootballApplication.toDays := hf2
      have : footballApplicationDate ≤ d := by
        show footballApplicationDate.toDays ≤ d.toDays; omega
      simp [this, hf2]

/-! ## Arts. 4 to 6: exemptions -/

/-- Art. 4(1): a provider of gambling services. -/
structure GamblingProvider where
  /-- Art. 4(1)(a). -/
  casino : Bool
  /-- Art. 4(1)(b): principal activity online gambling or sport betting. -/
  mainlyOnlineOrBetting : Bool
  /-- Art. 4(1)(b)(i), (ii): online gambling operated or regulated by the State. -/
  stateOnline : Bool
  /-- Art. 4(1): proven low risk, after the risk assessment of Art. 4(2). -/
  provenLowRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): the Member State may exempt the provider. -/
def gamblingExemptible (g : GamblingProvider) : Bool :=
  g.provenLowRisk && !g.casino && (!g.mainlyOnlineOrBetting || g.stateOnline)

/-- Art. 4(1)(a): casinos are never exempted. -/
theorem casino_never_exempt (g : GamblingProvider) (h : g.casino = true) :
    gamblingExemptible g = false := by
  simp [gamblingExemptible, h]

/-- Art. 5(1): a professional football club. Turnovers in cents. -/
structure FootballClub where
  /-- Art. 5(1), first subparagraph: plays in the highest division of the national league. -/
  topDivision : Bool
  /-- Total annual turnover in the previous calendar year. -/
  turnoverLastYear : Nat
  /-- Total annual turnover in the calendar year before. -/
  turnoverYearBefore : Nat
  /-- Proven low risk (Art. 5(2) assessment). -/
  provenLowRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the Member State may exempt the club. -/
def footballClubExemptible (c : FootballClub) : Bool :=
  c.provenLowRisk &&
    (!c.topDivision ||
      (decide (c.turnoverLastYear < eur 5000000) && decide (c.turnoverYearBefore < eur 5000000)))

/-- Art. 5(1): a top-division club with EUR 5 000 000 of turnover in either year cannot be
    exempted. -/
theorem topClub_turnover (c : FootballClub) (ht : c.topDivision = true)
    (h : eur 5000000 ≤ c.turnoverLastYear ∨ eur 5000000 ≤ c.turnoverYearBefore) :
    footballClubExemptible c = false := by
  simp only [footballClubExemptible, ht, Bool.not_true, Bool.false_or, Bool.and_eq_false_iff,
    decide_eq_false_iff_not, Nat.not_lt]
  right; exact h

/-- Art. 6(1): a person carrying on a financial activity on an occasional or very limited basis.
    Amounts in cents. -/
structure AncillaryFinancialActivity where
  /-- Art. 6(1): money remittance under Art. 4(22) of Directive 2015/2366. -/
  moneyRemittance : Bool
  /-- Art. 6(1)(a), (2): total turnover of the activity within the national threshold. -/
  limitedInAbsoluteTerms : Bool
  /-- Art. 6(1)(b), (3): national maximum per customer and per transaction. -/
  maxPerTransaction : Nat
  /-- Art. 6(4): turnover of the financial activity. -/
  financialTurnover : Nat
  /-- Art. 6(4): total turnover of the person. -/
  totalTurnover : Nat
  /-- Art. 6(1)(d): ancillary and directly related to the main activity. -/
  ancillary : Bool
  /-- Art. 6(1)(e): the main activity is one of Art. 3(3)(a) to (d) or (g). -/
  mainActivityListed : Bool
  /-- Art. 6(1)(f): offered only to customers of the main activity. -/
  onlyOwnCustomers : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1) to (4): the Member State may exempt the person. -/
def financialExemptible (x : AncillaryFinancialActivity) : Bool :=
  !x.moneyRemittance && x.limitedInAbsoluteTerms && decide (x.maxPerTransaction ≤ eur 1000) &&
    decide (x.financialTurnover * 100 ≤ 5 * x.totalTurnover) && x.ancillary &&
    !x.mainActivityListed && x.onlyOwnCustomers

/-- Art. 6(1): money remittance is never exempted. -/
theorem remittance_never_exempt (x : AncillaryFinancialActivity) (h : x.moneyRemittance = true) :
    financialExemptible x = false := by
  simp [financialExemptible, h]

/-- Art. 6(3), (4): an exempted activity has at most EUR 1 000 per transaction and at most 5 %
    of turnover. -/
theorem financialExempt_caps (x : AncillaryFinancialActivity)
    (h : financialExemptible x = true) :
    x.maxPerTransaction ≤ eur 1000 ∧ x.financialTurnover * 100 ≤ 5 * x.totalTurnover := by
  simp only [financialExemptible, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1.1.2, h.1.1.1.2⟩

/-! ## Art. 19: when customer due diligence applies -/

/-- Arts. 19 and 20(1): the CDD required, in increasing order. -/
inductive CddLevel where
  /-- No CDD trigger. -/
  | none
  /-- Art. 19(3)(b), (4): at least the measure of Art. 20(1)(a) (identify and verify the
      customer). -/
  | identification
  /-- Art. 19(1) to (3)(a), (5): all the measures of Art. 20(1). -/
  | full
  deriving DecidableEq, Repr

/-- Helper for Art. 19: rank of a CDD level. -/
def CddLevel.rank : CddLevel → Nat
  | .none => 0
  | .identification => 1
  | .full => 2

/-- Art. 19: the type of obliged entity, as far as the thresholds differ. -/
inductive CddEntity where
  /-- Art. 19(3): crypto-asset service providers. -/
  | casp
  /-- Art. 19(2): credit and financial institutions other than CASPs. -/
  | creditOrFinancial
  /-- Art. 19(5): providers of gambling services. -/
  | gamblingProvider
  /-- Any other obliged entity. -/
  | otherObliged
  deriving DecidableEq, Repr

/-- Art. 19(1)(b): an occasional transaction, given by the amounts (cents) of its single
    operation or linked operations. -/
structure Occasional where
  /-- Amounts of the operation or of the linked operations. -/
  linked : List Nat
  /-- Art. 19(4): in cash. -/
  cash : Bool := false
  /-- Art. 19(2): a transfer of funds under Art. 3(9) of Regulation 2023/1113. -/
  transferOfFunds : Bool := false
  /-- Art. 19(5): collection of winnings or wagering of a stake. -/
  winningsOrStake : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(1)(b) and (9): EUR 10 000, or the lower value set by the RTS. -/
def generalThreshold (rts : Option Nat) : Nat :=
  match rts with
  | some t => min t (eur 10000)
  | none => eur 10000

/-- Art. 19(1)(b), (2), (3)(a), (5): the occasional transaction requires full CDD. -/
def fullTrigger (e : CddEntity) (rts : Option Nat) (t : Occasional) : Bool :=
  match e with
  | .casp => decide (eur 1000 ≤ t.linked.sum)
  | .creditOrFinancial =>
      decide (generalThreshold rts ≤ t.linked.sum) ||
        (t.transferOfFunds && decide (eur 1000 ≤ t.linked.sum))
  | .gamblingProvider =>
      decide (generalThreshold rts ≤ t.linked.sum) ||
        (t.winningsOrStake && decide (eur 2000 ≤ t.linked.sum))
  | .otherObliged => decide (generalThreshold rts ≤ t.linked.sum)

/-- Art. 19(4), second subparagraph: the cash identification rule is off where the Member State
    has a cash limit of EUR 3 000 or less, except for payments at the premises of credit
    institutions and payment providers (Art. 80(4)(b)). -/
def cashIdentificationApplies (nationalCashLimit : Option Nat) (atInstitutionPremises : Bool) :
    Bool :=
  match nationalCashLimit with
  | some l => !decide (l ≤ eur 3000) || atInstitutionPremises
  | none => true

/-- Art. 19(1)(b), (2) to (5): the CDD level for an occasional transaction. -/
def occasionalLevel (e : CddEntity) (rts : Option Nat) (nationalCashLimit : Option Nat)
    (atInstitutionPremises : Bool) (t : Occasional) : CddLevel :=
  if fullTrigger e rts t then .full
  else if e == .casp then .identification
  else if t.cash && decide (eur 3000 ≤ t.linked.sum) &&
      cashIdentificationApplies nationalCashLimit atInstitutionPremises then .identification
  else .none

/-- Art. 19(1): the circumstances. -/
structure Situation where
  /-- Art. 19(1)(a): establishing a business relationship. -/
  newRelationship : Bool := false
  /-- Art. 19(1)(c): creation of a legal entity or arrangement, or (Art. 3(3)(a) to (c)
      entities) transfer of ownership of a legal entity. -/
  legalEntityCreation : Bool := false
  /-- Art. 19(1)(d): suspicion of money laundering or terrorist financing. -/
  suspicion : Bool := false
  /-- Art. 19(1)(e): doubts about previously obtained identification data. -/
  doubtsOnData : Bool := false
  /-- Art. 19(1)(f): doubts whether the person is the customer or authorised. -/
  doubtsOnPerson : Bool := false
  /-- Art. 19(1)(b): the occasional transaction, if any. -/
  occasional : Option Occasional := none
  deriving DecidableEq, Repr

/-- Art. 19: the CDD level required. -/
def cddLevel (e : CddEntity) (rts nationalCashLimit : Option Nat) (atInstitutionPremises : Bool)
    (s : Situation) : CddLevel :=
  if s.newRelationship || s.legalEntityCreation || s.suspicion || s.doubtsOnData ||
      s.doubtsOnPerson then .full
  else match s.occasional with
    | some t => occasionalLevel e rts nationalCashLimit atInstitutionPremises t
    | none => .none

/-- Art. 19(1)(d): suspicion triggers full CDD "regardless of any derogation, exemption or
    threshold". -/
theorem suspicion_full (e : CddEntity) (r n : Option Nat) (p : Bool) (s : Situation)
    (h : s.suspicion = true) : cddLevel e r n p s = .full := by
  simp [cddLevel, h]

/-- Art. 19(1)(a): every new business relationship triggers full CDD. -/
theorem relationship_full (e : CddEntity) (r n : Option Nat) (p : Bool) (s : Situation)
    (h : s.newRelationship = true) : cddLevel e r n p s = .full := by
  simp [cddLevel, h]

/-- Art. 19(3)(b): a CASP identifies the customer for every occasional transaction. -/
theorem casp_never_none (r n : Option Nat) (p : Bool) (t : Occasional) :
    occasionalLevel .casp r n p t ≠ .none := by
  unfold occasionalLevel
  split <;> simp

/-- Art. 19(1)(b): adding linked operations never removes the full CDD trigger. -/
theorem fullTrigger_append (e : CddEntity) (rts : Option Nat) (t : Occasional) (l : List Nat)
    (h : fullTrigger e rts t = true) :
    fullTrigger e rts { t with linked := t.linked ++ l } = true := by
  cases e <;>
    simp only [fullTrigger, List.sum_append, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq] at h ⊢
  · omega
  · rcases h with h | ⟨h1, h2⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨h1, by omega⟩
  · rcases h with h | ⟨h1, h2⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨h1, by omega⟩
  · omega

/-- Art. 19(1)(b): splitting a transaction into linked operations changes nothing. -/
theorem linked_split (e : CddEntity) (r n : Option Nat) (p : Bool) (a b : Nat)
    (c tf w : Bool) :
    occasionalLevel e r n p ⟨[a, b], c, tf, w⟩ = occasionalLevel e r n p ⟨[a + b], c, tf, w⟩ :=
  rfl

/-- Art. 19(9): a lower RTS value never exceeds EUR 10 000. -/
theorem generalThreshold_le (rts : Option Nat) : generalThreshold rts ≤ eur 10000 := by
  cases rts <;> simp [generalThreshold, Nat.min_le_right]

/-- Helper for Art. 19: sum of amounts converted to cents. -/
theorem sum_map_eur (l : List Nat) : (l.map eur).sum = eur l.sum := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih, eur, Nat.add_mul]

/-- Art. 19(1)(b): for an ordinary obliged entity, the full trigger is the AMLD module's AMLR
    comparison for general occasional transactions (amounts there in whole euros). -/
theorem general_agrees_AMLD (l : List Nat) :
    fullTrigger .otherObliged none ⟨l.map eur, false, false, false⟩ =
      AMLD.amlrTriggers (.general l) := by
  show decide (eur 10000 ≤ (l.map eur).sum) = decide (10000 ≤ l.sum)
  rw [sum_map_eur]
  by_cases h : 10000 ≤ l.sum
  · rw [decide_eq_true h, decide_eq_true ((eur_le_eur _ _).mpr h)]
  · rw [decide_eq_false h, decide_eq_false (fun h' => h ((eur_le_eur _ _).mp h'))]

/-- Art. 19(2): for a bank, a transfer of funds triggers full CDD exactly as in the AMLD
    module's AMLR comparison. -/
theorem transfer_agrees_AMLD (a : Nat) :
    fullTrigger .creditOrFinancial none ⟨[eur a], false, true, false⟩ =
      AMLD.amlrTriggers (.transferOfFunds a) := by
  show (decide (eur 10000 ≤ eur a + 0) || (true && decide (eur 1000 ≤ eur a + 0))) =
    decide (1000 ≤ a)
  unfold eur
  by_cases h : 1000 ≤ a
  · have h1 : 1000 * 100 ≤ a * 100 + 0 := by omega
    rw [decide_eq_true h1, decide_eq_true h]
    simp
  · have h1 : ¬ 1000 * 100 ≤ a * 100 + 0 := by omega
    have h2 : ¬ 10000 * 100 ≤ a * 100 + 0 := by omega
    simp only [h1, h2, h, decide_false, Bool.and_false, Bool.or_false]

/-- Art. 19(4): EUR 3 000 in cash requires identification; with a national cash limit of
    EUR 3 000 it does not (second subparagraph), unless paid at a bank's premises. -/
theorem cash_boundary :
    occasionalLevel .otherObliged none none false ⟨[eur 3000], true, false, false⟩ =
      .identification ∧
    occasionalLevel .otherObliged none none false ⟨[eur 2999], true, false, false⟩ = .none ∧
    occasionalLevel .otherObliged none (some (eur 3000)) false
      ⟨[eur 3000], true, false, false⟩ = .none ∧
    occasionalLevel .otherObliged none (some (eur 3000)) true
      ⟨[eur 3000], true, false, false⟩ = .identification := by decide

/-- Art. 19(7): an electronic money product. Amounts in cents. -/
structure EMoneyProduct where
  /-- Art. 19(7)(a). -/
  reloadable : Bool
  /-- Art. 19(7)(a): maximum amount stored. -/
  maxStored : Nat
  /-- Art. 19(7)(b): only for goods or services of the issuer or a network. -/
  limitedNetwork : Bool
  /-- Art. 19(7)(c): linked to a payment account. -/
  linkedToPaymentAccount : Bool
  /-- Art. 19(7)(c): exchangeable for cash or crypto-assets. -/
  exchangeable : Bool
  /-- Art. 19(7)(d): sufficient monitoring by the issuer. -/
  sufficientMonitoring : Bool
  deriving DecidableEq, Repr

/-- Art. 19(7): supervisors may exempt the product from Art. 20(1)(a) to (c). -/
def eMoneyExemptible (p : EMoneyProduct) : Bool :=
  !p.reloadable && decide (p.maxStored ≤ eur 150) && p.limitedNetwork &&
    !p.linkedToPaymentAccount && !p.exchangeable && p.sufficientMonitoring

/-- Art. 19(7)(a): exempted products store at most EUR 150 and are not reloadable. -/
theorem eMoney_caps (p : EMoneyProduct) (h : eMoneyExemptible p = true) :
    p.maxStored ≤ eur 150 ∧ p.reloadable = false := by
  simp only [eMoneyExemptible, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at h
  exact ⟨h.1.1.1.1.2, h.1.1.1.1.1⟩

/-! ## Arts. 20 and 21: the CDD measures -/

/-- Art. 20(1): the CDD measures. -/
inductive Measure where
  /-- Art. 20(1)(a). -/
  | identifyCustomer
  /-- Art. 20(1)(b). -/
  | identifyBeneficialOwners
  /-- Art. 20(1)(c). -/
  | purposeAndNature
  /-- Art. 20(1)(d). -/
  | sanctionsCheck
  /-- Art. 20(1)(e). -/
  | natureOfBusiness
  /-- Art. 20(1)(f). -/
  | ongoingMonitoring
  /-- Art. 20(1)(g). -/
  | pepCheck
  /-- Art. 20(1)(h). -/
  | onBehalfPersons
  /-- Art. 20(1)(i). -/
  | representatives
  deriving DecidableEq, Repr

/-- Art. 20(1): "all of the following measures". -/
def allMeasures : List Measure :=
  [.identifyCustomer, .identifyBeneficialOwners, .purposeAndNature, .sanctionsCheck,
    .natureOfBusiness, .ongoingMonitoring, .pepCheck, .onBehalfPersons, .representatives]

/-- Arts. 19 and 20(1): the measures for each CDD level. -/
def measuresFor : CddLevel → List Measure
  | .none => []
  | .identification => [.identifyCustomer]
  | .full => allMeasures

/-- Art. 20(1): nine measures; the identification level is part of full CDD. -/
theorem measures_nested :
    allMeasures.length = 9 ∧
    (measuresFor .identification).all (fun m => (measuresFor .full).contains m) = true := by
  decide

/-- Art. 20(1)(d): a legal entity is linked to sanctioned persons if they control it or hold
    more than 50 % of the proprietary rights (shares in basis points). -/
def sanctionedLink (controlled : Bool) (sanctionedShareBp : Nat) : Bool :=
  controlled || decide (5000 < sanctionedShareBp)

/-- Art. 20(1)(d): exactly 50 % is not "more than 50 %". -/
theorem sanctioned_boundary :
    sanctionedLink false 5000 = false ∧ sanctionedLink false 5001 = true := by decide

/-- Art. 21: the position of an entity unable to apply CDD. -/
structure Inability where
  /-- Art. 21(1): unable to apply the measures of Art. 20(1). -/
  unable : Bool
  /-- Art. 21(2), first subparagraph: notary, lawyer, auditor, accountant or tax advisor
      ascertaining the legal position of the client or defending or representing it in
      proceedings. -/
  legalPositionOrProceedings : Bool
  /-- Art. 21(2)(a) to (c): taking part in, advising for or knowing of money laundering. -/
  involvedInML : Bool
  deriving DecidableEq, Repr

/-- Art. 21(1): refrain from the transaction or relationship and terminate it. -/
def mustRefrainAndTerminate (x : Inability) : Bool :=
  x.unable && (!x.legalPositionOrProceedings || x.involvedInML)

/-- Art. 21(2): the legal advice exception yields to involvement in money laundering. -/
theorem lawyer_exception_lost (x : Inability) (hu : x.unable = true) (hi : x.involvedInML = true) :
    mustRefrainAndTerminate x = true := by
  simp [mustRefrainAndTerminate, hu, hi]

/-! ## Arts. 26, 33 and 34: monitoring, simplified and enhanced due diligence -/

/-- Art. 26(2): last day by which customer information must be updated again (1 year for
    higher risk customers under Section 4, 5 years otherwise). Day number. -/
def updateDue (lastUpdate : Date) (higherRisk : Bool) : Nat :=
  Period.lastDay lastUpdate (.years (if higherRisk then 1 else 5))

/-- Art. 33(1)(a): under simplified due diligence, verification at the latest 60 days after the
    relationship is established. Day number. -/
def sddVerificationDue (established : Date) : Nat :=
  Period.lastDay established (.days 60)

/-- Art. 33(1)(a): 60 days after establishment. -/
theorem sddVerificationDue_eq (d : Date) : sddVerificationDue d = d.toDays + 60 := rfl

/-- Arts. 29 to 31 and 36 to 46: cases of enhanced due diligence listed in Art. 34(1). -/
inductive EddCase where
  /-- Art. 29(4): persons from a high-risk third country. -/
  | highRiskThirdCountry
  /-- Art. 30: third country with compliance weaknesses. -/
  | complianceWeaknessCountry
  /-- Art. 31: third country posing a specific and serious threat. -/
  | specificThreatCountry
  /-- Arts. 36 and 37: cross-border correspondent relationships. -/
  | correspondent
  /-- Art. 40: transfers with a self-hosted address. -/
  | selfHostedAddress
  /-- Art. 41: applicants for residence by investment. -/
  | residenceByInvestment
  /-- Art. 42: politically exposed persons. -/
  | pep
  /-- Art. 45: former politically exposed persons. -/
  | formerPep
  /-- Art. 46: family members and close associates. -/
  | pepFamilyOrAssociate
  /-- Art. 20(2), second subparagraph: other higher risk identified by the entity. -/
  | otherHigherRisk
  deriving DecidableEq, Repr

/-- Art. 34(8): the country cases of Arts. 29 to 31. -/
def EddCase.isCountry : EddCase → Bool
  | .highRiskThirdCountry | .complianceWeaknessCountry | .specificThreatCountry => true
  | _ => false

/-- Art. 34(1) and (8): enhanced due diligence is required. `groupCompliantBranch`: the customer
    is a branch or subsidiary of a Union obliged entity, located in the third country and fully
    complying with group-wide policies (Art. 17). -/
def eddRequired (cases : List EddCase) (groupCompliantBranch : Bool) : Bool :=
  cases.any (fun c => !(groupCompliantBranch && c.isCountry))

/-- Art. 29(4): persons from a high-risk third country trigger EDD. -/
theorem highRisk_edd : eddRequired [.highRiskThirdCountry] false = true := rfl

/-- Art. 34(8): not automatically for a compliant branch; but a PEP still triggers EDD. -/
theorem branch_not_automatic :
    eddRequired [.highRiskThirdCountry] true = false ∧
    eddRequired [.highRiskThirdCountry, .pep] true = true := by decide

/-- Art. 34(2): the transaction must be examined for origin, destination and purpose. -/
def examineTransaction (complex unusuallyLarge unusualPattern noApparentPurpose : Bool) : Bool :=
  complex || unusuallyLarge || unusualPattern || noApparentPurpose

/-- Art. 34(5): assets of a customer (cents). -/
structure Wealth where
  /-- Financial and investable assets. -/
  financial : Nat
  /-- Real estate assets, including the private residence. -/
  realEstate : Nat
  /-- The private residence, excluded from the total. -/
  privateResidence : Nat
  deriving DecidableEq, Repr

/-- Art. 34(5): total assets, excluding the private residence. -/
def Wealth.total (w : Wealth) : Nat := w.financial + (w.realEstate - w.privateResidence)

/-- Art. 34(5): additional measures for very wealthy customers. `eligible`: credit institution,
    financial institution or trust or company service provider. -/
def hnwiMeasures (eligible higherRisk : Bool) (assetsHandled : Nat) (w : Wealth) : Bool :=
  eligible && higherRisk && decide (eur 5000000 ≤ assetsHandled) &&
    decide (eur 50000000 ≤ w.total)

/-- Art. 34(5): the private residence never counts. -/
theorem residence_excluded (f re r : Nat) :
    Wealth.total ⟨f, re + r, r⟩ = f + re := by
  simp [Wealth.total]

/-- Art. 34(5): more assets handled or held never switch the measures off. -/
theorem hnwi_mono {a a' : Nat} {w w' : Wealth} (e h : Bool) (ha : a ≤ a')
    (hw : w.total ≤ w'.total) (hm : hnwiMeasures e h a w = true) : hnwiMeasures e h a' w' = true := by
  simp only [hnwiMeasures, Bool.and_eq_true, decide_eq_true_eq] at hm ⊢
  exact ⟨⟨hm.1.1, Nat.le_trans hm.1.2 ha⟩, Nat.le_trans hm.2 hw⟩

/-! ## Arts. 39, 42, 45 and 46: correspondents and politically exposed persons -/

/-- Art. 39(1): a correspondent relationship is permitted only if the respondent is not a shell
    institution and is not known to let a shell institution use its accounts. -/
def correspondentPermitted (respondentIsShell knownToServeShells : Bool) : Bool :=
  !respondentIsShell && !knownToServeShells

/-- Art. 42(1): the measures for politically exposed persons. -/
inductive PepMeasure where
  /-- Art. 42(1)(a). -/
  | seniorManagementApproval
  /-- Art. 42(1)(b). -/
  | sourceOfWealthAndFunds
  /-- Art. 42(1)(c). -/
  | enhancedMonitoring
  deriving DecidableEq, Repr

/-- Arts. 42(1), 45 and 46: PEP measures apply to the PEP, to former PEPs within the Art. 45
    period and to family members and close associates. -/
def pepMeasures : List PepMeasure :=
  [.seniorManagementApproval, .sourceOfWealthAndFunds, .enhancedMonitoring]

/-- Art. 45(2): measures for a former PEP are required while the risk persists, and in any case
    until the end of 12 months after the function ended. -/
def formerPepMeasuresRequired (ceased today : Date) (riskPersists : Bool) : Bool :=
  riskPersists || decide (today.toDays ≤ Period.lastDay ceased (.months 12))

/-- Art. 45(2): within the 12 months the measures are required whatever the risk. -/
theorem formerPep_within (ceased today : Date) (r : Bool)
    (h : today.toDays ≤ Period.lastDay ceased (.months 12)) :
    formerPepMeasuresRequired ceased today r = true := by
  simp [formerPepMeasuresRequired, h]

/-! ## Arts. 51 to 53: beneficial owners of legal entities -/

/-- Helper for Art. 52(1): product of the shares along a chain (basis points). -/
def chainProduct (c : List Nat) : Nat := c.foldr (· * ·) 1

/-- Helper for Art. 52(1): the longest chain. -/
def depth (cs : List (List Nat)) : Nat := cs.foldr (fun c m => max c.length m) 0

/-- Helper for Art. 52(1): a chain's share scaled to `10000 ^ k` (exact). -/
def scaledShare (k : Nat) (c : List Nat) : Nat := chainProduct c * 10000 ^ (k - c.length)

/-- Art. 52(1): the ownership interest, through all chains, reaches `thresholdBp` (2 500 for the
    25 % of Art. 52(1); lower under a delegated act of Art. 52(2)). Each chain lists the shares
    held at each level, from the natural person down to the entity. -/
def ownershipReaches (thresholdBp : Nat) (chains : List (List Nat)) : Bool :=
  let k := depth chains
  decide (thresholdBp * 10000 ^ k ≤ 10000 * (chains.map (scaledShare k)).sum)

/-- Art. 52(1): 25 % or more. -/
def ownershipInterest (chains : List (List Nat)) : Bool := ownershipReaches 2500 chains

/-- Art. 52(2): a lower threshold catches at least the same persons. -/
theorem ownershipReaches_antitone {t t' : Nat} (h : t' ≤ t) (cs : List (List Nat))
    (hr : ownershipReaches t cs = true) : ownershipReaches t' cs = true := by
  simp only [ownershipReaches, decide_eq_true_eq] at hr ⊢
  exact Nat.le_trans (Nat.mul_le_mul_right _ h) hr

/-- Art. 52(2): the lower threshold is at most 15 %, or a higher one below 25 %. -/
def lowerThresholdValid (bp : Nat) (higherJustified : Bool) : Bool :=
  if higherJustified then decide (bp < 2500) else decide (bp ≤ 1500)

/-- Art. 52(1): direct 25 % counts, 24,99 % does not; indirect shares are multiplied along the
    chain (50 % of 50 % = 25 %; 60 % of 40 % = 24 %) and chains are added (15 % + 10 %). -/
theorem ownership_examples :
    ownershipInterest [[2500]] = true ∧ ownershipInterest [[2499]] = false ∧
    ownershipInterest [[5000, 5000]] = true ∧ ownershipInterest [[6000, 4000]] = false ∧
    ownershipInterest [[1500], [5000, 2000]] = true := by decide

/-- Art. 53(2)(c): control through ownership interest, 50 % plus one (strict majority). -/
def controlThroughOwnership (held total : Nat) : Bool := decide (total < 2 * held)

/-- Art. 53(3): control via other means. -/
structure OtherControl where
  /-- Art. 53(3)(a): majority of voting rights, alone or in concert. -/
  votingMajority : Bool := false
  /-- Art. 53(3)(b): right to appoint or remove a majority of the board. -/
  appointBoard : Bool := false
  /-- Art. 53(3)(c): relevant veto or decision rights. -/
  vetoRights : Bool := false
  /-- Art. 53(3)(d): decisions on distribution of profit or shift of assets. -/
  profitDecisions : Bool := false
  /-- Art. 53(4): other means of control. -/
  otherMeans : Bool := false
  deriving DecidableEq, Repr

/-- Art. 53(3), (4): control via other means exists. -/
def OtherControl.any (o : OtherControl) : Bool :=
  o.votingMajority || o.appointBoard || o.vetoRights || o.profitDecisions || o.otherMeans

/-- Art. 51: a natural person is a beneficial owner through ownership interest (point (a)) or
    control (point (b)), identified independently of each other. -/
def isBeneficialOwner (chains : List (List Nat)) (sharesHeld sharesTotal : Nat)
    (o : OtherControl) : Bool :=
  ownershipInterest chains || controlThroughOwnership sharesHeld sharesTotal || o.any

/-- Art. 51, second paragraph: control via other means alone suffices. -/
theorem control_alone (o : OtherControl) (h : o.appointBoard = true) :
    isBeneficialOwner [[0]] 0 100 o = true := by
  simp [isBeneficialOwner, OtherControl.any, h]

/-- Art. 53(2)(c): exactly 50 % is not control. -/
theorem control_boundary :
    controlThroughOwnership 50 100 = false ∧ controlThroughOwnership 51 100 = true := by decide

/-! ## Arts. 63, 69 and 71: deadlines -/

/-- Art. 63(2): report a change of beneficial ownership within 28 calendar days (Regulation
    1182/71, Art. 3). Day number. -/
def boChangeDeadline (hol : List Date) (change : Date) : Nat :=
  periodEnd hol change (.days 28)

/-- Art. 63(2): never earlier than 28 days after the change. -/
theorem boChangeDeadline_ge (hol : List Date) (c : Date) :
    c.toDays + 28 ≤ boChangeDeadline hol c :=
  days_le_periodEnd hol c 28

/-- Art. 69(1): reply to an FIU request within 5 working days, unless the FIU sets another
    deadline (shorter in urgent cases, or longer). Day number. -/
def fiuReplyDeadline (hol : List Date) (request : Date) (fiuDeadline : Option Nat) : Nat :=
  match fiuDeadline with
  | some n => n
  | none => Institutions.AccessToDocuments.addWorkingDays hol request.toDays 5

/-- Art. 69(1): 5 working days are at least 5 calendar days. -/
theorem fiuReply_ge (hol : List Date) (r : Date) : r.toDays + 5 ≤ fiuReplyDeadline hol r none :=
  Institutions.AccessToDocuments.le_addWorkingDays hol r.toDays 5

/-- Art. 71(1): the reported transaction may be carried out on day `today` if no contrary
    instructions arrived and 3 working days after the report have passed. -/
def mayProceed (hol : List Date) (report today : Date) (instructions : Bool) : Bool :=
  !instructions &&
    decide (Institutions.AccessToDocuments.addWorkingDays hol report.toDays 3 < today.toDays)

/-- Art. 71(1): never within 3 days of the report. -/
theorem not_proceed_early (hol : List Date) (report today : Date) (i : Bool)
    (h : today.toDays ≤ report.toDays + 3) : mayProceed hol report today i = false := by
  have := Institutions.AccessToDocuments.le_addWorkingDays hol report.toDays 3
  simp only [mayProceed, Bool.and_eq_false_iff, Bool.not_eq_false', decide_eq_false_iff_not,
    Nat.not_lt]
  right; omega

/-! ## Art. 74: high-value goods reports -/

/-- Art. 74(1): the goods. -/
inductive Goods where
  /-- Art. 74(1)(a). -/
  | motorVehicle
  /-- Art. 74(1)(b). -/
  | watercraft
  /-- Art. 74(1)(c). -/
  | aircraft
  /-- Other goods. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 74(1): price from which a sale is reported (cents). -/
def reportThreshold : Goods → Option Nat
  | .motorVehicle => some (eur 250000)
  | .watercraft | .aircraft => some (eur 7500000)
  | .other => none

/-- Art. 74(1), (2): the sale for non-commercial purposes is reported to the FIU. -/
def hvgReport (g : Goods) (price : Nat) (nonCommercial : Bool) : Bool :=
  nonCommercial &&
    match reportThreshold g with
    | some t => decide (t ≤ price)
    | none => false

/-- Art. 74(1): a higher price never avoids the report. -/
theorem hvgReport_mono (g : Goods) {p p' : Nat} (h : p ≤ p') (n : Bool)
    (hr : hvgReport g p n = true) : hvgReport g p' n = true := by
  cases g <;> simp only [hvgReport, reportThreshold, Bool.and_eq_true, decide_eq_true_eq,
    Bool.false_eq_true, and_false] at hr ⊢ <;> exact ⟨hr.1, Nat.le_trans hr.2 h⟩

/-! ## Art. 77: record retention -/

/-- Art. 77(3): retention ends 5 years after the end of the relationship, the occasional
    transaction or the refusal. Day number. -/
def retentionEnd (start : Date) : Nat := Period.lastDay start (.years 5)

/-- Art. 77(3), second subparagraph: latest end of a further retention required by a competent
    authority (at most 5 more years). Day number. -/
def maxRetentionEnd (start : Date) : Nat :=
  Period.lastDay (Date.ofDays (retentionEnd start)) (.years 5)

/-- Art. 77(3): the further retention never ends before the ordinary one. -/
theorem retentionEnd_le_max (start : Date) : retentionEnd start ≤ maxRetentionEnd start := by
  show retentionEnd start ≤ ((Date.ofDays (retentionEnd start)).addMonths (12 * 5)).toDays
  have h := Date.toDays_le_addMonths (Date.ofDays_valid (retentionEnd start)) (12 * 5)
  have e := (Date.ofDays_spec (retentionEnd start)).2
  omega

/-- Art. 77(4): retention for pending proceedings on 10 July 2027: until 10 July 2032, or
    10 July 2037 with the further national period. -/
def pendingProceedingsEnd (extended : Bool) : Date :=
  if extended then ⟨2037, 7, 10⟩ else ⟨2032, 7, 10⟩

/-- Art. 77(4): five years from 10 July 2027. -/
theorem pendingProceedings_five_years :
    Period.lastDay applicationDate (.years 5) = (pendingProceedingsEnd false).toDays := by decide

/-! ## Art. 79: anonymous accounts and bearer shares -/

/-- Art. 79(1): features of an account kept by a credit institution, financial institution or
    CASP. -/
structure AccountFeatures where
  /-- Anonymous account, passbook, safe-deposit box or crypto-asset account. -/
  anonymous : Bool := false
  /-- Otherwise allows anonymisation of the holder or obfuscation of transactions. -/
  obfuscation : Bool := false
  /-- Uses anonymity-enhancing coins (Art. 2(1)). -/
  anonymityEnhancingCoins : Bool := false
  deriving DecidableEq, Repr

/-- Art. 79(1): the account may not be kept. -/
def accountProhibited (a : AccountFeatures) : Bool :=
  a.anonymous || a.obfuscation || a.anonymityEnhancingCoins

/-- Art. 79(3): status of a bearer share. -/
inductive BearerStatus where
  /-- Lawfully held (listed or intermediated company, or before the deadline). -/
  | lawful
  /-- Converted, immobilised or deposited in time. -/
  | converted
  /-- Voting and distribution rights suspended. -/
  | rightsSuspended
  /-- Cancelled, with a share capital decrease. -/
  | cancelled
  deriving DecidableEq, Repr

/-- Art. 79(3): deadline for conversion, immobilisation or deposit. -/
def bearerDeadline : Date := ⟨2029, 7, 10⟩

/-- Art. 79(3): deadline after which unconverted shares are cancelled. -/
def bearerCancellation : Date := ⟨2030, 7, 10⟩

/-- Art. 79(3): status on day `d` of an existing bearer share; `listedOrIntermediated` for the
    exception, `convertedOn` for the date of conversion, immobilisation or deposit. -/
def bearerStatus (d : Date) (listedOrIntermediated : Bool) (convertedOn : Option Date) :
    BearerStatus :=
  if listedOrIntermediated then .lawful
  else
    match convertedOn with
    | some c =>
      if c ≤ d && c ≤ bearerCancellation then .converted
      else if d ≤ bearerDeadline then .lawful
      else if d ≤ bearerCancellation then .rightsSuspended
      else .cancelled
    | none =>
      if d ≤ bearerDeadline then .lawful
      else if d ≤ bearerCancellation then .rightsSuspended
      else .cancelled

/-- Art. 79(3): listed or intermediated companies keep their bearer shares. -/
theorem listed_lawful (d : Date) (c : Option Date) : bearerStatus d true c = .lawful := rfl

/-- Art. 79(3): unconverted shares are cancelled after 10 July 2030. -/
theorem cancelled_after (d : Date) (h : bearerCancellation < d) :
    bearerStatus d false none = .cancelled := by
  have h1 : bearerCancellation.toDays < d.toDays := h
  have e : bearerDeadline.toDays < bearerCancellation.toDays := by decide
  have n1 : ¬ d ≤ bearerDeadline := by
    intro h'; have : d.toDays ≤ bearerDeadline.toDays := h'; omega
  have n2 : ¬ d ≤ bearerCancellation := by
    intro h'; have : d.toDays ≤ bearerCancellation.toDays := h'; omega
  simp [bearerStatus, n1, n2]

/-! ## Art. 80: limits to large cash payments -/

/-- Art. 80: a cash payment for goods or services. Amounts in cents. -/
structure CashPayment where
  /-- Art. 80(1): the single operation or the operations which appear to be linked. -/
  linked : List Nat
  /-- Art. 80(4)(a): between natural persons not acting in a professional capacity. -/
  betweenPrivatePersons : Bool := false
  /-- Art. 80(4)(b): at the premises of a credit institution, e-money issuer or payment service
      provider. -/
  atInstitutionPremises : Bool := false
  deriving DecidableEq, Repr

/-- Art. 80(1) to (3): the applicable limit, EUR 10 000 or a lower national limit. -/
def cashLimit (nationalLimit : Option Nat) : Nat :=
  match nationalLimit with
  | some l => min l (eur 10000)
  | none => eur 10000

/-- Art. 80(1), (4) and (7): the cash payment is allowed. -/
def cashAllowed (nationalLimit : Option Nat) (forceMajeure : Bool) (p : CashPayment) : Bool :=
  p.betweenPrivatePersons || p.atInstitutionPremises || forceMajeure ||
    decide (p.linked.sum ≤ cashLimit nationalLimit)

/-- Art. 80(4), second subparagraph: payments or deposits at the premises above the limit are
    reported to the FIU. -/
def premisesReport (nationalLimit : Option Nat) (p : CashPayment) : Bool :=
  p.atInstitutionPremises && decide (cashLimit nationalLimit < p.linked.sum)

/-- Art. 80(2), (3): a national limit can only lower the Union limit. -/
theorem cashLimit_le (n : Option Nat) : cashLimit n ≤ eur 10000 := by
  cases n <;> simp [cashLimit, Nat.min_le_right]

/-- Art. 80(1): splitting a payment into linked operations does not avoid the limit. -/
theorem cash_linked (n : Option Nat) (f : Bool) (a b : Nat) :
    cashAllowed n f ⟨[a, b], false, false⟩ = cashAllowed n f ⟨[a + b], false, false⟩ :=
  rfl

/-- Art. 80: a professional payment above EUR 10 000 is never allowed outside force majeure and
    the premises of institutions. -/
theorem cash_above_union (n : Option Nat) (l : List Nat) (h : eur 10000 < l.sum) :
    cashAllowed n false ⟨l, false, false⟩ = false := by
  have := cashLimit_le n
  simp only [cashAllowed, Bool.false_or, decide_eq_false_iff_not, Nat.not_le]
  omega

/-- Art. 80(1) to (3): the limit agrees with the AMLD module's AMLR comparison (whole euros
    there). -/
theorem cash_agrees_AMLD (a : Nat) (n : Option Nat) :
    cashAllowed (n.map eur) false ⟨[eur a], false, false⟩ = AMLD.amlrCashPaymentAllowed a n := by
  cases n with
  | none =>
    show decide (eur a + 0 ≤ eur 10000) = decide (a ≤ min 10000 10000)
    unfold eur
    by_cases h : a ≤ 10000
    · have h1 : a * 100 + 0 ≤ 10000 * 100 := by omega
      have h2 : a ≤ min 10000 10000 := by omega
      rw [decide_eq_true h1, decide_eq_true h2]
    · have h1 : ¬ a * 100 + 0 ≤ 10000 * 100 := by omega
      have h2 : ¬ a ≤ min 10000 10000 := by omega
      rw [decide_eq_false h1, decide_eq_false h2]
  | some l =>
    show decide (eur a + 0 ≤ min (eur l) (eur 10000)) = decide (a ≤ min 10000 l)
    unfold eur
    by_cases h : a ≤ min 10000 l
    · have h1 : a * 100 + 0 ≤ min (l * 100) (10000 * 100) := by omega
      rw [decide_eq_true h1, decide_eq_true h]
    · have h1 : ¬ a * 100 + 0 ≤ min (l * 100) (10000 * 100) := by omega
      rw [decide_eq_false h1, decide_eq_false h]

/-- Non-vacuity: a realistic case where the Regulation applies, full CDD is due and a cash
    payment is refused (Arts. 3, 19, 80 and 90). -/
theorem nonvacuity :
    appliesTo ⟨2027, 9, 1⟩ (.financialInstitution .casp) = true ∧
    cddLevel .casp none none false { occasional := some ⟨[eur 1200], false, false, false⟩ } =
      .full ∧
    cashAllowed none false ⟨[eur 12000], false, false⟩ = false := by decide

end EuLaw.Finance.AMLR
