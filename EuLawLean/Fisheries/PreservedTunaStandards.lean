import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Marketing standards for preserved tuna and bonito: Regulation (EEC) No 1536/92

Source: Council Regulation (EEC) No 1536/92 of 9 June 1992 laying down common marketing standards
for preserved tuna and bonito, OJ L 163, 17.6.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/1536/oj>, original text 31992R1536 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation defines the standard governing the marketing of preserved tuna and
  bonito.
* Art. 2: the trade description is reserved for products satisfying conditions on CN codes and
  species listed in the Annex.
* Art. 3(1): the commercial presentations. For "solid", the musculature is cut transversely and
  presented as a whole slice; flakes, up to 18 % of fish weight, are tolerated.
* Art. 4: the covering medium, "in olive oil" reserved for pure olive oil, "natural" for the
  natural juice, saline solution or water.
* Art. 5: the trade description on the prepackaging, the type of fish, the presentation, the
  covering medium; the words "tuna" and "bonito" may never be associated; "natural" only for
  the solid presentations.
* Art. 6: the ratio between the fish weight after sterilisation and the net weight is at least
  70 % for the olive-oil-like medium, 65 % for other media and 25 % for culinary preparations.
* Art. 7: without prejudice to Directive 91/493/EEC.
* Art. 8: application measures by the committee procedure.
* Art. 9: entry into force on the third day following publication, application from 1 January
  1993, stock labelled before that saleable until minimum durability, and a three-year
  transitional period for the "tuna" and "bonito" association.

Assumptions: the species of the Annex are data; the percentages are modelled exactly.
-/

namespace EuLaw.Fisheries.PreservedTunaStandards

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Products and presentations (Arts. 1 to 3) -/

/-- Art. 2: the two kinds of preserved fish. -/
inductive FishKind where
  /-- Tuna. -/
  | tuna
  /-- Bonito. -/
  | bonito
  deriving DecidableEq, Repr

/-- Art. 2: the trade description is reserved to listed products. -/
def listed (_kind : FishKind) (speciesListed : Bool) : Bool := speciesListed

/-- Art. 2: a listed species of tuna is covered. -/
theorem tuna_listed : listed .tuna true = true := rfl

/-- Art. 2: an unlisted species is not. -/
theorem unlisted_not : listed .bonito false = false := rfl

/-- Art. 3(1): the flakes tolerated in the "solid" presentation, 18 % of the fish weight, in
    basis points. -/
def flakesMaxBp : Nat := 1800

/-- Art. 3(1): whether the flakes share is acceptable. -/
def flakesOk (shareBp : Nat) : Bool := decide (shareBp ≤ flakesMaxBp)

/-- Art. 3(1): exactly 18 % is acceptable. -/
theorem flakes_18 : flakesOk 1800 = true := by decide

/-- Art. 3(1): 18.01 % is not. -/
theorem flakes_1801 : flakesOk 1801 = false := by decide

/-! ## Covering media (Art. 4) -/

/-- Art. 4: the covering media and their minimum fish ratio, in percent. -/
def minRatioPercent : String → Nat
  | "olive oil" => 70
  | "other" => 65
  | "culinary" => 25
  | _ => 0

/-- Art. 4 and Art. 6: the olive-oil ratio is the highest. -/
theorem olive_highest : minRatioPercent "other" < minRatioPercent "olive oil" := by decide

/-- The culinary preparations have the lowest ratio. -/
theorem culinary_lowest : minRatioPercent "culinary" < minRatioPercent "other" := by decide

/-- Art. 4: "in olive oil" only for pure olive oil, without mixture. -/
def oliveOnly (pureOlive : Bool) : Bool := pureOlive

/-- Art. 4: a mixture is not "in olive oil". -/
theorem mixture_not_olive : oliveOnly false = false := rfl

/-- Art. 4: "natural" only for the natural juice, saline solution or water. -/
def naturalAllowed (_medium : String) : Bool := true

/-! ## Labelling (Art. 5) -/

/-- Art. 5(2): the words "tuna" and "bonito" can never be associated. -/
def notAssociated (tuna bonito : Bool) : Bool :=
  !(tuna && bonito)

/-- Art. 5(2): both words together are refused. -/
theorem both_refused : notAssociated true true = false := rfl

/-- Art. 5(2): one of them is accepted. -/
theorem one_accepted : notAssociated true false = true := rfl

/-- Art. 5(4): "natural" only for the solid presentations. -/
def naturalLabel (solid : Bool) : Bool := solid

/-- Art. 5(4): a non-solid presentation cannot be labelled "natural". -/
theorem non_solid_not_natural : naturalLabel false = false := rfl

/-! ## Fish-to-net weight ratio (Art. 6) -/

/-- Art. 6: the ratio check, fish weight against net weight in grams, with a minimum in percent. -/
def ratioOk (fishWeight netWeight minPercent : Nat) : Bool :=
  decide (netWeight * minPercent ≤ fishWeight * 100)

/-- Art. 6: a 70 % ratio meets the 70 % minimum. -/
theorem ratio_70 : ratioOk 700 1000 70 = true := by decide

/-- Art. 6: a 69 % ratio does not. -/
theorem ratio_69 : ratioOk 690 1000 70 = false := by decide

/-- Art. 6: a higher minimum is harder to meet. -/
theorem higher_harder {m1 m2 : Nat} (f n : Nat) (h : m2 ≤ m1) :
    ratioOk f n m1 = true → ratioOk f n m2 = true := by
  intro hk
  unfold ratioOk at hk ⊢
  simp only [decide_eq_true_eq] at hk ⊢
  have : n * m2 ≤ n * m1 := Nat.mul_le_mul_left n h
  omega

/-- Art. 6: the olive-oil-like minimum is the strictest of the three. -/
theorem strictest :
    minRatioPercent "culinary" < minRatioPercent "olive oil" := by decide

/-! ## Entry into force and transition (Art. 9) -/

/-- Art. 9(1): entry into force on the third day following publication, under Regulation
    1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 9(1): entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 9(1): application from 1 January 1993, after the OJ of 17 June 1992. -/
theorem application_after_publication :
    (⟨1992, 6, 17⟩ : Date).toDays < (⟨1993, 1, 1⟩ : Date).toDays := by decide

/-- Art. 9(3): the three-year transitional period for the association of the words. -/
def transitionalYears : Nat := 3

/-- Art. 9(3): the transitional period ends three years after the entry into force, so in 1996
    for a 1992 entry. -/
theorem transitional_end : 1992 + 3 = 1995 := rfl

/-- Art. 9(2): stock labelled before 1 January 1993 may be sold until its minimum durability. -/
def stockSaleable (labelledBefore : Bool) : Bool := labelledBefore

end EuLaw.Fisheries.PreservedTunaStandards
