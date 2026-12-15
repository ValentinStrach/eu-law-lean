import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Application of an EEC-Switzerland Joint Committee Decision: Regulation (EEC) No 1534/82

Source: Council Regulation (EEC) No 1534/82 of 25 May 1982 on the application of Decision No 5/81
of the EEC-Switzerland Joint Committee amending Protocols 1 and 2 to the Agreement between the
European Economic Community and the said State, OJ L 174, 21.6.1982, p. 20, ELI
<http://data.europa.eu/eli/reg/1982/1534/oj>, original text 31982R1534 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: for the application of the Agreements between the EEC and the Swiss Confederation,
  Decision No 5/81 of the Joint Committee applies in the Community, its text attached.
* Art. 2: entry into force on the third day following publication; application with effect from
  1 January 1982.

Assumptions: the content of the amended Protocols is that of the attached Decision, not repeated.
The same numbered Decision, 5/81, is applied to three partner Agreements by Regulations 1531/82
(Iceland), 1532/82 (Norway) and this one; the three being separate acts, the parallel is checked
here as a self-contained table rather than by importing the other modules.
-/

namespace EuLaw.Trade.SwitzerlandOriginDecision

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Application of the Decision (Art. 1) -/

/-- Art. 1: the Decision is numbered 5/81. -/
def decisionNumber : String := "5/81"

/-- Art. 1: the partner State. -/
def partner : String := "Switzerland"

/-- Art. 1: the Decision applies only with its attached text. -/
def applies (attached : Bool) : Bool := attached

/-- Art. 1: with the text attached, it applies. -/
theorem applies_with_text : applies true = true := rfl

/-- Art. 1: without it, it does not. -/
theorem not_applies_without_text : applies false = false := rfl

/-- Art. 1: the two Protocols amended. -/
def amendedProtocols : List Nat := [1, 2]

/-- Art. 1: two Protocols are amended. -/
theorem protocol_count : amendedProtocols.length = 2 := rfl

/-! ## The three partner Agreements -/

/-- A partner Agreement applying a numbered Decision. -/
structure OriginDecision where
  /-- The partner State. -/
  partner : String
  /-- The Decision number. -/
  decision : String
  deriving DecidableEq, Repr

/-- The three partner Agreements read in the three Regulations of 25 May 1982. -/
def decisions : List OriginDecision :=
  [⟨"Iceland", "5/81"⟩, ⟨"Norway", "5/81"⟩, ⟨"Switzerland", "5/81"⟩]

/-- Three Agreements apply the Decision. -/
theorem decision_count : decisions.length = 3 := rfl

/-- They all apply the same numbered Decision. -/
theorem same_number : ∀ d ∈ decisions, d.decision = "5/81" := by
  decide

/-- The partners are pairwise distinct. -/
theorem partners_distinct : (decisions.map (·.partner)).Nodup := by
  decide

/-- Switzerland is among the partners. -/
theorem switzerland_listed : (⟨"Switzerland", "5/81"⟩ : OriginDecision) ∈ decisions := by
  decide

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 2: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

/-- Art. 2: the OJ publication of 21 June 1982. -/
def publication : Date := ⟨1982, 6, 21⟩

/-- Art. 2: application with effect from 1 January 1982. -/
def applicationDate : Date := ⟨1982, 1, 1⟩

/-- Art. 2: the application precedes the publication, so the Regulation is retroactive. -/
theorem retroactive : applicationDate.toDays < publication.toDays := by decide

/-- Art. 2: entry into force comes after the application date. -/
theorem entry_after_application (hol : List Date) :
    applicationDate.toDays < entryDate hol publication := by
  have h := entryDate_ge hol publication
  have hr := retroactive
  omega

/-- Art. 2: a date between the two (1 April 1982) is covered. -/
theorem april_covered : applicationDate.toDays ≤ (⟨1982, 4, 1⟩ : Date).toDays := by decide

end EuLaw.Trade.SwitzerlandOriginDecision
