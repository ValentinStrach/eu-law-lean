import EuLawLean.Institutions.OfficialJournal

/-!
# Termination of the polyester staple fibres review

Council Implementing Regulation (EU) No 554/2011 of 30 May 2011 terminating the anti-dumping
proceeding on imports of polyester staple fibres originating in the People's Republic of China
(OJ L 150, 9.6.2011, p. 1), version 32011R0554, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg_impl/2011/554/oj

Checked figures and rules:
* Art. 1: the anti-dumping measures on synthetic staple fibres of polyesters, not carded,
  combed or otherwise processed for spinning (CN code 5503 20 00), from China are repealed and
  the proceeding terminated. The recitals give the duty rates of Regulation (EC) No 428/2005
  as 4,9 % to 49,7 %, the review request of 14 December 2009, its initiation of 16 March 2010,
  the applicant's withdrawal on 7 March 2011, and the rule that a proceeding is terminated on
  withdrawal unless termination is not in the Union interest (Arts. 9(1) and 11(2) of the basic
  Regulation).
* Art. 2: entry into force on the day following publication, 10 June 2011 for the OJ of
  9 June 2011.

Assumptions:
* The withdrawal rule is a reading of recital 8, which the article does not restate.
* The duty rates are in tenths of a percent (4,9 % is 49).

Not modelled: the product-level findings of the investigation and the individual duty rates of
the exporting producers.
-/

namespace EuLaw.Trade.PolyesterFibresReview554

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: duty band and termination -/

/-- The duty band of Regulation (EC) No 428/2005 (recital 1), in tenths of a percent. -/
def dutyInBand (tenths : Nat) : Bool :=
  decide (49 ≤ tenths) && decide (tenths ≤ 497)

/-- The lower boundary: 4,9 % is inside the band, 4,8 % is not. -/
theorem lower_boundary : dutyInBand 48 = false ∧ dutyInBand 49 = true := by decide

/-- The upper boundary: 49,7 % is inside the band, 49,8 % is not. -/
theorem upper_boundary : dutyInBand 497 = true ∧ dutyInBand 498 = false := by decide

/-- The facts of the termination (recital 8): the request was withdrawn, and no
    Union-interest obstacle was found. -/
structure Termination where
  requestWithdrawn : Bool
  unionInterestObstacle : Bool
  deriving DecidableEq, Repr

/-- Art. 1 with recital 8: the proceeding is terminated on withdrawal unless the Union
    interest is against it. -/
def terminated (t : Termination) : Bool :=
  t.requestWithdrawn && !t.unionInterestObstacle

/-- Art. 1: after the withdrawal with no obstacle, the proceeding is terminated. -/
theorem terminated_after_withdrawal :
    terminated ⟨true, false⟩ = true := rfl

/-- Art. 1: a Union-interest obstacle keeps it open despite the withdrawal. -/
theorem obstacle_keeps_open : terminated ⟨true, true⟩ = false := rfl

/-- Art. 1: without a withdrawal there is no termination on this ground. -/
theorem no_termination_without_withdrawal (o : Bool) : terminated ⟨false, o⟩ = false := by
  cases o <;> rfl

/-! ## Art. 2: chronological dates and entry into force -/

/-- The review request of 14 December 2009 (recital 2). -/
def reviewRequested : Date := ⟨2009, 12, 14⟩

/-- The initiation of 16 March 2010 (recital 5, OJ C 64 of that date). -/
def reviewInitiated : Date := ⟨2010, 3, 16⟩

/-- The withdrawal of the request on 7 March 2011 (recital 7). -/
def withdrawn : Date := ⟨2011, 3, 7⟩

/-- The request comes before the initiation. -/
theorem request_before_initiation : reviewRequested.toDays < reviewInitiated.toDays := by
  decide

/-- The withdrawal comes after the initiation, more than a year into the review. -/
theorem withdrawal_after_initiation : reviewInitiated.toDays < withdrawn.toDays := by decide

/-- Art. 2: publication on 9 June 2011 (OJ L 150). -/
def published : Date := ⟨2011, 6, 9⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: 10 June 2011. -/
theorem entry_eq : entryDate = ⟨2011, 6, 10⟩ := by decide

/-- Art. 2: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- The withdrawal precedes the entry into force. -/
theorem withdrawal_before_entry : withdrawn.toDays < entryDate.toDays := by decide

end EuLaw.Trade.PolyesterFibresReview554
