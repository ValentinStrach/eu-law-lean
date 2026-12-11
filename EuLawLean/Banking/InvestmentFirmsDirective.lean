import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Banking.Prudential
import EuLawLean.Banking.InvestmentFirms

/-!
# Directive (EU) 2019/2034: prudential supervision of investment firms (IFD)

Directive (EU) 2019/2034 of the European Parliament and of the Council of 27 November 2019 on
the prudential supervision of investment firms and amending Directives 2002/87/EC, 2009/65/EC,
2011/61/EU, 2013/36/EU, 2014/59/EU and 2014/65/EU, OJ L 314, 5.12.2019, p. 64,
ELI <http://data.europa.eu/eli/dir/2019/2034/oj>, retrieved from CELLAR (CELEX 32019L2034) on
11 December 2026.

## Version and amendments

Consolidated version 02019L2034-20241224. It includes both amending acts recorded by CELLAR:
Directive (EU) 2023/2864 (M1, which inserted Art. 44a on the European single access point) and
Directive (EU) 2024/2994 (M2, concentration risk towards central counterparties: Arts. 3(1)(34)
and (35), 26(1)(b), 29(1)(e), 36(1), 39(2)(n)), and the corrigendum OJ L 405, 2.12.2020 (C1).
CELLAR records no later amending act, so the consolidated text is the text in force.
Pending proposals were not checked against their text; none is modelled.

This module builds on `EuLaw.Banking.InvestmentFirms` (the IFR, Regulation (EU) 2019/2033): the
initial capital of Art. 9 is the same function as the IFR Art. 14 permanent minimum capital
requirement (`InvestmentFirms.permanentMinimumCapital`), which already read Art. 9.

## Checked figures and rules

* Art. 2(2): Titles IV and V do not apply to the investment firms of IFR Art. 1(2) and (5)
  (supervised under CRD Titles VII and VIII instead).
* Art. 5(1), (2), (4): the competent authority may apply the CRR to a firm carrying out points
  (3) or (6) of Section A of MiFID Annex I with consolidated assets of at least EUR 5 billion
  (average of the previous 12 months) where it is systemic, a clearing member or the authority
  finds it justified; never to commodity and emission allowance dealers, collective investment
  undertakings or insurance undertakings; the decision ceases when the threshold is no longer met
  over 12 consecutive months.
* Art. 9(1): EUR 750 000 for points (3) and (6) of Section A. Art. 9(2): EUR 75 000 for points
  (1), (2), (4), (5) and (7) without permission to hold client money or securities. Art. 9(4):
  EUR 750 000 for an OTF operator (point (9)) that deals or may deal on own account. Art. 9(3):
  EUR 150 000 otherwise.
* Art. 10: from 26 June 2021, references to the initial capital of investment firms in CRD
  Arts. 28 and 30 read as Art. 9(1); in CRD Arts. 29 and 31 as Art. 9(2), (3) or (4).
* Art. 13(5): EBA decides within one month in a home-host disagreement.
* Art. 18(2)(d) to (f): pecuniary sanctions of up to 10 % of total annual net turnover or twice
  the profits gained or losses avoided (legal persons), and up to EUR 5 000 000 (natural persons).
* Art. 20(3), (4): anonymous publication in three cases; publication kept for at least five
  years.
* Art. 24: internal capital and liquid assets assessment for firms that are not small and
  non-interconnected (SNI); an SNI only on request of the authority.
* Art. 25(1) to (4): Section 2 (Arts. 26 to 34) does not apply to SNIs; it ceases to apply six
  months after the conditions are met without interruption and notification; a firm that ceases
  to be an SNI complies within 12 months of the assessment; Art. 32 applies to remuneration for
  the financial year following that of the assessment.
* Art. 28(4), Art. 33(1): a risk committee and a remuneration committee for firms above the
  Art. 32(4)(a) threshold.
* Art. 29(3): SNIs remain subject to Art. 29(1)(a), (c) and (d).
* Art. 30(1): staff whose professional activities have a material impact on the risk profile
  (senior management, risk takers, control functions, and employees earning at least the lowest
  remuneration of senior management or risk takers).
* Art. 31(a): no variable remuneration to the management body of a firm that benefits from
  extraordinary public financial support.
* Art. 32(1)(j): at least 50 % of variable remuneration in instruments; (l): at least 40 %
  deferred over three to five years, at least 60 % for a particularly high amount; Art. 32(3):
  deferral vests no faster than pro rata; discretionary pension benefits held or retained for
  five years.
* Art. 32(4): (j), (l) and 32(3) third subparagraph do not apply to (a) a firm whose on and
  off-balance sheet assets are on average equal to or less than EUR 100 million over the
  preceding four years, or (b) an individual whose annual variable remuneration does not exceed
  EUR 50 000 and not more than one fourth of total annual remuneration. Art. 32(5): a Member
  State may raise the threshold to at most EUR 300 million where the firm is not one of the
  three largest, has no or simplified recovery planning obligations, trading book business up to
  EUR 150 million and derivative business up to EUR 100 million. Art. 32(6): it may lower it.
* Art. 34(4): reporting of persons remunerated EUR 1 million or more, in brackets of
  EUR 1 million.
* Art. 37(1): review of internal models at least every three years.
* Art. 38(b): measures where a breach is likely within the next 12 months.
* Art. 39(2)(c): a restoration plan within one year.
* Art. 40(1) to (4), (7): the additional own funds requirement only on one of the grounds
  (a) to (e); ground (a) only where the capital considered adequate exceeds the IFR own funds
  requirement; its level is the difference; at least three quarters in Tier 1 and at least
  three quarters of that Tier 1 in CET1, not used for the IFR Art. 11(1) requirements; SNIs
  case by case.
* Art. 41: guidance on additional own funds for firms that are not SNIs.
* Art. 42(1), (3): specific liquidity requirement for non-SNIs and for SNIs not exempted under
  IFR Art. 43(1); level is the difference with the IFR Part Five requirement.
* Art. 44a(1), (3): ESAP submission from 10 January 2030; collection body designated by
  9 January 2030.
* Art. 62(6) (CRD Art. 8a(1), (3)): an undertaking of CRR Art. 4(1)(1)(b) applies for a credit
  institution authorisation when its 12-month average total assets reach EUR 30 billion, or when
  below that the group total of such undertakings below EUR 30 billion each reaches
  EUR 30 billion; undertakings active on 24 December 2019 apply by 27 December 2020.
  Art. 64(7) (MiFID Art. 95a): notification when envisaged total assets reach EUR 30 billion.
* Art. 67(1): transposition by 26 June 2021 and application from 26 June 2021; Art. 62(6) as
  regards CRD Art. 8a(3) by 27 December 2020; Art. 64(5) from 26 March 2020.
* Art. 68: entry into force on the twentieth day after publication (OJ L 314, 5.12.2019), so
  25 December 2019.

Not modelled: Arts. 1, 3, 4, 6 to 8, 11, 12, 14 to 17, 19, 21 to 23, 26, 27, 35, 36, 43 to 61
(cooperation, professional secrecy, group supervision and colleges, third countries, delegated
acts), the qualitative principles of Arts. 30(1)(a) to (k) and 32(1)(a) to (i), (k), (m), (n)
and 32(2), Arts. 63, 65, 66, 69 and the other amendments of Arts. 62 and 64. CJEU: CELLAR links
no judgment to the Directive.

## Assumptions

* Art. 9: a licence with no service listed is treated by the shared IFR function as a
  Art. 9(2) firm; it is not a real authorisation.
* Art. 10(b): the firms covered by CRD Arts. 29 and 31 are taken to have the initial capital of
  their own licence under Art. 9.
* Art. 18(2)(d), (e): the maximum for a legal person is the higher of the two caps (the profit
  cap only where the profit or loss avoided can be determined); 10 % is rounded down.
* Art. 30(1): the "material impact" condition qualifies every listed category.
* Art. 32(1)(l): the three-to-five-year period is checked only where something is deferred.
* Art. 32(4)(a): the four-year average is the mean of the input values (one per year).
* Art. 32(6): a lowered threshold is taken as appropriate (the Member State's judgment).
* Art. 40(4)(b): "three quarters of the Tier 1 capital" is read as three quarters of the Tier 1
  required by point (a), so CET1 of at least 9/16 of the requirement.
* Art. 40(4)(c): the own funds allocated to the additional requirement are a separate slice of
  each tier; the remaining own funds must cover the IFR own funds requirement D.
* Dates with "within" a period of months are computed with `Date.addMonths`.
-/

namespace EuLaw.Banking.InvestmentFirmsDirective

open EuLaw.Time
open EuLaw.Banking.InvestmentFirms (eur Licence permanentMinimumCapital isDealingOrUnderwriting
  isLimitedService)
open EuLaw.Finance.MiFID (InvestmentService)

/-! ## Scope (Art. 2) -/

/-- Art. 2(2): Titles IV and V apply unless the firm applies the CRR under IFR Art. 1(2) or has
    been allowed to apply it under IFR Art. 1(5). -/
def titlesIVandVApply (s : InvestmentFirms.ScopeFacts) (art1_5 : Bool) : Bool :=
  !(InvestmentFirms.appliesCRR s || art1_5)

/-- Art. 2(2): a firm under IFR Art. 1(2) is outside Titles IV and V. -/
theorem titles_not_for_crr_firms (s : InvestmentFirms.ScopeFacts) (b : Bool)
    (h : InvestmentFirms.appliesCRR s = true) : titlesIVandVApply s b = false := by
  simp [titlesIVandVApply, h]

/-- Art. 2(1), (2): a firm that neither deals on own account nor underwrites, and has not opted
    under IFR Art. 1(5), is supervised under Titles IV and V. -/
theorem titles_apply_no_dealing (s : InvestmentFirms.ScopeFacts)
    (h : s.dealsOrUnderwrites = false) : titlesIVandVApply s false = true := by
  simp [titlesIVandVApply, InvestmentFirms.no_dealing_no_crr s h]

/-! ## Discretion to apply the CRR (Art. 5) -/

/-- Art. 5(1): EUR 5 billion of consolidated assets (cents). -/
def art5Threshold : Nat := eur 5000000000

/-- Art. 5(1), (2): facts for the authority's discretion. -/
structure Art5Facts where
  /-- Art. 5(1): carries out points (3) or (6) of Section A of MiFID Annex I. -/
  dealsOrUnderwrites : Bool
  /-- Art. 5(2): commodity and emission allowance dealer, CIU or insurance undertaking. -/
  excludedType : Bool := false
  /-- Art. 5(1): consolidated assets, average of the previous 12 months (cents). -/
  avgConsolidatedAssets : Nat
  /-- Art. 5(1)(a): failure or distress could lead to systemic risk. -/
  systemicScale : Bool := false
  /-- Art. 5(1)(b): clearing member. -/
  clearingMember : Bool := false
  /-- Art. 5(1)(c): justified in light of size, nature, scale and complexity. -/
  justified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): the authority may decide to apply the CRR. -/
def mayApplyCRR (f : Art5Facts) : Bool :=
  f.dealsOrUnderwrites && !f.excludedType && decide (art5Threshold ≤ f.avgConsolidatedAssets) &&
    (f.systemicScale || f.clearingMember || f.justified)

/-- Art. 5(1): no decision below EUR 5 billion. -/
theorem mayApplyCRR_threshold (f : Art5Facts) (h : mayApplyCRR f = true) :
    art5Threshold ≤ f.avgConsolidatedAssets := by
  unfold mayApplyCRR at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 5(2): never for the excluded types. -/
theorem mayApplyCRR_excluded (f : Art5Facts) (h : f.excludedType = true) :
    mayApplyCRR f = false := by
  simp [mayApplyCRR, h]

/-- Art. 5(1) with IFR Art. 1(2)(c): the IFR scope facts of a firm subject to a decision. -/
def toScopeFacts (f : Art5Facts) (decided : Bool) : InvestmentFirms.ScopeFacts :=
  { dealsOrUnderwrites := f.dealsOrUnderwrites, excludedType := f.excludedType,
    consolidatedAssets := f.avgConsolidatedAssets, art5Decision := decided }

/-- Art. 5(1) with IFR Art. 1(2)(c): a decision lawfully taken makes the firm apply the CRR. -/
theorem art5_decision_appliesCRR (f : Art5Facts) (h : mayApplyCRR f = true) :
    InvestmentFirms.appliesCRR (toScopeFacts f true) = true := by
  unfold mayApplyCRR at h
  simp only [Bool.and_eq_true] at h
  simp [InvestmentFirms.appliesCRR, toScopeFacts, h.1.1.1, h.1.1.2]

/-- Art. 5(4) second subparagraph: the decision ceases when the 12-month average falls below
    the threshold. -/
def decisionLapses (avg12 : Nat) : Bool := decide (avg12 < art5Threshold)

/-! ## Authorisation as a credit institution (Art. 62(6), CRD Art. 8a; Art. 64(7)) -/

/-- Art. 62(6) (CRD Art. 8a(1)): EUR 30 billion of total assets (cents). -/
def crd8aThreshold : Nat := eur 30000000000

/-- Art. 5(1), IFR Art. 1(2) and CRD Art. 8a(1): the three thresholds are ordered
    (EUR 5, 15 and 30 billion). -/
theorem thresholds_ordered :
    art5Threshold < InvestmentFirms.crrThreshold ∧ InvestmentFirms.crrThreshold < crd8aThreshold :=
  by decide

/-- Art. 62(6) (CRD Art. 8a(1)): facts of an investment firm. -/
structure Art8aFacts where
  /-- CRD Art. 8a(1): an undertaking of CRR Art. 4(1)(1)(b) (input). -/
  crrPoint1b : Bool
  /-- CRD Art. 8a(1)(a): average of monthly total assets over 12 consecutive months (cents). -/
  avgTotalAssets : Nat
  /-- CRD Art. 8a(1)(b): group total of undertakings below EUR 30 billion each carrying out
      points (3) and (6) (cents). -/
  groupAssetsSmall : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 62(6) (CRD Art. 8a(1)(a), (b)): the undertaking must apply for authorisation as a
    credit institution. -/
def mustApplyAsCreditInstitution (f : Art8aFacts) : Bool :=
  f.crrPoint1b &&
    (decide (crd8aThreshold ≤ f.avgTotalAssets) ||
      (decide (f.avgTotalAssets < crd8aThreshold) && decide (crd8aThreshold ≤ f.groupAssetsSmall)))

/-- Art. 62(6) (CRD Art. 8a(1)(a)): more assets never remove the obligation. -/
theorem mustApply_mono (f : Art8aFacts) (a : Nat) (ha : f.avgTotalAssets ≤ a)
    (h : mustApplyAsCreditInstitution f = true) :
    mustApplyAsCreditInstitution { f with avgTotalAssets := a } = true := by
  simp only [mustApplyAsCreditInstitution, Bool.and_eq_true, Bool.or_eq_true,
    decide_eq_true_eq] at h ⊢
  obtain ⟨h0, h1 | ⟨_, h2⟩⟩ := h
  · exact ⟨h0, Or.inl (by omega)⟩
  · by_cases hc : crd8aThreshold ≤ a
    · exact ⟨h0, Or.inl hc⟩
    · exact ⟨h0, Or.inr ⟨by omega, h2⟩⟩

/-- Art. 62(6) (CRD Art. 8a(1)(a)) with IFR Art. 1(2)(a): a firm above EUR 30 billion already
    applies the CRR. -/
theorem crd8a_implies_crr (s : InvestmentFirms.ScopeFacts) (h0 : s.dealsOrUnderwrites = true)
    (h1 : s.excludedType = false) (h : crd8aThreshold ≤ s.consolidatedAssets) :
    InvestmentFirms.appliesCRR s = true := by
  have hc : InvestmentFirms.crrThreshold ≤ s.consolidatedAssets :=
    Nat.le_trans (Nat.le_of_lt thresholds_ordered.2) h
  simp [InvestmentFirms.appliesCRR, h0, h1, hc]

/-- Art. 62(6) (CRD Art. 8a(3)): undertakings active as investment firms on this date. -/
def crd8a3ActiveOn : Date := ⟨2019, 12, 24⟩

/-- Art. 62(6) (CRD Art. 8a(3)) and Art. 67(1): they apply for authorisation by this date. -/
def crd8a3ApplyBy : Date := ⟨2020, 12, 27⟩

/-- Art. 64(7) (MiFID Art. 95a): the MiFID authority informs the CRD authority where the
    envisaged total assets of a pending applicant reach EUR 30 billion. -/
def art95aNotify (envisagedAssets : Nat) : Bool := decide (crd8aThreshold ≤ envisagedAssets)

/-! ## Initial capital (Arts. 9 and 10) -/

/-- Art. 9(1) to (4): initial capital required for authorisation (cents); the same function
    as the IFR Art. 14 permanent minimum capital requirement. -/
def initialCapital (l : Licence) : Nat := permanentMinimumCapital l

/-- Art. 9 with IFR Art. 14: initial capital and permanent minimum capital coincide. -/
theorem initialCapital_eq_pmc (l : Licence) : initialCapital l = permanentMinimumCapital l := rfl

/-- Art. 9(1) to (3): EUR 75 000 < EUR 150 000 < EUR 750 000. -/
theorem levels_ordered : eur 75000 < eur 150000 ∧ eur 150000 < eur 750000 := by decide

/-- Art. 9(1): dealing on own account or underwriting on a firm commitment basis requires
    EUR 750 000. -/
theorem art9_1 (l : Licence) (s : InvestmentService) (hs : s ∈ l.services)
    (h : isDealingOrUnderwriting s = true) : initialCapital l = eur 750000 := by
  have : l.services.any isDealingOrUnderwriting = true := List.any_eq_true.mpr ⟨s, hs, h⟩
  simp [initialCapital, permanentMinimumCapital, this]

/-- Art. 9(4): an OTF operator that deals or may deal on own account requires EUR 750 000. -/
theorem art9_4 (l : Licence) (h1 : InvestmentService.operationOTF ∈ l.services)
    (h2 : l.otfDealsOwnAccount = true) : initialCapital l = eur 750000 := by
  unfold initialCapital permanentMinimumCapital
  split
  · rfl
  · simp [h1, h2]

/-- Art. 9(2): only limited services and no client money or securities: EUR 75 000. -/
theorem art9_2 (l : Licence) (hall : l.services.all isLimitedService = true)
    (hc : l.holdsClientAssets = false) : initialCapital l = eur 75000 := by
  have h1 : l.services.any isDealingOrUnderwriting = false := by
    cases h : l.services.any isDealingOrUnderwriting with
    | false => rfl
    | true =>
      obtain ⟨s, hs, hd⟩ := List.any_eq_true.mp h
      have hl := List.all_eq_true.mp hall s hs
      cases s <;> simp [isDealingOrUnderwriting, isLimitedService] at hd hl
  have h2 : InvestmentService.operationOTF ∉ l.services := fun hm => by
    have hl := List.all_eq_true.mp hall _ hm
    simp [isLimitedService] at hl
  simp [initialCapital, permanentMinimumCapital, h1, h2, hall, hc]

/-- Art. 9(3): a firm permitted to hold client assets, outside Art. 9(1) and (4): EUR 150 000. -/
theorem art9_3_client_assets (l : Licence) (h1 : l.services.any isDealingOrUnderwriting = false)
    (h2 : l.otfDealsOwnAccount = false) (h3 : l.holdsClientAssets = true) :
    initialCapital l = eur 150000 := by
  simp [initialCapital, permanentMinimumCapital, h1, h2, h3]

/-- Art. 9: the initial capital is at least EUR 75 000. -/
theorem initialCapital_ge (l : Licence) : eur 75000 ≤ initialCapital l :=
  InvestmentFirms.pmc_ge l

/-- Art. 9: the initial capital is at most EUR 750 000. -/
theorem initialCapital_le (l : Licence) : initialCapital l ≤ eur 750000 := by
  rcases InvestmentFirms.pmc_levels l with h | h | h <;>
    (unfold initialCapital; rw [h]; decide)

/-- Art. 9(2), (3): a permission to hold client money or securities never lowers the initial
    capital. -/
theorem clientAssets_not_lower (l : Licence) :
    initialCapital l ≤ initialCapital { l with holdsClientAssets := true } := by
  simp only [initialCapital, permanentMinimumCapital]
  by_cases a : l.services.any isDealingOrUnderwriting = true <;>
    by_cases b : InvestmentService.operationOTF ∈ l.services <;>
    by_cases b2 : l.otfDealsOwnAccount = true <;>
    by_cases c : l.services.all isLimitedService = true <;>
    by_cases d : l.holdsClientAssets = true <;>
    simp [a, b, b2, c, d, eur]

/-- Art. 9 with IFR Art. 11(1)(b): the own funds requirement D never falls below the initial
    capital (the permanent minimum capital requirement is one of its components). -/
theorem initialCapital_le_D (l : Licence) (sni : Bool) (c : InvestmentFirms.Components)
    (h : c.permanentMinimum = initialCapital l) :
    initialCapital l ≤ InvestmentFirms.ownFundsRequirement sni c := by
  rw [← h]; exact InvestmentFirms.permanentMinimum_le sni c

/-- Art. 10: the CRD provisions whose references to initial capital are redirected. -/
inductive CrdReference where
  /-- Art. 10(a): CRD Art. 28. -/
  | art28
  /-- Art. 10(b): CRD Art. 29. -/
  | art29
  /-- Art. 10(c): CRD Art. 30. -/
  | art30
  /-- Art. 10(b): CRD Art. 31. -/
  | art31
  deriving DecidableEq, Repr

/-- Art. 10: from this date the references are construed as references to Art. 9. -/
def referencesFrom : Date := ⟨2021, 6, 26⟩

/-- Art. 10(a) to (c): the amount a redirected reference points to (cents). -/
def crdReferenceAmount (r : CrdReference) (l : Licence) : Nat :=
  match r with
  | .art28 | .art30 => eur 750000
  | .art29 | .art31 => initialCapital l

/-- Art. 10: no redirected reference exceeds the Art. 9(1) amount. -/
theorem crdReference_le (r : CrdReference) (l : Licence) :
    crdReferenceAmount r l ≤ eur 750000 := by
  cases r <;> simp [crdReferenceAmount, initialCapital_le]

/-! ## Cooperation, sanctions and publication (Arts. 13, 18, 20) -/

/-- Art. 13(5): EBA adopts its decision within one month of the referral. -/
def ebaDecisionDue (referral : Date) : Date := referral.addMonths 1

/-- Art. 18(2)(f): maximum pecuniary sanction for a natural person (cents). -/
def maxFineNaturalPerson : Nat := eur 5000000

/-- Art. 18(2)(d), (e): maximum pecuniary sanction for a legal person (cents): 10 % of total
    annual net turnover or twice the profits gained or losses avoided, where determinable. -/
def maxFineLegalPerson (turnover : Nat) (profit : Option Nat) : Nat :=
  max (turnover / 10) (2 * profit.getD 0)

/-- Art. 18(2)(d): the turnover cap is always available. -/
theorem turnover_cap_le (t : Nat) (p : Option Nat) : t / 10 ≤ maxFineLegalPerson t p :=
  Nat.le_max_left _ _

/-- Art. 18(2)(d): a larger turnover never lowers the maximum. -/
theorem maxFineLegalPerson_mono (t t' : Nat) (p : Option Nat) (h : t ≤ t') :
    maxFineLegalPerson t p ≤ maxFineLegalPerson t' p := by
  unfold maxFineLegalPerson
  have : t / 10 ≤ t' / 10 := Nat.div_le_div_right h
  omega

/-- Art. 20(3)(a) to (c): publication on an anonymous basis. -/
def publishAnonymously (personalDataDisproportionate jeopardises disproportionateDamage : Bool) :
    Bool :=
  personalDataDisproportionate || jeopardises || disproportionateDamage

/-- Art. 20(4): published information stays on the website at least until this date. -/
def publicationMinEnd (published : Date) : Date := published.addMonths 60

/-! ## Internal capital and scope of Section 2 (Arts. 24, 25, 29(3)) -/

/-- Art. 24(1), (2): the internal capital and liquid assets assessment is required (non-SNIs;
    SNIs only on request of the authority). -/
def icaapRequired (sni authorityRequests : Bool) : Bool := !sni || authorityRequests

/-- Art. 25(1): Section 2 (Arts. 26 to 34) applies to firms that are not SNIs. -/
def section2Applies (sni : Bool) : Bool := !sni

/-- Art. 25(2): Section 2 ceases to apply six months after the SNI conditions are met. -/
def section2CeasesOn (metSince : Date) : Date := metSince.addMonths 6

/-- Art. 25(2) and IFR Art. 12(4): the six months coincide with those for regaining SNI
    status. -/
theorem section2CeasesOn_eq_regainsOn (d : Date) :
    section2CeasesOn d = InvestmentFirms.regainsOn d := rfl

/-- Art. 25(2): Section 2 has ceased to apply on `today` (six months, no interruption,
    notification). -/
def section2Ceased (metSince today : Date) (interrupted notified : Bool) : Bool :=
  decide (section2CeasesOn metSince ≤ today) && !interrupted && notified

/-- Art. 25(2) and IFR Art. 12(4): the same test as for regaining SNI status. -/
theorem section2Ceased_eq_regained (m t : Date) (i n : Bool) :
    section2Ceased m t i n = InvestmentFirms.regained m t i n := rfl

/-- Art. 25(3): a firm that is no longer an SNI complies with Section 2 within 12 months of
    the assessment. -/
def section2ComplyBy (assessment : Date) : Date := assessment.addMonths 12

/-- Art. 25(3): the compliance date is never before the assessment. -/
theorem assessment_le_complyBy (d : Date) (hd : d.Valid) : d ≤ section2ComplyBy d :=
  Date.toDays_le_addMonths hd 12

/-- Art. 25(4): Art. 32 applies to remuneration for the financial year following the year of
    the assessment. -/
def art32FirstFinancialYear (assessmentYear : Nat) : Nat := assessmentYear + 1

/-- Art. 29(1): the points of the first subparagraph. -/
inductive Art29Point where
  /-- Art. 29(1)(a): risk to clients. -/
  | toClients
  /-- Art. 29(1)(b): risk to market. -/
  | toMarket
  /-- Art. 29(1)(c): risk to the firm. -/
  | toFirm
  /-- Art. 29(1)(d): liquidity risk. -/
  | liquidity
  /-- Art. 29(1)(e): concentration risk towards CCPs. -/
  | ccpConcentration
  deriving DecidableEq, Repr

/-- Art. 29(3) with Art. 25: which points of Art. 29(1) apply. -/
def art29Applies (sni : Bool) (p : Art29Point) : Bool :=
  !sni || p == .toClients || p == .toFirm || p == .liquidity

/-- Art. 29(3): an SNI is not subject to Art. 29(1)(b). -/
theorem sni_no_market_risk_duty : art29Applies true .toMarket = false := by decide

/-! ## Remuneration (Arts. 28(4), 30 to 34) -/

/-- Art. 30(1): staff categories. -/
inductive StaffCategory where
  /-- Art. 30(1): senior management. -/
  | seniorManagement
  /-- Art. 30(1): risk takers. -/
  | riskTaker
  /-- Art. 30(1): staff engaged in control functions. -/
  | controlFunction
  /-- Art. 30(1): any other employee. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 30(1): a staff member. -/
structure Staff where
  /-- Art. 30(1): category. -/
  category : StaffCategory
  /-- Art. 30(1): overall remuneration (cents). -/
  totalRemuneration : Nat
  /-- Art. 30(1): professional activities have a material impact on the risk profile. -/
  materialImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 30(1): the staff member is covered by the remuneration principles, given the lowest
    remuneration received by senior management or risk takers. -/
def identifiedStaff (s : Staff) (lowestSeniorOrRiskTaker : Nat) : Bool :=
  s.materialImpact &&
    match s.category with
    | .other => decide (lowestSeniorOrRiskTaker ≤ s.totalRemuneration)
    | _ => true

/-- Art. 31(a): variable remuneration to the management body may be paid only without
    extraordinary public financial support. -/
def mayPayVariableToBoard (extraordinarySupport : Bool) : Bool := !extraordinarySupport

/-- Art. 32(1)(j): at least 50 % in instruments (basis points). -/
def instrumentsMinBp : Nat := 5000

/-- Art. 32(1)(l): at least 40 % deferred, 60 % for a particularly high amount (basis points). -/
def deferralMinBp (particularlyHigh : Bool) : Nat := if particularlyHigh then 6000 else 4000

/-- Art. 32(1)(l): deferral period of three to five years. -/
def deferralMinYears : Nat := 3

/-- Art. 32(1)(l): deferral period of three to five years. -/
def deferralMaxYears : Nat := 5

/-- Art. 32(1)(j), (l): figures as stated. -/
theorem remuneration_figures :
    instrumentsMinBp = 5000 ∧ deferralMinBp false = 4000 ∧ deferralMinBp true = 6000 ∧
      deferralMinYears = 3 ∧ deferralMaxYears = 5 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 32(1)(l): the higher deferral share is stricter, and both are proper fractions. -/
theorem deferral_bounds : deferralMinBp false < deferralMinBp true ∧ deferralMinBp true < 10000 :=
  by decide

/-- Art. 32(1)(j), (l): a variable remuneration award (cents). -/
structure VariableAward where
  /-- Art. 32(1): variable remuneration of the year. -/
  amount : Nat
  /-- Art. 32(1)(j): part in instruments of points (i) to (iv). -/
  inInstruments : Nat
  /-- Art. 32(1)(l): part deferred. -/
  deferred : Nat
  /-- Art. 32(1)(l): deferral period in years. -/
  deferralYears : Nat
  /-- Art. 32(1)(l): variable remuneration of a particularly high amount. -/
  particularlyHigh : Bool := false
  deriving DecidableEq, Repr

/-- Art. 32(1)(j): at least 50 % in instruments. -/
def meetsJ (a : VariableAward) : Bool :=
  decide (instrumentsMinBp * a.amount ≤ 10000 * a.inInstruments)

/-- Art. 32(1)(l): the deferred share and the deferral period. -/
def meetsL (a : VariableAward) : Bool :=
  decide (deferralMinBp a.particularlyHigh * a.amount ≤ 10000 * a.deferred) &&
    (decide (a.deferred = 0) ||
      (decide (deferralMinYears ≤ a.deferralYears) && decide (a.deferralYears ≤ deferralMaxYears)))

/-- Art. 32(1)(l): compliance for a particularly high amount implies compliance at 40 %. -/
theorem meetsL_high_implies (a : VariableAward) (h : meetsL { a with particularlyHigh := true } = true) :
    meetsL { a with particularlyHigh := false } = true := by
  simp only [meetsL, deferralMinBp, Bool.and_eq_true, decide_eq_true_eq, ite_true] at h ⊢
  refine ⟨?_, h.2⟩
  have := h.1
  simp at this ⊢
  omega

/-- Art. 32(4)(a): EUR 100 million of on and off-balance sheet assets (cents). -/
def firmExemptionThreshold : Nat := eur 100000000

/-- Art. 32(5)(e): a raised threshold does not exceed EUR 300 million (cents). -/
def maxRaisedThreshold : Nat := eur 300000000

/-- Art. 32(4)(b): EUR 50 000 of annual variable remuneration (cents). -/
def individualVariableCap : Nat := eur 50000

/-- Art. 32(4)(a): average of the on and off-balance sheet assets over the four preceding years
    (one value per year, rounded down). -/
def averageAssets (fourYears : List Nat) : Nat := InvestmentFirms.mean fourYears

/-- Art. 32(4)(a): the firm is exempt from (j), (l) and 32(3) third subparagraph. -/
def firmExempt (threshold avgAssets : Nat) : Bool := decide (avgAssets ≤ threshold)

/-- Art. 32(4)(b): the individual is exempt (not more than EUR 50 000 and not more than one
    fourth of total annual remuneration). -/
def individualExempt (v total : Nat) : Bool :=
  decide (v ≤ individualVariableCap) && decide (4 * v ≤ total)

/-- Art. 32(4)(a): smaller firms keep the exemption. -/
theorem firmExempt_antitone (t a b : Nat) (hab : a ≤ b) (h : firmExempt t b = true) :
    firmExempt t a = true := by
  simp only [firmExempt, decide_eq_true_eq] at h ⊢; omega

/-- Art. 32(4)(b): an exempt individual receives at most EUR 50 000 of variable
    remuneration. -/
theorem individualExempt_cap (v t : Nat) (h : individualExempt v t = true) :
    v ≤ individualVariableCap := by
  simp only [individualExempt, Bool.and_eq_true, decide_eq_true_eq] at h; exact h.1

/-- Art. 32(4)(b): the one-fourth condition binds on its own (EUR 50 000 out of EUR 150 000 is
    not exempt). -/
theorem quarter_condition_binds : individualExempt (eur 50000) (eur 150000) = false := by decide

/-- Art. 32(1)(j), (l), (4): compliance with points (j) and (l), or an exemption. -/
def compliesJL (firmEx indivEx : Bool) (a : VariableAward) : Bool :=
  firmEx || indivEx || (meetsJ a && meetsL a)

/-- Art. 32(4): an exempt firm complies whatever the structure of the award. -/
theorem exempt_firm_complies (i : Bool) (a : VariableAward) : compliesJL true i a = true := by
  simp [compliesJL]

/-- Art. 32(5): facts for raising the Art. 32(4)(a) threshold. -/
structure RaiseCriteria where
  /-- Art. 32(5)(a): one of the three largest investment firms of the Member State. -/
  amongThreeLargest : Bool
  /-- Art. 32(5)(b): subject to full (not simplified) recovery and resolution planning. -/
  fullRecoveryPlanning : Bool
  /-- Art. 32(5)(c): on and off-balance sheet trading-book business (cents). -/
  tradingBook : Nat
  /-- Art. 32(5)(d): on and off-balance sheet derivative business (cents). -/
  derivativeBusiness : Nat
  /-- Art. 32(5)(f): appropriate given nature, scope, organisation and group. -/
  appropriate : Bool
  deriving DecidableEq, Repr

/-- Art. 32(5)(a) to (f): the Member State may raise the threshold to `t` for this firm. -/
def mayRaiseThreshold (c : RaiseCriteria) (t : Nat) : Bool :=
  !c.amongThreeLargest && !c.fullRecoveryPlanning && decide (c.tradingBook ≤ eur 150000000) &&
    decide (c.derivativeBusiness ≤ eur 100000000) && decide (t ≤ maxRaisedThreshold) &&
    c.appropriate

/-- Art. 32(4)(a), (5), (6): the threshold applicable to the firm, given the Member State's
    threshold `t` (a lower one under Art. 32(6), a higher one only if Art. 32(5) is met). -/
def applicableThreshold (c : RaiseCriteria) (t : Nat) : Nat :=
  if t ≤ firmExemptionThreshold then t
  else if mayRaiseThreshold c t then t else firmExemptionThreshold

/-- Art. 32(5)(e): the applicable threshold never exceeds EUR 300 million. -/
theorem applicableThreshold_le (c : RaiseCriteria) (t : Nat) :
    applicableThreshold c t ≤ maxRaisedThreshold := by
  unfold applicableThreshold
  split
  · simp only [firmExemptionThreshold, maxRaisedThreshold, eur] at *; omega
  · split
    · rename_i h
      simp only [mayRaiseThreshold, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.1.2
    · simp only [firmExemptionThreshold, maxRaisedThreshold, eur]; omega

/-- Art. 32(5)(a): one of the three largest firms keeps the EUR 100 million ceiling. -/
theorem largest_no_raise (c : RaiseCriteria) (t : Nat) (h : c.amongThreeLargest = true) :
    applicableThreshold c t ≤ firmExemptionThreshold := by
  unfold applicableThreshold
  split
  · assumption
  · simp [mayRaiseThreshold, h]

/-- Art. 32(3) second subparagraph: cumulative vested amounts after each year (index `i` is
    year `i + 1`) do not exceed the pro rata share of the deferred amount. -/
def proRataOk (deferred years : Nat) (cumulative : List Nat) : Bool :=
  (List.range cumulative.length).all fun i => decide (cumulative.getD i 0 * years ≤ deferred * (i + 1))

/-- Art. 32(3) second subparagraph: full vesting in the first year of a four-year deferral is
    faster than pro rata. -/
theorem front_loaded_not_pro_rata : proRataOk 100 4 [100] = false := by decide

/-- Art. 32(3) third subparagraph: discretionary pension benefits are held, or retained, for
    five years. -/
def pensionRetentionEnd (start : Date) : Date := start.addMonths 60

/-- Art. 28(4): a risk committee is required for firms above the Art. 32(4)(a) threshold. -/
def riskCommitteeRequired (firmEx : Bool) : Bool := !firmEx

/-- Art. 33(1): a remuneration committee is required for firms above the Art. 32(4)(a)
    threshold. -/
def remunerationCommitteeRequired (firmEx : Bool) : Bool := !firmEx

/-- Arts. 28(4) and 33(1): the two committees are required for the same firms. -/
theorem committees_coincide (b : Bool) :
    riskCommitteeRequired b = remunerationCommitteeRequired b := rfl

/-- Art. 34(4): EUR 1 million pay bracket of a person (bracket `k` covers EUR k million to
    EUR k + 1 million); `none` below EUR 1 million. -/
def payBracket (rem : Nat) : Option Nat :=
  if rem < eur 1000000 then none else some (rem / eur 1000000)

/-- Art. 34(4): a person is reported if and only if remunerated EUR 1 million or more. -/
theorem payBracket_isSome_iff (rem : Nat) :
    (payBracket rem).isSome = true ↔ eur 1000000 ≤ rem := by
  unfold payBracket
  by_cases h : rem < eur 1000000
  · simp only [h, ite_true, Option.isSome_none]
    constructor
    · intro h'; cases h'
    · intro h'; omega
  · simp only [h, ite_false, Option.isSome_some]
    constructor
    · intro _; omega
    · intro _; trivial

/-! ## Supervisory review, measures and powers (Arts. 37 to 42) -/

/-- Art. 37(1): next review of internal models, at least every three years. -/
def nextModelReviewDue (lastReview : Date) : Date := lastReview.addMonths 36

/-- Art. 38(a), (b): early measures are required on a breach, or where a breach is likely
    within the next 12 months. -/
def earlyMeasuresRequired (breachNow : Bool) (expectedBreach : Option Date) (today : Date) :
    Bool :=
  breachNow ||
    match expectedBreach with
    | some d => decide (d ≤ today.addMonths 12)
    | none => false

/-- Art. 39(2)(c): the restoration plan is presented within one year. -/
def restorationPlanDue (request : Date) : Date := request.addMonths 12

/-- Art. 40(1)(a) to (e): grounds for the additional own funds requirement. -/
inductive P2RGround where
  /-- Art. 40(1)(a): material risks not (sufficiently) covered by the IFR requirement. -/
  | uncoveredRisk
  /-- Art. 40(1)(b): Arts. 24 and 26 not met. -/
  | governance
  /-- Art. 40(1)(c): insufficient prudent valuation adjustments. -/
  | prudentValuation
  /-- Art. 40(1)(d): internal models non-compliance. -/
  | internalModels
  /-- Art. 40(1)(e): repeated failure on the Art. 41 level. -/
  | repeatedGuidanceFailure
  deriving DecidableEq, Repr

/-- Art. 40(1), (7): the additional own funds requirement may be imposed (an SNI only on a
    case-by-case assessment). -/
def mayImposeP2R (grounds : List P2RGround) (sni caseByCase : Bool) : Bool :=
  !grounds.isEmpty && (!sni || caseByCase)

/-- Art. 40(1): no ground, no requirement. -/
theorem no_ground_no_p2r (sni c : Bool) : mayImposeP2R [] sni c = false := by
  simp [mayImposeP2R]

/-- Art. 40(2): ground (a) holds only where the capital considered adequate exceeds the IFR own
    funds requirement D. -/
def groundA (adequate d : Nat) : Bool := decide (d < adequate)

/-- Art. 40(3): level of the additional own funds requirement (cents). -/
def p2rLevel (adequate d : Nat) : Nat := adequate - d

/-- Art. 40(2), (3): the level is positive exactly when ground (a) holds. -/
theorem p2rLevel_pos_iff (adequate d : Nat) : 0 < p2rLevel adequate d ↔ groundA adequate d = true := by
  simp only [p2rLevel, groundA, decide_eq_true_eq]; omega

/-- Art. 40(4)(a), (b): the own funds allocated to the requirement cover it, at least three
    quarters in Tier 1, and at least three quarters of that Tier 1 in CET1. -/
def meetsP2RComposition (alloc : Prudential.Capital) (p2r : Nat) : Bool :=
  decide (p2r ≤ alloc.ownFunds) && decide (3 * p2r ≤ 4 * alloc.tier1) &&
    decide (9 * p2r ≤ 16 * alloc.cet1)

/-- Art. 40(4)(c): the allocated slice is taken out of the firm's own funds, and the rest
    still covers D (IFR Art. 11(1)). -/
def meetsWithP2R (c alloc : Prudential.Capital) (d p2r : Nat) : Bool :=
  decide (alloc.cet1 ≤ c.cet1) && decide (alloc.at1 ≤ c.at1) && decide (alloc.t2 ≤ c.t2) &&
    meetsP2RComposition alloc p2r && decide (d ≤ c.ownFunds - alloc.ownFunds)

/-- Art. 40(4): the firm then holds own funds of at least D plus the additional requirement. -/
theorem meetsWithP2R_total (c alloc : Prudential.Capital) (d p2r : Nat)
    (h : meetsWithP2R c alloc d p2r = true) : d + p2r ≤ c.ownFunds := by
  unfold meetsWithP2R meetsP2RComposition at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, ⟨h4, _⟩, _⟩, h7⟩ := h
  unfold Prudential.Capital.ownFunds at *
  omega

/-- Art. 40(4) with IFR Art. 11(1): a firm meeting the additional requirement meets D. -/
theorem meetsWithP2R_meetsOwnFunds (c alloc : Prudential.Capital) (d p2r : Nat)
    (h : meetsWithP2R c alloc d p2r = true) : InvestmentFirms.meetsOwnFunds c d = true := by
  have := meetsWithP2R_total c alloc d p2r h
  simp only [InvestmentFirms.meetsOwnFunds, decide_eq_true_eq]; omega

/-- Art. 40(4)(a), (b): CET1 covers at least 9/16 of the requirement. -/
theorem p2r_cet1_share (alloc : Prudential.Capital) (p2r : Nat)
    (h : meetsP2RComposition alloc p2r = true) : 9 * p2r ≤ 16 * alloc.cet1 := by
  simp only [meetsP2RComposition, Bool.and_eq_true, decide_eq_true_eq] at h; exact h.2

/-- Art. 41(1): guidance on additional own funds is given only to firms that are not SNIs. -/
def mayGiveGuidance (sni : Bool) : Bool := !sni

/-- Art. 42(1): a specific liquidity requirement may be imposed (a ground holds; the firm is
    not an SNI, or is an SNI not exempted under IFR Art. 43(1)). -/
def mayImposeSpecificLiquidity (groundHolds sni exemptedArt43 : Bool) : Bool :=
  groundHolds && (!sni || !exemptedArt43)

/-- Art. 42(1): never for an SNI exempted from the liquidity requirement. -/
theorem exempted_sni_no_liquidity (g : Bool) : mayImposeSpecificLiquidity g true true = false := by
  simp [mayImposeSpecificLiquidity]

/-- Art. 42(3): level of the specific liquidity requirement (cents). -/
def specificLiquidityLevel (adequate requirement : Nat) : Nat := adequate - requirement

/-! ## Dates (Arts. 44a, 67, 68) -/

/-- Art. 68: publication in OJ L 314, 5.12.2019. -/
def published : Date := ⟨2019, 12, 5⟩

/-- Art. 68: entry into force on the twentieth day after publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 68: the Directive entered into force on 25 December 2019. -/
theorem inForce_eq : inForce = ⟨2019, 12, 25⟩ := by decide

/-- Art. 68 and IFR Art. 66: the Directive and the Regulation entered into force together. -/
theorem inForce_eq_ifr : inForce = InvestmentFirms.inForce := by decide

/-- Art. 67(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2021, 6, 26⟩

/-- Art. 67(1): the national measures apply from 26 June 2021. -/
def application : Date := ⟨2021, 6, 26⟩

/-- Art. 67(1) and IFR Art. 66: the same date as the application of the IFR. -/
theorem application_eq_ifr : application = InvestmentFirms.application := rfl

/-- Art. 67(1): Art. 64(5) (MiFID Art. 49(1), tick sizes) applies from 26 March 2020. -/
def tickSizeFrom : Date := ⟨2020, 3, 26⟩

/-- Art. 67(1): the dates are in order: entry into force, tick sizes, CRD Art. 8a(3)
    applications, application of the Directive. -/
theorem dates_ordered :
    inForce < tickSizeFrom ∧ tickSizeFrom < crd8a3ApplyBy ∧ crd8a3ApplyBy < application ∧
      transpositionDeadline = application := by decide

/-- Art. 67(1): the transposed measures apply on `d`. -/
def measuresApply (d : Date) : Bool := decide (application ≤ d)

/-- Art. 44a(1), (4): ESAP submission from 10 January 2030. -/
def esapFrom : Date := ⟨2030, 1, 10⟩

/-- Art. 44a(3): collection body designated by 9 January 2030. -/
def esapCollectionBodyBy : Date := ⟨2030, 1, 9⟩

/-- Art. 44a(1), (3): the collection body is designated before submissions start. -/
theorem esap_designation_first : esapCollectionBodyBy < esapFrom := by decide

end EuLaw.Banking.InvestmentFirmsDirective
