import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Socio-structural provisions for agriculture in the Canary Islands:
Council Regulation (EEC) No 2915/86

Source: Council Regulation (EEC) No 2915/86 of 16 September 1986 laying down
socio-structural provisions applicable to agriculture in the Canary Islands, OJ L 272,
24.9.1986, p. 4, ELI <http://data.europa.eu/eli/reg/1986/2915/oj>, consolidated version of
25 October 1988 (`01986R2915-19881025`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): five common measures apply to the Canary Islands (Regulations 797/85 on
  structures, 355/77 on processing and marketing, 1360/78 on producer groups, 1096/88 on
  cessation of farming, and Arts 13, 14 and 36 of Regulation 1035/72 on fruit and
  vegetables).
* Art. 1(2): the processing and marketing measure of Regulation 355/77 does not apply to
  fishery products.
* Art. 2: entry into force on the third day following publication (24 September 1986, so
  27 September 1986), application from 1 January 1986, so retroactively.

Assumptions: none. Not modelled: the content of the five common measures, which remain
governed by their own acts.
-/

namespace EuLaw.Agriculture.CanaryIslandsAgriculturalMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The measures applied (Art. 1) -/

/-- The five common measures applied to the Canary Islands. -/
def appliedMeasures : List String :=
  ["Regulation 797/85", "Regulation 355/77", "Regulation 1360/78", "Regulation 1096/88",
   "Regulation 1035/72, Articles 13, 14 and 36"]

/-- Five measures. -/
theorem measures_count : appliedMeasures.length = 5 := rfl

/-- They are distinct. -/
theorem measures_distinct : appliedMeasures.eraseDups.length = 5 := by decide

/-- The three articles of Regulation 1035/72 cited. -/
def fruitArticles : List Nat := [13, 14, 36]

/-- Three of them. -/
theorem fruit_articles_count : fruitArticles.length = 3 := rfl

/-- The processing measure does not apply to fishery products (Art. 1(2)). -/
def processingApplies (fisheryProduct : Bool) : Bool :=
  !fisheryProduct

/-- Fishery products are excluded. -/
theorem fishery_excluded : processingApplies true = false := rfl

/-- Other products are covered. -/
theorem other_covered : processingApplies false = true := rfl

/-! ## Entry into force (Art. 2) -/

/-- Published on 24 September 1986 (OJ L 272). -/
def publishedOn : Date := ⟨1986, 9, 24⟩

/-- Art. 2: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 27 September 1986. -/
theorem inForceOn_eq : inForceOn = ⟨1986, 9, 27⟩ := by decide

/-- Art. 2: application from 1 January 1986. -/
def appliesFrom : Date := ⟨1986, 1, 1⟩

/-- The application precedes publication: retroactive effect.
    -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By more than 250 days.
    -/
theorem retroactive_span : 250 < publishedOn.toDays - appliesFrom.toDays := by decide

end EuLaw.Agriculture.CanaryIslandsAgriculturalMeasures
