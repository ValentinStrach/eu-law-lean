import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Aid to hop producers for the 1995 harvest:
Council Regulation (EC) No 1601/96

Source: Council Regulation (EC) No 1601/96 of 30 July 1996 laying down, in respect of hops,
the amount of aid to producers for the 1995 harvest, OJ L 206, 16.8.1996, p. 46, ELI
<http://data.europa.eu/eli/reg/1996/1601/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1(1): for the 1995 harvest, aid is granted to producers of hops cultivated in the
  Community for the variety groups of the Annex and for experimental strains.
* Art. 1(2): the amount of the aid is that of the Annex.
* Art. 2: entry into force on the third day following publication: published on
  16 August 1996, in force on 19 August 1996.

Assumptions: amounts in cents. Not modelled: the Annex aid table, a CELLAR placeholder,
which keeps the act partial.
-/

namespace EuLaw.Agriculture.HopsAid1995

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Eligibility (Art. 1) -/

/-- A producer is eligible for the Annex variety groups or for experimental strains. -/
def eligible (annexGroup experimentalStrain : Bool) : Bool :=
  annexGroup || experimentalStrain

/-- A producer of a listed group is eligible. -/
theorem group_eligible : eligible true false = true := rfl

/-- A producer of experimental strains is too. -/
theorem strain_eligible : eligible false true = true := rfl

/-- Neither, not eligible. -/
theorem neither_not : eligible false false = false := rfl

/-- The harvest concerned, 1995, precedes the Regulation of 1996. -/
def harvestYearEnd : Date := ⟨1995, 12, 31⟩

/-- The adoption date, 30 July 1996. -/
def adoptedOn : Date := ⟨1996, 7, 30⟩

/-- The harvest is earlier than the Regulation. -/
theorem harvest_before_regulation : harvestYearEnd.toDays < adoptedOn.toDays := by decide

/-! ## Aid amounts (Art. 1(2)) -/

/-- The aid for a listed group, from the Annex (placeholder), kept as a parameter.
    -/
def aidForGroup (amountCents : Nat) : Nat :=
  amountCents

/-- The aid is the Annex amount. -/
theorem aid_is_annex (a : Nat) : aidForGroup a = a := rfl

/-! ## Entry into force (Art. 2) -/

/-- Published on 16 August 1996 (OJ L 206). -/
def publishedOn : Date := ⟨1996, 8, 16⟩

/-- Art. 2: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 19 August 1996. -/
theorem inForceOn_eq : inForceOn = ⟨1996, 8, 19⟩ := by decide

/-- After publication. -/
theorem after_publication : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Agriculture.HopsAid1995
