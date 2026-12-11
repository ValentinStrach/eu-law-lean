import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.SolvencyII

/-!
# IORP II: Directive (EU) 2016/2341 (partial)

Directive (EU) 2016/2341 of the European Parliament and of the Council of 14 December 2016 on
the activities and supervision of institutions for occupational retirement provision (IORPs)
(recast), OJ L 354, 23.12.2016, p. 37, ELI http://data.europa.eu/eli/dir/2016/2341/oj.

## Version used

Consolidated version 02016L2341-20250117 (CELLAR). Its header lists M1 Directive (EU) 2022/2556
(DORA package: Art. 21(5) now refers to Regulation (EU) 2022/2554 for network and information
systems) and M2 Directive (EU) 2023/2864 (ESAP: new Art. 63a). These are the only amending acts
CELLAR records, and both predate the consolidation, so the text consolidated on 17 January 2025
is the text applicable on 11 December 2026. Pending proposals were not checked against their
text; none is modelled.

## Checked figures and rules

* Art. 2(1) and (2): the Directive applies to IORPs; it does not apply to institutions operating
  social security schemes under Regulations 883/2004 and 987/2009, institutions covered by the
  UCITS, Solvency II, AIFM, CRD and MiFID II Directives, pay-as-you-go institutions,
  institutions where employees have no legal rights to benefits and the sponsor can redeem the
  assets at any time (a conjunction), and book-reserve schemes.
* Art. 3: an IORP that also operates compulsory social security schemes is covered for its
  non-compulsory business only; the two are ring-fenced, with no transfer either way.
* Art. 4: a home Member State may apply Arts. 9 to 14, 19 to 22, 23(1) and (2) and 24 to 58 to
  the occupational retirement provision business of life insurers; Solvency II Arts. 76 to 86,
  132, 134(2), 173, 185(5), (7), (8) and 209 then do not apply to that business.
* Art. 5, first paragraph: a Member State may disapply the Directive, in whole or in part, to
  IORPs whose schemes have less than 100 members in total, except Arts. 32 to 35; such IORPs may
  apply it voluntarily; Art. 11 only if all other provisions apply; Art. 19(1) and Art. 21(1)
  and (2) apply in any case above 15 members. Second paragraph: statutory schemes guaranteed by a
  public authority, optional application of Arts. 1 to 8, 19 and 32 to 35.
* Art. 6(1): definition of an IORP (funded, separate from the sponsor, retirement benefits in an
  occupational context, agreement or contract); Art. 6(10), (11), (19) and Art. 9(1): home and
  host Member State, cross-border activity.
* Art. 11: prior authorisation (11(2)); notification content (11(3)); home authority
  communicates within three months of receiving all the information, or issues a reasoned
  decision within the same three months (11(4), (5)); host authority informs within six weeks
  (11(7)); the IORP may start on the communication or on expiry of the six weeks (11(8));
  host measures after persistent breaches (11(11)).
* Art. 12: transfers; costs not borne by remaining or incumbent members (12(2)); prior approval
  by a majority of the members and a majority of the beneficiaries concerned, or of their
  representatives, majority defined by national law, and by the sponsor where applicable
  (12(3)); application content (12(5)); decision within three months of receipt (12(4), (10));
  assessments (12(7), (8)); transferring authority within eight weeks (12(9)); information within
  two weeks, a further four weeks and one week (12(11)); start of operation (12(12)).
  There is no two-month period in Arts. 11 and 12.
* Art. 13(3): technical provisions calculated every year, or every three years with a
  certification or report of adjustments where the home Member State allows it; Art. 13(4)(b):
  interest rate bases.
* Art. 14(1) and (2): assets covering technical provisions at all times; temporary shortfall
  only with a recovery plan where the Member State allows it; Art. 14(3): fully funded at all
  times in the event of cross-border activity.
* Art. 15(1): regulatory own funds where the IORP itself, and not the sponsor, underwrites
  biometric risk or guarantees an investment performance or a level of benefits; Art. 15(2):
  minimum by Arts. 16 to 18. The text has no minimum guarantee fund.
* Art. 16: available solvency margin; own shares deducted (16(2)); hybrid items up to 50 % of
  the lesser of the available and the required margin, of which at most 25 % fixed-maturity
  subordinated loans or fixed-term cumulative preferential shares (16(3)(a), (b)); subordinated
  loans with a fixed maturity of at least five years (16(3), second subparagraph, (ii));
  one month notice for payments to mutual members (16(2)(a)(ii)); Zillmer difference capped at
  3,5 %, half of the unpaid capital once 25 % is paid up, up to 50 % (16(4)).
* Art. 17(2): 4 % of the gross mathematical provisions times the retention ratio of the previous
  year, at least 85 %; 0,3 % of the non-negative capital at risk (0,1 % for temporary death
  assurance up to three years, 0,15 % above three and up to five years) times the retention
  ratio, at least 50 %; Art. 17(3): supplementary insurances by Art. 18; 17(4): 4 % for capital
  redemption; 17(5): 1 % of assets for tontines; 17(6): linked business 4 %, 1 %, 25 % of net
  administrative expenses, 0,3 %.
* Art. 18 (only through Art. 17(3)): premium basis 18 % up to EUR 50 000 000 and 16 % above;
  claims basis, one third of three years, 26 % up to EUR 35 000 000 and 23 % above; each times
  the retention ratio of three years, at least 50 %; the higher of the two; 18(5) floor from the
  previous year times the ratio of claims outstanding, at most 1.
* Art. 19(1)(g): at most 5 % of the portfolio in the sponsoring undertaking and 10 % in its
  group; optional exemption for government bonds; Art. 19(3): no borrowing or guarantees, save
  temporary borrowing for liquidity if authorised; Art. 19(6)(a): national rules may not
  prevent investing up to 70 % in shares, equity-like securities and corporate bonds traded on
  regulated markets, MTFs or OTFs (lower limit not below 35 % for IORPs providing a long-term
  interest rate guarantee, if prudentially justified); 19(6)(b): up to 30 % currency mismatch;
  19(8): no additional host investment rules.
* Art. 21(3): written policies reviewed at least every three years; Art. 21(6): at least two
  persons effectively running the IORP, one if the competent authority so allows on a reasoned
  assessment. Art. 22(6): documents presented within three months of issue. Art. 23(3)(f):
  remuneration policy reviewed at least every three years.
* Art. 24: risk-management, internal audit and, where applicable, actuarial key functions; a
  holder may cumulate functions except internal audit; separation from the sponsor's similar
  function, unless allowed and conflicts explained; duty to inform the authority (24(5)).
  Art. 25(2): areas of the risk-management system. Art. 27: actuarial function where the IORP
  itself provides biometric cover or a guarantee; at least one independent person.
  Art. 28(1): own-risk assessment at least every three years or without delay after a
  significant change. Art. 30: statement of investment policy principles reviewed at least
  every three years. Art. 31(6): outsourcing of key functions notified before the agreement
  enters into force.
* Art. 36(1): prospective members Art. 41; members Arts. 37 to 40, 42 and 44; beneficiaries
  Arts. 37, 43 and 44; Art. 36(2): quality of information, free of charge.
* Art. 37: general information; past performance for at least five years or all years of
  operation (37(1)(g), also Art. 41(2)); costs for schemes without a given level of benefits.
* Arts. 38 to 40: Pension Benefit Statement, title, reference date, at least annually, paper
  copy on request, content (a) to (h), contributions and costs over at least the last 12 months,
  best estimate and unfavourable scenarios when projections use economic scenarios.
* Arts. 41 to 44: prospective members (before joining, or promptly after automatic enrolment),
  pre-retirement information, beneficiaries informed of a benefit reduction without delay after
  the final decision and three months before it is implemented, information on request.
* Art. 48(6): restriction of the free disposal of assets for insufficient technical provisions
  or assets, or missing regulatory own funds.
* Art. 63a: ESAP from 10 January 2030 for the information made public under Arts. 23(2), 29 and
  30, collection body designated by 9 January 2030.
* Art. 64: transposition by 13 January 2019; Art. 65: Directive 2003/41/EC repealed with effect
  from 13 January 2019; Art. 66: entry into force on the twentieth day following publication
  (OJ of 23 December 2016), so on 12 January 2017.

## Assumptions

* Art. 2(2)(a) and Art. 3: scope is decided per business line; the compulsory social security
  line is never covered, the non-compulsory line is covered if the institution is an IORP and
  no other exclusion applies.
* Art. 5: voluntary application means application of the whole Directive, which also opens
  Art. 11.
* Art. 11(8) and 12(12): "on expiry" of a period is read as the day after its last day, the
  last day being computed under Regulation 1182/71.
* Art. 12(3)(a): the majority rule is a parameter (national law); with no beneficiaries (or no
  members) concerned, that group's approval is taken as given.
* Art. 12(11), second subparagraph: the "further four weeks" run from the day the transferring
  authority is informed of the decision. Art. 12(12): the fallback start exists only in the
  cross-border chain, where the one-week period of the third subparagraph runs; a refusal
  received means no start.
* Art. 15(1): "itself, and not the sponsoring undertaking" qualifies the three triggers; the
  same reading is used for Art. 27(1) ("itself provides"); Art. 13(2) has no such qualifier.
* Art. 16(3) and (4): the caps "of the lesser of the available and the required solvency
  margin" would be circular; the available margin used for the caps is the margin from the
  Art. 16(2) items less own shares. "25 % of which" is read as 25 % of that lesser amount. The
  caps of 16(3) and 16(4)(c) are separate.
* Arts. 17 and 18: ratios are inputs (numerator and denominator) for the periods the text names;
  a zero denominator gives a ratio of 100 %; ratios are capped at 100 %; amounts are rounded down
  to the cent. Art. 17(4) and 17(6)(a), (d) use the retention ratios of 17(2)(a) and (b)
  ("calculated in compliance with paragraph 2").
* Art. 19(1)(g): the group figure includes the sponsor; where several undertakings sponsor the
  IORP, the second subparagraph (prudence and diversification) replaces both numeric limits.
* Arts. 21(3), 23(3)(f), 28(1), 30 and 38(3): "at least every three years" and "at least
  annually" are counted in calendar months from the last review or statement, without the
  Regulation 1182/71 extension.
* Art. 41(3) "promptly" and Art. 43(2) "without delay" are parameters in days.

Not modelled: Arts. 7, 8, 10, 20, 26, 29, 32 to 35 beyond what is cited, Title V on prudential
supervision (Arts. 45 to 62) except Art. 48(6), the content of the own-risk assessment, Art. 63
and Annexes.
-/

namespace EuLaw.Finance.IORP

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)
open EuLaw.Finance.SolvencyII (eur pct)

/-! ## Dates (Arts. 63a, 64, 65 and 66) -/

/-- Art. 66: publication in the Official Journal (OJ L 354, 23.12.2016). -/
def publication : Date := ⟨2016, 12, 23⟩

/-- Art. 66: entry into force on the twentieth day following that of publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 66: the Directive entered into force on 12 January 2017. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2017, 1, 12⟩ := by decide

/-- Art. 64(1): transposition deadline, 13 January 2019. -/
def transposition : Date := ⟨2019, 1, 13⟩

/-- Art. 65: Directive 2003/41/EC is repealed with effect from 13 January 2019. -/
def repeal2003_41 : Date := ⟨2019, 1, 13⟩

/-- Art. 65: the IORP Directive governing a date. -/
inductive Regime where
  | dir2003_41
  | dir2016_2341
  deriving DecidableEq, Repr

/-- Art. 65: Directive 2003/41/EC before 13 January 2019, this Directive from that date. -/
def regimeOn (d : Date) : Regime := if repeal2003_41 ≤ d then .dir2016_2341 else .dir2003_41

/-- Arts. 64 to 66: entry into force came before the transposition deadline. -/
theorem entryIntoForce_before_transposition : entryIntoForceDate < transposition := by decide

/-- Art. 63a(1) and (4): ESAP submission applies from 10 January 2030. -/
def esapStart : Date := ⟨2030, 1, 10⟩

/-- Art. 63a(3): Member States designate a collection body by 9 January 2030. -/
def collectionBodyDeadline : Date := ⟨2030, 1, 9⟩

/-- Art. 63a(3) and (1): the collection body is designated before ESAP submission starts. -/
theorem collectionBody_before_esap : collectionBodyDeadline < esapStart := by decide

/-- Art. 63a(1): articles under which public information is also submitted to ESAP
    (Art. 23(2), Art. 29 and Art. 30). -/
def esapArticles : List Nat := [23, 29, 30]

/-- Art. 63a(1): whether information made public under article `art` on date `d` must also be
    submitted to the collection body. -/
def esapSubmissionRequired (d : Date) (art : Nat) : Bool :=
  decide (esapStart ≤ d) && esapArticles.contains art

/-- Art. 63a(1): no ESAP submission is required on 11 December 2026. -/
theorem esap_not_required_2026 (art : Nat) :
    esapSubmissionRequired ⟨2026, 12, 11⟩ art = false := by
  simp only [esapSubmissionRequired]
  have : decide (esapStart ≤ (⟨2026, 12, 11⟩ : Date)) = false := by decide
  rw [this, Bool.false_and]

/-! ## Scope (Arts. 2 to 6 and 9) -/

/-- Art. 6(1): the elements of the definition of an IORP. -/
structure Institution where
  /-- Operating on a funded basis. -/
  fundedBasis : Bool
  /-- Established separately from any sponsoring undertaking or trade. -/
  separateFromSponsor : Bool
  /-- Purpose of providing retirement benefits in the context of an occupational activity. -/
  occupationalRetirement : Bool
  /-- On the basis of an agreement or contract (Art. 6(1)(a) or (b)). -/
  agreementBasis : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the institution is an IORP. -/
def Institution.isIORP (i : Institution) : Bool :=
  i.fundedBasis && i.separateFromSponsor && i.occupationalRetirement && i.agreementBasis

/-- Art. 2(2): facts relevant to the exclusions. -/
structure ScopeFacts where
  /-- Art. 2(2)(a): institution operating social security schemes (Regs 883/2004, 987/2009). -/
  socialSecurityInstitution : Bool
  /-- Art. 2(2)(b): covered by Directive 2009/65, 2009/138, 2011/61, 2013/36 or 2014/65. -/
  otherSectoralDirective : Bool
  /-- Art. 2(2)(c): pay-as-you-go basis. -/
  payAsYouGo : Bool
  /-- Art. 2(2)(d): employees have no legal rights to benefits. -/
  noLegalRights : Bool
  /-- Art. 2(2)(d): the sponsor can redeem the assets at any time. -/
  sponsorCanRedeem : Bool
  /-- Art. 2(2)(e): book-reserve scheme of a company. -/
  bookReserve : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): some exclusion applies; point (d) needs both of its conditions. -/
def excluded (f : ScopeFacts) : Bool :=
  f.socialSecurityInstitution || f.otherSectoralDirective || f.payAsYouGo ||
    (f.noLegalRights && f.sponsorCanRedeem) || f.bookReserve

/-- Art. 2(1) and (2): the Directive applies to the institution. -/
def inScope (i : Institution) (f : ScopeFacts) : Bool := i.isIORP && !excluded f

/-- Art. 3: business lines of an IORP that also operates compulsory social security schemes. -/
inductive BusinessLine where
  | compulsorySocialSecurity
  | nonCompulsoryOccupational
  deriving DecidableEq, Repr

/-- Art. 3: the Directive covers only the non-compulsory occupational business (the Art.
    2(2)(a) exclusion is the `socialSecurityInstitution` flag, false for such an IORP). -/
def lineCovered (i : Institution) (f : ScopeFacts) : BusinessLine → Bool
  | .compulsorySocialSecurity => false
  | .nonCompulsoryOccupational => inScope i f

/-- Art. 3: ring-fencing; no transfer of liabilities or assets between the two lines. -/
def ringFenceTransferAllowed (src dst : BusinessLine) : Bool := src == dst

/-- Art. 3: the compulsory social security line is never covered. -/
theorem compulsory_never_covered (i : Institution) (f : ScopeFacts) :
    lineCovered i f .compulsorySocialSecurity = false := rfl

/-- Art. 2(2)(e): a book-reserve scheme is outside the Directive. -/
theorem bookReserve_excluded (i : Institution) (f : ScopeFacts) (h : f.bookReserve = true) :
    inScope i f = false := by
  simp [inScope, excluded, h]

/-- Art. 2(2)(d): the absence of legal rights alone does not exclude an institution. -/
theorem noLegalRights_alone_not_excluded :
    excluded ⟨false, false, false, true, false, false⟩ = false := by decide

/-- Art. 4, first paragraph: provisions a home Member State may apply to the occupational
    retirement provision business of a life insurer (`para` is the paragraph, if any). -/
def art4Applicable (a : Nat) (para : Option Nat) : Bool :=
  (decide (9 ≤ a) && decide (a ≤ 14)) || (decide (19 ≤ a) && decide (a ≤ 22)) ||
    (a == 23 && (para == some 1 || para == some 2)) || (decide (24 ≤ a) && decide (a ≤ 58))

/-- Art. 4, second paragraph: Solvency II provisions that then do not apply to that business. -/
def art4SolvencyIIDisapplied (a : Nat) (para : Option Nat) : Bool :=
  (decide (76 ≤ a) && decide (a ≤ 86)) || a == 132 || (a == 134 && para == some 2) || a == 173 ||
    (a == 185 && (para == some 5 || para == some 7 || para == some 8)) || a == 209

/-- Art. 5: an IORP whose schemes together have less than 100 members in total. -/
def isSmall (members : Nat) : Bool := decide (members < 100)

/-- Art. 5, first paragraph: provisions that apply to a small IORP whatever the national
    choice: Arts. 32 to 35, and Art. 19(1) and Art. 21(1) and (2) above 15 members. -/
def mandatoryForSmall (members a : Nat) (para : Option Nat) : Bool :=
  (decide (32 ≤ a) && decide (a ≤ 35)) ||
    (decide (15 < members) &&
      ((a == 19 && para == some 1) || (a == 21 && (para == some 1 || para == some 2))))

/-- Art. 5, first paragraph: the national choice for small IORPs and the IORP's election. -/
structure SmallIORPRegime where
  /-- The Member State chose not to apply this provision (article, paragraph). -/
  disapplied : Nat → Option Nat → Bool
  /-- The IORP applies the Directive on a voluntary basis. -/
  voluntary : Bool

/-- Art. 5, first paragraph: whether a provision applies to an IORP with `members` members. -/
def applies (members : Nat) (r : SmallIORPRegime) (a : Nat) (para : Option Nat) : Bool :=
  !isSmall members || r.voluntary || mandatoryForSmall members a para || !r.disapplied a para

/-- Art. 5, first paragraph: Art. 11 may be applied to a small IORP only if all the other
    provisions apply. -/
def crossBorderOpen (members : Nat) (r : SmallIORPRegime) (allOthersApply : Bool) : Bool :=
  !isSmall members || r.voluntary || allOthersApply

/-- Art. 5, second paragraph: provisions a Member State may apply to statutory schemes
    guaranteed by a public authority (Arts. 1 to 8, 19, 32 to 35). -/
def statutoryOptional (a : Nat) : Bool :=
  (decide (1 ≤ a) && decide (a ≤ 8)) || a == 19 || (decide (32 ≤ a) && decide (a ≤ 35))

/-- Art. 5: at 100 members or more every provision applies. -/
theorem applies_of_not_small {m : Nat} (h : 100 ≤ m) (r : SmallIORPRegime) (a : Nat)
    (para : Option Nat) : applies m r a para = true := by
  have h' : ¬ m < 100 := by omega
  simp [applies, isSmall, h']

/-- Art. 5: Arts. 32 to 35 always apply. -/
theorem applies_depositary (m : Nat) (r : SmallIORPRegime) {a : Nat} (h1 : 32 ≤ a)
    (h2 : a ≤ 35) (para : Option Nat) : applies m r a para = true := by
  simp [applies, mandatoryForSmall, h1, h2]

/-- Art. 5: Art. 19(1) applies to every IORP above 15 members. -/
theorem applies_19_1 {m : Nat} (h : 15 < m) (r : SmallIORPRegime) :
    applies m r 19 (some 1) = true := by
  simp [applies, mandatoryForSmall, h]

/-- Art. 5: counterexample; with exactly 15 members, Art. 19(1) may be disapplied. -/
theorem art19_1_disapplicable_at_15 :
    applies 15 ⟨fun _ _ => true, false⟩ 19 (some 1) = false := by decide

/-- Art. 6(10), (11) and (19), Art. 9(1): a pension scheme operated by an IORP; Member States
    are numbered. -/
structure Scheme where
  /-- Art. 6(10), Art. 9(1): Member State of registration and of the main administration. -/
  home : Nat
  /-- Art. 6(11): Member State whose social and labour law governs the scheme. -/
  host : Nat
  deriving DecidableEq, Repr

/-- Art. 6(19): cross-border activity. -/
def Scheme.isCrossBorder (s : Scheme) : Bool := s.home != s.host

/-! ## Cross-border activity (Art. 11) -/

/-- Art. 11(3): the notification of the intention to carry out cross-border activity. -/
structure Notification where
  /-- Art. 11(3)(a): host Member States. -/
  hostMemberStates : List Nat
  /-- Art. 11(3)(b): name and main administration of the sponsoring undertaking. -/
  sponsorDetails : Bool
  /-- Art. 11(3)(c): main characteristics of the pension scheme. -/
  schemeCharacteristics : Bool
  deriving DecidableEq, Repr

/-- Art. 11(3): the notification contains all the information. -/
def Notification.complete (n : Notification) : Bool :=
  !n.hostMemberStates.isEmpty && n.sponsorDetails && n.schemeCharacteristics

/-- Art. 11(4) and (5): last day for the home authority to communicate the information to the
    host authority, or to give its reasoned decision, three months from receipt of all the
    information. -/
def homeAuthorityDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.months 3)

/-- Art. 11(4): outcome of the home authority's assessment. -/
inductive HomeDecision where
  | communicate
  | reasonedRefusal
  deriving DecidableEq, Repr

/-- Art. 11(4): the home authority refuses only if the administrative structure, the financial
    situation, or the repute, qualifications or experience of the persons running the IORP are
    not compatible with the proposed activity. -/
def homeDecision (adminOk financialOk personsOk : Bool) : HomeDecision :=
  if adminOk && financialOk && personsOk then .communicate else .reasonedRefusal

/-- Art. 11(7): last day for the host authority to inform the home authority, six weeks from
    its receipt of the information. -/
def hostAuthorityDeadline (hol : List Date) (hostReceived : Date) : Date :=
  periodEndDate hol hostReceived (.weeks 6)

/-- Art. 11(8): expiry of the six-week period, the day after its last day. -/
def startExpiry (hol : List Date) (hostReceived : Date) : Date :=
  (hostAuthorityDeadline hol hostReceived).addDays 1

/-- Art. 11(8): the first day the IORP may start, on receipt of the communication or on expiry
    of the six-week period, whichever comes first. -/
def earliestStart (hol : List Date) (hostReceived : Date) (communication : Option Date) : Date :=
  match communication with
  | some c => if c ≤ startExpiry hol hostReceived then c else startExpiry hol hostReceived
  | none => startExpiry hol hostReceived

/-- Art. 11(8): the IORP never waits beyond the expiry of the six weeks. -/
theorem earliestStart_le_expiry (hol : List Date) (r : Date) (c : Option Date) :
    earliestStart hol r c ≤ startExpiry hol r := by
  unfold earliestStart
  cases c with
  | none => exact Nat.le_refl _
  | some c =>
    dsimp only
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 11(2) to (8): a cross-border case. -/
structure CrossBorderCase where
  /-- Art. 11(2): prior authorisation by the home authority. -/
  authorised : Bool
  /-- Art. 11(4): the home authority's outcome. -/
  decision : HomeDecision
  /-- Art. 11(7): day the host authority received the information. -/
  hostReceived : Date
  /-- Art. 11(7) and (8): day the IORP received the host requirements, if any. -/
  communication : Option Date
  deriving DecidableEq, Repr

/-- Arts. 11(2), (4) and (8): the IORP may carry out the cross-border activity on day `d`. -/
def mayOperateCrossBorder (hol : List Date) (c : CrossBorderCase) (d : Date) : Bool :=
  c.authorised && c.decision == .communicate &&
    decide (earliestStart hol c.hostReceived c.communication ≤ d)

/-- Art. 11(11): the host authority may itself take measures, after informing the home
    authority, if the IORP persists in breaching host requirements despite the home measures or
    because measures are lacking. -/
def hostMayAct (persistentBreach homeMeasuresTakenOrLacking homeInformed : Bool) : Bool :=
  persistentBreach && homeMeasuresTakenOrLacking && homeInformed

/-! ## Cross-border transfers (Art. 12) -/

/-- Art. 12(3)(a): a majority rule of national law (votes in favour, persons concerned). -/
abbrev MajorityRule := Nat → Nat → Bool

/-- Art. 12(3)(a): a simple majority, one rule national law may adopt. -/
def simpleMajority : MajorityRule := fun yes total => decide (total < 2 * yes)

/-- Art. 12(3)(a): a group approves; a group with nobody concerned does not block. -/
def groupApproves (rule : MajorityRule) (yes total : Nat) : Bool := total == 0 || rule yes total

/-- Art. 12(3): the prior approval of a transfer. -/
structure TransferApproval where
  /-- Members concerned. -/
  membersConcerned : Nat
  /-- Members in favour. -/
  membersInFavour : Nat
  /-- Beneficiaries concerned. -/
  beneficiariesConcerned : Nat
  /-- Beneficiaries in favour. -/
  beneficiariesInFavour : Nat
  /-- Approval is given through representatives, where applicable. -/
  viaRepresentatives : Bool
  /-- A majority of the representatives approves. -/
  representativesApprove : Bool
  /-- Art. 12(3)(b): a sponsoring undertaking's approval is applicable. -/
  sponsorApplicable : Bool
  /-- The sponsoring undertaking approves. -/
  sponsorApproves : Bool
  deriving DecidableEq, Repr

/-- Art. 12(3): a majority of the members and a majority of the beneficiaries concerned (or of
    their representatives), and the sponsor where applicable. -/
def transferApproved (rule : MajorityRule) (a : TransferApproval) : Bool :=
  (if a.viaRepresentatives then a.representativesApprove
   else groupApproves rule a.membersInFavour a.membersConcerned &&
     groupApproves rule a.beneficiariesInFavour a.beneficiariesConcerned) &&
  (!a.sponsorApplicable || a.sponsorApproves)

/-- Art. 12(3)(b): an approved transfer has the sponsor's approval where applicable. -/
theorem transferApproved_sponsor {rule : MajorityRule} {a : TransferApproval}
    (h : transferApproved rule a = true) : (!a.sponsorApplicable || a.sponsorApproves) = true := by
  unfold transferApproved at h
  simp only [Bool.and_eq_true] at h
  exact h.2

/-- Art. 12(3)(a): more votes in favour never turn a simple majority into a rejection. -/
theorem simpleMajority_mono {y y' t : Nat} (h : simpleMajority y t = true) (hy : y ≤ y') :
    simpleMajority y' t = true := by
  simp only [simpleMajority, decide_eq_true_eq] at *
  omega

/-- Art. 12(3)(a): counterexample; unanimous members do not suffice without the beneficiaries. -/
theorem members_alone_insufficient :
    transferApproved simpleMajority ⟨100, 100, 40, 10, false, false, false, false⟩ = false := by
  decide

/-- Art. 12(5): the content of the application for authorisation. -/
structure TransferApplication where
  /-- (a) written agreement between the IORPs. -/
  writtenAgreement : Bool
  /-- (b) main characteristics of the scheme. -/
  schemeDescription : Bool
  /-- (c) liabilities, technical provisions and assets to be transferred. -/
  transferDescription : Bool
  /-- (d) names, main administrations and Member States of both IORPs. -/
  iorpDetails : Bool
  /-- (e) name and main administration of the sponsoring undertaking. -/
  sponsorDetails : Bool
  /-- (f) evidence of the prior approval under Art. 12(3). -/
  approvalEvidence : Bool
  /-- (g) Member States whose social and labour law applies, where applicable. -/
  socialLabourLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 12(5) and 12(7)(a): the application is complete. -/
def TransferApplication.complete (t : TransferApplication) : Bool :=
  t.writtenAgreement && t.schemeDescription && t.transferDescription && t.iorpDetails &&
    t.sponsorDetails && t.approvalEvidence && t.socialLabourLaw

/-- Arts. 13 and 14: assets and technical provisions, in cents. -/
structure FundingPosition where
  /-- Assets covering the technical provisions. -/
  assets : Nat
  /-- Technical provisions. -/
  technicalProvisions : Nat
  deriving DecidableEq, Repr

/-- Art. 14(1) and (3), Art. 12(7)(d): the technical provisions are fully funded. -/
def fullyFunded (p : FundingPosition) : Bool := decide (p.technicalProvisions ≤ p.assets)

/-- Art. 14: funding ratio in basis points (10 000 if there are no technical provisions). -/
def fundingRatioBp (p : FundingPosition) : Nat :=
  if p.technicalProvisions = 0 then 10000 else p.assets * 10000 / p.technicalProvisions

/-- Art. 12(7): the receiving authority's assessment. -/
structure ReceivingAssessment where
  /-- (b) administrative structure, financial situation and persons compatible. -/
  compatible : Bool
  /-- (c) long-term interests of the receiving IORP's members and of the transferred part. -/
  interestsProtected : Bool
  /-- (d) the receiving IORP's position at the date of the transfer. -/
  receivingPosition : FundingPosition
  /-- (e) assets transferred sufficient under the receiving home rules. -/
  assetsSufficient : Bool
  deriving DecidableEq, Repr

/-- Art. 12(7): the receiving authority's conditions; (d) only where the transfer results in
    a cross-border activity. -/
def receivingOk (app : TransferApplication) (crossBorder : Bool) (r : ReceivingAssessment) :
    Bool :=
  app.complete && r.compatible && r.interestsProtected &&
    (!crossBorder || fullyFunded r.receivingPosition) && r.assetsSufficient

/-- Art. 12(8)(b): every individual entitlement is at least the same after the transfer. -/
def entitlementsPreserved (before after : List Nat) : Bool :=
  before.length == after.length && (before.zip after).all (fun p => decide (p.1 ≤ p.2))

/-- Art. 12(8): the transferring authority's assessment. -/
structure TransferringAssessment where
  /-- (a) partial transfer. -/
  partialTransfer : Bool
  /-- (a) interests of the remaining members protected. -/
  remainingProtected : Bool
  /-- (b) entitlements before the transfer, per person. -/
  before : List Nat
  /-- (b) entitlements after the transfer, per person. -/
  after : List Nat
  /-- (c) assets sufficient under the transferring home rules. -/
  assetsSufficient : Bool
  deriving DecidableEq, Repr

/-- Art. 12(8): the transferring authority's conditions. -/
def transferringOk (t : TransferringAssessment) : Bool :=
  (!t.partialTransfer || t.remainingProtected) && entitlementsPreserved t.before t.after &&
    t.assetsSufficient

/-- Art. 12(2) to (8): the authorisation can be granted (approval, costs not borne by the
    remaining or incumbent members, both assessments). -/
def transferAuthorisable (rule : MajorityRule) (a : TransferApproval) (costsOnMembers : Bool)
    (app : TransferApplication) (crossBorder : Bool) (r : ReceivingAssessment)
    (t : TransferringAssessment) : Bool :=
  transferApproved rule a && !costsOnMembers && receivingOk app crossBorder r && transferringOk t

/-- Art. 12(4) and (10): the receiving authority decides within three months of receipt of
    the application. -/
def transferDecisionDeadline (hol : List Date) (applicationReceived : Date) : Date :=
  periodEndDate hol applicationReceived (.months 3)

/-- Art. 12(9): the transferring authority communicates its assessment within eight weeks of
    receipt of the forwarded application. -/
def assessmentDeadline (hol : List Date) (forwardedReceived : Date) : Date :=
  periodEndDate hol forwardedReceived (.weeks 8)

/-- Art. 12(11), first subparagraph: the decision is notified within two weeks. -/
def decisionNoticeDeadline (hol : List Date) (decision : Date) : Date :=
  periodEndDate hol decision (.weeks 2)

/-- Art. 12(11), second subparagraph: host requirements within a further four weeks. -/
def requirementsDeadline (hol : List Date) (informed : Date) : Date :=
  periodEndDate hol informed (.weeks 4)

/-- Art. 12(11), third subparagraph: relay to the receiving IORP within one week. -/
def relayDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.weeks 1)

/-- Art. 12(12): first day of operation of the transferred scheme. `decision` is the decision
    received by the receiving IORP (granted or not, and when); `relayReceipt` is the day the
    receiving authority received the host requirements in the cross-border chain. -/
def transferStart (hol : List Date) (decision : Option (Bool × Date)) (relayReceipt : Option Date) :
    Option Date :=
  match decision, relayReceipt with
  | some (false, _), _ => none
  | some (true, g), none => some g
  | some (true, g), some r =>
    let e := (relayDeadline hol r).addDays 1
    some (if g ≤ e then g else e)
  | none, some r => some ((relayDeadline hol r).addDays 1)
  | none, none => none

/-- Art. 12(9) and (4): a later forwarding never gives an earlier assessment deadline. -/
theorem assessmentDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : periodEnd hol a (.weeks 8) ≤ periodEnd hol b (.weeks 8) :=
  periodEnd_mono ha hb h hol _

/-! ## Technical provisions and funding (Arts. 13 and 14) -/

/-- Art. 13(3): maximum number of years between full calculations of technical provisions. -/
def calculationIntervalYears (memberStateAllowsTriennial certificationOrReport : Bool) : Nat :=
  if memberStateAllowsTriennial && certificationOrReport then 3 else 1

/-- Art. 13(4)(b): what the prudent maximum interest rates take into account. -/
inductive RateBasis where
  /-- (i) yield on the corresponding assets and projected returns. -/
  | assetYield
  /-- (ii) market yields of high-quality, government, ESM, EIB or EFSF bonds. -/
  | bondYields
  /-- (iii) a combination. -/
  | combination
  deriving DecidableEq, Repr

/-- Art. 14(2)(a): the recovery plan. -/
structure RecoveryPlan where
  /-- Concrete and realisable, with a timeline. -/
  concreteRealisable : Bool
  /-- Made available to members or approved by the competent authorities. -/
  availableOrApproved : Bool
  deriving DecidableEq, Repr

/-- Art. 14: compliance with the funding requirement; a shortfall is tolerated only where the
    Member State allows it, with a recovery plan, and never in cross-border activity. -/
def fundingCompliant (memberStateAllowsShortfall crossBorder : Bool) (plan : Option RecoveryPlan)
    (p : FundingPosition) : Bool :=
  fullyFunded p ||
    (!crossBorder && memberStateAllowsShortfall &&
      match plan with
      | some r => r.concreteRealisable && r.availableOrApproved
      | none => false)

/-- Art. 14(3): in cross-border activity, compliance means full funding. -/
theorem crossBorder_compliant_iff (ms : Bool) (plan : Option RecoveryPlan) (p : FundingPosition) :
    fundingCompliant ms true plan p = fullyFunded p := by
  simp [fundingCompliant]

/-- Art. 14(1): full funding is always compliant. -/
theorem compliant_of_fullyFunded (ms cb : Bool) (plan : Option RecoveryPlan) {p : FundingPosition}
    (h : fullyFunded p = true) : fundingCompliant ms cb plan p = true := by
  simp [fundingCompliant, h]

/-- Art. 14(2): non-vacuity; a domestic shortfall with a plan is tolerated. -/
theorem domestic_shortfall_tolerated :
    fundingCompliant true false (some ⟨true, true⟩) ⟨90, 100⟩ = true := by decide

/-! ## Regulatory own funds and solvency margin (Arts. 15 to 18) -/

/-- Arts. 13(2), 15(1) and 27(1): who bears which risk in a scheme. -/
structure RiskBearing where
  /-- Cover against biometric risks is provided. -/
  biometricCover : Bool
  /-- An investment performance is guaranteed. -/
  performanceGuarantee : Bool
  /-- A given level of benefits is guaranteed. -/
  benefitGuarantee : Bool
  /-- The IORP itself, and not the sponsoring undertaking, bears the cover or guarantee. -/
  iorpItself : Bool
  deriving DecidableEq, Repr

/-- Art. 13(2): sufficient technical provisions are required. -/
def sufficientTPRequired (r : RiskBearing) : Bool :=
  r.biometricCover || r.performanceGuarantee || r.benefitGuarantee

/-- Art. 15(1): regulatory own funds are required. -/
def ownFundsRequired (r : RiskBearing) : Bool := r.iorpItself && sufficientTPRequired r

/-- Art. 27(1): an actuarial function is required (same trigger as Art. 15(1)). -/
def actuarialFunctionRequired (r : RiskBearing) : Bool := ownFundsRequired r

/-- Arts. 13(2) and 15(1): own funds are required only where technical provisions are. -/
theorem tp_of_ownFunds {r : RiskBearing} (h : ownFundsRequired r = true) :
    sufficientTPRequired r = true := by
  unfold ownFundsRequired at h
  simp only [Bool.and_eq_true] at h
  exact h.2

/-- Art. 15(1): counterexample; a guarantee borne by the sponsor needs no own funds. -/
theorem sponsor_guarantee_no_ownFunds :
    ownFundsRequired ⟨false, false, true, false⟩ = false ∧
      sufficientTPRequired ⟨false, false, true, false⟩ = true := by decide

/-- Art. 16: items of the available solvency margin, in cents. -/
structure MarginItems where
  /-- Art. 16(2)(a) to (d): capital, reserves, profit brought forward, profit reserves, less
      intangible items. -/
  core : Nat
  /-- Art. 16(2), last subparagraph: own shares directly held. -/
  ownShares : Nat
  /-- Art. 16(3)(a): fixed-maturity subordinated loans and fixed-term cumulative preferential
      shares. -/
  fixedTermHybrids : Nat
  /-- Art. 16(3)(a): other cumulative preferential share capital and subordinated loans. -/
  otherHybrids : Nat
  /-- Art. 16(3)(b): securities with no specified maturity and other instruments. -/
  perpetualSecurities : Nat
  /-- Art. 16(4)(a): Zillmer difference. -/
  zillmerDifference : Nat
  /-- Art. 16(4), last subparagraph: sum of the differences between capital sums and
      mathematical provisions for policies where Zillmerising is possible. -/
  zillmerBase : Nat
  /-- Art. 16(4)(b): hidden net reserves, not exceptional. -/
  hiddenReserves : Nat
  /-- Art. 16(4)(c): subscribed share capital or initial fund. -/
  subscribedCapital : Nat
  /-- Art. 16(4)(c): paid-up part. -/
  paidUpCapital : Nat
  deriving DecidableEq, Repr

/-- Art. 16(2): the margin from the basic items, less own shares. -/
def basicMargin (m : MarginItems) : Nat := m.core - m.ownShares

/-- Art. 16(3): basis of the caps, the lesser of the (basic) available and the required margin. -/
def capBase (m : MarginItems) (required : Nat) : Nat := min (basicMargin m) required

/-- Art. 16(3)(a) and (b): eligible hybrid items; fixed-term items up to 25 %, all items up to
    50 % of the cap basis. -/
def hybridEligible (m : MarginItems) (required : Nat) : Nat :=
  min (min m.fixedTermHybrids (pct (capBase m required) 2500) + m.otherHybrids +
    m.perpetualSecurities) (capBase m required / 2)

/-- Art. 16(4)(c): half of the unpaid capital once 25 % is paid up, up to 50 % of the basis. -/
def unpaidCapitalEligible (m : MarginItems) (required : Nat) : Nat :=
  if m.subscribedCapital ≤ 4 * m.paidUpCapital then
    min ((m.subscribedCapital - m.paidUpCapital) / 2) (capBase m required / 2)
  else 0

/-- Art. 16(4)(a) and last subparagraph: the Zillmer difference, at most 3,5 % of its basis. -/
def zillmerEligible (m : MarginItems) : Nat := min m.zillmerDifference (pct m.zillmerBase 350)

/-- Art. 16(1) to (4): the available solvency margin; `memberStateOption` is the 16(3) option,
    `authorityAgrees` the 16(4) agreement. -/
def availableMargin (m : MarginItems) (required : Nat) (memberStateOption authorityAgrees : Bool) :
    Nat :=
  basicMargin m + (if memberStateOption then hybridEligible m required else 0) +
    (if authorityAgrees then zillmerEligible m + m.hiddenReserves + unpaidCapitalEligible m required
     else 0)

/-- Art. 16: the optional items never reduce the margin. -/
theorem basic_le_available (m : MarginItems) (req : Nat) (o a : Bool) :
    basicMargin m ≤ availableMargin m req o a := by
  unfold availableMargin
  exact Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)

/-- Art. 16(3): hybrid items never exceed half of the cap basis. -/
theorem hybrid_le_half (m : MarginItems) (req : Nat) :
    hybridEligible m req ≤ capBase m req / 2 := Nat.min_le_right _ _

/-- Art. 16(3), second subparagraph, (i) and (ii): a subordinated loan counts only if fully
    paid up and, with a fixed maturity, of an original maturity of at least five years. -/
def subLoanEligible (fullyPaid fixedMaturity : Bool) (originalMaturityYears : Nat) : Bool :=
  fullyPaid && (!fixedMaturity || decide (5 ≤ originalMaturityYears))

/-- Art. 16(2)(a)(ii): payments to members of a mutual from their accounts are notified at least
    one month in advance. -/
def mutualPaymentNoticeOk (notified payment : Date) : Bool := decide (notified.addMonths 1 ≤ payment)

/-- Arts. 17 and 18: a retention ratio in basis points, floored, capped at 100 %; 100 % if the
    denominator is zero. -/
def retentionBp (net gross floorBp : Nat) : Nat :=
  if gross = 0 then 10000 else max floorBp (min 10000 (net * 10000 / gross))

/-- Arts. 17 and 18: the floor of the retention ratio holds (for floors up to 100 %). -/
theorem floor_le_retentionBp (n g : Nat) {fl : Nat} (h : fl ≤ 10000) :
    fl ≤ retentionBp n g fl := by
  unfold retentionBp
  split
  · exact h
  · exact Nat.le_max_left _ _

/-- Art. 17(2)(a): first result, 4 % of the gross mathematical provisions times the ratio. -/
def art17First (mathematicalProvisions ratioBp : Nat) : Nat :=
  mathematicalProvisions * 400 * ratioBp / 100000000

/-- Art. 17(2)(a): with the 85 % floor, the first result is at least 3,4 % of the provisions. -/
theorem art17First_floor (mp r : Nat) (h : 8500 ≤ r) : mp * 340 / 10000 ≤ art17First mp r := by
  unfold art17First
  have h1 : mp * 400 * 8500 ≤ mp * 400 * r := Nat.mul_le_mul_left _ h
  have h2 : mp * 340 / 10000 = mp * 400 * 8500 / 100000000 := by omega
  rw [h2]
  exact Nat.div_le_div_right h1

/-- Art. 17(2)(a): the first result grows with the mathematical provisions. -/
theorem art17First_mono {a b : Nat} (r : Nat) (h : a ≤ b) : art17First a r ≤ art17First b r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h))

/-- Art. 17(2): figures of traditional life-type business, in cents. -/
structure LifeFigures where
  /-- Mathematical provisions, direct business and reinsurance acceptances, gross. -/
  mpGross : Nat
  /-- Previous financial year: mathematical provisions net of reinsurance cessions. -/
  mpNetPrev : Nat
  /-- Previous financial year: gross mathematical provisions. -/
  mpGrossPrev : Nat
  /-- Non-negative capital at risk, general case (0,3 %). -/
  carGeneral : Nat
  /-- Temporary death assurance up to three years (0,1 %). -/
  carTemp3 : Nat
  /-- Temporary death assurance above three and up to five years (0,15 %). -/
  carTemp5 : Nat
  /-- Previous financial year: capital at risk retained. -/
  carRetainedPrev : Nat
  /-- Previous financial year: capital at risk gross. -/
  carGrossPrev : Nat
  deriving DecidableEq, Repr

/-- Art. 17(2)(a): retention ratio of the mathematical provisions, at least 85 %. -/
def LifeFigures.mpRatio (f : LifeFigures) : Nat := retentionBp f.mpNetPrev f.mpGrossPrev 8500

/-- Art. 17(2)(b): retention ratio of the capital at risk, at least 50 %. -/
def LifeFigures.carRatio (f : LifeFigures) : Nat := retentionBp f.carRetainedPrev f.carGrossPrev 5000

/-- Art. 17(2)(b): second result. -/
def art17Second (f : LifeFigures) : Nat :=
  (f.carGeneral * 30 + f.carTemp3 * 10 + f.carTemp5 * 15) * f.carRatio / 100000000

/-- Art. 17(2): required solvency margin of life-type business. -/
def lifeRequired (f : LifeFigures) : Nat := art17First f.mpGross f.mpRatio + art17Second f

/-- Art. 17(6): linked business, in cents. -/
structure LinkedFigures where
  /-- (a) technical provisions where the IORP bears an investment risk. -/
  tpInvestmentRisk : Nat
  /-- (b) no investment risk, management expense allocation fixed for more than five years. -/
  tpExpensesFixed : Nat
  /-- (c) no investment risk, allocation not so fixed: net administrative expenses of the
      previous financial year. -/
  netAdminExpenses : Nat
  /-- (d) capital at risk where the IORP covers a death risk. -/
  deathCapitalAtRisk : Nat
  deriving DecidableEq, Repr

/-- Art. 17(6): required margin of linked business, with the ratios of Art. 17(2). -/
def linkedRequired (mpRatioBp carRatioBp : Nat) (l : LinkedFigures) : Nat :=
  art17First l.tpInvestmentRisk mpRatioBp + l.tpExpensesFixed * 100 * mpRatioBp / 100000000 +
    pct l.netAdminExpenses 2500 + l.deathCapitalAtRisk * 30 * carRatioBp / 100000000

/-- Art. 17(4): capital redemption operations, 4 % of the mathematical provisions as in 2(a). -/
def capitalRedemptionRequired (mp mpRatioBp : Nat) : Nat := art17First mp mpRatioBp

/-- Art. 17(5): tontine operations, 1 % of their assets. -/
def tontineRequired (assets : Nat) : Nat := pct assets 100

/-- Art. 18(3) and (4): a two-tier amount, `lowBp` up to `cap`, `highBp` above. -/
def tiered (x cap lowBp highBp : Nat) : Nat := pct (min x cap) lowBp + pct (x - cap) highBp

/-- Art. 18(3) and (4): below the threshold only the lower tier applies. -/
theorem tiered_below {x cap : Nat} (lo hi : Nat) (h : x ≤ cap) : tiered x cap lo hi = pct x lo := by
  simp [tiered, pct, Nat.min_eq_left h, Nat.sub_eq_zero_of_le h]

/-- Art. 18: figures of supplementary insurance (Art. 17(3)), in cents. -/
structure SupplementaryFigures where
  /-- Art. 18(3): gross written premiums or contributions, previous financial year, net of
      cancellations and taxes. -/
  writtenPremiums : Nat
  /-- Art. 18(3): gross earned premiums or contributions. -/
  earnedPremiums : Nat
  /-- Art. 18(4): claims amount over the three financial years (before taking one third). -/
  claimsThreeYears : Nat
  /-- Art. 18(3) and (4): claims retained after reinsurance, three years. -/
  claimsRetained : Nat
  /-- Art. 18(3) and (4): gross claims, three years. -/
  claimsGross : Nat
  /-- Art. 18(5): required solvency margin of the preceding year. -/
  previousRequired : Nat
  /-- Art. 18(5): net claims outstanding at the end of the previous financial year. -/
  outstandingEnd : Nat
  /-- Art. 18(5): net claims outstanding at the beginning of the previous financial year. -/
  outstandingStart : Nat
  deriving DecidableEq, Repr

/-- Art. 18(3): the premium basis. -/
def premiumBasis (f : SupplementaryFigures) : Nat :=
  tiered (max f.writtenPremiums f.earnedPremiums) (eur 50000000) 1800 1600 *
    retentionBp f.claimsRetained f.claimsGross 5000 / 10000

/-- Art. 18(4): the claims basis. -/
def claimsBasis (f : SupplementaryFigures) : Nat :=
  tiered (f.claimsThreeYears / 3) (eur 35000000) 2600 2300 *
    retentionBp f.claimsRetained f.claimsGross 5000 / 10000

/-- Art. 18(5): floor from the previous year, times the ratio of claims outstanding (at most 1). -/
def previousYearFloor (f : SupplementaryFigures) : Nat :=
  f.previousRequired * retentionBp f.outstandingEnd f.outstandingStart 0 / 10000

/-- Art. 18(2) and (5): the required solvency margin for supplementary insurance. -/
def supplementaryRequired (f : SupplementaryFigures) : Nat :=
  max (max (premiumBasis f) (claimsBasis f)) (previousYearFloor f)

/-- Art. 18(2): the requirement is at least the premium basis. -/
theorem premiumBasis_le (f : SupplementaryFigures) : premiumBasis f ≤ supplementaryRequired f :=
  Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _)

/-- Art. 18(2): the requirement is at least the claims basis. -/
theorem claimsBasis_le (f : SupplementaryFigures) : claimsBasis f ≤ supplementaryRequired f :=
  Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _)

/-- Art. 17(1) to (6): the business of an IORP for its required solvency margin. -/
structure RequiredInputs where
  /-- Art. 17(2). -/
  life : LifeFigures
  /-- Art. 17(3) and 18. -/
  supplementary : Option SupplementaryFigures
  /-- Art. 17(4): mathematical provisions of capital redemption operations. -/
  capitalRedemptionMP : Nat
  /-- Art. 17(5): assets of tontine operations. -/
  tontineAssets : Nat
  /-- Art. 17(6). -/
  linked : LinkedFigures
  deriving DecidableEq, Repr

/-- Art. 17(1): the required solvency margin, according to the liabilities underwritten. -/
def requiredMargin (x : RequiredInputs) : Nat :=
  lifeRequired x.life + (match x.supplementary with | some s => supplementaryRequired s | none => 0) +
    capitalRedemptionRequired x.capitalRedemptionMP x.life.mpRatio + tontineRequired x.tontineAssets +
    linkedRequired x.life.mpRatio x.life.carRatio x.linked

/-- Art. 16(1): the available margin is at least the required margin. -/
def solvencyMarginMet (available required : Nat) : Bool := decide (required ≤ available)

/-! ## Investment rules (Art. 19) -/

/-- Art. 19(1)(f) and (g): a portfolio, in cents. -/
structure Portfolio where
  /-- The portfolio as a whole. -/
  total : Nat
  /-- Investment in the sponsoring undertaking. -/
  inSponsor : Nat
  /-- Investment in the sponsor's group, the sponsor included. -/
  inSponsorGroup : Nat
  /-- Government bonds included in `inSponsor`. -/
  sponsorGovBonds : Nat
  /-- Government bonds included in `inSponsorGroup`. -/
  groupGovBonds : Nat
  deriving DecidableEq, Repr

/-- Art. 19(1)(g): at most 5 % in the sponsor and 10 % in its group; several sponsors: prudence
    only; Member State option to leave government bonds out. -/
def sponsorLimitsOk (severalSponsors exemptGovBonds : Bool) (p : Portfolio) : Bool :=
  let s := if exemptGovBonds then p.inSponsor - p.sponsorGovBonds else p.inSponsor
  let g := if exemptGovBonds then p.inSponsorGroup - p.groupGovBonds else p.inSponsorGroup
  severalSponsors || (decide (s * 10000 ≤ 500 * p.total) && decide (g * 10000 ≤ 1000 * p.total))

/-- Art. 19(3): borrowing is allowed only if the Member State authorises it, for liquidity and
    temporarily; acting as guarantor for third parties never is. -/
def borrowingAllowed (memberStateAuthorises liquidityPurpose temporary : Bool) : Bool :=
  memberStateAuthorises && liquidityPurpose && temporary

/-- Art. 19(6)(a): a national cap (basis points) on shares, securities treated as shares and
    corporate bonds traded on regulated markets, MTFs or OTFs is lawful only at 70 % or more,
    or at 35 % or more for IORPs providing a long-term interest rate guarantee themselves and
    bearing the investment risk, if prudentially justified. -/
def equityCapLawful (capBp : Nat) (guaranteeIORP prudentiallyJustified : Bool) : Bool :=
  decide (7000 ≤ capBp) || (guaranteeIORP && prudentiallyJustified && decide (3500 ≤ capBp))

/-- Art. 19(6)(b): a national cap on currency mismatch is lawful only at 30 % or more. -/
def currencyCapLawful (capBp : Nat) : Bool := decide (3000 ≤ capBp)

/-- Art. 19(8): the host authority may lay down no additional investment rules for the assets
    covering the technical provisions of cross-border activity. -/
def hostInvestmentRulesAllowed : Bool := false

/-- Art. 19(6)(a): no lawful national cap is below 35 %. -/
theorem equityCap_ge_35 {c : Nat} {g j : Bool} (h : equityCapLawful c g j = true) : 3500 ≤ c := by
  unfold equityCapLawful at h
  cases g <;> cases j <;> simp at h <;> omega

/-- Art. 19(6)(a): a 70 % cap is always lawful. -/
theorem equityCap_70 (g j : Bool) : equityCapLawful 7000 g j = true := by
  simp [equityCapLawful]

/-! ## Governance (Arts. 21 to 31) -/

/-- Art. 21(6): at least two persons effectively run the IORP, or one on the competent
    authority's reasoned assessment. -/
def effectiveRunnersOk (persons : Nat) (authorityAllowsOne : Bool) : Bool :=
  decide (2 ≤ persons) || (persons == 1 && authorityAllowsOne)

/-- Arts. 21(3), 23(3)(f), 28(1) and 30: next review at the latest three years after the last. -/
def reviewDue (last : Date) : Date := last.addMonths 36

/-- Art. 28(1): next own-risk assessment: three years, or without delay after a significant
    change in the risk profile (`delayDays` reads "without delay"). -/
def ownRiskAssessmentDue (last : Date) (significantChange : Option Date) (delayDays : Nat) : Date :=
  match significantChange with
  | some c => if c.addDays delayDays ≤ reviewDue last then c.addDays delayDays else reviewDue last
  | none => reviewDue last

/-- Art. 22(6): documents proving good repute or no previous bankruptcy are presented within
    three months of their date of issue. -/
def documentTimely (hol : List Date) (issued presented : Date) : Bool :=
  decide (presented ≤ periodEndDate hol issued (.months 3))

/-- Art. 24(1): the key functions. -/
inductive KeyFunction where
  | riskManagement
  | internalAudit
  | actuarial
  deriving DecidableEq, Repr

/-- Art. 24(1) and Art. 27(1): key functions required; actuarial only where applicable. -/
def requiredKeyFunctions (actuarialNeeded : Bool) : List KeyFunction :=
  [.riskManagement, .internalAudit] ++ (if actuarialNeeded then [.actuarial] else [])

/-- Art. 24(2): an allocation of a key function to a holder (person or unit, numbered). -/
structure Assignment where
  /-- The key function. -/
  function : KeyFunction
  /-- The holder. -/
  holder : Nat
  deriving DecidableEq, Repr

/-- Art. 24(1) and (2): all required functions are held, and the holder of the internal audit
    function holds no other key function. -/
def allocationOk (actuarialNeeded : Bool) (as : List Assignment) : Bool :=
  (requiredKeyFunctions actuarialNeeded).all (fun f => as.any (fun a => a.function == f)) &&
    as.all (fun a => a.function != .internalAudit ||
      as.all (fun b => b.holder != a.holder || b.function == .internalAudit))

/-- Art. 24(3): a holder also carrying out the similar function in the sponsoring undertaking
    only if the Member State allows it and the IORP explains how conflicts are managed. -/
def sponsorSeparationOk (sameAsSponsor memberStateAllows conflictsExplained : Bool) : Bool :=
  !sameAsSponsor || (memberStateAllows && conflictsExplained)

/-- Art. 24(5): the key function holder must inform the competent authority. -/
def mustInformAuthority (reportedToBody bodyActed substantialRisk significantImpact
    materialBreach : Bool) : Bool :=
  reportedToBody && !bodyActed && ((substantialRisk && significantImpact) || materialBreach)

/-- Art. 24(2): non-vacuity; one unit may hold risk management and actuarial functions. -/
theorem allocation_witness :
    allocationOk true [⟨.riskManagement, 1⟩, ⟨.actuarial, 1⟩, ⟨.internalAudit, 2⟩] = true := by
  decide

/-- Art. 24(2): counterexample; internal audit cannot be cumulated. -/
theorem internalAudit_not_cumulated :
    allocationOk false [⟨.riskManagement, 1⟩, ⟨.internalAudit, 1⟩] = false := by decide

/-- Art. 27(2): at least one independent person is responsible for the actuarial function. -/
def actuarialHoldersOk (independence : List Bool) : Bool := independence.any id

/-- Art. 25(2): areas the risk-management system covers, where applicable. -/
inductive RiskArea where
  | underwritingReserving
  | assetLiability
  | investment
  | liquidityConcentration
  | operational
  | riskMitigation
  | esg
  deriving DecidableEq, Repr

/-- Art. 25(2)(a) to (g): all areas. -/
def allRiskAreas : List RiskArea :=
  [.underwritingReserving, .assetLiability, .investment, .liquidityConcentration, .operational,
    .riskMitigation, .esg]

/-- Art. 25(2): the system covers every applicable area. -/
def riskAreasCovered (applicable covered : List RiskArea) : Bool :=
  applicable.all (fun a => covered.contains a)

/-- Art. 31(6): outsourcing of key functions or management is notified before the agreement
    enters into force. -/
def outsourcingNotified (keyOrManagement : Bool) (notified agreementInForce : Date) : Bool :=
  !keyOrManagement || decide (notified < agreementInForce)

/-- Art. 48(6): the competent authority may restrict the free disposal of assets. -/
def mayRestrictAssets (tpSufficient : Bool) (p : FundingPosition) (r : RiskBearing)
    (ownFundsHeld : Bool) : Bool :=
  !tpSufficient || !fullyFunded p || (ownFundsRequired r && !ownFundsHeld)

/-! ## Information (Arts. 36 to 44) -/

/-- Art. 36(1): the persons informed. -/
inductive Recipient where
  | prospective
  | member
  | beneficiary
  deriving DecidableEq, Repr

/-- Art. 36(1): the articles listing the information each person receives. -/
def infoArticles : Recipient → List Nat
  | .prospective => [41]
  | .member => [37, 38, 39, 40, 42, 44]
  | .beneficiary => [37, 43, 44]

/-- Arts. 36(1) and 38: the Pension Benefit Statement goes to members only. -/
theorem pbs_members_only (r : Recipient) (h : 38 ∈ infoArticles r) : r = .member := by
  cases r <;> simp [infoArticles] at h ⊢

/-- Art. 36(2): presentation of the information. -/
structure Presentation where
  /-- (a) regularly updated. -/
  updated : Bool
  /-- (b) clear, succinct, comprehensible language. -/
  clear : Bool
  /-- (c) not misleading, consistent. -/
  notMisleading : Bool
  /-- (d) easy to read. -/
  easyToRead : Bool
  /-- (e) in an official language of the Member State whose social and labour law applies. -/
  officialLanguage : Bool
  /-- (f) free of charge, electronically (durable medium or website) or on paper. -/
  freeOfCharge : Bool
  deriving DecidableEq, Repr

/-- Art. 36(2): every requirement is met. -/
def Presentation.ok (p : Presentation) : Bool :=
  p.updated && p.clear && p.notMisleading && p.easyToRead && p.officialLanguage && p.freeOfCharge

/-- Arts. 37 and 41: features of a scheme relevant to the information due. -/
structure SchemeFeatures where
  /-- Members bear investment risk. -/
  membersBearInvestmentRisk : Bool
  /-- Members can take investment decisions. -/
  membersTakeDecisions : Bool
  /-- The scheme provides a given level of benefits. -/
  givenLevelOfBenefits : Bool
  /-- Members have a right to transfer pension rights. -/
  transferRight : Bool
  /-- Several options with different investment profiles. -/
  severalOptions : Bool
  /-- Years the scheme has been operating. -/
  yearsOperating : Nat
  deriving DecidableEq, Repr

/-- Art. 37(1)(g) and Art. 41(2): years of past performance shown, five or all years if fewer. -/
def performanceYears (s : SchemeFeatures) : Nat := min 5 s.yearsOperating

/-- Art. 37(1): the points of general information due for a scheme. -/
def art37Points (s : SchemeFeatures) : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j'].filter fun c =>
    match c with
    | 'g' => s.membersBearInvestmentRisk || s.membersTakeDecisions
    | 'h' => !s.givenLevelOfBenefits
    | 'j' => s.transferRight
    | _ => true

/-- Art. 37(2): information on the range of investment options and the default option. -/
def investmentOptionsInfoDue (s : SchemeFeatures) : Bool :=
  s.membersBearInvestmentRisk && s.severalOptions

/-- Arts. 38 and 39: a Pension Benefit Statement. -/
structure PBS where
  /-- Art. 38(1): the title contains "Pension Benefit Statement". -/
  title : Bool
  /-- Art. 38(2): reference date stated prominently. -/
  referenceDate : Bool
  /-- Art. 38(4): material changes compared to the previous year indicated. -/
  changesIndicated : Bool
  /-- Art. 39(1)(a): personal details and retirement age. -/
  personalDetails : Bool
  /-- Art. 39(1)(b): IORP name, contact address, scheme. -/
  iorpDetails : Bool
  /-- Art. 39(1)(c): guarantees, where applicable. -/
  guarantees : Bool
  /-- Art. 39(1)(d): projections and disclaimer. -/
  projections : Bool
  /-- Art. 39(1)(d): projections based on economic scenarios. -/
  economicScenarios : Bool
  /-- Art. 39(1)(d): best estimate scenario. -/
  bestEstimate : Bool
  /-- Art. 39(1)(d): unfavourable scenario. -/
  unfavourable : Bool
  /-- Art. 39(1)(e): accrued entitlements or capital. -/
  accrued : Bool
  /-- Art. 39(1)(f): months of contributions shown. -/
  contributionMonths : Nat
  /-- Art. 39(1)(g): months of costs shown. -/
  costMonths : Nat
  /-- Art. 39(1)(h): funding level of the scheme. -/
  fundingLevel : Bool
  /-- Art. 40(1): where and how to obtain supplementary information. -/
  supplementaryInfo : Bool
  deriving DecidableEq, Repr

/-- Arts. 38 to 40: the statement is complete; guarantees only where applicable. -/
def PBS.compliant (hasGuarantee : Bool) (p : PBS) : Bool :=
  p.title && p.referenceDate && p.changesIndicated && p.personalDetails && p.iorpDetails &&
    (!hasGuarantee || p.guarantees) && p.projections &&
    (!p.economicScenarios || (p.bestEstimate && p.unfavourable)) && p.accrued &&
    decide (12 ≤ p.contributionMonths) && decide (12 ≤ p.costMonths) && p.fundingLevel &&
    p.supplementaryInfo

/-- Art. 38(3): the next statement is due at the latest twelve months after the last. -/
def nextPBSDue (last : Date) : Date := last.addMonths 12

/-- Art. 41(1) and (3): information to a prospective member is timely: before joining if not
    automatically enrolled, promptly (within `promptDays`) after enrolment otherwise. -/
def prospectiveInfoTimely (autoEnrolled : Bool) (informed joined : Date) (promptDays : Nat) : Bool :=
  if autoEnrolled then decide (informed ≤ joined.addDays promptDays) else decide (informed < joined)

/-- Art. 41(2): past performance and cost information due to prospective members. -/
def prospectivePerformanceDue (s : SchemeFeatures) : Bool :=
  s.membersBearInvestmentRisk || s.membersTakeDecisions

/-- Art. 43(2): earliest implementation of a benefit reduction, three months after the
    beneficiaries are informed. -/
def earliestReduction (informed : Date) : Date := informed.addMonths 3

/-- Art. 43(2): beneficiaries informed without delay (within `delayDays`) after the final
    decision and three months before the reduction is implemented. -/
def reductionNoticeOk (decision informed implemented : Date) (delayDays : Nat) : Bool :=
  decide (informed ≤ decision.addDays delayDays) && decide (earliestReduction informed ≤ implemented)

/-- Art. 43(2): implementing exactly three months after timely information is lawful. -/
theorem reduction_at_earliest (d : Date) (k : Nat) :
    reductionNoticeOk d d (earliestReduction d) k = true := by
  simp only [reductionNoticeOk, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨?_, Nat.le_refl _⟩
  show d.toDays ≤ (d.addDays k).toDays
  rw [show (d.addDays k).toDays = d.toDays + k from (Date.ofDays_spec _).2]
  omega

/-- Art. 44: documents given on request (Art. 29 accounts and reports, Art. 30 statement,
    assumptions of the Art. 39(1)(d) projections). -/
inductive OnRequest where
  | annualAccounts
  | investmentPrinciples
  | projectionAssumptions
  deriving DecidableEq, Repr

/-- Art. 44: the IORP provides the document on request of a member, a beneficiary or their
    representatives. -/
def providedOnRequest (requester : Recipient) (_ : OnRequest) : Bool := requester != .prospective

end EuLaw.Finance.IORP
