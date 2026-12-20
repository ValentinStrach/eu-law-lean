import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 457/90: emergency supply of cereals to Poland

Source: Council Regulation (EEC) No 457/90 of 22 February 1990 on emergency action for the supply
of certain agricultural products to Poland, OJ L 48, 24.2.1990, p. 3,
<https://eur-lex.europa.eu/eli/reg/1990/457/oj>, text of CELEX 31990R0457 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31990R0457>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: emergency action to supply Poland with certain cereals.
* Art. 2(1): transfer free of charge of a maximum of 300 000 tonnes of common wheat of
  bread-making quality available from intervention.
* Art. 2(2): delivery costs met by the Community, determined by tendering.
* Art. 2(3): no export refunds, no monetary compensatory amounts.
* Art. 3: accounting value under Art. 13 of Regulation 729/70.
* Art. 4: the Commission executes the action, detailed rules under the management committee
  procedure.
* Art. 5: entry into force on the day of publication (OJ of 24 February 1990).

Assumptions and readings:
* The quality condition is modelled as a Boolean, bread-making quality or not.
* Unlike Regulations 597/91 and 598/91, this act has no direct-agreement exception for
  urgency: the tendering is the only way to choose the supplier, which is stated as a theorem
  here.
-/

namespace EuLaw.Agriculture.EmergencySupplyPoland1990

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2(1): the quantity and the quality -/

/-- Art. 2(1): the maximum quantity, in tonnes. -/
def maximumQuantityTonnes : Nat := 300000

/-- Art. 2(1): the maximum is positive. -/
theorem maximum_positive : 0 < maximumQuantityTonnes := by decide

/-- Art. 2(1): a supply is within the maximum. -/
def maySupply (requested : Nat) : Bool :=
  decide (requested ≤ maximumQuantityTonnes)

theorem at_maximum_allowed : maySupply 300000 = true := by decide

theorem above_maximum_refused : maySupply 300001 = false := by decide

/-- Art. 2(1): only common wheat of bread-making quality.
-/
def breadMakingQuality (breadMaking : Bool) : Bool :=
  breadMaking

theorem bread_making_eligible : breadMakingQuality true = true := rfl

theorem other_quality_refused : breadMakingQuality false = false := rfl

/-! ## Art. 2(2) and (3): the terms -/

/-- Art. 2(2): the supplier is chosen by tendering.
-/
inductive SupplierChoice where
  | tendering
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(2): tendering is the only choice provided for.
-/
def supplierChoice : SupplierChoice := .tendering

/-- Art. 2(2): no direct agreement is provided, unlike the urgent-supply Regulations of 1991.
-/
theorem no_direct_agreement : supplierChoice ≠ .directAgreement := by decide

/-- Art. 2(2): delivery costs are met by the Community.
-/
def deliveryPaidByCommunity : Bool := true

theorem delivery_by_community : deliveryPaidByCommunity = true := rfl

/-- Art. 2(3): no export refund and no monetary compensatory amount.
-/
def noRefundNoMca (exportRefund monetaryCompensatoryAmount : Bool) : Bool :=
  !exportRefund && !monetaryCompensatoryAmount

theorem no_refund_no_mca (r m : Bool) :
    noRefundNoMca r m = true ↔ r = false ∧ m = false := by
  cases r <;> cases m <;> simp [noRefundNoMca]

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ reference ("L 048, 24/02/1990"). -/
def publicationDate : Date := ⟨1990, 2, 24⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Adoption date, from the title ("22 February 1990"). -/
def adoptionDate : Date := ⟨1990, 2, 22⟩

theorem adoption_before_entry : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Agriculture.EmergencySupplyPoland1990
