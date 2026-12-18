import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Regulation (EC) No 1626/2000: ad-hoc modules 2001-2004

Source: Commission Regulation (EC) No 1626/2000 of 24 July 2000 implementing Council
Regulation (EC) No 577/98 on the organisation of a labour force sample survey in the
Community as regards the 2001 to 2004 programme of ad hoc modules to the labour force survey,
OJ L 187, 26.7.2000, p. 5, <https://eur-lex.europa.eu/eli/reg/2000/1626/oj>, text of CELEX
32000R1626 retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32000R1626>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the programme of ad hoc modules for the years 2001 to 2004 is laid down in the
  Annex: length and patterns of working time (2001), employment of disabled people (2002),
  lifelong learning (2003) and transition from school to working life (2004), each with the
  second quarter as reference period and results transmitted before 31 March of the following
  year.
* Art. 2: entry into force on the twentieth day following publication (OJ of 26 July 2000).

Assumptions and readings:
* The module names, reference years and transmission deadlines are data read from the Annex.
* "Before 31 March" is modelled as the deadline 31 March, strict reading stated in the
  deadline predicate (`before`).
* The reference period "second quarter" is the months 4, 5 and 6.
-/

namespace EuLaw.Statistics.LabourForceAdHoc2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the programme -/

/-- One ad-hoc module of the Annex. -/
structure AdHocModule where
  /-- The module subject. -/
  name : String
  /-- The reference period year (second quarter). -/
  referenceYear : Nat
  /-- The deadline for transmission of the results. -/
  transmissionDeadline : Date
  deriving DecidableEq, Repr

/-- Art. 1: the Annex programme. -/
def modules : List AdHocModule :=
  [ ⟨"length and patterns of working time", 2001, ⟨2002, 3, 31⟩⟩
  , ⟨"employment of disabled people", 2002, ⟨2003, 3, 31⟩⟩
  , ⟨"lifelong learning", 2003, ⟨2004, 3, 31⟩⟩
  , ⟨"transition from school to working life", 2004, ⟨2005, 3, 31⟩⟩ ]

/-- Art. 1: four modules for four years. -/
theorem modules_count : modules.length = 4 := rfl

/-- Art. 1: the reference years are consecutive, 2001 to 2004. -/
theorem reference_years : modules.map (·.referenceYear) = [2001, 2002, 2003, 2004] := rfl

/-- Art. 1: each transmission deadline falls in the year after its reference year. -/
theorem deadline_next_year :
    modules.all (fun m => m.transmissionDeadline.year == m.referenceYear + 1) = true := by
  decide

/-- Art. 1: each transmission deadline comes after the end of its reference year. -/
theorem deadline_after_reference_year :
    modules.all
      (fun m => decide ((⟨m.referenceYear, 12, 31⟩ : Date).toDays < m.transmissionDeadline.toDays))
      = true := by
  decide

/-- Art. 1: the transmission deadlines are strictly increasing. -/
theorem deadlines_increasing :
    ((modules.map (·.transmissionDeadline)).zip ((modules.map (·.transmissionDeadline)).drop 1)
        |>.all (fun p => decide (p.1.toDays < p.2.toDays))) = true := by
  decide

/-- Art. 1: the second quarter, the reference period of every module. -/
def secondQuarter : List Nat := [4, 5, 6]

theorem secondQuarter_count : secondQuarter.length = 3 := rfl

theorem secondQuarter_months : secondQuarter.eraseDups.length = 3 := by decide

/-- Art. 1: a deadline is met only if the transmission is before 31 March. -/
def before (transmitted deadline : Date) : Bool :=
  decide (transmitted.toDays < deadline.toDays)

theorem day_before_meets : before ⟨2002, 3, 30⟩ ⟨2002, 3, 31⟩ = true := by decide

theorem deadline_day_late : before ⟨2002, 3, 31⟩ ⟨2002, 3, 31⟩ = false := by decide

/-! ## Art. 2: entry into force -/

/-- Publication date, from the OJ header ("26/07/2000"). -/
def publicationDate : Date := ⟨2000, 7, 26⟩

/-- Art. 2: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 2: entry into force is 20 days after publication. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 1 and Art. 2: entry into force precedes the first reference period. -/
theorem entry_before_first_module :
    entryDate.toDays < (⟨2001, 1, 1⟩ : Date).toDays := by
  decide

end EuLaw.Statistics.LabourForceAdHoc2000
