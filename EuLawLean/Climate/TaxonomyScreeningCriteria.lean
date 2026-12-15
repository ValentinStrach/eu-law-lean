import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Technical screening criteria of the climate objectives: Delegated Regulation (EU) 2021/2139

Source: Commission Delegated Regulation (EU) 2021/2139 of 4 June 2021 supplementing Regulation
(EU) 2020/852 by establishing the technical screening criteria for determining the conditions
under which an economic activity qualifies as contributing substantially to climate change
mitigation or climate change adaptation and for determining whether that economic activity causes
no significant harm to any of the other environmental objectives,
OJ L 442, 9.12.2021, p. 1, ELI <http://data.europa.eu/eli/reg_del/2021/2139/oj>, consolidated text
02021R2139-20260101, retrieved from CELLAR.

This is a partial contribution: the four articles are modelled, while the technical screening
criteria of the Annexes (over a million characters of activity-specific thresholds) are data.

Checked figures and rules:
* Art. 1: the mitigation criteria and the no-significant-harm test are in Annex I.
* Art. 2: the adaptation criteria are in Annex II.
* Art. 2a: the review also assesses the necessity to amend the dates of Annex I, Sections 4.27 to
  4.31, taking into account the technical progress in accident-tolerant fuel commercialisation.
* Art. 3: entry into force on the twentieth day following publication, application from
  1 January 2022.

Assumptions: the criteria themselves are Annex data, not modelled; the structure of a
qualification is.
-/

namespace EuLaw.Climate.TaxonomyScreeningCriteria

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Annexes and objectives (Arts. 1 and 2) -/

/-- The two climate objectives addressed. -/
inductive ClimateObjective where
  /-- Climate change mitigation. -/
  | mitigation
  /-- Climate change adaptation. -/
  | adaptation
  deriving DecidableEq, Repr

/-- The Annex holding the criteria for each objective. -/
def annexOf : ClimateObjective → Nat
  | .mitigation => 1
  | .adaptation => 2

/-- Art. 1: mitigation is in Annex I. -/
theorem mitigation_annex : annexOf .mitigation = 1 := rfl

/-- Art. 2: adaptation is in Annex II. -/
theorem adaptation_annex : annexOf .adaptation = 2 := rfl

/-- The two objectives are in different Annexes. -/
theorem distinct_annexes : annexOf .mitigation ≠ annexOf .adaptation := by decide

/-! ## Structure of a qualification -/

/-- An activity qualifies when it contributes substantially, causes no significant harm to the
    other objectives, and meets the minimum safeguards of Regulation 2020/852. -/
def qualifies (substantial noSignificantHarm safeguards : Bool) : Bool :=
  substantial && noSignificantHarm && safeguards

/-- All three conditions are necessary. -/
theorem all_needed (a b : Bool) : qualifies a b false = false := by
  cases a <;> cases b <;> rfl

/-- With all three the activity qualifies. -/
theorem qualifies_all : qualifies true true true = true := rfl

/-- The number of "other" objectives for an activity aimed at one of `n` objectives. -/
def otherObjectives (n : Nat) : Nat := n - 1

/-- With the six objectives of Art. 9 of Regulation 2020/852, five are "other". -/
theorem other_of_six : otherObjectives 6 = 5 := by decide

/-- The no-significant-harm test concerns only the other objectives, not the one aimed at. -/
def testsSameObjective (aimed other : Nat) : Bool := aimed == other

/-- The same objective is recognised as such. -/
theorem same_objective (o : Nat) : testsSameObjective o o = true := by
  simp [testsSameObjective]

/-- Two different objectives are distinguished, so the no-harm test applies to the other one. -/
theorem different_objectives : testsSameObjective 1 2 = false := by decide

/-! ## Review (Art. 2a) -/

/-- Art. 2a: the Annex I sections whose dates are reviewed. -/
def reviewedSections : List String := ["4.27", "4.28", "4.29", "4.30", "4.31"]

/-- Art. 2a: five sections are reviewed. -/
theorem section_count : reviewedSections.length = 5 := rfl

/-- Art. 2a: section 4.27 is among them. -/
theorem section_427 : "4.27" ∈ reviewedSections := by decide

/-- Art. 2a: section 4.32 is not. -/
theorem section_432 : "4.32" ∉ reviewedSections := by decide

/-- Art. 2a: the review of the dates of sections 4.27 and 4.28 takes into account technical
    progress in accident-tolerant fuel commercialisation. -/
def takesIntoAccount (sectionId : String) : Bool :=
  sectionId == "4.27" || sectionId == "4.28"

/-- Art. 2a: for 4.27 it does. -/
theorem accounts_427 : takesIntoAccount "4.27" = true := by decide

/-- Art. 2a: for 4.29 it does not. -/
theorem not_accounts_429 : takesIntoAccount "4.29" = false := by decide

/-! ## Entry into force and application (Art. 3) -/

/-- Art. 3: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- Art. 3: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 3: application from 1 January 2022. -/
def applicationDate : Date := ⟨2022, 1, 1⟩

/-- Art. 3: for the OJ of 9 December 2021, entry into force on 29 December 2021, before the
    application date. -/
theorem entry_before_application :
    (entryDate ⟨2021, 12, 9⟩).toDays < applicationDate.toDays := by decide

end EuLaw.Climate.TaxonomyScreeningCriteria
