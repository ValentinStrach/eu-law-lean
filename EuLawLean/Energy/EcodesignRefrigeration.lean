import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Ecodesign requirements for refrigerated storage cabinets: Regulation (EU) 2015/1095

Source: Commission Regulation (EU) 2015/1095 of 5 May 2015 implementing Directive 2009/125/EC
with regard to ecodesign requirements for professional refrigerated storage cabinets, blast
cabinets, condensing units and process chillers, OJ L 177, 8.7.2015, p. 19, ELI
<http://data.europa.eu/eli/reg/2015/1095/oj>, consolidated text 02015R1095-20170109, retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: scope, the placing on the market of electric mains-operated professional refrigerated
  storage cabinets and blast cabinets, with condensing units and process chillers.
* Art. 2: definitions.
* Art. 3: the ecodesign requirements in Annex II for cabinets and blast cabinets, Annex V for
  condensing units and Annex VII for process chillers, with a timetable.
* Art. 4: conformity assessment by internal design control (Annex IV) or management system
  (Annex V of the Directive), technical documentation in defined points.
* Art. 5: the market surveillance verification procedure in Annexes IX, X and XI, matching the
  requirement Annexes II, V and VII.
* Art. 6: indicative benchmarks in Annex XII.
* Art. 7: review within five years of entry into force, presented to the Consultation Forum.
* Art. 8: entry into force on the twentieth day following publication.

Assumptions: the technical limits of the Annexes are data, not modelled.
-/

namespace EuLaw.Energy.EcodesignRefrigeration

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Product groups and Annexes (Arts. 1 to 3) -/

/-- The product groups covered. -/
inductive ProductGroup where
  /-- Professional refrigerated storage cabinets. -/
  | storageCabinets
  /-- Blast cabinets. -/
  | blastCabinets
  /-- Condensing units. -/
  | condensingUnits
  /-- Process chillers. -/
  | processChillers
  deriving DecidableEq, Repr

/-- The four groups. -/
def productGroups : List ProductGroup :=
  [.storageCabinets, .blastCabinets, .condensingUnits, .processChillers]

/-- Four product groups are covered. -/
theorem group_count : productGroups.length = 4 := rfl

/-- Art. 3: the ecodesign requirements Annex of each group. -/
def requirementAnnex : ProductGroup → Nat
  | .storageCabinets => 2
  | .blastCabinets => 2
  | .condensingUnits => 5
  | .processChillers => 7

/-- Art. 3: cabinets and blast cabinets share Annex II. -/
theorem same_annex :
    requirementAnnex .storageCabinets = requirementAnnex .blastCabinets := rfl

/-- Art. 3: condensing units have their own Annex V. -/
theorem condensing_annex : requirementAnnex .condensingUnits = 5 := rfl

/-- Art. 3: process chillers have Annex VII. -/
theorem chillers_annex : requirementAnnex .processChillers = 7 := rfl

/-- Art. 1: the appliances are electric mains-operated. -/
def mainsOperated (mainsOperated : Bool) : Bool := mainsOperated

/-- Art. 1: a non mains-operated appliance is not covered. -/
theorem not_mains : mainsOperated false = false := rfl

/-! ## Verification (Art. 5) -/

/-- Art. 5: the verification procedure Annex for each requirement Annex: II to IX, V to X and
    VII to XI. -/
def verificationAnnex : Nat → Nat
  | 2 => 9
  | 5 => 10
  | 7 => 11
  | _ => 0

/-- Art. 5: Annex II is verified under Annex IX. -/
theorem verify_2 : verificationAnnex 2 = 9 := rfl

/-- Art. 5: Annex V under Annex X. -/
theorem verify_5 : verificationAnnex 5 = 10 := rfl

/-- Art. 5: Annex VII under Annex XI. -/
theorem verify_7 : verificationAnnex 7 = 11 := rfl

/-- Art. 5: the correspondence is not a constant offset, seven for Annex II and four for Annex VII. -/
theorem not_constant_offset :
    verificationAnnex 2 - 2 = 7 ∧ verificationAnnex 7 - 7 = 4 := by decide

/-- Art. 5: the three requirement Annexes give the three verification Annexes IX, X and XI. -/
theorem verify_all :
    verificationAnnex 2 = 9 ∧ verificationAnnex 5 = 10 ∧ verificationAnnex 7 = 11 := by decide

/-! ## Conformity assessment (Art. 4) -/

/-- Art. 4: conformity is assessed by internal design control or by a management system. -/
def conformityValid (internalDesignControl managementSystem : Bool) : Bool :=
  internalDesignControl || managementSystem

/-- Art. 4: internal design control suffices. -/
theorem internal_ok : conformityValid true false = true := rfl

/-- Art. 4: a management system suffices. -/
theorem management_ok : conformityValid false true = true := rfl

/-- Art. 4: neither fails. -/
theorem neither_fails : conformityValid false false = false := rfl

/-- Art. 4: two procedures are alternatives, and the choice never removes conformance if one is
    followed. -/
theorem one_enough (a b : Bool) : conformityValid a b = true → a = true ∨ b = true := by
  intro h
  unfold conformityValid at h
  cases a <;> cases b <;> simp_all

/-! ## Benchmarks and review (Arts. 6 and 7) -/

/-- Art. 6: benchmarks in Annex XII. -/
def benchmarkAnnex : Nat := 12

/-- Art. 6: the benchmark Annex is distinct from the requirement ones. -/
theorem benchmark_distinct : benchmarkAnnex ≠ requirementAnnex .storageCabinets := by decide

/-- Art. 7: the review is due five years from entry into force. -/
def reviewYears : Nat := 5

/-- Art. 7: with an entry into force in 2020, the review is due in 2025. -/
theorem review_2025 : 2020 + reviewYears = 2025 := rfl

/-- Art. 7: the review is presented to the Consultation Forum. -/
def toConsultationForum (_presented : Bool) : Bool := true

/-! ## Entry into force (Art. 8) -/

/-- Art. 8: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 8: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Energy.EcodesignRefrigeration
