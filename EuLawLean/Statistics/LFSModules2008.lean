import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 365/2008: LFS ad hoc modules programme 2010-2012

Source: Commission Regulation (EC) No 365/2008 of 23 April 2008 adopting the programme of
ad hoc modules, covering the years 2010, 2011 and 2012, for the labour force sample survey
provided for by Council Regulation (EC) No 577/98, OJ L 112, 24.4.2008, p. 22, ELI
<http://data.europa.eu/eli/reg/2008/365/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R0365>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  three modules have been carried out, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1 and the Annex: the three ad hoc modules as data (reconciliation of work and
  family life for 2010, employment of disabled people for 2011, transition from work into
  retirement for 2012), each with its variables deadline (December of the reference year
  minus two), its reference year and its transmission deadline (31 March of the following
  year). Proved: the reference years are 2010, 2011 and 2012 in order; each transmission is
  after the end of its reference year; the transmission deadlines are strictly increasing;
  the variables deadlines are strictly increasing; and all cover every Member State and
  region ("All").
* Art. 2: entry into force on the seventh day following the 24 April 2008 publication,
  computed to 1 May 2008, proved before the first variables deadline.

## Assumptions and readings

* "Before December 2008" is modelled as the date 1 December 2008.
-/

namespace EuLaw.Statistics.LFSModules2008

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-- One ad hoc module of the programme. -/
structure Module where
  name : String
  variablesBy : Date
  referenceYear : Nat
  transmissionBy : Date
  deriving DecidableEq, Repr

/-- Annex: the three modules, read in order. -/
def modules : List Module :=
  [⟨"reconciliation between work and family life", ⟨2008, 12, 1⟩, 2010, ⟨2011, 3, 31⟩⟩,
   ⟨"employment of disabled people", ⟨2009, 12, 1⟩, 2011, ⟨2012, 3, 31⟩⟩,
   ⟨"transition from work into retirement", ⟨2010, 12, 1⟩, 2012, ⟨2013, 3, 31⟩⟩]

theorem modules_length : modules.length = 3 := rfl

/-- The reference years are consecutive from 2010. -/
theorem reference_years :
    modules.map (·.referenceYear) = [2010, 2011, 2012] := rfl

/-- Each transmission deadline is after the end of its reference year. -/
theorem transmission_after_year (m : Module) (hm : m ∈ modules) :
    (⟨m.referenceYear, 12, 31⟩ : Date) < m.transmissionBy := by
  simp [modules] at hm
  rcases hm with rfl | rfl | rfl <;> decide

/-- The three transmission deadlines are strictly increasing. -/
theorem transmissions_increasing :
    (⟨2011, 3, 31⟩ : Date) < ⟨2012, 3, 31⟩ ∧ (⟨2012, 3, 31⟩ : Date) < ⟨2013, 3, 31⟩ := by
  decide

/-- The variables deadlines are strictly increasing too. -/
theorem variables_increasing :
    (⟨2008, 12, 1⟩ : Date) < ⟨2009, 12, 1⟩ ∧ (⟨2009, 12, 1⟩ : Date) < ⟨2010, 12, 1⟩ := by
  decide

/-- Each variables deadline precedes its reference year. -/
theorem variables_before_reference (m : Module) (hm : m ∈ modules) :
    m.variablesBy < ⟨m.referenceYear, 1, 1⟩ := by
  simp [modules] at hm
  rcases hm with rfl | rfl | rfl <;> decide

/-- All modules concern every Member State and region: the Annex says "All" for each.
-/
def regionsConcerned (_m : Module) : String := "All"

theorem all_regions (m : Module) : regionsConcerned m = "All" := rfl

/-! ## Art. 2: entry into force -/

/-- OJ L 112 of 24 April 2008. -/
def publication : Date := ⟨2008, 4, 24⟩

/-- Art. 2: entry into force on the seventh day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 7)

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 5, 1⟩ := by decide

/-- The first variables deadline comes after the entry into force. -/
theorem entry_before_first_deadline :
    entryOn publication < (⟨2008, 12, 1⟩ : Date) := by decide

end EuLaw.Statistics.LFSModules2008
