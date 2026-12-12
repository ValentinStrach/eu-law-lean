import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2195/2002: the Common Procurement Vocabulary (CPV)

Source: Regulation (EC) No 2195/2002 of the European Parliament and of the Council of
5 November 2002 on the Common Procurement Vocabulary (CPV) (OJ L 340, 16.12.2002, p. 1),
ELI http://data.europa.eu/eli/reg/2002/2195/oj, consolidated version 02002R2195-20220710
(CELLAR). Amendments checked: M1 Commission Regulation (EC) No 2151/2003 (with its corrigendum,
OJ L 330, 18.12.2003), M2 Commission Regulation (EC) No 213/2008 (in the consolidated text
all of Annexes I to IV stand under marker M2), M3 Regulation (EC) No 596/2009 (Arts. 2 and 3, regulatory
procedure with scrutiny), M4 Commission Regulation (EU) 2022/943 (correction of certain
language versions of Annex I). CELLAR records no amending act after 2022/943.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1): a single classification system applicable to public procurement, the CPV.
* Art. 1(2): the text of the CPV is in Annex I.
* Art. 1(3): illustrative correspondence tables between the CPV and CPA, CPC Prov., NACE Rev. 1
  and CN "are set out in Annexes II, III, IV and V respectively". The consolidated text has only
  three tables: Annex II CPV/CPC Prov., Annex III CPV/NACE Rev. 1 (Section F, construction),
  Annex IV CPV/CN. There is no CPA table and no Annex V. Both numberings are encoded and shown
  to disagree (`annex_numbering_mismatch`); no explanation is inferred.
* Art. 2: the Commission adopts the measures for the revision of the CPV under the regulatory
  procedure with scrutiny of Art. 3(2); on imperative grounds of urgency it may use the urgency
  procedure of Art. 3(3).
* Art. 3(1): the Commission is assisted by the Committee established by Council Decision
  71/306/EEC. Art. 3(2): Art. 5a(1) to (4) and Art. 7 of Decision 1999/468/EC, having regard to
  Art. 8. Art. 3(3): Art. 5a(1), (2), (4) and (6) and Art. 7, having regard to Art. 8.
* Art. 4: entry into force on 16 December 2003, exactly twelve months after publication on
  16 December 2002 (not the default twentieth day).
* Annex I, point 1: the CPV is a main vocabulary plus a supplementary vocabulary.
* Annex I, point 2: main vocabulary, a tree of codes of up to nine digits; an 8-digit numerical
  code whose first two digits identify the divisions (XX000000-Y), first three the groups,
  first four the classes, first five the categories; each of the last three digits gives more
  precision within the category; a ninth digit "serves to verify the previous digits".
* Annex I, point 3: supplementary vocabulary, an alphanumeric code: a letter for the section, a
  letter for the group, then "three digits corresponding to subdivisions", the last of which
  "serves to verify the previous digits".
* Annex I, main vocabulary: the 45 divisions (03 to 98) with their wording and check digit are
  transcribed in `divisions`. Annex I, supplementary vocabulary: the 19 sections (A to M, P to U)
  and 43 groups are transcribed. The individual codes (9 454 main, 903 supplementary) are not.

## Case law

*SHARENGO*, C-486/21, judgment of 10 November 2022 (read on CELLAR). Operative part, point 4:
Art. 38(1) of Directive 2014/23, read with its Art. 27 and Art. 1 of this Regulation, precludes
a contracting authority from referring to the NACE Rev. 2 nomenclature instead of the CPV when
it requires enrolment on a trade or professional register (`mayReferTo`). Grounds, paragraphs 70
to 73: the classification of a contract does not result from the CPV code chosen; the obligation
to use CPV codes is a consequence of the applicability of Directives 2014/23 and 2014/24; an
incorrect CPV code is in principle of no consequence, unless the error evidences an intention to
undermine the interests of economic operators and so to distort competition
(`incorrectCodeMatters`).

## Assumptions

* Level of a code: the text says which leading digits identify each level, and shows the
  trailing zeros (XX000000-Y, XXX00000-Y, ...). The level of a code is read as the coarsest level
  whose remaining digits are all zero, never coarser than a division (divisions such as 30, 50
  or 60 end in 0). Checked on every code of Annex I: no code has a zero digit followed by a
  non-zero digit after the division digits, so this reading never misplaces a code.
* Hierarchy: code `a` is above code `b` when `b` begins with the significant digits of `a`
  (prefix order). The check digit plays no part in the hierarchy.
* Check digit: the text does not describe the algorithm. The digit is carried as data and
  compared with the published digit in the division 30 main-vocabulary catalogue.
* The intermediate code of the tree need not itself be listed: Annex I lists 34510000-5 "Ships"
  and 34511100-3 "Marine patrol vessels" but no 34511000 (`excerpt3451`).
* Supplementary codes: every one of the 903 codes in Annex I has the form two letters, two
  digits, hyphen, check digit (e.g. AA01-1). The "three digits" of Annex I, point 3 are read as
  the two subdivision digits plus the check digit.
* Art. 3: Decision 1999/468/EC was repealed by Regulation (EU) No 182/2011 (Art. 12, as recorded
  in `EuLaw.Institutions.Comitology`); how its Art. 5a continues to operate for this Regulation
  is not modelled. Only the list of provisions named by Art. 3 is recorded.

Not modelled: a full catalogue of main codes outside division 30 or of supplementary codes,
individual office item descriptions, a check-digit algorithm, the full correspondence tables (a few entries are transcribed), and the use of the CPV
in notices, which comes from the procurement Directives (Art. 23 of Directive 2014/24, Art. 27 of
Directive 2014/23), not from this Regulation. Also not modelled: the footnotes (1) to (6) at the
end of the main vocabulary (exclusions under Directives 2004/18/EC and 2004/17/EC: rail transport
of CPC prov. category 18, broadcasting programme material and time, certain financial services
and immovable property, research and development, arbitration and conciliation, employment
contracts). In the extracted text 48 codes (e.g. 73000000-2, 60112000-6) carry an empty footnote
marker, so which footnote attaches to which code could not be checked.
-/

namespace EuLaw.Procurement.CPV

open EuLaw.Time

/-! ## Annex I, point 2: levels of the main vocabulary -/

/-- Annex I, point 2: the levels of the main vocabulary. The first two digits identify the
    division, three the group, four the class (`cls`, as `class` is a keyword), five the
    category; each of the last three digits (`fine1` to `fine3`) gives a greater degree of
    precision within the category. -/
inductive Level where
  | division
  | group
  | cls
  | category
  | fine1
  | fine2
  | fine3
  deriving DecidableEq, Repr

/-- Annex I, point 2: the number of significant leading digits at each level (2 to 8). -/
def Level.digits : Level → Nat
  | .division => 2
  | .group => 3
  | .cls => 4
  | .category => 5
  | .fine1 => 6
  | .fine2 => 7
  | .fine3 => 8

/-- Annex I, point 2: the place value of the last significant digit at each level, for an
    8-digit code read as a number (division XX000000: 1 000 000). -/
def Level.unit : Level → Nat
  | .division => 1000000
  | .group => 100000
  | .cls => 10000
  | .category => 1000
  | .fine1 => 100
  | .fine2 => 10
  | .fine3 => 1

/-- Annex I, point 2: the next coarser level (none above a division). -/
def Level.coarser : Level → Option Level
  | .division => none
  | .group => some .division
  | .cls => some .group
  | .category => some .cls
  | .fine1 => some .category
  | .fine2 => some .fine1
  | .fine3 => some .fine2

/-- Helper for Annex I, point 2: unit and number of digits agree, `unit * 10 ^ digits = 10 ^ 8`. -/
theorem Level.unit_digits (l : Level) : l.unit * 10 ^ l.digits = 10 ^ 8 := by
  cases l <;> decide

/-- Annex I, point 2: the level of an 8-digit code (read as a number), the coarsest level whose
    remaining digits are all zero, never coarser than a division (see Assumptions). -/
def level (n : Nat) : Level :=
  if n % 1000000 = 0 then .division
  else if n % 100000 = 0 then .group
  else if n % 10000 = 0 then .cls
  else if n % 1000 = 0 then .category
  else if n % 100 = 0 then .fine1
  else if n % 10 = 0 then .fine2
  else .fine3

/-- Helper for Annex I, point 2: the digits after the level of a code are zero. -/
theorem level_dvd (n : Nat) : n % (level n).unit = 0 := by
  unfold level
  repeat' split
  all_goals simp only [Level.unit]
  all_goals omega

/-- Helper for Annex I, point 2: the level is the coarsest one whose remaining digits are zero. -/
theorem level_max (n : Nat) (l : Level) (h : n % l.unit = 0) : l.unit ≤ (level n).unit := by
  unfold level
  repeat' split
  all_goals cases l
  all_goals simp only [Level.unit] at h ⊢
  all_goals omega

/-! ## Annex I, point 2: the hierarchy is a prefix order -/

/-- Annex I, point 2 (tree structure): code `a` is equal to or above code `b` when the
    significant digits of `a` are a prefix of `b`, i.e. `b` and `a` agree up to `a`'s level. -/
def IsAncestor (a b : Nat) : Prop := b / (level a).unit = a / (level a).unit

instance (a b : Nat) : Decidable (IsAncestor a b) := inferInstanceAs (Decidable (_ = _))

/-- Annex I, point 2: every code is in its own subtree (reflexivity). -/
theorem ancestor_refl (a : Nat) : IsAncestor a a := rfl

/-- Annex I, point 2: a code above another is at the same or a coarser level. -/
theorem ancestor_unit_mono {a b : Nat} (h : IsAncestor a b) :
    (level b).unit ≤ (level a).unit := by
  have ha := level_dvd a
  have hb := level_dvd b
  have hm := level_max a (level b)
  unfold IsAncestor at h
  by_cases hz : a % (level b).unit = 0
  · exact hm hz
  · revert ha hb h hz
    generalize level a = la
    generalize level b = lb
    cases la <;> cases lb <;> simp only [Level.unit] <;> omega

/-- Annex I, point 2: a code above another has no more significant digits. -/
theorem ancestor_digits_mono {a b : Nat} (h : IsAncestor a b) :
    (level a).digits ≤ (level b).digits := by
  have hu := ancestor_unit_mono h
  revert hu
  generalize level a = la
  generalize level b = lb
  cases la <;> cases lb <;> simp only [Level.unit, Level.digits] <;> omega

/-- Annex I, point 2: the hierarchy is transitive. -/
theorem ancestor_trans {a b c : Nat} (h1 : IsAncestor a b) (h2 : IsAncestor b c) :
    IsAncestor a c := by
  have hu := ancestor_unit_mono h1
  have ha := level_dvd a
  have hb := level_dvd b
  unfold IsAncestor at *
  revert hu ha hb h1 h2
  generalize level a = la
  generalize level b = lb
  cases la <;> cases lb <;> simp only [Level.unit] <;> omega

/-- Annex I, point 2: the hierarchy is antisymmetric: two codes each above the other have the
    same eight digits. -/
theorem ancestor_antisymm {a b : Nat} (h1 : IsAncestor a b) (h2 : IsAncestor b a) : a = b := by
  have ha := level_dvd a
  have hb := level_dvd b
  unfold IsAncestor at h1 h2
  revert ha hb h1 h2
  generalize level a = la
  generalize level b = lb
  cases la <;> cases lb <;> simp only [Level.unit] <;> omega

/-- Annex I, point 2 (tree structure): the codes above a given code form a chain, so each code
    has a single line of ancestors. -/
theorem ancestors_chain {a b c : Nat} (h1 : IsAncestor a c) (h2 : IsAncestor b c) :
    IsAncestor a b ∨ IsAncestor b a := by
  have ha := level_dvd a
  have hb := level_dvd b
  unfold IsAncestor at *
  revert ha hb h1 h2
  generalize level a = la
  generalize level b = lb
  cases la <;> cases lb <;> simp only [Level.unit] <;> omega

/-- Annex I, point 2: the division of a code (its first two digits). -/
def division (n : Nat) : Nat := n / 1000000

/-- Annex I, point 2: a code and every code below it belong to the same division. -/
theorem ancestor_same_division {a b : Nat} (h : IsAncestor a b) : division a = division b := by
  unfold IsAncestor at h
  unfold division
  revert h
  generalize level a = la
  cases la <;> simp only [Level.unit] <;> omega

/-- Annex I, point 2: the code one level up, obtained by zeroing the last significant digit
    (none for a division). It need not be listed in Annex I (see `excerpt3451`). -/
def parent (n : Nat) : Option Nat :=
  match (level n).coarser with
  | none => none
  | some l => some (n / l.unit * l.unit)

/-- Annex I, point 2: the code one level up is above the code and differs from it. -/
theorem parent_spec {n p : Nat} (h : parent n = some p) : IsAncestor p n ∧ p ≠ n := by
  unfold parent at h
  have hn := level_dvd n
  have hmn := level_max n
  have hp := level_dvd p
  have hmp := level_max p
  unfold IsAncestor
  revert h hn hmn hp hmp
  generalize level n = ln
  generalize level p = lp
  intro h hn hmn hp hmp
  cases ln <;> simp only [Level.coarser] at h <;> (try contradiction) <;>
    (simp only [Option.some.injEq] at h; subst h) <;>
    (have := hmn .division; have := hmn .group; have := hmn .cls; have := hmn .category;
     have := hmn .fine1; have := hmn .fine2;
     have := hmp .division; have := hmp .group; have := hmp .cls; have := hmp .category;
     have := hmp .fine1; have := hmp .fine2; have := hmp .fine3;
     cases lp <;> simp only [Level.unit] at * <;> omega)

/-- Annex I, point 2: counterexample, the hierarchy is not total: two divisions are not
    comparable. -/
theorem not_total : ¬ IsAncestor 3000000 9000000 ∧ ¬ IsAncestor 9000000 3000000 := by decide

/-! ## Annex I, point 2: a main vocabulary code -/

/-- Annex I, point 2: a main vocabulary code, an 8-digit numerical code (read as a number, so
    03000000 is 3000000) and the ninth digit that serves to verify the previous digits (data
    only: the text gives no algorithm). -/
structure MainCode where
  /-- The 8-digit numerical code. -/
  code : Nat
  /-- The ninth (check) digit. -/
  check : Nat
  deriving DecidableEq, Repr

/-- Annex I, point 2: a code has 8 digits and a single check digit. -/
def MainCode.wellFormed (c : MainCode) : Bool := c.code < 100000000 && c.check < 10

/-- Annex I, point 2: the level of a main vocabulary code. -/
def MainCode.level (c : MainCode) : Level := CPV.level c.code

/-- Annex I, point 2: code `a` is equal to or above code `b` (check digits are ignored). -/
def MainCode.above (a b : MainCode) : Bool := decide (IsAncestor a.code b.code)

/-- Helper for Annex I: the value of a decimal digit character. -/
def digitOf (ch : Char) : Option Nat :=
  if ch.isDigit then some (ch.toNat - '0'.toNat) else none

/-- Helper for Annex I: the character of a decimal digit. -/
def digitChar (d : Nat) : Char := Char.ofNat ('0'.toNat + d % 10)

/-- Annex I, point 2: reads a code written as in Annex I, e.g. "03111000-2". -/
def MainCode.parse (s : String) : Option MainCode :=
  match s.toList with
  | [a, b, c, d, e, f, g, h, '-', k] => do
    let ds ← [a, b, c, d, e, f, g, h].mapM digitOf
    let ck ← digitOf k
    pure ⟨ds.foldl (fun acc x => 10 * acc + x) 0, ck⟩
  | _ => none

/-- Annex I, point 2: writes a code as in Annex I (8 digits, hyphen, check digit). -/
def MainCode.format (c : MainCode) : String :=
  String.ofList (((List.range 8).map fun i => digitChar (c.code / 10 ^ (7 - i))) ++
    ['-', digitChar c.check])

/-! ## Annex I, main vocabulary: the divisions -/

/-- Annex I, main vocabulary: a division (two-digit number, check digit of XX000000-Y,
    wording). -/
structure Division where
  /-- The first two digits. -/
  num : Nat
  /-- The check digit of the code XX000000-Y. -/
  check : Nat
  /-- The wording in Annex I. -/
  name : String
  deriving Repr

/-- Annex I, main vocabulary: the 45 divisions, in the order of Annex I. -/
def divisions : List Division := [
  ⟨3, 1, "Agricultural, farming, fishing, forestry and related products"⟩,
  ⟨9, 3, "Petroleum products, fuel, electricity and other sources of energy"⟩,
  ⟨14, 1, "Mining, basic metals and related products"⟩,
  ⟨15, 8, "Food, beverages, tobacco and related products"⟩,
  ⟨16, 5, "Agricultural machinery"⟩,
  ⟨18, 9, "Clothing, footwear, luggage articles and accessories"⟩,
  ⟨19, 6, "Leather and textile fabrics, plastic and rubber materials"⟩,
  ⟨22, 0, "Printed matter and related products"⟩,
  ⟨24, 4, "Chemical products"⟩,
  ⟨30, 9, "Office and computing machinery, equipment and supplies except furniture and software packages"⟩,
  ⟨31, 6, "Electrical machinery, apparatus, equipment and consumables; lighting"⟩,
  ⟨32, 3, "Radio, television, communication, telecommunication and related equipment"⟩,
  ⟨33, 0, "Medical equipments, pharmaceuticals and personal care products"⟩,
  ⟨34, 7, "Transport equipment and auxiliary products to transportation"⟩,
  ⟨35, 4, "Security, fire-fighting, police and defence equipment"⟩,
  ⟨37, 8, "Musical instruments, sport goods, games, toys, handicraft, art materials and accessories"⟩,
  ⟨38, 5, "Laboratory, optical and precision equipments (excl. glasses)"⟩,
  ⟨39, 2, "Furniture (incl. office furniture), furnishings, domestic appliances (excl. lighting) and cleaning products"⟩,
  ⟨41, 9, "Collected and purified water"⟩,
  ⟨42, 6, "Industrial machinery"⟩,
  ⟨43, 3, "Machinery for mining, quarrying, construction equipment"⟩,
  ⟨44, 0, "Construction structures and materials; auxiliary products to construction (except electric apparatus)"⟩,
  ⟨45, 7, "Construction work"⟩,
  ⟨48, 8, "Software package and information systems"⟩,
  ⟨50, 5, "Repair and maintenance services"⟩,
  ⟨51, 9, "Installation services (except software)"⟩,
  ⟨55, 0, "Hotel, restaurant and retail trade services"⟩,
  ⟨60, 8, "Transport services (excl. Waste transport)"⟩,
  ⟨63, 9, "Supporting and auxiliary transport services; travel agencies services"⟩,
  ⟨64, 6, "Postal and telecommunications services"⟩,
  ⟨65, 3, "Public utilities"⟩,
  ⟨66, 0, "Financial and insurance services"⟩,
  ⟨70, 1, "Real estate services"⟩,
  ⟨71, 8, "Architectural, construction, engineering and inspection services"⟩,
  ⟨72, 5, "IT services: consulting, software development, Internet and support"⟩,
  ⟨73, 2, "Research and development services and related consultancy services"⟩,
  ⟨75, 6, "Administration, defence and social security services"⟩,
  ⟨76, 3, "Services related to the oil and gas industry"⟩,
  ⟨77, 0, "Agricultural, forestry, horticultural, aquacultural and apicultural services"⟩,
  ⟨79, 4, "Business services: law, marketing, consulting, recruitment, printing and security"⟩,
  ⟨80, 4, "Education and training services"⟩,
  ⟨85, 9, "Health and social work services"⟩,
  ⟨90, 7, "Sewage, refuse, cleaning and environmental services"⟩,
  ⟨92, 1, "Recreational, cultural and sporting services"⟩,
  ⟨98, 3, "Other community, social and personal services"⟩]

/-- Annex I, main vocabulary: the code XX000000-Y of a division. -/
def Division.mainCode (d : Division) : MainCode := ⟨d.num * 1000000, d.check⟩

/-- Helper for Annex I: a list of numbers is strictly increasing. -/
def strictlyIncreasing : List Nat → Bool
  | a :: b :: rest => a < b && strictlyIncreasing (b :: rest)
  | _ => true

/-- Annex I, main vocabulary: there are 45 divisions. -/
theorem divisions_length : divisions.length = 45 := by decide

/-- Annex I, main vocabulary: the divisions are listed in strictly increasing order, so no
    division appears twice; all are two-digit numbers from 03 to 98. -/
theorem divisions_ordered :
    strictlyIncreasing (divisions.map (·.num)) = true ∧
    divisions.all (fun d => 3 ≤ d.num && d.num ≤ 98 && d.check < 10) = true := by decide

/-- Annex I, point 2: each division code XX000000-Y is at the division level and well formed. -/
theorem divisions_level :
    divisions.all (fun d => d.mainCode.level == .division && d.mainCode.wellFormed) = true := by
  decide

/-- Annex I, main vocabulary: the wording of the division of a code, if listed. -/
def divisionName (c : MainCode) : Option String :=
  (divisions.find? (fun d => d.num == division c.code)).map (·.name)

/-- Annex I, main vocabulary: an excerpt of Annex I, the codes 3451xxxx up to 34512100, in order
    (34510000-5 Ships, 34511100-3 Marine patrol vessels, 34512000-9, 34512100-0). -/
def excerpt3451 : List MainCode := [⟨34510000, 5⟩, ⟨34511100, 3⟩, ⟨34512000, 9⟩, ⟨34512100, 0⟩]

/-- Annex I, point 2: counterexample, the code one level up need not be listed: 34511100 is
    listed, its parent 34511000 is not, and the nearest listed code above it is 34510000. -/
theorem parent_not_always_listed :
    parent 34511100 = some 34511000 ∧
    (excerpt3451.map (·.code)).contains 34511000 = false ∧
    IsAncestor 34510000 34511100 := by decide

/-! ## Art. 1(2), Annex I: published main codes of division 30 -/

/-- Art. 1(2), Annex I, main vocabulary: all 401 number/check-digit pairs in division 30
    (office and computing machinery, equipment and supplies except furniture and software
    packages). Source: <https://eur-lex.europa.eu/eli/reg/2002/2195/2022-07-10/eng>. In the
    English CELLAR XHTML for `02002R2195-20220710`, select the main vocabulary table in
    Annex I headed ‘CPV code’ and ‘Description’. Read the leading eight digits, hyphen and
    one check digit from the first cell of each row. Keep rows whose eight-digit number
    starts with `30`, in source order. This excludes the correspondence tables. -/
def officeCatalogue : Array MainCode := #[
  ⟨30000000, 9⟩, ⟨30100000, 0⟩, ⟨30110000, 3⟩, ⟨30111000, 0⟩, ⟨30120000, 6⟩, ⟨30121000, 3⟩,
  ⟨30121100, 4⟩, ⟨30121200, 5⟩, ⟨30121300, 6⟩, ⟨30121400, 7⟩, ⟨30121410, 0⟩, ⟨30121420, 3⟩,
  ⟨30121430, 6⟩, ⟨30122000, 0⟩, ⟨30122100, 1⟩, ⟨30122200, 2⟩, ⟨30123000, 7⟩, ⟨30123100, 8⟩,
  ⟨30123200, 9⟩, ⟨30123300, 0⟩, ⟨30123400, 1⟩, ⟨30123500, 2⟩, ⟨30123600, 3⟩, ⟨30123610, 6⟩,
  ⟨30123620, 9⟩, ⟨30123630, 2⟩, ⟨30124000, 4⟩, ⟨30124100, 5⟩, ⟨30124110, 8⟩, ⟨30124120, 1⟩,
  ⟨30124130, 4⟩, ⟨30124140, 7⟩, ⟨30124150, 0⟩, ⟨30124200, 6⟩, ⟨30124300, 7⟩, ⟨30124400, 8⟩,
  ⟨30124500, 9⟩, ⟨30124510, 2⟩, ⟨30124520, 5⟩, ⟨30124530, 8⟩, ⟨30125000, 1⟩, ⟨30125100, 2⟩,
  ⟨30125110, 5⟩, ⟨30125120, 8⟩, ⟨30125130, 1⟩, ⟨30130000, 9⟩, ⟨30131000, 6⟩, ⟨30131100, 7⟩,
  ⟨30131200, 8⟩, ⟨30131300, 9⟩, ⟨30131400, 0⟩, ⟨30131500, 1⟩, ⟨30131600, 2⟩, ⟨30131700, 3⟩,
  ⟨30131800, 4⟩, ⟨30132000, 3⟩, ⟨30132100, 4⟩, ⟨30132200, 5⟩, ⟨30132300, 6⟩, ⟨30133000, 0⟩,
  ⟨30133100, 1⟩, ⟨30140000, 2⟩, ⟨30141000, 9⟩, ⟨30141100, 0⟩, ⟨30141200, 1⟩, ⟨30141300, 2⟩,
  ⟨30141400, 3⟩, ⟨30142000, 6⟩, ⟨30142100, 7⟩, ⟨30142200, 8⟩, ⟨30144000, 0⟩, ⟨30144100, 1⟩,
  ⟨30144200, 2⟩, ⟨30144300, 3⟩, ⟨30144400, 4⟩, ⟨30145000, 7⟩, ⟨30145100, 8⟩, ⟨30150000, 5⟩,
  ⟨30151000, 2⟩, ⟨30152000, 9⟩, ⟨30160000, 8⟩, ⟨30161000, 5⟩, ⟨30162000, 2⟩, ⟨30163000, 9⟩,
  ⟨30163100, 0⟩, ⟨30170000, 1⟩, ⟨30171000, 8⟩, ⟨30172000, 5⟩, ⟨30173000, 2⟩, ⟨30174000, 9⟩,
  ⟨30175000, 6⟩, ⟨30176000, 3⟩, ⟨30177000, 0⟩, ⟨30178000, 7⟩, ⟨30179000, 4⟩, ⟨30180000, 4⟩,
  ⟨30181000, 1⟩, ⟨30182000, 8⟩, ⟨30190000, 7⟩, ⟨30191000, 4⟩, ⟨30191100, 5⟩, ⟨30191110, 8⟩,
  ⟨30191120, 1⟩, ⟨30191130, 4⟩, ⟨30191140, 7⟩, ⟨30191200, 6⟩, ⟨30191400, 8⟩, ⟨30192000, 1⟩,
  ⟨30192100, 2⟩, ⟨30192110, 5⟩, ⟨30192111, 2⟩, ⟨30192112, 9⟩, ⟨30192113, 6⟩, ⟨30192121, 5⟩,
  ⟨30192122, 2⟩, ⟨30192123, 9⟩, ⟨30192124, 6⟩, ⟨30192125, 3⟩, ⟨30192126, 0⟩, ⟨30192127, 7⟩,
  ⟨30192130, 1⟩, ⟨30192131, 8⟩, ⟨30192132, 5⟩, ⟨30192133, 2⟩, ⟨30192134, 9⟩, ⟨30192150, 7⟩,
  ⟨30192151, 4⟩, ⟨30192152, 1⟩, ⟨30192153, 8⟩, ⟨30192154, 5⟩, ⟨30192155, 2⟩, ⟨30192160, 0⟩,
  ⟨30192170, 3⟩, ⟨30192200, 3⟩, ⟨30192300, 4⟩, ⟨30192310, 7⟩, ⟨30192320, 0⟩, ⟨30192330, 3⟩,
  ⟨30192340, 6⟩, ⟨30192350, 9⟩, ⟨30192400, 5⟩, ⟨30192500, 6⟩, ⟨30192600, 7⟩, ⟨30192700, 8⟩,
  ⟨30192800, 9⟩, ⟨30192900, 0⟩, ⟨30192910, 3⟩, ⟨30192920, 6⟩, ⟨30192930, 9⟩, ⟨30192940, 2⟩,
  ⟨30192950, 5⟩, ⟨30193000, 8⟩, ⟨30193100, 9⟩, ⟨30193200, 0⟩, ⟨30193300, 1⟩, ⟨30193400, 2⟩,
  ⟨30193500, 3⟩, ⟨30193600, 4⟩, ⟨30193700, 5⟩, ⟨30193800, 6⟩, ⟨30193900, 7⟩, ⟨30194000, 5⟩,
  ⟨30194100, 6⟩, ⟨30194200, 7⟩, ⟨30194210, 0⟩, ⟨30194220, 3⟩, ⟨30194300, 8⟩, ⟨30194310, 1⟩,
  ⟨30194320, 4⟩, ⟨30194400, 9⟩, ⟨30194500, 0⟩, ⟨30194600, 1⟩, ⟨30194700, 2⟩, ⟨30194800, 3⟩,
  ⟨30194810, 6⟩, ⟨30194820, 9⟩, ⟨30194900, 4⟩, ⟨30195000, 2⟩, ⟨30195100, 3⟩, ⟨30195200, 4⟩,
  ⟨30195300, 5⟩, ⟨30195400, 6⟩, ⟨30195500, 7⟩, ⟨30195600, 8⟩, ⟨30195700, 9⟩, ⟨30195800, 0⟩,
  ⟨30195900, 1⟩, ⟨30195910, 4⟩, ⟨30195911, 1⟩, ⟨30195912, 8⟩, ⟨30195913, 5⟩, ⟨30195920, 7⟩,
  ⟨30195921, 4⟩, ⟨30196000, 9⟩, ⟨30196100, 0⟩, ⟨30196200, 1⟩, ⟨30196300, 2⟩, ⟨30197000, 6⟩,
  ⟨30197100, 7⟩, ⟨30197110, 0⟩, ⟨30197120, 3⟩, ⟨30197130, 6⟩, ⟨30197200, 8⟩, ⟨30197210, 1⟩,
  ⟨30197220, 4⟩, ⟨30197221, 1⟩, ⟨30197300, 9⟩, ⟨30197310, 2⟩, ⟨30197320, 5⟩, ⟨30197321, 2⟩,
  ⟨30197330, 8⟩, ⟨30197400, 0⟩, ⟨30197500, 1⟩, ⟨30197510, 4⟩, ⟨30197600, 2⟩, ⟨30197610, 5⟩,
  ⟨30197620, 8⟩, ⟨30197621, 5⟩, ⟨30197630, 1⟩, ⟨30197640, 4⟩, ⟨30197641, 1⟩, ⟨30197642, 8⟩,
  ⟨30197643, 5⟩, ⟨30197644, 2⟩, ⟨30197645, 9⟩, ⟨30198000, 3⟩, ⟨30198100, 4⟩, ⟨30199000, 0⟩,
  ⟨30199100, 1⟩, ⟨30199110, 4⟩, ⟨30199120, 7⟩, ⟨30199130, 0⟩, ⟨30199140, 3⟩, ⟨30199200, 2⟩,
  ⟨30199210, 5⟩, ⟨30199220, 8⟩, ⟨30199230, 1⟩, ⟨30199240, 4⟩, ⟨30199300, 3⟩, ⟨30199310, 6⟩,
  ⟨30199320, 9⟩, ⟨30199330, 2⟩, ⟨30199340, 5⟩, ⟨30199400, 4⟩, ⟨30199410, 7⟩, ⟨30199500, 5⟩,
  ⟨30199600, 6⟩, ⟨30199700, 7⟩, ⟨30199710, 0⟩, ⟨30199711, 7⟩, ⟨30199712, 4⟩, ⟨30199713, 1⟩,
  ⟨30199720, 3⟩, ⟨30199730, 6⟩, ⟨30199731, 3⟩, ⟨30199740, 9⟩, ⟨30199750, 2⟩, ⟨30199760, 5⟩,
  ⟨30199761, 2⟩, ⟨30199762, 9⟩, ⟨30199763, 6⟩, ⟨30199770, 8⟩, ⟨30199780, 1⟩, ⟨30199790, 4⟩,
  ⟨30199791, 1⟩, ⟨30199792, 8⟩, ⟨30199793, 5⟩, ⟨30200000, 1⟩, ⟨30210000, 4⟩, ⟨30211000, 1⟩,
  ⟨30211100, 2⟩, ⟨30211200, 3⟩, ⟨30211300, 4⟩, ⟨30211400, 5⟩, ⟨30211500, 6⟩, ⟨30212000, 8⟩,
  ⟨30212100, 9⟩, ⟨30213000, 5⟩, ⟨30213100, 6⟩, ⟨30213200, 7⟩, ⟨30213300, 8⟩, ⟨30213400, 9⟩,
  ⟨30213500, 0⟩, ⟨30214000, 2⟩, ⟨30215000, 9⟩, ⟨30215100, 0⟩, ⟨30216000, 6⟩, ⟨30216100, 7⟩,
  ⟨30216110, 0⟩, ⟨30216120, 3⟩, ⟨30216130, 6⟩, ⟨30216200, 8⟩, ⟨30216300, 9⟩, ⟨30220000, 7⟩,
  ⟨30221000, 4⟩, ⟨30230000, 0⟩, ⟨30231000, 7⟩, ⟨30231100, 8⟩, ⟨30231200, 9⟩, ⟨30231300, 0⟩,
  ⟨30231310, 3⟩, ⟨30231320, 6⟩, ⟨30232000, 4⟩, ⟨30232100, 5⟩, ⟨30232110, 8⟩, ⟨30232120, 1⟩,
  ⟨30232130, 4⟩, ⟨30232140, 7⟩, ⟨30232150, 0⟩, ⟨30232600, 0⟩, ⟨30232700, 1⟩, ⟨30233000, 1⟩,
  ⟨30233100, 2⟩, ⟨30233110, 5⟩, ⟨30233120, 8⟩, ⟨30233130, 1⟩, ⟨30233131, 8⟩, ⟨30233132, 5⟩,
  ⟨30233140, 4⟩, ⟨30233141, 1⟩, ⟨30233150, 7⟩, ⟨30233151, 4⟩, ⟨30233152, 1⟩, ⟨30233153, 8⟩,
  ⟨30233160, 0⟩, ⟨30233161, 7⟩, ⟨30233170, 3⟩, ⟨30233180, 6⟩, ⟨30233190, 9⟩, ⟨30233300, 4⟩,
  ⟨30233310, 7⟩, ⟨30233320, 0⟩, ⟨30234000, 8⟩, ⟨30234100, 9⟩, ⟨30234200, 0⟩, ⟨30234300, 1⟩,
  ⟨30234400, 2⟩, ⟨30234500, 3⟩, ⟨30234600, 4⟩, ⟨30234700, 5⟩, ⟨30236000, 2⟩, ⟨30236100, 3⟩,
  ⟨30236110, 6⟩, ⟨30236111, 3⟩, ⟨30236112, 0⟩, ⟨30236113, 7⟩, ⟨30236114, 4⟩, ⟨30236115, 1⟩,
  ⟨30236120, 9⟩, ⟨30236121, 6⟩, ⟨30236122, 3⟩, ⟨30236123, 0⟩, ⟨30236200, 4⟩, ⟨30237000, 9⟩,
  ⟨30237100, 0⟩, ⟨30237110, 3⟩, ⟨30237120, 6⟩, ⟨30237121, 3⟩, ⟨30237130, 9⟩, ⟨30237131, 6⟩,
  ⟨30237132, 3⟩, ⟨30237133, 0⟩, ⟨30237134, 7⟩, ⟨30237135, 4⟩, ⟨30237136, 1⟩, ⟨30237140, 2⟩,
  ⟨30237200, 1⟩, ⟨30237210, 4⟩, ⟨30237220, 7⟩, ⟨30237230, 0⟩, ⟨30237240, 3⟩, ⟨30237250, 6⟩,
  ⟨30237251, 3⟩, ⟨30237252, 0⟩, ⟨30237253, 7⟩, ⟨30237260, 9⟩, ⟨30237270, 2⟩, ⟨30237280, 5⟩,
  ⟨30237290, 8⟩, ⟨30237295, 3⟩, ⟨30237300, 2⟩, ⟨30237310, 5⟩, ⟨30237320, 8⟩, ⟨30237330, 1⟩,
  ⟨30237340, 4⟩, ⟨30237350, 7⟩, ⟨30237360, 0⟩, ⟨30237370, 3⟩, ⟨30237380, 6⟩, ⟨30237400, 3⟩,
  ⟨30237410, 6⟩, ⟨30237420, 9⟩, ⟨30237430, 2⟩, ⟨30237440, 5⟩, ⟨30237450, 8⟩, ⟨30237460, 1⟩,
  ⟨30237461, 8⟩, ⟨30237470, 4⟩, ⟨30237475, 9⟩, ⟨30237480, 7⟩, ⟨30238000, 6⟩]

/-- Art. 1(2), Annex I, main vocabulary: the published check digit for a division 30 number,
    if listed. This lookup uses the table directly. -/
def officeCheckDigit? (number : Nat) : Option Nat :=
  (officeCatalogue.find? (fun c => c.code == number)).map MainCode.check

/-- Art. 1(2), Annex I: membership of a submitted main code in the portion of the official
    catalogue checked here. A well-formed code in another division requires that division's
    catalogue. An invalid code has bad syntax or fails to match the division 30 table. -/
inductive CatalogueStatus where
  | published | invalid | outsideDivision
  deriving DecidableEq, Repr

/-- Art. 1(2), Annex I: check the full main code, including its published check digit.
    `MainCode.wellFormed` continues to check syntax for any division. -/
def MainCode.officeStatus (c : MainCode) : CatalogueStatus :=
  if !c.wellFormed then .invalid
  else if division c.code != 30 then .outsideDivision
  else if officeCheckDigit? c.code == some c.check then .published else .invalid

/-- Art. 1(2), Annex I: parse a printed code using the existing syntax and check its
    division 30 membership. An ill-formed submission cannot match a published code. -/
def officeCodeStatus (text : String) : CatalogueStatus :=
  match MainCode.parse text with
  | none => .invalid
  | some c => c.officeStatus

/-- Art. 1(2), Annex I: a published office code has precisely the check digit of the
    listed item. Sharing the eight-digit number is insufficient. -/
theorem published_office_check_digit {c : MainCode} (ok : c.officeStatus = .published) :
    officeCheckDigit? c.code = some c.check := by
  unfold MainCode.officeStatus at ok
  generalize he : officeCheckDigit? c.code = digit at ok ⊢
  split at ok
  · cases ok
  · split at ok
    · cases ok
    · split at ok
      · rename_i h
        exact beq_iff_eq.mp h
      · cases ok

/-- Art. 1(2), Annex I: a syntactically valid code in another division never receives an
    invalidity finding from the office catalogue. -/
theorem other_division_outside_office (c : MainCode) (wf : c.wellFormed = true)
    (other : division c.code ≠ 30) : c.officeStatus = .outsideDivision := by
  simp [MainCode.officeStatus, wf, other]

/-- Art. 1(2), Annex I: changing only the check digit of a published office item cannot
    yield another published item. -/
theorem published_office_digit_unique (number a b : Nat)
    (ha : (MainCode.mk number a).officeStatus = .published)
    (hb : (MainCode.mk number b).officeStatus = .published) : a = b :=
  Option.some.inj ((published_office_check_digit ha).symm.trans (published_office_check_digit hb))

/-! ## Annex I, point 3: the supplementary vocabulary -/

/-- Annex I, point 3: a section of the supplementary vocabulary (first level, a letter). -/
structure Section where
  /-- The section letter. -/
  letter : Char
  /-- The wording in Annex I. -/
  name : String
  deriving Repr

/-- Annex I, supplementary vocabulary: the 19 sections (A to M and P to U). -/
def sections : List Section := [
  ⟨'A', "materials"⟩,
  ⟨'B', "form, shape, packaging and conditioning"⟩,
  ⟨'C', "materials/products with special qualities and operation mode"⟩,
  ⟨'D', "general, administration"⟩,
  ⟨'E', "users/beneficiaries"⟩,
  ⟨'F', "designated use"⟩,
  ⟨'G', "scale and dimension"⟩,
  ⟨'H', "residual attributes for food, drink and meal"⟩,
  ⟨'I', "residual attributes for construction/works"⟩,
  ⟨'J', "residual attributes for computing, information technology or communication"⟩,
  ⟨'K', "residual attributes for energy and water distribution"⟩,
  ⟨'L', "residual medical and laboratory attributes"⟩,
  ⟨'M', "residual attributes for transport"⟩,
  ⟨'P', "renting services"⟩,
  ⟨'Q', "residual attributes for advertising and legal advisory services"⟩,
  ⟨'R', "residual attributes for research services"⟩,
  ⟨'S', "residual attributes for financial services"⟩,
  ⟨'T', "residual attributes for printing services"⟩,
  ⟨'U', "residual attributes for retail trade services"⟩]

/-- Annex I, point 3: a group of the supplementary vocabulary (second level, a letter within a
    section). -/
structure Group where
  /-- The section letter. -/
  sec : Char
  /-- The group letter. -/
  letter : Char
  /-- The wording in Annex I. -/
  name : String
  deriving Repr

/-- Annex I, supplementary vocabulary: the 43 groups. -/
def groups : List Group := [
  ⟨'A', 'A', "metal and alloy"⟩,
  ⟨'A', 'B', "non-metal"⟩,
  ⟨'B', 'A', "form"⟩,
  ⟨'B', 'B', "shape"⟩,
  ⟨'B', 'C', "packaging and conditioning"⟩,
  ⟨'C', 'A', "materials/products with special qualities"⟩,
  ⟨'C', 'B', "mode of operation"⟩,
  ⟨'D', 'A', "general and administration attributes"⟩,
  ⟨'E', 'A', "users or beneficiaries"⟩,
  ⟨'F', 'A', "educational use"⟩,
  ⟨'F', 'B', "security use"⟩,
  ⟨'F', 'C', "waste use"⟩,
  ⟨'F', 'D', "season use"⟩,
  ⟨'F', 'E', "postal use"⟩,
  ⟨'F', 'F', "cleaning use"⟩,
  ⟨'F', 'G', "other destination use"⟩,
  ⟨'G', 'A', "dimension and power indication"⟩,
  ⟨'G', 'B', "frequency"⟩,
  ⟨'G', 'C', "other indication"⟩,
  ⟨'H', 'A', "attributes for food, drink and meal"⟩,
  ⟨'I', 'A', "attributes for construction/works"⟩,
  ⟨'J', 'A', "attributes for computing, information technology or communication"⟩,
  ⟨'K', 'A', "attributes for energy and water distribution"⟩,
  ⟨'L', 'A', "attributes for medical and laboratory"⟩,
  ⟨'M', 'A', "attributes for designated a type of vehicle"⟩,
  ⟨'M', 'B', "features of vehicle"⟩,
  ⟨'M', 'D', "attributes for special transport"⟩,
  ⟨'M', 'E', "attributes for transport special goods"⟩,
  ⟨'M', 'F', "with using a vehicle"⟩,
  ⟨'P', 'A', "renting or hire services"⟩,
  ⟨'P', 'B', "crew, driver or operator services"⟩,
  ⟨'Q', 'A', "advertising services"⟩,
  ⟨'Q', 'B', "legal advisory services"⟩,
  ⟨'R', 'A', "medical research"⟩,
  ⟨'R', 'B', "economic research services"⟩,
  ⟨'R', 'C', "technology research"⟩,
  ⟨'R', 'D', "research fields"⟩,
  ⟨'S', 'A', "banking services"⟩,
  ⟨'S', 'B', "insurance services"⟩,
  ⟨'S', 'C', "pension services"⟩,
  ⟨'T', 'A', "printing services"⟩,
  ⟨'U', 'A', "retail trade services for food"⟩,
  ⟨'U', 'B', "retail trade services for non-food"⟩]

/-- Annex I, supplementary vocabulary: 19 sections and 43 groups; every group belongs to a
    listed section, and there are no sections N and O. -/
theorem supplementary_counts :
    sections.length = 19 ∧ groups.length = 43 ∧
    groups.all (fun g => sections.any (·.letter == g.sec)) = true ∧
    sections.all (fun s => s.letter != 'N' && s.letter != 'O') = true := by decide

/-- Annex I, point 3: a supplementary vocabulary code: section letter, group letter, two
    subdivision digits and the check digit (data only; see Assumptions). -/
structure SuppCode where
  /-- First level: the section letter. -/
  sec : Char
  /-- Second level: the group letter. -/
  grp : Char
  /-- Third level: the subdivision (two digits). -/
  sub : Nat
  /-- The last digit, which serves to verify the previous ones. -/
  check : Nat
  deriving DecidableEq, Repr

/-- Annex I, point 3: a supplementary code is well formed when its section and group are listed
    and its digits are in range. -/
def SuppCode.wellFormed (c : SuppCode) : Bool :=
  groups.any (fun g => g.sec == c.sec && g.letter == c.grp) && c.sub < 100 && c.check < 10

/-- Annex I, point 3: reads a supplementary code written as in Annex I, e.g. "PA01-7". -/
def SuppCode.parse (s : String) : Option SuppCode :=
  match s.toList with
  | [a, b, c, d, '-', k] =>
    if a.isUpper && b.isUpper then do
      let c' ← digitOf c
      let d' ← digitOf d
      let k' ← digitOf k
      pure ⟨a, b, 10 * c' + d', k'⟩
    else none
  | _ => none

/-- Annex I, point 3: the wording of the section of a supplementary code, if listed. -/
def SuppCode.sectionName (c : SuppCode) : Option String :=
  (sections.find? (·.letter == c.sec)).map (·.name)

/-- Annex I, point 3: the wording of the group of a supplementary code, if listed. -/
def SuppCode.groupName (c : SuppCode) : Option String :=
  (groups.find? (fun g => g.sec == c.sec && g.letter == c.grp)).map (·.name)

/-- Annex I, point 3: a well-formed supplementary code belongs to a listed group, which names
    its section (`supplementary_counts`: every group's section is listed). -/
theorem SuppCode.wellFormed_section (c : SuppCode) (h : c.wellFormed = true) :
    ∃ g ∈ groups, g.sec = c.sec ∧ g.letter = c.grp := by
  simp only [SuppCode.wellFormed, Bool.and_eq_true, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨g, hg, h1, h2⟩, _⟩, _⟩ := h
  exact ⟨g, hg, h1, h2⟩

/-- Annex I, points 2 and 3: the description of the subject of a contract, a main code with
    optional supplementary codes that expand it. -/
structure Description where
  /-- The main vocabulary code. -/
  main : MainCode
  /-- Supplementary vocabulary codes ("may be used to expand the description"). -/
  supplementary : List SuppCode := []
  deriving Repr

/-- Annex I, points 2 and 3: a description is well formed when every code is. -/
def Description.wellFormed (d : Description) : Bool :=
  d.main.wellFormed && d.supplementary.all (·.wellFormed)

/-! ## Listed codes in other acts -/

/-- Helper for Art. 1(1): a code is exactly one of the listed CPV codes. -/
def exactlyListed (listed : List Nat) (c : Nat) : Bool := listed.contains c

/-- Helper for Art. 1(1): a code is one of the listed codes or below one of them in the tree. -/
def underListed (listed : List Nat) (c : Nat) : Bool :=
  listed.any (fun l => decide (IsAncestor l c))

/-- Helper for Art. 1(1): an exactly listed code is under the list. -/
theorem exactlyListed_under (listed : List Nat) (c : Nat) (h : exactlyListed listed c = true) :
    underListed listed c = true := by
  simp only [exactlyListed, List.contains_iff_mem] at h
  simp only [underListed, List.any_eq_true]
  exact ⟨c, h, by simp [ancestor_refl]⟩

/-- Helper for Art. 1(1): counterexample, the two readings differ: 34511100 is under the listed
    34510000 but not listed itself. -/
theorem underListed_not_exactly :
    underListed [34510000] 34511100 = true ∧ exactlyListed [34510000] 34511100 = false := by
  decide

/-! ## Art. 1(1) and C-486/21: the CPV as the single classification -/

/-- Art. 1(1): nomenclatures a contracting authority might refer to. -/
inductive Nomenclature where
  | cpv
  | naceRev2
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1), read with Art. 27 of Directive 2014/23 as in *SHARENGO*, C-486/21, operative
    part point 4: references to nomenclatures must be made using the CPV, not NACE Rev. 2. -/
def mayReferTo (n : Nomenclature) : Bool := n == .cpv

/-- Art. 1(1), C-486/21 point 4: NACE Rev. 2 may not replace the CPV. -/
theorem nace_precluded : mayReferTo .naceRev2 = false := rfl

/-- Art. 1(1), C-486/21 paragraph 73: an incorrect CPV code is in principle of no consequence,
    unless the error evidences an intention to undermine the interests of economic operators
    and so to distort competition. -/
def incorrectCodeMatters (evidencesIntentToDistort : Bool) : Bool := evidencesIntentToDistort

/-! ## Art. 1(3) and Annexes II to IV: correspondence tables -/

/-- Art. 1(3): the classifications with which the CPV is put in correspondence. -/
inductive Classification where
  /-- Statistical Classification of Products by Activity in the EEC. -/
  | cpa
  /-- Provisional Central Product Classification of the United Nations. -/
  | cpcProv
  /-- General Industrial Classification of Economic Activities, NACE Rev. 1. -/
  | naceRev1
  /-- Combined Nomenclature. -/
  | cn
  deriving DecidableEq, Repr

/-- Art. 1(3): the Annex named for each table ("Annexes II, III, IV and V respectively"). -/
def art1_3Annex : Classification → Nat
  | .cpa => 2
  | .cpcProv => 3
  | .naceRev1 => 4
  | .cn => 5

/-- Annexes II to IV as consolidated: II CPV/CPC Prov., III CPV/NACE Rev. 1, IV CPV/CN; no CPA
    table. -/
def consolidatedAnnex : Classification → Option Nat
  | .cpa => none
  | .cpcProv => some 2
  | .naceRev1 => some 3
  | .cn => some 4

/-- Art. 1(3) and Annexes II to IV: for every classification, the Annex named in Art. 1(3) is not
    the one that holds the table in the consolidated text. -/
theorem annex_numbering_mismatch (c : Classification) :
    consolidatedAnnex c ≠ some (art1_3Annex c) := by
  cases c <;> decide

/-- Art. 1(3): an entry of an illustrative correspondence table: a code of the other
    classification and the CPV codes set against it. -/
structure Correspondence where
  /-- The other classification. -/
  source : Classification
  /-- Its code (CN chapter, NACE class, CPC code). -/
  ref : String
  /-- The CPV codes set against it. -/
  cpv : List MainCode
  deriving Repr

/-- Annex IV: CN chapter 1. -/
def cnChapter1 : Correspondence :=
  ⟨.cn, "1", [⟨3000000, 1⟩, ⟨3300000, 2⟩, ⟨3320000, 8⟩]⟩

/-- Annex IV: CN chapter 2. -/
def cnChapter2 : Correspondence :=
  ⟨.cn, "2", [⟨15000000, 8⟩, ⟨15100000, 9⟩, ⟨15110000, 2⟩, ⟨15130000, 8⟩]⟩

/-- Annex III: NACE Rev. 1 class 45.50, renting of construction or demolition equipment with
    operator (the last entry of Annex III). -/
def nace4550 : Correspondence :=
  ⟨.naceRev1, "45.50", [⟨45500000, 2⟩, ⟨45510000, 5⟩, ⟨45520000, 8⟩]⟩

/-- Art. 1(3): a correspondence entry whose CPV codes all lie under its first code. -/
def Correspondence.underFirst (c : Correspondence) : Bool :=
  match c.cpv with
  | [] => true
  | first :: _ => c.cpv.all (fun x => first.above x)

/-- Annexes III and IV: in the transcribed entries every CPV code lies under the first one. -/
theorem transcribed_entries_nested :
    cnChapter1.underFirst = true ∧ cnChapter2.underFirst = true ∧ nace4550.underFirst = true := by
  decide

/-- Annex III and Art. 1(3): the NACE Rev. 1 table covers Section F, construction, and the
    entries transcribed fall in division 45, "Construction work". -/
theorem nace4550_division :
    nace4550.cpv.all (fun c => division c.code == 45) = true ∧
    divisionName ⟨45500000, 2⟩ = some "Construction work" := by decide

/-! ## Arts. 2 and 3: revision of the CPV -/

/-- Art. 2: the procedures for revising the CPV. -/
inductive RevisionProcedure where
  /-- Art. 2 first and second sentences, Art. 3(2): regulatory procedure with scrutiny. -/
  | withScrutiny
  /-- Art. 2 third sentence, Art. 3(3): urgency procedure. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 2: the procedures open to the Commission; the urgency procedure only on imperative
    grounds of urgency, and then at its choice ("may have recourse"). -/
def allowedProcedures (imperativeUrgency : Bool) : List RevisionProcedure :=
  if imperativeUrgency then [.withScrutiny, .urgency] else [.withScrutiny]

/-- Art. 2: the urgency procedure is open only on imperative grounds of urgency. -/
theorem urgency_needs_grounds (u : Bool) (h : RevisionProcedure.urgency ∈ allowedProcedures u) :
    u = true := by
  cases u <;> simp_all [allowedProcedures]

/-- Art. 2: the regulatory procedure with scrutiny is always open. -/
theorem scrutiny_always_allowed (u : Bool) :
    RevisionProcedure.withScrutiny ∈ allowedProcedures u := by
  cases u <;> simp [allowedProcedures]

/-- Art. 3(2) and (3): the paragraphs of Art. 5a of Decision 1999/468/EC that apply. -/
def art5aParagraphs : RevisionProcedure → List Nat
  | .withScrutiny => [1, 2, 3, 4]
  | .urgency => [1, 2, 4, 6]

/-- Art. 3(2) and (3): the other Articles of Decision 1999/468/EC: Art. 7 applies, having regard
    to Art. 8, under both procedures. -/
def otherArticles (_p : RevisionProcedure) : List Nat := [7, 8]

/-- Art. 3(1): the committee assisting the Commission. -/
def committee : String := "Committee established by Council Decision 71/306/EEC"

/-- Art. 3(2) and (3): the urgency procedure replaces Art. 5a(3) by Art. 5a(6). -/
theorem urgency_paragraphs :
    3 ∈ art5aParagraphs .withScrutiny ∧ 3 ∉ art5aParagraphs .urgency ∧
    6 ∈ art5aParagraphs .urgency ∧ 6 ∉ art5aParagraphs .withScrutiny := by decide

/-! ## Art. 4: entry into force -/

/-- Art. 4 and OJ L 340: publication in the Official Journal on 16 December 2002. -/
def published : Date := ⟨2002, 12, 16⟩

/-- Art. 4: entry into force on 16 December 2003. -/
def inForce : Date := ⟨2003, 12, 16⟩

/-- Art. 4: the date of entry into force is exactly twelve months after publication. -/
theorem inForce_twelve_months : published.addMonths 12 = inForce := by decide

/-- Art. 4: the Regulation departs from the default rule (twentieth day after publication). -/
theorem inForce_not_default :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none ≠ inForce := by decide

/-- Art. 4: the Regulation applies from 16 December 2003. -/
def applies (d : Date) : Bool := decide (inForce ≤ d)

/-- Art. 4: once applicable, the Regulation stays applicable. -/
theorem applies_mono {d e : Date} (h : d ≤ e) (hd : applies d = true) : applies e = true := by
  simp only [applies, decide_eq_true_eq] at *
  show inForce.toDays ≤ e.toDays
  have h1 : inForce.toDays ≤ d.toDays := hd
  have h2 : d.toDays ≤ e.toDays := h
  omega

end EuLaw.Procurement.CPV
