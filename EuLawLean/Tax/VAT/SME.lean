import EuLawLean.Tax.VAT.Basic

/-!
# VAT Directive 2006/112/EC: special scheme for small enterprises (Arts. 280a to 292d)

Text as amended by Council Directive (EU) 2020/285 of 18 February 2020 (OJ L 62, 2.3.2020,
p. 13), applicable from 1 January 2025, checked against consolidated version
02006L0112-20250414 (sources in `EuLaw.Tax.VAT.Basic`); not amended by ViDA, except that ViDA
Art. 28a(5) lets Member States exclude providers under this scheme from the platform rule.

* Art. 280a: "Member State annual turnover" and "Union annual turnover" are the total annual value
  of supplies, exclusive of VAT, made within that Member State, or within the Union, during a
  calendar year.
* Art. 284(1): Member States may exempt supplies by taxable persons whose Member State annual
  turnover does not exceed a national threshold, which shall be no higher than EUR 85 000 (also
  for sectoral thresholds).
* Art. 284(2): the exemption must also be granted to taxable persons established in another
  Member State if (a) their Union annual turnover does not exceed EUR 100 000 and (b) the value of
  their supplies in the Member State granting it does not exceed that Member State's threshold.
* Art. 284(3) to (5): prior notification to the Member State of establishment and an
  identification number with the suffix "EX"; the exemption applies from the date the number is
  communicated, at most 35 working days after notification.
* Art. 288: the turnover reference (taxable supplies, zero-rated and certain exempt supplies,
  excluding disposals of capital assets).
* Art. 288a(1): no exemption for one calendar year (or two, at the Member State's option) after a
  year in which the national threshold was exceeded. If the threshold is exceeded during a year by
  (a) not more than 10 %, the exemption continues that year; (b) more than 10 %, it ceases "as of
  that time". Member States may instead set a 25 % ceiling or no ceiling, but never exempt a
  person whose turnover in that Member State exceeds EUR 100 000; or they may end the exemption
  as soon as the threshold is exceeded.
* Art. 288a(2): for a person not established in the Member State, no exemption after a year in
  which the Union annual turnover exceeded EUR 100 000, and it ceases as soon as that threshold is
  exceeded during the year (no tolerance).
* Art. 289: exempt persons may not deduct input VAT nor show VAT on invoices.

Austria (example): exemption threshold EUR 55 000 from 1 January 2025 (§ 6(1)(27) UStG 1994, as
amended by the Progressionsabgeltungsgesetz 2025), with the 10 % tolerance (up to EUR 60 500 in
the year of exceeding) and a one-year look-back; Unternehmensserviceportal,
<https://www.usp.gv.at/en/themen/steuern-finanzen/umsatzsteuer-ueberblick/weitere-informationen-zur-umsatzsteuer/weitere-steuertatbestaende-und-befreiungen/kleinunternehmen.html>,
and WKO, "Kleinunternehmerregelung (Umsatzsteuer)". Austria measures its threshold on gross
turnover; since exempt supplies carry no VAT, gross and net coincide for an exempt person, and the
model takes the turnover figure as given.

Assumptions:
* Turnovers are whole euros computed under Art. 288 and supplied as inputs; the current-year figure
  is the running total including the supply at hand, so "ceases as of that time" means the supply
  that makes the total exceed the limit is no longer exempt.
* Percentages are exact: "exceeded by not more than 10 %" is `10 * turnover ≤ 11 * threshold`,
  and 25 % is `4 * turnover ≤ 5 * threshold`.
* Sectoral thresholds, the notification procedure and its time limits (Arts. 284(3) to (5), 284a
  to 284e) and the simplifications of Arts. 292a to 292d are not modelled, except that the
  notification is an input of the cross-border exemption.
-/

namespace EuLaw.Tax.VAT.SME

/-- Art. 284(1): maximum national threshold, in euros. -/
def maxDomesticThreshold : Nat := 85000

/-- Art. 284(2)(a), 288a(1) third subparagraph: Union annual turnover limit, in euros. -/
def unionThreshold : Nat := 100000

/-- Art. 288a(1): what happens when the national threshold is exceeded during a year. -/
inductive Tolerance where
  /-- Fourth subparagraph: the exemption ends as soon as the threshold is exceeded. -/
  | none
  /-- Second subparagraph (default): continues if exceeded by not more than 10 %. -/
  | tenPercent
  /-- Third subparagraph: continues if exceeded by not more than 25 %. -/
  | twentyFivePercent
  /-- Third subparagraph: continues without ceiling (but at most EUR 100 000). -/
  | unlimited
  deriving DecidableEq, Repr

/-- A Member State's implementation of Art. 284(1) and 288a(1). -/
structure Rule where
  /-- National threshold, in euros. -/
  threshold : Nat
  /-- Art. 288a(1), second to fourth subparagraphs. -/
  tolerance : Tolerance := .tenPercent
  /-- Art. 288a(1), first subparagraph: number of years excluded after exceeding (1 or 2). -/
  lookbackYears : Nat := 1
  deriving Repr

/-- Arts. 284(1) and 288a(1): the national rule complies with the Directive. -/
def Rule.lawful (r : Rule) : Bool :=
  decide (r.threshold ≤ maxDomesticThreshold) && (r.lookbackYears == 1 || r.lookbackYears == 2)

/-- Art. 288a(1), second to fourth subparagraphs: a current-year turnover keeps the exemption. -/
def Rule.withinYear (r : Rule) (current : Nat) : Bool :=
  match r.tolerance with
  | .none => decide (current ≤ r.threshold)
  | .tenPercent => decide (10 * current ≤ 11 * r.threshold)
  | .twentyFivePercent => decide (4 * current ≤ 5 * r.threshold) && decide (current ≤ unionThreshold)
  | .unlimited => decide (current ≤ unionThreshold)

/-- Arts. 284(1) and 288a(1): exemption in the Member State applying rule `r`. `previous` lists the
    turnovers in that Member State of the preceding calendar years, most recent first; `current`
    is the current-year running total. -/
def domesticExempt (r : Rule) (previous : List Nat) (current : Nat) : Bool :=
  (previous.take r.lookbackYears).all (fun t => decide (t ≤ r.threshold)) && r.withinYear current

/-- Arts. 284(2) and 288a(2): exemption in a Member State where the taxable person is not
    established. `unionPrevious` and `unionCurrent` are its Union annual turnovers of the preceding
    and current year; `notified`: Art. 284(3) prior notification made and EX number received. -/
def crossBorderExempt (r : Rule) (previous : List Nat) (current unionPrevious unionCurrent : Nat)
    (notified : Bool) : Bool :=
  notified && decide (unionPrevious ≤ unionThreshold) && decide (unionCurrent ≤ unionThreshold)
    && domesticExempt r previous current

/-- Austria from 1 January 2025: EUR 55 000, 10 % tolerance, one-year look-back. -/
def austria : Rule := { threshold := 55000 }

/-! ## Theorems -/

/-- Art. 284(1): a national threshold above EUR 85 000 is unlawful. -/
theorem lawful_threshold {r : Rule} (h : r.lawful = true) : r.threshold ≤ 85000 := by
  simp only [Rule.lawful, Bool.and_eq_true, decide_eq_true_iff] at h
  exact h.1

/-- Art. 288a(1): under any lawful rule, nobody with a current turnover above EUR 100 000 in the
    Member State is exempt (with the default 10 % tolerance the ceiling is EUR 93 500). -/
theorem domesticExempt_le {r : Rule} {prev : List Nat} {cur : Nat} (hr : r.lawful = true)
    (h : domesticExempt r prev cur = true) : cur ≤ 100000 := by
  have ht := lawful_threshold hr
  simp only [domesticExempt, Bool.and_eq_true] at h
  have hw := h.2
  unfold Rule.withinYear at hw
  cases htol : r.tolerance <;> simp only [htol, Bool.and_eq_true] at hw
  · have := of_decide_eq_true hw; omega
  · have := of_decide_eq_true hw; omega
  · have := of_decide_eq_true hw.2; simp only [unionThreshold] at this; omega
  · have := of_decide_eq_true hw; simp only [unionThreshold] at this; omega

/-- Art. 288a(1), default rule: the ceiling is 110 % of the threshold. -/
theorem tenPercent_ceiling {r : Rule} (ht : r.tolerance = .tenPercent) (cur : Nat) :
    r.withinYear cur = decide (10 * cur ≤ 11 * r.threshold) := by
  simp [Rule.withinYear, ht]

/-- Art. 288a(1), first subparagraph: exceeding the threshold in the preceding year excludes the
    exemption in the current year, whatever the current turnover. -/
theorem previous_year_excludes {r : Rule} {t : Nat} {rest : List Nat} (cur : Nat)
    (hl : 1 ≤ r.lookbackYears) (ht : r.threshold < t) : domesticExempt r (t :: rest) cur = false := by
  obtain ⟨k, hk⟩ : ∃ k, r.lookbackYears = k + 1 := ⟨r.lookbackYears - 1, by omega⟩
  have : ¬ t ≤ r.threshold := by omega
  simp [domesticExempt, hk, this]

/-- Art. 284(2)(a) and 288a(2): the cross-border exemption requires a Union annual turnover of at
    most EUR 100 000 in the current year. -/
theorem crossBorder_union_le {r : Rule} {prev : List Nat} {cur up uc : Nat} {n : Bool}
    (h : crossBorderExempt r prev cur up uc n = true) : uc ≤ 100000 := by
  simp only [crossBorderExempt, Bool.and_eq_true, decide_eq_true_iff] at h
  exact h.1.2

/-- Art. 284(2): the cross-border exemption implies the domestic conditions of the host Member
    State. -/
theorem crossBorder_domestic {r : Rule} {prev : List Nat} {cur up uc : Nat} {n : Bool}
    (h : crossBorderExempt r prev cur up uc n = true) : domesticExempt r prev cur = true := by
  simp only [crossBorderExempt, Bool.and_eq_true] at h
  exact h.2

/-- Austria's rule is lawful. -/
theorem austria_lawful : austria.lawful = true := by decide

/-! ## Tests -/

#guard !({ threshold := 85001 } : Rule).lawful && ({ threshold := 85000, lookbackYears := 2 } : Rule).lawful
#guard domesticExempt austria [50000] 60500 && !domesticExempt austria [50000] 60501
#guard domesticExempt { threshold := 85000 } [80000] 93500 && !domesticExempt { threshold := 85000 } [80000] 93501
#guard !domesticExempt { threshold := 85000, tolerance := .unlimited } [80000] 100001
#guard !domesticExempt { threshold := 85000, tolerance := .none } [80000] 85001
-- Two-year look-back: exceeding two years ago still excludes.
#guard !domesticExempt { threshold := 50000, lookbackYears := 2 } [40000, 60000] 10000
#guard domesticExempt { threshold := 50000 } [40000, 60000] 10000
-- Cross-border: Union turnover over EUR 100 000 excludes, as does missing notification.
#guard crossBorderExempt austria [20000] 30000 90000 95000 true
#guard !crossBorderExempt austria [20000] 30000 90000 100001 true
#guard !crossBorderExempt austria [20000] 30000 90000 95000 false

end EuLaw.Tax.VAT.SME
