import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Common marketing standards for certain fishery products: Council Regulation (EC)
No 2406/96

Source: Council Regulation (EC) No 2406/96 of 26 November 1996 laying down common
marketing standards for certain fishery products, OJ L 334, 23.12.1996, p. 1, ELI
<http://data.europa.eu/eli/reg/1996/2406/oj>, consolidated version
01996R2406-20050602, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the definitions (marketing, lot, fishing grounds, presentation, visible
  parasite); the freshness rules without prejudice to the health Directive 91/493/EEC.
* Art. 2: products may be marketed only if they meet the standards, except small
  quantities sold directly by inshore fishermen to retailers or consumers.
* Art. 3 (as amended by Regulations 2578/2000 and 790/2005): four product groups, saltwater
  fish of CN 0302 (38 indents, striped or red mullet, black sea bream and sprat added),
  crustaceans of CN 0306 (3 indents), cephalopods of CN 0307 (cuttlefish) and, of CN 0307,
  common scallop and common whelk; the standards comprise freshness and size categories.
* Art. 5: a lot is of uniform freshness, except a small lot, placed in its lowest category;
  the category is marked in characters at least 5 cm high.
* Art. 6: a category B lot is ineligible for withdrawal aid; Extra is free of pressure marks,
  injuries, blemishes and bad discolouration; A tolerates a very small proportion of slight
  pressure marks and superficial injuries; B a small proportion of more serious ones, fish
  still free of blemishes and bad discolouration; visible parasites are taken into account.
* Art. 8: size categories by the Annex II scale, uniform size except a small lot, placed in its
  lowest category; size and presentation marked at least 5 cm high, with the net weight in
  kilograms unless standard boxes are shown to match their presumed contents.
* Art. 11: imports from third countries only in packages marked with seven items, the country
  of origin in Roman letters at least 20 mm high; direct landings from third-country vessels
  follow the rules for Community catches.
* Art. 12: the industry grades with experts designated by the trade organisations, under
  Member State controls; failing that procedure, the national authorities may grade.
* Art. 4: the freshness category by lot: Extra, A or B for fish, selachii, cephalopods
  and Norway lobsters; Extra or A for shrimps; live Norway lobsters in E.
* Art. 7: the size table, with the kg per fish bounds, e.g. Atlantic herring of size 1
  at 0,250 kg and over.
* Art. 9: sampling for the pelagic species.
* Art. 10: exemptions from minimum sizes for local or regional supplies.
* Art. 13: Member States notify one month before entry into force.
* Art. 14: the Commission report before 31 December 2001 on Art. 6(1).
* Art. 15: the repeal of Regulations 103/76 and 104/76.
* Art. 16: entry into force on 1 January 1997, with Art. 6(1) applying from
  1 January 2000.

Assumptions: weights in grams; the condition of a lot (marks, injuries, blemishes) is
an input. Still outside the model: the Annex I freshness criteria and the Annex II size
tables, and the detailed rules adopted under Arts. 6(6) and 8(4).
-/

namespace EuLaw.Fisheries.MarketingStandards

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Freshness categories (Art. 4) -/

/-- Art. 4: the number of freshness categories, three for fish and two for shrimps. -/
def freshnessCount (shrimps : Bool) : Nat := if shrimps then 2 else 3

/-- Art. 4: the fish have three categories, Extra, A and B. -/
theorem fish_three : freshnessCount false = 3 := rfl

/-- Art. 4: the shrimps only two, Extra and A. -/
theorem shrimps_two : freshnessCount true = 2 := rfl

/-- The shrimps have one category fewer. -/
theorem shrimps_fewer : freshnessCount true < freshnessCount false := by decide

/-- Art. 4: the categories of a lot. -/
def categories (shrimps : Bool) : List String :=
  if shrimps then ["Extra", "A"] else ["Extra", "A", "B"]

/-- The Extra category is common to both. -/
theorem extra_common : (categories true).head? = (categories false).head? := rfl

/-- The B category exists only for fish. -/
theorem b_only_fish : (categories false).contains "B" ∧ !(categories true).contains "B" := by
  decide

/-- Art. 4(2): the Extra category requires the absence of pressure marks and the like. -/
def extraClear (pressureMarks injuries blemishes : Bool) : Bool :=
  !pressureMarks && !injuries && !blemishes

/-- With none, the Extra conditions hold. -/
theorem extra_ok : extraClear false false false = true := by decide

/-- A pressure mark excludes Extra. -/
theorem extra_with_marks : extraClear true false false = false := rfl

/-! ## The herring size class (Art. 7) -/

/-- Art. 7: the weight of herring of size 1, 250 g and over. -/
def herringSize1Grams : Nat := 250

/-- The maximum number per kg of a 250-gram fish, four. -/
theorem four_per_kg : 1000 / herringSize1Grams = 4 := by decide

/-- A heavier fish means fewer per kg: at 500 g, two. -/
theorem two_per_kg_heavier : 1000 / 500 < 1000 / herringSize1Grams := by decide

/-- Art. 7: whether a weight belongs to size class 1, 250 g and over. -/
def size1 (grams : Nat) : Bool := decide (herringSize1Grams ≤ grams)

/-- A 250-gram herring is size 1. -/
theorem at_250 : size1 250 = true := by decide

/-- A 249-gram one is not. -/
theorem at_249 : size1 249 = false := by decide

/-! ## Marketing conditions (Art. 2) -/

/-- Art. 2: small direct sales by inshore fishermen are exempt from the standards. -/
def standardsApply (directSaleByInshore : Bool) : Bool := !directSaleByInshore

/-- For a direct sale, they do not apply. -/
theorem direct_exempt : standardsApply true = false := rfl

/-- Otherwise they do. -/
theorem otherwise_applies : standardsApply false = true := rfl

/-! ## Dates (Arts. 13, 14 and 16) -/

/-- Art. 16: entry into force on 1 January 1997. -/
def entryDate : Date := ⟨1997, 1, 1⟩

/-- Art. 16: Art. 6(1) applies from 1 January 2000. -/
def article6Date : Date := ⟨2000, 1, 1⟩

/-- The three years between them, 1 095 days. -/
theorem three_years : article6Date.toDays - entryDate.toDays = 1095 := by decide

/-- Art. 16: whether Art. 6(1) applies on a date. -/
def article6Applies (d : Date) : Bool := decide (article6Date.toDays ≤ d.toDays)

/-- On 1 January 2000, it applies. -/
theorem applies_2000 : article6Applies ⟨2000, 1, 1⟩ = true := by decide

/-- On 31 December 1999, not yet. -/
theorem not_1999 : article6Applies ⟨1999, 12, 31⟩ = false := by decide

/-- Art. 13: the notification is one month before the entry, so 1 December 1996. -/
theorem notification_before : (⟨1996, 12, 1⟩ : Date).toDays < entryDate.toDays := by decide

/-- Art. 14: the Commission report before 31 December 2001, after the Art. 6(1) start. -/
theorem report_after : article6Date.toDays < (⟨2001, 12, 31⟩ : Date).toDays := by decide

/-! ## Products covered (Art. 3) -/

/-- Art. 3(1): the four product groups. -/
inductive ProductGroup where
  /-- (a): saltwater fish. -/
  | saltwaterFish
  /-- (b): crustaceans, live, fresh or chilled, or cooked by steaming or boiling in water. -/
  | crustaceans
  /-- (c): cephalopods. -/
  | cephalopods
  /-- (d), added by Regulation 2578/2000: common scallop and other aquatic invertebrates. -/
  | invertebrates
  deriving DecidableEq, Repr

/-- Art. 3(1): the CN heading of each group. -/
def cnHeading : ProductGroup → Nat
  | .saltwaterFish => 302
  | .crustaceans => 306
  | .cephalopods => 307
  | .invertebrates => 307

/-- Art. 3(1)(a), as amended: the saltwater fish indents. -/
def saltwaterFish : List String :=
  ["plaice",
   "albacore or longfinned tuna",
   "bluefin tuna",
   "bigeye tuna",
   "herring",
   "cod",
   "sardine",
   "haddock",
   "saithe",
   "pollack",
   "mackerel (Scomber scombrus)",
   "mackerel (Scomber japonicus)",
   "horse mackerel",
   "dogfish",
   "redfish",
   "whiting",
   "blue whiting",
   "ling",
   "anchovy",
   "hake",
   "megrim",
   "Ray's bream",
   "anglerfish",
   "dab",
   "lemon sole",
   "pouting and poor cod",
   "bogue",
   "picarel",
   "conger",
   "gurnard",
   "mullet",
   "skate",
   "common flounder",
   "sole",
   "scabbardfish",
   "striped or red mullet",
   "black sea bream",
   "sprat"]

/-- Art. 3(1)(a): 38 indents after the 2000 and 2005 additions. -/
theorem saltwaterFish_length : saltwaterFish.length = 38 := rfl

/-- Art. 3(1)(b) to (d): the other indents. -/
def otherProducts : ProductGroup → List String
  | .saltwaterFish => saltwaterFish
  | .crustaceans => ["shrimps and pandalid shrimps", "edible crabs", "Norway lobsters"]
  | .cephalopods => ["cuttlefish"]
  | .invertebrates => ["common scallop", "common whelk"]

/-- Art. 3(1)(a): sprat is covered since Regulation 790/2005. -/
theorem sprat_covered : saltwaterFish.contains "sprat" = true := by decide

/-- Art. 3(2): the two kinds of standard. -/
def standards : List String := ["freshness categories", "size categories"]

/-! ## Uniform lots and marking (Arts. 5 and 8) -/

/-- Arts. 5(1) and 8(2): the category of a lot. A lot must be uniform; a small lot need not
    be, and is then placed in its lowest category (categories ranked from 0, the lowest). -/
def lotCategory (ranks : List Nat) : Option Nat := ranks.min?

/-- Arts. 5(1) and 8(2): whether a lot is admissible as to uniformity. -/
def lotAdmissible (smallLot uniform : Bool) : Bool := smallLot || uniform

/-- Arts. 5(1) and 8(2): a non-uniform large lot is not admissible. -/
theorem large_mixed_refused : lotAdmissible false false = false := rfl

/-- Art. 5(1): a small mixed lot of ranks 2 and 1 is placed in rank 1. -/
theorem small_mixed_lowest : lotCategory [2, 1] = some 1 := by decide

/-- Arts. 5(2) and 8(3): minimum height of the marking on the labels, in millimetres. -/
def labelCharMm : Nat := 50

/-- Arts. 5(2) and 8(3): characters of at least 5 cm. -/
def labelReadable (mm : Nat) : Bool := decide (labelCharMm ≤ mm)

theorem label_at_50 : labelReadable 50 = true := by decide
theorem label_at_49 : labelReadable 49 = false := by decide

/-- Art. 8(3): the net weight is marked, unless the lot is in standard boxes whose contents
    were shown, on weighing, to match the presumed contents. -/
def netWeightMarkRequired (standardBoxes contentsVerified : Bool) : Bool :=
  !(standardBoxes && contentsVerified)

theorem net_weight_default : netWeightMarkRequired false false = true := rfl
theorem verified_boxes_exempt : netWeightMarkRequired true true = false := rfl

/-! ## Freshness criteria (Art. 6) -/

/-- Art. 6: the condition of a lot. -/
structure Condition where
  /-- Slight pressure marks or superficial injuries, in a very small proportion. -/
  slightMarks : Bool
  /-- More serious pressure marks or superficial injuries, in a small proportion. -/
  seriousMarks : Bool
  /-- Blemishes or bad discolouration. -/
  blemishes : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2) to (4): the freshness category the condition permits (Extra, A or B), before
    the Annex I criteria. -/
def permits (cat : String) (c : Condition) : Bool :=
  if cat == "Extra" then !c.slightMarks && !c.seriousMarks && !c.blemishes
  else if cat == "A" then !c.seriousMarks && !c.blemishes
  else if cat == "B" then !c.blemishes
  else false

/-- Art. 6(3): A tolerates slight marks, Extra does not. -/
theorem slight_marks_a_not_extra :
    permits "A" ⟨true, false, false⟩ = true ∧ permits "Extra" ⟨true, false, false⟩ = false := by
  decide

/-- Art. 6(4): even B refuses blemishes. -/
theorem b_refuses_blemishes : permits "B" ⟨false, true, true⟩ = false := by decide

/-- Art. 6(1): a category B lot is ineligible for withdrawal aid. -/
def withdrawalAidEligible (cat : String) : Bool := cat != "B"

theorem b_ineligible : withdrawalAidEligible "B" = false := by decide

/-- Art. 6(5): visible parasites are taken into account in the classification. -/
def parasitesConsidered : Bool := true

/-! ## Imports (Art. 11) -/

/-- Art. 11(1): the seven particulars on the packages of third-country products. -/
def importParticulars : List String :=
  ["country of origin", "scientific and trade name", "presentation",
   "freshness and size categories", "net weight in kilograms",
   "date of grading and date of dispatch", "name and address of consignor"]

theorem importParticulars_length : importParticulars.length = 7 := rfl

/-- Art. 11(1): minimum height of the country of origin, in millimetres. -/
def originCharMm : Nat := 20

/-- Art. 11: the rules for an import. A product landed in a Community port direct from the
    fishing grounds by a third-country vessel follows the Community rules (Art. 11(2));
    otherwise the package must bear the seven particulars with the origin at least 20 mm high. -/
def importMarketable (directLanding allParticulars : Bool) (originMm : Nat) : Bool :=
  directLanding || (allParticulars && decide (originCharMm ≤ originMm))

theorem origin_too_small : importMarketable false true 19 = false := by decide
theorem origin_ok : importMarketable false true 20 = true := by decide
theorem direct_landing : importMarketable true false 0 = true := by decide

/-! ## Grading (Art. 12) -/

/-- Art. 12: who grades. The industry grades with designated experts; failing that procedure,
    the competent national authorities may grade themselves. -/
inductive Grader where
  | industryWithExperts
  | nationalAuthorities
  deriving DecidableEq, Repr

/-- Art. 12(2): the national authorities may grade only when the procedure of Art. 12(1) was
    not followed. -/
def mayGrade (g : Grader) (procedureFollowed : Bool) : Bool :=
  match g with
  | .industryWithExperts => true
  | .nationalAuthorities => !procedureFollowed

theorem authorities_fallback : mayGrade .nationalAuthorities false = true := rfl
theorem authorities_not_first : mayGrade .nationalAuthorities true = false := rfl

end EuLaw.Fisheries.MarketingStandards
