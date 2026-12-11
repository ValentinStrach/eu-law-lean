import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Institutions.OfficialJournal

/-!
# Credit Rating Agencies Regulation (EC) No 1060/2009 (partial)

Regulation (EC) No 1060/2009 of the European Parliament and of the Council of 16 September 2009
on credit rating agencies, OJ L 302, 17.11.2009, p. 1, ELI http://data.europa.eu/eli/reg/2009/1060/oj.

## Version used

Consolidated version 02009R1060-20250117 (CELLAR), which incorporates M1 Regulation (EU)
No 513/2011 (ESMA as supervisor, fines, Annexes III and IV), M2 Directive 2011/61/EU, M3
Regulation (EU) No 462/2013 (CRA III: Arts. 6a, 6b, 8a, 8c, 8d, 35a, the 10 % and 5 %
shareholding rules of Annex I Section B), M4 Directive 2014/51/EU, M5 Regulation (EU) 2017/2402
(securitisation instruments), M6 Regulation (EU) 2022/2554 (DORA) and M7 Regulation (EU)
2023/2869 (ESAP, Art. 13a). CELLAR records no amending act later than 2023/2869, so the text as
consolidated on 17 January 2025 is the text applicable on 11 December 2026. Pending proposals
were not checked against their text; none is modelled.

Working days are counted with `EuLaw.Competition.MergerProcedure.addWorkingDays` (the period
starts on the working day after the event, Reg 1182/71); ESMA's holidays are a parameter `hol`
(no ESMA holiday list was read). Amounts are in euro cents, percentages in basis points,
Annex IV coefficients in thousandths.

## Checked figures and rules

* Art. 2(1), (2): ratings of registered CRAs disclosed publicly or by subscription; private
  ratings, credit scores, export credit agency ratings and qualifying central bank ratings
  excluded.
* Art. 4(1), (3); Art. 5(1): use for regulatory purposes only of ratings of registered Union CRAs,
  endorsed ratings (conditions (a) to (h)) and ratings of certified third-country CRAs
  (conditions (a) to (e)).
* Art. 6(3): exemption from points 2, 5, 6 and 9 of Section A of Annex I and Art. 7(4) for a CRA
  with fewer than 50 employees; in a group at least one CRA is not exempted.
* Art. 6a(1): a shareholder or member with at least 5 % of the capital or voting rights may not
  hold 5 % or more of the capital or voting rights of another CRA, appoint its board, sit on it or
  control it; diversified collective investment schemes excepted for point (a); Art. 6a(2): same
  group excepted.
* Art. 6b(1): re-securitisations from the same originator rated for at most four years;
  Art. 6b(2): exemption where at least four CRAs each rate more than 10 % of the outstanding rated
  re-securitisations; Art. 6b(3): cooling-off equal to the expired contract, at most four years;
  Art. 6b(4): monitoring continues; Art. 6b(5): not applicable below 50 employees at group level
  or EUR 10 million of rating turnover; Art. 6b(6): contracts before 20 June 2013 counted from
  that date.
* Art. 7(4) and Annex I Section C point 8: lead analysts four years; for CRAs not appointed by
  the issuer and all sovereign raters, analysts five years and approvers seven years; then two
  years of cooling-off. Section C point 7: no key management position with the rated entity
  within six months.
* Art. 8(5): review at least annually, sovereign ratings at least every six months; Art. 8(5a):
  one-month consultation on methodologies; Art. 8(6)(b): review of affected ratings within six
  months of a change.
* Art. 8a(3): calendar published at the end of December for the following 12 months, at most
  three dates for unsolicited sovereign ratings, all dates on a Friday; Art. 8a(4): deviation only
  where necessary for Arts. 8(2), 10(1) or 11(1) and with a detailed explanation; Annex I
  Section D Part III point 3: publication after the close of business of regulated markets and
  at least one hour before their opening.
* Art. 8c: at least two independent CRAs for a solicited rating of a securitisation instrument;
  Art. 8d: consider a CRA with no more than 10 % of the total market share, or document it.
* Art. 13a(1): ESAP submission from 10 January 2028.
* Art. 14(1): legal person established in the Union.
* Art. 15(4): completeness assessed within 20 working days of receipt.
* Art. 16: examination and decision within 45 working days of the completeness notification,
  extendable by 15 (60) in particular for endorsement, outsourcing or an Art. 6(3) exemption;
  Art. 17: groups 55, extendable to 70; Arts. 16(4) and 17(4): effect on the fifth working day
  after adoption.
* Art. 18(1): notification within five working days; Art. 18(3): list updated within five
  working days, published in the OJ within 30 days of the update.
* Art. 19: fees cover ESMA's expenditure in full and are proportionate to turnover (amounts left
  to the Commission's delegated regulation, not modelled).
* Art. 20(1): withdrawal on renunciation, no rating for the preceding six months, false
  statements or loss of the registration conditions.
* Art. 24(4): use of ratings after withdrawal or suspension for at most 10 working days (other
  registered ratings exist) or three months (none), extendable by three months; Art. 24(5):
  publication within 10 working days.
* Art. 35a: civil liability for intentional or grossly negligent Annex III infringements with an
  impact on the rating; investor reliance and issuer conditions; limitation only if reasonable,
  proportionate and allowed by national law; exclusion void.
* Art. 36a(2): nine brackets of basic amounts (EUR 500 000 to 750 000; 300 000 to 450 000;
  100 000 to 200 000; 50 000 to 150 000; 25 000 to 75 000; 10 000 to 50 000; 150 000 to 300 000;
  90 000 to 200 000; 40 000 to 100 000); lower end below EUR 10 million turnover, middle between
  10 and 50 million, higher end above 50 million; Art. 36a(3) and Annex IV: aggravating
  coefficients 1,1 (per repetition), 1,5, 2,2, 1,5, 2, 1,7, 1,5 and mitigating coefficients 0,9,
  0,7, 0,4, 0,6, differences added or subtracted one by one; Art. 36a(4): at most 20 % of the
  preceding year's turnover, at least the financial benefit, and only the higher fine for one act
  constituting several infringements.
* Art. 36b(3), (4): periodic penalty payment 3 % of average daily turnover (2 % of average daily
  income for natural persons), for at most six months after notification.
* Annex I Section A point 2: at least one third, and no fewer than two, independent board members,
  term at most five years, not renewable.
* Annex I Section B point 2: disclosure of clients above 5 % of annual revenue; point 3: no rating
  where the CRA owns the rated entity, a 10 % shareholder of the CRA holds 10 % of the rated
  entity or sits on its board, the rated entity is linked by control or holds 10 % of the CRA, or
  an analyst is conflicted; point 3a: disclosure at 5 %; point 4: no consultancy by the CRA or a
  5 % shareholder.
* Annex I Section B point 8: records for at least five years, three more after withdrawal.
* Art. 41: entry into force on the twentieth day after publication (7 December 2009); Art. 4(1)
  from 7 December 2010.

## Assumptions

* Shareholdings are given as the higher of the direct and the indirect holding known to the CRA
  (Annex I Section B point 3b); diversified collective investment schemes are excluded from the
  inputs by the caller, except for Art. 6a(1)(a) where the flag is explicit.
* "Not for a period exceeding four years" (Art. 6b(1)): issuing remains allowed up to and
  including the day four years after the (effective) start of the contract; the cooling-off
  period of Art. 6b(3) likewise includes its last day.
* Art. 6b(2): "more than 10 %" is strict (above 1 000 basis points).
* Art. 8a(3): "at the end of December" is read as a publication date in December of the year
  before; "the following 12 months" as the next calendar year; the publication instant may equal
  the closing time ("after the close").
* Art. 20(1)(a): "no credit ratings for the preceding six months" is met when six months after
  the last rating have elapsed (that day included).
* Art. 36a(2) second subparagraph: a turnover of exactly EUR 10 or 50 million is "between" and
  gives the middle of the bracket, the middle being the arithmetic mean rounded down to the cent.
* Art. 36a(2): point 53 of Section I is listed in both (b) and (c); the model returns both
  brackets and lets the caller choose. Points 26c, 26d of Section I and point 9 of Section II are
  listed but do not exist in Annex III.
* Annex IV point I.1: each repetition is one coefficient of 1,1. Each difference is rounded down
  to the cent. The text sets no floor after mitigation; truncated subtraction gives zero when the
  mitigating differences exceed the basic amount plus the aggravating ones.
* Art. 36a(4): where the financial benefit exceeds 20 % of turnover, the 20 % cap prevails (the
  text gives both rules without ranking them).
* Annex I Section B point 3a speaks of existing ratings; for a new rating the model reads it
  as issuing with the disclosure (`issueWithDisclosure`).
* Art. 8a(3): the cap of three unsolicited dates is read as a cap on the whole calendar, not per
  rated sovereign.
* Art. 6b(2), third subparagraph, and Art. 6b(3), second subparagraph: the caller passes the
  date of the new contract as `start` when the four-CRA exemption ceases, and applies the
  cooling-off to the group and shareholding-linked CRAs.
* Annex I Section B point 8: records are kept until the later of five years after creation and
  three years after withdrawal.
-/

namespace EuLaw.Finance.CreditRatingAgencies

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Competition

/-- Euro amount in cents (Art. 36a(2) and Art. 6b(5) figures). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Scope and use of ratings (Arts. 2, 4, 5 and 14) -/

/-- Facts about a credit rating relevant to the scope of the Regulation (Art. 2). -/
structure RatingFacts where
  /-- Issued by a CRA registered in the Union (Art. 2(1)). -/
  registeredCRA : Bool
  /-- Disclosed publicly or distributed by subscription (Art. 2(1)). -/
  publicOrSubscription : Bool
  /-- Private rating on individual order, for the person ordering only (Art. 2(2)(a)). -/
  privateOrder : Bool
  /-- Credit score or scoring system (Art. 2(2)(b)). -/
  creditScore : Bool
  /-- Export credit agency rating (Art. 2(2)(c)). -/
  exportCredit : Bool
  /-- Central bank rating (Art. 2(2)(d)). -/
  centralBank : Bool
  /-- Not paid for by the rated entity (Art. 2(2)(d)(i)). -/
  cbNotPaid : Bool
  /-- Not disclosed to the public (Art. 2(2)(d)(ii)). -/
  cbNotDisclosed : Bool
  /-- Issued under principles ensuring integrity and independence (Art. 2(2)(d)(iii)). -/
  cbIntegrity : Bool
  /-- Does not relate to instruments of the central bank's Member State (Art. 2(2)(d)(iv)). -/
  cbNotOwnState : Bool
  deriving Repr

/-- Art. 2(2)(d): the four cumulative conditions of the central bank exclusion. -/
def RatingFacts.centralBankExcluded (r : RatingFacts) : Bool :=
  r.centralBank && r.cbNotPaid && r.cbNotDisclosed && r.cbIntegrity && r.cbNotOwnState

/-- Art. 2(1) and (2): the rating falls within the scope of the Regulation. -/
def RatingFacts.inScope (r : RatingFacts) : Bool :=
  r.registeredCRA && r.publicOrSubscription && !r.privateOrder && !r.creditScore &&
    !r.exportCredit && !r.centralBankExcluded

/-- Art. 2(2)(b): credit scores are never in scope. -/
theorem creditScore_out (r : RatingFacts) (h : r.creditScore = true) : r.inScope = false := by
  simp [RatingFacts.inScope, h]

/-- Art. 4(3)(a) to (h): the conditions of endorsement of a third-country rating. -/
structure Endorsement where
  /-- (a) activities undertaken by the endorsing CRA or its group. -/
  sameGroup : Bool
  /-- (b) third-country conduct at least as stringent as Arts. 6 to 12 and Annex I. -/
  asStringent : Bool
  /-- (c) ESMA's ability to assess and monitor is not limited. -/
  esmaCanMonitor : Bool
  /-- (d) information available to ESMA on request. -/
  infoToEsma : Bool
  /-- (e) objective reason for elaboration in a third country. -/
  objectiveReason : Bool
  /-- (f) third-country CRA authorised or registered and supervised. -/
  supervised : Bool
  /-- (g) no interference by third-country authorities with content and methodologies. -/
  noInterference : Bool
  /-- (h) cooperation arrangement between ESMA and the third-country supervisor. -/
  cooperation : Bool
  deriving Repr

/-- Art. 4(3): all conditions met; Art. 4(6): (g) need not be shown where an equivalence
    decision exists and the cooperation arrangements are operational. -/
def Endorsement.ok (e : Endorsement) (equivalence : Bool) : Bool :=
  e.sameGroup && e.asStringent && e.esmaCanMonitor && e.infoToEsma && e.objectiveReason &&
    e.supervised && (e.noInterference || equivalence) && e.cooperation

/-- Art. 5(1)(a) to (e): conditions for using a certified third-country CRA's rating. -/
structure Certification where
  /-- (a) authorised or registered and supervised in the third country. -/
  supervised : Bool
  /-- (b) Commission equivalence decision. -/
  equivalence : Bool
  /-- (c) cooperation arrangements operational. -/
  cooperation : Bool
  /-- (d) not of systemic importance. -/
  notSystemic : Bool
  /-- (e) certified by ESMA. -/
  certified : Bool
  deriving Repr

/-- Art. 5(1): all five conditions. -/
def Certification.ok (c : Certification) : Bool :=
  c.supervised && c.equivalence && c.cooperation && c.notSystemic && c.certified

/-- Origin of a rating for the purposes of Art. 4(1). -/
inductive Origin where
  /-- Issued by a CRA established in the Union and registered (Art. 4(1)). -/
  | registered
  /-- Third-country rating endorsed by a registered CRA (Art. 4(3)). -/
  | endorsed (e : Endorsement) (equivalence : Bool)
  /-- Rating of a third-country CRA on third-country entities or instruments (Art. 5(1)). -/
  | thirdCountry (c : Certification) (thirdCountryRated : Bool)
  /-- Any other rating. -/
  | other
  deriving Repr

/-- Art. 4(1), 4(4) and 5(1): the rating may be used for regulatory purposes by credit
    institutions, investment firms, insurers and the other entities listed. -/
def usableForRegulatoryPurposes : Origin → Bool
  | .registered => true
  | .endorsed e eq => e.ok eq
  | .thirdCountry c rated => rated && c.ok
  | .other => false

/-- Art. 41: Art. 4(1) applies from 7 December 2010. -/
def art4_1Applies : Date := ⟨2010, 12, 7⟩

/-- Art. 14(1): only a legal person established in the Union applies for registration. -/
def mayApplyForRegistration (legalPerson establishedInUnion : Bool) : Bool :=
  legalPerson && establishedInUnion

/-! ## Board and organisation (Art. 6(3), Annex I Section A) -/

/-- Annex I Section A point 2, third subparagraph: at least one third, and no fewer than two,
    of the board members are independent. -/
def boardOk (members independent : Nat) : Bool :=
  2 ≤ independent && members ≤ 3 * independent

/-- Annex I Section A point 2, fourth subparagraph: independent members serve a fixed term of
    at most five years, not renewable. -/
def independentTermOk (years : Nat) (renewable : Bool) : Bool :=
  years ≤ 5 && !renewable

/-- Annex I Section A point 2: a compliant board has at least two independent members. -/
theorem boardOk_two (m i : Nat) (h : boardOk m i = true) : 2 ≤ i := by
  simp only [boardOk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 6(3): conditions for ESMA to exempt a CRA from points 2, 5, 6 and 9 of Section A of
    Annex I and Art. 7(4). -/
def art6_3Eligible (employees : Nat) (notProportionate measures notCircumventing : Bool) :
    Bool :=
  employees < 50 && notProportionate && measures && notCircumventing

/-- Art. 6(3), second subparagraph: in a group, at least one CRA is not exempted (from points 2,
    5 and 6 of Section A and Art. 7(4)). -/
def groupExemptionsOk (exempted : List Bool) : Bool :=
  exempted.isEmpty || exempted.any (· == false)

/-- Art. 6(3)(a): a CRA with 50 employees or more cannot be exempted. -/
theorem art6_3_fifty (e : Nat) (a b c : Bool) (h : 50 ≤ e) : art6_3Eligible e a b c = false := by
  simp [art6_3Eligible]; omega

/-! ## Conflicts of interest (Art. 6, Annex I Section B) -/

/-- Ten per cent, in basis points (Annex I Section B points 3(aa), (ba), (ca)). -/
def tenPercent : Nat := 1000

/-- Five per cent, in basis points (Annex I Section B points 2, 3a, 4; Art. 6a(1)). -/
def fivePercent : Nat := 500

/-- A shareholder or member of the CRA (Annex I Section B points 3 and 3a); holdings in basis
    points, including indirect holdings known to the CRA (point 3b). -/
structure Shareholder where
  /-- Share of the CRA's capital. -/
  capitalInCRA : Nat
  /-- Share of the CRA's voting rights. -/
  votesInCRA : Nat
  /-- Otherwise in a position to exercise significant influence on the CRA. -/
  influence : Bool
  /-- Share of the capital or other ownership interest in the rated entity or a related third
      party (diversified schemes excluded). -/
  capitalInRated : Nat
  /-- Share of the voting rights in the rated entity or a related third party. -/
  votesInRated : Nat
  /-- Member of the board of the rated entity or a related third party. -/
  onRatedBoard : Bool
  deriving Repr

/-- Annex I Section B points 3 and 3a: holds at least `t` of the CRA's capital or voting rights,
    or is otherwise able to exercise significant influence. -/
def Shareholder.qualifies (s : Shareholder) (t : Nat) : Bool :=
  t ≤ s.capitalInCRA || t ≤ s.votesInCRA || s.influence

/-- Annex I Section B points 3(aa) and 3a(a): holds at least `t` of the rated entity. -/
def Shareholder.ownsRated (s : Shareholder) (t : Nat) : Bool :=
  t ≤ s.capitalInRated || t ≤ s.votesInRated

/-- Annex I Section B point 3(aa): 10 % shareholder of the CRA holding 10 % of the rated
    entity. -/
def Shareholder.point3aa (s : Shareholder) : Bool := s.qualifies tenPercent && s.ownsRated tenPercent

/-- Annex I Section B point 3(ca): 10 % shareholder of the CRA on the rated entity's board. -/
def Shareholder.point3ca (s : Shareholder) : Bool := s.qualifies tenPercent && s.onRatedBoard

/-- Annex I Section B point 3a(a) and (b): 5 % shareholder holding 5 % of, or on the board of,
    the rated entity. -/
def Shareholder.point3a (s : Shareholder) : Bool :=
  s.qualifies fivePercent && (s.ownsRated fivePercent || s.onRatedBoard)

/-- Helper for Annex I Section B point 3a: qualifying at a higher threshold implies qualifying
    at a lower one. -/
theorem Shareholder.qualifies_mono (s : Shareholder) {a b : Nat} (hab : a ≤ b)
    (h : s.qualifies b = true) : s.qualifies a = true := by
  obtain ⟨c, v, i, cr, vr, ob⟩ := s
  cases i <;> simp [Shareholder.qualifies] at * <;> omega

/-- Helper for Annex I Section B point 3a: owning at a higher threshold implies owning at a
    lower one. -/
theorem Shareholder.ownsRated_mono (s : Shareholder) {a b : Nat} (hab : a ≤ b)
    (h : s.ownsRated b = true) : s.ownsRated a = true := by
  obtain ⟨c, v, i, cr, vr, ob⟩ := s
  simp [Shareholder.ownsRated] at *; omega

/-- Annex I Section B points 3 and 3a: every situation barring a rating under point 3(aa) or
    (ca) is also a disclosure situation under point 3a. -/
theorem Shareholder.point3_imp_point3a (s : Shareholder)
    (h : s.point3aa = true ∨ s.point3ca = true) : s.point3a = true := by
  simp only [Shareholder.point3aa, Shareholder.point3ca, Shareholder.point3a, Bool.and_eq_true,
    Bool.or_eq_true] at *
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨s.qualifies_mono (by decide) h1, Or.inl (s.ownsRated_mono (by decide) h2)⟩
  · exact ⟨s.qualifies_mono (by decide) h1, Or.inr h2⟩

/-- Facts on a rating for the conflicts test of Annex I Section B point 3. -/
structure ConflictFacts where
  /-- (a) the CRA or a person of point 1 owns instruments of or an interest in the rated entity
      (diversified schemes excluded). -/
  craOwnsRated : Bool
  /-- (aa), (ca), 3a: shareholders and members of the CRA. -/
  shareholders : List Shareholder
  /-- (b) the rated entity is linked to the CRA by control. -/
  linkedByControl : Bool
  /-- (ba) the rated entity's share of the CRA's capital, in basis points. -/
  ratedCapitalInCRA : Nat
  /-- (ba) the rated entity's share of the CRA's voting rights, in basis points. -/
  ratedVotesInCRA : Nat
  /-- (c) a person of point 1 sits on the rated entity's board. -/
  analystOnBoard : Bool
  /-- (d) an analyst or approver had a conflicting relationship with the rated entity. -/
  analystRelationship : Bool
  deriving Repr

/-- Annex I Section B point 3: one of the circumstances (a) to (d) is present. -/
def ConflictFacts.barsRating (c : ConflictFacts) : Bool :=
  c.craOwnsRated || c.shareholders.any Shareholder.point3aa || c.linkedByControl ||
    tenPercent ≤ c.ratedCapitalInCRA || tenPercent ≤ c.ratedVotesInCRA || c.analystOnBoard ||
    c.shareholders.any Shareholder.point3ca || c.analystRelationship

/-- Annex I Section B point 3a: a 5 % situation to be disclosed. -/
def ConflictFacts.mustDisclose (c : ConflictFacts) : Bool :=
  c.shareholders.any Shareholder.point3a

/-- Outcome of the conflicts test for a new rating (Annex I Section B points 3 and 3a). -/
inductive NewRatingOutcome where
  /-- Point 3: the rating may not be issued. -/
  | refrain
  /-- Point 3a: the rating is issued with disclosure of the 5 % situation. -/
  | issueWithDisclosure
  /-- No conflict listed in points 3 or 3a. -/
  | issue
  deriving DecidableEq, Repr

/-- Annex I Section B points 3 and 3a: outcome for a new rating. For an existing rating,
    point 3 requires immediate disclosure and an assessment of re-rating or withdrawal. -/
def ConflictFacts.newRating (c : ConflictFacts) : NewRatingOutcome :=
  if c.barsRating then .refrain else if c.mustDisclose then .issueWithDisclosure else .issue

/-- Annex I Section B point 3(ba): a rated entity with 10 % of the CRA's capital bars the
    rating. -/
theorem ba_bars (c : ConflictFacts) (h : tenPercent ≤ c.ratedCapitalInCRA) :
    c.newRating = .refrain := by
  have hb : c.barsRating = true := by simp [ConflictFacts.barsRating, h]
  simp [ConflictFacts.newRating, hb]

/-- Annex I Section B point 2: the names of rated entities or related third parties providing
    more than 5 % of the CRA's annual revenue are disclosed. -/
def mustDiscloseClient (clientRevenue totalRevenue : Nat) : Bool :=
  totalRevenue * fivePercent < clientRevenue * 10000

/-- Annex I Section B point 4: neither the CRA nor a person holding at least 5 % of its capital
    or voting rights (or otherwise able to exercise significant influence) may advise the rated
    entity on its structure, assets, liabilities or activities. -/
def consultancyBarred (isCRA : Bool) (s : Shareholder) : Bool :=
  isCRA || s.qualifies fivePercent

/-! ## Cross-holdings between CRAs (Art. 6a) -/

/-- Art. 6a(1): position of a shareholder or member of a CRA (or of its controlling company)
    with respect to another CRA; holdings in basis points. -/
structure CrossHolding where
  /-- Share of capital of the CRA or its controlling company. -/
  capitalInCRA : Nat
  /-- Share of voting rights of the CRA or its controlling company. -/
  votesInCRA : Nat
  /-- (a) share of the capital of the other CRA. -/
  capitalInOther : Nat
  /-- The capital holding in the other CRA is through a diversified collective investment
      scheme without significant influence (second subparagraph). -/
  viaDiversifiedScheme : Bool
  /-- (b) share of the voting rights of the other CRA. -/
  votesInOther : Nat
  /-- (c) power to appoint or remove board members of the other CRA. -/
  appointsBoard : Bool
  /-- (d) board member of the other CRA. -/
  onBoard : Bool
  /-- (e) control or dominant influence over the other CRA. -/
  controls : Bool
  /-- Art. 6a(2): the other CRA belongs to the same group. -/
  sameGroup : Bool
  deriving Repr

/-- Art. 6a(1) and (2): the position is prohibited. -/
def CrossHolding.prohibited (h : CrossHolding) : Bool :=
  !h.sameGroup && (fivePercent ≤ h.capitalInCRA || fivePercent ≤ h.votesInCRA) &&
    ((fivePercent ≤ h.capitalInOther && !h.viaDiversifiedScheme) ||
      fivePercent ≤ h.votesInOther || h.appointsBoard || h.onBoard || h.controls)

/-- Art. 6a(1): below 5 % of the CRA, no cross-holding prohibition. -/
theorem crossHolding_small (h : CrossHolding) (h1 : h.capitalInCRA < fivePercent)
    (h2 : h.votesInCRA < fivePercent) : h.prohibited = false := by
  have a : ¬ fivePercent ≤ h.capitalInCRA := by omega
  have b : ¬ fivePercent ≤ h.votesInCRA := by omega
  simp [CrossHolding.prohibited, a, b]

/-- Art. 6a(2): investments within the same group are not caught. -/
theorem crossHolding_group (h : CrossHolding) (hg : h.sameGroup = true) :
    h.prohibited = false := by
  simp [CrossHolding.prohibited, hg]

/-! ## Rotation for re-securitisations (Art. 6b) -/

/-- Art. 6b(6): the date of 20 June 2013. -/
def cutoff2013 : Date := ⟨2013, 6, 20⟩

/-- Art. 6b(6): a contract entered into before 20 June 2013 is counted from that date. -/
def effectiveStart (start : Date) : Date :=
  if start < cutoff2013 then cutoff2013 else start

/-- Art. 6b(1): last day on which the CRA may issue ratings on new re-securitisations from the
    same originator under the contract (four years). -/
def resecIssuanceEnd (start : Date) : Date := (effectiveStart start).addMonths 48

/-- Art. 6b(5): the Article applies only to CRAs with at least 50 employees at group level in
    rating activities and EUR 10 million of rating turnover at group level. -/
def rotationApplies (employees turnover : Nat) : Bool :=
  50 ≤ employees && eur 10000000 ≤ turnover

/-- Art. 6b(2), second subparagraph: at least four CRAs each rate more than 10 % of the
    outstanding rated re-securitisations from the originator (shares in basis points). -/
def fourCRAExemption (shares : List Nat) : Bool :=
  4 ≤ (shares.filter (fun s => tenPercent < s)).length

/-- Art. 6b(1), (2), (5): the CRA may issue a rating on a new re-securitisation on day `d`. -/
def mayRateNewResec (employees turnover : Nat) (shares : List Nat) (start d : Date) : Bool :=
  !rotationApplies employees turnover || fourCRAExemption shares || d ≤ resecIssuanceEnd start

/-- Art. 6b(3): cooling-off in months, equal to the expired contract but at most four years. -/
def coolingOffMonths (durationMonths : Nat) : Nat := min durationMonths 48

/-- Art. 6b(3): last day of the cooling-off period after expiry of the contract. -/
def coolingOffEnd (expiry : Date) (durationMonths : Nat) : Date :=
  expiry.addMonths (coolingOffMonths durationMonths)

/-- Art. 6b(3): a new contract with the same originator may be entered into on day `d`; the
    bar extends to group CRAs and to CRAs linked by shareholding. -/
def mayContractAgain (expiry : Date) (durationMonths : Nat) (d : Date) : Bool :=
  coolingOffEnd expiry durationMonths < d

/-- Art. 6b(4): ratings issued before the end of the period may still be monitored and
    updated for the life of the re-securitisation. -/
def mayMonitor (start issued : Date) : Bool := issued ≤ resecIssuanceEnd start

/-- Art. 6b(3): the cooling-off never exceeds four years. -/
theorem coolingOffMonths_le (m : Nat) : coolingOffMonths m ≤ 48 := Nat.min_le_right _ _

/-- Art. 6b(3): a contract shorter than four years gives a cooling-off of the same length. -/
theorem coolingOffMonths_eq (m : Nat) (h : m ≤ 48) : coolingOffMonths m = m :=
  Nat.min_eq_left h

/-- Art. 6b(6): the period never starts before 20 June 2013. -/
theorem cutoff_le_effectiveStart (s : Date) : cutoff2013 ≤ effectiveStart s := by
  show cutoff2013.toDays ≤ (effectiveStart s).toDays
  unfold effectiveStart
  by_cases h : s < cutoff2013
  · simp only [h, ↓reduceIte]; exact Nat.le_refl _
  · simp only [h, ↓reduceIte]
    have h' : ¬ s.toDays < cutoff2013.toDays := h
    omega

/-- Art. 6b(1): the end of the four-year period is not before the start of the contract. -/
theorem start_le_resecIssuanceEnd {s : Date} (hs : s.Valid) : s ≤ resecIssuanceEnd s := by
  have hv : (effectiveStart s).Valid := by
    unfold effectiveStart
    split
    · decide
    · exact hs
  have h1 : s.toDays ≤ (effectiveStart s).toDays := by
    unfold effectiveStart
    by_cases h : s < cutoff2013
    · simp only [h, ↓reduceIte]; exact Nat.le_of_lt h
    · simp only [h, ↓reduceIte]; exact Nat.le_refl _
  have h2 := Date.toDays_le_addMonths hv 48
  show s.toDays ≤ (resecIssuanceEnd s).toDays
  unfold resecIssuanceEnd
  omega

/-- Art. 6b(5): a CRA below 50 employees is never bound by the rotation rule. -/
theorem small_cra_free (e t : Nat) (sh : List Nat) (s d : Date) (h : e < 50) :
    mayRateNewResec e t sh s d = true := by
  have : rotationApplies e t = false := by simp [rotationApplies]; omega
  simp [mayRateNewResec, this]

/-! ## Analyst rotation (Art. 7(4), Annex I Section C) -/

/-- Roles of Annex I Section C point 8. -/
inductive AnalystRole where
  /-- Lead rating analyst (point 8(a)). -/
  | lead
  /-- Rating analyst (point 8(b)(i)). -/
  | analyst
  /-- Person approving credit ratings (point 8(b)(ii)). -/
  | approver
  deriving DecidableEq, Repr

/-- Annex I Section C point 8: maximum years of involvement with the same rated entity;
    `strict` holds for CRAs not appointed by the issuer and for all CRAs issuing sovereign
    ratings (point 8(b)); `none` where no limit applies. -/
def rotationLimitYears (strict : Bool) : AnalystRole → Option Nat
  | .lead => some 4
  | .analyst => if strict then some 5 else none
  | .approver => if strict then some 7 else none

/-- Annex I Section C point 8, second subparagraph: two years before returning. -/
def analystCoolingOffYears : Nat := 2

/-- Annex I Section C point 8: the lead analyst limit is the shortest. -/
theorem lead_shortest (r : AnalystRole) (n : Nat) (h : rotationLimitYears true r = some n) :
    4 ≤ n := by
  cases r <;> simp [rotationLimitYears] at h <;> omega

/-- Annex I Section C point 7: no key management position with the rated entity within six
    months of the rating; allowed from the day after the six months. -/
def mayJoinRatedEntity (lastRating d : Date) : Bool := lastRating.addMonths 6 < d

/-! ## Methodologies and review (Art. 8) -/

/-- Art. 8(5): next review due, at least every six months for sovereign ratings and at least
    annually otherwise. -/
def nextReviewDue (sovereign : Bool) (last : Date) : Date :=
  last.addMonths (if sovereign then 6 else 12)

/-- Art. 8(5a): end of the one-month consultation on a methodology change. -/
def consultationEnd (published : Date) : Date := published.addMonths 1

/-- Art. 8(6)(b): affected ratings reviewed no later than six months after the change. -/
def reviewAfterChange (change : Date) : Date := change.addMonths 6

/-! ## Sovereign ratings (Art. 8a, Annex I Section D Part III) -/

/-- Art. 8a(3): the date falls on a Friday. -/
def isFriday (d : Date) : Bool := decide (d.weekday = .friday)

/-- Art. 8a(3): the annual calendar of sovereign rating publication dates. -/
structure SovereignCalendar where
  /-- The calendar year covered. -/
  year : Nat
  /-- Day on which the calendar is published and submitted to ESMA. -/
  publishedOn : Date
  /-- Dates for unsolicited sovereign ratings and outlooks. -/
  unsolicited : List Date
  /-- Dates for solicited sovereign ratings and outlooks. -/
  solicited : List Date
  deriving Repr

/-- Art. 8a(3): published at the end of December for the following 12 months, at most three
    unsolicited dates, every date on a Friday within the period covered. -/
def SovereignCalendar.ok (c : SovereignCalendar) : Bool :=
  c.publishedOn.month == 12 && c.publishedOn.year + 1 == c.year &&
    c.unsolicited.length ≤ 3 &&
    (c.unsolicited ++ c.solicited).all (fun d => isFriday d && d.year == c.year)

/-- Art. 8a(3): a compliant calendar has at most three unsolicited dates. -/
theorem SovereignCalendar.unsolicited_le_three (c : SovereignCalendar) (h : c.ok = true) :
    c.unsolicited.length ≤ 3 := by
  simp only [SovereignCalendar.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Annex I Section D Part III point 3: publication (minute `t`) after the close of business
    of regulated markets (minute `close`) and at least one hour before their opening (minute
    `opening`), all counted on the same clock. -/
def publicationTimeOk (close opening t : Nat) : Bool := close ≤ t && t + 60 ≤ opening

/-- Annex I Section D Part III point 3: a valid publication time requires at least one hour
    between close and opening. -/
theorem publicationTime_gap (c o t : Nat) (h : publicationTimeOk c o t = true) : c + 60 ≤ o := by
  simp only [publicationTimeOk, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 8a(4): a deviation from the calendar is allowed only where necessary to comply with
    Arts. 8(2), 10(1) or 11(1) and with a detailed explanation. -/
def deviationAllowed (necessary explained : Bool) : Bool := necessary && explained

/-- Art. 8a(3) and (4): publication of a sovereign rating on day `d` complies with the
    calendar. -/
def publicationOnCalendar (c : SovereignCalendar) (unsolicitedRating : Bool) (d : Date)
    (necessary explained : Bool) : Bool :=
  (if unsolicitedRating then c.unsolicited.contains d else c.solicited.contains d) ||
    deviationAllowed necessary explained

/-! ## Several CRAs (Arts. 8c and 8d) -/

/-- Art. 8c(2)(a) to (f): links between two appointed CRAs. -/
structure PairLinks where
  /-- (a) same group. -/
  sameGroup : Bool
  /-- (b) shareholder or member of the other. -/
  shareholder : Bool
  /-- (c) voting rights in the other. -/
  votes : Bool
  /-- (d) power to appoint or remove board members of the other. -/
  appoints : Bool
  /-- (e) common board members. -/
  commonBoard : Bool
  /-- (f) control or dominant influence. -/
  controls : Bool
  deriving Repr

/-- Art. 8c(2): the two CRAs are independent of each other. -/
def PairLinks.independent (p : PairLinks) : Bool :=
  !(p.sameGroup || p.shareholder || p.votes || p.appoints || p.commonBoard || p.controls)

/-- Art. 8c(1), (2): at least two CRAs, every pair independent (pairs listed by the caller). -/
def doubleRatingOk (appointed : Nat) (pairs : List PairLinks) : Bool :=
  2 ≤ appointed && pairs.all PairLinks.independent

/-- Art. 8d(1), (3): CRA with no more than 10 % of total market share (group turnover from
    rating and ancillary services), in basis points. -/
def smallCRA (shareBp : Nat) : Bool := shareBp ≤ tenPercent

/-- Art. 8d(1): with two or more CRAs appointed, the issuer considers a small CRA (the duty to
    consider presupposes one available on ESMA's list); where none is appointed, this is
    documented in every case. -/
def art8dOk (appointedShares : List Nat) (documented : Bool) : Bool :=
  appointedShares.length < 2 || appointedShares.any smallCRA || documented

/-! ## ESAP (Art. 13a) -/

/-- Art. 13a(1): the date from which information is also submitted for ESAP. -/
def esapStart : Date := ⟨2028, 1, 10⟩

/-- Art. 13a(1): ESAP submission required for information made public on day `d`. -/
def esapRequired (d : Date) : Bool := decide (esapStart ≤ d)

/-! ## Registration (Arts. 15 to 18) -/

/-- Art. 15(4): last day for ESMA to assess completeness, 20 working days after receipt. -/
def completenessDay (hol : List Date) (receipt : Nat) : Nat :=
  MergerProcedure.addWorkingDays hol receipt 20

/-- Art. 16(2) and 17(2): typical grounds for extending the examination (endorsement,
    outsourcing, Art. 6(3) exemption); the list is not exhaustive ("in particular"). -/
def typicalExtensionGround (endorsement outsourcing exemption : Bool) : Bool :=
  endorsement || outsourcing || exemption

/-- Arts. 16(1) to (3) and 17(1) to (3): working days for the reasoned decision, 45 (group 55),
    plus 15 if ESMA extends the examination. -/
def examinationDays (group extended : Bool) : Nat :=
  (if group then 55 else 45) + (if extended then 15 else 0)

/-- Arts. 16(3) and 17(3): last day for the decision, counted from the completeness
    notification (day number). -/
def decisionDay (hol : List Date) (completeNotice : Nat) (group extended : Bool) : Nat :=
  MergerProcedure.addWorkingDays hol completeNotice (examinationDays group extended)

/-- Arts. 16(4) and 17(4): the decision takes effect on the fifth working day after adoption. -/
def effectDay (hol : List Date) (adoption : Nat) : Nat :=
  MergerProcedure.addWorkingDays hol adoption 5

/-- Art. 18(1): notification within five working days of adoption; Art. 18(3): the ESMA list
    is updated within the same period. -/
def notificationDay (hol : List Date) (adoption : Nat) : Nat :=
  MergerProcedure.addWorkingDays hol adoption 5

/-- Art. 18(3): the Commission publishes the updated list in the OJ within 30 days. -/
def ojPublicationDue (update : Date) : Date := update.addDays 30

/-- Arts. 16 and 17: the four possible periods. -/
theorem examinationDays_cases (g e : Bool) :
    examinationDays g e = 45 ∨ examinationDays g e = 60 ∨ examinationDays g e = 55 ∨
      examinationDays g e = 70 := by
  cases g <;> cases e <;> decide

/-- Arts. 16 and 17: the period is between 45 and 70 working days. -/
theorem examinationDays_bounds (g e : Bool) :
    45 ≤ examinationDays g e ∧ examinationDays g e ≤ 70 := by
  cases g <;> cases e <;> decide

/-- Arts. 16(2) and 17(2): an extension never shortens the deadline. -/
theorem decisionDay_extension (hol : List Date) (n : Nat) (g : Bool) :
    decisionDay hol n g false ≤ decisionDay hol n g true :=
  MergerProcedure.addWorkingDays_mono_days hol n (by cases g <;> decide)

/-- Arts. 16 and 17: a group has at least as long as a single CRA. -/
theorem decisionDay_group (hol : List Date) (n : Nat) (e : Bool) :
    decisionDay hol n false e ≤ decisionDay hol n true e :=
  MergerProcedure.addWorkingDays_mono_days hol n (by cases e <;> decide)

/-- Art. 16(3): the decision period lasts at least 45 calendar days. -/
theorem decisionDay_lower (hol : List Date) (n : Nat) (g e : Bool) :
    n + 45 ≤ decisionDay hol n g e := by
  have h1 := (examinationDays_bounds g e).1
  have h2 := MergerProcedure.add_le_addWorkingDays hol n (examinationDays g e)
  unfold decisionDay
  omega

/-- Art. 16(3): without holidays, 45 working days from a working day are nine weeks. -/
theorem decisionDay_nil (n : Nat) (h : n % 7 < 5) : decisionDay [] n false false = n + 63 :=
  MergerProcedure.addWorkingDays_nil_weeks n h 9

/-- Arts. 16(3) and 16(4): a decision adopted on the last day takes effect `k + 5` working days
    after the completeness notification. -/
theorem effect_chain (hol : List Date) (n : Nat) (g e : Bool) :
    effectDay hol (decisionDay hol n g e) =
      MergerProcedure.addWorkingDays hol n (examinationDays g e + 5) :=
  (MergerProcedure.addWorkingDays_add hol n _ 5).symm

/-- Art. 16(4): the decision takes effect after its adoption. -/
theorem adoption_lt_effect (hol : List Date) (a : Nat) : a < effectDay hol a := by
  have := MergerProcedure.add_le_addWorkingDays hol a 5
  unfold effectDay
  omega

/-! ## Fees and withdrawal (Arts. 19 and 20) -/

/-- Art. 19(1): the fees fully cover ESMA's necessary expenditure (the amounts are set by the
    Commission's delegated regulation under Art. 19(2), not modelled). -/
def feesCoverExpenditure (fees expenditure : Nat) : Bool := expenditure ≤ fees

/-- Art. 20(1)(a): no credit rating for the preceding six months on day `d`. -/
def dormant (lastRating d : Date) : Bool := decide (lastRating.addMonths 6 ≤ d)

/-- Art. 20(1): grounds on which ESMA shall withdraw the registration. -/
structure WithdrawalFacts where
  /-- (a) express renunciation. -/
  renounced : Bool
  /-- (a) last rating issued. -/
  lastRating : Date
  /-- (b) false statements or other irregular means. -/
  irregular : Bool
  /-- (c) registration conditions no longer met. -/
  conditionsLost : Bool
  deriving Repr

/-- Art. 20(1): ESMA shall withdraw the registration on day `d`. -/
def WithdrawalFacts.mustWithdraw (w : WithdrawalFacts) (d : Date) : Bool :=
  w.renounced || dormant w.lastRating d || w.irregular || w.conditionsLost

/-! ## Supervisory measures (Art. 24) -/

/-- Art. 24(4): last day on which ratings may still be used for regulatory purposes after a
    withdrawal or suspension made public on `published`: 10 working days if other registered
    CRAs rate the instrument or entity, otherwise three months, extendable by three months. -/
def transitionalUseEnd (hol : List Date) (published : Date) (otherRatings extended : Bool) :
    Date :=
  if otherRatings then MergerProcedure.periodEnd hol published 10
  else published.addMonths (if extended then 6 else 3)

/-- Art. 24(5): the decision is made public within 10 working days of adoption. -/
def publicationDay (hol : List Date) (adoption : Nat) : Nat :=
  MergerProcedure.addWorkingDays hol adoption 10

/-! ## Civil liability (Art. 35a) -/

/-- Art. 35a(1): the claimant. -/
inductive Claimant where
  /-- An investor relying on the rating. -/
  | investor
  /-- An issuer covered by the rating. -/
  | issuer
  deriving DecidableEq, Repr

/-- Art. 35a(1) and (2): facts of a damages claim. -/
structure Claim where
  /-- Investor or issuer. -/
  claimant : Claimant
  /-- An infringement listed in Annex III. -/
  annexIII : Bool
  /-- Committed intentionally or with gross negligence. -/
  intentOrGross : Bool
  /-- The infringement had an impact on the rating (Art. 35a(2): shown by the claimant). -/
  impact : Bool
  /-- Investor: reasonable reliance, under Art. 5a(1) or otherwise with due care. -/
  reasonableReliance : Bool
  /-- Issuer: it or its instruments are covered by the rating. -/
  covered : Bool
  /-- Issuer: the infringement was caused by misleading and inaccurate information from it. -/
  causedByIssuerInfo : Bool
  deriving Repr

/-- Art. 35a(1): the claim lies against the CRA. -/
def Claim.available (c : Claim) : Bool :=
  c.annexIII && c.intentOrGross && c.impact &&
    match c.claimant with
    | .investor => c.reasonableReliance
    | .issuer => c.covered && !c.causedByIssuerInfo

/-- Art. 35a(1): no claim for mere negligence. -/
theorem no_claim_without_fault (c : Claim) (h : c.intentOrGross = false) :
    c.available = false := by
  simp [Claim.available, h]

/-- Art. 35a(3): a contractual clause on the CRA's liability. -/
structure LiabilityClause where
  /-- The clause excludes liability altogether. -/
  exclusion : Bool
  /-- (a) reasonable and proportionate. -/
  reasonable : Bool
  /-- (b) allowed by the applicable national law. -/
  allowedByLaw : Bool
  deriving Repr

/-- Art. 35a(3): the clause has legal effect. -/
def LiabilityClause.effective (l : LiabilityClause) : Bool :=
  !l.exclusion && l.reasonable && l.allowedByLaw

/-- Art. 35a(3), second subparagraph: an exclusion of liability never has effect. -/
theorem exclusion_void (l : LiabilityClause) (h : l.exclusion = true) :
    l.effective = false := by
  simp [LiabilityClause.effective, h]

/-! ## Fines (Art. 36a, Annexes III and IV) -/

/-- The three sections of Annex III. -/
inductive AnnexSection where
  /-- I. Conflicts of interest, organisational or operational requirements. -/
  | conflicts
  /-- II. Obstacles to the supervisory activities. -/
  | obstacles
  /-- III. Disclosure provisions. -/
  | disclosure
  deriving DecidableEq, Repr

/-- A point of Annex III: section, number and letter suffix (0 none, 1 `a`, 2 `b`, ...). -/
structure Point where
  /-- Section of Annex III. -/
  sec : AnnexSection
  /-- Number of the point. -/
  num : Nat
  /-- Letter suffix, 0 if none. -/
  suf : Nat
  deriving DecidableEq, Repr

/-- Annex III as consolidated: every point of the three sections. -/
def allPoints : List Point :=
  (List.range 62).map (fun n => ⟨.conflicts, n + 1, 0⟩) ++
  [⟨.conflicts, 20, 1⟩, ⟨.conflicts, 22, 1⟩, ⟨.conflicts, 26, 1⟩, ⟨.conflicts, 26, 2⟩,
   ⟨.conflicts, 42, 1⟩, ⟨.conflicts, 42, 2⟩, ⟨.conflicts, 46, 1⟩, ⟨.conflicts, 49, 1⟩] ++
  [⟨.obstacles, 1, 0⟩, ⟨.obstacles, 2, 0⟩, ⟨.obstacles, 3, 0⟩, ⟨.obstacles, 3, 1⟩,
   ⟨.obstacles, 3, 2⟩, ⟨.obstacles, 3, 3⟩, ⟨.obstacles, 4, 0⟩, ⟨.obstacles, 4, 1⟩,
   ⟨.obstacles, 5, 0⟩, ⟨.obstacles, 6, 0⟩, ⟨.obstacles, 7, 0⟩, ⟨.obstacles, 8, 0⟩] ++
  (List.range 11).map (fun n => ⟨.disclosure, n + 1, 0⟩) ++
  [⟨.disclosure, 4, 1⟩, ⟨.disclosure, 4, 2⟩, ⟨.disclosure, 4, 3⟩]

/-- The nine brackets of basic amounts, Art. 36a(2)(a) to (i). -/
inductive Bracket where
  | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- Art. 36a(2): lower limit of the bracket, in cents. -/
def Bracket.minAmount : Bracket → Nat
  | .a => eur 500000 | .b => eur 300000 | .c => eur 100000 | .d => eur 50000
  | .e => eur 25000 | .f => eur 10000 | .g => eur 150000 | .h => eur 90000 | .i => eur 40000

/-- Art. 36a(2): upper limit of the bracket, in cents. -/
def Bracket.maxAmount : Bracket → Nat
  | .a => eur 750000 | .b => eur 450000 | .c => eur 200000 | .d => eur 150000
  | .e => eur 75000 | .f => eur 50000 | .g => eur 300000 | .h => eur 200000 | .i => eur 100000

/-- Art. 36a(2): each bracket has a lower limit below its upper limit. -/
theorem Bracket.min_lt_max (br : Bracket) : br.minAmount < br.maxAmount := by
  cases br <;> decide

/-- Art. 36a(2): the highest upper limit is EUR 750 000. -/
theorem Bracket.max_le (br : Bracket) : br.maxAmount ≤ eur 750000 := by
  cases br <;> decide

/-- Art. 36a(2)(a) to (i): the points of Annex III listed in each bracket. -/
def Bracket.lists : Bracket → Point → Bool
  | .a, ⟨.conflicts, n, s⟩ =>
      (s == 0 && [1, 2, 3, 4, 5, 11, 12, 13, 14, 15, 19, 20, 23, 28, 30, 32, 33, 35, 41, 43, 50,
        51, 55, 56, 57, 58, 59, 60, 61, 62].contains n) || (n == 26 && 1 ≤ s && s ≤ 4)
  | .b, ⟨.conflicts, n, s⟩ =>
      (s == 0 && [6, 7, 8, 16, 17, 18, 21, 22, 24, 25, 27, 29, 31, 34, 37, 38, 39, 40, 42, 52,
        53, 54].contains n) || (n == 22 && s == 1) || (n == 42 && (s == 1 || s == 2)) ||
        (45 ≤ n && n ≤ 48) || (n == 49 && s ≤ 1)
  | .c, ⟨.conflicts, n, s⟩ => s == 0 && [9, 10, 26, 36, 44, 53].contains n
  | .d, ⟨.obstacles, n, s⟩ => s == 0 && [1, 6, 7, 8, 9].contains n
  | .e, ⟨.obstacles, n, s⟩ => (n == 2 && s == 0) || (n == 3 && 1 ≤ s) || n == 4 ||
      (n == 5 && s == 0)
  | .f, ⟨.obstacles, n, s⟩ => n == 3 && s == 0
  | .g, ⟨.disclosure, n, s⟩ => s == 0 && [1, 2, 3, 11].contains n
  | .h, ⟨.conflicts, n, s⟩ => n == 20 && s == 1
  | .h, ⟨.disclosure, n, s⟩ => (n == 4 && s ≤ 3) || (s == 0 && [6, 8, 10].contains n)
  | .i, ⟨.disclosure, n, s⟩ => s == 0 && [5, 7, 9].contains n
  | _, _ => false

/-- Art. 36a(1): a fine is due where the Board of Supervisors finds an Annex III infringement
    committed intentionally or negligently. -/
def fineDue (annexIII intentOrNegligent : Bool) : Bool := annexIII && intentOrNegligent

/-- Art. 36a(2): the brackets listing a point of Annex III. -/
def brackets (p : Point) : List Bracket :=
  [Bracket.a, .b, .c, .d, .e, .f, .g, .h, .i].filter (fun br => br.lists p)

/-- Art. 36a(2): every point of Annex III has a bracket. -/
theorem every_point_has_bracket : allPoints.all (fun p => !(brackets p).isEmpty) = true := by
  decide

/-- Art. 36a(2): point 53 of Section I is the only point listed in two brackets ((b) and (c)). -/
theorem only_point53_twice :
    allPoints.filter (fun p => 2 ≤ (brackets p).length) = [⟨.conflicts, 53, 0⟩] := by
  decide

/-- Art. 36a(2), second subparagraph: basic amount by turnover of the preceding business year
    (cents): lower end below EUR 10 million, middle up to EUR 50 million, higher end above. -/
def basicAmount (br : Bracket) (turnover : Nat) : Nat :=
  if turnover < 1000000000 then br.minAmount
  else if turnover ≤ 5000000000 then (br.minAmount + br.maxAmount) / 2
  else br.maxAmount

/-- Art. 36a(2): the basic amount lies within the bracket. -/
theorem basicAmount_bounds (br : Bracket) (t : Nat) :
    br.minAmount ≤ basicAmount br t ∧ basicAmount br t ≤ br.maxAmount := by
  have hb := Bracket.min_lt_max br
  unfold basicAmount
  by_cases h1 : t < 1000000000 <;> by_cases h2 : t ≤ 5000000000 <;>
    simp only [h1, h2, ↓reduceIte] <;> omega

/-- Art. 36a(2): a higher turnover never lowers the basic amount. -/
theorem basicAmount_mono (br : Bracket) {t u : Nat} (h : t ≤ u) :
    basicAmount br t ≤ basicAmount br u := by
  have hb := Bracket.min_lt_max br
  unfold basicAmount
  by_cases h1 : t < 1000000000 <;> by_cases h2 : t ≤ 5000000000 <;>
    by_cases h3 : u < 1000000000 <;> by_cases h4 : u ≤ 5000000000 <;>
    simp only [h1, h2, h3, h4, ↓reduceIte] <;> omega

/-- Annex IV Part I: aggravating factors. -/
inductive Aggravating where
  /-- Point 1: each repetition of the infringement (1,1 per repetition). -/
  | repeated
  /-- Point 2: committed for more than six months (1,5). -/
  | overSixMonths
  /-- Point 3: systemic weaknesses revealed (2,2). -/
  | systemic
  /-- Point 4: negative impact on the quality of ratings (1,5). -/
  | qualityImpact
  /-- Point 5: committed intentionally (2). -/
  | intentional
  /-- Point 6: no remedial action since identification (1,7). -/
  | noRemedy
  /-- Point 7: senior management did not cooperate (1,5). -/
  | noCooperation
  deriving DecidableEq, Repr

/-- Annex IV Part I: the coefficient, in thousandths. -/
def Aggravating.coef : Aggravating → Nat
  | .repeated => 1100 | .overSixMonths => 1500 | .systemic => 2200 | .qualityImpact => 1500
  | .intentional => 2000 | .noRemedy => 1700 | .noCooperation => 1500

/-- Annex IV Part II: mitigating factors. -/
inductive Mitigating where
  /-- Point 1: Section II or III infringement lasting fewer than 10 working days (0,9). -/
  | shortObstacleOrDisclosure
  /-- Point 2: all necessary preventive measures taken (0,7). -/
  | preventive
  /-- Point 3: brought quickly, effectively and completely to ESMA's attention (0,4). -/
  | selfReported
  /-- Point 4: voluntary measures against repetition (0,6). -/
  | voluntaryMeasures
  deriving DecidableEq, Repr

/-- Annex IV Part II: the coefficient, in thousandths. -/
def Mitigating.coef : Mitigating → Nat
  | .shortObstacleOrDisclosure => 900 | .preventive => 700 | .selfReported => 400
  | .voluntaryMeasures => 600

/-- Annex IV Part II point 1: only for Section II or III infringements of fewer than 10
    working days. -/
def Mitigating.eligible (p : Point) (durationWorkingDays : Nat) : Mitigating → Bool
  | .shortObstacleOrDisclosure => p.sec != .conflicts && durationWorkingDays < 10
  | _ => true

/-- Helper for Art. 36a(3): sum of a list of amounts. -/
def total (l : List Nat) : Nat := l.foldr (· + ·) 0

/-- Art. 36a(3): basic amount plus each aggravating difference, minus each mitigating
    difference (each difference rounded down to the cent). -/
def adjustedAmount (basic : Nat) (aggs : List Aggravating) (mits : List Mitigating) : Nat :=
  basic + total (aggs.map (fun g => basic * (g.coef - 1000) / 1000)) -
    total (mits.map (fun m => basic * (1000 - m.coef) / 1000))

/-- Art. 36a(3): without mitigating factors the amount is at least the basic amount. -/
theorem adjusted_ge_basic (basic : Nat) (aggs : List Aggravating) :
    basic ≤ adjustedAmount basic aggs [] := by
  show basic ≤ basic + _ - 0
  omega

/-- Art. 36a(3): without aggravating factors the amount is at most the basic amount. -/
theorem adjusted_le_basic (basic : Nat) (mits : List Mitigating) :
    adjustedAmount basic [] mits ≤ basic := by
  show basic + 0 - _ ≤ basic
  omega

/-- Annex IV: counterexample, three mitigating factors (0,7, 0,4, 0,6) remove 130 % of the
    basic amount; the text sets no floor, so the adjusted amount is zero. -/
theorem mitigation_to_zero :
    adjustedAmount (eur 500000) [] [.preventive, .selfReported, .voluntaryMeasures] = 0 := by
  decide

/-- Art. 36a(4), first subparagraph: the cap of 20 % of the preceding year's turnover. -/
def capAmount (turnover : Nat) : Nat := turnover * 2000 / 10000

/-- Art. 36a(4), first subparagraph: the fine after the cap and the floor of the financial
    benefit (the cap prevails, see Assumptions). -/
def finalFine (adjusted turnover benefit : Nat) : Nat :=
  min (max adjusted benefit) (capAmount turnover)

/-- Art. 36a(4): the fine never exceeds 20 % of turnover. -/
theorem finalFine_le_cap (a t bn : Nat) : finalFine a t bn ≤ capAmount t :=
  Nat.min_le_right _ _

/-- Art. 36a(4): the fine is at least the financial benefit when the cap allows it. -/
theorem benefit_le_finalFine (a t bn : Nat) (h : bn ≤ capAmount t) : bn ≤ finalFine a t bn := by
  unfold finalFine
  omega

/-- Art. 36a(4): counterexample, a benefit above the cap cannot be recovered in full. -/
theorem cap_beats_benefit (a t bn : Nat) (h : capAmount t < bn) : finalFine a t bn < bn := by
  have := finalFine_le_cap a t bn
  omega

/-- Art. 36a(1) to (4): the fine for one infringement. -/
def fineFor (br : Bracket) (turnover : Nat) (aggs : List Aggravating) (mits : List Mitigating)
    (benefit : Nat) : Nat :=
  finalFine (adjustedAmount (basicAmount br turnover) aggs mits) turnover benefit

/-- Art. 36a(4), second subparagraph: one act constituting several infringements, only the
    higher fine applies. -/
def fineForAct (fines : List Nat) : Nat := fines.foldr max 0

/-- Art. 36a(4), second subparagraph: the applicable fine is at least each computed fine. -/
theorem le_fineForAct (fines : List Nat) (x : Nat) (h : x ∈ fines) : x ≤ fineForAct fines := by
  induction fines with
  | nil => cases h
  | cons y ys ih =>
    simp only [fineForAct, List.foldr] at *
    cases h with
    | head => exact Nat.le_max_left _ _
    | tail _ h' => exact Nat.le_trans (ih h') (Nat.le_max_right _ _)

/-- Art. 36a(4), second subparagraph: a bound on every computed fine (such as the
    20 % cap) also bounds the applicable fine. -/
theorem fineForAct_le_cap (fines : List Nat) (c : Nat) (h : ∀ x ∈ fines, x ≤ c) :
    fineForAct fines ≤ c := by
  induction fines with
  | nil => exact Nat.zero_le _
  | cons y ys ih =>
    simp only [fineForAct, List.foldr] at *
    exact Nat.max_le.mpr ⟨h y (List.Mem.head _),
      ih (fun x hx => h x (List.Mem.tail _ hx))⟩

/-- Art. 36b(3): daily periodic penalty payment, 3 % of the average daily turnover (2 % of the
    average daily income for a natural person). -/
def periodicPenaltyDaily (naturalPerson : Bool) (avgDaily : Nat) : Nat :=
  avgDaily * (if naturalPerson then 200 else 300) / 10000

/-- Art. 36b(4): last day on which a periodic penalty payment may run, six months after
    notification of the decision. -/
def periodicPenaltyEnd (notified : Date) : Date := notified.addMonths 6

/-- Art. 36b(3): the daily amount for a natural person never exceeds that for a legal person
    with the same average. -/
theorem periodic_natural_le (x : Nat) :
    periodicPenaltyDaily true x ≤ periodicPenaltyDaily false x := by
  simp only [periodicPenaltyDaily, ↓reduceIte]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))

/-! ## Records (Annex I Section B point 8) -/

/-- Annex I Section B point 8: records kept at least five years and, after withdrawal of the
    registration, at least three further years (the later end, see Assumptions). -/
def recordsKeptUntil (created : Date) (withdrawn : Option Date) : Date :=
  match withdrawn with
  | none => created.addMonths 60
  | some w =>
    if (created.addMonths 60) ≤ w.addMonths 36 then w.addMonths 36 else created.addMonths 60

/-! ## Entry into force (Art. 41) -/

/-- Art. 41: publication in OJ L 302 of 17 November 2009. -/
def published : Date := ⟨2009, 11, 17⟩

/-- Art. 41: entry into force on the twentieth day following publication, 7 December 2009. -/
theorem entryIntoForce :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2009, 12, 7⟩ := by
  decide

end EuLaw.Finance.CreditRatingAgencies
