import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Statistics.EuropeanStatistics
import EuLawLean.Statistics.NACE

/-!
# Regulation (EC) No 2150/2002 on waste statistics

Regulation (EC) No 2150/2002 of the European Parliament and of the Council of 25 November 2002
on waste statistics (OJ L 332, 9.12.2002, p. 1), ELI <http://data.europa.eu/eli/reg/2002/2150/oj>.

Version used: consolidated text 02002R2150-20260101 (1 January 2026), retrieved from CELLAR,
which includes:

* M1, Commission Regulation (EC) No 574/2004 (Annexes I and III) and M2, Commission Regulation
  (EC) No 783/2005 (Annex II): amendments to the original annexes, superseded by M5.
* M3, Regulation (EC) No 1893/2006 (NACE Rev. 2), Art. 15.
* M4, Regulation (EC) No 221/2009: Arts. 1(5), 3(1), 4(3), 5(4), 6, 7 and 8(3) aligned on the
  regulatory procedure with scrutiny.
* M5, Commission Regulation (EU) No 849/2010 (OJ L 253, 28.9.2010, p. 2): Annexes I, II and III
  replaced (its Art. 1; EWC-Stat Version 4, NACE Rev. 2, first reference year of the revision
  2010). Its text
  was read on CELLAR (CELEX 32010R0849) for the NACE Rev. 2 list of Annex I, Section 8.
* M6, Commission Regulation (EU) 2025/447 (OJ L, 2025/447, 10.3.2025): Annex I, Sections 1(1) and
  8 and Annex II, Section 1(1) expressed in NACE Rev. 2.1 (Sections A to V, class 46.87). Its
  Art. 8(1), read on CELLAR (CELEX 32025R0447) because it is not consolidated, applies its Art. 1
  "from 1 January 2026, as regards data transmissions ... for reference periods that start on or
  after that date", that is from reference year 2026; this matches Art. 2(2)(b) of Delegated
  Regulation 2023/137 (`NACE.Domain.waste`).

No amending act is recorded after 2025/447, so the version used is the one in force on
11 December 2026. No judgment of the Court of Justice is linked to the act by CELLAR. Pending
proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1) to (3): statistics on generation (Annex I) and on recovery and disposal (Annex II);
  radioactive waste excluded; import and export only after the pilot studies of Art. 5.
* Art. 2: hazardous and non-hazardous waste are complementary (points (g), (h)); capacities are
  measured in tonnes per annum or gigajoules (incineration, (k)), tonnes per annum (recycling,
  (l), other disposal, (n)) and remaining cubic metres at the end of the reference year
  (landfills, (m)); a facility requires a permit or registration (point (f)).
* Art. 3(1): data by surveys, administrative sources, statistical estimation, or a combination.
* Art. 3(2): enterprises of fewer than 10 employees are excluded from surveys unless they
  contribute significantly to waste generation; Art. 3(4): consistently with the coverage
  objectives of Section 7(1) of the Annexes.
* Art. 3(5): results, confidential data included, transmitted to Eurostat within the period of
  the Annexes; Art. 3(6): confidentiality under the Union rules (now Regulation 223/2009).
* Art. 4(1): transitional derogations from Section 5 of the Annexes, at most two years after entry
  into force (services, Annex II) or three years (agriculture, fisheries); Art. 4(2): only for the
  first reference year; Art. 4(3): pilot studies, financed up to 100 %.
* Art. 5(1) to (5): import and export pilot studies, financed up to 100 %, conducted at the latest
  within three years after entry into force.
* Art. 6(1): implementing measures by the regulatory procedure (Art. 7(2)), including exemptions
  (Art. 6(1)(a)) and the transmission format within two years (Art. 6(1)(b)); Art. 6(2): measures
  amending non-essential elements by the regulatory procedure with scrutiny (Art. 7(3)).
* Art. 7: the Statistical Programme Committee (now the ESS Committee); period of Art. 5(6) of
  Decision 1999/468 set at three months; drafts also sent to the waste committee (Art. 7(4)).
* Art. 8(1): Commission report within five years after entry into force, then every three years;
  Art. 8(2), (3): proposal on overlapping reporting and pilot study report within two years.
* Art. 9: in force on the twentieth day following publication: 29 December 2002.
* Annex I, Section 1: all NACE activities (Sections A to V), households, waste from recovery and
  disposal; waste recycled on site excluded. Section 2: the 51 EWC-Stat Version 4 aggregates
  (21 hazardous, 30 non-hazardous). Section 3: quantities per category and item; population
  served by mixed household waste collection. Section 4: tonnes of wet waste, except four sludge
  and dredging categories in tonnes of dry matter (7 items); percentage of population.
  Section 5: first reference year the second calendar year after entry into force (2004); first
  reference year of the revision 2010; every second year. Section 6: within 18 months of the end
  of the reference year. Section 7: coverage per item and quality report. Section 8: 19 items
  (18 NACE groupings and households); local units or kind-of-activity units.
* Annex II, Section 1: facilities running an operation of Section 8(2), on-site recycling only
  excluded. Section 3: five characteristics (quantities treated, number and capacity of landfills
  and closed landfills by hazardous, non-hazardous and inert, at national level; number and
  capacity of facilities at NUTS 2). Sections 4 to 7 as in Annex I. Section 8(2): six items of
  operations (R1; D10; R2 to R11; backfilling; D1, D5, D12; D2 to D4, D6, D7).

## Differences from figures commonly quoted

* The 18-month transmission period is in Section 6 of Annexes I and II, not in Art. 3 (Art. 3(5)
  refers to the Annexes).
* There are no delegated acts: Arts. 1(5), 3(1), 4(3), 5(4), 6(2) and Section 7(1) of the Annexes
  still use the regulatory procedure with scrutiny (Art. 7(3), Art. 5a of Decision 1999/468);
  Regulation 2025/447 itself was adopted under Art. 6(2). The effect of those references after
  the repeal of Decision 1999/468 by Regulation 182/2011 is not modelled.
* The text sets no size threshold for recovery and disposal facilities: the only size rule is
  Art. 3(2) (fewer than 10 employees, for surveys), plus the exclusion of on-site recycling.

## Assumptions

* Section 6 periods are computed under Art. 3(2)(c) of Regulation 1182/71 from 31 December of the
  reference year: 30 June two years later (`transmissionDeadline`). As in `NationalAccounts`, that
  calendar date is the deadline; `transmissionLastDay` also gives the Art. 3(4) extension to the
  next working day, if it is taken to apply.
* "This Regulation" in Section 5(1) of the replaced Annexes is read as Regulation 2150/2002
  (entry into force 29 December 2002), so the first reference year is 2004.
* Art. 4(1) names items of the original 2002 Annexes ("Item 16 (Services activities)", "Items 1
  (Agriculture, hunting and forestry) and 2 (Fisheries)"); in the Annex in force item 16 is
  construction and item 2 mining. The derogations are modelled by subject, not by item number,
  and are spent (first reference year 2004 only).
* Art. 4(1) bounds the transitional period; a derogation is read as lawful if requested, for the
  first reference year, and not running beyond the end of its period.
* Annex II, Section 3, item 5 excludes "items 3 and 5"; item 3 is read as covering 3a and 3b.
* "Section 2(1)" of Annex I (cited in Section 3 and Art. 6(1)(a)) is read as the list of Section 2,
  which is not numbered.
* Backfilling (item 3b) has no R code in Section 8(2); it is modelled as an operation of its own.
* Annex I, Section 8(1.1): an activity is located by its four-digit NACE class; item 18 is the
  class "Wholesale of waste and scrap" (46.77 in NACE Rev. 2, 46.87 in Rev. 2.1); every other
  class takes the item of its division. `itemOfClass` checks that the division exists, not the
  class (membership in `NACE.classes21` is checked separately in the tests).
* Art. 3(6): the "existing Community provisions governing statistical confidentiality" are now
  Arts. 20 to 26 of Regulation 223/2009 (`EuropeanStatistics.allowed`); the transmission to
  Eurostat is an ESS transmission under its Art. 21(1).
* The minimum coverage of Section 7(1) and the quality conditions of Art. 3(1) are set by
  Commission measures not read here; they are parameters.

## Not modelled

Annex III (the table of equivalence between EWC-Stat and the list of waste, Art. 1(4), (5)); the
import and export statistics of Art. 1(3)(c) beyond their condition; the lists of the first
Annexes (reference years 2004 to 2008); the content of the Commission measures adopted under
Arts. 3, 6 and Section 7.
-/

namespace EuLaw.Statistics.WasteStatistics

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Entry into force (Art. 9) -/

/-- Art. 9: publication in the Official Journal (OJ L 332, 9.12.2002, p. 1). -/
def published : Date := ⟨2002, 12, 9⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 9: the Regulation entered into force on 29 December 2002. -/
theorem inForce_eq : inForce = ⟨2002, 12, 29⟩ := by decide

/-! ## Reference years (Section 5 of Annexes I and II) -/

/-- Annexes I and II, Section 5(1): the first reference year is the second calendar year
    following the entry into force of the Regulation. -/
def firstReferenceYear : Nat := inForce.year + 2

/-- Annexes I and II, Section 5(1): the first reference year is 2004. -/
theorem firstReferenceYear_eq : firstReferenceYear = 2004 := by decide

/-- Annexes I and II, Section 5(2): first reference year of the revised Annexes (Regulation
    849/2010). -/
def revisionFirstYear : Nat := 2010

/-- Annexes I and II, Section 5(3): data are furnished for every second year after the first
    reference year. -/
def isReferenceYear (y : Nat) : Bool :=
  decide (firstReferenceYear ≤ y) && (y - firstReferenceYear) % 2 == 0

/-- Section 5(1), (3): the reference years are the even years from 2004. -/
theorem isReferenceYear_iff (y : Nat) : isReferenceYear y = true ↔ 2004 ≤ y ∧ y % 2 = 0 := by
  unfold isReferenceYear
  rw [firstReferenceYear_eq]
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  constructor <;> intro h <;> omega

/-- Section 5(2), (3): the first reference year of the revision is itself a reference year. -/
theorem revision_is_reference_year : isReferenceYear revisionFirstYear = true := by decide

/-- Section 5(3): two consecutive calendar years are never both reference years. -/
theorem not_consecutive (y : Nat) :
    ¬ (isReferenceYear y = true ∧ isReferenceYear (y + 1) = true) := by
  rw [isReferenceYear_iff, isReferenceYear_iff]
  omega

/-- Annexes I and II as applicable to a reference year. -/
inductive Edition where
  /-- Annexes as replaced by Regulation 849/2010 (NACE Rev. 2): reference years 2010 to 2024. -/
  | ed2010
  /-- Annexes as amended by Regulation 2025/447 (NACE Rev. 2.1): its Art. 8(1), reference
      periods starting on or after 1 January 2026. -/
  | ed2026
  deriving DecidableEq, Repr

/-- Art. 8(1) of Regulation 2025/447: first day of the reference periods to which the NACE
    Rev. 2.1 lists apply. -/
def rev21From : Date := ⟨2026, 1, 1⟩

/-- Art. 8(1) of Regulation 2025/447 agrees with Art. 2(2)(b) of Delegated Regulation 2023/137
    for waste statistics. -/
theorem rev21From_matches_nace :
    NACE.Domain.trigger .waste = .referencePeriodFrom rev21From := rfl

/-- Annexes I and II, Section 5(2), and Art. 8(1) of Regulation 2025/447: the edition of the
    lists for a reference year (`none` before 2010: the first Annexes are not modelled). -/
def editionFor (y : Nat) : Option Edition :=
  if y < revisionFirstYear then none
  else if y < rev21From.year then some .ed2010
  else some .ed2026

/-- Art. 8(1) of Regulation 2025/447: reference year 2024, transmitted in 2026, still uses the
    NACE Rev. 2 lists; reference year 2026 the Rev. 2.1 lists. -/
theorem edition_2024_2026 :
    editionFor 2024 = some .ed2010 ∧ editionFor 2026 = some .ed2026 := by decide

/-! ## Transmission (Section 6 of Annexes I and II, Art. 3(5)) -/

/-- Section 6: the end of reference year `y`. -/
def yearEnd (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Annexes I and II, Section 6, with Art. 3(5): results are transmitted within 18 months of the
    end of the reference year (Art. 3(2)(c) of Regulation 1182/71: the last day of the shorter
    month). -/
def transmissionDeadline (y : Nat) : Date := (yearEnd y).addMonths 18

/-- Section 6: the deadline is 30 June of the second year after the reference year. -/
theorem transmissionDeadline_eq (y : Nat) : transmissionDeadline y = ⟨y + 2, 6, 30⟩ := by
  have h1 : (y * 12 + (12 - 1) + 18) / 12 = y + 2 := by omega
  have h2 : (y * 12 + (12 - 1) + 18) % 12 + 1 = 6 := by omega
  simp only [transmissionDeadline, yearEnd, Date.addMonths, h1, h2]
  simp [daysInMonth]

/-- Helper for Section 6: 30 June is a valid date. -/
theorem june30_valid (y : Nat) (hy : 1 ≤ y) : Date.Valid ⟨y, 6, 30⟩ := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Helper for Section 6: 31 December is a valid date. -/
theorem yearEnd_valid (y : Nat) (hy : 1 ≤ y) : (yearEnd y).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [yearEnd, daysInMonth]

/-- Section 6: the deadline falls after the end of the reference year. -/
theorem yearEnd_lt_deadline (y : Nat) (hy : 1 ≤ y) :
    (yearEnd y).toDays < (transmissionDeadline y).toDays := by
  rw [transmissionDeadline_eq]
  apply Date.toDays_lt_of_key_lt (yearEnd_valid y hy) (june30_valid (y + 2) (by omega))
  simp only [yearEnd, Date.key]
  omega

/-- Annexes I and II, Sections 5(3) and 6: the deadline for a reference year comes before the
    deadline for the next reference year. -/
theorem deadline_lt_next (y : Nat) (hy : 1 ≤ y) :
    (transmissionDeadline y).toDays < (transmissionDeadline (y + 2)).toDays := by
  rw [transmissionDeadline_eq, transmissionDeadline_eq]
  apply Date.toDays_lt_of_key_lt (june30_valid (y + 2) (by omega)) (june30_valid (y + 4) (by omega))
  simp only [Date.key]
  omega

/-- Section 6: the results for a reference year are due before the end of the next reference
    year. -/
theorem deadline_before_next_yearEnd (y : Nat) (hy : 1 ≤ y) :
    (transmissionDeadline y).toDays < (yearEnd (y + 2)).toDays := by
  rw [transmissionDeadline_eq]
  apply Date.toDays_lt_of_key_lt (june30_valid (y + 2) (by omega)) (yearEnd_valid (y + 2) (by omega))
  simp only [yearEnd, Date.key]
  omega

/-- Section 6 read with Art. 3(4) of Regulation 1182/71 (see Assumptions): day number of the last
    day for transmission, moved to the next working day. -/
def transmissionLastDay (hol : List Date) (y : Nat) : Nat :=
  periodEnd hol (yearEnd y) (.months 18)

/-- Section 6: the extension never brings the last day before the calendar deadline. -/
theorem deadline_le_lastDay (hol : List Date) (y : Nat) :
    (transmissionDeadline y).toDays ≤ transmissionLastDay hol y :=
  lastDay_le_periodEnd hol (yearEnd y) (.months 18)

/-! ## Annex I, Section 8: the items of economic activities -/

/-- Annex I, Section 8(1.1): the class "Wholesale of waste and scrap" (item 18) in the NACE
    version of each edition. -/
def Edition.wasteScrapClass : Edition → Nat
  | .ed2010 => 4677
  | .ed2026 => 4687

/-- Annex I, Section 1(1) and 8(1.1): whether a two-digit division exists in the NACE version of
    the edition (Rev. 2 for 2010, Rev. 2.1 for 2026). -/
def Edition.divisionExists (e : Edition) (d : Nat) : Bool :=
  match e with
  | .ed2010 => (NACE.sectionOf2 d).isSome
  | .ed2026 => (NACE.sectionOf21 d).isSome

/-- Annex I, Section 8(1.1): the item (1 to 17) of a NACE division: 1 Section A, 2 Section B,
    3 divisions 10 to 12, 4 13 to 15, 5 16, 6 17 and 18, 7 19, 8 20 to 22, 9 23, 10 24 and 25,
    11 26 to 30, 12 31 to 33, 13 Section D, 14 divisions 36, 37 and 39, 15 division 38,
    16 Section F, 17 service activities (Sections G to U in Rev. 2, G to V in Rev. 2.1). -/
def itemOfDivision (e : Edition) (d : Nat) : Option Nat :=
  if !e.divisionExists d then none
  else if d ≤ 3 then some 1
  else if d ≤ 9 then some 2
  else if d ≤ 12 then some 3
  else if d ≤ 15 then some 4
  else if d = 16 then some 5
  else if d ≤ 18 then some 6
  else if d = 19 then some 7
  else if d ≤ 22 then some 8
  else if d = 23 then some 9
  else if d ≤ 25 then some 10
  else if d ≤ 30 then some 11
  else if d ≤ 33 then some 12
  else if d = 35 then some 13
  else if d = 38 then some 15
  else if d ≤ 39 then some 14
  else if d ≤ 43 then some 16
  else some 17

/-- Annex I, Section 8(1.1): the item of a four-digit NACE class (item 18 for wholesale of waste
    and scrap, otherwise the item of its division). -/
def itemOfClass (e : Edition) (c : Nat) : Option Nat :=
  if c = e.wasteScrapClass then some 18 else itemOfDivision e (c / 100)

/-- Annex I, Section 8(1.2): the households item. -/
def householdsItem : Nat := 19

/-- Annex I, Section 8(1.1): service sections of NACE Rev. 2.1 (item 17: Sections G to V). -/
def isServiceSection21 : NACE.Section21 → Bool
  | .A | .B | .C | .D | .E | .F => false
  | _ => true

/-- Annex I, Section 8(1.1) as replaced by Regulation 849/2010: service sections of NACE Rev. 2
    (item 17: Sections G to U). -/
def isServiceSection2 : NACE.Section2 → Bool
  | .A | .B | .C | .D | .E | .F => false
  | _ => true

/-- Annex I, Section 1(1): Sections A to V cover all economic activities; every division of NACE
    Rev. 2.1 falls in an item. -/
theorem every_division21_has_item :
    NACE.divisions21.all (fun d => (itemOfDivision .ed2026 d).isSome) = true := by decide

/-- Annex I, Section 1(1) (as replaced by Regulation 849/2010): every NACE Rev. 2 division falls
    in an item. -/
theorem every_division2_has_item :
    NACE.divisions2.all (fun d => (itemOfDivision .ed2010 d).isSome) = true := by decide

/-- Annex I, Section 8(1.1): item 17 is exactly the service sections (Rev. 2.1). -/
theorem item17_services21 :
    NACE.divisions21.all (fun d =>
      (itemOfDivision .ed2026 d == some 17) ==
        ((NACE.sectionOf21 d).map isServiceSection21 == some true)) = true := by decide

/-- Annex I, Section 8(1.1) (Regulation 849/2010): item 17 is exactly the service sections
    (Rev. 2, including division 45). -/
theorem item17_services2 :
    NACE.divisions2.all (fun d =>
      (itemOfDivision .ed2010 d == some 17) ==
        ((NACE.sectionOf2 d).map isServiceSection2 == some true)) = true := by decide

/-- Annex I, Section 8(1.1): every item 1 to 17 contains at least one Rev. 2.1 division. -/
theorem every_item_used :
    (List.range' 1 17).all (fun i =>
      NACE.divisions21.any (fun d => itemOfDivision .ed2026 d == some i)) = true := by decide

/-- Annex I, Section 8(1.1): the items do not follow the order of divisions (division 38 is
    item 15, division 39 item 14). -/
theorem items_not_monotone :
    itemOfDivision .ed2026 38 = some 15 ∧ itemOfDivision .ed2026 39 = some 14 := by decide

/-- Annex I, Section 8(1.1): division 45 (motor vehicle trade) is item 17 under NACE Rev. 2 and
    does not exist in Rev. 2.1. -/
theorem division45 :
    itemOfDivision .ed2010 45 = some 17 ∧ itemOfDivision .ed2026 45 = none := by decide

/-- Annex I, Section 8(1.1): the waste and scrap class is a class of NACE Rev. 2.1. -/
theorem wasteScrap_in_nace21 : NACE.classes21.contains 4687 = true := by decide

/-! ## Annex I, Section 2: waste categories -/

/-- Annex I, Section 2: an aggregate of EWC-Stat Version 4 with its hazard flag. -/
structure Category where
  /-- Item number, 1 to 51. -/
  item : Nat
  /-- The EWC-Stat codes aggregated. -/
  codes : String
  /-- Description. -/
  description : String
  /-- Art. 2(g), (h): hazardous (true) or non-hazardous (false). -/
  hazardous : Bool
  deriving DecidableEq, Repr

/-- Annex I, Section 2: the 51 waste categories (Annex II, Section 2 uses the same list). -/
def categories : List Category := [
  ⟨1, "01.1", "Spent solvents", true⟩,
  ⟨2, "01.2", "Acid, alkaline or saline wastes", false⟩,
  ⟨3, "01.2", "Acid, alkaline or saline wastes", true⟩,
  ⟨4, "01.3", "Used oils", true⟩,
  ⟨5, "01.4, 02, 03.1", "Chemical wastes", false⟩,
  ⟨6, "01.4, 02, 03.1", "Chemical wastes", true⟩,
  ⟨7, "03.2", "Industrial effluent sludges", false⟩,
  ⟨8, "03.2", "Industrial effluent sludges", true⟩,
  ⟨9, "03.3", "Sludges and liquid wastes from waste treatment", false⟩,
  ⟨10, "03.3", "Sludges and liquid wastes from waste treatment", true⟩,
  ⟨11, "05", "Health care and biological wastes", false⟩,
  ⟨12, "05", "Health care and biological wastes", true⟩,
  ⟨13, "06.1", "Metallic wastes, ferrous", false⟩,
  ⟨14, "06.2", "Metallic wastes, non-ferrous", false⟩,
  ⟨15, "06.3", "Metallic wastes, mixed ferrous and non-ferrous", false⟩,
  ⟨16, "07.1", "Glass wastes", false⟩,
  ⟨17, "07.1", "Glass wastes", true⟩,
  ⟨18, "07.2", "Paper and cardboard wastes", false⟩,
  ⟨19, "07.3", "Rubber wastes", false⟩,
  ⟨20, "07.4", "Plastic wastes", false⟩,
  ⟨21, "07.5", "Wood wastes", false⟩,
  ⟨22, "07.5", "Wood wastes", true⟩,
  ⟨23, "07.6", "Textile wastes", false⟩,
  ⟨24, "07.7", "Waste containing PCB", true⟩,
  ⟨25, "08 (excl. 08.1, 08.41)",
    "Discarded equipment (excluding discarded vehicles, batteries and accumulators wastes)", false⟩,
  ⟨26, "08 (excl. 08.1, 08.41)",
    "Discarded equipment (excluding discarded vehicles, batteries and accumulators wastes)", true⟩,
  ⟨27, "08.1", "Discarded vehicles", false⟩,
  ⟨28, "08.1", "Discarded vehicles", true⟩,
  ⟨29, "08.41", "Batteries and accumulators wastes", false⟩,
  ⟨30, "08.41", "Batteries and accumulators wastes", true⟩,
  ⟨31, "09.1", "Animal and mixed food waste", false⟩,
  ⟨32, "09.2", "Vegetal wastes", false⟩,
  ⟨33, "09.3", "Animal faeces, urine and manure", false⟩,
  ⟨34, "10.1", "Household and similar wastes", false⟩,
  ⟨35, "10.2", "Mixed and undifferentiated materials", false⟩,
  ⟨36, "10.2", "Mixed and undifferentiated materials", true⟩,
  ⟨37, "10.3", "Sorting residues", false⟩,
  ⟨38, "10.3", "Sorting residues", true⟩,
  ⟨39, "11", "Common sludges", false⟩,
  ⟨40, "12.1", "Mineral waste from construction and demolition", false⟩,
  ⟨41, "12.1", "Mineral waste from construction and demolition", true⟩,
  ⟨42, "12.2, 12.3, 12.5", "Other mineral wastes", false⟩,
  ⟨43, "12.2, 12.3, 12.5", "Other mineral wastes", true⟩,
  ⟨44, "12.4", "Combustion wastes", false⟩,
  ⟨45, "12.4", "Combustion wastes", true⟩,
  ⟨46, "12.6", "Soils", false⟩,
  ⟨47, "12.6", "Soils", true⟩,
  ⟨48, "12.7", "Dredging spoils", false⟩,
  ⟨49, "12.7", "Dredging spoils", true⟩,
  ⟨50, "12.8, 13", "Mineral wastes from waste treatment and stabilised wastes", false⟩,
  ⟨51, "12.8, 13", "Mineral wastes from waste treatment and stabilised wastes", true⟩
]

/-- Annex I, Section 2: 51 categories. -/
theorem categories_length : categories.length = 51 := rfl

/-- Annex I, Section 2: the items are numbered 1 to 51 in order. -/
theorem categories_numbered : categories.map (·.item) = List.range' 1 51 := rfl

/-- Annex I, Section 2, with Art. 2(g), (h): 21 hazardous and 30 non-hazardous categories. -/
theorem hazardous_count :
    (categories.filter (·.hazardous)).length = 21 ∧
    (categories.filter (fun c => !c.hazardous)).length = 30 := by decide

/-- Art. 2(h): non-hazardous waste is waste that is not hazardous. -/
def nonHazardous (hazardous : Bool) : Bool := !hazardous

/-- Art. 2(g), (h): every waste is hazardous or non-hazardous, never both. -/
theorem hazard_exclusive (h : Bool) : (h || nonHazardous h) = true ∧ (h && nonHazardous h) = false := by
  cases h <;> decide

/-- Annex I, Section 4(1) and Annex II, Section 4: the reporting units. -/
inductive ReportingUnit where
  /-- One tonne of (normal) wet waste. -/
  | tonneWet
  /-- One tonne of dry matter. -/
  | tonneDryMatter
  /-- Annex I, Section 4(2): percentage of the population served. -/
  | percentPopulation
  deriving DecidableEq, Repr

/-- Annex I, Section 4(1): the categories reported in dry matter: industrial effluent sludges
    (03.2), sludges and liquid waste from waste treatment (03.3), common sludges (11) and dredging
    spoils (12.7). -/
def dryMatterCodes : List String := ["03.2", "03.3", "11", "12.7"]

/-- Annex I, Section 4(1) and Annex II, Section 4: the reporting unit of a category. -/
def Category.unit (c : Category) : ReportingUnit :=
  if dryMatterCodes.contains c.codes then .tonneDryMatter else .tonneWet

/-- Annex I, Section 3: the characteristics of waste generation. -/
inductive GenCharacteristic where
  /-- Section 3(1): quantity of waste of a category (Section 2) generated by an item (Section 8). -/
  | quantity (category item : Nat)
  /-- Section 3(2): population served by a collection scheme for mixed household and similar
      waste. -/
  | populationServed
  deriving DecidableEq, Repr

/-- Annex I, Section 4: the unit of a characteristic (`none` for an unknown category). -/
def GenCharacteristic.unit : GenCharacteristic → Option ReportingUnit
  | .quantity cat _ => (categories.find? (·.item == cat)).map Category.unit
  | .populationServed => some .percentPopulation

/-- Annex I, Sections 3(1) and 8: the cells of the generation table, one per category and per
    item (18 activity items and households). -/
def generationCells : List (Nat × Nat) :=
  (List.range' 1 51).flatMap (fun c => (List.range' 1 19).map (fun i => (c, i)))

/-! ## Annex I, Section 1: coverage -/

/-- Annex I, Section 1: who generated a quantity of waste. -/
inductive Generator where
  /-- Section 1(1): an economic activity, by its four-digit NACE class. -/
  | activity (naceClass : Nat)
  /-- Section 1(1)(a): households. -/
  | household
  deriving DecidableEq, Repr

/-- Annex I, Section 8(1): the item of a generator. -/
def Generator.item (e : Edition) : Generator → Option Nat
  | .activity c => itemOfClass e c
  | .household => some householdsItem

/-- Art. 1(2) and Annex I, Section 1: a quantity of waste generated. -/
structure Arising where
  /-- Art. 1(2): radioactive waste, excluded. -/
  radioactive : Bool := false
  /-- Annex I, Section 1(2): recycled on the site where it was generated, excluded. -/
  recycledOnSite : Bool := false
  /-- Section 1(1)(b): waste arising from recovery or disposal operations (covered). -/
  fromTreatment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2) and Annex I, Section 1: the quantity is covered by the generation statistics. -/
def Arising.covered (a : Arising) : Bool := !a.radioactive && !a.recycledOnSite

/-- Annex I, Section 1(1)(b): waste from treatment operations is covered like any other. -/
theorem fromTreatment_irrelevant (a : Arising) :
    ({ a with fromTreatment := true } : Arising).covered = a.covered := rfl

/-- Annex I, Section 8(2): statistical units for economic activities (Regulation 696/93). -/
inductive StatUnit where
  /-- Local unit. -/
  | localUnit
  /-- Kind-of-activity unit. -/
  | kindOfActivityUnit
  deriving DecidableEq, Repr

/-! ## Annex II: recovery and disposal -/

/-- Annex II, Section 8(2): the items of operations. -/
inductive OpItem where
  /-- Item 1: R1, use principally as a fuel or other means to generate energy. -/
  | i1
  /-- Item 2: D10, incineration on land. -/
  | i2
  /-- Item 3a: R2 to R11, recovery other than energy recovery. -/
  | i3a
  /-- Item 3b: backfilling. -/
  | i3b
  /-- Item 4: D1, D5, D12 (landfill and permanent storage). -/
  | i4
  /-- Item 5: D2, D3, D4, D6, D7 (other disposal). -/
  | i5
  deriving DecidableEq, Repr

/-- Annex II, Section 8(2): all items in order. -/
def OpItem.all : List OpItem := [.i1, .i2, .i3a, .i3b, .i4, .i5]

/-- Annex II, Section 8(2): the three headings. -/
inductive OpGroup where
  /-- Incineration (items 1 and 2). -/
  | incineration
  /-- Recovery operations, excluding energy recovery (items 3a and 3b). -/
  | recovery
  /-- Disposal operations (items 4 and 5). -/
  | disposal
  deriving DecidableEq, Repr

/-- Annex II, Section 8(2): the heading of an item. -/
def OpItem.group : OpItem → OpGroup
  | .i1 | .i2 => .incineration
  | .i3a | .i3b => .recovery
  | .i4 | .i5 => .disposal

/-- Annex II, Section 8(2) and Art. 2(d), (e): an operation of Annexes I and II to Directive
    2008/98/EC (R and D codes), or backfilling. -/
inductive Operation where
  /-- Recovery operation R`n`. -/
  | R (n : Nat)
  /-- Disposal operation D`n`. -/
  | D (n : Nat)
  /-- Backfilling (item 3b). -/
  | backfilling
  deriving DecidableEq, Repr

/-- Annex II, Section 8(2): the item of an operation (`none` if the operation is not listed). -/
def Operation.item : Operation → Option OpItem
  | .R n => if n = 1 then some .i1 else if 2 ≤ n ∧ n ≤ 11 then some .i3a else none
  | .D n =>
      if n = 10 then some .i2
      else if n = 1 ∨ n = 5 ∨ n = 12 then some .i4
      else if n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 6 ∨ n = 7 then some .i5
      else none
  | .backfilling => some .i3b

/-- Annex II, Section 8(2): R12, R13 and D8, D9, D11, D13 to D15 are not listed. -/
theorem unlisted_operations :
    [12, 13].all (fun n => (Operation.R n).item == none) = true ∧
    [8, 9, 11, 13, 14, 15].all (fun n => (Operation.D n).item == none) = true := by decide

/-- Annex II, Section 8(2): a recovery operation is never classed as disposal. -/
theorem R_not_disposal (n : Nat) : (Operation.R n).item.map OpItem.group ≠ some .disposal := by
  simp only [Operation.item]
  split
  · simp [OpItem.group]
  · split <;> simp [OpItem.group]

/-- Annex II, Section 8(2): a disposal operation is never classed as recovery. -/
theorem D_not_recovery (n : Nat) : (Operation.D n).item.map OpItem.group ≠ some .recovery := by
  simp only [Operation.item]
  split
  · simp [OpItem.group]
  · split
    · simp [OpItem.group]
    · split <;> simp [OpItem.group]

/-- Art. 2(f) and Annex II, Section 1: a recovery or disposal facility. -/
structure Facility where
  /-- The operations it runs. -/
  operations : List Operation
  /-- Art. 2(f): it requires a permit or registration. -/
  permitOrRegistration : Bool := true
  /-- Annex II, Section 1(2): its treatment is limited to recycling on the site of generation. -/
  onSiteRecyclingOnly : Bool := false
  deriving DecidableEq, Repr

/-- Annex II, Section 1: the facility is covered if it runs an operation of Section 8(2) and does
    not only recycle on site (no size threshold). -/
def Facility.covered (f : Facility) : Bool :=
  f.permitOrRegistration && !f.onSiteRecyclingOnly && f.operations.any (fun o => o.item.isSome)

/-- Annex II, Section 1: adding an operation never takes a facility out of the statistics. -/
theorem covered_mono (f : Facility) (o : Operation) (h : f.covered = true) :
    ({ f with operations := o :: f.operations } : Facility).covered = true := by
  simp only [Facility.covered, Bool.and_eq_true, Bool.not_eq_true', List.any_cons,
    Bool.or_eq_true] at h ⊢
  exact ⟨h.1, Or.inr h.2⟩

/-- Annex II, Section 3: regional level of a characteristic. -/
inductive RegionalLevel where
  /-- National. -/
  | national
  /-- NUTS 2. -/
  | nuts2
  deriving DecidableEq, Repr

/-- Annex II, Section 3: the characteristics of recovery and disposal. -/
inductive TreatCharacteristic where
  /-- Item 1: quantities treated per category and operation, on-site recycling excluded. -/
  | quantityTreated
  /-- Item 2: number and capacity of facilities for item 4 of Section 8(2). -/
  | landfillNumberCapacity
  /-- Item 3: number of facilities for item 4 closed since the last reference year. -/
  | landfillsClosed
  /-- Item 4: number of facilities, excluding item 5 of Section 8(2). -/
  | facilityNumber
  /-- Item 5: capacity of facilities, excluding items 3 and 5 of Section 8(2). -/
  | facilityCapacity
  deriving DecidableEq, Repr

/-- Annex II, Section 3: the regional level of each characteristic. -/
def TreatCharacteristic.level : TreatCharacteristic → RegionalLevel
  | .quantityTreated | .landfillNumberCapacity | .landfillsClosed => .national
  | .facilityNumber | .facilityCapacity => .nuts2

/-- Annex II, Section 3: the operation items for which a characteristic is compiled. -/
def TreatCharacteristic.appliesTo : TreatCharacteristic → OpItem → Bool
  | .quantityTreated, _ => true
  | .landfillNumberCapacity, o => o == .i4
  | .landfillsClosed, o => o == .i4
  | .facilityNumber, o => o != .i5
  | .facilityCapacity, o => !(o == .i3a || o == .i3b || o == .i5)

/-- Annex II, Section 3, items 2 and 3: breakdown of landfills. -/
inductive LandfillClass where
  /-- For hazardous waste. -/
  | hazardous
  /-- For non-hazardous waste. -/
  | nonHazardous
  /-- For inert waste. -/
  | inert
  deriving DecidableEq, Repr

/-- Annex II, Section 3: items 2 and 3 are broken down by landfill class. -/
def TreatCharacteristic.byLandfillClass : TreatCharacteristic → Bool
  | .landfillNumberCapacity | .landfillsClosed => true
  | _ => false

/-- Art. 2(k) to (n): the unit of capacity of a facility. -/
inductive CapacityUnit where
  /-- Art. 2(k): incineration, maximum capacity in tonnes per annum or gigajoules. -/
  | tonnesPerYearOrGJ
  /-- Art. 2(l), (n): recycling or other disposal, tonnes per annum. -/
  | tonnesPerYear
  /-- Art. 2(m): landfills, remaining capacity at the end of the reference year, cubic metres. -/
  | cubicMetresRemaining
  deriving DecidableEq, Repr

/-- Art. 2(k) to (n): the capacity unit of an operation item. -/
def OpItem.capacityUnit : OpItem → CapacityUnit
  | .i1 | .i2 => .tonnesPerYearOrGJ
  | .i3a | .i3b | .i5 => .tonnesPerYear
  | .i4 => .cubicMetresRemaining

/-- Annex II, Section 3, item 5: capacity is reported only for incineration (items 1, 2) and
    landfills (item 4). -/
theorem capacity_items :
    OpItem.all.filter TreatCharacteristic.facilityCapacity.appliesTo = [.i1, .i2, .i4] := by decide

/-- Art. 2(l), (n) with Annex II, Section 3: the tonnes-per-annum capacities of recycling and
    other disposal facilities are defined but no longer reported. -/
theorem capacity_reported_units (o : OpItem)
    (h : TreatCharacteristic.facilityCapacity.appliesTo o = true) :
    o.capacityUnit ≠ .tonnesPerYear := by
  cases o <;> simp_all [TreatCharacteristic.appliesTo, OpItem.capacityUnit]

/-- Annex II, Section 3: the landfill characteristics are national, the facility counts NUTS 2. -/
theorem landfill_national (c : TreatCharacteristic) (h : c.byLandfillClass = true) :
    c.level = .national := by
  cases c <;> simp_all [TreatCharacteristic.byLandfillClass, TreatCharacteristic.level]

/-! ## Data collection (Art. 3) -/

/-- Art. 3(1): the means of acquiring data. -/
inductive Source where
  /-- Surveys. -/
  | survey
  /-- Administrative or other sources, such as reporting obligations under waste legislation. -/
  | administrative
  /-- Statistical estimation on samples or waste-related estimators. -/
  | estimation
  deriving DecidableEq, Repr

/-- Art. 3(1): one of the means, or a combination of them. -/
def sourcesOk (l : List Source) : Bool := !l.isEmpty

/-- Art. 3(2): an enterprise is in the surveys unless it has fewer than 10 employees and does not
    contribute significantly to the generation of waste. -/
def inSurvey (employees : Nat) (significantContributor : Bool) : Bool :=
  decide (10 ≤ employees) || significantContributor

/-- Art. 3(2): an enterprise of fewer than 10 employees that is not a significant contributor is
    excluded. -/
theorem small_excluded (e : Nat) (h : e < 10) : inSurvey e false = false := by
  simp [inSurvey]
  omega

/-- Art. 3(2): an enterprise in the survey stays in it with more employees. -/
theorem inSurvey_mono (e e' : Nat) (s : Bool) (hle : e ≤ e') (h : inSurvey e s = true) :
    inSurvey e' s = true := by
  simp only [inSurvey, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | h
  · exact Or.inl (by omega)
  · exact Or.inr h

/-- Art. 3(2): a significant contributor is surveyed whatever its size. -/
theorem significant_included (e : Nat) : inSurvey e true = true := by simp [inSurvey]

/-- Art. 3(4) and Section 7(1) of Annexes I and II: the exclusion is consistent with the coverage
    objectives if the coverage (basis points) reaches the minimum set by the Commission. -/
def coverageMet (minimumBp coverageBp : Nat) : Bool := decide (minimumBp ≤ coverageBp)

/-- Section 7(1): coverage reports per item: every item meets the minimum. -/
def allCoverageMet (minimumBp : Nat) (coverage : List Nat) : Bool :=
  coverage.all (coverageMet minimumBp)

/-- Section 7(1): raising the minimum never makes more reports compliant. -/
theorem coverageMet_antitone (a b c : Nat) (hab : a ≤ b) (h : coverageMet b c = true) :
    coverageMet a c = true := by
  simp only [coverageMet, decide_eq_true_eq] at h ⊢
  omega

/-- Annex I, Section 7(2) and Section 8(2): contents of the quality report on generation. -/
structure QualityReport where
  /-- Section 7(2): degree of precision of the data. -/
  precision : Bool
  /-- Section 7(2): estimations, aggregations or exclusions and their effect. -/
  methodsDescribed : Bool
  /-- Section 8(2): effect of the chosen statistical unit on the NACE groupings. -/
  statUnitEffect : Bool
  deriving DecidableEq, Repr

/-- Annex I, Sections 7(2) and 8(2): the quality report is complete. -/
def QualityReport.complete (q : QualityReport) : Bool :=
  q.precision && q.methodsDescribed && q.statUnitEffect

/-! ## Confidentiality (Art. 3(5), (6)) -/

/-- Art. 3(5), (6): the transmission of results to Eurostat, confidential data included, as a
    transmission between ESS authorities (Art. 21(1) of Regulation 223/2009), necessary for the
    statistics required by this Regulation. -/
def transmissionRequest (i : EuropeanStatistics.Identifiability) : EuropeanStatistics.Request :=
  { channel := .essTransmission, identifiability := i, necessary := true }

/-- Art. 3(5): the transmission is allowed whatever the identifiability of the data. -/
theorem transmission_allowed (i : EuropeanStatistics.Identifiability) :
    EuropeanStatistics.allowed (transmissionRequest i) = true := by
  cases i <;> decide

/-- Art. 3(6) with Art. 20(3) of Regulation 223/2009: Eurostat publishing a figure identifying a
    single facility, without its agreement or a legislative act. -/
def singleFacilityRelease : EuropeanStatistics.Request :=
  { channel := .release, identifiability := .direct, atEurostat := true }

/-- Art. 3(6): the obligation to transmit does not allow the release of identifying data. -/
theorem singleFacilityRelease_blocked :
    EuropeanStatistics.allowed singleFacilityRelease = false := by decide

/-! ## Transitional derogations and pilot studies (Arts. 4 and 5) -/

/-- Art. 4(1): the subjects for which derogations could be granted (items of the original
    Annexes). -/
inductive DerogationSubject where
  /-- Art. 4(1)(a): services activities (Annex I) and Section 8(2) of Annex II. -/
  | servicesAndTreatment
  /-- Art. 4(1)(b): agriculture, hunting and forestry, and fisheries. -/
  | agricultureFisheries
  deriving DecidableEq, Repr

/-- Art. 4(1)(a), (b): maximum length of the transitional period, in years. -/
def DerogationSubject.years : DerogationSubject → Nat
  | .servicesAndTreatment => 2
  | .agricultureFisheries => 3

/-- Art. 4(1): the end of the transitional period. -/
def DerogationSubject.periodEnd (s : DerogationSubject) : Date :=
  inForce.addMonths (12 * s.years)

/-- Art. 4(1), (2): a derogation from Section 5 is lawful if requested by the Member State, for
    the data of the first reference year, and not running beyond the transitional period. -/
def derogationLawful (s : DerogationSubject) (requested : Bool) (dataYear : Nat) (untilDate : Date) :
    Bool :=
  requested && dataYear == firstReferenceYear && decide (untilDate ≤ s.periodEnd)

/-- Art. 4(2): no derogation for a later reference year. -/
theorem derogation_first_year_only (s : DerogationSubject) (r : Bool) (y : Nat) (u : Date)
    (h : derogationLawful s r y u = true) : y = 2004 := by
  simp only [derogationLawful, Bool.and_eq_true, beq_iff_eq] at h
  rw [← firstReferenceYear_eq]
  exact h.1.2

/-- Art. 4(1): the transitional periods ended on 29 December 2004 and 29 December 2005. -/
theorem derogation_periods :
    DerogationSubject.servicesAndTreatment.periodEnd = ⟨2004, 12, 29⟩ ∧
    DerogationSubject.agricultureFisheries.periodEnd = ⟨2005, 12, 29⟩ := by
  simp only [DerogationSubject.periodEnd, inForce_eq]
  decide

/-- Arts. 4(3) and 5: the pilot study programmes. -/
inductive PilotStudy where
  /-- Art. 4(3): waste from agriculture, hunting, forestry and fisheries. -/
  | agricultureFisheries
  /-- Art. 5(1): import and export of waste. -/
  | importExport
  deriving DecidableEq, Repr

/-- Arts. 4(3), second subparagraph, and 5(3): the Commission finances up to 100 % of the costs
    (share in basis points). -/
def pilotFundingOk (_ : PilotStudy) (shareBp : Nat) : Bool := decide (shareBp ≤ 10000)

/-- Art. 5(5): the import and export pilot studies are conducted at the latest within three years
    after entry into force. -/
def importExportPilotDeadline : Date := inForce.addMonths 36

/-- Art. 5(5): 29 December 2005. -/
theorem importExportPilotDeadline_eq : importExportPilotDeadline = ⟨2005, 12, 29⟩ := by
  simp only [importExportPilotDeadline, inForce_eq]
  decide

/-- Art. 1(3)(c) and Art. 5(4): statistics on import and export are compiled only after the pilot
    studies and the implementing measures adopted on their conclusions. -/
def importExportCovered (pilotsConcluded measuresAdopted : Bool) : Bool :=
  pilotsConcluded && measuresAdopted

/-! ## Measures and committee (Arts. 6 and 7) -/

/-- Art. 7(2), (3): the comitology procedures. -/
inductive Procedure where
  /-- Art. 7(2): regulatory procedure (Arts. 5 and 7 of Decision 1999/468). -/
  | regulatory
  /-- Art. 7(3): regulatory procedure with scrutiny (Art. 5a(1) to (4) and Art. 7). -/
  | regulatoryWithScrutiny
  deriving DecidableEq, Repr

/-- Arts. 1(5), 3(1), 4, 5(4), 6 and 8(3): the Commission measures foreseen by the Regulation. -/
inductive Measure where
  /-- Art. 1(5): table of equivalence with the list of waste. -/
  | equivalenceTable
  /-- Art. 3(1): quality and accuracy conditions. -/
  | qualityConditions
  /-- Art. 4(1): transitional derogations. -/
  | derogation
  /-- Art. 4(3) and Art. 6(2)(d): measures following the agriculture pilot studies. -/
  | agriculturePilotResults
  /-- Art. 5(4) and Art. 6(2)(d): measures following the import and export pilot studies. -/
  | importExportPilotResults
  /-- Art. 6(1)(a): production of results, including exemptions. -/
  | productionOfResults
  /-- Art. 6(1)(b): format of transmission. -/
  | transmissionFormat
  /-- Art. 6(2)(a): adjustment to economic and technical developments. -/
  | technicalAdjustment
  /-- Art. 6(2)(b): adaptation of the specifications of Annexes I, II and III. -/
  | annexAdaptation
  /-- Art. 6(2)(c): quality evaluation criteria and contents of quality reports. -/
  | qualityCriteria
  /-- Section 7(1) of Annexes I and II: minimum coverage. -/
  | minimumCoverage
  /-- Art. 8(3): revisions of the pilot studies. -/
  | pilotRevision
  deriving DecidableEq, Repr

/-- Arts. 1(5), 3(1), 4, 5(4), 6, 8(3) and Section 7(1) of the Annexes: the procedure of each
    measure. -/
def Measure.procedure : Measure → Procedure
  | .derogation | .productionOfResults | .transmissionFormat => .regulatory
  | _ => .regulatoryWithScrutiny

/-- Art. 6(2)(b): adapting the Annexes (as Regulation 2025/447 did) uses the regulatory
    procedure with scrutiny, not a delegated act. -/
theorem annexAdaptation_scrutiny : Measure.annexAdaptation.procedure = .regulatoryWithScrutiny :=
  rfl

/-- Art. 7(1): the Statistical Programme Committee, now the ESS Committee (Art. 28(3) of
    Regulation 223/2009). -/
def committee : EuropeanStatistics.OldCommittee := .statisticalProgramme

/-- Art. 7(1) with Art. 28(3) of Regulation 223/2009. -/
theorem committee_is_ess : committee.construedAsESSCommittee = true := rfl

/-- Art. 7(2): the period of Art. 5(6) of Decision 1999/468 is three months. -/
def regulatoryPeriodMonths : Nat := 3

/-- Art. 7(4): every draft measure submitted to the Statistical Programme Committee is also sent
    to the committee set up by Directive 2006/12/EC on waste. -/
def sentToWasteCommittee (_ : Measure) : Bool := true

/-- Art. 6(1)(a): a Member State may be allowed not to report certain items if the impact on
    quality is proven to be limited, and the total of each category and item is still compiled. -/
def exemptionLawful (impactProvenLimited totalsCompiled : Bool) : Bool :=
  impactProvenLimited && totalsCompiled

/-- Art. 6(1)(a): no exemption ever dispenses with the totals. -/
theorem exemption_needs_totals (i : Bool) : exemptionLawful i false = false := by
  cases i <;> rfl

/-- Art. 6(1)(b): the transmission format is set within two years from entry into force. -/
def transmissionFormatDeadline : Date := inForce.addMonths 24

/-! ## Reports (Art. 8) -/

/-- Art. 8(1): the `k`-th Commission report (k = 0 within five years after entry into force,
    then every three years). -/
def reportDue (k : Nat) : Date := inForce.addMonths (60 + 36 * k)

/-- Art. 8(1): the reports fall on 29 December 2007, 2010, 2013 and so on. -/
theorem reportDue_eq (k : Nat) : reportDue k = ⟨2007 + 3 * k, 12, 29⟩ := by
  have h1 : (2002 * 12 + (12 - 1) + (60 + 36 * k)) / 12 = 2007 + 3 * k := by omega
  have h2 : (2002 * 12 + (12 - 1) + (60 + 36 * k)) % 12 + 1 = 12 := by omega
  simp only [reportDue, inForce_eq, Date.addMonths, h1, h2]
  simp [daysInMonth]

/-- Art. 8(1): the reports come in order. -/
theorem reportDue_lt (k : Nat) : (reportDue k).toDays < (reportDue (k + 1)).toDays := by
  rw [reportDue_eq, reportDue_eq]
  have hv : ∀ y, 1 ≤ y → Date.Valid ⟨y, 12, 29⟩ := by
    intro y hy
    refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]
  apply Date.toDays_lt_of_key_lt (hv _ (by omega)) (hv _ (by omega))
  simp only [Date.key]
  omega

/-- Art. 8(2): proposal abolishing overlapping reporting obligations within two years. -/
def overlapProposalDue : Date := inForce.addMonths 24

/-- Art. 8(3): report on the progress of the pilot studies within two years. -/
def pilotReportDue : Date := inForce.addMonths 24

/-- Arts. 6(1)(b), 8(2), (3): the two-year deadlines fell on 29 December 2004, before the first
    report of Art. 8(1). -/
theorem twoYear_deadlines :
    overlapProposalDue = ⟨2004, 12, 29⟩ ∧ pilotReportDue = ⟨2004, 12, 29⟩ ∧
    transmissionFormatDeadline = ⟨2004, 12, 29⟩ ∧
    pilotReportDue.toDays < (reportDue 0).toDays := by
  simp only [overlapProposalDue, pilotReportDue, transmissionFormatDeadline, reportDue, inForce_eq]
  decide

end EuLaw.Statistics.WasteStatistics
