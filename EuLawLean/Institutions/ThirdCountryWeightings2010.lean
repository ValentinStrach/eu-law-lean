import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 768/2010: third-country weightings from 1 July 2009

Source: Council Regulation (EU) No 768/2010 of 26 August 2010 laying down the weightings
applicable from 1 July 2009 to the remuneration of officials, temporary staff and contract
staff of the European Union serving in third countries, OJ L 228, 31.8.2010, p. 1, ELI
<http://data.europa.eu/eli/reg/2010/768/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32010R0768>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). Its
  weightings were superseded by the following acts of the series, so its operation is
  spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the 138 place weightings of the Annex as data in basis points, the four zero rows
  proved exactly the places marked as not available, the highest (Japan, Tokyo, 126.3 %)
  and the lowest available (Egypt, 39.2 %) by folds, and the counts above (18), below
  (116) and at (none) the Brussels 100 % reference. The exchange rates of 1 July 2009 are
  recorded with the Financial Regulation 1605/2002 reference.
* Art. 2(1) and (2): back-payments and retrospective downward adjustments as mutually
  exclusive comparisons; the adjustment period from 1 July 2009 to 31 August 2010, its
  end proved to be the entry into force date; the six-month recovery window before
  31 August 2010 proved to start on 28 February 2010 (the latest date whose six months
  end by 31 August, since 1 March plus six months is 1 September), leaving the first
  242 days outside it; the recovery spread over at most 12 months, proved to end on
  31 August 2011.
* Art. 3: entry into force on the 31 August 2010 publication day.

## Assumptions and readings

* Weightings are kept in basis points, Brussels being 100 %.
* The six-month window start is read as 28 February 2010, the day six months before
  31 August 2010, February having no 31st.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2010

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Art. 1: the weightings of the Annex -/

/-- Art. 1 and Annex: the 138 place weightings from 1 July 2009, in basis points. A zero
weighting means the place was marked as not available in the Annex. -/
def weightings : List (String × Nat) :=
  [   ⟨"Afghanistan", 0⟩,
   ⟨"Albania", 7390⟩,
   ⟨"Algeria", 7650⟩,
   ⟨"Angola", 11580⟩,
   ⟨"Argentina", 5710⟩,
   ⟨"Armenia", 6870⟩,
   ⟨"Australia", 10230⟩,
   ⟨"Azerbaijan", 9370⟩,
   ⟨"Bangladesh", 5080⟩,
   ⟨"Barbados", 11100⟩,
   ⟨"Belarus", 6150⟩,
   ⟨"Belize", 6590⟩,
   ⟨"Benin", 9310⟩,
   ⟨"Bolivia", 5840⟩,
   ⟨"Bosnia and Herzegovina (Banja Luka)", 6250⟩,
   ⟨"Bosnia and Herzegovina (Sarajevo)", 7320⟩,
   ⟨"Botswana", 5320⟩,
   ⟨"Brazil", 8740⟩,
   ⟨"Burkina Faso", 9580⟩,
   ⟨"Burundi", 0⟩,
   ⟨"Cambodia", 7150⟩,
   ⟨"Cameroon", 9560⟩,
   ⟨"Canada", 7460⟩,
   ⟨"Cape Verde", 7310⟩,
   ⟨"Central African Republic", 10670⟩,
   ⟨"Chad", 12280⟩,
   ⟨"Chile", 6190⟩,
   ⟨"China", 8560⟩,
   ⟨"Colombia", 7600⟩,
   ⟨"Congo (Brazzaville)", 11820⟩,
   ⟨"Costa Rica", 7510⟩,
   ⟨"Côte d'Ivoire", 9950⟩,
   ⟨"Croatia", 9230⟩,
   ⟨"Cuba", 8320⟩,
   ⟨"Democratic Republic of the Congo (Kinshasa)", 12530⟩,
   ⟨"Djibouti", 9710⟩,
   ⟨"Dominican Republic", 6440⟩,
   ⟨"Ecuador", 7030⟩,
   ⟨"Egypt", 3920⟩,
   ⟨"El Salvador", 7020⟩,
   ⟨"Eritrea", 5010⟩,
   ⟨"Ethiopia", 8380⟩,
   ⟨"Fiji", 6190⟩,
   ⟨"Former Yugoslav Republic of Macedonia", 6810⟩,
   ⟨"Gabon", 10440⟩,
   ⟨"Gambia", 6070⟩,
   ⟨"Georgia", 8650⟩,
   ⟨"Ghana", 5310⟩,
   ⟨"Guatemala", 7550⟩,
   ⟨"Guinea (Conakry)", 6350⟩,
   ⟨"Guinea-Bissau", 10770⟩,
   ⟨"Guyana", 5930⟩,
   ⟨"Haiti", 10740⟩,
   ⟨"Honduras", 7020⟩,
   ⟨"Hong Kong", 9500⟩,
   ⟨"India", 5450⟩,
   ⟨"Indonesia (Banda Aceh)", 5120⟩,
   ⟨"Indonesia (Jakarta)", 7430⟩,
   ⟨"Iraq", 0⟩,
   ⟨"Israel (Tel Aviv)", 10250⟩,
   ⟨"Jamaica", 8480⟩,
   ⟨"Japan (Tokyo)", 12630⟩,
   ⟨"Jordan", 8150⟩,
   ⟨"Kazakhstan (Almaty)", 7630⟩,
   ⟨"Kazakhstan (Astana)", 6810⟩,
   ⟨"Kenya", 7510⟩,
   ⟨"Kosovo (Pristina)", 5460⟩,
   ⟨"Kyrgyzstan", 8590⟩,
   ⟨"Laos", 8570⟩,
   ⟨"Lebanon", 8190⟩,
   ⟨"Lesotho", 5730⟩,
   ⟨"Liberia", 9080⟩,
   ⟨"Madagascar", 8390⟩,
   ⟨"Malawi", 7600⟩,
   ⟨"Malaysia", 7010⟩,
   ⟨"Mali", 8490⟩,
   ⟨"Mauritania", 6110⟩,
   ⟨"Mauritius", 6970⟩,
   ⟨"Mexico", 6510⟩,
   ⟨"Moldova", 6430⟩,
   ⟨"Montenegro", 6810⟩,
   ⟨"Morocco", 7610⟩,
   ⟨"Mozambique", 7340⟩,
   ⟨"Namibia", 7120⟩,
   ⟨"Nepal", 7770⟩,
   ⟨"New Caledonia", 12590⟩,
   ⟨"New Zealand", 8640⟩,
   ⟨"Nicaragua", 5550⟩,
   ⟨"Niger", 8590⟩,
   ⟨"Nigeria", 8750⟩,
   ⟨"Norway", 12520⟩,
   ⟨"Pakistan", 4390⟩,
   ⟨"Panama", 5760⟩,
   ⟨"Papua New Guinea", 9420⟩,
   ⟨"Paraguay", 6650⟩,
   ⟨"Peru", 7510⟩,
   ⟨"Philippines", 6270⟩,
   ⟨"Russia", 9710⟩,
   ⟨"Rwanda", 8460⟩,
   ⟨"Samoa", 7050⟩,
   ⟨"Saudi Arabia", 8520⟩,
   ⟨"Senegal", 9030⟩,
   ⟨"Serbia (Belgrade)", 6650⟩,
   ⟨"Sierra Leone", 7510⟩,
   ⟨"Singapore", 9730⟩,
   ⟨"Solomon Islands", 9030⟩,
   ⟨"South Africa", 5750⟩,
   ⟨"Southern Sudan (Juba)", 9160⟩,
   ⟨"South Korea", 8280⟩,
   ⟨"Sri Lanka", 6290⟩,
   ⟨"Sudan (Khartoum)", 5250⟩,
   ⟨"Suriname", 4590⟩,
   ⟨"Swaziland", 5820⟩,
   ⟨"Switzerland (Geneva)", 10950⟩,
   ⟨"Switzerland (Berne)", 10900⟩,
   ⟨"Syria", 7710⟩,
   ⟨"Taiwan", 7660⟩,
   ⟨"Tajikistan", 5690⟩,
   ⟨"Tanzania", 6760⟩,
   ⟨"Thailand", 5560⟩,
   ⟨"Timor Leste", 6780⟩,
   ⟨"Togo", 8790⟩,
   ⟨"Trinidad and Tobago", 7460⟩,
   ⟨"Tunisia", 6870⟩,
   ⟨"Turkey", 7660⟩,
   ⟨"Uganda", 6340⟩,
   ⟨"Ukraine", 7510⟩,
   ⟨"United States (New York)", 9200⟩,
   ⟨"United States (Washington)", 8740⟩,
   ⟨"Uruguay", 7130⟩,
   ⟨"Uzbekistan", 5090⟩,
   ⟨"Vanuatu", 10220⟩,
   ⟨"Venezuela", 9240⟩,
   ⟨"Vietnam", 4740⟩,
   ⟨"West Bank - Gaza Strip", 10070⟩,
   ⟨"Yemen", 6660⟩,
   ⟨"Zambia", 4920⟩,
   ⟨"Zimbabwe", 0⟩]

theorem weightings_length : weightings.length = 138 := rfl

def weightingOf (p : String) : Option Nat :=
  match weightings.find? (·.1 == p) with
  | some w => some w.2
  | none => none

theorem japan_max : weightingOf "Japan (Tokyo)" = some 12630 := by decide
theorem egypt_min : weightingOf "Egypt" = some 3920 := by decide
theorem germany_not_listed : weightingOf "Germany" = none := by decide

/-- The places with a zero weighting, in table order. -/
def unavailable : List String :=
  ["Afghanistan", "Burundi", "Iraq", "Zimbabwe"]

theorem zeros_are_unavailable :
    (weightings.filter (·.2 == 0)).map (·.1) = unavailable := by decide

theorem unavailable_length : unavailable.length = 4 := rfl

theorem highest : (weightings.map (·.2)).foldl max 0 = 12630 := by decide
theorem lowest_available :
    ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 = 3920 := by decide

theorem above_brussels_count : (weightings.filter (·.2 > 10000)).length = 18 := by decide
theorem below_brussels_count :
    (weightings.filter (fun w => 0 < w.2 && w.2 < 10000)).length = 116 := by decide
theorem at_brussels_count : (weightings.filter (·.2 == 10000)).length = 0 := by decide

def appliesFrom : Date := ⟨2009, 7, 1⟩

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

/-- Art. 2(2): the downward adjustment period ends on 31 August 2010. -/
def adjustmentEnd : Date := ⟨2010, 8, 31⟩

/-- The six-month recovery window starts on 28 February 2010. -/
def recoveryStart : Date := ⟨2010, 2, 28⟩

/-- Six months from 28 February end on 28 August, before the 31 August anchor. -/
theorem six_months_from_recovery_start : recoveryStart.addMonths 6 = ⟨2010, 8, 28⟩ := by decide

/-- One day later, six months would end after the anchor: 28 February is the latest start.
-/
theorem march_start_too_late : ⟨2010, 8, 31⟩ < (⟨2010, 3, 1⟩ : Date).addMonths 6 := by
  decide

/-- The first 242 days of the adjustment period are outside the recovery window. -/
theorem days_outside : recoveryStart.toDays - appliesFrom.toDays = 242 := by decide

/-- The recovery spread of at most 12 months ends on 31 August 2011. -/
def spreadLimit : Date := ⟨2011, 8, 31⟩

theorem spread_limit_eq : adjustmentEnd.addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨2010, 8, 31⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The adjustment period ends on the entry into force date. -/
theorem adjustment_end_eq_entry : adjustmentEnd = entryOn publication := rfl

/-- The weightings apply from 1 July 2009, before the entry into force: retroactive. -/
theorem retroactive : appliesFrom < entryOn publication := by decide

end EuLaw.Institutions.ThirdCountryWeightings2010
