import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerThresholds

/-!
# Regulation (EU) 2019/452: screening of foreign direct investments into the Union

ELI: http://data.europa.eu/eli/reg/2019/452/oj (OJ L 79 I, 21.3.2019, p. 1).

Version used: consolidated text 02019R0452-20211223, which includes Commission Delegated
Regulations (EU) 2020/1298 and 2021/2126 (amending the Annex; their texts were not read
separately). CELLAR records two later
acts, both read in this run:
* Commission Delegated Regulation (EU) 2026/2565 of 8 September 2026 (OJ L, 2026/2565,
  17.11.2026): Art. 1 replaces the Annex (list of projects and programmes of Union interest);
  Art. 2 entry into force on the twentieth day following publication, so 7 December 2026. Not
  yet consolidated; its Annex is modelled here next to the 2021/2126 Annex.
* Regulation (EU) 2026/1386 of 17 June 2026 on the screening of foreign investments in the Union
  and repealing Regulation (EU) 2019/452 (OJ L, 2026/1386, 26.6.2026). Art. 30(1): 2019/452 is
  repealed with effect from 17 January 2028. Art. 30(2): 2019/452 continues to apply to FDIs
  (Art. 2(1) of 2019/452) undergoing screening (Art. 2(5)) on 17 January 2028 and to FDIs
  completed by 17 January 2028. Art. 30(3): 2026/1386 does not apply to those FDIs nor to
  foreign investments (its own Art. 2(1)) undergoing screening on, or completed by, that date.
  Art. 31: it enters into force on the twentieth day following publication (16 July 2026) and
  applies from 17 January 2028, certain provisions from 16 July 2026. Only these transitional
  rules of 2026/1386 are modelled here; its substantive regime is not.

## Checked figures and rules

* Art. 1(1), (3): framework for screening on grounds of security or public order; Member States
  remain free to decide whether to screen a particular FDI.
* Art. 2(1), (2), (7): an FDI is an investment by a foreign investor aiming to establish or
  maintain lasting and direct links with the undertaking to which capital is made available to
  carry on an economic activity in a Member State, including investments enabling effective
  participation in management or control; a foreign investor is a natural person of a third
  country or an undertaking of a third country (constituted or otherwise organised under the
  laws of a third country). Art. 2(3)-(6): screening (assess, investigate, authorise, condition,
  prohibit or unwind), screening mechanism, FDI undergoing screening (formal assessment or
  investigation), screening decision.
* Art. 3(7): existing mechanisms notified by 10 May 2019; new mechanisms or amendments within
  30 days of their entry into force. Art. 3(8): list published no later than three months after
  receipt of the notifications.
* Art. 4(1)(a)-(e): potential effects on critical infrastructure, critical technologies and dual
  use items, supply of critical inputs, access to sensitive information, freedom and pluralism of
  the media. Art. 4(2)(a)-(c): investor directly or indirectly controlled by a third-country
  government (including state bodies or armed forces, through ownership structure or significant
  funding); prior involvement in activities affecting security or public order in a Member
  State; serious risk of illegal or criminal activities. The list is "inter alia".
* Art. 5(1): annual report by 31 March covering the preceding calendar year.
* Art. 6(1): notification of FDIs undergoing screening; where applicable an indication whether
  the FDI is likely to fall within the scope of the Merger Regulation 139/2004.
* Art. 6(3): the Commission shall issue an opinion where justified after at least one third of
  Member States consider that the FDI is likely to affect their security or public order.
* Art. 6(6): intention to comment or to issue an opinion notified no later than 15 calendar days
  following receipt of the Art. 6(1) information.
* Art. 6(7): comments and opinions no later than 35 calendar days following receipt; if
  additional information was requested, no later than 20 calendar days following receipt of the
  additional information or of the Art. 9(5) notification (the brief said 15 days: the text says
  20). The Commission may issue an opinion following comments of other Member States no later
  than five calendar days after those deadlines have expired.
* Art. 6(8): immediate action; Art. 6(9): the final decision belongs to the screening Member
  State.
* Art. 7(6): for FDIs not undergoing screening, comments and opinions no later than 35 calendar
  days following receipt of the Art. 7(5) information or the Art. 9(5) notification; the
  Commission has 15 additional calendar days where its opinion follows comments.
* Art. 7(8): comments and opinions no later than 15 months after completion of the FDI.
  Art. 7(10): Art. 7 does not apply to FDIs completed before 10 April 2019.
* Art. 8(2)(b)-(c): the Commission's opinion on projects or programmes of Union interest is sent
  to the other Member States; the Member State takes utmost account of it and explains to the
  Commission if it is not followed. Art. 8(3) and Annex: the list of projects and programmes
  (18 entries as replaced by 2021/2126; 24 entries as replaced by 2026/2565).
* Art. 9(2)(a)-(f): six items of information.
* Art. 15(1): evaluation by 12 October 2023 and every five years thereafter.
* Art. 16(2): delegation from 10 April 2019 for an indeterminate period; Art. 16(6): objection
  period of two months, extended by two months.
* Art. 17: entry into force on the twentieth day following publication (21.3.2019, so
  10 April 2019); application from 11 October 2020.

## Case law (read on CELLAR in this run)

* C-106/22 Xella Magyarország (13 July 2023), paragraphs 29 to 37: as regards investments by
  undertakings, the scope of the Regulation is limited to investments made by undertakings
  constituted or otherwise organised under the laws of a third country (para. 32); an
  acquisition by a Hungarian company controlled by a third-country undertaking falls outside
  it (para. 34), and Art. 4(2)(a) does not extend the scope (para. 37). The operative part,
  also read, rules that the TFEU provisions on freedom of establishment preclude the Hungarian
  filtering mechanism applied to such an acquisition; it does not interpret this Regulation.

## Assumptions

* Calendar-day periods of Arts. 6 and 7 are computed with Regulation 1182/71, including the
  Art. 3(4) extension to the next working day, given a list of holidays.
* The five days of Art. 6(7) third subparagraph run from the day on which the applicable
  deadline expired (after any Art. 3(4) extension).
* The 20-day period of Art. 6(7) second subparagraph replaces the 35-day period (it applies
  "notwithstanding" the first subparagraph), so it can end earlier (`early_info_shortens`).
* Art. 4(2)(a): direct control, control through the ownership structure and significant funding
  are each treated as enough for the factor.
* The 15 additional days of Art. 7(6) are added to the 35 days, giving one period of 50 days
  from receipt.
* The 15-month window of Art. 7(8) is a period for action and ends on a working day.
* Art. 6(3) "one third of Member States" is counted over all 27 Member States, including the
  screening Member State, so nine Member States suffice.
* A natural person "of a third country" is an input (`thirdCountry`); dual nationals are not
  resolved. "Projects or programmes of Union interest" are those listed in the Annex.
* The Annex as replaced by 2021/2126 is used from 23 December 2021 (date of the consolidated
  version) until 6 December 2026; earlier versions are not modelled.

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Trade.FDIScreening

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Competition (MemberState Undertaking communityDimension countP_le_of_imp)

/-! ## Dates (Art. 3(7), 7(10), 16(2), 17) -/

/-- Art. 17: publication in OJ L 79 I of 21 March 2019. -/
def published : Date := ⟨2019, 3, 21⟩

/-- Art. 17 first paragraph: entry into force, 10 April 2019. -/
def inForce : Date := ⟨2019, 4, 10⟩

/-- Art. 17 first paragraph: the twentieth day following publication is 10 April 2019, the date
    also used in Art. 7(10) and 16(2). -/
theorem inForce_eq : entryIntoForce published none = inForce := by decide

/-- Art. 17 second paragraph: the Regulation applies from 11 October 2020. -/
def applicationDate : Date := ⟨2020, 10, 11⟩

/-- Art. 3(7) first sentence: existing screening mechanisms notified by 10 May 2019. -/
def existingMechanismDeadline : Date := ⟨2019, 5, 10⟩

/-- Art. 7(10): Art. 7 does not apply to FDIs completed before 10 April 2019. -/
def art7Cutoff : Date := ⟨2019, 4, 10⟩

/-- Art. 17: entry into force precedes application. -/
theorem inForce_lt_application : inForce < applicationDate := by decide

/-! ## Repeal by Regulation (EU) 2026/1386 (its Arts. 30 and 31) -/

/-- Art. 30(1) of Regulation 2026/1386: repeal of 2019/452 with effect from 17 January 2028. -/
def repealDate : Date := ⟨2028, 1, 17⟩

/-- Art. 31 of Regulation 2026/1386: publication on 26 June 2026. -/
def newRegPublished : Date := ⟨2026, 6, 26⟩

/-- Art. 31 of Regulation 2026/1386: entry into force on the twentieth day following
    publication, 16 July 2026. -/
theorem newReg_inForce : entryIntoForce newRegPublished none = ⟨2026, 7, 16⟩ := by decide

/-- Art. 17 of 2019/452 and Art. 30(1) of 2026/1386: application precedes repeal. -/
theorem application_lt_repeal : applicationDate < repealDate := by decide

/-- Art. 30 of Regulation 2026/1386: the regime governing an investment. -/
inductive Regime where
  /-- Neither regime (before application of 2019/452, or outside its scope). -/
  | none
  /-- Regulation 2019/452. -/
  | reg2019_452
  /-- Regulation 2026/1386 (within its own scope, not modelled here). -/
  | reg2026_1386
  deriving DecidableEq, Repr

/-- Art. 30(2) of Regulation 2026/1386: the investment is completed by 17 January 2028. -/
def completedBy (completion : Option Date) : Bool :=
  match completion with
  | some c => decide (c ≤ repealDate)
  | none => false

/-- Art. 30(2)-(3) of Regulation 2026/1386: the investment is undergoing screening on 17 January
    2028 or is completed by that date. -/
def transitional (undergoingOnRepeal : Bool) (completion : Option Date) : Bool :=
  undergoingOnRepeal || completedBy completion

/-- Art. 17 of 2019/452 and Art. 30 of 2026/1386: which regime governs, on `asOf`, an investment
    that is (`fdi2019`) or is not an FDI within Art. 2(1) of 2019/452; `trans` is
    `transitional`. -/
def governing (asOf : Date) (fdi2019 trans : Bool) : Regime :=
  if asOf < applicationDate then .none
  else if asOf < repealDate ∨ trans = true then (if fdi2019 then .reg2019_452 else .none)
  else .reg2026_1386

/-- Art. 31 of 2026/1386: before the repeal date, 2026/1386 never governs a screening. -/
theorem governing_before_repeal {asOf : Date} (h : asOf < repealDate) (f t : Bool) :
    governing asOf f t ≠ .reg2026_1386 := by
  unfold governing
  split
  · simp
  · simp only [show (asOf < repealDate ∨ t = true) from Or.inl h, ↓reduceIte]; split <;> simp

/-- Art. 30(3) of 2026/1386: an investment undergoing screening on, or completed by, 17 January
    2028 is never governed by 2026/1386. -/
theorem transitional_not_new (asOf : Date) (f : Bool) :
    governing asOf f true ≠ .reg2026_1386 := by
  unfold governing
  by_cases h1 : asOf < applicationDate
  · simp [h1]
  · cases f <;> simp [h1]

/-- Art. 2(1)-(2) of 2019/452: an investment outside its definition of FDI is never governed by
    it (C-106/22, paragraph 34). -/
theorem not_fdi_not_old (asOf : Date) (t : Bool) : governing asOf false t ≠ .reg2019_452 := by
  unfold governing
  split
  · simp
  · split <;> simp

/-- Art. 30(1) and 31 of 2026/1386: from 17 January 2028, a new investment is governed by
    2026/1386. -/
theorem governing_after_repeal {asOf : Date} (h : repealDate ≤ asOf) (f : Bool) :
    governing asOf f false = .reg2026_1386 := by
  have h1 : repealDate.toDays ≤ asOf.toDays := h
  have h2 : applicationDate.toDays < repealDate.toDays := application_lt_repeal
  unfold governing
  have n1 : ¬ asOf < applicationDate := fun hc => by
    have : asOf.toDays < applicationDate.toDays := hc; omega
  have n2 : ¬ (asOf < repealDate ∨ false = true) := fun hc => by
    rcases hc with hc | hc
    · have : asOf.toDays < repealDate.toDays := hc; omega
    · exact Bool.false_ne_true hc
  simp only [n1, n2, ↓reduceIte]

/-! ## Definitions (Art. 2) -/

/-- Art. 2(2): a foreign investor is a natural person or an undertaking. -/
inductive InvestorKind where
  /-- A natural person. -/
  | naturalPerson
  /-- An undertaking. -/
  | undertaking
  deriving DecidableEq, Repr

/-- Art. 2(2) and 2(7): an investor. -/
structure Investor where
  /-- Natural person or undertaking. -/
  kind : InvestorKind
  /-- Natural person of a third country; or undertaking constituted or otherwise organised under
      the laws of a third country (Art. 2(7)). -/
  thirdCountry : Bool
  /-- Controlled, directly or indirectly, by a third-country person or undertaking. Irrelevant to
      Art. 2 (C-106/22, paragraphs 32 to 37). -/
  thirdCountryControlled : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2), (7): the investor is a foreign investor. -/
def Investor.isForeign (i : Investor) : Bool := i.thirdCountry

/-- Art. 2(1): an investment. -/
structure Investment where
  /-- The investor. -/
  investor : Investor
  /-- Aims to establish or maintain lasting and direct links with the target. -/
  lastingDirectLinks : Bool
  /-- Enables effective participation in the management or control of a company. -/
  effectiveParticipation : Bool
  /-- The capital is made available to carry on an economic activity in a Member State. -/
  economicActivityInMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the investment is a foreign direct investment. -/
def Investment.isFDI (x : Investment) : Bool :=
  x.investor.isForeign && (x.lastingDirectLinks || x.effectiveParticipation) &&
    x.economicActivityInMemberState

/-- Art. 2(1), (7) and C-106/22, paragraphs 32 to 37: an undertaking organised under the law of a
    Member State is not a foreign investor, whoever controls it. -/
theorem union_undertaking_not_fdi (x : Investment) (h : x.investor.thirdCountry = false) :
    x.isFDI = false := by
  simp [Investment.isFDI, Investor.isForeign, h]

/-- Art. 2(1): a portfolio investment (no lasting link, no participation in control) is not an
    FDI. -/
theorem portfolio_not_fdi (x : Investment) (h1 : x.lastingDirectLinks = false)
    (h2 : x.effectiveParticipation = false) : x.isFDI = false := by
  simp [Investment.isFDI, h1, h2]

/-- Art. 2(1): non-vacuity witness, a third-country undertaking taking control of an EU
    company. -/
theorem fdi_witness :
    ({ investor := ⟨.undertaking, true, true⟩, lastingDirectLinks := true,
       effectiveParticipation := true, economicActivityInMemberState := true } : Investment).isFDI
      = true := rfl

/-- Art. 2(3), (4): the measures a screening may lead to. -/
inductive ScreeningMeasure where
  /-- Assess. -/
  | assess
  /-- Investigate. -/
  | investigate
  /-- Authorise. -/
  | authorise
  /-- Authorise subject to conditions. -/
  | condition
  /-- Prohibit. -/
  | prohibit
  /-- Unwind. -/
  | unwind
  deriving DecidableEq, Repr

/-- Art. 2(5): an FDI is undergoing screening while a formal assessment or investigation under a
    screening mechanism is pending. -/
def undergoingScreening (formalAssessmentOrInvestigation underMechanism : Bool) : Bool :=
  formalAssessmentOrInvestigation && underMechanism

/-! ## Factors (Art. 4) -/

/-- Art. 4: the factors that Member States and the Commission may consider (non-exhaustive). -/
inductive Factor where
  /-- Art. 4(1)(a): critical infrastructure, physical or virtual, and land and real estate
      crucial for it. -/
  | criticalInfrastructure
  /-- Art. 4(1)(b): critical technologies and dual use items. -/
  | criticalTechnologies
  /-- Art. 4(1)(c): supply of critical inputs, including energy, raw materials, food security. -/
  | criticalInputs
  /-- Art. 4(1)(d): access to or control of sensitive information, including personal data. -/
  | sensitiveInformation
  /-- Art. 4(1)(e): freedom and pluralism of the media. -/
  | mediaFreedom
  /-- Art. 4(2)(a): investor controlled by a third-country government. -/
  | governmentControl
  /-- Art. 4(2)(b): prior involvement in activities affecting security or public order. -/
  | priorActivities
  /-- Art. 4(2)(c): serious risk of illegal or criminal activities. -/
  | criminalRisk
  deriving DecidableEq, Repr

/-- Art. 4: the paragraph of a factor (1: effects of the FDI; 2: the investor). -/
def Factor.paragraph : Factor → Nat
  | .governmentControl | .priorActivities | .criminalRisk => 2
  | _ => 1

/-- Art. 4(2)(a): how a third-country government controls the investor. -/
structure GovernmentLink where
  /-- Direct control by the government, state bodies or armed forces. -/
  direct : Bool
  /-- Indirect control through the ownership structure. -/
  ownership : Bool
  /-- Indirect control through significant funding. -/
  significantFunding : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2)(a): the investor is directly or indirectly controlled by a third-country
    government. -/
def GovernmentLink.controlled (g : GovernmentLink) : Bool :=
  g.direct || g.ownership || g.significantFunding

/-- Art. 4: the facts of a case relevant to the factors. -/
structure FactorFacts where
  /-- Art. 4(1)(a). -/
  criticalInfrastructure : Bool
  /-- Art. 4(1)(b). -/
  criticalTechnologies : Bool
  /-- Art. 4(1)(c). -/
  criticalInputs : Bool
  /-- Art. 4(1)(d). -/
  sensitiveInformation : Bool
  /-- Art. 4(1)(e). -/
  mediaFreedom : Bool
  /-- Art. 4(2)(a). -/
  government : GovernmentLink
  /-- Art. 4(2)(b). -/
  priorActivities : Bool
  /-- Art. 4(2)(c). -/
  criminalRisk : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the factors present in a case. -/
def FactorFacts.present (f : FactorFacts) : List Factor :=
  (if f.criticalInfrastructure then [.criticalInfrastructure] else []) ++
  (if f.criticalTechnologies then [.criticalTechnologies] else []) ++
  (if f.criticalInputs then [.criticalInputs] else []) ++
  (if f.sensitiveInformation then [.sensitiveInformation] else []) ++
  (if f.mediaFreedom then [.mediaFreedom] else []) ++
  (if f.government.controlled then [.governmentControl] else []) ++
  (if f.priorActivities then [.priorActivities] else []) ++
  (if f.criminalRisk then [.criminalRisk] else [])

/-- Art. 4(2)(a): significant funding by a third-country government is enough for the factor. -/
theorem funding_is_factor (f : FactorFacts) (h : f.government.significantFunding = true) :
    Factor.governmentControl ∈ f.present := by
  simp [FactorFacts.present, GovernmentLink.controlled, h]

/-! ## Cooperation mechanism, FDIs undergoing screening (Art. 6) -/

/-- Helper for Arts. 6 and 7: a longer period in days, from the same event, ends no earlier. -/
theorem periodEnd_days_le_days (hol : List Date) (e : Date) {m n : Nat} (hm : 2 ≤ m)
    (h : m ≤ n) : periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  have hm' : (Period.days m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hn' : (Period.days n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  unfold periodEnd
  simp only [hm', hn', ↓reduceIte]
  have h1 := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  simp only [Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans h1 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Helper for Art. 6(7): a period from a later event ends no earlier if its last day is no
    earlier. -/
theorem periodEnd_days_le_shift (hol : List Date) {a b : Date} {m n : Nat} (hab : a ≤ b)
    (hm : 2 ≤ m) (hn : 2 ≤ n) (h : a.toDays + m ≤ b.toDays + n) :
    periodEnd hol a (.days m) ≤ periodEnd hol b (.days n) := by
  have hm' : (Period.days m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hn' : (Period.days n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  unfold periodEnd
  simp only [hm', hn', ↓reduceIte]
  have h1 := nextWorkingDay_mono hol h
  have h2 := secondWorkingDay_mono hol hab
  simp only [Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans h1 (Nat.le_max_left _ _),
    Nat.le_trans h2 (Nat.le_max_right _ _)⟩

/-- Art. 6(6): last day to notify the intention to comment or to issue an opinion, 15 calendar
    days following receipt of the Art. 6(1) information. -/
def intentionDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 15)

/-- Art. 6(7) first subparagraph: last day for comments and opinions, 35 calendar days following
    receipt of the Art. 6(1) information. -/
def commentDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 35)

/-- Art. 6(7) second subparagraph: where additional information was requested, 20 calendar days
    following receipt of that information or of the Art. 9(5) notification. -/
def commentDeadlineAfterInfo (hol : List Date) (infoReceipt : Date) : Nat :=
  periodEnd hol infoReceipt (.days 20)

/-- Art. 6(7) first and second subparagraphs: the applicable deadline; `extra` is the day of
    receipt of the additional information or of the Art. 9(5) notification, if requested. -/
def art6Deadline (hol : List Date) (receipt : Date) : Option Date → Nat
  | none => commentDeadline hol receipt
  | some d => commentDeadlineAfterInfo hol d

/-- Art. 6(7) third subparagraph: last day for a Commission opinion following comments of other
    Member States, five calendar days after the applicable deadline expired. -/
def commissionLateDeadline (hol : List Date) (receipt : Date) (extra : Option Date) : Nat :=
  periodEnd hol (Date.ofDays (art6Deadline hol receipt extra)) (.days 5)

/-- Art. 6(6)-(7): the intention deadline precedes the 35-day deadline. -/
theorem intention_le_comment (hol : List Date) (r : Date) :
    intentionDeadline hol r ≤ commentDeadline hol r :=
  periodEnd_days_le_days hol r (m := 15) (n := 35) (by omega) (by omega)

/-- Art. 6(6)-(7): the intention deadline precedes the applicable comment deadline, provided the
    additional information is received no earlier than the original information. -/
theorem intention_le_art6Deadline (hol : List Date) (r : Date) (extra : Option Date)
    (h : ∀ d, extra = some d → r ≤ d) : intentionDeadline hol r ≤ art6Deadline hol r extra := by
  cases extra with
  | none => exact intention_le_comment hol r
  | some d =>
    have hrd := h d rfl
    have : r.toDays ≤ d.toDays := hrd
    exact periodEnd_days_le_shift hol hrd (m := 15) (n := 20) (by omega) (by omega) (by omega)

/-- Art. 6(7) third subparagraph: the Commission's late opinion deadline is strictly after the
    applicable comment deadline. -/
theorem art6Deadline_lt_commission (hol : List Date) (r : Date) (extra : Option Date) :
    art6Deadline hol r extra < commissionLateDeadline hol r extra := by
  unfold commissionLateDeadline
  have h1 := days_le_periodEnd hol (Date.ofDays (art6Deadline hol r extra)) 5
  have h2 := (Date.ofDays_spec (art6Deadline hol r extra)).2
  omega

/-- Art. 6(6)-(7): the three deadlines in order (intention, comments, late Commission opinion). -/
theorem art6_deadlines_ordered (hol : List Date) (r : Date) :
    intentionDeadline hol r ≤ commentDeadline hol r ∧
      commentDeadline hol r < commissionLateDeadline hol r none :=
  ⟨intention_le_comment hol r, art6Deadline_lt_commission hol r none⟩

/-- Art. 6(7) second subparagraph: if the additional information arrives on or after the 15th
    day following receipt, the request does not shorten the period. -/
theorem late_info_not_shorter (hol : List Date) (r d : Date) (h : r.toDays + 15 ≤ d.toDays) :
    commentDeadline hol r ≤ art6Deadline hol r (some d) := by
  have hrd : r ≤ d := show r.toDays ≤ d.toDays by omega
  exact periodEnd_days_le_shift hol hrd (m := 35) (n := 20) (by omega) (by omega) (by omega)

/-- Art. 6(7) second subparagraph, counterexample: requesting additional information can shorten
    the period when the information arrives quickly (notified Monday 5 January 2026, additional
    information on 6 January: 26 January instead of 9 February 2026). -/
theorem early_info_shortens :
    art6Deadline [] ⟨2026, 1, 5⟩ (some ⟨2026, 1, 6⟩) < commentDeadline [] ⟨2026, 1, 5⟩ := by
  decide

/-- Art. 6(3): number of Member States considering their security or public order likely to be
    affected. -/
def concernedCount (concerned : MemberState → Bool) : Nat := MemberState.all.countP concerned

/-- Art. 6(3): at least one third of the Member States are concerned. -/
def oneThirdReached (concerned : MemberState → Bool) : Bool :=
  decide (MemberState.all.length ≤ 3 * concernedCount concerned)

/-- Art. 6(3): there are 27 Member States. -/
theorem memberStates_length : MemberState.all.length = 27 := rfl

/-- Art. 6(3): one third means nine Member States. -/
theorem oneThird_iff (c : MemberState → Bool) : oneThirdReached c = true ↔ 9 ≤ concernedCount c := by
  unfold oneThirdReached
  rw [memberStates_length, decide_eq_true_iff]
  constructor <;> intro h <;> omega

/-- Art. 6(3): the Commission shall issue an opinion where justified once one third of Member
    States are concerned (otherwise it may). -/
def commissionMustIssue (justified : Bool) (concerned : MemberState → Bool) : Bool :=
  justified && oneThirdReached concerned

/-- Art. 6(3): more concerned Member States never remove the duty to issue an opinion. -/
theorem mustIssue_mono (j : Bool) {c₁ c₂ : MemberState → Bool}
    (h : ∀ m, c₁ m = true → c₂ m = true) (h1 : commissionMustIssue j c₁ = true) :
    commissionMustIssue j c₂ = true := by
  simp only [commissionMustIssue, Bool.and_eq_true] at *
  refine ⟨h1.1, ?_⟩
  rw [oneThird_iff] at *
  have := countP_le_of_imp c₁ c₂ h MemberState.all
  unfold concernedCount at *
  omega

/-- Art. 6(1) third sentence: the screening Member State endeavours to indicate whether the FDI is
    likely to fall within Regulation 139/2004, which turns on the Union dimension of its Art. 1. -/
def mergerIndication (concerned : List Undertaking) : Bool := communityDimension concerned

/-- Art. 6(8): the screening Member State may decide before the Art. 6(7) deadlines only where it
    considers that immediate action is required, has notified that intention and duly justified
    it. -/
def earlyDecisionAllowed (immediateActionRequired notified justified : Bool) : Bool :=
  immediateActionRequired && notified && justified

/-- Art. 6(9): who takes the final screening decision. -/
inductive DecisionMaker where
  /-- The Member State undertaking the screening. -/
  | screeningMemberState
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 6(9): the final screening decision is taken by the screening Member State, whatever the
    comments and opinions. -/
def finalDecisionBy (_commentsReceived _opinionIssued : Bool) : DecisionMaker :=
  .screeningMemberState

/-- Art. 6(9): a Commission opinion never transfers the decision. -/
theorem decision_stays (c o : Bool) : finalDecisionBy c o = .screeningMemberState := rfl

/-! ## FDIs not undergoing screening (Art. 7) -/

/-- Art. 7(6) first sentence: last day for comments and opinions, 35 calendar days following
    receipt of the Art. 7(5) information or the Art. 9(5) notification. -/
def art7Deadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 35)

/-- Art. 7(6) second sentence: the Commission has 15 additional calendar days where its opinion
    follows comments from other Member States. -/
def art7CommissionDeadline (hol : List Date) (receipt : Date) (followsComments : Bool) : Nat :=
  if followsComments then periodEnd hol receipt (.days 50) else art7Deadline hol receipt

/-- Art. 7(6): the Commission's deadline is never earlier than the Member States' deadline. -/
theorem art7_ordered (hol : List Date) (r : Date) (fc : Bool) :
    art7Deadline hol r ≤ art7CommissionDeadline hol r fc := by
  unfold art7CommissionDeadline
  split
  · exact periodEnd_days_le_days hol r (m := 35) (n := 50) (by omega) (by omega)
  · exact Nat.le_refl _

/-- Art. 7(8): last day for comments and opinions, 15 months after completion. -/
def art7WindowEnd (hol : List Date) (completion : Date) : Nat :=
  periodEnd hol completion (.months 15)

/-- Art. 7(8), (10): comments or an opinion on an FDI not undergoing screening are possible on
    day `act`; `completion` is `none` for a planned FDI. -/
def art7Available (hol : List Date) (completion : Option Date) (act : Date) : Bool :=
  match completion with
  | none => true
  | some c => decide (art7Cutoff ≤ c) && decide (act.toDays ≤ art7WindowEnd hol c)

/-- Art. 7(10): no Art. 7 cooperation for an FDI completed before 10 April 2019. -/
theorem art7_old_fdi (hol : List Date) (c act : Date) (h : c < art7Cutoff) :
    art7Available hol (some c) act = false := by
  have h' : c.toDays < art7Cutoff.toDays := h
  have : ¬ art7Cutoff ≤ c := fun hc => by have : art7Cutoff.toDays ≤ c.toDays := hc; omega
  simp [art7Available, this]

/-- Art. 7(8): the window is at least 15 months, so acting within the 15th month anniversary is
    always in time for an FDI completed from 10 April 2019. -/
theorem art7_window (hol : List Date) (c act : Date) (h0 : art7Cutoff ≤ c)
    (h : act.toDays ≤ (Period.months 15).lastDay c) :
    art7Available hol (some c) act = true := by
  have := lastDay_le_periodEnd hol c (.months 15)
  have h2 : act.toDays ≤ art7WindowEnd hol c := by unfold art7WindowEnd; omega
  simp [art7Available, h0, h2]

/-! ## Projects or programmes of Union interest (Art. 8, Annex) -/

/-- Annex: projects and programmes listed in the Annex as replaced by 2021/2126 or by
    2026/2565. -/
inductive Programme where
  /-- European GNSS programmes (Galileo and EGNOS). -/
  | gnss
  /-- Copernicus. -/
  | copernicus
  /-- Preparatory Action on the new EU GOVSATCOM programme. -/
  | govsatcomPrep
  /-- (EU) Space Programme. -/
  | space
  /-- Horizon 2020. -/
  | horizon2020
  /-- Horizon Europe. -/
  | horizonEurope
  /-- Euratom Research and Training Programme 2021-25. -/
  | euratom2021
  /-- Euratom Research and Training Programme 2026-2027. -/
  | euratom2026
  /-- Trans-European Networks for Transport. -/
  | tenT
  /-- Trans-European Networks for Energy. -/
  | tenE
  /-- Trans-European Networks for Telecommunications. -/
  | tenTele
  /-- Connecting Europe Facility. -/
  | cef
  /-- Digital Europe Programme. -/
  | digitalEurope
  /-- European Defence Industrial Development Programme. -/
  | edidp
  /-- Preparatory Action on Defence Research. -/
  | padr
  /-- European Defence Fund. -/
  | edf
  /-- Permanent structured cooperation (PESCO). -/
  | pesco
  /-- European Joint Undertaking for ITER. -/
  | iter
  /-- EU4Health Programme. -/
  | eu4health
  /-- Strategic Technologies for Europe Platform (STEP). -/
  | step
  /-- EU Secure Connectivity Programme (IRIS²). -/
  | iris2
  /-- Act in Support of Ammunition Production (ASAP). -/
  | asap
  /-- EDIRPA. -/
  | edirpa
  /-- Security Action for Europe (SAFE). -/
  | safe
  /-- InvestEU, excluding social investments and skills. -/
  | investEU
  /-- Critical Raw Materials Act. -/
  | crma
  /-- Net Zero Industry Act. -/
  | nzia
  /-- Innovation Fund. -/
  | innovationFund
  /-- Customs Control Equipment Instrument. -/
  | customsEquipment
  /-- Important Projects of Common European Interest. -/
  | ipcei
  deriving DecidableEq, Repr

/-- Annex as replaced by Delegated Regulation 2021/2126 (18 entries). -/
def annex2021 : List Programme :=
  [.gnss, .copernicus, .govsatcomPrep, .space, .horizon2020, .horizonEurope, .euratom2021, .tenT,
   .tenE, .tenTele, .cef, .digitalEurope, .edidp, .padr, .edf, .pesco, .iter, .eu4health]

/-- Annex as replaced by Delegated Regulation 2026/2565 (24 entries). -/
def annex2026 : List Programme :=
  [.space, .horizon2020, .horizonEurope, .euratom2026, .tenT, .tenE, .cef, .digitalEurope, .edidp,
   .edf, .pesco, .iter, .eu4health, .step, .iris2, .asap, .edirpa, .safe, .investEU, .crma, .nzia,
   .innovationFund, .customsEquipment, .ipcei]

/-- Annex: entry counts of the two versions. -/
theorem annex_lengths : annex2021.length = 18 ∧ annex2026.length = 24 := ⟨rfl, rfl⟩

/-- Art. 8(3) and Annex: date of the consolidated version including Delegated Regulation
    2021/2126. -/
def annex2021From : Date := ⟨2021, 12, 23⟩

/-- Art. 2 of Delegated Regulation 2026/2565: entry into force on 7 December 2026. -/
def annex2026From : Date := ⟨2026, 12, 7⟩

/-- Art. 2 of Delegated Regulation 2026/2565: twentieth day following publication on 17 November
    2026. -/
theorem annex2026From_eq : entryIntoForce ⟨2026, 11, 17⟩ none = annex2026From := by decide

/-- Art. 8(3) and Annex: the list in force on a date (`none` before 23 December 2021, earlier
    versions not modelled). -/
def annexAt (d : Date) : Option (List Programme) :=
  if annex2026From ≤ d then some annex2026
  else if annex2021From ≤ d then some annex2021
  else none

/-- Art. 8(3): a programme is of Union interest on a date if it is listed in the Annex; `none`
    before 23 December 2021, where the Annex version is not modelled. -/
def unionInterest (d : Date) (p : Programme) : Option Bool :=
  (annexAt d).map (fun l => l.contains p)

/-- Annex as replaced by 2026/2565: Galileo and EGNOS are no longer listed separately, SAFE is
    added. -/
theorem annex2026_changes :
    unionInterest ⟨2026, 12, 6⟩ .gnss = some true ∧
      unionInterest ⟨2026, 12, 7⟩ .gnss = some false ∧
      unionInterest ⟨2026, 12, 6⟩ .safe = some false ∧
      unionInterest ⟨2026, 12, 7⟩ .safe = some true := by
  decide

/-- Art. 8(2)(c): the Member State must explain to the Commission when it does not follow an
    opinion on an FDI affecting a project or programme of Union interest. -/
def explanationRequired (opinionIssued followed : Bool) : Bool := opinionIssued && !followed

/-- Art. 8(2)(c): following the opinion removes the duty to explain. -/
theorem followed_no_explanation (o : Bool) : explanationRequired o true = false := by
  cases o <;> rfl

/-- Art. 8(2)(b) and 6(3) second subparagraph: under Art. 8 the opinion itself is sent to the
    other Member States; under Art. 6 they are only notified that an opinion was issued. -/
def opinionSentToOthers (art8 : Bool) : Bool := art8

/-! ## Information (Art. 9) -/

/-- Art. 9(2)(a)-(f): the information to be provided. -/
structure Information where
  /-- (a) ownership structure, ultimate investor, participation in the capital. -/
  ownership : Bool
  /-- (b) approximate value. -/
  value : Bool
  /-- (c) products, services and business operations. -/
  operations : Bool
  /-- (d) Member States with relevant business operations. -/
  memberStates : Bool
  /-- (e) funding and its source. -/
  funding : Bool
  /-- (f) planned or actual completion date. -/
  completionDate : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): all six items are provided. -/
def Information.complete (i : Information) : Bool :=
  i.ownership && i.value && i.operations && i.memberStates && i.funding && i.completionDate

/-! ## Other periods (Arts. 3(7), 5, 15, 16) -/

/-- Art. 3(7) second sentence: last day to notify a new or amended screening mechanism, 30 days
    after its entry into force. -/
def mechanismNotificationDeadline (hol : List Date) (mechanismInForce : Date) : Nat :=
  periodEnd hol mechanismInForce (.days 30)

/-- Art. 5(1): the annual report submitted in `year` covers the preceding calendar year and is
    due by 31 March. -/
def annualReportDue (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 15(1): the k-th evaluation (k = 0 for the first) is due by 12 October of 2023 + 5k. -/
def evaluationDue (k : Nat) : Date := ⟨2023 + 5 * k, 10, 12⟩

/-- Art. 16(6): last day for an objection to a delegated act, two months from notification,
    four if extended. -/
def objectionDeadline (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

end EuLaw.Trade.FDIScreening
