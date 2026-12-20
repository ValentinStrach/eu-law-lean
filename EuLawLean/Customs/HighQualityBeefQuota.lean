import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous quota for imports of high-quality beef:
Council Regulation (EC) No 1149/2002

Source: Council Regulation (EC) No 1149/2002 of 27 June 2002 opening an autonomous quota
for imports of high-quality beef, OJ L 170, 29.6.2002, p. 13, ELI
<http://data.europa.eu/eli/reg/2002/1149/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1(1): an annual quota of 1 000 tonnes of product weight of high-quality beef of
  positions 0201 30 00 and 0202 30 90.
* Art. 1(2): the applicable duty is 20 % ad valorem.
* Art. 1(3): the quota year runs from 1 July to 30 June.
* Art. 2: the detailed rules, under Art. 43 of Regulation 1254/1999, subject the use of the
  quota to a certificate of authenticity guaranteeing the type and origin of the products.
* Art. 3: entry into force on the day of publication, 29 June 2002.

Assumptions: the quota in tonnes of product weight, the duty in basis points. Not
modelled: the detailed implementing rules of Art. 2.
-/

namespace EuLaw.Customs.HighQualityBeefQuota

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quota (Art. 1) -/

/-- The annual quota, 1 000 tonnes. -/
def quotaT : Nat := 1000

/-- The same in kilograms, 1 000 000. -/
theorem quota_kg : quotaT * 1000 = 1000000 := rfl

/-- The two CN positions covered. -/
def cnPositions : List String := ["0201 30 00", "0202 30 90"]

/-- Two positions. -/
theorem positions_count : cnPositions.length = 2 := rfl

/-- They are distinct. -/
theorem positions_distinct : cnPositions.eraseDups.length = 2 := by decide

/-- The applicable duty, 20 % ad valorem in basis points. -/
def dutyBp : Nat := 2000

/-- Twenty per cent. -/
theorem duty_20 : dutyBp = 20 * 100 := rfl

/-- A product is covered when it falls under one of the two positions and is high-quality
    beef. -/
def covered (positionListed highQuality : Bool) : Bool :=
  positionListed && highQuality

/-- A listed high-quality beef is covered. -/
theorem covered_all : covered true true = true := rfl

/-- Without the quality, not covered. -/
theorem not_covered_quality (p : Bool) : covered p false = false := by
  cases p <;> rfl

/-! ## The quota year (Art. 1(3)) -/

/-- The start of the quota year, 1 July. -/
def quotaYearStart : Date := ⟨2002, 7, 1⟩

/-- Its end, 30 June of the following year. -/
def quotaYearEnd : Date := ⟨2003, 6, 30⟩

/-- The year is ordered. -/
theorem quota_year_ordered : quotaYearStart.toDays < quotaYearEnd.toDays := by decide

/-- Twelve months after the start is 1 July of the next year. -/
theorem twelve_months : quotaYearStart.addMonths 12 = ⟨2003, 7, 1⟩ := by decide

/-- And the last day is the day before. -/
theorem last_day : quotaYearEnd.addDays 1 = ⟨2003, 7, 1⟩ := by decide

/-- The year crosses the calendar boundary, ending in the next calendar year. -/
theorem crosses_year : quotaYearStart.year < quotaYearEnd.year := by decide

/-! ## Certificate of authenticity (Art. 2) -/

/-- The use of the quota needs the certificate of authenticity (Art. 2). -/
def mayUse (certificate : Bool) : Bool :=
  certificate

/-- With the certificate. -/
theorem may_use : mayUse true = true := rfl

/-- Without it, no. -/
theorem no_certificate : mayUse false = false := rfl

/-- The management procedure is that of Art. 43 of Regulation 1254/1999. -/
def procedureArticle : String := "Article 43 of Regulation 1254/1999"

/-- As stated. -/
theorem procedure_eq : procedureArticle = "Article 43 of Regulation 1254/1999" := rfl

/-! ## Entry into force (Art. 3) -/

/-- Published on 29 June 2002 (OJ L 170). -/
def publishedOn : Date := ⟨2002, 6, 29⟩

/-- Art. 3: entry on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry is the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The first quota year begins after the entry into force. -/
theorem quota_year_after_entry : publishedOn.toDays < quotaYearStart.toDays := by decide

/-- Two days after. -/
theorem two_days : quotaYearStart.toDays - publishedOn.toDays = 2 := by decide

end EuLaw.Customs.HighQualityBeefQuota
