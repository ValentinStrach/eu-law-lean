import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Vinyl chloride monomer in food contact materials: Directive 78/142/EEC

Source: Council Directive 78/142/EEC of 30 January 1978 on the approximation of the laws of
the Member States relating to materials and articles which contain vinyl chloride monomer
and are intended to come into contact with foodstuffs, OJ L 44, 15.2.1978, p. 15, CELEX
31978L0142, ELI <https://eur-lex.europa.eu/eli/dir/1978/142/oj>, consolidated version
01978L0142-19780201, retrieved from CELLAR on 16 December 2026. The vinyl chloride exception
of the functional barrier rules of Regulation (EU) No 10/2011 is modelled in
`EuLawLean/Food/PlasticFoodContact.lean`.

Checked figures and rules:
* Art. 1: a specific Directive within Art. 3 of Directive 76/893/EEC, concerning vinyl
  chloride monomer in, and its possible migration from, materials prepared with vinyl
  chloride polymers or copolymers intended for food contact.
* Art. 2: no more vinyl chloride monomer than the Annex I maximum (1 mg/kg in the final
  product), and no vinyl chloride detectable by the Annex II method passed on to foodstuffs.
* Art. 3: the method of analysis is adopted by the committee procedure of Art. 10 of
  Directive 76/893/EEC, with the criteria of Annex II.
* Art. 4: the Council reviews the Directive on the basis of the Commission's reports, the
  first by 1 January 1979.
* Art. 5: national provisions under Art. 3 of Directive 76/893/EEC and the Member State
  options of Art. 7(4) and (5) are unaffected.
* Art. 6: transposition by 26 November 1979; Member States may defer Art. 2(2) and Annex II
  until a Community method of analysis is adopted.
* Art. 7: addressed to the Member States.
* Annex I: 1 mg/kg in the final product.
* Annex II: gas-phase chromatography with the headspace method, a detection limit of
  0,01 mg/kg for vinyl chloride released to foodstuffs, and determination in the foodstuff,
  with simulants permitted where this is technically impossible.

Assumptions:
* Concentrations are integers in mg/kg (Annex I) and hundredths of mg/kg (the 0,01 mg/kg
  detection limit), so both thresholds are exact.
* The method criteria are Booleans.
* Dates are calendar days.

Not modelled: the detailed chromatographic criteria of Annex II beyond the method and the
detection limit.
-/

namespace EuLaw.Food.VinylChloride

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- Art. 1(2): the Directive covers materials made with vinyl chloride polymers or
    copolymers and intended for food contact. -/
def inScope (vinylChloridePolymer contactIntended : Bool) : Bool :=
  vinylChloridePolymer && contactIntended

/-- Art. 1(2): a material without the polymer is out of scope. -/
theorem needs_polymer : inScope false true = false := rfl

/-- Art. 1(2): so is one not intended for contact. -/
theorem needs_contact : inScope true false = false := rfl

/-- Art. 1(2): both together are in scope. -/
theorem in_scope : inScope true true = true := rfl

/-! ## Art. 2 and Annex I: maximum level in the material -/

/-- Annex I: the maximum vinyl chloride monomer level, in mg/kg. -/
def materialLimitMgPerKg : Nat := 1

/-- Art. 2(1): a level within the Annex I maximum. -/
def withinMaterialLimit (level : Nat) : Bool := decide (level ≤ materialLimitMgPerKg)

/-- Art. 2(1): at the maximum is allowed (not exceeding). -/
theorem at_material_limit : withinMaterialLimit 1 = true := rfl

/-- Art. 2(1): above it is not. -/
theorem above_material_limit : withinMaterialLimit 2 = false := rfl

/-! ## Art. 2(2) and Annex II: migration and detection limit -/

/-- Annex II point 2: the detection limit of 0,01 mg/kg, in hundredths of mg/kg. -/
def detectionHundredths : Nat := 1

/-- A release is detectable from the detection limit.
    (Vinyl chloride released to foodstuffs, in hundredths of mg/kg.) -/
def detectable (hundredths : Nat) : Bool := decide (detectionHundredths ≤ hundredths)

/-- Below the detection limit, nothing is detected. -/
theorem not_detectable_below : detectable 0 = false := rfl

/-- At the detection limit, it is detected. -/
theorem detectable_at_limit : detectable 1 = true := rfl

/-- Art. 2(2): no detectable vinyl chloride is passed on. -/
def noMigration (hundredths : Nat) : Bool := !detectable hundredths

/-- Art. 2(2): a release at the detection limit is already prohibited. -/
theorem migration_at_limit_refused : noMigration 1 = false := rfl

/-- Art. 2(2): no release, no migration. -/
theorem no_release_no_migration : noMigration 0 = true := rfl

/-- Annex II point 1: the method is gas-phase chromatography with headspace. -/
def methodValid (headspace : Bool) : Bool := headspace

/-- Annex II point 1: a method without headspace is not valid. -/
theorem headspace_required : methodValid false = false := rfl

/-- Annex II point 3: determination in the foodstuff, or in simulants where that is
    technically impossible. -/
def simulantAllowed (determinationImpossible : Bool) : Bool := determinationImpossible

/-- Annex II point 3: without impossibility, the foodstuff is used. -/
theorem foodstuff_preferred : simulantAllowed false = false := rfl

/-! ## Art. 3: method of analysis -/

/-- Art. 3: the method is adopted by the committee procedure. -/
def methodByCommittee (committeeProcedure : Bool) : Bool := committeeProcedure

/-- Art. 3: a method not adopted by committee is not the Community method. -/
theorem method_needs_committee : methodByCommittee false = false := rfl

/-! ## Art. 4: review and report -/

/-- Art. 4: the first Commission report deadline. -/
def reportDeadline : Date := ⟨1979, 1, 1⟩

/-- Art. 6(1): the transposition deadline. -/
def transpositionDeadline : Date := ⟨1979, 11, 26⟩

/-- Art. 4: the first report was due before the transposition deadline. -/
theorem report_before_transposition : reportDeadline.toDays < transpositionDeadline.toDays := by
  decide

/-! ## Art. 5: national provisions -/

/-- Art. 5: the national options under Art. 7(4) and (5) of Directive 76/893/EEC are
    unaffected. -/
def nationalOption (option : Bool) : Bool := option

/-- Art. 5: an option is preserved. -/
theorem option_preserved : nationalOption true = true := rfl

/-! ## Art. 6: transposition and deferral -/

/-- Art. 6(2): without the Community method, a deferral is possible. -/
def deferralPossible (communityMethodAdopted : Bool) : Bool := !communityMethodAdopted

/-- Art. 6(2): with the method adopted, no deferral. -/
theorem no_defer_with_method : deferralPossible true = false := rfl

/-- Art. 6(2): without it, deferral. -/
theorem defer_without_method : deferralPossible false = true := rfl

/-! ## Art. 7: addressees -/

/-- Art. 7: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 7: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-- Art. 7: any other subject is not. -/
theorem not_addressed_other : addressed false = false := rfl

end EuLaw.Food.VinylChloride
