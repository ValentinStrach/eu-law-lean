import EuLawLean.Time.Calendar

/-!
# Council Regulation (EEC) No 2658/87: structure of the tariff codes

Source: OJ L 256, 7.9.1987, p. 1, consolidated version 01987R2658-20270101 retrieved from CELLAR
on 10 December 2026, <https://eur-lex.europa.eu/eli/reg/1987/2658>. Article 3 as amended by
Council Regulation (EC) No 254/2000 (M50 in the consolidated text).

* Art. 1(2): the Combined Nomenclature (CN) comprises the Harmonized System (HS) nomenclature,
  Union subdivisions ("CN subheadings"), and preliminary provisions, notes and footnotes.
* Art. 2: the Commission establishes the integrated tariff (TARIC), based on the CN.
* Art. 3(1): each CN subheading has an eight digit code: (a) the first six digits are the HS
  heading and subheading codes; (b) the seventh and eighth digits identify the CN subheading;
  when an HS heading or subheading is not further subdivided, they are `00`.
* Art. 3(2): the TARIC subheadings are identified by the 9th and 10th digits, which together with
  the CN code form the TARIC code; in the absence of a Union subdivision, they are `00`.
  (The original 1987 text reserved the 9th digit for Member States and used the 10th and 11th
  digits for TARIC; Regulation 254/2000 moved TARIC to the 9th and 10th digits.)
* Art. 3(3): exceptionally, additional TARIC codes of four characters (not modelled).
* Art. 12(1): the Commission adopts each year a regulation reproducing the complete CN with the
  rates of duty, published not later than 31 October and applying from 1 January of the
  following year.

## Annual versions, verified

* CN 2026: Commission Implementing Regulation (EU) 2025/1926 of 22 September 2025, OJ L,
  31.10.2025, applying from 1 January 2026.
* CN 2027: Commission Implementing Regulation (EU) 2026/2163 of 17 September 2026, OJ L,
  30.10.2026, replacing Annex I with effect from 1 January 2027
  (<https://eur-lex.europa.eu/eli/reg_impl/2026/2163/oj>). Its recitals announce a modernised
  structure and new subheadings (boneless beef cuts, PET flakes, rare-earth scrap, lithium-ion
  cells, wind turbine parts, ...).

Codes are natural numbers: `0714 20 10` is the number 7142010. HS chapters run from 01 to 97;
chapter 77 is reserved for possible future use in the HS. Chapters 98 and 99 of Part Three of
Annex I (complete industrial plant, special codes) are not modelled.
-/

namespace EuLaw.Customs.Nomenclature

open EuLaw.Time

/-- An eight digit CN code from its HS heading (4 digits), HS subheading digits 5 and 6, and CN
    digits 7 and 8: `cn 8703 23 19`. -/
def cn (heading hs cnDigits : Nat) : Nat := heading * 10000 + hs * 100 + cnDigits

/-- A ten digit TARIC code from a CN code and the TARIC digits 9 and 10 (Art. 3(2)). -/
def taric (cnCode t : Nat) : Nat := cnCode * 100 + t

/-- The two digit chapter of a CN code. -/
def chapter (c : Nat) : Nat := c / 1000000

/-- The four digit HS heading of a CN code. -/
def heading (c : Nat) : Nat := c / 10000

/-- The six digit HS subheading of a CN code (Art. 3(1)(a)). -/
def hs6 (c : Nat) : Nat := c / 100

/-- The CN digits 7 and 8 (Art. 3(1)(b)). -/
def cnPart (c : Nat) : Nat := c % 100

/-- The CN code within a TARIC code (Art. 3(2)). -/
def taricCN (t : Nat) : Nat := t / 100

/-- An existing HS chapter: 01 to 97, except chapter 77 (reserved). -/
def validChapter (ch : Nat) : Bool := 1 ≤ ch && ch ≤ 97 && ch != 77

/-- A well-formed CN code: at most eight digits and in an existing chapter. Whether the code
    exists in a given version of the CN is `Nomenclature.mem`. -/
def wellFormed (c : Nat) : Bool := c < 100000000 && validChapter (chapter c)

/-- A well-formed TARIC code: at most ten digits, and its CN part is well formed. -/
def wellFormedTaric (t : Nat) : Bool := t < 10000000000 && wellFormed (taricCN t)

/-- Art. 3(1)(b): in a list of CN codes, a code ending in `00` is the only code of its HS
    subheading (an HS subheading that is subdivided has no `00` line). -/
def consistent (codes : List Nat) : Bool :=
  codes.all fun c => cnPart c != 0 || codes.all fun d => hs6 d != hs6 c || d == c

/-! ## Theorems -/

/-- Art. 3(1)(a): the first six digits of a CN code are its HS subheading. -/
theorem hs6_cn (h s c : Nat) (hc : c < 100) : hs6 (cn h s c) = h * 100 + s := by
  unfold hs6 cn; omega

/-- Art. 3(1)(b): digits 7 and 8 are the CN subdivision. -/
theorem cnPart_cn (h s c : Nat) (hc : c < 100) : cnPart (cn h s c) = c := by
  unfold cnPart cn; omega

/-- The heading of a CN code is the first four digits. -/
theorem heading_cn (h s c : Nat) (hs : s < 100) (hc : c < 100) : heading (cn h s c) = h := by
  unfold heading cn; omega

/-- Art. 3(2): the first eight digits of a TARIC code are the CN code. -/
theorem taricCN_taric (c t : Nat) (ht : t < 100) : taricCN (taric c t) = c := by
  unfold taricCN taric; omega

/-- A TARIC code built on a well-formed CN code with two TARIC digits is well formed. -/
theorem wellFormedTaric_taric (c t : Nat) (ht : t < 100) (hc : wellFormed c = true) :
    wellFormedTaric (taric c t) = true := by
  have h1 : c < 100000000 := by
    unfold wellFormed at hc; simp only [Bool.and_eq_true, decide_eq_true_eq] at hc; exact hc.1
  unfold wellFormedTaric
  rw [taricCN_taric c t ht, hc]
  simp only [Bool.and_true, decide_eq_true_eq]
  unfold taric; omega

/-- The heading determines the chapter. -/
theorem chapter_eq_heading_div (c : Nat) : chapter c = heading c / 100 := by
  unfold chapter heading; omega

/-- Art. 3(1)(b): in a consistent list, a `00` code shares its HS subheading with no other code. -/
theorem consistent_unique {codes : List Nat} (h : consistent codes = true) {c d : Nat}
    (hc : c ∈ codes) (hd : d ∈ codes) (h00 : cnPart c = 0) (hs : hs6 d = hs6 c) : d = c := by
  unfold consistent at h
  rw [List.all_eq_true] at h
  have := h c hc
  simp only [h00, bne_self_eq_false, Bool.false_or, List.all_eq_true] at this
  have := this d hd
  simp only [hs, bne_self_eq_false, Bool.false_or, beq_iff_eq] at this
  exact this

/-! ## Annual versions (Art. 12) -/

/-- An annual regulation reproducing the complete CN (Art. 12(1)). -/
structure Version where
  /-- Number of the Commission Implementing Regulation. -/
  regulation : String
  /-- Date of publication in the Official Journal. -/
  published : Date
  /-- Year from whose 1 January it applies. -/
  year : Nat
  deriving Repr

/-- CN 2026: Implementing Regulation (EU) 2025/1926, OJ L of 31.10.2025. -/
def cn2026 : Version := ⟨"(EU) 2025/1926", ⟨2025, 10, 31⟩, 2026⟩

/-- CN 2027: Implementing Regulation (EU) 2026/2163, OJ L of 30.10.2026. -/
def cn2027 : Version := ⟨"(EU) 2026/2163", ⟨2026, 10, 30⟩, 2027⟩

/-- Art. 12(1): published not later than 31 October of the preceding year. -/
def Version.timely (v : Version) : Bool := decide (v.published ≤ ⟨v.year - 1, 10, 31⟩)

/-- The version applicable on a date (1 January to 31 December of its year). -/
def versionOn (d : Date) : Option Version :=
  [cn2026, cn2027].find? (·.year == d.year)

#guard cn2026.timely
#guard cn2027.timely
#guard (versionOn ⟨2026, 12, 31⟩).map (·.regulation) == some "(EU) 2025/1926"
#guard (versionOn ⟨2027, 1, 1⟩).map (·.regulation) == some "(EU) 2026/2163"

#guard cn 0714 20 10 == 7142010
#guard hs6 (cn 8703 23 19) == 870323
#guard chapter (cn 2204 21 11) == 22
#guard taric (cn 8703 80 10) 0 == 8703801000
#guard wellFormed (cn 8711 60 10)
#guard !wellFormed (cn 7701 00 00)
#guard !wellFormed (cn 9801 00 00)
#guard !wellFormedTaric 123456789012
#guard consistent [cn 8703 50 00, cn 8703 60 10, cn 8703 60 90]
#guard !consistent [cn 8703 60 00, cn 8703 60 10]

end EuLaw.Customs.Nomenclature
