import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 487/2009: Art. 101(3) agreements in air transport

Source: Council Regulation (EC) No 487/2009 of 25 May 2009 on the application of Article 81(3) of
the Treaty to certain categories of agreements and concerted practices in the air transport
sector (Codified version), OJ L 148, 11.6.2009, p. 1, ELI
<http://data.europa.eu/eli/reg/2009/487/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32009R0487>) on 17 December 2026. Article 81 was
renumbered Article 101 TFEU by the Treaty of Lisbon, in force since 1 December 2009.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It codifies
  and repeals Regulation (EEC) No 3976/87 (Art. 8).
* Art. 9: entry into force the twentieth day after publication, 1 July 2009.

## Provisions modelled

* Art. 2(1): the five exemptible practices (a) to (e) as data, counted and proved distinct.
* Art. 2(2): the two things each Commission Regulation specifies, restrictions or clauses
  allowed or not, and mandatory clauses or other conditions, as data.
* Art. 3 and Art. 4: an exemption Regulation is well formed only when it applies for a specified
  period and states its retroactive effect on existing agreements, each proved necessary; the
  interval of the specified period proved on the first day, the last day and the day after.
* Art. 5: the accession transitional period for agreements existing at the accession of
  Austria, Finland and Sweden, proved to exclude agreements already under EEA Art. 53(1); the
  1 January 1995 accession proved before this Regulation's entry into force.
* Art. 6: the comment period on the draft, at least one month, proved never shorter and kept
  longer when a longer one is proposed.
* Art. 7: the two consultation stages of the Advisory Committee, before publication of the
  draft and before adoption, as data.
* Art. 9: entry into force twenty days after publication, on 1 July 2009.

## Assumptions and readings

* Art. 3's "specified period" is modelled as an interval of day numbers, the start included
  and the day `start + durationDays` excluded; the duration itself is fixed by each Commission
  Regulation.
* Art. 4's retroactive effect is modelled as a required statement of the exemption Regulation.
* Art. 5's EEA exclusion is the one the text states; the accession date is the one of
  Austria, Finland and Sweden, 1 January 1995.
* Not modelled, and named in the articles JSON: Art. 1 (the Regulation applies to air
  transport) and Art. 8 (repeal of 3976/87 with the correlation table of Annex II).
-/

namespace EuLaw.Aviation.AirTransportExemption

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: categories of agreements -/

/-- The practices the Commission may exempt, Art. 2(1)(a) to (e). -/
inductive ExemptiblePractice where
  | jointSchedules
  | tariffConsultations
  | jointNewRoutes
  | slotAllocation
  | computerReservationSystems
  deriving DecidableEq, Repr

/-- Art. 2(1), in the order of the text. -/
def exemptiblePractices : List ExemptiblePractice :=
  [.jointSchedules, .tariffConsultations, .jointNewRoutes, .slotAllocation,
   .computerReservationSystems]

theorem exemptiblePractices_length : exemptiblePractices.length = 5 := rfl

theorem exemptiblePractices_nodup : exemptiblePractices.Nodup := by decide

/-- The practices at which the consistency duties of Art. 2(1)(d) and (e) are directed. -/
def consistencyPractices : List ExemptiblePractice := [.slotAllocation, .computerReservationSystems]

theorem consistencyPractices_length : consistencyPractices.length = 2 := rfl

/-- Each of them is one of the five. -/
theorem consistencyPractices_subset :
    ∀ p, p ∈ consistencyPractices → p ∈ exemptiblePractices := by
  intro p hp
  simp [consistencyPractices] at hp
  simp [exemptiblePractices]
  rcases hp with rfl | rfl <;> simp

/-- The two things each Commission Regulation specifies, Art. 2(2)(a), (b). -/
inductive RegulationContent where
  | restrictionsAllowedOrNot
  | mandatoryClausesOrConditions
  deriving DecidableEq, Repr

/-- Art. 2(2), both of them. -/
def regulationContents : List RegulationContent :=
  [.restrictionsAllowedOrNot, .mandatoryClausesOrConditions]

theorem regulationContents_length : regulationContents.length = 2 := rfl

/-! ## Arts. 3 and 4: an exemption Regulation -/

/-- An exemption Regulation under Art. 2, as Arts. 3 and 4 constrain it. -/
structure ExemptionRegulation where
  /-- Art. 3: it applies for a specified period. -/
  specifiedPeriod : Bool
  /-- Art. 4: it states that it applies retroactively to agreements existing at its entry
      into force. -/
  retroactiveToExisting : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: both statements are required. -/
def wellFormed (r : ExemptionRegulation) : Bool :=
  r.specifiedPeriod && r.retroactiveToExisting

theorem without_period : wellFormed ⟨false, true⟩ = false := rfl

theorem without_retroactivity : wellFormed ⟨true, false⟩ = false := rfl

theorem well_formed : wellFormed ⟨true, true⟩ = true := rfl

/-- Art. 3: the exemption applies for the specified period, start included, day
    `start + durationDays` excluded. -/
def withinPeriod (start durationDays day : Nat) : Bool :=
  decide (start ≤ day ∧ day < start + durationDays)

/-- The first day is inside the period. -/
theorem first_day (s d : Nat) (hd : 0 < d) : withinPeriod s d s = true := by
  unfold withinPeriod
  rw [decide_eq_true_eq]
  omega

/-- The last day is inside the period. -/
theorem last_day (s d : Nat) (hd : 0 < d) : withinPeriod s d (s + d - 1) = true := by
  unfold withinPeriod
  rw [decide_eq_true_eq]
  omega

/-- The day after is outside the period. -/
theorem day_after (s d : Nat) : withinPeriod s d (s + d) = false := by
  unfold withinPeriod
  rw [decide_eq_false_iff_not]
  omega

/-! ## Art. 5: the accession transitional period -/

/-- Art. 5: the transitional period applies to agreements existing at accession, unless they
    already fall under EEA Art. 53(1). -/
def accessionTransition (existingAtAccession underEea53 : Bool) : Bool :=
  existingAtAccession && !underEea53

/-- Agreements already under the EEA rule are excluded. -/
theorem eea_agreements_excluded : accessionTransition true true = false := rfl

/-- Existing agreements not under the EEA rule are covered. -/
theorem existing_agreements_covered : accessionTransition true false = true := rfl

/-- New agreements are not covered. -/
theorem new_agreements_not_covered : accessionTransition false false = false := rfl

/-- The accession of Austria, Finland and Sweden, 1 January 1995. -/
def accessionDate : Date := ⟨1995, 1, 1⟩

/-- OJ L 148 of 11 June 2009. -/
def publication : Date := ⟨2009, 6, 11⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- The accession precedes this Regulation by fourteen years. -/
theorem accession_before_entry : accessionDate < entryOn publication := by decide

/-! ## Art. 6: the comment period -/

/-- Art. 6: the comment period is a reasonable time limit, not less than one month. A
    proposed limit is raised to one month. -/
def commentPeriodMonths (proposed : Nat) : Nat :=
  max proposed 1

/-- Never shorter than one month. -/
theorem at_least_one_month (p : Nat) : 1 ≤ commentPeriodMonths p :=
  Nat.le_max_right _ _

/-- A proposed limit below one month is raised to one. -/
theorem raised_to_one : commentPeriodMonths 0 = 1 := rfl

/-- A longer proposed limit is kept. -/
theorem longer_kept : commentPeriodMonths 3 = 3 := rfl

/-! ## Art. 7: consultation of the Advisory Committee -/

/-- The two consultation stages of Art. 7. -/
inductive ConsultationStage where
  | beforePublishing
  | beforeAdopting
  deriving DecidableEq, Repr

/-- Art. 7 requires both. -/
def consultationStages : List ConsultationStage := [.beforePublishing, .beforeAdopting]

theorem consultationStages_length : consultationStages.length = 2 := rfl

/-! ## Art. 9: entry into force -/

/-- Art. 9 is a twenty-day offset from publication. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Regulation entered into force on 1 July 2009. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2009, 7, 1⟩ := by decide

/-! ## Art. 1: scope -/

/-- Art. 1: the Regulation applies to air transport. -/
inductive Mode where
  | air | rail | road | maritime
  deriving DecidableEq, Repr

def inScope (m : Mode) : Bool := m == .air

theorem air_in_scope : inScope .air = true := rfl

theorem road_out_of_scope : inScope .road = false := rfl

/-! ## Art. 8: repeal of Regulation 3976/87 -/

/-- Art. 8: references to the repealed Regulation 3976/87 are read as references to this
    Regulation, following the correlation table in Annex II. -/
def readReference (ref : String) : String :=
  if ref == "Regulation (EEC) No 3976/87" then "Regulation (EC) No 487/2009" else ref

theorem repealed_redirected :
    readReference "Regulation (EEC) No 3976/87" = "Regulation (EC) No 487/2009" := by decide

theorem other_unchanged : readReference "Regulation 1/2003" = "Regulation 1/2003" := by decide

end EuLaw.Aviation.AirTransportExemption
