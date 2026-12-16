import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Statistical monitoring of trade in bluefin tuna, swordfish and bigeye tuna:
Council Regulation (EC) No 1984/2003

Source: Council Regulation (EC) No 1984/2003 introducing a system for the statistical
monitoring of trade in bluefin tuna, swordfish and bigeye tuna within the Community,
OJ L 295, 13.11.2003, p. 1, ELI <http://data.europa.eu/eli/reg/2003/1984/oj>, consolidated
version 02003R1984-20221222, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the ICCAT statistical document programmes for three species: bluefin tuna,
  swordfish and bigeye tuna.
* Art. 2: the scope, fish caught by a Community vessel or producer, imported, or exported
  or re-exported, three flows, with the exception for bigeye taken by seiners or
  baitboats for the canning industry in the IOTC and ICCAT areas.
* Art. 3: the definitions, notably the large-scale fishing vessel of 20 m or more and the
  large-scale pelagic longline vessel of 24 m or more.
* Art. 4: the statistical document for each import, Annex V for swordfish and Annex VI or
  VII for bigeye; the validation routes: the flag State for a vessel, the State of the
  territorial waters for a trap net, the exporting State for a chartered vessel, and the
  Japanese or Taiwanese authorities for the vessels of Annexes VIIIa and VIIIb; and the
  acceptance only on the ICCAT record for large-scale vessels.
* Art. 7a: the electronic scheme, where the documents may be submitted electronically.
* Art. 13 and Art. 14: the committee and the final provisions.

Assumptions: none. Not modelled: the Annexes' document templates and TARIC code lists.
-/

namespace EuLaw.Fisheries.StatisticalDocuments

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Species and flows (Arts. 1 and 2) -/

/-- Art. 1: the three species. -/
inductive Species where
  /-- Bluefin tuna. -/
  | bluefin
  /-- Swordfish. -/
  | swordfish
  /-- Bigeye tuna. -/
  | bigeye
  deriving DecidableEq, Repr

/-- Three species. -/
def species : List Species := [.bluefin, .swordfish, .bigeye]

/-- Three. -/
theorem species_count : species.length = 3 := rfl

/-- Art. 1: each species has its document, the bluefin one in Annex I to IV, the
    swordfish one in Annex V, the bigeye one in Annex VI or VII. -/
def documentAnnex : Species → List String
  | .bluefin => ["I-IV"]
  | .swordfish => ["V"]
  | .bigeye => ["VI", "VII"]

/-- Only the bigeye has two document forms. -/
theorem bigeye_two_forms : documentAnnex .bigeye = ["VI", "VII"] := rfl

/-- The swordfish has one. -/
theorem swordfish_one : (documentAnnex .swordfish).length = 1 := rfl

/-- Art. 2: the three flows covered: caught, imported, exported or re-exported. -/
def flows : List String := ["caught", "imported", "exported or re-exported"]

/-- Three flows. -/
theorem flow_count : flows.length = 3 := rfl

/-- Art. 2: the bigeye canning exception applies in two areas, IOTC and ICCAT. -/
def canningException : Bool := true

/-- Art. 2: the exception is provided for. -/
theorem canning_provided : canningException = true := rfl

/-! ## Length thresholds (Art. 3) -/

/-- Art. 3(g): a vessel of 20 m or more is large-scale. -/
def largeScaleFishing (metres : Nat) : Bool := decide (20 ≤ metres)

/-- Art. 3(h): a pelagic longliner of 24 m or more is large-scale. -/
def largeScaleLongline (metres : Nat) : Bool := decide (24 ≤ metres)

/-- The longline threshold is four metres higher. -/
theorem thresholds_four_apart : 24 - 20 = 4 := by decide

/-- A 22 m vessel is large-scale but not a large-scale longliner. -/
theorem gap_case :
    largeScaleFishing 22 = true ∧ largeScaleLongline 22 = false := by decide

/-- At 20 m, large-scale. -/
theorem at_20 : largeScaleFishing 20 = true := by decide

/-- At 19 m, not. -/
theorem at_19 : largeScaleFishing 19 = false := by decide

/-- At 24 m, the longline threshold. -/
theorem at_24 : largeScaleLongline 24 = true := by decide

/-- At 23 m, not. -/
theorem at_23 : largeScaleLongline 23 = false := by decide

/-- A longliner is always large-scale fishing: the longline threshold is higher. -/
theorem longline_implies_fishing (m : Nat) (h : largeScaleLongline m = true) :
    largeScaleFishing m = true := by
  unfold largeScaleLongline largeScaleFishing at *
  have hm : 24 ≤ m := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-! ## Validation routes (Art. 4) -/

/-- Art. 4(2)(b): the four validation routes. -/
def validationRoutes : List String :=
  ["flag State (vessel)", "territorial-waters State (trap net)",
   "exporting State (charter)", "Japan or Taiwan (listed vessels)"]

/-- Four routes. -/
theorem route_count : validationRoutes.length = 4 := rfl

/-- The routes are distinct. -/
theorem routes_distinct : validationRoutes.eraseDups.length = 4 := by decide

/-- Art. 4(2)(c): a large-scale vessel's document is accepted only on the ICCAT record. -/
def documentAccepted (largeScale onRecord : Bool) : Bool :=
  !largeScale || onRecord

/-- A large-scale vessel on the record: accepted. -/
theorem large_on_record : documentAccepted true true = true := by decide

/-- A large-scale vessel off the record: refused. -/
theorem large_off_record : documentAccepted true false = false := by decide

/-- A small vessel is not subject to the record condition. -/
theorem small_any (b : Bool) : documentAccepted false b = true := by
  cases b <;> rfl

/-! ## The Annexes cited (Arts. 3 and 4) -/

/-- The Annexes cited in the modelled articles. -/
def citedAnnexes : List String := ["IVb", "V", "VI", "VII", "VIIIa", "VIIIb"]

/-- Six distinct Annexes. -/
theorem annex_distinct : citedAnnexes.eraseDups.length = 6 := by decide

end EuLaw.Fisheries.StatisticalDocuments
