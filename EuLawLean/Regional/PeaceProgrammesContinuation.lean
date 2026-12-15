import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Continuation of the PEACE IV and United Kingdom-Ireland programmes: Regulation (EU) 2019/491

Source: Regulation (EU) 2019/491 of the European Parliament and of the Council of 25 March 2019 in
order to allow for the continuation of the territorial cooperation programmes PEACE IV
(Ireland-United Kingdom) and United Kingdom-Ireland in the context of the withdrawal of the United
Kingdom from the Union, OJ L 85, 27.3.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/491/oj>,
original text 32019R0491 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation addresses the consequences of the withdrawal of the United Kingdom where
  no withdrawal agreement has entered into force, for the continuation of the two programmes.
* Art. 2: the programmes may cover the participating regions of the United Kingdom, equivalent to
  NUTS level 3 regions.
* Art. 3: by derogation, the Special EU Programmes Body continues as managing and certifying
  authority, and the Department of Finance of Northern Ireland remains the audit authority.
* Art. 4: controls and audits agreed between the Commission and the United Kingdom authorities,
  covering the entire period; a failure to execute them is a serious deficiency.
* Art. 5: the ceiling of Art. 20(2)(b) of Regulation 1299/2013 does not apply.
* Art. 6: entry into force on the day following publication, application from the day following
  the date on which the Treaties cease to apply, and no application if a withdrawal agreement has
  entered into force.

Assumptions: the regions are data; the dates are parameters, the text referring to Art. 50(3) TEU.
-/

namespace EuLaw.Regional.PeaceProgrammesContinuation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The programmes and their regions (Arts. 1 and 2) -/

/-- Art. 1: the two cooperation programmes. -/
inductive Programme where
  /-- PEACE IV, Ireland-United Kingdom. -/
  | peaceIV
  /-- United Kingdom-Ireland. -/
  | ukIreland
  deriving DecidableEq, Repr

/-- Art. 1: two programmes are continued. -/
def programmes : List Programme := [.peaceIV, .ukIreland]

/-- Art. 1: the two programmes. -/
theorem programme_count : programmes.length = 2 := rfl

/-- Art. 2: the United Kingdom regions are equivalent to NUTS level 3. -/
def ukRegionLevel : Nat := 3

/-- Art. 2: the NUTS levels are numbered 1 to 3, so level 3 is the finest. -/
def maxNutsLevel : Nat := 3

/-- Art. 2: level 3 is the finest level. -/
theorem finest : ukRegionLevel = maxNutsLevel := rfl

/-- Art. 2: a region at level 3 is a valid region. -/
def validRegion (level : Nat) : Bool := decide (1 ≤ level && level ≤ maxNutsLevel)

/-- Art. 2: level 3 is valid. -/
theorem level3_valid : validRegion 3 = true := by decide

/-- Art. 2: level 4 is not a NUTS level. -/
theorem level4_invalid : validRegion 4 = false := by decide

/-! ## Authorities (Art. 3) -/

/-- The three programme authorities. -/
inductive AuthorityRole where
  /-- Managing authority. -/
  | managing
  /-- Certifying authority. -/
  | certifying
  /-- Audit authority. -/
  | audit
  deriving DecidableEq, Repr

/-- Art. 3: the authority holding each role. -/
def authorityHolder : AuthorityRole → String
  | .managing => "Special EU Programmes Body"
  | .certifying => "Special EU Programmes Body"
  | .audit => "Department of Finance of Northern Ireland"

/-- Art. 3: the managing and certifying authority is the same body. -/
theorem same_body :
    authorityHolder .managing = authorityHolder .certifying := rfl

/-- Art. 3: the audit authority is another body. -/
theorem audit_differs :
    authorityHolder .managing ≠ authorityHolder .audit := by decide

/-- Art. 3: the three roles are distinct. -/
def roleCount : Nat := 3

/-- Art. 3: three roles are assigned. -/
theorem three_roles : roleCount = 3 := rfl

/-! ## Controls (Art. 4) -/

/-- Art. 4: the controls are agreed between the Commission and the United Kingdom. -/
def agreed (commissionAgrees ukAgrees : Bool) : Bool :=
  commissionAgrees && ukAgrees

/-- Art. 4: both agreements are needed. -/
theorem agreed_needs_both (u : Bool) : agreed false u = false := by
  cases u <;> rfl

/-- Art. 4: a failure to execute the controls in all regions is a serious deficiency. -/
def seriousDeficiency (executedEverywhere : Bool) : Bool :=
  !executedEverywhere

/-- Art. 4: executed everywhere, no deficiency. -/
theorem no_deficiency : seriousDeficiency true = false := rfl

/-- Art. 4: not everywhere, a deficiency. -/
theorem deficiency : seriousDeficiency false = true := rfl

/-! ## Ceiling (Art. 5) -/

/-- Art. 5: the ceiling of Art. 20(2)(b) of Regulation 1299/2013 does not apply to the
    programmes. -/
def ceilingApplied : Bool := false

/-- Art. 5: no ceiling is applied. -/
theorem no_ceiling : ceilingApplied = false := rfl

/-! ## Entry into force and application (Art. 6) -/

/-- Art. 6: entry into force on the day following publication. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .dayFollowing)

/-- Art. 6: entry into force is exactly one day after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 6: application from the day following the date on which the Treaties cease to apply. -/
def applicationDate (cessation : Date) : Date :=
  entryIntoForce cessation (some .dayFollowing)

/-- Art. 6: application is one day after the cessation. -/
theorem application_offset (c : Date) : (applicationDate c).toDays = c.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset c .dayFollowing 1 rfl

/-- Art. 6: the Regulation does not apply if a withdrawal agreement has entered into force. -/
def applies (withdrawalAgreementInForce : Bool) : Bool :=
  !withdrawalAgreementInForce

/-- Art. 6: with an agreement, no application. -/
theorem not_applies_with_agreement : applies true = false := rfl

/-- Art. 6: without an agreement, it applies. -/
theorem applies_without_agreement : applies false = true := rfl

end EuLaw.Regional.PeaceProgrammesContinuation
