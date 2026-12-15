import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Apportionment of WTO tariff rate quotas after the withdrawal of the United Kingdom:
Regulation (EU) 2019/216

Source: Regulation (EU) 2019/216 of the European Parliament and of the Council of 30 January
2019 on the apportionment of tariff rate quotas included in the WTO schedule of the Union
following the withdrawal of the United Kingdom from the Union, and amending Council Regulation
(EC) No 32/2000, OJ L 38, 8.2.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/216/oj>,
consolidated version 02019R0216-20220204 (Regulation 2022/111 and corrigenda C1 and C2),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the methodology: (a) the Union's usage share of imports, in percentages, over a
  recent representative three-year period; (b) applied to the entire scheduled quota volume;
  (c) for quotas with no observed trade, the usage share of another quota with the exact same
  product definition or of the corresponding tariff lines outside the quota.
* Art. 1(2): the Union's portion is set out for the agricultural quotas in Part A of the Annex
  and for the fisheries, industrial and processed agricultural products in Parts B and C.
* Art. 2: delegated acts under Art. 3 amend Parts A and C for agreements under Art. XXVIII of
  GATT 1994 and pertinent information received.
* Art. 3: delegation of power for five years from 9 February 2019, a report nine months before
  the end, tacit extension unless opposed not later than three months before the end,
  revocation effective the day after publication, expert consultation under the Agreement of
  13 April 2016, simultaneous notification, objection within two months extended once by two
  months.
* Art. 4: implementing acts adjust the quota volumes of Regulation (EC) No 847/2006 in line
  with Part C, under the examination procedure.
* Art. 5: the Customs Code Committee of Art. 285(1) of Regulation 952/2013 assists under the
  examination procedure.
* Art. 6: Regulation (EC) No 32/2000 is amended by inserting Articles 10a and 10b (Art. 6(1))
  and by replacing its Annex I (Art. 6(2)).
* Art. 7: entry into force on the day following publication (OJ of 8 February 2019, so
  9 February 2019); Arts. 1(2) and 6(2) apply only from the day Regulation 32/2000 ceases to
  apply to and in the United Kingdom (its withdrawal from the Union), the other articles from
  entry into force.

Assumptions:
- Shares are in basis points; the Annex quota numbers themselves are data that changes with
  delegated acts and are not modelled.
- The day Regulation 32/2000 ceased to apply to the United Kingdom is the withdrawal day,
  1 February 2020, under the Withdrawal Agreement.
-/

namespace EuLaw.Customs.TrqApportionment

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The methodology (Art. 1) -/

/-- Art. 1(1)(a): the representative period of the usage share is three years. -/
def representativePeriodYears : Nat := 3

/-- Art. 1(1)(a) and (b): the Union's share of a quota is its usage share of imports applied
    to the entire scheduled volume, in basis points of the volume. -/
def unionShare (quotaVolume shareBp : Nat) : Nat := quotaVolume * shareBp / 10000

/-- Art. 1(1)(b): the full volume at a usage share of 100 %. -/
theorem full_share (quota : Nat) : unionShare quota 10000 = quota := by
  unfold unionShare
  exact Nat.mul_div_cancel quota (by decide)

/-- Art. 1(1)(b): a usage share of zero yields an empty Union portion. -/
theorem zero_share (quota : Nat) : unionShare quota 0 = 0 := by
  unfold unionShare
  simp

/-- Art. 1(1)(b): the Union's portion never exceeds the scheduled volume for a share within
    100 %, bounded with exact unit arithmetic. -/
theorem share_le (h : shareBp ≤ 10000) : unionShare quotaVolume shareBp ≤ quotaVolume := by
  unfold unionShare
  apply Nat.div_le_of_le_mul
  calc quotaVolume * shareBp = shareBp * quotaVolume := Nat.mul_comm _ _
    _ ≤ 10000 * quotaVolume := Nat.mul_le_mul_right (k := quotaVolume) h

/-- Art. 1(1)(c): the two fallback sources for a quota with no observed trade, in the order of
    the text. -/
inductive FallbackSource where
  /-- Another tariff rate quota with the exact same product definition. -/
  | sameProductQuota
  /-- The corresponding tariff lines outside the quota. -/
  | tariffLinesOutside
  deriving DecidableEq, Repr

/-- Art. 1(1)(c): two fallbacks. -/
def fallbackSources : List FallbackSource := [.sameProductQuota, .tariffLinesOutside]

/-- Art. 1(1)(c): two fallbacks. -/
theorem fallback_count : fallbackSources.length = 2 := rfl

/-- Art. 1(1)(c): the same-product quota comes first. -/
theorem same_product_first : fallbackSources[0]? = some .sameProductQuota := rfl

/-- Art. 1(2): the three parts of the Annex. -/
inductive AnnexPart where
  /-- Part A: agricultural products. -/
  | partA
  /-- Part B: fisheries, industrial and certain processed agricultural products for the Union
      portion. -/
  | partB
  /-- Part C: industrial products, used to adjust Regulation 847/2006. -/
  | partC
  deriving DecidableEq, Repr

/-- Art. 1(2): the three Annex parts. -/
def annexParts : List AnnexPart := [.partA, .partB, .partC]

/-- Art. 1(2): three parts. -/
theorem annex_part_count : annexParts.length = 3 := rfl

/-! ## Delegated and implementing acts (Arts. 2 to 5) -/

/-- Art. 3(2): the delegation of power is conferred for five years from 9 February 2019. -/
def delegationFrom : Date := ⟨2019, 2, 9⟩

/-- Art. 3(2): five years per delegation period. -/
def delegationYears : Nat := 5

/-- Art. 3(2): the report on the delegation comes nine months before the end of a period. -/
def reportBeforeEndMonths : Nat := 9

/-- Art. 3(2): the tacit extension fails only on an opposition not later than three months
    before the period's end. -/
def oppositionBeforeEndMonths : Nat := 3

/-- Art. 3(6): the objection period of two months, extended once by two months. -/
def objectionMonths : Nat := 2

/-- Art. 3(6): at most four months of scrutiny. -/
def objectionMaxMonths : Nat := objectionMonths * 2

/-- Art. 3(6): the extended objection period is four months. -/
theorem objection_max : objectionMaxMonths = 4 := rfl

/-- Art. 3(3): a revocation takes effect the day following the publication of the decision,
    without affecting the delegated acts already in force. -/
def revocationEffective (publication : Date) : Date := publication.addDays 1

/-- Art. 3(3): a revocation published on 1 March 2021 takes effect on 2 March 2021. -/
theorem revocation_next_day : revocationEffective ⟨2021, 3, 1⟩ = ⟨2021, 3, 2⟩ := by decide

/-- Art. 4: the volumes of the tariff rate quotas managed by Regulation (EC) No 847/2006 are
    adjusted in line with Part C of the Annex. -/
def adjustedRegulation : String := "847/2006"

/-- Art. 4: the adjustment follows the examination procedure of Art. 5(2). -/
inductive Procedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Art. 5(2): the procedure used for the implementing acts of Art. 4. -/
def art4Procedure : Procedure := .examination

/-- Art. 5(2): the procedure is examination, not advisory. -/
theorem examination_used : art4Procedure ≠ .advisory := by decide

/-! ## Amendment of Regulation 32/2000 (Art. 6) -/

/-- Art. 6(1): the two Articles inserted into Regulation (EC) No 32/2000. -/
def insertedArticles : List String := ["10a", "10b"]

/-- Art. 6(1): two inserted Articles. -/
theorem inserted_count : insertedArticles.length = 2 := rfl

/-- Art. 6(1): Article 10a carries the delegation, Article 10b the delegation conditions. -/
theorem inserteda_first : insertedArticles[0]? = some "10a" := rfl

/-! ## Entry into force and application (Art. 7) -/

/-- Art. 7(1): publication in the OJ on 8 February 2019. -/
def published : Date := ⟨2019, 2, 8⟩

/-- Art. 7(1): entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 7(1): entry into force is the day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 7(1): entry into force on 9 February 2019, the day the delegation starts. -/
theorem entry_eq : entryDate = ⟨2019, 2, 9⟩ := by decide

/-- The date from which Regulation (EC) No 32/2000 ceased to apply to and in the United
    Kingdom: the withdrawal day, 1 February 2020. -/
def ukWithdrawalDay : Date := ⟨2020, 2, 1⟩

/-- Art. 7(1) and (2): Arts. 1(2) and 6(2) apply from the withdrawal day, the other articles
    from entry into force. -/
def appliesFrom (deferred : Bool) : Date :=
  if deferred then ukWithdrawalDay else entryDate

/-- Art. 7(2): a deferred article applies from 1 February 2020. -/
theorem deferred_2020 : appliesFrom true = ⟨2020, 2, 1⟩ := by decide

/-- Art. 7(3): the other articles apply from entry into force. -/
theorem ordinary_2019 : appliesFrom false = ⟨2019, 2, 9⟩ := by decide

/-- Art. 7: the deferred application of Arts. 1(2) and 6(2) follows entry into force. -/
theorem deferred_later : entryDate.toDays < (appliesFrom true).toDays := by
  decide

end EuLaw.Customs.TrqApportionment
