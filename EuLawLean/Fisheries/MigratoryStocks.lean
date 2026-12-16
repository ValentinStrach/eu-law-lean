import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Control measures for highly migratory fish stocks: Council Regulation (EC)
No 1936/2001

Source: Council Regulation (EC) No 1936/2001 laying down control measures applicable to
fishing for certain stocks of highly migratory fish, OJ L 263, 3.10.2001, p. 1, ELI
<http://data.europa.eu/eli/reg/2001/1936/oj>, consolidated version
02001R1936-20231017, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the scope, the highly migratory species and the Community fishing vessels.
* Art. 2: the zones, Zone 1 (the ICCAT Convention area, Atlantic) and Zone 3 (the Eastern
  Pacific, Agreement on the International Dolphin Conservation Programme); Zone 2 no
  longer exists in the consolidated text.
* Art. 3: the six definitions (a) to (f): boarding, transhipment, landing, infringement,
  non-Contracting Party vessel, stateless vessel.
* Art. 22: in Zone 3, the IATTC and AIDCP measures.
* Art. 23: the implementing measures for five provisions: Art. 4(2), Art. 5(3),
  Art. 6(2), Art. 8(6) and Art. 9(2).
* Art. 24: the committee of Art. 17 of Regulation 3760/92, with the three-month period of
  Decision 1999/468/EC.
* Art. 25: two repeals, Regulation 1351/1999 and Art. 22(1) of Regulation 2742/1999,
  with the Annex III correlation table.
* Art. 26: entry into force on the twentieth day following publication.
* Annex I: the species, among them albacore, bigeye tuna, skipjack, Atlantic bonito,
  yellowfin tuna and blackfin tuna.

Assumptions: none. Not modelled: the Annexes' lists in full.
-/

namespace EuLaw.Fisheries.MigratoryStocks

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Zones (Art. 2) -/

/-- The zones of the consolidated text: 1 (ICCAT) and 3 (IATTC/AIDCP), Zone 2 gone. -/
def zones : List (Nat × String) :=
  [(1, "ICCAT Convention area"), (3, "Eastern Pacific, IATTC/AIDCP")]

/-- Two zones. -/
theorem zone_count : zones.length = 2 := rfl

/-- Zone 2 is absent. -/
theorem no_zone_2 : (zones.map (·.1)).contains 2 = false := by decide

/-- The numbers are 1 and 3, with a gap. -/
theorem zone_numbers : (zones.map (·.1)) = [1, 3] := rfl

/-- The gap between the two is exactly Zone 2. -/
theorem gap_is_two : (zones.map (·.1))[1] - (zones.map (·.1))[0] = 2 := by decide

/-! ## Definitions (Art. 3) -/

/-- The six definitions, by their key term. -/
def definedTerms : List String :=
  ["boarding", "transhipment", "landing", "infringement", "non-Contracting Party vessel",
   "stateless vessel"]

/-- Six terms. -/
theorem term_count : definedTerms.length = 6 := rfl

/-- They are distinct. -/
theorem terms_distinct : definedTerms.eraseDups.length = 6 := by decide

/-- A landing is not a transhipment as defined: the transhipment is what escapes the port
    State's landing record. -/
theorem landing_ne_transhipment : definedTerms[1]? ≠ definedTerms[2]? := by decide

/-! ## The implementing measures (Art. 23) -/

/-- The five provisions whose implementing measures follow the management procedure. -/
def implementedProvisions : List String :=
  ["Art. 4(2)", "Art. 5(3)", "Art. 6(2)", "Art. 8(6)", "Art. 9(2)"]

/-- Five provisions. -/
theorem implemented_count : implementedProvisions.length = 5 := rfl

/-- The five provisions are distinct. -/
theorem implemented_distinct : implementedProvisions.eraseDups.length = 5 := by decide

/-! ## Committee and repeals (Arts. 24 and 25) -/

/-- Art. 24: the three-month period of the committee procedure. -/
def committeePeriodMonths : Nat := 3

/-- Art. 24: the period as a date deadline. -/
def committeeDeadline (start : Date) : Date := start.addMonths committeePeriodMonths

/-- A committee starting on 1 March 2026 acts by 1 June 2026. -/
theorem deadline_example : committeeDeadline ⟨2026, 3, 1⟩ = ⟨2026, 6, 1⟩ := by decide

/-- Art. 25: the two repeals. -/
def repealed : List String :=
  ["Regulation (EC) No 1351/1999", "Art. 22(1) of Regulation (EC) No 2742/1999"]

/-- Two repeals. -/
theorem repealed_count : repealed.length = 2 := rfl

/-- Art. 25: a correlation table in Annex III. -/
def correlationAnnex : String := "Annex III"

/-! ## Species and entry (Annex I and Art. 26) -/

/-- The species read in Annex I (the list continues in the text). -/
def speciesRead : List String :=
  ["Albacore", "Bigeye tuna", "Skipjack", "Atlantic bonito", "Yellowfin tuna",
   "Blackfin tuna"]

/-- At least six species read. -/
theorem species_count : 6 ≤ speciesRead.length := by decide

/-- The albacore is one of them. -/
theorem albacore_listed : speciesRead.contains "Albacore" = true := by decide

/-- Art. 26: entry on the twentieth day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 26: the rule is twenty days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Fisheries.MigratoryStocks
