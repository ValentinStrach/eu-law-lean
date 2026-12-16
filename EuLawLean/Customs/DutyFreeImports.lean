import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Non-application of customs duties on certain imports: Regulation (EU) 2026/1461

Source: Regulation (EU) 2026/1461 of the European Parliament and of the Council of 25 June 2026
on the non-application of customs duties on imports of certain goods, OJ L, 2026/1461,
30.6.2026, CELEX 32026R1461, ELI <https://eur-lex.europa.eu/eli/reg/2026/1461/oj>, retrieved
from CELLAR on 16 December 2026 (never consolidated; the CELEX text carries version
32026R1461). Adopted under Art. 207(2) TFEU.

Checked figures and rules:
* Art. 1: the customs duties of the Common Customs Tariff on imports of the goods under the
  CN codes of the Annex are 0 %.
* Art. 2: the Commission may suspend Art. 1 in whole or in part where the United States fails
  to implement the Joint Statement of 21 August 2025, undermines its objectives or the access
  of Union operators to its market, or disrupts the trade relationship (a), where there is
  sufficient indication of such future action (b), or where the objective circumstances
  changed since the Joint Statement (c); the suspension lasts as long as the circumstances
  persist; the examination procedure applies.
* Art. 3: the Trade Barriers Committee of Regulation 2015/1843 assists the Commission, with
  Art. 5 of Regulation 182/2011.
* Art. 4: on request, the national customs authorities reimburse duties paid in excess for
  goods imported between 1 August 2025 and 30 June 2026.
* Art. 5: the Commission assesses the effects by 31 January 2030, covering trade volumes and
  values since 1 August 2025, with a possible legislative proposal to extend, and keeps the
  European Parliament and the Council informed.
* Art. 6: entry into force on the day of publication (30 June 2026), application from
  1 August 2025 until 31 July 2030.

Assumptions:
* The Annex's CN codes are not modelled: a good is "listed" or not.
* Dates are calendar days, rates in the unit of the tariff.

Not modelled: the Annex list of CN codes.
-/

namespace EuLaw.Customs.DutyFreeImports

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: zero duty -/

/-- The duty rates of the Common Customs Tariff for a good. -/
structure DutyRates where
  tariffRate : Nat
  deriving Repr

/-- Art. 1: a listed good is duty-free, an unlisted one pays the tariff. -/
def applicableRate (listed : Bool) (d : DutyRates) : Nat :=
  if listed then 0 else d.tariffRate

/-- Art. 1: a listed good pays nothing. -/
theorem listed_zero (d : DutyRates) : applicableRate true d = 0 := rfl

/-- Art. 1: a listed good pays nothing whatever the tariff rate. -/
theorem listed_zero_whatever (rate : Nat) : applicableRate true { tariffRate := rate } = 0 := rfl

/-- Art. 1: an unlisted good pays the tariff. -/
theorem unlisted_tariff (d : DutyRates) : applicableRate false d = d.tariffRate := rfl

/-! ## Art. 2: suspension -/

/-- Art. 2(1): the cases of suspension. -/
inductive SuspensionGround where
  /-- (a) failure to implement the Joint Statement, or undermining its objectives. -/
  | frameworkNotImplemented
  /-- (b) sufficient indication of future failure. -/
  | indicationOfFutureFailure
  /-- (c) change of objective circumstances. -/
  | changeOfCircumstances
  deriving DecidableEq, Repr

/-- Art. 2(1): the three grounds. -/
def suspensionGrounds : List SuspensionGround :=
  [.frameworkNotImplemented, .indicationOfFutureFailure, .changeOfCircumstances]

/-- Art. 2(1): three grounds. -/
theorem suspension_ground_count : suspensionGrounds.length = 3 := rfl

/-- Art. 2(2): the suspension lasts as long as the circumstances persist. -/
def suspensionEnds (circumstancesPersist : Bool) : Bool := !circumstancesPersist

/-- Art. 2(2): once they no longer persist, the suspension ends. -/
theorem ends_when_no_longer : suspensionEnds false = true := rfl

/-- Art. 2(2): while they persist, it does not end. -/
theorem continues_while : suspensionEnds true = false := rfl

/-- Art. 2(1): the suspension follows the examination procedure. -/
def suspensionAdopted (examinationProcedure : Bool) : Bool := examinationProcedure

/-! ## Art. 3: committee -/

/-- Art. 3(2): the examination procedure. -/
def examination (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 3(2): it applies. -/
theorem examination_applies : examination true = true := rfl

/-! ## Art. 4: reimbursement -/

/-- Art. 4: the first day of the reimbursement period. -/
def reimbursementStart : Date := ⟨2025, 8, 1⟩

/-- Art. 4: the last day of the reimbursement period. -/
def reimbursementEnd : Date := ⟨2026, 6, 30⟩

/-- Art. 4: a reimbursement is due for an import within the period with duties paid in
    excess. -/
def reimbursable (importDate : Date) (excessDutyPaid : Bool) : Bool :=
  excessDutyPaid && decide (reimbursementStart.toDays ≤ importDate.toDays) &&
    decide (importDate.toDays ≤ reimbursementEnd.toDays)

/-- Art. 4: the day before the period is not covered. -/
theorem before_start_not_reimbursable : reimbursable ⟨2025, 7, 31⟩ true = false := rfl

/-- Art. 4: the first day is. -/
theorem at_start_reimbursable : reimbursable ⟨2025, 8, 1⟩ true = true := rfl

/-- Art. 4: the last day is. -/
theorem at_end_reimbursable : reimbursable ⟨2026, 6, 30⟩ true = true := rfl

/-- Art. 4: the day after is not. -/
theorem after_end_not_reimbursable : reimbursable ⟨2026, 7, 1⟩ true = false := rfl

/-- Art. 4: without excess duty, nothing to reimburse. -/
theorem no_excess_no_reimbursement : reimbursable ⟨2025, 9, 1⟩ false = false := rfl

/-! ## Art. 5: assessment -/

/-- Art. 5(1): the assessment deadline. -/
def assessmentDeadline : Date := ⟨2030, 1, 31⟩

/-- Art. 6: the end of application. -/
def applicationEnd : Date := ⟨2030, 7, 31⟩

/-- Art. 5(1): the assessment is due before the end of application. -/
theorem assessment_before_end : assessmentDeadline.toDays < applicationEnd.toDays := by
  decide

/-- Art. 5(2): an extension would need a legislative proposal. -/
def extensionProposal (proposal : Bool) : Bool := proposal

/-! ## Art. 6: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2026/1461, 30.6.2026). -/
def published : Date := ⟨2026, 6, 30⟩

/-- Art. 6: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 6: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 6: the start of application, 1 August 2025. -/
def applicationStart : Date := ⟨2025, 8, 1⟩

/-- Art. 6: the start of application precedes the publication, so the Regulation applies
    retroactively. -/
theorem retroactive_application : applicationStart.toDays < published.toDays := by decide

/-- Art. 4: the reimbursement ends on the publication day. -/
theorem reimbursement_ends_at_publication : reimbursementEnd = published := rfl

end EuLaw.Customs.DutyFreeImports
