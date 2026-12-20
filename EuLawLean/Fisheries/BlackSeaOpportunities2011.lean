import EuLawLean.Time.Calendar

/-!
# Fishing opportunities in the Black Sea for 2011:
Council Regulation (EU) No 1256/2010

Source: Council Regulation (EU) No 1256/2010 of 17 December 2010 fixing the fishing
opportunities for certain fish stocks applicable in the Black Sea for 2011, OJ L 343,
22.12.2010, p. 1, ELI <http://data.europa.eu/eli/reg/2010/1256/oj>, version `32010R1256` as
listed by CELLAR, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the opportunities for 2011 in the Black Sea.
* Art. 2: applies to EU vessels operating in the Black Sea.
* Art. 4: the TACs and allocations of the Annex.
* Annex: Turbot, Bulgaria 43,2 t, Romania 43,2 t, EU 86,4 t; Sprat, Bulgaria 8 032,5 t,
  Romania 3 442,5 t, EU 11 475 t; the turbot closure from 15 April to 15 June 2011; the TAC
  described as "Not relevant" while an analytical TAC treatment is indicated and Arts. 3 and
  4 of Regulation 847/96 are excluded.
* Art. 5: five allocation exceptions.
* Art. 6: landing only with a non-exhausted national or Union quota.
* Art. 7: the stock codes of the Annex.
* Art. 8: entry into force the day after publication, application from 1 January 2011.

Assumptions: quotas in tenths of a tonne for exactness (43,2 t = 432). Not modelled: the
stock assessment, which keeps the act partial.
-/

namespace EuLaw.Fisheries.BlackSeaOpportunities2011

open EuLaw.Time

/-- The year of the opportunities, 2011 (Art. 1). -/
def year : Nat := 2011

/-- As stated. -/
theorem year_eq : year = 2011 := rfl

/-!
## The allocations (Annex)
-/

/-- The Bulgarian turbot allocation, 43,2 t, in tenths.
    -/
def bulgariaTurbot : Nat := 432

/-- The Romanian one, also 43,2 t.
    -/
def romaniaTurbot : Nat := 432

/-- The EU turbot figure, 86,4 t.
    -/
def euTurbot : Nat := 864

/-- The two national allocations make the EU figure.
    -/
theorem turbot_sum : bulgariaTurbot + romaniaTurbot = euTurbot := by decide

/-- The two Member States have equal turbot allocations, unlike the sprat ones.
    -/
theorem turbot_equal : bulgariaTurbot = romaniaTurbot := rfl

/-- The Bulgarian sprat allocation, 8 032,5 t.
    -/
def bulgariaSprat : Nat := 80325

/-- The Romanian one, 3 442,5 t.
    -/
def romaniaSprat : Nat := 34425

/-- The EU sprat figure, 11 475 t.
    -/
def euSprat : Nat := 114750

/-- The two national sprat allocations make the EU figure.
    -/
theorem sprat_sum : bulgariaSprat + romaniaSprat = euSprat := by decide

/-- The Bulgarian sprat allocation is the larger.
    -/
theorem sprat_bulgaria_larger : romaniaSprat < bulgariaSprat := by decide

/-- The sprat quota dwarfs the turbot one.
    -/
theorem sprat_above_turbot : euTurbot < euSprat := by decide

/-- A TAC is described as not relevant in the Annex while the EU quota exists: the two are
    distinct notions.
    -/
inductive TacMention where
  | notRelevant
  | analytical
  deriving DecidableEq, Repr

/-- The two mentions of the Annex for each stock.
    -/
def turbotMentions : List TacMention := [.notRelevant, .analytical]

/-- Both appear for turbot.
    -/
theorem two_mentions : turbotMentions.length = 2 := rfl

/-- They are distinct.
    -/
theorem mentions_distinct : turbotMentions.eraseDups.length = 2 := by decide

/-- Arts. 3 and 4 of Regulation 847/96 are excluded for both stocks.
    -/
def art847Applies : Bool := false

/-- They do not apply.
    -/
theorem art847_no : art847Applies = false := rfl

/-!
## The closure (Annex)
-/

/-- The closure starts on 15 April 2011.
    -/
def closureStart : Date := ⟨2011, 4, 15⟩

/-- And ends on 15 June 2011.
    -/
def closureEnd : Date := ⟨2011, 6, 15⟩

/-- The window is ordered.
    -/
theorem closure_ordered : closureStart.toDays < closureEnd.toDays := by decide

/-- Sixty-two days in 2011, a non-leap year.
    -/
theorem closure_days : closureEnd.toDays - closureStart.toDays + 1 = 62 := by decide

/-!
## Allocation exceptions and landing (Arts. 5 and 6)
-/

/-- The five allocation exceptions.
    -/
def allocationExceptions : List String :=
  ["exchanges", "reallocations", "additional landings", "withheld quantities",
   "deductions"]

/-- Five of them.
    -/
theorem exceptions_count : allocationExceptions.length = 5 := rfl

/-- They are distinct.
    -/
theorem exceptions_distinct : allocationExceptions.eraseDups.length = 5 := by decide

/-- Landing is allowed with a non-exhausted national quota or Union share.
    -/
def mayLand (hasQuota notExhausted : Bool) : Bool :=
  hasQuota && notExhausted

/-- With both.
    -/
theorem may_land : mayLand true true = true := rfl

/-- With an exhausted quota, no.
    -/
theorem exhausted (a : Bool) : mayLand a false = false := by
  cases a <;> rfl

/-!
## Entry into force (Art. 8)
-/

/-- The Regulation was adopted on 17 December 2010.
    -/
def adoptedOn : Date := ⟨2010, 12, 17⟩

/-- It applies from 1 January 2011.
    -/
def appliesFrom : Date := ⟨2011, 1, 1⟩

/-- The adoption precedes the application.
    -/
theorem adoption_before_application : adoptedOn.toDays < appliesFrom.toDays := by decide

/-- Fifteen days between them.
    -/
theorem fifteen_days : appliesFrom.toDays - adoptedOn.toDays = 15 := by decide

end EuLaw.Fisheries.BlackSeaOpportunities2011
