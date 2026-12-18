import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Rate of contribution to the pension scheme of EU officials:
Council Regulation (EU) No 1201/2014

Source: Council Regulation (EU) No 1201/2014 of 7 November 2014 adjusting, with effect
from 1 July 2011, 1 July 2012 and 1 July 2013, the rate of contribution to the pension
scheme of officials and other servants of the European Union, OJ L 325, 8.11.2014, p. 1,
ELI <http://data.europa.eu/eli/reg/2014/1201/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the contribution rate of Art. 83(2) of the Staff Regulations is 11 % from
  1 July 2011, 10 % from 1 July 2012 and 10,9 % from 1 July 2013, in basis points 1100,
  1000 and 1090.
* Art. 2: entry into force on the day following publication (OJ of 8 November 2014, so
  9 November 2014), binding and directly applicable.

Assumptions: rates in basis points. Not modelled: the Staff Regulations themselves (the
rate applies to the base defined there) and the budgetary effect of the retroactive
rates.

The three rates are not monotone (11 %, then 10 %, then 10,9 %): the last adjustment
partly restores the second cut, which the theorems record rather than assume away.
-/

namespace EuLaw.Institutions.PensionContribution2014

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- One rate, in basis points, with the date from which it applies (Art. 1). -/
structure RateChange where
  rateBp : Nat
  startsOn : Date
  deriving DecidableEq, Repr

/-- Art. 1: the three rates and their dates. -/
def rateChanges : List RateChange :=
  [{ rateBp := 1100, startsOn := ⟨2011, 7, 1⟩ },
   { rateBp := 1000, startsOn := ⟨2012, 7, 1⟩ },
   { rateBp := 1090, startsOn := ⟨2013, 7, 1⟩ }]

/-- Three changes. -/
theorem rateChanges_count : rateChanges.length = 3 := rfl

/-- The rates in the order of the article. -/
def ratesBp : List Nat := rateChanges.map (fun r => r.rateBp)

/-- The rate list is the three figures of Art. 1. -/
theorem ratesBp_eq : ratesBp = [1100, 1000, 1090] := rfl

/-- 11 % is one of the rates. -/
theorem rate_1100 : 1100 ∈ ratesBp := by decide

/-- 10 % is one of the rates. -/
theorem rate_1000 : 1000 ∈ ratesBp := by decide

/-- 10,9 % is one of the rates. -/
theorem rate_1090 : 1090 ∈ ratesBp := by decide

/-- 10,91 % is not. -/
theorem rate_1091_not : 1091 ∉ ratesBp := by decide

/-- The three rates are distinct. -/
theorem rates_distinct : ratesBp.eraseDups.length = 3 := by decide

/-- The 2012 rate is below the 2011 one. -/
theorem second_below_first : (1000 : Nat) < 1100 := by decide

/-- The 2013 rate is above the 2012 one yet below the 2011 one. -/
theorem third_between : 1000 < 1090 ∧ 1090 < 1100 := by decide

/-- The dates are ordered, 1 July of three consecutive years. -/
theorem dates_ordered :
    (⟨2011, 7, 1⟩ : Date).toDays < (⟨2012, 7, 1⟩ : Date).toDays ∧
    (⟨2012, 7, 1⟩ : Date).toDays < (⟨2013, 7, 1⟩ : Date).toDays := by decide

/-- Published on 8 November 2014 (OJ L 325). -/
def publishedOn : Date := ⟨2014, 11, 8⟩

/-- Art. 2: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- One day after publication. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 9 November 2014. -/
theorem inForceOn_eq : inForceOn = ⟨2014, 11, 9⟩ := by decide

/-- The first adjustment date precedes publication: the rates apply retroactively. -/
theorem retroactive_2011 :
    (⟨2011, 7, 1⟩ : Date).toDays < publishedOn.toDays := by decide

/-- By more than a thousand days. -/
theorem retroactive_span :
    1000 < publishedOn.toDays - (⟨2011, 7, 1⟩ : Date).toDays := by decide

/-- The last adjustment date precedes publication too. -/
theorem retroactive_2013 :
    (⟨2013, 7, 1⟩ : Date).toDays < publishedOn.toDays := by decide

/-- Art. 2: directly applicable, so no transposition is needed in any Member State. -/
def needsTransposition (_memberState : String) : Bool := false

/-- None. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Institutions.PensionContribution2014
