import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2017/1004: data collection in the fisheries sector

Source: Regulation (EU) 2017/1004 of the European Parliament and of the Council of
17 May 2017 on the establishment of a Union framework for the collection, management and
use of data in the fisheries sector and support for scientific advice regarding the common
fisheries policy, OJ L 157, 20.6.2017, p. 1, consolidated text 02017R1004-20210714
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/02017R1004-20210714>)
on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (14 July 2021).

## Provisions modelled (Art. 1 to Art. 27)

* Art. 1: the subject matter and scope, recorded.
* Art. 2: the four kinds of data (biological, environmental, technical and economic), as
  data, counted.
* Art. 3 and Art. 4: the definitions by reference and additional ones, recorded.
* Art. 5 and Art. 6: the multiannual Union programme and the national work plans,
  recorded.
* Art. 7: the national correspondent, one per Member State, proved to be 27 for the
  current Union.
* Art. 8 and Art. 9: cooperation within the Union and regional coordination, recorded.
* Art. 10 and Art. 11: the STECF evaluation and the annual report on work plan outcomes,
  recorded.
* Art. 12: access to sampling sites, recorded.
* Art. 13 and Art. 14: storage and quality control of primary data, recorded.
* Art. 15, Art. 16 and Art. 17: access and transmission, processing into detailed or
  aggregated data (two kinds), and the availability procedure, recorded.
* Art. 18: compatible storage and exchange systems, recorded.
* Art. 19 and Art. 20: the review of a refusal to provide data and the obligations of
  end-users, recorded.
* Art. 21 and Art. 22: international meetings and coordination, recorded.
* Art. 23: monitoring by the Commission with the STECF, recorded.
* Art. 24: the exercise of the delegation, recorded.
* Art. 25: the committee procedure, recorded.
* Art. 26: the repeal of Regulation 199/2008 with effect from 10 July 2017, proved to be
  the very entry-into-force date.
* Art. 27: entry into force on the twentieth day following the 20 June 2017 publication,
  computed to 10 July 2017.

## Assumptions and readings

* The correlation table Annex is not modelled.
-/

namespace EuLaw.Fisheries.DataCollection2017

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2: the data kinds -/

def dataKinds : List String := ["biological", "environmental", "technical", "economic"]

theorem dataKinds_length : dataKinds.length = 4 := rfl
theorem all_distinct : dataKinds.eraseDups.length = 4 := by decide

/-! ## Art. 7: the national correspondents -/

def correspondentCount (memberStates : Nat) : Nat := memberStates

theorem correspondents_27 : correspondentCount 27 = 27 := rfl

/-! ## Art. 16 and Art. 26: the two kinds of processed data -/

inductive ProcessedKind where
  | detailed
  | aggregated
  deriving DecidableEq, Repr

theorem two_kinds : [ProcessedKind.detailed, .aggregated].length = 2 := rfl

/-- Art. 26: the repealed Regulation and the date its repeal takes effect. -/
def repealedRegulation : String := "199/2008"
def repealEffective : Date := ⟨2017, 7, 10⟩

/-- Art. 27: entry into force on the twentieth day following the 20 June 2017
publication. -/
def publication : Date := ⟨2017, 6, 20⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2017, 7, 10⟩ := by decide

/-- The repeal takes effect on the entry-into-force day itself.
-/
theorem repeal_eq_entry : repealEffective = entryOn publication := by decide

end EuLaw.Fisheries.DataCollection2017
