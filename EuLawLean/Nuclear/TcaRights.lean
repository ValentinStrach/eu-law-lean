import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The Community's rights under the EU-UK Trade and Cooperation Agreement: Regulation (Euratom) 2023/1479

Source: Council Regulation (Euratom) 2023/1479 of 14 July 2023 laying down rules for the
exercise of the Community's rights in the implementation of the Trade and Cooperation
Agreement between the European Union and the European Atomic Energy Community, of the one
part, and the United Kingdom of Great Britain and Northern Ireland, of the other part,
OJ L 182, 19.7.2023, p. 86, CELEX 32023R1479, ELI
<https://eur-lex.europa.eu/eli/reg/2023/1479/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023R1479).

Checked figures and rules:
* Art. 1: the rules and procedures for the exercise of the Community's rights under the
  Trade and Cooperation Agreement (TCA), applying to the measures under Arts. 718 and 719
  TCA: (a) suspension and (b) termination of Protocol I as regards one or more Community
  programmes, activities or parts.
* Art. 2: the Commission adopts and gives effect to those measures by implementing acts;
  they are proportionate to the objectives and effective in maintaining the balance of
  rights and obligations; it may amend, suspend or repeal a suspension; a concerned Member
  State may request a suspension, and a negative response is explained to the Council;
  examination procedure, or the urgency procedure.
* Art. 3: the UK Committee, with Art. 5 of Regulation 182/2011 (examination) and Art. 8 with
  Art. 5 (urgency).
* Art. 4: a review report by 9 August 2028.
* Art. 5: entry into force on the twentieth day following publication (OJ of 19 July 2023,
  so 8 August 2023).

Assumptions:
* The measures, programmes and changes are counted or Booleans.
* Dates are calendar days.

Not modelled: the TCA itself.
-/

namespace EuLaw.Nuclear.TcaRights

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the measures covered -/

/-- Art. 1(2): the measures under Protocol I. -/
inductive MeasureKind where
  | suspension
  | termination
  deriving DecidableEq, Repr

/-- Art. 1(2): the two kinds. -/
def measureKinds : List MeasureKind := [.suspension, .termination]

/-- Art. 1(2): two kinds. -/
theorem measure_kind_count : measureKinds.length = 2 := rfl

/-- Art. 1(2): a measure concerns one or more programmes. -/
def programmesAffected (n : Nat) : Bool := decide (0 < n)

/-- Art. 1(2): zero programmes is not a measure. -/
theorem no_empty_measure : programmesAffected 0 = false := rfl

/-- Art. 1(2): one programme is enough. -/
theorem one_programme : programmesAffected 1 = true := rfl

/-! ## Art. 2: exercise of the rights -/

/-- Art. 2(2): the measures are proportionate and effective. -/
def measureValid (proportionate effective : Bool) : Bool := proportionate && effective

/-- Art. 2(2): both are necessary. -/
theorem both_needed : measureValid true false = false := rfl

/-- Art. 2(3): a suspension may be amended, suspended or repealed. -/
inductive MeasureChange where
  | amend
  | suspend
  | repeal
  deriving DecidableEq, Repr

/-- Art. 2(3): the three changes. -/
def measureChanges : List MeasureChange := [.amend, .suspend, .repeal]

/-- Art. 2(3): three changes. -/
theorem change_count : measureChanges.length = 3 := rfl

/-- Art. 2(4): a Member State's request is answered positively or explained to the Council.
    -/
def requestHandled (respondedPositively informsCouncil : Bool) : Bool :=
  respondedPositively || informsCouncil

/-- Art. 2(4): a negative response requires information to the Council. -/
theorem council_informed : requestHandled false false = false := rfl

/-- Art. 2(6): the urgency procedure. -/
def urgency (urgencyProcedure : Bool) : Bool := urgencyProcedure

/-! ## Art. 3: committee -/

/-- Art. 3(2): the examination procedure. -/
def examination (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 3(3): the urgency procedure applies Art. 8 with Art. 5 of Regulation 182/2011. -/
def urgencyWithExamination (examinationCore : Bool) : Bool := examinationCore

/-- Art. 3(3): the urgency procedure is not without the examination core. -/
theorem urgency_needs_core : urgencyWithExamination false = false := rfl

/-! ## Arts. 4 and 5: review and entry into force -/

/-- Art. 4: the review report deadline. -/
def reviewDeadline : Date := ⟨2028, 8, 9⟩

/-- Publication in the Official Journal (OJ L 182, 19.7.2023, p. 86). -/
def published : Date := ⟨2023, 7, 19⟩

/-- Art. 5: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 5: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 5: entry into force on 8 August 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 8, 8⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 4: the review comes after entry into force. -/
theorem review_after_entry : inForce.toDays < reviewDeadline.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Nuclear.TcaRights
