import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 3476/73: exchange of letters with Norway

Source: Regulation (EEC) No 3476/73 of the Council of 3 December 1973 approving the exchange of
letters rectifying Article 3 of Protocol No 1 to the Agreement between the European Economic
Community and the Kingdom of Norway, OJ L 357, 28.12.1973, p. 1, ELI
<http://data.europa.eu/eli/reg/1973/3476/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31973R3476>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 2: entry into force on the third day following publication of 28 December 1973.

## Provisions modelled

* Art. 1: approval of the exchange of letters with Norway, with the rectified article as data,
  and the oddity that the Regulation was adopted on 3 December 1973, eighteen days before the
  letters of 21 December 1973 it approves, proved as a theorem of the dates.
* Art. 2: the third day following publication as a Regulation 1182/71 period, proved to end on
  Tuesday 1 January 1974, the second working day after the Friday publication being later than
  the third calendar day, and bounded below by three days.

## Assumptions and readings

* The annexed letters and the Protocol's tariff contents are not modelled.
-/

namespace EuLaw.ExternalRelations.NorwayExchangeLetters

open EuLaw.Time

/-! ## Art. 1: approval and its dates -/

/-- The Regulation is dated 3 December 1973 (OJ L 357 of 28 December 1973). -/
def adoptionDate : Date := ⟨1973, 12, 3⟩

/-- The exchange of letters it approves is dated 21 December 1973. -/
def lettersDate : Date := ⟨1973, 12, 21⟩

/-- The Regulation predates the letters it approves. -/
theorem adoption_before_letters : adoptionDate < lettersDate := by decide

/-- The eighteen days between the two dates. -/
theorem eighteen_days : lettersDate.toDays - adoptionDate.toDays = 18 := by decide

/-- The rectified article is Art. 3 of Protocol No 1. -/
def rectifiedArticle : Nat := 3

/-- It is a real article number. -/
theorem rectified_positive : 0 < rectifiedArticle := by decide

/-! ## Art. 2: entry into force -/

/-- OJ L 357 of 28 December 1973. -/
def publication : Date := ⟨1973, 12, 28⟩

/-- Art. 2: the third day following publication, as a Regulation 1182/71 period (holidays are
    a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 3)

/-- With no holidays, the second working day rule of Art. 3(5) puts the deadline on Tuesday
    1 January 1974, one day after the third calendar day (Monday 31 December 1973). -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨1974, 1, 1⟩ : Date).toDays := by
  decide

/-- The deadline never falls before three days after publication. -/
theorem three_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 3

end EuLaw.ExternalRelations.NorwayExchangeLetters
