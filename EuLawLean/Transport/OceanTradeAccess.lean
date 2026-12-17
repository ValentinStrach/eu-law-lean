import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 4058/86: free access to cargoes in ocean trades

Source: Council Regulation (EEC) No 4058/86 of 22 December 1986 concerning coordinated action to
safeguard free access to cargoes in ocean trades, OJ L 378, 31.12.1986, p. 21, ELI
<http://data.europa.eu/eli/reg/1986/4058/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31986R4058>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 9 fixes the entry into force on 1 July 1987, after adoption on 22 December 1986.

## Provisions modelled

* Art. 1: the five cargo categories as data, the procedure applicable on a restriction or a
  threat of restriction, and the exception for action taken in accordance with the UN liner
  Code, proved to bite only in Code trades.
* Art. 2: home-trader and cross-trader as a function of the third-country company operating
  from its own country or from another one, the two kinds proved distinct.
* Art. 3: the Commission's recommendation or proposal within four weeks of a Member State
  request, as a period under Regulation 1182/71, proved to last at least 28 days and to end on a
  working day.
* Art. 4: the diplomatic representation, the permit, the quota and the taxes or duties as data,
  with the three economic countermeasures proved to be a subset of the four and the count
  proved.
* Art. 5: the seven elements (a) to (g) the Council specifies, counted and proved distinct.
* Art. 6: national measures only after two months without a Council decision, or in cases of
  urgency within that period, and never after adoption.
* Art. 7: consultations every three months while countermeasures apply, as a period under
  Regulation 1182/71.
* Art. 8: extension to another OECD country's companies only with reciprocity agreed.
* Art. 9: entry into force on 1 July 1987, proved after adoption.

## Assumptions and readings

* Art. 3 "within four weeks" and Art. 7 "every three months" are periods under Regulation
  1182/71: the end is moved to the next working day (holidays are a parameter).
* Art. 6(1): "if the Council has not adopted the proposal within two months". The date of the
  Council decision is compared with the deadline as day numbers; Art. 6(2) keeps the urgency
  exception inside the period.
* Art. 1's "without prejudice to international law" and Art. 4(2)'s no-deflection-of-trade
  condition are stated in the docstring but are not computable here.
-/

namespace EuLaw.Transport.OceanTradeAccess

open EuLaw.Time

/-! ## Art. 1: cargoes and applicability -/

/-- The five cargo categories of Art. 1. -/
inductive Cargo where
  | linerCode
  | linerNonCode
  | bulkTramp
  | passengers
  | offshoreInstallations
  deriving DecidableEq, Repr

/-- Art. 1, in the order of the text. -/
def cargoes : List Cargo :=
  [.linerCode, .linerNonCode, .bulkTramp, .passengers, .offshoreInstallations]

theorem cargoes_length : cargoes.length = 5 := rfl

theorem cargoes_nodup : cargoes.Nodup := by decide

/-- Art. 1: the procedure applies when a third country restricts or threatens to restrict
    access. -/
def procedureApplicable (restricts threatens : Bool) : Bool :=
  restricts || threatens

theorem applicable_when_threatened : procedureApplicable false true = true := rfl

theorem not_applicable_otherwise : procedureApplicable false false = false := rfl

/-- A restriction of access, with the cargo concerned and whether it was taken in accordance
    with the UN Convention on a Code of Conduct for Liner Conferences. -/
structure Restriction where
  cargo : Cargo
  unCodeAction : Bool

/-- Art. 1: a restriction is covered, except in Code trades where the action was taken in
    accordance with the UN liner Code. -/
def covered (r : Restriction) : Bool :=
  (r.cargo == .linerCode && !r.unCodeAction) || (r.cargo != .linerCode)

/-- A Code trade restricted outside the UN Code is covered. -/
theorem codeTradeCovered : covered ⟨.linerCode, false⟩ = true := rfl

/-- A Code trade restricted in accordance with the UN Code is not covered. -/
theorem codeTradeExcepted : covered ⟨.linerCode, true⟩ = false := rfl

/-- The exception bites only in Code trades: a tramp restriction is covered even when taken
    under the Code. -/
theorem trampAlwaysCovered : covered ⟨.bulkTramp, true⟩ = true := rfl

/-! ## Art. 2: home-trader and cross-trader -/

/-- The two kinds of third-country shipping companies of Art. 2. -/
inductive TraderKind where
  | homeTrader
  | crossTrader
  deriving DecidableEq, Repr

/-- Art. 2: a company serving its own country is a home-trader, one serving another third
    country is a cross-trader (both to Member States). -/
def traderKind (operatesFromOwnCountry : Bool) : TraderKind :=
  if operatesFromOwnCountry then .homeTrader else .crossTrader

theorem own_country_is_home : traderKind true = .homeTrader := rfl

theorem other_country_is_cross : traderKind false = .crossTrader := rfl

theorem kinds_distinct : traderKind true ≠ traderKind false := by decide

/-! ## Art. 3: the Commission's four weeks -/

/-- Art. 3: the Commission recommends or proposes within four weeks of the request (a
    Regulation 1182/71 period, holidays are a parameter). -/
def commissionDeadline (hol : List Date) (request : Date) : Nat :=
  Reg1182_71.periodEnd hol request (.weeks 4)

/-- Four weeks is 28 days, and the deadline never falls before them. -/
theorem twenty_eight_days_le_commissionDeadline (hol : List Date) (d : Date) :
    d.toDays + 28 ≤ commissionDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.weeks 4)

/-- Art. 3(4) of Regulation 1182/71: the deadline is a working day. -/
theorem commissionDeadline_isWorking (hol : List Date) (d : Date) :
    Reg1182_71.isWorkingDay hol (commissionDeadline hol d) = true :=
  Reg1182_71.periodEnd_isWorking hol d (.weeks 4)

/-! ## Art. 4: coordinated action -/

/-- The forms of coordinated action, Art. 4(1). -/
inductive Countermeasure where
  | diplomatic
  | permit
  | quota
  | taxesDuties
  deriving DecidableEq, Repr

/-- Art. 4(1): the diplomatic representation and the three countermeasures, which may be
    combined. -/
def countermeasures : List Countermeasure := [.diplomatic, .permit, .quota, .taxesDuties]

theorem countermeasures_length : countermeasures.length = 4 := rfl

theorem countermeasures_nodup : countermeasures.Nodup := by decide

/-- Art. 4(1)(b): the countermeasures proper (i) to (iii). -/
def economicCountermeasures : List Countermeasure := [.permit, .quota, .taxesDuties]

theorem economicCountermeasures_length : economicCountermeasures.length = 3 := rfl

/-- Each economic countermeasure is one of the four forms. -/
theorem economicCountermeasures_subset :
    ∀ c, c ∈ economicCountermeasures → c ∈ countermeasures := by
  intro c hc
  simp [economicCountermeasures] at hc
  simp [countermeasures]
  rcases hc with rfl | rfl | rfl <;> simp

/-! ## Art. 5: what the Council decision specifies -/

/-- The elements (a) to (g) of a Council decision, Art. 5(1). -/
inductive Specification where
  | developments
  | tradeOrPorts
  | flagOrCompany
  | maximumCargo
  | maximumSailings
  | taxesDuties
  | duration
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (g), in the order of the text. -/
def specifications : List Specification :=
  [.developments, .tradeOrPorts, .flagOrCompany, .maximumCargo, .maximumSailings, .taxesDuties,
   .duration]

theorem specifications_length : specifications.length = 7 := rfl

theorem specifications_nodup : specifications.Nodup := by decide

/-! ## Art. 6: national measures -/

/-- Art. 6: national measures are allowed when the Council did not adopt, either after the
    two-month period or in cases of urgency, and never after adoption. `decisionDate` and
    `deadline` are day numbers of the Council decision and of the two-month deadline. -/
def mayActNationally (councilAdopted : Bool) (decisionDate deadline : Nat) (urgent : Bool) :
    Bool :=
  !councilAdopted && (decide (deadline < decisionDate) || urgent)

/-- After the two-month period without adoption, national measures are allowed. -/
theorem after_two_months : mayActNationally false 100 60 false = true := by decide

/-- Before the deadline, without urgency, they are not. -/
theorem within_period_needs_urgency : mayActNationally false 50 60 false = false := by decide

/-- Urgency allows them within the period. -/
theorem urgency_allows_within_period : mayActNationally false 50 60 true = true := by decide

/-- Never after the Council adopted. -/
theorem never_after_adoption (d l : Nat) (u : Bool) : mayActNationally true d l u = false := rfl

/-! ## Art. 7: consultations -/

/-- Art. 7: consultations every three months while the countermeasures apply (a Regulation
    1182/71 period, holidays are a parameter). -/
def consultationDeadline (hol : List Date) (lastConsultation : Date) : Nat :=
  Reg1182_71.periodEnd hol lastConsultation (.months 3)

/-- The next consultation is never due before three months after the last one. -/
theorem three_months_le_consultationDeadline (hol : List Date) (d : Date) :
    (d.addMonths 3).toDays ≤ consultationDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 3)

/-! ## Art. 8: other OECD countries -/

/-- Art. 8: the procedure extends to another OECD country's companies when their access is
    restricted and reciprocity was agreed with that country. -/
def oecdProcedureAvailable (restricts reciprocityAgreed : Bool) : Bool :=
  restricts && reciprocityAgreed

/-- Without reciprocity there is no extension, whatever happens to access. -/
theorem oecd_needs_reciprocity (r : Bool) : oecdProcedureAvailable r false = false := by
  cases r <;> rfl

/-- With a restriction and reciprocity, the procedure is available. -/
theorem oecd_when_restricted_and_agreed : oecdProcedureAvailable true true = true := rfl

/-! ## Art. 9: entry into force -/

/-- Art. 9: entry into force on 1 July 1987. -/
def entryDate : Date := ⟨1987, 7, 1⟩

/-- The Regulation was adopted on 22 December 1986. -/
def adoptionDate : Date := ⟨1986, 12, 22⟩

theorem adoption_before_entry : adoptionDate < entryDate := by decide

end EuLaw.Transport.OceanTradeAccess
