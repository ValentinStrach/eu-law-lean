import EuLawLean.Time.Reg1182_71

/-!
# Commission Regulation (EU) No 318/2013: ad-hoc modules of the labour force survey

Source: Commission Regulation (EU) No 318/2013 of 8 April 2013 adopting the programme of
ad-hoc modules, covering the years 2016 to 2018, for the labour force sample survey provided
for by Council Regulation (EC) No 577/98, OJ L 99, 9.4.2013, p. 11,
<https://eur-lex.europa.eu/eli/reg/2013/318/oj>, consolidated version 02013R0318-20150119
(as amended by Commission Delegated Regulation (EU) No 1397/2014), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02013R0318-20150119>) on 18 December 2026.

Checked figures and rules:
* Art. 1: the programme of ad-hoc modules for the labour force sample survey covering 2016 to
  2018, as set out in the Annex, is adopted. The Annex has three modules: young people on the
  labour market (reference period 2016, two sub-modules), self-employment (2017, three
  sub-modules) and reconciliation between work and family life (2018, three sub-modules).
* Art. 2: entry into force on the seventh day following publication (OJ of 9 April 2013).

Assumptions and readings:
* The module names and sub-module counts are data read from the Annex, as amended; they are
  modelled as a table, not as text.
* The seventh-day period is a Regulation (EEC, Euratom) No 1182/71 period, modelled with
  `periodEnd` (the day of publication does not count).
-/

namespace EuLaw.Statistics.LabourForceAdHoc2013

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the programme -/

/-- One ad-hoc module of the Annex. -/
structure AdHocModule where
  /-- The module subject. -/
  name : String
  /-- The reference period (a year). -/
  referenceYear : Nat
  /-- The number of sub-modules. -/
  subModules : Nat
  deriving DecidableEq, Repr

/-- Art. 1: the Annex programme. -/
def modules : List AdHocModule :=
  [ ⟨"young people on the labour market", 2016, 2⟩
  , ⟨"self-employment", 2017, 3⟩
  , ⟨"reconciliation between work and family life", 2018, 3⟩ ]

/-- Art. 1: three modules cover the three years. -/
theorem modules_count : modules.length = 3 := rfl

/-- Art. 1: the reference years are consecutive, 2016 to 2018. -/
theorem modules_reference_years :
    modules.map (·.referenceYear) = [2016, 2017, 2018] := rfl

/-- Art. 1: the reference years are distinct. -/
theorem modules_years_distinct :
    (modules.map (·.referenceYear)).eraseDups.length = 3 := by
  decide

/-- Art. 1: eight sub-modules in total (2 + 3 + 3). -/
theorem subModules_total :
    (modules.map (·.subModules)).sum = 8 := rfl

/-- Art. 1: only the 2016 module has two sub-modules. -/
theorem only_2016_has_two :
    modules.all (fun m => (m.subModules == 2) == (m.referenceYear == 2016)) = true := by
  decide

/-! ## Art. 2: entry into force -/

/-- Publication date, from the OJ header ("9.4.2013"). -/
def publicationDate : Date := ⟨2013, 4, 9⟩

/-- Art. 2: the seventh-day period as a Reg 1182/71 period. -/
def entryDay : Nat := periodEnd [] publicationDate (.days 7)

/-- Art. 2: the period never ends before seven days after publication. -/
theorem entry_not_before_seventh_day :
    publicationDate.toDays + 7 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 7

/-- Art. 1 and Art. 2: entry into force precedes the first reference period. -/
theorem entry_before_first_module :
    entryDay < (⟨2016, 1, 1⟩ : Date).toDays := by
  decide

end EuLaw.Statistics.LabourForceAdHoc2013
