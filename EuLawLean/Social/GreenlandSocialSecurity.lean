import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical adaptations for Greenland: Council Regulation (EEC) No 1661/85

Source: Council Regulation (EEC) No 1661/85 of 13 June 1985 laying down the technical
adaptations to the Community rules on social security for migrant workers with regard to
Greenland, OJ L 160, 20.6.1985, p. 27, ELI <http://data.europa.eu/eli/reg/1985/1661/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: five Annexes of Regulation 574/72 amended, with the heading `Denmark with the
  exception of Greenland` repealed: Annexes 1, 2, 3, 4 and 10.
* Art. 2: two preserved situations for rights acquired or being acquired while Greenland
  belonged to the Communities: nationals of States other than Denmark who worked there,
  and nationals who worked in another Member State and reside in Greenland.
* Art. 3: Art. 22(1)(a) and (3) of Regulation 1408/71 and Arts 21 and 23 of Regulation
  574/72 remain in force for a STAY in Greenland (not a residence), with reciprocity for
  Danish nationals resident in Greenland staying in another Member State.
* Art. 4: entry into force on the day of publication; application from 1 February 1985
  for the Regulation, but Art. 3 only from the entry into force.

Assumptions: none. Not modelled: the content of the repealed Annex points.
-/

namespace EuLaw.Social.GreenlandSocialSecurity

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The amended Annexes (Art. 1) -/

/-- The five Annexes of Regulation 574/72 amended. -/
def amendedAnnexes : List String := ["1", "2", "3", "4", "10"]

/-- Five Annexes. -/
theorem annex_count : amendedAnnexes.length = 5 := rfl

/-- They are distinct. -/
theorem annexes_distinct : amendedAnnexes.eraseDups.length = 5 := by decide

/-- The tenth is the last. -/
theorem tenth_last : amendedAnnexes.getLast? = some "10" := by decide

/-- The repealed heading is `Denmark with the exception of Greenland`: Greenland leaves
    the Danish entry. -/
def repealedHeading : String := "Denmark with the exception of Greenland"

/-- The repealed heading verbatim. -/
theorem heading_value : repealedHeading = "Denmark with the exception of Greenland" := rfl

/-! ## The preserved rights (Art. 2) -/

/-- The two preserved situations. -/
def preservedCases : List String :=
  ["workers in Greenland resident elsewhere", "workers elsewhere residing in Greenland"]

/-- Two. -/
theorem preserved_count : preservedCases.length = 2 := rfl

/-- The two situations are distinct. -/
theorem preserved_distinct : preservedCases.eraseDups.length = 2 := by decide

/-! ## Stay and residence (Art. 3) -/

/-- Art. 3 distinguishes a stay from a residence. -/
inductive Presence where
  /-- A stay. -/
  | stay
  /-- A residence. -/
  | residence
  deriving DecidableEq, Repr

/-- Art. 3 covers only stays. -/
def art3Covers : Presence → Bool
  | .stay => true
  | .residence => false

/-- A stay is covered. -/
theorem stay_covered : art3Covers .stay = true := rfl

/-- A residence is not. -/
theorem residence_not : art3Covers .residence = false := rfl

/-- The two directions of the reciprocity: Danish residents in Greenland staying in another Member State, and nationals of other Member States staying in Greenland. -/
def directions : List String := ["Danish resident staying abroad", "other national staying in Greenland"]

/-- Two directions. -/
theorem direction_count : directions.length = 2 := rfl

/-! ## The two-tier application (Art. 4) -/

/-- The date from which the Regulation applies, 1 February 1985. -/
def appliesFrom : Date := ⟨1985, 2, 1⟩

/-- The main body applies from that date. -/
def mainApplies (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 3 applies only from the entry into force, a second tier. -/
def art3AppliesOn (entry d : Date) : Bool := decide (entry.toDays ≤ d.toDays) && mainApplies d

/-- Whenever Art. 3 applies, the main body applies. -/
theorem art3_needs_main (e d : Date) (h : art3AppliesOn e d = true) : mainApplies d = true := by
  unfold art3AppliesOn at h
  cases hm : mainApplies d
  · simp [hm] at h
  · rfl

/-- With an entry on 1 June 1985 and a stay on 1 March 1985, Art. 3 does not apply yet.
    -/
theorem before_entry : art3AppliesOn ⟨1985, 6, 1⟩ ⟨1985, 3, 1⟩ = false := by decide

/-- But the main body does apply from 1 February 1985. -/
theorem main_early : mainApplies ⟨1985, 3, 1⟩ = true := by decide

/-- With an entry on 1 June 1985 and a stay on 1 July 1985, Art. 3 applies. -/
theorem after_entry : art3AppliesOn ⟨1985, 6, 1⟩ ⟨1985, 7, 1⟩ = true := by decide

/-- The two tiers are distinct on 1 March 1985: the main body applies, Art. 3 does not. -/
theorem two_tiers :
    mainApplies ⟨1985, 3, 1⟩ = true ∧ art3AppliesOn ⟨1985, 6, 1⟩ ⟨1985, 3, 1⟩ = false := by
  decide

end EuLaw.Social.GreenlandSocialSecurity
