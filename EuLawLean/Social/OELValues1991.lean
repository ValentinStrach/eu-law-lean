import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 91/322/EEC: indicative occupational exposure limit values

Source: Commission Directive 91/322/EEC of 29 May 1991 on establishing indicative limit
values by implementing Council Directive 80/1107/EEC on the protection of workers from the
risks related to exposure to chemical, physical and biological agents at work,
OJ L 177, 5.7.1991, p. 22, consolidated text 01991L0322-20180821 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01991L0322-20180821>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (21 August 2018).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the indicative limit values of the Annex are those of which Member States take
  account under Art. 4(4)(b) of Directive 80/1107/EEC, recorded with the article number as
  data.
* Art. 2: the transposition deadline of 31 December 1993, proved to come after the
  5 July 1991 publication.
* Art. 3: addressed to all the Member States.
* Annex: the six agent rows still in force after the amendments as data (mg/m3 in tenths
  and ppm, 0 meaning no value), the three rows without a ppm value counted, the eight-hour
  reference period recorded, and the highest and lowest mg/m3 by folds.

## Assumptions and readings

* The Annex table is flat text with many deleted rows (marked by the amendments); only the
  six surviving agent rows are modelled, read one by one.
-/

namespace EuLaw.Social.OELValues1991

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the basis -/

/-- Art. 1: the limit values are set under Art. 4(4)(b) of Directive 80/1107/EEC. -/
def basisArticle : Nat := 4
def basisParagraphs : List Nat := [4, 2]  -- (4) and subparagraph (b), recorded

theorem basis_article : basisArticle = 4 := rfl

/-! ## Art. 2: the transposition deadline -/

def publication : Date := ⟨1991, 7, 5⟩
def transpositionDeadline : Date := ⟨1993, 12, 31⟩

theorem deadline_after_publication : publication < transpositionDeadline := by decide

/-- The Member States also communicate the national provisions adopted. -/
def communicationDuty : Bool := true

theorem communication : communicationDuty = true := rfl

/-! ## Art. 3: addressees -/

/-- Art. 3: addressed to the Member States, all of them. -/
def addressedToAllMemberStates : Bool := true

theorem all_member_states : addressedToAllMemberStates = true := rfl

/-! ## Annex: the six surviving rows -/

/-- One agent row of the Annex: mg/m3 in tenths (0,1 is 1) and ppm (0 meaning none). -/
structure ILVRow where
  agent : String
  mgm3Tenths : Nat
  ppm : Nat
  deriving DecidableEq, Repr

/-- Annex: the six agent rows still in force after the amendments, in table order. -/
def rows : List ILVRow :=
  [⟨"Picric acid", 1, 0⟩,
   ⟨"Naphtalene", 500, 10⟩,
   ⟨"Pyridine", 150, 5⟩,
   ⟨"Cresols (all isomers)", 220, 5⟩,
   ⟨"Platinum (metallic)", 10, 0⟩,
   ⟨"Tin (inorganic compounds as Sn)", 20, 0⟩]

theorem rows_length : rows.length = 6 := rfl

/-- Three rows have no ppm value. -/
theorem ppm_rows :
    (rows.filter (·.ppm == 0)).map (·.agent) =
      ["Picric acid", "Platinum (metallic)", "Tin (inorganic compounds as Sn)"] := by
  decide

/-- The highest mg/m3 is the naphthalene one, the lowest the picric acid one. -/
theorem highest_mgm3 : (rows.map (·.mgm3Tenths)).foldl max 0 = 500 := by decide
theorem lowest_mgm3 : (rows.map (·.mgm3Tenths)).foldl min 10000 = 1 := by decide

/-- Naphthalene has the highest ppm too. -/
theorem highest_ppm : (rows.map (·.ppm)).foldl max 0 = 10 := by decide

/-- Every agent name is distinct. -/
theorem agents_distinct : (rows.map (·.agent)).eraseDups.length = 6 := by decide

/-- Footnote (3): the limit values are measured over an eight-hour reference period. -/
def referencePeriodHours : Nat := 8

theorem eight_hours : referencePeriodHours = 8 := rfl

end EuLaw.Social.OELValues1991
