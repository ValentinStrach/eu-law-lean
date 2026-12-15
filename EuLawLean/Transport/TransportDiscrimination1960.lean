import EuLawLean.Time.Calendar

/-!
# Abolition of discrimination in transport rates: Regulation No 11 of 1960

Source: Regulation No 11 concerning the abolition of discrimination in transport rates and
conditions (EEC Council, 27 June 1960), OJ No 52, 16.8.1960, p. 1121, ELI
<http://data.europa.eu/eli/reg/1960/11/oj>, consolidated text 01960R0011-20080710, retrieved from
CELLAR.

This is a partial contribution: the anti-discrimination rule, the transport document, the nature
of the decisions, the right to be heard, the responsibility for servants and the jurisdiction of
the Court are modelled, while the procedural articles on information, penalties and their
enforcement are left to their headings.

Checked figures and rules:
* Art. 1 and 2: the Regulation applies to the carriage of goods by rail, road or inland waterway
  within the Community, from or to a point in a Member State.
* Art. 3: successive carriers are each subject to it.
* Art. 4: all discrimination by carriers, charging different rates and imposing different
  conditions for the same goods over the same transport links, is prohibited.
* Art. 6: a transport document is required for each consignment, with the details of the parties
  and of the goods.
* Art. 10: publication of the transport rates.
* Art. 11 and 13: information to the Commission by governments, undertakings and agents.
* Art. 12: penalties on carriers charging different rates.
* Art. 14: Member States check compliance.
* Arts. 17 and 18: decisions and penalties of the Commission.
* Art. 19: the decisions are not of a criminal law nature.
* Art. 20: the undertaking is notified of the proposed measure before any decision.
* Art. 21: the unit of account.
* Art. 22: undertakings are responsible for the acts of their servants.
* Art. 23: penalties are enforced as under the Treaty, paid to the Community.
* Art. 24: applications of Member States.
* Art. 25: the Court of Justice has unlimited jurisdiction over the penalties.
* Art. 26: the Commission takes the implementation measures.

Assumptions: the rates are numbers in any consistent unit.
-/

namespace EuLaw.Transport.TransportDiscrimination1960

/-! ## Modes of transport and scope (Arts. 1 to 3) -/

/-- The modes of transport covered. -/
inductive Mode where
  /-- Rail. -/
  | rail
  /-- Road. -/
  | road
  /-- Inland waterway. -/
  | inlandWaterway
  deriving DecidableEq, Repr

/-- The three modes. -/
def modes : List Mode := [.rail, .road, .inlandWaterway]

/-- Three modes are covered. -/
theorem mode_count : modes.length = 3 := rfl

/-- A carriage is covered if it is by one of the modes and within the Community. -/
def covered (m : Mode) (withinCommunity : Bool) : Bool :=
  withinCommunity && decide (m ∈ modes)

/-- A road carriage within the Community is covered. -/
theorem road_covered : covered .road true = true := rfl

/-- A carriage outside it is not. -/
theorem outside_not : covered .road false = false := rfl

/-- Art. 2: a carriage from or to a point in a Member State is covered. -/
def fromOrToMemberState (fromMS toMS : Bool) : Bool :=
  fromMS || toMS

/-- Art. 3: successive carriers are each subject to the Regulation. -/
def eachCarrier (carriers : List String) : Nat :=
  carriers.length

/-- Art. 3: two carriers means two responsible parties. -/
theorem two_carriers : eachCarrier ["A", "B"] = 2 := rfl

/-! ## Discrimination (Art. 4) -/

/-- Art. 4: a rate schedule is non-discriminatory for the same goods over the same link when the
    rates are equal. -/
def nonDiscriminatory (rateA rateB : Nat) : Bool :=
  decide (rateA = rateB)

/-- Art. 4: equal rates are no discrimination. -/
theorem equal_ok : nonDiscriminatory 100 100 = true := by decide

/-- Art. 4: different rates are discrimination. -/
theorem different_bad : nonDiscriminatory 100 110 = false := by decide

/-- Art. 4: the rate difference is the measure of the discrimination. -/
def rateDifference (rateA rateB : Nat) : Nat :=
  if rateA ≤ rateB then rateB - rateA else rateA - rateB

/-- The difference between 100 and 110 is 10. -/
theorem difference_example : rateDifference 100 110 = 10 := rfl

/-- The difference is symmetric. -/
theorem difference_symmetric (a b : Nat) : rateDifference a b = rateDifference b a := by
  unfold rateDifference
  split <;> split <;> omega

/-- The difference is zero exactly when the rates are equal. -/
theorem difference_zero_iff (a b : Nat) : rateDifference a b = 0 ↔ a = b := by
  unfold rateDifference
  split <;> omega

/-! ## Transport document (Art. 6) -/

/-- Art. 6: the details of the transport document read. -/
def documentFields : List String :=
  ["name and address of the consignor", "name and address of the consignee",
   "nature of the goods", "quantity", "route"]

/-- Art. 6: five details are read. -/
theorem field_count : documentFields.length = 5 := rfl

/-- Art. 6: a document is complete only if all its required details are present. -/
def documentComplete (required present : Nat) : Bool :=
  decide (required ≤ present)

/-- Art. 6: five required and five present is complete. -/
theorem complete_example : documentComplete 5 5 = true := by decide

/-- Art. 6: four present is not. -/
theorem incomplete_example : documentComplete 5 4 = false := by decide

/-! ## Nature of the decisions (Arts. 19 and 20) -/

/-- Art. 19: the decisions of the Commission are not of a criminal law nature. -/
def isCriminal (_decision : String) : Bool := false

/-- Art. 19: no decision is criminal. -/
theorem not_criminal (d : String) : isCriminal d = false := rfl

/-- Art. 20: a decision may be taken only after notification to the undertaking. -/
def decisionPossible (notified : Bool) : Bool :=
  notified

/-- Art. 20: with notification, the decision is possible. -/
theorem possible_after_notification : decisionPossible true = true := rfl

/-- Art. 20: without it, not. -/
theorem not_possible_without : decisionPossible false = false := rfl

/-! ## Responsibility (Art. 22) -/

/-- Art. 22: an undertaking is responsible for the acts of its servants. -/
def responsibleFor (_servantAct : String) : Bool := true

/-- Art. 22: whatever the act, the undertaking is responsible. -/
theorem responsible (a : String) : responsibleFor a = true := rfl

/-- Art. 22: the same rule holds for public and private undertakings. -/
def appliesToAll (_undertaking : String) : Bool := true

/-! ## Jurisdiction (Art. 25) -/

/-- Art. 25: the Court has unlimited jurisdiction over the penalties. -/
def unlimitedJurisdiction (_penalty : Nat) : Bool := true

/-- Art. 25: the Commission may revise its own penalty. -/
def mayRevise (_penalty : Nat) : Bool := true

/-! ## Implementation (Art. 26) -/

/-- Art. 26: the Commission takes the measures necessary for the implementation. -/
def implementationMeasures (_measure : String) : Bool := true

/-- Art. 26: the measures are taken by the Commission. -/
theorem commission_implements : implementationMeasures "x" = true := rfl

end EuLaw.Transport.TransportDiscrimination1960
