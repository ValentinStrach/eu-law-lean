import EuLawLean.Time.Calendar

/-!
# Second and third stages of the plant protection review:
Commission Regulation (EC) No 451/2000

Source: Commission Regulation (EC) No 451/2000 of 14 February 2000 laying down the detailed
rules for the implementation of the second and third stages of the work programme referred
to in Article 8(2) of Council Directive 91/414/EEC, OJ L 55, 29.2.2000, p. 25, ELI
<http://data.europa.eu/eli/reg/2000/451/oj>, consolidated version of 26 June 2003
(`02000R0451-20030626`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(2) and (3): the second stage evaluates the substances of Annex I, the third stage
  reports on those of Annex II, the first with a view to inclusion in Annex I to the
  Directive, the second with a view to a later priority list.
* Art. 1(4): the Art. 6(2) and (3) procedures of the Directive do not apply while the
  procedures of this Regulation are not finalised.
* Art. 2: the products and substances take the Directive's definitions, and the producer is
  the manufacturer or sole representative inside the Community, the sole representative or
  the importer outside.
* The recitals: the twelve-year period of the work programme under Art. 8(2), and the fees
  paid to the rapporteur Member States for the second stage and to the authority designated
  by the Commission for the third stage.

Assumptions: none. Not modelled: Annexes I and II of substances and Arts. 3 onwards, which
keep the act partial.
-/

namespace EuLaw.Agriculture.PlantProtectionReview2000

/-- The two stages of the programme.
    -/
inductive Stage where
  | second
  | third
  deriving DecidableEq, Repr

/-- The Annex of substances of each stage.
    -/
def annexOf : Stage → String
  | .second => "I"
  | .third => "II"

/-- The second stage uses Annex I. -/
theorem second_annex : annexOf .second = "I" := rfl

/-- The third stage uses Annex II. -/
theorem third_annex : annexOf .third = "II" := rfl

/-- The two Annexes differ. -/
theorem annexes_differ : annexOf .second ≠ annexOf .third := by decide

/-- The outcome aimed at by each stage.
    -/
inductive Outcome where
  | inclusionInAnnexI
  | laterPriorityList
  deriving DecidableEq, Repr

/-- The second stage aims at inclusion, the third at a later priority list.
    -/
def outcomeOf : Stage → Outcome
  | .second => .inclusionInAnnexI
  | .third => .laterPriorityList

/-- For the second stage. -/
theorem second_outcome : outcomeOf .second = .inclusionInAnnexI := rfl

/-- For the third. -/
theorem third_outcome : outcomeOf .third = .laterPriorityList := rfl

/-- Who receives the fee: the rapporteur Member State for the second stage, the authority
    designated by the Commission for the third.
    -/
def feeRecipient : Stage → String
  | .second => "rapporteur Member State"
  | .third => "authority designated by the Commission"

/-- The two recipients differ. -/
theorem recipients_differ : feeRecipient .second ≠ feeRecipient .third := by decide

/-- The twelve-year period of the work programme (recital). -/
def programmeYears : Nat := 12

/-- In months, 144.
    -/
theorem programme_months : programmeYears * 12 = 144 := by decide

/-- The Art. 6 procedures of the Directive apply only once the review is finalised
    (Art. 1(4)). -/
def directiveProcedureApplies (reviewFinalised : Bool) : Bool :=
  reviewFinalised

/-- Before finalisation, not. -/
theorem not_before : directiveProcedureApplies false = false := rfl

/-- After, yes. -/
theorem after_finalised : directiveProcedureApplies true = true := rfl

/-!
## Definitions (Art. 2)
-/

/-- Where the active substance is produced. -/
inductive Origin where
  | insideCommunity
  | outsideCommunity
  deriving DecidableEq, Repr

/-- Who counts as producer: the manufacturer or its sole representative inside the
    Community, the sole representative or the importer outside.
    -/
def producerFor : Origin → String
  | .insideCommunity => "manufacturer or sole representative"
  | .outsideCommunity => "sole representative or importer"

/-- Inside the Community. -/
theorem inside_eq : producerFor .insideCommunity = "manufacturer or sole representative" := rfl

/-- Outside. -/
theorem outside_eq : producerFor .outsideCommunity = "sole representative or importer" := rfl

/-- The two cases differ.
    -/
theorem origins_differ : producerFor .insideCommunity ≠ producerFor .outsideCommunity := by
  decide

end EuLaw.Agriculture.PlantProtectionReview2000
