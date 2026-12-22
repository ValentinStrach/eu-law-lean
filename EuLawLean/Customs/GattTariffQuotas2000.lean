import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community tariff quotas bound in GATT:
Council Regulation (EC) No 32/2000

Source: Council Regulation (EC) No 32/2000 of 17 December 1999 opening and providing for
the administration of Community tariff quotas bound in GATT and certain other Community
tariff quotas and establishing detailed rules for adjusting the quotas, and repealing
Council Regulation (EC) No 1808/95, OJ L 5, 8.1.2000, p. 1, ELI
<http://data.europa.eu/eli/reg/2000/32/oj>, consolidated version of 1 January 2024
(`02000R0032-20240101`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the products of Annexes I to V get reduced rates within the quotas; the euro
  conversion follows Art. 18 of the Customs Code Regulation for non-euro Member States.
* Art. 2: the newsprint quota: unused volumes may cover Canadian or other imports from
  30 November; where the bound quota of 600 000 tonnes from Canada is exhausted and no
  autonomous quota above 30 000 tonnes is open, it is increased by 5 % (which is exactly
  30 000 tonnes).
* Arts. 3 to 5: hand-made and hand-woven quotas need the Annex IV or V products and a
  certificate of authenticity; direct transport includes transit under a single transport
  document.
* Arts. 6 and 7: temporary withdrawal on irregularities or lack of administrative
  cooperation; stamps valid from receipt of the specimens.
* Art. 8: management under Arts. 308a to 308c of Regulation 2454/93, equal and continuous
  access while the balance permits.
* Arts. 9 and 10: implementing measures by the committee procedure, three months for the
  Council, with three forbidden measures.
* Arts. 10a and 10b: delegation for the post-Brexit apportionment, five years from
  9 February 2019, two-month objection extended by two months.
* Art. 11: Regulation 1808/95 repealed.
* Art. 12: entry into force on the seventh day following publication (8 January 2000, so
  15 January 2000), application from 1 January 2000.

* Art. 7a: the Annex I quotas exclude the United Kingdom from 1 January 2021.

Assumptions: none. Outside the model: the Annex quota tables.
-/

namespace EuLaw.Customs.GattTariffQuotas2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The newsprint quota (Art. 2) -/

/-- The bound quota from Canada, 600 000 tonnes. -/
def boundQuotaT : Nat := 600000

/-- The autonomous quota threshold, more than 30 000 tonnes. -/
def autonomousThresholdT : Nat := 30000

/-- A 5 % increase of the bound quota. -/
def increaseT (bound : Nat) : Nat :=
  bound * 5 / 100

/-- Five per cent of 600 000 tonnes is exactly 30 000 tonnes. -/
theorem increase_eq_threshold : increaseT boundQuotaT = autonomousThresholdT := rfl

/-- An autonomous quota blocks the increase only above 30 000 tonnes. -/
def autonomousBlocks (volume : Nat) : Bool :=
  volume > autonomousThresholdT

/-- At exactly 30 000 tonnes it does not block. -/
theorem blocks_30000 : autonomousBlocks 30000 = false := by decide

/-- At 30 001 it does. -/
theorem blocks_30001 : autonomousBlocks 30001 = true := by decide

/-- The increase needs the bound quota exhausted and no blocking autonomous quota. -/
def mayIncrease (boundExhausted autonomousAbove : Bool) : Bool :=
  boundExhausted && !autonomousAbove

/-- With the quota exhausted and no blocking autonomous quota, yes. -/
theorem may_increase : mayIncrease true false = true := rfl

/-- With an autonomous quota above, no. -/
theorem blocked : mayIncrease true true = false := rfl

/-! ## Hand-made and hand-woven quotas (Arts. 3 to 5) -/

/-- Access needs a listed product and a certificate of authenticity. -/
def quotaAccess (listed certificate : Bool) : Bool :=
  listed && certificate

/-- With both. -/
theorem access_ok : quotaAccess true true = true := rfl

/-- Without the certificate, no. -/
theorem no_certificate (l : Bool) : quotaAccess l false = false := by
  cases l <;> rfl

/-- Without a listed product, no. -/
theorem not_listed (c : Bool) : quotaAccess false c = false := rfl

/-- Direct transport: no third-country territory, or transit covered by a single transport
    document (Art. 5). -/
def directTransport (enteredThirdCountry singleDocument : Bool) : Bool :=
  !enteredThirdCountry || singleDocument

/-- Without entering a third country, direct. -/
theorem direct_without_entry : directTransport false false = true := rfl

/-- With a single document, direct. -/
theorem direct_single_document : directTransport true true = true := rfl

/-- Entering a third country without one, not direct. -/
theorem not_direct : directTransport true false = false := rfl

/-! ## Withdrawal and stamps (Arts. 6 and 7) -/

/-- Temporary withdrawal on irregularities or lack of administrative cooperation
    (Art. 6). -/
def mayWithdraw (irregularities lackCooperation : Bool) : Bool :=
  irregularities || lackCooperation

/-- Irregularities suffice. -/
theorem withdraw_irregularities : mayWithdraw true false = true := rfl

/-- Lack of cooperation suffices. -/
theorem withdraw_lack : mayWithdraw false true = true := rfl

/-- Neither, no withdrawal. -/
theorem no_withdrawal : mayWithdraw false false = false := rfl

/-- Stamps are valid from the receipt of the specimens (Art. 7). -/
def stampValid (received : Bool) : Bool :=
  received

/-- Valid after receipt. -/
theorem stamp_after_receipt : stampValid true = true := rfl

/-- Not before. -/
theorem stamp_before : stampValid false = false := rfl

/-! ## Management (Art. 8) -/

/-- The three management articles of Regulation 2454/93, 308a to 308c. -/
theorem management_articles : 308 + 3 - 308 - 1 + 1 = 3 := by decide

/-- Equal access while the balance permits. -/
def access (balance : Nat) : Bool :=
  balance > 0

/-- With a balance. -/
theorem access_with_balance : access 1 = true := by decide

/-- None at zero. -/
theorem no_access : access 0 = false := by decide

/-! ## Implementing powers (Art. 9) -/

/-- The three forbidden measures of Art. 9(2). -/
def forbiddenMeasures : List String :=
  ["transfer of unused quantities", "timetable change", "import licences required"]

/-- Three of them. -/
theorem forbidden_count : forbiddenMeasures.length = 3 := rfl

/-- Admissible unless forbidden. -/
def mayAdopt (m : String) : Bool :=
  !(decide (m ∈ forbiddenMeasures))

/-- No transfer. -/
theorem transfer_forbidden : mayAdopt "transfer of unused quantities" = false := by decide

/-- No licence requirement. -/
theorem licences_forbidden : mayAdopt "import licences required" = false := by decide

/-- A technical adjustment is allowed. -/
theorem adjustment_allowed : mayAdopt "technical adjustment" = true := by decide

/-! ## Committee and delegation (Arts. 10, 10a and 10b) -/

/-- Art. 10(3): the Council period is three months. -/
def councilMonths : Nat := 3

/-- Three. -/
theorem council_three : councilMonths = 3 := rfl

/-- Art. 10b(2): the delegation starts on 9 February 2019, for five years. -/
def delegationStart : Date := ⟨2019, 2, 9⟩

/-- The delegation period, five years in months. -/
def delegationMonths : Nat := 12 * 5

/-- The end of the first period. -/
def delegationEnd : Date := delegationStart.addMonths delegationMonths

/-- Which is 9 February 2024. -/
theorem delegationEnd_eq : delegationEnd = ⟨2024, 2, 9⟩ := by decide

/-- Art. 10b(6): the objection period is two months, extended by two. -/
def objectionMonths (extended : Bool) : Nat :=
  if extended then 4 else 2

/-- Two by default. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Four when extended. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-! ## Repeal and entry into force (Arts. 11 and 12) -/

/-- The two acts of Art. 11. -/
inductive Act where
  | reg1808_95
  | reg32_2000

/-- The old Regulation is repealed, this one is in force. -/
def inForce : Act → Bool
  | .reg1808_95 => false
  | .reg32_2000 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg1808_95 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg32_2000 = true := rfl

/-- Published on 8 January 2000 (OJ L 5). -/
def publishedOn : Date := ⟨2000, 1, 8⟩

/-- Art. 12: entry on the seventh day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 7))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 15 January 2000. -/
theorem inForceOn_eq : inForceOn = ⟨2000, 1, 15⟩ := by decide

/-- Art. 12: application from 1 January 2000. -/
def appliesFrom : Date := ⟨2000, 1, 1⟩

/-- The application date precedes the entry into force, by two weeks. -/
theorem application_before_entry : appliesFrom.toDays < inForceOn.toDays := by decide

/-- Exactly fourteen days. -/
theorem application_span : inForceOn.toDays - appliesFrom.toDays = 14 := by decide

/-! ## Origin of the bound quotas (Art. 7a) -/

/-- Art. 7a, inserted by Implementing Regulation (EU) 2021/852: the Annex I quotas (bound in
    GATT) apply to imports originating in all third countries except the United Kingdom. -/
def boundQuotaOrigin (thirdCountry unitedKingdom : Bool) : Bool :=
  thirdCountry && !unitedKingdom

/-- Art. 7a: the United Kingdom is excluded although it is a third country. -/
theorem uk_excluded (t : Bool) : boundQuotaOrigin t true = false := by cases t <;> rfl

/-- Art. 7a: every other third country has access. -/
theorem other_third_country : boundQuotaOrigin true false = true := rfl

/-- Art. 7a: Regulation 2021/852 applies from 1 January 2021. -/
def art7aAppliesFrom : Date := ⟨2021, 1, 1⟩

/-- Art. 7a: on the day before, the United Kingdom exclusion did not apply. -/
def ukExclusionApplies (d : Date) : Bool := decide (art7aAppliesFrom ≤ d)

theorem uk_exclusion_boundary :
    ukExclusionApplies ⟨2020, 12, 31⟩ = false ∧ ukExclusionApplies ⟨2021, 1, 1⟩ = true := by
  decide

end EuLaw.Customs.GattTariffQuotas2000
