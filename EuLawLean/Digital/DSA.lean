import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2022/2065 (Digital Services Act): VLOPs, VLOSEs, exemptions, fees, fines

Source: OJ L 277, 27.10.2022, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065>, text retrieved from
CELLAR on 10 December 2026. Legal status at that date: never amended (the only consolidated
version is 02022R2065-20221027; corrigenda R(01) to R(11)). Supplementing acts: Delegated
Regulation (EU) 2023/1127 (supervisory fee methodology), Delegated Regulation (EU) 2024/436
(audits), Delegated Regulation (EU) 2025/2050 (data access for researchers), Implementing
Regulations (EU) 2023/1201 (procedure) and 2024/2835 (transparency report templates). No delegated
act under Art. 33(3) (methodology for counting recipients) has been adopted.

## Art. 33 threshold

* Art. 33(1): Section 5 applies to online platforms and search engines with "a number of average
  monthly active recipients of the service in the Union equal to or higher than 45 million" which
  are designated under Art. 33(4).
* Art. 33(2): the Commission "shall" adjust the number by delegated act where the Union's
  population increases or decreases "at least by 5 %" relative to its population in 2020 (or in
  the year of the latest adjustment), so that it corresponds to 10 % of the Union population,
  rounded to be expressed in millions. Status: not adjusted. The Commission's Art. 91 report
  COM(2025) 708 of 17 November 2025 found the Union population had increased by only 2.7 million,
  "far from that percentage", and confirmed the threshold.
* Art. 33(4): designation decision, on the basis of Art. 24(2) data or other information.
* Art. 33(5): designation terminated if, "during an uninterrupted period of one year", the
  number stays below the threshold.
* Art. 33(6): the obligations of Section 5 "shall apply, or cease to apply, ... from four months
  after the notification to the provider".

## Other provisions

* Art. 24(2): by 17 February 2023 and at least once every six months thereafter, publication of
  the average monthly active recipients in the Union, averaged over the past six months.
* Art. 15(2): the transparency report of Art. 15(1) does not apply to micro or small enterprises
  "which are not very large online platforms" (the text does not mention VLOSEs).
* Art. 19 (Section 3, Arts. 20 to 28) and Art. 29 (Section 4, Arts. 30 to 32): no application to
  micro or small enterprises (Recommendation 2003/361/EC), nor during the 12 months after losing
  that status, "except when they are very large online platforms"; Art. 19(2) and 29(2): the
  Sections apply to designated VLOPs "irrespective of whether they qualify as micro or small
  enterprises". Art. 24(3) is excepted from the Art. 19 exclusion.
* Art. 43(5)(c): the annual supervisory fee charged on a provider does not exceed 0.05 % of its
  worldwide annual net income in the preceding financial year; Art. 43(5)(b): proportionate to
  the average monthly active recipients of each designated service.
* Art. 74(1): fines up to 6 % of total worldwide annual turnover in the preceding financial year;
  Art. 74(2): up to 1 % of total annual income or worldwide turnover for incorrect, incomplete or
  misleading information, failure to reply, refusal of inspection, etc.
* Art. 76(1): periodic penalty payments up to 5 % of the average daily income or worldwide
  annual turnover in the preceding financial year per day.

## Arithmetic and rounding

Euros and recipients are natural numbers. `p` % of `x` is `x * p / 100` rounded down; the fee cap
is `income * 5 / 10000` (0.05 %) rounded down; averages are rounded down; the population-based
threshold is rounded to the nearest million (half up), reading "rounded up or down to allow the
number to be expressed in millions". The periodic penalty cap for `n` days is
`turnover * 5 * n / (100 * yearDays)` with one division.

## Assumptions

* The enterprise size class under Recommendation 2003/361/EC is an input (headcount, turnover and
  balance sheet tests, partner and linked enterprises are not re-derived).
* The 12-month grace after losing micro or small status is represented by the number of months
  since the loss; status is "previously qualified" when that number is below 12.
* The supervisory fee is modelled as the share of the estimated costs proportional to recipients,
  capped by Art. 43(5)(c); the redistribution of amounts above the cap and the exemption of
  loss-making providers in Delegated Regulation 2023/1127 are reduced to a cap of 0 when net
  income is 0 (losses are entered as 0).
* The date of notification of a designation decision is an input; the Commission's list gives
  the date of the decision.

Not modelled: the substance of the obligations, Digital Services Coordinators (Arts. 49 to 51),
penalties under national law (Art. 52), Art. 33(3) methodology.
-/

namespace EuLaw.Digital.DSA

open EuLaw.Time

/-! ## Threshold (Art. 33(1), 33(2)) -/

/-- Art. 33(1): 45 million average monthly active recipients (unadjusted at 10 December 2026). -/
def vlopThreshold : Nat := 45000000

/-- Art. 33(1): the threshold is reached ("equal to or higher than"). -/
def reachesThreshold (recipients : Nat) : Bool := recipients ≥ vlopThreshold

/-- Art. 33(2): the population has changed by at least 5 % relative to the reference population
    (2020 or the year of the latest adjustment), so an adjustment is due. -/
def adjustmentDue (reference current : Nat) : Bool :=
  current * 100 ≥ reference * 105 || current * 100 ≤ reference * 95

/-- Art. 33(2): the adjusted threshold, 10 % of the population rounded to whole millions
    (nearest, half up). -/
def adjustedThreshold (population : Nat) : Nat :=
  (population + 5000000) / 10000000 * 1000000

/-- Union population on 1 January 2020 (EU-27, Eurostat), the Art. 33(2) reference. -/
def population2020 : Nat := 447319916

/-- Union population in the Commission's Art. 91 report COM(2025) 708: an increase of
    2.7 million on 2020. -/
def populationReport2025 : Nat := population2020 + 2700000

/-! ## Average monthly active recipients (Art. 24(2)) and designation timing (Art. 33(4)-(6)) -/

/-- Art. 24(2): average over the past six months, rounded down (here: over the months given). -/
def sixMonthAverage (months : List Nat) : Nat := months.foldr (· + ·) 0 / months.length

/-- Art. 24(2): the `k`-th publication date at the latest: 17 February 2023, then every six
    months. -/
def publicationDeadline (k : Nat) : Date := (⟨2023, 2, 17⟩ : Date).addMonths (6 * k)

/-- Art. 33(6): date from which Section 5 obligations apply (or cease to apply), four months
    after notification of the decision. -/
def obligationsFrom (notification : Date) : Date := notification.addMonths 4

/-- Art. 33(5): termination is due if the last twelve monthly figures are all below the
    threshold (an uninterrupted period of one year). -/
def terminationDue (lastTwelveMonths : List Nat) : Bool :=
  lastTwelveMonths.length ≥ 12 && lastTwelveMonths.all (fun n => !reachesThreshold n)

/-! ## Services and obligations (Chapter III) -/

/-- Size class under Recommendation 2003/361/EC, in increasing order. -/
inductive Size where
  | micro | small | medium | large
  deriving DecidableEq, Repr

/-- Rank of a size class. -/
def Size.rank : Size → Nat
  | .micro => 0 | .small => 1 | .medium => 2 | .large => 3

/-- Micro or small enterprise. -/
def Size.microOrSmall (s : Size) : Bool := s.rank ≤ 1

/-- The facts about one intermediary service and its provider. -/
structure Service where
  /-- A hosting service (Art. 3(g)(iii)); online platforms are hosting services. -/
  hosting : Bool
  /-- An online platform (Art. 3(i)). -/
  onlinePlatform : Bool
  /-- An online platform allowing consumers to conclude distance contracts with traders. -/
  marketplace : Bool
  /-- An online search engine (Art. 3(j)). -/
  searchEngine : Bool
  /-- Designated under Art. 33(4) and the Art. 33(6) four months have elapsed. -/
  designated : Bool
  /-- Size of the provider. -/
  size : Size
  /-- Months since the provider lost micro or small status, if it did. -/
  monthsSinceLoss : Option Nat := none
  deriving DecidableEq, Repr

/-- A designated online platform is a VLOP. -/
def Service.isVLOP (s : Service) : Bool := s.designated && s.onlinePlatform

/-- A designated search engine is a VLOSE. -/
def Service.isVLOSE (s : Service) : Bool := s.designated && s.searchEngine

/-- Within the 12 months after losing micro or small status (Arts. 19(1), 29(1) second
    subparagraph). -/
def Service.inGrace (s : Service) : Bool :=
  match s.monthsSinceLoss with
  | some m => m < 12
  | none => false

/-- Arts. 19(1) and 29(1): the micro and small enterprise exclusion, before the derogation for
    VLOPs. -/
def Service.smallStatus (s : Service) : Bool := s.size.microOrSmall || s.inGrace

/-- Art. 19 (and Art. 29): the exclusion applies, unless the service is a VLOP (Art. 19(2),
    Art. 29(2); for the grace period, "except when they are very large online platforms"). -/
def Service.exempt (s : Service) : Bool := s.smallStatus && !s.isVLOP

/-- The groups of obligations of Chapter III. -/
inductive Obligation where
  /-- Section 1 (Arts. 11 to 14): all intermediary services. -/
  | section1
  /-- Art. 15(1): transparency report (excluded for micro and small enterprises which are not
      VLOPs, Art. 15(2)). -/
  | transparencyReport
  /-- Section 2 (Arts. 16 to 18): hosting services. -/
  | section2
  /-- Section 3 (Arts. 20 to 28, except Art. 24(3)): online platforms. -/
  | section3
  /-- Art. 24(3): information on recipients on request (excepted from Art. 19). -/
  | art24_3
  /-- Section 4 (Arts. 30 to 32): marketplaces. -/
  | section4
  /-- Section 5 (Arts. 34 to 43): VLOPs and VLOSEs. -/
  | section5
  deriving DecidableEq, Repr

/-- Whether a group of obligations applies to a service. -/
def applies (s : Service) : Obligation → Bool
  | .section1 => true
  | .transparencyReport => !(s.size.microOrSmall && !s.isVLOP)
  | .section2 => s.hosting || s.onlinePlatform
  | .section3 => s.onlinePlatform && !s.exempt
  | .art24_3 => s.onlinePlatform || s.searchEngine
  | .section4 => s.marketplace && s.onlinePlatform && !s.exempt
  | .section5 => s.isVLOP || s.isVLOSE

/-! ## Theorems on exemptions and monotonicity -/

/-- Arts. 19(2) and 29(2): the micro and small enterprise exclusion never applies to a VLOP. -/
theorem exempt_never_vlop (s : Service) (h : s.isVLOP = true) : s.exempt = false := by
  simp [Service.exempt, h]

/-- Art. 19(2): Section 3 applies to every VLOP, whatever its size. -/
theorem section3_applies_vlop (s : Service) (h : s.isVLOP = true) :
    applies s .section3 = true := by
  have hp : s.onlinePlatform = true := by
    unfold Service.isVLOP at h; simp only [Bool.and_eq_true] at h; exact h.2
  simp [applies, hp, exempt_never_vlop s h]

/-- Art. 29(2): Section 4 applies to every marketplace VLOP, whatever its size. -/
theorem section4_applies_vlop (s : Service) (h : s.isVLOP = true) (hm : s.marketplace = true) :
    applies s .section4 = true := by
  have hp : s.onlinePlatform = true := by
    unfold Service.isVLOP at h; simp only [Bool.and_eq_true] at h; exact h.2
  simp [applies, hp, hm, exempt_never_vlop s h]

/-- Art. 15(2): a VLOP always publishes the Art. 15 transparency report. -/
theorem transparency_vlop (s : Service) (h : s.isVLOP = true) :
    applies s .transparencyReport = true := by
  simp [applies, h]

/-- Designation only adds obligations: every obligation of a service applies to the same service
    once designated. -/
theorem obligations_mono_designation (s : Service) (o : Obligation)
    (h : applies s o = true) : applies { s with designated := true } o = true := by
  obtain ⟨b1, b2, b3, b4, b5, sz, ml⟩ := s
  cases o <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> cases ml <;>
    simp_all [applies, Service.exempt, Service.isVLOP, Service.isVLOSE, Service.smallStatus,
      Service.inGrace]

/-- A larger provider has at least the obligations of a smaller one (other facts equal). -/
theorem obligations_mono_size (s : Service) (z : Size) (hz : s.size.rank ≤ z.rank)
    (o : Obligation) (h : applies s o = true) : applies { s with size := z } o = true := by
  obtain ⟨b1, b2, b3, b4, b5, sz, ml⟩ := s
  cases o <;> cases sz <;> cases z <;> cases b2 <;> cases b5 <;> cases ml <;>
    simp_all [applies, Service.exempt, Service.isVLOP, Service.isVLOSE, Service.smallStatus,
      Service.inGrace, Size.microOrSmall, Size.rank]

/-- Section 5 applies exactly to VLOPs and VLOSEs. -/
theorem section5_iff (s : Service) :
    applies s .section5 = true ↔ s.isVLOP = true ∨ s.isVLOSE = true := by
  simp [applies]

/-! ## Supervisory fee (Art. 43) -/

/-- Art. 43(5)(c): cap of 0.05 % of worldwide annual net income in the preceding year. -/
def feeCap (netIncome : Nat) : Nat := netIncome * 5 / 10000

/-- Art. 43(5)(b),(c): fee for one service, the share of the estimated costs proportional to its
    recipients, capped by Art. 43(5)(c). -/
def supervisoryFee (costs recipients totalRecipients netIncome : Nat) : Nat :=
  min (costs * recipients / totalRecipients) (feeCap netIncome)

/-- Art. 43(5)(c): the fee never exceeds 0.05 % of net income. -/
theorem fee_le_cap (c r t i : Nat) : supervisoryFee c r t i ≤ feeCap i := Nat.min_le_right _ _

/-- A provider without net income pays no fee. -/
theorem fee_zero_income (c r t : Nat) : supervisoryFee c r t 0 = 0 := by
  simp [supervisoryFee, feeCap]

/-! ## Fines (Art. 74) and periodic penalties (Art. 76) -/

/-- The two fining tiers of Art. 74. -/
inductive FineTier where
  /-- Art. 74(1): infringement, interim measures, commitments: 6 %. -/
  | substantive
  /-- Art. 74(2): information and inspection: 1 %. -/
  | procedural
  deriving DecidableEq, Repr

/-- The percentage cap. -/
def FineTier.percent : FineTier → Nat
  | .substantive => 6
  | .procedural => 1

/-- Art. 74: maximum fine for a turnover of the preceding financial year. -/
def maxFine (turnover : Nat) (t : FineTier) : Nat := turnover * t.percent / 100

/-- Art. 76(1): maximum periodic penalty for `n` days. -/
def maxPeriodicPenalty (turnover yearDays n : Nat) : Nat := turnover * 5 * n / (100 * yearDays)

/-- Art. 74: a fine never exceeds 6 % of turnover. -/
theorem maxFine_le_six (t : Nat) (f : FineTier) : maxFine t f ≤ t * 6 / 100 := by
  unfold maxFine
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  cases f <;> decide

/-- Art. 74(2) is never higher than Art. 74(1). -/
theorem procedural_le_substantive (t : Nat) : maxFine t .procedural ≤ maxFine t .substantive := by
  unfold maxFine
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))

/-- Art. 76(1): over one financial year, periodic penalties reach at most 5 % of turnover. -/
theorem periodicPenalty_year (t y : Nat) (hy : 0 < y) : maxPeriodicPenalty t y y = t * 5 / 100 := by
  unfold maxPeriodicPenalty
  rw [Nat.mul_comm 100 y, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ hy]

/-! ## Designated VLOPs and VLOSEs (status 10 December 2026) -/

/-- VLOP or VLOSE. -/
inductive Kind where
  | vlop | vlose
  deriving DecidableEq, Repr

/-- One designated service. -/
structure Designated where
  service : String
  provider : String
  kind : Kind
  /-- Date of the designation decision. -/
  date : Date
  /-- Average monthly active recipients in the Union reported by the provider, in thousands, as
      on the Commission's page; `none` when the page gives no single figure ("above 45 million"
      for Booking.com and Pornhub; LinkedIn and Zalando report split figures). -/
  recipientsK : Option Nat
  deriving DecidableEq, Repr

/-- Art. 33(6): the list published in the Official Journal, C/2026/5181 of 6 October 2026
    (<http://data.europa.eu/eli/C/2026/5181/oj>), 28 services, unchanged on the Commission's
    page updated on 3 December 2026
    (<https://digital-strategy.ec.europa.eu/en/policies/list-designated-vlops-and-vloses>), which
    gives the reported recipients. Stripchat (designated 20 December 2023) was de-designated on
    27 May 2025 (Art. 33(5)) and is not listed. Earlier lists: OJ C 2023/C 249/02 (14 July 2023),
    C/2024/1320, C/2026/1654. -/
def designatedServices : List Designated :=
  [ ⟨"AliExpress", "AliExpress International (Netherlands) B.V.", .vlop, ⟨2023, 4, 25⟩, some 104300⟩,
    ⟨"Amazon Store", "Amazon EU S.a r.l.", .vlop, ⟨2023, 4, 25⟩, some 181300⟩,
    ⟨"App Store", "Apple Distribution International Limited", .vlop, ⟨2023, 4, 25⟩, some 123000⟩,
    ⟨"Bing", "Microsoft Ireland Operations Limited", .vlose, ⟨2023, 4, 25⟩, some 119000⟩,
    ⟨"Booking.com", "Booking.com B.V.", .vlop, ⟨2023, 4, 25⟩, none⟩,
    ⟨"ChatGPT", "OpenAI Ireland Limited", .vlose, ⟨2026, 8, 31⟩, some 159100⟩,
    ⟨"Facebook", "Meta Platforms Ireland Limited", .vlop, ⟨2023, 4, 25⟩, some 259000⟩,
    ⟨"Google Maps", "Google Ireland Ltd.", .vlop, ⟨2023, 4, 25⟩, some 275600⟩,
    ⟨"Google Play", "Google Ireland Ltd.", .vlop, ⟨2023, 4, 25⟩, some 284600⟩,
    ⟨"Google Search", "Google Ireland Ltd.", .vlose, ⟨2023, 4, 25⟩, some 364000⟩,
    ⟨"Google Shopping", "Google Ireland Ltd.", .vlop, ⟨2023, 4, 25⟩, some 70800⟩,
    ⟨"Instagram", "Meta Platforms Ireland Limited", .vlop, ⟨2023, 4, 25⟩, some 259000⟩,
    ⟨"LinkedIn", "LinkedIn Ireland Unlimited Company", .vlop, ⟨2023, 4, 25⟩, none⟩,
    ⟨"Pinterest", "Pinterest Europe Ltd.", .vlop, ⟨2023, 4, 25⟩, some 124000⟩,
    ⟨"Pornhub", "Aylo Freesites Ltd.", .vlop, ⟨2023, 12, 20⟩, none⟩,
    ⟨"Reddit", "Reddit Netherlands B.V.", .vlop, ⟨2026, 8, 31⟩, some 57200⟩,
    ⟨"Roblox", "Roblox (legal representative DP-Dock Netherlands B.V.)", .vlop, ⟨2026, 8, 31⟩, some 46600⟩,
    ⟨"Shein", "Infinite Styles Services Co, Ltd", .vlop, ⟨2024, 4, 26⟩, some 108000⟩,
    ⟨"Snapchat", "Snap (legal representative Snap B.V.)", .vlop, ⟨2023, 4, 25⟩, some 102000⟩,
    ⟨"Temu", "Whaleco Technology Limited", .vlop, ⟨2024, 5, 31⟩, some 75000⟩,
    ⟨"TikTok", "TikTok Technology Limited", .vlop, ⟨2023, 4, 25⟩, some 135900⟩,
    ⟨"WhatsApp", "WhatsApp Ireland Ltd.", .vlop, ⟨2026, 1, 26⟩, some 51700⟩,
    ⟨"Wikipedia", "Wikimedia (legal representative Verasafe Netherlands B.V.)", .vlop, ⟨2023, 4, 25⟩, some 151100⟩,
    ⟨"X", "X Internet Unlimited Company", .vlop, ⟨2023, 4, 25⟩, some 115100⟩,
    ⟨"XNXX", "NKL Associates s.r.o", .vlop, ⟨2024, 7, 10⟩, some 45000⟩,
    ⟨"XVideos", "WebGroup Czech Republic", .vlop, ⟨2023, 12, 20⟩, some 160000⟩,
    ⟨"YouTube", "Google Ireland Ltd.", .vlop, ⟨2023, 4, 25⟩, some 416600⟩,
    ⟨"Zalando", "Zalando SE", .vlop, ⟨2023, 4, 25⟩, none⟩ ]

/-- A DSA non-compliance decision with a fine (Art. 73, 74). -/
structure FineDecision where
  service : String
  fine : Nat
  date : Date
  deriving DecidableEq, Repr

/-- Fines under Art. 74 by 10 December 2026, from the Commission's page: X EUR 120 million
    (5 December 2025), Temu EUR 200 million (28 May 2026), AliExpress EUR 550 million
    (20 July 2026). -/
def fineDecisions : List FineDecision :=
  [ ⟨"X", 120000000, ⟨2025, 12, 5⟩⟩,
    ⟨"Temu", 200000000, ⟨2026, 5, 28⟩⟩,
    ⟨"AliExpress", 550000000, ⟨2026, 7, 20⟩⟩ ]

end EuLaw.Digital.DSA
