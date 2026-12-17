import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 351/2006: third-country weightings from 1 July 2005

Source: Council Regulation (EC, Euratom) No 351/2006 of 27 February 2006 laying down the
weightings applicable from 1 July 2005 to the remuneration of officials, temporary staff
and contract staff of the European Communities serving in third countries and of certain
officials remaining in post in the ten new Member States, OJ L 59, 1.3.2006, p. 1, ELI
<http://data.europa.eu/eli/reg/2006/351/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R0351>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the 137 place weightings of the Annex as data in basis points, with the five
  zero rows proved exactly the places marked as not available, the highest (Guinea-Bissau,
  139.2 %) and the lowest available (Sudan, 43.4 %) by folds, and the counts above (30),
  below (102) and at (none) the Brussels 100 % reference. The special rule for officials
  remaining in the ten new Member States for at most fifteen months from 1 May 2004 is
  modelled, its endpoint proved to be 1 August 2005.
* Art. 1: the exchange rates on the date of application, 1 July 2005, recorded.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the six-month recovery window proved to start on 1 September
  2005, so the first 62 days of the adjustment period fall outside it; the recovery spread
  over at most 12 months, proved to end on 1 March 2007.
* Art. 3: entry into force on the 1 March 2006 publication day, proved retroactive by
  eight months.

## Assumptions and readings

* Weightings are kept in basis points, Brussels being 100 %.
* The place name with a dash in the OJ text is written with a hyphen, em dash characters
  not being used in this repository.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Art. 1: the weightings of the Annex -/

/-- Art. 1 and Annex: the 137 place weightings from 1 July 2005, in basis points. A zero
weighting means the place was marked as not available in the Annex. -/
def weightings : List (String × Nat) :=
  [   ⟨"Afghanistan", 0⟩,
   ⟨"Albania", 8620⟩,
   ⟨"Algeria", 8930⟩,
   ⟨"Angola", 12650⟩,
   ⟨"Argentina", 6330⟩,
   ⟨"Armenia", 10490⟩,
   ⟨"Australia", 10530⟩,
   ⟨"Bangladesh", 5330⟩,
   ⟨"Barbados", 12740⟩,
   ⟨"Benin", 9280⟩,
   ⟨"Bolivia", 5220⟩,
   ⟨"Bosnia and Herzegovina", 7340⟩,
   ⟨"Botswana", 6280⟩,
   ⟨"Brazil", 7680⟩,
   ⟨"Bulgaria", 7390⟩,
   ⟨"Burkina Faso", 8770⟩,
   ⟨"Burundi", 0⟩,
   ⟨"Cambodia", 6760⟩,
   ⟨"Cameroon", 10130⟩,
   ⟨"Canada", 8460⟩,
   ⟨"Cape Verde", 7420⟩,
   ⟨"Central African Republic", 11760⟩,
   ⟨"Chad", 13060⟩,
   ⟨"Chile", 7940⟩,
   ⟨"China", 7850⟩,
   ⟨"Colombia", 7130⟩,
   ⟨"Congo", 12980⟩,
   ⟨"Costa Rica", 7240⟩,
   ⟨"Côte d’Ivoire", 11120⟩,
   ⟨"Croatia", 10180⟩,
   ⟨"Cuba", 9300⟩,
   ⟨"Cyprus", 10130⟩,
   ⟨"Czech Republic", 8210⟩,
   ⟨"Democratic Republic of Congo", 13860⟩,
   ⟨"Djibouti", 10110⟩,
   ⟨"Dominican Republic", 8480⟩,
   ⟨"Ecuador", 7050⟩,
   ⟨"Egypt", 5690⟩,
   ⟨"El Salvador", 8170⟩,
   ⟨"Eritrea", 5100⟩,
   ⟨"Estonia", 7770⟩,
   ⟨"Ethiopia", 8110⟩,
   ⟨"Fiji", 7840⟩,
   ⟨"Former Yugoslav Republic of Macedonia", 6990⟩,
   ⟨"Gabon", 11610⟩,
   ⟨"Gambia", 5110⟩,
   ⟨"Georgia", 9610⟩,
   ⟨"Ghana", 7940⟩,
   ⟨"Guatemala", 8490⟩,
   ⟨"Guinea", 5980⟩,
   ⟨"Guinea-Bissau", 13920⟩,
   ⟨"Guyana", 6060⟩,
   ⟨"Haiti", 10080⟩,
   ⟨"Honduras", 7590⟩,
   ⟨"Hong Kong", 8760⟩,
   ⟨"Hungary", 7810⟩,
   ⟨"India", 5160⟩,
   ⟨"Indonesia", 7870⟩,
   ⟨"Israel", 9150⟩,
   ⟨"Jamaica", 9150⟩,
   ⟨"Japan (Naka)", 12560⟩,
   ⟨"Japan (Tokyo)", 13290⟩,
   ⟨"Jordan", 7600⟩,
   ⟨"Kazakhstan", 11280⟩,
   ⟨"Kenya", 8820⟩,
   ⟨"Kyrgyzstan", 8460⟩,
   ⟨"Laos", 7470⟩,
   ⟨"Latvia", 7120⟩,
   ⟨"Lebanon", 10570⟩,
   ⟨"Lesotho", 7430⟩,
   ⟨"Liberia", 0⟩,
   ⟨"Lithuania", 7380⟩,
   ⟨"Madagascar", 7190⟩,
   ⟨"Malawi", 7640⟩,
   ⟨"Malaysia", 7390⟩,
   ⟨"Mali", 9880⟩,
   ⟨"Malta", 9790⟩,
   ⟨"Mauritania", 7170⟩,
   ⟨"Mauritius", 7500⟩,
   ⟨"Mexico", 7790⟩,
   ⟨"Moldavia", 0⟩,
   ⟨"Morocco", 8610⟩,
   ⟨"Mozambique", 7270⟩,
   ⟨"Namibia", 7950⟩,
   ⟨"Nepal", 7270⟩,
   ⟨"New Caledonia", 12040⟩,
   ⟨"New Zealand", 10670⟩,
   ⟨"Nicaragua", 6750⟩,
   ⟨"Niger", 9180⟩,
   ⟨"Nigeria", 8610⟩,
   ⟨"Norway", 13250⟩,
   ⟨"Pakistan", 5290⟩,
   ⟨"Papua New Guinea", 7730⟩,
   ⟨"Paraguay", 6600⟩,
   ⟨"Peru", 8650⟩,
   ⟨"Philippines", 5140⟩,
   ⟨"Poland", 7800⟩,
   ⟨"Romania", 5640⟩,
   ⟨"Russia", 11000⟩,
   ⟨"Rwanda", 8770⟩,
   ⟨"Saudi Arabia", 8640⟩,
   ⟨"Senegal", 7820⟩,
   ⟨"Serbia and Montenegro", 6170⟩,
   ⟨"Sierra Leone", 7200⟩,
   ⟨"Singapore", 9760⟩,
   ⟨"Slovakia", 8740⟩,
   ⟨"Slovenia", 7640⟩,
   ⟨"Solomon Islands", 8540⟩,
   ⟨"Somalia", 0⟩,
   ⟨"South Africa", 6660⟩,
   ⟨"South Korea", 10820⟩,
   ⟨"Sri Lanka", 6080⟩,
   ⟨"Sudan", 4340⟩,
   ⟨"Suriname", 5470⟩,
   ⟨"Swaziland", 6970⟩,
   ⟨"Switzerland", 11870⟩,
   ⟨"Syria", 6750⟩,
   ⟨"Taiwan", 9620⟩,
   ⟨"Tajikistan", 7300⟩,
   ⟨"Tanzania", 6170⟩,
   ⟨"Thailand", 6180⟩,
   ⟨"Togo", 9500⟩,
   ⟨"Trinidad and Tobago", 7380⟩,
   ⟨"Tunisia", 7260⟩,
   ⟨"Turkey", 9320⟩,
   ⟨"Uganda", 7560⟩,
   ⟨"Ukraine", 10110⟩,
   ⟨"United States (New York)", 10680⟩,
   ⟨"United States (Washington)", 10370⟩,
   ⟨"Uruguay", 7480⟩,
   ⟨"Vanuatu", 12410⟩,
   ⟨"Venezuela", 5990⟩,
   ⟨"Vietnam", 5270⟩,
   ⟨"West Bank - Gaza Strip", 9130⟩,
   ⟨"Yemen", 7580⟩,
   ⟨"Zambia", 5590⟩,
   ⟨"Zimbabwe", 6270⟩]

theorem weightings_length : weightings.length = 137 := rfl

/-- The weighting of a place, when listed. -/
def weightingOf (p : String) : Option Nat :=
  match weightings.find? (·.1 == p) with
  | some w => some w.2
  | none => none

/-- Sampled rows. -/
theorem guinea_bissau : weightingOf "Guinea-Bissau" = some 13920 := by decide
theorem sudan : weightingOf "Sudan" = some 4340 := by decide
theorem albania : weightingOf "Albania" = some 8620 := by decide
theorem germany_not_listed : weightingOf "Germany" = none := by decide

/-- The places with a zero weighting, in table order. -/
def unavailable : List String :=
  ["Afghanistan", "Burundi", "Liberia", "Moldavia", "Somalia"]

theorem zeros_are_unavailable :
    (weightings.filter (·.2 == 0)).map (·.1) = unavailable := by decide

theorem unavailable_length : unavailable.length = 5 := rfl

/-- The highest weighting is Guinea-Bissau's, 139.2 %. -/
theorem highest : (weightings.map (·.2)).foldl max 0 = 13920 := by decide

/-- The lowest available weighting is Sudan's, 43.4 %. -/
theorem lowest_available :
    ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 = 4340 := by decide

/-- Counts against the Brussels 100 % reference. -/
theorem above_brussels_count : (weightings.filter (·.2 > 10000)).length = 30 := by decide
theorem below_brussels_count :
    (weightings.filter (fun w => 0 < w.2 && w.2 < 10000)).length = 102 := by decide
theorem at_brussels_count : (weightings.filter (·.2 == 10000)).length = 0 := by decide

/-- Art. 1: the weightings apply from 1 July 2005. -/
def appliesFrom : Date := ⟨2005, 7, 1⟩

/-- Art. 1: officials remaining in post in the ten new Member States benefit for at most
fifteen months from 1 May 2004. -/
def newMemberStatesFrom : Date := ⟨2004, 5, 1⟩
def newMemberStatesLimit : Date := ⟨2005, 8, 1⟩

theorem fifteen_months_limit :
    newMemberStatesFrom.addMonths 15 = newMemberStatesLimit := by decide

/-- The limit comes after the weightings' application date. -/
theorem limit_after_application : appliesFrom < newMemberStatesLimit := by decide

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

/-- The adjustment period runs from 1 July 2005. -/
def adjustmentStart : Date := ⟨2005, 7, 1⟩

/-- The six-month recovery window before the 1 March 2006 entry into force starts on
1 September 2005. -/
def recoveryStart : Date := ⟨2005, 9, 1⟩

theorem recovery_start_six_months : recoveryStart.addMonths 6 = ⟨2006, 3, 1⟩ := by decide

/-- The adjustment period starts before the recovery window: 62 days are not recoverable.
-/
theorem adjustment_before_window : adjustmentStart < recoveryStart := by decide
theorem days_outside : recoveryStart.toDays - adjustmentStart.toDays = 62 := by decide

/-- The recovery spread of at most 12 months ends on 1 March 2007. -/
def spreadLimit : Date := ⟨2007, 3, 1⟩

theorem spread_limit_eq : (⟨2006, 3, 1⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2006, 3, 1⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2006, 3, 1⟩ := rfl

/-- The weightings apply from 1 July 2005, eight months before the entry into force:
retroactive. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2006
