import EuLawLean.Time.Calendar

/-!
# Abolition of discrimination in transport rates: Regulation No 11 of 1960

Source: Regulation No 11 concerning the abolition of discrimination in transport rates and
conditions (EEC Council, 27 June 1960), OJ No 52, 16.8.1960, p. 1121, ELI
<http://data.europa.eu/eli/reg/1960/11/oj>, consolidated text 01960R0011-20080710, retrieved from
CELLAR.

Checked figures and rules:
* Art. 1 and 2: the Regulation applies to the carriage of goods by rail, road or inland waterway
  within the Community, from or to a point in a Member State.
* Art. 3: successive carriers are each subject to it.
* Art. 4: all discrimination by carriers, charging different rates and imposing different
  conditions for the same goods over the same transport links, is prohibited.
* Art. 6: a transport document is required for each consignment, with the details of the parties
  and of the goods.
* Art. 5: deleted by Regulation (EC) No 569/2008.
* Arts. 7 to 9: start of the document duty, exemptions by weight and distance, own account.
* Art. 10: publication of the transport rates.
* Art. 11 and 13: information to the Commission by governments, undertakings and agents.
* Art. 12: the carrier justifies different rates by competition or operating conditions.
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

open EuLaw.Time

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

/-! ## Exemptions and dates (Arts. 5 and 7 to 10) -/

/-- Art. 5 (notification of tariffs before 1 July 1961) was deleted by Regulation (EC) No
    569/2008; the duty existed until that Regulation entered into force. -/
def tariffNotificationDue (art5Deleted : Bool) (inOrOutOfMemberState differentRates : Bool) :
    Bool :=
  !art5Deleted && inOrOutOfMemberState && differentRates

/-- Art. 5: no notification is due any more. -/
theorem no_notification_today (a b : Bool) : tariffNotificationDue true a b = false := rfl

/-- Art. 7(1): the transport document duty of Art. 6 starts on 1 July 1961. -/
def documentDutyStart : Date := ⟨1961, 7, 1⟩

/-- Art. 7(2): the Commission may postpone it for some classes of transport, until 1 January
    1964 at the latest. -/
def postponementAllowed (until_ : Date) : Bool := decide (until_ ≤ ⟨1964, 1, 1⟩)

/-- Art. 7(2): at most thirty months. -/
theorem postponement_max : documentDutyStart.addMonths 30 = ⟨1964, 1, 1⟩ := by decide

/-- Art. 8: a consignment, for the exemptions from Art. 6. Weights in kg, distances in km. -/
structure Consignment where
  weightKg : Nat
  singleConsignorAndConsignee : Bool
  withinOneMemberState : Bool
  distanceKm : Nat
  deriving DecidableEq, Repr

/-- Art. 8: (a) up to five tonnes between one consignor and one consignee, (b) up to 100 km
    within a Member State, (c) up to 30 km between Member States. -/
def Consignment.exempt (c : Consignment) : Bool :=
  (decide (c.weightKg ≤ 5000) && c.singleConsignorAndConsignee) ||
    decide (c.distanceKm ≤ if c.withinOneMemberState then 100 else 30)

/-- Art. 8(a): five tonnes are exempt, one kilogram more is not. -/
theorem weight_boundary :
    (Consignment.mk 5000 true false 500).exempt = true ∧
      (Consignment.mk 5001 true false 500).exempt = false := by decide

/-- Art. 8(b) and (c): 100 km within a Member State, 30 km between Member States. -/
theorem distance_boundary :
    (Consignment.mk 9000 true true 100).exempt = true ∧
      (Consignment.mk 9000 true true 101).exempt = false ∧
      (Consignment.mk 9000 true false 30).exempt = true ∧
      (Consignment.mk 9000 true false 31).exempt = false := by decide

/-- Art. 9: the four cumulative conditions of carriage on own account; the vehicle condition is
    the one of Regulation (EEC) No 3626/84, which adds hired vehicles meeting Directive
    84/647/EEC. -/
structure OwnAccount where
  vehicleOwnedOrDeferredTerms : Bool
  vehicleHiredUnderDirective : Bool
  ancillary : Bool
  goodsOfUndertaking : Bool
  ownPurpose : Bool
  deriving DecidableEq, Repr

/-- Art. 9: carriage on own account is outside Art. 6. -/
def OwnAccount.exempt (o : OwnAccount) : Bool :=
  (o.vehicleOwnedOrDeferredTerms || o.vehicleHiredUnderDirective) && o.ancillary &&
    o.goodsOfUndertaking && o.ownPurpose

/-- Art. 9: a transport business is not ancillary, so it never benefits. -/
theorem not_ancillary (v h g p : Bool) : (OwnAccount.mk v h false g p).exempt = false := by
  cases v <;> cases h <;> rfl

/-- Art. 10: decisions on the publication of rates are taken under Article 79 of the Treaty if
    there are no rules under Articles 74 and 75 by 1 July 1963. -/
def publicationFallback (rulesMadeOn : Option Date) : Bool :=
  match rulesMadeOn with
  | some d => decide ((⟨1963, 7, 1⟩ : Date) < d)
  | none => true

/-! ## Information and inspections (Arts. 11 to 16) -/

/-- Art. 11(2): the time limit set by the Commission is at least one month. -/
def timeLimitValid (requested limit : Date) : Bool := decide (requested.addMonths 1 ≤ limit)

/-- Art. 11(2): one month to the day is valid, a day less is not. -/
theorem time_limit_boundary :
    timeLimitValid ⟨1962, 3, 10⟩ ⟨1962, 4, 10⟩ = true ∧
      timeLimitValid ⟨1962, 3, 10⟩ ⟨1962, 4, 9⟩ = false := by decide

/-- Art. 11(4): information may be refused only for the essential security interests of a Member
    State. -/
def mayRefuseInformation (securityInterests : Bool) : Bool := securityInterests

/-- Art. 12(2): the justifications of a difference of rates. -/
inductive Justification where
  | competitionOnly
  | operatingConditions
  | other
  deriving DecidableEq, Repr

/-- Art. 12: with different rates for the same goods and links according to origin or
    destination, there is a breach unless the carrier shows one of the two justifications. -/
def breach (rateA rateB : Nat) (j : Justification) : Bool :=
  !nonDiscriminatory rateA rateB && j == .other

/-- Art. 12(2): a difference due only to competition is no breach. -/
theorem competition_justifies (a b : Nat) : breach a b .competitionOnly = false := by
  simp only [breach]
  cases nonDiscriminatory a b <;> rfl

/-- Art. 12(1): an unexplained difference is a breach. -/
theorem unexplained_breach : breach 100 110 .other = true := by decide

/-- Art. 13(1) and (2): agents always supply information, direct providers of ancillary services
    only when a single overall charge covers them and the carrier. -/
def mustSupplyInformation (agent ancillaryProvider singleCharge : Bool) : Bool :=
  agent || (ancillaryProvider && singleCharge)

/-- Art. 13(2): a separately charged ancillary service is outside the duty. -/
theorem separate_charge : mustSupplyInformation false true false = false := rfl

/-- Art. 14(1) and (2): national measures are due before 1 July 1961. -/
def nationalMeasuresBefore : Date := ⟨1961, 7, 1⟩

/-- Art. 14(2): the powers (a) to (d) of the Commission's representatives. -/
inductive InspectionPower where
  | checkBooks | takeCopies | accessPremises | requireExplanations
  deriving DecidableEq, Repr

/-- Art. 14(2): the powers are exercised on production of a pass and of a written authority
    naming the undertaking and the purpose, after notification of the Member State. -/
def mayExercise (_p : InspectionPower) (pass writtenAuthority memberStateNotified : Bool) : Bool :=
  pass && writtenAuthority && memberStateNotified

/-- Art. 14(2): without the written authority, no power is available. -/
theorem authority_needed (p : InspectionPower) (a n : Bool) : mayExercise p a false n = false := by
  cases a <;> rfl

/-- Arts. 14(3) and 15: the information is confidential and serves only this Regulation, unless
    the Council unanimously decides otherwise. -/
def useOfInformation (forThisRegulation councilUnanimous : Bool) : Bool :=
  forThisRegulation || councilUnanimous

/-- Art. 16: the conduct for which Member States lay down penalties. -/
inductive NationalOffence where
  | carrierBreach
  | informationNotSubmittedInTime
  | knowinglyFalseInformation
  deriving DecidableEq, Repr

/-! ## Penalties of the Commission (Arts. 17, 18, 21, 23 and 24) -/

/-- Arts. 17 and 18: the ground of a penalty imposed by the Commission. Amounts in units of
    account (Art. 21: those of the Community budget). -/
inductive CommissionPenalty where
  /-- Art. 17: information missing or knowingly false. -/
  | information
  /-- Art. 18(1): discrimination, by reference to the carriage charge. -/
  | discrimination (carriageCharge : Nat)
  /-- Art. 18(2): discrimination that continues despite a decision. -/
  | continuedDiscrimination
  deriving DecidableEq, Repr

/-- Arts. 17(1), 18(1) and 18(2): 500 units, twenty times the charge, 10 000 units. -/
def CommissionPenalty.maximum : CommissionPenalty → Nat
  | .information => 500
  | .discrimination c => 20 * c
  | .continuedDiscrimination => 10000

/-- Art. 18: for one case, the cap by the charge exceeds the 10 000 units of a continued
    discrimination exactly when the charge is above 500 units. -/
theorem caps_compared (c : Nat) :
    CommissionPenalty.continuedDiscrimination.maximum < (CommissionPenalty.discrimination c).maximum
      ↔ 500 < c := by
  simp only [CommissionPenalty.maximum]
  omega

/-- Art. 17(2): an information penalty needs a request in the form of a decision that expressly
    refers to the penalties. -/
def informationPenaltyPossible (requestByDecision refersToPenalties : Bool) : Bool :=
  requestByDecision && refersToPenalties

/-- Art. 17(2): a simple letter opens no penalty. -/
theorem simple_request_no_penalty (r : Bool) : informationPenaltyPossible false r = false := rfl

/-- Art. 18(3): each Member State consulted replies within two months. -/
def consultationReplyDue (consulted : Date) : Date := consulted.addMonths 2

/-- Art. 23: sums collected are revenue of the Community budget. -/
def penaltyRevenue (collected : List Nat) : Nat := collected.foldr (· + ·) 0

/-- Art. 24: an application of a Member State for an investigation states its reasons. -/
def applicationAdmissible (byMemberState reasoned : Bool) : Bool := byMemberState && reasoned

end EuLaw.Transport.TransportDiscrimination1960
