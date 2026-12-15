import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Suspension of CCT duties and tariff quotas for fertilisers: Council Regulation
(EU) 2026/1181

Source: Council Regulation (EU) 2026/1181 of 22 May 2026 suspending the Common Customs
Tariff duties referred to in Article 56(2), point (c), of Regulation (EU) No 952/2013 of
the European Parliament and of the Council, opening and providing for the management of
autonomous tariff quotas for certain fertilisers, OJ L 2026/1181, 29.5.2026, ELI
<http://data.europa.eu/eli/reg/2026/1181/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the Art. 56(2)(c) Common Customs Tariff duties are suspended for the
  fertiliser inputs of points (a) to (h), for the aggregate amounts of the Annex: ammonia
  (2814 10 00 and 2814 20 00), urea (3102 10 12 to 3102 10 90), ammonium sulphate
  (3102 21 00), calcium ammonium nitrate (3102 60 00), urea-ammonium nitrate
  (3102 80 00), NPK fertilisers (3105 20 10 and 3105 20 90), diammonium phosphate
  (3105 30 00) and monoammonium phosphate (3105 40 00).
* Art. 1(2): the suspension does not apply to point (a) goods that originate in or are
  exported, directly or indirectly, from Russia or Belarus.
* Art. 1(3): the suspension does not apply to the goods of points (b) to (h) of Russian
  or Belarus origin or export that fall within the scope of Regulation (EU) 2025/1227,
  so a Russian good outside the scope of that Regulation keeps the suspension.
* Art. 1(4): new quota Order numbers are opened with the references of the Annex.
* Art. 2: the quotas are managed in accordance with Articles 49 to 54 of Implementing
  Regulation (EU) 2015/2447.
* Art. 3: the Commission monitors the fertiliser market and may propose the extension or
  the modification of the suspension, of the application period, or both.
* Art. 4: entry into force on the day following publication (OJ of 29 May 2026, so
  30 May 2026); application until 31 May 2027.
* Annex: 8 quotas, 2 743 000 tonnes overall: 09.0172 300 000 t, 09.0173 890 000 t,
  09.0174 413 000 t, 09.0175 27 000 t, 09.0176 583 000 t, 09.0177 360 000 t,
  09.0178 87 000 t, 09.0179 83 000 t.

Assumptions: CN codes written without spaces. Not modelled: the product descriptions
informally attached in this docstring, and Regulation 2025/1227 itself, only referred to.
-/

namespace EuLaw.Customs.FertiliserQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The suspension and its origin exclusions (Art. 1) -/

/-- Art. 1(1): whether the suspension applies to an import. -/
structure SuspCond where
  /-- The goods are one of the Annex, under an Order number. -/
  inAnnex : Bool
  /-- Originating in or exported, directly or indirectly, from Russia or Belarus. -/
  russiaBelarus : Bool
  /-- Under a point (a) Order number (ammonia). -/
  ammoniaGroup : Bool
  /-- Falling within the scope of Regulation (EU) 2025/1227. -/
  in2025_1227Scope : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1), (2) and (3): the duties are suspended for Annex goods, except Russian or
    Belarusian ammonia always, and except Russian or Belarusian goods of the other
    groups when they fall within Regulation 2025/1227. -/
def suspensionApplies (c : SuspCond) : Bool :=
  c.inAnnex && !(c.russiaBelarus && (c.ammoniaGroup || c.in2025_1227Scope))

/-- Art. 1(1): an Annex import gets the suspension. -/
theorem suspended_listed :
    suspensionApplies ⟨true, false, false, false⟩ = true := rfl

/-- Art. 1(2): Russian ammonia loses the suspension. -/
theorem not_suspended_russian_ammonia :
    suspensionApplies ⟨true, true, true, false⟩ = false := rfl

/-- Art. 1(3): a Russian good of the other groups within Regulation 2025/1227 loses the
    suspension. -/
theorem not_suspended_russian_fertiliser_in_scope :
    suspensionApplies ⟨true, true, false, true⟩ = false := rfl

/-- Art. 1(3): a Russian good of the other groups outside the scope of Regulation
    2025/1227 keeps the suspension. -/
theorem suspended_russian_outside_scope :
    suspensionApplies ⟨true, true, false, false⟩ = true := rfl

/-- Art. 1(4): the number of quota Order numbers opened. -/
def orderNumberCount : Nat := 8

/-! ## The Annex quotas as data (Arts. 1 and 4) -/

/-- Annex: the quotas as (Order number, tonnes, CN codes of the group, whether it is the
    point (a) ammonia group). -/
def quotas : List (String × Nat × List String × Bool) :=
  [("09.0172", 300000, ["28141000", "28142000"], true),
   ("09.0173", 890000, ["31021012", "31021015", "31021019", "31021090"], false),
   ("09.0174", 413000, ["31022100"], false),
   ("09.0175", 27000, ["31026000"], false),
   ("09.0176", 583000, ["31028000"], false),
   ("09.0177", 360000, ["31052010", "31052090"], false),
   ("09.0178", 87000, ["31053000"], false),
   ("09.0179", 83000, ["31054000"], false)]

/-- Annex: 8 quotas. -/
theorem quota_count : quotas.length = 8 := rfl

/-- Annex: the Order numbers match the count of Art. 1(4). -/
theorem orders_match_count : quotas.length = orderNumberCount := rfl

/-- Annex: the volume, codes and group of an Order number. -/
def quotaOf (order : String) : Option (Nat × List String × Bool) :=
  quotas.find? (·.1 == order) |>.map (·.2)

/-- Annex: Order 09.0173, urea, 890 000 tonnes, the largest quota. -/
theorem urea_largest :
    quotaOf "09.0173" = some (890000, ["31021012", "31021015", "31021019", "31021090"],
      false) := rfl

/-- Annex: Order 09.0175, calcium ammonium nitrate, 27 000 tonnes, the smallest
    quota. -/
theorem smallest_quota : quotaOf "09.0175" = some (27000, ["31026000"], false) := rfl

/-- Annex: an unknown Order number has no quota. -/
theorem no_quota : quotaOf "09.0180" = none := rfl

/-- Annex: the overall aggregate amount, 2 743 000 tonnes. -/
theorem total_volume : (quotas.map (·.2.1)).sum = 2743000 := by decide

/-- Annex: exactly one ammonia group, Order 09.0172. -/
theorem one_ammonia_group :
    (quotas.filter (fun q => q.2.2.2)).length = 1 := by decide

/-- Annex: the largest quota is the urea one and exceeds the smallest more than
    thirtyfold. -/
theorem largest_bounds :
    890000 = (quotas.map (·.2.1)).foldl max 0 ∧
    27000 * 30 < 890000 := by decide

/-! ## Management, monitoring and period (Arts. 2 to 4) -/

/-- Art. 2: the articles of Implementing Regulation (EU) 2015/2447 under which the quotas
    are managed. -/
def managingArticles : List String := ["49", "50", "51", "52", "53", "54"]

/-- Art. 2: six articles. -/
theorem managing_count : managingArticles.length = 6 := rfl

/-- Art. 3: what the Commission may propose after monitoring the market. -/
inductive ProposalTarget where
  /-- The suspension of Art. 1. -/
  | suspension
  /-- The application period of Art. 4. -/
  | applicationPeriod
  /-- Both. -/
  | both
  deriving DecidableEq, Repr

/-- Art. 3: the possible targets of the proposal. -/
def proposalTargets : List ProposalTarget := [.suspension, .applicationPeriod, .both]

/-- Art. 3: three targets. -/
theorem proposal_targets_count : proposalTargets.length = 3 := rfl

/-- Art. 4: publication in the Official Journal on 29 May 2026. -/
def published : Date := ⟨2026, 5, 29⟩

/-- Art. 4: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 4: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 4: the Regulation entered into force on 30 May 2026. -/
theorem entry_eq : entryDate = ⟨2026, 5, 30⟩ := by decide

/-- Art. 4: the Regulation applies until 31 May 2027. -/
def appliesUntil : Date := ⟨2027, 5, 31⟩

/-- Art. 4: application ends about one year after entry into force. -/
theorem one_year_span : appliesUntil.toDays = entryDate.toDays + 366 := by decide

/-- Art. 4: whether a day is inside the application period. -/
def inApplicationPeriod (d : Date) : Bool :=
  decide (entryDate.toDays ≤ d.toDays) && decide (d.toDays ≤ appliesUntil.toDays)

/-- Art. 4: New Year's Day 2027 is inside. -/
theorem inside_2027 : inApplicationPeriod ⟨2027, 1, 1⟩ = true := by decide

/-- Art. 4: June 2027 is outside. -/
theorem after_end : inApplicationPeriod ⟨2027, 6, 1⟩ = false := by decide

end EuLaw.Customs.FertiliserQuotas
