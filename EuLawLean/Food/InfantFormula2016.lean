import EuLawLean.Institutions.OfficialJournal

/-!
# Infant formula and follow-on formula

Commission Delegated Regulation (EU) 2016/127 of 25 September 2015 supplementing
Regulation (EU) No 609/2013 as regards the specific compositional and information requirements
for infant formula and follow-on formula and as regards requirements on information relating to
infant and young child feeding (OJ L 25, 2.2.2016, p. 1), consolidated
02016R0127-20260629.
ELI: https://eur-lex.europa.eu/eli/reg_del/2016/127/oj

Checked figures and rules:
* Art. 1: placing on the market only for complying products, and only infant formula may be
  represented as satisfying by itself the nutritional requirements of normal healthy infants.
* Art. 2: Annex I for infant formula, Annex II for follow-on formula, with Annex III amino acid
  values.
* Art. 4: residues of at most 0,01 mg/kg per active substance unless an Annex IV level is set,
  and 0,003 mg/kg for the Annex V substances. In micrograms per kg: 10 by default, a specific
  level overrides it, and the control level of 3 is stricter.
* Art. 8: no nutrition or health claims on infant formula.
* Art. 9(1): "lactose only" only when lactose is the only carbohydrate. Art. 9(2): "lactose
  free" only at most 2,5 mg/100 kJ (10 mg/100 kcal), proved at the boundary, and with the
  galactosaemia warning for non-soya protein sources. Art. 9(3): the DHA statement only for
  products placed on the market before 22 February 2025.
* Art. 10: advertising only in baby-care and scientific publications, no point-of-sale
  advertising, no samples to the public. Art. 11: information on infant and young child
  feeding. Art. 12: notification to each Member State of marketing with the label model.
* Art. 13: Directive 2006/141/EC is repealed with effect from 22 February 2020, but continues
  until 21 February 2022 for products from protein hydrolysates.
* Art. 14: entry into force on the twentieth day following the OJ publication of 2 February
  2016, that is 22 February 2016; application from 22 February 2020, four years later, and from
  22 February 2022 for hydrolysate products.

Assumptions:
* The lactose threshold is kept in tenths of a milligram per 100 kJ (2,5 mg is 25).

Not modelled: the compositional requirements of Annexes I, II and III (Arts. 2 and 3), the
names of Annex VI (Art. 5), the detailed labelling and nutrition declaration rules (Arts. 6 and
7), and the content of the information measures (Art. 11).
-/

namespace EuLaw.Food.InfantFormula2016

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Art. 1: placing on the market -/

/-- The two products of the Regulation. -/
inductive FormulaType where
  | infant
  | followOn
  deriving DecidableEq, Repr

/-- Art. 1(1): only a complying product is placed on the market. -/
def mayPlaceOnMarket (complies : Bool) : Bool :=
  complies

/-- Art. 1(1): a non-complying product is not marketed. -/
theorem non_compliant_not_placed : mayPlaceOnMarket false = false := rfl

/-- Art. 1(2): only infant formula may be represented as a sole source for normal healthy
    infants. -/
def mayRepresentAsSoleSource : FormulaType → Bool
  | .infant => true
  | .followOn => false

/-- Art. 1(2): follow-on formula may not. -/
theorem follow_on_not_sole_source : mayRepresentAsSoleSource .followOn = false := rfl

/-- Art. 1(2): infant formula may. -/
theorem infant_sole_source : mayRepresentAsSoleSource .infant = true := rfl

/-! ## Art. 2: the two annexes -/

/-- The Annex applying to each product (Art. 2). -/
inductive AnnexNumber where
  | one
  | two
  deriving DecidableEq, Repr

/-- Art. 2: Annex I for infant formula, Annex II for follow-on formula. -/
def annexOf : FormulaType → AnnexNumber
  | .infant => .one
  | .followOn => .two

/-- Art. 2: the two products are governed by different annexes. -/
theorem annexes_differ : annexOf .infant ≠ annexOf .followOn := by decide

/-! ## Art. 4: pesticide residues -/

/-- Art. 4(2): the default maximum in micrograms per kg (0,01 mg/kg). -/
def defaultMaxMicrograms : Nat := 10

/-- Art. 4(4): the control level of Annex V substances (0,003 mg/kg). -/
def controlLevelMicrograms : Nat := 3

/-- Art. 4: the control level is stricter than the default maximum. -/
theorem control_below_default : controlLevelMicrograms < defaultMaxMicrograms := by decide

/-- Art. 4(3): an Annex IV specific level overrides the default. -/
def maxResidue (specific : Option Nat) : Nat :=
  specific.getD defaultMaxMicrograms

/-- Art. 4(2): without a specific level the default applies. -/
theorem max_default : maxResidue none = 10 := rfl

/-- Art. 4(3): a specific level of 1 replaces it. -/
theorem max_specific : maxResidue (some 1) = 1 := rfl

/-! ## Art. 8: claims -/

/-- Art. 8: a claim is allowed only where the product is not infant formula. -/
def claimsCompliant (ft : FormulaType) (claimMade : Bool) : Bool :=
  !(ft == .infant && claimMade)

/-- Art. 8: a claim on infant formula breaks compliance. -/
theorem claim_on_infant : claimsCompliant .infant true = false := rfl

/-- Art. 8: the ban concerns infant formula only, so a claim on follow-on formula is not
    excluded by this Article. -/
theorem claim_on_follow_on : claimsCompliant .followOn true = true := rfl

/-! ## Art. 9: lactose and DHA statements -/

/-- Art. 9(1): "lactose only" only if no other carbohydrate is present. -/
def lactoseOnlyAllowed (otherCarbohydrate : Bool) : Bool :=
  !otherCarbohydrate

/-- Art. 9(1): with another carbohydrate the statement is not allowed. -/
theorem lactose_only_with_other : lactoseOnlyAllowed true = false := rfl

/-- Art. 9(1): with lactose alone it is. -/
theorem lactose_only_alone : lactoseOnlyAllowed false = true := rfl

/-- Art. 9(2): the "lactose free" threshold in tenths of mg per 100 kJ. -/
def lactoseFreeThreshold : Nat := 25

/-- Art. 9(2): "lactose free" allowed at most at the threshold. -/
def lactoseFreeAllowed (lactosePer100kJ : Nat) : Bool :=
  decide (lactosePer100kJ ≤ lactoseFreeThreshold)

/-- Art. 9(2): exactly 2,5 mg/100 kJ is allowed. -/
theorem allowed_at_threshold : lactoseFreeAllowed 25 = true := by decide

/-- Art. 9(2): 2,6 mg/100 kJ is not. -/
theorem not_allowed_above : lactoseFreeAllowed 26 = false := by decide

/-- Art. 9(2): the galactosaemia warning is required for protein sources other than soya
    isolates. -/
def galactosaemiaWarningRequired (soyaIsolate : Bool) : Bool :=
  !soyaIsolate

/-- Art. 9(2): required without a soya isolate. -/
theorem warning_without_soya : galactosaemiaWarningRequired false = true := rfl

/-- Art. 9(2): not required with one. -/
theorem no_warning_with_soya : galactosaemiaWarningRequired true = false := rfl

/-- Art. 9(3): the DHA statement ends on 22 February 2025. -/
def dhaStatementAllowed (d : Date) : Bool :=
  decide (d.toDays < (⟨2025, 2, 22⟩ : Date).toDays)

/-- Art. 9(3): allowed on 21 February 2025. -/
theorem dha_last_day : dhaStatementAllowed ⟨2025, 2, 21⟩ = true := by decide

/-- Art. 9(3): not from 22 February 2025. -/
theorem dha_ends : dhaStatementAllowed ⟨2025, 2, 22⟩ = false := by decide

/-! ## Arts. 10 and 12: promotion and notification -/

/-- The advertising media of Art. 10(1). -/
inductive Medium where
  | babyCarePublication
  | scientificPublication
  | generalPress
  | pointOfSale
  deriving DecidableEq, Repr

/-- Art. 10(1) and (4): advertising only in specialised publications, never at the point of
    sale. -/
def advertisingAllowed : Medium → Bool
  | .babyCarePublication => true
  | .scientificPublication => true
  | _ => false

/-- Art. 10(4): no point-of-sale advertising.
    -/
theorem no_point_of_sale : advertisingAllowed .pointOfSale = false := rfl

/-- Art. 10(1): the general press is not a specialised publication. -/
theorem no_general_press : advertisingAllowed .generalPress = false := rfl

/-- Art. 12: notification to each Member State of marketing, unless a national exemption
    applies. -/
def notificationRequired (marketed : Bool) (nationalExemption : Bool) : Bool :=
  marketed && !nationalExemption

/-- Art. 12: a national exemption removes the notification. -/
theorem no_notification_when_exempt : notificationRequired true true = false := rfl

/-- Art. 12: without exemption a marketed product is notified. -/
theorem notification_when_marketed : notificationRequired true false = true := rfl

/-! ## Arts. 13 and 14: dates -/

/-- Art. 14: publication on 2 February 2016 (OJ L 25). -/
def published : Date := ⟨2016, 2, 2⟩

/-- Art. 14: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 14: 22 February 2016. -/
theorem entry_eq : entryDate = ⟨2016, 2, 22⟩ := by decide

/-- Art. 14: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 14: the general application date, 22 February 2020.
    -/
def applicationDate : Date := ⟨2020, 2, 22⟩

/-- Art. 14: the application date for hydrolysate products, 22 February 2022.
    -/
def hydrolysateApplicationDate : Date := ⟨2022, 2, 22⟩

/-- Art. 14: application exactly four years after entry into force. -/
theorem application_four_years :
    (entryDate.addMonths 48).toDays = applicationDate.toDays := by decide

/-- Art. 14: the hydrolysate date is two years later. -/
theorem hydrolysate_two_years :
    (applicationDate.addMonths 24).toDays = hydrolysateApplicationDate.toDays := by decide

/-- Art. 13: the repeal of Directive 2006/141/EC takes effect on the application date. -/
theorem repeal_on_application : (⟨2020, 2, 22⟩ : Date).toDays = applicationDate.toDays := rfl

/-- Art. 13: the old Directive still applies to hydrolysate products on 21 February 2022, the
    last day before the new application date. -/
theorem old_last_day : (⟨2022, 2, 21⟩ : Date).toDays + 1 = hydrolysateApplicationDate.toDays := by
  decide

end EuLaw.Food.InfantFormula2016
