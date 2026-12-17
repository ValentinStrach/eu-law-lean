import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities in the Mediterranean and Black Sea for 2022: Regulation (EU) 2022/110

Source: Council Regulation (EU) 2022/110 fixing for 2022 the fishing opportunities for certain
fish stocks and groups of fish stocks applicable in the Mediterranean and Black Seas, OJ L 21,
31.1.2022, p. 1, CELEX 32022R0110, ELI
<https://eur-lex.europa.eu/eli/reg/2022/110/oj>, consolidated version 02022R0110-20220131,
retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1 and Art. 2: the 2022 opportunities for the Mediterranean and Black Seas, for the
  listed stocks, and for recreational fisheries where referred to.
* Art. 4: the GFCM geographical subareas of the Mediterranean (1 to 27), the western
  Mediterranean (1, 2, 5 to 11), the Adriatic (17, 18), the Strait of Sicily (12 to 16), the
  Ionian (19 to 21), the Levant (24 to 27), the Alboran Sea (1 to 3) and the Black Sea (29).
* Art. 5: the three-month consecutive closure for European eel, set by each Member State and
  communicated by 31 January 2022 at the latest; the catches within the national management
  plans.
* Art. 6: red coral, with the Annex I limits, no transhipment at sea, and recreational catch
  prohibited.
* Art. 7: common dolphinfish with fish aggregating devices, and the Annex II vessel number.
* Art. 8: the western Mediterranean demersal stocks, with the Annex III effort and catch
  limits, the Art. 17 allocation criteria of Regulation 1380/2013 and five mechanisms left
  intact.
* Art. 9 to Art. 11: data transmission and the Adriatic small pelagics and demersal stocks.
* Art. 12 and Art. 13: data codes, and the bottom trawl vessel cap in the Ionian Sea, the
  Levant Sea and the Strait of Sicily (Annex V).
* Art. 14: Alboran blackspot seabream, by longlines and handlines (Annex VI).
* Art. 15 to Art. 18: Black Sea sprat and turbot, the 180 fishing days per year for turbot and
  the closure from 15 April to 15 June.
* Art. 19: the Black Sea allocation without prejudice to three mechanisms, with the
  year-to-year flexibility.
* Art. 20 and Art. 21: data codes, entry into force on the day following publication and
  application from 1 January 2022.

Assumptions:
* The quotas are parameters (the Annexes are not reproduced).
* The zones are lists of GSA numbers.
* Dates are calendar days.

Not modelled: the quota tables of Annexes I to VII.
-/

namespace EuLaw.Fisheries.Mediterranean2022

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 4: the fishing zones -/

/-- Art. 4(b): the Mediterranean Sea, GSAs 1 to 27. -/
def mediterranean : List Nat := (List.range 27).map (· + 1)

/-- Art. 4(c): the western Mediterranean Sea. -/
def westernMediterranean : List Nat := [1, 2, 5, 6, 7, 8, 9, 10, 11]

/-- Art. 4(d): the Adriatic Sea. -/
def adriatic : List Nat := [17, 18]

/-- Art. 4(e): the Strait of Sicily. -/
def straitOfSicily : List Nat := [12, 13, 14, 15, 16]

/-- Art. 4(f): the Ionian Sea. -/
def ionian : List Nat := [19, 20, 21]

/-- Art. 4(g): the Levant Sea. -/
def levant : List Nat := [24, 25, 26, 27]

/-- Art. 4(h): the Alboran Sea. -/
def alboran : List Nat := [1, 2, 3]

/-- Art. 4(i): the Black Sea, GSA 29. -/
def blackSea : List Nat := [29]

/-- Art. 4: the Mediterranean has 27 subareas. -/
theorem mediterranean_count : mediterranean.length = 27 := rfl

/-- Art. 4(c): the western Mediterranean has nine. -/
theorem western_count : westernMediterranean.length = 9 := rfl

/-- Art. 4(e): Sicily has five. -/
theorem sicily_count : straitOfSicily.length = 5 := rfl

/-- A list is contained in another. -/
def subset (a b : List Nat) : Bool := a.all (fun x => b.contains x)

/-- Art. 4: the Black Sea is not in the Mediterranean. -/
theorem black_sea_outside : subset blackSea mediterranean = false := by decide

/-- Art. 4: GSA 3 is in the Alboran Sea but not in the western Mediterranean. -/
theorem gsa3_only_alboran : 3 ∈ alboran ∧ 3 ∉ westernMediterranean := by decide

/-- Art. 4: the Adriatic is part of the Mediterranean. -/
theorem adriatic_within : subset adriatic mediterranean = true := by decide

/-! ## Art. 5: European eel -/

/-- Art. 5(2): the closure lasts three consecutive months. -/
def eelClosureMonths : Nat := 3

/-- Art. 5(2): the closure is at least three months. -/
def closureLongEnough (months : Nat) : Bool := decide (eelClosureMonths ≤ months)

/-- Art. 5(2): two months are not enough. -/
theorem two_months_not_enough : closureLongEnough 2 = false := rfl

/-- Art. 5(2): three months are enough. -/
theorem three_months : closureLongEnough 3 = true := rfl

/-- Art. 5(2): the communication deadline, 31 January 2022. -/
def eelCommunicationDeadline : Date := ⟨2022, 1, 31⟩

/-- Art. 5(2): the communication must precede the closure. -/
def communicatedBefore (closureStart : Date) : Bool :=
  decide (eelCommunicationDeadline.toDays ≤ closureStart.toDays)

/-- Art. 5(2): a closure starting in February is preceded by the communication. -/
theorem february_closure : communicatedBefore ⟨2022, 2, 1⟩ = true := rfl

/-- Art. 5(2): one starting in January is not. -/
theorem january_closure : communicatedBefore ⟨2022, 1, 15⟩ = false := rfl

/-! ## Arts. 6 and 7: red coral and dolphinfish -/

/-- Art. 6(3): no transhipment of red coral at sea. -/
def transhipmentAllowed (atSea : Bool) : Bool := !atSea

/-- Art. 6(4): recreational catch prohibited. -/
def recreationalAllowed (recreational : Bool) : Bool := !recreational

/-- Art. 6: no recreational catch. -/
theorem no_recreational_coral : recreationalAllowed true = false := rfl

/-- Art. 7: the dolphinfish fishing uses fish aggregating devices. -/
def usesFad (fad : Bool) : Bool := fad

/-- Art. 7: no FAD, no fishing covered by the article. -/
theorem fad_required : usesFad false = false := rfl

/-! ## Art. 8: western Mediterranean -/

/-- Art. 8(4)(b): the five mechanisms left intact by the allocation. -/
def allocationMechanisms : List String :=
  ["exchanges", "deductions and reallocations", "additional landings",
    "withheld and transferred quantities", "deductions for infringements"]

/-- Art. 8(4)(b): five mechanisms. -/
theorem mechanism_count : allocationMechanisms.length = 5 := rfl

/-- Art. 8(4)(a): allocation follows the Art. 17 criteria (environmental, social, economic). -/
def allocationCriteria (environmental social economic : Bool) : Bool :=
  environmental || social || economic

/-- Art. 8(4)(a): at least one criterion. -/
theorem one_criterion : allocationCriteria false false false = false := rfl

/-! ## Arts. 13 and 14: other Mediterranean areas -/

/-- Art. 13(2): the bottom trawl cap. -/
def trawlCapPositive (cap : Nat) : Bool := decide (0 < cap)

/-- Art. 13(2): a positive cap is valid. -/
theorem cap_positive : trawlCapPositive 1 = true := rfl

/-- Art. 14(1): the Alboran article covers longlines and handlines only. -/
def gearCovered (longline handline trawl : Bool) : Bool :=
  (longline || handline) && !trawl

/-- Art. 14(1): longlines are covered. -/
theorem longline_covered : gearCovered true false false = true := rfl

/-- Art. 14(1): trawls are not. -/
theorem trawl_not_covered : gearCovered false false true = false := rfl

/-! ## Arts. 17 to 19: Black Sea -/

/-- Art. 17: at most 180 fishing days per year for turbot. -/
def turbotDaysOk (days : Nat) : Bool := decide (days ≤ 180)

/-- Art. 17: 180 days are allowed. -/
theorem days_180 : turbotDaysOk 180 = true := rfl

/-- Art. 17: 181 are not. -/
theorem days_181 : turbotDaysOk 181 = false := rfl

/-- Art. 18: the turbot closure, 15 April to 15 June. -/
theorem turbot_closure :
    (⟨2022, 4, 15⟩ : Date).toDays < (⟨2022, 6, 15⟩ : Date).toDays := by decide

/-- Art. 19(1): the three mechanisms for the Black Sea. -/
def blackSeaMechanisms : List String := ["exchanges", "deductions and reallocations", "deductions"]

/-- Art. 19(1): three mechanisms. -/
theorem black_sea_mechanism_count : blackSeaMechanisms.length = 3 := rfl

/-! ## Art. 21: entry into force and application -/

/-- Publication in the Official Journal (OJ L 21, 31.1.2022, p. 1). -/
def published : Date := ⟨2022, 1, 31⟩

/-- Art. 21: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 21: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 21: entry into force on 1 February 2022. -/
theorem inForce_day : inForce.toDays = (⟨2022, 2, 1⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 21: the date of application, 1 January 2022. -/
def appliesFrom : Date := ⟨2022, 1, 1⟩

/-- Art. 21: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 21: application lasts the whole year, to 31 December 2022. -/
def appliesUntil : Date := ⟨2022, 12, 31⟩

/-- Art. 21: the application period is ordered. -/
theorem period_ordered : appliesFrom.toDays < appliesUntil.toDays := by decide

/-! ## Arts. 1 to 3, 9 to 12, 15, 16 and 20 -/

/-- Art. 1: fishing opportunities fixed for 2022. -/
def year : Nat := 2022

/-- Art. 2(1): the sea areas of the scope, by point. -/
inductive Area where
  | mediterranean
  | westernMediterranean
  | adriaticSmallPelagic
  | adriaticDemersal
  | sicilyIonianLevant
  | alboranSea
  | blackSea
  deriving DecidableEq, Repr

/-- Art. 2(1): the stocks covered in each area. -/
def stocks : Area → List String
  | .mediterranean => ["European eel", "red coral", "common dolphinfish"]
  | .westernMediterranean => ["blue and red shrimp", "deep-water rose shrimp", "giant red shrimp",
      "European hake", "Norway lobster", "red mullet"]
  | .adriaticSmallPelagic => ["anchovy", "sardine"]
  | .adriaticDemersal => ["European hake", "Norway lobster", "common sole",
      "deep-water rose shrimp", "red mullet"]
  | .sicilyIonianLevant => ["giant red shrimp", "blue and red shrimp"]
  | .alboranSea => ["blackspot seabream"]
  | .blackSea => ["sprat", "turbot"]

theorem western_six : (stocks .westernMediterranean).length = 6 := rfl

/-- Art. 2(2): recreational fisheries only where expressly referred to. -/
def appliesToRecreational (expresslyReferred : Bool) : Bool := expresslyReferred

/-- Art. 3(c): TAC is landings under a landing-obligation exemption, catches otherwise. -/
inductive TacBasis where
  | landed
  | caught
  deriving DecidableEq, Repr

def tacBasis (landingObligationExempt : Bool) : TacBasis :=
  if landingObligationExempt then .landed else .caught

/-- Art. 3(e), (f): an analytical quota is a Union autonomous quota with an analytical assessment. -/
def isAnalyticalQuota (autonomousQuota hasAnalyticalAssessment : Bool) : Bool :=
  autonomousQuota && hasAnalyticalAssessment

/-- Art. 3(h): a FAD is anchored and floating. -/
def isFad (anchored floating : Bool) : Bool := anchored && floating

/-- Arts. 9, 12 and 20: data are sent with the codes of the Annex of each chapter. -/
def codesAnnex : Area → Option String
  | .westernMediterranean => some "Annex III"
  | .adriaticSmallPelagic => some "Annex IV"
  | .adriaticDemersal => some "Annex IV"
  | .blackSea => some "Annex VII"
  | _ => none

/-- Art. 10(2), (3) and Art. 11(2): catch, effort and capacity limits in Annex IV. -/
def withinAnnexLimit (value limit : Nat) : Bool := decide (value ≤ limit)

/-- Art. 11(3): fishing days moved across effort groups of the same area or gear need a
scientifically supported national conversion factor. -/
def transferAllowed (sameAreaOrGear scientificConversionFactor : Bool) : Bool :=
  sameAreaOrGear && scientificConversionFactor

/-- Art. 11(4): effort managed under Arts. 26 to 35 of Regulation 1224/2009. -/
def controlArticles : List Nat := (List.range 10).map (· + 26)

theorem control_articles_ends : controlArticles.head? = some 26 ∧ controlArticles.getLast? = some 35 := by
  decide

/-- Arts. 15 and 16: sprat has a Union autonomous quota, turbot a TAC (Annex VII). -/
inductive BlackSeaLimit where
  | autonomousQuota
  | tac
  deriving DecidableEq, Repr

def blackSeaLimit : String → Option BlackSeaLimit
  | "sprat" => some .autonomousQuota
  | "turbot" => some .tac
  | _ => none

theorem sprat_autonomous : blackSeaLimit "sprat" = some .autonomousQuota := rfl
theorem turbot_tac : blackSeaLimit "turbot" = some .tac := rfl

end EuLaw.Fisheries.Mediterranean2022
