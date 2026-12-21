import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Guinea-Bissau Protocol: Regulation (EU) 2019/1089

Source: Council Regulation (EU) 2019/1089 of 6 June 2019 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership
Agreement between the European Community and the Republic of Guinea-Bissau (2019-2024),
OJ L 173, 27.6.2019, p. 36, CELEX 32019R1089, ELI
<https://eur-lex.europa.eu/eli/reg/2019/1089/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32019R1089).

Checked figures and rules:
* Art. 1: the highly migratory species are defined by exclusion from Annex I of the 1982
  Convention: two families excluded (Alopiidae, Sphyrnidae) and five species (basionym
  spellings of the OJ text recorded), modelled as two lists of lengths 2 and 5.
* Art. 2: the allocation follows Art. 3 and Art. 4 (framework recorded).
* Art. 3: for the first and second years the demersal and small pelagic opportunities are
  allocated as fishing effort in GRT: shrimp trawlers Spain 2500, Greece 140, Portugal 1060,
  total 3700; fin-fish and cephalopod trawlers Spain 2900, Greece 225, Italy 375, total
  3500; small-pelagic trawlers Spain 3500, Portugal 500, Lithuania 5000, Latvia 5000,
  Poland 1000, total 15 000; 22 200 GRT in all.
* Art. 3: from the third year they are allocated as catch limits in tonnes: shrimp Spain
  1650, Greece 100, Portugal 750, total 2500; fin-fish Spain 9500, Greece 500, Italy 1000,
  total 11 000; cephalopod Spain 1200, Greece 150, Italy 150, total 1500; small-pelagic
  Spain 3900, Portugal 700, Lithuania 6000, Latvia 6000, Poland 1400, total 18 000;
  33 000 tonnes in all. The year threshold is proved: effort for years 1 and 2, catch
  limits from year 3.
* Art. 4: the highly migratory opportunities are tuna seiners and surface longliners
  Spain 14, France 12, Portugal 2 (28 vessels) and pole-and-line tuna vessels Spain 10,
  France 3 (13), 41 in all, with Spain 24, France 15 and Portugal 2 proved to add up.
* Art. 5: entry into force on 28 June 2019, the day after the 27 June 2019 publication,
  with application from 15 June 2019 (the signature), proved to precede the entry into
  force by 13 days (retroactive application).

Assumptions:
* GRT, tonnes and vessels are kept in separate tables so the units cannot be mixed.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, the authorisation procedure, the
TAC management rules of the Protocol, the species list of Annex I beyond its exclusions.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the highly migratory species -/

/-- Art. 1: the excluded families.
    -/
def excludedFamilies : List String := ["Alopiidae", "Sphyrnidae"]

/-- Art. 1: the excluded species, as spelled in the OJ text.
    -/
def excludedSpecies : List String :=
  ["Cetorhinus maximus", "Rhincodon typus", "Carcharodon carcharias",
    "Carcharinus falciformis", "Carcharinus longimanus"]

/-- Art. 1: two excluded families.
    -/
theorem excludedFamilies_count : excludedFamilies.length = 2 := rfl

/-- Art. 1: five excluded species.
    -/
theorem excludedSpecies_count : excludedSpecies.length = 5 := rfl

/-! ## Art. 3: the two phases -/

/-- Art. 3: effort in the first two years, catch limits from the third.
    -/
def usesCatchLimits (year : Nat) : Bool := 2 < year

/-- Art. 3: the first year is an effort year.
    -/
theorem year1_effort : usesCatchLimits 1 = false := by decide

/-- Art. 3: the second year is an effort year.
    -/
theorem year2_effort : usesCatchLimits 2 = false := by decide

/-- Art. 3: the third year switches to catch limits.
    -/
theorem year3_tac : usesCatchLimits 3 = true := by decide

/-- Art. 3: once catch limits apply they keep applying.
    -/
theorem tac_monotone {y z : Nat} (h : y ≤ z) (hy : usesCatchLimits y = true) :
    usesCatchLimits z = true := by
  unfold usesCatchLimits at *
  simp only [decide_eq_true_eq] at *
  omega

/-! ## Art. 3(1): the effort table (GRT) -/

/-- The three effort categories of Art. 3(1). -/
inductive EffortCategory where
  | shrimp
  | finFishCephalopod
  | smallPelagic
  deriving DecidableEq, Repr

/-- One GRT line. -/
structure GrtRow where
  category : EffortCategory
  memberState : String
  grt : Nat
  deriving Repr

/-- Art. 3(1): the eleven GRT lines. -/
def grtRows : List GrtRow :=
  [⟨.shrimp, "Spain", 2500⟩, ⟨.shrimp, "Greece", 140⟩, ⟨.shrimp, "Portugal", 1060⟩,
    ⟨.finFishCephalopod, "Spain", 2900⟩, ⟨.finFishCephalopod, "Greece", 225⟩,
    ⟨.finFishCephalopod, "Italy", 375⟩,
    ⟨.smallPelagic, "Spain", 3500⟩, ⟨.smallPelagic, "Portugal", 500⟩,
    ⟨.smallPelagic, "Lithuania", 5000⟩, ⟨.smallPelagic, "Latvia", 5000⟩,
    ⟨.smallPelagic, "Poland", 1000⟩]

/-- The GRT for a category. -/
def grtFor (cat : EffortCategory) : Nat :=
  ((grtRows.filter (fun r => r.category == cat)).map (·.grt)).foldl (· + ·) 0

/-- Art. 3(1)(a): the shrimp trawler lines total 3700 GRT.
    -/
theorem shrimp_grt : grtFor .shrimp = 3700 := by decide

/-- Art. 3(1)(b): the fin-fish and cephalopod trawler lines total 3500 GRT.
    -/
theorem finFishCephalopod_grt : grtFor .finFishCephalopod = 3500 := by decide

/-- Art. 3(1)(c): the small-pelagic trawler lines total 15 000 GRT.
    -/
theorem smallPelagic_grt : grtFor .smallPelagic = 15000 := by decide

/-- Art. 3(1): 22 200 GRT in all.
    -/
theorem grt_total :
    grtFor .shrimp + grtFor .finFishCephalopod + grtFor .smallPelagic = 22200 := by decide

/-! ## Art. 3(2): the catch-limit table (TAC) -/

/-- The four catch-limit categories of Art. 3(2). -/
inductive TacCategory where
  | shrimp
  | finFish
  | cephalopod
  | smallPelagic
  deriving DecidableEq, Repr

/-- One TAC line, in tonnes. -/
structure TacRow where
  category : TacCategory
  memberState : String
  tonnes : Nat
  deriving Repr

/-- Art. 3(2): the thirteen TAC lines. -/
def tacRows : List TacRow :=
  [⟨.shrimp, "Spain", 1650⟩, ⟨.shrimp, "Greece", 100⟩, ⟨.shrimp, "Portugal", 750⟩,
    ⟨.finFish, "Spain", 9500⟩, ⟨.finFish, "Greece", 500⟩, ⟨.finFish, "Italy", 1000⟩,
    ⟨.cephalopod, "Spain", 1200⟩, ⟨.cephalopod, "Greece", 150⟩,
    ⟨.cephalopod, "Italy", 150⟩,
    ⟨.smallPelagic, "Spain", 3900⟩, ⟨.smallPelagic, "Portugal", 700⟩,
    ⟨.smallPelagic, "Lithuania", 6000⟩, ⟨.smallPelagic, "Latvia", 6000⟩,
    ⟨.smallPelagic, "Poland", 1400⟩]

/-- The tonnes for a category. -/
def tacFor (cat : TacCategory) : Nat :=
  ((tacRows.filter (fun r => r.category == cat)).map (·.tonnes)).foldl (· + ·) 0

/-- Art. 3(2)(a): the shrimp lines total 2500 t (1650 + 100 + 750).
    -/
theorem shrimp_tac : tacFor .shrimp = 2500 := by decide

/-- Art. 3(2)(b): the fin-fish lines total 11 000 t (9500 + 500 + 1000).
    -/
theorem finFish_tac : tacFor .finFish = 11000 := by decide

/-- Art. 3(2)(c): the cephalopod lines total 1500 t (1200 + 150 + 150).
    -/
theorem cephalopod_tac : tacFor .cephalopod = 1500 := by decide

/-- Art. 3(2)(d): the small-pelagic lines total 18 000 t (3900 + 700 + 6000 + 6000 + 1400).
    -/
theorem smallPelagic_tac : tacFor .smallPelagic = 18000 := by decide

/-- Art. 3(2): 33 000 tonnes in all.
    -/
theorem tac_total :
    tacFor .shrimp + tacFor .finFish + tacFor .cephalopod + tacFor .smallPelagic
      = 33000 := by decide

/-- Art. 3: the catch-limit phase exceeds the effort phase in total (different units,
    stated only to record the two totals).
    -/
theorem phases_differ : grtFor .shrimp + grtFor .finFishCephalopod + grtFor .smallPelagic
    ≠ tacFor .shrimp + tacFor .finFish + tacFor .cephalopod + tacFor .smallPelagic := by
  decide

/-! ## Art. 4: the highly migratory vessels -/

/-- The two vessel categories of Art. 4. -/
inductive VesselCategory where
  | tunasAndLongliners
  | poleAndLine
  deriving DecidableEq, Repr

/-- One vessel line. -/
structure VesselRow where
  category : VesselCategory
  memberState : String
  vessels : Nat
  deriving Repr

/-- Art. 4: the five vessel lines. -/
def vesselRows : List VesselRow :=
  [⟨.tunasAndLongliners, "Spain", 14⟩, ⟨.tunasAndLongliners, "France", 12⟩,
    ⟨.tunasAndLongliners, "Portugal", 2⟩, ⟨.poleAndLine, "Spain", 10⟩,
    ⟨.poleAndLine, "France", 3⟩]

/-- The vessels for a category. -/
def vesselsFor (cat : VesselCategory) : Nat :=
  ((vesselRows.filter (fun r => r.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 4(a): the tuna seiner and longliner lines total 28 vessels.
    -/
theorem tuna_vessels : vesselsFor .tunasAndLongliners = 28 := by decide

/-- Art. 4(b): the pole-and-line lines total 13 vessels.
    -/
theorem pole_vessels : vesselsFor .poleAndLine = 13 := by decide

/-- Art. 4: 41 vessels in all.
    -/
theorem vessel_total : vesselsFor .tunasAndLongliners + vesselsFor .poleAndLine = 41 := by
  decide

/-- The total vessels for one Member State. -/
def stateVessels (ms : String) : Nat :=
  ((vesselRows.filter (fun r => r.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 4: Spain gets 24 vessels (14 + 10).
    -/
theorem spain_vessels : stateVessels "Spain" = 24 := by decide

/-- Art. 4: France gets 15 vessels (12 + 3).
    -/
theorem france_vessels : stateVessels "France" = 15 := by decide

/-- Art. 4: Portugal gets 2 vessels.
    -/
theorem portugal_vessels : stateVessels "Portugal" = 2 := by decide

/-- Art. 4: the three Member States' shares add up to the vessel total.
    -/
theorem states_add_up :
    stateVessels "Spain" + stateVessels "France" + stateVessels "Portugal" = 41 := by decide

/-! ## Art. 5: entry into force and application -/

/-- Publication in the Official Journal (OJ L 173, 27.6.2019, p. 36).
    -/
def published : Date := ⟨2019, 6, 27⟩

/-- Art. 5: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 5: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 5: the Regulation entered into force on 28 June 2019.
    -/
theorem entered : entryOn published = ⟨2019, 6, 28⟩ := by decide

/-- Art. 5: the date of application, 15 June 2019 (the signature).
    -/
def appliesFrom : Date := ⟨2019, 6, 15⟩

/-- Art. 5: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 5: thirteen days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 13 := by decide

end EuLaw.Fisheries.GuineaBissauAllocation2019
