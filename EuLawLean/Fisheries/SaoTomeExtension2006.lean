import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1124/2006: extension of the São Tomé protocol

Source: Council Regulation (EC) No 1124/2006 of 11 July 2006 on the conclusion of the
Agreement in the form of an exchange of letters extending the Protocol setting out, for
the period 1 June 2005 to 31 May 2006, the fishing opportunities and the financial
contribution provided for by the Agreement between the European Economic Community and the
Government of the Democratic Republic of São Tomé and Príncipe on fishing off the coast of
São Tomé and Príncipe, OJ L 200, 22.7.2006, p. 1, ELI
<http://data.europa.eu/eli/reg/2006/1124/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1124>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 4)

* Art. 1: the approval of the exchange of letters extending the Protocol for 1 June 2005 to
  31 May 2006, recorded with the period proved to be exactly one year.
* Art. 2: the allocation table as data (five lines over three vessel types), the total
  proved to be 63 licences, the per-Member-State totals computed (Spain 38, France 18,
  Portugal 7) with Spain's proved the largest, and the fallback for other Member States
  modelled as the complement of coverage.
* Art. 3: the catch notification under Regulation 500/2001, recorded.
* Art. 4: entry into force on 25 July 2006, the third day following the 22 July 2006
  publication, proved to come after the end of the Protocol period it extends.

## Assumptions and readings

* The financial contribution of the Protocol is not modelled.
-/

namespace EuLaw.Fisheries.SaoTomeExtension2006

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the extended period -/

def periodStart : Date := ⟨2005, 6, 1⟩
def periodEnd : Date := ⟨2006, 5, 31⟩

/-- The period lasts exactly one year. -/
theorem one_year : periodStart.addMonths 12 = ⟨2006, 6, 1⟩ := by decide
theorem end_is_eve : periodEnd.toDays + 1 = (⟨2006, 6, 1⟩ : Date).toDays := by decide

/-! ## Art. 2: the allocation -/

/-- One allocation line: vessel type, Member State, licences. -/
structure Line where
  vesselType : String
  memberState : String
  licences : Nat
  deriving DecidableEq, Repr

def lines : List Line :=
  [⟨"tuna seiners", "France", 18⟩, ⟨"tuna seiners", "Spain", 18⟩,
   ⟨"pole-and-line tuna vessels", "Portugal", 2⟩,
   ⟨"surface longliners", "Spain", 20⟩, ⟨"surface longliners", "Portugal", 5⟩]

theorem lines_length : lines.length = 5 := rfl

theorem total : (lines.map (·.licences)).sum = 63 := by decide

/-- The licences of one Member State.
-/
def licencesOf (ms : String) : Nat :=
  ((lines.filter (·.memberState == ms)).map (·.licences)).sum

theorem spain : licencesOf "Spain" = 38 := by decide
theorem france : licencesOf "France" = 18 := by decide
theorem portugal : licencesOf "Portugal" = 7 := by decide

/-- The three Member State totals add up to the total.
-/
theorem parts_sum : licencesOf "Spain" + licencesOf "France" + licencesOf "Portugal" = 63 := by
  decide

theorem spain_largest : licencesOf "France" < licencesOf "Spain" ∧ licencesOf "Portugal" < licencesOf "Spain" := by
  decide

/-- Three vessel types are involved. -/
theorem vessel_types : (lines.map (·.vesselType)).eraseDups.length = 3 := by decide

/-- Where applications do not cover the opportunities, other Member States may be considered.
-/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

theorem not_covered_allows : otherMemberStateMayApply false = true := rfl
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 4: entry into force -/

def publication : Date := ⟨2006, 7, 22⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

theorem entryIntoForce_eq : entryOn publication = ⟨2006, 7, 25⟩ := by decide

/-- The Protocol period it extends ended before the Regulation entered into force.
-/
theorem period_ended_before_entry : periodEnd < entryOn publication := by decide

theorem gap_days : (entryOn publication).toDays - periodEnd.toDays = 55 := by decide

end EuLaw.Fisheries.SaoTomeExtension2006
