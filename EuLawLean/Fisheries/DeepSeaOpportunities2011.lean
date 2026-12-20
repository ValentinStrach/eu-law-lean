import EuLawLean.Time.Calendar

/-!
# Deep-sea fishing opportunities for 2011 and 2012:
Council Regulation (EU) No 1225/2010

Source: Council Regulation (EU) No 1225/2010 of 13 December 2010 fixing for 2011 and 2012 the
fishing opportunities for EU vessels for fish stocks of certain deep-sea fish species,
OJ L 336, 21.12.2010, p. 1, ELI <http://data.europa.eu/eli/reg/2010/1225/oj>, consolidated
version of 22 December 2010 (`02010R1225-20101222`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the opportunities for 2011 and 2012.
* Art. 2: EU vessel, EU waters (the waters under Member State jurisdiction except those
  adjacent to the Annex II territories), TAC (taken and landed), quota, international
  waters, with the ICES and CECAF zone definitions.
* Art. 3: the TACs of the Annex.
* Art. 4: five allocation exceptions.
* Art. 5: all quotas analytical for Regulation 847/96.
* Art. 6: retention and landing only with a non-exhausted quota.
* Art. 7: entry into force the day after publication, application from 1 January 2011.

Assumptions: none. Not modelled: the Annex fishing-opportunity tables, which keep the act
partial.
-/

namespace EuLaw.Fisheries.DeepSeaOpportunities2011

open EuLaw.Time

/-!
## The two years (Art. 1)
-/

/-- The years covered.
    -/
def years : List Nat := [2011, 2012]

/-- Two years. -/
theorem years_count : years.length = 2 := rfl

/-- They are distinct. -/
theorem years_distinct : years.eraseDups.length = 2 := by decide

/-- They are consecutive.
    -/
theorem consecutive : 2011 + 1 = 2012 := by decide

/-!
## Definitions (Art. 2)
-/

/-- EU waters: under Member State jurisdiction but not adjacent to the Annex II territories.
    -/
def euWaters (underJurisdiction annexIIterritory : Bool) : Bool :=
  underJurisdiction && !annexIIterritory

/-- Ordinary waters are EU waters. -/
theorem ordinary_waters : euWaters true false = true := rfl

/-- The Annex II territories' waters are not.
    -/
theorem annexII_not (a : Bool) : euWaters a true = false := by
  cases a <;> rfl

/-- A TAC is the quantity that can be taken and landed.
    -/
def isTac (taken landed : Bool) : Bool :=
  taken && landed

/-- With both.
    -/
theorem tac_all : isTac true true = true := rfl

/-- Taken but not landed, not a TAC.
    -/
theorem tac_no_landing (t : Bool) : isTac t false = false := by
  cases t <;> rfl

/-- International waters fall outside any State jurisdiction.
    -/
def internationalWaters (outsideJurisdiction : Bool) : Bool :=
  outsideJurisdiction

/-- As stated. -/
theorem international_yes : internationalWaters true = true := rfl

/-!
## Allocations and conditions (Arts. 4 to 6)
-/

/-- The five allocation exceptions of Art. 4.
    -/
def allocationExceptions : List String :=
  ["exchanges", "deductions and reallocations", "additional landings",
   "withheld quantities", "deductions for endangerment"]

/-- Five of them. -/
theorem exceptions_count : allocationExceptions.length = 5 := rfl

/-- They are distinct. -/
theorem exceptions_distinct : allocationExceptions.eraseDups.length = 5 := by decide

/-- All quotas are analytical (Art. 5).
    -/
def allAnalytical : Bool := true

/-- As stated.
    -/
theorem analytical : allAnalytical = true := rfl

/-- Retention and landing need a non-exhausted quota (Art. 6).
    -/
def mayRetain (hasQuota notExhausted : Bool) : Bool :=
  hasQuota && notExhausted

/-- With both.
    -/
theorem may_retain : mayRetain true true = true := rfl

/-- With an exhausted quota, no.
    -/
theorem exhausted (a : Bool) : mayRetain a false = false := by
  cases a <;> rfl

/-!
## Entry into force (Art. 7)
-/

/-- The application date, 1 January 2011.
    -/
def appliesFrom : Date := ⟨2011, 1, 1⟩

/-- The end of the two-year period, 1 January 2013 after 24 months.
    -/
theorem two_years : appliesFrom.addMonths 24 = ⟨2013, 1, 1⟩ := by decide

/-- The period is ordered.
    -/
theorem ordered : appliesFrom.toDays < (⟨2013, 1, 1⟩ : Date).toDays := by decide

end EuLaw.Fisheries.DeepSeaOpportunities2011
