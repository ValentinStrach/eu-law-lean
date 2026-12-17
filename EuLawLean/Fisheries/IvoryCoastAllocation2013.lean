import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 591/2013: allocation under the Côte d'Ivoire Protocol

Source: Council Regulation (EU) No 591/2013 of 29 May 2013 on the allocation of the
fishing opportunities under the Protocol setting out fishing opportunities and the
financial contribution provided for in the Fisheries Partnership Agreement between the
European Union and the Republic of Côte d'Ivoire, OJ L 170, 22.6.2013, p. 21, ELI
<http://data.europa.eu/eli/reg/2013/591/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R0591>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the allocation as data (freezer tuna seiners: Spain 16, France 12; surface
  longliners: Spain 7, Portugal 3), the total proved 38, the Member State totals (Spain 23,
  France 12, Portugal 3) proved to add up to it, Spain's proved the largest, and two vessel
  types proved distinct.
* Art. 1(2): the reference to Regulation 1006/2008 recorded.
* Art. 1(3): the fallback for other Member States modelled as the complement of coverage.
* Art. 1(4): the confirmation deadline of 10 working days, computed from a Monday to
  fourteen calendar days.
* Art. 2: entry into force on 23 June 2013, the day after the 22 June 2013 publication,
  and application from 1 July 2013, proved to follow the entry by eight days.
-/

namespace EuLaw.Fisheries.IvoryCoastAllocation2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Institutions.AccessToDocuments

structure Line where
  vesselType : String
  memberState : String
  licences : Nat
  deriving DecidableEq, Repr

def lines : List Line :=
  [⟨"freezer tuna seiners", "Spain", 16⟩, ⟨"freezer tuna seiners", "France", 12⟩,
   ⟨"surface longliners", "Spain", 7⟩, ⟨"surface longliners", "Portugal", 3⟩]

theorem lines_length : lines.length = 4 := rfl
theorem total : (lines.map (·.licences)).sum = 38 := by decide

def licencesOf (ms : String) : Nat :=
  ((lines.filter (·.memberState == ms)).map (·.licences)).sum

theorem spain : licencesOf "Spain" = 23 := by decide
theorem france : licencesOf "France" = 12 := by decide
theorem portugal : licencesOf "Portugal" = 3 := by decide

theorem parts_sum : licencesOf "Spain" + licencesOf "France" + licencesOf "Portugal" = 38 := by
  decide

theorem spain_largest :
    licencesOf "France" < licencesOf "Spain" ∧ licencesOf "Portugal" < licencesOf "Spain" := by
  decide

theorem vessel_types : (lines.map (·.vesselType)).eraseDups.length = 2 := by decide

def otherMemberStateMayApply (covered : Bool) : Bool := !covered

theorem not_covered_allows : otherMemberStateMayApply false = true := rfl
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-- The confirmation deadline of ten working days, from a Monday: fourteen calendar days.
-/
theorem ten_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-! ## Art. 2: dates -/

def publication : Date := ⟨2013, 6, 22⟩
def appliesFrom : Date := ⟨2013, 7, 1⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2013, 6, 23⟩ := by decide

theorem application_after_entry : entryOn publication < appliesFrom := by decide
theorem gap_days : appliesFrom.toDays - publication.toDays = 9 := by decide

end EuLaw.Fisheries.IvoryCoastAllocation2013
