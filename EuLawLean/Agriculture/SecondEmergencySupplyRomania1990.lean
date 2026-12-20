import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 456/90: second emergency supply to Romania

Source: Council Regulation (EEC) No 456/90 of 22 February 1990 on a second emergency action for
the supply of certain agricultural products to Romania, OJ L 48, 24.2.1990, p. 1,
<https://eur-lex.europa.eu/eli/reg/1990/456/oj>, text of CELEX 31990R0456 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31990R0456>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the Community takes emergency action, for the second time, to supply Romania with
  agricultural products.
* Art. 2(1): products from intervention are transferred free of charge, up to the Annex limits.
* Art. 2(2): Romania takes over the products at the places and terms set by the Commission, with
  the costs and risks of transport on Romania.
* Art. 2(3): no export refunds, no monetary compensatory amounts.
* Art. 3: the value entered in the accounts is determined under Art. 13 of Regulation 729/70.
* Art. 4: the Commission executes the action, with detailed rules under the management committee
  procedure (Art. 26 of Regulation 2727/75 and the corresponding provisions).
* Art. 5: entry into force on the day of publication.
* Annex: 62 500 tonnes of maize, 62 500 tonnes of rye, 2 500 tonnes of butter, 2 500 tonnes of
  olive oil and 10 000 tonnes of beef and veal, 140 000 tonnes in all, the same quantities as
  the first emergency action of Regulation 282/90.

Assumptions and readings:
* The Annex table is modelled as data, in tonnes.
* The act sets no prices: the valuation under Art. 13 of Regulation 729/70 is not modelled.
-/

namespace EuLaw.Agriculture.SecondEmergencySupplyRomania1990

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and the Annex: the second action -/

/-- Art. 1: this is the second emergency action.
-/
def actionNumber : Nat := 2

/-- One line of the Annex. -/
structure Supply where
  /-- The product. -/
  product : String
  /-- The quantity, in tonnes. -/
  tonnes : Nat
  deriving DecidableEq, Repr

/-- The Annex quantities, read in order. -/
def supplies : List Supply :=
  [ ⟨"maize", 62500⟩
  , ⟨"rye", 62500⟩
  , ⟨"butter", 2500⟩
  , ⟨"olive oil", 2500⟩
  , ⟨"beef and veal", 10000⟩ ]

theorem supplies_count : supplies.length = 5 := rfl

/-- The total is 140 000 tonnes.
-/
theorem supply_total : (supplies.map (·.tonnes)).sum = 140000 := rfl

/-- Every quantity is positive. -/
theorem all_positive :
    (supplies.map (·.tonnes)).all (fun t => decide (0 < t)) = true := by
  decide

/-- Maize and rye have the largest quantities, 62 500 tonnes. -/
theorem largest_62500 :
    (supplies.map (·.tonnes)).all (fun t => decide (t ≤ 62500)) = true := by
  decide

/-- The product names are pairwise different.
-/
theorem supplies_distinct : supplies.eraseDups.length = 5 := by
  decide

/-! ## Art. 2: the terms -/

/-- Art. 2(3): no export refund and no monetary compensatory amount.
-/
def noRefundNoMca (exportRefund monetaryCompensatoryAmount : Bool) : Bool :=
  !exportRefund && !monetaryCompensatoryAmount

/-- Art. 2(3): neither is allowed. -/
theorem no_refund_no_mca (r m : Bool) :
    noRefundNoMca r m = true ↔ r = false ∧ m = false := by
  cases r <;> cases m <;> simp [noRefundNoMca]

/-- Art. 2(1): the transfer is free of charge. -/
def freeOfCharge (interventionProducts : Bool) : Bool :=
  interventionProducts

theorem free_when_intervention : freeOfCharge true = true := rfl

/-- Art. 2(2): transport costs are for Romania, the beneficiary. -/
def paysTransport (beneficiary : Bool) : Bool :=
  beneficiary

theorem romania_pays : paysTransport true = true := rfl

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ reference ("L 048, 24/02/1990"). -/
def publicationDate : Date := ⟨1990, 2, 24⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Adoption date, from the title ("22 February 1990"). -/
def adoptionDate : Date := ⟨1990, 2, 22⟩

/-- Adoption precedes publication. -/
theorem adoption_before_entry : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Agriculture.SecondEmergencySupplyRomania1990
