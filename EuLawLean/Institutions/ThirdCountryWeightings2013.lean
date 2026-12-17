import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1414/2013: weightings for officials serving in third countries, 2013

Source: Council Regulation (EU) No 1414/2013 of 17 December 2013 laying down the weightings
applicable from 1 July 2013 to the remuneration of officials, temporary staff and contract staff
of the European Union serving in third countries, OJ L 353, 28.12.2013, p. 15, ELI
<http://data.europa.eu/eli/reg/2013/1414/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R1414>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 1: the weightings apply from 1 July 2013, while Art. 3 gives entry into force on the
  publication date, 28 December 2013: the Regulation is retroactive, with Art. 2 providing
  back-payments and retrospective downward adjustments.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the 143 place weightings of the Annex as data in basis points (58.9 % is 5890),
  applying from 1 July 2013, with Brussels equal to 100 % (Annex, note *2). Eight places are
  zero because the parity was not available owing to local instability or unreliable data
  (Annex, note *3): Afghanistan, Argentina, Iraq, Libya, Southern Sudan (Juba), Syria, the
  United Arab Emirates and Zimbabwe. Burundi carries the same note in the OJ text but a full
  row of values; its 62.6 % weighting is kept. Croatia's 78.1 % applies only to statutory
  staff maintained in Croatia for at most 18 months after its accession (Annex, note *4), the
  end date proved to be 1 January 2015. The highest weighting (Kinshasa, 149.2 %) and the
  lowest available one (Lesotho, 50.0 %) are computed by folds and proved, as are the counts
  of places above (29), below (105) and at (one, Jordan) the Brussels figure.
* Art. 1(2): the exchange rates used are those applicable on 1 July 2013, established under
  Regulation (EU, Euratom) No 966/2012; the reference and the date are recorded as data, the
  rate values themselves are not modelled.
* Art. 2(1) and (2): back-payments when the remuneration increases and retrospective downward
  adjustments when it decreases, modelled as comparison functions proved mutually exclusive,
  with the equal case owing nothing. The downward adjustment covers the period from
  1 July 2013 to the entry into force.
* Art. 2(3): recovery of sums overpaid is restricted to the six months preceding the entry
  into force, the window start proved to be 28 June 2013, so the smaller downward-adjustment
  period falls inside the six-month window, and the recovery is spread over at most
  12 months from the entry, the spread limit proved to be 28 December 2014.
* Art. 3: entry into force on the publication day, proved to be 28 December 2013.

## Assumptions and readings

* Weightings are kept in basis points, following the Institutions modules convention.
* The OJ text spells the singular place "West Bank - Gaza Strip" with a dash; it is written
  "West Bank - Gaza Strip" here, with a hyphen, since em dash characters are not used in
  this repository.
* The parity and exchange-rate columns of the Annex are part of the computing chain (the
  parity is the product of the rate and the weighting, Annex NB); they are read as the
  printed values only and not modelled.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Art. 1: the weightings of the Annex -/

/-- Art. 1(1) and Annex: the 143 place weightings in force from 1 July 2013, in basis points
(Brussels is 100 %, that is 10000; Annex, note *2). A zero weighting means the parity was
not available (Annex, note *3). -/
def weightings : List (String × Nat) :=
  [⟨"Afghanistan", 0⟩,
   ⟨"Albania", 5890⟩,
   ⟨"Algeria", 7260⟩,
   ⟨"Angola", 13530⟩,
   ⟨"Argentina", 0⟩,
   ⟨"Armenia", 7840⟩,
   ⟨"Australia", 10610⟩,
   ⟨"Azerbaijan", 10020⟩,
   ⟨"Bangladesh", 5890⟩,
   ⟨"Barbados", 12140⟩,
   ⟨"Belarus", 6290⟩,
   ⟨"Belize", 7150⟩,
   ⟨"Benin", 10030⟩,
   ⟨"Bolivia", 6930⟩,
   ⟨"Bosnia and Herzegovina (Banja Luka)", 6220⟩,
   ⟨"Bosnia and Herzegovina (Sarajevo)", 7350⟩,
   ⟨"Botswana", 5370⟩,
   ⟨"Brazil", 9080⟩,
   ⟨"Burkina Faso", 9550⟩,
   ⟨"Burundi", 6260⟩,
   ⟨"Cambodia", 8120⟩,
   ⟨"Cameroon", 9240⟩,
   ⟨"Canada", 8740⟩,
   ⟨"Cape Verde", 7100⟩,
   ⟨"Central African Republic", 10170⟩,
   ⟨"Chad", 11230⟩,
   ⟨"Chile", 6530⟩,
   ⟨"China", 9490⟩,
   ⟨"Colombia", 8460⟩,
   ⟨"Comoros", 7540⟩,
   ⟨"Congo (Brazzaville)", 12190⟩,
   ⟨"Costa Rica", 9710⟩,
   ⟨"Croatia", 7810⟩,
   ⟨"Cuba", 7310⟩,
   ⟨"Democratic Republic of the Congo (Kinshasa)", 14920⟩,
   ⟨"Djibouti", 9250⟩,
   ⟨"Dominican Republic", 6100⟩,
   ⟨"Ecuador", 7630⟩,
   ⟨"Egypt", 6190⟩,
   ⟨"El Salvador", 7340⟩,
   ⟨"Eritrea", 12310⟩,
   ⟨"Ethiopia", 8990⟩,
   ⟨"Fiji", 6600⟩,
   ⟨"Former Yugoslav Republic of Macedonia", 5910⟩,
   ⟨"Gabon", 9880⟩,
   ⟨"Gambia", 6120⟩,
   ⟨"Georgia", 7120⟩,
   ⟨"Ghana", 7910⟩,
   ⟨"Guatemala", 7930⟩,
   ⟨"Guinea (Conakry)", 7730⟩,
   ⟨"Guinea-Bissau", 9230⟩,
   ⟨"Guyana", 6650⟩,
   ⟨"Haiti", 8550⟩,
   ⟨"Honduras", 7780⟩,
   ⟨"Hong Kong", 10340⟩,
   ⟨"Iceland", 9720⟩,
   ⟨"India", 6330⟩,
   ⟨"Indonesia (Banda Aceh)", 7030⟩,
   ⟨"Indonesia (Jakarta)", 7680⟩,
   ⟨"Iraq", 0⟩,
   ⟨"Israel", 10710⟩,
   ⟨"Ivory Coast", 9670⟩,
   ⟨"Jamaica", 9440⟩,
   ⟨"Japan (Tokyo)", 11260⟩,
   ⟨"Jordan", 10000⟩,
   ⟨"Kazakhstan (Astana)", 9900⟩,
   ⟨"Kenya", 8170⟩,
   ⟨"Kosovo (Pristina)", 7280⟩,
   ⟨"Kyrgyzstan", 7700⟩,
   ⟨"Laos", 9050⟩,
   ⟨"Lebanon", 7990⟩,
   ⟨"Lesotho", 5000⟩,
   ⟨"Liberia", 11540⟩,
   ⟨"Libya", 0⟩,
   ⟨"Madagascar", 8480⟩,
   ⟨"Malawi", 5750⟩,
   ⟨"Malaysia", 7410⟩,
   ⟨"Mali", 10120⟩,
   ⟨"Mauritania", 6050⟩,
   ⟨"Mauritius", 7850⟩,
   ⟨"Mexico", 7440⟩,
   ⟨"Moldova", 6550⟩,
   ⟨"Montenegro", 6350⟩,
   ⟨"Morocco", 7050⟩,
   ⟨"Mozambique", 8300⟩,
   ⟨"Myanmar", 6080⟩,
   ⟨"Namibia", 6740⟩,
   ⟨"Nepal", 6780⟩,
   ⟨"New Caledonia", 11180⟩,
   ⟨"New Zealand", 10400⟩,
   ⟨"Nicaragua", 5730⟩,
   ⟨"Niger", 8280⟩,
   ⟨"Nigeria (Abuja)", 10620⟩,
   ⟨"Norway", 13170⟩,
   ⟨"Pakistan", 5090⟩,
   ⟨"Panama", 6480⟩,
   ⟨"Papua New Guinea", 12910⟩,
   ⟨"Paraguay", 6480⟩,
   ⟨"Peru", 8660⟩,
   ⟨"Philippines", 7880⟩,
   ⟨"Russia", 11200⟩,
   ⟨"Rwanda", 8320⟩,
   ⟨"Samoa", 9590⟩,
   ⟨"Saudi Arabia", 7460⟩,
   ⟨"Senegal", 9300⟩,
   ⟨"Serbia (Belgrade)", 7280⟩,
   ⟨"Sierra Leone", 12300⟩,
   ⟨"Singapore", 12090⟩,
   ⟨"Solomon Islands", 12430⟩,
   ⟨"South Africa", 5170⟩,
   ⟨"South Korea", 9850⟩,
   ⟨"Southern Sudan (Juba)", 0⟩,
   ⟨"Sri Lanka", 7280⟩,
   ⟨"Sudan (Khartoum)", 7560⟩,
   ⟨"Suriname", 6160⟩,
   ⟨"Swaziland", 5410⟩,
   ⟨"Switzerland (Berne)", 12330⟩,
   ⟨"Switzerland (Geneva)", 12460⟩,
   ⟨"Syria", 0⟩,
   ⟨"Taiwan", 8640⟩,
   ⟨"Tajikistan", 6880⟩,
   ⟨"Tanzania", 7030⟩,
   ⟨"Thailand", 8110⟩,
   ⟨"Timor Leste", 12190⟩,
   ⟨"Togo", 8310⟩,
   ⟨"Trinidad and Tobago", 8360⟩,
   ⟨"Tunisia", 6450⟩,
   ⟨"Turkey", 8970⟩,
   ⟨"Turkmenistan", 5940⟩,
   ⟨"Uganda", 7200⟩,
   ⟨"Ukraine", 7680⟩,
   ⟨"United Arab Emirates", 0⟩,
   ⟨"United States (New York)", 9560⟩,
   ⟨"United States (Washington)", 9300⟩,
   ⟨"Uruguay", 9800⟩,
   ⟨"Uzbekistan", 5800⟩,
   ⟨"Vanuatu", 11280⟩,
   ⟨"Venezuela", 8920⟩,
   ⟨"Vietnam", 5590⟩,
   ⟨"West Bank - Gaza Strip", 11280⟩,
   ⟨"Yemen", 8560⟩,
   ⟨"Zambia", 9590⟩,
   ⟨"Zimbabwe", 0⟩]

theorem weightings_length : weightings.length = 143 := rfl

/-- The weighting of a place, when the place is listed. -/
def weightingOf (p : String) : Option Nat :=
  match weightings.find? (·.1 == p) with
  | some w => some w.2
  | none => none

/-- Sampled rows, both directions of the lookup. -/
theorem norway_weighting : weightingOf "Norway" = some 13170 := by decide
theorem kinshasa_weighting : weightingOf "Democratic Republic of the Congo (Kinshasa)" = some 14920 := by decide
theorem lesotho_weighting : weightingOf "Lesotho" = some 5000 := by decide
theorem jordan_at_brussels : weightingOf "Jordan" = some 10000 := by decide

/-- EU Member States are not in this third-country table. -/
theorem france_not_listed : weightingOf "France" = none := by decide

/-- Annex, note *3: the eight places for which the parity was not available, in table
order. -/
def unavailable : List String :=
  ["Afghanistan", "Argentina", "Iraq", "Libya", "Southern Sudan (Juba)", "Syria",
   "United Arab Emirates", "Zimbabwe"]

theorem unavailable_length : unavailable.length = 8 := rfl

/-- The zero rows of the table are exactly the note *3 places. -/
theorem zeros_are_unavailable :
    (weightings.filter (·.2 == 0)).map (·.1) = unavailable := by decide

/-- The highest weighting is Kinshasa's, 149.2 %. -/
theorem highest : (weightings.map (·.2)).foldl max 0 = 14920 := by decide

/-- The lowest available weighting is Lesotho's, 50.0 %. -/
theorem lowest_available :
    ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 = 5000 := by decide

/-- Counts against the Brussels figure of 100 % (Annex, notes *2): 29 places above, 105
below, one at exactly 100 %. -/
theorem above_brussels_count :
    (weightings.filter (·.2 > 10000)).length = 29 := by decide
theorem below_brussels_count :
    (weightings.filter (fun w => 0 < w.2 && w.2 < 10000)).length = 105 := by decide
theorem at_brussels_count :
    (weightings.filter (·.2 == 10000)).length = 1 := by decide

/-- Art. 1(1): the weightings apply from 1 July 2013. -/
def appliesFrom : Date := ⟨2013, 7, 1⟩

/-- Annex, note *4: Croatia's accession date, and the 78.1 % weighting limited to at most
18 months from it. -/
def croatiaAccession : Date := ⟨2013, 7, 1⟩
def croatiaLimit : Date := ⟨2015, 1, 1⟩

/-- 18 months after the 1 July 2013 accession is 1 January 2015. -/
theorem croatia_limit_eq : croatiaAccession.addMonths 18 = croatiaLimit := by decide

/-- Art. 1(2): the exchange rates are those of 1 July 2013, established under the Financial
Regulation (EU, Euratom) No 966/2012, both recorded as data. -/
def exchangeRateDate : Date := ⟨2013, 7, 1⟩
def financialRegulation : String := "(EU, Euratom) No 966/2012"

theorem exchange_date_is_application : exchangeRateDate = appliesFrom := rfl

/-! ## Art. 2: back-payments and downward adjustments -/

/-- Art. 2(1): the institutions owe the staff back-payments when the weightings increase
the remuneration, that is when the new weighting exceeds the previous one. -/
def backPaymentsOwed (previousW newW : Nat) : Bool := previousW < newW

/-- Art. 2(2): a retrospective downward adjustment is made when the weightings decrease
the remuneration for the period between 1 July 2013 and the entry into force. -/
def downwardAdjustment (previousW newW : Nat) : Bool := newW < previousW

/-- The two cases exclude each other. -/
theorem exclusive (p n : Nat) :
    (backPaymentsOwed p n && downwardAdjustment p n) = false := by
  cases hp : backPaymentsOwed p n with
  | false => exact Bool.false_and _
  | true =>
    simp only [backPaymentsOwed, decide_eq_true_eq] at hp
    rw [Bool.true_and]
    exact decide_eq_false (Nat.lt_asymm hp)

/-- When the weighting does not change, nothing moves in either direction. -/
theorem equal_owes_nothing (w : Nat) :
    backPaymentsOwed w w = false ∧ downwardAdjustment w w = false := by
  unfold backPaymentsOwed downwardAdjustment
  rw [decide_eq_false (Nat.lt_irrefl w)]
  exact ⟨rfl, rfl⟩

/-- Art. 2(3) window start: six months before the entry into force. -/
def recoveryWindowStart : Date := ⟨2013, 6, 28⟩

/-- The window start is exactly six months before the entry into force of 28 December
2013. -/
theorem recovery_window_six_months :
    recoveryWindowStart.addMonths 6 = ⟨2013, 12, 28⟩ := by decide

/-- So the whole Art. 2(2) downward-adjustment period, which starts on 1 July 2013, falls
inside the six-month recovery window of Art. 2(3): no part of it escapes the recovery. -/
theorem adjustment_period_within_window :
    recoveryWindowStart.toDays < appliesFrom.toDays := by decide

/-- Art. 2(3): the recovery spreads over at most 12 months from the entry into force. -/
def spreadLimit : Date := ⟨2014, 12, 28⟩

/-- Twelve months after the entry into force is 28 December 2014. -/
theorem spread_limit_eq : (⟨2013, 12, 28⟩ : Date).addMonths 12 = spreadLimit := by decide

/-! ## Art. 3: entry into force -/

/-- OJ L 353 of 28 December 2013. -/
def publication : Date := ⟨2013, 12, 28⟩

/-- Art. 3: entry into force on the publication day. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- On the publication-day rule, entry is the publication date itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Regulation entered into force on 28 December 2013. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2013, 12, 28⟩ := rfl

/-- Art. 1 applies from 1 July 2013, before the entry into force: the act is retroactive,
which is why Art. 2 provides back-payments and retrospective adjustments. -/
theorem retroactive : appliesFrom.toDays < (entryOn publication).toDays := by decide

end EuLaw.Institutions.ThirdCountryWeightings2013
