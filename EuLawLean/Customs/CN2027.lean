import EuLawLean.Customs.Nomenclature
import EuLawLean.Customs.Duty

/-!
# Excerpt of the Combined Nomenclature 2027 (Chapters 07, 08, 22, 24, 87)

Source: Commission Implementing Regulation (EU) 2026/2163 of 17 September 2026 amending Annex I
to Council Regulation (EEC) No 2658/87, OJ L, 2026/2163, 30.10.2026, applying from
1 January 2027, Annex, Part Two (schedule of customs duties), text retrieved from CELLAR
(CELEX 32026R2163) on 10 December 2026. Column 3 is the conventional duty; footnotes give
autonomous duties and, for wine, the duties by alcoholic strength. Every line below was checked
against the 2027 text and has the same rate in CN 2026 (Regulation (EU) 2025/1926, CELEX
32025R1926), where the wine footnotes are numbered 178, 182 and 183 instead of 140, 160 and 164.

Lines encoded (code, description shortened, duty in column 3, footnote):
* 0714 20 10 sweet potatoes, fresh, whole, for human consumption: 3,8 %; footnote (139):
  autonomous duty 3 %.
* 0802 91 00 pine nuts, in shell: 3,2 %; footnote (149): autonomous duty 2 %.
* 2203 00 01, 2203 00 09, 2203 00 10 beer made from malt: free.
* 2204 10 11 Champagne, 2204 10 15 Prosecco (sparkling wine, PDO): 32 €/hl.
* 2204 21 11 Alsace (white PDO wine produced in the Union, containers of 2 litres or less, not
  exceeding 15 % vol): footnote (140): not exceeding 13 % vol 13,1 €/hl; exceeding 13 % vol but
  not exceeding 15 % vol 15,4 €/hl.
* 2204 21 93 white wine with PDO or PGI, other than produced in the Union, containers of 2 litres
  or less (and 2204 21 94, other than white): footnote (160): 13,1 €/hl up to 13 % vol;
  15,4 €/hl up to 15 % vol; 18,6 €/hl up to 18 % vol; 20,9 €/hl up to 22 % vol; above 22 % vol
  1,75 €/% vol/hl.
* 2204 22 22 Bordeaux (PDO, Union, containers of more than 2 but not more than 10 litres):
  footnote (164): 9,9 €/hl up to 13 % vol; 12,1 €/hl up to 15 % vol.
* 2205 10 10 vermouth, containers of 2 litres or less, 18 % vol or less: 10,9 €/hl.
* 2205 10 90 the same, exceeding 18 % vol: 0,9 €/% vol/hl + 6,4 €/hl.
* 2206 00 10 piquette: 1,3 €/% vol/hl MIN 7,2 €/hl.
* 2401 10 35 light air-cured tobacco, not stemmed/stripped: 11,2 MIN 22 € MAX 56 €/100 kg/net
  (footnote (187), a favourable treatment for Burley and Maryland types, is not encoded).
* 8703 10 11 snow vehicles: 5 %; all other 8703 lines encoded (8703 10 18, 21 to 24, 31 to 33,
  40, 50, 60, 70, 80, 90, new and used): 10 %.
* 8711 10 00 to 8711 20 98 (motorcycles up to 250 cm3): 8 %; 8711 30 10 to 8711 90 00 (over
  250 cm3, electric, other): 6 %.

Not encoded: supplementary units beyond the column shown, TARIC measures (anti-dumping and
countervailing duties, for example on battery electric vehicles from China under Implementing
Regulation (EU) 2024/2754), preferential rates, the Russia/Belarus special duties.
-/

namespace EuLaw.Customs.CN2027

open EuLaw.Customs.Nomenclature EuLaw.Customs.Duty

/-- The rate of a line: fixed, or by actual alcoholic strength (tiers of inclusive upper bounds
    in tenths of % vol). -/
inductive Rate where
  | fixed (r : Rates)
  | byStrength (tiers : List (Nat × Duty))

/-- The rates for the given alcoholic strength (`none` if above every tier: the goods then fall
    under another subheading). -/
def Rate.at (r : Rate) (alcohol : Nat) : Option Rates :=
  match r with
  | .fixed x => some x
  | .byStrength tiers => (tiers.find? (alcohol ≤ ·.1)).map fun t => ⟨t.2, none⟩

/-- A line of the schedule. -/
structure Line where
  code : Nat
  description : String
  rate : Rate
  /-- Supplementary unit (`l`, `p/st`, `-`). -/
  unit : String := "-"

/-- € per hl in cents. -/
def perHl (c : Nat) : Duty := { specific := [⟨c, .hl⟩] }

/-- Conventional duty only. -/
def conv (d : Duty) : Rate := .fixed ⟨d, none⟩

/-- Footnote (140) to 2204 21 11 to 2204 21 38 (PDO wines of the Union, ≤ 2 l). -/
def fn140 : Rate := .byStrength [(130, perHl 1310), (150, perHl 1540)]

/-- Footnote (160) to 2204 21 93 to 2204 21 98 (other wines, ≤ 2 l). -/
def fn160 : Rate := .byStrength
  [(130, perHl 1310), (150, perHl 1540), (180, perHl 1860), (220, perHl 2090),
   (1000, { specific := [⟨175, .percentVolHl⟩] })]

/-- Footnote (164) to 2204 22 22 to 2204 22 84 (Union wines, more than 2 l up to 10 l). -/
def fn164 : Rate := .byStrength [(130, perHl 990), (150, perHl 1210)]

/-- The encoded excerpt of CN 2027. -/
def excerpt : List Line :=
  [ ⟨cn 0714 20 10, "Sweet potatoes, fresh, whole, for human consumption",
      .fixed ⟨adv 380, some (adv 300)⟩, "-"⟩,
    ⟨cn 0802 91 00, "Pine nuts, in shell", .fixed ⟨adv 320, some (adv 200)⟩, "-"⟩,
    ⟨cn 2203 00 01, "Beer made from malt, in bottles, 10 l or less", conv free, "l"⟩,
    ⟨cn 2203 00 09, "Beer made from malt, other containers of 10 l or less", conv free, "l"⟩,
    ⟨cn 2203 00 10, "Beer made from malt, containers of more than 10 l", conv free, "l"⟩,
    ⟨cn 2204 10 11, "Champagne", conv (perHl 3200), "l"⟩,
    ⟨cn 2204 10 15, "Prosecco", conv (perHl 3200), "l"⟩,
    ⟨cn 2204 21 11, "Alsace, white PDO wine of the Union, 2 l or less", fn140, "l"⟩,
    ⟨cn 2204 21 93, "Other white wine with PDO or PGI, 2 l or less", fn160, "l"⟩,
    ⟨cn 2204 21 94, "Other wine with PDO or PGI, not white, 2 l or less", fn160, "l"⟩,
    ⟨cn 2204 22 22, "Bordeaux, PDO wine of the Union, over 2 l up to 10 l", fn164, "l"⟩,
    ⟨cn 2205 10 10, "Vermouth, 2 l or less, 18 % vol or less", conv (perHl 1090), "l"⟩,
    ⟨cn 2205 10 90, "Vermouth, 2 l or less, exceeding 18 % vol",
      conv { specific := [⟨90, .percentVolHl⟩, ⟨640, .hl⟩] }, "l"⟩,
    ⟨cn 2206 00 10, "Piquette",
      conv { specific := [⟨130, .percentVolHl⟩], minimum := some ⟨720, .hl⟩ }, "l"⟩,
    ⟨cn 2401 10 35, "Light air-cured tobacco, not stemmed/stripped",
      conv { adValorem := 1120, minimum := some ⟨2200, .kg100Net⟩,
             maximum := some ⟨5600, .kg100Net⟩ }, "-"⟩,
    ⟨cn 8703 10 11, "Vehicles for travelling on snow, piston engine", conv (adv 500), "p/st"⟩,
    ⟨cn 8703 10 18, "Golf cars and other snow vehicles", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 21 10, "Spark-ignition only, not over 1 000 cm3, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 21 90, "Spark-ignition only, not over 1 000 cm3, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 22 10, "Spark-ignition only, 1 000 to 1 500 cm3, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 22 90, "Spark-ignition only, 1 000 to 1 500 cm3, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 23 11, "Spark-ignition only, 1 500 to 3 000 cm3, new, motor caravans",
      conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 23 19, "Spark-ignition only, 1 500 to 3 000 cm3, new, other", conv (adv 1000),
      "p/st"⟩,
    ⟨cn 8703 23 90, "Spark-ignition only, 1 500 to 3 000 cm3, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 24 10, "Spark-ignition only, over 3 000 cm3, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 24 90, "Spark-ignition only, over 3 000 cm3, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 31 10, "Diesel only, not over 1 500 cm3, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 31 90, "Diesel only, not over 1 500 cm3, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 32 19, "Diesel only, 1 500 to 2 500 cm3, new, other", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 33 19, "Diesel only, over 2 500 cm3, new, other", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 40 10, "Petrol and electric, not plug-in, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 40 90, "Petrol and electric, not plug-in, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 50 00, "Diesel and electric, not plug-in", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 60 10, "Petrol and electric, plug-in, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 60 90, "Petrol and electric, plug-in, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 70 00, "Diesel and electric, plug-in", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 80 10, "Only electric motor, new", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 80 90, "Only electric motor, used", conv (adv 1000), "p/st"⟩,
    ⟨cn 8703 90 00, "Other motor cars", conv (adv 1000), "p/st"⟩,
    ⟨cn 8711 10 00, "Motorcycles, piston engine not over 50 cm3", conv (adv 800), "p/st"⟩,
    ⟨cn 8711 20 10, "Scooters, 50 to 250 cm3", conv (adv 800), "p/st"⟩,
    ⟨cn 8711 20 92, "Motorcycles, 50 to 125 cm3", conv (adv 800), "p/st"⟩,
    ⟨cn 8711 20 98, "Motorcycles, 125 to 250 cm3", conv (adv 800), "p/st"⟩,
    ⟨cn 8711 30 10, "Motorcycles, 250 to 380 cm3", conv (adv 600), "p/st"⟩,
    ⟨cn 8711 30 90, "Motorcycles, 380 to 500 cm3", conv (adv 600), "p/st"⟩,
    ⟨cn 8711 40 00, "Motorcycles, 500 to 800 cm3", conv (adv 600), "p/st"⟩,
    ⟨cn 8711 50 00, "Motorcycles, over 800 cm3", conv (adv 600), "p/st"⟩,
    ⟨cn 8711 60 10, "Pedal-assisted cycles, electric motor not over 250 W", conv (adv 600),
      "p/st"⟩,
    ⟨cn 8711 60 90, "Other electric motorcycles", conv (adv 600), "p/st"⟩,
    ⟨cn 8711 90 00, "Other motorcycles; side-cars", conv (adv 600), "p/st"⟩ ]

/-- The codes of the excerpt. -/
def codes : List Nat := excerpt.map (·.code)

/-- The line of a code in the excerpt. -/
def find (code : Nat) : Option Line := excerpt.find? (·.code == code)

/-- Validity of a code against the excerpt: well formed and present. -/
def valid (code : Nat) : Bool := wellFormed code && codes.contains code

/-- The duty in cents for goods of a code, under a treatment (`none` if the code is not in the
    excerpt or the alcoholic strength is outside its tiers). -/
def dutyFor (code : Nat) (t : Treatment) (q : Quantity) : Option Nat := do
  let l ← find code
  let r ← l.rate.at q.alcohol
  pure (r.amount t q)

/-- Every code of the excerpt is well formed and the excerpt respects Art. 3(1)(b) of
    Regulation 2658/87 (a `00` code is alone in its HS subheading). -/
theorem excerpt_wellFormed : codes.all wellFormed = true ∧ consistent codes = true := by
  decide

/-- Codes are unique in the excerpt. -/
theorem excerpt_nodup : codes.Nodup := by decide

end EuLaw.Customs.CN2027
