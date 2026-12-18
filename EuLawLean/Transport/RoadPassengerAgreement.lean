import EuLawLean.Time.Calendar

/-!
# Implementation of the ASOR Agreement on occasional coach and bus services:
Council Regulation (EEC) No 56/83

Source: Council Regulation (EEC) No 56/83 of 16 December 1982 concerning the
implementation of the Agreement on the international carriage of passengers by road by
means of occasional coach and bus services (ASOR), OJ L 10, 13.1.1983, p. 1, ELI
<http://data.europa.eu/eli/reg/1983/56/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the competent authorities of the ASOR are those of the Member States, which may
  designate agencies (ASOR Art. 6).
* Art. 2: the transport authorisation for occasional services is issued by the competent
  authorities of the Member State concerned.
* Art. 3: the model control document is issued by the authorities of the Member State of
  registration or by an authorised agency.
* Art. 4: the measures required to implement the ASOR are adopted by the Member State
  authorities.
* Art. 5: the passenger list may be dispensed with only by agreement with the other
  Contracting Parties, the Member States then informing the Commission.
* Art. 6: the Member States' authorities inform one another of offences committed in their
  territory by carriers established in another Member State and of the penalties.
* Art. 7: the Commission informs the Member States of the declarations under ASOR
  Art. 17(1) (not bound by Art. 5(2)(b)) and of their withdrawal (Art. 17(2)).
* Art. 8: a Member State in difficulty informs the Commission and the others; the
  Commission examines, consults, and may request a meeting of the Contracting Parties
  (ASOR Art. 16(1)).
* Art. 9: a revision request goes to the Commission, which examines it, consults, reports
  to the Council and may request a revision conference (ASOR Art. 19(1)).
* Art. 10: likewise for a withdrawal, with the Commission giving notification of
  denunciation (ASOR Art. 20(2)).
* Art. 11: the Commission informs the Member States of approvals after entry into force
  (ASOR Art. 18(3)) and of denunciations.
* Art. 12: the Commission communicates the Regulation to the ECMT Secretariat, the Member
  States communicate their measures and competent authorities, and the Commission
  forwards them.
* Art. 13: the Member States take the required measures in good time for implementation
  from the ASOR's entry into force.
* Art. 14: entry into force on 1 February 1983, Arts. 1 to 12 applicable from the ASOR's
  entry into force.

Assumptions: none. Not modelled: the detailed procedure of the ASOR itself, represented by
references to its articles.
-/

namespace EuLaw.Transport.RoadPassengerAgreement

open EuLaw.Time

/-! ## Allocation of powers (Arts. 1 to 4) -/

/-- The three actors of the Regulation (Arts. 1 to 12). -/
inductive Actor where
  | memberState
  | commission
  | council
  deriving DecidableEq, Repr

/-- Art. 1: the competent authorities of the ASOR are those of the Member States. -/
def competentAuthority : Actor := .memberState

/-- The competent authority is the Member State, not the Commission. -/
theorem competent_not_commission : competentAuthority ≠ .commission := by decide

/-- Art. 4: the implementing measures are adopted by the Member State authorities. -/
def implements : Actor := .memberState

/-- The implementing power stays with the Member States. -/
theorem implements_eq : implements = .memberState := rfl

/-- Art. 3: the control document is issued by the State of registration or an authorised
    agency. -/
def mayIssueDocument (stateOfRegistration authorisedAgency : Bool) : Bool :=
  stateOfRegistration || authorisedAgency

/-- The State of registration may issue it. -/
theorem registration_may_issue : mayIssueDocument true false = true := rfl

/-- An authorised agency may too. -/
theorem agency_may_issue : mayIssueDocument false true = true := rfl

/-- Neither, nothing is issued. -/
theorem nobody_issues : mayIssueDocument false false = false := rfl

/-! ## Passenger list and offences (Arts. 5 and 6) -/

/-- Art. 5: the passenger list can be dispensed with only by bilateral or multilateral
    agreement. -/
def passengerListDispensed (bilateral multilateral : Bool) : Bool :=
  bilateral || multilateral

/-- A bilateral agreement suffices. -/
theorem bilateral_agreement : passengerListDispensed true false = true := rfl

/-- Without agreement the list is kept. -/
theorem no_agreement_list_kept : passengerListDispensed false false = false := rfl

/-- Art. 6: the authorities inform one another of an offence committed in their territory
    by a carrier established in another Member State. -/
def mustInform (offence carrierEstablishedInOtherMemberState : Bool) : Bool :=
  offence && carrierEstablishedInOtherMemberState

/-- A cross-border case is informed.
    -/
theorem inform_cross_border : mustInform true true = true := rfl

/-- A domestic carrier is not the case.
    -/
theorem no_inform_domestic_carrier : mustInform true false = false := rfl

/-- Nor is the absence of an offence.
    -/
theorem no_inform_without_offence : mustInform false true = false := rfl

/-! ## Declarations (Art. 7) -/

/-- Art. 7: a Contracting Party's declaration under ASOR Art. 17(1) makes it not bound by
    ASOR Art. 5(2)(b), until its withdrawal (Art. 17(2)). -/
def boundBy52b (declared withdrawn : Bool) : Bool :=
  !declared || withdrawn

/-- No declaration, bound. -/
theorem no_declaration_bound : boundBy52b false false = true := rfl

/-- After a declaration, not bound. -/
theorem declaration_not_bound : boundBy52b true false = false := rfl

/-- After withdrawal, bound again. -/
theorem withdrawal_bound_again : boundBy52b true true = true := rfl

/-! ## Difficulties and revision (Arts. 8 to 10) -/

/-- Art. 8(1): the steps on a Member State's difficulty. -/
def difficultySteps : List String :=
  ["Member State informs the Commission and the others", "Commission examines",
   "Commission consults the Member States concerned"]

/-- Three steps. -/
theorem difficultySteps_count : difficultySteps.length = 3 := rfl

/-- Art. 8(2) and 9(3): the Commission may request a meeting or conference of the
    Contracting Parties. -/
def requestsProcedure (memberStateRequest : Bool) : Bool :=
  memberStateRequest

/-- A request by a Member State reaches the Commission. -/
theorem request_reaches : requestsProcedure true = true := rfl

/-- Art. 9(2): the Commission reports to the Council, which alone may authorise
    negotiation. -/
def mayAuthoriseNegotiation : Actor := .council

/-- The Council authorises, not the Member States.
    -/
theorem council_authorises : mayAuthoriseNegotiation ≠ .memberState := by decide

/-- Art. 10(3): the Commission gives notification of denunciation. -/
def mayDenounce : Actor := .commission

/-- The Commission, not the Council.
    -/
theorem commission_denounces : mayDenounce ≠ .council := by decide

/-! ## Information (Arts. 11 and 12) -/

/-- Art. 11: the Commission informs the Member States of approvals after entry into force
    and of denunciations. -/
def informsMemberStates (approvalAfterEntry denunciation : Bool) : Bool :=
  approvalAfterEntry || denunciation

/-- An approval is passed on. -/
theorem approval_informed : informsMemberStates true false = true := rfl

/-- A denunciation too. -/
theorem denunciation_informed : informsMemberStates false true = true := rfl

/-- Art. 12: the chain of communication, from the Member State to the ECMT Secretariat. -/
def communicationChain : List String :=
  ["Commission", "other Member States", "ECMT Secretariat"]

/-- Three recipients. -/
theorem chain_count : communicationChain.length = 3 := rfl

/-! ## Timing (Arts. 13 and 14) -/

/-- Art. 14: the Regulation enters into force on 1 February 1983. -/
def inForceOn : Date := ⟨1983, 2, 1⟩

/-- Published on 13 January 1983 (OJ L 10). -/
def publishedOn : Date := ⟨1983, 1, 13⟩

/-- The publication precedes the entry into force. -/
theorem published_before_entry : publishedOn.toDays < inForceOn.toDays := by decide

/-- Art. 13: the measures must be taken in good time before the ASOR enters into force. -/
def inGoodTime (measuresTaken asorInForce : Date) : Bool :=
  decide (measuresTaken.toDays < asorInForce.toDays)

/-- One day before is in good time. -/
theorem good_time_example : inGoodTime ⟨1983, 1, 31⟩ ⟨1983, 2, 1⟩ = true := by decide

/-- On the day itself is not. -/
theorem same_day_not_good_time : inGoodTime ⟨1983, 2, 1⟩ ⟨1983, 2, 1⟩ = false := by decide

/-- Arts. 1 to 12 apply only from the ASOR's entry into force, later than this Regulation's
    own entry when the ASOR is not yet in force. -/
def applicableFrom (asorInForce : Date) : Date := asorInForce

/-- The application date is the ASOR's entry into force. -/
theorem applicableFrom_eq (d : Date) : applicableFrom d = d := rfl

end EuLaw.Transport.RoadPassengerAgreement
