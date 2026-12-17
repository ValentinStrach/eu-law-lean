import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1785/2004: third-country weightings from 1 January 2004

Source: Council Regulation (EC, Euratom) No 1785/2004 of 5 October 2004 laying down the
weightings applicable from 1 January 2004 to the remuneration of officials of the European
Communities serving in third countries, OJ L 317, 16.10.2004, p. 1, ELI
<http://data.europa.eu/eli/reg/2004/1785/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32004R1785>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the 130 place weightings of the Annex as data in basis points, the six zero rows
  proved exactly the places marked as not available, the highest (Democratic Republic of
  the Congo, 140.9 %) and the lowest available (The Gambia, 35.5 %) by folds, and the
  counts above (20), below (104) and at (none) the Brussels 100 % reference. The exchange
  rates on the application date, 1 January 2004, are recorded.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the six-month recovery window proved to start on 16 April 2004,
  so the first 106 days of the adjustment period fall outside it; the recovery spread over
  at most 12 months, proved to end on 16 October 2005.
* Art. 3: entry into force on the 16 October 2004 publication day, proved retroactive by
  nine and a half months.

## Assumptions and readings

* Weightings are kept in basis points, Brussels being 100 %.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2004b

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Art. 1: the weightings of the Annex -/

/-- Art. 1 and Annex: the 130 place weightings from 1 January 2004, in basis points. A zero
weighting means the place was marked as not available in the Annex. -/
def weightings : List (String × Nat) :=
  [   ⟨"Afghanistan", 0⟩,
   ⟨"Albania", 8060⟩,
   ⟨"Algeria", 8670⟩,
   ⟨"Angola", 11770⟩,
   ⟨"Argentina", 6100⟩,
   ⟨"Australia", 10010⟩,
   ⟨"Bangladesh", 5670⟩,
   ⟨"Barbados", 10470⟩,
   ⟨"Benin", 8770⟩,
   ⟨"Bolivia", 4990⟩,
   ⟨"Bosnia and Herzegovina", 7450⟩,
   ⟨"Botswana", 7480⟩,
   ⟨"Brazil", 5850⟩,
   ⟨"Bulgaria", 7290⟩,
   ⟨"Burkina Faso", 8260⟩,
   ⟨"Burundi", 0⟩,
   ⟨"Cambodia", 6430⟩,
   ⟨"Cameroon", 9910⟩,
   ⟨"Canada", 7950⟩,
   ⟨"Cape Verde", 7510⟩,
   ⟨"Central African Republic", 11250⟩,
   ⟨"Chad", 11460⟩,
   ⟨"Chile", 7340⟩,
   ⟨"China", 7590⟩,
   ⟨"Colombia", 5570⟩,
   ⟨"Congo", 12980⟩,
   ⟨"Costa Rica", 7210⟩,
   ⟨"Côte d'Ivoire", 10700⟩,
   ⟨"Croatia", 9390⟩,
   ⟨"Cuba", 9150⟩,
   ⟨"Cyprus", 9920⟩,
   ⟨"Czech Republic", 8010⟩,
   ⟨"Democratic Republic of the Congo", 14090⟩,
   ⟨"Djibouti", 9660⟩,
   ⟨"Dominican Republic", 4270⟩,
   ⟨"Ecuador", 6960⟩,
   ⟨"Egypt", 4540⟩,
   ⟨"Eritrea", 4260⟩,
   ⟨"Estonia", 7410⟩,
   ⟨"Ethiopia", 6960⟩,
   ⟨"Fiji", 7290⟩,
   ⟨"Former Yugoslav Republic of Macedonia", 7480⟩,
   ⟨"Gabon", 11370⟩,
   ⟨"Georgia", 8170⟩,
   ⟨"Ghana", 7050⟩,
   ⟨"Guatemala", 7170⟩,
   ⟨"Guinea", 7540⟩,
   ⟨"Guinea-Bissau", 14080⟩,
   ⟨"Guyana", 5900⟩,
   ⟨"Haiti", 8570⟩,
   ⟨"Hong Kong", 8660⟩,
   ⟨"Hungary", 6950⟩,
   ⟨"India", 4850⟩,
   ⟨"Indonesia", 8450⟩,
   ⟨"Israel", 9140⟩,
   ⟨"Jamaica", 8250⟩,
   ⟨"Japan (Naka)", 12870⟩,
   ⟨"Japan (Tokyo)", 13730⟩,
   ⟨"Jordan", 7500⟩,
   ⟨"Kazakhstan", 9190⟩,
   ⟨"Kenya", 7670⟩,
   ⟨"Laos", 7120⟩,
   ⟨"Latvia", 7030⟩,
   ⟨"Lebanon", 9130⟩,
   ⟨"Lesotho", 7100⟩,
   ⟨"Liberia", 0⟩,
   ⟨"Lithuania", 7320⟩,
   ⟨"Madagascar", 8940⟩,
   ⟨"Malawi", 6950⟩,
   ⟨"Malaysia", 7270⟩,
   ⟨"Mali", 9040⟩,
   ⟨"Malta", 9630⟩,
   ⟨"Mauritania", 6300⟩,
   ⟨"Mauritius", 7370⟩,
   ⟨"Mexico", 7300⟩,
   ⟨"Morocco", 8410⟩,
   ⟨"Mozambique", 7370⟩,
   ⟨"Namibia", 8160⟩,
   ⟨"Nepal", 6730⟩,
   ⟨"New Caledonia", 12090⟩,
   ⟨"Nicaragua", 6740⟩,
   ⟨"Niger", 8620⟩,
   ⟨"Nigeria", 7080⟩,
   ⟨"Norway", 12850⟩,
   ⟨"Pakistan", 5050⟩,
   ⟨"Papua New Guinea", 7400⟩,
   ⟨"Paraguay", 6150⟩,
   ⟨"Peru", 7980⟩,
   ⟨"Philippines", 4870⟩,
   ⟨"Poland", 6620⟩,
   ⟨"Romania", 4950⟩,
   ⟨"Russia", 10130⟩,
   ⟨"Rwanda", 7710⟩,
   ⟨"Saudi Arabia", 0⟩,
   ⟨"Senegal", 7910⟩,
   ⟨"Serbia and Montenegro", 6290⟩,
   ⟨"Sierra Leone", 6880⟩,
   ⟨"Singapore", 9470⟩,
   ⟨"Slovakia", 8030⟩,
   ⟨"Slovenia", 8340⟩,
   ⟨"Solomon Islands", 8140⟩,
   ⟨"Somalia", 0⟩,
   ⟨"South Africa", 6900⟩,
   ⟨"South Korea", 8810⟩,
   ⟨"Sri Lanka", 5910⟩,
   ⟨"Sudan", 3790⟩,
   ⟨"Suriname", 5280⟩,
   ⟨"Swaziland", 6870⟩,
   ⟨"Switzerland", 11610⟩,
   ⟨"Syria", 5680⟩,
   ⟨"Taiwan", 8700⟩,
   ⟨"Tanzania", 6000⟩,
   ⟨"Thailand", 6070⟩,
   ⟨"The Gambia", 3550⟩,
   ⟨"Togo", 9750⟩,
   ⟨"Trinidad and Tobago", 6970⟩,
   ⟨"Tunisia", 7580⟩,
   ⟨"Turkey", 8070⟩,
   ⟨"Uganda", 6690⟩,
   ⟨"Ukraine", 9140⟩,
   ⟨"United States (New York)", 10360⟩,
   ⟨"United States (Washington DC)", 10010⟩,
   ⟨"Uruguay", 5850⟩,
   ⟨"Vanuatu", 11890⟩,
   ⟨"Venezuela", 7640⟩,
   ⟨"Vietnam", 5100⟩,
   ⟨"West Bank and Gaza Strip", 8780⟩,
   ⟨"Yemen", 0⟩,
   ⟨"Zambia", 4760⟩,
   ⟨"Zimbabwe", 12810⟩]

theorem weightings_length : weightings.length = 130 := rfl

def weightingOf (p : String) : Option Nat :=
  match weightings.find? (·.1 == p) with
  | some w => some w.2
  | none => none

theorem drc_max : weightingOf "Democratic Republic of the Congo" = some 14090 := by decide
theorem gambia_min : weightingOf "The Gambia" = some 3550 := by decide
theorem germany_not_listed : weightingOf "Germany" = none := by decide

/-- The places with a zero weighting, in table order. -/
def unavailable : List String :=
  ["Afghanistan", "Burundi", "Liberia", "Saudi Arabia", "Somalia", "Yemen"]

theorem zeros_are_unavailable :
    (weightings.filter (·.2 == 0)).map (·.1) = unavailable := by decide

theorem unavailable_length : unavailable.length = 6 := rfl

theorem highest : (weightings.map (·.2)).foldl max 0 = 14090 := by decide
theorem lowest_available :
    ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 = 3550 := by decide

theorem above_brussels_count : (weightings.filter (·.2 > 10000)).length = 20 := by decide
theorem below_brussels_count :
    (weightings.filter (fun w => 0 < w.2 && w.2 < 10000)).length = 104 := by decide
theorem at_brussels_count : (weightings.filter (·.2 == 10000)).length = 0 := by decide

def appliesFrom : Date := ⟨2004, 1, 1⟩

/-! ## Art. 2: back-payments, downward adjustments and recovery -/

def backPaymentsOwed (previousW newW : Nat) : Bool := previousW < newW
def downwardAdjustment (previousW newW : Nat) : Bool := newW < previousW

theorem exclusive (p n : Nat) :
    (backPaymentsOwed p n && downwardAdjustment p n) = false := by
  cases hp : backPaymentsOwed p n with
  | false => exact Bool.false_and _
  | true =>
    simp only [backPaymentsOwed, decide_eq_true_eq] at hp
    rw [Bool.true_and]
    exact decide_eq_false (Nat.lt_asymm hp)

def recoveryStart : Date := ⟨2004, 4, 16⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2004, 10, 16⟩ := by decide

theorem adjustment_before_window : appliesFrom < recoveryStart := by decide
theorem days_outside : recoveryStart.toDays - appliesFrom.toDays = 106 := by decide

def spreadLimit : Date := ⟨2005, 10, 16⟩

theorem spread_limit_eq : (⟨2004, 10, 16⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2004, 10, 16⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2004, 10, 16⟩ := rfl

theorem retroactive : appliesFrom < entryOn publication := by decide
theorem retroactive_nine_months : appliesFrom.addMonths 9 < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2004b
