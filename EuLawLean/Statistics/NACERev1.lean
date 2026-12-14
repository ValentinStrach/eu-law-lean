import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# NACE statistical classification of economic activities: Regulation (EEC) No 3037/90

Source: Council Regulation (EEC) No 3037/90 of 9 October 1990 on the statistical classification
of economic activities in the European Community, OJ L 293, 24.10.1990, p. 1, ELI
<http://data.europa.eu/eli/reg/1990/3037/oj>, consolidated text 01990R3037-20080101,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a common classification for comparability, applying only to statistical purposes and
  not obliging Member States to collect data.
* Art. 2: NACE Rev. 1 with a first level of alphabetical sections, an intermediate level of
  two-character alphabetical subsections, and levels of two-digit divisions, three-digit groups
  and four-digit classes.
* Art. 4: aggregation authorisation where NACE positions do not fit the national structure, with
  no different subdivision of aggregated headings and a periodic review.
* Art. 5 and 6: implementation and management by the Commission, uniform application after
  consulting the Committee.
* Art. 7 and 8: the Statistical Programme Committee, its matters, among which the interpretation
  of NACE and minor amendments.
* Art. 9: the committee procedure, with a three-month period.
* Art. 11: the transitional period from 1 January 1993 to 31 December 1994, extensible.
* Art. 13: the correlation table published within six months of entry into force.
* Art. 14: entry into force on the twentieth day following publication.

Assumptions: the content of the NACE classification is Annex data, not modelled; the levels and
code shapes are.
-/

namespace EuLaw.Statistics.NACERev1

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Levels and codes (Art. 2) -/

/-- Art. 2: the five levels. -/
inductive Level where
  /-- Sections, alphabetical. -/
  | section
  /-- Subsections, two-character alphabetical. -/
  | subsection
  /-- Divisions, two digits. -/
  | division
  /-- Groups, three digits. -/
  | group
  /-- Classes, four digits. -/
  | class
  deriving DecidableEq, Repr

/-- Art. 2: the code kind of a level. -/
inductive CodeKind where
  /-- Letters. -/
  | letters
  /-- Digits. -/
  | digits
  deriving DecidableEq, Repr

/-- Art. 2: the code kind of each level. -/
def codeKind : Level → CodeKind
  | .section => .letters
  | .subsection => .letters
  | .division => .digits
  | .group => .digits
  | .class => .digits

/-- Art. 2: the length of the code of each level. -/
def codeLength : Level → Nat
  | .section => 1
  | .subsection => 2
  | .division => 2
  | .group => 3
  | .class => 4

/-- Art. 2: the section and the subsection are both alphabetical. -/
theorem both_letters : codeKind .section = codeKind .subsection := rfl

/-- Art. 2: the subsection and the division have the same code length but different kinds. -/
theorem same_length_different_kind :
    codeLength .subsection = codeLength .division ∧
      codeKind .subsection ≠ codeKind .division := by decide

/-- Art. 2: the numerical levels, divisions to classes, have strictly increasing lengths. -/
theorem digits_increase :
    codeLength .division < codeLength .group ∧ codeLength .group < codeLength .class := by
  decide

/-- Art. 2: the five levels. -/
def levels : List Level := [.section, .subsection, .division, .group, .class]

/-- Art. 2: five levels are defined. -/
theorem level_count : levels.length = 5 := rfl

/-! ## Purpose and scope (Art. 1) -/

/-- Art. 1(2): the classification applies only for statistical purposes. -/
def statisticalOnly (purpose : String) : Bool :=
  purpose == "statistics"

/-- Art. 1(2): statistics is a covered purpose. -/
theorem statistics_covered : statisticalOnly "statistics" = true := rfl

/-- Art. 1(2): a non-statistical purpose is not covered. -/
theorem taxation_not_covered : statisticalOnly "taxation" = false := rfl

/-- Art. 1(3): the Regulation does not per se oblige Member States to collect data. -/
def obligesCollection (_memberState : String) : Bool := false

/-- Art. 1(3): no Member State is obliged to collect data by the Regulation alone. -/
theorem no_collection_obligation (ms : String) : obligesCollection ms = false := rfl

/-! ## Aggregation (Art. 4) -/

/-- Art. 4: a Member State authorised to aggregate may not subdivide the aggregated headings
    differently from NACE. -/
def maySubdivide (aggregated : Bool) : Bool := !aggregated

/-- Art. 4: an aggregated heading may not be subdivided. -/
theorem aggregated_not_subdivided : maySubdivide true = false := rfl

/-- Art. 4: a non-aggregated heading may be. -/
theorem non_aggregated_subdivided : maySubdivide false = true := rfl

/-- Art. 4: the authorisation is reviewed periodically.
    The review is modelled by a Boolean showing it is not permanent. -/
def authorisationReviewed (_period : Nat) : Bool := true

/-! ## Commission and committee (Arts. 5 to 9) -/

/-- Art. 6: uniform application after consulting the Committee. -/
def afterConsultation (consulted : Bool) : Bool := consulted

/-- Art. 6: without consultation, no uniform application measure. -/
theorem no_measure_without_consultation : afterConsultation false = false := rfl

/-- Art. 7: the Committee is chaired by a Commission representative. -/
def chairedByCommission : Bool := true

/-- Art. 8: the matters of the Committee. -/
def committeeMatters : List String :=
  ["interpretation of NACE", "minor amendments"]

/-- Art. 8: two matters are modelled. -/
theorem matters_count : committeeMatters.length = 2 := rfl

/-- Art. 9(1): the committee period is three months. -/
def committeeMonths : Nat := 3

/-- Art. 9(1): the end of the period, under Regulation 1182/71. -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months committeeMonths)

/-- Art. 9(1): the period lasts at least three months. -/
theorem committee_ge (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ committeeDeadline hol d := by
  unfold committeeDeadline committeeMonths
  exact lastDay_le_periodEnd hol d (.months 3)

/-! ## Transition (Art. 11) -/

/-- Art. 11(1): the transitional period starts on 1 January 1993. -/
def transitionStart : Date := ⟨1993, 1, 1⟩

/-- Art. 11(1): and ends on 31 December 1994. -/
def transitionEnd : Date := ⟨1994, 12, 31⟩

/-- Art. 11(1): the period is ordered. -/
theorem transition_ordered : transitionStart.toDays < transitionEnd.toDays := by decide

/-- Art. 11(1): a date in 1993 is within the transitional period. -/
def withinTransition (d : Date) : Bool :=
  decide (transitionStart.toDays ≤ d.toDays) && decide (d.toDays ≤ transitionEnd.toDays)

/-- Art. 11(1): 1 January 1993 is within. -/
theorem within_start : withinTransition ⟨1993, 1, 1⟩ = true := by decide

/-- Art. 11(1): 1 January 1995 is not. -/
theorem after_end : withinTransition ⟨1995, 1, 1⟩ = false := by decide

/-! ## Correlation table and entry into force (Arts. 13 and 14) -/

/-- Art. 13: the correlation table is published within six months of entry into force. -/
def correlationMonths : Nat := 6

/-- Art. 13: the deadline, under Regulation 1182/71. -/
def correlationDeadline (hol : List Date) (entry : Date) : Nat :=
  periodEnd hol entry (.months correlationMonths)

/-- Art. 13: the deadline is at least six months after entry into force. -/
theorem correlation_ge (hol : List Date) (d : Date) :
    (d.addMonths 6).toDays ≤ correlationDeadline hol d := by
  unfold correlationDeadline correlationMonths
  exact lastDay_le_periodEnd hol d (.months 6)

/-- Art. 14: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 14: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Statistics.NACERev1
