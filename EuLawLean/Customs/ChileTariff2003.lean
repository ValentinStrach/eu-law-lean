import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 312/2003: tariff provisions of the Chile Agreement

Source: Council Regulation (EC) No 312/2003 of 18 February 2003 implementing for the Community
the tariff provisions laid down in the Agreement establishing an association between the
European Community and its Member States, of the one part, and the Republic of Chile, of the
other part, OJ L 46, 20.2.2003, p. 1,
<https://eur-lex.europa.eu/eli/reg/2003/312/oj>, consolidated version 02003R0312-20130701,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/02003R0312-20130701>) on
18 December 2026.

Checked figures and rules:
* Art. 1(1): the MFN duty excludes duties set within a tariff quota; the final preferential
  rate is rounded down to the first decimal point.
* Art. 1(2): a calculated rate of 1 % or less (ad valorem) or EUR 2 or less per individual euro
  amount (specific) is a full exemption.
* Art. 1(3): the reduction applies to minimum and maximum duties, with the EP and SP categories
  limited to the ad valorem duty.
* Art. 2(1) and (2): annual tariff quotas for products originating in Chile, with the duties
  reduced as a percentage of the duties applied outside the quotas.
* Art. 2(3): quotas opened for 12-month periods from 1 January, the 2003 volume reduced by the
  twelfths corresponding to the months before entry into force (except the quota of Art. 4(2)).
* Art. 2(4): a quota ends when the preferential duty is eliminated.
* Art. 3: annual increases of 10 % for order numbers 09.1921 to 09.1923 and 09.4181, and 5 %
  for 09.1924 to 09.1930 from 2004, and for 09.1941 from 2005.
* Art. 4: the quotas except 09.4181 are managed under Arts. 308a to 308c of Regulation 2454/93;
  the Commission lays down the rules for 09.4181.
* Art. 5 and Art. 6: amendments by the Customs Code Committee procedure, the opinion period set
  at three months (Art. 6(2)).
* Art. 7: surveillance of products released with preferential rates.
* Art. 8: entry into force on the third day following publication, applying from the provisional
  application of the Agreement.

Assumptions and readings:
* Percentages are in basis points (1 % is 100), EUR amounts in cents (EUR 2 is 200), rates in
  thousandths of a percent before rounding to tenths.
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period; the OJ of 20 February
  2003 being a Thursday, the third day is a Sunday, so the period ends on Monday 24 February
  2003.
* The Annex quota table is not modelled beyond its use in the management rules.
-/

namespace EuLaw.Customs.ChileTariff2003

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: rates and the exemption -/

/-- Art. 1(1)(b): rounding down to the first decimal point, a rate in thousandths of a percent
giving tenths. -/
def toTenths (thousandths : Nat) : Nat :=
  thousandths / 100

theorem rounding_never_increases (x : Nat) : toTenths x ≤ x :=
  Nat.div_le_self x 100

theorem rounding_example : toTenths 537 = 5 := by decide

/-- Art. 1(2)(a): an ad valorem rate of 1 % or less is a full exemption, in basis points. -/
def fullExemptionAdValorem (bp : Nat) : Bool :=
  decide (bp ≤ 100)

theorem one_percent_exempt : fullExemptionAdValorem 100 = true := by decide

theorem above_one_percent_not_exempt : fullExemptionAdValorem 101 = false := by decide

/-- Art. 1(2)(b): a specific duty of EUR 2 or less is a full exemption, in cents. -/
def fullExemptionSpecific (cents : Nat) : Bool :=
  decide (cents ≤ 200)

theorem two_euros_exempt : fullExemptionSpecific 200 = true := by decide

theorem above_two_euros_not_exempt : fullExemptionSpecific 201 = false := by decide

/-! ## Art. 2: the twelfths of 2003 -/

/-- Art. 2(3): the annual quota volume reduced by the elapsed twelfths. -/
def reducedVolume (annualVol twelfthsElapsed : Nat) : Nat :=
  annualVol * (12 - twelfthsElapsed) / 12

theorem no_reduction_at_start : reducedVolume 1200 0 = 1200 := by decide

theorem half_year : reducedVolume 1200 6 = 600 := by decide

theorem full_reduction : reducedVolume 1200 12 = 0 := by decide

/-- Art. 2(3): the later the entry into force, the smaller the 2003 volume. -/
theorem reduction_monotone (annualVol t1 t2 : Nat) (h : t1 ≤ t2) :
    reducedVolume annualVol t2 ≤ reducedVolume annualVol t1 :=
  Nat.div_le_div_right (Nat.mul_le_mul_left annualVol (Nat.sub_le_sub_left h 12))

/-! ## Art. 3: the annual increases -/

/-- Art. 3(1): order numbers whose quotas grow by 10 % a year. -/
def tenPercentOrders : List String := ["09.1921", "09.1922", "09.1923", "09.4181"]

/-- Art. 3(2): order numbers whose quotas grow by 5 % a year from 2004. -/
def fivePercentOrders : List String :=
  ["09.1924", "09.1925", "09.1926", "09.1927", "09.1928", "09.1929", "09.1930"]

/-- Art. 3(3): the order number whose quota grows by 5 % from 2005. -/
def fivePercentFrom2005Orders : List String := ["09.1941"]

theorem tenPercentOrders_count : tenPercentOrders.length = 4 := rfl

theorem fivePercentOrders_count : fivePercentOrders.length = 7 := rfl

theorem tenPercentOrders_distinct : tenPercentOrders.eraseDups.length = 4 := by decide

theorem fivePercentOrders_distinct : fivePercentOrders.eraseDups.length = 7 := by decide

/-- The 10 % increase, in basis points. -/
def tenPercentBp : Nat := 1000

/-- The 5 % increase, in basis points. -/
def fivePercentBp : Nat := 500

theorem five_less_than_ten : fivePercentBp < tenPercentBp := by decide

/-! ## Art. 4: management -/

/-- Art. 4(1): all quotas except order number 09.4181 are managed under Regulation 2454/93.
-/
def managedUnderCustomsCode (orderNo : String) : Bool :=
  orderNo != "09.4181"

theorem exception_not_managed_under_customs_code :
    managedUnderCustomsCode "09.4181" = false := by decide

theorem other_quota_managed : managedUnderCustomsCode "09.1921" = true := by decide

/-! ## Art. 6: the committee -/

/-- Art. 6(2): the opinion period of the Customs Code Committee, three months, as a Reg 1182/71
period. -/
def committeeOpinionDeadline (consulted : Date) : Nat :=
  periodEnd [] consulted (.months 3)

/-- Art. 6(2): the period never ends before three months. -/
theorem committee_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ committeeOpinionDeadline d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, committeeOpinionDeadline] using h

/-! ## Art. 8: entry into force -/

/-- Publication date, from the OJ reference ("L 046, 20/02/2003"). -/
def publicationDate : Date := ⟨2003, 2, 20⟩

/-- Art. 8: entry into force on the third day following publication. -/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 8: the period never ends before three days after publication. -/
theorem entry_not_before_third_day :
    publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

end EuLaw.Customs.ChileTariff2003
