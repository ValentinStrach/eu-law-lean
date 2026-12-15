import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Ex-ante contributions to resolution financing arrangements: Delegated Regulation (EU)
2015/63

Source: Commission Delegated Regulation (EU) 2015/63 of 21 October 2014 supplementing Directive
2014/59/EU as regards ex ante contributions to resolution financing arrangements,
OJ L 11, 17.1.2015, p. 44, ELI <http://data.europa.eu/eli/reg_del/2015/63/oj>, consolidated text
02015R0063-20260606, retrieved from CELLAR.

This is a partial contribution: the risk pillars and their weights, the multiplier bounds, the
lump sums for small institutions, the reporting date and the final provision are modelled, while
the indicator calculations of Annex I and the derivative exposure methods are left out.

Checked figures and rules:
* Art. 1: subject matter. Art. 2: scope, the institutions referred to in Art. 103(1) of Directive 2014/59/EU, a group including its central body and permanently affiliated institutions.
* Art. 3: definitions.
* Art. 4: determination of the annual contributions, in proportion to the liabilities.
* Art. 5 and 5a to 5d: the risk adjustment base, net of covered deposits and own funds, and the
  derivative exposure methods.
* Art. 6(1): four risk pillars, risk exposure, stability and variety of funding sources,
  importance to the financial system, and additional risk indicators.
* Art. 7(1): weights of 50 %, 20 %, 10 % and 20 %.
* Art. 7(4): weights of 45 %, 45 % and 10 % for the additional risk indicators.
* Art. 9(3): the risk multiplier ranges between 0,8 and 1,5.
* Art. 10(1) to (6): six lump-sum bands of EUR 1 000, 2 000, 7 000, 15 000, 26 000 and
  50 000 for institutions with total assets below EUR 1 000 000 000 and net liabilities up to
  EUR 300 000 000. Art. 10(7): on sufficient evidence, the resolution authority applies the
  lower of the lump sum and the contribution calculated in accordance with Art. 5.
* Art. 16: the deposit guarantee schemes report by 31 January each year.
* Art. 21: entry into force on the twentieth day following publication.

Assumed figures: the weights and percentages are in basis points, the multiplier in tenths.

Not covered: Arts. 5 to 5e, 8, 10(8) to (10), 11 to 20.
-/

namespace EuLaw.Banking.ExAnteContributions

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): the Regulation applies to the institutions referred to in Art. 103(1) of Directive
    2014/59/EU. -/
def appliesTo (_institution : String) : Bool := true

/-- Art. 2(2): a group includes its central body and the institutions permanently affiliated to
    it, so their number is the affiliated ones plus one. -/
def groupMembers (affiliated : List String) : Nat :=
  affiliated.length + 1

/-- Art. 2(2): a group with two affiliated institutions has three members. -/
theorem group_with_central : groupMembers ["A", "B"] = 3 := rfl

/-! ## Risk pillars and weights (Arts. 6 and 7) -/

/-- Art. 6(1): the four risk pillars. -/
inductive Pillar where
  /-- Risk exposure. -/
  | riskExposure
  /-- Stability and variety of sources of funding. -/
  | fundingStability
  /-- Importance to the stability of the financial system. -/
  | importance
  /-- Additional risk indicators. -/
  | additional
  deriving DecidableEq, Repr

/-- Art. 6(1): the four pillars. -/
def pillars : List Pillar := [.riskExposure, .fundingStability, .importance, .additional]

/-- Art. 6(1): four pillars are assessed. -/
theorem pillar_count : pillars.length = 4 := rfl

/-- Art. 7(1): the weight of each pillar, in basis points. -/
def pillarWeight : Pillar → Nat
  | .riskExposure => 5000
  | .fundingStability => 2000
  | .importance => 1000
  | .additional => 2000

/-- Art. 7(1): the weights add up to 100 %. -/
theorem weights_sum_to_100 :
    pillarWeight .riskExposure + pillarWeight .fundingStability + pillarWeight .importance +
        pillarWeight .additional = 10000 := by
  decide

/-- Art. 7(1): risk exposure has the largest weight. -/
theorem risk_exposure_largest :
    pillarWeight .importance < pillarWeight .fundingStability ∧
      pillarWeight .fundingStability < pillarWeight .riskExposure := by
  decide

/-- Art. 7(4): the weights of the additional indicators, in basis points. -/
def additionalWeight : String → Nat
  | "trading" => 4500
  | "institutionalProtectionScheme" => 4500
  | "previousSupport" => 1000
  | _ => 0

/-- Art. 7(4): these weights also add up to 100 %. -/
theorem additional_sum :
    additionalWeight "trading" + additionalWeight "institutionalProtectionScheme" +
        additionalWeight "previousSupport" = 10000 := by
  decide

/-- Art. 7(4): previous support weighs less than the other two. -/
theorem previous_support_lower :
    additionalWeight "previousSupport" < additionalWeight "trading" := by
  decide

/-! ## The multiplier (Art. 9) -/

/-- Art. 9(3): the bounds of the risk multiplier, in tenths: 0,8 to 1,5. -/
def multiplierMin : Nat := 8

/-- The upper bound. -/
def multiplierMax : Nat := 15

/-- Art. 9(3): whether a multiplier is admissible. -/
def validMultiplier (tenths : Nat) : Bool :=
  decide (multiplierMin ≤ tenths && tenths ≤ multiplierMax)

/-- Art. 9(3): 1,0 is admissible. -/
theorem one_valid : validMultiplier 10 = true := by decide

/-- Art. 9(3): 0,8 is admissible. -/
theorem min_valid : validMultiplier 8 = true := by decide

/-- Art. 9(3): 1,5 is admissible. -/
theorem max_valid : validMultiplier 15 = true := by decide

/-- Art. 9(3): 0,7 is not. -/
theorem below_min : validMultiplier 7 = false := by decide

/-- Art. 9(3): 1,6 is not. -/
theorem above_max : validMultiplier 16 = false := by decide

/-- Art. 9(2): the annual contribution is the basic one times the multiplier, in tenths. -/
def annualContribution (basic : Nat) (multiplierTenths : Nat) : Nat :=
  basic * multiplierTenths / 10

/-- Art. 9(2): a multiplier of 1,0 leaves the basic contribution unchanged. -/
theorem multiplier_one (b : Nat) : annualContribution b 10 = b := by
  unfold annualContribution
  omega

/-! ## Lump sums for small institutions (Art. 10) -/

/-- Art. 10: the total-assets limit, EUR 1 000 000 000. -/
def assetsLimit : Nat := 1000000000

/-- Art. 10: an institution qualifies as small if its total assets are below the limit. -/
def smallInstitution (assets : Nat) : Bool := decide (assets < assetsLimit)

/-- Art. 10: EUR 999 999 999 in assets qualifies. -/
theorem small_just_below : smallInstitution 999999999 = true := by decide

/-- Art. 10: EUR 1 000 000 000 does not, the text saying "less than". -/
theorem not_small_at_limit : smallInstitution 1000000000 = false := by decide

/-- Art. 10(1): the first band, net liabilities of at most EUR 50 000 000. -/
def firstBand (net : Nat) : Bool := decide (net ≤ 50000000)

/-- Art. 10(1): the lump sum of the first band, EUR 1 000. -/
def firstBandLumpSum : Nat := 1000

/-- Art. 10(2): the lump sum of the second band, EUR 2 000. -/
def secondBandLumpSum : Nat := 2000

/-- Art. 10(3): the lump sum of the third band, EUR 7 000. -/
def thirdBandLumpSum : Nat := 7000

/-- Art. 10(4): the lump sum of the fourth band, EUR 15 000. -/
def fourthBandLumpSum : Nat := 15000

/-- Art. 10(5): the lump sum of the fifth band, EUR 26 000. -/
def fifthBandLumpSum : Nat := 26000

/-- Art. 10(6): the lump sum of the sixth and last band, EUR 50 000. -/
def sixthBandLumpSum : Nat := 50000

/-- Art. 10: the second lump sum is twice the first. -/
theorem second_double : secondBandLumpSum = 2 * firstBandLumpSum := rfl

/-- Art. 10(1) to (6): the lump sums strictly increase with the band. -/
theorem lump_sums_increase :
    firstBandLumpSum < secondBandLumpSum ∧ secondBandLumpSum < thirdBandLumpSum ∧
      thirdBandLumpSum < fourthBandLumpSum ∧ fourthBandLumpSum < fifthBandLumpSum ∧
        fifthBandLumpSum < sixthBandLumpSum := by
  decide

/-- Art. 10(1) to (6): the band of an institution by its net liabilities, six bands up to
    EUR 300 000 000, and 0 above. Each band starts just above the upper limit of the
    previous one, as the text reads "above EUR ... but equal to or less than EUR ...". -/
def band (net : Nat) : Nat :=
  if net ≤ 50000000 then 1
  else if net ≤ 100000000 then 2
  else if net ≤ 150000000 then 3
  else if net ≤ 200000000 then 4
  else if net ≤ 250000000 then 5
  else if net ≤ 300000000 then 6
  else 0

/-- Art. 10(1) to (6): the lump sum of an institution, by band and small size, 0 where none
    applies: above the sixth band, or with total assets of EUR 1 000 000 000 or more. -/
def lumpSum (assets net : Nat) : Nat :=
  if smallInstitution assets then
    match band net with
    | 1 => firstBandLumpSum
    | 2 => secondBandLumpSum
    | 3 => thirdBandLumpSum
    | 4 => fourthBandLumpSum
    | 5 => fifthBandLumpSum
    | 6 => sixthBandLumpSum
    | _ => 0
  else 0

/-- Art. 10(1): a tiny institution pays EUR 1 000. -/
theorem tiny_pays_1000 : lumpSum 500000000 10000000 = 1000 := by decide

/-- Art. 10(2): a small institution of the second band pays EUR 2 000. -/
theorem second_pays_2000 : lumpSum 500000000 80000000 = 2000 := by decide

/-- Art. 10(3): above EUR 100 000 000 up to EUR 150 000 000 the lump sum is EUR 7 000. -/
theorem third_pays_7000 : lumpSum 500000000 120000000 = 7000 := by decide

/-- Art. 10(3): just above EUR 100 000 000 the third band already applies. -/
theorem just_above_100m : lumpSum 500000000 100000001 = 7000 := by decide

/-- Art. 10(2): exactly EUR 100 000 000 still pays EUR 2 000, the text saying "equal to or less
    than". -/
theorem at_100m_second : lumpSum 500000000 100000000 = 2000 := by decide

/-- Art. 10(4): above EUR 150 000 000 up to EUR 200 000 000 the lump sum is EUR 15 000. -/
theorem fourth_pays_15000 : lumpSum 500000000 170000000 = 15000 := by decide

/-- Art. 10(5): above EUR 200 000 000 up to EUR 250 000 000 the lump sum is EUR 26 000. -/
theorem fifth_pays_26000 : lumpSum 500000000 220000000 = 26000 := by decide

/-- Art. 10(6): above EUR 250 000 000 up to EUR 300 000 000 the lump sum is EUR 50 000. -/
theorem sixth_pays_50000 : lumpSum 500000000 300000000 = 50000 := by decide

/-- Art. 10(6): above EUR 300 000 000 no lump sum applies, the institution pays a risk-adjusted
    contribution under Arts. 5 to 9. -/
theorem above_sixth_no_lump : lumpSum 500000000 300000001 = 0 := by decide

/-- Art. 10: a large institution pays no lump sum. -/
theorem large_no_lump : lumpSum 2000000000 10000000 = 0 := by decide

/-- Art. 10(7): with sufficient evidence that the lump sum is higher than the contribution
    calculated in accordance with Art. 5, the resolution authority applies the lower. The Art. 5
    contribution is an input, as Art. 5 is not modelled in this module. -/
def contributionWithEvidence (lump art5 : Nat) : Nat := min lump art5

/-- Art. 10(7): the applied contribution never exceeds the lump sum. -/
theorem evidence_le_lump (lump art5 : Nat) :
    contributionWithEvidence lump art5 ≤ lump :=
  Nat.min_le_left lump art5

/-- Art. 10(7): the applied contribution never exceeds the Art. 5 contribution. -/
theorem evidence_le_art5 (lump art5 : Nat) :
    contributionWithEvidence lump art5 ≤ art5 :=
  Nat.min_le_right lump art5

/-! ## Reporting and entry into force (Arts. 16 and 21) -/

/-- Art. 16: the deposit guarantee schemes report by 31 January each year. -/
def reportLimit (year : Nat) : Date := ⟨year, 1, 31⟩

/-- Art. 16: the reporting date of each year is ordered before the next one. -/
theorem reports_ordered : (reportLimit 2026).toDays < (reportLimit 2027).toDays := by decide

/-- Art. 21: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 21: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Banking.ExAnteContributions
