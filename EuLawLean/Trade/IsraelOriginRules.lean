import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Application of the EEC-Israel origin rules: Council Regulation (EEC) No 2229/91

Source: Council Regulation (EEC) No 2229/91 of 17 June 1991 on the application of
Decision No 1/91 of the EEC-Israel Cooperation Council amending, as a consequence of the
introduction of the harmonized system, the Protocol concerning the definition of the
concept of `originating products` and methods of administrative cooperation, OJ L 211,
31.7.1991, p. 1, ELI <http://data.europa.eu/eli/reg/1991/2229/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 1/91 applies in the Community, its text attached.
* Art. 2: entry into force on the day following publication; application from
  1 January 1992.
* Decision No 1/91, Art. 2: the origin rules are based on the harmonized system, chapters
  and four-digit headings.
* Decision, Art. 3(2): non-originating materials are sufficiently worked when the
  product falls under a heading different from those of all the materials used.
* Decision, Art. 3(3): for the products of the Annex III list, the column 3 conditions
  apply instead.
* Decision, Art. 3(4): eight operations are always insufficient, (a) to (h), even with a
  change of heading.
* Decision, Art. 4: the value rule, on the customs value of the non-originating
  materials, with the list percentages (40 % in the steel example) and the 15 % for sets.
* Decision, Art. 5: the Annexes, with the direct transport and the vessel ownership
  conditions (50 % of ownership, 75 % of the crew).

Assumptions: percentages as stated in the lists. Not modelled: the whole of Annex II
and the administrative cooperation documents (EUR.1, invoice declaration).
-/

namespace EuLaw.Trade.IsraelOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The heading rule (Decision, Art. 3(2)) -/

/-- Whether one material falls under a heading other than the product's: the
    four-digit headings compared, applied to each material in turn. -/
def differentHeading (productHeading materialHeading : Nat) : Bool :=
  materialHeading != productHeading

/-- A material of another heading is sufficiently worked. -/
theorem other_heading : differentHeading 7208 7207 = true := by decide

/-- A material of the same heading is not. -/
theorem same_heading : differentHeading 7208 7208 = false := by decide

/-! ## Insufficient operations (Decision, Art. 3(4)) -/

/-- The eight listed insufficient operations, (a) to (h). -/
def insufficientOperations : List String :=
  ["preservation", "simple removal, sifting, sorting, washing, painting, cutting",
   "packaging changes", "marks and labels", "simple mixing", "simple assembly",
   "combination of the above", "slaughter of animals"]

/-- Eight operations. -/
theorem insufficient_count : insufficientOperations.length = 8 := rfl

/-- Whether an operation is listed as insufficient. -/
def insufficient (op : String) : Bool := insufficientOperations.contains op

/-- Slaughter is insufficient. -/
theorem slaughter_insufficient : insufficient "slaughter of animals" = true := by decide

/-- A manufacturing operation not listed is not insufficient by the list. -/
theorem weaving_not_insufficient : insufficient "weaving of fabric" = false := by decide

/-- Origin requires a heading change and no insufficient operation: the heading change
    alone is not enough. -/
def confersOrigin (headingChange insufficientOp : Bool) : Bool :=
  headingChange && !insufficientOp

/-- A plain heading change confers origin. -/
theorem plain_change : confersOrigin true false = true := rfl

/-- An insufficient operation defeats the heading change. -/
theorem insufficient_defeats : confersOrigin true true = false := by
  cases true <;> rfl

/-- Without a heading change, nothing is conferred. -/
theorem no_change : confersOrigin false false = false := rfl

/-! ## The value rule (Decision, Art. 4) -/

/-- The percentage of the ex-works price represented by the non-originating materials. -/
def nonOriginatingPercent (materialsValue exWorksPrice : Nat) : Nat :=
  materialsValue * 100 / exWorksPrice

/-- The rule is met when the percentage does not exceed the maximum of the list.
    -/
def withinMax (pct max : Nat) : Bool := decide (pct ≤ max)

/-- For a steel product of list rule 40 %: at 40 %, met. -/
theorem at_40 : withinMax (nonOriginatingPercent 40 100) 40 = true := by decide

/-- At 41 %, not met. -/
theorem at_41 : withinMax (nonOriginatingPercent 41 100) 40 = false := by decide

/-- For sets, the 15 % tolerance: at 15 %, met. -/
theorem set_at_15 : withinMax (nonOriginatingPercent 15 100) 15 = true := by decide

/-- For sets, 16 % is too much. -/
theorem set_at_16 : withinMax (nonOriginatingPercent 16 100) 15 = false := by decide

/-- The general textile tolerance, 10 %. -/
def textileTolerance : Nat := 10

/-- The textile tolerance is below the steel list maximum. -/
theorem textile_lower : textileTolerance < 40 := by decide

/-! ## Direct transport and vessels (Decision, Art. 5) -/

/-- Transport is direct when the goods stay under customs supervision through a third country, with no operation other than unloading, reloading or preservation. -/
def directTransportOk (customsSupervisionOnlyAllowedOps : Bool) : Bool :=
  customsSupervisionOnlyAllowedOps

/-- Direct transport is accepted with supervision and allowed operations only. -/
theorem direct_ok : directTransportOk true = true := rfl

/-- It is refused otherwise. -/
theorem direct_refused : directTransportOk false = false := rfl

/-- The ownership share of the Member State and Israel nationals required for a vessel, 50 %. -/
def ownershipThreshold : Nat := 50

/-- The crew share required, 75 %. -/
def crewThreshold : Nat := 75

/-- The crew threshold is above the ownership one. -/
theorem crew_above : ownershipThreshold < crewThreshold := by decide

/-! ## Dates (Art. 2 of the Regulation) -/

/-- Publication in the Official Journal on 31 July 1991. -/
def published : Date := ⟨1991, 7, 31⟩

/-- Entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Entered into force on 1 August 1991. -/
theorem entry_eq : entryDate = ⟨1991, 8, 1⟩ := by decide

/-- Application from 1 January 1992. -/
def appliesFrom : Date := ⟨1992, 1, 1⟩

/-- Application starts 153 days after entry into force. -/
theorem delay : appliesFrom.toDays = entryDate.toDays + 153 := by decide

/-! ## Transitional rules, replacement and application (Decision Arts. 6 to 8) -/

/-- Decision Art. 6(1): products exported before 1 January 1992 with a EUR 1 or EUR 2 are
    considered originating under the rules in force on 1 January 1992. -/
def harmonisedSystemStart : Date := ⟨1992, 1, 1⟩

/-- Decision Art. 6(2): EUR 1 certificates and EUR 2 forms issued before 1 January 1992 under
    the old rules are accepted up to and including 31 May 1992. -/
def oldProofAcceptedUntil : Date := ⟨1992, 5, 31⟩

/-- Decision Art. 6(2): an old proof is accepted when issued before 1 January 1992 and presented
    by 31 May 1992 inclusive. -/
def oldProofAccepted (issued presented : Date) : Bool :=
  decide (issued < harmonisedSystemStart) && decide (presented ≤ oldProofAcceptedUntil)

/-- Decision Art. 6(2): presented on 31 May 1992, accepted; on 1 June 1992, refused. -/
theorem old_proof_boundary :
    oldProofAccepted ⟨1991, 12, 20⟩ ⟨1992, 5, 31⟩ = true ∧
      oldProofAccepted ⟨1991, 12, 20⟩ ⟨1992, 6, 1⟩ = false := by decide

/-- Decision Art. 6(2): a proof issued on 1 January 1992 is not an old proof. -/
theorem new_year_not_old : oldProofAccepted ⟨1992, 1, 1⟩ ⟨1992, 2, 1⟩ = false := by decide

/-- Decision Art. 6(3): for goods exported before 1 January 1992, retrospective or duplicate
    certificates (Arts. 19 and 20 of the Protocol) may be issued under the old rules. -/
def retrospectiveUnderOldRules (exported : Date) : Bool := decide (exported < harmonisedSystemStart)

/-- Decision Art. 6(3): an export of 31 December 1991 keeps the old rules for duplicates. -/
theorem retrospective_example : retrospectiveUnderOldRules ⟨1991, 12, 31⟩ = true := by decide

/-- Decision Art. 7: Decision 1/78 is replaced. -/
def replacedDecision : String := "Decision No 1/78 of the EEC-Israel Cooperation Council"

/-- Decision Art. 8: the Decision applies from 1 January 1992, the start of the harmonised
    system rules. -/
def decisionApplication : Date := ⟨1992, 1, 1⟩

/-- Decision Arts. 6 and 8: the old-proof window closes after the application date. -/
theorem window_after_application : decisionApplication < oldProofAcceptedUntil := by decide

end EuLaw.Trade.IsraelOriginRules
