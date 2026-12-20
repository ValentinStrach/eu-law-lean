import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Test methods under REACH: Commission Regulation (EC) No 440/2008

Source: Commission Regulation (EC) No 440/2008 of 30 May 2008 laying down test methods
pursuant to Regulation (EC) No 1907/2006 of the European Parliament and of the Council on
the Registration, Evaluation, Authorisation and Restriction of Chemicals (REACH), OJ L 142,
31.5.2008, p. 1, ELI <http://data.europa.eu/eli/reg/2008/440/oj>, consolidated version of
8 January 2026 (`02008R0440-20260108`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the test methods to be applied for the purposes of Regulation 1907/2006 are those
  set out in the Annex.
* Art. 2: the Commission reviews the test methods with a view to replacing, reducing or
  refining testing on vertebrate animals.
* Art. 3: references to Annex V to Directive 67/548/EEC are construed as references to this
  Regulation.
* Art. 4: entry into force on the day following publication, and application from 1 June
  2008. Published on 31 May 2008, so in force on 1 June 2008, the first day of application.

Assumptions: none. Not modelled: the Annex itself, a very long catalogue of test methods
(Part A, the OECD and international methods of Part 0 and the tables), which is why the act
is partial.
-/

namespace EuLaw.Chemicals.ReachTestMethods

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Source of the methods (Art. 1) -/

/-- Art. 1: a method applies only when it is set out in the Annex. -/
def methodSource (inAnnex : Bool) : Bool :=
  inAnnex

/-- A method of the Annex is applicable. -/
theorem annex_method : methodSource true = true := rfl

/-- Nothing outside the Annex is. -/
theorem no_method_outside : methodSource false = false := rfl

/-! ## Review for animal welfare (Art. 2) -/

/-- Art. 2: the review aims to replace, reduce or refine testing on vertebrate animals. -/
def reviewAims (replace reduce refine : Bool) : Bool :=
  replace || reduce || refine

/-- Replacement is an aim. -/
theorem replace_aims : reviewAims true false false = true := rfl

/-- Reduction is an aim. -/
theorem reduce_aims : reviewAims false true false = true := rfl

/-- Refinement is an aim. -/
theorem refine_aims : reviewAims false false true = true := rfl

/-- Without any of the three there is no aim. -/
theorem no_aim : reviewAims false false false = false := rfl

/-! ## References (Art. 3) -/

/-- Art. 3: a reference to Annex V of Directive 67/548/EEC resolves to this Regulation;
    other references are unchanged. -/
def resolves (annexVReference : Bool) : String :=
  if annexVReference then "this Regulation" else "unchanged"

/-- The old Annex V reference resolves here. -/
theorem old_reference_resolves : resolves true = "this Regulation" := rfl

/-- Another reference is untouched. -/
theorem other_reference_unchanged : resolves false = "unchanged" := rfl

/-! ## Entry into force and application (Art. 4) -/

/-- Art. 4: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- One day after publication. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

/-- Published on 31 May 2008 (OJ L 142). -/
def published : Date := ⟨2008, 5, 31⟩

/-- Art. 4: application from 1 June 2008. -/
def appliesFrom : Date := ⟨2008, 6, 1⟩

/-- Entry into force, the day after publication. -/
def inForceOn : Date := entryOn published

/-- Entry and the start of application coincide on 1 June 2008. -/
theorem entry_eq_application : inForceOn = appliesFrom := by decide

/-- Application starts after publication. -/
theorem application_after_publication : published.toDays < appliesFrom.toDays := by decide

/-- A publication on 31 May gives 1 June for any year with that month length. -/
theorem entry_example : entryOn ⟨2008, 5, 31⟩ = ⟨2008, 6, 1⟩ := by decide

end EuLaw.Chemicals.ReachTestMethods
