import EuLawLean.Time.Calendar
import EuLawLean.Customs.Nomenclature
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.WildlifeTrade
import EuLawLean.Environment.Timber
import EuLawLean.Environment.Deforestation

/-!
# Council Regulation (EC) No 2173/2005 on the establishment of a FLEGT licensing scheme for
  imports of timber into the European Community

Source: consolidated version 02005R2173-20250708 (CELLAR,
<http://publications.europa.eu/resource/celex/02005R2173-20250708>), ELI
<http://data.europa.eu/eli/reg/2005/2173/oj>, OJ L 347, 30.12.2005, p. 1. The consolidation
includes the four amending acts recorded by CELLAR: Regulation (EU) No 657/2014 (OJ L 189,
27.6.2014, p. 108, marker M1: implementing and delegated powers, Arts. 4(2) and (3), 5(9), 10,
11 and 11a), Commission Delegated Regulation (EU) 2016/1387 (OJ L 223, 18.8.2016, p. 1, marker M2:
Indonesia in Annexes I and III), Regulation (EU) 2019/1010 (OJ L 170, 25.6.2019, p. 115, marker
M3: reporting, Arts. 8 and 9) and Commission Delegated Regulation (EU) 2025/530 (OJ L, 2025/530,
20.3.2025, marker M4: Ghana in Annexes I and III). No amending act after the consolidation date
is recorded by CELLAR. No judgment of the Court of Justice is linked to the act by CELLAR; none is
cited. Pending proposals were not checked against their text; none is modelled.

The link with the EU Deforestation Regulation is Art. 10(3) of Regulation (EU) 2023/1115, read in
the consolidated version 02023R1115-20260918 (with Regulations (EU) 2024/3234 and 2025/2650 and
Delegated Regulation (EU) 2026/2102), together with its Art. 3. The link with the EU Timber
Regulation is Art. 3 of Regulation (EU) No 995/2010, as modelled in `EuLaw.Environment.Timber`.

Checked figures and rules:
* Art. 1: the Regulation applies to imports of the timber products of Annexes II and III from the
  partner countries of Annex I, through Partnership Agreements.
* Art. 2(5): a FLEGT licence is shipment-based or market participant-based, issued and validated
  by a partner country's licensing authority; Art. 2(9): goods of a non-commercial nature are not
  timber products; Art. 2(11): "imports" means release for free circulation; Art. 2(13):
  "export" means leaving the territory of a partner country to bring the goods into the Union.
* Art. 3(1): the scheme applies only to imports from partner countries.
* Art. 4(1): imports of timber products exported from partner countries are prohibited unless
  the shipment is covered by a FLEGT licence; Art. 4(2): existing schemes approved by
  implementing act may form the basis of a licence; Art. 4(3): products of species in Annexes A,
  B and C to Regulation (EC) No 338/97 are exempt.
* Art. 5(1): the licence is available to the competent authority when the customs declaration
  for release for free circulation is presented; a market participant licence is accepted as
  long as it remains valid. Art. 5(2) and (3): access for the Commission and for third-party
  monitors, the latter limited by national law. Art. 5(4): risk-based further verification.
  Art. 5(5): in case of doubt, the competent authority may ask the licensing authority.
  Art. 5(6): fees covering the necessary expenses. Art. 5(7): customs may suspend release or
  detain where they have reason to believe the licence may not be valid; the costs are borne by
  the importer unless the Member State determines otherwise. Art. 5(8): effective,
  proportionate and dissuasive penalties. Art. 5(9): implementing acts (examination procedure).
* Art. 6(1): non-compliance with Art. 4(1) is dealt with under national legislation; Art. 6(2):
  Member States notify the Commission of information on circumvention.
* Art. 7: designation of competent authorities; the Commission passes on the licensing
  authorities of Annex I.
* Art. 8(1): information on the previous calendar year published by 30 April each year.
* Art. 9: review by December 2021 and every five years thereafter.
* Art. 10: delegated acts amending Annexes I, II and III, at four-digit heading or six-digit
  subheading level; Annex III amendments only for the corresponding partner country.
* Art. 11: FLEGT Committee, Art. 5 of Regulation (EU) No 182/2011 (examination procedure).
* Art. 11a: delegation for five years from 30 June 2014, report nine months before the end of
  each period, tacit extension unless opposed three months before the end; objection period two
  months, extended by four months at the initiative of Parliament or Council.
* Art. 12: entry into force on the day of publication (30 December 2005).
* Annex I: Ghana (Timber Industry Development Division, Forestry Commission) and Indonesia
  (Licence Information Unit, Ministry of Environment and Forestry, and the verification bodies
  authorised as licensing authorities).
* Annex II: headings 4403, 4406, 4407, 4408 and 4412, irrespective of the partner country.
* Annex III: the 52 rows for Ghana and the 67 rows for Indonesia, with their "ex" conditions and
  the Indonesian rows "prohibited from export under Indonesian law" which "may not be FLEGT
  licensed and therefore may not be imported into the Union" (4403, ex 4404, 4406, unplaned
  ex 4407, ex 4420 90, ex 4421 90 and ex 9702 00).
* Art. 10(3) of Regulation (EU) 2023/1115: wood products within the scope of Regulation (EC)
  No 2173/2005 covered by a valid FLEGT licence from an operational licensing scheme are deemed
  to comply with Art. 3, point (b) (legality) only; points (a) (deforestation-free) and (c) (due
  diligence statement) still apply.

Differences from the figures given with the task: the CITES exemption is Art. 4(3), not Art. 3;
customs release and detention are Art. 5(7) and penalties Art. 5(8), there being no separate
penalties article; the link with the EUDR is Art. 10(3) of Regulation (EU) 2023/1115 and deems
compliance with its Art. 3(b) only, not with due diligence as a whole. The Regulation sets no
validity period for FLEGT licences (Art. 5(1) only refers to the licence remaining valid; the
period is set by the Partnership Agreements and implementing rules, not read in this run): the
expiry date is an input. Regulation (EU) 2019/1010 changed Arts. 8 and 9 (reporting), not the
licensing rules. There is no explicit transit exemption: goods in transit are outside the scheme
because only release for free circulation is an "import" (Art. 2(11)).

Assumptions:
* Annex III: the four-digit lines of the Ghana table are headings of the six-digit rows below
  them, not rows of their own. Codes are compared as written in the Annex. The Indonesian table
  (2016) uses an older HS version than the Ghana table (2025): for instance `4412 32`,
  `4412 94` and `4412 99`, `ex 9403 90` and `ex 9406 00` against `4412 33` and `4412 34`,
  `4412 51` to `4412 99` and `9403 91`. No concordance is modelled, so an Indonesian good
  declared under a current code that differs from the Annex code and lies outside the Annex II
  headings (for example furniture parts under `9403 91`) comes out as not listed.
* Annex III (Indonesia), `ex 4404`: the row describing hoopwood, poles, piles, pickets and sticks
  is read as the whole of heading 4404 other than the chipwood of the `ex 4404 10` and
  `ex 4404 20` rows.
* Annex III "ex" rows: the condition is an input of the product (bamboo, rattan, non-wooden or
  recycled material, planed, of wood, or the specific description of the row, `Kind`).
* A product of an Annex III row marked as not licensable cannot be covered by a valid licence,
  whatever document accompanies it.
* "Exported from partner countries" (Art. 4(1)) is read through Art. 2(13): the shipment leaves
  the territory of a partner country to be brought into the Union; origin is not tested.
* A partner country is in Annex I only once its licensing scheme is operational, so an Annex I
  listing is the "operational licensing scheme" of Art. 10(3) of Regulation (EU) 2023/1115.
* Art. 11a(2): the five-year periods end on 30 June 2019, 2024, 2029 and so on, and "nine months"
  and "three months" before the end are counted back on the calendar.
* Art. 9: "by December" is read as by 31 December of the year.
-/

namespace EuLaw.Environment.FLEGT

open EuLaw.Time
open EuLaw.Customs.Nomenclature (heading hs6)

/-! ## Dates: Arts. 8, 9, 11a and 12 -/

/-- Art. 12: publication in OJ L 347, 30.12.2005. -/
def published : Date := ⟨2005, 12, 30⟩

/-- Art. 12: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 12: the Regulation entered into force on 30 December 2005. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2005, 12, 30⟩ := by decide

/-- Art. 8(1): information on calendar year `y` is made available by 30 April of year `y + 1`. -/
def reportDeadline (y : Nat) : Date := ⟨y + 1, 4, 30⟩

/-- Art. 8(1): the deadline falls after the end of the reported year. -/
theorem reportDeadline_after_year (y : Nat) (hy : 1 ≤ y) :
    (⟨y, 12, 31⟩ : Date) < reportDeadline y := by
  apply Date.toDays_lt_of_key_lt
  · simp [Date.Valid, daysInMonth]; omega
  · simp [reportDeadline, Date.Valid, daysInMonth]
  · show y * 10000 + 12 * 100 + 31 < (y + 1) * 10000 + 4 * 100 + 30
    omega

/-- Art. 9: the `k`-th review (k = 0 for the first) is due by December of 2021 + 5k (read as
31 December). -/
def reviewDeadline (k : Nat) : Date := ⟨2021 + 5 * k, 12, 31⟩

/-- Art. 9: whether year `y` is a review year. -/
def isReviewYear (y : Nat) : Bool := 2021 ≤ y && (y - 2021) % 5 == 0

/-- Art. 9: the review deadlines fall in review years. -/
theorem reviewDeadline_isReviewYear (k : Nat) : isReviewYear (reviewDeadline k).year = true := by
  simp [isReviewYear, reviewDeadline]

/-- Art. 11a(2): start of the delegation of power, 30 June 2014. -/
def delegationStart : Date := ⟨2014, 6, 30⟩

/-- Art. 11a(2): end of the `k`-th five-year period (k = 0 for the first). -/
def periodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 11a(2): the Commission report is due nine months before the end of the period. -/
def delegationReportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 11a(2): Parliament or Council may oppose the tacit extension up to three months before
the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 11a(2): the first period ends on 30 June 2019, the report being due by
30 September 2018 and opposition possible until 30 March 2019. -/
theorem firstPeriod :
    periodEnd 0 = ⟨2019, 6, 30⟩ ∧ delegationReportDeadline 0 = ⟨2018, 9, 30⟩ ∧
      oppositionDeadline 0 = ⟨2019, 3, 30⟩ := by decide

/-- Art. 11a(2): the current (third) period ends on 30 June 2029. -/
theorem thirdPeriod : periodEnd 2 = ⟨2029, 6, 30⟩ := by decide

/-- Art. 11a(2): for the first three periods, report, opposition and end are in that order. -/
theorem delegation_order :
    ∀ k, k < 3 → delegationReportDeadline k < oppositionDeadline k ∧
      oppositionDeadline k < periodEnd k := by decide

/-- Art. 11a(5): end of the objection period for a delegated act notified on `notified`, two
months, extended by four months at the initiative of Parliament or Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 2)

/-- Art. 11a(5): the extension never shortens the objection period. -/
theorem objectionEnd_extended_le (n : Date) (hn : n.Valid) :
    objectionEnd n false ≤ objectionEnd n true := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hn _) (Date.addMonths_valid hn _)
  have h1 := daysInMonth_le ((n.year * 12 + (n.month - 1) + 2) / 12)
    ((n.year * 12 + (n.month - 1) + 2) % 12 + 1)
  simp only [Bool.false_eq_true, ↓reduceIte, Date.addMonths, Date.key]
  have h2 := Nat.min_le_right n.day (daysInMonth ((n.year * 12 + (n.month - 1) + 2) / 12)
    ((n.year * 12 + (n.month - 1) + 2) % 12 + 1))
  omega

/-! ## Annex I: partner countries -/

/-- Art. 2(2) and Annex I: the partner countries. -/
inductive PartnerCountry where
  /-- The Republic of Ghana (Delegated Regulation (EU) 2025/530). -/
  | ghana
  /-- The Republic of Indonesia (Delegated Regulation (EU) 2016/1387). -/
  | indonesia
  deriving DecidableEq, Repr

/-- Annex I: the list of partner countries. -/
def annexI : List PartnerCountry := [.ghana, .indonesia]

/-- Annex I: every partner country is listed. -/
theorem annexI_complete (p : PartnerCountry) : p ∈ annexI := by cases p <;> decide

/-- Annex I and Arts. 2(7) and 7(2): the designated licensing authority. -/
def PartnerCountry.licensingAuthority : PartnerCountry → String
  | .ghana => "Timber Industry Development Division, Forestry Commission (Ghana)"
  | .indonesia =>
    "Licence Information Unit (LIU), Ministry of Environment and Forestry (Indonesia), " ++
      "and the verification bodies authorised as licensing authorities"

/-- Arts. 2(13) and 4(1): the country from whose territory the shipment is exported. -/
inductive Origin where
  /-- A partner country of Annex I. -/
  | partner (p : PartnerCountry)
  /-- Any other country. -/
  | other
  deriving DecidableEq, Repr

/-! ## Annexes II and III: timber products -/

/-- Annex II: the headings to which the scheme applies irrespective of the partner country. -/
def annexII : List Nat := [4403, 4406, 4407, 4408, 4412]

/-- Annex II: the eight-digit CN code `c` falls under an Annex II heading. -/
def inAnnexII (c : Nat) : Bool := annexII.contains (heading c)

/-- Annex III: the specific descriptions used by some Indonesian "ex" rows. -/
inductive Kind where
  /-- Ex 4404 10 and ex 4404 20: chipwood and the like. -/
  | chipwood
  /-- Ex 4404: hoopwood, split poles, piles, pickets, stakes and sticks (not licensable; the row
  is read as every 4404 product other than chipwood). -/
  | hoopwoodPolesSticks
  /-- Ex 4420 90, ex 4421 90 and ex 9702 00: wood in the form of logs or squared logs with a
  simple surface process, without significant added value (not licensable). -/
  | simpleLogCarving
  /-- Ex 4421 90: match splints and wooden paving blocks. -/
  | matchSplintsOrPavingBlocks
  /-- Ex 9403 90: parts, other (HS 9403 90 90 in Indonesia). -/
  | otherFurnitureParts
  deriving DecidableEq, Repr

/-- Annexes II and III: a good presented for import, by CN code and the attributes on which the
"ex" rows of Annex III depend. -/
structure Product where
  /-- Eight-digit CN code (as built by `EuLaw.Customs.Nomenclature.cn`). -/
  cn : Nat
  /-- Made from bamboo. -/
  bamboo : Bool := false
  /-- Made from rattan. -/
  rattan : Bool := false
  /-- Paper from non-wooden or recycled material (Annex III, Indonesia, Chapter 48, note 2). -/
  nonWoodenOrRecycled : Bool := false
  /-- Of wood (Indonesia, ex 9406 00). -/
  ofWood : Bool := true
  /-- Planed, sanded or end-jointed (Indonesia, the two ex 4407 rows). -/
  planed : Bool := true
  /-- The specific description matched, for rows defined by one. -/
  kind : Option Kind := none
  deriving DecidableEq, Repr

/-- Annex III: the condition attached to an "ex" row. -/
inductive ExCond where
  /-- The whole heading or subheading. -/
  | whole
  /-- "Not from bamboo or rattan". -/
  | notBambooRattan
  /-- "Not from rattan". -/
  | notRattan
  /-- "Not from non-wooden nor recycled material". -/
  | notNonWoodenRecycled
  /-- Planed, sanded or end-jointed. -/
  | planed
  /-- Not planed, not sanded or not end-jointed. -/
  | notPlaned
  /-- "Of wood". -/
  | ofWood
  /-- The specific description `k`. -/
  | kind (k : Kind)
  /-- The specific description `k`, not from bamboo or rattan. -/
  | kindNotBambooRattan (k : Kind)
  /-- Anything but the specific description `k`. -/
  | notKind (k : Kind)
  deriving DecidableEq, Repr

/-- Annex III: whether a product meets the condition of a row. -/
def ExCond.holds (c : ExCond) (p : Product) : Bool :=
  match c with
  | .whole => true
  | .notBambooRattan => !p.bamboo && !p.rattan
  | .notRattan => !p.rattan
  | .notNonWoodenRecycled => !p.nonWoodenOrRecycled
  | .planed => p.planed
  | .notPlaned => !p.planed
  | .ofWood => p.ofWood
  | .kind k => p.kind == some k
  | .kindNotBambooRattan k => p.kind == some k && !p.bamboo && !p.rattan
  | .notKind k => p.kind != some k

/-- Annex III: a row, at four-digit heading or six-digit subheading level. -/
structure Entry where
  /-- The heading (four digits) or subheading (six digits). -/
  code : Nat
  /-- The "ex" condition. -/
  ex : ExCond := .whole
  /-- False for the Indonesian rows that "may not be FLEGT licensed". -/
  licensable : Bool := true
  deriving DecidableEq, Repr

/-- Annex III: whether a row covers a product. -/
def Entry.covers (e : Entry) (p : Product) : Bool :=
  (if e.code < 10000 then heading p.cn == e.code else hs6 p.cn == e.code) && e.ex.holds p

/-- Annex III: helper for a whole row. -/
def whole (c : Nat) : Entry := { code := c }

/-- Annex III: helper for a row "not from bamboo or rattan". -/
def nbr (c : Nat) : Entry := { code := c, ex := .notBambooRattan }

/-- Annex III: helper for a row "not from rattan". -/
def nr (c : Nat) : Entry := { code := c, ex := .notRattan }

/-- Annex III: helper for a Chapter 48 row "not from non-wooden nor recycled material". -/
def paper (c : Nat) : Entry := { code := c, ex := .notNonWoodenRecycled }

/-- Annex III: the rows for the Republic of Ghana (Delegated Regulation (EU) 2025/530). -/
def annexIIIGhana : List Entry :=
  [whole 440311, whole 440312, whole 440349,
   whole 440611, whole 440612, whole 440691, whole 440692,
   whole 440711, whole 440719, whole 440721, whole 440727, whole 440728, whole 440729, nbr 440799,
   whole 440810, whole 440839, nbr 440890,
   whole 440910, whole 440922, nr 440929,
   whole 441231, whole 441233, whole 441234, whole 441239, nr 441251, nr 441252, nr 441259,
   nr 441291, nr 441292, nr 441299,
   whole 441811, nbr 441819, whole 441821, nbr 441829, nbr 441840, nbr 441850, nbr 441830,
   whole 441874, whole 441875, nbr 441879, nbr 441881, nbr 441882, nbr 441883, nbr 441889,
   nr 441892, nr 441899,
   nbr 940191, whole 940330, whole 940340, whole 940350, whole 940360, nbr 940391]

/-- Annex III: the rows for the Republic of Indonesia (Delegated Regulation (EU) 2016/1387). -/
def annexIIIIndonesia : List Entry :=
  [whole 440121, nbr 440122, { code := 4403, licensable := false },
   { code := 440410, ex := .kind .chipwood }, { code := 440420, ex := .kind .chipwood },
   { code := 4404, ex := .notKind .chipwood, licensable := false },
   { code := 4406, licensable := false },
   { code := 4407, ex := .planed }, { code := 4407, ex := .notPlaned, licensable := false },
   whole 440810, whole 440831, whole 440839, nbr 440890,
   whole 440910, nr 440929,
   nbr 441011, nbr 441012, nbr 441019, nbr 4411,
   whole 441231, whole 441232, whole 441239, nr 441294, nr 441299,
   nbr 4413, nbr 4414, nbr 4415, nbr 4416, nbr 4417, nbr 4418, nbr 4419,
   { code := 442090, ex := .kind .simpleLogCarving, licensable := false },
   { code := 442190, ex := .kindNotBambooRattan .matchSplintsOrPavingBlocks },
   { code := 442190, ex := .kind .simpleLogCarving, licensable := false },
   whole 4701, whole 4702, whole 4703, whole 4704, whole 4705,
   paper 4802, paper 4803, paper 4804, paper 4805, paper 4806, paper 4807, paper 4808,
   paper 4809, paper 4810, paper 4811, paper 4812, paper 4813, paper 4814, paper 4816,
   paper 4817, paper 4818, paper 4821, paper 4822, paper 4823,
   whole 940161, whole 940169, whole 940330, whole 940340, whole 940350, whole 940360,
   { code := 940390, ex := .kind .otherFurnitureParts }, { code := 940600, ex := .ofWood },
   { code := 970200, ex := .kind .simpleLogCarving, licensable := false }]

/-- Annex III: the rows for a partner country. -/
def annexIII : PartnerCountry → List Entry
  | .ghana => annexIIIGhana
  | .indonesia => annexIIIIndonesia

/-- Annex III: 52 rows for Ghana and 67 for Indonesia. -/
theorem annexIII_length :
    (annexIII .ghana).length = 52 ∧ (annexIII .indonesia).length = 67 := by decide

/-- Art. 10(2) and (3): an amendment uses a four-digit heading or six-digit subheading. -/
def amendmentCodeOk (c : Nat) : Bool :=
  (1000 ≤ c && c < 10000) || (100000 ≤ c && c < 1000000)

/-- Art. 10(2) and (3): every row of Annexes II and III is at heading or subheading level. -/
theorem annexes_levels :
    annexII.all amendmentCodeOk = true ∧
      ∀ p, (annexIII p).all (fun e => amendmentCodeOk e.code) = true := by
  refine ⟨by decide, ?_⟩
  intro p; cases p <;> decide

/-- Arts. 1(3) and 2(9), Annexes II and III: the product is a timber product for imports from
partner country `p`. -/
def Product.listedFor (x : Product) (p : PartnerCountry) : Bool :=
  inAnnexII x.cn || (annexIII p).any (fun e => e.covers x)

/-- Annex III (Indonesia): the product may be FLEGT licensed, that is it falls under no row that
"may not be FLEGT licensed". -/
def Product.licensableFrom (x : Product) (p : PartnerCountry) : Bool :=
  !(annexIII p).any (fun e => !e.licensable && e.covers x)

/-- Annex II: its headings are timber products whatever the partner country. -/
theorem annexII_any_partner (x : Product) (p : PartnerCountry) (h : inAnnexII x.cn = true) :
    x.listedFor p = true := by
  simp [Product.listedFor, h]

/-- Annex III: every Ghana row is licensable. -/
theorem ghana_all_licensable (x : Product) : x.licensableFrom .ghana = true := by
  have : ∀ e ∈ annexIIIGhana, e.licensable = true := by decide
  simp only [Product.licensableFrom, annexIII, Bool.not_eq_true', List.any_eq_false]
  intro e he
  simp [this e he]

/-- Annex II and Annex III (Indonesia), non-vacuity witness: Indonesian tropical logs (4403 49)
are listed through Annex II but may not be FLEGT licensed. -/
theorem indonesianLogs_listed_not_licensable :
    ({ cn := 44034985 } : Product).listedFor .indonesia = true ∧
      ({ cn := 44034985 } : Product).licensableFrom .indonesia = false := by decide

/-- Annex III (counterexample to a partner-independent list): tropical continuously shaped wood
(4409 22) is listed for Ghana but not for Indonesia; chemical wood pulp (4703) the reverse. -/
theorem annexIII_partner_specific :
    ({ cn := 44092291 } : Product).listedFor .ghana = true ∧
      ({ cn := 44092291 } : Product).listedFor .indonesia = false ∧
      ({ cn := 47032100 } : Product).listedFor .indonesia = true ∧
      ({ cn := 47032100 } : Product).listedFor .ghana = false := by decide

/-- Annex III (Indonesia): a 4404 product without a specific description is listed and not
licensable; chipwood is licensable. -/
theorem indonesia4404 :
    ({ cn := 44049000 } : Product).listedFor .indonesia = true ∧
      ({ cn := 44049000 } : Product).licensableFrom .indonesia = false ∧
      ({ cn := 44041000, kind := some .chipwood } : Product).licensableFrom .indonesia = true := by
  decide

/-! ## Licences: Arts. 2(5), 4 and 5 -/

/-- Art. 2(5): the two kinds of FLEGT licence. -/
inductive LicenceKind where
  /-- Shipment-based. -/
  | shipment
  /-- Market participant-based. -/
  | marketParticipant
  deriving DecidableEq, Repr

/-- Art. 2(5): a FLEGT licence. -/
structure Licence where
  /-- Shipment-based or market participant-based. -/
  kind : LicenceKind
  /-- The partner country whose licensing authority issued it. -/
  issuedBy : PartnerCountry
  /-- Duly issued and validated by that licensing authority, in the standard format (checked
  against the specimens of Art. 7(2)). -/
  authentic : Bool := true
  /-- Last day of validity (set outside this Regulation, an input). -/
  validUntil : Date
  /-- It refers to this shipment (shipment licence) or to the market participant shipping it
  (market participant licence). -/
  coversShipment : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1): the licence is valid on date `d`. -/
def Licence.validOn (l : Licence) (d : Date) : Bool := l.authentic && decide (d ≤ l.validUntil)

/-- Art. 5(1): a licence valid on a date is valid on every earlier date. -/
theorem Licence.validOn_anti (l : Licence) {d d' : Date} (h : d' ≤ d)
    (hv : l.validOn d = true) : l.validOn d' = true := by
  simp only [Licence.validOn, Bool.and_eq_true, decide_eq_true_eq] at *
  have h1 : d'.toDays ≤ d.toDays := h
  have h2 : d.toDays ≤ l.validUntil.toDays := hv.2
  exact ⟨hv.1, show d'.toDays ≤ l.validUntil.toDays by omega⟩

/-- Arts. 4(3) and 2(9), Regulation (EC) No 338/97: species in Annexes A, B or C are exempt. -/
def citesExempt : Option WildlifeTrade.Annex → Bool
  | some .A | some .B | some .C => true
  | _ => false

/-- Arts. 2(11), 4 and 5: a shipment presented to customs. -/
structure Shipment where
  /-- The timber product. -/
  product : Product
  /-- Art. 2(13): the country of export. -/
  exportedFrom : Origin
  /-- Art. 2(11): declared for release for free circulation (false for transit, warehousing and
  other procedures). -/
  releaseForFreeCirculation : Bool := true
  /-- Art. 2(9): goods of a non-commercial nature. -/
  nonCommercial : Bool := false
  /-- Art. 4(3): the Annex of Regulation (EC) No 338/97 listing the species, if any. -/
  citesAnnex : Option WildlifeTrade.Annex := none
  /-- Art. 5(1): date on which the customs declaration is presented. -/
  declared : Date
  /-- Art. 5(1): the licence available to the competent authority at that time, if any. -/
  licence : Option Licence := none
  deriving Repr

/-- Arts. 1(3) and 3(1): the product is listed for the partner country of export. -/
def Shipment.listed (s : Shipment) : Bool :=
  match s.exportedFrom with
  | .partner p => s.product.listedFor p
  | .other => false

/-- Art. 4(1), with Arts. 2(9), 2(11), 3(1) and 4(3): the import needs a FLEGT licence. -/
def Shipment.licenceRequired (s : Shipment) : Bool :=
  s.listed && s.releaseForFreeCirculation && !s.nonCommercial && !citesExempt s.citesAnnex

/-- Annex III (Indonesia): the product may be FLEGT licensed. -/
def Shipment.licensable (s : Shipment) : Bool :=
  match s.exportedFrom with
  | .partner p => s.product.licensableFrom p
  | .other => false

/-- Arts. 2(5) and 5(1): the licence available at the declaration was issued by the partner
country of export, covers the shipment and is valid on the declaration date (for a market
participant licence: "as long as the market participant's licence remains valid"). -/
def Shipment.licenceValid (s : Shipment) : Bool :=
  match s.exportedFrom, s.licence with
  | .partner p, some l => l.issuedBy == p && l.coversShipment && l.validOn s.declared
  | _, _ => false

/-- Art. 4(1): the import is allowed. -/
def Shipment.importAllowed (s : Shipment) : Bool :=
  !s.licenceRequired || (s.licensable && s.licenceValid)

/-- Art. 3(1): no licence is needed for exports from a country outside Annex I. -/
theorem nonPartner_free (s : Shipment) (h : s.exportedFrom = .other) :
    s.licenceRequired = false := by
  simp [Shipment.licenceRequired, Shipment.listed, h]

/-- Art. 4(3): CITES Annex A, B or C species are exempt. -/
theorem cites_free (s : Shipment) (h : citesExempt s.citesAnnex = true) :
    s.licenceRequired = false := by
  simp [Shipment.licenceRequired, h]

/-- Art. 4(3) (counterexample): Annex D of Regulation (EC) No 338/97 gives no exemption. -/
theorem citesD_not_exempt : citesExempt (some .D) = false := rfl

/-- Art. 2(11): goods not declared for release for free circulation (for instance in transit)
are not imports. -/
theorem transit_free (s : Shipment) (h : s.releaseForFreeCirculation = false) :
    s.importAllowed = true := by
  simp [Shipment.importAllowed, Shipment.licenceRequired, h]

/-- Art. 2(9): goods of a non-commercial nature are not timber products. -/
theorem nonCommercial_free (s : Shipment) (h : s.nonCommercial = true) :
    s.importAllowed = true := by
  simp [Shipment.importAllowed, Shipment.licenceRequired, h]

/-- Art. 4(1): without a licence a shipment needing one is refused. -/
theorem no_licence_refused (s : Shipment) (h1 : s.licenceRequired = true)
    (h2 : s.licence = none) : s.importAllowed = false := by
  have : s.licenceValid = false := by
    unfold Shipment.licenceValid; rw [h2]; split <;> simp_all
  simp [Shipment.importAllowed, h1, this]

/-- Annex III (Indonesia): a product that may not be FLEGT licensed and needs a licence cannot be
imported, whatever document accompanies it. -/
theorem not_licensable_refused (s : Shipment) (h1 : s.licenceRequired = true)
    (h2 : s.licensable = false) : s.importAllowed = false := by
  simp [Shipment.importAllowed, h1, h2]

/-- Art. 5(1): a licence expired on the declaration date is not valid. -/
theorem expired_not_valid (s : Shipment) (l : Licence) (hl : s.licence = some l)
    (h : l.validUntil < s.declared) : s.licenceValid = false := by
  have hv : l.validOn s.declared = false := by
    have h1 : l.validUntil.toDays < s.declared.toDays := h
    have h2 : ¬ (s.declared ≤ l.validUntil) := fun h3 => by
      have h4 : s.declared.toDays ≤ l.validUntil.toDays := h3
      omega
    simp [Licence.validOn, h2]
  unfold Shipment.licenceValid
  rw [hl]
  split
  · rename_i heq; cases heq; simp [hv]
  · rfl

/-- Art. 4(1), non-vacuity witness: a Ghanaian furniture shipment needs a licence and is allowed
with a valid one. -/
theorem witness_licensed_import :
    let s : Shipment :=
      { product := { cn := 94036010 }, exportedFrom := .partner .ghana, declared := ⟨2026, 2, 2⟩,
        licence := some { kind := .shipment, issuedBy := .ghana, validUntil := ⟨2026, 3, 31⟩ } }
    s.licenceRequired = true ∧ s.importAllowed = true ∧
      ({ s with licence := none }).importAllowed = false := by decide

/-- Art. 4(1): the import is allowed exactly when no licence is needed or a valid licence covers
a licensable product. -/
theorem importAllowed_iff (s : Shipment) :
    s.importAllowed = true ↔
      s.licenceRequired = false ∨ (s.licensable = true ∧ s.licenceValid = true) := by
  simp [Shipment.importAllowed]

/-- Art. 5(1) (monotonicity): a licence valid on a date stays valid if its expiry is later. -/
theorem Licence.validOn_mono_until (l : Licence) (d u : Date) (hu : l.validUntil ≤ u)
    (h : l.validOn d = true) : { l with validUntil := u }.validOn d = true := by
  simp only [Licence.validOn, Bool.and_eq_true, decide_eq_true_eq] at *
  have h1 : l.validUntil.toDays ≤ u.toDays := hu
  have h2 : d.toDays ≤ l.validUntil.toDays := h.2
  exact ⟨h.1, show d.toDays ≤ u.toDays by omega⟩

/-! ## Verification and customs: Arts. 5 and 6 -/

/-- Arts. 5(4), 5(5) and 5(7): what the authorities know about a shipment. -/
structure Check where
  /-- Art. 5(4): selected for further verification under the risk-based approach. -/
  riskSelected : Bool := false
  /-- Art. 5(5): doubt as to the validity of the licence. -/
  doubt : Bool := false
  /-- Art. 5(7): reason to believe that the licence may not be valid. -/
  reasonToBelieveInvalid : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 5 and 6: the measure taken at customs (the measures of Art. 5(4), (5) and (7) are
discretionary; this is the most protective measure the text allows). -/
inductive Step where
  /-- Release for free circulation. -/
  | release
  /-- Art. 5(4): further verification. -/
  | verify
  /-- Art. 5(5): request for additional verification by the licensing authority. -/
  | askLicensingAuthority
  /-- Art. 5(7): suspension of release or detention. -/
  | suspendOrDetain
  /-- Art. 6(1): action under national legislation where Art. 4(1) is not fulfilled. -/
  | nationalAction
  deriving DecidableEq, Repr

/-- Arts. 4(1), 5(4), 5(5), 5(7) and 6(1): the customs step for a shipment. -/
def customsStep (s : Shipment) (c : Check) : Step :=
  if !s.licenceRequired then .release
  else if !(s.licensable && s.licenceValid) then .nationalAction
  else if c.reasonToBelieveInvalid then .suspendOrDetain
  else if c.doubt then .askLicensingAuthority
  else if c.riskSelected then .verify
  else .release

/-- Arts. 4(1) and 6(1): release is reached only for allowed imports. -/
theorem release_only_if_allowed (s : Shipment) (c : Check) (h : customsStep s c = .release) :
    s.importAllowed = true := by
  unfold customsStep at h
  simp only [Shipment.importAllowed]
  by_cases h1 : s.licenceRequired <;> by_cases h2 : (s.licensable && s.licenceValid) <;>
    simp_all <;> split at h <;> simp_all

/-- Art. 5(7): who bears the costs incurred while the verification is completed. -/
inductive CostBearer where
  /-- The importer. -/
  | importer
  /-- As the Member State concerned determines otherwise. -/
  | asMemberStateDetermines
  deriving DecidableEq, Repr

/-- Art. 5(7): the costs fall on the importer unless the Member State determines otherwise. -/
def detentionCosts (memberStateDeterminesOtherwise : Bool) : CostBearer :=
  if memberStateDeterminesOtherwise then .asMemberStateDetermines else .importer

/-- Art. 5(6): a fee is lawful if it does not exceed the necessary expenses (in cents). -/
def feeLawful (fee expenses : Nat) : Bool := fee ≤ expenses

/-- Art. 5(3): data are given to third-party monitors save those national law forbids to
communicate. -/
def monitorAccess (requested : List String) (forbiddenByNationalLaw : String → Bool) :
    List String :=
  requested.filter (fun d => !forbiddenByNationalLaw d)

/-- Art. 5(3): nothing forbidden by national law is ever given. -/
theorem monitorAccess_safe (r : List String) (f : String → Bool) (d : String)
    (h : d ∈ monitorAccess r f) : f d = false := by
  simp [monitorAccess] at h
  exact h.2

/-- Art. 5(2): the Commission gets access when problems impair the operation of the scheme. -/
def commissionAccess (problemsImpairOperation : Bool) : Bool := problemsImpairOperation

/-- Art. 5(8): national penalties, assessed qualitatively. -/
structure Penalties where
  /-- Effective. -/
  effective : Bool
  /-- Proportionate. -/
  proportionate : Bool
  /-- Dissuasive. -/
  dissuasive : Bool
  deriving DecidableEq, Repr

/-- Art. 5(8): the penalties meet the three requirements. -/
def Penalties.adequate (p : Penalties) : Bool := p.effective && p.proportionate && p.dissuasive

/-- Art. 6(2): Member States notify the Commission of any information suggesting circumvention. -/
def notifyCommission (circumventionInformation : Bool) : Bool := circumventionInformation

/-- Art. 4(2): an existing scheme may form the basis of a licence once approved by implementing
act after assessment of legality and reliable tracking. -/
def schemeMayFormBasis (guaranteesLegality reliableTracking approved : Bool) : Bool :=
  guaranteesLegality && reliableTracking && approved

/-- Arts. 5(9), 8(2) and 11(3): implementing acts follow Art. 5 of Regulation (EU) No 182/2011
(examination procedure). -/
def implementingProcedureArticle : Nat := 5

/-! ## Links with the EUTR and the EUDR -/

/-- Art. 3 of Regulation (EU) No 995/2010: the FLEGT conditions of the EUTR for this shipment. -/
def Shipment.toEutr (s : Shipment) : Timber.Flegt :=
  { listedProduct := s.listed
    partnerCountry := match s.exportedFrom with | .partner _ => true | .other => false
    complies := s.licensable && s.licenceValid }

/-- Art. 3 of Regulation (EU) No 995/2010: timber of a licensed import is considered legally
harvested. -/
theorem licensed_legal_eutr (s : Shipment) (h1 : s.listed = true) (h2 : s.licensable = true)
    (h3 : s.licenceValid = true) : s.toEutr.deemsLegal = true := by
  unfold Shipment.toEutr Timber.Flegt.deemsLegal
  cases hs : s.exportedFrom <;> simp_all [Shipment.listed]

/-- Art. 10(3) of Regulation (EU) 2023/1115: the shipment falls within the scope of this
Regulation and is covered by a valid FLEGT licence from an operational scheme (Annex I). -/
def Shipment.flegtCovered (s : Shipment) : Bool := s.listed && s.licensable && s.licenceValid

/-- Art. 10(3) of Regulation (EU) 2023/1115: legality under its Art. 3(b) is deemed for licensed
wood products, or shown by other evidence. -/
def eudrLegality (s : Shipment) (otherEvidence : Bool) : Bool :=
  Deforestation.legalityDeemed s.flegtCovered otherEvidence

/-- Art. 3 of Regulation (EU) 2023/1115: all three conditions (a) deforestation-free,
(b) legality and (c) due diligence statement. -/
def eudrArt3 (s : Shipment) (deforestationFree otherEvidence statement : Bool) : Bool :=
  deforestationFree && eudrLegality s otherEvidence && statement

/-- Art. 10(3) of Regulation (EU) 2023/1115: a FLEGT-covered shipment meets Art. 3(b). -/
theorem flegt_eudr_legality (s : Shipment) (h : s.flegtCovered = true) :
    eudrLegality s false = true := by
  simp [eudrLegality, Deforestation.legalityDeemed, h]

/-- Art. 10(3) of Regulation (EU) 2023/1115 (counterexample): a FLEGT licence does not make a
product deforestation-free; Art. 3 still fails without point (a). -/
theorem flegt_not_deforestation_free (s : Shipment) (statement : Bool) :
    eudrArt3 s false true statement = false := by
  simp [eudrArt3]

end EuLaw.Environment.FLEGT
