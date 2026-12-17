import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Implementation of the Joint Declaration with Malta on the rules-of-origin review:
Council Regulation (EEC) No 3451/91

Source: Council Regulation (EEC) No 3451/91 of 25 November 1991 establishing provisions for
the implementation of the Joint Declaration attached to Decision No 1/89 of the EEC-Malta
Association Council, OJ L 327, 29.11.1991, p. 1, ELI
<http://data.europa.eu/eli/reg/1991/3451/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the Community's common position for the decisions of the EEC-Malta Association
  Council on the review of the changes made to the rules of origin after the introduction
  of the Harmonized System, under the Joint Declaration annexed to Decision No 1/89, is
  adopted in accordance with the procedure laid down in Art. 14 of Regulation (EEC) No
  802/68.
* Recital 4: the review concerns only cases where the transposition into the Harmonized
  System was not entirely neutral and the substance of the previous rules of origin has to
  be restored.
* Recital 6: the common position is adopted by the Commission under that procedure, so that
  the three-month window of the Joint Declaration (a decision of the Association Council on
  a request of either party) can be met.
* Art. 2: entry into force on the third day following publication, binding in its entirety
  and directly applicable in all Member States. Published on 29 November 1991, so in force
  on 2 December 1991; adopted on 25 November 1991.

Assumptions: the Joint Declaration itself is not reproduced in the CELEX text, so its
three-month window is taken from the recitals. Not modelled: the detailed origin rules of
Decision No 1/89 and the content of the common position.
-/

namespace EuLaw.Trade.MaltaJointDeclaration

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Harmonized System review (Art. 1, recital 4) -/

/-- Recital 4: a review is warranted only where the transposition into the Harmonized
    System was not entirely neutral and the substance of the previous rules of origin has
    to be restored. -/
def reviewWarranted (neutralTransposition restoreSubstance : Bool) : Bool :=
  !neutralTransposition && restoreSubstance

/-- A neutral transposition rules the review out, whatever has to be restored. -/
theorem neutral_no_review (restore : Bool) : reviewWarranted true restore = false := rfl

/-- Without a restoration the review is not warranted either. -/
theorem no_restore_no_review (neutral : Bool) : reviewWarranted neutral false = false := by
  cases neutral <;> rfl

/-- Both conditions together warrant the review. -/
theorem review_warranted (neutral restore : Bool) (h1 : neutral = false)
    (h2 : restore = true) : reviewWarranted neutral restore = true := by
  rw [h1, h2]; rfl

/-! ## Adoption of the common position (Art. 1, recital 6) -/

/-- Possible adopters of the Community's common position. -/
inductive Adopter where
  | commission
  | council
  deriving DecidableEq, Repr

/-- Art. 1: the common position is adopted in accordance with the Art. 14 procedure of
    Regulation 802/68; recital 6 names the Commission as the adopter. Without the procedure
    no common position exists. -/
def commonPosition (art14Procedure : Bool) : Option Adopter :=
  if art14Procedure then some .commission else none

/-- Without the Art. 14 procedure nothing is adopted. -/
theorem no_procedure_no_position : commonPosition false = none := rfl

/-- With the procedure, the Commission adopts the common position. -/
theorem commission_adopts : commonPosition true = some .commission := rfl

/-- The Council never adopts the common position under Art. 1. -/
theorem council_never_adopts (b : Bool) : commonPosition b ≠ some .council := by
  cases b <;> decide

/-! ## The three-month window (Joint Declaration, recited) -/

/-- The Association Council decides within three months of a request by either party. -/
def decisionDeadline (request : Date) : Date := request.addMonths 3

/-- For a request of 1 January the deadline is 1 April. -/
theorem deadline_example : decisionDeadline ⟨1991, 1, 1⟩ = ⟨1991, 4, 1⟩ := by decide

/-- The deadline never falls before the request. -/
theorem request_le_deadline {request : Date} (hd : request.Valid) :
    request.toDays ≤ (decisionDeadline request).toDays :=
  Date.toDays_le_addMonths hd 3

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- Three days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d (.nthDayFollowing 3) 3 rfl

/-- Entry never precedes publication. -/
theorem published_le_entry (d : Date) : d ≤ entryOn d :=
  pub_le_entryIntoForce d (.nthDayFollowing 3) 3 rfl

/-- The act was adopted in Brussels on 25 November 1991. -/
def adopted : Date := ⟨1991, 11, 25⟩

/-- It was published on 29 November 1991 (OJ L 327). -/
def published : Date := ⟨1991, 11, 29⟩

/-- Entry into force, 2 December 1991. -/
def inForce : Date := entryOn published

/-- The act was adopted before it was published. -/
theorem adopted_before_publication : adopted.toDays < published.toDays := by decide

/-- It entered into force on 2 December 1991. -/
theorem inForce_eq : inForce = ⟨1991, 12, 2⟩ := by decide

/-- And after its adoption. -/
theorem adopted_before_inForce : adopted.toDays < inForce.toDays := by decide

/-- Art. 2: directly applicable, so no transposition is needed in any Member State. -/
def needsTransposition (_memberState : String) : Bool := false

/-- No Member State needs to transpose it. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Trade.MaltaJointDeclaration
