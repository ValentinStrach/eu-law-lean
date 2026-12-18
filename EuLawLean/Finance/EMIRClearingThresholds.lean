import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Clearing thresholds and risk mitigation under EMIR:
Commission Delegated Regulation (EU) No 149/2013

Source: Commission Delegated Regulation (EU) No 149/2013 of 19 December 2012 supplementing
Regulation (EU) No 648/2012 of the European Parliament and of the Council with regard to
regulatory technical standards on indirect clearing arrangements, the clearing obligation,
the public register, access to a trading venue, non-financial counterparties, and risk
mitigation techniques for OTC derivatives contracts not cleared by a CCP, OJ L 52,
23.2.2013, p. 11, ELI <http://data.europa.eu/eli/reg_del/2013/149/oj>, consolidated version
of 10 November 2026 (`02013R0149-20261110`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: five definitions (indirect client, indirect clearing arrangements,
  confirmation, second and third indirect client).
* Art. 2: a client provides indirect clearing services only if authorised, on reasonable
  commercial terms and with the clearing member's agreement, three conditions.
* Art. 11: the aggregate-position clearing thresholds, EUR 1 billion for OTC credit
  derivatives and EUR 3 billion for OTC interest rate derivatives.
* Art. 11a: the uncleared-position thresholds, in EUR billion: 0,8 credit, 0,7 equity,
  2,2 interest rate, 3 foreign exchange, 4 for commodity and emission allowances combined.
* Art. 11b: seven indicators assessed yearly (prices, volatility, cleared proportion,
  entities clearing, inflation, financial conditions, geopolitical uncertainty), over six
  classes of OTC derivatives.
* Art. 21: entry into force on the twentieth day following publication (23 February 2013,
  so 15 March 2013), and Arts. 13 to 15 applying six months later (15 September 2013).

Assumptions: thresholds in tenths of a billion euros (EUR 0,8 billion = 8). Not modelled:
the other articles (indirect clearing details, register, timely confirmation, portfolio
reconciliation, valuation, dispute resolution, intragroup exemptions), which keep the act
partial.
-/

namespace EuLaw.Finance.EMIRClearingThresholds

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Definitions (Art. 1) -/

/-- The five defined terms. -/
def definedTerms : List String :=
  ["indirect client", "indirect clearing arrangements", "confirmation",
   "second indirect client", "third indirect client"]

/-- Five definitions. -/
theorem definedTerms_count : definedTerms.length = 5 := rfl

/-! ## Indirect clearing services (Art. 2) -/

/-- The three conditions for a client to provide indirect clearing services (Art. 2(1)). -/
def mayProvide (authorised reasonableTerms clearingMemberAgrees : Bool) : Bool :=
  authorised && reasonableTerms && clearingMemberAgrees

/-- All three. -/
theorem provide_all : mayProvide true true true = true := rfl

/-- Without authorisation, no. -/
theorem no_authorisation (b c : Bool) : mayProvide false b c = false := rfl

/-- Without the clearing member's agreement, no. -/
theorem no_agreement (a b : Bool) : mayProvide a b false = false := by
  cases a <;> cases b <;> rfl

/-! ## Clearing thresholds (Arts. 11 and 11a) -/

/-- The aggregate-position thresholds, in tenths of a billion euros (Art. 11). -/
def aggregateThresholds : List (String × Nat) :=
  [("credit", 10), ("interest rate", 30)]

/-- Two thresholds. -/
theorem aggregate_count : aggregateThresholds.length = 2 := rfl

/-- The credit threshold is the lower.
    -/
theorem aggregate_credit_lower : (10 : Nat) < 30 := by decide

/-- The uncleared-position thresholds, in tenths of a billion euros (Art. 11a). -/
def unclearedThresholds : List (String × Nat) :=
  [("credit", 8), ("equity", 7), ("interest rate", 22), ("foreign exchange", 30),
   ("commodity and emission", 40)]

/-- Five thresholds. -/
theorem uncleared_count : unclearedThresholds.length = 5 := rfl

/-- The values as printed.
    -/
theorem uncleared_values :
    unclearedThresholds.map (fun p => p.2) = [8, 7, 22, 30, 40] := rfl

/-- All five differ. -/
theorem uncleared_distinct :
    (unclearedThresholds.map (fun p => p.2)).eraseDups.length = 5 := by decide

/-- The highest, the combined commodity and emission threshold, EUR 4 billion. -/
theorem uncleared_max :
    (unclearedThresholds.map (fun p => p.2)).foldl max 0 = 40 := rfl

/-- The lowest, the equity threshold, EUR 0,7 billion. -/
theorem uncleared_min :
    (unclearedThresholds.map (fun p => p.2)).foldl min 100 = 7 := rfl

/-- The uncleared credit threshold is below the aggregate one, EUR 0,8 against
    EUR 1 billion. -/
theorem credit_uncleared_below_aggregate : (8 : Nat) < 10 := by decide

/-- Art. 11b: the seven indicators of the yearly assessment. -/
def reviewIndicators : List String :=
  ["underlying prices", "volatility", "cleared proportion", "entities clearing",
   "inflation", "financial conditions", "geopolitical uncertainty"]

/-- Seven indicators. -/
theorem indicators_count : reviewIndicators.length = 7 := rfl

/-- The six classes of OTC derivatives they cover. -/
def derivativeClasses : List String :=
  ["credit", "equity", "interest rate", "foreign exchange", "commodity", "emission"]

/-- Six classes. -/
theorem classes_count : derivativeClasses.length = 6 := rfl

/-! ## Entry into force (Art. 21) -/

/-- Published on 23 February 2013 (OJ L 52). -/
def publishedOn : Date := ⟨2013, 2, 23⟩

/-- Art. 21: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- Twenty days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 := twentieth_toDays d

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 15 March 2013. -/
theorem inForceOn_eq : inForceOn = ⟨2013, 3, 15⟩ := by decide

/-- Arts. 13 to 15 apply six months after entry into force.
    -/
def riskMitigationStart : Date := inForceOn.addMonths 6

/-- On 15 September 2013. -/
theorem riskMitigationStart_eq : riskMitigationStart = ⟨2013, 9, 15⟩ := by decide

/-- After the entry into force. -/
theorem mitigation_after_entry : inForceOn.toDays < riskMitigationStart.toDays := by decide

end EuLaw.Finance.EMIRClearingThresholds
