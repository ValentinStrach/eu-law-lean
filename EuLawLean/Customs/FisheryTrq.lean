import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for fishery products 2024 to 2027: Regulation (EU) 2023/2720

Source: Council Regulation (EU) 2023/2720 of 27 November 2023 opening and providing for the
management of the Union autonomous tariff quotas for certain fishery products for the
2024-2026 period, OJ L 2720, 6.12.2023, p. 1, ELI
<http://data.europa.eu/eli/reg/2023/2720/oj>, consolidated version 02023R2720-20261117
(Council Regulation (EU) 2026/2446 extending the quotas to 2027, corrigenda C1 and C2),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: import duties on the products of the Annex are suspended or reduced within the
  tariff quotas at the rates, for the periods and up to the amounts indicated therein.
* Art. 2: the quotas are managed in accordance with Articles 49 to 54 of Implementing
  Regulation (EU) 2015/2447: six articles, from 49 to 54.
* Art. 3: the quotas are subject to end-use customs supervision, Art. 254 of Regulation
  (EU) No 952/2013.
* Art. 4(1): the suspension or reduction applies only to products intended for human
  consumption; Art. 4(2): not for processing at retail or catering level; Art. 4(3): not
  for products intended solely for the 13 minimal operations of points (a) to (m);
  Art. 4(4): notwithstanding, available for the 12 processing operations of points (a)
  to (l); Art. 4(5): not available to products originating from Russia or Belarus, origin
  being established under the non-preferential rules, Art. 60 of Regulation 952/2013.
* Art. 5: the Commission and the customs authorities of the Member States cooperate closely.
* Art. 6: entry into force on the twentieth day following publication (OJ of 6 December
  2023, so 26 December 2023); applies from 1 January 2024 to 31 December 2027 (the end
  date of Regulation 2026/2446, which extended the original 31 December 2026).
* Annex: 31 quota rows, each with an Order number, an annual amount in tonnes, a quota duty
  and the quota period of 1 January 2024 to 31 December 2027; total volume 903 600 tonnes;
  two rows carry a positive duty (09.2504 at 5 % and 09.2505 at 7,5 %), the rest 0 %.

Assumptions: duty rates in basis points ("7,5 %" as 750). Amounts are in tonnes net weight
(footnote (1) of the Annex); footnote (2) of Order 09.2505 and the CN and TARIC codes and
product descriptions of the Annex are data aligned with the nomenclature in force and are
not modelled.
-/

namespace EuLaw.Customs.FisheryTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Management and supervision (Arts. 2 and 3) -/

/-- Art. 2: the articles of Implementing Regulation (EU) 2015/2447 under which the quotas
    are managed. -/
def managingArticles : List String := ["49", "50", "51", "52", "53", "54"]

/-- Art. 2: six articles. -/
theorem managing_count : managingArticles.length = 6 := rfl

/-- Art. 2: the rules run from Article 49 to Article 54. -/
theorem managing_first : managingArticles[0]? = some "49" := rfl

/-- Art. 2: Article 54 is the last. -/
theorem managing_last : managingArticles[5]? = some "54" := rfl

/-- Art. 3: the end-use customs supervision article of Regulation (EU) No 952/2013. -/
def supervisionArticle : String := "254"

/-- Art. 4(5): the non-preferential origin article of Regulation (EU) No 952/2013. -/
def originArticle : String := "60"

/-- Art. 3 and Art. 4(5): supervision and origin use different articles of the Union
    Customs Code. -/
theorem supervision_ne_origin : supervisionArticle ≠ originArticle := by decide

/-! ## Conditions of use (Art. 4) -/

/-- Art. 4(3), points (a) to (m): the minimal operations that, alone, do not qualify for
    the quotas. -/
def minimalOperations : List String :=
  ["cleaning, gutting, tailing and heading", "cutting",
   "repacking of frozen individually quick-frozen fillets", "sampling and sorting",
   "labelling", "packing", "chilling", "freezing", "deep-freezing", "defrosting",
   "glazing", "thawing", "separation"]

/-- Art. 4(3): thirteen minimal operations. -/
theorem minimal_count : minimalOperations.length = 13 := rfl

/-- Art. 4(4), points (a) to (l): the processing operations that qualify notwithstanding
    paragraph 3. -/
def permittedProcessing : List String :=
  ["dicing", "cutting into rings and cutting into strips", "filleting",
   "production of flaps", "cutting of frozen blocks",
   "splitting of frozen interleaved fillet and cephalopod blocks", "slicing",
   "treatment by packaging gases",
   "dividing the frozen product or heat treatment to remove internal waste material",
   "pasteurisation", "cleaning", "modified atmosphere packaging"]

/-- Art. 4(4): twelve qualifying operations. -/
theorem permitted_count : permittedProcessing.length = 12 := rfl

/-- Art. 4(4)(k): cleaning can qualify notwithstanding its place in the minimal operations
    of paragraph 3, under the conditions the text attaches to fish roe, shrimps and specific
    processing codes. -/
theorem cleaning_permitted : permittedProcessing.contains "cleaning" = true := by decide

/-- Art. 4: the conditions under which a product can use a quota. -/
structure QuotaConditions where
  /-- Art. 4(1): intended for human consumption. -/
  forHumanConsumption : Bool
  /-- Art. 4(2): processing carried out at retail or catering level. -/
  retailOrCatering : Bool
  /-- Art. 4(3): intended solely for minimal operations. -/
  solelyMinimal : Bool
  /-- Art. 4(4): intended for a qualifying processing operation. -/
  permittedProcessingOp : Bool
  /-- Art. 4(5): originating from Russia or Belarus. -/
  russiaOrBelarusOrigin : Bool
  deriving DecidableEq, Repr

/-- Art. 4: a quota is available only for human consumption, outside retail and catering,
    for products not of Russian or Belarus origin, and with minimal operations only when a
    qualifying processing operation is also intended. -/
def quotaAvailable (p : QuotaConditions) : Bool :=
  p.forHumanConsumption && !p.retailOrCatering && !p.russiaOrBelarusOrigin &&
    (!p.solelyMinimal || p.permittedProcessingOp)

/-- Art. 4(1): a fully qualifying product gets the quota rate. -/
theorem available_full : quotaAvailable ⟨true, false, false, false, false⟩ = true := rfl

/-- Art. 4(1): not for human consumption means no quota. -/
theorem not_available_not_food :
    quotaAvailable ⟨false, false, false, false, false⟩ = false := rfl

/-- Art. 4(2): processing at retail or catering level loses the quota. -/
theorem not_available_retail :
    quotaAvailable ⟨true, true, false, false, false⟩ = false := rfl

/-- Art. 4(5): Russian or Belarusian origin loses the quota. -/
theorem not_available_russia :
    quotaAvailable ⟨true, false, false, false, true⟩ = false := rfl

/-- Art. 4(3): solely minimal operations lose the quota. -/
theorem not_available_minimal :
    quotaAvailable ⟨true, false, true, false, false⟩ = false := rfl

/-- Art. 4(4): a qualifying processing operation wins notwithstanding paragraph 3. -/
theorem available_notwithstanding :
    quotaAvailable ⟨true, false, true, true, false⟩ = true := rfl

/-! ## The Annex quotas as data -/

/-- Annex: the quota rows as (Order number, annual amount in tonnes, duty in basis
    points). -/
def quotas : List (String × Nat × Nat) :=
[
  ("09.2503", 7500, 0),
  ("09.2504", 10000, 500),
  ("09.2505", 5000, 750),
  ("09.2508", 75000, 0),
  ("09.2746", 1500, 0),
  ("09.2748", 5700, 0),
  ("09.2750", 1200, 0),
  ("09.2759", 110000, 0),
  ("09.2760", 10000, 0),
  ("09.2761", 17500, 0),
  ("09.2762", 200, 0),
  ("09.2765", 2000, 0),
  ("09.2770", 1500, 0),
  ("09.2772", 60000, 0),
  ("09.2774", 40000, 0),
  ("09.2776", 45000, 0),
  ("09.2777", 340000, 0),
  ("09.2778", 10000, 0),
  ("09.2785", 20000, 0),
  ("09.2786", 5000, 0),
  ("09.2790", 35000, 0),
  ("09.2794", 4500, 0),
  ("09.2798", 2000, 0),
  ("09.2800", 4000, 0),
  ("09.2802", 48000, 0),
  ("09.2804", 2500, 0),
  ("09.2821", 1000, 0),
  ("09.2822", 10000, 0),
  ("09.2824", 3500, 0),
  ("09.2826", 16000, 0),
  ("09.2515", 10000, 0)]

/-- Annex: 31 rows. -/
theorem quota_count : quotas.length = 31 := rfl

/-- Annex: the annual volume of an Order number and its duty. -/
def quotaOf (order : String) : Option (Nat × Nat) :=
  quotas.find? (·.1 == order) |>.map (·.2)

/-- Annex: the Alaska pollack quota, 340 000 tonnes at 0 %. -/
theorem pollack : quotaOf "09.2777" = some (340000, 0) := by decide

/-- Annex: the rock lobster quota, 200 tonnes at 0 %. -/
theorem lobster : quotaOf "09.2762" = some (200, 0) := by decide

/-- Annex: an Order number outside the table has no quota. -/
theorem no_quota : quotaOf "09.9999" = none := by decide

/-- Annex: the total annual volume, 903 600 tonnes. -/
theorem total_volume : (quotas.map (·.2.1)).sum = 903600 := by decide

/-- Annex: only the trout and chub mackerel rows carry a positive duty. -/
theorem nonzero_duties :
    (quotas.filter (·.2.2 != 0)) = [("09.2504", 10000, 500), ("09.2505", 5000, 750)] := by
  decide

/-- Annex: the 5 % duty of Order 09.2504 in basis points. -/
theorem trout_duty : (quotaOf "09.2504").map (·.2) = some 500 := by decide

/-- Annex: the 7,5 % duty of Order 09.2505 in basis points. -/
theorem mackerel_duty : (quotaOf "09.2505").map (·.2) = some 750 := by decide

/-- Annex: the quota period, per Regulation 2026/2446, from 1 January 2024 to
    31 December 2027. -/
def quotaPeriodStart : Date := ⟨2024, 1, 1⟩

/-- Annex: the end of the quota period. -/
def quotaPeriodEndDate : Date := ⟨2027, 12, 31⟩

/-- Annex: whether a day is inside the quota period. -/
def inQuotaPeriod (d : Date) : Bool :=
  decide (quotaPeriodStart.toDays ≤ d.toDays) && decide (d.toDays ≤ quotaPeriodEndDate.toDays)

/-- Annex: a day in 2026 is inside the period. -/
theorem inside_2026 : inQuotaPeriod ⟨2026, 6, 1⟩ = true := by decide

/-- Annex: 2023 is before the period. -/
theorem outside_2023 : inQuotaPeriod ⟨2023, 12, 31⟩ = false := by decide

/-- Annex: 2028 is after the period. -/
theorem after_2027 : inQuotaPeriod ⟨2028, 1, 1⟩ = false := by decide

/-! ## Entry into force and application (Art. 6) -/

/-- Art. 6: publication in the Official Journal on 6 December 2023. -/
def published : Date := ⟨2023, 12, 6⟩

/-- Art. 6: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 6: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 6: the Regulation entered into force on 26 December 2023. -/
theorem entry_eq : entryDate = ⟨2023, 12, 26⟩ := by decide

/-- Art. 6: the Regulation applies from 1 January 2024, matching the start of the quota
    period. -/
theorem application_start : quotaPeriodStart = ⟨2024, 1, 1⟩ := rfl

/-- Art. 6: the application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < quotaPeriodStart.toDays := by decide

/-- Art. 6: Regulation 2026/2446 extended the application to 31 December 2027, matching
    the end of the quota period. -/
theorem application_end : quotaPeriodEndDate = ⟨2027, 12, 31⟩ := rfl

end EuLaw.Customs.FisheryTrq
