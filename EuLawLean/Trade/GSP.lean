import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Customs.Duty

/-!
# Regulation (EU) No 978/2012: the scheme of generalised tariff preferences (GSP)

ELI: http://data.europa.eu/eli/reg/2012/978/oj (OJ L 303, 31.10.2012, p. 1).

Version used: consolidated text 02012R0978-20250101 as retrieved from CELLAR (header
"01.01.2025 - 018.002"). Its table of amending acts runs to M23, Commission Delegated
Regulation (EU) 2025/1951 (OJ L 2025/1951, 9.12.2025), although the version is dated
1 January 2025. Amendments checked through the markers of the consolidated text only (their own
texts were not read in this run): M9, Delegated Regulation (EU) 2015/1978 (Annex VI);
M22, Regulation (EU) 2023/2663 (Art. 43(3), expiry date); M23, Delegated Regulation
(EU) 2025/1951 (Annex VII point 1(b)). CELLAR also records Delegated Regulations 2024/1363
(Annex IV) and 2025/214 (Annex II), which are not in the table of the consolidated text; they
amend only the country lists, which are inputs here. No amending act later than 2025/1951 is
recorded. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(2): three arrangements: general, GSP+ (sustainable development and good governance),
  EBA (least-developed countries).
* Art. 2(c)-(f): eligible countries (Annex I), GSP, GSP+ and EBA beneficiaries (Annexes II to
  IV); membership of the annexes is an input.
* Art. 4(1): an eligible country benefits from the general arrangement unless (a) it was
  classified by the World Bank as high-income or upper-middle income during three consecutive
  years immediately preceding the update of the list, or (b) it benefits from a preferential
  market access arrangement with the same or better preferences for substantially all trade.
  Art. 4(2): neither point applies to least-developed countries. Art. 4(3): point (a) does not
  apply until 21 November 2014 to countries that initialled by 20 November 2012 a bilateral
  agreement not yet applied.
* Art. 5(2): removal under Art. 4(1)(a) applies one year after the entry into force of the
  decision; under Art. 4(1)(b), two years after the date of application of the arrangement.
* Art. 7(1): duties on non-sensitive products suspended entirely, except agricultural
  components. Art. 7(2): ad valorem duties on sensitive products reduced by 3,5 percentage
  points, by 20 % for GSP sections S-11a and S-11b. Art. 7(3): rates of Regulation 732/2008
  reducing by more than 3,5 points apply. Art. 7(4): specific duties (other than minimum or
  maximum) reduced by 30 %. Art. 7(5): the specific part of a mixed duty is not reduced.
  Art. 7(6): a maximum is not reduced; a minimum does not apply.
* Art. 8(1), Annex VI (as replaced by 2015/1978, M9): preferences of Art. 7 suspended for a GSP
  section when the three-year average share of the country in Union imports of the section from
  all GSP beneficiaries exceeds 57,0 % (point 1), 17,5 % for S-2a, S-3 and S-5 (point 2) and
  47,2 % for S-11a and S-11b (point 3). Correction to the brief: 17,5 % is only the threshold of
  S-2a, S-3 and S-5. Art. 8(3): review every three years, implementing act applying from
  1 January of the year following its entry into force; Art. 8(4): data on 1 September of the
  review year and the two preceding years; imports of countries removed under Art. 4(1)(b) are
  not counted.
* Art. 9(1), Annex VII: GSP+ requires vulnerability, ratification of the 27 conventions of
  Annex VIII without serious failure found by the monitoring bodies, no prohibited or
  incompatible reservation (two tests in the second subparagraph of (c)), and the binding
  undertakings (d) to (f). Annex VII point 1: (a) the seven largest GSP sections of the
  country's Annex IX imports represent more than 75 % of its Annex IX imports, and (b) its
  Annex IX imports represent less than 9 % (as amended by 2025/1951, M23) of Union imports of
  Annex IX products from Annex II countries, both as three-year averages. Correction to the
  brief: the text says 9 %, not 6,5 %; point (a) is about the seven largest sections, not
  "sections representing 75 %". Point 2: data available on 1 September of the year preceding
  the request.
* Art. 10(1), (5): grant on request and examination; removal if (a) or (c) is no longer met or
  an undertaking (d), (e), (f) is withdrawn.
* Art. 12: ad valorem duties on Annex IX products suspended; specific duties suspended entirely
  except where the duty includes an ad valorem duty; for CN 1704 10 90 the specific duty is
  limited to 16 % of the customs value.
* Art. 15: GSP+ withdrawal: observations within a period of at most six months from
  publication of the notice (15(4)(b)), decision within three months after its expiry (15(7)),
  delegated act taking effect six months after adoption (15(10)).
* Art. 17(1): EBA for countries identified by the UN as least developed; Art. 17(2): removal
  after a transitional period of three years from the entry into force of the delegated act;
  Art. 17(3): no transitional period for a newly independent country not identified as LDC.
* Art. 18(1): duties suspended entirely on CN Chapters 1 to 97 except Chapter 93. Art. 18(2):
  import licence for heading 1701 from 1 January 2014 to 30 September 2015.
* Art. 19: grounds (a) to (e); not (d) for products under anti-dumping or countervailing
  measures for the same reasons (19(2)); six months of monitoring from publication (19(4)(b));
  report within three months (19(7)), comments within one month; decision within six months
  (19(8)); delegated act taking effect six months after adoption (19(12)).
* Art. 21(6): temporary withdrawal for origin fraud or lack of cooperation for at most six
  months.
* Arts. 22-28: general safeguard: initiation within one month of the request (24(3)),
  conclusion within 12 months (24(4)), provisional duties up to 12 months (25), act in force
  within one month of publication (26), lapse and refund (27), reintroduction up to three years
  unless extended (28).
* Art. 29: removal of preferences for S-11a, S-11b and listed CN codes where imports increase by
  at least 13,5 % in volume, or (S-11a, S-11b) exceed the Annex VI point 2 share; not for EBA
  countries nor countries whose share does not exceed 6 %; effect two months after publication.
* Art. 32(2): the 12-month period of Art. 24(4) is reduced to two months for Chapters 1 to 24
  products in cases (a) and (b).
* Art. 33(1): products must originate in a beneficiary country.
* Art. 34: an ad valorem rate reduced to 1 % or less, or a specific duty reduced to EUR 2 or
  less per euro amount, is suspended entirely; otherwise the final rate is rounded down to the
  first decimal place.
* Art. 36(5): objection period of two months, extended by two months.
* Art. 43: entry into force on the twentieth day following publication (20 November 2012),
  application from 20 November 2012, preferences from 1 January 2014; the scheme applies until
  31 December 2027 (as amended by 2023/2663, M22), except the EBA arrangement.

## Assumptions

* Art. 4(1)(a): the "three consecutive years immediately preceding the update" are the three
  calendar years before the year of the update (Art. 5(2): Annex II is reviewed by 1 January);
  high-income and upper-middle years may be mixed.
* Art. 4(3): point (a) applies from 21 November 2014 inclusive.
* Art. 7(2): "20 %" for S-11a and S-11b is a reduction of the rate by a fifth (12 % becomes
  9,6 %), rounded down to the hundredth of a point.
* Art. 7(3): the 732/2008 rate is applied where it reduces the 2012 rate by more than 3,5 points;
  where the Art. 7(2) rate on the current Common Customs Tariff is lower, the lower one is kept.
* Agricultural components (EA, AD S/Z, AD F/M) are kept unchanged for sensitive products as for
  non-sensitive ones (Art. 7(1)); under Art. 12 they count as specific duties. They are given
  as specific amounts beside the duty of `EuLaw.Customs.Duty`.
* Art. 34 is applied after Art. 7: first the threshold of 34(1) or 34(2), then rounding down to
  the first decimal (10 hundredths of a point, or 10 cents for specific amounts).
* Art. 7(6) is applied to every sensitive duty: a minimum is dropped, a maximum kept.
* Shares (Art. 8, Annex VI, Annex VII, Art. 29) are compared by cross-multiplication of
  three-year (or 12-month) sums: the ratio of averages over the same years equals the ratio of
  sums. Each GSP section of Annex VII is one entry of a list.
* Art. 29(1)(b) refers to "the share referred to in point 2 of Annex VI", which since 2015/1978
  is the 17,5 % threshold of S-2a, S-3 and S-5, while the S-11a and S-11b threshold (47,2 %) is
  in point 3. Both readings are modelled (`Art29Reading`); the reference seems not to have been
  updated, but the original Annex VI was not read in this run.
* Commission deadlines (Arts. 15(7), 19(7), 19(8), 24(3), 24(4)) are computed with Regulation
  1182/71 (end on a working day, given holidays); dates on which an act takes effect or a period
  of application ends (Arts. 5(2), 15(10), 17(2), 19(12), 21(6), 25, 28, 29(3)) are the
  anniversary date given by `Date.addMonths`, without extension.
* Where a product qualifies under several arrangements, the declarant obtains the lowest duty.
* Qualitative conditions of Art. 9(1) (ratification, conclusions of monitoring bodies,
  reservations, undertakings) are Boolean inputs; the grounds of Art. 19(1) are an enumeration.
  The substantive conditions of Arts. 21 and 22 (fraud, administrative cooperation, serious
  difficulties) are not modelled, only the periods of Arts. 21(6) and 24 to 28.
* Art. 12: on a mixed duty, the minimum and maximum of the Common Customs Tariff duty are kept
  (Art. 12 is silent on them).
* Art. 29(1)(a): "increases by at least 13,5 %" requires a strict increase (so two zero volumes
  are no increase).

No judgment of the Court of Justice is linked to this Regulation by CELLAR; none is cited.
-/

namespace EuLaw.Trade.GSP

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Customs.Duty (Duty Specific Quantity)

/-! ## Arrangements and dates (Arts. 1, 43) -/

/-- Art. 1(2): the preferential arrangements of the scheme. -/
inductive Arrangement where
  /-- Art. 1(2)(a): the general arrangement. -/
  | general
  /-- Art. 1(2)(b): GSP+. -/
  | gspPlus
  /-- Art. 1(2)(c): Everything But Arms. -/
  | eba
  deriving DecidableEq, Repr

/-- Art. 43(1): publication in OJ L 303 of 31 October 2012. -/
def published : Date := ⟨2012, 10, 31⟩

/-- Art. 43(1): entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 43(1)-(2): the Regulation entered into force, and applies, from 20 November 2012. -/
theorem inForce_eq : inForce = ⟨2012, 11, 20⟩ := by decide

/-- Art. 43(2) second subparagraph: the tariff preferences apply from 1 January 2014. -/
def preferencesStart : Date := ⟨2014, 1, 1⟩

/-- Art. 43(3) (as amended by 2023/2663): the scheme applies until 31 December 2027. -/
def schemeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 43(2)-(3): whether the preferences of an arrangement apply on a date; the expiry date
    does not apply to EBA. -/
def arrangementApplies (a : Arrangement) (d : Date) : Bool :=
  decide (preferencesStart ≤ d) && (a == .eba || decide (d ≤ schemeEnd))

/-- Art. 43(3): EBA does not expire. -/
theorem eba_no_expiry (d : Date) (h : preferencesStart ≤ d) : arrangementApplies .eba d = true := by
  simp [arrangementApplies, h]

/-- Art. 43(3): the general arrangement and GSP+ no longer apply on 1 January 2028. -/
theorem general_expired_2028 :
    arrangementApplies .general ⟨2028, 1, 1⟩ = false ∧ arrangementApplies .gspPlus ⟨2028, 1, 1⟩ = false := by
  decide

/-- Art. 43(2): no preferences before 1 January 2014. -/
theorem no_preferences_before_2014 (a : Arrangement) (d : Date) (h : d < preferencesStart) :
    arrangementApplies a d = false := by
  have h' : ¬ preferencesStart ≤ d := fun h2 => absurd h (Nat.not_lt.mpr h2)
  simp [arrangementApplies, h']

/-! ## General arrangement: eligibility (Arts. 3, 4, 5) -/

/-- Art. 4(1)(a): World Bank income classification. -/
inductive IncomeGroup where
  | low
  | lowerMiddle
  | upperMiddle
  | high
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): high-income or upper-middle income. -/
def IncomeGroup.upperOrHigh : IncomeGroup → Bool
  | .upperMiddle | .high => true
  | _ => false

/-- Arts. 2(c), 4, 17(1): the facts about a country relevant to its eligibility. -/
structure Country where
  /-- Art. 2(c), Annex I: listed as an eligible country. -/
  eligible : Bool
  /-- Arts. 4(2), 17(1): identified by the UN as a least-developed country. -/
  ldc : Bool
  /-- Art. 4(1)(a): World Bank classification, by year. -/
  worldBank : Nat → IncomeGroup
  /-- Art. 4(1)(b): benefits from a preferential market access arrangement with the same tariff
      preferences as the scheme, or better, for substantially all trade. -/
  betterAccess : Bool
  /-- Art. 4(3): initialled by 20 November 2012 a bilateral agreement, not yet applied, with
      the same preferences or better for substantially all trade. -/
  initialledAgreement : Bool := false

/-- Art. 4(1)(a): classified high-income or upper-middle income during each of the three years
    immediately preceding the year of the update. -/
def incomeCriterion (wb : Nat → IncomeGroup) (updateYear : Nat) : Bool :=
  (wb (updateYear - 1)).upperOrHigh && (wb (updateYear - 2)).upperOrHigh &&
    (wb (updateYear - 3)).upperOrHigh

/-- Art. 4(3): end of the transitional period, 21 November 2014. -/
def art4_3End : Date := ⟨2014, 11, 21⟩

/-- Art. 4(3): point (a) of Art. 4(1) applies, unless the country initialled an agreement by
    20 November 2012 and the update is before 21 November 2014. -/
def incomeRuleApplies (c : Country) (update : Date) : Bool :=
  !(c.initialledAgreement && decide (update < art4_3End))

/-- Art. 4(1)-(3): the country benefits from the general arrangement at an update of Annex II. -/
def generalEligible (c : Country) (update : Date) : Bool :=
  c.eligible &&
    (c.ldc || (!(incomeRuleApplies c update && incomeCriterion c.worldBank update.year) &&
      !c.betterAccess))

/-- Art. 4(1)(a): the criterion holds exactly when all three preceding years are high or upper
    middle income. -/
theorem incomeCriterion_iff (wb : Nat → IncomeGroup) (y : Nat) :
    incomeCriterion wb y = true ↔
      (wb (y - 1)).upperOrHigh = true ∧ (wb (y - 2)).upperOrHigh = true ∧
        (wb (y - 3)).upperOrHigh = true := by
  simp [incomeCriterion, Bool.and_eq_true, and_assoc]

/-- Art. 4(1)(a), the three-year rule: a non-LDC eligible country classified high or upper
    middle income in each of the three preceding years loses the general arrangement (outside
    the Art. 4(3) transition). -/
theorem three_year_rule (c : Country) (update : Date) (hldc : c.ldc = false)
    (hinit : c.initialledAgreement = false)
    (h1 : (c.worldBank (update.year - 1)).upperOrHigh = true)
    (h2 : (c.worldBank (update.year - 2)).upperOrHigh = true)
    (h3 : (c.worldBank (update.year - 3)).upperOrHigh = true) :
    generalEligible c update = false := by
  simp [generalEligible, incomeRuleApplies, incomeCriterion, hldc, hinit, h1, h2, h3]

/-- Art. 4(1)(a): one lower year in the window is enough to keep the criterion from applying. -/
theorem one_lower_year_breaks (wb : Nat → IncomeGroup) (y k : Nat) (hk : 1 ≤ k ∧ k ≤ 3)
    (h : (wb (y - k)).upperOrHigh = false) : incomeCriterion wb y = false := by
  rcases hk with ⟨hk1, hk3⟩
  have : k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases this with rfl | rfl | rfl <;> simp [incomeCriterion, h]

/-- Art. 4(1)(a): only the three years immediately preceding the update count. -/
theorem incomeCriterion_window (wb wb' : Nat → IncomeGroup) (y : Nat)
    (h1 : wb (y - 1) = wb' (y - 1)) (h2 : wb (y - 2) = wb' (y - 2))
    (h3 : wb (y - 3) = wb' (y - 3)) : incomeCriterion wb y = incomeCriterion wb' y := by
  simp [incomeCriterion, h1, h2, h3]

/-- Art. 4(2): an eligible least-developed country always benefits from the general
    arrangement. -/
theorem ldc_keeps_general (c : Country) (update : Date) (he : c.eligible = true)
    (hl : c.ldc = true) : generalEligible c update = true := by
  simp [generalEligible, he, hl]

/-- Art. 4(1)(b): a non-LDC with better preferential access is excluded, whatever its income. -/
theorem better_access_excludes (c : Country) (update : Date) (hl : c.ldc = false)
    (hb : c.betterAccess = true) : generalEligible c update = false := by
  simp [generalEligible, hl, hb]

/-- Arts. 2(c), 4(1): a country not in Annex I never benefits. -/
theorem not_eligible_excluded (c : Country) (update : Date) (he : c.eligible = false) :
    generalEligible c update = false := by
  simp [generalEligible, he]

/-- Art. 4(3): before 21 November 2014 the income criterion does not exclude a country that
    initialled an agreement. -/
theorem art4_3_transition (c : Country) (update : Date) (he : c.eligible = true)
    (hb : c.betterAccess = false) (hi : c.initialledAgreement = true) (hd : update < art4_3End) :
    generalEligible c update = true := by
  simp [generalEligible, incomeRuleApplies, he, hb, hi, hd]

/-- Art. 5(2)(a): removal on the basis of Art. 4(1)(a) applies one year after the entry into
    force of the decision. -/
def removalIncomeApplies (decisionInForce : Date) : Date := decisionInForce.addMonths 12

/-- Art. 5(2)(b): removal on the basis of Art. 4(1)(b) applies two years after the date of
    application of the preferential market access arrangement. -/
def removalAccessApplies (arrangementApplication : Date) : Date :=
  arrangementApplication.addMonths 24

/-- Art. 5(2)(a): the removal never applies before the decision is in force. -/
theorem removal_after_decision (d : Date) (hd : d.Valid) : d ≤ removalIncomeApplies d :=
  Date.toDays_le_addMonths hd 12

/-! ## Tariff preferences of the general arrangement (Arts. 6, 7, 34) -/

/-- Annex V: GSP sections (Art. 2(j)). -/
inductive GSPSection where
  | s1a | s1b | s2a | s2b | s2c | s3 | s4a | s4b | s4c | s5 | s6a | s6b | s7a | s7b | s8a
  | s8b | s9a | s9b | s11a | s11b | s12a | s12b | s13 | s14 | s15a | s15b | s16 | s17a
  | s17b | s18 | s20
  deriving DecidableEq, Repr

/-- Art. 7(2), Annex VI point 3, Art. 29(1): GSP sections S-11a and S-11b (textiles). -/
def GSPSection.textile : GSPSection → Bool
  | .s11a | .s11b => true
  | _ => false

/-- Annex V: products are sensitive or non-sensitive (Art. 6(1)). -/
inductive Sensitivity where
  | nonSensitive
  | sensitive
  deriving DecidableEq, Repr

/-- Art. 7(3): the preferential rate under Art. 6 of Regulation 732/2008 and the Common Customs
    Tariff ad valorem rate on 20 November 2012 on which it was calculated (hundredths of a
    percent). -/
structure LegacyRate where
  cct2012 : Nat
  rate : Nat
  deriving DecidableEq, Repr

/-- Annex V: a product line with its Common Customs Tariff duty (Art. 2(g)). -/
structure Line where
  /-- Annex V: the GSP section. -/
  gspSection : GSPSection
  /-- Annex V: sensitive or not. -/
  sensitivity : Sensitivity
  /-- Art. 2(g): the Common Customs Tariff duty, without agricultural components. -/
  cct : Duty
  /-- Art. 7(1): agricultural components, as specific amounts. -/
  agricultural : List Specific := []
  /-- Art. 7(3): the 732/2008 rate, where there is one. -/
  legacy : Option LegacyRate := none
  deriving Repr

/-- Art. 2(g): the full Common Customs Tariff duty, agricultural components included. -/
def Line.full (l : Line) : Duty := { l.cct with specific := l.cct.specific ++ l.agricultural }

/-- Art. 7(5): a duty with both an ad valorem and a specific part. -/
def isMixed (d : Duty) : Bool := d.adValorem != 0 && !d.specific.isEmpty

/-- Art. 34(1), (3): a reduced ad valorem rate (hundredths of a percent) of 1 % or less is
    suspended; otherwise it is rounded down to the first decimal place. -/
def finishAdValorem (r : Nat) : Nat := if r ≤ 100 then 0 else r / 10 * 10

/-- Art. 34(2), (3): a reduced specific amount (cents) of EUR 2 or less is suspended; otherwise
    it is rounded down to the first decimal place (10 cents). -/
def finishSpecific (c : Nat) : Nat := if c ≤ 200 then 0 else c / 10 * 10

/-- Art. 7(2): reduced ad valorem rate of a sensitive product, before Art. 34: minus 3,5
    percentage points, or minus 20 % for S-11a and S-11b. -/
def reducedAdValorem (s : GSPSection) (base : Nat) : Nat :=
  if s.textile then base * 4 / 5 else base - 350

/-- Art. 7(2)-(3): the ad valorem rate before Art. 34; the 732/2008 rate applies where it
    reduced the 2012 rate by more than 3,5 points (the lower of the two is kept). -/
def sensitiveAdValoremRaw (l : Line) : Nat :=
  match l.legacy with
  | some g =>
      if g.rate + 350 < g.cct2012 then min g.rate (reducedAdValorem l.gspSection l.cct.adValorem)
      else reducedAdValorem l.gspSection l.cct.adValorem
  | none => reducedAdValorem l.gspSection l.cct.adValorem

/-- Art. 7(4), 34(2)-(3): a specific amount reduced by 30 %. -/
def reduceSpecific (s : Specific) : Specific := { s with cents := finishSpecific (s.cents * 7 / 10) }

/-- Art. 7(1): non-sensitive products: duties suspended, agricultural components kept. -/
def nonSensitiveDuty (l : Line) : Duty := { specific := l.agricultural }

/-- Art. 7(2)-(6), 34: the preferential duty of a sensitive product. -/
def sensitiveDuty (l : Line) : Duty :=
  { adValorem := finishAdValorem (sensitiveAdValoremRaw l)
    specific :=
      (if isMixed l.cct then l.cct.specific else l.cct.specific.map reduceSpecific) ++
        l.agricultural
    minimum := none
    maximum := l.cct.maximum }

/-- Arts. 7, 8(1): the duty under the general arrangement; where the section is graduated for
    the country, the Art. 7 preferences are suspended and the full duty applies. -/
def generalDuty (l : Line) (graduated : Bool) : Duty :=
  if graduated then l.full
  else match l.sensitivity with
    | .nonSensitive => nonSensitiveDuty l
    | .sensitive => sensitiveDuty l

/-- Art. 7(1): a non-sensitive product enjoys full suspension, only the agricultural components
    remaining. -/
theorem nonSensitive_full_suspension (l : Line) (h : l.sensitivity = .nonSensitive) :
    generalDuty l false = { specific := l.agricultural } := by
  simp [generalDuty, h, nonSensitiveDuty]

/-- Art. 7(1): a non-sensitive product without agricultural components pays no duty at all. -/
theorem nonSensitive_duty_free (l : Line) (h : l.sensitivity = .nonSensitive)
    (hag : l.agricultural = []) (q : Quantity) : (generalDuty l false).amount q = 0 := by
  rw [nonSensitive_full_suspension l h, hag]
  simp [Duty.amount, Duty.num, Duty.baseNum, EuLaw.Customs.Duty.advNum]

/-- Helper for Art. 34(1), (3): finishing never raises a rate. -/
theorem finishAdValorem_le (r : Nat) : finishAdValorem r ≤ r := by
  unfold finishAdValorem; split <;> omega

/-- Helper for Art. 34(1), (3): finishing is monotone. -/
theorem finishAdValorem_mono {a b : Nat} (h : a ≤ b) : finishAdValorem a ≤ finishAdValorem b := by
  unfold finishAdValorem; split <;> split <;> omega

/-- Helper for Art. 7(2): the reduction never raises a rate. -/
theorem reducedAdValorem_le (s : GSPSection) (b : Nat) : reducedAdValorem s b ≤ b := by
  unfold reducedAdValorem; split <;> omega

/-- Art. 7(2): the reduction is monotone in the Common Customs Tariff rate. -/
theorem reducedAdValorem_mono (s : GSPSection) {a b : Nat} (h : a ≤ b) :
    reducedAdValorem s a ≤ reducedAdValorem s b := by
  unfold reducedAdValorem; split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 4 h)
  · omega

/-- Helper for Art. 7(3): the 732/2008 rate never makes the rate higher than under Art. 7(2). -/
theorem raw_le_reduced (l : Line) :
    sensitiveAdValoremRaw l ≤ reducedAdValorem l.gspSection l.cct.adValorem := by
  unfold sensitiveAdValoremRaw
  split
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 7(2), 34: the preferential ad valorem rate never exceeds the Common Customs Tariff
    rate. -/
theorem sensitive_adValorem_le (l : Line) : (sensitiveDuty l).adValorem ≤ l.cct.adValorem :=
  Nat.le_trans (finishAdValorem_le _)
    (Nat.le_trans (raw_le_reduced l) (reducedAdValorem_le _ _))

/-- Art. 7(2): outside S-11a and S-11b the rate falls by at least 3,5 percentage points. -/
theorem sensitive_reduction_350 (l : Line) (ht : l.gspSection.textile = false) :
    (sensitiveDuty l).adValorem ≤ l.cct.adValorem - 350 := by
  have h1 := finishAdValorem_le (sensitiveAdValoremRaw l)
  have h2 := raw_le_reduced l
  have h3 : reducedAdValorem l.gspSection l.cct.adValorem = l.cct.adValorem - 350 := by
    simp [reducedAdValorem, ht]
  show finishAdValorem (sensitiveAdValoremRaw l) ≤ _
  omega

/-- Art. 7(2): in S-11a and S-11b the rate falls by at least 20 %. -/
theorem textile_reduction (l : Line) (ht : l.gspSection.textile = true) :
    (sensitiveDuty l).adValorem ≤ l.cct.adValorem * 4 / 5 := by
  have h1 := finishAdValorem_le (sensitiveAdValoremRaw l)
  have h2 := raw_le_reduced l
  have h3 : reducedAdValorem l.gspSection l.cct.adValorem = l.cct.adValorem * 4 / 5 := by
    simp [reducedAdValorem, ht]
  show finishAdValorem (sensitiveAdValoremRaw l) ≤ _
  omega

/-- Art. 7(2): counterexample: the 20 % textile reduction is less than 3,5 points on a 12 %
    duty (9,6 %), so the 3,5-point bound does not hold for S-11a. -/
theorem textile_reduction_below_350 :
    finishAdValorem (reducedAdValorem .s11a 1200) = 960 ∧ 960 > 1200 - 350 := by decide

/-- Art. 34(1): a 4,5 % sensitive duty, reduced to 1 %, is suspended. -/
theorem art34_suspends_one_percent : finishAdValorem (reducedAdValorem .s1a 450) = 0 := by decide

/-- Art. 7(5): the specific part of a mixed duty is not reduced. -/
theorem mixed_specific_unchanged (l : Line) (hm : isMixed l.cct = true) :
    (sensitiveDuty l).specific = l.cct.specific ++ l.agricultural := by
  simp [sensitiveDuty, hm]

/-- Art. 7(4): a specific duty alone is reduced by at least 30 %. -/
theorem reduceSpecific_le (s : Specific) : (reduceSpecific s).cents ≤ s.cents * 7 / 10 := by
  simp only [reduceSpecific, finishSpecific]; split <;> omega

/-- Art. 7(6): a maximum is kept and a minimum does not apply. -/
theorem sensitive_max_min (l : Line) :
    (sensitiveDuty l).maximum = l.cct.maximum ∧ (sensitiveDuty l).minimum = none :=
  ⟨rfl, rfl⟩

/-- Art. 8(1): a graduated section pays the full Common Customs Tariff duty. -/
theorem graduated_pays_full (l : Line) : generalDuty l true = l.full := by
  simp [generalDuty]

/-! ## Graduation (Art. 8, Annex VI) -/

/-- Annex VI (as replaced by 2015/1978): thresholds in hundredths of a percent. -/
def graduationThreshold : GSPSection → Nat
  | .s2a | .s3 | .s5 => 1750
  | .s11a | .s11b => 4720
  | _ => 5700

/-- Art. 8(1), Annex VI: the country's share of Union imports of the section from all GSP
    beneficiaries (three-year sums) exceeds the threshold. -/
def graduated (s : GSPSection) (country total : Nat) : Bool :=
  decide (graduationThreshold s * total < country * 10000)

/-- Annex VI: every threshold is below 100 %. -/
theorem threshold_lt_full (s : GSPSection) : graduationThreshold s < 10000 := by
  cases s <;> decide

/-- Annex VI: every threshold is below 100 %, so a sole supplier is always graduated
    (non-vacuity). -/
theorem sole_supplier_graduated (s : GSPSection) (v : Nat) (hv : 0 < v) :
    graduated s v v = true := by
  have h := Nat.mul_lt_mul_of_pos_right (threshold_lt_full s) hv
  simp only [graduated, decide_eq_true_eq]
  rw [Nat.mul_comm v 10000]
  exact h

/-- Art. 8(1): graduation is monotone in the country's imports. -/
theorem graduated_mono_country (s : GSPSection) {a b t : Nat} (h : a ≤ b)
    (hg : graduated s a t = true) : graduated s b t = true := by
  unfold graduated at hg ⊢
  have h1 : graduationThreshold s * t < a * 10000 := of_decide_eq_true hg
  have h2 : a * 10000 ≤ b * 10000 := Nat.mul_le_mul_right 10000 h
  exact decide_eq_true (Nat.lt_of_lt_of_le h1 h2)

/-- Art. 8(1): graduation is antitone in the total imports from all GSP beneficiaries. -/
theorem graduated_anti_total (s : GSPSection) {c t t' : Nat} (h : t' ≤ t)
    (hg : graduated s c t = true) : graduated s c t' = true := by
  unfold graduated at hg ⊢
  have h1 : graduationThreshold s * t < c * 10000 := of_decide_eq_true hg
  have h2 := Nat.mul_le_mul_left (graduationThreshold s) h
  exact decide_eq_true (Nat.lt_of_le_of_lt h2 h1)

/-- Annex VI: the threshold must be exceeded; a share of exactly 17,5 % in S-2a does not
    graduate, 17,6 % does. -/
theorem s2a_boundary : graduated .s2a 175 1000 = false ∧ graduated .s2a 176 1000 = true := by
  decide

/-- Annex VI: the thresholds in order: 17,5 % < 47,2 % < 57,0 %. -/
theorem thresholds_ordered :
    graduationThreshold .s3 < graduationThreshold .s11a ∧
      graduationThreshold .s11a < graduationThreshold .s1a := by decide

/-- Art. 8(3): the implementing act applies from 1 January of the year following its entry
    into force. -/
def graduationApplies (actInForce : Date) : Date := ⟨actInForce.year + 1, 1, 1⟩

/-- Art. 8(3): the list applies only after the act entered into force. -/
theorem graduationApplies_after (d : Date) (hd : d.Valid) : d < graduationApplies d := by
  have hv : (graduationApplies d).Valid := by
    refine ⟨by simp [graduationApplies], by simp [graduationApplies], by simp [graduationApplies],
      by simp [graduationApplies], ?_⟩
    show 1 ≤ daysInMonth (d.year + 1) 1
    exact daysInMonth_pos _ _ (by decide) (by decide)
  apply Date.toDays_lt_of_key_lt hd hv
  obtain ⟨_, _, h3, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [graduationApplies, Date.key]
  omega

/-- Art. 8(4): the years whose data are used for a review conducted in `reviewYear`. -/
def graduationDataYears (reviewYear : Nat) : List Nat := [reviewYear - 2, reviewYear - 1, reviewYear]

/-- Art. 8(4) third sentence: the total, without imports from countries that no longer benefit
    under Art. 4(1)(b) on the date of application of the suspension. Each entry is a value and
    whether the country is so removed. -/
def countedTotal (imports : List (Nat × Bool)) : Nat :=
  ((imports.filter (fun e => !e.2)).map (·.1)).sum

/-! ## GSP+ (Arts. 9 to 16, Annex VII) -/

/-- Annex VII point 1(a): 75 % in hundredths of a percent. -/
def concentrationThreshold : Nat := 7500

/-- Annex VII point 1(b), as amended by 2025/1951: 9 % in hundredths of a percent. -/
def importShareThreshold : Nat := 900

/-- Helper for Annex VII point 1(a): descending order. -/
def desc (a b : Nat) : Bool := decide (b ≤ a)

/-- Annex VII point 1(a): imports of the seven largest GSP sections. -/
def topSevenSum (sections : List Nat) : Nat := ((sections.mergeSort desc).take 7).sum

/-- Annex VII point 1(a): the seven largest sections represent more than 75 % of the
    country's Annex IX imports. -/
def concentrated (sections : List Nat) : Bool :=
  decide (concentrationThreshold * sections.sum < topSevenSum sections * 10000)

/-- Annex VII point 1(b): the country's Annex IX imports are below the threshold share of Union
    imports of Annex IX products from Annex II countries. -/
def smallShare (threshold country annexIITotal : Nat) : Bool :=
  decide (country * 10000 < threshold * annexIITotal)

/-- Art. 9(1)(a), Annex VII point 1: vulnerability (three-year sums per GSP section). -/
def vulnerable (threshold : Nat) (sections : List Nat) (annexIITotal : Nat) : Bool :=
  concentrated sections && smallShare threshold sections.sum annexIITotal

/-- Annex VII point 1(a): the seven largest sections never exceed the total. -/
theorem topSevenSum_le (l : List Nat) : topSevenSum l ≤ l.sum := by
  unfold topSevenSum
  have hp : (l.mergeSort desc).sum = l.sum := (List.mergeSort_perm l desc).sum_nat
  have h2 : ((l.mergeSort desc).take 7).sum + ((l.mergeSort desc).drop 7).sum =
      (l.mergeSort desc).sum := by
    rw [← List.sum_append_nat, List.take_append_drop]
  omega

/-- Annex VII point 1(a): a country exporting in at most seven sections is concentrated. -/
theorem few_sections_concentrated (l : List Nat) (hl : l.length ≤ 7) (hs : 0 < l.sum) :
    concentrated l = true := by
  have hp : (l.mergeSort desc).sum = l.sum := (List.mergeSort_perm l desc).sum_nat
  have ht : (l.mergeSort desc).take 7 = l.mergeSort desc :=
    List.take_of_length_le (by rw [List.length_mergeSort]; exact hl)
  have h : topSevenSum l = l.sum := by unfold topSevenSum; rw [ht, hp]
  simp only [concentrated, h, concentrationThreshold, decide_eq_true_eq]
  omega

/-- Annex VII point 1(b): a higher threshold only widens the criterion. -/
theorem smallShare_mono {t t' c n : Nat} (h : t ≤ t') (hs : smallShare t c n = true) :
    smallShare t' c n = true := by
  unfold smallShare at hs ⊢
  have h1 : c * 10000 < t * n := of_decide_eq_true hs
  have h2 := Nat.mul_le_mul_right n h
  exact decide_eq_true (Nat.lt_of_lt_of_le h1 h2)

/-- Annex VII point 1(b): the only supplier of Annex IX products is never vulnerable. -/
theorem sole_supplier_not_vulnerable (l : List Nat) :
    vulnerable importShareThreshold l l.sum = false := by
  have h : smallShare importShareThreshold l.sum l.sum = false := by
    unfold smallShare
    exact decide_eq_false (by unfold importShareThreshold; omega)
  simp only [vulnerable, h, Bool.and_false]

/-- Art. 9(1)(c) second subparagraph: a reservation made by the country. -/
structure Reservation where
  /-- Prohibited by the convention. -/
  prohibited : Bool
  /-- (i): `some b` where the convention sets out a process for that purpose, `b` being its
      determination of incompatibility. -/
  processDetermination : Option Bool := none
  /-- (ii): the Union and/or a qualified majority of the Member States party objected on
      grounds of incompatibility and opposed entry into force between them. -/
  objected : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1)(c): the reservation is prohibited or incompatible with the object and purpose of
    the convention, under test (i) or, absent a process, test (ii). -/
def Reservation.disqualifying (r : Reservation) : Bool :=
  r.prohibited ||
    match r.processDetermination with
    | some b => b
    | none => r.objected

/-- Art. 9(1)(c)(i): where a process exists, the objections of (ii) do not count. -/
theorem process_prevails (r : Reservation) (hp : r.prohibited = false) :
    r.disqualifying = (match r.processDetermination with | some b => b | none => r.objected) := by
  simp [Reservation.disqualifying, hp]

/-- Art. 9(1): the facts about a GSP beneficiary country requesting GSP+. -/
structure Applicant where
  /-- Art. 9(1): a GSP beneficiary country (Annex II). -/
  gspBeneficiary : Bool
  /-- Art. 9(1)(a): vulnerable under Annex VII. -/
  vulnerable : Bool
  /-- Art. 9(1)(b): ratified all 27 conventions of Annex VIII. -/
  ratifiedAll : Bool
  /-- Art. 9(1)(b): the latest conclusions of monitoring bodies identify a serious failure. -/
  seriousFailure : Bool
  /-- Art. 9(1)(c): reservations made. -/
  reservations : List Reservation := []
  /-- Art. 9(1)(d): binding undertaking to maintain ratification and implement effectively. -/
  undertakingImplementation : Bool
  /-- Art. 9(1)(e): accepts reporting without reservation and regular monitoring. -/
  undertakingReporting : Bool
  /-- Art. 9(1)(f): binding undertaking to cooperate with Art. 13 monitoring. -/
  undertakingMonitoring : Bool
  deriving Repr

/-- Art. 9(1)(d)-(f): all three binding undertakings are given. -/
def Applicant.undertakings (a : Applicant) : Bool :=
  a.undertakingImplementation && a.undertakingReporting && a.undertakingMonitoring

/-- Art. 9(1)(c): no disqualifying reservation. -/
def Applicant.noBadReservation (a : Applicant) : Bool := !(a.reservations.any (·.disqualifying))

/-- Art. 9(1): conditions (a) to (f) for GSP+. -/
def gspPlusConditions (a : Applicant) : Bool :=
  a.gspBeneficiary && a.vulnerable && a.ratifiedAll && !a.seriousFailure &&
    a.noBadReservation && a.undertakings

/-- Art. 10(1): GSP+ is granted on request where the conditions are fulfilled. -/
def gspPlusGranted (requested : Bool) (a : Applicant) : Bool := requested && gspPlusConditions a

/-- Art. 10(5): grounds for removal from Annex III: (a) or (c) no longer met, or an undertaking
    (d) to (f) withdrawn. -/
def removalGround (a : Applicant) : Bool :=
  !a.vulnerable || !a.noBadReservation || !a.undertakings

/-- Art. 10(1): no GSP+ without a request. -/
theorem no_grant_without_request (a : Applicant) : gspPlusGranted false a = false := rfl

/-- Art. 9(1)(a): GSP+ requires vulnerability. -/
theorem grant_requires_vulnerable (r : Bool) (a : Applicant) (h : gspPlusGranted r a = true) :
    a.vulnerable = true := by
  simp [gspPlusGranted, gspPlusConditions] at h
  exact h.2.1.1.1.1.2

/-- Art. 10(5): a serious failure found by monitoring bodies (Art. 9(1)(b)) is not by itself a
    ground for removal under Art. 10(5); it is addressed through Art. 15. -/
theorem serious_failure_not_removal_ground (a : Applicant) (hv : a.vulnerable = true)
    (hr : a.noBadReservation = true) (hu : a.undertakings = true) :
    removalGround { a with seriousFailure := true } = false := by
  show (!a.vulnerable || !a.noBadReservation || !a.undertakings) = false
  simp [hv, hr, hu]

/-- Art. 12: duty on an Annex IX product originating in a GSP+ beneficiary country. Ad valorem
    duties are suspended; specific duties (agricultural components included) are suspended
    unless the duty includes an ad valorem duty. -/
def gspPlusDuty (l : Line) : Duty :=
  if l.cct.adValorem != 0 then { l.cct with adValorem := 0, specific := l.cct.specific ++ l.agricultural }
  else {}

/-- Art. 12(2): the amount, with the 16 % cap for CN 1704 10 90. -/
def gspPlusAmount (l : Line) (cn17041090 : Bool) (q : Quantity) : Nat :=
  if cn17041090 then min ((gspPlusDuty l).amount q) (q.value * 16 / 100)
  else (gspPlusDuty l).amount q

/-- Art. 12(1): no ad valorem duty under GSP+. -/
theorem gspPlus_adValorem_zero (l : Line) : (gspPlusDuty l).adValorem = 0 := by
  unfold gspPlusDuty; split <;> rfl

/-- Art. 12(2): a specific duty alone is suspended entirely. -/
theorem gspPlus_specific_only_free (l : Line) (h : l.cct.adValorem = 0) : gspPlusDuty l = {} := by
  simp [gspPlusDuty, h]

/-- Art. 12(2): the CN 1704 10 90 cap never exceeds 16 % of the customs value. -/
theorem gspPlus_1704_cap (l : Line) (q : Quantity) :
    gspPlusAmount l true q ≤ q.value * 16 / 100 := by
  show min _ _ ≤ _
  exact Nat.min_le_right _ _

/-! ### Temporary withdrawal of GSP+ (Art. 15) -/

/-- Art. 15(4)(b): the observation period specified in the notice may not exceed six months. -/
def observationPeriodValid (months : Nat) : Bool := months ≤ 6

/-- Art. 15(4)(b): end of the observation period of `months` from publication. -/
def observationEnd (hol : List Date) (notice : Date) (months : Nat) : Nat :=
  periodEnd hol notice (.months months)

/-- Art. 15(7): the Commission decides within three months after expiry of that period. -/
def gspPlusDecisionDeadline (hol : List Date) (notice : Date) (months : Nat) : Nat :=
  periodEnd hol (Date.ofDays (observationEnd hol notice months)) (.months 3)

/-- Art. 15(10), 19(12): a withdrawal takes effect six months after adoption. -/
def withdrawalEffect (adoption : Date) : Date := adoption.addMonths 6

/-- Art. 15(7): the decision deadline is never before the end of the observation period. -/
theorem gspPlus_decision_after_observations (hol : List Date) (notice : Date) (m : Nat) :
    observationEnd hol notice m ≤ gspPlusDecisionDeadline hol notice m := by
  unfold gspPlusDecisionDeadline
  have h1 := lastDay_le_periodEnd hol (Date.ofDays (observationEnd hol notice m)) (.months 3)
  have h2 := Date.toDays_le_addMonths (Date.ofDays_valid (observationEnd hol notice m)) 3
  have h3 := (Date.ofDays_spec (observationEnd hol notice m)).2
  simp only [Period.lastDay] at h1
  omega

/-! ## EBA (Arts. 17, 18) -/

/-- Art. 18(1): CN Chapters 1 to 97 except Chapter 93. -/
def ebaCovered (chapter : Nat) : Bool := 1 ≤ chapter && chapter ≤ 97 && chapter != 93

/-- Art. 18(1): duty on a product originating in an EBA beneficiary country. -/
def ebaDuty (l : Line) (chapter : Nat) : Duty := if ebaCovered chapter then {} else l.full

/-- Art. 18(1): arms and ammunition (Chapter 93) keep the full duty. -/
theorem eba_chapter93 (l : Line) : ebaDuty l 93 = l.full := rfl

/-- Art. 18(1): every covered product is duty-free under EBA. -/
theorem eba_duty_free (l : Line) (ch : Nat) (h : ebaCovered ch = true) (q : Quantity) :
    (ebaDuty l ch).amount q = 0 := by
  simp [ebaDuty, h, Duty.amount, Duty.num, Duty.baseNum, EuLaw.Customs.Duty.advNum]

/-- Art. 18(2): import licence for heading 1701 from 1 January 2014 to 30 September 2015. -/
def sugarLicenceRequired (heading : Nat) (d : Date) : Bool :=
  heading == 1701 && decide ((⟨2014, 1, 1⟩ : Date) ≤ d) && decide (d ≤ ⟨2015, 9, 30⟩)

/-- Art. 17(2): removal from Annex IV after a transitional period of three years from the entry
    into force of the delegated act. -/
def ebaRemovalApplies (actInForce : Date) : Date := actInForce.addMonths 36

/-- Art. 17(2)-(3): the date of removal; a newly independent country not identified as LDC at
    the first review is removed without a transitional period. -/
def ebaRemovalDate (actInForce : Date) (newlyIndependentInterim : Bool) : Date :=
  if newlyIndependentInterim then actInForce else ebaRemovalApplies actInForce

/-- Art. 17(2): the transitional period never shortens the removal date. -/
theorem eba_transition_le (d : Date) (hd : d.Valid) (b : Bool) :
    ebaRemovalDate d true ≤ ebaRemovalDate d b := by
  cases b
  · exact Date.toDays_le_addMonths hd 36
  · exact Nat.le_refl _

/-! ## Common temporary withdrawal (Arts. 19 to 21) -/

/-- Art. 19(1): grounds for temporary withdrawal of any arrangement. -/
inductive WithdrawalGround where
  /-- (a) serious and systematic violation of Annex VIII Part A principles. -/
  | humanRights
  /-- (b) export of goods made by prison labour. -/
  | prisonLabour
  /-- (c) shortcomings on drugs, or non-compliance on anti-terrorism and money laundering. -/
  | drugsTerrorism
  /-- (d) serious and systematic unfair trading practices. -/
  | unfairTrading
  /-- (e) infringement of regional fishery organisation objectives. -/
  | fisheries
  deriving DecidableEq, Repr

/-- Art. 19(1)-(2): a ground may be used; not (d) for products under anti-dumping or
    countervailing measures for the reasons justifying those measures, and (d) for WTO-actionable
    practices only after a WTO determination. -/
def withdrawalAvailable (g : WithdrawalGround) (adCvdSameReasons wtoActionable wtoDetermination :
    Bool) : Bool :=
  match g with
  | .unfairTrading => !adCvdSameReasons && (!wtoActionable || wtoDetermination)
  | _ => true

/-- Art. 19(2): unfair trading practices already met by anti-dumping duties cannot ground a
    withdrawal. -/
theorem no_double_remedy (w d : Bool) : withdrawalAvailable .unfairTrading true w d = false := rfl

/-- Art. 19(4)(b): end of the six-month monitoring and evaluation period. -/
def monitoringEnd (notice : Date) : Date := notice.addMonths 6

/-- Art. 19(7): report deadline, three months from expiry of the monitoring period. -/
def reportDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol (monitoringEnd notice) (.months 3)

/-- Art. 19(8): decision deadline, six months from expiry of the monitoring period. -/
def decisionDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol (monitoringEnd notice) (.months 6)

/-- Helper for Arts. 19(7)-(8), 24(4), 32(2): adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  show (d.addMonths m).toDays ≤ (d.addMonths n).toDays
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  rcases Nat.lt_or_eq_of_le h with hlt | heq
  · simp only [Date.addMonths, Date.key]
    omega
  · subst heq; exact Nat.le_refl _

/-- Helper for Arts. 19(7)-(8), 24(4), 32(2): a longer period in months never ends earlier. -/
theorem periodEnd_months_le (hol : List Date) {e : Date} (he : e.Valid) {m n : Nat}
    (h : m ≤ n) (hm : 1 ≤ m) : periodEnd hol e (.months m) ≤ periodEnd hol e (.months n) := by
  unfold periodEnd
  have t1 : (Period.months m).twoDaysOrMore = true := decide_eq_true hm
  have t2 : (Period.months n).twoDaysOrMore = true := decide_eq_true (Nat.le_trans hm h)
  simp only [t1, t2, ↓reduceIte]
  have h1 : nextWorkingDay hol ((Period.months m).lastDay e) ≤
      nextWorkingDay hol ((Period.months n).lastDay e) :=
    nextWorkingDay_mono hol (addMonths_le_of_le he h)
  exact Nat.max_le.mpr ⟨Nat.le_trans h1 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 19(7)-(8): the report is due no later than the decision. -/
theorem report_before_decision (hol : List Date) (notice : Date) (hv : notice.Valid) :
    reportDeadline hol notice ≤ decisionDeadline hol notice :=
  periodEnd_months_le hol (Date.addMonths_valid hv 6) (by decide) (by decide)

/-- Art. 19(4)(b), (7): the report is not due before the monitoring period ends. -/
theorem monitoring_before_report (hol : List Date) (notice : Date) (hv : notice.Valid) :
    (monitoringEnd notice).toDays ≤ reportDeadline hol notice := by
  have h1 := lastDay_le_periodEnd hol (monitoringEnd notice) (.months 3)
  have h2 := Date.toDays_le_addMonths (Date.addMonths_valid hv 6 : (monitoringEnd notice).Valid) 3
  exact Nat.le_trans h2 h1

/-- Art. 21(6): a withdrawal for origin fraud or lack of cooperation lasts at most six months,
    unless extended. -/
def originWithdrawalEnd (start : Date) : Date := start.addMonths 6

/-! ## Safeguards (Arts. 22 to 32) -/

/-- Art. 23: factors for serious difficulties. -/
inductive Factor where
  | marketShare | production | stocks | productionCapacity | bankruptcies | profitability
  | capacityUtilisation | employment | imports | prices
  deriving DecidableEq, Repr

/-- Art. 23: the ten factors the Commission takes into account. -/
def factors : List Factor :=
  [.marketShare, .production, .stocks, .productionCapacity, .bankruptcies, .profitability,
    .capacityUtilisation, .employment, .imports, .prices]

/-- Art. 24(3): initiation within one month of the request. -/
def initiationDeadline (hol : List Date) (request : Date) : Nat := periodEnd hol request (.months 1)

/-- Art. 24(4), 32(2): the investigation is concluded within 12 months of initiation, or two
    months for Chapters 1 to 24 in the cases of Art. 32(2)(a) or (b). -/
def conclusionDeadline (hol : List Date) (initiation : Date) (agriFastTrack : Bool) : Nat :=
  periodEnd hol initiation (.months (if agriFastTrack then 2 else 12))

/-- Art. 32(2): the fast track is never longer. -/
theorem fastTrack_le (hol : List Date) (i : Date) (hi : i.Valid) :
    conclusionDeadline hol i true ≤ conclusionDeadline hol i false :=
  periodEnd_months_le hol hi (by decide) (by decide)

/-- Art. 25: urgent reintroduction for a period of up to 12 months. -/
def provisionalEnd (start : Date) : Date := start.addMonths 12

/-- Art. 26: the implementing act enters into force within one month of publication. -/
def art26EntryLatest (publication : Date) : Date := publication.addMonths 1

/-- Art. 27: with no act published within the Art. 24(4) period, the investigation is deemed
    terminated, provisional measures lapse and duties collected are refunded. -/
def deemedTerminated (deadline : Nat) (actPublished : Option Nat) : Bool :=
  match actPublished with
  | some d => deadline < d
  | none => true

/-- Art. 28: reintroduction for at most three years unless extended in duly justified
    circumstances. -/
def reintroductionEnd (start : Date) : Date := start.addMonths 36

/-- Art. 29(1)(b): which point of Annex VI the reference to "point 2" designates. -/
inductive Art29Reading where
  /-- The literal point 2 (17,5 %, S-2a, S-3, S-5). -/
  | literal
  /-- The point on S-11a and S-11b (point 3, 47,2 %). -/
  | textileThreshold
  deriving DecidableEq, Repr

/-- Art. 29(1)(b), Annex VI: the share threshold, in hundredths of a percent. -/
def art29Threshold : Art29Reading → Nat
  | .literal => 1750
  | .textileThreshold => 4720

/-- Art. 29: the import data for a product group and a beneficiary country. -/
structure Art29Facts where
  /-- Volume in the previous calendar year. -/
  previousVolume : Nat
  /-- Volume in the calendar year considered. -/
  currentVolume : Nat
  /-- The products are in S-11a or S-11b. -/
  textile : Bool
  /-- The products fall under CN 2207 10 00, 2207 20 00, 2909 19 10, 3814 00 90, 3820 00 00
      or 3824 90 97. -/
  listedCode : Bool
  /-- Value of the country's imports over 12 months. -/
  countryValue : Nat
  /-- Value of imports of the same sections from all Annex II countries over the same months. -/
  annexIIValue : Nat
  /-- Art. 29(2): the country's imports and total Union imports of the same products. -/
  countryImports : Nat
  unionImports : Nat
  /-- Art. 29(2): an EBA beneficiary. -/
  eba : Bool
  deriving DecidableEq, Repr

/-- Art. 29(1)(a): increase by at least 13,5 % in volume. -/
def volumeSurge (f : Art29Facts) : Bool :=
  decide (f.previousVolume < f.currentVolume) && decide (f.previousVolume * 1135 ≤ f.currentVolume * 1000)

/-- Art. 29(1): the products concerned: S-11a, S-11b or the six listed CN codes. -/
def Art29Facts.inScope (f : Art29Facts) : Bool := f.textile || f.listedCode

/-- Art. 29(1)(b): S-11a or S-11b imports above the Annex VI share. -/
def shareExceeded (r : Art29Reading) (f : Art29Facts) : Bool :=
  f.textile && decide (art29Threshold r * f.annexIIValue < f.countryValue * 10000)

/-- Art. 29(2): not for EBA countries nor countries whose share does not exceed 6 %. -/
def art29Exempt (f : Art29Facts) : Bool :=
  f.eba || decide (f.countryImports * 10000 ≤ 600 * f.unionImports)

/-- Art. 29(1)-(2): the preferences are removed. -/
def art29Removal (r : Art29Reading) (f : Art29Facts) : Bool :=
  f.inScope && !art29Exempt f && (volumeSurge f || shareExceeded r f)

/-- Art. 29(3): the removal takes effect two months after publication. -/
def art29Effect (publication : Date) : Date := publication.addMonths 2

/-- Art. 29(2): never against an EBA country. -/
theorem art29_not_eba (r : Art29Reading) (f : Art29Facts) (h : f.eba = true) :
    art29Removal r f = false := by
  simp [art29Removal, art29Exempt, h]

/-- Art. 29(1)(a): for products in scope and a non-exempt country a 13,5 % surge suffices,
    whatever the reading. -/
theorem art29_surge (r : Art29Reading) (f : Art29Facts) (hin : f.inScope = true)
    (he : art29Exempt f = false) (hs : volumeSurge f = true) : art29Removal r f = true := by
  simp [art29Removal, hin, he, hs]

/-- Art. 29(1): products outside S-11a, S-11b and the listed codes are never affected. -/
theorem art29_scope (r : Art29Reading) (f : Art29Facts) (h : f.inScope = false) :
    art29Removal r f = false := by
  simp [art29Removal, h]

/-- Art. 29(1)(b): the literal reading is stricter on the country: what the textile reading
    catches, the literal one catches too. -/
theorem art29_literal_wider (f : Art29Facts) (h : shareExceeded .textileThreshold f = true) :
    shareExceeded .literal f = true := by
  simp only [shareExceeded, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  simp only [art29Threshold] at h ⊢
  exact ⟨h.1, by omega⟩

/-! ## Common provisions (Arts. 33 to 36) and the applicable duty -/

/-- Art. 35(2): Member States transmit monthly statistics no later than 40 days after the end of
    the reference month. -/
def statisticsDeadline (endOfMonth : Date) : Date := endOfMonth.addDays 40

/-- Art. 36(5): end of the objection period to a delegated act, two months from notification,
    four if extended. -/
def objectionEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then 4 else 2)

/-- Arts. 2(d)-(f), 33: the status of the country of origin and of the product. -/
structure Claim where
  /-- Art. 33(1): the product originates in the beneficiary country. -/
  originating : Bool
  /-- Annex II: GSP beneficiary country. -/
  annexII : Bool
  /-- Annex III: GSP+ beneficiary country. -/
  annexIII : Bool
  /-- Annex IV: EBA beneficiary country. -/
  annexIV : Bool
  /-- Annex V: the product is covered by the general arrangement. -/
  annexV : Bool
  /-- Annex IX: the product is covered by GSP+. -/
  annexIX : Bool
  /-- CN chapter (Art. 18(1)). -/
  chapter : Nat
  /-- Art. 8: the GSP section is graduated for the country. -/
  graduated : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 7, 12, 18, 33, 43: the duties available for a claim on a date. -/
def availableDuties (c : Claim) (l : Line) (d : Date) : List Duty :=
  if !c.originating then []
  else
    (if c.annexIV && arrangementApplies .eba d then [ebaDuty l c.chapter] else []) ++
    (if c.annexIII && c.annexIX && arrangementApplies .gspPlus d then [gspPlusDuty l] else []) ++
    (if c.annexII && c.annexV && arrangementApplies .general d then [generalDuty l c.graduated]
      else [])

/-- Helper for Art. 33 (applicable duty): the lowest amount, starting from a bound. -/
def minAmount (ds : List Duty) (q : Quantity) (init : Nat) : Nat :=
  ds.foldr (fun d acc => min (d.amount q) acc) init

/-- Arts. 7, 12, 18, 33 and the lowest-duty assumption: the duty payable, in cents, the declarant obtaining the lowest of
    the available preferential duties and never more than the full duty. -/
def payable (c : Claim) (l : Line) (d : Date) (q : Quantity) : Nat :=
  minAmount (availableDuties c l d) q (l.full.amount q)

/-- Helper for Art. 33: the minimum is at most the starting bound. -/
theorem minAmount_le_init (ds : List Duty) (q : Quantity) (i : Nat) : minAmount ds q i ≤ i := by
  induction ds with
  | nil => exact Nat.le_refl _
  | cons d ds ih => exact Nat.le_trans (Nat.min_le_right _ _) ih

/-- Helper for Art. 33: the minimum is at most each available amount. -/
theorem minAmount_le_mem (ds : List Duty) (q : Quantity) (i : Nat) (d : Duty) (h : d ∈ ds) :
    minAmount ds q i ≤ d.amount q := by
  induction ds with
  | nil => cases h
  | cons e es ih =>
    cases h with
    | head => exact Nat.min_le_left _ _
    | tail _ h' => exact Nat.le_trans (Nat.min_le_right _ _) (ih h')

/-- Arts. 1, 33: a preference never increases the duty. -/
theorem payable_le_full (c : Claim) (l : Line) (d : Date) (q : Quantity) :
    payable c l d q ≤ l.full.amount q :=
  minAmount_le_init _ _ _

/-- Art. 33(1): non-originating products pay the full duty. -/
theorem nonOriginating_full (c : Claim) (l : Line) (d : Date) (q : Quantity)
    (h : c.originating = false) : payable c l d q = l.full.amount q := by
  simp [payable, availableDuties, h, minAmount]

/-- Art. 18(1), 43(3): an originating EBA product of a covered chapter is duty-free, also after
    2027. -/
theorem eba_payable_zero (c : Claim) (l : Line) (d : Date) (q : Quantity)
    (ho : c.originating = true) (h4 : c.annexIV = true) (hc : ebaCovered c.chapter = true)
    (hd : preferencesStart ≤ d) : payable c l d q = 0 := by
  have hmem : ebaDuty l c.chapter ∈ availableDuties c l d := by
    simp [availableDuties, ho, h4, eba_no_expiry d hd]
  have := minAmount_le_mem _ q (l.full.amount q) _ hmem
  rw [eba_duty_free l c.chapter hc q] at this
  unfold payable
  omega

/-! ## Reports and transition (Arts. 14, 40 to 42) -/

/-- Art. 14(1), 40 first paragraph: the `k`-th biennial report is due by 1 January 2016 + 2k. -/
def biennialReportDue (k : Nat) : Date := ⟨2016 + 2 * k, 1, 1⟩

/-- Art. 40 second paragraph: report on the application of the Regulation by 21 November 2017. -/
def applicationReportDue : Date := ⟨2017, 11, 21⟩

/-- Art. 41: Regulation 732/2008 is repealed with effect from 1 January 2014. -/
def repeal732 : Date := ⟨2014, 1, 1⟩

/-- Art. 42(1): an investigation under 732/2008 is reinitiated, except a GSP+-only
    investigation, which is reinitiated if the country applies for GSP+ before 1 January 2015. -/
def reinitiated (gspPlusOnly : Bool) (gspPlusApplication : Option Date) : Bool :=
  !gspPlusOnly ||
    match gspPlusApplication with
    | some a => decide (a < ⟨2015, 1, 1⟩)
    | none => false

end EuLaw.Trade.GSP
