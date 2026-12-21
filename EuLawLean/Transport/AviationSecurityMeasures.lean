import EuLawLean.Institutions.OfficialJournal

/-!
# Supplementary civil aviation security measures

Commission Regulation (EC) No 272/2009 of 2 April 2009 supplementing the common basic standards
on civil aviation security laid down in the Annex to Regulation (EC) No 300/2008 of the
European Parliament and of the Council (OJ L 91, 3.4.2009, p. 7), consolidated
02009R0272-20130321 with Regulations 297/2010, 720/2011, 1141/2011 and 245/2013.
ELI: https://eur-lex.europa.eu/eli/reg/2009/272/oj

Checked figures and rules:
* Art. 1: eleven supplementary measures, (a) screening methods, (b) prohibited articles,
  (c) grounds for airside access, (d) examination of vehicles, aircraft security checks and
  searches, (e) equivalence of third-country standards, (f) cargo and mail with the approval of
  regulated agents, known consignors and account consignors, (g) air carrier mail and materials,
  (h) in-flight and airport supplies with the approval of regulated and known suppliers,
  (i) critical parts of security restricted areas, (j) recruitment and training of security
  staff, (k) special security procedures and exemptions, laid down in parts A to K of the
  Annex respectively.
* Art. 2(2): in-flight supplies are the items intended for use, consumption or purchase during
  a flight, other than cabin baggage, items carried by persons other than passengers, and air
  carrier mail and materials. Art. 2(3) to (5): a regulated in-flight supplier delivers
  directly to aircraft, a known in-flight supplier only to air carriers or regulated suppliers,
  a known airport supplier into security restricted areas.
* Art. 3: entry into force on the twentieth day following publication (23 April 2009 for the
  OJ of 3 April 2009); application from the date of the implementing rules, at the latest
  29 April 2010.

Assumptions:
* The Annex parts are represented by their letters, and the definitive supply definitions of
  Art. 2(1) and (2) are represented by the excluded item kinds and the supplier category.

Not modelled: the detailed technical content of parts A to K of the Annex.
-/

namespace EuLaw.Transport.AviationSecurityMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: purposes and Annex parts -/

/-- The eleven purposes of Art. 1, in its order. -/
inductive Purpose where
  | screeningMethods
  | prohibitedArticles
  | airsideAccess
  | vehicleExamination
  | thirdCountryEquivalence
  | cargoAndMail
  | airCarrierMail
  | supplies
  | criticalParts
  | staffRecruitment
  | specialProcedures
  deriving DecidableEq, Repr

/-- Art. 1: the Annex part implementing each purpose, A to K. -/
def annexPart : Purpose → Char
  | .screeningMethods => 'A'
  | .prohibitedArticles => 'B'
  | .airsideAccess => 'C'
  | .vehicleExamination => 'D'
  | .thirdCountryEquivalence => 'E'
  | .cargoAndMail => 'F'
  | .airCarrierMail => 'G'
  | .supplies => 'H'
  | .criticalParts => 'I'
  | .staffRecruitment => 'J'
  | .specialProcedures => 'K'

/-- The eleven purposes in the order of Art. 1. -/
def purposes : List Purpose :=
  [.screeningMethods, .prohibitedArticles, .airsideAccess, .vehicleExamination,
   .thirdCountryEquivalence, .cargoAndMail, .airCarrierMail, .supplies, .criticalParts,
   .staffRecruitment, .specialProcedures]

/-- Art. 1: eleven purposes. -/
theorem purpose_count : purposes.length = 11 := rfl

/-- Art. 1: the eleven purposes map to eleven different parts of the Annex. -/
theorem parts_distinct : (purposes.map annexPart).eraseDups.length = 11 := by decide

/-- Art. 1: the parts run from A to K. -/
theorem first_and_last_parts : annexPart .screeningMethods = 'A' ∧
    annexPart .specialProcedures = 'K' := ⟨rfl, rfl⟩

/-! ## Art. 2: supplies and suppliers -/

/-- The kinds of item distinguished by Art. 2(2). -/
inductive ItemKind where
  | cabinBaggage
  | nonPassengerItem
  | airCarrierMail
  | intendedSupply
  deriving DecidableEq, Repr

/-- Art. 2(2): an item is an in-flight supply only if it is none of the three excluded kinds.
    -/
def isInFlightSupply : ItemKind → Bool
  | .intendedSupply => true
  | _ => false

/-- Art. 2(2): cabin baggage is not an in-flight supply. -/
theorem cabin_baggage_excluded : isInFlightSupply .cabinBaggage = false := rfl

/-- Art. 2(2): items carried by persons other than passengers are excluded. -/
theorem non_passenger_items_excluded : isInFlightSupply .nonPassengerItem = false := rfl

/-- Art. 2(2): air carrier mail and materials are excluded. -/
theorem air_carrier_mail_excluded : isInFlightSupply .airCarrierMail = false := rfl

/-- Art. 2(2): the intended supplies themselves are in-flight supplies. -/
theorem intended_supply_included : isInFlightSupply .intendedSupply = true := rfl

/-- The three supplier categories of Art. 2(3) to (5). -/
inductive Supplier where
  | regulatedInFlight
  | knownInFlight
  | knownAirport
  deriving DecidableEq, Repr

/-- Art. 2(3): only the regulated supplier of in-flight supplies delivers directly to
    aircraft. -/
def mayDeliverToAircraft : Supplier → Bool
  | .regulatedInFlight => true
  | .knownInFlight => false
  | .knownAirport => false

/-- Art. 2(4): a known supplier of in-flight supplies delivers to an air carrier or a regulated
    supplier. -/
def mayDeliverToAirCarrier : Supplier → Bool
  | .regulatedInFlight => true
  | .knownInFlight => true
  | .knownAirport => false

/-- Art. 2(5): a known supplier of airport supplies delivers into security restricted areas. -/
def mayDeliverToRestrictedArea : Supplier → Bool
  | .regulatedInFlight => false
  | .knownInFlight => false
  | .knownAirport => true

/-- Art. 2: only the regulated in-flight supplier reaches the aircraft directly. -/
theorem only_regulated_to_aircraft (s : Supplier) (h : mayDeliverToAircraft s = true) :
    s = .regulatedInFlight := by
  cases s
  · rfl
  · cases h
  · cases h

/-- Art. 2(4): the known in-flight supplier does not reach the aircraft directly. -/
theorem known_in_flight_not_to_aircraft : mayDeliverToAircraft .knownInFlight = false := rfl

/-- Art. 2(5): the airport supplier reaches the restricted area but neither aircraft nor air
    carrier. -/
theorem airport_supplier_limits :
    mayDeliverToRestrictedArea .knownAirport = true ∧
      mayDeliverToAircraft .knownAirport = false ∧
        mayDeliverToAirCarrier .knownAirport = false := ⟨rfl, rfl, rfl⟩

/-- Art. 2: the known in-flight supplier reaches the air carrier but not the aircraft. -/
theorem known_in_flight_limits :
    mayDeliverToAirCarrier .knownInFlight = true ∧
      mayDeliverToAircraft .knownInFlight = false := ⟨rfl, rfl⟩

/-! ## Art. 3: entry into force and application -/

/-- Art. 3: publication on 3 April 2009 (OJ L 91). -/
def published : Date := ⟨2009, 4, 3⟩

/-- Art. 3: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 3: 23 April 2009. -/
theorem entry_eq : entryDate = ⟨2009, 4, 23⟩ := by decide

/-- Art. 3: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 3: the latest date of application, 29 April 2010. -/
def latestApplication : Date := ⟨2010, 4, 29⟩

/-- Art. 3: the application date is the one specified in the implementing rules, at the latest
    `latestApplication`. -/
def applicationDate (specified : Date) : Date :=
  Date.ofDays (min specified.toDays latestApplication.toDays)

/-- Art. 3: the application date never passes 29 April 2010. -/
theorem applicationDate_le_latest (specified : Date) :
    (applicationDate specified).toDays ≤ latestApplication.toDays := by
  simp [applicationDate, Nat.min_le_right]

/-- Art. 3: the application date never passes the date of the implementing rules. -/
theorem applicationDate_le_specified (specified : Date) :
    (applicationDate specified).toDays ≤ specified.toDays := by
  simp [applicationDate, Nat.min_le_left]

/-- Art. 3: the latest application date comes after entry into force. -/
theorem latest_after_entry : entryDate.toDays < latestApplication.toDays := by decide

end EuLaw.Transport.AviationSecurityMeasures
