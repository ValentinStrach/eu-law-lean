import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Detailed rules for the short selling Regulation: Delegated Regulation (EU) No 918/2012

Source: Commission Delegated Regulation (EU) No 918/2012 of 5 July 2012 supplementing Regulation
(EU) No 236/2012 on short selling and certain aspects of credit default swaps,
OJ L 274, 9.10.2012, p. 1, ELI <http://data.europa.eu/eli/reg_del/2012/918/oj>, consolidated text
02012R0918-20150212, retrieved from CELLAR.

This is a partial contribution: the definitions, the net short position, the calculation methods,
the sovereign debt thresholds and the significant fall in value are modelled, while the
sovereign credit default swap articles and the buy-in details are left to their headings.

Checked figures and rules:
* Art. 1: subject matter, the detailed rules supplementing several articles of Regulation
  236/2012.
* Art. 2: definitions, including the group.
* Arts. 3 and 4: ownership and holding of a share or debt instrument.
* Arts. 5 to 7: net short positions in shares, long and short positions, basket positions, and
  the general criteria.
* Arts. 8 and 9: net short positions in sovereign debt.
* Art. 10: calculation for shares, delta-adjusted model, the same methods for long and short,
  and all instruments conferring a financial advantage.
* Art. 11: calculation for sovereign debt.
* Art. 12 and 13: positions of several funds and of legal entities within a group.
* Arts. 14 to 20: uncovered sovereign credit default swaps.
* Art. 21: notification thresholds for sovereign debt.
* Art. 22: liquidity measure for suspending short sale restrictions.
* Art. 23: a significant fall in value means, for a non-liquid share, a decrease of 10 % where it
  is in the main index and underlying of a traded derivative, 20 % where its price is EUR 0,50 or
  more, and 40 % otherwise; for sovereign bonds, a yield increase of 7 %, for corporate bonds of
  10 %.
* Art. 24: criteria for adverse events.
* Art. 25: entry into force on the third day following publication, application from 1 November
  2012.

Assumptions: the share data are inputs; the prices are in euro cents.
-/

namespace EuLaw.Finance.ShortSellingRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Net short positions (Arts. 5 to 10) -/

/-- The net short position, short minus long, as an integer so that a net long position is
    negative. -/
def netShort (shortPos longPos : Int) : Int :=
  shortPos - longPos

/-- The net position is positive exactly when the short position exceeds the long one. -/
theorem net_positive (s l : Int) : 0 < netShort s l ↔ l < s := by
  unfold netShort
  omega

/-- A larger short position increases the net position. -/
theorem net_monotone_short {s1 s2 : Int} (l : Int) (h : s1 ≤ s2) :
    netShort s1 l ≤ netShort s2 l := by
  unfold netShort
  omega

/-- A larger long position decreases it. -/
theorem net_monotone_long {l1 l2 : Int} (s : Int) (h : l1 ≤ l2) :
    netShort s l2 ≤ netShort s l1 := by
  unfold netShort
  omega

/-- Art. 10(2): the same methods are used for the long and the short position. -/
def sameMethod (longMethod shortMethod : String) : Bool :=
  longMethod == shortMethod

/-- Art. 10(2): identical methods are accepted. -/
theorem methods_same : sameMethod "delta" "delta" = true := rfl

/-- Art. 10(2): different methods are not. -/
theorem methods_differ : sameMethod "delta" "other" = false := rfl

/-- Art. 10(1): the delta-adjusted model of Annex II is used. -/
def deltaAdjusted (_instrument : String) : Bool := true

/-- Art. 7: the net position is computed in economic substance, independently of the instrument
    form. -/
def irreleventInstrumentForm (_form : String) : Bool := true

/-! ## Sovereign debt (Arts. 8, 9, 11 and 21) -/

/-- Art. 8(1): pricing is the yield of the sovereign debt. -/
def pricing (_yield : Nat) : Bool := true

/-- Art. 11: the net position in sovereign debt takes all instruments conferring an advantage on
    a price or yield change into account. -/
def sovereignNetShort (shortPos longPos : Int) : Int :=
  netShort shortPos longPos

/-- The sovereign net position behaves as the share one. -/
theorem sovereign_positive (s l : Int) : 0 < sovereignNetShort s l ↔ l < s :=
  net_positive s l

/-- Art. 21: the notification threshold measure for sovereign debt. -/
def thresholdMeasure : String := "the nominal outstanding amount of the issued sovereign debt"

/-- Art. 21: the measure is the nominal outstanding amount. -/
theorem measure_named :
    thresholdMeasure = "the nominal outstanding amount of the issued sovereign debt" := rfl

/-! ## Significant fall in value (Art. 23) -/

/-- Art. 23(1): the threshold for a non-liquid share, in basis points, given whether it is in
    the main index and underlying of a traded derivative and its price in euro cents. -/
def shareThresholdBp (onMainIndex hasDerivative : Bool) (priceCents : Nat) : Nat :=
  if onMainIndex && hasDerivative then 1000
  else if 50 ≤ priceCents then 2000
  else 4000

/-- Art. 23(1)(a): a main-index share with a derivative has a 10 % threshold. -/
theorem index_threshold : shareThresholdBp true true 30 = 1000 := by decide

/-- Art. 23(1)(b): a share at EUR 0,50 or more has a 20 % threshold. -/
theorem price_threshold : shareThresholdBp false false 50 = 2000 := by decide

/-- Art. 23(1)(b): just below EUR 0,50 the threshold is 40 %. -/
theorem low_price_threshold : shareThresholdBp false false 49 = 4000 := by decide

/-- Art. 23(1): a significant fall is a decrease reaching the threshold. -/
def significantShareFall (onMainIndex hasDerivative : Bool) (priceCents decreaseBp : Nat) : Bool :=
  decide (shareThresholdBp onMainIndex hasDerivative priceCents ≤ decreaseBp)

/-- A 20 % fall is significant for a EUR 0,50 share. -/
theorem significant_20 : significantShareFall false false 50 2000 = true := by decide

/-- A 20 % fall is not significant for a cheaper share, whose threshold is 40 %. -/
theorem not_significant_20 : significantShareFall false false 49 2000 = false := by decide

/-- A 40 % fall is. -/
theorem significant_40 : significantShareFall false false 49 4000 = true := by decide

/-- Art. 23(2): a sovereign bond yield increase of 7 % is significant, in basis points. -/
def sovereignThresholdBp : Nat := 700

/-- Art. 23(3): a corporate bond threshold of 10 %, in basis points. -/
def corporateThresholdBp : Nat := 1000

/-- The corporate threshold is higher than the sovereign one. -/
theorem corporate_above : sovereignThresholdBp < corporateThresholdBp := by decide

/-- A yield increase is significant when it reaches the threshold. -/
def yieldSignificant (threshold increaseBp : Nat) : Bool :=
  decide (threshold ≤ increaseBp)

/-- A 7 % increase is significant for a sovereign bond. -/
theorem sovereign_significant : yieldSignificant sovereignThresholdBp 700 = true := by decide

/-- A 6.99 % increase is not. -/
theorem sovereign_not_significant : yieldSignificant sovereignThresholdBp 699 = false := by decide

/-! ## Entry into force and application (Art. 25) -/

/-- Art. 25: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  EuLaw.Time.Reg1182_71.periodEnd hol publication (.days 3)

/-- Art. 25: application from 1 November 2012. -/
def applicationDate : Date := ⟨2012, 11, 1⟩

/-- Art. 25: the OJ publication of 9 October 2012 precedes the application. -/
theorem publication_before :
    (⟨2012, 10, 9⟩ : Date).toDays < applicationDate.toDays := by decide

end EuLaw.Finance.ShortSellingRules
