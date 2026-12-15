import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for fishery products into the Canary Islands:
Regulation (EU) 2020/1785

Source: Council Regulation (EU) 2020/1785 of 16 November 2020 opening and providing for the
administration of autonomous Union tariff quotas for imports of certain fishery products
into the Canary Islands from 2021 to 2027, OJ L 403, 1.12.2020, p. 1, ELI
<http://data.europa.eu/eli/reg/2020/1785/oj>, original text (never consolidated), retrieved
from CELLAR. Adopted under Art. 349 TFEU.

Checked figures and rules:
* Art. 1(1): from 1 January 2021 to 31 December 2027, the Common Customs Tariff duties on
  imports into the Canary Islands of the fishery products of the Annex are suspended in
  full for the quantities of the Annex.
* Art. 1(2): the suspension is granted exclusively for products intended for the Canary
  Islands' domestic market, and applies only to products unloaded from ship or aircraft
  before the customs declaration for release into free circulation is submitted.
* Art. 2: the quotas are managed in accordance with Articles 49 to 54 of Implementing
  Regulation (EU) 2015/2447.
* Art. 3: the Spanish authorities submit a report by 30 June 2026; the Commission examines
  the impact and submits any relevant proposals for the period after 2027.
* Art. 4(1): on reasons to believe the suspensions have led to a deflection of trade, the
  Commission may adopt implementing acts temporarily withdrawing the suspension for not
  longer than 12 months, under the examination procedure; the duties of the products
  concerned are secured by a guarantee and their release is conditional on the guarantee.
* Art. 4(2) and (3): within that period the Council adopts a final decision under Art. 349
  TFEU to maintain or definitively withdraw the suspension; a definitive withdrawal
  collects the amounts secured, and absent a definitive decision within the 12 months the
  guarantees are released.
* Art. 5: the Commission is assisted by the Customs Code Committee of Art. 285 of
  Regulation 952/2013, under the examination procedure of Art. 5 of Regulation 182/2011.
* Art. 6: the Commission and the customs authorities cooperate closely.
* Art. 7: entry into force on the third day following publication (OJ of 1 December 2020,
  so 4 December 2020); application from 1 January 2021 to 31 December 2027.
* Annex: two quota Orders, 09.2997 (headings 0303 and 0304: frozen fish and fish fillets,
  15 000 tonnes at 0 %) and 09.2651 (headings 0306 and 0307: crustaceans and molluscs,
  15 000 tonnes at 0 %).

Assumptions: none. Not modelled: the product descriptions of the Annex beyond their CN
headings.
-/

namespace EuLaw.Customs.CanaryTrq

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The suspension (Art. 1) -/

/-- Art. 1(1): the application period, 1 January 2021 to 31 December 2027. -/
def applicationFrom : Date := ⟨2021, 1, 1⟩

/-- Art. 1(1): the end of the application period. -/
def applicationTo : Date := ⟨2027, 12, 31⟩

/-- Art. 1(1): whether a day is inside the application period. -/
def inApplicationPeriod (d : Date) : Bool :=
  decide (applicationFrom.toDays ≤ d.toDays) && decide (d.toDays ≤ applicationTo.toDays)

/-- Art. 1(1): a day in 2024 is inside. -/
theorem inside_2024 : inApplicationPeriod ⟨2024, 7, 1⟩ = true := by decide

/-- Art. 1(1): 2020 is before the period. -/
theorem outside_2020 : inApplicationPeriod ⟨2020, 12, 31⟩ = false := by decide

/-- Art. 1(1): 2028 is after the period. -/
theorem after_2027 : inApplicationPeriod ⟨2028, 1, 1⟩ = false := by decide

/-- Art. 1(2): the conditions of the suspension. -/
structure SuspConditions where
  /-- The product is one of the Annex, under an Order number. -/
  inAnnex : Bool
  /-- Intended for the Canary Islands' domestic market. -/
  domesticMarket : Bool
  /-- Unloaded from ship or aircraft before the customs declaration is submitted. -/
  unloadedBeforeDeclaration : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): the duties are suspended in full only for an Annex product for the domestic
    market unloaded before the declaration. -/
def suspendedInFull (c : SuspConditions) : Bool :=
  c.inAnnex && c.domesticMarket && c.unloadedBeforeDeclaration

/-- Art. 1(2): a qualifying import is suspended in full. -/
theorem suspended_full : suspendedInFull ⟨true, true, true⟩ = true := rfl

/-- Art. 1(2): export goods for outside the Canary Islands are not covered. -/
theorem not_suspended_beyond_domestic :
    suspendedInFull ⟨true, false, true⟩ = false := rfl

/-- Art. 1(2): products loaded onto a ship after the declaration are not covered. -/
theorem not_suspended_late :
    suspendedInFull ⟨true, true, false⟩ = false := rfl

/-! ## Management, report and deflection of trade (Arts. 2 to 4) -/

/-- Art. 2: the articles of Implementing Regulation (EU) 2015/2447 under which the quotas
    are managed. -/
def managingArticles : List String := ["49", "50", "51", "52", "53", "54"]

/-- Art. 2: six articles. -/
theorem managing_count : managingArticles.length = 6 := rfl

/-- Art. 3: the Spanish authorities report by 30 June 2026. -/
def reportDeadline : Date := ⟨2026, 6, 30⟩

/-- Art. 3: a report on the deadline is in time. -/
def reportedBy (d : Date) : Bool := decide (d.toDays ≤ reportDeadline.toDays)

/-- Art. 3: 30 June 2026 is in time. -/
theorem june_2026_in_time : reportedBy ⟨2026, 6, 30⟩ = true := by decide

/-- Art. 3: 1 July 2026 is late. -/
theorem july_2026_late : reportedBy ⟨2026, 7, 1⟩ = false := by decide

/-- Art. 3: the report precedes the end of the quotas. -/
theorem report_before_end : reportDeadline.toDays < applicationTo.toDays := by decide

/-- Art. 4(1): a temporary withdrawal lasts not longer than 12 months. -/
def withdrawalMaxMonths : Nat := 12

/-- Art. 4(1): whether a withdrawal duration is lawful. -/
def withdrawalOk (months : Nat) : Bool := decide (months ≤ withdrawalMaxMonths)

/-- Art. 4(1): 12 months is within the limit. -/
theorem twelve_months_ok : withdrawalOk 12 = true := by decide

/-- Art. 4(1): 13 months is beyond the limit. -/
theorem thirteen_months_not_ok : withdrawalOk 13 = false := by decide

/-- Art. 4(3): absent a definitive Council decision within the 12 months, the guarantees
    are released: their fate is decided by whether the Council decided in time. -/
inductive GuaranteeFate where
  /-- Art. 4(2): collected definitively on a definitive withdrawal. -/
  | collected
  /-- Art. 4(2): no longer needed when the Council maintains the suspension. -/
  | unmaintained
  /-- Art. 4(3): released absent a definitive decision within the 12 months. -/
  | released
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): the fate of the secured amounts from the Council's decision. -/
def guaranteeFate (definitiveWithdrawal inTime : Bool) : GuaranteeFate :=
  if definitiveWithdrawal && inTime then .collected
  else if inTime then .unmaintained
  else .released

/-- Art. 4(2): a definitive withdrawal within the period collects the amounts. -/
theorem collected_on_withdrawal : guaranteeFate true true = .collected := rfl

/-- Art. 4(2): a final decision to maintain leaves the suspension in place. -/
theorem unmaintained_on_maintain : guaranteeFate false true = .unmaintained := rfl

/-- Art. 4(3): silence beyond the 12 months releases the guarantees. -/
theorem released_when_late (d : Bool) : guaranteeFate d false = .released := by
  cases d <;> rfl

/-! ## Committee and cooperation (Arts. 5 and 6) -/

/-- Art. 5(1): the assisting committee is the Customs Code Committee of Art. 285 of
    Regulation 952/2013. -/
def assistingCommittee : String := "Customs Code Committee"

/-- Art. 5(2): the procedure used for the implementing acts of Art. 4(1). -/
inductive Procedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Art. 5(2): the examination procedure of Art. 5 of Regulation 182/2011 applies. -/
def art4Procedure : Procedure := .examination

/-- Art. 5(2): the procedure is examination, not advisory. -/
theorem examination_used : art4Procedure ≠ .advisory := by decide

/-! ## The Annex quotas as data -/

/-- Annex: the quota Orders as (Order number, annual tonnes, duty in basis points, CN
    headings covered). -/
def quotas : List (String × Nat × Nat × List String) :=
  [("09.2997", 15000, 0, ["0303", "0304"]),
   ("09.2651", 15000, 0, ["0306", "0307"])]

/-- Annex: two Orders. -/
theorem quota_count : quotas.length = 2 := rfl

/-- Annex: the annual volume, duty and headings of an Order number. -/
def quotaOf (order : String) : Option (Nat × Nat × List String) :=
  quotas.find? (·.1 == order) |>.map (·.2)

/-- Annex: Order 09.2997 covers frozen fish and fillets, 15 000 tonnes at 0 %. -/
theorem order_fish : quotaOf "09.2997" = some (15000, 0, ["0303", "0304"]) := rfl

/-- Annex: Order 09.2651 covers crustaceans and molluscs, 15 000 tonnes at 0 %. -/
theorem order_crustaceans : quotaOf "09.2651" = some (15000, 0, ["0306", "0307"]) := rfl

/-- Annex: an unknown Order number has no quota. -/
theorem no_quota : quotaOf "09.2998" = none := rfl

/-- Annex: the total annual volume of the two Orders, 30 000 tonnes. -/
theorem total_volume : (quotas.map (·.2.1)).sum = 30000 := rfl

/-- Annex: both Orders are duty-free: the suspension covers the whole duty. -/
theorem all_duty_free : quotas.all (·.2.2.1 == 0) = true := rfl

/-- Annex: each Order covers exactly two CN headings. -/
theorem two_headings_each : quotas.all (·.2.2.2.length == 2) = true := rfl

/-! ## Entry into force and application (Art. 7) -/

/-- Art. 7: publication in the Official Journal on 1 December 2020. -/
def published : Date := ⟨2020, 12, 1⟩

/-- Art. 7: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 7: the Regulation entered into force on 4 December 2020. -/
theorem entry_eq : entryDate = ⟨2020, 12, 4⟩ := by decide

/-- Art. 7: entry into force precedes the application period. -/
theorem entry_before_application :
    entryDate.toDays < applicationFrom.toDays := by decide

/-- Art. 7: the application period matches the period of the suspension of
    Art. 1(1). -/
theorem application_term : applicationTo = ⟨2027, 12, 31⟩ := rfl

end EuLaw.Customs.CanaryTrq
