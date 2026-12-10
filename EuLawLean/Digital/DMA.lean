import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2022/1925 (Digital Markets Act): gatekeepers, fines, designations

Source: OJ L 265, 12.10.2022, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R1925>, text retrieved from
CELLAR on 10 December 2026. Legal status at that date: never amended (the only consolidated
version is 02022R1925-20221012; three corrigenda, 32022R1925R(01) to R(03)). No delegated act under
Art. 3(6) or 3(7) has been adopted, so the Annex methodology is the one of the original text.
The Art. 53 review report (COM(2026) 178, 28 April 2026) concludes that the DMA works and that
tools "which do not require legislative changes" should be used; it proposes no amendment.
Procedure: Implementing Regulation (EU) 2023/814.

## Gatekeeper criteria (Art. 3)

* Art. 3(1): an undertaking is designated if (a) it has a significant impact on the internal
  market, (b) it provides a core platform service (CPS) which is an important gateway for
  business users to reach end users, and (c) it enjoys an entrenched and durable position (or
  will foreseeably do so in the near future).
* Art. 3(2) presumptions:
  (a) annual Union turnover "equal to or above EUR 7,5 billion in each of the last three
      financial years", or average market capitalisation or equivalent fair market value "at least
      EUR 75 billion in the last financial year", and the same CPS in at least three Member States;
  (b) a CPS that in the last financial year has at least 45 million monthly active end users
      established or located in the Union and at least 10 000 yearly active business users
      established in the Union, calculated according to the Annex;
  (c) the thresholds in point (b) were met in each of the last three financial years.
* Art. 3(3): notification "without delay and in any event within 2 months after those thresholds
  are met"; the same for a further CPS of an existing gatekeeper meeting points (b) and (c).
* Art. 3(4): designation "at the latest within 45 working days after receiving the complete
  information".
* Art. 3(5): rebuttal with the notification; if not manifestly calling the presumptions into
  question, rejected within the same 45 working days; otherwise a market investigation under
  Art. 17(3) may be opened.
* Art. 3(8): qualitative designation (market investigation, Art. 17) of an undertaking that does
  not meet every threshold.
* Art. 3(10): compliance with Arts. 5, 6 and 7 within 6 months after a CPS is listed.
* Art. 4(1): reconsideration at any moment for a substantial change of facts or incorrect
  information; Art. 4(2): review at least every 3 years; new undertakings examined at least
  every year.

## Fines and periodic penalty payments (Arts. 30, 31)

* Art. 30(1): up to 10 % of total worldwide turnover in the preceding financial year for
  non-compliance with Arts. 5, 6, 7, specification decisions (Art. 8(2)), remedies (Art. 18(1)),
  interim measures (Art. 24) or binding commitments (Art. 25).
* Art. 30(2): up to 20 % where the gatekeeper has committed the same or a similar infringement of
  Art. 5, 6 or 7 in relation to the same CPS as found in a non-compliance decision adopted in the
  8 preceding years.
* Art. 30(3): up to 1 % for procedural infringements (information, notification under Art. 3(3),
  inspections, compliance function, etc.).
* Art. 31(1): periodic penalty payments not exceeding 5 % of the average daily worldwide turnover
  in the preceding financial year per day.
* Art. 32: 5 year limitation period (not modelled).

## Annex (measurement)

Monthly active end users are "the average number of monthly active end users throughout the
largest part of the financial year", which allows outlier months to be discounted (Annex, B.2);
annually recurring peaks are not outliers. Business users are counted once per year (Annex, C).

## Arithmetic and rounding

Amounts are natural numbers of euros, user numbers natural numbers. A percentage `p` of `x` is
`x * p / 100`, rounded down (in favour of the undertaking). The average daily turnover is the
turnover divided by the number of days of the financial year (a parameter, 365 by default), and the
periodic penalty cap for `n` days is computed with one division, `turnover * 5 * n / (100 * days)`,
rounded down. The monthly average of the Annex is rounded down.

## Assumptions

* Turnover, market capitalisation, user counts and the number of Member States are inputs, as
  established by the undertaking or the Commission; the Annex methodology is not re-derived.
* "Largest part of the financial year" is read as more than half of the months; which months are
  outliers is an input.
* Art. 30(2) "in the 8 preceding years" is read as: the earlier non-compliance decision was
  adopted less than 8 years (in whole years) before the new one.
* For the working-day deadline of Art. 3(4), working days follow Art. 2(2) of Regulation
  1182/71 (not Saturdays, Sundays, public holidays) and the Commission's holidays are a parameter;
  the day of receipt does not count (Art. 3(1) of 1182/71).

Not modelled: the qualitative assessment of Art. 3(1) and 3(8), Arts. 5 to 7 in substance,
Art. 14 (acquisitions), market investigations (Arts. 16 to 19), limitation (Arts. 32, 33).
-/

namespace EuLaw.Digital.DMA

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Core platform services (Art. 2(2)) -/

/-- Art. 2(2): the ten categories of core platform services. -/
inductive CPSCategory where
  /-- (a) online intermediation services (marketplaces, app stores, verticals). -/
  | onlineIntermediation
  /-- (b) online search engines. -/
  | searchEngine
  /-- (c) online social networking services. -/
  | socialNetworking
  /-- (d) video-sharing platform services. -/
  | videoSharing
  /-- (e) number-independent interpersonal communications services. -/
  | messaging
  /-- (f) operating systems. -/
  | operatingSystem
  /-- (g) web browsers. -/
  | webBrowser
  /-- (h) virtual assistants. -/
  | virtualAssistant
  /-- (i) cloud computing services. -/
  | cloudComputing
  /-- (j) online advertising services. -/
  | advertising
  deriving DecidableEq, Repr

/-! ## Thresholds (Art. 3(2)) -/

/-- Art. 3(2)(a): EUR 7.5 billion annual Union turnover. -/
def turnoverThreshold : Nat := 7500000000
/-- Art. 3(2)(a): EUR 75 billion average market capitalisation or fair market value. -/
def marketCapThreshold : Nat := 75000000000
/-- Art. 3(2)(a): at least three Member States. -/
def memberStatesThreshold : Nat := 3
/-- Art. 3(2)(b): 45 million monthly active end users in the Union. -/
def endUserThreshold : Nat := 45000000
/-- Art. 3(2)(b): 10 000 yearly active business users in the Union. -/
def businessUserThreshold : Nat := 10000

/-- User numbers of one CPS for one financial year (Annex). -/
structure UserYear where
  /-- Average monthly active end users in the Union (Annex, B). -/
  endUsers : Nat
  /-- Yearly active business users established in the Union (Annex, C). -/
  businessUsers : Nat
  deriving DecidableEq, Repr

/-- The facts relevant to Art. 3(2) for one undertaking and one CPS. Index 1 is the last
    financial year, 2 the one before, 3 the one before that. -/
structure Facts where
  /-- Annual Union turnover in each of the last three financial years, in euros. -/
  turnover1 : Nat
  turnover2 : Nat
  turnover3 : Nat
  /-- Average market capitalisation or equivalent fair market value in the last financial year. -/
  marketCap : Nat
  /-- Number of Member States in which the same CPS is provided. -/
  memberStates : Nat
  /-- User numbers of the CPS in each of the last three financial years. -/
  users1 : UserYear
  users2 : UserYear
  users3 : UserYear
  deriving DecidableEq, Repr

/-- Art. 3(2)(b) for one year: at least 45 million end users and 10 000 business users. -/
def UserYear.meets (u : UserYear) : Bool :=
  u.endUsers ≥ endUserThreshold && u.businessUsers ≥ businessUserThreshold

/-- Art. 3(2)(a): presumption of significant impact on the internal market. -/
def Facts.sizeTest (f : Facts) : Bool :=
  ((f.turnover1 ≥ turnoverThreshold && f.turnover2 ≥ turnoverThreshold &&
      f.turnover3 ≥ turnoverThreshold) || f.marketCap ≥ marketCapThreshold) &&
    f.memberStates ≥ memberStatesThreshold

/-- Art. 3(2)(b): presumption of an important gateway (last financial year). -/
def Facts.gatewayTest (f : Facts) : Bool := f.users1.meets

/-- Art. 3(2)(c): presumption of an entrenched and durable position (each of the last three
    financial years). -/
def Facts.durabilityTest (f : Facts) : Bool := f.users1.meets && f.users2.meets && f.users3.meets

/-- Art. 3(2) and 3(3): all thresholds met, so the undertaking must notify the Commission and is
    presumed to be a gatekeeper. -/
def Facts.presumed (f : Facts) : Bool := f.sizeTest && f.gatewayTest && f.durabilityTest

/-! ## Monotonicity of the presumption -/

/-- Pointwise order on user numbers. -/
def UserYear.le (a b : UserYear) : Prop := a.endUsers ≤ b.endUsers ∧ a.businessUsers ≤ b.businessUsers

/-- Pointwise order on all the metrics of Art. 3(2): `b` is at least as large as `a`. -/
def Facts.le (a b : Facts) : Prop :=
  a.turnover1 ≤ b.turnover1 ∧ a.turnover2 ≤ b.turnover2 ∧ a.turnover3 ≤ b.turnover3 ∧
  a.marketCap ≤ b.marketCap ∧ a.memberStates ≤ b.memberStates ∧
  a.users1.le b.users1 ∧ a.users2.le b.users2 ∧ a.users3.le b.users3

/-- A CPS with more users meets the user thresholds if a smaller one does. -/
theorem UserYear.meets_mono {a b : UserYear} (h : a.le b) (ha : a.meets = true) :
    b.meets = true := by
  unfold UserYear.meets endUserThreshold businessUserThreshold at *
  obtain ⟨h1, h2⟩ := h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 3(2)(a): the size test is monotone in turnover, capitalisation and Member States. -/
theorem sizeTest_mono {a b : Facts} (h : a.le b) (ha : a.sizeTest = true) :
    b.sizeTest = true := by
  obtain ⟨t1, t2, t3, mc, ms, _⟩ := h
  unfold Facts.sizeTest turnoverThreshold marketCapThreshold memberStatesThreshold at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 3(2): the presumption is monotone. An undertaking that is larger on every metric
    (turnover, capitalisation, Member States, end users, business users) than a presumed
    gatekeeper is itself presumed to be a gatekeeper. -/
theorem presumed_mono {a b : Facts} (h : a.le b) (ha : a.presumed = true) :
    b.presumed = true := by
  have hs := @sizeTest_mono a b h
  obtain ⟨_, _, _, _, _, u1, u2, u3⟩ := h
  have m1 := @UserYear.meets_mono _ _ u1
  have m2 := @UserYear.meets_mono _ _ u2
  have m3 := @UserYear.meets_mono _ _ u3
  revert ha hs m1 m2 m3
  unfold Facts.presumed Facts.gatewayTest Facts.durabilityTest
  cases a.sizeTest <;> cases b.sizeTest <;> cases a.users1.meets <;> cases b.users1.meets <;>
    cases a.users2.meets <;> cases b.users2.meets <;> cases a.users3.meets <;>
    cases b.users3.meets <;> simp

/-- Art. 3(2)(c) implies 3(2)(b): durability includes the gateway test for the last year. -/
theorem durability_implies_gateway (f : Facts) (h : f.durabilityTest = true) :
    f.gatewayTest = true := by
  unfold Facts.durabilityTest Facts.gatewayTest at *
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 3(2)(a): one year of Union turnover below EUR 7.5 billion defeats the turnover limb;
    only the market capitalisation limb is then available. -/
theorem sizeTest_needs_cap (f : Facts) (h : f.turnover2 < turnoverThreshold)
    (hs : f.sizeTest = true) : f.marketCap ≥ marketCapThreshold := by
  unfold Facts.sizeTest at hs
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨_, h2⟩, _⟩ | h3, _⟩ := hs
  · omega
  · exact h3

/-! ## Annex, B.2: monthly active end users over the largest part of the year -/

/-- One month of active end users; `outlier` marks a month discounted under Annex, B.2. -/
structure Month where
  users : Nat
  outlier : Bool := false
  deriving DecidableEq, Repr

/-- Annex, B.2: the outlier months may be discounted only if the remaining months are the
    largest part (read as more than half) of the financial year. -/
def validDiscount (ms : List Month) : Bool :=
  2 * (ms.filter (fun m => !m.outlier)).length > ms.length

/-- Annex, B.2: average monthly active end users over the non-outlier months, rounded down;
    without a valid discount, over all months. -/
def monthlyAverage (ms : List Month) : Nat :=
  let kept := if validDiscount ms then ms.filter (fun m => !m.outlier) else ms
  (kept.map Month.users).foldr (· + ·) 0 / kept.length

/-! ## Deadlines (Art. 3(3), 3(4), 3(10), 4(2)) -/

/-- The `n`-th working day after day number `d` (the day itself does not count). -/
def nthWorkingDayAfter (hol : List Date) (d : Nat) : Nat → Nat
  | 0 => d
  | n + 1 => nextWorkingDay hol (nthWorkingDayAfter hol d n + 1)

/-- Each further working day comes strictly later. -/
theorem nthWorkingDayAfter_lt (hol : List Date) (d n : Nat) :
    nthWorkingDayAfter hol d n < nthWorkingDayAfter hol d (n + 1) := by
  show _ < nextWorkingDay hol _
  have := le_nextWorkingDay hol (nthWorkingDayAfter hol d n + 1)
  omega

/-- The `n` working days end no earlier than `n` calendar days after `d`. -/
theorem le_nthWorkingDayAfter (hol : List Date) (d n : Nat) :
    d + n ≤ nthWorkingDayAfter hol d n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have := nthWorkingDayAfter_lt hol d k
    omega

/-- Art. 3(3): last day for the notification, 2 months after the thresholds are met
    (with Art. 3(4) of 1182/71 if it falls on a non-working day). -/
def notificationDeadline (hol : List Date) (thresholdsMet : Date) : Date :=
  periodEndDate hol thresholdsMet (.months 2)

/-- Art. 3(4): last day for the designation decision, 45 working days after receipt of the
    complete information. -/
def designationDeadline (hol : List Date) (completeInfo : Date) : Date :=
  Date.ofDays (nthWorkingDayAfter hol completeInfo.toDays 45)

/-- Art. 3(10): date by which the gatekeeper must comply with Arts. 5, 6 and 7, 6 months after
    the CPS is listed in the designation decision. -/
def complianceDate (listing : Date) : Date := listing.addMonths 6

/-- Art. 4(2): latest date of the next periodic review, 3 years after the designation or the
    last review. -/
def nextReviewDate (lastDecision : Date) : Date := lastDecision.addMonths 36

/-- Art. 3(4): the designation deadline is at least 45 calendar days after receipt (working
    days can only stretch it). -/
theorem designationDeadline_late (hol : List Date) (d : Date) :
    d.toDays + 45 ≤ nthWorkingDayAfter hol d.toDays 45 :=
  le_nthWorkingDayAfter hol d.toDays 45

/-! ## Fines (Art. 30) and periodic penalty payments (Art. 31) -/

/-- The infringement categories of Art. 30. -/
inductive Infringement where
  /-- Art. 30(1)(a): an obligation in Art. 5, 6 or 7. -/
  | obligation (article : Nat)
  /-- Art. 30(1)(b)-(e): specification decision, remedies, interim measures, commitments. -/
  | decisionBreach
  /-- Art. 30(3): procedural infringement (information, notification, inspection, etc.). -/
  | procedural
  deriving DecidableEq, Repr

/-- A previous non-compliance decision relevant to Art. 30(2). -/
structure PriorDecision where
  /-- The infringed article (5, 6 or 7). -/
  article : Nat
  /-- The CPS concerned. -/
  cps : String
  /-- Date of adoption of the earlier non-compliance decision. -/
  adopted : Date
  deriving DecidableEq, Repr

/-- Art. 30(2): the earlier decision concerned the same article (read as "same or similar") and
    the same CPS, and was adopted in the 8 preceding years. -/
def PriorDecision.isRepeat (p : PriorDecision) (article : Nat) (cps : String) (now : Date) :
    Bool :=
  p.article == article && p.cps == cps && decide (now < p.adopted.addMonths 96)

/-- The maximum percentage of worldwide turnover under Art. 30. -/
def maxPercent (i : Infringement) (cps : String) (now : Date) (prior : List PriorDecision) :
    Nat :=
  match i with
  | .obligation a =>
      if (a == 5 || a == 6 || a == 7) && prior.any (fun p => p.isRepeat a cps now) then 20
      else 10
  | .decisionBreach => 10
  | .procedural => 1

/-- Art. 30: maximum fine in euros, given total worldwide turnover of the preceding year. -/
def maxFine (turnover : Nat) (i : Infringement) (cps : String) (now : Date)
    (prior : List PriorDecision) : Nat :=
  turnover * maxPercent i cps now prior / 100

/-- Art. 31(1): maximum total periodic penalty for `n` days, 5 % of the average daily worldwide
    turnover per day; `yearDays` is the length of the financial year. -/
def maxPeriodicPenalty (turnover yearDays n : Nat) : Nat :=
  turnover * 5 * n / (100 * yearDays)

/-- Art. 30: a fine never exceeds 20 % of worldwide turnover. -/
theorem maxFine_le_twenty (t : Nat) (i : Infringement) (c : String) (d : Date)
    (p : List PriorDecision) : maxFine t i c d p ≤ t * 20 / 100 := by
  unfold maxFine maxPercent
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  split
  · split <;> omega
  · omega
  · omega

/-- Art. 30(1): without a prior decision, a substantive fine is capped at 10 %. -/
theorem maxFine_first (t : Nat) (i : Infringement) (c : String) (d : Date) :
    maxFine t i c d [] ≤ t * 10 / 100 := by
  unfold maxFine maxPercent
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  split
  · simp
  · omega
  · omega

/-- Art. 30(3): procedural fines never exceed 1 %. -/
theorem maxFine_procedural (t : Nat) (c : String) (d : Date) (p : List PriorDecision) :
    maxFine t .procedural c d p = t * 1 / 100 := rfl

/-- Art. 30(2): a repeat infringement doubles the cap (compared with Art. 30(1)). -/
theorem repeat_doubles (t a : Nat) (c : String) (d : Date) (p : PriorDecision)
    (ha : a = 5 ∨ a = 6 ∨ a = 7) (hr : p.isRepeat a c d = true) :
    maxFine t (.obligation a) c d [p] = t * 20 / 100 := by
  unfold maxFine maxPercent
  have : (a == 5 || a == 6 || a == 7) = true := by
    rcases ha with h | h | h <;> subst h <;> rfl
  simp [this, hr]

/-- Art. 31(1): periodic penalty payments grow with the number of days. -/
theorem periodicPenalty_mono (t y : Nat) {m n : Nat} (h : m ≤ n) :
    maxPeriodicPenalty t y m ≤ maxPeriodicPenalty t y n := by
  unfold maxPeriodicPenalty
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 31(1): over one financial year, periodic penalties are capped at 5 % of turnover. -/
theorem periodicPenalty_year (t y : Nat) (hy : 0 < y) :
    maxPeriodicPenalty t y y = t * 5 / 100 := by
  unfold maxPeriodicPenalty
  rw [Nat.mul_comm 100 y, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ hy]

/-! ## Designated gatekeepers and core platform services (status 10 December 2026) -/

/-- The seven designated gatekeepers. -/
inductive Gatekeeper where
  | alphabet | amazon | apple | booking | bytedance | metaPlatforms | microsoft
  deriving DecidableEq, Repr

/-- One CPS listed in a designation decision (Art. 3(9)). -/
structure Designation where
  gatekeeper : Gatekeeper
  service : String
  category : CPSCategory
  /-- DMA case number. -/
  case : String
  /-- Document number of the Commission decision (summary in the OJ C series). -/
  decision : String
  /-- Date of the designation decision. -/
  date : Date
  deriving DecidableEq, Repr

/-- Designation decisions: 5 September 2023 (Alphabet C(2023) 6101, Amazon C(2023) 6104,
    Apple C(2023) 6100, ByteDance C(2023) 6102, Meta C(2023) 6105, Microsoft C(2023) 6106),
    Apple iPadOS 29 April 2024 (C(2024) 2500, Art. 17 market investigation), Booking
    13 May 2024 (C(2024) 3176). -/
def d (g : Gatekeeper) (s : String) (c : CPSCategory) (cs dec : String) (dt : Date) :
    Designation := ⟨g, s, c, cs, dec, dt⟩

/-- Art. 4(3): the list of gatekeepers and CPSs, as on the Commission's Gatekeepers Portal on
    10 December 2026 (<https://digital-markets-act.ec.europa.eu/gatekeepers_en>), 23 CPSs.
    Changes since 2023: Meta Marketplace (DMA.100044) removed by Art. 4(1) decision of
    23 April 2025 (C(2025) 2547; fewer than 10 000 business users in 2024). Not designated:
    Gmail, Outlook.com, Samsung Internet (2023 rebuttals accepted), Bing, Edge, Microsoft
    Advertising (C(2023) 6078, Art. 17(3), 12 February 2024), iMessage (C(2024) 785), ByteDance
    advertising (C(2024) 3153), X (C(2024) 6950), Apple Ads and Apple Maps (C(2026) 632,
    5 February 2026). Pending: market investigations (Art. 3(8), Art. 17) into Amazon Web
    Services and Microsoft Azure opened 18 November 2025, preliminary view of 25 June 2026 that
    both should be designated; no final decision at 10 December 2026. -/
def designations : List Designation :=
  [ d .alphabet "Google Play" .onlineIntermediation "DMA.100002" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "Google Maps" .onlineIntermediation "DMA.100011" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "Google Shopping" .onlineIntermediation "DMA.100011" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "Google Search" .searchEngine "DMA.100004" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "YouTube" .videoSharing "DMA.100005" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "Google Android" .operatingSystem "DMA.100009" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "Google Chrome" .webBrowser "DMA.100008" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .alphabet "Alphabet online advertising" .advertising "DMA.100010" "C(2023) 6101 final" ⟨2023, 9, 5⟩,
    d .amazon "Amazon Marketplace" .onlineIntermediation "DMA.100018" "C(2023) 6104" ⟨2023, 9, 5⟩,
    d .amazon "Amazon Advertising" .advertising "DMA.100016" "C(2023) 6104" ⟨2023, 9, 5⟩,
    d .apple "App Store" .onlineIntermediation "DMA.100013" "C(2023) 6100 final" ⟨2023, 9, 5⟩,
    d .apple "iOS" .operatingSystem "DMA.100025" "C(2023) 6100 final" ⟨2023, 9, 5⟩,
    d .apple "Safari" .webBrowser "DMA.100027" "C(2023) 6100 final" ⟨2023, 9, 5⟩,
    d .apple "iPadOS" .operatingSystem "DMA.100047" "C(2024) 2500 final" ⟨2024, 4, 29⟩,
    d .booking "Booking.com" .onlineIntermediation "DMA.100019" "C(2024) 3176 final" ⟨2024, 5, 13⟩,
    d .bytedance "TikTok" .socialNetworking "DMA.100040" "C(2023) 6102 final" ⟨2023, 9, 5⟩,
    d .metaPlatforms "Facebook" .socialNetworking "DMA.100020" "C(2023) 6105 final" ⟨2023, 9, 5⟩,
    d .metaPlatforms "Instagram" .socialNetworking "DMA.100020" "C(2023) 6105 final" ⟨2023, 9, 5⟩,
    d .metaPlatforms "WhatsApp" .messaging "DMA.100024" "C(2023) 6105 final" ⟨2023, 9, 5⟩,
    d .metaPlatforms "Messenger" .messaging "DMA.100024" "C(2023) 6105 final" ⟨2023, 9, 5⟩,
    d .metaPlatforms "Meta Ads" .advertising "DMA.100035" "C(2023) 6105 final" ⟨2023, 9, 5⟩,
    d .microsoft "LinkedIn" .socialNetworking "DMA.100017" "C(2023)6106 final" ⟨2023, 9, 5⟩,
    d .microsoft "Windows PC OS" .operatingSystem "DMA.100026" "C(2023)6106 final" ⟨2023, 9, 5⟩ ]

/-- The CPSs of one gatekeeper. -/
def servicesOf (g : Gatekeeper) : List Designation := designations.filter (·.gatekeeper == g)

/-- A non-compliance decision with a fine (Art. 29, 30). -/
structure NonComplianceDecision where
  gatekeeper : Gatekeeper
  case : String
  /-- The infringed article, e.g. "5(4)". -/
  provision : String
  fine : Nat
  date : Date
  deriving DecidableEq, Repr

/-- Non-compliance decisions with fines adopted by 10 December 2026: Apple (anti-steering,
    App Store, DMA.100109, C(2025) 2090, EUR 500 million) and Meta (pay or consent,
    DMA.100055, C(2025) 2091, EUR 200 million), both 23 April 2025 (amounts from the
    Commission press release IP/25/1085); Alphabet Google Play (DMA.100075, C(2026) 5346,
    EUR 430 million) and Google Search self-preferencing (DMA.100193, C(2026) 5358,
    EUR 460 million), both 23 July 2026 (amounts from the OJ summaries). -/
def nonComplianceDecisions : List NonComplianceDecision :=
  [ ⟨.apple, "DMA.100109", "5(4)", 500000000, ⟨2025, 4, 23⟩⟩,
    ⟨.metaPlatforms, "DMA.100055", "5(2)", 200000000, ⟨2025, 4, 23⟩⟩,
    ⟨.alphabet, "DMA.100075", "5(4)", 430000000, ⟨2026, 7, 23⟩⟩,
    ⟨.alphabet, "DMA.100193", "6(5)", 460000000, ⟨2026, 7, 23⟩⟩ ]

end EuLaw.Digital.DMA
