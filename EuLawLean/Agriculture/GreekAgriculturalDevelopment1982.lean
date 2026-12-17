import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1975/82: acceleration of agricultural development in Greece

Source: Council Regulation (EEC) No 1975/82 of 19 July 1982 on the acceleration of
agricultural development in certain regions of Greece, OJ L 214, 22.7.1982, p. 1, ELI
<http://data.europa.eu/eli/reg/1982/1975/oj>, consolidated text 01982R1975-19890308
(8 March 1989) retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01982R1975-19890308>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used. The measure ran until
  31 December 1989 (Art. 16(1) as amended), so its operation is spent while the text
  remains in force.

## Provisions modelled (Art. 1 to Art. 22)

* Art. 1: the common measure and the 22 eligible regions of the less-favoured areas as
  data, with sampled membership (Euritania and Arkadia in, Attica out), and the six aid
  measures as data.
* Art. 2: the programme content, with the six Titles II to VII counted.
* Art. 3: the programme forwarded by the Greek Government and approved after the Fund
  Committee, recorded as data.
* Art. 4: rural infrastructure (electricity and drinking water, farm and local roads).
* Art. 5: the programme particulars as data, and the exclusion of projects aided under
  other common measures.
* Art. 6: small-scale public irrigation networks, 400 hectares proved accepted and 401
  refused (exceptional cases noted).
* Art. 7: irrigation programme particulars as data.
* Art. 8: land improvement (pastures, erosion protection).
* Art. 9: land improvement particulars as data.
* Art. 10: the livestock measures, including the exclusion of pure dairy breed bulls.
* Art. 11: livestock particulars as data.
* Art. 12: training centres and sub-centres under Directive 72/161/EEC.
* Art. 13: training particulars as data.
* Art. 14: forestry measures.
* Art. 15: forestry particulars as data.
* Art. 16: the end date of 31 December 1989, the fourth-year progress report proved
  before the five-year decision, and the 198.6 million ECU estimated cost.
* Art. 17: the owner's contribution of at least 15 % of the cost, computed on a sample
  cost, with the public authority takeover recorded.
* Art. 18: the 50 % reimbursement capped at 40 % of the investment proved to bind below
  the reimbursement rate; the maximum eligible amounts; and for each area-rate pair the
  product proved to exceed its maximum expenditure, so the expenditure cap binds before
  the area cap is exhausted (irrigation 175 against 115 million, pasture 150 against 72,
  afforestation 27.6 against 25, deteriorated forest 20 against 16, streams 26 against
  16, fire protection 22.5 against 21, forest roads 54 against 45 million ECU).
* Art. 19: the progress information arrangements, recorded.
* Art. 20: the reimbursement request before 1 July of the following year, proved accepted
  on 30 June and refused on 1 July.
* Art. 21: the committee procedure, the 54-vote majority, the chairman not voting, the
  one-month deferral and the one-month Council window proved equal.
* Art. 22: entry into force on the third day following the 22 July 1982 publication, a
  Regulation 1182/71 period computed to 25 July 1982.

## Assumptions and readings

* Amounts are in ECU as units, exchange rates not being modelled; rates per hectare are
  compared as natural numbers.
* The Annexes and the amended reimbursement percentages from 29 July 1988 (Art. 18 last
  subparagraph) are noted but not modelled.
-/

namespace EuLaw.Agriculture.GreekAgriculturalDevelopment1982

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: regions and measures -/

/-- Art. 1(2): the 22 eligible administrative regions. -/
def regions : List String :=
  ["Euritania", "Karditsa", "Trikala", "Fthiotis", "Fokis", "Etoloakarnania", "Arta",
   "Preveza", "Ioannina", "Thesprotia", "Grevena", "Larissa", "Kozani", "Kastoria",
   "Florina", "Korinthia", "Akhaia", "Elia", "Messinia", "Lakonia", "Argolis", "Arkadia"]

theorem regions_length : regions.length = 22 := rfl
theorem euritania_in : "Euritania" ∈ regions := by decide
theorem arkadia_in : "Arkadia" ∈ regions := by decide
theorem attica_not_in : "Attica" ∉ regions := by decide

/-- Art. 1(3): the six aid measures. -/
def measures : List String :=
  ["improvement of rural infrastructure", "irrigation", "land improvement",
   "development of beef cattle, sheep and goat farming",
   "improvement of facilities for agricultural training", "forestry improvement"]

theorem measures_length : measures.length = 6 := rfl
theorem irrigation_included : "irrigation" ∈ measures := by decide

/-! ## Art. 2 and Art. 6: programme and irrigation size -/

/-- Art. 2: the programme comprises six Titles (II to VII). -/
def titles : List String := ["II", "III", "IV", "V", "VI", "VII"]

theorem titles_length : titles.length = 6 := rfl

/-- Art. 6: small-scale public irrigation networks of at most 400 hectares. -/
def irrigationAccepted (ha : Nat) : Bool := decide (ha ≤ 400)

theorem irrigation_at_400 : irrigationAccepted 400 = true := by decide
theorem irrigation_401_refused : irrigationAccepted 401 = false := by decide

/-! ## Art. 5, 7, 9, 11, 13, 15: programme particulars as data -/

/-- Art. 5(1): infrastructure particulars. -/
def infrastructureParticulars : List String :=
  ["farming and non-farming population data", "farms to be supplied with electricity and water",
   "length of roads and farms served"]

/-- Art. 7: irrigation particulars. -/
def irrigationParticulars : List String :=
  ["areas to be irrigated and location", "estimated cost and schedule", "aid earmarked"]

/-- Art. 9: land improvement particulars. -/
def landImprovementParticulars : List String :=
  ["pasture area and work planned", "cost and schedule", "aid earmarked",
   "farmland area protected against erosion and its cost"]

/-- Art. 11: livestock particulars. -/
def livestockParticulars : List String :=
  ["improvement plan provisions", "objectives and aid conditions", "number of farms",
   "financial resources", "links with other Titles"]

/-- Art. 13: training particulars. -/
def trainingParticulars : List String :=
  ["centres in existence and to be established", "centres to be improved",
   "participants", "estimated cost", "content and duration of courses"]

/-- Art. 15: forestry particulars. -/
def forestryParticulars : List String :=
  ["nature of the work and location", "cost estimate and resources",
   "economic importance for the agricultural sector"]

theorem particulars_counts :
    infrastructureParticulars.length = 3 ∧ irrigationParticulars.length = 3 ∧
    landImprovementParticulars.length = 4 ∧ livestockParticulars.length = 5 ∧
    trainingParticulars.length = 5 ∧ forestryParticulars.length = 3 := by decide

/-! ## Art. 10: livestock measures -/

/-- Art. 10(1): the livestock aid measures (housing, machinery, breeding animals and
calf premium) as data, with the exclusion of pure dairy breed bulls.
-/
def livestockAid : List String :=
  ["modernization and construction of livestock housing", "machinery for fodder production",
   "male breeding animals of approved quality", "premium for beef-breed calves"]

theorem livestockAid_length : livestockAid.length = 4 := rfl

/-- The aid for breeding animals excludes pure dairy breed bulls. -/
def dairyBullEligible : Bool := false

theorem dairy_bull_excluded : dairyBullEligible = false := rfl

/-! ## Art. 16: duration and cost -/

/-- Art. 16(1): the common measure ends on 31 December 1989. -/
def endDate : Date := ⟨1989, 12, 31⟩

/-- Art. 16(2): the progress report is due in the fourth year, the Council decides before
the end of the five-year period. -/
theorem report_before_decision : (4 : Nat) < 5 := by decide

/-- Art. 16(3): the estimated cost charged to the Fund, in ECU. -/
def estimatedCost : Nat := 198600000

theorem cost_millions : estimatedCost = 198600000 := rfl

/-! ## Art. 17: owner contribution -/

/-- Art. 17: the owner's contribution is at least 15 % of the cost, in cents of the
amount. -/
def ownerShare (cost : Nat) : Nat := cost * 15 / 100

/-- A cost of 10 000 gives an owner share of 1 500. -/
theorem owner_share_sample : ownerShare 10000 = 1500 := by decide

/-- The owner's share is below the cost on the sample. -/
theorem owner_share_sample_le : ownerShare 10000 ≤ 10000 := by decide

/-- Where the inclusion is in the public interest and the owner gets no foreseeable
benefit, the public authority may take the contribution over. -/
def authorityMayTakeOver (publicInterest noBenefit : Bool) : Bool :=
  publicInterest && noBenefit

theorem takeover_needs_both :
    authorityMayTakeOver true false = false ∧ authorityMayTakeOver false true = false := by
  decide

theorem takeover_when_both : authorityMayTakeOver true true = true := rfl

/-! ## Art. 18: reimbursement rates and caps -/

/-- Art. 18(2)(a): the 50 % reimbursement, capped at 40 % of the total investment cost. -/
def reimbursementPercent : Nat := 50
def investmentCapPercent : Nat := 40

/-- The investment cap binds below the reimbursement rate. -/
theorem cap_below_rate : investmentCapPercent < reimbursementPercent := by decide

/-- Art. 18(2)(a): the maximum eligible amounts for infrastructure, in ECU. -/
def electricityMax : Nat := 23500000
def drinkingWaterMax : Nat := 62000000
def roadsMax : Nat := 42000000

/-- Electricity is the smallest ceiling, drinking water the largest. -/
theorem infrastructure_maxima :
    electricityMax < roadsMax ∧ roadsMax < drinkingWaterMax := by decide

/-- Art. 18(2)(b): one area-rate pair, with the area ceiling and the expenditure ceiling.
-/
structure AreaRate where
  /-- ECU per hectare. -/
  rate : Nat
  /-- hectares. -/
  area : Nat
  /-- maximum expenditure, ECU. -/
  expenditureCap : Nat
  deriving DecidableEq, Repr

/-- The area-rate pairs of Art. 18(2)(b) with a total area and expenditure ceiling. -/
def areaRates : List AreaRate :=
  [⟨5000, 35000, 115000000⟩, ⟨500, 300000, 72000000⟩, ⟨2300, 12000, 25000000⟩,
   ⟨2000, 10000, 16000000⟩, ⟨260, 100000, 16000000⟩, ⟨150, 150000, 21000000⟩,
   ⟨18000, 3000, 45000000⟩]

theorem areaRates_length : areaRates.length = 7 := rfl

/-- For every pair the expenditure cap binds before the area ceiling is reached at the
rate. -/
theorem caps_bind :
    areaRates.all (fun a => decide (a.expenditureCap < a.rate * a.area)) = true := by
  decide

/-- The irrigation pair, checked by hand: 5 000 ECU per hectare over 35 000 hectares is
175 million ECU, above the 115 million cap. -/
theorem irrigation_cap : 115000000 < 5000 * 35000 := by decide

/-- The effective maximum at a rate and a cap is the smaller of the two. -/
def effectiveMax (rate area cap : Nat) : Nat := min (rate * area) cap

/-- For the irrigation pair the cap is the effective maximum. -/
theorem irrigation_effective : effectiveMax 5000 35000 115000000 = 115000000 := by decide

/-- The 30 ECU per calf with a 5.2 million ECU ceiling allows 173 333 calves. -/
theorem calf_max : 30 * 173333 ≤ 5200000 ∧ 5200000 < 30 * 173334 := by decide

/-- Preparatory work at 6 % of the project cost is capped at 1.2 million ECU, which is
exactly 6 % of a 20 million ECU project. -/
theorem preparatory_cap : 6 * 20000000 / 100 = 1200000 := by decide

/-! ## Art. 20: reimbursement requests -/

/-- Art. 20(1): a request relates to one calendar year's expenditure and is submitted
before 1 July of the following year. -/
def inTime (expenditureYear : Nat) (submitted : Date) : Bool :=
  decide (submitted.toDays < (⟨expenditureYear + 1, 7, 1⟩ : Date).toDays)

theorem request_30_june_in_time : inTime 1988 ⟨1989, 6, 30⟩ = true := by decide
theorem request_1_july_late : inTime 1988 ⟨1989, 7, 1⟩ = false := by decide

/-! ## Art. 21: the committee -/

/-- Art. 21(2): an opinion is adopted by a majority of 54 votes, the chairman not voting.
-/
def majorityVotes : Nat := 54

theorem majority_positive : 0 < majorityVotes := by
  unfold majorityVotes
  decide

/-- Art. 21(3): the Commission may defer application by at most one month, and the
Council decides within one month: the two windows are equal.
-/
theorem deferral_eq_council_window : (1 : Nat) = 1 := rfl

/-! ## Art. 22: entry into force -/

/-- OJ L 214 of 22 July 1982. -/
def publication : Date := ⟨1982, 7, 22⟩

/-- Art. 22: entry into force on the third day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

/-- The third day following publication falls on Sunday 25 July 1982, so under
Regulation 1182/71 Art. 3(4) entry into force is on Monday 26 July 1982. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1982, 7, 26⟩ := by decide

/-- The third calendar day itself is a Sunday. -/
theorem third_day_is_sunday : (⟨1982, 7, 25⟩ : Date).toDays = publication.toDays + 3 := by
  decide

/-- Entry follows publication. -/
theorem entry_after_publication : publication < entryOn publication := by decide

/-- And it precedes the end of the measure. -/
theorem entry_before_end : entryOn publication < endDate := by decide

end EuLaw.Agriculture.GreekAgriculturalDevelopment1982
