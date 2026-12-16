import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Climate.CarCO2

/-!
# Directive 1999/94/EC: consumer information on fuel economy and CO2 emissions of new cars

Directive 1999/94/EC of the European Parliament and of the Council of 13 December 1999 relating
to the availability of consumer information on fuel economy and CO2 emissions in respect of the
marketing of new passenger cars (OJ L 12, 18.1.2000, p. 16), ELI
http://data.europa.eu/eli/dir/1999/94/oj.

Version used: consolidated text 01999L0094-20081211, which incorporates the three amending acts
recorded by CELLAR: Commission Directive 2003/73/EC (M1, replacing Annex III), Regulation (EC)
No 1882/2003 (M2, comitology) and Regulation (EC) No 1137/2008 (M3, regulatory procedure with
scrutiny, Arts. 9 and 10(3)). No later amending act is recorded. Pending proposals were not
checked against their text; none is modelled.

The purpose (Art. 1) is that consumers can make an informed choice. The Directive acts through
four instruments at the point of sale and in advertising: the label (Art. 3, Annex I), the guide
(Art. 4, Annex II), the poster or display (Art. 5, Annex III) and promotional literature (Art. 6,
Annex IV), plus the ban on confusing marks (Art. 7).

## Checked figures and rules

* Art. 2, point 1: passenger car = category M1 of Directive 70/156/EEC within the scope of
  Directive 80/1268/EEC; excludes vehicles under Directive 92/61/EEC (two- and three-wheelers)
  and special purpose vehicles. The M1 category reuses `EuLaw.Climate.CarCO2.Category`.
* Art. 2, point 2: "new" = not previously sold to a person who bought it for a purpose other than
  selling or supplying it (a sale to a dealer keeps the car new). This differs from the
  registration-based notion of Regulation (EU) 2019/631 (`EuLaw.Climate.CarCO2.isNew`), which is
  therefore not reused.
* Art. 2, point 4: point of sale = a location where new passenger cars are displayed or offered
  for sale or lease to potential customers; trade fairs presenting new cars are included.
* Art. 2, points 5 and 6: where several variants or versions are grouped under one model, the
  model's value is that of the variant or version with the highest official fuel consumption,
  respectively the highest official CO2 emissions (two separate maxima).
* Art. 3, Annex I: a label near each new passenger car model at the point of sale; standardised
  format, 297 mm x 210 mm (A4), model and fuel type, fuel consumption to one decimal place,
  CO2 to the nearest whole number in g/km, and the two prescribed texts (points 5 and 6).
* Art. 4, Annex II: a guide at least annually, portable, compact, free of charge at the point of
  sale and from a designated body; all models grouped by make in alphabetical order (point 1),
  fuel type and values (point 2), the 10 most fuel-efficient models per fuel type ranked by
  increasing CO2 (point 3), advice, explanation, the Community target and the Internet guide
  (points 4 to 7).
* Art. 5, Annex III (as replaced by Directive 2003/73/EC): one poster or display per make listing
  all models of that make displayed or offered at or through the point of sale; at least
  70 cm x 50 cm, an electronic screen at least 25 cm x 32 cm (17 inches); grouped by fuel type
  and ranked by increasing CO2 within each fuel type; the two texts, permanently visible on a
  screen; updated at least every six months, every three months for an electronic display.
* Art. 6, Annex IV: promotional literature gives the official fuel consumption and CO2 data of
  the models it refers to; for several models, all values or the range between the worst and
  best fuel consumption; nothing is needed for literature referring only to the make.
* Art. 7: other marks, symbols or inscriptions on fuel consumption or CO2 that do not comply
  with the Directive are prohibited if they might confuse potential consumers.
* Art. 8: notification of the competent authorities.
* Art. 9(1): national reports by 31 December 2003 covering 18 January 2001 to
  31 December 2002; report format by 18 January 2001; Annex adaptations after consultation of
  consumer organisations. Art. 9(2): the procedure for each implementing measure.
* Art. 10(2): the period of Art. 5(6) of Decision 1999/468/EC is three months; Art. 10(3):
  regulatory procedure with scrutiny.
* Art. 11: effective, proportionate and dissuasive penalties.
* Art. 12: transposition by 18 January 2001, Commission informed, reference to the Directive,
  main provisions communicated.
* Art. 13: in force on the day of publication, 18 January 2000.
* Art. 14: addressed to the Member States.

## Case law (operative parts read in this run)

* C-74/02 Commission v Germany (25 September 2003), C-22/02 Commission v Italy
  (11 September 2003): failure to adopt the measures necessary to comply (Art. 12(1)).
* C-161/02 Commission v France (19 June 2003): failure to communicate the national implementing
  measures (Art. 12).
* C-198/06 Commission v Luxembourg (14 December 2006): failure to transmit the report required
  under Art. 9.

## Assumptions

* Annex I, point 4, in the consolidated text lists only litres per 100 km "or an appropriate
  combination of these"; kilometres per litre, listed in Annexes II, III and IV, is absent. The
  text is followed: a label in km/l alone is not accepted (`labelUnitOk`).
* Annex III, point 4, ranks models "in order of increasing CO2 emissions" but adds that the model
  with the lowest fuel consumption is at the top. CO2 is taken as the sort key; the two can
  diverge within one fuel type, so the top model need not have the lowest consumption
  (`posterRanking_not_by_fuel`).
* Annex II, point 3: where fewer than 10 models of a fuel type exist, all of them are listed.
  Ties in CO2 may be broken either way.
* Annex III, point 3 is read as the special rule for electronic screens, which then need not
  meet the 70 cm x 50 cm minimum of point 1. Sizes may be in either orientation.
* Annex IV, point 3: the range option and the make-only exemption are stated for fuel
  consumption. The make-only exemption is extended to CO2, because Art. 6 requires data only for
  the models the literature refers to. The range option is not extended: CO2 is required per
  model.
* "On at least an annual basis" (Art. 4): each edition follows the previous one within twelve
  months.
* Rounding (Annexes I to IV): half rounds up.
* Annex II, point 6: the "Community's target" is read, today, as the EU fleet-wide target of
  Regulation (EU) 2019/631 (`guideTargetReductionPct`, reusing `EuLaw.Climate.CarCO2`).
* Qualitative requirements (clearly visible, easy to read, prominent, standardised format, the
  prescribed texts, possible confusion) are Boolean inputs.
-/

namespace EuLaw.Climate.CarLabelling

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates (Arts. 9, 10, 12, 13) -/

/-- Art. 13: publication in OJ L 12 of 18 January 2000. -/
def published : Date := ⟨2000, 1, 18⟩

/-- Art. 13: the Directive enters into force on the day of its publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 12(1): the transposition deadline, 18 January 2001. -/
def transpositionDeadline : Date := ⟨2001, 1, 18⟩

/-- Art. 9(1), second subparagraph: the report format is set not later than 18 January 2001. -/
def reportFormatDeadline : Date := ⟨2001, 1, 18⟩

/-- Art. 9(1), second subparagraph: start of the period covered by the national report. -/
def reportPeriodStart : Date := ⟨2001, 1, 18⟩

/-- Art. 9(1), second subparagraph: end of the period covered by the national report. -/
def reportPeriodEnd : Date := ⟨2002, 12, 31⟩

/-- Art. 9(1), second subparagraph: the national report is due by 31 December 2003. -/
def reportDeadline : Date := ⟨2003, 12, 31⟩

/-- Art. 10(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def councilPeriodMonths : Nat := 3

/-- Art. 13: entry into force on 18 January 2000. -/
theorem inForce_eq : inForce = ⟨2000, 1, 18⟩ := rfl

/-- Arts. 9, 12 and 13: the dates are in order: entry into force, transposition, start of the
    reporting period, its end, report deadline. -/
theorem dates_in_order :
    inForce < transpositionDeadline ∧ transpositionDeadline = reportPeriodStart ∧
      reportPeriodStart < reportPeriodEnd ∧ reportPeriodEnd < reportDeadline ∧
      reportFormatDeadline ≤ reportPeriodStart := by
  decide

/-- Art. 12(1): transposition came exactly one year after entry into force. -/
theorem transposition_one_year : transpositionDeadline.toDays = inForce.toDays + 366 := by
  decide

/-! ## Committee procedures (Arts. 9 and 10) -/

/-- Art. 10(2) and (3): the comitology procedures used by the Directive. -/
inductive Procedure where
  /-- Art. 10(2): regulatory procedure, Arts. 5 and 7 of Decision 1999/468/EC. -/
  | regulatory
  /-- Art. 10(3): regulatory procedure with scrutiny, Art. 5a(1) to (4) and Art. 7. -/
  | regulatoryWithScrutiny
  deriving DecidableEq, Repr

/-- Art. 9: the Commission measures provided for. -/
inductive Measure where
  /-- Art. 9(1), first subparagraph: adapting the Annexes. -/
  | adaptAnnexes
  /-- Art. 9(1), second subparagraph: the format of the national report. -/
  | reportFormat
  /-- Art. 9(2)(a): further specifying the label format by adapting Annex I. -/
  | labelFormat
  /-- Art. 9(2)(b): classifying models in the guide by CO2 and fuel consumption classes. -/
  | guideClasses
  /-- Art. 9(2)(c): recommendations extending Art. 6 to other media and material. -/
  | otherMediaRecommendations
  deriving DecidableEq, Repr

/-- Art. 9(1), (2), last two subparagraphs: the procedure for each measure. -/
def procedureOf : Measure → Procedure
  | .adaptAnnexes => .regulatoryWithScrutiny
  | .reportFormat => .regulatory
  | .labelFormat => .regulatoryWithScrutiny
  | .guideClasses => .regulatory
  | .otherMediaRecommendations => .regulatory

/-- Art. 9: every measure amending an Annex goes through scrutiny. -/
theorem annex_measures_scrutiny :
    procedureOf .adaptAnnexes = .regulatoryWithScrutiny ∧
      procedureOf .labelFormat = .regulatoryWithScrutiny := ⟨rfl, rfl⟩

/-- Art. 9(1), first subparagraph: adapting the Annexes requires prior consultation of consumer
    organisations and other interested parties. -/
def requiresConsultation : Measure → Bool
  | .adaptAnnexes => true
  | _ => false

/-! ## Scope (Art. 2, points 1, 2 and 4) -/

/-- Art. 2, point 1: facts about a vehicle relevant to the definition of passenger car. -/
structure Vehicle where
  /-- Art. 2, point 1: the category under Annex II to Directive 70/156/EEC, if M1 or N1. -/
  category : Option CarCO2.Category
  /-- Art. 2, point 1: within the scope of Directive 80/1268/EEC. -/
  underDir80_1268 : Bool
  /-- Art. 2, point 1: within the scope of Directive 92/61/EEC (two- or three-wheel vehicles). -/
  underDir92_61 : Bool
  /-- Art. 2, point 1: special purpose vehicle (Art. 4(1)(a), second indent, of 70/156/EEC). -/
  specialPurpose : Bool
  /-- Art. 2, point 2: previously sold to a person who bought it for a purpose other than
      selling or supplying it (an end user). -/
  soldToEndUser : Bool
  deriving DecidableEq, Repr

/-- Art. 2, point 1: the vehicle is a passenger car. -/
def isPassengerCar (v : Vehicle) : Bool :=
  v.category == some .passengerCar && v.underDir80_1268 && !v.underDir92_61 && !v.specialPurpose

/-- Art. 2, point 2: the vehicle is a new passenger car. -/
def isNewPassengerCar (v : Vehicle) : Bool := isPassengerCar v && !v.soldToEndUser

/-- Art. 2, point 1: a van (category N1) is never a passenger car. -/
theorem van_out (v : Vehicle) (h : v.category = some .lightCommercial) :
    isNewPassengerCar v = false := by
  simp [isNewPassengerCar, isPassengerCar, h]

/-- Art. 2, point 1: special purpose vehicles are excluded. -/
theorem specialPurpose_out (v : Vehicle) (h : v.specialPurpose = true) :
    isNewPassengerCar v = false := by
  simp [isNewPassengerCar, isPassengerCar, h]

/-- Art. 2, point 2: once sold to an end user, a car is no longer new. -/
theorem used_out (v : Vehicle) (h : v.soldToEndUser = true) : isNewPassengerCar v = false := by
  simp [isNewPassengerCar, h]

/-- Art. 2, point 4: facts about a location. -/
structure Location where
  /-- Art. 2, point 4: new passenger cars are displayed or offered there for sale or lease to
      potential customers (a showroom or forecourt, for example). -/
  displaysOrOffersNewCars : Bool
  /-- Art. 2, point 4, second sentence: a trade fair where new cars are presented to the public. -/
  tradeFairPresentingNewCars : Bool
  deriving DecidableEq, Repr

/-- Art. 2, point 4: the location is a point of sale. -/
def isPointOfSale (l : Location) : Bool := l.displaysOrOffersNewCars || l.tradeFairPresentingNewCars

/-- Art. 2, point 4: a trade fair presenting new cars is a point of sale even if nothing is
    offered for sale there. -/
theorem tradeFair_pointOfSale (l : Location) (h : l.tradeFairPresentingNewCars = true) :
    isPointOfSale l = true := by
  simp [isPointOfSale, h]

/-! ## Official values (Art. 2, points 5 and 6; rounding in the Annexes) -/

/-- Art. 2, points 5 and 6: the official values of one variant or version, fuel consumption in
    hundredths of l/100 km and CO2 in mg/km (before quotation). -/
structure Variant where
  /-- Art. 2, point 5: official fuel consumption, hundredths of l/100 km. -/
  fuel : Nat
  /-- Art. 2, point 6: official specific CO2 emissions, mg/km. -/
  co2 : Nat
  deriving DecidableEq, Repr

/-- Helper for Art. 2, points 5 and 6: the maximum of a list (0 for the empty list). -/
def maxList : List Nat → Nat
  | [] => 0
  | x :: xs => max x (maxList xs)

/-- Helper for Art. 2, points 5 and 6: every member is at most the maximum. -/
theorem le_maxList {x : Nat} : {xs : List Nat} → x ∈ xs → x ≤ maxList xs
  | [], h => by cases h
  | y :: ys, h => by
    simp only [maxList]
    cases h with
    | head => exact Nat.le_max_left _ _
    | tail _ h' => exact Nat.le_trans (le_maxList h') (Nat.le_max_right _ _)

/-- Art. 2, point 5: the model's fuel consumption is that of the variant or version with the
    highest official fuel consumption. -/
def modelFuel (vs : List Variant) : Nat := maxList (vs.map (·.fuel))

/-- Art. 2, point 6: the model's CO2 is that of the variant or version with the highest
    official CO2 emissions. -/
def modelCO2 (vs : List Variant) : Nat := maxList (vs.map (·.co2))

/-- Art. 2, point 5: the model's fuel value is never below that of any grouped variant. -/
theorem le_modelFuel {v : Variant} {vs : List Variant} (h : v ∈ vs) : v.fuel ≤ modelFuel vs :=
  le_maxList (List.mem_map_of_mem h)

/-- Art. 2, point 6: the model's CO2 value is never below that of any grouped variant. -/
theorem le_modelCO2 {v : Variant} {vs : List Variant} (h : v ∈ vs) : v.co2 ≤ modelCO2 vs :=
  le_maxList (List.mem_map_of_mem h)

/-- Art. 2, points 5 and 6: the two maxima are taken separately, so the model's values need not
    be those of any single variant. -/
theorem model_values_may_mix :
    ∃ vs : List Variant, ∀ v ∈ vs, ¬ (v.fuel = modelFuel vs ∧ v.co2 = modelCO2 vs) :=
  ⟨[⟨650, 140000⟩, ⟨600, 150000⟩], by decide⟩

/-- Annexes I to IV: fuel consumption is quoted to one decimal place: hundredths to tenths of
    l/100 km, half up (assumption). -/
def quoteFuel (hundredths : Nat) : Nat := (hundredths + 5) / 10

/-- Annexes I to III: CO2 is quoted to the nearest whole number in g/km: mg/km to g/km, half up
    (assumption). -/
def quoteCO2 (mg : Nat) : Nat := (mg + 500) / 1000

/-- Annexes I to III: the quoted CO2 is within half a gram of the measured value. -/
theorem quoteCO2_close (mg : Nat) :
    quoteCO2 mg * 1000 ≤ mg + 500 ∧ mg < quoteCO2 mg * 1000 + 500 := by
  unfold quoteCO2
  omega

/-- Annexes I to III: quotation preserves order. -/
theorem quoteCO2_mono {a b : Nat} (h : a ≤ b) : quoteCO2 a ≤ quoteCO2 b := by
  unfold quoteCO2
  exact Nat.div_le_div_right (by omega)

/-- Annexes I to IV: quotation preserves order. -/
theorem quoteFuel_mono {a b : Nat} (h : a ≤ b) : quoteFuel a ≤ quoteFuel b := by
  unfold quoteFuel
  exact Nat.div_le_div_right (by omega)

/-! ## Models, fuel types and units -/

/-- Annex I, point 3; Annex II, point 2; Annex III, point 4: the fuel type of a model. -/
inductive FuelType where
  | petrol
  | diesel
  | lpg
  | naturalGas
  | ethanol
  | electricity
  | other
  deriving DecidableEq, Repr

/-- Annex II, point 3; Annex III, point 4: all fuel types, for per-fuel-type checks. -/
def allFuelTypes : List FuelType :=
  [.petrol, .diesel, .lpg, .naturalGas, .ethanol, .electricity, .other]

/-- Art. 2, points 10 and 11: a model as listed, with its official values as quoted: fuel in
    tenths of l/100 km, CO2 in g/km. -/
structure Model where
  /-- Art. 2, point 10: the make. -/
  make : String
  /-- Art. 2, point 11: the commercial description of the model. -/
  name : String
  /-- Annex I, point 3: the fuel type. -/
  fuelType : FuelType
  /-- Art. 2, point 5: official fuel consumption, tenths of l/100 km. -/
  fuel : Nat
  /-- Art. 2, point 6: official specific CO2 emissions, g/km. -/
  co2 : Nat
  deriving DecidableEq, Repr

/-- Art. 2, points 5, 6 and 11: a model's quoted official values from its grouped variants. -/
def Model.ofVariants (make name : String) (f : FuelType) (vs : List Variant) : Model :=
  ⟨make, name, f, quoteFuel (modelFuel vs), quoteCO2 (modelCO2 vs)⟩

/-- Annexes I to IV: units for the official fuel consumption. -/
inductive FuelUnit where
  /-- Litres per 100 kilometres. -/
  | l100km
  /-- Kilometres per litre. -/
  | kmPerL
  /-- An appropriate combination of units. -/
  | combination
  deriving DecidableEq, Repr

/-- Annex I, point 4: the units allowed on the label: l/100 km or a combination (km/l is not
    listed in the consolidated text; see Assumptions). -/
def labelUnitOk : FuelUnit → Bool
  | .kmPerL => false
  | _ => true

/-- Annex II, point 2; Annex III, point 5; Annex IV, point 3: l/100 km, km/l or a combination. -/
def otherUnitOk (_ : FuelUnit) : Bool := true

/-- Annex I, point 4 versus Annexes II to IV: km/l alone is accepted in the guide but not on
    the label. -/
theorem kmPerL_label_vs_guide : labelUnitOk .kmPerL = false ∧ otherUnitOk .kmPerL = true :=
  ⟨rfl, rfl⟩

/-! ## The label (Art. 3, Annex I) -/

/-- Annex I: the content of a fuel economy label (Art. 2, point 7). -/
structure Label where
  /-- Annex I, point 1: the standardised format. -/
  standardisedFormat : Bool
  /-- Annex I, point 2: width in mm. -/
  widthMm : Nat
  /-- Annex I, point 2: height in mm. -/
  heightMm : Nat
  /-- Annex I, point 3: the model referred to. -/
  model : String
  /-- Annex I, point 3: the fuel type stated. -/
  fuelType : FuelType
  /-- Annex I, point 4: the unit of the fuel consumption figure. -/
  unit : FuelUnit
  /-- Annex I, point 4: fuel consumption shown, tenths of l/100 km. -/
  fuel : Nat
  /-- Annex I, point 4: CO2 shown, g/km. -/
  co2 : Nat
  /-- Annex I, point 5: the text on the availability of the guide. -/
  guideText : Bool
  /-- Annex I, point 6: the text on driving behaviour and CO2. -/
  behaviourText : Bool
  deriving DecidableEq, Repr

/-- Annex I, point 2: 297 mm x 210 mm (A4), in either orientation. -/
def isA4 (w h : Nat) : Bool := (w == 297 && h == 210) || (w == 210 && h == 297)

/-- Annex I, points 1 to 6: the label meets the minimum requirements for model `m`. -/
def labelOk (m : Model) (l : Label) : Bool :=
  l.standardisedFormat && isA4 l.widthMm l.heightMm && l.model == m.name &&
    l.fuelType == m.fuelType && labelUnitOk l.unit && l.fuel == m.fuel && l.co2 == m.co2 &&
    l.guideText && l.behaviourText

/-- Art. 3: how a label is presented for a model at the point of sale. -/
structure LabelPlacement where
  /-- Art. 3: the model concerned. -/
  model : Model
  /-- Art. 3: the label, if any. -/
  label : Option Label
  /-- Art. 3: attached to or displayed near the model. -/
  attachedOrNear : Bool
  /-- Art. 3: in a clearly visible manner. -/
  clearlyVisible : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the placement of one model complies. -/
def placementOk (p : LabelPlacement) : Bool :=
  match p.label with
  | some l => labelOk p.model l && p.attachedOrNear && p.clearlyVisible
  | none => false

/-- Art. 3: every new passenger car model at the point of sale has a compliant label. -/
def art3Ok (ps : List LabelPlacement) : Bool := ps.all placementOk

/-- Annex I, point 2: a label of any other size does not comply. -/
theorem label_not_A4 (m : Model) (l : Label) (h : isA4 l.widthMm l.heightMm = false) :
    labelOk m l = false := by
  simp [labelOk, h]

/-- Annex I, point 4: a label showing a CO2 figure other than the official one does not comply. -/
theorem label_wrong_co2 (m : Model) (l : Label) (h : l.co2 ≠ m.co2) : labelOk m l = false := by
  simp [labelOk, h]

/-- Art. 3: a model without a label breaks Art. 3. -/
theorem no_label (ps : List LabelPlacement) (p : LabelPlacement) (hp : p ∈ ps)
    (h : p.label = none) : art3Ok ps = false := by
  simp only [art3Ok, List.all_eq_false]
  exact ⟨p, hp, by simp [placementOk, h]⟩

/-! ## Rankings (Annex II, point 3; Annex III, point 4) -/

/-- Helper for Annexes II and III: no duplicates. -/
def nodupB : List Model → Bool
  | [] => true
  | m :: ms => !ms.contains m && nodupB ms

/-- Annex II, point 3: the list is in order of increasing CO2 emissions. -/
def ascendingCO2 : List Model → Bool
  | a :: b :: rest => decide (a.co2 ≤ b.co2) && ascendingCO2 (b :: rest)
  | _ => true

/-- Annex III, point 4: within each fuel type, consecutive models of the same fuel type are in
    order of increasing CO2. -/
def ascendingWithinFuel : List Model → Bool
  | a :: b :: rest =>
    (a.fuelType != b.fuelType || decide (a.co2 ≤ b.co2)) && ascendingWithinFuel (b :: rest)
  | _ => true

/-- Annex III, point 4: the fuel types of the successive runs of the list. -/
def fuelRuns : List Model → List FuelType
  | [] => []
  | [a] => [a.fuelType]
  | a :: b :: rest =>
    if a.fuelType == b.fuelType then fuelRuns (b :: rest) else a.fuelType :: fuelRuns (b :: rest)

/-- Helper for Annex III, point 4: no fuel type appears twice. -/
def nodupFuel : List FuelType → Bool
  | [] => true
  | f :: fs => !fs.contains f && nodupFuel fs

/-- Annex III, point 4: models are grouped by fuel type (each fuel type forms one run) and ranked
    by increasing CO2 within each fuel type. -/
def groupedAndRanked (ms : List Model) : Bool := nodupFuel (fuelRuns ms) && ascendingWithinFuel ms

/-- Annex II, point 3: the top list for fuel type `f` drawn from the `market`: no duplicates,
    only models of the market of that fuel type, in increasing CO2, 10 of them (all if fewer),
    and no omitted model of that fuel type emits less than a listed one. -/
def topTenOk (market top : List Model) (f : FuelType) : Bool :=
  let pool := market.filter (·.fuelType == f)
  let t := top.filter (·.fuelType == f)
  nodupB t && t.all (pool.contains ·) && ascendingCO2 t && t.length == min 10 pool.length &&
    pool.all (fun m => t.contains m || t.all (fun x => decide (x.co2 ≤ m.co2)))

/-- Annex II, point 3: a list is at most 10 per fuel type. -/
theorem topTen_length (market top : List Model) (f : FuelType)
    (h : topTenOk market top f = true) : (top.filter (·.fuelType == f)).length ≤ 10 := by
  simp only [topTenOk, Bool.and_eq_true, beq_iff_eq] at h
  have := h.1.2
  omega

/-! ## The guide (Art. 4, Annex II) -/

/-- Annex II, point 1: makes in alphabetical order (non-decreasing). -/
def makesAlphabetical : List Model → Bool
  | a :: b :: rest => !decide (b.make < a.make) && makesAlphabetical (b :: rest)
  | _ => true

/-- Art. 4, Annex II: a guide on fuel economy and CO2 emissions (Art. 2, point 8). -/
structure Guide where
  /-- Art. 4: produced in consultation with manufacturers. -/
  consultedManufacturers : Bool
  /-- Art. 4: portable and compact. -/
  portableCompact : Bool
  /-- Art. 4: free of charge on request at the point of sale. -/
  freeAtPointOfSale : Bool
  /-- Art. 4: free of charge on request from a designated body in the Member State. -/
  freeFromDesignatedBody : Bool
  /-- Annex II, points 1 and 2: the listing. -/
  entries : List Model
  /-- Annex II, point 2: the unit of the fuel consumption figures. -/
  unit : FuelUnit
  /-- Annex II, point 3: the prominent listing of the most fuel-efficient models. -/
  top : List Model
  /-- Annex II, point 4: advice to motorists. -/
  motoristAdvice : Bool
  /-- Annex II, point 5: explanation of greenhouse gas effects and fuel options. -/
  climateExplanation : Bool
  /-- Annex II, point 6: reference to the Community target and its date. -/
  targetReference : Bool
  /-- Annex II, point 7: reference to the Commission's Internet guide. -/
  internetGuideReference : Bool
  deriving DecidableEq, Repr

/-- Annex II, points 1 to 7, for a guide covering `market` (the models available on the date of
    publication); point 7 applies only once the Commission's Internet guide is available. -/
def annexIIOk (market : List Model) (internetGuideAvailable : Bool) (g : Guide) : Bool :=
  market.all (g.entries.contains ·) && g.entries.all (market.contains ·) &&
    makesAlphabetical g.entries && otherUnitOk g.unit &&
    allFuelTypes.all (topTenOk market g.top) &&
    g.motoristAdvice && g.climateExplanation && g.targetReference &&
    (!internetGuideAvailable || g.internetGuideReference)

/-- Art. 4: the guide complies with Art. 4 and Annex II. -/
def guideOk (market : List Model) (internetGuideAvailable : Bool) (g : Guide) : Bool :=
  g.consultedManufacturers && g.portableCompact && g.freeAtPointOfSale &&
    g.freeFromDesignatedBody && annexIIOk market internetGuideAvailable g

/-- Art. 4: "on at least an annual basis": each edition within twelve months of the previous
    one (assumption). -/
def annualEditions : List Date → Bool
  | a :: b :: rest => decide (b ≤ a.addMonths 12) && annualEditions (b :: rest)
  | _ => true

/-- Annex II, point 6: the reduction of the EU fleet-wide target for cars applying in year `y`
    under Regulation (EU) 2019/631, read as the "Community's target" (assumption). -/
def guideTargetReductionPct (y : Nat) : Nat := CarCO2.reductionPct .passengerCar y

/-- Annex II, point 6, with Regulation (EU) 2019/631: from 2035 the target is a 100 %
    reduction. -/
theorem guideTarget_2035 : guideTargetReductionPct 2035 = 100 := by decide

/-- Annex II, point 1: a guide omitting a model on the market fails. -/
theorem guide_missing_model (market : List Model) (b : Bool) (g : Guide) (m : Model)
    (hm : m ∈ market) (h : g.entries.contains m = false) : annexIIOk market b g = false := by
  have : market.all (g.entries.contains ·) = false := by
    rw [List.all_eq_false]
    exact ⟨m, hm, by show ¬ g.entries.contains m = true; rw [h]; decide⟩
  unfold annexIIOk
  rw [this]
  rfl

/-! ## The poster or display (Art. 5, Annex III) -/

/-- Annex III, points 3, 8 and 9: a paper poster or display, or an electronic screen. -/
inductive Medium where
  | poster
  | electronicScreen
  deriving DecidableEq, Repr

/-- Art. 5, Annex III: a poster or display for one make at a point of sale. -/
structure Poster where
  /-- Art. 5: the make. -/
  make : String
  /-- Annex III, points 3 and 9: the medium. -/
  medium : Medium
  /-- Annex III, points 1 and 3: width in cm. -/
  widthCm : Nat
  /-- Annex III, points 1 and 3: height in cm. -/
  heightCm : Nat
  /-- Annex III, point 2: easy to read. -/
  easyToRead : Bool
  /-- Art. 5: displayed in a prominent position. -/
  prominent : Bool
  /-- Annex III, points 4 and 5: the list. -/
  entries : List Model
  /-- Annex III, point 5: the unit of the fuel consumption figures. -/
  unit : FuelUnit
  /-- Annex III, point 6: the text on the availability of the guide. -/
  guideText : Bool
  /-- Annex III, point 7: the text on driving behaviour and CO2. -/
  behaviourText : Bool
  /-- Annex III, points 6 and 7: on a screen, the two texts are permanently visible. -/
  textsPermanentlyVisible : Bool
  /-- Annex III, point 9: a screen attracts attention at least as a poster would. -/
  sameIntensity : Bool
  /-- Annex III, point 8: the date of the last update. -/
  lastUpdate : Date
  deriving DecidableEq, Repr

/-- Annex III, points 1 and 3: the minimum size: 70 cm x 50 cm, or 25 cm x 32 cm for an
    electronic screen (either orientation). -/
def minSize : Medium → Nat × Nat
  | .poster => (70, 50)
  | .electronicScreen => (32, 25)

/-- Annex III, points 1 and 3: the size requirement. -/
def sizeOk (p : Poster) : Bool :=
  let (a, b) := minSize p.medium
  (decide (a ≤ p.widthCm) && decide (b ≤ p.heightCm)) ||
    (decide (b ≤ p.widthCm) && decide (a ≤ p.heightCm))

/-- Annex III, point 8: the update interval in months: six, or three for an electronic
    display. -/
def updateMonths : Medium → Nat
  | .poster => 6
  | .electronicScreen => 3

/-- Annex III, point 8: the latest date of the next update. -/
def nextUpdateDue (p : Poster) : Date := p.lastUpdate.addMonths (updateMonths p.medium)

/-- Annex III, points 1 to 9, on date `today`. -/
def annexIIIOk (today : Date) (p : Poster) : Bool :=
  sizeOk p && p.easyToRead && groupedAndRanked p.entries && otherUnitOk p.unit &&
    p.entries.all (·.make == p.make) && p.guideText && p.behaviourText &&
    (p.medium == .poster || (p.textsPermanentlyVisible && p.sameIntensity)) &&
    decide (today ≤ nextUpdateDue p)

/-- Art. 5: for each make offered at or through the point of sale, a prominent poster lists all
    its models offered (`offered`) and meets Annex III. -/
def art5Ok (today : Date) (offered : List Model) (posters : List Poster) : Bool :=
  offered.all fun m => posters.any fun p =>
    p.make == m.make && p.prominent && p.entries.contains m && annexIIIOk today p

/-- Annex III, point 8: an electronic display is updated more often than a poster. -/
theorem screen_updates_faster : updateMonths .electronicScreen < updateMonths .poster := by
  decide

/-- Annex III, point 8: the update deadline is never before the last update. -/
theorem lastUpdate_le_due (p : Poster) (h : p.lastUpdate.Valid) : p.lastUpdate ≤ nextUpdateDue p :=
  Date.toDays_le_addMonths h _

/-- Annex III, point 4: grouping fails when a fuel type reappears after another. -/
theorem split_fuel_not_grouped :
    groupedAndRanked [⟨"A", "x", .petrol, 50, 110⟩, ⟨"A", "y", .diesel, 45, 115⟩,
      ⟨"A", "z", .petrol, 60, 140⟩] = false := by decide

/-- Annex III, point 4 (counterexample): within one fuel type, the CO2 ranking is accepted even
    though the model at the top does not have the lowest fuel consumption. -/
theorem posterRanking_not_by_fuel :
    groupedAndRanked [⟨"A", "x", .petrol, 51, 115⟩, ⟨"A", "y", .petrol, 50, 118⟩] = true := by
  decide

/-! ## Promotional literature (Art. 6, Annex IV) -/

/-- Annex IV, point 3: how fuel consumption or CO2 data are given. -/
inductive Statement where
  /-- One value per model, in the order of the models. -/
  | perModel (values : List Nat)
  /-- The range between the best and worst values. -/
  | range (best worst : Nat)
  /-- No figure. -/
  | absent
  deriving DecidableEq, Repr

/-- Helper for Annex IV, point 3: the minimum of a list (0 for the empty list). -/
def minList : List Nat → Nat
  | [] => 0
  | [x] => x
  | x :: xs => min x (minList xs)

/-- Art. 6, Annex IV: an item of promotional literature (Art. 2, point 9). -/
structure Promo where
  /-- Annex IV, point 3: the models referred to; empty when only the make is referred to. -/
  models : List Model
  /-- Annex IV, point 3: the fuel consumption data. -/
  fuel : Statement
  /-- Art. 6: the CO2 data. -/
  co2 : Statement
  /-- Annex IV, point 3: the unit of the fuel consumption figures. -/
  unit : FuelUnit
  /-- Annex IV, point 1: easy to read and no less prominent than the main information. -/
  readableProminent : Bool
  /-- Annex IV, point 2: easy to understand even on superficial contact. -/
  understandable : Bool
  deriving DecidableEq, Repr

/-- Annex IV, point 3: fuel data: all values, or for several models the range between the best
    and worst; nothing needed if only the make is referred to. -/
def fuelStatementOk (ms : List Model) : Statement → Bool
  | .perModel vs => !ms.isEmpty && vs == ms.map (·.fuel)
  | .range b w =>
    decide (1 < ms.length) && b == minList (ms.map (·.fuel)) && w == maxList (ms.map (·.fuel))
  | .absent => ms.isEmpty

/-- Art. 6: CO2 data per model (no range, see Assumptions); nothing needed if only the make is
    referred to. -/
def co2StatementOk (ms : List Model) : Statement → Bool
  | .perModel vs => !ms.isEmpty && vs == ms.map (·.co2)
  | .range _ _ => false
  | .absent => ms.isEmpty

/-- Art. 6, first paragraph, Annex IV: the promotional literature complies. -/
def promoOk (p : Promo) : Bool :=
  fuelStatementOk p.models p.fuel && co2StatementOk p.models p.co2 &&
    (p.models.isEmpty || (otherUnitOk p.unit && p.readableProminent && p.understandable))

/-- Annex IV, point 3: a range is not allowed for a single model. -/
theorem range_single_model (m : Model) (b w : Nat) : fuelStatementOk [m] (.range b w) = false := by
  simp [fuelStatementOk]

/-- Annex IV, point 3: literature naming only the make needs no figures. -/
theorem make_only (p : Promo) (h : p.models = []) (hf : p.fuel = .absent) (hc : p.co2 = .absent) :
    promoOk p = true := by
  simp [promoOk, fuelStatementOk, co2StatementOk, h, hf, hc]

/-- Art. 6: literature naming a model without its CO2 figure fails. -/
theorem missing_co2 (p : Promo) (h : p.models ≠ []) (hc : p.co2 = .absent) :
    promoOk p = false := by
  cases hm : p.models with
  | nil => exact absurd hm h
  | cons m ms => simp [promoOk, co2StatementOk, hm, hc]

/-! ## Confusing marks (Art. 7) -/

/-- Art. 7: a mark, symbol or inscription on a label, guide, poster or promotional item. -/
structure Mark where
  /-- Art. 7: it relates to fuel consumption or CO2 emissions. -/
  relatesToFuelOrCO2 : Bool
  /-- Art. 7: it complies with the requirements of the Directive. -/
  compliant : Bool
  /-- Art. 7: its display might cause confusion to potential consumers of new cars. -/
  mightConfuse : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the mark is prohibited. -/
def prohibited (k : Mark) : Bool := k.relatesToFuelOrCO2 && !k.compliant && k.mightConfuse

/-- Art. 7: a compliant mark is never prohibited. -/
theorem compliant_allowed (k : Mark) (h : k.compliant = true) : prohibited k = false := by
  simp [prohibited, h]

/-- Art. 7: a mark that cannot confuse is allowed even if it does not comply. -/
theorem nonconfusing_allowed (k : Mark) (h : k.mightConfuse = false) : prohibited k = false := by
  simp [prohibited, h]

/-- Art. 7: non-vacuity: a non-compliant, confusing CO2 mark is prohibited. -/
theorem prohibited_witness : prohibited ⟨true, false, true⟩ = true := rfl

/-! ## Member State duties (Arts. 8, 11 and 12) -/

/-- Arts. 8, 9, 11 and 12: what a Member State did. -/
structure MemberStateRecord where
  /-- Art. 12(1): the date the national measures were brought into force, if any. -/
  measuresInForce : Option Date
  /-- Art. 12(1): the Commission was informed of them. -/
  commissionInformed : Bool
  /-- Art. 12(1), second subparagraph: they refer to the Directive. -/
  referToDirective : Bool
  /-- Art. 12(2): the main provisions were communicated. -/
  mainProvisionsCommunicated : Bool
  /-- Art. 8: the competent authorities were notified. -/
  authoritiesNotified : Bool
  /-- Art. 11: penalties are effective, proportionate and dissuasive. -/
  penaltiesEffective : Bool
  /-- Art. 9(1): the date the report was transmitted, if any. -/
  reportSent : Option Date
  deriving DecidableEq, Repr

/-- Art. 12(1): the measures were in force by 18 January 2001 (C-74/02, C-22/02). -/
def transposedInTime (r : MemberStateRecord) : Bool :=
  match r.measuresInForce with
  | some d => decide (d ≤ transpositionDeadline)
  | none => false

/-- Art. 12: all transposition duties are met (C-161/02 for the communication duty). -/
def art12Ok (r : MemberStateRecord) : Bool :=
  transposedInTime r && r.commissionInformed && r.referToDirective && r.mainProvisionsCommunicated

/-- Art. 9(1): the report was transmitted by 31 December 2003 (C-198/06). -/
def reportOk (r : MemberStateRecord) : Bool :=
  match r.reportSent with
  | some d => decide (d ≤ reportDeadline)
  | none => false

/-- Arts. 8, 9, 11 and 12: all the Member State's procedural duties are met. -/
def memberStateOk (r : MemberStateRecord) : Bool :=
  art12Ok r && r.authoritiesNotified && r.penaltiesEffective && reportOk r

/-- Art. 12(1): measures adopted after 18 January 2001 are late. -/
theorem late_transposition (r : MemberStateRecord) (d : Date) (h : r.measuresInForce = some d)
    (hl : transpositionDeadline < d) : art12Ok r = false := by
  have : ¬ d ≤ transpositionDeadline := fun h' => absurd (Nat.lt_of_lt_of_le hl h') (Nat.lt_irrefl _)
  simp [art12Ok, transposedInTime, h, this]

/-- Art. 14: the addressees of the Directive. -/
inductive Addressee where
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 14: the Directive is addressed to the Member States only. -/
def addressees : List Addressee := [.memberStates]

/-! ## Wave completion: Arts. 1, 3, 4, 6, 7, 8 and 11 -/

/-- Art. 1: the purpose of the Directive, informed choice by consumers of new passenger cars
    offered for sale or lease. -/
def purposeCovers (offeredForSale offeredForLease isNew : Bool) : Bool :=
  isNew && (offeredForSale || offeredForLease)

theorem lease_in_purpose : purposeCovers false true true = true := rfl

/-- Art. 3: the label is attached to or displayed near each new car model, clearly visible. -/
def art3Display (attachedOrNear clearlyVisible annexIConform : Bool) : Bool :=
  attachedOrNear && clearlyVisible && annexIConform

/-- Art. 4: conditions on the national guide beyond its Annex II content. -/
structure GuideDistribution where
  /-- Produced in consultation with manufacturers. -/
  consultedManufacturers : Bool
  /-- Months since the previous edition. -/
  monthsSinceLast : Nat
  /-- Portable and compact. -/
  portableCompact : Bool
  /-- Free of charge on request. -/
  freeOfCharge : Bool
  /-- Available at the point of sale. -/
  atPointOfSale : Bool
  /-- Available from a designated body in the Member State. -/
  fromDesignatedBody : Bool

/-- Art. 4: "at least an annual basis" read as an edition at most 12 months after the previous. -/
def GuideDistribution.art4Ok (g : GuideDistribution) : Bool :=
  g.consultedManufacturers && decide (g.monthsSinceLast ≤ 12) && g.portableCompact &&
    g.freeOfCharge && g.atPointOfSale && g.fromDesignatedBody

theorem paid_guide_fails (c p s d : Bool) (m : Nat) :
    (GuideDistribution.mk c m p false s d).art4Ok = false := by
  simp [GuideDistribution.art4Ok]

/-- Art. 4, last sentence: the Art. 8 authorities may cooperate in the preparation of the guide. -/
def authorityMayCooperate : Bool := true

/-- Art. 6, second subparagraph: other promotional material indicates the official data of the
    specific model "as appropriate", i.e. when the Member State so provides. -/
def otherMaterialMustShow (nationalProvision : Bool) : Bool := nationalProvision

/-- Art. 7: a non-compliant mark is prohibited only if it might cause confusion. -/
def art7Prohibited (nonCompliant mightConfuse : Bool) : Bool := nonCompliant && mightConfuse

theorem art7_needs_confusion : art7Prohibited true false = false := rfl

/-- Art. 8: the Member State notifies the Commission of at least one competent authority. -/
def art8Ok (notifiedAuthorities : List String) : Bool := !notifiedAuthorities.isEmpty

/-- Art. 11: penalties are effective, proportionate and dissuasive. -/
def art11Ok (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

end EuLaw.Climate.CarLabelling
