import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2015/478: common rules for imports (safeguard regulation)

Regulation (EU) 2015/478 of the European Parliament and of the Council of 11 March 2015 on common
rules for imports (codification), OJ L 83, 27.3.2015, p. 16,
ELI <http://data.europa.eu/eli/reg/2015/478/oj>. Version used: the original text `32015R0478`,
read on CELLAR on 11 December 2026. CELLAR records no amending act and no corrigendum, so the
original text is the text in force. Pending proposals were not checked against their text; none
is modelled.

## Checked figures and rules

* Art. 1(1): the Regulation applies to imports from third countries except textiles under
  Regulation (EC) No 517/94 and products of the countries listed in Regulation (EC) No 625/2009.
  Art. 1(2): those products are freely imported and, without prejudice to Chapter V, not subject
  to quantitative restrictions.
* Art. 2: Member States inform the Commission of import trends calling for surveillance or
  safeguards; the Commission passes the information on immediately.
* Art. 3: Committee on Safeguards; Art. 3(2), (3), (4) refer to Arts. 4, 5, and 8 with 5 of
  Regulation (EU) No 182/2011. Art. 3(5): a written procedure is terminated without result where
  the chair so decides or, for definitive measures under Art. 16, a majority as defined in
  Art. 5(1) of Reg 182/2011 requests it; where the draft was discussed, a simple majority of
  members; where it was not discussed, at least a quarter of members.
* Art. 4: the investigation precedes any safeguard measure (without prejudice to Art. 7);
  Art. 4(3) definitions of serious injury, threat and Union producers.
* Art. 5(1): the Commission initiates the investigation within 1 month of receipt of the Member
  State's information and publishes a notice; it informs the Member States of its analysis
  normally within 21 days. Art. 5(4): access to the non-confidential file; Art. 5(5): oral
  hearing on written application within the period of the notice, showing likely effect and
  special reasons; Art. 5(6): facts available; Art. 5(7): decision not to initiate notified
  within 1 month.
* Art. 6(2): where, within 9 months of initiation, the Commission considers that no measures are
  necessary, the investigation is terminated within a month. Art. 6(3): decisions on measures no
  later than 9 months from initiation, extendable in exceptional circumstances by at most 2
  months with a notice in the Official Journal. The brief's "nine months, extendable by two" is
  confirmed.
* Art. 7(1): provisional measures in critical circumstances on a preliminary determination with
  clear evidence; at most 200 days. Art. 7(2): they take the form of an increase in customs duty.
  Art. 7(4): duties refunded if repealed for absence of injury. Correction to the brief: the
  200 days are in Art. 7, not in Arts. 15 and 16.
* Art. 8: use limitation, confidentiality, reasons for a confidentiality request, information
  disregarded where the request is unjustified and the supplier allows neither publication nor a
  summary; information is confidential where disclosure would significantly harm the supplier.
* Art. 9: injury factors (modelled as an input).
* Art. 10(3): surveillance measures cease to be valid, unless otherwise provided, at the end of
  the second 6-month period following the 6 months in which they were introduced.
* Art. 11(1): surveillance documents issued free of charge for any quantity within a maximum of
  5 working days of receipt; the application is deemed received no later than 3 working days
  after submission unless proved otherwise. Art. 11(3): valid throughout the Union. Art. 11(4):
  a price, value or quantity excess of less than 5 % does not preclude release; the Commission
  may fix another percentage, which should not normally exceed 10 %.
* Art. 12 and 13: regional surveillance, documents within 5 working days (3 working days deemed
  receipt), required in the region only.
* Art. 14(1): Member States communicate surveillance data within the first 10 days of each month.
* Art. 15(1) and (2): conditions for safeguard measures; for WTO members both conditions must be
  met. Art. 15(3): a quota is not set lower than the average of imports over the last 3
  representative years unless a different level is necessary. Art. 15(4): allocation in
  proportion to past shares, with a departure for disproportionate increases (third
  subparagraph). Art. 15(5): goods en route are released. Art. 15(6): decision within 5 working
  days of a Member State's request.
* Art. 16: measures under the examination procedure; Art. 15(2) to (5) apply.
* Art. 18: no safeguard measure against a developing country WTO member whose share of Union
  imports does not exceed 3 %, provided developing country members with less than 3 % each
  collectively account for not more than 9 %. Correction to the brief: the rule is a threshold
  exemption, there is no other "developing country treatment" in the text.
* Art. 19(1): at most 4 years including any provisional measure. Art. 19(2): extension possible
  (except for measures under Art. 15(4) third subparagraph) if still necessary and producers are
  adjusting. Art. 19(3): an extended measure is not more restrictive than at the end of the
  initial period. Art. 19(4): measures longer than 1 year are progressively liberalised at regular
  intervals. Art. 19(5): total period, provisional, initial and extensions, at most 8 years.
  Correction to the brief: the duration rules are in Art. 19, not Arts. 15 and 16.
* Art. 20(1): for measures longer than 3 years, the review is made no later than the mid-point.
* Art. 21(1): no further measure until a period equal to the duration of the previous measure has
  elapsed, and not less than 2 years. Art. 21(2): a measure of 180 days or less may be re-imposed
  if at least 1 year has elapsed since the introduction of a measure on the product and such a
  measure has not been applied more than twice in the preceding 5 years. Correction to the brief:
  these are in Art. 21.
* Art. 24(2): national prohibitions, quantitative restrictions or surveillance on grounds of
  public morality, policy or security, health and life, national treasures, industrial and
  commercial property; foreign exchange formalities and formalities under agreements.
* Art. 25(2): Arts. 10 to 14 and 21 do not apply to agricultural products needing a licence under
  the CMO rules; Arts. 15, 17 and 20 to 24 do not apply where those rules provide quantitative
  restrictions.
* Art. 26: Regulation (EC) No 260/2009 repealed. Art. 27: entry into force on the twentieth day
  after publication (27 March 2015), i.e. 16 April 2015.

## Case law (operative parts read on CELLAR in this run)

* C-399/22 (4 October 2024): Art. 207 TFEU, Regulation 2015/478 and Regulation 1308/2013 do not
  permit a Member State unilaterally to ban the import of agricultural goods whose labelling
  systematically fails to indicate the right country or territory of origin. In its reasoning
  (paras. 243 to 245) the Court reads Art. 24(2)(a) as without prejudice to other provisions,
  such as Art. 194 of Regulation 1308/2013, so that it does not enable unilateral safeguard
  measures on agricultural goods. Modelled in `c399_22` as a restriction resting on no
  Art. 24(2)(a) ground and no Chapter V measure (our representation, not the Court's).
* C-772/23 P (12 December 2024), Euranimi v Commission: appeal against the General Court's
  judgment on the 2021 extension of the steel safeguard under Art. 19(2) dismissed; the Court
  notes (para. 48) that serious injury is assessed in a different context for an extension than
  for the initial measure. The extension conditions are modelled as inputs.

## Representation and assumptions

Dates use `EuLaw.Time` and time limits for Commission action use Regulation 1182/71 with the
holidays of the institution (as in `EuLaw.Trade.Timeline`). Working-day counts reuse
`EuLaw.Institutions.AccessToDocuments.addWorkingDays`. Shares are compared by cross
multiplication (no rounding).

Assumptions:
* Durations of measures are periods of application, not time limits for action: a measure
  applied from day `start` for `n` years has as last day the 1182/71 Art. 3(2)(c) anniversary of
  `start`, without the Art. 3(4) extension (same reading as `EuLaw.Trade.Timeline`). The duration
  of a measure in days is `last - start`.
* Art. 19(1): the 4 and 8 years run from the first day of application of the measure, the
  provisional measure if any.
* Art. 21(1): the period equal to the previous measure, and the 2 years, run from the last day of
  the previous measure; the further measure may apply from the day after both have elapsed.
* Art. 21(2): "at least 1 year has elapsed" means the new measure starts after the first
  anniversary of the introduction of every earlier measure on the product; a measure counts in
  the "5-year period immediately preceding" if the new start is on or before the fifth
  anniversary of its introduction; every earlier safeguard measure on the product counts, not
  only measures of 180 days or less (the stricter reading of "such a safeguard measure").
* Art. 6(2): the month for termination runs from the day on which the Commission considers that
  no measures are necessary.
* Art. 10(3): the "6 months in which the measures were introduced" are the calendar half-year
  (January to June, July to December) of introduction.
* Art. 15(2): the "two conditions" are greatly increased quantities and terms or conditions, so
  that for WTO members the "and/or" becomes "and"; serious injury or its threat is required in
  every case.
* Art. 19(4): progressive liberalisation is modelled as a strictly increasing openness level (for
  example quota volume) over the regular intervals.
* Qualitative assessments (serious injury, Art. 9 factors, Union interest, critical
  circumstances, necessity, adjustment, confidentiality, regional appropriateness) are inputs.

Not modelled: Art. 2 (information by Member States), the Art. 9 injury factors (inputs), Annex I
form details (Art. 11(2), (8) to (10)), regional measures under Art. 17, the substance of Art. 22
(only its procedure is in `procedureFor`), Art. 23 (annual report).
-/

namespace EuLaw.Trade.ImportRules

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add le_addWorkingDays)

/-! ## Calendar helpers -/

/-- Helper for Art. 19(1) and (5): adding more months never gives an earlier calendar key. -/
theorem addMonths_key_mono_n (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    simp only [Date.addMonths, Date.key]
    omega

/-- Helper for Art. 19(1) and (5): adding more months never gives an earlier day. -/
theorem addMonths_toDays_mono_n {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_mono_n d h)

/-- Helper for Art. 6(3): a Reg 1182/71 period of more months never ends earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {a b : Nat}
    (ha : 1 ≤ a) (h : a ≤ b) :
    periodEnd hol d (.months a) ≤ periodEnd hol d (.months b) := by
  have hm := nextWorkingDay_mono hol (addMonths_toDays_mono_n hd h)
  have ea : (Period.months a).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  have eb : (Period.months b).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  simp only [periodEnd, ea, eb, reduceIte, Period.lastDay]
  exact Nat.max_le.2 ⟨Nat.le_trans hm (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-! ## Scope and free importation (Arts. 1, 24) -/

/-- Art. 1(1): the origin regime of an imported product. -/
inductive Origin where
  /-- Art. 1(1)(a): textile products under the specific rules of Regulation (EC) No 517/94. -/
  | textiles517
  /-- Art. 1(1)(b): products from third countries listed in Regulation (EC) No 625/2009. -/
  | listed625
  /-- Any other product originating in a third country. -/
  | general
  deriving DecidableEq, Repr

/-- Art. 1(1): whether the Regulation applies. -/
def inScope : Origin → Bool
  | .general => true
  | _ => false

/-- Art. 24(2)(a): national grounds for prohibitions, quantitative restrictions or surveillance. -/
inductive NationalGround where
  | publicMorality
  | publicPolicy
  | publicSecurity
  /-- Protection of health and life of humans, animals or plants. -/
  | lifeAndHealth
  /-- National treasures of artistic, historic or archaeological value. -/
  | nationalTreasures
  | industrialCommercialProperty
  deriving DecidableEq, Repr

/-- Art. 1(2) with Art. 24: a quantitative restriction on a product is compatible with the
    Regulation only outside its scope, under a safeguard measure of Chapter V, under special rules
    of an agreement with third countries (Art. 24(1)), or on an Art. 24(2)(a) national ground. -/
def quantitativeRestrictionAllowed (o : Origin) (safeguard agreement : Bool)
    (ground : Option NationalGround) : Bool :=
  !inScope o || safeguard || agreement || ground.isSome

/-- Art. 1(2): the principle of free importation. -/
theorem free_importation (g : Option NationalGround) (hg : g = none) :
    quantitativeRestrictionAllowed .general false false g = false := by
  subst hg; rfl

/-- Art. 1(2) and Art. 24(2) as interpreted in C-399/22: a unilateral national import ban on
    goods whose origin labelling systematically fails to comply with EU law rests on no Art. 24(2)
    ground (it is not in `NationalGround`) and on no safeguard measure, so it is not permitted. -/
theorem c399_22 : quantitativeRestrictionAllowed .general false false none = false := rfl

/-- Art. 24(2)(b) and (c): formalities which the Regulation does not preclude (not restrictions). -/
inductive Formality where
  | foreignExchange
  | internationalAgreement
  deriving DecidableEq, Repr

/-- Art. 24(2) second and third subparagraphs: when the Commission must be informed of a national
    measure: before introduction, or immediately on adoption in extreme urgency. -/
def notificationTiming (extremeUrgency : Bool) : String :=
  if extremeUrgency then "immediately upon adoption" else "before introduction or amendment"

/-! ## Committee and procedures (Art. 3) -/

/-- Art. 3(2) to (4): comitology procedures of Regulation (EU) No 182/2011. -/
inductive Procedure where
  /-- Art. 3(2): Art. 4 of Reg 182/2011. -/
  | advisory
  /-- Art. 3(3): Art. 5 of Reg 182/2011. -/
  | examination
  /-- Art. 3(4): Art. 8 with Art. 5 of Reg 182/2011. -/
  | immediatelyApplicable
  deriving DecidableEq, Repr

/-- Arts. 6(2), 10(2), 15(6), 16, 20(2) and 22: decisions for which a procedure is named. -/
inductive Decision where
  /-- Art. 6(2): termination of an investigation. -/
  | termination
  /-- Art. 10(2): imposition of surveillance. -/
  | surveillance
  /-- Art. 15(6): measures at a Member State's request (urgent or not). -/
  | art15 (urgent : Bool)
  /-- Art. 16: measures in the Union interest. -/
  | art16
  /-- Art. 20(2): revocation or amendment. -/
  | revocation
  /-- Art. 22: international obligations. -/
  | international
  deriving DecidableEq, Repr

/-- Arts. 6(2), 10(2), 15(6), 16, 20(2), 22: the procedure for each decision. -/
def procedureFor : Decision → Procedure
  | .termination => .advisory
  | .surveillance => .advisory
  | .art15 true => .immediatelyApplicable
  | .art15 false => .examination
  | .art16 => .examination
  | .revocation => .examination
  | .international => .examination

/-- Art. 3(5): the three cases of written procedure. -/
inductive WrittenCase where
  /-- Definitive measures under Art. 16. -/
  | definitiveArt16
  /-- Other instances where the draft was discussed in the Committee. -/
  | discussed
  /-- Other instances where it was not. -/
  | notDiscussed
  deriving DecidableEq, Repr

/-- Art. 3(5): the written procedure ends without result. `qmvRequest` says whether the requesting
    members form a majority as defined in Art. 5(1) of Reg 182/2011 (an input); `requesting` and
    `members` are head counts. A simple majority is more than half of the members. -/
def writtenTerminated (c : WrittenCase) (chair qmvRequest : Bool) (requesting members : Nat) :
    Bool :=
  chair || match c with
    | .definitiveArt16 => qmvRequest
    | .discussed => decide (members < 2 * requesting)
    | .notDiscussed => decide (members ≤ 4 * requesting)

/-- Art. 3(5): a request blocking a discussed draft also blocks an undiscussed one (a simple
    majority is at least a quarter). -/
theorem discussed_blocks_le (chair qmv : Bool) (r m : Nat)
    (h : writtenTerminated .discussed chair qmv r m = true) :
    writtenTerminated .notDiscussed chair qmv r m = true := by
  simp only [writtenTerminated, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (by omega)

/-! ## Investigation (Arts. 4 to 6, 8) -/

/-- Art. 4(1) and Art. 7(1): the investigation precedes any safeguard measure, except a
    provisional measure, which may be taken at any time. -/
def investigationPrecedes (provisional investigationCompleted : Bool) : Bool :=
  provisional || investigationCompleted

/-- Art. 5(1): last day for initiating the investigation, 1 month from receipt of the Member
    State's information. -/
def initiationDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 5(1) third subparagraph: normal last day for informing the Member States of the analysis,
    21 days from the date on which the information is provided. -/
def analysisDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 21)

/-- Art. 5(7): last day for informing the Member States that the evidence is insufficient. -/
def insufficientEvidenceDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 5(5): an interested party must be heard orally. -/
def mustHear (writtenInTime likelyAffected specialReasons : Bool) : Bool :=
  writtenInTime && likelyAffected && specialReasons

/-- Art. 5(4): a document of the file which a party that came forward may inspect on request. -/
structure FileItem where
  internal : Bool
  relevant : Bool
  confidential : Bool
  usedInInvestigation : Bool
  deriving DecidableEq, Repr

/-- Art. 5(4): right to inspect, on written request, for a party that came forward or the
    exporting country. -/
def mayInspect (cameForward writtenRequest : Bool) (i : FileItem) : Bool :=
  cameForward && writtenRequest && !i.internal && i.relevant && !i.confidential &&
    i.usedInInvestigation

/-- Art. 6(3): extension of the time limit for decisions. -/
structure Extension where
  months : Nat
  exceptional : Bool
  noticePublished : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): an extension is valid in exceptional circumstances, for at most 2 months, with a
    notice in the Official Journal. -/
def Extension.valid (e : Extension) : Bool :=
  decide (1 ≤ e.months) && decide (e.months ≤ 2) && e.exceptional && e.noticePublished

/-- Art. 6(3): number of months available for the decision on measures. -/
def decisionMonths : Option Extension → Nat
  | some e => if e.valid then 9 + e.months else 9
  | none => 9

/-- Art. 6(3): last day for the decision on surveillance or safeguard measures. -/
def decisionDeadline (hol : List Date) (init : Date) (ext : Option Extension) : Nat :=
  periodEnd hol init (.months (decisionMonths ext))

/-- Art. 6(2): last day for terminating the investigation, a month from the day on which the
    Commission considers (within 9 months of initiation) that no measures are necessary. -/
def terminationDeadline (hol : List Date) (consideredOn : Date) : Nat :=
  periodEnd hol consideredOn (.months 1)

/-- Art. 6(3): the decision period is between 9 and 11 months. -/
theorem decisionMonths_bounds (e : Option Extension) :
    9 ≤ decisionMonths e ∧ decisionMonths e ≤ 11 := by
  cases e with
  | none => decide
  | some e =>
    simp only [decisionMonths]
    split
    · rename_i h
      simp only [Extension.valid, Bool.and_eq_true, decide_eq_true_eq] at h
      omega
    · omega

/-- Art. 6(3): the decision deadline is never before the 9-month deadline. -/
theorem decisionDeadline_ge_nine (hol : List Date) {init : Date} (hi : init.Valid)
    (e : Option Extension) :
    periodEnd hol init (.months 9) ≤ decisionDeadline hol init e :=
  periodEnd_months_mono hol hi (by decide) (decisionMonths_bounds e).1

/-- Art. 6(3): the decision deadline is never after the 11-month deadline. -/
theorem decisionDeadline_le_eleven (hol : List Date) {init : Date} (hi : init.Valid)
    (e : Option Extension) :
    decisionDeadline hol init e ≤ periodEnd hol init (.months 11) :=
  periodEnd_months_mono hol hi (by have := (decisionMonths_bounds e).1; omega)
    (decisionMonths_bounds e).2

/-- Art. 6(3): an extension without a notice in the Official Journal does not extend. -/
theorem no_notice_no_extension (m : Nat) (ex : Bool) :
    decisionMonths (some ⟨m, ex, false⟩) = 9 := by
  simp [decisionMonths, Extension.valid]

/-- Art. 8: information received under the Regulation. -/
structure Info where
  /-- Art. 8(2): of a confidential nature. -/
  confidentialNature : Bool
  /-- Art. 8(2): provided on a confidential basis. -/
  providedConfidentially : Bool
  /-- Art. 8(4): disclosure likely to have a significantly adverse effect on the supplier. -/
  adverseEffect : Bool
  /-- Art. 8(2): specific permission from the supplier. -/
  permission : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2) and (4): the information is confidential. -/
def Info.confidential (i : Info) : Bool :=
  i.confidentialNature || i.providedConfidentially || i.adverseEffect

/-- Art. 8(2): the Commission and Member States may reveal the information. -/
def Info.mayReveal (i : Info) : Bool := !i.confidential || i.permission

/-- Art. 8(3) second subparagraph: the information may be disregarded where the confidentiality
    request is unjustified and the supplier allows neither publication nor a summary. -/
def mayDisregard (requestJustified allowsDisclosureOrSummary : Bool) : Bool :=
  !requestJustified && !allowsDisclosureOrSummary

/-- Art. 8(4): information whose disclosure would significantly harm the supplier is never
    revealed without permission. -/
theorem adverse_needs_permission (i : Info) (h : i.adverseEffect = true)
    (hp : i.permission = false) : i.mayReveal = false := by
  simp [Info.mayReveal, Info.confidential, h, hp]

/-! ## Provisional measures (Art. 7) -/

/-- Art. 7(2): the form of a provisional measure. -/
inductive ProvisionalForm where
  /-- An increase in the existing level of customs duty, zero or higher. -/
  | dutyIncrease
  | quota
  | other
  deriving DecidableEq, Repr

/-- Art. 7: a provisional safeguard measure. `days` is its duration (`last - start`). -/
structure Provisional where
  criticalCircumstances : Bool
  clearEvidence : Bool
  days : Nat
  form : ProvisionalForm
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): conditions, duration of at most 200 days, and form. -/
def Provisional.lawful (p : Provisional) : Bool :=
  p.criticalCircumstances && p.clearEvidence && decide (p.days ≤ 200) && p.form == .dutyIncrease

/-- Art. 7(1): last day of a provisional measure applied from `start` for `days` days. -/
def provisionalLast (start : Date) (days : Nat) : Nat := Period.lastDay start (.days days)

/-- Art. 7(4): refund of the duties collected where the measure is repealed because no serious
    injury or threat exists. -/
def refundDue (repealedForNoInjury : Bool) (collected : Nat) : Nat :=
  if repealedForNoInjury then collected else 0

/-- Art. 7(1): a lawful provisional measure lasts at most 200 days. -/
theorem provisional_le_200 (p : Provisional) (h : p.lawful = true) : p.days ≤ 200 := by
  simp only [Provisional.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 7(2): a provisional measure cannot be a quota. -/
theorem provisional_not_quota (p : Provisional) (h : p.form = .quota) : p.lawful = false := by
  simp [Provisional.lawful, h]

/-! ## Surveillance (Arts. 10 to 14) -/

/-- Art. 10(3): last day of validity of a surveillance measure introduced on `intro`, unless the
    decision provides otherwise (`override`): the end of the second calendar half-year following
    the half-year of introduction. -/
def surveillanceExpiry (intro : Date) (override : Option Date) : Date :=
  match override with
  | some d => d
  | none =>
    let k := intro.year * 2 + (intro.month - 1) / 6 + 2
    if k % 2 = 0 then ⟨k / 2, 6, 30⟩ else ⟨k / 2, 12, 31⟩

/-- Art. 10(3): by default the measure is valid beyond the day of introduction (in calendar
    order) and ends before the second anniversary year. -/
theorem surveillanceExpiry_bounds (intro : Date) (hm : intro.month ≤ 12) (hd : intro.day ≤ 31) :
    intro.key < (surveillanceExpiry intro none).key ∧
      (surveillanceExpiry intro none).key < (intro.year + 2) * 10000 := by
  simp only [surveillanceExpiry, Date.key]
  split <;> simp only [] <;> omega

/-- Art. 11(1): the day on which the application is received: the proved day, or else 3 working
    days after submission. -/
def deemedReceipt (hol : List Date) (submission : Nat) (proved : Option Nat) : Nat :=
  proved.getD (addWorkingDays hol submission 3)

/-- Art. 11(1) and 13(1): last day for issuing the surveillance document, 5 working days from
    receipt. -/
def issueDeadline (hol : List Date) (submission : Nat) (proved : Option Nat) : Nat :=
  addWorkingDays hol (deemedReceipt hol submission proved) 5

/-- Art. 11(1): without proof of receipt the document is due 8 working days after submission. -/
theorem issueDeadline_default (hol : List Date) (s : Nat) :
    issueDeadline hol s none = addWorkingDays hol s 8 :=
  (addWorkingDays_add hol s 3 5).symm

/-- Art. 11(1): at least 8 calendar days after submission. -/
theorem issueDeadline_ge (hol : List Date) (s : Nat) : s + 8 ≤ issueDeadline hol s none := by
  rw [issueDeadline_default]; exact le_addWorkingDays hol s 8

/-- Art. 11(5), Art. 13(1) last sentence and Art. 15(1)(a): a surveillance document may be used
    on day `useDay` only while the import arrangements remain liberalised and not beyond its period
    of validity, ending on day `validUntil` (fixed with the surveillance or limited by a safeguard
    measure). -/
def documentUsable (liberalised : Bool) (useDay validUntil : Nat) : Bool :=
  liberalised && decide (useDay ≤ validUntil)

/-- Arts. 10, 11 and 13: kinds of surveillance. Member States are named by strings. -/
inductive Surveillance where
  /-- Art. 10(1)(a). -/
  | retrospective
  /-- Art. 10(1)(b), Art. 11. -/
  | prior
  /-- Arts. 12 and 13: confined to the listed Member States. -/
  | regional (states : List String)
  deriving DecidableEq, Repr

/-- Art. 11(1) and (3), Art. 13(1): a surveillance document is needed for release for free
    circulation in Member State `ms`; a prior Union document is valid throughout the Union. -/
def documentNeeded : Surveillance → String → Bool
  | .retrospective, _ => false
  | .prior, _ => true
  | .regional states, ms => states.contains ms

/-- Art. 11(4): default tolerance, 5 % in basis points. -/
def defaultTolerance : Nat := 500

/-- Art. 11(4): an excess of the actual figure over the documented one of less than the tolerance
    (in basis points) does not preclude release. -/
def withinTolerance (tolBp documented actual : Nat) : Bool :=
  decide (actual ≤ documented) || decide (10000 * (actual - documented) < tolBp * documented)

/-- Art. 11(4): a different percentage should not normally exceed 10 %. -/
def toleranceNormal (tolBp : Nat) : Bool := decide (tolBp ≤ 1000)

/-- Art. 11(4): a larger tolerance accepts more. -/
theorem withinTolerance_mono {t u : Nat} (h : t ≤ u) (d a : Nat)
    (ht : withinTolerance t d a = true) : withinTolerance u d a = true := by
  simp only [withinTolerance, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases ht with ht | ht
  · exact Or.inl ht
  · exact Or.inr (Nat.lt_of_lt_of_le ht (Nat.mul_le_mul_right d h))

/-- Art. 14(1): last day of the month `m` of year `y` for communicating surveillance data. -/
def communicationDeadline (y m : Nat) : Date := ⟨y, m, 10⟩

/-! ## Safeguard measures (Arts. 15 to 18) -/

/-- Art. 15(1): the factual triggers. -/
structure Trigger where
  greatlyIncreasedQuantities : Bool
  adverseTerms : Bool
  seriousInjuryOrThreat : Bool
  deriving DecidableEq, Repr

/-- Art. 15(1) and (2): measures may be taken; for WTO members both conditions must be met. -/
def mayAct (t : Trigger) (wtoMember : Bool) : Bool :=
  t.seriousInjuryOrThreat &&
    (if wtoMember then t.greatlyIncreasedQuantities && t.adverseTerms
     else t.greatlyIncreasedQuantities || t.adverseTerms)

/-- Art. 15(2): the WTO test is stricter. -/
theorem wto_stricter (t : Trigger) (h : mayAct t true = true) : mayAct t false = true := by
  cases a : t.greatlyIncreasedQuantities <;> cases b : t.adverseTerms <;>
    simp_all [mayAct]

/-- Art. 15(3) second subparagraph: the quota is not lower than the average of the last 3
    representative years, unless a different level is necessary. -/
def quotaFloorOk (quota y1 y2 y3 : Nat) (lowerNecessary : Bool) : Bool :=
  lowerNecessary || decide (y1 + y2 + y3 ≤ 3 * quota)

/-- Art. 15(4) second subparagraph: allocation in proportion to past import shares (rounded
    down). -/
def allocate (quota : Nat) (past : List Nat) : List Nat :=
  past.map (fun s => quota * s / past.sum)

/-- Art. 15(4): no supplier's allocation exceeds the quota. -/
theorem allocation_le_quota (quota s total : Nat) (h : s ≤ total) : quota * s / total ≤ quota := by
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm total quota]
  exact Nat.mul_le_mul_left quota h

/-- Art. 15(5) second subparagraph: goods already on their way are released if their destination
    cannot be changed and, under surveillance, they carry the document. -/
def releaseEnRoute (destinationFixed underSurveillance hasDocument : Bool) : Bool :=
  destinationFixed && (!underSurveillance || hasDocument)

/-- Art. 15(6): last day for the decision on a Member State's request, 5 working days from
    receipt. -/
def requestDecisionDeadline (hol : List Date) (receipt : Nat) : Nat := addWorkingDays hol receipt 5

/-- Art. 18: a supplier country of the product. -/
structure Supplier where
  developingWTO : Bool
  imports : Nat
  deriving DecidableEq, Repr

/-- Art. 18: the country's share does not exceed 3 % of Union imports `total`. -/
def Supplier.atMost3 (s : Supplier) (total : Nat) : Bool := decide (100 * s.imports ≤ 3 * total)

/-- Art. 18: the country's share is less than 3 %. -/
def Supplier.below3 (s : Supplier) (total : Nat) : Bool := decide (100 * s.imports < 3 * total)

/-- Art. 18: imports from developing country WTO members with less than 3 % each. -/
def collectiveSmall (sup : List Supplier) (total : Nat) : Nat :=
  ((sup.filter (fun s => s.developingWTO && s.below3 total)).map Supplier.imports).sum

/-- Art. 18: no safeguard measure may be applied to products of `s`. -/
def exempt (sup : List Supplier) (total : Nat) (s : Supplier) : Bool :=
  s.developingWTO && s.atMost3 total && decide (100 * collectiveSmall sup total ≤ 9 * total)

/-- Art. 18: a country which is not a developing country WTO member is never exempt. -/
theorem exempt_developing (sup : List Supplier) (total : Nat) (s : Supplier)
    (h : exempt sup total s = true) : s.developingWTO = true := by
  simp only [exempt, Bool.and_eq_true] at h
  exact h.1.1

/-! ## Duration, extension and re-application (Arts. 19 to 21) -/

/-- Art. 19(1): last day of the 4-year period from the first day of application `start`. -/
def fourYearLast (start : Date) : Nat := Period.lastDay start (.years 4)

/-- Art. 19(5): last day of the 8-year period. -/
def eightYearLast (start : Date) : Nat := Period.lastDay start (.years 8)

/-- Art. 19(1): the 4-year limit never exceeds the 8-year limit. -/
theorem four_le_eight {s : Date} (hs : s.Valid) : fourYearLast s ≤ eightYearLast s :=
  addMonths_toDays_mono_n hs (by decide)

/-- Arts. 7, 15, 16 and 19: a safeguard measure over time. `start` is the first day of
    application, provisional if any; days are `Date.toDays` numbers. -/
structure Measure where
  start : Date
  /-- Art. 7(1): duration of the provisional measure (0 if none). -/
  provisionalDays : Nat
  /-- Art. 19(1): last day of the initial period (including the provisional measure). -/
  initialLast : Nat
  /-- Art. 19(2) and (5): last day after any extension. -/
  extendedLast : Option Nat
  /-- Art. 19(2): measure allocated under the third subparagraph of Art. 15(4). -/
  disproportionateAllocation : Bool
  /-- Art. 19(2)(a): still necessary to prevent or remedy serious injury. -/
  stillNecessary : Bool
  /-- Art. 19(2)(b): evidence that Union producers are adjusting. -/
  producersAdjusting : Bool
  deriving DecidableEq, Repr

/-- Art. 19(5): last day of application of the measure. -/
def Measure.lastDay (m : Measure) : Nat := m.extendedLast.getD m.initialLast

/-- Art. 19 and Art. 21: total duration in days. -/
def Measure.duration (m : Measure) : Nat := m.lastDay - m.start.toDays

/-- Art. 19(2): an extension may be granted. -/
def Measure.extensionAllowed (m : Measure) : Bool :=
  !m.disproportionateAllocation && m.stillNecessary && m.producersAdjusting

/-- Arts. 7(1) and 19(1), (2), (5): the duration rules. -/
def Measure.lawful (m : Measure) : Bool :=
  decide (m.provisionalDays ≤ 200) &&
    decide (m.start.toDays + m.provisionalDays ≤ m.initialLast) &&
    decide (m.initialLast ≤ fourYearLast m.start) &&
    match m.extendedLast with
    | none => true
    | some e => m.extensionAllowed && decide (m.initialLast < e) &&
        decide (e ≤ eightYearLast m.start)

/-- Art. 19(1): the initial period never exceeds 4 years. -/
theorem initial_le_four (m : Measure) (h : m.lawful = true) :
    m.initialLast ≤ fourYearLast m.start := by
  simp only [Measure.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 19(5): the total period of application never exceeds 8 years, extensions included. -/
theorem total_le_eight (m : Measure) (hs : m.start.Valid) (h : m.lawful = true) :
    m.lastDay ≤ eightYearLast m.start := by
  have h4 := four_le_eight hs
  unfold Measure.lawful at h
  unfold Measure.lastDay
  cases he : m.extendedLast with
  | none =>
    simp only [he, Bool.and_eq_true, decide_eq_true_eq, Option.getD] at h ⊢
    omega
  | some e =>
    simp only [he, Bool.and_eq_true, decide_eq_true_eq, Option.getD] at h ⊢
    exact h.2.2

/-- Art. 19(2): a measure allocated under Art. 15(4) third subparagraph is never extended. -/
theorem disproportionate_not_extended (m : Measure) (hd : m.disproportionateAllocation = true)
    (h : m.lawful = true) : m.extendedLast = none := by
  unfold Measure.lawful at h
  cases he : m.extendedLast with
  | none => rfl
  | some e =>
    simp [he, Measure.extensionAllowed, hd] at h

/-- Art. 19(4): the measure lasts more than 1 year and must be progressively liberalised. -/
def Measure.longerThanOneYear (m : Measure) : Bool :=
  decide (Period.lastDay m.start (.years 1) < m.lastDay)

/-- Helper for Art. 19(4): the list strictly increases. -/
def strictlyIncreasing : List Nat → Bool
  | a :: b :: t => decide (a < b) && strictlyIncreasing (b :: t)
  | _ => true

/-- Art. 19(3) and (4): openness levels (for example quota volumes) for the regular intervals of
    the initial period and of the extension. -/
structure Schedule where
  initial : List Nat
  extension : List Nat
  deriving DecidableEq, Repr

/-- Art. 19(3): the extended measure is not more restrictive than at the end of the initial
    period. -/
def Schedule.notMoreRestrictive (s : Schedule) : Bool :=
  match s.initial.getLast?, s.extension.head? with
  | some a, some b => decide (a ≤ b)
  | _, _ => true

/-- Art. 19(3) and (4): the schedule complies; liberalisation is required beyond 1 year. -/
def Schedule.ok (s : Schedule) (longerThanOneYear : Bool) : Bool :=
  s.notMoreRestrictive && (!longerThanOneYear || strictlyIncreasing (s.initial ++ s.extension))

/-- Art. 20(1): mid-point of the period of application, the latest day for the review of measures
    longer than 3 years. -/
def reviewLatest (m : Measure) : Option Nat :=
  if Period.lastDay m.start (.years 3) < m.lastDay then
    some (m.start.toDays + m.duration / 2)
  else none

/-- Art. 21(1): first day on which a further measure may apply to the product: after a period
    equal to the previous measure and after 2 years, both from its last day. -/
def earliestReapplication (m : Measure) : Nat :=
  max (m.lastDay + m.duration) (Period.lastDay (Date.ofDays m.lastDay) (.years 2)) + 1

/-- Art. 21(2): re-imposition of a measure of 180 days or less. `intros` are the first days of
    the earlier measures on the product, `newDays` the duration of the new measure. -/
def shortReimposition (intros : List Date) (newStart : Date) (newDays : Nat) : Bool :=
  decide (newDays ≤ 180) &&
    intros.all (fun i => decide (Period.lastDay i (.years 1) < newStart.toDays)) &&
    decide ((intros.filter (fun i => decide (i.toDays < newStart.toDays) &&
      decide (newStart.toDays ≤ Period.lastDay i (.years 5)))).length ≤ 2)

/-- Art. 21: a further measure on the product may apply from `newStart`. -/
def reapplicationAllowed (prev : Measure) (intros : List Date) (newStart : Date) (newDays : Nat) :
    Bool :=
  decide (earliestReapplication prev ≤ newStart.toDays) || shortReimposition intros newStart newDays

/-- Art. 21(1): the general gap: the new measure starts after a period equal to the previous one
    and after the 2 years. -/
theorem gap_respected (prev : Measure) (intros : List Date) (newStart : Date) (newDays : Nat)
    (h : reapplicationAllowed prev intros newStart newDays = true) (hlong : 180 < newDays) :
    prev.lastDay + prev.duration < newStart.toDays ∧
      Period.lastDay (Date.ofDays prev.lastDay) (.years 2) < newStart.toDays := by
  simp only [reapplicationAllowed, shortReimposition, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq] at h
  rcases h with h | h
  · unfold earliestReapplication at h
    omega
  · omega

/-- Art. 21(2)(a): a short measure is re-imposed only after the first anniversary of every
    earlier introduction. -/
theorem short_after_one_year (intros : List Date) (s : Date) (d : Nat)
    (h : shortReimposition intros s d = true) (i : Date) (hi : i ∈ intros) :
    Period.lastDay i (.years 1) < s.toDays := by
  simp only [shortReimposition, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  exact h.1.2 i hi

/-! ## Agricultural products (Art. 25) -/

/-- Art. 25: a product covered by the common organisation of agricultural markets. -/
structure AgriProduct where
  cmoCovered : Bool
  /-- Art. 25(2) first subparagraph: the CMO rules require a licence or import document. -/
  licenceRequired : Bool
  /-- Art. 25(2) second subparagraph: the CMO rules provide quantitative import restrictions. -/
  cmoQuantitativeRestrictions : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2): whether article `art` of the Regulation applies to the product. -/
def articleApplies (p : AgriProduct) (art : Nat) : Bool :=
  !(p.cmoCovered && p.licenceRequired && ((decide (10 ≤ art) && decide (art ≤ 14)) || art == 21)) &&
  !(p.cmoCovered && p.cmoQuantitativeRestrictions &&
    (art == 15 || art == 17 || (decide (20 ≤ art) && decide (art ≤ 24))))

/-- Art. 25(2): the safeguard investigation (Art. 5) always applies. -/
theorem art5_applies (p : AgriProduct) : articleApplies p 5 = true := by
  simp [articleApplies]

/-! ## Entry into force (Arts. 26 and 27) -/

/-- Art. 27: publication in OJ L 83 of 27 March 2015. -/
def published : Date := ⟨2015, 3, 27⟩

/-- Art. 27: entry into force on the twentieth day following publication. -/
theorem inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2015, 4, 16⟩ := by
  decide

/-- Art. 26: the repealed act, Regulation (EC) No 260/2009. -/
def repealed : String := "32009R0260"

end EuLaw.Trade.ImportRules
